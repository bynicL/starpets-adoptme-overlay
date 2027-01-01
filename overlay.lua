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
    ["rbxassetid://137637490639925"] = {name = "Royal Mistletroll", prices = {["default"] = 334.69, ["Fly"] = 865.89, ["Ride"] = 378, ["Fly|Ride"] = 393.75, ["Neon"] = 9187.5, ["Neon|Ride"] = 3885, ["Neon|Fly|Ride"] = 1876.55, ["Mega|Fly|Ride"] = 9836.22}},
    ["rbxassetid://140355753768438"] = {name = "Moonbeam Peacock", prices = {["default"] = 406.08, ["Fly"] = 627.77, ["Ride"] = 418.88, ["Fly|Ride"] = 570.94, ["Neon|Ride"] = 3074.12, ["Neon|Fly|Ride"] = 2885.16}},
    ["rbxassetid://18117855573"] = {name = "Balloon Unicorn", prices = {["default"] = 6563.82, ["Ride"] = 5906.25, ["Fly|Ride"] = 5643.75, ["Neon|Fly|Ride"] = 24129.53, ["Mega|Fly|Ride"] = 66375.68}},
    ["rbxassetid://75782719698946"] = {name = "Red Dutch Guinea Pig", prices = {["default"] = 145.17, ["Ride"] = 202.41, ["Fly|Ride"] = 288.75, ["Neon"] = 787.5, ["Neon|Ride"] = 1076.59, ["Neon|Fly|Ride"] = 630, ["Mega|Fly|Ride"] = 4765.06}},
    ["rbxassetid://5067924142"] = {name = "Albino Monkey", prices = {["default"] = 697.04, ["Ride"] = 656.25, ["Fly|Ride"] = 701.77, ["Neon|Ride"] = 1575, ["Neon|Fly|Ride"] = 1727.27, ["Mega|Fly|Ride"] = 6202.4}},
    ["rbxassetid://108312620331321"] = {name = "Villain Gibbon", prices = {["default"] = 7.88, ["Fly"] = 432.95, ["Ride"] = 32.82, ["Fly|Ride"] = 143.59, ["Neon"] = 34.13, ["Neon|Ride"] = 99.75, ["Neon|Fly|Ride"] = 104.9, ["Mega"] = 288.96, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 446.09}},
    ["rbxassetid://17255958862"] = {name = "Alicorn", prices = {["default"] = 2.63, ["Fly"] = 33.56, ["Ride"] = 25.89, ["Fly|Ride"] = 65.66, ["Neon"] = 16.25, ["Neon|Fly"] = 51.19, ["Neon|Ride"] = 50.67, ["Neon|Fly|Ride"] = 101.82, ["Mega"] = 118.13, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://90170598608675"] = {name = "Moonbeam Butterfly", prices = {["default"] = 130.73, ["Ride"] = 154.47, ["Fly|Ride"] = 384.99, ["Neon"] = 603.75, ["Neon|Ride"] = 1578.95, ["Neon|Fly|Ride"] = 865.77, ["Mega"] = 1876.55, ["Mega|Ride"] = 1255.36, ["Mega|Fly|Ride"] = 1298.28}},
    ["rbxassetid://7126722445"] = {name = "Goldhorn", prices = {["default"] = 29.25, ["Fly"] = 154.47, ["Ride"] = 42.26, ["Fly|Ride"] = 101.75, ["Neon"] = 288.96, ["Neon|Ride"] = 183.75, ["Neon|Fly|Ride"] = 231.51, ["Mega"] = 974, ["Mega|Ride"] = 707.44, ["Mega|Fly|Ride"] = 926.05}},
    ["rbxassetid://13186021971"] = {name = "Cuddly Candle", prices = {["default"] = 29.24, ["Fly"] = 38.98, ["Ride"] = 34.65, ["Fly|Ride"] = 67.98, ["Neon"] = 288.96, ["Neon|Ride"] = 87.94, ["Neon|Fly|Ride"] = 177.19, ["Mega|Ride"] = 584.4, ["Mega|Fly|Ride"] = 561.68}},
    ["rbxassetid://14146196672"] = {name = "Gargoyle", prices = {["default"] = 36.75, ["Fly"] = 404.81, ["Ride"] = 47.62, ["Fly|Ride"] = 101.75, ["Neon"] = 243.51, ["Neon|Fly"] = 345.8, ["Neon|Ride"] = 269.07, ["Neon|Fly|Ride"] = 298.71, ["Mega|Fly|Ride"] = 937.81}},
    ["rbxassetid://129762233626342"] = {name = "Royal Moon Egg", prices = {["default"] = 71.51}},
    ["rbxassetid://89693546199400"] = {name = "Cupid Dragon", prices = {["default"] = 376.32, ["Fly"] = 505.46, ["Ride"] = 445.2, ["Fly|Ride"] = 393.75, ["Neon|Fly|Ride"] = 1312.5, ["Mega|Ride"] = 5071.66, ["Mega|Fly|Ride"] = 4804.99}},
    ["rbxassetid://8665606875"] = {name = "Dancing Dragon", prices = {["default"] = 119.44, ["Fly"] = 157.5, ["Ride"] = 111.56, ["Fly|Ride"] = 144.38, ["Neon|Ride"] = 634.18, ["Neon|Fly|Ride"] = 540.36, ["Mega|Fly|Ride"] = 1797.55}},
    ["rbxassetid://110411427278536"] = {name = "Huntsman Robin", prices = {["default"] = 2.1, ["Ride"] = 69.57, ["Neon"] = 10.5, ["Neon|Ride"] = 58.45, ["Mega"] = 91.88, ["Mega|Fly|Ride"] = 381.51}},
    ["rbxassetid://10925517718"] = {name = "Lava Dragon", prices = {["default"] = 122.19, ["Fly"] = 150.46, ["Ride"] = 131.24, ["Fly|Ride"] = 165.38, ["Neon"] = 562.17, ["Neon|Fly|Ride"] = 483, ["Mega|Fly|Ride"] = 1771.87}},
    ["rbxassetid://4797806482"] = {name = "Diamond Griffin", prices = {["default"] = 2.1, ["Fly"] = 30.9, ["Ride"] = 20.58, ["Fly|Ride"] = 43.32, ["Neon"] = 17.05, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 62.26, ["Neon|Fly|Ride"] = 111.57, ["Mega"] = 1019.82, ["Mega|Ride"] = 283.5, ["Mega|Fly|Ride"] = 289.98}},
    ["rbxassetid://122648024705835"] = {name = "Scarebear", prices = {["default"] = 32.81, ["Ride"] = 51.97, ["Fly|Ride"] = 126, ["Neon"] = 158.01, ["Neon|Ride"] = 133.12, ["Neon|Fly|Ride"] = 292.69, ["Mega"] = 876.6, ["Mega|Ride"] = 1019.82, ["Mega|Fly|Ride"] = 721.88}},
    ["rbxassetid://13104102169"] = {name = "Danger Egg", prices = {["default"] = 52.5}},
    ["rbxassetid://133163961974577"] = {name = "2D Doggy", prices = {["default"] = 64.31, ["Ride"] = 131.25, ["Fly|Ride"] = 721.92, ["Neon"] = 249.38, ["Neon|Fly"] = 432.9, ["Neon|Ride"] = 404.76, ["Mega|Fly|Ride"] = 3074.12}},
    ["rbxassetid://126071806166898"] = {name = "Evil Chick", prices = {["default"] = 11.53, ["Ride"] = 28.88, ["Fly|Ride"] = 140.89, ["Neon"] = 52.5, ["Neon|Ride"] = 76.1, ["Neon|Fly|Ride"] = 246.68, ["Mega"] = 393.75, ["Mega|Ride"] = 474.02, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://5721843247"] = {name = "Dodo", prices = {["default"] = 39.37, ["Fly"] = 140.44, ["Ride"] = 64.99, ["Fly|Ride"] = 130.87, ["Neon"] = 505.41, ["Neon|Ride"] = 279.22, ["Neon|Fly|Ride"] = 362.55, ["Mega"] = 1647.69, ["Mega|Ride"] = 1844.25, ["Mega|Fly|Ride"] = 916.13}},
    ["rbxassetid://119640582603552"] = {name = "Violet Butterfly", prices = {["default"] = 49.12, ["Ride"] = 57.18, ["Fly|Ride"] = 188.32, ["Neon"] = 245.67, ["Neon|Fly"] = 1154.72, ["Neon|Ride"] = 273.97, ["Neon|Fly|Ride"] = 375.54, ["Mega"] = 951.26, ["Mega|Ride"] = 4328.81, ["Mega|Fly|Ride"] = 1147.15}},
    ["rbxassetid://16088264958"] = {name = "Volcanic Rhino", prices = {["default"] = 29.25, ["Ride"] = 45.47, ["Fly|Ride"] = 101.74, ["Neon"] = 140.39, ["Neon|Ride"] = 184.45, ["Neon|Fly|Ride"] = 288.96, ["Mega"] = 1207.92, ["Mega|Ride"] = 1422.75, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://75251818654427"] = {name = "Apple Owl", prices = {["default"] = 45.68, ["Fly"] = 72.53, ["Ride"] = 78.75, ["Neon"] = 125.55, ["Neon|Fly"] = 1154.72, ["Neon|Ride"] = 166.31, ["Neon|Fly|Ride"] = 324.68, ["Mega|Ride"] = 3175.19, ["Mega|Fly|Ride"] = 798.7}},
    ["rbxassetid://3181727433"] = {name = "Dragon", prices = {["default"] = 3.92, ["Fly"] = 21.55, ["Ride"] = 19.69, ["Fly|Ride"] = 45.47, ["Neon"] = 31.42, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 39.09, ["Neon|Fly|Ride"] = 95.82, ["Mega"] = 144.38, ["Mega|Fly"] = 236.25, ["Mega|Ride"] = 206.49, ["Mega|Fly|Ride"] = 231}},
    ["rbxassetid://121496682360324"] = {name = "Sugar Axolotl", prices = {["default"] = 308.43, ["Fly"] = 459.38, ["Ride"] = 305.82, ["Fly|Ride"] = 362.25, ["Neon|Ride"] = 1729.37, ["Neon|Fly|Ride"] = 1229.64, ["Mega"] = 10822.01, ["Mega|Fly|Ride"] = 5421.94}},
    ["rbxassetid://11694854226"] = {name = "Shetland Pony Light Brown", prices = {["default"] = 15.75, ["Ride"] = 26.24, ["Fly|Ride"] = 91.88, ["Neon"] = 577.9, ["Neon|Ride"] = 227.07}},
    ["rbxassetid://4797806957"] = {name = "Golden Unicorn", prices = {["default"] = 7.86, ["Fly"] = 101.75, ["Ride"] = 24.91, ["Fly|Ride"] = 62.85, ["Neon"] = 52.5, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 128.61, ["Mega"] = 346.32, ["Mega|Ride"] = 274.89, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://110822620060051"] = {name = "Frost Phoenix", prices = {["default"] = 61.69, ["Fly"] = 85.32, ["Ride"] = 60.73, ["Fly|Ride"] = 134.22, ["Neon"] = 203.44, ["Neon|Ride"] = 243.23, ["Neon|Fly|Ride"] = 275.63, ["Mega|Ride"] = 1181.25, ["Mega|Fly|Ride"] = 1441.51}},
    ["rbxassetid://13894724323"] = {name = "Billy Goat", prices = {["default"] = 15.51, ["Fly"] = 32.49, ["Ride"] = 28.88, ["Fly|Ride"] = 91.88, ["Neon"] = 72.21, ["Neon|Ride"] = 85.31, ["Neon|Fly|Ride"] = 108.24, ["Mega"] = 577.9}},
    ["rbxassetid://123037843357105"] = {name = "Glormy Leo", prices = {["default"] = 207.82, ["Fly"] = 262.5, ["Ride"] = 226.12, ["Fly|Ride"] = 287.91, ["Neon"] = 567, ["Neon|Ride"] = 609.2, ["Neon|Fly|Ride"] = 643.13, ["Mega"] = 6493.22, ["Mega|Fly|Ride"] = 2592.97}},
    ["rbxassetid://12479078933"] = {name = "Southeast Asia Egg", prices = {["default"] = 26.25}},
    ["rbxassetid://122739780018633"] = {name = "Quetzalcoatl", prices = {["default"] = 3.94, ["Fly"] = 22.84, ["Ride"] = 19.28, ["Fly|Ride"] = 53.82, ["Neon"] = 13.13, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 50.67, ["Neon|Fly|Ride"] = 145.68, ["Mega"] = 137.6, ["Mega|Fly"] = 141.75, ["Mega|Ride"] = 126, ["Mega|Fly|Ride"] = 284.82}},
    ["rbxassetid://70953296065239"] = {name = "Frostbite Bear", prices = {["default"] = 255.45, ["Fly"] = 432.95, ["Ride"] = 313.89, ["Fly|Ride"] = 361.96, ["Neon"] = 1383.14, ["Neon|Ride"] = 1246.88, ["Neon|Fly|Ride"] = 1573.69, ["Mega|Ride"] = 51869.12, ["Mega|Fly|Ride"] = 4804.99}},
    ["rbxassetid://14978701948"] = {name = "Scarecrow Crow", prices = {["default"] = 9.21, ["Fly"] = 57.66, ["Ride"] = 19.69, ["Fly|Ride"] = 79.62, ["Neon"] = 141.75, ["Neon|Fly"] = 72.52, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 145.03, ["Mega"] = 648.38, ["Mega|Fly"] = 1076.59, ["Mega|Ride"] = 527.05, ["Mega|Fly|Ride"] = 513.21}},
    ["rbxassetid://11191341630"] = {name = "Jousting Horse", prices = {["default"] = 128.63, ["Ride"] = 118.13, ["Fly|Ride"] = 288.96, ["Neon"] = 792.19, ["Neon|Ride"] = 467.25, ["Neon|Fly|Ride"] = 586.17, ["Mega|Ride"] = 6074.25, ["Mega|Fly|Ride"] = 2053.91}},
    ["rbxassetid://76801905892592"] = {name = "Royal Aztec Egg", prices = {["default"] = 43.35}},
    ["rbxassetid://98801943598121"] = {name = "Priceless Shrimp", prices = {["default"] = 15.75, ["Ride"] = 65.63, ["Fly|Ride"] = 262.5, ["Neon"] = 78.75, ["Neon|Ride"] = 209.96, ["Neon|Fly|Ride"] = 432.9, ["Mega"] = 704.26, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 768.84}},
    ["rbxassetid://95214789806437"] = {name = "Aztec Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://18515755354"] = {name = "Cheetah", prices = {["default"] = 319.57, ["Ride"] = 289, ["Neon"] = 857.55, ["Neon|Ride"] = 1010.8, ["Neon|Fly|Ride"] = 1297.57, ["Mega|Fly|Ride"] = 4327.74}},
    ["rbxassetid://18117855114"] = {name = "Corn Doggo", prices = {["default"] = 180.6, ["Ride"] = 212.16, ["Fly|Ride"] = 278.25, ["Neon"] = 553.26, ["Neon|Ride"] = 463.19, ["Neon|Fly|Ride"] = 582.75, ["Mega|Fly|Ride"] = 1509.38}},
    ["rbxassetid://8972175010"] = {name = "Woodland Egg", prices = {["default"] = 55.08}},
    ["rbxassetid://3710823011"] = {name = "Golden Penguin", prices = {["default"] = 32.82, ["Fly"] = 92.23, ["Ride"] = 58.19, ["Fly|Ride"] = 81.38, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 391.13, ["Mega"] = 4328.81, ["Mega|Fly|Ride"] = 1447.69}},
    ["rbxassetid://136490701345923"] = {name = "Glormy Crab", prices = {["default"] = 6.54, ["Fly"] = 52.71, ["Ride"] = 31.14, ["Fly|Ride"] = 123.35, ["Neon"] = 19.46, ["Neon|Fly"] = 202.38, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 215.38, ["Mega"] = 115.71, ["Mega|Fly"] = 376.93, ["Mega|Fly|Ride"] = 361.48}},
    ["rbxassetid://14782580581"] = {name = "Vampire Dragon", prices = {["default"] = 313.69, ["Fly"] = 393.75, ["Ride"] = 354.38, ["Fly|Ride"] = 384.82, ["Neon|Ride"] = 3895.94, ["Neon|Fly|Ride"] = 1426.74, ["Mega|Fly|Ride"] = 4946.82}},
    ["rbxassetid://88405494856204"] = {name = "Solaris", prices = {["default"] = 54.59, ["Fly"] = 101.75, ["Ride"] = 69.18, ["Fly|Ride"] = 103.69, ["Neon"] = 432.9, ["Neon|Ride"] = 307.78, ["Neon|Fly|Ride"] = 315, ["Mega"] = 1618.99, ["Mega|Fly|Ride"] = 1843.01}},
    ["rbxassetid://84468510887759"] = {name = "Orchid Butterfly", prices = {["default"] = 2581.69, ["Ride"] = 3098.91, ["Fly|Ride"] = 2362.5, ["Neon"] = 15368.87, ["Neon|Fly|Ride"] = 11543.84}},
    ["rbxassetid://11109286837"] = {name = "Lava Wolf", prices = {["default"] = 27.66, ["Fly"] = 231.63, ["Ride"] = 38.98, ["Fly|Ride"] = 92.23, ["Neon|Ride"] = 408.19, ["Neon|Fly|Ride"] = 424.24, ["Mega"] = 1947.98, ["Mega|Ride"] = 1298.66, ["Mega|Fly|Ride"] = 1271.43}},
    ["rbxassetid://12403863809"] = {name = "Albino Gorilla", prices = {["default"] = 98.7, ["Ride"] = 101.75, ["Fly|Ride"] = 137.46, ["Neon"] = 656.25, ["Neon|Ride"] = 461.07, ["Neon|Fly|Ride"] = 597.09, ["Mega"] = 6493.22, ["Mega|Fly|Ride"] = 1537.66}},
    ["rbxassetid://6060988121"] = {name = "Snow Owl", prices = {["default"] = 24.93, ["Fly"] = 39.38, ["Ride"] = 39.36, ["Fly|Ride"] = 96.95, ["Neon"] = 170.61, ["Neon|Ride"] = 127.32, ["Neon|Fly|Ride"] = 211.32, ["Mega"] = 846.57, ["Mega|Ride"] = 757.56, ["Mega|Fly|Ride"] = 561}},
    ["rbxassetid://112630556645658"] = {name = "Moon Egg", prices = {["default"] = 11.78}},
    ["rbxassetid://10357473556"] = {name = "Golden Chow-Chow", prices = {["default"] = 77.99, ["Ride"] = 85.32, ["Fly|Ride"] = 98.43, ["Neon|Ride"] = 525, ["Mega|Fly|Ride"] = 1331.8}},
    ["rbxassetid://5721843384"] = {name = "Fossil Egg", prices = {["default"] = 42}},
    ["rbxassetid://92775688228060"] = {name = "Papa Moose", prices = {["default"] = 188.99, ["Ride"] = 288.07, ["Fly|Ride"] = 276.64, ["Neon"] = 1010.8, ["Mega|Fly|Ride"] = 5763.26}},
    ["rbxassetid://12479991588"] = {name = "Frost Unicorn", prices = {["default"] = 581.53, ["Fly"] = 769.55, ["Ride"] = 507.94, ["Fly|Ride"] = 570.94, ["Neon|Fly|Ride"] = 1876.55}},
    ["rbxassetid://9661880325"] = {name = "Zodiac Minion Egg", prices = {["default"] = 6.57}},
    ["rbxassetid://7126719832"] = {name = "Phoenix", prices = {["default"] = 30.82, ["Fly"] = 42.3, ["Ride"] = 42, ["Fly|Ride"] = 70.88, ["Neon"] = 264.08, ["Neon|Fly"] = 288.96, ["Neon|Ride"] = 159, ["Neon|Fly|Ride"] = 179.27, ["Mega|Ride"] = 851.82, ["Mega|Fly|Ride"] = 925.3}},
    ["rbxassetid://119386690822810"] = {name = "Royal Fairytale Egg", prices = {["default"] = 10.49}},
    ["rbxassetid://4440866299"] = {name = "Crow", prices = {["default"] = 6150.38, ["Ride"] = 7215.91, ["Fly|Ride"] = 5541.38, ["Neon|Fly|Ride"] = 10500, ["Mega|Fly|Ride"] = 40473.57}},
    ["rbxassetid://4797806531"] = {name = "Diamond Unicorn", prices = {["default"] = 10.33, ["Ride"] = 23.63, ["Fly|Ride"] = 52.5, ["Neon"] = 108.42, ["Neon|Ride"] = 107.63, ["Neon|Fly|Ride"] = 272.73, ["Mega"] = 721.84, ["Mega|Ride"] = 1050, ["Mega|Fly|Ride"] = 578.39}},
    ["rbxassetid://88817325500927"] = {name = "Kraken", prices = {["default"] = 13.13, ["Fly"] = 81.19, ["Ride"] = 36.82, ["Fly|Ride"] = 105.6, ["Neon"] = 106.08, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 231, ["Mega"] = 865.77, ["Mega|Ride"] = 418.83, ["Mega|Fly|Ride"] = 592.48}},
    ["rbxassetid://9490243442"] = {name = "Diamond King Penguin", prices = {["default"] = 144.37, ["Ride"] = 101.07, ["Fly|Ride"] = 78.75, ["Neon|Ride"] = 1154.72, ["Neon|Fly|Ride"] = 1537.66}},
    ["rbxassetid://107787284008278"] = {name = "Primal Kaijunior", prices = {["default"] = 12.73, ["Ride"] = 36.82, ["Fly|Ride"] = 129.88, ["Neon"] = 57.75, ["Neon|Ride"] = 112.25, ["Mega"] = 1154.72, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://4506837037"] = {name = "Arctic Reindeer", prices = {["default"] = 1890, ["Fly"] = 2186.33, ["Ride"] = 2248.32, ["Fly|Ride"] = 1899.19, ["Neon|Fly|Ride"] = 4003.13, ["Mega|Fly|Ride"] = 10368.75}},
    ["rbxassetid://4184878149"] = {name = "Bat Dragon", prices = {["default"] = 35349.91, ["Fly"] = 33505.59, ["Ride"] = 30187.5, ["Fly|Ride"] = 23493.75, ["Neon|Ride"] = 65625, ["Neon|Fly|Ride"] = 57093.75, ["Mega"] = 210000, ["Mega|Fly|Ride"] = 209014.1}},
    ["rbxassetid://118641789458122"] = {name = "Gilded Snake", prices = {["default"] = 15.91, ["Ride"] = 37.9, ["Fly|Ride"] = 216.48, ["Neon"] = 142.69, ["Neon|Ride"] = 145.03, ["Neon|Fly|Ride"] = 295.32, ["Mega"] = 1468.69, ["Mega|Ride"] = 1115.63, ["Mega|Fly|Ride"] = 865.77}},
    ["rbxassetid://71844856693163"] = {name = "Purrowl", prices = {["default"] = 2.1, ["Fly"] = 31.14, ["Ride"] = 30.19, ["Fly|Ride"] = 106.34, ["Neon"] = 10.49, ["Neon|Fly"] = 51.96, ["Neon|Ride"] = 43.3, ["Neon|Fly|Ride"] = 98.44, ["Mega"] = 91.88, ["Mega|Ride"] = 129.88, ["Mega|Fly|Ride"] = 287.87}},
    ["rbxassetid://7195311687"] = {name = "Mythic Egg", prices = {["default"] = 23.61}},
    ["rbxassetid://102330087609546"] = {name = "Fire Mare", prices = {["default"] = 6.55, ["Fly"] = 30.19, ["Ride"] = 33.44, ["Fly|Ride"] = 92.23, ["Neon"] = 29.23, ["Neon|Ride"] = 56.43, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 255.02, ["Mega|Fly"] = 656.25, ["Mega|Ride"] = 326.85, ["Mega|Fly|Ride"] = 577.9}},
    ["rbxassetid://16659215347"] = {name = "Candyfloss Chick", prices = {["default"] = 1293.39, ["Ride"] = 997.5, ["Fly|Ride"] = 1122.19, ["Neon|Fly|Ride"] = 2840.54, ["Mega"] = 12986.42, ["Mega|Fly|Ride"] = 12499.43}},
    ["rbxassetid://9281950769"] = {name = "Sugar Glider", prices = {["default"] = 1339.72, ["Fly"] = 1652.73, ["Ride"] = 1312.5, ["Fly|Ride"] = 1459.5, ["Neon|Fly|Ride"] = 4253.06, ["Mega|Fly|Ride"] = 15618.75}},
    ["rbxassetid://15485137935"] = {name = "Fleur De Ice", prices = {["default"] = 11.81, ["Fly"] = 402.71, ["Ride"] = 27.91, ["Fly|Ride"] = 72.56, ["Neon"] = 65.63, ["Neon|Ride"] = 71.48, ["Neon|Fly|Ride"] = 164.07, ["Mega"] = 460.37, ["Mega|Ride"] = 262.49, ["Mega|Fly|Ride"] = 660.16}},
    ["rbxassetid://6498256269"] = {name = "Ocean Egg", prices = {["default"] = 28.87}},
    ["rbxassetid://8704877940"] = {name = "Lavender Dragon", prices = {["default"] = 78.75, ["Fly"] = 101.06, ["Ride"] = 105, ["Fly|Ride"] = 130.4, ["Neon"] = 207.37, ["Neon|Ride"] = 357, ["Neon|Fly|Ride"] = 420, ["Mega|Fly|Ride"] = 1999.36}},
    ["rbxassetid://13685038182"] = {name = "Leviathan", prices = {["default"] = 76.31, ["Ride"] = 92.28, ["Fly|Ride"] = 154.46, ["Neon"] = 450.19, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 391.92, ["Mega|Fly|Ride"] = 1947.75}},
    ["rbxassetid://4797806358"] = {name = "Diamond Dragon", prices = {["default"] = 3.94, ["Fly"] = 31.5, ["Ride"] = 17.03, ["Fly|Ride"] = 39.38, ["Neon"] = 39.38, ["Neon|Ride"] = 76.79, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 577.9, ["Mega|Fly|Ride"] = 524.48}},
    ["rbxassetid://5862774327"] = {name = "Cerberus", prices = {["default"] = 39.38, ["Fly"] = 76.11, ["Ride"] = 78.75, ["Fly|Ride"] = 118.12, ["Neon"] = 215.38, ["Neon|Ride"] = 345.81, ["Neon|Fly|Ride"] = 315, ["Mega|Fly|Ride"] = 984.38}},
    ["rbxassetid://74012786571707"] = {name = "Three Blind Mice", prices = {["default"] = 3.89, ["Ride"] = 31.49, ["Neon"] = 21, ["Neon|Ride"] = 142.94, ["Neon|Fly|Ride"] = 211.53, ["Mega"] = 146.11, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 476.19}},
    ["rbxassetid://15931348363"] = {name = "Criosphinx", prices = {["default"] = 8.67, ["Fly"] = 65.63, ["Ride"] = 28.14, ["Fly|Ride"] = 95.82, ["Neon"] = 52.5, ["Neon|Ride"] = 103.59, ["Neon|Fly|Ride"] = 175.22, ["Mega"] = 1050, ["Mega|Fly|Ride"] = 409.5}},
    ["rbxassetid://118278167134251"] = {name = "Influencer Gibbon", prices = {["default"] = 18.38, ["Ride"] = 61.42, ["Neon"] = 131.25, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 628.87, ["Mega|Fly|Ride"] = 1179.3}},
    ["rbxassetid://17059982206"] = {name = "Dimorphodon", prices = {["default"] = 15.73, ["Fly"] = 86.6, ["Ride"] = 52.5, ["Fly|Ride"] = 59.01, ["Neon"] = 58.45, ["Neon|Ride"] = 112.98, ["Neon|Fly|Ride"] = 105, ["Mega|Fly|Ride"] = 970.75}},
    ["rbxassetid://119212313534429"] = {name = "Giant Panda", prices = {["default"] = 6731.23, ["Ride"] = 5570.25, ["Fly|Ride"] = 5820.94, ["Neon"] = 35429.63, ["Neon|Fly|Ride"] = 24543.75}},
    ["rbxassetid://6060998707"] = {name = "Frost Fury", prices = {["default"] = 299.73, ["Fly"] = 287.44, ["Ride"] = 263.82, ["Fly|Ride"] = 295.32, ["Neon"] = 655.2, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 573.57, ["Mega|Fly|Ride"] = 2298.6}},
    ["rbxassetid://88882779021298"] = {name = "Kitty Bat", prices = {["default"] = 20.98, ["Fly"] = 57.18, ["Ride"] = 43.32, ["Fly|Ride"] = 105.2, ["Neon"] = 65.62, ["Neon|Fly"] = 169.32, ["Neon|Ride"] = 101.82, ["Neon|Fly|Ride"] = 216.45, ["Mega"] = 341.25, ["Mega|Ride"] = 320.25, ["Mega|Fly|Ride"] = 409.5}},
    ["rbxassetid://16441372760"] = {name = "Diamond Mahi Mahi", prices = {["default"] = 2.1, ["Ride"] = 25.72, ["Fly|Ride"] = 52.47, ["Neon"] = 24.9, ["Neon|Ride"] = 56.95, ["Mega"] = 456.75, ["Mega|Ride"] = 461.07, ["Mega|Fly|Ride"] = 721.84}},
    ["rbxassetid://3199974169"] = {name = "Royal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://84714602656867"] = {name = "Slimingo", prices = {["default"] = 32.82, ["Fly"] = 104.99, ["Ride"] = 63, ["Fly|Ride"] = 141.26, ["Neon"] = 120.75, ["Neon|Fly"] = 307.77, ["Neon|Ride"] = 143.07, ["Neon|Fly|Ride"] = 307, ["Mega"] = 354.38, ["Mega|Ride"] = 418.69, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://3409443710"] = {name = "Giraffe", prices = {["default"] = 15524.59, ["Ride"] = 15524.59, ["Fly|Ride"] = 11418.74, ["Neon|Fly|Ride"] = 23625, ["Mega|Fly|Ride"] = 86576.02}},
    ["rbxassetid://121215031043780"] = {name = "Velocirooster", prices = {["default"] = 91.87, ["Ride"] = 102.27, ["Fly|Ride"] = 182.44, ["Neon"] = 899.51, ["Neon|Ride"] = 508.44, ["Neon|Fly|Ride"] = 3753.75, ["Mega"] = 2309.43, ["Mega|Fly|Ride"] = 2010.73}},
    ["rbxassetid://5067925034"] = {name = "Ninja Monkey", prices = {["default"] = 57.75, ["Fly"] = 100.09, ["Ride"] = 84, ["Fly|Ride"] = 122.64, ["Neon|Fly"] = 461.06, ["Neon|Fly|Ride"] = 288.96, ["Mega|Fly|Ride"] = 1470}},
    ["rbxassetid://10618035564"] = {name = "Baku", prices = {["default"] = 10.08, ["Ride"] = 22.6, ["Fly|Ride"] = 64.99, ["Neon"] = 108.35, ["Neon|Ride"] = 89.25, ["Neon|Fly|Ride"] = 103.69, ["Mega"] = 288.96, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 314.99}},
    ["rbxassetid://13665641282"] = {name = "Shark Puppy", prices = {["default"] = 462, ["Fly"] = 590.63, ["Ride"] = 556.5, ["Fly|Ride"] = 556.38, ["Neon"] = 2300.76, ["Neon|Ride"] = 1774.83, ["Neon|Fly|Ride"] = 1601.24, ["Mega|Fly|Ride"] = 5937.75}},
    ["rbxassetid://119447343321908"] = {name = "Tealwood Monster", prices = {["default"] = 6.17, ["Ride"] = 62.26, ["Neon"] = 25.98, ["Neon|Ride"] = 101.98, ["Neon|Fly|Ride"] = 102.83, ["Mega"] = 144.37, ["Mega|Ride"] = 190.13, ["Mega|Fly|Ride"] = 343.88}},
    ["rbxassetid://85568505745239"] = {name = "Latte Kitsune", prices = {["default"] = 101.75, ["Fly"] = 115.82, ["Ride"] = 120.99, ["Fly|Ride"] = 158.01, ["Neon"] = 393.75, ["Neon|Fly"] = 1010.8, ["Neon|Ride"] = 393.93, ["Neon|Fly|Ride"] = 413.44, ["Mega|Fly|Ride"] = 2156.84}},
    ["rbxassetid://3181727727"] = {name = "Griffin", prices = {["default"] = 11.82, ["Fly"] = 18.32, ["Ride"] = 17.03, ["Fly|Ride"] = 35.43, ["Neon|Fly"] = 154.46, ["Neon|Fly|Ride"] = 111.57, ["Mega"] = 2597.3, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://4822753215"] = {name = "Golden Egg", prices = {["default"] = 16.25}},
    ["rbxassetid://116463571924920"] = {name = "Prismatic Butterfly", prices = {["default"] = 66.94, ["Fly"] = 170.62, ["Ride"] = 76.13, ["Fly|Ride"] = 131.25, ["Neon"] = 337.66, ["Neon|Fly"] = 1731.54, ["Neon|Ride"] = 361.48, ["Neon|Fly|Ride"] = 577.9, ["Mega"] = 1296.49, ["Mega|Ride"] = 1232.64, ["Mega|Fly|Ride"] = 1253.26}},
    ["rbxassetid://8596153183"] = {name = "Chameleon", prices = {["default"] = 13.11, ["Fly"] = 106.32, ["Ride"] = 33.56, ["Fly|Ride"] = 99.75, ["Neon"] = 85.32, ["Neon|Ride"] = 65.58, ["Neon|Fly|Ride"] = 184.45, ["Mega|Ride"] = 511.88, ["Mega|Fly|Ride"] = 715.82}},
    ["rbxassetid://110774856122162"] = {name = "Gemstone Egg", prices = {["default"] = 14.44}},
    ["rbxassetid://14892649590"] = {name = "Dire Stag", prices = {["default"] = 32.51, ["Fly"] = 209.99, ["Ride"] = 61.69, ["Fly|Ride"] = 278.25, ["Neon"] = 270.56, ["Neon|Ride"] = 216.45, ["Neon|Fly|Ride"] = 477.26, ["Mega"] = 1007.54, ["Mega|Fly|Ride"] = 1027.69}},
    ["rbxassetid://106744890070136"] = {name = "Oakee Wizard", prices = {["default"] = 2.63, ["Ride"] = 32.82, ["Neon"] = 14.17, ["Neon|Ride"] = 145.03, ["Neon|Fly|Ride"] = 321.57, ["Mega"] = 105, ["Mega|Ride"] = 145.03, ["Mega|Fly|Ride"] = 414.1}},
    ["rbxassetid://9938967576"] = {name = "Chocolate Chow-Chow", prices = {["default"] = 15.7, ["Ride"] = 23.84, ["Fly|Ride"] = 77.93, ["Neon"] = 106.74, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 128.8, ["Mega|Ride"] = 432.9, ["Mega|Fly|Ride"] = 622.44}},
    ["rbxassetid://9174893483"] = {name = "Mechapup", prices = {["default"] = 488.44, ["Ride"] = 334.69, ["Fly|Ride"] = 419.99, ["Neon"] = 2164.42, ["Neon|Ride"] = 1405.8, ["Neon|Fly|Ride"] = 1383.19, ["Mega|Fly|Ride"] = 5952.12}},
    ["rbxassetid://15292843858"] = {name = "Mecha Meow", prices = {["default"] = 41.51, ["Fly"] = 108.25, ["Ride"] = 57.75, ["Fly|Ride"] = 101.75, ["Neon"] = 152.25, ["Neon|Ride"] = 152.25, ["Mega"] = 762.19, ["Mega|Ride"] = 612.07, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://15931200262"] = {name = "Cactus Friend", prices = {["default"] = 48.56, ["Ride"] = 69.22, ["Neon"] = 865.77, ["Neon|Ride"] = 865.77, ["Neon|Fly|Ride"] = 404.76, ["Mega"] = 1383.19, ["Mega|Fly|Ride"] = 1161.57}},
    ["rbxassetid://127221459636244"] = {name = "Strawberry Shortcake Ducky", prices = {["default"] = 19.67, ["Fly"] = 72.59, ["Ride"] = 65.63, ["Fly|Ride"] = 115.24, ["Neon"] = 94.95, ["Neon|Ride"] = 125.55, ["Neon|Fly|Ride"] = 307.78, ["Mega"] = 262.48, ["Mega|Ride"] = 322.88, ["Mega|Fly|Ride"] = 503.99}},
    ["rbxassetid://4470748644"] = {name = "Frost Dragon", prices = {["default"] = 11274.38, ["Fly"] = 14437.5, ["Ride"] = 13125, ["Fly|Ride"] = 8905.32, ["Neon|Fly|Ride"] = 14437.5, ["Mega|Fly|Ride"] = 39373.69}},
    ["rbxassetid://15365667976"] = {name = "Chocolate Chip Bat Dragon", prices = {["default"] = 1575, ["Ride"] = 1691.44, ["Fly|Ride"] = 1653.75, ["Neon"] = 6915.65, ["Neon|Fly|Ride"] = 3878.44, ["Mega|Fly|Ride"] = 13387.5}},
    ["rbxassetid://16898343164"] = {name = "Pirate Ghost Capuchin Monkey", prices = {["default"] = 334.77, ["Fly"] = 368.01, ["Ride"] = 301.88, ["Fly|Ride"] = 420, ["Neon"] = 4305, ["Neon|Ride"] = 1968.75, ["Neon|Fly|Ride"] = 2293.49, ["Mega"] = 14437.5, ["Mega|Fly|Ride"] = 6493.22}},
    ["rbxassetid://6404812772"] = {name = "Golden Ladybug", prices = {["default"] = 13.12, ["Fly"] = 31.5, ["Ride"] = 21.67, ["Fly|Ride"] = 44.6, ["Neon"] = 52.5, ["Neon|Fly"] = 129.88, ["Neon|Ride"] = 84, ["Neon|Fly|Ride"] = 129.88, ["Mega|Fly|Ride"] = 577.9}},
    ["rbxassetid://95029455226760"] = {name = "Easter Bunny", prices = {["default"] = 4.56, ["Ride"] = 26.25, ["Neon"] = 19.5, ["Neon|Fly"] = 80.1, ["Neon|Ride"] = 52.5, ["Mega"] = 136.5, ["Mega|Fly|Ride"] = 564.38}},
    ["rbxassetid://5307473113"] = {name = "Kitsune", prices = {["default"] = 31.14, ["Fly"] = 48.61, ["Ride"] = 36.74, ["Fly|Ride"] = 86.04, ["Neon"] = 185.07, ["Neon|Ride"] = 153.57, ["Neon|Fly|Ride"] = 188.98, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://4797806780"] = {name = "Golden Dragon", prices = {["default"] = 2.5, ["Fly"] = 18.38, ["Ride"] = 16.25, ["Fly|Ride"] = 41.99, ["Neon"] = 21.66, ["Neon|Fly"] = 170.63, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 289.17, ["Mega|Ride"] = 231.6, ["Mega|Fly|Ride"] = 287.86}},
    ["rbxassetid://135649428081307"] = {name = "Sakura Spirit", prices = {["default"] = 311.06, ["Fly"] = 289, ["Ride"] = 315, ["Fly|Ride"] = 328.13, ["Neon"] = 2305.23, ["Neon|Ride"] = 1284.59, ["Neon|Fly|Ride"] = 1121.17, ["Mega|Fly|Ride"] = 4353.6}},
    ["rbxassetid://11109110190"] = {name = "White Amazon", prices = {["default"] = 21.87, ["Fly"] = 38.91, ["Ride"] = 32.82, ["Fly|Ride"] = 85.52, ["Neon"] = 105.36, ["Neon|Ride"] = 137.46, ["Neon|Fly|Ride"] = 152.25, ["Mega|Ride"] = 614.25, ["Mega|Fly|Ride"] = 647.31}},
    ["rbxassetid://9475753542"] = {name = "Golden Albatross", prices = {["default"] = 9.19, ["Fly"] = 29.25, ["Ride"] = 20.97, ["Fly|Ride"] = 58.51, ["Neon"] = 33.56, ["Neon|Fly"] = 113.7, ["Neon|Ride"] = 71.45, ["Neon|Fly|Ride"] = 105, ["Mega"] = 505.41, ["Mega|Ride"] = 461.07, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://12778628831"] = {name = "Emperor Gorilla", prices = {["default"] = 380.63, ["Fly"] = 525, ["Ride"] = 374.51, ["Fly|Ride"] = 461.09, ["Mega|Fly|Ride"] = 6400.94}},
    ["rbxassetid://13672542902"] = {name = "Hot Doggo", prices = {["default"] = 1732.97, ["Fly"] = 1617.03, ["Ride"] = 1509.38, ["Fly|Ride"] = 1680, ["Neon"] = 6148.02, ["Neon|Ride"] = 4617.77, ["Neon|Fly|Ride"] = 4458.68, ["Mega|Fly|Ride"] = 19768.56}},
    ["rbxassetid://8070897995"] = {name = "Ice Golem", prices = {["default"] = 42, ["Fly"] = 57.88, ["Ride"] = 51.19, ["Fly|Ride"] = 68.2, ["Neon|Ride"] = 261.66, ["Neon|Fly|Ride"] = 255.42, ["Mega|Fly|Ride"] = 1048.69}},
    ["rbxassetid://128225904426926"] = {name = "Rose Dragon", prices = {["default"] = 223.17, ["Fly"] = 305.82, ["Ride"] = 244.13, ["Fly|Ride"] = 325.5, ["Neon"] = 922.1, ["Neon|Ride"] = 679.68, ["Neon|Fly|Ride"] = 769.22, ["Mega|Fly|Ride"] = 2776.02}},
    ["rbxassetid://13883274830"] = {name = "Pirate Hermit Crab", prices = {["default"] = 32.82, ["Ride"] = 28.88, ["Fly|Ride"] = 216.45, ["Neon"] = 209.96, ["Neon|Fly"] = 288.96, ["Neon|Ride"] = 200.58, ["Neon|Fly|Ride"] = 307.78, ["Mega"] = 721.88, ["Mega|Ride"] = 922.13, ["Mega|Fly|Ride"] = 1745.63}},
    ["rbxassetid://95213400890066"] = {name = "Diamond Hummingbird", prices = {["default"] = 128.06, ["Ride"] = 271.68, ["Fly|Ride"] = 253.24, ["Neon"] = 1587.6, ["Neon|Fly|Ride"] = 1731.54, ["Mega|Ride"] = 4042.03, ["Mega|Fly|Ride"] = 4037.71}},
    ["rbxassetid://10453528102"] = {name = "Diamond Butterfly", prices = {["default"] = 1311.19, ["Ride"] = 1361.58, ["Fly|Ride"] = 1443.75, ["Neon|Ride"] = 7851.38, ["Neon|Fly|Ride"] = 6487.81, ["Mega|Fly|Ride"] = 27416.48}},
    ["rbxassetid://12778628650"] = {name = "Astronaut Gorilla", prices = {["default"] = 86.46, ["Ride"] = 68.25, ["Fly|Ride"] = 432.9, ["Neon"] = 305.13, ["Neon|Ride"] = 245.67, ["Neon|Fly|Ride"] = 405.84, ["Mega|Ride"] = 2380.86, ["Mega|Fly|Ride"] = 1284.59}},
    ["rbxassetid://4708551306"] = {name = "Kangaroo", prices = {["default"] = 875.44, ["Ride"] = 787.49, ["Fly|Ride"] = 891.18, ["Neon"] = 1844.19, ["Neon|Ride"] = 1967.45, ["Neon|Fly|Ride"] = 1509.38, ["Mega|Fly|Ride"] = 3793.13}},
    ["rbxassetid://9542440966"] = {name = "Capricorn", prices = {["default"] = 49.85, ["Fly"] = 45.94, ["Ride"] = 48.55, ["Fly|Ride"] = 93.97, ["Neon"] = 209.96, ["Neon|Ride"] = 225.11, ["Neon|Fly|Ride"] = 225.75, ["Mega|Fly|Ride"] = 910.61}},
    ["rbxassetid://9678195673"] = {name = "Ancient Dragon", prices = {["default"] = 2.1, ["Fly"] = 31.5, ["Ride"] = 21.68, ["Fly|Ride"] = 57.75, ["Neon"] = 20.57, ["Neon|Fly"] = 70.85, ["Neon|Ride"] = 45.93, ["Neon|Fly|Ride"] = 90.83, ["Mega"] = 104.99, ["Mega|Ride"] = 147.34, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://132388343771587"] = {name = "Kelp Captain", prices = {["default"] = 44.99, ["Ride"] = 63.88, ["Fly|Ride"] = 230.53, ["Neon"] = 756.48, ["Neon|Ride"] = 252.36, ["Mega"] = 1383.19}},
    ["rbxassetid://15148532648"] = {name = "Werewolf", prices = {["default"] = 354.38, ["Fly"] = 491.39, ["Ride"] = 367.5, ["Fly|Ride"] = 418.69, ["Neon|Ride"] = 1554.05, ["Neon|Fly|Ride"] = 1421.95, ["Mega|Fly|Ride"] = 6132.84}},
    ["rbxassetid://86323568215409"] = {name = "Tortoiseshell Guinea Pig", prices = {["default"] = 562.83, ["Ride"] = 681.19, ["Fly|Ride"] = 837.38}},
    ["rbxassetid://5973019152"] = {name = "Robo Dog", prices = {["default"] = 14, ["Fly"] = 26.25, ["Ride"] = 21.92, ["Fly|Ride"] = 49.8, ["Neon"] = 288.96, ["Neon|Ride"] = 85.31, ["Neon|Fly|Ride"] = 105, ["Mega|Fly|Ride"] = 476.89}},
    ["rbxassetid://7734928470"] = {name = "Halloween Golden Mummy Cat", prices = {["default"] = 6.55, ["Ride"] = 19.69, ["Fly|Ride"] = 57.73, ["Neon"] = 52.5, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 134.44, ["Mega"] = 721.84, ["Mega|Ride"] = 504.32, ["Mega|Fly|Ride"] = 517.3}},
    ["rbxassetid://137429532189183"] = {name = "Fire Stallion", prices = {["default"] = 2.63, ["Ride"] = 32.82, ["Fly|Ride"] = 86.28, ["Neon"] = 13.83, ["Neon|Fly"] = 307.77, ["Neon|Ride"] = 58.49, ["Neon|Fly|Ride"] = 154.47, ["Mega"] = 104.99, ["Mega|Ride"] = 225.11, ["Mega|Fly|Ride"] = 334.69}},
    ["rbxassetid://7215324578"] = {name = "Axolotl", prices = {["default"] = 51.97, ["Fly"] = 88.76, ["Ride"] = 52.5, ["Fly|Ride"] = 98.49, ["Neon"] = 315, ["Neon|Ride"] = 208.95, ["Neon|Fly|Ride"] = 288.96, ["Mega|Fly|Ride"] = 718.22}},
    ["rbxassetid://111805565268081"] = {name = "Black Widow", prices = {["default"] = 24.19, ["Ride"] = 88.76, ["Fly|Ride"] = 307.77, ["Neon"] = 281.65, ["Neon|Ride"] = 319.49, ["Neon|Fly|Ride"] = 695.63, ["Mega"] = 1383.19, ["Mega|Ride"] = 1024.87, ["Mega|Fly|Ride"] = 865.77}},
    ["rbxassetid://103653773461193"] = {name = "Sunglider", prices = {["default"] = 10.48, ["Fly"] = 32.78, ["Ride"] = 29.25, ["Fly|Ride"] = 66.94, ["Neon"] = 72.52, ["Neon|Fly"] = 145.03, ["Neon|Ride"] = 89.08, ["Neon|Fly|Ride"] = 145.03, ["Mega"] = 477.26, ["Mega|Ride"] = 372.29, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://6498256069"] = {name = "Shark", prices = {["default"] = 32.81, ["Fly"] = 84.71, ["Ride"] = 40.69, ["Fly|Ride"] = 80.85, ["Neon|Ride"] = 202.38, ["Neon|Fly|Ride"] = 204.75, ["Mega"] = 2100, ["Mega|Ride"] = 922.13, ["Mega|Fly|Ride"] = 923.99}},
    ["rbxassetid://8663440945"] = {name = "Lunar Gold Tiger", prices = {["default"] = 3.89, ["Fly"] = 47.25, ["Ride"] = 17.07, ["Fly|Ride"] = 49.88, ["Neon"] = 20.96, ["Neon|Ride"] = 49.8, ["Neon|Fly|Ride"] = 98.44, ["Mega"] = 1731.54, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 290.07}},
    ["rbxassetid://94185217299816"] = {name = "Dracula Parrot", prices = {["default"] = 6.57, ["Ride"] = 26.24, ["Fly|Ride"] = 72.53, ["Neon"] = 23.07, ["Neon|Fly"] = 242.43, ["Neon|Ride"] = 29.23, ["Neon|Fly|Ride"] = 115.49, ["Mega"] = 259.74, ["Mega|Fly"] = 1154.72, ["Mega|Ride"] = 156.19, ["Mega|Fly|Ride"] = 505.98}},
    ["rbxassetid://4621220431"] = {name = "Golden Rat", prices = {["default"] = 26.25, ["Fly"] = 63.05, ["Ride"] = 32.82, ["Fly|Ride"] = 98.1, ["Neon"] = 319.26, ["Neon|Ride"] = 262.92, ["Neon|Fly|Ride"] = 283.56, ["Mega|Fly|Ride"] = 853.13}},
    ["rbxassetid://11506045996"] = {name = "Strawberry Shortcake Bat Dragon", prices = {["default"] = 1862.44, ["Fly"] = 2214.45, ["Ride"] = 1640.63, ["Fly|Ride"] = 1702.32, ["Neon|Ride"] = 4761.7, ["Neon|Fly|Ride"] = 3937.5, ["Mega|Fly|Ride"] = 11383.32}},
    ["rbxassetid://11758583912"] = {name = "Winged Tiger", prices = {["default"] = 524.18, ["Fly"] = 439.72, ["Ride"] = 426.56, ["Fly|Ride"] = 522.62, ["Neon|Fly|Ride"] = 1923.09, ["Mega"] = 11811.19, ["Mega|Fly|Ride"] = 7350}},
    ["rbxassetid://101160794933271"] = {name = "Matcha Cat", prices = {["default"] = 315, ["Fly"] = 430.79, ["Ride"] = 427.88, ["Fly|Ride"] = 477.32, ["Neon|Ride"] = 1496.25, ["Neon|Fly|Ride"] = 1689.66, ["Mega|Fly|Ride"] = 5772.47}},
    ["rbxassetid://13892790514"] = {name = "Urban Egg", prices = {["default"] = 44.63}},
    ["rbxassetid://13104109574"] = {name = "Spinosaurus", prices = {["default"] = 34.64, ["Fly"] = 92.42, ["Ride"] = 39.37, ["Fly|Ride"] = 117.24, ["Neon"] = 189, ["Neon|Ride"] = 259.88, ["Mega|Fly|Ride"] = 1231.12}},
    ["rbxassetid://4115248712"] = {name = "Shadow Dragon", prices = {["default"] = 32469.89, ["Fly"] = 23811.25, ["Ride"] = 26128.29, ["Fly|Ride"] = 16668.75, ["Neon|Fly|Ride"] = 35437.5, ["Mega|Fly|Ride"] = 86576.02}},
    ["rbxassetid://71457697470071"] = {name = "Arctic Dusk Dragon", prices = {["default"] = 111.57, ["Fly"] = 177.19, ["Ride"] = 129.9, ["Fly|Ride"] = 238.93, ["Neon"] = 661.61, ["Neon|Fly"] = 1085.77, ["Neon|Ride"] = 523.95, ["Neon|Fly|Ride"] = 472.5, ["Mega"] = 1913.35, ["Mega|Ride"] = 6454.84, ["Mega|Fly|Ride"] = 1426.79}},
    ["rbxassetid://8566683457"] = {name = "Giant Gold Scarab", prices = {["default"] = 198.24, ["Ride"] = 286.08, ["Fly|Ride"] = 245.7, ["Neon|Ride"] = 1721.79, ["Neon|Fly|Ride"] = 1690.95, ["Mega|Fly|Ride"] = 4457.31}},
    ["rbxassetid://16116063171"] = {name = "Rainbow Dragon", prices = {["default"] = 110.4, ["Fly"] = 154.47, ["Ride"] = 115.82, ["Fly|Ride"] = 131.25, ["Neon"] = 2596.22, ["Neon|Ride"] = 380.63, ["Neon|Fly|Ride"] = 599.39, ["Mega"] = 14430.07, ["Mega|Fly|Ride"] = 5409.94}},
    ["rbxassetid://9938967130"] = {name = "Black Chow-Chow", prices = {["default"] = 19.42, ["Fly"] = 52.5, ["Ride"] = 29.23, ["Fly|Ride"] = 72.19, ["Neon"] = 108.24, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 274.89}},
    ["rbxassetid://116467943923352"] = {name = "Haetae", prices = {["default"] = 3932.25, ["Ride"] = 3937.5, ["Fly|Ride"] = 4068.75, ["Neon|Ride"] = 14285.07, ["Neon|Fly|Ride"] = 13705, ["Mega|Fly|Ride"] = 53021.77}},
    ["rbxassetid://6531232495"] = {name = "Peacock", prices = {["default"] = 31.5, ["Fly"] = 48.47, ["Ride"] = 32.66, ["Fly|Ride"] = 61.95, ["Neon|Ride"] = 149.63, ["Neon|Fly|Ride"] = 166.67, ["Mega|Ride"] = 691.61, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://12557346746"] = {name = "Naga Dragon", prices = {["default"] = 23.63, ["Fly"] = 91.88, ["Ride"] = 39.38, ["Fly|Ride"] = 105, ["Neon|Fly|Ride"] = 243.97, ["Mega"] = 1383.19, ["Mega|Fly|Ride"] = 1230.38}},
    ["rbxassetid://127697654557674"] = {name = "Candicorn", prices = {["default"] = 774.45, ["Fly"] = 887.52, ["Ride"] = 721.88, ["Fly|Ride"] = 918.75, ["Neon"] = 3498.79, ["Neon|Ride"] = 2122.21, ["Neon|Fly|Ride"] = 1903.13, ["Mega|Fly|Ride"] = 7875}},
    ["rbxassetid://4281674580"] = {name = "King Bee", prices = {["default"] = 16.26, ["Fly"] = 24.91, ["Ride"] = 23.62, ["Fly|Ride"] = 41.93, ["Neon|Ride"] = 72.52, ["Neon|Fly|Ride"] = 173.25, ["Mega|Fly|Ride"] = 879.38}},
    ["rbxassetid://17822543288"] = {name = "Blue Betta Fish", prices = {["default"] = 23.82, ["Ride"] = 29.25, ["Fly|Ride"] = 147.55, ["Neon"] = 101.06, ["Neon|Ride"] = 115.27, ["Neon|Fly|Ride"] = 721.84}},
    ["rbxassetid://102300026415493"] = {name = "Moose Calf", prices = {["default"] = 85.32, ["Fly"] = 289, ["Ride"] = 96.13, ["Fly|Ride"] = 307.79, ["Neon"] = 562.76, ["Neon|Ride"] = 577.9, ["Neon|Fly|Ride"] = 577.9, ["Mega"] = 2778.02, ["Mega|Ride"] = 4066.92, ["Mega|Fly|Ride"] = 2751.38}},
    ["rbxassetid://78419574214060"] = {name = "Christmas Spirit", prices = {["default"] = 13.78, ["Fly"] = 37.07, ["Ride"] = 31.5, ["Fly|Ride"] = 91.88, ["Neon"] = 28.88, ["Neon|Fly"] = 99.15, ["Neon|Ride"] = 64.32, ["Neon|Fly|Ride"] = 134.75, ["Mega"] = 173.24, ["Mega|Fly"] = 288.96, ["Mega|Ride"] = 183.74, ["Mega|Fly|Ride"] = 354.38}},
    ["rbxassetid://130642623661179"] = {name = "Cryptid", prices = {["default"] = 3937.5, ["Fly"] = 5379.68, ["Ride"] = 3891.15, ["Fly|Ride"] = 4127.82, ["Neon"] = 10822.01, ["Neon|Ride"] = 10188.78, ["Neon|Fly|Ride"] = 7410.38, ["Mega"] = 64932.02, ["Mega|Fly|Ride"] = 35348.24}},
    ["rbxassetid://101130894252942"] = {name = "Peach Owl", prices = {["default"] = 67.12, ["Fly"] = 210, ["Ride"] = 94.54, ["Fly|Ride"] = 137.46, ["Neon"] = 214.29, ["Neon|Ride"] = 500.07, ["Neon|Fly|Ride"] = 461.07, ["Mega|Ride"] = 1010.8, ["Mega|Fly|Ride"] = 794.35}},
    ["rbxassetid://4440866649"] = {name = "Owl", prices = {["default"] = 7218.75, ["Fly"] = 9597.03, ["Fly|Ride"] = 6890.63, ["Neon|Fly|Ride"] = 15739.5, ["Mega|Fly|Ride"] = 55986.56}},
    ["rbxassetid://6836687169"] = {name = "Golden Griffin", prices = {["default"] = 2.1, ["Fly"] = 18.88, ["Ride"] = 15.75, ["Fly|Ride"] = 36.75, ["Neon"] = 28.88, ["Neon|Fly"] = 62.26, ["Neon|Ride"] = 28.16, ["Neon|Fly|Ride"] = 86.63, ["Mega"] = 313.69, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 283.56}},
    ["rbxassetid://76198828333546"] = {name = "Hippogriff", prices = {["default"] = 18.15, ["Fly"] = 34.13, ["Ride"] = 27.57, ["Fly|Ride"] = 55.12, ["Neon|Fly"] = 288.89, ["Neon|Ride"] = 577.9, ["Neon|Fly|Ride"] = 153.57, ["Mega|Ride"] = 1198.99, ["Mega|Fly|Ride"] = 874.13}},
    ["rbxassetid://112567270488274"] = {name = "Crystal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://10695038557"] = {name = "Maneki-Neko", prices = {["default"] = 10.47, ["Ride"] = 28.16, ["Fly|Ride"] = 196.87, ["Neon"] = 123.38, ["Neon|Ride"] = 100.73, ["Neon|Fly|Ride"] = 432.9, ["Mega"] = 721.84, ["Mega|Ride"] = 610.32, ["Mega|Fly|Ride"] = 548.56}},
    ["rbxassetid://16911441596"] = {name = "Royal Capuchin Monkey", prices = {["default"] = 30.63, ["Fly"] = 112.27, ["Ride"] = 44.62, ["Fly|Ride"] = 105, ["Neon"] = 178.23, ["Neon|Ride"] = 173.25, ["Mega"] = 2047.5, ["Mega|Ride"] = 907.98, ["Mega|Fly|Ride"] = 1078.97}},
    ["rbxassetid://6963387165"] = {name = "Cobra", prices = {["default"] = 12.7, ["Fly"] = 23.63, ["Ride"] = 19.69, ["Fly|Ride"] = 41.97, ["Neon|Ride"] = 145.03, ["Neon|Fly|Ride"] = 154.51, ["Mega"] = 2597.3, ["Mega|Fly|Ride"] = 461.03}},
    ["rbxassetid://3409444171"] = {name = "Safari Egg", prices = {["default"] = 8888.24}},
    ["rbxassetid://3743740864"] = {name = "Jungle Egg", prices = {["default"] = 4042.17}},
    ["rbxassetid://10321884333"] = {name = "Japan Egg", prices = {["default"] = 22.31}},
    ["rbxassetid://11109117895"] = {name = "Diamond Amazon", prices = {["default"] = 221.82, ["Fly"] = 307.79, ["Ride"] = 404.81, ["Fly|Ride"] = 262.5, ["Neon|Fly|Ride"] = 1154.72, ["Mega|Fly|Ride"] = 7791.87}},
    ["rbxassetid://102144672439627"] = {name = "Berry Cool Cube", prices = {["default"] = 18.34, ["Fly"] = 97.43, ["Ride"] = 39.2, ["Fly|Ride"] = 141.86, ["Neon"] = 86.59, ["Neon|Ride"] = 123.35, ["Neon|Fly|Ride"] = 228.11, ["Mega"] = 379.32, ["Mega|Ride"] = 430.74, ["Mega|Fly|Ride"] = 432.9}},
    ["rbxassetid://17183502626"] = {name = "Garden Egg", prices = {["default"] = 10.82}},
    ["rbxassetid://16722909609"] = {name = "Striped Eggy", prices = {["default"] = 7.88, ["Ride"] = 29.25, ["Neon"] = 262.5, ["Neon|Ride"] = 249.38, ["Mega"] = 1050, ["Mega|Fly"] = 774.87, ["Mega|Ride"] = 779.2}},
    ["rbxassetid://4440866155"] = {name = "Farm Egg", prices = {["default"] = 2997.75}},
    ["rbxassetid://88361277330582"] = {name = "Naughty Mistletroll", prices = {["default"] = 78.66, ["Ride"] = 123.38, ["Fly|Ride"] = 107.15, ["Neon"] = 188.32, ["Neon|Ride"] = 245.67, ["Neon|Fly|Ride"] = 380.96, ["Mega|Fly|Ride"] = 1166.05}},
    ["rbxassetid://12778919221"] = {name = "Yule Log Dog", prices = {["default"] = 50.16, ["Ride"] = 76.13, ["Fly|Ride"] = 108.24, ["Neon"] = 205.41, ["Neon|Ride"] = 261.66, ["Neon|Fly|Ride"] = 361.48, ["Mega|Ride"] = 2886.24, ["Mega|Fly|Ride"] = 891.45}},
    ["rbxassetid://13104112588"] = {name = "Owlbear", prices = {["default"] = 201.32, ["Ride"] = 189, ["Fly|Ride"] = 319.26, ["Neon"] = 1279.41, ["Neon|Ride"] = 911.87, ["Neon|Fly|Ride"] = 1225.07, ["Mega|Fly|Ride"] = 3352.67}},
    ["rbxassetid://11192035130"] = {name = "Undead Jousting Horse", prices = {["default"] = 840, ["Fly"] = 2597.61, ["Ride"] = 787.48, ["Fly|Ride"] = 826.88, ["Neon|Ride"] = 4761.7, ["Neon|Fly|Ride"] = 4593.75, ["Mega|Fly|Ride"] = 18612.78}},
    ["rbxassetid://106575933009346"] = {name = "Fairytale Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://96044273915258"] = {name = "Endangered Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://129993159377616"] = {name = "Peahen", prices = {["default"] = 13.97, ["Fly"] = 101.07, ["Ride"] = 32.82, ["Fly|Ride"] = 92.23, ["Neon"] = 99.17, ["Neon|Ride"] = 204.75, ["Neon|Fly|Ride"] = 208.69, ["Mega"] = 489.17, ["Mega|Ride"] = 577.9, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://12732812236"] = {name = "Tio De Nadal", prices = {["default"] = 386.16, ["Ride"] = 494.82, ["Fly|Ride"] = 736, ["Neon|Ride"] = 2164.42, ["Neon|Fly|Ride"] = 2153.17}},
    ["rbxassetid://13936755787"] = {name = "Wrapped Doll", prices = {["default"] = 43.35}},
    ["rbxassetid://136441478335419"] = {name = "Emberlight", prices = {["default"] = 11.81, ["Ride"] = 40.69, ["Fly|Ride"] = 77.24, ["Neon"] = 67.56, ["Neon|Ride"] = 92.23, ["Neon|Fly|Ride"] = 154.47, ["Mega"] = 305.82, ["Mega|Ride"] = 505.41, ["Mega|Fly|Ride"] = 456.75}},
    ["rbxassetid://17120184484"] = {name = "Rosy Maple Moth", prices = {["default"] = 14.44, ["Fly"] = 340.92, ["Ride"] = 23.63, ["Fly|Ride"] = 93.09, ["Neon"] = 58.45, ["Neon|Ride"] = 80.07, ["Neon|Fly|Ride"] = 141.74, ["Mega"] = 432.9, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 542.73}},
    ["rbxassetid://15932251755"] = {name = "Royal Desert Egg", prices = {["default"] = 65.63}},
    ["rbxassetid://8143039289"] = {name = "Golden Walrus", prices = {["default"] = 23.84, ["Ride"] = 28.95, ["Fly|Ride"] = 64.95, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 254.63, ["Mega|Ride"] = 1225.07, ["Mega|Fly|Ride"] = 998.89}},
    ["rbxassetid://12187391973"] = {name = "Firefly", prices = {["default"] = 27.13, ["Fly"] = 42.24, ["Ride"] = 30.17, ["Fly|Ride"] = 72.64, ["Neon"] = 235.93, ["Neon|Ride"] = 203.47, ["Neon|Fly|Ride"] = 171.13, ["Mega"] = 938.28, ["Mega|Fly|Ride"] = 894.99}},
    ["rbxassetid://3743647944"] = {name = "Parrot", prices = {["default"] = 5773.69, ["Fly"] = 6562.5, ["Ride"] = 5250, ["Fly|Ride"] = 5446.88, ["Neon|Ride"] = 13419.3, ["Neon|Fly|Ride"] = 11208.74, ["Mega|Fly|Ride"] = 31500}},
    ["rbxassetid://128454622445076"] = {name = "Dimension Drifter", prices = {["default"] = 13, ["Fly"] = 40.65, ["Ride"] = 25.4, ["Fly|Ride"] = 77.24, ["Neon"] = 45.91, ["Neon|Fly"] = 136.02, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 307.78, ["Mega|Ride"] = 465.94, ["Mega|Fly|Ride"] = 430.5}},
    ["rbxassetid://15931761708"] = {name = "Desert Egg", prices = {["default"] = 23.63}},
    ["rbxassetid://17747001377"] = {name = "Majestic Pony", prices = {["default"] = 209.98, ["Ride"] = 307.79, ["Fly|Ride"] = 281.06, ["Neon"] = 840, ["Neon|Ride"] = 462, ["Neon|Fly|Ride"] = 603.75, ["Mega"] = 2236.92, ["Mega|Fly|Ride"] = 2709.9}},
    ["rbxassetid://94487786469241"] = {name = "Vanilla Penguin", prices = {["default"] = 43.32, ["Ride"] = 101.75, ["Fly|Ride"] = 319.26, ["Neon"] = 154.46, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 514.06, ["Mega"] = 1082.22, ["Mega|Ride"] = 1144.99, ["Mega|Fly|Ride"] = 1298.66}},
    ["rbxassetid://6498256211"] = {name = "Octopus", prices = {["default"] = 28.59, ["Fly"] = 39.38, ["Ride"] = 28.85, ["Fly|Ride"] = 61.04, ["Neon|Ride"] = 114.19, ["Neon|Fly|Ride"] = 189, ["Mega"] = 872.82, ["Mega|Fly|Ride"] = 692.62}},
    ["rbxassetid://110654583245787"] = {name = "Sea Turtle", prices = {["default"] = 2.1, ["Fly"] = 44.63, ["Ride"] = 22.32, ["Fly|Ride"] = 84.44, ["Neon"] = 23.61, ["Neon|Ride"] = 62.25, ["Neon|Fly|Ride"] = 115.39, ["Mega"] = 124.69, ["Mega|Fly"] = 572.18, ["Mega|Ride"] = 179.66, ["Mega|Fly|Ride"] = 263.66}},
    ["rbxassetid://8596147681"] = {name = "Squid", prices = {["default"] = 11.8, ["Ride"] = 29.25, ["Fly|Ride"] = 123.36, ["Neon"] = 68.25, ["Neon|Fly"] = 123.35, ["Neon|Ride"] = 82.62, ["Neon|Fly|Ride"] = 212.14, ["Mega"] = 432.9, ["Mega|Ride"] = 395.79, ["Mega|Fly|Ride"] = 561.75}},
    ["rbxassetid://9226723356"] = {name = "Winged Horse", prices = {["default"] = 16, ["Fly"] = 30, ["Ride"] = 23.63, ["Fly|Ride"] = 54.31, ["Neon"] = 105.72, ["Neon|Fly"] = 129.88, ["Neon|Ride"] = 122.19, ["Neon|Fly|Ride"] = 154.47, ["Mega|Ride"] = 649.34, ["Mega|Fly|Ride"] = 548.68}},
    ["rbxassetid://4733386633"] = {name = "Aussie Egg", prices = {["default"] = 261.18}},
    ["rbxassetid://121951206021245"] = {name = "Kiwi Kiwi", prices = {["default"] = 13.13, ["Ride"] = 65.63, ["Fly|Ride"] = 145.03, ["Neon"] = 57.75, ["Neon|Ride"] = 173.16, ["Mega"] = 721.84, ["Mega|Ride"] = 577.9, ["Mega|Fly|Ride"] = 902.56}},
    ["rbxassetid://9602676771"] = {name = "Diamond Albatross", prices = {["default"] = 194.84, ["Ride"] = 1443.84, ["Fly|Ride"] = 184.45, ["Neon|Ride"] = 613.62, ["Neon|Fly|Ride"] = 1154.72, ["Mega|Fly|Ride"] = 6132.84}},
    ["rbxassetid://79965389436178"] = {name = "Sushi Penguin", prices = {["default"] = 50.67, ["Fly"] = 146.41, ["Ride"] = 91.91, ["Fly|Ride"] = 183.75, ["Neon"] = 300.57, ["Neon|Ride"] = 404.76, ["Neon|Fly|Ride"] = 525, ["Mega|Ride"] = 922.13, ["Mega|Fly|Ride"] = 1147.15}},
    ["rbxassetid://126930507653265"] = {name = "Grim Dragon", prices = {["default"] = 439.69, ["Fly"] = 656.25, ["Ride"] = 630, ["Fly|Ride"] = 548.62, ["Neon|Ride"] = 2100, ["Neon|Fly|Ride"] = 2536.04, ["Mega|Fly|Ride"] = 5244.75}},
    ["rbxassetid://87328715505907"] = {name = "Silverback Gorilla", prices = {["default"] = 157.5, ["Ride"] = 288.75, ["Fly|Ride"] = 262.5, ["Neon"] = 918.75, ["Neon|Ride"] = 922.13, ["Neon|Fly|Ride"] = 735, ["Mega"] = 8513.68, ["Mega|Fly|Ride"] = 2700.42}},
    ["rbxassetid://12733311267"] = {name = "Fool Egg", prices = {["default"] = 65.63}},
    ["rbxassetid://139472202653768"] = {name = "Admin Abuse Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://8938702589"] = {name = "Hawk", prices = {["default"] = 10.85, ["Fly"] = 37.9, ["Ride"] = 28.16, ["Fly|Ride"] = 60.61, ["Neon"] = 99.75, ["Neon|Fly"] = 101.74, ["Neon|Ride"] = 89.83, ["Neon|Fly|Ride"] = 111.57, ["Mega"] = 541.11}},
    ["rbxassetid://8938703243"] = {name = "Fallow Deer", prices = {["default"] = 325.5, ["Ride"] = 393.75, ["Fly|Ride"] = 541.17, ["Neon|Ride"] = 1400.38, ["Neon|Fly|Ride"] = 1181.25}},
    ["rbxassetid://4822753124"] = {name = "Diamond Egg", prices = {["default"] = 29.25}},
    ["rbxassetid://114823420678686"] = {name = "Dragonfruit Fox", prices = {["default"] = 64.96, ["Fly"] = 145.04, ["Ride"] = 120.16, ["Fly|Ride"] = 235.2, ["Neon"] = 426.57, ["Neon|Fly"] = 577.9, ["Neon|Ride"] = 548.68, ["Neon|Fly|Ride"] = 525, ["Mega"] = 1700.45, ["Mega|Fly|Ride"] = 1487.07}},
    ["rbxassetid://102844319137806"] = {name = "Pineapple Owl", prices = {["default"] = 214.44, ["Ride"] = 276.94, ["Fly|Ride"] = 291.38, ["Neon|Ride"] = 1004.07, ["Neon|Fly|Ride"] = 1094.13}},
    ["rbxassetid://82296650763619"] = {name = "Angus Bull", prices = {["default"] = 6.27, ["Fly"] = 36.84, ["Ride"] = 22.3, ["Fly|Ride"] = 58.47, ["Neon"] = 26.24, ["Neon|Ride"] = 47.63, ["Mega"] = 175.29, ["Mega|Ride"] = 211.58, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://12917347755"] = {name = "Sunrise Duckling", prices = {["default"] = 17.05, ["Fly"] = 43.31, ["Ride"] = 27.57, ["Fly|Ride"] = 64.96, ["Neon"] = 86.63, ["Neon|Fly"] = 145.03, ["Neon|Ride"] = 114.12, ["Neon|Fly|Ride"] = 162.35}},
    ["rbxassetid://139217275750567"] = {name = "Winter Buck", prices = {["default"] = 10.47, ["Fly"] = 39.38, ["Ride"] = 28.16, ["Fly|Ride"] = 85.09, ["Neon"] = 57.75, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 162.35, ["Mega|Ride"] = 325.5, ["Mega|Fly|Ride"] = 366.89}},
    ["rbxassetid://114331718573822"] = {name = "Mochi Meow", prices = {["default"] = 2.63, ["Fly"] = 58.47, ["Ride"] = 39, ["Fly|Ride"] = 257.25, ["Neon"] = 15.63, ["Neon|Ride"] = 43.29, ["Neon|Fly|Ride"] = 168.19, ["Mega"] = 111.57, ["Mega|Fly"] = 192.61, ["Mega|Ride"] = 191.93, ["Mega|Fly|Ride"] = 262.49}},
    ["rbxassetid://112560568221286"] = {name = "Strawberry Penguin", prices = {["default"] = 358.99, ["Fly"] = 431.86, ["Ride"] = 358.32, ["Fly|Ride"] = 432.31, ["Neon"] = 1601.67, ["Neon|Ride"] = 1587.6, ["Neon|Fly|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 5916.41}},
    ["rbxassetid://116818749091454"] = {name = "Dango Penguins", prices = {["default"] = 40.69, ["Fly"] = 193.75, ["Ride"] = 94.66, ["Fly|Ride"] = 235.97, ["Neon"] = 309.75, ["Neon|Ride"] = 418.95, ["Neon|Fly|Ride"] = 488.54, ["Mega"] = 10172.7, ["Mega|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 1246.88}},
    ["rbxassetid://12480100169"] = {name = "Tree Kangaroo", prices = {["default"] = 77.44, ["Ride"] = 104.99, ["Fly|Ride"] = 216.48, ["Neon"] = 648.25, ["Neon|Ride"] = 336, ["Neon|Fly|Ride"] = 432.9, ["Mega|Ride"] = 1703.4, ["Mega|Fly|Ride"] = 1475.78}},
    ["rbxassetid://75106733244906"] = {name = "Golden Hummingbird", prices = {["default"] = 16.25, ["Ride"] = 58.22, ["Fly|Ride"] = 205.64, ["Neon"] = 432.9, ["Neon|Ride"] = 585.56, ["Mega|Fly|Ride"] = 564.38}},
    ["rbxassetid://76354526914534"] = {name = "Frostclaw", prices = {["default"] = 18.36, ["Ride"] = 32.82, ["Fly|Ride"] = 216.45, ["Neon"] = 63, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 200.58, ["Mega"] = 311.06, ["Mega|Ride"] = 334.69, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://121712578077668"] = {name = "Blue Whale", prices = {["default"] = 2.49, ["Fly"] = 24.87, ["Ride"] = 17.99, ["Fly|Ride"] = 64.96, ["Neon"] = 13.12, ["Neon|Fly"] = 50.88, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 72.52, ["Mega"] = 85.29, ["Mega|Ride"] = 125.03, ["Mega|Fly|Ride"] = 216.57}},
    ["rbxassetid://76035105070441"] = {name = "Fairy Bat Dragon", prices = {["default"] = 846.57, ["Fly"] = 1010.91, ["Ride"] = 945, ["Fly|Ride"] = 967.46, ["Neon"] = 2778.02, ["Neon|Ride"] = 2561.58, ["Neon|Fly|Ride"] = 2191.88, ["Mega|Fly|Ride"] = 5511.19}},
    ["rbxassetid://105346917979221"] = {name = "Aurora Fox", prices = {["default"] = 150.93, ["Fly"] = 307.79, ["Ride"] = 157.5, ["Fly|Ride"] = 216.57, ["Neon"] = 627.69, ["Neon|Ride"] = 577.5, ["Neon|Fly|Ride"] = 675.94, ["Mega"] = 10822.01, ["Mega|Ride"] = 2813.74, ["Mega|Fly|Ride"] = 2631.59}},
    ["rbxassetid://120475294381736"] = {name = "Glormy Hound", prices = {["default"] = 84, ["Fly"] = 154.47, ["Ride"] = 78.75, ["Fly|Ride"] = 157.13, ["Neon|Ride"] = 316.23, ["Neon|Fly|Ride"] = 323.59, ["Mega|Ride"] = 1465.31, ["Mega|Fly|Ride"] = 1227}},
    ["rbxassetid://15570696642"] = {name = "Glacier Kitsune", prices = {["default"] = 164.67, ["Fly"] = 196.88, ["Ride"] = 169.32, ["Fly|Ride"] = 208.95, ["Neon"] = 638.51, ["Neon|Ride"] = 720.77, ["Neon|Fly|Ride"] = 726.97, ["Mega"] = 10822.01, ["Mega|Fly|Ride"] = 1968.75}},
    ["rbxassetid://16548792521"] = {name = "Golden Hamster", prices = {["default"] = 25.71, ["Fly"] = 131.25, ["Ride"] = 31.48, ["Fly|Ride"] = 58.8, ["Neon"] = 157.5, ["Neon|Ride"] = 114.48, ["Neon|Fly|Ride"] = 162.35, ["Mega|Ride"] = 599.39, ["Mega|Fly|Ride"] = 1042.18}},
    ["rbxassetid://12935498875"] = {name = "Field Mouse", prices = {["default"] = 268.02, ["Ride"] = 317.62, ["Fly|Ride"] = 866.25, ["Neon"] = 1301.9, ["Neon|Ride"] = 974, ["Neon|Fly|Ride"] = 933.95, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 3505.26}},
    ["rbxassetid://16548793509"] = {name = "Diamond Hamster", prices = {["default"] = 108.38, ["Ride"] = 118.13, ["Fly|Ride"] = 145.03, ["Mega|Fly|Ride"] = 2886.24}},
    ["rbxassetid://78823655016197"] = {name = "Jekyll Hydra", prices = {["default"] = 1115.63, ["Ride"] = 945, ["Fly|Ride"] = 1049.99, ["Neon"] = 13125, ["Neon|Ride"] = 3609.16, ["Neon|Fly|Ride"] = 4082.07, ["Mega"] = 51945.63, ["Mega|Fly|Ride"] = 14899.75}},
    ["rbxassetid://96735424372947"] = {name = "Glormy Dolphin", prices = {["default"] = 14.2, ["Fly"] = 60.37, ["Ride"] = 34.12, ["Neon"] = 53.82, ["Neon|Ride"] = 72.58, ["Neon|Fly|Ride"] = 192.51, ["Mega"] = 303.19, ["Mega|Ride"] = 291.37, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://16898331554"] = {name = "Princess Capuchin Monkey", prices = {["default"] = 49.17, ["Fly"] = 145.04, ["Ride"] = 67.35, ["Fly|Ride"] = 164.53, ["Neon"] = 163.44, ["Neon|Ride"] = 361.48, ["Neon|Fly|Ride"] = 393.75, ["Mega|Fly|Ride"] = 1286.24}},
    ["rbxassetid://4315743450"] = {name = "Queen Bee", prices = {["default"] = 77.24, ["Fly"] = 39.38, ["Ride"] = 76.11, ["Fly|Ride"] = 87.24, ["Neon|Ride"] = 413.42, ["Neon|Fly|Ride"] = 440.47, ["Mega|Fly|Ride"] = 1312.49}},
    ["rbxassetid://5067924789"] = {name = "Monkey King", prices = {["default"] = 2166.48, ["Ride"] = 1075.89, ["Fly|Ride"] = 1023.75, ["Neon|Ride"] = 3937.5, ["Neon|Fly|Ride"] = 5775, ["Mega|Fly|Ride"] = 15750}},
    ["rbxassetid://10284283561"] = {name = "Black-Chested Pheasant", prices = {["default"] = 400.31, ["Fly"] = 340.07, ["Ride"] = 415, ["Fly|Ride"] = 518.39, ["Neon|Fly|Ride"] = 1260, ["Mega|Fly|Ride"] = 8080.8}},
    ["rbxassetid://15504845135"] = {name = "Candy Hare", prices = {["default"] = 130.2, ["Ride"] = 150.27, ["Fly|Ride"] = 244.13, ["Neon"] = 548.68, ["Neon|Ride"] = 420, ["Neon|Fly|Ride"] = 525, ["Mega"] = 4328.81, ["Mega|Fly|Ride"] = 1746.93}},
    ["rbxassetid://11758575657"] = {name = "Lunar Moon Bear", prices = {["default"] = 11.91, ["Fly"] = 45.94, ["Ride"] = 20.98, ["Fly|Ride"] = 61.51, ["Neon"] = 83.21, ["Neon|Ride"] = 64.95, ["Neon|Fly|Ride"] = 145.03, ["Mega"] = 590.63, ["Mega|Ride"] = 606.04, ["Mega|Fly|Ride"] = 621.2}},
    ["rbxassetid://10318105392"] = {name = "Green Butterfly", prices = {["default"] = 39.01, ["Fly"] = 45.93, ["Ride"] = 45.74, ["Fly|Ride"] = 99.17, ["Neon"] = 215.25, ["Neon|Ride"] = 176.42, ["Neon|Fly|Ride"] = 180.08, ["Mega"] = 2077.69, ["Mega|Ride"] = 1298.66, ["Mega|Fly|Ride"] = 1049.99}},
    ["rbxassetid://84813815094145"] = {name = "Mermicorn", prices = {["default"] = 1312.5, ["Ride"] = 1099.08, ["Fly|Ride"] = 1365, ["Neon"] = 4761.7, ["Neon|Fly|Ride"] = 3936.19, ["Mega|Fly|Ride"] = 15583.71}},
    ["rbxassetid://4507163112"] = {name = "Christmas Egg", prices = {["default"] = 787.49}},
    ["rbxassetid://14689005829"] = {name = "Blazing Lion", prices = {["default"] = 4068.74, ["Ride"] = 4003.13, ["Fly|Ride"] = 4134.38, ["Neon|Ride"] = 31016.95, ["Neon|Fly|Ride"] = 14437.5, ["Mega|Fly|Ride"] = 92348.49}},
    ["rbxassetid://123647431892215"] = {name = "Hero Gibbon", prices = {["default"] = 138.07, ["Fly"] = 144.37, ["Ride"] = 146.13, ["Fly|Ride"] = 282.19, ["Neon"] = 1730.46, ["Neon|Ride"] = 649.34, ["Neon|Fly|Ride"] = 1154.72, ["Mega"] = 6493.22, ["Mega|Ride"] = 3448.99, ["Mega|Fly|Ride"] = 3446.43}},
    ["rbxassetid://106457467498193"] = {name = "Scorching Kaijunior", prices = {["default"] = 76.13, ["Fly"] = 145.04, ["Ride"] = 105, ["Fly|Ride"] = 336, ["Neon"] = 1154.72, ["Neon|Ride"] = 430.74, ["Neon|Fly|Ride"] = 514.5, ["Mega|Ride"] = 1558.38, ["Mega|Fly|Ride"] = 1587.6}},
    ["rbxassetid://10926054030"] = {name = "Chimera", prices = {["default"] = 10.47, ["Fly"] = 131.25, ["Ride"] = 28.66, ["Fly|Ride"] = 77.95, ["Neon"] = 58.45, ["Neon|Fly"] = 95.25, ["Neon|Ride"] = 76.13, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 335.99, ["Mega|Ride"] = 449.13, ["Mega|Fly|Ride"] = 570.33}},
    ["rbxassetid://9490242683"] = {name = "Golden King Penguin", prices = {["Fly"] = 32.08, ["Ride"] = 26.64, ["Fly|Ride"] = 52.5, ["Neon|Ride"] = 152.17, ["Neon|Fly|Ride"] = 275.63, ["Mega"] = 1312.5, ["Mega|Fly|Ride"] = 665.54}},
    ["rbxassetid://17119623510"] = {name = "Mushroom Friend", prices = {["default"] = 17.09, ["Fly"] = 145.04, ["Ride"] = 31.14, ["Fly|Ride"] = 103.74, ["Neon"] = 141.86, ["Neon|Ride"] = 84.71, ["Neon|Fly|Ride"] = 137.46, ["Mega"] = 908.31, ["Mega|Ride"] = 2535.85, ["Mega|Fly|Ride"] = 752.77}},
    ["rbxassetid://17174656536"] = {name = "Golden Tortoise Beetle", prices = {["default"] = 3.93, ["Fly"] = 39.38, ["Ride"] = 25.99, ["Fly|Ride"] = 57.75, ["Neon"] = 23.55, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 38.29, ["Neon|Fly|Ride"] = 128.8, ["Mega"] = 229.69, ["Mega|Ride"] = 387.44, ["Mega|Fly|Ride"] = 245.67}},
    ["rbxassetid://84310117840681"] = {name = "Super Saru", prices = {["default"] = 24.64, ["Ride"] = 52.5, ["Fly|Ride"] = 154.51, ["Neon"] = 98.49, ["Neon|Fly|Ride"] = 367.5, ["Mega"] = 577.5, ["Mega|Ride"] = 528.94, ["Mega|Fly|Ride"] = 721.84}},
    ["rbxassetid://77177643028234"] = {name = "Phantom Dragon", prices = {["default"] = 220.06, ["Fly"] = 196.88, ["Ride"] = 203.59, ["Fly|Ride"] = 307.79, ["Neon"] = 735.91, ["Neon|Ride"] = 656.24, ["Neon|Fly|Ride"] = 690.37, ["Mega"] = 3246.62, ["Mega|Ride"] = 3609.16, ["Mega|Fly|Ride"] = 2640.59}},
    ["rbxassetid://6245080265"] = {name = "Metal Ox", prices = {["default"] = 2.1, ["Fly"] = 20.58, ["Ride"] = 14.41, ["Fly|Ride"] = 44.62, ["Neon"] = 12.95, ["Neon|Fly"] = 94.17, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 59.07, ["Mega"] = 194.81, ["Mega|Ride"] = 176.42, ["Mega|Fly|Ride"] = 216.45}},
    ["rbxassetid://3181728194"] = {name = "Unicorn", prices = {["default"] = 36.33, ["Fly"] = 80.1, ["Ride"] = 69.81, ["Fly|Ride"] = 144.37, ["Neon"] = 165.26, ["Neon|Fly"] = 432.9, ["Neon|Ride"] = 203.44, ["Neon|Fly|Ride"] = 282.19, ["Mega"] = 577.49, ["Mega|Ride"] = 672.69, ["Mega|Fly|Ride"] = 610.32}},
    ["rbxassetid://4708551322"] = {name = "Turtle", prices = {["default"] = 971.25, ["Ride"] = 971.25, ["Fly|Ride"] = 917.7, ["Neon|Ride"] = 1837.5, ["Neon|Fly|Ride"] = 1863.75, ["Mega|Fly|Ride"] = 3934.88}},
    ["rbxassetid://5721844281"] = {name = "T-Rex", prices = {["default"] = 41.99, ["Fly"] = 81.38, ["Ride"] = 47.25, ["Fly|Ride"] = 90.56, ["Neon"] = 211.04, ["Neon|Ride"] = 223.74, ["Neon|Fly|Ride"] = 277.46, ["Mega"] = 1575, ["Mega|Fly|Ride"] = 1407}},
    ["rbxassetid://16127039676"] = {name = "Midnight Dragon", prices = {["default"] = 317.63, ["Ride"] = 322.54, ["Fly|Ride"] = 341.3, ["Neon|Ride"] = 1246.88, ["Neon|Fly|Ride"] = 994.88, ["Mega|Fly|Ride"] = 4204.83}},
    ["rbxassetid://7734925172"] = {name = "Halloween White Ghost Dragon", prices = {["default"] = 98.43, ["Fly"] = 128.63, ["Ride"] = 98.44, ["Fly|Ride"] = 126.99, ["Neon|Fly"] = 565.29, ["Neon|Ride"] = 616.88, ["Neon|Fly|Ride"] = 509.25, ["Mega|Fly|Ride"] = 2128.88}},
    ["rbxassetid://18508016126"] = {name = "Bush Elephant", prices = {["default"] = 525, ["Ride"] = 630, ["Fly|Ride"] = 682.5, ["Neon|Fly|Ride"] = 2130.48, ["Mega|Fly|Ride"] = 7297.48}},
    ["rbxassetid://78218981883168"] = {name = "Coconut Friend", prices = {["default"] = 17.04, ["Fly"] = 115.82, ["Ride"] = 39.38, ["Fly|Ride"] = 72.52, ["Neon"] = 64.95, ["Neon|Fly"] = 186.16, ["Neon|Ride"] = 93.09, ["Neon|Fly|Ride"] = 209.96, ["Mega"] = 452.38, ["Mega|Ride"] = 550.9, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://4184878050"] = {name = "Evil Unicorn", prices = {["default"] = 3675, ["Ride"] = 4200, ["Fly|Ride"] = 3675, ["Neon"] = 13831.29, ["Neon|Fly|Ride"] = 6729.19, ["Mega|Fly|Ride"] = 23371.69}},
    ["rbxassetid://103896000727935"] = {name = "Aestus", prices = {["default"] = 58.47, ["Fly"] = 101.75, ["Ride"] = 90.93, ["Fly|Ride"] = 112.58, ["Neon"] = 307.77, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 416.8, ["Mega"] = 2164.42, ["Mega|Fly|Ride"] = 1255.23}},
    ["rbxassetid://9922229151"] = {name = "Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 17.07, ["Fly|Ride"] = 58.8, ["Neon"] = 8.67, ["Neon|Fly"] = 50.77, ["Neon|Ride"] = 42.23, ["Neon|Fly|Ride"] = 105, ["Mega"] = 97.11, ["Mega|Fly"] = 451.5, ["Mega|Ride"] = 129.88, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://82820245821381"] = {name = "Temple Friend", prices = {["default"] = 3.29, ["Ride"] = 21.66, ["Fly|Ride"] = 60.61, ["Neon"] = 14.44, ["Neon|Ride"] = 43.3, ["Neon|Fly|Ride"] = 129.94, ["Mega"] = 188.45, ["Mega|Ride"] = 154.88, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://6404812861"] = {name = "Diamond Ladybug", prices = {["default"] = 45.92, ["Fly"] = 63.88, ["Ride"] = 52.5, ["Fly|Ride"] = 72.19, ["Neon|Ride"] = 721.84, ["Neon|Fly|Ride"] = 393.75, ["Mega|Fly|Ride"] = 1406.88}},
    ["rbxassetid://107535752953647"] = {name = "Strawberry Tortle", prices = {["default"] = 687.75, ["Fly"] = 968.7, ["Ride"] = 699.07, ["Fly|Ride"] = 882.16, ["Neon"] = 3600.5, ["Neon|Ride"] = 3570.19, ["Neon|Fly|Ride"] = 3412.5, ["Mega|Fly|Ride"] = 12748.34}},
    ["rbxassetid://95844539868957"] = {name = "Amethyst Penguin", prices = {["default"] = 3084.38, ["Ride"] = 3150, ["Fly|Ride"] = 3675}},
    ["rbxassetid://6240249282"] = {name = "Guardian Lion", prices = {["default"] = 28.16, ["Fly"] = 38.96, ["Ride"] = 22.32, ["Fly|Ride"] = 45.94, ["Neon|Ride"] = 138.26, ["Neon|Fly|Ride"] = 138.33, ["Mega"] = 2597.3, ["Mega|Ride"] = 2019.46, ["Mega|Fly|Ride"] = 531.37}},
    ["rbxassetid://11496077150"] = {name = "Ice Moth Dragon", prices = {["default"] = 11.91, ["Fly"] = 46.12, ["Ride"] = 23.63, ["Fly|Ride"] = 69.57, ["Neon"] = 90.57, ["Neon|Fly"] = 141.79, ["Neon|Ride"] = 71.51, ["Neon|Fly|Ride"] = 128.63, ["Mega"] = 456.79, ["Mega|Ride"] = 418.83, ["Mega|Fly|Ride"] = 406.65}},
    ["rbxassetid://5862774166"] = {name = "Skele-Rex", prices = {["default"] = 49.88, ["Fly"] = 260.01, ["Ride"] = 47.78, ["Fly|Ride"] = 78.75, ["Neon|Ride"] = 246.75, ["Neon|Fly|Ride"] = 301.88, ["Mega|Fly|Ride"] = 907.98}},
    ["rbxassetid://11773429123"] = {name = "Nessie", prices = {["default"] = 218.66, ["Fly"] = 229.69, ["Ride"] = 196.88, ["Fly|Ride"] = 228.38, ["Neon"] = 775.69, ["Neon|Ride"] = 836.07, ["Neon|Fly|Ride"] = 1005.27, ["Mega"] = 10822.01, ["Mega|Fly|Ride"] = 2887.5}},
    ["rbxassetid://121782270350526"] = {name = "Dark Choccybunny", prices = {["default"] = 3.83, ["Ride"] = 58.47, ["Fly|Ride"] = 154.46, ["Neon"] = 13.43, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 45.93, ["Neon|Fly|Ride"] = 144.99, ["Mega"] = 105, ["Mega|Fly"] = 656.25, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://129591977577854"] = {name = "Ballet Swan", prices = {["default"] = 150.94, ["Fly"] = 567, ["Ride"] = 168, ["Fly|Ride"] = 253.29, ["Neon"] = 1047.38, ["Neon|Fly"] = 1031.63, ["Neon|Ride"] = 543.27, ["Neon|Fly|Ride"] = 562.76, ["Mega|Ride"] = 2294.29, ["Mega|Fly|Ride"] = 1837.5}},
    ["rbxassetid://9669227320"] = {name = "Zodiac Minion Chick", prices = {["default"] = 2.1, ["Fly"] = 25.38, ["Ride"] = 18.36, ["Fly|Ride"] = 43.31, ["Neon"] = 19.5, ["Neon|Fly"] = 51.96, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 105, ["Mega"] = 249.38, ["Mega|Ride"] = 252, ["Mega|Fly|Ride"] = 374.07}},
    ["rbxassetid://13462536955"] = {name = "Caelum Cervi", prices = {["default"] = 248.33, ["Fly"] = 287.91, ["Ride"] = 183.75, ["Fly|Ride"] = 287.87, ["Neon"] = 1537.59, ["Neon|Ride"] = 1050, ["Neon|Fly|Ride"] = 1097.36, ["Mega"] = 10822.01, ["Mega|Fly|Ride"] = 4457.31}},
    ["rbxassetid://10137833794"] = {name = "Green-Chested Pheasant", prices = {["default"] = 11.93, ["Fly"] = 52.5, ["Ride"] = 26.24, ["Fly|Ride"] = 72.52, ["Neon"] = 72.52, ["Neon|Fly"] = 111.48, ["Neon|Ride"] = 145.03, ["Neon|Fly|Ride"] = 145.03, ["Mega|Ride"] = 606.04, ["Mega|Fly|Ride"] = 524.72}},
    ["rbxassetid://16994954002"] = {name = "Brachiosaurus", prices = {["default"] = 3.94, ["Ride"] = 23.62, ["Neon"] = 9.96, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 108.24, ["Mega"] = 91.88, ["Mega|Fly"] = 108.24, ["Mega|Ride"] = 119.31, ["Mega|Fly|Ride"] = 204.81}},
    ["rbxassetid://121938982134212"] = {name = "Gecko Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Mega"] = 20.87}},
    ["rbxassetid://17649624018"] = {name = "Kid Goat", prices = {["default"] = 2.1, ["Ride"] = 40.53, ["Neon"] = 6.48, ["Neon|Ride"] = 32.48, ["Neon|Fly|Ride"] = 214.31, ["Mega"] = 61.69, ["Mega|Fly"] = 116.82, ["Mega|Ride"] = 84.67, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://4440867127"] = {name = "Chicken", prices = {["default"] = 52.5, ["Fly"] = 525, ["Ride"] = 98.43, ["Fly|Ride"] = 170.62, ["Neon"] = 343.88, ["Neon|Ride"] = 389.82, ["Neon|Fly|Ride"] = 432.9, ["Mega|Fly|Ride"] = 1900.5}},
    ["rbxassetid://5721844165"] = {name = "Tasmanian Tiger", prices = {["default"] = 2.1, ["Fly"] = 26.23, ["Ride"] = 16.94, ["Fly|Ride"] = 131.25, ["Neon"] = 3.93, ["Neon|Ride"] = 26.22, ["Neon|Fly|Ride"] = 59.06, ["Mega"] = 141.06, ["Mega|Fly|Ride"] = 274.32}},
    ["rbxassetid://14146063876"] = {name = "Cockroach", prices = {["default"] = 7.87, ["Ride"] = 71.48, ["Fly|Ride"] = 325.5, ["Neon"] = 76.11, ["Neon|Fly"] = 138.33, ["Neon|Ride"] = 278.6, ["Mega"] = 540.43, ["Mega|Ride"] = 402.29, ["Mega|Fly|Ride"] = 519.47}},
    ["rbxassetid://135555287601448"] = {name = "Rubber Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 28.88, ["Mega"] = 15.74, ["Mega|Ride"] = 42.3, ["Mega|Fly|Ride"] = 145.03}},
    ["rbxassetid://9664487060"] = {name = "Ant", prices = {["default"] = 2.1, ["Fly"] = 17.34, ["Ride"] = 11.81, ["Fly|Ride"] = 30.19, ["Neon"] = 2.1, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 15.43, ["Neon|Fly|Ride"] = 67.45, ["Mega"] = 9.14, ["Mega|Fly"] = 31.14, ["Mega|Ride"] = 17.07, ["Mega|Fly|Ride"] = 53.82}},
    ["rbxassetid://3293758505"] = {name = "Otter", prices = {["default"] = 2.1, ["Fly"] = 19.5, ["Ride"] = 16.16, ["Fly|Ride"] = 39.64, ["Neon"] = 2.1, ["Neon|Fly"] = 38.98, ["Neon|Ride"] = 20.76, ["Neon|Fly|Ride"] = 58.88, ["Mega"] = 19.69, ["Mega|Ride"] = 57.75, ["Mega|Fly|Ride"] = 103.69}},
    ["rbxassetid://79698905581979"] = {name = "Ms. Muffet", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 56.44, ["Neon|Fly|Ride"] = 97.42, ["Mega"] = 13.12, ["Mega|Ride"] = 81.88}},
    ["rbxassetid://13620861015"] = {name = "Flying Fish", prices = {["default"] = 2.1, ["Fly"] = 28.51, ["Ride"] = 31.24, ["Fly|Ride"] = 43.65, ["Neon"] = 3.92, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 23.07, ["Neon|Fly|Ride"] = 77.24, ["Mega"] = 26.25, ["Mega|Fly"] = 64.56, ["Mega|Ride"] = 50.87, ["Mega|Fly|Ride"] = 110.25}},
    ["rbxassetid://100439668574210"] = {name = "Jiggly Jerboa", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 14.15, ["Mega|Ride"] = 131.25}},
    ["rbxassetid://14815828879"] = {name = "Ghost", prices = {["default"] = 2.1, ["Fly"] = 29.25, ["Ride"] = 17.07, ["Fly|Ride"] = 73.61, ["Neon"] = 6.55, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 21.66, ["Neon|Fly|Ride"] = 90.22, ["Mega"] = 57.23, ["Mega|Fly"] = 115.81, ["Mega|Ride"] = 65.61, ["Mega|Fly|Ride"] = 254.34}},
    ["rbxassetid://140565380261180"] = {name = "Galapagos Sea Lion", prices = {["default"] = 2.1, ["Ride"] = 26.53, ["Fly|Ride"] = 84.44, ["Neon"] = 2.1, ["Neon|Ride"] = 102.89, ["Neon|Fly|Ride"] = 318.3, ["Mega"] = 12.91, ["Mega|Ride"] = 48.75, ["Mega|Fly|Ride"] = 288.96}},
    ["rbxassetid://14146188240"] = {name = "Bluebottle Fly", prices = {["default"] = 2.63, ["Ride"] = 105, ["Fly|Ride"] = 139.22, ["Neon"] = 14.44, ["Mega"] = 262.5, ["Mega|Fly"] = 393.75, ["Mega|Fly|Ride"] = 516.48}},
    ["rbxassetid://15930540035"] = {name = "Sandfish", prices = {["default"] = 2.1, ["Ride"] = 56.41, ["Neon"] = 30.19, ["Neon|Ride"] = 46.12, ["Mega"] = 137.82}},
    ["rbxassetid://74774507671765"] = {name = "Island Tarsier", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Neon|Fly"] = 196.88, ["Neon|Ride"] = 32.8, ["Mega"] = 19.3, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 145.14}},
    ["rbxassetid://9678196095"] = {name = "Mouse", prices = {["default"] = 2.1, ["Fly"] = 29.25, ["Ride"] = 15.75, ["Fly|Ride"] = 78.75, ["Neon"] = 2.1, ["Neon|Fly"] = 25.23, ["Neon|Ride"] = 13.34, ["Neon|Fly|Ride"] = 37.32, ["Mega"] = 9.72, ["Mega|Ride"] = 19.06, ["Mega|Fly|Ride"] = 59.89}},
    ["rbxassetid://100695038890951"] = {name = "Basic Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13104111122"] = {name = "Piranha", prices = {["default"] = 3.94, ["Fly"] = 72.19, ["Ride"] = 217.88, ["Neon"] = 62.31}},
    ["rbxassetid://110856597065248"] = {name = "Bakeneko", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 39.38, ["Neon"] = 3.93, ["Neon|Ride"] = 37.91, ["Neon|Fly|Ride"] = 67.11, ["Mega"] = 26.25, ["Mega|Fly"] = 58.45, ["Mega|Ride"] = 41.97, ["Mega|Fly|Ride"] = 162.1}},
    ["rbxassetid://128979941112615"] = {name = "Dirty Ducky", prices = {["default"] = 2.1, ["Ride"] = 59.07, ["Neon"] = 15.7, ["Mega"] = 72.19, ["Mega|Ride"] = 231.6, ["Mega|Fly|Ride"] = 228.15}},
    ["rbxassetid://12479656052"] = {name = "Maleo Bird", prices = {["default"] = 2.63, ["Fly"] = 19.69, ["Ride"] = 20.08, ["Fly|Ride"] = 197.01, ["Neon"] = 22.98, ["Neon|Fly"] = 92.23, ["Neon|Ride"] = 90.57, ["Neon|Fly|Ride"] = 361.48, ["Mega"] = 166.67, ["Mega|Fly|Ride"] = 154.47}},
    ["rbxassetid://3200646599"] = {name = "Cat", prices = {["default"] = 2.1, ["Fly"] = 12.47, ["Ride"] = 24.81, ["Fly|Ride"] = 36.84, ["Neon"] = 2.1, ["Neon|Fly"] = 15.74, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 22.32, ["Mega"] = 10.48, ["Mega|Fly"] = 29.23, ["Mega|Ride"] = 21, ["Mega|Fly|Ride"] = 55.13}},
    ["rbxassetid://12479810452"] = {name = "Bali Starling", prices = {["default"] = 2.1, ["Fly"] = 21.68, ["Ride"] = 27.53, ["Fly|Ride"] = 50.06, ["Neon"] = 19.69, ["Neon|Ride"] = 90.57, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 154.47, ["Mega|Ride"] = 288.96, ["Mega|Fly|Ride"] = 332.07}},
    ["rbxassetid://9982819219"] = {name = "Dugong", prices = {["default"] = 13.11, ["Fly|Ride"] = 154.46, ["Neon"] = 64.31, ["Neon|Ride"] = 307.78, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 304.49, ["Mega|Ride"] = 432.9, ["Mega|Fly|Ride"] = 575.74}},
    ["rbxassetid://3181727229"] = {name = "Buffalo", prices = {["default"] = 2.1, ["Fly"] = 16.25, ["Ride"] = 15.25, ["Neon"] = 2.1, ["Neon|Fly"] = 29.25, ["Neon|Ride"] = 15.36, ["Neon|Fly|Ride"] = 50.32, ["Mega"] = 19.69, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 107.61}},
    ["rbxassetid://99694153348188"] = {name = "Urchin", prices = {["default"] = 2.1, ["Neon"] = 7.86, ["Neon|Ride"] = 62.26, ["Mega"] = 45.96, ["Mega|Fly"] = 122.19, ["Mega|Ride"] = 98.44, ["Mega|Fly|Ride"] = 307.78}},
    ["rbxassetid://84089584046947"] = {name = "Blue Butterfly", prices = {["default"] = 2.1, ["Fly|Ride"] = 131.25, ["Neon"] = 2.1, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 310.37, ["Mega"] = 31.5, ["Mega|Ride"] = 94.5, ["Mega|Fly|Ride"] = 169.41}},
    ["rbxassetid://124485808787576"] = {name = "Tegu", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 2.1, ["Neon|Fly"] = 40.69, ["Neon|Ride"] = 31.14, ["Neon|Fly|Ride"] = 52.48, ["Mega"] = 11.63, ["Mega|Ride"] = 24.92, ["Mega|Fly|Ride"] = 101.8}},
    ["rbxassetid://8938703774"] = {name = "Bullfrog", prices = {["default"] = 2.1, ["Fly"] = 29.25, ["Ride"] = 15.75, ["Fly|Ride"] = 58.98, ["Neon"] = 11.81, ["Neon|Ride"] = 23.82, ["Neon|Fly|Ride"] = 170.61, ["Mega"] = 64.95, ["Mega|Ride"] = 78.75}},
    ["rbxassetid://102746202827395"] = {name = "Hopbop", prices = {["default"] = 2.1, ["Ride"] = 101.07, ["Neon"] = 3.93, ["Mega"] = 36.75, ["Mega|Ride"] = 95.32}},
    ["rbxassetid://6498255997"] = {name = "Stingray", prices = {["default"] = 2.1, ["Fly"] = 14.44, ["Ride"] = 16.78, ["Fly|Ride"] = 34.37, ["Neon"] = 5.39, ["Neon|Fly"] = 69.27, ["Neon|Ride"] = 18.45, ["Neon|Fly|Ride"] = 89.03, ["Mega"] = 114.19, ["Mega|Ride"] = 145.03, ["Mega|Fly|Ride"] = 238.86}},
    ["rbxassetid://13104106555"] = {name = "Mosquito", prices = {["default"] = 3.93, ["Ride"] = 26.25, ["Neon|Ride"] = 288.96, ["Mega"] = 195.57, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 1190.43}},
    ["rbxassetid://5721843483"] = {name = "Ground Sloth", prices = {["default"] = 2.1, ["Fly"] = 31.5, ["Ride"] = 16.99, ["Fly|Ride"] = 38.21, ["Neon"] = 7.83, ["Neon|Fly"] = 62.78, ["Neon|Ride"] = 22.3, ["Mega"] = 154.47, ["Mega|Ride"] = 154.47, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://4506925908"] = {name = "Robin", prices = {["default"] = 6.57, ["Fly"] = 26.25, ["Ride"] = 18.34, ["Fly|Ride"] = 36.82, ["Neon"] = 11.81, ["Neon|Fly"] = 31.5, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 94.5, ["Mega"] = 136.5, ["Mega|Ride"] = 171, ["Mega|Fly|Ride"] = 160.13}},
    ["rbxassetid://10382786163"] = {name = "Sado Mole", prices = {["default"] = 2.1, ["Ride"] = 262499.99, ["Neon"] = 41.79, ["Mega"] = 215.38, ["Mega|Ride"] = 432.9}},
    ["rbxassetid://14471275373"] = {name = "Ash Zebra", prices = {["default"] = 11.8, ["Neon"] = 291.03, ["Neon|Ride"] = 288.96}},
    ["rbxassetid://15923574361"] = {name = "Armadillo", prices = {["default"] = 2.63, ["Neon"] = 72.19, ["Neon|Ride"] = 94.5, ["Mega"] = 283.5, ["Mega|Ride"] = 385}},
    ["rbxassetid://15921927876"] = {name = "Coyote", prices = {["default"] = 13.13, ["Ride"] = 32.81, ["Neon"] = 61.74, ["Neon|Ride"] = 72.19, ["Mega"] = 262.5, ["Mega|Ride"] = 368.59, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://74353184935672"] = {name = "Sheepdog Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 13.11, ["Mega|Ride"] = 63, ["Mega|Fly|Ride"] = 312.21}},
    ["rbxassetid://4748889845"] = {name = "Easter 2020 Egg", prices = {["default"] = 60.36}},
    ["rbxassetid://4752655872"] = {name = "Chick", prices = {["default"] = 3.93, ["Fly"] = 29.25, ["Ride"] = 22.31, ["Fly|Ride"] = 39.38, ["Neon"] = 40.69, ["Neon|Fly"] = 93.09, ["Neon|Ride"] = 37.91, ["Neon|Fly|Ride"] = 96.5, ["Mega"] = 236.25, ["Mega|Ride"] = 255.42, ["Mega|Fly|Ride"] = 257.25}},
    ["rbxassetid://17174085645"] = {name = "Garden Snake", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Fly|Ride"] = 61.37, ["Neon"] = 3.93, ["Neon|Ride"] = 17.33, ["Neon|Fly|Ride"] = 63, ["Mega"] = 34.13, ["Mega|Ride"] = 49.88, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://17661844380"] = {name = "Show Pony", prices = {["default"] = 2.1, ["Ride"] = 110.41, ["Fly|Ride"] = 108.24, ["Neon"] = 3.92, ["Neon|Ride"] = 26.24, ["Neon|Fly|Ride"] = 111.57, ["Mega"] = 38.06, ["Mega|Ride"] = 55.08, ["Mega|Fly|Ride"] = 321.7}},
    ["rbxassetid://8077196440"] = {name = "Walrus", prices = {["default"] = 4.34, ["Fly"] = 45.83, ["Ride"] = 27.4, ["Fly|Ride"] = 62.27, ["Neon"] = 15.75, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 129.94, ["Mega"] = 83.77, ["Mega|Fly|Ride"] = 461.07}},
    ["rbxassetid://13104118499"] = {name = "Liger", prices = {["default"] = 4.72, ["Ride"] = 32.75, ["Neon"] = 40.68, ["Neon|Ride"] = 865.77, ["Mega"] = 233.63, ["Mega|Ride"] = 265.13, ["Mega|Fly|Ride"] = 674.23}},
    ["rbxassetid://120937667166493"] = {name = "Aye Aye", prices = {["default"] = 2.1, ["Ride"] = 30.81, ["Neon"] = 2.63, ["Mega"] = 13.75, ["Mega|Ride"] = 77.44, ["Mega|Fly|Ride"] = 118.13}},
    ["rbxassetid://3199974297"] = {name = "Cracked Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15348350458"] = {name = "Beluga Whale", prices = {["default"] = 2.1, ["Fly"] = 20.74, ["Ride"] = 16.26, ["Fly|Ride"] = 72.52, ["Neon"] = 2.63, ["Neon|Fly"] = 38.58, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 62.26, ["Mega"] = 30.19, ["Mega|Fly"] = 101.74, ["Mega|Ride"] = 42, ["Mega|Fly|Ride"] = 87.94}},
    ["rbxassetid://7126719464"] = {name = "Wolpertinger", prices = {["default"] = 2.1, ["Fly"] = 17.19, ["Ride"] = 16.25, ["Fly|Ride"] = 45.93, ["Neon"] = 5.24, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 18.24, ["Neon|Fly|Ride"] = 59.74, ["Mega"] = 62.99, ["Mega|Ride"] = 114.8, ["Mega|Fly|Ride"] = 106.85}},
    ["rbxassetid://125112456358906"] = {name = "Frankenfeline", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Fly|Ride"] = 74.82, ["Neon"] = 3.84, ["Neon|Ride"] = 65.3, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 20.98, ["Mega|Ride"] = 36.75, ["Mega|Fly|Ride"] = 115.44}},
    ["rbxassetid://80556114592490"] = {name = "Japanese Snow Fairy", prices = {["default"] = 2.1, ["Neon"] = 3.91, ["Neon|Fly"] = 118.13, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 15.73, ["Mega|Fly"] = 99.74, ["Mega|Ride"] = 52.38, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://124671555129102"] = {name = "Ratatoskr", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 24.43, ["Neon"] = 2.63, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 31.5, ["Neon|Fly|Ride"] = 374.06, ["Mega"] = 21.68, ["Mega|Fly"] = 84, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 97.12}},
    ["rbxassetid://116184296449988"] = {name = "Pinkypillar", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 15.74, ["Mega|Ride"] = 112.87}},
    ["rbxassetid://74353532164157"] = {name = "Red Panda Ducky", prices = {["default"] = 2.1, ["Ride"] = 115.82, ["Neon"] = 3.56, ["Neon|Fly"] = 145.03, ["Neon|Ride"] = 93.19, ["Neon|Fly|Ride"] = 420, ["Mega"] = 19.25, ["Mega|Ride"] = 93.4}},
    ["rbxassetid://4708551264"] = {name = "Bandicoot", prices = {["default"] = 2.1, ["Fly"] = 17290.53, ["Ride"] = 16.15, ["Fly|Ride"] = 39.38, ["Neon"] = 3.86, ["Neon|Fly"] = 23.82, ["Neon|Ride"] = 19.02, ["Neon|Fly|Ride"] = 47.25, ["Mega"] = 36.71, ["Mega|Ride"] = 56.3, ["Mega|Fly|Ride"] = 99.46}},
    ["rbxassetid://12480314681"] = {name = "Malaysian Tapir", prices = {["default"] = 36.75, ["Ride"] = 53.04, ["Neon"] = 103.35, ["Mega"] = 570.33, ["Mega|Ride"] = 418.69, ["Mega|Fly|Ride"] = 561.1}},
    ["rbxassetid://17482380743"] = {name = "Classic Teapot", prices = {["default"] = 6.57, ["Ride"] = 30.18, ["Fly|Ride"] = 196.88, ["Neon"] = 57.75, ["Mega"] = 183.75}},
    ["rbxassetid://14146142724"] = {name = "Mongoose", prices = {["default"] = 2.37, ["Fly|Ride"] = 422.03, ["Neon"] = 24.93, ["Neon|Ride"] = 30.18, ["Mega"] = 150.94, ["Mega|Ride"] = 145.03, ["Mega|Fly|Ride"] = 182.2}},
    ["rbxassetid://3181727351"] = {name = "Dog", prices = {["default"] = 2.1, ["Fly"] = 12.34, ["Ride"] = 11.78, ["Fly|Ride"] = 24.45, ["Neon"] = 2.1, ["Neon|Fly"] = 19.51, ["Neon|Ride"] = 11.81, ["Neon|Fly|Ride"] = 32.82, ["Mega"] = 10.48, ["Mega|Fly"] = 21, ["Mega|Ride"] = 19.69, ["Mega|Fly|Ride"] = 53.81}},
    ["rbxassetid://14267322852"] = {name = "Angelfish", prices = {["default"] = 3.94, ["Neon"] = 21.61, ["Neon|Fly"] = 145.03, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 65.63, ["Mega|Ride"] = 137.82, ["Mega|Fly|Ride"] = 216.45}},
    ["rbxassetid://110130591707207"] = {name = "California Condor", prices = {["default"] = 2.1, ["Ride"] = 31.49, ["Neon"] = 2.1, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 32.48, ["Neon|Fly|Ride"] = 78.61, ["Mega"] = 11.82, ["Mega|Ride"] = 45.89, ["Mega|Fly|Ride"] = 214.6}},
    ["rbxassetid://123567499475377"] = {name = "Forest Sprite", prices = {["default"] = 2.1, ["Ride"] = 56.3, ["Neon"] = 2.1, ["Neon|Fly"] = 42, ["Mega"] = 10.76, ["Mega|Ride"] = 98.44}},
    ["rbxassetid://8663441035"] = {name = "Lunar White Tiger", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Fly|Ride"] = 49.32, ["Neon"] = 11.54, ["Neon|Fly"] = 76.9, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 112.88, ["Mega"] = 97.29, ["Mega|Ride"] = 141.75, ["Mega|Fly|Ride"] = 258.65}},
    ["rbxassetid://16000498338"] = {name = "Groundhog", prices = {["default"] = 335.26, ["Ride"] = 245.7, ["Fly|Ride"] = 393.75, ["Neon"] = 1043.25, ["Neon|Ride"] = 1154.72, ["Neon|Fly|Ride"] = 938.28, ["Mega"] = 8657.61, ["Mega|Fly|Ride"] = 4328.81}},
    ["rbxassetid://73268582142443"] = {name = "Kelp Raider", prices = {["default"] = 2.63, ["Fly|Ride"] = 154.46, ["Neon"] = 7.87, ["Neon|Ride"] = 47.25, ["Mega"] = 91.87, ["Mega|Fly|Ride"] = 393.37}},
    ["rbxassetid://16369178617"] = {name = "Ornate Horned Frog", prices = {["default"] = 3.93, ["Fly"] = 103.68, ["Ride"] = 36.75, ["Neon"] = 15.89, ["Neon|Ride"] = 80.1, ["Neon|Fly|Ride"] = 257.25, ["Mega"] = 229.45, ["Mega|Ride"] = 410.37, ["Mega|Fly|Ride"] = 415.12}},
    ["rbxassetid://6245080170"] = {name = "Lunar Ox", prices = {["default"] = 2.1, ["Fly"] = 22.32, ["Ride"] = 14.22, ["Fly|Ride"] = 42.81, ["Neon"] = 5.25, ["Neon|Fly"] = 43.32, ["Neon|Ride"] = 23.84, ["Neon|Fly|Ride"] = 61.69, ["Mega"] = 57.75, ["Mega|Ride"] = 67.11, ["Mega|Fly|Ride"] = 115.81}},
    ["rbxassetid://92652981666929"] = {name = "Starmite", prices = {["default"] = 2.1, ["Fly"] = 36.82, ["Ride"] = 22.32, ["Fly|Ride"] = 125.56, ["Neon"] = 8.49, ["Neon|Fly"] = 43.3, ["Neon|Ride"] = 91.88, ["Mega"] = 277.06, ["Mega|Ride"] = 288.96}},
    ["rbxassetid://9482496753"] = {name = "King Penguin", prices = {["default"] = 3.82, ["Fly"] = 26.24, ["Ride"] = 16.42, ["Fly|Ride"] = 42.23, ["Neon"] = 24.94, ["Neon|Ride"] = 67.11, ["Neon|Fly|Ride"] = 92.53, ["Mega"] = 144.38, ["Mega|Ride"] = 261.92, ["Mega|Fly|Ride"] = 274.89}},
    ["rbxassetid://10489161125"] = {name = "Tanuki", prices = {["default"] = 4.87, ["Ride"] = 43.34, ["Fly|Ride"] = 246.75, ["Neon"] = 45.47, ["Neon|Fly|Ride"] = 642.85, ["Mega"] = 189, ["Mega|Ride"] = 229.45, ["Mega|Fly|Ride"] = 366.45}},
    ["rbxassetid://7126720060"] = {name = "Wyvern", prices = {["default"] = 2.1, ["Fly"] = 16.25, ["Ride"] = 17.07, ["Fly|Ride"] = 41.15, ["Neon"] = 36.75, ["Neon|Fly"] = 41.13, ["Neon|Ride"] = 32.48, ["Neon|Fly|Ride"] = 59.83, ["Mega"] = 233.63, ["Mega|Ride"] = 279.22, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://4506925800"] = {name = "Swan", prices = {["default"] = 65.54, ["Fly"] = 101.85, ["Ride"] = 91.8, ["Fly|Ride"] = 111.55, ["Neon"] = 361.48, ["Neon|Fly"] = 394.42, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 396.03, ["Mega|Ride"] = 1444.69, ["Mega|Fly|Ride"] = 1471.32}},
    ["rbxassetid://13621428133"] = {name = "Tortuga de la Isla", prices = {["default"] = 248.06, ["Fly"] = 385.02, ["Ride"] = 246.75, ["Fly|Ride"] = 393.99, ["Neon|Ride"] = 1089.79, ["Neon|Fly|Ride"] = 993.48, ["Mega"] = 10822.01, ["Mega|Fly|Ride"] = 4184.87}},
    ["rbxassetid://6684832189"] = {name = "Lamb", prices = {["default"] = 72.19, ["Fly"] = 84, ["Ride"] = 97.43, ["Fly|Ride"] = 145.04, ["Neon"] = 367.5, ["Neon|Ride"] = 411.25, ["Neon|Fly|Ride"] = 350.11, ["Mega|Fly|Ride"] = 1254.29}},
    ["rbxassetid://122365328950491"] = {name = "Blossom Snake", prices = {["default"] = 6.57, ["Ride"] = 23.07, ["Fly|Ride"] = 95.26, ["Neon"] = 20.53, ["Neon|Ride"] = 61.03, ["Neon|Fly|Ride"] = 307.78, ["Mega"] = 128.07, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://14360919997"] = {name = "Toasty Red Panda", prices = {["default"] = 14.44, ["Ride"] = 23.97, ["Fly|Ride"] = 136.55, ["Neon"] = 42.88, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 288.96, ["Mega"] = 302.43, ["Mega|Ride"] = 311.19, ["Mega|Fly|Ride"] = 411.25}},
    ["rbxassetid://3181727278"] = {name = "Rabbit", prices = {["default"] = 2.1, ["Fly"] = 30.55, ["Ride"] = 16, ["Fly|Ride"] = 43.05, ["Neon"] = 3.93, ["Neon|Ride"] = 23.61, ["Neon|Fly|Ride"] = 76.85, ["Mega"] = 39.38, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 122.31}},
    ["rbxassetid://14782579567"] = {name = "Nightmare Owl", prices = {["default"] = 3.94, ["Fly"] = 42, ["Ride"] = 19.5, ["Fly|Ride"] = 65.63, ["Neon"] = 28.88, ["Neon|Ride"] = 89.18, ["Neon|Fly|Ride"] = 101.74, ["Mega"] = 259.74, ["Mega|Ride"] = 1194.16, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://6498256342"] = {name = "Narwhal", prices = {["default"] = 2.1, ["Fly"] = 26.84, ["Ride"] = 16.25, ["Fly|Ride"] = 45.94, ["Neon"] = 15.74, ["Neon|Ride"] = 29.24, ["Neon|Fly|Ride"] = 91.49, ["Mega"] = 131.25, ["Mega|Ride"] = 129.83, ["Mega|Fly|Ride"] = 201.3}},
    ["rbxassetid://9227407648"] = {name = "Ibex", prices = {["default"] = 3.94, ["Ride"] = 21.66, ["Fly|Ride"] = 328.13, ["Neon"] = 31.14, ["Neon|Ride"] = 91.88, ["Mega"] = 262.56, ["Mega|Fly|Ride"] = 324.68}},
    ["rbxassetid://16440727263"] = {name = "Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 29.25, ["Ride"] = 15.69, ["Neon"] = 2.1, ["Neon|Ride"] = 16.26, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 11.82, ["Mega|Ride"] = 31.14, ["Mega|Fly|Ride"] = 81.38}},
    ["rbxassetid://10318106327"] = {name = "Yellow Butterfly", prices = {["default"] = 2.63, ["Fly"] = 27.78, ["Ride"] = 26.25, ["Fly|Ride"] = 43.31, ["Neon"] = 13.13, ["Neon|Fly"] = 72.52, ["Neon|Ride"] = 30.64, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 103.69, ["Mega|Ride"] = 129.88, ["Mega|Fly|Ride"] = 173.25}},
    ["rbxassetid://13894169749"] = {name = "Black Kite", prices = {["default"] = 2.1, ["Fly"] = 28.61, ["Ride"] = 19.5, ["Fly|Ride"] = 91.88, ["Neon"] = 17.3, ["Neon|Ride"] = 58.45, ["Neon|Fly|Ride"] = 108.24, ["Mega"] = 108.24, ["Mega|Fly|Ride"] = 271.69}},
    ["rbxassetid://4506925595"] = {name = "Polar Bear", prices = {["default"] = 111.3, ["Ride"] = 153.57, ["Fly|Ride"] = 205.64, ["Neon"] = 668.52, ["Neon|Fly"] = 526.32, ["Neon|Ride"] = 531.37, ["Neon|Fly|Ride"] = 523.69, ["Mega|Fly|Ride"] = 1688.49}},
    ["rbxassetid://14639006189"] = {name = "Canada Goose", prices = {["default"] = 13.13, ["Neon"] = 47.65, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 909.06, ["Mega"] = 281.91, ["Mega|Ride"] = 405.57, ["Mega|Fly|Ride"] = 409.08}},
    ["rbxassetid://5721844402"] = {name = "Triceratops", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 16.94, ["Fly|Ride"] = 69.64, ["Neon"] = 10.5, ["Neon|Fly"] = 154.47, ["Neon|Ride"] = 30.51, ["Neon|Fly|Ride"] = 96.87, ["Mega"] = 244.39, ["Mega|Ride"] = 209.96, ["Mega|Fly|Ride"] = 237.02}},
    ["rbxassetid://83805820117149"] = {name = "Golden Jaguar", prices = {["default"] = 18.36, ["Ride"] = 104.42, ["Fly|Ride"] = 205.41, ["Neon"] = 80.36, ["Neon|Ride"] = 145.03, ["Neon|Fly|Ride"] = 288.96, ["Mega"] = 409.73, ["Mega|Ride"] = 426.57, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://13936754497"] = {name = "Pinocchio", prices = {["default"] = 3.89}},
    ["rbxassetid://17059776562"] = {name = "Ankylosaurus", prices = {["default"] = 6.92, ["Ride"] = 24.08, ["Neon"] = 59.06, ["Neon|Fly|Ride"] = 615.54, ["Mega"] = 428.56, ["Mega|Ride"] = 357.14, ["Mega|Fly|Ride"] = 749.53}},
    ["rbxassetid://3181727813"] = {name = "Horse", prices = {["default"] = 37.92, ["Fly"] = 42, ["Ride"] = 42, ["Fly|Ride"] = 64.96, ["Neon|Fly"] = 101818.18, ["Neon|Ride"] = 188.45, ["Neon|Fly|Ride"] = 160.18, ["Mega"] = 2164.42, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 576.19}},
    ["rbxassetid://101098195340953"] = {name = "Mexican Wolf", prices = {["default"] = 2.1, ["Ride"] = 23.82, ["Neon"] = 2.63, ["Neon|Ride"] = 30.18, ["Neon|Fly|Ride"] = 112.07, ["Mega"] = 25.38, ["Mega|Fly"] = 246.77, ["Mega|Ride"] = 71.74, ["Mega|Fly|Ride"] = 198.84}},
    ["rbxassetid://13894408663"] = {name = "Seagull", prices = {["default"] = 3.73, ["Fly"] = 39.38, ["Ride"] = 38.96, ["Neon"] = 31.14, ["Neon|Fly|Ride"] = 170.61, ["Mega"] = 220.79, ["Mega|Fly"] = 385, ["Mega|Fly|Ride"] = 229.45}},
    ["rbxassetid://6998403532"] = {name = "Sasquatch", prices = {["default"] = 3.14, ["Fly"] = 28.6, ["Ride"] = 19.43, ["Fly|Ride"] = 50.9, ["Neon"] = 15.8, ["Neon|Ride"] = 24.13, ["Neon|Fly|Ride"] = 63, ["Mega"] = 129.88, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 240.56}},
    ["rbxassetid://108348392849720"] = {name = "Water Opossum", prices = {["default"] = 2.1, ["Ride"] = 65.63, ["Fly|Ride"] = 128.8, ["Neon"] = 2.63, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 86.59, ["Mega"] = 32.48, ["Mega|Ride"] = 56.44, ["Mega|Fly|Ride"] = 222.92}},
    ["rbxassetid://11758575705"] = {name = "Moon Rabbit", prices = {["default"] = 30.19, ["Ride"] = 72.5, ["Neon"] = 160.18, ["Neon|Ride"] = 225.75, ["Mega"] = 679.88, ["Mega|Ride"] = 729.74, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://15922874831"] = {name = "Roadrunner", prices = {["default"] = 6.95, ["Fly"] = 65.63, ["Ride"] = 21.66, ["Fly|Ride"] = 170.62, ["Neon"] = 99.65, ["Mega"] = 207.38, ["Mega|Ride"] = 198.02, ["Mega|Fly|Ride"] = 970.78}},
    ["rbxassetid://6060988175"] = {name = "Snowman", prices = {["default"] = 2.1, ["Fly"] = 32.79, ["Ride"] = 22.02, ["Fly|Ride"] = 43.34, ["Neon"] = 14.38, ["Neon|Fly"] = 101.74, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 82.26, ["Mega"] = 196.67, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://12720029414"] = {name = "Wood Pigeon", prices = {["default"] = 89.92, ["Fly"] = 433.13, ["Ride"] = 142.88, ["Neon"] = 18316.2, ["Mega|Ride"] = 1753.5, ["Mega|Fly|Ride"] = 1742.48}},
    ["rbxassetid://136340738568203"] = {name = "Mr Whiskerpips", prices = {["default"] = 9.16, ["Ride"] = 28.67, ["Fly|Ride"] = 65.63, ["Neon"] = 64.32, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 145.03, ["Mega"] = 246.75, ["Mega|Ride"] = 286.12, ["Mega|Fly|Ride"] = 314.94}},
    ["rbxassetid://127204329704553"] = {name = "German Shepherd", prices = {["default"] = 52.5, ["Ride"] = 135.19, ["Fly|Ride"] = 226.84, ["Neon"] = 223.12, ["Neon|Ride"] = 261.66, ["Neon|Fly|Ride"] = 397.47, ["Mega"] = 1038.93, ["Mega|Ride"] = 915.47, ["Mega|Fly|Ride"] = 1031.64}},
    ["rbxassetid://99868640713300"] = {name = "Puptune", prices = {["default"] = 20.56, ["Ride"] = 54.42, ["Fly|Ride"] = 7040.18, ["Neon"] = 104.99, ["Neon|Ride"] = 145.03, ["Neon|Fly|Ride"] = 228.67, ["Mega"] = 423.03, ["Mega|Ride"] = 374.07, ["Mega|Fly|Ride"] = 523.69}},
    ["rbxassetid://9993276067"] = {name = "2022 Uplift Butterfly", prices = {["default"] = 35.44, ["Fly"] = 64.96, ["Ride"] = 31.14, ["Neon|Ride"] = 64.95, ["Neon|Fly|Ride"] = 211.8, ["Mega|Ride"] = 541.11, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://136574776317301"] = {name = "Sweetheart Rat", prices = {["default"] = 14.01, ["Ride"] = 47.55, ["Fly|Ride"] = 288.96, ["Neon"] = 91.12, ["Neon|Ride"] = 101.74, ["Neon|Fly|Ride"] = 274.89, ["Mega"] = 287.84, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 531.57}},
    ["rbxassetid://17649489402"] = {name = "Cow Calf", prices = {["default"] = 10.16, ["Ride"] = 43.31, ["Neon"] = 60.38, ["Neon|Ride"] = 56.44, ["Neon|Fly|Ride"] = 288.96, ["Mega"] = 227.07, ["Mega|Ride"] = 322.76, ["Mega|Fly|Ride"] = 372}},
    ["rbxassetid://77869404304609"] = {name = "Budgie Witch", prices = {["default"] = 2.1, ["Fly"] = 55.13, ["Ride"] = 72.53, ["Neon"] = 2.1, ["Neon|Fly"] = 29.23, ["Neon|Ride"] = 39.38, ["Mega"] = 11.82, ["Mega|Fly|Ride"] = 721.84}},
    ["rbxassetid://111676861947081"] = {name = "The Black Dog", prices = {["default"] = 5.39, ["Ride"] = 209.99, ["Neon"] = 15.73, ["Neon|Ride"] = 72.52, ["Mega"] = 85.32, ["Mega|Ride"] = 194.81, ["Mega|Fly|Ride"] = 1010.8}},
    ["rbxassetid://13104122472"] = {name = "Borhyaena Gigantica", prices = {["default"] = 3.89, ["Neon"] = 20.97, ["Neon|Ride"] = 58.45, ["Mega"] = 336, ["Mega|Fly|Ride"] = 392.7}},
    ["rbxassetid://105232492496005"] = {name = "Firefighter Gibbon", prices = {["default"] = 3.94, ["Ride"] = 58.47, ["Neon"] = 15.75, ["Neon|Ride"] = 78.73, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 90.83, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 498.1}},
    ["rbxassetid://3409443514"] = {name = "Elephant", prices = {["default"] = 626.38, ["Ride"] = 654.94, ["Fly|Ride"] = 751.2, ["Neon|Ride"] = 1575.7, ["Neon|Fly|Ride"] = 1706.25, ["Mega|Fly|Ride"] = 5878.95}},
    ["rbxassetid://10137833682"] = {name = "Brown-Chested Pheasant", prices = {["default"] = 9.19, ["Fly"] = 58.47, ["Ride"] = 28.14, ["Fly|Ride"] = 71.48, ["Neon"] = 58.45, ["Neon|Ride"] = 81.48, ["Neon|Fly|Ride"] = 108.24, ["Mega"] = 219.63, ["Mega|Ride"] = 274.89}},
    ["rbxassetid://12490691849"] = {name = "Gecko", prices = {["default"] = 13, ["Fly"] = 70.88, ["Ride"] = 22.98, ["Fly|Ride"] = 69.18, ["Neon"] = 40.66, ["Neon|Fly"] = 315, ["Neon|Ride"] = 79.36, ["Neon|Fly|Ride"] = 78.73, ["Mega"] = 270.38, ["Mega|Ride"] = 254.26, ["Mega|Fly|Ride"] = 336}},
    ["rbxassetid://9913459163"] = {name = "Trapdoor Snail", prices = {["default"] = 3.91, ["Ride"] = 36.38, ["Fly|Ride"] = 324.68, ["Neon"] = 22.32, ["Neon|Fly|Ride"] = 108.24, ["Mega"] = 302.54, ["Mega|Ride"] = 287.87, ["Mega|Fly|Ride"] = 457.42}},
    ["rbxassetid://124413732651376"] = {name = "Gumball Caterpillar", prices = {["default"] = 2.1, ["Fly"] = 32.49, ["Ride"] = 29.25, ["Fly|Ride"] = 108.35, ["Neon"] = 7.74, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 105, ["Mega"] = 59.07, ["Mega|Ride"] = 93.19, ["Mega|Fly|Ride"] = 191.63}},
    ["rbxassetid://96107383056013"] = {name = "Gummy Guana", prices = {["default"] = 2.1, ["Ride"] = 25.99, ["Neon"] = 2.1, ["Neon|Ride"] = 40.15, ["Mega"] = 16.25, ["Mega|Fly|Ride"] = 239.43}},
    ["rbxassetid://3261465951"] = {name = "Pet Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://11245006051"] = {name = "Therapy Dog", prices = {["default"] = 7.04, ["Fly|Ride"] = 58.45, ["Neon"] = 71.45, ["Neon|Ride"] = 66.93, ["Neon|Fly|Ride"] = 214.41, ["Mega"] = 412.79, ["Mega|Ride"] = 332.26, ["Mega|Fly|Ride"] = 929.14}},
    ["rbxassetid://76323474173289"] = {name = "Kelp Crewmate", prices = {["default"] = 2.1, ["Neon"] = 6.46, ["Neon|Ride"] = 64.95, ["Mega"] = 34.64, ["Mega|Ride"] = 141.85, ["Mega|Fly|Ride"] = 356.35}},
    ["rbxassetid://14978701264"] = {name = "Scarecrow Horse", prices = {["default"] = 2.1, ["Fly"] = 42.31, ["Ride"] = 24.62, ["Fly|Ride"] = 262.5, ["Neon"] = 10.69, ["Neon|Fly"] = 42, ["Neon|Ride"] = 45.47, ["Neon|Fly|Ride"] = 194.99, ["Mega"] = 106.14, ["Mega|Ride"] = 98.49, ["Mega|Fly|Ride"] = 206.72}},
    ["rbxassetid://3409443801"] = {name = "Lion", prices = {["default"] = 561.75, ["Ride"] = 563.07, ["Fly|Ride"] = 721.84, ["Neon"] = 2420.5, ["Neon|Ride"] = 1571.06, ["Neon|Fly|Ride"] = 1968.75, ["Mega|Fly|Ride"] = 6782.16}},
    ["rbxassetid://13979014954"] = {name = "Fossa", prices = {["default"] = 7.87, ["Fly"] = 196.88, ["Ride"] = 65.63, ["Neon"] = 32.82, ["Neon|Ride"] = 129.88, ["Mega|Fly|Ride"] = 432.9}},
    ["rbxassetid://137886461285917"] = {name = "Angus Cow", prices = {["default"] = 2.1, ["Neon"] = 3.82, ["Neon|Ride"] = 64.95, ["Neon|Fly|Ride"] = 99.58, ["Mega"] = 32.81, ["Mega|Fly"] = 124.69, ["Mega|Ride"] = 69.3, ["Mega|Fly|Ride"] = 186.38}},
    ["rbxassetid://128343324254978"] = {name = "Blue Cat", prices = {["default"] = 2.1, ["Ride"] = 216.57, ["Neon"] = 3.73, ["Neon|Ride"] = 65.49, ["Mega"] = 18.38, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 371.46}},
    ["rbxassetid://79274485636628"] = {name = "Indian Flying Fox", prices = {["default"] = 7.86, ["Fly"] = 60.38, ["Ride"] = 28.87, ["Fly|Ride"] = 72.19, ["Neon"] = 62.26, ["Neon|Ride"] = 70.39, ["Neon|Fly|Ride"] = 154.88, ["Mega"] = 276.54, ["Mega|Fly"] = 288.96, ["Mega|Ride"] = 248.33, ["Mega|Fly|Ride"] = 288.47}},
    ["rbxassetid://96039704958671"] = {name = "Singularity Pisces", prices = {["default"] = 8.7, ["Neon"] = 62.26, ["Neon|Fly|Ride"] = 855.75, ["Mega"] = 1298.66, ["Mega|Ride"] = 774.87, ["Mega|Fly|Ride"] = 954.85}},
    ["rbxassetid://12489494348"] = {name = "Komodo Dragon", prices = {["default"] = 11.81, ["Neon"] = 131.25, ["Mega"] = 582.75, ["Mega|Fly|Ride"] = 922.13}},
    ["rbxassetid://14360919129"] = {name = "Flaming Zebra", prices = {["default"] = 30.19, ["Ride"] = 52.5, ["Fly|Ride"] = 65.63, ["Neon|Ride"] = 125.94, ["Neon|Fly|Ride"] = 281.53, ["Mega"] = 506.63, ["Mega|Ride"] = 613.62, ["Mega|Fly|Ride"] = 626.07}},
    ["rbxassetid://108242367048842"] = {name = "Honey Badger", prices = {["default"] = 822.18, ["Ride"] = 425.58, ["Fly|Ride"] = 642.85, ["Neon"] = 3030.17, ["Neon|Ride"] = 1903.13, ["Neon|Fly|Ride"] = 1876.55, ["Mega|Fly|Ride"] = 3543.75}},
    ["rbxassetid://11119262646"] = {name = "Evil Chickatrice", prices = {["default"] = 5.1, ["Fly"] = 39.35, ["Ride"] = 17.07, ["Fly|Ride"] = 101.75, ["Neon"] = 52.5, ["Neon|Ride"] = 43.3, ["Neon|Fly|Ride"] = 154.47, ["Mega|Ride"] = 252.04, ["Mega|Fly|Ride"] = 1082.22}},
    ["rbxassetid://120631772928905"] = {name = "Subzero Scorpion", prices = {["default"] = 3.54, ["Ride"] = 22.32, ["Fly|Ride"] = 288.96, ["Neon"] = 46.12, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 94.17, ["Mega"] = 1298.66, ["Mega|Fly|Ride"] = 1227.22}},
    ["rbxassetid://70394243440806"] = {name = "Ghostly Cat", prices = {["default"] = 7.27, ["Ride"] = 29.25, ["Fly|Ride"] = 145.03, ["Neon"] = 24.94, ["Neon|Ride"] = 81.18, ["Neon|Fly|Ride"] = 184.45, ["Mega"] = 196.88, ["Mega|Ride"] = 220.5, ["Mega|Fly|Ride"] = 402.59}},
    ["rbxassetid://108186720416551"] = {name = "Storm Condor", prices = {["default"] = 2.1, ["Ride"] = 20.77, ["Fly|Ride"] = 70.96, ["Neon"] = 5.96, ["Neon|Ride"] = 105, ["Mega"] = 45.94, ["Mega|Ride"] = 101.07, ["Mega|Fly|Ride"] = 194.81}},
    ["rbxassetid://11181152874"] = {name = "Mule", prices = {["default"] = 48.58, ["Ride"] = 105, ["Neon"] = 233.94, ["Neon|Ride"] = 279.22, ["Neon|Fly|Ride"] = 323.59, ["Mega"] = 2493.75, ["Mega|Ride"] = 1154.72, ["Mega|Fly|Ride"] = 948.04}},
    ["rbxassetid://94781392732758"] = {name = "Onza", prices = {["default"] = 2.55, ["Fly"] = 72.53, ["Ride"] = 22.25, ["Fly|Ride"] = 108.25, ["Neon"] = 8.67, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 32.8, ["Neon|Fly|Ride"] = 123.35, ["Mega"] = 90.92, ["Mega|Fly"] = 163.44, ["Mega|Ride"] = 92.1, ["Mega|Fly|Ride"] = 166.73}},
    ["rbxassetid://102763887893057"] = {name = "Cherub Chipmunk", prices = {["default"] = 2.1, ["Fly"] = 72.53, ["Ride"] = 21.66, ["Neon"] = 5.25, ["Neon|Ride"] = 43.3, ["Neon|Fly|Ride"] = 101.74, ["Mega"] = 51.19, ["Mega|Ride"] = 73.34, ["Mega|Fly|Ride"] = 215.56}},
    ["rbxassetid://104845330408668"] = {name = "Icy Porcupine", prices = {["default"] = 2.1, ["Ride"] = 21.66, ["Fly|Ride"] = 262.5, ["Neon"] = 6.93, ["Neon|Ride"] = 145.03, ["Neon|Fly|Ride"] = 471.19, ["Mega"] = 62.76, ["Mega|Ride"] = 84, ["Mega|Fly|Ride"] = 210.16}},
    ["rbxassetid://12597275903"] = {name = "White Sand Dollar", prices = {["default"] = 76.13, ["Fly"] = 145.04, ["Ride"] = 93.02, ["Fly|Ride"] = 154.46, ["Neon"] = 276.64, ["Neon|Fly"] = 432.9, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 563.73, ["Mega|Fly|Ride"] = 1229.88}},
    ["rbxassetid://9901393350"] = {name = "Irish Water Spaniel", prices = {["default"] = 354.23, ["Ride"] = 351.75, ["Fly|Ride"] = 1082.22, ["Neon|Ride"] = 2597.3, ["Neon|Fly|Ride"] = 1318.14, ["Mega"] = 12986.42, ["Mega|Fly|Ride"] = 5250}},
    ["rbxassetid://128640048014369"] = {name = "River Otter", prices = {["default"] = 6.57, ["Ride"] = 123.4, ["Neon"] = 15.73, ["Neon|Ride"] = 136.37, ["Mega"] = 79.99, ["Mega|Ride"] = 194.25, ["Mega|Fly|Ride"] = 405.77}},
    ["rbxassetid://138984599254588"] = {name = "Tree Sasquatch", prices = {["default"] = 2.63, ["Ride"] = 32.94, ["Neon"] = 10.84, ["Neon|Ride"] = 52.5, ["Mega"] = 64.98, ["Mega|Ride"] = 123.38, ["Mega|Fly|Ride"] = 261.85}},
    ["rbxassetid://15870220155"] = {name = "Vulture", prices = {["default"] = 3.93, ["Ride"] = 53.82, ["Neon"] = 131.25, ["Mega"] = 286.13, ["Mega|Fly|Ride"] = 324.68}},
    ["rbxassetid://7734902490"] = {name = "Halloween Black Mummy Cat", prices = {["default"] = 2.1, ["Ride"] = 18.24, ["Fly|Ride"] = 43.32, ["Neon"] = 5.25, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 98.44, ["Mega"] = 46.15, ["Mega|Ride"] = 65.92, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://116677376014234"] = {name = "Sunflower Friend", prices = {["default"] = 2.1, ["Ride"] = 164.47, ["Neon"] = 9.18, ["Mega"] = 24.93}},
    ["rbxassetid://13186022212"] = {name = "Grinmoire", prices = {["default"] = 2.1, ["Fly"] = 57.31, ["Ride"] = 17.05, ["Fly|Ride"] = 76.86, ["Neon"] = 2.63, ["Neon|Ride"] = 19.04, ["Neon|Fly|Ride"] = 58.45, ["Mega"] = 44.63, ["Mega|Ride"] = 45.91, ["Mega|Fly|Ride"] = 139.28}},
    ["rbxassetid://11119263014"] = {name = "Chickatrice", prices = {["default"] = 2.1, ["Fly"] = 49.64, ["Ride"] = 16.95, ["Fly|Ride"] = 49.88, ["Neon"] = 10.48, ["Neon|Ride"] = 31.5, ["Neon|Fly|Ride"] = 86.59, ["Mega"] = 187.2, ["Mega|Ride"] = 111.57, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://13104110160"] = {name = "Blue Ringed Octopus", prices = {["default"] = 65.6, ["Fly"] = 78.75, ["Ride"] = 145.04, ["Fly|Ride"] = 145.03, ["Neon|Ride"] = 216.45, ["Mega"] = 575.74, ["Mega|Ride"] = 472.5, ["Mega|Fly|Ride"] = 805.17}},
    ["rbxassetid://16088265753"] = {name = "Flaming Fox", prices = {["default"] = 78.75, ["Ride"] = 78.68, ["Fly|Ride"] = 208.69, ["Neon"] = 718.59, ["Neon|Ride"] = 393.74, ["Neon|Fly|Ride"] = 792.19, ["Mega|Ride"] = 3241.88, ["Mega|Fly|Ride"] = 1780.24}},
    ["rbxassetid://84105347355723"] = {name = "Gibbon", prices = {["default"] = 2.1, ["Ride"] = 19.28, ["Fly|Ride"] = 131.25, ["Neon"] = 3.94, ["Neon|Ride"] = 36.27, ["Mega"] = 28.88, ["Mega|Ride"] = 74.6, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://9543194411"] = {name = "Swordfish", prices = {["default"] = 2.1, ["Fly"] = 16.74, ["Ride"] = 15.68, ["Fly|Ride"] = 49.81, ["Neon"] = 2.63, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 42, ["Mega"] = 35.43, ["Mega|Ride"] = 76.1, ["Mega|Fly|Ride"] = 72.52}},
    ["rbxassetid://11706157391"] = {name = "Steppe Lion", prices = {["default"] = 7.87, ["Ride"] = 46.55, ["Fly|Ride"] = 1312.5, ["Neon"] = 77.21, ["Neon|Ride"] = 432.9, ["Mega"] = 460.69, ["Mega|Ride"] = 417.37, ["Mega|Fly|Ride"] = 634.6}},
    ["rbxassetid://18119064023"] = {name = "Bald Eagle", prices = {["default"] = 375.89, ["Ride"] = 410.22, ["Fly|Ride"] = 433.13, ["Neon|Ride"] = 1154.72, ["Neon|Fly|Ride"] = 1496.7, ["Mega|Fly|Ride"] = 4042.03}},
    ["rbxassetid://6060991172"] = {name = "Lynx", prices = {["default"] = 23.62, ["Fly"] = 217.88, ["Ride"] = 74.11, ["Fly|Ride"] = 289, ["Neon"] = 206.72, ["Neon|Ride"] = 141.8, ["Neon|Fly|Ride"] = 223.13, ["Mega|Ride"] = 765.33, ["Mega|Fly|Ride"] = 1082.22}},
    ["rbxassetid://10614198346"] = {name = "Pomeranian", prices = {["default"] = 2.1, ["Ride"] = 20.58, ["Fly|Ride"] = 145.03, ["Neon"] = 10.5, ["Neon|Ride"] = 43.32, ["Mega"] = 69.18, ["Mega|Ride"] = 109.45, ["Mega|Fly|Ride"] = 324.68}},
    ["rbxassetid://13663102008"] = {name = "Angler Fish", prices = {["default"] = 2.1, ["Fly"] = 212.09, ["Ride"] = 115.82, ["Neon"] = 108.81, ["Mega"] = 283.81}},
    ["rbxassetid://5067925193"] = {name = "Toy Monkey", prices = {["default"] = 45.62, ["Fly"] = 264.1, ["Ride"] = 64.96, ["Fly|Ride"] = 141.75, ["Neon|Ride"] = 1008.62, ["Neon|Fly|Ride"] = 206.07, ["Mega"] = 2597.3, ["Mega|Ride"] = 981.58, ["Mega|Fly|Ride"] = 1298.66}},
    ["rbxassetid://15698960105"] = {name = "Kookaburra", prices = {["default"] = 101.75, ["Fly"] = 105, ["Ride"] = 124.69, ["Fly|Ride"] = 432.9, ["Neon"] = 519.75, ["Neon|Ride"] = 461.07, ["Neon|Fly|Ride"] = 433.13, ["Mega"] = 3175.19, ["Mega|Fly|Ride"] = 2100}},
    ["rbxassetid://14266900917"] = {name = "Ring-tailed Lemur", prices = {["default"] = 288.06, ["Fly"] = 515.2, ["Ride"] = 312.38, ["Fly|Ride"] = 662.82, ["Neon"] = 1050, ["Neon|Ride"] = 1010.8, ["Neon|Fly|Ride"] = 1136.33, ["Mega"] = 5050.64, ["Mega|Fly|Ride"] = 3561.13}},
    ["rbxassetid://10467419131"] = {name = "Leopard Cat", prices = {["default"] = 23.82, ["Ride"] = 53.82, ["Neon"] = 107.33, ["Neon|Ride"] = 98.43, ["Mega"] = 577.9, ["Mega|Ride"] = 472.5, ["Mega|Fly|Ride"] = 546}},
    ["rbxassetid://6498256485"] = {name = "Crab", prices = {["default"] = 2.1, ["Fly"] = 26.24, ["Ride"] = 15.74, ["Fly|Ride"] = 39.38, ["Neon"] = 7.85, ["Neon|Fly"] = 72.52, ["Neon|Ride"] = 23.84, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 82.26, ["Mega|Ride"] = 90.56, ["Mega|Fly|Ride"] = 239.18}},
    ["rbxassetid://5721843587"] = {name = "Glyptodon", prices = {["default"] = 4.34, ["Fly"] = 29.91, ["Ride"] = 18.38, ["Fly|Ride"] = 61, ["Neon"] = 19.5, ["Neon|Ride"] = 39.9, ["Neon|Fly|Ride"] = 142.94, ["Mega"] = 215.19, ["Mega|Ride"] = 340.04, ["Mega|Fly|Ride"] = 280.49}},
    ["rbxassetid://13979141397"] = {name = "Giant Anteater", prices = {["default"] = 346.5, ["Ride"] = 367.5, ["Fly|Ride"] = 433.13, ["Neon"] = 1181.25, ["Neon|Ride"] = 1400.44, ["Neon|Fly|Ride"] = 1113.48, ["Mega|Fly|Ride"] = 5916.41}},
    ["rbxassetid://109730629255705"] = {name = "Ruddy Duck", prices = {["default"] = 2.1, ["Ride"] = 43.31, ["Neon"] = 6.56, ["Neon|Fly|Ride"] = 118125, ["Mega"] = 32.8, ["Mega|Ride"] = 187.2}},
    ["rbxassetid://6498259006"] = {name = "Clownfish", prices = {["default"] = 3.82, ["Fly"] = 58.47, ["Ride"] = 19.69, ["Neon"] = 26.23, ["Neon|Ride"] = 36.72, ["Neon|Fly|Ride"] = 97.05, ["Mega"] = 142.87, ["Mega|Ride"] = 145.03, ["Mega|Fly|Ride"] = 246.21}},
    ["rbxassetid://11758569695"] = {name = "Amami Rabbit", prices = {["default"] = 23.07, ["Ride"] = 95.37, ["Fly|Ride"] = 211.32, ["Neon"] = 94.42, ["Neon|Ride"] = 114.8, ["Neon|Fly|Ride"] = 223.13, ["Mega"] = 649.34, ["Mega|Ride"] = 508.98, ["Mega|Fly|Ride"] = 603.88}},
    ["rbxassetid://11505509482"] = {name = "Ice Wolf", prices = {["default"] = 65.63, ["Fly"] = 101.75, ["Ride"] = 88.99, ["Fly|Ride"] = 89.93, ["Neon|Ride"] = 459.38, ["Neon|Fly|Ride"] = 416.32, ["Mega|Fly|Ride"] = 1264.02}},
    ["rbxassetid://9994480266"] = {name = "Royal Palace Spaniel", prices = {["default"] = 25.99, ["Fly"] = 42, ["Ride"] = 32.82, ["Fly|Ride"] = 58.47, ["Neon"] = 109.52, ["Neon|Ride"] = 108.24, ["Neon|Fly|Ride"] = 154.47, ["Mega"] = 720.77, ["Mega|Ride"] = 505.41, ["Mega|Fly|Ride"] = 540.03}},
    ["rbxassetid://100897154120273"] = {name = "Clumpty", prices = {["default"] = 2.1, ["Ride"] = 54.26, ["Neon"] = 2.1, ["Neon|Ride"] = 29.55, ["Mega"] = 19.69, ["Mega|Ride"] = 95.82}},
    ["rbxassetid://11108831285"] = {name = "Ocelot", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 19.57, ["Neon"] = 2.63, ["Neon|Ride"] = 26.52, ["Neon|Fly|Ride"] = 66.29, ["Mega"] = 18.36, ["Mega|Ride"] = 52.45, ["Mega|Fly|Ride"] = 116.81}},
    ["rbxassetid://99323773370664"] = {name = "Dire Wolf", prices = {["default"] = 8.68, ["Ride"] = 32.49, ["Fly|Ride"] = 115.81, ["Neon"] = 24.94, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 61.69, ["Neon|Fly|Ride"] = 115.82, ["Mega"] = 130.94, ["Mega|Fly"] = 188.32, ["Mega|Ride"] = 157.49, ["Mega|Fly|Ride"] = 282.89}},
    ["rbxassetid://17649307413"] = {name = "Mini Pig", prices = {["default"] = 2021.25, ["Ride"] = 2310, ["Fly|Ride"] = 2309.7, ["Neon"] = 5411.01, ["Neon|Ride"] = 5409.94, ["Neon|Fly|Ride"] = 4676.22, ["Mega|Fly|Ride"] = 12468.75}},
    ["rbxassetid://12720029753"] = {name = "Border Collie", prices = {["default"] = 688.8, ["Ride"] = 705.7, ["Fly|Ride"] = 792.74, ["Neon|Ride"] = 2396, ["Neon|Fly|Ride"] = 2658.02, ["Mega"] = 17315.22, ["Mega|Fly|Ride"] = 9233.35}},
    ["rbxassetid://4440866760"] = {name = "Pig", prices = {["default"] = 420, ["Fly"] = 535.77, ["Ride"] = 436.25, ["Fly|Ride"] = 511.88, ["Neon|Fly"] = 1178.49, ["Neon|Ride"] = 929.25, ["Neon|Fly|Ride"] = 1048.69, ["Mega|Fly|Ride"] = 2493.73}},
    ["rbxassetid://4506925854"] = {name = "Arctic Fox", prices = {["default"] = 341.25, ["Ride"] = 433.13, ["Fly|Ride"] = 519.47, ["Neon"] = 754.68, ["Neon|Fly"] = 3074.02, ["Neon|Ride"] = 786.47, ["Neon|Fly|Ride"] = 879.38, ["Mega|Fly|Ride"] = 3285.58}},
    ["rbxassetid://11758575618"] = {name = "Black Moon Bear", prices = {["default"] = 2.1, ["Fly"] = 39.37, ["Ride"] = 15.22, ["Fly|Ride"] = 48.56, ["Neon"] = 3.68, ["Neon|Fly"] = 154.46, ["Neon|Ride"] = 24.9, ["Neon|Fly|Ride"] = 70.81, ["Mega"] = 71.45, ["Mega|Ride"] = 106.08, ["Mega|Fly|Ride"] = 111.57}},
    ["rbxassetid://15547272520"] = {name = "Christmas Pudding Pup", prices = {["default"] = 156.45, ["Fly"] = 255.45, ["Ride"] = 192.04, ["Fly|Ride"] = 315, ["Neon"] = 558.43, ["Neon|Ride"] = 581.66, ["Neon|Fly|Ride"] = 583.02, ["Mega"] = 3752, ["Mega|Ride"] = 6059.26, ["Mega|Fly|Ride"] = 1903.13}},
    ["rbxassetid://78519945248690"] = {name = "Zombie Chick", prices = {["default"] = 2.1, ["Fly"] = 183.75, ["Ride"] = 24.36, ["Neon"] = 8.67, ["Neon|Ride"] = 62.26, ["Neon|Fly|Ride"] = 94.5, ["Mega"] = 65.63, ["Mega|Ride"] = 120.15, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://10357178561"] = {name = "Ibis", prices = {["default"] = 2.1, ["Fly"] = 19.3, ["Ride"] = 18.38, ["Fly|Ride"] = 49.88, ["Neon"] = 13.84, ["Neon|Ride"] = 37.07, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 115.81, ["Mega|Ride"] = 127.81, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://96759122303055"] = {name = "Clubtail Dragonfly", prices = {["default"] = 2.1, ["Neon"] = 3.93, ["Neon|Ride"] = 77.24, ["Mega"] = 13.13, ["Mega|Ride"] = 129.88, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://12778628897"] = {name = "Karate Gorilla", prices = {["default"] = 76.93, ["Fly|Ride"] = 209.88, ["Neon"] = 273, ["Neon|Ride"] = 469.69, ["Mega"] = 2164.42, ["Mega|Ride"] = 642.85, ["Mega|Fly|Ride"] = 721.84}},
    ["rbxassetid://13104121371"] = {name = "Poison Dart Frog", prices = {["default"] = 2.63, ["Fly"] = 20.93, ["Ride"] = 19.28, ["Neon"] = 26.25, ["Mega"] = 87.56, ["Mega|Ride"] = 229.4}},
    ["rbxassetid://71881209536633"] = {name = "Humbug", prices = {["default"] = 2.1, ["Ride"] = 17.38, ["Neon"] = 2.63, ["Neon|Fly"] = 41.13, ["Neon|Ride"] = 27.35, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 15.73, ["Mega|Ride"] = 43.82, ["Mega|Fly|Ride"] = 307.78}},
    ["rbxassetid://11109314958"] = {name = "Ghost Wolf", prices = {["default"] = 2.1, ["Fly"] = 28.16, ["Ride"] = 17.05, ["Fly|Ride"] = 45.68, ["Neon"] = 6.55, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 25.12, ["Neon|Fly|Ride"] = 82.31, ["Mega"] = 54.66, ["Mega|Fly"] = 105, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 150.93}},
    ["rbxassetid://16088267136"] = {name = "Wildfire Hawk", prices = {["default"] = 3.94, ["Fly"] = 29.25, ["Ride"] = 17.33, ["Fly|Ride"] = 69.18, ["Neon"] = 35.76, ["Neon|Ride"] = 47.25, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 131.25, ["Mega|Ride"] = 414.49, ["Mega|Fly|Ride"] = 463.19}},
    ["rbxassetid://16898328648"] = {name = "Preppy Capuchin Monkey", prices = {["default"] = 14.95, ["Ride"] = 42.82, ["Fly|Ride"] = 108.35, ["Neon"] = 21.66, ["Mega"] = 300.87, ["Mega|Ride"] = 230.54}},
    ["rbxassetid://15921713413"] = {name = "Thorny Devil", prices = {["default"] = 3.94, ["Ride"] = 25.99, ["Neon"] = 145.03, ["Neon|Fly|Ride"] = 691.61, ["Mega"] = 389.61, ["Mega|Ride"] = 458.07}},
    ["rbxassetid://16441364976"] = {name = "Gold Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 25.72, ["Ride"] = 15.75, ["Fly|Ride"] = 72.53, ["Neon"] = 3.82, ["Neon|Ride"] = 29.23, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 39.38, ["Mega|Ride"] = 124.95, ["Mega|Fly|Ride"] = 198.27}},
    ["rbxassetid://8077189117"] = {name = "Puffin", prices = {["default"] = 107.17, ["Fly"] = 264.85, ["Ride"] = 170.63, ["Fly|Ride"] = 202.41, ["Neon"] = 705.62, ["Neon|Ride"] = 865.77, ["Neon|Fly|Ride"] = 768.84, ["Mega"] = 8657.61, ["Mega|Fly|Ride"] = 2355.35}},
    ["rbxassetid://8663441120"] = {name = "Lunar Tiger", prices = {["default"] = 2.1, ["Fly"] = 15.84, ["Ride"] = 16.25, ["Fly|Ride"] = 39.38, ["Neon"] = 2.63, ["Neon|Fly"] = 24.91, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 58.17, ["Mega"] = 26.22, ["Mega|Fly"] = 145.03, ["Mega|Ride"] = 47.38, ["Mega|Fly|Ride"] = 111.45}},
    ["rbxassetid://17174216294"] = {name = "Skunk", prices = {["default"] = 32.82, ["Ride"] = 50.88, ["Neon"] = 56.44, ["Neon|Ride"] = 179.9, ["Mega"] = 756, ["Mega|Ride"] = 312.12, ["Mega|Fly|Ride"] = 575.74}},
    ["rbxassetid://13981141292"] = {name = "Kiwi", prices = {["default"] = 42, ["Ride"] = 82.69, ["Fly|Ride"] = 173.19, ["Neon"] = 251.08, ["Neon|Ride"] = 305.22, ["Mega"] = 692.07, ["Mega|Ride"] = 865.77, ["Mega|Fly|Ride"] = 643.13}},
    ["rbxassetid://3409443617"] = {name = "Meerkat", prices = {["default"] = 202.65, ["Ride"] = 262.49, ["Fly|Ride"] = 307.9, ["Neon"] = 938.28, ["Neon|Ride"] = 699.57, ["Neon|Fly|Ride"] = 955.99, ["Mega|Fly|Ride"] = 3428.43}},
    ["rbxassetid://99042906016947"] = {name = "Seafoam Butterfly", prices = {["default"] = 15.74, ["Neon"] = 68.25, ["Mega"] = 288.75, ["Mega|Ride"] = 341.25, ["Mega|Fly|Ride"] = 1293.24}},
    ["rbxassetid://15504847683"] = {name = "Gingerbread Hare", prices = {["default"] = 15.75, ["Fly"] = 47.25, ["Ride"] = 42, ["Fly|Ride"] = 123.36, ["Neon"] = 118.13, ["Neon|Ride"] = 111.57, ["Neon|Fly|Ride"] = 288.96, ["Mega"] = 575.74, ["Mega|Ride"] = 418.04, ["Mega|Fly|Ride"] = 512.98}},
    ["rbxassetid://15302316802"] = {name = "Peppermint Penguin", prices = {["default"] = 1075.2, ["Fly"] = 1439.82, ["Ride"] = 1010.63, ["Fly|Ride"] = 1330.88, ["Neon|Ride"] = 3675, ["Neon|Fly|Ride"] = 3504.92, ["Mega|Fly|Ride"] = 9056.25}},
    ["rbxassetid://10318106124"] = {name = "Scarlet Butterfly", prices = {["default"] = 7.64, ["Fly"] = 31.48, ["Ride"] = 18.38, ["Fly|Ride"] = 65.63, ["Neon"] = 34.64, ["Neon|Fly"] = 62.26, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 264.48, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://14145989411"] = {name = "Toy Poodle", prices = {["default"] = 6.57, ["Fly"] = 14286.77, ["Ride"] = 58.47, ["Neon"] = 49.8, ["Neon|Ride"] = 141.48, ["Mega"] = 333.79, ["Mega|Fly"] = 525, ["Mega|Ride"] = 288.96, ["Mega|Fly|Ride"] = 597.39}},
    ["rbxassetid://82833859118891"] = {name = "Snowy Mammoth", prices = {["default"] = 2.1, ["Ride"] = 18.47, ["Fly|Ride"] = 56.39, ["Neon"] = 9.14, ["Neon|Ride"] = 38.06, ["Neon|Fly|Ride"] = 211.76, ["Mega"] = 72.71, ["Mega|Ride"] = 119.06, ["Mega|Fly|Ride"] = 270.37}},
    ["rbxassetid://12917346501"] = {name = "Happy Duckling", prices = {["default"] = 21.66, ["Fly"] = 70.93, ["Ride"] = 36.42, ["Fly|Ride"] = 91.88, ["Neon"] = 77.24, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 170.61, ["Mega"] = 431.82, ["Mega|Ride"] = 370.29, ["Mega|Fly|Ride"] = 492.19}},
    ["rbxassetid://7064993901"] = {name = "2021 Uplift Butterfly", prices = {["default"] = 4.64, ["Fly"] = 19.69, ["Ride"] = 16.94, ["Fly|Ride"] = 47.85, ["Neon"] = 27.57, ["Neon|Ride"] = 35.75, ["Neon|Fly|Ride"] = 81.41, ["Mega"] = 218.55, ["Mega|Ride"] = 115.49, ["Mega|Fly|Ride"] = 178.5}},
    ["rbxassetid://10926054144"] = {name = "Slug", prices = {["default"] = 2.1, ["Ride"] = 27.71, ["Neon"] = 20.76, ["Neon|Fly"] = 13125, ["Neon|Ride"] = 42, ["Mega"] = 115.36, ["Mega|Ride"] = 118.81, ["Mega|Fly|Ride"] = 154.47}},
    ["rbxassetid://11571113906"] = {name = "Glacier Moth", prices = {["default"] = 124.48, ["Ride"] = 208.01, ["Fly|Ride"] = 289, ["Neon|Ride"] = 922.13, ["Neon|Fly|Ride"] = 787.5, ["Mega|Fly|Ride"] = 3311.55}},
    ["rbxassetid://73641371341710"] = {name = "Ice Cube", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 29.25, ["Neon"] = 3.94, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 64.24, ["Mega|Ride"] = 81.38, ["Mega|Fly|Ride"] = 156.45}},
    ["rbxassetid://13077767764"] = {name = "Eel", prices = {["default"] = 5.86, ["Fly"] = 43.31, ["Neon|Ride"] = 288.96, ["Mega"] = 97.49, ["Mega|Ride"] = 269.74}},
    ["rbxassetid://134995672989153"] = {name = "Hammerhead Shark", prices = {["default"] = 3.94, ["Neon"] = 13.11, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 140.7, ["Mega"] = 99.75, ["Mega|Ride"] = 183.1, ["Mega|Fly|Ride"] = 304.37}},
    ["rbxassetid://15555939727"] = {name = "Snow Monkey", prices = {["default"] = 114.18, ["Fly"] = 196.77, ["Ride"] = 153.57, ["Fly|Ride"] = 264.01, ["Neon"] = 519.47, ["Neon|Fly"] = 865.77, ["Neon|Ride"] = 541.44, ["Neon|Fly|Ride"] = 864.69, ["Mega"] = 2164.42, ["Mega|Ride"] = 1578.95, ["Mega|Fly|Ride"] = 1378.13}},
    ["rbxassetid://11758575992"] = {name = "Water Rabbit", prices = {["default"] = 31.22, ["Ride"] = 41.99, ["Fly|Ride"] = 541.11, ["Neon"] = 118.13, ["Neon|Ride"] = 316.01, ["Neon|Fly|Ride"] = 512.98, ["Mega"] = 557.82, ["Mega|Ride"] = 619.39, ["Mega|Fly|Ride"] = 693}},
    ["rbxassetid://90987982535884"] = {name = "Great Pyrenees", prices = {["default"] = 27.57, ["Ride"] = 54.48, ["Fly|Ride"] = 94.24, ["Neon"] = 102.54, ["Neon|Ride"] = 97.49, ["Neon|Fly|Ride"] = 209.96, ["Mega"] = 423.03, ["Mega|Fly"] = 721.84, ["Mega|Ride"] = 443.94, ["Mega|Fly|Ride"] = 471.19}},
    ["rbxassetid://84560154336174"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 31.14, ["Neon"] = 3.94, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 30.87, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 31.14, ["Mega|Ride"] = 62.25, ["Mega|Fly|Ride"] = 272.62}},
    ["rbxassetid://4506847061"] = {name = "Reindeer", prices = {["default"] = 42.67, ["Fly"] = 65.62, ["Ride"] = 51.19, ["Fly|Ride"] = 154.88, ["Neon"] = 220.49, ["Neon|Fly"] = 250.41, ["Neon|Ride"] = 259.96, ["Neon|Fly|Ride"] = 326.81, ["Mega|Fly|Ride"] = 728.9}},
    ["rbxassetid://98687388677942"] = {name = "Moonpine", prices = {["default"] = 2.1, ["Ride"] = 21.67, ["Neon"] = 4.8, ["Neon|Fly|Ride"] = 588, ["Mega"] = 43.34, ["Mega|Ride"] = 101.74}},
    ["rbxassetid://11109032702"] = {name = "Green Amazon", prices = {["default"] = 19.48, ["Fly"] = 141.48, ["Ride"] = 30.19, ["Fly|Ride"] = 72.19, ["Neon"] = 81.87, ["Neon|Ride"] = 71.45, ["Neon|Fly|Ride"] = 108.35, ["Mega|Ride"] = 588.41, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://3743730108"] = {name = "Black Panther", prices = {["default"] = 52.41, ["Ride"] = 106.05, ["Fly|Ride"] = 324.68, ["Neon|Ride"] = 318.42, ["Neon|Fly|Ride"] = 472.22, ["Mega|Fly|Ride"] = 1518.83}},
    ["rbxassetid://3181727398"] = {name = "Chocolate Labrador", prices = {["default"] = 2.1, ["Fly"] = 37.91, ["Ride"] = 15.16, ["Fly|Ride"] = 53.91, ["Neon"] = 2.1, ["Neon|Fly"] = 22.44, ["Neon|Ride"] = 17.31, ["Neon|Fly|Ride"] = 33.56, ["Mega"] = 19.69, ["Mega|Fly"] = 101.74, ["Mega|Ride"] = 40.68, ["Mega|Fly|Ride"] = 91.76}},
    ["rbxassetid://134636987874448"] = {name = "Nebula Snake", prices = {["default"] = 6.57, ["Ride"] = 38.06, ["Fly|Ride"] = 480.56, ["Neon"] = 13.13, ["Neon|Fly"] = 58.45, ["Neon|Ride"] = 57.46, ["Neon|Fly|Ride"] = 432.9, ["Mega"] = 210, ["Mega|Ride"] = 313.85, ["Mega|Fly|Ride"] = 357.67}},
    ["rbxassetid://13104122150"] = {name = "Hippo", prices = {["default"] = 19.67, ["Ride"] = 60.38, ["Fly|Ride"] = 99.73, ["Neon"] = 118.13, ["Neon|Ride"] = 97.42, ["Neon|Fly|Ride"] = 282.65, ["Mega"] = 540.75, ["Mega|Ride"] = 548.68, ["Mega|Fly|Ride"] = 505.32}},
    ["rbxassetid://103821295208934"] = {name = "Black Rhino", prices = {["default"] = 2.1, ["Ride"] = 21, ["Fly|Ride"] = 216.45, ["Neon"] = 2.1, ["Neon|Ride"] = 28.3, ["Neon|Fly|Ride"] = 92.23, ["Mega"] = 14.41, ["Mega|Fly"] = 53.82, ["Mega|Ride"] = 55.26, ["Mega|Fly|Ride"] = 258.65}},
    ["rbxassetid://14782580070"] = {name = "Undead Elk", prices = {["default"] = 3.94, ["Fly"] = 210, ["Ride"] = 24.94, ["Fly|Ride"] = 145.03, ["Neon"] = 45.94, ["Neon|Ride"] = 97.42, ["Neon|Fly|Ride"] = 420, ["Mega"] = 246.39, ["Mega|Fly"] = 787.5, ["Mega|Ride"] = 298.55, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://8566683782"] = {name = "Giant Blue Scarab", prices = {["default"] = 13.01, ["Ride"] = 22.32, ["Fly|Ride"] = 107.63, ["Neon|Ride"] = 188.32, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 288.96, ["Mega|Ride"] = 461.07, ["Mega|Fly|Ride"] = 432.9}},
    ["rbxassetid://14850232913"] = {name = "Cute-A-Cabra", prices = {["default"] = 2.63, ["Ride"] = 24.91, ["Fly|Ride"] = 46.1, ["Neon"] = 21.68, ["Neon|Ride"] = 65.63, ["Mega"] = 170.63, ["Mega|Ride"] = 219.85, ["Mega|Fly|Ride"] = 243.6}},
    ["rbxassetid://15508248825"] = {name = "Eggnog Dog", prices = {["default"] = 8.7, ["Fly"] = 2164.67, ["Ride"] = 61.68, ["Fly|Ride"] = 280.74, ["Neon"] = 38.85, ["Neon|Ride"] = 80.1, ["Neon|Fly|Ride"] = 383.12, ["Mega"] = 281.44, ["Mega|Fly|Ride"] = 502.16}},
    ["rbxassetid://17822797244"] = {name = "Orange Betta Fish", prices = {["default"] = 3.94, ["Ride"] = 70.7, ["Fly|Ride"] = 62.26, ["Neon"] = 6.57, ["Neon|Ride"] = 43.34, ["Neon|Fly|Ride"] = 92.23, ["Mega"] = 52.48, ["Mega|Fly"] = 173.16, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://9922274393"] = {name = "Retired Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://103431939950304"] = {name = "Pink Dog", prices = {["default"] = 2.1, ["Neon"] = 3.78, ["Neon|Fly|Ride"] = 721.84, ["Mega"] = 24.94, ["Mega|Fly|Ride"] = 432.9}},
    ["rbxassetid://15227882502"] = {name = "Christmas Future Egg", prices = {["default"] = 23.88}},
    ["rbxassetid://12597276740"] = {name = "Red Sand Dollar", prices = {["default"] = 74.74, ["Fly"] = 102.38, ["Ride"] = 136.47, ["Fly|Ride"] = 118.12, ["Neon"] = 222.33, ["Neon|Ride"] = 228.37, ["Neon|Fly|Ride"] = 529.67, ["Mega|Ride"] = 794.35, ["Mega|Fly|Ride"] = 807.76}},
    ["rbxassetid://136447612467002"] = {name = "Glyptodon Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.37, ["Mega"] = 15.41, ["Mega|Ride"] = 114.48}},
    ["rbxassetid://101033810950061"] = {name = "Sea Slug", prices = {["default"] = 525, ["Fly"] = 768.48, ["Ride"] = 586.92, ["Fly|Ride"] = 719.1, ["Neon"] = 4328.81, ["Neon|Ride"] = 1996.67, ["Neon|Fly|Ride"] = 3162.2, ["Mega"] = 17315.22, ["Mega|Fly|Ride"] = 7864.36}},
    ["rbxassetid://14353536658"] = {name = "Birthday Butterfly 2023", prices = {["default"] = 16.52, ["Ride"] = 43.31, ["Fly|Ride"] = 58.45, ["Mega|Ride"] = 142.87, ["Mega|Fly|Ride"] = 561.1}},
    ["rbxassetid://9938967851"] = {name = "Tan Chow-Chow", prices = {["default"] = 3.94, ["Fly"] = 91.88, ["Ride"] = 18.38, ["Fly|Ride"] = 70.88, ["Neon"] = 16.73, ["Neon|Ride"] = 29.87, ["Neon|Fly|Ride"] = 85.32, ["Mega"] = 116.32, ["Mega|Ride"] = 123.35, ["Mega|Fly|Ride"] = 221.02}},
    ["rbxassetid://14448124117"] = {name = "Chipmunk", prices = {["default"] = 20.6, ["Ride"] = 51.97, ["Fly|Ride"] = 144.38, ["Neon"] = 105, ["Neon|Ride"] = 123.35, ["Neon|Fly|Ride"] = 150.94, ["Mega"] = 808.42, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 544.69}},
    ["rbxassetid://13104108894"] = {name = "Lammergeier", prices = {["default"] = 3.94, ["Fly"] = 36.02, ["Ride"] = 36.75, ["Fly|Ride"] = 131.25, ["Neon"] = 52.5, ["Neon|Fly|Ride"] = 261.19, ["Mega"] = 294, ["Mega|Ride"] = 288.96, ["Mega|Fly|Ride"] = 998.22}},
    ["rbxassetid://14446659851"] = {name = "Raccoon", prices = {["default"] = 8.87, ["Ride"] = 100.3, ["Fly|Ride"] = 131.25, ["Neon"] = 92.6, ["Neon|Fly"] = 28716.19, ["Neon|Ride"] = 177.19, ["Neon|Fly|Ride"] = 105, ["Mega"] = 381.94, ["Mega|Fly"] = 360.94, ["Mega|Ride"] = 363.57, ["Mega|Fly|Ride"] = 465.55}},
    ["rbxassetid://84477079324217"] = {name = "Peachick", prices = {["default"] = 2.63, ["Fly"] = 43.31, ["Ride"] = 22.35, ["Neon"] = 36.82, ["Neon|Fly"] = 288.96, ["Neon|Ride"] = 38.58, ["Neon|Fly|Ride"] = 129.88, ["Mega"] = 215.25, ["Mega|Ride"] = 189, ["Mega|Fly|Ride"] = 297.59}},
    ["rbxassetid://9718162456"] = {name = "Donkey", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 13.13, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 10.48, ["Mega|Fly"] = 66.41, ["Mega|Ride"] = 31.12, ["Mega|Fly|Ride"] = 111.07}},
    ["rbxassetid://93800993117604"] = {name = "Love Bird", prices = {["default"] = 16.26, ["Fly"] = 72.53, ["Ride"] = 29.25, ["Fly|Ride"] = 124.69, ["Neon"] = 52.5, ["Neon|Fly"] = 385, ["Neon|Ride"] = 138.33, ["Neon|Fly|Ride"] = 197.54, ["Mega"] = 148.32, ["Mega|Ride"] = 216.45, ["Mega|Fly|Ride"] = 307.78}},
    ["rbxassetid://13665143675"] = {name = "Lion Cub", prices = {["default"] = 393.75, ["Fly"] = 469.75, ["Ride"] = 347.82, ["Fly|Ride"] = 514.07, ["Neon"] = 1383.14, ["Neon|Ride"] = 1384.69, ["Neon|Fly|Ride"] = 1152.66, ["Mega|Fly|Ride"] = 4423.97}},
    ["rbxassetid://13883284001"] = {name = "Ice Cream Hermit Crab", prices = {["default"] = 93.45, ["Ride"] = 158.59, ["Fly|Ride"] = 295.32, ["Neon"] = 649.34, ["Neon|Ride"] = 765.13, ["Neon|Fly|Ride"] = 837.64, ["Mega"] = 2130.11, ["Mega|Ride"] = 3360, ["Mega|Fly|Ride"] = 1920.93}},
    ["rbxassetid://8938701212"] = {name = "Woodpecker", prices = {["default"] = 2.1, ["Fly"] = 32.82, ["Ride"] = 14.78, ["Fly|Ride"] = 26.25, ["Neon"] = 4.6, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 153.57, ["Mega"] = 86.59, ["Mega|Fly"] = 215.38, ["Mega|Ride"] = 145.03, ["Mega|Fly|Ride"] = 156.71}},
    ["rbxassetid://4800190034"] = {name = "Toucan", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 15.2, ["Fly|Ride"] = 37.89, ["Neon"] = 7.85, ["Neon|Fly"] = 33.56, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 44.62, ["Mega"] = 93.09, ["Mega|Ride"] = 72.19, ["Mega|Fly|Ride"] = 170.63}},
    ["rbxassetid://15886122789"] = {name = "Deathstalker Scorpion", prices = {["default"] = 3.94, ["Ride"] = 19.67, ["Fly|Ride"] = 98.44, ["Neon"] = 35.7, ["Mega"] = 115.81}},
    ["rbxassetid://12139402705"] = {name = "Sheeeeep", prices = {["default"] = 307.4, ["Ride"] = 300.9, ["Fly|Ride"] = 366.92, ["Neon"] = 1461.52, ["Neon|Ride"] = 1181.25, ["Neon|Fly|Ride"] = 1384.16, ["Mega|Fly|Ride"] = 3837.38}},
    ["rbxassetid://7126720389"] = {name = "Hydra", prices = {["default"] = 2.63, ["Fly"] = 21.62, ["Ride"] = 18.46, ["Fly|Ride"] = 41.13, ["Neon"] = 12.58, ["Neon|Fly"] = 59.07, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 68.23, ["Mega"] = 149.37, ["Mega|Ride"] = 143.01, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://17662289865"] = {name = "Punk Pony", prices = {["default"] = 3.7, ["Fly|Ride"] = 216.39, ["Neon"] = 15.75, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 32.82, ["Mega"] = 106.76, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://84009422958505"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Ride"] = 32.78, ["Neon"] = 3.81, ["Neon|Ride"] = 145.03, ["Mega"] = 36.74, ["Mega|Ride"] = 307.78, ["Mega|Fly|Ride"] = 721.84}},
    ["rbxassetid://9473352533"] = {name = "Space Whale", prices = {["default"] = 17.3, ["Fly"] = 46.12, ["Ride"] = 24.94, ["Fly|Ride"] = 54, ["Neon"] = 111.57, ["Neon|Ride"] = 86.63, ["Neon|Fly|Ride"] = 292.53, ["Mega"] = 741.57, ["Mega|Ride"] = 307.79, ["Mega|Fly|Ride"] = 383.25}},
    ["rbxassetid://71528203783155"] = {name = "Pupcake", prices = {["default"] = 64.32, ["Ride"] = 88.76, ["Neon"] = 174.88, ["Neon|Ride"] = 192.94, ["Neon|Fly|Ride"] = 374.07, ["Mega"] = 546, ["Mega|Ride"] = 564.38, ["Mega|Fly|Ride"] = 595.88}},
    ["rbxassetid://4440867010"] = {name = "Drake", prices = {["default"] = 27.28, ["Fly"] = 91.87, ["Ride"] = 45.91, ["Fly|Ride"] = 87.94, ["Neon"] = 145.41, ["Neon|Fly"] = 290.07, ["Neon|Ride"] = 169.44, ["Neon|Fly|Ride"] = 295.32, ["Mega"] = 998.89, ["Mega|Ride"] = 649.34, ["Mega|Fly|Ride"] = 719.25}},
    ["rbxassetid://9708962205"] = {name = "Parakeet", prices = {["default"] = 2.1, ["Fly"] = 16.83, ["Ride"] = 16.25, ["Fly|Ride"] = 38.19, ["Neon"] = 2.1, ["Neon|Fly"] = 24.91, ["Neon|Ride"] = 18.36, ["Neon|Fly|Ride"] = 26.25, ["Mega"] = 12.85, ["Mega|Fly"] = 54.13, ["Mega|Ride"] = 34.13, ["Mega|Fly|Ride"] = 110.25}},
    ["rbxassetid://4883302468"] = {name = "Shrew", prices = {["default"] = 190.31, ["Fly"] = 288.19, ["Ride"] = 196.69, ["Fly|Ride"] = 354.38, ["Neon"] = 755.68, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 947.04, ["Mega|Fly|Ride"] = 3030.17}},
    ["rbxassetid://11507151679"] = {name = "Irish Elk", prices = {["default"] = 10.18, ["Fly"] = 210, ["Ride"] = 46.12, ["Fly|Ride"] = 104.35, ["Neon"] = 78.58, ["Neon|Ride"] = 99.6, ["Mega|Ride"] = 361.48, ["Mega|Fly|Ride"] = 436.2}},
    ["rbxassetid://17163957321"] = {name = "Blue Jay", prices = {["default"] = 2.1, ["Ride"] = 15.63, ["Fly|Ride"] = 59.07, ["Neon"] = 17.3, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 122.31, ["Mega"] = 43.3, ["Mega|Fly"] = 111.57, ["Mega|Ride"] = 101.74}},
    ["rbxassetid://8705079225"] = {name = "Abyssinian Cat", prices = {["default"] = 2.1, ["Ride"] = 15.75, ["Fly|Ride"] = 54.11, ["Neon"] = 2.1, ["Neon|Ride"] = 19.5, ["Neon|Fly|Ride"] = 58.45, ["Mega"] = 19.5, ["Mega|Fly"] = 122.31, ["Mega|Ride"] = 43.32, ["Mega|Fly|Ride"] = 101.74}},
    ["rbxassetid://17059483392"] = {name = "Velociraptor", prices = {["default"] = 2.1, ["Ride"] = 20.98, ["Fly|Ride"] = 141.91, ["Neon"] = 6.54, ["Neon|Ride"] = 31.5, ["Neon|Fly|Ride"] = 7215.04, ["Mega"] = 137.65, ["Mega|Ride"] = 133.94}},
    ["rbxassetid://16548686870"] = {name = "Hamster", prices = {["default"] = 14.15, ["Fly"] = 38.98, ["Ride"] = 24.55, ["Fly|Ride"] = 62.99, ["Neon"] = 49.87, ["Neon|Ride"] = 57.85, ["Neon|Fly|Ride"] = 124.68, ["Mega"] = 454.54, ["Mega|Ride"] = 295.32, ["Mega|Fly|Ride"] = 431.17}},
    ["rbxassetid://13883285383"] = {name = "Castle Hermit Crab", prices = {["default"] = 13.84, ["Neon"] = 70.88, ["Neon|Ride"] = 84, ["Mega"] = 350.44, ["Mega|Ride"] = 189, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://82240382561696"] = {name = "Cocoadile", prices = {["default"] = 2.1, ["Ride"] = 65.63, ["Neon"] = 3.93, ["Neon|Ride"] = 31.14, ["Neon|Fly|Ride"] = 62.26, ["Mega"] = 19.9, ["Mega|Fly"] = 102.38, ["Mega|Ride"] = 73.43, ["Mega|Fly|Ride"] = 159.65}},
    ["rbxassetid://74702714943302"] = {name = "Grave Owl", prices = {["default"] = 7.85, ["Ride"] = 24.83, ["Fly|Ride"] = 91.88, ["Neon"] = 22.01, ["Neon|Fly"] = 196.88, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 117.27, ["Mega"] = 106.32, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 442.32}},
    ["rbxassetid://97556530589327"] = {name = "Bison", prices = {["default"] = 2.1, ["Ride"] = 210, ["Neon"] = 4.52, ["Neon|Ride"] = 86.59, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 24.91, ["Mega|Ride"] = 69.55, ["Mega|Fly|Ride"] = 145.14}},
    ["rbxassetid://11694855214"] = {name = "Shetland Pony Dark Brown", prices = {["default"] = 2.1, ["Fly"] = 31.14, ["Ride"] = 23.82, ["Fly|Ride"] = 131.25, ["Neon"] = 3.87, ["Neon|Ride"] = 20.83, ["Neon|Fly|Ride"] = 108.39, ["Mega"] = 47.06, ["Mega|Ride"] = 77.94, ["Mega|Fly|Ride"] = 173.16}},
    ["rbxassetid://14398823196"] = {name = "Alpaca", prices = {["default"] = 1378.13, ["Fly"] = 1807.51, ["Ride"] = 1467.67, ["Fly|Ride"] = 1575, ["Neon"] = 5887.19, ["Neon|Ride"] = 7215.04, ["Neon|Fly|Ride"] = 5145, ["Mega|Fly|Ride"] = 16406.25}},
    ["rbxassetid://5721843716"] = {name = "Pterodactyl", prices = {["default"] = 2.1, ["Fly"] = 15.83, ["Ride"] = 16.25, ["Fly|Ride"] = 39.38, ["Neon"] = 12.01, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 24.94, ["Neon|Fly|Ride"] = 67.71, ["Mega"] = 129.88, ["Mega|Ride"] = 154.47, ["Mega|Fly|Ride"] = 280.88}},
    ["rbxassetid://82057257613990"] = {name = "Unicorn Ducky", prices = {["default"] = 2.1, ["Fly"] = 82.27, ["Ride"] = 49.81, ["Fly|Ride"] = 115.29, ["Neon"] = 11.81, ["Neon|Ride"] = 173.16, ["Mega"] = 102.37, ["Mega|Ride"] = 128.02, ["Mega|Fly|Ride"] = 297.59}},
    ["rbxassetid://4708551366"] = {name = "Frog", prices = {["default"] = 10.49, ["Ride"] = 23.83, ["Fly|Ride"] = 52.49, ["Neon"] = 58.17, ["Neon|Ride"] = 59.06, ["Neon|Fly|Ride"] = 129.94, ["Mega|Ride"] = 488.1, ["Mega|Fly|Ride"] = 470.9}},
    ["rbxassetid://4800189682"] = {name = "Starfish", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 15.47, ["Fly|Ride"] = 39.37, ["Neon"] = 6.3, ["Neon|Fly"] = 77.24, ["Neon|Ride"] = 24.91, ["Neon|Fly|Ride"] = 67.87, ["Mega"] = 52.45, ["Mega|Ride"] = 77.44, ["Mega|Fly|Ride"] = 164.06}},
    ["rbxassetid://16736753854"] = {name = "Candy Cane Snail", prices = {["default"] = 97.67, ["Fly"] = 138.34, ["Ride"] = 145.26, ["Fly|Ride"] = 430.74, ["Neon"] = 416.75, ["Neon|Ride"] = 577.5, ["Mega"] = 1515.09, ["Mega|Ride"] = 1630.9, ["Mega|Fly|Ride"] = 1760.75}},
    ["rbxassetid://10393730410"] = {name = "Orca", prices = {["default"] = 2.1, ["Fly"] = 94.5, ["Ride"] = 19.11, ["Fly|Ride"] = 129.88, ["Neon"] = 6.12, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 144.38, ["Mega"] = 60.11, ["Mega|Ride"] = 145.03, ["Mega|Fly|Ride"] = 217.88}},
    ["rbxassetid://111642509798043"] = {name = "Toxic Kaijunior", prices = {["default"] = 2.61, ["Fly"] = 52.5, ["Ride"] = 21.66, ["Fly|Ride"] = 61.05, ["Neon"] = 9.19, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 52.5, ["Mega|Ride"] = 115.81, ["Mega|Fly|Ride"] = 423.49}},
    ["rbxassetid://14146181621"] = {name = "Tawny Frogmouth", prices = {["default"] = 2.33, ["Fly"] = 29.25, ["Ride"] = 29.25, ["Fly|Ride"] = 65.63, ["Neon"] = 17.07, ["Neon|Fly"] = 62.26, ["Neon|Ride"] = 86.59, ["Mega"] = 129.88, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 181.13}},
    ["rbxassetid://9474010501"] = {name = "Ribbon Seal", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Fly|Ride"] = 43.32, ["Neon"] = 2.63, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 32.82, ["Mega|Fly"] = 410.82, ["Mega|Ride"] = 62.77, ["Mega|Fly|Ride"] = 274.98}},
    ["rbxassetid://6776872152"] = {name = "Red Squirrel", prices = {["default"] = 15.74, ["Fly"] = 32.82, ["Ride"] = 21.61, ["Fly|Ride"] = 39.37, ["Neon"] = 98.37, ["Neon|Fly"] = 145.03, ["Neon|Ride"] = 77.93, ["Neon|Fly|Ride"] = 101.74, ["Mega|Ride"] = 410.36, ["Mega|Fly|Ride"] = 405.57}},
    ["rbxassetid://84140820920420"] = {name = "Siamese Cat", prices = {["default"] = 1134.2, ["Ride"] = 1260, ["Fly|Ride"] = 1345.31, ["Neon"] = 2824.49, ["Neon|Ride"] = 2560.69, ["Neon|Fly|Ride"] = 2625, ["Mega"] = 10758.82, ["Mega|Fly|Ride"] = 8136.01}},
    ["rbxassetid://3181727773"] = {name = "Bunny", prices = {["default"] = 2.1, ["Fly"] = 15.84, ["Ride"] = 16.25, ["Fly|Ride"] = 45.4, ["Neon"] = 3.94, ["Neon|Fly"] = 249440.63, ["Neon|Ride"] = 21.67, ["Neon|Fly|Ride"] = 59.07, ["Mega"] = 32.81, ["Mega|Fly"] = 154.47, ["Mega|Ride"] = 66.87, ["Mega|Fly|Ride"] = 128.63}},
    ["rbxassetid://17120012859"] = {name = "Praying Mantis", prices = {["default"] = 11.79, ["Fly"] = 145.04, ["Neon"] = 41.3, ["Neon|Ride"] = 301.88, ["Neon|Fly|Ride"] = 332.26, ["Mega"] = 397, ["Mega|Ride"] = 357, ["Mega|Fly|Ride"] = 535.7}},
    ["rbxassetid://4440866528"] = {name = "Turkey", prices = {["default"] = 52.5, ["Fly"] = 86.6, ["Ride"] = 77.37, ["Fly|Ride"] = 155.96, ["Neon"] = 367.5, ["Neon|Ride"] = 353.07, ["Neon|Fly|Ride"] = 359.3, ["Mega"] = 2920.82, ["Mega|Fly|Ride"] = 1335.46}},
    ["rbxassetid://9287841987"] = {name = "Black Springer Spaniel", prices = {["default"] = 59.07, ["Fly"] = 99.47, ["Ride"] = 52.49, ["Fly|Ride"] = 87.94, ["Neon"] = 145.03, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 432.9, ["Mega"] = 2021.57, ["Mega|Ride"] = 1155.8, ["Mega|Fly|Ride"] = 962.1}},
    ["rbxassetid://87613898139280"] = {name = "Ranger Beaver", prices = {["default"] = 17.3, ["Ride"] = 154.47, ["Fly|Ride"] = 72.53, ["Neon"] = 68.19, ["Neon|Ride"] = 75, ["Neon|Fly|Ride"] = 145.03, ["Mega"] = 350.69, ["Mega|Ride"] = 288.96, ["Mega|Fly|Ride"] = 428.44}},
    ["rbxassetid://88389663444803"] = {name = "Mirai Moth", prices = {["default"] = 43.35, ["Ride"] = 650.14, ["Neon"] = 93.09, ["Neon|Ride"] = 141.83, ["Mega"] = 377.35, ["Mega|Ride"] = 338.63, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://128469688002747"] = {name = "Moonlight Moth", prices = {["default"] = 72.19, ["Ride"] = 548.76, ["Neon"] = 262.5, ["Neon|Ride"] = 310.86, ["Neon|Fly|Ride"] = 154.47, ["Mega"] = 722.44, ["Mega|Ride"] = 756.48, ["Mega|Fly|Ride"] = 643.13}},
    ["rbxassetid://13936753561"] = {name = "Dylan", prices = {["default"] = 22.05}},
    ["rbxassetid://10606175827"] = {name = "Koi Carp", prices = {["default"] = 4.91, ["Ride"] = 30.19, ["Neon"] = 31.43, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 145.03, ["Mega"] = 152.09, ["Mega|Ride"] = 196.77, ["Mega|Fly|Ride"] = 383.12}},
    ["rbxassetid://84529929751558"] = {name = "Old King Coal", prices = {["default"] = 2.1, ["Ride"] = 25.99, ["Neon"] = 30.86, ["Mega"] = 154.47}},
    ["rbxassetid://11706110842"] = {name = "Snowball Pet", prices = {["default"] = 24.94, ["Fly"] = 66.87, ["Ride"] = 36.83, ["Fly|Ride"] = 78.75, ["Neon"] = 139.36, ["Neon|Ride"] = 129.88, ["Neon|Fly|Ride"] = 240.19, ["Mega|Ride"] = 523.69, ["Mega|Fly|Ride"] = 577.5}},
    ["rbxassetid://6404812664"] = {name = "Ladybug", prices = {["default"] = 3.94, ["Fly"] = 16.42, ["Ride"] = 17.07, ["Fly|Ride"] = 30.18, ["Neon"] = 15.73, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 138.33, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://95046891836017"] = {name = "Clover Cow", prices = {["default"] = 7.88, ["Ride"] = 24.68, ["Fly|Ride"] = 61.3, ["Neon"] = 34.13, ["Neon|Fly"] = 129.88, ["Neon|Ride"] = 45.1, ["Neon|Fly|Ride"] = 100.29, ["Mega"] = 118.01, ["Mega|Ride"] = 140.44, ["Mega|Fly|Ride"] = 314.04}},
    ["rbxassetid://123759251940984"] = {name = "Oakee Knight", prices = {["default"] = 2.1, ["Neon"] = 3.93, ["Neon|Ride"] = 58.45, ["Mega"] = 32.81, ["Mega|Ride"] = 721.84}},
    ["rbxassetid://9287842106"] = {name = "Brown Springer Spaniel", prices = {["default"] = 73.43, ["Ride"] = 216.48, ["Fly|Ride"] = 353.9, ["Neon"] = 209.96, ["Neon|Ride"] = 216.39, ["Neon|Fly|Ride"] = 275.63, ["Mega"] = 1137.41, ["Mega|Ride"] = 799.76, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://83890934284839"] = {name = "Zeopod", prices = {["default"] = 2.1, ["Fly"] = 116.21, ["Ride"] = 17.07, ["Fly|Ride"] = 84.4, ["Neon"] = 12.5, ["Neon|Fly"] = 145.69, ["Neon|Ride"] = 58.45, ["Mega"] = 72.19, ["Mega|Fly|Ride"] = 615.54}},
    ["rbxassetid://107096792267421"] = {name = "General Sheepdog", prices = {["default"] = 7.59, ["Ride"] = 101.75, ["Neon"] = 44.5, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 323.59, ["Mega"] = 267.23, ["Mega|Ride"] = 334.69, ["Mega|Fly|Ride"] = 374.07}},
    ["rbxassetid://5721844511"] = {name = "Woolly Mammoth", prices = {["default"] = 2.1, ["Ride"] = 15.57, ["Fly|Ride"] = 53.08, ["Neon"] = 16.09, ["Neon|Fly"] = 36.82, ["Neon|Ride"] = 31.27, ["Neon|Fly|Ride"] = 70.76, ["Mega"] = 78.75, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 203.44}},
    ["rbxassetid://8143039445"] = {name = "Summer Walrus", prices = {["default"] = 3.93, ["Fly"] = 43.82, ["Ride"] = 21.66, ["Fly|Ride"] = 101.74, ["Neon"] = 49.87, ["Neon|Ride"] = 432.9, ["Neon|Fly|Ride"] = 230.54, ["Mega"] = 157.5, ["Mega|Ride"] = 288.96, ["Mega|Fly|Ride"] = 410.36}},
    ["rbxassetid://136696735147963"] = {name = "Chilling Spider", prices = {["default"] = 2.63, ["Ride"] = 42, ["Fly|Ride"] = 131.25, ["Neon"] = 23.63, ["Neon|Ride"] = 111.57, ["Neon|Fly|Ride"] = 451.5, ["Mega"] = 110.66, ["Mega|Ride"] = 129.88}},
    ["rbxassetid://133768672320906"] = {name = "Catte", prices = {["default"] = 24.92, ["Ride"] = 58.47, ["Fly|Ride"] = 274.89, ["Neon"] = 115.81, ["Neon|Ride"] = 230.54, ["Mega"] = 537.42, ["Mega|Ride"] = 753.85, ["Mega|Fly|Ride"] = 682.38}},
    ["rbxassetid://12139319231"] = {name = "Feesh", prices = {["default"] = 31.16, ["Fly"] = 76.13, ["Ride"] = 91.49, ["Neon|Ride"] = 485.63, ["Mega"] = 1010.8, ["Mega|Ride"] = 393.75}},
    ["rbxassetid://13685039170"] = {name = "Lobster", prices = {["default"] = 11.93, ["Neon"] = 85.3, ["Mega"] = 393.1, ["Mega|Ride"] = 1537.66, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://87668315398037"] = {name = "Mecha R4BBIT", prices = {["default"] = 28.88, ["Ride"] = 107.17, ["Fly|Ride"] = 130.87, ["Neon"] = 131.92, ["Neon|Ride"] = 865.77, ["Mega"] = 635.71, ["Mega|Ride"] = 748.13, ["Mega|Fly|Ride"] = 691.61}},
    ["rbxassetid://120262676323297"] = {name = "Kelp Hunter", prices = {["default"] = 6.93, ["Neon"] = 24.93, ["Neon|Fly|Ride"] = 92.23, ["Mega"] = 865.77, ["Mega|Fly|Ride"] = 577.9}},
    ["rbxassetid://12403864254"] = {name = "Gorilla", prices = {["default"] = 2.1, ["Fly"] = 20.58, ["Ride"] = 16.73, ["Fly|Ride"] = 43.3, ["Neon"] = 7.87, ["Neon|Ride"] = 23.82, ["Neon|Fly|Ride"] = 109.19, ["Mega"] = 55.33, ["Mega|Fly|Ride"] = 311.73}},
    ["rbxassetid://124908510040897"] = {name = "Mistletroll", prices = {["default"] = 2.1, ["Fly"] = 46.2, ["Ride"] = 27.57, ["Fly|Ride"] = 65.54, ["Neon"] = 10.23, ["Neon|Ride"] = 26.24, ["Neon|Fly|Ride"] = 288.96, ["Mega"] = 90.55, ["Mega|Ride"] = 106.13, ["Mega|Fly|Ride"] = 202.11}},
    ["rbxassetid://11189235896"] = {name = "Persian Cat", prices = {["default"] = 2.1, ["Fly"] = 19.29, ["Ride"] = 21.51, ["Fly|Ride"] = 43.32, ["Neon"] = 6.57, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 106.32, ["Mega"] = 38.06, ["Mega|Ride"] = 72.29, ["Mega|Fly|Ride"] = 136.49}},
    ["rbxassetid://14457148635"] = {name = "Magma Snail", prices = {["default"] = 2.63, ["Ride"] = 27.96, ["Fly|Ride"] = 118.13, ["Neon"] = 11.82, ["Neon|Ride"] = 43.31, ["Neon|Fly|Ride"] = 269.49, ["Mega"] = 118.13, ["Mega|Ride"] = 166.67, ["Mega|Fly|Ride"] = 295.51}},
    ["rbxassetid://11694853423"] = {name = "Shetland Pony White", prices = {["default"] = 4.34, ["Ride"] = 29.25, ["Fly|Ride"] = 57.75, ["Neon"] = 50.88, ["Neon|Fly"] = 80.1, ["Neon|Ride"] = 117.73, ["Mega"] = 461.07, ["Mega|Ride"] = 282.24, ["Mega|Fly|Ride"] = 953.44}},
    ["rbxassetid://4621220568"] = {name = "Rat", prices = {["default"] = 3.94, ["Fly"] = 26.25, ["Ride"] = 24.91, ["Fly|Ride"] = 154.98, ["Neon"] = 20.93, ["Neon|Ride"] = 44.91, ["Neon|Fly|Ride"] = 101.74, ["Mega|Ride"] = 319.26, ["Mega|Fly|Ride"] = 289.68}},
    ["rbxassetid://8938702150"] = {name = "Pine Marten", prices = {["default"] = 2.1, ["Fly"] = 33.71, ["Ride"] = 19.65, ["Fly|Ride"] = 58.45, ["Neon"] = 11.82, ["Neon|Ride"] = 43.3, ["Neon|Fly|Ride"] = 161.43, ["Mega"] = 166.69, ["Mega|Ride"] = 179.66, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://120359009390464"] = {name = "Turtle Doves", prices = {["default"] = 4.25, ["Ride"] = 43.32, ["Neon"] = 11.82, ["Neon|Fly"] = 408.19, ["Neon|Ride"] = 63, ["Mega"] = 140.44, ["Mega|Fly"] = 339.83, ["Mega|Ride"] = 141.79, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://71032455578324"] = {name = "Chihuahua", prices = {["default"] = 5.71, ["Ride"] = 52.5, ["Fly|Ride"] = 525, ["Neon"] = 56.23, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 370.13, ["Mega"] = 290.07, ["Mega|Ride"] = 417.77, ["Mega|Fly|Ride"] = 455.57}},
    ["rbxassetid://11505487641"] = {name = "Ram", prices = {["default"] = 59.06, ["Ride"] = 102.79, ["Fly|Ride"] = 131.25, ["Neon"] = 236.25, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 420, ["Mega"] = 1537.66, ["Mega|Ride"] = 1063.13, ["Mega|Fly|Ride"] = 1246.88}},
    ["rbxassetid://117821626163847"] = {name = "Chanekeh", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Fly|Ride"] = 108.24, ["Neon"] = 2.1, ["Neon|Ride"] = 31.14, ["Mega"] = 24.91, ["Mega|Fly"] = 72.52, ["Mega|Ride"] = 45.4, ["Mega|Fly|Ride"] = 393.1}},
    ["rbxassetid://14266737982"] = {name = "Cassowary", prices = {["default"] = 17.07, ["Mega"] = 640.5, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://13693650831"] = {name = "Leopard Shark", prices = {["default"] = 49.87, ["Ride"] = 79.06, ["Fly|Ride"] = 169.57, ["Neon|Fly"] = 1479.19, ["Neon|Ride"] = 281.39, ["Neon|Fly|Ride"] = 323.59, ["Mega"] = 1302.51, ["Mega|Ride"] = 910.72, ["Mega|Fly|Ride"] = 1172.84}},
    ["rbxassetid://100909868233186"] = {name = "Kappakid", prices = {["default"] = 15.75, ["Fly"] = 190.32, ["Ride"] = 27.43, ["Fly|Ride"] = 145.04, ["Neon"] = 42.15, ["Neon|Ride"] = 115.27, ["Neon|Fly|Ride"] = 320.35, ["Mega"] = 184.17, ["Mega|Ride"] = 150.44, ["Mega|Fly|Ride"] = 406.23}},
    ["rbxassetid://127061844219486"] = {name = "Patchy Bear", prices = {["default"] = 2.1, ["Fly"] = 157.5, ["Ride"] = 21.66, ["Neon"] = 2.63, ["Neon|Ride"] = 24.34, ["Neon|Fly|Ride"] = 145.03, ["Mega"] = 20.98, ["Mega|Ride"] = 55.13, ["Mega|Fly|Ride"] = 138.41}},
    ["rbxassetid://6998402749"] = {name = "Merhorse", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 19.5, ["Fly|Ride"] = 84.42, ["Neon"] = 13.13, ["Neon|Fly"] = 35.75, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 87.94, ["Mega"] = 150.44, ["Mega|Fly"] = 177.5, ["Mega|Ride"] = 142.87, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://3181727196"] = {name = "Beaver", prices = {["default"] = 2.1, ["Fly"] = 17.3, ["Ride"] = 15.28, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 18.46, ["Neon|Fly|Ride"] = 50.12, ["Mega"] = 22.11, ["Mega|Ride"] = 58.45, ["Mega|Fly|Ride"] = 211.6}},
    ["rbxassetid://10377935981"] = {name = "Badger", prices = {["default"] = 2.1, ["Fly"] = 64.32, ["Ride"] = 18.45, ["Fly|Ride"] = 91.32, ["Neon"] = 3.82, ["Neon|Ride"] = 20.57, ["Neon|Fly|Ride"] = 116.89, ["Mega"] = 29.23, ["Mega|Fly"] = 111.48, ["Mega|Ride"] = 51.19, ["Mega|Fly|Ride"] = 135.19}},
    ["rbxassetid://118143096743818"] = {name = "Granny Wolf", prices = {["default"] = 2.1, ["Ride"] = 41.51, ["Fly|Ride"] = 65.63, ["Neon"] = 2.1, ["Neon|Ride"] = 140.78, ["Mega"] = 13.13, ["Mega|Fly|Ride"] = 169.99}},
    ["rbxassetid://18819382634"] = {name = "Singularity Beetle", prices = {["default"] = 4.86, ["Ride"] = 157.5, ["Neon"] = 33.56, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 649.34, ["Mega"] = 153.57, ["Mega|Fly|Ride"] = 785.54}},
    ["rbxassetid://13664716167"] = {name = "Ostrich", prices = {["default"] = 8.33, ["Fly"] = 39.38, ["Ride"] = 71.45, ["Neon"] = 67.8, ["Neon|Ride"] = 200.58, ["Neon|Fly|Ride"] = 287.44, ["Mega"] = 346.5, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 1298.66}},
    ["rbxassetid://3710822879"] = {name = "Penguin", prices = {["default"] = 16.25, ["Fly"] = 18.41, ["Ride"] = 19.67, ["Fly|Ride"] = 41.96, ["Neon"] = 39.45, ["Neon|Ride"] = 39.37, ["Neon|Fly|Ride"] = 106.3, ["Mega|Ride"] = 449.13, ["Mega|Fly|Ride"] = 410.18}},
    ["rbxassetid://12778628745"] = {name = "Chef Gorilla", prices = {["default"] = 87.94, ["Ride"] = 141.72, ["Fly|Ride"] = 289.16, ["Neon"] = 461.06, ["Neon|Ride"] = 514.06, ["Mega"] = 1909.69, ["Mega|Ride"] = 2056.2, ["Mega|Fly|Ride"] = 1629.8}},
    ["rbxassetid://138841259551372"] = {name = "Vermilion Butterfly", prices = {["default"] = 35.7, ["Ride"] = 131.25, ["Fly|Ride"] = 151.02, ["Neon"] = 126, ["Neon|Fly|Ride"] = 385, ["Mega"] = 456.1, ["Mega|Fly"] = 664.49, ["Mega|Ride"] = 561.75}},
    ["rbxassetid://3181727125"] = {name = "Snow Puma", prices = {["default"] = 2.1, ["Fly"] = 16.72, ["Ride"] = 15.75, ["Fly|Ride"] = 58.47, ["Neon"] = 2.1, ["Neon|Fly"] = 20.98, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 62.26, ["Mega"] = 31.4, ["Mega|Ride"] = 86.59, ["Mega|Fly|Ride"] = 411.25}},
    ["rbxassetid://3181728160"] = {name = "Shiba Inu", prices = {["default"] = 2.1, ["Fly"] = 17.28, ["Ride"] = 16.25, ["Fly|Ride"] = 34.13, ["Neon"] = 3.94, ["Neon|Fly"] = 24.91, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 42, ["Mega"] = 32.82, ["Mega|Fly"] = 145.03, ["Mega|Ride"] = 39.37, ["Mega|Fly|Ride"] = 91.87}},
    ["rbxassetid://3261465893"] = {name = "Blue Dog", prices = {["default"] = 409.49, ["Fly"] = 472.5, ["Ride"] = 496.13, ["Fly|Ride"] = 607.53, ["Neon|Fly|Ride"] = 1901.82}},
    ["rbxassetid://15504846154"] = {name = "Eggnog Hare", prices = {["default"] = 5.24, ["Ride"] = 74.82, ["Fly|Ride"] = 262.5, ["Neon"] = 28.88, ["Neon|Ride"] = 105, ["Mega"] = 276.65, ["Mega|Ride"] = 381.36, ["Mega|Fly|Ride"] = 1299.73}},
    ["rbxassetid://4708551244"] = {name = "Dingo", prices = {["default"] = 2.1, ["Ride"] = 15.72, ["Fly|Ride"] = 45.94, ["Neon"] = 3.94, ["Neon|Fly"] = 43.3, ["Neon|Ride"] = 16.94, ["Neon|Fly|Ride"] = 55.1, ["Mega"] = 45.47, ["Mega|Fly"] = 129.88, ["Mega|Ride"] = 74.82, ["Mega|Fly|Ride"] = 131.23}},
    ["rbxassetid://140434791311540"] = {name = "French Bulldog", prices = {["default"] = 65.63, ["Ride"] = 118.1, ["Fly|Ride"] = 241.34, ["Neon"] = 273.67, ["Neon|Ride"] = 339.3, ["Neon|Fly|Ride"] = 580.95, ["Mega"] = 824.35, ["Mega|Ride"] = 1050, ["Mega|Fly|Ride"] = 1033.44}},
    ["rbxassetid://5067924710"] = {name = "Monkey", prices = {["default"] = 2.1, ["Ride"] = 19.5, ["Fly|Ride"] = 57.2, ["Neon"] = 9.59, ["Neon|Fly"] = 70.86, ["Neon|Ride"] = 22.29, ["Neon|Fly|Ride"] = 62.47, ["Mega"] = 103.69, ["Mega|Ride"] = 126.27, ["Mega|Fly|Ride"] = 237.46}},
    ["rbxassetid://73677246948616"] = {name = "Black Tiger", prices = {["default"] = 2.1, ["Ride"] = 21.92, ["Fly|Ride"] = 153.57, ["Neon"] = 2.1, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 154.75, ["Mega"] = 15.25, ["Mega|Fly"] = 85.32, ["Mega|Ride"] = 53.76, ["Mega|Fly|Ride"] = 144.22}},
    ["rbxassetid://17662893972"] = {name = "Pretty Pony", prices = {["default"] = 72.45, ["Fly"] = 145.04, ["Ride"] = 85.32, ["Fly|Ride"] = 216.45, ["Neon"] = 157.49, ["Neon|Ride"] = 259.74, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 721.84, ["Mega|Ride"] = 590.63, ["Mega|Fly|Ride"] = 643.1}},
    ["rbxassetid://16722908853"] = {name = "Dotted Eggy", prices = {["default"] = 2.1, ["Ride"] = 49.81, ["Neon"] = 2.63, ["Neon|Ride"] = 56.3, ["Neon|Fly|Ride"] = 129.88, ["Mega"] = 46.92, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 118.13}},
    ["rbxassetid://3409443896"] = {name = "Wild Boar", prices = {["default"] = 41.99, ["Fly"] = 108.25, ["Ride"] = 72.53, ["Fly|Ride"] = 118.13, ["Neon"] = 216.45, ["Neon|Ride"] = 214.29, ["Neon|Fly|Ride"] = 552.57}},
    ["rbxassetid://12432807176"] = {name = "Possum", prices = {["default"] = 4.34, ["Neon"] = 29.9, ["Neon|Ride"] = 52.5, ["Mega"] = 78.75, ["Mega|Ride"] = 287.87, ["Mega|Fly|Ride"] = 370.13}},
    ["rbxassetid://94550121082603"] = {name = "Lionfish", prices = {["default"] = 3.93, ["Fly"] = 72.53, ["Ride"] = 19.69, ["Neon"] = 16.02, ["Neon|Ride"] = 121.96, ["Neon|Fly|Ride"] = 406.88, ["Mega"] = 98.44, ["Mega|Ride"] = 210, ["Mega|Fly|Ride"] = 575.6}},
    ["rbxassetid://15096097714"] = {name = "Evil Rock", prices = {["default"] = 49.81, ["Ride"] = 146.83, ["Fly|Ride"] = 321.49, ["Neon"] = 324.68, ["Mega|Ride"] = 2521.32}},
    ["rbxassetid://117664495619345"] = {name = "Fire Foal", prices = {["default"] = 2.1, ["Fly"] = 100.25, ["Ride"] = 26.53, ["Fly|Ride"] = 141.86, ["Neon"] = 4.72, ["Neon|Ride"] = 33.45, ["Neon|Fly|Ride"] = 97.13, ["Mega"] = 32.82, ["Mega|Ride"] = 70.88, ["Mega|Fly|Ride"] = 215.14}},
    ["rbxassetid://8938701683"] = {name = "Red Cardinal", prices = {["default"] = 2.1, ["Fly"] = 19.5, ["Ride"] = 21.66, ["Fly|Ride"] = 72.52, ["Neon"] = 11.8, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 72.52, ["Mega"] = 131.25, ["Mega|Fly|Ride"] = 418.83}},
    ["rbxassetid://12489700965"] = {name = "Tarsier", prices = {["default"] = 7.69, ["Fly"] = 33.56, ["Ride"] = 115.82, ["Fly|Ride"] = 131.25, ["Neon"] = 38.03, ["Neon|Ride"] = 65.62, ["Neon|Fly|Ride"] = 160.18, ["Mega"] = 280.02, ["Mega|Ride"] = 477.26, ["Mega|Fly|Ride"] = 465.94}},
    ["rbxassetid://11765322595"] = {name = "Gingerbread Reindeer", prices = {["default"] = 6.55, ["Fly"] = 44.6, ["Ride"] = 21.66, ["Fly|Ride"] = 80.7, ["Neon"] = 31.13, ["Neon|Fly"] = 86.63, ["Neon|Ride"] = 55.26, ["Neon|Fly|Ride"] = 85.32, ["Mega"] = 226.09, ["Mega|Ride"] = 229.41, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://16382424275"] = {name = "Nautilus", prices = {["default"] = 39.37, ["Fly"] = 45.94, ["Ride"] = 35.43, ["Fly|Ride"] = 64.95, ["Neon"] = 70.45, ["Neon|Ride"] = 77.24, ["Neon|Fly|Ride"] = 108.94, ["Mega"] = 316.32, ["Mega|Ride"] = 361.72, ["Mega|Fly|Ride"] = 380.25}},
    ["rbxassetid://93997399823425"] = {name = "Chocolate Dutch Guinea Pig", prices = {["default"] = 49.88, ["Ride"] = 97.13, ["Fly|Ride"] = 145.04, ["Neon"] = 248.82, ["Neon|Ride"] = 309.21, ["Neon|Fly|Ride"] = 392.44, ["Mega"] = 1145.7, ["Mega|Ride"] = 1195.68, ["Mega|Fly|Ride"] = 1048.95}},
    ["rbxassetid://75866760046580"] = {name = "Skelebat", prices = {["default"] = 3.56, ["Ride"] = 29.25, ["Fly|Ride"] = 262.5, ["Neon"] = 11.81, ["Neon|Ride"] = 43.3, ["Neon|Fly|Ride"] = 230.54, ["Mega"] = 77.32, ["Mega|Ride"] = 154.88, ["Mega|Fly|Ride"] = 280.22}},
    ["rbxassetid://111661922676557"] = {name = "Momma Moose", prices = {["default"] = 7.88, ["Ride"] = 29.25, ["Fly|Ride"] = 65.62, ["Neon"] = 17.05, ["Neon|Ride"] = 60.38, ["Neon|Fly|Ride"] = 129.88, ["Mega"] = 122.21, ["Mega|Fly"] = 288.96, ["Mega|Ride"] = 209.96, ["Mega|Fly|Ride"] = 374.46}},
    ["rbxassetid://17059860310"] = {name = "Elasmosaurus", prices = {["default"] = 11.81, ["Fly"] = 71.34, ["Ride"] = 34.13, ["Fly|Ride"] = 1443.67, ["Neon"] = 58.45, ["Neon|Fly|Ride"] = 145.03, ["Mega|Ride"] = 324.68, ["Mega|Fly|Ride"] = 430.74}},
    ["rbxassetid://10306934599"] = {name = "Camel", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 12.6, ["Fly|Ride"] = 101.75, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 16.25, ["Neon|Fly|Ride"] = 50.88, ["Mega"] = 10.48, ["Mega|Ride"] = 41.2, ["Mega|Fly|Ride"] = 115.9}},
    ["rbxassetid://13104107016"] = {name = "Puffer Fish", prices = {["default"] = 87.33, ["Ride"] = 149.38, ["Fly|Ride"] = 319.31, ["Neon"] = 229.78, ["Neon|Fly"] = 2453.36, ["Neon|Ride"] = 307.78, ["Neon|Fly|Ride"] = 643.13, ["Mega"] = 1081.14, ["Mega|Ride"] = 986.98, ["Mega|Fly|Ride"] = 1731.54}},
    ["rbxassetid://17183022910"] = {name = "Mole", prices = {["default"] = 2.1, ["Fly|Ride"] = 108.94, ["Neon"] = 3.93, ["Neon|Ride"] = 51.96, ["Mega"] = 41.51, ["Mega|Ride"] = 115.81, ["Mega|Fly|Ride"] = 446.09}},
    ["rbxassetid://5721844051"] = {name = "Stegosaurus", prices = {["default"] = 2.1, ["Ride"] = 17.05, ["Fly|Ride"] = 132.29, ["Neon"] = 13.11, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 123.59, ["Mega"] = 157.5, ["Mega|Ride"] = 418.51, ["Mega|Fly|Ride"] = 280.23}},
    ["rbxassetid://114921997566126"] = {name = "S'mores Raccoon", prices = {["default"] = 78.75, ["Ride"] = 156.19, ["Neon"] = 327.48, ["Neon|Ride"] = 322.97, ["Neon|Fly|Ride"] = 578.37, ["Mega"] = 1191.87, ["Mega|Ride"] = 2886.24, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://93038040448121"] = {name = "Nurse Shark", prices = {["default"] = 2.1, ["Ride"] = 72.22, ["Neon"] = 4.76, ["Neon|Ride"] = 24.76, ["Neon|Fly|Ride"] = 154.47, ["Mega"] = 58.99, ["Mega|Ride"] = 114.19, ["Mega|Fly|Ride"] = 311.07}},
    ["rbxassetid://13936750528"] = {name = "River", prices = {["default"] = 5.24}},
    ["rbxassetid://103142927308458"] = {name = "Black-Footed Ferret", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 32.49, ["Fly|Ride"] = 254.84, ["Neon"] = 4.62, ["Neon|Fly|Ride"] = 105, ["Mega"] = 49.88, ["Mega|Fly"] = 127.72, ["Mega|Ride"] = 73.5, ["Mega|Fly|Ride"] = 258.93}},
    ["rbxassetid://3199974219"] = {name = "Pet Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13803784751"] = {name = "Happy Clam", prices = {["default"] = 160.19, ["Ride"] = 245.7, ["Fly|Ride"] = 299.7, ["Neon"] = 523.69, ["Neon|Ride"] = 495.1, ["Neon|Fly|Ride"] = 723.19, ["Mega"] = 2406.83, ["Mega|Fly|Ride"] = 2493.75}},
    ["rbxassetid://13665210525"] = {name = "Warthog", prices = {["default"] = 5.13, ["Ride"] = 58.47, ["Neon"] = 24.92, ["Neon|Ride"] = 91.72, ["Neon|Fly|Ride"] = 136.37, ["Mega"] = 111.57, ["Mega|Ride"] = 145.03, ["Mega|Fly|Ride"] = 301.94}},
    ["rbxassetid://18515939072"] = {name = "Black Marlin", prices = {["default"] = 2.1, ["Fly"] = 72.53, ["Ride"] = 19.69, ["Neon"] = 5.24, ["Neon|Ride"] = 27.77, ["Neon|Fly|Ride"] = 287.87, ["Mega"] = 45.42, ["Mega|Ride"] = 99.8, ["Mega|Fly|Ride"] = 188.32}},
    ["rbxassetid://16075008092"] = {name = "Fanghorn Tortoise", prices = {["default"] = 3.94, ["Ride"] = 24.44, ["Neon"] = 52.49, ["Neon|Ride"] = 97.42, ["Neon|Fly|Ride"] = 432.9, ["Mega"] = 361.48, ["Mega|Ride"] = 689.3, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://8566684181"] = {name = "Giant Black Scarab", prices = {["default"] = 10.5, ["Fly"] = 103.47, ["Ride"] = 17.05, ["Fly|Ride"] = 58.47, ["Neon"] = 94.17, ["Neon|Ride"] = 101.74, ["Neon|Fly|Ride"] = 127.03, ["Mega"] = 388.5, ["Mega|Ride"] = 383.25, ["Mega|Fly|Ride"] = 452.69}},
    ["rbxassetid://118691035196137"] = {name = "Shiver Wolf", prices = {["default"] = 24.15, ["Ride"] = 59.07, ["Fly|Ride"] = 288.96, ["Neon"] = 114.19, ["Neon|Ride"] = 163.9, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 336, ["Mega|Ride"] = 435.54, ["Mega|Fly|Ride"] = 676.14}},
    ["rbxassetid://3743735223"] = {name = "Brown Bear", prices = {["default"] = 175.35, ["Fly"] = 341.25, ["Ride"] = 249.37, ["Fly|Ride"] = 247.17, ["Neon"] = 652.47, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 720.77, ["Mega|Fly|Ride"] = 1837.5}},
    ["rbxassetid://3934251801"] = {name = "Sloth", prices = {["default"] = 6.57, ["Fly"] = 15.75, ["Ride"] = 16.88, ["Fly|Ride"] = 39.38, ["Neon"] = 27.3, ["Neon|Fly"] = 98.44, ["Neon|Ride"] = 31.43, ["Neon|Fly|Ride"] = 72.19, ["Mega"] = 577.9, ["Mega|Ride"] = 411.25, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://12139338880"] = {name = "Frogspawn", prices = {["default"] = 2.63, ["Ride"] = 43.31, ["Fly|Ride"] = 145.03, ["Neon"] = 16.94, ["Neon|Ride"] = 41.51, ["Neon|Fly|Ride"] = 216.45, ["Mega"] = 212.14, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://8070926551"] = {name = "Snow Leopard", prices = {["default"] = 45.94, ["Fly"] = 230.55, ["Ride"] = 145.04, ["Neon"] = 78.73, ["Neon|Ride"] = 107.15, ["Mega"] = 288.96, ["Mega|Ride"] = 319.26, ["Mega|Fly|Ride"] = 634.18}},
    ["rbxassetid://76712147705770"] = {name = "Tuxedo Cat", prices = {["default"] = 49.88, ["Fly"] = 86.6, ["Ride"] = 43.31, ["Fly|Ride"] = 80.1, ["Neon"] = 129.88, ["Neon|Fly"] = 432.9, ["Neon|Ride"] = 234.89, ["Neon|Fly|Ride"] = 319.26, ["Mega"] = 779.2, ["Mega|Ride"] = 744.41, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://15685468962"] = {name = "Tasmanian Devil", prices = {["default"] = 15.74, ["Neon"] = 262.5, ["Neon|Ride"] = 577.9, ["Mega"] = 811.67, ["Mega|Ride"] = 811.67, ["Mega|Fly|Ride"] = 612.29}},
    ["rbxassetid://123288277753363"] = {name = "Tri-horned Treehopper", prices = {["default"] = 355.31, ["Ride"] = 314.98, ["Fly|Ride"] = 459.38, ["Neon"] = 1181.25, ["Neon|Fly|Ride"] = 1351.88, ["Mega"] = 5483.52, ["Mega|Fly|Ride"] = 5375.78}},
    ["rbxassetid://6060987821"] = {name = "Yeti", prices = {["default"] = 37.9, ["Fly"] = 145.04, ["Ride"] = 32.78, ["Fly|Ride"] = 78.75, ["Neon"] = 149.86, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 615.54, ["Mega|Ride"] = 607.45, ["Mega|Fly|Ride"] = 915.23}},
    ["rbxassetid://9549841158"] = {name = "Zebra", prices = {["default"] = 2.1, ["Fly"] = 16.25, ["Ride"] = 14.42, ["Fly|Ride"] = 35.11, ["Neon"] = 2.1, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 18.46, ["Neon|Fly|Ride"] = 49.88, ["Mega"] = 21.66, ["Mega|Ride"] = 45.47, ["Mega|Fly|Ride"] = 145.69}},
    ["rbxassetid://13883282884"] = {name = "Hermit Crab", prices = {["default"] = 6.04, ["Ride"] = 39.37, ["Neon"] = 17.33, ["Neon|Ride"] = 69.96, ["Neon|Fly|Ride"] = 231.6, ["Mega"] = 152.25, ["Mega|Ride"] = 332.26, ["Mega|Fly|Ride"] = 322.76}},
    ["rbxassetid://92626539723202"] = {name = "Sea Angel", prices = {["default"] = 7.87, ["Fly"] = 34.13, ["Ride"] = 36.75, ["Fly|Ride"] = 157.5, ["Neon"] = 13.71, ["Neon|Fly"] = 80.1, ["Neon|Ride"] = 68.25, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 93.87, ["Mega|Fly"] = 577.9, ["Mega|Ride"] = 1298.66, ["Mega|Fly|Ride"] = 380.96}},
    ["rbxassetid://15848329383"] = {name = "Jellyfish", prices = {["default"] = 594.57, ["Ride"] = 609.36, ["Fly|Ride"] = 696.95, ["Neon"] = 1839.75, ["Neon|Ride"] = 1693.13, ["Neon|Fly|Ride"] = 1706.25, ["Mega|Fly|Ride"] = 4793.25}},
    ["rbxassetid://5721843846"] = {name = "Sabertooth", prices = {["default"] = 2.1, ["Fly"] = 70.88, ["Ride"] = 16.25, ["Fly|Ride"] = 63.13, ["Neon"] = 14.86, ["Neon|Ride"] = 61.7, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 244.59, ["Mega|Fly|Ride"] = 316.98}},
    ["rbxassetid://9475753090"] = {name = "Albatross", prices = {["default"] = 3.94, ["Fly"] = 19.5, ["Ride"] = 21, ["Fly|Ride"] = 56.44, ["Neon"] = 42.87, ["Neon|Ride"] = 72.52, ["Neon|Fly|Ride"] = 115.27, ["Mega"] = 285.72, ["Mega|Fly"] = 276.94, ["Mega|Ride"] = 307.78, ["Mega|Fly|Ride"] = 755.39}},
    ["rbxassetid://96894173636082"] = {name = "Clementine Owl", prices = {["default"] = 6.55, ["Fly"] = 28.04, ["Ride"] = 30.19, ["Fly|Ride"] = 68.31, ["Neon"] = 15.1, ["Neon|Fly"] = 78.73, ["Neon|Ride"] = 42.2, ["Neon|Fly|Ride"] = 131.19, ["Mega"] = 111.48, ["Mega|Ride"] = 137.82, ["Mega|Fly|Ride"] = 408.19}},
    ["rbxassetid://10318105683"] = {name = "Orange Butterfly", prices = {["default"] = 53.39, ["Fly"] = 91.08, ["Ride"] = 59.07, ["Fly|Ride"] = 86.6, ["Neon"] = 216.45, ["Neon|Fly|Ride"] = 332.26, ["Mega|Ride"] = 845.25, ["Mega|Fly|Ride"] = 598.5}},
    ["rbxassetid://15937689999"] = {name = "Rattlesnake", prices = {["default"] = 2.1, ["Ride"] = 34.13, ["Fly|Ride"] = 57.75, ["Neon"] = 7.82, ["Neon|Ride"] = 58.45, ["Neon|Fly|Ride"] = 210, ["Mega"] = 86.63, ["Mega|Ride"] = 194.81, ["Mega|Fly|Ride"] = 307.78}},
    ["rbxassetid://10971808447"] = {name = "Evil Basilisk", prices = {["default"] = 6.95, ["Fly"] = 52.5, ["Ride"] = 20.57, ["Fly|Ride"] = 62.26, ["Neon"] = 98.44, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 140.78, ["Mega"] = 721.84, ["Mega|Ride"] = 389.61, ["Mega|Fly|Ride"] = 577.9}},
    ["rbxassetid://99104623628550"] = {name = "Snorgle", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 22.44, ["Fly|Ride"] = 72.52, ["Neon"] = 3.93, ["Neon|Ride"] = 31.5, ["Neon|Fly|Ride"] = 99.75, ["Mega"] = 124.89, ["Mega|Ride"] = 102.83, ["Mega|Fly|Ride"] = 313.85}},
    ["rbxassetid://136705425555561"] = {name = "Emperor Shrimp", prices = {["default"] = 14.44, ["Neon"] = 24.94, ["Mega"] = 202.15, ["Mega|Ride"] = 245.67}},
    ["rbxassetid://14398819258"] = {name = "Longhorn Cow", prices = {["default"] = 21.66, ["Ride"] = 143.59, ["Neon"] = 245.67, ["Mega"] = 331.42, ["Mega|Ride"] = 615.54, ["Mega|Fly|Ride"] = 1082.22}},
    ["rbxassetid://4708551284"] = {name = "Koala", prices = {["default"] = 11.52, ["Fly"] = 33.56, ["Ride"] = 26.25, ["Fly|Ride"] = 52.5, ["Neon"] = 44.63, ["Neon|Ride"] = 58.45, ["Neon|Fly|Ride"] = 142.87, ["Mega"] = 383.12, ["Mega|Ride"] = 311.07, ["Mega|Fly|Ride"] = 431.81}},
    ["rbxassetid://4115249264"] = {name = "Zombie Buffalo", prices = {["default"] = 202, ["Fly"] = 270.6, ["Ride"] = 245.44, ["Fly|Ride"] = 242.82, ["Neon"] = 1234.41, ["Neon|Ride"] = 841.97, ["Neon|Fly|Ride"] = 866.25, ["Mega|Fly|Ride"] = 3938.13}},
    ["rbxassetid://8939633862"] = {name = "Salamander", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 16.56, ["Fly|Ride"] = 55.26, ["Neon"] = 36.75, ["Neon|Ride"] = 31.46, ["Neon|Fly|Ride"] = 186.75, ["Mega"] = 154.47, ["Mega|Ride"] = 284.95, ["Mega|Fly|Ride"] = 262.82}},
    ["rbxassetid://7734902431"] = {name = "Halloween White Mummy Cat", prices = {["default"] = 2.1, ["Ride"] = 29.25, ["Fly|Ride"] = 116.82, ["Neon"] = 11.81, ["Neon|Ride"] = 277.06, ["Neon|Fly|Ride"] = 113.29, ["Mega"] = 105, ["Mega|Fly"] = 361.48, ["Mega|Ride"] = 142.87}},
    ["rbxassetid://115869632070663"] = {name = "Snowball Pug", prices = {["default"] = 26.24, ["Ride"] = 91.88, ["Fly|Ride"] = 232.32, ["Neon"] = 76.13, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 282.19, ["Mega"] = 330.75, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 512.54}},
    ["rbxassetid://8077189379"] = {name = "Husky", prices = {["default"] = 56.43, ["Ride"] = 70.93, ["Fly|Ride"] = 108.42, ["Neon"] = 261.66, ["Neon|Ride"] = 274.31, ["Neon|Fly|Ride"] = 445.47, ["Mega|Ride"] = 1460.42, ["Mega|Fly|Ride"] = 994.49}},
    ["rbxassetid://98003529163435"] = {name = "Maine Coon", prices = {["default"] = 13.1, ["Fly"] = 64.32, ["Ride"] = 56.23, ["Fly|Ride"] = 145.25, ["Neon"] = 63, ["Neon|Ride"] = 94.54, ["Neon|Fly|Ride"] = 432.9, ["Mega"] = 168, ["Mega|Ride"] = 242.82, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://12488273089"] = {name = "Yellow-lipped Sea Krait", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 15.59, ["Fly|Ride"] = 59.06, ["Neon"] = 15.73, ["Neon|Ride"] = 86.63}},
    ["rbxassetid://96760582519875"] = {name = "Cozy Mistletroll", prices = {["default"] = 4.6, ["Ride"] = 38.04, ["Fly|Ride"] = 395.06, ["Neon"] = 16.92, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 136.49, ["Mega"] = 122.14, ["Mega|Fly"] = 259.74, ["Mega|Ride"] = 142.87, ["Mega|Fly|Ride"] = 297.94}},
    ["rbxassetid://85229142142232"] = {name = "Bunny Swirl", prices = {["default"] = 59.06, ["Ride"] = 99.68, ["Neon"] = 175.35, ["Neon|Ride"] = 209.99, ["Neon|Fly|Ride"] = 280.35, ["Mega"] = 576.22, ["Mega|Ride"] = 498.75, ["Mega|Fly|Ride"] = 523.95}},
    ["rbxassetid://121192022038625"] = {name = "Stygian Owl", prices = {["default"] = 2.1, ["Ride"] = 39.38, ["Neon"] = 5.97, ["Neon|Fly"] = 107.16, ["Neon|Ride"] = 41.13, ["Mega"] = 35.44, ["Mega|Ride"] = 103.69, ["Mega|Fly|Ride"] = 188.32}},
    ["rbxassetid://83732262844708"] = {name = "Pain au Chat", prices = {["default"] = 3.94, ["Ride"] = 254.36, ["Neon"] = 52.5, ["Mega"] = 170.63, ["Mega|Ride"] = 370.13, ["Mega|Fly|Ride"] = 274.32}},
    ["rbxassetid://12792506715"] = {name = "Goose", prices = {["default"] = 1680, ["Ride"] = 1640.63, ["Fly|Ride"] = 1968.75, ["Neon|Fly|Ride"] = 4476.68, ["Mega|Fly|Ride"] = 15118.69}},
    ["rbxassetid://12779257292"] = {name = "Pudding Cat", prices = {["default"] = 11.78, ["Ride"] = 28.46, ["Fly|Ride"] = 93.09, ["Neon"] = 60.38, ["Neon|Ride"] = 173.16, ["Neon|Fly|Ride"] = 156.45, ["Mega"] = 262.5, ["Mega|Ride"] = 249.38, ["Mega|Fly|Ride"] = 453.64}},
    ["rbxassetid://83376259738301"] = {name = "Mrs. Whiskerpips", prices = {["default"] = 3.94, ["Fly"] = 77.24, ["Ride"] = 21.27, ["Fly|Ride"] = 92.23, ["Neon"] = 7.88, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 34.1, ["Neon|Fly|Ride"] = 97.07, ["Mega"] = 73.5, ["Mega|Ride"] = 86.63, ["Mega|Fly|Ride"] = 214.1}},
    ["rbxassetid://110894046614323"] = {name = "Partridge", prices = {["default"] = 12.15, ["Ride"] = 106.07, ["Neon"] = 97.42, ["Neon|Ride"] = 288.96, ["Mega"] = 272.73, ["Mega|Fly|Ride"] = 418.83}},
    ["rbxassetid://114034119324343"] = {name = "Muskrat", prices = {["default"] = 2.1, ["Fly|Ride"] = 432.9, ["Neon"] = 2.63, ["Neon|Ride"] = 23.63, ["Mega"] = 11.79, ["Mega|Ride"] = 47.62, ["Mega|Fly|Ride"] = 140.7}},
    ["rbxassetid://15547904644"] = {name = "Harp Seal", prices = {["default"] = 78.44, ["Ride"] = 139.65, ["Fly|Ride"] = 396.52, ["Neon"] = 313.69, ["Neon|Ride"] = 361.48, ["Neon|Fly|Ride"] = 510.56, ["Mega"] = 1050, ["Mega|Ride"] = 1081.5, ["Mega|Fly|Ride"] = 1128.75}},
    ["rbxassetid://14978702254"] = {name = "Scarecrow Cat", prices = {["default"] = 3.92, ["Ride"] = 21.18, ["Fly|Ride"] = 131.24, ["Neon"] = 21.82, ["Neon|Ride"] = 72.52, ["Neon|Fly|Ride"] = 129.88, ["Mega"] = 192.67, ["Mega|Ride"] = 229.31, ["Mega|Fly|Ride"] = 397.18}},
    ["rbxassetid://95871612352029"] = {name = "Cold Cube", prices = {["default"] = 3.94, ["Ride"] = 24.93, ["Neon"] = 9.19, ["Neon|Ride"] = 71.14, ["Neon|Fly|Ride"] = 145.03, ["Mega"] = 112.88, ["Mega|Ride"] = 330.83, ["Mega|Fly|Ride"] = 288.96}},
    ["rbxassetid://114456035353449"] = {name = "Bauble Buddies", prices = {["default"] = 39.38, ["Fly"] = 58.45, ["Ride"] = 36.75, ["Fly|Ride"] = 108.24, ["Neon"] = 70.88, ["Neon|Fly"] = 216.45, ["Neon|Ride"] = 120.74, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 242.82, ["Mega|Ride"] = 288.16, ["Mega|Fly|Ride"] = 378}},
    ["rbxassetid://15383967605"] = {name = "Gingerbread Mouse", prices = {["default"] = 3.91, ["Fly"] = 157.5, ["Ride"] = 26.24, ["Fly|Ride"] = 90.8, ["Neon"] = 23.16, ["Neon|Ride"] = 44.63, ["Neon|Fly|Ride"] = 115.81, ["Mega"] = 170.63, ["Mega|Ride"] = 149.89, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://11767069383"] = {name = "Woolly Rhino", prices = {["default"] = 102.84, ["Ride"] = 108.38, ["Neon"] = 288.96, ["Neon|Ride"] = 523.69, ["Mega"] = 1010.8, ["Mega|Ride"] = 828.47, ["Mega|Fly|Ride"] = 1267.88}},
    ["rbxassetid://95133623103638"] = {name = "Samoyed", prices = {["default"] = 3.91, ["Fly|Ride"] = 157.49, ["Neon"] = 19.67, ["Neon|Ride"] = 82.49, ["Neon|Fly|Ride"] = 131.15, ["Mega"] = 91.86, ["Mega|Ride"] = 128.63, ["Mega|Fly|Ride"] = 288.89}},
    ["rbxassetid://8071236757"] = {name = "St Bernard", prices = {["default"] = 12.7, ["Fly"] = 65.63, ["Ride"] = 21.66, ["Fly|Ride"] = 53.82, ["Neon"] = 42.84, ["Neon|Ride"] = 58.45, ["Neon|Fly|Ride"] = 108.24, ["Mega"] = 277.94, ["Mega|Ride"] = 273, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://14276930615"] = {name = "Alley Cat", prices = {["default"] = 157.5, ["Fly"] = 245.7, ["Ride"] = 211.07, ["Fly|Ride"] = 288.75, ["Neon"] = 678.57, ["Neon|Ride"] = 522.38, ["Neon|Fly|Ride"] = 761.24, ["Mega|Fly|Ride"] = 2145.94}},
    ["rbxassetid://6498256417"] = {name = "Dolphin", prices = {["default"] = 2.1, ["Fly"] = 25.38, ["Ride"] = 21, ["Fly|Ride"] = 49.76, ["Neon"] = 16.96, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 24.94, ["Neon|Fly|Ride"] = 82.61, ["Mega|Ride"] = 173.3, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://7734900468"] = {name = "Halloween White Skeleton Dog", prices = {["default"] = 3.24, ["Fly"] = 24.9, ["Ride"] = 20.67, ["Fly|Ride"] = 58.47, ["Neon"] = 22.14, ["Neon|Ride"] = 35.41, ["Neon|Fly|Ride"] = 145.03, ["Mega"] = 157.5, ["Mega|Ride"] = 186.38, ["Mega|Fly|Ride"] = 231}},
    ["rbxassetid://9982202041"] = {name = "Poodle", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 15.81, ["Fly|Ride"] = 52.5, ["Neon"] = 2.1, ["Neon|Fly"] = 19.51, ["Neon|Ride"] = 15.44, ["Neon|Fly|Ride"] = 43.19, ["Mega"] = 11.8, ["Mega|Ride"] = 27.57, ["Mega|Fly|Ride"] = 76.13}},
    ["rbxassetid://73671766703168"] = {name = "Pilot Gull", prices = {["default"] = 2.1, ["Fly"] = 38.56, ["Ride"] = 20.11, ["Neon"] = 2.1, ["Neon|Ride"] = 43.3, ["Neon|Fly|Ride"] = 77.24, ["Mega"] = 14.42, ["Mega|Ride"] = 36.82, ["Mega|Fly|Ride"] = 117.74}},
    ["rbxassetid://14146127209"] = {name = "Indian Leopard", prices = {["default"] = 2.1, ["Fly"] = 135.73, ["Ride"] = 19.69, ["Neon"] = 21.66, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 508.33, ["Mega"] = 145.03, ["Mega|Ride"] = 239.18}},
    ["rbxassetid://113558592714438"] = {name = "Seabed Creeper", prices = {["default"] = 72.19, ["Ride"] = 135.55, ["Neon"] = 408.19, ["Neon|Ride"] = 597.19, ["Neon|Fly|Ride"] = 630, ["Mega"] = 482.67}},
    ["rbxassetid://4281674713"] = {name = "Bee", prices = {["default"] = 3.93, ["Fly"] = 17.07, ["Ride"] = 17.07, ["Fly|Ride"] = 34.13, ["Neon"] = 6.57, ["Neon|Fly"] = 24.94, ["Neon|Ride"] = 23.82, ["Neon|Fly|Ride"] = 64.95, ["Mega"] = 131.42, ["Mega|Fly"] = 214.31, ["Mega|Ride"] = 107.44, ["Mega|Fly|Ride"] = 171.94}},
    ["rbxassetid://5862774392"] = {name = "Bat", prices = {["default"] = 2.63, ["Fly"] = 18.38, ["Ride"] = 19.09, ["Fly|Ride"] = 76.13, ["Neon"] = 7.39, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 47.25, ["Mega"] = 135.16, ["Mega|Fly"] = 145.03, ["Mega|Ride"] = 98.43, ["Mega|Fly|Ride"] = 113.14}},
    ["rbxassetid://18223359092"] = {name = "Birthday Butterfly 2024", prices = {["default"] = 4.64, ["Fly"] = 129.94, ["Ride"] = 22.3, ["Fly|Ride"] = 115.71, ["Neon"] = 10.48, ["Neon|Ride"] = 35.75, ["Neon|Fly|Ride"] = 140.44, ["Mega"] = 78.37, ["Mega|Fly"] = 212.63, ["Mega|Ride"] = 93.32, ["Mega|Fly|Ride"] = 154.33}},
    ["rbxassetid://17822765706"] = {name = "Pink Betta Fish", prices = {["default"] = 11.81, ["Fly"] = 145.04, ["Ride"] = 57.75, ["Neon"] = 41.13, ["Neon|Ride"] = 92.08, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 315.84, ["Mega|Fly"] = 461.07, ["Mega|Ride"] = 242.82, ["Mega|Fly|Ride"] = 1076.81}},
    ["rbxassetid://14146174264"] = {name = "Rock Pigeon", prices = {["default"] = 3.94, ["Neon"] = 78.75, ["Mega"] = 354.98}},
    ["rbxassetid://11758575946"] = {name = "Water Moon Bear", prices = {["default"] = 3.24, ["Fly"] = 61.9, ["Ride"] = 17.07, ["Fly|Ride"] = 61.68, ["Neon"] = 18.83, ["Neon|Fly"] = 196.65, ["Neon|Ride"] = 35.43, ["Neon|Fly|Ride"] = 115.27, ["Mega"] = 161.44, ["Mega|Ride"] = 156.19, ["Mega|Fly|Ride"] = 309.75}},
    ["rbxassetid://6498256132"] = {name = "Seahorse", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 16.57, ["Fly|Ride"] = 52.5, ["Neon"] = 10.33, ["Neon|Fly"] = 46.12, ["Neon|Ride"] = 33.12, ["Neon|Fly|Ride"] = 105, ["Mega"] = 220.79, ["Mega|Ride"] = 145.15, ["Mega|Fly|Ride"] = 224.44}},
    ["rbxassetid://13664973582"] = {name = "Many Mackerel", prices = {["default"] = 212.63, ["Fly"] = 393.75, ["Ride"] = 249.37, ["Fly|Ride"] = 389.61, ["Neon"] = 1393.89, ["Neon|Ride"] = 1383.19, ["Neon|Fly|Ride"] = 1528.08, ["Mega|Fly|Ride"] = 3661.88}},
    ["rbxassetid://114806716799554"] = {name = "Ringmaster Gibbon", prices = {["default"] = 3.91, ["Fly|Ride"] = 108.24, ["Neon"] = 15.7, ["Neon|Ride"] = 58.45, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 84, ["Mega|Ride"] = 304.56, ["Mega|Fly|Ride"] = 361.48}},
    ["rbxassetid://14360917588"] = {name = "Magma Moose", prices = {["default"] = 2.63, ["Ride"] = 18.26, ["Fly|Ride"] = 61.66, ["Neon"] = 17.07, ["Neon|Ride"] = 34.99, ["Neon|Fly|Ride"] = 144.99, ["Mega"] = 141.75, ["Mega|Ride"] = 145.03, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://18957942216"] = {name = "Starhopper", prices = {["default"] = 6.56, ["Neon"] = 28.61, ["Neon|Fly|Ride"] = 620.43, ["Mega"] = 155.85, ["Mega|Ride"] = 332.26, ["Mega|Fly|Ride"] = 849.85}},
    ["rbxassetid://3181727071"] = {name = "Puma", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 16.15, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 27.33, ["Neon|Ride"] = 17.05, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 19.41, ["Mega|Fly"] = 84, ["Mega|Ride"] = 29.23, ["Mega|Fly|Ride"] = 101.06}},
    ["rbxassetid://4841039508"] = {name = "Rock", prices = {["default"] = 2.1, ["Fly"] = 36.45, ["Ride"] = 16.53, ["Fly|Ride"] = 91.53, ["Neon"] = 14.44, ["Neon|Ride"] = 31.5, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 138.57, ["Mega|Ride"] = 110.5, ["Mega|Fly|Ride"] = 219.17}},
    ["rbxassetid://94235745630523"] = {name = "Rainbow Trout", prices = {["default"] = 8.67, ["Neon"] = 10.64, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 64.94, ["Mega|Ride"] = 288.96, ["Mega|Fly|Ride"] = 288.96}},
    ["rbxassetid://4440867249"] = {name = "Llama", prices = {["default"] = 105.33, ["Fly"] = 145.04, ["Ride"] = 118.13, ["Fly|Ride"] = 164.66, ["Neon"] = 515.15, ["Neon|Ride"] = 455.31, ["Neon|Fly|Ride"] = 471.19, ["Mega|Ride"] = 3609.16, ["Mega|Fly|Ride"] = 1706.25}},
    ["rbxassetid://11571113805"] = {name = "Bloodhound", prices = {["default"] = 3.89, ["Fly"] = 78.75, ["Ride"] = 29.25, ["Neon"] = 20.98, ["Neon|Ride"] = 61.61, ["Neon|Fly|Ride"] = 145.03, ["Mega"] = 124.69, ["Mega|Ride"] = 150.81, ["Mega|Fly|Ride"] = 385}},
    ["rbxassetid://78423968285099"] = {name = "Wren", prices = {["default"] = 2.1, ["Neon"] = 6.14, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 517.56, ["Mega"] = 45.94, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 237.02}},
    ["rbxassetid://110871792705214"] = {name = "Burger Bear", prices = {["default"] = 62.99, ["Fly"] = 210, ["Ride"] = 128.82, ["Fly|Ride"] = 276.64, ["Neon"] = 219.19, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 343.88, ["Mega"] = 599.55, ["Mega|Ride"] = 557.75, ["Mega|Fly|Ride"] = 708.22}},
    ["rbxassetid://3181727637"] = {name = "Fennec Fox", prices = {["default"] = 2.1, ["Fly"] = 17.3, ["Ride"] = 12.65, ["Fly|Ride"] = 55.31, ["Neon"] = 2.1, ["Neon|Fly"] = 19.5, ["Neon|Ride"] = 15.73, ["Neon|Fly|Ride"] = 38.07, ["Mega"] = 18, ["Mega|Fly"] = 77.24, ["Mega|Ride"] = 31.4, ["Mega|Fly|Ride"] = 102.38}},
    ["rbxassetid://115530716039589"] = {name = "Milk Choccybunny", prices = {["default"] = 2.1, ["Ride"] = 72.53, ["Neon"] = 2.1, ["Neon|Ride"] = 43.32, ["Mega"] = 23.07, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 76.23, ["Mega|Fly|Ride"] = 293.63}},
    ["rbxassetid://83001092186817"] = {name = "White Choccybunny", prices = {["default"] = 2.63, ["Ride"] = 40.69, ["Fly|Ride"] = 131.25, ["Neon"] = 6.8, ["Neon|Fly|Ride"] = 154.47, ["Mega"] = 55.12, ["Mega|Ride"] = 111.45}},
    ["rbxassetid://103795616446776"] = {name = "Waffle Wyrm", prices = {["default"] = 8.67, ["Fly"] = 38.04, ["Ride"] = 29.25, ["Fly|Ride"] = 108.35, ["Neon"] = 15.73, ["Neon|Fly"] = 112.87, ["Neon|Ride"] = 43.32, ["Neon|Fly|Ride"] = 171.93, ["Mega"] = 79.1, ["Mega|Fly"] = 154.88, ["Mega|Ride"] = 95.82, ["Mega|Fly|Ride"] = 212.63}},
    ["rbxassetid://9982358951"] = {name = "Orangutan", prices = {["default"] = 2.1, ["Ride"] = 13.58, ["Fly|Ride"] = 31.06, ["Neon"] = 2.1, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 14.42, ["Mega|Ride"] = 28.53, ["Mega|Fly|Ride"] = 142.42}},
    ["rbxassetid://129021417712364"] = {name = "Kage Crow", prices = {["default"] = 11.82, ["Ride"] = 105, ["Fly|Ride"] = 328.13, ["Neon"] = 63.87, ["Neon|Fly"] = 154.46, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 430.74, ["Mega|Ride"] = 343.51, ["Mega|Fly|Ride"] = 423.15}},
    ["rbxassetid://4849941238"] = {name = "Hedgehog", prices = {["default"] = 2743.12, ["Ride"] = 3062.07, ["Fly|Ride"] = 2625, ["Neon|Ride"] = 6562.5, ["Neon|Fly|Ride"] = 10527.66, ["Mega|Fly|Ride"] = 36074.07}},
    ["rbxassetid://4800190144"] = {name = "Ginger Cat", prices = {["default"] = 2.1, ["Fly"] = 37.9, ["Ride"] = 15.73, ["Fly|Ride"] = 42.03, ["Neon"] = 6.55, ["Neon|Fly"] = 59.06, ["Neon|Ride"] = 20.57, ["Neon|Fly|Ride"] = 64.97, ["Mega"] = 89.25, ["Mega|Fly"] = 108.24, ["Mega|Ride"] = 97.06, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://18119333909"] = {name = "Rodeo Bull", prices = {["default"] = 2.63, ["Neon"] = 13.12, ["Neon|Fly|Ride"] = 230.54, ["Mega"] = 52.5, ["Mega|Fly"] = 656.25, ["Mega|Ride"] = 322.88, ["Mega|Fly|Ride"] = 865.77}},
    ["rbxassetid://11837080223"] = {name = "Highland Cow", prices = {["default"] = 19.02, ["Ride"] = 39.38, ["Fly|Ride"] = 77.44, ["Neon"] = 129.93, ["Neon|Ride"] = 141.89, ["Neon|Fly|Ride"] = 368.87, ["Mega"] = 1082.22, ["Mega|Ride"] = 346.32, ["Mega|Fly|Ride"] = 767.82}},
    ["rbxassetid://14398816006"] = {name = "Rooster", prices = {["default"] = 65.63, ["Ride"] = 157.49, ["Neon"] = 160.13, ["Neon|Ride"] = 461.07, ["Neon|Fly|Ride"] = 865.77, ["Mega"] = 735, ["Mega|Ride"] = 623.36, ["Mega|Fly|Ride"] = 410.18}},
    ["rbxassetid://3409444089"] = {name = "Hyena", prices = {["default"] = 182.44, ["Fly"] = 276.66, ["Ride"] = 208.95, ["Fly|Ride"] = 275.63, ["Neon"] = 1151.47, ["Neon|Ride"] = 958.85, ["Neon|Fly|Ride"] = 827.39, ["Mega"] = 6493.22, ["Mega|Fly|Ride"] = 2858.1}},
    ["rbxassetid://127067345833475"] = {name = "Hummingbird", prices = {["default"] = 8.68, ["Ride"] = 26.25, ["Fly|Ride"] = 88.93, ["Neon"] = 15.74, ["Neon|Ride"] = 99.79, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 115.81, ["Mega|Fly"] = 151.53, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://130497948875084"] = {name = "Marabou Stork", prices = {["default"] = 2.1, ["Fly|Ride"] = 131.25, ["Neon"] = 7.86, ["Neon|Ride"] = 50.88, ["Mega"] = 72.52, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://127017727552531"] = {name = "Angus Calf", prices = {["default"] = 2.1, ["Fly"] = 105, ["Ride"] = 28.11, ["Neon"] = 6.54, ["Neon|Ride"] = 26.54, ["Neon|Fly|Ride"] = 105.67, ["Mega"] = 64.32, ["Mega|Fly"] = 154.47, ["Mega|Ride"] = 106.08, ["Mega|Fly|Ride"] = 187.69}},
    ["rbxassetid://12779130089"] = {name = "Sprout Snail", prices = {["default"] = 15.74, ["Neon"] = 216.45, ["Neon|Ride"] = 1587.6, ["Mega"] = 293.29, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 437.73}},
    ["rbxassetid://117824155556510"] = {name = "Princess Mare", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Neon"] = 2.1, ["Neon|Ride"] = 37.89, ["Mega"] = 11.82, ["Mega|Fly"] = 72.52, ["Mega|Ride"] = 98.12}},
    ["rbxassetid://122766274014139"] = {name = "Gaelic Fae", prices = {["default"] = 101.8, ["Fly|Ride"] = 189, ["Neon"] = 439.2, ["Neon|Ride"] = 409.08, ["Neon|Fly|Ride"] = 720.77, ["Mega"] = 1417.5, ["Mega|Fly|Ride"] = 1550.85}},
    ["rbxassetid://17255807019"] = {name = "Weevil", prices = {["default"] = 2.1, ["Ride"] = 32.29, ["Neon"] = 6.96, ["Neon|Ride"] = 128.62, ["Neon|Fly|Ride"] = 288.96, ["Mega"] = 82.26}},
    ["rbxassetid://3743720235"] = {name = "Capybara", prices = {["default"] = 49.34, ["Ride"] = 105, ["Fly|Ride"] = 183.75, ["Neon"] = 287.7, ["Neon|Ride"] = 414.11, ["Neon|Fly|Ride"] = 415.58, ["Mega"] = 2625, ["Mega|Ride"] = 1587.6, ["Mega|Fly|Ride"] = 1311.19}},
    ["rbxassetid://106815320234576"] = {name = "Ehecatl", prices = {["default"] = 2.1, ["Fly"] = 19.5, ["Ride"] = 16.35, ["Fly|Ride"] = 86.59, ["Neon"] = 2.63, ["Neon|Fly"] = 72.52, ["Neon|Ride"] = 31.4, ["Neon|Fly|Ride"] = 101.72, ["Mega"] = 32.78, ["Mega|Ride"] = 72.19, ["Mega|Fly|Ride"] = 156.78}},
    ["rbxassetid://110449571836616"] = {name = "Irish Setter", prices = {["default"] = 3.94, ["Ride"] = 2886.59, ["Neon"] = 11.82, ["Neon|Ride"] = 34.13, ["Mega"] = 95.26, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 649.34}},
    ["rbxassetid://93751644677101"] = {name = "Winter Doe", prices = {["default"] = 3.94, ["Fly"] = 86.6, ["Ride"] = 32.82, ["Fly|Ride"] = 131.25, ["Neon"] = 15.75, ["Neon|Ride"] = 94.17, ["Neon|Fly|Ride"] = 292.8, ["Mega"] = 112.45, ["Mega|Ride"] = 202.38, ["Mega|Fly|Ride"] = 274.89}},
    ["rbxassetid://90667836208550"] = {name = "Munchkin Cat", prices = {["default"] = 682.5, ["Ride"] = 621.27, ["Fly|Ride"] = 813.75, ["Neon"] = 1378.13, ["Neon|Ride"] = 1377.95, ["Neon|Fly|Ride"] = 1660.32, ["Mega"] = 5772.47, ["Mega|Ride"] = 4610.61, ["Mega|Fly|Ride"] = 3577.75}},
    ["rbxassetid://3743734696"] = {name = "Rhino", prices = {["default"] = 41.99, ["Fly"] = 865.89, ["Ride"] = 46.56, ["Fly|Ride"] = 97.47, ["Neon"] = 207.84, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 241.14, ["Mega"] = 1097.36, ["Mega|Ride"] = 962.07, ["Mega|Fly|Ride"] = 899.08}},
    ["rbxassetid://7734928397"] = {name = "Halloween Blue Scorpion", prices = {["default"] = 2.1, ["Ride"] = 15.74, ["Fly|Ride"] = 39.38, ["Neon"] = 4.72, ["Neon|Ride"] = 16.25, ["Neon|Fly|Ride"] = 86.59, ["Mega"] = 52.5, ["Mega|Ride"] = 70.88, ["Mega|Fly|Ride"] = 157.49}},
    ["rbxassetid://116859365721104"] = {name = "Shadow Dragon Ducky", prices = {["default"] = 11.54, ["Fly"] = 111.57, ["Ride"] = 34.5, ["Fly|Ride"] = 105, ["Neon"] = 35.49, ["Neon|Fly"] = 108.4, ["Neon|Ride"] = 81.38, ["Neon|Fly|Ride"] = 162.74, ["Mega"] = 231, ["Mega|Fly"] = 590.63, ["Mega|Ride"] = 281.87, ["Mega|Fly|Ride"] = 419.58}},
    ["rbxassetid://6060991084"] = {name = "Musk Ox", prices = {["default"] = 6.43, ["Ride"] = 21.66, ["Fly|Ride"] = 68.06, ["Neon"] = 67.11, ["Neon|Ride"] = 92.23, ["Neon|Fly|Ride"] = 153.57, ["Mega"] = 361.48, ["Mega|Ride"] = 461.07, ["Mega|Fly|Ride"] = 379.86}},
    ["rbxassetid://119284351481681"] = {name = "Violet Friend", prices = {["default"] = 3.68, ["Neon"] = 19.5, ["Neon|Ride"] = 288.96, ["Mega"] = 40.65, ["Mega|Ride"] = 137.18, ["Mega|Fly|Ride"] = 145.03}},
    ["rbxassetid://10971808356"] = {name = "Basilisk", prices = {["default"] = 2.63, ["Fly"] = 145.68, ["Ride"] = 15.31, ["Fly|Ride"] = 55.12, ["Neon"] = 10.22, ["Neon|Ride"] = 59.07, ["Mega"] = 202.38, ["Mega|Ride"] = 129.88, ["Mega|Fly|Ride"] = 432.9}},
    ["rbxassetid://3744706727"] = {name = "Platypus", prices = {["default"] = 113.4, ["Ride"] = 113.43, ["Fly|Ride"] = 212.63, ["Neon"] = 542.89, ["Neon|Ride"] = 459.38, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 4149.55, ["Mega|Fly|Ride"] = 2538.86}},
    ["rbxassetid://12480556316"] = {name = "Black Macaque", prices = {["default"] = 44.63, ["Ride"] = 91.08, ["Fly|Ride"] = 68.25, ["Neon"] = 207.48}},
    ["rbxassetid://4849941000"] = {name = "Dalmatian", prices = {["default"] = 2705.83, ["Fly"] = 2205, ["Ride"] = 2428.13, ["Fly|Ride"] = 2099.99, ["Neon"] = 12986.42, ["Neon|Fly|Ride"] = 6915.89, ["Mega|Fly|Ride"] = 19950}},
    ["rbxassetid://139319822015938"] = {name = "Sea Skeleton Panda", prices = {["default"] = 2.1, ["Fly"] = 65625, ["Ride"] = 22.32, ["Fly|Ride"] = 154.39, ["Neon"] = 10.63, ["Neon|Fly"] = 68.2, ["Neon|Ride"] = 48.86, ["Neon|Fly|Ride"] = 188.27, ["Mega"] = 108.31, ["Mega|Ride"] = 145.03, ["Mega|Fly|Ride"] = 287.87}},
    ["rbxassetid://104838807480936"] = {name = "Winter Fawn", prices = {["default"] = 2.61, ["Ride"] = 24.91, ["Neon"] = 11.68, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 111.48, ["Mega"] = 71.74, ["Mega|Ride"] = 95.96, ["Mega|Fly|Ride"] = 272.35}},
    ["rbxassetid://100705885132301"] = {name = "Cabbit", prices = {["default"] = 1443.74, ["Ride"] = 1585.5, ["Fly|Ride"] = 1846.69, ["Neon"] = 4904.54, ["Neon|Fly|Ride"] = 4232.68, ["Mega"] = 17315.22, ["Mega|Ride"] = 16378.03, ["Mega|Fly|Ride"] = 12608.38}},
    ["rbxassetid://12480406935"] = {name = "Binturong", prices = {["default"] = 66.89, ["Neon"] = 388.53, ["Neon|Ride"] = 463.19, ["Neon|Fly|Ride"] = 1076.59, ["Mega|Ride"] = 853.13, ["Mega|Fly|Ride"] = 1731.54}},
    ["rbxassetid://73245262062822"] = {name = "Prism Snake", prices = {["default"] = 3.82, ["Ride"] = 38.99, ["Fly|Ride"] = 52.5, ["Neon"] = 9.19, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 115.81, ["Mega"] = 129.88, ["Mega|Ride"] = 283.56, ["Mega|Fly|Ride"] = 364.23}},
    ["rbxassetid://113717425344888"] = {name = "Magpie", prices = {["default"] = 2.1, ["Neon"] = 3.39, ["Neon|Fly"] = 36.75, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 111.48, ["Mega"] = 18.38, ["Mega|Fly"] = 656.25}},
    ["rbxassetid://10318105900"] = {name = "Purple Butterfly", prices = {["default"] = 84.09, ["Ride"] = 118.13, ["Neon"] = 505.41, ["Neon|Fly|Ride"] = 995.65, ["Mega"] = 8657.61, ["Mega|Fly|Ride"] = 5571.08}},
    ["rbxassetid://95049698731940"] = {name = "Throwback Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15503941919"] = {name = "Arctic Hare", prices = {["default"] = 4.62, ["Ride"] = 62.3, ["Neon"] = 7.85, ["Neon|Ride"] = 39.37, ["Neon|Fly|Ride"] = 80.07, ["Mega"] = 70.86, ["Mega|Ride"] = 119.62, ["Mega|Fly|Ride"] = 281.39}},
    ["rbxassetid://10274421272"] = {name = "Royal Corgi", prices = {["default"] = 135.19, ["Ride"] = 158.13, ["Neon|Ride"] = 459.38, ["Neon|Fly|Ride"] = 446.25, ["Mega"] = 3017.44, ["Mega|Ride"] = 2493.75}},
    ["rbxassetid://13978968837"] = {name = "Bird of Paradise", prices = {["default"] = 5.23, ["Fly"] = 98.44, ["Neon"] = 71.12, ["Neon|Ride"] = 58.49, ["Neon|Fly|Ride"] = 223.62, ["Mega"] = 110.25, ["Mega|Ride"] = 194.81, ["Mega|Fly|Ride"] = 214.41}},
    ["rbxassetid://3261465850"] = {name = "Pink Cat", prices = {["default"] = 315, ["Ride"] = 335.22, ["Fly|Ride"] = 524.99, ["Neon|Ride"] = 1191.75, ["Neon|Fly|Ride"] = 1414.45, ["Mega|Fly|Ride"] = 4074.62}},
    ["rbxassetid://8969010905"] = {name = "Red Fox", prices = {["default"] = 2.63, ["Fly"] = 91.77, ["Ride"] = 24.92, ["Fly|Ride"] = 65.63, ["Neon"] = 18.38, ["Neon|Ride"] = 50.91, ["Neon|Fly|Ride"] = 131.67, ["Mega"] = 200.47, ["Mega|Ride"] = 136.32, ["Mega|Fly|Ride"] = 299.25}},
    ["rbxassetid://3181728128"] = {name = "Red Panda", prices = {["default"] = 2.1, ["Fly"] = 19.5, ["Ride"] = 16, ["Fly|Ride"] = 45.93, ["Neon"] = 3.94, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 19.67, ["Neon|Fly|Ride"] = 64.95, ["Mega"] = 36.75, ["Mega|Ride"] = 59.98, ["Mega|Fly|Ride"] = 121.02}},
    ["rbxassetid://13077769577"] = {name = "Pelican", prices = {["default"] = 985.9, ["Fly"] = 1154.86, ["Ride"] = 1050, ["Fly|Ride"] = 1081.26, ["Neon|Fly|Ride"] = 6148.24, ["Mega|Fly|Ride"] = 18758.87}},
    ["rbxassetid://115281603518501"] = {name = "DJ Snooze", prices = {["default"] = 5.92, ["Ride"] = 60.88, ["Neon"] = 38.06, ["Mega"] = 113.91, ["Mega|Ride"] = 192.71, ["Mega|Fly|Ride"] = 425.92}},
    ["rbxassetid://111847888001946"] = {name = "Choco Penguin", prices = {["default"] = 8.23, ["Ride"] = 32.48, ["Fly|Ride"] = 78.75, ["Neon"] = 31.13, ["Neon|Fly"] = 72.52, ["Neon|Ride"] = 59.93, ["Neon|Fly|Ride"] = 117.86, ["Mega"] = 232.56, ["Mega|Ride"] = 232.32, ["Mega|Fly|Ride"] = 304.37}},
    ["rbxassetid://4621220487"] = {name = "Panda", prices = {["default"] = 45.93, ["Fly"] = 61.69, ["Ride"] = 45.94, ["Fly|Ride"] = 84, ["Neon|Fly"] = 12600, ["Neon|Ride"] = 202.38, ["Neon|Fly|Ride"] = 195.24, ["Mega|Ride"] = 922.13, ["Mega|Fly|Ride"] = 1010.8}},
    ["rbxassetid://12917347184"] = {name = "Flower Power Duckling", prices = {["default"] = 28.16, ["Fly"] = 65.62, ["Ride"] = 29.24, ["Fly|Ride"] = 59.07, ["Neon"] = 65.61, ["Neon|Ride"] = 61.62, ["Neon|Fly|Ride"] = 119.89, ["Mega|Ride"] = 413.42, ["Mega|Fly|Ride"] = 407.8}},
    ["rbxassetid://93775555430694"] = {name = "Pumpkin Friend", prices = {["default"] = 36.85, ["Fly"] = 91.88, ["Ride"] = 105.77, ["Fly|Ride"] = 393.75, ["Neon"] = 91.25, ["Neon|Ride"] = 128.8, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 865.77, ["Mega|Ride"] = 307.78, ["Mega|Fly|Ride"] = 757.56}},
    ["rbxassetid://83317902236850"] = {name = "Kakapo", prices = {["default"] = 2.1, ["Ride"] = 186.87, ["Fly|Ride"] = 29.23, ["Neon"] = 2.1, ["Neon|Ride"] = 91.08, ["Mega"] = 15.74, ["Mega|Ride"] = 81.38, ["Mega|Fly|Ride"] = 145.03}},
    ["rbxassetid://5862774043"] = {name = "Ghost Bunny", prices = {["default"] = 39.38, ["Fly"] = 52.5, ["Ride"] = 53.82, ["Fly|Ride"] = 100.01, ["Neon"] = 196.88, ["Neon|Ride"] = 245.42, ["Neon|Fly|Ride"] = 354.21, ["Mega"] = 3463.06, ["Mega|Ride"] = 2164.42, ["Mega|Fly|Ride"] = 863.63}},
    ["rbxassetid://10639131895"] = {name = "Spider Crab", prices = {["default"] = 2.63, ["Fly"] = 748.12, ["Ride"] = 18.51, ["Fly|Ride"] = 113.02, ["Neon"] = 39.2, ["Neon|Ride"] = 47.63, ["Neon|Fly|Ride"] = 432.9, ["Mega"] = 525}},
    ["rbxassetid://10193736072"] = {name = "Red Crowned Crane", prices = {["default"] = 2.1, ["Fly"] = 53.04, ["Ride"] = 18.38, ["Fly|Ride"] = 39.38, ["Neon"] = 27.41, ["Neon|Fly"] = 144.38, ["Neon|Ride"] = 41.13, ["Mega"] = 538.97}},
    ["rbxassetid://13804047294"] = {name = "Arctic Tern", prices = {["default"] = 3.82, ["Ride"] = 42.87, ["Neon"] = 14.44, ["Neon|Fly|Ride"] = 560.59, ["Mega"] = 187.69, ["Mega|Ride"] = 131.25}},
    ["rbxassetid://14883937353"] = {name = "Ghost Dog", prices = {["default"] = 24.93, ["Fly"] = 179.86, ["Ride"] = 50.96, ["Fly|Ride"] = 541.11, ["Neon"] = 83.65, ["Neon|Ride"] = 166.68, ["Neon|Fly|Ride"] = 332.26, ["Mega"] = 636.35, ["Mega|Ride"] = 657.29, ["Mega|Fly|Ride"] = 528.94}},
    ["rbxassetid://103241919688695"] = {name = "2025 Birthday Butterfly", prices = {["default"] = 21, ["Neon"] = 39.35, ["Neon|Ride"] = 72.52, ["Mega"] = 115.49, ["Mega|Ride"] = 145.03}},
    ["rbxassetid://86594144838863"] = {name = "Tree Frog", prices = {["default"] = 2.1, ["Ride"] = 27.98, ["Neon"] = 2.1, ["Neon|Ride"] = 19.69, ["Mega"] = 13.12, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://99048375832409"] = {name = "Shih Tzu", prices = {["default"] = 2.1, ["Fly"] = 34.13, ["Ride"] = 39.37, ["Neon"] = 2.1, ["Neon|Ride"] = 24.94, ["Neon|Fly|Ride"] = 145.03, ["Mega"] = 11.8, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 124.69}},
    ["rbxassetid://6998403122"] = {name = "Kirin", prices = {["default"] = 2.1, ["Fly"] = 1470.87, ["Ride"] = 16.25, ["Fly|Ride"] = 52.49, ["Neon"] = 5.25, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 21.17, ["Neon|Fly|Ride"] = 82.31, ["Mega"] = 53.81, ["Mega|Ride"] = 80.1, ["Mega|Fly|Ride"] = 111.57}},
    ["rbxassetid://15930472964"] = {name = "Gila Monster", prices = {["default"] = 2.1, ["Ride"] = 28.88, ["Fly|Ride"] = 5186.74, ["Neon"] = 15.75, ["Mega"] = 245.88, ["Mega|Ride"] = 288.96}},
    ["rbxassetid://5721843144"] = {name = "Dilophosaurus", prices = {["default"] = 2.1, ["Fly"] = 25.41, ["Ride"] = 14.95, ["Fly|Ride"] = 40.68, ["Neon"] = 23.82, ["Neon|Fly"] = 245.67, ["Neon|Ride"] = 35.75, ["Neon|Fly|Ride"] = 145.03, ["Mega"] = 416.73, ["Mega|Fly|Ride"] = 272.94}},
    ["rbxassetid://109520235810036"] = {name = "Mini Schnauzer", prices = {["default"] = 59.07, ["Ride"] = 163.45, ["Fly|Ride"] = 535.7, ["Neon"] = 261.66, ["Neon|Ride"] = 305.13, ["Neon|Fly|Ride"] = 492.19, ["Mega"] = 1731.54, ["Mega|Ride"] = 960.3, ["Mega|Fly|Ride"] = 1154.72}},
    ["rbxassetid://3181728229"] = {name = "Snow Cat", prices = {["default"] = 2.1, ["Fly"] = 16.85, ["Ride"] = 17.07, ["Fly|Ride"] = 53.13, ["Neon"] = 2.1, ["Neon|Fly"] = 20.69, ["Neon|Ride"] = 20.6, ["Neon|Fly|Ride"] = 48.57, ["Mega"] = 27.57, ["Mega|Ride"] = 45.54, ["Mega|Fly|Ride"] = 100.33}},
    ["rbxassetid://4506925747"] = {name = "Wolf", prices = {["default"] = 4.62, ["Fly"] = 57.85, ["Ride"] = 24.92, ["Fly|Ride"] = 80.1, ["Neon"] = 32.48, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 37.02, ["Neon|Fly|Ride"] = 112.56, ["Mega"] = 236.25, ["Mega|Ride"] = 261.66, ["Mega|Fly|Ride"] = 386.15}},
    ["rbxassetid://5862774473"] = {name = "Albino Bat", prices = {["default"] = 15.47, ["Fly"] = 23.63, ["Ride"] = 21.74, ["Fly|Ride"] = 68.25, ["Neon"] = 101.74, ["Neon|Fly"] = 153.57, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 93.09, ["Mega"] = 328.13, ["Mega|Ride"] = 300.57, ["Mega|Fly|Ride"] = 394.37}},
    ["rbxassetid://14978701751"] = {name = "Scarecrow", prices = {["default"] = 2.1, ["Fly"] = 140.43, ["Ride"] = 39.38, ["Fly|Ride"] = 65.63, ["Neon"] = 10.48, ["Neon|Fly"] = 77.24, ["Neon|Ride"] = 55.2, ["Neon|Fly|Ride"] = 230.54, ["Mega"] = 177.19, ["Mega|Ride"] = 175.88, ["Mega|Fly|Ride"] = 427.8}},
    ["rbxassetid://10235589000"] = {name = "Corgi", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 16.25, ["Fly|Ride"] = 45.47, ["Neon"] = 3.94, ["Neon|Fly"] = 60.9, ["Neon|Ride"] = 18.36, ["Neon|Fly|Ride"] = 43.32, ["Mega"] = 27.57, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 51.96, ["Mega|Fly|Ride"] = 107.28}},
    ["rbxassetid://103710623311342"] = {name = "Ghost Chick", prices = {["default"] = 3.94, ["Ride"] = 26.84, ["Neon"] = 11.8, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 216.45, ["Mega"] = 127.96, ["Mega|Fly"] = 735, ["Mega|Ride"] = 132.57, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://4440866423"] = {name = "Cow", prices = {["default"] = 1354.5, ["Ride"] = 1181.25, ["Fly|Ride"] = 1245.57, ["Neon"] = 3585.17, ["Neon|Ride"] = 3527.98, ["Neon|Fly|Ride"] = 2688, ["Mega|Fly|Ride"] = 7350}},
    ["rbxassetid://15093139154"] = {name = "Slime", prices = {["default"] = 82.69, ["Ride"] = 115.82, ["Neon"] = 255.7, ["Neon|Ride"] = 315.06, ["Neon|Fly|Ride"] = 459.38, ["Mega"] = 3147.38, ["Mega|Fly|Ride"] = 1468.69}},
    ["rbxassetid://82170828935980"] = {name = "Dracula Fish", prices = {["default"] = 2.1, ["Fly"] = 63.5, ["Ride"] = 131.25, ["Fly|Ride"] = 154.88, ["Neon"] = 7.88, ["Neon|Fly"] = 95.25, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 315, ["Mega"] = 59.06, ["Mega|Fly"] = 196.88, ["Mega|Fly|Ride"] = 432.9}},
    ["rbxassetid://11109302289"] = {name = "Zombie Wolf", prices = {["default"] = 43.35, ["Ride"] = 87.94, ["Fly|Ride"] = 163.45, ["Neon"] = 170.63, ["Neon|Ride"] = 173.25, ["Neon|Fly|Ride"] = 281.39, ["Mega"] = 2030.98, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 1069.69}},
    ["rbxassetid://15369729071"] = {name = "Nutcracker Squirrel", prices = {["default"] = 3.94, ["Ride"] = 43.31, ["Neon"] = 14.44, ["Neon|Ride"] = 61.31, ["Neon|Fly|Ride"] = 145.03, ["Mega"] = 116.82, ["Mega|Ride"] = 231.78, ["Mega|Fly|Ride"] = 172.09}},
    ["rbxassetid://9800792849"] = {name = "Goat", prices = {["default"] = 273.76, ["Fly"] = 922.18, ["Ride"] = 346.36, ["Fly|Ride"] = 384.07, ["Neon|Ride"] = 1294.33, ["Neon|Fly|Ride"] = 1246.88, ["Mega|Fly|Ride"] = 4731.39}},
    ["rbxassetid://12509687499"] = {name = "Banded Palm Civet", prices = {["default"] = 2.5, ["Ride"] = 52.5, ["Fly|Ride"] = 184.43, ["Neon"] = 10.5, ["Neon|Ride"] = 95.25, ["Neon|Fly|Ride"] = 145.03, ["Mega"] = 94.17, ["Mega|Fly"] = 288.96, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 432.9}},
    ["rbxassetid://10381386150"] = {name = "Rhino Beetle", prices = {["default"] = 2.1, ["Ride"] = 31.5, ["Neon"] = 17.05}},
    ["rbxassetid://130734656883878"] = {name = "Merry Mistletroll", prices = {["default"] = 13.13, ["Ride"] = 51.44, ["Neon"] = 44.6, ["Neon|Ride"] = 145.03, ["Neon|Fly|Ride"] = 77.24, ["Mega"] = 574.23, ["Mega|Ride"] = 306.28, ["Mega|Fly|Ride"] = 385}},
    ["rbxassetid://15923337068"] = {name = "Oryx", prices = {["default"] = 2.63, ["Ride"] = 42.11, ["Fly|Ride"] = 101.75, ["Neon"] = 38.07, ["Mega"] = 175.32, ["Mega|Ride"] = 216.45}},
    ["rbxassetid://6245080365"] = {name = "Ox", prices = {["default"] = 2.1, ["Fly"] = 21.66, ["Ride"] = 13.13, ["Fly|Ride"] = 36.82, ["Neon"] = 2.63, ["Neon|Fly"] = 29.58, ["Neon|Ride"] = 19.5, ["Neon|Fly|Ride"] = 47.66, ["Mega"] = 32.82, ["Mega|Ride"] = 35.43, ["Mega|Fly|Ride"] = 111.48}},
    ["rbxassetid://13810870050"] = {name = "African Wild Dog", prices = {["default"] = 4725, ["Ride"] = 5446.88, ["Fly|Ride"] = 5250, ["Neon"] = 32466.02, ["Neon|Ride"] = 20097.55, ["Neon|Fly|Ride"] = 16016.58, ["Mega|Fly|Ride"] = 85133.46}},
    ["rbxassetid://12596400214"] = {name = "Goldfish", prices = {["default"] = 18.04, ["Ride"] = 46.12, ["Neon"] = 87.94, ["Mega"] = 483.67, ["Mega|Ride"] = 323.76, ["Mega|Fly|Ride"] = 296.83}},
    ["rbxassetid://4736656915"] = {name = "Australian Kelpie", prices = {["default"] = 2.1, ["Fly"] = 23.83, ["Ride"] = 20.58, ["Fly|Ride"] = 51.8, ["Neon"] = 11.82, ["Neon|Ride"] = 24.94, ["Neon|Fly|Ride"] = 64.32, ["Mega"] = 145.03, ["Mega|Ride"] = 167.27, ["Mega|Fly|Ride"] = 235.38}},
    ["rbxassetid://3743711305"] = {name = "Crocodile", prices = {["default"] = 590.63, ["Fly"] = 840, ["Ride"] = 649.42, ["Fly|Ride"] = 768.88, ["Neon"] = 1653.62, ["Neon|Ride"] = 1575, ["Neon|Fly|Ride"] = 1680, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 10822.01}},
    ["rbxassetid://74373220330198"] = {name = "Officer Gibbon", prices = {["default"] = 3.94, ["Neon"] = 16.21, ["Neon|Ride"] = 145.69, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 103.72, ["Mega|Ride"] = 171.47, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://18508184138"] = {name = "Peregrine Falcon", prices = {["default"] = 9.19, ["Ride"] = 145.04, ["Neon"] = 288.96, ["Neon|Ride"] = 288.96, ["Neon|Fly|Ride"] = 14430.07, ["Mega"] = 262.5, ["Mega|Ride"] = 360.93, ["Mega|Fly|Ride"] = 643.92}},
    ["rbxassetid://92389214029179"] = {name = "Kaijunior", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 20.35, ["Fly|Ride"] = 62.27, ["Neon"] = 4.6, ["Neon|Ride"] = 30.45, ["Neon|Fly|Ride"] = 111.48, ["Mega"] = 39.37, ["Mega|Ride"] = 87.26, ["Mega|Fly|Ride"] = 147.3}},
    ["rbxassetid://3409443986"] = {name = "Flamingo", prices = {["default"] = 760.73, ["Ride"] = 708.75, ["Fly|Ride"] = 800.63, ["Neon|Ride"] = 3227.43, ["Neon|Fly|Ride"] = 2296.87, ["Mega|Fly|Ride"] = 8751.75}},
    ["rbxassetid://126933432685319"] = {name = "Cattuccino", prices = {["default"] = 6.56, ["Ride"] = 38.98, ["Fly|Ride"] = 577.9, ["Neon"] = 19.04, ["Neon|Ride"] = 85.52, ["Neon|Fly|Ride"] = 144.24, ["Mega"] = 122.07, ["Mega|Ride"] = 123.12, ["Mega|Fly|Ride"] = 277.06}},
    ["rbxassetid://11631390464"] = {name = "Ermine", prices = {["default"] = 5.25, ["Fly"] = 72.58, ["Ride"] = 39.38, ["Neon"] = 17.04, ["Neon|Ride"] = 43.31, ["Neon|Fly|Ride"] = 123.89, ["Mega"] = 150.93, ["Mega|Ride"] = 174.57, ["Mega|Fly|Ride"] = 274.58}},
    ["rbxassetid://4708551221"] = {name = "Emu", prices = {["default"] = 2.1, ["Ride"] = 17.53, ["Fly|Ride"] = 49.88, ["Neon"] = 14.97, ["Neon|Ride"] = 27.49, ["Neon|Fly|Ride"] = 80.62, ["Mega"] = 168.95, ["Mega|Ride"] = 144.1, ["Mega|Fly|Ride"] = 316.01}},
    ["rbxassetid://16088266364"] = {name = "Burning Bunny", prices = {["default"] = 39.38, ["Ride"] = 61.69, ["Fly|Ride"] = 432.9, ["Neon"] = 108.35, ["Neon|Fly"] = 361.48, ["Neon|Ride"] = 115.81, ["Mega|Fly|Ride"] = 692.62}},
    ["rbxassetid://80832101513100"] = {name = "2026 Birthday Butterfly", prices = {["default"] = 2.63, ["Fly|Ride"] = 128.57, ["Neon"] = 3.81, ["Neon|Fly"] = 91.88, ["Neon|Fly|Ride"] = 323.59, ["Mega"] = 26.25, ["Mega|Ride"] = 87.94, ["Mega|Fly|Ride"] = 272.04}},
    ["rbxassetid://14639007389"] = {name = "Caterpillar", prices = {["default"] = 519.61, ["Ride"] = 641.16, ["Fly|Ride"] = 648.33, ["Neon"] = 2966.25, ["Neon|Ride"] = 2731.49, ["Neon|Fly|Ride"] = 2362.5, ["Mega|Fly|Ride"] = 7350}},
    ["rbxassetid://82920146813845"] = {name = "Little Lamb", prices = {["default"] = 2.1, ["Ride"] = 52.5, ["Neon"] = 7.86, ["Neon|Ride"] = 58.45, ["Neon|Fly|Ride"] = 262.49, ["Mega"] = 57.2, ["Mega|Ride"] = 138.53, ["Mega|Fly|Ride"] = 962.1}},
    ["rbxassetid://96424154406922"] = {name = "Crimson Cape", prices = {["default"] = 2.1, ["Ride"] = 20.58, ["Neon"] = 3.82, ["Neon|Ride"] = 141.75, ["Mega"] = 31.5, ["Mega|Ride"] = 88.76}},
    ["rbxassetid://109008428989602"] = {name = "Pangolin", prices = {["default"] = 2.1, ["Ride"] = 28.75, ["Neon"] = 2.63, ["Neon|Ride"] = 45.94, ["Mega"] = 36.74, ["Mega|Fly"] = 106.08, ["Mega|Ride"] = 61.7, ["Mega|Fly|Ride"] = 129.88}},
    ["rbxassetid://16722909218"] = {name = "Floral Eggy", prices = {["default"] = 5.25, ["Ride"] = 68.25, ["Fly|Ride"] = 108.25, ["Neon"] = 13.11, ["Neon|Ride"] = 43.3}},
    ["rbxassetid://76735046136809"] = {name = "Frostbite Cub", prices = {["default"] = 31.46, ["Fly"] = 154.47, ["Ride"] = 39.9, ["Fly|Ride"] = 137.46, ["Neon"] = 91.88, ["Neon|Fly"] = 432.9, ["Neon|Ride"] = 117.08, ["Neon|Fly|Ride"] = 307.79, ["Mega"] = 353.22, ["Mega|Ride"] = 392.44, ["Mega|Fly|Ride"] = 463.58}},
    ["rbxassetid://15684947715"] = {name = "Quokka", prices = {["default"] = 19.69, ["Ride"] = 78.75, ["Fly|Ride"] = 207.47, ["Neon"] = 52.5, ["Neon|Ride"] = 177.19, ["Neon|Fly|Ride"] = 288.96, ["Mega"] = 418.68, ["Mega|Ride"] = 545.35, ["Mega|Fly|Ride"] = 577.9}},
    ["rbxassetid://5721843001"] = {name = "Deinonychus", prices = {["default"] = 2.1, ["Fly"] = 29.25, ["Ride"] = 19.5, ["Fly|Ride"] = 42, ["Neon"] = 19.29, ["Neon|Fly"] = 138.33, ["Neon|Ride"] = 24.91, ["Neon|Fly|Ride"] = 57.75, ["Mega"] = 439.04, ["Mega|Ride"] = 200.63, ["Mega|Fly|Ride"] = 490.88}},
    ["rbxassetid://16999461770"] = {name = "Inmate Capuchin Monkey", prices = {["default"] = 11.82, ["Fly"] = 1968.75, ["Ride"] = 28.88, ["Neon"] = 204.57, ["Mega"] = 307.78, ["Mega|Ride"] = 720.77, ["Mega|Fly|Ride"] = 508.33}},
    ["rbxassetid://119664699815373"] = {name = "Frozen Penguin", prices = {["default"] = 2.1, ["Fly"] = 262.5, ["Ride"] = 20.76, ["Fly|Ride"] = 262.23, ["Neon"] = 9.19, ["Neon|Ride"] = 72.52, ["Mega"] = 49.88, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 211.04}},
    ["rbxassetid://5067924307"] = {name = "Business Monkey", prices = {["default"] = 32.82, ["Fly"] = 145.04, ["Ride"] = 40.68, ["Fly|Ride"] = 61.89, ["Neon"] = 101.74, ["Neon|Ride"] = 131.24, ["Neon|Fly|Ride"] = 288.96, ["Mega"] = 1050, ["Mega|Ride"] = 591.97, ["Mega|Fly|Ride"] = 511.88}},
    ["rbxassetid://126192643157832"] = {name = "Manta Ray", prices = {["default"] = 62.85, ["Neon"] = 134.24, ["Neon|Ride"] = 160.18, ["Neon|Fly|Ride"] = 252, ["Mega"] = 430.74, ["Mega|Ride"] = 660.16, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://4440866911"] = {name = "Silly Duck", prices = {["default"] = 92.23, ["Ride"] = 97.13, ["Fly|Ride"] = 289, ["Neon"] = 309.99, ["Neon|Ride"] = 491.33, ["Neon|Fly|Ride"] = 498.75, ["Mega|Ride"] = 1527, ["Mega|Fly|Ride"] = 1341.78}},
    ["rbxassetid://110544962124445"] = {name = "Cake Friend", prices = {["default"] = 77.26, ["Ride"] = 170.63, ["Neon"] = 246.75, ["Neon|Ride"] = 344.16, ["Neon|Fly|Ride"] = 505.41, ["Mega"] = 656.25, ["Mega|Ride"] = 751.06, ["Mega|Fly|Ride"] = 865.77}},
    ["rbxassetid://16127157068"] = {name = "Rice Cake Rabbit", prices = {["default"] = 22.32, ["Ride"] = 93.76, ["Neon"] = 111.3, ["Neon|Ride"] = 131.25, ["Mega"] = 1050, ["Mega|Ride"] = 577.9, ["Mega|Fly|Ride"] = 690.38}},
    ["rbxassetid://7734900613"] = {name = "Halloween Evil Dachshund", prices = {["default"] = 7.87, ["Fly"] = 43.31, ["Ride"] = 25.71, ["Fly|Ride"] = 101.36, ["Neon"] = 57.62, ["Neon|Fly"] = 420, ["Neon|Ride"] = 98.44, ["Neon|Fly|Ride"] = 216.45, ["Mega"] = 491.33, ["Mega|Ride"] = 300.57, ["Mega|Fly|Ride"] = 748.17}},
    ["rbxassetid://9664282145"] = {name = "Robot", prices = {["default"] = 2.1, ["Fly"] = 14.97, ["Ride"] = 15.63, ["Fly|Ride"] = 39.38, ["Neon"] = 3.29, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 43.3, ["Mega|Ride"] = 80.07, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://3261465791"] = {name = "Pink Egg", prices = {["default"] = 1535.79}},
    ["rbxassetid://126725051633301"] = {name = "Headless Horse", prices = {["default"] = 31.49, ["Ride"] = 76.86, ["Fly|Ride"] = 210, ["Neon"] = 119.44, ["Neon|Ride"] = 107.19, ["Neon|Fly|Ride"] = 307.78, ["Mega"] = 393.75, ["Mega|Ride"] = 423.15, ["Mega|Fly|Ride"] = 565.1}},
    ["rbxassetid://88554799028713"] = {name = "Sneak Weasel", prices = {["default"] = 2.1, ["Fly"] = 21.66, ["Ride"] = 56.44, ["Neon"] = 3.94, ["Neon|Ride"] = 42.37, ["Neon|Fly|Ride"] = 95.26, ["Mega"] = 27.3, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 202.38}},
    ["rbxassetid://14639008203"] = {name = "English Sheepdog", prices = {["default"] = 27.56, ["Ride"] = 70.52, ["Fly|Ride"] = 131.25, ["Neon"] = 138.33, ["Neon|Ride"] = 223.13, ["Neon|Fly|Ride"] = 544.69, ["Mega"] = 711.38, ["Mega|Ride"] = 603.75, ["Mega|Fly|Ride"] = 611.86}},
    ["rbxassetid://133131190079833"] = {name = "Oakee", prices = {["default"] = 2.1, ["Neon"] = 3.93, ["Mega"] = 16.25, ["Mega|Ride"] = 100.44}},
    ["rbxassetid://79856043024325"] = {name = "Chestnut Glyptodon", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Mega"] = 31.39, ["Mega|Ride"] = 136.5, ["Mega|Fly|Ride"] = 387.44}},
    ["rbxassetid://12720028898"] = {name = "Hare", prices = {["default"] = 154.47, ["Fly"] = 225.14, ["Ride"] = 289, ["Fly|Ride"] = 287.91, ["Neon"] = 2609.52, ["Neon|Ride"] = 562.2, ["Neon|Fly|Ride"] = 646.52, ["Mega"] = 2164.42, ["Mega|Ride"] = 6339.58, ["Mega|Fly|Ride"] = 1837.5}},
    ["rbxassetid://16897788024"] = {name = "Capuchin Monkey", prices = {["default"] = 2.1, ["Fly"] = 61.74, ["Ride"] = 17.3, ["Fly|Ride"] = 153.71, ["Neon"] = 7.64, ["Neon|Ride"] = 24.82, ["Neon|Fly|Ride"] = 170.61, ["Mega"] = 53.9, ["Mega|Ride"] = 131.24, ["Mega|Fly|Ride"] = 207.8}},
    ["rbxassetid://121639546210522"] = {name = "Amber Butterfly", prices = {["default"] = 2.1, ["Ride"] = 29.25, ["Fly|Ride"] = 86.62, ["Neon"] = 3.89, ["Neon|Ride"] = 28.16, ["Neon|Fly|Ride"] = 107.14, ["Mega"] = 34.64, ["Mega|Fly"] = 72.52, ["Mega|Ride"] = 101.74, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://79005166120532"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 31.14, ["Neon"] = 3.94, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 30.87, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 31.14, ["Mega|Ride"] = 62.25, ["Mega|Fly|Ride"] = 272.62}},
    ["rbxassetid://138741319376538"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Ride"] = 32.78, ["Neon"] = 3.81, ["Neon|Ride"] = 145.03, ["Mega"] = 36.74, ["Mega|Ride"] = 307.78, ["Mega|Fly|Ride"] = 721.84}},
    ["rbxassetid://133558151150234"] = {name = "Black Widow", prices = {["default"] = 24.19, ["Ride"] = 88.76, ["Fly|Ride"] = 307.77, ["Neon"] = 281.65, ["Neon|Ride"] = 319.49, ["Neon|Fly|Ride"] = 695.63, ["Mega"] = 1383.19, ["Mega|Ride"] = 1024.87, ["Mega|Fly|Ride"] = 865.77}},
    ["rbxassetid://122945704087152"] = {name = "Chilling Spider", prices = {["default"] = 2.63, ["Ride"] = 42, ["Fly|Ride"] = 131.25, ["Neon"] = 23.63, ["Neon|Ride"] = 111.57, ["Neon|Fly|Ride"] = 451.5, ["Mega"] = 110.66, ["Mega|Ride"] = 129.88}},
    ["rbxassetid://1373237029"] = {name = "Big Head Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://2657668946"] = {name = "Cure All Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://1373237971"] = {name = "Grow Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4315743582"] = {name = "Honey Badger", prices = {["default"] = 822.18, ["Ride"] = 425.58, ["Fly|Ride"] = 642.85, ["Neon"] = 3030.17, ["Neon|Ride"] = 1903.13, ["Neon|Fly|Ride"] = 1876.55, ["Mega|Fly|Ride"] = 3543.75}},
    ["rbxassetid://1373208271"] = {name = "Hyperspeed Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4047157976"] = {name = "Fly Potion", prices = {["default"] = 69.51}},
    ["rbxassetid://3342628435"] = {name = "Ride Potion", prices = {["default"] = 41.99}},
    ["rbxassetid://1509389697"] = {name = "Adopt Me Boy Scooter", prices = {["default"] = 20.29}},
    ["rbxassetid://1509384540"] = {name = "Adopt Me Girl Scooter", prices = {["default"] = 19.95}},
    ["rbxassetid://1256627798"] = {name = "Adopt Me Snowboard 1", prices = {["default"] = 49.83}},
    ["rbxassetid://1256627585"] = {name = "Adopt Me Snowboard 2", prices = {["default"] = 91.87}},
    ["rbxassetid://2782643682"] = {name = "Axel", prices = {["default"] = 11.81}},
    ["rbxassetid://3009779146"] = {name = "Banana Car", prices = {["default"] = 5.24}},
    ["rbxassetid://1306904296"] = {name = "Bathtub", prices = {["default"] = 210}},
    ["rbxassetid://1307341557"] = {name = "Bethink Skateboard", prices = {["default"] = 21}},
    ["rbxassetid://908269395"] = {name = "Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://1509319125"] = {name = "Black Scooter", prices = {["default"] = 73.47}},
    ["rbxassetid://1306898658"] = {name = "Black Skateboard", prices = {["default"] = 17.33}},
    ["rbxassetid://1256625297"] = {name = "Black Snowboard", prices = {["default"] = 7.61}},
    ["rbxassetid://1266478264"] = {name = "Blue Neon Snowboard", prices = {["default"] = 918.75}},
    ["rbxassetid://4800244517"] = {name = "Blue Rider", prices = {["default"] = 2.1}},
    ["rbxassetid://1509318734"] = {name = "Blue Scooter", prices = {["default"] = 5.23}},
    ["rbxassetid://1306898360"] = {name = "Blue Skateboard", prices = {["default"] = 9.14}},
    ["rbxassetid://1256625905"] = {name = "Blue Snowboard", prices = {["default"] = 8.39}},
    ["rbxassetid://7165481985"] = {name = "Bubble Car", prices = {["default"] = 13.12}},
    ["rbxassetid://12115176522"] = {name = "Toxic Barrel", prices = {["default"] = 11.82}},
    ["rbxassetid://2657667116"] = {name = "Bunny Carriage", prices = {["default"] = 721.88}},
    ["rbxassetid://6475610034"] = {name = "Butterfly Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264167"] = {name = "Camper Van", prices = {["default"] = 2.1}},
    ["rbxassetid://2758237053"] = {name = "Car", prices = {["default"] = 2.1}},
    ["rbxassetid://14465252948"] = {name = "Super Jetpack", prices = {["default"] = 735.53}},
    ["rbxassetid://4754697599"] = {name = "Choo Choo Train", prices = {["default"] = 15.73}},
    ["rbxassetid://2408035766"] = {name = "Cloud", prices = {["default"] = 1223.85}},
    ["rbxassetid://5057099424"] = {name = "Clown Car", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099515"] = {name = "Clown Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2860616529"] = {name = "Convertible", prices = {["default"] = 57.75}},
    ["rbxassetid://4470750671"] = {name = "Cookie Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8203695278"] = {name = "Snowmobile", prices = {["default"] = 10.82}},
    ["rbxassetid://8243269978"] = {name = "Zamboni", prices = {["default"] = 2.1}},
    ["rbxassetid://1509385561"] = {name = "Cupcake Scooter", prices = {["default"] = 14.43}},
    ["rbxassetid://4822522305"] = {name = "Daisy Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8517689681"] = {name = "Landsailer", prices = {["default"] = 2.1}},
    ["rbxassetid://8566306089"] = {name = "Trireme", prices = {["default"] = 2.1}},
    ["rbxassetid://6504033614"] = {name = "Dino Truck", prices = {["default"] = 3.94}},
    ["rbxassetid://1512774745"] = {name = "Doge Scooter", prices = {["default"] = 24.93}},
    ["rbxassetid://1307341942"] = {name = "Doge Skateboard", prices = {["default"] = 39.11}},
    ["rbxassetid://3486906742"] = {name = "Dogmobile", prices = {["default"] = 315}},
    ["rbxassetid://2880427418"] = {name = "Donut Cycle", prices = {["default"] = 23.61}},
    ["rbxassetid://3486907843"] = {name = "Donut Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2782643731"] = {name = "Douglas", prices = {["default"] = 11.81}},
    ["rbxassetid://1509391407"] = {name = "Duck Scooter", prices = {["default"] = 31.43}},
    ["rbxassetid://9291032374"] = {name = "Egg Delivery Machine", prices = {["default"] = 53.81}},
    ["rbxassetid://1509377123"] = {name = "Emoji Scooter", prices = {["default"] = 18.36}},
    ["rbxassetid://9973767611"] = {name = "Harvest Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://9973768669"] = {name = "Tractor", prices = {["default"] = 2.63}},
    ["rbxassetid://1307341332"] = {name = "Fidget Skateboard", prices = {["default"] = 10.49}},
    ["rbxassetid://1306904101"] = {name = "Fissy Skateboard", prices = {["default"] = 28.58}},
    ["rbxassetid://4823285384"] = {name = "Flower Wagon", prices = {["default"] = 6.46}},
    ["rbxassetid://7475653998"] = {name = "Fossil Paw Helicopter", prices = {["default"] = 2.1}},
    ["rbxassetid://9406027381"] = {name = "Starter Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://6475609765"] = {name = "Futuristic Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291832"] = {name = "Ghost Vehicle", prices = {["default"] = 1115.63}},
    ["rbxassetid://10905638416"] = {name = "Ancient Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760422"] = {name = "Bat Face Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://10919870588"] = {name = "Dapper Friend Carrier", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760559"] = {name = "Dirt Bike Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10967588257"] = {name = "Hot Tub Muscle Car", prices = {["default"] = 77.44}},
    ["rbxassetid://10905207734"] = {name = "Soapy Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9037078630"] = {name = "Horse And Carriage", prices = {["default"] = 461.45}},
    ["rbxassetid://10913434990"] = {name = "Unstable Triangle Car", prices = {["default"] = 7.88}},
    ["rbxassetid://8979306571"] = {name = "Wizard Caravan", prices = {["default"] = 2.63}},
    ["rbxassetid://1512770654"] = {name = "Glass Scooter", prices = {["default"] = 10.5}},
    ["rbxassetid://1306903971"] = {name = "Glass Skateboard", prices = {["default"] = 8.97}},
    ["rbxassetid://1256627375"] = {name = "Glass Snowboard", prices = {["default"] = 32.81}},
    ["rbxassetid://1064481531"] = {name = "GoKart", prices = {["default"] = 238.44}},
    ["rbxassetid://1509326491"] = {name = "Gold Scooter", prices = {["default"] = 11.93}},
    ["rbxassetid://1306902802"] = {name = "Gold Skateboard", prices = {["default"] = 9.22}},
    ["rbxassetid://1265129435"] = {name = "Gold Snowboard", prices = {["default"] = 405.15}},
    ["rbxassetid://12519249137"] = {name = "Bumper Car", prices = {["default"] = 2.63}},
    ["rbxassetid://12519249424"] = {name = "Circus Ball Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265134428"] = {name = "Green Neon Snowboard", prices = {["default"] = 11534.66}},
    ["rbxassetid://7839195952"] = {name = "Halloween Black Ponycycle", prices = {["default"] = 19.69}},
    ["rbxassetid://11119263404"] = {name = "Headless Horseman's Biplane", prices = {["default"] = 8.68}},
    ["rbxassetid://10920073281"] = {name = "Throwing Knife Target", prices = {["default"] = 2.1}},
    ["rbxassetid://10920073157"] = {name = "Shadow Rider", prices = {["default"] = 50.8}},
    ["rbxassetid://11125166616"] = {name = "Unicorn Zombie Ponycycle", prices = {["default"] = 9.16}},
    ["rbxassetid://2848331544"] = {name = "Heart Hoverboard", prices = {["default"] = 3.92}},
    ["rbxassetid://3163531592"] = {name = "Traveling House", prices = {["default"] = 26.25}},
    ["rbxassetid://4382798606"] = {name = "Hoverboard", prices = {["default"] = 9.17}},
    ["rbxassetid://6475613264"] = {name = "Hovercar", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807001"] = {name = "Human Bubble", prices = {["default"] = 2.1}},
    ["rbxassetid://4588192578"] = {name = "Ice Cream Truck", prices = {["default"] = 22.28}},
    ["rbxassetid://4470749585"] = {name = "Ice Queen Sleigh", prices = {["default"] = 2.63}},
    ["rbxassetid://1509333762"] = {name = "Ice Scooter", prices = {["default"] = 13}},
    ["rbxassetid://1265129203"] = {name = "Ice Snowboard", prices = {["default"] = 355.31}},
    ["rbxassetid://6504033516"] = {name = "Imagination Box", prices = {["default"] = 6.51}},
    ["rbxassetid://10619155042"] = {name = "Street Racer", prices = {["default"] = 15.72}},
    ["rbxassetid://2749267159"] = {name = "Limo", prices = {["default"] = 2.1}},
    ["rbxassetid://8665606953"] = {name = "Dragon Train", prices = {["default"] = 86.18}},
    ["rbxassetid://11758583286"] = {name = "Crescent Moon Car", prices = {["default"] = 196.88}},
    ["rbxassetid://6276452323"] = {name = "Lunar Muscle Car", prices = {["default"] = 3.93}},
    ["rbxassetid://7165482478"] = {name = "Magical Girl Car", prices = {["default"] = 17.31}},
    ["rbxassetid://7368045552"] = {name = "Magical Princess Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1306902978"] = {name = "Melon Skateboard", prices = {["default"] = 22.95}},
    ["rbxassetid://3009779540"] = {name = "Monocycle", prices = {["default"] = 153.57}},
    ["rbxassetid://1512742703"] = {name = "Mono-Moped", prices = {["default"] = 39.38}},
    ["rbxassetid://2758236960"] = {name = "Moped", prices = {["default"] = 99.65}},
    ["rbxassetid://2758237011"] = {name = "Motorcycle", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264226"] = {name = "Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://1306911569"] = {name = "Neon Black Skateboard", prices = {["default"] = 904.05}},
    ["rbxassetid://1509338320"] = {name = "Neon Blue Scooter", prices = {["default"] = 37.91}},
    ["rbxassetid://1306907175"] = {name = "Neon Blue Skateboard", prices = {["default"] = 45.05}},
    ["rbxassetid://1509342200"] = {name = "Neon Green Scooter", prices = {["default"] = 31.14}},
    ["rbxassetid://1306907671"] = {name = "Neon Green Skateboard", prices = {["default"] = 44.98}},
    ["rbxassetid://1509338451"] = {name = "Neon Orange Scooter", prices = {["default"] = 22.31}},
    ["rbxassetid://1306907450"] = {name = "Neon Orange Skateboard", prices = {["default"] = 20.6}},
    ["rbxassetid://1509339156"] = {name = "Neon Pink Scooter", prices = {["default"] = 215.73}},
    ["rbxassetid://1306911771"] = {name = "Neon Pink Skateboard", prices = {["default"] = 227.05}},
    ["rbxassetid://1509341495"] = {name = "Neon Red Scooter", prices = {["default"] = 47.25}},
    ["rbxassetid://1306907886"] = {name = "Neon Red Skateboard", prices = {["default"] = 32.81}},
    ["rbxassetid://1256625563"] = {name = "Orange Neon Snowboard", prices = {["default"] = 35.44}},
    ["rbxassetid://1509340494"] = {name = "Neon White Scooter", prices = {["default"] = 28.88}},
    ["rbxassetid://1309919907"] = {name = "Neon White Skateboard", prices = {["default"] = 64.31}},
    ["rbxassetid://2860616613"] = {name = "Offroader", prices = {["default"] = 2.1}},
    ["rbxassetid://1265130049"] = {name = "Pink Neon Snowboard", prices = {["default"] = 5197.5}},
    ["rbxassetid://1509329807"] = {name = "Pink Scooter", prices = {["default"] = 15.74}},
    ["rbxassetid://1306898507"] = {name = "Pink Skateboard", prices = {["default"] = 10.49}},
    ["rbxassetid://4361545125"] = {name = "Pizza Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://7368040075"] = {name = "Plant Powered Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9837424665"] = {name = "Rainbow Trail Magic Carpet", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601262"] = {name = "Prince Carriage", prices = {["default"] = 12.96}},
    ["rbxassetid://2854601314"] = {name = "Princess Carriage", prices = {["default"] = 39.37}},
    ["rbxassetid://4115248893"] = {name = "Pumpkin Carriage", prices = {["default"] = 38.26}},
    ["rbxassetid://7475654312"] = {name = "Racing Monoplane", prices = {["default"] = 2.1}},
    ["rbxassetid://10967874847"] = {name = "Galleon", prices = {["default"] = 9.19}},
    ["rbxassetid://10967808228"] = {name = "Old Sail Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992442"] = {name = "RGB Monster Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992324"] = {name = "RGB UFO", prices = {["default"] = 2.37}},
    ["rbxassetid://5882026006"] = {name = "Ribcage Carriage", prices = {["default"] = 7.33}},
    ["rbxassetid://1265128894"] = {name = "Roblox Snowboard", prices = {["default"] = 705.1}},
    ["rbxassetid://4797807111"] = {name = "Rocket Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://7368052482"] = {name = "Rocket Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://1257419042"] = {name = "Rocket Sled", prices = {["default"] = 1383.74}},
    ["rbxassetid://4564588042"] = {name = "Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601162"] = {name = "Royal Carriage", prices = {["default"] = 108.46}},
    ["rbxassetid://13741294258"] = {name = "Giant Cheetah Mount", prices = {["default"] = 446.25}},
    ["rbxassetid://4470749525"] = {name = "Santa's Sleigh", prices = {["default"] = 7.76}},
    ["rbxassetid://4470749209"] = {name = "Sled", prices = {["default"] = 2.1}},
    ["rbxassetid://9342853829"] = {name = "Snow Plow", prices = {["default"] = 2.63}},
    ["rbxassetid://9343367876"] = {name = "Tundra Exploration Machine", prices = {["default"] = 2.1}},
    ["rbxassetid://7165482648"] = {name = "Speedboat", prices = {["default"] = 2.63}},
    ["rbxassetid://12719600101"] = {name = "Daisymobile", prices = {["default"] = 58.51}},
    ["rbxassetid://12792507038"] = {name = "Flower Truck", prices = {["default"] = 78.75}},
    ["rbxassetid://12996592162"] = {name = "Lavender Teapot Carriage", prices = {["default"] = 46.68}},
    ["rbxassetid://12917527253"] = {name = "Rabbit Helicopter", prices = {["default"] = 33.1}},
    ["rbxassetid://12996592079"] = {name = "Rose Petal Carriage", prices = {["default"] = 91.66}},
    ["rbxassetid://12996592010"] = {name = "Royal Crown Carriage", prices = {["default"] = 14.42}},
    ["rbxassetid://6504033423"] = {name = "Squirrel Car", prices = {["default"] = 3.68}},
    ["rbxassetid://6798176757"] = {name = "Standard Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://6797010981"] = {name = "Standard Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10224002323"] = {name = "Emperor's Chariot", prices = {["default"] = 9.87}},
    ["rbxassetid://10202931873"] = {name = "Orchid Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://10202932215"] = {name = "Hovercraft", prices = {["default"] = 2.1}},
    ["rbxassetid://10224209770"] = {name = "Planetary Core Car", prices = {["default"] = 2.1}},
    ["rbxassetid://10203332627"] = {name = "Medieval Wagon", prices = {["default"] = 2.1}},
    ["rbxassetid://13607580379"] = {name = "Beach Buggy", prices = {["default"] = 3.94}},
    ["rbxassetid://13683679951"] = {name = "Crabby Cruiser", prices = {["default"] = 45.94}},
    ["rbxassetid://3579315827"] = {name = "Surfboard", prices = {["default"] = 2.1}},
    ["rbxassetid://3186425945"] = {name = "SUV", prices = {["default"] = 8.4}},
    ["rbxassetid://1614139188"] = {name = "Multi-Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8727492188"] = {name = "Black Cab", prices = {["default"] = 4.64}},
    ["rbxassetid://8727477150"] = {name = "Yellow Taxi Cab", prices = {["default"] = 5.24}},
    ["rbxassetid://2783002443"] = {name = "Tiffany", prices = {["default"] = 23.6}},
    ["rbxassetid://3206264796"] = {name = "Tiny Convertible", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671636"] = {name = "Unicorn Cycle", prices = {["default"] = 262.1}},
    ["rbxassetid://3142180107"] = {name = "Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231299"] = {name = "Bicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506670"] = {name = "Family Car", prices = {["default"] = 2.1}},
    ["rbxassetid://8925104785"] = {name = "Gyrocopter", prices = {["default"] = 44.63}},
    ["rbxassetid://8859231666"] = {name = "Classic Helicopter", prices = {["default"] = 2.1}},
    ["rbxassetid://8860682054"] = {name = "Classic Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231811"] = {name = "Motorbike", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506795"] = {name = "Off-Road Car", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506884"] = {name = "Open Top Speeder", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231943"] = {name = "Classic Airplane", prices = {["default"] = 2.1}},
    ["rbxassetid://9108507006"] = {name = "Sports Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8859232022"] = {name = "Tandem Bicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265135075"] = {name = "White Neon Snowboard", prices = {["default"] = 2625}},
    ["rbxassetid://1509328859"] = {name = "White Scooter", prices = {["default"] = 47.2}},
    ["rbxassetid://1306898856"] = {name = "White Skateboard", prices = {["default"] = 8.4}},
    ["rbxassetid://1256624956"] = {name = "White Snowboard", prices = {["default"] = 7.86}},
    ["rbxassetid://7165482807"] = {name = "Wing Trunk Car", prices = {["default"] = 31.42}},
    ["rbxassetid://8080952782"] = {name = "Festive Deliveries Present Truck", prices = {["default"] = 13.13}},
    ["rbxassetid://8190703270"] = {name = "Festive Deliveries Sleigh", prices = {["default"] = 11.55}},
    ["rbxassetid://7975097837"] = {name = "Festive Ice Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://8190703329"] = {name = "Toy Rescue Helicopter", prices = {["default"] = 7.88}},
    ["rbxassetid://11697121962"] = {name = "Candy Snowmobile", prices = {["default"] = 21.69}},
    ["rbxassetid://11574949668"] = {name = "Giant Snowball", prices = {["default"] = 30.19}},
    ["rbxassetid://11764928443"] = {name = "Gingerbread Sleigh", prices = {["default"] = 27.57}},
    ["rbxassetid://11706055135"] = {name = "Husky Sled", prices = {["default"] = 22.32}},
    ["rbxassetid://11466900358"] = {name = "Icebreaker Ship", prices = {["default"] = 2.1}},
    ["rbxassetid://11768005537"] = {name = "Ice Plane", prices = {["default"] = 9.06}},
    ["rbxassetid://11706157454"] = {name = "Snowblower Toboggan", prices = {["default"] = 2.1}},
    ["rbxassetid://11582939967"] = {name = "Strawberry Shortcake Skates", prices = {["default"] = 5.82}},
    ["rbxassetid://11582928541"] = {name = "Strawberry Shortcake Unicycle", prices = {["default"] = 6.57}},
    ["rbxassetid://4797807321"] = {name = "Witch's Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1509321524"] = {name = "Wood Scooter", prices = {["default"] = 10.47}},
    ["rbxassetid://1306899055"] = {name = "Wood Skateboard", prices = {["default"] = 9.18}},
    ["rbxassetid://4361544852"] = {name = "Airplane Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4797806115"] = {name = "Angelic Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671618"] = {name = "Anna Rattle", prices = {["default"] = 30.19}},
    ["rbxassetid://4712355837"] = {name = "Astro Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4115251996"] = {name = "Axe Rattle", prices = {["default"] = 3.94}},
    ["rbxassetid://2657667102"] = {name = "Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779116"] = {name = "Balloons", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779170"] = {name = "Banana Plush", prices = {["default"] = 3.45}},
    ["rbxassetid://3009779233"] = {name = "Banana Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248143"] = {name = "Banjo", prices = {["default"] = 4.33}},
    ["rbxassetid://4470749845"] = {name = "Bauble Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468615"] = {name = "Briefcase Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907018"] = {name = "Bubblegum Machine Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046064"] = {name = "Bunny Plush", prices = {["default"] = 3.87}},
    ["rbxassetid://4470749083"] = {name = "Candle", prices = {["default"] = 2.1}},
    ["rbxassetid://6710107927"] = {name = "Candy Cannon", prices = {["default"] = 6561.19}},
    ["rbxassetid://3082046250"] = {name = "Carrot Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://2408035756"] = {name = "Cat Plush", prices = {["default"] = 23.84}},
    ["rbxassetid://3009779289"] = {name = "Caticorn Rattle", prices = {["default"] = 6.95}},
    ["rbxassetid://3082047003"] = {name = "Chick Plush", prices = {["default"] = 10.17}},
    ["rbxassetid://3082046215"] = {name = "Chocolate Bunny Balloon", prices = {["default"] = 112.59}},
    ["rbxassetid://1257271764"] = {name = "Christmas Cat Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://1257273388"] = {name = "Christmas Doge Rattle", prices = {["default"] = 24.93}},
    ["rbxassetid://4470749153"] = {name = "Cookie Dough Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://10979219546"] = {name = "Cotton Candy Stand", prices = {["default"] = 24.93}},
    ["rbxassetid://4115248463"] = {name = "Creepy Balloon", prices = {["default"] = 145.17}},
    ["rbxassetid://2408035767"] = {name = "Croc Plush", prices = {["default"] = 5.03}},
    ["rbxassetid://4115248599"] = {name = "Crossbow Grappling Hook", prices = {["default"] = 3.94}},
    ["rbxassetid://5061468734"] = {name = "Cymbal Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://4822522594"] = {name = "Dandelion Propeller", prices = {["default"] = 4.9}},
    ["rbxassetid://4797806584"] = {name = "Didgeridoo", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779323"] = {name = "Donut Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3454109877"] = {name = "Donut Throw Toy", prices = {["default"] = 60.63}},
    ["rbxassetid://3486907555"] = {name = "Dragon Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779349"] = {name = "Duck Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046102"] = {name = "Easter Bunny Plush", prices = {["default"] = 20.97}},
    ["rbxassetid://1555803323"] = {name = "Egg Rattle", prices = {["default"] = 3.94}},
    ["rbxassetid://2408051109"] = {name = "Elephant Plush", prices = {["default"] = 7.88}},
    ["rbxassetid://4470750254"] = {name = "Elf Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://2657668953"] = {name = "Elf Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://5882028408"] = {name = "Eyeball Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035763"] = {name = "Fancy Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052395"] = {name = "Fancy Umbrella", prices = {["default"] = 3.28}},
    ["rbxassetid://3009779377"] = {name = "Flower Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291815"] = {name = "Flying Broomstick", prices = {["default"] = 3941.33}},
    ["rbxassetid://3454109803"] = {name = "Football Throw Toy", prices = {["default"] = 43.31}},
    ["rbxassetid://7368042855"] = {name = "Galaxy Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749638"] = {name = "Gift Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://1310513344"] = {name = "Glider", prices = {["default"] = 105.37}},
    ["rbxassetid://6936627177"] = {name = "Golden Maned Unicorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3142180004"] = {name = "Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907282"] = {name = "Griffin Propeller", prices = {["default"] = 2.63}},
    ["rbxassetid://1419098937"] = {name = "Heart Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://1419099271"] = {name = "Heart Plushie", prices = {["default"] = 31.49}},
    ["rbxassetid://2848331436"] = {name = "Heart Rattle", prices = {["default"] = 147.27}},
    ["rbxassetid://2657670910"] = {name = "Horse Plush", prices = {["default"] = 17.33}},
    ["rbxassetid://3818347838"] = {name = "Hotdog Stand", prices = {["default"] = 10.5}},
    ["rbxassetid://4470749277"] = {name = "Ice Club Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779419"] = {name = "Ice Cream Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4361546643"] = {name = "Ice Cream Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749342"] = {name = "Ice Pick Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052390"] = {name = "Inflatable Sword", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051119"] = {name = "Jackhammer", prices = {["default"] = 10.85}},
    ["rbxassetid://3486908136"] = {name = "Kangaroo Pogo", prices = {["default"] = 19.5}},
    ["rbxassetid://4822522509"] = {name = "Lavender Bundle", prices = {["default"] = 3.94}},
    ["rbxassetid://3523677453"] = {name = "Lemonade Stand", prices = {["default"] = 3.68}},
    ["rbxassetid://6475613071"] = {name = "Lime Slice Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051107"] = {name = "Llama Plush", prices = {["default"] = 145.16}},
    ["rbxassetid://4661940658"] = {name = "Magic House Door", prices = {["default"] = 19.66}},
    ["rbxassetid://3009779472"] = {name = "Marsh Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779496"] = {name = "Marsh Plush", prices = {["default"] = 2.24}},
    ["rbxassetid://5057099190"] = {name = "Monkey Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099046"] = {name = "Monkey Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670913"] = {name = "Noob Balloon", prices = {["default"] = 3.7}},
    ["rbxassetid://3009779607"] = {name = "Octopus Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749788"] = {name = "Ornament Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670921"] = {name = "Phoenix Plush", prices = {["default"] = 10.5}},
    ["rbxassetid://7368034465"] = {name = "Pink Cat Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544972"] = {name = "Plunger Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051114"] = {name = "Puppy Plush", prices = {["default"] = 5.23}},
    ["rbxassetid://3082046011"] = {name = "Rabbit Rattle", prices = {["default"] = 3.29}},
    ["rbxassetid://2408055079"] = {name = "Rainbow Wand", prices = {["default"] = 4.94}},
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
    ["rbxassetid://2408052387"] = {name = "Squid Plush", prices = {["default"] = 6.57}},
    ["rbxassetid://5061468930"] = {name = "Staff Ingredient", prices = {["default"] = 11.81}},
    ["rbxassetid://6768659222"] = {name = "Standard Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055085"] = {name = "Starpower Wand", prices = {["default"] = 65.62}},
    ["rbxassetid://3009779638"] = {name = "Telescope Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4710374217"] = {name = "Tennis Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4464390422"] = {name = "Turkey Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://3570154347"] = {name = "Unicorn Plush", prices = {["default"] = 196.88}},
    ["rbxassetid://2408055086"] = {name = "Wooden Pogo", prices = {["default"] = 5.25}},
    ["rbxassetid://4155284126"] = {name = "Zombie Buffalo Plush", prices = {["default"] = 19.09}},
    ["rbxassetid://4880426741"] = {name = "Adventurer's Hood", prices = {["default"] = 3.52}},
    ["rbxassetid://4880426585"] = {name = "Adventurer's Sword", prices = {["default"] = 5.23}},
    ["rbxassetid://5726048254"] = {name = "Amber Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973461"] = {name = "Angel Wings", prices = {["default"] = 1157.61}},
    ["rbxassetid://6380734633"] = {name = "Antenna", prices = {["default"] = 2.1}},
    ["rbxassetid://4849972567"] = {name = "Aviators", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973554"] = {name = "Bat Wings", prices = {["default"] = 27.54}},
    ["rbxassetid://6380843886"] = {name = "Bee Hive", prices = {["default"] = 2.63}},
    ["rbxassetid://4849973352"] = {name = "Beret", prices = {["default"] = 2.1}},
    ["rbxassetid://5881347869"] = {name = "Bewitched Hat", prices = {["default"] = 3.94}},
    ["rbxassetid://5415514537"] = {name = "Black 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415514707"] = {name = "Black Boots", prices = {["default"] = 26.24}},
    ["rbxassetid://5415514845"] = {name = "Black Cozy Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515017"] = {name = "Black Designer Backpack", prices = {["default"] = 12.69}},
    ["rbxassetid://4849975075"] = {name = "Black Fedora", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515284"] = {name = "Black Hightops", prices = {["default"] = 8.97}},
    ["rbxassetid://5415515507"] = {name = "Black Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426690"] = {name = "Black Scarf", prices = {["default"] = 13.13}},
    ["rbxassetid://5415515653"] = {name = "Black Sneakers", prices = {["default"] = 8.68}},
    ["rbxassetid://5444594385"] = {name = "Blue Butterfly Wings", prices = {["default"] = 23.63}},
    ["rbxassetid://4849980085"] = {name = "Blue Cat Ear Headphones", prices = {["default"] = 31.5}},
    ["rbxassetid://5415515800"] = {name = "Blue Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048365"] = {name = "Bone Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426624"] = {name = "Briefcase", prices = {["default"] = 2.1}},
    ["rbxassetid://6706595341"] = {name = "Bunny Ear Tiara", prices = {["default"] = 2.63}},
    ["rbxassetid://4849975457"] = {name = "Buttoned Ushanka", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978837"] = {name = "Buzz Off! Skateboard", prices = {["default"] = 5.01}},
    ["rbxassetid://5415516304"] = {name = "Cassette", prices = {["default"] = 6.95}},
    ["rbxassetid://4849975557"] = {name = "Chef Hat", prices = {["default"] = 23.62}},
    ["rbxassetid://6380734302"] = {name = "Cherry Earrings", prices = {["default"] = 7.86}},
    ["rbxassetid://6706591422"] = {name = "Chick Backpack", prices = {["default"] = 2.63}},
    ["rbxassetid://6706592723"] = {name = "Chick Hat", prices = {["default"] = 3.94}},
    ["rbxassetid://4849975633"] = {name = "Chicken Hat", prices = {["default"] = 60}},
    ["rbxassetid://4849972658"] = {name = "Clout Goggles", prices = {["default"] = 6.54}},
    ["rbxassetid://4849975702"] = {name = "Conductor Hat", prices = {["default"] = 5.25}},
    ["rbxassetid://4936545219"] = {name = "Cutlass", prices = {["default"] = 6.95}},
    ["rbxassetid://4849972740"] = {name = "Cyborg Shades", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037745"] = {name = "Daisy Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7601648534"] = {name = "Eco Blue Reusable Bottle Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542826699"] = {name = "Eco Blue Solar Panel Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810947"] = {name = "Eco Brown Branch Headphones", prices = {["default"] = 9.24}},
    ["rbxassetid://7542815049"] = {name = "Eco Brown Hiking Backpack", prices = {["default"] = 69.5}},
    ["rbxassetid://7542816175"] = {name = "Eco Green Leaf Afro", prices = {["default"] = 2.1}},
    ["rbxassetid://7542816369"] = {name = "Eco Green Leaf Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810810"] = {name = "Eco Orange Leaf Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542820583"] = {name = "Eco Orange Maple Cape", prices = {["default"] = 5.87}},
    ["rbxassetid://7542810709"] = {name = "Eco Orange Maple Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542817978"] = {name = "Eco Orange Maple Leaf Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://7542823324"] = {name = "Eco Orange Pumpkin Eyepatch", prices = {["default"] = 4.09}},
    ["rbxassetid://7542824283"] = {name = "Eco Orange Pumpkin Pie Wings", prices = {["default"] = 61.69}},
    ["rbxassetid://7542813412"] = {name = "Eco Red Cranberry Branch Wings", prices = {["default"] = 19.26}},
    ["rbxassetid://7542821672"] = {name = "Eco Red Mushroom Hood", prices = {["default"] = 4.64}},
    ["rbxassetid://6706593596"] = {name = "Egg Barrette", prices = {["default"] = 2.1}},
    ["rbxassetid://6706594347"] = {name = "Egg Glasses", prices = {["default"] = 56.44}},
    ["rbxassetid://4850383048"] = {name = "Elf Hat", prices = {["default"] = 19.66}},
    ["rbxassetid://4849976006"] = {name = "Explorer Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://6060998776"] = {name = "Festive Tree Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278462"] = {name = "Firey Aura", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979365"] = {name = "First Aid Bag", prices = {["default"] = 2.1}},
    ["rbxassetid://6437127230"] = {name = "Flower Collar", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734218"] = {name = "Flower Crown", prices = {["default"] = 2.61}},
    ["rbxassetid://5415517076"] = {name = "Flowery Hair Bow", prices = {["default"] = 5.2}},
    ["rbxassetid://5726048455"] = {name = "Forgotten Flower", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734014"] = {name = "Froggy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://6060998635"] = {name = "Fur Boots", prices = {["default"] = 2.37}},
    ["rbxassetid://5415517473"] = {name = "Gold Chain", prices = {["default"] = 104.56}},
    ["rbxassetid://5415517604"] = {name = "Gold Circle Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://5415517745"] = {name = "Gold Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979471"] = {name = "Golden Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730894"] = {name = "Goth Shoes", prices = {["default"] = 100.8}},
    ["rbxassetid://4849976420"] = {name = "Green Lotus", prices = {["default"] = 8.58}},
    ["rbxassetid://7368039312"] = {name = "Growing Flower Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4489907389"] = {name = "Halo", prices = {["default"] = 1680}},
    ["rbxassetid://5444594659"] = {name = "Handheld", prices = {["default"] = 4.64}},
    ["rbxassetid://4849976512"] = {name = "Head Chef", prices = {["default"] = 115.5}},
    ["rbxassetid://5067924536"] = {name = "Head Tie", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037642"] = {name = "Headband", prices = {["default"] = 2.63}},
    ["rbxassetid://4849979572"] = {name = "Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521592"] = {name = "Hoop Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991420"] = {name = "Ice Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991330"] = {name = "Ice Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991245"] = {name = "Ice Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973617"] = {name = "Jade Moth Wings", prices = {["default"] = 27.56}},
    ["rbxassetid://4849979214"] = {name = "Jeff's Nametag", prices = {["default"] = 72.19}},
    ["rbxassetid://5415517859"] = {name = "Jetpack", prices = {["default"] = 13.8}},
    ["rbxassetid://5067924626"] = {name = "Kitsune Mask", prices = {["default"] = 3.33}},
    ["rbxassetid://4849973992"] = {name = "Lavender Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730364"] = {name = "Leaf Wings", prices = {["default"] = 154.6}},
    ["rbxassetid://6380730271"] = {name = "Leprechaun Hat", prices = {["default"] = 4.34}},
    ["rbxassetid://4853278902"] = {name = "Luggage", prices = {["default"] = 2.1}},
    ["rbxassetid://5067924890"] = {name = "Monkey King Crown", prices = {["default"] = 61.77}},
    ["rbxassetid://4849977086"] = {name = "Monocle", prices = {["default"] = 6.57}},
    ["rbxassetid://4849979887"] = {name = "Moon Tome", prices = {["default"] = 3.84}},
    ["rbxassetid://4849976759"] = {name = "Morion", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048545"] = {name = "Nautilus Shell Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976912"] = {name = "Ninja Headband", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037449"] = {name = "Orange Backpack", prices = {["default"] = 3.42}},
    ["rbxassetid://6380727237"] = {name = "Orange Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977244"] = {name = "Party Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://5415523249"] = {name = "Pearl Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727177"] = {name = "Picnic Basket", prices = {["default"] = 3.14}},
    ["rbxassetid://5415518324"] = {name = "Pink 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518474"] = {name = "Pink Boots", prices = {["default"] = 22.99}},
    ["rbxassetid://5444594884"] = {name = "Pink Butterfly Wings", prices = {["default"] = 8.68}},
    ["rbxassetid://4849979637"] = {name = "Pink Cat Ear Headphones", prices = {["default"] = 61.95}},
    ["rbxassetid://5415518613"] = {name = "Pink Designer Backpack", prices = {["default"] = 52.49}},
    ["rbxassetid://5457768184"] = {name = "Pink Hightops", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518811"] = {name = "Pink Instant Camera", prices = {["default"] = 11.8}},
    ["rbxassetid://4849977427"] = {name = "Pink Lotus", prices = {["default"] = 2.1}},
    ["rbxassetid://5415520296"] = {name = "Pink Sneakers", prices = {["default"] = 13.12}},
    ["rbxassetid://4849977514"] = {name = "Pirate Hat", prices = {["default"] = 29.27}},
    ["rbxassetid://4849977607"] = {name = "Propeller Hat", prices = {["default"] = 122.06}},
    ["rbxassetid://4849972928"] = {name = "Purple Heart Glasses", prices = {["default"] = 5.04}},
    ["rbxassetid://6380727007"] = {name = "Purple Masquerade Mask", prices = {["default"] = 2.63}},
    ["rbxassetid://4849977695"] = {name = "Purple Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037362"] = {name = "Rain Boots", prices = {["default"] = 67.76}},
    ["rbxassetid://5415520831"] = {name = "Rain Hat", prices = {["default"] = 3.94}},
    ["rbxassetid://7498079214"] = {name = "RB Battles Trophy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977830"] = {name = "Red Beanie", prices = {["default"] = 2.1}},
    ["rbxassetid://5415520972"] = {name = "Red Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521183"] = {name = "Red Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973276"] = {name = "Reindeer Antlers", prices = {["default"] = 2.63}},
    ["rbxassetid://4933495361"] = {name = "Respectful Mustache", prices = {["default"] = 78.58}},
    ["rbxassetid://8151013513"] = {name = "RGB Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978102"] = {name = "Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495425"] = {name = "Ruff", prices = {["default"] = 32.82}},
    ["rbxassetid://4849978200"] = {name = "Sailor Cap", prices = {["default"] = 129.98}},
    ["rbxassetid://4850382817"] = {name = "Santa Hat", prices = {["default"] = 107.24}},
    ["rbxassetid://5881348094"] = {name = "Scythe", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278537"] = {name = "Shadow Aura", prices = {["default"] = 26.25}},
    ["rbxassetid://4849980009"] = {name = "Shadow Shuriken", prices = {["default"] = 3.92}},
    ["rbxassetid://4849973681"] = {name = "Shadow Wings", prices = {["default"] = 110.25}},
    ["rbxassetid://4849972466"] = {name = "Shark Fin", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973100"] = {name = "Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521379"] = {name = "Silver Chain", prices = {["default"] = 2.1}},
    ["rbxassetid://4849974099"] = {name = "Skeleton Shell", prices = {["default"] = 2.63}},
    ["rbxassetid://4849974434"] = {name = "Spike Collar", prices = {["default"] = 39.37}},
    ["rbxassetid://6380723429"] = {name = "Strawberry Hat", prices = {["default"] = 74.73}},
    ["rbxassetid://4849975162"] = {name = "Sun Tome", prices = {["default"] = 5.18}},
    ["rbxassetid://4849976090"] = {name = "Sushi Skateboard", prices = {["default"] = 62.99}},
    ["rbxassetid://4849976985"] = {name = "Turtle Shell", prices = {["default"] = 5.24}},
    ["rbxassetid://4849978035"] = {name = "Watermelon Backpack", prices = {["default"] = 5.25}},
    ["rbxassetid://5415522308"] = {name = "White Designer Backpack", prices = {["default"] = 13.13}},
    ["rbxassetid://5415522533"] = {name = "White Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979019"] = {name = "Windup Key", prices = {["default"] = 29.27}},
    ["rbxassetid://4849977314"] = {name = "Witch Hat", prices = {["default"] = 3.66}},
    ["rbxassetid://4849978608"] = {name = "Wizard Hat", prices = {["default"] = 2.63}},
    ["rbxassetid://5415522859"] = {name = "Yellow Designer Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://5415522973"] = {name = "Yellow Instant Camera", prices = {["default"] = 15.73}},
    ["rbxassetid://5415523115"] = {name = "Yellow Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277758"] = {name = "Airplane Stroller", prices = {["default"] = 151.39}},
    ["rbxassetid://2657667120"] = {name = "Baby Basket Stroller", prices = {["default"] = 41.99}},
    ["rbxassetid://2761277454"] = {name = "Balloon Stroller", prices = {["default"] = 19.67}},
    ["rbxassetid://3009779202"] = {name = "Banana Stroller", prices = {["default"] = 6.51}},
    ["rbxassetid://3082046286"] = {name = "Bunny Stroller", prices = {["default"] = 45.51}},
    ["rbxassetid://3009779260"] = {name = "Cannon Stroller", prices = {["default"] = 7.83}},
    ["rbxassetid://3269748269"] = {name = "Car Stroller", prices = {["default"] = 2.63}},
    ["rbxassetid://6475616233"] = {name = "Catapult Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248341"] = {name = "Cauldron Stroller", prices = {["default"] = 10.49}},
    ["rbxassetid://2408051111"] = {name = "Cradle Stroller", prices = {["default"] = 196.88}},
    ["rbxassetid://4361544460"] = {name = "Crate Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3486905775"] = {name = "Dog House Stroller", prices = {["default"] = 3.83}},
    ["rbxassetid://1408016951"] = {name = "Double Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1406692267"] = {name = "Droplet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277656"] = {name = "Duck Stroller", prices = {["default"] = 45.93}},
    ["rbxassetid://3082046174"] = {name = "Easter Egg Stroller", prices = {["default"] = 45.94}},
    ["rbxassetid://2761277703"] = {name = "Egg Stroller", prices = {["default"] = 1765.32}},
    ["rbxassetid://4822522123"] = {name = "Flower Stroller", prices = {["default"] = 16.26}},
    ["rbxassetid://3009779395"] = {name = "French Fries Stroller", prices = {["default"] = 7.88}},
    ["rbxassetid://3082046130"] = {name = "Half Egg Stroller", prices = {["default"] = 94.23}},
    ["rbxassetid://3486906113"] = {name = "Hatched Egg Stroller", prices = {["default"] = 2.63}},
    ["rbxassetid://2848462165"] = {name = "Heart Stroller", prices = {["default"] = 787.42}},
    ["rbxassetid://6475613319"] = {name = "High Heel Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6967530077"] = {name = "Hover Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670917"] = {name = "Ice Cream Stroller", prices = {["default"] = 28.34}},
    ["rbxassetid://3486906383"] = {name = "Kangaroo Stroller", prices = {["default"] = 16.26}},
    ["rbxassetid://7368046225"] = {name = "Lunar Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936630605"] = {name = "Magic Carpet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936629525"] = {name = "Magic Moon Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6309085791"] = {name = "Palanquin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936631399"] = {name = "Pelican Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670918"] = {name = "Pizza Stroller", prices = {["default"] = 23.15}},
    ["rbxassetid://3009779443"] = {name = "Popsicle Stroller", prices = {["default"] = 25.38}},
    ["rbxassetid://6936628317"] = {name = "Princess Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://5882036757"] = {name = "Pumpkin Stroller", prices = {["default"] = 4.34}},
    ["rbxassetid://2408052388"] = {name = "Quad Stroller", prices = {["default"] = 224.44}},
    ["rbxassetid://6710108407"] = {name = "Rainbow Stroller", prices = {["default"] = 118.12}},
    ["rbxassetid://4470748252"] = {name = "Reindeer Stroller", prices = {["default"] = 11.55}},
    ["rbxassetid://8526099597"] = {name = "RGB Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2981204560"] = {name = "Rocket Ship Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://13986982302"] = {name = "Shopping Cart Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936628967"] = {name = "Teacup Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2982964426"] = {name = "Throne Stroller", prices = {["default"] = 2.63}},
    ["rbxassetid://2657671637"] = {name = "Trike Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544584"] = {name = "Triple Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277803"] = {name = "Unicorn Stroller", prices = {["default"] = 77.44}},
    ["rbxassetid://2466291803"] = {name = "Vampire Stroller", prices = {["default"] = 328.13}},
    ["rbxassetid://3066606234"] = {name = "Wheelbarrow Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://113061955717247"] = {name = "Admin Abuse Box", prices = {["default"] = 2.1}},
    ["rbxassetid://5888839551"] = {name = "Bat Box", prices = {["default"] = 68.16}},
    ["rbxassetid://4510471983"] = {name = "Golden Gift", prices = {["default"] = 1022.61}},
    ["rbxassetid://5057100696"] = {name = "Monkey Box", prices = {["default"] = 157.49}},
    ["rbxassetid://6240246974"] = {name = "Ox Box", prices = {["default"] = 8.65}},
    ["rbxassetid://5067925110"] = {name = "Premium Monkey Box", prices = {["default"] = 1532.78}},
    ["rbxassetid://4621220017"] = {name = "Rat Box", prices = {["default"] = 361.81}},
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