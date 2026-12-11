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
    ["rbxassetid://137637490639925"] = {name = "Royal Mistletroll", prices = {["default"] = 525, ["Fly"] = 985.32, ["Ride"] = 687.84, ["Fly|Ride"] = 789.11, ["Neon|Ride"] = 2813.52, ["Neon|Fly|Ride"] = 2362.5, ["Mega|Fly|Ride"] = 26250}},
    ["rbxassetid://140355753768438"] = {name = "Moonbeam Peacock", prices = {["default"] = 346.5, ["Ride"] = 408.19, ["Fly|Ride"] = 392.24, ["Neon|Ride"] = 2231.25, ["Neon|Fly|Ride"] = 2361.19, ["Mega|Fly|Ride"] = 6822.27}},
    ["rbxassetid://18117855573"] = {name = "Balloon Unicorn", prices = {["default"] = 6412.73, ["Ride"] = 5775, ["Fly|Ride"] = 4798.47, ["Neon|Fly|Ride"] = 19031.25, ["Mega|Fly|Ride"] = 63296.09}},
    ["rbxassetid://75782719698946"] = {name = "Red Dutch Guinea Pig", prices = {["default"] = 124.69, ["Ride"] = 169.89, ["Fly|Ride"] = 204.67, ["Neon"] = 682.47, ["Neon|Ride"] = 686.78, ["Neon|Fly|Ride"] = 1125.63, ["Mega|Fly|Ride"] = 2808.75}},
    ["rbxassetid://5067924142"] = {name = "Albino Monkey", prices = {["default"] = 518.44, ["Fly"] = 605.55, ["Ride"] = 561.24, ["Fly|Ride"] = 525, ["Neon|Ride"] = 2050.65, ["Neon|Fly|Ride"] = 1404.38, ["Mega|Fly|Ride"] = 4711.88}},
    ["rbxassetid://108312620331321"] = {name = "Villain Gibbon", prices = {["default"] = 7.7, ["Fly"] = 84.41, ["Ride"] = 28.07, ["Fly|Ride"] = 82.3, ["Neon"] = 39, ["Neon|Ride"] = 86.26, ["Neon|Fly|Ride"] = 146.65, ["Mega"] = 211.01, ["Mega|Ride"] = 459, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://17255958862"] = {name = "Alicorn", prices = {["default"] = 2.63, ["Fly"] = 36.53, ["Ride"] = 18.2, ["Fly|Ride"] = 59.63, ["Neon"] = 16.89, ["Neon|Fly"] = 70.7, ["Neon|Ride"] = 42.21, ["Neon|Fly|Ride"] = 97.39, ["Mega"] = 91.88, ["Mega|Fly"] = 303.19, ["Mega|Ride"] = 141.75, ["Mega|Fly|Ride"] = 242.82}},
    ["rbxassetid://90170598608675"] = {name = "Moonbeam Butterfly", prices = {["default"] = 87.94, ["Fly"] = 105, ["Ride"] = 288.75, ["Fly|Ride"] = 168.8, ["Neon"] = 544.69, ["Neon|Fly"] = 843.96, ["Neon|Ride"] = 603.75, ["Neon|Fly|Ride"] = 525, ["Mega"] = 1835.99, ["Mega|Ride"] = 1898.9, ["Mega|Fly|Ride"] = 2109.89}},
    ["rbxassetid://7126722445"] = {name = "Goldhorn", prices = {["default"] = 17.22, ["Fly"] = 45.93, ["Ride"] = 31.22, ["Fly|Ride"] = 79.36, ["Neon"] = 203.44, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 212.84, ["Mega"] = 2100, ["Mega|Ride"] = 2730, ["Mega|Fly|Ride"] = 743.08}},
    ["rbxassetid://13186021971"] = {name = "Cuddly Candle", prices = {["default"] = 11.82, ["Fly"] = 13.13, ["Ride"] = 27.57, ["Fly|Ride"] = 65.63, ["Neon"] = 125.55, ["Neon|Ride"] = 91.8, ["Neon|Fly|Ride"] = 196.88, ["Mega|Ride"] = 687.84, ["Mega|Fly|Ride"] = 507.02}},
    ["rbxassetid://14146196672"] = {name = "Gargoyle", prices = {["default"] = 27.98, ["Fly"] = 137.76, ["Ride"] = 42, ["Fly|Ride"] = 81.03, ["Neon"] = 222.7, ["Neon|Ride"] = 161.44, ["Neon|Fly|Ride"] = 308.44, ["Mega|Ride"] = 937.85, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://129762233626342"] = {name = "Royal Moon Egg", prices = {["default"] = 56.91}},
    ["rbxassetid://89693546199400"] = {name = "Cupid Dragon", prices = {["default"] = 338.62, ["Fly"] = 387.19, ["Ride"] = 328.13, ["Fly|Ride"] = 342.05, ["Neon|Fly|Ride"] = 1385.94, ["Mega|Fly|Ride"] = 4009.69}},
    ["rbxassetid://8665606875"] = {name = "Dancing Dragon", prices = {["default"] = 105, ["Fly"] = 105, ["Ride"] = 102.38, ["Fly|Ride"] = 118.13, ["Neon"] = 1407.3, ["Neon|Ride"] = 454.7, ["Neon|Fly|Ride"] = 420, ["Mega"] = 1837.5, ["Mega|Fly|Ride"] = 1856.65}},
    ["rbxassetid://110411427278536"] = {name = "Huntsman Robin", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Fly|Ride"] = 84.96, ["Neon"] = 14.44, ["Neon|Ride"] = 57.75, ["Mega"] = 91.87, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 281.69}},
    ["rbxassetid://10925517718"] = {name = "Lava Dragon", prices = {["default"] = 123.72, ["Fly"] = 122.19, ["Ride"] = 118.13, ["Fly|Ride"] = 131.14, ["Neon"] = 612.97, ["Neon|Ride"] = 521.03, ["Neon|Fly|Ride"] = 412.48, ["Mega|Fly|Ride"] = 1898.9}},
    ["rbxassetid://4797806482"] = {name = "Diamond Griffin", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 18.38, ["Fly|Ride"] = 34.8, ["Neon"] = 16.43, ["Neon|Fly"] = 105.51, ["Neon|Ride"] = 44.33, ["Neon|Fly|Ride"] = 105, ["Mega"] = 129.94, ["Mega|Ride"] = 281.69, ["Mega|Fly|Ride"] = 2531.86}},
    ["rbxassetid://122648024705835"] = {name = "Scarebear", prices = {["default"] = 22.32, ["Fly"] = 65.63, ["Ride"] = 35.07, ["Fly|Ride"] = 103.29, ["Neon"] = 124.69, ["Neon|Ride"] = 122.81, ["Neon|Fly|Ride"] = 229.69, ["Mega"] = 754.01, ["Mega|Ride"] = 616.27, ["Mega|Fly|Ride"] = 675.18}},
    ["rbxassetid://13104102169"] = {name = "Danger Egg", prices = {["default"] = 38.04}},
    ["rbxassetid://133163961974577"] = {name = "2D Doggy", prices = {["default"] = 42.94, ["Ride"] = 105, ["Neon"] = 302.36, ["Neon|Ride"] = 417.77, ["Mega|Fly|Ride"] = 3151.32}},
    ["rbxassetid://126071806166898"] = {name = "Evil Chick", prices = {["default"] = 8.34, ["Fly"] = 42.21, ["Ride"] = 21.84, ["Fly|Ride"] = 115.5, ["Neon"] = 61.69, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 68.57, ["Neon|Fly|Ride"] = 223.67, ["Mega"] = 1679.47, ["Mega|Ride"] = 217.88, ["Mega|Fly|Ride"] = 612.76}},
    ["rbxassetid://5721843247"] = {name = "Dodo", prices = {["default"] = 26.25, ["Fly"] = 84.4, ["Ride"] = 41.99, ["Fly|Ride"] = 72.19, ["Neon"] = 163.01, ["Neon|Fly"] = 211.01, ["Neon|Ride"] = 152.29, ["Neon|Fly|Ride"] = 210, ["Mega"] = 1681.32, ["Mega|Fly|Ride"] = 714}},
    ["rbxassetid://119640582603552"] = {name = "Violet Butterfly", prices = {["default"] = 42, ["Fly"] = 35.88, ["Ride"] = 39.04, ["Fly|Ride"] = 153.83, ["Neon"] = 141.38, ["Neon|Ride"] = 168.8, ["Neon|Fly|Ride"] = 341.25, ["Mega"] = 1914.02, ["Mega|Ride"] = 1242.73, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://16088264958"] = {name = "Volcanic Rhino", prices = {["default"] = 28.32, ["Ride"] = 22.32, ["Fly|Ride"] = 120.1, ["Neon"] = 276.41, ["Neon|Ride"] = 196.23, ["Neon|Fly|Ride"] = 281.69, ["Mega"] = 703.65, ["Mega|Ride"] = 744.79, ["Mega|Fly|Ride"] = 689.94}},
    ["rbxassetid://75251818654427"] = {name = "Apple Owl", prices = {["default"] = 41.88, ["Ride"] = 75.78, ["Fly|Ride"] = 104.46, ["Neon"] = 198.32, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 417.74, ["Mega|Ride"] = 3164.82, ["Mega|Fly|Ride"] = 1265.94}},
    ["rbxassetid://3181727433"] = {name = "Dragon", prices = {["default"] = 3.94, ["Fly"] = 20.05, ["Ride"] = 15.75, ["Fly|Ride"] = 31.49, ["Neon"] = 20.96, ["Neon|Fly"] = 39.87, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 70.74, ["Mega"] = 101.07, ["Mega|Fly"] = 162.05, ["Mega|Ride"] = 132.93, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://121496682360324"] = {name = "Sugar Axolotl", prices = {["default"] = 222.08, ["Ride"] = 282.19, ["Fly|Ride"] = 307.59, ["Neon"] = 1519.11, ["Neon|Ride"] = 1547.6, ["Neon|Fly|Ride"] = 1601.41, ["Mega"] = 10409.05, ["Mega|Fly|Ride"] = 5028.89}},
    ["rbxassetid://11694854226"] = {name = "Shetland Pony Light Brown", prices = {["default"] = 9, ["Ride"] = 31.49, ["Fly|Ride"] = 135.05, ["Neon"] = 223.67, ["Neon|Ride"] = 265.86, ["Neon|Fly|Ride"] = 315.45, ["Mega"] = 703.65, ["Mega|Ride"] = 478.95, ["Mega|Fly|Ride"] = 964.22}},
    ["rbxassetid://4797806957"] = {name = "Golden Unicorn", prices = {["default"] = 3.59, ["Fly"] = 28.46, ["Ride"] = 17.83, ["Fly|Ride"] = 32.82, ["Neon"] = 37.07, ["Neon|Fly"] = 112.9, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 242.65, ["Mega|Ride"] = 918, ["Mega|Fly|Ride"] = 300.48}},
    ["rbxassetid://110822620060051"] = {name = "Frost Phoenix", prices = {["default"] = 70.88, ["Fly"] = 99.18, ["Ride"] = 65.42, ["Fly|Ride"] = 105, ["Neon"] = 306.5, ["Neon|Ride"] = 281.69, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 1315.52, ["Mega|Ride"] = 1407.3, ["Mega|Fly|Ride"] = 1210.02}},
    ["rbxassetid://13894724323"] = {name = "Billy Goat", prices = {["default"] = 7.88, ["Ride"] = 26.24, ["Fly|Ride"] = 99.18, ["Neon"] = 59.07, ["Neon|Ride"] = 88.62, ["Neon|Fly|Ride"] = 207.38, ["Mega"] = 656.25, ["Mega|Ride"] = 688.5}},
    ["rbxassetid://123037843357105"] = {name = "Glormy Leo", prices = {["default"] = 154.98, ["Fly"] = 253.2, ["Ride"] = 211.01, ["Fly|Ride"] = 248.07, ["Neon"] = 982.16, ["Neon|Ride"] = 721.88, ["Neon|Fly|Ride"] = 638.07, ["Mega"] = 3269.25, ["Mega|Fly|Ride"] = 2428.13}},
    ["rbxassetid://12479078933"] = {name = "Southeast Asia Egg", prices = {["default"] = 24.92}},
    ["rbxassetid://122739780018633"] = {name = "Quetzalcoatl", prices = {["default"] = 2.63, ["Fly"] = 26.42, ["Ride"] = 13.13, ["Fly|Ride"] = 48.55, ["Neon"] = 14.01, ["Neon|Fly"] = 77.75, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 148.95, ["Mega|Fly"] = 168.8, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 290.09}},
    ["rbxassetid://70953296065239"] = {name = "Frostbite Bear", prices = {["default"] = 275.63, ["Ride"] = 341.25, ["Fly|Ride"] = 352.41, ["Neon"] = 5624.93, ["Neon|Ride"] = 1606.62, ["Neon|Fly|Ride"] = 1235.34, ["Mega"] = 12237.26, ["Mega|Ride"] = 51636.78, ["Mega|Fly|Ride"] = 6956.27}},
    ["rbxassetid://14978701948"] = {name = "Scarecrow Crow", prices = {["default"] = 5.25, ["Fly"] = 20.05, ["Ride"] = 26.12, ["Fly|Ride"] = 63.31, ["Neon"] = 39.89, ["Neon|Ride"] = 98.65, ["Neon|Fly|Ride"] = 210, ["Mega"] = 703.65, ["Mega|Fly"] = 1071.76, ["Mega|Ride"] = 517.99, ["Mega|Fly|Ride"] = 580.13}},
    ["rbxassetid://11191341630"] = {name = "Jousting Horse", prices = {["default"] = 72.19, ["Ride"] = 115.5, ["Fly|Ride"] = 145.52, ["Neon"] = 374.07, ["Neon|Ride"] = 544.69, ["Neon|Fly|Ride"] = 588.67, ["Mega|Ride"] = 6074.25, ["Mega|Fly|Ride"] = 1825.05}},
    ["rbxassetid://76801905892592"] = {name = "Royal Aztec Egg", prices = {["default"] = 31.5}},
    ["rbxassetid://98801943598121"] = {name = "Priceless Shrimp", prices = {["default"] = 11.63, ["Ride"] = 40.69, ["Fly|Ride"] = 262.5, ["Neon"] = 140.18, ["Neon|Ride"] = 225.78, ["Neon|Fly|Ride"] = 472.5, ["Mega"] = 400.88, ["Mega|Ride"] = 612.76, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://95214789806437"] = {name = "Aztec Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://18515755354"] = {name = "Cheetah", prices = {["default"] = 137.82, ["Ride"] = 215.22, ["Fly|Ride"] = 227.29, ["Neon|Ride"] = 420, ["Neon|Fly|Ride"] = 711.04, ["Mega"] = 1898.9, ["Mega|Ride"] = 1962.19, ["Mega|Fly|Ride"] = 1963.01}},
    ["rbxassetid://18117855114"] = {name = "Corn Doggo", prices = {["default"] = 92.27, ["Fly"] = 183.58, ["Ride"] = 112.45, ["Fly|Ride"] = 209.76, ["Neon"] = 262.5, ["Neon|Ride"] = 280.71, ["Neon|Fly|Ride"] = 514.13, ["Mega"] = 1750.88, ["Mega|Ride"] = 1501.39, ["Mega|Fly|Ride"] = 1468.69}},
    ["rbxassetid://8972175010"] = {name = "Woodland Egg", prices = {["default"] = 41.26}},
    ["rbxassetid://3710823011"] = {name = "Golden Penguin", prices = {["default"] = 45.94, ["Fly"] = 57.38, ["Ride"] = 39.38, ["Fly|Ride"] = 77.18, ["Neon|Ride"] = 617.64, ["Neon|Fly|Ride"] = 316.59, ["Mega"] = 1476.92, ["Mega|Fly|Ride"] = 1538.98}},
    ["rbxassetid://136490701345923"] = {name = "Glormy Crab", prices = {["default"] = 3.94, ["Fly"] = 42.21, ["Ride"] = 32.72, ["Fly|Ride"] = 105, ["Neon"] = 26.19, ["Neon|Ride"] = 114.77, ["Neon|Fly|Ride"] = 225.78, ["Mega"] = 114.35, ["Mega|Fly"] = 375.24, ["Mega|Ride"] = 212.63, ["Mega|Fly|Ride"] = 215.22}},
    ["rbxassetid://14782580581"] = {name = "Vampire Dragon", prices = {["default"] = 306.47, ["Fly"] = 300.57, ["Ride"] = 306.5, ["Fly|Ride"] = 308.44, ["Neon|Ride"] = 1337.67, ["Neon|Fly|Ride"] = 1066.56, ["Mega|Fly|Ride"] = 4113.38}},
    ["rbxassetid://88405494856204"] = {name = "Solaris", prices = {["default"] = 48.55, ["Fly"] = 94.14, ["Ride"] = 62.99, ["Fly|Ride"] = 108.67, ["Neon"] = 275.63, ["Neon|Ride"] = 245.49, ["Neon|Fly|Ride"] = 426.57, ["Mega|Fly|Ride"] = 1371.57}},
    ["rbxassetid://84468510887759"] = {name = "Orchid Butterfly", prices = {["default"] = 3657.48, ["Ride"] = 3150, ["Fly|Ride"] = 2887.5, ["Neon"] = 15305.5}},
    ["rbxassetid://11109286837"] = {name = "Lava Wolf", prices = {["default"] = 26.25, ["Fly"] = 225.78, ["Ride"] = 32.82, ["Fly|Ride"] = 103.4, ["Neon|Ride"] = 189.9, ["Neon|Fly|Ride"] = 306.37, ["Mega"] = 1898.9, ["Mega|Ride"] = 949.46, ["Mega|Fly|Ride"] = 916.13}},
    ["rbxassetid://12403863809"] = {name = "Albino Gorilla", prices = {["default"] = 66.57, ["Ride"] = 63.31, ["Fly|Ride"] = 90.75, ["Neon"] = 311.26, ["Neon|Ride"] = 298.52, ["Neon|Fly|Ride"] = 548.58, ["Mega"] = 6329.63, ["Mega|Ride"] = 1835.99, ["Mega|Fly|Ride"] = 3962.44}},
    ["rbxassetid://6060988121"] = {name = "Snow Owl", prices = {["default"] = 19.26, ["Fly"] = 52.71, ["Ride"] = 44.76, ["Fly|Ride"] = 91.88, ["Neon"] = 118.13, ["Neon|Ride"] = 116.49, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 605.55, ["Mega|Fly|Ride"] = 593.38}},
    ["rbxassetid://112630556645658"] = {name = "Moon Egg", prices = {["default"] = 7.87}},
    ["rbxassetid://10357473556"] = {name = "Golden Chow-Chow", prices = {["default"] = 37.99, ["Ride"] = 50.66, ["Fly|Ride"] = 153.72, ["Neon"] = 196.88, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 315, ["Mega|Fly|Ride"] = 1377}},
    ["rbxassetid://5721843384"] = {name = "Fossil Egg", prices = {["default"] = 31.49}},
    ["rbxassetid://92775688228060"] = {name = "Papa Moose", prices = {["default"] = 208.95, ["Ride"] = 315.45, ["Fly|Ride"] = 367.49, ["Neon|Ride"] = 801.76, ["Neon|Fly|Ride"] = 1160.44}},
    ["rbxassetid://12479991588"] = {name = "Frost Unicorn", prices = {["default"] = 675.18, ["Ride"] = 459.38, ["Fly|Ride"] = 599.05, ["Neon|Ride"] = 2813.52, ["Neon|Fly|Ride"] = 1968.75, ["Mega"] = 10549.35, ["Mega|Fly|Ride"] = 6120.7}},
    ["rbxassetid://9661880325"] = {name = "Zodiac Minion Egg", prices = {["default"] = 8.54}},
    ["rbxassetid://7126719832"] = {name = "Phoenix", prices = {["default"] = 15.75, ["Fly"] = 38.43, ["Ride"] = 40.14, ["Fly|Ride"] = 57.63, ["Neon"] = 164.07, ["Neon|Fly"] = 183.64, ["Neon|Ride"] = 156.03, ["Neon|Fly|Ride"] = 168, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://119386690822810"] = {name = "Royal Fairytale Egg", prices = {["default"] = 11.81}},
    ["rbxassetid://4440866299"] = {name = "Crow", prices = {["default"] = 4734.79, ["Fly"] = 6329.63, ["Ride"] = 5389.13, ["Fly|Ride"] = 4265.63, ["Neon|Fly|Ride"] = 8531.25, ["Mega|Fly|Ride"] = 40187.76}},
    ["rbxassetid://4797806531"] = {name = "Diamond Unicorn", prices = {["default"] = 6.56, ["Fly"] = 35.88, ["Ride"] = 21.83, ["Fly|Ride"] = 50.88, ["Neon"] = 84.41, ["Neon|Ride"] = 36.75, ["Neon|Fly|Ride"] = 126, ["Mega"] = 328.13, ["Mega|Ride"] = 345.23, ["Mega|Fly|Ride"] = 352.3}},
    ["rbxassetid://88817325500927"] = {name = "Kraken", prices = {["default"] = 7.87, ["Ride"] = 52.5, ["Fly|Ride"] = 91.8, ["Neon"] = 63.31, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 306.38, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 459}},
    ["rbxassetid://9490243442"] = {name = "Diamond King Penguin", prices = {["default"] = 61.21, ["Fly"] = 131.25, ["Ride"] = 110.59, ["Fly|Ride"] = 183.58, ["Neon"] = 392.58, ["Neon|Ride"] = 422, ["Neon|Fly|Ride"] = 577.06, ["Mega|Fly|Ride"] = 1835.99}},
    ["rbxassetid://107787284008278"] = {name = "Primal Kaijunior", prices = {["default"] = 6.57, ["Ride"] = 37.49, ["Fly|Ride"] = 141.38, ["Neon"] = 52.5, ["Neon|Fly"] = 141.38, ["Neon|Ride"] = 65.54, ["Neon|Fly|Ride"] = 141.38, ["Mega"] = 1115.63, ["Mega|Ride"] = 466.3, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://4506837037"] = {name = "Arctic Reindeer", prices = {["default"] = 1836.49, ["Fly"] = 1506.75, ["Ride"] = 1509.26, ["Fly|Ride"] = 1575, ["Neon|Ride"] = 5345.37, ["Neon|Fly|Ride"] = 2969.08, ["Mega|Fly|Ride"] = 10198.07}},
    ["rbxassetid://4184878149"] = {name = "Bat Dragon", prices = {["default"] = 26250, ["Ride"] = 24806.25, ["Fly|Ride"] = 22726.59, ["Neon|Ride"] = 65625, ["Neon|Fly|Ride"] = 68702.12, ["Mega"] = 210000, ["Mega|Fly|Ride"] = 196921.52}},
    ["rbxassetid://118641789458122"] = {name = "Gilded Snake", prices = {["default"] = 10.5, ["Fly"] = 393.75, ["Ride"] = 49.61, ["Fly|Ride"] = 73.86, ["Neon"] = 112.46, ["Neon|Ride"] = 141.38, ["Neon|Fly|Ride"] = 311.21, ["Mega"] = 774.35, ["Mega|Ride"] = 737.42, ["Mega|Fly|Ride"] = 1023.75}},
    ["rbxassetid://71844856693163"] = {name = "Purrowl", prices = {["default"] = 2.05, ["Fly"] = 45.93, ["Ride"] = 19.69, ["Fly|Ride"] = 111.27, ["Neon"] = 12.39, ["Neon|Fly"] = 94.98, ["Neon|Ride"] = 44.63, ["Neon|Fly|Ride"] = 99.18, ["Mega"] = 87.94, ["Mega|Fly"] = 236.25, ["Mega|Ride"] = 170.07, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://7195311687"] = {name = "Mythic Egg", prices = {["default"] = 20.27}},
    ["rbxassetid://102330087609546"] = {name = "Fire Mare", prices = {["default"] = 3.93, ["Ride"] = 21.11, ["Fly|Ride"] = 141.38, ["Neon"] = 31.01, ["Neon|Ride"] = 108.89, ["Neon|Fly|Ride"] = 463.32, ["Mega"] = 172.66, ["Mega|Ride"] = 286.13, ["Mega|Fly|Ride"] = 383.15}},
    ["rbxassetid://16659215347"] = {name = "Candyfloss Chick", prices = {["default"] = 624.75, ["Ride"] = 636.69, ["Fly|Ride"] = 735, ["Neon|Ride"] = 2644.73, ["Neon|Fly|Ride"] = 2559.38, ["Mega|Fly|Ride"] = 10893.75}},
    ["rbxassetid://9281950769"] = {name = "Sugar Glider", prices = {["default"] = 984.38, ["Fly"] = 1124.58, ["Ride"] = 984.38, ["Fly|Ride"] = 1049.99, ["Neon|Fly|Ride"] = 3628.7}},
    ["rbxassetid://15485137935"] = {name = "Fleur De Ice", prices = {["default"] = 15.37, ["Fly"] = 45.38, ["Ride"] = 37.99, ["Fly|Ride"] = 68.23, ["Neon"] = 90.57, ["Neon|Ride"] = 105.51, ["Neon|Fly|Ride"] = 153.72, ["Mega"] = 525, ["Mega|Ride"] = 462, ["Mega|Fly|Ride"] = 560.18}},
    ["rbxassetid://6498256269"] = {name = "Ocean Egg", prices = {["default"] = 22.32}},
    ["rbxassetid://8704877940"] = {name = "Lavender Dragon", prices = {["default"] = 58.72, ["Fly"] = 73.47, ["Ride"] = 65.29, ["Fly|Ride"] = 103.99, ["Neon"] = 422, ["Neon|Ride"] = 301.88, ["Neon|Fly|Ride"] = 325.79, ["Mega|Fly|Ride"] = 1270.16}},
    ["rbxassetid://13685038182"] = {name = "Leviathan", prices = {["default"] = 43.78, ["Fly"] = 211.01, ["Ride"] = 73.5, ["Fly|Ride"] = 195.57, ["Neon"] = 420.15, ["Neon|Ride"] = 400.88, ["Neon|Fly|Ride"] = 765.32, ["Mega"] = 2125.94, ["Mega|Fly|Ride"] = 2231.25}},
    ["rbxassetid://4797806358"] = {name = "Diamond Dragon", prices = {["default"] = 2.49, ["Fly"] = 21, ["Ride"] = 16.49, ["Fly|Ride"] = 34.13, ["Neon"] = 39.35, ["Neon|Fly"] = 153.8, ["Neon|Ride"] = 70.35, ["Neon|Fly|Ride"] = 137.72, ["Mega"] = 265.86, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 379.84}},
    ["rbxassetid://5862774327"] = {name = "Cerberus", prices = {["default"] = 48.44, ["Fly"] = 66.76, ["Ride"] = 69.93, ["Fly|Ride"] = 106.31, ["Neon"] = 344.37, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 264.57, ["Mega|Ride"] = 1125.63, ["Mega|Fly|Ride"] = 965.66}},
    ["rbxassetid://74012786571707"] = {name = "Three Blind Mice", prices = {["default"] = 3.84, ["Ride"] = 28.86, ["Fly|Ride"] = 122.39, ["Neon"] = 22.32, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 563.36, ["Mega"] = 136.26, ["Mega|Fly"] = 1125.63, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 487.39}},
    ["rbxassetid://15931348363"] = {name = "Criosphinx", prices = {["default"] = 8.97, ["Fly"] = 49.61, ["Ride"] = 27.44, ["Fly|Ride"] = 75.97, ["Neon"] = 113.95, ["Neon|Ride"] = 84, ["Neon|Fly|Ride"] = 168.8, ["Mega"] = 377.99, ["Mega|Fly|Ride"] = 472.62}},
    ["rbxassetid://118278167134251"] = {name = "Influencer Gibbon", prices = {["default"] = 15.75, ["Ride"] = 28.49, ["Fly|Ride"] = 211.01, ["Neon"] = 157.5, ["Neon|Ride"] = 339.52, ["Neon|Fly|Ride"] = 196.88, ["Mega|Ride"] = 1505.41}},
    ["rbxassetid://17059982206"] = {name = "Dimorphodon", prices = {["default"] = 13.11, ["Fly"] = 28.35, ["Ride"] = 28.49, ["Fly|Ride"] = 60.93, ["Neon"] = 97.07, ["Neon|Ride"] = 62.99, ["Neon|Fly|Ride"] = 183.42, ["Mega"] = 1054.95, ["Mega|Ride"] = 449.42, ["Mega|Fly|Ride"] = 437.81}},
    ["rbxassetid://119212313534429"] = {name = "Giant Panda", prices = {["default"] = 4462.5, ["Ride"] = 4856.25, ["Fly|Ride"] = 5755.32, ["Neon"] = 35165.21, ["Neon|Fly|Ride"] = 19687.5}},
    ["rbxassetid://6060998707"] = {name = "Frost Fury", prices = {["default"] = 205.33, ["Fly"] = 237.41, ["Ride"] = 190.32, ["Fly|Ride"] = 215.25, ["Neon"] = 525, ["Neon|Fly"] = 577.5, ["Neon|Ride"] = 594.46, ["Neon|Fly|Ride"] = 534.19, ["Mega|Fly|Ride"] = 1706.25}},
    ["rbxassetid://88882779021298"] = {name = "Kitty Bat", prices = {["default"] = 18.38, ["Fly"] = 63.75, ["Ride"] = 43.31, ["Fly|Ride"] = 107.91, ["Neon"] = 55, ["Neon|Fly"] = 146.9, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 141.38, ["Mega"] = 238.44, ["Mega|Fly"] = 438.86, ["Mega|Ride"] = 234.26, ["Mega|Fly|Ride"] = 322.83}},
    ["rbxassetid://16441372760"] = {name = "Diamond Mahi Mahi", prices = {["default"] = 2.1, ["Ride"] = 16.89, ["Fly|Ride"] = 84.41, ["Neon"] = 26.25, ["Neon|Ride"] = 109.12, ["Mega"] = 208.89}},
    ["rbxassetid://3199974169"] = {name = "Royal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://84714602656867"] = {name = "Slimingo", prices = {["default"] = 23.07, ["Fly"] = 120.74, ["Ride"] = 36.75, ["Fly|Ride"] = 91.87, ["Neon"] = 112.88, ["Neon|Fly"] = 329.37, ["Neon|Ride"] = 114.77, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 320.77, ["Mega|Ride"] = 306.27, ["Mega|Fly|Ride"] = 341.25}},
    ["rbxassetid://3409443710"] = {name = "Giraffe", prices = {["default"] = 18571.88, ["Ride"] = 15395.63, ["Fly|Ride"] = 10762.5, ["Neon|Fly|Ride"] = 23625, ["Mega|Fly|Ride"] = 105493.48}},
    ["rbxassetid://121215031043780"] = {name = "Velocirooster", prices = {["default"] = 78.75, ["Fly"] = 197.29, ["Ride"] = 105, ["Fly|Ride"] = 131.25, ["Neon"] = 519.04, ["Neon|Ride"] = 419.88, ["Neon|Fly|Ride"] = 523.27, ["Mega"] = 2813.52, ["Mega|Fly|Ride"] = 1941.09}},
    ["rbxassetid://5067925034"] = {name = "Ninja Monkey", prices = {["default"] = 31.06, ["Fly"] = 459.38, ["Ride"] = 40.69, ["Fly|Ride"] = 68.31, ["Neon"] = 328.13, ["Neon|Fly"] = 459.05, ["Neon|Ride"] = 267.75, ["Neon|Fly|Ride"] = 328.13, ["Mega|Fly|Ride"] = 1210.02}},
    ["rbxassetid://10618035564"] = {name = "Baku", prices = {["default"] = 7.88, ["Ride"] = 15.75, ["Fly|Ride"] = 55.94, ["Neon"] = 37.99, ["Neon|Ride"] = 65.4, ["Neon|Fly|Ride"] = 141.38, ["Mega"] = 366.07, ["Mega|Ride"] = 263.26, ["Mega|Fly|Ride"] = 352.35}},
    ["rbxassetid://13665641282"] = {name = "Shark Puppy", prices = {["default"] = 355.95, ["Fly"] = 843.96, ["Ride"] = 402.52, ["Fly|Ride"] = 433.12, ["Neon"] = 1312.5, ["Neon|Ride"] = 1141.88, ["Neon|Fly|Ride"] = 1439.97, ["Mega|Fly|Ride"] = 4921.88}},
    ["rbxassetid://119447343321908"] = {name = "Tealwood Monster", prices = {["default"] = 3.93, ["Ride"] = 28.02, ["Fly|Ride"] = 78.75, ["Neon"] = 16.68, ["Neon|Ride"] = 76.91, ["Neon|Fly|Ride"] = 225.78, ["Mega"] = 96.17, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 728.44}},
    ["rbxassetid://85568505745239"] = {name = "Latte Kitsune", prices = {["default"] = 88.82, ["Ride"] = 117.18, ["Fly|Ride"] = 170.89, ["Neon"] = 462.6, ["Neon|Ride"] = 346.43, ["Neon|Fly|Ride"] = 426.56, ["Mega"] = 2177.95, ["Mega|Ride"] = 1547.6, ["Mega|Fly|Ride"] = 1463.39}},
    ["rbxassetid://3181727727"] = {name = "Griffin", prices = {["default"] = 8.9, ["Fly"] = 11.1, ["Ride"] = 13.49, ["Fly|Ride"] = 26.23, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 70.88, ["Mega"] = 2531.86, ["Mega|Fly|Ride"] = 406.23}},
    ["rbxassetid://4822753215"] = {name = "Golden Egg", prices = {["default"] = 6.22}},
    ["rbxassetid://116463571924920"] = {name = "Prismatic Butterfly", prices = {["default"] = 53.91, ["Fly"] = 157.49, ["Ride"] = 78.75, ["Fly|Ride"] = 525, ["Neon"] = 196.88, ["Neon|Fly"] = 357.63, ["Neon|Ride"] = 358.7, ["Neon|Fly|Ride"] = 408.56, ["Mega"] = 1970.63, ["Mega|Ride"] = 2231.25, ["Mega|Fly|Ride"] = 1491.7}},
    ["rbxassetid://8596153183"] = {name = "Chameleon", prices = {["default"] = 7.86, ["Ride"] = 33.3, ["Fly|Ride"] = 67.13, ["Neon"] = 74.82, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 144.15, ["Mega"] = 356.58, ["Mega|Ride"] = 350.25, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://110774856122162"] = {name = "Gemstone Egg", prices = {["default"] = 18.52}},
    ["rbxassetid://14892649590"] = {name = "Dire Stag", prices = {["default"] = 12.13, ["Fly"] = 210, ["Ride"] = 35.88, ["Fly|Ride"] = 137.76, ["Neon"] = 199.75, ["Neon|Ride"] = 153.8, ["Neon|Fly|Ride"] = 360.35, ["Mega"] = 1547.6, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 591.94}},
    ["rbxassetid://106744890070136"] = {name = "Oakee Wizard", prices = {["default"] = 3.86, ["Ride"] = 24.28, ["Neon"] = 13.12, ["Neon|Ride"] = 141.38, ["Neon|Fly|Ride"] = 321.57, ["Mega"] = 108.67, ["Mega|Ride"] = 252.15, ["Mega|Fly|Ride"] = 393.1}},
    ["rbxassetid://9938967576"] = {name = "Chocolate Chow-Chow", prices = {["default"] = 9.19, ["Ride"] = 22.32, ["Fly|Ride"] = 76.39, ["Neon"] = 59.71, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 209.94, ["Mega"] = 674.13, ["Mega|Ride"] = 306.38, ["Mega|Fly|Ride"] = 563.36}},
    ["rbxassetid://9174893483"] = {name = "Mechapup", prices = {["default"] = 280.88, ["Fly"] = 422, ["Ride"] = 262.45, ["Fly|Ride"] = 306.5, ["Neon|Fly|Ride"] = 1371.43, ["Mega|Fly|Ride"] = 6363.38}},
    ["rbxassetid://15292843858"] = {name = "Mecha Meow", prices = {["default"] = 31.49, ["Ride"] = 41.97, ["Fly|Ride"] = 128.71, ["Neon"] = 253.32, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 141.38, ["Mega"] = 754.3, ["Mega|Ride"] = 472.5, ["Mega|Fly|Ride"] = 680.31}},
    ["rbxassetid://15931200262"] = {name = "Cactus Friend", prices = {["default"] = 39.38, ["Ride"] = 44.61, ["Fly|Ride"] = 94.5, ["Neon"] = 198.34, ["Neon|Ride"] = 156.15, ["Neon|Fly|Ride"] = 228.37, ["Mega"] = 1224.38, ["Mega|Ride"] = 721.88, ["Mega|Fly|Ride"] = 1196.31}},
    ["rbxassetid://127221459636244"] = {name = "Strawberry Shortcake Ducky", prices = {["default"] = 24.44, ["Ride"] = 85.88, ["Fly|Ride"] = 144.38, ["Neon"] = 83.16, ["Neon|Ride"] = 166.06, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 324.75, ["Mega|Fly"] = 563.36, ["Mega|Ride"] = 441.26, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://4470748644"] = {name = "Frost Dragon", prices = {["default"] = 11253, ["Fly"] = 9846.78, ["Ride"] = 9846.78, ["Fly|Ride"] = 7218.75, ["Neon|Fly|Ride"] = 14371.88, ["Mega|Fly|Ride"] = 48876.19}},
    ["rbxassetid://15365667976"] = {name = "Chocolate Chip Bat Dragon", prices = {["default"] = 1632, ["Fly"] = 1836.49, ["Ride"] = 1509.38, ["Fly|Ride"] = 1546.13, ["Neon"] = 6329.63, ["Neon|Fly|Ride"] = 3536.04, ["Mega|Fly|Ride"] = 14371.88}},
    ["rbxassetid://16898343164"] = {name = "Pirate Ghost Capuchin Monkey", prices = {["default"] = 306.47, ["Ride"] = 387.19, ["Fly|Ride"] = 393.75, ["Neon"] = 1404.72, ["Neon|Ride"] = 1034.91, ["Neon|Fly|Ride"] = 1336.61, ["Mega"] = 14437.5, ["Mega|Fly|Ride"] = 6049.01}},
    ["rbxassetid://6404812772"] = {name = "Golden Ladybug", prices = {["default"] = 8.27, ["Fly"] = 14.43, ["Ride"] = 16.9, ["Fly|Ride"] = 35.88, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 170.62, ["Mega|Ride"] = 698.38, ["Mega|Fly|Ride"] = 569.29}},
    ["rbxassetid://95029455226760"] = {name = "Easter Bunny", prices = {["default"] = 3.4, ["Fly"] = 91.88, ["Ride"] = 28.49, ["Neon"] = 14.44, ["Neon|Ride"] = 78.75, ["Mega"] = 105.51, ["Mega|Ride"] = 131.24, ["Mega|Fly|Ride"] = 281.69}},
    ["rbxassetid://5307473113"] = {name = "Kitsune", prices = {["default"] = 20.79, ["Fly"] = 31.5, ["Ride"] = 29.87, ["Fly|Ride"] = 77.9, ["Neon|Fly"] = 184.63, ["Neon|Ride"] = 114.58, ["Neon|Fly|Ride"] = 157.5, ["Mega|Fly|Ride"] = 485.63}},
    ["rbxassetid://4797806780"] = {name = "Golden Dragon", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 14.44, ["Fly|Ride"] = 28.49, ["Neon"] = 15.7, ["Neon|Fly"] = 57.39, ["Neon|Ride"] = 34.44, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 160.13, ["Mega|Ride"] = 225.78, ["Mega|Fly|Ride"] = 220.5}},
    ["rbxassetid://135649428081307"] = {name = "Sakura Spirit", prices = {["default"] = 261.61, ["Fly"] = 288.75, ["Ride"] = 262.5, ["Fly|Ride"] = 261.44, ["Neon|Ride"] = 1000.13, ["Neon|Fly|Ride"] = 899.07, ["Mega|Fly|Ride"] = 4355.24}},
    ["rbxassetid://11109110190"] = {name = "White Amazon", prices = {["default"] = 14.44, ["Fly"] = 32.82, ["Ride"] = 27.57, ["Fly|Ride"] = 67.38, ["Neon"] = 113.93, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 131.25, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 521.07}},
    ["rbxassetid://9475753542"] = {name = "Golden Albatross", prices = {["default"] = 8.45, ["Fly"] = 28.49, ["Ride"] = 15.75, ["Fly|Ride"] = 32.82, ["Neon"] = 121.33, ["Neon|Fly"] = 112.9, ["Neon|Ride"] = 70.7, ["Neon|Fly|Ride"] = 126.6, ["Mega"] = 1575, ["Mega|Ride"] = 534.87, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://12778628831"] = {name = "Emperor Gorilla", prices = {["default"] = 451.53, ["Fly"] = 656.25, ["Ride"] = 506.39, ["Fly|Ride"] = 476.85, ["Neon|Ride"] = 2155.17, ["Mega|Ride"] = 6579.69, ["Mega|Fly|Ride"] = 5598.56}},
    ["rbxassetid://13672542902"] = {name = "Hot Doggo", prices = {["default"] = 1203.77, ["Ride"] = 1128.75, ["Fly|Ride"] = 1271.82, ["Neon"] = 4937.12, ["Neon|Ride"] = 3796.73, ["Neon|Fly|Ride"] = 3302.22, ["Mega|Fly|Ride"] = 14277.51}},
    ["rbxassetid://8070897995"] = {name = "Ice Golem", prices = {["default"] = 55.13, ["Fly"] = 67.53, ["Ride"] = 47.25, ["Fly|Ride"] = 83.16, ["Neon"] = 502.16, ["Neon|Ride"] = 340.75, ["Neon|Fly|Ride"] = 262.5, ["Mega|Fly|Ride"] = 1083.44}},
    ["rbxassetid://128225904426926"] = {name = "Rose Dragon", prices = {["default"] = 144.38, ["Fly"] = 222.7, ["Ride"] = 180.94, ["Fly|Ride"] = 189.09, ["Neon"] = 367.5, ["Neon|Fly"] = 734.47, ["Neon|Ride"] = 682.54, ["Neon|Fly|Ride"] = 628.29, ["Mega|Ride"] = 2813.52, ["Mega|Fly|Ride"] = 2926.41}},
    ["rbxassetid://13883274830"] = {name = "Pirate Hermit Crab", prices = {["default"] = 19.29, ["Ride"] = 33.66, ["Fly|Ride"] = 229.59, ["Neon"] = 394.56, ["Neon|Ride"] = 136.9, ["Neon|Fly|Ride"] = 240.54, ["Mega"] = 918, ["Mega|Ride"] = 918, ["Mega|Fly|Ride"] = 949.46}},
    ["rbxassetid://95213400890066"] = {name = "Diamond Hummingbird", prices = {["default"] = 153.82, ["Ride"] = 580.22, ["Fly|Ride"] = 597.19, ["Neon"] = 1543.39, ["Neon|Fly|Ride"] = 1687.91, ["Mega|Fly|Ride"] = 3826.88}},
    ["rbxassetid://10453528102"] = {name = "Diamond Butterfly", prices = {["default"] = 1509.38, ["Ride"] = 1697.05, ["Fly|Ride"] = 1601.25, ["Mega|Fly|Ride"] = 30448.5}},
    ["rbxassetid://12778628650"] = {name = "Astronaut Gorilla", prices = {["default"] = 27.55, ["Ride"] = 53.8, ["Fly|Ride"] = 141.38, ["Neon"] = 211.01, ["Neon|Ride"] = 420.93, ["Neon|Fly|Ride"] = 464.19, ["Mega"] = 1687.91, ["Mega|Ride"] = 2320.87, ["Mega|Fly|Ride"] = 1443.75}},
    ["rbxassetid://4708551306"] = {name = "Kangaroo", prices = {["default"] = 564.33, ["Ride"] = 610.3, ["Fly|Ride"] = 563.06, ["Neon|Ride"] = 1530.89, ["Neon|Fly|Ride"] = 1065.49, ["Mega|Fly|Ride"] = 2835}},
    ["rbxassetid://9542440966"] = {name = "Capricorn", prices = {["default"] = 34.38, ["Fly"] = 65.42, ["Ride"] = 39.38, ["Fly|Ride"] = 91.88, ["Neon"] = 192.02, ["Neon|Ride"] = 229.99, ["Neon|Fly|Ride"] = 183.58, ["Mega|Fly|Ride"] = 703.74}},
    ["rbxassetid://9678195673"] = {name = "Ancient Dragon", prices = {["default"] = 2.5, ["Fly"] = 22.32, ["Ride"] = 15.74, ["Fly|Ride"] = 28.49, ["Neon"] = 18.38, ["Neon|Fly"] = 49.12, ["Neon|Ride"] = 35.18, ["Neon|Fly|Ride"] = 73.43, ["Mega"] = 97.02, ["Mega|Ride"] = 188.99, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://132388343771587"] = {name = "Kelp Captain", prices = {["default"] = 33.37, ["Ride"] = 66.94, ["Fly|Ride"] = 244.13, ["Neon"] = 211.01, ["Neon|Ride"] = 506.39, ["Neon|Fly|Ride"] = 899.72, ["Mega"] = 1376.92, ["Mega|Fly|Ride"] = 918}},
    ["rbxassetid://15148532648"] = {name = "Werewolf", prices = {["default"] = 501.38, ["Fly"] = 612.93, ["Ride"] = 472.4, ["Fly|Ride"] = 515.91, ["Neon|Ride"] = 1989.92, ["Neon|Fly|Ride"] = 1442.32, ["Mega|Fly|Ride"] = 6176.66}},
    ["rbxassetid://86323568215409"] = {name = "Tortoiseshell Guinea Pig", prices = {["default"] = 432.08, ["Ride"] = 536.11, ["Fly|Ride"] = 616.88, ["Mega|Fly|Ride"] = 7804.42}},
    ["rbxassetid://5973019152"] = {name = "Robo Dog", prices = {["default"] = 10.01, ["Fly"] = 24.28, ["Ride"] = 21, ["Fly|Ride"] = 33.44, ["Neon"] = 76.93, ["Neon|Ride"] = 114.77, ["Neon|Fly|Ride"] = 78.75, ["Mega|Fly|Ride"] = 448.68}},
    ["rbxassetid://7734928470"] = {name = "Halloween Golden Mummy Cat", prices = {["default"] = 7.88, ["Ride"] = 19.67, ["Fly|Ride"] = 49.88, ["Neon"] = 56.98, ["Neon|Ride"] = 76.39, ["Neon|Fly|Ride"] = 150.93, ["Mega"] = 703.65, ["Mega|Ride"] = 352.35, ["Mega|Fly|Ride"] = 373.47}},
    ["rbxassetid://137429532189183"] = {name = "Fire Stallion", prices = {["default"] = 2.57, ["Ride"] = 23.16, ["Fly|Ride"] = 66.66, ["Neon"] = 12.47, ["Neon|Fly"] = 70.56, ["Neon|Ride"] = 36.74, ["Neon|Fly|Ride"] = 126, ["Mega"] = 109.88, ["Mega|Ride"] = 136.5, ["Mega|Fly|Ride"] = 280.63}},
    ["rbxassetid://7215324578"] = {name = "Axolotl", prices = {["default"] = 30.19, ["Fly"] = 46.44, ["Ride"] = 35.43, ["Fly|Ride"] = 70.62, ["Neon|Ride"] = 190.58, ["Neon|Fly|Ride"] = 229.48, ["Mega|Ride"] = 689.94, ["Mega|Fly|Ride"] = 720.54}},
    ["rbxassetid://111805565268081"] = {name = "Black Widow", prices = {["default"] = 26.25, ["Ride"] = 45.94, ["Fly|Ride"] = 126.6, ["Neon"] = 137.62, ["Neon|Ride"] = 253.2, ["Neon|Fly|Ride"] = 631.92, ["Mega|Ride"] = 977.82, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://103653773461193"] = {name = "Sunglider", prices = {["default"] = 7.33, ["Fly"] = 44.63, ["Ride"] = 27.18, ["Fly|Ride"] = 82.05, ["Neon"] = 52.5, ["Neon|Fly"] = 92.93, ["Neon|Ride"] = 82.3, ["Neon|Fly|Ride"] = 154.88, ["Mega"] = 393.75, ["Mega|Ride"] = 210, ["Mega|Fly|Ride"] = 398.75}},
    ["rbxassetid://6498256069"] = {name = "Shark", prices = {["default"] = 22.28, ["Fly"] = 70.47, ["Ride"] = 33.68, ["Fly|Ride"] = 81.38, ["Neon"] = 183.67, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 2100, ["Mega|Fly|Ride"] = 750.01}},
    ["rbxassetid://8663440945"] = {name = "Lunar Gold Tiger", prices = {["default"] = 3.41, ["Fly"] = 11.82, ["Ride"] = 13.13, ["Fly|Ride"] = 38.07, ["Neon"] = 27.44, ["Neon|Fly"] = 70.7, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 126.6, ["Mega"] = 1687.91, ["Mega|Ride"] = 459, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://94185217299816"] = {name = "Dracula Parrot", prices = {["default"] = 3.93, ["Fly"] = 41.11, ["Ride"] = 21, ["Fly|Ride"] = 131.25, ["Neon"] = 21.11, ["Neon|Fly"] = 153.8, ["Neon|Ride"] = 49.19, ["Neon|Fly|Ride"] = 144.38, ["Mega"] = 181.52, ["Mega|Fly"] = 1125.63, ["Mega|Ride"] = 170.46, ["Mega|Fly|Ride"] = 378.74}},
    ["rbxassetid://4621220431"] = {name = "Golden Rat", prices = {["default"] = 32.45, ["Fly"] = 32.82, ["Ride"] = 39.38, ["Fly|Ride"] = 68.25, ["Neon"] = 176.78, ["Neon|Ride"] = 204.68, ["Neon|Fly|Ride"] = 238.71, ["Mega|Fly|Ride"] = 814.53}},
    ["rbxassetid://11506045996"] = {name = "Strawberry Shortcake Bat Dragon", prices = {["default"] = 1672.13, ["Fly"] = 1862.44, ["Ride"] = 1574.97, ["Fly|Ride"] = 1509.38, ["Neon|Fly|Ride"] = 3502.58, ["Mega|Fly|Ride"] = 13518.75}},
    ["rbxassetid://11758583912"] = {name = "Winged Tiger", prices = {["default"] = 281.69, ["Fly"] = 436.2, ["Ride"] = 337.59, ["Fly|Ride"] = 433.12, ["Neon"] = 3061.33, ["Neon|Ride"] = 1706.25, ["Neon|Fly|Ride"] = 2105.66, ["Mega|Fly|Ride"] = 6956.25}},
    ["rbxassetid://101160794933271"] = {name = "Matcha Cat", prices = {["default"] = 182.44, ["Ride"] = 208.95, ["Fly|Ride"] = 287.7, ["Neon"] = 840, ["Neon|Ride"] = 1101.7, ["Neon|Fly|Ride"] = 1051.79, ["Mega|Fly|Ride"] = 4079.45}},
    ["rbxassetid://13892790514"] = {name = "Urban Egg", prices = {["default"] = 31.17}},
    ["rbxassetid://13104109574"] = {name = "Spinosaurus", prices = {["default"] = 22.18, ["Ride"] = 28.87, ["Fly|Ride"] = 107.91, ["Neon"] = 211.01, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 315.45, ["Mega"] = 1209.47, ["Mega|Fly|Ride"] = 1231.13}},
    ["rbxassetid://4115248712"] = {name = "Shadow Dragon", prices = {["default"] = 29538.18, ["Fly"] = 32812.5, ["Ride"] = 15093.75, ["Fly|Ride"] = 15645, ["Neon|Fly|Ride"] = 36748.69, ["Mega|Fly|Ride"] = 89250}},
    ["rbxassetid://71457697470071"] = {name = "Arctic Dusk Dragon", prices = {["default"] = 137.96, ["Fly"] = 238.43, ["Ride"] = 157.5, ["Fly|Ride"] = 196.88, ["Neon"] = 590.63, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 564.38, ["Mega"] = 3095.19, ["Mega|Ride"] = 2757.61, ["Mega|Fly|Ride"] = 1791.57}},
    ["rbxassetid://8566683457"] = {name = "Giant Gold Scarab", prices = {["default"] = 124.5, ["Ride"] = 137.13, ["Fly|Ride"] = 465.25, ["Neon|Fly|Ride"] = 1683.52}},
    ["rbxassetid://16116063171"] = {name = "Rainbow Dragon", prices = {["default"] = 90.23, ["Fly"] = 422, ["Ride"] = 87.83, ["Fly|Ride"] = 187.69, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 505.97, ["Mega"] = 14066.52, ["Mega|Ride"] = 1835.99, ["Mega|Fly|Ride"] = 2104.71}},
    ["rbxassetid://9938967130"] = {name = "Black Chow-Chow", prices = {["default"] = 11.82, ["Fly"] = 56.98, ["Ride"] = 26.25, ["Fly|Ride"] = 84.41, ["Neon"] = 78.75, ["Neon|Ride"] = 70.7, ["Neon|Fly|Ride"] = 216.57, ["Mega|Fly|Ride"] = 459}},
    ["rbxassetid://116467943923352"] = {name = "Haetae", prices = {["default"] = 3924.38, ["Ride"] = 3148.69, ["Fly|Ride"] = 3543.75, ["Neon|Fly|Ride"] = 28131.96, ["Mega|Fly|Ride"] = 70329.35}},
    ["rbxassetid://6531232495"] = {name = "Peacock", prices = {["default"] = 18.38, ["Fly"] = 36.93, ["Ride"] = 27.29, ["Fly|Ride"] = 51.19, ["Neon"] = 151.93, ["Neon|Ride"] = 149.81, ["Neon|Fly|Ride"] = 150.94, ["Mega|Ride"] = 461.02, ["Mega|Fly|Ride"] = 564.38}},
    ["rbxassetid://12557346746"] = {name = "Naga Dragon", prices = {["default"] = 25.27, ["Fly"] = 73.86, ["Ride"] = 37.99, ["Fly|Ride"] = 72.19, ["Neon"] = 563.36, ["Neon|Fly|Ride"] = 220.5, ["Mega"] = 1301.26, ["Mega|Fly|Ride"] = 1377}},
    ["rbxassetid://127697654557674"] = {name = "Candicorn", prices = {["default"] = 509.25, ["Fly"] = 626.64, ["Ride"] = 480.04, ["Fly|Ride"] = 550.36, ["Neon"] = 1666.88, ["Neon|Ride"] = 1180.08, ["Neon|Fly|Ride"] = 1286.25, ["Mega|Ride"] = 5061.59, ["Mega|Fly|Ride"] = 4331.25}},
    ["rbxassetid://4281674580"] = {name = "King Bee", prices = {["default"] = 8.82, ["Fly"] = 19.67, ["Ride"] = 21.04, ["Fly|Ride"] = 33.3, ["Neon"] = 95.82, ["Neon|Ride"] = 78.36, ["Neon|Fly|Ride"] = 97.39, ["Mega|Ride"] = 517.99, ["Mega|Fly|Ride"] = 439.69}},
    ["rbxassetid://17822543288"] = {name = "Blue Betta Fish", prices = {["default"] = 15.74, ["Ride"] = 21.11, ["Fly|Ride"] = 137.16, ["Neon"] = 70.7, ["Neon|Ride"] = 111.57, ["Neon|Fly|Ride"] = 126.6, ["Mega|Fly|Ride"] = 840}},
    ["rbxassetid://102300026415493"] = {name = "Moose Calf", prices = {["default"] = 58.48, ["Fly"] = 126.6, ["Ride"] = 126.6, ["Fly|Ride"] = 153.83, ["Neon"] = 730.05, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 462.46, ["Mega|Fly|Ride"] = 2107.77}},
    ["rbxassetid://78419574214060"] = {name = "Christmas Spirit", prices = {["default"] = 21, ["Fly"] = 96.03, ["Ride"] = 64.98, ["Fly|Ride"] = 118.13, ["Neon"] = 78.68, ["Neon|Fly"] = 156.15, ["Neon|Ride"] = 92.33, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 184.24, ["Mega|Fly"] = 596.71, ["Mega|Ride"] = 195.57, ["Mega|Fly|Ride"] = 345.19}},
    ["rbxassetid://130642623661179"] = {name = "Cryptid", prices = {["default"] = 3506.22, ["Ride"] = 3150, ["Fly|Ride"] = 3412.5, ["Neon"] = 12244.17, ["Neon|Ride"] = 16832.7, ["Neon|Fly|Ride"] = 7743.75, ["Mega"] = 63296.09, ["Mega|Fly|Ride"] = 30318.75}},
    ["rbxassetid://101130894252942"] = {name = "Peach Owl", prices = {["default"] = 30.81, ["Fly"] = 84.41, ["Ride"] = 49.61, ["Fly|Ride"] = 153.83, ["Neon"] = 131.14, ["Neon|Fly"] = 141.38, ["Neon|Ride"] = 155.67, ["Neon|Fly|Ride"] = 208.85, ["Mega|Fly"] = 1530.76, ["Mega|Fly|Ride"] = 1265.94}},
    ["rbxassetid://4440866649"] = {name = "Owl", prices = {["default"] = 5643.75, ["Ride"] = 7544.91, ["Fly|Ride"] = 5969.25, ["Neon|Fly|Ride"] = 11812.5, ["Mega|Fly|Ride"] = 56263.91}},
    ["rbxassetid://6836687169"] = {name = "Golden Griffin", prices = {["default"] = 2.1, ["Fly"] = 15.65, ["Ride"] = 10.5, ["Fly|Ride"] = 28.88, ["Neon"] = 11.82, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 36.75, ["Neon|Fly|Ride"] = 61.69, ["Mega"] = 141.38, ["Mega|Ride"] = 197.29, ["Mega|Fly|Ride"] = 422}},
    ["rbxassetid://76198828333546"] = {name = "Hippogriff", prices = {["default"] = 15.48, ["Fly"] = 22.98, ["Ride"] = 22.01, ["Fly|Ride"] = 42.3, ["Neon"] = 131.25, ["Neon|Fly"] = 416.72, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 165.37, ["Mega|Ride"] = 1286.93, ["Mega|Fly|Ride"] = 763.79}},
    ["rbxassetid://112567270488274"] = {name = "Crystal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://10695038557"] = {name = "Maneki-Neko", prices = {["default"] = 7.71, ["Ride"] = 18.38, ["Fly|Ride"] = 72.19, ["Neon"] = 82.64, ["Neon|Fly"] = 86.08, ["Neon|Ride"] = 82.3, ["Neon|Fly|Ride"] = 186.84, ["Mega|Ride"] = 488.45, ["Mega|Fly|Ride"] = 748.13}},
    ["rbxassetid://16911441596"] = {name = "Royal Capuchin Monkey", prices = {["default"] = 21.62, ["Fly"] = 112.27, ["Ride"] = 36.75, ["Fly|Ride"] = 78.75, ["Neon"] = 105, ["Neon|Ride"] = 163.21, ["Neon|Fly|Ride"] = 229.53, ["Mega"] = 735, ["Mega|Ride"] = 723.7, ["Mega|Fly|Ride"] = 674.73}},
    ["rbxassetid://6963387165"] = {name = "Cobra", prices = {["default"] = 8.71, ["Fly"] = 19.72, ["Ride"] = 13.13, ["Fly|Ride"] = 32.8, ["Neon"] = 107.91, ["Neon|Ride"] = 86.51, ["Neon|Fly|Ride"] = 110.14, ["Mega"] = 1126.7, ["Mega|Ride"] = 470.51, ["Mega|Fly|Ride"] = 612.76}},
    ["rbxassetid://3409444171"] = {name = "Safari Egg", prices = {["default"] = 7875}},
    ["rbxassetid://3743740864"] = {name = "Jungle Egg", prices = {["default"] = 2623.69}},
    ["rbxassetid://10321884333"] = {name = "Japan Egg", prices = {["default"] = 18.38}},
    ["rbxassetid://11109117895"] = {name = "Diamond Amazon", prices = {["default"] = 263.82, ["Fly"] = 323.89, ["Ride"] = 214.5, ["Fly|Ride"] = 278.52, ["Neon|Ride"] = 1687.91, ["Neon|Fly|Ride"] = 1687.91, ["Mega|Fly|Ride"] = 5345.37}},
    ["rbxassetid://102144672439627"] = {name = "Berry Cool Cube", prices = {["default"] = 13.13, ["Fly"] = 130.83, ["Ride"] = 35.44, ["Fly|Ride"] = 137.76, ["Neon"] = 91.88, ["Neon|Ride"] = 103.89, ["Neon|Fly|Ride"] = 261.64, ["Mega"] = 630, ["Mega|Ride"] = 472.5, ["Mega|Fly|Ride"] = 453.27}},
    ["rbxassetid://17183502626"] = {name = "Garden Egg", prices = {["default"] = 10.5}},
    ["rbxassetid://16722909609"] = {name = "Striped Eggy", prices = {["default"] = 15.75, ["Ride"] = 26.25, ["Neon"] = 262.5, ["Neon|Ride"] = 249.38, ["Mega"] = 1050, ["Mega|Fly"] = 841.85, ["Mega|Fly|Ride"] = 843.96}},
    ["rbxassetid://4440866155"] = {name = "Farm Egg", prices = {["default"] = 2295.57}},
    ["rbxassetid://88361277330582"] = {name = "Naughty Mistletroll", prices = {["default"] = 98.44, ["Ride"] = 145.6, ["Fly|Ride"] = 288.14, ["Neon"] = 688.73, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 840, ["Mega|Fly|Ride"] = 1238.51}},
    ["rbxassetid://12778919221"] = {name = "Yule Log Dog", prices = {["default"] = 62.99, ["Ride"] = 91.84, ["Fly|Ride"] = 358.14, ["Neon"] = 341.25, ["Neon|Ride"] = 249.38, ["Neon|Fly|Ride"] = 698.38, ["Mega|Ride"] = 1054.95, ["Mega|Fly|Ride"] = 1012.75}},
    ["rbxassetid://13104112588"] = {name = "Owlbear", prices = {["default"] = 153.72, ["Ride"] = 179.94, ["Fly|Ride"] = 243.78, ["Neon"] = 915.69, ["Neon|Ride"] = 864.94, ["Neon|Fly|Ride"] = 901.05, ["Mega|Fly|Ride"] = 2821.88}},
    ["rbxassetid://11192035130"] = {name = "Undead Jousting Horse", prices = {["default"] = 932.65, ["Fly"] = 2531.86, ["Ride"] = 945, ["Fly|Ride"] = 1054.95, ["Neon|Fly|Ride"] = 3281.25, ["Mega|Fly|Ride"] = 17582.61}},
    ["rbxassetid://106575933009346"] = {name = "Fairytale Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://96044273915258"] = {name = "Endangered Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://129993159377616"] = {name = "Peahen", prices = {["default"] = 11.43, ["Ride"] = 41.16, ["Fly|Ride"] = 84.41, ["Neon"] = 99.18, ["Neon|Ride"] = 315.45, ["Neon|Fly|Ride"] = 170.92, ["Mega"] = 918, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 522.2}},
    ["rbxassetid://12732812236"] = {name = "Tio De Nadal", prices = {["default"] = 316.5, ["Fly"] = 2100, ["Ride"] = 452.82, ["Fly|Ride"] = 386.12, ["Neon"] = 2489.66, ["Neon|Ride"] = 1575, ["Neon|Fly|Ride"] = 2531.86, ["Mega|Fly|Ride"] = 6329.63}},
    ["rbxassetid://13936755787"] = {name = "Wrapped Doll", prices = {["default"] = 35.44}},
    ["rbxassetid://136441478335419"] = {name = "Emberlight", prices = {["default"] = 11.58, ["Ride"] = 24.94, ["Fly|Ride"] = 107.91, ["Neon"] = 61.03, ["Neon|Ride"] = 147.27, ["Neon|Fly|Ride"] = 352.32, ["Mega"] = 334.25, ["Mega|Ride"] = 455.75, ["Mega|Fly|Ride"] = 445.05}},
    ["rbxassetid://17120184484"] = {name = "Rosy Maple Moth", prices = {["default"] = 7.87, ["Fly"] = 344.35, ["Ride"] = 20.65, ["Fly|Ride"] = 65.63, ["Neon"] = 36.93, ["Neon|Ride"] = 51.19, ["Neon|Fly|Ride"] = 176.18, ["Mega"] = 269.07, ["Mega|Ride"] = 451.53, ["Mega|Fly|Ride"] = 383.27}},
    ["rbxassetid://15932251755"] = {name = "Royal Desert Egg", prices = {["default"] = 57.36}},
    ["rbxassetid://8143039289"] = {name = "Golden Walrus", prices = {["default"] = 17.75, ["Ride"] = 28.3, ["Fly|Ride"] = 70.7, ["Neon"] = 105.51, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 205.73, ["Mega"] = 817.6, ["Mega|Ride"] = 1042.29, ["Mega|Fly|Ride"] = 1029.63}},
    ["rbxassetid://12187391973"] = {name = "Firefly", prices = {["default"] = 23.61, ["Fly"] = 26.25, ["Ride"] = 28.39, ["Fly|Ride"] = 73.47, ["Neon"] = 142.44, ["Neon|Fly"] = 139.27, ["Neon|Ride"] = 251.08, ["Neon|Fly|Ride"] = 179.36, ["Mega"] = 985.32, ["Mega|Ride"] = 814.42, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://3743647944"] = {name = "Parrot", prices = {["default"] = 8439.5, ["Fly"] = 12993.75, ["Ride"] = 6036.19, ["Fly|Ride"] = 4942.88, ["Neon|Fly|Ride"] = 9318.75, ["Mega|Fly|Ride"] = 35165.21}},
    ["rbxassetid://128454622445076"] = {name = "Dimension Drifter", prices = {["default"] = 5.25, ["Fly"] = 42.21, ["Ride"] = 20.34, ["Fly|Ride"] = 100.23, ["Neon"] = 32.68, ["Neon|Fly"] = 135.43, ["Neon|Ride"] = 56.98, ["Neon|Fly|Ride"] = 152.91, ["Mega"] = 269.7, ["Mega|Ride"] = 281.69, ["Mega|Fly|Ride"] = 382.65}},
    ["rbxassetid://15931761708"] = {name = "Desert Egg", prices = {["default"] = 18.19}},
    ["rbxassetid://17747001377"] = {name = "Majestic Pony", prices = {["default"] = 94.77, ["Fly"] = 373.47, ["Ride"] = 117.11, ["Fly|Ride"] = 183.75, ["Neon"] = 577.06, ["Neon|Ride"] = 427.6, ["Neon|Fly|Ride"] = 498.75, ["Mega"] = 2231.25, ["Mega|Fly|Ride"] = 2088.44}},
    ["rbxassetid://94487786469241"] = {name = "Vanilla Penguin", prices = {["default"] = 51.18, ["Fly"] = 157.5, ["Ride"] = 96.02, ["Fly|Ride"] = 173.25, ["Neon"] = 183.75, ["Neon|Ride"] = 195.83, ["Neon|Fly|Ride"] = 335.49, ["Mega"] = 1111.91, ["Mega|Ride"] = 1121.42, ["Mega|Fly|Ride"] = 951.57}},
    ["rbxassetid://6498256211"] = {name = "Octopus", prices = {["default"] = 15.42, ["Fly"] = 70.88, ["Ride"] = 27.2, ["Fly|Ride"] = 67.52, ["Neon"] = 99.18, ["Neon|Ride"] = 102.38, ["Neon|Fly|Ride"] = 154.44, ["Mega"] = 590.63, ["Mega|Ride"] = 703.65, ["Mega|Fly|Ride"] = 631.05}},
    ["rbxassetid://110654583245787"] = {name = "Sea Turtle", prices = {["default"] = 5.25, ["Fly"] = 32.55, ["Ride"] = 18.38, ["Fly|Ride"] = 85.03, ["Neon"] = 15.26, ["Neon|Fly"] = 153.8, ["Neon|Ride"] = 39.26, ["Neon|Fly|Ride"] = 105, ["Mega"] = 110.23, ["Mega|Fly"] = 918.75, ["Mega|Ride"] = 141.38, ["Mega|Fly|Ride"] = 241.5}},
    ["rbxassetid://8596147681"] = {name = "Squid", prices = {["default"] = 7.7, ["Fly"] = 126.6, ["Ride"] = 24.4, ["Fly|Ride"] = 71.67, ["Neon"] = 56.97, ["Neon|Ride"] = 94.96, ["Neon|Fly|Ride"] = 128.16, ["Mega"] = 433.13, ["Mega|Ride"] = 395.79, ["Mega|Fly|Ride"] = 535.92}},
    ["rbxassetid://9226723356"] = {name = "Winged Horse", prices = {["default"] = 15.85, ["Fly"] = 19.69, ["Ride"] = 21, ["Fly|Ride"] = 39.38, ["Neon"] = 138.21, ["Neon|Fly"] = 168.8, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 120.82, ["Mega|Fly|Ride"] = 520.97}},
    ["rbxassetid://4733386633"] = {name = "Aussie Egg", prices = {["default"] = 183.75}},
    ["rbxassetid://121951206021245"] = {name = "Kiwi Kiwi", prices = {["default"] = 8.87, ["Ride"] = 42.21, ["Fly|Ride"] = 111.57, ["Neon"] = 73.45, ["Neon|Fly|Ride"] = 703.65, ["Mega"] = 492.19, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 629.29}},
    ["rbxassetid://9602676771"] = {name = "Diamond Albatross", prices = {["default"] = 122.39, ["Ride"] = 156.44, ["Fly|Ride"] = 141.38, ["Neon|Ride"] = 1407.3}},
    ["rbxassetid://79965389436178"] = {name = "Sushi Penguin", prices = {["default"] = 36.38, ["Fly"] = 126.6, ["Ride"] = 63.68, ["Fly|Ride"] = 141.38, ["Neon"] = 229.69, ["Neon|Ride"] = 280.62, ["Neon|Fly|Ride"] = 459.05, ["Mega"] = 721.87, ["Mega|Ride"] = 953.37, ["Mega|Fly|Ride"] = 826.88}},
    ["rbxassetid://126930507653265"] = {name = "Grim Dragon", prices = {["default"] = 609.77, ["Fly"] = 631.92, ["Ride"] = 626.64, ["Fly|Ride"] = 603.06, ["Neon|Ride"] = 2100, ["Neon|Fly|Ride"] = 1575, ["Mega|Fly|Ride"] = 7595.55}},
    ["rbxassetid://87328715505907"] = {name = "Silverback Gorilla", prices = {["default"] = 204.26, ["Ride"] = 210, ["Fly|Ride"] = 311.06, ["Neon"] = 945, ["Neon|Ride"] = 918.08, ["Neon|Fly|Ride"] = 994.82, ["Mega"] = 8299.19, ["Mega|Fly|Ride"] = 4640.67}},
    ["rbxassetid://12733311267"] = {name = "Fool Egg", prices = {["default"] = 64.98}},
    ["rbxassetid://139472202653768"] = {name = "Admin Abuse Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://8938702589"] = {name = "Hawk", prices = {["default"] = 7.76, ["Fly"] = 26.24, ["Ride"] = 21.11, ["Fly|Ride"] = 48.57, ["Neon"] = 39.38, ["Neon|Ride"] = 86.51, ["Neon|Fly|Ride"] = 105, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 438.86}},
    ["rbxassetid://8938703243"] = {name = "Fallow Deer", prices = {["default"] = 288.73, ["Fly"] = 534.87, ["Ride"] = 313.69, ["Fly|Ride"] = 380.63, ["Neon|Ride"] = 1115.63, ["Neon|Fly|Ride"] = 1048.69, ["Mega|Ride"] = 3586.79, ["Mega|Fly|Ride"] = 3478.13}},
    ["rbxassetid://4822753124"] = {name = "Diamond Egg", prices = {["default"] = 7.88}},
    ["rbxassetid://114823420678686"] = {name = "Dragonfruit Fox", prices = {["default"] = 61.99, ["Fly"] = 141.38, ["Ride"] = 97.19, ["Fly|Ride"] = 200.34, ["Neon"] = 290.09, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 359.89, ["Neon|Fly|Ride"] = 406.88, ["Mega"] = 1147.07, ["Mega|Ride"] = 1365.1, ["Mega|Fly|Ride"] = 1331.55}},
    ["rbxassetid://102844319137806"] = {name = "Pineapple Owl", prices = {["default"] = 140.18, ["Ride"] = 141.38, ["Fly|Ride"] = 208.69, ["Neon"] = 948.41, ["Neon|Fly"] = 983.21, ["Neon|Ride"] = 983.21, ["Neon|Fly|Ride"] = 799.99}},
    ["rbxassetid://82296650763619"] = {name = "Angus Bull", prices = {["default"] = 3.72, ["Fly"] = 107.91, ["Ride"] = 21.12, ["Fly|Ride"] = 94.96, ["Neon"] = 31.17, ["Neon|Ride"] = 61.88, ["Mega"] = 163.53, ["Mega|Ride"] = 210.24, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://12917347755"] = {name = "Sunrise Duckling", prices = {["default"] = 11.7, ["Fly"] = 58.04, ["Ride"] = 20.68, ["Fly|Ride"] = 99.18, ["Neon"] = 65.63, ["Neon|Ride"] = 114.71, ["Neon|Fly|Ride"] = 169.85, ["Mega"] = 249.38, ["Mega|Ride"] = 281.69, ["Mega|Fly|Ride"] = 547.53}},
    ["rbxassetid://139217275750567"] = {name = "Winter Buck", prices = {["default"] = 9.85, ["Fly"] = 31.01, ["Ride"] = 36.93, ["Fly|Ride"] = 120.75, ["Neon"] = 164.07, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 315, ["Mega|Ride"] = 398.06, ["Mega|Fly|Ride"] = 765.38}},
    ["rbxassetid://114331718573822"] = {name = "Mochi Meow", prices = {["default"] = 3.94, ["Fly"] = 337.59, ["Ride"] = 27.57, ["Fly|Ride"] = 119.21, ["Neon"] = 17.07, ["Neon|Fly"] = 229.53, ["Neon|Ride"] = 46.73, ["Neon|Fly|Ride"] = 141.47, ["Mega"] = 97.13, ["Mega|Fly"] = 257.42, ["Mega|Ride"] = 122.28, ["Mega|Fly|Ride"] = 229.69}},
    ["rbxassetid://112560568221286"] = {name = "Strawberry Penguin", prices = {["default"] = 336, ["Fly"] = 416.72, ["Ride"] = 262.5, ["Fly|Ride"] = 421.41, ["Neon|Ride"] = 1603.88, ["Neon|Fly|Ride"] = 1704.94, ["Mega|Fly|Ride"] = 5552.14}},
    ["rbxassetid://116818749091454"] = {name = "Dango Penguins", prices = {["default"] = 31.66, ["Fly"] = 180.41, ["Ride"] = 89.6, ["Fly|Ride"] = 201.51, ["Neon"] = 207.38, ["Neon|Ride"] = 261.19, ["Neon|Fly|Ride"] = 408.28, ["Mega"] = 875, ["Mega|Ride"] = 1054.95, ["Mega|Fly|Ride"] = 1140.81}},
    ["rbxassetid://12480100169"] = {name = "Tree Kangaroo", prices = {["default"] = 52.5, ["Fly"] = 167.45, ["Ride"] = 70.44, ["Fly|Ride"] = 141.38, ["Neon|Ride"] = 281.69, ["Neon|Fly|Ride"] = 388.5, ["Mega"] = 1591.58, ["Mega|Ride"] = 1637.48, ["Mega|Fly|Ride"] = 1286.25}},
    ["rbxassetid://75106733244906"] = {name = "Golden Hummingbird", prices = {["default"] = 15.84, ["Fly"] = 65.63, ["Ride"] = 33.77, ["Fly|Ride"] = 280.63, ["Neon|Ride"] = 582.99, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://76354526914534"] = {name = "Frostclaw", prices = {["default"] = 7.87, ["Ride"] = 26.25, ["Fly|Ride"] = 70.7, ["Neon"] = 85.32, ["Neon|Ride"] = 97.07, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 353.07, ["Mega|Fly"] = 525, ["Mega|Ride"] = 353.07, ["Mega|Fly|Ride"] = 422}},
    ["rbxassetid://121712578077668"] = {name = "Blue Whale", prices = {["default"] = 2.1, ["Fly"] = 52.77, ["Ride"] = 16.89, ["Fly|Ride"] = 54.87, ["Neon"] = 11.7, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 30.98, ["Neon|Fly|Ride"] = 109.33, ["Mega"] = 101.35, ["Mega|Fly"] = 183.61, ["Mega|Ride"] = 115.5, ["Mega|Fly|Ride"] = 182}},
    ["rbxassetid://76035105070441"] = {name = "Fairy Bat Dragon", prices = {["default"] = 840.94, ["Fly"] = 787.5, ["Ride"] = 816.38, ["Fly|Ride"] = 804.57, ["Neon"] = 2462.23, ["Neon|Ride"] = 2625, ["Neon|Fly|Ride"] = 1836.19, ["Mega|Fly|Ride"] = 6606.02}},
    ["rbxassetid://105346917979221"] = {name = "Aurora Fox", prices = {["default"] = 183.75, ["Fly"] = 237.38, ["Ride"] = 173.52, ["Fly|Ride"] = 196.88, ["Neon"] = 816.54, ["Neon|Ride"] = 774.14, ["Neon|Fly|Ride"] = 698.77, ["Mega"] = 10549.35, ["Mega|Ride"] = 5814.32, ["Mega|Fly|Ride"] = 2641.84}},
    ["rbxassetid://120475294381736"] = {name = "Glormy Hound", prices = {["default"] = 81.36, ["Fly"] = 125.55, ["Ride"] = 102.38, ["Fly|Ride"] = 150.25, ["Neon"] = 268.62, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 459.38, ["Mega|Ride"] = 1265.94, ["Mega|Fly|Ride"] = 1445.64}},
    ["rbxassetid://15570696642"] = {name = "Glacier Kitsune", prices = {["default"] = 137.82, ["Fly"] = 311.21, ["Ride"] = 138.39, ["Fly|Ride"] = 163.14, ["Neon"] = 759.56, ["Neon|Fly|Ride"] = 772.23, ["Mega"] = 5627.03, ["Mega|Fly|Ride"] = 2098.69}},
    ["rbxassetid://16548792521"] = {name = "Golden Hamster", prices = {["default"] = 19.5, ["Ride"] = 26.25, ["Fly|Ride"] = 65.42, ["Neon"] = 77.44, ["Neon|Ride"] = 95.82, ["Neon|Fly|Ride"] = 305.82, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 736.36}},
    ["rbxassetid://12935498875"] = {name = "Field Mouse", prices = {["default"] = 223.13, ["Ride"] = 233.63, ["Fly|Ride"] = 301.88, ["Neon"] = 1196.3, ["Neon|Ride"] = 787.5, ["Neon|Fly|Ride"] = 985.32, ["Mega"] = 5244.75, ["Mega|Fly|Ride"] = 3052.07}},
    ["rbxassetid://16548793509"] = {name = "Diamond Hamster", prices = {["default"] = 57.05, ["Fly"] = 105, ["Ride"] = 101.94, ["Fly|Ride"] = 78.75, ["Neon|Ride"] = 306.43}},
    ["rbxassetid://78823655016197"] = {name = "Jekyll Hydra", prices = {["default"] = 1260, ["Ride"] = 1050, ["Fly|Ride"] = 1240.32, ["Neon"] = 13125, ["Neon|Ride"] = 12659.24, ["Neon|Fly|Ride"] = 4705.1, ["Mega"] = 50636.88, ["Mega|Fly|Ride"] = 16877.91}},
    ["rbxassetid://96735424372947"] = {name = "Glormy Dolphin", prices = {["default"] = 5.25, ["Fly"] = 50.75, ["Ride"] = 28.44, ["Fly|Ride"] = 59.07, ["Neon"] = 32.52, ["Neon|Fly"] = 122.07, ["Neon|Ride"] = 60.37, ["Neon|Fly|Ride"] = 136.96, ["Mega"] = 235.2, ["Mega|Fly"] = 253.2, ["Mega|Ride"] = 236.25, ["Mega|Fly|Ride"] = 353.33}},
    ["rbxassetid://16898331554"] = {name = "Princess Capuchin Monkey", prices = {["default"] = 35.95, ["Ride"] = 60.21, ["Fly|Ride"] = 281.69, ["Neon"] = 315, ["Neon|Ride"] = 153.8, ["Neon|Fly|Ride"] = 519.37, ["Mega"] = 946.3, ["Mega|Ride"] = 903.04, ["Mega|Fly|Ride"] = 1264.88}},
    ["rbxassetid://4315743450"] = {name = "Queen Bee", prices = {["default"] = 61.74, ["Fly"] = 76.13, ["Ride"] = 58.59, ["Fly|Ride"] = 69.54, ["Neon"] = 393.75, ["Neon|Ride"] = 316.5, ["Neon|Fly|Ride"] = 337.58, ["Mega|Fly|Ride"] = 1367.62}},
    ["rbxassetid://5067924789"] = {name = "Monkey King", prices = {["default"] = 2665.19, ["Ride"] = 721.88, ["Fly|Ride"] = 774.38, ["Neon|Fly|Ride"] = 2756.24, ["Mega|Fly|Ride"] = 15750}},
    ["rbxassetid://10284283561"] = {name = "Black-Chested Pheasant", prices = {["default"] = 373.47, ["Ride"] = 437.81, ["Fly|Ride"] = 262.5, ["Neon|Ride"] = 1687.91, ["Neon|Fly|Ride"] = 1260, ["Mega|Fly|Ride"] = 7497.68}},
    ["rbxassetid://15504845135"] = {name = "Candy Hare", prices = {["default"] = 78.75, ["Fly"] = 138.21, ["Ride"] = 105, ["Fly|Ride"] = 213.52, ["Neon"] = 624.54, ["Neon|Ride"] = 338.62, ["Neon|Fly|Ride"] = 492.12, ["Mega"] = 4151.61, ["Mega|Ride"] = 2083.52, ["Mega|Fly|Ride"] = 1783.69}},
    ["rbxassetid://11758575657"] = {name = "Lunar Moon Bear", prices = {["default"] = 5.71, ["Fly"] = 42.61, ["Ride"] = 15.74, ["Fly|Ride"] = 65.42, ["Neon"] = 52.81, ["Neon|Ride"] = 71.13, ["Neon|Fly|Ride"] = 133.13, ["Mega"] = 695.63, ["Mega|Ride"] = 500.06, ["Mega|Fly|Ride"] = 700.49}},
    ["rbxassetid://10318105392"] = {name = "Green Butterfly", prices = {["default"] = 31.49, ["Fly"] = 42.03, ["Ride"] = 39.41, ["Fly|Ride"] = 73.33, ["Neon"] = 126.6, ["Neon|Fly"] = 281.69, ["Neon|Ride"] = 137.13, ["Neon|Fly|Ride"] = 229.53, ["Mega"] = 795.44, ["Mega|Ride"] = 1202.64, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://84813815094145"] = {name = "Mermicorn", prices = {["default"] = 845.24, ["Fly"] = 934.33, ["Ride"] = 833.43, ["Fly|Ride"] = 857.94, ["Neon|Ride"] = 2940, ["Neon|Fly|Ride"] = 2821.87, ["Mega|Fly|Ride"] = 13464.59}},
    ["rbxassetid://4507163112"] = {name = "Christmas Egg", prices = {["default"] = 708.75}},
    ["rbxassetid://14689005829"] = {name = "Blazing Lion", prices = {["default"] = 4132.07, ["Ride"] = 4049.92, ["Fly|Ride"] = 3710.46, ["Neon|Ride"] = 23143.24, ["Neon|Fly|Ride"] = 22506, ["Mega|Fly|Ride"] = 90021.82}},
    ["rbxassetid://123647431892215"] = {name = "Hero Gibbon", prices = {["default"] = 136.5, ["Fly"] = 210.71, ["Ride"] = 141.38, ["Fly|Ride"] = 376.69, ["Neon"] = 851.82, ["Neon|Ride"] = 1125.63, ["Neon|Fly|Ride"] = 851.82, ["Mega"] = 5907.65, ["Mega|Fly|Ride"] = 3306.18}},
    ["rbxassetid://106457467498193"] = {name = "Scorching Kaijunior", prices = {["default"] = 37.32, ["Ride"] = 121.93, ["Fly|Ride"] = 157.5, ["Neon"] = 366.08, ["Neon|Ride"] = 367.14, ["Neon|Fly|Ride"] = 394.56, ["Mega|Ride"] = 2107.77, ["Mega|Fly|Ride"] = 3060.36}},
    ["rbxassetid://10926054030"] = {name = "Chimera", prices = {["default"] = 11.49, ["Fly"] = 42.21, ["Ride"] = 22.98, ["Fly|Ride"] = 57.7, ["Neon"] = 61.2, ["Neon|Ride"] = 103.95, ["Neon|Fly|Ride"] = 145.69, ["Mega"] = 534.87, ["Mega|Ride"] = 526.42, ["Mega|Fly|Ride"] = 569.68}},
    ["rbxassetid://9490242683"] = {name = "Golden King Penguin", prices = {["default"] = 13.13, ["Fly"] = 32.72, ["Ride"] = 18.38, ["Fly|Ride"] = 52.5, ["Neon"] = 163.53, ["Neon|Ride"] = 180.78, ["Neon|Fly|Ride"] = 273.25, ["Mega"] = 1312.5, ["Mega|Ride"] = 673.59, ["Mega|Fly|Ride"] = 581.28}},
    ["rbxassetid://17119623510"] = {name = "Mushroom Friend", prices = {["default"] = 13.13, ["Fly"] = 37.99, ["Ride"] = 27.57, ["Fly|Ride"] = 98.28, ["Neon"] = 94.96, ["Neon|Ride"] = 112.9, ["Neon|Fly|Ride"] = 145.06, ["Mega"] = 464.19, ["Mega|Ride"] = 477.37, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://17174656536"] = {name = "Golden Tortoise Beetle", prices = {["default"] = 3.41, ["Fly"] = 39.38, ["Ride"] = 18.38, ["Fly|Ride"] = 70.7, ["Neon"] = 32.82, ["Neon|Fly"] = 153.8, ["Neon|Ride"] = 40.36, ["Neon|Fly|Ride"] = 141.38, ["Mega"] = 210, ["Mega|Ride"] = 343.93, ["Mega|Fly|Ride"] = 330.75}},
    ["rbxassetid://84310117840681"] = {name = "Super Saru", prices = {["default"] = 18.88, ["Ride"] = 38.07, ["Fly|Ride"] = 95.29, ["Neon"] = 158.25, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 151.46, ["Mega"] = 590.63, ["Mega|Ride"] = 656.25, ["Mega|Fly|Ride"] = 730.03}},
    ["rbxassetid://77177643028234"] = {name = "Phantom Dragon", prices = {["default"] = 184.64, ["Fly"] = 236.25, ["Ride"] = 211.32, ["Fly|Ride"] = 246.75, ["Neon"] = 985.32, ["Neon|Fly"] = 906.21, ["Neon|Ride"] = 802.17, ["Neon|Fly|Ride"] = 754.69, ["Mega"] = 2425.31, ["Mega|Ride"] = 4219.76, ["Mega|Fly|Ride"] = 2742.85}},
    ["rbxassetid://6245080265"] = {name = "Metal Ox", prices = {["default"] = 2.1, ["Fly"] = 14.34, ["Ride"] = 11.82, ["Fly|Ride"] = 35.88, ["Neon"] = 12.47, ["Neon|Fly"] = 99.18, ["Neon|Ride"] = 25.33, ["Neon|Fly|Ride"] = 68.19, ["Mega"] = 156.19, ["Mega|Ride"] = 210, ["Mega|Fly|Ride"] = 170.63}},
    ["rbxassetid://3181728194"] = {name = "Unicorn", prices = {["default"] = 31.5, ["Fly"] = 92.69, ["Ride"] = 54.9, ["Fly|Ride"] = 103.37, ["Neon"] = 161.62, ["Neon|Fly"] = 281.69, ["Neon|Ride"] = 150.94, ["Neon|Fly|Ride"] = 220.5, ["Mega"] = 561.75, ["Mega|Ride"] = 522.38, ["Mega|Fly|Ride"] = 573.56}},
    ["rbxassetid://4708551322"] = {name = "Turtle", prices = {["default"] = 826.88, ["Fly"] = 985.32, ["Ride"] = 698.24, ["Fly|Ride"] = 701.67, ["Neon|Ride"] = 1548.75, ["Neon|Fly|Ride"] = 1548.75, ["Mega|Fly|Ride"] = 3530.63}},
    ["rbxassetid://5721844281"] = {name = "T-Rex", prices = {["default"] = 21.83, ["Fly"] = 68.82, ["Ride"] = 30.27, ["Fly|Ride"] = 64.74, ["Neon|Fly"] = 459.05, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 166.95, ["Mega"] = 1575, ["Mega|Ride"] = 895.13, ["Mega|Fly|Ride"] = 643.1}},
    ["rbxassetid://16127039676"] = {name = "Midnight Dragon", prices = {["default"] = 280.46, ["Fly"] = 210, ["Ride"] = 223.13, ["Fly|Ride"] = 262.5, ["Neon"] = 1407.3, ["Neon|Ride"] = 1071.86, ["Neon|Fly|Ride"] = 994.88}},
    ["rbxassetid://7734925172"] = {name = "Halloween White Ghost Dragon", prices = {["default"] = 116.23, ["Fly"] = 127.32, ["Ride"] = 100.06, ["Fly|Ride"] = 131.25, ["Neon"] = 630.03, ["Neon|Fly"] = 641.42, ["Neon|Ride"] = 563.36, ["Neon|Fly|Ride"] = 459.38, ["Mega|Fly|Ride"] = 2231.25}},
    ["rbxassetid://18508016126"] = {name = "Bush Elephant", prices = {["default"] = 524.46, ["Fly"] = 711.65, ["Ride"] = 548.63, ["Fly|Ride"] = 748.13, ["Neon"] = 2055.03, ["Neon|Fly|Ride"] = 1885.19, ["Mega|Fly|Ride"] = 11049.41}},
    ["rbxassetid://78218981883168"] = {name = "Coconut Friend", prices = {["default"] = 14.44, ["Fly"] = 84.96, ["Ride"] = 28.49, ["Neon"] = 65.63, ["Neon|Fly"] = 275.44, ["Neon|Ride"] = 68.25, ["Neon|Fly|Ride"] = 190.52, ["Mega"] = 337.58, ["Mega|Ride"] = 234.22, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://4184878050"] = {name = "Evil Unicorn", prices = {["default"] = 3478.13, ["Fly"] = 3939.31, ["Ride"] = 3586.79, ["Fly|Ride"] = 2559.38, ["Neon"] = 14539.87, ["Neon|Fly|Ride"] = 5248.68, ["Mega|Fly|Ride"] = 25318.44}},
    ["rbxassetid://103896000727935"] = {name = "Aestus", prices = {["default"] = 69.57, ["Fly"] = 113.33, ["Ride"] = 78.75, ["Fly|Ride"] = 118.13, ["Neon"] = 394.78, ["Neon|Ride"] = 344.29, ["Neon|Fly|Ride"] = 374.52, ["Mega"] = 1476.92, ["Mega|Fly|Ride"] = 1115.63}},
    ["rbxassetid://9922229151"] = {name = "Dragonfly", prices = {["default"] = 2.05, ["Fly"] = 37.99, ["Ride"] = 18.21, ["Fly|Ride"] = 56.37, ["Neon"] = 13.73, ["Neon|Fly"] = 88.62, ["Neon|Ride"] = 27.44, ["Neon|Fly|Ride"] = 76.91, ["Mega"] = 98.42, ["Mega|Fly"] = 452.82, ["Mega|Ride"] = 152.25, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://82820245821381"] = {name = "Temple Friend", prices = {["default"] = 2.1, ["Ride"] = 28.49, ["Fly|Ride"] = 132.95, ["Neon"] = 11.78, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 141.38, ["Mega"] = 113.48, ["Mega|Ride"] = 162.48, ["Mega|Fly|Ride"] = 211.01}},
    ["rbxassetid://6404812861"] = {name = "Diamond Ladybug", prices = {["default"] = 33.71, ["Fly"] = 40.35, ["Ride"] = 35.2, ["Fly|Ride"] = 45.34, ["Neon|Ride"] = 235.27, ["Neon|Fly|Ride"] = 238.43, ["Mega|Fly|Ride"] = 766.96}},
    ["rbxassetid://107535752953647"] = {name = "Strawberry Tortle", prices = {["default"] = 435.75, ["Fly"] = 707.44, ["Ride"] = 472.5, ["Fly|Ride"] = 573.54, ["Neon"] = 2625, ["Neon|Ride"] = 4875.92, ["Neon|Fly|Ride"] = 2901.09, ["Mega"] = 14066.52, ["Mega|Fly|Ride"] = 13769.82}},
    ["rbxassetid://95844539868957"] = {name = "Amethyst Penguin", prices = {["default"] = 3659.25, ["Ride"] = 4353.74, ["Fly|Ride"] = 3921.75}},
    ["rbxassetid://6240249282"] = {name = "Guardian Lion", prices = {["default"] = 16.89, ["Fly"] = 25.33, ["Ride"] = 21, ["Fly|Ride"] = 39.38, ["Neon"] = 618.21, ["Neon|Ride"] = 108.94, ["Neon|Fly|Ride"] = 104.99, ["Mega"] = 2531.86, ["Mega|Ride"] = 2010.41, ["Mega|Fly|Ride"] = 544.25}},
    ["rbxassetid://11496077150"] = {name = "Ice Moth Dragon", prices = {["default"] = 8.97, ["Fly"] = 56.94, ["Ride"] = 26.25, ["Fly|Ride"] = 71.69, ["Neon"] = 63.31, ["Neon|Fly"] = 168.8, ["Neon|Ride"] = 65.42, ["Neon|Fly|Ride"] = 138.33, ["Mega"] = 420.76, ["Mega|Ride"] = 520.97, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://5862774166"] = {name = "Skele-Rex", prices = {["default"] = 34.37, ["Fly"] = 62.98, ["Ride"] = 38.99, ["Fly|Ride"] = 65.62, ["Neon"] = 196.88, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 224.39, ["Mega|Fly|Ride"] = 824.75}},
    ["rbxassetid://11773429123"] = {name = "Nessie", prices = {["default"] = 192.94, ["Fly"] = 211.01, ["Ride"] = 173.25, ["Fly|Ride"] = 231, ["Neon"] = 816.54, ["Neon|Ride"] = 918.75, ["Neon|Fly|Ride"] = 774.38, ["Mega"] = 10549.35, ["Mega|Fly|Ride"] = 3084.38}},
    ["rbxassetid://121782270350526"] = {name = "Dark Choccybunny", prices = {["default"] = 2.5, ["Ride"] = 36.75, ["Neon"] = 15.74, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 63.31, ["Neon|Fly|Ride"] = 281.69, ["Mega"] = 92.04, ["Mega|Ride"] = 135.19, ["Mega|Fly|Ride"] = 327.48}},
    ["rbxassetid://129591977577854"] = {name = "Ballet Swan", prices = {["default"] = 156.19, ["Ride"] = 181.44, ["Fly|Ride"] = 187.32, ["Neon"] = 596.9, ["Neon|Ride"] = 711.38, ["Neon|Fly|Ride"] = 842.34, ["Mega"] = 3445.43, ["Mega|Ride"] = 3218.62, ["Mega|Fly|Ride"] = 2624.99}},
    ["rbxassetid://9669227320"] = {name = "Zodiac Minion Chick", prices = {["default"] = 2.1, ["Fly"] = 19.51, ["Ride"] = 12.85, ["Fly|Ride"] = 32.82, ["Neon"] = 13.13, ["Neon|Fly"] = 70.7, ["Neon|Ride"] = 26.24, ["Neon|Fly|Ride"] = 91.77, ["Mega"] = 196.88, ["Mega|Ride"] = 197.29, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://13462536955"] = {name = "Caelum Cervi", prices = {["default"] = 247.93, ["Fly"] = 262.5, ["Ride"] = 225.75, ["Fly|Ride"] = 220.5, ["Neon"] = 1298.64, ["Neon|Fly|Ride"] = 1302, ["Mega"] = 10549.35, ["Mega|Ride"] = 6892.96, ["Mega|Fly|Ride"] = 7034.11}},
    ["rbxassetid://10137833794"] = {name = "Green-Chested Pheasant", prices = {["default"] = 7.87, ["Fly"] = 28.49, ["Ride"] = 20.05, ["Fly|Ride"] = 67.53, ["Neon"] = 88.62, ["Neon|Fly"] = 291.5, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 156.15, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 505.4}},
    ["rbxassetid://16994954002"] = {name = "Brachiosaurus", prices = {["default"] = 2.1, ["Ride"] = 13.13, ["Fly|Ride"] = 52.5, ["Neon"] = 7.44, ["Neon|Fly"] = 170.63, ["Neon|Ride"] = 27.71, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 63.31, ["Mega|Fly"] = 422, ["Mega|Ride"] = 98.42, ["Mega|Fly|Ride"] = 106.32}},
    ["rbxassetid://121938982134212"] = {name = "Gecko Ducky", prices = {["default"] = 2.1, ["Ride"] = 42.21, ["Neon"] = 2.1, ["Neon|Ride"] = 10.5, ["Mega"] = 21, ["Mega|Ride"] = 52.5}},
    ["rbxassetid://17649624018"] = {name = "Kid Goat", prices = {["default"] = 2.05, ["Ride"] = 39.38, ["Fly|Ride"] = 139.53, ["Neon"] = 3.93, ["Neon|Ride"] = 42.84, ["Neon|Fly|Ride"] = 105.51, ["Mega"] = 53.82, ["Mega|Fly"] = 152998.6, ["Mega|Ride"] = 93.56, ["Mega|Fly|Ride"] = 126.05}},
    ["rbxassetid://4440867127"] = {name = "Chicken", prices = {["default"] = 49.29, ["Fly"] = 525, ["Ride"] = 75.63, ["Fly|Ride"] = 151.28, ["Neon"] = 244.76, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 301.88, ["Mega|Ride"] = 1181.25, ["Mega|Fly|Ride"] = 1128.75}},
    ["rbxassetid://5721844165"] = {name = "Tasmanian Tiger", prices = {["default"] = 2.05, ["Fly"] = 45.82, ["Ride"] = 24.28, ["Fly|Ride"] = 32.82, ["Neon"] = 6.28, ["Neon|Ride"] = 40.68, ["Neon|Fly|Ride"] = 105.51, ["Mega"] = 129.94, ["Mega|Ride"] = 141.38, ["Mega|Fly|Ride"] = 257.25}},
    ["rbxassetid://14146063876"] = {name = "Cockroach", prices = {["default"] = 6.56, ["Ride"] = 53.32, ["Fly|Ride"] = 211.01, ["Neon"] = 112.39, ["Neon|Ride"] = 196.88, ["Mega"] = 343.41, ["Mega|Ride"] = 408.28, ["Mega|Fly|Ride"] = 563.36}},
    ["rbxassetid://135555287601448"] = {name = "Rubber Ducky", prices = {["default"] = 2.05, ["Fly|Ride"] = 84.41, ["Neon"] = 2.1, ["Neon|Ride"] = 49.88, ["Neon|Fly|Ride"] = 239.48, ["Mega"] = 14.41, ["Mega|Ride"] = 59.06, ["Mega|Fly|Ride"] = 137.82}},
    ["rbxassetid://9664487060"] = {name = "Ant", prices = {["default"] = 2.05, ["Fly"] = 15.12, ["Ride"] = 15.84, ["Fly|Ride"] = 35.88, ["Neon"] = 2.05, ["Neon|Fly"] = 13.13, ["Neon|Ride"] = 10.56, ["Neon|Fly|Ride"] = 65.61, ["Mega"] = 9.05, ["Mega|Fly"] = 41.16, ["Mega|Ride"] = 18.36, ["Mega|Fly|Ride"] = 32.82}},
    ["rbxassetid://3293758505"] = {name = "Otter", prices = {["default"] = 2.05, ["Fly"] = 15.84, ["Ride"] = 13.13, ["Fly|Ride"] = 43.6, ["Neon"] = 2.1, ["Neon|Fly"] = 39.35, ["Neon|Ride"] = 13.13, ["Neon|Fly|Ride"] = 39.26, ["Mega"] = 19.69, ["Mega|Fly"] = 70.88, ["Mega|Ride"] = 26.25, ["Mega|Fly|Ride"] = 98.44}},
    ["rbxassetid://79698905581979"] = {name = "Ms. Muffet", prices = {["default"] = 2.05, ["Neon"] = 2.1, ["Mega"] = 13.12, ["Mega|Fly"] = 75.97, ["Mega|Ride"] = 56.98, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://13620861015"] = {name = "Flying Fish", prices = {["default"] = 2.05, ["Fly"] = 31.4, ["Ride"] = 14.44, ["Fly|Ride"] = 107.63, ["Neon"] = 6.57, ["Neon|Ride"] = 9.19, ["Neon|Fly|Ride"] = 70.45, ["Mega"] = 19.65, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 102.19}},
    ["rbxassetid://100439668574210"] = {name = "Jiggly Jerboa", prices = {["default"] = 2.05, ["Neon"] = 2.6, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 10.5, ["Mega|Ride"] = 153.78, ["Mega|Fly|Ride"] = 211.01}},
    ["rbxassetid://14815828879"] = {name = "Ghost", prices = {["default"] = 2.05, ["Fly"] = 21, ["Ride"] = 18.38, ["Fly|Ride"] = 45.93, ["Neon"] = 3.92, ["Neon|Fly"] = 28.49, ["Neon|Ride"] = 19.2, ["Neon|Fly|Ride"] = 66.86, ["Mega"] = 34.13, ["Mega|Fly"] = 78.75, ["Mega|Ride"] = 53.76, ["Mega|Fly|Ride"] = 108.94}},
    ["rbxassetid://140565380261180"] = {name = "Galapagos Sea Lion", prices = {["default"] = 2.05, ["Neon"] = 2.1, ["Neon|Fly"] = 19.69, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 68.87, ["Mega"] = 9.2, ["Mega|Ride"] = 37.05, ["Mega|Fly|Ride"] = 281.69}},
    ["rbxassetid://14146188240"] = {name = "Bluebottle Fly", prices = {["default"] = 2.1, ["Ride"] = 140.44, ["Fly|Ride"] = 280.63, ["Neon"] = 11.82, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 189.9, ["Mega|Ride"] = 163.53, ["Mega|Fly|Ride"] = 211.01}},
    ["rbxassetid://15930540035"] = {name = "Sandfish", prices = {["default"] = 2.1, ["Ride"] = 56.44, ["Neon"] = 28.41, ["Neon|Ride"] = 31.66, ["Mega"] = 139.13}},
    ["rbxassetid://74774507671765"] = {name = "Island Tarsier", prices = {["default"] = 2.1, ["Ride"] = 28.49, ["Neon"] = 4.59, ["Neon|Fly"] = 35.88, ["Neon|Ride"] = 33.36, ["Mega"] = 21, ["Mega|Ride"] = 33.78, ["Mega|Fly|Ride"] = 280.88}},
    ["rbxassetid://9678196095"] = {name = "Mouse", prices = {["default"] = 2.05, ["Fly"] = 15.64, ["Ride"] = 15.65, ["Neon"] = 2.05, ["Neon|Fly"] = 31.4, ["Neon|Ride"] = 13.84, ["Neon|Fly|Ride"] = 23.63, ["Mega"] = 9.18, ["Mega|Fly"] = 52.49, ["Mega|Ride"] = 15.74, ["Mega|Fly|Ride"] = 41.91}},
    ["rbxassetid://100695038890951"] = {name = "Basic Egg", prices = {["default"] = 2.05}},
    ["rbxassetid://13104111122"] = {name = "Piranha", prices = {["default"] = 2.1, ["Fly"] = 72.19, ["Ride"] = 218.19, ["Neon"] = 76.93, ["Neon|Fly|Ride"] = 76.91, ["Mega"] = 211.01, ["Mega|Fly"] = 281.69, ["Mega|Ride"] = 481.95}},
    ["rbxassetid://110856597065248"] = {name = "Bakeneko", prices = {["default"] = 2.05, ["Ride"] = 52.5, ["Fly|Ride"] = 44.63, ["Neon"] = 3.93, ["Neon|Ride"] = 21.11, ["Mega"] = 14.44, ["Mega|Ride"] = 33.71, ["Mega|Fly|Ride"] = 78.75}},
    ["rbxassetid://128979941112615"] = {name = "Dirty Ducky", prices = {["default"] = 3.71, ["Ride"] = 59.07, ["Neon"] = 9.38, ["Neon|Fly|Ride"] = 141.38, ["Mega"] = 60.8, ["Mega|Ride"] = 80.07, ["Mega|Fly|Ride"] = 274.37}},
    ["rbxassetid://12479656052"] = {name = "Maleo Bird", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 21.83, ["Fly|Ride"] = 192.02, ["Neon"] = 17.07, ["Neon|Fly"] = 90.67, ["Neon|Ride"] = 28.49, ["Neon|Fly|Ride"] = 126.6, ["Mega"] = 209.88, ["Mega|Ride"] = 105.51, ["Mega|Fly|Ride"] = 422}},
    ["rbxassetid://3200646599"] = {name = "Cat", prices = {["default"] = 2.05, ["Fly"] = 15.83, ["Ride"] = 9.19, ["Fly|Ride"] = 15.75, ["Neon"] = 2.1, ["Neon|Fly"] = 11.82, ["Neon|Ride"] = 9.19, ["Neon|Fly|Ride"] = 27.57, ["Mega"] = 9.19, ["Mega|Fly"] = 19.69, ["Mega|Ride"] = 16.96, ["Mega|Fly|Ride"] = 53.82}},
    ["rbxassetid://12479810452"] = {name = "Bali Starling", prices = {["default"] = 2.05, ["Fly"] = 26.17, ["Ride"] = 27.57, ["Fly|Ride"] = 56.44, ["Neon"] = 9.03, ["Neon|Ride"] = 105.05, ["Mega"] = 119.36, ["Mega|Ride"] = 164.07, ["Mega|Fly|Ride"] = 197.29}},
    ["rbxassetid://9982819219"] = {name = "Dugong", prices = {["default"] = 10.5, ["Fly"] = 112.88, ["Ride"] = 70.7, ["Neon"] = 61.95, ["Neon|Ride"] = 107.89, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 273.68, ["Mega|Ride"] = 283.02, ["Mega|Fly|Ride"] = 521.73}},
    ["rbxassetid://3181727229"] = {name = "Buffalo", prices = {["default"] = 2.05, ["Fly"] = 15.84, ["Ride"] = 10.57, ["Fly|Ride"] = 39.04, ["Neon"] = 2.1, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 15.84, ["Neon|Fly|Ride"] = 30.19, ["Mega"] = 23.63, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 40.69, ["Mega|Fly|Ride"] = 72.16}},
    ["rbxassetid://99694153348188"] = {name = "Urchin", prices = {["default"] = 2.1, ["Ride"] = 31.5, ["Neon"] = 5.77, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 34.12, ["Mega|Ride"] = 65.42, ["Mega|Fly|Ride"] = 149.81}},
    ["rbxassetid://84089584046947"] = {name = "Blue Butterfly", prices = {["default"] = 2.1, ["Ride"] = 28.88, ["Fly|Ride"] = 131.25, ["Neon"] = 4.14, ["Neon|Fly"] = 74.91, ["Neon|Fly|Ride"] = 281.69, ["Mega"] = 23.63, ["Mega|Ride"] = 31.4, ["Mega|Fly|Ride"] = 85.32}},
    ["rbxassetid://124485808787576"] = {name = "Tegu", prices = {["default"] = 2.05, ["Ride"] = 15.65, ["Fly|Ride"] = 28.49, ["Neon"] = 2.05, ["Neon|Fly"] = 40.69, ["Neon|Ride"] = 18.8, ["Neon|Fly|Ride"] = 49.61, ["Mega"] = 10.39, ["Mega|Ride"] = 54.87, ["Mega|Fly|Ride"] = 141.38}},
    ["rbxassetid://8938703774"] = {name = "Bullfrog", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 9.19, ["Fly|Ride"] = 77.74, ["Neon"] = 4.61, ["Neon|Ride"] = 15.84, ["Neon|Fly|Ride"] = 50.48, ["Mega"] = 126, ["Mega|Fly"] = 74.91, ["Mega|Ride"] = 140.44, ["Mega|Fly|Ride"] = 145.6}},
    ["rbxassetid://102746202827395"] = {name = "Hopbop", prices = {["default"] = 2.05, ["Ride"] = 26.25, ["Neon"] = 3.51, ["Neon|Ride"] = 18.38, ["Mega"] = 36.75, ["Mega|Ride"] = 100.23, ["Mega|Fly|Ride"] = 166.69}},
    ["rbxassetid://6498255997"] = {name = "Stingray", prices = {["default"] = 2.1, ["Fly"] = 10.5, ["Ride"] = 14.96, ["Fly|Ride"] = 45.93, ["Neon"] = 4.66, ["Neon|Fly"] = 70.7, ["Neon|Ride"] = 18, ["Neon|Fly|Ride"] = 75.97, ["Mega|Ride"] = 85.3, ["Mega|Fly|Ride"] = 85.32}},
    ["rbxassetid://13104106555"] = {name = "Mosquito", prices = {["default"] = 2.1, ["Ride"] = 39.38, ["Neon"] = 43.76, ["Mega"] = 296.63, ["Mega|Ride"] = 632.98, ["Mega|Fly|Ride"] = 1160.44}},
    ["rbxassetid://5721843483"] = {name = "Ground Sloth", prices = {["default"] = 2.05, ["Fly"] = 15.84, ["Ride"] = 14.44, ["Fly|Ride"] = 703.65, ["Neon"] = 6.56, ["Neon|Fly"] = 83.16, ["Neon|Ride"] = 15.74, ["Neon|Fly|Ride"] = 76.91, ["Mega"] = 138.21, ["Mega|Ride"] = 113.6, ["Mega|Fly|Ride"] = 272.77}},
    ["rbxassetid://4506925908"] = {name = "Robin", prices = {["default"] = 2.1, ["Fly"] = 27.57, ["Ride"] = 17.22, ["Neon"] = 17.22, ["Neon|Fly"] = 32.72, ["Neon|Ride"] = 42.21, ["Neon|Fly|Ride"] = 77.44, ["Mega"] = 150.94, ["Mega|Fly"] = 72.19, ["Mega|Ride"] = 211.01, ["Mega|Fly|Ride"] = 194.24}},
    ["rbxassetid://10382786163"] = {name = "Sado Mole", prices = {["default"] = 2.1, ["Fly"] = 80.07, ["Ride"] = 65.63, ["Neon"] = 39.37}},
    ["rbxassetid://14471275373"] = {name = "Ash Zebra", prices = {["default"] = 9.19, ["Neon"] = 183.58, ["Mega|Ride"] = 343.93, ["Mega|Fly|Ride"] = 419.88}},
    ["rbxassetid://15923574361"] = {name = "Armadillo", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Neon"] = 12.39, ["Neon|Ride"] = 118.13, ["Mega"] = 312.29, ["Mega|Ride"] = 295.4, ["Mega|Fly|Ride"] = 561.24}},
    ["rbxassetid://15921927876"] = {name = "Coyote", prices = {["default"] = 3.42, ["Ride"] = 36.75, ["Neon"] = 45.93, ["Neon|Ride"] = 119.36, ["Neon|Fly|Ride"] = 200.45, ["Mega"] = 459.05, ["Mega|Ride"] = 209.99, ["Mega|Fly|Ride"] = 519.75}},
    ["rbxassetid://74353184935672"] = {name = "Sheepdog Ducky", prices = {["default"] = 2.1, ["Ride"] = 42.21, ["Neon"] = 2.1, ["Neon|Ride"] = 34.13, ["Mega"] = 14.12, ["Mega|Fly"] = 141.38, ["Mega|Ride"] = 82.3, ["Mega|Fly|Ride"] = 111.57}},
    ["rbxassetid://4748889845"] = {name = "Easter 2020 Egg", prices = {["default"] = 45.94}},
    ["rbxassetid://4752655872"] = {name = "Chick", prices = {["default"] = 2.05, ["Fly"] = 17.22, ["Ride"] = 17.22, ["Fly|Ride"] = 43.32, ["Neon"] = 27.44, ["Neon|Ride"] = 31.66, ["Neon|Fly|Ride"] = 85.32, ["Mega"] = 262.5, ["Mega|Ride"] = 210, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://17174085645"] = {name = "Garden Snake", prices = {["default"] = 2.05, ["Fly"] = 15.84, ["Ride"] = 15.84, ["Fly|Ride"] = 41.99, ["Neon"] = 2.37, ["Neon|Ride"] = 33.63, ["Mega"] = 19.08, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 263.82}},
    ["rbxassetid://17661844380"] = {name = "Show Pony", prices = {["default"] = 2.1, ["Ride"] = 13.13, ["Fly|Ride"] = 383.4, ["Neon"] = 4.72, ["Neon|Ride"] = 25.33, ["Mega"] = 24.05, ["Mega|Ride"] = 36.93, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://8077196440"] = {name = "Walrus", prices = {["default"] = 2.1, ["Fly"] = 45.94, ["Ride"] = 14.24, ["Neon"] = 9.18, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 86.63, ["Mega"] = 121.33, ["Mega|Ride"] = 121.33, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://13104118499"] = {name = "Liger", prices = {["default"] = 3.68, ["Ride"] = 23.08, ["Neon"] = 39.38, ["Neon|Fly|Ride"] = 172.6, ["Mega"] = 255.94}},
    ["rbxassetid://120937667166493"] = {name = "Aye Aye", prices = {["default"] = 2.05, ["Neon"] = 2.1, ["Neon|Ride"] = 35.44, ["Mega"] = 9.19, ["Mega|Fly"] = 118.13, ["Mega|Ride"] = 31.49, ["Mega|Fly|Ride"] = 132.56}},
    ["rbxassetid://3199974297"] = {name = "Cracked Egg", prices = {["default"] = 2.05}},
    ["rbxassetid://15348350458"] = {name = "Beluga Whale", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 15.84, ["Fly|Ride"] = 56.98, ["Neon"] = 3.1, ["Neon|Fly"] = 29.29, ["Neon|Ride"] = 23.21, ["Neon|Fly|Ride"] = 60.75, ["Mega"] = 31.49, ["Mega|Ride"] = 35.02, ["Mega|Fly|Ride"] = 91.88}},
    ["rbxassetid://7126719464"] = {name = "Wolpertinger", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 17.07, ["Fly|Ride"] = 34.13, ["Neon"] = 8.44, ["Neon|Fly"] = 70.7, ["Neon|Ride"] = 20.93, ["Neon|Fly|Ride"] = 43.29, ["Mega"] = 65.63, ["Mega|Ride"] = 91.8, ["Mega|Fly|Ride"] = 126.04}},
    ["rbxassetid://125112456358906"] = {name = "Frankenfeline", prices = {["default"] = 2.1, ["Fly"] = 95.82, ["Ride"] = 70.82, ["Neon"] = 3.29, ["Neon|Ride"] = 19.66, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 13.13, ["Mega|Ride"] = 33.33, ["Mega|Fly|Ride"] = 103.69}},
    ["rbxassetid://80556114592490"] = {name = "Japanese Snow Fairy", prices = {["default"] = 2.1, ["Ride"] = 39.38, ["Neon"] = 3.82, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 70.7, ["Neon|Fly|Ride"] = 63.31, ["Mega"] = 15.62, ["Mega|Fly"] = 70.88, ["Mega|Ride"] = 66.61, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://124671555129102"] = {name = "Ratatoskr", prices = {["default"] = 2.1, ["Fly"] = 27.44, ["Ride"] = 14.44, ["Neon"] = 3.73, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 19.58, ["Neon|Fly|Ride"] = 58.54, ["Mega"] = 14.23, ["Mega|Ride"] = 42.45, ["Mega|Fly|Ride"] = 86.37}},
    ["rbxassetid://116184296449988"] = {name = "Pinkypillar", prices = {["default"] = 2.05, ["Neon"] = 2.1, ["Mega"] = 12.66, ["Mega|Ride"] = 250.69}},
    ["rbxassetid://74353532164157"] = {name = "Red Panda Ducky", prices = {["default"] = 2.1, ["Ride"] = 45.94, ["Neon"] = 3.31, ["Neon|Fly"] = 1265.94, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 420, ["Mega"] = 17.21, ["Mega|Ride"] = 141.39}},
    ["rbxassetid://4708551264"] = {name = "Bandicoot", prices = {["default"] = 2.05, ["Fly"] = 21.76, ["Ride"] = 13.13, ["Fly|Ride"] = 105, ["Neon"] = 6.3, ["Neon|Ride"] = 20.82, ["Neon|Fly|Ride"] = 31.01, ["Mega"] = 39.38, ["Mega|Fly"] = 45.38, ["Mega|Ride"] = 39.48, ["Mega|Fly|Ride"] = 114.76}},
    ["rbxassetid://12480314681"] = {name = "Malaysian Tapir", prices = {["default"] = 6.57, ["Ride"] = 59.07, ["Neon"] = 84.96, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 393.1, ["Mega|Ride"] = 460.04, ["Mega|Fly|Ride"] = 548.58}},
    ["rbxassetid://17482380743"] = {name = "Classic Teapot", prices = {["default"] = 2.1, ["Ride"] = 53.82, ["Fly|Ride"] = 196.88, ["Neon"] = 94.5, ["Neon|Ride"] = 141.38, ["Mega"] = 306.38, ["Mega|Ride"] = 341.92, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://14146142724"] = {name = "Mongoose", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Fly|Ride"] = 421.68, ["Neon"] = 45.93, ["Neon|Ride"] = 65.63, ["Mega"] = 184.59, ["Mega|Ride"] = 209.94, ["Mega|Fly|Ride"] = 414.41}},
    ["rbxassetid://3181727351"] = {name = "Dog", prices = {["default"] = 2.05, ["Fly"] = 15.74, ["Ride"] = 11.71, ["Fly|Ride"] = 35.88, ["Neon"] = 2.05, ["Neon|Fly"] = 10.5, ["Neon|Ride"] = 9.19, ["Neon|Fly|Ride"] = 26.17, ["Mega"] = 13.13, ["Mega|Fly"] = 22.95, ["Mega|Ride"] = 13.13, ["Mega|Fly|Ride"] = 32.82}},
    ["rbxassetid://14267322852"] = {name = "Angelfish", prices = {["default"] = 2.1, ["Ride"] = 55.13, ["Neon"] = 27.53, ["Neon|Fly"] = 141.38, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 68.13}},
    ["rbxassetid://110130591707207"] = {name = "California Condor", prices = {["default"] = 2.05, ["Fly"] = 15.84, ["Ride"] = 31.49, ["Neon"] = 2.1, ["Neon|Fly"] = 31.01, ["Neon|Ride"] = 31.66, ["Neon|Fly|Ride"] = 78.93, ["Mega"] = 10.5, ["Mega|Ride"] = 45.92, ["Mega|Fly|Ride"] = 203.9}},
    ["rbxassetid://123567499475377"] = {name = "Forest Sprite", prices = {["default"] = 2.1, ["Ride"] = 56.98, ["Neon"] = 2.1, ["Mega"] = 11.82, ["Mega|Ride"] = 46.44, ["Mega|Fly|Ride"] = 211.01}},
    ["rbxassetid://8663441035"] = {name = "Lunar White Tiger", prices = {["default"] = 2.05, ["Fly"] = 108.67, ["Ride"] = 16.89, ["Fly|Ride"] = 54.07, ["Neon"] = 3.94, ["Neon|Fly"] = 76.91, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 71.82, ["Mega"] = 111.27, ["Mega|Ride"] = 170.92, ["Mega|Fly|Ride"] = 230.82}},
    ["rbxassetid://16000498338"] = {name = "Groundhog", prices = {["default"] = 135.85, ["Fly"] = 281.69, ["Ride"] = 183.75, ["Fly|Ride"] = 265.86, ["Neon"] = 1046.52, ["Neon|Ride"] = 911.48, ["Neon|Fly|Ride"] = 1051.79, ["Mega"] = 8439.5, ["Mega|Fly|Ride"] = 3207.02}},
    ["rbxassetid://73268582142443"] = {name = "Kelp Raider", prices = {["default"] = 2.1, ["Neon"] = 8.45, ["Neon|Ride"] = 48.54, ["Mega"] = 59.07, ["Mega|Ride"] = 92.86, ["Mega|Fly|Ride"] = 389.71}},
    ["rbxassetid://16369178617"] = {name = "Ornate Horned Frog", prices = {["default"] = 3.92, ["Fly"] = 103.68, ["Ride"] = 42.21, ["Fly|Ride"] = 56.98, ["Neon"] = 19.65, ["Neon|Ride"] = 167.45, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 277.47, ["Mega|Ride"] = 699.57, ["Mega|Fly|Ride"] = 810.47}},
    ["rbxassetid://6245080170"] = {name = "Lunar Ox", prices = {["default"] = 2.1, ["Fly"] = 11.81, ["Ride"] = 12.49, ["Fly|Ride"] = 30.61, ["Neon"] = 3.1, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 23.15, ["Neon|Fly|Ride"] = 55.13, ["Mega"] = 40.06, ["Mega|Ride"] = 70.7, ["Mega|Fly|Ride"] = 118.13}},
    ["rbxassetid://92652981666929"] = {name = "Starmite", prices = {["default"] = 2.1, ["Ride"] = 23.42, ["Fly|Ride"] = 122.39, ["Neon"] = 6.5, ["Neon|Fly"] = 42.21, ["Neon|Ride"] = 103.52, ["Mega"] = 90.57, ["Mega|Ride"] = 141.38}},
    ["rbxassetid://9482496753"] = {name = "King Penguin", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 15.84, ["Fly|Ride"] = 28.88, ["Neon"] = 20.22, ["Neon|Ride"] = 56.84, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 144.38, ["Mega|Ride"] = 260.49, ["Mega|Fly|Ride"] = 211.01}},
    ["rbxassetid://10489161125"] = {name = "Tanuki", prices = {["default"] = 2.1, ["Ride"] = 28.88, ["Fly|Ride"] = 246.75, ["Neon"] = 39.38, ["Neon|Ride"] = 137.45, ["Neon|Fly|Ride"] = 626.64, ["Mega"] = 328.13, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://7126720060"] = {name = "Wyvern", prices = {["default"] = 2.05, ["Fly"] = 15.65, ["Ride"] = 10.5, ["Fly|Ride"] = 26.25, ["Neon"] = 15.79, ["Neon|Fly"] = 35.83, ["Neon|Ride"] = 25.44, ["Neon|Fly|Ride"] = 69.57, ["Mega"] = 233.63, ["Mega|Fly"] = 384.57, ["Mega|Ride"] = 129.67, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://4506925800"] = {name = "Swan", prices = {["default"] = 57.49, ["Fly"] = 78.75, ["Ride"] = 74.92, ["Fly|Ride"] = 103.69, ["Neon"] = 330.35, ["Neon|Fly"] = 350.25, ["Neon|Ride"] = 315.45, ["Neon|Fly|Ride"] = 347.82, ["Mega|Ride"] = 1687.91, ["Mega|Fly|Ride"] = 1305.93}},
    ["rbxassetid://13621428133"] = {name = "Tortuga de la Isla", prices = {["default"] = 199.77, ["Fly"] = 203.44, ["Ride"] = 191.89, ["Fly|Ride"] = 270.64, ["Neon"] = 675.18, ["Neon|Ride"] = 985.32, ["Neon|Fly|Ride"] = 872.27, ["Mega"] = 10549.35, ["Mega|Fly|Ride"] = 3164.82}},
    ["rbxassetid://6684832189"] = {name = "Lamb", prices = {["default"] = 48.93, ["Fly"] = 84, ["Ride"] = 55.13, ["Fly|Ride"] = 105, ["Neon"] = 282.97, ["Neon|Fly"] = 765.45, ["Neon|Ride"] = 271.68, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 1111.91, ["Mega|Ride"] = 1125.63, ["Mega|Fly|Ride"] = 951.57}},
    ["rbxassetid://122365328950491"] = {name = "Blossom Snake", prices = {["default"] = 5.24, ["Ride"] = 18.77, ["Neon"] = 13.13, ["Neon|Ride"] = 63.31, ["Neon|Fly|Ride"] = 148.98, ["Mega"] = 187.8, ["Mega|Ride"] = 103.69, ["Mega|Fly|Ride"] = 245.58}},
    ["rbxassetid://14360919997"] = {name = "Toasty Red Panda", prices = {["default"] = 6.55, ["Ride"] = 22.57, ["Fly|Ride"] = 78.75, ["Neon"] = 86.56, ["Neon|Ride"] = 80.05, ["Neon|Fly|Ride"] = 189, ["Mega"] = 273, ["Mega|Ride"] = 283.12, ["Mega|Fly|Ride"] = 362.25}},
    ["rbxassetid://3181727278"] = {name = "Rabbit", prices = {["default"] = 2.05, ["Fly"] = 31.49, ["Ride"] = 9.19, ["Fly|Ride"] = 32.82, ["Neon"] = 4.61, ["Neon|Ride"] = 15.73, ["Neon|Fly|Ride"] = 99.18, ["Mega"] = 26.24, ["Mega|Fly"] = 91.82, ["Mega|Ride"] = 64.28, ["Mega|Fly|Ride"] = 168.8}},
    ["rbxassetid://14782579567"] = {name = "Nightmare Owl", prices = {["default"] = 2.6, ["Fly"] = 26.25, ["Ride"] = 19.69, ["Fly|Ride"] = 45.93, ["Neon"] = 105, ["Neon|Ride"] = 105.42, ["Neon|Fly|Ride"] = 103.4, ["Mega"] = 306.38, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 864.94}},
    ["rbxassetid://6498256342"] = {name = "Narwhal", prices = {["default"] = 2.05, ["Fly"] = 15.75, ["Ride"] = 15.84, ["Fly|Ride"] = 49.61, ["Neon"] = 7.87, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 59.07, ["Mega"] = 124.69, ["Mega|Ride"] = 137.71, ["Mega|Fly|Ride"] = 170.63}},
    ["rbxassetid://9227407648"] = {name = "Ibex", prices = {["default"] = 2.1, ["Ride"] = 21.12, ["Fly|Ride"] = 328.13, ["Neon"] = 56.44, ["Neon|Ride"] = 54.28, ["Neon|Fly|Ride"] = 422, ["Mega|Ride"] = 188.31, ["Mega|Fly|Ride"] = 523.69}},
    ["rbxassetid://16440727263"] = {name = "Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 28.49, ["Ride"] = 15.74, ["Neon"] = 2.1, ["Neon|Fly"] = 61.99, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 63.31, ["Mega"] = 11.79, ["Mega|Ride"] = 28.49, ["Mega|Fly|Ride"] = 103.66}},
    ["rbxassetid://10318106327"] = {name = "Yellow Butterfly", prices = {["default"] = 2.1, ["Fly"] = 53.27, ["Ride"] = 19, ["Fly|Ride"] = 56.98, ["Neon"] = 15.75, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 68.18, ["Mega"] = 103.69, ["Mega|Ride"] = 91.39, ["Mega|Fly|Ride"] = 192.02}},
    ["rbxassetid://13894169749"] = {name = "Black Kite", prices = {["default"] = 2.1, ["Fly"] = 31.49, ["Ride"] = 18.15, ["Fly|Ride"] = 59.07, ["Neon"] = 31.01, ["Neon|Ride"] = 56.98, ["Neon|Fly|Ride"] = 563.36, ["Mega"] = 137.72, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 175.69}},
    ["rbxassetid://4506925595"] = {name = "Polar Bear", prices = {["default"] = 94.5, ["Fly"] = 177.12, ["Ride"] = 134.06, ["Fly|Ride"] = 163.52, ["Neon"] = 401.92, ["Neon|Fly"] = 526.32, ["Neon|Ride"] = 432.87, ["Neon|Fly|Ride"] = 509.25, ["Mega"] = 1970.63, ["Mega|Fly|Ride"] = 1798.13}},
    ["rbxassetid://14639006189"] = {name = "Canada Goose", prices = {["default"] = 6.9, ["Ride"] = 49.38, ["Fly|Ride"] = 206.07, ["Neon"] = 45.94, ["Neon|Ride"] = 105.51, ["Neon|Fly|Ride"] = 281.69, ["Mega"] = 275.63, ["Mega|Ride"] = 273, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://5721844402"] = {name = "Triceratops", prices = {["default"] = 2.05, ["Ride"] = 18.73, ["Fly|Ride"] = 49.31, ["Neon"] = 25.33, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 64.32, ["Mega"] = 249.9, ["Mega|Ride"] = 243.71, ["Mega|Fly|Ride"] = 281.69}},
    ["rbxassetid://83805820117149"] = {name = "Golden Jaguar", prices = {["default"] = 11.82, ["Ride"] = 42.21, ["Fly|Ride"] = 156.19, ["Neon"] = 69.65, ["Neon|Ride"] = 91.86, ["Neon|Fly|Ride"] = 198.19, ["Mega"] = 534.87, ["Mega|Ride"] = 491.33, ["Mega|Fly|Ride"] = 514.45}},
    ["rbxassetid://13936754497"] = {name = "Pinocchio", prices = {["default"] = 2.1}},
    ["rbxassetid://17059776562"] = {name = "Ankylosaurus", prices = {["default"] = 2.05, ["Ride"] = 17.22, ["Fly|Ride"] = 211.01, ["Neon"] = 20.68, ["Neon|Ride"] = 36.75, ["Neon|Fly|Ride"] = 563.36, ["Mega"] = 273, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://3181727813"] = {name = "Horse", prices = {["default"] = 17.8, ["Fly"] = 13.13, ["Ride"] = 22.37, ["Fly|Ride"] = 42, ["Neon|Fly"] = 101818.18, ["Neon|Ride"] = 115.5, ["Neon|Fly|Ride"] = 151.77, ["Mega"] = 2109.89, ["Mega|Ride"] = 689.94, ["Mega|Fly|Ride"] = 461.02}},
    ["rbxassetid://101098195340953"] = {name = "Mexican Wolf", prices = {["default"] = 2.05, ["Fly"] = 21.12, ["Ride"] = 21.12, ["Neon"] = 2.1, ["Neon|Ride"] = 41.62, ["Neon|Fly|Ride"] = 115.65, ["Mega"] = 18.38, ["Mega|Fly"] = 281.69, ["Mega|Ride"] = 64.32, ["Mega|Fly|Ride"] = 202.79}},
    ["rbxassetid://13894408663"] = {name = "Seagull", prices = {["default"] = 3.84, ["Ride"] = 27.67, ["Neon"] = 68.88, ["Neon|Ride"] = 229.53, ["Neon|Fly|Ride"] = 204.28, ["Mega"] = 255.29, ["Mega|Fly"] = 383.27, ["Mega|Ride"] = 203.44, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://6998403532"] = {name = "Sasquatch", prices = {["default"] = 2.05, ["Fly"] = 39.38, ["Ride"] = 15.41, ["Fly|Ride"] = 44.63, ["Neon"] = 5.25, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 63.31, ["Mega"] = 104.77, ["Mega|Ride"] = 122.07, ["Mega|Fly|Ride"] = 152.24}},
    ["rbxassetid://108348392849720"] = {name = "Water Opossum", prices = {["default"] = 2.05, ["Ride"] = 65.63, ["Fly|Ride"] = 48.54, ["Neon"] = 2.63, ["Neon|Ride"] = 20.35, ["Neon|Fly|Ride"] = 56.44, ["Mega"] = 22.04, ["Mega|Ride"] = 58.38, ["Mega|Fly|Ride"] = 152.25}},
    ["rbxassetid://11758575705"] = {name = "Moon Rabbit", prices = {["default"] = 26.02, ["Fly"] = 153.83, ["Ride"] = 57.75, ["Neon"] = 160.78, ["Neon|Ride"] = 141.75, ["Neon|Fly|Ride"] = 373.47, ["Mega"] = 703.65, ["Mega|Ride"] = 918, ["Mega|Fly|Ride"] = 763.77}},
    ["rbxassetid://15922874831"] = {name = "Roadrunner", prices = {["default"] = 3.85, ["Ride"] = 42.21, ["Fly|Ride"] = 84, ["Neon"] = 10.28, ["Mega"] = 204.68, ["Mega|Ride"] = 281.69, ["Mega|Fly|Ride"] = 985.32}},
    ["rbxassetid://6060988175"] = {name = "Snowman", prices = {["default"] = 6.35, ["Fly"] = 49.38, ["Ride"] = 15.84, ["Fly|Ride"] = 94.89, ["Neon"] = 39.34, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 70.45, ["Neon|Fly|Ride"] = 158.75, ["Mega"] = 275.63, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 308.44}},
    ["rbxassetid://12720029414"] = {name = "Wood Pigeon", prices = {["default"] = 56.26, ["Fly"] = 208.89, ["Ride"] = 84, ["Fly|Ride"] = 177.24, ["Neon"] = 422, ["Neon|Ride"] = 413.44, ["Mega|Ride"] = 1760.26, ["Mega|Fly|Ride"] = 1836.19}},
    ["rbxassetid://136340738568203"] = {name = "Mr Whiskerpips", prices = {["default"] = 9.19, ["Fly"] = 49.61, ["Ride"] = 28.88, ["Fly|Ride"] = 87.94, ["Neon"] = 40.95, ["Neon|Ride"] = 60.22, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 223.13, ["Mega|Ride"] = 267.75, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://127204329704553"] = {name = "German Shepherd", prices = {["default"] = 65.58, ["Fly"] = 114.81, ["Ride"] = 93.08, ["Fly|Ride"] = 131.25, ["Neon"] = 149.63, ["Neon|Ride"] = 237.38, ["Neon|Fly|Ride"] = 311.21, ["Mega"] = 1988.78, ["Mega|Ride"] = 761.25, ["Mega|Fly|Ride"] = 842.44}},
    ["rbxassetid://99868640713300"] = {name = "Puptune", prices = {["default"] = 13.13, ["Ride"] = 32.82, ["Fly|Ride"] = 97.07, ["Neon"] = 45.38, ["Neon|Fly"] = 249.38, ["Neon|Ride"] = 64.88, ["Neon|Fly|Ride"] = 139.81, ["Mega"] = 288.75, ["Mega|Ride"] = 223.13, ["Mega|Fly|Ride"] = 358.32}},
    ["rbxassetid://9993276067"] = {name = "2022 Uplift Butterfly", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 45.94, ["Fly|Ride"] = 105, ["Neon"] = 53.82, ["Neon|Ride"] = 63.63, ["Neon|Fly|Ride"] = 550.86, ["Mega"] = 618.52, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 211.01}},
    ["rbxassetid://136574776317301"] = {name = "Sweetheart Rat", prices = {["default"] = 7.88, ["Ride"] = 43.71, ["Fly|Ride"] = 153.83, ["Neon"] = 52.5, ["Neon|Ride"] = 105.71, ["Neon|Fly|Ride"] = 524.88, ["Mega"] = 257.01, ["Mega|Ride"] = 259.03, ["Mega|Fly|Ride"] = 313.94}},
    ["rbxassetid://17649489402"] = {name = "Cow Calf", prices = {["default"] = 8.97, ["Fly"] = 65.63, ["Ride"] = 31.5, ["Neon"] = 39.38, ["Neon|Ride"] = 91.82, ["Neon|Fly|Ride"] = 211.01, ["Mega"] = 306.43, ["Mega|Fly"] = 563.36, ["Mega|Ride"] = 273.12, ["Mega|Fly|Ride"] = 481.95}},
    ["rbxassetid://77869404304609"] = {name = "Budgie Witch", prices = {["default"] = 2.05, ["Fly"] = 5345.37, ["Fly|Ride"] = 65.63, ["Neon"] = 2.05, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 11.82, ["Mega|Ride"] = 66.93, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://111676861947081"] = {name = "The Black Dog", prices = {["default"] = 2.1, ["Ride"] = 30.97, ["Neon"] = 9.18, ["Neon|Fly"] = 105.51, ["Neon|Ride"] = 76.39, ["Mega"] = 98.47, ["Mega|Fly|Ride"] = 274.3}},
    ["rbxassetid://13104122472"] = {name = "Borhyaena Gigantica", prices = {["default"] = 2.1, ["Ride"] = 63.31, ["Neon"] = 22.58, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 209.94, ["Mega"] = 281.69, ["Mega|Ride"] = 394.56}},
    ["rbxassetid://105232492496005"] = {name = "Firefighter Gibbon", prices = {["default"] = 3.42, ["Ride"] = 31.01, ["Neon"] = 10.4, ["Neon|Ride"] = 42.21, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 78.75, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 264.8}},
    ["rbxassetid://3409443514"] = {name = "Elephant", prices = {["default"] = 472.03, ["Ride"] = 523.69, ["Fly|Ride"] = 492.19, ["Neon|Ride"] = 1312.5, ["Neon|Fly|Ride"] = 1397.82, ["Mega|Fly|Ride"] = 5249.99}},
    ["rbxassetid://10137833682"] = {name = "Brown-Chested Pheasant", prices = {["default"] = 3.93, ["Fly"] = 19.69, ["Ride"] = 21, ["Fly|Ride"] = 56.98, ["Neon"] = 27.44, ["Neon|Ride"] = 63.31, ["Mega"] = 296.08, ["Mega|Ride"] = 281.69, ["Mega|Fly|Ride"] = 321.57}},
    ["rbxassetid://12490691849"] = {name = "Gecko", prices = {["default"] = 10.57, ["Fly"] = 69.86, ["Ride"] = 22.98, ["Fly|Ride"] = 84.41, ["Neon"] = 47.25, ["Neon|Fly"] = 315, ["Neon|Ride"] = 76.91, ["Neon|Fly|Ride"] = 107.76, ["Mega"] = 272.2, ["Mega|Ride"] = 281.69, ["Mega|Fly|Ride"] = 327.88}},
    ["rbxassetid://9913459163"] = {name = "Trapdoor Snail", prices = {["default"] = 2.1, ["Fly"] = 91.88, ["Ride"] = 23.23, ["Fly|Ride"] = 316.5, ["Neon"] = 11.63, ["Neon|Ride"] = 153.8, ["Mega"] = 112.9, ["Mega|Ride"] = 354.38, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://124413732651376"] = {name = "Gumball Caterpillar", prices = {["default"] = 2.1, ["Fly"] = 31.66, ["Ride"] = 20.37, ["Fly|Ride"] = 99.18, ["Neon"] = 3.92, ["Neon|Fly"] = 41.96, ["Neon|Ride"] = 24.94, ["Neon|Fly|Ride"] = 61.72, ["Mega"] = 45.91, ["Mega|Ride"] = 104.85, ["Mega|Fly|Ride"] = 186.35}},
    ["rbxassetid://96107383056013"] = {name = "Gummy Guana", prices = {["default"] = 2.05, ["Ride"] = 70.56, ["Neon"] = 2.1, ["Neon|Ride"] = 21.12, ["Neon|Fly|Ride"] = 99.02, ["Mega"] = 13.7, ["Mega|Ride"] = 39.15, ["Mega|Fly|Ride"] = 185.35}},
    ["rbxassetid://3261465951"] = {name = "Blue Egg", prices = {["default"] = 1443.75}},
    ["rbxassetid://11245006051"] = {name = "Therapy Dog", prices = {["default"] = 5.25, ["Ride"] = 45.38, ["Fly|Ride"] = 51.19, ["Neon"] = 73.08, ["Neon|Fly"] = 141.38, ["Neon|Ride"] = 76.39, ["Neon|Fly|Ride"] = 183.64, ["Mega"] = 560.18, ["Mega|Ride"] = 393.62, ["Mega|Fly|Ride"] = 1053.89}},
    ["rbxassetid://76323474173289"] = {name = "Kelp Crewmate", prices = {["default"] = 2.1, ["Neon"] = 4.6, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 56.97, ["Neon|Fly|Ride"] = 122.81, ["Mega"] = 41.16, ["Mega|Ride"] = 36.75, ["Mega|Fly|Ride"] = 223.79}},
    ["rbxassetid://14978701264"] = {name = "Scarecrow Horse", prices = {["default"] = 2.05, ["Fly"] = 42.21, ["Ride"] = 21, ["Fly|Ride"] = 524.99, ["Neon"] = 5.25, ["Neon|Ride"] = 30.97, ["Neon|Fly|Ride"] = 84, ["Mega"] = 52.5, ["Mega|Ride"] = 140.43, ["Mega|Fly|Ride"] = 105.51}},
    ["rbxassetid://3409443801"] = {name = "Lion", prices = {["default"] = 364.88, ["Fly"] = 563.36, ["Ride"] = 387.19, ["Fly|Ride"] = 429.93, ["Neon|Ride"] = 1571.07, ["Neon|Fly|Ride"] = 1476.92, ["Mega|Fly|Ride"] = 7455.24}},
    ["rbxassetid://13979014954"] = {name = "Fossa", prices = {["default"] = 2.49, ["Fly"] = 196.88, ["Ride"] = 59.07, ["Fly|Ride"] = 141.38, ["Neon"] = 26.25, ["Neon|Ride"] = 130.2, ["Mega"] = 210, ["Mega|Ride"] = 255.92, ["Mega|Fly|Ride"] = 419.88}},
    ["rbxassetid://137886461285917"] = {name = "Angus Cow", prices = {["default"] = 2.05, ["Ride"] = 35.88, ["Neon"] = 2.1, ["Neon|Fly"] = 28.88, ["Neon|Ride"] = 13.13, ["Mega"] = 22.3, ["Mega|Fly"] = 189, ["Mega|Ride"] = 70.39, ["Mega|Fly|Ride"] = 150.24}},
    ["rbxassetid://128343324254978"] = {name = "Blue Cat", prices = {["default"] = 2.1, ["Ride"] = 843.96, ["Neon"] = 2.1, ["Neon|Ride"] = 49.7, ["Mega"] = 16.28, ["Mega|Ride"] = 77.44, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://79274485636628"] = {name = "Indian Flying Fox", prices = {["default"] = 6.56, ["Fly"] = 56.95, ["Ride"] = 36.28, ["Fly|Ride"] = 142.99, ["Neon"] = 45.93, ["Neon|Ride"] = 109.72, ["Neon|Fly|Ride"] = 234.94, ["Mega"] = 249.38, ["Mega|Ride"] = 233.16, ["Mega|Fly|Ride"] = 309.7}},
    ["rbxassetid://96039704958671"] = {name = "Singularity Pisces", prices = {["default"] = 9.19, ["Ride"] = 26.25, ["Neon"] = 70.7, ["Neon|Ride"] = 99.18, ["Neon|Fly|Ride"] = 840, ["Mega"] = 306.43, ["Mega|Ride"] = 107.87, ["Mega|Fly|Ride"] = 616.23}},
    ["rbxassetid://12489494348"] = {name = "Komodo Dragon", prices = {["default"] = 2.1, ["Neon"] = 98.44, ["Mega"] = 582.74, ["Mega|Fly|Ride"] = 479.07}},
    ["rbxassetid://14360919129"] = {name = "Flaming Zebra", prices = {["default"] = 9.19, ["Ride"] = 21.31, ["Fly|Ride"] = 211.01, ["Neon"] = 126.6, ["Neon|Ride"] = 109.12, ["Neon|Fly|Ride"] = 183.58, ["Mega"] = 491.13, ["Mega|Ride"] = 478.07, ["Mega|Fly|Ride"] = 492.66}},
    ["rbxassetid://108242367048842"] = {name = "Honey Badger", prices = {["default"] = 349.13, ["Ride"] = 360.94, ["Fly|Ride"] = 560.18, ["Neon"] = 1312.5, ["Neon|Ride"] = 1337.67, ["Neon|Fly|Ride"] = 1405.69, ["Mega|Fly|Ride"] = 3726.19}},
    ["rbxassetid://11119262646"] = {name = "Evil Chickatrice", prices = {["default"] = 4.6, ["Fly"] = 28.3, ["Ride"] = 16.78, ["Fly|Ride"] = 43.32, ["Neon"] = 23.63, ["Neon|Ride"] = 39.03, ["Neon|Fly|Ride"] = 212.63, ["Mega"] = 717.38, ["Mega|Ride"] = 261.64, ["Mega|Fly|Ride"] = 280.62}},
    ["rbxassetid://120631772928905"] = {name = "Subzero Scorpion", prices = {["default"] = 4.98, ["Ride"] = 34.13, ["Fly|Ride"] = 99.18, ["Neon"] = 105.51, ["Mega"] = 238.43, ["Mega|Fly|Ride"] = 840}},
    ["rbxassetid://70394243440806"] = {name = "Ghostly Cat", prices = {["default"] = 5.55, ["Ride"] = 31.5, ["Fly|Ride"] = 229.59, ["Neon"] = 19.69, ["Neon|Ride"] = 56.98, ["Neon|Fly|Ride"] = 111.84, ["Mega"] = 135.14, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://108186720416551"] = {name = "Storm Condor", prices = {["default"] = 2.1, ["Ride"] = 15.74, ["Fly|Ride"] = 84.41, ["Neon"] = 7.19, ["Neon|Fly"] = 139.27, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 141.38, ["Mega"] = 27.57, ["Mega|Fly"] = 112.9, ["Mega|Ride"] = 69.65, ["Mega|Fly|Ride"] = 151.48}},
    ["rbxassetid://11181152874"] = {name = "Mule", prices = {["default"] = 25.72, ["Ride"] = 61.2, ["Neon"] = 178.47, ["Neon|Ride"] = 189, ["Neon|Fly|Ride"] = 377.68, ["Mega"] = 2493.75, ["Mega|Ride"] = 983.21, ["Mega|Fly|Ride"] = 891.62}},
    ["rbxassetid://94781392732758"] = {name = "Onza", prices = {["default"] = 2.05, ["Fly"] = 573.91, ["Ride"] = 21.94, ["Neon"] = 7.44, ["Neon|Fly"] = 183.58, ["Neon|Ride"] = 31.6, ["Neon|Fly|Ride"] = 105.51, ["Mega"] = 50.27, ["Mega|Ride"] = 87.13, ["Mega|Fly|Ride"] = 127.32}},
    ["rbxassetid://102763887893057"] = {name = "Cherub Chipmunk", prices = {["default"] = 2.1, ["Ride"] = 32.82, ["Fly|Ride"] = 45.93, ["Neon"] = 3.94, ["Neon|Fly"] = 30.98, ["Neon|Ride"] = 28.48, ["Neon|Fly|Ride"] = 155.76, ["Mega"] = 27.54, ["Mega|Fly"] = 53.82, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 144.2}},
    ["rbxassetid://104845330408668"] = {name = "Icy Porcupine", prices = {["default"] = 2.05, ["Fly"] = 1519.88, ["Ride"] = 17, ["Fly|Ride"] = 70.7, ["Neon"] = 8.24, ["Neon|Fly|Ride"] = 141.38, ["Mega"] = 63, ["Mega|Ride"] = 94.5, ["Mega|Fly|Ride"] = 151.95}},
    ["rbxassetid://12597275903"] = {name = "White Sand Dollar", prices = {["default"] = 52.45, ["Fly"] = 112.9, ["Ride"] = 52.5, ["Fly|Ride"] = 110.14, ["Neon"] = 240.77, ["Neon|Ride"] = 196.23, ["Neon|Fly|Ride"] = 718.6, ["Mega|Ride"] = 949.46, ["Mega|Fly|Ride"] = 819}},
    ["rbxassetid://9901393350"] = {name = "Irish Water Spaniel", prices = {["default"] = 262.5, ["Ride"] = 301.87, ["Fly|Ride"] = 433.13, ["Neon"] = 1133.02, ["Neon|Ride"] = 1081.5, ["Neon|Fly|Ride"] = 1018.5, ["Mega"] = 12659.24, ["Mega|Fly|Ride"] = 4700.11}},
    ["rbxassetid://128640048014369"] = {name = "River Otter", prices = {["default"] = 2.1, ["Ride"] = 24.28, ["Neon"] = 21, ["Mega"] = 78.75, ["Mega|Fly"] = 214.59, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 354.37}},
    ["rbxassetid://138984599254588"] = {name = "Tree Sasquatch", prices = {["default"] = 3.08, ["Ride"] = 84.41, ["Neon"] = 13, ["Neon|Fly"] = 24.94, ["Neon|Ride"] = 107.63, ["Neon|Fly|Ride"] = 141.38, ["Mega"] = 52.5, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 311.21}},
    ["rbxassetid://15870220155"] = {name = "Vulture", prices = {["default"] = 2.1, ["Ride"] = 31.01, ["Neon"] = 32.82, ["Mega"] = 472.5, ["Mega|Ride"] = 337.32, ["Mega|Fly|Ride"] = 306.38}},
    ["rbxassetid://7734902490"] = {name = "Halloween Black Mummy Cat", prices = {["default"] = 2.1, ["Ride"] = 23.76, ["Neon"] = 4.86, ["Neon|Ride"] = 20.05, ["Neon|Fly|Ride"] = 84.41, ["Mega"] = 49.61, ["Mega|Ride"] = 53.96, ["Mega|Fly|Ride"] = 169.84}},
    ["rbxassetid://116677376014234"] = {name = "Sunflower Friend", prices = {["default"] = 2.05, ["Ride"] = 59.07, ["Neon"] = 7.87, ["Mega"] = 28.27, ["Mega|Ride"] = 41.5, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://13186022212"] = {name = "Grinmoire", prices = {["default"] = 2.1, ["Fly"] = 57.75, ["Ride"] = 16.31, ["Fly|Ride"] = 45.93, ["Neon"] = 3.56, ["Neon|Ride"] = 43.26, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 31.4, ["Mega|Fly"] = 87.57, ["Mega|Ride"] = 95.82, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://11119263014"] = {name = "Chickatrice", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 13.12, ["Fly|Ride"] = 55.13, ["Neon"] = 7.44, ["Neon|Fly"] = 31.01, ["Neon|Ride"] = 24.28, ["Neon|Fly|Ride"] = 70.7, ["Mega"] = 127.81, ["Mega|Ride"] = 129.94, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://13104110160"] = {name = "Blue Ringed Octopus", prices = {["default"] = 26.25, ["Fly"] = 70.7, ["Ride"] = 64.03, ["Fly|Ride"] = 113.35, ["Neon"] = 118.13, ["Neon|Ride"] = 126.6, ["Mega"] = 360.93, ["Mega|Fly"] = 393.75, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 520.06}},
    ["rbxassetid://16088265753"] = {name = "Flaming Fox", prices = {["default"] = 59.07, ["Ride"] = 88.6, ["Neon"] = 393.75, ["Neon|Ride"] = 354.38, ["Neon|Fly|Ride"] = 353.07, ["Mega|Ride"] = 1757.54, ["Mega|Fly|Ride"] = 1299.38}},
    ["rbxassetid://84105347355723"] = {name = "Gibbon", prices = {["default"] = 2.05, ["Fly|Ride"] = 131.25, ["Neon"] = 3.94, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 278.52, ["Mega"] = 23.63, ["Mega|Ride"] = 91.27, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://9543194411"] = {name = "Swordfish", prices = {["default"] = 2.05, ["Fly"] = 22.11, ["Ride"] = 12.06, ["Fly|Ride"] = 39.04, ["Neon"] = 2.1, ["Neon|Ride"] = 15.78, ["Neon|Fly|Ride"] = 70.7, ["Mega"] = 27.41, ["Mega|Fly"] = 157.5, ["Mega|Ride"] = 49.37, ["Mega|Fly|Ride"] = 124.69}},
    ["rbxassetid://11706157391"] = {name = "Steppe Lion", prices = {["default"] = 6.57, ["Ride"] = 41.76, ["Fly|Ride"] = 131.25, ["Neon"] = 70.7, ["Neon|Ride"] = 149.81, ["Mega"] = 613.99, ["Mega|Ride"] = 281.69, ["Mega|Fly|Ride"] = 490.23}},
    ["rbxassetid://18119064023"] = {name = "Bald Eagle", prices = {["default"] = 196.88, ["Fly"] = 261.45, ["Ride"] = 420.93, ["Fly|Ride"] = 417.77, ["Neon|Ride"] = 1476.92, ["Mega"] = 6189.31, ["Mega|Fly|Ride"] = 6751.6}},
    ["rbxassetid://6060991172"] = {name = "Lynx", prices = {["default"] = 14.43, ["Fly"] = 209.88, ["Ride"] = 52.37, ["Fly|Ride"] = 105.51, ["Neon"] = 168, ["Neon|Ride"] = 137.62, ["Neon|Fly|Ride"] = 183.75, ["Mega|Ride"] = 634.08, ["Mega|Fly|Ride"] = 567}},
    ["rbxassetid://10614198346"] = {name = "Pomeranian", prices = {["default"] = 2.1, ["Ride"] = 14.44, ["Neon"] = 3.83, ["Neon|Ride"] = 25.26, ["Mega"] = 76.13, ["Mega|Ride"] = 129.51, ["Mega|Fly|Ride"] = 221.82}},
    ["rbxassetid://13663102008"] = {name = "Angler Fish", prices = {["default"] = 2.1, ["Fly"] = 208.62, ["Ride"] = 15.84, ["Neon"] = 15.75, ["Neon|Ride"] = 13.13, ["Mega"] = 211.32, ["Mega|Ride"] = 352.3}},
    ["rbxassetid://5067925193"] = {name = "Toy Monkey", prices = {["default"] = 22.3, ["Fly"] = 257.42, ["Ride"] = 43.32, ["Fly|Ride"] = 57.7, ["Neon"] = 276.41, ["Neon|Ride"] = 275.63, ["Neon|Fly|Ride"] = 272.45, ["Mega"] = 2531.86, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 632.98}},
    ["rbxassetid://15698960105"] = {name = "Kookaburra", prices = {["default"] = 76.08, ["Fly"] = 459.16, ["Ride"] = 103.95, ["Fly|Ride"] = 155.09, ["Neon"] = 519.74, ["Neon|Ride"] = 456.74, ["Neon|Fly|Ride"] = 413.44, ["Mega"] = 3095.19, ["Mega|Fly|Ride"] = 2143.52}},
    ["rbxassetid://14266900917"] = {name = "Ring-tailed Lemur", prices = {["default"] = 164.07, ["Fly"] = 502.16, ["Ride"] = 251.99, ["Fly|Ride"] = 322.83, ["Neon"] = 914.64, ["Neon|Ride"] = 840, ["Neon|Fly|Ride"] = 1167.84, ["Mega"] = 4923.4, ["Mega|Fly|Ride"] = 3221.79}},
    ["rbxassetid://10467419131"] = {name = "Leopard Cat", prices = {["default"] = 7.67, ["Fly"] = 66.48, ["Ride"] = 42.21, ["Fly|Ride"] = 167.14, ["Neon"] = 45.94, ["Neon|Fly"] = 71.64, ["Neon|Ride"] = 112.9, ["Neon|Fly|Ride"] = 764.01, ["Mega"] = 367.5, ["Mega|Ride"] = 387.4, ["Mega|Fly|Ride"] = 441.26}},
    ["rbxassetid://6498256485"] = {name = "Crab", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 15.84, ["Fly|Ride"] = 39.26, ["Neon"] = 6.55, ["Neon|Fly"] = 70.7, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 70.7, ["Mega"] = 156.09, ["Mega|Ride"] = 141.38, ["Mega|Fly|Ride"] = 124.69}},
    ["rbxassetid://5721843587"] = {name = "Glyptodon", prices = {["default"] = 2.26, ["Fly"] = 39.38, ["Ride"] = 13.13, ["Fly|Ride"] = 48.57, ["Neon"] = 15.64, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 101.11, ["Mega"] = 239.48, ["Mega|Ride"] = 181.13, ["Mega|Fly|Ride"] = 276.94}},
    ["rbxassetid://13979141397"] = {name = "Giant Anteater", prices = {["default"] = 262.5, ["Fly"] = 422, ["Ride"] = 301.23, ["Fly|Ride"] = 409.33, ["Neon"] = 1294.42, ["Neon|Fly"] = 1687.91, ["Neon|Ride"] = 1273.13, ["Neon|Fly|Ride"] = 1774.5, ["Mega"] = 5345.37, ["Mega|Fly|Ride"] = 5499.38}},
    ["rbxassetid://109730629255705"] = {name = "Ruddy Duck", prices = {["default"] = 2.1, ["Ride"] = 60.74, ["Neon"] = 7.88, ["Neon|Fly|Ride"] = 118125, ["Mega"] = 23.63, ["Mega|Ride"] = 137.71}},
    ["rbxassetid://6498259006"] = {name = "Clownfish", prices = {["default"] = 3.03, ["Fly"] = 52.5, ["Ride"] = 13.79, ["Fly|Ride"] = 55.13, ["Neon"] = 21.11, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 97.13, ["Mega"] = 210, ["Mega|Ride"] = 178.71, ["Mega|Fly|Ride"] = 236.23}},
    ["rbxassetid://11758569695"] = {name = "Amami Rabbit", prices = {["default"] = 14.44, ["Ride"] = 141.64, ["Fly|Ride"] = 87.57, ["Neon"] = 78.72, ["Neon|Fly|Ride"] = 509.25, ["Mega"] = 540.14, ["Mega|Ride"] = 482.84, ["Mega|Fly|Ride"] = 520.02}},
    ["rbxassetid://11505509482"] = {name = "Ice Wolf", prices = {["default"] = 70.49, ["Fly"] = 137.16, ["Ride"] = 83.35, ["Fly|Ride"] = 91.88, ["Neon|Ride"] = 551.25, ["Neon|Fly|Ride"] = 328.13, ["Mega|Fly|Ride"] = 1470.6}},
    ["rbxassetid://9994480266"] = {name = "Royal Palace Spaniel", prices = {["default"] = 14.44, ["Fly"] = 25.45, ["Ride"] = 22.02, ["Fly|Ride"] = 61.69, ["Neon"] = 107.91, ["Neon|Ride"] = 77.7, ["Neon|Fly|Ride"] = 141.38, ["Mega"] = 703.65, ["Mega|Ride"] = 733.69, ["Mega|Fly|Ride"] = 379.58}},
    ["rbxassetid://100897154120273"] = {name = "Clumpty", prices = {["default"] = 2.05, ["Ride"] = 15.75, ["Neon"] = 2.1, ["Neon|Ride"] = 196.25, ["Neon|Fly|Ride"] = 194.01, ["Mega"] = 15.75, ["Mega|Fly|Ride"] = 422}},
    ["rbxassetid://11108831285"] = {name = "Ocelot", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 15.74, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Ride"] = 20.05, ["Neon|Fly|Ride"] = 67.38, ["Mega"] = 17.07, ["Mega|Ride"] = 32.26, ["Mega|Fly|Ride"] = 76.9}},
    ["rbxassetid://99323773370664"] = {name = "Dire Wolf", prices = {["default"] = 7.76, ["Ride"] = 47.09, ["Fly|Ride"] = 153.67, ["Neon"] = 22.46, ["Neon|Fly"] = 116.13, ["Neon|Ride"] = 53.7, ["Neon|Fly|Ride"] = 105, ["Mega"] = 103.69, ["Mega|Ride"] = 116.82, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://17649307413"] = {name = "Mini Pig", prices = {["default"] = 1338.75, ["Ride"] = 1391.25, ["Fly|Ride"] = 1456.88, ["Neon"] = 6751.6, ["Neon|Ride"] = 4219.76, ["Neon|Fly|Ride"] = 4148.01, ["Mega"] = 18144.9, ["Mega|Fly|Ride"] = 13636.88}},
    ["rbxassetid://12720029753"] = {name = "Border Collie", prices = {["default"] = 433.08, ["Ride"] = 442.68, ["Fly|Ride"] = 540.32, ["Neon|Ride"] = 1659.89, ["Neon|Fly|Ride"] = 1874.25, ["Mega"] = 13769.82, ["Mega|Fly|Ride"] = 5627.72}},
    ["rbxassetid://4440866760"] = {name = "Pig", prices = {["default"] = 260, ["Ride"] = 304.5, ["Fly|Ride"] = 367.5, ["Neon"] = 721.88, ["Neon|Ride"] = 590.63, ["Neon|Fly|Ride"] = 738.94, ["Mega|Fly|Ride"] = 2362.5}},
    ["rbxassetid://4506925854"] = {name = "Arctic Fox", prices = {["default"] = 225.89, ["Fly"] = 358.7, ["Ride"] = 277.28, ["Fly|Ride"] = 342.05, ["Neon"] = 793.32, ["Neon|Fly"] = 721.88, ["Neon|Ride"] = 867.59, ["Neon|Fly|Ride"] = 721.88, ["Mega"] = 4079.45, ["Mega|Ride"] = 2813.52, ["Mega|Fly|Ride"] = 2529.75}},
    ["rbxassetid://11758575618"] = {name = "Black Moon Bear", prices = {["default"] = 2.05, ["Fly"] = 28.49, ["Ride"] = 18.63, ["Fly|Ride"] = 42.21, ["Neon"] = 3.89, ["Neon|Fly"] = 153.8, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 53.82, ["Mega"] = 45.92, ["Mega|Ride"] = 39.58, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://15547272520"] = {name = "Christmas Pudding Pup", prices = {["default"] = 153.57, ["Ride"] = 171.94, ["Fly|Ride"] = 332.33, ["Neon"] = 926.89, ["Neon|Ride"] = 717.24, ["Neon|Fly|Ride"] = 732.38, ["Mega"] = 2926.41, ["Mega|Ride"] = 2673.22, ["Mega|Fly|Ride"] = 1903.13}},
    ["rbxassetid://78519945248690"] = {name = "Zombie Chick", prices = {["default"] = 2.1, ["Fly"] = 77.88, ["Ride"] = 24.28, ["Fly|Ride"] = 36.75, ["Neon"] = 3.84, ["Neon|Ride"] = 32.72, ["Neon|Fly|Ride"] = 71.75, ["Mega"] = 39.38, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 153.78}},
    ["rbxassetid://10357178561"] = {name = "Ibis", prices = {["default"] = 2.1, ["Fly"] = 15.36, ["Ride"] = 13.13, ["Fly|Ride"] = 36.3, ["Neon"] = 15.83, ["Neon|Ride"] = 40.19, ["Neon|Fly|Ride"] = 70.7, ["Mega"] = 141.38, ["Mega|Ride"] = 135.05, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://96759122303055"] = {name = "Clubtail Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 17.07, ["Neon"] = 2.1, ["Mega"] = 24.94, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://12778628897"] = {name = "Karate Gorilla", prices = {["default"] = 31.16, ["Ride"] = 66.94, ["Fly|Ride"] = 420.93, ["Neon"] = 260.57, ["Neon|Ride"] = 420, ["Mega"] = 1147.5, ["Mega|Ride"] = 765.38, ["Mega|Fly|Ride"] = 970.55}},
    ["rbxassetid://13104121371"] = {name = "Poison Dart Frog", prices = {["default"] = 2.1, ["Fly"] = 65.6, ["Ride"] = 29.54, ["Neon"] = 33.75, ["Neon|Fly|Ride"] = 281.69, ["Mega"] = 328.13, ["Mega|Ride"] = 295.4}},
    ["rbxassetid://71881209536633"] = {name = "Humbug", prices = {["default"] = 2.05, ["Ride"] = 15.84, ["Neon"] = 2.6, ["Neon|Fly"] = 42.21, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 169.85, ["Mega"] = 17.93, ["Mega|Fly"] = 105.51, ["Mega|Ride"] = 65.6, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://11109314958"] = {name = "Ghost Wolf", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 11.82, ["Fly|Ride"] = 45.38, ["Neon"] = 6.35, ["Neon|Fly"] = 78.08, ["Neon|Ride"] = 21.2, ["Neon|Fly|Ride"] = 74.91, ["Mega"] = 47.25, ["Mega|Fly"] = 126.6, ["Mega|Ride"] = 62.2, ["Mega|Fly|Ride"] = 112.88}},
    ["rbxassetid://16088267136"] = {name = "Wildfire Hawk", prices = {["default"] = 2.1, ["Fly"] = 55.08, ["Ride"] = 28.47, ["Fly|Ride"] = 55.26, ["Neon"] = 26.81, ["Neon|Ride"] = 48.57, ["Neon|Fly|Ride"] = 249.17, ["Mega"] = 237.57, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://16898328648"] = {name = "Preppy Capuchin Monkey", prices = {["default"] = 6.57, ["Ride"] = 19, ["Neon"] = 119.78, ["Neon|Ride"] = 141.38, ["Mega"] = 388.23, ["Mega|Ride"] = 331.26, ["Mega|Fly|Ride"] = 306.38}},
    ["rbxassetid://15921713413"] = {name = "Thorny Devil", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Fly|Ride"] = 52.5, ["Neon"] = 20.25, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 688.56, ["Mega"] = 306.38, ["Mega|Ride"] = 444.09}},
    ["rbxassetid://16441364976"] = {name = "Gold Mahi Mahi", prices = {["default"] = 2.05, ["Fly"] = 26.24, ["Ride"] = 20.05, ["Fly|Ride"] = 84, ["Neon"] = 2.81, ["Neon|Ride"] = 25.33, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 32.82, ["Mega|Ride"] = 124.69, ["Mega|Fly|Ride"] = 316.5}},
    ["rbxassetid://8077189117"] = {name = "Puffin", prices = {["default"] = 91.88, ["Fly"] = 196.88, ["Ride"] = 154.35, ["Fly|Ride"] = 141.75, ["Neon"] = 719.49, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 780.67, ["Neon|Fly|Ride"] = 1224.48, ["Mega"] = 8439.5, ["Mega|Fly|Ride"] = 2527.65}},
    ["rbxassetid://8663441120"] = {name = "Lunar Tiger", prices = {["default"] = 2.1, ["Fly"] = 18.32, ["Ride"] = 11.82, ["Fly|Ride"] = 36.93, ["Neon"] = 2.1, ["Neon|Ride"] = 15.84, ["Neon|Fly|Ride"] = 61.48, ["Mega"] = 21, ["Mega|Ride"] = 34.74, ["Mega|Fly|Ride"] = 118.12}},
    ["rbxassetid://17174216294"] = {name = "Skunk", prices = {["default"] = 3.94, ["Fly"] = 68.88, ["Ride"] = 56.98, ["Fly|Ride"] = 141.38, ["Neon"] = 49.23, ["Neon|Ride"] = 104.41, ["Neon|Fly|Ride"] = 281.69, ["Mega"] = 229.53, ["Mega|Ride"] = 242.82, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://13981141292"] = {name = "Kiwi", prices = {["default"] = 23.15, ["Ride"] = 73.23, ["Fly|Ride"] = 170.63, ["Neon"] = 91.88, ["Neon|Ride"] = 211.01, ["Neon|Fly|Ride"] = 429.21, ["Mega"] = 687.75, ["Mega|Ride"] = 765.38, ["Mega|Fly|Ride"] = 704.7}},
    ["rbxassetid://3409443617"] = {name = "Meerkat", prices = {["default"] = 154.87, ["Ride"] = 183.75, ["Fly|Ride"] = 263.65, ["Neon"] = 611.87, ["Neon|Ride"] = 664.25, ["Neon|Fly|Ride"] = 787.5, ["Mega|Fly|Ride"] = 3281.25}},
    ["rbxassetid://99042906016947"] = {name = "Seafoam Butterfly", prices = {["default"] = 14.96, ["Neon"] = 74.6, ["Neon|Ride"] = 88.62, ["Mega"] = 286.79, ["Mega|Ride"] = 406.88, ["Mega|Fly|Ride"] = 612.76}},
    ["rbxassetid://15504847683"] = {name = "Gingerbread Hare", prices = {["default"] = 11.82, ["Fly"] = 84.41, ["Ride"] = 118.13, ["Fly|Ride"] = 631.92, ["Neon"] = 78.75, ["Neon|Ride"] = 168.8, ["Neon|Fly|Ride"] = 231, ["Mega"] = 548.58, ["Mega|Ride"] = 884.72, ["Mega|Fly|Ride"] = 563.36}},
    ["rbxassetid://15302316802"] = {name = "Peppermint Penguin", prices = {["default"] = 918.75, ["Fly"] = 1439.82, ["Ride"] = 905.63, ["Fly|Ride"] = 1049.99, ["Neon|Ride"] = 4151.19, ["Neon|Fly|Ride"] = 3906.05, ["Mega|Fly|Ride"] = 11928}},
    ["rbxassetid://10318106124"] = {name = "Scarlet Butterfly", prices = {["default"] = 4.77, ["Fly"] = 16.53, ["Ride"] = 13.11, ["Fly|Ride"] = 45.94, ["Neon"] = 19.47, ["Neon|Fly"] = 111.57, ["Neon|Ride"] = 76.91, ["Neon|Fly|Ride"] = 179.36, ["Mega"] = 117.11, ["Mega|Fly"] = 563.36, ["Mega|Ride"] = 177.19, ["Mega|Fly|Ride"] = 533.4}},
    ["rbxassetid://14145989411"] = {name = "Toy Poodle", prices = {["default"] = 2.45, ["Fly"] = 13925.16, ["Ride"] = 52.81, ["Neon"] = 19.69, ["Neon|Ride"] = 61.36, ["Neon|Fly|Ride"] = 91.74, ["Mega"] = 212.63, ["Mega|Ride"] = 147, ["Mega|Fly|Ride"] = 236.24}},
    ["rbxassetid://82833859118891"] = {name = "Snowy Mammoth", prices = {["default"] = 2.05, ["Fly"] = 33.77, ["Ride"] = 18.38, ["Fly|Ride"] = 942.38, ["Neon"] = 9.19, ["Neon|Ride"] = 41.16, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 52.5, ["Mega|Ride"] = 133.68, ["Mega|Fly|Ride"] = 284.6}},
    ["rbxassetid://12917346501"] = {name = "Happy Duckling", prices = {["default"] = 10.5, ["Fly"] = 45.93, ["Ride"] = 31.49, ["Fly|Ride"] = 127.25, ["Neon"] = 60.04, ["Neon|Ride"] = 75.96, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 326.82, ["Mega|Ride"] = 313.69, ["Mega|Fly|Ride"] = 374.07}},
    ["rbxassetid://7064993901"] = {name = "2021 Uplift Butterfly", prices = {["default"] = 2.1, ["Fly"] = 15.49, ["Ride"] = 18.38, ["Fly|Ride"] = 49.61, ["Neon"] = 18.36, ["Neon|Fly"] = 141.38, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 78.49, ["Mega"] = 189.9, ["Mega|Ride"] = 278.5, ["Mega|Fly|Ride"] = 168.56}},
    ["rbxassetid://10926054144"] = {name = "Slug", prices = {["default"] = 2.1, ["Ride"] = 14.44, ["Neon"] = 10.5, ["Neon|Fly"] = 13125, ["Neon|Ride"] = 31.59, ["Neon|Fly|Ride"] = 57.46, ["Mega"] = 55.94, ["Mega|Ride"] = 266.44}},
    ["rbxassetid://11571113906"] = {name = "Glacier Moth", prices = {["default"] = 135.05, ["Ride"] = 204.68, ["Fly|Ride"] = 261.64, ["Neon"] = 534.87, ["Neon|Fly"] = 590.63, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 1325.01, ["Mega|Fly|Ride"] = 2441.14}},
    ["rbxassetid://73641371341710"] = {name = "Ice Cube", prices = {["default"] = 2.1, ["Ride"] = 24.28, ["Neon"] = 5.25, ["Neon|Fly"] = 76.91, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 70.7, ["Mega"] = 61.95, ["Mega|Fly"] = 141.38, ["Mega|Ride"] = 90.04, ["Mega|Fly|Ride"] = 232.32}},
    ["rbxassetid://13077767764"] = {name = "Eel", prices = {["default"] = 3.26, ["Neon"] = 17.18, ["Neon|Ride"] = 313.69, ["Mega"] = 169.32, ["Mega|Ride"] = 163.7, ["Mega|Fly|Ride"] = 330.75}},
    ["rbxassetid://134995672989153"] = {name = "Hammerhead Shark", prices = {["default"] = 2.05, ["Fly"] = 36.91, ["Ride"] = 33.77, ["Neon"] = 12.39, ["Neon|Ride"] = 49.61, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 85.32, ["Mega|Ride"] = 153.7, ["Mega|Fly|Ride"] = 301.88}},
    ["rbxassetid://15555939727"] = {name = "Snow Monkey", prices = {["default"] = 76.79, ["Fly"] = 173.02, ["Ride"] = 144.38, ["Fly|Ride"] = 196.88, ["Neon"] = 311.27, ["Neon|Ride"] = 338.89, ["Neon|Fly|Ride"] = 455.44, ["Mega"] = 1687.91, ["Mega|Ride"] = 1680, ["Mega|Fly|Ride"] = 1325.63}},
    ["rbxassetid://11758575992"] = {name = "Water Rabbit", prices = {["default"] = 17.07, ["Fly"] = 39.38, ["Ride"] = 39.38, ["Fly|Ride"] = 262.5, ["Neon"] = 91.88, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 352.35, ["Mega"] = 420, ["Mega|Fly"] = 632.98, ["Mega|Ride"] = 441, ["Mega|Fly|Ride"] = 552.57}},
    ["rbxassetid://90987982535884"] = {name = "Great Pyrenees", prices = {["default"] = 9.18, ["Ride"] = 34.13, ["Neon"] = 102.38, ["Neon|Ride"] = 70.88, ["Neon|Fly|Ride"] = 209.94, ["Mega"] = 435.75, ["Mega|Ride"] = 429.86, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://84560154336174"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 31.01, ["Neon"] = 2.1, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 24.28, ["Mega"] = 24.44, ["Mega|Ride"] = 74.65, ["Mega|Fly|Ride"] = 225.78}},
    ["rbxassetid://4506847061"] = {name = "Reindeer", prices = {["default"] = 52.5, ["Fly"] = 87.55, ["Ride"] = 91.88, ["Fly|Ride"] = 171.3, ["Neon"] = 295.4, ["Neon|Fly"] = 264.32, ["Neon|Ride"] = 256.5, ["Neon|Fly|Ride"] = 328.05, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://98687388677942"] = {name = "Moonpine", prices = {["default"] = 2.1, ["Ride"] = 19.05, ["Neon"] = 6.57, ["Neon|Ride"] = 91.83, ["Neon|Fly|Ride"] = 588, ["Mega"] = 56.98}},
    ["rbxassetid://11109032702"] = {name = "Green Amazon", prices = {["default"] = 12.47, ["Fly"] = 129.67, ["Ride"] = 20.94, ["Fly|Ride"] = 76.93, ["Neon"] = 45.94, ["Neon|Ride"] = 70.7, ["Neon|Fly|Ride"] = 177.24, ["Mega"] = 380.63, ["Mega|Ride"] = 242.82, ["Mega|Fly|Ride"] = 307.13}},
    ["rbxassetid://3743730108"] = {name = "Black Panther", prices = {["default"] = 30.18, ["Ride"] = 65.63, ["Fly|Ride"] = 97.13, ["Neon"] = 183.75, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 346.16, ["Mega"] = 1143.56, ["Mega|Ride"] = 1028.58, ["Mega|Fly|Ride"] = 1025.4}},
    ["rbxassetid://3181727398"] = {name = "Chocolate Labrador", prices = {["default"] = 2.05, ["Fly"] = 11.73, ["Ride"] = 14.44, ["Fly|Ride"] = 24.94, ["Neon"] = 2.1, ["Neon|Fly"] = 27.55, ["Neon|Ride"] = 11.69, ["Neon|Fly|Ride"] = 30.19, ["Mega"] = 15.75, ["Mega|Fly"] = 32.72, ["Mega|Ride"] = 25.33, ["Mega|Fly|Ride"] = 57.75}},
    ["rbxassetid://134636987874448"] = {name = "Nebula Snake", prices = {["default"] = 2.1, ["Ride"] = 24.93, ["Fly|Ride"] = 98.01, ["Neon"] = 9.19, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 95.53, ["Mega"] = 137.88, ["Mega|Ride"] = 229.99, ["Mega|Fly|Ride"] = 239}},
    ["rbxassetid://13104122150"] = {name = "Hippo", prices = {["default"] = 9.19, ["Ride"] = 39.29, ["Neon"] = 116.85, ["Neon|Ride"] = 168.8, ["Neon|Fly|Ride"] = 352.35, ["Mega"] = 407.44, ["Mega|Ride"] = 497.96, ["Mega|Fly|Ride"] = 419.98}},
    ["rbxassetid://103821295208934"] = {name = "Black Rhino", prices = {["default"] = 2.05, ["Ride"] = 18.98, ["Fly|Ride"] = 211.01, ["Neon"] = 2.1, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 76.91, ["Mega"] = 14.44, ["Mega|Ride"] = 56.98, ["Mega|Fly|Ride"] = 331.42}},
    ["rbxassetid://14782580070"] = {name = "Undead Elk", prices = {["default"] = 3.94, ["Fly"] = 210, ["Ride"] = 18.38, ["Fly|Ride"] = 78.75, ["Neon"] = 19.69, ["Neon|Ride"] = 51.19, ["Neon|Fly|Ride"] = 281.69, ["Mega"] = 366.19, ["Mega|Fly"] = 787.5, ["Mega|Ride"] = 277.8, ["Mega|Fly|Ride"] = 440.65}},
    ["rbxassetid://8566683782"] = {name = "Giant Blue Scarab", prices = {["default"] = 10.01, ["Ride"] = 18.38, ["Fly|Ride"] = 45.93, ["Neon"] = 27.44, ["Neon|Ride"] = 96.02, ["Neon|Fly|Ride"] = 112.9, ["Mega|Fly|Ride"] = 420.37}},
    ["rbxassetid://14850232913"] = {name = "Cute-A-Cabra", prices = {["default"] = 2.1, ["Ride"] = 42.21, ["Fly|Ride"] = 77.7, ["Neon"] = 14.44, ["Neon|Fly"] = 699.57, ["Neon|Ride"] = 46.44, ["Mega"] = 131.25, ["Mega|Ride"] = 126, ["Mega|Fly|Ride"] = 240.93}},
    ["rbxassetid://15508248825"] = {name = "Eggnog Dog", prices = {["default"] = 7.88, ["Fly"] = 2109.89, ["Ride"] = 107.72, ["Fly|Ride"] = 309.75, ["Neon"] = 47.25, ["Neon|Ride"] = 186.98, ["Neon|Fly|Ride"] = 6120.06, ["Mega"] = 311.21, ["Mega|Ride"] = 374.73, ["Mega|Fly|Ride"] = 402.24}},
    ["rbxassetid://17822797244"] = {name = "Orange Betta Fish", prices = {["default"] = 2.1, ["Ride"] = 17.71, ["Fly|Ride"] = 126.34, ["Neon"] = 5.25, ["Neon|Ride"] = 39.38, ["Mega"] = 74.82, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 202.16}},
    ["rbxassetid://9922274393"] = {name = "Retired Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://103431939950304"] = {name = "Pink Dog", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 39.38, ["Neon"] = 3.83, ["Mega"] = 19.69, ["Mega|Ride"] = 169.84, ["Mega|Fly|Ride"] = 420.93}},
    ["rbxassetid://15227882502"] = {name = "Christmas Future Egg", prices = {["default"] = 15.75}},
    ["rbxassetid://12597276740"] = {name = "Red Sand Dollar", prices = {["default"] = 32.01, ["Fly"] = 78.75, ["Ride"] = 66.65, ["Fly|Ride"] = 112.88, ["Neon"] = 219.43, ["Neon|Ride"] = 138.21, ["Neon|Fly|Ride"] = 1054.95, ["Mega|Ride"] = 1125.63, ["Mega|Fly|Ride"] = 750.75}},
    ["rbxassetid://136447612467002"] = {name = "Glyptodon Ducky", prices = {["default"] = 2.1, ["Ride"] = 24.94, ["Fly|Ride"] = 140.59, ["Neon"] = 2.1, ["Neon|Ride"] = 28.88, ["Mega"] = 26.25, ["Mega|Ride"] = 141.38, ["Mega|Fly|Ride"] = 168}},
    ["rbxassetid://101033810950061"] = {name = "Sea Slug", prices = {["default"] = 415.67, ["Ride"] = 509.51, ["Fly|Ride"] = 589.32, ["Neon"] = 4219.76, ["Neon|Ride"] = 1898.9, ["Neon|Fly|Ride"] = 1968.75, ["Mega"] = 16878.98, ["Mega|Fly|Ride"] = 5840.63}},
    ["rbxassetid://14353536658"] = {name = "Birthday Butterfly 2023", prices = {["default"] = 9.2, ["Fly"] = 49.88, ["Ride"] = 26.25, ["Fly|Ride"] = 65.63, ["Neon"] = 13.13, ["Neon|Ride"] = 28.49, ["Neon|Fly|Ride"] = 107.89, ["Mega|Ride"] = 281.69, ["Mega|Fly|Ride"] = 517.79}},
    ["rbxassetid://9938967851"] = {name = "Tan Chow-Chow", prices = {["default"] = 2.05, ["Fly"] = 91.88, ["Ride"] = 15.75, ["Fly|Ride"] = 59.09, ["Neon"] = 15.74, ["Neon|Ride"] = 28.49, ["Neon|Fly|Ride"] = 87.94, ["Mega"] = 123.06, ["Mega|Ride"] = 129.76, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://14448124117"] = {name = "Chipmunk", prices = {["default"] = 7.76, ["Ride"] = 59.07, ["Fly|Ride"] = 106.32, ["Neon"] = 80.07, ["Neon|Ride"] = 141.38, ["Neon|Fly|Ride"] = 192.02, ["Mega"] = 505.33, ["Mega|Ride"] = 446.25, ["Mega|Fly|Ride"] = 459.37}},
    ["rbxassetid://13104108894"] = {name = "Lammergeier", prices = {["default"] = 9.19, ["Fly"] = 23.63, ["Ride"] = 39.38, ["Fly|Ride"] = 393.75, ["Neon"] = 13.13, ["Mega"] = 98.44, ["Mega|Ride"] = 176.73, ["Mega|Fly|Ride"] = 708.75}},
    ["rbxassetid://14446659851"] = {name = "Raccoon", prices = {["default"] = 3.94, ["Ride"] = 53.82, ["Fly|Ride"] = 78.75, ["Neon"] = 62.01, ["Neon|Fly"] = 27992.71, ["Neon|Ride"] = 115.59, ["Neon|Fly|Ride"] = 542.25, ["Mega"] = 363.57, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 450.19}},
    ["rbxassetid://84477079324217"] = {name = "Peachick", prices = {["default"] = 3.81, ["Fly"] = 105, ["Ride"] = 22.05, ["Fly|Ride"] = 59.07, ["Neon"] = 11.81, ["Neon|Ride"] = 61.95, ["Neon|Fly|Ride"] = 122.81, ["Mega"] = 186.74, ["Mega|Fly"] = 487.39, ["Mega|Ride"] = 253.2, ["Mega|Fly|Ride"] = 352.35}},
    ["rbxassetid://9718162456"] = {name = "Donkey", prices = {["default"] = 2.05, ["Fly"] = 19.69, ["Ride"] = 13.79, ["Fly|Ride"] = 34.13, ["Neon"] = 2.1, ["Neon|Fly"] = 41.99, ["Neon|Ride"] = 15.74, ["Neon|Fly|Ride"] = 60.1, ["Mega"] = 10.57, ["Mega|Fly"] = 36.71, ["Mega|Ride"] = 32.72, ["Mega|Fly|Ride"] = 107.87}},
    ["rbxassetid://93800993117604"] = {name = "Love Bird", prices = {["default"] = 3.94, ["Fly"] = 68.88, ["Ride"] = 39.26, ["Fly|Ride"] = 157.94, ["Neon"] = 56.7, ["Neon|Fly"] = 383.31, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 118.13, ["Mega|Ride"] = 437.07, ["Mega|Fly|Ride"] = 252.15}},
    ["rbxassetid://13665143675"] = {name = "Lion Cub", prices = {["default"] = 237.34, ["Ride"] = 288.75, ["Fly|Ride"] = 304.5, ["Neon"] = 1480.5, ["Neon|Ride"] = 989.63, ["Neon|Fly|Ride"] = 1181.25, ["Mega|Fly|Ride"] = 3885}},
    ["rbxassetid://13883284001"] = {name = "Ice Cream Hermit Crab", prices = {["default"] = 63, ["Ride"] = 98.44, ["Fly|Ride"] = 91.88, ["Neon"] = 360.93, ["Neon|Ride"] = 288.75, ["Neon|Fly|Ride"] = 466.67, ["Mega"] = 2799.82, ["Mega|Ride"] = 1755.43, ["Mega|Fly|Ride"] = 1758.75}},
    ["rbxassetid://8938701212"] = {name = "Woodpecker", prices = {["default"] = 2.1, ["Fly"] = 28.53, ["Ride"] = 16.89, ["Fly|Ride"] = 39.37, ["Neon"] = 3.94, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 56.98, ["Mega|Fly"] = 209.94, ["Mega|Ride"] = 91.8, ["Mega|Fly|Ride"] = 155.44}},
    ["rbxassetid://4800190034"] = {name = "Toucan", prices = {["default"] = 2.05, ["Fly"] = 15.74, ["Ride"] = 9.52, ["Fly|Ride"] = 28.7, ["Neon"] = 3.68, ["Neon|Fly"] = 22.13, ["Neon|Ride"] = 20.74, ["Neon|Fly|Ride"] = 52.48, ["Mega"] = 54.83, ["Mega|Fly"] = 141.38, ["Mega|Ride"] = 91.8, ["Mega|Fly|Ride"] = 118.13}},
    ["rbxassetid://15886122789"] = {name = "Deathstalker Scorpion", prices = {["default"] = 2.24, ["Ride"] = 17.05, ["Fly|Ride"] = 98.44, ["Neon"] = 14.02, ["Mega"] = 118.13}},
    ["rbxassetid://12139402705"] = {name = "Sheeeeep", prices = {["default"] = 197.29, ["Ride"] = 227.91, ["Fly|Ride"] = 320.25, ["Neon"] = 918.75, ["Neon|Ride"] = 918.75, ["Neon|Fly|Ride"] = 842.9, ["Mega|Fly|Ride"] = 4283.05}},
    ["rbxassetid://7126720389"] = {name = "Hydra", prices = {["default"] = 2.1, ["Fly"] = 16.26, ["Ride"] = 12.44, ["Fly|Ride"] = 32.43, ["Neon"] = 13.01, ["Neon|Fly"] = 153.8, ["Neon|Ride"] = 26.13, ["Neon|Fly|Ride"] = 89.7, ["Mega"] = 197.29, ["Mega|Ride"] = 264.8, ["Mega|Fly|Ride"] = 187.03}},
    ["rbxassetid://17662289865"] = {name = "Punk Pony", prices = {["default"] = 3.92, ["Ride"] = 107.91, ["Fly|Ride"] = 211.01, ["Neon"] = 20.65, ["Neon|Ride"] = 168.8, ["Neon|Fly|Ride"] = 211.01, ["Mega"] = 120.27, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 153.77}},
    ["rbxassetid://84009422958505"] = {name = "Tarantula", prices = {["default"] = 2.05, ["Fly"] = 196.88, ["Ride"] = 76.8, ["Neon"] = 2.97, ["Neon|Ride"] = 65.63, ["Mega"] = 35.44, ["Mega|Ride"] = 64.39, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://9473352533"] = {name = "Space Whale", prices = {["default"] = 7.69, ["Fly"] = 59.07, ["Ride"] = 19.29, ["Fly|Ride"] = 74.91, ["Neon"] = 73.47, ["Neon|Ride"] = 122.81, ["Neon|Fly|Ride"] = 107.62, ["Mega"] = 478.95, ["Mega|Ride"] = 501.38, ["Mega|Fly|Ride"] = 406.88}},
    ["rbxassetid://71528203783155"] = {name = "Pupcake", prices = {["default"] = 36.75, ["Ride"] = 69.35, ["Fly|Ride"] = 211.01, ["Neon"] = 98.76, ["Neon|Ride"] = 153.8, ["Neon|Fly|Ride"] = 210, ["Mega"] = 392.44, ["Mega|Fly"] = 2215.38, ["Mega|Ride"] = 498.95, ["Mega|Fly|Ride"] = 511.38}},
    ["rbxassetid://4440867010"] = {name = "Drake", prices = {["default"] = 20.74, ["Fly"] = 153.82, ["Ride"] = 35.44, ["Fly|Ride"] = 85.32, ["Neon"] = 100.06, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 175.22, ["Mega"] = 548.58, ["Mega|Ride"] = 610.82, ["Mega|Fly|Ride"] = 712.09}},
    ["rbxassetid://9708962205"] = {name = "Parakeet", prices = {["default"] = 2.05, ["Fly"] = 11.63, ["Ride"] = 15.75, ["Fly|Ride"] = 30.19, ["Neon"] = 2.1, ["Neon|Fly"] = 17.63, ["Neon|Ride"] = 15.74, ["Neon|Fly|Ride"] = 42.21, ["Mega"] = 15.25, ["Mega|Ride"] = 32.72, ["Mega|Fly|Ride"] = 98.44}},
    ["rbxassetid://4883302468"] = {name = "Shrew", prices = {["default"] = 137.82, ["Fly"] = 196.88, ["Ride"] = 192.94, ["Fly|Ride"] = 190.32, ["Neon"] = 733, ["Neon|Ride"] = 787.5, ["Neon|Fly|Ride"] = 738.47, ["Mega|Fly|Ride"] = 3148.69}},
    ["rbxassetid://11507151679"] = {name = "Irish Elk", prices = {["default"] = 7.45, ["Fly"] = 65.63, ["Ride"] = 36.01, ["Fly|Ride"] = 91.88, ["Neon"] = 99.18, ["Neon|Ride"] = 112.9, ["Mega"] = 702.6, ["Mega|Ride"] = 419.99, ["Mega|Fly|Ride"] = 527.48}},
    ["rbxassetid://17163957321"] = {name = "Blue Jay", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Fly|Ride"] = 59.07, ["Neon"] = 5.25, ["Neon|Ride"] = 70.7, ["Neon|Fly|Ride"] = 70.7, ["Mega"] = 61.69, ["Mega|Fly"] = 111.57, ["Mega|Ride"] = 135.05, ["Mega|Fly|Ride"] = 149.3}},
    ["rbxassetid://8705079225"] = {name = "Abyssinian Cat", prices = {["default"] = 2.1, ["Fly"] = 28.49, ["Ride"] = 15.53, ["Fly|Ride"] = 42, ["Neon"] = 2.1, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 59.16, ["Mega"] = 15.74, ["Mega|Fly"] = 120.27, ["Mega|Ride"] = 28.41, ["Mega|Fly|Ride"] = 70.7}},
    ["rbxassetid://17059483392"] = {name = "Velociraptor", prices = {["default"] = 2.1, ["Ride"] = 27.62, ["Fly|Ride"] = 99.18, ["Neon"] = 9.75, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 113.96, ["Mega"] = 98.44, ["Mega|Ride"] = 168.72, ["Mega|Fly|Ride"] = 360.94}},
    ["rbxassetid://16548686870"] = {name = "Hamster", prices = {["default"] = 9.19, ["Fly"] = 21.11, ["Ride"] = 15.61, ["Fly|Ride"] = 64.46, ["Neon"] = 31.66, ["Neon|Ride"] = 56.44, ["Neon|Fly|Ride"] = 105, ["Mega"] = 261.44, ["Mega|Ride"] = 221.11, ["Mega|Fly|Ride"] = 312.76}},
    ["rbxassetid://13883285383"] = {name = "Castle Hermit Crab", prices = {["default"] = 6.56, ["Ride"] = 53.82, ["Neon"] = 27.57, ["Neon|Ride"] = 137.7, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 262.5, ["Mega|Ride"] = 354.38, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://82240382561696"] = {name = "Cocoadile", prices = {["default"] = 2.05, ["Ride"] = 65.42, ["Neon"] = 2.1, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 422, ["Mega"] = 13.13, ["Mega|Ride"] = 71.84, ["Mega|Fly|Ride"] = 151.19}},
    ["rbxassetid://74702714943302"] = {name = "Grave Owl", prices = {["default"] = 5.25, ["Ride"] = 23.18, ["Fly|Ride"] = 94.96, ["Neon"] = 19, ["Neon|Fly"] = 102.38, ["Neon|Ride"] = 32.72, ["Neon|Fly|Ride"] = 112.8, ["Mega"] = 105, ["Mega|Ride"] = 141.38, ["Mega|Fly|Ride"] = 259.85}},
    ["rbxassetid://97556530589327"] = {name = "Bison", prices = {["default"] = 2.1, ["Fly"] = 42.21, ["Ride"] = 210, ["Neon"] = 2.56, ["Neon|Ride"] = 70.46, ["Neon|Fly|Ride"] = 102.29, ["Mega"] = 18.83, ["Mega|Ride"] = 56.41, ["Mega|Fly|Ride"] = 154.61}},
    ["rbxassetid://11694855214"] = {name = "Shetland Pony Dark Brown", prices = {["default"] = 2.1, ["Fly"] = 40.05, ["Ride"] = 22.98, ["Fly|Ride"] = 62.26, ["Neon"] = 2.52, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 80.12, ["Mega"] = 34.18, ["Mega|Ride"] = 64.28, ["Mega|Fly|Ride"] = 195.57}},
    ["rbxassetid://14398823196"] = {name = "Alpaca", prices = {["default"] = 1074.94, ["Ride"] = 1049.99, ["Fly|Ride"] = 1219.32, ["Neon|Ride"] = 5250, ["Neon|Fly|Ride"] = 6319.73, ["Mega|Fly|Ride"] = 14532.53}},
    ["rbxassetid://5721843716"] = {name = "Pterodactyl", prices = {["default"] = 2.05, ["Fly"] = 14.13, ["Ride"] = 13.13, ["Fly|Ride"] = 36.75, ["Neon"] = 12.68, ["Neon|Fly"] = 112.9, ["Neon|Ride"] = 21.12, ["Neon|Fly|Ride"] = 83.42, ["Mega|Ride"] = 189.9, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://82057257613990"] = {name = "Unicorn Ducky", prices = {["default"] = 2.1, ["Ride"] = 105.52, ["Neon"] = 4.87, ["Neon|Ride"] = 39.38, ["Mega"] = 52.5, ["Mega|Fly"] = 315, ["Mega|Ride"] = 137.73, ["Mega|Fly|Ride"] = 303.19}},
    ["rbxassetid://4708551366"] = {name = "Frog", prices = {["default"] = 6.57, ["Fly"] = 30.19, ["Ride"] = 20.79, ["Fly|Ride"] = 36.75, ["Neon"] = 26.98, ["Neon|Ride"] = 38.9, ["Neon|Fly|Ride"] = 87.44, ["Mega"] = 378.74, ["Mega|Ride"] = 221.5, ["Mega|Fly|Ride"] = 316.5}},
    ["rbxassetid://4800189682"] = {name = "Starfish", prices = {["default"] = 2.05, ["Fly"] = 13.12, ["Ride"] = 11.64, ["Fly|Ride"] = 26.25, ["Neon"] = 3.94, ["Neon|Fly"] = 23.63, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 40.62, ["Mega"] = 40.09, ["Mega|Fly"] = 147.71, ["Mega|Ride"] = 67.57, ["Mega|Fly|Ride"] = 143.07}},
    ["rbxassetid://16736753854"] = {name = "Candy Cane Snail", prices = {["default"] = 47.2, ["Fly"] = 141.38, ["Ride"] = 124.5, ["Fly|Ride"] = 367.33, ["Neon"] = 291.38, ["Neon|Ride"] = 337.59, ["Mega"] = 761.43, ["Mega|Ride"] = 714, ["Mega|Fly|Ride"] = 882.51}},
    ["rbxassetid://10393730410"] = {name = "Orca", prices = {["default"] = 2.05, ["Fly"] = 21.12, ["Ride"] = 16.89, ["Fly|Ride"] = 63.62, ["Neon"] = 3.39, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 99.18, ["Mega"] = 52.87, ["Mega|Ride"] = 99.18, ["Mega|Fly|Ride"] = 255.31}},
    ["rbxassetid://111642509798043"] = {name = "Toxic Kaijunior", prices = {["default"] = 2.1, ["Fly"] = 72.69, ["Ride"] = 14.44, ["Fly|Ride"] = 90.64, ["Neon"] = 10.49, ["Neon|Ride"] = 44.33, ["Neon|Fly|Ride"] = 111.84, ["Mega"] = 131.24, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 137.82}},
    ["rbxassetid://14146181621"] = {name = "Tawny Frogmouth", prices = {["default"] = 2.1, ["Ride"] = 131.25, ["Fly|Ride"] = 65.63, ["Neon"] = 16.37, ["Neon|Fly"] = 61.99, ["Neon|Ride"] = 281.69, ["Mega"] = 112.9, ["Mega|Ride"] = 131.25}},
    ["rbxassetid://9474010501"] = {name = "Ribbon Seal", prices = {["default"] = 2.1, ["Ride"] = 15.75, ["Fly|Ride"] = 42.21, ["Neon"] = 3.77, ["Neon|Ride"] = 19.57, ["Neon|Fly|Ride"] = 70.7, ["Mega"] = 24.94, ["Mega|Fly"] = 420, ["Mega|Ride"] = 36.75, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://6776872152"] = {name = "Red Squirrel", prices = {["default"] = 27.44, ["Fly"] = 35.88, ["Ride"] = 17.07, ["Fly|Ride"] = 34.13, ["Neon"] = 56.98, ["Neon|Ride"] = 79.64, ["Neon|Fly|Ride"] = 105, ["Mega"] = 374.52, ["Mega|Ride"] = 211.01, ["Mega|Fly|Ride"] = 352.3}},
    ["rbxassetid://84140820920420"] = {name = "Siamese Cat", prices = {["default"] = 733.17, ["Ride"] = 811.62, ["Fly|Ride"] = 938.43, ["Neon"] = 1904.44, ["Neon|Ride"] = 2034.38, ["Neon|Fly|Ride"] = 2067.19, ["Mega"] = 7736.91, ["Mega|Ride"] = 6238.89, ["Mega|Fly|Ride"] = 5285.53}},
    ["rbxassetid://3181727773"] = {name = "Bunny", prices = {["default"] = 2.05, ["Fly"] = 17.07, ["Ride"] = 11.82, ["Fly|Ride"] = 42, ["Neon"] = 3.93, ["Neon|Fly"] = 28.49, ["Neon|Ride"] = 15.74, ["Neon|Fly|Ride"] = 60.38, ["Mega"] = 32.82, ["Mega|Ride"] = 53.82, ["Mega|Fly|Ride"] = 122.8}},
    ["rbxassetid://17120012859"] = {name = "Praying Mantis", prices = {["default"] = 3.94, ["Ride"] = 28.49, ["Fly|Ride"] = 116.82, ["Neon"] = 23.61, ["Neon|Ride"] = 125.99, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 157.5, ["Mega|Ride"] = 203.75, ["Mega|Fly|Ride"] = 238.43}},
    ["rbxassetid://4440866528"] = {name = "Turkey", prices = {["default"] = 38.06, ["Fly"] = 105.51, ["Ride"] = 74.82, ["Fly|Ride"] = 70.7, ["Neon"] = 459.38, ["Neon|Ride"] = 352.35, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 2907.74, ["Mega|Fly|Ride"] = 1363.69}},
    ["rbxassetid://9287841987"] = {name = "Black Springer Spaniel", prices = {["default"] = 25.68, ["Ride"] = 37.99, ["Fly|Ride"] = 98.44, ["Neon"] = 139.74, ["Neon|Ride"] = 177.19, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 638.51, ["Mega|Ride"] = 697.69, ["Mega|Fly|Ride"] = 754.95}},
    ["rbxassetid://87613898139280"] = {name = "Ranger Beaver", prices = {["default"] = 7.88, ["Fly"] = 36.75, ["Ride"] = 32.72, ["Fly|Ride"] = 197.29, ["Neon"] = 65.41, ["Neon|Ride"] = 60.15, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 315, ["Mega|Ride"] = 363.51, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://88389663444803"] = {name = "Mirai Moth", prices = {["default"] = 26.25, ["Ride"] = 86.63, ["Neon"] = 120.27, ["Neon|Ride"] = 352.32, ["Neon|Fly|Ride"] = 458.85, ["Mega"] = 291.5, ["Mega|Ride"] = 417.77, ["Mega|Fly|Ride"] = 532.23}},
    ["rbxassetid://128469688002747"] = {name = "Moonlight Moth", prices = {["default"] = 26.25, ["Fly"] = 262.5, ["Fly|Ride"] = 131.25, ["Neon"] = 252, ["Neon|Ride"] = 278.5, ["Neon|Fly|Ride"] = 716.63, ["Mega"] = 647.52, ["Mega|Ride"] = 446.25, ["Mega|Fly|Ride"] = 728.38}},
    ["rbxassetid://13936753561"] = {name = "Dylan", prices = {["default"] = 4.65}},
    ["rbxassetid://10606175827"] = {name = "Koi Carp", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 13.13, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 44.33, ["Neon|Fly|Ride"] = 130.85, ["Mega"] = 199.69, ["Mega|Ride"] = 195.08, ["Mega|Fly|Ride"] = 208.62}},
    ["rbxassetid://84529929751558"] = {name = "Old King Coal", prices = {["default"] = 2.1, ["Neon"] = 27.46, ["Mega"] = 703.65}},
    ["rbxassetid://11706110842"] = {name = "Snowball Pet", prices = {["default"] = 39.33, ["Fly"] = 105.32, ["Ride"] = 45.94, ["Fly|Ride"] = 124.69, ["Neon"] = 229.59, ["Neon|Ride"] = 192.82, ["Neon|Fly|Ride"] = 261.64, ["Mega|Ride"] = 523.95, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://6404812664"] = {name = "Ladybug", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 15.75, ["Fly|Ride"] = 31.18, ["Neon"] = 14.99, ["Neon|Fly"] = 35.88, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 59.07, ["Mega"] = 98.44, ["Mega|Ride"] = 117.11, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://95046891836017"] = {name = "Clover Cow", prices = {["default"] = 3.46, ["Fly"] = 211.01, ["Ride"] = 26.22, ["Fly|Ride"] = 56.98, ["Neon"] = 14.95, ["Neon|Fly"] = 2295.18, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 85.32, ["Mega"] = 89.25, ["Mega|Ride"] = 129.76, ["Mega|Fly|Ride"] = 217.88}},
    ["rbxassetid://123759251940984"] = {name = "Oakee Knight", prices = {["default"] = 2.1, ["Neon"] = 3.93, ["Mega"] = 28.88, ["Mega|Ride"] = 156.15}},
    ["rbxassetid://9287842106"] = {name = "Brown Springer Spaniel", prices = {["default"] = 31.2, ["Ride"] = 30.98, ["Fly|Ride"] = 102.74, ["Neon"] = 128.51, ["Neon|Ride"] = 168.8, ["Neon|Fly|Ride"] = 213.94, ["Mega|Ride"] = 745.86, ["Mega|Fly|Ride"] = 576.19}},
    ["rbxassetid://83890934284839"] = {name = "Zeopod", prices = {["default"] = 2.1, ["Ride"] = 27.57, ["Fly|Ride"] = 70.7, ["Neon"] = 6.23, ["Neon|Fly"] = 145.69, ["Neon|Fly|Ride"] = 223.13, ["Mega"] = 84}},
    ["rbxassetid://107096792267421"] = {name = "General Sheepdog", prices = {["default"] = 3.85, ["Ride"] = 69.55, ["Neon"] = 34.13, ["Neon|Ride"] = 141.38, ["Neon|Fly|Ride"] = 295.4, ["Mega"] = 281.69, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 454.7}},
    ["rbxassetid://5721844511"] = {name = "Woolly Mammoth", prices = {["default"] = 2.05, ["Fly"] = 13.13, ["Ride"] = 14.44, ["Fly|Ride"] = 44.63, ["Neon"] = 19, ["Neon|Ride"] = 26.4, ["Neon|Fly|Ride"] = 91.72, ["Mega|Ride"] = 236.25, ["Mega|Fly|Ride"] = 281.54}},
    ["rbxassetid://8143039445"] = {name = "Summer Walrus", prices = {["default"] = 3.94, ["Fly"] = 52.5, ["Ride"] = 17.2, ["Fly|Ride"] = 114.81, ["Neon"] = 17.07, ["Neon|Ride"] = 126.6, ["Mega"] = 288.75, ["Mega|Ride"] = 323.89, ["Mega|Fly|Ride"] = 421.98}},
    ["rbxassetid://136696735147963"] = {name = "Chilling Spider", prices = {["default"] = 2.05, ["Ride"] = 26.25, ["Neon"] = 16.7, ["Neon|Ride"] = 71.55, ["Mega"] = 196.88, ["Mega|Ride"] = 261.19}},
    ["rbxassetid://133768672320906"] = {name = "Catte", prices = {["default"] = 21, ["Ride"] = 105, ["Neon"] = 136.5, ["Neon|Ride"] = 215.22, ["Neon|Fly|Ride"] = 211.01, ["Mega"] = 843.96, ["Mega|Ride"] = 901.99, ["Mega|Fly|Ride"] = 740.58}},
    ["rbxassetid://12139319231"] = {name = "Feesh", prices = {["default"] = 15.26, ["Ride"] = 46.23, ["Neon"] = 84.41, ["Neon|Ride"] = 142.74, ["Mega"] = 985.32, ["Mega|Ride"] = 761.25, ["Mega|Fly|Ride"] = 352.35}},
    ["rbxassetid://13685039170"] = {name = "Lobster", prices = {["default"] = 3.94, ["Ride"] = 105, ["Neon"] = 38.06, ["Mega"] = 334.69, ["Mega|Ride"] = 419.88, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://87668315398037"] = {name = "Mecha R4BBIT", prices = {["default"] = 19.69, ["Ride"] = 69.86, ["Fly|Ride"] = 210, ["Neon"] = 153.83, ["Neon|Ride"] = 843.96, ["Neon|Fly|Ride"] = 300.67, ["Mega"] = 471.19, ["Mega|Ride"] = 526.43, ["Mega|Fly|Ride"] = 568.32}},
    ["rbxassetid://120262676323297"] = {name = "Kelp Hunter", prices = {["default"] = 2.1, ["Ride"] = 126.6, ["Neon"] = 43.6, ["Mega"] = 703.65, ["Mega|Fly|Ride"] = 563.36}},
    ["rbxassetid://12403864254"] = {name = "Gorilla", prices = {["default"] = 2.05, ["Fly"] = 15.64, ["Ride"] = 14.34, ["Fly|Ride"] = 56.98, ["Neon"] = 4.6, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 20.98, ["Neon|Fly|Ride"] = 59.07, ["Mega"] = 30.19, ["Mega|Ride"] = 61.98, ["Mega|Fly|Ride"] = 115.5}},
    ["rbxassetid://124908510040897"] = {name = "Mistletroll", prices = {["default"] = 2.1, ["Ride"] = 21.12, ["Neon"] = 11.82, ["Neon|Fly"] = 31.01, ["Neon|Ride"] = 49.61, ["Neon|Fly|Ride"] = 145.68, ["Mega"] = 112.9, ["Mega|Ride"] = 183.51, ["Mega|Fly|Ride"] = 366.08}},
    ["rbxassetid://11189235896"] = {name = "Persian Cat", prices = {["default"] = 2.05, ["Fly"] = 15.91, ["Ride"] = 14.76, ["Fly|Ride"] = 56.44, ["Neon"] = 2.1, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 70.33, ["Mega"] = 34.09, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 142.85}},
    ["rbxassetid://14457148635"] = {name = "Magma Snail", prices = {["default"] = 2.1, ["Ride"] = 21.78, ["Fly|Ride"] = 65.63, ["Neon"] = 14.23, ["Neon|Ride"] = 114.77, ["Neon|Fly|Ride"] = 141.38, ["Mega"] = 196.23, ["Mega|Ride"] = 233.16, ["Mega|Fly|Ride"] = 429.45}},
    ["rbxassetid://11694853423"] = {name = "Shetland Pony White", prices = {["default"] = 4.67, ["Ride"] = 19.5, ["Fly|Ride"] = 141.38, ["Neon"] = 35.83, ["Neon|Ride"] = 56.98, ["Neon|Fly|Ride"] = 209.94, ["Mega"] = 422, ["Mega|Fly|Ride"] = 927.94}},
    ["rbxassetid://4621220568"] = {name = "Rat", prices = {["default"] = 2.1, ["Ride"] = 19, ["Fly|Ride"] = 26.25, ["Neon"] = 23.23, ["Neon|Fly"] = 105.69, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 92.97, ["Mega"] = 243.71, ["Mega|Ride"] = 394.75, ["Mega|Fly|Ride"] = 316.55}},
    ["rbxassetid://8938702150"] = {name = "Pine Marten", prices = {["default"] = 2.1, ["Fly"] = 33.71, ["Ride"] = 17.73, ["Fly|Ride"] = 55.69, ["Neon"] = 14.39, ["Neon|Ride"] = 76.91, ["Neon|Fly|Ride"] = 105.51, ["Mega"] = 60.21, ["Mega|Ride"] = 205.73, ["Mega|Fly|Ride"] = 417.77}},
    ["rbxassetid://120359009390464"] = {name = "Turtle Doves", prices = {["default"] = 2.1, ["Fly"] = 31.01, ["Ride"] = 33.3, ["Neon"] = 15.75, ["Neon|Fly"] = 437.07, ["Neon|Ride"] = 48.57, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 75.51, ["Mega|Fly"] = 352.35, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 272.15}},
    ["rbxassetid://71032455578324"] = {name = "Chihuahua", prices = {["default"] = 4.24, ["Ride"] = 62.88, ["Fly|Ride"] = 70.7, ["Neon"] = 40.69, ["Neon|Ride"] = 96.02, ["Neon|Fly|Ride"] = 155.91, ["Mega"] = 223.13, ["Mega|Ride"] = 360.94, ["Mega|Fly|Ride"] = 461.02}},
    ["rbxassetid://11505487641"] = {name = "Ram", prices = {["default"] = 45.54, ["Ride"] = 62.01, ["Fly|Ride"] = 195.57, ["Neon"] = 210, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 344.29, ["Mega"] = 2531.86, ["Mega|Ride"] = 985.32, ["Mega|Fly|Ride"] = 900.38}},
    ["rbxassetid://117821626163847"] = {name = "Chanekeh", prices = {["default"] = 2.05, ["Ride"] = 19.92, ["Neon"] = 2.1, ["Neon|Ride"] = 19.69, ["Mega"] = 18.38, ["Mega|Fly"] = 84.41, ["Mega|Ride"] = 41.33, ["Mega|Fly|Ride"] = 99.75}},
    ["rbxassetid://14266737982"] = {name = "Cassowary", prices = {["default"] = 10.5, ["Ride"] = 131.25, ["Neon"] = 70.46, ["Mega"] = 520.42, ["Mega|Ride"] = 459, ["Mega|Fly|Ride"] = 843.96}},
    ["rbxassetid://13693650831"] = {name = "Leopard Shark", prices = {["default"] = 44.63, ["Ride"] = 59.84, ["Fly|Ride"] = 1032.8, ["Neon"] = 190.32, ["Neon|Ride"] = 211.04, ["Mega|Ride"] = 839.74, ["Mega|Fly|Ride"] = 831.5}},
    ["rbxassetid://100909868233186"] = {name = "Kappakid", prices = {["default"] = 3.92, ["Fly"] = 190.32, ["Ride"] = 27.57, ["Fly|Ride"] = 83.35, ["Neon"] = 19.69, ["Neon|Ride"] = 200.45, ["Neon|Fly|Ride"] = 140.78, ["Mega"] = 156.19, ["Mega|Ride"] = 204.68, ["Mega|Fly|Ride"] = 306.38}},
    ["rbxassetid://127061844219486"] = {name = "Patchy Bear", prices = {["default"] = 2.1, ["Fly"] = 157.5, ["Ride"] = 17.8, ["Fly|Ride"] = 65.63, ["Neon"] = 3.41, ["Neon|Ride"] = 26.25, ["Mega"] = 23.63, ["Mega|Ride"] = 28.49, ["Mega|Fly|Ride"] = 125.55}},
    ["rbxassetid://6998402749"] = {name = "Merhorse", prices = {["default"] = 2.1, ["Fly"] = 21.83, ["Ride"] = 15.84, ["Fly|Ride"] = 50.67, ["Neon"] = 3.93, ["Neon|Fly"] = 45.92, ["Neon|Ride"] = 22.02, ["Neon|Fly|Ride"] = 70.7, ["Mega"] = 275.44, ["Mega|Fly"] = 211.01, ["Mega|Ride"] = 82.69, ["Mega|Fly|Ride"] = 208.89}},
    ["rbxassetid://3181727196"] = {name = "Beaver", prices = {["default"] = 2.05, ["Fly"] = 15.44, ["Ride"] = 16.89, ["Fly|Ride"] = 24.61, ["Neon"] = 2.05, ["Neon|Fly"] = 25.33, ["Neon|Ride"] = 24.28, ["Neon|Fly|Ride"] = 77.97, ["Mega"] = 27.57, ["Mega|Ride"] = 69.57, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://10377935981"] = {name = "Badger", prices = {["default"] = 2.1, ["Fly"] = 64.32, ["Ride"] = 15.63, ["Fly|Ride"] = 93.19, ["Neon"] = 2.05, ["Neon|Fly"] = 22.97, ["Neon|Ride"] = 28.49, ["Neon|Fly|Ride"] = 72.19, ["Mega"] = 24.94, ["Mega|Fly"] = 168, ["Mega|Ride"] = 32.72, ["Mega|Fly|Ride"] = 91.87}},
    ["rbxassetid://118143096743818"] = {name = "Granny Wolf", prices = {["default"] = 2.05, ["Neon"] = 2.1, ["Neon|Ride"] = 39.38, ["Mega"] = 14.44, ["Mega|Fly|Ride"] = 309.75}},
    ["rbxassetid://18819382634"] = {name = "Singularity Beetle", prices = {["default"] = 3.94, ["Ride"] = 131.25, ["Fly|Ride"] = 358.7, ["Neon"] = 24.93, ["Neon|Ride"] = 44.63, ["Neon|Fly|Ride"] = 632.98, ["Mega"] = 174.57, ["Mega|Ride"] = 211.01, ["Mega|Fly|Ride"] = 915.48}},
    ["rbxassetid://13664716167"] = {name = "Ostrich", prices = {["default"] = 4.87, ["Ride"] = 21, ["Fly|Ride"] = 154.98, ["Neon"] = 40.69, ["Neon|Fly"] = 56.98, ["Neon|Ride"] = 69.65, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 323.89, ["Mega|Ride"] = 261.19, ["Mega|Fly|Ride"] = 364.88}},
    ["rbxassetid://3710822879"] = {name = "Penguin", prices = {["default"] = 5.96, ["Fly"] = 17.07, ["Ride"] = 16.73, ["Fly|Ride"] = 49.59, ["Neon"] = 35.44, ["Neon|Ride"] = 40.65, ["Neon|Fly|Ride"] = 101.42, ["Mega|Ride"] = 311.21, ["Mega|Fly|Ride"] = 301.88}},
    ["rbxassetid://12778628745"] = {name = "Chef Gorilla", prices = {["default"] = 91.84, ["Fly|Ride"] = 196.87, ["Neon"] = 455.75, ["Neon|Ride"] = 522.2, ["Mega"] = 1307.08, ["Mega|Ride"] = 1491.7, ["Mega|Fly|Ride"] = 1264.88}},
    ["rbxassetid://138841259551372"] = {name = "Vermilion Butterfly", prices = {["default"] = 9.19, ["Fly"] = 76.92, ["Ride"] = 31.01, ["Fly|Ride"] = 153.83, ["Neon"] = 40.69, ["Neon|Fly"] = 126.6, ["Mega"] = 539.17, ["Mega|Fly"] = 647.75, ["Mega|Ride"] = 572.92}},
    ["rbxassetid://3181727125"] = {name = "Snow Puma", prices = {["default"] = 2.05, ["Fly"] = 18.82, ["Ride"] = 13.13, ["Fly|Ride"] = 45.94, ["Neon"] = 2.1, ["Neon|Fly"] = 17.22, ["Neon|Ride"] = 18.96, ["Neon|Fly|Ride"] = 42, ["Mega"] = 20.37, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://3181728160"] = {name = "Shiba Inu", prices = {["default"] = 2.05, ["Fly"] = 11, ["Ride"] = 12.66, ["Fly|Ride"] = 32.68, ["Neon"] = 2.1, ["Neon|Fly"] = 23.23, ["Neon|Ride"] = 14.57, ["Neon|Fly|Ride"] = 36.75, ["Mega"] = 25.98, ["Mega|Fly"] = 141.38, ["Mega|Ride"] = 41.5, ["Mega|Fly|Ride"] = 89.25}},
    ["rbxassetid://3261465893"] = {name = "Blue Dog", prices = {["default"] = 384.56, ["Ride"] = 384.01, ["Fly|Ride"] = 441, ["Neon|Fly|Ride"] = 1575, ["Mega|Fly|Ride"] = 6892.96}},
    ["rbxassetid://15504846154"] = {name = "Eggnog Hare", prices = {["default"] = 6.57, ["Ride"] = 84, ["Fly|Ride"] = 131.25, ["Neon"] = 47.25, ["Neon|Ride"] = 105, ["Mega"] = 253.32, ["Mega|Ride"] = 391.44, ["Mega|Fly|Ride"] = 632.98}},
    ["rbxassetid://4708551244"] = {name = "Dingo", prices = {["default"] = 2.05, ["Fly"] = 15.89, ["Ride"] = 10.5, ["Fly|Ride"] = 24.88, ["Neon"] = 4.47, ["Neon|Fly"] = 22.97, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 39.03, ["Mega"] = 23.23, ["Mega|Fly"] = 50.66, ["Mega|Ride"] = 49.61, ["Mega|Fly|Ride"] = 103.69}},
    ["rbxassetid://140434791311540"] = {name = "French Bulldog", prices = {["default"] = 61.24, ["Ride"] = 56.98, ["Fly|Ride"] = 204.67, ["Neon"] = 196.88, ["Neon|Ride"] = 207.86, ["Neon|Fly|Ride"] = 548.58, ["Mega"] = 843.94, ["Mega|Ride"] = 803.14, ["Mega|Fly|Ride"] = 717.38}},
    ["rbxassetid://5067924710"] = {name = "Monkey", prices = {["default"] = 2.05, ["Fly"] = 45.94, ["Ride"] = 13.12, ["Fly|Ride"] = 32.82, ["Neon"] = 7.87, ["Neon|Fly"] = 53.79, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 65.62, ["Mega"] = 90.75, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://73677246948616"] = {name = "Black Tiger", prices = {["default"] = 2.05, ["Fly"] = 42.21, ["Ride"] = 21, ["Fly|Ride"] = 31.01, ["Neon"] = 2.05, ["Neon|Ride"] = 24.28, ["Neon|Fly|Ride"] = 70.7, ["Mega"] = 11.82, ["Mega|Ride"] = 74.66, ["Mega|Fly|Ride"] = 199.5}},
    ["rbxassetid://17662893972"] = {name = "Pretty Pony", prices = {["default"] = 39.08, ["Fly"] = 131.14, ["Ride"] = 66.2, ["Fly|Ride"] = 197.29, ["Neon"] = 156.91, ["Neon|Fly"] = 267.96, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 258.75, ["Mega"] = 765.38, ["Mega|Ride"] = 620.31, ["Mega|Fly|Ride"] = 702.19}},
    ["rbxassetid://16722908853"] = {name = "Dotted Eggy", prices = {["default"] = 2.1, ["Ride"] = 15.84, ["Neon"] = 4.76, ["Neon|Ride"] = 17.22, ["Neon|Fly|Ride"] = 141.38, ["Mega"] = 52.8, ["Mega|Ride"] = 72.19, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://3409443896"] = {name = "Wild Boar", prices = {["default"] = 26.25, ["Fly"] = 105.51, ["Ride"] = 48.57, ["Fly|Ride"] = 209.94, ["Neon"] = 144.38, ["Neon|Ride"] = 306.43, ["Neon|Fly|Ride"] = 291.38, ["Mega|Ride"] = 727.52, ["Mega|Fly|Ride"] = 918}},
    ["rbxassetid://12432807176"] = {name = "Possum", prices = {["default"] = 2.1, ["Ride"] = 51.19, ["Neon"] = 20.57, ["Neon|Ride"] = 421.32, ["Mega"] = 118.13, ["Mega|Ride"] = 211.01, ["Mega|Fly|Ride"] = 518.68}},
    ["rbxassetid://94550121082603"] = {name = "Lionfish", prices = {["default"] = 2.1, ["Fly"] = 70.7, ["Ride"] = 70.7, ["Neon"] = 9.2, ["Neon|Ride"] = 38.06, ["Neon|Fly|Ride"] = 406.88, ["Mega"] = 70.7, ["Mega|Ride"] = 569.63, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://15096097714"] = {name = "Evil Rock", prices = {["default"] = 15.88, ["Fly"] = 56.98, ["Ride"] = 70.7, ["Fly|Ride"] = 393.75, ["Neon"] = 136.6, ["Neon|Ride"] = 281.69, ["Neon|Fly|Ride"] = 422, ["Mega"] = 1898.9, ["Mega|Ride"] = 2605.32, ["Mega|Fly|Ride"] = 1238.51}},
    ["rbxassetid://117664495619345"] = {name = "Fire Foal", prices = {["default"] = 2.05, ["Fly"] = 25.15, ["Ride"] = 18.16, ["Fly|Ride"] = 238.76, ["Neon"] = 2.57, ["Neon|Ride"] = 19.67, ["Neon|Fly|Ride"] = 84, ["Mega"] = 31.48, ["Mega|Ride"] = 78.08, ["Mega|Fly|Ride"] = 197.29}},
    ["rbxassetid://8938701683"] = {name = "Red Cardinal", prices = {["default"] = 2.1, ["Fly"] = 17.22, ["Ride"] = 13.13, ["Fly|Ride"] = 38.59, ["Neon"] = 72.45, ["Neon|Ride"] = 42.21, ["Mega"] = 141.38, ["Mega|Fly|Ride"] = 141.38}},
    ["rbxassetid://12489700965"] = {name = "Tarsier", prices = {["default"] = 6.46, ["Ride"] = 26.25, ["Neon"] = 45.36, ["Neon|Ride"] = 96.07, ["Neon|Fly|Ride"] = 217.88, ["Mega"] = 323.59, ["Mega|Ride"] = 243.43, ["Mega|Fly|Ride"] = 335.49}},
    ["rbxassetid://11765322595"] = {name = "Gingerbread Reindeer", prices = {["default"] = 19.69, ["Ride"] = 65.63, ["Fly|Ride"] = 137.76, ["Neon"] = 106.32, ["Neon|Ride"] = 126.63, ["Neon|Fly|Ride"] = 182.44, ["Mega"] = 490.88, ["Mega|Ride"] = 367.49, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://16382424275"] = {name = "Nautilus", prices = {["default"] = 21, ["Fly"] = 73.86, ["Ride"] = 26.25, ["Fly|Ride"] = 31.01, ["Neon"] = 102.38, ["Neon|Ride"] = 84.41, ["Neon|Fly|Ride"] = 84.41, ["Mega"] = 311.21, ["Mega|Ride"] = 347.82, ["Mega|Fly|Ride"] = 372.75}},
    ["rbxassetid://93997399823425"] = {name = "Chocolate Dutch Guinea Pig", prices = {["default"] = 51.9, ["Fly"] = 196.88, ["Ride"] = 94.5, ["Fly|Ride"] = 249.38, ["Neon"] = 194.74, ["Neon|Fly"] = 352.35, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 380.63, ["Mega"] = 1181.55, ["Mega|Ride"] = 1102.5, ["Mega|Fly|Ride"] = 1038.41}},
    ["rbxassetid://75866760046580"] = {name = "Skelebat", prices = {["default"] = 2.63, ["Fly"] = 42.21, ["Ride"] = 22.98, ["Fly|Ride"] = 262.5, ["Neon"] = 7.87, ["Neon|Ride"] = 63.31, ["Neon|Fly|Ride"] = 70.7, ["Mega"] = 69.57, ["Mega|Ride"] = 116.6, ["Mega|Fly|Ride"] = 129.76}},
    ["rbxassetid://111661922676557"] = {name = "Momma Moose", prices = {["default"] = 2.88, ["Ride"] = 19.69, ["Fly|Ride"] = 118.13, ["Neon"] = 18.38, ["Neon|Ride"] = 70.7, ["Neon|Fly|Ride"] = 141.38, ["Mega"] = 129.13, ["Mega|Fly"] = 281.69, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 277.47}},
    ["rbxassetid://17059860310"] = {name = "Elasmosaurus", prices = {["default"] = 5.25, ["Ride"] = 38.78, ["Fly|Ride"] = 157.5, ["Neon"] = 50.6, ["Neon|Ride"] = 84.96, ["Neon|Fly|Ride"] = 632.98, ["Mega"] = 315.6, ["Mega|Ride"] = 334.26, ["Mega|Fly|Ride"] = 380.63}},
    ["rbxassetid://10306934599"] = {name = "Camel", prices = {["default"] = 2.05, ["Fly"] = 15.74, ["Ride"] = 12.68, ["Fly|Ride"] = 34.44, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 9.19, ["Neon|Fly|Ride"] = 36.75, ["Mega"] = 11.8, ["Mega|Fly"] = 21.12, ["Mega|Ride"] = 19.88, ["Mega|Fly|Ride"] = 93.18}},
    ["rbxassetid://13104107016"] = {name = "Puffer Fish", prices = {["default"] = 45.94, ["Ride"] = 106.52, ["Fly|Ride"] = 267.75, ["Neon"] = 253.2, ["Neon|Fly"] = 2391.55, ["Neon|Ride"] = 292.69, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 830.25, ["Mega|Ride"] = 779.52, ["Mega|Fly|Ride"] = 816.54}},
    ["rbxassetid://17183022910"] = {name = "Mole", prices = {["default"] = 2.05, ["Fly"] = 21.12, ["Ride"] = 20.68, ["Fly|Ride"] = 89.24, ["Neon"] = 2.1, ["Neon|Fly"] = 63.31, ["Neon|Ride"] = 183.58, ["Mega"] = 42, ["Mega|Fly"] = 112.9, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://5721844051"] = {name = "Stegosaurus", prices = {["default"] = 2.1, ["Fly"] = 28.49, ["Ride"] = 13.13, ["Fly|Ride"] = 84.41, ["Neon"] = 24.65, ["Neon|Ride"] = 9.19, ["Neon|Fly|Ride"] = 125.55, ["Mega"] = 99.18, ["Mega|Ride"] = 181.47, ["Mega|Fly|Ride"] = 346.03}},
    ["rbxassetid://114921997566126"] = {name = "S'mores Raccoon", prices = {["default"] = 62.93, ["Ride"] = 85.32, ["Fly|Ride"] = 281.69, ["Neon"] = 225.65, ["Neon|Ride"] = 302.21, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 830.82, ["Mega|Ride"] = 728.44, ["Mega|Fly|Ride"] = 759.94}},
    ["rbxassetid://93038040448121"] = {name = "Nurse Shark", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 5.25, ["Neon|Ride"] = 29.85, ["Neon|Fly|Ride"] = 59.06, ["Mega"] = 48.57, ["Mega|Ride"] = 82.64, ["Mega|Fly|Ride"] = 229.5}},
    ["rbxassetid://13936750528"] = {name = "River", prices = {["default"] = 4.86}},
    ["rbxassetid://103142927308458"] = {name = "Black-Footed Ferret", prices = {["default"] = 2.05, ["Fly"] = 42.21, ["Ride"] = 36.75, ["Fly|Ride"] = 262.47, ["Neon"] = 3.4, ["Neon|Ride"] = 28.46, ["Mega"] = 25.99, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 252.29}},
    ["rbxassetid://3199974219"] = {name = "Pet Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13803784751"] = {name = "Happy Clam", prices = {["default"] = 111.57, ["Ride"] = 153.83, ["Fly|Ride"] = 288.14, ["Neon"] = 478.95, ["Neon|Ride"] = 510.6, ["Neon|Fly|Ride"] = 472.49, ["Mega|Ride"] = 2825.13, ["Mega|Fly|Ride"] = 2835}},
    ["rbxassetid://13665210525"] = {name = "Warthog", prices = {["default"] = 2.1, ["Ride"] = 196.88, ["Neon"] = 9.2, ["Neon|Ride"] = 23.14, ["Mega"] = 110.25, ["Mega|Ride"] = 107.62, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://18515939072"] = {name = "Black Marlin", prices = {["default"] = 2.1, ["Fly"] = 211.01, ["Neon"] = 6.35, ["Neon|Fly"] = 18.38, ["Neon|Ride"] = 23.25, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 25.33, ["Mega|Ride"] = 98.89, ["Mega|Fly|Ride"] = 225.78}},
    ["rbxassetid://16075008092"] = {name = "Fanghorn Tortoise", prices = {["default"] = 3.94, ["Fly"] = 131.25, ["Ride"] = 35.44, ["Neon"] = 19.69, ["Neon|Ride"] = 56.98, ["Mega"] = 350.25, ["Mega|Ride"] = 632.98, ["Mega|Fly|Ride"] = 572.91}},
    ["rbxassetid://8566684181"] = {name = "Giant Black Scarab", prices = {["default"] = 7.87, ["Fly"] = 74.91, ["Ride"] = 17.07, ["Fly|Ride"] = 40.09, ["Neon"] = 70.7, ["Neon|Ride"] = 114.77, ["Neon|Fly|Ride"] = 251.08, ["Mega"] = 168.8, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 419.88}},
    ["rbxassetid://118691035196137"] = {name = "Shiver Wolf", prices = {["default"] = 14.44, ["Ride"] = 51.44, ["Fly|Ride"] = 104.63, ["Neon"] = 99.18, ["Neon|Ride"] = 118.32, ["Neon|Fly|Ride"] = 295.4, ["Mega"] = 498.75, ["Mega|Ride"] = 442.2, ["Mega|Fly|Ride"] = 518.44}},
    ["rbxassetid://3743735223"] = {name = "Brown Bear", prices = {["default"] = 108.94, ["Fly"] = 177.19, ["Ride"] = 130.57, ["Fly|Ride"] = 206.62, ["Neon"] = 602.97, ["Neon|Ride"] = 549.92, ["Neon|Fly|Ride"] = 520.96, ["Mega|Fly|Ride"] = 2174.72}},
    ["rbxassetid://3934251801"] = {name = "Sloth", prices = {["default"] = 5.42, ["Fly"] = 28.48, ["Ride"] = 15.84, ["Fly|Ride"] = 38.99, ["Neon"] = 28.49, ["Neon|Ride"] = 27.41, ["Neon|Fly|Ride"] = 69.14, ["Mega|Ride"] = 328.69, ["Mega|Fly|Ride"] = 241.77}},
    ["rbxassetid://12139338880"] = {name = "Frogspawn", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Fly|Ride"] = 70.7, ["Neon"] = 10.74, ["Neon|Ride"] = 38.99, ["Neon|Fly|Ride"] = 153.8, ["Mega"] = 132.86, ["Mega|Ride"] = 119.22, ["Mega|Fly|Ride"] = 196.39}},
    ["rbxassetid://8070926551"] = {name = "Snow Leopard", prices = {["default"] = 2.97, ["Fly"] = 211, ["Ride"] = 49.83, ["Fly|Ride"] = 267.96, ["Neon"] = 67.17, ["Neon|Ride"] = 118.13, ["Mega"] = 476.26, ["Mega|Ride"] = 446.25, ["Mega|Fly|Ride"] = 518.44}},
    ["rbxassetid://76712147705770"] = {name = "Tuxedo Cat", prices = {["default"] = 27.57, ["Ride"] = 68.25, ["Fly|Ride"] = 91.71, ["Neon"] = 134, ["Neon|Ride"] = 154.88, ["Neon|Fly|Ride"] = 316.5, ["Mega"] = 796.49, ["Mega|Ride"] = 742.88, ["Mega|Fly|Ride"] = 715.32}},
    ["rbxassetid://15685468962"] = {name = "Tasmanian Devil", prices = {["default"] = 9.19, ["Ride"] = 69.57, ["Neon"] = 116.82, ["Neon|Ride"] = 131.25, ["Mega"] = 408.28, ["Mega|Ride"] = 380.63, ["Mega|Fly|Ride"] = 612.76}},
    ["rbxassetid://123288277753363"] = {name = "Tri-horned Treehopper", prices = {["default"] = 195.34, ["Ride"] = 253.2, ["Fly|Ride"] = 459.38, ["Neon"] = 1407.3, ["Neon|Ride"] = 1050, ["Neon|Fly|Ride"] = 1265.94, ["Mega"] = 5627.03, ["Mega|Fly|Ride"] = 6329.63}},
    ["rbxassetid://6060987821"] = {name = "Yeti", prices = {["default"] = 14.44, ["Ride"] = 25.72, ["Fly|Ride"] = 64.32, ["Neon"] = 90.86, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 691, ["Mega|Ride"] = 697.25, ["Mega|Fly|Ride"] = 672.16}},
    ["rbxassetid://9549841158"] = {name = "Zebra", prices = {["default"] = 2.05, ["Fly"] = 18.31, ["Ride"] = 10.5, ["Fly|Ride"] = 19.69, ["Neon"] = 2.1, ["Neon|Ride"] = 13.13, ["Neon|Fly|Ride"] = 45.92, ["Mega"] = 13.13, ["Mega|Ride"] = 30.7, ["Mega|Fly|Ride"] = 98.44}},
    ["rbxassetid://13883282884"] = {name = "Hermit Crab", prices = {["default"] = 2.1, ["Ride"] = 52.41, ["Fly|Ride"] = 84.41, ["Neon"] = 7.88, ["Neon|Ride"] = 54.87, ["Neon|Fly|Ride"] = 211.01, ["Mega"] = 107.63, ["Mega|Ride"] = 322.83, ["Mega|Fly|Ride"] = 352.35}},
    ["rbxassetid://92626539723202"] = {name = "Sea Angel", prices = {["default"] = 2.63, ["Ride"] = 39.38, ["Fly|Ride"] = 157.5, ["Neon"] = 9.18, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 703.65, ["Mega"] = 42, ["Mega|Fly"] = 563.36, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 342.57}},
    ["rbxassetid://15848329383"] = {name = "Jellyfish", prices = {["default"] = 399.69, ["Fly"] = 573.95, ["Ride"] = 393.75, ["Fly|Ride"] = 432.54, ["Neon"] = 1547.6, ["Neon|Ride"] = 1829.27, ["Neon|Fly|Ride"] = 1476.82, ["Mega|Ride"] = 6329.63, ["Mega|Fly|Ride"] = 4770.94}},
    ["rbxassetid://5721843846"] = {name = "Sabertooth", prices = {["default"] = 2.05, ["Fly"] = 70.7, ["Ride"] = 15.44, ["Fly|Ride"] = 33.44, ["Neon"] = 17.36, ["Neon|Ride"] = 27.44, ["Neon|Fly|Ride"] = 51.19, ["Mega"] = 150.94, ["Mega|Ride"] = 181.47, ["Mega|Fly|Ride"] = 174.25}},
    ["rbxassetid://9475753090"] = {name = "Albatross", prices = {["default"] = 3.83, ["Fly"] = 19.69, ["Ride"] = 22.98, ["Fly|Ride"] = 36.75, ["Neon"] = 19.69, ["Neon|Fly"] = 39.03, ["Neon|Ride"] = 87.57, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 298.56, ["Mega|Fly"] = 320.25, ["Mega|Ride"] = 703.65, ["Mega|Fly|Ride"] = 331.26}},
    ["rbxassetid://96894173636082"] = {name = "Clementine Owl", prices = {["default"] = 2.63, ["Fly"] = 70.7, ["Ride"] = 19.69, ["Fly|Ride"] = 70.7, ["Neon"] = 13.11, ["Neon|Fly"] = 70.7, ["Neon|Ride"] = 41.31, ["Neon|Fly|Ride"] = 104.46, ["Mega"] = 72.19, ["Mega|Fly"] = 145.6, ["Mega|Ride"] = 138.44, ["Mega|Fly|Ride"] = 260.48}},
    ["rbxassetid://10318105683"] = {name = "Orange Butterfly", prices = {["default"] = 27.57, ["Fly"] = 94.5, ["Ride"] = 52.5, ["Fly|Ride"] = 52.5, ["Neon"] = 118.13, ["Neon|Ride"] = 99.18, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 612.76, ["Mega|Ride"] = 841.85, ["Mega|Fly|Ride"] = 606.38}},
    ["rbxassetid://15937689999"] = {name = "Rattlesnake", prices = {["default"] = 2.1, ["Ride"] = 27.88, ["Fly|Ride"] = 60.14, ["Neon"] = 15.54, ["Neon|Fly|Ride"] = 210, ["Mega"] = 122.39, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 225.78, ["Mega|Fly|Ride"] = 337.59}},
    ["rbxassetid://10971808447"] = {name = "Evil Basilisk", prices = {["default"] = 3.93, ["Fly"] = 22.95, ["Ride"] = 21.83, ["Fly|Ride"] = 56.31, ["Neon"] = 22.32, ["Neon|Ride"] = 52.5, ["Mega"] = 703.65, ["Mega|Ride"] = 292.69, ["Mega|Fly|Ride"] = 780.94}},
    ["rbxassetid://99104623628550"] = {name = "Snorgle", prices = {["default"] = 2.05, ["Fly"] = 28.88, ["Ride"] = 26.25, ["Neon"] = 5.16, ["Neon|Ride"] = 41.68, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 23.6, ["Mega|Ride"] = 70.88, ["Mega|Fly|Ride"] = 208.62}},
    ["rbxassetid://136705425555561"] = {name = "Emperor Shrimp", prices = {["default"] = 5.25, ["Neon"] = 238.76}},
    ["rbxassetid://14398819258"] = {name = "Longhorn Cow", prices = {["default"] = 6.56, ["Ride"] = 100.23, ["Fly|Ride"] = 126.6, ["Neon"] = 129.94, ["Neon|Ride"] = 153.8, ["Mega"] = 308.44, ["Mega|Ride"] = 563.42, ["Mega|Fly|Ride"] = 765.38}},
    ["rbxassetid://4708551284"] = {name = "Koala", prices = {["default"] = 7.87, ["Fly"] = 39.03, ["Ride"] = 21.67, ["Fly|Ride"] = 56.56, ["Neon"] = 32.48, ["Neon|Fly"] = 115.95, ["Neon|Ride"] = 46.59, ["Neon|Fly|Ride"] = 99.16, ["Mega"] = 284.85, ["Mega|Ride"] = 331.26, ["Mega|Fly|Ride"] = 246.75}},
    ["rbxassetid://4115249264"] = {name = "Zombie Buffalo", prices = {["default"] = 177.18, ["Fly"] = 216.57, ["Ride"] = 183.75, ["Fly|Ride"] = 198.54, ["Neon"] = 563.36, ["Neon|Ride"] = 765.45, ["Neon|Fly|Ride"] = 792.27, ["Mega|Fly|Ride"] = 3018.74}},
    ["rbxassetid://8939633862"] = {name = "Salamander", prices = {["default"] = 2.1, ["Fly"] = 32.72, ["Ride"] = 15.83, ["Fly|Ride"] = 56.99, ["Neon"] = 17.05, ["Neon|Ride"] = 40.19, ["Neon|Fly|Ride"] = 135.85, ["Mega"] = 220.5, ["Mega|Ride"] = 341.96, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://7734902431"] = {name = "Halloween White Mummy Cat", prices = {["default"] = 2.05, ["Fly"] = 45.94, ["Ride"] = 19.69, ["Fly|Ride"] = 53.82, ["Neon"] = 21, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 203.25, ["Mega"] = 144.38, ["Mega|Fly"] = 337.59, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 410.82}},
    ["rbxassetid://115869632070663"] = {name = "Snowball Pug", prices = {["default"] = 25.8, ["Ride"] = 110.77, ["Fly|Ride"] = 275.63, ["Neon"] = 78.68, ["Neon|Ride"] = 141.38, ["Neon|Fly|Ride"] = 244.39, ["Mega"] = 266.44, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 396.85}},
    ["rbxassetid://8077189379"] = {name = "Husky", prices = {["default"] = 35.91, ["Fly"] = 126.6, ["Ride"] = 73.53, ["Fly|Ride"] = 131.25, ["Neon"] = 210, ["Neon|Ride"] = 283.5, ["Neon|Fly|Ride"] = 393.75, ["Mega|Ride"] = 1100.31, ["Mega|Fly|Ride"] = 983.21}},
    ["rbxassetid://98003529163435"] = {name = "Maine Coon", prices = {["default"] = 13.02, ["Fly"] = 64.84, ["Ride"] = 54.48, ["Fly|Ride"] = 141.38, ["Neon"] = 45, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 210, ["Mega"] = 196.88, ["Mega|Fly"] = 469.46, ["Mega|Ride"] = 195.24, ["Mega|Fly|Ride"] = 351.21}},
    ["rbxassetid://12488273089"] = {name = "Yellow-lipped Sea Krait", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 13.13, ["Fly|Ride"] = 59.07, ["Neon"] = 11.08, ["Neon|Ride"] = 28.49, ["Mega"] = 126, ["Mega|Ride"] = 126.6, ["Mega|Fly|Ride"] = 251.99}},
    ["rbxassetid://96760582519875"] = {name = "Cozy Mistletroll", prices = {["default"] = 6.57, ["Fly"] = 56.98, ["Ride"] = 56.39, ["Fly|Ride"] = 422, ["Neon"] = 45.94, ["Neon|Ride"] = 43.32, ["Neon|Fly|Ride"] = 320.72, ["Mega"] = 175.72, ["Mega|Fly"] = 420, ["Mega|Ride"] = 180.41, ["Mega|Fly|Ride"] = 337}},
    ["rbxassetid://85229142142232"] = {name = "Bunny Swirl", prices = {["default"] = 51.97, ["Ride"] = 57.75, ["Fly|Ride"] = 208.95, ["Neon"] = 128.55, ["Neon|Ride"] = 158.26, ["Neon|Fly|Ride"] = 311.21, ["Mega"] = 433.13, ["Mega|Ride"] = 428.97, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://121192022038625"] = {name = "Stygian Owl", prices = {["default"] = 2.1, ["Fly"] = 91.8, ["Neon"] = 5.64, ["Neon|Fly"] = 183.75, ["Neon|Ride"] = 61.21, ["Neon|Fly|Ride"] = 236.25, ["Mega"] = 31.66, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 284.82}},
    ["rbxassetid://83732262844708"] = {name = "Pain au Chat", prices = {["default"] = 3.92, ["Fly|Ride"] = 70.7, ["Neon"] = 39.38, ["Neon|Ride"] = 548.58, ["Neon|Fly|Ride"] = 281.69, ["Mega"] = 207.63, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 451.53}},
    ["rbxassetid://12792506715"] = {name = "Goose", prices = {["default"] = 1181.25, ["Fly"] = 2109.89, ["Ride"] = 1144.77, ["Fly|Ride"] = 1273.13, ["Neon|Fly|Ride"] = 3248.34, ["Mega|Fly|Ride"] = 12163.34}},
    ["rbxassetid://12779257292"] = {name = "Pudding Cat", prices = {["default"] = 13.13, ["Ride"] = 73.47, ["Fly|Ride"] = 203.42, ["Neon"] = 57.75, ["Neon|Ride"] = 158.25, ["Neon|Fly|Ride"] = 341.25, ["Mega"] = 380.63, ["Mega|Ride"] = 403.01, ["Mega|Fly|Ride"] = 438.86}},
    ["rbxassetid://83376259738301"] = {name = "Mrs. Whiskerpips", prices = {["default"] = 2.61, ["Ride"] = 19.46, ["Fly|Ride"] = 67.74, ["Neon"] = 10.22, ["Neon|Ride"] = 27.44, ["Neon|Fly|Ride"] = 82.69, ["Mega"] = 65.63, ["Mega|Ride"] = 94.24, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://110894046614323"] = {name = "Partridge", prices = {["default"] = 17.07, ["Ride"] = 107.91, ["Neon"] = 89.49, ["Neon|Ride"] = 132.95, ["Mega|Ride"] = 249.72, ["Mega|Fly|Ride"] = 337.59}},
    ["rbxassetid://114034119324343"] = {name = "Muskrat", prices = {["default"] = 2.1, ["Fly"] = 29.86, ["Ride"] = 24.28, ["Fly|Ride"] = 422, ["Neon"] = 2.1, ["Neon|Ride"] = 21.12, ["Mega"] = 11.58, ["Mega|Ride"] = 22.95, ["Mega|Fly|Ride"] = 126.6}},
    ["rbxassetid://15547904644"] = {name = "Harp Seal", prices = {["default"] = 60.37, ["Ride"] = 118.94, ["Fly|Ride"] = 263.1, ["Neon"] = 228.64, ["Neon|Fly"] = 344.29, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 506.39, ["Mega"] = 1181.25, ["Mega|Ride"] = 1230.07, ["Mega|Fly|Ride"] = 1009.32}},
    ["rbxassetid://14978702254"] = {name = "Scarecrow Cat", prices = {["default"] = 2.1, ["Fly"] = 98.44, ["Ride"] = 15.75, ["Fly|Ride"] = 803.52, ["Neon"] = 14.33, ["Neon|Ride"] = 84, ["Mega"] = 198.34, ["Mega|Ride"] = 247.88, ["Mega|Fly|Ride"] = 406.88}},
    ["rbxassetid://95871612352029"] = {name = "Cold Cube", prices = {["default"] = 2.1, ["Ride"] = 28.49, ["Neon"] = 9.18, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 141.38, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 421.98}},
    ["rbxassetid://114456035353449"] = {name = "Bauble Buddies", prices = {["default"] = 32.82, ["Fly"] = 141.38, ["Ride"] = 45.94, ["Fly|Ride"] = 105, ["Neon"] = 135.05, ["Neon|Ride"] = 166, ["Neon|Fly|Ride"] = 326.61, ["Mega"] = 399.41, ["Mega|Ride"] = 350.23, ["Mega|Fly|Ride"] = 492.19}},
    ["rbxassetid://15383967605"] = {name = "Gingerbread Mouse", prices = {["default"] = 9.17, ["Fly"] = 170.63, ["Ride"] = 41.99, ["Fly|Ride"] = 98.44, ["Neon"] = 65.63, ["Neon|Fly"] = 179.82, ["Neon|Ride"] = 77.75, ["Neon|Fly|Ride"] = 315, ["Mega"] = 267.96, ["Mega|Ride"] = 316.58, ["Mega|Fly|Ride"] = 378.62}},
    ["rbxassetid://11767069383"] = {name = "Woolly Rhino", prices = {["default"] = 21, ["Neon"] = 160.13, ["Neon|Ride"] = 843.96, ["Neon|Fly|Ride"] = 902.35, ["Mega"] = 1452.94, ["Mega|Ride"] = 1349.27, ["Mega|Fly|Ride"] = 885.1}},
    ["rbxassetid://95133623103638"] = {name = "Samoyed", prices = {["default"] = 2.88, ["Ride"] = 60.14, ["Neon"] = 12.64, ["Neon|Ride"] = 61.99, ["Neon|Fly|Ride"] = 167.21, ["Mega"] = 77, ["Mega|Ride"] = 120.01, ["Mega|Fly|Ride"] = 211.32}},
    ["rbxassetid://8071236757"] = {name = "St Bernard", prices = {["default"] = 3.5, ["Fly"] = 65.63, ["Ride"] = 22.97, ["Fly|Ride"] = 44.63, ["Neon"] = 63.19, ["Neon|Ride"] = 57.94, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 354.38, ["Mega|Ride"] = 284.81, ["Mega|Fly|Ride"] = 392.7}},
    ["rbxassetid://14276930615"] = {name = "Alley Cat", prices = {["default"] = 101.07, ["Fly"] = 198.19, ["Ride"] = 129.94, ["Fly|Ride"] = 209.94, ["Neon"] = 543.38, ["Neon|Ride"] = 563.36, ["Neon|Fly|Ride"] = 589.32, ["Mega"] = 1970.63, ["Mega|Ride"] = 1829.27, ["Mega|Fly|Ride"] = 1917.88}},
    ["rbxassetid://6498256417"] = {name = "Dolphin", prices = {["default"] = 2.1, ["Fly"] = 15.72, ["Ride"] = 14.44, ["Fly|Ride"] = 39.38, ["Neon"] = 11.44, ["Neon|Fly"] = 42.21, ["Neon|Ride"] = 19, ["Neon|Fly|Ride"] = 70.7, ["Mega"] = 84, ["Mega|Ride"] = 90.61, ["Mega|Fly|Ride"] = 177.24}},
    ["rbxassetid://7734900468"] = {name = "Halloween White Skeleton Dog", prices = {["default"] = 5.46, ["Fly"] = 53.96, ["Ride"] = 15.75, ["Fly|Ride"] = 52.5, ["Neon"] = 20, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 89.25, ["Mega"] = 193.07, ["Mega|Ride"] = 147.92, ["Mega|Fly|Ride"] = 233.63}},
    ["rbxassetid://9982202041"] = {name = "Poodle", prices = {["default"] = 2.05, ["Fly"] = 50.93, ["Ride"] = 12.68, ["Fly|Ride"] = 45.93, ["Neon"] = 2.1, ["Neon|Fly"] = 19.16, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 35.59, ["Mega"] = 10.16, ["Mega|Fly"] = 112.9, ["Mega|Ride"] = 22.32, ["Mega|Fly|Ride"] = 73.71}},
    ["rbxassetid://73671766703168"] = {name = "Pilot Gull", prices = {["default"] = 2.1, ["Ride"] = 22.28, ["Neon"] = 2.63, ["Neon|Fly"] = 42.21, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 76.91, ["Mega"] = 16.78, ["Mega|Fly"] = 84.41, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 153.78}},
    ["rbxassetid://14146127209"] = {name = "Indian Leopard", prices = {["default"] = 2.05, ["Fly"] = 132.29, ["Ride"] = 19.69, ["Neon"] = 11.46, ["Neon|Ride"] = 64.32, ["Neon|Fly|Ride"] = 506.09, ["Mega"] = 153.8, ["Mega|Ride"] = 137.12, ["Mega|Fly|Ride"] = 478.95}},
    ["rbxassetid://113558592714438"] = {name = "Seabed Creeper", prices = {["default"] = 28.88, ["Ride"] = 132.57, ["Fly|Ride"] = 168.8, ["Neon"] = 126.6, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 630, ["Mega"] = 354.38, ["Mega|Ride"] = 328.13, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://4281674713"] = {name = "Bee", prices = {["default"] = 2.1, ["Fly"] = 11.8, ["Ride"] = 14.43, ["Fly|Ride"] = 35.88, ["Neon"] = 6.66, ["Neon|Fly"] = 15.75, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 54.76, ["Mega"] = 78.75, ["Mega|Fly"] = 239.48, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 111.56}},
    ["rbxassetid://5862774392"] = {name = "Bat", prices = {["default"] = 2.1, ["Fly"] = 15.84, ["Ride"] = 15.74, ["Fly|Ride"] = 60.38, ["Neon"] = 11.66, ["Neon|Fly"] = 45.92, ["Neon|Ride"] = 21.66, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 127.3, ["Mega|Fly"] = 168.8, ["Mega|Ride"] = 129.94, ["Mega|Fly|Ride"] = 142.69}},
    ["rbxassetid://18223359092"] = {name = "Birthday Butterfly 2024", prices = {["default"] = 2.1, ["Fly"] = 129.94, ["Ride"] = 28.49, ["Fly|Ride"] = 115.71, ["Neon"] = 8.45, ["Neon|Fly"] = 98.44, ["Neon|Ride"] = 31.28, ["Neon|Fly|Ride"] = 140.44, ["Mega"] = 72.19, ["Mega|Fly"] = 281.69, ["Mega|Ride"] = 77.88, ["Mega|Fly|Ride"] = 253.2}},
    ["rbxassetid://17822765706"] = {name = "Pink Betta Fish", prices = {["default"] = 10.57, ["Fly"] = 131.25, ["Ride"] = 18.8, ["Neon"] = 13.13, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 267.75, ["Mega"] = 179.36, ["Mega|Ride"] = 273, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://14146174264"] = {name = "Rock Pigeon", prices = {["default"] = 3.59, ["Fly"] = 160.68, ["Neon"] = 70.53, ["Mega"] = 155.54, ["Mega|Ride"] = 310.88, ["Mega|Fly|Ride"] = 717.38}},
    ["rbxassetid://11758575946"] = {name = "Water Moon Bear", prices = {["default"] = 2.1, ["Fly"] = 10.5, ["Ride"] = 16.9, ["Fly|Ride"] = 57.26, ["Neon"] = 19, ["Neon|Fly"] = 196.65, ["Neon|Ride"] = 61.21, ["Neon|Fly|Ride"] = 114.77, ["Mega"] = 131.25, ["Mega|Ride"] = 131.18, ["Mega|Fly|Ride"] = 364.88}},
    ["rbxassetid://6498256132"] = {name = "Seahorse", prices = {["default"] = 2.05, ["Fly"] = 18.38, ["Ride"] = 12.86, ["Fly|Ride"] = 38.06, ["Neon"] = 7.55, ["Neon|Fly"] = 76.91, ["Neon|Ride"] = 21.11, ["Neon|Fly|Ride"] = 138.42, ["Mega"] = 399.83, ["Mega|Ride"] = 211.46, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://13664973582"] = {name = "Many Mackerel", prices = {["default"] = 170.63, ["Fly"] = 306.5, ["Ride"] = 174.57, ["Fly|Ride"] = 306.5, ["Neon"] = 880.42, ["Neon|Ride"] = 1113, ["Neon|Fly|Ride"] = 787.5, ["Mega"] = 4219.76, ["Mega|Fly|Ride"] = 3149.99}},
    ["rbxassetid://114806716799554"] = {name = "Ringmaster Gibbon", prices = {["default"] = 5.16, ["Ride"] = 61.76, ["Neon"] = 20.41, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 105, ["Mega|Ride"] = 429.18, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://14360917588"] = {name = "Magma Moose", prices = {["default"] = 2.1, ["Ride"] = 16.89, ["Fly|Ride"] = 68.82, ["Neon"] = 15.1, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 105, ["Mega"] = 267.96, ["Mega|Fly"] = 367.14, ["Mega|Ride"] = 194.52, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://18957942216"] = {name = "Starhopper", prices = {["default"] = 2.1, ["Fly|Ride"] = 153.83, ["Neon"] = 40.69, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 449.58, ["Mega"] = 395.73, ["Mega|Fly"] = 210, ["Mega|Ride"] = 183.61, ["Mega|Fly|Ride"] = 981.1}},
    ["rbxassetid://3181727071"] = {name = "Puma", prices = {["default"] = 2.05, ["Fly"] = 10.5, ["Ride"] = 15.74, ["Fly|Ride"] = 34.58, ["Neon"] = 2.1, ["Neon|Fly"] = 27.33, ["Neon|Ride"] = 13.13, ["Neon|Fly|Ride"] = 27.01, ["Mega"] = 14.44, ["Mega|Fly"] = 84, ["Mega|Ride"] = 36.73, ["Mega|Fly|Ride"] = 65.42}},
    ["rbxassetid://4841039508"] = {name = "Rock", prices = {["default"] = 2.1, ["Fly"] = 48.07, ["Ride"] = 23.13, ["Fly|Ride"] = 75.97, ["Neon"] = 9.12, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 77.76, ["Mega"] = 72.19, ["Mega|Ride"] = 85.32, ["Mega|Fly|Ride"] = 146.64}},
    ["rbxassetid://94235745630523"] = {name = "Rainbow Trout", prices = {["default"] = 2.1, ["Ride"] = 52.5, ["Neon"] = 12.48, ["Neon|Ride"] = 281.69, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 31.5, ["Mega|Ride"] = 141.38, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://4440867249"] = {name = "Llama", prices = {["default"] = 53.38, ["Fly"] = 87.57, ["Ride"] = 73.36, ["Fly|Ride"] = 137.96, ["Neon|Ride"] = 310.37, ["Neon|Fly|Ride"] = 328.13, ["Mega|Ride"] = 1400.97, ["Mega|Fly|Ride"] = 1530.76}},
    ["rbxassetid://11571113805"] = {name = "Bloodhound", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 21.12, ["Fly|Ride"] = 57.75, ["Neon"] = 7.87, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 141.38, ["Mega"] = 126.24, ["Mega|Fly|Ride"] = 281.69}},
    ["rbxassetid://78423968285099"] = {name = "Wren", prices = {["default"] = 2.1, ["Ride"] = 99.18, ["Fly|Ride"] = 141.38, ["Neon"] = 15.74, ["Neon|Fly|Ride"] = 515.27, ["Mega"] = 87.94, ["Mega|Ride"] = 126, ["Mega|Fly|Ride"] = 379.79}},
    ["rbxassetid://110871792705214"] = {name = "Burger Bear", prices = {["default"] = 43.32, ["Fly"] = 192.02, ["Ride"] = 94.5, ["Fly|Ride"] = 157.5, ["Neon"] = 129.83, ["Neon|Ride"] = 188.99, ["Neon|Fly|Ride"] = 308.13, ["Mega"] = 452.82, ["Mega|Ride"] = 421.14, ["Mega|Fly|Ride"] = 561.24}},
    ["rbxassetid://3181727637"] = {name = "Fennec Fox", prices = {["default"] = 2.05, ["Fly"] = 12.75, ["Ride"] = 12.11, ["Fly|Ride"] = 29.56, ["Neon"] = 2.1, ["Neon|Fly"] = 15.75, ["Neon|Ride"] = 10.49, ["Neon|Fly|Ride"] = 31.5, ["Mega"] = 15.02, ["Mega|Fly"] = 43.24, ["Mega|Ride"] = 24.94, ["Mega|Fly|Ride"] = 78.35}},
    ["rbxassetid://115530716039589"] = {name = "Milk Choccybunny", prices = {["default"] = 2.05, ["Ride"] = 70.56, ["Neon"] = 2.1, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 168.8, ["Mega"] = 19.69, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 162.43}},
    ["rbxassetid://83001092186817"] = {name = "White Choccybunny", prices = {["default"] = 2.1, ["Ride"] = 15.75, ["Neon"] = 3.93, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 141.38, ["Mega"] = 36.75, ["Mega|Ride"] = 98.44}},
    ["rbxassetid://103795616446776"] = {name = "Waffle Wyrm", prices = {["default"] = 5.25, ["Fly"] = 28.49, ["Ride"] = 34.1, ["Fly|Ride"] = 126.6, ["Neon"] = 10.5, ["Neon|Ride"] = 56.37, ["Neon|Fly|Ride"] = 140.89, ["Mega"] = 72.3, ["Mega|Fly"] = 143.68, ["Mega|Ride"] = 91.82, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://9982358951"] = {name = "Orangutan", prices = {["default"] = 2.05, ["Fly"] = 15.84, ["Ride"] = 9.19, ["Fly|Ride"] = 30.19, ["Neon"] = 2.05, ["Neon|Fly"] = 15.84, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 119.44, ["Mega"] = 12.73, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 35.44, ["Mega|Fly|Ride"] = 118.13}},
    ["rbxassetid://129021417712364"] = {name = "Kage Crow", prices = {["default"] = 9.19, ["Fly"] = 42.21, ["Ride"] = 42.03, ["Fly|Ride"] = 65.63, ["Neon"] = 45.94, ["Neon|Fly"] = 183.64, ["Neon|Ride"] = 183.74, ["Neon|Fly|Ride"] = 270.08, ["Mega"] = 459.05, ["Mega|Ride"] = 419.88, ["Mega|Fly|Ride"] = 407.4}},
    ["rbxassetid://4849941238"] = {name = "Hedgehog", prices = {["default"] = 2257.5, ["Ride"] = 2492.44, ["Fly|Ride"] = 2443.87, ["Neon|Ride"] = 9494.43, ["Neon|Fly|Ride"] = 10500, ["Mega|Fly|Ride"] = 27234.39}},
    ["rbxassetid://4800190144"] = {name = "Ginger Cat", prices = {["default"] = 2.05, ["Fly"] = 10.49, ["Ride"] = 13.13, ["Fly|Ride"] = 39.26, ["Neon"] = 3.86, ["Neon|Fly"] = 37.99, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 61.24, ["Mega"] = 45.93, ["Mega|Ride"] = 73.84, ["Mega|Fly|Ride"] = 132.57}},
    ["rbxassetid://18119333909"] = {name = "Rodeo Bull", prices = {["default"] = 2.1, ["Ride"] = 34.44, ["Neon"] = 8.5, ["Neon|Ride"] = 70.7, ["Neon|Fly|Ride"] = 245.6, ["Mega"] = 118.13, ["Mega|Ride"] = 328.13, ["Mega|Fly|Ride"] = 632.98}},
    ["rbxassetid://11837080223"] = {name = "Highland Cow", prices = {["default"] = 13.13, ["Ride"] = 23.97, ["Fly|Ride"] = 82.31, ["Neon"] = 85.32, ["Neon|Ride"] = 112.9, ["Neon|Fly|Ride"] = 105, ["Mega"] = 491.18, ["Mega|Ride"] = 507.21, ["Mega|Fly|Ride"] = 590.78}},
    ["rbxassetid://14398816006"] = {name = "Rooster", prices = {["default"] = 32.66, ["Ride"] = 67.53, ["Neon"] = 124.69, ["Neon|Fly|Ride"] = 420.93, ["Mega"] = 1071.86, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 770.12}},
    ["rbxassetid://3409444089"] = {name = "Hyena", prices = {["default"] = 126.93, ["Fly"] = 281.69, ["Ride"] = 144.38, ["Fly|Ride"] = 196.88, ["Neon"] = 895.35, ["Neon|Ride"] = 577.5, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 6329.63, ["Mega|Ride"] = 3221.79, ["Mega|Fly|Ride"] = 4075.22}},
    ["rbxassetid://127067345833475"] = {name = "Hummingbird", prices = {["default"] = 3.94, ["Ride"] = 21.12, ["Fly|Ride"] = 48.54, ["Neon"] = 10.5, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 706.13, ["Mega|Ride"] = 141.75, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://130497948875084"] = {name = "Marabou Stork", prices = {["default"] = 2.1, ["Ride"] = 10.5, ["Neon"] = 3.94, ["Mega"] = 104.46, ["Mega|Ride"] = 249.38, ["Mega|Fly|Ride"] = 280.63}},
    ["rbxassetid://127017727552531"] = {name = "Angus Calf", prices = {["default"] = 2.05, ["Fly"] = 91.84, ["Ride"] = 32.79, ["Neon"] = 6.04, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 28.49, ["Mega"] = 64.32, ["Mega|Ride"] = 93.45, ["Mega|Fly|Ride"] = 276.94}},
    ["rbxassetid://12779130089"] = {name = "Sprout Snail", prices = {["default"] = 10.39, ["Ride"] = 62.29, ["Neon"] = 323.88, ["Neon|Ride"] = 1547.6, ["Neon|Fly|Ride"] = 295.4, ["Mega"] = 367.5, ["Mega|Ride"] = 459, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://117824155556510"] = {name = "Princess Mare", prices = {["default"] = 2.05, ["Ride"] = 19.69, ["Neon"] = 2.05, ["Neon|Ride"] = 36.93, ["Mega"] = 10.5, ["Mega|Ride"] = 114.58, ["Mega|Fly|Ride"] = 253.2}},
    ["rbxassetid://122766274014139"] = {name = "Gaelic Fae", prices = {["default"] = 77.97, ["Fly"] = 145.79, ["Ride"] = 118.13, ["Fly|Ride"] = 187.01, ["Neon"] = 246.87, ["Neon|Fly"] = 281.69, ["Neon|Ride"] = 251.08, ["Neon|Fly|Ride"] = 388.23, ["Mega"] = 1407.3, ["Mega|Ride"] = 1407.3, ["Mega|Fly|Ride"] = 1683.38}},
    ["rbxassetid://17255807019"] = {name = "Weevil", prices = {["default"] = 2.1, ["Ride"] = 32.29, ["Neon"] = 13.13, ["Neon|Fly|Ride"] = 281.69, ["Mega"] = 76.91, ["Mega|Ride"] = 122.07}},
    ["rbxassetid://3743720235"] = {name = "Capybara", prices = {["default"] = 26.25, ["Fly"] = 84.41, ["Ride"] = 51.19, ["Fly|Ride"] = 118.13, ["Neon"] = 195.57, ["Neon|Ride"] = 311.21, ["Neon|Fly|Ride"] = 455.75, ["Mega"] = 1575, ["Mega|Ride"] = 2813.52, ["Mega|Fly|Ride"] = 971.25}},
    ["rbxassetid://106815320234576"] = {name = "Ehecatl", prices = {["default"] = 2.05, ["Fly"] = 52.5, ["Ride"] = 38.41, ["Fly|Ride"] = 69.86, ["Neon"] = 3.61, ["Neon|Fly"] = 80.34, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 84.41, ["Mega"] = 31.48, ["Mega|Ride"] = 135.42, ["Mega|Fly|Ride"] = 285.48}},
    ["rbxassetid://110449571836616"] = {name = "Irish Setter", prices = {["default"] = 2.1, ["Ride"] = 2813.52, ["Neon"] = 6.57, ["Neon|Fly|Ride"] = 197.29, ["Mega"] = 75.6, ["Mega|Ride"] = 154.12, ["Mega|Fly|Ride"] = 320.72}},
    ["rbxassetid://93751644677101"] = {name = "Winter Doe", prices = {["default"] = 3.82, ["Ride"] = 35.88, ["Fly|Ride"] = 143.07, ["Neon"] = 31.33, ["Mega"] = 150.94, ["Mega|Ride"] = 215.22, ["Mega|Fly|Ride"] = 301.88}},
    ["rbxassetid://90667836208550"] = {name = "Munchkin Cat", prices = {["default"] = 341.24, ["Ride"] = 378, ["Fly|Ride"] = 441.68, ["Neon"] = 833.44, ["Neon|Ride"] = 899.07, ["Neon|Fly|Ride"] = 1068.38, ["Mega"] = 3501.65, ["Mega|Ride"] = 3169.69, ["Mega|Fly|Ride"] = 2812.69}},
    ["rbxassetid://3743734696"] = {name = "Rhino", prices = {["default"] = 28.49, ["Fly"] = 70.7, ["Ride"] = 32.82, ["Fly|Ride"] = 91.88, ["Neon"] = 131.25, ["Neon|Ride"] = 114.19, ["Neon|Fly|Ride"] = 211.32, ["Mega|Ride"] = 768.01, ["Mega|Fly|Ride"] = 689.94}},
    ["rbxassetid://7734928397"] = {name = "Halloween Blue Scorpion", prices = {["default"] = 2.1, ["Fly"] = 32.71, ["Ride"] = 15.84, ["Fly|Ride"] = 91.88, ["Neon"] = 2.1, ["Neon|Ride"] = 18.14, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 37.32, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 267.96}},
    ["rbxassetid://116859365721104"] = {name = "Shadow Dragon Ducky", prices = {["default"] = 6.23, ["Fly"] = 92.75, ["Ride"] = 36.93, ["Fly|Ride"] = 76.06, ["Neon"] = 23.6, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 169.24, ["Mega"] = 196.72, ["Mega|Fly"] = 656.25, ["Mega|Ride"] = 253.2, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://6060991084"] = {name = "Musk Ox", prices = {["default"] = 6.5, ["Ride"] = 20.98, ["Fly|Ride"] = 52.5, ["Neon"] = 30.98, ["Neon|Ride"] = 53.95, ["Neon|Fly|Ride"] = 156.19, ["Mega|Ride"] = 459, ["Mega|Fly|Ride"] = 386.12}},
    ["rbxassetid://119284351481681"] = {name = "Violet Friend", prices = {["default"] = 2.1, ["Fly|Ride"] = 281.69, ["Neon"] = 12.86, ["Mega"] = 47.25, ["Mega|Ride"] = 115.5, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://10971808356"] = {name = "Basilisk", prices = {["default"] = 2.1, ["Fly"] = 86.63, ["Ride"] = 14.33, ["Fly|Ride"] = 78.75, ["Neon"] = 11.63, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 189.9, ["Mega"] = 153.78, ["Mega|Ride"] = 341.96, ["Mega|Fly|Ride"] = 383.27}},
    ["rbxassetid://3744706727"] = {name = "Platypus", prices = {["default"] = 85.24, ["Ride"] = 101.07, ["Fly|Ride"] = 178.5, ["Neon|Ride"] = 518.16, ["Neon|Fly|Ride"] = 657.82, ["Mega|Ride"] = 2294.98, ["Mega|Fly|Ride"] = 2099.99}},
    ["rbxassetid://12480556316"] = {name = "Black Macaque", prices = {["default"] = 27.57, ["Ride"] = 85.32, ["Neon"] = 239.48, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 196.88, ["Mega|Ride"] = 605.55, ["Mega|Fly|Ride"] = 678.42}},
    ["rbxassetid://4849941000"] = {name = "Dalmatian", prices = {["default"] = 1719.38, ["Fly"] = 2040.26, ["Ride"] = 1876.86, ["Fly|Ride"] = 1806.14, ["Neon"] = 12659.24, ["Neon|Fly|Ride"] = 5344.32, ["Mega|Fly|Ride"] = 19692.49}},
    ["rbxassetid://139319822015938"] = {name = "Sea Skeleton Panda", prices = {["default"] = 2.1, ["Fly"] = 65625, ["Ride"] = 21.78, ["Fly|Ride"] = 155.82, ["Neon"] = 6.57, ["Neon|Ride"] = 52.49, ["Neon|Fly|Ride"] = 217.33, ["Mega"] = 54.86, ["Mega|Fly"] = 786.19, ["Mega|Ride"] = 73.5, ["Mega|Fly|Ride"] = 408.19}},
    ["rbxassetid://104838807480936"] = {name = "Winter Fawn", prices = {["default"] = 3.6, ["Ride"] = 35.88, ["Fly|Ride"] = 153.83, ["Neon"] = 13.13, ["Neon|Ride"] = 90.76, ["Neon|Fly|Ride"] = 302.78, ["Mega"] = 111.57, ["Mega|Ride"] = 181.47, ["Mega|Fly|Ride"] = 321.57}},
    ["rbxassetid://100705885132301"] = {name = "Cabbit", prices = {["default"] = 918.75, ["Fly"] = 1414.88, ["Ride"] = 950.24, ["Fly|Ride"] = 1023.75, ["Neon"] = 3520.48, ["Neon|Ride"] = 4062.57, ["Neon|Fly|Ride"] = 2716.88, ["Mega"] = 15300.57, ["Mega|Ride"] = 15974.89, ["Mega|Fly|Ride"] = 14672.88}},
    ["rbxassetid://12480406935"] = {name = "Binturong", prices = {["default"] = 32.43, ["Ride"] = 42.21, ["Neon"] = 190.32, ["Neon|Fly|Ride"] = 337.63, ["Mega"] = 763.88, ["Mega|Ride"] = 669.38, ["Mega|Fly|Ride"] = 603.43}},
    ["rbxassetid://73245262062822"] = {name = "Prism Snake", prices = {["default"] = 2.63, ["Ride"] = 19.85, ["Neon"] = 12.63, ["Neon|Ride"] = 91.83, ["Neon|Fly|Ride"] = 176.74, ["Mega"] = 241.85, ["Mega|Ride"] = 210.06, ["Mega|Fly|Ride"] = 274.98}},
    ["rbxassetid://113717425344888"] = {name = "Magpie", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 39.38, ["Mega"] = 35.6, ["Mega|Ride"] = 56.13}},
    ["rbxassetid://10318105900"] = {name = "Purple Butterfly", prices = {["default"] = 73.91, ["Ride"] = 112.9, ["Neon"] = 960.01, ["Neon|Fly|Ride"] = 787.5, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 2348.3}},
    ["rbxassetid://95049698731940"] = {name = "Throwback Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15503941919"] = {name = "Arctic Hare", prices = {["default"] = 3.84, ["Ride"] = 50.52, ["Neon"] = 14.05, ["Neon|Ride"] = 99.18, ["Neon|Fly|Ride"] = 316.5, ["Mega"] = 131.52, ["Mega|Ride"] = 181.43, ["Mega|Fly|Ride"] = 459}},
    ["rbxassetid://10274421272"] = {name = "Royal Corgi", prices = {["default"] = 93.7, ["Fly|Ride"] = 210, ["Neon"] = 478.95, ["Neon|Ride"] = 459.05, ["Mega"] = 3017.44, ["Mega|Ride"] = 1622.51, ["Mega|Fly|Ride"] = 1970.63}},
    ["rbxassetid://13978968837"] = {name = "Bird of Paradise", prices = {["default"] = 3.84, ["Fly"] = 105, ["Ride"] = 52.5, ["Fly|Ride"] = 112.9, ["Neon"] = 27.2, ["Neon|Ride"] = 70.35, ["Neon|Fly|Ride"] = 383.31, ["Mega"] = 210, ["Mega|Ride"] = 323.89, ["Mega|Fly|Ride"] = 398.2}},
    ["rbxassetid://3261465850"] = {name = "Pink Cat", prices = {["default"] = 200.58, ["Fly"] = 311.21, ["Ride"] = 241.5, ["Fly|Ride"] = 288.75, ["Neon|Ride"] = 1046.52, ["Neon|Fly|Ride"] = 804.08, ["Mega|Fly|Ride"] = 2871.75}},
    ["rbxassetid://8969010905"] = {name = "Red Fox", prices = {["default"] = 4.13, ["Fly"] = 21.12, ["Ride"] = 18.38, ["Fly|Ride"] = 49.61, ["Neon"] = 23.61, ["Neon|Ride"] = 31.14, ["Neon|Fly|Ride"] = 110.18, ["Mega"] = 212.1, ["Mega|Ride"] = 247.92, ["Mega|Fly|Ride"] = 337.32}},
    ["rbxassetid://3181728128"] = {name = "Red Panda", prices = {["default"] = 2.1, ["Fly"] = 18.96, ["Ride"] = 10.5, ["Fly|Ride"] = 27.44, ["Neon"] = 2.1, ["Neon|Fly"] = 19, ["Neon|Ride"] = 21.12, ["Neon|Fly|Ride"] = 32.82, ["Mega"] = 39.38, ["Mega|Ride"] = 70.65, ["Mega|Fly|Ride"] = 98.44}},
    ["rbxassetid://13077769577"] = {name = "Pelican", prices = {["default"] = 999.04, ["Fly"] = 1054.95, ["Ride"] = 976.89, ["Fly|Ride"] = 1165.1, ["Neon|Fly|Ride"] = 7574.44, ["Mega"] = 19125.14, ["Mega|Fly|Ride"] = 26010.03}},
    ["rbxassetid://115281603518501"] = {name = "DJ Snooze", prices = {["default"] = 3.94, ["Fly"] = 980.19, ["Ride"] = 48.17, ["Neon"] = 15.75, ["Neon|Ride"] = 91.83, ["Mega"] = 118.13, ["Mega|Ride"] = 198.34, ["Mega|Fly|Ride"] = 415.42}},
    ["rbxassetid://111847888001946"] = {name = "Choco Penguin", prices = {["default"] = 7.88, ["Fly"] = 35.44, ["Ride"] = 28.49, ["Fly|Ride"] = 65.63, ["Neon"] = 14.27, ["Neon|Fly"] = 120.27, ["Neon|Ride"] = 48.55, ["Neon|Fly|Ride"] = 116.82, ["Mega"] = 112.88, ["Mega|Ride"] = 141.38, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://4621220487"] = {name = "Panda", prices = {["default"] = 25.45, ["Fly"] = 32.82, ["Ride"] = 26.25, ["Fly|Ride"] = 65.55, ["Neon|Ride"] = 150.34, ["Neon|Fly|Ride"] = 164.07, ["Mega"] = 2109.89, ["Mega|Fly|Ride"] = 622.68}},
    ["rbxassetid://12917347184"] = {name = "Flower Power Duckling", prices = {["default"] = 12.49, ["Fly"] = 65.63, ["Ride"] = 25.3, ["Fly|Ride"] = 68.25, ["Neon"] = 54.48, ["Neon|Ride"] = 61.99, ["Neon|Fly|Ride"] = 107.63, ["Mega"] = 236.25, ["Mega|Ride"] = 306.38, ["Mega|Fly|Ride"] = 419.88}},
    ["rbxassetid://93775555430694"] = {name = "Pumpkin Friend", prices = {["default"] = 19.69, ["Ride"] = 67.53, ["Fly|Ride"] = 509.24, ["Neon"] = 84.96, ["Neon|Ride"] = 141.38, ["Neon|Fly|Ride"] = 141.38, ["Mega"] = 351.75, ["Mega|Ride"] = 420.93, ["Mega|Fly|Ride"] = 422}},
    ["rbxassetid://83317902236850"] = {name = "Kakapo", prices = {["default"] = 2.05, ["Fly"] = 21, ["Ride"] = 98.44, ["Fly|Ride"] = 153.83, ["Neon"] = 2.1, ["Neon|Ride"] = 82.69, ["Neon|Fly|Ride"] = 126.6, ["Mega"] = 15.81, ["Mega|Ride"] = 109.31, ["Mega|Fly|Ride"] = 186.38}},
    ["rbxassetid://5862774043"] = {name = "Ghost Bunny", prices = {["default"] = 23.63, ["Fly"] = 47.25, ["Ride"] = 31.2, ["Fly|Ride"] = 82.31, ["Neon"] = 213.41, ["Neon|Fly"] = 306.43, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 223.13, ["Mega"] = 3375.81, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 886.16}},
    ["rbxassetid://10639131895"] = {name = "Spider Crab", prices = {["default"] = 2.05, ["Fly"] = 744.93, ["Ride"] = 18.27, ["Fly|Ride"] = 112.88, ["Neon|Ride"] = 99.18, ["Mega"] = 656.25, ["Mega|Fly|Ride"] = 492.66}},
    ["rbxassetid://10193736072"] = {name = "Red Crowned Crane", prices = {["default"] = 2.1, ["Fly"] = 35.88, ["Ride"] = 18.38, ["Fly|Ride"] = 67.74, ["Neon"] = 39.04, ["Neon|Ride"] = 64.32, ["Mega"] = 843.96, ["Mega|Ride"] = 188.85, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://13804047294"] = {name = "Arctic Tern", prices = {["default"] = 4.24, ["Ride"] = 61.69, ["Neon"] = 45.5, ["Mega"] = 262.5, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://14883937353"] = {name = "Ghost Dog", prices = {["default"] = 14.44, ["Fly"] = 262.5, ["Ride"] = 52.77, ["Fly|Ride"] = 527.48, ["Neon"] = 89.25, ["Neon|Ride"] = 98.44, ["Neon|Fly|Ride"] = 190.56, ["Mega"] = 563.36, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 529.19}},
    ["rbxassetid://103241919688695"] = {name = "2025 Birthday Butterfly", prices = {["default"] = 4.75, ["Fly"] = 65.63, ["Neon"] = 8.87, ["Neon|Ride"] = 78.75, ["Mega"] = 35.49}},
    ["rbxassetid://86594144838863"] = {name = "Tree Frog", prices = {["default"] = 2.05, ["Ride"] = 27.44, ["Neon"] = 2.1, ["Neon|Ride"] = 112.48, ["Neon|Fly|Ride"] = 204.67, ["Mega"] = 11.64, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 274.98}},
    ["rbxassetid://99048375832409"] = {name = "Shih Tzu", prices = {["default"] = 2.1, ["Fly"] = 22.98, ["Ride"] = 17.22, ["Fly|Ride"] = 137.76, ["Neon"] = 2.1, ["Neon|Ride"] = 19.43, ["Mega"] = 13.02, ["Mega|Ride"] = 35.88, ["Mega|Fly|Ride"] = 106.92}},
    ["rbxassetid://6998403122"] = {name = "Kirin", prices = {["default"] = 2.05, ["Fly"] = 31.18, ["Ride"] = 18.38, ["Fly|Ride"] = 42.21, ["Neon"] = 7.88, ["Neon|Fly"] = 141.38, ["Neon|Ride"] = 28.41, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 39.03, ["Mega|Fly"] = 45.92, ["Mega|Ride"] = 56.98, ["Mega|Fly|Ride"] = 141.38}},
    ["rbxassetid://15930472964"] = {name = "Gila Monster", prices = {["default"] = 2.1, ["Ride"] = 17.22, ["Fly|Ride"] = 5165.35, ["Neon"] = 22.74, ["Neon|Ride"] = 70.7, ["Mega"] = 138.66, ["Mega|Ride"] = 437.07}},
    ["rbxassetid://5721843144"] = {name = "Dilophosaurus", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 13.1, ["Fly|Ride"] = 49.61, ["Neon"] = 13.91, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 84.41, ["Mega"] = 157.5, ["Mega|Ride"] = 141.38, ["Mega|Fly|Ride"] = 163.53}},
    ["rbxassetid://109520235810036"] = {name = "Mini Schnauzer", prices = {["default"] = 65.63, ["Ride"] = 118.12, ["Fly|Ride"] = 394.02, ["Neon"] = 171.55, ["Neon|Fly|Ride"] = 313.69, ["Mega"] = 970.55, ["Mega|Ride"] = 656.25, ["Mega|Fly|Ride"] = 852.77}},
    ["rbxassetid://3181728229"] = {name = "Snow Cat", prices = {["default"] = 2.05, ["Fly"] = 23.6, ["Ride"] = 9.19, ["Fly|Ride"] = 46.44, ["Neon"] = 2.1, ["Neon|Fly"] = 15.84, ["Neon|Ride"] = 12.86, ["Neon|Fly|Ride"] = 48.54, ["Mega"] = 10.81, ["Mega|Ride"] = 36.58, ["Mega|Fly|Ride"] = 78.75}},
    ["rbxassetid://4506925747"] = {name = "Wolf", prices = {["default"] = 10.5, ["Fly"] = 35.57, ["Ride"] = 24.05, ["Fly|Ride"] = 72.16, ["Neon"] = 27.57, ["Neon|Fly"] = 59.07, ["Neon|Ride"] = 42.21, ["Neon|Fly|Ride"] = 105, ["Mega"] = 249.38, ["Mega|Ride"] = 248.97, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://5862774473"] = {name = "Albino Bat", prices = {["default"] = 7.88, ["Fly"] = 33.29, ["Ride"] = 24.28, ["Fly|Ride"] = 55.05, ["Neon"] = 49.61, ["Neon|Ride"] = 45.36, ["Neon|Fly|Ride"] = 101.07, ["Mega"] = 383.27, ["Mega|Ride"] = 386.12, ["Mega|Fly|Ride"] = 347.82}},
    ["rbxassetid://14978701751"] = {name = "Scarecrow", prices = {["default"] = 2.1, ["Fly"] = 140.38, ["Ride"] = 39.38, ["Neon"] = 7.88, ["Neon|Ride"] = 66.48, ["Mega"] = 275.63, ["Mega|Ride"] = 183.04}},
    ["rbxassetid://10235589000"] = {name = "Corgi", prices = {["default"] = 2.05, ["Fly"] = 22.98, ["Ride"] = 12.71, ["Fly|Ride"] = 39.35, ["Neon"] = 2.1, ["Neon|Fly"] = 60.9, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 56.98, ["Mega"] = 28.88, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://103710623311342"] = {name = "Ghost Chick", prices = {["default"] = 2.1, ["Ride"] = 18.38, ["Fly|Ride"] = 93.01, ["Neon"] = 11.63, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 211.01, ["Mega"] = 65.63, ["Mega|Fly"] = 735, ["Mega|Ride"] = 141.38, ["Mega|Fly|Ride"] = 235.5}},
    ["rbxassetid://4440866423"] = {name = "Cow", prices = {["default"] = 945, ["Ride"] = 984.38, ["Fly|Ride"] = 1029, ["Neon"] = 3061.33, ["Neon|Ride"] = 2858.88, ["Neon|Fly|Ride"] = 2205, ["Mega|Fly|Ride"] = 7395.94}},
    ["rbxassetid://15093139154"] = {name = "Slime", prices = {["default"] = 58.95, ["Ride"] = 63.04, ["Fly|Ride"] = 229.99, ["Neon"] = 250.69, ["Neon|Ride"] = 229.53, ["Neon|Fly|Ride"] = 306.43, ["Mega"] = 1125.63, ["Mega|Ride"] = 1264.88, ["Mega|Fly|Ride"] = 1082.82}},
    ["rbxassetid://82170828935980"] = {name = "Dracula Fish", prices = {["default"] = 2.1, ["Fly"] = 62.98, ["Ride"] = 70.7, ["Neon"] = 5.25, ["Neon|Ride"] = 74.01, ["Neon|Fly|Ride"] = 315, ["Mega"] = 32.72, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 422}},
    ["rbxassetid://11109302289"] = {name = "Zombie Wolf", prices = {["default"] = 26.21, ["Ride"] = 36.75, ["Fly|Ride"] = 262.5, ["Neon"] = 127.35, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 153.8, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 2022.05, ["Mega|Ride"] = 784.88, ["Mega|Fly|Ride"] = 701.6}},
    ["rbxassetid://15369729071"] = {name = "Nutcracker Squirrel", prices = {["default"] = 3.93, ["Ride"] = 28.49, ["Fly|Ride"] = 70.7, ["Neon"] = 59.07, ["Neon|Ride"] = 49.34, ["Neon|Fly|Ride"] = 153.8, ["Mega"] = 225.78, ["Mega|Ride"] = 288.75, ["Mega|Fly|Ride"] = 337.59}},
    ["rbxassetid://9800792849"] = {name = "Goat", prices = {["default"] = 246.79, ["Fly"] = 918.25, ["Ride"] = 255.94, ["Fly|Ride"] = 301.88, ["Neon|Ride"] = 590.63, ["Neon|Fly|Ride"] = 1159.39, ["Mega|Fly|Ride"] = 4003.13}},
    ["rbxassetid://12509687499"] = {name = "Banded Palm Civet", prices = {["default"] = 2.1, ["Fly"] = 102.38, ["Ride"] = 31.66, ["Fly|Ride"] = 202.64, ["Neon"] = 6.57, ["Neon|Ride"] = 42.21, ["Neon|Fly|Ride"] = 141.38, ["Mega"] = 168.8, ["Mega|Fly"] = 281.69, ["Mega|Ride"] = 153.78}},
    ["rbxassetid://10381386150"] = {name = "Rhino Beetle", prices = {["default"] = 2.1, ["Neon"] = 10.5, ["Neon|Ride"] = 141.38, ["Mega|Ride"] = 333.38}},
    ["rbxassetid://130734656883878"] = {name = "Merry Mistletroll", prices = {["default"] = 22.32, ["Ride"] = 39.38, ["Neon"] = 96.02, ["Neon|Ride"] = 190.32, ["Neon|Fly|Ride"] = 422, ["Mega"] = 702.72, ["Mega|Ride"] = 579.48, ["Mega|Fly|Ride"] = 683.51}},
    ["rbxassetid://15923337068"] = {name = "Oryx", prices = {["default"] = 2.1, ["Ride"] = 41.16, ["Neon"] = 20.06, ["Neon|Ride"] = 45.92, ["Mega"] = 225.78, ["Mega|Ride"] = 459, ["Mega|Fly|Ride"] = 344.98}},
    ["rbxassetid://6245080365"] = {name = "Ox", prices = {["default"] = 2.05, ["Fly"] = 15.84, ["Ride"] = 11.82, ["Fly|Ride"] = 32.81, ["Neon"] = 2.1, ["Neon|Fly"] = 30.56, ["Neon|Ride"] = 13.12, ["Neon|Fly|Ride"] = 35.88, ["Mega"] = 36.75, ["Mega|Fly"] = 55.13, ["Mega|Ride"] = 40.69, ["Mega|Fly|Ride"] = 89.25}},
    ["rbxassetid://13810870050"] = {name = "African Wild Dog", prices = {["default"] = 5379.13, ["Ride"] = 4830, ["Fly|Ride"] = 4665.94, ["Neon"] = 17582.61, ["Neon|Fly|Ride"] = 17718.75, ["Mega|Fly|Ride"] = 78767.78}},
    ["rbxassetid://12596400214"] = {name = "Goldfish", prices = {["default"] = 12.68, ["Ride"] = 56.44, ["Neon"] = 88.72, ["Mega"] = 236.25, ["Mega|Ride"] = 183.58, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://4736656915"] = {name = "Australian Kelpie", prices = {["default"] = 2.05, ["Fly"] = 23.63, ["Ride"] = 17.07, ["Fly|Ride"] = 40.69, ["Neon"] = 11.8, ["Neon|Fly"] = 45.92, ["Neon|Ride"] = 26.35, ["Neon|Fly|Ride"] = 88.83, ["Mega"] = 139.27, ["Mega|Ride"] = 98.22, ["Mega|Fly|Ride"] = 208.69}},
    ["rbxassetid://3743711305"] = {name = "Crocodile", prices = {["default"] = 357, ["Fly"] = 536.07, ["Ride"] = 432, ["Fly|Ride"] = 437.07, ["Neon"] = 3281.25, ["Neon|Ride"] = 1376.6, ["Neon|Fly|Ride"] = 1252.53, ["Mega|Fly|Ride"] = 5503.32}},
    ["rbxassetid://74373220330198"] = {name = "Officer Gibbon", prices = {["default"] = 2.63, ["Ride"] = 52.5, ["Fly|Ride"] = 52.5, ["Neon"] = 20.98, ["Neon|Ride"] = 291.38, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 129.94, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://18508184138"] = {name = "Peregrine Falcon", prices = {["default"] = 3.81, ["Ride"] = 28.17, ["Neon"] = 32.82, ["Neon|Ride"] = 139.27, ["Neon|Fly|Ride"] = 14066.52, ["Mega"] = 286.13, ["Mega|Ride"] = 360.94, ["Mega|Fly|Ride"] = 1147.5}},
    ["rbxassetid://92389214029179"] = {name = "Kaijunior", prices = {["default"] = 2.05, ["Ride"] = 42.21, ["Neon"] = 6.57, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 105.51, ["Mega"] = 42.21, ["Mega|Fly"] = 117.11, ["Mega|Ride"] = 76.59, ["Mega|Fly|Ride"] = 196.01}},
    ["rbxassetid://3409443986"] = {name = "Flamingo", prices = {["default"] = 587.35, ["Fly"] = 1557.3, ["Ride"] = 664.13, ["Fly|Ride"] = 630, ["Neon|Fly|Ride"] = 2205, ["Mega|Fly|Ride"] = 8751.75}},
    ["rbxassetid://126933432685319"] = {name = "Cattuccino", prices = {["default"] = 3.93, ["Fly"] = 14.44, ["Ride"] = 63.32, ["Neon"] = 24.28, ["Neon|Ride"] = 90.57, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 103.68, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://11631390464"] = {name = "Ermine", prices = {["default"] = 6.57, ["Fly"] = 236.25, ["Ride"] = 62.95, ["Fly|Ride"] = 65.63, ["Neon"] = 27.57, ["Neon|Ride"] = 66.49, ["Neon|Fly|Ride"] = 121.42, ["Mega"] = 198.19, ["Mega|Ride"] = 194.25, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://4708551221"] = {name = "Emu", prices = {["default"] = 2.05, ["Fly"] = 26.25, ["Ride"] = 17.22, ["Fly|Ride"] = 31.01, ["Neon"] = 11.46, ["Neon|Fly"] = 56.98, ["Neon|Ride"] = 20.43, ["Neon|Fly|Ride"] = 77.44, ["Mega"] = 118.13, ["Mega|Fly"] = 225.78, ["Mega|Ride"] = 130.4, ["Mega|Fly|Ride"] = 176.71}},
    ["rbxassetid://16088266364"] = {name = "Burning Bunny", prices = {["default"] = 13.13, ["Fly"] = 99.18, ["Ride"] = 28.49, ["Fly|Ride"] = 99.18, ["Neon"] = 42.52, ["Neon|Fly"] = 352.35, ["Neon|Ride"] = 211.01, ["Neon|Fly|Ride"] = 525, ["Mega"] = 391.13, ["Mega|Ride"] = 420.93, ["Mega|Fly|Ride"] = 526.32}},
    ["rbxassetid://80832101513100"] = {name = "2026 Birthday Butterfly", prices = {["default"] = 2.1, ["Fly|Ride"] = 262.5, ["Neon"] = 2.1, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 315.45, ["Mega"] = 16.32, ["Mega|Ride"] = 73.45, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://14639007389"] = {name = "Caterpillar", prices = {["default"] = 387.18, ["Ride"] = 406.88, ["Fly|Ride"] = 459.38, ["Neon"] = 2966.25, ["Neon|Fly|Ride"] = 1606.62, ["Mega|Ride"] = 8950.38, ["Mega|Fly|Ride"] = 7350}},
    ["rbxassetid://82920146813845"] = {name = "Little Lamb", prices = {["default"] = 2.1, ["Ride"] = 54.87, ["Neon"] = 7.87, ["Neon|Ride"] = 51.19, ["Neon|Fly|Ride"] = 126.6, ["Mega"] = 44.63, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 270.38}},
    ["rbxassetid://96424154406922"] = {name = "Crimson Cape", prices = {["default"] = 2.05, ["Ride"] = 18.36, ["Neon"] = 2.05, ["Neon|Fly"] = 112.9, ["Neon|Ride"] = 45.92, ["Mega"] = 28.88, ["Mega|Ride"] = 153.78, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://109008428989602"] = {name = "Pangolin", prices = {["default"] = 2.05, ["Ride"] = 22.31, ["Neon"] = 2.1, ["Neon|Ride"] = 59.05, ["Mega"] = 28.49, ["Mega|Fly"] = 104.46, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 233.16}},
    ["rbxassetid://16722909218"] = {name = "Floral Eggy", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Fly|Ride"] = 105.51, ["Neon"] = 13.13, ["Mega"] = 126.6, ["Mega|Ride"] = 121.33}},
    ["rbxassetid://76735046136809"] = {name = "Frostbite Cub", prices = {["default"] = 18.35, ["Ride"] = 51.19, ["Fly|Ride"] = 64.32, ["Neon"] = 78.75, ["Neon|Ride"] = 84.93, ["Neon|Fly|Ride"] = 356.58, ["Mega"] = 551.25, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://15684947715"] = {name = "Quokka", prices = {["default"] = 13.83, ["Ride"] = 153.83, ["Fly|Ride"] = 276.94, ["Neon"] = 78.75, ["Neon|Ride"] = 126.62, ["Neon|Fly|Ride"] = 191.02, ["Mega"] = 301.88, ["Mega|Ride"] = 338.52, ["Mega|Fly|Ride"] = 422}},
    ["rbxassetid://5721843001"] = {name = "Deinonychus", prices = {["default"] = 2.05, ["Fly"] = 28.49, ["Ride"] = 11.82, ["Fly|Ride"] = 31.11, ["Neon"] = 19.52, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 84.93, ["Mega"] = 140.44, ["Mega|Ride"] = 211.01, ["Mega|Fly|Ride"] = 207.38}},
    ["rbxassetid://16999461770"] = {name = "Inmate Capuchin Monkey", prices = {["default"] = 6.57, ["Neon"] = 156.19, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 190.32, ["Mega|Fly|Ride"] = 344.26}},
    ["rbxassetid://119664699815373"] = {name = "Frozen Penguin", prices = {["default"] = 2.05, ["Fly"] = 196.88, ["Ride"] = 15.79, ["Fly|Ride"] = 362.25, ["Neon"] = 3.93, ["Neon|Ride"] = 65.63, ["Mega"] = 45.49, ["Mega|Ride"] = 129.68, ["Mega|Fly|Ride"] = 422}},
    ["rbxassetid://5067924307"] = {name = "Business Monkey", prices = {["default"] = 15.42, ["Fly"] = 72.19, ["Ride"] = 17.36, ["Fly|Ride"] = 39.38, ["Neon"] = 100.23, ["Neon|Ride"] = 99.18, ["Neon|Fly|Ride"] = 181.47, ["Mega"] = 1050, ["Mega|Ride"] = 612.76, ["Mega|Fly|Ride"] = 464.4}},
    ["rbxassetid://126192643157832"] = {name = "Manta Ray", prices = {["default"] = 28.6, ["Fly"] = 874.13, ["Ride"] = 66.93, ["Neon"] = 134.16, ["Mega"] = 396.67, ["Mega|Fly|Ride"] = 655.59}},
    ["rbxassetid://4440866911"] = {name = "Silly Duck", prices = {["default"] = 32.8, ["Fly"] = 118.13, ["Ride"] = 67.38, ["Fly|Ride"] = 126, ["Neon"] = 238.47, ["Neon|Fly"] = 311.21, ["Neon|Ride"] = 289.7, ["Neon|Fly|Ride"] = 383.18, ["Mega|Ride"] = 1730.1, ["Mega|Fly|Ride"] = 1302.03}},
    ["rbxassetid://110544962124445"] = {name = "Cake Friend", prices = {["default"] = 45.47, ["Fly"] = 141.38, ["Ride"] = 99.99, ["Fly|Ride"] = 211.01, ["Neon"] = 161.14, ["Neon|Ride"] = 231.04, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 532.12, ["Mega|Ride"] = 546.53, ["Mega|Fly|Ride"] = 564.38}},
    ["rbxassetid://16127157068"] = {name = "Rice Cake Rabbit", prices = {["default"] = 20.41, ["Ride"] = 39.04, ["Neon"] = 137.16, ["Neon|Ride"] = 252, ["Mega"] = 1050, ["Mega|Ride"] = 563.36, ["Mega|Fly|Ride"] = 618.21}},
    ["rbxassetid://7734900613"] = {name = "Halloween Evil Dachshund", prices = {["default"] = 3.94, ["Fly"] = 55.11, ["Ride"] = 29.85, ["Fly|Ride"] = 73.39, ["Neon"] = 52.5, ["Neon|Fly"] = 420, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 142.44, ["Mega"] = 395.92, ["Mega|Ride"] = 345.19, ["Mega|Fly|Ride"] = 434.64}},
    ["rbxassetid://9664282145"] = {name = "Robot", prices = {["default"] = 2.05, ["Fly"] = 11.82, ["Ride"] = 12.68, ["Fly|Ride"] = 42, ["Neon"] = 2.05, ["Neon|Ride"] = 39.08, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 27.57, ["Mega|Fly"] = 141.38, ["Mega|Ride"] = 45.91, ["Mega|Fly|Ride"] = 132.95}},
    ["rbxassetid://3261465791"] = {name = "Pink Egg", prices = {["default"] = 1443.75}},
    ["rbxassetid://126725051633301"] = {name = "Headless Horse", prices = {["default"] = 20.83, ["Ride"] = 42.21, ["Fly|Ride"] = 84.41, ["Neon"] = 78.02, ["Neon|Ride"] = 83.35, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 422, ["Mega|Ride"] = 383.27, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://88554799028713"] = {name = "Sneak Weasel", prices = {["default"] = 2.05, ["Ride"] = 28.91, ["Neon"] = 2.63, ["Neon|Ride"] = 111.84, ["Neon|Fly|Ride"] = 292.57, ["Mega"] = 15.75, ["Mega|Ride"] = 90.83, ["Mega|Fly|Ride"] = 291.38}},
    ["rbxassetid://14639008203"] = {name = "English Sheepdog", prices = {["default"] = 15.74, ["Ride"] = 47.25, ["Fly|Ride"] = 158.53, ["Neon"] = 103.4, ["Neon|Fly"] = 157.5, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 449.42, ["Mega"] = 630.87, ["Mega|Ride"] = 539.44, ["Mega|Fly|Ride"] = 668.52}},
    ["rbxassetid://133131190079833"] = {name = "Oakee", prices = {["default"] = 2.1, ["Neon"] = 2.28, ["Mega"] = 18.38}},
    ["rbxassetid://79856043024325"] = {name = "Chestnut Glyptodon", prices = {["default"] = 2.1, ["Neon"] = 2.05, ["Mega"] = 18.38, ["Mega|Ride"] = 104.44, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://12720028898"] = {name = "Hare", prices = {["default"] = 98.43, ["Ride"] = 137.76, ["Fly|Ride"] = 211.01, ["Neon"] = 515.82, ["Neon|Ride"] = 564.38, ["Neon|Fly|Ride"] = 660.34, ["Mega"] = 2040.26, ["Mega|Ride"] = 2004.39, ["Mega|Fly|Ride"] = 1903.13}},
    ["rbxassetid://16897788024"] = {name = "Capuchin Monkey", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 16.53, ["Fly|Ride"] = 153.83, ["Neon"] = 3.93, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 126.6, ["Mega"] = 107.63, ["Mega|Ride"] = 55.13, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://121639546210522"] = {name = "Amber Butterfly", prices = {["default"] = 2.1, ["Fly"] = 21.33, ["Fly|Ride"] = 86.63, ["Neon"] = 4.24, ["Neon|Ride"] = 28.49, ["Neon|Fly|Ride"] = 105.51, ["Mega"] = 22.92, ["Mega|Ride"] = 116.7, ["Mega|Fly|Ride"] = 166.69}},
    ["rbxassetid://79005166120532"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 31.01, ["Neon"] = 2.1, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 24.28, ["Mega"] = 24.44, ["Mega|Ride"] = 74.65, ["Mega|Fly|Ride"] = 225.78}},
    ["rbxassetid://138741319376538"] = {name = "Tarantula", prices = {["default"] = 2.05, ["Fly"] = 196.88, ["Ride"] = 76.8, ["Neon"] = 2.97, ["Neon|Ride"] = 65.63, ["Mega"] = 35.44, ["Mega|Ride"] = 64.39, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://133558151150234"] = {name = "Black Widow", prices = {["default"] = 26.25, ["Ride"] = 45.94, ["Fly|Ride"] = 126.6, ["Neon"] = 137.62, ["Neon|Ride"] = 253.2, ["Neon|Fly|Ride"] = 631.92, ["Mega|Ride"] = 977.82, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://122945704087152"] = {name = "Chilling Spider", prices = {["default"] = 2.05, ["Ride"] = 26.25, ["Neon"] = 16.7, ["Neon|Ride"] = 71.55, ["Mega"] = 196.88, ["Mega|Ride"] = 261.19}},
    ["rbxassetid://1373237029"] = {name = "Big Head Potion", prices = {["default"] = 2.05}},
    ["rbxassetid://2657668946"] = {name = "Cure All Potion", prices = {["default"] = 2.05}},
    ["rbxassetid://1373237971"] = {name = "Grow Potion", prices = {["default"] = 2.05}},
    ["rbxassetid://4315743582"] = {name = "Honey Badger", prices = {["default"] = 349.13, ["Ride"] = 360.94, ["Fly|Ride"] = 560.18, ["Neon"] = 1312.5, ["Neon|Ride"] = 1337.67, ["Neon|Fly|Ride"] = 1405.69, ["Mega|Fly|Ride"] = 3726.19}},
    ["rbxassetid://1373208271"] = {name = "Hyperspeed Potion", prices = {["default"] = 2.05}},
    ["rbxassetid://4047157976"] = {name = "Fly Potion", prices = {["default"] = 66.94}},
    ["rbxassetid://3342628435"] = {name = "Ride Potion", prices = {["default"] = 37.93}},
    ["rbxassetid://1509389697"] = {name = "Adopt Me Boy Scooter", prices = {["default"] = 32.82}},
    ["rbxassetid://1509384540"] = {name = "Adopt Me Girl Scooter", prices = {["default"] = 40.16}},
    ["rbxassetid://1256627798"] = {name = "Adopt Me Snowboard 1", prices = {["default"] = 526.32}},
    ["rbxassetid://1256627585"] = {name = "Adopt Me Snowboard 2", prices = {["default"] = 131.25}},
    ["rbxassetid://2782643682"] = {name = "Axel", prices = {["default"] = 9.17}},
    ["rbxassetid://3009779146"] = {name = "Banana Car", prices = {["default"] = 3.93}},
    ["rbxassetid://1306904296"] = {name = "Bathtub", prices = {["default"] = 219.19}},
    ["rbxassetid://1307341557"] = {name = "Bethink Skateboard", prices = {["default"] = 26.25}},
    ["rbxassetid://908269395"] = {name = "Bike", prices = {["default"] = 2.05}},
    ["rbxassetid://1509319125"] = {name = "Black Scooter", prices = {["default"] = 40.69}},
    ["rbxassetid://1306898658"] = {name = "Black Skateboard", prices = {["default"] = 3.94}},
    ["rbxassetid://1256625297"] = {name = "Black Snowboard", prices = {["default"] = 5.61}},
    ["rbxassetid://1266478264"] = {name = "Blue Neon Snowboard", prices = {["default"] = 195.57}},
    ["rbxassetid://4800244517"] = {name = "Blue Rider", prices = {["default"] = 2.05}},
    ["rbxassetid://1509318734"] = {name = "Blue Scooter", prices = {["default"] = 6.2}},
    ["rbxassetid://1306898360"] = {name = "Blue Skateboard", prices = {["default"] = 7.85}},
    ["rbxassetid://1256625905"] = {name = "Blue Snowboard", prices = {["default"] = 4.66}},
    ["rbxassetid://7165481985"] = {name = "Bubble Car", prices = {["default"] = 4.92}},
    ["rbxassetid://12115176522"] = {name = "Toxic Barrel", prices = {["default"] = 6.55}},
    ["rbxassetid://2657667116"] = {name = "Bunny Carriage", prices = {["default"] = 566.99}},
    ["rbxassetid://6475610034"] = {name = "Butterfly Roller Skates", prices = {["default"] = 2.05}},
    ["rbxassetid://3206264167"] = {name = "Camper Van", prices = {["default"] = 2.1}},
    ["rbxassetid://2758237053"] = {name = "Car", prices = {["default"] = 2.1}},
    ["rbxassetid://14465252948"] = {name = "Super Jetpack", prices = {["default"] = 710.32}},
    ["rbxassetid://4754697599"] = {name = "Choo Choo Train", prices = {["default"] = 6.57}},
    ["rbxassetid://2408035766"] = {name = "Cloud", prices = {["default"] = 1179.92}},
    ["rbxassetid://5057099424"] = {name = "Clown Car", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099515"] = {name = "Clown Unicycle", prices = {["default"] = 2.05}},
    ["rbxassetid://2860616529"] = {name = "Convertible", prices = {["default"] = 85.74}},
    ["rbxassetid://4470750671"] = {name = "Cookie Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8203695278"] = {name = "Snowmobile", prices = {["default"] = 5.81}},
    ["rbxassetid://8243269978"] = {name = "Zamboni", prices = {["default"] = 2.1}},
    ["rbxassetid://1509385561"] = {name = "Cupcake Scooter", prices = {["default"] = 31.5}},
    ["rbxassetid://4822522305"] = {name = "Daisy Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8517689681"] = {name = "Landsailer", prices = {["default"] = 2.1}},
    ["rbxassetid://8566306089"] = {name = "Trireme", prices = {["default"] = 2.1}},
    ["rbxassetid://6504033614"] = {name = "Dino Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://1307341942"] = {name = "Doge Skateboard", prices = {["default"] = 26.25}},
    ["rbxassetid://3486906742"] = {name = "Dogmobile", prices = {["default"] = 39.38}},
    ["rbxassetid://2880427418"] = {name = "Donut Cycle", prices = {["default"] = 13.05}},
    ["rbxassetid://3486907843"] = {name = "Donut Unicycle", prices = {["default"] = 2.05}},
    ["rbxassetid://2782643731"] = {name = "Douglas", prices = {["default"] = 8.97}},
    ["rbxassetid://1509391407"] = {name = "Duck Scooter", prices = {["default"] = 208.95}},
    ["rbxassetid://9291032374"] = {name = "Egg Delivery Machine", prices = {["default"] = 3.93}},
    ["rbxassetid://1509377123"] = {name = "Emoji Scooter", prices = {["default"] = 99.18}},
    ["rbxassetid://9973767611"] = {name = "Harvest Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://9973768669"] = {name = "Tractor", prices = {["default"] = 3.52}},
    ["rbxassetid://1307341332"] = {name = "Fidget Skateboard", prices = {["default"] = 30.19}},
    ["rbxassetid://1306904101"] = {name = "Fissy Skateboard", prices = {["default"] = 42}},
    ["rbxassetid://4823285384"] = {name = "Flower Wagon", prices = {["default"] = 3.93}},
    ["rbxassetid://7475653998"] = {name = "Fossil Paw Helicopter", prices = {["default"] = 2.1}},
    ["rbxassetid://9406027381"] = {name = "Starter Bike", prices = {["default"] = 2.05}},
    ["rbxassetid://6475609765"] = {name = "Futuristic Unicycle", prices = {["default"] = 2.05}},
    ["rbxassetid://2466291832"] = {name = "Ghost Vehicle", prices = {["default"] = 1795.5}},
    ["rbxassetid://10905638416"] = {name = "Ancient Unicycle", prices = {["default"] = 2.05}},
    ["rbxassetid://8978760422"] = {name = "Bat Face Roller Skates", prices = {["default"] = 2.05}},
    ["rbxassetid://10919870588"] = {name = "Dapper Friend Carrier", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760559"] = {name = "Dirt Bike Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10905207734"] = {name = "Soapy Skates", prices = {["default"] = 2.05}},
    ["rbxassetid://9037078630"] = {name = "Horse And Carriage", prices = {["default"] = 280.41}},
    ["rbxassetid://10913434990"] = {name = "Unstable Triangle Car", prices = {["default"] = 7.69}},
    ["rbxassetid://8979306571"] = {name = "Wizard Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1512770654"] = {name = "Glass Scooter", prices = {["default"] = 5.91}},
    ["rbxassetid://1306903971"] = {name = "Glass Skateboard", prices = {["default"] = 15.54}},
    ["rbxassetid://1256627375"] = {name = "Glass Snowboard", prices = {["default"] = 99.18}},
    ["rbxassetid://1064481531"] = {name = "GoKart", prices = {["default"] = 143.07}},
    ["rbxassetid://1509326491"] = {name = "Gold Scooter", prices = {["default"] = 9.19}},
    ["rbxassetid://1306902802"] = {name = "Gold Skateboard", prices = {["default"] = 15.74}},
    ["rbxassetid://1265129435"] = {name = "Gold Snowboard", prices = {["default"] = 702.59}},
    ["rbxassetid://12519249137"] = {name = "Bumper Car", prices = {["default"] = 2.1}},
    ["rbxassetid://12519249424"] = {name = "Circus Ball Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265134428"] = {name = "Green Neon Snowboard", prices = {["default"] = 157.5}},
    ["rbxassetid://7839195952"] = {name = "Halloween Black Ponycycle", prices = {["default"] = 10.5}},
    ["rbxassetid://11119263404"] = {name = "Headless Horseman's Biplane", prices = {["default"] = 3.94}},
    ["rbxassetid://10920073281"] = {name = "Throwing Knife Target", prices = {["default"] = 2.1}},
    ["rbxassetid://10920073157"] = {name = "Shadow Rider", prices = {["default"] = 24.94}},
    ["rbxassetid://11125166616"] = {name = "Unicorn Zombie Ponycycle", prices = {["default"] = 4.87}},
    ["rbxassetid://2848331544"] = {name = "Heart Hoverboard", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670919"] = {name = "Horse Cycle", prices = {["default"] = 156.19}},
    ["rbxassetid://3163531592"] = {name = "Traveling House", prices = {["default"] = 19.69}},
    ["rbxassetid://4382798606"] = {name = "Hoverboard", prices = {["default"] = 7.87}},
    ["rbxassetid://6475613264"] = {name = "Hovercar", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807001"] = {name = "Human Bubble", prices = {["default"] = 2.05}},
    ["rbxassetid://4588192578"] = {name = "Ice Cream Truck", prices = {["default"] = 10.5}},
    ["rbxassetid://4470749585"] = {name = "Ice Queen Sleigh", prices = {["default"] = 2.1}},
    ["rbxassetid://1509333762"] = {name = "Ice Scooter", prices = {["default"] = 6.57}},
    ["rbxassetid://6504033516"] = {name = "Imagination Box", prices = {["default"] = 2.1}},
    ["rbxassetid://10619155042"] = {name = "Street Racer", prices = {["default"] = 15.74}},
    ["rbxassetid://2749267159"] = {name = "Limo", prices = {["default"] = 2.05}},
    ["rbxassetid://8665606953"] = {name = "Dragon Train", prices = {["default"] = 87.94}},
    ["rbxassetid://11758583286"] = {name = "Crescent Moon Car", prices = {["default"] = 399}},
    ["rbxassetid://6276452323"] = {name = "Lunar Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://7165482478"] = {name = "Magical Girl Car", prices = {["default"] = 6.56}},
    ["rbxassetid://7368045552"] = {name = "Magical Princess Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1306902978"] = {name = "Melon Skateboard", prices = {["default"] = 70.38}},
    ["rbxassetid://3009779540"] = {name = "Monocycle", prices = {["default"] = 45.93}},
    ["rbxassetid://1512742703"] = {name = "Mono-Moped", prices = {["default"] = 64.32}},
    ["rbxassetid://2758236960"] = {name = "Moped", prices = {["default"] = 23.63}},
    ["rbxassetid://2758237011"] = {name = "Motorcycle", prices = {["default"] = 2.05}},
    ["rbxassetid://3206264226"] = {name = "Muscle Car", prices = {["default"] = 2.05}},
    ["rbxassetid://1509342852"] = {name = "Neon Black Scooter", prices = {["default"] = 19895.86}},
    ["rbxassetid://1306911569"] = {name = "Neon Black Skateboard", prices = {["default"] = 74.82}},
    ["rbxassetid://1509338320"] = {name = "Neon Blue Scooter", prices = {["default"] = 40.3}},
    ["rbxassetid://1306907175"] = {name = "Neon Blue Skateboard", prices = {["default"] = 44.63}},
    ["rbxassetid://1509342200"] = {name = "Neon Green Scooter", prices = {["default"] = 38.07}},
    ["rbxassetid://1306907671"] = {name = "Neon Green Skateboard", prices = {["default"] = 118.13}},
    ["rbxassetid://1509338451"] = {name = "Neon Orange Scooter", prices = {["default"] = 62.99}},
    ["rbxassetid://1306907450"] = {name = "Neon Orange Skateboard", prices = {["default"] = 56.98}},
    ["rbxassetid://1509339156"] = {name = "Neon Pink Scooter", prices = {["default"] = 61.56}},
    ["rbxassetid://1306911771"] = {name = "Neon Pink Skateboard", prices = {["default"] = 65.58}},
    ["rbxassetid://1509341495"] = {name = "Neon Red Scooter", prices = {["default"] = 44.63}},
    ["rbxassetid://1306907886"] = {name = "Neon Red Skateboard", prices = {["default"] = 66.89}},
    ["rbxassetid://1256625563"] = {name = "Orange Neon Snowboard", prices = {["default"] = 63.25}},
    ["rbxassetid://1509340494"] = {name = "Neon White Scooter", prices = {["default"] = 78.75}},
    ["rbxassetid://1309919907"] = {name = "Neon White Skateboard", prices = {["default"] = 47.73}},
    ["rbxassetid://2860616613"] = {name = "Offroader", prices = {["default"] = 2.1}},
    ["rbxassetid://1265130049"] = {name = "Pink Neon Snowboard", prices = {["default"] = 271.69}},
    ["rbxassetid://1509329807"] = {name = "Pink Scooter", prices = {["default"] = 5.25}},
    ["rbxassetid://1306898507"] = {name = "Pink Skateboard", prices = {["default"] = 6.45}},
    ["rbxassetid://4361545125"] = {name = "Pizza Unicycle", prices = {["default"] = 2.05}},
    ["rbxassetid://7368040075"] = {name = "Plant Powered Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9837424665"] = {name = "Rainbow Trail Magic Carpet", prices = {["default"] = 2.05}},
    ["rbxassetid://2854601262"] = {name = "Prince Carriage", prices = {["default"] = 3.93}},
    ["rbxassetid://2854601314"] = {name = "Princess Carriage", prices = {["default"] = 28.86}},
    ["rbxassetid://4115248893"] = {name = "Pumpkin Carriage", prices = {["default"] = 38.93}},
    ["rbxassetid://7475654312"] = {name = "Racing Monoplane", prices = {["default"] = 2.1}},
    ["rbxassetid://10967874847"] = {name = "Galleon", prices = {["default"] = 2.63}},
    ["rbxassetid://10967808228"] = {name = "Old Sail Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992442"] = {name = "RGB Monster Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992324"] = {name = "RGB UFO", prices = {["default"] = 3.82}},
    ["rbxassetid://5882026006"] = {name = "Ribcage Carriage", prices = {["default"] = 7.81}},
    ["rbxassetid://1265128894"] = {name = "Roblox Snowboard", prices = {["default"] = 843.96}},
    ["rbxassetid://4797807111"] = {name = "Rocket Racer", prices = {["default"] = 2.05}},
    ["rbxassetid://7368052482"] = {name = "Rocket Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://1257419042"] = {name = "Rocket Sled", prices = {["default"] = 839.99}},
    ["rbxassetid://4564588042"] = {name = "Roller Skates", prices = {["default"] = 2.05}},
    ["rbxassetid://2854601162"] = {name = "Royal Carriage", prices = {["default"] = 3.93}},
    ["rbxassetid://13741294258"] = {name = "Giant Cheetah Mount", prices = {["default"] = 721.88}},
    ["rbxassetid://4470749525"] = {name = "Santa's Sleigh", prices = {["default"] = 16.9}},
    ["rbxassetid://4470749209"] = {name = "Sled", prices = {["default"] = 2.05}},
    ["rbxassetid://9342853829"] = {name = "Snow Plow", prices = {["default"] = 2.1}},
    ["rbxassetid://9343367876"] = {name = "Tundra Exploration Machine", prices = {["default"] = 2.1}},
    ["rbxassetid://1265142495"] = {name = "Snow Snowboard", prices = {["default"] = 183.75}},
    ["rbxassetid://7165482648"] = {name = "Speedboat", prices = {["default"] = 2.1}},
    ["rbxassetid://12719600101"] = {name = "Daisymobile", prices = {["default"] = 26.25}},
    ["rbxassetid://12792507038"] = {name = "Flower Truck", prices = {["default"] = 112.87}},
    ["rbxassetid://12996592162"] = {name = "Lavender Teapot Carriage", prices = {["default"] = 25.35}},
    ["rbxassetid://12917527253"] = {name = "Rabbit Helicopter", prices = {["default"] = 24.41}},
    ["rbxassetid://12996592079"] = {name = "Rose Petal Carriage", prices = {["default"] = 56.44}},
    ["rbxassetid://12996592010"] = {name = "Royal Crown Carriage", prices = {["default"] = 13.13}},
    ["rbxassetid://6504033423"] = {name = "Squirrel Car", prices = {["default"] = 2.1}},
    ["rbxassetid://6798176757"] = {name = "Standard Roller Skates", prices = {["default"] = 2.05}},
    ["rbxassetid://6797010981"] = {name = "Standard Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10224002323"] = {name = "Emperor's Chariot", prices = {["default"] = 4.87}},
    ["rbxassetid://10202931873"] = {name = "Orchid Racer", prices = {["default"] = 2.05}},
    ["rbxassetid://10202932215"] = {name = "Hovercraft", prices = {["default"] = 2.05}},
    ["rbxassetid://10224209770"] = {name = "Planetary Core Car", prices = {["default"] = 2.1}},
    ["rbxassetid://10203332627"] = {name = "Medieval Wagon", prices = {["default"] = 4.59}},
    ["rbxassetid://13607580379"] = {name = "Beach Buggy", prices = {["default"] = 4.12}},
    ["rbxassetid://13683681091"] = {name = "Beachgoer", prices = {["default"] = 7.84}},
    ["rbxassetid://13683679951"] = {name = "Crabby Cruiser", prices = {["default"] = 1575}},
    ["rbxassetid://3579315827"] = {name = "Surfboard", prices = {["default"] = 2.1}},
    ["rbxassetid://3186425945"] = {name = "SUV", prices = {["default"] = 2.1}},
    ["rbxassetid://1614139188"] = {name = "Multi-Bike", prices = {["default"] = 2.05}},
    ["rbxassetid://8727492188"] = {name = "Black Cab", prices = {["default"] = 4.24}},
    ["rbxassetid://8727477150"] = {name = "Yellow Taxi Cab", prices = {["default"] = 3.94}},
    ["rbxassetid://2783002443"] = {name = "Tiffany", prices = {["default"] = 11.82}},
    ["rbxassetid://3206264796"] = {name = "Tiny Convertible", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671636"] = {name = "Unicorn Cycle", prices = {["default"] = 261.71}},
    ["rbxassetid://3142180107"] = {name = "Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231299"] = {name = "Bicycle", prices = {["default"] = 2.05}},
    ["rbxassetid://9108506670"] = {name = "Family Car", prices = {["default"] = 2.1}},
    ["rbxassetid://8925104785"] = {name = "Gyrocopter", prices = {["default"] = 18.38}},
    ["rbxassetid://8859231666"] = {name = "Classic Helicopter", prices = {["default"] = 2.1}},
    ["rbxassetid://8860682054"] = {name = "Classic Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231811"] = {name = "Motorbike", prices = {["default"] = 2.05}},
    ["rbxassetid://9108506795"] = {name = "Off-Road Car", prices = {["default"] = 2.05}},
    ["rbxassetid://9108506884"] = {name = "Open Top Speeder", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231943"] = {name = "Classic Airplane", prices = {["default"] = 2.1}},
    ["rbxassetid://9108507006"] = {name = "Sports Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8859232022"] = {name = "Tandem Bicycle", prices = {["default"] = 2.05}},
    ["rbxassetid://1265135075"] = {name = "White Neon Snowboard", prices = {["default"] = 484.31}},
    ["rbxassetid://1509328859"] = {name = "White Scooter", prices = {["default"] = 7.87}},
    ["rbxassetid://1306898856"] = {name = "White Skateboard", prices = {["default"] = 6.57}},
    ["rbxassetid://1256624956"] = {name = "White Snowboard", prices = {["default"] = 6.55}},
    ["rbxassetid://7165482807"] = {name = "Wing Trunk Car", prices = {["default"] = 10.5}},
    ["rbxassetid://8080952782"] = {name = "Festive Deliveries Present Truck", prices = {["default"] = 27.57}},
    ["rbxassetid://8190703270"] = {name = "Festive Deliveries Sleigh", prices = {["default"] = 7.88}},
    ["rbxassetid://7975097837"] = {name = "Festive Ice Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://8190703329"] = {name = "Toy Rescue Helicopter", prices = {["default"] = 8.7}},
    ["rbxassetid://11697121962"] = {name = "Candy Snowmobile", prices = {["default"] = 6.3}},
    ["rbxassetid://11574949668"] = {name = "Giant Snowball", prices = {["default"] = 13.1}},
    ["rbxassetid://11764928443"] = {name = "Gingerbread Sleigh", prices = {["default"] = 86.1}},
    ["rbxassetid://11706055135"] = {name = "Husky Sled", prices = {["default"] = 18.38}},
    ["rbxassetid://11466900358"] = {name = "Icebreaker Ship", prices = {["default"] = 2.1}},
    ["rbxassetid://11768005537"] = {name = "Ice Plane", prices = {["default"] = 10.49}},
    ["rbxassetid://11706157454"] = {name = "Snowblower Toboggan", prices = {["default"] = 5.02}},
    ["rbxassetid://11582939967"] = {name = "Strawberry Shortcake Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://11582928541"] = {name = "Strawberry Shortcake Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807321"] = {name = "Witch's Caravan", prices = {["default"] = 2.05}},
    ["rbxassetid://1509321524"] = {name = "Wood Scooter", prices = {["default"] = 6.57}},
    ["rbxassetid://1306899055"] = {name = "Wood Skateboard", prices = {["default"] = 9.19}},
    ["rbxassetid://4361544852"] = {name = "Airplane Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4797806115"] = {name = "Angelic Propeller", prices = {["default"] = 2.05}},
    ["rbxassetid://2657671618"] = {name = "Anna Rattle", prices = {["default"] = 3.93}},
    ["rbxassetid://4712355837"] = {name = "Astro Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4115251996"] = {name = "Axe Rattle", prices = {["default"] = 4.46}},
    ["rbxassetid://2657667102"] = {name = "Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779116"] = {name = "Balloons", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779170"] = {name = "Banana Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779233"] = {name = "Banana Pogo", prices = {["default"] = 2.05}},
    ["rbxassetid://4115248143"] = {name = "Banjo", prices = {["default"] = 3.84}},
    ["rbxassetid://4470749845"] = {name = "Bauble Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468615"] = {name = "Briefcase Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907018"] = {name = "Bubblegum Machine Rattle", prices = {["default"] = 2.05}},
    ["rbxassetid://3082046064"] = {name = "Bunny Plush", prices = {["default"] = 3.89}},
    ["rbxassetid://4470749083"] = {name = "Candle", prices = {["default"] = 2.05}},
    ["rbxassetid://6710107927"] = {name = "Candy Cannon", prices = {["default"] = 6888.74}},
    ["rbxassetid://3082046250"] = {name = "Carrot Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035756"] = {name = "Cat Plush", prices = {["default"] = 8.23}},
    ["rbxassetid://3009779289"] = {name = "Caticorn Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://3082047003"] = {name = "Chick Plush", prices = {["default"] = 5.02}},
    ["rbxassetid://3082046215"] = {name = "Chocolate Bunny Balloon", prices = {["default"] = 5.24}},
    ["rbxassetid://1257271764"] = {name = "Christmas Cat Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://1257273388"] = {name = "Christmas Doge Rattle", prices = {["default"] = 20.71}},
    ["rbxassetid://4470749153"] = {name = "Cookie Dough Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://10979219546"] = {name = "Cotton Candy Stand", prices = {["default"] = 7.17}},
    ["rbxassetid://4115248463"] = {name = "Creepy Balloon", prices = {["default"] = 10.57}},
    ["rbxassetid://2408035767"] = {name = "Croc Plush", prices = {["default"] = 2.56}},
    ["rbxassetid://4115248599"] = {name = "Crossbow Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468734"] = {name = "Cymbal Ingredient", prices = {["default"] = 2.05}},
    ["rbxassetid://4822522594"] = {name = "Dandelion Propeller", prices = {["default"] = 7.87}},
    ["rbxassetid://4797806584"] = {name = "Didgeridoo", prices = {["default"] = 2.05}},
    ["rbxassetid://3009779323"] = {name = "Donut Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3454109877"] = {name = "Donut Throw Toy", prices = {["default"] = 39.37}},
    ["rbxassetid://3486907555"] = {name = "Dragon Balloon", prices = {["default"] = 2.05}},
    ["rbxassetid://3009779349"] = {name = "Duck Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://1555803323"] = {name = "Egg Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051109"] = {name = "Elephant Plush", prices = {["default"] = 6.57}},
    ["rbxassetid://4470750254"] = {name = "Elf Plush", prices = {["default"] = 5.25}},
    ["rbxassetid://2657668953"] = {name = "Elf Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://5882028408"] = {name = "Eyeball Rattle", prices = {["default"] = 2.05}},
    ["rbxassetid://2408035763"] = {name = "Fancy Balloon", prices = {["default"] = 2.63}},
    ["rbxassetid://2408052395"] = {name = "Fancy Umbrella", prices = {["default"] = 3.45}},
    ["rbxassetid://3009779377"] = {name = "Flower Rattle", prices = {["default"] = 2.05}},
    ["rbxassetid://2466291815"] = {name = "Flying Broomstick", prices = {["default"] = 4430.74}},
    ["rbxassetid://3454109803"] = {name = "Football Throw Toy", prices = {["default"] = 8.45}},
    ["rbxassetid://7368042855"] = {name = "Galaxy Propeller", prices = {["default"] = 2.05}},
    ["rbxassetid://4470749638"] = {name = "Gift Throw Toy", prices = {["default"] = 2.05}},
    ["rbxassetid://1310513344"] = {name = "Glider", prices = {["default"] = 55.31}},
    ["rbxassetid://6936627177"] = {name = "Golden Maned Unicorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3142180004"] = {name = "Grappling Hook", prices = {["default"] = 2.63}},
    ["rbxassetid://3486907282"] = {name = "Griffin Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://1419098937"] = {name = "Heart Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://1419099271"] = {name = "Heart Plushie", prices = {["default"] = 3.91}},
    ["rbxassetid://2848331436"] = {name = "Heart Rattle", prices = {["default"] = 79.13}},
    ["rbxassetid://2657670910"] = {name = "Horse Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://3818347838"] = {name = "Hotdog Stand", prices = {["default"] = 2.1}},
    ["rbxassetid://1555807694"] = {name = "Hugging Egg", prices = {["default"] = 91.87}},
    ["rbxassetid://4470749277"] = {name = "Ice Club Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779419"] = {name = "Ice Cream Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4361546643"] = {name = "Ice Cream Rattle", prices = {["default"] = 2.05}},
    ["rbxassetid://4470749342"] = {name = "Ice Pick Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052390"] = {name = "Inflatable Sword", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051119"] = {name = "Jackhammer", prices = {["default"] = 105}},
    ["rbxassetid://3486908136"] = {name = "Kangaroo Pogo", prices = {["default"] = 2.55}},
    ["rbxassetid://4822522509"] = {name = "Lavender Bundle", prices = {["default"] = 3.93}},
    ["rbxassetid://3523677453"] = {name = "Lemonade Stand", prices = {["default"] = 5.25}},
    ["rbxassetid://6475613071"] = {name = "Lime Slice Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051107"] = {name = "Llama Plush", prices = {["default"] = 5.2}},
    ["rbxassetid://4661940658"] = {name = "Magic House Door", prices = {["default"] = 19.46}},
    ["rbxassetid://3009779472"] = {name = "Marsh Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779496"] = {name = "Marsh Plush", prices = {["default"] = 3.24}},
    ["rbxassetid://5057099190"] = {name = "Monkey Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099046"] = {name = "Monkey Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670913"] = {name = "Noob Balloon", prices = {["default"] = 2.63}},
    ["rbxassetid://3009779607"] = {name = "Octopus Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749788"] = {name = "Ornament Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670921"] = {name = "Phoenix Plush", prices = {["default"] = 15.84}},
    ["rbxassetid://7368034465"] = {name = "Pink Cat Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544972"] = {name = "Plunger Grappling Hook", prices = {["default"] = 2.05}},
    ["rbxassetid://2408051114"] = {name = "Puppy Plush", prices = {["default"] = 2.45}},
    ["rbxassetid://3082046011"] = {name = "Rabbit Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055079"] = {name = "Rainbow Wand", prices = {["default"] = 3.81}},
    ["rbxassetid://4470749750"] = {name = "Reindeer Leash", prices = {["default"] = 3.34}},
    ["rbxassetid://3009779583"] = {name = "Rocket Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749474"] = {name = "Santa Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750189"] = {name = "Santa Rattle", prices = {["default"] = 2.2}},
    ["rbxassetid://5061468835"] = {name = "Scroll Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://6475612857"] = {name = "Shuttle Pogo", prices = {["default"] = 2.05}},
    ["rbxassetid://5882028350"] = {name = "Skull Drum", prices = {["default"] = 2.61}},
    ["rbxassetid://4470749413"] = {name = "Sleigh Bells Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://6059308940"] = {name = "Snowball Launcher", prices = {["default"] = 2.05}},
    ["rbxassetid://2657671626"] = {name = "Snowman Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749691"] = {name = "Snowman Rattle", prices = {["default"] = 2.05}},
    ["rbxassetid://4470750120"] = {name = "Sock Chew Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052387"] = {name = "Squid Plush", prices = {["default"] = 3.94}},
    ["rbxassetid://5061468930"] = {name = "Staff Ingredient", prices = {["default"] = 24.92}},
    ["rbxassetid://6768659222"] = {name = "Standard Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055085"] = {name = "Starpower Wand", prices = {["default"] = 2.59}},
    ["rbxassetid://3009779638"] = {name = "Telescope Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4710374217"] = {name = "Tennis Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4464390422"] = {name = "Turkey Plush", prices = {["default"] = 2.05}},
    ["rbxassetid://3977264097"] = {name = "Unicorn Leash", prices = {["default"] = 7.87}},
    ["rbxassetid://3570154347"] = {name = "Unicorn Plush", prices = {["default"] = 192.76}},
    ["rbxassetid://2408055086"] = {name = "Wooden Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4155284126"] = {name = "Zombie Buffalo Plush", prices = {["default"] = 23.63}},
    ["rbxassetid://4880426741"] = {name = "Adventurer's Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426585"] = {name = "Adventurer's Sword", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048254"] = {name = "Amber Earrings", prices = {["default"] = 2.05}},
    ["rbxassetid://4849973461"] = {name = "Angel Wings", prices = {["default"] = 1044.1}},
    ["rbxassetid://6380734633"] = {name = "Antenna", prices = {["default"] = 2.1}},
    ["rbxassetid://4849972567"] = {name = "Aviators", prices = {["default"] = 2.05}},
    ["rbxassetid://4849973554"] = {name = "Bat Wings", prices = {["default"] = 9.7}},
    ["rbxassetid://6380843886"] = {name = "Bee Hive", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734557"] = {name = "Bee Wings", prices = {["default"] = 3.93}},
    ["rbxassetid://4849973352"] = {name = "Beret", prices = {["default"] = 2.05}},
    ["rbxassetid://5881347869"] = {name = "Bewitched Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://5415514537"] = {name = "Black 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415514707"] = {name = "Black Boots", prices = {["default"] = 37.99}},
    ["rbxassetid://5415514845"] = {name = "Black Cozy Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515017"] = {name = "Black Designer Backpack", prices = {["default"] = 5.25}},
    ["rbxassetid://4849975075"] = {name = "Black Fedora", prices = {["default"] = 2.05}},
    ["rbxassetid://5415515284"] = {name = "Black Hightops", prices = {["default"] = 28.39}},
    ["rbxassetid://5415515507"] = {name = "Black Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426690"] = {name = "Black Scarf", prices = {["default"] = 3.83}},
    ["rbxassetid://5415515653"] = {name = "Black Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5444594385"] = {name = "Blue Butterfly Wings", prices = {["default"] = 10.06}},
    ["rbxassetid://4849980085"] = {name = "Blue Cat Ear Headphones", prices = {["default"] = 15.15}},
    ["rbxassetid://5415515800"] = {name = "Blue Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048365"] = {name = "Bone Wings", prices = {["default"] = 2.05}},
    ["rbxassetid://4880426624"] = {name = "Briefcase", prices = {["default"] = 2.05}},
    ["rbxassetid://6706595341"] = {name = "Bunny Ear Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975457"] = {name = "Buttoned Ushanka", prices = {["default"] = 3.08}},
    ["rbxassetid://4849978837"] = {name = "Buzz Off! Skateboard", prices = {["default"] = 2.1}},
    ["rbxassetid://5415516304"] = {name = "Cassette", prices = {["default"] = 5.87}},
    ["rbxassetid://4849975557"] = {name = "Chef Hat", prices = {["default"] = 23.63}},
    ["rbxassetid://6380734302"] = {name = "Cherry Earrings", prices = {["default"] = 7.77}},
    ["rbxassetid://6706591422"] = {name = "Chick Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://6706592723"] = {name = "Chick Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975633"] = {name = "Chicken Hat", prices = {["default"] = 15.75}},
    ["rbxassetid://4849972658"] = {name = "Clout Goggles", prices = {["default"] = 3.09}},
    ["rbxassetid://4849975702"] = {name = "Conductor Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4936545219"] = {name = "Cutlass", prices = {["default"] = 3.82}},
    ["rbxassetid://4849972740"] = {name = "Cyborg Shades", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037745"] = {name = "Daisy Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7601648534"] = {name = "Eco Blue Reusable Bottle Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542826699"] = {name = "Eco Blue Solar Panel Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810947"] = {name = "Eco Brown Branch Headphones", prices = {["default"] = 3.02}},
    ["rbxassetid://7542815049"] = {name = "Eco Brown Hiking Backpack", prices = {["default"] = 12.95}},
    ["rbxassetid://7542816175"] = {name = "Eco Green Leaf Afro", prices = {["default"] = 2.1}},
    ["rbxassetid://7542816369"] = {name = "Eco Green Leaf Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810810"] = {name = "Eco Orange Leaf Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542820583"] = {name = "Eco Orange Maple Cape", prices = {["default"] = 2.71}},
    ["rbxassetid://7542810709"] = {name = "Eco Orange Maple Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542817978"] = {name = "Eco Orange Maple Leaf Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://7542823324"] = {name = "Eco Orange Pumpkin Eyepatch", prices = {["default"] = 14.38}},
    ["rbxassetid://7542824283"] = {name = "Eco Orange Pumpkin Pie Wings", prices = {["default"] = 20.9}},
    ["rbxassetid://7542813412"] = {name = "Eco Red Cranberry Branch Wings", prices = {["default"] = 4.51}},
    ["rbxassetid://7542821672"] = {name = "Eco Red Mushroom Hood", prices = {["default"] = 6.8}},
    ["rbxassetid://6706593596"] = {name = "Egg Barrette", prices = {["default"] = 2.1}},
    ["rbxassetid://6706594347"] = {name = "Egg Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4850383048"] = {name = "Elf Hat", prices = {["default"] = 68.55}},
    ["rbxassetid://4849976006"] = {name = "Explorer Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495463"] = {name = "Eyepatch", prices = {["default"] = 2.63}},
    ["rbxassetid://6060998776"] = {name = "Festive Tree Hat", prices = {["default"] = 3.93}},
    ["rbxassetid://4853278462"] = {name = "Firey Aura", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979365"] = {name = "First Aid Bag", prices = {["default"] = 2.1}},
    ["rbxassetid://6437127230"] = {name = "Flower Collar", prices = {["default"] = 3.05}},
    ["rbxassetid://6380734218"] = {name = "Flower Crown", prices = {["default"] = 6.56}},
    ["rbxassetid://5415517076"] = {name = "Flowery Hair Bow", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048455"] = {name = "Forgotten Flower", prices = {["default"] = 2.05}},
    ["rbxassetid://6380734014"] = {name = "Froggy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://6060998635"] = {name = "Fur Boots", prices = {["default"] = 15.84}},
    ["rbxassetid://5415517473"] = {name = "Gold Chain", prices = {["default"] = 67.08}},
    ["rbxassetid://5415517604"] = {name = "Gold Circle Glasses", prices = {["default"] = 6.9}},
    ["rbxassetid://5415517745"] = {name = "Gold Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979471"] = {name = "Golden Headset", prices = {["default"] = 2.05}},
    ["rbxassetid://6380730894"] = {name = "Goth Shoes", prices = {["default"] = 91.91}},
    ["rbxassetid://4849976420"] = {name = "Green Lotus", prices = {["default"] = 14.44}},
    ["rbxassetid://7368039312"] = {name = "Growing Flower Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4489907389"] = {name = "Halo", prices = {["default"] = 1102.49}},
    ["rbxassetid://5444594659"] = {name = "Handheld", prices = {["default"] = 4.66}},
    ["rbxassetid://4849976512"] = {name = "Head Chef", prices = {["default"] = 181.13}},
    ["rbxassetid://5067924536"] = {name = "Head Tie", prices = {["default"] = 3.39}},
    ["rbxassetid://6404037642"] = {name = "Headband", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979572"] = {name = "Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521592"] = {name = "Hoop Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991420"] = {name = "Ice Crown", prices = {["default"] = 2.05}},
    ["rbxassetid://6060991330"] = {name = "Ice Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991245"] = {name = "Ice Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973617"] = {name = "Jade Moth Wings", prices = {["default"] = 6.12}},
    ["rbxassetid://4849979214"] = {name = "Jeff's Nametag", prices = {["default"] = 31.48}},
    ["rbxassetid://5415517859"] = {name = "Jetpack", prices = {["default"] = 2.1}},
    ["rbxassetid://5067924626"] = {name = "Kitsune Mask", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973992"] = {name = "Lavender Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730364"] = {name = "Leaf Wings", prices = {["default"] = 3.91}},
    ["rbxassetid://6380730271"] = {name = "Leprechaun Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278902"] = {name = "Luggage", prices = {["default"] = 2.1}},
    ["rbxassetid://5067924890"] = {name = "Monkey King Crown", prices = {["default"] = 35.06}},
    ["rbxassetid://4849977086"] = {name = "Monocle", prices = {["default"] = 2.63}},
    ["rbxassetid://4849979887"] = {name = "Moon Tome", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976759"] = {name = "Morion", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048545"] = {name = "Nautilus Shell Necklace", prices = {["default"] = 2.05}},
    ["rbxassetid://4849976912"] = {name = "Ninja Headband", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037449"] = {name = "Orange Backpack", prices = {["default"] = 2.3}},
    ["rbxassetid://6380727237"] = {name = "Orange Glasses", prices = {["default"] = 2.05}},
    ["rbxassetid://4849977244"] = {name = "Party Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://5415523249"] = {name = "Pearl Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727177"] = {name = "Picnic Basket", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518324"] = {name = "Pink 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518474"] = {name = "Pink Boots", prices = {["default"] = 6.56}},
    ["rbxassetid://5444594884"] = {name = "Pink Butterfly Wings", prices = {["default"] = 3.94}},
    ["rbxassetid://4849979637"] = {name = "Pink Cat Ear Headphones", prices = {["default"] = 41.82}},
    ["rbxassetid://5415518613"] = {name = "Pink Designer Backpack", prices = {["default"] = 2.63}},
    ["rbxassetid://4849972826"] = {name = "Pink Heart Glasses", prices = {["default"] = 46.29}},
    ["rbxassetid://5457768184"] = {name = "Pink Hightops", prices = {["default"] = 2.05}},
    ["rbxassetid://5415518811"] = {name = "Pink Instant Camera", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977427"] = {name = "Pink Lotus", prices = {["default"] = 2.1}},
    ["rbxassetid://5415520296"] = {name = "Pink Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977514"] = {name = "Pirate Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://5444711861"] = {name = "Platinum Tiara", prices = {["default"] = 9.19}},
    ["rbxassetid://4849977607"] = {name = "Propeller Hat", prices = {["default"] = 87.05}},
    ["rbxassetid://4849972928"] = {name = "Purple Heart Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727007"] = {name = "Purple Masquerade Mask", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977695"] = {name = "Purple Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037362"] = {name = "Rain Boots", prices = {["default"] = 40.05}},
    ["rbxassetid://5415520831"] = {name = "Rain Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://7498079214"] = {name = "RB Battles Trophy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977830"] = {name = "Red Beanie", prices = {["default"] = 2.1}},
    ["rbxassetid://6380847814"] = {name = "Red Masquerade Mask", prices = {["default"] = 3.83}},
    ["rbxassetid://5415520972"] = {name = "Red Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521183"] = {name = "Red Sneakers", prices = {["default"] = 2.05}},
    ["rbxassetid://4849973276"] = {name = "Reindeer Antlers", prices = {["default"] = 2.63}},
    ["rbxassetid://4933495361"] = {name = "Respectful Mustache", prices = {["default"] = 43.41}},
    ["rbxassetid://8151013513"] = {name = "RGB Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978102"] = {name = "Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495425"] = {name = "Ruff", prices = {["default"] = 9.19}},
    ["rbxassetid://4849978200"] = {name = "Sailor Cap", prices = {["default"] = 90.75}},
    ["rbxassetid://4850382817"] = {name = "Santa Hat", prices = {["default"] = 275.94}},
    ["rbxassetid://5881348094"] = {name = "Scythe", prices = {["default"] = 2.05}},
    ["rbxassetid://4853278537"] = {name = "Shadow Aura", prices = {["default"] = 27.57}},
    ["rbxassetid://4849980009"] = {name = "Shadow Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973681"] = {name = "Shadow Wings", prices = {["default"] = 108.55}},
    ["rbxassetid://4849972466"] = {name = "Shark Fin", prices = {["default"] = 3.4}},
    ["rbxassetid://4849973100"] = {name = "Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521379"] = {name = "Silver Chain", prices = {["default"] = 2.63}},
    ["rbxassetid://4849974099"] = {name = "Skeleton Shell", prices = {["default"] = 2.1}},
    ["rbxassetid://4849974434"] = {name = "Spike Collar", prices = {["default"] = 13.12}},
    ["rbxassetid://6380723429"] = {name = "Strawberry Hat", prices = {["default"] = 94.22}},
    ["rbxassetid://4849975162"] = {name = "Sun Tome", prices = {["default"] = 9.02}},
    ["rbxassetid://4849976090"] = {name = "Sushi Skateboard", prices = {["default"] = 13.13}},
    ["rbxassetid://4849976985"] = {name = "Turtle Shell", prices = {["default"] = 4.2}},
    ["rbxassetid://4849978035"] = {name = "Watermelon Backpack", prices = {["default"] = 4.33}},
    ["rbxassetid://5415522308"] = {name = "White Designer Backpack", prices = {["default"] = 6.23}},
    ["rbxassetid://5415522533"] = {name = "White Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979019"] = {name = "Windup Key", prices = {["default"] = 10.91}},
    ["rbxassetid://4849977314"] = {name = "Witch Hat", prices = {["default"] = 6.57}},
    ["rbxassetid://4849978608"] = {name = "Wizard Hat", prices = {["default"] = 2.63}},
    ["rbxassetid://5415522859"] = {name = "Yellow Designer Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://5415522973"] = {name = "Yellow Instant Camera", prices = {["default"] = 3.94}},
    ["rbxassetid://5415523115"] = {name = "Yellow Sneakers", prices = {["default"] = 2.05}},
    ["rbxassetid://2761277758"] = {name = "Airplane Stroller", prices = {["default"] = 30.98}},
    ["rbxassetid://2657667120"] = {name = "Baby Basket Stroller", prices = {["default"] = 39.9}},
    ["rbxassetid://2761277454"] = {name = "Balloon Stroller", prices = {["default"] = 9.18}},
    ["rbxassetid://3009779202"] = {name = "Banana Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046286"] = {name = "Bunny Stroller", prices = {["default"] = 35.64}},
    ["rbxassetid://3009779260"] = {name = "Cannon Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3269748269"] = {name = "Car Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6475616233"] = {name = "Catapult Stroller", prices = {["default"] = 2.05}},
    ["rbxassetid://4115248341"] = {name = "Cauldron Stroller", prices = {["default"] = 3.93}},
    ["rbxassetid://2408051111"] = {name = "Cradle Stroller", prices = {["default"] = 43.32}},
    ["rbxassetid://4361544460"] = {name = "Crate Stroller", prices = {["default"] = 2.05}},
    ["rbxassetid://3486905775"] = {name = "Dog House Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1408016951"] = {name = "Double Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1406692267"] = {name = "Droplet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277656"] = {name = "Duck Stroller", prices = {["default"] = 41.4}},
    ["rbxassetid://3082046174"] = {name = "Easter Egg Stroller", prices = {["default"] = 28.67}},
    ["rbxassetid://2761277703"] = {name = "Egg Stroller", prices = {["default"] = 1515.94}},
    ["rbxassetid://4822522123"] = {name = "Flower Stroller", prices = {["default"] = 9.19}},
    ["rbxassetid://3009779395"] = {name = "French Fries Stroller", prices = {["default"] = 4.87}},
    ["rbxassetid://3082046130"] = {name = "Half Egg Stroller", prices = {["default"] = 19.5}},
    ["rbxassetid://3486906113"] = {name = "Hatched Egg Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2848462165"] = {name = "Heart Stroller", prices = {["default"] = 383.38}},
    ["rbxassetid://6475613319"] = {name = "High Heel Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6967530077"] = {name = "Hover Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670917"] = {name = "Ice Cream Stroller", prices = {["default"] = 18.38}},
    ["rbxassetid://3486906383"] = {name = "Kangaroo Stroller", prices = {["default"] = 4.97}},
    ["rbxassetid://7368046225"] = {name = "Lunar Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936630605"] = {name = "Magic Carpet Stroller", prices = {["default"] = 2.05}},
    ["rbxassetid://6936629525"] = {name = "Magic Moon Stroller", prices = {["default"] = 2.05}},
    ["rbxassetid://6309085791"] = {name = "Palanquin Stroller", prices = {["default"] = 2.05}},
    ["rbxassetid://6936631399"] = {name = "Pelican Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670918"] = {name = "Pizza Stroller", prices = {["default"] = 9.19}},
    ["rbxassetid://3009779443"] = {name = "Popsicle Stroller", prices = {["default"] = 4.87}},
    ["rbxassetid://6936628317"] = {name = "Princess Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://5882036757"] = {name = "Pumpkin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052388"] = {name = "Quad Stroller", prices = {["default"] = 217.88}},
    ["rbxassetid://2408035750"] = {name = "Race Car Stroller", prices = {["default"] = 59.07}},
    ["rbxassetid://6710108407"] = {name = "Rainbow Stroller", prices = {["default"] = 44.86}},
    ["rbxassetid://4470748252"] = {name = "Reindeer Stroller", prices = {["default"] = 6.56}},
    ["rbxassetid://8526099597"] = {name = "RGB Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2981204560"] = {name = "Rocket Ship Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://13986982302"] = {name = "Shopping Cart Stroller", prices = {["default"] = 2.05}},
    ["rbxassetid://6936628967"] = {name = "Teacup Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2982964426"] = {name = "Throne Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671637"] = {name = "Trike Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544584"] = {name = "Triple Stroller", prices = {["default"] = 2.05}},
    ["rbxassetid://2761277803"] = {name = "Unicorn Stroller", prices = {["default"] = 52.75}},
    ["rbxassetid://2466291803"] = {name = "Vampire Stroller", prices = {["default"] = 112.18}},
    ["rbxassetid://3066606234"] = {name = "Wheelbarrow Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://113061955717247"] = {name = "Admin Abuse Box", prices = {["default"] = 2.05}},
    ["rbxassetid://5888839551"] = {name = "Bat Box", prices = {["default"] = 49.81}},
    ["rbxassetid://4510471983"] = {name = "Golden Gift", prices = {["default"] = 1050}},
    ["rbxassetid://5057100696"] = {name = "Monkey Box", prices = {["default"] = 157.5}},
    ["rbxassetid://6240246974"] = {name = "Ox Box", prices = {["default"] = 10.45}},
    ["rbxassetid://4621220017"] = {name = "Rat Box", prices = {["default"] = 703.65}},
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