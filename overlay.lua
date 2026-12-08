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
    ["rbxassetid://137637490639925"] = {name = "Royal Mistletroll", prices = {["default"] = 656.25, ["Fly"] = 525, ["Ride"] = 671.2, ["Fly|Ride"] = 616.88, ["Neon"] = 3281.25, ["Neon|Ride"] = 2823.09, ["Neon|Fly|Ride"] = 2362.5, ["Mega|Fly|Ride"] = 9598.77}},
    ["rbxassetid://140355753768438"] = {name = "Moonbeam Peacock", prices = {["default"] = 301.88, ["Ride"] = 407.79, ["Fly|Ride"] = 459.36, ["Neon|Ride"] = 2231.25, ["Neon|Fly|Ride"] = 3154.39}},
    ["rbxassetid://18117855573"] = {name = "Balloon Unicorn", prices = {["default"] = 6505.23, ["Ride"] = 5865.57, ["Fly|Ride"] = 5866.88, ["Neon|Ride"] = 23146.64, ["Neon|Fly|Ride"] = 20343.75, ["Mega|Fly|Ride"] = 63518.81}},
    ["rbxassetid://75782719698946"] = {name = "Red Dutch Guinea Pig", prices = {["default"] = 129.94, ["Ride"] = 173.25, ["Fly|Ride"] = 217.27, ["Neon"] = 774.77, ["Neon|Ride"] = 951.63, ["Neon|Fly|Ride"] = 1129.46, ["Mega|Fly|Ride"] = 4683.47}},
    ["rbxassetid://5067924142"] = {name = "Albino Monkey", prices = {["default"] = 523.59, ["Fly"] = 607.68, ["Ride"] = 526.32, ["Fly|Ride"] = 525, ["Neon|Ride"] = 1704.32, ["Neon|Fly|Ride"] = 1338.75, ["Mega|Fly|Ride"] = 4593.75}},
    ["rbxassetid://108312620331321"] = {name = "Villain Gibbon", prices = {["default"] = 6.38, ["Ride"] = 36.01, ["Fly|Ride"] = 91.04, ["Neon"] = 28.44, ["Neon|Ride"] = 99.56, ["Neon|Fly|Ride"] = 147.17, ["Mega"] = 211.75, ["Mega|Ride"] = 464.77, ["Mega|Fly|Ride"] = 380.63}},
    ["rbxassetid://17255958862"] = {name = "Alicorn", prices = {["default"] = 2.63, ["Fly"] = 31.5, ["Ride"] = 21.3, ["Fly|Ride"] = 74.8, ["Neon"] = 15.9, ["Neon|Fly"] = 72.19, ["Neon|Ride"] = 46.49, ["Neon|Fly|Ride"] = 101.51, ["Mega"] = 111.71, ["Mega|Fly"] = 303.19, ["Mega|Ride"] = 141.6, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://90170598608675"] = {name = "Moonbeam Butterfly", prices = {["default"] = 115.49, ["Ride"] = 152.45, ["Fly|Ride"] = 177.86, ["Neon"] = 562.09, ["Neon|Fly"] = 846.83, ["Neon|Ride"] = 511.88, ["Neon|Fly|Ride"] = 622.13, ["Mega"] = 1858.99, ["Mega|Fly|Ride"] = 2117.05}},
    ["rbxassetid://7126722445"] = {name = "Goldhorn", prices = {["default"] = 26.66, ["Fly"] = 46.47, ["Ride"] = 36.75, ["Fly|Ride"] = 80.73, ["Neon"] = 203.44, ["Neon|Ride"] = 182.32, ["Neon|Fly|Ride"] = 215.93, ["Mega"] = 2100, ["Mega|Ride"] = 845.87, ["Mega|Fly|Ride"] = 649.94}},
    ["rbxassetid://13186021971"] = {name = "Cuddly Candle", prices = {["default"] = 17.8, ["Fly"] = 28.61, ["Ride"] = 25.33, ["Fly|Ride"] = 57.19, ["Neon"] = 130.22, ["Neon|Ride"] = 127.03, ["Neon|Fly|Ride"] = 187.69, ["Mega|Ride"] = 700.84, ["Mega|Fly|Ride"] = 507.02}},
    ["rbxassetid://14146196672"] = {name = "Gargoyle", prices = {["default"] = 23.63, ["Fly"] = 75.17, ["Ride"] = 48.57, ["Fly|Ride"] = 85.32, ["Neon"] = 393.75, ["Neon|Ride"] = 144.38, ["Neon|Fly|Ride"] = 298.66, ["Mega|Ride"] = 941.15, ["Mega|Fly|Ride"] = 780.94}},
    ["rbxassetid://129762233626342"] = {name = "Royal Moon Egg", prices = {["default"] = 59.07}},
    ["rbxassetid://89693546199400"] = {name = "Cupid Dragon", prices = {["default"] = 385.88, ["Fly"] = 423.48, ["Ride"] = 353.6, ["Fly|Ride"] = 367.49, ["Neon"] = 1161.78, ["Neon|Ride"] = 985.69, ["Neon|Fly|Ride"] = 1129.46, ["Mega|Fly|Ride"] = 4007.07}},
    ["rbxassetid://8665606875"] = {name = "Dancing Dragon", prices = {["default"] = 97.17, ["Fly"] = 133.41, ["Ride"] = 95.47, ["Fly|Ride"] = 131.24, ["Neon"] = 1412.09, ["Neon|Ride"] = 508.1, ["Neon|Fly|Ride"] = 393.37, ["Mega|Fly|Ride"] = 2047.43}},
    ["rbxassetid://110411427278536"] = {name = "Huntsman Robin", prices = {["default"] = 2.1, ["Ride"] = 31.58, ["Fly|Ride"] = 90.57, ["Neon"] = 11.81, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 80.47, ["Mega"] = 103.69, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 422.42}},
    ["rbxassetid://10925517718"] = {name = "Lava Dragon", prices = {["default"] = 106.31, ["Fly"] = 124.69, ["Ride"] = 131.73, ["Fly|Ride"] = 169.4, ["Neon"] = 620.4, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 339.94, ["Mega|Fly|Ride"] = 1967.44}},
    ["rbxassetid://4797806482"] = {name = "Diamond Griffin", prices = {["default"] = 2.37, ["Fly"] = 21, ["Ride"] = 15.16, ["Fly|Ride"] = 36.75, ["Neon"] = 15.09, ["Neon|Fly"] = 105.88, ["Neon|Ride"] = 45.53, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 133.41, ["Mega|Ride"] = 326.82, ["Mega|Fly|Ride"] = 422.63}},
    ["rbxassetid://122648024705835"] = {name = "Scarebear", prices = {["default"] = 18.63, ["Fly"] = 140.44, ["Ride"] = 51.12, ["Fly|Ride"] = 84.71, ["Neon"] = 108.83, ["Neon|Ride"] = 118.23, ["Neon|Fly|Ride"] = 232.45, ["Mega"] = 1049.19, ["Mega|Ride"] = 646.77, ["Mega|Fly|Ride"] = 846.93}},
    ["rbxassetid://13104102169"] = {name = "Danger Egg", prices = {["default"] = 49.77}},
    ["rbxassetid://133163961974577"] = {name = "2D Doggy", prices = {["default"] = 45.94, ["Ride"] = 99.53, ["Fly|Ride"] = 423.48, ["Neon"] = 371.78, ["Neon|Ride"] = 419.2, ["Mega"] = 1977.56, ["Mega|Fly|Ride"] = 3388}},
    ["rbxassetid://126071806166898"] = {name = "Evil Chick", prices = {["default"] = 6.43, ["Fly"] = 393.75, ["Ride"] = 22.31, ["Fly|Ride"] = 115.5, ["Neon"] = 62.99, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 44.47, ["Neon|Fly|Ride"] = 224.42, ["Mega"] = 1685.17, ["Mega|Ride"] = 439.36, ["Mega|Fly|Ride"] = 620.45}},
    ["rbxassetid://5721843247"] = {name = "Dodo", prices = {["default"] = 24.92, ["Fly"] = 99.75, ["Ride"] = 41.93, ["Fly|Ride"] = 95.82, ["Neon"] = 188.93, ["Neon|Ride"] = 185.07, ["Neon|Fly|Ride"] = 192.42, ["Mega"] = 1681.32, ["Mega|Fly|Ride"] = 777}},
    ["rbxassetid://119640582603552"] = {name = "Violet Butterfly", prices = {["default"] = 40.45, ["Ride"] = 65.63, ["Fly|Ride"] = 124.2, ["Neon"] = 210, ["Neon|Ride"] = 226.53, ["Neon|Fly|Ride"] = 341.25, ["Mega"] = 1938, ["Mega|Ride"] = 1053.38, ["Mega|Fly|Ride"] = 1278.38}},
    ["rbxassetid://16088264958"] = {name = "Volcanic Rhino", prices = {["default"] = 26.21, ["Ride"] = 30.34, ["Fly|Ride"] = 120.1, ["Neon"] = 171.39, ["Neon|Ride"] = 196.9, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 706.13, ["Mega|Ride"] = 747.42, ["Mega|Fly|Ride"] = 692.36}},
    ["rbxassetid://75251818654427"] = {name = "Apple Owl", prices = {["default"] = 49.3, ["Ride"] = 80.69, ["Fly|Ride"] = 78.3, ["Neon"] = 290.47, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 423.42, ["Mega|Ride"] = 3175.95}},
    ["rbxassetid://3181727433"] = {name = "Dragon", prices = {["default"] = 2.55, ["Fly"] = 16.78, ["Ride"] = 15.9, ["Fly|Ride"] = 43.4, ["Neon"] = 23.61, ["Neon|Fly"] = 38.66, ["Neon|Ride"] = 30.48, ["Neon|Fly|Ride"] = 78.02, ["Mega"] = 91.88, ["Mega|Fly"] = 28265.88, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://121496682360324"] = {name = "Sugar Axolotl", prices = {["default"] = 254.89, ["Fly"] = 345.14, ["Ride"] = 292.69, ["Fly|Ride"] = 330.31, ["Neon|Ride"] = 1693.64, ["Neon|Fly|Ride"] = 1193.15, ["Mega"] = 10445.68, ["Mega|Fly|Ride"] = 5194.8}},
    ["rbxassetid://11694854226"] = {name = "Shetland Pony Light Brown", prices = {["default"] = 11.79, ["Ride"] = 32.82, ["Fly|Ride"] = 135.53, ["Neon"] = 238.18, ["Neon|Ride"] = 279.46, ["Mega"] = 706.13, ["Mega|Ride"] = 480.64, ["Mega|Fly|Ride"] = 702.19}},
    ["rbxassetid://4797806957"] = {name = "Golden Unicorn", prices = {["default"] = 3.72, ["Fly"] = 31.78, ["Ride"] = 15.9, ["Fly|Ride"] = 38.21, ["Neon"] = 31.5, ["Neon|Fly"] = 117.51, ["Neon|Ride"] = 46.49, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 323.92, ["Mega|Fly"] = 348.58, ["Mega|Ride"] = 929.51, ["Mega|Fly|Ride"] = 357}},
    ["rbxassetid://110822620060051"] = {name = "Frost Phoenix", prices = {["default"] = 78.36, ["Fly"] = 105.89, ["Ride"] = 57.62, ["Fly|Ride"] = 127.08, ["Neon"] = 320.66, ["Neon|Ride"] = 269.07, ["Neon|Fly|Ride"] = 334.69, ["Mega"] = 1320.15, ["Mega|Ride"] = 3098.69, ["Mega|Fly|Ride"] = 1439.78}},
    ["rbxassetid://13894724323"] = {name = "Billy Goat", prices = {["default"] = 9.19, ["Ride"] = 26.86, ["Fly|Ride"] = 115.39, ["Neon"] = 59.07, ["Neon|Ride"] = 85.97, ["Neon|Fly|Ride"] = 207.38, ["Mega"] = 656.25, ["Mega|Fly|Ride"] = 505.32}},
    ["rbxassetid://123037843357105"] = {name = "Glormy Leo", prices = {["default"] = 161.44, ["Ride"] = 183.75, ["Fly|Ride"] = 284.82, ["Neon"] = 979.13, ["Neon|Ride"] = 728.27, ["Neon|Fly|Ride"] = 638.07, ["Mega"] = 3280.76, ["Mega|Fly|Ride"] = 2493.75}},
    ["rbxassetid://12479078933"] = {name = "Southeast Asia Egg", prices = {["default"] = 27.36}},
    ["rbxassetid://122739780018633"] = {name = "Quetzalcoatl", prices = {["default"] = 3.29, ["Fly"] = 25.43, ["Ride"] = 17.07, ["Fly|Ride"] = 46.68, ["Neon"] = 15.72, ["Neon|Fly"] = 39.35, ["Neon|Ride"] = 42.36, ["Neon|Fly|Ride"] = 211.72, ["Mega"] = 155.67, ["Mega|Fly"] = 224.11, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 538.13}},
    ["rbxassetid://70953296065239"] = {name = "Frostbite Bear", prices = {["default"] = 354.38, ["Ride"] = 380.63, ["Fly|Ride"] = 374.78, ["Neon"] = 1977.32, ["Neon|Ride"] = 2385.92, ["Neon|Fly|Ride"] = 1837.5, ["Mega"] = 12280.32, ["Mega|Ride"] = 52283.77, ["Mega|Fly|Ride"] = 8521.11}},
    ["rbxassetid://14978701948"] = {name = "Scarecrow Crow", prices = {["default"] = 7.82, ["Fly"] = 32.82, ["Ride"] = 26.17, ["Fly|Ride"] = 65.63, ["Neon"] = 41.99, ["Neon|Ride"] = 98.65, ["Neon|Fly|Ride"] = 210, ["Mega"] = 526.32, ["Mega|Fly"] = 1085.19, ["Mega|Ride"] = 338.79, ["Mega|Fly|Ride"] = 663.78}},
    ["rbxassetid://11191341630"] = {name = "Jousting Horse", prices = {["default"] = 112.87, ["Ride"] = 131.25, ["Fly|Ride"] = 146.99, ["Neon"] = 525, ["Neon|Ride"] = 490.88, ["Neon|Fly|Ride"] = 590.67, ["Mega|Ride"] = 6074.25, ["Mega|Fly|Ride"] = 2117.31}},
    ["rbxassetid://76801905892592"] = {name = "Royal Aztec Egg", prices = {["default"] = 30.19}},
    ["rbxassetid://98801943598121"] = {name = "Priceless Shrimp", prices = {["default"] = 15.41, ["Ride"] = 40.69, ["Fly|Ride"] = 262.5, ["Neon"] = 140.18, ["Neon|Ride"] = 226.53, ["Neon|Fly|Ride"] = 472.5, ["Mega"] = 402.3, ["Mega|Ride"] = 620.45, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://95214789806437"] = {name = "Aztec Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://18515755354"] = {name = "Cheetah", prices = {["default"] = 131.88, ["Ride"] = 157.5, ["Fly|Ride"] = 209.63, ["Neon"] = 505.99, ["Neon|Ride"] = 446.25, ["Neon|Fly|Ride"] = 522.9, ["Mega|Fly|Ride"] = 2229.94}},
    ["rbxassetid://18117855114"] = {name = "Corn Doggo", prices = {["default"] = 99.1, ["Fly"] = 184.23, ["Ride"] = 108.83, ["Fly|Ride"] = 233.98, ["Neon"] = 393.75, ["Neon|Ride"] = 288.73, ["Neon|Fly|Ride"] = 565.26, ["Mega"] = 1750.88, ["Mega|Fly|Ride"] = 1468.69}},
    ["rbxassetid://8972175010"] = {name = "Woodland Egg", prices = {["default"] = 42}},
    ["rbxassetid://3710823011"] = {name = "Golden Penguin", prices = {["default"] = 62.74, ["Fly"] = 57.75, ["Ride"] = 39.38, ["Fly|Ride"] = 78.73, ["Neon"] = 453.06, ["Neon|Ride"] = 310.21, ["Neon|Fly|Ride"] = 226.59, ["Mega"] = 4234.6, ["Mega|Fly|Ride"] = 1216.69}},
    ["rbxassetid://136490701345923"] = {name = "Glormy Crab", prices = {["default"] = 3.71, ["Fly"] = 99.53, ["Ride"] = 44.26, ["Fly|Ride"] = 141.88, ["Neon"] = 27.48, ["Neon|Ride"] = 105.88, ["Neon|Fly|Ride"] = 226.53, ["Mega"] = 124.69, ["Mega|Fly"] = 379.95, ["Mega|Ride"] = 216.12, ["Mega|Fly|Ride"] = 286.13}},
    ["rbxassetid://14782580581"] = {name = "Vampire Dragon", prices = {["default"] = 339.56, ["Fly"] = 395.95, ["Ride"] = 275.63, ["Fly|Ride"] = 341.25, ["Neon|Ride"] = 1342.22, ["Neon|Fly|Ride"] = 1186.23, ["Mega|Fly|Ride"] = 4298.12}},
    ["rbxassetid://88405494856204"] = {name = "Solaris", prices = {["default"] = 46.47, ["Fly"] = 97.6, ["Ride"] = 63, ["Fly|Ride"] = 117.99, ["Neon"] = 281.58, ["Neon|Ride"] = 264.16, ["Neon|Fly|Ride"] = 326.94, ["Mega|Fly|Ride"] = 1553.05}},
    ["rbxassetid://84468510887759"] = {name = "Orchid Butterfly", prices = {["default"] = 2756.24, ["Ride"] = 3150, ["Fly|Ride"] = 2887.5, ["Neon"] = 15491}},
    ["rbxassetid://11109286837"] = {name = "Lava Wolf", prices = {["default"] = 34.13, ["Fly"] = 226.56, ["Ride"] = 42.36, ["Fly|Ride"] = 103.76, ["Neon|Ride"] = 212.14, ["Neon|Fly|Ride"] = 342.98, ["Mega"] = 1905.58, ["Mega|Ride"] = 988.8, ["Mega|Fly|Ride"] = 916.13}},
    ["rbxassetid://12403863809"] = {name = "Albino Gorilla", prices = {["default"] = 66.56, ["Ride"] = 81.69, ["Fly|Ride"] = 113.29, ["Neon"] = 393.75, ["Neon|Ride"] = 298.52, ["Neon|Fly|Ride"] = 527.46, ["Mega"] = 6351.9, ["Mega|Ride"] = 1858.99, ["Mega|Fly|Ride"] = 3962.44}},
    ["rbxassetid://6060988121"] = {name = "Snow Owl", prices = {["default"] = 23.63, ["Fly"] = 63.54, ["Ride"] = 52.16, ["Fly|Ride"] = 120.7, ["Neon"] = 153.38, ["Neon|Fly"] = 275.23, ["Neon|Ride"] = 136.33, ["Neon|Fly|Ride"] = 152.55, ["Mega"] = 684.96, ["Mega|Fly|Ride"] = 607.69}},
    ["rbxassetid://112630556645658"] = {name = "Moon Egg", prices = {["default"] = 7.23}},
    ["rbxassetid://10357473556"] = {name = "Golden Chow-Chow", prices = {["default"] = 42.63, ["Ride"] = 57.19, ["Fly|Ride"] = 104.98, ["Neon"] = 196.88, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 279.57, ["Mega|Fly|Ride"] = 1408.01}},
    ["rbxassetid://5721843384"] = {name = "Fossil Egg", prices = {["default"] = 34.8}},
    ["rbxassetid://92775688228060"] = {name = "Papa Moose", prices = {["default"] = 210, ["Ride"] = 336.87, ["Fly|Ride"] = 341.24, ["Neon|Fly|Ride"] = 1210.96, ["Mega|Fly|Ride"] = 5914.68}},
    ["rbxassetid://12479991588"] = {name = "Frost Unicorn", prices = {["default"] = 656.25, ["Ride"] = 597.19, ["Fly|Ride"] = 695.63, ["Neon|Ride"] = 2823.09, ["Neon|Fly|Ride"] = 1975.21, ["Mega"] = 10586.47, ["Mega|Fly|Ride"] = 6431.25}},
    ["rbxassetid://9661880325"] = {name = "Zodiac Minion Egg", prices = {["default"] = 3.94}},
    ["rbxassetid://7126719832"] = {name = "Phoenix", prices = {["default"] = 22.29, ["Fly"] = 39.32, ["Ride"] = 38.07, ["Fly|Ride"] = 56.1, ["Neon"] = 190.98, ["Neon|Fly"] = 240.3, ["Neon|Ride"] = 156.03, ["Neon|Fly|Ride"] = 165.35, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 695.63}},
    ["rbxassetid://119386690822810"] = {name = "Royal Fairytale Egg", prices = {["default"] = 10.49}},
    ["rbxassetid://4440866299"] = {name = "Crow", prices = {["default"] = 4734.79, ["Fly"] = 6351.9, ["Ride"] = 5389.1, ["Fly|Ride"] = 4593.74, ["Neon|Fly|Ride"] = 10352.99, ["Mega|Fly|Ride"] = 40473.57}},
    ["rbxassetid://4797806531"] = {name = "Diamond Unicorn", prices = {["default"] = 6.29, ["Ride"] = 19.69, ["Fly|Ride"] = 31.38, ["Neon"] = 62.75, ["Neon|Ride"] = 68.19, ["Neon|Fly|Ride"] = 131.93, ["Mega"] = 388.07, ["Mega|Ride"] = 494.41, ["Mega|Fly|Ride"] = 367.98}},
    ["rbxassetid://88817325500927"] = {name = "Kraken", prices = {["default"] = 11.6, ["Fly"] = 79.42, ["Ride"] = 28.72, ["Fly|Ride"] = 77.8, ["Neon"] = 57.18, ["Neon|Ride"] = 69.69, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 310.23, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 550.51}},
    ["rbxassetid://9490243442"] = {name = "Diamond King Penguin", prices = {["default"] = 67.38, ["Fly"] = 131.25, ["Ride"] = 119.41, ["Fly|Ride"] = 84.71, ["Neon"] = 397.34, ["Neon|Fly|Ride"] = 579.03}},
    ["rbxassetid://107787284008278"] = {name = "Primal Kaijunior", prices = {["default"] = 7.88, ["Ride"] = 38.12, ["Fly|Ride"] = 141.88, ["Neon"] = 132.57, ["Neon|Ride"] = 65.54, ["Mega"] = 1129.59, ["Mega|Ride"] = 466.88, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://4506837037"] = {name = "Arctic Reindeer", prices = {["default"] = 1910.05, ["Fly"] = 1506.75, ["Ride"] = 1509.31, ["Fly|Ride"] = 1573.69, ["Neon|Ride"] = 5363.53, ["Neon|Fly|Ride"] = 3017.44, ["Mega|Fly|Ride"] = 10500}},
    ["rbxassetid://4184878149"] = {name = "Bat Dragon", prices = {["default"] = 26775, ["Ride"] = 30187.5, ["Fly|Ride"] = 21593.25, ["Neon|Ride"] = 65625, ["Neon|Fly|Ride"] = 69551.46, ["Mega"] = 210000, ["Mega|Fly|Ride"] = 197614.41}},
    ["rbxassetid://118641789458122"] = {name = "Gilded Snake", prices = {["default"] = 11.22, ["Fly"] = 393.75, ["Ride"] = 48.57, ["Fly|Ride"] = 84.71, ["Neon"] = 113.27, ["Neon|Ride"] = 178.38, ["Neon|Fly|Ride"] = 310.21, ["Mega"] = 1470, ["Mega|Ride"] = 740.01, ["Mega|Fly|Ride"] = 1023.75}},
    ["rbxassetid://71844856693163"] = {name = "Purrowl", prices = {["default"] = 2.1, ["Fly"] = 32.8, ["Ride"] = 33.89, ["Fly|Ride"] = 105, ["Neon"] = 11.65, ["Neon|Fly"] = 127.03, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 123.64, ["Mega"] = 104.89, ["Mega|Fly"] = 236.25, ["Mega|Ride"] = 139.75, ["Mega|Fly|Ride"] = 238.85}},
    ["rbxassetid://7195311687"] = {name = "Mythic Egg", prices = {["default"] = 20.77}},
    ["rbxassetid://102330087609546"] = {name = "Fire Mare", prices = {["default"] = 3.94, ["Ride"] = 23.61, ["Fly|Ride"] = 105.89, ["Neon"] = 28.6, ["Neon|Ride"] = 41.04, ["Neon|Fly|Ride"] = 463.32, ["Mega"] = 230.85, ["Mega|Ride"] = 286.91, ["Mega|Fly|Ride"] = 349.67}},
    ["rbxassetid://16659215347"] = {name = "Candyfloss Chick", prices = {["default"] = 733.69, ["Ride"] = 682.49, ["Fly|Ride"] = 748.13, ["Neon|Ride"] = 2653.72, ["Neon|Fly|Ride"] = 2680.19, ["Mega|Fly|Ride"] = 10893.75}},
    ["rbxassetid://9281950769"] = {name = "Sugar Glider", prices = {["default"] = 1176, ["Fly"] = 1050, ["Ride"] = 1120.76, ["Fly|Ride"] = 1126.13, ["Neon|Fly|Ride"] = 3294.38, ["Mega|Fly|Ride"] = 13396.14}},
    ["rbxassetid://15485137935"] = {name = "Fleur De Ice", prices = {["default"] = 15.75, ["Fly"] = 49.77, ["Ride"] = 36.75, ["Fly|Ride"] = 68.25, ["Neon"] = 79.41, ["Neon|Ride"] = 105.88, ["Neon|Fly|Ride"] = 139.74, ["Mega"] = 525, ["Mega|Ride"] = 462, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://6498256269"] = {name = "Ocean Egg", prices = {["default"] = 23.63}},
    ["rbxassetid://8704877940"] = {name = "Lavender Dragon", prices = {["default"] = 52.48, ["Fly"] = 65.62, ["Ride"] = 65.29, ["Fly|Ride"] = 127.05, ["Neon"] = 423.42, ["Neon|Ride"] = 301.88, ["Neon|Fly|Ride"] = 359.91, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://13685038182"] = {name = "Leviathan", prices = {["default"] = 49.69, ["Fly"] = 211.75, ["Ride"] = 70.95, ["Fly|Ride"] = 169.15, ["Neon"] = 423.47, ["Neon|Ride"] = 464.71, ["Neon|Fly|Ride"] = 774.63, ["Mega"] = 2133.42, ["Mega|Fly|Ride"] = 2231.25}},
    ["rbxassetid://4797806358"] = {name = "Diamond Dragon", prices = {["default"] = 3.29, ["Fly"] = 43.32, ["Ride"] = 15.74, ["Fly|Ride"] = 50.3, ["Neon"] = 48.57, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 127.03, ["Mega"] = 273.14, ["Mega|Ride"] = 356.7, ["Mega|Fly|Ride"] = 259.88}},
    ["rbxassetid://5862774327"] = {name = "Cerberus", prices = {["default"] = 57.75, ["Fly"] = 68.14, ["Ride"] = 61.69, ["Fly|Ride"] = 112.09, ["Neon"] = 1129.46, ["Neon|Ride"] = 248.06, ["Neon|Fly|Ride"] = 236.25, ["Mega|Fly|Ride"] = 905.63}},
    ["rbxassetid://74012786571707"] = {name = "Three Blind Mice", prices = {["default"] = 2.1, ["Ride"] = 40.24, ["Fly|Ride"] = 92.12, ["Neon"] = 15.89, ["Neon|Ride"] = 77.42, ["Neon|Fly|Ride"] = 565.26, ["Mega"] = 128.02, ["Mega|Fly"] = 1129.59, ["Mega|Ride"] = 624.62, ["Mega|Fly|Ride"] = 480.64}},
    ["rbxassetid://15931348363"] = {name = "Criosphinx", prices = {["default"] = 9.32, ["Fly"] = 54.01, ["Ride"] = 27.57, ["Fly|Ride"] = 95.79, ["Neon"] = 105, ["Neon|Ride"] = 129.26, ["Neon|Fly|Ride"] = 210, ["Mega"] = 1050, ["Mega|Fly|Ride"] = 497.59}},
    ["rbxassetid://118278167134251"] = {name = "Influencer Gibbon", prices = {["default"] = 18.38, ["Ride"] = 42.35, ["Fly|Ride"] = 211.75, ["Neon"] = 176.78, ["Neon|Ride"] = 185.26, ["Neon|Fly|Ride"] = 550.45, ["Mega"] = 1050, ["Mega|Fly|Ride"] = 708.01}},
    ["rbxassetid://17059982206"] = {name = "Dimorphodon", prices = {["default"] = 11.82, ["Fly"] = 28.6, ["Ride"] = 26.25, ["Fly|Ride"] = 82.69, ["Neon"] = 97.39, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 158.79, ["Mega"] = 1058.66, ["Mega|Ride"] = 453.11, ["Mega|Fly|Ride"] = 380.07}},
    ["rbxassetid://119212313534429"] = {name = "Giant Panda", prices = {["default"] = 4462.5, ["Ride"] = 4734.85, ["Fly|Ride"] = 4593.74, ["Neon"] = 35284.68, ["Neon|Fly|Ride"] = 19687.5}},
    ["rbxassetid://6060998707"] = {name = "Frost Fury", prices = {["default"] = 209.99, ["Fly"] = 209.95, ["Ride"] = 210, ["Fly|Ride"] = 241.5, ["Neon"] = 525, ["Neon|Ride"] = 579.03, ["Neon|Fly|Ride"] = 511.88, ["Mega|Fly|Ride"] = 1706.25}},
    ["rbxassetid://88882779021298"] = {name = "Kitty Bat", prices = {["default"] = 23.25, ["Fly"] = 66.94, ["Ride"] = 49.38, ["Fly|Ride"] = 127.05, ["Neon"] = 60.37, ["Neon|Fly"] = 148.68, ["Neon|Ride"] = 85.22, ["Neon|Fly|Ride"] = 155.69, ["Mega"] = 240.33, ["Mega|Fly"] = 430.88, ["Mega|Ride"] = 234.26, ["Mega|Fly|Ride"] = 380.45}},
    ["rbxassetid://16441372760"] = {name = "Diamond Mahi Mahi", prices = {["default"] = 2.1, ["Ride"] = 15.9, ["Fly|Ride"] = 65.63, ["Neon"] = 17.07, ["Neon|Ride"] = 109.22, ["Mega"] = 273.14}},
    ["rbxassetid://3199974169"] = {name = "Royal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://84714602656867"] = {name = "Slimingo", prices = {["default"] = 23.21, ["Fly"] = 120.74, ["Ride"] = 58.94, ["Fly|Ride"] = 91.87, ["Neon"] = 120.75, ["Neon|Fly"] = 333.43, ["Neon|Ride"] = 124.38, ["Neon|Fly|Ride"] = 208.69, ["Mega"] = 320.77, ["Mega|Fly"] = 706.13, ["Mega|Ride"] = 343.88, ["Mega|Fly|Ride"] = 452.82}},
    ["rbxassetid://3409443710"] = {name = "Giraffe", prices = {["default"] = 15639.02, ["Ride"] = 15395.63, ["Fly|Ride"] = 10893.74, ["Neon|Fly|Ride"] = 23625, ["Mega|Fly|Ride"] = 131250}},
    ["rbxassetid://121215031043780"] = {name = "Velocirooster", prices = {["default"] = 65.63, ["Fly"] = 197.98, ["Ride"] = 139.75, ["Fly|Ride"] = 210, ["Neon"] = 985.2, ["Neon|Ride"] = 988.67, ["Neon|Fly|Ride"] = 1070.19, ["Mega"] = 2823.42, ["Mega|Fly|Ride"] = 4647.46}},
    ["rbxassetid://5067925034"] = {name = "Ninja Monkey", prices = {["default"] = 45.87, ["Fly"] = 459.38, ["Ride"] = 43.32, ["Fly|Ride"] = 69.57, ["Neon"] = 388.04, ["Neon|Fly"] = 464.71, ["Neon|Ride"] = 324.98, ["Neon|Fly|Ride"] = 211.72, ["Mega|Fly|Ride"] = 1383.67}},
    ["rbxassetid://10618035564"] = {name = "Baku", prices = {["default"] = 6.19, ["Ride"] = 18.68, ["Fly|Ride"] = 57.18, ["Neon"] = 52.95, ["Neon|Ride"] = 49.7, ["Neon|Fly|Ride"] = 120.75, ["Mega"] = 2540.77, ["Mega|Ride"] = 338.79, ["Mega|Fly|Ride"] = 353.6}},
    ["rbxassetid://13665641282"] = {name = "Shark Puppy", prices = {["default"] = 350.44, ["Fly"] = 846.93, ["Ride"] = 411.58, ["Fly|Ride"] = 451.71, ["Neon"] = 1312.5, ["Neon|Ride"] = 1181.25, ["Neon|Fly|Ride"] = 1443.75, ["Mega|Fly|Ride"] = 4987.5}},
    ["rbxassetid://119447343321908"] = {name = "Tealwood Monster", prices = {["default"] = 3.65, ["Fly"] = 57.75, ["Ride"] = 28.2, ["Fly|Ride"] = 78.75, ["Neon"] = 22.2, ["Neon|Ride"] = 77.86, ["Neon|Fly|Ride"] = 226.56, ["Mega"] = 98.36, ["Mega|Ride"] = 193.45, ["Mega|Fly|Ride"] = 299.24}},
    ["rbxassetid://85568505745239"] = {name = "Latte Kitsune", prices = {["default"] = 81.75, ["Fly"] = 120.1, ["Ride"] = 91.69, ["Fly|Ride"] = 180.48, ["Neon"] = 321.57, ["Neon|Ride"] = 354.2, ["Neon|Fly|Ride"] = 420, ["Mega"] = 2091.36, ["Mega|Fly|Ride"] = 1575}},
    ["rbxassetid://3181727727"] = {name = "Griffin", prices = {["default"] = 12.31, ["Fly"] = 13.11, ["Ride"] = 15.68, ["Fly|Ride"] = 30.19, ["Neon"] = 48.7, ["Neon|Ride"] = 60.33, ["Neon|Fly|Ride"] = 71.27, ["Mega"] = 2540.77, ["Mega|Fly|Ride"] = 334.55}},
    ["rbxassetid://4822753215"] = {name = "Golden Egg", prices = {["default"] = 10.49}},
    ["rbxassetid://116463571924920"] = {name = "Prismatic Butterfly", prices = {["default"] = 56.81, ["Ride"] = 92.96, ["Fly|Ride"] = 525, ["Neon"] = 326.82, ["Neon|Fly"] = 393.75, ["Neon|Ride"] = 367.32, ["Neon|Fly|Ride"] = 381.13, ["Mega"] = 2117.31, ["Mega|Ride"] = 2231.25, ["Mega|Fly|Ride"] = 1533.67}},
    ["rbxassetid://8596153183"] = {name = "Chameleon", prices = {["default"] = 7.87, ["Ride"] = 30.06, ["Fly|Ride"] = 69.49, ["Neon"] = 91.62, ["Neon|Ride"] = 114.19, ["Neon|Fly|Ride"] = 190.32, ["Mega"] = 359.96, ["Mega|Ride"] = 381.13, ["Mega|Fly|Ride"] = 398.2}},
    ["rbxassetid://110774856122162"] = {name = "Gemstone Egg", prices = {["default"] = 23.24}},
    ["rbxassetid://14892649590"] = {name = "Dire Stag", prices = {["default"] = 17.38, ["Fly"] = 210, ["Ride"] = 39.38, ["Fly|Ride"] = 139.44, ["Neon"] = 202.16, ["Neon|Ride"] = 155.69, ["Neon|Fly|Ride"] = 231.21, ["Mega"] = 1543.5, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 597.19}},
    ["rbxassetid://106744890070136"] = {name = "Oakee Wizard", prices = {["default"] = 3.93, ["Ride"] = 23.25, ["Neon"] = 16.86, ["Neon|Ride"] = 141.86, ["Neon|Fly|Ride"] = 321.57, ["Mega"] = 108.94, ["Mega|Ride"] = 253.03, ["Mega|Fly|Ride"] = 393.1}},
    ["rbxassetid://9938967576"] = {name = "Chocolate Chow-Chow", prices = {["default"] = 8.75, ["Ride"] = 26.25, ["Fly|Ride"] = 76.39, ["Neon"] = 281.58, ["Neon|Ride"] = 154.88, ["Neon|Fly|Ride"] = 210.66, ["Mega"] = 690.25, ["Mega|Ride"] = 423.48, ["Mega|Fly|Ride"] = 635.25}},
    ["rbxassetid://9174893483"] = {name = "Mechapup", prices = {["default"] = 280.87, ["Ride"] = 283.5, ["Fly|Ride"] = 310.21, ["Neon|Fly|Ride"] = 1376.09, ["Mega|Fly|Ride"] = 7983.27}},
    ["rbxassetid://15292843858"] = {name = "Mecha Meow", prices = {["default"] = 26.24, ["Ride"] = 41.97, ["Fly|Ride"] = 129.18, ["Neon"] = 253.32, ["Neon|Ride"] = 231, ["Mega"] = 756.94, ["Mega|Ride"] = 472.5, ["Mega|Fly|Ride"] = 682.5}},
    ["rbxassetid://15931200262"] = {name = "Cactus Friend", prices = {["default"] = 34.37, ["Fly"] = 70.95, ["Ride"] = 60.38, ["Fly|Ride"] = 94.5, ["Neon"] = 211.72, ["Neon|Ride"] = 371.78, ["Neon|Fly|Ride"] = 310.23, ["Mega"] = 1239.73, ["Mega|Ride"] = 721.88, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://127221459636244"] = {name = "Strawberry Shortcake Ducky", prices = {["default"] = 31.77, ["Fly"] = 91.88, ["Ride"] = 52.5, ["Fly|Ride"] = 325.33, ["Neon"] = 98.42, ["Neon|Ride"] = 184.21, ["Neon|Fly|Ride"] = 323.87, ["Mega"] = 328.13, ["Mega|Fly"] = 565.34, ["Mega|Ride"] = 442.82, ["Mega|Fly|Ride"] = 478.8}},
    ["rbxassetid://4470748644"] = {name = "Frost Dragon", prices = {["default"] = 11287.5, ["Fly"] = 9881.43, ["Ride"] = 9881.43, ["Fly|Ride"] = 7284.38, ["Neon|Fly|Ride"] = 15093.75, ["Mega|Fly|Ride"] = 45150}},
    ["rbxassetid://15365667976"] = {name = "Chocolate Chip Bat Dragon", prices = {["default"] = 1652.02, ["Fly"] = 2323.46, ["Ride"] = 1575, ["Fly|Ride"] = 1575, ["Neon"] = 7745.51, ["Neon|Fly|Ride"] = 3675, ["Mega|Fly|Ride"] = 15205.01}},
    ["rbxassetid://16898343164"] = {name = "Pirate Ghost Capuchin Monkey", prices = {["default"] = 330.74, ["Ride"] = 387.19, ["Fly|Ride"] = 498.75, ["Neon"] = 1412.09, ["Neon|Ride"] = 1038.42, ["Neon|Fly|Ride"] = 1352.8, ["Mega"] = 14437.5, ["Mega|Fly|Ride"] = 6070.3}},
    ["rbxassetid://6404812772"] = {name = "Golden Ladybug", prices = {["default"] = 8.35, ["Fly"] = 19.08, ["Ride"] = 16.54, ["Fly|Ride"] = 33.97, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 170.62, ["Mega|Ride"] = 772.83, ["Mega|Fly|Ride"] = 569.29}},
    ["rbxassetid://95029455226760"] = {name = "Easter Bunny", prices = {["default"] = 3.02, ["Ride"] = 21.19, ["Fly|Ride"] = 146.1, ["Neon"] = 14.44, ["Neon|Ride"] = 42.36, ["Neon|Fly|Ride"] = 144.38, ["Mega"] = 112.87, ["Mega|Ride"] = 131.24, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://5307473113"] = {name = "Kitsune", prices = {["default"] = 22.84, ["Fly"] = 39.37, ["Ride"] = 36.74, ["Fly|Ride"] = 78.17, ["Neon"] = 141.86, ["Neon|Ride"] = 137.62, ["Neon|Fly|Ride"] = 140.44, ["Mega|Fly|Ride"] = 485.15}},
    ["rbxassetid://4797806780"] = {name = "Golden Dragon", prices = {["default"] = 2.49, ["Fly"] = 19.11, ["Ride"] = 11.81, ["Fly|Ride"] = 28.59, ["Neon"] = 15.72, ["Neon|Fly"] = 58.1, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 84, ["Mega"] = 163.05, ["Mega|Ride"] = 239.28, ["Mega|Fly|Ride"] = 225.75}},
    ["rbxassetid://135649428081307"] = {name = "Sakura Spirit", prices = {["default"] = 249.38, ["Fly"] = 288.75, ["Ride"] = 279.57, ["Fly|Ride"] = 280.44, ["Neon|Ride"] = 1023.75, ["Neon|Fly|Ride"] = 899.07, ["Mega|Fly|Ride"] = 4445.27}},
    ["rbxassetid://11109110190"] = {name = "White Amazon", prices = {["default"] = 13.95, ["Fly"] = 32.82, ["Ride"] = 27.98, ["Fly|Ride"] = 66.94, ["Neon"] = 139.74, ["Neon|Ride"] = 83.03, ["Neon|Fly|Ride"] = 131.25, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 705.07}},
    ["rbxassetid://9475753542"] = {name = "Golden Albatross", prices = {["default"] = 9.18, ["Fly"] = 20.55, ["Ride"] = 21, ["Fly|Ride"] = 32.66, ["Neon"] = 70.94, ["Neon|Fly"] = 113.25, ["Neon|Ride"] = 78.33, ["Neon|Fly|Ride"] = 136.5, ["Mega"] = 1575, ["Mega|Ride"] = 536.75, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://12778628831"] = {name = "Emperor Gorilla", prices = {["default"] = 380.62, ["Fly"] = 656.25, ["Ride"] = 484.32, ["Fly|Ride"] = 482.69, ["Neon|Ride"] = 2181.82, ["Mega|Ride"] = 16577.45, ["Mega|Fly|Ride"] = 7234.81}},
    ["rbxassetid://13672542902"] = {name = "Hot Doggo", prices = {["default"] = 1299.38, ["Ride"] = 1245.64, ["Fly|Ride"] = 1271.82, ["Neon"] = 4953.88, ["Neon|Fly|Ride"] = 3570, ["Mega|Fly|Ride"] = 11025}},
    ["rbxassetid://8070897995"] = {name = "Ice Golem", prices = {["default"] = 44.63, ["Fly"] = 99.53, ["Ride"] = 56.02, ["Fly|Ride"] = 72.19, ["Neon"] = 503.88, ["Neon|Ride"] = 414.75, ["Neon|Fly|Ride"] = 236.25, ["Mega|Fly|Ride"] = 1386.84}},
    ["rbxassetid://128225904426926"] = {name = "Rose Dragon", prices = {["default"] = 170.63, ["Fly"] = 239.23, ["Ride"] = 207.53, ["Fly|Ride"] = 208.68, ["Neon"] = 577.5, ["Neon|Fly"] = 743.54, ["Neon|Ride"] = 602.01, ["Neon|Fly|Ride"] = 572.91, ["Mega|Fly|Ride"] = 2682.63}},
    ["rbxassetid://13883274830"] = {name = "Pirate Hermit Crab", prices = {["default"] = 20.14, ["Fly"] = 155.68, ["Ride"] = 57.75, ["Fly|Ride"] = 67.77, ["Neon"] = 282.63, ["Neon|Ride"] = 128.15, ["Neon|Fly|Ride"] = 241.39, ["Mega|Ride"] = 929.51, ["Mega|Fly|Ride"] = 952.8}},
    ["rbxassetid://95213400890066"] = {name = "Diamond Hummingbird", prices = {["default"] = 155.32, ["Ride"] = 582.26, ["Fly|Ride"] = 597.19, ["Neon"] = 1552.87, ["Neon|Fly|Ride"] = 1693.64}},
    ["rbxassetid://10453528102"] = {name = "Diamond Butterfly", prices = {["default"] = 1509.38, ["Ride"] = 1945.81, ["Fly|Ride"] = 1601.25, ["Mega|Fly|Ride"] = 31294.75}},
    ["rbxassetid://12778628650"] = {name = "Astronaut Gorilla", prices = {["default"] = 28.61, ["Ride"] = 59.01, ["Fly|Ride"] = 139.75, ["Neon"] = 284.81, ["Neon|Ride"] = 422.37, ["Neon|Fly|Ride"] = 528.22, ["Mega"] = 1977.56, ["Mega|Ride"] = 2329.03, ["Mega|Fly|Ride"] = 1640.63}},
    ["rbxassetid://4708551306"] = {name = "Kangaroo", prices = {["default"] = 620.69, ["Fly"] = 675.94, ["Ride"] = 557.82, ["Fly|Ride"] = 572.36, ["Neon|Fly|Ride"] = 1112.99, ["Mega|Fly|Ride"] = 2880.94}},
    ["rbxassetid://9542440966"] = {name = "Capricorn", prices = {["default"] = 38.04, ["Fly"] = 48.7, ["Ride"] = 42.36, ["Fly|Ride"] = 96.35, ["Neon"] = 210.66, ["Neon|Ride"] = 249.83, ["Neon|Fly|Ride"] = 253, ["Mega|Fly|Ride"] = 741.06}},
    ["rbxassetid://9678195673"] = {name = "Ancient Dragon", prices = {["default"] = 2.63, ["Fly"] = 19.06, ["Ride"] = 15.9, ["Fly|Ride"] = 42, ["Neon"] = 10.5, ["Neon|Fly"] = 52.5, ["Neon|Ride"] = 30.16, ["Neon|Fly|Ride"] = 83.98, ["Mega"] = 104.9, ["Mega|Ride"] = 173.79, ["Mega|Fly|Ride"] = 246.53}},
    ["rbxassetid://132388343771587"] = {name = "Kelp Captain", prices = {["default"] = 42.09, ["Ride"] = 66.94, ["Fly|Ride"] = 244.13, ["Neon"] = 381.08, ["Neon|Ride"] = 423.42, ["Neon|Fly|Ride"] = 845.77, ["Mega"] = 1394.13, ["Mega|Fly|Ride"] = 1047.02}},
    ["rbxassetid://15148532648"] = {name = "Werewolf", prices = {["default"] = 514.49, ["Fly"] = 592.86, ["Ride"] = 508.13, ["Fly|Ride"] = 509.25, ["Neon|Ride"] = 2014.51, ["Neon|Fly|Ride"] = 1442.32, ["Mega|Fly|Ride"] = 6198.4}},
    ["rbxassetid://86323568215409"] = {name = "Tortoiseshell Guinea Pig", prices = {["default"] = 458.48, ["Ride"] = 552.57, ["Fly|Ride"] = 630, ["Neon"] = 3530.17, ["Mega|Fly|Ride"] = 8043.61}},
    ["rbxassetid://5973019152"] = {name = "Robo Dog", prices = {["default"] = 16.54, ["Fly"] = 28.61, ["Ride"] = 16.99, ["Fly|Ride"] = 44.63, ["Neon"] = 143.98, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 125.99, ["Mega|Fly|Ride"] = 405.47}},
    ["rbxassetid://7734928470"] = {name = "Halloween Golden Mummy Cat", prices = {["default"] = 5.25, ["Ride"] = 19.69, ["Fly|Ride"] = 48.7, ["Neon"] = 79.41, ["Neon|Ride"] = 127.03, ["Neon|Fly|Ride"] = 168.32, ["Mega"] = 706.13, ["Mega|Ride"] = 353.6, ["Mega|Fly|Ride"] = 353.56}},
    ["rbxassetid://137429532189183"] = {name = "Fire Stallion", prices = {["default"] = 2.2, ["Ride"] = 17.12, ["Fly|Ride"] = 66.68, ["Neon"] = 9.92, ["Neon|Fly"] = 70.94, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 105, ["Mega"] = 109.89, ["Mega|Ride"] = 126, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://7215324578"] = {name = "Axolotl", prices = {["default"] = 23.61, ["Fly"] = 42.41, ["Ride"] = 32.82, ["Fly|Ride"] = 72.19, ["Neon|Ride"] = 190.58, ["Neon|Fly|Ride"] = 196.88, ["Mega|Fly|Ride"] = 775.2}},
    ["rbxassetid://111805565268081"] = {name = "Black Widow", prices = {["default"] = 24.86, ["Ride"] = 44.17, ["Fly|Ride"] = 620.44, ["Neon"] = 182.07, ["Neon|Ride"] = 406.88, ["Neon|Fly|Ride"] = 634.07, ["Mega"] = 1394.25, ["Mega|Ride"] = 984.38, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://103653773461193"] = {name = "Sunglider", prices = {["default"] = 7.86, ["Fly"] = 52.5, ["Ride"] = 27.54, ["Fly|Ride"] = 82.69, ["Neon"] = 65.6, ["Neon|Fly"] = 92.93, ["Neon|Ride"] = 47.25, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 393.75, ["Mega|Ride"] = 388.07, ["Mega|Fly|Ride"] = 411.52}},
    ["rbxassetid://6498256069"] = {name = "Shark", prices = {["default"] = 44.48, ["Fly"] = 70.95, ["Ride"] = 35.44, ["Fly|Ride"] = 74.32, ["Neon"] = 248.63, ["Neon|Ride"] = 218.07, ["Neon|Fly|Ride"] = 232.32, ["Mega"] = 2100, ["Mega|Ride"] = 1208.36, ["Mega|Fly|Ride"] = 768.37}},
    ["rbxassetid://8663440945"] = {name = "Lunar Gold Tiger", prices = {["default"] = 2.61, ["Fly"] = 16.79, ["Ride"] = 14.06, ["Fly|Ride"] = 41.96, ["Neon"] = 13.37, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 105, ["Mega"] = 240.29, ["Mega|Ride"] = 464.77, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://94185217299816"] = {name = "Dracula Parrot", prices = {["default"] = 3.94, ["Fly"] = 70.95, ["Ride"] = 21.34, ["Fly|Ride"] = 141.88, ["Neon"] = 23.24, ["Neon|Fly"] = 155.67, ["Neon|Ride"] = 46.6, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 197.95, ["Mega|Fly"] = 1129.59, ["Mega|Ride"] = 170.46, ["Mega|Fly|Ride"] = 655.65}},
    ["rbxassetid://4621220431"] = {name = "Golden Rat", prices = {["default"] = 36, ["Fly"] = 39.37, ["Ride"] = 40.69, ["Fly|Ride"] = 72.9, ["Neon"] = 196.87, ["Neon|Ride"] = 217.88, ["Neon|Fly|Ride"] = 150.94, ["Mega|Fly|Ride"] = 1076.25}},
    ["rbxassetid://11506045996"] = {name = "Strawberry Shortcake Bat Dragon", prices = {["default"] = 1704.94, ["Fly"] = 1862.44, ["Ride"] = 1703.63, ["Fly|Ride"] = 1743, ["Neon|Fly|Ride"] = 3675, ["Mega|Fly|Ride"] = 14003.07}},
    ["rbxassetid://11758583912"] = {name = "Winged Tiger", prices = {["default"] = 418.69, ["Fly"] = 504.2, ["Ride"] = 442.32, ["Fly|Ride"] = 456.43, ["Neon"] = 3098.44, ["Neon|Ride"] = 1706.25, ["Neon|Fly|Ride"] = 1733.87, ["Mega|Fly|Ride"] = 6910.86}},
    ["rbxassetid://101160794933271"] = {name = "Matcha Cat", prices = {["default"] = 203.25, ["Fly"] = 312.32, ["Ride"] = 196.88, ["Fly|Ride"] = 296.44, ["Neon"] = 1693.64, ["Neon|Ride"] = 885.94, ["Neon|Fly|Ride"] = 929.42, ["Mega|Fly|Ride"] = 3806.25}},
    ["rbxassetid://13892790514"] = {name = "Urban Egg", prices = {["default"] = 32.66}},
    ["rbxassetid://13104109574"] = {name = "Spinosaurus", prices = {["default"] = 22.3, ["Fly"] = 65.63, ["Ride"] = 29.47, ["Fly|Ride"] = 109.23, ["Neon"] = 254.05, ["Neon|Ride"] = 900.89, ["Neon|Fly|Ride"] = 418.98, ["Mega"] = 1224.62, ["Mega|Fly|Ride"] = 1231.12}},
    ["rbxassetid://4115248712"] = {name = "Shadow Dragon", prices = {["default"] = 29642.11, ["Fly"] = 20998.69, ["Ride"] = 34781.25, ["Fly|Ride"] = 15739.49, ["Neon|Fly|Ride"] = 36748.69, ["Mega|Fly|Ride"] = 89250}},
    ["rbxassetid://71457697470071"] = {name = "Arctic Dusk Dragon", prices = {["default"] = 157.5, ["Fly"] = 224.44, ["Ride"] = 154.88, ["Fly|Ride"] = 246.75, ["Neon"] = 613.95, ["Neon|Fly"] = 1094.4, ["Neon|Ride"] = 593.24, ["Neon|Fly|Ride"] = 653.88, ["Mega"] = 3106.08, ["Mega|Ride"] = 3048.92, ["Mega|Fly|Ride"] = 1953.21}},
    ["rbxassetid://8566683457"] = {name = "Giant Gold Scarab", prices = {["default"] = 211.75, ["Ride"] = 353.6, ["Fly|Ride"] = 466.88, ["Neon|Fly|Ride"] = 1693.64}},
    ["rbxassetid://16116063171"] = {name = "Rainbow Dragon", prices = {["default"] = 84.71, ["Fly"] = 423.48, ["Ride"] = 122.07, ["Fly|Ride"] = 190.58, ["Neon"] = 514.68, ["Neon|Ride"] = 406.87, ["Neon|Fly|Ride"] = 459.46, ["Mega"] = 14116.02, ["Mega|Fly|Ride"] = 2104.71}},
    ["rbxassetid://9938967130"] = {name = "Black Chow-Chow", prices = {["default"] = 11.28, ["Fly"] = 57.19, ["Ride"] = 26.25, ["Fly|Ride"] = 84.71, ["Neon"] = 91.04, ["Neon|Ride"] = 113.92, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 622.13, ["Mega|Fly|Ride"] = 481.7}},
    ["rbxassetid://116467943923352"] = {name = "Haetae", prices = {["default"] = 3929.51, ["Ride"] = 3346.88, ["Fly|Ride"] = 3543.75, ["Neon|Ride"] = 13125.65, ["Neon|Fly|Ride"] = 28227.53}},
    ["rbxassetid://6531232495"] = {name = "Peacock", prices = {["default"] = 19.69, ["Fly"] = 56.44, ["Ride"] = 28.76, ["Fly|Ride"] = 52, ["Neon"] = 168.32, ["Neon|Ride"] = 179.96, ["Neon|Fly|Ride"] = 150.94, ["Mega|Ride"] = 628.85, ["Mega|Fly|Ride"] = 564.38}},
    ["rbxassetid://12557346746"] = {name = "Naga Dragon", prices = {["default"] = 25.57, ["Fly"] = 53.03, ["Ride"] = 40.24, ["Fly|Ride"] = 101.07, ["Neon"] = 353.56, ["Neon|Fly|Ride"] = 360.15, ["Mega"] = 1317.57, ["Mega|Fly|Ride"] = 1394.25}},
    ["rbxassetid://127697654557674"] = {name = "Candicorn", prices = {["default"] = 538.13, ["Fly"] = 485.63, ["Ride"] = 551.25, ["Fly|Ride"] = 590.63, ["Neon"] = 1666.88, ["Neon|Ride"] = 1256.07, ["Neon|Fly|Ride"] = 1311.19, ["Mega|Ride"] = 5081.52, ["Mega|Fly|Ride"] = 4462.5}},
    ["rbxassetid://4281674580"] = {name = "King Bee", prices = {["default"] = 7.87, ["Fly"] = 22.78, ["Ride"] = 19.67, ["Fly|Ride"] = 34.13, ["Neon|Ride"] = 78.36, ["Neon|Fly|Ride"] = 94.77, ["Mega|Ride"] = 600.27, ["Mega|Fly|Ride"] = 409.5}},
    ["rbxassetid://17822543288"] = {name = "Blue Betta Fish", prices = {["default"] = 11.66, ["Ride"] = 28.67, ["Fly|Ride"] = 137.64, ["Neon|Ride"] = 111.57, ["Mega|Fly|Ride"] = 840}},
    ["rbxassetid://102300026415493"] = {name = "Moose Calf", prices = {["default"] = 84.96, ["Fly"] = 706.13, ["Ride"] = 91.7, ["Fly|Ride"] = 165.38, ["Neon"] = 738.9, ["Neon|Ride"] = 565.26, ["Neon|Fly|Ride"] = 395.01, ["Mega|Fly|Ride"] = 1983.19}},
    ["rbxassetid://78419574214060"] = {name = "Christmas Spirit", prices = {["default"] = 13.13, ["Fly"] = 135.53, ["Ride"] = 39.26, ["Fly|Ride"] = 151.72, ["Neon"] = 86.62, ["Neon|Fly"] = 244.53, ["Neon|Ride"] = 127.03, ["Neon|Fly|Ride"] = 170.62, ["Mega"] = 203.44, ["Mega|Ride"] = 221.82, ["Mega|Fly|Ride"] = 346.5}},
    ["rbxassetid://130642623661179"] = {name = "Cryptid", prices = {["default"] = 4093.8, ["Ride"] = 3635.63, ["Fly|Ride"] = 3281.25, ["Neon"] = 12392.57, ["Neon|Ride"] = 17040.79, ["Neon|Fly|Ride"] = 7743.75, ["Mega"] = 63518.81, ["Mega|Fly|Ride"] = 28873.57}},
    ["rbxassetid://101130894252942"] = {name = "Peach Owl", prices = {["default"] = 23.63, ["Fly"] = 48.7, ["Ride"] = 49.77, ["Fly|Ride"] = 78.75, ["Neon"] = 190.32, ["Neon|Ride"] = 155.69, ["Neon|Fly|Ride"] = 312.38, ["Mega|Fly|Ride"] = 1812.51}},
    ["rbxassetid://4440866649"] = {name = "Owl", prices = {["default"] = 7434.54, ["Fly"] = 5759.25, ["Ride"] = 5906.25, ["Fly|Ride"] = 6125.44, ["Neon|Fly|Ride"] = 13781.25, ["Mega|Fly|Ride"] = 52500}},
    ["rbxassetid://6836687169"] = {name = "Golden Griffin", prices = {["default"] = 2.49, ["Fly"] = 16.95, ["Ride"] = 15.9, ["Fly|Ride"] = 27.57, ["Neon"] = 10.5, ["Neon|Fly"] = 70.94, ["Neon|Ride"] = 36.75, ["Neon|Fly|Ride"] = 70.86, ["Mega"] = 141.88, ["Mega|Ride"] = 141.86, ["Mega|Fly|Ride"] = 194.25}},
    ["rbxassetid://76198828333546"] = {name = "Hippogriff", prices = {["default"] = 20.92, ["Fly"] = 28.61, ["Ride"] = 25.46, ["Fly|Ride"] = 39.38, ["Neon"] = 139.42, ["Neon|Fly"] = 418.14, ["Neon|Ride"] = 565.26, ["Neon|Fly|Ride"] = 177.19, ["Mega|Ride"] = 1286.93, ["Mega|Fly|Ride"] = 905.17}},
    ["rbxassetid://112567270488274"] = {name = "Crystal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://10695038557"] = {name = "Maneki-Neko", prices = {["default"] = 11.49, ["Ride"] = 31.38, ["Fly|Ride"] = 99.53, ["Neon"] = 42.35, ["Neon|Ride"] = 88.93, ["Neon|Fly|Ride"] = 183.52, ["Mega"] = 683.43, ["Mega|Ride"] = 612.97, ["Mega|Fly|Ride"] = 748.13}},
    ["rbxassetid://16911441596"] = {name = "Royal Capuchin Monkey", prices = {["default"] = 26.73, ["Fly"] = 112.24, ["Ride"] = 26.25, ["Fly|Ride"] = 98.43, ["Neon"] = 105, ["Neon|Ride"] = 163.21, ["Neon|Fly|Ride"] = 262.49, ["Mega"] = 735, ["Mega|Ride"] = 1693.85, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://6963387165"] = {name = "Cobra", prices = {["default"] = 7.55, ["Fly"] = 22.32, ["Ride"] = 15.75, ["Fly|Ride"] = 32.64, ["Neon"] = 116.2, ["Neon|Ride"] = 92.95, ["Neon|Fly|Ride"] = 112.24, ["Mega"] = 1130.66, ["Mega|Ride"] = 634.14, ["Mega|Fly|Ride"] = 620.45}},
    ["rbxassetid://3409444171"] = {name = "Safari Egg", prices = {["default"] = 7875}},
    ["rbxassetid://3743740864"] = {name = "Jungle Egg", prices = {["default"] = 3175.95}},
    ["rbxassetid://10321884333"] = {name = "Japan Egg", prices = {["default"] = 19.69}},
    ["rbxassetid://11109117895"] = {name = "Diamond Amazon", prices = {["default"] = 182.44, ["Fly"] = 325.02, ["Ride"] = 295.31, ["Fly|Ride"] = 283.74, ["Neon|Ride"] = 1693.64, ["Neon|Fly|Ride"] = 1693.64}},
    ["rbxassetid://102144672439627"] = {name = "Berry Cool Cube", prices = {["default"] = 13.13, ["Fly"] = 131.29, ["Ride"] = 26.22, ["Fly|Ride"] = 139.44, ["Neon"] = 107.15, ["Neon|Ride"] = 139.39, ["Neon|Fly|Ride"] = 296.44, ["Mega"] = 453.06, ["Mega|Ride"] = 472.5, ["Mega|Fly|Ride"] = 464.77}},
    ["rbxassetid://17183502626"] = {name = "Garden Egg", prices = {["default"] = 10.49}},
    ["rbxassetid://16722909609"] = {name = "Striped Eggy", prices = {["default"] = 7.88, ["Ride"] = 26.25, ["Neon"] = 262.5, ["Neon|Ride"] = 249.38, ["Mega"] = 1050, ["Mega|Fly"] = 844.81, ["Mega|Fly|Ride"] = 846.93}},
    ["rbxassetid://4440866155"] = {name = "Farm Egg", prices = {["default"] = 2304.75}},
    ["rbxassetid://88361277330582"] = {name = "Naughty Mistletroll", prices = {["default"] = 113.27, ["Ride"] = 139.42, ["Fly|Ride"] = 249.38, ["Neon"] = 706.13, ["Neon|Ride"] = 656.13, ["Neon|Fly|Ride"] = 689.11, ["Mega|Fly|Ride"] = 1319.1}},
    ["rbxassetid://12778919221"] = {name = "Yule Log Dog", prices = {["default"] = 79.42, ["Ride"] = 112.88, ["Fly|Ride"] = 362.25, ["Neon"] = 360.94, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 701.8, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://13104112588"] = {name = "Owlbear", prices = {["default"] = 169.45, ["Ride"] = 179.97, ["Fly|Ride"] = 269.62, ["Neon"] = 918.81, ["Neon|Ride"] = 864.94, ["Neon|Fly|Ride"] = 917.84, ["Mega|Fly|Ride"] = 2821.88}},
    ["rbxassetid://11192035130"] = {name = "Undead Jousting Horse", prices = {["default"] = 932.65, ["Fly"] = 2540.77, ["Ride"] = 976.5, ["Fly|Ride"] = 1076.25, ["Neon|Fly|Ride"] = 3412.5, ["Mega|Fly|Ride"] = 17644.48}},
    ["rbxassetid://106575933009346"] = {name = "Fairytale Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://96044273915258"] = {name = "Endangered Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://129993159377616"] = {name = "Peahen", prices = {["default"] = 11.82, ["Ride"] = 22.32, ["Fly|Ride"] = 86.63, ["Neon"] = 113.93, ["Neon|Ride"] = 155.69, ["Neon|Fly|Ride"] = 171.5, ["Mega"] = 929.51, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 544.16}},
    ["rbxassetid://12732812236"] = {name = "Tio De Nadal", prices = {["default"] = 391.12, ["Fly"] = 2100, ["Ride"] = 446.25, ["Fly|Ride"] = 423.48, ["Neon"] = 2498.12, ["Neon|Ride"] = 1575, ["Neon|Fly|Ride"] = 2682.3, ["Mega|Fly|Ride"] = 9881.43}},
    ["rbxassetid://13936755787"] = {name = "Wrapped Doll", prices = {["default"] = 39.37}},
    ["rbxassetid://136441478335419"] = {name = "Emberlight", prices = {["default"] = 8.49, ["Ride"] = 32.8, ["Fly|Ride"] = 128.99, ["Neon"] = 49.49, ["Neon|Ride"] = 155.44, ["Neon|Fly|Ride"] = 493.28, ["Mega"] = 338.29, ["Mega|Ride"] = 418.69, ["Mega|Fly|Ride"] = 458.07}},
    ["rbxassetid://17120184484"] = {name = "Rosy Maple Moth", prices = {["default"] = 4.68, ["Fly"] = 348.53, ["Ride"] = 26.23, ["Fly|Ride"] = 65.63, ["Neon"] = 41.29, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 200.82, ["Mega"] = 269.07, ["Mega|Ride"] = 241.68, ["Mega|Fly|Ride"] = 338.79}},
    ["rbxassetid://15932251755"] = {name = "Royal Desert Egg", prices = {["default"] = 60.35}},
    ["rbxassetid://8143039289"] = {name = "Golden Walrus", prices = {["default"] = 20.96, ["Ride"] = 22.77, ["Fly|Ride"] = 45.94, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 210.66, ["Mega"] = 820.47, ["Mega|Ride"] = 1045.96, ["Mega|Fly|Ride"] = 986.67}},
    ["rbxassetid://12187391973"] = {name = "Firefly", prices = {["default"] = 30.19, ["Fly"] = 26.23, ["Ride"] = 33.59, ["Fly|Ride"] = 59.07, ["Neon"] = 142.92, ["Neon|Fly"] = 141.86, ["Neon|Ride"] = 251.94, ["Neon|Fly|Ride"] = 211.75, ["Mega"] = 988.8, ["Mega|Ride"] = 817.29, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://3743647944"] = {name = "Parrot", prices = {["default"] = 5196.45, ["Fly"] = 12993.75, ["Ride"] = 5512.49, ["Fly|Ride"] = 5075.44, ["Neon|Fly|Ride"] = 9578.63, ["Mega|Fly|Ride"] = 34083.21}},
    ["rbxassetid://128454622445076"] = {name = "Dimension Drifter", prices = {["default"] = 6.18, ["Fly"] = 155.64, ["Ride"] = 24.6, ["Fly|Ride"] = 57.75, ["Neon"] = 23.71, ["Neon|Fly"] = 137.11, ["Neon|Ride"] = 52.45, ["Neon|Fly|Ride"] = 156.18, ["Mega"] = 168.31, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 382.65}},
    ["rbxassetid://15931761708"] = {name = "Desert Egg", prices = {["default"] = 22.29}},
    ["rbxassetid://17747001377"] = {name = "Majestic Pony", prices = {["default"] = 99.75, ["Fly"] = 374.78, ["Ride"] = 91.77, ["Fly|Ride"] = 228.68, ["Neon"] = 417.38, ["Neon|Ride"] = 472.5, ["Neon|Fly|Ride"] = 541.41, ["Mega"] = 2231.25, ["Mega|Fly|Ride"] = 2185.07}},
    ["rbxassetid://94487786469241"] = {name = "Vanilla Penguin", prices = {["default"] = 49.75, ["Fly"] = 157.5, ["Ride"] = 97.13, ["Fly|Ride"] = 211.75, ["Neon"] = 236.02, ["Neon|Ride"] = 196.86, ["Neon|Fly|Ride"] = 353.55, ["Mega"] = 1115.83, ["Mega|Ride"] = 1125.35, ["Mega|Fly|Ride"] = 1105.16}},
    ["rbxassetid://6498256211"] = {name = "Octopus", prices = {["default"] = 21.41, ["Fly"] = 52.74, ["Ride"] = 22.32, ["Fly|Ride"] = 62.2, ["Neon"] = 105.58, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 137.82, ["Mega"] = 590.63, ["Mega|Fly|Ride"] = 620.23}},
    ["rbxassetid://110654583245787"] = {name = "Sea Turtle", prices = {["default"] = 2.61, ["Fly"] = 23.63, ["Ride"] = 28.61, ["Fly|Ride"] = 59.06, ["Neon"] = 19.63, ["Neon|Fly"] = 37.07, ["Neon|Ride"] = 39.37, ["Neon|Fly|Ride"] = 105, ["Mega"] = 133.2, ["Mega|Fly"] = 918.75, ["Mega|Ride"] = 121.76, ["Mega|Fly|Ride"] = 241.77}},
    ["rbxassetid://8596147681"] = {name = "Squid", prices = {["default"] = 9.19, ["Fly"] = 127.05, ["Ride"] = 26.25, ["Fly|Ride"] = 67.46, ["Neon"] = 62.71, ["Neon|Ride"] = 84.69, ["Neon|Fly|Ride"] = 129.55, ["Mega"] = 464.77, ["Mega|Ride"] = 395.79, ["Mega|Fly|Ride"] = 502.56}},
    ["rbxassetid://9226723356"] = {name = "Winged Horse", prices = {["default"] = 10.5, ["Fly"] = 19.69, ["Ride"] = 23.56, ["Fly|Ride"] = 44.56, ["Neon"] = 194.77, ["Neon|Fly"] = 125.97, ["Neon|Ride"] = 91.87, ["Neon|Fly|Ride"] = 120.91, ["Mega|Fly|Ride"] = 528.28}},
    ["rbxassetid://4733386633"] = {name = "Aussie Egg", prices = {["default"] = 199.48}},
    ["rbxassetid://121951206021245"] = {name = "Kiwi Kiwi", prices = {["default"] = 8.49, ["Ride"] = 140.44, ["Fly|Ride"] = 706.13, ["Neon"] = 77.47, ["Neon|Fly|Ride"] = 706.05, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 705.07}},
    ["rbxassetid://9602676771"] = {name = "Diamond Albatross", prices = {["default"] = 128.63, ["Ride"] = 423.47, ["Fly|Ride"] = 210.69, ["Neon|Ride"] = 1412.09}},
    ["rbxassetid://79965389436178"] = {name = "Sushi Penguin", prices = {["default"] = 41.3, ["Fly"] = 148.23, ["Ride"] = 65.49, ["Fly|Ride"] = 164.07, ["Neon"] = 182.07, ["Neon|Ride"] = 312.29, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 787.49, ["Mega|Ride"] = 846.93, ["Mega|Fly|Ride"] = 845.25}},
    ["rbxassetid://126930507653265"] = {name = "Grim Dragon", prices = {["default"] = 616.88, ["Fly"] = 731.07, ["Ride"] = 640.49, ["Fly|Ride"] = 634.87, ["Neon|Ride"] = 2100, ["Neon|Fly|Ride"] = 1627.5, ["Mega|Fly|Ride"] = 9510.48}},
    ["rbxassetid://87328715505907"] = {name = "Silverback Gorilla", prices = {["default"] = 185.98, ["Ride"] = 183.75, ["Fly|Ride"] = 282.68, ["Neon"] = 969.26, ["Neon|Ride"] = 952.59, ["Neon|Fly|Ride"] = 1153.8, ["Mega"] = 8328.39, ["Mega|Fly|Ride"] = 4657}},
    ["rbxassetid://12733311267"] = {name = "Fool Egg", prices = {["default"] = 76.13}},
    ["rbxassetid://139472202653768"] = {name = "Admin Abuse Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://8938702589"] = {name = "Hawk", prices = {["default"] = 6.56, ["Fly"] = 26.25, ["Ride"] = 19.9, ["Fly|Ride"] = 48.57, ["Neon"] = 65.63, ["Neon|Ride"] = 86.82, ["Neon|Fly|Ride"] = 105, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 353.07}},
    ["rbxassetid://8938703243"] = {name = "Fallow Deer", prices = {["default"] = 367.5, ["Fly"] = 672.4, ["Ride"] = 367.96, ["Fly|Ride"] = 376.69, ["Neon|Ride"] = 1443.75, ["Neon|Fly|Ride"] = 1179.94, ["Mega|Fly|Ride"] = 3806.25}},
    ["rbxassetid://4822753124"] = {name = "Diamond Egg", prices = {["default"] = 11.82}},
    ["rbxassetid://114823420678686"] = {name = "Dragonfruit Fox", prices = {["default"] = 37.07, ["Fly"] = 161.51, ["Ride"] = 103.69, ["Fly|Ride"] = 210.69, ["Neon"] = 359.91, ["Neon|Fly"] = 1050, ["Neon|Ride"] = 383.25, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 1115.63, ["Mega|Ride"] = 1693.85, ["Mega|Fly|Ride"] = 1327.1}},
    ["rbxassetid://102844319137806"] = {name = "Pineapple Owl", prices = {["default"] = 119.44, ["Ride"] = 170.63, ["Fly|Ride"] = 208.69, ["Neon|Ride"] = 1004.07, ["Neon|Fly|Ride"] = 799.99}},
    ["rbxassetid://82296650763619"] = {name = "Angus Bull", prices = {["default"] = 6.29, ["Fly"] = 109.22, ["Ride"] = 26.25, ["Fly|Ride"] = 70.22, ["Neon"] = 40.69, ["Neon|Ride"] = 47.25, ["Mega"] = 240.19, ["Mega|Ride"] = 304.44, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://12917347755"] = {name = "Sunrise Duckling", prices = {["default"] = 12.38, ["Fly"] = 23.63, ["Ride"] = 26.25, ["Fly|Ride"] = 99.49, ["Neon"] = 85.31, ["Neon|Ride"] = 124.32, ["Neon|Fly|Ride"] = 202.01, ["Mega"] = 412.13, ["Mega|Ride"] = 557.7, ["Mega|Fly|Ride"] = 621.44}},
    ["rbxassetid://139217275750567"] = {name = "Winter Buck", prices = {["default"] = 8.72, ["Ride"] = 53.4, ["Fly|Ride"] = 144.38, ["Neon"] = 141.86, ["Neon|Ride"] = 144.38, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 315, ["Mega|Ride"] = 418.16, ["Mega|Fly|Ride"] = 704.82}},
    ["rbxassetid://114331718573822"] = {name = "Mochi Meow", prices = {["default"] = 3.68, ["Fly"] = 338.79, ["Ride"] = 43.78, ["Fly|Ride"] = 112.12, ["Neon"] = 13.94, ["Neon|Fly"] = 232.37, ["Neon|Ride"] = 45.74, ["Neon|Fly|Ride"] = 119.11, ["Mega"] = 97.83, ["Mega|Fly"] = 258.33, ["Mega|Ride"] = 125.99, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://112560568221286"] = {name = "Strawberry Penguin", prices = {["default"] = 295.31, ["Fly"] = 422.42, ["Ride"] = 334.69, ["Fly|Ride"] = 351.75, ["Neon|Ride"] = 1603.88, ["Neon|Fly|Ride"] = 1704.94, ["Mega|Fly|Ride"] = 5642.6}},
    ["rbxassetid://116818749091454"] = {name = "Dango Penguins", prices = {["default"] = 37.07, ["Fly"] = 1050, ["Ride"] = 100.23, ["Fly|Ride"] = 211.08, ["Neon"] = 326.17, ["Neon|Ride"] = 291.38, ["Neon|Fly|Ride"] = 422.37, ["Mega"] = 1048.69, ["Mega|Ride"] = 1087.24, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://12480100169"] = {name = "Tree Kangaroo", prices = {["default"] = 65.55, ["Ride"] = 72.33, ["Fly|Ride"] = 130.23, ["Neon"] = 268.89, ["Neon|Ride"] = 190.32, ["Neon|Fly|Ride"] = 282.68, ["Mega"] = 1611.51, ["Mega|Ride"] = 1658, ["Mega|Fly|Ride"] = 1417.42}},
    ["rbxassetid://75106733244906"] = {name = "Golden Hummingbird", prices = {["default"] = 15.9, ["Ride"] = 26.24, ["Fly|Ride"] = 282.68, ["Neon|Ride"] = 590.19, ["Neon|Fly|Ride"] = 480.58, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 1048.69}},
    ["rbxassetid://76354526914534"] = {name = "Frostclaw", prices = {["default"] = 15.44, ["Ride"] = 39.51, ["Fly|Ride"] = 65.63, ["Neon"] = 82.5, ["Neon|Ride"] = 89.25, ["Neon|Fly|Ride"] = 154.45, ["Mega"] = 353.07, ["Mega|Fly"] = 525, ["Mega|Ride"] = 377.39, ["Mega|Fly|Ride"] = 465.61}},
    ["rbxassetid://121712578077668"] = {name = "Blue Whale", prices = {["default"] = 2.24, ["Fly"] = 52.95, ["Ride"] = 18.6, ["Fly|Ride"] = 123.17, ["Neon"] = 10.13, ["Neon|Fly"] = 63.52, ["Neon|Ride"] = 32, ["Neon|Fly|Ride"] = 78.33, ["Mega"] = 103.4, ["Mega|Ride"] = 125.87, ["Mega|Fly|Ride"] = 260.76}},
    ["rbxassetid://76035105070441"] = {name = "Fairy Bat Dragon", prices = {["default"] = 853.13, ["Fly"] = 1015.13, ["Ride"] = 816.01, ["Fly|Ride"] = 761.25, ["Neon"] = 2539.41, ["Neon|Ride"] = 2625, ["Neon|Fly|Ride"] = 1890, ["Mega|Fly|Ride"] = 6562.5}},
    ["rbxassetid://105346917979221"] = {name = "Aurora Fox", prices = {["default"] = 169.37, ["Fly"] = 262.56, ["Ride"] = 189, ["Fly|Ride"] = 235.18, ["Neon|Ride"] = 928.71, ["Neon|Fly|Ride"] = 822.41, ["Mega"] = 10586.47, ["Mega|Ride"] = 5887.17, ["Mega|Fly|Ride"] = 2586.65}},
    ["rbxassetid://120475294381736"] = {name = "Glormy Hound", prices = {["default"] = 66.77, ["Fly"] = 126, ["Ride"] = 85.21, ["Fly|Ride"] = 165.95, ["Neon"] = 291.12, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 406.49, ["Mega"] = 1640.63, ["Mega|Ride"] = 1312.75, ["Mega|Fly|Ride"] = 1039.88}},
    ["rbxassetid://15570696642"] = {name = "Glacier Kitsune", prices = {["default"] = 150.91, ["Fly"] = 312.32, ["Ride"] = 182.44, ["Fly|Ride"] = 191.45, ["Neon"] = 776.96, ["Neon|Ride"] = 697.08, ["Neon|Fly|Ride"] = 888.12, ["Mega"] = 5646.83, ["Mega|Fly|Ride"] = 2362.5}},
    ["rbxassetid://16548792521"] = {name = "Golden Hamster", prices = {["default"] = 19.52, ["Ride"] = 26.25, ["Fly|Ride"] = 64.05, ["Neon"] = 109.06, ["Neon|Ride"] = 127.03, ["Neon|Fly|Ride"] = 305.82, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 774.38}},
    ["rbxassetid://12935498875"] = {name = "Field Mouse", prices = {["default"] = 204.91, ["Ride"] = 231, ["Fly|Ride"] = 301.88, ["Neon"] = 1200.38, ["Neon|Ride"] = 932.57, ["Neon|Fly|Ride"] = 826.88, ["Mega"] = 5244.75, ["Mega|Fly|Ride"] = 3052.07}},
    ["rbxassetid://16548793509"] = {name = "Diamond Hamster", prices = {["default"] = 66.94, ["Fly"] = 105, ["Ride"] = 95.11, ["Fly|Ride"] = 105, ["Neon|Ride"] = 367.32}},
    ["rbxassetid://78823655016197"] = {name = "Jekyll Hydra", prices = {["default"] = 1260, ["Ride"] = 1115.63, ["Fly|Ride"] = 1114.32, ["Neon"] = 13125, ["Neon|Ride"] = 12702.23, ["Neon|Fly|Ride"] = 4763.26, ["Mega"] = 50815.05, ["Mega|Fly|Ride"] = 19761.77}},
    ["rbxassetid://96735424372947"] = {name = "Glormy Dolphin", prices = {["default"] = 6.57, ["Fly"] = 34.84, ["Ride"] = 26.25, ["Fly|Ride"] = 62.34, ["Neon"] = 35.17, ["Neon|Fly"] = 141.86, ["Neon|Ride"] = 51.36, ["Neon|Fly|Ride"] = 141.86, ["Mega"] = 235.2, ["Mega|Fly"] = 278.85, ["Mega|Ride"] = 259.87, ["Mega|Fly|Ride"] = 359.12}},
    ["rbxassetid://16898331554"] = {name = "Princess Capuchin Monkey", prices = {["default"] = 36.33, ["Ride"] = 53.48, ["Fly|Ride"] = 62.75, ["Neon"] = 315, ["Neon|Ride"] = 232.37, ["Neon|Fly|Ride"] = 246.75, ["Mega"] = 706.13, ["Mega|Ride"] = 906.22, ["Mega|Fly|Ride"] = 885.62}},
    ["rbxassetid://4315743450"] = {name = "Queen Bee", prices = {["default"] = 52.74, ["Fly"] = 56.44, ["Ride"] = 61.69, ["Fly|Ride"] = 69.21, ["Neon|Ride"] = 232.24, ["Neon|Fly|Ride"] = 262.5, ["Mega|Fly|Ride"] = 1368.89}},
    ["rbxassetid://5067924789"] = {name = "Monkey King", prices = {["default"] = 2109.9, ["Ride"] = 783.56, ["Fly|Ride"] = 784.88, ["Neon|Fly|Ride"] = 3281.25, ["Mega|Fly|Ride"] = 15750}},
    ["rbxassetid://10284283561"] = {name = "Black-Chested Pheasant", prices = {["default"] = 525, ["Fly"] = 423.48, ["Ride"] = 448.89, ["Fly|Ride"] = 367.42, ["Neon|Ride"] = 1835.48, ["Neon|Fly|Ride"] = 1260, ["Mega|Fly|Ride"] = 7746.15}},
    ["rbxassetid://15504845135"] = {name = "Candy Hare", prices = {["default"] = 86.63, ["Fly"] = 190.58, ["Ride"] = 91.86, ["Fly|Ride"] = 189.56, ["Neon"] = 430.83, ["Neon|Ride"] = 338.73, ["Neon|Fly|Ride"] = 471.19, ["Mega"] = 4202.4, ["Mega|Ride"] = 2090.85, ["Mega|Fly|Ride"] = 1779.75}},
    ["rbxassetid://11758575657"] = {name = "Lunar Moon Bear", prices = {["default"] = 6.48, ["Fly"] = 46.49, ["Ride"] = 20.56, ["Fly|Ride"] = 69.01, ["Neon"] = 74.11, ["Neon|Ride"] = 77.86, ["Neon|Fly|Ride"] = 141.86, ["Mega"] = 695.63, ["Mega|Ride"] = 508.59, ["Mega|Fly|Ride"] = 565.34}},
    ["rbxassetid://10318105392"] = {name = "Green Butterfly", prices = {["default"] = 34.58, ["Fly"] = 42.35, ["Ride"] = 39.79, ["Fly|Ride"] = 83.46, ["Neon"] = 211.72, ["Neon|Fly"] = 282.63, ["Neon|Ride"] = 145.14, ["Neon|Fly|Ride"] = 255.63, ["Mega"] = 2077.69, ["Mega|Ride"] = 1206.87, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://84813815094145"] = {name = "Mermicorn", prices = {["default"] = 845.25, ["Ride"] = 889.41, ["Fly|Ride"] = 853.76, ["Neon|Ride"] = 2939.99, ["Neon|Fly|Ride"] = 2967.45, ["Mega|Fly|Ride"] = 13633.3}},
    ["rbxassetid://4507163112"] = {name = "Christmas Egg", prices = {["default"] = 708.75}},
    ["rbxassetid://14689005829"] = {name = "Blazing Lion", prices = {["default"] = 3954.06, ["Ride"] = 4298.38, ["Fly|Ride"] = 3937.5, ["Neon|Ride"] = 30338.22, ["Neon|Fly|Ride"] = 22579.28, ["Mega|Fly|Ride"] = 90338.57}},
    ["rbxassetid://123647431892215"] = {name = "Hero Gibbon", prices = {["default"] = 139.12, ["Fly"] = 210.71, ["Ride"] = 464.7, ["Fly|Ride"] = 380.07, ["Neon"] = 851.82, ["Neon|Ride"] = 1129.46, ["Neon|Fly|Ride"] = 851.82, ["Mega"] = 6351.9, ["Mega|Fly|Ride"] = 3317.81}},
    ["rbxassetid://106457467498193"] = {name = "Scorching Kaijunior", prices = {["default"] = 65.39, ["Ride"] = 121.93, ["Fly|Ride"] = 157.5, ["Neon"] = 988.67, ["Neon|Ride"] = 368.39, ["Neon|Fly|Ride"] = 395.95, ["Mega|Ride"] = 2115.19, ["Mega|Fly|Ride"] = 3098.69}},
    ["rbxassetid://10926054030"] = {name = "Chimera", prices = {["default"] = 9.18, ["Fly"] = 46.49, ["Ride"] = 24.94, ["Fly|Ride"] = 57.7, ["Neon"] = 49.88, ["Neon|Fly"] = 328.13, ["Neon|Ride"] = 106.6, ["Neon|Fly|Ride"] = 145.95, ["Mega"] = 565.34, ["Mega|Ride"] = 565.34, ["Mega|Fly|Ride"] = 620.45}},
    ["rbxassetid://9490242683"] = {name = "Golden King Penguin", prices = {["default"] = 15.75, ["Fly"] = 32.83, ["Ride"] = 27.57, ["Fly|Ride"] = 52.5, ["Neon"] = 131.25, ["Neon|Ride"] = 186.38, ["Neon|Fly|Ride"] = 282.63, ["Mega"] = 1312.5, ["Mega|Ride"] = 677.55, ["Mega|Fly|Ride"] = 655.32}},
    ["rbxassetid://17119623510"] = {name = "Mushroom Friend", prices = {["default"] = 12.13, ["Fly"] = 38.13, ["Ride"] = 27.54, ["Fly|Ride"] = 104.81, ["Neon"] = 84.68, ["Neon|Ride"] = 108.57, ["Neon|Fly|Ride"] = 157.35, ["Mega|Ride"] = 439.36, ["Mega|Fly|Ride"] = 439.36}},
    ["rbxassetid://17174656536"] = {name = "Golden Tortoise Beetle", prices = {["default"] = 2.61, ["Ride"] = 19.69, ["Fly|Ride"] = 70.95, ["Neon"] = 19.67, ["Neon|Fly"] = 155.69, ["Neon|Ride"] = 40.46, ["Neon|Fly|Ride"] = 155.81, ["Mega"] = 210, ["Mega|Fly|Ride"] = 330.75}},
    ["rbxassetid://84310117840681"] = {name = "Super Saru", prices = {["default"] = 19.88, ["Ride"] = 28.7, ["Fly|Ride"] = 96.46, ["Neon"] = 131.28, ["Neon|Ride"] = 293.07, ["Neon|Fly|Ride"] = 349.11, ["Mega"] = 590.63, ["Mega|Ride"] = 745.31, ["Mega|Fly|Ride"] = 734.71}},
    ["rbxassetid://77177643028234"] = {name = "Phantom Dragon", prices = {["default"] = 189, ["Fly"] = 236.25, ["Ride"] = 211.32, ["Fly|Ride"] = 269.06, ["Neon"] = 993.97, ["Neon|Fly"] = 909.28, ["Neon|Ride"] = 681.19, ["Neon|Fly|Ride"] = 879.82, ["Mega"] = 5646.83, ["Mega|Ride"] = 4234.6, ["Mega|Fly|Ride"] = 2759.91}},
    ["rbxassetid://6245080265"] = {name = "Metal Ox", prices = {["default"] = 2.43, ["Fly"] = 14.33, ["Ride"] = 13.12, ["Fly|Ride"] = 34.88, ["Neon"] = 13.11, ["Neon|Fly"] = 63.52, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 69.24, ["Mega"] = 157.5, ["Mega|Ride"] = 212.64, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://3181728194"] = {name = "Unicorn", prices = {["default"] = 34.12, ["Fly"] = 102.25, ["Ride"] = 56.44, ["Fly|Ride"] = 114.45, ["Neon"] = 175.72, ["Neon|Fly"] = 211.72, ["Neon|Ride"] = 157.35, ["Neon|Fly|Ride"] = 221.81, ["Mega"] = 566.1, ["Mega|Fly"] = 1270.4, ["Mega|Ride"] = 523.69, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://4708551322"] = {name = "Turtle", prices = {["default"] = 815.07, ["Ride"] = 761.25, ["Fly|Ride"] = 715.32, ["Neon|Ride"] = 1786.32, ["Neon|Fly|Ride"] = 1470, ["Mega|Fly|Ride"] = 3543.75}},
    ["rbxassetid://5721844281"] = {name = "T-Rex", prices = {["default"] = 18.94, ["Fly"] = 70.95, ["Ride"] = 29.03, ["Fly|Ride"] = 69.55, ["Neon"] = 173.61, ["Neon|Fly"] = 464.71, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 1575, ["Mega|Fly|Ride"] = 643.1}},
    ["rbxassetid://16127039676"] = {name = "Midnight Dragon", prices = {["default"] = 240.19, ["Fly"] = 249.38, ["Ride"] = 203.42, ["Fly|Ride"] = 249.38, ["Neon"] = 1412.09, ["Neon|Fly|Ride"] = 1022.44}},
    ["rbxassetid://7734925172"] = {name = "Halloween White Ghost Dragon", prices = {["default"] = 123.44, ["Fly"] = 116.81, ["Ride"] = 124.69, ["Fly|Ride"] = 124.68, ["Neon"] = 630.03, ["Neon|Fly"] = 643.59, ["Neon|Ride"] = 523.98, ["Neon|Fly|Ride"] = 505.32, ["Mega|Fly|Ride"] = 1942.5}},
    ["rbxassetid://18508016126"] = {name = "Bush Elephant", prices = {["default"] = 524.46, ["Fly"] = 650.02, ["Ride"] = 548.63, ["Fly|Ride"] = 748.13, ["Neon"] = 2062.01, ["Neon|Fly|Ride"] = 1969.91, ["Mega|Fly|Ride"] = 9294.91}},
    ["rbxassetid://78218981883168"] = {name = "Coconut Friend", prices = {["default"] = 15.74, ["Fly"] = 85.98, ["Ride"] = 48.7, ["Neon"] = 75.17, ["Neon|Fly"] = 278.83, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 163.02, ["Mega"] = 224.42, ["Mega|Ride"] = 282.68, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://4184878050"] = {name = "Evil Unicorn", prices = {["default"] = 3478.13, ["Fly"] = 3939.31, ["Ride"] = 4068.75, ["Fly|Ride"] = 3255, ["Neon"] = 14716.1, ["Neon|Fly|Ride"] = 5143.69, ["Mega|Fly|Ride"] = 25402.13}},
    ["rbxassetid://103896000727935"] = {name = "Aestus", prices = {["default"] = 69.47, ["Fly"] = 113.48, ["Ride"] = 78.75, ["Fly|Ride"] = 130.23, ["Neon"] = 394.78, ["Neon|Fly"] = 418.25, ["Neon|Ride"] = 348.54, ["Neon|Fly|Ride"] = 434.56, ["Mega|Fly|Ride"] = 1246.88}},
    ["rbxassetid://9922229151"] = {name = "Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 20.9, ["Fly|Ride"] = 32.83, ["Neon"] = 10.6, ["Neon|Fly"] = 45.25, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 79.42, ["Mega"] = 98.44, ["Mega|Fly"] = 452.82, ["Mega|Ride"] = 152.57, ["Mega|Fly|Ride"] = 197.03}},
    ["rbxassetid://82820245821381"] = {name = "Temple Friend", prices = {["default"] = 2.63, ["Ride"] = 28.61, ["Fly|Ride"] = 147.17, ["Neon"] = 16.96, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 292.71, ["Mega"] = 122.05, ["Mega|Ride"] = 179.99, ["Mega|Fly|Ride"] = 316.56}},
    ["rbxassetid://6404812861"] = {name = "Diamond Ladybug", prices = {["default"] = 33.7, ["Fly"] = 40.32, ["Ride"] = 32.82, ["Fly|Ride"] = 49.01, ["Neon|Ride"] = 236.07, ["Neon|Fly|Ride"] = 210, ["Mega|Fly|Ride"] = 985.62}},
    ["rbxassetid://107535752953647"] = {name = "Strawberry Tortle", prices = {["default"] = 451.5, ["Fly"] = 707.44, ["Ride"] = 656.25, ["Fly|Ride"] = 696.94, ["Neon"] = 2117.05, ["Neon|Ride"] = 3175.56, ["Neon|Fly|Ride"] = 2963.87, ["Mega"] = 16233.3, ["Mega|Fly|Ride"] = 8467.07}},
    ["rbxassetid://95844539868957"] = {name = "Amethyst Penguin", prices = {["default"] = 3543.75, ["Ride"] = 4370.1, ["Fly|Ride"] = 4003.13}},
    ["rbxassetid://6240249282"] = {name = "Guardian Lion", prices = {["default"] = 15.75, ["Fly"] = 25.43, ["Ride"] = 24.36, ["Fly|Ride"] = 44.51, ["Neon"] = 452.12, ["Neon|Ride"] = 139.2, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 617.22, ["Mega|Ride"] = 2035.6, ["Mega|Fly|Ride"] = 604.19}},
    ["rbxassetid://11496077150"] = {name = "Ice Moth Dragon", prices = {["default"] = 11.87, ["Fly"] = 39.38, ["Ride"] = 20.97, ["Fly|Ride"] = 70.14, ["Neon"] = 92.51, ["Neon|Fly"] = 169.37, ["Neon|Ride"] = 91.87, ["Neon|Fly|Ride"] = 141.88, ["Mega"] = 420.74, ["Mega|Ride"] = 419.24, ["Mega|Fly|Ride"] = 402.03}},
    ["rbxassetid://5862774166"] = {name = "Skele-Rex", prices = {["default"] = 32.82, ["Fly"] = 62.98, ["Ride"] = 43.18, ["Fly|Ride"] = 65.58, ["Neon"] = 196.88, ["Neon|Ride"] = 249.38, ["Neon|Fly|Ride"] = 257.88, ["Mega|Fly|Ride"] = 824.75}},
    ["rbxassetid://11773429123"] = {name = "Nessie", prices = {["default"] = 193.2, ["Ride"] = 183.75, ["Fly|Ride"] = 233.4, ["Neon"] = 819.31, ["Neon|Ride"] = 918.75, ["Neon|Fly|Ride"] = 776.96, ["Mega"] = 10586.47, ["Mega|Fly|Ride"] = 3148.69}},
    ["rbxassetid://121782270350526"] = {name = "Dark Choccybunny", prices = {["default"] = 3.93, ["Ride"] = 25.43, ["Neon"] = 15.89, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 57.18, ["Mega"] = 110.59, ["Mega|Ride"] = 148.18, ["Mega|Fly|Ride"] = 327.48}},
    ["rbxassetid://129591977577854"] = {name = "Ballet Swan", prices = {["default"] = 162.65, ["Fly"] = 239.28, ["Ride"] = 163.36, ["Fly|Ride"] = 255.94, ["Neon"] = 685.93, ["Neon|Ride"] = 711.38, ["Neon|Fly|Ride"] = 770.61, ["Mega"] = 3484.02, ["Mega|Ride"] = 3243.71, ["Mega|Fly|Ride"] = 2493.74}},
    ["rbxassetid://9669227320"] = {name = "Zodiac Minion Chick", prices = {["default"] = 2.63, ["Fly"] = 19.79, ["Ride"] = 13.11, ["Fly|Ride"] = 40.68, ["Neon"] = 11.81, ["Neon|Fly"] = 70.94, ["Neon|Ride"] = 32.83, ["Neon|Fly|Ride"] = 99.52, ["Mega"] = 209.61, ["Mega|Ride"] = 254.09, ["Mega|Fly|Ride"] = 275.62}},
    ["rbxassetid://13462536955"] = {name = "Caelum Cervi", prices = {["default"] = 250.89, ["Fly"] = 322.22, ["Ride"] = 220.74, ["Fly|Ride"] = 220.5, ["Neon"] = 1549.82, ["Neon|Fly|Ride"] = 1302, ["Mega"] = 10586.47, ["Mega|Fly|Ride"] = 4264.79}},
    ["rbxassetid://10137833794"] = {name = "Green-Chested Pheasant", prices = {["default"] = 6.98, ["Fly"] = 28.61, ["Ride"] = 22.88, ["Fly|Ride"] = 67.76, ["Neon"] = 52.5, ["Neon|Fly"] = 295.1, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 156.7, ["Mega|Ride"] = 592.86, ["Mega|Fly|Ride"] = 507.11}},
    ["rbxassetid://16994954002"] = {name = "Brachiosaurus", prices = {["default"] = 2.1, ["Ride"] = 15.74, ["Fly|Ride"] = 52.5, ["Neon"] = 8.69, ["Neon|Fly"] = 170.63, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 111.57, ["Mega"] = 82.59, ["Mega|Fly"] = 423.48, ["Mega|Ride"] = 98.42, ["Mega|Fly|Ride"] = 150.91}},
    ["rbxassetid://121938982134212"] = {name = "Gecko Ducky", prices = {["default"] = 2.1, ["Ride"] = 42.36, ["Neon"] = 3.26, ["Mega"] = 23.3, ["Mega|Ride"] = 104.82, ["Mega|Fly|Ride"] = 133.41}},
    ["rbxassetid://17649624018"] = {name = "Kid Goat", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 55.71, ["Fly|Ride"] = 141.88, ["Neon"] = 4.67, ["Neon|Ride"] = 43.32, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 57.73, ["Mega|Fly"] = 154915.63, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 141.75}},
    ["rbxassetid://4440867127"] = {name = "Chicken", prices = {["default"] = 53.44, ["Fly"] = 105.89, ["Ride"] = 77.96, ["Fly|Ride"] = 152.25, ["Neon"] = 281.58, ["Neon|Ride"] = 223.12, ["Neon|Fly|Ride"] = 328.13, ["Mega|Ride"] = 1246.88, ["Mega|Fly|Ride"] = 1135.32}},
    ["rbxassetid://5721844165"] = {name = "Tasmanian Tiger", prices = {["default"] = 2.1, ["Fly"] = 45.82, ["Ride"] = 24.36, ["Fly|Ride"] = 40.24, ["Neon"] = 8.49, ["Neon|Ride"] = 19.62, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 129.94, ["Mega|Ride"] = 103.69, ["Mega|Fly|Ride"] = 257.25}},
    ["rbxassetid://14146063876"] = {name = "Cockroach", prices = {["default"] = 9.09, ["Ride"] = 76.27, ["Fly|Ride"] = 211.75, ["Neon"] = 57.32, ["Neon|Ride"] = 122.07, ["Mega"] = 350.42, ["Mega|Ride"] = 412.89, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://135555287601448"] = {name = "Rubber Ducky", prices = {["default"] = 2.1, ["Fly|Ride"] = 84.71, ["Neon"] = 2.1, ["Neon|Ride"] = 30.9, ["Neon|Fly|Ride"] = 240.33, ["Mega"] = 15.61, ["Mega|Ride"] = 59.06, ["Mega|Fly|Ride"] = 170.07}},
    ["rbxassetid://9664487060"] = {name = "Ant", prices = {["default"] = 2.05, ["Fly"] = 15.26, ["Ride"] = 15.85, ["Neon"] = 2.1, ["Neon|Fly"] = 14.44, ["Neon|Ride"] = 11.17, ["Neon|Fly|Ride"] = 65.61, ["Mega"] = 7.87, ["Mega|Fly"] = 41.3, ["Mega|Ride"] = 19.69, ["Mega|Fly|Ride"] = 52.5}},
    ["rbxassetid://3293758505"] = {name = "Otter", prices = {["default"] = 2.05, ["Fly"] = 21.19, ["Ride"] = 11.82, ["Fly|Ride"] = 41.3, ["Neon"] = 2.1, ["Neon|Fly"] = 39.35, ["Neon|Ride"] = 12.94, ["Neon|Fly|Ride"] = 39.27, ["Mega"] = 19.09, ["Mega|Fly"] = 70.88, ["Mega|Ride"] = 30.18, ["Mega|Fly|Ride"] = 117.9}},
    ["rbxassetid://79698905581979"] = {name = "Ms. Muffet", prices = {["default"] = 2.1, ["Ride"] = 14.44, ["Neon"] = 2.1, ["Neon|Ride"] = 27.54, ["Neon|Fly|Ride"] = 99.52, ["Mega"] = 11.82, ["Mega|Fly"] = 84.71, ["Mega|Ride"] = 73.5, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://13620861015"] = {name = "Flying Fish", prices = {["default"] = 2.1, ["Fly"] = 31.78, ["Ride"] = 13.99, ["Fly|Ride"] = 107.63, ["Neon"] = 6.38, ["Neon|Ride"] = 48.56, ["Neon|Fly|Ride"] = 70.39, ["Mega"] = 15.75, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 107.63}},
    ["rbxassetid://100439668574210"] = {name = "Jiggly Jerboa", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Fly|Ride"] = 140.63, ["Mega"] = 12.74, ["Mega|Ride"] = 86.63, ["Mega|Fly|Ride"] = 211.75}},
    ["rbxassetid://14815828879"] = {name = "Ghost", prices = {["default"] = 2.05, ["Fly"] = 21, ["Ride"] = 23.3, ["Fly|Ride"] = 44.61, ["Neon"] = 3.93, ["Neon|Fly"] = 37.96, ["Neon|Ride"] = 20.88, ["Neon|Fly|Ride"] = 66.94, ["Mega"] = 48.57, ["Mega|Fly"] = 82.29, ["Mega|Ride"] = 45.93, ["Mega|Fly|Ride"] = 98.44}},
    ["rbxassetid://140565380261180"] = {name = "Galapagos Sea Lion", prices = {["default"] = 2.05, ["Neon"] = 2.1, ["Neon|Fly"] = 19.69, ["Neon|Ride"] = 15.74, ["Neon|Fly|Ride"] = 310.21, ["Mega"] = 11.31, ["Mega|Ride"] = 37.07, ["Mega|Fly|Ride"] = 282.68}},
    ["rbxassetid://14146188240"] = {name = "Bluebottle Fly", prices = {["default"] = 2.1, ["Ride"] = 140.44, ["Fly|Ride"] = 281.61, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 140.44, ["Mega|Ride"] = 169.4, ["Mega|Fly|Ride"] = 211.75}},
    ["rbxassetid://15930540035"] = {name = "Sandfish", prices = {["default"] = 4.66, ["Ride"] = 56.39, ["Neon"] = 15.94, ["Neon|Ride"] = 31.77, ["Mega"] = 70.88}},
    ["rbxassetid://74774507671765"] = {name = "Island Tarsier", prices = {["default"] = 2.1, ["Ride"] = 28.61, ["Neon"] = 6.36, ["Neon|Fly"] = 49.77, ["Neon|Ride"] = 34.05, ["Mega"] = 28.61, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 280.88}},
    ["rbxassetid://9678196095"] = {name = "Mouse", prices = {["default"] = 2.1, ["Fly"] = 15.64, ["Ride"] = 15.9, ["Neon"] = 2.1, ["Neon|Fly"] = 31.4, ["Neon|Ride"] = 15.68, ["Neon|Fly|Ride"] = 28.6, ["Mega"] = 11.82, ["Mega|Fly"] = 52.91, ["Mega|Ride"] = 18.38, ["Mega|Fly|Ride"] = 62.91}},
    ["rbxassetid://100695038890951"] = {name = "Basic Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13104111122"] = {name = "Piranha", prices = {["default"] = 3.93, ["Fly"] = 72.19, ["Ride"] = 218.19, ["Neon"] = 77.46, ["Neon|Ride"] = 57.18, ["Neon|Fly|Ride"] = 77.86, ["Mega"] = 157.5, ["Mega|Ride"] = 487.99}},
    ["rbxassetid://110856597065248"] = {name = "Bakeneko", prices = {["default"] = 2.1, ["Ride"] = 23.46, ["Fly|Ride"] = 55.37, ["Neon"] = 4.36, ["Neon|Ride"] = 41.29, ["Mega"] = 32.81, ["Mega|Ride"] = 35.44, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://128979941112615"] = {name = "Dirty Ducky", prices = {["default"] = 4.99, ["Ride"] = 59.07, ["Neon"] = 7.87, ["Neon|Fly|Ride"] = 141.88, ["Mega"] = 65.63, ["Mega|Ride"] = 127.05, ["Mega|Fly|Ride"] = 334.5}},
    ["rbxassetid://12479656052"] = {name = "Maleo Bird", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 22.1, ["Fly|Ride"] = 192.69, ["Neon"] = 8.81, ["Neon|Fly"] = 91.8, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 211.72, ["Mega"] = 42.36, ["Mega|Fly|Ride"] = 423.48}},
    ["rbxassetid://3200646599"] = {name = "Cat", prices = {["default"] = 2.05, ["Fly"] = 15.9, ["Ride"] = 12.16, ["Neon"] = 2.1, ["Neon|Fly"] = 12.13, ["Neon|Ride"] = 10.5, ["Neon|Fly|Ride"] = 26.25, ["Mega"] = 11.82, ["Mega|Fly"] = 23.3, ["Mega|Ride"] = 17.07, ["Mega|Fly|Ride"] = 42}},
    ["rbxassetid://12479810452"] = {name = "Bali Starling", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 27.57, ["Fly|Ride"] = 40.69, ["Neon"] = 9.08, ["Neon|Ride"] = 105.88, ["Mega"] = 124.34, ["Mega|Ride"] = 70.88, ["Mega|Fly|Ride"] = 197.98}},
    ["rbxassetid://9982819219"] = {name = "Dugong", prices = {["default"] = 2.1, ["Fly"] = 112.88, ["Ride"] = 70.95, ["Neon"] = 73.5, ["Neon|Ride"] = 91.23, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 276.46, ["Mega|Ride"] = 284.02, ["Mega|Fly|Ride"] = 521.73}},
    ["rbxassetid://3181727229"] = {name = "Buffalo", prices = {["default"] = 2.05, ["Fly"] = 14.26, ["Ride"] = 10.59, ["Fly|Ride"] = 72, ["Neon"] = 2.1, ["Neon|Ride"] = 12.37, ["Neon|Fly|Ride"] = 42, ["Mega"] = 21, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 40.69, ["Mega|Fly|Ride"] = 72.17}},
    ["rbxassetid://99694153348188"] = {name = "Urchin", prices = {["default"] = 2.63, ["Ride"] = 31.5, ["Neon"] = 5.77, ["Neon|Fly"] = 78.35, ["Neon|Ride"] = 19.59, ["Neon|Fly|Ride"] = 105, ["Mega"] = 27.2, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://84089584046947"] = {name = "Blue Butterfly", prices = {["default"] = 2.63, ["Ride"] = 28.88, ["Fly|Ride"] = 131.25, ["Neon"] = 5.92, ["Neon|Fly"] = 75.17, ["Neon|Fly|Ride"] = 310.21, ["Mega"] = 22.32, ["Mega|Ride"] = 43.32, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://124485808787576"] = {name = "Tegu", prices = {["default"] = 2.1, ["Ride"] = 15.89, ["Fly|Ride"] = 33.89, ["Neon"] = 2.1, ["Neon|Fly"] = 40.69, ["Neon|Ride"] = 26.17, ["Neon|Fly|Ride"] = 3150, ["Mega"] = 10.32, ["Mega|Fly"] = 42.36, ["Mega|Ride"] = 55.06, ["Mega|Fly|Ride"] = 57.19}},
    ["rbxassetid://8938703774"] = {name = "Bullfrog", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 12.71, ["Fly|Ride"] = 78.33, ["Neon"] = 7.87, ["Neon|Fly"] = 42.36, ["Neon|Ride"] = 15.89, ["Neon|Fly|Ride"] = 91.04, ["Mega"] = 127.02, ["Mega|Fly"] = 75.17, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 141.88}},
    ["rbxassetid://102746202827395"] = {name = "Hopbop", prices = {["default"] = 2.1, ["Ride"] = 14.69, ["Neon"] = 5.5, ["Neon|Ride"] = 34.88, ["Mega"] = 28.86, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 185.92}},
    ["rbxassetid://6498255997"] = {name = "Stingray", prices = {["default"] = 2.1, ["Fly"] = 15.68, ["Ride"] = 12.92, ["Fly|Ride"] = 46.49, ["Neon"] = 4.77, ["Neon|Fly"] = 70.94, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 61.41, ["Mega|Fly"] = 113.29, ["Mega|Ride"] = 85.3, ["Mega|Fly|Ride"] = 81.03}},
    ["rbxassetid://13104106555"] = {name = "Mosquito", prices = {["default"] = 5.03, ["Ride"] = 112.24, ["Neon"] = 54.6, ["Mega"] = 296.63, ["Mega|Ride"] = 367.37, ["Mega|Fly|Ride"] = 1164.52}},
    ["rbxassetid://5721843483"] = {name = "Ground Sloth", prices = {["default"] = 2.1, ["Fly"] = 15.9, ["Ride"] = 11.82, ["Fly|Ride"] = 56.44, ["Neon"] = 4.25, ["Neon|Fly"] = 82.58, ["Neon|Ride"] = 18.52, ["Neon|Fly|Ride"] = 139.72, ["Mega"] = 141.75, ["Mega|Ride"] = 113.6, ["Mega|Fly|Ride"] = 282.68}},
    ["rbxassetid://4506925908"] = {name = "Robin", prices = {["default"] = 3.83, ["Fly"] = 27.9, ["Ride"] = 14.43, ["Fly|Ride"] = 42.36, ["Neon"] = 57.18, ["Neon|Fly"] = 23.25, ["Neon|Ride"] = 27.54, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 161.44, ["Mega|Ride"] = 273, ["Mega|Fly|Ride"] = 194.24}},
    ["rbxassetid://10382786163"] = {name = "Sado Mole", prices = {["default"] = 2.1, ["Fly"] = 80.07, ["Ride"] = 65.63, ["Neon"] = 39.01, ["Neon|Fly"] = 184.21, ["Mega"] = 282.68, ["Mega|Ride"] = 141.88}},
    ["rbxassetid://14471275373"] = {name = "Ash Zebra", prices = {["default"] = 14.21, ["Neon"] = 155.69, ["Mega|Ride"] = 345.14, ["Mega|Fly|Ride"] = 421.36}},
    ["rbxassetid://15923574361"] = {name = "Armadillo", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Neon"] = 13.01, ["Mega"] = 300.67, ["Mega|Ride"] = 367.37, ["Mega|Fly|Ride"] = 563.21}},
    ["rbxassetid://15921927876"] = {name = "Coyote", prices = {["default"] = 5.25, ["Fly"] = 17.45, ["Ride"] = 61.42, ["Neon"] = 57.18, ["Neon|Ride"] = 49.77, ["Neon|Fly|Ride"] = 139.42, ["Mega"] = 223.78, ["Mega|Ride"] = 170.62, ["Mega|Fly|Ride"] = 305.82}},
    ["rbxassetid://74353184935672"] = {name = "Sheepdog Ducky", prices = {["default"] = 2.1, ["Ride"] = 42.36, ["Neon"] = 2.63, ["Neon|Ride"] = 34.13, ["Mega"] = 14.33, ["Mega|Fly"] = 141.88, ["Mega|Ride"] = 82.59, ["Mega|Fly|Ride"] = 141.88}},
    ["rbxassetid://4748889845"] = {name = "Easter 2020 Egg", prices = {["default"] = 52.49}},
    ["rbxassetid://4752655872"] = {name = "Chick", prices = {["default"] = 3.92, ["Fly"] = 18.38, ["Ride"] = 21.34, ["Fly|Ride"] = 42, ["Neon"] = 19.69, ["Neon|Ride"] = 38.12, ["Neon|Fly|Ride"] = 89.25, ["Mega"] = 467.88, ["Mega|Ride"] = 243.5, ["Mega|Fly|Ride"] = 309.12}},
    ["rbxassetid://17174085645"] = {name = "Garden Snake", prices = {["default"] = 2.1, ["Fly"] = 15.9, ["Ride"] = 15.9, ["Fly|Ride"] = 42, ["Neon"] = 2.49, ["Neon|Ride"] = 39.16, ["Neon|Fly|Ride"] = 77.86, ["Mega"] = 21.2, ["Mega|Ride"] = 60.38, ["Mega|Fly|Ride"] = 126}},
    ["rbxassetid://17661844380"] = {name = "Show Pony", prices = {["default"] = 2.1, ["Ride"] = 31.38, ["Fly|Ride"] = 387.97, ["Neon"] = 4.73, ["Neon|Ride"] = 30.72, ["Mega"] = 33.89, ["Mega|Ride"] = 42.34, ["Mega|Fly|Ride"] = 116.45}},
    ["rbxassetid://8077196440"] = {name = "Walrus", prices = {["default"] = 2.1, ["Fly"] = 45.94, ["Ride"] = 14.38, ["Neon"] = 9.19, ["Neon|Ride"] = 17.45, ["Neon|Fly|Ride"] = 57.18, ["Mega"] = 105.89, ["Mega|Ride"] = 98.44, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://13104118499"] = {name = "Liger", prices = {["default"] = 7.07, ["Ride"] = 23.25, ["Neon"] = 141.86, ["Neon|Fly|Ride"] = 161.51, ["Mega"] = 261.19, ["Mega|Ride"] = 282.68}},
    ["rbxassetid://120937667166493"] = {name = "Aye Aye", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 35.44, ["Mega"] = 11.79, ["Mega|Fly"] = 118.13, ["Mega|Ride"] = 35.44, ["Mega|Fly|Ride"] = 132.56}},
    ["rbxassetid://3199974297"] = {name = "Cracked Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15348350458"] = {name = "Beluga Whale", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 15.09, ["Fly|Ride"] = 57.19, ["Neon"] = 3.97, ["Neon|Fly"] = 29.29, ["Neon|Ride"] = 24.52, ["Neon|Fly|Ride"] = 66.15, ["Mega"] = 35.43, ["Mega|Ride"] = 35.44, ["Mega|Fly|Ride"] = 91.88}},
    ["rbxassetid://7126719464"] = {name = "Wolpertinger", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 15.84, ["Fly|Ride"] = 42.35, ["Neon"] = 6.25, ["Neon|Fly"] = 19.69, ["Neon|Ride"] = 21.25, ["Neon|Fly|Ride"] = 45.1, ["Mega"] = 67.77, ["Mega|Ride"] = 68.25, ["Mega|Fly|Ride"] = 133.44}},
    ["rbxassetid://125112456358906"] = {name = "Frankenfeline", prices = {["default"] = 2.1, ["Fly"] = 95.82, ["Ride"] = 105.76, ["Neon"] = 3.93, ["Neon|Ride"] = 19.67, ["Neon|Fly|Ride"] = 65.62, ["Mega"] = 18.45, ["Mega|Fly"] = 42.36, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 104.74}},
    ["rbxassetid://80556114592490"] = {name = "Japanese Snow Fairy", prices = {["default"] = 2.1, ["Ride"] = 39.38, ["Fly|Ride"] = 28.61, ["Neon"] = 3.78, ["Neon|Fly"] = 131.24, ["Neon|Ride"] = 70.94, ["Neon|Fly|Ride"] = 127.05, ["Mega"] = 14.44, ["Mega|Fly"] = 72, ["Mega|Ride"] = 37.51, ["Mega|Fly|Ride"] = 154.88}},
    ["rbxassetid://124671555129102"] = {name = "Ratatoskr", prices = {["default"] = 2.1, ["Fly"] = 19.62, ["Ride"] = 19.07, ["Fly|Ride"] = 31.49, ["Neon"] = 2.63, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 23.3, ["Neon|Fly|Ride"] = 531.4, ["Mega"] = 20.87, ["Mega|Ride"] = 40.69, ["Mega|Fly|Ride"] = 86.63}},
    ["rbxassetid://116184296449988"] = {name = "Pinkypillar", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 16.94, ["Mega|Fly"] = 52.5, ["Mega|Ride"] = 253.03}},
    ["rbxassetid://74353532164157"] = {name = "Red Panda Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Fly"] = 63.52, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 420, ["Mega"] = 21, ["Mega|Ride"] = 262.49}},
    ["rbxassetid://4708551264"] = {name = "Bandicoot", prices = {["default"] = 2.1, ["Fly"] = 22.5, ["Ride"] = 12.86, ["Fly|Ride"] = 84.71, ["Neon"] = 3.92, ["Neon|Ride"] = 20.9, ["Neon|Fly|Ride"] = 46.49, ["Mega"] = 28.61, ["Mega|Fly"] = 48.7, ["Mega|Ride"] = 39.35, ["Mega|Fly|Ride"] = 119.65}},
    ["rbxassetid://12480314681"] = {name = "Malaysian Tapir", prices = {["default"] = 4.85, ["Ride"] = 59.07, ["Neon"] = 84.96, ["Mega"] = 393.1, ["Mega|Ride"] = 460.04, ["Mega|Fly|Ride"] = 607.68}},
    ["rbxassetid://17482380743"] = {name = "Classic Teapot", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 54.01, ["Fly|Ride"] = 196.88, ["Neon"] = 42.36, ["Mega"] = 353.6, ["Mega|Ride"] = 341.92, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://14146142724"] = {name = "Mongoose", prices = {["default"] = 2.41, ["Ride"] = 19.69, ["Fly|Ride"] = 423.47, ["Neon"] = 52.5, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 74.82, ["Mega"] = 220.21, ["Mega|Ride"] = 155.65, ["Mega|Fly|Ride"] = 418.69}},
    ["rbxassetid://3181727351"] = {name = "Dog", prices = {["default"] = 2.05, ["Fly"] = 15.75, ["Ride"] = 8.93, ["Fly|Ride"] = 24.93, ["Neon"] = 2.1, ["Neon|Fly"] = 15.88, ["Neon|Ride"] = 11.64, ["Neon|Fly|Ride"] = 26.19, ["Mega"] = 10.4, ["Mega|Fly"] = 24.5, ["Mega|Ride"] = 15.73, ["Mega|Fly|Ride"] = 44.51}},
    ["rbxassetid://14267322852"] = {name = "Angelfish", prices = {["default"] = 2.1, ["Ride"] = 55.13, ["Neon"] = 10.66, ["Neon|Fly"] = 141.86, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 92.11, ["Mega|Ride"] = 155.71}},
    ["rbxassetid://110130591707207"] = {name = "California Condor", prices = {["default"] = 2.1, ["Fly"] = 15.9, ["Ride"] = 31.49, ["Neon"] = 2.1, ["Neon|Fly"] = 22.1, ["Neon|Ride"] = 31.77, ["Neon|Fly|Ride"] = 78.94, ["Mega"] = 11.79, ["Mega|Ride"] = 45.53, ["Mega|Fly|Ride"] = 203.9}},
    ["rbxassetid://123567499475377"] = {name = "Forest Sprite", prices = {["default"] = 2.1, ["Ride"] = 57.19, ["Neon"] = 2.1, ["Neon|Fly"] = 60.9, ["Mega"] = 13.94, ["Mega|Ride"] = 49.97, ["Mega|Fly|Ride"] = 211.75}},
    ["rbxassetid://8663441035"] = {name = "Lunar White Tiger", prices = {["default"] = 2.1, ["Fly"] = 78.75, ["Ride"] = 15.9, ["Fly|Ride"] = 40.57, ["Neon"] = 7.74, ["Neon|Fly"] = 77.62, ["Neon|Ride"] = 21.19, ["Neon|Fly|Ride"] = 57.72, ["Mega"] = 111.28, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 210.25}},
    ["rbxassetid://16000498338"] = {name = "Groundhog", prices = {["default"] = 141.6, ["Fly"] = 282.68, ["Ride"] = 249.38, ["Fly|Ride"] = 308.44, ["Neon"] = 1340.11, ["Neon|Ride"] = 1050, ["Neon|Fly|Ride"] = 1055.36, ["Mega"] = 8469.19, ["Mega|Fly|Ride"] = 3275.47}},
    ["rbxassetid://73268582142443"] = {name = "Kelp Raider", prices = {["default"] = 2.1, ["Neon"] = 11.03, ["Neon|Ride"] = 48.7, ["Mega"] = 61.99, ["Mega|Ride"] = 93.18, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://16369178617"] = {name = "Ornate Horned Frog", prices = {["default"] = 4.65, ["Fly"] = 103.68, ["Ride"] = 24.02, ["Fly|Ride"] = 70.95, ["Neon"] = 20.9, ["Neon|Ride"] = 167.84, ["Neon|Fly|Ride"] = 262.49, ["Mega"] = 371.76, ["Mega|Ride"] = 699.57, ["Mega|Fly|Ride"] = 853.13}},
    ["rbxassetid://6245080170"] = {name = "Lunar Ox", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 12.65, ["Fly|Ride"] = 33.89, ["Neon"] = 3.93, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 38.07, ["Mega"] = 32.82, ["Mega|Ride"] = 70.95, ["Mega|Fly|Ride"] = 135.19}},
    ["rbxassetid://92652981666929"] = {name = "Starmite", prices = {["default"] = 2.1, ["Ride"] = 23.42, ["Fly|Ride"] = 122.82, ["Neon"] = 3.28, ["Neon|Fly"] = 42.36, ["Neon|Ride"] = 103.52, ["Mega"] = 90.57, ["Mega|Ride"] = 141.88}},
    ["rbxassetid://9482496753"] = {name = "King Penguin", prices = {["default"] = 2.5, ["Fly"] = 19.67, ["Ride"] = 15.9, ["Fly|Ride"] = 34.52, ["Neon"] = 30.34, ["Neon|Ride"] = 82.58, ["Neon|Fly|Ride"] = 51.19, ["Mega"] = 144.38, ["Mega|Ride"] = 278.85, ["Mega|Fly|Ride"] = 111.57}},
    ["rbxassetid://10489161125"] = {name = "Tanuki", prices = {["default"] = 3.29, ["Ride"] = 26.17, ["Fly|Ride"] = 97.68, ["Neon"] = 39.51, ["Neon|Ride"] = 137.45, ["Neon|Fly|Ride"] = 628.78, ["Mega"] = 328.13, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://7126720060"] = {name = "Wyvern", prices = {["default"] = 2.1, ["Fly"] = 12.86, ["Ride"] = 13, ["Fly|Ride"] = 39.38, ["Neon"] = 19.67, ["Neon|Fly"] = 39.61, ["Neon|Ride"] = 26.21, ["Neon|Fly|Ride"] = 62.75, ["Mega"] = 232.39, ["Mega|Fly"] = 210.69, ["Mega|Ride"] = 262.45, ["Mega|Fly|Ride"] = 204.47}},
    ["rbxassetid://4506925800"] = {name = "Swan", prices = {["default"] = 44.45, ["Fly"] = 78.75, ["Ride"] = 97.83, ["Fly|Ride"] = 111.54, ["Neon"] = 244.39, ["Neon|Fly"] = 319.69, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 334.68, ["Mega|Ride"] = 1553.05, ["Mega|Fly|Ride"] = 1354.5}},
    ["rbxassetid://13621428133"] = {name = "Tortuga de la Isla", prices = {["default"] = 200.82, ["Fly"] = 234.94, ["Ride"] = 207.64, ["Fly|Ride"] = 273.14, ["Neon"] = 845.77, ["Neon|Ride"] = 1129.46, ["Neon|Fly|Ride"] = 854.34, ["Mega"] = 10586.47, ["Mega|Fly|Ride"] = 3527.43}},
    ["rbxassetid://6684832189"] = {name = "Lamb", prices = {["default"] = 52.43, ["Fly"] = 90.56, ["Ride"] = 75.18, ["Fly|Ride"] = 85.13, ["Neon"] = 282.97, ["Neon|Ride"] = 271.68, ["Neon|Fly|Ride"] = 276.94, ["Mega"] = 1154.99, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://122365328950491"] = {name = "Blossom Snake", prices = {["default"] = 6.98, ["Fly"] = 28.61, ["Ride"] = 19.06, ["Neon"] = 16.4, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 109.02, ["Mega"] = 141.88, ["Mega|Ride"] = 129.94, ["Mega|Fly|Ride"] = 150.34}},
    ["rbxassetid://14360919997"] = {name = "Toasty Red Panda", prices = {["default"] = 6.18, ["Ride"] = 23.05, ["Fly|Ride"] = 78.75, ["Neon"] = 83.77, ["Neon|Ride"] = 80.05, ["Neon|Fly|Ride"] = 184.23, ["Mega"] = 275.63, ["Mega|Ride"] = 283.12, ["Mega|Fly|Ride"] = 362.25}},
    ["rbxassetid://3181727278"] = {name = "Rabbit", prices = {["default"] = 2.1, ["Fly"] = 31.5, ["Ride"] = 25.43, ["Fly|Ride"] = 49.77, ["Neon"] = 2.61, ["Neon|Ride"] = 15.96, ["Neon|Fly|Ride"] = 105, ["Mega"] = 26.25, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 86.83, ["Mega|Fly|Ride"] = 162.93}},
    ["rbxassetid://14782579567"] = {name = "Nightmare Owl", prices = {["default"] = 5.52, ["Fly"] = 19.69, ["Ride"] = 19.69, ["Fly|Ride"] = 45.94, ["Neon"] = 105, ["Neon|Ride"] = 105.88, ["Neon|Fly|Ride"] = 112.22, ["Mega"] = 356.7, ["Mega|Ride"] = 257.95, ["Mega|Fly|Ride"] = 864.94}},
    ["rbxassetid://6498256342"] = {name = "Narwhal", prices = {["default"] = 2.1, ["Fly"] = 15.9, ["Ride"] = 16.89, ["Fly|Ride"] = 39.38, ["Neon"] = 10.5, ["Neon|Ride"] = 28.06, ["Neon|Fly|Ride"] = 58.99, ["Mega"] = 124.69, ["Mega|Ride"] = 150.34, ["Mega|Fly|Ride"] = 190.32}},
    ["rbxassetid://9227407648"] = {name = "Ibex", prices = {["default"] = 2.1, ["Ride"] = 17.45, ["Fly|Ride"] = 328.13, ["Neon"] = 13.13, ["Neon|Ride"] = 54.28, ["Neon|Fly|Ride"] = 423.42, ["Mega|Ride"] = 183.41, ["Mega|Fly|Ride"] = 523.69}},
    ["rbxassetid://16440727263"] = {name = "Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 28.61, ["Ride"] = 15.74, ["Neon"] = 2.1, ["Neon|Ride"] = 16.95, ["Neon|Fly|Ride"] = 70.94, ["Mega"] = 12.71, ["Mega|Ride"] = 28.61, ["Mega|Fly|Ride"] = 131.24}},
    ["rbxassetid://10318106327"] = {name = "Yellow Butterfly", prices = {["default"] = 2.1, ["Fly"] = 56.13, ["Ride"] = 23.63, ["Fly|Ride"] = 57.18, ["Neon"] = 6.38, ["Neon|Fly"] = 70.94, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 64.5, ["Mega"] = 113.29, ["Mega|Ride"] = 91.05, ["Mega|Fly|Ride"] = 192.29}},
    ["rbxassetid://13894169749"] = {name = "Black Kite", prices = {["default"] = 2.1, ["Fly"] = 31.78, ["Ride"] = 18.19, ["Fly|Ride"] = 42.36, ["Neon"] = 31.38, ["Neon|Ride"] = 57.18, ["Neon|Fly|Ride"] = 57.18, ["Mega"] = 79.42, ["Mega|Fly|Ride"] = 180.78}},
    ["rbxassetid://4506925595"] = {name = "Polar Bear", prices = {["default"] = 98.43, ["Fly"] = 190.58, ["Ride"] = 118.11, ["Fly|Ride"] = 167.25, ["Neon"] = 501.75, ["Neon|Fly"] = 526.32, ["Neon|Ride"] = 451.92, ["Neon|Fly|Ride"] = 523.17, ["Mega|Fly|Ride"] = 1824.38}},
    ["rbxassetid://14639006189"] = {name = "Canada Goose", prices = {["default"] = 9.3, ["Ride"] = 36.12, ["Fly|Ride"] = 206.07, ["Neon"] = 56.39, ["Neon|Ride"] = 105.88, ["Neon|Fly|Ride"] = 282.63, ["Mega"] = 262.49, ["Mega|Ride"] = 312.38, ["Mega|Fly|Ride"] = 507.94}},
    ["rbxassetid://5721844402"] = {name = "Triceratops", prices = {["default"] = 2.1, ["Fly"] = 12.72, ["Ride"] = 15.74, ["Fly|Ride"] = 53.44, ["Neon"] = 24.94, ["Neon|Ride"] = 41.89, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 249.9, ["Mega|Ride"] = 244.56, ["Mega|Fly|Ride"] = 232.39}},
    ["rbxassetid://83805820117149"] = {name = "Golden Jaguar", prices = {["default"] = 14.85, ["Ride"] = 49.08, ["Fly|Ride"] = 156.19, ["Neon"] = 54.62, ["Neon|Ride"] = 91.76, ["Neon|Fly|Ride"] = 246.75, ["Mega"] = 419.24, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 563.21}},
    ["rbxassetid://13936754497"] = {name = "Pinocchio", prices = {["default"] = 3.15}},
    ["rbxassetid://17059776562"] = {name = "Ankylosaurus", prices = {["default"] = 2.1, ["Ride"] = 21.19, ["Fly|Ride"] = 70.95, ["Neon"] = 16.15, ["Neon|Ride"] = 423.42, ["Neon|Fly|Ride"] = 565.26, ["Mega"] = 273.67, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 586.04}},
    ["rbxassetid://3181727813"] = {name = "Horse", prices = {["default"] = 21.59, ["Fly"] = 31.82, ["Ride"] = 24.08, ["Fly|Ride"] = 45.91, ["Neon|Fly"] = 101818.18, ["Neon|Ride"] = 99.52, ["Neon|Fly|Ride"] = 184.21, ["Mega"] = 2117.31, ["Mega|Ride"] = 692.36, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://101098195340953"] = {name = "Mexican Wolf", prices = {["default"] = 2.05, ["Ride"] = 57.19, ["Neon"] = 3.4, ["Neon|Ride"] = 28.71, ["Neon|Fly|Ride"] = 106.79, ["Mega"] = 15.75, ["Mega|Ride"] = 48.56, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://13894408663"] = {name = "Seagull", prices = {["default"] = 5.25, ["Fly"] = 31.78, ["Ride"] = 28.25, ["Neon"] = 69.75, ["Neon|Ride"] = 232.37, ["Neon|Fly|Ride"] = 218.43, ["Mega"] = 255.29, ["Mega|Fly"] = 388.07, ["Mega|Ride"] = 203.44, ["Mega|Fly|Ride"] = 359.96}},
    ["rbxassetid://6998403532"] = {name = "Sasquatch", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 13.13, ["Fly|Ride"] = 52.5, ["Neon"] = 4.66, ["Neon|Ride"] = 26.17, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 104.77, ["Mega|Ride"] = 127.32, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://108348392849720"] = {name = "Water Opossum", prices = {["default"] = 2.1, ["Ride"] = 65.63, ["Neon"] = 2.63, ["Neon|Ride"] = 22.32, ["Mega"] = 28.74, ["Mega|Ride"] = 60.38, ["Mega|Fly|Ride"] = 152.25}},
    ["rbxassetid://11758575705"] = {name = "Moon Rabbit", prices = {["default"] = 26.25, ["Fly"] = 155.68, ["Ride"] = 656.25, ["Fly|Ride"] = 113.4, ["Neon"] = 170.82, ["Neon|Ride"] = 210.51, ["Mega"] = 757.46, ["Mega|Ride"] = 688.4, ["Mega|Fly|Ride"] = 817.57}},
    ["rbxassetid://15922874831"] = {name = "Roadrunner", prices = {["default"] = 3.94, ["Ride"] = 48.7, ["Fly|Ride"] = 209.99, ["Neon"] = 42.35, ["Neon|Ride"] = 79.41, ["Mega"] = 205.36, ["Mega|Ride"] = 309.69, ["Mega|Fly|Ride"] = 988.8}},
    ["rbxassetid://6060988175"] = {name = "Snowman", prices = {["default"] = 3.94, ["Fly"] = 70.93, ["Ride"] = 26.25, ["Fly|Ride"] = 95.28, ["Neon"] = 42.84, ["Neon|Fly"] = 109.22, ["Neon|Ride"] = 48.7, ["Neon|Fly|Ride"] = 92.96, ["Mega"] = 309.1, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 415.42}},
    ["rbxassetid://12720029414"] = {name = "Wood Pigeon", prices = {["default"] = 57.46, ["Fly"] = 209.63, ["Ride"] = 84, ["Fly|Ride"] = 177.86, ["Neon"] = 464.71, ["Neon|Ride"] = 434.52, ["Mega|Ride"] = 1782.32, ["Mega|Fly|Ride"] = 1553.05}},
    ["rbxassetid://136340738568203"] = {name = "Mr Whiskerpips", prices = {["default"] = 9.17, ["Fly"] = 49.77, ["Ride"] = 45.94, ["Fly|Ride"] = 88.92, ["Neon"] = 72.19, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 190.58, ["Mega"] = 291.37, ["Mega|Ride"] = 288.75, ["Mega|Fly|Ride"] = 295.03}},
    ["rbxassetid://127204329704553"] = {name = "German Shepherd", prices = {["default"] = 75.58, ["Fly"] = 116.19, ["Ride"] = 95.18, ["Fly|Ride"] = 131.23, ["Neon"] = 210, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 345.14, ["Mega"] = 852.15, ["Mega|Ride"] = 761.25, ["Mega|Fly|Ride"] = 841.79}},
    ["rbxassetid://99868640713300"] = {name = "Puptune", prices = {["default"] = 15.37, ["Fly"] = 79.42, ["Ride"] = 45.94, ["Fly|Ride"] = 151.06, ["Neon"] = 68.25, ["Neon|Fly"] = 249.38, ["Neon|Ride"] = 95.28, ["Neon|Fly|Ride"] = 124.69, ["Mega"] = 314.99, ["Mega|Ride"] = 223.13, ["Mega|Fly|Ride"] = 360.94}},
    ["rbxassetid://9993276067"] = {name = "2022 Uplift Butterfly", prices = {["default"] = 7.86, ["Fly"] = 28.88, ["Ride"] = 45.94, ["Fly|Ride"] = 105, ["Neon"] = 62.99, ["Neon|Ride"] = 42.35, ["Neon|Fly|Ride"] = 557.66, ["Mega"] = 626.26, ["Mega|Ride"] = 1058.66, ["Mega|Fly|Ride"] = 395.05}},
    ["rbxassetid://136574776317301"] = {name = "Sweetheart Rat", prices = {["default"] = 6.81, ["Fly"] = 42, ["Ride"] = 53.82, ["Fly|Ride"] = 141.88, ["Neon"] = 49.87, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 524.95, ["Mega"] = 260.93, ["Mega|Ride"] = 260.09, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://17649489402"] = {name = "Cow Calf", prices = {["default"] = 7.27, ["Ride"] = 31.75, ["Fly|Ride"] = 59.07, ["Neon"] = 52.45, ["Neon|Ride"] = 82.69, ["Neon|Fly|Ride"] = 211.72, ["Mega"] = 210, ["Mega|Fly"] = 565.34, ["Mega|Ride"] = 282.63, ["Mega|Fly|Ride"] = 483}},
    ["rbxassetid://77869404304609"] = {name = "Budgie Witch", prices = {["default"] = 2.05, ["Fly"] = 5364.18, ["Fly|Ride"] = 65.63, ["Neon"] = 2.1, ["Neon|Ride"] = 32.82, ["Mega"] = 11.82, ["Mega|Fly"] = 86, ["Mega|Ride"] = 65.62, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://111676861947081"] = {name = "The Black Dog", prices = {["default"] = 3.56, ["Ride"] = 45.94, ["Fly|Ride"] = 88.94, ["Neon"] = 9.18, ["Neon|Fly"] = 36.01, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 106.94, ["Mega|Ride"] = 131.24, ["Mega|Fly|Ride"] = 275.26}},
    ["rbxassetid://13104122472"] = {name = "Borhyaena Gigantica", prices = {["default"] = 2.63, ["Ride"] = 63.54, ["Neon"] = 23.26, ["Neon|Ride"] = 36.01, ["Neon|Fly|Ride"] = 210.66, ["Mega"] = 185.92, ["Mega|Ride"] = 395.95}},
    ["rbxassetid://105232492496005"] = {name = "Firefighter Gibbon", prices = {["default"] = 3.73, ["Ride"] = 31.38, ["Neon"] = 11.82, ["Neon|Ride"] = 49.77, ["Neon|Fly|Ride"] = 278.25, ["Mega"] = 92.12, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 210.18}},
    ["rbxassetid://3409443514"] = {name = "Elephant", prices = {["default"] = 475.96, ["Ride"] = 490.88, ["Fly|Ride"] = 561.75, ["Neon|Ride"] = 1443.75, ["Neon|Fly|Ride"] = 1441.13, ["Mega|Fly|Ride"] = 5249.99}},
    ["rbxassetid://10137833682"] = {name = "Brown-Chested Pheasant", prices = {["default"] = 5.36, ["Fly"] = 56.26, ["Ride"] = 21, ["Fly|Ride"] = 62.75, ["Neon"] = 19.45, ["Neon|Ride"] = 63.52, ["Mega"] = 139.75, ["Mega|Ride"] = 282.68, ["Mega|Fly|Ride"] = 321.57}},
    ["rbxassetid://12490691849"] = {name = "Gecko", prices = {["default"] = 6.19, ["Fly"] = 70.88, ["Ride"] = 28.35, ["Fly|Ride"] = 84.71, ["Neon"] = 88.93, ["Neon|Fly"] = 315, ["Neon|Ride"] = 82.5, ["Neon|Fly|Ride"] = 108.94, ["Mega"] = 262.5, ["Mega|Ride"] = 249.32, ["Mega|Fly|Ride"] = 341.25}},
    ["rbxassetid://9913459163"] = {name = "Trapdoor Snail", prices = {["default"] = 2.1, ["Fly"] = 91.88, ["Ride"] = 23.23, ["Fly|Ride"] = 317.61, ["Neon"] = 12.78, ["Neon|Ride"] = 120.69, ["Mega"] = 113.29, ["Mega|Ride"] = 354.38, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://124413732651376"] = {name = "Gumball Caterpillar", prices = {["default"] = 2.05, ["Fly"] = 31.77, ["Ride"] = 21.27, ["Fly|Ride"] = 127.05, ["Neon"] = 3.81, ["Neon|Fly"] = 42.35, ["Neon|Ride"] = 25.55, ["Neon|Fly|Ride"] = 99.75, ["Mega"] = 44.87, ["Mega|Fly"] = 201.15, ["Mega|Ride"] = 91.04, ["Mega|Fly|Ride"] = 189.66}},
    ["rbxassetid://96107383056013"] = {name = "Gummy Guana", prices = {["default"] = 2.1, ["Ride"] = 22.1, ["Neon"] = 3.6, ["Neon|Ride"] = 21.19, ["Neon|Fly|Ride"] = 109.23, ["Mega"] = 20.11, ["Mega|Ride"] = 39.15, ["Mega|Fly|Ride"] = 185.35}},
    ["rbxassetid://3261465951"] = {name = "Blue Egg", prices = {["default"] = 1603.88}},
    ["rbxassetid://11245006051"] = {name = "Therapy Dog", prices = {["default"] = 6.57, ["Ride"] = 42.36, ["Neon"] = 80.99, ["Neon|Fly"] = 141.86, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 142.25, ["Mega"] = 561.1, ["Mega|Ride"] = 398.45, ["Mega|Fly|Ride"] = 388.07}},
    ["rbxassetid://76323474173289"] = {name = "Kelp Crewmate", prices = {["default"] = 2.1, ["Neon"] = 4.6, ["Neon|Ride"] = 70.93, ["Neon|Fly|Ride"] = 124.32, ["Mega"] = 32.43, ["Mega|Ride"] = 308.44, ["Mega|Fly|Ride"] = 223.79}},
    ["rbxassetid://14978701264"] = {name = "Scarecrow Horse", prices = {["default"] = 2.1, ["Fly"] = 42.36, ["Ride"] = 21.19, ["Fly|Ride"] = 524.99, ["Neon"] = 4.99, ["Neon|Ride"] = 28.75, ["Neon|Fly|Ride"] = 84, ["Mega"] = 52.5, ["Mega|Ride"] = 138.7, ["Mega|Fly|Ride"] = 228.68}},
    ["rbxassetid://3409443801"] = {name = "Lion", prices = {["default"] = 387.75, ["Ride"] = 393.75, ["Fly|Ride"] = 447.57, ["Neon|Ride"] = 1571.07, ["Neon|Fly|Ride"] = 1481.94, ["Mega|Fly|Ride"] = 7608.5}},
    ["rbxassetid://13979014954"] = {name = "Fossa", prices = {["default"] = 6.57, ["Fly"] = 196.88, ["Ride"] = 59.07, ["Fly|Ride"] = 141.88, ["Neon"] = 30.22, ["Neon|Ride"] = 130.2, ["Mega"] = 232.39, ["Mega|Ride"] = 258.51}},
    ["rbxassetid://137886461285917"] = {name = "Angus Cow", prices = {["default"] = 2.05, ["Ride"] = 32.83, ["Neon"] = 2.1, ["Neon|Fly"] = 232.37, ["Neon|Ride"] = 22.04, ["Neon|Fly|Ride"] = 85.32, ["Mega"] = 23.4, ["Mega|Fly"] = 63, ["Mega|Ride"] = 52.45, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://128343324254978"] = {name = "Blue Cat", prices = {["default"] = 2.05, ["Ride"] = 846.93, ["Neon"] = 2.63, ["Neon|Ride"] = 50.29, ["Mega"] = 18.24, ["Mega|Ride"] = 123.36, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://79274485636628"] = {name = "Indian Flying Fox", prices = {["default"] = 8.6, ["Fly"] = 57.18, ["Ride"] = 37.09, ["Fly|Ride"] = 141.88, ["Neon"] = 19.69, ["Neon|Ride"] = 110.1, ["Neon|Fly|Ride"] = 234.94, ["Mega"] = 282.68, ["Mega|Ride"] = 190.58, ["Mega|Fly|Ride"] = 309.7}},
    ["rbxassetid://96039704958671"] = {name = "Singularity Pisces", prices = {["default"] = 11.82, ["Neon"] = 76.13, ["Neon|Fly|Ride"] = 114.19, ["Mega"] = 388.03, ["Mega|Ride"] = 542.6, ["Mega|Fly|Ride"] = 616.23}},
    ["rbxassetid://12489494348"] = {name = "Komodo Dragon", prices = {["default"] = 4.24, ["Neon"] = 105.88, ["Mega"] = 565.34, ["Mega|Ride"] = 359.55, ["Mega|Fly|Ride"] = 479.07}},
    ["rbxassetid://14360919129"] = {name = "Flaming Zebra", prices = {["default"] = 9.31, ["Ride"] = 21.19, ["Fly|Ride"] = 232.29, ["Neon"] = 127.03, ["Neon|Ride"] = 109.22, ["Neon|Fly|Ride"] = 281.66, ["Mega"] = 542.6, ["Mega|Ride"] = 478.07, ["Mega|Fly|Ride"] = 482.19}},
    ["rbxassetid://108242367048842"] = {name = "Honey Badger", prices = {["default"] = 334.69, ["Ride"] = 360.94, ["Fly|Ride"] = 563.21, ["Neon"] = 1312.5, ["Neon|Ride"] = 1286.1, ["Neon|Fly|Ride"] = 1360.12, ["Mega|Fly|Ride"] = 3726.19}},
    ["rbxassetid://11119262646"] = {name = "Evil Chickatrice", prices = {["default"] = 2.9, ["Ride"] = 17.07, ["Fly|Ride"] = 45.94, ["Neon"] = 23.63, ["Neon|Ride"] = 39.52, ["Neon|Fly|Ride"] = 212.63, ["Mega"] = 698.72, ["Mega|Ride"] = 211.32, ["Mega|Fly|Ride"] = 220.19}},
    ["rbxassetid://120631772928905"] = {name = "Subzero Scorpion", prices = {["default"] = 6.55, ["Ride"] = 52.08, ["Fly|Ride"] = 99.53, ["Neon"] = 70.94, ["Mega"] = 239.28, ["Mega|Fly|Ride"] = 840}},
    ["rbxassetid://70394243440806"] = {name = "Ghostly Cat", prices = {["default"] = 4.86, ["Ride"] = 31.5, ["Fly|Ride"] = 57.19, ["Neon"] = 17.46, ["Neon|Ride"] = 51.19, ["Neon|Fly|Ride"] = 112.22, ["Mega"] = 157.13, ["Mega|Ride"] = 141.75, ["Mega|Fly|Ride"] = 274.21}},
    ["rbxassetid://108186720416551"] = {name = "Storm Condor", prices = {["default"] = 2.1, ["Ride"] = 30.24, ["Fly|Ride"] = 99.53, ["Neon"] = 7.72, ["Neon|Fly"] = 139.74, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 141.86, ["Mega"] = 31.5, ["Mega|Fly"] = 113.29, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 153.38}},
    ["rbxassetid://11181152874"] = {name = "Mule", prices = {["default"] = 31.5, ["Ride"] = 48.7, ["Neon"] = 179, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 273, ["Mega"] = 2493.75, ["Mega|Ride"] = 929.51, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://94781392732758"] = {name = "Onza", prices = {["default"] = 2.1, ["Fly"] = 580.88, ["Ride"] = 22.31, ["Fly|Ride"] = 72.08, ["Neon"] = 6.55, ["Neon|Fly"] = 184.21, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 80.01, ["Mega"] = 55.13, ["Mega|Ride"] = 87.13, ["Mega|Fly|Ride"] = 127.32}},
    ["rbxassetid://102763887893057"] = {name = "Cherub Chipmunk", prices = {["default"] = 2.1, ["Ride"] = 16.1, ["Neon"] = 2.63, ["Neon|Fly"] = 137.82, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 155.76, ["Mega"] = 28.76, ["Mega|Fly"] = 70.23, ["Mega|Ride"] = 49.86, ["Mega|Fly|Ride"] = 147.17}},
    ["rbxassetid://104845330408668"] = {name = "Icy Porcupine", prices = {["default"] = 2.1, ["Fly"] = 1519.88, ["Ride"] = 28.61, ["Fly|Ride"] = 70.95, ["Neon"] = 10.07, ["Neon|Ride"] = 26.22, ["Neon|Fly|Ride"] = 141.88, ["Mega"] = 69.89, ["Mega|Ride"] = 85.32, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://12597275903"] = {name = "White Sand Dollar", prices = {["default"] = 57.67, ["Fly"] = 120.7, ["Ride"] = 78.36, ["Fly|Ride"] = 110.14, ["Neon"] = 211.72, ["Neon|Ride"] = 224.42, ["Neon|Fly|Ride"] = 718.6, ["Mega|Ride"] = 952.8, ["Mega|Fly|Ride"] = 819}},
    ["rbxassetid://9901393350"] = {name = "Irish Water Spaniel", prices = {["default"] = 282.18, ["Ride"] = 288.44, ["Fly|Ride"] = 436.36, ["Neon"] = 1136.86, ["Neon|Ride"] = 1019.82, ["Neon|Fly|Ride"] = 1018.5, ["Mega"] = 12703.78, ["Mega|Fly|Ride"] = 5422.43}},
    ["rbxassetid://128640048014369"] = {name = "River Otter", prices = {["default"] = 2.45, ["Neon"] = 21.19, ["Neon|Ride"] = 70.94, ["Mega"] = 86.63, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 226.33}},
    ["rbxassetid://138984599254588"] = {name = "Tree Sasquatch", prices = {["default"] = 3.67, ["Neon"] = 15.88, ["Neon|Fly|Ride"] = 1734.27, ["Mega"] = 91.72, ["Mega|Ride"] = 211.75, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://15870220155"] = {name = "Vulture", prices = {["default"] = 3.1, ["Fly"] = 155.3, ["Ride"] = 77.88, ["Neon"] = 28.6, ["Mega"] = 473.17, ["Mega|Ride"] = 337.32}},
    ["rbxassetid://7734902490"] = {name = "Halloween Black Mummy Cat", prices = {["default"] = 2.1, ["Ride"] = 27.54, ["Fly|Ride"] = 52.5, ["Neon"] = 7.48, ["Neon|Ride"] = 20.98, ["Neon|Fly|Ride"] = 84.83, ["Mega"] = 41.88, ["Mega|Ride"] = 55.63, ["Mega|Fly|Ride"] = 254.09}},
    ["rbxassetid://116677376014234"] = {name = "Sunflower Friend", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 3.89, ["Mega"] = 30.19, ["Mega|Fly"] = 127.05, ["Mega|Ride"] = 42.36, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://13186022212"] = {name = "Grinmoire", prices = {["default"] = 2.1, ["Fly"] = 57.75, ["Ride"] = 12.72, ["Fly|Ride"] = 45.94, ["Neon"] = 3.66, ["Neon|Ride"] = 44.16, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 31.38, ["Mega|Fly"] = 91.05, ["Mega|Ride"] = 40.24, ["Mega|Fly|Ride"] = 254.09}},
    ["rbxassetid://11119263014"] = {name = "Chickatrice", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 15.85, ["Fly|Ride"] = 56.02, ["Neon"] = 7.44, ["Neon|Fly"] = 31.38, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 83.64, ["Mega"] = 221.93, ["Mega|Ride"] = 129.94, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://13104110160"] = {name = "Blue Ringed Octopus", prices = {["default"] = 26.22, ["Fly"] = 99.53, ["Ride"] = 39.52, ["Fly|Ride"] = 113.29, ["Neon"] = 125.16, ["Neon|Ride"] = 127.03, ["Neon|Fly|Ride"] = 141.86, ["Mega"] = 360.93, ["Mega|Fly"] = 393.75, ["Mega|Ride"] = 341.25, ["Mega|Fly|Ride"] = 523.94}},
    ["rbxassetid://16088265753"] = {name = "Flaming Fox", prices = {["default"] = 62.74, ["Fly"] = 99.53, ["Ride"] = 78.75, ["Fly|Ride"] = 141.88, ["Neon"] = 423.48, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 262.5, ["Mega|Ride"] = 1763.72, ["Mega|Fly|Ride"] = 1299.38}},
    ["rbxassetid://84105347355723"] = {name = "Gibbon", prices = {["default"] = 2.1, ["Fly|Ride"] = 131.25, ["Neon"] = 2.63, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 264.36, ["Mega"] = 39.22, ["Mega|Ride"] = 91.27, ["Mega|Fly|Ride"] = 228.38}},
    ["rbxassetid://9543194411"] = {name = "Swordfish", prices = {["default"] = 2.1, ["Fly"] = 22.11, ["Ride"] = 11.61, ["Fly|Ride"] = 39.25, ["Neon"] = 3.86, ["Neon|Ride"] = 15.78, ["Neon|Fly|Ride"] = 37.99, ["Mega"] = 28.86, ["Mega|Fly"] = 157.5, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 124.69}},
    ["rbxassetid://11706157391"] = {name = "Steppe Lion", prices = {["default"] = 2.63, ["Ride"] = 41.76, ["Fly|Ride"] = 131.25, ["Neon"] = 26.25, ["Neon|Ride"] = 36.01, ["Mega"] = 581.44, ["Mega|Ride"] = 620.45, ["Mega|Fly|Ride"] = 490.23}},
    ["rbxassetid://18119064023"] = {name = "Bald Eagle", prices = {["default"] = 238.88, ["Fly"] = 312.38, ["Ride"] = 206.4, ["Fly|Ride"] = 338.72, ["Neon|Ride"] = 1580.01, ["Mega"] = 6211.1, ["Mega|Fly|Ride"] = 6775.35}},
    ["rbxassetid://6060991172"] = {name = "Lynx", prices = {["default"] = 16.14, ["Fly"] = 209.88, ["Ride"] = 52.41, ["Fly|Ride"] = 144.25, ["Neon"] = 226.53, ["Neon|Ride"] = 137.62, ["Neon|Fly|Ride"] = 313.69, ["Mega"] = 735.77, ["Mega|Ride"] = 635.2, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://10614198346"] = {name = "Pomeranian", prices = {["default"] = 2.05, ["Ride"] = 19.16, ["Fly|Ride"] = 38.85, ["Neon"] = 6.45, ["Neon|Ride"] = 23.25, ["Mega"] = 31.59, ["Mega|Ride"] = 108.88, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://13663102008"] = {name = "Angler Fish", prices = {["default"] = 2.1, ["Fly"] = 211.75, ["Ride"] = 15.9, ["Neon"] = 23.63, ["Neon|Ride"] = 84.69, ["Mega"] = 211.32, ["Mega|Ride"] = 434.56}},
    ["rbxassetid://5067925193"] = {name = "Toy Monkey", prices = {["default"] = 24.87, ["Fly"] = 258.33, ["Ride"] = 27.56, ["Fly|Ride"] = 57.75, ["Neon"] = 380.02, ["Neon|Ride"] = 275.63, ["Neon|Fly|Ride"] = 269.97, ["Mega"] = 2540.77, ["Mega|Ride"] = 535.5, ["Mega|Fly|Ride"] = 1239.73}},
    ["rbxassetid://15698960105"] = {name = "Kookaburra", prices = {["default"] = 77.42, ["Fly"] = 464.7, ["Ride"] = 134.47, ["Fly|Ride"] = 155.09, ["Neon"] = 519.74, ["Neon|Ride"] = 462.39, ["Neon|Fly|Ride"] = 431.82, ["Mega"] = 3106.08, ["Mega|Fly|Ride"] = 1549.94}},
    ["rbxassetid://14266900917"] = {name = "Ring-tailed Lemur", prices = {["default"] = 210.63, ["Fly"] = 503.93, ["Ride"] = 264.68, ["Fly|Ride"] = 385.35, ["Neon"] = 917.75, ["Neon|Ride"] = 917.75, ["Neon|Fly|Ride"] = 1050, ["Mega|Fly|Ride"] = 3532.08}},
    ["rbxassetid://10467419131"] = {name = "Leopard Cat", prices = {["default"] = 11.81, ["Ride"] = 48.57, ["Fly|Ride"] = 158.81, ["Neon"] = 78.59, ["Neon|Fly"] = 70.94, ["Neon|Ride"] = 66.93, ["Neon|Fly|Ride"] = 772.14, ["Mega"] = 367.5, ["Mega|Ride"] = 409.71, ["Mega|Fly|Ride"] = 575.14}},
    ["rbxassetid://6498256485"] = {name = "Crab", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 19.07, ["Fly|Ride"] = 40.22, ["Neon"] = 4.64, ["Neon|Fly"] = 70.94, ["Neon|Ride"] = 12.81, ["Neon|Fly|Ride"] = 74.11, ["Mega"] = 158.02, ["Mega|Ride"] = 101.07, ["Mega|Fly|Ride"] = 124.69}},
    ["rbxassetid://5721843587"] = {name = "Glyptodon", prices = {["default"] = 2.63, ["Fly"] = 33.48, ["Ride"] = 15.74, ["Fly|Ride"] = 48.98, ["Neon"] = 16.37, ["Neon|Ride"] = 26.78, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 162.04, ["Mega|Ride"] = 180.95, ["Mega|Fly|Ride"] = 281.61}},
    ["rbxassetid://13979141397"] = {name = "Giant Anteater", prices = {["default"] = 301.88, ["Fly"] = 423.48, ["Ride"] = 301.88, ["Fly|Ride"] = 434.54, ["Neon"] = 1804.69, ["Neon|Ride"] = 1443.75, ["Neon|Fly|Ride"] = 1925.44, ["Mega|Fly|Ride"] = 5887.17}},
    ["rbxassetid://109730629255705"] = {name = "Ruddy Duck", prices = {["default"] = 2.1, ["Neon"] = 3.94, ["Neon|Ride"] = 202.16, ["Neon|Fly|Ride"] = 118125, ["Mega"] = 23.61, ["Mega|Ride"] = 131.23}},
    ["rbxassetid://6498259006"] = {name = "Clownfish", prices = {["default"] = 3.73, ["Fly"] = 52.5, ["Ride"] = 14.44, ["Fly|Ride"] = 55.13, ["Neon"] = 20.98, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 41.3, ["Mega"] = 249.38, ["Mega|Ride"] = 168.82, ["Mega|Fly|Ride"] = 237.06}},
    ["rbxassetid://11758569695"] = {name = "Amami Rabbit", prices = {["default"] = 10.5, ["Ride"] = 141.64, ["Neon"] = 103.68, ["Neon|Ride"] = 155.69, ["Neon|Fly|Ride"] = 509.25, ["Mega"] = 472.43, ["Mega|Ride"] = 483.89, ["Mega|Fly|Ride"] = 562.58}},
    ["rbxassetid://11505509482"] = {name = "Ice Wolf", prices = {["default"] = 77.44, ["Fly"] = 70.95, ["Ride"] = 101.07, ["Fly|Ride"] = 137.64, ["Neon|Ride"] = 551.25, ["Neon|Fly|Ride"] = 328.13, ["Mega|Fly|Ride"] = 1214.29}},
    ["rbxassetid://9994480266"] = {name = "Royal Palace Spaniel", prices = {["default"] = 15.74, ["Fly"] = 25.45, ["Ride"] = 22.32, ["Fly|Ride"] = 61.79, ["Neon"] = 48.7, ["Neon|Ride"] = 46.46, ["Neon|Fly|Ride"] = 104.82, ["Mega"] = 705.07, ["Mega|Ride"] = 733.69, ["Mega|Fly|Ride"] = 392.7}},
    ["rbxassetid://100897154120273"] = {name = "Clumpty", prices = {["default"] = 2.05, ["Ride"] = 42.63, ["Neon"] = 2.1, ["Neon|Ride"] = 198.68, ["Neon|Fly|Ride"] = 196.9, ["Mega"] = 17.07, ["Mega|Fly|Ride"] = 423.48}},
    ["rbxassetid://11108831285"] = {name = "Ocelot", prices = {["default"] = 2.1, ["Fly"] = 39.16, ["Ride"] = 15.73, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Ride"] = 20.12, ["Neon|Fly|Ride"] = 67.99, ["Mega"] = 19.03, ["Mega|Ride"] = 31.58, ["Mega|Fly|Ride"] = 78.52}},
    ["rbxassetid://99323773370664"] = {name = "Dire Wolf", prices = {["default"] = 5.23, ["Ride"] = 32.82, ["Fly|Ride"] = 131.25, ["Neon"] = 16.95, ["Neon|Fly"] = 116.13, ["Neon|Ride"] = 50.72, ["Neon|Fly|Ride"] = 159.85, ["Mega"] = 91.88, ["Mega|Ride"] = 138.68, ["Mega|Fly|Ride"] = 257.78}},
    ["rbxassetid://17649307413"] = {name = "Mini Pig", prices = {["default"] = 1338.75, ["Ride"] = 1312.45, ["Fly|Ride"] = 1585.9, ["Neon"] = 3959.79, ["Neon|Ride"] = 4234.09, ["Neon|Fly|Ride"] = 4203.94, ["Mega"] = 18208.74, ["Mega|Fly|Ride"] = 11550}},
    ["rbxassetid://12720029753"] = {name = "Border Collie", prices = {["default"] = 419.98, ["Ride"] = 447.57, ["Fly|Ride"] = 551.9, ["Neon|Ride"] = 1673.48, ["Neon|Fly|Ride"] = 1874.25, ["Mega"] = 13942.35, ["Mega|Fly|Ride"] = 6324.92}},
    ["rbxassetid://4440866760"] = {name = "Pig", prices = {["default"] = 315, ["Ride"] = 331.02, ["Fly|Ride"] = 393.75, ["Neon"] = 735, ["Neon|Ride"] = 734.64, ["Neon|Fly|Ride"] = 682.5, ["Mega|Fly|Ride"] = 2428.13}},
    ["rbxassetid://4506925854"] = {name = "Arctic Fox", prices = {["default"] = 255.94, ["Fly"] = 325.02, ["Ride"] = 295.32, ["Fly|Ride"] = 393.75, ["Neon"] = 846.81, ["Neon|Fly"] = 3098.44, ["Neon|Ride"] = 813.75, ["Neon|Fly|Ride"] = 790.79, ["Mega"] = 5646.83, ["Mega|Fly|Ride"] = 2728.87}},
    ["rbxassetid://11758575618"] = {name = "Black Moon Bear", prices = {["default"] = 2.1, ["Fly"] = 24.36, ["Ride"] = 18.65, ["Fly|Ride"] = 26.13, ["Neon"] = 3.94, ["Neon|Fly"] = 155.69, ["Neon|Ride"] = 19.06, ["Neon|Fly|Ride"] = 54.64, ["Mega"] = 62.73, ["Mega|Ride"] = 52.49, ["Mega|Fly|Ride"] = 114.19}},
    ["rbxassetid://15547272520"] = {name = "Christmas Pudding Pup", prices = {["default"] = 196.88, ["Fly"] = 282.68, ["Ride"] = 210, ["Fly|Ride"] = 261.45, ["Neon"] = 927.94, ["Neon|Ride"] = 734.63, ["Neon|Fly|Ride"] = 905.63, ["Mega"] = 2959.99, ["Mega|Ride"] = 3106.08, ["Mega|Fly|Ride"] = 2323.74}},
    ["rbxassetid://78519945248690"] = {name = "Zombie Chick", prices = {["default"] = 2.63, ["Fly"] = 78.75, ["Ride"] = 16.96, ["Fly|Ride"] = 155.71, ["Neon"] = 6.35, ["Neon|Ride"] = 24.68, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 46.23, ["Mega|Ride"] = 91.8, ["Mega|Fly|Ride"] = 155.71}},
    ["rbxassetid://10357178561"] = {name = "Ibis", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 13.13, ["Fly|Ride"] = 49.88, ["Neon"] = 13.39, ["Neon|Ride"] = 52.95, ["Neon|Fly|Ride"] = 70.94, ["Mega"] = 124.93, ["Mega|Ride"] = 135.19, ["Mega|Fly|Ride"] = 144.24}},
    ["rbxassetid://96759122303055"] = {name = "Clubtail Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 17.07, ["Neon"] = 3.62, ["Mega"] = 31.49, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://12778628897"] = {name = "Karate Gorilla", prices = {["default"] = 32.78, ["Ride"] = 66.94, ["Fly|Ride"] = 381.13, ["Neon"] = 263.74, ["Neon|Ride"] = 420, ["Mega"] = 1161.88, ["Mega|Ride"] = 774.98, ["Mega|Fly|Ride"] = 972.57}},
    ["rbxassetid://13104121371"] = {name = "Poison Dart Frog", prices = {["default"] = 2.1, ["Fly"] = 65.6, ["Ride"] = 14.44, ["Neon"] = 40.27, ["Neon|Fly|Ride"] = 282.63, ["Mega"] = 141.88, ["Mega|Ride"] = 178.94}},
    ["rbxassetid://71881209536633"] = {name = "Humbug", prices = {["default"] = 2.1, ["Ride"] = 32.82, ["Neon"] = 3.91, ["Neon|Fly"] = 42.36, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 141.86, ["Mega"] = 12.74, ["Mega|Fly"] = 105.89, ["Mega|Ride"] = 141.88, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://11109314958"] = {name = "Ghost Wolf", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 17.07, ["Fly|Ride"] = 32.82, ["Neon"] = 4.25, ["Neon|Fly"] = 86.63, ["Neon|Ride"] = 23.25, ["Neon|Fly|Ride"] = 53.82, ["Mega"] = 52.44, ["Mega|Fly"] = 127.05, ["Mega|Ride"] = 46.72, ["Mega|Fly|Ride"] = 139.13}},
    ["rbxassetid://16088267136"] = {name = "Wildfire Hawk", prices = {["default"] = 2.61, ["Fly"] = 55.08, ["Ride"] = 30.19, ["Fly|Ride"] = 55.26, ["Neon"] = 26.29, ["Neon|Ride"] = 51.19, ["Neon|Fly|Ride"] = 251.79, ["Mega"] = 237.57, ["Mega|Fly|Ride"] = 423.48}},
    ["rbxassetid://16898328648"] = {name = "Preppy Capuchin Monkey", prices = {["default"] = 9.44, ["Ride"] = 42.58, ["Neon"] = 131.25, ["Neon|Ride"] = 141.86, ["Mega"] = 288.75, ["Mega|Ride"] = 338.79, ["Mega|Fly|Ride"] = 565.34}},
    ["rbxassetid://15921713413"] = {name = "Thorny Devil", prices = {["default"] = 2.63, ["Fly"] = 19.69, ["Ride"] = 19.69, ["Fly|Ride"] = 52.5, ["Neon"] = 20.88, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 697.08, ["Mega"] = 309.75, ["Mega|Ride"] = 449.66}},
    ["rbxassetid://16441364976"] = {name = "Gold Mahi Mahi", prices = {["default"] = 2.05, ["Fly"] = 26.24, ["Ride"] = 20.12, ["Fly|Ride"] = 84, ["Neon"] = 3.93, ["Neon|Ride"] = 25.41, ["Mega"] = 36.75, ["Mega|Ride"] = 124.69, ["Mega|Fly|Ride"] = 184.23}},
    ["rbxassetid://8077189117"] = {name = "Puffin", prices = {["default"] = 141.88, ["Fly"] = 202.86, ["Ride"] = 170.62, ["Fly|Ride"] = 213.23, ["Neon"] = 1231.32, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 603.75, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 8469.19, ["Mega|Fly|Ride"] = 3233.12}},
    ["rbxassetid://8663441120"] = {name = "Lunar Tiger", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 13.13, ["Fly|Ride"] = 48.7, ["Neon"] = 2.1, ["Neon|Ride"] = 19.06, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 30.19, ["Mega|Ride"] = 36.11, ["Mega|Fly|Ride"] = 114.95}},
    ["rbxassetid://17174216294"] = {name = "Skunk", prices = {["default"] = 6.55, ["Fly"] = 69.71, ["Ride"] = 69.57, ["Fly|Ride"] = 141.88, ["Neon"] = 49.23, ["Neon|Ride"] = 104.41, ["Neon|Fly|Ride"] = 282.63, ["Mega"] = 272.88, ["Mega|Ride"] = 234.94, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://13981141292"] = {name = "Kiwi", prices = {["default"] = 63.54, ["Ride"] = 65.72, ["Fly|Ride"] = 170.63, ["Neon"] = 350.39, ["Neon|Ride"] = 354.38, ["Neon|Fly|Ride"] = 421.31, ["Mega"] = 696.89, ["Mega|Ride"] = 812.44, ["Mega|Fly|Ride"] = 760.12}},
    ["rbxassetid://3409443617"] = {name = "Meerkat", prices = {["default"] = 154.83, ["Ride"] = 211.75, ["Fly|Ride"] = 281.59, ["Neon"] = 909.28, ["Neon|Ride"] = 441.74, ["Neon|Fly|Ride"] = 840, ["Mega|Fly|Ride"] = 2887.5}},
    ["rbxassetid://99042906016947"] = {name = "Seafoam Butterfly", prices = {["default"] = 7.88, ["Neon"] = 49.77, ["Neon|Ride"] = 99.52, ["Mega"] = 286.79, ["Mega|Ride"] = 406.88, ["Mega|Fly|Ride"] = 706.13}},
    ["rbxassetid://15504847683"] = {name = "Gingerbread Hare", prices = {["default"] = 10.5, ["Fly"] = 84.71, ["Ride"] = 118.13, ["Fly|Ride"] = 131.25, ["Neon"] = 78.75, ["Neon|Ride"] = 184.21, ["Neon|Fly|Ride"] = 190.55, ["Mega"] = 598.49, ["Mega|Ride"] = 895.8, ["Mega|Fly|Ride"] = 917.86}},
    ["rbxassetid://15302316802"] = {name = "Peppermint Penguin", prices = {["default"] = 840, ["Fly"] = 1439.82, ["Ride"] = 945, ["Fly|Ride"] = 1155, ["Neon|Ride"] = 4234.09, ["Neon|Fly|Ride"] = 3279.94, ["Mega|Fly|Ride"] = 12337.5}},
    ["rbxassetid://10318106124"] = {name = "Scarlet Butterfly", prices = {["default"] = 5.25, ["Fly"] = 16.51, ["Ride"] = 13.11, ["Fly|Ride"] = 45.94, ["Neon"] = 20.98, ["Neon|Fly"] = 111.57, ["Neon|Ride"] = 77.86, ["Neon|Fly|Ride"] = 188.43, ["Mega"] = 125.49, ["Mega|Fly"] = 565.34, ["Mega|Ride"] = 175.75, ["Mega|Fly|Ride"] = 330.31}},
    ["rbxassetid://14145989411"] = {name = "Toy Poodle", prices = {["default"] = 3.92, ["Fly"] = 13974.15, ["Ride"] = 35.43, ["Neon"] = 36.22, ["Neon|Ride"] = 63.52, ["Neon|Fly|Ride"] = 144.74, ["Mega"] = 346.5, ["Mega|Ride"] = 181.02, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://82833859118891"] = {name = "Snowy Mammoth", prices = {["default"] = 2.1, ["Fly"] = 90.63, ["Ride"] = 18.8, ["Fly|Ride"] = 42.33, ["Neon"] = 12.6, ["Neon|Ride"] = 30.54, ["Neon|Fly|Ride"] = 310.21, ["Mega"] = 39.38, ["Mega|Fly"] = 147.17, ["Mega|Ride"] = 139.76, ["Mega|Fly|Ride"] = 309.07}},
    ["rbxassetid://12917346501"] = {name = "Happy Duckling", prices = {["default"] = 14.43, ["Ride"] = 26.25, ["Fly|Ride"] = 124.93, ["Neon"] = 58.94, ["Neon|Ride"] = 76.13, ["Neon|Fly|Ride"] = 157.49, ["Mega"] = 312.38, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 380.63}},
    ["rbxassetid://7064993901"] = {name = "2021 Uplift Butterfly", prices = {["default"] = 3.94, ["Fly"] = 24.36, ["Ride"] = 18.12, ["Fly|Ride"] = 38.99, ["Neon"] = 23.3, ["Neon|Fly"] = 196.87, ["Neon|Ride"] = 32.83, ["Neon|Fly|Ride"] = 57.75, ["Mega"] = 169.36, ["Mega|Ride"] = 282.68, ["Mega|Fly|Ride"] = 216.65}},
    ["rbxassetid://10926054144"] = {name = "Slug", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Neon"] = 10.6, ["Neon|Fly"] = 13125, ["Neon|Ride"] = 23.25, ["Neon|Fly|Ride"] = 140.44, ["Mega"] = 61.66, ["Mega|Ride"] = 211.75}},
    ["rbxassetid://11571113906"] = {name = "Glacier Moth", prices = {["default"] = 141.86, ["Ride"] = 205.36, ["Fly|Ride"] = 262.56, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 1329.51, ["Mega|Fly|Ride"] = 2602.17}},
    ["rbxassetid://73641371341710"] = {name = "Ice Cube", prices = {["default"] = 2.1, ["Ride"] = 19.66, ["Neon"] = 5.92, ["Neon|Fly"] = 77.86, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 137.63, ["Mega"] = 76.13, ["Mega|Fly"] = 141.88, ["Mega|Ride"] = 90.57, ["Mega|Fly|Ride"] = 197.98}},
    ["rbxassetid://13077767764"] = {name = "Eel", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Neon"] = 59.07, ["Neon|Ride"] = 313.38, ["Neon|Fly|Ride"] = 109.22, ["Mega"] = 177.19, ["Mega|Ride"] = 164.99, ["Mega|Fly|Ride"] = 330.75}},
    ["rbxassetid://134995672989153"] = {name = "Hammerhead Shark", prices = {["default"] = 3.85, ["Fly"] = 47.25, ["Ride"] = 24.94, ["Neon"] = 14.44, ["Neon|Ride"] = 34.81, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 121.54, ["Mega|Ride"] = 173.51, ["Mega|Fly|Ride"] = 324.85}},
    ["rbxassetid://15555939727"] = {name = "Snow Monkey", prices = {["default"] = 94.47, ["Fly"] = 173.63, ["Ride"] = 150.94, ["Fly|Ride"] = 306.48, ["Neon"] = 310.21, ["Neon|Ride"] = 392.44, ["Neon|Fly|Ride"] = 546, ["Mega"] = 1693.85, ["Mega|Ride"] = 1693.85, ["Mega|Fly|Ride"] = 1207.5}},
    ["rbxassetid://11758575992"] = {name = "Water Rabbit", prices = {["default"] = 15.75, ["Ride"] = 39.38, ["Fly|Ride"] = 529.34, ["Neon"] = 93.96, ["Neon|Ride"] = 169.41, ["Neon|Fly|Ride"] = 353.56, ["Mega"] = 666.85, ["Mega|Ride"] = 446.25, ["Mega|Fly|Ride"] = 552.57}},
    ["rbxassetid://90987982535884"] = {name = "Great Pyrenees", prices = {["default"] = 14.42, ["Ride"] = 38.07, ["Fly|Ride"] = 61.42, ["Neon"] = 69.18, ["Neon|Ride"] = 70.94, ["Neon|Fly|Ride"] = 209.13, ["Mega"] = 435.75, ["Mega|Ride"] = 464.05, ["Mega|Fly|Ride"] = 431.82}},
    ["rbxassetid://84560154336174"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 31.37, ["Neon"] = 2.1, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 30.72, ["Mega"] = 27.53, ["Mega|Ride"] = 74.31}},
    ["rbxassetid://4506847061"] = {name = "Reindeer", prices = {["default"] = 57.25, ["Fly"] = 98.44, ["Ride"] = 103.59, ["Fly|Ride"] = 157.5, ["Neon"] = 312.29, ["Neon|Fly"] = 405.86, ["Neon|Ride"] = 284.34, ["Neon|Fly|Ride"] = 333.03, ["Mega|Fly|Ride"] = 721.88}},
    ["rbxassetid://98687388677942"] = {name = "Moonpine", prices = {["default"] = 2.1, ["Ride"] = 19.08, ["Neon"] = 3.94, ["Neon|Ride"] = 92.95, ["Neon|Fly|Ride"] = 588, ["Mega"] = 57.19}},
    ["rbxassetid://11109032702"] = {name = "Green Amazon", prices = {["default"] = 8.58, ["Fly"] = 132.45, ["Ride"] = 25.43, ["Fly|Ride"] = 57.52, ["Neon"] = 46.49, ["Neon|Ride"] = 70.94, ["Neon|Fly|Ride"] = 223.13, ["Mega"] = 380.63, ["Mega|Ride"] = 247.74, ["Mega|Fly|Ride"] = 313.95}},
    ["rbxassetid://3743730108"] = {name = "Black Panther", prices = {["default"] = 44.48, ["Ride"] = 69.98, ["Fly|Ride"] = 131.24, ["Neon"] = 195.09, ["Neon|Ride"] = 240.06, ["Neon|Fly|Ride"] = 327.8, ["Mega"] = 918.75, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 1031.15}},
    ["rbxassetid://3181727398"] = {name = "Chocolate Labrador", prices = {["default"] = 2.1, ["Fly"] = 11.79, ["Ride"] = 13.64, ["Fly|Ride"] = 25.56, ["Neon"] = 2.1, ["Neon|Fly"] = 27.55, ["Neon|Ride"] = 13.96, ["Neon|Fly|Ride"] = 30.15, ["Mega"] = 18.38, ["Mega|Fly"] = 32.83, ["Mega|Ride"] = 24.36, ["Mega|Fly|Ride"] = 56.65}},
    ["rbxassetid://134636987874448"] = {name = "Nebula Snake", prices = {["default"] = 2.63, ["Ride"] = 24.93, ["Fly|Ride"] = 98.65, ["Neon"] = 15.74, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 96.39, ["Mega"] = 184.23, ["Mega|Ride"] = 262.56, ["Mega|Fly|Ride"] = 247.74}},
    ["rbxassetid://13104122150"] = {name = "Hippo", prices = {["default"] = 10.02, ["Ride"] = 39.38, ["Neon"] = 124.94, ["Neon|Ride"] = 155.69, ["Neon|Fly|Ride"] = 620.4, ["Mega"] = 367.5, ["Mega|Ride"] = 503.87, ["Mega|Fly|Ride"] = 464.63}},
    ["rbxassetid://103821295208934"] = {name = "Black Rhino", prices = {["default"] = 2.1, ["Ride"] = 23.09, ["Fly|Ride"] = 211.75, ["Neon"] = 2.1, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 77.86, ["Mega"] = 16.54, ["Mega|Ride"] = 83.66, ["Mega|Fly|Ride"] = 331.42}},
    ["rbxassetid://14782580070"] = {name = "Undead Elk", prices = {["default"] = 3.09, ["Fly"] = 210, ["Ride"] = 20.67, ["Fly|Ride"] = 78.75, ["Neon"] = 27.54, ["Neon|Ride"] = 78.56, ["Neon|Fly|Ride"] = 282.63, ["Mega"] = 381.4, ["Mega|Fly"] = 787.5, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 446.17}},
    ["rbxassetid://8566683782"] = {name = "Giant Blue Scarab", prices = {["default"] = 10.02, ["Ride"] = 18.38, ["Fly|Ride"] = 58.1, ["Neon"] = 32.82, ["Neon|Ride"] = 96.34, ["Neon|Fly|Ride"] = 113.29, ["Mega|Fly|Ride"] = 420.37}},
    ["rbxassetid://14850232913"] = {name = "Cute-A-Cabra", prices = {["default"] = 3.34, ["Ride"] = 27.54, ["Fly|Ride"] = 78.33, ["Neon"] = 15.32, ["Neon|Fly"] = 699.57, ["Neon|Ride"] = 28.6, ["Mega"] = 157.47, ["Mega|Ride"] = 154.88, ["Mega|Fly|Ride"] = 244.01}},
    ["rbxassetid://15508248825"] = {name = "Eggnog Dog", prices = {["default"] = 7.88, ["Fly"] = 2117.31, ["Ride"] = 39.37, ["Fly|Ride"] = 301.88, ["Neon"] = 74.32, ["Neon|Ride"] = 188.42, ["Neon|Fly|Ride"] = 6196.22, ["Mega"] = 393.75, ["Mega|Ride"] = 374.73, ["Mega|Fly|Ride"] = 423.48}},
    ["rbxassetid://17822797244"] = {name = "Orange Betta Fish", prices = {["default"] = 2.1, ["Ride"] = 17.71, ["Fly|Ride"] = 126.26, ["Neon"] = 5.24, ["Neon|Ride"] = 39.38, ["Mega"] = 70.86, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 169.61}},
    ["rbxassetid://9922274393"] = {name = "Retired Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://103431939950304"] = {name = "Pink Dog", prices = {["default"] = 2.1, ["Ride"] = 42.36, ["Neon"] = 3.94, ["Mega"] = 23.51, ["Mega|Ride"] = 171.97, ["Mega|Fly|Ride"] = 422.42}},
    ["rbxassetid://15227882502"] = {name = "Christmas Future Egg", prices = {["default"] = 21}},
    ["rbxassetid://12597276740"] = {name = "Red Sand Dollar", prices = {["default"] = 42.35, ["Fly"] = 99.53, ["Ride"] = 67.1, ["Fly|Ride"] = 110.25, ["Neon"] = 210, ["Neon|Ride"] = 127.03, ["Neon|Fly|Ride"] = 1058.53, ["Mega|Ride"] = 1126.41, ["Mega|Fly|Ride"] = 750.75}},
    ["rbxassetid://136447612467002"] = {name = "Glyptodon Ducky", prices = {["default"] = 2.05, ["Fly|Ride"] = 141.88, ["Neon"] = 2.1, ["Neon|Ride"] = 28.86, ["Mega"] = 13.57, ["Mega|Ride"] = 42.35, ["Mega|Fly|Ride"] = 168}},
    ["rbxassetid://101033810950061"] = {name = "Sea Slug", prices = {["default"] = 451.33, ["Ride"] = 509.51, ["Fly|Ride"] = 589.32, ["Neon"] = 1552.87, ["Neon|Ride"] = 2047.19, ["Neon|Fly|Ride"] = 1968.75, ["Mega"] = 16938.36, ["Mega|Fly|Ride"] = 5639.42}},
    ["rbxassetid://14353536658"] = {name = "Birthday Butterfly 2023", prices = {["default"] = 3.5, ["Fly"] = 14.44, ["Ride"] = 26.25, ["Fly|Ride"] = 65.63, ["Neon"] = 24.94, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 109.22, ["Mega"] = 196.88, ["Mega|Ride"] = 282.68, ["Mega|Fly|Ride"] = 517.79}},
    ["rbxassetid://9938967851"] = {name = "Tan Chow-Chow", prices = {["default"] = 3.82, ["Fly"] = 91.88, ["Ride"] = 17.07, ["Fly|Ride"] = 36.75, ["Neon"] = 15.23, ["Neon|Ride"] = 37.27, ["Neon|Fly|Ride"] = 62.75, ["Mega"] = 137.64, ["Mega|Ride"] = 137.82, ["Mega|Fly|Ride"] = 190.32}},
    ["rbxassetid://14448124117"] = {name = "Chipmunk", prices = {["default"] = 12.95, ["Ride"] = 59.07, ["Fly|Ride"] = 59.07, ["Neon"] = 60.93, ["Neon|Ride"] = 110.1, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 475.34, ["Mega|Ride"] = 446.25, ["Mega|Fly|Ride"] = 506.63}},
    ["rbxassetid://13104108894"] = {name = "Lammergeier", prices = {["default"] = 2.43, ["Fly"] = 23.63, ["Ride"] = 12.7, ["Fly|Ride"] = 393.75, ["Neon"] = 19.66, ["Neon|Ride"] = 70.94, ["Mega"] = 131.25, ["Mega|Ride"] = 143.99, ["Mega|Fly|Ride"] = 708.75}},
    ["rbxassetid://14446659851"] = {name = "Raccoon", prices = {["default"] = 5.75, ["Ride"] = 57.17, ["Fly|Ride"] = 157.5, ["Neon"] = 72.19, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 544.09, ["Mega"] = 363.57, ["Mega|Ride"] = 210, ["Mega|Fly|Ride"] = 451}},
    ["rbxassetid://84477079324217"] = {name = "Peachick", prices = {["default"] = 3.66, ["Fly"] = 105, ["Ride"] = 22.05, ["Fly|Ride"] = 59.07, ["Neon"] = 11.68, ["Neon|Ride"] = 61.41, ["Neon|Fly|Ride"] = 124.32, ["Mega"] = 169.32, ["Mega|Fly"] = 489.11, ["Mega|Ride"] = 275.63, ["Mega|Fly|Ride"] = 310.23}},
    ["rbxassetid://9718162456"] = {name = "Donkey", prices = {["default"] = 2.05, ["Fly"] = 28.61, ["Ride"] = 15.73, ["Fly|Ride"] = 76.23, ["Neon"] = 2.1, ["Neon|Fly"] = 41.99, ["Neon|Ride"] = 11.63, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 12.99, ["Mega|Fly"] = 37.07, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 109.23}},
    ["rbxassetid://93800993117604"] = {name = "Love Bird", prices = {["default"] = 7.03, ["Fly"] = 69.71, ["Ride"] = 38.69, ["Fly|Ride"] = 157.94, ["Neon"] = 32.82, ["Neon|Fly"] = 388.04, ["Neon|Ride"] = 60.35, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 114.58, ["Mega|Ride"] = 224.45, ["Mega|Fly|Ride"] = 366.19}},
    ["rbxassetid://13665143675"] = {name = "Lion Cub", prices = {["default"] = 278.25, ["Ride"] = 260.98, ["Fly|Ride"] = 315, ["Neon"] = 1480.5, ["Neon|Ride"] = 989.63, ["Neon|Fly|Ride"] = 1181.25, ["Mega|Fly|Ride"] = 4048.74}},
    ["rbxassetid://13883284001"] = {name = "Ice Cream Hermit Crab", prices = {["default"] = 63.41, ["Ride"] = 108.94, ["Fly|Ride"] = 7763.07, ["Neon"] = 262.5, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 635.2, ["Mega"] = 2823.42, ["Mega|Ride"] = 3360, ["Mega|Fly|Ride"] = 1516.92}},
    ["rbxassetid://8938701212"] = {name = "Woodpecker", prices = {["default"] = 2.1, ["Fly"] = 40.68, ["Ride"] = 11.82, ["Fly|Ride"] = 39.31, ["Neon"] = 13.13, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 57.19, ["Mega|Fly"] = 210.69, ["Mega|Ride"] = 92.12, ["Mega|Fly|Ride"] = 156.66}},
    ["rbxassetid://4800190034"] = {name = "Toucan", prices = {["default"] = 2.1, ["Fly"] = 16.95, ["Ride"] = 15.75, ["Fly|Ride"] = 36.01, ["Neon"] = 3.93, ["Neon|Fly"] = 23.25, ["Neon|Ride"] = 16.54, ["Neon|Fly|Ride"] = 52.53, ["Mega"] = 60.35, ["Mega|Fly"] = 141.88, ["Mega|Ride"] = 93.19, ["Mega|Fly|Ride"] = 131.24}},
    ["rbxassetid://15886122789"] = {name = "Deathstalker Scorpion", prices = {["default"] = 3.15, ["Ride"] = 17.05, ["Fly|Ride"] = 98.44, ["Neon"] = 14.43, ["Neon|Fly|Ride"] = 211.72, ["Mega"] = 118.13, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 171.97}},
    ["rbxassetid://12139402705"] = {name = "Sheeeeep", prices = {["default"] = 224.23, ["Fly"] = 348.53, ["Ride"] = 254.09, ["Fly|Ride"] = 341.57, ["Neon"] = 1217.31, ["Neon|Ride"] = 1085.11, ["Neon|Fly|Ride"] = 1103.82, ["Mega|Fly|Ride"] = 4361.64}},
    ["rbxassetid://7126720389"] = {name = "Hydra", prices = {["default"] = 2.1, ["Fly"] = 16.26, ["Ride"] = 13.12, ["Fly|Ride"] = 32.82, ["Neon"] = 11.81, ["Neon|Fly"] = 155.69, ["Neon|Ride"] = 23.55, ["Neon|Fly|Ride"] = 60.38, ["Mega"] = 199.87, ["Mega|Ride"] = 265.73, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://17662289865"] = {name = "Punk Pony", prices = {["default"] = 3.92, ["Fly|Ride"] = 211.75, ["Neon"] = 15.63, ["Neon|Ride"] = 31.38, ["Neon|Fly|Ride"] = 211.72, ["Mega"] = 109.23, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 225.42}},
    ["rbxassetid://84009422958505"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 196.88, ["Ride"] = 77.85, ["Neon"] = 4.64, ["Neon|Ride"] = 65.63, ["Mega"] = 35.44, ["Mega|Ride"] = 65.65, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://9473352533"] = {name = "Space Whale", prices = {["default"] = 10.56, ["Fly"] = 39.67, ["Ride"] = 19.69, ["Fly|Ride"] = 55.13, ["Neon"] = 74.37, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 124.92, ["Mega"] = 741.46, ["Mega|Ride"] = 325.02, ["Mega|Fly|Ride"] = 382.82}},
    ["rbxassetid://71528203783155"] = {name = "Pupcake", prices = {["default"] = 41.92, ["Ride"] = 70.95, ["Fly|Ride"] = 169.15, ["Neon"] = 89.03, ["Neon|Ride"] = 131.3, ["Neon|Fly|Ride"] = 234.94, ["Mega"] = 379.32, ["Mega|Fly"] = 2223.17, ["Mega|Ride"] = 601.33, ["Mega|Fly|Ride"] = 522.63}},
    ["rbxassetid://4440867010"] = {name = "Drake", prices = {["default"] = 23.63, ["Fly"] = 155.68, ["Ride"] = 43.32, ["Fly|Ride"] = 62.47, ["Neon"] = 380.61, ["Neon|Ride"] = 165.52, ["Neon|Fly|Ride"] = 199.37, ["Mega"] = 1043.84, ["Mega|Ride"] = 945, ["Mega|Fly|Ride"] = 590.75}},
    ["rbxassetid://9708962205"] = {name = "Parakeet", prices = {["default"] = 2.05, ["Fly"] = 12.71, ["Ride"] = 11.82, ["Fly|Ride"] = 42.36, ["Neon"] = 2.1, ["Neon|Fly"] = 19.67, ["Neon|Ride"] = 15.89, ["Neon|Fly|Ride"] = 32.74, ["Mega"] = 15.96, ["Mega|Ride"] = 36.28, ["Mega|Fly|Ride"] = 98.44}},
    ["rbxassetid://4883302468"] = {name = "Shrew", prices = {["default"] = 150.14, ["Fly"] = 236.23, ["Ride"] = 199.29, ["Fly|Ride"] = 242.82, ["Neon"] = 755.67, ["Neon|Ride"] = 589.32, ["Neon|Fly|Ride"] = 783.57, ["Mega|Fly|Ride"] = 3246.88}},
    ["rbxassetid://11507151679"] = {name = "Irish Elk", prices = {["default"] = 6.57, ["Fly"] = 31.5, ["Ride"] = 32.82, ["Fly|Ride"] = 101.64, ["Neon"] = 67.65, ["Neon|Ride"] = 70.94, ["Mega"] = 705.07, ["Mega|Ride"] = 452.29, ["Mega|Fly|Ride"] = 486.99}},
    ["rbxassetid://17163957321"] = {name = "Blue Jay", prices = {["default"] = 2.1, ["Fly"] = 15.87, ["Ride"] = 13.13, ["Fly|Ride"] = 59.07, ["Neon"] = 7.88, ["Neon|Fly|Ride"] = 70.94, ["Mega"] = 61.69, ["Mega|Fly"] = 111.57, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 144.78}},
    ["rbxassetid://8705079225"] = {name = "Abyssinian Cat", prices = {["default"] = 2.1, ["Fly"] = 28.61, ["Ride"] = 15.53, ["Fly|Ride"] = 42.62, ["Neon"] = 2.1, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 60.38, ["Mega"] = 15.75, ["Mega|Fly"] = 121.76, ["Mega|Ride"] = 37.27, ["Mega|Fly|Ride"] = 104.82}},
    ["rbxassetid://17059483392"] = {name = "Velociraptor", prices = {["default"] = 2.1, ["Ride"] = 27.55, ["Fly|Ride"] = 141.88, ["Neon"] = 10.5, ["Neon|Ride"] = 49.77, ["Neon|Fly|Ride"] = 104.81, ["Mega"] = 131.25, ["Mega|Fly|Ride"] = 478.7}},
    ["rbxassetid://16548686870"] = {name = "Hamster", prices = {["default"] = 6.56, ["Fly"] = 21.19, ["Ride"] = 24.36, ["Fly|Ride"] = 64.31, ["Neon"] = 32.82, ["Neon|Ride"] = 39.79, ["Neon|Fly|Ride"] = 94.4, ["Mega"] = 262.56, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 295.31}},
    ["rbxassetid://13883285383"] = {name = "Castle Hermit Crab", prices = {["default"] = 5.91, ["Ride"] = 39.38, ["Neon"] = 15.74, ["Neon|Ride"] = 139.42, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 275.63, ["Mega|Ride"] = 199.85, ["Mega|Fly|Ride"] = 291.38}},
    ["rbxassetid://82240382561696"] = {name = "Cocoadile", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 423.42, ["Mega"] = 15.9, ["Mega|Fly|Ride"] = 117.84}},
    ["rbxassetid://74702714943302"] = {name = "Grave Owl", prices = {["default"] = 5.24, ["Ride"] = 24.73, ["Fly|Ride"] = 95.29, ["Neon"] = 17.1, ["Neon|Fly"] = 102.27, ["Neon|Ride"] = 38.74, ["Neon|Fly|Ride"] = 113.25, ["Mega"] = 113.29, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 244.56}},
    ["rbxassetid://97556530589327"] = {name = "Bison", prices = {["default"] = 2.1, ["Ride"] = 31.38, ["Neon"] = 3.03, ["Neon|Ride"] = 63.51, ["Mega"] = 19.67, ["Mega|Ride"] = 56.41, ["Mega|Fly|Ride"] = 155.67}},
    ["rbxassetid://11694855214"] = {name = "Shetland Pony Dark Brown", prices = {["default"] = 2.1, ["Fly"] = 39.95, ["Ride"] = 17.07, ["Neon"] = 5.46, ["Neon|Fly"] = 70.94, ["Neon|Ride"] = 20.6, ["Neon|Fly|Ride"] = 66.7, ["Mega"] = 41.4, ["Mega|Ride"] = 56.1, ["Mega|Fly|Ride"] = 195.57}},
    ["rbxassetid://14398823196"] = {name = "Alpaca", prices = {["default"] = 1088.07, ["Ride"] = 1050, ["Fly|Ride"] = 1233.75, ["Neon|Fly|Ride"] = 5017.39, ["Mega"] = 17062.5, ["Mega|Fly|Ride"] = 15243.46}},
    ["rbxassetid://5721843716"] = {name = "Pterodactyl", prices = {["default"] = 2.1, ["Fly"] = 14.13, ["Ride"] = 12.75, ["Fly|Ride"] = 28.88, ["Neon"] = 16.68, ["Neon|Fly"] = 35.44, ["Neon|Ride"] = 23.25, ["Neon|Fly|Ride"] = 70.88, ["Mega"] = 141.88, ["Mega|Ride"] = 190.58, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://82057257613990"] = {name = "Unicorn Ducky", prices = {["default"] = 2.05, ["Ride"] = 105.89, ["Fly|Ride"] = 70.95, ["Neon"] = 4.86, ["Neon|Ride"] = 32.38, ["Mega"] = 41.3, ["Mega|Fly"] = 315, ["Mega|Ride"] = 197.95, ["Mega|Fly|Ride"] = 303.19}},
    ["rbxassetid://4708551366"] = {name = "Frog", prices = {["default"] = 4.85, ["Ride"] = 18.52, ["Fly|Ride"] = 49.87, ["Neon"] = 23.5, ["Neon|Ride"] = 28.03, ["Neon|Fly|Ride"] = 99.7, ["Mega"] = 380.07, ["Mega|Ride"] = 228.38, ["Mega|Fly|Ride"] = 339.94}},
    ["rbxassetid://4800189682"] = {name = "Starfish", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 12.08, ["Fly|Ride"] = 33.06, ["Neon"] = 4.34, ["Neon|Fly"] = 23.63, ["Neon|Ride"] = 12.77, ["Neon|Fly|Ride"] = 56.43, ["Mega"] = 56.21, ["Mega|Fly"] = 148.23, ["Mega|Ride"] = 76.13, ["Mega|Fly|Ride"] = 143.07}},
    ["rbxassetid://16736753854"] = {name = "Candy Cane Snail", prices = {["default"] = 30.19, ["Fly"] = 141.88, ["Ride"] = 141.88, ["Fly|Ride"] = 371.8, ["Neon"] = 247.7, ["Neon|Ride"] = 341.25, ["Mega"] = 769.13, ["Mega|Ride"] = 724.5, ["Mega|Fly|Ride"] = 988.8}},
    ["rbxassetid://10393730410"] = {name = "Orca", prices = {["default"] = 2.1, ["Fly"] = 28.61, ["Ride"] = 12.78, ["Fly|Ride"] = 62.25, ["Neon"] = 5.8, ["Neon|Ride"] = 26.25, ["Mega"] = 55.13, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 224.45}},
    ["rbxassetid://111642509798043"] = {name = "Toxic Kaijunior", prices = {["default"] = 2.1, ["Fly"] = 73.5, ["Ride"] = 17.07, ["Fly|Ride"] = 92.96, ["Neon"] = 17.45, ["Neon|Fly"] = 46.49, ["Neon|Ride"] = 41.29, ["Neon|Fly|Ride"] = 121.53, ["Mega"] = 131.25, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 137.82}},
    ["rbxassetid://14146181621"] = {name = "Tawny Frogmouth", prices = {["default"] = 2.1, ["Ride"] = 131.24, ["Fly|Ride"] = 65.63, ["Neon"] = 16.7, ["Neon|Fly"] = 62.75, ["Neon|Ride"] = 282.63, ["Mega"] = 113.29, ["Mega|Ride"] = 131.25}},
    ["rbxassetid://9474010501"] = {name = "Ribbon Seal", prices = {["default"] = 2.05, ["Fly"] = 19.69, ["Ride"] = 11.61, ["Fly|Ride"] = 49.77, ["Neon"] = 3.26, ["Neon|Ride"] = 17.45, ["Neon|Fly|Ride"] = 87.94, ["Mega"] = 28.88, ["Mega|Fly"] = 108.94, ["Mega|Ride"] = 39.37, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://6776872152"] = {name = "Red Squirrel", prices = {["default"] = 12.44, ["Fly"] = 15.74, ["Ride"] = 22.32, ["Fly|Ride"] = 34.13, ["Neon"] = 69.87, ["Neon|Ride"] = 78.35, ["Neon|Fly|Ride"] = 131.24, ["Mega"] = 395.95, ["Mega|Ride"] = 282.68, ["Mega|Fly|Ride"] = 392.56}},
    ["rbxassetid://84140820920420"] = {name = "Siamese Cat", prices = {["default"] = 773.59, ["Ride"] = 892.84, ["Fly|Ride"] = 967.32, ["Neon"] = 1904.44, ["Neon|Ride"] = 1704.93, ["Neon|Fly|Ride"] = 2046.19, ["Mega"] = 7764.12, ["Mega|Ride"] = 6351.9, ["Mega|Fly|Ride"] = 4790.62}},
    ["rbxassetid://3181727773"] = {name = "Bunny", prices = {["default"] = 2.05, ["Fly"] = 17.28, ["Ride"] = 12.75, ["Fly|Ride"] = 31.78, ["Neon"] = 2.49, ["Neon|Fly"] = 28.6, ["Neon|Ride"] = 16.01, ["Neon|Fly|Ride"] = 36.75, ["Mega"] = 40.69, ["Mega|Ride"] = 67.77, ["Mega|Fly|Ride"] = 124.69}},
    ["rbxassetid://17120012859"] = {name = "Praying Mantis", prices = {["default"] = 3.71, ["Ride"] = 17.07, ["Fly|Ride"] = 116.82, ["Neon"] = 23.6, ["Neon|Ride"] = 126, ["Neon|Fly|Ride"] = 145.68, ["Mega"] = 157.5, ["Mega|Ride"] = 168.41, ["Mega|Fly|Ride"] = 193.75}},
    ["rbxassetid://4440866528"] = {name = "Turkey", prices = {["default"] = 47.24, ["Fly"] = 117.52, ["Ride"] = 78.75, ["Fly|Ride"] = 110.15, ["Neon"] = 459.38, ["Neon|Ride"] = 415.83, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 2944.17, ["Mega|Fly|Ride"] = 2040.94}},
    ["rbxassetid://9287841987"] = {name = "Black Springer Spaniel", prices = {["default"] = 27.48, ["Ride"] = 42.35, ["Fly|Ride"] = 98.44, ["Neon"] = 141.86, ["Neon|Ride"] = 139.42, ["Neon|Fly|Ride"] = 706.05, ["Mega"] = 638.51, ["Mega|Ride"] = 508.16, ["Mega|Fly|Ride"] = 757.52}},
    ["rbxassetid://87613898139280"] = {name = "Ranger Beaver", prices = {["default"] = 8.29, ["Ride"] = 42.36, ["Fly|Ride"] = 197.98, ["Neon"] = 51.14, ["Neon|Ride"] = 99.05, ["Neon|Fly|Ride"] = 141.86, ["Mega"] = 328.13, ["Mega|Ride"] = 452.71, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://88389663444803"] = {name = "Mirai Moth", prices = {["default"] = 20.71, ["Ride"] = 112.35, ["Neon"] = 59.07, ["Neon|Ride"] = 356.68, ["Neon|Fly|Ride"] = 463.32, ["Mega"] = 306.48, ["Mega|Ride"] = 430.88, ["Mega|Fly|Ride"] = 532.23}},
    ["rbxassetid://128469688002747"] = {name = "Moonlight Moth", prices = {["default"] = 23.63, ["Fly|Ride"] = 131.25, ["Neon"] = 207.61, ["Neon|Ride"] = 282.63, ["Neon|Fly|Ride"] = 347.22, ["Mega"] = 654.29, ["Mega|Ride"] = 446.25, ["Mega|Fly|Ride"] = 728.38}},
    ["rbxassetid://13936753561"] = {name = "Dylan", prices = {["default"] = 4.7}},
    ["rbxassetid://10606175827"] = {name = "Koi Carp", prices = {["default"] = 3.19, ["Ride"] = 26.24, ["Neon"] = 38.04, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 35.85, ["Neon|Fly|Ride"] = 98.44, ["Mega"] = 168.33, ["Mega|Ride"] = 169.4, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://84529929751558"] = {name = "Old King Coal", prices = {["default"] = 3.82, ["Neon"] = 28.88, ["Mega"] = 706.13}},
    ["rbxassetid://11706110842"] = {name = "Snowball Pet", prices = {["default"] = 39.32, ["Fly"] = 105.87, ["Ride"] = 62.75, ["Fly|Ride"] = 126.87, ["Neon"] = 229.69, ["Neon|Ride"] = 184.02, ["Neon|Fly|Ride"] = 277.35, ["Mega"] = 565.34, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 601.85}},
    ["rbxassetid://6404812664"] = {name = "Ladybug", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 13.13, ["Fly|Ride"] = 31.18, ["Neon"] = 22.24, ["Neon|Fly"] = 39.72, ["Neon|Ride"] = 24.92, ["Neon|Fly|Ride"] = 60.31, ["Mega"] = 98.44, ["Mega|Ride"] = 223.13, ["Mega|Fly|Ride"] = 216.56}},
    ["rbxassetid://95046891836017"] = {name = "Clover Cow", prices = {["default"] = 3.86, ["Fly"] = 211.75, ["Ride"] = 22.32, ["Fly|Ride"] = 91.88, ["Neon"] = 10.49, ["Neon|Fly"] = 2323.54, ["Neon|Ride"] = 35.35, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 131.51, ["Mega|Ride"] = 141.75, ["Mega|Fly|Ride"] = 148.74}},
    ["rbxassetid://123759251940984"] = {name = "Oakee Knight", prices = {["default"] = 2.1, ["Neon"] = 3.94, ["Mega"] = 30.19, ["Mega|Ride"] = 169.4}},
    ["rbxassetid://9287842106"] = {name = "Brown Springer Spaniel", prices = {["default"] = 35.44, ["Fly"] = 148.32, ["Ride"] = 40.17, ["Fly|Ride"] = 105.89, ["Neon"] = 124.32, ["Neon|Ride"] = 184.89, ["Neon|Fly|Ride"] = 211.72, ["Mega"] = 1312.5, ["Mega|Ride"] = 660.61, ["Mega|Fly|Ride"] = 576.18}},
    ["rbxassetid://83890934284839"] = {name = "Zeopod", prices = {["default"] = 2.1, ["Ride"] = 28.72, ["Fly|Ride"] = 70.95, ["Neon"] = 5.97, ["Neon|Fly"] = 145.69, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 223.13, ["Mega"] = 84}},
    ["rbxassetid://107096792267421"] = {name = "General Sheepdog", prices = {["default"] = 7.88, ["Ride"] = 186.54, ["Neon"] = 76.13, ["Neon|Ride"] = 141.74, ["Neon|Fly|Ride"] = 296.4, ["Mega"] = 320.25, ["Mega|Ride"] = 248.07, ["Mega|Fly|Ride"] = 562.16}},
    ["rbxassetid://5721844511"] = {name = "Woolly Mammoth", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 15.74, ["Fly|Ride"] = 52.5, ["Neon"] = 7.87, ["Neon|Ride"] = 18.32, ["Neon|Fly|Ride"] = 58.97, ["Mega|Ride"] = 236.25, ["Mega|Fly|Ride"] = 281.54}},
    ["rbxassetid://8143039445"] = {name = "Summer Walrus", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 18.25, ["Neon"] = 78.36, ["Neon|Fly"] = 36.01, ["Neon|Ride"] = 127.03, ["Mega"] = 288.75, ["Mega|Ride"] = 325.02, ["Mega|Fly|Ride"] = 421.98}},
    ["rbxassetid://136696735147963"] = {name = "Chilling Spider", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Neon"] = 24.36, ["Neon|Ride"] = 95.64, ["Neon|Fly|Ride"] = 211.72, ["Mega"] = 196.88, ["Mega|Ride"] = 261.19, ["Mega|Fly|Ride"] = 312.32}},
    ["rbxassetid://133768672320906"] = {name = "Catte", prices = {["default"] = 21.67, ["Ride"] = 105.89, ["Fly|Ride"] = 281.61, ["Neon"] = 158.81, ["Neon|Ride"] = 310.21, ["Mega"] = 960.21, ["Mega|Ride"] = 925.26, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://12139319231"] = {name = "Feesh", prices = {["default"] = 17.28, ["Ride"] = 38.96, ["Neon"] = 102.38, ["Neon|Ride"] = 141.86, ["Mega"] = 988.8, ["Mega|Ride"] = 767.82, ["Mega|Fly|Ride"] = 450.19}},
    ["rbxassetid://13685039170"] = {name = "Lobster", prices = {["default"] = 4.69, ["Ride"] = 105, ["Neon"] = 22.3, ["Mega"] = 334.69, ["Mega|Ride"] = 421.36, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://87668315398037"] = {name = "Mecha R4BBIT", prices = {["default"] = 23.3, ["Ride"] = 105, ["Fly|Ride"] = 210, ["Neon"] = 59.06, ["Neon|Ride"] = 846.83, ["Neon|Fly|Ride"] = 304.4, ["Mega"] = 477.74, ["Mega|Ride"] = 528.28, ["Mega|Fly|Ride"] = 558.98}},
    ["rbxassetid://120262676323297"] = {name = "Kelp Hunter", prices = {["default"] = 4.41, ["Ride"] = 127.05, ["Neon"] = 48.7, ["Mega"] = 706.13, ["Mega|Fly|Ride"] = 565.34}},
    ["rbxassetid://12403864254"] = {name = "Gorilla", prices = {["default"] = 2.1, ["Fly"] = 22.84, ["Ride"] = 14.15, ["Fly|Ride"] = 49.6, ["Neon"] = 6.99, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 21.18, ["Neon|Fly|Ride"] = 59.06, ["Mega"] = 31.34, ["Mega|Ride"] = 52.49, ["Mega|Fly|Ride"] = 144.37}},
    ["rbxassetid://124908510040897"] = {name = "Mistletroll", prices = {["default"] = 3.93, ["Ride"] = 21.19, ["Neon"] = 13.13, ["Neon|Fly"] = 464.71, ["Neon|Ride"] = 84.69, ["Neon|Fly|Ride"] = 145.69, ["Mega"] = 143.19, ["Mega|Ride"] = 155.71, ["Mega|Fly|Ride"] = 367.37}},
    ["rbxassetid://11189235896"] = {name = "Persian Cat", prices = {["default"] = 2.05, ["Fly"] = 27.57, ["Ride"] = 15.91, ["Fly|Ride"] = 50.93, ["Neon"] = 2.61, ["Neon|Fly"] = 33.71, ["Neon|Ride"] = 23.3, ["Neon|Fly|Ride"] = 63.52, ["Mega"] = 31.48, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 142.85}},
    ["rbxassetid://14457148635"] = {name = "Magma Snail", prices = {["default"] = 2.63, ["Ride"] = 23.09, ["Fly|Ride"] = 65.63, ["Neon"] = 15.12, ["Neon|Ride"] = 108.26, ["Neon|Fly|Ride"] = 141.86, ["Mega"] = 303.85, ["Mega|Ride"] = 241.68, ["Mega|Fly|Ride"] = 282.68}},
    ["rbxassetid://11694853423"] = {name = "Shetland Pony White", prices = {["default"] = 2.52, ["Ride"] = 28.6, ["Fly|Ride"] = 77.86, ["Neon"] = 37.07, ["Neon|Ride"] = 84.69, ["Mega"] = 423.48, ["Mega|Fly|Ride"] = 929.51}},
    ["rbxassetid://4621220568"] = {name = "Rat", prices = {["default"] = 4.46, ["Ride"] = 13.13, ["Neon"] = 18.38, ["Neon|Fly"] = 105.69, ["Neon|Ride"] = 31.38, ["Neon|Fly|Ride"] = 78.35, ["Mega"] = 247.74, ["Mega|Ride"] = 244.11, ["Mega|Fly|Ride"] = 250.46}},
    ["rbxassetid://8938702150"] = {name = "Pine Marten", prices = {["default"] = 2.1, ["Fly"] = 33.71, ["Ride"] = 17.43, ["Fly|Ride"] = 59.07, ["Neon"] = 14.39, ["Neon|Ride"] = 79.41, ["Neon|Fly|Ride"] = 146.4, ["Mega"] = 102.53, ["Mega|Ride"] = 415.01, ["Mega|Fly|Ride"] = 419.24}},
    ["rbxassetid://120359009390464"] = {name = "Turtle Doves", prices = {["default"] = 6.57, ["Fly"] = 131.25, ["Ride"] = 23.63, ["Fly|Ride"] = 145.69, ["Neon"] = 22.1, ["Neon|Fly"] = 437.07, ["Neon|Ride"] = 42.36, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 78.68, ["Mega|Fly"] = 353.6, ["Mega|Ride"] = 137.79, ["Mega|Fly|Ride"] = 278.78}},
    ["rbxassetid://71032455578324"] = {name = "Chihuahua", prices = {["default"] = 4.25, ["Ride"] = 54.41, ["Fly|Ride"] = 70.95, ["Neon"] = 23.63, ["Neon|Ride"] = 99.75, ["Neon|Fly|Ride"] = 229.68, ["Mega"] = 242.82, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 282.35}},
    ["rbxassetid://11505487641"] = {name = "Ram", prices = {["default"] = 46.12, ["Fly"] = 99.53, ["Ride"] = 73.5, ["Fly|Ride"] = 195.57, ["Neon"] = 196.87, ["Neon|Ride"] = 241.38, ["Neon|Fly|Ride"] = 420, ["Mega"] = 993.41, ["Mega|Ride"] = 945, ["Mega|Fly|Ride"] = 900.38}},
    ["rbxassetid://117821626163847"] = {name = "Chanekeh", prices = {["default"] = 2.1, ["Ride"] = 17.48, ["Neon"] = 2.1, ["Neon|Ride"] = 19.69, ["Mega"] = 22.53, ["Mega|Fly"] = 84.71, ["Mega|Ride"] = 45.53, ["Mega|Fly|Ride"] = 99.75}},
    ["rbxassetid://14266737982"] = {name = "Cassowary", prices = {["default"] = 12.71, ["Ride"] = 131.25, ["Neon"] = 85.26, ["Mega"] = 520.42, ["Mega|Fly|Ride"] = 846.93}},
    ["rbxassetid://13693650831"] = {name = "Leopard Shark", prices = {["default"] = 44.63, ["Ride"] = 92.12, ["Fly|Ride"] = 1036.43, ["Neon"] = 196.87, ["Neon|Ride"] = 354.62, ["Neon|Fly|Ride"] = 423.42, ["Mega|Ride"] = 1270.4, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://100909868233186"] = {name = "Kappakid", prices = {["default"] = 7.88, ["Fly"] = 190.32, ["Ride"] = 26.25, ["Fly|Ride"] = 89.18, ["Neon"] = 23.12, ["Neon|Ride"] = 43.88, ["Neon|Fly|Ride"] = 72.19, ["Mega"] = 197.24, ["Mega|Ride"] = 213.57, ["Mega|Fly|Ride"] = 238.22}},
    ["rbxassetid://127061844219486"] = {name = "Patchy Bear", prices = {["default"] = 2.1, ["Fly"] = 157.5, ["Ride"] = 15.9, ["Neon"] = 3.94, ["Neon|Ride"] = 23.3, ["Mega"] = 15.57, ["Mega|Ride"] = 37.07, ["Mega|Fly|Ride"] = 101.07}},
    ["rbxassetid://6998402749"] = {name = "Merhorse", prices = {["default"] = 2.1, ["Fly"] = 11.82, ["Ride"] = 13.96, ["Fly|Ride"] = 36.75, ["Neon"] = 11.64, ["Neon|Fly"] = 74.37, ["Neon|Ride"] = 22.03, ["Neon|Fly|Ride"] = 74.11, ["Mega"] = 141.88, ["Mega|Fly"] = 211.75, ["Mega|Ride"] = 85.32, ["Mega|Fly|Ride"] = 211.03}},
    ["rbxassetid://3181727196"] = {name = "Beaver", prices = {["default"] = 2.1, ["Fly"] = 15.65, ["Ride"] = 16.95, ["Fly|Ride"] = 46.41, ["Neon"] = 3.94, ["Neon|Fly"] = 77.38, ["Neon|Ride"] = 31.38, ["Neon|Fly|Ride"] = 86.61, ["Mega"] = 18.38, ["Mega|Ride"] = 69.57, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://10377935981"] = {name = "Badger", prices = {["default"] = 2.05, ["Ride"] = 15.63, ["Fly|Ride"] = 93.19, ["Neon"] = 3.29, ["Neon|Fly"] = 42.36, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 98.44, ["Mega"] = 28.86, ["Mega|Fly"] = 168, ["Mega|Ride"] = 39.35, ["Mega|Fly|Ride"] = 131.13}},
    ["rbxassetid://118143096743818"] = {name = "Granny Wolf", prices = {["default"] = 2.05, ["Ride"] = 19.69, ["Neon"] = 2.1, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 81.38, ["Mega"] = 17.07, ["Mega|Fly|Ride"] = 309.75}},
    ["rbxassetid://18819382634"] = {name = "Singularity Beetle", prices = {["default"] = 5.12, ["Ride"] = 157.5, ["Fly|Ride"] = 359.96, ["Neon"] = 39.38, ["Neon|Ride"] = 44.63, ["Neon|Fly|Ride"] = 635.13, ["Mega"] = 174.57, ["Mega|Ride"] = 141.88, ["Mega|Fly|Ride"] = 915.48}},
    ["rbxassetid://13664716167"] = {name = "Ostrich", prices = {["default"] = 13.13, ["Ride"] = 37.07, ["Fly|Ride"] = 156.86, ["Neon"] = 40.25, ["Neon|Fly"] = 70.94, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 426.41, ["Mega|Ride"] = 262.49, ["Mega|Fly|Ride"] = 364.88}},
    ["rbxassetid://3710822879"] = {name = "Penguin", prices = {["default"] = 5.99, ["Fly"] = 15.74, ["Ride"] = 19.66, ["Fly|Ride"] = 45.52, ["Neon"] = 39.52, ["Neon|Fly"] = 31.38, ["Neon|Ride"] = 37.32, ["Neon|Fly|Ride"] = 81.36, ["Mega"] = 290.09, ["Mega|Ride"] = 367.37, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://12778628745"] = {name = "Chef Gorilla", prices = {["default"] = 92.93, ["Ride"] = 98.86, ["Fly|Ride"] = 196.87, ["Neon"] = 388.04, ["Neon|Ride"] = 523.98, ["Mega"] = 1327.56, ["Mega|Ride"] = 1496.95, ["Mega|Fly|Ride"] = 1269.33}},
    ["rbxassetid://138841259551372"] = {name = "Vermilion Butterfly", prices = {["default"] = 8.35, ["Fly"] = 77.84, ["Ride"] = 46.49, ["Fly|Ride"] = 155.71, ["Neon"] = 49.83, ["Neon|Fly"] = 127.03, ["Mega"] = 539.17, ["Mega|Fly"] = 650.02, ["Mega|Ride"] = 572.92}},
    ["rbxassetid://3181727125"] = {name = "Snow Puma", prices = {["default"] = 2.05, ["Fly"] = 11.47, ["Ride"] = 15.63, ["Fly|Ride"] = 46.59, ["Neon"] = 3.93, ["Neon|Fly"] = 23.25, ["Neon|Ride"] = 20.52, ["Neon|Fly|Ride"] = 55.13, ["Mega"] = 26.25, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://3181728160"] = {name = "Shiba Inu", prices = {["default"] = 2.1, ["Fly"] = 17.4, ["Ride"] = 15.75, ["Fly|Ride"] = 25.86, ["Neon"] = 3.91, ["Neon|Fly"] = 21.19, ["Neon|Ride"] = 16.23, ["Neon|Fly|Ride"] = 39.29, ["Mega"] = 28.84, ["Mega|Fly"] = 141.88, ["Mega|Ride"] = 41.91, ["Mega|Fly|Ride"] = 101.99}},
    ["rbxassetid://3261465893"] = {name = "Blue Dog", prices = {["default"] = 385.62, ["Ride"] = 457.35, ["Fly|Ride"] = 446.25, ["Neon|Fly|Ride"] = 1549.51}},
    ["rbxassetid://15504846154"] = {name = "Eggnog Hare", prices = {["default"] = 5.13, ["Ride"] = 87.89, ["Fly|Ride"] = 131.25, ["Neon"] = 52.45, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 131.25, ["Mega"] = 254.05, ["Mega|Ride"] = 453.11, ["Mega|Fly|Ride"] = 705.07}},
    ["rbxassetid://4708551244"] = {name = "Dingo", prices = {["default"] = 2.1, ["Fly"] = 15.89, ["Ride"] = 13.06, ["Fly|Ride"] = 26.24, ["Neon"] = 5.23, ["Neon|Ride"] = 15.89, ["Neon|Fly|Ride"] = 28.75, ["Mega"] = 26.25, ["Mega|Ride"] = 40.24, ["Mega|Fly|Ride"] = 70.65}},
    ["rbxassetid://140434791311540"] = {name = "French Bulldog", prices = {["default"] = 57.18, ["Ride"] = 91.85, ["Fly|Ride"] = 190.55, ["Neon"] = 168.97, ["Neon|Ride"] = 256.86, ["Neon|Fly|Ride"] = 565.26, ["Mega"] = 843.94, ["Mega|Ride"] = 810.71, ["Mega|Fly|Ride"] = 842.9}},
    ["rbxassetid://5067924710"] = {name = "Monkey", prices = {["default"] = 2.1, ["Fly"] = 14.44, ["Ride"] = 15.9, ["Fly|Ride"] = 44.61, ["Neon"] = 7.02, ["Neon|Fly"] = 53.8, ["Neon|Ride"] = 19.36, ["Neon|Fly|Ride"] = 83.94, ["Mega"] = 102.38, ["Mega|Fly"] = 142.51, ["Mega|Ride"] = 105.32, ["Mega|Fly|Ride"] = 177.19}},
    ["rbxassetid://73677246948616"] = {name = "Black Tiger", prices = {["default"] = 2.05, ["Fly"] = 42.36, ["Ride"] = 21.36, ["Fly|Ride"] = 69.74, ["Neon"] = 2.1, ["Neon|Ride"] = 18.77, ["Neon|Fly|Ride"] = 282.6, ["Mega"] = 11.8, ["Mega|Ride"] = 47.24, ["Mega|Fly|Ride"] = 199.5}},
    ["rbxassetid://17662893972"] = {name = "Pretty Pony", prices = {["default"] = 36.07, ["Fly"] = 131.14, ["Ride"] = 66.2, ["Neon"] = 116.2, ["Neon|Fly"] = 456.24, ["Neon|Ride"] = 197.98, ["Neon|Fly|Ride"] = 262.38, ["Mega"] = 1085.01, ["Mega|Ride"] = 605.56, ["Mega|Fly|Ride"] = 702.19}},
    ["rbxassetid://16722908853"] = {name = "Dotted Eggy", prices = {["default"] = 2.1, ["Ride"] = 11.22, ["Neon"] = 4.87, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 141.86, ["Mega"] = 53.48, ["Mega|Ride"] = 91.8, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://3409443896"] = {name = "Wild Boar", prices = {["default"] = 31.38, ["Fly"] = 105.89, ["Ride"] = 49.81, ["Fly|Ride"] = 209.63, ["Neon"] = 139.42, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 282.68, ["Mega|Ride"] = 736.63, ["Mega|Fly|Ride"] = 929.51}},
    ["rbxassetid://12432807176"] = {name = "Possum", prices = {["default"] = 2.49, ["Ride"] = 52.5, ["Neon"] = 20.98, ["Neon|Ride"] = 423.42, ["Neon|Fly|Ride"] = 70.95, ["Mega"] = 118.13, ["Mega|Ride"] = 268.91, ["Mega|Fly|Ride"] = 525.17}},
    ["rbxassetid://94550121082603"] = {name = "Lionfish", prices = {["default"] = 2.1, ["Ride"] = 70.95, ["Neon"] = 9.3, ["Neon|Ride"] = 39.17, ["Neon|Fly|Ride"] = 406.88, ["Mega"] = 91.88, ["Mega|Ride"] = 184.23, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://15096097714"] = {name = "Evil Rock", prices = {["default"] = 16.37, ["Fly"] = 57.19, ["Ride"] = 37.07, ["Fly|Ride"] = 393.75, ["Neon"] = 142.31, ["Neon|Fly|Ride"] = 423.42, ["Mega"] = 1934.16, ["Mega|Ride"] = 2605.32}},
    ["rbxassetid://117664495619345"] = {name = "Fire Foal", prices = {["default"] = 2.1, ["Fly"] = 95.97, ["Ride"] = 19.15, ["Fly|Ride"] = 241.68, ["Neon"] = 3.35, ["Neon|Ride"] = 23.62, ["Neon|Fly|Ride"] = 98.43, ["Mega"] = 35.44, ["Mega|Ride"] = 88.31, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://8938701683"] = {name = "Red Cardinal", prices = {["default"] = 2.1, ["Fly"] = 17.45, ["Ride"] = 13.79, ["Fly|Ride"] = 26.25, ["Neon"] = 6.57, ["Neon|Ride"] = 42.36, ["Mega"] = 306.75, ["Mega|Fly|Ride"] = 141.88}},
    ["rbxassetid://12489700965"] = {name = "Tarsier", prices = {["default"] = 5.24, ["Ride"] = 42, ["Neon"] = 49.69, ["Neon|Ride"] = 106.98, ["Neon|Fly|Ride"] = 217.88, ["Mega"] = 324.64, ["Mega|Ride"] = 260.04, ["Mega|Fly|Ride"] = 421.36}},
    ["rbxassetid://11765322595"] = {name = "Gingerbread Reindeer", prices = {["default"] = 16.14, ["Fly"] = 80.07, ["Ride"] = 72.19, ["Fly|Ride"] = 125.11, ["Neon"] = 112.62, ["Neon|Fly"] = 282.63, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 211.72, ["Mega"] = 490.82, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 519.75}},
    ["rbxassetid://16382424275"] = {name = "Nautilus", prices = {["default"] = 27.2, ["Fly"] = 74.12, ["Ride"] = 32.8, ["Fly|Ride"] = 32.82, ["Neon"] = 57.59, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 127.03, ["Mega"] = 381.13, ["Mega|Ride"] = 542.6, ["Mega|Fly|Ride"] = 362.15}},
    ["rbxassetid://93997399823425"] = {name = "Chocolate Dutch Guinea Pig", prices = {["default"] = 53.6, ["Fly"] = 196.88, ["Ride"] = 126.24, ["Fly|Ride"] = 211.75, ["Neon"] = 269.57, ["Neon|Fly"] = 317.57, ["Neon|Ride"] = 287.43, ["Neon|Fly|Ride"] = 380.63, ["Mega|Ride"] = 1102.5, ["Mega|Fly|Ride"] = 984.38}},
    ["rbxassetid://75866760046580"] = {name = "Skelebat", prices = {["default"] = 3.93, ["Ride"] = 23.25, ["Fly|Ride"] = 262.5, ["Neon"] = 11.21, ["Neon|Ride"] = 63.52, ["Neon|Fly|Ride"] = 317.56, ["Mega"] = 78.75, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 141.88}},
    ["rbxassetid://111661922676557"] = {name = "Momma Moose", prices = {["default"] = 3.84, ["Ride"] = 27.57, ["Fly|Ride"] = 118.13, ["Neon"] = 17.98, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 141.88, ["Mega"] = 129.13, ["Mega|Fly"] = 282.68, ["Mega|Ride"] = 157.35, ["Mega|Fly|Ride"] = 257.25}},
    ["rbxassetid://17059860310"] = {name = "Elasmosaurus", prices = {["default"] = 5.04, ["Fly"] = 85.98, ["Ride"] = 36.22, ["Fly|Ride"] = 157.5, ["Neon"] = 56.09, ["Neon|Ride"] = 76.6, ["Neon|Fly|Ride"] = 635.13, ["Mega"] = 319.53, ["Mega|Ride"] = 338.13, ["Mega|Fly|Ride"] = 220.11}},
    ["rbxassetid://10306934599"] = {name = "Camel", prices = {["default"] = 2.05, ["Fly"] = 15.74, ["Ride"] = 13.13, ["Fly|Ride"] = 34.86, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 11.81, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 13.09, ["Mega|Fly"] = 21.19, ["Mega|Ride"] = 13.13, ["Mega|Fly|Ride"] = 72.19}},
    ["rbxassetid://13104107016"] = {name = "Puffer Fish", prices = {["default"] = 56.39, ["Ride"] = 105.74, ["Fly|Ride"] = 267.74, ["Neon"] = 262.5, ["Neon|Fly"] = 2399.67, ["Neon|Ride"] = 292.69, ["Neon|Fly|Ride"] = 523.98, ["Mega"] = 845.87, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 882.92}},
    ["rbxassetid://17183022910"] = {name = "Mole", prices = {["default"] = 2.1, ["Fly"] = 21.19, ["Ride"] = 20.92, ["Fly|Ride"] = 89.25, ["Neon"] = 4.65, ["Neon|Ride"] = 51.14, ["Mega"] = 62.73, ["Mega|Fly"] = 113.29, ["Mega|Ride"] = 63.08, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://5721844051"] = {name = "Stegosaurus", prices = {["default"] = 2.1, ["Fly"] = 28.23, ["Ride"] = 13.13, ["Fly|Ride"] = 132.3, ["Neon"] = 11.43, ["Neon|Ride"] = 67.76, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 141.88, ["Mega|Ride"] = 137.82, ["Mega|Fly|Ride"] = 418.04}},
    ["rbxassetid://114921997566126"] = {name = "S'mores Raccoon", prices = {["default"] = 49.83, ["Ride"] = 78.75, ["Fly|Ride"] = 196.88, ["Neon"] = 230.64, ["Neon|Ride"] = 223.13, ["Neon|Fly|Ride"] = 362.25, ["Mega"] = 830.82, ["Mega|Ride"] = 754.68, ["Mega|Fly|Ride"] = 982.45}},
    ["rbxassetid://93038040448121"] = {name = "Nurse Shark", prices = {["default"] = 2.05, ["Ride"] = 27.27, ["Neon"] = 4.25, ["Neon|Ride"] = 40.24, ["Neon|Fly|Ride"] = 136.47, ["Mega"] = 31.5, ["Mega|Ride"] = 73.5, ["Mega|Fly|Ride"] = 237.28}},
    ["rbxassetid://13936750528"] = {name = "River", prices = {["default"] = 5.25}},
    ["rbxassetid://103142927308458"] = {name = "Black-Footed Ferret", prices = {["default"] = 2.05, ["Fly"] = 42.36, ["Ride"] = 13.13, ["Fly|Ride"] = 262.47, ["Neon"] = 5.01, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 150.21, ["Mega"] = 35.43, ["Mega|Ride"] = 90.57, ["Mega|Fly|Ride"] = 253.98}},
    ["rbxassetid://3199974219"] = {name = "Pet Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13803784751"] = {name = "Happy Clam", prices = {["default"] = 118.11, ["Ride"] = 154.59, ["Fly|Ride"] = 214.17, ["Neon"] = 494.34, ["Neon|Ride"] = 523.95, ["Neon|Fly|Ride"] = 472.5, ["Mega|Ride"] = 2040.94, ["Mega|Fly|Ride"] = 2611.7}},
    ["rbxassetid://13665210525"] = {name = "Warthog", prices = {["default"] = 3.93, ["Ride"] = 18.38, ["Neon"] = 7.28, ["Neon|Fly"] = 28.6, ["Neon|Ride"] = 61.69, ["Mega"] = 114.58, ["Mega|Ride"] = 142.93, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://18515939072"] = {name = "Black Marlin", prices = {["default"] = 2.1, ["Neon"] = 6.36, ["Neon|Fly"] = 18.38, ["Neon|Ride"] = 23.29, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 30.58, ["Mega|Ride"] = 77.36, ["Mega|Fly|Ride"] = 231.87}},
    ["rbxassetid://16075008092"] = {name = "Fanghorn Tortoise", prices = {["default"] = 2.1, ["Fly"] = 131.24, ["Ride"] = 35.44, ["Neon"] = 43.63, ["Neon|Ride"] = 45.94, ["Mega"] = 350.44, ["Mega|Ride"] = 247.74, ["Mega|Fly|Ride"] = 533.11}},
    ["rbxassetid://8566684181"] = {name = "Giant Black Scarab", prices = {["default"] = 5.1, ["Fly"] = 75.17, ["Ride"] = 21.18, ["Fly|Ride"] = 39.37, ["Neon"] = 70.94, ["Neon|Ride"] = 174.18, ["Neon|Fly|Ride"] = 251.94, ["Mega"] = 211.75, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 354.38}},
    ["rbxassetid://118691035196137"] = {name = "Shiver Wolf", prices = {["default"] = 11.74, ["Ride"] = 39.38, ["Fly|Ride"] = 104.77, ["Neon"] = 139.13, ["Neon|Ride"] = 131.15, ["Neon|Fly|Ride"] = 306.98, ["Mega"] = 498.75, ["Mega|Ride"] = 484.4, ["Mega|Fly|Ride"] = 472.11}},
    ["rbxassetid://3743735223"] = {name = "Brown Bear", prices = {["default"] = 97.07, ["Fly"] = 207.51, ["Ride"] = 130.71, ["Fly|Ride"] = 196.88, ["Neon"] = 579.02, ["Neon|Ride"] = 436.28, ["Neon|Fly|Ride"] = 523.69, ["Mega|Fly|Ride"] = 2364.77}},
    ["rbxassetid://3934251801"] = {name = "Sloth", prices = {["default"] = 3.93, ["Fly"] = 26.25, ["Ride"] = 15.56, ["Fly|Ride"] = 29.19, ["Neon"] = 35.28, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 82.78, ["Mega|Ride"] = 332.52, ["Mega|Fly|Ride"] = 241.5}},
    ["rbxassetid://12139338880"] = {name = "Frogspawn", prices = {["default"] = 2.1, ["Ride"] = 19.67, ["Neon"] = 26.73, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 155.71, ["Mega"] = 131.81, ["Mega|Ride"] = 132.56, ["Mega|Fly|Ride"] = 224.45}},
    ["rbxassetid://8070926551"] = {name = "Snow Leopard", prices = {["default"] = 7.87, ["Fly"] = 211.75, ["Ride"] = 50.24, ["Fly|Ride"] = 268.91, ["Neon"] = 78.75, ["Neon|Ride"] = 155.69, ["Neon|Fly|Ride"] = 278.83, ["Mega"] = 695.98, ["Mega|Ride"] = 446.25, ["Mega|Fly|Ride"] = 523.69}},
    ["rbxassetid://76712147705770"] = {name = "Tuxedo Cat", prices = {["default"] = 27.57, ["Ride"] = 48.7, ["Fly|Ride"] = 109.23, ["Neon"] = 126.27, ["Neon|Ride"] = 183.75, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 840, ["Mega|Ride"] = 742.88, ["Mega|Fly|Ride"] = 715.32}},
    ["rbxassetid://15685468962"] = {name = "Tasmanian Devil", prices = {["default"] = 12.64, ["Ride"] = 76.13, ["Neon"] = 63.66, ["Neon|Ride"] = 131.25, ["Mega"] = 419.99, ["Mega|Ride"] = 380.63, ["Mega|Fly|Ride"] = 480.64}},
    ["rbxassetid://123288277753363"] = {name = "Tri-horned Treehopper", prices = {["default"] = 169.73, ["Ride"] = 254.09, ["Fly|Ride"] = 459.38, ["Neon"] = 1412.09, ["Neon|Ride"] = 1050, ["Neon|Fly|Ride"] = 1270.4}},
    ["rbxassetid://6060987821"] = {name = "Yeti", prices = {["default"] = 18.38, ["Fly"] = 70.95, ["Ride"] = 32.81, ["Fly|Ride"] = 69.89, ["Neon"] = 156.66, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 1056.55, ["Mega|Ride"] = 697.25, ["Mega|Fly|Ride"] = 661.84}},
    ["rbxassetid://9549841158"] = {name = "Zebra", prices = {["default"] = 2.05, ["Fly"] = 18.35, ["Ride"] = 12.47, ["Fly|Ride"] = 31.91, ["Neon"] = 2.1, ["Neon|Fly"] = 15.75, ["Neon|Ride"] = 14.43, ["Neon|Fly|Ride"] = 43.32, ["Mega"] = 15.73, ["Mega|Ride"] = 31.39, ["Mega|Fly|Ride"] = 98.44}},
    ["rbxassetid://13883282884"] = {name = "Hermit Crab", prices = {["default"] = 2.39, ["Ride"] = 52.41, ["Neon"] = 9.31, ["Neon|Ride"] = 26.35, ["Neon|Fly|Ride"] = 211.72, ["Mega"] = 107.63, ["Mega|Ride"] = 323.96, ["Mega|Fly|Ride"] = 387.92}},
    ["rbxassetid://92626539723202"] = {name = "Sea Angel", prices = {["default"] = 4.65, ["Ride"] = 31.48, ["Neon"] = 12.06, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 706.05, ["Mega"] = 59.07, ["Mega|Fly"] = 565.34, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 342.57}},
    ["rbxassetid://15848329383"] = {name = "Jellyfish", prices = {["default"] = 408.68, ["Fly"] = 580.88, ["Ride"] = 366.64, ["Fly|Ride"] = 437.07, ["Neon"] = 1693.64, ["Neon|Ride"] = 1303.04, ["Neon|Fly|Ride"] = 1311.53, ["Mega|Ride"] = 6351.9, ["Mega|Fly|Ride"] = 4725}},
    ["rbxassetid://5721843846"] = {name = "Sabertooth", prices = {["default"] = 2.1, ["Fly"] = 41.25, ["Ride"] = 15.75, ["Fly|Ride"] = 36.75, ["Neon"] = 19.67, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 157.5, ["Mega|Ride"] = 229.68, ["Mega|Fly|Ride"] = 174.3}},
    ["rbxassetid://9475753090"] = {name = "Albatross", prices = {["default"] = 3.93, ["Fly"] = 19.07, ["Ride"] = 23.25, ["Fly|Ride"] = 39.38, ["Neon"] = 19.69, ["Neon|Fly"] = 39.52, ["Neon|Ride"] = 57.18, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 300.67, ["Mega|Fly"] = 320.25, ["Mega|Ride"] = 706.13, ["Mega|Fly|Ride"] = 307.02}},
    ["rbxassetid://96894173636082"] = {name = "Clementine Owl", prices = {["default"] = 3.93, ["Fly"] = 70.95, ["Ride"] = 17.07, ["Fly|Ride"] = 70.95, ["Neon"] = 12.79, ["Neon|Fly"] = 105, ["Neon|Ride"] = 49.76, ["Neon|Fly|Ride"] = 104.81, ["Mega"] = 51.19, ["Mega|Fly"] = 153.39, ["Mega|Ride"] = 138.44, ["Mega|Fly|Ride"] = 263.74}},
    ["rbxassetid://10318105683"] = {name = "Orange Butterfly", prices = {["default"] = 37.41, ["Fly"] = 210, ["Ride"] = 52.5, ["Fly|Ride"] = 105, ["Neon"] = 99.93, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 774.98, ["Mega|Ride"] = 844.81, ["Mega|Fly|Ride"] = 606.38}},
    ["rbxassetid://15937689999"] = {name = "Rattlesnake", prices = {["default"] = 2.1, ["Ride"] = 17.85, ["Fly|Ride"] = 60.36, ["Neon"] = 11.61, ["Neon|Ride"] = 114.19, ["Neon|Fly|Ride"] = 42.36, ["Mega"] = 113.29, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 240.33, ["Mega|Fly|Ride"] = 915.48}},
    ["rbxassetid://10971808447"] = {name = "Evil Basilisk", prices = {["default"] = 4.97, ["Fly"] = 22.98, ["Ride"] = 17.07, ["Fly|Ride"] = 61.41, ["Neon"] = 30.18, ["Neon|Ride"] = 52.5, ["Mega"] = 706.13, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 780.94}},
    ["rbxassetid://99104623628550"] = {name = "Snorgle", prices = {["default"] = 2.05, ["Fly"] = 28.88, ["Ride"] = 17.42, ["Fly|Ride"] = 61.69, ["Neon"] = 2.59, ["Neon|Ride"] = 41.63, ["Neon|Fly|Ride"] = 157.46, ["Mega"] = 23.62, ["Mega|Ride"] = 70.88, ["Mega|Fly|Ride"] = 141.88}},
    ["rbxassetid://136705425555561"] = {name = "Emperor Shrimp", prices = {["default"] = 7.88, ["Neon"] = 128.99, ["Neon|Fly|Ride"] = 282.63}},
    ["rbxassetid://14398819258"] = {name = "Longhorn Cow", prices = {["default"] = 9.86, ["Ride"] = 100.58, ["Fly|Ride"] = 141.88, ["Neon"] = 139.91, ["Neon|Ride"] = 142.58, ["Mega"] = 343.83, ["Mega|Ride"] = 570.49, ["Mega|Fly|Ride"] = 988.8}},
    ["rbxassetid://4708551284"] = {name = "Koala", prices = {["default"] = 6.54, ["Fly"] = 24.36, ["Ride"] = 21.18, ["Fly|Ride"] = 55.01, ["Neon"] = 42.35, ["Neon|Fly"] = 49.77, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 105.97, ["Mega"] = 591.94, ["Mega|Ride"] = 311.05, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://4115249264"] = {name = "Zombie Buffalo", prices = {["default"] = 177.19, ["Fly"] = 216.57, ["Ride"] = 152.78, ["Fly|Ride"] = 249.12, ["Neon"] = 620.4, ["Neon|Fly"] = 891.09, ["Neon|Ride"] = 774.92, ["Neon|Fly|Ride"] = 791.79, ["Mega|Fly|Ride"] = 3343.86}},
    ["rbxassetid://8939633862"] = {name = "Salamander", prices = {["default"] = 2.1, ["Ride"] = 14.2, ["Fly|Ride"] = 57.17, ["Neon"] = 17.05, ["Neon|Ride"] = 40.68, ["Neon|Fly|Ride"] = 135.85, ["Mega"] = 220.5, ["Mega|Ride"] = 346.25, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://7734902431"] = {name = "Halloween White Mummy Cat", prices = {["default"] = 2.1, ["Fly"] = 45.94, ["Ride"] = 21.2, ["Fly|Ride"] = 54.01, ["Neon"] = 10.21, ["Neon|Ride"] = 27.9, ["Neon|Fly|Ride"] = 203.25, ["Mega"] = 131.25, ["Mega|Fly"] = 338.79, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 410.82}},
    ["rbxassetid://115869632070663"] = {name = "Snowball Pug", prices = {["default"] = 23.61, ["Ride"] = 155.75, ["Fly|Ride"] = 529.34, ["Neon"] = 84.83, ["Neon|Ride"] = 149.63, ["Neon|Fly|Ride"] = 244.39, ["Mega"] = 276.94, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 408.86}},
    ["rbxassetid://8077189379"] = {name = "Husky", prices = {["default"] = 35.4, ["Fly"] = 79.42, ["Ride"] = 72.19, ["Fly|Ride"] = 131.23, ["Neon"] = 212.36, ["Neon|Ride"] = 264.68, ["Neon|Fly|Ride"] = 423.48, ["Mega|Ride"] = 1132.69, ["Mega|Fly|Ride"] = 1293.68}},
    ["rbxassetid://98003529163435"] = {name = "Maine Coon", prices = {["default"] = 7.87, ["Fly"] = 68.25, ["Ride"] = 76.23, ["Fly|Ride"] = 157.07, ["Neon"] = 40.62, ["Neon|Ride"] = 90.28, ["Neon|Fly|Ride"] = 494.34, ["Mega"] = 158.81, ["Mega|Fly"] = 471.12, ["Mega|Ride"] = 196.69, ["Mega|Fly|Ride"] = 373.61}},
    ["rbxassetid://12488273089"] = {name = "Yellow-lipped Sea Krait", prices = {["default"] = 2.1, ["Fly"] = 26.18, ["Ride"] = 13.13, ["Fly|Ride"] = 59.07, ["Neon"] = 11.79, ["Neon|Ride"] = 28.6, ["Mega"] = 126, ["Mega|Fly|Ride"] = 251.99}},
    ["rbxassetid://96760582519875"] = {name = "Cozy Mistletroll", prices = {["default"] = 7.86, ["Fly"] = 57.19, ["Ride"] = 28.87, ["Fly|Ride"] = 423.48, ["Neon"] = 24.36, ["Neon|Ride"] = 84, ["Neon|Fly|Ride"] = 350.39, ["Mega"] = 131.25, ["Mega|Fly"] = 525, ["Mega|Ride"] = 251.97, ["Mega|Fly|Ride"] = 363.56}},
    ["rbxassetid://85229142142232"] = {name = "Bunny Swirl", prices = {["default"] = 55.01, ["Ride"] = 97.13, ["Fly|Ride"] = 209.99, ["Neon"] = 137.16, ["Neon|Ride"] = 144.38, ["Neon|Fly|Ride"] = 236.25, ["Mega"] = 580.83, ["Mega|Ride"] = 430.99, ["Mega|Fly|Ride"] = 563.06}},
    ["rbxassetid://121192022038625"] = {name = "Stygian Owl", prices = {["default"] = 2.1, ["Fly"] = 92.12, ["Ride"] = 72.19, ["Neon"] = 3.93, ["Neon|Fly"] = 183.75, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 236.25, ["Mega"] = 30.72, ["Mega|Ride"] = 104.99, ["Mega|Fly|Ride"] = 246.75}},
    ["rbxassetid://83732262844708"] = {name = "Pain au Chat", prices = {["default"] = 3.92, ["Fly|Ride"] = 70.95, ["Neon"] = 41.99, ["Neon|Ride"] = 649.94, ["Mega"] = 195.57, ["Mega|Ride"] = 423.48, ["Mega|Fly|Ride"] = 487.99}},
    ["rbxassetid://12792506715"] = {name = "Goose", prices = {["default"] = 1050, ["Fly"] = 2117.31, ["Ride"] = 1168.13, ["Fly|Ride"] = 1317.75, ["Neon"] = 3904.89, ["Neon|Fly|Ride"] = 3281.25, ["Mega|Fly|Ride"] = 12315.75}},
    ["rbxassetid://12779257292"] = {name = "Pudding Cat", prices = {["default"] = 25.7, ["Ride"] = 86.36, ["Fly|Ride"] = 203.44, ["Neon"] = 118.13, ["Neon|Ride"] = 162.29, ["Neon|Fly|Ride"] = 353.56, ["Mega"] = 380.63, ["Mega|Ride"] = 388.07, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://83376259738301"] = {name = "Mrs. Whiskerpips", prices = {["default"] = 2.63, ["Fly"] = 45.42, ["Ride"] = 31.38, ["Fly|Ride"] = 57.68, ["Neon"] = 6.7, ["Neon|Ride"] = 31.38, ["Neon|Fly|Ride"] = 82.69, ["Mega"] = 84, ["Mega|Ride"] = 98.36, ["Mega|Fly|Ride"] = 185.07}},
    ["rbxassetid://110894046614323"] = {name = "Partridge", prices = {["default"] = 13.13, ["Ride"] = 109.23, ["Neon"] = 62.75, ["Neon|Fly"] = 127.03, ["Mega"] = 334.69, ["Mega|Ride"] = 303.85, ["Mega|Fly|Ride"] = 282.68}},
    ["rbxassetid://114034119324343"] = {name = "Muskrat", prices = {["default"] = 2.1, ["Ride"] = 27.54, ["Fly|Ride"] = 317.61, ["Neon"] = 2.1, ["Neon|Ride"] = 30.72, ["Mega"] = 13.13, ["Mega|Ride"] = 30.87, ["Mega|Fly|Ride"] = 91.88}},
    ["rbxassetid://15547904644"] = {name = "Harp Seal", prices = {["default"] = 71.96, ["Ride"] = 128.99, ["Fly|Ride"] = 277.38, ["Neon"] = 248.33, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 419.2, ["Mega"] = 1207.5, ["Mega|Ride"] = 892.5, ["Mega|Fly|Ride"] = 1010.63}},
    ["rbxassetid://14978702254"] = {name = "Scarecrow Cat", prices = {["default"] = 4.66, ["Fly"] = 98.44, ["Ride"] = 16.02, ["Fly|Ride"] = 813.29, ["Neon"] = 19.56, ["Neon|Ride"] = 84, ["Mega"] = 164.11, ["Mega|Ride"] = 190.58, ["Mega|Fly|Ride"] = 406.88}},
    ["rbxassetid://95871612352029"] = {name = "Cold Cube", prices = {["default"] = 3.93, ["Ride"] = 30.86, ["Neon"] = 11.46, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 126, ["Mega"] = 86, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 421.98}},
    ["rbxassetid://114456035353449"] = {name = "Bauble Buddies", prices = {["default"] = 33.59, ["Fly"] = 141.88, ["Ride"] = 59.07, ["Fly|Ride"] = 193.6, ["Neon"] = 157.44, ["Neon|Ride"] = 139.42, ["Neon|Fly|Ride"] = 324.97, ["Mega"] = 409.45, ["Mega|Ride"] = 437.07, ["Mega|Fly|Ride"] = 490.88}},
    ["rbxassetid://15383967605"] = {name = "Gingerbread Mouse", prices = {["default"] = 8.94, ["Fly"] = 170.63, ["Ride"] = 45.91, ["Neon"] = 65.63, ["Neon|Fly"] = 179.82, ["Neon|Ride"] = 92.95, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 325.02, ["Mega|Ride"] = 353.59, ["Mega|Fly|Ride"] = 397.42}},
    ["rbxassetid://11767069383"] = {name = "Woolly Rhino", prices = {["default"] = 26.22, ["Neon"] = 160.39, ["Neon|Ride"] = 197.95, ["Neon|Fly|Ride"] = 902.35, ["Mega"] = 917.86, ["Mega|Ride"] = 1394.25, ["Mega|Fly|Ride"] = 988.8}},
    ["rbxassetid://95133623103638"] = {name = "Samoyed", prices = {["default"] = 6.38, ["Ride"] = 49.77, ["Neon"] = 9.96, ["Neon|Ride"] = 52.49, ["Neon|Fly|Ride"] = 170.62, ["Mega"] = 84, ["Mega|Ride"] = 113.29, ["Mega|Fly|Ride"] = 230.06}},
    ["rbxassetid://8071236757"] = {name = "St Bernard", prices = {["default"] = 4.67, ["Fly"] = 28.88, ["Ride"] = 17.04, ["Fly|Ride"] = 45.94, ["Neon"] = 63.19, ["Neon|Ride"] = 57.96, ["Neon|Fly|Ride"] = 280.88, ["Mega"] = 354.37, ["Mega|Ride"] = 340.45, ["Mega|Fly|Ride"] = 394.9}},
    ["rbxassetid://14276930615"] = {name = "Alley Cat", prices = {["default"] = 115.5, ["Ride"] = 141.62, ["Fly|Ride"] = 236.09, ["Neon"] = 515.82, ["Neon|Ride"] = 544.09, ["Neon|Fly|Ride"] = 590.63, ["Mega|Ride"] = 2198.44, ["Mega|Fly|Ride"] = 1928.87}},
    ["rbxassetid://6498256417"] = {name = "Dolphin", prices = {["default"] = 2.05, ["Fly"] = 16.99, ["Ride"] = 16.95, ["Fly|Ride"] = 34.26, ["Neon"] = 12.49, ["Neon|Fly"] = 42.36, ["Neon|Ride"] = 20.92, ["Neon|Fly|Ride"] = 57.22, ["Mega"] = 65.58, ["Mega|Ride"] = 69.86, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://7734900468"] = {name = "Halloween White Skeleton Dog", prices = {["default"] = 6.38, ["Fly"] = 54.62, ["Ride"] = 15.73, ["Fly|Ride"] = 57.23, ["Neon"] = 20.5, ["Neon|Ride"] = 31.4, ["Neon|Fly|Ride"] = 105.89, ["Mega"] = 296.44, ["Mega|Ride"] = 150.94, ["Mega|Fly|Ride"] = 233.98}},
    ["rbxassetid://9982202041"] = {name = "Poodle", prices = {["default"] = 2.05, ["Fly"] = 50.93, ["Ride"] = 11.81, ["Fly|Ride"] = 69.89, ["Neon"] = 2.1, ["Neon|Fly"] = 19.26, ["Neon|Ride"] = 12.26, ["Neon|Fly|Ride"] = 40.24, ["Mega"] = 12.77, ["Mega|Ride"] = 22.03, ["Mega|Fly|Ride"] = 79.74}},
    ["rbxassetid://73671766703168"] = {name = "Pilot Gull", prices = {["default"] = 2.1, ["Ride"] = 22.3, ["Neon"] = 3, ["Neon|Fly"] = 42.36, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 77.86, ["Mega"] = 16.79, ["Mega|Fly"] = 84.71, ["Mega|Ride"] = 61.69, ["Mega|Fly|Ride"] = 155.71}},
    ["rbxassetid://14146127209"] = {name = "Indian Leopard", prices = {["default"] = 2.1, ["Fly"] = 132.77, ["Ride"] = 19.69, ["Neon"] = 11.46, ["Neon|Ride"] = 65.63, ["Mega"] = 255.94, ["Mega|Ride"] = 139.84, ["Mega|Fly|Ride"] = 480.64}},
    ["rbxassetid://113558592714438"] = {name = "Seabed Creeper", prices = {["default"] = 30.5, ["Ride"] = 124.72, ["Fly|Ride"] = 169.4, ["Neon"] = 144.38, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 630, ["Mega"] = 355.69, ["Mega|Ride"] = 375.83, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://4281674713"] = {name = "Bee", prices = {["default"] = 2.1, ["Fly"] = 14.37, ["Ride"] = 14.43, ["Fly|Ride"] = 39.31, ["Neon"] = 6.57, ["Neon|Fly"] = 21.19, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 48.49, ["Mega"] = 62.75, ["Mega|Fly"] = 208.69, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 112.5}},
    ["rbxassetid://5862774392"] = {name = "Bat", prices = {["default"] = 2.1, ["Fly"] = 15.16, ["Ride"] = 17.85, ["Fly|Ride"] = 64.49, ["Neon"] = 6.39, ["Neon|Fly"] = 39.25, ["Neon|Ride"] = 26.5, ["Neon|Fly|Ride"] = 61.69, ["Mega"] = 123.36, ["Mega|Fly"] = 169.4, ["Mega|Ride"] = 121.76, ["Mega|Fly|Ride"] = 130.86}},
    ["rbxassetid://18223359092"] = {name = "Birthday Butterfly 2024", prices = {["default"] = 2.1, ["Fly"] = 57.19, ["Ride"] = 28.61, ["Fly|Ride"] = 42.63, ["Neon"] = 12.79, ["Neon|Fly"] = 95.49, ["Neon|Ride"] = 31.26, ["Neon|Fly|Ride"] = 92.11, ["Mega"] = 52.5, ["Mega|Fly"] = 282.68, ["Mega|Ride"] = 82.69, ["Mega|Fly|Ride"] = 254.09}},
    ["rbxassetid://17822765706"] = {name = "Pink Betta Fish", prices = {["default"] = 7.43, ["Ride"] = 19.04, ["Fly|Ride"] = 109.23, ["Neon"] = 42.35, ["Neon|Ride"] = 70.95, ["Neon|Fly|Ride"] = 267.75, ["Mega"] = 234.71, ["Mega|Ride"] = 282.68, ["Mega|Fly|Ride"] = 353.6}},
    ["rbxassetid://14146174264"] = {name = "Rock Pigeon", prices = {["default"] = 4.46, ["Fly"] = 160.59, ["Neon"] = 72.07, ["Mega"] = 169.32, ["Mega|Ride"] = 315.5, ["Mega|Fly|Ride"] = 740.01}},
    ["rbxassetid://11758575946"] = {name = "Water Moon Bear", prices = {["default"] = 3.93, ["Fly"] = 62.75, ["Ride"] = 15.9, ["Fly|Ride"] = 57.26, ["Neon"] = 23.47, ["Neon|Fly"] = 196.65, ["Neon|Ride"] = 33.71, ["Neon|Fly|Ride"] = 95.29, ["Mega"] = 131.25, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 131.18, ["Mega|Fly|Ride"] = 356.7}},
    ["rbxassetid://6498256132"] = {name = "Seahorse", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 15.73, ["Fly|Ride"] = 39.38, ["Neon"] = 10.14, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 26.73, ["Neon|Fly|Ride"] = 141.86, ["Mega"] = 169.4, ["Mega|Ride"] = 211.46, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://13664973582"] = {name = "Many Mackerel", prices = {["default"] = 187.69, ["Fly"] = 310.2, ["Ride"] = 262.5, ["Fly|Ride"] = 449.65, ["Neon"] = 826.71, ["Neon|Ride"] = 1113, ["Neon|Fly|Ride"] = 787.5, ["Mega|Fly|Ride"] = 3661.88}},
    ["rbxassetid://114806716799554"] = {name = "Ringmaster Gibbon", prices = {["default"] = 3.36, ["Ride"] = 20.92, ["Neon"] = 20.43, ["Neon|Fly|Ride"] = 139.42, ["Mega"] = 131.25, ["Mega|Ride"] = 311.26, ["Mega|Fly|Ride"] = 423.48}},
    ["rbxassetid://14360917588"] = {name = "Magma Moose", prices = {["default"] = 2.1, ["Ride"] = 17.72, ["Fly|Ride"] = 105, ["Neon"] = 15.74, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 139.12, ["Mega"] = 131.25, ["Mega|Fly"] = 368.43, ["Mega|Ride"] = 290.09, ["Mega|Fly|Ride"] = 363.57}},
    ["rbxassetid://18957942216"] = {name = "Starhopper", prices = {["default"] = 3.89, ["Ride"] = 53.47, ["Fly|Ride"] = 155.71, ["Neon"] = 40.69, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 449.63, ["Mega"] = 395.73, ["Mega|Fly"] = 210, ["Mega|Ride"] = 185.92, ["Mega|Fly|Ride"] = 981.1}},
    ["rbxassetid://3181727071"] = {name = "Puma", prices = {["default"] = 2.05, ["Fly"] = 13.13, ["Ride"] = 11.82, ["Fly|Ride"] = 34.86, ["Neon"] = 2.1, ["Neon|Fly"] = 27.33, ["Neon|Ride"] = 14.42, ["Neon|Fly|Ride"] = 30.19, ["Mega"] = 15.89, ["Mega|Ride"] = 39.52, ["Mega|Fly|Ride"] = 95.55}},
    ["rbxassetid://4841039508"] = {name = "Rock", prices = {["default"] = 2.5, ["Fly"] = 51.18, ["Ride"] = 15.61, ["Fly|Ride"] = 54.69, ["Neon"] = 10.5, ["Neon|Ride"] = 18.6, ["Neon|Fly|Ride"] = 76.22, ["Mega"] = 91.88, ["Mega|Ride"] = 85.32, ["Mega|Fly|Ride"] = 149.62}},
    ["rbxassetid://94235745630523"] = {name = "Rainbow Trout", prices = {["default"] = 3.23, ["Ride"] = 52.5, ["Neon"] = 12.48, ["Neon|Ride"] = 77.86, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 59.59, ["Mega|Ride"] = 98.44, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://4440867249"] = {name = "Llama", prices = {["default"] = 63.54, ["Fly"] = 87.88, ["Ride"] = 81.54, ["Fly|Ride"] = 131.25, ["Neon"] = 338.73, ["Neon|Ride"] = 310.36, ["Neon|Fly|Ride"] = 337.32, ["Mega|Ride"] = 1403.78, ["Mega|Fly|Ride"] = 1575.89}},
    ["rbxassetid://11571113805"] = {name = "Bloodhound", prices = {["default"] = 2.49, ["Fly"] = 65.63, ["Ride"] = 23.63, ["Fly|Ride"] = 65.63, ["Neon"] = 19.04, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 141.86, ["Mega"] = 126.21, ["Mega|Ride"] = 254.09, ["Mega|Fly|Ride"] = 279.49}},
    ["rbxassetid://78423968285099"] = {name = "Wren", prices = {["default"] = 2.1, ["Ride"] = 99.53, ["Fly|Ride"] = 141.88, ["Neon"] = 7.77, ["Neon|Ride"] = 177.07, ["Neon|Fly|Ride"] = 100.57, ["Mega"] = 87.88, ["Mega|Ride"] = 126, ["Mega|Fly|Ride"] = 381.13}},
    ["rbxassetid://110871792705214"] = {name = "Burger Bear", prices = {["default"] = 44.68, ["Fly"] = 192.69, ["Ride"] = 83.92, ["Fly|Ride"] = 157.5, ["Neon"] = 105, ["Neon|Ride"] = 141.86, ["Neon|Fly|Ride"] = 238.22, ["Mega"] = 459.38, ["Mega|Ride"] = 491.7, ["Mega|Fly|Ride"] = 599.82}},
    ["rbxassetid://3181727637"] = {name = "Fennec Fox", prices = {["default"] = 2.1, ["Fly"] = 15.65, ["Ride"] = 12.72, ["Fly|Ride"] = 28.93, ["Neon"] = 2.1, ["Neon|Fly"] = 13.13, ["Neon|Ride"] = 15.89, ["Neon|Fly|Ride"] = 31.35, ["Mega"] = 15.15, ["Mega|Ride"] = 28.61, ["Mega|Fly|Ride"] = 78.33}},
    ["rbxassetid://115530716039589"] = {name = "Milk Choccybunny", prices = {["default"] = 2.1, ["Ride"] = 70.95, ["Neon"] = 2.1, ["Neon|Ride"] = 15.89, ["Neon|Fly|Ride"] = 169.37, ["Mega"] = 23.03, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 384.59}},
    ["rbxassetid://83001092186817"] = {name = "White Choccybunny", prices = {["default"] = 2.63, ["Ride"] = 131.29, ["Neon"] = 5.24, ["Neon|Ride"] = 69.28, ["Mega"] = 43.99, ["Mega|Ride"] = 102.38, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://103795616446776"] = {name = "Waffle Wyrm", prices = {["default"] = 3.93, ["Fly"] = 38.07, ["Ride"] = 33.06, ["Fly|Ride"] = 94.68, ["Neon"] = 10.5, ["Neon|Fly"] = 59.07, ["Neon|Ride"] = 48.62, ["Neon|Fly|Ride"] = 174.57, ["Mega"] = 78.72, ["Mega|Fly"] = 133.5, ["Mega|Ride"] = 123.37, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://9982358951"] = {name = "Orangutan", prices = {["default"] = 2.05, ["Fly"] = 15.9, ["Ride"] = 11.73, ["Fly|Ride"] = 26.22, ["Neon"] = 2.1, ["Neon|Fly"] = 15.89, ["Neon|Ride"] = 13.13, ["Neon|Fly|Ride"] = 45.53, ["Mega"] = 15.73, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 35.93, ["Mega|Fly|Ride"] = 131.24}},
    ["rbxassetid://129021417712364"] = {name = "Kage Crow", prices = {["default"] = 7.28, ["Ride"] = 42.36, ["Fly|Ride"] = 65.63, ["Neon"] = 34.85, ["Neon|Fly"] = 185.9, ["Neon|Ride"] = 183.74, ["Mega"] = 462, ["Mega|Ride"] = 433.13, ["Mega|Fly|Ride"] = 441.52}},
    ["rbxassetid://4849941238"] = {name = "Hedgehog", prices = {["default"] = 2266.56, ["Ride"] = 2492.44, ["Fly|Ride"] = 2270.63, ["Neon|Fly|Ride"] = 8468.16, ["Mega|Fly|Ride"] = 26819.77}},
    ["rbxassetid://4800190144"] = {name = "Ginger Cat", prices = {["default"] = 2.05, ["Fly"] = 19.07, ["Ride"] = 15.91, ["Fly|Ride"] = 47.25, ["Neon"] = 3.94, ["Neon|Fly"] = 37.01, ["Neon|Ride"] = 17.52, ["Neon|Fly|Ride"] = 42, ["Mega"] = 55.13, ["Mega|Ride"] = 78.68, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://18119333909"] = {name = "Rodeo Bull", prices = {["default"] = 2.1, ["Ride"] = 34.88, ["Neon"] = 4.14, ["Neon|Ride"] = 70.88, ["Neon|Fly|Ride"] = 70.94, ["Mega"] = 118.13, ["Mega|Ride"] = 328.13, ["Mega|Fly|Ride"] = 635.2}},
    ["rbxassetid://11837080223"] = {name = "Highland Cow", prices = {["default"] = 14.55, ["Ride"] = 14.94, ["Fly|Ride"] = 98.36, ["Neon"] = 55.13, ["Neon|Ride"] = 85.22, ["Neon|Fly|Ride"] = 169.32, ["Mega"] = 497.3, ["Mega|Ride"] = 513.56, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://14398816006"] = {name = "Rooster", prices = {["default"] = 42, ["Ride"] = 74.12, ["Neon"] = 92.93, ["Neon|Fly|Ride"] = 155.44, ["Mega"] = 1270.4, ["Mega|Ride"] = 557.82, ["Mega|Fly|Ride"] = 887.25}},
    ["rbxassetid://3409444089"] = {name = "Hyena", prices = {["default"] = 131.07, ["Fly"] = 282.68, ["Ride"] = 154.88, ["Fly|Ride"] = 219.19, ["Neon"] = 906.19, ["Neon|Ride"] = 445.59, ["Neon|Fly|Ride"] = 697.08, ["Mega"] = 6351.9, ["Mega|Ride"] = 3245.83, ["Mega|Fly|Ride"] = 4093.8}},
    ["rbxassetid://127067345833475"] = {name = "Hummingbird", prices = {["default"] = 5.38, ["Fly"] = 127.05, ["Ride"] = 21.19, ["Fly|Ride"] = 105.89, ["Neon"] = 13.05, ["Neon|Fly"] = 84.69, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 709.31, ["Mega|Ride"] = 141.75, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://130497948875084"] = {name = "Marabou Stork", prices = {["default"] = 2.1, ["Ride"] = 21.21, ["Neon"] = 3.19, ["Neon|Fly"] = 92.11, ["Neon|Ride"] = 34.13, ["Mega"] = 99.53, ["Mega|Ride"] = 249.38, ["Mega|Fly|Ride"] = 281.61}},
    ["rbxassetid://127017727552531"] = {name = "Angus Calf", prices = {["default"] = 2.05, ["Fly"] = 92.95, ["Ride"] = 32.7, ["Neon"] = 6.23, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 36.68, ["Mega"] = 70.88, ["Mega|Ride"] = 96.08, ["Mega|Fly|Ride"] = 285.84}},
    ["rbxassetid://12779130089"] = {name = "Sprout Snail", prices = {["default"] = 15.9, ["Ride"] = 46.59, ["Neon"] = 28.87, ["Neon|Ride"] = 1552.87, ["Neon|Fly|Ride"] = 296.4, ["Mega"] = 367.5, ["Mega|Ride"] = 462.44, ["Mega|Fly|Ride"] = 449.54}},
    ["rbxassetid://117824155556510"] = {name = "Princess Mare", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 2.1, ["Mega"] = 14.43, ["Mega|Ride"] = 114.19, ["Mega|Fly|Ride"] = 211.75}},
    ["rbxassetid://122766274014139"] = {name = "Gaelic Fae", prices = {["default"] = 78.73, ["Fly"] = 232.36, ["Ride"] = 118.13, ["Fly|Ride"] = 189, ["Neon"] = 388.04, ["Neon|Fly"] = 565.26, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 338.73, ["Mega"] = 19687.5, ["Mega|Ride"] = 1412.25, ["Mega|Fly|Ride"] = 21000}},
    ["rbxassetid://17255807019"] = {name = "Weevil", prices = {["default"] = 2.1, ["Ride"] = 32.29, ["Neon"] = 13.13, ["Neon|Fly|Ride"] = 282.68, ["Mega"] = 77.86, ["Mega|Ride"] = 122.07}},
    ["rbxassetid://3743720235"] = {name = "Capybara", prices = {["default"] = 32.49, ["Fly"] = 155.68, ["Ride"] = 52.49, ["Fly|Ride"] = 140.95, ["Neon"] = 196.6, ["Neon|Ride"] = 263.74, ["Neon|Fly|Ride"] = 434.52, ["Mega"] = 1575, ["Mega|Ride"] = 1239.73, ["Mega|Fly|Ride"] = 971.25}},
    ["rbxassetid://106815320234576"] = {name = "Ehecatl", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 39.43, ["Fly|Ride"] = 70.95, ["Neon"] = 3.63, ["Neon|Fly"] = 81.34, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 84.69, ["Mega"] = 32.8, ["Mega|Ride"] = 137.12, ["Mega|Fly|Ride"] = 202.18}},
    ["rbxassetid://110449571836616"] = {name = "Irish Setter", prices = {["default"] = 2.1, ["Ride"] = 2823.42, ["Neon"] = 28.6, ["Neon|Fly|Ride"] = 422.37, ["Mega"] = 78.25, ["Mega|Ride"] = 177.32, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://93751644677101"] = {name = "Winter Doe", prices = {["default"] = 5.24, ["Ride"] = 42.36, ["Fly|Ride"] = 143.07, ["Neon"] = 31.38, ["Neon|Fly|Ride"] = 409.71, ["Mega"] = 157.5, ["Mega|Ride"] = 282.19, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://90667836208550"] = {name = "Munchkin Cat", prices = {["default"] = 378.52, ["Ride"] = 406.88, ["Fly|Ride"] = 451.77, ["Neon"] = 892.5, ["Neon|Ride"] = 944.06, ["Neon|Fly|Ride"] = 1232.01, ["Mega"] = 3381.34, ["Mega|Ride"] = 3169.69, ["Mega|Fly|Ride"] = 2809.89}},
    ["rbxassetid://3743734696"] = {name = "Rhino", prices = {["default"] = 21, ["Fly"] = 70.95, ["Ride"] = 34.9, ["Fly|Ride"] = 93.42, ["Neon"] = 147.55, ["Neon|Ride"] = 127.93, ["Neon|Fly|Ride"] = 157.8, ["Mega|Ride"] = 770.7, ["Mega|Fly|Ride"] = 734.71}},
    ["rbxassetid://7734928397"] = {name = "Halloween Blue Scorpion", prices = {["default"] = 2.1, ["Fly"] = 39.04, ["Ride"] = 16.95, ["Fly|Ride"] = 38.59, ["Neon"] = 3.92, ["Neon|Fly"] = 137.63, ["Neon|Ride"] = 18.02, ["Neon|Fly|Ride"] = 75.7, ["Mega"] = 39.37, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 282.61}},
    ["rbxassetid://116859365721104"] = {name = "Shadow Dragon Ducky", prices = {["default"] = 6.55, ["Fly"] = 94.68, ["Ride"] = 31.77, ["Fly|Ride"] = 73.5, ["Neon"] = 32.8, ["Neon|Fly"] = 70.88, ["Neon|Ride"] = 46.8, ["Neon|Fly|Ride"] = 148.81, ["Mega"] = 183.75, ["Mega|Fly"] = 656.25, ["Mega|Ride"] = 211.75, ["Mega|Fly|Ride"] = 304.5}},
    ["rbxassetid://6060991084"] = {name = "Musk Ox", prices = {["default"] = 3.92, ["Ride"] = 20.12, ["Fly|Ride"] = 47.12, ["Neon"] = 65.63, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 141.86, ["Mega|Ride"] = 464.77, ["Mega|Fly|Ride"] = 308.07}},
    ["rbxassetid://119284351481681"] = {name = "Violet Friend", prices = {["default"] = 3.29, ["Fly|Ride"] = 282.68, ["Neon"] = 7.6, ["Mega"] = 45.94, ["Mega|Ride"] = 108.94, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://10971808356"] = {name = "Basilisk", prices = {["default"] = 2.1, ["Fly"] = 86.63, ["Ride"] = 15.39, ["Fly|Ride"] = 78.66, ["Neon"] = 11.65, ["Neon|Ride"] = 78.21, ["Neon|Fly|Ride"] = 190.55, ["Mega"] = 223.13, ["Mega|Ride"] = 345.77, ["Mega|Fly|Ride"] = 388.07}},
    ["rbxassetid://3744706727"] = {name = "Platypus", prices = {["default"] = 90.18, ["Ride"] = 101.07, ["Fly|Ride"] = 139.75, ["Neon"] = 511.28, ["Neon|Ride"] = 459.38, ["Neon|Fly|Ride"] = 530.2, ["Mega|Ride"] = 2323.74, ["Mega|Fly|Ride"] = 2099.99}},
    ["rbxassetid://12480556316"] = {name = "Black Macaque", prices = {["default"] = 34.73, ["Ride"] = 85.24, ["Neon"] = 274.17, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 263.82, ["Mega"] = 1050, ["Mega|Ride"] = 605.9, ["Mega|Fly|Ride"] = 700.93}},
    ["rbxassetid://4849941000"] = {name = "Dalmatian", prices = {["default"] = 1876.87, ["Fly"] = 3387.68, ["Ride"] = 1968.74, ["Fly|Ride"] = 1834.88, ["Neon"] = 12702.23, ["Neon|Fly|Ride"] = 5421.97, ["Mega|Fly|Ride"] = 19758.6}},
    ["rbxassetid://139319822015938"] = {name = "Sea Skeleton Panda", prices = {["default"] = 2.1, ["Fly"] = 65625, ["Ride"] = 22.32, ["Fly|Ride"] = 157.5, ["Neon"] = 3.62, ["Neon|Ride"] = 33.17, ["Neon|Fly|Ride"] = 218.07, ["Mega"] = 57.75, ["Mega|Fly"] = 786.19, ["Mega|Ride"] = 92.96, ["Mega|Fly|Ride"] = 409.71}},
    ["rbxassetid://104838807480936"] = {name = "Winter Fawn", prices = {["default"] = 10.5, ["Ride"] = 55.16, ["Neon"] = 19.67, ["Neon|Ride"] = 111.56, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 134.47, ["Mega|Ride"] = 229.69, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://100705885132301"] = {name = "Cabbit", prices = {["default"] = 1050, ["Fly"] = 1414.88, ["Ride"] = 976.13, ["Fly|Ride"] = 996.19, ["Neon"] = 3290.15, ["Neon|Ride"] = 3239.08, ["Neon|Fly|Ride"] = 2622.38, ["Mega"] = 15492.27, ["Mega|Ride"] = 16031.11, ["Mega|Fly|Ride"] = 12280.32}},
    ["rbxassetid://12480406935"] = {name = "Binturong", prices = {["default"] = 21.25, ["Ride"] = 59.07, ["Neon"] = 183.75, ["Neon|Fly|Ride"] = 706.05, ["Mega"] = 763.88, ["Mega|Ride"] = 612.97, ["Mega|Fly|Ride"] = 633.09}},
    ["rbxassetid://73245262062822"] = {name = "Prism Snake", prices = {["default"] = 2.63, ["Ride"] = 19.85, ["Neon"] = 11.82, ["Neon|Ride"] = 92.95, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 249.38, ["Mega|Ride"] = 242.63, ["Mega|Fly|Ride"] = 274.98}},
    ["rbxassetid://113717425344888"] = {name = "Magpie", prices = {["default"] = 2.1, ["Fly"] = 19.67, ["Neon"] = 3.47, ["Neon|Ride"] = 21.19, ["Mega"] = 21, ["Mega|Ride"] = 56.13}},
    ["rbxassetid://10318105900"] = {name = "Purple Butterfly", prices = {["default"] = 74.68, ["Ride"] = 156.19, ["Fly|Ride"] = 310.23, ["Neon|Ride"] = 422.37, ["Neon|Fly|Ride"] = 787.5, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 2356.56}},
    ["rbxassetid://95049698731940"] = {name = "Throwback Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15503941919"] = {name = "Arctic Hare", prices = {["default"] = 3.91, ["Neon"] = 17.07, ["Neon|Ride"] = 21.19, ["Mega"] = 139.42, ["Mega|Ride"] = 206.46, ["Mega|Fly|Ride"] = 464.77}},
    ["rbxassetid://10274421272"] = {name = "Royal Corgi", prices = {["default"] = 86.58, ["Ride"] = 92.95, ["Fly|Ride"] = 210, ["Mega"] = 3017.44, ["Mega|Fly|Ride"] = 2117.31}},
    ["rbxassetid://13978968837"] = {name = "Bird of Paradise", prices = {["default"] = 8.49, ["Fly"] = 105, ["Ride"] = 52.5, ["Fly|Ride"] = 113.29, ["Neon"] = 27.48, ["Neon|Ride"] = 70.93, ["Mega"] = 210, ["Mega|Ride"] = 282.68, ["Mega|Fly|Ride"] = 403.18}},
    ["rbxassetid://3261465850"] = {name = "Pink Cat", prices = {["default"] = 223.08, ["Fly"] = 315.5, ["Ride"] = 258.56, ["Fly|Ride"] = 305.81, ["Neon|Ride"] = 1188.73, ["Neon|Fly|Ride"] = 929.42, ["Mega|Fly|Ride"] = 3811.15}},
    ["rbxassetid://8969010905"] = {name = "Red Fox", prices = {["default"] = 2.63, ["Fly"] = 28.61, ["Ride"] = 21.19, ["Fly|Ride"] = 45.91, ["Neon"] = 23.63, ["Neon|Ride"] = 42.09, ["Neon|Fly|Ride"] = 70.94, ["Mega"] = 212.1, ["Mega|Ride"] = 249.27, ["Mega|Fly|Ride"] = 349.13}},
    ["rbxassetid://3181728128"] = {name = "Red Panda", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 15.9, ["Fly|Ride"] = 38.06, ["Neon"] = 3.56, ["Neon|Fly"] = 19.06, ["Neon|Ride"] = 18.6, ["Neon|Fly|Ride"] = 46.49, ["Mega"] = 31.49, ["Mega|Ride"] = 70.65, ["Mega|Fly|Ride"] = 98.44}},
    ["rbxassetid://13077769577"] = {name = "Pelican", prices = {["default"] = 1038.55, ["Fly"] = 1058.66, ["Ride"] = 929.49, ["Fly|Ride"] = 1179.28, ["Neon|Fly|Ride"] = 7574.44, ["Mega"] = 26819.77, ["Mega|Fly|Ride"] = 28230.95}},
    ["rbxassetid://115281603518501"] = {name = "DJ Snooze", prices = {["default"] = 4.59, ["Fly"] = 980.19, ["Ride"] = 54.63, ["Neon"] = 28.88, ["Mega"] = 131.14, ["Mega|Ride"] = 199.04, ["Mega|Fly|Ride"] = 415.42}},
    ["rbxassetid://111847888001946"] = {name = "Choco Penguin", prices = {["default"] = 4.86, ["Fly"] = 35.44, ["Ride"] = 31.78, ["Fly|Ride"] = 110.11, ["Neon"] = 15.72, ["Neon|Fly"] = 125.97, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 117.73, ["Mega"] = 152.77, ["Mega|Ride"] = 137.49, ["Mega|Fly|Ride"] = 217.35}},
    ["rbxassetid://4621220487"] = {name = "Panda", prices = {["default"] = 30.02, ["Fly"] = 38.19, ["Ride"] = 28.88, ["Fly|Ride"] = 85.52, ["Neon|Ride"] = 143.98, ["Neon|Fly|Ride"] = 170.62, ["Mega"] = 2117.31, ["Mega|Fly|Ride"] = 702.19}},
    ["rbxassetid://12917347184"] = {name = "Flower Power Duckling", prices = {["default"] = 11.24, ["Fly"] = 44.48, ["Ride"] = 31.39, ["Fly|Ride"] = 68.25, ["Neon"] = 55.78, ["Neon|Ride"] = 50.06, ["Neon|Fly|Ride"] = 117.51, ["Mega"] = 268.41, ["Mega|Ride"] = 310.23, ["Mega|Fly|Ride"] = 310.23}},
    ["rbxassetid://93775555430694"] = {name = "Pumpkin Friend", prices = {["default"] = 15.74, ["Ride"] = 70.95, ["Fly|Ride"] = 509.24, ["Neon"] = 75.64, ["Neon|Ride"] = 141.86, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 366.71, ["Mega|Ride"] = 358.91, ["Mega|Fly|Ride"] = 444.65}},
    ["rbxassetid://83317902236850"] = {name = "Kakapo", prices = {["default"] = 2.1, ["Ride"] = 98.44, ["Fly|Ride"] = 155.37, ["Neon"] = 2.61, ["Neon|Ride"] = 57.18, ["Mega"] = 14.06, ["Mega|Fly"] = 127.05, ["Mega|Ride"] = 111.56}},
    ["rbxassetid://5862774043"] = {name = "Ghost Bunny", prices = {["default"] = 24.76, ["Fly"] = 52.5, ["Ride"] = 28.71, ["Fly|Ride"] = 78.75, ["Neon"] = 141.88, ["Neon|Fly"] = 309.75, ["Neon|Ride"] = 170.46, ["Neon|Fly|Ride"] = 195.38, ["Mega"] = 3387.68, ["Mega|Fly|Ride"] = 1295.8}},
    ["rbxassetid://10639131895"] = {name = "Spider Crab", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 14.27, ["Fly|Ride"] = 112.88, ["Neon"] = 39.32, ["Neon|Fly|Ride"] = 127.05, ["Mega"] = 656.25}},
    ["rbxassetid://10193736072"] = {name = "Red Crowned Crane", prices = {["default"] = 2.1, ["Fly"] = 36.01, ["Ride"] = 12.24, ["Fly|Ride"] = 68.25, ["Neon"] = 39.52, ["Neon|Fly"] = 63.52, ["Neon|Ride"] = 64.32, ["Mega"] = 846.93, ["Mega|Ride"] = 203.28, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://13804047294"] = {name = "Arctic Tern", prices = {["default"] = 3.94, ["Ride"] = 61.69, ["Neon"] = 45.5, ["Neon|Ride"] = 78.75, ["Mega"] = 262.5, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://14883937353"] = {name = "Ghost Dog", prices = {["default"] = 20.4, ["Fly"] = 262.49, ["Ride"] = 54.01, ["Fly|Ride"] = 508.16, ["Neon"] = 101.07, ["Neon|Ride"] = 98.36, ["Neon|Fly|Ride"] = 324.98, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 528.94}},
    ["rbxassetid://103241919688695"] = {name = "2025 Birthday Butterfly", prices = {["default"] = 5.92, ["Fly"] = 65.63, ["Neon"] = 8.87, ["Neon|Ride"] = 78.75, ["Mega"] = 55.13, ["Mega|Fly|Ride"] = 310.23}},
    ["rbxassetid://86594144838863"] = {name = "Tree Frog", prices = {["default"] = 2.1, ["Ride"] = 27.15, ["Neon"] = 2.1, ["Neon|Ride"] = 15.49, ["Neon|Fly|Ride"] = 205.37, ["Mega"] = 11.65, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 199.5}},
    ["rbxassetid://99048375832409"] = {name = "Shih Tzu", prices = {["default"] = 2.1, ["Ride"] = 13.13, ["Neon"] = 2.1, ["Neon|Ride"] = 14.44, ["Mega"] = 14.44, ["Mega|Ride"] = 43.73, ["Mega|Fly|Ride"] = 93.19}},
    ["rbxassetid://6998403122"] = {name = "Kirin", prices = {["default"] = 2.1, ["Fly"] = 1482.37, ["Ride"] = 12.72, ["Fly|Ride"] = 59.07, ["Neon"] = 6.45, ["Neon|Fly"] = 141.86, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 105, ["Mega"] = 85.93, ["Mega|Fly"] = 155.71, ["Mega|Ride"] = 141.88, ["Mega|Fly|Ride"] = 178.5}},
    ["rbxassetid://15930472964"] = {name = "Gila Monster", prices = {["default"] = 2.1, ["Ride"] = 28.88, ["Fly|Ride"] = 5228.26, ["Neon"] = 28.61, ["Mega"] = 139.75, ["Mega|Ride"] = 113.29}},
    ["rbxassetid://5721843144"] = {name = "Dilophosaurus", prices = {["default"] = 2.1, ["Fly"] = 11.65, ["Ride"] = 14.44, ["Fly|Ride"] = 39.52, ["Neon"] = 13.96, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 109.05, ["Mega"] = 157.5, ["Mega|Ride"] = 184.23, ["Mega|Fly|Ride"] = 196.93}},
    ["rbxassetid://109520235810036"] = {name = "Mini Schnauzer", prices = {["default"] = 72.19, ["Fly|Ride"] = 394.02, ["Neon"] = 182.43, ["Neon|Ride"] = 211.72, ["Neon|Fly|Ride"] = 313.69, ["Mega"] = 906.22, ["Mega|Ride"] = 679.88, ["Mega|Fly|Ride"] = 852.77}},
    ["rbxassetid://3181728229"] = {name = "Snow Cat", prices = {["default"] = 2.05, ["Fly"] = 23.6, ["Ride"] = 15.9, ["Fly|Ride"] = 133.88, ["Neon"] = 2.1, ["Neon|Fly"] = 13.06, ["Neon|Ride"] = 14.12, ["Neon|Fly|Ride"] = 40.1, ["Mega"] = 15.31, ["Mega|Fly"] = 27.57, ["Mega|Ride"] = 42.15, ["Mega|Fly|Ride"] = 57.19}},
    ["rbxassetid://4506925747"] = {name = "Wolf", prices = {["default"] = 6.57, ["Fly"] = 21.19, ["Ride"] = 25.2, ["Fly|Ride"] = 72.16, ["Neon"] = 27.55, ["Neon|Fly"] = 55.13, ["Neon|Ride"] = 45.92, ["Neon|Fly|Ride"] = 102.38, ["Mega"] = 261.19, ["Mega|Ride"] = 296.63, ["Mega|Fly|Ride"] = 287.68}},
    ["rbxassetid://5862774473"] = {name = "Albino Bat", prices = {["default"] = 11.6, ["Fly"] = 23.63, ["Ride"] = 20.25, ["Fly|Ride"] = 52.5, ["Neon"] = 44.47, ["Neon|Ride"] = 52.49, ["Neon|Fly|Ride"] = 94.5, ["Mega"] = 485.68, ["Mega|Ride"] = 447.57, ["Mega|Fly|Ride"] = 282.68}},
    ["rbxassetid://14978701751"] = {name = "Scarecrow", prices = {["default"] = 2.1, ["Fly"] = 140.38, ["Ride"] = 39.38, ["Neon"] = 11.79, ["Neon|Ride"] = 66.7, ["Mega"] = 211.75, ["Mega|Ride"] = 183.75}},
    ["rbxassetid://10235589000"] = {name = "Corgi", prices = {["default"] = 2.05, ["Fly"] = 23.25, ["Ride"] = 12.71, ["Fly|Ride"] = 35.32, ["Neon"] = 2.1, ["Neon|Fly"] = 60.9, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 57.75, ["Mega"] = 28.88, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 51.63, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://103710623311342"] = {name = "Ghost Chick", prices = {["default"] = 3.93, ["Ride"] = 38.07, ["Fly|Ride"] = 93.18, ["Neon"] = 10.31, ["Neon|Ride"] = 46.59, ["Neon|Fly|Ride"] = 211.75, ["Mega"] = 103.69, ["Mega|Fly"] = 735, ["Mega|Ride"] = 124.93, ["Mega|Fly|Ride"] = 260.45}},
    ["rbxassetid://4440866423"] = {name = "Cow", prices = {["default"] = 1005.37, ["Fly"] = 1068.38, ["Ride"] = 1023.75, ["Fly|Ride"] = 996.24, ["Neon"] = 3098.44, ["Neon|Ride"] = 4647.07, ["Neon|Fly|Ride"] = 2336.25, ["Mega|Fly|Ride"] = 7398.57}},
    ["rbxassetid://15093139154"] = {name = "Slime", prices = {["default"] = 59.68, ["Ride"] = 65.63, ["Fly|Ride"] = 190.32, ["Neon"] = 249.19, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 350.39, ["Mega"] = 1267.55, ["Mega|Ride"] = 1269.33, ["Mega|Fly|Ride"] = 1141.88}},
    ["rbxassetid://82170828935980"] = {name = "Dracula Fish", prices = {["default"] = 2.1, ["Fly"] = 63.47, ["Ride"] = 70.95, ["Neon"] = 5.25, ["Neon|Ride"] = 75.17, ["Neon|Fly|Ride"] = 315, ["Mega"] = 48.88, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 846.93}},
    ["rbxassetid://11109302289"] = {name = "Zombie Wolf", prices = {["default"] = 26.25, ["Ride"] = 49.96, ["Fly|Ride"] = 92.96, ["Neon"] = 131.24, ["Neon|Fly"] = 144.38, ["Neon|Ride"] = 141.86, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 2047.22, ["Mega|Ride"] = 734.63, ["Mega|Fly|Ride"] = 871.4}},
    ["rbxassetid://15369729071"] = {name = "Nutcracker Squirrel", prices = {["default"] = 5.87, ["Ride"] = 57.18, ["Fly|Ride"] = 70.95, ["Neon"] = 59.3, ["Neon|Ride"] = 127.03, ["Neon|Fly|Ride"] = 155.71, ["Mega"] = 238.88, ["Mega|Ride"] = 288.75, ["Mega|Fly|Ride"] = 338.79}},
    ["rbxassetid://9800792849"] = {name = "Goat", prices = {["default"] = 251.98, ["Fly"] = 929.4, ["Ride"] = 276.94, ["Fly|Ride"] = 338.42, ["Neon|Ride"] = 853.13, ["Neon|Fly|Ride"] = 918.75, ["Mega|Fly|Ride"] = 4083.82}},
    ["rbxassetid://12509687499"] = {name = "Banded Palm Civet", prices = {["default"] = 2.1, ["Fly"] = 102.38, ["Ride"] = 31.78, ["Neon"] = 9.19, ["Neon|Fly|Ride"] = 141.86, ["Mega"] = 113.29, ["Mega|Fly"] = 282.68, ["Mega|Ride"] = 155.71}},
    ["rbxassetid://10381386150"] = {name = "Rhino Beetle", prices = {["default"] = 2.1, ["Neon"] = 14.44, ["Neon|Ride"] = 141.86, ["Mega|Ride"] = 333.38}},
    ["rbxassetid://130734656883878"] = {name = "Merry Mistletroll", prices = {["default"] = 15.91, ["Ride"] = 104.78, ["Neon"] = 128.77, ["Neon|Ride"] = 199.5, ["Neon|Fly|Ride"] = 423.42, ["Mega"] = 702.72, ["Mega|Ride"] = 579.48, ["Mega|Fly|Ride"] = 691.24}},
    ["rbxassetid://15923337068"] = {name = "Oryx", prices = {["default"] = 2.1, ["Ride"] = 23.3, ["Fly|Ride"] = 139.75, ["Neon"] = 15.89, ["Neon|Ride"] = 62.75, ["Mega"] = 226.56, ["Mega|Ride"] = 464.77, ["Mega|Fly|Ride"] = 379.01}},
    ["rbxassetid://6245080365"] = {name = "Ox", prices = {["default"] = 2.05, ["Fly"] = 13.13, ["Ride"] = 11.44, ["Fly|Ride"] = 32.82, ["Neon"] = 2.63, ["Neon|Fly"] = 31.2, ["Neon|Ride"] = 14.32, ["Neon|Fly|Ride"] = 42.36, ["Mega"] = 18.6, ["Mega|Fly"] = 55.13, ["Mega|Ride"] = 41.3, ["Mega|Fly|Ride"] = 95.29}},
    ["rbxassetid://13810870050"] = {name = "African Wild Dog", prices = {["default"] = 5381.24, ["Ride"] = 4980.94, ["Fly|Ride"] = 5235.57, ["Neon"] = 17642.35, ["Neon|Fly|Ride"] = 16406.25, ["Mega|Fly|Ride"] = 79042.82}},
    ["rbxassetid://12596400214"] = {name = "Goldfish", prices = {["default"] = 4.98, ["Ride"] = 52.5, ["Neon"] = 77.74, ["Neon|Ride"] = 85.32, ["Mega"] = 228.2, ["Mega|Ride"] = 251.98, ["Mega|Fly|Ride"] = 338.79}},
    ["rbxassetid://4736656915"] = {name = "Australian Kelpie", prices = {["default"] = 2.1, ["Fly"] = 23.63, ["Ride"] = 20.1, ["Fly|Ride"] = 51.12, ["Neon"] = 12.31, ["Neon|Ride"] = 22.03, ["Neon|Fly|Ride"] = 77.42, ["Mega"] = 139.75, ["Mega|Ride"] = 112.22, ["Mega|Fly|Ride"] = 169.58}},
    ["rbxassetid://3743711305"] = {name = "Crocodile", prices = {["default"] = 391.13, ["Fly"] = 542.54, ["Ride"] = 444.65, ["Fly|Ride"] = 514.5, ["Neon"] = 3281.25, ["Neon|Ride"] = 1459.7, ["Neon|Fly|Ride"] = 1275.7, ["Mega|Fly|Ride"] = 5503.32}},
    ["rbxassetid://74373220330198"] = {name = "Officer Gibbon", prices = {["default"] = 3.92, ["Ride"] = 52.5, ["Neon"] = 20.98, ["Neon|Ride"] = 291.38, ["Neon|Fly|Ride"] = 282.63, ["Mega"] = 90.04, ["Mega|Ride"] = 141.88, ["Mega|Fly|Ride"] = 582.75}},
    ["rbxassetid://18508184138"] = {name = "Peregrine Falcon", prices = {["default"] = 6.38, ["Ride"] = 28.17, ["Neon"] = 21.04, ["Neon|Ride"] = 139.74, ["Neon|Fly|Ride"] = 14114.3, ["Mega"] = 288.75, ["Mega|Ride"] = 360.94, ["Mega|Fly|Ride"] = 1161.88}},
    ["rbxassetid://92389214029179"] = {name = "Kaijunior", prices = {["default"] = 2.1, ["Neon"] = 7.12, ["Neon|Fly"] = 328.13, ["Neon|Ride"] = 20.11, ["Mega"] = 50.82, ["Mega|Fly"] = 127.05, ["Mega|Ride"] = 78.47, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://3409443986"] = {name = "Flamingo", prices = {["default"] = 587.34, ["Fly"] = 1356.49, ["Ride"] = 624.75, ["Fly|Ride"] = 648.36, ["Neon|Fly|Ride"] = 2205, ["Mega|Fly|Ride"] = 8751.75}},
    ["rbxassetid://126933432685319"] = {name = "Cattuccino", prices = {["default"] = 4.68, ["Ride"] = 35.44, ["Neon"] = 19.69, ["Neon|Ride"] = 90.57, ["Neon|Fly|Ride"] = 254.63, ["Mega"] = 118.13, ["Mega|Ride"] = 170.63, ["Mega|Fly|Ride"] = 255.94}},
    ["rbxassetid://11631390464"] = {name = "Ermine", prices = {["default"] = 6.21, ["Fly"] = 236.25, ["Ride"] = 60.36, ["Fly|Ride"] = 131.25, ["Neon"] = 36.21, ["Neon|Ride"] = 69.71, ["Neon|Fly|Ride"] = 107.41, ["Mega"] = 198.19, ["Mega|Fly"] = 353.6, ["Mega|Ride"] = 194.24, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://4708551221"] = {name = "Emu", prices = {["default"] = 2.1, ["Fly"] = 17.45, ["Ride"] = 11.82, ["Fly|Ride"] = 36.75, ["Neon"] = 12.91, ["Neon|Ride"] = 21.19, ["Neon|Fly|Ride"] = 79.41, ["Mega"] = 137.82, ["Mega|Fly"] = 226.56, ["Mega|Ride"] = 141.88, ["Mega|Fly|Ride"] = 141.75}},
    ["rbxassetid://16088266364"] = {name = "Burning Bunny", prices = {["default"] = 14.68, ["Fly"] = 99.53, ["Ride"] = 41.3, ["Fly|Ride"] = 118.52, ["Neon"] = 70.93, ["Neon|Fly"] = 353.56, ["Neon|Ride"] = 211.72, ["Neon|Fly|Ride"] = 525, ["Mega"] = 391.13, ["Mega|Ride"] = 423.48, ["Mega|Fly|Ride"] = 526.32}},
    ["rbxassetid://80832101513100"] = {name = "2026 Birthday Butterfly", prices = {["default"] = 2.1, ["Fly|Ride"] = 141.88, ["Neon"] = 2.9, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 316.51, ["Mega"] = 15.85, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 279.49}},
    ["rbxassetid://14639007389"] = {name = "Caterpillar", prices = {["default"] = 386.8, ["Ride"] = 408.19, ["Fly|Ride"] = 525, ["Neon"] = 1878.9, ["Neon|Fly|Ride"] = 1797.38, ["Mega|Ride"] = 9062.53, ["Mega|Fly|Ride"] = 7350}},
    ["rbxassetid://82920146813845"] = {name = "Little Lamb", prices = {["default"] = 2.05, ["Ride"] = 53.69, ["Neon"] = 7.61, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 148.74, ["Mega"] = 54.01, ["Mega|Ride"] = 164.07, ["Mega|Fly|Ride"] = 307.22}},
    ["rbxassetid://96424154406922"] = {name = "Crimson Cape", prices = {["default"] = 2.1, ["Ride"] = 24.36, ["Neon"] = 2.33, ["Neon|Fly"] = 113.27, ["Neon|Ride"] = 51.19, ["Mega"] = 32.82, ["Mega|Ride"] = 155.7, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://109008428989602"] = {name = "Pangolin", prices = {["default"] = 2.1, ["Ride"] = 31.55, ["Neon"] = 2.63, ["Neon|Ride"] = 59.06, ["Mega"] = 31.48, ["Mega|Fly"] = 105.89, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 225.81}},
    ["rbxassetid://16722909218"] = {name = "Floral Eggy", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Fly|Ride"] = 105.89, ["Neon"] = 8.49, ["Mega"] = 127.05, ["Mega|Ride"] = 121.76}},
    ["rbxassetid://76735046136809"] = {name = "Frostbite Cub", prices = {["default"] = 28.39, ["Fly"] = 99.53, ["Ride"] = 61.42, ["Fly|Ride"] = 80.72, ["Neon"] = 82.19, ["Neon|Ride"] = 126, ["Neon|Fly|Ride"] = 217.26, ["Mega"] = 601.13, ["Mega|Ride"] = 458.07, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://15684947715"] = {name = "Quokka", prices = {["default"] = 13.89, ["Ride"] = 66.09, ["Fly|Ride"] = 242.82, ["Neon"] = 81.15, ["Neon|Ride"] = 87.83, ["Neon|Fly|Ride"] = 197.95, ["Mega"] = 271.03, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 485.63}},
    ["rbxassetid://5721843001"] = {name = "Deinonychus", prices = {["default"] = 2.05, ["Fly"] = 34.64, ["Ride"] = 11.66, ["Fly|Ride"] = 39.38, ["Neon"] = 19.52, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 21.66, ["Neon|Fly|Ride"] = 67.76, ["Mega"] = 141.88, ["Mega|Ride"] = 221.55, ["Mega|Fly|Ride"] = 207.38}},
    ["rbxassetid://16999461770"] = {name = "Inmate Capuchin Monkey", prices = {["default"] = 3.91, ["Neon"] = 211.72, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 282.68, ["Mega|Fly|Ride"] = 395.05}},
    ["rbxassetid://119664699815373"] = {name = "Frozen Penguin", prices = {["default"] = 2.1, ["Fly"] = 196.88, ["Ride"] = 19.67, ["Fly|Ride"] = 362.25, ["Neon"] = 6.55, ["Neon|Ride"] = 83.87, ["Neon|Fly|Ride"] = 141.88, ["Mega"] = 52.49, ["Mega|Ride"] = 122.82, ["Mega|Fly|Ride"] = 310.23}},
    ["rbxassetid://5067924307"] = {name = "Business Monkey", prices = {["default"] = 15.74, ["Fly"] = 65.49, ["Ride"] = 23.33, ["Fly|Ride"] = 67.4, ["Neon"] = 163.02, ["Neon|Ride"] = 77.73, ["Neon|Fly|Ride"] = 182.07, ["Mega"] = 1050, ["Mega|Ride"] = 620.45, ["Mega|Fly|Ride"] = 529.26}},
    ["rbxassetid://126192643157832"] = {name = "Manta Ray", prices = {["default"] = 34.17, ["Fly"] = 874.13, ["Ride"] = 66.93, ["Neon"] = 116.94, ["Mega"] = 393.75, ["Mega|Fly|Ride"] = 655.59}},
    ["rbxassetid://4440866911"] = {name = "Silly Duck", prices = {["default"] = 47.24, ["Fly"] = 118.13, ["Ride"] = 70.18, ["Fly|Ride"] = 105, ["Neon"] = 262.5, ["Neon|Fly"] = 312.27, ["Neon|Ride"] = 260.85, ["Neon|Fly|Ride"] = 396.38, ["Mega|Ride"] = 1298.09, ["Mega|Fly|Ride"] = 1405.9}},
    ["rbxassetid://110544962124445"] = {name = "Cake Friend", prices = {["default"] = 31.49, ["Fly"] = 141.88, ["Ride"] = 105, ["Fly|Ride"] = 135.19, ["Neon"] = 141.75, ["Neon|Ride"] = 234.94, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 553.68, ["Mega|Ride"] = 546.09, ["Mega|Fly|Ride"] = 564.38}},
    ["rbxassetid://16127157068"] = {name = "Rice Cake Rabbit", prices = {["default"] = 23.28, ["Ride"] = 42.35, ["Neon"] = 99.73, ["Neon|Ride"] = 252, ["Neon|Fly|Ride"] = 485.63, ["Mega"] = 1050, ["Mega|Ride"] = 459.37, ["Mega|Fly|Ride"] = 620.39}},
    ["rbxassetid://7734900613"] = {name = "Halloween Evil Dachshund", prices = {["default"] = 6.45, ["Fly"] = 55.08, ["Ride"] = 27.9, ["Fly|Ride"] = 91.05, ["Neon"] = 38.75, ["Neon|Fly"] = 420, ["Neon|Ride"] = 70.94, ["Neon|Fly|Ride"] = 275.63, ["Mega"] = 475.13, ["Mega|Ride"] = 345.19, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://9664282145"] = {name = "Robot", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 12.11, ["Fly|Ride"] = 42.36, ["Neon"] = 2.1, ["Neon|Ride"] = 19.06, ["Neon|Fly|Ride"] = 49.87, ["Mega"] = 30.07, ["Mega|Fly"] = 141.88, ["Mega|Ride"] = 42.36, ["Mega|Fly|Ride"] = 141.88}},
    ["rbxassetid://3261465791"] = {name = "Pink Egg", prices = {["default"] = 1443.75}},
    ["rbxassetid://126725051633301"] = {name = "Headless Horse", prices = {["default"] = 17.05, ["Ride"] = 59.07, ["Fly|Ride"] = 84.71, ["Neon"] = 98.44, ["Neon|Ride"] = 140.44, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 381.13, ["Mega|Ride"] = 366.31, ["Mega|Fly|Ride"] = 620.45}},
    ["rbxassetid://88554799028713"] = {name = "Sneak Weasel", prices = {["default"] = 2.1, ["Ride"] = 55.55, ["Neon"] = 2.61, ["Neon|Ride"] = 59.28, ["Neon|Fly|Ride"] = 292.57, ["Mega"] = 27.56, ["Mega|Ride"] = 82.59, ["Mega|Fly|Ride"] = 109.23}},
    ["rbxassetid://14639008203"] = {name = "English Sheepdog", prices = {["default"] = 15.26, ["Ride"] = 30.19, ["Fly|Ride"] = 118.13, ["Neon"] = 84, ["Neon|Fly"] = 157.5, ["Neon|Ride"] = 317.57, ["Neon|Fly|Ride"] = 450.95, ["Mega"] = 710.07, ["Mega|Ride"] = 539.44, ["Mega|Fly|Ride"] = 643.86}},
    ["rbxassetid://133131190079833"] = {name = "Oakee", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 19.95}},
    ["rbxassetid://79856043024325"] = {name = "Chestnut Glyptodon", prices = {["default"] = 2.1, ["Neon"] = 3.82, ["Mega"] = 23.6, ["Mega|Ride"] = 104.71, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://12720028898"] = {name = "Hare", prices = {["default"] = 78.67, ["Ride"] = 137.82, ["Fly|Ride"] = 358.31, ["Neon"] = 494.34, ["Neon|Ride"] = 557.85, ["Neon|Fly|Ride"] = 663.78, ["Mega|Ride"] = 2103.54, ["Mega|Fly|Ride"] = 1903.13}},
    ["rbxassetid://16897788024"] = {name = "Capuchin Monkey", prices = {["default"] = 2.1, ["Fly"] = 17.45, ["Ride"] = 16.53, ["Fly|Ride"] = 155.71, ["Neon"] = 6.99, ["Neon|Fly"] = 21.19, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 141.86, ["Mega"] = 78.36, ["Mega|Ride"] = 87.94, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://121639546210522"] = {name = "Amber Butterfly", prices = {["default"] = 2.1, ["Fly"] = 22.46, ["Fly|Ride"] = 86.63, ["Neon"] = 3.93, ["Neon|Fly"] = 31.38, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 105.88, ["Mega"] = 30.17, ["Mega|Ride"] = 124.93, ["Mega|Fly|Ride"] = 167.28}},
    ["rbxassetid://79005166120532"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 31.37, ["Neon"] = 2.1, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 30.72, ["Mega"] = 27.53, ["Mega|Ride"] = 74.31}},
    ["rbxassetid://138741319376538"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 196.88, ["Ride"] = 77.85, ["Neon"] = 4.64, ["Neon|Ride"] = 65.63, ["Mega"] = 35.44, ["Mega|Ride"] = 65.65, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://133558151150234"] = {name = "Black Widow", prices = {["default"] = 24.86, ["Ride"] = 44.17, ["Fly|Ride"] = 620.44, ["Neon"] = 182.07, ["Neon|Ride"] = 406.88, ["Neon|Fly|Ride"] = 634.07, ["Mega"] = 1394.25, ["Mega|Ride"] = 984.38, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://122945704087152"] = {name = "Chilling Spider", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Neon"] = 24.36, ["Neon|Ride"] = 95.64, ["Neon|Fly|Ride"] = 211.72, ["Mega"] = 196.88, ["Mega|Ride"] = 261.19, ["Mega|Fly|Ride"] = 312.32}},
    ["rbxassetid://1373237029"] = {name = "Big Head Potion", prices = {["default"] = 1.74}},
    ["rbxassetid://2657668946"] = {name = "Cure All Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://1373237971"] = {name = "Grow Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4315743582"] = {name = "Honey Badger", prices = {["default"] = 334.69, ["Ride"] = 360.94, ["Fly|Ride"] = 563.21, ["Neon"] = 1312.5, ["Neon|Ride"] = 1286.1, ["Neon|Fly|Ride"] = 1360.12, ["Mega|Fly|Ride"] = 3726.19}},
    ["rbxassetid://1373208271"] = {name = "Hyperspeed Potion", prices = {["default"] = 1.74}},
    ["rbxassetid://4047157976"] = {name = "Fly Potion", prices = {["default"] = 69.18}},
    ["rbxassetid://3342628435"] = {name = "Ride Potion", prices = {["default"] = 42}},
    ["rbxassetid://1509389697"] = {name = "Adopt Me Boy Scooter", prices = {["default"] = 28.61}},
    ["rbxassetid://1509384540"] = {name = "Adopt Me Girl Scooter", prices = {["default"] = 19.69}},
    ["rbxassetid://1256627798"] = {name = "Adopt Me Snowboard 1", prices = {["default"] = 40.69}},
    ["rbxassetid://1256627585"] = {name = "Adopt Me Snowboard 2", prices = {["default"] = 97.13}},
    ["rbxassetid://2782643682"] = {name = "Axel", prices = {["default"] = 10.5}},
    ["rbxassetid://3009779146"] = {name = "Banana Car", prices = {["default"] = 3.93}},
    ["rbxassetid://1306904296"] = {name = "Bathtub", prices = {["default"] = 219.19}},
    ["rbxassetid://1307341557"] = {name = "Bethink Skateboard", prices = {["default"] = 20.87}},
    ["rbxassetid://908269395"] = {name = "Bike", prices = {["default"] = 2.05}},
    ["rbxassetid://1509319125"] = {name = "Black Scooter", prices = {["default"] = 42}},
    ["rbxassetid://1306898658"] = {name = "Black Skateboard", prices = {["default"] = 6.3}},
    ["rbxassetid://1256625297"] = {name = "Black Snowboard", prices = {["default"] = 6.54}},
    ["rbxassetid://1266478264"] = {name = "Blue Neon Snowboard", prices = {["default"] = 195.57}},
    ["rbxassetid://4800244517"] = {name = "Blue Rider", prices = {["default"] = 2.1}},
    ["rbxassetid://1509318734"] = {name = "Blue Scooter", prices = {["default"] = 6.36}},
    ["rbxassetid://1306898360"] = {name = "Blue Skateboard", prices = {["default"] = 4.88}},
    ["rbxassetid://1256625905"] = {name = "Blue Snowboard", prices = {["default"] = 5.55}},
    ["rbxassetid://7165481985"] = {name = "Bubble Car", prices = {["default"] = 6.2}},
    ["rbxassetid://12115176522"] = {name = "Toxic Barrel", prices = {["default"] = 10.96}},
    ["rbxassetid://2657667116"] = {name = "Bunny Carriage", prices = {["default"] = 590.51}},
    ["rbxassetid://6475610034"] = {name = "Butterfly Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264167"] = {name = "Camper Van", prices = {["default"] = 2.1}},
    ["rbxassetid://2758237053"] = {name = "Car", prices = {["default"] = 2.1}},
    ["rbxassetid://14465252948"] = {name = "Super Jetpack", prices = {["default"] = 710.32}},
    ["rbxassetid://4754697599"] = {name = "Choo Choo Train", prices = {["default"] = 13.13}},
    ["rbxassetid://2408035766"] = {name = "Cloud", prices = {["default"] = 1353.19}},
    ["rbxassetid://5057099424"] = {name = "Clown Car", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099515"] = {name = "Clown Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2860616529"] = {name = "Convertible", prices = {["default"] = 86.63}},
    ["rbxassetid://4470750671"] = {name = "Cookie Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8203695278"] = {name = "Snowmobile", prices = {["default"] = 10.5}},
    ["rbxassetid://8243269978"] = {name = "Zamboni", prices = {["default"] = 2.1}},
    ["rbxassetid://1509385561"] = {name = "Cupcake Scooter", prices = {["default"] = 14.43}},
    ["rbxassetid://4822522305"] = {name = "Daisy Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8517689681"] = {name = "Landsailer", prices = {["default"] = 2.1}},
    ["rbxassetid://8566306089"] = {name = "Trireme", prices = {["default"] = 2.1}},
    ["rbxassetid://6504033614"] = {name = "Dino Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://1512774745"] = {name = "Doge Scooter", prices = {["default"] = 24.94}},
    ["rbxassetid://1307341942"] = {name = "Doge Skateboard", prices = {["default"] = 25.61}},
    ["rbxassetid://3486906742"] = {name = "Dogmobile", prices = {["default"] = 40.68}},
    ["rbxassetid://2880427418"] = {name = "Donut Cycle", prices = {["default"] = 11.82}},
    ["rbxassetid://3486907843"] = {name = "Donut Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2782643731"] = {name = "Douglas", prices = {["default"] = 9.16}},
    ["rbxassetid://1509391407"] = {name = "Duck Scooter", prices = {["default"] = 27.54}},
    ["rbxassetid://9291032374"] = {name = "Egg Delivery Machine", prices = {["default"] = 5.2}},
    ["rbxassetid://1509377123"] = {name = "Emoji Scooter", prices = {["default"] = 210}},
    ["rbxassetid://9973767611"] = {name = "Harvest Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://9973768669"] = {name = "Tractor", prices = {["default"] = 5.25}},
    ["rbxassetid://1307341332"] = {name = "Fidget Skateboard", prices = {["default"] = 26.25}},
    ["rbxassetid://1306904101"] = {name = "Fissy Skateboard", prices = {["default"] = 20.27}},
    ["rbxassetid://4823285384"] = {name = "Flower Wagon", prices = {["default"] = 309.78}},
    ["rbxassetid://7475653998"] = {name = "Fossil Paw Helicopter", prices = {["default"] = 2.1}},
    ["rbxassetid://9406027381"] = {name = "Starter Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://6475609765"] = {name = "Futuristic Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291832"] = {name = "Ghost Vehicle", prices = {["default"] = 1709.51}},
    ["rbxassetid://10905638416"] = {name = "Ancient Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760422"] = {name = "Bat Face Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://10919870588"] = {name = "Dapper Friend Carrier", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760559"] = {name = "Dirt Bike Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10967588257"] = {name = "Hot Tub Muscle Car", prices = {["default"] = 63.78}},
    ["rbxassetid://10905207734"] = {name = "Soapy Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9037078630"] = {name = "Horse And Carriage", prices = {["default"] = 464.67}},
    ["rbxassetid://10913434990"] = {name = "Unstable Triangle Car", prices = {["default"] = 7.69}},
    ["rbxassetid://8979306571"] = {name = "Wizard Caravan", prices = {["default"] = 2.63}},
    ["rbxassetid://1512770654"] = {name = "Glass Scooter", prices = {["default"] = 6.22}},
    ["rbxassetid://1306903971"] = {name = "Glass Skateboard", prices = {["default"] = 6.56}},
    ["rbxassetid://1256627375"] = {name = "Glass Snowboard", prices = {["default"] = 133.87}},
    ["rbxassetid://1064481531"] = {name = "GoKart", prices = {["default"] = 111.57}},
    ["rbxassetid://1509326491"] = {name = "Gold Scooter", prices = {["default"] = 8.55}},
    ["rbxassetid://1306902802"] = {name = "Gold Skateboard", prices = {["default"] = 19.69}},
    ["rbxassetid://1265129435"] = {name = "Gold Snowboard", prices = {["default"] = 705.07}},
    ["rbxassetid://12519249137"] = {name = "Bumper Car", prices = {["default"] = 2.1}},
    ["rbxassetid://12519249424"] = {name = "Circus Ball Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265134428"] = {name = "Green Neon Snowboard", prices = {["default"] = 11615.3}},
    ["rbxassetid://7839195952"] = {name = "Halloween Black Ponycycle", prices = {["default"] = 19.69}},
    ["rbxassetid://11119263404"] = {name = "Headless Horseman's Biplane", prices = {["default"] = 3.94}},
    ["rbxassetid://10920073281"] = {name = "Throwing Knife Target", prices = {["default"] = 2.1}},
    ["rbxassetid://10920073157"] = {name = "Shadow Rider", prices = {["default"] = 17.05}},
    ["rbxassetid://11125166616"] = {name = "Unicorn Zombie Ponycycle", prices = {["default"] = 7.02}},
    ["rbxassetid://2848331544"] = {name = "Heart Hoverboard", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670919"] = {name = "Horse Cycle", prices = {["default"] = 157.5}},
    ["rbxassetid://3163531592"] = {name = "Traveling House", prices = {["default"] = 19.06}},
    ["rbxassetid://4382798606"] = {name = "Hoverboard", prices = {["default"] = 8.85}},
    ["rbxassetid://6475613264"] = {name = "Hovercar", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807001"] = {name = "Human Bubble", prices = {["default"] = 1.74}},
    ["rbxassetid://4588192578"] = {name = "Ice Cream Truck", prices = {["default"] = 14.38}},
    ["rbxassetid://4470749585"] = {name = "Ice Queen Sleigh", prices = {["default"] = 2.1}},
    ["rbxassetid://1509333762"] = {name = "Ice Scooter", prices = {["default"] = 8.52}},
    ["rbxassetid://1265129203"] = {name = "Ice Snowboard", prices = {["default"] = 656.25}},
    ["rbxassetid://6504033516"] = {name = "Imagination Box", prices = {["default"] = 2.1}},
    ["rbxassetid://10619155042"] = {name = "Street Racer", prices = {["default"] = 13.11}},
    ["rbxassetid://2749267159"] = {name = "Limo", prices = {["default"] = 2.1}},
    ["rbxassetid://8665606953"] = {name = "Dragon Train", prices = {["default"] = 104.99}},
    ["rbxassetid://11758583286"] = {name = "Crescent Moon Car", prices = {["default"] = 129.14}},
    ["rbxassetid://6276452323"] = {name = "Lunar Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://7165482478"] = {name = "Magical Girl Car", prices = {["default"] = 12.33}},
    ["rbxassetid://7368045552"] = {name = "Magical Princess Unicycle", prices = {["default"] = 2.05}},
    ["rbxassetid://1306902978"] = {name = "Melon Skateboard", prices = {["default"] = 70.93}},
    ["rbxassetid://3009779540"] = {name = "Monocycle", prices = {["default"] = 37.12}},
    ["rbxassetid://1512742703"] = {name = "Mono-Moped", prices = {["default"] = 60.38}},
    ["rbxassetid://2758236960"] = {name = "Moped", prices = {["default"] = 21}},
    ["rbxassetid://2758237011"] = {name = "Motorcycle", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264226"] = {name = "Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://1509342852"] = {name = "Neon Black Scooter", prices = {["default"] = 22071.28}},
    ["rbxassetid://1306911569"] = {name = "Neon Black Skateboard", prices = {["default"] = 91.88}},
    ["rbxassetid://1509338320"] = {name = "Neon Blue Scooter", prices = {["default"] = 53.82}},
    ["rbxassetid://1306907175"] = {name = "Neon Blue Skateboard", prices = {["default"] = 44.62}},
    ["rbxassetid://1509342200"] = {name = "Neon Green Scooter", prices = {["default"] = 22.92}},
    ["rbxassetid://1306907671"] = {name = "Neon Green Skateboard", prices = {["default"] = 118.13}},
    ["rbxassetid://1509338451"] = {name = "Neon Orange Scooter", prices = {["default"] = 25.6}},
    ["rbxassetid://1306907450"] = {name = "Neon Orange Skateboard", prices = {["default"] = 28.88}},
    ["rbxassetid://1509339156"] = {name = "Neon Pink Scooter", prices = {["default"] = 61.62}},
    ["rbxassetid://1306911771"] = {name = "Neon Pink Skateboard", prices = {["default"] = 66.76}},
    ["rbxassetid://1509341495"] = {name = "Neon Red Scooter", prices = {["default"] = 24.97}},
    ["rbxassetid://1306907886"] = {name = "Neon Red Skateboard", prices = {["default"] = 68.25}},
    ["rbxassetid://1256625563"] = {name = "Orange Neon Snowboard", prices = {["default"] = 63.27}},
    ["rbxassetid://1509340494"] = {name = "Neon White Scooter", prices = {["default"] = 317.61}},
    ["rbxassetid://1309919907"] = {name = "Neon White Skateboard", prices = {["default"] = 48.7}},
    ["rbxassetid://2860616613"] = {name = "Offroader", prices = {["default"] = 2.1}},
    ["rbxassetid://1265130049"] = {name = "Pink Neon Snowboard", prices = {["default"] = 210}},
    ["rbxassetid://1509329807"] = {name = "Pink Scooter", prices = {["default"] = 7.88}},
    ["rbxassetid://1306898507"] = {name = "Pink Skateboard", prices = {["default"] = 6.38}},
    ["rbxassetid://4361545125"] = {name = "Pizza Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://7368040075"] = {name = "Plant Powered Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9837424665"] = {name = "Rainbow Trail Magic Carpet", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601262"] = {name = "Prince Carriage", prices = {["default"] = 6.51}},
    ["rbxassetid://2854601314"] = {name = "Princess Carriage", prices = {["default"] = 28.86}},
    ["rbxassetid://4115248893"] = {name = "Pumpkin Carriage", prices = {["default"] = 46.87}},
    ["rbxassetid://7475654312"] = {name = "Racing Monoplane", prices = {["default"] = 2.1}},
    ["rbxassetid://10967874847"] = {name = "Galleon", prices = {["default"] = 2.1}},
    ["rbxassetid://10967808228"] = {name = "Old Sail Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992442"] = {name = "RGB Monster Truck", prices = {["default"] = 2.05}},
    ["rbxassetid://8481992324"] = {name = "RGB UFO", prices = {["default"] = 2.1}},
    ["rbxassetid://5882026006"] = {name = "Ribcage Carriage", prices = {["default"] = 3.91}},
    ["rbxassetid://1265128894"] = {name = "Roblox Snowboard", prices = {["default"] = 590.62}},
    ["rbxassetid://4797807111"] = {name = "Rocket Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://7368052482"] = {name = "Rocket Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://1257419042"] = {name = "Rocket Sled", prices = {["default"] = 1128.32}},
    ["rbxassetid://4564588042"] = {name = "Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601162"] = {name = "Royal Carriage", prices = {["default"] = 4.66}},
    ["rbxassetid://13741294258"] = {name = "Giant Cheetah Mount", prices = {["default"] = 735}},
    ["rbxassetid://4470749525"] = {name = "Santa's Sleigh", prices = {["default"] = 19.67}},
    ["rbxassetid://4470749209"] = {name = "Sled", prices = {["default"] = 2.1}},
    ["rbxassetid://9342853829"] = {name = "Snow Plow", prices = {["default"] = 2.1}},
    ["rbxassetid://9343367876"] = {name = "Tundra Exploration Machine", prices = {["default"] = 2.1}},
    ["rbxassetid://1265142495"] = {name = "Snow Snowboard", prices = {["default"] = 381.13}},
    ["rbxassetid://7165482648"] = {name = "Speedboat", prices = {["default"] = 2.1}},
    ["rbxassetid://12719600101"] = {name = "Daisymobile", prices = {["default"] = 21}},
    ["rbxassetid://12792507038"] = {name = "Flower Truck", prices = {["default"] = 112.88}},
    ["rbxassetid://12996592162"] = {name = "Lavender Teapot Carriage", prices = {["default"] = 30.19}},
    ["rbxassetid://12917527253"] = {name = "Rabbit Helicopter", prices = {["default"] = 26.25}},
    ["rbxassetid://12996592079"] = {name = "Rose Petal Carriage", prices = {["default"] = 39.38}},
    ["rbxassetid://12996592010"] = {name = "Royal Crown Carriage", prices = {["default"] = 18.36}},
    ["rbxassetid://6504033423"] = {name = "Squirrel Car", prices = {["default"] = 6.57}},
    ["rbxassetid://6798176757"] = {name = "Standard Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://6797010981"] = {name = "Standard Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10224002323"] = {name = "Emperor's Chariot", prices = {["default"] = 7.87}},
    ["rbxassetid://10202931873"] = {name = "Orchid Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://10202932215"] = {name = "Hovercraft", prices = {["default"] = 2.1}},
    ["rbxassetid://10224209770"] = {name = "Planetary Core Car", prices = {["default"] = 2.1}},
    ["rbxassetid://10203332627"] = {name = "Medieval Wagon", prices = {["default"] = 6.99}},
    ["rbxassetid://13607580379"] = {name = "Beach Buggy", prices = {["default"] = 4.87}},
    ["rbxassetid://13683681091"] = {name = "Beachgoer", prices = {["default"] = 6.38}},
    ["rbxassetid://3579315827"] = {name = "Surfboard", prices = {["default"] = 2.1}},
    ["rbxassetid://3186425945"] = {name = "SUV", prices = {["default"] = 2.61}},
    ["rbxassetid://1614139188"] = {name = "Multi-Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8727492188"] = {name = "Black Cab", prices = {["default"] = 2.63}},
    ["rbxassetid://8727477150"] = {name = "Yellow Taxi Cab", prices = {["default"] = 5.25}},
    ["rbxassetid://2783002443"] = {name = "Tiffany", prices = {["default"] = 9.18}},
    ["rbxassetid://3206264796"] = {name = "Tiny Convertible", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671636"] = {name = "Unicorn Cycle", prices = {["default"] = 355.16}},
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
    ["rbxassetid://1265135075"] = {name = "White Neon Snowboard", prices = {["default"] = 599.81}},
    ["rbxassetid://1509328859"] = {name = "White Scooter", prices = {["default"] = 10.08}},
    ["rbxassetid://1306898856"] = {name = "White Skateboard", prices = {["default"] = 6.51}},
    ["rbxassetid://1256624956"] = {name = "White Snowboard", prices = {["default"] = 10.34}},
    ["rbxassetid://7165482807"] = {name = "Wing Trunk Car", prices = {["default"] = 12.64}},
    ["rbxassetid://8080952782"] = {name = "Festive Deliveries Present Truck", prices = {["default"] = 37.98}},
    ["rbxassetid://8190703270"] = {name = "Festive Deliveries Sleigh", prices = {["default"] = 11.79}},
    ["rbxassetid://7975097837"] = {name = "Festive Ice Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://8190703329"] = {name = "Toy Rescue Helicopter", prices = {["default"] = 9.18}},
    ["rbxassetid://11697121962"] = {name = "Candy Snowmobile", prices = {["default"] = 3.94}},
    ["rbxassetid://11574949668"] = {name = "Giant Snowball", prices = {["default"] = 45.94}},
    ["rbxassetid://11764928443"] = {name = "Gingerbread Sleigh", prices = {["default"] = 90.81}},
    ["rbxassetid://11706055135"] = {name = "Husky Sled", prices = {["default"] = 27.38}},
    ["rbxassetid://11466900358"] = {name = "Icebreaker Ship", prices = {["default"] = 2.1}},
    ["rbxassetid://11768005537"] = {name = "Ice Plane", prices = {["default"] = 13.96}},
    ["rbxassetid://11706157454"] = {name = "Snowblower Toboggan", prices = {["default"] = 5.91}},
    ["rbxassetid://11582939967"] = {name = "Strawberry Shortcake Skates", prices = {["default"] = 2.61}},
    ["rbxassetid://11582928541"] = {name = "Strawberry Shortcake Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807321"] = {name = "Witch's Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1509321524"] = {name = "Wood Scooter", prices = {["default"] = 7.88}},
    ["rbxassetid://1306899055"] = {name = "Wood Skateboard", prices = {["default"] = 6.7}},
    ["rbxassetid://4361544852"] = {name = "Airplane Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4797806115"] = {name = "Angelic Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671618"] = {name = "Anna Rattle", prices = {["default"] = 3.52}},
    ["rbxassetid://4712355837"] = {name = "Astro Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4115251996"] = {name = "Axe Rattle", prices = {["default"] = 5.6}},
    ["rbxassetid://2657667102"] = {name = "Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779116"] = {name = "Balloons", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779170"] = {name = "Banana Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779233"] = {name = "Banana Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248143"] = {name = "Banjo", prices = {["default"] = 3.87}},
    ["rbxassetid://4470749845"] = {name = "Bauble Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468615"] = {name = "Briefcase Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907018"] = {name = "Bubblegum Machine Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046064"] = {name = "Bunny Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749083"] = {name = "Candle", prices = {["default"] = 2.1}},
    ["rbxassetid://6710107927"] = {name = "Candy Cannon", prices = {["default"] = 6914.03}},
    ["rbxassetid://3082046250"] = {name = "Carrot Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035756"] = {name = "Cat Plush", prices = {["default"] = 13.11}},
    ["rbxassetid://3009779289"] = {name = "Caticorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3082047003"] = {name = "Chick Plush", prices = {["default"] = 5.08}},
    ["rbxassetid://3082046215"] = {name = "Chocolate Bunny Balloon", prices = {["default"] = 6.06}},
    ["rbxassetid://1257271764"] = {name = "Christmas Cat Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749153"] = {name = "Cookie Dough Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://10979219546"] = {name = "Cotton Candy Stand", prices = {["default"] = 2.63}},
    ["rbxassetid://4115248463"] = {name = "Creepy Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035767"] = {name = "Croc Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://4115248599"] = {name = "Crossbow Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468734"] = {name = "Cymbal Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://4822522594"] = {name = "Dandelion Propeller", prices = {["default"] = 2.45}},
    ["rbxassetid://4797806584"] = {name = "Didgeridoo", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779323"] = {name = "Donut Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3454109877"] = {name = "Donut Throw Toy", prices = {["default"] = 40.39}},
    ["rbxassetid://3486907555"] = {name = "Dragon Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779349"] = {name = "Duck Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046102"] = {name = "Easter Bunny Plush", prices = {["default"] = 4.99}},
    ["rbxassetid://1555803323"] = {name = "Egg Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051109"] = {name = "Elephant Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750254"] = {name = "Elf Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://2657668953"] = {name = "Elf Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://5882028408"] = {name = "Eyeball Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035763"] = {name = "Fancy Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052395"] = {name = "Fancy Umbrella", prices = {["default"] = 3.44}},
    ["rbxassetid://3009779377"] = {name = "Flower Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291815"] = {name = "Flying Broomstick", prices = {["default"] = 4700.41}},
    ["rbxassetid://3454109803"] = {name = "Football Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://7368042855"] = {name = "Galaxy Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749638"] = {name = "Gift Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://1310513344"] = {name = "Glider", prices = {["default"] = 22.32}},
    ["rbxassetid://6936627177"] = {name = "Golden Maned Unicorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3142180004"] = {name = "Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907282"] = {name = "Griffin Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://1419098937"] = {name = "Heart Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://1419099271"] = {name = "Heart Plushie", prices = {["default"] = 3.44}},
    ["rbxassetid://2848331436"] = {name = "Heart Rattle", prices = {["default"] = 1050}},
    ["rbxassetid://2657670910"] = {name = "Horse Plush", prices = {["default"] = 2.59}},
    ["rbxassetid://3818347838"] = {name = "Hotdog Stand", prices = {["default"] = 4.61}},
    ["rbxassetid://1555807694"] = {name = "Hugging Egg", prices = {["default"] = 70.68}},
    ["rbxassetid://4470749277"] = {name = "Ice Club Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779419"] = {name = "Ice Cream Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4361546643"] = {name = "Ice Cream Rattle", prices = {["default"] = 1.74}},
    ["rbxassetid://4470749342"] = {name = "Ice Pick Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052390"] = {name = "Inflatable Sword", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051119"] = {name = "Jackhammer", prices = {["default"] = 105}},
    ["rbxassetid://3486908136"] = {name = "Kangaroo Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4822522509"] = {name = "Lavender Bundle", prices = {["default"] = 4.61}},
    ["rbxassetid://3523677453"] = {name = "Lemonade Stand", prices = {["default"] = 2.63}},
    ["rbxassetid://6475613071"] = {name = "Lime Slice Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051107"] = {name = "Llama Plush", prices = {["default"] = 6.5}},
    ["rbxassetid://4661940658"] = {name = "Magic House Door", prices = {["default"] = 21}},
    ["rbxassetid://3009779472"] = {name = "Marsh Balloon", prices = {["default"] = 2.63}},
    ["rbxassetid://3009779496"] = {name = "Marsh Plush", prices = {["default"] = 3.51}},
    ["rbxassetid://5057099190"] = {name = "Monkey Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099046"] = {name = "Monkey Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779607"] = {name = "Octopus Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749788"] = {name = "Ornament Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670921"] = {name = "Phoenix Plush", prices = {["default"] = 7.7}},
    ["rbxassetid://7368034465"] = {name = "Pink Cat Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544972"] = {name = "Plunger Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051114"] = {name = "Puppy Plush", prices = {["default"] = 3.26}},
    ["rbxassetid://3082046011"] = {name = "Rabbit Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055079"] = {name = "Rainbow Wand", prices = {["default"] = 3.82}},
    ["rbxassetid://4470749750"] = {name = "Reindeer Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779583"] = {name = "Rocket Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749474"] = {name = "Santa Leash", prices = {["default"] = 2.63}},
    ["rbxassetid://4470750189"] = {name = "Santa Rattle", prices = {["default"] = 2.43}},
    ["rbxassetid://5061468835"] = {name = "Scroll Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://6475612857"] = {name = "Shuttle Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5882028350"] = {name = "Skull Drum", prices = {["default"] = 2.6}},
    ["rbxassetid://4470749413"] = {name = "Sleigh Bells Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://6059308940"] = {name = "Snowball Launcher", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671626"] = {name = "Snowman Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749691"] = {name = "Snowman Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750120"] = {name = "Sock Chew Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052387"] = {name = "Squid Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468930"] = {name = "Staff Ingredient", prices = {["default"] = 24.34}},
    ["rbxassetid://6768659222"] = {name = "Standard Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055085"] = {name = "Starpower Wand", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779638"] = {name = "Telescope Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4710374217"] = {name = "Tennis Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4464390422"] = {name = "Turkey Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://3977264097"] = {name = "Unicorn Leash", prices = {["default"] = 5.24}},
    ["rbxassetid://3570154347"] = {name = "Unicorn Plush", prices = {["default"] = 525}},
    ["rbxassetid://2408055086"] = {name = "Wooden Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4155284126"] = {name = "Zombie Buffalo Plush", prices = {["default"] = 76.1}},
    ["rbxassetid://4880426741"] = {name = "Adventurer's Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426585"] = {name = "Adventurer's Sword", prices = {["default"] = 2.46}},
    ["rbxassetid://5726048254"] = {name = "Amber Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973461"] = {name = "Angel Wings", prices = {["default"] = 997.5}},
    ["rbxassetid://6380734633"] = {name = "Antenna", prices = {["default"] = 2.1}},
    ["rbxassetid://4849972567"] = {name = "Aviators", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973554"] = {name = "Bat Wings", prices = {["default"] = 11.63}},
    ["rbxassetid://6380843886"] = {name = "Bee Hive", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734557"] = {name = "Bee Wings", prices = {["default"] = 3.94}},
    ["rbxassetid://4849973352"] = {name = "Beret", prices = {["default"] = 2.05}},
    ["rbxassetid://5881347869"] = {name = "Bewitched Hat", prices = {["default"] = 2.63}},
    ["rbxassetid://5415514537"] = {name = "Black 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415514707"] = {name = "Black Boots", prices = {["default"] = 14.44}},
    ["rbxassetid://5415514845"] = {name = "Black Cozy Hood", prices = {["default"] = 3.93}},
    ["rbxassetid://5415515017"] = {name = "Black Designer Backpack", prices = {["default"] = 6.57}},
    ["rbxassetid://5415515284"] = {name = "Black Hightops", prices = {["default"] = 5.58}},
    ["rbxassetid://5415515507"] = {name = "Black Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426690"] = {name = "Black Scarf", prices = {["default"] = 6.56}},
    ["rbxassetid://5415515653"] = {name = "Black Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5444594385"] = {name = "Blue Butterfly Wings", prices = {["default"] = 19}},
    ["rbxassetid://4849980085"] = {name = "Blue Cat Ear Headphones", prices = {["default"] = 14.06}},
    ["rbxassetid://5415515800"] = {name = "Blue Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048365"] = {name = "Bone Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426624"] = {name = "Briefcase", prices = {["default"] = 2.1}},
    ["rbxassetid://6706595341"] = {name = "Bunny Ear Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975457"] = {name = "Buttoned Ushanka", prices = {["default"] = 2.63}},
    ["rbxassetid://4849978837"] = {name = "Buzz Off! Skateboard", prices = {["default"] = 3.94}},
    ["rbxassetid://5415516304"] = {name = "Cassette", prices = {["default"] = 7.64}},
    ["rbxassetid://4849975557"] = {name = "Chef Hat", prices = {["default"] = 19.04}},
    ["rbxassetid://6380734302"] = {name = "Cherry Earrings", prices = {["default"] = 3.07}},
    ["rbxassetid://6706591422"] = {name = "Chick Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://6706592723"] = {name = "Chick Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975633"] = {name = "Chicken Hat", prices = {["default"] = 42}},
    ["rbxassetid://4849972658"] = {name = "Clout Goggles", prices = {["default"] = 10.6}},
    ["rbxassetid://4849975702"] = {name = "Conductor Hat", prices = {["default"] = 3.91}},
    ["rbxassetid://4936545219"] = {name = "Cutlass", prices = {["default"] = 3.94}},
    ["rbxassetid://4849972740"] = {name = "Cyborg Shades", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037745"] = {name = "Daisy Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7601648534"] = {name = "Eco Blue Reusable Bottle Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542826699"] = {name = "Eco Blue Solar Panel Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810947"] = {name = "Eco Brown Branch Headphones", prices = {["default"] = 3.35}},
    ["rbxassetid://7542815049"] = {name = "Eco Brown Hiking Backpack", prices = {["default"] = 16.07}},
    ["rbxassetid://7542816175"] = {name = "Eco Green Leaf Afro", prices = {["default"] = 2.1}},
    ["rbxassetid://7542816369"] = {name = "Eco Green Leaf Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810810"] = {name = "Eco Orange Leaf Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542820583"] = {name = "Eco Orange Maple Cape", prices = {["default"] = 2.88}},
    ["rbxassetid://7542810709"] = {name = "Eco Orange Maple Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542817978"] = {name = "Eco Orange Maple Leaf Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://7542823324"] = {name = "Eco Orange Pumpkin Eyepatch", prices = {["default"] = 14.44}},
    ["rbxassetid://7542824283"] = {name = "Eco Orange Pumpkin Pie Wings", prices = {["default"] = 37.07}},
    ["rbxassetid://7542821672"] = {name = "Eco Red Mushroom Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://6706593596"] = {name = "Egg Barrette", prices = {["default"] = 2.1}},
    ["rbxassetid://6706594347"] = {name = "Egg Glasses", prices = {["default"] = 8.49}},
    ["rbxassetid://4850383048"] = {name = "Elf Hat", prices = {["default"] = 94.07}},
    ["rbxassetid://4849976006"] = {name = "Explorer Hat", prices = {["default"] = 2.63}},
    ["rbxassetid://4933495463"] = {name = "Eyepatch", prices = {["default"] = 4.34}},
    ["rbxassetid://6060998776"] = {name = "Festive Tree Hat", prices = {["default"] = 3.86}},
    ["rbxassetid://4853278462"] = {name = "Firey Aura", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979365"] = {name = "First Aid Bag", prices = {["default"] = 2.61}},
    ["rbxassetid://4849976218"] = {name = "Flamenco Hat", prices = {["default"] = 3.82}},
    ["rbxassetid://6437127230"] = {name = "Flower Collar", prices = {["default"] = 4.59}},
    ["rbxassetid://6380734218"] = {name = "Flower Crown", prices = {["default"] = 3.1}},
    ["rbxassetid://5415517076"] = {name = "Flowery Hair Bow", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048455"] = {name = "Forgotten Flower", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734014"] = {name = "Froggy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://6060998635"] = {name = "Fur Boots", prices = {["default"] = 3.78}},
    ["rbxassetid://5415517473"] = {name = "Gold Chain", prices = {["default"] = 68.57}},
    ["rbxassetid://5415517604"] = {name = "Gold Circle Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://5415517745"] = {name = "Gold Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979471"] = {name = "Golden Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730894"] = {name = "Goth Shoes", prices = {["default"] = 97.83}},
    ["rbxassetid://4849976420"] = {name = "Green Lotus", prices = {["default"] = 2.1}},
    ["rbxassetid://7368039312"] = {name = "Growing Flower Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4489907389"] = {name = "Halo", prices = {["default"] = 1102.5}},
    ["rbxassetid://5444594659"] = {name = "Handheld", prices = {["default"] = 4.66}},
    ["rbxassetid://4849976512"] = {name = "Head Chef", prices = {["default"] = 168}},
    ["rbxassetid://5067924536"] = {name = "Head Tie", prices = {["default"] = 3.28}},
    ["rbxassetid://6404037642"] = {name = "Headband", prices = {["default"] = 6.57}},
    ["rbxassetid://4849979572"] = {name = "Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521592"] = {name = "Hoop Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991420"] = {name = "Ice Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991330"] = {name = "Ice Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991245"] = {name = "Ice Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973617"] = {name = "Jade Moth Wings", prices = {["default"] = 6.57}},
    ["rbxassetid://4849979214"] = {name = "Jeff's Nametag", prices = {["default"] = 32.81}},
    ["rbxassetid://5415517859"] = {name = "Jetpack", prices = {["default"] = 3.94}},
    ["rbxassetid://5067924626"] = {name = "Kitsune Mask", prices = {["default"] = 6.38}},
    ["rbxassetid://4849973992"] = {name = "Lavender Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730364"] = {name = "Leaf Wings", prices = {["default"] = 3.94}},
    ["rbxassetid://6380730271"] = {name = "Leprechaun Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278902"] = {name = "Luggage", prices = {["default"] = 2.1}},
    ["rbxassetid://5067924890"] = {name = "Monkey King Crown", prices = {["default"] = 67.99}},
    ["rbxassetid://4849977086"] = {name = "Monocle", prices = {["default"] = 4.59}},
    ["rbxassetid://4849979887"] = {name = "Moon Tome", prices = {["default"] = 3.84}},
    ["rbxassetid://4849976759"] = {name = "Morion", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048545"] = {name = "Nautilus Shell Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976912"] = {name = "Ninja Headband", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037449"] = {name = "Orange Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727237"] = {name = "Orange Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977244"] = {name = "Party Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727177"] = {name = "Picnic Basket", prices = {["default"] = 3.94}},
    ["rbxassetid://5415518324"] = {name = "Pink 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518474"] = {name = "Pink Boots", prices = {["default"] = 5.57}},
    ["rbxassetid://5444594884"] = {name = "Pink Butterfly Wings", prices = {["default"] = 2.56}},
    ["rbxassetid://4849979637"] = {name = "Pink Cat Ear Headphones", prices = {["default"] = 50.84}},
    ["rbxassetid://5415518613"] = {name = "Pink Designer Backpack", prices = {["default"] = 3.91}},
    ["rbxassetid://4849972826"] = {name = "Pink Heart Glasses", prices = {["default"] = 42}},
    ["rbxassetid://5457768184"] = {name = "Pink Hightops", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518811"] = {name = "Pink Instant Camera", prices = {["default"] = 2.63}},
    ["rbxassetid://4849977427"] = {name = "Pink Lotus", prices = {["default"] = 2.1}},
    ["rbxassetid://5415520296"] = {name = "Pink Sneakers", prices = {["default"] = 3.81}},
    ["rbxassetid://4849977514"] = {name = "Pirate Hat", prices = {["default"] = 6.57}},
    ["rbxassetid://5444711861"] = {name = "Platinum Tiara", prices = {["default"] = 59.07}},
    ["rbxassetid://4849977607"] = {name = "Propeller Hat", prices = {["default"] = 87.87}},
    ["rbxassetid://4849972928"] = {name = "Purple Heart Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727007"] = {name = "Purple Masquerade Mask", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977695"] = {name = "Purple Rose", prices = {["default"] = 2.63}},
    ["rbxassetid://6404037362"] = {name = "Rain Boots", prices = {["default"] = 49.88}},
    ["rbxassetid://5415520831"] = {name = "Rain Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://7498079214"] = {name = "RB Battles Trophy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977830"] = {name = "Red Beanie", prices = {["default"] = 2.1}},
    ["rbxassetid://6380847814"] = {name = "Red Masquerade Mask", prices = {["default"] = 7.88}},
    ["rbxassetid://5415520972"] = {name = "Red Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521183"] = {name = "Red Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973276"] = {name = "Reindeer Antlers", prices = {["default"] = 10.49}},
    ["rbxassetid://4933495361"] = {name = "Respectful Mustache", prices = {["default"] = 36.72}},
    ["rbxassetid://8151013513"] = {name = "RGB Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978102"] = {name = "Rose", prices = {["default"] = 2.63}},
    ["rbxassetid://4933495425"] = {name = "Ruff", prices = {["default"] = 16.43}},
    ["rbxassetid://4849978200"] = {name = "Sailor Cap", prices = {["default"] = 72.45}},
    ["rbxassetid://4850382817"] = {name = "Santa Hat", prices = {["default"] = 262.22}},
    ["rbxassetid://5881348094"] = {name = "Scythe", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278537"] = {name = "Shadow Aura", prices = {["default"] = 32.8}},
    ["rbxassetid://4849980009"] = {name = "Shadow Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973681"] = {name = "Shadow Wings", prices = {["default"] = 127.05}},
    ["rbxassetid://4849972466"] = {name = "Shark Fin", prices = {["default"] = 3.84}},
    ["rbxassetid://4849973100"] = {name = "Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521379"] = {name = "Silver Chain", prices = {["default"] = 2.1}},
    ["rbxassetid://4849974099"] = {name = "Skeleton Shell", prices = {["default"] = 4.66}},
    ["rbxassetid://4849974434"] = {name = "Spike Collar", prices = {["default"] = 12.65}},
    ["rbxassetid://6380723429"] = {name = "Strawberry Hat", prices = {["default"] = 105.61}},
    ["rbxassetid://4849975162"] = {name = "Sun Tome", prices = {["default"] = 12.89}},
    ["rbxassetid://4849976090"] = {name = "Sushi Skateboard", prices = {["default"] = 15.75}},
    ["rbxassetid://4849976985"] = {name = "Turtle Shell", prices = {["default"] = 3.97}},
    ["rbxassetid://4849978035"] = {name = "Watermelon Backpack", prices = {["default"] = 2.88}},
    ["rbxassetid://5415522308"] = {name = "White Designer Backpack", prices = {["default"] = 6.55}},
    ["rbxassetid://5415522533"] = {name = "White Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979019"] = {name = "Windup Key", prices = {["default"] = 12.84}},
    ["rbxassetid://4849977314"] = {name = "Witch Hat", prices = {["default"] = 2.63}},
    ["rbxassetid://4849978608"] = {name = "Wizard Hat", prices = {["default"] = 6.23}},
    ["rbxassetid://5415522859"] = {name = "Yellow Designer Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://5415522973"] = {name = "Yellow Instant Camera", prices = {["default"] = 2.1}},
    ["rbxassetid://5415523115"] = {name = "Yellow Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277758"] = {name = "Airplane Stroller", prices = {["default"] = 62.74}},
    ["rbxassetid://2657667120"] = {name = "Baby Basket Stroller", prices = {["default"] = 51.17}},
    ["rbxassetid://2761277454"] = {name = "Balloon Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779202"] = {name = "Banana Stroller", prices = {["default"] = 9.31}},
    ["rbxassetid://3082046286"] = {name = "Bunny Stroller", prices = {["default"] = 37.65}},
    ["rbxassetid://3009779260"] = {name = "Cannon Stroller", prices = {["default"] = 3.52}},
    ["rbxassetid://3269748269"] = {name = "Car Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6475616233"] = {name = "Catapult Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248341"] = {name = "Cauldron Stroller", prices = {["default"] = 5.77}},
    ["rbxassetid://2408051111"] = {name = "Cradle Stroller", prices = {["default"] = 43.32}},
    ["rbxassetid://4361544460"] = {name = "Crate Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3486905775"] = {name = "Dog House Stroller", prices = {["default"] = 3.94}},
    ["rbxassetid://1408016951"] = {name = "Double Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1406692267"] = {name = "Droplet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277656"] = {name = "Duck Stroller", prices = {["default"] = 41.3}},
    ["rbxassetid://3082046174"] = {name = "Easter Egg Stroller", prices = {["default"] = 56.18}},
    ["rbxassetid://2761277703"] = {name = "Egg Stroller", prices = {["default"] = 1647.19}},
    ["rbxassetid://4822522123"] = {name = "Flower Stroller", prices = {["default"] = 23.63}},
    ["rbxassetid://3009779395"] = {name = "French Fries Stroller", prices = {["default"] = 6.27}},
    ["rbxassetid://3082046130"] = {name = "Half Egg Stroller", prices = {["default"] = 23.82}},
    ["rbxassetid://3486906113"] = {name = "Hatched Egg Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2848462165"] = {name = "Heart Stroller", prices = {["default"] = 283.5}},
    ["rbxassetid://6475613319"] = {name = "High Heel Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6967530077"] = {name = "Hover Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670917"] = {name = "Ice Cream Stroller", prices = {["default"] = 13.91}},
    ["rbxassetid://3486906383"] = {name = "Kangaroo Stroller", prices = {["default"] = 3.94}},
    ["rbxassetid://7368046225"] = {name = "Lunar Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936630605"] = {name = "Magic Carpet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936629525"] = {name = "Magic Moon Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6309085791"] = {name = "Palanquin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936631399"] = {name = "Pelican Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670918"] = {name = "Pizza Stroller", prices = {["default"] = 11.27}},
    ["rbxassetid://3009779443"] = {name = "Popsicle Stroller", prices = {["default"] = 7.82}},
    ["rbxassetid://6936628317"] = {name = "Princess Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://5882036757"] = {name = "Pumpkin Stroller", prices = {["default"] = 3.75}},
    ["rbxassetid://2408052388"] = {name = "Quad Stroller", prices = {["default"] = 222.5}},
    ["rbxassetid://2408035750"] = {name = "Race Car Stroller", prices = {["default"] = 64.32}},
    ["rbxassetid://6710108407"] = {name = "Rainbow Stroller", prices = {["default"] = 52.45}},
    ["rbxassetid://4470748252"] = {name = "Reindeer Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://8526099597"] = {name = "RGB Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2981204560"] = {name = "Rocket Ship Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://13986982302"] = {name = "Shopping Cart Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936628967"] = {name = "Teacup Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2982964426"] = {name = "Throne Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671637"] = {name = "Trike Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544584"] = {name = "Triple Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277803"] = {name = "Unicorn Stroller", prices = {["default"] = 72.11}},
    ["rbxassetid://2466291803"] = {name = "Vampire Stroller", prices = {["default"] = 93.69}},
    ["rbxassetid://3066606234"] = {name = "Wheelbarrow Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://113061955717247"] = {name = "Admin Abuse Box", prices = {["default"] = 2.05}},
    ["rbxassetid://5888839551"] = {name = "Bat Box", prices = {["default"] = 45.91}},
    ["rbxassetid://4510471983"] = {name = "Golden Gift", prices = {["default"] = 796.19}},
    ["rbxassetid://5057100696"] = {name = "Monkey Box", prices = {["default"] = 194}},
    ["rbxassetid://6240246974"] = {name = "Ox Box", prices = {["default"] = 6.22}},
    ["rbxassetid://5067925110"] = {name = "Premium Monkey Box", prices = {["default"] = 1378.13}},
    ["rbxassetid://4621220017"] = {name = "Rat Box", prices = {["default"] = 702.96}},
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