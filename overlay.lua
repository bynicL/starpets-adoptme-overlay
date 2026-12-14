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
    ["rbxassetid://137637490639925"] = {name = "Royal Mistletroll", prices = {["default"] = 590.63, ["Fly"] = 847.33, ["Ride"] = 706.47, ["Fly|Ride"] = 682.5, ["Neon|Ride"] = 2117.82, ["Neon|Fly|Ride"] = 2014.06, ["Mega|Fly|Ride"] = 7373.51}},
    ["rbxassetid://140355753768438"] = {name = "Moonbeam Peacock", prices = {["default"] = 346.5, ["Fly"] = 544.79, ["Ride"] = 400.32, ["Fly|Ride"] = 432.15, ["Neon|Ride"] = 2231.25, ["Neon|Fly|Ride"] = 1865.74}},
    ["rbxassetid://18117855573"] = {name = "Balloon Unicorn", prices = {["default"] = 6152.49, ["Ride"] = 5841.28, ["Fly|Ride"] = 4751.25, ["Neon|Fly|Ride"] = 21374, ["Mega|Fly|Ride"] = 63802.96}},
    ["rbxassetid://75782719698946"] = {name = "Red Dutch Guinea Pig", prices = {["default"] = 92.35, ["Ride"] = 137.7, ["Fly|Ride"] = 262.5, ["Neon"] = 609.45, ["Neon|Ride"] = 486.94, ["Neon|Fly|Ride"] = 525, ["Mega|Ride"] = 3240.79, ["Mega|Fly|Ride"] = 3240.79}},
    ["rbxassetid://5067924142"] = {name = "Albino Monkey", prices = {["default"] = 496.12, ["Fly"] = 664.11, ["Ride"] = 522.38, ["Fly|Ride"] = 523.69, ["Neon|Fly"] = 1722.84, ["Neon|Ride"] = 2058.39, ["Neon|Fly|Ride"] = 1404.38, ["Mega|Fly|Ride"] = 6238.88}},
    ["rbxassetid://108312620331321"] = {name = "Villain Gibbon", prices = {["default"] = 7.54, ["Fly"] = 84.74, ["Ride"] = 25.25, ["Fly|Ride"] = 82.69, ["Neon"] = 41.32, ["Neon|Ride"] = 104.85, ["Neon|Fly|Ride"] = 283.95, ["Mega"] = 208.69, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 465.94}},
    ["rbxassetid://17255958862"] = {name = "Alicorn", prices = {["default"] = 2.1, ["Fly"] = 23.61, ["Ride"] = 19.69, ["Fly|Ride"] = 63.13, ["Neon"] = 21.2, ["Neon|Fly"] = 108.38, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 114.19, ["Mega"] = 111.57, ["Mega|Ride"] = 142.51, ["Mega|Fly|Ride"] = 224.44}},
    ["rbxassetid://90170598608675"] = {name = "Moonbeam Butterfly", prices = {["default"] = 73.5, ["Fly"] = 105, ["Ride"] = 139.82, ["Fly|Ride"] = 141.94, ["Neon"] = 544.69, ["Neon|Fly"] = 847.14, ["Neon|Ride"] = 357.93, ["Neon|Fly|Ride"] = 622.13, ["Mega"] = 1914.1, ["Mega|Ride"] = 1914.1, ["Mega|Fly|Ride"] = 2126.78}},
    ["rbxassetid://7126722445"] = {name = "Goldhorn", prices = {["default"] = 28.88, ["Fly"] = 35.44, ["Ride"] = 44.5, ["Fly|Ride"] = 99.58, ["Neon"] = 203.44, ["Neon|Ride"] = 156.19, ["Neon|Fly|Ride"] = 191.58, ["Mega"] = 2100, ["Mega|Ride"] = 2730, ["Mega|Fly|Ride"] = 708.75}},
    ["rbxassetid://13186021971"] = {name = "Cuddly Candle", prices = {["default"] = 18.15, ["Fly"] = 31.5, ["Ride"] = 31.35, ["Fly|Ride"] = 49.8, ["Neon"] = 121.83, ["Neon|Ride"] = 130.27, ["Neon|Fly|Ride"] = 183.75, ["Mega|Ride"] = 686.96, ["Mega|Fly|Ride"] = 694.46}},
    ["rbxassetid://14146196672"] = {name = "Gargoyle", prices = {["default"] = 31.5, ["Fly"] = 138.76, ["Ride"] = 42.5, ["Fly|Ride"] = 126.06, ["Neon"] = 223.76, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 142.51, ["Mega"] = 864.61, ["Mega|Ride"] = 897.51, ["Mega|Fly|Ride"] = 780.94}},
    ["rbxassetid://129762233626342"] = {name = "Royal Moon Egg", prices = {["default"] = 58.3}},
    ["rbxassetid://89693546199400"] = {name = "Cupid Dragon", prices = {["default"] = 382.24, ["Fly"] = 494.58, ["Ride"] = 336.74, ["Fly|Ride"] = 420, ["Neon|Fly|Ride"] = 1360.9, ["Mega|Fly|Ride"] = 4009.69}},
    ["rbxassetid://8665606875"] = {name = "Dancing Dragon", prices = {["default"] = 104.97, ["Fly"] = 117.58, ["Ride"] = 89.25, ["Fly|Ride"] = 131.5, ["Neon"] = 1412.93, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 408.19, ["Mega|Fly|Ride"] = 1900.27}},
    ["rbxassetid://110411427278536"] = {name = "Huntsman Robin", prices = {["default"] = 2.1, ["Ride"] = 78.75, ["Neon"] = 13.79, ["Neon|Ride"] = 74.45, ["Mega"] = 90.57, ["Mega|Ride"] = 127.62, ["Mega|Fly|Ride"] = 254.79}},
    ["rbxassetid://10925517718"] = {name = "Lava Dragon", prices = {["default"] = 131.25, ["Fly"] = 148.28, ["Ride"] = 122.17, ["Fly|Ride"] = 138.9, ["Neon"] = 615.87, ["Neon|Ride"] = 521.01, ["Neon|Fly|Ride"] = 393.75, ["Mega|Fly|Ride"] = 1967.43}},
    ["rbxassetid://4797806482"] = {name = "Diamond Griffin", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 17.57, ["Fly|Ride"] = 39.38, ["Neon"] = 25.44, ["Neon|Fly"] = 105.91, ["Neon|Ride"] = 31.14, ["Neon|Fly|Ride"] = 105, ["Mega"] = 111.57, ["Mega|Ride"] = 283.95, ["Mega|Fly|Ride"] = 231.5}},
    ["rbxassetid://122648024705835"] = {name = "Scarebear", prices = {["default"] = 23.16, ["Fly"] = 65.63, ["Ride"] = 39.9, ["Fly|Ride"] = 107.63, ["Neon"] = 118.13, ["Neon|Ride"] = 136.5, ["Neon|Fly|Ride"] = 232.32, ["Mega"] = 760.05, ["Mega|Ride"] = 616.27, ["Mega|Fly|Ride"] = 567.87}},
    ["rbxassetid://13104102169"] = {name = "Danger Egg", prices = {["default"] = 45.91}},
    ["rbxassetid://133163961974577"] = {name = "2D Doggy", prices = {["default"] = 63.57, ["Ride"] = 103.82, ["Neon"] = 282.8, ["Neon|Ride"] = 419.34, ["Mega"] = 1986.42, ["Mega|Fly|Ride"] = 1274.44}},
    ["rbxassetid://126071806166898"] = {name = "Evil Chick", prices = {["default"] = 8.33, ["Fly"] = 42.38, ["Ride"] = 26.22, ["Fly|Ride"] = 139.82, ["Neon"] = 61.69, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 69.57, ["Neon|Fly|Ride"] = 225.45, ["Mega"] = 1665.27, ["Mega|Ride"] = 283.95, ["Mega|Fly|Ride"] = 606.14}},
    ["rbxassetid://5721843247"] = {name = "Dodo", prices = {["default"] = 37.08, ["Fly"] = 70.97, ["Ride"] = 39.38, ["Fly|Ride"] = 76.13, ["Neon"] = 157.87, ["Neon|Fly"] = 184.26, ["Neon|Ride"] = 137.16, ["Neon|Fly|Ride"] = 231, ["Mega"] = 1681.32, ["Mega|Fly|Ride"] = 678.57}},
    ["rbxassetid://119640582603552"] = {name = "Violet Butterfly", prices = {["default"] = 45.82, ["Fly"] = 59.07, ["Ride"] = 65.63, ["Fly|Ride"] = 154.55, ["Neon"] = 202.99, ["Neon|Ride"] = 282.75, ["Neon|Fly|Ride"] = 299.25, ["Mega"] = 1930.59, ["Mega|Ride"] = 1252.69, ["Mega|Fly|Ride"] = 1418.57}},
    ["rbxassetid://16088264958"] = {name = "Volcanic Rhino", prices = {["default"] = 26.62, ["Ride"] = 31.49, ["Fly|Ride"] = 120.1, ["Neon"] = 104.99, ["Neon|Ride"] = 142.51, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 709.29, ["Mega|Ride"] = 750.77, ["Mega|Fly|Ride"] = 705}},
    ["rbxassetid://75251818654427"] = {name = "Apple Owl", prices = {["default"] = 44.77, ["Fly"] = 89.25, ["Ride"] = 75.77, ["Fly|Ride"] = 141.94, ["Neon"] = 196.88, ["Neon|Fly"] = 1129.87, ["Neon|Ride"] = 257.25, ["Neon|Fly|Ride"] = 492.19, ["Mega|Ride"] = 3190.17, ["Mega|Fly|Ride"] = 1133.58}},
    ["rbxassetid://3181727433"] = {name = "Dragon", prices = {["default"] = 3.14, ["Fly"] = 21.2, ["Ride"] = 15.94, ["Fly|Ride"] = 44.13, ["Neon"] = 14.44, ["Neon|Fly"] = 72.19, ["Neon|Ride"] = 37.98, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 95.82, ["Mega|Fly"] = 131.88, ["Mega|Ride"] = 140.44, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://121496682360324"] = {name = "Sugar Axolotl", prices = {["default"] = 271.13, ["Ride"] = 283.63, ["Fly|Ride"] = 277.75, ["Neon"] = 1525.2, ["Neon|Ride"] = 2964.94, ["Neon|Fly|Ride"] = 1501.52, ["Mega"] = 10492.41, ["Mega|Fly|Ride"] = 4870.3}},
    ["rbxassetid://11694854226"] = {name = "Shetland Pony Light Brown", prices = {["default"] = 11.33, ["Ride"] = 30.19, ["Fly|Ride"] = 120.75, ["Neon"] = 194.9, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 317.97, ["Mega"] = 630, ["Mega|Fly|Ride"] = 957.06}},
    ["rbxassetid://4797806957"] = {name = "Golden Unicorn", prices = {["default"] = 3.92, ["Fly"] = 33.27, ["Ride"] = 18.38, ["Fly|Ride"] = 36.66, ["Neon"] = 36.03, ["Neon|Ride"] = 38.26, ["Neon|Fly|Ride"] = 123.22, ["Mega"] = 300.03, ["Mega|Ride"] = 925.95, ["Mega|Fly|Ride"] = 387.34}},
    ["rbxassetid://110822620060051"] = {name = "Frost Phoenix", prices = {["default"] = 78.75, ["Fly"] = 95.33, ["Ride"] = 88.99, ["Fly|Ride"] = 117.66, ["Neon"] = 282.8, ["Neon|Fly"] = 328.13, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 326.47, ["Mega"] = 1318.62, ["Mega|Ride"] = 1189.13, ["Mega|Fly|Ride"] = 1218.66}},
    ["rbxassetid://13894724323"] = {name = "Billy Goat", prices = {["default"] = 11.69, ["Ride"] = 24.38, ["Fly|Ride"] = 84.75, ["Neon"] = 74.17, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 207.38, ["Mega"] = 522.13, ["Mega|Ride"] = 462.98}},
    ["rbxassetid://123037843357105"] = {name = "Glormy Leo", prices = {["default"] = 139.79, ["Ride"] = 196.88, ["Fly|Ride"] = 162.75, ["Neon"] = 953.26, ["Neon|Ride"] = 705.25, ["Neon|Fly|Ride"] = 637.88, ["Mega"] = 6380.31, ["Mega|Ride"] = 2777.81, ["Mega|Fly|Ride"] = 2332.32}},
    ["rbxassetid://12479078933"] = {name = "Southeast Asia Egg", prices = {["default"] = 24.93}},
    ["rbxassetid://122739780018633"] = {name = "Quetzalcoatl", prices = {["default"] = 3.18, ["Fly"] = 19.69, ["Ride"] = 18.38, ["Fly|Ride"] = 62.51, ["Neon"] = 14.43, ["Neon|Fly"] = 77.75, ["Neon|Ride"] = 36.02, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 150.94, ["Mega|Fly"] = 224.1, ["Mega|Ride"] = 125.99, ["Mega|Fly|Ride"] = 301.88}},
    ["rbxassetid://70953296065239"] = {name = "Frostbite Bear", prices = {["default"] = 315, ["Ride"] = 299.24, ["Fly|Ride"] = 367.55, ["Neon"] = 5647.45, ["Neon|Ride"] = 2252.3, ["Neon|Fly|Ride"] = 1417.19, ["Mega"] = 12335.25, ["Mega|Ride"] = 52083.81, ["Mega|Fly|Ride"] = 6871.59}},
    ["rbxassetid://14978701948"] = {name = "Scarecrow Crow", prices = {["default"] = 7.87, ["Fly"] = 32.82, ["Ride"] = 19.69, ["Fly|Ride"] = 69.21, ["Neon"] = 41.99, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 177.6, ["Mega"] = 709.29, ["Mega|Fly"] = 1081.05, ["Mega|Ride"] = 510.44, ["Mega|Fly|Ride"] = 568.52}},
    ["rbxassetid://11191341630"] = {name = "Jousting Horse", prices = {["default"] = 79.74, ["Ride"] = 91.88, ["Fly|Ride"] = 125, ["Neon"] = 595.76, ["Neon|Ride"] = 461.08, ["Neon|Fly|Ride"] = 567.87, ["Mega|Ride"] = 2112.95, ["Mega|Fly|Ride"] = 1832.14}},
    ["rbxassetid://76801905892592"] = {name = "Royal Aztec Egg", prices = {["default"] = 38.07}},
    ["rbxassetid://98801943598121"] = {name = "Priceless Shrimp", prices = {["default"] = 21, ["Ride"] = 40.69, ["Fly|Ride"] = 262.5, ["Neon"] = 140.18, ["Neon|Ride"] = 283.5, ["Neon|Fly|Ride"] = 462.98, ["Mega"] = 567.87, ["Mega|Ride"] = 618.08, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://95214789806437"] = {name = "Aztec Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://18515755354"] = {name = "Cheetah", prices = {["default"] = 144.38, ["Ride"] = 210.79, ["Fly|Ride"] = 197.14, ["Neon"] = 563.07, ["Neon|Ride"] = 463.32, ["Neon|Fly|Ride"] = 577.5, ["Mega|Ride"] = 1922.82, ["Mega|Fly|Ride"] = 2229.94}},
    ["rbxassetid://18117855114"] = {name = "Corn Doggo", prices = {["default"] = 98.43, ["Ride"] = 125.99, ["Fly|Ride"] = 234.09, ["Neon"] = 393.75, ["Neon|Ride"] = 382.23, ["Neon|Fly|Ride"] = 510.43, ["Mega"] = 1750.88, ["Mega|Ride"] = 1513.41, ["Mega|Fly|Ride"] = 1468.69}},
    ["rbxassetid://8972175010"] = {name = "Woodland Egg", prices = {["default"] = 45.91}},
    ["rbxassetid://3710823011"] = {name = "Golden Penguin", prices = {["default"] = 66.89, ["Fly"] = 57.36, ["Ride"] = 51.19, ["Fly|Ride"] = 71.17, ["Neon|Ride"] = 264.74, ["Neon|Fly|Ride"] = 297.93, ["Mega"] = 4253.54, ["Mega|Fly|Ride"] = 1362.46}},
    ["rbxassetid://136490701345923"] = {name = "Glormy Crab", prices = {["default"] = 5.24, ["Fly"] = 42.38, ["Ride"] = 28.69, ["Fly|Ride"] = 157.5, ["Neon"] = 39.37, ["Neon|Ride"] = 78.56, ["Neon|Fly|Ride"] = 227.57, ["Mega"] = 346.07, ["Mega|Fly"] = 378.49, ["Mega|Fly|Ride"] = 309.04}},
    ["rbxassetid://14782580581"] = {name = "Vampire Dragon", prices = {["default"] = 329.2, ["Fly"] = 391.91, ["Ride"] = 328.13, ["Fly|Ride"] = 321.57, ["Neon|Ride"] = 1342.7, ["Neon|Fly|Ride"] = 1068.74, ["Mega|Fly|Ride"] = 3806.25}},
    ["rbxassetid://88405494856204"] = {name = "Solaris", prices = {["default"] = 53.82, ["Fly"] = 84.75, ["Ride"] = 55.37, ["Fly|Ride"] = 125, ["Neon"] = 226.68, ["Neon|Fly"] = 431.11, ["Neon|Ride"] = 307.78, ["Neon|Fly|Ride"] = 333.92, ["Mega"] = 1516.4, ["Mega|Fly|Ride"] = 1307.25}},
    ["rbxassetid://84468510887759"] = {name = "Orchid Butterfly", prices = {["default"] = 3609.11, ["Ride"] = 3150, ["Fly|Ride"] = 2887.5, ["Neon"] = 15378}},
    ["rbxassetid://11109286837"] = {name = "Lava Wolf", prices = {["default"] = 35.44, ["Fly"] = 226.68, ["Ride"] = 38.07, ["Fly|Ride"] = 72.86, ["Neon|Ride"] = 228.74, ["Neon|Fly|Ride"] = 309.04, ["Mega"] = 1914.1, ["Mega|Ride"] = 1982.12, ["Mega|Fly|Ride"] = 1163.35}},
    ["rbxassetid://12403863809"] = {name = "Albino Gorilla", prices = {["default"] = 66.57, ["Ride"] = 59.06, ["Fly|Ride"] = 90.57, ["Neon"] = 393.75, ["Neon|Ride"] = 794.78, ["Neon|Fly|Ride"] = 546.59, ["Mega"] = 6380.31, ["Mega|Ride"] = 1851.88, ["Mega|Fly|Ride"] = 1544.02}},
    ["rbxassetid://6060988121"] = {name = "Snow Owl", prices = {["default"] = 23.63, ["Fly"] = 44.63, ["Ride"] = 40.69, ["Fly|Ride"] = 99.04, ["Neon"] = 152.53, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 183.74, ["Mega"] = 2598.75, ["Mega|Fly|Ride"] = 564.38}},
    ["rbxassetid://112630556645658"] = {name = "Moon Egg", prices = {["default"] = 9.01}},
    ["rbxassetid://10357473556"] = {name = "Golden Chow-Chow", prices = {["default"] = 46.23, ["Ride"] = 78.75, ["Fly|Ride"] = 154.55, ["Neon|Ride"] = 402.4, ["Neon|Fly|Ride"] = 315, ["Mega|Fly|Ride"] = 1560}},
    ["rbxassetid://5721843384"] = {name = "Fossil Egg", prices = {["default"] = 31.49}},
    ["rbxassetid://92775688228060"] = {name = "Papa Moose", prices = {["default"] = 208.95, ["Ride"] = 315.4, ["Fly|Ride"] = 341.24, ["Neon|Ride"] = 768.85, ["Neon|Fly|Ride"] = 1146.34}},
    ["rbxassetid://12479991588"] = {name = "Frost Unicorn", prices = {["default"] = 549.94, ["Fly"] = 566.67, ["Ride"] = 525, ["Fly|Ride"] = 524.99, ["Neon|Ride"] = 2399.5, ["Neon|Fly|Ride"] = 1851.88, ["Mega"] = 10633.84, ["Mega|Fly|Ride"] = 5775}},
    ["rbxassetid://9661880325"] = {name = "Zodiac Minion Egg", prices = {["default"] = 6.56}},
    ["rbxassetid://7126719832"] = {name = "Phoenix", prices = {["default"] = 23.08, ["Fly"] = 38.43, ["Ride"] = 39.37, ["Fly|Ride"] = 57.75, ["Neon"] = 164.07, ["Neon|Fly"] = 307.78, ["Neon|Ride"] = 184.45, ["Neon|Fly|Ride"] = 160.13, ["Mega|Ride"] = 853.13, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://119386690822810"] = {name = "Royal Fairytale Egg", prices = {["default"] = 11.28}},
    ["rbxassetid://4440866299"] = {name = "Crow", prices = {["default"] = 6152.98, ["Fly"] = 6354.96, ["Ride"] = 4526.82, ["Fly|Ride"] = 4620, ["Neon|Fly|Ride"] = 10353, ["Mega|Fly|Ride"] = 40267.12}},
    ["rbxassetid://4797806531"] = {name = "Diamond Unicorn", prices = {["default"] = 9.19, ["Fly"] = 36.03, ["Ride"] = 21.87, ["Fly|Ride"] = 59.07, ["Neon"] = 84.75, ["Neon|Ride"] = 111.57, ["Neon|Fly|Ride"] = 227.57, ["Mega"] = 328.13, ["Mega|Ride"] = 354.18, ["Mega|Fly|Ride"] = 419.99}},
    ["rbxassetid://88817325500927"] = {name = "Kraken", prices = {["default"] = 11.82, ["Fly"] = 79.45, ["Ride"] = 39.25, ["Fly|Ride"] = 112.28, ["Neon"] = 63.7, ["Neon|Ride"] = 143.57, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 309.04, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 468.97}},
    ["rbxassetid://9490243442"] = {name = "Diamond King Penguin", prices = {["default"] = 144.37, ["Fly"] = 131.25, ["Ride"] = 91.86, ["Fly|Ride"] = 104.03, ["Neon|Ride"] = 1129.87, ["Neon|Fly|Ride"] = 581.68}},
    ["rbxassetid://107787284008278"] = {name = "Primal Kaijunior", prices = {["default"] = 9.19, ["Ride"] = 20.77, ["Fly|Ride"] = 141.94, ["Neon"] = 67.67, ["Neon|Ride"] = 101, ["Neon|Fly|Ride"] = 155.11, ["Mega"] = 1115.63, ["Mega|Ride"] = 563.69, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://4506837037"] = {name = "Arctic Reindeer", prices = {["default"] = 1561.88, ["Fly"] = 1506.75, ["Ride"] = 1771.88, ["Fly|Ride"] = 1522.5, ["Neon|Ride"] = 5365.47, ["Neon|Fly|Ride"] = 3281.25, ["Mega|Fly|Ride"] = 10500}},
    ["rbxassetid://4184878149"] = {name = "Bat Dragon", prices = {["default"] = 25954.69, ["Ride"] = 25593.75, ["Fly|Ride"] = 25659.38, ["Neon|Ride"] = 65625, ["Neon|Fly|Ride"] = 69291.14, ["Mega"] = 210000, ["Mega|Fly|Ride"] = 198498.43}},
    ["rbxassetid://118641789458122"] = {name = "Gilded Snake", prices = {["default"] = 17.31, ["Fly"] = 393.75, ["Ride"] = 52.97, ["Fly|Ride"] = 91.4, ["Neon"] = 236.25, ["Neon|Ride"] = 178.38, ["Neon|Fly|Ride"] = 313.42, ["Mega"] = 772.02, ["Mega|Ride"] = 743.32, ["Mega|Fly|Ride"] = 1023.75}},
    ["rbxassetid://71844856693163"] = {name = "Purrowl", prices = {["default"] = 2.1, ["Ride"] = 35.44, ["Fly|Ride"] = 114.64, ["Neon"] = 15.9, ["Neon|Fly"] = 127.09, ["Neon|Ride"] = 44.62, ["Neon|Fly|Ride"] = 147.87, ["Mega"] = 111.57, ["Mega|Fly"] = 236.24, ["Mega|Ride"] = 255.27, ["Mega|Fly|Ride"] = 274.32}},
    ["rbxassetid://7195311687"] = {name = "Mythic Egg", prices = {["default"] = 19.69}},
    ["rbxassetid://102330087609546"] = {name = "Fire Mare", prices = {["default"] = 5.43, ["Ride"] = 63, ["Fly|Ride"] = 105.93, ["Neon"] = 28.88, ["Neon|Ride"] = 47.59, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 177.6, ["Mega|Ride"] = 240.34, ["Mega|Fly|Ride"] = 383.13}},
    ["rbxassetid://16659215347"] = {name = "Candyfloss Chick", prices = {["default"] = 733.69, ["Ride"] = 656.25, ["Fly|Ride"] = 656.25, ["Neon|Ride"] = 3812.06, ["Neon|Fly|Ride"] = 2777.81, ["Mega|Fly|Ride"] = 9783.14}},
    ["rbxassetid://9281950769"] = {name = "Sugar Glider", prices = {["default"] = 1051.93, ["Ride"] = 1050, ["Fly|Ride"] = 1048.69, ["Neon|Fly|Ride"] = 3651.14, ["Mega|Fly|Ride"] = 12993.75}},
    ["rbxassetid://15485137935"] = {name = "Fleur De Ice", prices = {["default"] = 13.12, ["Fly"] = 45.55, ["Ride"] = 36.75, ["Fly|Ride"] = 70.97, ["Neon"] = 79.45, ["Neon|Ride"] = 104.85, ["Neon|Fly|Ride"] = 169.16, ["Mega"] = 525, ["Mega|Ride"] = 462, ["Mega|Fly|Ride"] = 481.68}},
    ["rbxassetid://6498256269"] = {name = "Ocean Egg", prices = {["default"] = 21.2}},
    ["rbxassetid://8704877940"] = {name = "Lavender Dragon", prices = {["default"] = 55.12, ["Fly"] = 73.43, ["Ride"] = 59.07, ["Fly|Ride"] = 141.75, ["Neon|Ride"] = 301.88, ["Neon|Fly|Ride"] = 393.53, ["Mega|Fly|Ride"] = 1462.13}},
    ["rbxassetid://13685038182"] = {name = "Leviathan", prices = {["default"] = 55.13, ["Fly"] = 211.82, ["Ride"] = 73.5, ["Fly|Ride"] = 195.57, ["Neon"] = 423.67, ["Neon|Ride"] = 414.98, ["Neon|Fly|Ride"] = 467.91, ["Mega"] = 2142.96, ["Mega|Fly|Ride"] = 2231.25}},
    ["rbxassetid://4797806358"] = {name = "Diamond Dragon", prices = {["default"] = 3.92, ["Fly"] = 43.32, ["Ride"] = 17.07, ["Fly|Ride"] = 42, ["Neon"] = 39.38, ["Neon|Ride"] = 70.35, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 252, ["Mega|Fly"] = 283.95, ["Mega|Ride"] = 341.45, ["Mega|Fly|Ride"] = 326.11}},
    ["rbxassetid://5862774327"] = {name = "Cerberus", prices = {["default"] = 60.38, ["Fly"] = 84.75, ["Ride"] = 65.63, ["Fly|Ride"] = 122.54, ["Neon"] = 1130.13, ["Neon|Ride"] = 272.43, ["Neon|Fly|Ride"] = 282.19, ["Mega|Fly|Ride"] = 1077.83}},
    ["rbxassetid://74012786571707"] = {name = "Three Blind Mice", prices = {["default"] = 3.14, ["Ride"] = 36.03, ["Fly|Ride"] = 144.06, ["Neon"] = 21.2, ["Neon|Ride"] = 92.23, ["Neon|Fly|Ride"] = 511.92, ["Mega"] = 110.25, ["Mega|Fly"] = 1133.58, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://15931348363"] = {name = "Criosphinx", prices = {["default"] = 10.61, ["Fly"] = 48.88, ["Ride"] = 23.31, ["Fly|Ride"] = 75.95, ["Neon"] = 84, ["Neon|Ride"] = 103.69, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 315, ["Mega|Fly|Ride"] = 461.53}},
    ["rbxassetid://118278167134251"] = {name = "Influencer Gibbon", prices = {["default"] = 17.07, ["Ride"] = 37.09, ["Fly|Ride"] = 211.84, ["Neon"] = 154.66, ["Neon|Ride"] = 342.44, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 525, ["Mega|Ride"] = 1517.46}},
    ["rbxassetid://17059982206"] = {name = "Dimorphodon", prices = {["default"] = 14.44, ["Fly"] = 28.62, ["Ride"] = 28.62, ["Fly|Ride"] = 82.95, ["Neon"] = 97.28, ["Neon|Ride"] = 105.91, ["Neon|Fly|Ride"] = 169.98, ["Mega|Ride"] = 453.02, ["Mega|Fly|Ride"] = 680.58}},
    ["rbxassetid://119212313534429"] = {name = "Giant Panda", prices = {["default"] = 4462.5, ["Ride"] = 4856.25, ["Fly|Ride"] = 5248.69, ["Neon"] = 35306, ["Neon|Fly|Ride"] = 19687.5, ["Mega|Fly|Ride"] = 155963.14}},
    ["rbxassetid://6060998707"] = {name = "Frost Fury", prices = {["default"] = 210.77, ["Fly"] = 237.57, ["Ride"] = 196.88, ["Fly|Ride"] = 276.94, ["Neon"] = 525, ["Neon|Fly|Ride"] = 525, ["Mega|Fly|Ride"] = 1682.52}},
    ["rbxassetid://88882779021298"] = {name = "Kitty Bat", prices = {["default"] = 19.69, ["Fly"] = 69.21, ["Ride"] = 45.96, ["Fly|Ride"] = 114.55, ["Neon"] = 52.5, ["Neon|Fly"] = 127.09, ["Neon|Ride"] = 86.63, ["Neon|Fly|Ride"] = 154.29, ["Mega"] = 251.99, ["Mega|Fly"] = 455.14, ["Mega|Ride"] = 294.46, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://16441372760"] = {name = "Diamond Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 20.14, ["Ride"] = 21.2, ["Fly|Ride"] = 84.71, ["Neon"] = 21, ["Neon|Ride"] = 52.5}},
    ["rbxassetid://3199974169"] = {name = "Royal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://84714602656867"] = {name = "Slimingo", prices = {["default"] = 23.05, ["Fly"] = 120.73, ["Ride"] = 57.28, ["Fly|Ride"] = 127.32, ["Neon"] = 78.75, ["Neon|Fly"] = 307.78, ["Neon|Ride"] = 99.75, ["Neon|Fly|Ride"] = 142.51, ["Mega"] = 313.69, ["Mega|Ride"] = 354.63, ["Mega|Fly|Ride"] = 341.25}},
    ["rbxassetid://3409443710"] = {name = "Giraffe", prices = {["default"] = 18571.88, ["Ride"] = 16406.25, ["Fly|Ride"] = 10631.25, ["Neon|Fly|Ride"] = 23625, ["Mega|Fly|Ride"] = 106338.25}},
    ["rbxassetid://121215031043780"] = {name = "Velocirooster", prices = {["default"] = 65.63, ["Fly"] = 198.08, ["Ride"] = 94.5, ["Fly|Ride"] = 203.44, ["Neon"] = 469.22, ["Neon|Ride"] = 401.99, ["Neon|Fly|Ride"] = 474.28, ["Mega"] = 2545.76, ["Mega|Fly|Ride"] = 1843.92}},
    ["rbxassetid://5067925034"] = {name = "Ninja Monkey", prices = {["default"] = 53.47, ["Fly"] = 99.57, ["Ride"] = 39.38, ["Fly|Ride"] = 100.42, ["Neon"] = 385.22, ["Neon|Fly"] = 461.08, ["Neon|Ride"] = 282.75, ["Neon|Fly|Ride"] = 326.47, ["Mega|Fly|Ride"] = 1223.87}},
    ["rbxassetid://10618035564"] = {name = "Baku", prices = {["default"] = 11.55, ["Ride"] = 23.63, ["Fly|Ride"] = 62.29, ["Neon"] = 59.78, ["Neon|Ride"] = 45.54, ["Neon|Fly|Ride"] = 140.25, ["Mega"] = 2552.13, ["Mega|Ride"] = 340.3, ["Mega|Fly|Ride"] = 414.9}},
    ["rbxassetid://13665641282"] = {name = "Shark Puppy", prices = {["default"] = 393.75, ["Fly"] = 847.33, ["Ride"] = 412.21, ["Fly|Ride"] = 525, ["Neon"] = 1312.5, ["Neon|Ride"] = 1260, ["Neon|Fly|Ride"] = 1396.26, ["Mega|Fly|Ride"] = 4959.94}},
    ["rbxassetid://119447343321908"] = {name = "Tealwood Monster", prices = {["default"] = 3.92, ["Ride"] = 28.62, ["Fly|Ride"] = 72.68, ["Neon"] = 17.07, ["Neon|Ride"] = 51.98, ["Neon|Fly|Ride"] = 142.51, ["Mega"] = 105, ["Mega|Fly"] = 244.59, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 297.94}},
    ["rbxassetid://85568505745239"] = {name = "Latte Kitsune", prices = {["default"] = 94.05, ["Fly"] = 154.88, ["Ride"] = 89.25, ["Fly|Ride"] = 166.69, ["Neon"] = 416.07, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 392.44, ["Mega"] = 2196.79, ["Mega|Ride"] = 1828.74, ["Mega|Fly|Ride"] = 1557.55}},
    ["rbxassetid://3181727727"] = {name = "Griffin", prices = {["default"] = 10.5, ["Fly"] = 14.44, ["Ride"] = 15.84, ["Fly|Ride"] = 39.38, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 2552.13, ["Mega|Fly|Ride"] = 409.74}},
    ["rbxassetid://4822753215"] = {name = "Golden Egg", prices = {["default"] = 7.87}},
    ["rbxassetid://116463571924920"] = {name = "Prismatic Butterfly", prices = {["default"] = 61.41, ["Fly"] = 157.49, ["Ride"] = 88.18, ["Fly|Ride"] = 525, ["Neon"] = 192.94, ["Neon|Fly"] = 358.99, ["Neon|Ride"] = 326.47, ["Neon|Fly|Ride"] = 309.04, ["Mega"] = 1963.02, ["Mega|Ride"] = 2231.25, ["Mega|Fly|Ride"] = 1408.64}},
    ["rbxassetid://8596153183"] = {name = "Chameleon", prices = {["default"] = 11.66, ["Ride"] = 30.73, ["Fly|Ride"] = 66.83, ["Neon"] = 78.75, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 142.93, ["Mega"] = 363.57, ["Mega|Ride"] = 425.36, ["Mega|Fly|Ride"] = 458.07}},
    ["rbxassetid://110774856122162"] = {name = "Gemstone Egg", prices = {["default"] = 17}},
    ["rbxassetid://14892649590"] = {name = "Dire Stag", prices = {["default"] = 17.07, ["Fly"] = 210, ["Ride"] = 39.38, ["Fly|Ride"] = 123.41, ["Neon"] = 317.77, ["Neon|Ride"] = 138.91, ["Neon|Fly|Ride"] = 216.45, ["Mega"] = 692.28, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 591.94}},
    ["rbxassetid://106744890070136"] = {name = "Oakee Wizard", prices = {["default"] = 2.63, ["Ride"] = 19.69, ["Neon"] = 17.03, ["Neon|Ride"] = 141.9, ["Neon|Fly|Ride"] = 321.57, ["Mega"] = 99.75, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 393.1}},
    ["rbxassetid://9938967576"] = {name = "Chocolate Chow-Chow", prices = {["default"] = 11.44, ["Ride"] = 26.25, ["Fly|Ride"] = 76.39, ["Neon"] = 96.07, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 211.62, ["Mega"] = 672.07, ["Mega|Ride"] = 618.08, ["Mega|Fly|Ride"] = 517.13}},
    ["rbxassetid://9174893483"] = {name = "Mechapup", prices = {["default"] = 262.5, ["Fly"] = 423.67, ["Ride"] = 199.49, ["Fly|Ride"] = 262.5, ["Neon"] = 1550.62, ["Neon|Fly|Ride"] = 2302.13, ["Mega|Fly|Ride"] = 6414.34}},
    ["rbxassetid://15292843858"] = {name = "Mecha Meow", prices = {["default"] = 21.19, ["Ride"] = 33.46, ["Fly|Ride"] = 138.42, ["Neon"] = 253.32, ["Neon|Ride"] = 211.79, ["Neon|Fly|Ride"] = 142.51, ["Mega"] = 1234.98, ["Mega|Ride"] = 472.5, ["Mega|Fly|Ride"] = 624.23}},
    ["rbxassetid://15931200262"] = {name = "Cactus Friend", prices = {["default"] = 39.37, ["Ride"] = 45.94, ["Fly|Ride"] = 94.5, ["Neon"] = 847.33, ["Neon|Ride"] = 206.07, ["Neon|Fly|Ride"] = 462.98, ["Mega|Ride"] = 721.88, ["Mega|Fly|Ride"] = 1203.77}},
    ["rbxassetid://127221459636244"] = {name = "Strawberry Shortcake Ducky", prices = {["default"] = 23.6, ["Ride"] = 66.94, ["Fly|Ride"] = 165.24, ["Neon"] = 99.58, ["Neon|Fly"] = 240.39, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 341.25, ["Mega"] = 284.26, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 504}},
    ["rbxassetid://4470748644"] = {name = "Frost Dragon", prices = {["default"] = 11287.5, ["Fly"] = 9554.32, ["Ride"] = 9884.44, ["Fly|Ride"] = 8136.18, ["Neon|Fly|Ride"] = 13978.13, ["Mega|Fly|Ride"] = 41998.95}},
    ["rbxassetid://15365667976"] = {name = "Chocolate Chip Bat Dragon", prices = {["default"] = 1577.79, ["Fly"] = 1609.74, ["Ride"] = 1442.32, ["Fly|Ride"] = 1252.13, ["Neon"] = 7689.01, ["Neon|Ride"] = 4941.91, ["Neon|Fly|Ride"] = 3412.5, ["Mega|Fly|Ride"] = 13912.5}},
    ["rbxassetid://16898343164"] = {name = "Pirate Ghost Capuchin Monkey", prices = {["default"] = 392.7, ["Ride"] = 354.38, ["Fly|Ride"] = 423.67, ["Neon"] = 1412.93, ["Neon|Ride"] = 1058.92, ["Neon|Fly|Ride"] = 1290.54, ["Mega"] = 14437.5, ["Mega|Fly|Ride"] = 6097.45}},
    ["rbxassetid://6404812772"] = {name = "Golden Ladybug", prices = {["default"] = 11.58, ["Fly"] = 21.2, ["Ride"] = 17.31, ["Fly|Ride"] = 42.47, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 157.34, ["Mega|Ride"] = 565.73, ["Mega|Fly|Ride"] = 577.59}},
    ["rbxassetid://95029455226760"] = {name = "Easter Bunny", prices = {["default"] = 3.91, ["Fly"] = 91.88, ["Ride"] = 28.88, ["Neon"] = 14.44, ["Neon|Ride"] = 78.75, ["Mega"] = 91.88, ["Mega|Ride"] = 131.24, ["Mega|Fly|Ride"] = 239.28}},
    ["rbxassetid://5307473113"] = {name = "Kitsune", prices = {["default"] = 28.62, ["Fly"] = 39.37, ["Ride"] = 38.03, ["Fly|Ride"] = 84, ["Neon|Fly"] = 185.33, ["Neon|Ride"] = 158.81, ["Neon|Fly|Ride"] = 153.56, ["Mega|Ride"] = 633.12, ["Mega|Fly|Ride"] = 479.07}},
    ["rbxassetid://4797806780"] = {name = "Golden Dragon", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 15.9, ["Fly|Ride"] = 33.71, ["Neon"] = 19.07, ["Neon|Ride"] = 36.75, ["Neon|Fly|Ride"] = 82.69, ["Mega"] = 157.4, ["Mega|Ride"] = 157.4, ["Mega|Fly|Ride"] = 285.37}},
    ["rbxassetid://135649428081307"] = {name = "Sakura Spirit", prices = {["default"] = 249.38, ["Fly"] = 281.75, ["Ride"] = 275.63, ["Fly|Ride"] = 315, ["Neon|Ride"] = 1000.13, ["Neon|Fly|Ride"] = 899.07, ["Mega|Fly|Ride"] = 4355.24}},
    ["rbxassetid://11109110190"] = {name = "White Amazon", prices = {["default"] = 15.74, ["Fly"] = 44.5, ["Ride"] = 30.19, ["Fly|Ride"] = 91.88, ["Neon"] = 85.32, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 180.79, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 521.07}},
    ["rbxassetid://9475753542"] = {name = "Golden Albatross", prices = {["default"] = 10.5, ["Fly"] = 28.62, ["Ride"] = 20.14, ["Fly|Ride"] = 42.38, ["Neon"] = 99.58, ["Neon|Fly"] = 113.32, ["Neon|Ride"] = 73.5, ["Neon|Fly|Ride"] = 127.5, ["Mega"] = 1575, ["Mega|Ride"] = 539.15, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://12778628831"] = {name = "Emperor Gorilla", prices = {["default"] = 453.28, ["Fly"] = 656.25, ["Ride"] = 461.33, ["Fly|Ride"] = 480.14, ["Mega|Ride"] = 6636.65, ["Mega|Fly|Ride"] = 6401.07}},
    ["rbxassetid://13672542902"] = {name = "Hot Doggo", prices = {["default"] = 1299.38, ["Ride"] = 1228.5, ["Fly|Ride"] = 1246.88, ["Neon"] = 4956.89, ["Neon|Ride"] = 3354.62, ["Neon|Fly|Ride"] = 3570, ["Mega|Fly|Ride"] = 14886.31}},
    ["rbxassetid://8070897995"] = {name = "Ice Golem", prices = {["default"] = 53.24, ["Fly"] = 66.47, ["Ride"] = 52.5, ["Fly|Ride"] = 84.75, ["Neon"] = 504.17, ["Neon|Ride"] = 278.31, ["Neon|Fly|Ride"] = 309.04, ["Mega|Fly|Ride"] = 994.88}},
    ["rbxassetid://128225904426926"] = {name = "Rose Dragon", prices = {["default"] = 173.25, ["Fly"] = 221.45, ["Ride"] = 183.42, ["Fly|Ride"] = 230.98, ["Neon"] = 577.5, ["Neon|Fly"] = 737.72, ["Neon|Ride"] = 692.53, ["Neon|Fly|Ride"] = 628.27, ["Mega|Fly|Ride"] = 2934.94}},
    ["rbxassetid://13883274830"] = {name = "Pirate Hermit Crab", prices = {["default"] = 28.62, ["Ride"] = 35.44, ["Fly|Ride"] = 129.24, ["Neon"] = 396.14, ["Neon|Ride"] = 138.34, ["Neon|Fly|Ride"] = 159.28, ["Mega"] = 924, ["Mega|Ride"] = 921.97, ["Mega|Fly|Ride"] = 957.06}},
    ["rbxassetid://95213400890066"] = {name = "Diamond Hummingbird", prices = {["default"] = 154.55, ["Ride"] = 223.13, ["Fly|Ride"] = 423.67, ["Neon"] = 1549.57, ["Neon|Fly|Ride"] = 1686.46, ["Mega|Fly|Ride"] = 3860}},
    ["rbxassetid://10453528102"] = {name = "Diamond Butterfly", prices = {["default"] = 1509.38, ["Ride"] = 1834.48, ["Fly|Ride"] = 1963.69, ["Mega|Fly|Ride"] = 30555.84}},
    ["rbxassetid://12778628650"] = {name = "Astronaut Gorilla", prices = {["default"] = 71.15, ["Ride"] = 59.07, ["Fly|Ride"] = 141.94, ["Neon"] = 211.84, ["Neon|Ride"] = 422.51, ["Neon|Fly|Ride"] = 477.48, ["Mega"] = 1701.42, ["Mega|Ride"] = 2339.46, ["Mega|Fly|Ride"] = 1399.43}},
    ["rbxassetid://4708551306"] = {name = "Kangaroo", prices = {["default"] = 564.32, ["Ride"] = 602.44, ["Fly|Ride"] = 618.19, ["Neon|Ride"] = 1537.68, ["Neon|Fly|Ride"] = 1154.99, ["Mega|Fly|Ride"] = 2880.94}},
    ["rbxassetid://9542440966"] = {name = "Capricorn", prices = {["default"] = 31.79, ["Fly"] = 40.69, ["Ride"] = 45.24, ["Fly|Ride"] = 77.28, ["Neon"] = 143, ["Neon|Ride"] = 201.21, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 638.04, ["Mega|Fly|Ride"] = 721.9}},
    ["rbxassetid://9678195673"] = {name = "Ancient Dragon", prices = {["default"] = 2.1, ["Fly"] = 18.38, ["Ride"] = 19.94, ["Fly|Ride"] = 54.04, ["Neon"] = 16.96, ["Neon|Fly"] = 87.9, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 82.69, ["Mega"] = 94.45, ["Mega|Ride"] = 126.07, ["Mega|Fly|Ride"] = 225.63}},
    ["rbxassetid://132388343771587"] = {name = "Kelp Captain", prices = {["default"] = 29.79, ["Ride"] = 66.94, ["Fly|Ride"] = 244.13, ["Neon"] = 191.46, ["Neon|Ride"] = 508.3, ["Neon|Fly|Ride"] = 907.44, ["Mega"] = 1388.91, ["Mega|Ride"] = 1018.75, ["Mega|Fly|Ride"] = 1060.5}},
    ["rbxassetid://15148532648"] = {name = "Werewolf", prices = {["default"] = 498.75, ["Fly"] = 746.29, ["Ride"] = 425.25, ["Fly|Ride"] = 499.85, ["Neon|Ride"] = 2756.25, ["Neon|Fly|Ride"] = 1649.61, ["Mega|Fly|Ride"] = 6481.56}},
    ["rbxassetid://86323568215409"] = {name = "Tortoiseshell Guinea Pig", prices = {["default"] = 403.2, ["Ride"] = 496.13, ["Fly|Ride"] = 565.6, ["Neon|Fly|Ride"] = 1418.57, ["Mega|Fly|Ride"] = 7371.38}},
    ["rbxassetid://5973019152"] = {name = "Robo Dog", prices = {["default"] = 11.74, ["Fly"] = 20.16, ["Ride"] = 18.38, ["Fly|Ride"] = 40.37, ["Neon"] = 117.58, ["Neon|Ride"] = 141.9, ["Neon|Fly|Ride"] = 112.87, ["Mega|Fly|Ride"] = 468.6}},
    ["rbxassetid://7734928470"] = {name = "Halloween Golden Mummy Cat", prices = {["default"] = 7.87, ["Ride"] = 19.26, ["Fly|Ride"] = 50.86, ["Neon"] = 79.45, ["Neon|Ride"] = 76.13, ["Neon|Fly|Ride"] = 150.93, ["Mega"] = 709.29, ["Mega|Ride"] = 355.19, ["Mega|Fly|Ride"] = 376.08}},
    ["rbxassetid://137429532189183"] = {name = "Fire Stallion", prices = {["default"] = 2.63, ["Ride"] = 21.2, ["Fly|Ride"] = 94.58, ["Neon"] = 15.9, ["Neon|Fly"] = 307.78, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 105.19, ["Mega"] = 108.76, ["Mega|Ride"] = 137.37, ["Mega|Fly|Ride"] = 259.48}},
    ["rbxassetid://7215324578"] = {name = "Axolotl", prices = {["default"] = 35.35, ["Fly"] = 39.38, ["Ride"] = 39.38, ["Fly|Ride"] = 90.57, ["Neon|Ride"] = 153.57, ["Neon|Fly|Ride"] = 169.32, ["Mega|Fly|Ride"] = 425.36}},
    ["rbxassetid://111805565268081"] = {name = "Black Widow", prices = {["default"] = 23.08, ["Ride"] = 40.69, ["Fly|Ride"] = 615.87, ["Neon"] = 278.25, ["Neon|Ride"] = 406.88, ["Neon|Fly|Ride"] = 414.73, ["Mega|Ride"] = 977.82, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://103653773461193"] = {name = "Sunglider", prices = {["default"] = 11.08, ["Fly"] = 39.38, ["Ride"] = 28.06, ["Fly|Ride"] = 81.31, ["Neon"] = 40.68, ["Neon|Fly"] = 92.93, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 154.87, ["Mega"] = 393.75, ["Mega|Ride"] = 319.03, ["Mega|Fly|Ride"] = 400.32}},
    ["rbxassetid://6498256069"] = {name = "Shark", prices = {["default"] = 27.54, ["Fly"] = 42.38, ["Ride"] = 33.69, ["Fly|Ride"] = 77.28, ["Neon|Ride"] = 164.07, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 2100, ["Mega|Fly|Ride"] = 623.44}},
    ["rbxassetid://8663440945"] = {name = "Lunar Gold Tiger", prices = {["default"] = 3.81, ["Fly"] = 430.5, ["Ride"] = 18.38, ["Fly|Ride"] = 39.38, ["Neon"] = 20.04, ["Neon|Ride"] = 36.02, ["Neon|Fly|Ride"] = 133.76, ["Mega"] = 1699.58, ["Mega|Ride"] = 462.98, ["Mega|Fly|Ride"] = 353.06}},
    ["rbxassetid://94185217299816"] = {name = "Dracula Parrot", prices = {["default"] = 3.54, ["Ride"] = 22.32, ["Fly|Ride"] = 129.94, ["Neon"] = 19.69, ["Neon|Fly"] = 154.47, ["Neon|Ride"] = 28.61, ["Neon|Fly|Ride"] = 144.38, ["Mega"] = 151.85, ["Mega|Fly"] = 1134.65, ["Mega|Ride"] = 170.46, ["Mega|Fly|Ride"] = 418.04}},
    ["rbxassetid://4621220431"] = {name = "Golden Rat", prices = {["default"] = 41.32, ["Fly"] = 48.74, ["Ride"] = 37.95, ["Fly|Ride"] = 68.25, ["Neon"] = 211.84, ["Neon|Ride"] = 204.68, ["Neon|Fly|Ride"] = 199.5, ["Mega|Fly|Ride"] = 786.19}},
    ["rbxassetid://11506045996"] = {name = "Strawberry Shortcake Bat Dragon", prices = {["default"] = 1559.25, ["Fly"] = 2378.88, ["Ride"] = 1422.63, ["Fly|Ride"] = 1454.25, ["Neon"] = 4235.59, ["Neon|Ride"] = 4094.78, ["Neon|Fly|Ride"] = 3412.5, ["Mega|Fly|Ride"] = 13285.92}},
    ["rbxassetid://11758583912"] = {name = "Winged Tiger", prices = {["default"] = 418.69, ["Fly"] = 439.45, ["Ride"] = 369.07, ["Fly|Ride"] = 418.69, ["Neon|Ride"] = 2386.78, ["Neon|Fly|Ride"] = 1680, ["Mega|Fly|Ride"] = 6928.69}},
    ["rbxassetid://101160794933271"] = {name = "Matcha Cat", prices = {["default"] = 157.5, ["Fly"] = 262.5, ["Ride"] = 211.84, ["Fly|Ride"] = 261.19, ["Neon"] = 787.5, ["Neon|Ride"] = 984.38, ["Neon|Fly|Ride"] = 984.38, ["Mega|Fly|Ride"] = 4591.63}},
    ["rbxassetid://13892790514"] = {name = "Urban Egg", prices = {["default"] = 34.13}},
    ["rbxassetid://13104109574"] = {name = "Spinosaurus", prices = {["default"] = 30.19, ["Ride"] = 39.38, ["Fly|Ride"] = 108.43, ["Neon"] = 272.11, ["Neon|Ride"] = 162.96, ["Neon|Fly|Ride"] = 253.87, ["Mega"] = 1219.94, ["Mega|Fly|Ride"] = 1231.13}},
    ["rbxassetid://4115248712"] = {name = "Shadow Dragon", prices = {["default"] = 29652.88, ["Fly"] = 32812.5, ["Ride"] = 34781.25, ["Fly|Ride"] = 15225, ["Neon|Fly|Ride"] = 36748.69, ["Mega|Fly|Ride"] = 89250}},
    ["rbxassetid://71457697470071"] = {name = "Arctic Dusk Dragon", prices = {["default"] = 131.25, ["Fly"] = 200.82, ["Ride"] = 150.94, ["Fly|Ride"] = 203.44, ["Neon"] = 590.63, ["Neon|Fly"] = 1085.83, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 420, ["Mega"] = 2694.63, ["Mega|Ride"] = 2162.07, ["Mega|Fly|Ride"] = 1627.5}},
    ["rbxassetid://8566683457"] = {name = "Giant Gold Scarab", prices = {["default"] = 200.72, ["Ride"] = 211.84, ["Fly|Ride"] = 211.84, ["Neon|Fly|Ride"] = 1697.95}},
    ["rbxassetid://16116063171"] = {name = "Rainbow Dragon", prices = {["default"] = 99.7, ["Fly"] = 423.63, ["Ride"] = 112.88, ["Fly|Ride"] = 103.69, ["Neon|Ride"] = 565.59, ["Neon|Fly|Ride"] = 493.5, ["Mega"] = 14179.16, ["Mega|Fly|Ride"] = 2104.71}},
    ["rbxassetid://9938967130"] = {name = "Black Chow-Chow", prices = {["default"] = 14.26, ["Fly"] = 57.21, ["Ride"] = 31.49, ["Fly|Ride"] = 72.45, ["Neon"] = 65.63, ["Neon|Ride"] = 73.5, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 341.45, ["Mega|Fly|Ride"] = 589.32}},
    ["rbxassetid://116467943923352"] = {name = "Haetae", prices = {["default"] = 3937.39, ["Ride"] = 3937.5, ["Fly|Ride"] = 3543.75, ["Neon|Ride"] = 15750, ["Neon|Fly|Ride"] = 28357.24, ["Mega|Fly|Ride"] = 56714.46}},
    ["rbxassetid://6531232495"] = {name = "Peacock", prices = {["default"] = 20.57, ["Fly"] = 36.94, ["Ride"] = 27.48, ["Fly|Ride"] = 57.37, ["Neon"] = 151.34, ["Neon|Ride"] = 141.9, ["Neon|Fly|Ride"] = 150.94, ["Mega|Fly|Ride"] = 557.82}},
    ["rbxassetid://12557346746"] = {name = "Naga Dragon", prices = {["default"] = 28.62, ["Fly"] = 74.15, ["Ride"] = 40.48, ["Fly|Ride"] = 91.1, ["Neon"] = 211.84, ["Neon|Fly|Ride"] = 325.41, ["Mega|Ride"] = 1275.01, ["Mega|Fly|Ride"] = 1376.03}},
    ["rbxassetid://127697654557674"] = {name = "Candicorn", prices = {["default"] = 437.07, ["Ride"] = 497.44, ["Fly|Ride"] = 643.13, ["Neon"] = 1640.63, ["Neon|Ride"] = 1507.3, ["Neon|Fly|Ride"] = 1050, ["Mega"] = 4961.76, ["Mega|Ride"] = 4678.9, ["Mega|Fly|Ride"] = 4305}},
    ["rbxassetid://4281674580"] = {name = "King Bee", prices = {["default"] = 12.75, ["Fly"] = 23.08, ["Ride"] = 19.69, ["Fly|Ride"] = 40.78, ["Neon"] = 57.21, ["Neon|Ride"] = 83.93, ["Neon|Fly|Ride"] = 118.02, ["Mega|Ride"] = 591.26, ["Mega|Fly|Ride"] = 480.37}},
    ["rbxassetid://17822543288"] = {name = "Blue Betta Fish", prices = {["default"] = 13.13, ["Ride"] = 23.63, ["Fly|Ride"] = 137.7, ["Neon|Ride"] = 111.57, ["Mega"] = 1105.94, ["Mega|Fly|Ride"] = 840}},
    ["rbxassetid://102300026415493"] = {name = "Moose Calf", prices = {["default"] = 80.31, ["Fly"] = 706.38, ["Ride"] = 93.22, ["Fly|Ride"] = 126, ["Neon"] = 925.83, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 462.46, ["Mega|Fly|Ride"] = 1981.88}},
    ["rbxassetid://78419574214060"] = {name = "Christmas Spirit", prices = {["default"] = 18.34, ["Fly"] = 95.18, ["Ride"] = 39.38, ["Fly|Ride"] = 118.12, ["Neon"] = 72.12, ["Neon|Fly"] = 159.09, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 194.31, ["Mega"] = 229.04, ["Mega|Fly"] = 610.4, ["Mega|Ride"] = 216.57, ["Mega|Fly|Ride"] = 354.38}},
    ["rbxassetid://130642623661179"] = {name = "Cryptid", prices = {["default"] = 2953.13, ["Ride"] = 3346.88, ["Fly|Ride"] = 3018.75, ["Neon"] = 12302.17, ["Neon|Ride"] = 16907.33, ["Neon|Fly|Ride"] = 7743.75, ["Mega"] = 63802.96, ["Mega|Fly|Ride"] = 35446.81}},
    ["rbxassetid://101130894252942"] = {name = "Peach Owl", prices = {["default"] = 32.82, ["Fly"] = 209.99, ["Ride"] = 43.32, ["Fly|Ride"] = 127.11, ["Neon"] = 104.9, ["Neon|Ride"] = 211.77, ["Neon|Fly|Ride"] = 208.69, ["Mega|Fly|Ride"] = 1041.7}},
    ["rbxassetid://4440866649"] = {name = "Owl", prices = {["default"] = 6168.75, ["Ride"] = 7556.05, ["Fly|Ride"] = 6090, ["Neon|Fly|Ride"] = 14699.99, ["Mega|Fly|Ride"] = 56714.46}},
    ["rbxassetid://6836687169"] = {name = "Golden Griffin", prices = {["default"] = 2.23, ["Fly"] = 15.62, ["Ride"] = 15.9, ["Fly|Ride"] = 34.12, ["Neon"] = 17.07, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 36.02, ["Neon|Fly|Ride"] = 78.7, ["Mega"] = 135.07, ["Mega|Ride"] = 142.51, ["Mega|Fly|Ride"] = 212.68}},
    ["rbxassetid://76198828333546"] = {name = "Hippogriff", prices = {["default"] = 15.16, ["Fly"] = 22.95, ["Ride"] = 23.31, ["Fly|Ride"] = 48.56, ["Neon"] = 36.03, ["Neon|Fly"] = 418.28, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 155.11, ["Mega|Ride"] = 1286.93, ["Mega|Fly|Ride"] = 738}},
    ["rbxassetid://112567270488274"] = {name = "Crystal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://10695038557"] = {name = "Maneki-Neko", prices = {["default"] = 14.44, ["Ride"] = 26.25, ["Fly|Ride"] = 98.44, ["Neon"] = 57.21, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 191.42, ["Mega"] = 627.1, ["Mega|Ride"] = 482.79, ["Mega|Fly|Ride"] = 748.13}},
    ["rbxassetid://16911441596"] = {name = "Royal Capuchin Monkey", prices = {["default"] = 25.36, ["Fly"] = 112.27, ["Ride"] = 42.5, ["Fly|Ride"] = 78.75, ["Neon"] = 105, ["Neon|Ride"] = 131.24, ["Neon|Fly|Ride"] = 226.75, ["Mega"] = 735, ["Mega|Ride"] = 709.29, ["Mega|Fly|Ride"] = 774.38}},
    ["rbxassetid://6963387165"] = {name = "Cobra", prices = {["default"] = 7.87, ["Fly"] = 34.21, ["Ride"] = 18.2, ["Fly|Ride"] = 35.77, ["Neon"] = 57.68, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 98.83, ["Mega"] = 1135.72, ["Mega|Ride"] = 534.9, ["Mega|Fly|Ride"] = 618.08}},
    ["rbxassetid://3409444171"] = {name = "Safari Egg", prices = {["default"] = 7875}},
    ["rbxassetid://3743740864"] = {name = "Jungle Egg", prices = {["default"] = 3460.34}},
    ["rbxassetid://10321884333"] = {name = "Japan Egg", prices = {["default"] = 19.67}},
    ["rbxassetid://11109117895"] = {name = "Diamond Amazon", prices = {["default"] = 264.78, ["Fly"] = 325.14, ["Ride"] = 213.93, ["Fly|Ride"] = 297.56, ["Neon|Ride"] = 1694.26, ["Neon|Fly|Ride"] = 1701.42}},
    ["rbxassetid://102144672439627"] = {name = "Berry Cool Cube", prices = {["default"] = 19.07, ["Fly"] = 131.35, ["Ride"] = 36.75, ["Fly|Ride"] = 141.94, ["Neon"] = 91.2, ["Neon|Ride"] = 137.68, ["Neon|Fly|Ride"] = 202.96, ["Mega"] = 454.42, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 467.25}},
    ["rbxassetid://17183502626"] = {name = "Garden Egg", prices = {["default"] = 13.13}},
    ["rbxassetid://16722909609"] = {name = "Striped Eggy", prices = {["default"] = 7.56, ["Ride"] = 26.23, ["Neon"] = 262.5, ["Neon|Ride"] = 249.38, ["Mega"] = 386.59, ["Mega|Fly"] = 844.34, ["Mega|Fly|Ride"] = 850.71}},
    ["rbxassetid://4440866155"] = {name = "Farm Egg", prices = {["default"] = 2231.25}},
    ["rbxassetid://88361277330582"] = {name = "Naughty Mistletroll", prices = {["default"] = 82.62, ["Ride"] = 144.69, ["Fly|Ride"] = 289.5, ["Neon"] = 396.14, ["Neon|Ride"] = 396.04, ["Neon|Fly|Ride"] = 840, ["Mega|Fly|Ride"] = 1234.98}},
    ["rbxassetid://12778919221"] = {name = "Yule Log Dog", prices = {["default"] = 67.57, ["Ride"] = 92.3, ["Fly|Ride"] = 149.63, ["Neon"] = 275.39, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 695.47, ["Mega|Ride"] = 1020.87, ["Mega|Fly|Ride"] = 998.82}},
    ["rbxassetid://13104112588"] = {name = "Owlbear", prices = {["default"] = 157.35, ["Ride"] = 157.5, ["Fly|Ride"] = 207.38, ["Neon"] = 800.1, ["Neon|Ride"] = 833.38, ["Neon|Fly|Ride"] = 786.19, ["Mega|Fly|Ride"] = 2821.88}},
    ["rbxassetid://11192035130"] = {name = "Undead Jousting Horse", prices = {["default"] = 924.2, ["Fly"] = 2541.99, ["Ride"] = 935.39, ["Fly|Ride"] = 853.12, ["Neon|Fly|Ride"] = 3281.25, ["Mega|Fly|Ride"] = 17014.13}},
    ["rbxassetid://106575933009346"] = {name = "Fairytale Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://96044273915258"] = {name = "Endangered Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://129993159377616"] = {name = "Peahen", prices = {["default"] = 13.22, ["Ride"] = 42.38, ["Fly|Ride"] = 84.75, ["Neon"] = 99.17, ["Neon|Ride"] = 273.78, ["Neon|Fly|Ride"] = 437.07, ["Mega"] = 925.95, ["Mega|Ride"] = 472.5, ["Mega|Fly|Ride"] = 709.29}},
    ["rbxassetid://12732812236"] = {name = "Tio De Nadal", prices = {["default"] = 367.5, ["Fly"] = 2100, ["Ride"] = 444.87, ["Fly|Ride"] = 845.22, ["Neon"] = 2499.63, ["Neon|Ride"] = 2153.83, ["Neon|Fly|Ride"] = 2552.13, ["Mega|Fly|Ride"] = 9925.62}},
    ["rbxassetid://13936755787"] = {name = "Wrapped Doll", prices = {["default"] = 39.38}},
    ["rbxassetid://136441478335419"] = {name = "Emberlight", prices = {["default"] = 13.13, ["Ride"] = 28.88, ["Fly|Ride"] = 106.12, ["Neon"] = 49.5, ["Neon|Ride"] = 148.26, ["Neon|Fly|Ride"] = 309.04, ["Mega"] = 318.57, ["Mega|Ride"] = 420.05, ["Mega|Fly|Ride"] = 445.05}},
    ["rbxassetid://17120184484"] = {name = "Rosy Maple Moth", prices = {["default"] = 3.93, ["Fly"] = 346.04, ["Ride"] = 30, ["Fly|Ride"] = 65.63, ["Neon"] = 42.38, ["Neon|Ride"] = 63, ["Neon|Fly|Ride"] = 127.62, ["Mega"] = 269.07, ["Mega|Ride"] = 247.7, ["Mega|Fly|Ride"] = 345.19}},
    ["rbxassetid://15932251755"] = {name = "Royal Desert Egg", prices = {["default"] = 68.25}},
    ["rbxassetid://8143039289"] = {name = "Golden Walrus", prices = {["default"] = 17.78, ["Ride"] = 19.67, ["Fly|Ride"] = 95.34, ["Neon"] = 154.55, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 212.68, ["Mega"] = 824.14, ["Mega|Ride"] = 1205.89, ["Mega|Fly|Ride"] = 694.46}},
    ["rbxassetid://12187391973"] = {name = "Firefly", prices = {["default"] = 27.64, ["Fly"] = 26.25, ["Ride"] = 26.25, ["Fly|Ride"] = 59.07, ["Neon"] = 119.69, ["Neon|Fly"] = 139.79, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 207.25, ["Mega"] = 978.32, ["Mega|Ride"] = 820.96, ["Mega|Fly|Ride"] = 643.13}},
    ["rbxassetid://3743647944"] = {name = "Parrot", prices = {["default"] = 8072.97, ["Fly"] = 12993.75, ["Ride"] = 5511.19, ["Fly|Ride"] = 4854.92, ["Neon|Ride"] = 14119.43, ["Neon|Fly|Ride"] = 9419.82, ["Mega|Fly|Ride"] = 30712.1}},
    ["rbxassetid://128454622445076"] = {name = "Dimension Drifter", prices = {["default"] = 6.39, ["Fly"] = 42.2, ["Ride"] = 21.67, ["Fly|Ride"] = 60.38, ["Neon"] = 32.82, ["Neon|Fly"] = 136.03, ["Neon|Ride"] = 69.18, ["Neon|Fly|Ride"] = 105, ["Mega"] = 539.15, ["Mega|Ride"] = 283.95, ["Mega|Fly|Ride"] = 424.91}},
    ["rbxassetid://15931761708"] = {name = "Desert Egg", prices = {["default"] = 21.73}},
    ["rbxassetid://17747001377"] = {name = "Majestic Pony", prices = {["default"] = 89.77, ["Ride"] = 141.94, ["Fly|Ride"] = 141.94, ["Neon"] = 706.47, ["Neon|Ride"] = 420, ["Neon|Fly|Ride"] = 517.13, ["Mega"] = 2231.25, ["Mega|Fly|Ride"] = 1917.24}},
    ["rbxassetid://94487786469241"] = {name = "Vanilla Penguin", prices = {["default"] = 60.38, ["Fly"] = 105.93, ["Ride"] = 89.36, ["Fly|Ride"] = 131.25, ["Neon"] = 327.6, ["Neon|Ride"] = 248.87, ["Neon|Fly|Ride"] = 315, ["Mega|Ride"] = 1127.2, ["Mega|Fly|Ride"] = 1043.87}},
    ["rbxassetid://6498256211"] = {name = "Octopus", prices = {["default"] = 28.62, ["Fly"] = 70.88, ["Ride"] = 25.36, ["Fly|Ride"] = 53.82, ["Neon"] = 127.11, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 154.44, ["Mega"] = 590.63, ["Mega|Ride"] = 692.28, ["Mega|Fly|Ride"] = 564}},
    ["rbxassetid://110654583245787"] = {name = "Sea Turtle", prices = {["default"] = 3.67, ["Fly"] = 84.98, ["Ride"] = 21, ["Fly|Ride"] = 76.28, ["Neon"] = 14.69, ["Neon|Fly"] = 154.47, ["Neon|Ride"] = 49.18, ["Neon|Fly|Ride"] = 135.93, ["Mega"] = 91.88, ["Mega|Fly"] = 918.75, ["Mega|Ride"] = 141.37, ["Mega|Fly|Ride"] = 266.37}},
    ["rbxassetid://8596147681"] = {name = "Squid", prices = {["default"] = 11.8, ["Fly"] = 127.11, ["Ride"] = 24.05, ["Fly|Ride"] = 110.92, ["Neon"] = 56.43, ["Neon|Ride"] = 95.31, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 355.19, ["Mega|Ride"] = 395.79, ["Mega|Fly|Ride"] = 486.71}},
    ["rbxassetid://9226723356"] = {name = "Winged Horse", prices = {["default"] = 20.98, ["Fly"] = 27.69, ["Ride"] = 23.62, ["Fly|Ride"] = 41.32, ["Neon"] = 127.11, ["Neon|Fly"] = 169.44, ["Neon|Ride"] = 77.24, ["Neon|Fly|Ride"] = 105, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://4733386633"] = {name = "Aussie Egg", prices = {["default"] = 198.65}},
    ["rbxassetid://121951206021245"] = {name = "Kiwi Kiwi", prices = {["default"] = 7.86, ["Ride"] = 190.66, ["Fly|Ride"] = 706.47, ["Neon"] = 127.11, ["Neon|Fly|Ride"] = 277.79, ["Mega"] = 462.59, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 634.33}},
    ["rbxassetid://9602676771"] = {name = "Diamond Albatross", prices = {["default"] = 130.28, ["Fly"] = 104.86, ["Ride"] = 423.67, ["Fly|Ride"] = 87.94, ["Neon|Ride"] = 1418.57}},
    ["rbxassetid://79965389436178"] = {name = "Sushi Penguin", prices = {["default"] = 43.32, ["Fly"] = 138.76, ["Ride"] = 77.44, ["Fly|Ride"] = 200.68, ["Neon"] = 174.57, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 325.41, ["Mega"] = 656.25, ["Mega|Ride"] = 914.52, ["Mega|Fly|Ride"] = 850.5}},
    ["rbxassetid://126930507653265"] = {name = "Grim Dragon", prices = {["default"] = 596.4, ["Fly"] = 634.23, ["Ride"] = 556.5, ["Fly|Ride"] = 630, ["Neon|Ride"] = 2100, ["Neon|Fly|Ride"] = 1575, ["Mega|Fly|Ride"] = 7086.39}},
    ["rbxassetid://87328715505907"] = {name = "Silverback Gorilla", prices = {["default"] = 169.58, ["Ride"] = 211.4, ["Fly|Ride"] = 307.95, ["Neon"] = 1343.29, ["Neon|Ride"] = 829.17, ["Neon|Fly|Ride"] = 815.62, ["Mega"] = 8365.64, ["Mega|Fly|Ride"] = 4665.08}},
    ["rbxassetid://12733311267"] = {name = "Fool Egg", prices = {["default"] = 79.46}},
    ["rbxassetid://139472202653768"] = {name = "Admin Abuse Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://8938702589"] = {name = "Hawk", prices = {["default"] = 8.49, ["Fly"] = 27.56, ["Ride"] = 22.65, ["Fly|Ride"] = 59.07, ["Neon"] = 45.94, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 85.09, ["Mega|Ride"] = 420.05, ["Mega|Fly|Ride"] = 439.83}},
    ["rbxassetid://8938703243"] = {name = "Fallow Deer", prices = {["default"] = 328.13, ["Fly"] = 567.25, ["Ride"] = 367.5, ["Fly|Ride"] = 397.69, ["Neon|Ride"] = 1443.75, ["Neon|Fly|Ride"] = 1048.69, ["Mega|Fly|Ride"] = 3148.69}},
    ["rbxassetid://4822753124"] = {name = "Diamond Egg", prices = {["default"] = 11.54}},
    ["rbxassetid://114823420678686"] = {name = "Dragonfruit Fox", prices = {["default"] = 46.56, ["Fly"] = 169.49, ["Ride"] = 120.73, ["Fly|Ride"] = 200.82, ["Neon"] = 326.82, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 354.38, ["Neon|Fly|Ride"] = 387.19, ["Mega"] = 1311.19, ["Mega|Ride"] = 1181.25, ["Mega|Fly|Ride"] = 1250.82}},
    ["rbxassetid://102844319137806"] = {name = "Pineapple Owl", prices = {["default"] = 161.26, ["Ride"] = 133.56, ["Fly|Ride"] = 170.63, ["Neon"] = 1036.92, ["Neon|Fly"] = 1057.87, ["Neon|Ride"] = 1057.87, ["Neon|Fly|Ride"] = 1133.58}},
    ["rbxassetid://82296650763619"] = {name = "Angus Bull", prices = {["default"] = 3.89, ["Fly"] = 105.93, ["Ride"] = 21.11, ["Fly|Ride"] = 92.16, ["Neon"] = 21, ["Neon|Ride"] = 48.92, ["Mega"] = 142.51, ["Mega|Ride"] = 236.09, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://12917347755"] = {name = "Sunrise Duckling", prices = {["default"] = 13.91, ["Fly"] = 58.26, ["Ride"] = 24.92, ["Fly|Ride"] = 78.39, ["Neon"] = 86.86, ["Neon|Ride"] = 115.24, ["Neon|Fly|Ride"] = 131.14, ["Mega|Ride"] = 582.74, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://139217275750567"] = {name = "Winter Buck", prices = {["default"] = 11.08, ["Ride"] = 36.11, ["Fly|Ride"] = 92.28, ["Neon"] = 164.07, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 158.81, ["Mega"] = 315, ["Mega|Ride"] = 398.1, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://114331718573822"] = {name = "Mochi Meow", prices = {["default"] = 4.54, ["Fly"] = 338.94, ["Ride"] = 28.88, ["Fly|Ride"] = 103.81, ["Neon"] = 19.07, ["Neon|Ride"] = 49.35, ["Neon|Fly|Ride"] = 163.61, ["Mega"] = 104.89, ["Mega|Fly"] = 258.57, ["Mega|Ride"] = 163.64, ["Mega|Fly|Ride"] = 224.46}},
    ["rbxassetid://112560568221286"] = {name = "Strawberry Penguin", prices = {["default"] = 328.13, ["Fly"] = 418.39, ["Ride"] = 315, ["Fly|Ride"] = 315, ["Neon|Ride"] = 1603.88, ["Neon|Fly|Ride"] = 1704.94}},
    ["rbxassetid://116818749091454"] = {name = "Dango Penguins", prices = {["default"] = 36.67, ["Fly"] = 190.64, ["Ride"] = 100.56, ["Fly|Ride"] = 183.75, ["Neon"] = 262.5, ["Neon|Ride"] = 341.25, ["Neon|Fly|Ride"] = 366.19, ["Mega"] = 874.13, ["Mega|Ride"] = 1115.63, ["Mega|Fly|Ride"] = 1043.44}},
    ["rbxassetid://12480100169"] = {name = "Tree Kangaroo", prices = {["default"] = 65.55, ["Fly"] = 167.45, ["Ride"] = 77.44, ["Fly|Ride"] = 115.5, ["Neon|Ride"] = 288.75, ["Neon|Fly|Ride"] = 387.45, ["Mega"] = 1605.36, ["Mega|Ride"] = 1651.65, ["Mega|Fly|Ride"] = 1268.33}},
    ["rbxassetid://75106733244906"] = {name = "Golden Hummingbird", prices = {["default"] = 14.95, ["Fly"] = 65.63, ["Ride"] = 31.15, ["Fly|Ride"] = 278.58, ["Neon"] = 113.34, ["Neon|Ride"] = 585.58, ["Mega|Fly|Ride"] = 694.46}},
    ["rbxassetid://76354526914534"] = {name = "Frostclaw", prices = {["default"] = 15.75, ["Ride"] = 45.83, ["Fly|Ride"] = 104.87, ["Neon"] = 83.69, ["Neon|Ride"] = 84.73, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 313.69, ["Mega|Fly"] = 525, ["Mega|Ride"] = 353.07, ["Mega|Fly|Ride"] = 462.98}},
    ["rbxassetid://121712578077668"] = {name = "Blue Whale", prices = {["default"] = 2.1, ["Fly"] = 26.24, ["Ride"] = 16.94, ["Fly|Ride"] = 63.56, ["Neon"] = 15.75, ["Neon|Fly"] = 50.85, ["Neon|Ride"] = 42.37, ["Neon|Fly|Ride"] = 97.13, ["Mega"] = 90.28, ["Mega|Fly"] = 185.2, ["Mega|Ride"] = 103.95, ["Mega|Fly|Ride"] = 216.57}},
    ["rbxassetid://76035105070441"] = {name = "Fairy Bat Dragon", prices = {["default"] = 787.5, ["Fly"] = 938.79, ["Ride"] = 742.61, ["Fly|Ride"] = 787.5, ["Neon"] = 3075.85, ["Neon|Ride"] = 1837.5, ["Neon|Fly|Ride"] = 1933.32, ["Mega"] = 7798.87, ["Mega|Fly|Ride"] = 6173.68}},
    ["rbxassetid://105346917979221"] = {name = "Aurora Fox", prices = {["default"] = 131.25, ["Fly"] = 254.21, ["Ride"] = 209.99, ["Fly|Ride"] = 233.63, ["Neon"] = 847.33, ["Neon|Ride"] = 928.71, ["Neon|Fly|Ride"] = 892.5, ["Mega"] = 10633.84, ["Mega|Ride"] = 5864.65, ["Mega|Fly|Ride"] = 2924.32}},
    ["rbxassetid://120475294381736"] = {name = "Glormy Hound", prices = {["default"] = 65.63, ["Fly"] = 115.35, ["Ride"] = 89.25, ["Fly|Ride"] = 137.82, ["Neon"] = 282.8, ["Neon|Ride"] = 307.1, ["Neon|Fly|Ride"] = 459.38, ["Mega|Ride"] = 1224.57, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://15570696642"] = {name = "Glacier Kitsune", prices = {["default"] = 112.54, ["Fly"] = 312.88, ["Ride"] = 141.94, ["Fly|Ride"] = 162.74, ["Neon"] = 762.61, ["Neon|Fly|Ride"] = 522.13, ["Mega"] = 5672.09, ["Mega|Fly|Ride"] = 2099.99}},
    ["rbxassetid://16548792521"] = {name = "Golden Hamster", prices = {["default"] = 22.32, ["Ride"] = 22.3, ["Fly|Ride"] = 75.22, ["Neon"] = 157.5, ["Neon|Ride"] = 95.31, ["Neon|Fly|Ride"] = 305.82, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 686.44}},
    ["rbxassetid://12935498875"] = {name = "Field Mouse", prices = {["default"] = 216.57, ["Ride"] = 312.46, ["Fly|Ride"] = 315, ["Neon"] = 847.33, ["Neon|Ride"] = 918.08, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 3150}},
    ["rbxassetid://16548793509"] = {name = "Diamond Hamster", prices = {["default"] = 64.32, ["Fly"] = 105, ["Ride"] = 105, ["Neon|Ride"] = 288.75, ["Mega|Fly|Ride"] = 1938.19}},
    ["rbxassetid://78823655016197"] = {name = "Jekyll Hydra", prices = {["default"] = 1181.25, ["Ride"] = 1115.62, ["Fly|Ride"] = 1147.53, ["Neon"] = 13125, ["Neon|Ride"] = 12760.6, ["Neon|Fly|Ride"] = 3936.19, ["Mega"] = 51042.37, ["Mega|Fly|Ride"] = 16303.8}},
    ["rbxassetid://96735424372947"] = {name = "Glormy Dolphin", prices = {["default"] = 7.61, ["Fly"] = 57.21, ["Ride"] = 31.49, ["Fly|Ride"] = 81.4, ["Neon"] = 38.9, ["Neon|Fly"] = 105.91, ["Neon|Ride"] = 57.83, ["Neon|Fly|Ride"] = 126.53, ["Mega"] = 235.2, ["Mega|Ride"] = 223.13, ["Mega|Fly|Ride"] = 366.19}},
    ["rbxassetid://16898331554"] = {name = "Princess Capuchin Monkey", prices = {["default"] = 36.42, ["Fly"] = 141.94, ["Ride"] = 53.13, ["Fly|Ride"] = 142.33, ["Neon"] = 315, ["Neon|Ride"] = 237.57, ["Neon|Fly|Ride"] = 567.87, ["Mega"] = 1019.69, ["Mega|Fly|Ride"] = 1051.75}},
    ["rbxassetid://4315743450"] = {name = "Queen Bee", prices = {["default"] = 59.04, ["Fly"] = 66.92, ["Ride"] = 60.64, ["Fly|Ride"] = 68.25, ["Neon|Ride"] = 354.62, ["Neon|Fly|Ride"] = 325.5, ["Mega|Fly|Ride"] = 1279.69}},
    ["rbxassetid://5067924789"] = {name = "Monkey King", prices = {["default"] = 1918.88, ["Ride"] = 918.3, ["Fly|Ride"] = 917.67, ["Neon|Fly|Ride"] = 4253.54, ["Mega|Fly|Ride"] = 15750}},
    ["rbxassetid://10284283561"] = {name = "Black-Chested Pheasant", prices = {["default"] = 315, ["Ride"] = 421.56, ["Fly|Ride"] = 362.24, ["Neon|Ride"] = 1694.26, ["Neon|Fly|Ride"] = 1260, ["Mega|Fly|Ride"] = 7562.58}},
    ["rbxassetid://15504845135"] = {name = "Candy Hare", prices = {["default"] = 85.32, ["Fly"] = 209.84, ["Ride"] = 128.31, ["Fly|Ride"] = 214.52, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 525, ["Mega"] = 2430.6, ["Mega|Ride"] = 2085.32, ["Mega|Fly|Ride"] = 1785}},
    ["rbxassetid://11758575657"] = {name = "Lunar Moon Bear", prices = {["default"] = 7.87, ["Fly"] = 70.97, ["Ride"] = 21.2, ["Fly|Ride"] = 60.37, ["Neon"] = 47.62, ["Neon|Ride"] = 115.27, ["Neon|Fly|Ride"] = 93.49, ["Mega"] = 462.98, ["Mega|Fly|Ride"] = 616.88}},
    ["rbxassetid://10318105392"] = {name = "Green Butterfly", prices = {["default"] = 31.48, ["Fly"] = 42.03, ["Ride"] = 39.79, ["Fly|Ride"] = 72.85, ["Neon"] = 184.31, ["Neon|Fly"] = 282.75, ["Neon|Ride"] = 133.02, ["Neon|Fly|Ride"] = 171.14, ["Mega"] = 2077.69, ["Mega|Ride"] = 1212.27, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://84813815094145"] = {name = "Mermicorn", prices = {["default"] = 845.25, ["Ride"] = 884.63, ["Fly|Ride"] = 857.72, ["Neon|Ride"] = 2362.5, ["Neon|Fly|Ride"] = 2821.88, ["Mega|Fly|Ride"] = 13581.16}},
    ["rbxassetid://4507163112"] = {name = "Christmas Egg", prices = {["default"] = 826.88}},
    ["rbxassetid://14689005829"] = {name = "Blazing Lion", prices = {["default"] = 3412.5, ["Ride"] = 4024.81, ["Fly|Ride"] = 3553.61, ["Neon|Ride"] = 19557.3, ["Neon|Fly|Ride"] = 21551.59, ["Mega|Fly|Ride"] = 77982.11}},
    ["rbxassetid://123647431892215"] = {name = "Hero Gibbon", prices = {["default"] = 157.22, ["Fly"] = 210.71, ["Ride"] = 461.33, ["Fly|Ride"] = 379.32, ["Neon"] = 838.69, ["Neon|Ride"] = 1229.91, ["Neon|Fly|Ride"] = 838.69, ["Mega"] = 6380.31, ["Mega|Fly|Ride"] = 3248.44}},
    ["rbxassetid://106457467498193"] = {name = "Scorching Kaijunior", prices = {["default"] = 64.32, ["Ride"] = 104.9, ["Fly|Ride"] = 131.25, ["Neon"] = 367.55, ["Neon|Ride"] = 368.51, ["Neon|Fly|Ride"] = 393.53, ["Mega|Ride"] = 2124.66, ["Mega|Fly|Ride"] = 3086.85}},
    ["rbxassetid://10926054030"] = {name = "Chimera", prices = {["default"] = 10.61, ["Fly"] = 42.49, ["Ride"] = 24.75, ["Fly|Ride"] = 72.19, ["Neon"] = 60.93, ["Neon|Ride"] = 57.2, ["Neon|Fly|Ride"] = 208.36, ["Mega"] = 509.38, ["Mega|Ride"] = 482.79, ["Mega|Fly|Ride"] = 618.08}},
    ["rbxassetid://9490242683"] = {name = "Golden King Penguin", prices = {["default"] = 19.07, ["Fly"] = 32.29, ["Ride"] = 19.69, ["Fly|Ride"] = 52.5, ["Neon"] = 83.69, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 242.46, ["Mega"] = 1312.5, ["Mega|Ride"] = 679.42, ["Mega|Fly|Ride"] = 630.84}},
    ["rbxassetid://17119623510"] = {name = "Mushroom Friend", prices = {["default"] = 14.31, ["Fly"] = 38.14, ["Ride"] = 27.87, ["Fly|Ride"] = 105, ["Neon"] = 87.93, ["Neon|Ride"] = 117.56, ["Neon|Fly|Ride"] = 145.06, ["Mega|Ride"] = 439.57, ["Mega|Fly|Ride"] = 504.8}},
    ["rbxassetid://17174656536"] = {name = "Golden Tortoise Beetle", prices = {["default"] = 3.41, ["Fly"] = 39.38, ["Ride"] = 18.38, ["Fly|Ride"] = 65.63, ["Neon"] = 15.74, ["Neon|Fly"] = 154.47, ["Neon|Ride"] = 38.27, ["Neon|Fly|Ride"] = 155.97, ["Mega"] = 308.39, ["Mega|Fly|Ride"] = 305.21}},
    ["rbxassetid://84310117840681"] = {name = "Super Saru", prices = {["default"] = 23.71, ["Ride"] = 32.81, ["Fly|Ride"] = 169.49, ["Neon"] = 139.5, ["Neon|Ride"] = 154.47, ["Neon|Fly|Ride"] = 350.94, ["Mega"] = 584.88, ["Mega|Ride"] = 656.25, ["Mega|Fly|Ride"] = 631.66}},
    ["rbxassetid://77177643028234"] = {name = "Phantom Dragon", prices = {["default"] = 189, ["Fly"] = 208.31, ["Ride"] = 211.32, ["Fly|Ride"] = 299.86, ["Neon"] = 984.69, ["Neon|Fly"] = 861.06, ["Neon|Ride"] = 761.25, ["Neon|Fly|Ride"] = 753.38, ["Mega"] = 4821.38, ["Mega|Ride"] = 4253.54, ["Mega|Fly|Ride"] = 3018.75}},
    ["rbxassetid://6245080265"] = {name = "Metal Ox", prices = {["default"] = 2.1, ["Fly"] = 18.47, ["Ride"] = 15.74, ["Fly|Ride"] = 33.91, ["Neon"] = 15.9, ["Neon|Fly"] = 63.55, ["Neon|Ride"] = 26.23, ["Neon|Fly|Ride"] = 61.41, ["Mega"] = 156.19, ["Mega|Ride"] = 142.51, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://3181728194"] = {name = "Unicorn", prices = {["default"] = 34.13, ["Fly"] = 92.67, ["Ride"] = 64.22, ["Fly|Ride"] = 115.5, ["Neon"] = 164.07, ["Neon|Fly"] = 276.19, ["Neon|Ride"] = 181.42, ["Neon|Fly|Ride"] = 223.13, ["Mega"] = 498.75, ["Mega|Ride"] = 522.38, ["Mega|Fly|Ride"] = 522.25}},
    ["rbxassetid://4708551322"] = {name = "Turtle", prices = {["default"] = 761.24, ["Ride"] = 786.19, ["Fly|Ride"] = 737.63, ["Neon|Ride"] = 1548.75, ["Neon|Fly|Ride"] = 1430.63, ["Mega|Fly|Ride"] = 3504.38}},
    ["rbxassetid://5721844281"] = {name = "T-Rex", prices = {["default"] = 31.16, ["Fly"] = 107.63, ["Ride"] = 30.19, ["Fly|Ride"] = 81.38, ["Neon"] = 211.84, ["Neon|Fly"] = 461.08, ["Neon|Ride"] = 126.05, ["Neon|Fly|Ride"] = 172.81, ["Mega"] = 1575, ["Mega|Ride"] = 895.13, ["Mega|Fly|Ride"] = 772.02}},
    ["rbxassetid://16127039676"] = {name = "Midnight Dragon", prices = {["default"] = 196.88, ["Fly"] = 324.08, ["Ride"] = 177.68, ["Fly|Ride"] = 259.88, ["Neon"] = 1412.93, ["Neon|Ride"] = 1229.91, ["Neon|Fly|Ride"] = 994.88, ["Mega|Fly|Ride"] = 4162.09}},
    ["rbxassetid://7734925172"] = {name = "Halloween White Ghost Dragon", prices = {["default"] = 84.74, ["Fly"] = 126.04, ["Ride"] = 104.99, ["Fly|Ride"] = 131.25, ["Neon"] = 635.51, ["Neon|Fly"] = 643.82, ["Neon|Ride"] = 615.55, ["Neon|Fly|Ride"] = 439.69, ["Mega|Fly|Ride"] = 2100}},
    ["rbxassetid://18508016126"] = {name = "Bush Elephant", prices = {["default"] = 485.63, ["Ride"] = 551.25, ["Fly|Ride"] = 803.92, ["Neon|Ride"] = 2305.34, ["Neon|Fly|Ride"] = 1923.95, ["Mega|Fly|Ride"] = 8486.2}},
    ["rbxassetid://78218981883168"] = {name = "Coconut Friend", prices = {["default"] = 14.43, ["Fly"] = 85.36, ["Ride"] = 39.38, ["Neon"] = 52.5, ["Neon|Fly"] = 184.26, ["Neon|Ride"] = 98.44, ["Neon|Fly|Ride"] = 142.51, ["Mega"] = 225.23, ["Mega|Ride"] = 233.63, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://4184878050"] = {name = "Evil Unicorn", prices = {["default"] = 3281.25, ["Ride"] = 4068.75, ["Fly|Ride"] = 2724.42, ["Neon"] = 14608.77, ["Neon|Fly|Ride"] = 6168.75, ["Mega|Fly|Ride"] = 25058.25}},
    ["rbxassetid://103896000727935"] = {name = "Aestus", prices = {["default"] = 49.88, ["Fly"] = 112.88, ["Ride"] = 70.12, ["Fly|Ride"] = 117.58, ["Neon"] = 312.46, ["Neon|Fly"] = 676.64, ["Neon|Ride"] = 422.51, ["Neon|Fly|Ride"] = 312.15, ["Mega|Ride"] = 2339.46, ["Mega|Fly|Ride"] = 1512.46}},
    ["rbxassetid://9922229151"] = {name = "Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 38.14, ["Ride"] = 18.04, ["Fly|Ride"] = 59.33, ["Neon"] = 15.75, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 26.51, ["Neon|Fly|Ride"] = 77.57, ["Mega"] = 91.86, ["Mega|Fly"] = 452.82, ["Mega|Ride"] = 118.06, ["Mega|Fly|Ride"] = 199.94}},
    ["rbxassetid://82820245821381"] = {name = "Temple Friend", prices = {["default"] = 2.63, ["Fly"] = 70.97, ["Ride"] = 27.61, ["Fly|Ride"] = 119.69, ["Neon"] = 17.07, ["Neon|Ride"] = 33.91, ["Neon|Fly|Ride"] = 141.91, ["Mega"] = 108.68, ["Mega|Ride"] = 163.52, ["Mega|Fly|Ride"] = 227.57}},
    ["rbxassetid://6404812861"] = {name = "Diamond Ladybug", prices = {["default"] = 36.02, ["Fly"] = 39.38, ["Ride"] = 37.01, ["Fly|Ride"] = 45.94, ["Neon|Ride"] = 236.15, ["Neon|Fly|Ride"] = 210, ["Mega|Fly|Ride"] = 1155}},
    ["rbxassetid://107535752953647"] = {name = "Strawberry Tortle", prices = {["default"] = 433.13, ["Fly"] = 684.84, ["Ride"] = 498.75, ["Fly|Ride"] = 572.25, ["Neon|Ride"] = 4894.26, ["Neon|Fly|Ride"] = 2623.88, ["Mega"] = 11909.89, ["Mega|Fly|Ride"] = 12760.6}},
    ["rbxassetid://95844539868957"] = {name = "Amethyst Penguin", prices = {["default"] = 3018.75, ["Ride"] = 4005.75, ["Fly|Ride"] = 3921.75}},
    ["rbxassetid://6240249282"] = {name = "Guardian Lion", prices = {["default"] = 15.74, ["Fly"] = 40.19, ["Ride"] = 19.69, ["Fly|Ride"] = 42.4, ["Neon"] = 113.34, ["Neon|Ride"] = 141.9, ["Neon|Fly|Ride"] = 115.5, ["Mega"] = 2552.13, ["Mega|Ride"] = 2027.82, ["Mega|Fly|Ride"] = 594.93}},
    ["rbxassetid://11496077150"] = {name = "Ice Moth Dragon", prices = {["default"] = 9.18, ["Fly"] = 31.26, ["Ride"] = 23.15, ["Fly|Ride"] = 76.62, ["Neon"] = 65.76, ["Neon|Fly"] = 124.69, ["Neon|Ride"] = 57.2, ["Neon|Fly|Ride"] = 104.99, ["Mega"] = 420.76, ["Mega|Ride"] = 425.36, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://5862774166"] = {name = "Skele-Rex", prices = {["default"] = 41.01, ["Fly"] = 59.83, ["Ride"] = 46.04, ["Fly|Ride"] = 76.06, ["Neon"] = 184.84, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 262.5, ["Mega|Ride"] = 850.71, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://11773429123"] = {name = "Nessie", prices = {["default"] = 170.63, ["Fly"] = 203.02, ["Ride"] = 184.86, ["Fly|Ride"] = 244.13, ["Neon"] = 770.02, ["Neon|Ride"] = 918.75, ["Neon|Fly|Ride"] = 751.83, ["Mega"] = 10633.84, ["Mega|Fly|Ride"] = 3084.38}},
    ["rbxassetid://121782270350526"] = {name = "Dark Choccybunny", prices = {["default"] = 3.91, ["Ride"] = 23.16, ["Fly|Ride"] = 154.55, ["Neon"] = 17.07, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 98.44, ["Neon|Fly|Ride"] = 113.79, ["Mega"] = 91.88, ["Mega|Ride"] = 169, ["Mega|Fly|Ride"] = 327.48}},
    ["rbxassetid://129591977577854"] = {name = "Ballet Swan", prices = {["default"] = 170.63, ["Fly"] = 230.68, ["Ride"] = 170.62, ["Fly|Ride"] = 196.88, ["Neon"] = 769.26, ["Neon|Fly"] = 960.44, ["Neon|Ride"] = 711.38, ["Neon|Fly|Ride"] = 746.82, ["Mega"] = 3464.52, ["Mega|Ride"] = 3232.69, ["Mega|Fly|Ride"] = 2559.38}},
    ["rbxassetid://9669227320"] = {name = "Zodiac Minion Chick", prices = {["default"] = 2.1, ["Fly"] = 25.39, ["Ride"] = 18.47, ["Fly|Ride"] = 43.55, ["Neon"] = 15.74, ["Neon|Ride"] = 31.14, ["Neon|Fly|Ride"] = 72.19, ["Mega"] = 164.07, ["Mega|Ride"] = 142.35, ["Mega|Fly|Ride"] = 231.5}},
    ["rbxassetid://13462536955"] = {name = "Caelum Cervi", prices = {["default"] = 240.19, ["Fly"] = 269.28, ["Ride"] = 223.13, ["Fly|Ride"] = 275.63, ["Neon"] = 1139.67, ["Neon|Fly|Ride"] = 1120.83, ["Mega"] = 10633.84, ["Mega|Fly|Ride"] = 4253.54}},
    ["rbxassetid://10137833794"] = {name = "Green-Chested Pheasant", prices = {["default"] = 11.55, ["Fly"] = 63, ["Ride"] = 21.2, ["Fly|Ride"] = 67.8, ["Neon"] = 95.34, ["Neon|Fly"] = 292.8, ["Neon|Ride"] = 84.73, ["Neon|Fly|Ride"] = 142.51, ["Mega"] = 482.79, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 532.3}},
    ["rbxassetid://16994954002"] = {name = "Brachiosaurus", prices = {["default"] = 2.1, ["Ride"] = 21.25, ["Fly|Ride"] = 32.82, ["Neon"] = 7.29, ["Neon|Fly"] = 170.63, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 57.23, ["Mega|Fly"] = 118.06, ["Mega|Ride"] = 91.8, ["Mega|Fly|Ride"] = 173.35}},
    ["rbxassetid://121938982134212"] = {name = "Gecko Ducky", prices = {["default"] = 2.1, ["Ride"] = 42.38, ["Neon"] = 3.94, ["Neon|Ride"] = 31.14, ["Mega"] = 16.79, ["Mega|Fly|Ride"] = 319.03}},
    ["rbxassetid://17649624018"] = {name = "Kid Goat", prices = {["default"] = 2.1, ["Ride"] = 39.37, ["Fly|Ride"] = 101.07, ["Neon"] = 8.49, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 106.36, ["Mega"] = 52.48, ["Mega|Fly"] = 202183.05, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 199.5}},
    ["rbxassetid://4440867127"] = {name = "Chicken", prices = {["default"] = 49.8, ["Fly"] = 85.36, ["Ride"] = 90.56, ["Fly|Ride"] = 185.95, ["Neon"] = 317.77, ["Neon|Ride"] = 229.69, ["Neon|Fly|Ride"] = 315, ["Mega|Fly|Ride"] = 1332.19}},
    ["rbxassetid://5721844165"] = {name = "Tasmanian Tiger", prices = {["default"] = 2.1, ["Fly"] = 45.82, ["Ride"] = 19.07, ["Fly|Ride"] = 141.94, ["Neon"] = 5.25, ["Neon|Ride"] = 15.72, ["Neon|Fly|Ride"] = 106.36, ["Mega"] = 129.94, ["Mega|Ride"] = 142.51, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://14146063876"] = {name = "Cockroach", prices = {["default"] = 13.13, ["Ride"] = 62.62, ["Fly|Ride"] = 80.52, ["Neon"] = 71.22, ["Neon|Ride"] = 196.88, ["Mega"] = 297.94, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 531.7}},
    ["rbxassetid://135555287601448"] = {name = "Rubber Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 84.73, ["Neon|Fly|Ride"] = 241.24, ["Mega"] = 11.69, ["Mega|Fly"] = 92.61, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 96.48}},
    ["rbxassetid://9664487060"] = {name = "Ant", prices = {["default"] = 2.1, ["Fly"] = 15.11, ["Ride"] = 15.89, ["Fly|Ride"] = 36.03, ["Neon"] = 2.1, ["Neon|Fly"] = 13.13, ["Neon|Ride"] = 13.13, ["Neon|Fly|Ride"] = 37.05, ["Mega"] = 10.48, ["Mega|Fly"] = 15.74, ["Mega|Ride"] = 14.44, ["Mega|Fly|Ride"] = 53.82}},
    ["rbxassetid://3293758505"] = {name = "Otter", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 15.9, ["Fly|Ride"] = 43.84, ["Neon"] = 2.1, ["Neon|Fly"] = 39.35, ["Neon|Ride"] = 14.91, ["Neon|Fly|Ride"] = 49.49, ["Mega"] = 28.88, ["Mega|Fly"] = 70.88, ["Mega|Ride"] = 17.07, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://79698905581979"] = {name = "Ms. Muffet", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 13.12, ["Mega|Ride"] = 142.51, ["Mega|Fly|Ride"] = 142.51}},
    ["rbxassetid://13620861015"] = {name = "Flying Fish", prices = {["default"] = 2.1, ["Fly"] = 31.79, ["Ride"] = 14.32, ["Fly|Ride"] = 107.63, ["Neon"] = 3.94, ["Neon|Ride"] = 48.57, ["Neon|Fly|Ride"] = 39.37, ["Mega"] = 31.27, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 45.47, ["Mega|Fly|Ride"] = 99.85}},
    ["rbxassetid://100439668574210"] = {name = "Jiggly Jerboa", prices = {["default"] = 2.1, ["Neon"] = 3.92, ["Mega"] = 14.12, ["Mega|Ride"] = 111.57, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://14815828879"] = {name = "Ghost", prices = {["default"] = 2.1, ["Fly"] = 23.63, ["Ride"] = 14.44, ["Fly|Ride"] = 48.56, ["Neon"] = 5.25, ["Neon|Fly"] = 37.96, ["Neon|Ride"] = 20.15, ["Neon|Fly|Ride"] = 66.86, ["Mega"] = 42.53, ["Mega|Fly"] = 59.07, ["Mega|Ride"] = 64.31, ["Mega|Fly|Ride"] = 108.94}},
    ["rbxassetid://140565380261180"] = {name = "Galapagos Sea Lion", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 69.46, ["Mega"] = 11.81, ["Mega|Ride"] = 39.36, ["Mega|Fly|Ride"] = 283.95}},
    ["rbxassetid://14146188240"] = {name = "Bluebottle Fly", prices = {["default"] = 2.1, ["Ride"] = 140.44, ["Fly|Ride"] = 281.75, ["Neon"] = 11.82, ["Mega"] = 144.38, ["Mega|Ride"] = 153.15, ["Mega|Fly|Ride"] = 170.16}},
    ["rbxassetid://15930540035"] = {name = "Sandfish", prices = {["default"] = 2.1, ["Ride"] = 56.41, ["Fly|Ride"] = 52.5, ["Neon"] = 28.39, ["Neon|Ride"] = 31.85, ["Neon|Fly|Ride"] = 108.82, ["Mega"] = 139.08}},
    ["rbxassetid://74774507671765"] = {name = "Island Tarsier", prices = {["default"] = 2.1, ["Neon"] = 4.61, ["Neon|Fly"] = 52.96, ["Neon|Ride"] = 32.02, ["Mega"] = 21, ["Mega|Ride"] = 155.11, ["Mega|Fly|Ride"] = 198.87}},
    ["rbxassetid://9678196095"] = {name = "Mouse", prices = {["default"] = 2.1, ["Fly"] = 30, ["Ride"] = 15.9, ["Neon"] = 2.1, ["Neon|Fly"] = 31.08, ["Neon|Ride"] = 13.7, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 8.52, ["Mega|Fly"] = 52.47, ["Mega|Ride"] = 15.74, ["Mega|Fly|Ride"] = 59.04}},
    ["rbxassetid://100695038890951"] = {name = "Basic Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13104111122"] = {name = "Piranha", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 218.19, ["Neon"] = 28.87, ["Neon|Fly|Ride"] = 77.57, ["Mega"] = 212.68, ["Mega|Ride"] = 309.04}},
    ["rbxassetid://110856597065248"] = {name = "Bakeneko", prices = {["default"] = 2.1, ["Ride"] = 15.74, ["Fly|Ride"] = 44.62, ["Neon"] = 3.93, ["Neon|Ride"] = 28.7, ["Neon|Fly|Ride"] = 122.31, ["Mega"] = 22.32, ["Mega|Ride"] = 32.8, ["Mega|Fly|Ride"] = 127.62}},
    ["rbxassetid://128979941112615"] = {name = "Dirty Ducky", prices = {["default"] = 2.1, ["Ride"] = 58.47, ["Neon"] = 6.38, ["Mega"] = 68.25, ["Mega|Ride"] = 233.63, ["Mega|Fly|Ride"] = 283.63}},
    ["rbxassetid://12479656052"] = {name = "Maleo Bird", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 22.1, ["Fly|Ride"] = 192.78, ["Neon"] = 16.96, ["Neon|Fly"] = 91.08, ["Neon|Ride"] = 57.2, ["Neon|Fly|Ride"] = 127.62, ["Mega"] = 42, ["Mega|Ride"] = 84.03, ["Mega|Fly|Ride"] = 425.36}},
    ["rbxassetid://3200646599"] = {name = "Cat", prices = {["default"] = 2.1, ["Fly"] = 10.5, ["Ride"] = 95.75, ["Neon"] = 2.1, ["Neon|Fly"] = 14.32, ["Neon|Ride"] = 15.74, ["Neon|Fly|Ride"] = 35.44, ["Mega"] = 12.08, ["Mega|Fly"] = 21, ["Mega|Ride"] = 21.29, ["Mega|Fly|Ride"] = 39.38}},
    ["rbxassetid://12479810452"] = {name = "Bali Starling", prices = {["default"] = 2.1, ["Fly"] = 25.92, ["Ride"] = 27.57, ["Fly|Ride"] = 141.94, ["Neon"] = 20.14, ["Neon|Ride"] = 100.87, ["Mega"] = 106.45, ["Mega|Ride"] = 164.07, ["Mega|Fly|Ride"] = 198.87}},
    ["rbxassetid://9982819219"] = {name = "Dugong", prices = {["default"] = 3.93, ["Fly"] = 112.88, ["Neon"] = 57.38, ["Neon|Ride"] = 63.55, ["Neon|Fly|Ride"] = 113.79, ["Mega"] = 236.25, ["Mega|Ride"] = 283.02, ["Mega|Fly|Ride"] = 519.1}},
    ["rbxassetid://3181727229"] = {name = "Buffalo", prices = {["default"] = 2.1, ["Fly"] = 45.68, ["Ride"] = 12.89, ["Fly|Ride"] = 39.23, ["Neon"] = 2.1, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 15.83, ["Neon|Fly|Ride"] = 41.99, ["Mega"] = 23.63, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 27.66, ["Mega|Fly|Ride"] = 72.16}},
    ["rbxassetid://99694153348188"] = {name = "Urchin", prices = {["default"] = 2.1, ["Ride"] = 31.5, ["Neon"] = 7.87, ["Neon|Fly"] = 78.38, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 34.43, ["Mega|Ride"] = 63, ["Mega|Fly|Ride"] = 309.04}},
    ["rbxassetid://84089584046947"] = {name = "Blue Butterfly", prices = {["default"] = 2.1, ["Ride"] = 28.62, ["Fly|Ride"] = 131.25, ["Neon"] = 5.92, ["Neon|Fly"] = 75.21, ["Neon|Ride"] = 307.78, ["Neon|Fly|Ride"] = 283.95, ["Mega"] = 20.98, ["Mega|Ride"] = 40.36, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://124485808787576"] = {name = "Tegu", prices = {["default"] = 2.1, ["Fly"] = 57.21, ["Ride"] = 20.14, ["Neon"] = 2.1, ["Neon|Fly"] = 41.32, ["Neon|Ride"] = 18.72, ["Neon|Fly|Ride"] = 51.17, ["Mega"] = 11.81, ["Mega|Ride"] = 46.28, ["Mega|Fly|Ride"] = 102.11}},
    ["rbxassetid://8938703774"] = {name = "Bullfrog", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 15.49, ["Fly|Ride"] = 59.07, ["Neon"] = 3.93, ["Neon|Ride"] = 17.37, ["Neon|Fly|Ride"] = 62.52, ["Mega"] = 122.71, ["Mega|Ride"] = 140.44, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://102746202827395"] = {name = "Hopbop", prices = {["default"] = 2.1, ["Ride"] = 26.24, ["Neon"] = 3.14, ["Neon|Ride"] = 36.02, ["Mega"] = 39.38, ["Mega|Ride"] = 97.68, ["Mega|Fly|Ride"] = 191.42}},
    ["rbxassetid://6498255997"] = {name = "Stingray", prices = {["default"] = 2.1, ["Fly"] = 21.2, ["Ride"] = 17.31, ["Fly|Ride"] = 50.86, ["Neon"] = 4.19, ["Neon|Fly"] = 70.96, ["Neon|Ride"] = 17.09, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 157.4, ["Mega|Fly"] = 99.98, ["Mega|Ride"] = 85.3, ["Mega|Fly|Ride"] = 126.55}},
    ["rbxassetid://13104106555"] = {name = "Mosquito", prices = {["default"] = 13.86, ["Ride"] = 48.54, ["Neon"] = 42, ["Mega"] = 288.75, ["Mega|Ride"] = 638.04, ["Mega|Fly|Ride"] = 1169.74}},
    ["rbxassetid://5721843483"] = {name = "Ground Sloth", prices = {["default"] = 2.1, ["Ride"] = 13.13, ["Fly|Ride"] = 706.47, ["Neon"] = 6.35, ["Neon|Fly"] = 141.9, ["Neon|Ride"] = 23.15, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 140.44, ["Mega|Ride"] = 113.6, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://4506925908"] = {name = "Robin", prices = {["default"] = 3.94, ["Fly"] = 24.38, ["Ride"] = 21.2, ["Neon"] = 55.28, ["Neon|Fly"] = 31.91, ["Neon|Ride"] = 36.02, ["Neon|Fly|Ride"] = 85.09, ["Mega"] = 131.25, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 194.25}},
    ["rbxassetid://10382786163"] = {name = "Sado Mole", prices = {["default"] = 2.63, ["Fly"] = 80.07, ["Ride"] = 65.61, ["Neon"] = 35.41, ["Neon|Ride"] = 71.27, ["Mega"] = 309.04, ["Mega|Fly|Ride"] = 278.25}},
    ["rbxassetid://14471275373"] = {name = "Ash Zebra", prices = {["default"] = 4.8, ["Neon"] = 155.09, ["Mega"] = 525, ["Mega|Fly|Ride"] = 794.07}},
    ["rbxassetid://15923574361"] = {name = "Armadillo", prices = {["default"] = 2.1, ["Neon"] = 26.25, ["Neon|Ride"] = 131.25, ["Mega"] = 280.75, ["Mega|Ride"] = 171.94, ["Mega|Fly|Ride"] = 425.36}},
    ["rbxassetid://15921927876"] = {name = "Coyote", prices = {["default"] = 6.38, ["Fly"] = 31.15, ["Ride"] = 74.82, ["Neon"] = 49.88, ["Neon|Ride"] = 119.89, ["Mega"] = 290.07, ["Mega|Fly|Ride"] = 425.36}},
    ["rbxassetid://74353184935672"] = {name = "Sheepdog Ducky", prices = {["default"] = 2.1, ["Ride"] = 42.38, ["Neon"] = 2.63, ["Neon|Ride"] = 37.08, ["Mega"] = 14.44, ["Mega|Fly"] = 142.51, ["Mega|Ride"] = 57.44, ["Mega|Fly|Ride"] = 110.25}},
    ["rbxassetid://4748889845"] = {name = "Easter 2020 Egg", prices = {["default"] = 68.25}},
    ["rbxassetid://4752655872"] = {name = "Chick", prices = {["default"] = 3.92, ["Fly"] = 21.2, ["Ride"] = 19.21, ["Fly|Ride"] = 43.32, ["Neon"] = 67.8, ["Neon|Ride"] = 41.32, ["Neon|Fly|Ride"] = 85.32, ["Mega|Ride"] = 210, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://17174085645"] = {name = "Garden Snake", prices = {["default"] = 2.1, ["Fly"] = 70.81, ["Ride"] = 15.9, ["Fly|Ride"] = 41.99, ["Neon"] = 2.49, ["Neon|Ride"] = 33.59, ["Neon|Fly|Ride"] = 77.57, ["Mega"] = 17, ["Mega|Ride"] = 38.07, ["Mega|Fly|Ride"] = 157.4}},
    ["rbxassetid://17661844380"] = {name = "Show Pony", prices = {["default"] = 2.1, ["Ride"] = 17.31, ["Neon"] = 3.93, ["Neon|Ride"] = 30.73, ["Mega"] = 35.25, ["Mega|Ride"] = 42.55, ["Mega|Fly|Ride"] = 212.68}},
    ["rbxassetid://8077196440"] = {name = "Walrus", prices = {["default"] = 2.1, ["Fly"] = 45.94, ["Ride"] = 36.92, ["Neon"] = 9.18, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 72.19, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://13104118499"] = {name = "Liger", prices = {["default"] = 2.63, ["Fly"] = 65.63, ["Neon"] = 39.37, ["Neon|Ride"] = 44.5, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 261.19, ["Mega|Ride"] = 236.25, ["Mega|Fly|Ride"] = 508.6}},
    ["rbxassetid://120937667166493"] = {name = "Aye Aye", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 49.95, ["Mega"] = 11.44, ["Mega|Fly"] = 118.13, ["Mega|Ride"] = 37.24, ["Mega|Fly|Ride"] = 132.56}},
    ["rbxassetid://3199974297"] = {name = "Cracked Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15348350458"] = {name = "Beluga Whale", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 15.83, ["Fly|Ride"] = 57.21, ["Neon"] = 2.63, ["Neon|Fly"] = 40.25, ["Neon|Ride"] = 27.68, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 23.14, ["Mega|Ride"] = 35.05, ["Mega|Fly|Ride"] = 91.88}},
    ["rbxassetid://7126719464"] = {name = "Wolpertinger", prices = {["default"] = 2.1, ["Ride"] = 15.89, ["Fly|Ride"] = 62.29, ["Neon"] = 10.5, ["Neon|Fly"] = 70.96, ["Neon|Ride"] = 21.19, ["Neon|Fly|Ride"] = 51.07, ["Mega"] = 45.94, ["Mega|Ride"] = 90.57, ["Mega|Fly|Ride"] = 133.88}},
    ["rbxassetid://125112456358906"] = {name = "Frankenfeline", prices = {["default"] = 2.1, ["Fly"] = 95.82, ["Ride"] = 70.82, ["Neon"] = 3.94, ["Neon|Ride"] = 28.61, ["Neon|Fly|Ride"] = 81.38, ["Mega"] = 30.19, ["Mega|Ride"] = 33.86, ["Mega|Fly|Ride"] = 107.63}},
    ["rbxassetid://80556114592490"] = {name = "Japanese Snow Fairy", prices = {["default"] = 2.1, ["Neon"] = 3.84, ["Neon|Fly"] = 131.23, ["Neon|Ride"] = 70.96, ["Neon|Fly|Ride"] = 127.62, ["Mega"] = 21, ["Mega|Fly"] = 72.19, ["Mega|Ride"] = 68.25, ["Mega|Fly|Ride"] = 126.04}},
    ["rbxassetid://124671555129102"] = {name = "Ratatoskr", prices = {["default"] = 2.1, ["Fly"] = 28.62, ["Ride"] = 28.62, ["Neon"] = 3.19, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 22.92, ["Neon|Fly|Ride"] = 59.07, ["Mega"] = 19.69, ["Mega|Ride"] = 35.44, ["Mega|Fly|Ride"] = 142.51}},
    ["rbxassetid://116184296449988"] = {name = "Pinkypillar", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 28.72, ["Mega"] = 17.07, ["Mega|Ride"] = 250.69}},
    ["rbxassetid://74353532164157"] = {name = "Red Panda Ducky", prices = {["default"] = 2.1, ["Ride"] = 44.63, ["Neon"] = 3.31, ["Neon|Fly"] = 847.14, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 420, ["Mega"] = 19.67, ["Mega|Fly"] = 106.36, ["Mega|Ride"] = 99.98, ["Mega|Fly|Ride"] = 212.68}},
    ["rbxassetid://4708551264"] = {name = "Bandicoot", prices = {["default"] = 2.1, ["Fly"] = 10.5, ["Ride"] = 15.75, ["Fly|Ride"] = 105, ["Neon"] = 6.57, ["Neon|Ride"] = 20.14, ["Neon|Fly|Ride"] = 63.72, ["Mega"] = 28.55, ["Mega|Ride"] = 43.32, ["Mega|Fly|Ride"] = 108.71}},
    ["rbxassetid://12480314681"] = {name = "Malaysian Tapir", prices = {["default"] = 5.25, ["Ride"] = 72.19, ["Neon"] = 65.63, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 391.13, ["Mega|Ride"] = 456.75, ["Mega|Fly|Ride"] = 531.7}},
    ["rbxassetid://17482380743"] = {name = "Classic Teapot", prices = {["default"] = 2.1, ["Ride"] = 54.04, ["Fly|Ride"] = 196.88, ["Neon"] = 42.75, ["Neon|Ride"] = 141.9, ["Mega"] = 309.04, ["Mega|Ride"] = 341.92, ["Mega|Fly|Ride"] = 511.88}},
    ["rbxassetid://14146142724"] = {name = "Mongoose", prices = {["default"] = 3.82, ["Ride"] = 19.69, ["Fly|Ride"] = 423.67, ["Neon"] = 25.35, ["Neon|Ride"] = 74.8, ["Mega"] = 183.75, ["Mega|Ride"] = 210.56, ["Mega|Fly|Ride"] = 414.51}},
    ["rbxassetid://3181727351"] = {name = "Dog", prices = {["default"] = 2.1, ["Fly"] = 15.72, ["Ride"] = 13.13, ["Fly|Ride"] = 26.24, ["Neon"] = 2.1, ["Neon|Fly"] = 15.83, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 36.18, ["Mega"] = 9.28, ["Mega|Fly"] = 23.14, ["Mega|Ride"] = 19.4, ["Mega|Fly|Ride"] = 49.88}},
    ["rbxassetid://14267322852"] = {name = "Angelfish", prices = {["default"] = 4.64, ["Ride"] = 55.13, ["Neon"] = 6.24, ["Neon|Fly"] = 141.9, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 68.25, ["Mega|Ride"] = 393.75}},
    ["rbxassetid://110130591707207"] = {name = "California Condor", prices = {["default"] = 2.1, ["Fly"] = 23.31, ["Ride"] = 31.49, ["Neon"] = 2.1, ["Neon|Fly"] = 31.14, ["Neon|Ride"] = 21.02, ["Neon|Fly|Ride"] = 78.95, ["Mega"] = 10.5, ["Mega|Ride"] = 45.74, ["Mega|Fly|Ride"] = 201.48}},
    ["rbxassetid://123567499475377"] = {name = "Forest Sprite", prices = {["default"] = 2.1, ["Ride"] = 57.21, ["Neon"] = 2.1, ["Neon|Fly"] = 42, ["Mega"] = 11.8, ["Mega|Ride"] = 142.51, ["Mega|Fly|Ride"] = 212.68}},
    ["rbxassetid://8663441035"] = {name = "Lunar White Tiger", prices = {["default"] = 2.1, ["Fly"] = 108.94, ["Ride"] = 15.91, ["Fly|Ride"] = 52.5, ["Neon"] = 7.88, ["Neon|Fly"] = 76.91, ["Neon|Ride"] = 26.18, ["Neon|Fly|Ride"] = 106.29, ["Mega"] = 106.76, ["Mega|Ride"] = 172.29, ["Mega|Fly|Ride"] = 216.25}},
    ["rbxassetid://16000498338"] = {name = "Groundhog", prices = {["default"] = 131.25, ["Fly"] = 282.8, ["Ride"] = 177.86, ["Fly|Ride"] = 301.88, ["Neon"] = 986.09, ["Neon|Ride"] = 849.19, ["Neon|Fly|Ride"] = 1035.76, ["Mega"] = 8507.07, ["Mega|Fly|Ride"] = 3211.43}},
    ["rbxassetid://73268582142443"] = {name = "Kelp Raider", prices = {["default"] = 2.1, ["Neon"] = 4.52, ["Neon|Ride"] = 84.42, ["Mega"] = 55.13, ["Mega|Ride"] = 93.59, ["Mega|Fly|Ride"] = 420.19}},
    ["rbxassetid://16369178617"] = {name = "Ornate Horned Frog", prices = {["default"] = 2.1, ["Fly"] = 103.68, ["Ride"] = 42, ["Fly|Ride"] = 141.94, ["Neon"] = 10.47, ["Neon|Ride"] = 168, ["Neon|Fly|Ride"] = 127.62, ["Mega"] = 279.69, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 1063.39}},
    ["rbxassetid://6245080170"] = {name = "Lunar Ox", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 13.13, ["Fly|Ride"] = 31.15, ["Neon"] = 4.25, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 23.14, ["Neon|Fly|Ride"] = 59.07, ["Mega"] = 63.81, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 126.55}},
    ["rbxassetid://92652981666929"] = {name = "Starmite", prices = {["default"] = 2.1, ["Ride"] = 23.42, ["Fly|Ride"] = 122.88, ["Neon"] = 8.54, ["Neon|Fly"] = 42.37, ["Neon|Ride"] = 103.52, ["Mega"] = 90.57, ["Mega|Ride"] = 185.2}},
    ["rbxassetid://9482496753"] = {name = "King Penguin", prices = {["default"] = 2.1, ["Fly"] = 22.31, ["Ride"] = 15.61, ["Fly|Ride"] = 40.38, ["Neon"] = 19.69, ["Neon|Ride"] = 31.14, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 141.48, ["Mega|Ride"] = 129.94, ["Mega|Fly|Ride"] = 309.04}},
    ["rbxassetid://10489161125"] = {name = "Tanuki", prices = {["default"] = 3.93, ["Ride"] = 19.69, ["Fly|Ride"] = 246.75, ["Neon"] = 70.97, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 631.66, ["Mega"] = 183.75, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 297.76}},
    ["rbxassetid://7126720060"] = {name = "Wyvern", prices = {["default"] = 2.1, ["Fly"] = 14.44, ["Ride"] = 15.91, ["Fly|Ride"] = 34.81, ["Neon"] = 15.73, ["Neon|Fly"] = 35.86, ["Neon|Ride"] = 24.68, ["Neon|Fly|Ride"] = 66.6, ["Mega"] = 233.63, ["Mega|Fly"] = 384.57, ["Mega|Ride"] = 127.3, ["Mega|Fly|Ride"] = 208.95}},
    ["rbxassetid://4506925800"] = {name = "Swan", prices = {["default"] = 70.88, ["Fly"] = 78.75, ["Ride"] = 91.88, ["Fly|Ride"] = 100.57, ["Neon"] = 325.24, ["Neon|Fly"] = 394.42, ["Neon|Ride"] = 317.37, ["Neon|Fly|Ride"] = 316.32, ["Mega|Ride"] = 1429.81, ["Mega|Fly|Ride"] = 1310.55}},
    ["rbxassetid://13621428133"] = {name = "Tortuga de la Isla", prices = {["default"] = 195.57, ["Fly"] = 203.44, ["Ride"] = 157.5, ["Fly|Ride"] = 250.48, ["Neon|Ride"] = 986.91, ["Neon|Fly|Ride"] = 925.95, ["Mega"] = 10633.84, ["Mega|Fly|Ride"] = 3121.1}},
    ["rbxassetid://6684832189"] = {name = "Lamb", prices = {["default"] = 53.79, ["Fly"] = 84, ["Ride"] = 65.62, ["Fly|Ride"] = 103.69, ["Neon"] = 274.32, ["Neon|Fly"] = 768.85, ["Neon|Ride"] = 261.19, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 1120.83, ["Mega|Ride"] = 1134.65, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://122365328950491"] = {name = "Blossom Snake", prices = {["default"] = 6.38, ["Fly"] = 847.24, ["Ride"] = 26.38, ["Fly|Ride"] = 200.68, ["Neon"] = 13.12, ["Neon|Ride"] = 52.5, ["Mega"] = 170.63, ["Mega|Ride"] = 307.89, ["Mega|Fly|Ride"] = 221.08}},
    ["rbxassetid://14360919997"] = {name = "Toasty Red Panda", prices = {["default"] = 31.5, ["Ride"] = 21.2, ["Fly|Ride"] = 78.75, ["Neon"] = 73.97, ["Neon|Ride"] = 57.88, ["Neon|Fly|Ride"] = 185.05, ["Mega"] = 249.38, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://3181727278"] = {name = "Rabbit", prices = {["default"] = 2.1, ["Fly"] = 31.49, ["Ride"] = 25.44, ["Fly|Ride"] = 42.38, ["Neon"] = 2.1, ["Neon|Ride"] = 22.31, ["Neon|Fly|Ride"] = 84.99, ["Mega"] = 25.5, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 72.17, ["Mega|Fly|Ride"] = 139.5}},
    ["rbxassetid://14782579567"] = {name = "Nightmare Owl", prices = {["default"] = 5.24, ["Fly"] = 26.25, ["Ride"] = 23.63, ["Fly|Ride"] = 103.69, ["Neon"] = 59.07, ["Neon|Fly"] = 154.47, ["Neon|Ride"] = 94.5, ["Neon|Fly|Ride"] = 82.69, ["Mega"] = 270.12, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://6498256342"] = {name = "Narwhal", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 14.44, ["Fly|Ride"] = 48.74, ["Neon"] = 28.62, ["Neon|Fly"] = 145.69, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 124.69, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 170.63}},
    ["rbxassetid://9227407648"] = {name = "Ibex", prices = {["default"] = 2.1, ["Ride"] = 15.91, ["Fly|Ride"] = 328.13, ["Neon"] = 56.44, ["Neon|Ride"] = 54.28, ["Neon|Fly|Ride"] = 424.3, ["Mega"] = 212.68, ["Mega|Ride"] = 164.07, ["Mega|Fly|Ride"] = 212.68}},
    ["rbxassetid://16440727263"] = {name = "Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 28.62, ["Ride"] = 15.74, ["Neon"] = 2.1, ["Neon|Fly"] = 62.26, ["Neon|Ride"] = 16.96, ["Neon|Fly|Ride"] = 63.81, ["Mega"] = 11.59, ["Mega|Ride"] = 27.66, ["Mega|Fly|Ride"] = 85.32}},
    ["rbxassetid://10318106327"] = {name = "Yellow Butterfly", prices = {["default"] = 2.1, ["Fly"] = 56.15, ["Ride"] = 19.07, ["Fly|Ride"] = 56.44, ["Neon"] = 10.98, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 68.18, ["Mega"] = 53.19, ["Mega|Ride"] = 104.13, ["Mega|Fly|Ride"] = 191.42}},
    ["rbxassetid://13894169749"] = {name = "Black Kite", prices = {["default"] = 2.1, ["Fly"] = 31.75, ["Ride"] = 18.15, ["Fly|Ride"] = 59.07, ["Neon"] = 30.19, ["Neon|Ride"] = 57.2, ["Neon|Fly|Ride"] = 567.87, ["Mega"] = 138.91, ["Mega|Fly|Ride"] = 247.7}},
    ["rbxassetid://4506925595"] = {name = "Polar Bear", prices = {["default"] = 91.88, ["Fly"] = 139.82, ["Ride"] = 128.69, ["Fly|Ride"] = 170.63, ["Neon"] = 487.23, ["Neon|Fly"] = 526.32, ["Neon|Ride"] = 420, ["Neon|Fly|Ride"] = 450.12, ["Mega|Fly|Ride"] = 1706.25}},
    ["rbxassetid://14639006189"] = {name = "Canada Goose", prices = {["default"] = 6.57, ["Fly"] = 84.75, ["Ride"] = 49.61, ["Neon"] = 45.49, ["Neon|Ride"] = 104.85, ["Neon|Fly|Ride"] = 283.95, ["Mega"] = 287.44, ["Mega|Ride"] = 259.88, ["Mega|Fly|Ride"] = 376.45}},
    ["rbxassetid://5721844402"] = {name = "Triceratops", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 20.14, ["Fly|Ride"] = 49.29, ["Neon"] = 24.92, ["Neon|Ride"] = 33.08, ["Neon|Fly|Ride"] = 142.51, ["Mega"] = 249.9, ["Mega|Ride"] = 212.68, ["Mega|Fly|Ride"] = 301.88}},
    ["rbxassetid://83805820117149"] = {name = "Golden Jaguar", prices = {["default"] = 17.31, ["Ride"] = 42.38, ["Fly|Ride"] = 131.25, ["Neon"] = 78.39, ["Neon|Ride"] = 115.5, ["Neon|Fly|Ride"] = 425.36, ["Mega"] = 440.03, ["Mega|Ride"] = 490.88, ["Mega|Fly|Ride"] = 496.15}},
    ["rbxassetid://13936754497"] = {name = "Pinocchio", prices = {["default"] = 3.92}},
    ["rbxassetid://17059776562"] = {name = "Ankylosaurus", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Fly|Ride"] = 211.84, ["Neon"] = 23.63, ["Neon|Ride"] = 45.42, ["Neon|Fly|Ride"] = 567.87, ["Mega"] = 273.67, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 547.98}},
    ["rbxassetid://3181727813"] = {name = "Horse", prices = {["default"] = 23.63, ["Fly"] = 32.82, ["Ride"] = 40.69, ["Fly|Ride"] = 56.44, ["Neon|Fly"] = 101818.18, ["Neon|Ride"] = 115.5, ["Neon|Fly|Ride"] = 152.24, ["Mega"] = 2126.78, ["Mega|Ride"] = 610.4, ["Mega|Fly|Ride"] = 524.99}},
    ["rbxassetid://101098195340953"] = {name = "Mexican Wolf", prices = {["default"] = 2.1, ["Ride"] = 21.2, ["Neon"] = 2.1, ["Neon|Ride"] = 41.51, ["Neon|Fly|Ride"] = 121.24, ["Mega"] = 16.79, ["Mega|Fly"] = 283.95, ["Mega|Ride"] = 52.49, ["Mega|Fly|Ride"] = 205.79}},
    ["rbxassetid://13894408663"] = {name = "Seagull", prices = {["default"] = 3.82, ["Ride"] = 27.67, ["Fly|Ride"] = 565.6, ["Neon"] = 17.07, ["Neon|Ride"] = 230.54, ["Neon|Fly|Ride"] = 192.09, ["Mega"] = 247.7, ["Mega|Fly"] = 386.59, ["Mega|Ride"] = 203.44, ["Mega|Fly|Ride"] = 237.15}},
    ["rbxassetid://6998403532"] = {name = "Sasquatch", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 15.39, ["Fly|Ride"] = 52.5, ["Neon"] = 17.31, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 104.74, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 170.61}},
    ["rbxassetid://108348392849720"] = {name = "Water Opossum", prices = {["default"] = 2.1, ["Ride"] = 65.63, ["Fly|Ride"] = 193.83, ["Neon"] = 2.1, ["Neon|Ride"] = 20.98, ["Mega"] = 26.61, ["Mega|Ride"] = 55.13, ["Mega|Fly|Ride"] = 134.01}},
    ["rbxassetid://11758575705"] = {name = "Moon Rabbit", prices = {["default"] = 32.84, ["Fly"] = 154.55, ["Ride"] = 63.56, ["Fly|Ride"] = 141.94, ["Neon"] = 185.07, ["Neon|Fly"] = 282.75, ["Neon|Ride"] = 141.75, ["Mega|Ride"] = 826.72, ["Mega|Fly|Ride"] = 720.57}},
    ["rbxassetid://15922874831"] = {name = "Roadrunner", prices = {["default"] = 2.1, ["Ride"] = 32.69, ["Fly|Ride"] = 170.63, ["Neon"] = 17.31, ["Neon|Ride"] = 32.82, ["Mega"] = 196.77, ["Mega|Ride"] = 263.44, ["Mega|Fly|Ride"] = 993.21}},
    ["rbxassetid://6060988175"] = {name = "Snowman", prices = {["default"] = 8.93, ["Fly"] = 35.78, ["Ride"] = 19.69, ["Fly|Ride"] = 95.34, ["Neon"] = 25.98, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 54.17, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 280.88, ["Mega|Ride"] = 178.38, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://12720029414"] = {name = "Wood Pigeon", prices = {["default"] = 59.07, ["Fly"] = 205.47, ["Ride"] = 105, ["Neon"] = 423.67, ["Mega|Ride"] = 1775.49, ["Mega|Fly|Ride"] = 1697.32}},
    ["rbxassetid://136340738568203"] = {name = "Mr Whiskerpips", prices = {["default"] = 7.88, ["Fly"] = 28.88, ["Ride"] = 27.43, ["Fly|Ride"] = 89.25, ["Neon"] = 52.5, ["Neon|Ride"] = 59.01, ["Neon|Fly|Ride"] = 180.79, ["Mega"] = 196.88, ["Mega|Ride"] = 197.14, ["Mega|Fly|Ride"] = 310.28}},
    ["rbxassetid://127204329704553"] = {name = "German Shepherd", prices = {["default"] = 74.74, ["Fly"] = 115.35, ["Ride"] = 84.99, ["Fly|Ride"] = 253.15, ["Neon"] = 202.15, ["Neon|Ride"] = 307.39, ["Neon|Fly|Ride"] = 376.69, ["Mega"] = 849.9, ["Mega|Ride"] = 761.25, ["Mega|Fly|Ride"] = 785.58}},
    ["rbxassetid://99868640713300"] = {name = "Puptune", prices = {["default"] = 17.37, ["Ride"] = 57.75, ["Fly|Ride"] = 72.19, ["Neon"] = 66.94, ["Neon|Fly"] = 249.38, ["Neon|Ride"] = 85.76, ["Neon|Fly|Ride"] = 140.44, ["Mega"] = 277.82, ["Mega|Ride"] = 284.05, ["Mega|Fly|Ride"] = 363.84}},
    ["rbxassetid://9993276067"] = {name = "2022 Uplift Butterfly", prices = {["default"] = 4.86, ["Fly"] = 39.38, ["Ride"] = 45.94, ["Fly|Ride"] = 78.75, ["Neon"] = 39.38, ["Neon|Ride"] = 63.62, ["Neon|Fly|Ride"] = 555.58, ["Mega"] = 623.86, ["Mega|Ride"] = 1063.39, ["Mega|Fly|Ride"] = 380.71}},
    ["rbxassetid://136574776317301"] = {name = "Sweetheart Rat", prices = {["default"] = 36.74, ["Ride"] = 62.46, ["Fly|Ride"] = 154.55, ["Neon"] = 51.19, ["Neon|Ride"] = 101.07, ["Neon|Fly|Ride"] = 524.85, ["Mega"] = 257.01, ["Mega|Ride"] = 258.99, ["Mega|Fly|Ride"] = 313.94}},
    ["rbxassetid://17649489402"] = {name = "Cow Calf", prices = {["default"] = 8.58, ["Fly"] = 65.63, ["Ride"] = 19.69, ["Neon"] = 35.05, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 113.79, ["Mega"] = 276.8, ["Mega|Fly"] = 567.87, ["Mega|Ride"] = 273.36, ["Mega|Fly|Ride"] = 481.69}},
    ["rbxassetid://77869404304609"] = {name = "Budgie Witch", prices = {["default"] = 2.1, ["Fly"] = 5366.76, ["Fly|Ride"] = 65.63, ["Neon"] = 2.1, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 11.82, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://111676861947081"] = {name = "The Black Dog", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Fly|Ride"] = 84.75, ["Neon"] = 9.16, ["Neon|Fly"] = 105.91, ["Neon|Ride"] = 60.37, ["Mega"] = 98.44, ["Mega|Fly|Ride"] = 276.49}},
    ["rbxassetid://13104122472"] = {name = "Borhyaena Gigantica", prices = {["default"] = 2.1, ["Ride"] = 63.56, ["Neon"] = 22.36, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 211.62, ["Mega"] = 283.95, ["Mega|Ride"] = 397.72}},
    ["rbxassetid://105232492496005"] = {name = "Firefighter Gibbon", prices = {["default"] = 4.19, ["Ride"] = 31.15, ["Neon"] = 18.35, ["Neon|Ride"] = 40.37, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 123.38, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 429.85}},
    ["rbxassetid://3409443514"] = {name = "Elephant", prices = {["default"] = 459.38, ["Fly"] = 615.87, ["Ride"] = 517.07, ["Fly|Ride"] = 551.25, ["Neon|Ride"] = 1583.08, ["Neon|Fly|Ride"] = 1443.75, ["Mega|Fly|Ride"] = 5249.99}},
    ["rbxassetid://10137833682"] = {name = "Brown-Chested Pheasant", prices = {["default"] = 3.86, ["Fly"] = 57.21, ["Ride"] = 21, ["Fly|Ride"] = 62.27, ["Neon"] = 27.56, ["Neon|Ride"] = 63.55, ["Mega"] = 157.5, ["Mega|Ride"] = 283.95, ["Mega|Fly|Ride"] = 321.57}},
    ["rbxassetid://12490691849"] = {name = "Gecko", prices = {["default"] = 9.19, ["Fly"] = 70.88, ["Ride"] = 17.28, ["Fly|Ride"] = 113.34, ["Neon"] = 76.28, ["Neon|Fly"] = 315, ["Neon|Ride"] = 80.71, ["Mega"] = 291.38, ["Mega|Ride"] = 271.45, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://9913459163"] = {name = "Trapdoor Snail", prices = {["default"] = 2.1, ["Fly"] = 91.88, ["Ride"] = 23.23, ["Fly|Ride"] = 317.77, ["Neon"] = 18.47, ["Mega"] = 113.79, ["Mega|Ride"] = 354.38, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://124413732651376"] = {name = "Gumball Caterpillar", prices = {["default"] = 2.1, ["Fly"] = 31.24, ["Ride"] = 21, ["Neon"] = 5.25, ["Neon|Fly"] = 41.93, ["Neon|Ride"] = 31.26, ["Neon|Fly|Ride"] = 106.3, ["Mega"] = 61.68, ["Mega|Ride"] = 87.5, ["Mega|Fly|Ride"] = 192.09}},
    ["rbxassetid://96107383056013"] = {name = "Gummy Guana", prices = {["default"] = 2.1, ["Ride"] = 70.97, ["Neon"] = 2.1, ["Neon|Ride"] = 28.72, ["Neon|Fly|Ride"] = 70.88, ["Mega"] = 17.46, ["Mega|Ride"] = 51.19, ["Mega|Fly|Ride"] = 106.36}},
    ["rbxassetid://3261465951"] = {name = "Blue Egg", prices = {["default"] = 1443.75}},
    ["rbxassetid://11245006051"] = {name = "Therapy Dog", prices = {["default"] = 21.2, ["Fly|Ride"] = 47.25, ["Neon"] = 76.94, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 195.67, ["Mega"] = 558.48, ["Mega|Ride"] = 386.59, ["Mega|Fly|Ride"] = 1053.83}},
    ["rbxassetid://76323474173289"] = {name = "Kelp Crewmate", prices = {["default"] = 2.1, ["Neon"] = 4.6, ["Neon|Ride"] = 52.96, ["Neon|Fly|Ride"] = 123.86, ["Mega"] = 37.17, ["Mega|Ride"] = 71.27, ["Mega|Fly|Ride"] = 222.48}},
    ["rbxassetid://14978701264"] = {name = "Scarecrow Horse", prices = {["default"] = 2.1, ["Fly"] = 42.38, ["Ride"] = 21, ["Fly|Ride"] = 524.99, ["Neon"] = 7.23, ["Neon|Fly"] = 42, ["Neon|Ride"] = 30.7, ["Neon|Fly|Ride"] = 73.5, ["Mega"] = 148.89, ["Mega|Ride"] = 110.6, ["Mega|Fly|Ride"] = 229.7}},
    ["rbxassetid://3409443801"] = {name = "Lion", prices = {["default"] = 380.63, ["Fly"] = 491.46, ["Ride"] = 405.57, ["Fly|Ride"] = 531.12, ["Neon|Ride"] = 1571.07, ["Neon|Fly|Ride"] = 1544.02, ["Mega|Fly|Ride"] = 7371.38}},
    ["rbxassetid://13979014954"] = {name = "Fossa", prices = {["default"] = 6.17, ["Fly"] = 196.88, ["Ride"] = 59.07, ["Fly|Ride"] = 141.94, ["Neon"] = 40.27, ["Neon|Ride"] = 130.19, ["Mega"] = 183.75, ["Mega|Ride"] = 255.91, ["Mega|Fly|Ride"] = 319.03}},
    ["rbxassetid://137886461285917"] = {name = "Angus Cow", prices = {["default"] = 2.1, ["Fly"] = 42.38, ["Ride"] = 54.23, ["Neon"] = 3.93, ["Neon|Ride"] = 27.57, ["Mega"] = 26.23, ["Mega|Fly"] = 189, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 161.94}},
    ["rbxassetid://128343324254978"] = {name = "Blue Cat", prices = {["default"] = 2.1, ["Ride"] = 223.13, ["Neon"] = 2.1, ["Neon|Ride"] = 48.19, ["Mega"] = 21, ["Mega|Ride"] = 65.62, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://79274485636628"] = {name = "Indian Flying Fox", prices = {["default"] = 6.57, ["Fly"] = 76.13, ["Ride"] = 32.82, ["Fly|Ride"] = 141.94, ["Neon"] = 69.92, ["Neon|Ride"] = 56.44, ["Neon|Fly|Ride"] = 210.56, ["Mega"] = 282.19, ["Mega|Ride"] = 231.5, ["Mega|Fly|Ride"] = 301.88}},
    ["rbxassetid://96039704958671"] = {name = "Singularity Pisces", prices = {["default"] = 6.4, ["Neon"] = 70.6, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 843.94, ["Mega"] = 279.41, ["Mega|Ride"] = 567.87, ["Mega|Fly|Ride"] = 616.23}},
    ["rbxassetid://12489494348"] = {name = "Komodo Dragon", prices = {["default"] = 5.67, ["Ride"] = 27.56, ["Neon"] = 98.44, ["Neon|Ride"] = 282.75, ["Mega"] = 582.74, ["Mega|Fly|Ride"] = 1234.98}},
    ["rbxassetid://14360919129"] = {name = "Flaming Zebra", prices = {["default"] = 26.25, ["Ride"] = 52.5, ["Fly|Ride"] = 211.84, ["Neon"] = 73.64, ["Neon|Ride"] = 92.6, ["Neon|Fly|Ride"] = 142.51, ["Mega"] = 495.38, ["Mega|Ride"] = 478.07, ["Mega|Fly|Ride"] = 424.3}},
    ["rbxassetid://108242367048842"] = {name = "Honey Badger", prices = {["default"] = 375.86, ["Ride"] = 341.24, ["Fly|Ride"] = 550.77, ["Neon"] = 1271, ["Neon|Ride"] = 1553.43, ["Neon|Fly|Ride"] = 1405.69, ["Mega|Fly|Ride"] = 3726.19}},
    ["rbxassetid://11119262646"] = {name = "Evil Chickatrice", prices = {["default"] = 6.57, ["Fly"] = 39.38, ["Ride"] = 17.31, ["Fly|Ride"] = 236.25, ["Neon"] = 28.62, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 142.35, ["Mega"] = 721.81, ["Mega|Ride"] = 211.32, ["Mega|Fly|Ride"] = 259.48}},
    ["rbxassetid://120631772928905"] = {name = "Subzero Scorpion", prices = {["default"] = 4.47, ["Ride"] = 27.57, ["Fly|Ride"] = 99.58, ["Neon"] = 65.63, ["Mega"] = 227.57, ["Mega|Fly|Ride"] = 840}},
    ["rbxassetid://70394243440806"] = {name = "Ghostly Cat", prices = {["default"] = 9.19, ["Ride"] = 36.43, ["Fly|Ride"] = 230.68, ["Neon"] = 26.25, ["Neon|Ride"] = 63.55, ["Neon|Fly|Ride"] = 110.6, ["Mega"] = 150.94, ["Mega|Ride"] = 195.26, ["Mega|Fly|Ride"] = 274.32}},
    ["rbxassetid://108186720416551"] = {name = "Storm Condor", prices = {["default"] = 2.1, ["Ride"] = 31.5, ["Fly|Ride"] = 84.75, ["Neon"] = 6.57, ["Neon|Fly"] = 139.79, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 142.51, ["Mega"] = 27.57, ["Mega|Fly"] = 109.54, ["Mega|Ride"] = 70.2, ["Mega|Fly|Ride"] = 309.04}},
    ["rbxassetid://11181152874"] = {name = "Mule", prices = {["default"] = 31.49, ["Ride"] = 54.04, ["Neon"] = 171.39, ["Neon|Ride"] = 190.32, ["Neon|Fly|Ride"] = 462.98, ["Mega"] = 2493.75, ["Mega|Ride"] = 1050.65, ["Mega|Fly|Ride"] = 891.62}},
    ["rbxassetid://94781392732758"] = {name = "Onza", prices = {["default"] = 2.1, ["Fly"] = 576.74, ["Ride"] = 21.2, ["Fly|Ride"] = 138.42, ["Neon"] = 5.25, ["Neon|Fly"] = 184.26, ["Neon|Ride"] = 31.6, ["Neon|Fly|Ride"] = 115.5, ["Mega"] = 47.25, ["Mega|Ride"] = 68.25, ["Mega|Fly|Ride"] = 118.13}},
    ["rbxassetid://102763887893057"] = {name = "Cherub Chipmunk", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Fly|Ride"] = 46.13, ["Neon"] = 3.93, ["Neon|Fly"] = 36.02, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 155.76, ["Mega"] = 27.57, ["Mega|Ride"] = 49.88, ["Mega|Fly|Ride"] = 123.38}},
    ["rbxassetid://104845330408668"] = {name = "Icy Porcupine", prices = {["default"] = 2.1, ["Fly"] = 1519.88, ["Ride"] = 19.69, ["Fly|Ride"] = 70.97, ["Neon"] = 11.66, ["Neon|Ride"] = 62.52, ["Neon|Fly|Ride"] = 99.98, ["Mega"] = 56, ["Mega|Ride"] = 104.23, ["Mega|Fly|Ride"] = 149.63}},
    ["rbxassetid://12597275903"] = {name = "White Sand Dollar", prices = {["default"] = 55.13, ["Fly"] = 110.17, ["Ride"] = 65.62, ["Fly|Ride"] = 110.24, ["Neon"] = 240.77, ["Neon|Ride"] = 224.51, ["Neon|Fly|Ride"] = 709.29, ["Mega|Ride"] = 989.61, ["Mega|Fly|Ride"] = 819}},
    ["rbxassetid://9901393350"] = {name = "Irish Water Spaniel", prices = {["default"] = 276.99, ["Ride"] = 305.82, ["Fly|Ride"] = 421.56, ["Neon"] = 1130.13, ["Neon|Ride"] = 1022.91, ["Neon|Fly|Ride"] = 1018.5, ["Mega"] = 12760.6, ["Mega|Fly|Ride"] = 7218.75}},
    ["rbxassetid://128640048014369"] = {name = "River Otter", prices = {["default"] = 3.93, ["Neon"] = 19.09, ["Mega"] = 85.32, ["Mega|Fly"] = 216.57, ["Mega|Ride"] = 142.94, ["Mega|Fly|Ride"] = 425.36}},
    ["rbxassetid://138984599254588"] = {name = "Tree Sasquatch", prices = {["default"] = 2.63, ["Ride"] = 78.75, ["Neon"] = 12.89, ["Neon|Ride"] = 115.7, ["Mega"] = 69.57, ["Mega|Fly"] = 283.95, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 319.03}},
    ["rbxassetid://15870220155"] = {name = "Vulture", prices = {["default"] = 2.1, ["Fly"] = 4519.44, ["Ride"] = 21.93, ["Neon"] = 32.82, ["Neon|Ride"] = 184.26, ["Mega"] = 288.75, ["Mega|Ride"] = 337.32, ["Mega|Fly|Ride"] = 309.04}},
    ["rbxassetid://7734902490"] = {name = "Halloween Black Mummy Cat", prices = {["default"] = 2.1, ["Ride"] = 21.27, ["Neon"] = 5.25, ["Neon|Ride"] = 24.25, ["Neon|Fly|Ride"] = 115.76, ["Mega"] = 60.56, ["Mega|Ride"] = 53.96, ["Mega|Fly|Ride"] = 127.47}},
    ["rbxassetid://116677376014234"] = {name = "Sunflower Friend", prices = {["default"] = 2.1, ["Neon"] = 6.57, ["Mega"] = 26.25, ["Mega|Ride"] = 52.5}},
    ["rbxassetid://13186022212"] = {name = "Grinmoire", prices = {["default"] = 2.1, ["Fly"] = 57.75, ["Ride"] = 15.9, ["Fly|Ride"] = 45.94, ["Neon"] = 3.42, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 62.52, ["Mega"] = 31.49, ["Mega|Fly"] = 88.28, ["Mega|Ride"] = 92.61, ["Mega|Fly|Ride"] = 213.94}},
    ["rbxassetid://11119263014"] = {name = "Chickatrice", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 15.9, ["Fly|Ride"] = 35.77, ["Neon"] = 9.19, ["Neon|Fly"] = 31.14, ["Neon|Ride"] = 27.68, ["Neon|Fly|Ride"] = 47.25, ["Mega"] = 130.8, ["Mega|Ride"] = 129.94, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://13104110160"] = {name = "Blue Ringed Octopus", prices = {["default"] = 44.62, ["Fly"] = 70.88, ["Ride"] = 28.62, ["Fly|Ride"] = 113.35, ["Neon"] = 118.13, ["Neon|Ride"] = 246.69, ["Mega"] = 510.24, ["Mega|Fly"] = 393.75, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 523.93}},
    ["rbxassetid://16088265753"] = {name = "Flaming Fox", prices = {["default"] = 59.06, ["Fly"] = 91.88, ["Ride"] = 84, ["Fly|Ride"] = 157.5, ["Neon"] = 403.99, ["Neon|Fly"] = 423.57, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 553.59, ["Mega|Ride"] = 1220.63, ["Mega|Fly|Ride"] = 1260}},
    ["rbxassetid://84105347355723"] = {name = "Gibbon", prices = {["default"] = 2.1, ["Ride"] = 21.2, ["Fly|Ride"] = 131.25, ["Neon"] = 4.99, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 282.19, ["Mega"] = 40.37, ["Mega|Ride"] = 46.32}},
    ["rbxassetid://9543194411"] = {name = "Swordfish", prices = {["default"] = 2.1, ["Fly"] = 21.9, ["Ride"] = 12.72, ["Fly|Ride"] = 39.37, ["Neon"] = 2.1, ["Neon|Ride"] = 21.19, ["Neon|Fly|Ride"] = 69.27, ["Mega"] = 27.57, ["Mega|Fly"] = 157.5, ["Mega|Ride"] = 46.25, ["Mega|Fly|Ride"] = 115.5}},
    ["rbxassetid://11706157391"] = {name = "Steppe Lion", prices = {["default"] = 2.63, ["Ride"] = 40.25, ["Fly|Ride"] = 57.21, ["Neon"] = 70.97, ["Neon|Ride"] = 423.57, ["Mega"] = 379.52, ["Mega|Ride"] = 590.62, ["Mega|Fly|Ride"] = 638.04}},
    ["rbxassetid://18119064023"] = {name = "Bald Eagle", prices = {["default"] = 258.41, ["Fly"] = 312.38, ["Ride"] = 353.77, ["Fly|Ride"] = 506.29, ["Neon|Ride"] = 1482.48, ["Mega"] = 6238.88, ["Mega|Fly|Ride"] = 5614.68}},
    ["rbxassetid://6060991172"] = {name = "Lynx", prices = {["default"] = 23.63, ["Fly"] = 209.89, ["Ride"] = 55.13, ["Neon"] = 168, ["Neon|Ride"] = 192.51, ["Neon|Fly|Ride"] = 313.69, ["Mega|Ride"] = 598.7, ["Mega|Fly|Ride"] = 654.94}},
    ["rbxassetid://10614198346"] = {name = "Pomeranian", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 6.5, ["Neon|Ride"] = 30.19, ["Mega"] = 72.56, ["Mega|Ride"] = 110.14, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://13663102008"] = {name = "Angler Fish", prices = {["default"] = 2.1, ["Fly"] = 211.84, ["Ride"] = 15.89, ["Fly|Ride"] = 52.49, ["Neon"] = 15.75, ["Neon|Ride"] = 84.73, ["Mega"] = 211.32, ["Mega|Ride"] = 294}},
    ["rbxassetid://5067925193"] = {name = "Toy Monkey", prices = {["default"] = 42, ["Fly"] = 211.82, ["Ride"] = 39.38, ["Fly|Ride"] = 57.7, ["Neon"] = 273.28, ["Neon|Ride"] = 270.12, ["Neon|Fly|Ride"] = 272.45, ["Mega"] = 2552.13, ["Mega|Ride"] = 745.5, ["Mega|Fly|Ride"] = 920.91}},
    ["rbxassetid://15698960105"] = {name = "Kookaburra", prices = {["default"] = 76.07, ["Fly"] = 184.31, ["Ride"] = 103.95, ["Fly|Ride"] = 155.09, ["Neon"] = 456.72, ["Neon|Ride"] = 458.77, ["Neon|Fly|Ride"] = 413.44, ["Mega"] = 3119.99, ["Mega|Fly|Ride"] = 2162.07}},
    ["rbxassetid://14266900917"] = {name = "Ring-tailed Lemur", prices = {["default"] = 196.88, ["Fly"] = 396.1, ["Ride"] = 249.98, ["Fly|Ride"] = 388.73, ["Neon"] = 920.3, ["Neon|Ride"] = 813.75, ["Neon|Fly|Ride"] = 983.87, ["Mega"] = 4962.82, ["Mega|Fly|Ride"] = 3115.88}},
    ["rbxassetid://10467419131"] = {name = "Leopard Cat", prices = {["default"] = 9.19, ["Fly"] = 66.75, ["Ride"] = 30.19, ["Fly|Ride"] = 155.56, ["Neon"] = 78.75, ["Neon|Ride"] = 127.09, ["Neon|Fly|Ride"] = 283.95, ["Mega"] = 367.5, ["Mega|Ride"] = 376.22, ["Mega|Fly|Ride"] = 430.5}},
    ["rbxassetid://6498256485"] = {name = "Crab", prices = {["default"] = 2.1, ["Fly"] = 16.96, ["Ride"] = 19.07, ["Fly|Ride"] = 40.51, ["Neon"] = 6.46, ["Neon|Fly"] = 70.96, ["Neon|Ride"] = 23.07, ["Neon|Fly|Ride"] = 67.78, ["Mega"] = 150.94, ["Mega|Ride"] = 142.25, ["Mega|Fly|Ride"] = 124.69}},
    ["rbxassetid://5721843587"] = {name = "Glyptodon", prices = {["default"] = 2.1, ["Fly"] = 38.99, ["Ride"] = 21.2, ["Fly|Ride"] = 48.57, ["Neon"] = 20.76, ["Neon|Ride"] = 40.25, ["Neon|Fly|Ride"] = 96.68, ["Mega"] = 234.63, ["Mega|Ride"] = 170.63, ["Mega|Fly|Ride"] = 240.09}},
    ["rbxassetid://13979141397"] = {name = "Giant Anteater", prices = {["default"] = 254.19, ["Ride"] = 305.37, ["Fly|Ride"] = 409.9, ["Neon"] = 1256.07, ["Neon|Ride"] = 1400.44, ["Neon|Fly|Ride"] = 1684.41, ["Mega|Fly|Ride"] = 5104.25}},
    ["rbxassetid://109730629255705"] = {name = "Ruddy Duck", prices = {["default"] = 2.1, ["Ride"] = 84.75, ["Neon"] = 6.34, ["Neon|Fly|Ride"] = 118125, ["Mega"] = 23.63, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 106.36}},
    ["rbxassetid://6498259006"] = {name = "Clownfish", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 15.9, ["Fly|Ride"] = 70.97, ["Neon"] = 19.07, ["Neon|Ride"] = 48.72, ["Neon|Fly|Ride"] = 80.82, ["Mega"] = 166.5, ["Mega|Ride"] = 276.49, ["Mega|Fly|Ride"] = 221.08}},
    ["rbxassetid://11758569695"] = {name = "Amami Rabbit", prices = {["default"] = 12.72, ["Ride"] = 140.18, ["Neon"] = 77.42, ["Neon|Ride"] = 127.62, ["Neon|Fly|Ride"] = 313.71, ["Mega"] = 459.38, ["Mega|Ride"] = 482.84, ["Mega|Fly|Ride"] = 497.44}},
    ["rbxassetid://11505509482"] = {name = "Ice Wolf", prices = {["default"] = 70.14, ["Fly"] = 104.87, ["Ride"] = 69.91, ["Fly|Ride"] = 91.88, ["Neon"] = 325.5, ["Neon|Ride"] = 551.25, ["Neon|Fly|Ride"] = 328.13, ["Mega|Fly|Ride"] = 1374.19}},
    ["rbxassetid://9994480266"] = {name = "Royal Palace Spaniel", prices = {["default"] = 20.98, ["Fly"] = 24.94, ["Ride"] = 26.73, ["Fly|Ride"] = 57.33, ["Neon"] = 108.43, ["Neon|Fly"] = 113.32, ["Neon|Ride"] = 77.24, ["Neon|Fly|Ride"] = 127.5, ["Mega"] = 709.29, ["Mega|Ride"] = 993.21, ["Mega|Fly|Ride"] = 379.58}},
    ["rbxassetid://100897154120273"] = {name = "Clumpty", prices = {["default"] = 2.1, ["Ride"] = 57.21, ["Neon"] = 2.1, ["Neon|Ride"] = 30.16, ["Neon|Fly|Ride"] = 197.81, ["Mega"] = 17.37, ["Mega|Fly|Ride"] = 425.36}},
    ["rbxassetid://11108831285"] = {name = "Ocelot", prices = {["default"] = 2.1, ["Fly"] = 23.08, ["Ride"] = 15.75, ["Neon"] = 2.1, ["Neon|Ride"] = 20.05, ["Neon|Fly|Ride"] = 67.38, ["Mega"] = 13.13, ["Mega|Ride"] = 37.24, ["Mega|Fly|Ride"] = 76.94}},
    ["rbxassetid://99323773370664"] = {name = "Dire Wolf", prices = {["default"] = 5.25, ["Ride"] = 39.38, ["Fly|Ride"] = 142.28, ["Neon"] = 19.67, ["Neon|Fly"] = 116.13, ["Neon|Ride"] = 48.56, ["Neon|Fly|Ride"] = 71.27, ["Mega"] = 110.25, ["Mega|Ride"] = 124.69, ["Mega|Fly|Ride"] = 264.03}},
    ["rbxassetid://17649307413"] = {name = "Mini Pig", prices = {["default"] = 1430.63, ["Ride"] = 1443.75, ["Fly|Ride"] = 1417.5, ["Neon"] = 3281.25, ["Neon|Ride"] = 4659.18, ["Neon|Fly|Ride"] = 4265.63, ["Mega"] = 18290.2, ["Mega|Fly|Ride"] = 13636.88}},
    ["rbxassetid://12720029753"] = {name = "Border Collie", prices = {["default"] = 448.88, ["Fly"] = 600.56, ["Ride"] = 511.88, ["Fly|Ride"] = 544.69, ["Neon|Ride"] = 1815.47, ["Neon|Fly|Ride"] = 1874.38, ["Mega"] = 13889.03, ["Mega|Fly|Ride"] = 5805.01}},
    ["rbxassetid://4440866760"] = {name = "Pig", prices = {["default"] = 308.44, ["Fly"] = 472.5, ["Ride"] = 315, ["Fly|Ride"] = 393.75, ["Neon"] = 735.08, ["Neon|Fly"] = 694.32, ["Neon|Ride"] = 740.18, ["Neon|Fly|Ride"] = 738.94, ["Mega|Fly|Ride"] = 3086.85}},
    ["rbxassetid://4506925854"] = {name = "Arctic Fox", prices = {["default"] = 244.38, ["Fly"] = 290.64, ["Ride"] = 287.68, ["Fly|Ride"] = 358.32, ["Neon"] = 847.33, ["Neon|Fly"] = 590.63, ["Neon|Ride"] = 721.88, ["Neon|Fly|Ride"] = 748.13, ["Mega|Fly|Ride"] = 2661.08}},
    ["rbxassetid://11758575618"] = {name = "Black Moon Bear", prices = {["default"] = 2.1, ["Fly"] = 28.62, ["Ride"] = 15.1, ["Fly|Ride"] = 33.9, ["Neon"] = 2.1, ["Neon|Fly"] = 154.87, ["Neon|Ride"] = 25.5, ["Neon|Fly|Ride"] = 51.19, ["Mega"] = 40.37, ["Mega|Ride"] = 120.39, ["Mega|Fly|Ride"] = 170.16}},
    ["rbxassetid://15547272520"] = {name = "Christmas Pudding Pup", prices = {["default"] = 141.63, ["Ride"] = 185.95, ["Fly|Ride"] = 291.38, ["Neon"] = 614.76, ["Neon|Ride"] = 642.49, ["Neon|Fly|Ride"] = 649.69, ["Mega"] = 2694.63, ["Mega|Ride"] = 2270.34, ["Mega|Fly|Ride"] = 2362.5}},
    ["rbxassetid://78519945248690"] = {name = "Zombie Chick", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 23.08, ["Fly|Ride"] = 36.75, ["Neon"] = 10.48, ["Neon|Ride"] = 32.84, ["Neon|Fly|Ride"] = 113.79, ["Mega"] = 39.38, ["Mega|Ride"] = 70.2, ["Mega|Fly|Ride"] = 206.07}},
    ["rbxassetid://10357178561"] = {name = "Ibis", prices = {["default"] = 2.1, ["Fly"] = 20.04, ["Ride"] = 15.9, ["Fly|Ride"] = 36.3, ["Neon"] = 11.66, ["Neon|Ride"] = 31.14, ["Neon|Fly|Ride"] = 127.62, ["Mega"] = 142.51, ["Mega|Ride"] = 136.13, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://96759122303055"] = {name = "Clubtail Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Neon"] = 3.71, ["Mega"] = 23.63, ["Mega|Ride"] = 127.62, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://12778628897"] = {name = "Karate Gorilla", prices = {["default"] = 87.91, ["Ride"] = 66.94, ["Fly|Ride"] = 367.55, ["Neon"] = 241.5, ["Neon|Ride"] = 282.75, ["Mega"] = 1216.53, ["Mega|Ride"] = 775.41, ["Mega|Fly|Ride"] = 957.06}},
    ["rbxassetid://13104121371"] = {name = "Poison Dart Frog", prices = {["default"] = 2.1, ["Fly"] = 65.6, ["Ride"] = 29.54, ["Neon"] = 28.6, ["Neon|Fly|Ride"] = 283.95, ["Mega"] = 142.51, ["Mega|Ride"] = 283.95}},
    ["rbxassetid://71881209536633"] = {name = "Humbug", prices = {["default"] = 2.1, ["Ride"] = 32.82, ["Neon"] = 2.63, ["Neon|Fly"] = 36.02, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 171.32, ["Mega"] = 15.75, ["Mega|Fly"] = 106.36, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 70.88}},
    ["rbxassetid://11109314958"] = {name = "Ghost Wolf", prices = {["default"] = 2.1, ["Fly"] = 31.79, ["Ride"] = 15.74, ["Fly|Ride"] = 57.21, ["Neon"] = 3.93, ["Neon|Fly"] = 86.63, ["Neon|Ride"] = 24.36, ["Neon|Fly|Ride"] = 72.17, ["Mega"] = 51.19, ["Mega|Fly"] = 99.8, ["Mega|Ride"] = 62.78, ["Mega|Fly|Ride"] = 129.94}},
    ["rbxassetid://16088267136"] = {name = "Wildfire Hawk", prices = {["default"] = 3.94, ["Fly"] = 57.21, ["Ride"] = 20.77, ["Fly|Ride"] = 52.5, ["Neon"] = 26.81, ["Neon|Fly"] = 42.37, ["Neon|Ride"] = 47.25, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 237.57, ["Mega|Fly|Ride"] = 425.36}},
    ["rbxassetid://16898328648"] = {name = "Preppy Capuchin Monkey", prices = {["default"] = 9.17, ["Ride"] = 32.85, ["Neon"] = 115.75, ["Neon|Ride"] = 141.9, ["Mega"] = 391.34, ["Mega|Ride"] = 340.3}},
    ["rbxassetid://15921713413"] = {name = "Thorny Devil", prices = {["default"] = 2.1, ["Ride"] = 24.38, ["Fly|Ride"] = 52.5, ["Neon"] = 42, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 694.46, ["Mega"] = 308.43, ["Mega|Ride"] = 459.38}},
    ["rbxassetid://16441364976"] = {name = "Gold Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 20.14, ["Fly|Ride"] = 84, ["Neon"] = 3.15, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 57.44, ["Mega"] = 38.06, ["Mega|Ride"] = 124.69, ["Mega|Fly|Ride"] = 141.75}},
    ["rbxassetid://8077189117"] = {name = "Puffin", prices = {["default"] = 141.75, ["Fly"] = 196.88, ["Ride"] = 130.2, ["Fly|Ride"] = 195.57, ["Neon"] = 1274.07, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 792.07, ["Neon|Fly|Ride"] = 1254.81, ["Mega"] = 8507.07, ["Mega|Fly|Ride"] = 2493.75}},
    ["rbxassetid://8663441120"] = {name = "Lunar Tiger", prices = {["default"] = 2.1, ["Fly"] = 18.32, ["Ride"] = 15.75, ["Fly|Ride"] = 62.29, ["Neon"] = 2.1, ["Neon|Ride"] = 15.91, ["Neon|Fly|Ride"] = 54.39, ["Mega"] = 25.54, ["Mega|Ride"] = 34.72, ["Mega|Fly|Ride"] = 82.82}},
    ["rbxassetid://17174216294"] = {name = "Skunk", prices = {["default"] = 6.56, ["Ride"] = 57.21, ["Fly|Ride"] = 141.94, ["Neon"] = 32.82, ["Neon|Ride"] = 104.41, ["Mega"] = 229.69, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 635.25}},
    ["rbxassetid://13981141292"] = {name = "Kiwi", prices = {["default"] = 40.06, ["Ride"] = 45.94, ["Fly|Ride"] = 170.63, ["Neon"] = 211.84, ["Neon|Ride"] = 177.32, ["Neon|Fly|Ride"] = 432.89, ["Mega"] = 687.75, ["Mega|Ride"] = 729.2, ["Mega|Fly|Ride"] = 772.02}},
    ["rbxassetid://3409443617"] = {name = "Meerkat", prices = {["default"] = 160.99, ["Ride"] = 196.45, ["Fly|Ride"] = 264.36, ["Neon"] = 875.95, ["Neon|Ride"] = 834.75, ["Neon|Fly|Ride"] = 748.13, ["Mega|Fly|Ride"] = 3543.75}},
    ["rbxassetid://99042906016947"] = {name = "Seafoam Butterfly", prices = {["default"] = 13.6, ["Neon"] = 111.57, ["Neon|Ride"] = 79.44, ["Mega"] = 286.79, ["Mega|Ride"] = 406.88, ["Mega|Fly|Ride"] = 447.93}},
    ["rbxassetid://15504847683"] = {name = "Gingerbread Hare", prices = {["default"] = 14.41, ["Fly"] = 84.74, ["Ride"] = 118.13, ["Fly|Ride"] = 423.67, ["Neon"] = 111.57, ["Neon|Ride"] = 169.98, ["Neon|Fly|Ride"] = 231, ["Mega"] = 515.29, ["Mega|Ride"] = 636.98, ["Mega|Fly|Ride"] = 552.98}},
    ["rbxassetid://15302316802"] = {name = "Peppermint Penguin", prices = {["default"] = 779.29, ["Fly"] = 1439.82, ["Ride"] = 917.44, ["Fly|Ride"] = 1036.88, ["Neon|Ride"] = 3971.76, ["Neon|Fly|Ride"] = 3478.13, ["Mega|Fly|Ride"] = 10742.82}},
    ["rbxassetid://10318106124"] = {name = "Scarlet Butterfly", prices = {["default"] = 34.13, ["Fly"] = 20.83, ["Ride"] = 27.57, ["Fly|Ride"] = 42, ["Neon"] = 20.88, ["Neon|Fly"] = 111.57, ["Neon|Ride"] = 77.57, ["Neon|Fly|Ride"] = 180.55, ["Mega"] = 134.01, ["Mega|Fly"] = 567.87, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 533.4}},
    ["rbxassetid://14145989411"] = {name = "Toy Poodle", prices = {["default"] = 3.93, ["Fly"] = 39.38, ["Ride"] = 26.25, ["Neon"] = 31.15, ["Neon|Ride"] = 61.35, ["Neon|Fly|Ride"] = 144.74, ["Mega"] = 155.11, ["Mega|Ride"] = 145.95, ["Mega|Fly|Ride"] = 229.69}},
    ["rbxassetid://82833859118891"] = {name = "Snowy Mammoth", prices = {["default"] = 2.1, ["Fly"] = 49.61, ["Ride"] = 17.37, ["Fly|Ride"] = 942.38, ["Neon"] = 8.28, ["Neon|Ride"] = 36.74, ["Neon|Fly|Ride"] = 198.65, ["Mega"] = 131.25, ["Mega|Fly"] = 147.83, ["Mega|Ride"] = 127.62, ["Mega|Fly|Ride"] = 247.7}},
    ["rbxassetid://12917346501"] = {name = "Happy Duckling", prices = {["default"] = 12.77, ["Fly"] = 44.45, ["Ride"] = 38.07, ["Fly|Ride"] = 70.88, ["Neon"] = 52.49, ["Neon|Ride"] = 91.08, ["Neon|Fly|Ride"] = 142.51, ["Mega"] = 413.37, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 672.07}},
    ["rbxassetid://7064993901"] = {name = "2021 Uplift Butterfly", prices = {["default"] = 5.92, ["Fly"] = 28.88, ["Ride"] = 21.2, ["Fly|Ride"] = 49.8, ["Neon"] = 27.57, ["Neon|Fly"] = 28.61, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 71.27, ["Mega"] = 276.88, ["Mega|Fly"] = 157.61, ["Mega|Ride"] = 252.76, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://10926054144"] = {name = "Slug", prices = {["default"] = 2.1, ["Ride"] = 19.07, ["Neon"] = 6.39, ["Neon|Fly"] = 13125, ["Neon|Ride"] = 27.36, ["Neon|Fly|Ride"] = 129.94, ["Mega"] = 54.81, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 425.36}},
    ["rbxassetid://11571113906"] = {name = "Glacier Moth", prices = {["default"] = 140.44, ["Ride"] = 205.43, ["Fly|Ride"] = 422.63, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 1165.48, ["Mega|Fly|Ride"] = 2977.49}},
    ["rbxassetid://73641371341710"] = {name = "Ice Cube", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Fly|Ride"] = 52.5, ["Neon"] = 7.87, ["Neon|Fly"] = 77.24, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 99.75, ["Mega"] = 61.35, ["Mega|Fly"] = 142.51, ["Mega|Ride"] = 89.65, ["Mega|Fly|Ride"] = 197.98}},
    ["rbxassetid://13077767764"] = {name = "Eel", prices = {["default"] = 6.38, ["Fly"] = 42.38, ["Neon"] = 15.9, ["Neon|Ride"] = 313.69, ["Mega"] = 169.32, ["Mega|Ride"] = 129.74, ["Mega|Fly|Ride"] = 397.72}},
    ["rbxassetid://134995672989153"] = {name = "Hammerhead Shark", prices = {["default"] = 141.92, ["Fly"] = 36.88, ["Ride"] = 15.91, ["Neon"] = 30.73, ["Neon|Ride"] = 49.87, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 107.63, ["Mega|Ride"] = 153.67, ["Mega|Fly|Ride"] = 257.25}},
    ["rbxassetid://15555939727"] = {name = "Snow Monkey", prices = {["default"] = 88.36, ["Fly"] = 252, ["Ride"] = 144.38, ["Fly|Ride"] = 299.25, ["Neon"] = 311.06, ["Neon|Ride"] = 420, ["Neon|Fly|Ride"] = 638.04, ["Mega"] = 2655.19, ["Mega|Ride"] = 1680, ["Mega|Fly|Ride"] = 1321.57}},
    ["rbxassetid://11758575992"] = {name = "Water Rabbit", prices = {["default"] = 23.31, ["Fly"] = 39.38, ["Ride"] = 48.91, ["Fly|Ride"] = 141.94, ["Neon"] = 68.25, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 340.3, ["Mega"] = 420, ["Mega|Ride"] = 656.67, ["Mega|Fly|Ride"] = 619.92}},
    ["rbxassetid://90987982535884"] = {name = "Great Pyrenees", prices = {["default"] = 18.38, ["Ride"] = 93.21, ["Neon"] = 98.44, ["Neon|Ride"] = 113.67, ["Neon|Fly|Ride"] = 212.68, ["Mega"] = 420, ["Mega|Ride"] = 393.74, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://84560154336174"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 31.15, ["Neon"] = 2.1, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 35.44, ["Mega"] = 24.44, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 219.19}},
    ["rbxassetid://4506847061"] = {name = "Reindeer", prices = {["default"] = 64.31, ["Fly"] = 91.41, ["Ride"] = 82.67, ["Fly|Ride"] = 157.5, ["Neon"] = 236.25, ["Neon|Fly"] = 262.49, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 301.88, ["Mega|Fly|Ride"] = 993.21}},
    ["rbxassetid://98687388677942"] = {name = "Moonpine", prices = {["default"] = 2.1, ["Ride"] = 19.02, ["Neon"] = 3.94, ["Neon|Fly|Ride"] = 588, ["Mega"] = 57.22}},
    ["rbxassetid://11109032702"] = {name = "Green Amazon", prices = {["default"] = 10.92, ["Fly"] = 119.97, ["Ride"] = 25.44, ["Fly|Ride"] = 73.82, ["Neon"] = 32.82, ["Neon|Ride"] = 62.26, ["Neon|Fly|Ride"] = 144.38, ["Mega"] = 389.82, ["Mega|Ride"] = 310.52, ["Mega|Fly|Ride"] = 378.67}},
    ["rbxassetid://3743730108"] = {name = "Black Panther", prices = {["default"] = 48.57, ["Ride"] = 68.25, ["Fly|Ride"] = 131.25, ["Neon"] = 211.84, ["Neon|Fly"] = 285.92, ["Neon|Ride"] = 240.07, ["Neon|Fly|Ride"] = 346.5, ["Mega"] = 1152.73, ["Mega|Ride"] = 1036.82, ["Mega|Fly|Ride"] = 945}},
    ["rbxassetid://3181727398"] = {name = "Chocolate Labrador", prices = {["default"] = 2.1, ["Fly"] = 15.9, ["Ride"] = 14.15, ["Fly|Ride"] = 47.24, ["Neon"] = 2.1, ["Neon|Fly"] = 27.55, ["Neon|Ride"] = 15.83, ["Neon|Fly|Ride"] = 36.18, ["Mega"] = 14.44, ["Mega|Ride"] = 36.18, ["Mega|Fly|Ride"] = 95.71}},
    ["rbxassetid://134636987874448"] = {name = "Nebula Snake", prices = {["default"] = 3.94, ["Ride"] = 23.14, ["Fly|Ride"] = 98.65, ["Neon"] = 15.74, ["Neon|Ride"] = 77.24, ["Neon|Fly|Ride"] = 134.01, ["Mega"] = 127.62, ["Mega|Ride"] = 142.51, ["Mega|Fly|Ride"] = 241.5}},
    ["rbxassetid://13104122150"] = {name = "Hippo", prices = {["default"] = 11.81, ["Ride"] = 36.75, ["Neon"] = 113.34, ["Neon|Ride"] = 130.27, ["Neon|Fly|Ride"] = 280.56, ["Mega"] = 528.61, ["Mega|Ride"] = 397.72, ["Mega|Fly|Ride"] = 531.7}},
    ["rbxassetid://103821295208934"] = {name = "Black Rhino", prices = {["default"] = 2.1, ["Ride"] = 18.06, ["Fly|Ride"] = 211.84, ["Neon"] = 2.1, ["Neon|Ride"] = 26.25, ["Mega"] = 14.43, ["Mega|Ride"] = 86.82, ["Mega|Fly|Ride"] = 331.42}},
    ["rbxassetid://14782580070"] = {name = "Undead Elk", prices = {["default"] = 3.42, ["Fly"] = 210, ["Ride"] = 19.94, ["Fly|Ride"] = 78.75, ["Neon"] = 19.69, ["Neon|Ride"] = 62.26, ["Neon|Fly|Ride"] = 142.38, ["Mega"] = 262.5, ["Mega|Fly"] = 787.5, ["Mega|Ride"] = 312.53, ["Mega|Fly|Ride"] = 406.88}},
    ["rbxassetid://8566683782"] = {name = "Giant Blue Scarab", prices = {["default"] = 10.01, ["Fly"] = 65.63, ["Ride"] = 21, ["Fly|Ride"] = 77.28, ["Neon"] = 92.28, ["Neon|Ride"] = 96.38, ["Neon|Fly|Ride"] = 328.13, ["Mega|Ride"] = 380.63, ["Mega|Fly|Ride"] = 772.02}},
    ["rbxassetid://14850232913"] = {name = "Cute-A-Cabra", prices = {["default"] = 2.1, ["Ride"] = 42, ["Fly|Ride"] = 77.7, ["Neon"] = 24.38, ["Neon|Fly"] = 699.57, ["Neon|Ride"] = 45.54, ["Mega"] = 115.5, ["Mega|Ride"] = 184.83, ["Mega|Fly|Ride"] = 242.94}},
    ["rbxassetid://15508248825"] = {name = "Eggnog Dog", prices = {["default"] = 9.19, ["Fly"] = 2118.33, ["Ride"] = 141.75, ["Fly|Ride"] = 396.14, ["Neon"] = 52.5, ["Neon|Ride"] = 105.91, ["Neon|Fly|Ride"] = 6172.52, ["Mega"] = 311.31, ["Mega|Ride"] = 355.19, ["Mega|Fly|Ride"] = 383.33}},
    ["rbxassetid://17822797244"] = {name = "Orange Betta Fish", prices = {["default"] = 2.1, ["Ride"] = 17.71, ["Fly|Ride"] = 196.88, ["Neon"] = 5.25, ["Neon|Ride"] = 39.38, ["Mega"] = 57.44, ["Mega|Ride"] = 89.34, ["Mega|Fly|Ride"] = 227.57}},
    ["rbxassetid://9922274393"] = {name = "Retired Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://103431939950304"] = {name = "Pink Dog", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 22.08, ["Mega|Ride"] = 172.94, ["Mega|Fly|Ride"] = 424.3}},
    ["rbxassetid://15227882502"] = {name = "Christmas Future Egg", prices = {["default"] = 26.25}},
    ["rbxassetid://12597276740"] = {name = "Red Sand Dollar", prices = {["default"] = 52.5, ["Fly"] = 78.75, ["Ride"] = 70.32, ["Fly|Ride"] = 113.34, ["Neon"] = 1050, ["Neon|Ride"] = 125.14, ["Neon|Fly|Ride"] = 1063.39, ["Mega|Ride"] = 1134.65, ["Mega|Fly|Ride"] = 889.88}},
    ["rbxassetid://136447612467002"] = {name = "Glyptodon Ducky", prices = {["default"] = 2.1, ["Fly|Ride"] = 141.94, ["Neon"] = 2.1, ["Neon|Ride"] = 52.5, ["Mega"] = 26.25, ["Mega|Ride"] = 85.09, ["Mega|Fly|Ride"] = 319.03}},
    ["rbxassetid://101033810950061"] = {name = "Sea Slug", prices = {["default"] = 492.19, ["Ride"] = 422.83, ["Fly|Ride"] = 589.32, ["Neon"] = 1412.93, ["Neon|Ride"] = 1692.14, ["Neon|Fly|Ride"] = 2977.49, ["Mega"] = 17014.13, ["Mega|Fly|Ride"] = 5840.63}},
    ["rbxassetid://14353536658"] = {name = "Birthday Butterfly 2023", prices = {["default"] = 2.1, ["Fly"] = 49.88, ["Ride"] = 25.72, ["Fly|Ride"] = 65.63, ["Neon"] = 24.94, ["Neon|Ride"] = 31.26, ["Neon|Fly|Ride"] = 108.82, ["Mega"] = 131.25, ["Mega|Fly|Ride"] = 517.79}},
    ["rbxassetid://9938967851"] = {name = "Tan Chow-Chow", prices = {["default"] = 2.1, ["Fly"] = 91.88, ["Ride"] = 11.82, ["Fly|Ride"] = 59.33, ["Neon"] = 15.75, ["Neon|Ride"] = 27.06, ["Neon|Fly|Ride"] = 87.94, ["Mega"] = 127.62, ["Mega|Ride"] = 108.82, ["Mega|Fly|Ride"] = 262.75}},
    ["rbxassetid://14448124117"] = {name = "Chipmunk", prices = {["default"] = 13.12, ["Ride"] = 59.07, ["Fly|Ride"] = 106.32, ["Neon"] = 80.07, ["Neon|Ride"] = 105.29, ["Neon|Fly|Ride"] = 198.87, ["Mega"] = 791.31, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 459.37}},
    ["rbxassetid://13104108894"] = {name = "Lammergeier", prices = {["default"] = 6.39, ["Fly"] = 33.91, ["Ride"] = 28.62, ["Fly|Ride"] = 196.88, ["Neon"] = 13.13, ["Mega"] = 98.44, ["Mega|Ride"] = 178.26, ["Mega|Fly|Ride"] = 708.75}},
    ["rbxassetid://14446659851"] = {name = "Raccoon", prices = {["default"] = 10.61, ["Ride"] = 59.07, ["Fly|Ride"] = 78.75, ["Neon"] = 47.25, ["Neon|Fly"] = 28097.99, ["Neon|Ride"] = 113.67, ["Neon|Fly|Ride"] = 546.59, ["Mega"] = 319.03, ["Mega|Ride"] = 375.26, ["Mega|Fly|Ride"] = 487.6}},
    ["rbxassetid://84477079324217"] = {name = "Peachick", prices = {["default"] = 3.03, ["Fly"] = 105, ["Ride"] = 25.33, ["Fly|Ride"] = 59.07, ["Neon"] = 14.44, ["Neon|Ride"] = 61.95, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 141.75, ["Mega|Fly"] = 491.29, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 317.63}},
    ["rbxassetid://9718162456"] = {name = "Donkey", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 13.78, ["Fly|Ride"] = 34.13, ["Neon"] = 2.1, ["Neon|Fly"] = 41.99, ["Neon|Ride"] = 15.9, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 11.8, ["Mega|Fly"] = 62.52, ["Mega|Ride"] = 31.87}},
    ["rbxassetid://93800993117604"] = {name = "Love Bird", prices = {["default"] = 5.64, ["Fly"] = 69.21, ["Ride"] = 38.82, ["Fly|Ride"] = 157.94, ["Neon"] = 44.63, ["Neon|Fly"] = 385.01, ["Neon|Ride"] = 62.49, ["Neon|Fly|Ride"] = 196.87, ["Mega"] = 462.98, ["Mega|Ride"] = 437.07, ["Mega|Fly|Ride"] = 313.68}},
    ["rbxassetid://13665143675"] = {name = "Lion Cub", prices = {["default"] = 282.19, ["Ride"] = 262.5, ["Fly|Ride"] = 400.21, ["Neon"] = 1480.49, ["Neon|Ride"] = 1412.59, ["Neon|Fly|Ride"] = 1181.25, ["Mega|Fly|Ride"] = 4054.33}},
    ["rbxassetid://13883284001"] = {name = "Ice Cream Hermit Crab", prices = {["default"] = 80.21, ["Ride"] = 141.94, ["Fly|Ride"] = 7766.83, ["Neon"] = 403.82, ["Neon|Ride"] = 803.27, ["Neon|Fly|Ride"] = 624.23, ["Mega"] = 2100.19, ["Mega|Ride"] = 3360, ["Mega|Fly|Ride"] = 1841.8}},
    ["rbxassetid://8938701212"] = {name = "Woodpecker", prices = {["default"] = 2.1, ["Fly"] = 40.51, ["Ride"] = 15.9, ["Fly|Ride"] = 39.35, ["Neon"] = 13.13, ["Neon|Ride"] = 29.98, ["Neon|Fly|Ride"] = 65.63, ["Mega|Fly"] = 211.62, ["Mega|Ride"] = 92.53, ["Mega|Fly|Ride"] = 142.25}},
    ["rbxassetid://4800190034"] = {name = "Toucan", prices = {["default"] = 2.1, ["Fly"] = 22.32, ["Ride"] = 14.44, ["Fly|Ride"] = 38.14, ["Neon"] = 5.25, ["Neon|Fly"] = 15.9, ["Neon|Ride"] = 23.07, ["Neon|Fly|Ride"] = 56.44, ["Mega"] = 55.16, ["Mega|Fly"] = 155.11, ["Mega|Ride"] = 63.66, ["Mega|Fly|Ride"] = 115.5}},
    ["rbxassetid://15886122789"] = {name = "Deathstalker Scorpion", prices = {["default"] = 2.1, ["Ride"] = 22.32, ["Fly|Ride"] = 98.44, ["Neon"] = 14.44, ["Mega"] = 111.57, ["Mega|Ride"] = 105}},
    ["rbxassetid://12139402705"] = {name = "Sheeeeep", prices = {["default"] = 222.41, ["Ride"] = 183.75, ["Fly|Ride"] = 291.38, ["Neon"] = 1383.96, ["Neon|Ride"] = 910.62, ["Neon|Fly|Ride"] = 1061.82, ["Mega|Fly|Ride"] = 4678.9}},
    ["rbxassetid://7126720389"] = {name = "Hydra", prices = {["default"] = 2.1, ["Fly"] = 19.67, ["Ride"] = 15.74, ["Fly|Ride"] = 32.43, ["Neon"] = 13, ["Neon|Fly"] = 154.47, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 63.81, ["Mega"] = 201.41, ["Mega|Ride"] = 227.57, ["Mega|Fly|Ride"] = 247.7}},
    ["rbxassetid://17662289865"] = {name = "Punk Pony", prices = {["default"] = 2.1, ["Ride"] = 108.43, ["Fly|Ride"] = 211.84, ["Neon"] = 18.47, ["Neon|Ride"] = 30.19, ["Mega"] = 155.11, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 212.68}},
    ["rbxassetid://84009422958505"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 144.38, ["Ride"] = 75.48, ["Neon"] = 2.97, ["Neon|Ride"] = 65.63, ["Mega"] = 38.11, ["Mega|Ride"] = 63.81, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://9473352533"] = {name = "Space Whale", prices = {["default"] = 23.63, ["Fly"] = 54.95, ["Ride"] = 23.51, ["Fly|Ride"] = 52.5, ["Neon"] = 76.13, ["Neon|Fly"] = 82.62, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 105, ["Mega"] = 510.43, ["Mega|Ride"] = 501.38, ["Mega|Fly|Ride"] = 618.08}},
    ["rbxassetid://71528203783155"] = {name = "Pupcake", prices = {["default"] = 45.91, ["Ride"] = 78.25, ["Fly|Ride"] = 254.21, ["Neon"] = 91.8, ["Neon|Ride"] = 171.62, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 380.24, ["Mega|Fly"] = 2233.12, ["Mega|Ride"] = 415.17, ["Mega|Fly|Ride"] = 576.19}},
    ["rbxassetid://4440867010"] = {name = "Drake", prices = {["default"] = 25.43, ["Fly"] = 153.77, ["Ride"] = 41.99, ["Fly|Ride"] = 77.97, ["Neon"] = 136.58, ["Neon|Ride"] = 94.5, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 1048.5, ["Mega|Ride"] = 563.79, ["Mega|Fly|Ride"] = 552.57}},
    ["rbxassetid://9708962205"] = {name = "Parakeet", prices = {["default"] = 2.1, ["Fly"] = 12.73, ["Ride"] = 15.74, ["Fly|Ride"] = 51.45, ["Neon"] = 2.1, ["Neon|Fly"] = 17.12, ["Neon|Ride"] = 17.37, ["Neon|Fly|Ride"] = 45.93, ["Mega"] = 12.75, ["Mega|Ride"] = 30.18, ["Mega|Fly|Ride"] = 99.98}},
    ["rbxassetid://4883302468"] = {name = "Shrew", prices = {["default"] = 157.49, ["Fly"] = 196.87, ["Ride"] = 169.37, ["Fly|Ride"] = 249.38, ["Neon"] = 733, ["Neon|Ride"] = 721.88, ["Neon|Fly|Ride"] = 616.88, ["Mega|Fly|Ride"] = 3148.69}},
    ["rbxassetid://11507151679"] = {name = "Irish Elk", prices = {["default"] = 11.69, ["Fly"] = 65.63, ["Ride"] = 35.44, ["Fly|Ride"] = 52.97, ["Neon"] = 45.94, ["Neon|Ride"] = 99.56, ["Neon|Fly|Ride"] = 309.04, ["Mega"] = 350.94, ["Mega|Ride"] = 350.94, ["Mega|Fly|Ride"] = 478.13}},
    ["rbxassetid://17163957321"] = {name = "Blue Jay", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Fly|Ride"] = 57.21, ["Neon"] = 6.56, ["Neon|Ride"] = 70.96, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 61.69, ["Mega|Fly"] = 111.57, ["Mega|Ride"] = 136.13, ["Mega|Fly|Ride"] = 149.3}},
    ["rbxassetid://8705079225"] = {name = "Abyssinian Cat", prices = {["default"] = 2.1, ["Fly"] = 28.62, ["Ride"] = 17.31, ["Fly|Ride"] = 42.47, ["Neon"] = 2.1, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 63.81, ["Mega"] = 15.73, ["Mega|Fly"] = 118.06, ["Mega|Ride"] = 37.27, ["Mega|Fly|Ride"] = 100.71}},
    ["rbxassetid://17059483392"] = {name = "Velociraptor", prices = {["default"] = 2.1, ["Ride"] = 19.55, ["Fly|Ride"] = 99.58, ["Neon"] = 16.96, ["Neon|Fly|Ride"] = 113.96, ["Mega"] = 91.88, ["Mega|Ride"] = 185.05, ["Mega|Fly|Ride"] = 354.38}},
    ["rbxassetid://16548686870"] = {name = "Hamster", prices = {["default"] = 6.15, ["Fly"] = 45.55, ["Ride"] = 23.31, ["Fly|Ride"] = 39.38, ["Neon"] = 27.28, ["Neon|Ride"] = 39.9, ["Neon|Fly|Ride"] = 115.76, ["Mega"] = 261.44, ["Mega|Ride"] = 370.13, ["Mega|Fly|Ride"] = 298.57}},
    ["rbxassetid://13883285383"] = {name = "Castle Hermit Crab", prices = {["default"] = 7.88, ["Neon"] = 30.17, ["Neon|Ride"] = 123.36, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 262.5, ["Mega|Ride"] = 269.68, ["Mega|Fly|Ride"] = 358.13}},
    ["rbxassetid://82240382561696"] = {name = "Cocoadile", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 73.79, ["Neon|Fly|Ride"] = 425.36, ["Mega"] = 26.25, ["Mega|Ride"] = 85.09, ["Mega|Fly|Ride"] = 212.68}},
    ["rbxassetid://74702714943302"] = {name = "Grave Owl", prices = {["default"] = 6.55, ["Ride"] = 23.18, ["Fly|Ride"] = 95.34, ["Neon"] = 18.38, ["Neon|Fly"] = 102.27, ["Neon|Ride"] = 31.78, ["Neon|Fly|Ride"] = 105.79, ["Mega"] = 78.75, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 265.86}},
    ["rbxassetid://97556530589327"] = {name = "Bison", prices = {["default"] = 2.1, ["Ride"] = 30.19, ["Neon"] = 2.63, ["Neon|Ride"] = 53.82, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 21.29, ["Mega|Ride"] = 38.07, ["Mega|Fly|Ride"] = 154.61}},
    ["rbxassetid://11694855214"] = {name = "Shetland Pony Dark Brown", prices = {["default"] = 2.1, ["Fly"] = 40.05, ["Ride"] = 24.94, ["Fly|Ride"] = 2824.79, ["Neon"] = 4.25, ["Neon|Ride"] = 18.32, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 27.57, ["Mega|Ride"] = 68.25, ["Mega|Fly|Ride"] = 186.38}},
    ["rbxassetid://14398823196"] = {name = "Alpaca", prices = {["default"] = 1207.5, ["Ride"] = 1246.88, ["Fly|Ride"] = 1397.82, ["Neon|Ride"] = 5717.02, ["Neon|Fly|Ride"] = 3937.5, ["Mega|Fly|Ride"] = 14681.63}},
    ["rbxassetid://5721843716"] = {name = "Pterodactyl", prices = {["default"] = 2.1, ["Fly"] = 19.67, ["Ride"] = 13.12, ["Fly|Ride"] = 36.75, ["Neon"] = 14.44, ["Neon|Fly"] = 35.44, ["Neon|Ride"] = 41.49, ["Neon|Fly|Ride"] = 85.03, ["Mega"] = 91.88, ["Mega|Ride"] = 142.51, ["Mega|Fly|Ride"] = 229.69}},
    ["rbxassetid://82057257613990"] = {name = "Unicorn Ducky", prices = {["default"] = 2.1, ["Ride"] = 57.18, ["Neon"] = 14.44, ["Neon|Ride"] = 87.94, ["Mega"] = 27.66, ["Mega|Fly"] = 212.63, ["Mega|Ride"] = 151.7, ["Mega|Fly|Ride"] = 414.73}},
    ["rbxassetid://4708551366"] = {name = "Frog", prices = {["default"] = 6.57, ["Ride"] = 19.07, ["Fly|Ride"] = 45.94, ["Neon"] = 36.03, ["Neon|Ride"] = 47.18, ["Neon|Fly|Ride"] = 84, ["Mega|Ride"] = 228.38, ["Mega|Fly|Ride"] = 328.12}},
    ["rbxassetid://4800189682"] = {name = "Starfish", prices = {["default"] = 2.1, ["Fly"] = 19.07, ["Ride"] = 15.72, ["Fly|Ride"] = 42.47, ["Neon"] = 6.38, ["Neon|Fly"] = 23.63, ["Neon|Ride"] = 20.55, ["Neon|Fly|Ride"] = 48.56, ["Mega"] = 45.74, ["Mega|Ride"] = 68.25, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://16736753854"] = {name = "Candy Cane Snail", prices = {["default"] = 56.44, ["Fly"] = 141.94, ["Ride"] = 112.88, ["Fly|Ride"] = 369.07, ["Neon"] = 291.38, ["Neon|Ride"] = 341.25, ["Mega"] = 1081.05, ["Mega|Ride"] = 774.38, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://10393730410"] = {name = "Orca", prices = {["default"] = 2.1, ["Ride"] = 16.9, ["Fly|Ride"] = 706.47, ["Neon"] = 4.25, ["Neon|Ride"] = 63.55, ["Mega"] = 45.94, ["Mega|Ride"] = 109.5, ["Mega|Fly|Ride"] = 287.44}},
    ["rbxassetid://111642509798043"] = {name = "Toxic Kaijunior", prices = {["default"] = 2.1, ["Fly"] = 73.5, ["Ride"] = 21.27, ["Fly|Ride"] = 57.21, ["Neon"] = 9.16, ["Neon|Ride"] = 48.57, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 127.62, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 137.82}},
    ["rbxassetid://14146181621"] = {name = "Tawny Frogmouth", prices = {["default"] = 2.1, ["Fly"] = 31.79, ["Ride"] = 131.24, ["Fly|Ride"] = 65.63, ["Neon"] = 8.43, ["Neon|Fly"] = 62.26, ["Neon|Ride"] = 283.95, ["Neon|Fly|Ride"] = 105.29, ["Mega"] = 75.51, ["Mega|Ride"] = 131.25}},
    ["rbxassetid://9474010501"] = {name = "Ribbon Seal", prices = {["default"] = 2.1, ["Ride"] = 18.54, ["Fly|Ride"] = 52.5, ["Neon"] = 3.42, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 24.92, ["Mega|Fly"] = 422.63, ["Mega|Ride"] = 40.94, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://6776872152"] = {name = "Red Squirrel", prices = {["default"] = 9.19, ["Fly"] = 21, ["Ride"] = 17.31, ["Fly|Ride"] = 38.59, ["Neon|Ride"] = 103.79, ["Neon|Fly|Ride"] = 93.59, ["Mega"] = 377.52, ["Mega|Ride"] = 526.39, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://84140820920420"] = {name = "Siamese Cat", prices = {["default"] = 813.75, ["Ride"] = 984.38, ["Fly|Ride"] = 984.38, ["Neon"] = 2100, ["Neon|Ride"] = 2362.5, ["Neon|Fly|Ride"] = 2067.19, ["Mega"] = 5104.25, ["Mega|Ride"] = 6097.45, ["Mega|Fly|Ride"] = 4790.62}},
    ["rbxassetid://3181727773"] = {name = "Bunny", prices = {["default"] = 2.1, ["Fly"] = 11.82, ["Ride"] = 15.72, ["Fly|Ride"] = 49.9, ["Neon"] = 2.6, ["Neon|Fly"] = 28.61, ["Neon|Ride"] = 15.9, ["Neon|Fly|Ride"] = 60.38, ["Mega"] = 24.93, ["Mega|Ride"] = 50.77, ["Mega|Fly|Ride"] = 120.68}},
    ["rbxassetid://17120012859"] = {name = "Praying Mantis", prices = {["default"] = 6.38, ["Fly|Ride"] = 116.82, ["Neon"] = 65.63, ["Neon|Ride"] = 125.98, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 157.5, ["Mega|Ride"] = 203.75, ["Mega|Fly|Ride"] = 239.96}},
    ["rbxassetid://4440866528"] = {name = "Turkey", prices = {["default"] = 45.93, ["Fly"] = 104.05, ["Ride"] = 64.26, ["Fly|Ride"] = 128.47, ["Neon"] = 493.59, ["Neon|Ride"] = 353.69, ["Neon|Fly|Ride"] = 425.36, ["Mega"] = 2932.91, ["Mega|Fly|Ride"] = 1363.69}},
    ["rbxassetid://9287841987"] = {name = "Black Springer Spaniel", prices = {["default"] = 57.75, ["Ride"] = 86.86, ["Fly|Ride"] = 91.88, ["Neon"] = 137.7, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 850.71, ["Mega"] = 638.51, ["Mega|Ride"] = 654.33, ["Mega|Fly|Ride"] = 731.48}},
    ["rbxassetid://87613898139280"] = {name = "Ranger Beaver", prices = {["default"] = 9.98, ["Ride"] = 42.38, ["Fly|Ride"] = 141.94, ["Neon"] = 39.38, ["Neon|Ride"] = 60.14, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 381.77, ["Mega|Ride"] = 341.25, ["Mega|Fly|Ride"] = 446.64}},
    ["rbxassetid://88389663444803"] = {name = "Mirai Moth", prices = {["default"] = 26.25, ["Fly"] = 69.92, ["Ride"] = 39.38, ["Neon"] = 73.5, ["Neon|Ride"] = 257.07, ["Neon|Fly|Ride"] = 212.57, ["Mega"] = 279.24, ["Mega|Ride"] = 289.37, ["Mega|Fly|Ride"] = 462.98}},
    ["rbxassetid://128469688002747"] = {name = "Moonlight Moth", prices = {["default"] = 157.5, ["Fly"] = 262.5, ["Neon"] = 227.07, ["Neon|Ride"] = 283.95, ["Neon|Fly|Ride"] = 716.62, ["Mega"] = 624.23, ["Mega|Ride"] = 564.12, ["Mega|Fly|Ride"] = 663.56}},
    ["rbxassetid://13936753561"] = {name = "Dylan", prices = {["default"] = 7.87}},
    ["rbxassetid://10606175827"] = {name = "Koi Carp", prices = {["default"] = 7.88, ["Ride"] = 28.62, ["Neon"] = 39.35, ["Neon|Ride"] = 91.08, ["Neon|Fly|Ride"] = 142.51, ["Mega"] = 174.41, ["Mega|Ride"] = 163.62, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://84529929751558"] = {name = "Old King Coal", prices = {["default"] = 2.63, ["Ride"] = 40.38, ["Neon"] = 26.25, ["Mega"] = 706.11}},
    ["rbxassetid://11706110842"] = {name = "Snowball Pet", prices = {["default"] = 39.25, ["Fly"] = 106.14, ["Ride"] = 52.5, ["Fly|Ride"] = 92.16, ["Neon"] = 203.38, ["Neon|Ride"] = 194.2, ["Neon|Fly|Ride"] = 221.2, ["Mega"] = 618.08, ["Mega|Ride"] = 582.75, ["Mega|Fly|Ride"] = 593.25}},
    ["rbxassetid://6404812664"] = {name = "Ladybug", prices = {["default"] = 2.1, ["Fly"] = 15.58, ["Ride"] = 16.99, ["Fly|Ride"] = 39.98, ["Neon"] = 14.21, ["Neon|Fly"] = 26.85, ["Neon|Ride"] = 25.3, ["Neon|Fly|Ride"] = 56.44, ["Mega"] = 283.95, ["Mega|Ride"] = 223.13, ["Mega|Fly|Ride"] = 177.19}},
    ["rbxassetid://95046891836017"] = {name = "Clover Cow", prices = {["default"] = 3.82, ["Fly"] = 211.84, ["Ride"] = 27.56, ["Fly|Ride"] = 52.49, ["Neon"] = 19.94, ["Neon|Ride"] = 42.37, ["Neon|Fly|Ride"] = 125.49, ["Mega"] = 65.63, ["Mega|Ride"] = 123.38, ["Mega|Fly|Ride"] = 212.46}},
    ["rbxassetid://123759251940984"] = {name = "Oakee Knight", prices = {["default"] = 2.1, ["Neon"] = 3.94, ["Mega"] = 28.43, ["Mega|Ride"] = 142.51}},
    ["rbxassetid://9287842106"] = {name = "Brown Springer Spaniel", prices = {["default"] = 42, ["Ride"] = 46.15, ["Fly|Ride"] = 96.41, ["Neon"] = 113.45, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 418.04, ["Mega"] = 459.38, ["Mega|Ride"] = 567.87, ["Mega|Fly|Ride"] = 576.18}},
    ["rbxassetid://83890934284839"] = {name = "Zeopod", prices = {["default"] = 2.1, ["Fly"] = 131.24, ["Ride"] = 27.56, ["Fly|Ride"] = 70.97, ["Neon"] = 6.57, ["Neon|Fly"] = 145.69, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 223.13, ["Mega"] = 78.75, ["Mega|Ride"] = 170.63}},
    ["rbxassetid://107096792267421"] = {name = "General Sheepdog", prices = {["default"] = 5.25, ["Ride"] = 41.32, ["Neon"] = 31.5, ["Neon|Ride"] = 141.75, ["Neon|Fly|Ride"] = 297.76, ["Mega"] = 295.32, ["Mega|Ride"] = 210, ["Mega|Fly|Ride"] = 325.41}},
    ["rbxassetid://5721844511"] = {name = "Woolly Mammoth", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 17.05, ["Fly|Ride"] = 44.63, ["Neon"] = 19.69, ["Neon|Ride"] = 20.76, ["Neon|Fly|Ride"] = 57.39, ["Mega|Ride"] = 236.25, ["Mega|Fly|Ride"] = 212.68}},
    ["rbxassetid://8143039445"] = {name = "Summer Walrus", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 17.19, ["Fly|Ride"] = 52.5, ["Neon"] = 57, ["Neon|Ride"] = 70.96, ["Neon|Fly|Ride"] = 261.59, ["Mega"] = 236.25, ["Mega|Ride"] = 212.68, ["Mega|Fly|Ride"] = 419.35}},
    ["rbxassetid://136696735147963"] = {name = "Chilling Spider", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Neon"] = 14.44, ["Neon|Ride"] = 96.66, ["Mega"] = 180.69, ["Mega|Ride"] = 261.85, ["Mega|Fly|Ride"] = 309.04}},
    ["rbxassetid://133768672320906"] = {name = "Catte", prices = {["default"] = 26.25, ["Ride"] = 105, ["Neon"] = 136.24, ["Neon|Ride"] = 178.5, ["Mega"] = 744.38, ["Mega|Ride"] = 656.25, ["Mega|Fly|Ride"] = 794.07}},
    ["rbxassetid://12139319231"] = {name = "Feesh", prices = {["default"] = 15.25, ["Ride"] = 42.38, ["Neon"] = 57.21, ["Neon|Ride"] = 142.74, ["Mega"] = 993.21, ["Mega|Ride"] = 735}},
    ["rbxassetid://13685039170"] = {name = "Lobster", prices = {["default"] = 3.94, ["Ride"] = 65.63, ["Neon"] = 50.9, ["Mega"] = 334.69, ["Mega|Ride"] = 452.57, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://87668315398037"] = {name = "Mecha R4BBIT", prices = {["default"] = 19.08, ["Ride"] = 66.75, ["Fly|Ride"] = 246.82, ["Neon"] = 196.88, ["Neon|Ride"] = 787.5, ["Neon|Fly|Ride"] = 303.27, ["Mega"] = 393.75, ["Mega|Ride"] = 530.64, ["Mega|Fly|Ride"] = 576.85}},
    ["rbxassetid://120262676323297"] = {name = "Kelp Hunter", prices = {["default"] = 2.1, ["Ride"] = 127.11, ["Neon"] = 17.36, ["Mega"] = 618.08, ["Mega|Ride"] = 425.36}},
    ["rbxassetid://12403864254"] = {name = "Gorilla", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 17.82, ["Fly|Ride"] = 39.38, ["Neon"] = 3.93, ["Neon|Fly"] = 37.08, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 137.81, ["Mega"] = 40.69, ["Mega|Ride"] = 61.95, ["Mega|Fly|Ride"] = 115.5}},
    ["rbxassetid://124908510040897"] = {name = "Mistletroll", prices = {["default"] = 3.14, ["Ride"] = 44.63, ["Neon"] = 21.2, ["Neon|Fly"] = 461.08, ["Neon|Ride"] = 49.79, ["Neon|Fly|Ride"] = 199.5, ["Mega"] = 127.47, ["Mega|Ride"] = 131.22, ["Mega|Fly|Ride"] = 265.86}},
    ["rbxassetid://11189235896"] = {name = "Persian Cat", prices = {["default"] = 2.1, ["Fly"] = 31.49, ["Ride"] = 15.91, ["Fly|Ride"] = 56.44, ["Neon"] = 6.38, ["Neon|Ride"] = 22.92, ["Neon|Fly|Ride"] = 71.12, ["Mega"] = 28.72, ["Mega|Fly"] = 127.62, ["Mega|Ride"] = 50, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://14457148635"] = {name = "Magma Snail", prices = {["default"] = 2.1, ["Ride"] = 21, ["Fly|Ride"] = 118.13, ["Neon"] = 13.86, ["Neon|Ride"] = 113.32, ["Neon|Fly|Ride"] = 142.51, ["Mega"] = 99.98, ["Mega|Ride"] = 231, ["Mega|Fly|Ride"] = 299.91}},
    ["rbxassetid://11694853423"] = {name = "Shetland Pony White", prices = {["default"] = 3.94, ["Ride"] = 19.5, ["Fly|Ride"] = 529.59, ["Neon"] = 35.67, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 211.62, ["Mega"] = 462.98, ["Mega|Ride"] = 425.36, ["Mega|Fly|Ride"] = 927.94}},
    ["rbxassetid://4621220568"] = {name = "Rat", prices = {["default"] = 2.1, ["Ride"] = 23.08, ["Fly|Ride"] = 62.29, ["Neon"] = 23.16, ["Neon|Fly"] = 105.69, ["Neon|Ride"] = 37.16, ["Neon|Fly|Ride"] = 78.59, ["Mega|Ride"] = 353.06, ["Mega|Fly|Ride"] = 324.09}},
    ["rbxassetid://8938702150"] = {name = "Pine Marten", prices = {["default"] = 2.1, ["Fly"] = 33.71, ["Ride"] = 17.28, ["Fly|Ride"] = 32.92, ["Neon"] = 19.07, ["Neon|Ride"] = 33.97, ["Neon|Fly|Ride"] = 86.63, ["Mega"] = 166.69, ["Mega|Ride"] = 142.51, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://120359009390464"] = {name = "Turtle Doves", prices = {["default"] = 6.27, ["Ride"] = 40.38, ["Fly|Ride"] = 84, ["Neon"] = 10.4, ["Neon|Fly"] = 437.07, ["Neon|Ride"] = 74.8, ["Neon|Fly|Ride"] = 126.55, ["Mega"] = 55.08, ["Mega|Fly"] = 353.06, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 216.56}},
    ["rbxassetid://71032455578324"] = {name = "Chihuahua", prices = {["default"] = 4.25, ["Ride"] = 13.13, ["Fly|Ride"] = 525, ["Neon"] = 52.47, ["Neon|Ride"] = 128.51, ["Neon|Fly|Ride"] = 241.4, ["Mega"] = 282.19, ["Mega|Ride"] = 350.83, ["Mega|Fly|Ride"] = 417.38}},
    ["rbxassetid://11505487641"] = {name = "Ram", prices = {["default"] = 46.1, ["Ride"] = 76.99, ["Fly|Ride"] = 133.47, ["Neon"] = 209.99, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 315, ["Mega"] = 1134.65, ["Mega|Ride"] = 958.13, ["Mega|Fly|Ride"] = 889.88}},
    ["rbxassetid://117821626163847"] = {name = "Chanekeh", prices = {["default"] = 2.1, ["Ride"] = 19.92, ["Neon"] = 2.1, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 28.7, ["Mega"] = 19.16, ["Mega|Fly"] = 85.09, ["Mega|Ride"] = 45.74, ["Mega|Fly|Ride"] = 99.75}},
    ["rbxassetid://14266737982"] = {name = "Cassowary", prices = {["default"] = 10.48, ["Ride"] = 131.25, ["Neon"] = 70.46, ["Neon|Fly|Ride"] = 105, ["Mega"] = 520.42, ["Mega|Ride"] = 462.98, ["Mega|Fly|Ride"] = 850.71}},
    ["rbxassetid://13693650831"] = {name = "Leopard Shark", prices = {["default"] = 39.37, ["Ride"] = 78.75, ["Fly|Ride"] = 1036.92, ["Neon"] = 190.31, ["Neon|Ride"] = 254.16, ["Neon|Fly|Ride"] = 744.38, ["Mega|Ride"] = 971.95, ["Mega|Fly|Ride"] = 1110.54}},
    ["rbxassetid://100909868233186"] = {name = "Kappakid", prices = {["default"] = 9.19, ["Fly"] = 190.32, ["Ride"] = 23.14, ["Fly|Ride"] = 63.56, ["Neon"] = 35.44, ["Neon|Ride"] = 66.94, ["Neon|Fly|Ride"] = 309.04, ["Mega"] = 131.25, ["Mega|Ride"] = 170.62, ["Mega|Fly|Ride"] = 308.44}},
    ["rbxassetid://127061844219486"] = {name = "Patchy Bear", prices = {["default"] = 2.1, ["Fly"] = 157.5, ["Ride"] = 18.38, ["Fly|Ride"] = 127.11, ["Neon"] = 3.72, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 23.41, ["Mega|Ride"] = 49.88, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://6998402749"] = {name = "Merhorse", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 20.77, ["Fly|Ride"] = 46.61, ["Neon"] = 10.71, ["Neon|Fly"] = 70.96, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 84.03, ["Mega|Fly"] = 212.68, ["Mega|Ride"] = 106.36, ["Mega|Fly|Ride"] = 225.45}},
    ["rbxassetid://3181727196"] = {name = "Beaver", prices = {["default"] = 2.1, ["Fly"] = 14.57, ["Ride"] = 13.12, ["Fly|Ride"] = 43.19, ["Neon"] = 2.1, ["Neon|Fly"] = 15.94, ["Neon|Ride"] = 24.36, ["Neon|Fly|Ride"] = 63.74, ["Mega"] = 20.48, ["Mega|Ride"] = 69.57, ["Mega|Fly|Ride"] = 127.62}},
    ["rbxassetid://10377935981"] = {name = "Badger", prices = {["default"] = 2.1, ["Fly"] = 64.32, ["Ride"] = 15.75, ["Fly|Ride"] = 91.32, ["Neon"] = 2.63, ["Neon|Fly"] = 42.02, ["Neon|Ride"] = 27.34, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 22.3, ["Mega|Fly"] = 168, ["Mega|Ride"] = 53.34, ["Mega|Fly|Ride"] = 115.77}},
    ["rbxassetid://118143096743818"] = {name = "Granny Wolf", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 39.38, ["Mega"] = 15.96, ["Mega|Fly|Ride"] = 301.88}},
    ["rbxassetid://18819382634"] = {name = "Singularity Beetle", prices = {["default"] = 3.89, ["Ride"] = 105, ["Fly|Ride"] = 360.13, ["Neon"] = 39.38, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 179.72, ["Mega"] = 174.57, ["Mega|Ride"] = 113.79, ["Mega|Fly|Ride"] = 912.85}},
    ["rbxassetid://13664716167"] = {name = "Ostrich", prices = {["default"] = 5.25, ["Ride"] = 19.69, ["Fly|Ride"] = 155.71, ["Neon"] = 77.44, ["Neon|Ride"] = 69.57, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 347.24, ["Mega|Ride"] = 261.19, ["Mega|Fly|Ride"] = 425.36}},
    ["rbxassetid://3710822879"] = {name = "Penguin", prices = {["default"] = 9.24, ["Fly"] = 21.93, ["Ride"] = 18.38, ["Fly|Ride"] = 54.18, ["Neon"] = 33.33, ["Neon|Ride"] = 40.69, ["Neon|Fly|Ride"] = 111.57, ["Mega|Ride"] = 283.7, ["Mega|Fly|Ride"] = 343.43}},
    ["rbxassetid://12778628745"] = {name = "Chef Gorilla", prices = {["default"] = 87.94, ["Ride"] = 141.94, ["Fly|Ride"] = 196.87, ["Neon"] = 423.67, ["Neon|Ride"] = 524.18, ["Mega"] = 1317.54, ["Mega|Ride"] = 1501.28, ["Mega|Fly|Ride"] = 1382.41}},
    ["rbxassetid://138841259551372"] = {name = "Vermilion Butterfly", prices = {["default"] = 9.19, ["Fly"] = 77.31, ["Ride"] = 65.63, ["Fly|Ride"] = 151.09, ["Neon"] = 49.83, ["Mega"] = 539.17, ["Mega|Fly"] = 652.93, ["Mega|Ride"] = 210.67}},
    ["rbxassetid://3181727125"] = {name = "Snow Puma", prices = {["default"] = 2.1, ["Fly"] = 18.8, ["Ride"] = 19.69, ["Fly|Ride"] = 57.21, ["Neon"] = 2.49, ["Neon|Fly"] = 41.99, ["Neon|Ride"] = 18.93, ["Neon|Fly|Ride"] = 59.56, ["Mega"] = 27.66, ["Mega|Ride"] = 76.13}},
    ["rbxassetid://3181728160"] = {name = "Shiba Inu", prices = {["default"] = 2.1, ["Fly"] = 14.68, ["Ride"] = 14.44, ["Fly|Ride"] = 32.65, ["Neon"] = 3.73, ["Neon|Fly"] = 15.74, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 27.86, ["Mega|Fly"] = 142.51, ["Mega|Ride"] = 32.43, ["Mega|Fly|Ride"] = 87.46}},
    ["rbxassetid://3261465893"] = {name = "Blue Dog", prices = {["default"] = 360.93, ["Fly"] = 494.64, ["Ride"] = 372.67, ["Fly|Ride"] = 455.44, ["Neon|Fly|Ride"] = 1443.75, ["Mega|Fly|Ride"] = 6948.16}},
    ["rbxassetid://15504846154"] = {name = "Eggnog Hare", prices = {["default"] = 4.87, ["Ride"] = 26.23, ["Fly|Ride"] = 307.95, ["Neon"] = 36.03, ["Neon|Ride"] = 74.13, ["Neon|Fly|Ride"] = 142.51, ["Mega"] = 338.63, ["Mega|Ride"] = 309.04, ["Mega|Fly|Ride"] = 531.7}},
    ["rbxassetid://4708551244"] = {name = "Dingo", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 15.74, ["Fly|Ride"] = 52.5, ["Neon"] = 3.89, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 32.82, ["Mega"] = 23.23, ["Mega|Ride"] = 48.92, ["Mega|Fly|Ride"] = 103.69}},
    ["rbxassetid://140434791311540"] = {name = "French Bulldog", prices = {["default"] = 63, ["Ride"] = 105.61, ["Fly|Ride"] = 205.49, ["Neon"] = 196.86, ["Neon|Ride"] = 289.08, ["Neon|Fly|Ride"] = 533.51, ["Mega"] = 822.59, ["Mega|Ride"] = 850.71, ["Mega|Fly|Ride"] = 812.02}},
    ["rbxassetid://5067924710"] = {name = "Monkey", prices = {["default"] = 2.1, ["Fly"] = 21.25, ["Ride"] = 15.91, ["Fly|Ride"] = 44.63, ["Neon"] = 7.82, ["Neon|Fly"] = 41.43, ["Neon|Ride"] = 28.72, ["Neon|Fly|Ride"] = 69.45, ["Mega"] = 78.75, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 98.44, ["Mega|Fly|Ride"] = 244.67}},
    ["rbxassetid://73677246948616"] = {name = "Black Tiger", prices = {["default"] = 2.1, ["Fly"] = 42.38, ["Fly|Ride"] = 154.55, ["Neon"] = 2.1, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 75.51, ["Mega"] = 14.43, ["Mega|Ride"] = 84.99, ["Mega|Fly|Ride"] = 159.52}},
    ["rbxassetid://17662893972"] = {name = "Pretty Pony", prices = {["default"] = 43.74, ["Fly"] = 131.14, ["Ride"] = 59.07, ["Fly|Ride"] = 109.58, ["Neon"] = 131.25, ["Neon|Fly"] = 268.98, ["Neon|Ride"] = 183.75, ["Neon|Fly|Ride"] = 314.9, ["Mega"] = 1081.05, ["Mega|Ride"] = 643.13, ["Mega|Fly|Ride"] = 702.19}},
    ["rbxassetid://16722908853"] = {name = "Dotted Eggy", prices = {["default"] = 2.1, ["Ride"] = 28.62, ["Neon"] = 4.7, ["Neon|Ride"] = 29.98, ["Mega"] = 50, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 262.49}},
    ["rbxassetid://3409443896"] = {name = "Wild Boar", prices = {["default"] = 42, ["Ride"] = 49.43, ["Fly|Ride"] = 131.25, ["Neon"] = 390.32, ["Neon|Ride"] = 307.78, ["Mega|Ride"] = 769.9, ["Mega|Fly|Ride"] = 1029.37}},
    ["rbxassetid://12432807176"] = {name = "Possum", prices = {["default"] = 3.94, ["Ride"] = 30.19, ["Neon"] = 36.74, ["Neon|Ride"] = 421.32, ["Mega"] = 190.98, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 425.36}},
    ["rbxassetid://94550121082603"] = {name = "Lionfish", prices = {["default"] = 2.1, ["Fly"] = 70.97, ["Ride"] = 32.82, ["Fly|Ride"] = 282.8, ["Neon"] = 8.58, ["Neon|Ride"] = 28.12, ["Neon|Fly|Ride"] = 406.88, ["Mega"] = 57.38, ["Mega|Ride"] = 569.63, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://15096097714"] = {name = "Evil Rock", prices = {["default"] = 17.35, ["Ride"] = 69.92, ["Fly|Ride"] = 282.8, ["Neon"] = 136.6, ["Neon|Ride"] = 196.88, ["Mega"] = 787.5, ["Mega|Ride"] = 2605.32, ["Mega|Fly|Ride"] = 1120.83}},
    ["rbxassetid://117664495619345"] = {name = "Fire Foal", prices = {["default"] = 2.1, ["Fly"] = 25.14, ["Ride"] = 18.14, ["Fly|Ride"] = 240.71, ["Neon"] = 3.82, ["Neon|Fly"] = 91.35, ["Neon|Ride"] = 36.9, ["Neon|Fly|Ride"] = 96.47, ["Mega"] = 27.57, ["Mega|Ride"] = 62.46, ["Mega|Fly|Ride"] = 170.16}},
    ["rbxassetid://8938701683"] = {name = "Red Cardinal", prices = {["default"] = 2.1, ["Fly"] = 57.21, ["Ride"] = 13.79, ["Fly|Ride"] = 39.38, ["Neon"] = 72.45, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 113.79, ["Mega"] = 127.62}},
    ["rbxassetid://12489700965"] = {name = "Tarsier", prices = {["default"] = 7.88, ["Ride"] = 25.98, ["Neon"] = 48.57, ["Neon|Ride"] = 72.33, ["Neon|Fly|Ride"] = 217.88, ["Mega"] = 321.83, ["Mega|Ride"] = 239.96, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://11765322595"] = {name = "Gingerbread Reindeer", prices = {["default"] = 14.44, ["Ride"] = 70.88, ["Fly|Ride"] = 108.93, ["Neon"] = 91.88, ["Neon|Ride"] = 126, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 393.75, ["Mega|Ride"] = 443.2, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://16382424275"] = {name = "Nautilus", prices = {["default"] = 51.44, ["Fly"] = 77.31, ["Ride"] = 36.54, ["Fly|Ride"] = 52.5, ["Neon"] = 39.38, ["Neon|Ride"] = 80.49, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 210, ["Mega|Ride"] = 279.57, ["Mega|Fly|Ride"] = 359.62}},
    ["rbxassetid://93997399823425"] = {name = "Chocolate Dutch Guinea Pig", prices = {["default"] = 58.99, ["Fly"] = 139.8, ["Ride"] = 105, ["Fly|Ride"] = 211.84, ["Neon"] = 259.88, ["Neon|Fly"] = 409.81, ["Neon|Ride"] = 282.75, ["Neon|Fly|Ride"] = 341.25, ["Mega"] = 1276.07, ["Mega|Ride"] = 1088.07, ["Mega|Fly|Ride"] = 1118.52}},
    ["rbxassetid://75866760046580"] = {name = "Skelebat", prices = {["default"] = 2.1, ["Ride"] = 23.63, ["Fly|Ride"] = 145.69, ["Neon"] = 9.19, ["Neon|Ride"] = 42.37, ["Neon|Fly|Ride"] = 155.11, ["Mega"] = 77.32, ["Mega|Ride"] = 116.6, ["Mega|Fly|Ride"] = 198.19}},
    ["rbxassetid://111661922676557"] = {name = "Momma Moose", prices = {["default"] = 4.65, ["Ride"] = 28.88, ["Fly|Ride"] = 84.75, ["Neon"] = 18.38, ["Neon|Ride"] = 70.96, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 129.12, ["Mega|Fly"] = 283.95, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 257.25}},
    ["rbxassetid://17059860310"] = {name = "Elasmosaurus", prices = {["default"] = 5.25, ["Ride"] = 41.22, ["Fly|Ride"] = 157.5, ["Neon"] = 52.49, ["Neon|Ride"] = 124.97, ["Neon|Fly|Ride"] = 637.59, ["Mega"] = 361.57, ["Mega|Ride"] = 334.26, ["Mega|Fly|Ride"] = 380.63}},
    ["rbxassetid://10306934599"] = {name = "Camel", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 12.68, ["Fly|Ride"] = 34.61, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 15.9, ["Neon|Fly|Ride"] = 46.32, ["Mega"] = 9.85, ["Mega|Fly"] = 77.57, ["Mega|Ride"] = 28.72, ["Mega|Fly|Ride"] = 76.41}},
    ["rbxassetid://13104107016"] = {name = "Puffer Fish", prices = {["default"] = 49.87, ["Fly"] = 113.34, ["Ride"] = 106.52, ["Fly|Ride"] = 209.99, ["Neon"] = 169.95, ["Neon|Fly"] = 2400.55, ["Neon|Ride"] = 294, ["Neon|Fly|Ride"] = 520, ["Mega"] = 1081.05, ["Mega|Ride"] = 761.25, ["Mega|Fly|Ride"] = 865.88}},
    ["rbxassetid://17183022910"] = {name = "Mole", prices = {["default"] = 2.1, ["Ride"] = 20.83, ["Fly|Ride"] = 72.19, ["Neon"] = 3.94, ["Neon|Fly"] = 63.55, ["Neon|Ride"] = 185.05, ["Mega"] = 41.99, ["Mega|Fly"] = 113.79, ["Mega|Ride"] = 99.98, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://5721844051"] = {name = "Stegosaurus", prices = {["default"] = 2.1, ["Fly"] = 28.49, ["Ride"] = 12.99, ["Fly|Ride"] = 84.75, ["Neon"] = 8.5, ["Neon|Ride"] = 100.61, ["Neon|Fly|Ride"] = 105, ["Mega"] = 99.98, ["Mega|Ride"] = 142.51, ["Mega|Fly|Ride"] = 216.45}},
    ["rbxassetid://114921997566126"] = {name = "S'mores Raccoon", prices = {["default"] = 77.44, ["Ride"] = 126.45, ["Fly|Ride"] = 249.38, ["Neon"] = 183.75, ["Neon|Ride"] = 314.45, ["Neon|Fly|Ride"] = 320.24, ["Mega"] = 830.82, ["Mega|Ride"] = 936.25, ["Mega|Fly|Ride"] = 825.57}},
    ["rbxassetid://93038040448121"] = {name = "Nurse Shark", prices = {["default"] = 2.1, ["Ride"] = 24.93, ["Neon"] = 8.49, ["Neon|Fly"] = 46.12, ["Neon|Ride"] = 49.74, ["Neon|Fly|Ride"] = 148.17, ["Mega"] = 63.73, ["Mega|Ride"] = 1134.65, ["Mega|Fly|Ride"] = 231.14}},
    ["rbxassetid://13936750528"] = {name = "River", prices = {["default"] = 5.24}},
    ["rbxassetid://103142927308458"] = {name = "Black-Footed Ferret", prices = {["default"] = 2.1, ["Fly"] = 42.38, ["Ride"] = 23.63, ["Fly|Ride"] = 262.47, ["Neon"] = 4.24, ["Neon|Ride"] = 36.75, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 27.64, ["Mega|Ride"] = 90.57, ["Mega|Fly|Ride"] = 194.25}},
    ["rbxassetid://3199974219"] = {name = "Pet Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13803784751"] = {name = "Happy Clam", prices = {["default"] = 102.21, ["Ride"] = 152.25, ["Fly|Ride"] = 289.5, ["Neon"] = 503.99, ["Neon|Ride"] = 518.49, ["Neon|Fly|Ride"] = 735, ["Mega|Ride"] = 2847.75, ["Mega|Fly|Ride"] = 2552.13}},
    ["rbxassetid://13665210525"] = {name = "Warthog", prices = {["default"] = 3.93, ["Ride"] = 57.21, ["Neon"] = 9.19, ["Neon|Ride"] = 61.64, ["Mega"] = 118.13, ["Mega|Ride"] = 142.51, ["Mega|Fly|Ride"] = 390.27}},
    ["rbxassetid://18515939072"] = {name = "Black Marlin", prices = {["default"] = 2.1, ["Fly"] = 211.84, ["Neon"] = 5.25, ["Neon|Ride"] = 23.44, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 25.07, ["Mega|Ride"] = 99.8, ["Mega|Fly|Ride"] = 227.57}},
    ["rbxassetid://16075008092"] = {name = "Fanghorn Tortoise", prices = {["default"] = 2.1, ["Fly"] = 131.24, ["Ride"] = 31.15, ["Neon"] = 43.31, ["Neon|Ride"] = 57.2, ["Mega"] = 350.44, ["Mega|Ride"] = 638.04, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://8566684181"] = {name = "Giant Black Scarab", prices = {["default"] = 7.88, ["Fly"] = 75.22, ["Ride"] = 24.94, ["Fly|Ride"] = 38.06, ["Neon"] = 42.38, ["Neon|Ride"] = 114.76, ["Neon|Fly|Ride"] = 210.56, ["Mega"] = 455.44, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 313.71}},
    ["rbxassetid://118691035196137"] = {name = "Shiver Wolf", prices = {["default"] = 17.4, ["Ride"] = 51.18, ["Fly|Ride"] = 105, ["Neon"] = 99.75, ["Neon|Ride"] = 120.75, ["Neon|Fly|Ride"] = 1575, ["Mega"] = 497.44, ["Mega|Ride"] = 442.32, ["Mega|Fly|Ride"] = 567.87}},
    ["rbxassetid://3743735223"] = {name = "Brown Bear", prices = {["default"] = 104.95, ["Fly"] = 199.14, ["Ride"] = 149.44, ["Fly|Ride"] = 195.51, ["Neon"] = 498.75, ["Neon|Ride"] = 451.5, ["Neon|Fly|Ride"] = 515.75, ["Mega|Fly|Ride"] = 2388.69}},
    ["rbxassetid://3934251801"] = {name = "Sloth", prices = {["default"] = 6.57, ["Fly"] = 17.07, ["Ride"] = 14.42, ["Fly|Ride"] = 35.44, ["Neon"] = 24.44, ["Neon|Ride"] = 26.02, ["Neon|Fly|Ride"] = 72.96, ["Mega|Ride"] = 328.69, ["Mega|Fly|Ride"] = 291.45}},
    ["rbxassetid://12139338880"] = {name = "Frogspawn", prices = {["default"] = 2.63, ["Ride"] = 19.69, ["Fly|Ride"] = 42.5, ["Neon"] = 55.1, ["Neon|Ride"] = 41.99, ["Neon|Fly|Ride"] = 155.11, ["Mega"] = 145.71, ["Mega|Fly|Ride"] = 224.79}},
    ["rbxassetid://8070926551"] = {name = "Snow Leopard", prices = {["default"] = 13.13, ["Fly"] = 205.47, ["Ride"] = 65.62, ["Fly|Ride"] = 62.29, ["Neon"] = 84.04, ["Neon|Ride"] = 105, ["Mega"] = 682.88, ["Mega|Ride"] = 439.69, ["Mega|Fly|Ride"] = 616.88}},
    ["rbxassetid://76712147705770"] = {name = "Tuxedo Cat", prices = {["default"] = 40.25, ["Fly"] = 104.86, ["Ride"] = 52.5, ["Fly|Ride"] = 59.07, ["Neon"] = 131.24, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 283.95, ["Mega"] = 680.58, ["Mega|Ride"] = 742.88, ["Mega|Fly|Ride"] = 708.75}},
    ["rbxassetid://15685468962"] = {name = "Tasmanian Devil", prices = {["default"] = 15.9, ["Ride"] = 65.63, ["Neon"] = 71.14, ["Neon|Ride"] = 156.73, ["Mega"] = 380.63, ["Mega|Ride"] = 380.63, ["Mega|Fly|Ride"] = 531.7}},
    ["rbxassetid://123288277753363"] = {name = "Tri-horned Treehopper", prices = {["default"] = 164.07, ["Ride"] = 212.1, ["Fly|Ride"] = 459.38, ["Neon"] = 1412.93, ["Neon|Ride"] = 1050, ["Neon|Fly|Ride"] = 1276.07, ["Mega"] = 4962.82, ["Mega|Fly|Ride"] = 3412.5}},
    ["rbxassetid://6060987821"] = {name = "Yeti", prices = {["default"] = 27.56, ["Ride"] = 31.49, ["Fly|Ride"] = 81.38, ["Neon"] = 52.5, ["Neon|Ride"] = 183.75, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 632.72, ["Mega|Ride"] = 638.04, ["Mega|Fly|Ride"] = 689.08}},
    ["rbxassetid://9549841158"] = {name = "Zebra", prices = {["default"] = 2.1, ["Fly"] = 18.31, ["Ride"] = 14.34, ["Fly|Ride"] = 49.8, ["Neon"] = 2.1, ["Neon|Fly"] = 28.61, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 39.37, ["Mega"] = 14.27, ["Mega|Ride"] = 41.99, ["Mega|Fly|Ride"] = 95.82}},
    ["rbxassetid://13883282884"] = {name = "Hermit Crab", prices = {["default"] = 3.94, ["Ride"] = 24.94, ["Fly|Ride"] = 84.75, ["Neon"] = 11.29, ["Neon|Ride"] = 55.09, ["Neon|Fly|Ride"] = 212.57, ["Mega"] = 132.56, ["Mega|Ride"] = 313.71, ["Mega|Fly|Ride"] = 351.1}},
    ["rbxassetid://92626539723202"] = {name = "Sea Angel", prices = {["default"] = 2.1, ["Ride"] = 39.37, ["Fly|Ride"] = 157.49, ["Neon"] = 13.13, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 707.38, ["Mega"] = 52.49, ["Mega|Fly"] = 567.87, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 271.69}},
    ["rbxassetid://15848329383"] = {name = "Jellyfish", prices = {["default"] = 360.94, ["Fly"] = 576.66, ["Ride"] = 392.44, ["Fly|Ride"] = 506.63, ["Neon"] = 1271, ["Neon|Ride"] = 1588.37, ["Neon|Fly|Ride"] = 1701.42, ["Mega|Ride"] = 6380.31, ["Mega|Fly|Ride"] = 4885.1}},
    ["rbxassetid://5721843846"] = {name = "Sabertooth", prices = {["default"] = 2.1, ["Fly"] = 68.25, ["Ride"] = 13.65, ["Fly|Ride"] = 36.75, ["Neon"] = 15.94, ["Neon|Ride"] = 28.67, ["Neon|Fly|Ride"] = 71.27, ["Mega"] = 92.61, ["Mega|Ride"] = 181.47, ["Mega|Fly|Ride"] = 174.25}},
    ["rbxassetid://9475753090"] = {name = "Albatross", prices = {["default"] = 3.93, ["Fly"] = 21.21, ["Ride"] = 18.53, ["Fly|Ride"] = 58.84, ["Neon|Fly"] = 39.2, ["Neon|Ride"] = 87.9, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 297.76, ["Mega|Fly"] = 320.25, ["Mega|Ride"] = 266.93, ["Mega|Fly|Ride"] = 850.71}},
    ["rbxassetid://96894173636082"] = {name = "Clementine Owl", prices = {["default"] = 3.92, ["Fly"] = 70.97, ["Ride"] = 30.19, ["Fly|Ride"] = 70.26, ["Neon"] = 12.44, ["Neon|Fly"] = 70.96, ["Neon|Ride"] = 46.12, ["Neon|Fly|Ride"] = 104.85, ["Mega"] = 118.13, ["Mega|Fly"] = 127.62, ["Mega|Ride"] = 127.62, ["Mega|Fly|Ride"] = 248.85}},
    ["rbxassetid://10318105683"] = {name = "Orange Butterfly", prices = {["default"] = 60.38, ["Fly"] = 94.5, ["Ride"] = 52.5, ["Fly|Ride"] = 52.5, ["Neon"] = 118.13, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 618.08, ["Mega|Ride"] = 845.25, ["Mega|Fly|Ride"] = 606.38}},
    ["rbxassetid://15937689999"] = {name = "Rattlesnake", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 62.97, ["Fly|Ride"] = 99.58, ["Neon"] = 9.24, ["Neon|Fly|Ride"] = 142.51, ["Mega"] = 112.23, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 225.45, ["Mega|Fly|Ride"] = 915.48}},
    ["rbxassetid://10971808447"] = {name = "Evil Basilisk", prices = {["default"] = 7.88, ["Fly"] = 52.5, ["Ride"] = 20.83, ["Fly|Ride"] = 56.43, ["Neon"] = 179.82, ["Neon|Ride"] = 216.36, ["Mega"] = 709.29, ["Mega|Ride"] = 253.32, ["Mega|Fly|Ride"] = 780.94}},
    ["rbxassetid://99104623628550"] = {name = "Snorgle", prices = {["default"] = 2.1, ["Fly"] = 28.59, ["Ride"] = 20.56, ["Neon"] = 5.25, ["Neon|Ride"] = 41.64, ["Neon|Fly|Ride"] = 157.49, ["Mega"] = 39.35, ["Mega|Ride"] = 57.44, ["Mega|Fly|Ride"] = 219.92}},
    ["rbxassetid://136705425555561"] = {name = "Emperor Shrimp", prices = {["default"] = 5.25, ["Neon"] = 134.52, ["Mega"] = 405.12}},
    ["rbxassetid://14398819258"] = {name = "Longhorn Cow", prices = {["default"] = 10.5, ["Ride"] = 99.58, ["Fly|Ride"] = 99.58, ["Neon"] = 124.68, ["Neon|Ride"] = 142.58, ["Mega"] = 338.17, ["Mega|Ride"] = 531.7, ["Mega|Fly|Ride"] = 772.02}},
    ["rbxassetid://4708551284"] = {name = "Koala", prices = {["default"] = 6.55, ["Fly"] = 26.24, ["Ride"] = 19.11, ["Fly|Ride"] = 63.56, ["Neon"] = 35.43, ["Neon|Fly"] = 115.95, ["Neon|Ride"] = 52.49, ["Neon|Fly|Ride"] = 98.17, ["Mega"] = 342.42, ["Mega|Ride"] = 324.71, ["Mega|Fly|Ride"] = 283.49}},
    ["rbxassetid://4115249264"] = {name = "Zombie Buffalo", prices = {["default"] = 170.63, ["Fly"] = 307.98, ["Ride"] = 157.5, ["Fly|Ride"] = 192.56, ["Neon"] = 706.13, ["Neon|Ride"] = 711.6, ["Neon|Fly|Ride"] = 788.9, ["Mega|Fly|Ride"] = 3018.74}},
    ["rbxassetid://8939633862"] = {name = "Salamander", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 15.75, ["Fly|Ride"] = 56.97, ["Neon"] = 42.38, ["Neon|Ride"] = 40.37, ["Neon|Fly|Ride"] = 135.85, ["Mega"] = 220.5, ["Mega|Ride"] = 344.93, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://7734902431"] = {name = "Halloween White Mummy Cat", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 12.74, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 203.44, ["Mega"] = 135.19, ["Mega|Fly"] = 263.74, ["Mega|Ride"] = 383.92, ["Mega|Fly|Ride"] = 293.35}},
    ["rbxassetid://115869632070663"] = {name = "Snowball Pug", prices = {["default"] = 32.38, ["Ride"] = 131.25, ["Fly|Ride"] = 261.84, ["Neon"] = 89.18, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 316.31, ["Mega"] = 279.59, ["Mega|Ride"] = 288.75, ["Mega|Fly|Ride"] = 458.59}},
    ["rbxassetid://8077189379"] = {name = "Husky", prices = {["default"] = 52.97, ["Fly"] = 393.75, ["Ride"] = 65.63, ["Fly|Ride"] = 144.38, ["Neon"] = 212.62, ["Neon|Ride"] = 248.07, ["Neon|Fly|Ride"] = 252, ["Mega|Ride"] = 1050, ["Mega|Fly|Ride"] = 1285.45}},
    ["rbxassetid://98003529163435"] = {name = "Maine Coon", prices = {["default"] = 19.69, ["Fly"] = 68.25, ["Ride"] = 63.56, ["Fly|Ride"] = 138.86, ["Neon"] = 41.88, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 309.04, ["Mega"] = 155.13, ["Mega|Fly"] = 473.22, ["Mega|Ride"] = 195.24, ["Mega|Fly|Ride"] = 321.44}},
    ["rbxassetid://12488273089"] = {name = "Yellow-lipped Sea Krait", prices = {["default"] = 2.1, ["Fly"] = 26.24, ["Ride"] = 15.9, ["Fly|Ride"] = 59.07, ["Neon"] = 11.79, ["Neon|Ride"] = 28.61, ["Mega|Fly|Ride"] = 251.99}},
    ["rbxassetid://96760582519875"] = {name = "Cozy Mistletroll", prices = {["default"] = 6.57, ["Fly"] = 49.8, ["Ride"] = 52.5, ["Fly|Ride"] = 63.56, ["Neon"] = 45.35, ["Neon|Ride"] = 103.68, ["Neon|Fly|Ride"] = 214.82, ["Mega"] = 153.56, ["Mega|Fly"] = 420, ["Mega|Ride"] = 179.82, ["Mega|Fly|Ride"] = 231.5}},
    ["rbxassetid://85229142142232"] = {name = "Bunny Swirl", prices = {["default"] = 52.5, ["Ride"] = 81.54, ["Fly|Ride"] = 208.95, ["Neon"] = 150.94, ["Neon|Ride"] = 178.59, ["Neon|Fly|Ride"] = 310.41, ["Mega"] = 444.94, ["Mega|Ride"] = 418.69, ["Mega|Fly|Ride"] = 497.44}},
    ["rbxassetid://121192022038625"] = {name = "Stygian Owl", prices = {["default"] = 2.1, ["Ride"] = 70.97, ["Neon"] = 6.55, ["Neon|Fly"] = 164.07, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 125.49, ["Mega"] = 45.94, ["Mega|Ride"] = 163.8, ["Mega|Fly|Ride"] = 241.5}},
    ["rbxassetid://83732262844708"] = {name = "Pain au Chat", prices = {["default"] = 3.92, ["Ride"] = 131.25, ["Fly|Ride"] = 70.97, ["Neon"] = 39.38, ["Neon|Ride"] = 282.75, ["Neon|Fly|Ride"] = 567.87, ["Mega"] = 157.5, ["Mega|Ride"] = 309.04, ["Mega|Fly|Ride"] = 408.35}},
    ["rbxassetid://12792506715"] = {name = "Goose", prices = {["default"] = 1245.56, ["Fly"] = 2118.33, ["Ride"] = 1259.99, ["Fly|Ride"] = 1375.5, ["Neon|Ride"] = 3671.24, ["Neon|Fly|Ride"] = 3248.44, ["Mega|Ride"] = 12752.11, ["Mega|Fly|Ride"] = 12268.65}},
    ["rbxassetid://12779257292"] = {name = "Pudding Cat", prices = {["default"] = 15.21, ["Ride"] = 65.61, ["Fly|Ride"] = 203.37, ["Neon"] = 65.63, ["Neon|Ride"] = 169.44, ["Neon|Fly|Ride"] = 212.68, ["Mega"] = 323.28, ["Mega|Ride"] = 393.46, ["Mega|Fly|Ride"] = 396.38}},
    ["rbxassetid://83376259738301"] = {name = "Mrs. Whiskerpips", prices = {["default"] = 2.1, ["Ride"] = 24.14, ["Fly|Ride"] = 68.07, ["Neon"] = 7.87, ["Neon|Fly"] = 157.5, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 82.69, ["Mega"] = 65.63, ["Mega|Ride"] = 65.55, ["Mega|Fly|Ride"] = 152.25}},
    ["rbxassetid://110894046614323"] = {name = "Partridge", prices = {["default"] = 17.31, ["Ride"] = 106.12, ["Mega|Ride"] = 317.77, ["Mega|Fly|Ride"] = 425.36}},
    ["rbxassetid://114034119324343"] = {name = "Muskrat", prices = {["default"] = 2.1, ["Fly"] = 30, ["Ride"] = 23.31, ["Fly|Ride"] = 423.67, ["Neon"] = 2.1, ["Neon|Ride"] = 21, ["Mega"] = 14.43, ["Mega|Ride"] = 37.24, ["Mega|Fly|Ride"] = 129.94}},
    ["rbxassetid://15547904644"] = {name = "Harp Seal", prices = {["default"] = 61.69, ["Ride"] = 119.97, ["Fly|Ride"] = 251.22, ["Neon"] = 282.19, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 492.58, ["Mega"] = 1174.69, ["Mega|Ride"] = 1233.75, ["Mega|Fly|Ride"] = 1382.41}},
    ["rbxassetid://14978702254"] = {name = "Scarecrow Cat", prices = {["default"] = 3.14, ["Fly"] = 98.44, ["Ride"] = 23.08, ["Fly|Ride"] = 807.32, ["Neon"] = 21, ["Neon|Ride"] = 69.18, ["Mega"] = 355.19, ["Mega|Ride"] = 220.98, ["Mega|Fly|Ride"] = 381.77}},
    ["rbxassetid://95871612352029"] = {name = "Cold Cube", prices = {["default"] = 2.1, ["Ride"] = 28.69, ["Neon"] = 7.88, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 122.11, ["Mega|Ride"] = 142.51, ["Mega|Fly|Ride"] = 418.04}},
    ["rbxassetid://114456035353449"] = {name = "Bauble Buddies", prices = {["default"] = 24.9, ["Fly"] = 85.32, ["Ride"] = 57.21, ["Fly|Ride"] = 114.53, ["Neon"] = 102.38, ["Neon|Ride"] = 141.9, ["Neon|Fly|Ride"] = 350.44, ["Mega"] = 378.16, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 482.79}},
    ["rbxassetid://15383967605"] = {name = "Gingerbread Mouse", prices = {["default"] = 6.28, ["Fly"] = 170.63, ["Ride"] = 26.23, ["Fly|Ride"] = 91.88, ["Neon"] = 65.63, ["Neon|Fly"] = 179.82, ["Neon|Ride"] = 62.26, ["Neon|Fly|Ride"] = 154.95, ["Mega"] = 262.48, ["Mega|Ride"] = 302.02, ["Mega|Fly|Ride"] = 378.62}},
    ["rbxassetid://11767069383"] = {name = "Woolly Rhino", prices = {["default"] = 26.25, ["Neon"] = 220.32, ["Neon|Ride"] = 847.14, ["Neon|Fly|Ride"] = 902.35, ["Mega"] = 1312.5, ["Mega|Ride"] = 1331.43, ["Mega|Fly|Ride"] = 1063.39}},
    ["rbxassetid://95133623103638"] = {name = "Samoyed", prices = {["default"] = 3.91, ["Ride"] = 65.63, ["Neon"] = 14.44, ["Neon|Ride"] = 82.69, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 76.06, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://8071236757"] = {name = "St Bernard", prices = {["default"] = 5.96, ["Fly"] = 65.63, ["Ride"] = 17.46, ["Fly|Ride"] = 61.45, ["Neon"] = 49.8, ["Neon|Ride"] = 46.3, ["Neon|Fly|Ride"] = 113.74, ["Mega"] = 347.82, ["Mega|Ride"] = 326.16, ["Mega|Fly|Ride"] = 379.58}},
    ["rbxassetid://14276930615"] = {name = "Alley Cat", prices = {["default"] = 115.36, ["Fly"] = 228.8, ["Ride"] = 150.83, ["Fly|Ride"] = 213.84, ["Neon"] = 531.57, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 582.75, ["Mega"] = 1928.99, ["Mega|Ride"] = 1837.5, ["Mega|Fly|Ride"] = 1811.25}},
    ["rbxassetid://6498256417"] = {name = "Dolphin", prices = {["default"] = 2.1, ["Fly"] = 14.69, ["Ride"] = 17.07, ["Fly|Ride"] = 32.82, ["Neon"] = 15.74, ["Neon|Fly"] = 42.2, ["Neon|Ride"] = 23.37, ["Neon|Fly|Ride"] = 62.74, ["Mega"] = 65.62, ["Mega|Ride"] = 82.31, ["Mega|Fly|Ride"] = 131.24}},
    ["rbxassetid://7734900468"] = {name = "Halloween White Skeleton Dog", prices = {["default"] = 3.89, ["Fly"] = 53.82, ["Ride"] = 19.69, ["Fly|Ride"] = 57.75, ["Neon"] = 23.14, ["Neon|Ride"] = 31.39, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 305.97, ["Mega|Ride"] = 154.87, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://9982202041"] = {name = "Poodle", prices = {["default"] = 2.1, ["Fly"] = 50.93, ["Ride"] = 12.79, ["Fly|Ride"] = 46.26, ["Neon"] = 2.1, ["Neon|Fly"] = 23.15, ["Neon|Ride"] = 15.9, ["Neon|Fly|Ride"] = 45.74, ["Mega"] = 12.28, ["Mega|Fly"] = 113.79, ["Mega|Ride"] = 28.59, ["Mega|Fly|Ride"] = 61.69}},
    ["rbxassetid://73671766703168"] = {name = "Pilot Gull", prices = {["default"] = 2.1, ["Ride"] = 22.24, ["Neon"] = 2.49, ["Neon|Fly"] = 42.37, ["Neon|Ride"] = 23.07, ["Neon|Fly|Ride"] = 77.57, ["Mega"] = 16.41, ["Mega|Fly"] = 84.03, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 155.11}},
    ["rbxassetid://14146127209"] = {name = "Indian Leopard", prices = {["default"] = 2.1, ["Fly"] = 132.81, ["Ride"] = 42.38, ["Neon"] = 11.82, ["Neon|Ride"] = 64.32, ["Neon|Fly|Ride"] = 510.43, ["Mega"] = 155.11, ["Mega|Ride"] = 142.51, ["Mega|Fly|Ride"] = 482.79}},
    ["rbxassetid://113558592714438"] = {name = "Seabed Creeper", prices = {["default"] = 23.63, ["Ride"] = 132.57, ["Fly|Ride"] = 141.94, ["Neon"] = 118.13, ["Neon|Ride"] = 638.04, ["Neon|Fly|Ride"] = 630, ["Mega"] = 328.13, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://4281674713"] = {name = "Bee", prices = {["default"] = 2.1, ["Fly"] = 18.38, ["Ride"] = 14.12, ["Fly|Ride"] = 37.17, ["Neon"] = 10.49, ["Neon|Fly"] = 24.93, ["Neon|Ride"] = 24.36, ["Neon|Fly|Ride"] = 64.24, ["Mega"] = 108.78, ["Mega|Fly"] = 241.4, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 124.69}},
    ["rbxassetid://5862774392"] = {name = "Bat", prices = {["default"] = 3.03, ["Fly"] = 19.07, ["Ride"] = 19.67, ["Fly|Ride"] = 58.47, ["Neon"] = 19.07, ["Neon|Fly"] = 45.91, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 82.95, ["Mega"] = 114.18, ["Mega|Fly"] = 170.16, ["Mega|Ride"] = 121.24, ["Mega|Fly|Ride"] = 138.91}},
    ["rbxassetid://18223359092"] = {name = "Birthday Butterfly 2024", prices = {["default"] = 2.1, ["Fly"] = 129.94, ["Ride"] = 28.62, ["Fly|Ride"] = 115.71, ["Neon"] = 9.48, ["Neon|Fly"] = 98.44, ["Neon|Ride"] = 30.73, ["Neon|Fly|Ride"] = 140.44, ["Mega"] = 104.19, ["Mega|Fly"] = 283.95, ["Mega|Ride"] = 99.98, ["Mega|Fly|Ride"] = 276.49}},
    ["rbxassetid://17822765706"] = {name = "Pink Betta Fish", prices = {["default"] = 12.75, ["Fly"] = 131.25, ["Ride"] = 91.1, ["Neon"] = 32.74, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 267.75, ["Mega"] = 170.63, ["Mega|Ride"] = 210.56, ["Mega|Fly|Ride"] = 425.36}},
    ["rbxassetid://14146174264"] = {name = "Rock Pigeon", prices = {["default"] = 3.82, ["Fly"] = 131.24, ["Neon"] = 32.82, ["Neon|Ride"] = 57.75, ["Mega"] = 154.88, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 765.65}},
    ["rbxassetid://11758575946"] = {name = "Water Moon Bear", prices = {["default"] = 2.1, ["Fly"] = 62.45, ["Ride"] = 15.88, ["Fly|Ride"] = 57.26, ["Neon"] = 16.69, ["Neon|Fly"] = 196.65, ["Neon|Ride"] = 36.02, ["Neon|Fly|Ride"] = 103.69, ["Mega"] = 105, ["Mega|Ride"] = 131.18, ["Mega|Fly|Ride"] = 402.29}},
    ["rbxassetid://6498256132"] = {name = "Seahorse", prices = {["default"] = 2.1, ["Fly"] = 24.94, ["Ride"] = 15.73, ["Fly|Ride"] = 36.38, ["Neon"] = 7.88, ["Neon|Fly"] = 53.04, ["Neon|Ride"] = 19.07, ["Neon|Fly|Ride"] = 142.51, ["Mega"] = 382.83, ["Mega|Ride"] = 211.32, ["Mega|Fly|Ride"] = 141.75}},
    ["rbxassetid://13664973582"] = {name = "Many Mackerel", prices = {["default"] = 154.59, ["Fly"] = 223.13, ["Ride"] = 239.38, ["Fly|Ride"] = 423.67, ["Neon"] = 721.88, ["Neon|Ride"] = 873.49, ["Neon|Fly|Ride"] = 787.5, ["Mega"] = 4253.54, ["Mega|Fly|Ride"] = 3149.99}},
    ["rbxassetid://114806716799554"] = {name = "Ringmaster Gibbon", prices = {["default"] = 2.1, ["Neon"] = 16.96, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 105, ["Mega|Ride"] = 430.5, ["Mega|Fly|Ride"] = 355.19}},
    ["rbxassetid://14360917588"] = {name = "Magma Moose", prices = {["default"] = 2.1, ["Ride"] = 17.35, ["Fly|Ride"] = 69.21, ["Neon"] = 14.43, ["Neon|Ride"] = 55.23, ["Neon|Fly|Ride"] = 105, ["Mega"] = 113.79, ["Mega|Fly"] = 370.08, ["Mega|Ride"] = 141.31, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://18957942216"] = {name = "Starhopper", prices = {["default"] = 6.23, ["Fly|Ride"] = 141.94, ["Neon"] = 15.86, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 619.97, ["Mega"] = 394.53, ["Mega|Ride"] = 194.61, ["Mega|Fly|Ride"] = 954.85}},
    ["rbxassetid://3181727071"] = {name = "Puma", prices = {["default"] = 2.1, ["Fly"] = 12.75, ["Ride"] = 15.72, ["Fly|Ride"] = 25.19, ["Neon"] = 2.1, ["Neon|Fly"] = 27.04, ["Neon|Ride"] = 14.6, ["Neon|Fly|Ride"] = 35.44, ["Mega"] = 11.82, ["Mega|Fly"] = 85.09, ["Mega|Ride"] = 21, ["Mega|Fly|Ride"] = 70.2}},
    ["rbxassetid://4841039508"] = {name = "Rock", prices = {["default"] = 2.1, ["Fly"] = 44.49, ["Ride"] = 23.08, ["Fly|Ride"] = 76.28, ["Neon"] = 10.63, ["Neon|Fly"] = 19.69, ["Neon|Ride"] = 259.44, ["Neon|Fly|Ride"] = 71.18, ["Mega"] = 72.19, ["Mega|Ride"] = 139.07, ["Mega|Fly|Ride"] = 172.07}},
    ["rbxassetid://94235745630523"] = {name = "Rainbow Trout", prices = {["default"] = 6.38, ["Ride"] = 22.32, ["Neon"] = 8.49, ["Neon|Ride"] = 142.51, ["Neon|Fly|Ride"] = 185.2, ["Mega"] = 44.63, ["Mega|Ride"] = 115.5, ["Mega|Fly|Ride"] = 319.03}},
    ["rbxassetid://4440867249"] = {name = "Llama", prices = {["default"] = 68.23, ["Fly"] = 85.32, ["Ride"] = 83.34, ["Fly|Ride"] = 132.57, ["Neon|Ride"] = 309.75, ["Neon|Fly|Ride"] = 355.19, ["Mega|Ride"] = 3546.4, ["Mega|Fly|Ride"] = 1504.67}},
    ["rbxassetid://11571113805"] = {name = "Bloodhound", prices = {["default"] = 2.1, ["Fly"] = 85.32, ["Ride"] = 21.25, ["Fly|Ride"] = 57.75, ["Neon"] = 21.2, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 106.36, ["Mega"] = 126.24, ["Mega|Ride"] = 212.68, ["Mega|Fly|Ride"] = 283.95}},
    ["rbxassetid://78423968285099"] = {name = "Wren", prices = {["default"] = 2.1, ["Ride"] = 99.58, ["Fly|Ride"] = 141.94, ["Neon"] = 15.74, ["Neon|Fly|Ride"] = 519.69, ["Mega"] = 85.32, ["Mega|Ride"] = 126, ["Mega|Fly|Ride"] = 382.83}},
    ["rbxassetid://110871792705214"] = {name = "Burger Bear", prices = {["default"] = 56.44, ["Fly"] = 196.88, ["Ride"] = 90.48, ["Fly|Ride"] = 262.5, ["Neon"] = 127.05, ["Neon|Ride"] = 159.91, ["Neon|Fly|Ride"] = 316.91, ["Mega"] = 418.69, ["Mega|Ride"] = 458.06, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://3181727637"] = {name = "Fennec Fox", prices = {["default"] = 2.1, ["Fly"] = 11.82, ["Ride"] = 15.74, ["Fly|Ride"] = 30.19, ["Neon"] = 2.1, ["Neon|Fly"] = 15.75, ["Neon|Ride"] = 15.74, ["Neon|Fly|Ride"] = 49.79, ["Mega"] = 14.85, ["Mega|Fly"] = 43.24, ["Mega|Ride"] = 24.94, ["Mega|Fly|Ride"] = 78.75}},
    ["rbxassetid://115530716039589"] = {name = "Milk Choccybunny", prices = {["default"] = 2.1, ["Ride"] = 18.38, ["Neon"] = 2.52, ["Neon|Ride"] = 24.94, ["Mega"] = 15.74, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 65.62, ["Mega|Fly|Ride"] = 227.57}},
    ["rbxassetid://83001092186817"] = {name = "White Choccybunny", prices = {["default"] = 2.1, ["Ride"] = 28.62, ["Fly|Ride"] = 131.25, ["Neon"] = 5.24, ["Neon|Ride"] = 43.56, ["Neon|Fly|Ride"] = 155.11, ["Mega"] = 32.61, ["Mega|Ride"] = 126.55, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://103795616446776"] = {name = "Waffle Wyrm", prices = {["default"] = 2.1, ["Fly"] = 46.87, ["Ride"] = 30.12, ["Fly|Ride"] = 154.55, ["Neon"] = 16.25, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 42.37, ["Neon|Fly|Ride"] = 171.94, ["Mega"] = 78.62, ["Mega|Fly"] = 157.4, ["Mega|Ride"] = 98.42, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://9982358951"] = {name = "Orangutan", prices = {["default"] = 2.1, ["Fly"] = 15.9, ["Ride"] = 13.13, ["Fly|Ride"] = 91.34, ["Neon"] = 2.1, ["Neon|Fly"] = 15.84, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 42, ["Mega"] = 15.73, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 35.44, ["Mega|Fly|Ride"] = 128.63}},
    ["rbxassetid://129021417712364"] = {name = "Kage Crow", prices = {["default"] = 8.39, ["Ride"] = 42, ["Fly|Ride"] = 91.1, ["Neon"] = 53.82, ["Neon|Fly"] = 184.45, ["Neon|Ride"] = 183.74, ["Neon|Fly|Ride"] = 272.24, ["Mega"] = 262.5, ["Mega|Ride"] = 355.19, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://4849941238"] = {name = "Hedgehog", prices = {["default"] = 2231.25, ["Ride"] = 2492.44, ["Fly|Ride"] = 2168.25, ["Neon|Ride"] = 7443.7, ["Neon|Fly|Ride"] = 7638.96}},
    ["rbxassetid://4800190144"] = {name = "Ginger Cat", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 15.75, ["Fly|Ride"] = 42, ["Neon"] = 3.94, ["Neon|Fly"] = 33.91, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 62.52, ["Mega"] = 48.57, ["Mega|Ride"] = 97.16, ["Mega|Fly|Ride"] = 159.07}},
    ["rbxassetid://18119333909"] = {name = "Rodeo Bull", prices = {["default"] = 2.1, ["Ride"] = 34.61, ["Neon"] = 11.58, ["Neon|Ride"] = 70.7, ["Neon|Fly|Ride"] = 247.7, ["Mega"] = 30.19, ["Mega|Ride"] = 328.13, ["Mega|Fly|Ride"] = 638.04}},
    ["rbxassetid://11837080223"] = {name = "Highland Cow", prices = {["default"] = 15.74, ["Ride"] = 28.62, ["Fly|Ride"] = 127.11, ["Neon"] = 56.74, ["Neon|Ride"] = 129.94, ["Mega"] = 1063.39, ["Mega|Ride"] = 404.24, ["Mega|Fly|Ride"] = 500.87}},
    ["rbxassetid://14398816006"] = {name = "Rooster", prices = {["default"] = 39.2, ["Ride"] = 63, ["Fly|Ride"] = 176.9, ["Neon"] = 105.93, ["Neon|Fly|Ride"] = 424.3, ["Mega"] = 512.75, ["Mega|Ride"] = 526.39, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://3409444089"] = {name = "Hyena", prices = {["default"] = 125.99, ["Fly"] = 282.78, ["Ride"] = 183.75, ["Fly|Ride"] = 208.69, ["Neon"] = 899.58, ["Neon|Fly"] = 685.12, ["Neon|Ride"] = 577.48, ["Neon|Fly|Ride"] = 635.25, ["Mega"] = 6380.31, ["Mega|Ride"] = 3721.86, ["Mega|Fly|Ride"] = 3899.44}},
    ["rbxassetid://127067345833475"] = {name = "Hummingbird", prices = {["default"] = 3.91, ["Ride"] = 39.38, ["Fly|Ride"] = 95.34, ["Neon"] = 15.9, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 129.94, ["Mega"] = 695.63, ["Mega|Fly"] = 148.89, ["Mega|Ride"] = 141.75, ["Mega|Fly|Ride"] = 253.32}},
    ["rbxassetid://130497948875084"] = {name = "Marabou Stork", prices = {["default"] = 2.1, ["Ride"] = 21.21, ["Neon"] = 26.54, ["Neon|Ride"] = 46.32, ["Mega"] = 95.79, ["Mega|Ride"] = 249.38, ["Mega|Fly|Ride"] = 282.87}},
    ["rbxassetid://127017727552531"] = {name = "Angus Calf", prices = {["default"] = 2.1, ["Fly"] = 92.28, ["Ride"] = 30.19, ["Neon"] = 6.06, ["Neon|Ride"] = 27.57, ["Mega"] = 49.88, ["Mega|Ride"] = 94.5, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://12779130089"] = {name = "Sprout Snail", prices = {["default"] = 10.48, ["Ride"] = 62.99, ["Fly|Ride"] = 65.63, ["Neon"] = 31.15, ["Neon|Ride"] = 1553.43, ["Neon|Fly|Ride"] = 297.76, ["Mega"] = 254.17, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 282.6}},
    ["rbxassetid://117824155556510"] = {name = "Princess Mare", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 2.1, ["Neon|Ride"] = 27.56, ["Mega"] = 13.64, ["Mega|Ride"] = 96.65, ["Mega|Fly|Ride"] = 255.23}},
    ["rbxassetid://122766274014139"] = {name = "Gaelic Fae", prices = {["default"] = 89.25, ["Fly"] = 146.48, ["Ride"] = 113.34, ["Fly|Ride"] = 189, ["Neon"] = 523.69, ["Neon|Ride"] = 261.19, ["Neon|Fly|Ride"] = 391.34, ["Mega"] = 3119.99, ["Mega|Ride"] = 1276.07, ["Mega|Fly|Ride"] = 1622.74}},
    ["rbxassetid://17255807019"] = {name = "Weevil", prices = {["default"] = 2.1, ["Neon"] = 11.66, ["Neon|Ride"] = 154.47, ["Neon|Fly|Ride"] = 283.95, ["Mega"] = 77.44, ["Mega|Ride"] = 122.07, ["Mega|Fly|Ride"] = 283.95}},
    ["rbxassetid://3743720235"] = {name = "Capybara", prices = {["default"] = 42.38, ["Fly"] = 154.59, ["Ride"] = 70.88, ["Fly|Ride"] = 116.82, ["Neon"] = 262.5, ["Neon|Ride"] = 265.8, ["Neon|Fly|Ride"] = 319.03, ["Mega"] = 1574.99, ["Mega|Ride"] = 1234.98, ["Mega|Fly|Ride"] = 971.25}},
    ["rbxassetid://106815320234576"] = {name = "Ehecatl", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 38.41, ["Fly|Ride"] = 70.97, ["Neon"] = 3.33, ["Neon|Fly"] = 80.71, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 85.09, ["Mega"] = 31.48, ["Mega|Fly"] = 313.71, ["Mega|Ride"] = 57.44, ["Mega|Fly|Ride"] = 284.17}},
    ["rbxassetid://110449571836616"] = {name = "Irish Setter", prices = {["default"] = 2.63, ["Ride"] = 2824.79, ["Neon"] = 13.1, ["Neon|Fly|Ride"] = 212.68, ["Mega"] = 63, ["Mega|Ride"] = 167.9, ["Mega|Fly|Ride"] = 357}},
    ["rbxassetid://93751644677101"] = {name = "Winter Doe", prices = {["default"] = 3.93, ["Ride"] = 22.32, ["Fly|Ride"] = 143.07, ["Neon"] = 31.34, ["Neon|Fly"] = 291.38, ["Neon|Ride"] = 105.91, ["Neon|Fly|Ride"] = 410.28, ["Mega"] = 129.94, ["Mega|Ride"] = 121.24, ["Mega|Fly|Ride"] = 301.88}},
    ["rbxassetid://90667836208550"] = {name = "Munchkin Cat", prices = {["default"] = 366.19, ["Ride"] = 382.2, ["Fly|Ride"] = 420, ["Neon"] = 852.69, ["Neon|Ride"] = 874.13, ["Neon|Fly|Ride"] = 1274.69, ["Mega"] = 3784.94, ["Mega|Ride"] = 3219.57, ["Mega|Fly|Ride"] = 2814}},
    ["rbxassetid://3743734696"] = {name = "Rhino", prices = {["default"] = 26.25, ["Fly"] = 70.97, ["Ride"] = 40.68, ["Fly|Ride"] = 91.88, ["Neon"] = 131.24, ["Neon|Ride"] = 158.86, ["Neon|Fly|Ride"] = 144.38, ["Mega|Ride"] = 735, ["Mega|Fly|Ride"] = 735}},
    ["rbxassetid://7734928397"] = {name = "Halloween Blue Scorpion", prices = {["default"] = 2.1, ["Fly"] = 32.85, ["Ride"] = 13.13, ["Fly|Ride"] = 91.88, ["Neon"] = 5.76, ["Neon|Ride"] = 25.38, ["Neon|Fly|Ride"] = 123.37, ["Mega"] = 38.07, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 267.95}},
    ["rbxassetid://116859365721104"] = {name = "Shadow Dragon Ducky", prices = {["default"] = 8.65, ["Fly"] = 92.74, ["Ride"] = 36.75, ["Fly|Ride"] = 110.17, ["Neon"] = 33.69, ["Neon|Ride"] = 43.32, ["Neon|Fly|Ride"] = 152.92, ["Mega"] = 225, ["Mega|Fly"] = 855.74, ["Mega|Ride"] = 253.32, ["Mega|Fly|Ride"] = 291.38}},
    ["rbxassetid://6060991084"] = {name = "Musk Ox", prices = {["default"] = 10.17, ["Ride"] = 17, ["Fly|Ride"] = 45.94, ["Neon"] = 65.63, ["Neon|Ride"] = 67.99, ["Neon|Fly|Ride"] = 156.19, ["Mega|Ride"] = 462.98, ["Mega|Fly|Ride"] = 330.75}},
    ["rbxassetid://119284351481681"] = {name = "Violet Friend", prices = {["default"] = 3.84, ["Fly|Ride"] = 282.8, ["Neon"] = 12.74, ["Neon|Ride"] = 57.44, ["Mega"] = 55.13, ["Mega|Ride"] = 84, ["Mega|Fly|Ride"] = 212.68}},
    ["rbxassetid://10971808356"] = {name = "Basilisk", prices = {["default"] = 2.1, ["Fly"] = 86.63, ["Ride"] = 17.05, ["Fly|Ride"] = 46.15, ["Neon"] = 11.61, ["Neon|Ride"] = 76.94, ["Mega"] = 143.57, ["Mega|Ride"] = 344.54, ["Mega|Fly|Ride"] = 386.59}},
    ["rbxassetid://3744706727"] = {name = "Platypus", prices = {["default"] = 90.56, ["Ride"] = 101.06, ["Fly|Ride"] = 157.5, ["Neon|Ride"] = 459.38, ["Neon|Fly|Ride"] = 635.92, ["Mega|Fly|Ride"] = 2099.99}},
    ["rbxassetid://12480556316"] = {name = "Black Macaque", prices = {["default"] = 30.11, ["Ride"] = 210, ["Neon"] = 149.94, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 85.32, ["Mega"] = 586.83, ["Mega|Ride"] = 693.34, ["Mega|Fly|Ride"] = 693.14}},
    ["rbxassetid://4849941000"] = {name = "Dalmatian", prices = {["default"] = 1811.25, ["Fly"] = 1811.25, ["Ride"] = 1706.25, ["Fly|Ride"] = 1989.75, ["Neon"] = 12709.91, ["Neon|Fly|Ride"] = 5672.09, ["Mega|Fly|Ride"] = 21914.57}},
    ["rbxassetid://139319822015938"] = {name = "Sea Skeleton Panda", prices = {["default"] = 2.1, ["Fly"] = 65625, ["Ride"] = 22.31, ["Fly|Ride"] = 157.5, ["Neon"] = 8.5, ["Neon|Ride"] = 62.26, ["Neon|Fly|Ride"] = 219.08, ["Mega"] = 54.85, ["Mega|Fly"] = 786.19, ["Mega|Ride"] = 83.94, ["Mega|Fly|Ride"] = 408.19}},
    ["rbxassetid://104838807480936"] = {name = "Winter Fawn", prices = {["default"] = 9.17, ["Ride"] = 42.38, ["Neon"] = 32.28, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 283.44, ["Mega"] = 103.69, ["Mega|Ride"] = 208.36, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://100705885132301"] = {name = "Cabbit", prices = {["default"] = 1050, ["Ride"] = 1050, ["Fly|Ride"] = 1329.56, ["Neon"] = 4077.84, ["Neon|Ride"] = 4077.85, ["Neon|Fly|Ride"] = 3394.13, ["Mega"] = 15433.02, ["Mega|Ride"] = 14661.03, ["Mega|Fly|Ride"] = 14164.27}},
    ["rbxassetid://12480406935"] = {name = "Binturong", prices = {["default"] = 59.07, ["Neon"] = 234.09, ["Neon|Ride"] = 234.04, ["Neon|Fly|Ride"] = 531.19, ["Mega"] = 763.88, ["Mega|Ride"] = 654.93, ["Mega|Fly|Ride"] = 761.25}},
    ["rbxassetid://73245262062822"] = {name = "Prism Snake", prices = {["default"] = 2.1, ["Ride"] = 25.39, ["Fly|Ride"] = 131.25, ["Neon"] = 11.82, ["Neon|Ride"] = 154.47, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 229.74, ["Mega|Ride"] = 221.13, ["Mega|Fly|Ride"] = 274.98}},
    ["rbxassetid://113717425344888"] = {name = "Magpie", prices = {["default"] = 2.1, ["Fly"] = 111.57, ["Neon"] = 2.57, ["Neon|Fly"] = 59.95, ["Neon|Ride"] = 39.38, ["Mega"] = 17.07, ["Mega|Ride"] = 56.13, ["Mega|Fly|Ride"] = 142.51}},
    ["rbxassetid://10318105900"] = {name = "Purple Butterfly", prices = {["default"] = 94.02, ["Ride"] = 104.06, ["Neon"] = 963.85, ["Neon|Fly|Ride"] = 1078.28, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 2324.57}},
    ["rbxassetid://95049698731940"] = {name = "Throwback Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15503941919"] = {name = "Arctic Hare", prices = {["default"] = 6.38, ["Neon"] = 10.5, ["Neon|Ride"] = 155.11, ["Neon|Fly|Ride"] = 319.03, ["Mega"] = 144.38, ["Mega|Ride"] = 166.69, ["Mega|Fly|Ride"] = 455.14}},
    ["rbxassetid://10274421272"] = {name = "Royal Corgi", prices = {["default"] = 78.68, ["Fly|Ride"] = 210, ["Mega"] = 3017.44, ["Mega|Ride"] = 1815.21, ["Mega|Fly|Ride"] = 1786.5}},
    ["rbxassetid://13978968837"] = {name = "Bird of Paradise", prices = {["default"] = 3.93, ["Fly"] = 105, ["Ride"] = 31.5, ["Fly|Ride"] = 113.34, ["Neon"] = 27.18, ["Neon|Ride"] = 70.35, ["Neon|Fly|Ride"] = 224.56, ["Mega"] = 210, ["Mega|Ride"] = 326.47, ["Mega|Fly|Ride"] = 401.64}},
    ["rbxassetid://3261465850"] = {name = "Pink Cat", prices = {["default"] = 208.69, ["Ride"] = 232.32, ["Fly|Ride"] = 287.44, ["Neon|Ride"] = 989.15, ["Neon|Fly|Ride"] = 813.1, ["Mega|Fly|Ride"] = 3397.52}},
    ["rbxassetid://8969010905"] = {name = "Red Fox", prices = {["default"] = 2.63, ["Fly"] = 21, ["Ride"] = 15.81, ["Fly|Ride"] = 28.62, ["Neon"] = 30.81, ["Neon|Ride"] = 31.14, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 212.1, ["Mega|Ride"] = 225.45, ["Mega|Fly|Ride"] = 337.32}},
    ["rbxassetid://3181728128"] = {name = "Red Panda", prices = {["default"] = 2.1, ["Fly"] = 18.94, ["Ride"] = 15.74, ["Fly|Ride"] = 37.94, ["Neon"] = 3.93, ["Neon|Fly"] = 37.08, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 46.8, ["Mega"] = 32.81, ["Mega|Ride"] = 65.58, ["Mega|Fly|Ride"] = 98.44}},
    ["rbxassetid://13077769577"] = {name = "Pelican", prices = {["default"] = 918.19, ["Fly"] = 1059.05, ["Ride"] = 944.86, ["Fly|Ride"] = 1101.54, ["Neon|Fly|Ride"] = 7574.44, ["Mega"] = 19290.69, ["Mega|Fly|Ride"] = 28357.24}},
    ["rbxassetid://115281603518501"] = {name = "DJ Snooze", prices = {["default"] = 4.19, ["Fly"] = 980.19, ["Ride"] = 53.82, ["Neon"] = 24.94, ["Neon|Ride"] = 92.61, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 104.99, ["Mega|Fly|Ride"] = 390.51}},
    ["rbxassetid://111847888001946"] = {name = "Choco Penguin", prices = {["default"] = 5.25, ["Ride"] = 32.85, ["Fly|Ride"] = 84.75, ["Neon"] = 19.47, ["Neon|Fly"] = 31.78, ["Neon|Ride"] = 40.35, ["Neon|Fly|Ride"] = 136.59, ["Mega"] = 146.68, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://4621220487"] = {name = "Panda", prices = {["default"] = 36.02, ["Fly"] = 69.13, ["Ride"] = 40.69, ["Fly|Ride"] = 65.63, ["Neon"] = 635.51, ["Neon|Ride"] = 147.26, ["Neon|Fly|Ride"] = 190.32, ["Mega|Fly|Ride"] = 675.94}},
    ["rbxassetid://12917347184"] = {name = "Flower Power Duckling", prices = {["default"] = 15.74, ["Fly"] = 79.44, ["Ride"] = 23.14, ["Fly|Ride"] = 68.25, ["Neon"] = 54.48, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 142.51, ["Mega"] = 221.82, ["Mega|Ride"] = 253.1, ["Mega|Fly|Ride"] = 326.82}},
    ["rbxassetid://93775555430694"] = {name = "Pumpkin Friend", prices = {["default"] = 26.17, ["Ride"] = 45.94, ["Fly|Ride"] = 509.24, ["Neon"] = 77.28, ["Neon|Ride"] = 141.9, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 283.95, ["Mega|Ride"] = 283.95, ["Mega|Fly|Ride"] = 530.64}},
    ["rbxassetid://83317902236850"] = {name = "Kakapo", prices = {["default"] = 2.1, ["Ride"] = 98.44, ["Fly|Ride"] = 153.76, ["Neon"] = 2.1, ["Neon|Ride"] = 91.08, ["Neon|Fly|Ride"] = 127.62, ["Mega"] = 11.79, ["Mega|Ride"] = 111.56, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://5862774043"] = {name = "Ghost Bunny", prices = {["default"] = 57.21, ["Fly"] = 47.24, ["Ride"] = 39.37, ["Fly|Ride"] = 82.31, ["Neon"] = 201.32, ["Neon|Fly"] = 288.75, ["Neon|Ride"] = 164.07, ["Neon|Fly|Ride"] = 185.07, ["Mega"] = 3402.84, ["Mega|Fly|Ride"] = 915.29}},
    ["rbxassetid://10639131895"] = {name = "Spider Crab", prices = {["default"] = 2.1, ["Fly"] = 748.6, ["Ride"] = 15.9, ["Fly|Ride"] = 105, ["Neon"] = 15.9, ["Neon|Ride"] = 83.94, ["Mega"] = 656.25, ["Mega|Ride"] = 2126.78, ["Mega|Fly|Ride"] = 496.62}},
    ["rbxassetid://10193736072"] = {name = "Red Crowned Crane", prices = {["default"] = 2.1, ["Fly"] = 36.03, ["Ride"] = 18.38, ["Fly|Ride"] = 44.5, ["Neon"] = 39.23, ["Neon|Ride"] = 64.32, ["Mega"] = 849.65, ["Mega|Ride"] = 185.05, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://13804047294"] = {name = "Arctic Tern", prices = {["default"] = 4.39, ["Ride"] = 61.69, ["Neon"] = 45.5, ["Neon|Fly|Ride"] = 1063.39, ["Mega"] = 262.5, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://14883937353"] = {name = "Ghost Dog", prices = {["default"] = 19.67, ["Fly"] = 262.49, ["Ride"] = 54.23, ["Fly|Ride"] = 131.25, ["Neon"] = 91.88, ["Neon|Ride"] = 141.9, ["Neon|Fly|Ride"] = 309.04, ["Mega|Ride"] = 601.21, ["Mega|Fly|Ride"] = 529.19}},
    ["rbxassetid://103241919688695"] = {name = "2025 Birthday Butterfly", prices = {["default"] = 3.66, ["Fly"] = 65.63, ["Neon"] = 23.63, ["Neon|Ride"] = 65.63, ["Mega"] = 39.38, ["Mega|Fly|Ride"] = 424.3}},
    ["rbxassetid://86594144838863"] = {name = "Tree Frog", prices = {["default"] = 2.1, ["Ride"] = 15.91, ["Neon"] = 2.1, ["Neon|Fly"] = 70.96, ["Neon|Ride"] = 112.97, ["Neon|Fly|Ride"] = 206.31, ["Mega"] = 9.19, ["Mega|Ride"] = 46.32, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://99048375832409"] = {name = "Shih Tzu", prices = {["default"] = 2.1, ["Fly"] = 34.61, ["Ride"] = 39.38, ["Fly|Ride"] = 138.42, ["Neon"] = 2.1, ["Neon|Ride"] = 23.31, ["Mega"] = 14.43, ["Mega|Ride"] = 31.5, ["Mega|Fly|Ride"] = 106.32}},
    ["rbxassetid://6998403122"] = {name = "Kirin", prices = {["default"] = 2.1, ["Fly"] = 31.15, ["Ride"] = 18.36, ["Fly|Ride"] = 59.07, ["Neon"] = 3.94, ["Neon|Fly"] = 141.9, ["Neon|Ride"] = 28.41, ["Neon|Fly|Ride"] = 87.94, ["Mega"] = 77.53, ["Mega|Ride"] = 76.41, ["Mega|Fly|Ride"] = 106.36}},
    ["rbxassetid://15930472964"] = {name = "Gila Monster", prices = {["default"] = 2.1, ["Ride"] = 12.99, ["Fly|Ride"] = 5189.83, ["Neon"] = 21.25, ["Mega"] = 138.65, ["Mega|Ride"] = 437.07}},
    ["rbxassetid://5721843144"] = {name = "Dilophosaurus", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 14.43, ["Fly|Ride"] = 49.8, ["Neon"] = 11.82, ["Neon|Fly"] = 77.24, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 84.41, ["Mega"] = 157.5, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 142.51}},
    ["rbxassetid://109520235810036"] = {name = "Mini Schnauzer", prices = {["default"] = 59.07, ["Ride"] = 118.07, ["Fly|Ride"] = 396.14, ["Neon"] = 108.43, ["Neon|Ride"] = 270.03, ["Neon|Fly|Ride"] = 492.19, ["Mega"] = 757.15, ["Mega|Ride"] = 643.13, ["Mega|Fly|Ride"] = 883.68}},
    ["rbxassetid://3181728229"] = {name = "Snow Cat", prices = {["default"] = 2.1, ["Fly"] = 23.59, ["Ride"] = 19.07, ["Fly|Ride"] = 45.94, ["Neon"] = 2.1, ["Neon|Fly"] = 21.19, ["Neon|Ride"] = 17.05, ["Neon|Fly|Ride"] = 48.54, ["Mega"] = 21.29, ["Mega|Ride"] = 36.53, ["Mega|Fly|Ride"] = 95.71}},
    ["rbxassetid://4506925747"] = {name = "Wolf", prices = {["default"] = 6.95, ["Fly"] = 31.24, ["Ride"] = 31.24, ["Fly|Ride"] = 64.32, ["Neon"] = 32.7, ["Neon|Fly"] = 59.07, ["Neon|Ride"] = 39.37, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 249.38, ["Mega|Ride"] = 263.28, ["Mega|Fly|Ride"] = 250.95}},
    ["rbxassetid://5862774473"] = {name = "Albino Bat", prices = {["default"] = 9.18, ["Fly"] = 20.77, ["Ride"] = 19.67, ["Fly|Ride"] = 70.97, ["Neon"] = 60.05, ["Neon|Ride"] = 54.73, ["Neon|Fly|Ride"] = 122.07, ["Mega"] = 397.72, ["Mega|Ride"] = 360.5, ["Mega|Fly|Ride"] = 321.57}},
    ["rbxassetid://14978701751"] = {name = "Scarecrow", prices = {["default"] = 2.1, ["Fly"] = 140.38, ["Ride"] = 39.38, ["Neon"] = 7.8, ["Neon|Ride"] = 66.72, ["Mega"] = 177.19, ["Mega|Ride"] = 183.75}},
    ["rbxassetid://10235589000"] = {name = "Corgi", prices = {["default"] = 2.1, ["Fly"] = 23.08, ["Ride"] = 15.72, ["Fly|Ride"] = 35.32, ["Neon"] = 3.94, ["Neon|Fly"] = 60.9, ["Neon|Ride"] = 17.82, ["Neon|Fly|Ride"] = 57.75, ["Mega"] = 23.63, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 50.16, ["Mega|Fly|Ride"] = 126}},
    ["rbxassetid://103710623311342"] = {name = "Ghost Chick", prices = {["default"] = 2.1, ["Ride"] = 23.08, ["Neon"] = 11.63, ["Neon|Ride"] = 45.93, ["Neon|Fly|Ride"] = 212.68, ["Mega"] = 87.39, ["Mega|Fly"] = 735, ["Mega|Ride"] = 125.49, ["Mega|Fly|Ride"] = 210.56}},
    ["rbxassetid://4440866423"] = {name = "Cow", prices = {["default"] = 1036.88, ["Fly"] = 1694.47, ["Ride"] = 1050, ["Fly|Ride"] = 984.38, ["Neon"] = 3075.85, ["Neon|Ride"] = 2824.11, ["Neon|Fly|Ride"] = 2296.88, ["Mega|Fly|Ride"] = 7348.69}},
    ["rbxassetid://15093139154"] = {name = "Slime", prices = {["default"] = 50.3, ["Ride"] = 83.69, ["Fly|Ride"] = 264.8, ["Neon"] = 196.88, ["Neon|Ride"] = 264.74, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 1267.55, ["Mega|Ride"] = 1234.98, ["Mega|Fly|Ride"] = 1141.88}},
    ["rbxassetid://82170828935980"] = {name = "Dracula Fish", prices = {["default"] = 2.1, ["Fly"] = 62.98, ["Ride"] = 70.97, ["Neon"] = 4.56, ["Neon|Ride"] = 75.21, ["Neon|Fly|Ride"] = 315, ["Mega"] = 47.25, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 425.36}},
    ["rbxassetid://11109302289"] = {name = "Zombie Wolf", prices = {["default"] = 26.24, ["Ride"] = 42.49, ["Fly|Ride"] = 262.5, ["Neon"] = 121.63, ["Neon|Fly"] = 257.07, ["Neon|Ride"] = 208.69, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 849.65, ["Mega|Ride"] = 848.59, ["Mega|Fly|Ride"] = 859.1}},
    ["rbxassetid://15369729071"] = {name = "Nutcracker Squirrel", prices = {["default"] = 4.87, ["Ride"] = 49.8, ["Fly|Ride"] = 70.97, ["Neon"] = 41.32, ["Neon|Ride"] = 47.25, ["Neon|Fly|Ride"] = 155.11, ["Mega"] = 221.2, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 934.73}},
    ["rbxassetid://9800792849"] = {name = "Goat", prices = {["default"] = 249.38, ["Fly"] = 922.77, ["Ride"] = 249.38, ["Fly|Ride"] = 315, ["Neon|Ride"] = 1273.13, ["Neon|Fly|Ride"] = 1179.93, ["Mega|Ride"] = 4153.59, ["Mega|Fly|Ride"] = 3727.47}},
    ["rbxassetid://12509687499"] = {name = "Banded Palm Civet", prices = {["default"] = 2.1, ["Ride"] = 31.79, ["Fly|Ride"] = 202.13, ["Neon"] = 11.66, ["Neon|Fly|Ride"] = 142.51, ["Mega"] = 113.67, ["Mega|Fly"] = 283.95, ["Mega|Fly|Ride"] = 425.36}},
    ["rbxassetid://10381386150"] = {name = "Rhino Beetle", prices = {["default"] = 2.1, ["Neon"] = 10.49, ["Neon|Ride"] = 139.79, ["Mega|Ride"] = 333.38}},
    ["rbxassetid://130734656883878"] = {name = "Merry Mistletroll", prices = {["default"] = 17.32, ["Ride"] = 69.57, ["Neon"] = 78.75, ["Neon|Ride"] = 92.23, ["Neon|Fly|Ride"] = 425.36, ["Mega"] = 703.97, ["Mega|Ride"] = 577.5, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://15923337068"] = {name = "Oryx", prices = {["default"] = 2.1, ["Ride"] = 15.9, ["Neon"] = 59.07, ["Mega"] = 245.39, ["Mega|Ride"] = 462.98, ["Mega|Fly|Ride"] = 313.71}},
    ["rbxassetid://6245080365"] = {name = "Ox", prices = {["default"] = 2.1, ["Fly"] = 15.81, ["Ride"] = 13.13, ["Fly|Ride"] = 28.62, ["Neon"] = 2.1, ["Neon|Fly"] = 29.58, ["Neon|Ride"] = 15.9, ["Neon|Fly|Ride"] = 40.52, ["Mega"] = 23.41, ["Mega|Ride"] = 31.91, ["Mega|Fly|Ride"] = 155.11}},
    ["rbxassetid://13810870050"] = {name = "African Wild Dog", prices = {["default"] = 4074.84, ["Ride"] = 4828.69, ["Fly|Ride"] = 4646.25, ["Neon"] = 31774.77, ["Neon|Fly|Ride"] = 17718.75, ["Mega|Fly|Ride"] = 56713.38}},
    ["rbxassetid://12596400214"] = {name = "Goldfish", prices = {["default"] = 7.88, ["Ride"] = 56.44, ["Neon"] = 126, ["Mega"] = 196.88, ["Mega|Ride"] = 313.71, ["Mega|Fly|Ride"] = 521.73}},
    ["rbxassetid://4736656915"] = {name = "Australian Kelpie", prices = {["default"] = 2.1, ["Ride"] = 20.2, ["Fly|Ride"] = 52.5, ["Neon"] = 10.5, ["Neon|Fly"] = 46.12, ["Neon|Ride"] = 27.56, ["Neon|Fly|Ride"] = 77.44, ["Mega"] = 142.51, ["Mega|Ride"] = 127.62, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://3743711305"] = {name = "Crocodile", prices = {["default"] = 398.53, ["Fly"] = 664.02, ["Ride"] = 417.38, ["Fly|Ride"] = 491.58, ["Neon"] = 3281.25, ["Neon|Ride"] = 1299.78, ["Neon|Fly|Ride"] = 1181.25, ["Mega|Fly|Ride"] = 5503.32}},
    ["rbxassetid://74373220330198"] = {name = "Officer Gibbon", prices = {["default"] = 2.63, ["Ride"] = 39.38, ["Neon"] = 20.93, ["Neon|Ride"] = 291.38, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 86.63, ["Mega|Ride"] = 143.07, ["Mega|Fly|Ride"] = 577.5}},
    ["rbxassetid://18508184138"] = {name = "Peregrine Falcon", prices = {["default"] = 2.1, ["Ride"] = 26.7, ["Neon"] = 41.32, ["Neon|Ride"] = 139.79, ["Neon|Fly|Ride"] = 277.79, ["Mega"] = 283.63, ["Mega|Ride"] = 360.94, ["Mega|Fly|Ride"] = 1157.43}},
    ["rbxassetid://92389214029179"] = {name = "Kaijunior", prices = {["default"] = 2.1, ["Ride"] = 39.23, ["Neon"] = 6.57, ["Neon|Ride"] = 34.12, ["Neon|Fly|Ride"] = 106.36, ["Mega"] = 48.56, ["Mega|Fly"] = 146.75, ["Mega|Ride"] = 77.44, ["Mega|Fly|Ride"] = 208.44}},
    ["rbxassetid://3409443986"] = {name = "Flamingo", prices = {["default"] = 590.63, ["Fly"] = 1538.51, ["Ride"] = 654.92, ["Fly|Ride"] = 734.88, ["Neon|Ride"] = 3381.94, ["Neon|Fly|Ride"] = 2205, ["Mega|Fly|Ride"] = 8500.7}},
    ["rbxassetid://126933432685319"] = {name = "Cattuccino", prices = {["default"] = 5.24, ["Ride"] = 68.19, ["Neon"] = 19.14, ["Neon|Ride"] = 99.56, ["Neon|Fly|Ride"] = 138.91, ["Mega"] = 105, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://11631390464"] = {name = "Ermine", prices = {["default"] = 7.79, ["Fly"] = 141.94, ["Ride"] = 72.19, ["Neon"] = 26.25, ["Neon|Ride"] = 66.94, ["Neon|Fly|Ride"] = 138.75, ["Mega"] = 198.19, ["Mega|Ride"] = 189.31, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://4708551221"] = {name = "Emu", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 15.91, ["Fly|Ride"] = 70.88, ["Neon"] = 11.58, ["Neon|Fly"] = 40.37, ["Neon|Ride"] = 21.36, ["Neon|Fly|Ride"] = 76.13, ["Mega"] = 137.82, ["Mega|Fly"] = 227.57, ["Mega|Ride"] = 143.07, ["Mega|Fly|Ride"] = 200.82}},
    ["rbxassetid://16088266364"] = {name = "Burning Bunny", prices = {["default"] = 16.46, ["Fly"] = 99.58, ["Ride"] = 42.38, ["Fly|Ride"] = 121.83, ["Neon"] = 50.76, ["Neon|Fly"] = 353.69, ["Neon|Ride"] = 106.36, ["Neon|Fly|Ride"] = 313.48, ["Mega"] = 391.13, ["Mega|Ride"] = 452.82, ["Mega|Fly|Ride"] = 709.29}},
    ["rbxassetid://80832101513100"] = {name = "2026 Birthday Butterfly", prices = {["default"] = 2.1, ["Fly|Ride"] = 262.5, ["Neon"] = 3.86, ["Neon|Fly|Ride"] = 317.97, ["Mega"] = 20.98, ["Mega|Ride"] = 71.27, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://14639007389"] = {name = "Caterpillar", prices = {["default"] = 374.06, ["Ride"] = 387.19, ["Fly|Ride"] = 550.77, ["Neon"] = 2966.25, ["Neon|Fly|Ride"] = 2362.5, ["Mega|Ride"] = 9027.87, ["Mega|Fly|Ride"] = 7350}},
    ["rbxassetid://82920146813845"] = {name = "Little Lamb", prices = {["default"] = 2.1, ["Ride"] = 95.82, ["Neon"] = 10.24, ["Neon|Ride"] = 62.26, ["Mega"] = 70.49, ["Mega|Ride"] = 138.86, ["Mega|Fly|Ride"] = 313.71}},
    ["rbxassetid://96424154406922"] = {name = "Crimson Cape", prices = {["default"] = 2.1, ["Ride"] = 18.47, ["Neon"] = 2.63, ["Neon|Fly"] = 113.32, ["Neon|Ride"] = 71.27, ["Mega"] = 28.88, ["Mega|Ride"] = 155.11, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://109008428989602"] = {name = "Pangolin", prices = {["default"] = 2.1, ["Ride"] = 11.66, ["Neon"] = 3.29, ["Neon|Ride"] = 18.38, ["Mega"] = 22.32, ["Mega|Fly"] = 104.23, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 229.69}},
    ["rbxassetid://16722909218"] = {name = "Floral Eggy", prices = {["default"] = 6.38, ["Ride"] = 26.25, ["Fly|Ride"] = 105.93, ["Neon"] = 14.18, ["Mega"] = 127.62, ["Mega|Ride"] = 121.24}},
    ["rbxassetid://76735046136809"] = {name = "Frostbite Cub", prices = {["default"] = 23.61, ["Ride"] = 47.24, ["Fly|Ride"] = 96.41, ["Neon"] = 87.94, ["Neon|Ride"] = 126, ["Neon|Fly|Ride"] = 340.3, ["Mega"] = 420.05, ["Mega|Ride"] = 456.75, ["Mega|Fly|Ride"] = 517.18}},
    ["rbxassetid://15684947715"] = {name = "Quokka", prices = {["default"] = 15.74, ["Ride"] = 98.44, ["Fly|Ride"] = 276.94, ["Neon"] = 85.32, ["Neon|Ride"] = 120.18, ["Neon|Fly|Ride"] = 190.32, ["Mega"] = 394.14, ["Mega|Ride"] = 462, ["Mega|Fly|Ride"] = 439.68}},
    ["rbxassetid://5721843001"] = {name = "Deinonychus", prices = {["default"] = 2.1, ["Fly"] = 28.62, ["Ride"] = 14.3, ["Fly|Ride"] = 40.27, ["Neon"] = 18.38, ["Neon|Ride"] = 30.95, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 140.44, ["Mega|Ride"] = 210.56, ["Mega|Fly|Ride"] = 207.38}},
    ["rbxassetid://16999461770"] = {name = "Inmate Capuchin Monkey", prices = {["default"] = 10.49, ["Ride"] = 42.92, ["Neon"] = 156.19, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 283.95}},
    ["rbxassetid://119664699815373"] = {name = "Frozen Penguin", prices = {["default"] = 2.1, ["Fly"] = 196.88, ["Ride"] = 18.38, ["Fly|Ride"] = 362.25, ["Neon"] = 6.57, ["Neon|Ride"] = 39.38, ["Mega"] = 51.44, ["Mega|Ride"] = 113.79, ["Mega|Fly|Ride"] = 425.36}},
    ["rbxassetid://5067924307"] = {name = "Business Monkey", prices = {["default"] = 31.79, ["Fly"] = 72.19, ["Ride"] = 20.9, ["Fly|Ride"] = 66.9, ["Neon|Ride"] = 494.53, ["Neon|Fly|Ride"] = 161.39, ["Mega"] = 1050, ["Mega|Ride"] = 567.87, ["Mega|Fly|Ride"] = 693}},
    ["rbxassetid://126192643157832"] = {name = "Manta Ray", prices = {["default"] = 43.32, ["Fly"] = 874.13, ["Ride"] = 66.93, ["Fly|Ride"] = 141.94, ["Neon"] = 131.93, ["Mega"] = 377.52, ["Mega|Fly|Ride"] = 654.94}},
    ["rbxassetid://4440866911"] = {name = "Silly Duck", prices = {["default"] = 40.69, ["Fly"] = 118.13, ["Ride"] = 77.28, ["Fly|Ride"] = 115.5, ["Neon"] = 238.47, ["Neon|Fly"] = 425.69, ["Neon|Ride"] = 288.39, ["Neon|Fly|Ride"] = 395.27, ["Mega|Ride"] = 1298.09, ["Mega|Fly|Ride"] = 1388.91}},
    ["rbxassetid://110544962124445"] = {name = "Cake Friend", prices = {["default"] = 48.57, ["Fly"] = 141.92, ["Ride"] = 102.38, ["Fly|Ride"] = 273.28, ["Neon"] = 131.25, ["Neon|Ride"] = 231.3, ["Neon|Fly|Ride"] = 814.56, ["Mega"] = 532.12, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 533.93}},
    ["rbxassetid://16127157068"] = {name = "Rice Cake Rabbit", prices = {["default"] = 21, ["Ride"] = 24.38, ["Neon"] = 91.88, ["Neon|Ride"] = 77.55, ["Neon|Fly|Ride"] = 485.63, ["Mega"] = 846.46, ["Mega|Ride"] = 459.37, ["Mega|Fly|Ride"] = 618.08}},
    ["rbxassetid://7734900613"] = {name = "Halloween Evil Dachshund", prices = {["default"] = 5.24, ["Fly"] = 55.06, ["Ride"] = 24.94, ["Fly|Ride"] = 91.88, ["Neon"] = 55.12, ["Neon|Fly"] = 420, ["Neon|Ride"] = 77.24, ["Neon|Fly|Ride"] = 137.82, ["Mega"] = 397.69, ["Mega|Ride"] = 345.19, ["Mega|Fly|Ride"] = 437.43}},
    ["rbxassetid://9664282145"] = {name = "Robot", prices = {["default"] = 2.1, ["Fly"] = 11.82, ["Ride"] = 15.75, ["Fly|Ride"] = 37.25, ["Neon"] = 3.28, ["Neon|Ride"] = 19.11, ["Neon|Fly|Ride"] = 49.22, ["Mega"] = 27.22, ["Mega|Fly"] = 142.51, ["Mega|Ride"] = 46.29, ["Mega|Fly|Ride"] = 125.42}},
    ["rbxassetid://3261465791"] = {name = "Pink Egg", prices = {["default"] = 1246.88}},
    ["rbxassetid://126725051633301"] = {name = "Headless Horse", prices = {["default"] = 19.69, ["Ride"] = 45.94, ["Fly|Ride"] = 84.75, ["Neon"] = 84, ["Neon|Ride"] = 61.64, ["Neon|Fly|Ride"] = 247.7, ["Mega"] = 439.07, ["Mega|Ride"] = 397.72, ["Mega|Fly|Ride"] = 600.99}},
    ["rbxassetid://88554799028713"] = {name = "Sneak Weasel", prices = {["default"] = 2.1, ["Ride"] = 28.91, ["Neon"] = 3, ["Neon|Ride"] = 112.73, ["Neon|Fly|Ride"] = 292.57, ["Mega"] = 23.41, ["Mega|Ride"] = 84.96, ["Mega|Fly|Ride"] = 291.38}},
    ["rbxassetid://14639008203"] = {name = "English Sheepdog", prices = {["default"] = 26.62, ["Ride"] = 54.04, ["Neon"] = 118.13, ["Neon|Ride"] = 414.75, ["Mega"] = 703.97, ["Mega|Ride"] = 694.46, ["Mega|Fly|Ride"] = 744.38}},
    ["rbxassetid://133131190079833"] = {name = "Oakee", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Neon|Ride"] = 57.2, ["Mega"] = 21}},
    ["rbxassetid://79856043024325"] = {name = "Chestnut Glyptodon", prices = {["default"] = 2.1, ["Neon"] = 3.81, ["Mega"] = 14.44, ["Mega|Ride"] = 105.29, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://12720028898"] = {name = "Hare", prices = {["default"] = 110.24, ["Ride"] = 143.79, ["Fly|Ride"] = 211.84, ["Neon"] = 439.57, ["Neon|Ride"] = 423.87, ["Neon|Fly|Ride"] = 659.32, ["Mega|Ride"] = 2126.78, ["Mega|Fly|Ride"] = 1903.13}},
    ["rbxassetid://16897788024"] = {name = "Capuchin Monkey", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 18.38, ["Fly|Ride"] = 154.55, ["Neon"] = 6.29, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 99.98, ["Mega|Ride"] = 87.94, ["Mega|Fly|Ride"] = 229.18}},
    ["rbxassetid://121639546210522"] = {name = "Amber Butterfly", prices = {["default"] = 2.1, ["Fly"] = 31.79, ["Fly|Ride"] = 86.63, ["Neon"] = 4.25, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 106.36, ["Mega"] = 27.53, ["Mega|Ride"] = 113.04, ["Mega|Fly|Ride"] = 166.69}},
    ["rbxassetid://79005166120532"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 31.15, ["Neon"] = 2.1, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 35.44, ["Mega"] = 24.44, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 219.19}},
    ["rbxassetid://138741319376538"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 144.38, ["Ride"] = 75.48, ["Neon"] = 2.97, ["Neon|Ride"] = 65.63, ["Mega"] = 38.11, ["Mega|Ride"] = 63.81, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://133558151150234"] = {name = "Black Widow", prices = {["default"] = 23.08, ["Ride"] = 40.69, ["Fly|Ride"] = 615.87, ["Neon"] = 278.25, ["Neon|Ride"] = 406.88, ["Neon|Fly|Ride"] = 414.73, ["Mega|Ride"] = 977.82, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://122945704087152"] = {name = "Chilling Spider", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Neon"] = 14.44, ["Neon|Ride"] = 96.66, ["Mega"] = 180.69, ["Mega|Ride"] = 261.85, ["Mega|Fly|Ride"] = 309.04}},
    ["rbxassetid://1373237029"] = {name = "Big Head Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://2657668946"] = {name = "Cure All Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://1373237971"] = {name = "Grow Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4315743582"] = {name = "Honey Badger", prices = {["default"] = 375.86, ["Ride"] = 341.24, ["Fly|Ride"] = 550.77, ["Neon"] = 1271, ["Neon|Ride"] = 1553.43, ["Neon|Fly|Ride"] = 1405.69, ["Mega|Fly|Ride"] = 3726.19}},
    ["rbxassetid://1373208271"] = {name = "Hyperspeed Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4047157976"] = {name = "Fly Potion", prices = {["default"] = 68.25}},
    ["rbxassetid://3342628435"] = {name = "Ride Potion", prices = {["default"] = 42.92}},
    ["rbxassetid://1509389697"] = {name = "Adopt Me Boy Scooter", prices = {["default"] = 23.37}},
    ["rbxassetid://1509384540"] = {name = "Adopt Me Girl Scooter", prices = {["default"] = 22.04}},
    ["rbxassetid://1256627798"] = {name = "Adopt Me Snowboard 1", prices = {["default"] = 203.44}},
    ["rbxassetid://1256627585"] = {name = "Adopt Me Snowboard 2", prices = {["default"] = 101.07}},
    ["rbxassetid://2782643682"] = {name = "Axel", prices = {["default"] = 16.96}},
    ["rbxassetid://3009779146"] = {name = "Banana Car", prices = {["default"] = 12.74}},
    ["rbxassetid://1306904296"] = {name = "Bathtub", prices = {["default"] = 219.19}},
    ["rbxassetid://1307341557"] = {name = "Bethink Skateboard", prices = {["default"] = 20.98}},
    ["rbxassetid://908269395"] = {name = "Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://1509319125"] = {name = "Black Scooter", prices = {["default"] = 23.14}},
    ["rbxassetid://1306898658"] = {name = "Black Skateboard", prices = {["default"] = 6.55}},
    ["rbxassetid://1256625297"] = {name = "Black Snowboard", prices = {["default"] = 6.57}},
    ["rbxassetid://1266478264"] = {name = "Blue Neon Snowboard", prices = {["default"] = 115.5}},
    ["rbxassetid://4800244517"] = {name = "Blue Rider", prices = {["default"] = 2.1}},
    ["rbxassetid://1509318734"] = {name = "Blue Scooter", prices = {["default"] = 3.72}},
    ["rbxassetid://1306898360"] = {name = "Blue Skateboard", prices = {["default"] = 5.24}},
    ["rbxassetid://1256625905"] = {name = "Blue Snowboard", prices = {["default"] = 7.88}},
    ["rbxassetid://7165481985"] = {name = "Bubble Car", prices = {["default"] = 3.93}},
    ["rbxassetid://12115176522"] = {name = "Toxic Barrel", prices = {["default"] = 10.16}},
    ["rbxassetid://2657667116"] = {name = "Bunny Carriage", prices = {["default"] = 698.24}},
    ["rbxassetid://6475610034"] = {name = "Butterfly Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264167"] = {name = "Camper Van", prices = {["default"] = 2.1}},
    ["rbxassetid://2758237053"] = {name = "Car", prices = {["default"] = 2.1}},
    ["rbxassetid://14465252948"] = {name = "Super Jetpack", prices = {["default"] = 685.86}},
    ["rbxassetid://4754697599"] = {name = "Choo Choo Train", prices = {["default"] = 15.75}},
    ["rbxassetid://2408035766"] = {name = "Cloud", prices = {["default"] = 1179.93}},
    ["rbxassetid://5057099424"] = {name = "Clown Car", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099515"] = {name = "Clown Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2860616529"] = {name = "Convertible", prices = {["default"] = 85.32}},
    ["rbxassetid://4470750671"] = {name = "Cookie Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8203695278"] = {name = "Snowmobile", prices = {["default"] = 10.5}},
    ["rbxassetid://8243269978"] = {name = "Zamboni", prices = {["default"] = 2.1}},
    ["rbxassetid://1509385561"] = {name = "Cupcake Scooter", prices = {["default"] = 30.85}},
    ["rbxassetid://4822522305"] = {name = "Daisy Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8517689681"] = {name = "Landsailer", prices = {["default"] = 2.1}},
    ["rbxassetid://8566306089"] = {name = "Trireme", prices = {["default"] = 2.1}},
    ["rbxassetid://6504033614"] = {name = "Dino Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://1512774745"] = {name = "Doge Scooter", prices = {["default"] = 15.94}},
    ["rbxassetid://1307341942"] = {name = "Doge Skateboard", prices = {["default"] = 52.5}},
    ["rbxassetid://3486906742"] = {name = "Dogmobile", prices = {["default"] = 40.68}},
    ["rbxassetid://2880427418"] = {name = "Donut Cycle", prices = {["default"] = 19.69}},
    ["rbxassetid://3486907843"] = {name = "Donut Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2782643731"] = {name = "Douglas", prices = {["default"] = 11.82}},
    ["rbxassetid://1509391407"] = {name = "Duck Scooter", prices = {["default"] = 62.3}},
    ["rbxassetid://9291032374"] = {name = "Egg Delivery Machine", prices = {["default"] = 7.87}},
    ["rbxassetid://1509377123"] = {name = "Emoji Scooter", prices = {["default"] = 31.5}},
    ["rbxassetid://9973767611"] = {name = "Harvest Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://9973768669"] = {name = "Tractor", prices = {["default"] = 2.1}},
    ["rbxassetid://1307341332"] = {name = "Fidget Skateboard", prices = {["default"] = 18.38}},
    ["rbxassetid://1306904101"] = {name = "Fissy Skateboard", prices = {["default"] = 21.41}},
    ["rbxassetid://4823285384"] = {name = "Flower Wagon", prices = {["default"] = 2.1}},
    ["rbxassetid://7475653998"] = {name = "Fossil Paw Helicopter", prices = {["default"] = 6.38}},
    ["rbxassetid://9406027381"] = {name = "Starter Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://6475609765"] = {name = "Futuristic Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291832"] = {name = "Ghost Vehicle", prices = {["default"] = 1412.76}},
    ["rbxassetid://10905638416"] = {name = "Ancient Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760422"] = {name = "Bat Face Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://10919870588"] = {name = "Dapper Friend Carrier", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760559"] = {name = "Dirt Bike Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10905207734"] = {name = "Soapy Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9037078630"] = {name = "Horse And Carriage", prices = {["default"] = 266.44}},
    ["rbxassetid://10913434990"] = {name = "Unstable Triangle Car", prices = {["default"] = 5.25}},
    ["rbxassetid://8979306571"] = {name = "Wizard Caravan", prices = {["default"] = 3.84}},
    ["rbxassetid://1512770654"] = {name = "Glass Scooter", prices = {["default"] = 7.87}},
    ["rbxassetid://1306903971"] = {name = "Glass Skateboard", prices = {["default"] = 15.54}},
    ["rbxassetid://1256627375"] = {name = "Glass Snowboard", prices = {["default"] = 43.31}},
    ["rbxassetid://1064481531"] = {name = "GoKart", prices = {["default"] = 179.73}},
    ["rbxassetid://1509326491"] = {name = "Gold Scooter", prices = {["default"] = 7.85}},
    ["rbxassetid://1306902802"] = {name = "Gold Skateboard", prices = {["default"] = 18.38}},
    ["rbxassetid://12519249137"] = {name = "Bumper Car", prices = {["default"] = 2.1}},
    ["rbxassetid://12519249424"] = {name = "Circus Ball Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265134428"] = {name = "Green Neon Snowboard", prices = {["default"] = 11533.3}},
    ["rbxassetid://7839195952"] = {name = "Halloween Black Ponycycle", prices = {["default"] = 12.73}},
    ["rbxassetid://11119263404"] = {name = "Headless Horseman's Biplane", prices = {["default"] = 4.91}},
    ["rbxassetid://10920073281"] = {name = "Throwing Knife Target", prices = {["default"] = 2.1}},
    ["rbxassetid://10920073157"] = {name = "Shadow Rider", prices = {["default"] = 24.94}},
    ["rbxassetid://11125166616"] = {name = "Unicorn Zombie Ponycycle", prices = {["default"] = 7.88}},
    ["rbxassetid://2848331544"] = {name = "Heart Hoverboard", prices = {["default"] = 3.93}},
    ["rbxassetid://2657670919"] = {name = "Horse Cycle", prices = {["default"] = 105}},
    ["rbxassetid://3163531592"] = {name = "Traveling House", prices = {["default"] = 20.2}},
    ["rbxassetid://4382798606"] = {name = "Hoverboard", prices = {["default"] = 6.5}},
    ["rbxassetid://6475613264"] = {name = "Hovercar", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807001"] = {name = "Human Bubble", prices = {["default"] = 2.1}},
    ["rbxassetid://4588192578"] = {name = "Ice Cream Truck", prices = {["default"] = 15.47}},
    ["rbxassetid://4470749585"] = {name = "Ice Queen Sleigh", prices = {["default"] = 2.1}},
    ["rbxassetid://1509333762"] = {name = "Ice Scooter", prices = {["default"] = 13}},
    ["rbxassetid://6504033516"] = {name = "Imagination Box", prices = {["default"] = 3.92}},
    ["rbxassetid://10619155042"] = {name = "Street Racer", prices = {["default"] = 15.53}},
    ["rbxassetid://2749267159"] = {name = "Limo", prices = {["default"] = 2.1}},
    ["rbxassetid://8665606953"] = {name = "Dragon Train", prices = {["default"] = 118.11}},
    ["rbxassetid://11758583286"] = {name = "Crescent Moon Car", prices = {["default"] = 392.44}},
    ["rbxassetid://6276452323"] = {name = "Lunar Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://7165482478"] = {name = "Magical Girl Car", prices = {["default"] = 6.55}},
    ["rbxassetid://7368045552"] = {name = "Magical Princess Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1306902978"] = {name = "Melon Skateboard", prices = {["default"] = 67.3}},
    ["rbxassetid://3009779540"] = {name = "Monocycle", prices = {["default"] = 36.06}},
    ["rbxassetid://1512742703"] = {name = "Mono-Moped", prices = {["default"] = 62.99}},
    ["rbxassetid://2758236960"] = {name = "Moped", prices = {["default"] = 23.15}},
    ["rbxassetid://2758237011"] = {name = "Motorcycle", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264226"] = {name = "Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://1509342852"] = {name = "Neon Black Scooter", prices = {["default"] = 18455.11}},
    ["rbxassetid://1306911569"] = {name = "Neon Black Skateboard", prices = {["default"] = 60.38}},
    ["rbxassetid://1509338320"] = {name = "Neon Blue Scooter", prices = {["default"] = 27.57}},
    ["rbxassetid://1306907175"] = {name = "Neon Blue Skateboard", prices = {["default"] = 46.15}},
    ["rbxassetid://1509342200"] = {name = "Neon Green Scooter", prices = {["default"] = 26.24}},
    ["rbxassetid://1306907671"] = {name = "Neon Green Skateboard", prices = {["default"] = 48.57}},
    ["rbxassetid://1509338451"] = {name = "Neon Orange Scooter", prices = {["default"] = 25.18}},
    ["rbxassetid://1306907450"] = {name = "Neon Orange Skateboard", prices = {["default"] = 70.97}},
    ["rbxassetid://1509339156"] = {name = "Neon Pink Scooter", prices = {["default"] = 78.75}},
    ["rbxassetid://1306911771"] = {name = "Neon Pink Skateboard", prices = {["default"] = 59.07}},
    ["rbxassetid://1509341495"] = {name = "Neon Red Scooter", prices = {["default"] = 28.86}},
    ["rbxassetid://1306907886"] = {name = "Neon Red Skateboard", prices = {["default"] = 45.94}},
    ["rbxassetid://1256625563"] = {name = "Orange Neon Snowboard", prices = {["default"] = 62.99}},
    ["rbxassetid://1509340494"] = {name = "Neon White Scooter", prices = {["default"] = 59.06}},
    ["rbxassetid://1309919907"] = {name = "Neon White Skateboard", prices = {["default"] = 134.8}},
    ["rbxassetid://2860616613"] = {name = "Offroader", prices = {["default"] = 2.1}},
    ["rbxassetid://1265130049"] = {name = "Pink Neon Snowboard", prices = {["default"] = 5197.5}},
    ["rbxassetid://1509329807"] = {name = "Pink Scooter", prices = {["default"] = 7.88}},
    ["rbxassetid://1306898507"] = {name = "Pink Skateboard", prices = {["default"] = 5.24}},
    ["rbxassetid://4361545125"] = {name = "Pizza Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://7368040075"] = {name = "Plant Powered Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9837424665"] = {name = "Rainbow Trail Magic Carpet", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601262"] = {name = "Prince Carriage", prices = {["default"] = 6.22}},
    ["rbxassetid://2854601314"] = {name = "Princess Carriage", prices = {["default"] = 33.52}},
    ["rbxassetid://4115248893"] = {name = "Pumpkin Carriage", prices = {["default"] = 32.82}},
    ["rbxassetid://7475654312"] = {name = "Racing Monoplane", prices = {["default"] = 2.1}},
    ["rbxassetid://10967874847"] = {name = "Galleon", prices = {["default"] = 2.1}},
    ["rbxassetid://10967808228"] = {name = "Old Sail Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992442"] = {name = "RGB Monster Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992324"] = {name = "RGB UFO", prices = {["default"] = 2.1}},
    ["rbxassetid://5882026006"] = {name = "Ribcage Carriage", prices = {["default"] = 6.29}},
    ["rbxassetid://1265128894"] = {name = "Roblox Snowboard", prices = {["default"] = 568.32}},
    ["rbxassetid://4797807111"] = {name = "Rocket Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://7368052482"] = {name = "Rocket Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://1257419042"] = {name = "Rocket Sled", prices = {["default"] = 917.44}},
    ["rbxassetid://4564588042"] = {name = "Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601162"] = {name = "Royal Carriage", prices = {["default"] = 15.94}},
    ["rbxassetid://13741294258"] = {name = "Giant Cheetah Mount", prices = {["default"] = 720.57}},
    ["rbxassetid://4470749525"] = {name = "Santa's Sleigh", prices = {["default"] = 21}},
    ["rbxassetid://4470749209"] = {name = "Sled", prices = {["default"] = 2.1}},
    ["rbxassetid://9342853829"] = {name = "Snow Plow", prices = {["default"] = 2.63}},
    ["rbxassetid://9343367876"] = {name = "Tundra Exploration Machine", prices = {["default"] = 2.1}},
    ["rbxassetid://1265142495"] = {name = "Snow Snowboard", prices = {["default"] = 381.27}},
    ["rbxassetid://7165482648"] = {name = "Speedboat", prices = {["default"] = 2.1}},
    ["rbxassetid://12719600101"] = {name = "Daisymobile", prices = {["default"] = 262.5}},
    ["rbxassetid://12792507038"] = {name = "Flower Truck", prices = {["default"] = 112.88}},
    ["rbxassetid://12996592162"] = {name = "Lavender Teapot Carriage", prices = {["default"] = 155.02}},
    ["rbxassetid://12917527253"] = {name = "Rabbit Helicopter", prices = {["default"] = 32.82}},
    ["rbxassetid://12996592079"] = {name = "Rose Petal Carriage", prices = {["default"] = 154.68}},
    ["rbxassetid://12996592010"] = {name = "Royal Crown Carriage", prices = {["default"] = 13.53}},
    ["rbxassetid://6504033423"] = {name = "Squirrel Car", prices = {["default"] = 3.93}},
    ["rbxassetid://6798176757"] = {name = "Standard Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://6797010981"] = {name = "Standard Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10224002323"] = {name = "Emperor's Chariot", prices = {["default"] = 10.5}},
    ["rbxassetid://10202931873"] = {name = "Orchid Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://10202932215"] = {name = "Hovercraft", prices = {["default"] = 2.1}},
    ["rbxassetid://10224209770"] = {name = "Planetary Core Car", prices = {["default"] = 2.1}},
    ["rbxassetid://10203332627"] = {name = "Medieval Wagon", prices = {["default"] = 2.1}},
    ["rbxassetid://13607580379"] = {name = "Beach Buggy", prices = {["default"] = 3.94}},
    ["rbxassetid://13683681091"] = {name = "Beachgoer", prices = {["default"] = 7.83}},
    ["rbxassetid://13683679951"] = {name = "Crabby Cruiser", prices = {["default"] = 39.38}},
    ["rbxassetid://3579315827"] = {name = "Surfboard", prices = {["default"] = 2.1}},
    ["rbxassetid://3186425945"] = {name = "SUV", prices = {["default"] = 2.1}},
    ["rbxassetid://1614139188"] = {name = "Multi-Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8727492188"] = {name = "Black Cab", prices = {["default"] = 2.1}},
    ["rbxassetid://8727477150"] = {name = "Yellow Taxi Cab", prices = {["default"] = 11.82}},
    ["rbxassetid://2783002443"] = {name = "Tiffany", prices = {["default"] = 38.06}},
    ["rbxassetid://3206264796"] = {name = "Tiny Convertible", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671636"] = {name = "Unicorn Cycle", prices = {["default"] = 203.12}},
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
    ["rbxassetid://1265135075"] = {name = "White Neon Snowboard", prices = {["default"] = 262.5}},
    ["rbxassetid://1509328859"] = {name = "White Scooter", prices = {["default"] = 9.28}},
    ["rbxassetid://1306898856"] = {name = "White Skateboard", prices = {["default"] = 6.83}},
    ["rbxassetid://1256624956"] = {name = "White Snowboard", prices = {["default"] = 6.54}},
    ["rbxassetid://7165482807"] = {name = "Wing Trunk Car", prices = {["default"] = 11.82}},
    ["rbxassetid://8080952782"] = {name = "Festive Deliveries Present Truck", prices = {["default"] = 21}},
    ["rbxassetid://8190703270"] = {name = "Festive Deliveries Sleigh", prices = {["default"] = 9.19}},
    ["rbxassetid://7975097837"] = {name = "Festive Ice Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://8190703329"] = {name = "Toy Rescue Helicopter", prices = {["default"] = 7.88}},
    ["rbxassetid://11697121962"] = {name = "Candy Snowmobile", prices = {["default"] = 10.5}},
    ["rbxassetid://11574949668"] = {name = "Giant Snowball", prices = {["default"] = 9.19}},
    ["rbxassetid://11764928443"] = {name = "Gingerbread Sleigh", prices = {["default"] = 85.29}},
    ["rbxassetid://11706055135"] = {name = "Husky Sled", prices = {["default"] = 39.38}},
    ["rbxassetid://11466900358"] = {name = "Icebreaker Ship", prices = {["default"] = 2.1}},
    ["rbxassetid://11768005537"] = {name = "Ice Plane", prices = {["default"] = 16.96}},
    ["rbxassetid://11706157454"] = {name = "Snowblower Toboggan", prices = {["default"] = 3.84}},
    ["rbxassetid://11582939967"] = {name = "Strawberry Shortcake Skates", prices = {["default"] = 3.92}},
    ["rbxassetid://11582928541"] = {name = "Strawberry Shortcake Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807321"] = {name = "Witch's Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1509321524"] = {name = "Wood Scooter", prices = {["default"] = 7.87}},
    ["rbxassetid://1306899055"] = {name = "Wood Skateboard", prices = {["default"] = 9.18}},
    ["rbxassetid://4361544852"] = {name = "Airplane Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4797806115"] = {name = "Angelic Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671618"] = {name = "Anna Rattle", prices = {["default"] = 3.93}},
    ["rbxassetid://4712355837"] = {name = "Astro Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4115251996"] = {name = "Axe Rattle", prices = {["default"] = 196.87}},
    ["rbxassetid://2657667102"] = {name = "Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779116"] = {name = "Balloons", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779170"] = {name = "Banana Plush", prices = {["default"] = 2.49}},
    ["rbxassetid://3009779233"] = {name = "Banana Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248143"] = {name = "Banjo", prices = {["default"] = 6.3}},
    ["rbxassetid://4470749845"] = {name = "Bauble Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468615"] = {name = "Briefcase Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907018"] = {name = "Bubblegum Machine Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046064"] = {name = "Bunny Plush", prices = {["default"] = 5.25}},
    ["rbxassetid://4470749083"] = {name = "Candle", prices = {["default"] = 2.24}},
    ["rbxassetid://6710107927"] = {name = "Candy Cannon", prices = {["default"] = 6877.5}},
    ["rbxassetid://3082046250"] = {name = "Carrot Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035756"] = {name = "Cat Plush", prices = {["default"] = 141.92}},
    ["rbxassetid://3009779289"] = {name = "Caticorn Rattle", prices = {["default"] = 3.73}},
    ["rbxassetid://3082046215"] = {name = "Chocolate Bunny Balloon", prices = {["default"] = 5.17}},
    ["rbxassetid://1257271764"] = {name = "Christmas Cat Rattle", prices = {["default"] = 3.94}},
    ["rbxassetid://1257273388"] = {name = "Christmas Doge Rattle", prices = {["default"] = 20.67}},
    ["rbxassetid://4470749153"] = {name = "Cookie Dough Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://10979219546"] = {name = "Cotton Candy Stand", prices = {["default"] = 6.23}},
    ["rbxassetid://4115248463"] = {name = "Creepy Balloon", prices = {["default"] = 13.07}},
    ["rbxassetid://2408035767"] = {name = "Croc Plush", prices = {["default"] = 7.87}},
    ["rbxassetid://4115248599"] = {name = "Crossbow Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468734"] = {name = "Cymbal Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://4822522594"] = {name = "Dandelion Propeller", prices = {["default"] = 7.45}},
    ["rbxassetid://4797806584"] = {name = "Didgeridoo", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779323"] = {name = "Donut Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3454109877"] = {name = "Donut Throw Toy", prices = {["default"] = 39.37}},
    ["rbxassetid://3486907555"] = {name = "Dragon Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779349"] = {name = "Duck Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://1555803323"] = {name = "Egg Rattle", prices = {["default"] = 3.93}},
    ["rbxassetid://2408051109"] = {name = "Elephant Plush", prices = {["default"] = 8.5}},
    ["rbxassetid://4470750254"] = {name = "Elf Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://2657668953"] = {name = "Elf Rattle", prices = {["default"] = 6.36}},
    ["rbxassetid://5882028408"] = {name = "Eyeball Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035763"] = {name = "Fancy Balloon", prices = {["default"] = 3.92}},
    ["rbxassetid://2408052395"] = {name = "Fancy Umbrella", prices = {["default"] = 6.56}},
    ["rbxassetid://3009779377"] = {name = "Flower Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291815"] = {name = "Flying Broomstick", prices = {["default"] = 4248.42}},
    ["rbxassetid://3454109803"] = {name = "Football Throw Toy", prices = {["default"] = 210}},
    ["rbxassetid://7368042855"] = {name = "Galaxy Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749638"] = {name = "Gift Throw Toy", prices = {["default"] = 2.55}},
    ["rbxassetid://1310513344"] = {name = "Glider", prices = {["default"] = 51.19}},
    ["rbxassetid://6936627177"] = {name = "Golden Maned Unicorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3142180004"] = {name = "Grappling Hook", prices = {["default"] = 2.49}},
    ["rbxassetid://3486907282"] = {name = "Griffin Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://1419098937"] = {name = "Heart Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://1419099271"] = {name = "Heart Plushie", prices = {["default"] = 2.63}},
    ["rbxassetid://2848331436"] = {name = "Heart Rattle", prices = {["default"] = 52.5}},
    ["rbxassetid://2657670910"] = {name = "Horse Plush", prices = {["default"] = 2.6}},
    ["rbxassetid://3818347838"] = {name = "Hotdog Stand", prices = {["default"] = 2.1}},
    ["rbxassetid://1555807694"] = {name = "Hugging Egg", prices = {["default"] = 72.19}},
    ["rbxassetid://4470749277"] = {name = "Ice Club Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779419"] = {name = "Ice Cream Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4361546643"] = {name = "Ice Cream Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749342"] = {name = "Ice Pick Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052390"] = {name = "Inflatable Sword", prices = {["default"] = 6.56}},
    ["rbxassetid://2408051119"] = {name = "Jackhammer", prices = {["default"] = 28.88}},
    ["rbxassetid://3486908136"] = {name = "Kangaroo Pogo", prices = {["default"] = 3.94}},
    ["rbxassetid://4822522509"] = {name = "Lavender Bundle", prices = {["default"] = 2.59}},
    ["rbxassetid://3523677453"] = {name = "Lemonade Stand", prices = {["default"] = 2.1}},
    ["rbxassetid://6475613071"] = {name = "Lime Slice Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051107"] = {name = "Llama Plush", prices = {["default"] = 14.44}},
    ["rbxassetid://4661940658"] = {name = "Magic House Door", prices = {["default"] = 19.69}},
    ["rbxassetid://3009779472"] = {name = "Marsh Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779496"] = {name = "Marsh Plush", prices = {["default"] = 2.47}},
    ["rbxassetid://5057099190"] = {name = "Monkey Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099046"] = {name = "Monkey Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779607"] = {name = "Octopus Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749788"] = {name = "Ornament Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670921"] = {name = "Phoenix Plush", prices = {["default"] = 13.12}},
    ["rbxassetid://7368034465"] = {name = "Pink Cat Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544972"] = {name = "Plunger Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051114"] = {name = "Puppy Plush", prices = {["default"] = 7.87}},
    ["rbxassetid://3082046011"] = {name = "Rabbit Rattle", prices = {["default"] = 4.25}},
    ["rbxassetid://2408055079"] = {name = "Rainbow Wand", prices = {["default"] = 4.59}},
    ["rbxassetid://4470749750"] = {name = "Reindeer Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779583"] = {name = "Rocket Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749474"] = {name = "Santa Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750189"] = {name = "Santa Rattle", prices = {["default"] = 3.93}},
    ["rbxassetid://5061468835"] = {name = "Scroll Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://6475612857"] = {name = "Shuttle Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5882028350"] = {name = "Skull Drum", prices = {["default"] = 19.14}},
    ["rbxassetid://4470749413"] = {name = "Sleigh Bells Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://6059308940"] = {name = "Snowball Launcher", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671626"] = {name = "Snowman Plush", prices = {["default"] = 5.25}},
    ["rbxassetid://4470749691"] = {name = "Snowman Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750120"] = {name = "Sock Chew Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052387"] = {name = "Squid Plush", prices = {["default"] = 3.92}},
    ["rbxassetid://5061468930"] = {name = "Staff Ingredient", prices = {["default"] = 24.9}},
    ["rbxassetid://6768659222"] = {name = "Standard Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055085"] = {name = "Starpower Wand", prices = {["default"] = 5.85}},
    ["rbxassetid://3009779638"] = {name = "Telescope Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4710374217"] = {name = "Tennis Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4464390422"] = {name = "Turkey Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://3570154347"] = {name = "Unicorn Plush", prices = {["default"] = 178.5}},
    ["rbxassetid://2408055086"] = {name = "Wooden Pogo", prices = {["default"] = 3.93}},
    ["rbxassetid://4155284126"] = {name = "Zombie Buffalo Plush", prices = {["default"] = 57.75}},
    ["rbxassetid://4880426741"] = {name = "Adventurer's Hood", prices = {["default"] = 2.63}},
    ["rbxassetid://4880426585"] = {name = "Adventurer's Sword", prices = {["default"] = 3.94}},
    ["rbxassetid://5726048254"] = {name = "Amber Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973461"] = {name = "Angel Wings", prices = {["default"] = 1386.34}},
    ["rbxassetid://6380734633"] = {name = "Antenna", prices = {["default"] = 2.1}},
    ["rbxassetid://4849972567"] = {name = "Aviators", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973554"] = {name = "Bat Wings", prices = {["default"] = 10.5}},
    ["rbxassetid://6380843886"] = {name = "Bee Hive", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734557"] = {name = "Bee Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973352"] = {name = "Beret", prices = {["default"] = 2.1}},
    ["rbxassetid://5881347869"] = {name = "Bewitched Hat", prices = {["default"] = 3.93}},
    ["rbxassetid://5415514537"] = {name = "Black 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415514707"] = {name = "Black Boots", prices = {["default"] = 36.02}},
    ["rbxassetid://5415514845"] = {name = "Black Cozy Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515017"] = {name = "Black Designer Backpack", prices = {["default"] = 5.25}},
    ["rbxassetid://4849975075"] = {name = "Black Fedora", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515284"] = {name = "Black Hightops", prices = {["default"] = 10.5}},
    ["rbxassetid://5415515507"] = {name = "Black Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515653"] = {name = "Black Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5444594385"] = {name = "Blue Butterfly Wings", prices = {["default"] = 12.72}},
    ["rbxassetid://4849980085"] = {name = "Blue Cat Ear Headphones", prices = {["default"] = 15.75}},
    ["rbxassetid://5415515800"] = {name = "Blue Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048365"] = {name = "Bone Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426624"] = {name = "Briefcase", prices = {["default"] = 2.1}},
    ["rbxassetid://6706595341"] = {name = "Bunny Ear Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975457"] = {name = "Buttoned Ushanka", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978837"] = {name = "Buzz Off! Skateboard", prices = {["default"] = 5.25}},
    ["rbxassetid://5415516304"] = {name = "Cassette", prices = {["default"] = 3.84}},
    ["rbxassetid://4849975557"] = {name = "Chef Hat", prices = {["default"] = 20.98}},
    ["rbxassetid://6380734302"] = {name = "Cherry Earrings", prices = {["default"] = 3.91}},
    ["rbxassetid://6706591422"] = {name = "Chick Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://6706592723"] = {name = "Chick Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975633"] = {name = "Chicken Hat", prices = {["default"] = 16.56}},
    ["rbxassetid://4849972658"] = {name = "Clout Goggles", prices = {["default"] = 5.25}},
    ["rbxassetid://4849975702"] = {name = "Conductor Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4936545219"] = {name = "Cutlass", prices = {["default"] = 3.77}},
    ["rbxassetid://4849972740"] = {name = "Cyborg Shades", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037745"] = {name = "Daisy Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7601648534"] = {name = "Eco Blue Reusable Bottle Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542826699"] = {name = "Eco Blue Solar Panel Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810947"] = {name = "Eco Brown Branch Headphones", prices = {["default"] = 12.72}},
    ["rbxassetid://7542815049"] = {name = "Eco Brown Hiking Backpack", prices = {["default"] = 12.59}},
    ["rbxassetid://7542816175"] = {name = "Eco Green Leaf Afro", prices = {["default"] = 2.1}},
    ["rbxassetid://7542816369"] = {name = "Eco Green Leaf Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810810"] = {name = "Eco Orange Leaf Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542820583"] = {name = "Eco Orange Maple Cape", prices = {["default"] = 2.71}},
    ["rbxassetid://7542810709"] = {name = "Eco Orange Maple Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542817978"] = {name = "Eco Orange Maple Leaf Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://7542823324"] = {name = "Eco Orange Pumpkin Eyepatch", prices = {["default"] = 10.48}},
    ["rbxassetid://7542824283"] = {name = "Eco Orange Pumpkin Pie Wings", prices = {["default"] = 37.17}},
    ["rbxassetid://7542813412"] = {name = "Eco Red Cranberry Branch Wings", prices = {["default"] = 141.92}},
    ["rbxassetid://7542821672"] = {name = "Eco Red Mushroom Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://6706593596"] = {name = "Egg Barrette", prices = {["default"] = 2.1}},
    ["rbxassetid://6706594347"] = {name = "Egg Glasses", prices = {["default"] = 5.25}},
    ["rbxassetid://4850383048"] = {name = "Elf Hat", prices = {["default"] = 59.07}},
    ["rbxassetid://4849976006"] = {name = "Explorer Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495463"] = {name = "Eyepatch", prices = {["default"] = 20.2}},
    ["rbxassetid://6060998776"] = {name = "Festive Tree Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278462"] = {name = "Firey Aura", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979365"] = {name = "First Aid Bag", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976218"] = {name = "Flamenco Hat", prices = {["default"] = 3.94}},
    ["rbxassetid://6437127230"] = {name = "Flower Collar", prices = {["default"] = 2.92}},
    ["rbxassetid://6380734218"] = {name = "Flower Crown", prices = {["default"] = 5.25}},
    ["rbxassetid://5415517076"] = {name = "Flowery Hair Bow", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048455"] = {name = "Forgotten Flower", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734014"] = {name = "Froggy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://6060998635"] = {name = "Fur Boots", prices = {["default"] = 7.87}},
    ["rbxassetid://5415517473"] = {name = "Gold Chain", prices = {["default"] = 65.72}},
    ["rbxassetid://5415517745"] = {name = "Gold Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979471"] = {name = "Golden Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730894"] = {name = "Goth Shoes", prices = {["default"] = 90.85}},
    ["rbxassetid://4849976420"] = {name = "Green Lotus", prices = {["default"] = 18.52}},
    ["rbxassetid://7368039312"] = {name = "Growing Flower Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4489907389"] = {name = "Halo", prices = {["default"] = 1312.5}},
    ["rbxassetid://5444594659"] = {name = "Handheld", prices = {["default"] = 4.64}},
    ["rbxassetid://4849976512"] = {name = "Head Chef", prices = {["default"] = 181.13}},
    ["rbxassetid://5067924536"] = {name = "Head Tie", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037642"] = {name = "Headband", prices = {["default"] = 3.94}},
    ["rbxassetid://4849979572"] = {name = "Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521592"] = {name = "Hoop Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991420"] = {name = "Ice Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991330"] = {name = "Ice Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991245"] = {name = "Ice Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973617"] = {name = "Jade Moth Wings", prices = {["default"] = 5.92}},
    ["rbxassetid://4849979214"] = {name = "Jeff's Nametag", prices = {["default"] = 45.49}},
    ["rbxassetid://5415517859"] = {name = "Jetpack", prices = {["default"] = 2.63}},
    ["rbxassetid://5067924626"] = {name = "Kitsune Mask", prices = {["default"] = 3.93}},
    ["rbxassetid://4849973992"] = {name = "Lavender Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730364"] = {name = "Leaf Wings", prices = {["default"] = 3.87}},
    ["rbxassetid://6380730271"] = {name = "Leprechaun Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278902"] = {name = "Luggage", prices = {["default"] = 2.1}},
    ["rbxassetid://5067924890"] = {name = "Monkey King Crown", prices = {["default"] = 28.87}},
    ["rbxassetid://4849977086"] = {name = "Monocle", prices = {["default"] = 11.58}},
    ["rbxassetid://4849979887"] = {name = "Moon Tome", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976759"] = {name = "Morion", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048545"] = {name = "Nautilus Shell Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976912"] = {name = "Ninja Headband", prices = {["default"] = 3.94}},
    ["rbxassetid://6404037449"] = {name = "Orange Backpack", prices = {["default"] = 15.75}},
    ["rbxassetid://6380727237"] = {name = "Orange Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977244"] = {name = "Party Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://5415523249"] = {name = "Pearl Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727177"] = {name = "Picnic Basket", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518324"] = {name = "Pink 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518474"] = {name = "Pink Boots", prices = {["default"] = 13.13}},
    ["rbxassetid://5444594884"] = {name = "Pink Butterfly Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979637"] = {name = "Pink Cat Ear Headphones", prices = {["default"] = 36.75}},
    ["rbxassetid://5415518613"] = {name = "Pink Designer Backpack", prices = {["default"] = 9.98}},
    ["rbxassetid://4849972826"] = {name = "Pink Heart Glasses", prices = {["default"] = 62.3}},
    ["rbxassetid://5457768184"] = {name = "Pink Hightops", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518811"] = {name = "Pink Instant Camera", prices = {["default"] = 3.65}},
    ["rbxassetid://4849977427"] = {name = "Pink Lotus", prices = {["default"] = 2.1}},
    ["rbxassetid://5415520296"] = {name = "Pink Sneakers", prices = {["default"] = 3.66}},
    ["rbxassetid://4849977514"] = {name = "Pirate Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://5444711861"] = {name = "Platinum Tiara", prices = {["default"] = 21}},
    ["rbxassetid://4849977607"] = {name = "Propeller Hat", prices = {["default"] = 92.28}},
    ["rbxassetid://4849972928"] = {name = "Purple Heart Glasses", prices = {["default"] = 3.68}},
    ["rbxassetid://6380727007"] = {name = "Purple Masquerade Mask", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977695"] = {name = "Purple Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037362"] = {name = "Rain Boots", prices = {["default"] = 45.94}},
    ["rbxassetid://5415520831"] = {name = "Rain Hat", prices = {["default"] = 28.62}},
    ["rbxassetid://7498079214"] = {name = "RB Battles Trophy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977830"] = {name = "Red Beanie", prices = {["default"] = 2.1}},
    ["rbxassetid://6380847814"] = {name = "Red Masquerade Mask", prices = {["default"] = 2.1}},
    ["rbxassetid://5415520972"] = {name = "Red Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521183"] = {name = "Red Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973276"] = {name = "Reindeer Antlers", prices = {["default"] = 5.91}},
    ["rbxassetid://4933495361"] = {name = "Respectful Mustache", prices = {["default"] = 59.07}},
    ["rbxassetid://8151013513"] = {name = "RGB Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978102"] = {name = "Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978200"] = {name = "Sailor Cap", prices = {["default"] = 112.27}},
    ["rbxassetid://4850382817"] = {name = "Santa Hat", prices = {["default"] = 257.24}},
    ["rbxassetid://5881348094"] = {name = "Scythe", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278537"] = {name = "Shadow Aura", prices = {["default"] = 38.88}},
    ["rbxassetid://4849980009"] = {name = "Shadow Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973681"] = {name = "Shadow Wings", prices = {["default"] = 87.94}},
    ["rbxassetid://4849972466"] = {name = "Shark Fin", prices = {["default"] = 2.9}},
    ["rbxassetid://4849973100"] = {name = "Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521379"] = {name = "Silver Chain", prices = {["default"] = 2.1}},
    ["rbxassetid://4849974099"] = {name = "Skeleton Shell", prices = {["default"] = 2.1}},
    ["rbxassetid://4849974434"] = {name = "Spike Collar", prices = {["default"] = 19.07}},
    ["rbxassetid://6380723429"] = {name = "Strawberry Hat", prices = {["default"] = 94.84}},
    ["rbxassetid://4849975162"] = {name = "Sun Tome", prices = {["default"] = 7.86}},
    ["rbxassetid://4849976090"] = {name = "Sushi Skateboard", prices = {["default"] = 19.04}},
    ["rbxassetid://4849976985"] = {name = "Turtle Shell", prices = {["default"] = 3.92}},
    ["rbxassetid://4849978035"] = {name = "Watermelon Backpack", prices = {["default"] = 17.07}},
    ["rbxassetid://5415522308"] = {name = "White Designer Backpack", prices = {["default"] = 6.13}},
    ["rbxassetid://5415522533"] = {name = "White Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979019"] = {name = "Windup Key", prices = {["default"] = 9.19}},
    ["rbxassetid://4849977314"] = {name = "Witch Hat", prices = {["default"] = 4.6}},
    ["rbxassetid://4849978608"] = {name = "Wizard Hat", prices = {["default"] = 3.84}},
    ["rbxassetid://5415522859"] = {name = "Yellow Designer Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://5415522973"] = {name = "Yellow Instant Camera", prices = {["default"] = 5.25}},
    ["rbxassetid://5415523115"] = {name = "Yellow Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277758"] = {name = "Airplane Stroller", prices = {["default"] = 28.88}},
    ["rbxassetid://2657667120"] = {name = "Baby Basket Stroller", prices = {["default"] = 53.82}},
    ["rbxassetid://2761277454"] = {name = "Balloon Stroller", prices = {["default"] = 3.93}},
    ["rbxassetid://3009779202"] = {name = "Banana Stroller", prices = {["default"] = 3.92}},
    ["rbxassetid://3082046286"] = {name = "Bunny Stroller", prices = {["default"] = 39.9}},
    ["rbxassetid://3009779260"] = {name = "Cannon Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3269748269"] = {name = "Car Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6475616233"] = {name = "Catapult Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248341"] = {name = "Cauldron Stroller", prices = {["default"] = 5.23}},
    ["rbxassetid://2408051111"] = {name = "Cradle Stroller", prices = {["default"] = 196.88}},
    ["rbxassetid://4361544460"] = {name = "Crate Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3486905775"] = {name = "Dog House Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1408016951"] = {name = "Double Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1406692267"] = {name = "Droplet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277656"] = {name = "Duck Stroller", prices = {["default"] = 41.99}},
    ["rbxassetid://3082046174"] = {name = "Easter Egg Stroller", prices = {["default"] = 30.18}},
    ["rbxassetid://2761277703"] = {name = "Egg Stroller", prices = {["default"] = 1515.94}},
    ["rbxassetid://4822522123"] = {name = "Flower Stroller", prices = {["default"] = 6.55}},
    ["rbxassetid://3009779395"] = {name = "French Fries Stroller", prices = {["default"] = 6.57}},
    ["rbxassetid://3082046130"] = {name = "Half Egg Stroller", prices = {["default"] = 38.26}},
    ["rbxassetid://3486906113"] = {name = "Hatched Egg Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2848462165"] = {name = "Heart Stroller", prices = {["default"] = 304.71}},
    ["rbxassetid://6475613319"] = {name = "High Heel Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6967530077"] = {name = "Hover Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670917"] = {name = "Ice Cream Stroller", prices = {["default"] = 18.36}},
    ["rbxassetid://3486906383"] = {name = "Kangaroo Stroller", prices = {["default"] = 9.18}},
    ["rbxassetid://7368046225"] = {name = "Lunar Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936630605"] = {name = "Magic Carpet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936629525"] = {name = "Magic Moon Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6309085791"] = {name = "Palanquin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936631399"] = {name = "Pelican Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670918"] = {name = "Pizza Stroller", prices = {["default"] = 10.49}},
    ["rbxassetid://3009779443"] = {name = "Popsicle Stroller", prices = {["default"] = 9.18}},
    ["rbxassetid://6936628317"] = {name = "Princess Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://5882036757"] = {name = "Pumpkin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052388"] = {name = "Quad Stroller", prices = {["default"] = 206.74}},
    ["rbxassetid://2408035750"] = {name = "Race Car Stroller", prices = {["default"] = 59.07}},
    ["rbxassetid://6710108407"] = {name = "Rainbow Stroller", prices = {["default"] = 51.19}},
    ["rbxassetid://4470748252"] = {name = "Reindeer Stroller", prices = {["default"] = 5.25}},
    ["rbxassetid://8526099597"] = {name = "RGB Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2981204560"] = {name = "Rocket Ship Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://13986982302"] = {name = "Shopping Cart Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936628967"] = {name = "Teacup Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2982964426"] = {name = "Throne Stroller", prices = {["default"] = 2.63}},
    ["rbxassetid://2657671637"] = {name = "Trike Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544584"] = {name = "Triple Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277803"] = {name = "Unicorn Stroller", prices = {["default"] = 78.75}},
    ["rbxassetid://2466291803"] = {name = "Vampire Stroller", prices = {["default"] = 112.17}},
    ["rbxassetid://3066606234"] = {name = "Wheelbarrow Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://113061955717247"] = {name = "Admin Abuse Box", prices = {["default"] = 2.1}},
    ["rbxassetid://5888839551"] = {name = "Bat Box", prices = {["default"] = 41.99}},
    ["rbxassetid://4510471983"] = {name = "Golden Gift", prices = {["default"] = 997.5}},
    ["rbxassetid://5057100696"] = {name = "Monkey Box", prices = {["default"] = 192.76}},
    ["rbxassetid://6240246974"] = {name = "Ox Box", prices = {["default"] = 7.3}},
    ["rbxassetid://4621220017"] = {name = "Rat Box", prices = {["default"] = 603.75}},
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