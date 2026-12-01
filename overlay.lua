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
    ["rbxassetid://137637490639925"] = {name = "Royal Mistletroll", prices = {["default"] = 689.38, ["Fly"] = 1131.64, ["Ride"] = 742.97, ["Fly|Ride"] = 809.82, ["Neon"] = 5250, ["Neon|Ride"] = 3111.71, ["Neon|Fly|Ride"] = 2795.63, ["Mega|Fly|Ride"] = 15412.43}},
    ["rbxassetid://140355753768438"] = {name = "Moonbeam Peacock", prices = {["default"] = 393.75, ["Fly"] = 507.91, ["Ride"] = 460.69, ["Fly|Ride"] = 367.5, ["Neon"] = 2828.2, ["Neon|Ride"] = 2294.25, ["Neon|Fly|Ride"] = 2361.19}},
    ["rbxassetid://18117855573"] = {name = "Balloon Unicorn", prices = {["default"] = 4987.5, ["Ride"] = 5250, ["Fly|Ride"] = 6318.11, ["Neon"] = 26157.86, ["Neon|Fly|Ride"] = 25226.25, ["Mega"] = 66454.52, ["Mega|Fly|Ride"] = 63626.32}},
    ["rbxassetid://75782719698946"] = {name = "Red Dutch Guinea Pig", prices = {["default"] = 131.25, ["Ride"] = 147.42, ["Fly|Ride"] = 193.78, ["Neon"] = 886.55, ["Neon|Ride"] = 1014.53, ["Neon|Fly|Ride"] = 1096.64, ["Mega|Fly|Ride"] = 6241.19}},
    ["rbxassetid://5067924142"] = {name = "Albino Monkey", prices = {["default"] = 458.07, ["Fly"] = 525, ["Ride"] = 458.93, ["Fly|Ride"] = 547.32, ["Neon|Ride"] = 2125.39, ["Neon|Fly|Ride"] = 1338.75, ["Mega|Fly|Ride"] = 5906.25}},
    ["rbxassetid://108312620331321"] = {name = "Villain Gibbon", prices = {["default"] = 7.87, ["Ride"] = 41.91, ["Fly|Ride"] = 59.69, ["Neon"] = 27.59, ["Neon|Ride"] = 54.81, ["Neon|Fly|Ride"] = 283.19, ["Mega"] = 252.92, ["Mega|Ride"] = 281.38, ["Mega|Fly|Ride"] = 409.5}},
    ["rbxassetid://17255958862"] = {name = "Alicorn", prices = {["default"] = 3.29, ["Fly"] = 21.23, ["Ride"] = 19.67, ["Fly|Ride"] = 56.44, ["Neon"] = 22.32, ["Neon|Fly"] = 50.09, ["Neon|Ride"] = 36.08, ["Neon|Fly|Ride"] = 90.3, ["Mega"] = 138.65, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 143.69, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://90170598608675"] = {name = "Moonbeam Butterfly", prices = {["default"] = 103.69, ["Fly"] = 656.25, ["Ride"] = 99.82, ["Fly|Ride"] = 163.32, ["Neon"] = 459.38, ["Neon|Ride"] = 511.88, ["Neon|Fly|Ride"] = 677.53, ["Mega|Ride"] = 1908.8, ["Mega|Fly|Ride"] = 1836.19}},
    ["rbxassetid://7126722445"] = {name = "Goldhorn", prices = {["default"] = 31.17, ["Fly"] = 143.19, ["Ride"] = 40.05, ["Fly|Ride"] = 73.85, ["Neon"] = 278.91, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 187.23, ["Mega"] = 2100, ["Mega|Ride"] = 2730, ["Mega|Fly|Ride"] = 735.51}},
    ["rbxassetid://13186021971"] = {name = "Cuddly Candle", prices = {["default"] = 13.91, ["Fly"] = 55.17, ["Ride"] = 26.25, ["Fly|Ride"] = 59.01, ["Neon"] = 133.41, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 156.96, ["Mega|Ride"] = 776.25, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://14146196672"] = {name = "Gargoyle", prices = {["default"] = 29.97, ["Fly"] = 58.95, ["Ride"] = 44.63, ["Fly|Ride"] = 91.88, ["Neon"] = 169.68, ["Neon|Ride"] = 156.81, ["Neon|Fly|Ride"] = 169.68, ["Mega|Ride"] = 988.35, ["Mega|Fly|Ride"] = 933.19}},
    ["rbxassetid://129762233626342"] = {name = "Royal Moon Egg", prices = {["default"] = 52.45}},
    ["rbxassetid://89693546199400"] = {name = "Cupid Dragon", prices = {["default"] = 315, ["Fly"] = 334.69, ["Ride"] = 315.51, ["Fly|Ride"] = 307.13, ["Neon|Ride"] = 953.47, ["Neon|Fly|Ride"] = 951.4, ["Mega|Fly|Ride"] = 4009.69}},
    ["rbxassetid://8665606875"] = {name = "Dancing Dragon", prices = {["default"] = 98.44, ["Fly"] = 91.88, ["Ride"] = 103.59, ["Fly|Ride"] = 117.53, ["Neon"] = 1414.65, ["Neon|Fly|Ride"] = 472.5, ["Mega|Fly|Ride"] = 2101.58}},
    ["rbxassetid://110411427278536"] = {name = "Huntsman Robin", prices = {["default"] = 2.5, ["Ride"] = 59.07, ["Fly|Ride"] = 92.28, ["Neon"] = 16.42, ["Neon|Ride"] = 66.84, ["Neon|Fly|Ride"] = 80.62, ["Mega"] = 142.12, ["Mega|Ride"] = 183.37, ["Mega|Fly|Ride"] = 424.19}},
    ["rbxassetid://10925517718"] = {name = "Lava Dragon", prices = {["default"] = 114.68, ["Fly"] = 124.69, ["Ride"] = 124.69, ["Fly|Ride"] = 150.02, ["Neon"] = 622.49, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 424.19, ["Mega|Fly|Ride"] = 1967.44}},
    ["rbxassetid://4797806482"] = {name = "Diamond Griffin", prices = {["default"] = 2.1, ["Fly"] = 21.76, ["Ride"] = 18.38, ["Fly|Ride"] = 31.61, ["Neon"] = 32.82, ["Neon|Fly"] = 106.08, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 198.32, ["Mega|Ride"] = 326.82, ["Mega|Fly|Ride"] = 422.63}},
    ["rbxassetid://122648024705835"] = {name = "Scarebear", prices = {["default"] = 30.19, ["Fly"] = 140.44, ["Ride"] = 52.49, ["Fly|Ride"] = 85.32, ["Neon"] = 154.87, ["Neon|Ride"] = 140.43, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 687.38, ["Mega|Ride"] = 706.22, ["Mega|Fly|Ride"] = 932.14}},
    ["rbxassetid://13104102169"] = {name = "Danger Egg", prices = {["default"] = 42.81}},
    ["rbxassetid://133163961974577"] = {name = "2D Doggy", prices = {["default"] = 40.03, ["Ride"] = 88.86, ["Neon"] = 636.27, ["Mega"] = 1050, ["Mega|Fly|Ride"] = 3120.6}},
    ["rbxassetid://126071806166898"] = {name = "Evil Chick", prices = {["default"] = 10.49, ["Fly"] = 31.5, ["Ride"] = 23.89, ["Fly|Ride"] = 142.12, ["Neon"] = 57.28, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 78.41, ["Neon|Fly|Ride"] = 132.78, ["Mega"] = 2345.72, ["Mega|Ride"] = 468.05, ["Mega|Fly|Ride"] = 624.83}},
    ["rbxassetid://5721843247"] = {name = "Dodo", prices = {["default"] = 30.08, ["Fly"] = 99.75, ["Ride"] = 45.89, ["Fly|Ride"] = 90.55, ["Neon"] = 249.57, ["Neon|Ride"] = 167.58, ["Neon|Fly|Ride"] = 236.15, ["Mega"] = 1681.32, ["Mega|Fly|Ride"] = 745.03}},
    ["rbxassetid://119640582603552"] = {name = "Violet Butterfly", prices = {["default"] = 41.58, ["Ride"] = 91.77, ["Fly|Ride"] = 124.2, ["Neon"] = 197.09, ["Neon|Ride"] = 424.24, ["Neon|Fly|Ride"] = 404.83, ["Mega"] = 1967.44, ["Mega|Ride"] = 1249.22, ["Mega|Fly|Ride"] = 936.08}},
    ["rbxassetid://16088264958"] = {name = "Volcanic Rhino", prices = {["default"] = 18.38, ["Ride"] = 34.54, ["Fly|Ride"] = 130.6, ["Neon"] = 131.25, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 312.88, ["Mega"] = 707.33, ["Mega|Ride"] = 565.06, ["Mega|Fly|Ride"] = 647.19}},
    ["rbxassetid://75251818654427"] = {name = "Apple Owl", prices = {["default"] = 35.44, ["Fly"] = 96.52, ["Ride"] = 52.5, ["Fly|Ride"] = 137.82, ["Neon"] = 274.97, ["Neon|Ride"] = 316.32, ["Neon|Fly|Ride"] = 492.19, ["Mega"] = 1131.51, ["Mega|Ride"] = 3181.33, ["Mega|Fly|Ride"] = 712.69}},
    ["rbxassetid://3181727433"] = {name = "Dragon", prices = {["default"] = 3.89, ["Fly"] = 15.73, ["Ride"] = 17.07, ["Fly|Ride"] = 37.89, ["Neon"] = 22.23, ["Neon|Fly"] = 35.96, ["Neon|Ride"] = 28.44, ["Neon|Fly|Ride"] = 81.29, ["Mega"] = 131.25, ["Mega|Fly"] = 209.9, ["Mega|Ride"] = 156.45, ["Mega|Fly|Ride"] = 217.88}},
    ["rbxassetid://121496682360324"] = {name = "Sugar Axolotl", prices = {["default"] = 285.58, ["Ride"] = 304.4, ["Fly|Ride"] = 367.5, ["Neon"] = 1397.68, ["Neon|Ride"] = 1555.86, ["Neon|Fly|Ride"] = 1312.5, ["Mega"] = 10463.36, ["Mega|Fly|Ride"] = 5460.75}},
    ["rbxassetid://11694854226"] = {name = "Shetland Pony Light Brown", prices = {["default"] = 13.11, ["Ride"] = 28.71, ["Fly|Ride"] = 134.9, ["Neon"] = 240.74, ["Neon|Ride"] = 304.5, ["Mega"] = 834.59, ["Mega|Fly|Ride"] = 702.07}},
    ["rbxassetid://4797806957"] = {name = "Golden Unicorn", prices = {["default"] = 3.81, ["Fly"] = 31.4, ["Ride"] = 17.07, ["Fly|Ride"] = 47.25, ["Neon"] = 29.65, ["Neon|Fly"] = 89.25, ["Neon|Ride"] = 28.8, ["Neon|Fly|Ride"] = 91.87, ["Mega"] = 337.24, ["Mega|Fly"] = 382.64, ["Mega|Ride"] = 226.95, ["Mega|Fly|Ride"] = 272.98}},
    ["rbxassetid://110822620060051"] = {name = "Frost Phoenix", prices = {["default"] = 65.63, ["Fly"] = 83.46, ["Ride"] = 91.65, ["Fly|Ride"] = 108.94, ["Neon"] = 249.38, ["Neon|Ride"] = 269.07, ["Neon|Fly|Ride"] = 262.49, ["Mega"] = 1414.65, ["Mega|Ride"] = 3088.73, ["Mega|Fly|Ride"] = 1636.27}},
    ["rbxassetid://13894724323"] = {name = "Billy Goat", prices = {["default"] = 11.46, ["Ride"] = 27.56, ["Fly|Ride"] = 115.5, ["Neon"] = 70.6, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 207.38, ["Mega"] = 704.16, ["Mega|Fly|Ride"] = 608.71}},
    ["rbxassetid://123037843357105"] = {name = "Glormy Leo", prices = {["default"] = 183.75, ["Fly"] = 245.44, ["Ride"] = 156.42, ["Fly|Ride"] = 278.24, ["Neon"] = 780.42, ["Neon|Ride"] = 590.63, ["Neon|Fly|Ride"] = 765.37, ["Mega"] = 6362.64, ["Mega|Fly|Ride"] = 2513.25}},
    ["rbxassetid://12479078933"] = {name = "Southeast Asia Egg", prices = {["default"] = 27.46}},
    ["rbxassetid://122739780018633"] = {name = "Quetzalcoatl", prices = {["default"] = 2.63, ["Fly"] = 31.39, ["Ride"] = 27.59, ["Fly|Ride"] = 43.32, ["Neon"] = 22.57, ["Neon|Fly"] = 77.44, ["Neon|Ride"] = 37.14, ["Neon|Fly|Ride"] = 95.49, ["Mega"] = 157.5, ["Mega|Fly"] = 224.57, ["Mega|Ride"] = 170.63, ["Mega|Fly|Ride"] = 231.32}},
    ["rbxassetid://70953296065239"] = {name = "Frostbite Bear", prices = {["default"] = 433.12, ["Ride"] = 475.76, ["Fly|Ride"] = 653.46, ["Neon"] = 2404.03, ["Neon|Ride"] = 1909.03, ["Neon|Fly|Ride"] = 2107.56, ["Mega|Ride"] = 52653.33, ["Mega|Fly|Ride"] = 9615.02}},
    ["rbxassetid://14978701948"] = {name = "Scarecrow Crow", prices = {["default"] = 6.09, ["Ride"] = 26.24, ["Fly|Ride"] = 71.07, ["Neon"] = 45.94, ["Neon|Fly"] = 142.12, ["Neon|Ride"] = 41.91, ["Neon|Fly|Ride"] = 210, ["Mega"] = 526.32, ["Mega|Ride"] = 529.17, ["Mega|Fly|Ride"] = 663.54}},
    ["rbxassetid://11191341630"] = {name = "Jousting Horse", prices = {["default"] = 109.47, ["Ride"] = 102.35, ["Fly|Ride"] = 141.82, ["Neon"] = 691.42, ["Neon|Ride"] = 437.64, ["Neon|Fly|Ride"] = 529.24, ["Mega|Ride"] = 6074.25, ["Mega|Fly|Ride"] = 1838.82}},
    ["rbxassetid://76801905892592"] = {name = "Royal Aztec Egg", prices = {["default"] = 34.13}},
    ["rbxassetid://98801943598121"] = {name = "Priceless Shrimp", prices = {["default"] = 15.92, ["Ride"] = 41.91, ["Fly|Ride"] = 262.5, ["Neon"] = 155.35, ["Neon|Ride"] = 248.18, ["Neon|Fly|Ride"] = 472.5, ["Mega"] = 547.84, ["Mega|Ride"] = 624.83, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://95214789806437"] = {name = "Aztec Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://18515755354"] = {name = "Cheetah", prices = {["default"] = 78.75, ["Ride"] = 131.24, ["Fly|Ride"] = 317.08, ["Neon"] = 704.16, ["Neon|Ride"] = 585.08, ["Neon|Fly|Ride"] = 687.75, ["Mega|Fly|Ride"] = 1857.91}},
    ["rbxassetid://18117855114"] = {name = "Corn Doggo", prices = {["default"] = 105, ["Fly"] = 184.55, ["Ride"] = 131.24, ["Fly|Ride"] = 184.53, ["Neon"] = 393.36, ["Neon|Ride"] = 388.12, ["Neon|Fly|Ride"] = 579.84, ["Mega"] = 1696.72, ["Mega|Ride"] = 1739.14, ["Mega|Fly|Ride"] = 1468.69}},
    ["rbxassetid://8972175010"] = {name = "Woodland Egg", prices = {["default"] = 41.03}},
    ["rbxassetid://3710823011"] = {name = "Golden Penguin", prices = {["default"] = 46.38, ["Fly"] = 56.44, ["Ride"] = 52.5, ["Fly|Ride"] = 52.39, ["Neon|Ride"] = 279.68, ["Neon|Fly|Ride"] = 275.63, ["Mega"] = 4241.76, ["Mega|Fly|Ride"] = 1216.69}},
    ["rbxassetid://136490701345923"] = {name = "Glormy Crab", prices = {["default"] = 3.94, ["Ride"] = 44.26, ["Fly|Ride"] = 131.25, ["Neon"] = 27.2, ["Neon|Ride"] = 63.19, ["Neon|Fly|Ride"] = 226.95, ["Mega"] = 142.12, ["Mega|Fly"] = 267.75, ["Mega|Ride"] = 212.1, ["Mega|Fly|Ride"] = 286.13}},
    ["rbxassetid://14782580581"] = {name = "Vampire Dragon", prices = {["default"] = 281.16, ["Fly"] = 375.36, ["Ride"] = 297.93, ["Fly|Ride"] = 301.19, ["Neon|Ride"] = 1272.97, ["Neon|Fly|Ride"] = 925.32, ["Mega|Fly|Ride"] = 4735.94}},
    ["rbxassetid://88405494856204"] = {name = "Solaris", prices = {["default"] = 51.14, ["Fly"] = 99.75, ["Ride"] = 60.11, ["Fly|Ride"] = 118.38, ["Neon"] = 262.34, ["Neon|Fly"] = 301.91, ["Neon|Ride"] = 296.31, ["Neon|Fly|Ride"] = 330.9, ["Mega|Fly|Ride"] = 1165.5}},
    ["rbxassetid://84468510887759"] = {name = "Orchid Butterfly", prices = {["default"] = 2968.54, ["Fly"] = 3537, ["Ride"] = 3150, ["Fly|Ride"] = 3100.13, ["Neon"] = 15600.93, ["Neon|Fly|Ride"] = 13256.04}},
    ["rbxassetid://11109286837"] = {name = "Lava Wolf", prices = {["default"] = 29.8, ["Fly"] = 57.28, ["Ride"] = 28.49, ["Fly|Ride"] = 87.94, ["Neon"] = 262.89, ["Neon|Ride"] = 223.13, ["Neon|Fly|Ride"] = 312.42, ["Mega"] = 1908.8, ["Mega|Ride"] = 1131.51, ["Mega|Fly|Ride"] = 1139.99}},
    ["rbxassetid://12403863809"] = {name = "Albino Gorilla", prices = {["default"] = 77.24, ["Ride"] = 93.34, ["Fly|Ride"] = 110.25, ["Neon"] = 309.09, ["Neon|Ride"] = 509.09, ["Neon|Fly|Ride"] = 566.36, ["Mega"] = 6362.64, ["Mega|Ride"] = 1872.13, ["Mega|Fly|Ride"] = 1404.11}},
    ["rbxassetid://6060988121"] = {name = "Snow Owl", prices = {["default"] = 20, ["Fly"] = 47.22, ["Ride"] = 41.91, ["Fly|Ride"] = 91.8, ["Neon"] = 129.94, ["Neon|Ride"] = 98.44, ["Neon|Fly|Ride"] = 169.32, ["Mega"] = 2598.75, ["Mega|Fly|Ride"] = 607.69}},
    ["rbxassetid://112630556645658"] = {name = "Moon Egg", prices = {["default"] = 7.23}},
    ["rbxassetid://10357473556"] = {name = "Golden Chow-Chow", prices = {["default"] = 32.16, ["Ride"] = 77.91, ["Fly|Ride"] = 105, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 279.97, ["Mega|Fly|Ride"] = 1716.52}},
    ["rbxassetid://5721843384"] = {name = "Fossil Egg", prices = {["default"] = 32.81}},
    ["rbxassetid://92775688228060"] = {name = "Papa Moose", prices = {["default"] = 210, ["Ride"] = 309.32, ["Fly|Ride"] = 341.25, ["Mega|Fly|Ride"] = 5656.4}},
    ["rbxassetid://12479991588"] = {name = "Frost Unicorn", prices = {["default"] = 525, ["Ride"] = 590.52, ["Fly|Ride"] = 766.5, ["Neon|Ride"] = 2828.55, ["Neon|Fly|Ride"] = 1837.5, ["Mega|Fly|Ride"] = 9542.91}},
    ["rbxassetid://9661880325"] = {name = "Zodiac Minion Egg", prices = {["default"] = 3.93}},
    ["rbxassetid://7126719832"] = {name = "Phoenix", prices = {["default"] = 27.2, ["Fly"] = 36.74, ["Ride"] = 35.35, ["Fly|Ride"] = 58.99, ["Neon"] = 194.31, ["Neon|Fly"] = 312.41, ["Neon|Ride"] = 139.13, ["Neon|Fly|Ride"] = 183.65, ["Mega|Ride"] = 742.32, ["Mega|Fly|Ride"] = 774.38}},
    ["rbxassetid://119386690822810"] = {name = "Royal Fairytale Egg", prices = {["default"] = 9.19}},
    ["rbxassetid://4440866299"] = {name = "Crow", prices = {["default"] = 4593.75, ["Ride"] = 5772.84, ["Fly|Ride"] = 4360.02, ["Neon|Fly|Ride"] = 10106.24, ["Mega|Fly|Ride"] = 40473.57}},
    ["rbxassetid://4797806531"] = {name = "Diamond Unicorn", prices = {["default"] = 6.56, ["Fly"] = 26.23, ["Ride"] = 20.37, ["Fly|Ride"] = 44.63, ["Neon"] = 58.97, ["Neon|Ride"] = 87.94, ["Neon|Fly|Ride"] = 154.88, ["Mega"] = 524.93, ["Mega|Ride"] = 328.02, ["Mega|Fly|Ride"] = 430.5}},
    ["rbxassetid://88817325500927"] = {name = "Kraken", prices = {["default"] = 13.1, ["Fly"] = 79.56, ["Ride"] = 27.46, ["Fly|Ride"] = 77.8, ["Neon"] = 62.53, ["Neon|Ride"] = 90.54, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 707.33, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 453.89}},
    ["rbxassetid://9490243442"] = {name = "Diamond King Penguin", prices = {["default"] = 137.88, ["Fly"] = 131.25, ["Ride"] = 128.63, ["Fly|Ride"] = 157.5, ["Neon|Fly|Ride"] = 468.05}},
    ["rbxassetid://107787284008278"] = {name = "Primal Kaijunior", prices = {["default"] = 13.07, ["Ride"] = 28.88, ["Fly|Ride"] = 142.12, ["Neon"] = 42.42, ["Neon|Ride"] = 171.77, ["Neon|Fly|Ride"] = 354.2, ["Mega"] = 1131.51, ["Mega|Ride"] = 838.38, ["Mega|Fly|Ride"] = 721.88}},
    ["rbxassetid://4506837037"] = {name = "Arctic Reindeer", prices = {["default"] = 1942.5, ["Fly"] = 2165.63, ["Ride"] = 2064.95, ["Fly|Ride"] = 1706.25, ["Neon|Ride"] = 5373.9, ["Neon|Fly|Ride"] = 3542.44, ["Mega|Fly|Ride"] = 10500}},
    ["rbxassetid://4184878149"] = {name = "Bat Dragon", prices = {["default"] = 31351.69, ["Fly"] = 26250, ["Ride"] = 24806.25, ["Fly|Ride"] = 23492.44, ["Neon|Ride"] = 65625, ["Neon|Fly|Ride"] = 62220.27, ["Mega"] = 210000, ["Mega|Fly|Ride"] = 189484.32}},
    ["rbxassetid://118641789458122"] = {name = "Gilded Snake", prices = {["default"] = 15.69, ["Fly"] = 393.75, ["Ride"] = 34.1, ["Fly|Ride"] = 92.08, ["Neon"] = 125.19, ["Neon|Ride"] = 178.38, ["Neon|Fly|Ride"] = 339.35, ["Mega"] = 1131.51, ["Mega|Ride"] = 742.32, ["Mega|Fly|Ride"] = 948.49}},
    ["rbxassetid://71844856693163"] = {name = "Purrowl", prices = {["default"] = 2.63, ["Fly"] = 71.07, ["Ride"] = 27.57, ["Fly|Ride"] = 105, ["Neon"] = 13.02, ["Neon|Fly"] = 53.04, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 142.13, ["Mega"] = 124.69, ["Mega|Ride"] = 152.65, ["Mega|Fly|Ride"] = 240.19}},
    ["rbxassetid://7195311687"] = {name = "Mythic Egg", prices = {["default"] = 23.49}},
    ["rbxassetid://102330087609546"] = {name = "Fire Mare", prices = {["default"] = 5.35, ["Ride"] = 24.91, ["Fly|Ride"] = 106.07, ["Neon"] = 40.69, ["Neon|Ride"] = 124.27, ["Neon|Fly|Ride"] = 132.78, ["Mega"] = 157.5, ["Mega|Ride"] = 300.57, ["Mega|Fly|Ride"] = 274.32}},
    ["rbxassetid://16659215347"] = {name = "Candyfloss Chick", prices = {["default"] = 656.25, ["Ride"] = 693.36, ["Fly|Ride"] = 748.13, ["Neon|Fly|Ride"] = 2120.89, ["Mega"] = 11311.72, ["Mega|Fly|Ride"] = 10141.04}},
    ["rbxassetid://9281950769"] = {name = "Sugar Glider", prices = {["default"] = 853.13, ["Ride"] = 826.88, ["Fly|Ride"] = 945.05, ["Neon|Fly|Ride"] = 3816.53, ["Mega|Fly|Ride"] = 12725.27}},
    ["rbxassetid://15485137935"] = {name = "Fleur De Ice", prices = {["default"] = 16.7, ["Fly"] = 57.28, ["Ride"] = 30.18, ["Fly|Ride"] = 78.75, ["Neon"] = 131.25, ["Neon|Ride"] = 158.66, ["Neon|Fly|Ride"] = 217.86, ["Mega|Ride"] = 3276.23, ["Mega|Fly|Ride"] = 628.59}},
    ["rbxassetid://6498256269"] = {name = "Ocean Egg", prices = {["default"] = 32.8}},
    ["rbxassetid://8704877940"] = {name = "Lavender Dragon", prices = {["default"] = 40.68, ["Fly"] = 105, ["Ride"] = 64.22, ["Fly|Ride"] = 131.25, ["Neon|Ride"] = 357.34, ["Neon|Fly|Ride"] = 283.19, ["Mega|Ride"] = 1696.72, ["Mega|Fly|Ride"] = 1598.63}},
    ["rbxassetid://13685038182"] = {name = "Leviathan", prices = {["default"] = 68.16, ["Fly"] = 91.88, ["Ride"] = 71.61, ["Fly|Ride"] = 195.57, ["Neon"] = 351.75, ["Neon|Ride"] = 468.07, ["Neon|Fly|Ride"] = 707.41, ["Mega"] = 2137.03, ["Mega|Ride"] = 1696.72, ["Mega|Fly|Ride"] = 1089.09}},
    ["rbxassetid://4797806358"] = {name = "Diamond Dragon", prices = {["default"] = 2.63, ["Fly"] = 20.25, ["Ride"] = 19.1, ["Fly|Ride"] = 38.03, ["Neon"] = 16.27, ["Neon|Fly"] = 125.22, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 112.22, ["Mega"] = 566.29, ["Mega|Ride"] = 359.23, ["Mega|Fly|Ride"] = 396.38}},
    ["rbxassetid://5862774327"] = {name = "Cerberus", prices = {["default"] = 51.19, ["Fly"] = 67.1, ["Ride"] = 64.32, ["Fly|Ride"] = 111.57, ["Neon"] = 1130.45, ["Neon|Ride"] = 275.63, ["Neon|Fly|Ride"] = 229.68, ["Mega|Fly|Ride"] = 1010.63}},
    ["rbxassetid://74012786571707"] = {name = "Three Blind Mice", prices = {["default"] = 3.29, ["Ride"] = 35.35, ["Fly|Ride"] = 95.85, ["Neon"] = 20.74, ["Neon|Ride"] = 65.62, ["Neon|Fly|Ride"] = 156.19, ["Mega"] = 205.63, ["Mega|Fly"] = 339.35, ["Mega|Ride"] = 267.75, ["Mega|Fly|Ride"] = 312.85}},
    ["rbxassetid://15931348363"] = {name = "Criosphinx", prices = {["default"] = 11.03, ["Fly"] = 65.63, ["Ride"] = 30.77, ["Fly|Ride"] = 57.28, ["Neon"] = 147, ["Neon|Ride"] = 138.36, ["Neon|Fly|Ride"] = 210, ["Mega"] = 1050, ["Mega|Fly|Ride"] = 608.71}},
    ["rbxassetid://118278167134251"] = {name = "Influencer Gibbon", prices = {["default"] = 28.43, ["Ride"] = 127.28, ["Fly|Ride"] = 114.54, ["Neon"] = 212.1, ["Neon|Ride"] = 346.38, ["Neon|Fly|Ride"] = 564.78, ["Mega|Fly|Ride"] = 848.35}},
    ["rbxassetid://17059982206"] = {name = "Dimorphodon", prices = {["default"] = 11.22, ["Fly"] = 28.65, ["Ride"] = 40.48, ["Fly|Ride"] = 44.63, ["Neon"] = 103.69, ["Neon|Ride"] = 63.18, ["Neon|Fly|Ride"] = 183.37, ["Mega"] = 1060.45, ["Mega|Ride"] = 843.04, ["Mega|Fly|Ride"] = 494.18}},
    ["rbxassetid://119212313534429"] = {name = "Giant Panda", prices = {["default"] = 5463.72, ["Ride"] = 4725, ["Fly|Ride"] = 4528.77, ["Neon"] = 26865.17, ["Neon|Fly|Ride"] = 23402.69}},
    ["rbxassetid://6060998707"] = {name = "Frost Fury", prices = {["default"] = 185.07, ["Fly"] = 185.07, ["Ride"] = 164.07, ["Fly|Ride"] = 235.91, ["Neon|Fly|Ride"] = 497.44, ["Mega|Fly|Ride"] = 1939.46}},
    ["rbxassetid://88882779021298"] = {name = "Kitty Bat", prices = {["default"] = 18.38, ["Fly"] = 52.48, ["Ride"] = 43.26, ["Fly|Ride"] = 72.19, ["Neon"] = 61.69, ["Neon|Fly"] = 104.51, ["Neon|Ride"] = 76.13, ["Neon|Fly|Ride"] = 144.38, ["Mega"] = 223.13, ["Mega|Fly"] = 295.32, ["Mega|Ride"] = 246.44, ["Mega|Fly|Ride"] = 289.33}},
    ["rbxassetid://16441372760"] = {name = "Diamond Mahi Mahi", prices = {["default"] = 2.37, ["Fly"] = 40.98, ["Ride"] = 19.88, ["Fly|Ride"] = 84.84, ["Neon"] = 22.32, ["Neon|Ride"] = 106.08}},
    ["rbxassetid://3199974169"] = {name = "Royal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://84714602656867"] = {name = "Slimingo", prices = {["default"] = 31.5, ["Fly"] = 147.36, ["Ride"] = 58.09, ["Fly|Ride"] = 105, ["Neon"] = 114.19, ["Neon|Fly"] = 335.81, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 261.16, ["Mega"] = 219.14, ["Mega|Ride"] = 389.2, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://3409443710"] = {name = "Giraffe", prices = {["default"] = 18571.88, ["Ride"] = 11082.75, ["Fly|Ride"] = 11418.75, ["Neon|Fly|Ride"] = 23625, ["Mega|Fly|Ride"] = 131250}},
    ["rbxassetid://121215031043780"] = {name = "Velocirooster", prices = {["default"] = 138.94, ["Ride"] = 145.32, ["Fly|Ride"] = 229.69, ["Neon"] = 1404.03, ["Neon|Fly|Ride"] = 1075.44, ["Mega"] = 2969.24, ["Mega|Fly|Ride"] = 2808.2}},
    ["rbxassetid://5067925034"] = {name = "Ninja Monkey", prices = {["default"] = 46.5, ["Fly"] = 459.38, ["Ride"] = 49.83, ["Fly|Ride"] = 59.07, ["Neon|Fly"] = 468.02, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 328.13, ["Mega|Fly|Ride"] = 2029.13}},
    ["rbxassetid://10618035564"] = {name = "Baku", prices = {["default"] = 6.57, ["Ride"] = 25.26, ["Fly|Ride"] = 70.26, ["Neon"] = 72.19, ["Neon|Ride"] = 79.56, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 2545.07, ["Mega|Ride"] = 398.9, ["Mega|Fly|Ride"] = 400.32}},
    ["rbxassetid://13665641282"] = {name = "Shark Puppy", prices = {["default"] = 315, ["Fly"] = 842, ["Ride"] = 375.38, ["Fly|Ride"] = 432.92, ["Neon"] = 1402.59, ["Neon|Ride"] = 1115.63, ["Neon|Fly|Ride"] = 1181.25, ["Mega"] = 4236.48, ["Mega|Fly|Ride"] = 5052.87}},
    ["rbxassetid://119447343321908"] = {name = "Tealwood Monster", prices = {["default"] = 6.07, ["Fly"] = 57.75, ["Ride"] = 35.35, ["Fly|Ride"] = 127.26, ["Neon"] = 27.54, ["Neon|Ride"] = 63.65, ["Mega"] = 123.38, ["Mega|Fly"] = 278.37, ["Mega|Ride"] = 199.03, ["Mega|Fly|Ride"] = 232.15}},
    ["rbxassetid://85568505745239"] = {name = "Latte Kitsune", prices = {["default"] = 102.38, ["Fly"] = 126.16, ["Ride"] = 106.32, ["Fly|Ride"] = 157.5, ["Neon"] = 504.29, ["Neon|Ride"] = 356.66, ["Neon|Fly|Ride"] = 411.73, ["Mega"] = 2185.72, ["Mega|Fly|Ride"] = 1537.7}},
    ["rbxassetid://3181727727"] = {name = "Griffin", prices = {["default"] = 11.48, ["Fly"] = 17.05, ["Ride"] = 15.74, ["Fly|Ride"] = 26.25, ["Neon|Ride"] = 102.33, ["Neon|Fly|Ride"] = 82.03, ["Mega"] = 2545.07, ["Mega|Fly|Ride"] = 312.42}},
    ["rbxassetid://4822753215"] = {name = "Golden Egg", prices = {["default"] = 7.86}},
    ["rbxassetid://116463571924920"] = {name = "Prismatic Butterfly", prices = {["default"] = 62.99, ["Ride"] = 178.5, ["Fly|Ride"] = 525, ["Neon"] = 341.25, ["Neon|Fly"] = 1696.72, ["Neon|Ride"] = 368.03, ["Neon|Fly|Ride"] = 565.31, ["Mega|Ride"] = 2231.25, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://8596153183"] = {name = "Chameleon", prices = {["default"] = 13.11, ["Ride"] = 30.07, ["Fly|Ride"] = 86.98, ["Neon"] = 57.28, ["Neon|Ride"] = 104.9, ["Neon|Fly|Ride"] = 225.3, ["Mega"] = 673.4, ["Mega|Ride"] = 511.88, ["Mega|Fly|Ride"] = 758.9}},
    ["rbxassetid://110774856122162"] = {name = "Gemstone Egg", prices = {["default"] = 31.5}},
    ["rbxassetid://14892649590"] = {name = "Dire Stag", prices = {["default"] = 15.65, ["Fly"] = 210, ["Ride"] = 49.26, ["Fly|Ride"] = 142.76, ["Neon"] = 154.74, ["Neon|Ride"] = 104.99, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 1543.5, ["Mega|Ride"] = 949.1, ["Mega|Fly|Ride"] = 566.29}},
    ["rbxassetid://106744890070136"] = {name = "Oakee Wizard", prices = {["default"] = 3.94, ["Ride"] = 31.61, ["Neon"] = 18.27, ["Neon|Ride"] = 138.94, ["Neon|Fly|Ride"] = 321.57, ["Mega"] = 106.32, ["Mega|Ride"] = 258.77, ["Mega|Fly|Ride"] = 397.69}},
    ["rbxassetid://9938967576"] = {name = "Chocolate Chow-Chow", prices = {["default"] = 11.69, ["Ride"] = 27.5, ["Fly|Ride"] = 76.39, ["Neon"] = 212.1, ["Neon|Ride"] = 140.43, ["Neon|Fly|Ride"] = 312.42, ["Mega"] = 706.27, ["Mega|Ride"] = 624.83, ["Mega|Fly|Ride"] = 468.57}},
    ["rbxassetid://9174893483"] = {name = "Mechapup", prices = {["default"] = 301.88, ["Fly"] = 437.75, ["Ride"] = 262.49, ["Fly|Ride"] = 321.56, ["Neon|Fly|Ride"] = 1050, ["Mega"] = 6362.64, ["Mega|Fly|Ride"] = 7020.45}},
    ["rbxassetid://15292843858"] = {name = "Mecha Meow", prices = {["default"] = 33.68, ["Ride"] = 45.05, ["Fly|Ride"] = 123.59, ["Neon"] = 190.4, ["Neon|Ride"] = 183.73, ["Neon|Fly|Ride"] = 312.85, ["Mega"] = 847.3, ["Mega|Ride"] = 644.73, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://15931200262"] = {name = "Cactus Friend", prices = {["default"] = 43.63, ["Ride"] = 56.44, ["Fly|Ride"] = 91.88, ["Neon"] = 323.5, ["Neon|Fly"] = 212.1, ["Neon|Ride"] = 280.23, ["Neon|Fly|Ride"] = 388.5, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 702.19}},
    ["rbxassetid://127221459636244"] = {name = "Strawberry Shortcake Ducky", prices = {["default"] = 15.18, ["Fly"] = 125.24, ["Ride"] = 42, ["Fly|Ride"] = 131.25, ["Neon"] = 82.01, ["Neon|Fly"] = 234.02, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 155.19, ["Mega"] = 445.45, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 511.88}},
    ["rbxassetid://4470748644"] = {name = "Frost Dragon", prices = {["default"] = 11287.5, ["Fly"] = 11234.58, ["Ride"] = 11089.32, ["Fly|Ride"] = 7809.38, ["Neon|Fly|Ride"] = 13912.5, ["Mega|Fly|Ride"] = 39375}},
    ["rbxassetid://15365667976"] = {name = "Chocolate Chip Bat Dragon", prices = {["default"] = 1453.53, ["Fly"] = 1286.25, ["Ride"] = 1575, ["Fly|Ride"] = 1212.75, ["Neon|Fly|Ride"] = 4198.69, ["Mega|Fly|Ride"] = 15217.47}},
    ["rbxassetid://16898343164"] = {name = "Pirate Ghost Capuchin Monkey", prices = {["default"] = 569.93, ["Ride"] = 406.01, ["Fly|Ride"] = 566.29, ["Neon"] = 1402.15, ["Neon|Ride"] = 1272.69, ["Neon|Fly|Ride"] = 1357.54, ["Mega"] = 14437.5, ["Mega|Fly|Ride"] = 6080.57}},
    ["rbxassetid://6404812772"] = {name = "Golden Ladybug", prices = {["default"] = 11.82, ["Fly"] = 22.05, ["Ride"] = 19.21, ["Fly|Ride"] = 45.68, ["Neon"] = 142.12, ["Neon|Ride"] = 109.26, ["Neon|Fly|Ride"] = 120.9, ["Mega|Fly|Ride"] = 546.14}},
    ["rbxassetid://95029455226760"] = {name = "Easter Bunny", prices = {["default"] = 4.64, ["Fly"] = 131.25, ["Ride"] = 42.05, ["Fly|Ride"] = 105, ["Neon"] = 19.85, ["Neon|Ride"] = 27.18, ["Mega"] = 118.13, ["Mega|Ride"] = 169.32, ["Mega|Fly|Ride"] = 286.28}},
    ["rbxassetid://5307473113"] = {name = "Kitsune", prices = {["default"] = 22.25, ["Fly"] = 44.02, ["Ride"] = 39.26, ["Fly|Ride"] = 65.63, ["Neon"] = 127.26, ["Neon|Fly"] = 212.1, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 148.83, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://4797806780"] = {name = "Golden Dragon", prices = {["default"] = 2.63, ["Fly"] = 18.8, ["Ride"] = 16.16, ["Fly|Ride"] = 32.89, ["Neon"] = 19.69, ["Neon|Fly"] = 53.84, ["Neon|Ride"] = 32.89, ["Neon|Fly|Ride"] = 72.19, ["Mega"] = 198.32, ["Mega|Ride"] = 240.74, ["Mega|Fly|Ride"] = 255.94}},
    ["rbxassetid://135649428081307"] = {name = "Sakura Spirit", prices = {["default"] = 183.75, ["Fly"] = 294.16, ["Ride"] = 239.85, ["Fly|Ride"] = 275.63, ["Neon|Ride"] = 1099.94, ["Neon|Fly|Ride"] = 721.88, ["Mega|Fly|Ride"] = 4452.8}},
    ["rbxassetid://11109110190"] = {name = "White Amazon", prices = {["default"] = 23.63, ["Fly"] = 57.28, ["Ride"] = 28.65, ["Fly|Ride"] = 69.57, ["Neon"] = 131.25, ["Neon|Ride"] = 125.99, ["Neon|Fly|Ride"] = 131.24, ["Mega|Ride"] = 591.74, ["Mega|Fly|Ride"] = 656.24}},
    ["rbxassetid://9475753542"] = {name = "Golden Albatross", prices = {["default"] = 6.89, ["Fly"] = 17.41, ["Ride"] = 16.98, ["Fly|Ride"] = 32.8, ["Neon|Fly"] = 119.44, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 424.19, ["Mega|Ride"] = 584.32, ["Mega|Fly|Ride"] = 284.82}},
    ["rbxassetid://12778628831"] = {name = "Emperor Gorilla", prices = {["default"] = 508.03, ["Fly"] = 656.25, ["Ride"] = 484.32, ["Fly|Ride"] = 467.67, ["Neon"] = 1272.54, ["Mega|Ride"] = 27613.74, ["Mega|Fly|Ride"] = 8695.61}},
    ["rbxassetid://13672542902"] = {name = "Hot Doggo", prices = {["default"] = 1234.15, ["Ride"] = 1047.89, ["Fly|Ride"] = 1305.94, ["Neon"] = 4962.87, ["Neon|Fly|Ride"] = 3570, ["Mega|Fly|Ride"] = 13432.59}},
    ["rbxassetid://8070897995"] = {name = "Ice Golem", prices = {["default"] = 56.88, ["Fly"] = 136.5, ["Ride"] = 52.5, ["Fly|Ride"] = 77.18, ["Neon"] = 517.51, ["Neon|Ride"] = 414.75, ["Neon|Fly|Ride"] = 280.01, ["Mega"] = 1113.48, ["Mega|Fly|Ride"] = 1312.49}},
    ["rbxassetid://128225904426926"] = {name = "Rose Dragon", prices = {["default"] = 131.25, ["Fly"] = 185.36, ["Ride"] = 124.59, ["Fly|Ride"] = 194.23, ["Neon"] = 559.93, ["Neon|Ride"] = 590.63, ["Neon|Fly|Ride"] = 560.42, ["Mega|Fly|Ride"] = 3493.1}},
    ["rbxassetid://13883274830"] = {name = "Pirate Hermit Crab", prices = {["default"] = 27.5, ["Ride"] = 59.07, ["Fly|Ride"] = 71.07, ["Neon"] = 183.75, ["Neon|Ride"] = 262.8, ["Mega"] = 848.36, ["Mega|Ride"] = 936.08, ["Mega|Fly|Ride"] = 990.46}},
    ["rbxassetid://95213400890066"] = {name = "Diamond Hummingbird", prices = {["default"] = 105.52, ["Ride"] = 141.1, ["Fly|Ride"] = 240.74, ["Neon"] = 1555.68, ["Neon|Ride"] = 1272.69, ["Neon|Fly|Ride"] = 1696.92}},
    ["rbxassetid://10453528102"] = {name = "Diamond Butterfly", prices = {["default"] = 1443.75, ["Fly"] = 1691.62, ["Ride"] = 1387.95, ["Fly|Ride"] = 1662.78, ["Neon|Fly|Ride"] = 6562.49, ["Mega|Fly|Ride"] = 31515.94}},
    ["rbxassetid://12778628650"] = {name = "Astronaut Gorilla", prices = {["default"] = 45.94, ["Ride"] = 65.63, ["Fly|Ride"] = 105, ["Neon"] = 316.4, ["Neon|Ride"] = 234.4, ["Neon|Fly|Ride"] = 258.79, ["Mega"] = 1980.91, ["Mega|Ride"] = 2332.99, ["Mega|Fly|Ride"] = 2093.88}},
    ["rbxassetid://4708551306"] = {name = "Kangaroo", prices = {["default"] = 573.57, ["Fly"] = 675.93, ["Ride"] = 539.44, ["Fly|Ride"] = 550.71, ["Neon|Fly|Ride"] = 1023.75, ["Mega|Fly|Ride"] = 2988.85}},
    ["rbxassetid://9542440966"] = {name = "Capricorn", prices = {["default"] = 19.69, ["Fly"] = 52.45, ["Ride"] = 30.19, ["Fly|Ride"] = 89.25, ["Neon"] = 156.96, ["Neon|Ride"] = 141.12, ["Neon|Fly|Ride"] = 224.86, ["Mega|Fly|Ride"] = 1040.29}},
    ["rbxassetid://9678195673"] = {name = "Ancient Dragon", prices = {["default"] = 2.63, ["Fly"] = 18.31, ["Ride"] = 16.96, ["Fly|Ride"] = 31.48, ["Neon"] = 23.18, ["Neon|Fly"] = 46.1, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 78.73, ["Mega"] = 134.79, ["Mega|Fly"] = 156.8, ["Mega|Ride"] = 146.28, ["Mega|Fly|Ride"] = 215.25}},
    ["rbxassetid://132388343771587"] = {name = "Kelp Captain", prices = {["default"] = 47.18, ["Ride"] = 66.94, ["Fly|Ride"] = 252, ["Neon"] = 1131.51, ["Neon|Ride"] = 420, ["Mega"] = 1404.11, ["Mega|Fly|Ride"] = 1253.97}},
    ["rbxassetid://15148532648"] = {name = "Werewolf", prices = {["default"] = 514.86, ["Fly"] = 899.07, ["Ride"] = 478.94, ["Fly|Ride"] = 498.75, ["Neon"] = 1443.75, ["Neon|Ride"] = 1626.93, ["Neon|Fly|Ride"] = 1443.75, ["Mega|Fly|Ride"] = 5444.32}},
    ["rbxassetid://86323568215409"] = {name = "Tortoiseshell Guinea Pig", prices = {["default"] = 580.78, ["Ride"] = 574.88, ["Fly|Ride"] = 728.44, ["Neon"] = 8483.52, ["Neon|Ride"] = 1981.16, ["Mega|Fly|Ride"] = 9049.37}},
    ["rbxassetid://5973019152"] = {name = "Robo Dog", prices = {["default"] = 13.13, ["Fly"] = 19.69, ["Ride"] = 21, ["Fly|Ride"] = 35.44, ["Neon"] = 142.12, ["Neon|Ride"] = 83.61, ["Neon|Fly|Ride"] = 98.98, ["Mega|Fly|Ride"] = 510.57}},
    ["rbxassetid://7734928470"] = {name = "Halloween Golden Mummy Cat", prices = {["default"] = 5.92, ["Ride"] = 18.38, ["Fly|Ride"] = 76.37, ["Neon"] = 51, ["Neon|Ride"] = 68.25, ["Neon|Fly|Ride"] = 424.19, ["Mega"] = 707.33, ["Mega|Ride"] = 451.03, ["Mega|Fly|Ride"] = 477.75}},
    ["rbxassetid://137429532189183"] = {name = "Fire Stallion", prices = {["default"] = 3.56, ["Ride"] = 19.48, ["Fly|Ride"] = 50.55, ["Neon"] = 19.57, ["Neon|Fly"] = 113.38, ["Neon|Ride"] = 31.5, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 120.11, ["Mega|Ride"] = 151.56, ["Mega|Fly|Ride"] = 158.08}},
    ["rbxassetid://7215324578"] = {name = "Axolotl", prices = {["default"] = 34.12, ["Fly"] = 50.51, ["Ride"] = 32.8, ["Fly|Ride"] = 78.66, ["Neon|Ride"] = 189.86, ["Neon|Fly|Ride"] = 164.07, ["Mega|Fly|Ride"] = 786.72}},
    ["rbxassetid://111805565268081"] = {name = "Black Widow", prices = {["default"] = 25.45, ["Ride"] = 51.19, ["Fly|Ride"] = 525, ["Neon"] = 348.99, ["Neon|Ride"] = 406.88, ["Neon|Fly|Ride"] = 695.63, ["Mega"] = 1404.11, ["Mega|Ride"] = 1123.02, ["Mega|Fly|Ride"] = 1545.91}},
    ["rbxassetid://103653773461193"] = {name = "Sunglider", prices = {["default"] = 9.19, ["Fly"] = 51.19, ["Ride"] = 26.23, ["Fly|Ride"] = 84.84, ["Neon"] = 68.25, ["Neon|Fly"] = 120.9, ["Neon|Ride"] = 72.02, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 656.25, ["Mega|Ride"] = 367.99, ["Mega|Fly|Ride"] = 328.17}},
    ["rbxassetid://6498256069"] = {name = "Shark", prices = {["default"] = 26.25, ["Fly"] = 113.49, ["Ride"] = 38.07, ["Fly|Ride"] = 68.55, ["Neon"] = 185.07, ["Neon|Ride"] = 253.31, ["Neon|Fly|Ride"] = 181.1, ["Mega"] = 2100, ["Mega|Ride"] = 1216.89, ["Mega|Fly|Ride"] = 812.67}},
    ["rbxassetid://8663440945"] = {name = "Lunar Gold Tiger", prices = {["default"] = 2.61, ["Fly"] = 19.69, ["Ride"] = 14.44, ["Fly|Ride"] = 41.96, ["Neon"] = 34.18, ["Neon|Ride"] = 31.32, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 248.16, ["Mega|Ride"] = 142.12, ["Mega|Fly|Ride"] = 362.69}},
    ["rbxassetid://94185217299816"] = {name = "Dracula Parrot", prices = {["default"] = 3.92, ["Fly"] = 57.28, ["Ride"] = 25.8, ["Fly|Ride"] = 73.13, ["Neon"] = 19.85, ["Neon|Fly"] = 156.81, ["Neon|Ride"] = 46.61, ["Neon|Fly|Ride"] = 156.96, ["Mega"] = 233, ["Mega|Fly"] = 1131.51, ["Mega|Ride"] = 182.44, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://4621220431"] = {name = "Golden Rat", prices = {["default"] = 19.59, ["Fly"] = 38.06, ["Ride"] = 36.86, ["Fly|Ride"] = 74.46, ["Neon"] = 417.6, ["Neon|Ride"] = 223.27, ["Neon|Fly|Ride"] = 209.98, ["Mega|Fly|Ride"] = 918.74}},
    ["rbxassetid://11506045996"] = {name = "Strawberry Shortcake Bat Dragon", prices = {["default"] = 1509.38, ["Fly"] = 1728.22, ["Ride"] = 1575, ["Fly|Ride"] = 1312.5, ["Neon"] = 6708.85, ["Neon|Fly|Ride"] = 3018.75, ["Mega|Fly|Ride"] = 12468.75}},
    ["rbxassetid://11758583912"] = {name = "Winged Tiger", prices = {["default"] = 418.69, ["Fly"] = 558.02, ["Ride"] = 451.5, ["Fly|Ride"] = 498.75, ["Neon"] = 3120.43, ["Neon|Ride"] = 2404.33, ["Neon|Fly|Ride"] = 1575, ["Mega|Fly|Ride"] = 7218.75}},
    ["rbxassetid://101160794933271"] = {name = "Matcha Cat", prices = {["default"] = 236.24, ["Ride"] = 262.5, ["Fly|Ride"] = 308.44, ["Neon"] = 1356.32, ["Neon|Ride"] = 1378.76, ["Neon|Fly|Ride"] = 1296.75, ["Mega|Fly|Ride"] = 5084.82}},
    ["rbxassetid://13892790514"] = {name = "Urban Egg", prices = {["default"] = 35.44}},
    ["rbxassetid://13104109574"] = {name = "Spinosaurus", prices = {["default"] = 31.16, ["Fly"] = 65.63, ["Ride"] = 41.97, ["Fly|Ride"] = 76.11, ["Neon|Ride"] = 381.82, ["Neon|Fly|Ride"] = 418.98, ["Mega"] = 1233.28, ["Mega|Fly|Ride"] = 941.67}},
    ["rbxassetid://4115248712"] = {name = "Shadow Dragon", prices = {["default"] = 28706.36, ["Fly"] = 20998.69, ["Ride"] = 34781.25, ["Fly|Ride"] = 15740.82, ["Neon|Fly|Ride"] = 36748.69, ["Mega|Fly|Ride"] = 89250}},
    ["rbxassetid://71457697470071"] = {name = "Arctic Dusk Dragon", prices = {["default"] = 195.28, ["Fly"] = 234.07, ["Ride"] = 199.5, ["Fly|Ride"] = 260.6, ["Neon"] = 914.52, ["Neon|Fly"] = 1102.17, ["Neon|Ride"] = 592.56, ["Neon|Fly|Ride"] = 566.36, ["Mega"] = 6362.64, ["Mega|Ride"] = 4100.73, ["Mega|Fly|Ride"] = 2187.52}},
    ["rbxassetid://8566683457"] = {name = "Giant Gold Scarab", prices = {["default"] = 147.44, ["Ride"] = 354.24, ["Neon|Fly|Ride"] = 1716.52}},
    ["rbxassetid://16116063171"] = {name = "Rainbow Dragon", prices = {["default"] = 91.88, ["Fly"] = 424.24, ["Ride"] = 114.35, ["Fly|Ride"] = 142.12, ["Neon"] = 500.78, ["Neon|Ride"] = 416.05, ["Neon|Fly|Ride"] = 358.38, ["Mega"] = 1980.91, ["Mega|Fly|Ride"] = 2104.71}},
    ["rbxassetid://9938967130"] = {name = "Black Chow-Chow", prices = {["default"] = 9.19, ["Fly"] = 28.65, ["Ride"] = 26.17, ["Fly|Ride"] = 105.37, ["Neon"] = 98.69, ["Neon|Ride"] = 126.34, ["Neon|Fly|Ride"] = 184.53, ["Mega"] = 622.13, ["Mega|Fly|Ride"] = 632.63}},
    ["rbxassetid://116467943923352"] = {name = "Haetae", prices = {["default"] = 3937.39, ["Ride"] = 4133.07, ["Fly|Ride"] = 3675, ["Neon|Ride"] = 14141.61, ["Neon|Fly|Ride"] = 13125}},
    ["rbxassetid://6531232495"] = {name = "Peacock", prices = {["default"] = 22.04, ["Fly"] = 43.32, ["Ride"] = 28.44, ["Fly|Ride"] = 50.91, ["Neon|Ride"] = 141.07, ["Neon|Fly|Ride"] = 150.94, ["Mega|Fly|Ride"] = 570.94}},
    ["rbxassetid://12557346746"] = {name = "Naga Dragon", prices = {["default"] = 28.88, ["Fly"] = 35.44, ["Ride"] = 40.31, ["Fly|Ride"] = 77.44, ["Neon|Ride"] = 212.14, ["Neon|Fly|Ride"] = 236.25, ["Mega|Fly|Ride"] = 1680}},
    ["rbxassetid://127697654557674"] = {name = "Candicorn", prices = {["default"] = 492.51, ["Fly"] = 818.03, ["Ride"] = 472.5, ["Fly|Ride"] = 643.13, ["Neon"] = 1500.68, ["Neon|Ride"] = 1501.38, ["Neon|Fly|Ride"] = 1509.38, ["Mega"] = 6362.64, ["Mega|Ride"] = 6361.59, ["Mega|Fly|Ride"] = 3870.57}},
    ["rbxassetid://4281674580"] = {name = "King Bee", prices = {["default"] = 14.44, ["Fly"] = 23.63, ["Ride"] = 22.3, ["Fly|Ride"] = 45.94, ["Neon"] = 84.84, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 105, ["Mega|Fly|Ride"] = 500.81}},
    ["rbxassetid://17822543288"] = {name = "Blue Betta Fish", prices = {["default"] = 7.87, ["Ride"] = 28.65, ["Fly|Ride"] = 50.54, ["Neon"] = 55.01, ["Neon|Ride"] = 111.57, ["Mega"] = 422.06, ["Mega|Fly|Ride"] = 840}},
    ["rbxassetid://102300026415493"] = {name = "Moose Calf", prices = {["default"] = 117.02, ["Ride"] = 122.19, ["Fly|Ride"] = 165.37, ["Neon"] = 1019.82, ["Neon|Ride"] = 524.99, ["Neon|Fly|Ride"] = 630, ["Mega|Fly|Ride"] = 2939.54}},
    ["rbxassetid://78419574214060"] = {name = "Christmas Spirit", prices = {["default"] = 16.75, ["Fly"] = 121.72, ["Ride"] = 45.94, ["Fly|Ride"] = 128.37, ["Neon"] = 59.07, ["Neon|Fly"] = 127.26, ["Neon|Ride"] = 126, ["Neon|Fly|Ride"] = 157.39, ["Mega"] = 223.13, ["Mega|Fly"] = 312.42, ["Mega|Ride"] = 223.13, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://130642623661179"] = {name = "Cryptid", prices = {["default"] = 3658.34, ["Ride"] = 2884.63, ["Fly|Ride"] = 2756.25, ["Neon"] = 12480.51, ["Neon|Ride"] = 5906.25, ["Neon|Fly|Ride"] = 8267.73, ["Mega"] = 63626.32, ["Mega|Fly|Ride"] = 33934.04}},
    ["rbxassetid://101130894252942"] = {name = "Peach Owl", prices = {["default"] = 28.88, ["Fly"] = 210, ["Ride"] = 45.75, ["Fly|Ride"] = 93.34, ["Neon"] = 204.22, ["Neon|Ride"] = 184.55, ["Neon|Fly|Ride"] = 312.44, ["Mega|Fly|Ride"] = 763.53}},
    ["rbxassetid://4440866649"] = {name = "Owl", prices = {["default"] = 7304.07, ["Fly"] = 7875, ["Ride"] = 7423.08, ["Fly|Ride"] = 5643.75, ["Neon|Ride"] = 18223.69, ["Neon|Fly|Ride"] = 15747.38, ["Mega|Fly|Ride"] = 61223.37}},
    ["rbxassetid://6836687169"] = {name = "Golden Griffin", prices = {["default"] = 2.63, ["Fly"] = 16.86, ["Ride"] = 11.9, ["Fly|Ride"] = 27.57, ["Neon"] = 15.65, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 31.06, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 452.84, ["Mega|Ride"] = 198.32, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://76198828333546"] = {name = "Hippogriff", prices = {["default"] = 18.79, ["Fly"] = 33.69, ["Ride"] = 24.22, ["Fly|Ride"] = 42.42, ["Neon"] = 142.12, ["Neon|Fly"] = 418.89, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 262.38, ["Mega|Ride"] = 1335.49, ["Mega|Fly|Ride"] = 927.94}},
    ["rbxassetid://112567270488274"] = {name = "Crystal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://10695038557"] = {name = "Maneki-Neko", prices = {["default"] = 11.48, ["Fly"] = 45.94, ["Ride"] = 27.93, ["Fly|Ride"] = 91.88, ["Neon"] = 108.07, ["Neon|Ride"] = 153.57, ["Neon|Fly|Ride"] = 199.07, ["Mega"] = 707.33, ["Mega|Ride"] = 755.89, ["Mega|Fly|Ride"] = 748.13}},
    ["rbxassetid://16911441596"] = {name = "Royal Capuchin Monkey", prices = {["default"] = 18.36, ["Fly"] = 254.63, ["Ride"] = 25.75, ["Fly|Ride"] = 82.69, ["Neon"] = 105, ["Neon|Ride"] = 142.13, ["Neon|Fly|Ride"] = 184.55, ["Mega"] = 735, ["Mega|Ride"] = 1696.72, ["Mega|Fly|Ride"] = 706.27}},
    ["rbxassetid://6963387165"] = {name = "Cobra", prices = {["default"] = 10.49, ["Fly"] = 21.08, ["Ride"] = 19.44, ["Fly|Ride"] = 32.8, ["Neon"] = 117.02, ["Neon|Ride"] = 97.59, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 2545.07, ["Mega|Fly|Ride"] = 624.83}},
    ["rbxassetid://3409444171"] = {name = "Safari Egg", prices = {["default"] = 8888.24}},
    ["rbxassetid://3743740864"] = {name = "Jungle Egg", prices = {["default"] = 2688.74}},
    ["rbxassetid://10321884333"] = {name = "Japan Egg", prices = {["default"] = 16.94}},
    ["rbxassetid://11109117895"] = {name = "Diamond Amazon", prices = {["default"] = 176.98, ["Fly"] = 339.41, ["Ride"] = 301.88, ["Fly|Ride"] = 309.66, ["Neon|Ride"] = 1769.04, ["Neon|Fly|Ride"] = 990.59}},
    ["rbxassetid://102144672439627"] = {name = "Berry Cool Cube", prices = {["default"] = 23.16, ["Fly"] = 130.28, ["Ride"] = 39.38, ["Fly|Ride"] = 98.44, ["Neon"] = 135.19, ["Neon|Ride"] = 211.07, ["Neon|Fly|Ride"] = 296.65, ["Mega"] = 813.37, ["Mega|Ride"] = 498.75, ["Mega|Fly|Ride"] = 485.63}},
    ["rbxassetid://17183502626"] = {name = "Garden Egg", prices = {["default"] = 11.78}},
    ["rbxassetid://16722909609"] = {name = "Striped Eggy", prices = {["default"] = 7.83, ["Ride"] = 127.28, ["Fly|Ride"] = 71.07, ["Neon"] = 262.5, ["Neon|Ride"] = 249.38, ["Mega"] = 1050, ["Mega|Fly|Ride"] = 848.36}},
    ["rbxassetid://4440866155"] = {name = "Farm Egg", prices = {["default"] = 2336.25}},
    ["rbxassetid://88361277330582"] = {name = "Naughty Mistletroll", prices = {["default"] = 142.13, ["Ride"] = 195.14, ["Fly|Ride"] = 257.25, ["Neon"] = 334.69, ["Neon|Ride"] = 885.94, ["Neon|Fly|Ride"] = 840, ["Mega|Fly|Ride"] = 1619.3}},
    ["rbxassetid://12778919221"] = {name = "Yule Log Dog", prices = {["default"] = 59.07, ["Ride"] = 144.38, ["Fly|Ride"] = 352.08, ["Neon"] = 773.85, ["Neon|Ride"] = 249.73, ["Neon|Fly|Ride"] = 910.93, ["Mega"] = 1404.11, ["Mega|Ride"] = 2120.89, ["Mega|Fly|Ride"] = 1260}},
    ["rbxassetid://13104112588"] = {name = "Owlbear", prices = {["default"] = 170.52, ["Ride"] = 169.32, ["Fly|Ride"] = 196.88, ["Neon"] = 820.32, ["Neon|Ride"] = 1008.45, ["Neon|Fly|Ride"] = 774.38, ["Mega|Ride"] = 4212.28, ["Mega|Fly|Ride"] = 2926.88}},
    ["rbxassetid://11192035130"] = {name = "Undead Jousting Horse", prices = {["default"] = 933.58, ["Fly"] = 2545.37, ["Ride"] = 905.62, ["Fly|Ride"] = 945, ["Neon"] = 5373.26, ["Neon|Fly|Ride"] = 4042.9, ["Mega|Fly|Ride"] = 21208.78}},
    ["rbxassetid://106575933009346"] = {name = "Fairytale Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://96044273915258"] = {name = "Endangered Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://129993159377616"] = {name = "Peahen", prices = {["default"] = 11.82, ["Fly"] = 110.02, ["Ride"] = 31.61, ["Fly|Ride"] = 86.63, ["Neon"] = 39.38, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 210.77, ["Mega"] = 936.08, ["Mega|Fly|Ride"] = 657.49}},
    ["rbxassetid://12732812236"] = {name = "Tio De Nadal", prices = {["default"] = 459.38, ["Fly"] = 2100, ["Ride"] = 459.38, ["Fly|Ride"] = 608.71, ["Neon|Ride"] = 1837.5, ["Neon|Fly|Ride"] = 4056.67, ["Mega|Fly|Ride"] = 9898.16}},
    ["rbxassetid://13936755787"] = {name = "Wrapped Doll", prices = {["default"] = 41.85}},
    ["rbxassetid://136441478335419"] = {name = "Emberlight", prices = {["default"] = 13.11, ["Fly"] = 144.38, ["Ride"] = 27.57, ["Fly|Ride"] = 98.44, ["Neon"] = 40.31, ["Neon|Ride"] = 156.81, ["Neon|Fly|Ride"] = 212.1, ["Mega"] = 393.37, ["Mega|Ride"] = 354.38, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://17120184484"] = {name = "Rosy Maple Moth", prices = {["default"] = 7.87, ["Fly"] = 351.09, ["Ride"] = 25.47, ["Fly|Ride"] = 84.84, ["Neon"] = 36.06, ["Neon|Ride"] = 63, ["Neon|Fly|Ride"] = 204.47, ["Mega"] = 283.16, ["Mega|Ride"] = 381.77, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://15932251755"] = {name = "Royal Desert Egg", prices = {["default"] = 59.07}},
    ["rbxassetid://8143039289"] = {name = "Golden Walrus", prices = {["default"] = 18.38, ["Ride"] = 26.23, ["Fly|Ride"] = 62.36, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 224.67, ["Mega|Ride"] = 1202.56, ["Mega|Fly|Ride"] = 1164.38}},
    ["rbxassetid://12187391973"] = {name = "Firefly", prices = {["default"] = 28.55, ["Fly"] = 21, ["Ride"] = 28.25, ["Fly|Ride"] = 45.94, ["Neon"] = 139.99, ["Neon|Fly"] = 243.38, ["Neon|Ride"] = 169.72, ["Neon|Fly|Ride"] = 274.32, ["Mega"] = 1386.02, ["Mega|Ride"] = 966.07, ["Mega|Fly|Ride"] = 853.13}},
    ["rbxassetid://3743647944"] = {name = "Parrot", prices = {["default"] = 4828.95, ["Fly"] = 11313.07, ["Ride"] = 4725, ["Fly|Ride"] = 4784.07, ["Neon|Fly|Ride"] = 9624.57, ["Mega|Fly|Ride"] = 35437.5}},
    ["rbxassetid://128454622445076"] = {name = "Dimension Drifter", prices = {["default"] = 10.21, ["Fly"] = 31.28, ["Ride"] = 23.18, ["Fly|Ride"] = 105, ["Neon"] = 56.42, ["Neon|Fly"] = 138.08, ["Neon|Ride"] = 78.41, ["Neon|Fly|Ride"] = 155.19, ["Mega"] = 338.62, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 312.42}},
    ["rbxassetid://15931761708"] = {name = "Desert Egg", prices = {["default"] = 24.83}},
    ["rbxassetid://17747001377"] = {name = "Majestic Pony", prices = {["default"] = 71.07, ["Fly"] = 375.45, ["Ride"] = 131.25, ["Fly|Ride"] = 282.1, ["Neon"] = 417.38, ["Neon|Ride"] = 343.79, ["Neon|Fly|Ride"] = 475.13, ["Mega|Fly|Ride"] = 1443.75}},
    ["rbxassetid://94487786469241"] = {name = "Vanilla Penguin", prices = {["default"] = 52.38, ["Fly"] = 183.75, ["Ride"] = 70.81, ["Fly|Ride"] = 156.79, ["Neon"] = 312.41, ["Neon|Fly"] = 312.85, ["Neon|Ride"] = 320.25, ["Neon|Fly|Ride"] = 524.99, ["Mega|Ride"] = 1342.08, ["Mega|Fly|Ride"] = 1173.92}},
    ["rbxassetid://6498256211"] = {name = "Octopus", prices = {["default"] = 19.69, ["Fly"] = 70.45, ["Ride"] = 23.92, ["Fly|Ride"] = 52.5, ["Neon"] = 120.9, ["Neon|Ride"] = 123.93, ["Neon|Fly|Ride"] = 150.94, ["Mega|Ride"] = 481.45, ["Mega|Fly|Ride"] = 484.32}},
    ["rbxassetid://110654583245787"] = {name = "Sea Turtle", prices = {["default"] = 3.87, ["Fly"] = 31.47, ["Ride"] = 20.79, ["Fly|Ride"] = 47.25, ["Neon"] = 21.06, ["Neon|Ride"] = 39.37, ["Neon|Fly|Ride"] = 103.94, ["Mega"] = 124.69, ["Mega|Ride"] = 177.35, ["Mega|Fly|Ride"] = 229.69}},
    ["rbxassetid://8596147681"] = {name = "Squid", prices = {["default"] = 9.18, ["Fly"] = 127.28, ["Ride"] = 27.41, ["Fly|Ride"] = 52.33, ["Neon"] = 67.87, ["Neon|Ride"] = 63, ["Neon|Fly|Ride"] = 136.76, ["Mega|Ride"] = 325.58, ["Mega|Fly|Ride"] = 561.75}},
    ["rbxassetid://9226723356"] = {name = "Winged Horse", prices = {["default"] = 17.07, ["Fly"] = 23.16, ["Ride"] = 21.19, ["Fly|Ride"] = 39.38, ["Neon"] = 208.69, ["Neon|Fly"] = 169.68, ["Neon|Ride"] = 62.6, ["Neon|Fly|Ride"] = 115.48, ["Mega|Fly|Ride"] = 603.75}},
    ["rbxassetid://4733386633"] = {name = "Aussie Egg", prices = {["default"] = 196.88}},
    ["rbxassetid://121951206021245"] = {name = "Kiwi Kiwi", prices = {["default"] = 15.92, ["Ride"] = 54.09, ["Neon"] = 95.38, ["Neon|Ride"] = 396.67, ["Mega"] = 936.08, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 532.37}},
    ["rbxassetid://9602676771"] = {name = "Diamond Albatross", prices = {["default"] = 102.22, ["Ride"] = 177.13, ["Fly|Ride"] = 117.02, ["Neon|Ride"] = 1414.82}},
    ["rbxassetid://79965389436178"] = {name = "Sushi Penguin", prices = {["default"] = 35.7, ["Ride"] = 63.65, ["Fly|Ride"] = 169.4, ["Neon"] = 162.75, ["Neon|Ride"] = 275.77, ["Neon|Fly|Ride"] = 311.95, ["Mega"] = 984.37, ["Mega|Ride"] = 1166.5, ["Mega|Fly|Ride"] = 917.44}},
    ["rbxassetid://126930507653265"] = {name = "Grim Dragon", prices = {["default"] = 620.82, ["Fly"] = 731.07, ["Ride"] = 656.25, ["Fly|Ride"] = 667.41, ["Neon"] = 2014.84, ["Neon|Ride"] = 2100, ["Neon|Fly|Ride"] = 1837.5, ["Mega|Fly|Ride"] = 6300}},
    ["rbxassetid://87328715505907"] = {name = "Silverback Gorilla", prices = {["default"] = 194.25, ["Ride"] = 229.69, ["Fly|Ride"] = 252, ["Neon"] = 994.88, ["Neon|Fly"] = 1388.97, ["Neon|Ride"] = 1059.59, ["Neon|Fly|Ride"] = 953.47, ["Mega"] = 8342.49, ["Mega|Ride"] = 4095.27, ["Mega|Fly|Ride"] = 5906.25}},
    ["rbxassetid://12733311267"] = {name = "Fool Egg", prices = {["default"] = 72.19}},
    ["rbxassetid://139472202653768"] = {name = "Admin Abuse Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://8938702589"] = {name = "Hawk", prices = {["default"] = 9.18, ["Fly"] = 23.41, ["Ride"] = 21.66, ["Fly|Ride"] = 39.51, ["Neon"] = 39.38, ["Neon|Ride"] = 112.54, ["Neon|Fly|Ride"] = 111.25, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 379.32}},
    ["rbxassetid://8938703243"] = {name = "Fallow Deer", prices = {["default"] = 255.94, ["Fly"] = 600.08, ["Ride"] = 301.76, ["Fly|Ride"] = 407.11, ["Neon"] = 1050, ["Neon|Ride"] = 905.63, ["Neon|Fly|Ride"] = 903, ["Mega|Fly|Ride"] = 3675}},
    ["rbxassetid://4822753124"] = {name = "Diamond Egg", prices = {["default"] = 13.11}},
    ["rbxassetid://114823420678686"] = {name = "Dragonfruit Fox", prices = {["default"] = 55.17, ["Fly"] = 178.12, ["Ride"] = 143.75, ["Fly|Ride"] = 183.75, ["Neon"] = 452.82, ["Neon|Fly"] = 1414.65, ["Neon|Ride"] = 486.46, ["Neon|Fly|Ride"] = 519.75, ["Mega"] = 1908.8, ["Mega|Fly|Ride"] = 1770.09}},
    ["rbxassetid://102844319137806"] = {name = "Pineapple Owl", prices = {["default"] = 125.87, ["Ride"] = 126, ["Fly|Ride"] = 216.83, ["Neon|Ride"] = 997.5, ["Neon|Fly|Ride"] = 1129.16}},
    ["rbxassetid://82296650763619"] = {name = "Angus Bull", prices = {["default"] = 4.97, ["Ride"] = 23.63, ["Fly|Ride"] = 70.22, ["Neon"] = 28.44, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 169.72, ["Mega"] = 240.19, ["Mega|Ride"] = 462.95, ["Mega|Fly|Ride"] = 326.82}},
    ["rbxassetid://12917347755"] = {name = "Sunrise Duckling", prices = {["default"] = 14.27, ["Fly"] = 27.57, ["Ride"] = 22.32, ["Fly|Ride"] = 79.55, ["Neon"] = 78.75, ["Neon|Ride"] = 142.13, ["Neon|Fly|Ride"] = 231.3, ["Mega"] = 580.08, ["Mega|Ride"] = 742.32, ["Mega|Fly|Ride"] = 468.05}},
    ["rbxassetid://139217275750567"] = {name = "Winter Buck", prices = {["default"] = 11.81, ["Ride"] = 26.77, ["Fly|Ride"] = 144.38, ["Neon"] = 65.54, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 209.98, ["Mega"] = 328.13, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 479.34}},
    ["rbxassetid://114331718573822"] = {name = "Mochi Meow", prices = {["default"] = 3.94, ["Fly"] = 142.13, ["Ride"] = 45.94, ["Fly|Ride"] = 126.93, ["Neon"] = 19.1, ["Neon|Fly"] = 69.57, ["Neon|Ride"] = 53.84, ["Neon|Fly|Ride"] = 104.99, ["Mega"] = 105, ["Mega|Fly"] = 189, ["Mega|Ride"] = 141.18, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://112560568221286"] = {name = "Strawberry Penguin", prices = {["default"] = 309.65, ["Fly"] = 424.24, ["Ride"] = 313.69, ["Fly|Ride"] = 393.75, ["Neon"] = 1268.3, ["Neon|Ride"] = 1246.88, ["Neon|Fly|Ride"] = 1706.25, ["Mega|Fly|Ride"] = 6362.64}},
    ["rbxassetid://116818749091454"] = {name = "Dango Penguins", prices = {["default"] = 48.81, ["Fly"] = 156.83, ["Ride"] = 117.74, ["Fly|Ride"] = 189.82, ["Neon"] = 328.13, ["Neon|Ride"] = 414.75, ["Neon|Fly|Ride"] = 529.24, ["Mega"] = 2415, ["Mega|Ride"] = 1978.79, ["Mega|Fly|Ride"] = 1582.35}},
    ["rbxassetid://12480100169"] = {name = "Tree Kangaroo", prices = {["default"] = 68.25, ["Ride"] = 61.69, ["Fly|Ride"] = 125.21, ["Neon"] = 549.32, ["Neon|Ride"] = 359.24, ["Neon|Fly|Ride"] = 420, ["Mega"] = 1622.91, ["Mega|Ride"] = 1659, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://75106733244906"] = {name = "Golden Hummingbird", prices = {["default"] = 13.13, ["Fly"] = 52.5, ["Ride"] = 50.59, ["Fly|Ride"] = 113.48, ["Neon"] = 212.1, ["Neon|Ride"] = 594.44, ["Neon|Fly|Ride"] = 494.24, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://76354526914534"] = {name = "Frostclaw", prices = {["default"] = 18.38, ["Ride"] = 36.9, ["Fly|Ride"] = 52.5, ["Neon"] = 92.45, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 115.5, ["Mega"] = 417.38, ["Mega|Fly"] = 525, ["Mega|Ride"] = 242.82, ["Mega|Fly|Ride"] = 504.72}},
    ["rbxassetid://121712578077668"] = {name = "Blue Whale", prices = {["default"] = 3.12, ["Fly"] = 71.07, ["Ride"] = 20.96, ["Fly|Ride"] = 41.91, ["Neon"] = 15.74, ["Neon|Ride"] = 30.43, ["Neon|Fly|Ride"] = 124.69, ["Mega"] = 123.48, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 218.54}},
    ["rbxassetid://76035105070441"] = {name = "Fairy Bat Dragon", prices = {["default"] = 897.72, ["Fly"] = 975.13, ["Ride"] = 850.5, ["Fly|Ride"] = 895.01, ["Neon"] = 2404.03, ["Neon|Ride"] = 2326.88, ["Neon|Fly|Ride"] = 1836.19, ["Mega|Fly|Ride"] = 6562.5}},
    ["rbxassetid://105346917979221"] = {name = "Aurora Fox", prices = {["default"] = 177.19, ["Fly"] = 500.9, ["Ride"] = 175.83, ["Fly|Ride"] = 257.25, ["Neon"] = 813.37, ["Neon|Ride"] = 820.89, ["Neon|Fly|Ride"] = 813.75, ["Mega"] = 10604.4, ["Mega|Ride"] = 5928.78, ["Mega|Fly|Ride"] = 2234.35}},
    ["rbxassetid://120475294381736"] = {name = "Glormy Hound", prices = {["default"] = 72.19, ["Ride"] = 131.53, ["Fly|Ride"] = 155.93, ["Neon"] = 225.75, ["Neon|Ride"] = 318.94, ["Neon|Fly|Ride"] = 459.38, ["Mega"] = 1640.63, ["Mega|Ride"] = 1696.72, ["Mega|Fly|Ride"] = 1716.52}},
    ["rbxassetid://15570696642"] = {name = "Glacier Kitsune", prices = {["default"] = 169.21, ["Fly"] = 227.07, ["Ride"] = 154.88, ["Fly|Ride"] = 204.41, ["Neon"] = 636.27, ["Neon|Ride"] = 643.13, ["Neon|Fly|Ride"] = 610.99, ["Mega"] = 10604.4, ["Mega|Fly|Ride"] = 2544.01}},
    ["rbxassetid://16548792521"] = {name = "Golden Hamster", prices = {["default"] = 20.16, ["Ride"] = 27.57, ["Fly|Ride"] = 65.45, ["Neon"] = 157.49, ["Neon|Ride"] = 135.85, ["Neon|Fly|Ride"] = 134.58, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 780.45}},
    ["rbxassetid://12935498875"] = {name = "Field Mouse", prices = {["default"] = 206.07, ["Ride"] = 317.13, ["Fly|Ride"] = 424.19, ["Neon"] = 1273.1, ["Neon|Fly|Ride"] = 1051.32, ["Mega"] = 5244.75, ["Mega|Fly|Ride"] = 3150}},
    ["rbxassetid://16548793509"] = {name = "Diamond Hamster", prices = {["default"] = 84.96, ["Ride"] = 99.7, ["Fly|Ride"] = 69.83, ["Neon|Ride"] = 468.07, ["Neon|Fly|Ride"] = 576.9, ["Mega|Fly|Ride"] = 1732.5}},
    ["rbxassetid://78823655016197"] = {name = "Jekyll Hydra", prices = {["default"] = 1050, ["Ride"] = 1043.91, ["Fly|Ride"] = 1178.63, ["Neon"] = 3604.44, ["Neon|Ride"] = 3794.1, ["Neon|Fly|Ride"] = 4524.91, ["Mega"] = 50901.06, ["Mega|Fly|Ride"] = 20502.54}},
    ["rbxassetid://96735424372947"] = {name = "Glormy Dolphin", prices = {["default"] = 7.85, ["Fly"] = 26.23, ["Ride"] = 26.43, ["Fly|Ride"] = 93.42, ["Neon"] = 32.8, ["Neon|Fly"] = 132.71, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 141.05, ["Mega|Ride"] = 261.19, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://16898331554"] = {name = "Princess Capuchin Monkey", prices = {["default"] = 36.88, ["Ride"] = 53.72, ["Fly|Ride"] = 283.16, ["Neon"] = 315, ["Neon|Ride"] = 198.07, ["Neon|Fly|Ride"] = 413.44, ["Mega"] = 1025.07, ["Mega|Ride"] = 952.29, ["Mega|Fly|Ride"] = 984.1}},
    ["rbxassetid://4315743450"] = {name = "Queen Bee", prices = {["default"] = 64.79, ["Fly"] = 76.13, ["Ride"] = 57.11, ["Fly|Ride"] = 88.23, ["Neon|Ride"] = 396.67, ["Neon|Fly|Ride"] = 310.56, ["Mega|Fly|Ride"] = 1401.65}},
    ["rbxassetid://5067924789"] = {name = "Monkey King", prices = {["default"] = 1414.82, ["Ride"] = 826.88, ["Fly|Ride"] = 850.5, ["Neon|Fly|Ride"] = 4101.22, ["Mega|Fly|Ride"] = 15750}},
    ["rbxassetid://10284283561"] = {name = "Black-Chested Pheasant", prices = {["default"] = 391.13, ["Ride"] = 449.65, ["Fly|Ride"] = 367.4, ["Neon|Ride"] = 1696.92, ["Neon|Fly|Ride"] = 1260, ["Mega|Fly|Ride"] = 9204.99}},
    ["rbxassetid://15504845135"] = {name = "Candy Hare", prices = {["default"] = 91.74, ["Fly"] = 210.63, ["Ride"] = 99.75, ["Fly|Ride"] = 198.18, ["Neon"] = 262.5, ["Neon|Ride"] = 421.32, ["Neon|Fly|Ride"] = 471.19, ["Mega"] = 2022.78, ["Mega|Ride"] = 4241.76, ["Mega|Fly|Ride"] = 2133.6}},
    ["rbxassetid://11758575657"] = {name = "Lunar Moon Bear", prices = {["default"] = 6.57, ["Fly"] = 39.38, ["Ride"] = 23.94, ["Fly|Ride"] = 45.94, ["Neon"] = 59.17, ["Neon|Ride"] = 92.66, ["Neon|Fly|Ride"] = 151.17, ["Mega"] = 643.56, ["Mega|Ride"] = 508.59, ["Mega|Fly|Ride"] = 805.94}},
    ["rbxassetid://10318105392"] = {name = "Green Butterfly", prices = {["default"] = 39.38, ["Fly"] = 57.11, ["Ride"] = 45.56, ["Fly|Ride"] = 68.25, ["Neon"] = 205.3, ["Neon|Fly"] = 283.16, ["Neon|Ride"] = 185.06, ["Neon|Fly|Ride"] = 254.52, ["Mega"] = 848.36, ["Mega|Ride"] = 1208.91, ["Mega|Fly|Ride"] = 973.49}},
    ["rbxassetid://84813815094145"] = {name = "Mermicorn", prices = {["default"] = 741.57, ["Fly"] = 894.37, ["Ride"] = 743.16, ["Fly|Ride"] = 832.13, ["Neon|Ride"] = 3937.5, ["Neon|Fly|Ride"] = 2672.64, ["Mega|Fly|Ride"] = 11700.74}},
    ["rbxassetid://4507163112"] = {name = "Christmas Egg", prices = {["default"] = 766.5}},
    ["rbxassetid://14689005829"] = {name = "Blazing Lion", prices = {["default"] = 4145.65, ["Ride"] = 3333.75, ["Fly|Ride"] = 3148.69, ["Neon|Ride"] = 30396.92, ["Neon|Fly|Ride"] = 13125, ["Mega|Fly|Ride"] = 90491.48}},
    ["rbxassetid://123647431892215"] = {name = "Hero Gibbon", prices = {["default"] = 142.13, ["Fly"] = 212.14, ["Ride"] = 424.19, ["Fly|Ride"] = 380.63, ["Neon"] = 851.82, ["Neon|Ride"] = 1248.55, ["Neon|Fly|Ride"] = 851.82, ["Mega"] = 5938.47, ["Mega|Fly|Ride"] = 3536.58}},
    ["rbxassetid://106457467498193"] = {name = "Scorching Kaijunior", prices = {["default"] = 63.14, ["Ride"] = 122.07, ["Fly|Ride"] = 336, ["Neon"] = 990.46, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 459.38, ["Mega|Fly|Ride"] = 2838.13}},
    ["rbxassetid://10926054030"] = {name = "Chimera", prices = {["default"] = 11.59, ["Fly"] = 131.25, ["Ride"] = 28.43, ["Fly|Ride"] = 52.5, ["Neon"] = 74.82, ["Neon|Fly"] = 328.13, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 111.57, ["Mega"] = 608.71, ["Mega|Ride"] = 689.3, ["Mega|Fly|Ride"] = 618.09}},
    ["rbxassetid://9490242683"] = {name = "Golden King Penguin", prices = {["default"] = 11.8, ["Fly"] = 32.82, ["Ride"] = 19.69, ["Fly|Ride"] = 45.93, ["Neon|Ride"] = 156.81, ["Neon|Fly|Ride"] = 283.16, ["Mega"] = 1312.5, ["Mega|Fly|Ride"] = 2247.08}},
    ["rbxassetid://17119623510"] = {name = "Mushroom Friend", prices = {["default"] = 18.38, ["Fly"] = 70.9, ["Ride"] = 38.15, ["Fly|Ride"] = 104.9, ["Neon"] = 79.1, ["Neon|Ride"] = 97.13, ["Neon|Fly|Ride"] = 187.69, ["Mega"] = 600.23, ["Mega|Ride"] = 510.57, ["Mega|Fly|Ride"] = 636.27}},
    ["rbxassetid://17174656536"] = {name = "Golden Tortoise Beetle", prices = {["default"] = 3.93, ["Ride"] = 22.32, ["Fly|Ride"] = 136.65, ["Neon"] = 49.51, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 166.69, ["Mega"] = 210, ["Mega|Fly|Ride"] = 357}},
    ["rbxassetid://84310117840681"] = {name = "Super Saru", prices = {["default"] = 15.92, ["Ride"] = 38.03, ["Fly|Ride"] = 123.38, ["Neon"] = 125.99, ["Neon|Ride"] = 296.15, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 656.25, ["Mega|Ride"] = 716.25, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://77177643028234"] = {name = "Phantom Dragon", prices = {["default"] = 210, ["Fly"] = 294, ["Ride"] = 209.98, ["Fly|Ride"] = 229.69, ["Neon"] = 602.44, ["Neon|Ride"] = 681.19, ["Neon|Fly|Ride"] = 765.19, ["Mega"] = 5656.4, ["Mega|Ride"] = 4241.76, ["Mega|Fly|Ride"] = 3372.21}},
    ["rbxassetid://6245080265"] = {name = "Metal Ox", prices = {["default"] = 2.1, ["Fly"] = 14.96, ["Ride"] = 11.59, ["Fly|Ride"] = 39.34, ["Neon"] = 20.86, ["Neon|Fly"] = 84.84, ["Neon|Ride"] = 21.08, ["Neon|Fly|Ride"] = 68.25, ["Mega"] = 199.38, ["Mega|Ride"] = 197.03, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://3181728194"] = {name = "Unicorn", prices = {["default"] = 31.4, ["Fly"] = 61.53, ["Ride"] = 51, ["Fly|Ride"] = 91.74, ["Neon"] = 136.07, ["Neon|Fly"] = 288.75, ["Neon|Ride"] = 144.38, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 569.88, ["Mega|Ride"] = 464.52, ["Mega|Fly|Ride"] = 505.32}},
    ["rbxassetid://4708551322"] = {name = "Turtle", prices = {["default"] = 721.87, ["Ride"] = 708.75, ["Fly|Ride"] = 708.75, ["Neon|Ride"] = 2169.93, ["Neon|Fly|Ride"] = 1470, ["Mega|Fly|Ride"] = 3937.5}},
    ["rbxassetid://5721844281"] = {name = "T-Rex", prices = {["default"] = 27.41, ["Fly"] = 70.01, ["Ride"] = 32.8, ["Fly|Ride"] = 53.45, ["Neon|Fly"] = 468.02, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 210, ["Mega"] = 1575, ["Mega|Fly|Ride"] = 643.11}},
    ["rbxassetid://16127039676"] = {name = "Midnight Dragon", prices = {["default"] = 245.97, ["Fly"] = 275.63, ["Ride"] = 264.95, ["Fly|Ride"] = 276.94, ["Neon"] = 1414.65, ["Neon|Fly|Ride"] = 1048.69, ["Mega|Fly|Ride"] = 4185.57}},
    ["rbxassetid://7734925172"] = {name = "Halloween White Ghost Dragon", prices = {["default"] = 93.61, ["Fly"] = 139.07, ["Ride"] = 78.75, ["Fly|Ride"] = 140.97, ["Neon"] = 634.15, ["Neon|Fly"] = 644.77, ["Neon|Ride"] = 524.99, ["Neon|Fly|Ride"] = 463.74, ["Mega|Fly|Ride"] = 2332.99}},
    ["rbxassetid://18508016126"] = {name = "Bush Elephant", prices = {["default"] = 570.39, ["Ride"] = 590.63, ["Fly|Ride"] = 577.5, ["Neon|Ride"] = 2226.14, ["Neon|Fly|Ride"] = 2331.92, ["Mega|Fly|Ride"] = 9985.42}},
    ["rbxassetid://78218981883168"] = {name = "Coconut Friend", prices = {["default"] = 14.43, ["Ride"] = 42.11, ["Fly|Ride"] = 74.25, ["Neon"] = 57.28, ["Neon|Fly"] = 280.82, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 179.82, ["Mega"] = 393.44, ["Mega|Ride"] = 566.29, ["Mega|Fly|Ride"] = 351.04}},
    ["rbxassetid://4184878050"] = {name = "Evil Unicorn", prices = {["default"] = 3622.5, ["Fly"] = 3971.9, ["Ride"] = 4200, ["Fly|Ride"] = 3140.82, ["Neon"] = 14040.13, ["Neon|Ride"] = 6865.19, ["Neon|Fly|Ride"] = 5250, ["Mega|Fly|Ride"] = 32265.19}},
    ["rbxassetid://103896000727935"] = {name = "Aestus", prices = {["default"] = 62.67, ["Fly"] = 178.5, ["Ride"] = 77.44, ["Fly|Ride"] = 131.25, ["Neon"] = 232.16, ["Neon|Fly"] = 421.22, ["Neon|Ride"] = 333.03, ["Neon|Fly|Ride"] = 393.75, ["Mega|Fly|Ride"] = 1414.65}},
    ["rbxassetid://9922229151"] = {name = "Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 14.44, ["Ride"] = 15.65, ["Fly|Ride"] = 43.61, ["Neon"] = 19.59, ["Neon|Fly"] = 57.28, ["Neon|Ride"] = 28.23, ["Neon|Fly|Ride"] = 80.62, ["Mega"] = 119.21, ["Mega|Fly"] = 452.82, ["Mega|Ride"] = 152.57, ["Mega|Fly|Ride"] = 197.03}},
    ["rbxassetid://82820245821381"] = {name = "Temple Friend", prices = {["default"] = 2.63, ["Ride"] = 18.38, ["Neon"] = 23.14, ["Neon|Ride"] = 62.99, ["Neon|Fly|Ride"] = 294.55, ["Mega"] = 346.5, ["Mega|Ride"] = 142.12, ["Mega|Fly|Ride"] = 335.83}},
    ["rbxassetid://6404812861"] = {name = "Diamond Ladybug", prices = {["default"] = 28.88, ["Fly"] = 54.1, ["Ride"] = 40.05, ["Fly|Ride"] = 56.88, ["Neon|Fly|Ride"] = 210, ["Mega|Fly|Ride"] = 1155}},
    ["rbxassetid://107535752953647"] = {name = "Strawberry Tortle", prices = {["default"] = 580.14, ["Ride"] = 694.31, ["Fly|Ride"] = 892.5, ["Neon"] = 3817.59, ["Neon|Ride"] = 4949.68, ["Neon|Fly|Ride"] = 4856.25, ["Mega"] = 12160.07, ["Mega|Fly|Ride"] = 26865.17}},
    ["rbxassetid://95844539868957"] = {name = "Amethyst Penguin", prices = {["default"] = 4681.36, ["Ride"] = 5005.89, ["Fly|Ride"] = 4911.97}},
    ["rbxassetid://6240249282"] = {name = "Guardian Lion", prices = {["default"] = 19.69, ["Fly"] = 24.54, ["Ride"] = 23.23, ["Fly|Ride"] = 41.34, ["Neon"] = 452.12, ["Neon|Ride"] = 138.9, ["Neon|Fly|Ride"] = 149.26, ["Mega"] = 2545.07, ["Mega|Fly|Ride"] = 458.12}},
    ["rbxassetid://11496077150"] = {name = "Ice Moth Dragon", prices = {["default"] = 14.36, ["Fly"] = 31.49, ["Ride"] = 27.44, ["Fly|Ride"] = 59.05, ["Neon"] = 49.66, ["Neon|Fly"] = 212.1, ["Neon|Ride"] = 70.53, ["Neon|Fly|Ride"] = 128.63, ["Mega"] = 420.76, ["Mega|Ride"] = 424.19, ["Mega|Fly|Ride"] = 523.21}},
    ["rbxassetid://5862774166"] = {name = "Skele-Rex", prices = {["default"] = 28.62, ["Fly"] = 99.71, ["Ride"] = 39.29, ["Fly|Ride"] = 52.5, ["Neon"] = 424.68, ["Neon|Ride"] = 212.14, ["Neon|Fly|Ride"] = 196.77, ["Mega|Fly|Ride"] = 868.02}},
    ["rbxassetid://11773429123"] = {name = "Nessie", prices = {["default"] = 195.57, ["Ride"] = 236.25, ["Fly|Ride"] = 295.32, ["Neon|Ride"] = 1048.69, ["Neon|Fly|Ride"] = 916.13, ["Mega"] = 10604.4, ["Mega|Fly|Ride"] = 3717.92}},
    ["rbxassetid://121782270350526"] = {name = "Dark Choccybunny", prices = {["default"] = 3.93, ["Ride"] = 42.42, ["Fly|Ride"] = 65.63, ["Neon"] = 19.42, ["Neon|Fly"] = 70.95, ["Neon|Ride"] = 104.24, ["Neon|Fly|Ride"] = 156.81, ["Mega"] = 119.51, ["Mega|Ride"] = 132.56, ["Mega|Fly|Ride"] = 309.1}},
    ["rbxassetid://129591977577854"] = {name = "Ballet Swan", prices = {["default"] = 139.13, ["Fly"] = 234.07, ["Ride"] = 170.63, ["Fly|Ride"] = 246.04, ["Neon"] = 624.81, ["Neon|Ride"] = 693.62, ["Neon|Fly|Ride"] = 644.59, ["Mega"] = 3506.89, ["Mega|Fly|Ride"] = 2624.99}},
    ["rbxassetid://9669227320"] = {name = "Zodiac Minion Chick", prices = {["default"] = 2.1, ["Fly"] = 27.44, ["Ride"] = 13.12, ["Fly|Ride"] = 32.82, ["Neon"] = 17.07, ["Neon|Ride"] = 40.62, ["Neon|Fly|Ride"] = 48.64, ["Mega"] = 308.6, ["Mega|Ride"] = 360.56, ["Mega|Fly|Ride"] = 301.88}},
    ["rbxassetid://13462536955"] = {name = "Caelum Cervi", prices = {["default"] = 178.43, ["Fly"] = 273.65, ["Ride"] = 170.63, ["Fly|Ride"] = 220.5, ["Neon"] = 1560.81, ["Neon|Fly|Ride"] = 845.25, ["Mega"] = 10604.4, ["Mega|Fly|Ride"] = 3604.44}},
    ["rbxassetid://10137833794"] = {name = "Green-Chested Pheasant", prices = {["default"] = 11.65, ["Fly"] = 423.94, ["Ride"] = 24.4, ["Fly|Ride"] = 85.32, ["Neon"] = 125.14, ["Neon|Fly"] = 297.2, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 396.62, ["Mega|Ride"] = 593.85, ["Mega|Fly|Ride"] = 486.73}},
    ["rbxassetid://16994954002"] = {name = "Brachiosaurus", prices = {["default"] = 3.41, ["Ride"] = 28.5, ["Fly|Ride"] = 52.5, ["Neon"] = 8.44, ["Neon|Fly"] = 170.63, ["Neon|Ride"] = 19.85, ["Neon|Fly|Ride"] = 92.66, ["Mega"] = 89.25, ["Mega|Fly"] = 424.19, ["Mega|Ride"] = 94.39, ["Mega|Fly|Ride"] = 351.02}},
    ["rbxassetid://121938982134212"] = {name = "Gecko Ducky", prices = {["default"] = 2.1, ["Ride"] = 42.42, ["Neon"] = 2.3, ["Mega"] = 18.5, ["Mega|Fly|Ride"] = 139.99}},
    ["rbxassetid://17649624018"] = {name = "Kid Goat", prices = {["default"] = 2.1, ["Ride"] = 31.17, ["Fly|Ride"] = 141.23, ["Neon"] = 6.54, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 78.41, ["Mega|Fly"] = 156010.6, ["Mega|Ride"] = 110.25, ["Mega|Fly|Ride"] = 198.12}},
    ["rbxassetid://4440867127"] = {name = "Chicken", prices = {["default"] = 52.45, ["Fly"] = 98.44, ["Ride"] = 85.32, ["Fly|Ride"] = 184.69, ["Neon"] = 229.69, ["Neon|Ride"] = 317.28, ["Neon|Fly|Ride"] = 354.03, ["Mega|Ride"] = 1311.19, ["Mega|Fly|Ride"] = 1135.32}},
    ["rbxassetid://5721844165"] = {name = "Tasmanian Tiger", prices = {["default"] = 2.1, ["Fly"] = 45.82, ["Ride"] = 18.38, ["Fly|Ride"] = 29.01, ["Neon"] = 6.57, ["Neon|Ride"] = 40.46, ["Neon|Fly|Ride"] = 127.28, ["Mega"] = 37.13, ["Mega|Ride"] = 126.25, ["Mega|Fly|Ride"] = 257.25}},
    ["rbxassetid://14146063876"] = {name = "Cockroach", prices = {["default"] = 6.57, ["Ride"] = 53.73, ["Neon"] = 30.19, ["Neon|Ride"] = 111.57, ["Mega"] = 413.59, ["Mega|Ride"] = 533.88, ["Mega|Fly|Ride"] = 704.16}},
    ["rbxassetid://135555287601448"] = {name = "Rubber Ducky", prices = {["default"] = 2.1, ["Ride"] = 28.65, ["Neon"] = 2.63, ["Neon|Ride"] = 95.66, ["Neon|Fly|Ride"] = 240.74, ["Mega"] = 14.34, ["Mega|Ride"] = 49.81, ["Mega|Fly|Ride"] = 142.12}},
    ["rbxassetid://9664487060"] = {name = "Ant", prices = {["default"] = 2.1, ["Fly"] = 15.7, ["Ride"] = 21.17, ["Fly|Ride"] = 36.06, ["Neon"] = 2.1, ["Neon|Fly"] = 20.88, ["Neon|Ride"] = 11.95, ["Neon|Fly|Ride"] = 52.47, ["Mega"] = 15.39, ["Mega|Fly"] = 41.37, ["Mega|Ride"] = 15.49, ["Mega|Fly|Ride"] = 66.83}},
    ["rbxassetid://3293758505"] = {name = "Otter", prices = {["default"] = 2.1, ["Ride"] = 12.52, ["Fly|Ride"] = 27.34, ["Neon"] = 2.1, ["Neon|Fly"] = 9.19, ["Neon|Ride"] = 11.61, ["Neon|Fly|Ride"] = 41.62, ["Mega|Ride"] = 51.17, ["Mega|Fly|Ride"] = 52.11}},
    ["rbxassetid://79698905581979"] = {name = "Ms. Muffet", prices = {["default"] = 2, ["Neon"] = 2.1, ["Neon|Ride"] = 33.95, ["Mega"] = 13.55, ["Mega|Fly"] = 99.7, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 218.82}},
    ["rbxassetid://13620861015"] = {name = "Flying Fish", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 18.38, ["Fly|Ride"] = 107.63, ["Neon"] = 4.7, ["Neon|Ride"] = 48.56, ["Neon|Fly|Ride"] = 73.43, ["Mega"] = 39.29, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 60.78, ["Mega|Fly|Ride"] = 118.13}},
    ["rbxassetid://100439668574210"] = {name = "Jiggly Jerboa", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 19.67, ["Neon|Fly|Ride"] = 140.63, ["Mega"] = 13.01, ["Mega|Ride"] = 86.62}},
    ["rbxassetid://14815828879"] = {name = "Ghost", prices = {["default"] = 2.1, ["Fly"] = 20.9, ["Ride"] = 19.58, ["Fly|Ride"] = 48.49, ["Neon"] = 5.91, ["Neon|Fly"] = 21, ["Neon|Ride"] = 20.89, ["Neon|Fly|Ride"] = 66.75, ["Mega"] = 49.46, ["Mega|Fly"] = 119.53, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 94.23}},
    ["rbxassetid://140565380261180"] = {name = "Galapagos Sea Lion", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 16.25, ["Neon|Fly|Ride"] = 41.53, ["Mega"] = 14.85, ["Mega|Ride"] = 38.21, ["Mega|Fly|Ride"] = 84}},
    ["rbxassetid://14146188240"] = {name = "Bluebottle Fly", prices = {["default"] = 2.45, ["Fly|Ride"] = 282.1, ["Mega"] = 140.44, ["Mega|Fly|Ride"] = 198.32}},
    ["rbxassetid://15930540035"] = {name = "Sandfish", prices = {["default"] = 2.5, ["Ride"] = 56.43, ["Neon"] = 18.38}},
    ["rbxassetid://74774507671765"] = {name = "Island Tarsier", prices = {["default"] = 2.1, ["Ride"] = 17.05, ["Neon"] = 3.04, ["Neon|Ride"] = 34.37, ["Mega"] = 19.59, ["Mega|Ride"] = 156.8, ["Mega|Fly|Ride"] = 104.3}},
    ["rbxassetid://9678196095"] = {name = "Mouse", prices = {["default"] = 2, ["Fly"] = 19.67, ["Ride"] = 11.6, ["Fly|Ride"] = 24.4, ["Neon"] = 2.1, ["Neon|Fly"] = 33.5, ["Neon|Ride"] = 13.05, ["Neon|Fly|Ride"] = 31.81, ["Mega"] = 14.44, ["Mega|Fly"] = 17.35, ["Mega|Ride"] = 22.95, ["Mega|Fly|Ride"] = 62.13}},
    ["rbxassetid://100695038890951"] = {name = "Basic Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13104111122"] = {name = "Piranha", prices = {["default"] = 4.11, ["Fly"] = 72.19, ["Ride"] = 218.19, ["Neon"] = 19.69, ["Mega"] = 253.46, ["Mega|Fly"] = 283.16, ["Mega|Ride"] = 351.04}},
    ["rbxassetid://110856597065248"] = {name = "Bakeneko", prices = {["default"] = 2.1, ["Ride"] = 23.35, ["Fly|Ride"] = 39.38, ["Neon"] = 3.4, ["Neon|Ride"] = 21.06, ["Mega"] = 20.9, ["Mega|Ride"] = 41.89, ["Mega|Fly|Ride"] = 82.69}},
    ["rbxassetid://128979941112615"] = {name = "Dirty Ducky", prices = {["default"] = 2.1, ["Ride"] = 70.88, ["Neon"] = 8.91, ["Neon|Fly|Ride"] = 142.12, ["Mega"] = 68.25, ["Mega|Ride"] = 233.63, ["Mega|Fly|Ride"] = 283.16}},
    ["rbxassetid://12479656052"] = {name = "Maleo Bird", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 32.69, ["Fly|Ride"] = 193.02, ["Neon"] = 8.81, ["Neon|Fly"] = 92.45, ["Neon|Ride"] = 42.45, ["Neon|Fly|Ride"] = 273.65, ["Mega"] = 53.04, ["Mega|Fly|Ride"] = 280.26}},
    ["rbxassetid://3200646599"] = {name = "Cat", prices = {["default"] = 2, ["Fly"] = 12.38, ["Ride"] = 9.78, ["Fly|Ride"] = 21, ["Neon"] = 2.1, ["Neon|Fly"] = 11.1, ["Neon|Ride"] = 11.68, ["Neon|Fly|Ride"] = 32.82, ["Mega"] = 13.12, ["Mega|Fly"] = 21, ["Mega|Ride"] = 22.95, ["Mega|Fly|Ride"] = 45.42}},
    ["rbxassetid://12479810452"] = {name = "Bali Starling", prices = {["default"] = 2.1, ["Fly"] = 26.17, ["Ride"] = 27.57, ["Fly|Ride"] = 40.69, ["Neon"] = 15.67, ["Neon|Ride"] = 106.03, ["Neon|Fly|Ride"] = 63.65, ["Mega"] = 128.63, ["Mega|Ride"] = 164.07, ["Mega|Fly|Ride"] = 201.23}},
    ["rbxassetid://9982819219"] = {name = "Dugong", prices = {["default"] = 3.93, ["Fly"] = 48.81, ["Neon"] = 26.82, ["Neon|Ride"] = 89.88, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 259.83, ["Mega|Fly"] = 317.08, ["Mega|Ride"] = 410.03, ["Mega|Fly|Ride"] = 524.35}},
    ["rbxassetid://3181727229"] = {name = "Buffalo", prices = {["default"] = 2, ["Fly"] = 11.8, ["Ride"] = 12.42, ["Neon"] = 2.63, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 13.54, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 15.65, ["Mega|Fly"] = 129.94, ["Mega|Ride"] = 28.77, ["Mega|Fly|Ride"] = 116.82}},
    ["rbxassetid://99694153348188"] = {name = "Urchin", prices = {["default"] = 2.6, ["Ride"] = 15.74, ["Neon"] = 7.88, ["Neon|Fly"] = 78.49, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 105, ["Mega"] = 45.94, ["Mega|Fly"] = 71.07, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 312.42}},
    ["rbxassetid://84089584046947"] = {name = "Blue Butterfly", prices = {["default"] = 2, ["Ride"] = 28.88, ["Fly|Ride"] = 131.25, ["Neon"] = 3.94, ["Neon|Fly"] = 156.96, ["Neon|Ride"] = 283.19, ["Neon|Fly|Ride"] = 312.1, ["Mega"] = 28.87, ["Mega|Ride"] = 142.12, ["Mega|Fly|Ride"] = 162.75}},
    ["rbxassetid://124485808787576"] = {name = "Tegu", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 31.18, ["Fly|Ride"] = 42.42, ["Neon"] = 2.1, ["Neon|Fly"] = 40.69, ["Neon|Ride"] = 31.91, ["Neon|Fly|Ride"] = 48.48, ["Mega"] = 12.26, ["Mega|Ride"] = 49.75, ["Mega|Fly|Ride"] = 232.24}},
    ["rbxassetid://8938703774"] = {name = "Bullfrog", prices = {["default"] = 2.1, ["Ride"] = 15.74, ["Fly|Ride"] = 77.44, ["Neon"] = 7.88, ["Neon|Fly"] = 42.42, ["Neon|Ride"] = 35.49, ["Neon|Fly|Ride"] = 110.32, ["Mega"] = 90.57, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 500.81}},
    ["rbxassetid://102746202827395"] = {name = "Hopbop", prices = {["default"] = 2.1, ["Neon"] = 7.74, ["Mega"] = 65.01, ["Mega|Ride"] = 96.79, ["Mega|Fly|Ride"] = 182.41}},
    ["rbxassetid://6498255997"] = {name = "Stingray", prices = {["default"] = 2.1, ["Fly"] = 28.43, ["Ride"] = 14.05, ["Fly|Ride"] = 32.82, ["Neon"] = 5.71, ["Neon|Fly"] = 71.07, ["Neon|Ride"] = 13.13, ["Neon|Fly|Ride"] = 42.45, ["Mega"] = 27.71, ["Mega|Ride"] = 111.56, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://13104106555"] = {name = "Mosquito", prices = {["default"] = 2.61, ["Ride"] = 97.02, ["Neon"] = 62.53, ["Mega"] = 296.63, ["Mega|Fly|Ride"] = 1166.5}},
    ["rbxassetid://5721843483"] = {name = "Ground Sloth", prices = {["default"] = 2.1, ["Fly"] = 15.92, ["Ride"] = 14.32, ["Fly|Ride"] = 56.44, ["Neon"] = 6.27, ["Neon|Fly"] = 82.73, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 141.02, ["Mega"] = 150.22, ["Mega|Ride"] = 155.14, ["Mega|Fly|Ride"] = 339.35}},
    ["rbxassetid://4506925908"] = {name = "Robin", prices = {["default"] = 3.93, ["Fly"] = 28.65, ["Ride"] = 19.69, ["Fly|Ride"] = 48.43, ["Neon"] = 7.87, ["Neon|Fly"] = 56.16, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 126.31, ["Mega"] = 120.31, ["Mega|Ride"] = 91.85, ["Mega|Fly|Ride"] = 195.55}},
    ["rbxassetid://10382786163"] = {name = "Sado Mole", prices = {["default"] = 2.1, ["Fly"] = 79.47, ["Neon"] = 41.19, ["Neon|Fly"] = 184.53}},
    ["rbxassetid://14471275373"] = {name = "Ash Zebra", prices = {["default"] = 12.39, ["Neon"] = 126.37, ["Neon|Ride"] = 142.13, ["Mega|Ride"] = 495.24, ["Mega|Fly|Ride"] = 530.23}},
    ["rbxassetid://15923574361"] = {name = "Armadillo", prices = {["default"] = 2.1, ["Fly"] = 32.82, ["Ride"] = 262.5, ["Fly|Ride"] = 65.63, ["Neon"] = 26.17, ["Mega"] = 311.62, ["Mega|Ride"] = 424.19}},
    ["rbxassetid://15921927876"] = {name = "Coyote", prices = {["default"] = 3.94, ["Ride"] = 43.32, ["Fly|Ride"] = 111.57, ["Neon"] = 79.06, ["Neon|Ride"] = 156.81, ["Mega"] = 280.88, ["Mega|Ride"] = 236.25, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://74353184935672"] = {name = "Sheepdog Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Neon|Ride"] = 34.38, ["Mega"] = 12.48, ["Mega|Fly"] = 142.12, ["Mega|Fly|Ride"] = 728.44}},
    ["rbxassetid://4748889845"] = {name = "Easter 2020 Egg", prices = {["default"] = 55.12}},
    ["rbxassetid://4752655872"] = {name = "Chick", prices = {["default"] = 5.55, ["Fly"] = 15.18, ["Ride"] = 14.44, ["Fly|Ride"] = 49.87, ["Neon"] = 35.83, ["Neon|Fly"] = 223.13, ["Neon|Ride"] = 26.17, ["Neon|Fly|Ride"] = 52.41, ["Mega|Ride"] = 249.21, ["Mega|Fly|Ride"] = 269.37}},
    ["rbxassetid://17174085645"] = {name = "Garden Snake", prices = {["default"] = 2, ["Fly"] = 19.1, ["Ride"] = 12.71, ["Fly|Ride"] = 32.82, ["Neon"] = 2.61, ["Neon|Ride"] = 39.37, ["Neon|Fly|Ride"] = 63.65, ["Mega"] = 21.95, ["Mega|Ride"] = 68.25, ["Mega|Fly|Ride"] = 149.63}},
    ["rbxassetid://17661844380"] = {name = "Show Pony", prices = {["default"] = 2.1, ["Ride"] = 45.94, ["Fly|Ride"] = 32.82, ["Neon"] = 6.3, ["Neon|Ride"] = 26.25, ["Mega"] = 31.18, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 112.54}},
    ["rbxassetid://8077196440"] = {name = "Walrus", prices = {["default"] = 2.1, ["Fly"] = 45.94, ["Ride"] = 17.36, ["Neon"] = 5.8, ["Neon|Ride"] = 31.28, ["Neon|Fly|Ride"] = 70.01, ["Mega"] = 140.99, ["Mega|Ride"] = 198.32, ["Mega|Fly|Ride"] = 303.43}},
    ["rbxassetid://13104118499"] = {name = "Liger", prices = {["default"] = 2.63, ["Ride"] = 20.26, ["Fly|Ride"] = 39.38, ["Neon"] = 36.79, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 115.5, ["Mega"] = 280.88, ["Mega|Fly|Ride"] = 283.16}},
    ["rbxassetid://120937667166493"] = {name = "Aye Aye", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Neon|Ride"] = 35.44, ["Mega"] = 13.13, ["Mega|Fly"] = 118.13, ["Mega|Ride"] = 36.75, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://3199974297"] = {name = "Cracked Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15348350458"] = {name = "Beluga Whale", prices = {["default"] = 2.1, ["Ride"] = 18.98, ["Fly|Ride"] = 37.13, ["Neon"] = 6.23, ["Neon|Fly"] = 29.29, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 66.05, ["Mega"] = 35.35, ["Mega|Fly"] = 84.84, ["Mega|Ride"] = 51.18, ["Mega|Fly|Ride"] = 89.25}},
    ["rbxassetid://7126719464"] = {name = "Wolpertinger", prices = {["default"] = 2.1, ["Fly"] = 15.92, ["Ride"] = 16.96, ["Fly|Ride"] = 59.99, ["Neon"] = 3.29, ["Neon|Fly"] = 71.07, ["Neon|Ride"] = 23.26, ["Neon|Fly|Ride"] = 72.19, ["Mega"] = 39.38, ["Mega|Ride"] = 63.65, ["Mega|Fly|Ride"] = 133.44}},
    ["rbxassetid://125112456358906"] = {name = "Frankenfeline", prices = {["default"] = 2, ["Fly"] = 95.46, ["Ride"] = 283.16, ["Neon"] = 2.1, ["Neon|Ride"] = 15.74, ["Neon|Fly|Ride"] = 50.93, ["Mega"] = 14.34, ["Mega|Fly"] = 63.65, ["Mega|Ride"] = 41.91, ["Mega|Fly|Ride"] = 111.57}},
    ["rbxassetid://80556114592490"] = {name = "Japanese Snow Fairy", prices = {["default"] = 2.1, ["Neon"] = 3.71, ["Neon|Ride"] = 26.17, ["Neon|Fly|Ride"] = 121.96, ["Mega"] = 20.9, ["Mega|Fly"] = 105, ["Mega|Ride"] = 61.85, ["Mega|Fly|Ride"] = 164.46}},
    ["rbxassetid://124671555129102"] = {name = "Ratatoskr", prices = {["default"] = 2.1, ["Fly"] = 53.63, ["Ride"] = 15.73, ["Fly|Ride"] = 67.1, ["Neon"] = 2.63, ["Neon|Fly"] = 45.93, ["Neon|Ride"] = 17.37, ["Neon|Fly|Ride"] = 51.1, ["Mega"] = 16.94, ["Mega|Ride"] = 35.44, ["Mega|Fly|Ride"] = 86.52}},
    ["rbxassetid://116184296449988"] = {name = "Pinkypillar", prices = {["default"] = 2, ["Fly"] = 39.38, ["Neon"] = 2.63, ["Neon|Ride"] = 70.88, ["Mega"] = 16.62, ["Mega|Ride"] = 205.33}},
    ["rbxassetid://74353532164157"] = {name = "Red Panda Ducky", prices = {["default"] = 2.1, ["Neon"] = 3.92, ["Neon|Fly"] = 63.65, ["Neon|Ride"] = 78.41, ["Neon|Fly|Ride"] = 420, ["Mega"] = 16.96, ["Mega|Ride"] = 262.5}},
    ["rbxassetid://4708551264"] = {name = "Bandicoot", prices = {["default"] = 2.1, ["Fly"] = 26.55, ["Ride"] = 13.81, ["Fly|Ride"] = 105, ["Neon"] = 3.94, ["Neon|Fly"] = 71.91, ["Neon|Ride"] = 19.1, ["Neon|Fly|Ride"] = 74.73, ["Mega"] = 39, ["Mega|Ride"] = 32.26, ["Mega|Fly|Ride"] = 65.56}},
    ["rbxassetid://12480314681"] = {name = "Malaysian Tapir", prices = {["default"] = 10.5, ["Ride"] = 59.07, ["Neon"] = 95.34, ["Mega"] = 415.42, ["Mega|Ride"] = 475.79, ["Mega|Fly|Ride"] = 636.27}},
    ["rbxassetid://17482380743"] = {name = "Classic Teapot", prices = {["default"] = 2.1, ["Ride"] = 31.71, ["Fly|Ride"] = 170.63, ["Neon"] = 94.5, ["Neon|Ride"] = 142.13, ["Mega"] = 424.19, ["Mega|Ride"] = 343.23, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://14146142724"] = {name = "Mongoose", prices = {["default"] = 3.4, ["Ride"] = 40.06, ["Fly|Ride"] = 408.22, ["Neon"] = 11.82, ["Neon|Ride"] = 84, ["Mega"] = 225.49, ["Mega|Fly|Ride"] = 444.96}},
    ["rbxassetid://3181727351"] = {name = "Dog", prices = {["default"] = 2, ["Fly"] = 7.87, ["Ride"] = 10.49, ["Fly|Ride"] = 23.6, ["Neon"] = 2.1, ["Neon|Fly"] = 9.19, ["Neon|Ride"] = 10.95, ["Neon|Fly|Ride"] = 28.09, ["Mega"] = 18.17, ["Mega|Fly"] = 24.94, ["Mega|Ride"] = 17.75, ["Mega|Fly|Ride"] = 52.38}},
    ["rbxassetid://14267322852"] = {name = "Angelfish", prices = {["default"] = 2.1, ["Fly"] = 36.08, ["Ride"] = 55.13, ["Neon"] = 6.46, ["Neon|Fly"] = 142.12, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 68.25, ["Mega|Ride"] = 91.88}},
    ["rbxassetid://110130591707207"] = {name = "California Condor", prices = {["default"] = 2.1, ["Fly"] = 23.35, ["Ride"] = 31.5, ["Neon"] = 2.1, ["Neon|Fly"] = 21.23, ["Neon|Ride"] = 28.65, ["Neon|Fly|Ride"] = 79.04, ["Mega"] = 13, ["Mega|Ride"] = 35.44, ["Mega|Fly|Ride"] = 207.62}},
    ["rbxassetid://123567499475377"] = {name = "Forest Sprite", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Fly"] = 60.9, ["Mega"] = 14.32, ["Mega|Ride"] = 76.37, ["Mega|Fly|Ride"] = 211.04}},
    ["rbxassetid://8663441035"] = {name = "Lunar White Tiger", prices = {["default"] = 2.1, ["Fly"] = 78.75, ["Ride"] = 14.44, ["Fly|Ride"] = 42, ["Neon"] = 10.62, ["Neon|Fly"] = 77.62, ["Neon|Ride"] = 21.93, ["Neon|Fly|Ride"] = 77.57, ["Mega"] = 116.6, ["Mega|Ride"] = 63.65, ["Mega|Fly|Ride"] = 191.45}},
    ["rbxassetid://16000498338"] = {name = "Groundhog", prices = {["default"] = 175.88, ["Ride"] = 231, ["Fly|Ride"] = 278.91, ["Neon"] = 1014.42, ["Neon|Ride"] = 1050, ["Neon|Fly|Ride"] = 840, ["Mega"] = 8483.52, ["Mega|Fly|Ride"] = 3465}},
    ["rbxassetid://73268582142443"] = {name = "Kelp Raider", prices = {["default"] = 2.1, ["Neon"] = 12.75, ["Neon|Ride"] = 69.93, ["Mega"] = 71.07, ["Mega|Ride"] = 127.26, ["Mega|Fly|Ride"] = 406.77}},
    ["rbxassetid://16369178617"] = {name = "Ornate Horned Frog", prices = {["default"] = 4.17, ["Fly"] = 103.68, ["Ride"] = 24.1, ["Fly|Ride"] = 140.2, ["Neon"] = 56.94, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 523.68, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 1060.45}},
    ["rbxassetid://6245080170"] = {name = "Lunar Ox", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 12.74, ["Fly|Ride"] = 59.76, ["Neon"] = 5.72, ["Neon|Fly"] = 36.38, ["Neon|Ride"] = 38.07, ["Neon|Fly|Ride"] = 32.82, ["Mega"] = 34.01, ["Mega|Ride"] = 51.19, ["Mega|Fly|Ride"] = 134.57}},
    ["rbxassetid://92652981666929"] = {name = "Starmite", prices = {["default"] = 2.1, ["Ride"] = 23.42, ["Fly|Ride"] = 123.03, ["Neon"] = 6.12, ["Neon|Fly"] = 42.42, ["Neon|Ride"] = 103.63, ["Mega"] = 90.97, ["Mega|Ride"] = 137.87}},
    ["rbxassetid://9482496753"] = {name = "King Penguin", prices = {["default"] = 2.1, ["Fly"] = 31.84, ["Ride"] = 14.44, ["Fly|Ride"] = 26.25, ["Neon"] = 28.55, ["Neon|Ride"] = 39.26, ["Neon|Fly|Ride"] = 54.09, ["Mega"] = 160.13, ["Mega|Ride"] = 278.51, ["Mega|Fly|Ride"] = 312.85}},
    ["rbxassetid://10489161125"] = {name = "Tanuki", prices = {["default"] = 6.57, ["Ride"] = 28.75, ["Fly|Ride"] = 246.75, ["Neon"] = 83.08, ["Neon|Ride"] = 48.57, ["Neon|Fly|Ride"] = 629.98, ["Mega"] = 272.99, ["Mega|Ride"] = 283.16, ["Mega|Fly|Ride"] = 504.67}},
    ["rbxassetid://7126720060"] = {name = "Wyvern", prices = {["default"] = 2.1, ["Fly"] = 17.04, ["Ride"] = 12.6, ["Fly|Ride"] = 35.43, ["Neon"] = 17.72, ["Neon|Fly"] = 63.15, ["Neon|Ride"] = 27.28, ["Neon|Fly|Ride"] = 64.31, ["Mega"] = 223.13, ["Mega|Fly"] = 384.57, ["Mega|Ride"] = 398.66, ["Mega|Fly|Ride"] = 256.6}},
    ["rbxassetid://4506925800"] = {name = "Swan", prices = {["default"] = 65.58, ["Fly"] = 115.5, ["Ride"] = 70.53, ["Fly|Ride"] = 141.23, ["Neon"] = 393.65, ["Neon|Fly"] = 394.42, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 311.4, ["Mega|Ride"] = 1555.68, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://13621428133"] = {name = "Tortuga de la Isla", prices = {["default"] = 183.75, ["Fly"] = 248.07, ["Ride"] = 220.5, ["Fly|Ride"] = 262.5, ["Neon|Ride"] = 2651.42, ["Neon|Fly|Ride"] = 801.14, ["Mega"] = 10604.4, ["Mega|Fly|Ride"] = 3029.25}},
    ["rbxassetid://6684832189"] = {name = "Lamb", prices = {["default"] = 41.91, ["Fly"] = 91.87, ["Ride"] = 65.24, ["Fly|Ride"] = 65.58, ["Neon"] = 288.75, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 309.75, ["Mega|Fly|Ride"] = 1194.08}},
    ["rbxassetid://122365328950491"] = {name = "Blossom Snake", prices = {["default"] = 2.1, ["Ride"] = 77.87, ["Neon"] = 18.1, ["Neon|Ride"] = 57.16, ["Neon|Fly|Ride"] = 152.92, ["Mega"] = 244.98, ["Mega|Ride"] = 225.67, ["Mega|Fly|Ride"] = 312.42}},
    ["rbxassetid://14360919997"] = {name = "Toasty Red Panda", prices = {["default"] = 9.18, ["Ride"] = 27.53, ["Fly|Ride"] = 43.31, ["Neon"] = 69.57, ["Neon|Ride"] = 82.15, ["Neon|Fly|Ride"] = 276.17, ["Mega"] = 396.62, ["Mega|Ride"] = 318.15, ["Mega|Fly|Ride"] = 387.09}},
    ["rbxassetid://3181727278"] = {name = "Rabbit", prices = {["default"] = 2.1, ["Fly"] = 31.5, ["Ride"] = 15.75, ["Fly|Ride"] = 52.5, ["Neon"] = 2.1, ["Neon|Fly"] = 129.93, ["Neon|Ride"] = 16.98, ["Neon|Fly|Ride"] = 52.45, ["Mega"] = 31.61, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 65.56, ["Mega|Fly|Ride"] = 176.04}},
    ["rbxassetid://14782579567"] = {name = "Nightmare Owl", prices = {["default"] = 6.57, ["Fly"] = 39.38, ["Ride"] = 26.25, ["Fly|Ride"] = 103.69, ["Neon"] = 23.02, ["Neon|Ride"] = 158.81, ["Neon|Fly|Ride"] = 125.16, ["Mega"] = 359.23, ["Mega|Ride"] = 165.45, ["Mega|Fly|Ride"] = 283.16}},
    ["rbxassetid://6498256342"] = {name = "Narwhal", prices = {["default"] = 2.1, ["Fly"] = 14.44, ["Ride"] = 14.44, ["Fly|Ride"] = 39.38, ["Neon"] = 12.07, ["Neon|Fly"] = 19.69, ["Neon|Ride"] = 21.84, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 131.24, ["Mega|Ride"] = 137.87, ["Mega|Fly|Ride"] = 211.04}},
    ["rbxassetid://9227407648"] = {name = "Ibex", prices = {["default"] = 3.13, ["Ride"] = 23.39, ["Fly|Ride"] = 328.13, ["Neon"] = 21.95, ["Neon|Ride"] = 56.83, ["Neon|Fly|Ride"] = 424.24, ["Mega"] = 179.81, ["Mega|Fly|Ride"] = 156.8}},
    ["rbxassetid://16440727263"] = {name = "Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 15.89, ["Neon"] = 2.1, ["Neon|Ride"] = 16.98, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 13.02, ["Mega|Ride"] = 36.06, ["Mega|Fly|Ride"] = 152.02}},
    ["rbxassetid://10318106327"] = {name = "Yellow Butterfly", prices = {["default"] = 2.63, ["Fly"] = 21.23, ["Ride"] = 28.38, ["Fly|Ride"] = 56.44, ["Neon"] = 17.07, ["Neon|Fly"] = 70.71, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 64.89, ["Mega"] = 125.9, ["Mega|Fly|Ride"] = 192.29}},
    ["rbxassetid://13894169749"] = {name = "Black Kite", prices = {["default"] = 2.1, ["Fly"] = 28.44, ["Ride"] = 20.89, ["Fly|Ride"] = 31.28, ["Neon"] = 32.68, ["Neon|Ride"] = 57.28, ["Neon|Fly|Ride"] = 84.84, ["Mega"] = 142.12, ["Mega|Fly|Ride"] = 262.49}},
    ["rbxassetid://4506925595"] = {name = "Polar Bear", prices = {["default"] = 108.26, ["Fly"] = 155.79, ["Ride"] = 144.38, ["Fly|Ride"] = 192.94, ["Neon"] = 480.38, ["Neon|Ride"] = 492.18, ["Neon|Fly|Ride"] = 542.07, ["Mega|Fly|Ride"] = 1837.5}},
    ["rbxassetid://14639006189"] = {name = "Canada Goose", prices = {["default"] = 8.5, ["Ride"] = 240.91, ["Fly|Ride"] = 206.07, ["Neon"] = 82.47, ["Neon|Ride"] = 106.08, ["Neon|Fly|Ride"] = 894.08, ["Mega"] = 312.42, ["Mega|Ride"] = 3393.43, ["Mega|Fly|Ride"] = 310.88}},
    ["rbxassetid://5721844402"] = {name = "Triceratops", prices = {["default"] = 2.1, ["Fly"] = 18.41, ["Ride"] = 16.23, ["Fly|Ride"] = 63.65, ["Neon"] = 23.09, ["Neon|Ride"] = 31.18, ["Neon|Fly|Ride"] = 77.44, ["Mega"] = 249.9, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://83805820117149"] = {name = "Golden Jaguar", prices = {["default"] = 17.63, ["Ride"] = 49.08, ["Fly|Ride"] = 156.19, ["Neon"] = 70.56, ["Neon|Ride"] = 115.77, ["Neon|Fly|Ride"] = 294.54, ["Mega"] = 495.24, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 562.02}},
    ["rbxassetid://13936754497"] = {name = "Pinocchio", prices = {["default"] = 2.63}},
    ["rbxassetid://17059776562"] = {name = "Ankylosaurus", prices = {["default"] = 2.1, ["Ride"] = 17.22, ["Neon"] = 19.59, ["Neon|Fly|Ride"] = 608.78, ["Mega"] = 283.5, ["Mega|Ride"] = 407.84, ["Mega|Fly|Ride"] = 636.27}},
    ["rbxassetid://3181727813"] = {name = "Horse", prices = {["default"] = 17.05, ["Fly"] = 37.98, ["Ride"] = 31.43, ["Fly|Ride"] = 37.84, ["Neon|Fly"] = 101818.18, ["Neon|Ride"] = 119.44, ["Neon|Fly|Ride"] = 126.36, ["Mega"] = 2120.89, ["Mega|Fly|Ride"] = 561.75}},
    ["rbxassetid://101098195340953"] = {name = "Mexican Wolf", prices = {["default"] = 2.1, ["Ride"] = 28.65, ["Neon"] = 3.52, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 136.58, ["Mega"] = 26.17, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 205.84}},
    ["rbxassetid://13894408663"] = {name = "Seagull", prices = {["default"] = 2.1, ["Fly"] = 17.03, ["Ride"] = 28.55, ["Neon"] = 15.74, ["Neon|Ride"] = 234.05, ["Neon|Fly|Ride"] = 234.05, ["Mega"] = 226.95, ["Mega|Fly"] = 390.81, ["Mega|Ride"] = 190.89, ["Mega|Fly|Ride"] = 309.75}},
    ["rbxassetid://6998403532"] = {name = "Sasquatch", prices = {["default"] = 2.1, ["Fly"] = 42.45, ["Ride"] = 15.74, ["Fly|Ride"] = 52.5, ["Neon"] = 7.6, ["Neon|Ride"] = 37.95, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 81.21, ["Mega|Ride"] = 128.63, ["Mega|Fly|Ride"] = 170.62}},
    ["rbxassetid://108348392849720"] = {name = "Water Opossum", prices = {["default"] = 2.1, ["Ride"] = 28.35, ["Neon"] = 2.1, ["Neon|Ride"] = 27.71, ["Neon|Fly|Ride"] = 71.07, ["Mega"] = 26.17, ["Mega|Ride"] = 62.25, ["Mega|Fly|Ride"] = 106.05}},
    ["rbxassetid://11758575705"] = {name = "Moon Rabbit", prices = {["default"] = 26.17, ["Fly"] = 156.83, ["Ride"] = 31.27, ["Neon"] = 118.11, ["Neon|Ride"] = 142.13, ["Mega"] = 669.38, ["Mega|Ride"] = 746.55, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://15922874831"] = {name = "Roadrunner", prices = {["default"] = 2.1, ["Ride"] = 48.79, ["Fly|Ride"] = 209.98, ["Neon"] = 47.14, ["Neon|Ride"] = 79.56, ["Mega"] = 211.92, ["Mega|Ride"] = 524.99, ["Mega|Fly|Ride"] = 990.46}},
    ["rbxassetid://6060988175"] = {name = "Snowman", prices = {["default"] = 6.57, ["Fly"] = 32.8, ["Ride"] = 31.66, ["Fly|Ride"] = 59.07, ["Neon"] = 36.58, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 40.19, ["Neon|Fly|Ride"] = 103.69, ["Mega"] = 262.5, ["Mega|Ride"] = 269.76, ["Mega|Fly|Ride"] = 312.42}},
    ["rbxassetid://12720029414"] = {name = "Wood Pigeon", prices = {["default"] = 40.2, ["Fly"] = 283.19, ["Ride"] = 99.75, ["Fly|Ride"] = 354.2, ["Neon"] = 566.29, ["Neon|Ride"] = 420, ["Neon|Fly|Ride"] = 312.44, ["Mega|Fly|Ride"] = 1872.13}},
    ["rbxassetid://136340738568203"] = {name = "Mr Whiskerpips", prices = {["default"] = 19.59, ["Fly"] = 91.88, ["Ride"] = 45.92, ["Fly|Ride"] = 126, ["Neon"] = 78.73, ["Neon|Ride"] = 90.27, ["Neon|Fly|Ride"] = 126.26, ["Mega"] = 309.81, ["Mega|Ride"] = 222.92, ["Mega|Fly|Ride"] = 301.67}},
    ["rbxassetid://127204329704553"] = {name = "German Shepherd", prices = {["default"] = 64.16, ["Ride"] = 63.13, ["Fly|Ride"] = 197.03, ["Neon"] = 157.4, ["Neon|Ride"] = 213.62, ["Neon|Fly|Ride"] = 320.83, ["Mega"] = 707.33, ["Mega|Ride"] = 787.39, ["Mega|Fly|Ride"] = 839.16}},
    ["rbxassetid://99868640713300"] = {name = "Puptune", prices = {["default"] = 19.57, ["Fly"] = 196.88, ["Ride"] = 77.36, ["Fly|Ride"] = 138.85, ["Neon"] = 65.44, ["Neon|Fly"] = 249.38, ["Neon|Ride"] = 98.89, ["Neon|Fly|Ride"] = 261.19, ["Mega"] = 291.17, ["Mega|Ride"] = 275.63, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://9993276067"] = {name = "2022 Uplift Butterfly", prices = {["default"] = 2.1, ["Fly"] = 28.39, ["Ride"] = 23, ["Fly|Ride"] = 105, ["Neon"] = 22.3, ["Neon|Ride"] = 269.4, ["Neon|Fly|Ride"] = 561.68, ["Mega"] = 262.5, ["Mega|Ride"] = 1060.45, ["Mega|Fly|Ride"] = 280.84}},
    ["rbxassetid://136574776317301"] = {name = "Sweetheart Rat", prices = {["default"] = 15.74, ["Fly"] = 45.94, ["Ride"] = 44.01, ["Fly|Ride"] = 131.25, ["Neon"] = 52.5, ["Neon|Fly"] = 101.8, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 525, ["Mega"] = 275.63, ["Mega|Ride"] = 301.9, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://17649489402"] = {name = "Cow Calf", prices = {["default"] = 6.57, ["Ride"] = 32.87, ["Fly|Ride"] = 78.75, ["Neon"] = 307.55, ["Neon|Ride"] = 83.48, ["Mega"] = 262.5, ["Mega|Fly"] = 707.33, ["Mega|Ride"] = 296.29, ["Mega|Fly|Ride"] = 311.49}},
    ["rbxassetid://77869404304609"] = {name = "Budgie Witch", prices = {["default"] = 2, ["Fly"] = 5373.9, ["Neon"] = 2.1, ["Neon|Ride"] = 32.8, ["Mega"] = 13.12, ["Mega|Fly"] = 63.65, ["Mega|Ride"] = 84, ["Mega|Fly|Ride"] = 163.7}},
    ["rbxassetid://111676861947081"] = {name = "The Black Dog", prices = {["default"] = 2.1, ["Ride"] = 28.25, ["Neon"] = 8.65, ["Neon|Fly"] = 106.07, ["Neon|Ride"] = 81.32, ["Mega"] = 112.48, ["Mega|Ride"] = 156.4, ["Mega|Fly|Ride"] = 275.73}},
    ["rbxassetid://13104122472"] = {name = "Borhyaena Gigantica", prices = {["default"] = 2.1, ["Ride"] = 71.07, ["Neon"] = 30.35, ["Neon|Ride"] = 98.44, ["Mega"] = 250.41, ["Mega|Ride"] = 396.62}},
    ["rbxassetid://105232492496005"] = {name = "Firefighter Gibbon", prices = {["default"] = 3.71, ["Ride"] = 31.61, ["Neon"] = 17.89, ["Neon|Ride"] = 84.87, ["Neon|Fly|Ride"] = 282.13, ["Mega"] = 123.38, ["Mega|Ride"] = 156.8, ["Mega|Fly|Ride"] = 250.27}},
    ["rbxassetid://3409443514"] = {name = "Elephant", prices = {["default"] = 436.64, ["Fly"] = 593.93, ["Ride"] = 484.73, ["Fly|Ride"] = 551.25, ["Neon|Ride"] = 1679.11, ["Neon|Fly|Ride"] = 1374.51, ["Mega|Fly|Ride"] = 4593.74}},
    ["rbxassetid://10137833682"] = {name = "Brown-Chested Pheasant", prices = {["default"] = 7.88, ["Fly"] = 56.26, ["Ride"] = 24.94, ["Fly|Ride"] = 62.95, ["Neon"] = 32.81, ["Neon|Ride"] = 84.26, ["Mega"] = 226.95, ["Mega|Ride"] = 283.16, ["Mega|Fly|Ride"] = 341.25}},
    ["rbxassetid://12490691849"] = {name = "Gecko", prices = {["default"] = 7.43, ["Fly"] = 31.49, ["Ride"] = 28.6, ["Fly|Ride"] = 84.84, ["Neon"] = 124.88, ["Neon|Fly"] = 315, ["Neon|Ride"] = 421.25, ["Neon|Fly|Ride"] = 142.13, ["Mega"] = 283.16, ["Mega|Ride"] = 296.36, ["Mega|Fly|Ride"] = 358.42}},
    ["rbxassetid://9913459163"] = {name = "Trapdoor Snail", prices = {["default"] = 2.1, ["Ride"] = 19.1, ["Fly|Ride"] = 318.15, ["Neon|Ride"] = 156.81, ["Mega|Ride"] = 354.38, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://124413732651376"] = {name = "Gumball Caterpillar", prices = {["default"] = 2.1, ["Ride"] = 20.88, ["Fly|Ride"] = 142.12, ["Neon"] = 3.94, ["Neon|Fly"] = 71.07, ["Neon|Ride"] = 26.24, ["Neon|Fly|Ride"] = 83.78, ["Mega"] = 52.41, ["Mega|Fly"] = 222.71, ["Mega|Ride"] = 68.16, ["Mega|Fly|Ride"] = 132.41}},
    ["rbxassetid://96107383056013"] = {name = "Gummy Guana", prices = {["default"] = 2.05, ["Ride"] = 14.42, ["Neon"] = 2.1, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 117.03, ["Mega"] = 23.45, ["Mega|Ride"] = 50.79, ["Mega|Fly|Ride"] = 185.59}},
    ["rbxassetid://3261465951"] = {name = "Blue Egg", prices = {["default"] = 1181.25}},
    ["rbxassetid://11245006051"] = {name = "Therapy Dog", prices = {["default"] = 7.87, ["Fly"] = 52.5, ["Ride"] = 37.95, ["Fly|Ride"] = 323.64, ["Neon"] = 69.57, ["Neon|Fly"] = 142.12, ["Neon|Ride"] = 61.22, ["Mega"] = 529.17, ["Mega|Ride"] = 383.73, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://76323474173289"] = {name = "Kelp Crewmate", prices = {["default"] = 2.1, ["Ride"] = 45.36, ["Neon"] = 10.5, ["Neon|Ride"] = 70.55, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 31.91, ["Mega|Ride"] = 308.44, ["Mega|Fly|Ride"] = 156.8}},
    ["rbxassetid://14978701264"] = {name = "Scarecrow Horse", prices = {["default"] = 2.1, ["Fly"] = 42.45, ["Ride"] = 15.75, ["Fly|Ride"] = 65.63, ["Neon"] = 10.5, ["Neon|Ride"] = 42.11, ["Neon|Fly|Ride"] = 105, ["Mega"] = 45.94, ["Mega|Ride"] = 140.43, ["Mega|Fly|Ride"] = 209.99}},
    ["rbxassetid://3409443801"] = {name = "Lion", prices = {["default"] = 347.82, ["Ride"] = 412.13, ["Fly|Ride"] = 446.25, ["Neon|Ride"] = 1272.69, ["Neon|Fly|Ride"] = 1168.13, ["Mega|Fly|Ride"] = 7747.59}},
    ["rbxassetid://13979014954"] = {name = "Fossa", prices = {["default"] = 4.09, ["Fly"] = 196.88, ["Ride"] = 59.07, ["Neon"] = 24.61, ["Neon|Ride"] = 131.25, ["Mega"] = 380.99, ["Mega|Ride"] = 395.07, ["Mega|Fly|Ride"] = 503.72}},
    ["rbxassetid://137886461285917"] = {name = "Angus Cow", prices = {["default"] = 2.1, ["Ride"] = 23.18, ["Fly|Ride"] = 52.49, ["Neon"] = 3.93, ["Neon|Fly"] = 142.12, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 56.81, ["Mega"] = 24.67, ["Mega|Fly"] = 82.73, ["Mega|Ride"] = 72.19, ["Mega|Fly|Ride"] = 141.82}},
    ["rbxassetid://128343324254978"] = {name = "Blue Cat", prices = {["default"] = 2, ["Ride"] = 15.79, ["Fly|Ride"] = 240.74, ["Neon"] = 3.89, ["Neon|Ride"] = 52.41, ["Mega"] = 19.57, ["Mega|Ride"] = 123.87, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://79274485636628"] = {name = "Indian Flying Fox", prices = {["default"] = 8.52, ["Fly"] = 75.48, ["Ride"] = 36.06, ["Fly|Ride"] = 156.79, ["Neon"] = 28.88, ["Neon|Ride"] = 156.12, ["Neon|Fly|Ride"] = 154.86, ["Mega"] = 278.92, ["Mega|Ride"] = 312.85, ["Mega|Fly|Ride"] = 269.37}},
    ["rbxassetid://96039704958671"] = {name = "Singularity Pisces", prices = {["default"] = 10.5, ["Fly|Ride"] = 131.25, ["Neon"] = 45.94, ["Neon|Fly|Ride"] = 787.5, ["Mega"] = 495.24, ["Mega|Ride"] = 564.17, ["Mega|Fly|Ride"] = 1046.73}},
    ["rbxassetid://12489494348"] = {name = "Komodo Dragon", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 48.93, ["Neon|Ride"] = 211.07, ["Mega"] = 582.75, ["Mega|Ride"] = 328.12, ["Mega|Fly|Ride"] = 485.63}},
    ["rbxassetid://14360919129"] = {name = "Flaming Zebra", prices = {["default"] = 11.49, ["Ride"] = 28.88, ["Fly|Ride"] = 234.02, ["Neon"] = 105, ["Neon|Ride"] = 110.01, ["Neon|Fly|Ride"] = 780.49, ["Mega"] = 602.35, ["Mega|Ride"] = 440.55, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://108242367048842"] = {name = "Honey Badger", prices = {["default"] = 349.13, ["Ride"] = 328.13, ["Fly|Ride"] = 334.42, ["Neon"] = 1764.86, ["Neon|Ride"] = 1438.08, ["Neon|Fly|Ride"] = 1405.69, ["Mega|Fly|Ride"] = 3150}},
    ["rbxassetid://11119262646"] = {name = "Evil Chickatrice", prices = {["default"] = 3.09, ["Ride"] = 19.72, ["Fly|Ride"] = 46.81, ["Neon"] = 29.25, ["Neon|Ride"] = 99.71, ["Neon|Fly|Ride"] = 140.62, ["Mega"] = 529.77, ["Mega|Ride"] = 489.95, ["Mega|Fly|Ride"] = 317.08}},
    ["rbxassetid://120631772928905"] = {name = "Subzero Scorpion", prices = {["default"] = 2.1, ["Ride"] = 54.85, ["Fly|Ride"] = 99.7, ["Neon"] = 40.31, ["Mega"] = 1272.54, ["Mega|Fly|Ride"] = 971.25}},
    ["rbxassetid://70394243440806"] = {name = "Ghostly Cat", prices = {["default"] = 6.56, ["Ride"] = 41.91, ["Fly|Ride"] = 157.5, ["Neon"] = 19.69, ["Neon|Ride"] = 57.66, ["Neon|Fly|Ride"] = 140.43, ["Mega"] = 124.69, ["Mega|Ride"] = 191.63, ["Mega|Fly|Ride"] = 223.12}},
    ["rbxassetid://108186720416551"] = {name = "Storm Condor", prices = {["default"] = 2.1, ["Ride"] = 31.5, ["Fly|Ride"] = 78.75, ["Neon"] = 11.79, ["Neon|Fly"] = 142.12, ["Neon|Ride"] = 65.63, ["Mega"] = 32.82, ["Mega|Fly"] = 127.26, ["Mega|Ride"] = 101.07, ["Mega|Fly|Ride"] = 142.12}},
    ["rbxassetid://11181152874"] = {name = "Mule", prices = {["default"] = 28.88, ["Ride"] = 57.28, ["Neon"] = 205.74, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 287.44, ["Mega"] = 820.8, ["Mega|Ride"] = 936.08, ["Mega|Fly|Ride"] = 955.5}},
    ["rbxassetid://94781392732758"] = {name = "Onza", prices = {["default"] = 2.1, ["Fly"] = 585.15, ["Ride"] = 23.63, ["Fly|Ride"] = 72.1, ["Neon"] = 7.87, ["Neon|Fly"] = 42.45, ["Neon|Ride"] = 28.65, ["Neon|Fly|Ride"] = 124.69, ["Mega"] = 36.75, ["Mega|Fly"] = 91.21, ["Mega|Ride"] = 62.85, ["Mega|Fly|Ride"] = 165.31}},
    ["rbxassetid://102763887893057"] = {name = "Cherub Chipmunk", prices = {["default"] = 2.1, ["Fly"] = 42.45, ["Ride"] = 21.06, ["Neon"] = 3.94, ["Neon|Fly"] = 137.82, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 234.04, ["Mega"] = 30.03, ["Mega|Ride"] = 56.44, ["Mega|Fly|Ride"] = 167.84}},
    ["rbxassetid://104845330408668"] = {name = "Icy Porcupine", prices = {["default"] = 2.1, ["Fly"] = 1519.88, ["Ride"] = 27.62, ["Fly|Ride"] = 262.5, ["Neon"] = 7.85, ["Neon|Ride"] = 156.81, ["Neon|Fly|Ride"] = 295.32, ["Mega"] = 108.29, ["Mega|Fly"] = 117.03, ["Mega|Ride"] = 191.9, ["Mega|Fly|Ride"] = 192.94}},
    ["rbxassetid://12597275903"] = {name = "White Sand Dollar", prices = {["default"] = 54.51, ["Fly"] = 39.38, ["Ride"] = 94.5, ["Fly|Ride"] = 106.07, ["Neon"] = 296.15, ["Neon|Ride"] = 366.97, ["Neon|Fly|Ride"] = 735.67, ["Mega|Fly|Ride"] = 901.69}},
    ["rbxassetid://9901393350"] = {name = "Irish Water Spaniel", prices = {["default"] = 230.99, ["Ride"] = 273, ["Fly|Ride"] = 424.19, ["Neon"] = 1166.5, ["Neon|Ride"] = 1081.5, ["Neon|Fly|Ride"] = 1216.48, ["Mega"] = 12725.27, ["Mega|Fly|Ride"] = 4593.75}},
    ["rbxassetid://128640048014369"] = {name = "River Otter", prices = {["default"] = 3.91, ["Ride"] = 20.01, ["Neon"] = 20.77, ["Mega"] = 76.13, ["Mega|Ride"] = 104.56, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://138984599254588"] = {name = "Tree Sasquatch", prices = {["default"] = 3.91, ["Ride"] = 19.69, ["Neon"] = 5.25, ["Neon|Fly|Ride"] = 1739.34, ["Mega"] = 104.9, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 529.17}},
    ["rbxassetid://15870220155"] = {name = "Vulture", prices = {["default"] = 2.1, ["Fly"] = 155.3, ["Neon"] = 39.37, ["Neon|Ride"] = 63.19, ["Mega"] = 483.67, ["Mega|Ride"] = 337.84}},
    ["rbxassetid://7734902490"] = {name = "Halloween Black Mummy Cat", prices = {["default"] = 2.1, ["Fly"] = 24.94, ["Ride"] = 21, ["Fly|Ride"] = 42, ["Neon"] = 6.57, ["Neon|Ride"] = 27.53, ["Neon|Fly|Ride"] = 113.48, ["Mega"] = 28.6, ["Mega|Ride"] = 75.6, ["Mega|Fly|Ride"] = 123.53}},
    ["rbxassetid://116677376014234"] = {name = "Sunflower Friend", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 12.66, ["Mega"] = 26.17, ["Mega|Ride"] = 283.16}},
    ["rbxassetid://13186022212"] = {name = "Grinmoire", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 18.96, ["Fly|Ride"] = 45.8, ["Neon"] = 3.91, ["Neon|Ride"] = 44.01, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 43.32, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 280.93}},
    ["rbxassetid://11119263014"] = {name = "Chickatrice", prices = {["default"] = 2.1, ["Fly"] = 32.8, ["Ride"] = 15.92, ["Fly|Ride"] = 58.57, ["Neon"] = 13.15, ["Neon|Fly"] = 31.61, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 70.01, ["Mega"] = 93.62, ["Mega|Ride"] = 183.22, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://13104110160"] = {name = "Blue Ringed Octopus", prices = {["default"] = 26.25, ["Fly"] = 42.45, ["Ride"] = 42.16, ["Fly|Ride"] = 84.27, ["Neon"] = 95.82, ["Neon|Ride"] = 118.13, ["Mega"] = 360.93, ["Mega|Fly"] = 393.75, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 466.61}},
    ["rbxassetid://16088265753"] = {name = "Flaming Fox", prices = {["default"] = 52.45, ["Fly"] = 582.75, ["Ride"] = 75.87, ["Fly|Ride"] = 127.32, ["Neon"] = 318.29, ["Neon|Ride"] = 363.56, ["Neon|Fly|Ride"] = 398.69, ["Mega|Ride"] = 1539.78, ["Mega|Fly|Ride"] = 1447.48}},
    ["rbxassetid://84105347355723"] = {name = "Gibbon", prices = {["default"] = 2.1, ["Ride"] = 21.08, ["Fly|Ride"] = 39.38, ["Neon"] = 3.81, ["Neon|Ride"] = 49.17, ["Neon|Fly|Ride"] = 274.71, ["Mega"] = 52.41, ["Mega|Ride"] = 91.35, ["Mega|Fly|Ride"] = 240.19}},
    ["rbxassetid://9543194411"] = {name = "Swordfish", prices = {["default"] = 2.1, ["Fly"] = 22.11, ["Ride"] = 12.74, ["Fly|Ride"] = 39.37, ["Neon"] = 3.91, ["Neon|Ride"] = 15.81, ["Neon|Fly|Ride"] = 39.31, ["Mega"] = 38.06, ["Mega|Fly"] = 157.5, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 124.69}},
    ["rbxassetid://11706157391"] = {name = "Steppe Lion", prices = {["default"] = 2.1, ["Ride"] = 24.92, ["Neon"] = 57.16, ["Neon|Ride"] = 150.62, ["Neon|Fly|Ride"] = 282.13, ["Mega"] = 611, ["Mega|Ride"] = 624.83, ["Mega|Fly|Ride"] = 551.92}},
    ["rbxassetid://18119064023"] = {name = "Bald Eagle", prices = {["default"] = 182.81, ["Ride"] = 282.09, ["Fly|Ride"] = 328.12, ["Neon|Ride"] = 1484.81, ["Mega"] = 5656.4, ["Mega|Fly|Ride"] = 5305.13}},
    ["rbxassetid://6060991172"] = {name = "Lynx", prices = {["default"] = 24.86, ["Fly"] = 209.9, ["Ride"] = 47.25, ["Fly|Ride"] = 99.7, ["Neon"] = 195.57, ["Neon|Ride"] = 212.14, ["Neon|Fly|Ride"] = 339.41, ["Mega|Ride"] = 729.75, ["Mega|Fly|Ride"] = 657.57}},
    ["rbxassetid://10614198346"] = {name = "Pomeranian", prices = {["default"] = 2.1, ["Fly"] = 28.65, ["Ride"] = 18.38, ["Neon"] = 9.19, ["Neon|Ride"] = 48.35, ["Mega"] = 59.07, ["Mega|Ride"] = 111.27, ["Mega|Fly|Ride"] = 217.33}},
    ["rbxassetid://13663102008"] = {name = "Angler Fish", prices = {["default"] = 2.1, ["Fly"] = 32.82, ["Ride"] = 17.1, ["Fly|Ride"] = 142.7, ["Neon"] = 19.83, ["Neon|Ride"] = 65.63, ["Mega"] = 211.32, ["Mega|Ride"] = 437.62}},
    ["rbxassetid://5067925193"] = {name = "Toy Monkey", prices = {["default"] = 20.9, ["Fly"] = 258.79, ["Ride"] = 27.57, ["Fly|Ride"] = 59.07, ["Neon|Ride"] = 990.59, ["Neon|Fly|Ride"] = 312.44, ["Mega"] = 2545.07, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 710.26}},
    ["rbxassetid://15698960105"] = {name = "Kookaburra", prices = {["default"] = 90.06, ["Ride"] = 111.57, ["Fly|Ride"] = 131.25, ["Neon"] = 519.75, ["Neon|Ride"] = 469.88, ["Neon|Fly|Ride"] = 394.5, ["Mega"] = 1404.11, ["Mega|Fly|Ride"] = 1386.02}},
    ["rbxassetid://14266900917"] = {name = "Ring-tailed Lemur", prices = {["default"] = 223.13, ["Fly"] = 283.19, ["Ride"] = 273, ["Fly|Ride"] = 301.88, ["Neon"] = 775.69, ["Neon|Ride"] = 878.79, ["Neon|Fly|Ride"] = 566.36, ["Mega|Fly|Ride"] = 3339}},
    ["rbxassetid://10467419131"] = {name = "Leopard Cat", prices = {["default"] = 13.11, ["Ride"] = 58.49, ["Fly|Ride"] = 78.75, ["Neon"] = 93.09, ["Neon|Ride"] = 133.74, ["Neon|Fly|Ride"] = 240.76, ["Mega"] = 369.05, ["Mega|Ride"] = 379.64, ["Mega|Fly|Ride"] = 485.6}},
    ["rbxassetid://6498256485"] = {name = "Crab", prices = {["default"] = 2.1, ["Fly"] = 24.92, ["Ride"] = 13.13, ["Fly|Ride"] = 30.19, ["Neon"] = 9.11, ["Neon|Fly"] = 71.07, ["Neon|Ride"] = 22.24, ["Neon|Fly|Ride"] = 76.39, ["Mega"] = 61.69, ["Mega|Ride"] = 101.07, ["Mega|Fly|Ride"] = 139.99}},
    ["rbxassetid://5721843587"] = {name = "Glyptodon", prices = {["default"] = 3.91, ["Fly"] = 33.5, ["Ride"] = 19.69, ["Fly|Ride"] = 63.65, ["Neon"] = 9.28, ["Neon|Ride"] = 21.53, ["Neon|Fly|Ride"] = 76.74, ["Mega"] = 216.57, ["Mega|Ride"] = 202.13, ["Mega|Fly|Ride"] = 283.16}},
    ["rbxassetid://13979141397"] = {name = "Giant Anteater", prices = {["default"] = 273, ["Ride"] = 292.82, ["Fly|Ride"] = 467.67, ["Neon"] = 1603.4, ["Neon|Ride"] = 1165.58, ["Neon|Fly|Ride"] = 1377.7, ["Mega|Fly|Ride"] = 6192.98}},
    ["rbxassetid://109730629255705"] = {name = "Ruddy Duck", prices = {["default"] = 2.1, ["Ride"] = 19.1, ["Neon"] = 4.41, ["Neon|Ride"] = 214.15, ["Neon|Fly|Ride"] = 118125, ["Mega"] = 24.05, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 249.21}},
    ["rbxassetid://6498259006"] = {name = "Clownfish", prices = {["default"] = 3.67, ["Fly"] = 52.5, ["Ride"] = 16.94, ["Fly|Ride"] = 78.73, ["Neon"] = 27.04, ["Neon|Ride"] = 35.53, ["Neon|Fly|Ride"] = 78.68, ["Mega"] = 131.25, ["Mega|Ride"] = 142.01, ["Mega|Fly|Ride"] = 244.47}},
    ["rbxassetid://11758569695"] = {name = "Amami Rabbit", prices = {["default"] = 13, ["Ride"] = 127.28, ["Neon"] = 98.44, ["Neon|Ride"] = 279.91, ["Neon|Fly|Ride"] = 421.52, ["Mega"] = 496.13, ["Mega|Ride"] = 498.58, ["Mega|Fly|Ride"] = 562.58}},
    ["rbxassetid://11505509482"] = {name = "Ice Wolf", prices = {["default"] = 85.3, ["Fly"] = 280.14, ["Ride"] = 102.35, ["Fly|Ride"] = 78.75, ["Neon"] = 468.02, ["Neon|Ride"] = 551.25, ["Neon|Fly|Ride"] = 485.52, ["Mega|Fly|Ride"] = 1484.63}},
    ["rbxassetid://9994480266"] = {name = "Royal Palace Spaniel", prices = {["default"] = 18.38, ["Fly"] = 25.47, ["Ride"] = 24.86, ["Fly|Ride"] = 38.74, ["Neon"] = 71.07, ["Neon|Ride"] = 66.94, ["Neon|Fly|Ride"] = 86.45, ["Mega"] = 707.33, ["Mega|Ride"] = 312.42, ["Mega|Fly|Ride"] = 393.74}},
    ["rbxassetid://100897154120273"] = {name = "Clumpty", prices = {["default"] = 2, ["Ride"] = 42.15, ["Fly|Ride"] = 105, ["Neon"] = 2.1, ["Neon|Ride"] = 60.47, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 22.32, ["Mega|Ride"] = 49.12, ["Mega|Fly|Ride"] = 424.19}},
    ["rbxassetid://11108831285"] = {name = "Ocelot", prices = {["default"] = 2.1, ["Fly"] = 39.12, ["Ride"] = 18.38, ["Fly|Ride"] = 39.38, ["Neon"] = 2.63, ["Neon|Fly"] = 31.61, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 68.11, ["Mega"] = 16.7, ["Mega|Fly"] = 46.82, ["Mega|Ride"] = 41.97, ["Mega|Fly|Ride"] = 99}},
    ["rbxassetid://99323773370664"] = {name = "Dire Wolf", prices = {["default"] = 6.56, ["Fly"] = 106.08, ["Ride"] = 48.47, ["Fly|Ride"] = 177.19, ["Neon"] = 23.05, ["Neon|Fly"] = 93.35, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 178.4, ["Mega"] = 83.91, ["Mega|Ride"] = 153.82, ["Mega|Fly|Ride"] = 204.78}},
    ["rbxassetid://17649307413"] = {name = "Mini Pig", prices = {["default"] = 1115.63, ["Ride"] = 1246.88, ["Fly|Ride"] = 1365, ["Neon"] = 3933.98, ["Neon|Fly|Ride"] = 3806.25, ["Mega"] = 18239.57, ["Mega|Fly|Ride"] = 13636.88}},
    ["rbxassetid://12720029753"] = {name = "Border Collie", prices = {["default"] = 387.09, ["Ride"] = 420, ["Fly|Ride"] = 525, ["Neon|Ride"] = 1753.33, ["Neon|Fly|Ride"] = 1874.25, ["Mega"] = 14040.89, ["Mega|Fly|Ride"] = 6705.66}},
    ["rbxassetid://4440866760"] = {name = "Pig", prices = {["default"] = 297.47, ["Ride"] = 308.44, ["Fly|Ride"] = 418.69, ["Neon"] = 590.63, ["Neon|Fly"] = 757.17, ["Neon|Ride"] = 696.94, ["Neon|Fly|Ride"] = 729.75, ["Mega|Fly|Ride"] = 2428.13}},
    ["rbxassetid://4506925854"] = {name = "Arctic Fox", prices = {["default"] = 262.23, ["Fly"] = 381.82, ["Ride"] = 301.88, ["Fly|Ride"] = 443.28, ["Neon"] = 813.75, ["Neon|Fly"] = 7800.48, ["Neon|Ride"] = 787.5, ["Neon|Fly|Ride"] = 813.75, ["Mega|Ride"] = 3675, ["Mega|Fly|Ride"] = 2929.5}},
    ["rbxassetid://11758575618"] = {name = "Black Moon Bear", prices = {["default"] = 2.1, ["Fly"] = 24.42, ["Ride"] = 13.07, ["Fly|Ride"] = 53.82, ["Neon"] = 5.24, ["Neon|Ride"] = 35.83, ["Neon|Fly|Ride"] = 54.13, ["Mega"] = 69.57, ["Mega|Ride"] = 100.44, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://15547272520"] = {name = "Christmas Pudding Pup", prices = {["default"] = 236.25, ["Ride"] = 262.5, ["Fly|Ride"] = 433.13, ["Neon"] = 1244.97, ["Neon|Ride"] = 1047.64, ["Neon|Fly|Ride"] = 1050, ["Mega"] = 3718.98, ["Mega|Ride"] = 3412.5, ["Mega|Fly|Ride"] = 3150}},
    ["rbxassetid://78519945248690"] = {name = "Zombie Chick", prices = {["default"] = 2.1, ["Fly"] = 183.75, ["Ride"] = 17.46, ["Neon"] = 5.25, ["Neon|Ride"] = 28.65, ["Neon|Fly|Ride"] = 254.63, ["Mega"] = 72.1, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 153.29}},
    ["rbxassetid://10357178561"] = {name = "Ibis", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 12.69, ["Fly|Ride"] = 49.88, ["Neon"] = 6.96, ["Neon|Ride"] = 53.04, ["Neon|Fly|Ride"] = 106.07, ["Mega"] = 125.14, ["Mega|Ride"] = 132.56, ["Mega|Fly|Ride"] = 150.81}},
    ["rbxassetid://96759122303055"] = {name = "Clubtail Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Neon"] = 3.29, ["Neon|Ride"] = 28.88, ["Mega"] = 15.31, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://12778628897"] = {name = "Karate Gorilla", prices = {["default"] = 44.98, ["Ride"] = 71.07, ["Fly|Ride"] = 459.38, ["Neon"] = 273, ["Neon|Ride"] = 420, ["Mega"] = 1170.09, ["Mega|Ride"] = 897.75, ["Mega|Fly|Ride"] = 972.57}},
    ["rbxassetid://13104121371"] = {name = "Poison Dart Frog", prices = {["default"] = 2.1, ["Fly"] = 65.61, ["Ride"] = 17.07, ["Neon"] = 27.38, ["Neon|Fly|Ride"] = 283.19, ["Mega"] = 180.29}},
    ["rbxassetid://71881209536633"] = {name = "Humbug", prices = {["default"] = 2.1, ["Fly"] = 15.92, ["Ride"] = 45.94, ["Neon"] = 2.1, ["Neon|Fly"] = 45.62, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 113.25, ["Mega"] = 24.94, ["Mega|Ride"] = 62.58, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://11109314958"] = {name = "Ghost Wolf", prices = {["default"] = 2.1, ["Fly"] = 17.84, ["Ride"] = 18.27, ["Fly|Ride"] = 39.38, ["Neon"] = 5.23, ["Neon|Fly"] = 86.44, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 82.69, ["Mega"] = 63.89, ["Mega|Fly"] = 180.21, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 117.47}},
    ["rbxassetid://16088267136"] = {name = "Wildfire Hawk", prices = {["default"] = 3.86, ["Fly"] = 57.28, ["Ride"] = 30.49, ["Fly|Ride"] = 55.26, ["Neon"] = 105, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 251.99, ["Mega"] = 237.57, ["Mega|Fly|Ride"] = 530.23}},
    ["rbxassetid://16898328648"] = {name = "Preppy Capuchin Monkey", prices = {["default"] = 9.18, ["Ride"] = 23.91, ["Fly|Ride"] = 131.25, ["Neon"] = 131.25, ["Mega"] = 468.05, ["Mega|Ride"] = 339.35, ["Mega|Fly|Ride"] = 424.19}},
    ["rbxassetid://15921713413"] = {name = "Thorny Devil", prices = {["default"] = 2.84, ["Fly"] = 19.69, ["Ride"] = 24.9, ["Fly|Ride"] = 87.94, ["Neon"] = 35.6, ["Neon|Ride"] = 79.97, ["Neon|Fly|Ride"] = 702.1, ["Mega"] = 336, ["Mega|Ride"] = 254.52}},
    ["rbxassetid://16441364976"] = {name = "Gold Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 26.23, ["Ride"] = 17.32, ["Fly|Ride"] = 84, ["Neon"] = 3.93, ["Neon|Ride"] = 25.23, ["Neon|Fly|Ride"] = 38.07, ["Mega"] = 44.63, ["Mega|Ride"] = 124.95, ["Mega|Fly|Ride"] = 318.15}},
    ["rbxassetid://8077189117"] = {name = "Puffin", prices = {["default"] = 157.5, ["Fly"] = 210.62, ["Ride"] = 168, ["Fly|Ride"] = 252, ["Neon"] = 1272.54, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 607.38, ["Neon|Fly|Ride"] = 846.62, ["Mega"] = 8483.52, ["Mega|Fly|Ride"] = 3286.32}},
    ["rbxassetid://8663441120"] = {name = "Lunar Tiger", prices = {["default"] = 2.1, ["Fly"] = 18.32, ["Ride"] = 14.39, ["Fly|Ride"] = 33.45, ["Neon"] = 3.15, ["Neon|Fly"] = 57.23, ["Neon|Ride"] = 19.57, ["Neon|Fly|Ride"] = 60.45, ["Mega"] = 42.03, ["Mega|Ride"] = 66.05, ["Mega|Fly|Ride"] = 118.08}},
    ["rbxassetid://17174216294"] = {name = "Skunk", prices = {["default"] = 6.57, ["Ride"] = 39.38, ["Fly|Ride"] = 94.5, ["Neon"] = 76.16, ["Neon|Ride"] = 146.08, ["Neon|Fly|Ride"] = 298.38, ["Mega"] = 272.88, ["Mega|Ride"] = 211.04, ["Mega|Fly|Ride"] = 468.05}},
    ["rbxassetid://13981141292"] = {name = "Kiwi", prices = {["default"] = 26.25, ["Ride"] = 69.34, ["Fly|Ride"] = 170.63, ["Neon"] = 144.38, ["Neon|Ride"] = 311.27, ["Neon|Fly|Ride"] = 622.57, ["Mega"] = 696.94, ["Mega|Ride"] = 812.44, ["Mega|Fly|Ride"] = 818.67}},
    ["rbxassetid://3409443617"] = {name = "Meerkat", prices = {["default"] = 149.56, ["Fly"] = 249.38, ["Ride"] = 183.75, ["Fly|Ride"] = 258.29, ["Neon"] = 716.63, ["Neon|Ride"] = 761.87, ["Neon|Fly|Ride"] = 721.88, ["Mega|Fly|Ride"] = 2967.13}},
    ["rbxassetid://99042906016947"] = {name = "Seafoam Butterfly", prices = {["default"] = 14.42, ["Neon"] = 111.57, ["Mega"] = 327.48, ["Mega|Ride"] = 249.38, ["Mega|Fly|Ride"] = 707.33}},
    ["rbxassetid://15504847683"] = {name = "Gingerbread Hare", prices = {["default"] = 23.5, ["Ride"] = 54.66, ["Fly|Ride"] = 635.21, ["Neon"] = 183, ["Neon|Ride"] = 498.65, ["Neon|Fly|Ride"] = 848.47, ["Mega"] = 602.48, ["Mega|Ride"] = 902.14, ["Mega|Fly|Ride"] = 1272.54}},
    ["rbxassetid://15302316802"] = {name = "Peppermint Penguin", prices = {["default"] = 917.39, ["Fly"] = 1441.13, ["Ride"] = 984.38, ["Fly|Ride"] = 1082.82, ["Neon|Ride"] = 6363.41, ["Neon|Fly|Ride"] = 4240.69, ["Mega|Fly|Ride"] = 19654.19}},
    ["rbxassetid://10318106124"] = {name = "Scarlet Butterfly", prices = {["default"] = 7.87, ["Fly"] = 35.9, ["Ride"] = 20.98, ["Fly|Ride"] = 62.68, ["Neon"] = 28.25, ["Neon|Fly"] = 111.57, ["Neon|Ride"] = 77.38, ["Neon|Fly|Ride"] = 200.82, ["Mega"] = 154.84, ["Mega|Fly"] = 566.29, ["Mega|Ride"] = 185.07, ["Mega|Fly|Ride"] = 490.09}},
    ["rbxassetid://14145989411"] = {name = "Toy Poodle", prices = {["default"] = 3.36, ["Fly"] = 13999.5, ["Ride"] = 39.38, ["Neon"] = 38, ["Neon|Ride"] = 92.65, ["Neon|Fly|Ride"] = 144.74, ["Mega"] = 212.63, ["Mega|Ride"] = 212.1, ["Mega|Fly|Ride"] = 363.75}},
    ["rbxassetid://82833859118891"] = {name = "Snowy Mammoth", prices = {["default"] = 2.1, ["Ride"] = 22.32, ["Fly|Ride"] = 942.38, ["Neon"] = 10.42, ["Neon|Ride"] = 40.84, ["Neon|Fly|Ride"] = 111.57, ["Mega"] = 92.81, ["Mega|Ride"] = 127.26, ["Mega|Fly|Ride"] = 396.62}},
    ["rbxassetid://12917346501"] = {name = "Happy Duckling", prices = {["default"] = 16.7, ["Ride"] = 33.66, ["Fly|Ride"] = 94.33, ["Neon"] = 66.94, ["Neon|Ride"] = 91.49, ["Neon|Fly|Ride"] = 194.59, ["Mega"] = 341.16, ["Mega|Ride"] = 332.07, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://7064993901"] = {name = "2021 Uplift Butterfly", prices = {["default"] = 3.18, ["Fly"] = 13.13, ["Ride"] = 15.74, ["Fly|Ride"] = 38.99, ["Neon"] = 9.85, ["Neon|Ride"] = 30.18, ["Neon|Fly|Ride"] = 78.3, ["Mega"] = 283.16, ["Mega|Fly|Ride"] = 218.67}},
    ["rbxassetid://10926054144"] = {name = "Slug", prices = {["default"] = 2.1, ["Ride"] = 17.05, ["Neon"] = 6.56, ["Neon|Fly"] = 13125, ["Neon|Ride"] = 25.47, ["Neon|Fly|Ride"] = 133.42, ["Mega"] = 85.52, ["Mega|Ride"] = 98.98, ["Mega|Fly|Ride"] = 111.6}},
    ["rbxassetid://11571113906"] = {name = "Glacier Moth", prices = {["default"] = 145.66, ["Ride"] = 212.14, ["Fly|Ride"] = 263, ["Neon"] = 778.38, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 778.47, ["Mega|Fly|Ride"] = 3111.34}},
    ["rbxassetid://73641371341710"] = {name = "Ice Cube", prices = {["default"] = 2.1, ["Ride"] = 27.2, ["Neon"] = 8.38, ["Neon|Fly"] = 78.4, ["Neon|Ride"] = 28.25, ["Neon|Fly|Ride"] = 422.63, ["Mega"] = 77.41, ["Mega|Ride"] = 99.06, ["Mega|Fly|Ride"] = 179.42}},
    ["rbxassetid://13077767764"] = {name = "Eel", prices = {["default"] = 3.62, ["Fly"] = 408.19, ["Neon"] = 76.13, ["Neon|Ride"] = 313.38, ["Neon|Fly|Ride"] = 203.62, ["Mega"] = 195.57, ["Mega|Ride"] = 211.93, ["Mega|Fly|Ride"] = 330.75}},
    ["rbxassetid://134995672989153"] = {name = "Hammerhead Shark", prices = {["default"] = 2.1, ["Fly"] = 63.53, ["Ride"] = 23.63, ["Neon"] = 6.57, ["Neon|Ride"] = 49.88, ["Neon|Fly|Ride"] = 203.03, ["Mega"] = 91.88, ["Mega|Ride"] = 211.29, ["Mega|Fly|Ride"] = 383.52}},
    ["rbxassetid://15555939727"] = {name = "Snow Monkey", prices = {["default"] = 110.77, ["Fly"] = 354.9, ["Ride"] = 157.35, ["Fly|Ride"] = 416.07, ["Neon"] = 393.75, ["Neon|Ride"] = 406.88, ["Neon|Fly|Ride"] = 548.63, ["Mega"] = 1810.18, ["Mega|Ride"] = 1457.07, ["Mega|Fly|Ride"] = 1638.12}},
    ["rbxassetid://11758575992"] = {name = "Water Rabbit", prices = {["default"] = 19.36, ["Ride"] = 53.85, ["Fly|Ride"] = 530.23, ["Neon"] = 116.71, ["Neon|Fly"] = 156.79, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 459.38, ["Mega|Ride"] = 668.42, ["Mega|Fly|Ride"] = 553.88}},
    ["rbxassetid://90987982535884"] = {name = "Great Pyrenees", prices = {["default"] = 17.67, ["Ride"] = 24.94, ["Neon"] = 103.09, ["Neon|Ride"] = 160.13, ["Neon|Fly|Ride"] = 153.28, ["Mega"] = 393.73, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 431.82}},
    ["rbxassetid://84560154336174"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Fly"] = 18.38, ["Ride"] = 31.26, ["Neon"] = 2.63, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 34.38, ["Mega"] = 26.19, ["Mega|Ride"] = 74.73, ["Mega|Fly|Ride"] = 169.68}},
    ["rbxassetid://4506847061"] = {name = "Reindeer", prices = {["default"] = 65.45, ["Fly"] = 91.88, ["Ride"] = 84.87, ["Fly|Ride"] = 144.38, ["Neon"] = 377.94, ["Neon|Fly"] = 426.32, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 339.41, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://98687388677942"] = {name = "Moonpine", prices = {["default"] = 2.05, ["Ride"] = 19.31, ["Neon"] = 3.62, ["Neon|Fly|Ride"] = 588, ["Mega"] = 60.88}},
    ["rbxassetid://11109032702"] = {name = "Green Amazon", prices = {["default"] = 15.79, ["Fly"] = 140.05, ["Ride"] = 20.98, ["Fly|Ride"] = 81.48, ["Neon"] = 45.75, ["Neon|Ride"] = 57.28, ["Neon|Fly|Ride"] = 248.18, ["Mega"] = 367.5, ["Mega|Ride"] = 339.35, ["Mega|Fly|Ride"] = 366.94}},
    ["rbxassetid://3743730108"] = {name = "Black Panther", prices = {["default"] = 39.19, ["Ride"] = 76.11, ["Fly|Ride"] = 141.72, ["Neon"] = 225.58, ["Neon|Ride"] = 250.89, ["Neon|Fly|Ride"] = 302.13, ["Mega"] = 840, ["Mega|Ride"] = 1015.91, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://3181727398"] = {name = "Chocolate Labrador", prices = {["default"] = 2.1, ["Fly"] = 13.02, ["Ride"] = 14.3, ["Fly|Ride"] = 47.16, ["Neon"] = 2.1, ["Neon|Fly"] = 15.86, ["Neon|Ride"] = 12.74, ["Neon|Fly|Ride"] = 28.41, ["Mega"] = 18.34, ["Mega|Fly"] = 35.81, ["Mega|Ride"] = 31.4, ["Mega|Fly|Ride"] = 68.25}},
    ["rbxassetid://134636987874448"] = {name = "Nebula Snake", prices = {["default"] = 2.1, ["Ride"] = 24.94, ["Fly|Ride"] = 98.65, ["Neon"] = 23, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 110.88, ["Mega"] = 210, ["Mega|Ride"] = 142.12, ["Mega|Fly|Ride"] = 414.65}},
    ["rbxassetid://13104122150"] = {name = "Hippo", prices = {["default"] = 13.42, ["Ride"] = 43.3, ["Fly|Ride"] = 71.07, ["Neon"] = 74.8, ["Neon|Ride"] = 93.11, ["Neon|Fly|Ride"] = 618.18, ["Mega"] = 533.3, ["Mega|Ride"] = 513.75, ["Mega|Fly|Ride"] = 628.69}},
    ["rbxassetid://103821295208934"] = {name = "Black Rhino", prices = {["default"] = 2, ["Ride"] = 15.89, ["Fly|Ride"] = 212.1, ["Neon"] = 2.5, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 142.12, ["Mega"] = 18.38, ["Mega|Ride"] = 25.47, ["Mega|Fly|Ride"] = 377.35}},
    ["rbxassetid://14782580070"] = {name = "Undead Elk", prices = {["default"] = 3.66, ["Fly"] = 210, ["Ride"] = 27.35, ["Fly|Ride"] = 46.68, ["Neon"] = 16.79, ["Neon|Ride"] = 68.25, ["Neon|Fly|Ride"] = 239.03, ["Mega"] = 566.29, ["Mega|Fly"] = 787.5, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 416.95}},
    ["rbxassetid://8566683782"] = {name = "Giant Blue Scarab", prices = {["default"] = 9.18, ["Fly"] = 42, ["Ride"] = 18.38, ["Fly|Ride"] = 59.07, ["Neon"] = 112.22, ["Neon|Ride"] = 78.37, ["Neon|Fly|Ride"] = 283.16, ["Mega"] = 312.42, ["Mega|Fly|Ride"] = 367.23}},
    ["rbxassetid://14850232913"] = {name = "Cute-A-Cabra", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 28.87, ["Neon|Fly"] = 699.57, ["Neon|Ride"] = 39.25, ["Mega"] = 238.61, ["Mega|Ride"] = 231, ["Mega|Fly|Ride"] = 247.62}},
    ["rbxassetid://15508248825"] = {name = "Eggnog Dog", prices = {["default"] = 15.11, ["Fly"] = 2121.15, ["Neon"] = 123.38, ["Neon|Ride"] = 209.18, ["Neon|Fly|Ride"] = 283.16, ["Mega"] = 341.25, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 467.35}},
    ["rbxassetid://17822797244"] = {name = "Orange Betta Fish", prices = {["default"] = 2.1, ["Fly"] = 32.82, ["Ride"] = 22.18, ["Fly|Ride"] = 126.34, ["Neon"] = 5.9, ["Neon|Ride"] = 39.38, ["Mega"] = 157.49, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 241.5, ["Mega|Fly|Ride"] = 221.08}},
    ["rbxassetid://9922274393"] = {name = "Retired Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://103431939950304"] = {name = "Pink Dog", prices = {["default"] = 2.1, ["Ride"] = 39.38, ["Neon"] = 3.29, ["Neon|Ride"] = 25.1, ["Mega"] = 22.29, ["Mega|Ride"] = 124.25, ["Mega|Fly|Ride"] = 283.16}},
    ["rbxassetid://15227882502"] = {name = "Christmas Future Egg", prices = {["default"] = 31.29}},
    ["rbxassetid://12597276740"] = {name = "Red Sand Dollar", prices = {["default"] = 29.98, ["Fly"] = 102.38, ["Ride"] = 63.21, ["Fly|Ride"] = 109.26, ["Neon"] = 212.1, ["Neon|Ride"] = 283.19, ["Neon|Fly|Ride"] = 1060.58, ["Mega|Ride"] = 1131.51, ["Mega|Fly|Ride"] = 763.53}},
    ["rbxassetid://136447612467002"] = {name = "Glyptodon Ducky", prices = {["default"] = 2.1, ["Fly|Ride"] = 140.59, ["Neon"] = 2.1, ["Mega"] = 23.3, ["Mega|Ride"] = 105.08, ["Mega|Fly|Ride"] = 184.53}},
    ["rbxassetid://101033810950061"] = {name = "Sea Slug", prices = {["default"] = 498.65, ["Ride"] = 655.37, ["Fly|Ride"] = 621.22, ["Neon"] = 4241.76, ["Neon|Ride"] = 2333.26, ["Neon|Fly|Ride"] = 1968.75, ["Mega"] = 16967.03, ["Mega|Fly|Ride"] = 5783.65}},
    ["rbxassetid://14353536658"] = {name = "Birthday Butterfly 2023", prices = {["default"] = 3.7, ["Fly"] = 26.24, ["Ride"] = 38.96, ["Fly|Ride"] = 57.28, ["Neon"] = 24.82, ["Neon|Ride"] = 98.22, ["Neon|Fly|Ride"] = 566.29, ["Mega|Fly|Ride"] = 525.18}},
    ["rbxassetid://9938967851"] = {name = "Tan Chow-Chow", prices = {["default"] = 2.1, ["Fly"] = 91.88, ["Ride"] = 15.75, ["Fly|Ride"] = 61.52, ["Neon"] = 28.35, ["Neon|Ride"] = 30.78, ["Neon|Fly|Ride"] = 72.19, ["Mega"] = 277.81, ["Mega|Ride"] = 155.19, ["Mega|Fly|Ride"] = 248.7}},
    ["rbxassetid://14448124117"] = {name = "Chipmunk", prices = {["default"] = 16.54, ["Ride"] = 65.54, ["Fly|Ride"] = 106.32, ["Neon"] = 63.84, ["Neon|Ride"] = 110.32, ["Mega"] = 817.61, ["Mega|Ride"] = 497.44, ["Mega|Fly|Ride"] = 674.46}},
    ["rbxassetid://13104108894"] = {name = "Lammergeier", prices = {["default"] = 2.1, ["Fly"] = 45.94, ["Ride"] = 31.5, ["Fly|Ride"] = 110, ["Neon"] = 39.37, ["Mega"] = 283.16, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 708.75}},
    ["rbxassetid://14446659851"] = {name = "Raccoon", prices = {["default"] = 7.87, ["Ride"] = 69.4, ["Fly|Ride"] = 157.5, ["Neon"] = 73.45, ["Neon|Ride"] = 115.9, ["Neon|Fly|Ride"] = 350.44, ["Mega"] = 318.09, ["Mega|Ride"] = 275.63, ["Mega|Fly|Ride"] = 490.23}},
    ["rbxassetid://84477079324217"] = {name = "Peachick", prices = {["default"] = 3.75, ["Fly"] = 105, ["Ride"] = 19.69, ["Neon"] = 27.44, ["Neon|Ride"] = 56.81, ["Neon|Fly|Ride"] = 187.23, ["Mega"] = 168, ["Mega|Fly"] = 489.95, ["Mega|Ride"] = 318.15, ["Mega|Fly|Ride"] = 367.86}},
    ["rbxassetid://9718162456"] = {name = "Donkey", prices = {["default"] = 2.05, ["Fly"] = 28.65, ["Ride"] = 17.07, ["Fly|Ride"] = 76.37, ["Neon"] = 2.1, ["Neon|Fly"] = 41.99, ["Neon|Ride"] = 21.08, ["Neon|Fly|Ride"] = 59.76, ["Mega"] = 14.84, ["Mega|Fly"] = 63.19, ["Mega|Ride"] = 31.5, ["Mega|Fly|Ride"] = 94.5}},
    ["rbxassetid://93800993117604"] = {name = "Love Bird", prices = {["default"] = 7.44, ["Ride"] = 39.19, ["Fly|Ride"] = 157.94, ["Neon"] = 52.49, ["Neon|Fly"] = 390.85, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 99.6, ["Mega|Ride"] = 142.76, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://13665143675"] = {name = "Lion Cub", prices = {["default"] = 225.65, ["Ride"] = 278.91, ["Fly|Ride"] = 308.44, ["Neon"] = 1272.54, ["Neon|Ride"] = 1115.63, ["Neon|Fly|Ride"] = 1181.25, ["Mega"] = 4680.31, ["Mega|Fly|Ride"] = 3675}},
    ["rbxassetid://13883284001"] = {name = "Ice Cream Hermit Crab", prices = {["default"] = 74.44, ["Ride"] = 57.75, ["Fly|Ride"] = 7776.21, ["Neon"] = 382.6, ["Neon|Ride"] = 424.24, ["Neon|Fly|Ride"] = 524.99, ["Mega"] = 4241.76, ["Mega|Ride"] = 1696.72, ["Mega|Fly|Ride"] = 1608.8}},
    ["rbxassetid://8938701212"] = {name = "Woodpecker", prices = {["default"] = 2.1, ["Fly"] = 28.25, ["Ride"] = 21, ["Fly|Ride"] = 35.36, ["Neon"] = 3.99, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 63.14, ["Mega"] = 78.41, ["Mega|Fly"] = 211.04, ["Mega|Ride"] = 91.69, ["Mega|Fly|Ride"] = 154.66}},
    ["rbxassetid://4800190034"] = {name = "Toucan", prices = {["default"] = 2.1, ["Fly"] = 18.79, ["Ride"] = 13.11, ["Fly|Ride"] = 26.17, ["Neon"] = 4.82, ["Neon|Fly"] = 30.43, ["Neon|Ride"] = 17.48, ["Neon|Fly|Ride"] = 39.34, ["Mega"] = 49.3, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 93.19, ["Mega|Fly|Ride"] = 129.94}},
    ["rbxassetid://15886122789"] = {name = "Deathstalker Scorpion", prices = {["default"] = 2.5, ["Ride"] = 18.83, ["Fly|Ride"] = 98.44, ["Neon"] = 13.12, ["Neon|Fly|Ride"] = 212.1, ["Mega"] = 131.25}},
    ["rbxassetid://12139402705"] = {name = "Sheeeeep", prices = {["default"] = 225.65, ["Fly"] = 468.13, ["Ride"] = 257.25, ["Fly|Ride"] = 249.38, ["Neon"] = 2185.6, ["Neon|Ride"] = 1076.25, ["Neon|Fly|Ride"] = 1378.13, ["Mega|Ride"] = 8483.52, ["Mega|Fly|Ride"] = 4185.57}},
    ["rbxassetid://7126720389"] = {name = "Hydra", prices = {["default"] = 2.1, ["Fly"] = 16.68, ["Ride"] = 14.48, ["Fly|Ride"] = 36.66, ["Neon"] = 15.65, ["Neon|Fly"] = 156.79, ["Neon|Ride"] = 32.61, ["Neon|Fly|Ride"] = 52.41, ["Mega"] = 263.93, ["Mega|Ride"] = 198.32, ["Mega|Fly|Ride"] = 176.05}},
    ["rbxassetid://17662289865"] = {name = "Punk Pony", prices = {["default"] = 2.1, ["Ride"] = 39.38, ["Fly|Ride"] = 212.1, ["Neon"] = 11.81, ["Neon|Ride"] = 71.07, ["Neon|Fly|Ride"] = 226.97, ["Mega"] = 197.39, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 328.79}},
    ["rbxassetid://84009422958505"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Ride"] = 15.92, ["Neon"] = 3.14, ["Neon|Ride"] = 26.52, ["Neon|Fly|Ride"] = 142.12, ["Mega"] = 63.65, ["Mega|Ride"] = 93.19}},
    ["rbxassetid://9473352533"] = {name = "Space Whale", prices = {["default"] = 10.39, ["Fly"] = 54.6, ["Ride"] = 17.97, ["Fly|Ride"] = 59.07, ["Neon"] = 49.88, ["Neon|Ride"] = 74.65, ["Neon|Fly|Ride"] = 219.44, ["Mega"] = 511.88, ["Mega|Ride"] = 501.38, ["Mega|Fly|Ride"] = 553.25}},
    ["rbxassetid://71528203783155"] = {name = "Pupcake", prices = {["default"] = 43.29, ["Fly"] = 75.32, ["Ride"] = 71.64, ["Fly|Ride"] = 157.5, ["Neon"] = 103.59, ["Neon|Fly"] = 144.23, ["Neon|Ride"] = 142.13, ["Neon|Fly|Ride"] = 279.57, ["Mega"] = 486.3, ["Mega|Fly"] = 2226.94, ["Mega|Ride"] = 327.8, ["Mega|Fly|Ride"] = 413.44}},
    ["rbxassetid://4440867010"] = {name = "Drake", prices = {["default"] = 22.2, ["Fly"] = 35.89, ["Ride"] = 39.8, ["Fly|Ride"] = 58.91, ["Neon"] = 89.14, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 133.76, ["Neon|Fly|Ride"] = 219.19, ["Mega|Ride"] = 783.12, ["Mega|Fly|Ride"] = 598.5}},
    ["rbxassetid://9708962205"] = {name = "Parakeet", prices = {["default"] = 2, ["Fly"] = 8.81, ["Ride"] = 12.44, ["Fly|Ride"] = 29.98, ["Neon"] = 2.1, ["Neon|Fly"] = 14.69, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 48.35, ["Mega"] = 15.7, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 77.44}},
    ["rbxassetid://4883302468"] = {name = "Shrew", prices = {["default"] = 170.63, ["Fly"] = 236.25, ["Ride"] = 204.75, ["Fly|Ride"] = 248.07, ["Neon"] = 853.13, ["Neon|Ride"] = 912.87, ["Neon|Fly|Ride"] = 1052.63, ["Mega|Fly|Ride"] = 3287.38}},
    ["rbxassetid://11507151679"] = {name = "Irish Elk", prices = {["default"] = 10.9, ["Fly"] = 65.63, ["Ride"] = 42, ["Neon"] = 98.43, ["Neon|Ride"] = 140.01, ["Mega"] = 381.77, ["Mega|Ride"] = 314.99, ["Mega|Fly|Ride"] = 311.07}},
    ["rbxassetid://17163957321"] = {name = "Blue Jay", prices = {["default"] = 2.1, ["Ride"] = 15.73, ["Fly|Ride"] = 59.07, ["Neon"] = 3.94, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 61.68, ["Mega|Fly"] = 111.57, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 260.65}},
    ["rbxassetid://8705079225"] = {name = "Abyssinian Cat", prices = {["default"] = 2.1, ["Fly"] = 142.13, ["Ride"] = 28.3, ["Fly|Ride"] = 42.42, ["Neon"] = 2.1, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 96.5, ["Mega"] = 16.96, ["Mega|Fly"] = 138.93, ["Mega|Ride"] = 38.06, ["Mega|Fly|Ride"] = 108.83}},
    ["rbxassetid://17059483392"] = {name = "Velociraptor", prices = {["default"] = 2.1, ["Fly"] = 19.1, ["Ride"] = 20.41, ["Fly|Ride"] = 142.12, ["Neon"] = 15.81, ["Neon|Ride"] = 52.49, ["Neon|Fly|Ride"] = 141.72, ["Mega"] = 110.19, ["Mega|Ride"] = 122.14, ["Mega|Fly|Ride"] = 456.35}},
    ["rbxassetid://16548686870"] = {name = "Hamster", prices = {["default"] = 7.74, ["Fly"] = 30.15, ["Ride"] = 22.3, ["Fly|Ride"] = 53.7, ["Neon"] = 42.24, ["Neon|Ride"] = 46.1, ["Neon|Fly|Ride"] = 122.07, ["Mega"] = 274.66, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 327.48}},
    ["rbxassetid://13883285383"] = {name = "Castle Hermit Crab", prices = {["default"] = 7.87, ["Ride"] = 39.38, ["Neon"] = 42.42, ["Neon|Fly|Ride"] = 105, ["Mega"] = 142.12, ["Mega|Ride"] = 211.04, ["Mega|Fly|Ride"] = 312.42}},
    ["rbxassetid://82240382561696"] = {name = "Cocoadile", prices = {["default"] = 2.1, ["Ride"] = 42.11, ["Fly|Ride"] = 57.28, ["Neon"] = 5.25, ["Neon|Ride"] = 24.42, ["Mega"] = 19.45, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 183.18}},
    ["rbxassetid://74702714943302"] = {name = "Grave Owl", prices = {["default"] = 6.56, ["Ride"] = 24.9, ["Fly|Ride"] = 95.45, ["Neon"] = 17.38, ["Neon|Fly"] = 102.38, ["Neon|Ride"] = 39.37, ["Neon|Fly|Ride"] = 116.91, ["Mega"] = 209.88, ["Mega|Ride"] = 126.2, ["Mega|Fly|Ride"] = 197.79}},
    ["rbxassetid://97556530589327"] = {name = "Bison", prices = {["default"] = 2.1, ["Ride"] = 31.5, ["Neon"] = 6.18, ["Neon|Ride"] = 70.46, ["Neon|Fly|Ride"] = 110.01, ["Mega"] = 24.57, ["Mega|Ride"] = 56.67, ["Mega|Fly|Ride"] = 615.9}},
    ["rbxassetid://11694855214"] = {name = "Shetland Pony Dark Brown", prices = {["default"] = 2.1, ["Fly"] = 40.05, ["Ride"] = 15.74, ["Fly|Ride"] = 68.45, ["Neon"] = 3.92, ["Neon|Ride"] = 17.03, ["Neon|Fly|Ride"] = 91.86, ["Mega"] = 56.44, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 195.57}},
    ["rbxassetid://14398823196"] = {name = "Alpaca", prices = {["default"] = 1050, ["Fly"] = 983.07, ["Ride"] = 997.5, ["Fly|Ride"] = 1365.87, ["Neon"] = 4680.05, ["Neon|Fly|Ride"] = 4241.76, ["Mega|Fly|Ride"] = 13572.86}},
    ["rbxassetid://5721843716"] = {name = "Pterodactyl", prices = {["default"] = 2, ["Fly"] = 14.86, ["Ride"] = 13, ["Fly|Ride"] = 36.75, ["Neon"] = 12.6, ["Neon|Ride"] = 28.39, ["Neon|Fly|Ride"] = 92.66, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://82057257613990"] = {name = "Unicorn Ducky", prices = {["default"] = 2.1, ["Ride"] = 21.05, ["Neon"] = 5.23, ["Neon|Ride"] = 33.95, ["Neon|Fly|Ride"] = 341.25, ["Mega"] = 27.2, ["Mega|Ride"] = 87.94, ["Mega|Fly|Ride"] = 207.17}},
    ["rbxassetid://4708551366"] = {name = "Frog", prices = {["default"] = 9.9, ["Fly"] = 23.63, ["Ride"] = 21.06, ["Fly|Ride"] = 51.06, ["Neon"] = 35.79, ["Neon|Fly"] = 46.81, ["Neon|Ride"] = 39.34, ["Neon|Fly|Ride"] = 78.66, ["Mega"] = 424.19, ["Mega|Ride"] = 283.16, ["Mega|Fly|Ride"] = 304.26}},
    ["rbxassetid://4800189682"] = {name = "Starfish", prices = {["default"] = 2.1, ["Fly"] = 24.93, ["Ride"] = 13.13, ["Fly|Ride"] = 26.25, ["Neon"] = 3.92, ["Neon|Fly"] = 41.51, ["Neon|Ride"] = 22.37, ["Neon|Fly|Ride"] = 56.44, ["Mega"] = 35.6, ["Mega|Ride"] = 99.65, ["Mega|Fly|Ride"] = 170.63}},
    ["rbxassetid://16736753854"] = {name = "Candy Cane Snail", prices = {["default"] = 48.47, ["Ride"] = 46.81, ["Neon"] = 105, ["Neon|Ride"] = 338.63, ["Mega"] = 769.13, ["Mega|Ride"] = 932.14, ["Mega|Fly|Ride"] = 990.46}},
    ["rbxassetid://10393730410"] = {name = "Orca", prices = {["default"] = 2, ["Fly"] = 21.23, ["Ride"] = 19.69, ["Fly|Ride"] = 62.87, ["Neon"] = 4.61, ["Neon|Ride"] = 27.19, ["Mega"] = 55.99, ["Mega|Ride"] = 79.74, ["Mega|Fly|Ride"] = 202.56}},
    ["rbxassetid://111642509798043"] = {name = "Toxic Kaijunior", prices = {["default"] = 2.1, ["Fly"] = 73.41, ["Ride"] = 18.16, ["Fly|Ride"] = 65.63, ["Neon"] = 9.34, ["Neon|Fly"] = 148.47, ["Neon|Ride"] = 28.11, ["Neon|Fly|Ride"] = 134.7, ["Mega"] = 163.32, ["Mega|Ride"] = 184.54, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://14146181621"] = {name = "Tawny Frogmouth", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 142.12, ["Fly|Ride"] = 65.58, ["Neon"] = 9.19, ["Neon|Fly"] = 63.19, ["Mega"] = 110.78}},
    ["rbxassetid://9474010501"] = {name = "Ribbon Seal", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 20.19, ["Neon"] = 2.1, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 90.46, ["Mega"] = 32.64, ["Mega|Fly"] = 108.94, ["Mega|Ride"] = 70.29, ["Mega|Fly|Ride"] = 159.57}},
    ["rbxassetid://6776872152"] = {name = "Red Squirrel", prices = {["default"] = 19.69, ["Fly"] = 22.32, ["Ride"] = 16.83, ["Fly|Ride"] = 38.06, ["Neon|Ride"] = 125.22, ["Neon|Fly|Ride"] = 158.81, ["Mega|Ride"] = 524.93, ["Mega|Fly|Ride"] = 373.06}},
    ["rbxassetid://84140820920420"] = {name = "Siamese Cat", prices = {["default"] = 748.13, ["Ride"] = 721.88, ["Fly|Ride"] = 759.94, ["Neon"] = 1904.89, ["Neon|Ride"] = 1909.03, ["Neon|Fly|Ride"] = 1901.23, ["Mega|Fly|Ride"] = 4790.63}},
    ["rbxassetid://3181727773"] = {name = "Bunny", prices = {["default"] = 2.1, ["Fly"] = 21.17, ["Ride"] = 12.71, ["Fly|Ride"] = 28.25, ["Neon"] = 3.92, ["Neon|Fly"] = 28.23, ["Neon|Ride"] = 16.98, ["Neon|Fly|Ride"] = 62.98, ["Mega"] = 28.65, ["Mega|Ride"] = 50.93, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://17120012859"] = {name = "Praying Mantis", prices = {["default"] = 5.34, ["Fly"] = 19.69, ["Ride"] = 38.63, ["Fly|Ride"] = 116.82, ["Neon"] = 38.06, ["Neon|Ride"] = 125.99, ["Neon|Fly|Ride"] = 173.95, ["Mega"] = 157.5, ["Mega|Ride"] = 261.01, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://4440866528"] = {name = "Turkey", prices = {["default"] = 52.5, ["Fly"] = 142.13, ["Ride"] = 64.6, ["Fly|Ride"] = 142.12, ["Neon"] = 487.54, ["Neon|Ride"] = 358.77, ["Neon|Fly|Ride"] = 451.26, ["Mega"] = 2964.97, ["Mega|Fly|Ride"] = 1484.63}},
    ["rbxassetid://9287841987"] = {name = "Black Springer Spaniel", prices = {["default"] = 32.81, ["Ride"] = 56.86, ["Fly|Ride"] = 106.07, ["Neon"] = 137.87, ["Neon|Ride"] = 177.19, ["Neon|Fly|Ride"] = 848.47, ["Mega"] = 847.3, ["Mega|Ride"] = 741.26, ["Mega|Fly|Ride"] = 847.3}},
    ["rbxassetid://87613898139280"] = {name = "Ranger Beaver", prices = {["default"] = 10.48, ["Ride"] = 41.91, ["Fly|Ride"] = 212.1, ["Neon"] = 78.68, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 210.77, ["Mega"] = 421.26, ["Mega|Ride"] = 419.9, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://88389663444803"] = {name = "Mirai Moth", prices = {["default"] = 24.81, ["Fly"] = 113.49, ["Ride"] = 108.98, ["Neon"] = 100.64, ["Neon|Ride"] = 359.24, ["Neon|Fly|Ride"] = 468.07, ["Mega"] = 307.79, ["Mega|Ride"] = 463.24, ["Mega|Fly|Ride"] = 534.85}},
    ["rbxassetid://128469688002747"] = {name = "Moonlight Moth", prices = {["default"] = 22.31, ["Ride"] = 65.58, ["Neon"] = 164.83, ["Neon|Ride"] = 318.19, ["Neon|Fly|Ride"] = 525, ["Mega"] = 656.15, ["Mega|Ride"] = 498.75, ["Mega|Fly|Ride"] = 740.53}},
    ["rbxassetid://13936753561"] = {name = "Dylan", prices = {["default"] = 13.13}},
    ["rbxassetid://10606175827"] = {name = "Koi Carp", prices = {["default"] = 4.34, ["Ride"] = 27.44, ["Neon"] = 53.13, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 36.05, ["Neon|Fly|Ride"] = 142.12, ["Mega"] = 226.95, ["Mega|Ride"] = 216.57, ["Mega|Fly|Ride"] = 237.54}},
    ["rbxassetid://84529929751558"] = {name = "Old King Coal", prices = {["default"] = 2.63, ["Ride"] = 96.93, ["Neon"] = 52.5, ["Mega"] = 367.19, ["Mega|Fly|Ride"] = 954.4}},
    ["rbxassetid://11706110842"] = {name = "Snowball Pet", prices = {["default"] = 32.52, ["Fly"] = 420.2, ["Ride"] = 52.43, ["Fly|Ride"] = 89.17, ["Neon"] = 220.59, ["Neon|Ride"] = 196.87, ["Neon|Fly|Ride"] = 318.15, ["Mega"] = 704.66, ["Mega|Ride"] = 590.63, ["Mega|Fly|Ride"] = 625.44}},
    ["rbxassetid://6404812664"] = {name = "Ladybug", prices = {["default"] = 3.92, ["Fly"] = 14.42, ["Ride"] = 16.31, ["Fly|Ride"] = 29.87, ["Neon"] = 19.19, ["Neon|Fly"] = 39.69, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 53.9, ["Mega"] = 328.13, ["Mega|Ride"] = 277.09, ["Mega|Fly|Ride"] = 223.1}},
    ["rbxassetid://95046891836017"] = {name = "Clover Cow", prices = {["default"] = 10.49, ["Ride"] = 21, ["Fly|Ride"] = 83.94, ["Neon"] = 15.74, ["Neon|Fly"] = 2340.03, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 99.71, ["Mega"] = 104.81, ["Mega|Fly"] = 301.45, ["Mega|Ride"] = 171.05, ["Mega|Fly|Ride"] = 252.2}},
    ["rbxassetid://123759251940984"] = {name = "Oakee Knight", prices = {["default"] = 2.1, ["Neon"] = 3.93, ["Neon|Ride"] = 200.1, ["Mega"] = 59.07, ["Mega|Ride"] = 96.6}},
    ["rbxassetid://9287842106"] = {name = "Brown Springer Spaniel", prices = {["default"] = 31.44, ["Fly"] = 84.87, ["Ride"] = 40.69, ["Fly|Ride"] = 79.56, ["Neon"] = 112.65, ["Neon|Ride"] = 189.86, ["Neon|Fly|Ride"] = 211.07, ["Mega"] = 848.36, ["Mega|Ride"] = 719.62, ["Mega|Fly|Ride"] = 628.68}},
    ["rbxassetid://83890934284839"] = {name = "Zeopod", prices = {["default"] = 2.1, ["Ride"] = 31.49, ["Neon"] = 6.57, ["Neon|Fly"] = 145.69, ["Neon|Fly|Ride"] = 142.12, ["Mega"] = 98.44}},
    ["rbxassetid://107096792267421"] = {name = "General Sheepdog", prices = {["default"] = 4.97, ["Ride"] = 218.8, ["Neon"] = 52.5, ["Neon|Ride"] = 144.38, ["Neon|Fly|Ride"] = 296.97, ["Mega"] = 223.13, ["Mega|Ride"] = 396.62, ["Mega|Fly|Ride"] = 911.5}},
    ["rbxassetid://5721844511"] = {name = "Woolly Mammoth", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 13.13, ["Fly|Ride"] = 66.82, ["Neon"] = 7.86, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 99.7, ["Mega|Ride"] = 164.73, ["Mega|Fly|Ride"] = 235.44}},
    ["rbxassetid://8143039445"] = {name = "Summer Walrus", prices = {["default"] = 3.92, ["Fly"] = 52.5, ["Ride"] = 23.5, ["Neon"] = 26.25, ["Neon|Ride"] = 127.28, ["Mega"] = 312.42, ["Mega|Ride"] = 421.42, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://136696735147963"] = {name = "Chilling Spider", prices = {["default"] = 3.62, ["Ride"] = 78.4, ["Neon"] = 24.2, ["Neon|Ride"] = 110.01, ["Neon|Fly|Ride"] = 212.1, ["Mega"] = 196.88, ["Mega|Ride"] = 261.85, ["Mega|Fly|Ride"] = 317.08}},
    ["rbxassetid://133768672320906"] = {name = "Catte", prices = {["default"] = 22.98, ["Fly"] = 78.75, ["Ride"] = 71.65, ["Neon"] = 161.43, ["Neon|Ride"] = 262.5, ["Mega"] = 771.75, ["Mega|Ride"] = 1032.88, ["Mega|Fly|Ride"] = 866.25}},
    ["rbxassetid://12139319231"] = {name = "Feesh", prices = {["default"] = 13.86, ["Ride"] = 50.72, ["Neon"] = 110.82, ["Neon|Ride"] = 187.23, ["Mega"] = 322.14, ["Mega|Ride"] = 249.38}},
    ["rbxassetid://13685039170"] = {name = "Lobster", prices = {["default"] = 7.86, ["Ride"] = 105, ["Neon"] = 74.05, ["Neon|Ride"] = 393.75, ["Mega"] = 431.82, ["Mega|Ride"] = 453.89, ["Mega|Fly|Ride"] = 1696.72}},
    ["rbxassetid://87668315398037"] = {name = "Mecha R4BBIT", prices = {["default"] = 13.69, ["Ride"] = 105, ["Fly|Ride"] = 262.5, ["Neon"] = 59.07, ["Neon|Ride"] = 282.19, ["Mega"] = 501.14, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 617.18}},
    ["rbxassetid://120262676323297"] = {name = "Kelp Hunter", prices = {["default"] = 3.81, ["Neon"] = 41.26, ["Mega"] = 301.9}},
    ["rbxassetid://12403864254"] = {name = "Gorilla", prices = {["default"] = 2.1, ["Fly"] = 23.89, ["Ride"] = 14.44, ["Fly|Ride"] = 62.99, ["Neon"] = 3.83, ["Neon|Fly"] = 52.5, ["Neon|Ride"] = 21.08, ["Neon|Fly|Ride"] = 59.07, ["Mega"] = 31.24, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 166.69}},
    ["rbxassetid://124908510040897"] = {name = "Mistletroll", prices = {["default"] = 6.55, ["Ride"] = 44.63, ["Neon"] = 21.08, ["Neon|Fly"] = 468.02, ["Neon|Ride"] = 28.46, ["Neon|Fly|Ride"] = 164.07, ["Mega"] = 156.8, ["Mega|Ride"] = 234.04, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://11189235896"] = {name = "Persian Cat", prices = {["default"] = 2.1, ["Fly"] = 28.3, ["Ride"] = 17.07, ["Fly|Ride"] = 44.56, ["Neon"] = 4.23, ["Neon|Fly"] = 32.89, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 39.37, ["Mega|Ride"] = 73.5, ["Mega|Fly|Ride"] = 142.12}},
    ["rbxassetid://14457148635"] = {name = "Magma Snail", prices = {["default"] = 2.1, ["Fly"] = 59.07, ["Ride"] = 23.08, ["Fly|Ride"] = 118.13, ["Neon"] = 17.07, ["Neon|Ride"] = 87.76, ["Neon|Fly|Ride"] = 263, ["Mega"] = 453.97, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://11694853423"] = {name = "Shetland Pony White", prices = {["default"] = 3.92, ["Ride"] = 19.59, ["Fly|Ride"] = 142.12, ["Neon"] = 33.92, ["Neon|Ride"] = 134.71, ["Mega"] = 424.19, ["Mega|Fly|Ride"] = 936.08}},
    ["rbxassetid://4621220568"] = {name = "Rat", prices = {["default"] = 3.42, ["Fly"] = 14, ["Ride"] = 22.31, ["Fly|Ride"] = 52.65, ["Neon"] = 20.96, ["Neon|Fly"] = 105.69, ["Neon|Ride"] = 30.86, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 185.07, ["Mega|Ride"] = 239.68, ["Mega|Fly|Ride"] = 274.58}},
    ["rbxassetid://8938702150"] = {name = "Pine Marten", prices = {["default"] = 2.1, ["Fly"] = 33.71, ["Ride"] = 18.27, ["Fly|Ride"] = 59.47, ["Neon"] = 19.69, ["Neon|Ride"] = 466.9, ["Mega"] = 166.5, ["Mega|Fly|Ride"] = 495.24}},
    ["rbxassetid://120359009390464"] = {name = "Turtle Doves", prices = {["default"] = 2.1, ["Fly"] = 131.25, ["Ride"] = 54.71, ["Fly|Ride"] = 71.07, ["Neon"] = 15.64, ["Neon|Fly"] = 41.97, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 201.49, ["Mega"] = 105, ["Mega|Ride"] = 283.16, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://71032455578324"] = {name = "Chihuahua", prices = {["default"] = 7.88, ["Ride"] = 52.5, ["Fly|Ride"] = 71.07, ["Neon"] = 56.44, ["Neon|Ride"] = 126, ["Neon|Fly|Ride"] = 421.11, ["Mega"] = 234.04, ["Mega|Ride"] = 328.13, ["Mega|Fly|Ride"] = 505.32}},
    ["rbxassetid://11505487641"] = {name = "Ram", prices = {["default"] = 52.5, ["Fly"] = 99.71, ["Ride"] = 84.96, ["Fly|Ride"] = 195.57, ["Neon"] = 231.37, ["Neon|Ride"] = 217.88, ["Neon|Fly|Ride"] = 367.5, ["Mega"] = 1058.33, ["Mega|Ride"] = 1050, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://117821626163847"] = {name = "Chanekeh", prices = {["default"] = 2.1, ["Ride"] = 19.92, ["Neon"] = 2.1, ["Neon|Ride"] = 28.65, ["Mega"] = 23.55, ["Mega|Ride"] = 50.19, ["Mega|Fly|Ride"] = 99.75}},
    ["rbxassetid://14266737982"] = {name = "Cassowary", prices = {["default"] = 6.56, ["Ride"] = 131.25, ["Neon"] = 54.55, ["Mega"] = 312.38, ["Mega|Ride"] = 354.2, ["Mega|Fly|Ride"] = 707.33}},
    ["rbxassetid://13693650831"] = {name = "Leopard Shark", prices = {["default"] = 38.49, ["Ride"] = 109.73, ["Neon"] = 196.88, ["Neon|Ride"] = 209.99, ["Neon|Fly|Ride"] = 623.62, ["Mega|Ride"] = 1272.54, ["Mega|Fly|Ride"] = 1837.5}},
    ["rbxassetid://100909868233186"] = {name = "Kappakid", prices = {["default"] = 5.25, ["Fly"] = 190.32, ["Ride"] = 31.47, ["Fly|Ride"] = 126, ["Neon"] = 18.1, ["Neon|Ride"] = 60.38, ["Neon|Fly|Ride"] = 142.13, ["Mega"] = 99.7, ["Mega|Ride"] = 227.97, ["Mega|Fly|Ride"] = 312.85}},
    ["rbxassetid://127061844219486"] = {name = "Patchy Bear", prices = {["default"] = 2.1, ["Fly"] = 157.5, ["Ride"] = 14.44, ["Fly|Ride"] = 79.22, ["Neon"] = 4.65, ["Neon|Ride"] = 23.35, ["Mega"] = 14.07, ["Mega|Fly"] = 59.39, ["Mega|Ride"] = 45.85, ["Mega|Fly|Ride"] = 112.23}},
    ["rbxassetid://6998402749"] = {name = "Merhorse", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 20.83, ["Fly|Ride"] = 32.82, ["Neon"] = 6.55, ["Neon|Fly"] = 78.4, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 66.47, ["Mega"] = 137.81, ["Mega|Ride"] = 110, ["Mega|Fly|Ride"] = 210.41}},
    ["rbxassetid://3181727196"] = {name = "Beaver", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 17.05, ["Neon"] = 2.1, ["Neon|Fly"] = 78.4, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 32.81, ["Mega"] = 51.1, ["Mega|Ride"] = 69.55, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://10377935981"] = {name = "Badger", prices = {["default"] = 2.1, ["Ride"] = 15.63, ["Fly|Ride"] = 92.28, ["Neon"] = 3.91, ["Neon|Fly"] = 56.9, ["Neon|Ride"] = 23.35, ["Neon|Fly|Ride"] = 105.02, ["Mega"] = 33.87, ["Mega|Fly"] = 168, ["Mega|Ride"] = 49.86, ["Mega|Fly|Ride"] = 143.57}},
    ["rbxassetid://118143096743818"] = {name = "Granny Wolf", prices = {["default"] = 2, ["Ride"] = 19.69, ["Neon"] = 2.1, ["Neon|Ride"] = 42.45, ["Mega"] = 19.69, ["Mega|Ride"] = 98.84, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://18819382634"] = {name = "Singularity Beetle", prices = {["default"] = 6.38, ["Ride"] = 157.5, ["Fly|Ride"] = 360.56, ["Neon"] = 18.64, ["Neon|Fly"] = 142.13, ["Neon|Ride"] = 40.43, ["Neon|Fly|Ride"] = 636.35, ["Mega"] = 207.38, ["Mega|Ride"] = 234.04, ["Mega|Fly|Ride"] = 958.79}},
    ["rbxassetid://13664716167"] = {name = "Ostrich", prices = {["default"] = 5.58, ["Ride"] = 21, ["Fly|Ride"] = 84.84, ["Neon"] = 62.91, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 468.05, ["Mega|Ride"] = 566.29, ["Mega|Fly|Ride"] = 364.88}},
    ["rbxassetid://3710822879"] = {name = "Penguin", prices = {["default"] = 6.34, ["Fly"] = 19.69, ["Ride"] = 15.73, ["Fly|Ride"] = 40.69, ["Neon"] = 41.67, ["Neon|Fly"] = 105.77, ["Neon|Ride"] = 28.62, ["Neon|Fly|Ride"] = 65.63, ["Mega|Fly|Ride"] = 334.69}},
    ["rbxassetid://12778628745"] = {name = "Chef Gorilla", prices = {["default"] = 52.5, ["Fly|Ride"] = 196.87, ["Neon"] = 458.12, ["Neon|Ride"] = 530.3, ["Mega"] = 3120.6, ["Mega|Ride"] = 2014.84, ["Mega|Fly|Ride"] = 1669.15}},
    ["rbxassetid://138841259551372"] = {name = "Vermilion Butterfly", prices = {["default"] = 13.11, ["Ride"] = 42, ["Neon"] = 57.75, ["Neon|Fly"] = 127.26, ["Neon|Ride"] = 84.87, ["Mega"] = 607.03, ["Mega|Fly"] = 651.13, ["Mega|Ride"] = 575.54}},
    ["rbxassetid://3181727125"] = {name = "Snow Puma", prices = {["default"] = 2.1, ["Fly"] = 18.8, ["Ride"] = 13.09, ["Fly|Ride"] = 54.87, ["Neon"] = 2.63, ["Neon|Fly"] = 42.42, ["Neon|Ride"] = 15.89, ["Neon|Fly|Ride"] = 32.82, ["Mega|Ride"] = 78.41, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://3181728160"] = {name = "Shiba Inu", prices = {["default"] = 2.1, ["Fly"] = 15.42, ["Ride"] = 13.1, ["Fly|Ride"] = 45.85, ["Neon"] = 2.1, ["Neon|Fly"] = 15.92, ["Neon|Ride"] = 15.81, ["Neon|Fly|Ride"] = 39.29, ["Mega"] = 39.34, ["Mega|Ride"] = 54.51, ["Mega|Fly|Ride"] = 94.5}},
    ["rbxassetid://3261465893"] = {name = "Blue Dog", prices = {["default"] = 360.94, ["Ride"] = 393.32, ["Fly|Ride"] = 472.5, ["Neon|Fly|Ride"] = 1696.92, ["Mega|Fly|Ride"] = 8483.52}},
    ["rbxassetid://15504846154"] = {name = "Eggnog Hare", prices = {["default"] = 13.13, ["Ride"] = 137.82, ["Fly|Ride"] = 312.41, ["Neon"] = 58.36, ["Neon|Ride"] = 26.25, ["Mega"] = 501.67, ["Mega|Ride"] = 467.25, ["Mega|Fly|Ride"] = 1272.54}},
    ["rbxassetid://4708551244"] = {name = "Dingo", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 15.74, ["Fly|Ride"] = 52.47, ["Neon"] = 3.91, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 39.04, ["Mega"] = 34.92, ["Mega|Ride"] = 52.8, ["Mega|Fly|Ride"] = 78.28}},
    ["rbxassetid://140434791311540"] = {name = "French Bulldog", prices = {["default"] = 57.66, ["Ride"] = 84, ["Fly|Ride"] = 254.63, ["Neon"] = 155.33, ["Neon|Ride"] = 260.82, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 707.33, ["Mega|Ride"] = 656.25, ["Mega|Fly|Ride"] = 848.36}},
    ["rbxassetid://5067924710"] = {name = "Monkey", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 13.05, ["Fly|Ride"] = 48.13, ["Neon"] = 6.56, ["Neon|Fly"] = 69.57, ["Neon|Ride"] = 19.67, ["Neon|Fly|Ride"] = 52.49, ["Mega"] = 66.97, ["Mega|Fly"] = 141.82, ["Mega|Ride"] = 52.36, ["Mega|Fly|Ride"] = 104.9}},
    ["rbxassetid://73677246948616"] = {name = "Black Tiger", prices = {["default"] = 2.1, ["Ride"] = 35.35, ["Fly|Ride"] = 131.25, ["Neon"] = 2.1, ["Neon|Ride"] = 20.56, ["Neon|Fly|Ride"] = 278.8, ["Mega"] = 18.12, ["Mega|Fly"] = 57.28, ["Mega|Ride"] = 48.57, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://17662893972"] = {name = "Pretty Pony", prices = {["default"] = 31.49, ["Ride"] = 76.13, ["Neon"] = 140, ["Neon|Fly"] = 457.06, ["Neon|Ride"] = 203.44, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 459.37, ["Mega|Ride"] = 699.9, ["Mega|Fly|Ride"] = 601.29}},
    ["rbxassetid://16722908853"] = {name = "Dotted Eggy", prices = {["default"] = 2.1, ["Ride"] = 42.39, ["Neon"] = 6.02, ["Neon|Ride"] = 55.17, ["Mega"] = 60.2, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://3409443896"] = {name = "Wild Boar", prices = {["default"] = 30.01, ["Fly"] = 142.13, ["Ride"] = 69.49, ["Fly|Ride"] = 208.69, ["Neon"] = 186.65, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 301.88, ["Mega|Ride"] = 1696.72, ["Mega|Fly|Ride"] = 848.36}},
    ["rbxassetid://12432807176"] = {name = "Possum", prices = {["default"] = 2.1, ["Fly|Ride"] = 142.12, ["Neon"] = 19.51, ["Neon|Ride"] = 262.5, ["Mega"] = 210.47, ["Mega|Ride"] = 532.88, ["Mega|Fly|Ride"] = 394.42}},
    ["rbxassetid://94550121082603"] = {name = "Lionfish", prices = {["default"] = 2.1, ["Fly"] = 71.07, ["Ride"] = 18.94, ["Fly|Ride"] = 65.63, ["Neon"] = 4.65, ["Neon|Ride"] = 171.83, ["Neon|Fly|Ride"] = 406.88, ["Mega"] = 118.12, ["Mega|Ride"] = 569.63, ["Mega|Fly|Ride"] = 519.75}},
    ["rbxassetid://15096097714"] = {name = "Evil Rock", prices = {["default"] = 13.13, ["Fly"] = 57.28, ["Ride"] = 142.12, ["Fly|Ride"] = 280.96, ["Neon"] = 399.27, ["Mega"] = 2120.89, ["Mega|Ride"] = 2607.94, ["Mega|Fly|Ride"] = 1248.48}},
    ["rbxassetid://117664495619345"] = {name = "Fire Foal", prices = {["default"] = 2.1, ["Fly"] = 104.36, ["Ride"] = 99.7, ["Fly|Ride"] = 243.38, ["Neon"] = 6.29, ["Neon|Ride"] = 29.9, ["Neon|Fly|Ride"] = 98.43, ["Mega"] = 37.97, ["Mega|Ride"] = 73.5, ["Mega|Fly|Ride"] = 303.45}},
    ["rbxassetid://8938701683"] = {name = "Red Cardinal", prices = {["default"] = 2.1, ["Fly"] = 50.93, ["Ride"] = 20.86, ["Fly|Ride"] = 72.1, ["Neon"] = 6.33, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 212.97}},
    ["rbxassetid://12489700965"] = {name = "Tarsier", prices = {["default"] = 9.18, ["Ride"] = 52.5, ["Neon"] = 124.83, ["Neon|Ride"] = 120.75, ["Neon|Fly|Ride"] = 231, ["Mega"] = 406.03, ["Mega|Ride"] = 418.89, ["Mega|Fly|Ride"] = 465.94}},
    ["rbxassetid://11765322595"] = {name = "Gingerbread Reindeer", prices = {["default"] = 26.22, ["Fly"] = 78.73, ["Ride"] = 45.94, ["Fly|Ride"] = 133.61, ["Neon"] = 164.07, ["Neon|Ride"] = 170.61, ["Neon|Fly|Ride"] = 234.05, ["Mega"] = 501.3, ["Mega|Ride"] = 623.07, ["Mega|Fly|Ride"] = 613.73}},
    ["rbxassetid://16382424275"] = {name = "Nautilus", prices = {["default"] = 20.97, ["Fly"] = 44.48, ["Ride"] = 26.25, ["Fly|Ride"] = 40.6, ["Neon"] = 28.44, ["Neon|Ride"] = 99.43, ["Neon|Fly|Ride"] = 156.96, ["Mega"] = 393.75, ["Mega|Ride"] = 254.52, ["Mega|Fly|Ride"] = 280.87}},
    ["rbxassetid://93997399823425"] = {name = "Chocolate Dutch Guinea Pig", prices = {["default"] = 55.13, ["Fly"] = 118.13, ["Ride"] = 87.94, ["Fly|Ride"] = 249.38, ["Neon"] = 309.75, ["Neon|Fly"] = 487.39, ["Neon|Ride"] = 349.58, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 1023.75, ["Mega|Ride"] = 996.19, ["Mega|Fly|Ride"] = 1076.25}},
    ["rbxassetid://75866760046580"] = {name = "Skelebat", prices = {["default"] = 3.15, ["Ride"] = 23.61, ["Fly|Ride"] = 262.5, ["Neon"] = 36.06, ["Neon|Ride"] = 141.1, ["Neon|Fly|Ride"] = 316.05, ["Mega"] = 148.47, ["Mega|Ride"] = 154.55, ["Mega|Fly|Ride"] = 265.62}},
    ["rbxassetid://111661922676557"] = {name = "Momma Moose", prices = {["default"] = 4.38, ["Ride"] = 26.25, ["Fly|Ride"] = 118.13, ["Neon"] = 13.13, ["Neon|Ride"] = 53.7, ["Neon|Fly|Ride"] = 142.12, ["Mega"] = 120.58, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 218.82}},
    ["rbxassetid://17059860310"] = {name = "Elasmosaurus", prices = {["default"] = 7.88, ["Fly"] = 65.63, ["Ride"] = 28.88, ["Fly|Ride"] = 157.5, ["Neon"] = 137.82, ["Neon|Ride"] = 62.16, ["Neon|Fly|Ride"] = 163.06, ["Mega"] = 393.75, ["Mega|Ride"] = 311.95, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://10306934599"] = {name = "Camel", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 13, ["Fly|Ride"] = 25.41, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 11.82, ["Neon|Fly|Ride"] = 40.27, ["Mega"] = 11.44, ["Mega|Fly"] = 71.07, ["Mega|Ride"] = 31.49, ["Mega|Fly|Ride"] = 105.76}},
    ["rbxassetid://13104107016"] = {name = "Puffer Fish", prices = {["default"] = 61.6, ["Fly"] = 142.13, ["Ride"] = 78.15, ["Fly|Ride"] = 282.1, ["Neon"] = 309.22, ["Neon|Fly"] = 2404.03, ["Neon|Ride"] = 208.69, ["Neon|Fly|Ride"] = 525, ["Mega"] = 805.94, ["Mega|Ride"] = 813.73, ["Mega|Fly|Ride"] = 885.94}},
    ["rbxassetid://17183022910"] = {name = "Mole", prices = {["default"] = 2.1, ["Fly"] = 21.23, ["Ride"] = 15.78, ["Fly|Ride"] = 89.25, ["Neon"] = 2.56, ["Neon|Ride"] = 43.32, ["Mega"] = 71.07, ["Mega|Fly"] = 113.48, ["Mega|Ride"] = 57.96, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://5721844051"] = {name = "Stegosaurus", prices = {["default"] = 2, ["Fly"] = 28.23, ["Ride"] = 15.67, ["Fly|Ride"] = 63.65, ["Neon"] = 12.55, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 142.13, ["Mega"] = 169.68, ["Mega|Ride"] = 418.04, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://114921997566126"] = {name = "S'mores Raccoon", prices = {["default"] = 65.63, ["Fly"] = 163.35, ["Ride"] = 106.6, ["Fly|Ride"] = 153.97, ["Neon"] = 266.19, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 420, ["Mega"] = 840, ["Mega|Ride"] = 853.13, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://93038040448121"] = {name = "Nurse Shark", prices = {["default"] = 2.1, ["Ride"] = 27.43, ["Neon"] = 2.1, ["Neon|Ride"] = 1403.07, ["Mega"] = 32.24, ["Mega|Ride"] = 79.55, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://13936750528"] = {name = "River", prices = {["default"] = 10.84}},
    ["rbxassetid://103142927308458"] = {name = "Black-Footed Ferret", prices = {["default"] = 2.1, ["Ride"] = 28.87, ["Fly|Ride"] = 212.1, ["Neon"] = 3.92, ["Neon|Ride"] = 28.87, ["Neon|Fly|Ride"] = 126.92, ["Mega"] = 41.36, ["Mega|Fly"] = 103.69, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 200.82}},
    ["rbxassetid://3199974219"] = {name = "Pet Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13803784751"] = {name = "Happy Clam", prices = {["default"] = 105, ["Ride"] = 155.19, ["Fly|Ride"] = 184.53, ["Neon"] = 503.99, ["Neon|Ride"] = 566.36, ["Neon|Fly|Ride"] = 735, ["Mega"] = 2545.07, ["Mega|Ride"] = 2839.87, ["Mega|Fly|Ride"] = 2231.25}},
    ["rbxassetid://13665210525"] = {name = "Warthog", prices = {["default"] = 3.67, ["Ride"] = 21.08, ["Neon"] = 37.97, ["Neon|Ride"] = 61.69, ["Mega"] = 146.42, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 249.33}},
    ["rbxassetid://18515939072"] = {name = "Black Marlin", prices = {["default"] = 2.1, ["Neon"] = 3.93, ["Neon|Fly"] = 18.38, ["Neon|Ride"] = 26.23, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 32.78, ["Mega|Ride"] = 77.44, ["Mega|Fly|Ride"] = 263}},
    ["rbxassetid://16075008092"] = {name = "Fanghorn Tortoise", prices = {["default"] = 3.72, ["Fly"] = 131.25, ["Ride"] = 35.43, ["Neon"] = 24.86, ["Neon|Ride"] = 110.01, ["Neon|Fly|Ride"] = 154.88, ["Mega"] = 853.13, ["Mega|Ride"] = 253.46, ["Mega|Fly|Ride"] = 616.61}},
    ["rbxassetid://8566684181"] = {name = "Giant Black Scarab", prices = {["default"] = 9.08, ["Fly"] = 75.32, ["Ride"] = 23.09, ["Fly|Ride"] = 32.82, ["Neon"] = 63, ["Neon|Fly|Ride"] = 273.65, ["Mega"] = 246.54, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 564.38}},
    ["rbxassetid://118691035196137"] = {name = "Shiver Wolf", prices = {["default"] = 19.19, ["Ride"] = 65.63, ["Fly|Ride"] = 131.25, ["Neon"] = 91.86, ["Neon|Ride"] = 154.65, ["Neon|Fly|Ride"] = 267.52, ["Mega"] = 498.75, ["Mega|Ride"] = 414.33, ["Mega|Fly|Ride"] = 616.88}},
    ["rbxassetid://3743735223"] = {name = "Brown Bear", prices = {["default"] = 123.03, ["Fly"] = 228.33, ["Ride"] = 157.39, ["Fly|Ride"] = 157.5, ["Neon"] = 620.46, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 518.44, ["Mega|Fly|Ride"] = 2676.57}},
    ["rbxassetid://3934251801"] = {name = "Sloth", prices = {["default"] = 6.27, ["Fly"] = 14.43, ["Ride"] = 15.72, ["Fly|Ride"] = 22.44, ["Neon"] = 35.7, ["Neon|Ride"] = 26.17, ["Neon|Fly|Ride"] = 57.66, ["Mega|Ride"] = 410.41, ["Mega|Fly|Ride"] = 333.38}},
    ["rbxassetid://12139338880"] = {name = "Frogspawn", prices = {["default"] = 2.1, ["Ride"] = 21.23, ["Neon"] = 10.43, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 147.42, ["Mega|Ride"] = 114.58, ["Mega|Fly|Ride"] = 174.69}},
    ["rbxassetid://8070926551"] = {name = "Snow Leopard", prices = {["default"] = 13.13, ["Fly"] = 234.07, ["Ride"] = 53.81, ["Fly|Ride"] = 269.37, ["Neon"] = 93.03, ["Neon|Fly|Ride"] = 283.19, ["Mega"] = 434.44, ["Mega|Ride"] = 410.41, ["Mega|Fly|Ride"] = 848.36}},
    ["rbxassetid://76712147705770"] = {name = "Tuxedo Cat", prices = {["default"] = 31.39, ["Fly"] = 60.86, ["Ride"] = 26.25, ["Fly|Ride"] = 118.13, ["Neon"] = 113.48, ["Neon|Ride"] = 184.12, ["Neon|Fly|Ride"] = 317.13, ["Mega"] = 990.46, ["Mega|Fly"] = 990.46, ["Mega|Ride"] = 742.88, ["Mega|Fly|Ride"] = 880.69}},
    ["rbxassetid://15685468962"] = {name = "Tasmanian Devil", prices = {["default"] = 22.23, ["Fly"] = 65.63, ["Ride"] = 73.84, ["Neon"] = 127.32, ["Neon|Ride"] = 209.01, ["Mega"] = 459.38, ["Mega|Ride"] = 481.04, ["Mega|Fly|Ride"] = 730.42}},
    ["rbxassetid://123288277753363"] = {name = "Tri-horned Treehopper", prices = {["default"] = 161.22, ["Ride"] = 254.55, ["Fly|Ride"] = 459.38, ["Neon"] = 878.06, ["Neon|Ride"] = 1181.25, ["Neon|Fly|Ride"] = 1245.13, ["Mega|Fly|Ride"] = 5656.4}},
    ["rbxassetid://6060987821"] = {name = "Yeti", prices = {["default"] = 26.17, ["Fly"] = 142.13, ["Ride"] = 36.66, ["Fly|Ride"] = 70.03, ["Neon"] = 183.07, ["Neon|Ride"] = 65.62, ["Neon|Fly|Ride"] = 219.19, ["Mega"] = 1195.69, ["Mega|Ride"] = 651.57, ["Mega|Fly|Ride"] = 614.53}},
    ["rbxassetid://9549841158"] = {name = "Zebra", prices = {["default"] = 2, ["Fly"] = 16.05, ["Ride"] = 12.48, ["Fly|Ride"] = 37.13, ["Neon"] = 2.1, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 45.15, ["Mega"] = 21.25, ["Mega|Ride"] = 41.99, ["Mega|Fly|Ride"] = 108.74}},
    ["rbxassetid://13883282884"] = {name = "Hermit Crab", prices = {["default"] = 2.1, ["Ride"] = 52.5, ["Neon"] = 11.49, ["Neon|Ride"] = 38.84, ["Neon|Fly|Ride"] = 424.24, ["Mega"] = 107.94, ["Mega|Ride"] = 98.36, ["Mega|Fly|Ride"] = 458.73}},
    ["rbxassetid://92626539723202"] = {name = "Sea Angel", prices = {["default"] = 2.1, ["Ride"] = 31.49, ["Neon"] = 12.05, ["Neon|Ride"] = 31.27, ["Neon|Fly|Ride"] = 1181.25, ["Mega"] = 83.98, ["Mega|Fly"] = 304.36, ["Mega|Ride"] = 276.94, ["Mega|Fly|Ride"] = 342.57}},
    ["rbxassetid://15848329383"] = {name = "Jellyfish", prices = {["default"] = 351.75, ["Fly"] = 393.75, ["Ride"] = 380.71, ["Fly|Ride"] = 396.62, ["Neon"] = 1484.63, ["Neon|Ride"] = 1696.92, ["Neon|Fly|Ride"] = 1544.42, ["Mega|Fly|Ride"] = 5034.75}},
    ["rbxassetid://5721843846"] = {name = "Sabertooth", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 17.07, ["Fly|Ride"] = 31.61, ["Neon"] = 12.95, ["Neon|Ride"] = 44.63, ["Neon|Fly|Ride"] = 52.49, ["Mega"] = 223.13, ["Mega|Ride"] = 229.69, ["Mega|Fly|Ride"] = 464.48}},
    ["rbxassetid://9475753090"] = {name = "Albatross", prices = {["default"] = 7.04, ["Fly"] = 18.8, ["Ride"] = 18.38, ["Fly|Ride"] = 42.16, ["Neon"] = 19.69, ["Neon|Fly"] = 110, ["Neon|Ride"] = 28.65, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 423.13, ["Mega|Ride"] = 707.33, ["Mega|Fly|Ride"] = 212.1}},
    ["rbxassetid://96894173636082"] = {name = "Clementine Owl", prices = {["default"] = 3.28, ["Fly"] = 84.87, ["Ride"] = 23.41, ["Fly|Ride"] = 103.93, ["Neon"] = 15.92, ["Neon|Fly"] = 71.07, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 96.5, ["Mega"] = 134.49, ["Mega|Fly"] = 163.84, ["Mega|Ride"] = 137.75, ["Mega|Fly|Ride"] = 193.02}},
    ["rbxassetid://10318105683"] = {name = "Orange Butterfly", prices = {["default"] = 27.6, ["Fly"] = 42.45, ["Ride"] = 77.44, ["Fly|Ride"] = 71.07, ["Neon"] = 77.44, ["Neon|Ride"] = 127.28, ["Neon|Fly|Ride"] = 148.5, ["Mega"] = 624.83, ["Mega|Ride"] = 845.25, ["Mega|Fly|Ride"] = 587.55}},
    ["rbxassetid://15937689999"] = {name = "Rattlesnake", prices = {["default"] = 2.1, ["Fly"] = 315, ["Ride"] = 49.69, ["Fly|Ride"] = 42, ["Neon"] = 5.52, ["Neon|Ride"] = 114.19, ["Neon|Fly|Ride"] = 210, ["Mega"] = 48.13, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 596.54}},
    ["rbxassetid://10971808447"] = {name = "Evil Basilisk", prices = {["default"] = 3.92, ["Fly"] = 23.02, ["Ride"] = 17.41, ["Fly|Ride"] = 91.88, ["Neon"] = 309.09, ["Neon|Ride"] = 132.2, ["Neon|Fly|Ride"] = 142.13, ["Mega"] = 707.33, ["Mega|Ride"] = 314.99, ["Mega|Fly|Ride"] = 780.94}},
    ["rbxassetid://99104623628550"] = {name = "Snorgle", prices = {["default"] = 2.1, ["Fly"] = 35.55, ["Ride"] = 22.24, ["Neon"] = 6.57, ["Neon|Ride"] = 22.66, ["Mega"] = 28.67, ["Mega|Ride"] = 139.99, ["Mega|Fly|Ride"] = 225.75}},
    ["rbxassetid://136705425555561"] = {name = "Emperor Shrimp", prices = {["default"] = 6.9, ["Neon"] = 28.88, ["Mega"] = 163.96, ["Mega|Fly|Ride"] = 636.27}},
    ["rbxassetid://14398819258"] = {name = "Longhorn Cow", prices = {["default"] = 14.96, ["Ride"] = 19.59, ["Fly|Ride"] = 142.12, ["Neon"] = 140.44, ["Neon|Ride"] = 59.07, ["Mega"] = 421.16, ["Mega|Ride"] = 566.29, ["Mega|Fly|Ride"] = 707.33}},
    ["rbxassetid://4708551284"] = {name = "Koala", prices = {["default"] = 8.87, ["Fly"] = 26.23, ["Ride"] = 19.67, ["Fly|Ride"] = 52.91, ["Neon"] = 28.23, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 40.69, ["Neon|Fly|Ride"] = 104.52, ["Mega"] = 591.94, ["Mega|Ride"] = 311.05, ["Mega|Fly|Ride"] = 312.9}},
    ["rbxassetid://4115249264"] = {name = "Zombie Buffalo", prices = {["default"] = 168.2, ["Fly"] = 216.57, ["Ride"] = 196.88, ["Fly|Ride"] = 238.8, ["Neon"] = 1312.5, ["Neon|Fly"] = 905.6, ["Neon|Ride"] = 936.12, ["Neon|Fly|Ride"] = 813.75, ["Mega|Fly|Ride"] = 3111.34}},
    ["rbxassetid://8939633862"] = {name = "Salamander", prices = {["default"] = 2, ["Fly"] = 9.19, ["Ride"] = 14.44, ["Fly|Ride"] = 64.79, ["Neon"] = 26.24, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 136.76, ["Mega"] = 220.5, ["Mega|Ride"] = 345.11, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://7734902431"] = {name = "Halloween White Mummy Cat", prices = {["default"] = 2.1, ["Fly"] = 45.94, ["Ride"] = 22.98, ["Fly|Ride"] = 32.82, ["Neon"] = 20.97, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 262.4, ["Mega"] = 183.75, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 410.82}},
    ["rbxassetid://115869632070663"] = {name = "Snowball Pug", prices = {["default"] = 26.25, ["Fly|Ride"] = 526.89, ["Neon"] = 118.13, ["Neon|Ride"] = 143.89, ["Neon|Fly|Ride"] = 124.69, ["Mega"] = 283.16, ["Mega|Ride"] = 326.82, ["Mega|Fly|Ride"] = 405.57}},
    ["rbxassetid://8077189379"] = {name = "Husky", prices = {["default"] = 57.84, ["Fly"] = 393.75, ["Ride"] = 77.44, ["Fly|Ride"] = 138.93, ["Neon"] = 328.02, ["Neon|Ride"] = 283.19, ["Neon|Fly|Ride"] = 312.85, ["Mega|Ride"] = 1132.69, ["Mega|Fly|Ride"] = 1179.94}},
    ["rbxassetid://98003529163435"] = {name = "Maine Coon", prices = {["default"] = 19.56, ["Ride"] = 55.13, ["Fly|Ride"] = 158.38, ["Neon"] = 70.43, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 156.8, ["Mega"] = 195.28, ["Mega|Ride"] = 221.82, ["Mega|Fly|Ride"] = 321.57}},
    ["rbxassetid://12488273089"] = {name = "Yellow-lipped Sea Krait", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 18.27, ["Fly|Ride"] = 39.38, ["Neon"] = 10.5, ["Neon|Ride"] = 26.25, ["Mega"] = 126, ["Mega|Fly|Ride"] = 251.99}},
    ["rbxassetid://96760582519875"] = {name = "Cozy Mistletroll", prices = {["default"] = 9.08, ["Fly"] = 106.08, ["Ride"] = 61.85, ["Fly|Ride"] = 424.19, ["Neon"] = 65.63, ["Neon|Ride"] = 110.78, ["Neon|Fly|Ride"] = 116.63, ["Mega"] = 157.49, ["Mega|Ride"] = 251.99, ["Mega|Fly|Ride"] = 393.58}},
    ["rbxassetid://85229142142232"] = {name = "Bunny Swirl", prices = {["default"] = 63, ["Ride"] = 108.92, ["Fly|Ride"] = 254.52, ["Neon"] = 169.15, ["Neon|Ride"] = 169.21, ["Neon|Fly|Ride"] = 315, ["Mega"] = 426.57, ["Mega|Ride"] = 387.19, ["Mega|Fly|Ride"] = 431.82}},
    ["rbxassetid://121192022038625"] = {name = "Stygian Owl", prices = {["default"] = 2.1, ["Fly"] = 84.87, ["Ride"] = 99.7, ["Neon"] = 3.89, ["Neon|Fly"] = 196.88, ["Neon|Ride"] = 28.62, ["Neon|Fly|Ride"] = 212.14, ["Mega"] = 31.49, ["Mega|Fly"] = 134.91, ["Mega|Ride"] = 112.43, ["Mega|Fly|Ride"] = 156.33}},
    ["rbxassetid://83732262844708"] = {name = "Pain au Chat", prices = {["default"] = 7.61, ["Ride"] = 66.94, ["Fly|Ride"] = 71.07, ["Neon"] = 65.63, ["Neon|Ride"] = 75.32, ["Mega"] = 250.41, ["Mega|Fly|Ride"] = 524.93}},
    ["rbxassetid://12792506715"] = {name = "Goose", prices = {["default"] = 925.32, ["Fly"] = 1165.58, ["Ride"] = 912.09, ["Fly|Ride"] = 1029.53, ["Neon|Ride"] = 3079.92, ["Neon|Fly|Ride"] = 2968.18, ["Mega|Fly|Ride"] = 11663.78}},
    ["rbxassetid://12779257292"] = {name = "Pudding Cat", prices = {["default"] = 27.36, ["Ride"] = 83.78, ["Neon"] = 129.94, ["Neon|Ride"] = 167.3, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 511.88, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 566.29}},
    ["rbxassetid://83376259738301"] = {name = "Mrs. Whiskerpips", prices = {["default"] = 3.81, ["Fly"] = 45.42, ["Ride"] = 21, ["Fly|Ride"] = 223.49, ["Neon"] = 12.85, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 83.19, ["Mega"] = 65.47, ["Mega|Ride"] = 105.78, ["Mega|Fly|Ride"] = 238.88}},
    ["rbxassetid://110894046614323"] = {name = "Partridge", prices = {["default"] = 8.48, ["Ride"] = 131.22, ["Neon"] = 78.75, ["Mega|Ride"] = 275.63, ["Mega|Fly|Ride"] = 615.07}},
    ["rbxassetid://114034119324343"] = {name = "Muskrat", prices = {["default"] = 2.1, ["Ride"] = 27.4, ["Fly|Ride"] = 38.19, ["Neon"] = 2.63, ["Neon|Ride"] = 15.73, ["Neon|Fly|Ride"] = 65.62, ["Mega"] = 13.12, ["Mega|Ride"] = 35.85, ["Mega|Fly|Ride"] = 91.88}},
    ["rbxassetid://15547904644"] = {name = "Harp Seal", prices = {["default"] = 91.88, ["Ride"] = 141.04, ["Fly|Ride"] = 262.5, ["Neon"] = 296.63, ["Neon|Ride"] = 311.73, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 1181.25, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 1048.69}},
    ["rbxassetid://14978702254"] = {name = "Scarecrow Cat", prices = {["default"] = 3.87, ["Ride"] = 19.55, ["Fly|Ride"] = 819.03, ["Neon"] = 34.12, ["Neon|Ride"] = 84, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 169.68, ["Mega|Ride"] = 231, ["Mega|Fly|Ride"] = 406.88}},
    ["rbxassetid://95871612352029"] = {name = "Cold Cube", prices = {["default"] = 2.1, ["Ride"] = 36.06, ["Neon"] = 6.57, ["Neon|Ride"] = 39.38, ["Mega"] = 140.96, ["Mega|Ride"] = 275.89, ["Mega|Fly|Ride"] = 537.66}},
    ["rbxassetid://114456035353449"] = {name = "Bauble Buddies", prices = {["default"] = 45.77, ["Fly"] = 84.87, ["Ride"] = 57.75, ["Fly|Ride"] = 91.88, ["Neon"] = 157.5, ["Neon|Ride"] = 193.79, ["Neon|Fly|Ride"] = 315, ["Mega"] = 535.5, ["Mega|Ride"] = 436.96, ["Mega|Fly|Ride"] = 437.07}},
    ["rbxassetid://15383967605"] = {name = "Gingerbread Mouse", prices = {["default"] = 11.82, ["Fly"] = 183.75, ["Ride"] = 22.32, ["Fly|Ride"] = 91.21, ["Neon"] = 87.81, ["Neon|Fly"] = 179.82, ["Neon|Ride"] = 232.32, ["Neon|Fly|Ride"] = 218.82, ["Mega"] = 407.4, ["Mega|Ride"] = 452.84, ["Mega|Fly|Ride"] = 577.49}},
    ["rbxassetid://11767069383"] = {name = "Woolly Rhino", prices = {["default"] = 43.47, ["Ride"] = 283.19, ["Fly|Ride"] = 656.25, ["Neon"] = 155.59, ["Neon|Ride"] = 566.36, ["Neon|Fly|Ride"] = 908.92, ["Mega"] = 990.46, ["Mega|Ride"] = 1404.11, ["Mega|Fly|Ride"] = 1237.16}},
    ["rbxassetid://95133623103638"] = {name = "Samoyed", prices = {["default"] = 3.92, ["Ride"] = 44.63, ["Neon"] = 19.19, ["Neon|Ride"] = 82.69, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 97.99, ["Mega|Ride"] = 143.95, ["Mega|Fly|Ride"] = 170.63}},
    ["rbxassetid://8071236757"] = {name = "St Bernard", prices = {["default"] = 6.56, ["Fly"] = 32.82, ["Ride"] = 21.19, ["Fly|Ride"] = 121.96, ["Neon"] = 41.88, ["Neon|Ride"] = 82.31, ["Neon|Fly|Ride"] = 280.88, ["Mega"] = 354.37, ["Mega|Ride"] = 380.63, ["Mega|Fly|Ride"] = 468.05}},
    ["rbxassetid://14276930615"] = {name = "Alley Cat", prices = {["default"] = 118.13, ["Fly"] = 226.97, ["Ride"] = 157.5, ["Fly|Ride"] = 209.98, ["Neon"] = 459.38, ["Neon|Ride"] = 458.33, ["Neon|Fly|Ride"] = 564.38, ["Mega"] = 1838.82, ["Mega|Ride"] = 2361.19, ["Mega|Fly|Ride"] = 1764.72}},
    ["rbxassetid://6498256417"] = {name = "Dolphin", prices = {["default"] = 2.1, ["Fly"] = 21.05, ["Ride"] = 13.13, ["Fly|Ride"] = 39, ["Neon"] = 8.02, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 61.08, ["Mega"] = 98.98, ["Mega|Ride"] = 104.15, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://7734900468"] = {name = "Halloween White Skeleton Dog", prices = {["default"] = 5.76, ["Fly"] = 42.15, ["Ride"] = 15.73, ["Fly|Ride"] = 46.68, ["Neon"] = 26.25, ["Neon|Ride"] = 25.46, ["Neon|Fly|Ride"] = 84.26, ["Mega"] = 220.5, ["Mega|Fly"] = 329.97, ["Mega|Ride"] = 192.39, ["Mega|Fly|Ride"] = 318.15}},
    ["rbxassetid://9982202041"] = {name = "Poodle", prices = {["default"] = 2, ["Fly"] = 13.13, ["Ride"] = 12.49, ["Fly|Ride"] = 27.75, ["Neon"] = 2.1, ["Neon|Fly"] = 44.56, ["Neon|Ride"] = 15.74, ["Neon|Fly|Ride"] = 28.88, ["Mega"] = 11.81, ["Mega|Ride"] = 22.74, ["Mega|Fly|Ride"] = 72.2}},
    ["rbxassetid://73671766703168"] = {name = "Pilot Gull", prices = {["default"] = 2.1, ["Ride"] = 27.57, ["Neon"] = 3.47, ["Neon|Ride"] = 42.45, ["Neon|Fly|Ride"] = 78.41, ["Mega"] = 17.42, ["Mega|Fly"] = 118.13, ["Mega|Ride"] = 64.32, ["Mega|Fly|Ride"] = 140.43}},
    ["rbxassetid://14146127209"] = {name = "Indian Leopard", prices = {["default"] = 2.1, ["Fly"] = 133, ["Ride"] = 19.69, ["Neon"] = 23.35, ["Neon|Ride"] = 63, ["Mega"] = 108.87, ["Mega|Ride"] = 144.27, ["Mega|Fly|Ride"] = 424.19}},
    ["rbxassetid://113558592714438"] = {name = "Seabed Creeper", prices = {["default"] = 43.84, ["Ride"] = 124.72, ["Fly|Ride"] = 212.1, ["Neon"] = 148.6, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 630, ["Mega"] = 400.36, ["Mega|Fly|Ride"] = 520.68}},
    ["rbxassetid://4281674713"] = {name = "Bee", prices = {["default"] = 2.1, ["Fly"] = 10.5, ["Ride"] = 14.23, ["Fly|Ride"] = 32.79, ["Neon"] = 9.18, ["Neon|Fly"] = 19.69, ["Neon|Ride"] = 23.35, ["Neon|Fly|Ride"] = 49.88, ["Mega"] = 143.93, ["Mega|Fly"] = 208.69, ["Mega|Ride"] = 115.5, ["Mega|Fly|Ride"] = 120.75}},
    ["rbxassetid://5862774392"] = {name = "Bat", prices = {["default"] = 2.1, ["Fly"] = 28.14, ["Ride"] = 15.79, ["Fly|Ride"] = 45.94, ["Neon"] = 13.13, ["Neon|Fly"] = 59.07, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 91.88, ["Mega|Fly"] = 108.18, ["Mega|Ride"] = 89.15, ["Mega|Fly|Ride"] = 136.5}},
    ["rbxassetid://18223359092"] = {name = "Birthday Butterfly 2024", prices = {["default"] = 2.1, ["Fly"] = 23.35, ["Ride"] = 24.94, ["Fly|Ride"] = 39.38, ["Neon"] = 13.86, ["Neon|Fly"] = 95.49, ["Neon|Ride"] = 31.5, ["Neon|Fly|Ride"] = 112.12, ["Mega"] = 93.19, ["Mega|Fly"] = 408.19, ["Mega|Ride"] = 156.8, ["Mega|Fly|Ride"] = 168}},
    ["rbxassetid://17822765706"] = {name = "Pink Betta Fish", prices = {["default"] = 7.87, ["Fly"] = 43.32, ["Ride"] = 22.32, ["Neon"] = 20.9, ["Neon|Ride"] = 112.3, ["Neon|Fly|Ride"] = 183.65, ["Mega"] = 201.49, ["Mega|Ride"] = 300.57, ["Mega|Fly|Ride"] = 453.89}},
    ["rbxassetid://14146174264"] = {name = "Rock Pigeon", prices = {["default"] = 3.91, ["Fly"] = 160.69, ["Fly|Ride"] = 312.41, ["Neon"] = 72.19, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 728.44, ["Mega"] = 157.5, ["Mega|Ride"] = 313.59, ["Mega|Fly|Ride"] = 1224.83}},
    ["rbxassetid://11758575946"] = {name = "Water Moon Bear", prices = {["default"] = 2.1, ["Fly"] = 62.46, ["Ride"] = 15.74, ["Fly|Ride"] = 59.07, ["Neon"] = 14.26, ["Neon|Fly"] = 196.65, ["Neon|Ride"] = 59.76, ["Neon|Fly|Ride"] = 68.25, ["Mega"] = 183.75, ["Mega|Ride"] = 175.32, ["Mega|Fly|Ride"] = 283.16}},
    ["rbxassetid://6498256132"] = {name = "Seahorse", prices = {["default"] = 2.1, ["Fly"] = 20.5, ["Ride"] = 15.1, ["Fly|Ride"] = 59.07, ["Neon"] = 11.48, ["Neon|Fly"] = 86.6, ["Neon|Ride"] = 48.67, ["Neon|Fly|Ride"] = 108.54, ["Mega"] = 468.05, ["Mega|Ride"] = 236.25, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://13664973582"] = {name = "Many Mackerel", prices = {["default"] = 157.5, ["Fly"] = 393.75, ["Ride"] = 231, ["Fly|Ride"] = 280.88, ["Neon"] = 800.5, ["Neon|Ride"] = 1004.37, ["Neon|Fly|Ride"] = 897.75, ["Mega|Fly|Ride"] = 3661.88}},
    ["rbxassetid://114806716799554"] = {name = "Ringmaster Gibbon", prices = {["default"] = 5.24, ["Ride"] = 44.63, ["Neon"] = 17.57, ["Neon|Fly|Ride"] = 156.81, ["Mega"] = 309.22, ["Mega|Ride"] = 258.56, ["Mega|Fly|Ride"] = 707.33}},
    ["rbxassetid://14360917588"] = {name = "Magma Moose", prices = {["default"] = 2.63, ["Ride"] = 13.92, ["Fly|Ride"] = 101.85, ["Neon"] = 14.44, ["Neon|Fly"] = 47.25, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 123.56, ["Mega"] = 203.44, ["Mega|Fly"] = 369.05, ["Mega|Ride"] = 354.2, ["Mega|Fly|Ride"] = 381.77}},
    ["rbxassetid://18957942216"] = {name = "Starhopper", prices = {["default"] = 6.57, ["Fly|Ride"] = 156.79, ["Neon"] = 40.69, ["Neon|Fly|Ride"] = 636.35, ["Mega"] = 412.76, ["Mega|Ride"] = 283.16, ["Mega|Fly|Ride"] = 718.6}},
    ["rbxassetid://3181727071"] = {name = "Puma", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 13.13, ["Fly|Ride"] = 36.75, ["Neon"] = 2.1, ["Neon|Fly"] = 13.13, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 40.69, ["Mega"] = 15.65, ["Mega|Ride"] = 69.21, ["Mega|Fly|Ride"] = 95.55}},
    ["rbxassetid://4841039508"] = {name = "Rock", prices = {["default"] = 2.1, ["Fly"] = 51.51, ["Ride"] = 19.1, ["Fly|Ride"] = 84, ["Neon"] = 6.57, ["Neon|Fly"] = 19.69, ["Neon|Ride"] = 23.18, ["Neon|Fly|Ride"] = 98.39, ["Mega"] = 183.75, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 232.32}},
    ["rbxassetid://94235745630523"] = {name = "Rainbow Trout", prices = {["default"] = 3.92, ["Ride"] = 18.38, ["Neon"] = 10.74, ["Neon|Ride"] = 283.19, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 78.66, ["Mega|Ride"] = 148.32, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://4440867249"] = {name = "Llama", prices = {["default"] = 65.58, ["Fly"] = 78.43, ["Ride"] = 73.5, ["Fly|Ride"] = 106.07, ["Neon"] = 345.72, ["Neon|Ride"] = 308.44, ["Neon|Fly|Ride"] = 408.19, ["Mega|Ride"] = 3536.58, ["Mega|Fly|Ride"] = 1449.63}},
    ["rbxassetid://11571113805"] = {name = "Bloodhound", prices = {["default"] = 4.26, ["Fly"] = 65.63, ["Ride"] = 24.76, ["Fly|Ride"] = 65.44, ["Neon"] = 23.21, ["Neon|Ride"] = 56.86, ["Neon|Fly|Ride"] = 309.1, ["Mega"] = 126.24, ["Mega|Ride"] = 156.8, ["Mega|Fly|Ride"] = 248.07}},
    ["rbxassetid://78423968285099"] = {name = "Wren", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 57.28, ["Fly|Ride"] = 142.12, ["Neon"] = 8.44, ["Neon|Ride"] = 177.07, ["Neon|Fly|Ride"] = 519.47, ["Mega"] = 66.94, ["Mega|Fly"] = 413.59, ["Mega|Ride"] = 126, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://110871792705214"] = {name = "Burger Bear", prices = {["default"] = 44.56, ["Fly"] = 155.34, ["Ride"] = 78.68, ["Fly|Ride"] = 196.88, ["Neon"] = 124.46, ["Neon|Ride"] = 154.88, ["Neon|Fly|Ride"] = 225.75, ["Mega"] = 552.57, ["Mega|Ride"] = 498.74, ["Mega|Fly|Ride"] = 643.13}},
    ["rbxassetid://3181727637"] = {name = "Fennec Fox", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 11.53, ["Fly|Ride"] = 31.49, ["Neon"] = 2.63, ["Neon|Fly"] = 15.81, ["Neon|Ride"] = 14.32, ["Neon|Fly|Ride"] = 37.16, ["Mega"] = 16.8, ["Mega|Fly"] = 49.86, ["Mega|Ride"] = 26.25, ["Mega|Fly|Ride"] = 54.76}},
    ["rbxassetid://115530716039589"] = {name = "Milk Choccybunny", prices = {["default"] = 2.1, ["Neon"] = 3.94, ["Neon|Ride"] = 55.13, ["Neon|Fly|Ride"] = 168.34, ["Mega"] = 19.59, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 75.78, ["Mega|Fly|Ride"] = 129.83}},
    ["rbxassetid://83001092186817"] = {name = "White Choccybunny", prices = {["default"] = 2.1, ["Ride"] = 66.05, ["Neon"] = 4.39, ["Neon|Ride"] = 69.28, ["Neon|Fly|Ride"] = 198.32, ["Mega"] = 58.32, ["Mega|Ride"] = 74.74, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://103795616446776"] = {name = "Waffle Wyrm", prices = {["default"] = 3.92, ["Fly"] = 56.7, ["Ride"] = 32.69, ["Fly|Ride"] = 87.77, ["Neon"] = 21.11, ["Neon|Fly"] = 65.55, ["Neon|Ride"] = 56.44, ["Neon|Fly|Ride"] = 140.44, ["Mega"] = 80.05, ["Mega|Fly"] = 187.69, ["Mega|Ride"] = 128.63, ["Mega|Fly|Ride"] = 244.34}},
    ["rbxassetid://9982358951"] = {name = "Orangutan", prices = {["default"] = 2, ["Fly"] = 15.74, ["Ride"] = 11.78, ["Fly|Ride"] = 91.34, ["Neon"] = 2.1, ["Neon|Ride"] = 11.69, ["Neon|Fly|Ride"] = 44.56, ["Mega"] = 19.45, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 125.14}},
    ["rbxassetid://129021417712364"] = {name = "Kage Crow", prices = {["default"] = 9.19, ["Ride"] = 44.63, ["Fly|Ride"] = 65.63, ["Neon"] = 45.94, ["Neon|Ride"] = 62.6, ["Neon|Fly|Ride"] = 204.1, ["Mega"] = 347.84, ["Mega|Ride"] = 379.64}},
    ["rbxassetid://4849941238"] = {name = "Hedgehog", prices = {["default"] = 2756.25, ["Ride"] = 2229.94, ["Fly|Ride"] = 2359.88, ["Neon|Fly|Ride"] = 10323.56, ["Mega|Fly|Ride"] = 32520.49}},
    ["rbxassetid://4800190144"] = {name = "Ginger Cat", prices = {["default"] = 2.1, ["Fly"] = 28.24, ["Ride"] = 13.13, ["Fly|Ride"] = 49.88, ["Neon"] = 6.34, ["Neon|Fly"] = 42.11, ["Neon|Ride"] = 19.72, ["Neon|Fly|Ride"] = 63.2, ["Mega"] = 58.99, ["Mega|Ride"] = 65.3, ["Mega|Fly|Ride"] = 170.63}},
    ["rbxassetid://18119333909"] = {name = "Rodeo Bull", prices = {["default"] = 3.19, ["Ride"] = 26.25, ["Neon"] = 4.7, ["Neon|Ride"] = 71.07, ["Neon|Fly|Ride"] = 142.13, ["Mega"] = 118.13, ["Mega|Ride"] = 437.07, ["Mega|Fly|Ride"] = 636.27}},
    ["rbxassetid://11837080223"] = {name = "Highland Cow", prices = {["default"] = 17.78, ["Ride"] = 30.19, ["Fly|Ride"] = 157.44, ["Neon"] = 63, ["Neon|Ride"] = 98.99, ["Neon|Fly|Ride"] = 105, ["Mega"] = 423.13, ["Mega|Ride"] = 424.19, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://14398816006"] = {name = "Rooster", prices = {["default"] = 35.43, ["Ride"] = 46.29, ["Fly|Ride"] = 142.12, ["Neon"] = 125, ["Neon|Ride"] = 156.81, ["Neon|Fly|Ride"] = 424.24, ["Mega"] = 481.69, ["Mega|Ride"] = 557.82, ["Mega|Fly|Ride"] = 566.32}},
    ["rbxassetid://3409444089"] = {name = "Hyena", prices = {["default"] = 136.5, ["Fly"] = 283.19, ["Ride"] = 168, ["Fly|Ride"] = 220.5, ["Neon"] = 1407.21, ["Neon|Ride"] = 577.5, ["Neon|Fly|Ride"] = 553.88, ["Mega"] = 6362.64, ["Mega|Ride"] = 3252.82, ["Mega|Fly|Ride"] = 3111.34}},
    ["rbxassetid://127067345833475"] = {name = "Hummingbird", prices = {["default"] = 5.3, ["Fly"] = 127.28, ["Ride"] = 65.58, ["Fly|Ride"] = 113.48, ["Neon"] = 52.49, ["Neon|Fly"] = 84.84, ["Neon|Ride"] = 124.83, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 99.7, ["Mega|Ride"] = 142.12, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://130497948875084"] = {name = "Marabou Stork", prices = {["default"] = 2.1, ["Ride"] = 63.65, ["Neon"] = 12.38, ["Neon|Fly"] = 92.28, ["Neon|Ride"] = 34.13, ["Mega"] = 63.19, ["Mega|Ride"] = 262.24, ["Mega|Fly|Ride"] = 352.08}},
    ["rbxassetid://127017727552531"] = {name = "Angus Calf", prices = {["default"] = 2.1, ["Fly"] = 101.99, ["Ride"] = 28.44, ["Neon"] = 8.52, ["Neon|Ride"] = 28.65, ["Neon|Fly|Ride"] = 167.56, ["Mega"] = 73.5, ["Mega|Ride"] = 104.98, ["Mega|Fly|Ride"] = 269.07}},
    ["rbxassetid://12779130089"] = {name = "Sprout Snail", prices = {["default"] = 10.08, ["Neon"] = 322.88, ["Neon|Ride"] = 132.3, ["Neon|Fly|Ride"] = 142.13, ["Mega"] = 367.5, ["Mega|Ride"] = 468.05, ["Mega|Fly|Ride"] = 527.63}},
    ["rbxassetid://117824155556510"] = {name = "Princess Mare", prices = {["default"] = 2, ["Ride"] = 70.55, ["Neon"] = 2.1, ["Neon|Ride"] = 42.45, ["Mega"] = 16.69, ["Mega|Ride"] = 132.41, ["Mega|Fly|Ride"] = 106.07}},
    ["rbxassetid://122766274014139"] = {name = "Gaelic Fae", prices = {["default"] = 62.67, ["Fly"] = 77.62, ["Ride"] = 92.89, ["Fly|Ride"] = 144.37, ["Neon"] = 359.21, ["Neon|Fly"] = 635.21, ["Neon|Ride"] = 318.19, ["Neon|Fly|Ride"] = 423.13, ["Mega"] = 1555.68, ["Mega|Ride"] = 1260, ["Mega|Fly|Ride"] = 1207.5}},
    ["rbxassetid://17255807019"] = {name = "Weevil", prices = {["default"] = 2.1, ["Ride"] = 32.29, ["Neon"] = 6.57, ["Mega"] = 84.84, ["Mega|Ride"] = 122.07}},
    ["rbxassetid://3743720235"] = {name = "Capybara", prices = {["default"] = 29.03, ["Fly"] = 119.38, ["Ride"] = 52.39, ["Fly|Ride"] = 78.75, ["Neon"] = 260.88, ["Neon|Ride"] = 183.75, ["Mega"] = 1575, ["Mega|Ride"] = 1763.32, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://106815320234576"] = {name = "Ehecatl", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 52.45, ["Fly|Ride"] = 70.26, ["Neon"] = 4.65, ["Neon|Ride"] = 78.75, ["Mega"] = 48.56, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 289.42}},
    ["rbxassetid://110449571836616"] = {name = "Irish Setter", prices = {["default"] = 2.1, ["Fly"] = 113.49, ["Neon"] = 11.47, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 424.24, ["Mega"] = 59.07, ["Mega|Ride"] = 131.24, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://93751644677101"] = {name = "Winter Doe", prices = {["default"] = 6.57, ["Ride"] = 31.28, ["Fly|Ride"] = 142.12, ["Neon"] = 39.34, ["Neon|Fly"] = 291.38, ["Neon|Ride"] = 114.69, ["Neon|Fly|Ride"] = 410.41, ["Mega"] = 183.75, ["Mega|Ride"] = 205.59, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://90667836208550"] = {name = "Munchkin Cat", prices = {["default"] = 347.82, ["Fly"] = 546.54, ["Ride"] = 374.07, ["Fly|Ride"] = 391.13, ["Neon"] = 899.05, ["Neon|Ride"] = 826.88, ["Neon|Fly|Ride"] = 1034.25, ["Mega"] = 2823.97, ["Mega|Ride"] = 2229.94, ["Mega|Fly|Ride"] = 2968.18}},
    ["rbxassetid://3743734696"] = {name = "Rhino", prices = {["default"] = 27.33, ["Fly"] = 52.5, ["Ride"] = 43.31, ["Fly|Ride"] = 102.53, ["Neon"] = 164.07, ["Neon|Ride"] = 184.05, ["Neon|Fly|Ride"] = 211.32, ["Mega|Ride"] = 962.07, ["Mega|Fly|Ride"] = 826.88}},
    ["rbxassetid://7734928397"] = {name = "Halloween Blue Scorpion", prices = {["default"] = 2.1, ["Fly"] = 39.3, ["Ride"] = 13.13, ["Fly|Ride"] = 59.07, ["Neon"] = 5.25, ["Neon|Fly"] = 137.87, ["Neon|Ride"] = 21.04, ["Neon|Fly|Ride"] = 48.56, ["Mega"] = 39.38, ["Mega|Ride"] = 85.32, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://116859365721104"] = {name = "Shadow Dragon Ducky", prices = {["default"] = 6.18, ["Fly"] = 100.53, ["Ride"] = 33.5, ["Fly|Ride"] = 89.14, ["Neon"] = 23.45, ["Neon|Fly"] = 108.55, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 129.94, ["Mega"] = 228.47, ["Mega|Fly"] = 838.83, ["Mega|Ride"] = 236.5, ["Mega|Fly|Ride"] = 312.17}},
    ["rbxassetid://6060991084"] = {name = "Musk Ox", prices = {["default"] = 7.23, ["Fly"] = 21.23, ["Ride"] = 23.83, ["Fly|Ride"] = 49.66, ["Neon"] = 105, ["Neon|Ride"] = 72.13, ["Mega"] = 312.85, ["Mega|Ride"] = 282.58, ["Mega|Fly|Ride"] = 468.05}},
    ["rbxassetid://119284351481681"] = {name = "Violet Friend", prices = {["default"] = 2.1, ["Neon"] = 7.65, ["Neon|Ride"] = 57.28, ["Mega"] = 42.92, ["Mega|Ride"] = 78.75}},
    ["rbxassetid://10971808356"] = {name = "Basilisk", prices = {["default"] = 2.1, ["Fly"] = 86.63, ["Ride"] = 15.74, ["Fly|Ride"] = 62.43, ["Neon"] = 27.57, ["Neon|Ride"] = 77.6, ["Neon|Fly|Ride"] = 283.19, ["Mega"] = 370.62, ["Mega|Ride"] = 323.98}},
    ["rbxassetid://3744706727"] = {name = "Platypus", prices = {["default"] = 85.16, ["Ride"] = 118.13, ["Fly|Ride"] = 183.35, ["Neon"] = 482.77, ["Neon|Ride"] = 590.63, ["Neon|Fly|Ride"] = 543.78, ["Mega|Ride"] = 2404.03, ["Mega|Fly|Ride"] = 2097.38}},
    ["rbxassetid://12480556316"] = {name = "Black Macaque", prices = {["default"] = 45.94, ["Ride"] = 85.53, ["Neon"] = 127.26, ["Neon|Ride"] = 142.13, ["Mega"] = 702.07, ["Mega|Ride"] = 710.52, ["Mega|Fly|Ride"] = 658.88}},
    ["rbxassetid://4849941000"] = {name = "Dalmatian", prices = {["default"] = 2100, ["Fly"] = 2849.76, ["Ride"] = 1771.88, ["Fly|Ride"] = 1901.82, ["Neon"] = 12725.27, ["Neon|Fly|Ride"] = 5643.75, ["Mega|Fly|Ride"] = 23895.94}},
    ["rbxassetid://139319822015938"] = {name = "Sea Skeleton Panda", prices = {["default"] = 2.1, ["Fly"] = 65625, ["Ride"] = 22.23, ["Fly|Ride"] = 157.5, ["Neon"] = 5.76, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 84, ["Mega|Ride"] = 167.99, ["Mega|Fly|Ride"] = 466.61}},
    ["rbxassetid://104838807480936"] = {name = "Winter Fawn", prices = {["default"] = 7.88, ["Ride"] = 34.13, ["Fly|Ride"] = 283.16, ["Neon"] = 22.18, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 315, ["Mega"] = 137.82, ["Mega|Ride"] = 198.19, ["Mega|Fly|Ride"] = 376.68}},
    ["rbxassetid://100705885132301"] = {name = "Cabbit", prices = {["default"] = 853.13, ["Fly"] = 1229.82, ["Ride"] = 859.69, ["Fly|Ride"] = 977.82, ["Neon"] = 4083.76, ["Neon|Ride"] = 3372.12, ["Neon|Fly|Ride"] = 2625, ["Mega|Ride"] = 16058.24, ["Mega|Fly|Ride"] = 10921.49}},
    ["rbxassetid://12480406935"] = {name = "Binturong", prices = {["default"] = 32.8, ["Ride"] = 80.07, ["Neon"] = 259.25, ["Mega"] = 763.88, ["Mega|Ride"] = 662.82, ["Mega|Fly|Ride"] = 750.31}},
    ["rbxassetid://73245262062822"] = {name = "Prism Snake", prices = {["default"] = 2.1, ["Ride"] = 24.49, ["Neon"] = 9.68, ["Neon|Fly|Ride"] = 180.02, ["Mega"] = 208.64, ["Mega|Ride"] = 283.16, ["Mega|Fly|Ride"] = 278.25}},
    ["rbxassetid://113717425344888"] = {name = "Magpie", prices = {["default"] = 2, ["Fly"] = 19.67, ["Neon"] = 3.15, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 15.74, ["Mega|Ride"] = 40.53}},
    ["rbxassetid://10318105900"] = {name = "Purple Butterfly", prices = {["default"] = 65.62, ["Ride"] = 124.69, ["Fly|Ride"] = 312.41, ["Neon"] = 624.81, ["Neon|Ride"] = 558.94, ["Neon|Fly|Ride"] = 787.5, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 2545.07}},
    ["rbxassetid://95049698731940"] = {name = "Throwback Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15503941919"] = {name = "Arctic Hare", prices = {["default"] = 5.24, ["Ride"] = 39.38, ["Neon"] = 13.13, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 105, ["Mega"] = 145.68, ["Mega|Ride"] = 147, ["Mega|Fly|Ride"] = 263.82}},
    ["rbxassetid://10274421272"] = {name = "Royal Corgi", prices = {["default"] = 52.34, ["Ride"] = 198.32, ["Fly|Ride"] = 468.02, ["Neon"] = 590.63, ["Mega"] = 3017.44, ["Mega|Fly|Ride"] = 1771.87}},
    ["rbxassetid://13978968837"] = {name = "Bird of Paradise", prices = {["default"] = 106.08, ["Fly"] = 105, ["Fly|Ride"] = 113.48, ["Neon"] = 49.5, ["Neon|Ride"] = 262.35, ["Mega"] = 210}},
    ["rbxassetid://3261465850"] = {name = "Pink Cat", prices = {["default"] = 223.13, ["Ride"] = 240.03, ["Fly|Ride"] = 288.75, ["Neon"] = 1075.3, ["Neon|Fly"] = 890.78, ["Neon|Ride"] = 1191.03, ["Neon|Fly|Ride"] = 786.19, ["Mega|Fly|Ride"] = 3180.28}},
    ["rbxassetid://8969010905"] = {name = "Red Fox", prices = {["default"] = 2.1, ["Fly"] = 32.82, ["Ride"] = 21.05, ["Fly|Ride"] = 80.1, ["Neon"] = 16.86, ["Neon|Ride"] = 42.11, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 282.82, ["Mega|Ride"] = 262.48, ["Mega|Fly|Ride"] = 349.93}},
    ["rbxassetid://3181728128"] = {name = "Red Panda", prices = {["default"] = 2.1, ["Fly"] = 27.57, ["Ride"] = 14.3, ["Fly|Ride"] = 32.82, ["Neon"] = 3.93, ["Neon|Fly"] = 36.86, ["Neon|Ride"] = 16.94, ["Neon|Fly|Ride"] = 33.08, ["Mega"] = 39.38, ["Mega|Fly"] = 99.7, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 99.49}},
    ["rbxassetid://13077769577"] = {name = "Pelican", prices = {["default"] = 747.03, ["Fly"] = 990.59, ["Ride"] = 901.69, ["Fly|Ride"] = 892.48, ["Neon|Ride"] = 3919.97, ["Neon|Fly|Ride"] = 3499.89, ["Mega"] = 27571.41, ["Mega|Fly|Ride"] = 28278.73}},
    ["rbxassetid://115281603518501"] = {name = "DJ Snooze", prices = {["default"] = 3.56, ["Fly"] = 980.19, ["Ride"] = 36.74, ["Neon"] = 39.8, ["Neon|Ride"] = 115.5, ["Mega"] = 140.43, ["Mega|Ride"] = 201.49, ["Mega|Fly|Ride"] = 248.16}},
    ["rbxassetid://111847888001946"] = {name = "Choco Penguin", prices = {["default"] = 5.25, ["Fly"] = 52.5, ["Ride"] = 31.46, ["Fly|Ride"] = 59.07, ["Neon"] = 18.38, ["Neon|Fly"] = 42.42, ["Neon|Ride"] = 41.91, ["Neon|Fly|Ride"] = 110.25, ["Mega"] = 116.28, ["Mega|Ride"] = 155.24, ["Mega|Fly|Ride"] = 219.09}},
    ["rbxassetid://4621220487"] = {name = "Panda", prices = {["default"] = 23.45, ["Fly"] = 32.7, ["Ride"] = 35.21, ["Fly|Ride"] = 52.5, ["Neon|Ride"] = 128.63, ["Neon|Fly|Ride"] = 157.49, ["Mega"] = 742.32, ["Mega|Fly|Ride"] = 669.38}},
    ["rbxassetid://12917347184"] = {name = "Flower Power Duckling", prices = {["default"] = 11.81, ["Fly"] = 79.56, ["Ride"] = 20.98, ["Fly|Ride"] = 72.19, ["Neon"] = 41.25, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 153.29, ["Mega"] = 259.88, ["Mega|Ride"] = 460.69, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://93775555430694"] = {name = "Pumpkin Friend", prices = {["default"] = 22.32, ["Ride"] = 52.41, ["Fly|Ride"] = 636.57, ["Neon"] = 63.06, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 364.81, ["Mega|Ride"] = 494.82, ["Mega|Fly|Ride"] = 529.17}},
    ["rbxassetid://83317902236850"] = {name = "Kakapo", prices = {["default"] = 2.1, ["Fly"] = 42.45, ["Ride"] = 105, ["Fly|Ride"] = 156.79, ["Neon"] = 2.1, ["Neon|Ride"] = 28.65, ["Mega"] = 16.86, ["Mega|Ride"] = 89.25, ["Mega|Fly|Ride"] = 874.13}},
    ["rbxassetid://5862774043"] = {name = "Ghost Bunny", prices = {["default"] = 22.91, ["Fly"] = 49.88, ["Ride"] = 39.11, ["Fly|Ride"] = 60.38, ["Neon"] = 254.52, ["Neon|Fly"] = 226.95, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 210, ["Mega"] = 3393.43, ["Mega|Fly|Ride"] = 815.26}},
    ["rbxassetid://10639131895"] = {name = "Spider Crab", prices = {["default"] = 2.1, ["Fly"] = 759.51, ["Ride"] = 25.97, ["Fly|Ride"] = 113.02, ["Neon"] = 39.37, ["Neon|Ride"] = 156.81, ["Mega"] = 212.1}},
    ["rbxassetid://10193736072"] = {name = "Red Crowned Crane", prices = {["default"] = 2.63, ["Fly"] = 36.08, ["Ride"] = 18.27, ["Fly|Ride"] = 68.25, ["Neon"] = 61.85, ["Neon|Fly"] = 63.65, ["Neon|Ride"] = 64.32, ["Mega"] = 1047.74, ["Mega|Ride"] = 234.84, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://13804047294"] = {name = "Arctic Tern", prices = {["default"] = 2.1, ["Ride"] = 61.69, ["Neon"] = 35.44, ["Mega"] = 136.5, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://14883937353"] = {name = "Ghost Dog", prices = {["default"] = 22.39, ["Fly"] = 31.24, ["Ride"] = 43.32, ["Fly|Ride"] = 78.4, ["Neon"] = 105, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 193.59, ["Mega"] = 524.99, ["Mega|Ride"] = 484.41, ["Mega|Fly|Ride"] = 537.66}},
    ["rbxassetid://103241919688695"] = {name = "2025 Birthday Butterfly", prices = {["default"] = 5.76, ["Neon"] = 13.12, ["Neon|Ride"] = 78.75, ["Mega"] = 77.36, ["Mega|Fly|Ride"] = 312.1}},
    ["rbxassetid://86594144838863"] = {name = "Tree Frog", prices = {["default"] = 2.1, ["Ride"] = 27.15, ["Neon"] = 2.1, ["Neon|Ride"] = 31.27, ["Neon|Fly|Ride"] = 205.76, ["Mega"] = 16.86, ["Mega|Ride"] = 36.94, ["Mega|Fly|Ride"] = 199.32}},
    ["rbxassetid://99048375832409"] = {name = "Shih Tzu", prices = {["default"] = 2, ["Ride"] = 21.23, ["Neon"] = 2.1, ["Neon|Fly"] = 393.65, ["Neon|Ride"] = 22.25, ["Mega"] = 16.28, ["Mega|Ride"] = 46.82, ["Mega|Fly|Ride"] = 93.82}},
    ["rbxassetid://6998403122"] = {name = "Kirin", prices = {["default"] = 2.1, ["Fly"] = 31.5, ["Ride"] = 18.16, ["Fly|Ride"] = 27.4, ["Neon"] = 6.03, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 105, ["Mega"] = 85.99, ["Mega|Fly"] = 156.8, ["Mega|Ride"] = 159.57, ["Mega|Fly|Ride"] = 99.7}},
    ["rbxassetid://15930472964"] = {name = "Gila Monster", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Fly|Ride"] = 5211.21, ["Neon"] = 18.34, ["Neon|Ride"] = 1312.5, ["Mega"] = 141.2, ["Mega|Ride"] = 158.33}},
    ["rbxassetid://5721843144"] = {name = "Dilophosaurus", prices = {["default"] = 2.1, ["Fly"] = 13.11, ["Ride"] = 15.36, ["Fly|Ride"] = 31.6, ["Neon"] = 17.28, ["Neon|Ride"] = 39.9, ["Neon|Fly|Ride"] = 80.07, ["Mega"] = 215.25, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 240.74}},
    ["rbxassetid://109520235810036"] = {name = "Mini Schnauzer", prices = {["default"] = 58.99, ["Ride"] = 198.32, ["Fly|Ride"] = 396.62, ["Neon"] = 178.4, ["Neon|Ride"] = 424.24, ["Neon|Fly|Ride"] = 526.39, ["Mega"] = 682.5, ["Mega|Ride"] = 748.13, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://3181728229"] = {name = "Snow Cat", prices = {["default"] = 2.1, ["Fly"] = 25.98, ["Ride"] = 13.57, ["Fly|Ride"] = 55.05, ["Neon"] = 2.1, ["Neon|Fly"] = 17.07, ["Neon|Ride"] = 15.89, ["Neon|Fly|Ride"] = 36.71, ["Mega"] = 19.81, ["Mega|Ride"] = 39.37, ["Mega|Fly|Ride"] = 117.78}},
    ["rbxassetid://4506925747"] = {name = "Wolf", prices = {["default"] = 9.19, ["Fly"] = 37.7, ["Ride"] = 19.69, ["Fly|Ride"] = 56.43, ["Neon"] = 35.37, ["Neon|Ride"] = 40.47, ["Neon|Fly|Ride"] = 115.5, ["Mega"] = 262.5, ["Mega|Ride"] = 283.16, ["Mega|Fly|Ride"] = 275.51}},
    ["rbxassetid://5862774473"] = {name = "Albino Bat", prices = {["default"] = 10.5, ["Fly"] = 20.69, ["Ride"] = 25.49, ["Fly|Ride"] = 55.13, ["Neon"] = 87.25, ["Neon|Ride"] = 67.9, ["Neon|Fly|Ride"] = 132.56, ["Mega"] = 1060.45, ["Mega|Ride"] = 453.89, ["Mega|Fly|Ride"] = 309.75}},
    ["rbxassetid://14978701751"] = {name = "Scarecrow", prices = {["default"] = 2.97, ["Fly"] = 140.44, ["Neon"] = 16.32, ["Neon|Ride"] = 69.45, ["Mega"] = 119.44, ["Mega|Ride"] = 209.57}},
    ["rbxassetid://10235589000"] = {name = "Corgi", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 13.79, ["Fly|Ride"] = 49.5, ["Neon"] = 2.1, ["Neon|Fly"] = 81.38, ["Neon|Ride"] = 17.57, ["Neon|Fly|Ride"] = 53.82, ["Mega"] = 35.33, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 125.9}},
    ["rbxassetid://103710623311342"] = {name = "Ghost Chick", prices = {["default"] = 3.4, ["Ride"] = 27.57, ["Neon"] = 15.74, ["Neon|Ride"] = 141.1, ["Neon|Fly|Ride"] = 212.1, ["Mega"] = 110.25, ["Mega|Fly"] = 735, ["Mega|Ride"] = 110, ["Mega|Fly|Ride"] = 283.16}},
    ["rbxassetid://4440866423"] = {name = "Cow", prices = {["default"] = 971.25, ["Ride"] = 937.13, ["Fly|Ride"] = 951.57, ["Neon"] = 2969.24, ["Neon|Ride"] = 2229.94, ["Neon|Fly|Ride"] = 2244.38, ["Mega|Fly|Ride"] = 7398.36}},
    ["rbxassetid://15093139154"] = {name = "Slime", prices = {["default"] = 52.45, ["Ride"] = 90.57, ["Fly|Ride"] = 95.45, ["Neon"] = 271.69, ["Neon|Ride"] = 250.68, ["Neon|Fly|Ride"] = 431.67, ["Mega"] = 3147.38, ["Mega|Ride"] = 1367.99, ["Mega|Fly|Ride"] = 1153.69}},
    ["rbxassetid://82170828935980"] = {name = "Dracula Fish", prices = {["default"] = 2.1, ["Fly"] = 63.1, ["Ride"] = 68.39, ["Neon"] = 5.08, ["Neon|Ride"] = 74.62, ["Neon|Fly|Ride"] = 315, ["Mega"] = 57.28, ["Mega|Ride"] = 91.88}},
    ["rbxassetid://11109302289"] = {name = "Zombie Wolf", prices = {["default"] = 27.57, ["Fly"] = 65.77, ["Ride"] = 49.41, ["Fly|Ride"] = 262.5, ["Neon"] = 183.75, ["Neon|Ride"] = 196.69, ["Neon|Fly|Ride"] = 403.04, ["Mega"] = 656.25, ["Mega|Ride"] = 933.27, ["Mega|Fly|Ride"] = 873.81}},
    ["rbxassetid://15369729071"] = {name = "Nutcracker Squirrel", prices = {["default"] = 4.86, ["Ride"] = 26.25, ["Neon"] = 41.77, ["Neon|Ride"] = 124.41, ["Mega"] = 247.93, ["Mega|Fly|Ride"] = 881.24}},
    ["rbxassetid://9800792849"] = {name = "Goat", prices = {["default"] = 206.73, ["Fly"] = 936.24, ["Ride"] = 236.25, ["Fly|Ride"] = 328.13, ["Neon"] = 1181.25, ["Neon|Ride"] = 936.12, ["Neon|Fly|Ride"] = 1182.57, ["Mega|Fly|Ride"] = 3710.48}},
    ["rbxassetid://12509687499"] = {name = "Banded Palm Civet", prices = {["default"] = 2.1, ["Fly"] = 102.38, ["Ride"] = 22.32, ["Neon"] = 9.19, ["Mega"] = 164.38, ["Mega|Fly"] = 283.16}},
    ["rbxassetid://10381386150"] = {name = "Rhino Beetle", prices = {["default"] = 2.1, ["Neon"] = 11.74, ["Neon|Ride"] = 39.38}},
    ["rbxassetid://130734656883878"] = {name = "Merry Mistletroll", prices = {["default"] = 39.29, ["Ride"] = 59.07, ["Fly|Ride"] = 212.1, ["Neon"] = 131.25, ["Neon|Ride"] = 141.75, ["Neon|Fly|Ride"] = 269.4, ["Mega"] = 702.72, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 716.83}},
    ["rbxassetid://15923337068"] = {name = "Oryx", prices = {["default"] = 2.1, ["Ride"] = 20.16, ["Fly|Ride"] = 139.99, ["Neon"] = 52.5, ["Neon|Ride"] = 125.22, ["Mega"] = 178.17, ["Mega|Ride"] = 105.34, ["Mega|Fly|Ride"] = 424.19}},
    ["rbxassetid://6245080365"] = {name = "Ox", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 12.65, ["Fly|Ride"] = 32.82, ["Neon"] = 2.1, ["Neon|Fly"] = 31.2, ["Neon|Ride"] = 11.82, ["Neon|Fly|Ride"] = 33.5, ["Mega"] = 20.87, ["Mega|Fly"] = 55.13, ["Mega|Ride"] = 40.69, ["Mega|Fly|Ride"] = 71.91}},
    ["rbxassetid://13810870050"] = {name = "African Wild Dog", prices = {["default"] = 5811.6, ["Ride"] = 4195.8, ["Fly|Ride"] = 5656.4, ["Neon"] = 25450.53, ["Neon|Fly|Ride"] = 19163.82, ["Mega|Fly|Ride"] = 79179.78}},
    ["rbxassetid://12596400214"] = {name = "Goldfish", prices = {["default"] = 28.65, ["Ride"] = 56.44, ["Neon"] = 70.55, ["Neon|Ride"] = 101.81, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 255.94, ["Mega|Ride"] = 309.75, ["Mega|Fly|Ride"] = 312.85}},
    ["rbxassetid://4736656915"] = {name = "Australian Kelpie", prices = {["default"] = 2, ["Fly"] = 31.83, ["Ride"] = 17.07, ["Fly|Ride"] = 36.75, ["Neon"] = 9.19, ["Neon|Fly"] = 42.42, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 68.52, ["Mega"] = 283.16, ["Mega|Ride"] = 170.63, ["Mega|Fly|Ride"] = 208.69}},
    ["rbxassetid://3743711305"] = {name = "Crocodile", prices = {["default"] = 393.75, ["Fly"] = 840, ["Ride"] = 351.75, ["Fly|Ride"] = 430.5, ["Neon"] = 1329.81, ["Neon|Ride"] = 1575, ["Neon|Fly|Ride"] = 1255.78, ["Mega|Fly|Ride"] = 5495}},
    ["rbxassetid://74373220330198"] = {name = "Officer Gibbon", prices = {["default"] = 2.1, ["Ride"] = 30.19, ["Neon"] = 21, ["Neon|Ride"] = 291.38, ["Neon|Fly|Ride"] = 283.19, ["Mega"] = 131.25, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://18508184138"] = {name = "Peregrine Falcon", prices = {["default"] = 6.45, ["Fly"] = 31.49, ["Ride"] = 42.45, ["Fly|Ride"] = 63.19, ["Neon"] = 32.82, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 156.8, ["Mega"] = 312.42, ["Mega|Ride"] = 360.94, ["Mega|Fly|Ride"] = 1560.89}},
    ["rbxassetid://92389214029179"] = {name = "Kaijunior", prices = {["default"] = 2.1, ["Fly"] = 39.29, ["Ride"] = 13.53, ["Neon"] = 6.38, ["Neon|Fly"] = 43.32, ["Neon|Ride"] = 32.45, ["Mega"] = 35.32, ["Mega|Ride"] = 84.96, ["Mega|Fly|Ride"] = 225.18}},
    ["rbxassetid://3409443986"] = {name = "Flamingo", prices = {["default"] = 524.47, ["Ride"] = 611.1, ["Fly|Ride"] = 654.65, ["Neon"] = 3901.99, ["Neon|Fly|Ride"] = 2205, ["Mega|Fly|Ride"] = 8751.75}},
    ["rbxassetid://126933432685319"] = {name = "Cattuccino", prices = {["default"] = 3.91, ["Ride"] = 60.03, ["Neon"] = 19.45, ["Neon|Ride"] = 85.67, ["Neon|Fly|Ride"] = 304.4, ["Mega"] = 101.07, ["Mega|Ride"] = 156.63, ["Mega|Fly|Ride"] = 316.5}},
    ["rbxassetid://11631390464"] = {name = "Ermine", prices = {["default"] = 6.57, ["Fly"] = 236.25, ["Ride"] = 39.29, ["Fly|Ride"] = 147.44, ["Neon"] = 36.64, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 131.34, ["Mega"] = 222.92, ["Mega|Ride"] = 205.57, ["Mega|Fly|Ride"] = 323.36}},
    ["rbxassetid://4708551221"] = {name = "Emu", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 13.13, ["Fly|Ride"] = 34.13, ["Neon"] = 11.58, ["Neon|Fly"] = 42.42, ["Neon|Ride"] = 28.25, ["Neon|Fly|Ride"] = 53.82, ["Mega"] = 115.33, ["Mega|Fly"] = 226.95, ["Mega|Ride"] = 126, ["Mega|Fly|Ride"] = 198.32}},
    ["rbxassetid://16088266364"] = {name = "Burning Bunny", prices = {["default"] = 32.82, ["Fly"] = 26.25, ["Ride"] = 56.49, ["Fly|Ride"] = 117.02, ["Neon"] = 129.92, ["Neon|Ride"] = 212.14, ["Neon|Fly|Ride"] = 312.44, ["Mega"] = 322.39, ["Mega|Ride"] = 410.41, ["Mega|Fly|Ride"] = 487.81}},
    ["rbxassetid://80832101513100"] = {name = "2026 Birthday Butterfly", prices = {["default"] = 2.1, ["Neon"] = 3.92, ["Neon|Fly|Ride"] = 2047.75, ["Mega"] = 24.75, ["Mega|Fly"] = 89.09, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 207.06}},
    ["rbxassetid://14639007389"] = {name = "Caterpillar", prices = {["default"] = 393.75, ["Ride"] = 380.62, ["Fly|Ride"] = 631.82, ["Neon"] = 2966.25, ["Neon|Ride"] = 1696.92, ["Neon|Fly|Ride"] = 2362.5, ["Mega|Ride"] = 9126.58, ["Mega|Fly|Ride"] = 7494.14}},
    ["rbxassetid://82920146813845"] = {name = "Little Lamb", prices = {["default"] = 2.1, ["Ride"] = 48.48, ["Neon"] = 4.26, ["Neon|Ride"] = 55.13, ["Neon|Fly|Ride"] = 140.43, ["Mega"] = 35.44, ["Mega|Fly"] = 229.07, ["Mega|Ride"] = 113.48, ["Mega|Fly|Ride"] = 262.4}},
    ["rbxassetid://96424154406922"] = {name = "Crimson Cape", prices = {["default"] = 2.1, ["Ride"] = 28.33, ["Neon"] = 3.93, ["Neon|Ride"] = 41.53, ["Mega"] = 32.82, ["Mega|Ride"] = 156.8, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://109008428989602"] = {name = "Pangolin", prices = {["default"] = 2.1, ["Ride"] = 52.5, ["Neon"] = 3.89, ["Neon|Ride"] = 62.91, ["Mega"] = 32.71, ["Mega|Fly"] = 156.96, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 234.38}},
    ["rbxassetid://16722909218"] = {name = "Floral Eggy", prices = {["default"] = 2, ["Ride"] = 26.23, ["Fly|Ride"] = 106.07, ["Neon"] = 7.65, ["Mega|Ride"] = 283.16}},
    ["rbxassetid://76735046136809"] = {name = "Frostbite Cub", prices = {["default"] = 31.5, ["Ride"] = 62.98, ["Fly|Ride"] = 156.19, ["Neon"] = 181.35, ["Neon|Ride"] = 112.66, ["Neon|Fly|Ride"] = 367.99, ["Mega"] = 780.45, ["Mega|Ride"] = 521.07, ["Mega|Fly|Ride"] = 589.31}},
    ["rbxassetid://15684947715"] = {name = "Quokka", prices = {["default"] = 14.17, ["Ride"] = 52.5, ["Fly|Ride"] = 131.24, ["Neon"] = 62.98, ["Neon|Ride"] = 103.64, ["Mega"] = 481.45, ["Mega|Ride"] = 490.88, ["Mega|Fly|Ride"] = 488.24}},
    ["rbxassetid://5721843001"] = {name = "Deinonychus", prices = {["default"] = 2.1, ["Fly"] = 15.86, ["Ride"] = 13.95, ["Fly|Ride"] = 31.83, ["Neon"] = 26.54, ["Neon|Ride"] = 23.6, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 227, ["Mega|Ride"] = 220.59, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://16999461770"] = {name = "Inmate Capuchin Monkey", prices = {["default"] = 7.56, ["Ride"] = 32.82, ["Neon"] = 126.32, ["Neon|Ride"] = 99.71, ["Mega"] = 283.16, ["Mega|Fly|Ride"] = 495.24}},
    ["rbxassetid://119664699815373"] = {name = "Frozen Penguin", prices = {["default"] = 2.1, ["Fly"] = 35.01, ["Ride"] = 28.29, ["Fly|Ride"] = 115.48, ["Neon"] = 7.82, ["Neon|Ride"] = 83.87, ["Neon|Fly|Ride"] = 142.12, ["Mega"] = 85.32, ["Mega|Ride"] = 132.23, ["Mega|Fly|Ride"] = 141.75}},
    ["rbxassetid://5067924307"] = {name = "Business Monkey", prices = {["default"] = 19.56, ["Fly"] = 65.63, ["Ride"] = 27.35, ["Fly|Ride"] = 62.7, ["Neon"] = 131.25, ["Neon|Ride"] = 424.24, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 953.35, ["Mega|Ride"] = 936.08, ["Mega|Fly|Ride"] = 688.28}},
    ["rbxassetid://126192643157832"] = {name = "Manta Ray", prices = {["default"] = 51.37, ["Fly"] = 874.13, ["Neon"] = 140.95, ["Mega"] = 424.19, ["Mega|Fly|Ride"] = 778.38}},
    ["rbxassetid://4440866911"] = {name = "Silly Duck", prices = {["default"] = 36.74, ["Fly"] = 115.49, ["Ride"] = 58.78, ["Fly|Ride"] = 140.05, ["Neon"] = 297.93, ["Neon|Fly"] = 351.02, ["Neon|Ride"] = 279.98, ["Neon|Fly|Ride"] = 395.5, ["Mega|Ride"] = 1376.75, ["Mega|Fly|Ride"] = 904.72}},
    ["rbxassetid://110544962124445"] = {name = "Cake Friend", prices = {["default"] = 58.42, ["Fly"] = 99.71, ["Ride"] = 85.32, ["Fly|Ride"] = 91.88, ["Neon"] = 142.12, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 351.06, ["Mega"] = 576.54, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 616.88}},
    ["rbxassetid://16127157068"] = {name = "Rice Cake Rabbit", prices = {["default"] = 15.21, ["Ride"] = 77.86, ["Fly|Ride"] = 117.02, ["Neon"] = 84.21, ["Neon|Ride"] = 140.99, ["Mega"] = 1050, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 664.91}},
    ["rbxassetid://7734900613"] = {name = "Halloween Evil Dachshund", prices = {["default"] = 4.87, ["Ride"] = 22.23, ["Fly|Ride"] = 43.22, ["Neon"] = 59.69, ["Neon|Fly"] = 420, ["Neon|Ride"] = 84, ["Neon|Fly|Ride"] = 123.38, ["Mega"] = 318.15, ["Mega|Ride"] = 345.19, ["Mega|Fly|Ride"] = 375.15}},
    ["rbxassetid://9664282145"] = {name = "Robot", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 13.12, ["Fly|Ride"] = 21.99, ["Neon"] = 2.1, ["Neon|Ride"] = 42.14, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 45.66, ["Mega|Fly"] = 142.12, ["Mega|Ride"] = 83.01, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://3261465791"] = {name = "Pink Egg", prices = {["default"] = 1165.58}},
    ["rbxassetid://126725051633301"] = {name = "Headless Horse", prices = {["default"] = 22.3, ["Ride"] = 126.2, ["Fly|Ride"] = 210, ["Neon"] = 98.44, ["Neon|Ride"] = 140.44, ["Neon|Fly|Ride"] = 142.13, ["Mega"] = 589.73, ["Mega|Ride"] = 518.44, ["Mega|Fly|Ride"] = 588.1}},
    ["rbxassetid://88554799028713"] = {name = "Sneak Weasel", prices = {["default"] = 2.1, ["Ride"] = 56.07, ["Neon"] = 3.91, ["Neon|Ride"] = 59.4, ["Neon|Fly|Ride"] = 292.59, ["Mega"] = 25.99, ["Mega|Ride"] = 55.16, ["Mega|Fly|Ride"] = 173.19}},
    ["rbxassetid://14639008203"] = {name = "English Sheepdog", prices = {["default"] = 25.77, ["Ride"] = 64.32, ["Fly|Ride"] = 280.93, ["Neon"] = 105, ["Neon|Fly"] = 249.38, ["Neon|Ride"] = 157.5, ["Mega"] = 566.29, ["Mega|Ride"] = 564.17, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://133131190079833"] = {name = "Oakee", prices = {["default"] = 2.1, ["Ride"] = 21, ["Neon"] = 3.72, ["Mega"] = 26.25, ["Mega|Ride"] = 99.7}},
    ["rbxassetid://79856043024325"] = {name = "Chestnut Glyptodon", prices = {["default"] = 2.1, ["Neon"] = 4.77, ["Mega"] = 31.4, ["Mega|Ride"] = 113.48, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://12720028898"] = {name = "Hare", prices = {["default"] = 99.75, ["Ride"] = 137.82, ["Fly|Ride"] = 157.5, ["Neon"] = 467.67, ["Neon|Ride"] = 433.13, ["Neon|Fly|Ride"] = 708.75, ["Mega|Ride"] = 2332.99, ["Mega|Fly|Ride"] = 1968.74}},
    ["rbxassetid://16897788024"] = {name = "Capuchin Monkey", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 16.32, ["Neon"] = 7.86, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 142.13, ["Mega"] = 60.35, ["Mega|Ride"] = 95.45, ["Mega|Fly|Ride"] = 163.84}},
    ["rbxassetid://121639546210522"] = {name = "Amber Butterfly", prices = {["default"] = 2.1, ["Fly"] = 21.23, ["Fly|Ride"] = 86.63, ["Neon"] = 3.93, ["Neon|Ride"] = 28.23, ["Neon|Fly|Ride"] = 106.08, ["Mega"] = 19.59, ["Mega|Ride"] = 124.14, ["Mega|Fly|Ride"] = 165.45}},
    ["rbxassetid://79005166120532"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Fly"] = 18.38, ["Ride"] = 31.26, ["Neon"] = 2.63, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 34.38, ["Mega"] = 26.19, ["Mega|Ride"] = 74.73, ["Mega|Fly|Ride"] = 169.68}},
    ["rbxassetid://138741319376538"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Ride"] = 15.92, ["Neon"] = 3.14, ["Neon|Ride"] = 26.52, ["Neon|Fly|Ride"] = 142.12, ["Mega"] = 63.65, ["Mega|Ride"] = 93.19}},
    ["rbxassetid://133558151150234"] = {name = "Black Widow", prices = {["default"] = 25.45, ["Ride"] = 51.19, ["Fly|Ride"] = 525, ["Neon"] = 348.99, ["Neon|Ride"] = 406.88, ["Neon|Fly|Ride"] = 695.63, ["Mega"] = 1404.11, ["Mega|Ride"] = 1123.02, ["Mega|Fly|Ride"] = 1545.91}},
    ["rbxassetid://122945704087152"] = {name = "Chilling Spider", prices = {["default"] = 3.62, ["Ride"] = 78.4, ["Neon"] = 24.2, ["Neon|Ride"] = 110.01, ["Neon|Fly|Ride"] = 212.1, ["Mega"] = 196.88, ["Mega|Ride"] = 261.85, ["Mega|Fly|Ride"] = 317.08}},
    ["rbxassetid://1373237029"] = {name = "Big Head Potion", prices = {["default"] = 2}},
    ["rbxassetid://2657668946"] = {name = "Cure All Potion", prices = {["default"] = 2}},
    ["rbxassetid://1373237971"] = {name = "Grow Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4315743582"] = {name = "Honey Badger", prices = {["default"] = 349.13, ["Ride"] = 328.13, ["Fly|Ride"] = 334.42, ["Neon"] = 1764.86, ["Neon|Ride"] = 1438.08, ["Neon|Fly|Ride"] = 1405.69, ["Mega|Fly|Ride"] = 3150}},
    ["rbxassetid://1373208271"] = {name = "Hyperspeed Potion", prices = {["default"] = 2}},
    ["rbxassetid://4047157976"] = {name = "Fly Potion", prices = {["default"] = 61.69}},
    ["rbxassetid://3342628435"] = {name = "Ride Potion", prices = {["default"] = 36.63}},
    ["rbxassetid://1509389697"] = {name = "Adopt Me Boy Scooter", prices = {["default"] = 11.81}},
    ["rbxassetid://1509384540"] = {name = "Adopt Me Girl Scooter", prices = {["default"] = 15.75}},
    ["rbxassetid://1256627798"] = {name = "Adopt Me Snowboard 1", prices = {["default"] = 526.32}},
    ["rbxassetid://1256627585"] = {name = "Adopt Me Snowboard 2", prices = {["default"] = 26.25}},
    ["rbxassetid://2782643682"] = {name = "Axel", prices = {["default"] = 9.19}},
    ["rbxassetid://3009779146"] = {name = "Banana Car", prices = {["default"] = 3.29}},
    ["rbxassetid://1306904296"] = {name = "Bathtub", prices = {["default"] = 216.56}},
    ["rbxassetid://1307341557"] = {name = "Bethink Skateboard", prices = {["default"] = 10.76}},
    ["rbxassetid://908269395"] = {name = "Bike", prices = {["default"] = 2}},
    ["rbxassetid://1509319125"] = {name = "Black Scooter", prices = {["default"] = 59.07}},
    ["rbxassetid://1306898658"] = {name = "Black Skateboard", prices = {["default"] = 6.57}},
    ["rbxassetid://1256625297"] = {name = "Black Snowboard", prices = {["default"] = 6.55}},
    ["rbxassetid://1266478264"] = {name = "Blue Neon Snowboard", prices = {["default"] = 249.38}},
    ["rbxassetid://4800244517"] = {name = "Blue Rider", prices = {["default"] = 2.1}},
    ["rbxassetid://1509318734"] = {name = "Blue Scooter", prices = {["default"] = 15.81}},
    ["rbxassetid://1306898360"] = {name = "Blue Skateboard", prices = {["default"] = 4.85}},
    ["rbxassetid://7165481985"] = {name = "Bubble Car", prices = {["default"] = 3.93}},
    ["rbxassetid://12115176522"] = {name = "Toxic Barrel", prices = {["default"] = 13.12}},
    ["rbxassetid://2657667116"] = {name = "Bunny Carriage", prices = {["default"] = 603.75}},
    ["rbxassetid://6475610034"] = {name = "Butterfly Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264167"] = {name = "Camper Van", prices = {["default"] = 2.1}},
    ["rbxassetid://2758237053"] = {name = "Car", prices = {["default"] = 2.1}},
    ["rbxassetid://14465252948"] = {name = "Super Jetpack", prices = {["default"] = 590.63}},
    ["rbxassetid://4754697599"] = {name = "Choo Choo Train", prices = {["default"] = 10.49}},
    ["rbxassetid://2408035766"] = {name = "Cloud", prices = {["default"] = 1353.19}},
    ["rbxassetid://5057099424"] = {name = "Clown Car", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099515"] = {name = "Clown Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2860616529"] = {name = "Convertible", prices = {["default"] = 187.41}},
    ["rbxassetid://4470750671"] = {name = "Cookie Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8203695278"] = {name = "Snowmobile", prices = {["default"] = 15.8}},
    ["rbxassetid://8243269978"] = {name = "Zamboni", prices = {["default"] = 2.1}},
    ["rbxassetid://1509385561"] = {name = "Cupcake Scooter", prices = {["default"] = 14.44}},
    ["rbxassetid://4822522305"] = {name = "Daisy Unicycle", prices = {["default"] = 2.63}},
    ["rbxassetid://8517689681"] = {name = "Landsailer", prices = {["default"] = 2.1}},
    ["rbxassetid://8566306089"] = {name = "Trireme", prices = {["default"] = 2.1}},
    ["rbxassetid://6504033614"] = {name = "Dino Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://1512774745"] = {name = "Doge Scooter", prices = {["default"] = 13.09}},
    ["rbxassetid://1307341942"] = {name = "Doge Skateboard", prices = {["default"] = 40.31}},
    ["rbxassetid://3486906742"] = {name = "Dogmobile", prices = {["default"] = 45.55}},
    ["rbxassetid://2880427418"] = {name = "Donut Cycle", prices = {["default"] = 13.13}},
    ["rbxassetid://3486907843"] = {name = "Donut Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2782643731"] = {name = "Douglas", prices = {["default"] = 6.51}},
    ["rbxassetid://1509391407"] = {name = "Duck Scooter", prices = {["default"] = 16.9}},
    ["rbxassetid://9291032374"] = {name = "Egg Delivery Machine", prices = {["default"] = 3.63}},
    ["rbxassetid://1509377123"] = {name = "Emoji Scooter", prices = {["default"] = 14.42}},
    ["rbxassetid://9973767611"] = {name = "Harvest Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://9973768669"] = {name = "Tractor", prices = {["default"] = 2.1}},
    ["rbxassetid://1307341332"] = {name = "Fidget Skateboard", prices = {["default"] = 13.13}},
    ["rbxassetid://1306904101"] = {name = "Fissy Skateboard", prices = {["default"] = 21}},
    ["rbxassetid://4823285384"] = {name = "Flower Wagon", prices = {["default"] = 3.93}},
    ["rbxassetid://7475653998"] = {name = "Fossil Paw Helicopter", prices = {["default"] = 2.1}},
    ["rbxassetid://9406027381"] = {name = "Starter Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://6475609765"] = {name = "Futuristic Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291832"] = {name = "Ghost Vehicle", prices = {["default"] = 2807.99}},
    ["rbxassetid://10905638416"] = {name = "Ancient Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760422"] = {name = "Bat Face Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://10919870588"] = {name = "Dapper Friend Carrier", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760559"] = {name = "Dirt Bike Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10967588257"] = {name = "Hot Tub Muscle Car", prices = {["default"] = 36.74}},
    ["rbxassetid://10905207734"] = {name = "Soapy Skates", prices = {["default"] = 2.05}},
    ["rbxassetid://9037078630"] = {name = "Horse And Carriage", prices = {["default"] = 297.25}},
    ["rbxassetid://10913434990"] = {name = "Unstable Triangle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://8979306571"] = {name = "Wizard Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1512770654"] = {name = "Glass Scooter", prices = {["default"] = 7.87}},
    ["rbxassetid://1306903971"] = {name = "Glass Skateboard", prices = {["default"] = 7.09}},
    ["rbxassetid://1256627375"] = {name = "Glass Snowboard", prices = {["default"] = 138.48}},
    ["rbxassetid://1064481531"] = {name = "GoKart", prices = {["default"] = 144.35}},
    ["rbxassetid://1509326491"] = {name = "Gold Scooter", prices = {["default"] = 8.72}},
    ["rbxassetid://1306902802"] = {name = "Gold Skateboard", prices = {["default"] = 11.82}},
    ["rbxassetid://12519249137"] = {name = "Bumper Car", prices = {["default"] = 2.1}},
    ["rbxassetid://12519249424"] = {name = "Circus Ball Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265134428"] = {name = "Green Neon Snowboard", prices = {["default"] = 180.39}},
    ["rbxassetid://7839195952"] = {name = "Halloween Black Ponycycle", prices = {["default"] = 17.28}},
    ["rbxassetid://11119263404"] = {name = "Headless Horseman's Biplane", prices = {["default"] = 3.93}},
    ["rbxassetid://10920073281"] = {name = "Throwing Knife Target", prices = {["default"] = 2.1}},
    ["rbxassetid://10920073157"] = {name = "Shadow Rider", prices = {["default"] = 11.52}},
    ["rbxassetid://11125166616"] = {name = "Unicorn Zombie Ponycycle", prices = {["default"] = 7.09}},
    ["rbxassetid://2848331544"] = {name = "Heart Hoverboard", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670919"] = {name = "Horse Cycle", prices = {["default"] = 127.32}},
    ["rbxassetid://3163531592"] = {name = "Traveling House", prices = {["default"] = 17.07}},
    ["rbxassetid://4382798606"] = {name = "Hoverboard", prices = {["default"] = 4.87}},
    ["rbxassetid://6475613264"] = {name = "Hovercar", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807001"] = {name = "Human Bubble", prices = {["default"] = 2}},
    ["rbxassetid://4588192578"] = {name = "Ice Cream Truck", prices = {["default"] = 20.9}},
    ["rbxassetid://4470749585"] = {name = "Ice Queen Sleigh", prices = {["default"] = 2.1}},
    ["rbxassetid://1509333762"] = {name = "Ice Scooter", prices = {["default"] = 7.64}},
    ["rbxassetid://1265129203"] = {name = "Ice Snowboard", prices = {["default"] = 787.5}},
    ["rbxassetid://6504033516"] = {name = "Imagination Box", prices = {["default"] = 2.1}},
    ["rbxassetid://10619155042"] = {name = "Street Racer", prices = {["default"] = 10.62}},
    ["rbxassetid://2749267159"] = {name = "Limo", prices = {["default"] = 2.1}},
    ["rbxassetid://8665606953"] = {name = "Dragon Train", prices = {["default"] = 133.24}},
    ["rbxassetid://11758583286"] = {name = "Crescent Moon Car", prices = {["default"] = 106.08}},
    ["rbxassetid://6276452323"] = {name = "Lunar Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://7165482478"] = {name = "Magical Girl Car", prices = {["default"] = 7.7}},
    ["rbxassetid://7368045552"] = {name = "Magical Princess Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1306902978"] = {name = "Melon Skateboard", prices = {["default"] = 12.6}},
    ["rbxassetid://3009779540"] = {name = "Monocycle", prices = {["default"] = 26.25}},
    ["rbxassetid://1512742703"] = {name = "Mono-Moped", prices = {["default"] = 47.38}},
    ["rbxassetid://2758236960"] = {name = "Moped", prices = {["default"] = 14.43}},
    ["rbxassetid://2758237011"] = {name = "Motorcycle", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264226"] = {name = "Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://1509342852"] = {name = "Neon Black Scooter", prices = {["default"] = 22229.86}},
    ["rbxassetid://1306911569"] = {name = "Neon Black Skateboard", prices = {["default"] = 102.88}},
    ["rbxassetid://1509338320"] = {name = "Neon Blue Scooter", prices = {["default"] = 65.77}},
    ["rbxassetid://1306907175"] = {name = "Neon Blue Skateboard", prices = {["default"] = 37.91}},
    ["rbxassetid://1509342200"] = {name = "Neon Green Scooter", prices = {["default"] = 30.09}},
    ["rbxassetid://1306907671"] = {name = "Neon Green Skateboard", prices = {["default"] = 26.25}},
    ["rbxassetid://1509338451"] = {name = "Neon Orange Scooter", prices = {["default"] = 22.32}},
    ["rbxassetid://1306907450"] = {name = "Neon Orange Skateboard", prices = {["default"] = 32.78}},
    ["rbxassetid://1509339156"] = {name = "Neon Pink Scooter", prices = {["default"] = 64.22}},
    ["rbxassetid://1306911771"] = {name = "Neon Pink Skateboard", prices = {["default"] = 111.51}},
    ["rbxassetid://1509341495"] = {name = "Neon Red Scooter", prices = {["default"] = 32.8}},
    ["rbxassetid://1306907886"] = {name = "Neon Red Skateboard", prices = {["default"] = 318.19}},
    ["rbxassetid://1256625563"] = {name = "Orange Neon Snowboard", prices = {["default"] = 26.25}},
    ["rbxassetid://1509340494"] = {name = "Neon White Scooter", prices = {["default"] = 26.25}},
    ["rbxassetid://1309919907"] = {name = "Neon White Skateboard", prices = {["default"] = 20.96}},
    ["rbxassetid://2860616613"] = {name = "Offroader", prices = {["default"] = 2.1}},
    ["rbxassetid://1265130049"] = {name = "Pink Neon Snowboard", prices = {["default"] = 273.65}},
    ["rbxassetid://1509329807"] = {name = "Pink Scooter", prices = {["default"] = 7.87}},
    ["rbxassetid://1306898507"] = {name = "Pink Skateboard", prices = {["default"] = 8.54}},
    ["rbxassetid://4361545125"] = {name = "Pizza Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://7368040075"] = {name = "Plant Powered Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9837424665"] = {name = "Rainbow Trail Magic Carpet", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601262"] = {name = "Prince Carriage", prices = {["default"] = 6.56}},
    ["rbxassetid://2854601314"] = {name = "Princess Carriage", prices = {["default"] = 15.65}},
    ["rbxassetid://4115248893"] = {name = "Pumpkin Carriage", prices = {["default"] = 18.38}},
    ["rbxassetid://7475654312"] = {name = "Racing Monoplane", prices = {["default"] = 2.1}},
    ["rbxassetid://10967874847"] = {name = "Galleon", prices = {["default"] = 2.1}},
    ["rbxassetid://10967808228"] = {name = "Old Sail Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992442"] = {name = "RGB Monster Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992324"] = {name = "RGB UFO", prices = {["default"] = 2.1}},
    ["rbxassetid://5882026006"] = {name = "Ribcage Carriage", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807111"] = {name = "Rocket Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://7368052482"] = {name = "Rocket Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://4564588042"] = {name = "Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601162"] = {name = "Royal Carriage", prices = {["default"] = 7.97}},
    ["rbxassetid://13741294258"] = {name = "Giant Cheetah Mount", prices = {["default"] = 550.71}},
    ["rbxassetid://4470749525"] = {name = "Santa's Sleigh", prices = {["default"] = 16.96}},
    ["rbxassetid://4470749209"] = {name = "Sled", prices = {["default"] = 2.1}},
    ["rbxassetid://9342853829"] = {name = "Snow Plow", prices = {["default"] = 2.63}},
    ["rbxassetid://9343367876"] = {name = "Tundra Exploration Machine", prices = {["default"] = 2.1}},
    ["rbxassetid://1265142495"] = {name = "Snow Snowboard", prices = {["default"] = 262.5}},
    ["rbxassetid://7165482648"] = {name = "Speedboat", prices = {["default"] = 2.1}},
    ["rbxassetid://12719600101"] = {name = "Daisymobile", prices = {["default"] = 29.71}},
    ["rbxassetid://12792507038"] = {name = "Flower Truck", prices = {["default"] = 66.76}},
    ["rbxassetid://12996592162"] = {name = "Lavender Teapot Carriage", prices = {["default"] = 25.95}},
    ["rbxassetid://12917527253"] = {name = "Rabbit Helicopter", prices = {["default"] = 32.65}},
    ["rbxassetid://12996592079"] = {name = "Rose Petal Carriage", prices = {["default"] = 43.99}},
    ["rbxassetid://12996592010"] = {name = "Royal Crown Carriage", prices = {["default"] = 17.38}},
    ["rbxassetid://6504033423"] = {name = "Squirrel Car", prices = {["default"] = 3.46}},
    ["rbxassetid://6798176757"] = {name = "Standard Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://6797010981"] = {name = "Standard Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10224002323"] = {name = "Emperor's Chariot", prices = {["default"] = 14.44}},
    ["rbxassetid://10202931873"] = {name = "Orchid Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://10202932215"] = {name = "Hovercraft", prices = {["default"] = 2.1}},
    ["rbxassetid://10224209770"] = {name = "Planetary Core Car", prices = {["default"] = 2.1}},
    ["rbxassetid://10203332627"] = {name = "Medieval Wagon", prices = {["default"] = 2.1}},
    ["rbxassetid://13607580379"] = {name = "Beach Buggy", prices = {["default"] = 6.38}},
    ["rbxassetid://13683681091"] = {name = "Beachgoer", prices = {["default"] = 6.38}},
    ["rbxassetid://13683679951"] = {name = "Crabby Cruiser", prices = {["default"] = 18.38}},
    ["rbxassetid://3579315827"] = {name = "Surfboard", prices = {["default"] = 2.1}},
    ["rbxassetid://3186425945"] = {name = "SUV", prices = {["default"] = 3.92}},
    ["rbxassetid://1614139188"] = {name = "Multi-Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8727492188"] = {name = "Black Cab", prices = {["default"] = 2.37}},
    ["rbxassetid://8727477150"] = {name = "Yellow Taxi Cab", prices = {["default"] = 11.81}},
    ["rbxassetid://2783002443"] = {name = "Tiffany", prices = {["default"] = 13.01}},
    ["rbxassetid://3206264796"] = {name = "Tiny Convertible", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671636"] = {name = "Unicorn Cycle", prices = {["default"] = 150.04}},
    ["rbxassetid://3142180107"] = {name = "Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231299"] = {name = "Bicycle", prices = {["default"] = 2}},
    ["rbxassetid://9108506670"] = {name = "Family Car", prices = {["default"] = 2.1}},
    ["rbxassetid://8925104785"] = {name = "Gyrocopter", prices = {["default"] = 31.47}},
    ["rbxassetid://8859231666"] = {name = "Classic Helicopter", prices = {["default"] = 2.1}},
    ["rbxassetid://8860682054"] = {name = "Classic Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231811"] = {name = "Motorbike", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506795"] = {name = "Off-Road Car", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506884"] = {name = "Open Top Speeder", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231943"] = {name = "Classic Airplane", prices = {["default"] = 2.1}},
    ["rbxassetid://9108507006"] = {name = "Sports Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8859232022"] = {name = "Tandem Bicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265135075"] = {name = "White Neon Snowboard", prices = {["default"] = 7636.1}},
    ["rbxassetid://1509328859"] = {name = "White Scooter", prices = {["default"] = 7.86}},
    ["rbxassetid://1306898856"] = {name = "White Skateboard", prices = {["default"] = 5.46}},
    ["rbxassetid://1256624956"] = {name = "White Snowboard", prices = {["default"] = 5.7}},
    ["rbxassetid://7165482807"] = {name = "Wing Trunk Car", prices = {["default"] = 7.85}},
    ["rbxassetid://8080952782"] = {name = "Festive Deliveries Present Truck", prices = {["default"] = 85.26}},
    ["rbxassetid://8190703270"] = {name = "Festive Deliveries Sleigh", prices = {["default"] = 7.88}},
    ["rbxassetid://7975097837"] = {name = "Festive Ice Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://8190703329"] = {name = "Toy Rescue Helicopter", prices = {["default"] = 10.55}},
    ["rbxassetid://11697121962"] = {name = "Candy Snowmobile", prices = {["default"] = 23.68}},
    ["rbxassetid://11574949668"] = {name = "Giant Snowball", prices = {["default"] = 11.82}},
    ["rbxassetid://11764928443"] = {name = "Gingerbread Sleigh", prices = {["default"] = 98.44}},
    ["rbxassetid://11706055135"] = {name = "Husky Sled", prices = {["default"] = 32.45}},
    ["rbxassetid://11466900358"] = {name = "Icebreaker Ship", prices = {["default"] = 2.1}},
    ["rbxassetid://11768005537"] = {name = "Ice Plane", prices = {["default"] = 10.45}},
    ["rbxassetid://11706157454"] = {name = "Snowblower Toboggan", prices = {["default"] = 3.94}},
    ["rbxassetid://11582939967"] = {name = "Strawberry Shortcake Skates", prices = {["default"] = 37.41}},
    ["rbxassetid://11582928541"] = {name = "Strawberry Shortcake Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807321"] = {name = "Witch's Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1509321524"] = {name = "Wood Scooter", prices = {["default"] = 6.23}},
    ["rbxassetid://1306899055"] = {name = "Wood Skateboard", prices = {["default"] = 65.63}},
    ["rbxassetid://4361544852"] = {name = "Airplane Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4797806115"] = {name = "Angelic Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671618"] = {name = "Anna Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://4712355837"] = {name = "Astro Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4115251996"] = {name = "Axe Rattle", prices = {["default"] = 3.92}},
    ["rbxassetid://2657667102"] = {name = "Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779116"] = {name = "Balloons", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779170"] = {name = "Banana Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://3009779233"] = {name = "Banana Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248143"] = {name = "Banjo", prices = {["default"] = 2.63}},
    ["rbxassetid://4470749845"] = {name = "Bauble Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468615"] = {name = "Briefcase Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907018"] = {name = "Bubblegum Machine Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046064"] = {name = "Bunny Plush", prices = {["default"] = 3.93}},
    ["rbxassetid://4470749083"] = {name = "Candle", prices = {["default"] = 2.1}},
    ["rbxassetid://6710107927"] = {name = "Candy Cannon", prices = {["default"] = 6562.5}},
    ["rbxassetid://3082046250"] = {name = "Carrot Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035756"] = {name = "Cat Plush", prices = {["default"] = 16.96}},
    ["rbxassetid://3009779289"] = {name = "Caticorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3082047003"] = {name = "Chick Plush", prices = {["default"] = 6.55}},
    ["rbxassetid://3082046215"] = {name = "Chocolate Bunny Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://1257271764"] = {name = "Christmas Cat Rattle", prices = {["default"] = 2.33}},
    ["rbxassetid://1257273388"] = {name = "Christmas Doge Rattle", prices = {["default"] = 11.69}},
    ["rbxassetid://4470749153"] = {name = "Cookie Dough Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://10979219546"] = {name = "Cotton Candy Stand", prices = {["default"] = 2.63}},
    ["rbxassetid://4115248463"] = {name = "Creepy Balloon", prices = {["default"] = 2.61}},
    ["rbxassetid://2408035767"] = {name = "Croc Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://4115248599"] = {name = "Crossbow Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468734"] = {name = "Cymbal Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://4822522594"] = {name = "Dandelion Propeller", prices = {["default"] = 2.55}},
    ["rbxassetid://4797806584"] = {name = "Didgeridoo", prices = {["default"] = 2}},
    ["rbxassetid://3009779323"] = {name = "Donut Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3454109877"] = {name = "Donut Throw Toy", prices = {["default"] = 58.64}},
    ["rbxassetid://3486907555"] = {name = "Dragon Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779349"] = {name = "Duck Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046102"] = {name = "Easter Bunny Plush", prices = {["default"] = 3.92}},
    ["rbxassetid://1555803323"] = {name = "Egg Rattle", prices = {["default"] = 6.25}},
    ["rbxassetid://2408051109"] = {name = "Elephant Plush", prices = {["default"] = 4.24}},
    ["rbxassetid://4470750254"] = {name = "Elf Plush", prices = {["default"] = 5.23}},
    ["rbxassetid://2657668953"] = {name = "Elf Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://5882028408"] = {name = "Eyeball Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035763"] = {name = "Fancy Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052395"] = {name = "Fancy Umbrella", prices = {["default"] = 3.42}},
    ["rbxassetid://3009779377"] = {name = "Flower Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291815"] = {name = "Flying Broomstick", prices = {["default"] = 4445.99}},
    ["rbxassetid://3454109803"] = {name = "Football Throw Toy", prices = {["default"] = 2.56}},
    ["rbxassetid://7368042855"] = {name = "Galaxy Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749638"] = {name = "Gift Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://1310513344"] = {name = "Glider", prices = {["default"] = 27.46}},
    ["rbxassetid://6936627177"] = {name = "Golden Maned Unicorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3142180004"] = {name = "Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907282"] = {name = "Griffin Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://1419098937"] = {name = "Heart Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://1419099271"] = {name = "Heart Plushie", prices = {["default"] = 3.65}},
    ["rbxassetid://2848331436"] = {name = "Heart Rattle", prices = {["default"] = 53.48}},
    ["rbxassetid://2657670910"] = {name = "Horse Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://3818347838"] = {name = "Hotdog Stand", prices = {["default"] = 2.1}},
    ["rbxassetid://1555807694"] = {name = "Hugging Egg", prices = {["default"] = 91.88}},
    ["rbxassetid://4470749277"] = {name = "Ice Club Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779419"] = {name = "Ice Cream Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4361546643"] = {name = "Ice Cream Rattle", prices = {["default"] = 2}},
    ["rbxassetid://4470749342"] = {name = "Ice Pick Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052390"] = {name = "Inflatable Sword", prices = {["default"] = 2.63}},
    ["rbxassetid://2408051119"] = {name = "Jackhammer", prices = {["default"] = 3.92}},
    ["rbxassetid://3486908136"] = {name = "Kangaroo Pogo", prices = {["default"] = 2.63}},
    ["rbxassetid://4822522509"] = {name = "Lavender Bundle", prices = {["default"] = 2.1}},
    ["rbxassetid://3523677453"] = {name = "Lemonade Stand", prices = {["default"] = 2.1}},
    ["rbxassetid://6475613071"] = {name = "Lime Slice Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051107"] = {name = "Llama Plush", prices = {["default"] = 8.29}},
    ["rbxassetid://4661940658"] = {name = "Magic House Door", prices = {["default"] = 22.05}},
    ["rbxassetid://3009779472"] = {name = "Marsh Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779496"] = {name = "Marsh Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099190"] = {name = "Monkey Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099046"] = {name = "Monkey Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670913"] = {name = "Noob Balloon", prices = {["default"] = 2.84}},
    ["rbxassetid://3009779607"] = {name = "Octopus Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749788"] = {name = "Ornament Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670921"] = {name = "Phoenix Plush", prices = {["default"] = 6.55}},
    ["rbxassetid://7368034465"] = {name = "Pink Cat Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544972"] = {name = "Plunger Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051114"] = {name = "Puppy Plush", prices = {["default"] = 4.93}},
    ["rbxassetid://3082046011"] = {name = "Rabbit Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055079"] = {name = "Rainbow Wand", prices = {["default"] = 5.25}},
    ["rbxassetid://4470749750"] = {name = "Reindeer Leash", prices = {["default"] = 2.63}},
    ["rbxassetid://3009779583"] = {name = "Rocket Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749474"] = {name = "Santa Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750189"] = {name = "Santa Rattle", prices = {["default"] = 2.61}},
    ["rbxassetid://5061468835"] = {name = "Scroll Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://6475612857"] = {name = "Shuttle Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5882028350"] = {name = "Skull Drum", prices = {["default"] = 5.25}},
    ["rbxassetid://4470749413"] = {name = "Sleigh Bells Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://6059308940"] = {name = "Snowball Launcher", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671626"] = {name = "Snowman Plush", prices = {["default"] = 2.61}},
    ["rbxassetid://4470749691"] = {name = "Snowman Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052387"] = {name = "Squid Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468930"] = {name = "Staff Ingredient", prices = {["default"] = 26.25}},
    ["rbxassetid://6768659222"] = {name = "Standard Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055085"] = {name = "Starpower Wand", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779638"] = {name = "Telescope Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4710374217"] = {name = "Tennis Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4464390422"] = {name = "Turkey Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://3977264097"] = {name = "Unicorn Leash", prices = {["default"] = 9.17}},
    ["rbxassetid://3570154347"] = {name = "Unicorn Plush", prices = {["default"] = 91.49}},
    ["rbxassetid://2408055086"] = {name = "Wooden Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4155284126"] = {name = "Zombie Buffalo Plush", prices = {["default"] = 15.1}},
    ["rbxassetid://4880426741"] = {name = "Adventurer's Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426585"] = {name = "Adventurer's Sword", prices = {["default"] = 4.61}},
    ["rbxassetid://5726048254"] = {name = "Amber Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973461"] = {name = "Angel Wings", prices = {["default"] = 859.27}},
    ["rbxassetid://6380734633"] = {name = "Antenna", prices = {["default"] = 2.1}},
    ["rbxassetid://4849972567"] = {name = "Aviators", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973554"] = {name = "Bat Wings", prices = {["default"] = 10.5}},
    ["rbxassetid://6380843886"] = {name = "Bee Hive", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734557"] = {name = "Bee Wings", prices = {["default"] = 3.91}},
    ["rbxassetid://4849973352"] = {name = "Beret", prices = {["default"] = 2}},
    ["rbxassetid://5881347869"] = {name = "Bewitched Hat", prices = {["default"] = 4.09}},
    ["rbxassetid://5415514537"] = {name = "Black 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415514707"] = {name = "Black Boots", prices = {["default"] = 32.82}},
    ["rbxassetid://5415514845"] = {name = "Black Cozy Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515017"] = {name = "Black Designer Backpack", prices = {["default"] = 11.71}},
    ["rbxassetid://4849975075"] = {name = "Black Fedora", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515284"] = {name = "Black Hightops", prices = {["default"] = 5.15}},
    ["rbxassetid://5415515507"] = {name = "Black Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426690"] = {name = "Black Scarf", prices = {["default"] = 12.91}},
    ["rbxassetid://5415515653"] = {name = "Black Sneakers", prices = {["default"] = 5.24}},
    ["rbxassetid://5444594385"] = {name = "Blue Butterfly Wings", prices = {["default"] = 27.5}},
    ["rbxassetid://4849980085"] = {name = "Blue Cat Ear Headphones", prices = {["default"] = 9.96}},
    ["rbxassetid://5415515800"] = {name = "Blue Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048365"] = {name = "Bone Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426624"] = {name = "Briefcase", prices = {["default"] = 2.1}},
    ["rbxassetid://6706595341"] = {name = "Bunny Ear Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975457"] = {name = "Buttoned Ushanka", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978837"] = {name = "Buzz Off! Skateboard", prices = {["default"] = 3.56}},
    ["rbxassetid://5415516304"] = {name = "Cassette", prices = {["default"] = 110.25}},
    ["rbxassetid://4849975557"] = {name = "Chef Hat", prices = {["default"] = 23.63}},
    ["rbxassetid://6380734302"] = {name = "Cherry Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6706591422"] = {name = "Chick Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://6706592723"] = {name = "Chick Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975633"] = {name = "Chicken Hat", prices = {["default"] = 13.13}},
    ["rbxassetid://4849972658"] = {name = "Clout Goggles", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975702"] = {name = "Conductor Hat", prices = {["default"] = 7.8}},
    ["rbxassetid://4936545219"] = {name = "Cutlass", prices = {["default"] = 10.06}},
    ["rbxassetid://4849972740"] = {name = "Cyborg Shades", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037745"] = {name = "Daisy Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7601648534"] = {name = "Eco Blue Reusable Bottle Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542826699"] = {name = "Eco Blue Solar Panel Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810947"] = {name = "Eco Brown Branch Headphones", prices = {["default"] = 12.64}},
    ["rbxassetid://7542815049"] = {name = "Eco Brown Hiking Backpack", prices = {["default"] = 156.22}},
    ["rbxassetid://7542816175"] = {name = "Eco Green Leaf Afro", prices = {["default"] = 2.1}},
    ["rbxassetid://7542816369"] = {name = "Eco Green Leaf Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810810"] = {name = "Eco Orange Leaf Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542820583"] = {name = "Eco Orange Maple Cape", prices = {["default"] = 4.88}},
    ["rbxassetid://7542810709"] = {name = "Eco Orange Maple Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542817978"] = {name = "Eco Orange Maple Leaf Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://7542823324"] = {name = "Eco Orange Pumpkin Eyepatch", prices = {["default"] = 2.1}},
    ["rbxassetid://7542824283"] = {name = "Eco Orange Pumpkin Pie Wings", prices = {["default"] = 11.27}},
    ["rbxassetid://7542813412"] = {name = "Eco Red Cranberry Branch Wings", prices = {["default"] = 5.3}},
    ["rbxassetid://7542821672"] = {name = "Eco Red Mushroom Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://6706593596"] = {name = "Egg Barrette", prices = {["default"] = 2.1}},
    ["rbxassetid://6706594347"] = {name = "Egg Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4850383048"] = {name = "Elf Hat", prices = {["default"] = 76.06}},
    ["rbxassetid://4849976006"] = {name = "Explorer Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495463"] = {name = "Eyepatch", prices = {["default"] = 3.68}},
    ["rbxassetid://6060998776"] = {name = "Festive Tree Hat", prices = {["default"] = 5.25}},
    ["rbxassetid://4853278462"] = {name = "Firey Aura", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979365"] = {name = "First Aid Bag", prices = {["default"] = 2.63}},
    ["rbxassetid://4849976218"] = {name = "Flamenco Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://6437127230"] = {name = "Flower Collar", prices = {["default"] = 5.07}},
    ["rbxassetid://6380734218"] = {name = "Flower Crown", prices = {["default"] = 5.15}},
    ["rbxassetid://5415517076"] = {name = "Flowery Hair Bow", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048455"] = {name = "Forgotten Flower", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734014"] = {name = "Froggy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://5415517473"] = {name = "Gold Chain", prices = {["default"] = 62.76}},
    ["rbxassetid://5415517604"] = {name = "Gold Circle Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://5415517745"] = {name = "Gold Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979471"] = {name = "Golden Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730894"] = {name = "Goth Shoes", prices = {["default"] = 100.58}},
    ["rbxassetid://4849976420"] = {name = "Green Lotus", prices = {["default"] = 2.1}},
    ["rbxassetid://7368039312"] = {name = "Growing Flower Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4489907389"] = {name = "Halo", prices = {["default"] = 1057.86}},
    ["rbxassetid://5444594659"] = {name = "Handheld", prices = {["default"] = 168.65}},
    ["rbxassetid://4849976512"] = {name = "Head Chef", prices = {["default"] = 157.99}},
    ["rbxassetid://5067924536"] = {name = "Head Tie", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037642"] = {name = "Headband", prices = {["default"] = 6.57}},
    ["rbxassetid://4849979572"] = {name = "Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521592"] = {name = "Hoop Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991420"] = {name = "Ice Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991330"] = {name = "Ice Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991245"] = {name = "Ice Wings", prices = {["default"] = 2.49}},
    ["rbxassetid://4849973617"] = {name = "Jade Moth Wings", prices = {["default"] = 6.54}},
    ["rbxassetid://4849979214"] = {name = "Jeff's Nametag", prices = {["default"] = 44.63}},
    ["rbxassetid://5415517859"] = {name = "Jetpack", prices = {["default"] = 3.94}},
    ["rbxassetid://5067924626"] = {name = "Kitsune Mask", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973992"] = {name = "Lavender Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730271"] = {name = "Leprechaun Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278902"] = {name = "Luggage", prices = {["default"] = 2.1}},
    ["rbxassetid://5067924890"] = {name = "Monkey King Crown", prices = {["default"] = 32.43}},
    ["rbxassetid://4849977086"] = {name = "Monocle", prices = {["default"] = 6.48}},
    ["rbxassetid://4849979887"] = {name = "Moon Tome", prices = {["default"] = 24.94}},
    ["rbxassetid://4849976759"] = {name = "Morion", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048545"] = {name = "Nautilus Shell Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976912"] = {name = "Ninja Headband", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037449"] = {name = "Orange Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727237"] = {name = "Orange Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977244"] = {name = "Party Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://5415523249"] = {name = "Pearl Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727177"] = {name = "Picnic Basket", prices = {["default"] = 2.63}},
    ["rbxassetid://5415518324"] = {name = "Pink 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518474"] = {name = "Pink Boots", prices = {["default"] = 5.24}},
    ["rbxassetid://5444594884"] = {name = "Pink Butterfly Wings", prices = {["default"] = 3.94}},
    ["rbxassetid://4849979637"] = {name = "Pink Cat Ear Headphones", prices = {["default"] = 40.69}},
    ["rbxassetid://5415518613"] = {name = "Pink Designer Backpack", prices = {["default"] = 4.85}},
    ["rbxassetid://4849972826"] = {name = "Pink Heart Glasses", prices = {["default"] = 57.75}},
    ["rbxassetid://5457768184"] = {name = "Pink Hightops", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518811"] = {name = "Pink Instant Camera", prices = {["default"] = 4.19}},
    ["rbxassetid://4849977427"] = {name = "Pink Lotus", prices = {["default"] = 2.1}},
    ["rbxassetid://5415520296"] = {name = "Pink Sneakers", prices = {["default"] = 2.63}},
    ["rbxassetid://4849977514"] = {name = "Pirate Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://5444711861"] = {name = "Platinum Tiara", prices = {["default"] = 7.85}},
    ["rbxassetid://4849977607"] = {name = "Propeller Hat", prices = {["default"] = 97.12}},
    ["rbxassetid://4849972928"] = {name = "Purple Heart Glasses", prices = {["default"] = 2.63}},
    ["rbxassetid://6380727007"] = {name = "Purple Masquerade Mask", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977695"] = {name = "Purple Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037362"] = {name = "Rain Boots", prices = {["default"] = 52.5}},
    ["rbxassetid://5415520831"] = {name = "Rain Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://7498079214"] = {name = "RB Battles Trophy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977830"] = {name = "Red Beanie", prices = {["default"] = 2.1}},
    ["rbxassetid://6380847814"] = {name = "Red Masquerade Mask", prices = {["default"] = 3.45}},
    ["rbxassetid://5415520972"] = {name = "Red Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521183"] = {name = "Red Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973276"] = {name = "Reindeer Antlers", prices = {["default"] = 3.93}},
    ["rbxassetid://4933495361"] = {name = "Respectful Mustache", prices = {["default"] = 49.69}},
    ["rbxassetid://8151013513"] = {name = "RGB Headset", prices = {["default"] = 2}},
    ["rbxassetid://4849978102"] = {name = "Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495425"] = {name = "Ruff", prices = {["default"] = 15.65}},
    ["rbxassetid://4849978200"] = {name = "Sailor Cap", prices = {["default"] = 52.49}},
    ["rbxassetid://4850382817"] = {name = "Santa Hat", prices = {["default"] = 354.38}},
    ["rbxassetid://5881348094"] = {name = "Scythe", prices = {["default"] = 2.15}},
    ["rbxassetid://4853278537"] = {name = "Shadow Aura", prices = {["default"] = 30.19}},
    ["rbxassetid://4849980009"] = {name = "Shadow Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973681"] = {name = "Shadow Wings", prices = {["default"] = 119.53}},
    ["rbxassetid://4849972466"] = {name = "Shark Fin", prices = {["default"] = 3.86}},
    ["rbxassetid://4849973100"] = {name = "Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521379"] = {name = "Silver Chain", prices = {["default"] = 2.1}},
    ["rbxassetid://4849974434"] = {name = "Spike Collar", prices = {["default"] = 10.49}},
    ["rbxassetid://6380723429"] = {name = "Strawberry Hat", prices = {["default"] = 52.37}},
    ["rbxassetid://4849976090"] = {name = "Sushi Skateboard", prices = {["default"] = 16.94}},
    ["rbxassetid://4849976985"] = {name = "Turtle Shell", prices = {["default"] = 3.89}},
    ["rbxassetid://4849978035"] = {name = "Watermelon Backpack", prices = {["default"] = 7.01}},
    ["rbxassetid://5415522308"] = {name = "White Designer Backpack", prices = {["default"] = 7.82}},
    ["rbxassetid://5415522533"] = {name = "White Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979019"] = {name = "Windup Key", prices = {["default"] = 10.49}},
    ["rbxassetid://4849977314"] = {name = "Witch Hat", prices = {["default"] = 2.63}},
    ["rbxassetid://4849978608"] = {name = "Wizard Hat", prices = {["default"] = 5.25}},
    ["rbxassetid://5415522859"] = {name = "Yellow Designer Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://5415522973"] = {name = "Yellow Instant Camera", prices = {["default"] = 2.1}},
    ["rbxassetid://5415523115"] = {name = "Yellow Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277758"] = {name = "Airplane Stroller", prices = {["default"] = 15.74}},
    ["rbxassetid://2657667120"] = {name = "Baby Basket Stroller", prices = {["default"] = 45.94}},
    ["rbxassetid://2761277454"] = {name = "Balloon Stroller", prices = {["default"] = 2.61}},
    ["rbxassetid://3009779202"] = {name = "Banana Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046286"] = {name = "Bunny Stroller", prices = {["default"] = 45.94}},
    ["rbxassetid://3009779260"] = {name = "Cannon Stroller", prices = {["default"] = 3.77}},
    ["rbxassetid://3269748269"] = {name = "Car Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6475616233"] = {name = "Catapult Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248341"] = {name = "Cauldron Stroller", prices = {["default"] = 5.25}},
    ["rbxassetid://2408051111"] = {name = "Cradle Stroller", prices = {["default"] = 35.44}},
    ["rbxassetid://4361544460"] = {name = "Crate Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3486905775"] = {name = "Dog House Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1408016951"] = {name = "Double Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1406692267"] = {name = "Droplet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277656"] = {name = "Duck Stroller", prices = {["default"] = 31.44}},
    ["rbxassetid://3082046174"] = {name = "Easter Egg Stroller", prices = {["default"] = 23.63}},
    ["rbxassetid://2761277703"] = {name = "Egg Stroller", prices = {["default"] = 1312.5}},
    ["rbxassetid://4822522123"] = {name = "Flower Stroller", prices = {["default"] = 5.71}},
    ["rbxassetid://3009779395"] = {name = "French Fries Stroller", prices = {["default"] = 5.25}},
    ["rbxassetid://3082046130"] = {name = "Half Egg Stroller", prices = {["default"] = 19.69}},
    ["rbxassetid://3486906113"] = {name = "Hatched Egg Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2848462165"] = {name = "Heart Stroller", prices = {["default"] = 216.57}},
    ["rbxassetid://6475613319"] = {name = "High Heel Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6967530077"] = {name = "Hover Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670917"] = {name = "Ice Cream Stroller", prices = {["default"] = 18.38}},
    ["rbxassetid://3486906383"] = {name = "Kangaroo Stroller", prices = {["default"] = 5.92}},
    ["rbxassetid://7368046225"] = {name = "Lunar Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936630605"] = {name = "Magic Carpet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936629525"] = {name = "Magic Moon Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6309085791"] = {name = "Palanquin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936631399"] = {name = "Pelican Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670918"] = {name = "Pizza Stroller", prices = {["default"] = 6.57}},
    ["rbxassetid://3009779443"] = {name = "Popsicle Stroller", prices = {["default"] = 3.94}},
    ["rbxassetid://6936628317"] = {name = "Princess Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://5882036757"] = {name = "Pumpkin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052388"] = {name = "Quad Stroller", prices = {["default"] = 222.5}},
    ["rbxassetid://2408035750"] = {name = "Race Car Stroller", prices = {["default"] = 63.65}},
    ["rbxassetid://6710108407"] = {name = "Rainbow Stroller", prices = {["default"] = 41.43}},
    ["rbxassetid://4470748252"] = {name = "Reindeer Stroller", prices = {["default"] = 15.74}},
    ["rbxassetid://8526099597"] = {name = "RGB Stroller", prices = {["default"] = 2}},
    ["rbxassetid://2981204560"] = {name = "Rocket Ship Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://13986982302"] = {name = "Shopping Cart Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936628967"] = {name = "Teacup Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2982964426"] = {name = "Throne Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671637"] = {name = "Trike Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544584"] = {name = "Triple Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277803"] = {name = "Unicorn Stroller", prices = {["default"] = 59.07}},
    ["rbxassetid://2466291803"] = {name = "Vampire Stroller", prices = {["default"] = 95.82}},
    ["rbxassetid://3066606234"] = {name = "Wheelbarrow Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://113061955717247"] = {name = "Admin Abuse Box", prices = {["default"] = 2.1}},
    ["rbxassetid://5888839551"] = {name = "Bat Box", prices = {["default"] = 64.98}},
    ["rbxassetid://4510471983"] = {name = "Golden Gift", prices = {["default"] = 1092.78}},
    ["rbxassetid://5057100696"] = {name = "Monkey Box", prices = {["default"] = 118.13}},
    ["rbxassetid://6240246974"] = {name = "Ox Box", prices = {["default"] = 7.88}},
    ["rbxassetid://4621220017"] = {name = "Rat Box", prices = {["default"] = 556.5}},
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