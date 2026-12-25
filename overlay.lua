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
    ["rbxassetid://137637490639925"] = {name = "Royal Mistletroll", prices = {["default"] = 460.69, ["Fly"] = 847.28, ["Ride"] = 351.75, ["Fly|Ride"] = 551.25, ["Neon"] = 9187.5, ["Neon|Ride"] = 4236.3, ["Neon|Fly|Ride"] = 1978.36, ["Mega|Fly|Ride"] = 9624.84}},
    ["rbxassetid://140355753768438"] = {name = "Moonbeam Peacock", prices = {["default"] = 389.06, ["Ride"] = 439.15, ["Fly|Ride"] = 487.57, ["Neon|Ride"] = 2047.5, ["Neon|Fly|Ride"] = 1575}},
    ["rbxassetid://18117855573"] = {name = "Balloon Unicorn", prices = {["default"] = 6437.82, ["Ride"] = 5906.25, ["Fly|Ride"] = 6019.13, ["Neon|Fly|Ride"] = 20074.41, ["Mega|Fly|Ride"] = 71743.81}},
    ["rbxassetid://75782719698946"] = {name = "Red Dutch Guinea Pig", prices = {["default"] = 119.44, ["Ride"] = 192.76, ["Fly|Ride"] = 305.72, ["Neon"] = 787.5, ["Neon|Ride"] = 790.09, ["Neon|Fly|Ride"] = 741.28, ["Mega|Fly|Ride"] = 3388.64}},
    ["rbxassetid://5067924142"] = {name = "Albino Monkey", prices = {["default"] = 692.56, ["Ride"] = 656.25, ["Fly|Ride"] = 721.88, ["Neon|Fly|Ride"] = 1775.82, ["Mega|Fly|Ride"] = 5512.5}},
    ["rbxassetid://108312620331321"] = {name = "Villain Gibbon", prices = {["default"] = 7.64, ["Ride"] = 30.53, ["Fly|Ride"] = 141.92, ["Neon"] = 31.79, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 457.58, ["Mega"] = 279.58, ["Mega|Ride"] = 457.95, ["Mega|Fly|Ride"] = 593.25}},
    ["rbxassetid://17255958862"] = {name = "Alicorn", prices = {["default"] = 3.71, ["Fly"] = 33.91, ["Ride"] = 22.32, ["Fly|Ride"] = 58.74, ["Neon"] = 15.9, ["Neon|Fly"] = 52.68, ["Neon|Ride"] = 44.67, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 184.27, ["Mega|Ride"] = 229.69, ["Mega|Fly|Ride"] = 259.88}},
    ["rbxassetid://90170598608675"] = {name = "Moonbeam Butterfly", prices = {["default"] = 106.32, ["Ride"] = 143.32, ["Neon"] = 656.25, ["Neon|Fly"] = 847.28, ["Neon|Ride"] = 459.38, ["Neon|Fly|Ride"] = 319.8, ["Mega"] = 1836.22, ["Mega|Fly|Ride"] = 2231.25}},
    ["rbxassetid://7126722445"] = {name = "Goldhorn", prices = {["default"] = 32.49, ["Fly"] = 989.19, ["Ride"] = 42.05, ["Fly|Ride"] = 65.63, ["Neon"] = 252.08, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 236.23, ["Mega"] = 2100, ["Mega|Ride"] = 2730, ["Mega|Fly|Ride"] = 692.56}},
    ["rbxassetid://13186021971"] = {name = "Cuddly Candle", prices = {["default"] = 21.73, ["Fly"] = 45.94, ["Ride"] = 30.93, ["Fly|Ride"] = 63, ["Neon"] = 282.79, ["Neon|Ride"] = 78.38, ["Neon|Fly|Ride"] = 199.24, ["Mega|Ride"] = 706.34, ["Mega|Fly|Ride"] = 508.31}},
    ["rbxassetid://14146196672"] = {name = "Gargoyle", prices = {["default"] = 28.87, ["Fly"] = 59.07, ["Ride"] = 42.38, ["Fly|Ride"] = 91.83, ["Neon"] = 282.79, ["Neon|Ride"] = 282.79, ["Neon|Fly|Ride"] = 274.32, ["Mega|Ride"] = 821.77, ["Mega|Fly|Ride"] = 749.88}},
    ["rbxassetid://129762233626342"] = {name = "Royal Moon Egg", prices = {["default"] = 64.31}},
    ["rbxassetid://89693546199400"] = {name = "Cupid Dragon", prices = {["default"] = 366.19, ["Fly"] = 459.38, ["Ride"] = 399.93, ["Fly|Ride"] = 465.94, ["Neon|Ride"] = 1553.68, ["Neon|Fly|Ride"] = 1688.18, ["Mega|Fly|Ride"] = 5362.5}},
    ["rbxassetid://8665606875"] = {name = "Dancing Dragon", prices = {["default"] = 100.57, ["Fly"] = 129.94, ["Ride"] = 104.82, ["Fly|Ride"] = 118.13, ["Neon|Fly|Ride"] = 550.52, ["Mega|Fly|Ride"] = 1914.93}},
    ["rbxassetid://110411427278536"] = {name = "Huntsman Robin", prices = {["default"] = 2.1, ["Fly|Ride"] = 153.45, ["Neon"] = 14.42, ["Neon|Ride"] = 74.15, ["Mega"] = 127.09, ["Mega|Ride"] = 127.09, ["Mega|Fly|Ride"] = 423.59}},
    ["rbxassetid://10925517718"] = {name = "Lava Dragon", prices = {["default"] = 99.56, ["Fly"] = 137.41, ["Ride"] = 119.44, ["Fly|Ride"] = 143.32, ["Neon|Ride"] = 635.45, ["Neon|Fly|Ride"] = 458.07, ["Mega|Fly|Ride"] = 1706.25}},
    ["rbxassetid://4797806482"] = {name = "Diamond Griffin", prices = {["default"] = 2.1, ["Fly"] = 26.35, ["Ride"] = 17.07, ["Fly|Ride"] = 36.75, ["Neon"] = 26.25, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 63.56, ["Neon|Fly|Ride"] = 111.57, ["Mega"] = 177.19, ["Mega|Ride"] = 283.5, ["Mega|Fly|Ride"] = 367.46}},
    ["rbxassetid://122648024705835"] = {name = "Scarebear", prices = {["default"] = 25.45, ["Ride"] = 49.8, ["Fly|Ride"] = 119.68, ["Neon"] = 128.63, ["Neon|Ride"] = 141.91, ["Neon|Fly|Ride"] = 282.79, ["Mega"] = 740.73, ["Mega|Ride"] = 698.93, ["Mega|Fly|Ride"] = 665.51}},
    ["rbxassetid://13104102169"] = {name = "Danger Egg", prices = {["default"] = 48.39}},
    ["rbxassetid://133163961974577"] = {name = "2D Doggy", prices = {["default"] = 62.26, ["Ride"] = 78.75, ["Fly|Ride"] = 393.75, ["Neon"] = 195.57, ["Neon|Fly"] = 423.65, ["Neon|Ride"] = 418.35, ["Mega|Ride"] = 1588.42, ["Mega|Fly|Ride"] = 3053.31}},
    ["rbxassetid://126071806166898"] = {name = "Evil Chick", prices = {["default"] = 6.57, ["Ride"] = 28.88, ["Fly|Ride"] = 76.74, ["Neon"] = 52.5, ["Neon|Ride"] = 91.09, ["Neon|Fly|Ride"] = 459.38, ["Mega"] = 1763.07, ["Mega|Ride"] = 467.01, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://5721843247"] = {name = "Dodo", prices = {["default"] = 34.13, ["Fly"] = 99.75, ["Ride"] = 55.13, ["Fly|Ride"] = 91.88, ["Neon"] = 856.47, ["Neon|Ride"] = 242.82, ["Neon|Fly|Ride"] = 259.91, ["Mega"] = 1647.69, ["Mega|Fly|Ride"] = 1129.9}},
    ["rbxassetid://119640582603552"] = {name = "Violet Butterfly", prices = {["default"] = 42, ["Ride"] = 89.62, ["Fly|Ride"] = 155.04, ["Neon"] = 210, ["Neon|Ride"] = 282.79, ["Neon|Fly|Ride"] = 440.6, ["Mega"] = 1128.85, ["Mega|Ride"] = 1221.56, ["Mega|Fly|Ride"] = 1376.82}},
    ["rbxassetid://16088264958"] = {name = "Volcanic Rhino", prices = {["default"] = 13.13, ["Ride"] = 34.13, ["Fly|Ride"] = 108.29, ["Neon"] = 281.73, ["Neon|Ride"] = 181.12, ["Neon|Fly|Ride"] = 408.19, ["Mega"] = 706.34, ["Mega|Ride"] = 1422.75, ["Mega|Fly|Ride"] = 1069.3}},
    ["rbxassetid://75251818654427"] = {name = "Apple Owl", prices = {["default"] = 40.69, ["Ride"] = 65.58, ["Fly|Ride"] = 177.93, ["Neon"] = 171.9, ["Neon|Fly"] = 1130.05, ["Neon|Ride"] = 170.62, ["Neon|Fly|Ride"] = 423.65, ["Mega|Ride"] = 901.01, ["Mega|Fly|Ride"] = 847.17}},
    ["rbxassetid://3181727433"] = {name = "Dragon", prices = {["default"] = 3.29, ["Fly"] = 22.82, ["Ride"] = 21, ["Fly|Ride"] = 39.26, ["Neon"] = 32.84, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 47.25, ["Neon|Fly|Ride"] = 97.79, ["Mega"] = 345.24, ["Mega|Fly"] = 28273.82, ["Mega|Ride"] = 228.38, ["Mega|Fly|Ride"] = 258.57}},
    ["rbxassetid://121496682360324"] = {name = "Sugar Axolotl", prices = {["default"] = 305.82, ["Ride"] = 267.75, ["Fly|Ride"] = 338.92, ["Neon"] = 1373.99, ["Neon|Ride"] = 2842.58, ["Neon|Fly|Ride"] = 1243.37, ["Mega"] = 10448.62, ["Mega|Fly|Ride"] = 4732.8}},
    ["rbxassetid://11694854226"] = {name = "Shetland Pony Light Brown", prices = {["default"] = 11.37, ["Ride"] = 26.25, ["Fly|Ride"] = 120.74, ["Neon"] = 194.88, ["Neon|Ride"] = 183.75, ["Neon|Fly|Ride"] = 210.77}},
    ["rbxassetid://4797806957"] = {name = "Golden Unicorn", prices = {["default"] = 5.24, ["Fly"] = 32.82, ["Ride"] = 20.25, ["Fly|Ride"] = 45.75, ["Neon"] = 49.75, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 115.92, ["Mega|Ride"] = 915.89, ["Mega|Fly|Ride"] = 447.57}},
    ["rbxassetid://110822620060051"] = {name = "Frost Phoenix", prices = {["default"] = 63, ["Fly"] = 70.97, ["Ride"] = 73.27, ["Fly|Ride"] = 106.85, ["Neon"] = 236.25, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 262.5, ["Mega|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 1183.79}},
    ["rbxassetid://13894724323"] = {name = "Billy Goat", prices = {["default"] = 12.7, ["Ride"] = 59.32, ["Fly|Ride"] = 63.56, ["Neon"] = 95.33, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 156.76, ["Mega"] = 519.95, ["Mega|Ride"] = 409.82, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://123037843357105"] = {name = "Glormy Leo", prices = {["default"] = 141.75, ["Ride"] = 179.48, ["Fly|Ride"] = 262.5, ["Neon"] = 657.57, ["Neon|Ride"] = 609.2, ["Neon|Fly|Ride"] = 610.58, ["Mega"] = 6353.68, ["Mega|Fly|Ride"] = 2040.94}},
    ["rbxassetid://12479078933"] = {name = "Southeast Asia Egg", prices = {["default"] = 23.61}},
    ["rbxassetid://122739780018633"] = {name = "Quetzalcoatl", prices = {["default"] = 2.99, ["Fly"] = 23.05, ["Ride"] = 27.56, ["Fly|Ride"] = 52.5, ["Neon"] = 22.92, ["Neon|Fly"] = 5295.38, ["Neon|Ride"] = 76.13, ["Neon|Fly|Ride"] = 202.3, ["Mega"] = 140.44, ["Mega|Fly"] = 224.1, ["Mega|Ride"] = 125.99, ["Mega|Fly|Ride"] = 233.63}},
    ["rbxassetid://70953296065239"] = {name = "Frostbite Bear", prices = {["default"] = 301.88, ["Fly"] = 402.47, ["Ride"] = 309.75, ["Fly|Ride"] = 421.53, ["Neon"] = 7875, ["Neon|Ride"] = 1692.42, ["Neon|Fly|Ride"] = 1785, ["Mega|Ride"] = 51517.89, ["Mega|Fly|Ride"] = 5832.75}},
    ["rbxassetid://14978701948"] = {name = "Scarecrow Crow", prices = {["default"] = 6.57, ["Fly"] = 52.5, ["Ride"] = 32.82, ["Fly|Ride"] = 57.21, ["Neon"] = 105.89, ["Neon|Fly"] = 141.92, ["Neon|Ride"] = 98.64, ["Neon|Fly|Ride"] = 141.91, ["Mega"] = 650.22, ["Mega|Ride"] = 423.59, ["Mega|Fly|Ride"] = 513.21}},
    ["rbxassetid://11191341630"] = {name = "Jousting Horse", prices = {["default"] = 107.62, ["Ride"] = 101.07, ["Fly|Ride"] = 141.75, ["Neon"] = 720.19, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 557.82, ["Mega|Ride"] = 6074.25, ["Mega|Fly|Ride"] = 2256.62}},
    ["rbxassetid://76801905892592"] = {name = "Royal Aztec Egg", prices = {["default"] = 55.09}},
    ["rbxassetid://98801943598121"] = {name = "Priceless Shrimp", prices = {["default"] = 13.13, ["Ride"] = 97.13, ["Fly|Ride"] = 229.01, ["Neon"] = 141.92, ["Neon|Ride"] = 209.72, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 706.34, ["Mega|Ride"] = 723.19, ["Mega|Fly|Ride"] = 565.49}},
    ["rbxassetid://95214789806437"] = {name = "Aztec Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://18515755354"] = {name = "Cheetah", prices = {["default"] = 135.85, ["Ride"] = 143.07, ["Neon"] = 565.56, ["Neon|Ride"] = 706.42, ["Neon|Fly|Ride"] = 884.35, ["Mega"] = 2824.22, ["Mega|Fly|Ride"] = 2352}},
    ["rbxassetid://18117855114"] = {name = "Corn Doggo", prices = {["default"] = 122.07, ["Fly"] = 211.83, ["Ride"] = 156.76, ["Fly|Ride"] = 262.5, ["Neon"] = 405.35, ["Neon|Ride"] = 405.17, ["Neon|Fly|Ride"] = 562.37, ["Mega"] = 1552.43, ["Mega|Ride"] = 1379.05, ["Mega|Fly|Ride"] = 1449.27}},
    ["rbxassetid://8972175010"] = {name = "Woodland Egg", prices = {["default"] = 45.91}},
    ["rbxassetid://3710823011"] = {name = "Golden Penguin", prices = {["default"] = 53.48, ["Fly"] = 112.28, ["Ride"] = 61.85, ["Fly|Ride"] = 84.4, ["Neon"] = 458, ["Neon|Ride"] = 199.24, ["Neon|Fly|Ride"] = 328.11, ["Mega"] = 4235.79, ["Mega|Fly|Ride"] = 1283.46}},
    ["rbxassetid://136490701345923"] = {name = "Glormy Crab", prices = {["default"] = 4.47, ["Fly"] = 41.74, ["Ride"] = 35.44, ["Fly|Ride"] = 118.13, ["Neon"] = 24.94, ["Neon|Ride"] = 127.1, ["Neon|Fly|Ride"] = 211.83, ["Mega"] = 189, ["Mega|Fly"] = 374.38, ["Mega|Ride"] = 308.16, ["Mega|Fly|Ride"] = 312.38}},
    ["rbxassetid://14782580581"] = {name = "Vampire Dragon", prices = {["default"] = 315.14, ["Fly"] = 462.83, ["Ride"] = 301.88, ["Fly|Ride"] = 352.84, ["Neon|Ride"] = 1766.55, ["Neon|Fly|Ride"] = 1270.9, ["Mega|Fly"] = 4971.75, ["Mega|Fly|Ride"] = 4732.8}},
    ["rbxassetid://88405494856204"] = {name = "Solaris", prices = {["default"] = 59.07, ["Fly"] = 98.48, ["Ride"] = 74.15, ["Fly|Ride"] = 104.87, ["Neon"] = 246.75, ["Neon|Fly"] = 305.72, ["Neon|Ride"] = 264.68, ["Neon|Fly|Ride"] = 302.53, ["Mega|Fly|Ride"] = 1648.59}},
    ["rbxassetid://84468510887759"] = {name = "Orchid Butterfly", prices = {["default"] = 1968.75, ["Ride"] = 2625, ["Fly|Ride"] = 2613.19, ["Neon"] = 15267.2, ["Neon|Fly|Ride"] = 16641.16, ["Mega|Fly|Ride"] = 56477.72}},
    ["rbxassetid://11109286837"] = {name = "Lava Wolf", prices = {["default"] = 28.88, ["Fly"] = 226.66, ["Ride"] = 45.55, ["Fly|Ride"] = 84.74, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 236.02, ["Mega"] = 1906.11, ["Mega|Ride"] = 1906.11, ["Mega|Fly|Ride"] = 1236.86}},
    ["rbxassetid://12403863809"] = {name = "Albino Gorilla", prices = {["default"] = 52.5, ["Ride"] = 141.92, ["Fly|Ride"] = 78.39, ["Neon"] = 656.25, ["Neon|Ride"] = 565.57, ["Neon|Fly|Ride"] = 525, ["Mega"] = 6353.68, ["Mega|Ride"] = 2824.22, ["Mega|Fly|Ride"] = 2965.06}},
    ["rbxassetid://6060988121"] = {name = "Snow Owl", prices = {["default"] = 26.25, ["Fly"] = 38.06, ["Ride"] = 39.38, ["Fly|Ride"] = 85.32, ["Neon"] = 170.63, ["Neon|Fly"] = 183.21, ["Neon|Ride"] = 125.99, ["Neon|Fly|Ride"] = 192.02, ["Mega"] = 2598.75, ["Mega|Ride"] = 731.57, ["Mega|Fly|Ride"] = 588}},
    ["rbxassetid://112630556645658"] = {name = "Moon Egg", prices = {["default"] = 7.87}},
    ["rbxassetid://10357473556"] = {name = "Golden Chow-Chow", prices = {["default"] = 47.25, ["Ride"] = 78.75, ["Fly|Ride"] = 130.29, ["Neon|Ride"] = 423.65, ["Neon|Fly|Ride"] = 366.41, ["Mega|Fly|Ride"] = 1647.73}},
    ["rbxassetid://5721843384"] = {name = "Fossil Egg", prices = {["default"] = 37.68}},
    ["rbxassetid://92775688228060"] = {name = "Papa Moose", prices = {["default"] = 249.45, ["Ride"] = 271.35, ["Fly|Ride"] = 341.24, ["Neon"] = 1363.05, ["Neon|Ride"] = 1257.14, ["Neon|Fly|Ride"] = 918.75, ["Mega|Fly|Ride"] = 5775}},
    ["rbxassetid://12479991588"] = {name = "Frost Unicorn", prices = {["default"] = 485.63, ["Ride"] = 471.19, ["Fly|Ride"] = 550.71, ["Neon|Ride"] = 1985.42, ["Neon|Fly|Ride"] = 1443.75, ["Mega"] = 11295.78, ["Mega|Fly|Ride"] = 7368.15}},
    ["rbxassetid://9661880325"] = {name = "Zodiac Minion Egg", prices = {["default"] = 4.59}},
    ["rbxassetid://7126719832"] = {name = "Phoenix", prices = {["default"] = 24.9, ["Fly"] = 52.68, ["Ride"] = 48.56, ["Fly|Ride"] = 69.91, ["Neon"] = 211.83, ["Neon|Fly"] = 305.72, ["Neon|Ride"] = 159, ["Neon|Fly|Ride"] = 192.94, ["Mega|Ride"] = 833.4, ["Mega|Fly|Ride"] = 721.87}},
    ["rbxassetid://119386690822810"] = {name = "Royal Fairytale Egg", prices = {["default"] = 12.32}},
    ["rbxassetid://4440866299"] = {name = "Crow", prices = {["default"] = 6174.32, ["Fly"] = 5250, ["Fly|Ride"] = 5138.44, ["Neon|Fly|Ride"] = 10500, ["Mega|Fly|Ride"] = 39993.91}},
    ["rbxassetid://4797806531"] = {name = "Diamond Unicorn", prices = {["default"] = 11.7, ["Fly"] = 36.03, ["Ride"] = 21, ["Fly|Ride"] = 57.7, ["Neon"] = 281.73, ["Neon|Ride"] = 442.32, ["Neon|Fly|Ride"] = 230.35, ["Mega"] = 607.92, ["Mega|Ride"] = 1514.63, ["Mega|Fly|Ride"] = 1182.77}},
    ["rbxassetid://88817325500927"] = {name = "Kraken", prices = {["default"] = 13.11, ["Fly"] = 84.74, ["Ride"] = 27.57, ["Fly|Ride"] = 113.37, ["Neon"] = 121.82, ["Neon|Ride"] = 437.07, ["Neon|Fly|Ride"] = 141.92, ["Mega"] = 847.17, ["Mega|Ride"] = 423.59, ["Mega|Fly|Ride"] = 465.95}},
    ["rbxassetid://9490243442"] = {name = "Diamond King Penguin", prices = {["default"] = 103.69, ["Fly"] = 131.25, ["Ride"] = 119.44, ["Fly|Ride"] = 118.13, ["Neon|Ride"] = 520.02, ["Neon|Fly|Ride"] = 579.33}},
    ["rbxassetid://107787284008278"] = {name = "Primal Kaijunior", prices = {["default"] = 11.47, ["Ride"] = 24.94, ["Fly|Ride"] = 141.92, ["Neon"] = 41.32, ["Neon|Ride"] = 305.72, ["Neon|Fly|Ride"] = 305.72, ["Mega"] = 459.38, ["Mega|Fly"] = 593.02, ["Mega|Ride"] = 542.07, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://4506837037"] = {name = "Arctic Reindeer", prices = {["default"] = 2099.98, ["Fly"] = 2471.44, ["Ride"] = 1693.13, ["Fly|Ride"] = 1837.5, ["Neon|Fly|Ride"] = 3150, ["Mega|Fly|Ride"] = 10500}},
    ["rbxassetid://4184878149"] = {name = "Bat Dragon", prices = {["default"] = 32474.65, ["Fly"] = 56484.62, ["Ride"] = 30187.5, ["Fly|Ride"] = 28875, ["Neon|Ride"] = 65625, ["Neon|Fly|Ride"] = 62998.95, ["Mega"] = 210000, ["Mega|Fly|Ride"] = 213704.17}},
    ["rbxassetid://118641789458122"] = {name = "Gilded Snake", prices = {["default"] = 17.07, ["Ride"] = 57.21, ["Fly|Ride"] = 91.88, ["Neon"] = 281.73, ["Neon|Ride"] = 183.75, ["Neon|Fly|Ride"] = 283.5, ["Mega"] = 1470, ["Mega|Ride"] = 741.57, ["Mega|Fly|Ride"] = 989.07}},
    ["rbxassetid://71844856693163"] = {name = "Purrowl", prices = {["default"] = 2.1, ["Fly"] = 92.15, ["Ride"] = 30.19, ["Fly|Ride"] = 105.92, ["Neon"] = 13.53, ["Neon|Fly"] = 129.23, ["Neon|Ride"] = 40.69, ["Neon|Fly|Ride"] = 141.92, ["Mega"] = 118.13, ["Mega|Ride"] = 168, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://7195311687"] = {name = "Mythic Egg", prices = {["default"] = 23.63}},
    ["rbxassetid://102330087609546"] = {name = "Fire Mare", prices = {["default"] = 3.92, ["Ride"] = 48.74, ["Fly|Ride"] = 105, ["Neon"] = 34.13, ["Neon|Ride"] = 61.45, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 254.18, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 286.13, ["Mega|Fly|Ride"] = 358.53}},
    ["rbxassetid://16659215347"] = {name = "Candyfloss Chick", prices = {["default"] = 918.75, ["Ride"] = 955.5, ["Fly|Ride"] = 984.38, ["Neon|Fly|Ride"] = 2625}},
    ["rbxassetid://9281950769"] = {name = "Sugar Glider", prices = {["default"] = 1412.65, ["Ride"] = 1168.13, ["Fly|Ride"] = 1279.69, ["Neon|Fly|Ride"] = 3801.56, ["Mega|Ride"] = 16639.14, ["Mega|Fly|Ride"] = 15318.19}},
    ["rbxassetid://15485137935"] = {name = "Fleur De Ice", prices = {["default"] = 11.82, ["Fly"] = 45.54, ["Ride"] = 27.96, ["Fly|Ride"] = 78.75, ["Neon"] = 84, ["Neon|Ride"] = 99.56, ["Neon|Fly|Ride"] = 173.57, ["Mega"] = 580.13, ["Mega|Ride"] = 459.37, ["Mega|Fly|Ride"] = 722.4}},
    ["rbxassetid://6498256269"] = {name = "Ocean Egg", prices = {["default"] = 30.18}},
    ["rbxassetid://8704877940"] = {name = "Lavender Dragon", prices = {["default"] = 60.29, ["Fly"] = 99.56, ["Ride"] = 69.92, ["Fly|Ride"] = 107.56, ["Neon|Ride"] = 301.88, ["Neon|Fly|Ride"] = 413.06, ["Mega"] = 1694.33, ["Mega|Fly|Ride"] = 1462.13}},
    ["rbxassetid://13685038182"] = {name = "Leviathan", prices = {["default"] = 59.96, ["Ride"] = 137.41, ["Fly|Ride"] = 195.57, ["Neon"] = 450.19, ["Neon|Ride"] = 422.52, ["Neon|Fly|Ride"] = 634.32, ["Mega|Fly|Ride"] = 2231.25}},
    ["rbxassetid://4797806358"] = {name = "Diamond Dragon", prices = {["default"] = 2.1, ["Fly"] = 30.73, ["Ride"] = 18.27, ["Fly|Ride"] = 45.94, ["Neon"] = 31.49, ["Neon|Fly"] = 141.92, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 346.5, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 580.46}},
    ["rbxassetid://5862774327"] = {name = "Cerberus", prices = {["default"] = 60.36, ["Fly"] = 76.11, ["Ride"] = 62.98, ["Fly|Ride"] = 136.6, ["Neon"] = 404.58, ["Neon|Ride"] = 315.51, ["Neon|Fly|Ride"] = 318.94, ["Mega|Fly|Ride"] = 1194.51}},
    ["rbxassetid://74012786571707"] = {name = "Three Blind Mice", prices = {["default"] = 2.1, ["Ride"] = 33.26, ["Fly|Ride"] = 108.94, ["Neon"] = 30.19, ["Neon|Ride"] = 141.92, ["Neon|Fly|Ride"] = 565.57, ["Mega|Fly"] = 418.3, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 494.54}},
    ["rbxassetid://15931348363"] = {name = "Criosphinx", prices = {["default"] = 10.5, ["Fly"] = 87.91, ["Ride"] = 28.48, ["Fly|Ride"] = 95.82, ["Neon"] = 52.5, ["Neon|Ride"] = 103.69, ["Neon|Fly|Ride"] = 240.42, ["Mega"] = 487.13, ["Mega|Fly|Ride"] = 451.13}},
    ["rbxassetid://118278167134251"] = {name = "Influencer Gibbon", prices = {["default"] = 22.32, ["Ride"] = 42.37, ["Fly|Ride"] = 213.94, ["Neon"] = 131.25, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 629.03, ["Mega|Ride"] = 558.08, ["Mega|Fly|Ride"] = 669.26}},
    ["rbxassetid://17059982206"] = {name = "Dimorphodon", prices = {["default"] = 14.43, ["Fly"] = 189.05, ["Ride"] = 27.57, ["Fly|Ride"] = 74.82, ["Neon"] = 127.1, ["Neon|Ride"] = 123.38, ["Neon|Fly|Ride"] = 183.75, ["Mega|Fly|Ride"] = 501.96}},
    ["rbxassetid://119212313534429"] = {name = "Giant Panda", prices = {["default"] = 6716.8, ["Ride"] = 6755.4, ["Fly|Ride"] = 5101.69, ["Neon"] = 35303.16, ["Neon|Fly|Ride"] = 25953.29}},
    ["rbxassetid://6060998707"] = {name = "Frost Fury", prices = {["default"] = 210, ["Fly"] = 249.38, ["Ride"] = 216.29, ["Fly|Ride"] = 309.75, ["Neon"] = 656.25, ["Neon|Fly|Ride"] = 523.67, ["Mega|Fly|Ride"] = 2052.25}},
    ["rbxassetid://88882779021298"] = {name = "Kitty Bat", prices = {["default"] = 18.38, ["Fly"] = 57.75, ["Ride"] = 42.38, ["Fly|Ride"] = 111.95, ["Neon"] = 56.44, ["Neon|Fly"] = 146.57, ["Neon|Ride"] = 81.38, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 282.19, ["Mega|Fly"] = 455.44, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://16441372760"] = {name = "Diamond Mahi Mahi", prices = {["default"] = 2.1, ["Ride"] = 25.72, ["Fly|Ride"] = 60.36, ["Neon"] = 18.38, ["Neon|Fly"] = 153.45, ["Neon|Ride"] = 183.21}},
    ["rbxassetid://3199974169"] = {name = "Royal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://84714602656867"] = {name = "Slimingo", prices = {["default"] = 22.32, ["Fly"] = 120.73, ["Ride"] = 57.18, ["Fly|Ride"] = 132.48, ["Neon"] = 105, ["Neon|Fly"] = 305.72, ["Neon|Ride"] = 115.5, ["Neon|Fly|Ride"] = 255.61, ["Mega"] = 565.49, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://3409443710"] = {name = "Giraffe", prices = {["default"] = 16181.21, ["Ride"] = 16406.25, ["Fly|Ride"] = 12598.69, ["Neon|Fly|Ride"] = 23625, ["Mega|Fly|Ride"] = 131250}},
    ["rbxassetid://121215031043780"] = {name = "Velocirooster", prices = {["default"] = 59.06, ["Ride"] = 94.5, ["Fly|Ride"] = 210, ["Neon"] = 520.02, ["Neon|Ride"] = 358, ["Neon|Fly|Ride"] = 4083.19, ["Mega"] = 2259.79, ["Mega|Fly|Ride"] = 2091.43}},
    ["rbxassetid://5067925034"] = {name = "Ninja Monkey", prices = {["default"] = 48.57, ["Fly"] = 100.09, ["Ride"] = 65.63, ["Fly|Ride"] = 103.68, ["Neon|Fly"] = 458, ["Neon|Fly|Ride"] = 357, ["Mega|Fly|Ride"] = 1858.5}},
    ["rbxassetid://10618035564"] = {name = "Baku", prices = {["default"] = 7.86, ["Ride"] = 22.92, ["Fly|Ride"] = 54.63, ["Neon"] = 63.56, ["Neon|Ride"] = 67.57, ["Neon|Fly|Ride"] = 153.45, ["Mega"] = 439.37, ["Mega|Ride"] = 341.25, ["Mega|Fly|Ride"] = 390.96}},
    ["rbxassetid://13665641282"] = {name = "Shark Puppy", prices = {["default"] = 524.99, ["Ride"] = 517.13, ["Fly|Ride"] = 656.25, ["Neon"] = 1640.63, ["Neon|Ride"] = 1404.37, ["Neon|Fly|Ride"] = 1412.82, ["Mega|Ride"] = 4724.98, ["Mega|Fly|Ride"] = 5603.95}},
    ["rbxassetid://119447343321908"] = {name = "Tealwood Monster", prices = {["default"] = 3.56, ["Ride"] = 33.22, ["Fly|Ride"] = 74.15, ["Neon"] = 23.31, ["Neon|Ride"] = 92.15, ["Neon|Fly|Ride"] = 282.79, ["Mega"] = 131.67, ["Mega|Ride"] = 152.25, ["Mega|Fly|Ride"] = 257.25}},
    ["rbxassetid://85568505745239"] = {name = "Latte Kitsune", prices = {["default"] = 90.57, ["Fly"] = 131.25, ["Ride"] = 131.94, ["Fly|Ride"] = 169.47, ["Neon"] = 380.63, ["Neon|Ride"] = 354.54, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 2259.79, ["Mega|Fly|Ride"] = 1732.5}},
    ["rbxassetid://3181727727"] = {name = "Griffin", prices = {["default"] = 11.46, ["Fly"] = 18.23, ["Ride"] = 20.34, ["Fly|Ride"] = 36.38, ["Neon|Ride"] = 101.68, ["Neon|Fly|Ride"] = 113.33, ["Mega"] = 2541.49, ["Mega|Fly|Ride"] = 530.55}},
    ["rbxassetid://4822753215"] = {name = "Golden Egg", prices = {["default"] = 9.18}},
    ["rbxassetid://116463571924920"] = {name = "Prismatic Butterfly", prices = {["default"] = 56.02, ["Fly"] = 169.47, ["Ride"] = 65.63, ["Fly|Ride"] = 282.79, ["Neon"] = 222.14, ["Neon|Fly"] = 1694.53, ["Neon|Ride"] = 330.28, ["Neon|Fly|Ride"] = 3081.75, ["Mega"] = 1412.65, ["Mega|Ride"] = 4083.19, ["Mega|Fly|Ride"] = 1312.04}},
    ["rbxassetid://8596153183"] = {name = "Chameleon", prices = {["default"] = 12.85, ["Fly"] = 105.92, ["Ride"] = 28.29, ["Fly|Ride"] = 72.19, ["Neon"] = 104.87, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 139.71, ["Neon|Fly|Ride"] = 239.12, ["Mega|Ride"] = 446.12, ["Mega|Fly|Ride"] = 769.86}},
    ["rbxassetid://110774856122162"] = {name = "Gemstone Egg", prices = {["default"] = 13.9}},
    ["rbxassetid://14892649590"] = {name = "Dire Stag", prices = {["default"] = 15.75, ["Fly"] = 209.99, ["Ride"] = 52.18, ["Fly|Ride"] = 99.57, ["Neon"] = 420.21, ["Neon|Ride"] = 268.99, ["Neon|Fly|Ride"] = 633.34, ["Mega|Fly|Ride"] = 706.34}},
    ["rbxassetid://106744890070136"] = {name = "Oakee Wizard", prices = {["default"] = 3.91, ["Neon"] = 17.07, ["Neon|Ride"] = 141.92, ["Neon|Fly|Ride"] = 321.57, ["Mega"] = 107.63, ["Mega|Fly|Ride"] = 416.73}},
    ["rbxassetid://9938967576"] = {name = "Chocolate Chow-Chow", prices = {["default"] = 10.5, ["Ride"] = 28.88, ["Fly|Ride"] = 85.32, ["Neon"] = 106.74, ["Neon|Ride"] = 104.87, ["Neon|Fly|Ride"] = 148.26, ["Mega"] = 566.71, ["Mega|Fly|Ride"] = 619.5}},
    ["rbxassetid://9174893483"] = {name = "Mechapup", prices = {["default"] = 351.48, ["Fly"] = 423.65, ["Ride"] = 341.25, ["Fly|Ride"] = 420.58, ["Neon"] = 2824.56, ["Neon|Fly|Ride"] = 1821.75, ["Mega|Fly|Ride"] = 5789.26}},
    ["rbxassetid://15292843858"] = {name = "Mecha Meow", prices = {["default"] = 32.82, ["Ride"] = 52.5, ["Fly|Ride"] = 137.82, ["Neon"] = 153.46, ["Neon|Ride"] = 147, ["Neon|Fly|Ride"] = 193.82, ["Mega"] = 763.62, ["Mega|Ride"] = 433.13, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://15931200262"] = {name = "Cactus Friend", prices = {["default"] = 42.39, ["Fly"] = 91.88, ["Ride"] = 60.38, ["Fly|Ride"] = 140.44, ["Neon"] = 847.28, ["Neon|Ride"] = 249.38, ["Neon|Fly|Ride"] = 276.54, ["Mega"] = 998.82, ["Mega|Fly|Ride"] = 1161.57}},
    ["rbxassetid://127221459636244"] = {name = "Strawberry Shortcake Ducky", prices = {["default"] = 15.75, ["Fly"] = 105.92, ["Ride"] = 42, ["Fly|Ride"] = 70.97, ["Neon"] = 69.57, ["Neon|Fly"] = 190.32, ["Neon|Ride"] = 163.42, ["Neon|Fly|Ride"] = 257.64, ["Mega"] = 229.38, ["Mega|Ride"] = 325.5, ["Mega|Fly|Ride"] = 504.58}},
    ["rbxassetid://4470748644"] = {name = "Frost Dragon", prices = {["default"] = 11287.5, ["Fly"] = 11830.81, ["Ride"] = 9993.38, ["Fly|Ride"] = 8989.32, ["Neon|Fly|Ride"] = 14829.94, ["Mega|Fly|Ride"] = 41998.95}},
    ["rbxassetid://15365667976"] = {name = "Chocolate Chip Bat Dragon", prices = {["default"] = 1443.75, ["Fly"] = 1812.09, ["Ride"] = 1312.5, ["Fly|Ride"] = 1368.93, ["Neon"] = 4068.75, ["Neon|Fly|Ride"] = 3018.75, ["Mega|Fly|Ride"] = 12468.75}},
    ["rbxassetid://16898343164"] = {name = "Pirate Ghost Capuchin Monkey", prices = {["default"] = 333.38, ["Ride"] = 320.25, ["Fly|Ride"] = 419.98, ["Neon"] = 1694.53, ["Neon|Ride"] = 1210.13, ["Neon|Fly|Ride"] = 2259.79, ["Mega"] = 14437.5, ["Mega|Fly|Ride"] = 6353.68}},
    ["rbxassetid://6404812772"] = {name = "Golden Ladybug", prices = {["default"] = 12.85, ["Fly"] = 19.69, ["Ride"] = 23.31, ["Fly|Ride"] = 44.6, ["Neon"] = 122.88, ["Neon|Fly"] = 83.68, ["Neon|Ride"] = 84.74, ["Neon|Fly|Ride"] = 139.81, ["Mega|Ride"] = 562.32, ["Mega|Fly|Ride"] = 504.89}},
    ["rbxassetid://95029455226760"] = {name = "Easter Bunny", prices = {["default"] = 3.93, ["Fly"] = 78.75, ["Ride"] = 57.27, ["Neon"] = 18.38, ["Neon|Ride"] = 78.75, ["Mega"] = 131.25, ["Mega|Fly"] = 211.8, ["Mega|Ride"] = 164.26, ["Mega|Fly|Ride"] = 341.76}},
    ["rbxassetid://5307473113"] = {name = "Kitsune", prices = {["default"] = 32.69, ["Fly"] = 42.68, ["Ride"] = 34.12, ["Fly|Ride"] = 98.44, ["Neon|Ride"] = 129.94, ["Neon|Fly|Ride"] = 132.57, ["Mega|Fly|Ride"] = 564.38}},
    ["rbxassetid://4797806780"] = {name = "Golden Dragon", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 17.42, ["Fly|Ride"] = 33.71, ["Neon"] = 17.07, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 52.68, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 472.5, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://135649428081307"] = {name = "Sakura Spirit", prices = {["default"] = 265.58, ["Fly"] = 262.5, ["Ride"] = 267.75, ["Fly|Ride"] = 325.5, ["Neon"] = 1130.05, ["Neon|Fly"] = 1172.4, ["Neon|Ride"] = 989.19, ["Neon|Fly|Ride"] = 853.13, ["Mega|Fly|Ride"] = 5200.49}},
    ["rbxassetid://11109110190"] = {name = "White Amazon", prices = {["default"] = 19.21, ["Fly"] = 38.94, ["Ride"] = 36.75, ["Fly|Ride"] = 78.75, ["Neon"] = 109.1, ["Neon|Ride"] = 113.33, ["Neon|Fly|Ride"] = 157.5, ["Mega|Ride"] = 614.25, ["Mega|Fly|Ride"] = 616.51}},
    ["rbxassetid://9475753542"] = {name = "Golden Albatross", prices = {["default"] = 5.71, ["Fly"] = 19.07, ["Ride"] = 20.14, ["Fly|Ride"] = 45.94, ["Neon"] = 68.72, ["Neon|Fly"] = 113.7, ["Neon|Ride"] = 72.02, ["Neon|Fly|Ride"] = 211.8, ["Mega"] = 1575, ["Mega|Ride"] = 565.49, ["Mega|Fly|Ride"] = 409.5}},
    ["rbxassetid://12778628831"] = {name = "Emperor Gorilla", prices = {["default"] = 381.23, ["Fly"] = 525, ["Ride"] = 456.74, ["Fly|Ride"] = 641.21, ["Mega|Fly|Ride"] = 6400.94}},
    ["rbxassetid://13672542902"] = {name = "Hot Doggo", prices = {["default"] = 1618.82, ["Ride"] = 1447.52, ["Fly|Ride"] = 1710.61, ["Neon"] = 6107.35, ["Neon|Fly|Ride"] = 4579.94, ["Mega|Ride"] = 14825.23, ["Mega|Fly|Ride"] = 19626.47}},
    ["rbxassetid://8070897995"] = {name = "Ice Golem", prices = {["default"] = 52.48, ["Fly"] = 66.47, ["Ride"] = 52.5, ["Fly|Ride"] = 76.74, ["Neon"] = 282.79, ["Neon|Ride"] = 305.72, ["Neon|Fly|Ride"] = 290.83, ["Mega|Fly|Ride"] = 987}},
    ["rbxassetid://128225904426926"] = {name = "Rose Dragon", prices = {["default"] = 157.2, ["Fly"] = 223.13, ["Ride"] = 170.63, ["Fly|Ride"] = 223.13, ["Neon"] = 604.57, ["Neon|Ride"] = 577.5, ["Neon|Fly|Ride"] = 652.32, ["Mega|Ride"] = 2965.06, ["Mega|Fly|Ride"] = 2599.72}},
    ["rbxassetid://13883274830"] = {name = "Pirate Hermit Crab", prices = {["default"] = 38.07, ["Ride"] = 45.36, ["Fly|Ride"] = 144.38, ["Neon"] = 396.1, ["Neon|Fly"] = 423.65, ["Neon|Ride"] = 6496.38, ["Neon|Fly|Ride"] = 286.26, ["Mega"] = 826.88, ["Mega|Ride"] = 741.28, ["Mega|Fly|Ride"] = 1024.65}},
    ["rbxassetid://95213400890066"] = {name = "Diamond Hummingbird", prices = {["default"] = 143.07, ["Ride"] = 224.55, ["Fly|Ride"] = 305.72, ["Neon"] = 706.42, ["Neon|Fly|Ride"] = 1694.53}},
    ["rbxassetid://10453528102"] = {name = "Diamond Butterfly", prices = {["default"] = 1443.75, ["Ride"] = 1756.41, ["Fly|Ride"] = 1270.75, ["Neon|Fly|Ride"] = 7327.89, ["Mega|Fly|Ride"] = 31018.6}},
    ["rbxassetid://12778628650"] = {name = "Astronaut Gorilla", prices = {["default"] = 42.79, ["Ride"] = 39.35, ["Fly|Ride"] = 183.75, ["Neon"] = 212.55, ["Neon|Fly|Ride"] = 688.42, ["Mega|Ride"] = 2329.69, ["Mega|Fly|Ride"] = 1221.56}},
    ["rbxassetid://4708551306"] = {name = "Kangaroo", prices = {["default"] = 717.94, ["Fly"] = 787.5, ["Ride"] = 721.88, ["Fly|Ride"] = 721.35, ["Neon|Fly|Ride"] = 1350.54, ["Mega|Fly|Ride"] = 3937.5}},
    ["rbxassetid://9542440966"] = {name = "Capricorn", prices = {["default"] = 35.76, ["Fly"] = 56.91, ["Ride"] = 47.92, ["Fly|Ride"] = 84, ["Neon|Ride"] = 513.45, ["Neon|Fly|Ride"] = 254.19, ["Mega|Fly|Ride"] = 830.23}},
    ["rbxassetid://9678195673"] = {name = "Ancient Dragon", prices = {["default"] = 2.1, ["Fly"] = 23.63, ["Ride"] = 20.14, ["Fly|Ride"] = 43.22, ["Neon"] = 17.07, ["Neon|Fly"] = 107.65, ["Neon|Ride"] = 45.81, ["Neon|Fly|Ride"] = 82.11, ["Mega"] = 127.09, ["Mega|Ride"] = 153.56, ["Mega|Fly|Ride"] = 246.75}},
    ["rbxassetid://132388343771587"] = {name = "Kelp Captain", prices = {["default"] = 26.25, ["Ride"] = 76.71, ["Fly|Ride"] = 244.13, ["Neon"] = 847.28, ["Neon|Ride"] = 305.72, ["Neon|Fly|Ride"] = 634.4, ["Mega"] = 1373.84}},
    ["rbxassetid://15148532648"] = {name = "Werewolf", prices = {["default"] = 393.75, ["Fly"] = 480.78, ["Ride"] = 414.75, ["Fly|Ride"] = 459.65, ["Neon|Ride"] = 1640.63, ["Neon|Fly|Ride"] = 1522.5, ["Mega|Fly|Ride"] = 6106.61}},
    ["rbxassetid://86323568215409"] = {name = "Tortoiseshell Guinea Pig", prices = {["default"] = 463.13, ["Ride"] = 426.79, ["Fly|Ride"] = 525, ["Neon|Fly|Ride"] = 2118.16, ["Mega|Fly|Ride"] = 7406.27}},
    ["rbxassetid://5973019152"] = {name = "Robo Dog", prices = {["default"] = 15.74, ["Fly"] = 17.2, ["Ride"] = 20.79, ["Fly|Ride"] = 40.69, ["Neon|Ride"] = 96.5, ["Neon|Fly|Ride"] = 104.55, ["Mega|Fly|Ride"] = 493.48}},
    ["rbxassetid://7734928470"] = {name = "Halloween Golden Mummy Cat", prices = {["default"] = 7.88, ["Ride"] = 22.31, ["Fly|Ride"] = 57.75, ["Neon"] = 63.56, ["Neon|Ride"] = 85.31, ["Neon|Fly|Ride"] = 124.92, ["Mega"] = 677.75, ["Mega|Ride"] = 3304.88, ["Mega|Fly|Ride"] = 611.37}},
    ["rbxassetid://137429532189183"] = {name = "Fire Stallion", prices = {["default"] = 3.4, ["Ride"] = 35.51, ["Fly|Ride"] = 153.45, ["Neon"] = 14.21, ["Neon|Fly"] = 305.72, ["Neon|Ride"] = 52.97, ["Neon|Fly|Ride"] = 124.69, ["Mega"] = 107.63, ["Mega|Ride"] = 182.13, ["Mega|Fly|Ride"] = 254.63}},
    ["rbxassetid://7215324578"] = {name = "Axolotl", prices = {["default"] = 26.25, ["Fly"] = 91.87, ["Ride"] = 50.85, ["Fly|Ride"] = 85.5, ["Neon"] = 315, ["Neon|Ride"] = 182.17, ["Neon|Fly|Ride"] = 211.8, ["Mega|Fly|Ride"] = 745.78}},
    ["rbxassetid://111805565268081"] = {name = "Black Widow", prices = {["default"] = 25.46, ["Ride"] = 105.92, ["Fly|Ride"] = 305.72, ["Neon"] = 282.79, ["Neon|Ride"] = 325.16, ["Neon|Fly|Ride"] = 695.63, ["Mega"] = 1373.84, ["Mega|Ride"] = 1300.4, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://103653773461193"] = {name = "Sunglider", prices = {["default"] = 15.75, ["Fly"] = 39.37, ["Ride"] = 33.37, ["Fly|Ride"] = 65.14, ["Neon"] = 59.54, ["Neon|Fly"] = 92.93, ["Neon|Ride"] = 73.5, ["Neon|Fly|Ride"] = 153.45, ["Mega"] = 467.01, ["Mega|Ride"] = 312.38, ["Mega|Fly|Ride"] = 399.9}},
    ["rbxassetid://6498256069"] = {name = "Shark", prices = {["default"] = 34.2, ["Fly"] = 82.69, ["Ride"] = 53.83, ["Fly|Ride"] = 90.56, ["Neon|Ride"] = 199.24, ["Neon|Fly|Ride"] = 249.93, ["Mega"] = 2100, ["Mega|Fly|Ride"] = 920.01}},
    ["rbxassetid://8663440945"] = {name = "Lunar Gold Tiger", prices = {["default"] = 2.63, ["Fly"] = 47.25, ["Ride"] = 15.75, ["Fly|Ride"] = 30.19, ["Neon"] = 21.19, ["Neon|Ride"] = 45.82, ["Neon|Fly|Ride"] = 100.43, ["Mega"] = 209.69, ["Mega|Ride"] = 268.99, ["Mega|Fly|Ride"] = 312.4}},
    ["rbxassetid://94185217299816"] = {name = "Dracula Parrot", prices = {["default"] = 5.09, ["Ride"] = 28.61, ["Fly|Ride"] = 107.65, ["Neon"] = 18.38, ["Neon|Fly"] = 242.54, ["Neon|Ride"] = 69.19, ["Neon|Fly|Ride"] = 154.64, ["Mega"] = 138.18, ["Mega|Fly"] = 1129.9, ["Mega|Ride"] = 170.14, ["Mega|Fly|Ride"] = 367.46}},
    ["rbxassetid://4621220431"] = {name = "Golden Rat", prices = {["default"] = 38.07, ["Fly"] = 122.54, ["Ride"] = 52.95, ["Fly|Ride"] = 78.75, ["Neon"] = 583.57, ["Neon|Ride"] = 224.62, ["Neon|Fly|Ride"] = 228.38, ["Mega|Fly|Ride"] = 986.95}},
    ["rbxassetid://11506045996"] = {name = "Strawberry Shortcake Bat Dragon", prices = {["default"] = 1575, ["Fly"] = 2048.27, ["Ride"] = 1575, ["Fly|Ride"] = 1575, ["Neon"] = 4764.78, ["Neon|Fly|Ride"] = 4062.18, ["Mega|Fly|Ride"] = 11383.32}},
    ["rbxassetid://11758583912"] = {name = "Winged Tiger", prices = {["default"] = 393.75, ["Fly"] = 508.36, ["Ride"] = 379.32, ["Fly|Ride"] = 420, ["Neon|Ride"] = 2260.08, ["Neon|Fly|Ride"] = 2202.88, ["Mega|Fly|Ride"] = 7612.5}},
    ["rbxassetid://101160794933271"] = {name = "Matcha Cat", prices = {["default"] = 208.69, ["Ride"] = 236.25, ["Fly|Ride"] = 338.63, ["Neon"] = 1587.57, ["Neon|Ride"] = 1050, ["Neon|Fly|Ride"] = 1587.57, ["Mega|Fly|Ride"] = 4234.74}},
    ["rbxassetid://13892790514"] = {name = "Urban Egg", prices = {["default"] = 40.95}},
    ["rbxassetid://13104109574"] = {name = "Spinosaurus", prices = {["default"] = 27.55, ["Ride"] = 48.88, ["Fly|Ride"] = 141.91, ["Neon"] = 273.06, ["Neon|Ride"] = 305.72, ["Neon|Fly|Ride"] = 351.49, ["Mega|Fly|Ride"] = 1231.12}},
    ["rbxassetid://4115248712"] = {name = "Shadow Dragon", prices = {["default"] = 31768.32, ["Fly"] = 21464.25, ["Ride"] = 25953.32, ["Fly|Ride"] = 16800, ["Neon|Fly|Ride"] = 35043.75, ["Mega|Fly|Ride"] = 108055.5}},
    ["rbxassetid://71457697470071"] = {name = "Arctic Dusk Dragon", prices = {["default"] = 141.75, ["Fly"] = 204.9, ["Ride"] = 157.5, ["Fly|Ride"] = 233.63, ["Neon"] = 633.34, ["Neon|Fly"] = 1078.59, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 524.99, ["Mega"] = 6353.68, ["Mega|Ride"] = 6411.14, ["Mega|Fly|Ride"] = 2117.91}},
    ["rbxassetid://8566683457"] = {name = "Giant Gold Scarab", prices = {["default"] = 168, ["Ride"] = 296.56, ["Neon|Fly|Ride"] = 1679.7, ["Mega|Fly|Ride"] = 4549.61}},
    ["rbxassetid://16116063171"] = {name = "Rainbow Dragon", prices = {["default"] = 104.89, ["Fly"] = 195.57, ["Ride"] = 124.31, ["Fly|Ride"] = 252, ["Neon"] = 2823.51, ["Neon|Ride"] = 515.79, ["Neon|Fly|Ride"] = 472.5, ["Mega"] = 14119.96, ["Mega|Fly|Ride"] = 3104.07}},
    ["rbxassetid://9938967130"] = {name = "Black Chow-Chow", prices = {["default"] = 13.12, ["Fly"] = 70.96, ["Ride"] = 36.75, ["Fly|Ride"] = 105, ["Neon|Fly"] = 85.32, ["Neon|Ride"] = 82.31, ["Neon|Fly|Ride"] = 150.94, ["Mega|Fly|Ride"] = 577.5}},
    ["rbxassetid://116467943923352"] = {name = "Haetae", prices = {["default"] = 3412.5, ["Ride"] = 3150, ["Fly|Ride"] = 3215.63, ["Neon|Ride"] = 14121.7, ["Neon|Fly|Ride"] = 9842.44, ["Mega|Fly|Ride"] = 51956.03}},
    ["rbxassetid://6531232495"] = {name = "Peacock", prices = {["default"] = 25.44, ["Fly"] = 49.88, ["Ride"] = 37.08, ["Fly|Ride"] = 57.75, ["Neon|Ride"] = 150.77, ["Neon|Fly|Ride"] = 185.07, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://12557346746"] = {name = "Naga Dragon", prices = {["default"] = 27.49, ["Ride"] = 39.37, ["Fly|Ride"] = 90.57, ["Neon"] = 118.13, ["Neon|Ride"] = 211.83, ["Neon|Fly|Ride"] = 253.05, ["Mega|Ride"] = 2824.22, ["Mega|Fly|Ride"] = 1129.9}},
    ["rbxassetid://127697654557674"] = {name = "Candicorn", prices = {["default"] = 662.82, ["Fly"] = 656.25, ["Ride"] = 699.57, ["Fly|Ride"] = 962.07, ["Neon"] = 1928.17, ["Neon|Ride"] = 1954, ["Neon|Fly|Ride"] = 1719.38, ["Mega|Ride"] = 7632.68, ["Mega|Fly|Ride"] = 5315.63}},
    ["rbxassetid://4281674580"] = {name = "King Bee", prices = {["default"] = 13.13, ["Fly"] = 24.94, ["Ride"] = 21, ["Fly|Ride"] = 48.57, ["Neon"] = 211.83, ["Neon|Fly"] = 153.45, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 131.25, ["Mega|Fly|Ride"] = 523.95}},
    ["rbxassetid://17822543288"] = {name = "Blue Betta Fish", prices = {["default"] = 14.44, ["Ride"] = 42.38, ["Fly|Ride"] = 91.88, ["Neon|Ride"] = 86.86, ["Neon|Fly|Ride"] = 706.42, ["Mega"] = 565.49}},
    ["rbxassetid://102300026415493"] = {name = "Moose Calf", prices = {["default"] = 65.63, ["Ride"] = 91.88, ["Fly|Ride"] = 249.38, ["Neon"] = 915.99, ["Neon|Ride"] = 560.44, ["Neon|Fly|Ride"] = 460.26, ["Mega|Fly|Ride"] = 2100.96}},
    ["rbxassetid://78419574214060"] = {name = "Christmas Spirit", prices = {["default"] = 11.82, ["Fly"] = 45.93, ["Ride"] = 32.69, ["Fly|Ride"] = 91.87, ["Neon"] = 26.25, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 164.07, ["Mega|Fly"] = 565.49, ["Mega|Ride"] = 187.69, ["Mega|Fly|Ride"] = 345.23}},
    ["rbxassetid://130642623661179"] = {name = "Cryptid", prices = {["default"] = 3675, ["Ride"] = 3543.75, ["Fly|Ride"] = 3885, ["Neon"] = 10229.27, ["Neon|Ride"] = 10229.27, ["Neon|Fly|Ride"] = 7848.75, ["Mega"] = 63536.63, ["Mega|Fly|Ride"] = 25200}},
    ["rbxassetid://101130894252942"] = {name = "Peach Owl", prices = {["default"] = 36.21, ["Fly"] = 89.25, ["Ride"] = 57.75, ["Fly|Ride"] = 65.63, ["Neon"] = 196.88, ["Neon|Ride"] = 228.4, ["Neon|Fly|Ride"] = 337.78, ["Mega|Fly|Ride"] = 989.07}},
    ["rbxassetid://4440866649"] = {name = "Owl", prices = {["default"] = 7192.5, ["Ride"] = 6457.5, ["Fly|Ride"] = 6496.88, ["Neon|Fly|Ride"] = 14698.68, ["Mega|Fly|Ride"] = 50728.13}},
    ["rbxassetid://6836687169"] = {name = "Golden Griffin", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 17, ["Fly|Ride"] = 36.75, ["Neon"] = 14.44, ["Neon|Fly"] = 114.19, ["Neon|Ride"] = 48.74, ["Neon|Fly|Ride"] = 93.19, ["Mega"] = 262.5, ["Mega|Fly|Ride"] = 439.48}},
    ["rbxassetid://76198828333546"] = {name = "Hippogriff", prices = {["default"] = 11.82, ["Fly"] = 26.25, ["Ride"] = 23.63, ["Fly|Ride"] = 47.25, ["Neon"] = 106.32, ["Neon|Fly"] = 282.79, ["Neon|Ride"] = 104.99, ["Neon|Fly|Ride"] = 153.57, ["Mega|Fly"] = 354.38, ["Mega|Ride"] = 1201.61, ["Mega|Fly|Ride"] = 624.75}},
    ["rbxassetid://112567270488274"] = {name = "Crystal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://10695038557"] = {name = "Maneki-Neko", prices = {["default"] = 7.88, ["Ride"] = 28.62, ["Fly|Ride"] = 196.88, ["Neon"] = 96.39, ["Neon|Ride"] = 111.56, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 1050, ["Mega|Ride"] = 610.32, ["Mega|Fly|Ride"] = 782.58}},
    ["rbxassetid://16911441596"] = {name = "Royal Capuchin Monkey", prices = {["default"] = 26.25, ["Fly"] = 112.27, ["Ride"] = 39.38, ["Fly|Ride"] = 99.75, ["Neon"] = 196.88, ["Neon|Ride"] = 211.74, ["Neon|Fly|Ride"] = 264.78, ["Mega"] = 2047.5, ["Mega|Fly|Ride"] = 1097.09}},
    ["rbxassetid://6963387165"] = {name = "Cobra", prices = {["default"] = 7.88, ["Fly"] = 28.62, ["Ride"] = 17.07, ["Fly|Ride"] = 37.07, ["Neon"] = 85.39, ["Neon|Ride"] = 141.92, ["Neon|Fly|Ride"] = 151.2, ["Mega"] = 1130.97, ["Mega|Fly|Ride"] = 633.26}},
    ["rbxassetid://3409444171"] = {name = "Safari Egg", prices = {["default"] = 8888.24}},
    ["rbxassetid://3743740864"] = {name = "Jungle Egg", prices = {["default"] = 4153.2}},
    ["rbxassetid://10321884333"] = {name = "Japan Egg", prices = {["default"] = 12.89}},
    ["rbxassetid://11109117895"] = {name = "Diamond Amazon", prices = {["default"] = 262.5, ["Fly"] = 305.72, ["Ride"] = 210, ["Fly|Ride"] = 288.75, ["Neon|Fly|Ride"] = 1694.53}},
    ["rbxassetid://102144672439627"] = {name = "Berry Cool Cube", prices = {["default"] = 19.06, ["Fly"] = 131.34, ["Ride"] = 35.51, ["Fly|Ride"] = 305.72, ["Neon"] = 65.63, ["Neon|Ride"] = 103.89, ["Neon|Fly|Ride"] = 227.22, ["Mega"] = 393.75, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 621.62}},
    ["rbxassetid://17183502626"] = {name = "Garden Egg", prices = {["default"] = 11.53}},
    ["rbxassetid://16722909609"] = {name = "Striped Eggy", prices = {["default"] = 6.55, ["Ride"] = 26.24, ["Neon"] = 57.21, ["Neon|Ride"] = 249.38, ["Mega"] = 1050, ["Mega|Fly"] = 837.64, ["Mega|Ride"] = 762.45, ["Mega|Fly|Ride"] = 777.28}},
    ["rbxassetid://4440866155"] = {name = "Farm Egg", prices = {["default"] = 2554.26}},
    ["rbxassetid://88361277330582"] = {name = "Naughty Mistletroll", prices = {["default"] = 78.75, ["Ride"] = 113.33, ["Fly|Ride"] = 210.77, ["Neon"] = 423.51, ["Neon|Ride"] = 418.35, ["Neon|Fly|Ride"] = 525, ["Mega|Ride"] = 1412.65, ["Mega|Fly|Ride"] = 1211.43}},
    ["rbxassetid://12778919221"] = {name = "Yule Log Dog", prices = {["default"] = 52.5, ["Ride"] = 76.74, ["Fly|Ride"] = 153.45, ["Neon"] = 324.09, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 423.65, ["Mega|Fly|Ride"] = 891.45}},
    ["rbxassetid://13104112588"] = {name = "Owlbear", prices = {["default"] = 129.94, ["Fly"] = 282.79, ["Ride"] = 170.63, ["Fly|Ride"] = 196.88, ["Neon"] = 1270.94, ["Neon|Ride"] = 1069.43, ["Neon|Fly|Ride"] = 737.03, ["Mega"] = 3705.26, ["Mega|Fly|Ride"] = 2690.63}},
    ["rbxassetid://11192035130"] = {name = "Undead Jousting Horse", prices = {["default"] = 866.25, ["Fly"] = 2541.78, ["Ride"] = 846.55, ["Fly|Ride"] = 853.13, ["Neon|Fly|Ride"] = 3281.25, ["Mega|Fly|Ride"] = 21178.88}},
    ["rbxassetid://106575933009346"] = {name = "Fairytale Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://96044273915258"] = {name = "Endangered Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://129993159377616"] = {name = "Peahen", prices = {["default"] = 13.77, ["Fly"] = 145.69, ["Ride"] = 32.82, ["Fly|Ride"] = 84.74, ["Neon"] = 84.09, ["Neon|Ride"] = 109.71, ["Neon|Fly|Ride"] = 211.83, ["Mega"] = 915.89, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://12732812236"] = {name = "Tio De Nadal", prices = {["default"] = 183.75, ["Ride"] = 282.79, ["Fly|Ride"] = 317.73, ["Neon|Ride"] = 2499.42, ["Neon|Fly|Ride"] = 2118.16, ["Mega"] = 14119.97, ["Mega|Fly|Ride"] = 14119.97}},
    ["rbxassetid://13936755787"] = {name = "Wrapped Doll", prices = {["default"] = 32.8}},
    ["rbxassetid://136441478335419"] = {name = "Emberlight", prices = {["default"] = 10.48, ["Ride"] = 36.75, ["Fly|Ride"] = 71, ["Neon"] = 67.8, ["Neon|Ride"] = 114.52, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 327.8, ["Mega|Ride"] = 362.25, ["Mega|Fly|Ride"] = 416.07}},
    ["rbxassetid://17120184484"] = {name = "Rosy Maple Moth", prices = {["default"] = 8.54, ["Fly"] = 343.51, ["Ride"] = 26.25, ["Fly|Ride"] = 55.7, ["Neon"] = 76.74, ["Neon|Ride"] = 80.07, ["Neon|Fly|Ride"] = 108.94, ["Mega"] = 375.52, ["Mega|Ride"] = 525}},
    ["rbxassetid://15932251755"] = {name = "Royal Desert Egg", prices = {["default"] = 61.85}},
    ["rbxassetid://8143039289"] = {name = "Golden Walrus", prices = {["default"] = 17.07, ["Fly"] = 36.03, ["Ride"] = 30.94, ["Fly|Ride"] = 45.93, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 122.54, ["Mega"] = 536.9, ["Mega|Ride"] = 1192.4, ["Mega|Fly|Ride"] = 611.37}},
    ["rbxassetid://12187391973"] = {name = "Firefly", prices = {["default"] = 26.25, ["Fly"] = 57.75, ["Ride"] = 35.44, ["Fly|Ride"] = 69.91, ["Neon"] = 145.69, ["Neon|Fly"] = 238.18, ["Neon|Ride"] = 183.75, ["Neon|Fly|Ride"] = 171.13}},
    ["rbxassetid://3743647944"] = {name = "Parrot", prices = {["default"] = 6562.5, ["Fly"] = 6450.94, ["Ride"] = 5511.18, ["Fly|Ride"] = 5643.75, ["Neon|Ride"] = 14121.7, ["Neon|Fly|Ride"] = 9187.5, ["Mega|Fly|Ride"] = 32668.08}},
    ["rbxassetid://128454622445076"] = {name = "Dimension Drifter", prices = {["default"] = 7.86, ["Fly"] = 42.37, ["Ride"] = 30.87, ["Fly|Ride"] = 80.46, ["Neon"] = 54.04, ["Neon|Fly"] = 135.13, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 276.94, ["Mega"] = 282.76, ["Mega|Ride"] = 312.4, ["Mega|Fly|Ride"] = 430.5}},
    ["rbxassetid://15931761708"] = {name = "Desert Egg", prices = {["default"] = 20.14}},
    ["rbxassetid://17747001377"] = {name = "Majestic Pony", prices = {["default"] = 110.25, ["Fly"] = 141.92, ["Ride"] = 141.75, ["Fly|Ride"] = 269, ["Neon"] = 558.15, ["Neon|Ride"] = 469.88, ["Neon|Fly|Ride"] = 547.32, ["Mega|Fly|Ride"] = 1893.11}},
    ["rbxassetid://94487786469241"] = {name = "Vanilla Penguin", prices = {["default"] = 52.5, ["Fly"] = 99.75, ["Ride"] = 87.12, ["Fly|Ride"] = 185.35, ["Neon"] = 238.87, ["Neon|Ride"] = 305.02, ["Neon|Fly|Ride"] = 316.67, ["Mega|Ride"] = 1053.28, ["Mega|Fly|Ride"] = 1221.56}},
    ["rbxassetid://6498256211"] = {name = "Octopus", prices = {["default"] = 23.63, ["Fly"] = 70.88, ["Ride"] = 27.55, ["Fly|Ride"] = 62.99, ["Neon"] = 153.45, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 157.49, ["Mega"] = 590.63, ["Mega|Ride"] = 688.33, ["Mega|Fly|Ride"] = 565.46}},
    ["rbxassetid://110654583245787"] = {name = "Sea Turtle", prices = {["default"] = 3.94, ["Fly"] = 59.07, ["Ride"] = 19.69, ["Fly|Ride"] = 85.32, ["Neon"] = 20.22, ["Neon|Ride"] = 47.25, ["Neon|Fly|Ride"] = 108.94, ["Mega"] = 242.82, ["Mega|Fly"] = 918.75, ["Mega|Ride"] = 305.42, ["Mega|Fly|Ride"] = 294.67}},
    ["rbxassetid://8596147681"] = {name = "Squid", prices = {["default"] = 10.5, ["Ride"] = 26.25, ["Fly|Ride"] = 52.5, ["Neon"] = 51.18, ["Neon|Ride"] = 84, ["Neon|Fly|Ride"] = 175.23, ["Mega"] = 536.9, ["Mega|Ride"] = 395.79, ["Mega|Fly|Ride"] = 480.78}},
    ["rbxassetid://9226723356"] = {name = "Winged Horse", prices = {["default"] = 25.68, ["Fly"] = 28.87, ["Ride"] = 21.2, ["Fly|Ride"] = 43.32, ["Neon"] = 170.63, ["Neon|Fly"] = 212.63, ["Neon|Ride"] = 141.92, ["Neon|Fly|Ride"] = 127.09, ["Mega"] = 536.9, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://4733386633"] = {name = "Aussie Egg", prices = {["default"] = 288.75}},
    ["rbxassetid://121951206021245"] = {name = "Kiwi Kiwi", prices = {["default"] = 13.52, ["Ride"] = 85.32, ["Neon"] = 118.13, ["Mega"] = 422.63, ["Mega|Ride"] = 565.49, ["Mega|Fly|Ride"] = 1057.9}},
    ["rbxassetid://9602676771"] = {name = "Diamond Albatross", prices = {["default"] = 153.66, ["Fly"] = 148.29, ["Ride"] = 113.33, ["Fly|Ride"] = 163.12}},
    ["rbxassetid://79965389436178"] = {name = "Sushi Penguin", prices = {["default"] = 41.74, ["Ride"] = 75.58, ["Fly|Ride"] = 233.62, ["Neon"] = 223.13, ["Neon|Ride"] = 317.73, ["Neon|Fly|Ride"] = 342.33, ["Mega"] = 720.57, ["Mega|Ride"] = 1061.28, ["Mega|Fly|Ride"] = 1076.25}},
    ["rbxassetid://126930507653265"] = {name = "Grim Dragon", prices = {["default"] = 570.94, ["Fly"] = 634.23, ["Ride"] = 493.5, ["Fly|Ride"] = 590.63, ["Neon"] = 2245.32, ["Neon|Ride"] = 2100, ["Neon|Fly|Ride"] = 1622.99, ["Mega|Fly|Ride"] = 6168.75}},
    ["rbxassetid://87328715505907"] = {name = "Silverback Gorilla", prices = {["default"] = 196.88, ["Ride"] = 196.88, ["Fly|Ride"] = 276.94, ["Neon"] = 918.75, ["Neon|Ride"] = 989.19, ["Neon|Fly|Ride"] = 1366.22, ["Mega"] = 8189.89, ["Mega|Fly|Ride"] = 3657.62}},
    ["rbxassetid://12733311267"] = {name = "Fool Egg", prices = {["default"] = 70.96}},
    ["rbxassetid://139472202653768"] = {name = "Admin Abuse Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://8938702589"] = {name = "Hawk", prices = {["default"] = 7.88, ["Fly"] = 26.23, ["Ride"] = 20.6, ["Fly|Ride"] = 59.07, ["Neon"] = 99.74, ["Neon|Ride"] = 104.87, ["Neon|Fly|Ride"] = 118.13, ["Mega|Ride"] = 317.7, ["Mega|Fly|Ride"] = 469.12}},
    ["rbxassetid://8938703243"] = {name = "Fallow Deer", prices = {["default"] = 529.49, ["Ride"] = 633.34, ["Fly|Ride"] = 673.59, ["Neon|Ride"] = 1373.99, ["Neon|Fly|Ride"] = 3053.68, ["Mega|Fly|Ride"] = 4003.13}},
    ["rbxassetid://4822753124"] = {name = "Diamond Egg", prices = {["default"] = 14.44}},
    ["rbxassetid://114823420678686"] = {name = "Dragonfruit Fox", prices = {["default"] = 91.88, ["Fly"] = 199.24, ["Ride"] = 105, ["Fly|Ride"] = 170.51, ["Neon"] = 511.88, ["Neon|Fly"] = 1413.88, ["Neon|Ride"] = 512.24, ["Neon|Fly|Ride"] = 446.25, ["Mega"] = 1518.57, ["Mega|Fly|Ride"] = 1601.25}},
    ["rbxassetid://102844319137806"] = {name = "Pineapple Owl", prices = {["default"] = 234.05, ["Ride"] = 183.75, ["Fly|Ride"] = 255.29, ["Neon"] = 845.15, ["Neon|Ride"] = 898.11, ["Neon|Fly|Ride"] = 1058.96, ["Mega|Ride"] = 2683.37}},
    ["rbxassetid://82296650763619"] = {name = "Angus Bull", prices = {["default"] = 4.46, ["Fly"] = 61.85, ["Ride"] = 23.67, ["Fly|Ride"] = 68.25, ["Neon"] = 26.24, ["Neon|Ride"] = 28.62, ["Mega"] = 232.78, ["Mega|Ride"] = 211.58, ["Mega|Fly|Ride"] = 269.07}},
    ["rbxassetid://12917347755"] = {name = "Sunrise Duckling", prices = {["default"] = 9.19, ["Fly"] = 45.81, ["Ride"] = 32.82, ["Fly|Ride"] = 78.75, ["Neon"] = 234.07, ["Neon|Ride"] = 113.3, ["Neon|Fly|Ride"] = 127.32}},
    ["rbxassetid://139217275750567"] = {name = "Winter Buck", prices = {["default"] = 11.81, ["Ride"] = 26.25, ["Fly|Ride"] = 78.75, ["Neon"] = 56.44, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 262.63, ["Mega|Ride"] = 325.5, ["Mega|Fly|Ride"] = 779.4}},
    ["rbxassetid://114331718573822"] = {name = "Mochi Meow", prices = {["default"] = 3.92, ["Fly"] = 338.56, ["Ride"] = 36.03, ["Fly|Ride"] = 211.8, ["Neon"] = 24.38, ["Neon|Ride"] = 56.6, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 134.5, ["Mega|Ride"] = 154.12, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://112560568221286"] = {name = "Strawberry Penguin", prices = {["default"] = 315, ["Fly"] = 418.35, ["Ride"] = 288.73, ["Fly|Ride"] = 353.07, ["Neon"] = 1692.42, ["Neon|Ride"] = 1601.25, ["Neon|Fly|Ride"] = 1181.25, ["Mega|Fly|Ride"] = 4885.06}},
    ["rbxassetid://116818749091454"] = {name = "Dango Penguins", prices = {["default"] = 70.96, ["Fly"] = 1050, ["Ride"] = 85.88, ["Fly|Ride"] = 146.99, ["Neon"] = 498.75, ["Neon|Ride"] = 521.08, ["Neon|Fly|Ride"] = 626.32, ["Mega"] = 2250.72, ["Mega|Ride"] = 1553.48, ["Mega|Fly|Ride"] = 1611.91}},
    ["rbxassetid://12480100169"] = {name = "Tree Kangaroo", prices = {["default"] = 68.25, ["Fly"] = 141.92, ["Ride"] = 84.74, ["Fly|Ride"] = 141.92, ["Neon|Ride"] = 335.47, ["Neon|Fly|Ride"] = 341.25, ["Mega|Fly|Ride"] = 2111.55}},
    ["rbxassetid://75106733244906"] = {name = "Golden Hummingbird", prices = {["default"] = 19.41, ["Fly"] = 65.63, ["Ride"] = 58.22, ["Fly|Ride"] = 206.54, ["Neon"] = 524.26, ["Neon|Ride"] = 282.79, ["Mega|Fly|Ride"] = 686.93}},
    ["rbxassetid://76354526914534"] = {name = "Frostclaw", prices = {["default"] = 15.75, ["Ride"] = 32.82, ["Fly|Ride"] = 83.57, ["Neon"] = 76.63, ["Neon|Ride"] = 91.61, ["Neon|Fly|Ride"] = 181.83, ["Mega"] = 311.06, ["Mega|Ride"] = 341.25, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://121712578077668"] = {name = "Blue Whale", prices = {["default"] = 2.1, ["Fly"] = 28.62, ["Ride"] = 18.31, ["Fly|Ride"] = 99.57, ["Neon"] = 14.44, ["Neon|Ride"] = 35.83, ["Neon|Fly|Ride"] = 92.53, ["Mega"] = 112.86, ["Mega|Ride"] = 120.33, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://76035105070441"] = {name = "Fairy Bat Dragon", prices = {["default"] = 853.13, ["Fly"] = 1115.23, ["Ride"] = 826.88, ["Fly|Ride"] = 891.45, ["Neon"] = 2895.53, ["Neon|Ride"] = 3177.23, ["Neon|Fly|Ride"] = 2021.25, ["Mega|Fly|Ride"] = 6300}},
    ["rbxassetid://105346917979221"] = {name = "Aurora Fox", prices = {["default"] = 184.27, ["Fly"] = 184.3, ["Ride"] = 173.24, ["Fly|Ride"] = 236.25, ["Neon"] = 763.72, ["Neon|Ride"] = 282.79, ["Neon|Fly|Ride"] = 561.75, ["Mega"] = 10589.44, ["Mega|Ride"] = 5800.93, ["Mega|Fly|Ride"] = 2854.92}},
    ["rbxassetid://120475294381736"] = {name = "Glormy Hound", prices = {["default"] = 66.94, ["Fly"] = 93.21, ["Ride"] = 88.98, ["Fly|Ride"] = 122.07, ["Neon"] = 274.81, ["Neon|Ride"] = 296.63, ["Neon|Fly|Ride"] = 336.8, ["Mega"] = 1312.5, ["Mega|Ride"] = 1224.57, ["Mega|Fly|Ride"] = 1280.42}},
    ["rbxassetid://15570696642"] = {name = "Glacier Kitsune", prices = {["default"] = 138.74, ["Fly"] = 236.25, ["Ride"] = 131.24, ["Fly|Ride"] = 152.52, ["Neon"] = 847.28, ["Neon|Ride"] = 915.99, ["Neon|Fly|Ride"] = 697.94, ["Mega"] = 10448.62, ["Mega|Fly|Ride"] = 3796.33}},
    ["rbxassetid://16548792521"] = {name = "Golden Hamster", prices = {["default"] = 18.19, ["Ride"] = 31.16, ["Fly|Ride"] = 77.42, ["Neon"] = 79.45, ["Neon|Ride"] = 141.91, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 536.9, ["Mega|Ride"] = 686.93, ["Mega|Fly|Ride"] = 627.88}},
    ["rbxassetid://12935498875"] = {name = "Field Mouse", prices = {["default"] = 220.12, ["Ride"] = 322.52, ["Fly|Ride"] = 418.35, ["Neon"] = 1058.04, ["Neon|Ride"] = 1042.14, ["Neon|Fly|Ride"] = 1078.02, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 4235.79}},
    ["rbxassetid://16548793509"] = {name = "Diamond Hamster", prices = {["default"] = 97.13, ["Ride"] = 141.75, ["Neon|Ride"] = 565.57, ["Mega|Fly|Ride"] = 4526.72}},
    ["rbxassetid://78823655016197"] = {name = "Jekyll Hydra", prices = {["default"] = 1115.63, ["Ride"] = 984.38, ["Fly|Ride"] = 989.19, ["Neon"] = 13125, ["Neon|Ride"] = 3937.5, ["Neon|Fly|Ride"] = 3602.65, ["Mega"] = 50829.31, ["Mega|Fly|Ride"] = 15093.75}},
    ["rbxassetid://96735424372947"] = {name = "Glormy Dolphin", prices = {["default"] = 9.01, ["Fly"] = 61.69, ["Ride"] = 28.88, ["Fly|Ride"] = 84.45, ["Neon"] = 45.02, ["Neon|Fly"] = 282.79, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 164.07, ["Mega"] = 382.39, ["Mega|Ride"] = 288.75, ["Mega|Fly|Ride"] = 356.65}},
    ["rbxassetid://16898331554"] = {name = "Princess Capuchin Monkey", prices = {["default"] = 44.63, ["Fly"] = 141.92, ["Ride"] = 99.75, ["Fly|Ride"] = 177.64, ["Neon"] = 198.19, ["Neon|Ride"] = 254.19, ["Neon|Fly|Ride"] = 550.67, ["Mega|Fly|Ride"] = 1391.24}},
    ["rbxassetid://4315743450"] = {name = "Queen Bee", prices = {["default"] = 77.44, ["Fly"] = 69.57, ["Ride"] = 83.68, ["Fly|Ride"] = 83.68, ["Neon|Ride"] = 410.81, ["Neon|Fly|Ride"] = 501.96, ["Mega|Fly|Ride"] = 1227.19}},
    ["rbxassetid://5067924789"] = {name = "Monkey King", prices = {["default"] = 1575, ["Ride"] = 846.57, ["Fly|Ride"] = 1047.37, ["Neon|Fly|Ride"] = 4519.08, ["Mega|Fly|Ride"] = 15750}},
    ["rbxassetid://10284283561"] = {name = "Black-Chested Pheasant", prices = {["default"] = 418.3, ["Ride"] = 578.27, ["Fly|Ride"] = 382.44, ["Neon|Ride"] = 1412.82, ["Neon|Fly|Ride"] = 1260, ["Mega|Fly|Ride"] = 7907.15}},
    ["rbxassetid://15504845135"] = {name = "Candy Hare", prices = {["default"] = 118.13, ["Ride"] = 118.13, ["Fly|Ride"] = 290.19, ["Neon|Ride"] = 456.75, ["Neon|Fly|Ride"] = 630, ["Mega"] = 4235.79, ["Mega|Ride"] = 4235.79, ["Mega|Fly|Ride"] = 1896.57}},
    ["rbxassetid://11758575657"] = {name = "Lunar Moon Bear", prices = {["default"] = 6.41, ["Fly"] = 45.94, ["Ride"] = 22.92, ["Fly|Ride"] = 66.94, ["Neon"] = 110.25, ["Neon|Ride"] = 112.25, ["Neon|Fly|Ride"] = 99.75, ["Mega"] = 656.25, ["Mega|Ride"] = 579.26, ["Mega|Fly|Ride"] = 519.78}},
    ["rbxassetid://10318105392"] = {name = "Green Butterfly", prices = {["default"] = 40.68, ["Fly"] = 48.57, ["Ride"] = 45.94, ["Fly|Ride"] = 84.69, ["Neon"] = 215.25, ["Neon|Ride"] = 203.86, ["Neon|Fly|Ride"] = 192.94, ["Mega"] = 2077.69, ["Mega|Ride"] = 1069.3, ["Mega|Fly|Ride"] = 1049.99}},
    ["rbxassetid://84813815094145"] = {name = "Mermicorn", prices = {["default"] = 918.75, ["Ride"] = 1270.9, ["Fly|Ride"] = 1168.13, ["Neon"] = 4942.7, ["Neon|Ride"] = 2815.32, ["Neon|Fly|Ride"] = 2873.8, ["Mega|Fly|Ride"] = 16377.63}},
    ["rbxassetid://4507163112"] = {name = "Christmas Egg", prices = {["default"] = 787.5}},
    ["rbxassetid://14689005829"] = {name = "Blazing Lion", prices = {["default"] = 4487.82, ["Ride"] = 4733.37, ["Fly|Ride"] = 4557, ["Neon"] = 21181.47, ["Neon|Ride"] = 30354.11, ["Neon|Fly|Ride"] = 15093.75, ["Mega|Fly|Ride"] = 90222.02}},
    ["rbxassetid://123647431892215"] = {name = "Hero Gibbon", prices = {["default"] = 139.12, ["Fly"] = 210.66, ["Ride"] = 423.65, ["Fly|Ride"] = 279.61, ["Neon"] = 721.88, ["Neon|Ride"] = 1221.71, ["Neon|Fly|Ride"] = 721.88, ["Mega"] = 6353.68, ["Mega|Ride"] = 3374.86, ["Mega|Fly|Ride"] = 3434.53}},
    ["rbxassetid://106457467498193"] = {name = "Scorching Kaijunior", prices = {["default"] = 64.23, ["Ride"] = 105, ["Fly|Ride"] = 105, ["Neon"] = 511.54, ["Neon|Ride"] = 274.32, ["Neon|Fly|Ride"] = 515.79, ["Mega|Ride"] = 1693.27, ["Mega|Fly|Ride"] = 1650.9}},
    ["rbxassetid://10926054030"] = {name = "Chimera", prices = {["default"] = 8.65, ["Fly"] = 45.81, ["Ride"] = 23.61, ["Fly|Ride"] = 65.63, ["Neon"] = 66.87, ["Neon|Ride"] = 88.2, ["Neon|Fly|Ride"] = 124.95, ["Mega"] = 388.5, ["Mega|Ride"] = 459.6, ["Mega|Fly|Ride"] = 580.32}},
    ["rbxassetid://9490242683"] = {name = "Golden King Penguin", prices = {["default"] = 15.75, ["Fly"] = 22.32, ["Ride"] = 24.65, ["Fly|Ride"] = 52.5, ["Neon"] = 70.97, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 282.79, ["Mega"] = 1312.5, ["Mega|Ride"] = 565.49, ["Mega|Fly|Ride"] = 722.95}},
    ["rbxassetid://17119623510"] = {name = "Mushroom Friend", prices = {["default"] = 14.42, ["Fly"] = 141.92, ["Ride"] = 24.94, ["Fly|Ride"] = 72.19, ["Neon"] = 105.92, ["Neon|Ride"] = 89.25, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 902.14, ["Mega|Ride"] = 593.02, ["Mega|Fly|Ride"] = 721.88}},
    ["rbxassetid://17174656536"] = {name = "Golden Tortoise Beetle", prices = {["default"] = 3.72, ["Fly"] = 39.38, ["Ride"] = 23.31, ["Fly|Ride"] = 65.62, ["Neon"] = 24.38, ["Neon|Fly"] = 153.45, ["Neon|Ride"] = 38.29, ["Neon|Fly|Ride"] = 90.57, ["Mega"] = 304.99, ["Mega|Fly|Ride"] = 330.75}},
    ["rbxassetid://84310117840681"] = {name = "Super Saru", prices = {["default"] = 21, ["Ride"] = 48.74, ["Fly|Ride"] = 153.45, ["Neon"] = 113.33, ["Neon|Ride"] = 169.47, ["Neon|Fly|Ride"] = 203.44, ["Mega"] = 525, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 706.34}},
    ["rbxassetid://77177643028234"] = {name = "Phantom Dragon", prices = {["default"] = 218.7, ["Fly"] = 233.63, ["Ride"] = 207.38, ["Fly|Ride"] = 297.42, ["Neon"] = 734.74, ["Neon|Fly"] = 616.88, ["Neon|Ride"] = 656.24, ["Neon|Fly|Ride"] = 703.03, ["Mega"] = 6562.5, ["Mega|Fly|Ride"] = 2962.94}},
    ["rbxassetid://6245080265"] = {name = "Metal Ox", prices = {["default"] = 2.1, ["Fly"] = 18.38, ["Ride"] = 13.13, ["Fly|Ride"] = 35.44, ["Neon"] = 19.43, ["Neon|Fly"] = 42.38, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 61.36, ["Mega"] = 211.8, ["Mega|Ride"] = 609.97, ["Mega|Fly|Ride"] = 220.5}},
    ["rbxassetid://3181728194"] = {name = "Unicorn", prices = {["default"] = 40.69, ["Fly"] = 91.87, ["Ride"] = 76.27, ["Fly|Ride"] = 126.08, ["Neon"] = 157.5, ["Neon|Fly"] = 260.19, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 301.56, ["Mega"] = 724.5, ["Mega|Ride"] = 654.94, ["Mega|Fly|Ride"] = 912.18}},
    ["rbxassetid://4708551322"] = {name = "Turtle", prices = {["default"] = 950.25, ["Fly"] = 1010.63, ["Ride"] = 838.69, ["Fly|Ride"] = 866.25, ["Neon"] = 2189.12, ["Neon|Fly|Ride"] = 1816.5, ["Mega|Fly|Ride"] = 4517.47}},
    ["rbxassetid://5721844281"] = {name = "T-Rex", prices = {["default"] = 31.5, ["Fly"] = 61.69, ["Ride"] = 46.6, ["Fly|Ride"] = 90.29, ["Neon|Fly"] = 458, ["Neon|Ride"] = 190.99, ["Neon|Fly|Ride"] = 264.48, ["Mega"] = 1575, ["Mega|Fly|Ride"] = 1190.44}},
    ["rbxassetid://16127039676"] = {name = "Midnight Dragon", prices = {["default"] = 268.21, ["Ride"] = 215.25, ["Fly|Ride"] = 262.5, ["Neon|Ride"] = 1246.88, ["Neon|Fly|Ride"] = 990.93, ["Mega|Fly|Ride"] = 3963.75}},
    ["rbxassetid://7734925172"] = {name = "Halloween White Ghost Dragon", prices = {["default"] = 93.06, ["Fly"] = 108.05, ["Ride"] = 90.57, ["Fly|Ride"] = 126.05, ["Neon"] = 529.55, ["Neon|Fly"] = 565.36, ["Neon|Ride"] = 616.88, ["Neon|Fly|Ride"] = 393.75, ["Mega|Ride"] = 2824.22, ["Mega|Fly|Ride"] = 2231.25}},
    ["rbxassetid://18508016126"] = {name = "Bush Elephant", prices = {["default"] = 602.27, ["Ride"] = 525, ["Fly|Ride"] = 672, ["Neon"] = 1706.25, ["Neon|Fly|Ride"] = 1706.25, ["Mega|Fly|Ride"] = 7901.24}},
    ["rbxassetid://78218981883168"] = {name = "Coconut Friend", prices = {["default"] = 18, ["Fly"] = 88.98, ["Ride"] = 38.06, ["Fly|Ride"] = 211.83, ["Neon"] = 52.5, ["Neon|Fly"] = 105.92, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 198.07, ["Mega"] = 525, ["Mega|Ride"] = 332.52, ["Mega|Fly|Ride"] = 360.89}},
    ["rbxassetid://4184878050"] = {name = "Evil Unicorn", prices = {["default"] = 4081.19, ["Ride"] = 3281.25, ["Fly|Ride"] = 3213.67, ["Neon"] = 13739.79, ["Neon|Fly"] = 7633.6, ["Neon|Ride"] = 7633.6, ["Neon|Fly|Ride"] = 6729.19, ["Mega|Fly|Ride"] = 23575.13}},
    ["rbxassetid://103896000727935"] = {name = "Aestus", prices = {["default"] = 55.34, ["Fly"] = 178.5, ["Ride"] = 76.94, ["Fly|Ride"] = 105, ["Neon"] = 236.25, ["Neon|Fly"] = 366.41, ["Neon|Ride"] = 321.98, ["Neon|Fly|Ride"] = 410.21, ["Mega|Fly|Ride"] = 1288}},
    ["rbxassetid://9922229151"] = {name = "Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 35.97, ["Ride"] = 16.49, ["Fly|Ride"] = 65.67, ["Neon"] = 14.15, ["Neon|Fly"] = 76.9, ["Neon|Ride"] = 27.83, ["Neon|Fly|Ride"] = 135.19, ["Mega"] = 131.23, ["Mega|Fly"] = 452.82, ["Mega|Ride"] = 127.09, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://82820245821381"] = {name = "Temple Friend", prices = {["default"] = 2.63, ["Ride"] = 25.41, ["Fly|Ride"] = 65.63, ["Neon"] = 18.35, ["Neon|Ride"] = 57.21, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 342.33, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://6404812861"] = {name = "Diamond Ladybug", prices = {["default"] = 42.37, ["Fly"] = 137.41, ["Ride"] = 57.75, ["Fly|Ride"] = 80.07, ["Neon|Fly|Ride"] = 223.13, ["Mega|Fly|Ride"] = 1397.83}},
    ["rbxassetid://107535752953647"] = {name = "Strawberry Tortle", prices = {["default"] = 748.69, ["Ride"] = 854.44, ["Fly|Ride"] = 854.44, ["Neon"] = 4236.3, ["Neon|Ride"] = 4401.53, ["Neon|Fly|Ride"] = 2887.5, ["Mega|Fly|Ride"] = 14109.38}},
    ["rbxassetid://95844539868957"] = {name = "Amethyst Penguin", prices = {["default"] = 3281.25, ["Ride"] = 4519.08, ["Fly|Ride"] = 3374.44}},
    ["rbxassetid://6240249282"] = {name = "Guardian Lion", prices = {["default"] = 18.38, ["Fly"] = 26.25, ["Ride"] = 23.62, ["Fly|Ride"] = 42.4, ["Neon"] = 113.33, ["Neon|Ride"] = 137.41, ["Neon|Fly|Ride"] = 141.91, ["Mega"] = 2541.49, ["Mega|Ride"] = 2098.84, ["Mega|Fly|Ride"] = 552.01}},
    ["rbxassetid://11496077150"] = {name = "Ice Moth Dragon", prices = {["default"] = 10.5, ["Fly"] = 36.01, ["Ride"] = 24.92, ["Fly|Ride"] = 62.19, ["Neon"] = 84.74, ["Neon|Fly"] = 82.63, ["Neon|Ride"] = 57.21, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 515.72, ["Mega|Ride"] = 519.78, ["Mega|Fly|Ride"] = 406.65}},
    ["rbxassetid://5862774166"] = {name = "Skele-Rex", prices = {["default"] = 35.44, ["Fly"] = 84.74, ["Ride"] = 51.19, ["Fly|Ride"] = 73.5, ["Neon"] = 275.35, ["Neon|Ride"] = 251.91, ["Neon|Fly|Ride"] = 305.72, ["Mega|Fly|Ride"] = 840}},
    ["rbxassetid://11773429123"] = {name = "Nessie", prices = {["default"] = 196.23, ["Ride"] = 196.88, ["Fly|Ride"] = 229.2, ["Neon|Ride"] = 787.5, ["Neon|Fly|Ride"] = 1058.04, ["Mega"] = 10589.44, ["Mega|Fly|Ride"] = 3249.39}},
    ["rbxassetid://121782270350526"] = {name = "Dark Choccybunny", prices = {["default"] = 3.73, ["Ride"] = 32.82, ["Fly|Ride"] = 153.45, ["Neon"] = 17.05, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 52.49, ["Mega"] = 112.88, ["Mega|Fly"] = 656.25, ["Mega|Ride"] = 180.03, ["Mega|Fly|Ride"] = 300.49}},
    ["rbxassetid://129591977577854"] = {name = "Ballet Swan", prices = {["default"] = 143.56, ["Fly"] = 157.5, ["Ride"] = 150.93, ["Fly|Ride"] = 222.42, ["Neon"] = 481.17, ["Neon|Fly"] = 958.13, ["Neon|Ride"] = 485.63, ["Neon|Fly|Ride"] = 525, ["Mega"] = 1963.29, ["Mega|Fly"] = 1978.12, ["Mega|Fly|Ride"] = 1831.76}},
    ["rbxassetid://9669227320"] = {name = "Zodiac Minion Chick", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 15.74, ["Fly|Ride"] = 47.59, ["Neon"] = 14.43, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 107.52, ["Mega"] = 282.76, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://13462536955"] = {name = "Caelum Cervi", prices = {["default"] = 249.38, ["Fly"] = 271.04, ["Ride"] = 210, ["Fly|Ride"] = 211.92, ["Neon"] = 1527.43, ["Neon|Ride"] = 2443.41, ["Neon|Fly|Ride"] = 1050, ["Mega"] = 10589.44, ["Mega|Fly|Ride"] = 5190.72}},
    ["rbxassetid://10137833794"] = {name = "Green-Chested Pheasant", prices = {["default"] = 6.57, ["Fly"] = 52.5, ["Ride"] = 26.35, ["Fly|Ride"] = 70.97, ["Neon"] = 63.56, ["Neon|Fly"] = 156.76, ["Neon|Ride"] = 99.57, ["Neon|Fly|Ride"] = 141.91, ["Mega"] = 423.59, ["Mega|Ride"] = 593.02, ["Mega|Fly|Ride"] = 447.93}},
    ["rbxassetid://16994954002"] = {name = "Brachiosaurus", prices = {["default"] = 3.67, ["Ride"] = 24.93, ["Neon"] = 10.39, ["Neon|Fly"] = 170.63, ["Neon|Ride"] = 31.48, ["Mega"] = 110.25, ["Mega|Fly"] = 423.59, ["Mega|Ride"] = 131.34, ["Mega|Fly|Ride"] = 205.04}},
    ["rbxassetid://121938982134212"] = {name = "Gecko Ducky", prices = {["default"] = 2.1, ["Ride"] = 65.63, ["Neon"] = 3.75, ["Neon|Ride"] = 28.62, ["Mega"] = 18.38, ["Mega|Fly|Ride"] = 282.76}},
    ["rbxassetid://17649624018"] = {name = "Kid Goat", prices = {["default"] = 2.1, ["Fly"] = 64.32, ["Ride"] = 52.97, ["Fly|Ride"] = 101.07, ["Neon"] = 7.88, ["Neon|Ride"] = 27.56, ["Neon|Fly|Ride"] = 177.49, ["Mega"] = 55.13, ["Mega|Fly"] = 201339.1, ["Mega|Ride"] = 85.32, ["Mega|Fly|Ride"] = 202.13}},
    ["rbxassetid://4440867127"] = {name = "Chicken", prices = {["default"] = 49.8, ["Fly"] = 156.76, ["Ride"] = 111.45, ["Fly|Ride"] = 156.45, ["Neon"] = 317.73, ["Neon|Fly"] = 423.65, ["Neon|Ride"] = 275.63, ["Neon|Fly|Ride"] = 339.6, ["Mega|Fly|Ride"] = 1168.13}},
    ["rbxassetid://5721844165"] = {name = "Tasmanian Tiger", prices = {["default"] = 2.1, ["Fly"] = 45.82, ["Ride"] = 24.38, ["Fly|Ride"] = 141.92, ["Neon"] = 3.93, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 99.57, ["Mega"] = 141.91, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://14146063876"] = {name = "Cockroach", prices = {["default"] = 10.33, ["Neon"] = 91.61, ["Mega"] = 323.09, ["Mega|Ride"] = 600.48}},
    ["rbxassetid://135555287601448"] = {name = "Rubber Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 28.62, ["Neon|Fly|Ride"] = 240.42, ["Mega"] = 11.69, ["Mega|Fly"] = 114.19, ["Mega|Ride"] = 56.11, ["Mega|Fly|Ride"] = 458.07}},
    ["rbxassetid://9664487060"] = {name = "Ant", prices = {["default"] = 2.1, ["Fly"] = 18.72, ["Ride"] = 15.74, ["Neon"] = 2.1, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 12.73, ["Neon|Fly|Ride"] = 153.45, ["Mega"] = 10.58, ["Mega|Ride"] = 20.29, ["Mega|Fly|Ride"] = 59.04}},
    ["rbxassetid://3293758505"] = {name = "Otter", prices = {["default"] = 2.1, ["Fly"] = 14.78, ["Ride"] = 17.19, ["Fly|Ride"] = 41.3, ["Neon"] = 2.63, ["Neon|Fly"] = 30.19, ["Neon|Ride"] = 13.11, ["Neon|Fly|Ride"] = 61.08, ["Mega"] = 11.82, ["Mega|Fly"] = 70.81, ["Mega|Ride"] = 38.07, ["Mega|Fly|Ride"] = 102.38}},
    ["rbxassetid://79698905581979"] = {name = "Ms. Muffet", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 57.21, ["Mega"] = 12.46, ["Mega|Ride"] = 57.2, ["Mega|Fly|Ride"] = 214.1}},
    ["rbxassetid://13620861015"] = {name = "Flying Fish", prices = {["default"] = 2.1, ["Fly"] = 31.79, ["Ride"] = 31.24, ["Fly|Ride"] = 107.63, ["Neon"] = 13.13, ["Neon|Fly"] = 65.62, ["Neon|Ride"] = 31.03, ["Neon|Fly|Ride"] = 54.22, ["Mega"] = 28.88, ["Mega|Fly"] = 153.42, ["Mega|Ride"] = 44.1, ["Mega|Fly|Ride"] = 85.32}},
    ["rbxassetid://100439668574210"] = {name = "Jiggly Jerboa", prices = {["default"] = 2.1, ["Neon"] = 3.94, ["Mega"] = 11.82, ["Mega|Ride"] = 153.41}},
    ["rbxassetid://14815828879"] = {name = "Ghost", prices = {["default"] = 2.1, ["Fly"] = 33.16, ["Ride"] = 27.57, ["Fly|Ride"] = 66.7, ["Neon"] = 4.73, ["Neon|Fly"] = 37.96, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 72.17, ["Mega"] = 50.85, ["Mega|Fly"] = 117.56, ["Mega|Ride"] = 77.44, ["Mega|Fly|Ride"] = 152.51}},
    ["rbxassetid://140565380261180"] = {name = "Galapagos Sea Lion", prices = {["default"] = 2.1, ["Ride"] = 29.78, ["Fly|Ride"] = 82.63, ["Neon"] = 2.1, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 282.79, ["Mega"] = 19.07, ["Mega|Ride"] = 49.79}},
    ["rbxassetid://14146188240"] = {name = "Bluebottle Fly", prices = {["default"] = 2.1, ["Ride"] = 86.63, ["Fly|Ride"] = 117.57, ["Neon"] = 10.65, ["Mega"] = 169.44, ["Mega|Fly"] = 393.75, ["Mega|Fly|Ride"] = 414.1}},
    ["rbxassetid://15930540035"] = {name = "Sandfish", prices = {["default"] = 2.63, ["Ride"] = 32.82}},
    ["rbxassetid://74774507671765"] = {name = "Island Tarsier", prices = {["default"] = 2.1, ["Ride"] = 21.2, ["Neon"] = 3.81, ["Neon|Ride"] = 32.82, ["Mega"] = 18.38, ["Mega|Ride"] = 36.02, ["Mega|Fly|Ride"] = 196.87}},
    ["rbxassetid://9678196095"] = {name = "Mouse", prices = {["default"] = 2.1, ["Fly"] = 29.78, ["Ride"] = 15.75, ["Fly|Ride"] = 78.75, ["Neon"] = 2.1, ["Neon|Fly"] = 40.36, ["Neon|Ride"] = 11.82, ["Neon|Fly|Ride"] = 38.04, ["Mega"] = 10.5, ["Mega|Ride"] = 18.38, ["Mega|Fly|Ride"] = 55.97}},
    ["rbxassetid://100695038890951"] = {name = "Basic Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13104111122"] = {name = "Piranha", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 217.88, ["Neon"] = 47.49, ["Neon|Ride"] = 36.03}},
    ["rbxassetid://110856597065248"] = {name = "Bakeneko", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 33.94, ["Fly|Ride"] = 78.75, ["Neon"] = 4.25, ["Neon|Ride"] = 105.89, ["Mega"] = 23.63, ["Mega|Ride"] = 42, ["Mega|Fly|Ride"] = 184.27}},
    ["rbxassetid://128979941112615"] = {name = "Dirty Ducky", prices = {["default"] = 3.92, ["Ride"] = 59.07, ["Neon"] = 6.56, ["Mega"] = 64.31, ["Mega|Ride"] = 168.38, ["Mega|Fly|Ride"] = 262.48}},
    ["rbxassetid://12479656052"] = {name = "Maleo Bird", prices = {["default"] = 2.1, ["Fly"] = 30.19, ["Ride"] = 20.25, ["Fly|Ride"] = 192.76, ["Neon"] = 13.13, ["Neon|Ride"] = 36.03, ["Neon|Fly|Ride"] = 107.84, ["Mega"] = 208.73, ["Mega|Fly|Ride"] = 423.59}},
    ["rbxassetid://3200646599"] = {name = "Cat", prices = {["default"] = 2.1, ["Fly"] = 12.7, ["Ride"] = 26.24, ["Neon"] = 2.1, ["Neon|Fly"] = 22.32, ["Neon|Ride"] = 13.13, ["Neon|Fly|Ride"] = 61.85, ["Mega"] = 9.19, ["Mega|Fly"] = 24.94, ["Mega|Ride"] = 19.69, ["Mega|Fly|Ride"] = 53.82}},
    ["rbxassetid://12479810452"] = {name = "Bali Starling", prices = {["default"] = 2.1, ["Ride"] = 27.57, ["Fly|Ride"] = 49.8, ["Neon"] = 17.05, ["Neon|Ride"] = 91.6, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 141.91, ["Mega|Fly|Ride"] = 198.03}},
    ["rbxassetid://9982819219"] = {name = "Dugong", prices = {["default"] = 2.63, ["Fly|Ride"] = 153.45, ["Neon"] = 78.73, ["Neon|Ride"] = 63.56, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 305.69, ["Mega|Ride"] = 298.7, ["Mega|Fly|Ride"] = 565.49}},
    ["rbxassetid://3181727229"] = {name = "Buffalo", prices = {["default"] = 2.1, ["Fly"] = 45.52, ["Ride"] = 14.44, ["Neon"] = 2.1, ["Neon|Fly"] = 46.07, ["Neon|Ride"] = 15.73, ["Neon|Fly|Ride"] = 32.68, ["Mega"] = 28.61, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 101.06}},
    ["rbxassetid://99694153348188"] = {name = "Urchin", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 4.64, ["Neon|Ride"] = 26.25, ["Mega"] = 42.2, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://84089584046947"] = {name = "Blue Butterfly", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Fly|Ride"] = 131.25, ["Neon"] = 3.91, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 310.37, ["Mega"] = 28.88, ["Mega|Fly|Ride"] = 303}},
    ["rbxassetid://124485808787576"] = {name = "Tegu", prices = {["default"] = 2.1, ["Fly"] = 57.21, ["Ride"] = 20.11, ["Neon"] = 2.1, ["Neon|Fly"] = 40.69, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 3150, ["Mega"] = 9.19, ["Mega|Ride"] = 22.32, ["Mega|Fly|Ride"] = 83.06}},
    ["rbxassetid://8938703774"] = {name = "Bullfrog", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 18.31, ["Fly|Ride"] = 59.06, ["Neon"] = 13.13, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 113.33, ["Mega"] = 127.09, ["Mega|Ride"] = 131.33, ["Mega|Fly|Ride"] = 231.92}},
    ["rbxassetid://102746202827395"] = {name = "Hopbop", prices = {["default"] = 2.1, ["Ride"] = 101.06, ["Neon"] = 7.88, ["Neon|Ride"] = 41.24, ["Mega"] = 40.68, ["Mega|Ride"] = 98.65}},
    ["rbxassetid://6498255997"] = {name = "Stingray", prices = {["default"] = 2.1, ["Fly"] = 15.68, ["Ride"] = 15.89, ["Fly|Ride"] = 33.91, ["Neon"] = 8.39, ["Neon|Fly"] = 70.96, ["Neon|Ride"] = 15.9, ["Neon|Fly|Ride"] = 99.57, ["Mega"] = 139.8, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://13104106555"] = {name = "Mosquito", prices = {["default"] = 26.25, ["Ride"] = 48.51, ["Neon"] = 79.45, ["Mega"] = 281.7, ["Mega|Ride"] = 270.38, ["Mega|Fly|Ride"] = 1164.85}},
    ["rbxassetid://5721843483"] = {name = "Ground Sloth", prices = {["default"] = 2.1, ["Fly"] = 30.94, ["Ride"] = 16.05, ["Fly|Ride"] = 701.91, ["Neon"] = 8.33, ["Neon|Fly"] = 61.45, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 61.69, ["Mega"] = 315, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 161.44}},
    ["rbxassetid://4506925908"] = {name = "Robin", prices = {["default"] = 2.63, ["Fly"] = 26.25, ["Ride"] = 19.69, ["Neon"] = 18.38, ["Neon|Fly"] = 31.44, ["Neon|Ride"] = 34.1, ["Neon|Fly|Ride"] = 103.69, ["Mega"] = 129.94, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 194.25}},
    ["rbxassetid://10382786163"] = {name = "Sado Mole", prices = {["default"] = 2.63, ["Ride"] = 262500, ["Neon"] = 57.21}},
    ["rbxassetid://14471275373"] = {name = "Ash Zebra", prices = {["default"] = 14.38, ["Neon"] = 277.11, ["Mega|Fly|Ride"] = 685.92}},
    ["rbxassetid://15923574361"] = {name = "Armadillo", prices = {["default"] = 3.92, ["Ride"] = 31.49, ["Neon"] = 107.65, ["Neon|Ride"] = 94.5, ["Mega"] = 284.82, ["Mega|Ride"] = 283.71}},
    ["rbxassetid://15921927876"] = {name = "Coyote", prices = {["default"] = 5.25, ["Ride"] = 49.88, ["Neon"] = 68.25, ["Neon|Ride"] = 408.19, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 393.75, ["Mega|Ride"] = 455.26, ["Mega|Fly|Ride"] = 341.25}},
    ["rbxassetid://74353184935672"] = {name = "Sheepdog Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 17.07, ["Mega|Ride"] = 60.38, ["Mega|Fly|Ride"] = 565.48}},
    ["rbxassetid://4748889845"] = {name = "Easter 2020 Egg", prices = {["default"] = 51.19}},
    ["rbxassetid://4752655872"] = {name = "Chick", prices = {["default"] = 2.63, ["Fly"] = 21, ["Ride"] = 21, ["Fly|Ride"] = 49.86, ["Neon"] = 59.07, ["Neon|Ride"] = 41.32, ["Neon|Fly|Ride"] = 76.27, ["Mega"] = 277.46, ["Mega|Ride"] = 275.63, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://17174085645"] = {name = "Garden Snake", prices = {["default"] = 2.1, ["Fly"] = 70.81, ["Ride"] = 15.75, ["Fly|Ride"] = 42.38, ["Neon"] = 3.92, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 63, ["Mega"] = 32.82, ["Mega|Ride"] = 35.44, ["Mega|Fly|Ride"] = 485.01}},
    ["rbxassetid://17661844380"] = {name = "Show Pony", prices = {["default"] = 2.1, ["Ride"] = 108.05, ["Neon"] = 4.7, ["Neon|Ride"] = 24.14, ["Mega"] = 38.94, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 357.94}},
    ["rbxassetid://8077196440"] = {name = "Walrus", prices = {["default"] = 2.1, ["Fly"] = 45.94, ["Ride"] = 27.56, ["Fly|Ride"] = 48.57, ["Neon"] = 7.87, ["Neon|Ride"] = 28.58, ["Neon|Fly|Ride"] = 45.94, ["Mega|Ride"] = 153.42, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://13104118499"] = {name = "Liger", prices = {["default"] = 3.94, ["Neon"] = 36.75, ["Mega"] = 234.94, ["Mega|Ride"] = 265.13, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://120937667166493"] = {name = "Aye Aye", prices = {["default"] = 2.1, ["Ride"] = 30.94, ["Neon"] = 2.1, ["Mega"] = 11.82, ["Mega|Ride"] = 34.95, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://3199974297"] = {name = "Cracked Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15348350458"] = {name = "Beluga Whale", prices = {["default"] = 2.1, ["Fly"] = 39.34, ["Ride"] = 14.44, ["Fly|Ride"] = 5250, ["Neon"] = 2.1, ["Neon|Fly"] = 40.25, ["Neon|Ride"] = 22.31, ["Neon|Fly|Ride"] = 75.57, ["Mega"] = 24.94, ["Mega|Fly"] = 113.32, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 109.81}},
    ["rbxassetid://7126719464"] = {name = "Wolpertinger", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 14.43, ["Fly|Ride"] = 52.97, ["Neon"] = 4.57, ["Neon|Fly"] = 17.19, ["Neon|Ride"] = 18.36, ["Neon|Fly|Ride"] = 101.85, ["Mega"] = 79.44, ["Mega|Ride"] = 63.55, ["Mega|Fly|Ride"] = 137.4}},
    ["rbxassetid://125112456358906"] = {name = "Frankenfeline", prices = {["default"] = 2.1, ["Ride"] = 15.9, ["Neon"] = 3.84, ["Neon|Ride"] = 25.41, ["Neon|Fly|Ride"] = 82.63, ["Mega"] = 21, ["Mega|Ride"] = 40.06, ["Mega|Fly|Ride"] = 93.77}},
    ["rbxassetid://80556114592490"] = {name = "Japanese Snow Fairy", prices = {["default"] = 2.1, ["Ride"] = 15.75, ["Neon"] = 3.93, ["Neon|Fly"] = 131.23, ["Neon|Fly|Ride"] = 158579.24, ["Mega"] = 13.13, ["Mega|Fly"] = 105, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 123.44}},
    ["rbxassetid://124671555129102"] = {name = "Ratatoskr", prices = {["default"] = 2.1, ["Fly"] = 32.82, ["Ride"] = 25.41, ["Neon"] = 3.94, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 31.5, ["Neon|Fly|Ride"] = 53.82, ["Mega"] = 32.82, ["Mega|Fly"] = 99.56, ["Mega|Ride"] = 26.25, ["Mega|Fly|Ride"] = 97.13}},
    ["rbxassetid://116184296449988"] = {name = "Pinkypillar", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 16.06, ["Mega|Ride"] = 254.17}},
    ["rbxassetid://74353532164157"] = {name = "Red Panda Ducky", prices = {["default"] = 2.63, ["Ride"] = 44.63, ["Neon"] = 2.1, ["Neon|Ride"] = 76.74, ["Neon|Fly|Ride"] = 420, ["Mega"] = 31.78, ["Mega|Ride"] = 78.38}},
    ["rbxassetid://4708551264"] = {name = "Bandicoot", prices = {["default"] = 2.1, ["Fly"] = 17174.74, ["Ride"] = 20.62, ["Fly|Ride"] = 105, ["Neon"] = 3.78, ["Neon|Fly"] = 28.62, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 57.75, ["Mega"] = 36.75, ["Mega|Ride"] = 43.32, ["Mega|Fly|Ride"] = 104.34}},
    ["rbxassetid://12480314681"] = {name = "Malaysian Tapir", prices = {["default"] = 6.57, ["Ride"] = 28.88, ["Neon"] = 65.63, ["Neon|Ride"] = 174.57, ["Mega"] = 391.13, ["Mega|Ride"] = 328.13, ["Mega|Fly|Ride"] = 565.49}},
    ["rbxassetid://17482380743"] = {name = "Classic Teapot", prices = {["default"] = 2.1, ["Fly"] = 32.82, ["Ride"] = 19.69, ["Fly|Ride"] = 196.88, ["Neon"] = 42.37, ["Neon|Ride"] = 26.25, ["Mega"] = 304.48, ["Mega|Ride"] = 340.6}},
    ["rbxassetid://14146142724"] = {name = "Mongoose", prices = {["default"] = 3.07, ["Fly|Ride"] = 422.03, ["Neon"] = 20.29, ["Neon|Ride"] = 190.65, ["Neon|Fly|Ride"] = 61.69, ["Mega"] = 138.87, ["Mega|Ride"] = 184.27, ["Mega|Fly|Ride"] = 207.37}},
    ["rbxassetid://3181727351"] = {name = "Dog", prices = {["default"] = 2.1, ["Fly"] = 12.86, ["Ride"] = 12.81, ["Fly|Ride"] = 23.34, ["Neon"] = 2.1, ["Neon|Fly"] = 12.68, ["Neon|Ride"] = 13.11, ["Neon|Fly|Ride"] = 29.38, ["Mega"] = 11.8, ["Mega|Fly"] = 22.3, ["Mega|Ride"] = 17.72, ["Mega|Fly|Ride"] = 70.96}},
    ["rbxassetid://14267322852"] = {name = "Angelfish", prices = {["default"] = 6.57, ["Neon"] = 16.96, ["Neon|Fly"] = 141.92, ["Neon|Ride"] = 36.03, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 95.31, ["Mega|Ride"] = 141.91}},
    ["rbxassetid://110130591707207"] = {name = "California Condor", prices = {["default"] = 2.1, ["Fly"] = 17.19, ["Ride"] = 31.49, ["Neon"] = 2.1, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 31.79, ["Neon|Fly|Ride"] = 78.79, ["Mega"] = 11.79, ["Mega|Fly"] = 30.92, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 79.27}},
    ["rbxassetid://123567499475377"] = {name = "Forest Sprite", prices = {["default"] = 2.1, ["Ride"] = 55.09, ["Neon"] = 2.63, ["Neon|Fly"] = 42, ["Mega"] = 12.58, ["Mega|Ride"] = 113.32, ["Mega|Fly|Ride"] = 212.63}},
    ["rbxassetid://8663441035"] = {name = "Lunar White Tiger", prices = {["default"] = 2.1, ["Fly"] = 21.2, ["Ride"] = 17.07, ["Fly|Ride"] = 50.39, ["Neon"] = 8.65, ["Neon|Fly"] = 76.9, ["Neon|Ride"] = 26.23, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 97.44, ["Mega|Ride"] = 141.75, ["Mega|Fly|Ride"] = 211.78}},
    ["rbxassetid://16000498338"] = {name = "Groundhog", prices = {["default"] = 182.12, ["Ride"] = 209.72, ["Fly|Ride"] = 317.73, ["Neon"] = 599.45, ["Neon|Ride"] = 824.4, ["Neon|Fly|Ride"] = 825.03, ["Mega"] = 8471.56, ["Mega|Fly|Ride"] = 3209.11}},
    ["rbxassetid://73268582142443"] = {name = "Kelp Raider", prices = {["default"] = 2.1, ["Fly|Ride"] = 131.25, ["Neon"] = 10.4, ["Neon|Ride"] = 32.82, ["Mega"] = 91.88, ["Mega|Fly|Ride"] = 393.37}},
    ["rbxassetid://16369178617"] = {name = "Ornate Horned Frog", prices = {["default"] = 3.94, ["Fly"] = 103.68, ["Ride"] = 39.38, ["Neon"] = 52.5, ["Neon|Ride"] = 144.38, ["Neon|Fly|Ride"] = 257.25, ["Mega"] = 325.5, ["Mega|Ride"] = 305.84, ["Mega|Fly|Ride"] = 453.25}},
    ["rbxassetid://6245080170"] = {name = "Lunar Ox", prices = {["default"] = 2.1, ["Fly"] = 22.32, ["Ride"] = 14.53, ["Fly|Ride"] = 36.75, ["Neon"] = 4.6, ["Neon|Fly"] = 43.32, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 56.44, ["Mega"] = 39.38, ["Mega|Ride"] = 76.13, ["Mega|Fly|Ride"] = 133.88}},
    ["rbxassetid://92652981666929"] = {name = "Starmite", prices = {["default"] = 2.1, ["Fly"] = 36.03, ["Ride"] = 26.17, ["Fly|Ride"] = 122.88, ["Neon"] = 10.61, ["Neon|Fly"] = 42.38, ["Neon|Ride"] = 103.52, ["Mega"] = 603.75}},
    ["rbxassetid://9482496753"] = {name = "King Penguin", prices = {["default"] = 5.25, ["Fly"] = 22.3, ["Ride"] = 18.85, ["Fly|Ride"] = 36, ["Neon"] = 21.2, ["Neon|Ride"] = 65.67, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 144.38, ["Mega|Ride"] = 274.78, ["Mega|Fly|Ride"] = 170.63}},
    ["rbxassetid://10489161125"] = {name = "Tanuki", prices = {["default"] = 2.1, ["Ride"] = 30.19, ["Fly|Ride"] = 246.75, ["Neon"] = 61.85, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 271.1, ["Mega|Ride"] = 350.53, ["Mega|Fly|Ride"] = 483.67}},
    ["rbxassetid://7126720060"] = {name = "Wyvern", prices = {["default"] = 2.1, ["Fly"] = 14.42, ["Ride"] = 14.44, ["Fly|Ride"] = 36.01, ["Neon"] = 19.26, ["Neon|Fly"] = 49.8, ["Neon|Ride"] = 34.95, ["Neon|Fly|Ride"] = 59.07, ["Mega"] = 233.63, ["Mega|Ride"] = 127.3, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://4506925800"] = {name = "Swan", prices = {["default"] = 70.88, ["Fly"] = 141.92, ["Ride"] = 77.53, ["Fly|Ride"] = 153.45, ["Neon"] = 307.42, ["Neon|Fly"] = 393.75, ["Neon|Ride"] = 308.69, ["Neon|Fly|Ride"] = 392.44, ["Mega|Fly|Ride"] = 1279.69}},
    ["rbxassetid://13621428133"] = {name = "Tortuga de la Isla", prices = {["default"] = 238.14, ["Fly"] = 320.57, ["Ride"] = 223.12, ["Fly|Ride"] = 305.72, ["Neon|Ride"] = 2647.7, ["Neon|Fly|Ride"] = 1130.05, ["Mega"] = 10589.44, ["Mega|Ride"] = 4426.41, ["Mega|Fly|Ride"] = 4504.76}},
    ["rbxassetid://6684832189"] = {name = "Lamb", prices = {["default"] = 76.74, ["Fly"] = 113.32, ["Ride"] = 74.82, ["Fly|Ride"] = 97.13, ["Neon"] = 317.7, ["Neon|Ride"] = 301.88, ["Neon|Fly|Ride"] = 341.25, ["Mega|Fly|Ride"] = 1115.63}},
    ["rbxassetid://122365328950491"] = {name = "Blossom Snake", prices = {["default"] = 3.89, ["Ride"] = 26.24, ["Fly|Ride"] = 153.45, ["Neon"] = 30.19, ["Neon|Fly"] = 45.81, ["Neon|Ride"] = 65.63, ["Mega"] = 128.07, ["Mega|Ride"] = 124.69, ["Mega|Fly|Ride"] = 316.98}},
    ["rbxassetid://14360919997"] = {name = "Toasty Red Panda", prices = {["default"] = 15.74, ["Ride"] = 26.25, ["Fly|Ride"] = 78.75, ["Neon"] = 48.82, ["Neon|Ride"] = 307.13, ["Neon|Fly|Ride"] = 129.23, ["Mega"] = 273, ["Mega|Ride"] = 357.2, ["Mega|Fly|Ride"] = 381.23}},
    ["rbxassetid://3181727278"] = {name = "Rabbit", prices = {["default"] = 2.1, ["Fly"] = 31.49, ["Ride"] = 16.68, ["Neon"] = 3.94, ["Neon|Ride"] = 24.94, ["Neon|Fly|Ride"] = 85.32, ["Mega"] = 33.27, ["Mega|Fly"] = 112.21, ["Mega|Ride"] = 99.53, ["Mega|Fly|Ride"] = 141.75}},
    ["rbxassetid://14782579567"] = {name = "Nightmare Owl", prices = {["default"] = 5.2, ["Fly"] = 28.62, ["Ride"] = 21.18, ["Fly|Ride"] = 305.72, ["Neon"] = 59.06, ["Neon|Ride"] = 89.18, ["Neon|Fly|Ride"] = 137.41, ["Mega"] = 525, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 864.94}},
    ["rbxassetid://6498256342"] = {name = "Narwhal", prices = {["default"] = 2.1, ["Fly"] = 27.96, ["Ride"] = 15.58, ["Fly|Ride"] = 39.38, ["Neon"] = 13.13, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 61.85, ["Mega"] = 124.69, ["Mega|Ride"] = 141.91, ["Mega|Fly|Ride"] = 399}},
    ["rbxassetid://9227407648"] = {name = "Ibex", prices = {["default"] = 3.82, ["Ride"] = 24.94, ["Fly|Ride"] = 328.13, ["Neon"] = 36.31, ["Neon|Ride"] = 88.82, ["Mega"] = 282.76}},
    ["rbxassetid://16440727263"] = {name = "Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 28.62, ["Ride"] = 15.73, ["Neon"] = 2.1, ["Neon|Fly"] = 61.85, ["Neon|Ride"] = 15.9, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 10.5, ["Mega|Ride"] = 30.92, ["Mega|Fly|Ride"] = 81.03}},
    ["rbxassetid://10318106327"] = {name = "Yellow Butterfly", prices = {["default"] = 2.1, ["Fly"] = 56.44, ["Ride"] = 25.41, ["Fly|Ride"] = 42.37, ["Neon"] = 12.63, ["Neon|Fly"] = 70.97, ["Neon|Ride"] = 35.07, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 103.69, ["Mega|Ride"] = 98.44, ["Mega|Fly|Ride"] = 209.69}},
    ["rbxassetid://13894169749"] = {name = "Black Kite", prices = {["default"] = 2.1, ["Fly"] = 37.08, ["Ride"] = 21.19, ["Neon"] = 24.38, ["Neon|Fly"] = 68.72, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 137.7, ["Mega"] = 107.63, ["Mega|Fly|Ride"] = 270.38}},
    ["rbxassetid://4506925595"] = {name = "Polar Bear", prices = {["default"] = 98.44, ["Fly"] = 169.29, ["Ride"] = 133.88, ["Fly|Ride"] = 196.88, ["Neon"] = 598.5, ["Neon|Fly"] = 526.32, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 525, ["Mega|Fly|Ride"] = 1835.67}},
    ["rbxassetid://14639006189"] = {name = "Canada Goose", prices = {["default"] = 6.55, ["Fly|Ride"] = 63.56, ["Neon"] = 53.82, ["Neon|Ride"] = 36.03, ["Neon|Fly|Ride"] = 892.81, ["Mega"] = 278.25, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 476.54}},
    ["rbxassetid://5721844402"] = {name = "Triceratops", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 13.13, ["Fly|Ride"] = 49.88, ["Neon"] = 10.39, ["Neon|Fly"] = 153.45, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 129.93, ["Mega"] = 249.38, ["Mega|Ride"] = 259.9, ["Mega|Fly|Ride"] = 297.67}},
    ["rbxassetid://83805820117149"] = {name = "Golden Jaguar", prices = {["default"] = 23.05, ["Ride"] = 81.48, ["Fly|Ride"] = 156.19, ["Neon"] = 66.1, ["Neon|Fly|Ride"] = 282.79, ["Mega"] = 422.54, ["Mega|Ride"] = 426.57, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://13936754497"] = {name = "Pinocchio", prices = {["default"] = 3.66}},
    ["rbxassetid://17059776562"] = {name = "Ankylosaurus", prices = {["default"] = 2.1, ["Ride"] = 36.03, ["Neon"] = 21, ["Neon|Fly|Ride"] = 611.37, ["Mega"] = 272.35, ["Mega|Ride"] = 847.17, ["Mega|Fly|Ride"] = 492.85}},
    ["rbxassetid://3181727813"] = {name = "Horse", prices = {["default"] = 32.82, ["Fly"] = 31.49, ["Ride"] = 28.87, ["Fly|Ride"] = 62.99, ["Neon|Fly"] = 101818.18, ["Neon|Ride"] = 141.91, ["Neon|Fly|Ride"] = 141.92, ["Mega"] = 2117.91, ["Mega|Fly|Ride"] = 1929.38}},
    ["rbxassetid://101098195340953"] = {name = "Mexican Wolf", prices = {["default"] = 2.1, ["Ride"] = 42, ["Neon"] = 2.1, ["Neon|Ride"] = 37.56, ["Neon|Fly|Ride"] = 153.6, ["Mega"] = 20.98, ["Mega|Fly"] = 171.74, ["Mega|Ride"] = 65.01, ["Mega|Fly|Ride"] = 124.68}},
    ["rbxassetid://13894408663"] = {name = "Seagull", prices = {["default"] = 3.65, ["Ride"] = 39.38, ["Neon"] = 44.49, ["Neon|Fly|Ride"] = 215.28, ["Mega"] = 157.5, ["Mega|Fly"] = 382.39, ["Mega|Fly|Ride"] = 350.53}},
    ["rbxassetid://6998403532"] = {name = "Sasquatch", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 17.18, ["Fly|Ride"] = 35.41, ["Neon"] = 11.82, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 30.87, ["Neon|Fly|Ride"] = 62.89, ["Mega"] = 104.77, ["Mega|Ride"] = 123.38, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://108348392849720"] = {name = "Water Opossum", prices = {["default"] = 2.1, ["Ride"] = 65.63, ["Neon"] = 4.59, ["Neon|Ride"] = 23.31, ["Mega"] = 31.14, ["Mega|Ride"] = 71.16, ["Mega|Fly|Ride"] = 232.32}},
    ["rbxassetid://11758575705"] = {name = "Moon Rabbit", prices = {["default"] = 27.57, ["Fly"] = 160.99, ["Ride"] = 92.14, ["Neon"] = 187.69, ["Neon|Fly"] = 565.57, ["Neon|Ride"] = 225.75, ["Neon|Fly|Ride"] = 279.57, ["Mega"] = 905.63, ["Mega|Ride"] = 787.49, ["Mega|Fly|Ride"] = 896.44}},
    ["rbxassetid://15922874831"] = {name = "Roadrunner", prices = {["default"] = 3.93, ["Fly"] = 65.63, ["Ride"] = 25.47, ["Fly|Ride"] = 170.63, ["Neon"] = 137.63, ["Mega"] = 195.99, ["Mega|Ride"] = 247.8, ["Mega|Fly|Ride"] = 981.78}},
    ["rbxassetid://6060988175"] = {name = "Snowman", prices = {["default"] = 2.1, ["Fly"] = 36.03, ["Ride"] = 15.73, ["Fly|Ride"] = 64.14, ["Neon"] = 15.72, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 85.32, ["Mega"] = 220.49, ["Mega|Ride"] = 236.25, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://12720029414"] = {name = "Wood Pigeon", prices = {["default"] = 55.08, ["Fly"] = 433.13, ["Ride"] = 105, ["Neon"] = 420, ["Mega|Ride"] = 1753.5, ["Mega|Fly|Ride"] = 1836.19}},
    ["rbxassetid://136340738568203"] = {name = "Mr Whiskerpips", prices = {["default"] = 43.32, ["Ride"] = 53.82, ["Fly|Ride"] = 89.18, ["Neon"] = 91.88, ["Neon|Ride"] = 88.25, ["Neon|Fly|Ride"] = 163.67, ["Mega"] = 423.59, ["Mega|Ride"] = 261.19, ["Mega|Fly|Ride"] = 310.28}},
    ["rbxassetid://127204329704553"] = {name = "German Shepherd", prices = {["default"] = 62.99, ["Ride"] = 91.88, ["Fly|Ride"] = 254.19, ["Neon"] = 208.69, ["Neon|Ride"] = 230.99, ["Neon|Fly|Ride"] = 375.64, ["Mega"] = 982.72, ["Mega|Ride"] = 1036.72, ["Mega|Fly|Ride"] = 1115.08}},
    ["rbxassetid://99868640713300"] = {name = "Puptune", prices = {["default"] = 22.31, ["Ride"] = 54.15, ["Fly|Ride"] = 143.32, ["Neon"] = 76.13, ["Neon|Ride"] = 98.44, ["Neon|Fly|Ride"] = 298.29, ["Mega"] = 262.5, ["Mega|Ride"] = 287.44, ["Mega|Fly|Ride"] = 446.92}},
    ["rbxassetid://9993276067"] = {name = "2022 Uplift Butterfly", prices = {["default"] = 282.76, ["Fly"] = 38.99, ["Ride"] = 105, ["Fly|Ride"] = 59.85, ["Neon|Ride"] = 141.92, ["Neon|Fly|Ride"] = 211.8, ["Mega"] = 1270.75, ["Mega|Ride"] = 1058.96, ["Mega|Fly|Ride"] = 471.56}},
    ["rbxassetid://136574776317301"] = {name = "Sweetheart Rat", prices = {["default"] = 14.39, ["Fly"] = 141.92, ["Ride"] = 57.74, ["Neon"] = 72.07, ["Neon|Ride"] = 100.95, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 262.5, ["Mega|Ride"] = 259.02, ["Mega|Fly|Ride"] = 477.1}},
    ["rbxassetid://17649489402"] = {name = "Cow Calf", prices = {["default"] = 7.88, ["Fly"] = 32.82, ["Ride"] = 36.03, ["Neon"] = 54.04, ["Neon|Ride"] = 57.89, ["Neon|Fly|Ride"] = 282.76, ["Mega"] = 229.17, ["Mega|Ride"] = 269.07, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://77869404304609"] = {name = "Budgie Witch", prices = {["default"] = 2.1, ["Ride"] = 42.38, ["Fly|Ride"] = 65.63, ["Neon"] = 2.1, ["Neon|Ride"] = 45.81, ["Mega"] = 11.66, ["Mega|Ride"] = 42, ["Mega|Fly|Ride"] = 706.34}},
    ["rbxassetid://111676861947081"] = {name = "The Black Dog", prices = {["default"] = 3.83, ["Ride"] = 23.63, ["Neon"] = 10.5, ["Neon|Fly"] = 105.92, ["Neon|Ride"] = 55.13, ["Mega"] = 113.32, ["Mega|Ride"] = 156.39, ["Mega|Fly|Ride"] = 1058.96}},
    ["rbxassetid://13104122472"] = {name = "Borhyaena Gigantica", prices = {["default"] = 2.1, ["Neon"] = 19.69, ["Neon|Ride"] = 295.32, ["Mega"] = 336}},
    ["rbxassetid://105232492496005"] = {name = "Firefighter Gibbon", prices = {["default"] = 2.1, ["Ride"] = 31.5, ["Neon"] = 17.63, ["Neon|Ride"] = 78.72, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 91.88, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 210.74}},
    ["rbxassetid://3409443514"] = {name = "Elephant", prices = {["default"] = 583.49, ["Ride"] = 677.83, ["Fly|Ride"] = 695.63, ["Neon|Ride"] = 2117.91, ["Neon|Fly|Ride"] = 2016.33, ["Mega|Fly|Ride"] = 5878.95}},
    ["rbxassetid://10137833682"] = {name = "Brown-Chested Pheasant", prices = {["default"] = 8.56, ["Fly"] = 57.21, ["Ride"] = 21, ["Fly|Ride"] = 71, ["Neon"] = 30.96, ["Neon|Ride"] = 259.92, ["Neon|Fly|Ride"] = 76.74, ["Mega"] = 282.76, ["Mega|Ride"] = 279.38, ["Mega|Fly|Ride"] = 320.87}},
    ["rbxassetid://12490691849"] = {name = "Gecko", prices = {["default"] = 6.57, ["Fly"] = 70.88, ["Fly|Ride"] = 70.88, ["Neon"] = 52.5, ["Neon|Fly"] = 315, ["Neon|Ride"] = 76.74, ["Neon|Fly|Ride"] = 108.84, ["Mega"] = 292.28, ["Mega|Ride"] = 221.03, ["Mega|Fly|Ride"] = 336}},
    ["rbxassetid://9913459163"] = {name = "Trapdoor Snail", prices = {["default"] = 2.1, ["Ride"] = 23.23, ["Fly|Ride"] = 317.73, ["Neon"] = 24.36, ["Mega"] = 274.78, ["Mega|Ride"] = 317.7, ["Mega|Fly|Ride"] = 470.54}},
    ["rbxassetid://124413732651376"] = {name = "Gumball Caterpillar", prices = {["default"] = 2.1, ["Fly"] = 31.79, ["Ride"] = 30.73, ["Fly|Ride"] = 97.13, ["Neon"] = 4.86, ["Neon|Ride"] = 28.46, ["Neon|Fly|Ride"] = 95.82, ["Mega"] = 62.99, ["Mega|Fly"] = 169.44, ["Mega|Ride"] = 90.56, ["Mega|Fly|Ride"] = 195.39}},
    ["rbxassetid://96107383056013"] = {name = "Gummy Guana", prices = {["default"] = 2.1, ["Ride"] = 19.07, ["Neon"] = 2.1, ["Neon|Ride"] = 42, ["Mega"] = 17.05, ["Mega|Ride"] = 141.91, ["Mega|Fly|Ride"] = 230.35}},
    ["rbxassetid://3261465951"] = {name = "Blue Egg", prices = {["default"] = 1552.69}},
    ["rbxassetid://11245006051"] = {name = "Therapy Dog", prices = {["default"] = 5.25, ["Ride"] = 42.37, ["Neon"] = 74.15, ["Neon|Ride"] = 141.92, ["Mega"] = 449.54, ["Mega|Ride"] = 446.25, ["Mega|Fly|Ride"] = 1053.07}},
    ["rbxassetid://76323474173289"] = {name = "Kelp Crewmate", prices = {["default"] = 2.1, ["Ride"] = 21.2, ["Neon"] = 7.87, ["Neon|Ride"] = 45.94, ["Mega"] = 40.69, ["Mega|Ride"] = 85.32, ["Mega|Fly|Ride"] = 359}},
    ["rbxassetid://14978701264"] = {name = "Scarecrow Horse", prices = {["default"] = 2.1, ["Fly"] = 42.38, ["Ride"] = 25.22, ["Fly|Ride"] = 426.88, ["Neon"] = 10.5, ["Neon|Fly"] = 42, ["Neon|Ride"] = 87.94, ["Neon|Fly|Ride"] = 73.5, ["Mega"] = 137.68, ["Mega|Ride"] = 137.4, ["Mega|Fly|Ride"] = 168.38}},
    ["rbxassetid://3409443801"] = {name = "Lion", prices = {["default"] = 763.62, ["Fly"] = 757.25, ["Ride"] = 525, ["Fly|Ride"] = 563.07, ["Neon|Ride"] = 1571.07, ["Neon|Fly|Ride"] = 1553.68, ["Mega|Fly|Ride"] = 7022.48}},
    ["rbxassetid://13979014954"] = {name = "Fossa", prices = {["default"] = 6.55, ["Fly"] = 196.88, ["Ride"] = 70.97, ["Neon"] = 39.38, ["Neon|Ride"] = 130.2, ["Mega"] = 211.87, ["Mega|Ride"] = 191.52, ["Mega|Fly|Ride"] = 423.59}},
    ["rbxassetid://137886461285917"] = {name = "Angus Cow", prices = {["default"] = 2.1, ["Ride"] = 61.85, ["Neon"] = 3.94, ["Neon|Ride"] = 24.13, ["Mega"] = 32.82, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 138.74, ["Mega|Fly|Ride"] = 390.77}},
    ["rbxassetid://128343324254978"] = {name = "Blue Cat", prices = {["default"] = 2.1, ["Ride"] = 196.87, ["Neon"] = 2.1, ["Neon|Ride"] = 65.49, ["Mega"] = 18.79, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://79274485636628"] = {name = "Indian Flying Fox", prices = {["default"] = 6.57, ["Fly"] = 61.45, ["Ride"] = 37.65, ["Fly|Ride"] = 127.1, ["Neon"] = 45.54, ["Neon|Ride"] = 106.85, ["Neon|Fly|Ride"] = 158.29, ["Mega"] = 266.86, ["Mega|Ride"] = 274.32, ["Mega|Fly|Ride"] = 275.15}},
    ["rbxassetid://96039704958671"] = {name = "Singularity Pisces", prices = {["default"] = 8.59, ["Neon"] = 705.36, ["Neon|Ride"] = 105.92, ["Neon|Fly|Ride"] = 847.28, ["Mega"] = 428.18, ["Mega|Ride"] = 915.89, ["Mega|Fly|Ride"] = 981.1}},
    ["rbxassetid://12489494348"] = {name = "Komodo Dragon", prices = {["default"] = 3.62, ["Neon"] = 103.8, ["Mega"] = 582.74, ["Mega|Fly|Ride"] = 1221.56}},
    ["rbxassetid://14360919129"] = {name = "Flaming Zebra", prices = {["default"] = 19.29, ["Ride"] = 59.07, ["Fly|Ride"] = 211.83, ["Neon"] = 74.32, ["Neon|Fly"] = 153.45, ["Neon|Ride"] = 114.44, ["Neon|Fly|Ride"] = 282.79, ["Mega"] = 565.49, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 627.38}},
    ["rbxassetid://108242367048842"] = {name = "Honey Badger", prices = {["default"] = 367.5, ["Ride"] = 334.69, ["Fly|Ride"] = 444.83, ["Neon"] = 1708.73, ["Neon|Ride"] = 1312.5, ["Neon|Fly|Ride"] = 1405.69, ["Mega|Fly|Ride"] = 3675}},
    ["rbxassetid://11119262646"] = {name = "Evil Chickatrice", prices = {["default"] = 3.89, ["Fly"] = 39.35, ["Ride"] = 30.18, ["Fly|Ride"] = 236.25, ["Neon"] = 57.75, ["Neon|Ride"] = 99.56, ["Neon|Fly|Ride"] = 153.45, ["Mega|Ride"] = 252.04, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://120631772928905"] = {name = "Subzero Scorpion", prices = {["default"] = 3.86, ["Ride"] = 26.25, ["Fly|Ride"] = 279.01, ["Neon"] = 113.33, ["Neon|Ride"] = 141.92, ["Mega"] = 1270.75, ["Mega|Fly|Ride"] = 1270.75}},
    ["rbxassetid://70394243440806"] = {name = "Ghostly Cat", prices = {["default"] = 6.14, ["Ride"] = 39.38, ["Fly|Ride"] = 198.07, ["Neon"] = 24.36, ["Neon|Ride"] = 69.91, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 171.55, ["Mega|Ride"] = 189.56, ["Mega|Fly|Ride"] = 211.62}},
    ["rbxassetid://108186720416551"] = {name = "Storm Condor", prices = {["default"] = 2.1, ["Ride"] = 28.62, ["Fly|Ride"] = 70.96, ["Neon"] = 6.22, ["Neon|Fly"] = 65.67, ["Neon|Ride"] = 131.25, ["Mega"] = 31.77, ["Mega|Fly"] = 107.63, ["Mega|Ride"] = 75.21}},
    ["rbxassetid://11181152874"] = {name = "Mule", prices = {["default"] = 38.06, ["Ride"] = 105, ["Fly|Ride"] = 141.92, ["Neon"] = 185.27, ["Neon|Ride"] = 422.59, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 2493.75, ["Mega|Ride"] = 1069.3, ["Mega|Fly|Ride"] = 1115.08}},
    ["rbxassetid://94781392732758"] = {name = "Onza", prices = {["default"] = 2.1, ["Fly"] = 70.97, ["Ride"] = 26.23, ["Fly|Ride"] = 219.84, ["Neon"] = 7.88, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 41.99, ["Neon|Fly|Ride"] = 107.63, ["Mega"] = 63, ["Mega|Ride"] = 99.56, ["Mega|Fly|Ride"] = 154.65}},
    ["rbxassetid://102763887893057"] = {name = "Cherub Chipmunk", prices = {["default"] = 2.1, ["Ride"] = 26.23, ["Fly|Ride"] = 141.92, ["Neon"] = 3.92, ["Neon|Ride"] = 36.01, ["Neon|Fly|Ride"] = 143.01, ["Mega"] = 39.38, ["Mega|Ride"] = 152.25, ["Mega|Fly|Ride"] = 211.8}},
    ["rbxassetid://104845330408668"] = {name = "Icy Porcupine", prices = {["default"] = 2.1, ["Ride"] = 45.81, ["Fly|Ride"] = 72.19, ["Neon"] = 6.57, ["Neon|Fly|Ride"] = 472.49, ["Mega"] = 99.56, ["Mega|Ride"] = 82.62, ["Mega|Fly|Ride"] = 210.67}},
    ["rbxassetid://12597275903"] = {name = "White Sand Dollar", prices = {["default"] = 98.44, ["Ride"] = 105, ["Fly|Ride"] = 153.45, ["Neon"] = 423.29, ["Neon|Fly"] = 423.65, ["Neon|Ride"] = 346.5, ["Neon|Fly|Ride"] = 652.98, ["Mega|Fly|Ride"] = 819}},
    ["rbxassetid://9901393350"] = {name = "Irish Water Spaniel", prices = {["default"] = 305.82, ["Ride"] = 312.4, ["Fly|Ride"] = 423.94, ["Neon|Ride"] = 1236.6, ["Neon|Fly|Ride"] = 2260.08, ["Mega"] = 12707.35, ["Mega|Fly|Ride"] = 5953.19}},
    ["rbxassetid://128640048014369"] = {name = "River Otter", prices = {["default"] = 4.5, ["Ride"] = 127.1, ["Neon"] = 15.72, ["Neon|Ride"] = 91.88, ["Mega"] = 108.94, ["Mega|Ride"] = 157.85, ["Mega|Fly|Ride"] = 357}},
    ["rbxassetid://138984599254588"] = {name = "Tree Sasquatch", prices = {["default"] = 2.1, ["Ride"] = 78.75, ["Neon"] = 7.87, ["Neon|Ride"] = 63, ["Mega"] = 75.21, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 259.88}},
    ["rbxassetid://15870220155"] = {name = "Vulture", prices = {["default"] = 3.93, ["Fly"] = 57.21, ["Ride"] = 53.82, ["Fly|Ride"] = 52.5, ["Neon"] = 45.81, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 286.79, ["Mega|Ride"] = 210, ["Mega|Fly|Ride"] = 305.69}},
    ["rbxassetid://7734902490"] = {name = "Halloween Black Mummy Cat", prices = {["default"] = 2.1, ["Ride"] = 21.19, ["Neon"] = 5.25, ["Neon|Ride"] = 27.28, ["Neon|Fly|Ride"] = 63, ["Mega"] = 45.93, ["Mega|Ride"] = 66.94, ["Mega|Fly|Ride"] = 180.03}},
    ["rbxassetid://116677376014234"] = {name = "Sunflower Friend", prices = {["default"] = 2.1, ["Neon"] = 7.76, ["Mega"] = 34.23, ["Mega|Fly|Ride"] = 989.63}},
    ["rbxassetid://13186022212"] = {name = "Grinmoire", prices = {["default"] = 2.1, ["Fly"] = 57.31, ["Ride"] = 19.08, ["Fly|Ride"] = 45.81, ["Neon"] = 3.89, ["Neon|Ride"] = 28.86, ["Neon|Fly|Ride"] = 129.94, ["Mega"] = 30.19, ["Mega|Ride"] = 41.32, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://11119263014"] = {name = "Chickatrice", prices = {["default"] = 2.1, ["Fly"] = 39.37, ["Ride"] = 16.96, ["Fly|Ride"] = 49.88, ["Neon"] = 24.65, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 78.58, ["Mega"] = 218.68, ["Mega|Ride"] = 111.34, ["Mega|Fly|Ride"] = 134.5}},
    ["rbxassetid://13104110160"] = {name = "Blue Ringed Octopus", prices = {["default"] = 57.75, ["Fly"] = 96.38, ["Ride"] = 59.07, ["Fly|Ride"] = 157.5, ["Neon"] = 135.58, ["Neon|Ride"] = 199.5, ["Neon|Fly|Ride"] = 214.12, ["Mega"] = 456.58, ["Mega|Ride"] = 498.75, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://16088265753"] = {name = "Flaming Fox", prices = {["default"] = 73.5, ["Fly"] = 122.88, ["Ride"] = 96.39, ["Fly|Ride"] = 141210.44, ["Neon|Ride"] = 354.81, ["Neon|Fly|Ride"] = 458, ["Mega|Ride"] = 1380.88, ["Mega|Fly|Ride"] = 1288.95}},
    ["rbxassetid://84105347355723"] = {name = "Gibbon", prices = {["default"] = 2.1, ["Ride"] = 19.29, ["Fly|Ride"] = 105, ["Neon"] = 3.65, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 228.37, ["Mega"] = 36.75, ["Mega|Ride"] = 76.13, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://9543194411"] = {name = "Swordfish", prices = {["default"] = 2.1, ["Fly"] = 17.09, ["Ride"] = 13.13, ["Fly|Ride"] = 35.4, ["Neon"] = 2.63, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 90.57, ["Mega"] = 26.23, ["Mega|Fly"] = 157.5, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://11706157391"] = {name = "Steppe Lion", prices = {["default"] = 3.92, ["Ride"] = 57.21, ["Fly|Ride"] = 1312.5, ["Neon"] = 59.05, ["Neon|Ride"] = 423.65, ["Mega"] = 461.18, ["Mega|Ride"] = 417.38, ["Mega|Fly|Ride"] = 635.92}},
    ["rbxassetid://18119064023"] = {name = "Bald Eagle", prices = {["default"] = 211.8, ["Fly"] = 353.75, ["Ride"] = 423.94, ["Fly|Ride"] = 278.56, ["Neon|Ride"] = 1270.9, ["Neon|Fly|Ride"] = 1412.82, ["Mega|Fly|Ride"] = 5294.72}},
    ["rbxassetid://6060991172"] = {name = "Lynx", prices = {["default"] = 15.75, ["Fly"] = 209.9, ["Ride"] = 42.38, ["Fly|Ride"] = 72.17, ["Neon"] = 148.32, ["Neon|Ride"] = 241.48, ["Neon|Fly|Ride"] = 282.68, ["Mega|Ride"] = 590.63, ["Mega|Fly|Ride"] = 840.81}},
    ["rbxassetid://10614198346"] = {name = "Pomeranian", prices = {["default"] = 2.1, ["Ride"] = 21.2, ["Neon"] = 6.57, ["Neon|Ride"] = 37.07, ["Neon|Fly|Ride"] = 84.74, ["Mega"] = 60.38, ["Mega|Ride"] = 109.73, ["Mega|Fly|Ride"] = 237.13}},
    ["rbxassetid://13663102008"] = {name = "Angler Fish", prices = {["default"] = 2.1, ["Fly"] = 211.62, ["Ride"] = 65.63, ["Neon"] = 141.92, ["Neon|Ride"] = 211.83, ["Mega"] = 283.5}},
    ["rbxassetid://5067925193"] = {name = "Toy Monkey", prices = {["default"] = 42, ["Fly"] = 256.68, ["Ride"] = 79.45, ["Fly|Ride"] = 131.25, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 198.07, ["Mega"] = 2541.49, ["Mega|Ride"] = 2100, ["Mega|Fly|Ride"] = 730.69}},
    ["rbxassetid://15698960105"] = {name = "Kookaburra", prices = {["default"] = 63.08, ["Fly"] = 153.45, ["Ride"] = 71.53, ["Fly|Ride"] = 117.15, ["Neon"] = 279.61, ["Neon|Ride"] = 458, ["Neon|Fly|Ride"] = 433.13, ["Mega"] = 3106.95, ["Mega|Fly|Ride"] = 2100}},
    ["rbxassetid://14266900917"] = {name = "Ring-tailed Lemur", prices = {["default"] = 293.04, ["Fly"] = 504.13, ["Ride"] = 294, ["Fly|Ride"] = 423.65, ["Neon"] = 1130.05, ["Neon|Ride"] = 980.72, ["Neon|Fly|Ride"] = 1181.25, ["Mega"] = 4942.1, ["Mega|Fly|Ride"] = 3883.16}},
    ["rbxassetid://10467419131"] = {name = "Leopard Cat", prices = {["default"] = 9.93, ["Ride"] = 81.46, ["Neon"] = 93.19, ["Neon|Ride"] = 143.17, ["Mega"] = 364.88, ["Mega|Ride"] = 374.07, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://6498256485"] = {name = "Crab", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 15.75, ["Fly|Ride"] = 61.85, ["Neon"] = 11.47, ["Neon|Fly"] = 70.97, ["Neon|Ride"] = 34.36, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 99.56, ["Mega|Ride"] = 90.56, ["Mega|Fly|Ride"] = 163.09}},
    ["rbxassetid://5721843587"] = {name = "Glyptodon", prices = {["default"] = 2.63, ["Fly"] = 39.38, ["Ride"] = 19.29, ["Fly|Ride"] = 82.63, ["Neon"] = 19.69, ["Neon|Ride"] = 52.68, ["Neon|Fly|Ride"] = 153.45, ["Mega"] = 149.63, ["Mega|Ride"] = 182.44, ["Mega|Fly|Ride"] = 226.37}},
    ["rbxassetid://13979141397"] = {name = "Giant Anteater", prices = {["default"] = 286.98, ["Ride"] = 336.07, ["Fly|Ride"] = 366.72, ["Neon"] = 1312.5, ["Neon|Ride"] = 1312.5, ["Neon|Fly|Ride"] = 1774.5, ["Mega|Fly|Ride"] = 5800.93}},
    ["rbxassetid://109730629255705"] = {name = "Ruddy Duck", prices = {["default"] = 2.1, ["Neon"] = 6.2, ["Neon|Fly|Ride"] = 118125, ["Mega"] = 39.35, ["Mega|Ride"] = 137.4}},
    ["rbxassetid://6498259006"] = {name = "Clownfish", prices = {["default"] = 3.92, ["Fly"] = 13.13, ["Ride"] = 15.88, ["Fly|Ride"] = 44.63, ["Neon"] = 23.63, ["Neon|Ride"] = 42.35, ["Neon|Fly|Ride"] = 97.13, ["Mega"] = 144.38, ["Mega|Ride"] = 211.8, ["Mega|Fly|Ride"] = 183.19}},
    ["rbxassetid://11758569695"] = {name = "Amami Rabbit", prices = {["default"] = 17.07, ["Ride"] = 99.47, ["Fly|Ride"] = 282.79, ["Neon"] = 153.67, ["Neon|Ride"] = 154.59, ["Neon|Fly|Ride"] = 498.75, ["Mega"] = 531.15, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 612.08}},
    ["rbxassetid://11505509482"] = {name = "Ice Wolf", prices = {["default"] = 65.58, ["Fly"] = 99.57, ["Ride"] = 70.93, ["Fly|Ride"] = 91.88, ["Neon|Ride"] = 551.25, ["Neon|Fly|Ride"] = 378, ["Mega|Fly|Ride"] = 1768.46}},
    ["rbxassetid://9994480266"] = {name = "Royal Palace Spaniel", prices = {["default"] = 18.34, ["Fly"] = 76.71, ["Ride"] = 26.24, ["Fly|Ride"] = 45.91, ["Neon"] = 153.45, ["Neon|Ride"] = 132.57, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 875.44, ["Mega|Fly|Ride"] = 550.67}},
    ["rbxassetid://100897154120273"] = {name = "Clumpty", prices = {["default"] = 2.1, ["Ride"] = 56.54, ["Neon"] = 2.1, ["Neon|Ride"] = 30.18, ["Mega"] = 19.69, ["Mega|Fly|Ride"] = 446.51}},
    ["rbxassetid://11108831285"] = {name = "Ocelot", prices = {["default"] = 2.1, ["Fly"] = 22.92, ["Ride"] = 19.69, ["Neon"] = 2.1, ["Neon|Ride"] = 39.37, ["Neon|Fly|Ride"] = 66.42, ["Mega"] = 15.74, ["Mega|Ride"] = 69.57, ["Mega|Fly|Ride"] = 97.7}},
    ["rbxassetid://99323773370664"] = {name = "Dire Wolf", prices = {["default"] = 6.38, ["Ride"] = 38.07, ["Fly|Ride"] = 153.45, ["Neon"] = 11.65, ["Neon|Fly"] = 61.71, ["Neon|Ride"] = 60.12, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 141.75, ["Mega|Fly"] = 305.69, ["Mega|Ride"] = 153.57, ["Mega|Fly|Ride"] = 247.12}},
    ["rbxassetid://17649307413"] = {name = "Mini Pig", prices = {["default"] = 1938.57, ["Fly"] = 2060.63, ["Ride"] = 1837.5, ["Fly|Ride"] = 1949.06, ["Neon"] = 6778.08, ["Neon|Ride"] = 5822.8, ["Neon|Fly|Ride"] = 5458.48, ["Mega|Fly|Ride"] = 13636.88}},
    ["rbxassetid://12720029753"] = {name = "Border Collie", prices = {["default"] = 593.02, ["Fly"] = 1050, ["Ride"] = 817.62, ["Fly|Ride"] = 889.52, ["Neon"] = 2012.26, ["Neon|Ride"] = 1522.5, ["Neon|Fly|Ride"] = 2099.1, ["Mega"] = 13738.11, ["Mega|Fly|Ride"] = 21178.88}},
    ["rbxassetid://4440866760"] = {name = "Pig", prices = {["default"] = 377.3, ["Fly"] = 519.84, ["Ride"] = 456.75, ["Fly|Ride"] = 426.57, ["Neon"] = 721.88, ["Neon|Fly"] = 1443.75, ["Neon|Ride"] = 630, ["Neon|Fly|Ride"] = 918.75, ["Mega|Fly|Ride"] = 2559.38}},
    ["rbxassetid://4506925854"] = {name = "Arctic Fox", prices = {["default"] = 282.76, ["Fly"] = 341.25, ["Ride"] = 316.32, ["Fly|Ride"] = 451.5, ["Neon"] = 909.56, ["Neon|Fly"] = 840.42, ["Neon|Ride"] = 797.13, ["Neon|Fly|Ride"] = 741.57, ["Mega|Ride"] = 3176.84, ["Mega|Fly|Ride"] = 2362.5}},
    ["rbxassetid://11758575618"] = {name = "Black Moon Bear", prices = {["default"] = 2.1, ["Fly"] = 39.37, ["Ride"] = 15.74, ["Fly|Ride"] = 66.94, ["Neon"] = 8.49, ["Neon|Fly"] = 153.45, ["Neon|Ride"] = 21.77, ["Neon|Fly|Ride"] = 141.92, ["Mega"] = 75.21, ["Mega|Ride"] = 68.71, ["Mega|Fly|Ride"] = 145.57}},
    ["rbxassetid://15547272520"] = {name = "Christmas Pudding Pup", prices = {["default"] = 150.93, ["Fly"] = 211.83, ["Ride"] = 170.63, ["Fly|Ride"] = 238.1, ["Neon"] = 536.96, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 525, ["Mega"] = 3812.21, ["Mega|Ride"] = 2510.78, ["Mega|Fly|Ride"] = 2493.75}},
    ["rbxassetid://78519945248690"] = {name = "Zombie Chick", prices = {["default"] = 2.1, ["Fly"] = 65.62, ["Ride"] = 24.38, ["Neon"] = 6.57, ["Neon|Ride"] = 42.37, ["Neon|Fly|Ride"] = 113.19, ["Mega"] = 51.19, ["Mega|Ride"] = 87.94, ["Mega|Fly|Ride"] = 190.32}},
    ["rbxassetid://10357178561"] = {name = "Ibis", prices = {["default"] = 2.1, ["Fly"] = 21.19, ["Ride"] = 18, ["Fly|Ride"] = 48.72, ["Neon"] = 6.38, ["Neon|Ride"] = 33.91, ["Neon|Fly|Ride"] = 63.35, ["Mega"] = 143.35, ["Mega|Fly"] = 142.97, ["Mega|Ride"] = 135.56, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://96759122303055"] = {name = "Clubtail Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 57.75, ["Neon"] = 3.93, ["Neon|Ride"] = 76.74, ["Neon|Fly|Ride"] = 113.08, ["Mega"] = 19.67, ["Mega|Ride"] = 71.51}},
    ["rbxassetid://12778628897"] = {name = "Karate Gorilla", prices = {["default"] = 39.25, ["Fly|Ride"] = 209.99, ["Neon"] = 273, ["Neon|Ride"] = 203.44, ["Mega"] = 2117.91, ["Mega|Ride"] = 722.22, ["Mega|Fly|Ride"] = 721.88}},
    ["rbxassetid://13104121371"] = {name = "Poison Dart Frog", prices = {["default"] = 2.1, ["Fly"] = 65.55, ["Ride"] = 25.72, ["Neon"] = 27.57, ["Neon|Fly|Ride"] = 184.3, ["Mega"] = 99.56, ["Mega|Ride"] = 205.46}},
    ["rbxassetid://71881209536633"] = {name = "Humbug", prices = {["default"] = 2.1, ["Ride"] = 53.82, ["Neon"] = 3.2, ["Neon|Fly"] = 40.25, ["Neon|Ride"] = 28.61, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 19.26, ["Mega|Ride"] = 99.56, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://11109314958"] = {name = "Ghost Wolf", prices = {["default"] = 2.1, ["Fly"] = 32.82, ["Ride"] = 19.69, ["Fly|Ride"] = 49.73, ["Neon"] = 6.57, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 22.92, ["Neon|Fly|Ride"] = 61.85, ["Mega"] = 56.44, ["Mega|Fly"] = 105, ["Mega|Ride"] = 87.94, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://16088267136"] = {name = "Wildfire Hawk", prices = {["default"] = 3.93, ["Fly"] = 42.38, ["Ride"] = 25.4, ["Fly|Ride"] = 68.72, ["Neon"] = 9.16, ["Neon|Ride"] = 47.25, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 208.95, ["Mega|Ride"] = 406.65, ["Mega|Fly|Ride"] = 1004.07}},
    ["rbxassetid://16898328648"] = {name = "Preppy Capuchin Monkey", prices = {["default"] = 2.63, ["Ride"] = 28.6, ["Neon"] = 112.23, ["Neon|Ride"] = 57.21, ["Mega"] = 353.7, ["Mega|Ride"] = 550.67, ["Mega|Fly|Ride"] = 396.05}},
    ["rbxassetid://15921713413"] = {name = "Thorny Devil", prices = {["default"] = 2.1, ["Ride"] = 31.49, ["Fly|Ride"] = 211.83, ["Neon"] = 29.58, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 687.01, ["Mega"] = 494.54, ["Mega|Ride"] = 459.38}},
    ["rbxassetid://16441364976"] = {name = "Gold Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 20.11, ["Fly|Ride"] = 84, ["Neon"] = 3.14, ["Neon|Ride"] = 104.21, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 45.54, ["Mega|Fly"] = 99.56, ["Mega|Ride"] = 124.95, ["Mega|Fly|Ride"] = 196.93}},
    ["rbxassetid://8077189117"] = {name = "Puffin", prices = {["default"] = 104.99, ["Fly"] = 282.79, ["Ride"] = 128.61, ["Fly|Ride"] = 244.69, ["Neon"] = 721.88, ["Neon|Ride"] = 536.96, ["Neon|Fly|Ride"] = 705.36, ["Mega"] = 8471.56, ["Mega|Fly|Ride"] = 2893.05}},
    ["rbxassetid://8663441120"] = {name = "Lunar Tiger", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 13.7, ["Fly|Ride"] = 31.5, ["Neon"] = 3.47, ["Neon|Ride"] = 23.31, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 50.29, ["Mega|Fly"] = 141.91, ["Mega|Ride"] = 46.6, ["Mega|Fly|Ride"] = 118.13}},
    ["rbxassetid://17174216294"] = {name = "Skunk", prices = {["default"] = 2.63, ["Ride"] = 42.37, ["Neon"] = 45.94, ["Neon|Ride"] = 141.92, ["Mega"] = 298.04, ["Mega|Ride"] = 288.75, ["Mega|Fly|Ride"] = 457.95}},
    ["rbxassetid://13981141292"] = {name = "Kiwi", prices = {["default"] = 30.19, ["Ride"] = 51.96, ["Neon"] = 199.5, ["Neon|Ride"] = 355.69, ["Neon|Fly|Ride"] = 418.35, ["Mega"] = 740.73, ["Mega|Ride"] = 682.49, ["Mega|Fly|Ride"] = 826.88}},
    ["rbxassetid://3409443617"] = {name = "Meerkat", prices = {["default"] = 204.75, ["Ride"] = 249.14, ["Fly|Ride"] = 396.11, ["Neon"] = 735, ["Neon|Ride"] = 721.88, ["Neon|Fly|Ride"] = 1128.99, ["Mega|Fly|Ride"] = 2810.46}},
    ["rbxassetid://99042906016947"] = {name = "Seafoam Butterfly", prices = {["Neon"] = 109.33, ["Neon|Fly|Ride"] = 282.79, ["Mega"] = 287.44, ["Mega|Ride"] = 406.88, ["Mega|Fly|Ride"] = 1270.75}},
    ["rbxassetid://15504847683"] = {name = "Gingerbread Hare", prices = {["default"] = 10.59, ["Fly"] = 47.25, ["Ride"] = 63.56, ["Fly|Ride"] = 282.79, ["Neon"] = 111.57, ["Neon|Ride"] = 491.7, ["Neon|Fly|Ride"] = 282.79, ["Mega"] = 663.98, ["Mega|Ride"] = 338.91, ["Mega|Fly|Ride"] = 483.67}},
    ["rbxassetid://15302316802"] = {name = "Peppermint Penguin", prices = {["default"] = 1084.17, ["Fly"] = 1145, ["Ride"] = 1050, ["Fly|Ride"] = 1155, ["Neon|Ride"] = 3675, ["Neon|Fly|Ride"] = 3213, ["Mega|Fly|Ride"] = 11812.5}},
    ["rbxassetid://10318106124"] = {name = "Scarlet Butterfly", prices = {["default"] = 7.24, ["Fly"] = 43.31, ["Ride"] = 19.07, ["Fly|Ride"] = 51.85, ["Neon"] = 27.56, ["Neon|Fly"] = 61.85, ["Neon|Ride"] = 53.83, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 325.12, ["Mega|Ride"] = 182.15, ["Mega|Fly|Ride"] = 252.04}},
    ["rbxassetid://14145989411"] = {name = "Toy Poodle", prices = {["default"] = 3.82, ["Fly"] = 13979.78, ["Ride"] = 45.94, ["Neon"] = 26.25, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 144.74, ["Mega"] = 216.25, ["Mega|Ride"] = 176.86, ["Mega|Fly|Ride"] = 409.5}},
    ["rbxassetid://82833859118891"] = {name = "Snowy Mammoth", prices = {["default"] = 2.1, ["Ride"] = 20.31, ["Fly|Ride"] = 56.44, ["Neon"] = 6.57, ["Neon|Ride"] = 42.53, ["Neon|Fly|Ride"] = 211.83, ["Mega"] = 93.19, ["Mega|Ride"] = 110.15, ["Mega|Fly|Ride"] = 278.02}},
    ["rbxassetid://12917346501"] = {name = "Happy Duckling", prices = {["default"] = 17.11, ["Fly"] = 43.32, ["Ride"] = 39.38, ["Fly|Ride"] = 111.95, ["Neon"] = 78.74, ["Neon|Ride"] = 95.82, ["Neon|Fly|Ride"] = 197.3, ["Mega"] = 379.39, ["Mega|Ride"] = 452.23, ["Mega|Fly|Ride"] = 462.77}},
    ["rbxassetid://7064993901"] = {name = "2021 Uplift Butterfly", prices = {["default"] = 2.63, ["Fly"] = 28.6, ["Ride"] = 22.52, ["Fly|Ride"] = 44.83, ["Neon"] = 24.94, ["Neon|Ride"] = 30.93, ["Neon|Fly|Ride"] = 72.19, ["Mega"] = 265.8, ["Mega|Ride"] = 133.44, ["Mega|Fly|Ride"] = 179.61}},
    ["rbxassetid://10926054144"] = {name = "Slug", prices = {["default"] = 2.1, ["Ride"] = 27.78, ["Neon"] = 10.5, ["Neon|Fly"] = 31.5, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 57.75, ["Mega"] = 114.85, ["Mega|Ride"] = 127.32}},
    ["rbxassetid://11571113906"] = {name = "Glacier Moth", prices = {["default"] = 115.5, ["Ride"] = 190.97, ["Fly|Ride"] = 262.5, ["Neon|Fly"] = 915.99, ["Neon|Ride"] = 915.99, ["Neon|Fly|Ride"] = 735, ["Mega|Fly|Ride"] = 3946.7}},
    ["rbxassetid://73641371341710"] = {name = "Ice Cube", prices = {["default"] = 2.1, ["Fly"] = 99.53, ["Ride"] = 31.77, ["Neon"] = 6.56, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 262.49, ["Mega"] = 65.63, ["Mega|Ride"] = 94.86, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://13077767764"] = {name = "Eel", prices = {["default"] = 3.94, ["Fly"] = 42.38, ["Ride"] = 21.2, ["Neon"] = 20.63, ["Neon|Ride"] = 282.79, ["Mega"] = 164.07, ["Mega|Ride"] = 163.7, ["Mega|Fly|Ride"] = 397.69}},
    ["rbxassetid://134995672989153"] = {name = "Hammerhead Shark", prices = {["default"] = 6.13, ["Fly"] = 49.8, ["Ride"] = 112.28, ["Neon"] = 59.07, ["Neon|Ride"] = 139.81, ["Neon|Fly|Ride"] = 214.1, ["Mega"] = 99.41, ["Mega|Ride"] = 90.57, ["Mega|Fly|Ride"] = 256.14}},
    ["rbxassetid://15555939727"] = {name = "Snow Monkey", prices = {["default"] = 105, ["Fly"] = 196.77, ["Ride"] = 164.07, ["Fly|Ride"] = 317.73, ["Neon"] = 423.65, ["Neon|Ride"] = 490.06, ["Neon|Fly|Ride"] = 523.69, ["Mega"] = 2117.91, ["Mega|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 1508.07}},
    ["rbxassetid://11758575992"] = {name = "Water Rabbit", prices = {["default"] = 27.57, ["Ride"] = 282.79, ["Fly|Ride"] = 113.35, ["Neon"] = 138.75, ["Neon|Ride"] = 229.01, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 504.58, ["Mega|Ride"] = 559.14, ["Mega|Fly|Ride"] = 586.67}},
    ["rbxassetid://90987982535884"] = {name = "Great Pyrenees", prices = {["default"] = 20.88, ["Ride"] = 45.91, ["Fly|Ride"] = 66.94, ["Neon"] = 103.69, ["Neon|Ride"] = 103.69, ["Neon|Fly|Ride"] = 260.55, ["Mega"] = 389.82, ["Mega|Ride"] = 456.75, ["Mega|Fly|Ride"] = 465.94}},
    ["rbxassetid://84560154336174"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Neon"] = 3.93, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 33.1, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 274.8}},
    ["rbxassetid://4506847061"] = {name = "Reindeer", prices = {["default"] = 52.19, ["Fly"] = 93.19, ["Ride"] = 91.88, ["Fly|Ride"] = 170.63, ["Neon"] = 236.25, ["Neon|Fly"] = 262.77, ["Neon|Ride"] = 281.54, ["Neon|Fly|Ride"] = 269.07, ["Mega|Fly|Ride"] = 721.88}},
    ["rbxassetid://98687388677942"] = {name = "Moonpine", prices = {["default"] = 2.1, ["Fly"] = 19.07, ["Ride"] = 21.2, ["Neon"] = 6.57, ["Neon|Ride"] = 23.31, ["Mega"] = 41.08, ["Mega|Ride"] = 98.44}},
    ["rbxassetid://11109032702"] = {name = "Green Amazon", prices = {["default"] = 17.83, ["Fly"] = 30.91, ["Ride"] = 30.92, ["Fly|Ride"] = 84.74, ["Neon"] = 101.91, ["Neon|Ride"] = 102.89, ["Neon|Fly|Ride"] = 156.76, ["Mega|Fly"] = 847.17, ["Mega|Ride"] = 515.19, ["Mega|Fly|Ride"] = 418.3}},
    ["rbxassetid://3743730108"] = {name = "Black Panther", prices = {["default"] = 68.25, ["Ride"] = 98.66, ["Fly|Ride"] = 140.41, ["Neon"] = 423.65, ["Neon|Ride"] = 445.35, ["Neon|Fly|Ride"] = 472.5, ["Mega|Ride"] = 1978.12, ["Mega|Fly|Ride"] = 1254.75}},
    ["rbxassetid://3181727398"] = {name = "Chocolate Labrador", prices = {["default"] = 2.1, ["Fly"] = 42.38, ["Ride"] = 16.62, ["Fly|Ride"] = 47.25, ["Neon"] = 2.1, ["Neon|Fly"] = 22.92, ["Neon|Ride"] = 19.07, ["Neon|Fly|Ride"] = 44.63, ["Mega"] = 18.38, ["Mega|Ride"] = 22.32, ["Mega|Fly|Ride"] = 113.32}},
    ["rbxassetid://134636987874448"] = {name = "Nebula Snake", prices = {["default"] = 3.94, ["Ride"] = 39.38, ["Fly|Ride"] = 705.64, ["Neon"] = 14.42, ["Neon|Ride"] = 89.25, ["Neon|Fly|Ride"] = 144.29, ["Mega"] = 169.31, ["Mega|Ride"] = 194.86, ["Mega|Fly|Ride"] = 235.93}},
    ["rbxassetid://13104122150"] = {name = "Hippo", prices = {["default"] = 19.69, ["Ride"] = 63.56, ["Fly|Ride"] = 110.15, ["Neon"] = 85.32, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 229.69, ["Mega"] = 460.51, ["Mega|Ride"] = 461.91, ["Mega|Fly|Ride"] = 557.02}},
    ["rbxassetid://103821295208934"] = {name = "Black Rhino", prices = {["default"] = 2.1, ["Ride"] = 21, ["Fly|Ride"] = 211.83, ["Neon"] = 2.1, ["Neon|Ride"] = 26.25, ["Mega"] = 15.74, ["Mega|Ride"] = 44.35, ["Mega|Fly|Ride"] = 2540.42}},
    ["rbxassetid://14782580070"] = {name = "Undead Elk", prices = {["default"] = 2.63, ["Fly"] = 210, ["Ride"] = 16.72, ["Fly|Ride"] = 141.92, ["Neon"] = 21, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 278.24, ["Mega"] = 210, ["Mega|Fly"] = 787.5, ["Mega|Ride"] = 305.69, ["Mega|Fly|Ride"] = 423.59}},
    ["rbxassetid://8566683782"] = {name = "Giant Blue Scarab", prices = {["default"] = 14.42, ["Ride"] = 32.82, ["Fly|Ride"] = 107.63, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 288.75, ["Mega|Ride"] = 350.53, ["Mega|Fly|Ride"] = 1225.24}},
    ["rbxassetid://14850232913"] = {name = "Cute-A-Cabra", prices = {["default"] = 2.1, ["Ride"] = 16.85, ["Fly|Ride"] = 77.68, ["Neon"] = 25.43, ["Neon|Ride"] = 77.44, ["Mega"] = 124.1, ["Mega|Ride"] = 160.97, ["Mega|Fly|Ride"] = 242.1}},
    ["rbxassetid://15508248825"] = {name = "Eggnog Dog", prices = {["default"] = 13.13, ["Fly"] = 2118.16, ["Ride"] = 103.68, ["Fly|Ride"] = 279.61, ["Neon"] = 65.63, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 422.59, ["Mega"] = 275.35, ["Mega|Ride"] = 452.23, ["Mega|Fly|Ride"] = 743.39}},
    ["rbxassetid://17822797244"] = {name = "Orange Betta Fish", prices = {["default"] = 2.1, ["Ride"] = 70.96, ["Fly|Ride"] = 141.91, ["Neon"] = 7.82, ["Neon|Ride"] = 21.2, ["Neon|Fly|Ride"] = 99.57, ["Mega"] = 70.88, ["Mega|Ride"] = 87.14, ["Mega|Fly|Ride"] = 182.15}},
    ["rbxassetid://9922274393"] = {name = "Retired Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://103431939950304"] = {name = "Pink Dog", prices = {["default"] = 2.1, ["Ride"] = 57.21, ["Neon"] = 3.93, ["Neon|Ride"] = 105.92, ["Neon|Fly|Ride"] = 687.01, ["Mega"] = 32.84, ["Mega|Fly|Ride"] = 354.38}},
    ["rbxassetid://15227882502"] = {name = "Christmas Future Egg", prices = {["default"] = 27.56}},
    ["rbxassetid://12597276740"] = {name = "Red Sand Dollar", prices = {["default"] = 78.38, ["Fly"] = 102.38, ["Ride"] = 70.19, ["Fly|Ride"] = 118.11, ["Neon"] = 393.75, ["Neon|Ride"] = 281.73, ["Neon|Fly|Ride"] = 611.44, ["Mega|Ride"] = 1125.68, ["Mega|Fly|Ride"] = 804.3}},
    ["rbxassetid://136447612467002"] = {name = "Glyptodon Ducky", prices = {["default"] = 2.1, ["Fly|Ride"] = 140.44, ["Neon"] = 2.1, ["Neon|Ride"] = 52.49, ["Mega"] = 17.07, ["Mega|Ride"] = 129.39, ["Mega|Fly|Ride"] = 253.03}},
    ["rbxassetid://101033810950061"] = {name = "Sea Slug", prices = {["default"] = 535.48, ["Ride"] = 748.13, ["Fly|Ride"] = 1260.31, ["Neon"] = 4235.24, ["Neon|Fly|Ride"] = 2541.49, ["Mega"] = 16943.12, ["Mega|Fly|Ride"] = 8339.2}},
    ["rbxassetid://14353536658"] = {name = "Birthday Butterfly 2023", prices = {["default"] = 5.24, ["Fly"] = 52.97, ["Ride"] = 26.25, ["Fly|Ride"] = 77.87, ["Mega|Fly|Ride"] = 565.04}},
    ["rbxassetid://9938967851"] = {name = "Tan Chow-Chow", prices = {["default"] = 3.92, ["Fly"] = 89.12, ["Ride"] = 16.52, ["Fly|Ride"] = 53.81, ["Neon"] = 15.74, ["Neon|Ride"] = 39.37, ["Neon|Fly|Ride"] = 85.32, ["Mega"] = 125.99, ["Mega|Ride"] = 103.68, ["Mega|Fly|Ride"] = 241.45}},
    ["rbxassetid://14448124117"] = {name = "Chipmunk", prices = {["default"] = 27.56, ["Ride"] = 42.71, ["Fly|Ride"] = 144.05, ["Neon"] = 65.63, ["Neon|Ride"] = 122.88, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 418.3, ["Mega|Ride"] = 406.88, ["Mega|Fly|Ride"] = 452.82}},
    ["rbxassetid://13104108894"] = {name = "Lammergeier", prices = {["default"] = 3.5, ["Fly"] = 53.38, ["Ride"] = 21.2, ["Fly|Ride"] = 131.25, ["Neon"] = 141.92, ["Mega"] = 134.5, ["Mega|Fly|Ride"] = 708.75}},
    ["rbxassetid://14446659851"] = {name = "Raccoon", prices = {["default"] = 11.1, ["Neon"] = 74.52, ["Neon|Fly"] = 28102.52, ["Neon|Ride"] = 137.41, ["Neon|Fly|Ride"] = 551.25, ["Mega"] = 415.02, ["Mega|Ride"] = 453.25, ["Mega|Fly|Ride"] = 516.48}},
    ["rbxassetid://84477079324217"] = {name = "Peachick", prices = {["default"] = 2.6, ["Fly"] = 105, ["Ride"] = 21.2, ["Neon"] = 30.94, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 183.21, ["Mega"] = 195.57, ["Mega|Ride"] = 328.63, ["Mega|Fly|Ride"] = 244.08}},
    ["rbxassetid://9718162456"] = {name = "Donkey", prices = {["default"] = 2.1, ["Ride"] = 15.75, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 12.62, ["Neon|Fly|Ride"] = 48.57, ["Mega"] = 11.37, ["Mega|Fly"] = 66.41, ["Mega|Ride"] = 30.92, ["Mega|Fly|Ride"] = 82.69}},
    ["rbxassetid://93800993117604"] = {name = "Love Bird", prices = {["default"] = 8.54, ["Fly"] = 70.97, ["Ride"] = 25.72, ["Fly|Ride"] = 99.57, ["Neon"] = 55.13, ["Neon|Fly"] = 382.44, ["Neon|Ride"] = 88.98, ["Neon|Fly|Ride"] = 229.01, ["Mega"] = 148.32, ["Mega|Ride"] = 149.43, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://13665143675"] = {name = "Lion Cub", prices = {["default"] = 284.8, ["Ride"] = 376.69, ["Fly|Ride"] = 393.75, ["Neon"] = 1480.5, ["Neon|Ride"] = 1050, ["Neon|Fly|Ride"] = 1050, ["Mega|Ride"] = 8883.98, ["Mega|Fly|Ride"] = 3806.24}},
    ["rbxassetid://13883284001"] = {name = "Ice Cream Hermit Crab", prices = {["default"] = 90.57, ["Ride"] = 124.99, ["Fly|Ride"] = 262.5, ["Neon"] = 423.65, ["Neon|Ride"] = 794.63, ["Mega"] = 2115.68, ["Mega|Ride"] = 2012, ["Mega|Fly|Ride"] = 1702.47}},
    ["rbxassetid://8938701212"] = {name = "Woodpecker", prices = {["default"] = 2.1, ["Fly"] = 40.01, ["Ride"] = 17.07, ["Fly|Ride"] = 39.37, ["Neon"] = 9.19, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 153.45, ["Mega|Fly"] = 210.74, ["Mega|Ride"] = 153.42, ["Mega|Fly|Ride"] = 156.74}},
    ["rbxassetid://4800190034"] = {name = "Toucan", prices = {["default"] = 2.1, ["Fly"] = 16.89, ["Ride"] = 15.7, ["Fly|Ride"] = 42.38, ["Neon"] = 5.25, ["Neon|Fly"] = 38.59, ["Neon|Ride"] = 19.67, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 99.56, ["Mega|Fly"] = 134.5, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 215.49}},
    ["rbxassetid://15886122789"] = {name = "Deathstalker Scorpion", prices = {["default"] = 3.93, ["Ride"] = 20.76, ["Fly|Ride"] = 98.44, ["Neon"] = 39.38, ["Neon|Ride"] = 48.74, ["Mega"] = 1128.85}},
    ["rbxassetid://12139402705"] = {name = "Sheeeeep", prices = {["default"] = 444.15, ["Ride"] = 301.88, ["Fly|Ride"] = 442.71, ["Neon|Ride"] = 2541.78, ["Neon|Fly|Ride"] = 2681.59, ["Mega|Fly|Ride"] = 3938.22}},
    ["rbxassetid://7126720389"] = {name = "Hydra", prices = {["default"] = 2.1, ["Fly"] = 20.9, ["Ride"] = 13.11, ["Fly|Ride"] = 34.73, ["Neon"] = 13.13, ["Neon|Fly"] = 153.45, ["Neon|Ride"] = 28.86, ["Neon|Fly|Ride"] = 59.05, ["Mega"] = 105, ["Mega|Ride"] = 143.01, ["Mega|Fly|Ride"] = 214.1}},
    ["rbxassetid://17662289865"] = {name = "Punk Pony", prices = {["default"] = 3.92, ["Ride"] = 70.97, ["Fly|Ride"] = 211.36, ["Neon"] = 15.74, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 458, ["Mega"] = 108.94, ["Mega|Ride"] = 118.13}},
    ["rbxassetid://84009422958505"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 144.38, ["Ride"] = 91.87, ["Neon"] = 4.67, ["Neon|Ride"] = 86.86, ["Mega"] = 42.37, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 180.04}},
    ["rbxassetid://9473352533"] = {name = "Space Whale", prices = {["default"] = 15.73, ["Fly"] = 59.07, ["Ride"] = 21.72, ["Fly|Ride"] = 91.61, ["Neon"] = 111.57, ["Neon|Ride"] = 99.42, ["Neon|Fly|Ride"] = 341.25, ["Mega"] = 741.57, ["Mega|Ride"] = 501.38, ["Mega|Fly|Ride"] = 326.82}},
    ["rbxassetid://71528203783155"] = {name = "Pupcake", prices = {["default"] = 52.5, ["Ride"] = 92.15, ["Fly|Ride"] = 212.61, ["Neon"] = 249.38, ["Neon|Ride"] = 353.75, ["Neon|Fly|Ride"] = 379.44, ["Mega"] = 538.13, ["Mega|Ride"] = 618.44, ["Mega|Fly|Ride"] = 779.4}},
    ["rbxassetid://4440867010"] = {name = "Drake", prices = {["default"] = 26.25, ["Fly"] = 91.88, ["Ride"] = 43.32, ["Fly|Ride"] = 94.32, ["Neon"] = 144.19, ["Neon|Fly"] = 290.07, ["Neon|Ride"] = 156.74, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 977.42, ["Mega|Ride"] = 893.76, ["Mega|Fly|Ride"] = 866.25}},
    ["rbxassetid://9708962205"] = {name = "Parakeet", prices = {["default"] = 2.1, ["Fly"] = 17.05, ["Ride"] = 15.73, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 28.62, ["Neon|Ride"] = 18, ["Neon|Fly|Ride"] = 80.07, ["Mega"] = 13.11, ["Mega|Ride"] = 33.66, ["Mega|Fly|Ride"] = 122.51}},
    ["rbxassetid://4883302468"] = {name = "Shrew", prices = {["default"] = 120.73, ["Fly"] = 428.24, ["Ride"] = 187.69, ["Fly|Ride"] = 262.5, ["Neon"] = 656.25, ["Neon|Ride"] = 787.5, ["Neon|Fly|Ride"] = 969.45, ["Mega|Fly|Ride"] = 2810.46}},
    ["rbxassetid://11507151679"] = {name = "Irish Elk", prices = {["default"] = 7.88, ["Fly"] = 210, ["Ride"] = 42.38, ["Fly|Ride"] = 103.79, ["Neon"] = 78.75, ["Neon|Ride"] = 105.98, ["Mega|Ride"] = 419.99, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://17163957321"] = {name = "Blue Jay", prices = {["default"] = 2.1, ["Ride"] = 21.2, ["Fly|Ride"] = 59.07, ["Neon"] = 5.24, ["Neon|Fly"] = 26.25, ["Mega"] = 49.8, ["Mega|Fly"] = 111.57, ["Mega|Ride"] = 127.09, ["Mega|Fly|Ride"] = 141.91}},
    ["rbxassetid://8705079225"] = {name = "Abyssinian Cat", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Neon"] = 2.1, ["Neon|Ride"] = 18.36, ["Neon|Fly|Ride"] = 59.1, ["Mega"] = 14.15, ["Mega|Fly"] = 112.26, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 118.13}},
    ["rbxassetid://17059483392"] = {name = "Velociraptor", prices = {["default"] = 2.1, ["Ride"] = 20.98, ["Fly|Ride"] = 141.91, ["Neon"] = 6.57, ["Neon|Ride"] = 16.96, ["Neon|Fly|Ride"] = 113.96, ["Mega"] = 92.14, ["Mega|Ride"] = 148.29, ["Mega|Fly|Ride"] = 246.75}},
    ["rbxassetid://16548686870"] = {name = "Hamster", prices = {["default"] = 13.13, ["Fly"] = 45.65, ["Ride"] = 25.43, ["Fly|Ride"] = 65.37, ["Neon"] = 46.61, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 124.69, ["Mega"] = 327.08, ["Mega|Ride"] = 278.25, ["Mega|Fly|Ride"] = 341.25}},
    ["rbxassetid://13883285383"] = {name = "Castle Hermit Crab", prices = {["default"] = 15.74, ["Neon"] = 27.56, ["Neon|Ride"] = 84, ["Neon|Fly|Ride"] = 99.57, ["Mega"] = 275.63, ["Mega|Ride"] = 437.07, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://82240382561696"] = {name = "Cocoadile", prices = {["default"] = 2.1, ["Neon"] = 3.93, ["Neon|Ride"] = 36.75, ["Mega"] = 21, ["Mega|Ride"] = 73.5, ["Mega|Fly|Ride"] = 209.52}},
    ["rbxassetid://74702714943302"] = {name = "Grave Owl", prices = {["default"] = 6.57, ["Ride"] = 26.25, ["Fly|Ride"] = 91.88, ["Neon"] = 27.49, ["Neon|Ride"] = 70.97, ["Neon|Fly|Ride"] = 117.55, ["Mega"] = 106.32, ["Mega|Ride"] = 141.89, ["Mega|Fly|Ride"] = 212.29}},
    ["rbxassetid://97556530589327"] = {name = "Bison", prices = {["default"] = 2.1, ["Ride"] = 210, ["Neon"] = 3.56, ["Neon|Ride"] = 31.5, ["Mega"] = 31.5, ["Mega|Ride"] = 51.43, ["Mega|Fly|Ride"] = 611.36}},
    ["rbxassetid://11694855214"] = {name = "Shetland Pony Dark Brown", prices = {["default"] = 2.1, ["Fly"] = 23.3, ["Ride"] = 18.38, ["Fly|Ride"] = 131.25, ["Neon"] = 5.25, ["Neon|Ride"] = 16.96, ["Neon|Fly|Ride"] = 81.2, ["Mega"] = 55.01, ["Mega|Ride"] = 72.19, ["Mega|Fly|Ride"] = 195.8}},
    ["rbxassetid://14398823196"] = {name = "Alpaca", prices = {["default"] = 1412.13, ["Ride"] = 1470, ["Fly|Ride"] = 1679.7, ["Neon|Ride"] = 7481.32, ["Neon|Fly|Ride"] = 4987.5, ["Mega|Fly|Ride"] = 17508.59}},
    ["rbxassetid://5721843716"] = {name = "Pterodactyl", prices = {["default"] = 2.1, ["Fly"] = 16.69, ["Ride"] = 15.9, ["Fly|Ride"] = 36.75, ["Neon"] = 17.05, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 41.32, ["Neon|Fly|Ride"] = 68.65, ["Mega|Fly|Ride"] = 134.5}},
    ["rbxassetid://82057257613990"] = {name = "Unicorn Ducky", prices = {["default"] = 2.1, ["Ride"] = 63.56, ["Neon"] = 8.45, ["Neon|Ride"] = 153.45, ["Mega"] = 41.32, ["Mega|Ride"] = 126.67, ["Mega|Fly|Ride"] = 324.38}},
    ["rbxassetid://4708551366"] = {name = "Frog", prices = {["default"] = 7.22, ["Fly"] = 26.92, ["Ride"] = 18.38, ["Fly|Ride"] = 52.5, ["Neon"] = 67.57, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 45.02, ["Neon|Fly|Ride"] = 112.82, ["Mega|Ride"] = 832.13, ["Mega|Fly|Ride"] = 353.07}},
    ["rbxassetid://4800189682"] = {name = "Starfish", prices = {["default"] = 2.1, ["Fly"] = 15.9, ["Ride"] = 15.74, ["Fly|Ride"] = 48.57, ["Neon"] = 6.2, ["Neon|Fly"] = 52.5, ["Neon|Ride"] = 20.98, ["Neon|Fly|Ride"] = 68.72, ["Mega"] = 61.69, ["Mega|Ride"] = 77.44, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://16736753854"] = {name = "Candy Cane Snail", prices = {["default"] = 78.75, ["Ride"] = 119.97, ["Neon"] = 425.25, ["Neon|Ride"] = 363.57, ["Mega"] = 1270.75, ["Mega|Fly|Ride"] = 1553.48}},
    ["rbxassetid://10393730410"] = {name = "Orca", prices = {["default"] = 2.1, ["Fly"] = 94.5, ["Ride"] = 16.54, ["Neon"] = 5.24, ["Neon|Ride"] = 63.55, ["Mega"] = 72.19, ["Mega|Ride"] = 94.5, ["Mega|Fly|Ride"] = 248.51}},
    ["rbxassetid://111642509798043"] = {name = "Toxic Kaijunior", prices = {["default"] = 2.96, ["Fly"] = 72.7, ["Ride"] = 33.15, ["Fly|Ride"] = 131.25, ["Neon"] = 10.49, ["Neon|Ride"] = 38.06, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 77.41, ["Mega|Ride"] = 127.09, ["Mega|Fly|Ride"] = 143.07}},
    ["rbxassetid://14146181621"] = {name = "Tawny Frogmouth", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 131.24, ["Fly|Ride"] = 65.63, ["Neon"] = 17.07, ["Neon|Fly"] = 61.85, ["Neon|Fly|Ride"] = 104.87, ["Mega"] = 70.96, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 181.13}},
    ["rbxassetid://9474010501"] = {name = "Ribbon Seal", prices = {["default"] = 2.1, ["Ride"] = 22.92, ["Fly|Ride"] = 43.32, ["Neon"] = 3.94, ["Neon|Ride"] = 24.82, ["Neon|Fly|Ride"] = 59.27, ["Mega"] = 31.49, ["Mega|Fly"] = 423.59, ["Mega|Ride"] = 46.17, ["Mega|Fly|Ride"] = 154.56}},
    ["rbxassetid://6776872152"] = {name = "Red Squirrel", prices = {["default"] = 17.82, ["Fly"] = 26.25, ["Ride"] = 13.12, ["Fly|Ride"] = 41.99, ["Neon|Ride"] = 76.27, ["Neon|Fly|Ride"] = 93.39, ["Mega|Fly|Ride"] = 341.25}},
    ["rbxassetid://84140820920420"] = {name = "Siamese Cat", prices = {["default"] = 1089.38, ["Ride"] = 1060.5, ["Fly|Ride"] = 1217.99, ["Neon"] = 2824.5, ["Neon|Ride"] = 2560.69, ["Neon|Fly|Ride"] = 2488.5, ["Mega"] = 10685.96, ["Mega|Fly|Ride"] = 6151.64}},
    ["rbxassetid://3181727773"] = {name = "Bunny", prices = {["default"] = 2.1, ["Fly"] = 16.33, ["Ride"] = 16.57, ["Fly|Ride"] = 42.38, ["Neon"] = 3.65, ["Neon|Fly"] = 37.08, ["Neon|Ride"] = 21.2, ["Neon|Fly|Ride"] = 55.13, ["Mega"] = 54.02, ["Mega|Ride"] = 59.49, ["Mega|Fly|Ride"] = 169.44}},
    ["rbxassetid://17120012859"] = {name = "Praying Mantis", prices = {["default"] = 3.92, ["Fly"] = 19.69, ["Ride"] = 26.25, ["Fly|Ride"] = 114.52, ["Neon"] = 59.36, ["Neon|Fly"] = 305.72, ["Neon|Ride"] = 215.25, ["Neon|Fly|Ride"] = 423.65, ["Mega"] = 669.26, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 611.37}},
    ["rbxassetid://4440866528"] = {name = "Turkey", prices = {["default"] = 52.5, ["Fly"] = 95.29, ["Ride"] = 81.38, ["Fly|Ride"] = 78.75, ["Neon|Ride"] = 386.19, ["Neon|Fly|Ride"] = 420, ["Mega"] = 2901.04, ["Mega|Fly|Ride"] = 1559.25}},
    ["rbxassetid://9287841987"] = {name = "Black Springer Spaniel", prices = {["default"] = 54.9, ["Fly"] = 100.32, ["Ride"] = 68.72, ["Fly|Ride"] = 206.12, ["Neon"] = 136.6, ["Neon|Ride"] = 130.29, ["Neon|Fly|Ride"] = 706.42, ["Mega"] = 671.4, ["Mega|Ride"] = 603.75}},
    ["rbxassetid://87613898139280"] = {name = "Ranger Beaver", prices = {["default"] = 11.8, ["Ride"] = 153.45, ["Fly|Ride"] = 104.4, ["Neon"] = 72.19, ["Neon|Ride"] = 101.68, ["Neon|Fly|Ride"] = 133.46, ["Mega"] = 367.46, ["Mega|Ride"] = 305.69, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://88389663444803"] = {name = "Mirai Moth", prices = {["default"] = 32.42, ["Ride"] = 127.1, ["Neon"] = 77.44, ["Neon|Ride"] = 107.65, ["Neon|Fly|Ride"] = 458, ["Mega"] = 210, ["Mega|Ride"] = 336.76, ["Mega|Fly|Ride"] = 353.7}},
    ["rbxassetid://128469688002747"] = {name = "Moonlight Moth", prices = {["default"] = 51.12, ["Neon"] = 153.57, ["Neon|Ride"] = 353.75, ["Neon|Fly|Ride"] = 716.62, ["Mega"] = 605.73, ["Mega|Ride"] = 565.49, ["Mega|Fly|Ride"] = 651}},
    ["rbxassetid://13936753561"] = {name = "Dylan", prices = {["default"] = 15.74}},
    ["rbxassetid://10606175827"] = {name = "Koi Carp", prices = {["default"] = 3.76, ["Ride"] = 19.29, ["Fly|Ride"] = 87.91, ["Neon"] = 32.82, ["Neon|Ride"] = 84.74, ["Neon|Fly|Ride"] = 296.52, ["Mega"] = 150.4, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 423.59}},
    ["rbxassetid://84529929751558"] = {name = "Old King Coal", prices = {["default"] = 3.29, ["Neon"] = 31.49, ["Neon|Ride"] = 30.94, ["Mega"] = 211.8}},
    ["rbxassetid://11706110842"] = {name = "Snowball Pet", prices = {["default"] = 24.94, ["Fly"] = 305.72, ["Ride"] = 44.63, ["Fly|Ride"] = 95.8, ["Neon"] = 139.79, ["Neon|Ride"] = 126, ["Neon|Fly|Ride"] = 286.48, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://6404812664"] = {name = "Ladybug", prices = {["default"] = 5.25, ["Fly"] = 18.38, ["Ride"] = 16.68, ["Fly|Ride"] = 35.64, ["Neon"] = 18.38, ["Neon|Fly"] = 37.43, ["Neon|Ride"] = 24.94, ["Neon|Fly|Ride"] = 67.35, ["Mega"] = 150.4, ["Mega|Fly"] = 228.99, ["Mega|Ride"] = 150.93, ["Mega|Fly|Ride"] = 279.58}},
    ["rbxassetid://95046891836017"] = {name = "Clover Cow", prices = {["default"] = 3.76, ["Fly"] = 211.83, ["Ride"] = 23.3, ["Fly|Ride"] = 70.97, ["Neon"] = 15.72, ["Neon|Ride"] = 63, ["Neon|Fly|Ride"] = 108.94, ["Mega"] = 118.13, ["Mega|Ride"] = 154.88, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://123759251940984"] = {name = "Oakee Knight", prices = {["default"] = 2.1, ["Neon"] = 4.47}},
    ["rbxassetid://9287842106"] = {name = "Brown Springer Spaniel", prices = {["default"] = 45.94, ["Ride"] = 63.24, ["Fly|Ride"] = 123.37, ["Neon"] = 141.92, ["Neon|Ride"] = 185.07, ["Neon|Fly|Ride"] = 226.66, ["Mega|Ride"] = 572.23, ["Mega|Fly|Ride"] = 789.99}},
    ["rbxassetid://83890934284839"] = {name = "Zeopod", prices = {["default"] = 2.1, ["Fly"] = 123.51, ["Ride"] = 24.94, ["Fly|Ride"] = 141.92, ["Neon"] = 15.74, ["Neon|Fly"] = 145.69, ["Neon|Ride"] = 141.92, ["Mega"] = 68.71}},
    ["rbxassetid://107096792267421"] = {name = "General Sheepdog", prices = {["default"] = 6.29, ["Ride"] = 78.75, ["Neon"] = 56.44, ["Neon|Ride"] = 141.92, ["Neon|Fly|Ride"] = 316.67, ["Mega"] = 268.99, ["Mega|Ride"] = 446.24, ["Mega|Fly|Ride"] = 421.47}},
    ["rbxassetid://5721844511"] = {name = "Woolly Mammoth", prices = {["default"] = 2.1, ["Fly"] = 32.82, ["Ride"] = 14.94, ["Fly|Ride"] = 61.95, ["Neon"] = 20.63, ["Neon|Ride"] = 39.22, ["Neon|Fly|Ride"] = 113.38, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 203.44}},
    ["rbxassetid://8143039445"] = {name = "Summer Walrus", prices = {["default"] = 4.59, ["Fly"] = 52.5, ["Ride"] = 23.39, ["Fly|Ride"] = 36.75, ["Neon"] = 57.74, ["Neon|Ride"] = 423.65, ["Neon|Fly|Ride"] = 229.01, ["Mega"] = 210, ["Mega|Ride"] = 732.71, ["Mega|Fly|Ride"] = 412.79}},
    ["rbxassetid://136696735147963"] = {name = "Chilling Spider", prices = {["default"] = 4.29, ["Ride"] = 42.38, ["Neon"] = 11.82, ["Neon|Ride"] = 111.57, ["Mega"] = 141.91, ["Mega|Ride"] = 228.99}},
    ["rbxassetid://133768672320906"] = {name = "Catte", prices = {["default"] = 25.97, ["Ride"] = 95.81, ["Fly|Ride"] = 282.79, ["Neon"] = 139.81, ["Neon|Ride"] = 169.47, ["Mega"] = 565.49, ["Mega|Ride"] = 794.53, ["Mega|Fly|Ride"] = 745.5}},
    ["rbxassetid://12139319231"] = {name = "Feesh", prices = {["default"] = 15.75, ["Fly"] = 50.85, ["Ride"] = 84.73, ["Neon"] = 100.56, ["Neon|Ride"] = 184.3, ["Mega"] = 282.19, ["Mega|Ride"] = 654.93}},
    ["rbxassetid://13685039170"] = {name = "Lobster", prices = {["default"] = 5.97, ["Ride"] = 65.62, ["Neon"] = 141.74, ["Mega"] = 431.82, ["Mega|Ride"] = 1528.37, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://87668315398037"] = {name = "Mecha R4BBIT", prices = {["default"] = 28.55, ["Ride"] = 141.92, ["Fly|Ride"] = 514.12, ["Neon"] = 131.92, ["Neon|Ride"] = 847.28, ["Mega"] = 452.17, ["Mega|Ride"] = 529.47, ["Mega|Fly|Ride"] = 685.79}},
    ["rbxassetid://120262676323297"] = {name = "Kelp Hunter", prices = {["default"] = 3.92, ["Ride"] = 127.1, ["Neon"] = 20.14, ["Neon|Fly|Ride"] = 107.65, ["Mega"] = 157.5, ["Mega|Fly|Ride"] = 565.49}},
    ["rbxassetid://12403864254"] = {name = "Gorilla", prices = {["default"] = 2.1, ["Ride"] = 16.72, ["Fly|Ride"] = 63, ["Neon"] = 3.92, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 114.52, ["Mega"] = 40.69, ["Mega|Ride"] = 61.68, ["Mega|Fly|Ride"] = 236.16}},
    ["rbxassetid://124908510040897"] = {name = "Mistletroll", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 27.55, ["Fly|Ride"] = 141.92, ["Neon"] = 12.79, ["Neon|Ride"] = 40.08, ["Neon|Fly|Ride"] = 305.72, ["Mega"] = 91.88, ["Mega|Ride"] = 129.94, ["Mega|Fly|Ride"] = 283.81}},
    ["rbxassetid://11189235896"] = {name = "Persian Cat", prices = {["default"] = 2.1, ["Fly"] = 28.62, ["Ride"] = 30.17, ["Fly|Ride"] = 69.57, ["Neon"] = 5.24, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 105, ["Mega"] = 35.44, ["Mega|Ride"] = 66.94, ["Mega|Fly|Ride"] = 141.9}},
    ["rbxassetid://14457148635"] = {name = "Magma Snail", prices = {["default"] = 2.63, ["Ride"] = 38.59, ["Fly|Ride"] = 118.13, ["Neon"] = 14.44, ["Neon|Ride"] = 43.32, ["Neon|Fly|Ride"] = 263.72, ["Mega"] = 118.13, ["Mega|Ride"] = 229.69, ["Mega|Fly|Ride"] = 297.21}},
    ["rbxassetid://11694853423"] = {name = "Shetland Pony White", prices = {["default"] = 3.89, ["Fly"] = 57.21, ["Ride"] = 19.69, ["Fly|Ride"] = 282.79, ["Neon"] = 34.36, ["Neon|Ride"] = 65.62, ["Neon|Fly|Ride"] = 154.64, ["Mega"] = 457.95, ["Mega|Ride"] = 423.59, ["Mega|Fly|Ride"] = 230.86}},
    ["rbxassetid://4621220568"] = {name = "Rat", prices = {["default"] = 3.91, ["Ride"] = 17.05, ["Fly|Ride"] = 153.45, ["Neon"] = 13.13, ["Neon|Fly"] = 52.43, ["Neon|Ride"] = 30.91, ["Neon|Fly|Ride"] = 85.32, ["Mega|Fly"] = 370.65, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 385.88}},
    ["rbxassetid://8938702150"] = {name = "Pine Marten", prices = {["default"] = 2.63, ["Fly"] = 33.71, ["Ride"] = 18.38, ["Fly|Ride"] = 70.97, ["Neon"] = 10.5, ["Neon|Ride"] = 27.56, ["Neon|Fly|Ride"] = 160.32, ["Mega"] = 166.69, ["Mega|Ride"] = 199.22, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://120359009390464"] = {name = "Turtle Doves", prices = {["default"] = 2.63, ["Ride"] = 55.86, ["Neon"] = 42.38, ["Neon|Fly"] = 437.07, ["Neon|Ride"] = 61.85, ["Neon|Fly|Ride"] = 98.44, ["Mega"] = 98.68, ["Mega|Fly"] = 353.7, ["Mega|Ride"] = 129.15, ["Mega|Fly|Ride"] = 196.67}},
    ["rbxassetid://71032455578324"] = {name = "Chihuahua", prices = {["default"] = 5.71, ["Ride"] = 92.97, ["Fly|Ride"] = 525, ["Neon"] = 52.5, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 284.82, ["Mega"] = 525, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 785.75}},
    ["rbxassetid://11505487641"] = {name = "Ram", prices = {["default"] = 59.06, ["Fly"] = 113.33, ["Ride"] = 77.69, ["Fly|Ride"] = 139.13, ["Neon"] = 231, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 1129.9, ["Mega|Ride"] = 917.44, ["Mega|Fly|Ride"] = 1080.18}},
    ["rbxassetid://117821626163847"] = {name = "Chanekeh", prices = {["default"] = 2.1, ["Ride"] = 35.44, ["Fly|Ride"] = 57.21, ["Neon"] = 3.15, ["Neon|Ride"] = 31.5, ["Mega"] = 19.69, ["Mega|Ride"] = 44.49, ["Mega|Fly|Ride"] = 139.13}},
    ["rbxassetid://14266737982"] = {name = "Cassowary", prices = {["default"] = 10.5, ["Mega"] = 423.29, ["Mega|Ride"] = 452.17, ["Mega|Fly|Ride"] = 1270.75}},
    ["rbxassetid://13693650831"] = {name = "Leopard Shark", prices = {["default"] = 60.38, ["Ride"] = 80.41, ["Fly|Ride"] = 282.79, ["Neon"] = 196.88, ["Neon|Fly"] = 1479.19, ["Neon|Ride"] = 434.24, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 1221.56, ["Mega|Fly|Ride"] = 1221.56}},
    ["rbxassetid://100909868233186"] = {name = "Kappakid", prices = {["default"] = 7.24, ["Fly"] = 190.32, ["Ride"] = 26.23, ["Fly|Ride"] = 89.25, ["Neon"] = 67.8, ["Neon|Ride"] = 141.79, ["Neon|Fly|Ride"] = 295.5, ["Mega"] = 210.67, ["Mega|Ride"] = 249.38, ["Mega|Fly|Ride"] = 288.05}},
    ["rbxassetid://127061844219486"] = {name = "Patchy Bear", prices = {["default"] = 2.1, ["Fly"] = 157.5, ["Ride"] = 17.07, ["Neon"] = 3.93, ["Neon|Ride"] = 24.68, ["Neon|Fly|Ride"] = 184.3, ["Mega"] = 18.38, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 141.75}},
    ["rbxassetid://6998402749"] = {name = "Merhorse", prices = {["default"] = 2.1, ["Fly"] = 22.31, ["Ride"] = 16.23, ["Fly|Ride"] = 42.38, ["Neon"] = 7.86, ["Neon|Fly"] = 45.81, ["Neon|Ride"] = 26.24, ["Neon|Fly|Ride"] = 61.45, ["Mega"] = 211.8, ["Mega|Fly"] = 138.74, ["Mega|Ride"] = 141.91, ["Mega|Fly|Ride"] = 164.06}},
    ["rbxassetid://3181727196"] = {name = "Beaver", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 12.86, ["Fly|Ride"] = 45.94, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 22.31, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 30.72, ["Mega|Ride"] = 69.57, ["Mega|Fly|Ride"] = 141.91}},
    ["rbxassetid://10377935981"] = {name = "Badger", prices = {["default"] = 2.1, ["Fly"] = 64.32, ["Ride"] = 24.94, ["Fly|Ride"] = 93.19, ["Neon"] = 3.56, ["Neon|Ride"] = 25.4, ["Mega"] = 27.55, ["Mega|Fly"] = 168, ["Mega|Ride"] = 65.67, ["Mega|Fly|Ride"] = 135.19}},
    ["rbxassetid://118143096743818"] = {name = "Granny Wolf", prices = {["default"] = 2.1, ["Ride"] = 42.38, ["Neon"] = 2.1, ["Neon|Ride"] = 153.45, ["Mega"] = 14.44, ["Mega|Fly|Ride"] = 282.76}},
    ["rbxassetid://18819382634"] = {name = "Singularity Beetle", prices = {["default"] = 3.92, ["Ride"] = 157.5, ["Neon"] = 31.79, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 635.45, ["Mega"] = 274.78, ["Mega|Ride"] = 143.07, ["Mega|Fly|Ride"] = 823.6}},
    ["rbxassetid://13664716167"] = {name = "Ostrich", prices = {["default"] = 6.29, ["Ride"] = 18.38, ["Fly|Ride"] = 154.6, ["Neon"] = 174.57, ["Neon|Ride"] = 76.13, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 345.85, ["Mega|Ride"] = 422.54, ["Mega|Fly|Ride"] = 423.59}},
    ["rbxassetid://3710822879"] = {name = "Penguin", prices = {["default"] = 5.5, ["Fly"] = 27.55, ["Ride"] = 18.38, ["Fly|Ride"] = 56.35, ["Neon"] = 47.24, ["Neon|Ride"] = 44.19, ["Neon|Fly|Ride"] = 84.74, ["Mega|Ride"] = 409.82, ["Mega|Fly|Ride"] = 354.38}},
    ["rbxassetid://12778628745"] = {name = "Chef Gorilla", prices = {["default"] = 65.63, ["Ride"] = 160.13, ["Fly|Ride"] = 131.24, ["Neon"] = 382.44, ["Neon|Ride"] = 524.26, ["Mega"] = 1909.69, ["Mega|Ride"] = 1023.75, ["Mega|Fly|Ride"] = 1527.23}},
    ["rbxassetid://138841259551372"] = {name = "Vermilion Butterfly", prices = {["default"] = 11.81, ["Ride"] = 64.32, ["Fly|Ride"] = 150.01, ["Neon"] = 525, ["Neon|Fly|Ride"] = 565.57, ["Mega"] = 459.6, ["Mega|Fly"] = 650.22, ["Mega|Ride"] = 564.38}},
    ["rbxassetid://3181727125"] = {name = "Snow Puma", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 15.89, ["Fly|Ride"] = 57.21, ["Neon"] = 2.1, ["Neon|Fly"] = 41.99, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 53.76, ["Mega"] = 122.51, ["Mega|Ride"] = 99.56, ["Mega|Fly|Ride"] = 374.38}},
    ["rbxassetid://3181728160"] = {name = "Shiba Inu", prices = {["default"] = 2.1, ["Fly"] = 15.88, ["Ride"] = 12.62, ["Fly|Ride"] = 32.65, ["Neon"] = 3.91, ["Neon|Fly"] = 23.35, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 44.63, ["Mega"] = 31.49, ["Mega|Fly"] = 141.91, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 87.94}},
    ["rbxassetid://3261465893"] = {name = "Blue Dog", prices = {["default"] = 419.57, ["Ride"] = 485.63, ["Fly|Ride"] = 511.88, ["Neon|Ride"] = 1806.79, ["Neon|Fly|Ride"] = 2100, ["Mega|Fly|Ride"] = 6919.16}},
    ["rbxassetid://15504846154"] = {name = "Eggnog Hare", prices = {["default"] = 6.7, ["Ride"] = 78.75, ["Fly|Ride"] = 262.5, ["Neon"] = 28.62, ["Neon|Ride"] = 131.25, ["Mega"] = 278.52, ["Mega|Ride"] = 222.39, ["Mega|Fly|Ride"] = 466.99}},
    ["rbxassetid://4708551244"] = {name = "Dingo", prices = {["default"] = 2.1, ["Fly"] = 15.94, ["Ride"] = 15.79, ["Fly|Ride"] = 52.5, ["Neon"] = 6.55, ["Neon|Fly"] = 141.92, ["Neon|Ride"] = 17, ["Neon|Fly|Ride"] = 141.91, ["Mega"] = 39.09, ["Mega|Ride"] = 48.57, ["Mega|Fly|Ride"] = 110.15}},
    ["rbxassetid://140434791311540"] = {name = "French Bulldog", prices = {["default"] = 73.41, ["Ride"] = 127.03, ["Fly|Ride"] = 525.32, ["Neon"] = 227.07, ["Neon|Ride"] = 273.79, ["Neon|Fly|Ride"] = 459.38, ["Mega"] = 801.22, ["Mega|Ride"] = 833.4, ["Mega|Fly|Ride"] = 891.65}},
    ["rbxassetid://5067924710"] = {name = "Monkey", prices = {["default"] = 2.1, ["Fly"] = 32.82, ["Ride"] = 14.44, ["Fly|Ride"] = 69.91, ["Neon"] = 15.9, ["Neon|Fly"] = 66.26, ["Neon|Ride"] = 23.14, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 105, ["Mega|Ride"] = 149.63, ["Mega|Fly|Ride"] = 196.67}},
    ["rbxassetid://73677246948616"] = {name = "Black Tiger", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Fly|Ride"] = 153.45, ["Neon"] = 2.1, ["Neon|Ride"] = 36.66, ["Neon|Fly|Ride"] = 154.75, ["Mega"] = 17.05, ["Mega|Ride"] = 63, ["Mega|Fly|Ride"] = 127.09}},
    ["rbxassetid://17662893972"] = {name = "Pretty Pony", prices = {["default"] = 52.5, ["Ride"] = 70.88, ["Neon"] = 162.74, ["Neon|Ride"] = 211.83, ["Neon|Fly|Ride"] = 379.32, ["Mega"] = 1128.85, ["Mega|Ride"] = 627.38, ["Mega|Fly|Ride"] = 702.19}},
    ["rbxassetid://16722908853"] = {name = "Dotted Eggy", prices = {["default"] = 2.1, ["Ride"] = 70.97, ["Fly|Ride"] = 65.63, ["Neon"] = 3.93, ["Neon|Ride"] = 141.79, ["Mega"] = 49.88, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 228.99}},
    ["rbxassetid://3409443896"] = {name = "Wild Boar", prices = {["default"] = 37.94, ["Ride"] = 57.25, ["Fly|Ride"] = 140.85, ["Neon"] = 282.79, ["Neon|Ride"] = 305.72, ["Mega|Ride"] = 1694.33}},
    ["rbxassetid://12432807176"] = {name = "Possum", prices = {["default"] = 5.24, ["Neon"] = 31.5, ["Neon|Ride"] = 70.86, ["Mega"] = 193.6, ["Mega|Ride"] = 182.44, ["Mega|Fly|Ride"] = 423.59}},
    ["rbxassetid://94550121082603"] = {name = "Lionfish", prices = {["default"] = 2.63, ["Ride"] = 19.69, ["Neon"] = 7.8, ["Neon|Ride"] = 92.25, ["Neon|Fly|Ride"] = 406.88, ["Mega"] = 98.44, ["Mega|Ride"] = 169.44, ["Mega|Fly|Ride"] = 565.49}},
    ["rbxassetid://15096097714"] = {name = "Evil Rock", prices = {["default"] = 26.25, ["Ride"] = 141.92, ["Fly|Ride"] = 282.79, ["Neon|Ride"] = 105, ["Mega|Ride"] = 2598.75}},
    ["rbxassetid://117664495619345"] = {name = "Fire Foal", prices = {["default"] = 2.1, ["Fly"] = 105.92, ["Ride"] = 26.25, ["Fly|Ride"] = 141.92, ["Neon"] = 3.42, ["Neon|Ride"] = 37.05, ["Neon|Fly|Ride"] = 97.13, ["Mega"] = 44.49, ["Mega|Ride"] = 80.07, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://8938701683"] = {name = "Red Cardinal", prices = {["default"] = 2.1, ["Fly"] = 57.21, ["Ride"] = 21.19, ["Fly|Ride"] = 127.32, ["Neon"] = 11.82, ["Neon|Ride"] = 61.69, ["Neon|Fly|Ride"] = 423.65, ["Mega"] = 302.26, ["Mega|Ride"] = 57.2, ["Mega|Fly|Ride"] = 135.56}},
    ["rbxassetid://12489700965"] = {name = "Tarsier", prices = {["default"] = 8.97, ["Ride"] = 26.25, ["Fly|Ride"] = 153.45, ["Neon"] = 75.22, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 217.88, ["Mega"] = 254.49, ["Mega|Ride"] = 467.01, ["Mega|Fly|Ride"] = 393.62}},
    ["rbxassetid://11765322595"] = {name = "Gingerbread Reindeer", prices = {["default"] = 5.76, ["Fly"] = 105.92, ["Ride"] = 27.55, ["Fly|Ride"] = 65.63, ["Neon"] = 39.38, ["Neon|Fly"] = 86.63, ["Neon|Ride"] = 63.6, ["Neon|Fly|Ride"] = 124.69, ["Mega"] = 315, ["Mega|Ride"] = 338.88, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://16382424275"] = {name = "Nautilus", prices = {["default"] = 30.48, ["Fly"] = 45.94, ["Ride"] = 44.61, ["Fly|Ride"] = 45.93, ["Neon"] = 103.69, ["Neon|Ride"] = 145.69, ["Neon|Fly|Ride"] = 84.74, ["Mega"] = 423.59, ["Mega|Ride"] = 423.59, ["Mega|Fly|Ride"] = 401.36}},
    ["rbxassetid://93997399823425"] = {name = "Chocolate Dutch Guinea Pig", prices = {["default"] = 58.97, ["Ride"] = 98.44, ["Fly|Ride"] = 259.75, ["Neon"] = 380.63, ["Neon|Ride"] = 261.19, ["Neon|Fly|Ride"] = 454.13, ["Mega"] = 984.38, ["Mega|Ride"] = 1102.5, ["Mega|Fly|Ride"] = 1362.88}},
    ["rbxassetid://75866760046580"] = {name = "Skelebat", prices = {["default"] = 3.93, ["Ride"] = 40.25, ["Fly|Ride"] = 262.5, ["Neon"] = 9.19, ["Neon|Fly"] = 57.21, ["Neon|Ride"] = 62.99, ["Neon|Fly|Ride"] = 305.71, ["Mega"] = 77.32, ["Mega|Ride"] = 116.6, ["Mega|Fly|Ride"] = 272.34}},
    ["rbxassetid://111661922676557"] = {name = "Momma Moose", prices = {["default"] = 6.45, ["Ride"] = 27.56, ["Fly|Ride"] = 65.63, ["Neon"] = 24.55, ["Neon|Ride"] = 79.45, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 144.37, ["Mega|Fly"] = 282.76, ["Mega|Ride"] = 158.82, ["Mega|Fly|Ride"] = 402.41}},
    ["rbxassetid://17059860310"] = {name = "Elasmosaurus", prices = {["default"] = 7.48, ["Fly"] = 71.49, ["Ride"] = 40.69, ["Fly|Ride"] = 1412.82, ["Neon"] = 137.82, ["Neon|Ride"] = 67.18, ["Neon|Fly|Ride"] = 635.38, ["Mega|Ride"] = 396.05, ["Mega|Fly|Ride"] = 380.18}},
    ["rbxassetid://10306934599"] = {name = "Camel", prices = {["default"] = 2.1, ["Fly"] = 7.88, ["Ride"] = 14.43, ["Fly|Ride"] = 99.57, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 15.89, ["Neon|Fly|Ride"] = 41.21, ["Mega"] = 10.45, ["Mega|Ride"] = 57.2, ["Mega|Fly|Ride"] = 80.07}},
    ["rbxassetid://13104107016"] = {name = "Puffer Fish", prices = {["default"] = 59.4, ["Ride"] = 103.81, ["Fly|Ride"] = 293.5, ["Neon"] = 262.5, ["Neon|Fly"] = 2400.93, ["Neon|Ride"] = 284.82, ["Neon|Fly|Ride"] = 463.83, ["Mega"] = 847.17, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 888.57}},
    ["rbxassetid://17183022910"] = {name = "Mole", prices = {["default"] = 2.1, ["Fly|Ride"] = 108.94, ["Neon"] = 3.91, ["Neon|Ride"] = 50.85, ["Mega"] = 45.81, ["Mega|Ride"] = 139.8, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://5721844051"] = {name = "Stegosaurus", prices = {["default"] = 2.1, ["Fly"] = 28.49, ["Ride"] = 16.96, ["Fly|Ride"] = 63.55, ["Neon"] = 15.86, ["Neon|Ride"] = 61.67, ["Neon|Fly|Ride"] = 126, ["Mega"] = 157.5, ["Mega|Ride"] = 418.67, ["Mega|Fly|Ride"] = 407.54}},
    ["rbxassetid://114921997566126"] = {name = "S'mores Raccoon", prices = {["default"] = 51.19, ["Fly"] = 169.47, ["Ride"] = 125.98, ["Fly|Ride"] = 144.38, ["Neon"] = 300.57, ["Neon|Ride"] = 326.82, ["Neon|Fly|Ride"] = 427.34, ["Mega"] = 1197.68, ["Mega|Ride"] = 903, ["Mega|Fly|Ride"] = 1240.32}},
    ["rbxassetid://93038040448121"] = {name = "Nurse Shark", prices = {["default"] = 2.1, ["Ride"] = 36.74, ["Neon"] = 2.63, ["Neon|Ride"] = 1412.82, ["Mega"] = 49.65, ["Mega|Ride"] = 108.94, ["Mega|Fly|Ride"] = 326.17}},
    ["rbxassetid://13936750528"] = {name = "River", prices = {["default"] = 9.19}},
    ["rbxassetid://103142927308458"] = {name = "Black-Footed Ferret", prices = {["default"] = 2.1, ["Fly"] = 68.08, ["Ride"] = 47.6, ["Fly|Ride"] = 262.47, ["Neon"] = 3.82, ["Neon|Ride"] = 42.37, ["Neon|Fly|Ride"] = 328.11, ["Mega"] = 59.28, ["Mega|Fly"] = 101.07, ["Mega|Ride"] = 110.76, ["Mega|Fly|Ride"] = 279.58}},
    ["rbxassetid://3199974219"] = {name = "Pet Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13803784751"] = {name = "Happy Clam", prices = {["default"] = 124.68, ["Ride"] = 199.13, ["Fly|Ride"] = 458, ["Neon"] = 706.06, ["Neon|Ride"] = 786.19, ["Neon|Fly|Ride"] = 723.14, ["Mega"] = 2400.64, ["Mega|Fly|Ride"] = 2296.88}},
    ["rbxassetid://13665210525"] = {name = "Warthog", prices = {["default"] = 2.63, ["Ride"] = 52.5, ["Neon"] = 28.62, ["Neon|Ride"] = 141.74, ["Mega"] = 131.25, ["Mega|Ride"] = 150.82}},
    ["rbxassetid://18515939072"] = {name = "Black Marlin", prices = {["default"] = 2.1, ["Fly"] = 70.97, ["Ride"] = 22.92, ["Neon"] = 5.5, ["Neon|Ride"] = 42.38, ["Neon|Fly|Ride"] = 282.79, ["Mega"] = 40.25, ["Mega|Ride"] = 99.8, ["Mega|Fly|Ride"] = 209.69}},
    ["rbxassetid://16075008092"] = {name = "Fanghorn Tortoise", prices = {["default"] = 3.92, ["Ride"] = 26.25, ["Neon"] = 33.22, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 122.52, ["Mega"] = 338.89, ["Mega|Ride"] = 317.7, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://8566684181"] = {name = "Giant Black Scarab", prices = {["default"] = 7.86, ["Fly"] = 103.81, ["Ride"] = 20.94, ["Neon"] = 92.15, ["Neon|Ride"] = 121.78, ["Neon|Fly|Ride"] = 408.19, ["Mega"] = 131.25, ["Mega|Ride"] = 383.25, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://118691035196137"] = {name = "Shiver Wolf", prices = {["default"] = 32.82, ["Ride"] = 56.44, ["Fly|Ride"] = 282.79, ["Neon"] = 131.24, ["Neon|Ride"] = 213.94, ["Neon|Fly|Ride"] = 283.5, ["Mega"] = 457.94, ["Mega|Ride"] = 418.94, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://3743735223"] = {name = "Brown Bear", prices = {["default"] = 124.69, ["Fly"] = 341.25, ["Ride"] = 183.21, ["Fly|Ride"] = 307.15, ["Neon"] = 630, ["Neon|Ride"] = 493.54, ["Neon|Fly|Ride"] = 612.08, ["Mega|Ride"] = 2400.64, ["Mega|Fly|Ride"] = 2357.25}},
    ["rbxassetid://3934251801"] = {name = "Sloth", prices = {["default"] = 5.24, ["Fly"] = 18.62, ["Ride"] = 16.94, ["Fly|Ride"] = 39.41, ["Neon"] = 30.72, ["Neon|Fly"] = 98.44, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 72.12, ["Mega"] = 296.55, ["Mega|Ride"] = 418.3, ["Mega|Fly|Ride"] = 280.75}},
    ["rbxassetid://12139338880"] = {name = "Frogspawn", prices = {["default"] = 3.92, ["Ride"] = 55.31, ["Fly|Ride"] = 141.92, ["Neon"] = 15.75, ["Neon|Ride"] = 41.22, ["Neon|Fly|Ride"] = 211.83, ["Mega"] = 282.76, ["Mega|Ride"] = 169.45}},
    ["rbxassetid://8070926551"] = {name = "Snow Leopard", prices = {["default"] = 5.25, ["Fly"] = 218.02, ["Ride"] = 113.33, ["Fly|Ride"] = 211.83, ["Neon"] = 57.75, ["Neon|Ride"] = 106.32, ["Neon|Fly|Ride"] = 135.58, ["Mega"] = 367.5, ["Mega|Ride"] = 406.88, ["Mega|Fly|Ride"] = 836.58}},
    ["rbxassetid://76712147705770"] = {name = "Tuxedo Cat", prices = {["default"] = 43.31, ["Ride"] = 39.38, ["Fly|Ride"] = 173.25, ["Neon"] = 150.94, ["Neon|Fly"] = 423.65, ["Neon|Ride"] = 184.27, ["Neon|Fly|Ride"] = 253.98, ["Mega"] = 698.93, ["Mega|Ride"] = 728.44, ["Mega|Fly|Ride"] = 682.5}},
    ["rbxassetid://15685468962"] = {name = "Tasmanian Devil", prices = {["default"] = 14.42, ["Ride"] = 210, ["Neon"] = 131.14, ["Neon|Ride"] = 199.24, ["Mega"] = 702.95, ["Mega|Fly|Ride"] = 610.98}},
    ["rbxassetid://123288277753363"] = {name = "Tri-horned Treehopper", prices = {["default"] = 280.88, ["Ride"] = 316.63, ["Fly|Ride"] = 328.12, ["Neon"] = 987.07, ["Neon|Ride"] = 1050, ["Mega"] = 5365.68}},
    ["rbxassetid://6060987821"] = {name = "Yeti", prices = {["default"] = 30.92, ["Fly"] = 143.32, ["Ride"] = 33.21, ["Fly|Ride"] = 62.99, ["Neon"] = 211.83, ["Neon|Ride"] = 144.38, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 1010.63, ["Mega|Ride"] = 534.65, ["Mega|Fly|Ride"] = 659.74}},
    ["rbxassetid://9549841158"] = {name = "Zebra", prices = {["default"] = 2.1, ["Fly"] = 28.18, ["Ride"] = 12.46, ["Fly|Ride"] = 52.49, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 15.72, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 14.44, ["Mega|Ride"] = 40.69, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://13883282884"] = {name = "Hermit Crab", prices = {["default"] = 2.63, ["Ride"] = 45.93, ["Neon"] = 19.07, ["Neon|Ride"] = 69.91, ["Neon|Fly|Ride"] = 200.03, ["Mega"] = 1412.65, ["Mega|Ride"] = 143.07, ["Mega|Fly|Ride"] = 382.6}},
    ["rbxassetid://92626539723202"] = {name = "Sea Angel", prices = {["default"] = 2.1, ["Ride"] = 36.75, ["Fly|Ride"] = 100.09, ["Neon"] = 16.58, ["Neon|Ride"] = 75.32, ["Neon|Fly|Ride"] = 121.67, ["Mega"] = 65.62, ["Mega|Fly"] = 565.49, ["Mega|Ride"] = 138.49, ["Mega|Fly|Ride"] = 315.51}},
    ["rbxassetid://15848329383"] = {name = "Jellyfish", prices = {["default"] = 706.34, ["Fly|Ride"] = 942.88, ["Neon"] = 1553.68, ["Neon|Ride"] = 1443.75, ["Neon|Fly|Ride"] = 3663.95, ["Mega|Fly|Ride"] = 5034.75}},
    ["rbxassetid://5721843846"] = {name = "Sabertooth", prices = {["default"] = 2.1, ["Fly"] = 16.95, ["Ride"] = 15.9, ["Fly|Ride"] = 66.72, ["Neon"] = 15.94, ["Neon|Ride"] = 41.24, ["Neon|Fly|Ride"] = 70.97, ["Mega|Fly|Ride"] = 308.06}},
    ["rbxassetid://9475753090"] = {name = "Albatross", prices = {["default"] = 3.76, ["Fly"] = 15.74, ["Ride"] = 21, ["Fly|Ride"] = 57.75, ["Neon"] = 15.75, ["Neon|Ride"] = 70.97, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 292.28, ["Mega|Fly"] = 291.38, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 777.28}},
    ["rbxassetid://96894173636082"] = {name = "Clementine Owl", prices = {["default"] = 3.91, ["Fly"] = 28.62, ["Ride"] = 30.19, ["Fly|Ride"] = 70.97, ["Neon"] = 15.74, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 27.49, ["Neon|Fly|Ride"] = 131.22, ["Mega"] = 113.96, ["Mega|Ride"] = 122.51, ["Mega|Fly|Ride"] = 297.67}},
    ["rbxassetid://10318105683"] = {name = "Orange Butterfly", prices = {["default"] = 51.19, ["Fly"] = 94.5, ["Ride"] = 69.91, ["Fly|Ride"] = 84.74, ["Neon"] = 65.63, ["Neon|Fly|Ride"] = 423.65, ["Mega"] = 706.34, ["Mega|Ride"] = 845.25, ["Mega|Fly|Ride"] = 598.5}},
    ["rbxassetid://15937689999"] = {name = "Rattlesnake", prices = {["default"] = 2.1, ["Ride"] = 28.04, ["Fly|Ride"] = 99.57, ["Neon"] = 10.48, ["Neon|Ride"] = 57.21, ["Neon|Fly|Ride"] = 210, ["Mega"] = 91.08, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 141.91, ["Mega|Fly|Ride"] = 718.6}},
    ["rbxassetid://10971808447"] = {name = "Evil Basilisk", prices = {["default"] = 3.91, ["Fly"] = 52.49, ["Ride"] = 23.15, ["Fly|Ride"] = 141.92, ["Neon"] = 36.03, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 706.34, ["Mega|Fly"] = 779.4, ["Mega|Ride"] = 419.99, ["Mega|Fly|Ride"] = 780.94}},
    ["rbxassetid://99104623628550"] = {name = "Snorgle", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 19.69, ["Fly|Ride"] = 282.79, ["Neon"] = 3.91, ["Neon|Ride"] = 42.38, ["Neon|Fly|Ride"] = 84.74, ["Mega"] = 36.75, ["Mega|Ride"] = 69.57, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://136705425555561"] = {name = "Emperor Shrimp", prices = {["default"] = 5.75, ["Neon"] = 70.14, ["Neon|Fly|Ride"] = 240.42, ["Mega"] = 247.82}},
    ["rbxassetid://14398819258"] = {name = "Longhorn Cow", prices = {["default"] = 9.16, ["Ride"] = 26.25, ["Neon"] = 40.69, ["Neon|Ride"] = 150.01, ["Mega"] = 243.78, ["Mega|Ride"] = 302.26, ["Mega|Fly|Ride"] = 487.13}},
    ["rbxassetid://4708551284"] = {name = "Koala", prices = {["default"] = 7.7, ["Fly"] = 65.63, ["Ride"] = 25.74, ["Fly|Ride"] = 59.06, ["Neon"] = 45.02, ["Neon|Fly"] = 91.61, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 84.74, ["Mega"] = 611.37, ["Mega|Ride"] = 311.05, ["Mega|Fly|Ride"] = 317.87}},
    ["rbxassetid://4115249264"] = {name = "Zombie Buffalo", prices = {["default"] = 169.45, ["Fly"] = 282.79, ["Ride"] = 169.47, ["Fly|Ride"] = 234.07, ["Neon"] = 706.13, ["Neon|Ride"] = 960.6, ["Neon|Fly|Ride"] = 800.63, ["Mega|Fly|Ride"] = 4011}},
    ["rbxassetid://8939633862"] = {name = "Salamander", prices = {["default"] = 2.1, ["Fly"] = 16.96, ["Ride"] = 17.07, ["Fly|Ride"] = 55.8, ["Neon"] = 36.18, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 127.98, ["Mega"] = 176.32, ["Mega|Ride"] = 282.19, ["Mega|Fly|Ride"] = 209.69}},
    ["rbxassetid://7734902431"] = {name = "Halloween White Mummy Cat", prices = {["default"] = 2.1, ["Fly"] = 84.74, ["Ride"] = 23.63, ["Fly|Ride"] = 282.79, ["Neon"] = 10.49, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 141.79, ["Mega"] = 141.91, ["Mega|Ride"] = 252.67, ["Mega|Fly|Ride"] = 382.39}},
    ["rbxassetid://115869632070663"] = {name = "Snowball Pug", prices = {["default"] = 39.38, ["Ride"] = 117.45, ["Fly|Ride"] = 269.01, ["Neon"] = 89.12, ["Neon|Ride"] = 153.41, ["Neon|Fly|Ride"] = 346.5, ["Mega"] = 287.44, ["Mega|Ride"] = 369.48, ["Mega|Fly|Ride"] = 393.49}},
    ["rbxassetid://8077189379"] = {name = "Husky", prices = {["default"] = 32.8, ["Fly"] = 84.74, ["Ride"] = 74.82, ["Fly|Ride"] = 120.74, ["Neon"] = 281.73, ["Neon|Ride"] = 288.75, ["Neon|Fly|Ride"] = 1353.5, ["Mega|Ride"] = 1050, ["Mega|Fly|Ride"] = 1170.75}},
    ["rbxassetid://98003529163435"] = {name = "Maine Coon", prices = {["default"] = 10.48, ["Ride"] = 51.3, ["Fly|Ride"] = 100, ["Neon"] = 36.03, ["Neon|Fly"] = 70.98, ["Neon|Ride"] = 95.82, ["Neon|Fly|Ride"] = 153.45, ["Mega"] = 128.63, ["Mega|Fly"] = 471.24, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 315.58}},
    ["rbxassetid://12488273089"] = {name = "Yellow-lipped Sea Krait", prices = {["default"] = 2.1, ["Ride"] = 13.13, ["Fly|Ride"] = 49.8, ["Neon"] = 6.88, ["Neon|Ride"] = 86.63, ["Mega"] = 282.76, ["Mega|Fly|Ride"] = 252}},
    ["rbxassetid://96760582519875"] = {name = "Cozy Mistletroll", prices = {["default"] = 3.83, ["Fly"] = 42.38, ["Ride"] = 48.74, ["Fly|Ride"] = 229.69, ["Neon"] = 21, ["Neon|Ride"] = 87.91, ["Neon|Fly|Ride"] = 136.49, ["Mega"] = 141.75, ["Mega|Fly"] = 282.76, ["Mega|Ride"] = 282.79, ["Mega|Fly|Ride"] = 254.17}},
    ["rbxassetid://85229142142232"] = {name = "Bunny Swirl", prices = {["default"] = 85.32, ["Ride"] = 104.99, ["Fly|Ride"] = 153.45, ["Neon"] = 164.07, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 315, ["Mega"] = 471.19, ["Mega|Ride"] = 431.82, ["Mega|Fly|Ride"] = 511.88}},
    ["rbxassetid://121192022038625"] = {name = "Stygian Owl", prices = {["default"] = 2.1, ["Fly"] = 131.25, ["Neon"] = 5.12, ["Neon|Fly"] = 164.07, ["Neon|Ride"] = 30.91, ["Neon|Fly|Ride"] = 151.95, ["Mega"] = 48.57, ["Mega|Ride"] = 118.01, ["Mega|Fly|Ride"] = 308.44}},
    ["rbxassetid://83732262844708"] = {name = "Pain au Chat", prices = {["default"] = 3.93, ["Ride"] = 32.84, ["Neon"] = 31.5, ["Neon|Ride"] = 706.42, ["Neon|Fly|Ride"] = 418.35, ["Mega"] = 255.94, ["Mega|Ride"] = 313.69, ["Mega|Fly|Ride"] = 400.26}},
    ["rbxassetid://12792506715"] = {name = "Goose", prices = {["default"] = 1469.99, ["Ride"] = 1640.63, ["Fly|Ride"] = 1690.5, ["Neon|Ride"] = 3150, ["Neon|Fly|Ride"] = 3714.58, ["Mega|Fly|Ride"] = 12468.75}},
    ["rbxassetid://12779257292"] = {name = "Pudding Cat", prices = {["default"] = 13.13, ["Ride"] = 50.85, ["Neon"] = 65.63, ["Neon|Ride"] = 156.74, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 256.7, ["Mega|Ride"] = 294, ["Mega|Fly|Ride"] = 349.48}},
    ["rbxassetid://83376259738301"] = {name = "Mrs. Whiskerpips", prices = {["default"] = 6.38, ["Ride"] = 27.57, ["Fly|Ride"] = 93.21, ["Neon"] = 16.26, ["Neon|Ride"] = 35.43, ["Neon|Fly|Ride"] = 76.63, ["Mega"] = 79.32, ["Mega|Ride"] = 92.25, ["Mega|Fly|Ride"] = 153.41}},
    ["rbxassetid://110894046614323"] = {name = "Partridge", prices = {["default"] = 8.87, ["Ride"] = 57.2, ["Neon"] = 90.46, ["Neon|Ride"] = 282.79, ["Mega"] = 563.37, ["Mega|Fly|Ride"] = 357.94}},
    ["rbxassetid://114034119324343"] = {name = "Muskrat", prices = {["default"] = 2.1, ["Fly|Ride"] = 423.65, ["Neon"] = 2.1, ["Neon|Ride"] = 21.19, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 15.47, ["Mega|Ride"] = 40.69, ["Mega|Fly|Ride"] = 99.75}},
    ["rbxassetid://15547904644"] = {name = "Harp Seal", prices = {["default"] = 62.99, ["Ride"] = 110.25, ["Neon"] = 309.22, ["Neon|Ride"] = 422.59, ["Neon|Fly|Ride"] = 510.57, ["Mega"] = 997.49, ["Mega|Ride"] = 875.89, ["Mega|Fly|Ride"] = 997.49}},
    ["rbxassetid://14978702254"] = {name = "Scarecrow Cat", prices = {["default"] = 3.82, ["Ride"] = 21.19, ["Fly|Ride"] = 131.25, ["Neon"] = 23.02, ["Neon|Ride"] = 39.38, ["Mega"] = 127.1, ["Mega|Ride"] = 220.82, ["Mega|Fly|Ride"] = 406.88}},
    ["rbxassetid://95871612352029"] = {name = "Cold Cube", prices = {["default"] = 2.1, ["Ride"] = 28.84, ["Neon"] = 10.49, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 114.63, ["Mega|Ride"] = 133.46, ["Mega|Fly|Ride"] = 298.64}},
    ["rbxassetid://114456035353449"] = {name = "Bauble Buddies", prices = {["default"] = 28.86, ["Fly"] = 78.75, ["Ride"] = 39.38, ["Fly|Ride"] = 256.31, ["Neon"] = 102.26, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 249.38, ["Mega"] = 282.19, ["Mega|Ride"] = 321.57, ["Mega|Fly|Ride"] = 413.44}},
    ["rbxassetid://15383967605"] = {name = "Gingerbread Mouse", prices = {["default"] = 3.91, ["Fly"] = 30.72, ["Ride"] = 29.7, ["Fly|Ride"] = 99.56, ["Neon"] = 26.21, ["Neon|Fly"] = 49.25, ["Neon|Ride"] = 97.46, ["Neon|Fly|Ride"] = 122.52, ["Mega"] = 236.16, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 391.82}},
    ["rbxassetid://11767069383"] = {name = "Woolly Rhino", prices = {["default"] = 28.07, ["Ride"] = 153.45, ["Neon"] = 317.73, ["Neon|Ride"] = 847.17, ["Neon|Fly|Ride"] = 880.04, ["Mega"] = 989.07, ["Mega|Ride"] = 910.2, ["Mega|Fly|Ride"] = 1373.84}},
    ["rbxassetid://95133623103638"] = {name = "Samoyed", prices = {["default"] = 3.94, ["Ride"] = 57.21, ["Neon"] = 15.75, ["Neon|Ride"] = 88.59, ["Neon|Fly|Ride"] = 196.87, ["Mega"] = 98.44, ["Mega|Ride"] = 106.32, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://8071236757"] = {name = "St Bernard", prices = {["default"] = 5.75, ["Fly"] = 65.63, ["Ride"] = 24.5, ["Fly|Ride"] = 63.56, ["Neon"] = 66.66, ["Neon|Ride"] = 61.85, ["Neon|Fly|Ride"] = 141.91, ["Mega"] = 336.76, ["Mega|Ride"] = 328.13, ["Mega|Fly|Ride"] = 364.88}},
    ["rbxassetid://14276930615"] = {name = "Alley Cat", prices = {["default"] = 153.42, ["Ride"] = 156.19, ["Fly|Ride"] = 401.47, ["Neon"] = 526.32, ["Neon|Ride"] = 695.63, ["Neon|Fly|Ride"] = 847.28, ["Mega|Ride"] = 3053.31, ["Mega|Fly|Ride"] = 2214.19}},
    ["rbxassetid://6498256417"] = {name = "Dolphin", prices = {["default"] = 2.1, ["Fly"] = 21.2, ["Ride"] = 14.15, ["Fly|Ride"] = 6562.49, ["Neon"] = 11.79, ["Neon|Fly"] = 32.8, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 105.91, ["Mega|Ride"] = 122.51, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://7734900468"] = {name = "Halloween White Skeleton Dog", prices = {["default"] = 6.57, ["Fly"] = 52.59, ["Ride"] = 21, ["Fly|Ride"] = 61.85, ["Neon"] = 22.87, ["Neon|Ride"] = 39.37, ["Neon|Fly|Ride"] = 123.38, ["Mega"] = 211.8, ["Mega|Ride"] = 206.77, ["Mega|Fly|Ride"] = 295.32}},
    ["rbxassetid://9982202041"] = {name = "Poodle", prices = {["default"] = 2.1, ["Fly"] = 18.36, ["Ride"] = 13.13, ["Fly|Ride"] = 35.7, ["Neon"] = 2.1, ["Neon|Fly"] = 22.97, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 41.62, ["Mega"] = 9.16, ["Mega|Fly"] = 40.25, ["Mega|Ride"] = 27.57, ["Mega|Fly|Ride"] = 76}},
    ["rbxassetid://73671766703168"] = {name = "Pilot Gull", prices = {["default"] = 2.1, ["Fly"] = 38.56, ["Ride"] = 31.79, ["Neon"] = 2.1, ["Neon|Ride"] = 42.38, ["Neon|Fly|Ride"] = 76.74, ["Mega"] = 14.44, ["Mega|Fly"] = 85.32, ["Mega|Ride"] = 55.09, ["Mega|Fly|Ride"] = 76.72}},
    ["rbxassetid://14146127209"] = {name = "Indian Leopard", prices = {["default"] = 2.1, ["Fly"] = 132.82, ["Ride"] = 38.14, ["Neon"] = 6.38, ["Neon|Ride"] = 63.67, ["Mega"] = 176.32, ["Mega|Fly|Ride"] = 421.47}},
    ["rbxassetid://113558592714438"] = {name = "Seabed Creeper", prices = {["default"] = 96.47, ["Ride"] = 141.92, ["Neon"] = 423.65, ["Neon|Ride"] = 685.13, ["Neon|Fly|Ride"] = 630, ["Mega"] = 457.48, ["Mega|Ride"] = 577.5, ["Mega|Fly|Ride"] = 558.08}},
    ["rbxassetid://4281674713"] = {name = "Bee", prices = {["default"] = 2.1, ["Fly"] = 15.28, ["Ride"] = 16.69, ["Fly|Ride"] = 35.43, ["Neon"] = 9.7, ["Neon|Fly"] = 31.79, ["Neon|Ride"] = 25.43, ["Neon|Fly|Ride"] = 59.07, ["Mega"] = 102.89, ["Mega|Fly"] = 211.8, ["Mega|Ride"] = 114.19, ["Mega|Fly|Ride"] = 149.72}},
    ["rbxassetid://5862774392"] = {name = "Bat", prices = {["default"] = 2.63, ["Fly"] = 39.38, ["Ride"] = 19.29, ["Fly|Ride"] = 59.07, ["Neon"] = 14.34, ["Neon|Fly"] = 53.83, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 80.07, ["Mega"] = 108.94, ["Mega|Fly"] = 184.27, ["Mega|Ride"] = 78.72, ["Mega|Fly|Ride"] = 170.63}},
    ["rbxassetid://18223359092"] = {name = "Birthday Butterfly 2024", prices = {["default"] = 2.63, ["Fly"] = 129.94, ["Ride"] = 26.23, ["Fly|Ride"] = 115.71, ["Neon"] = 11.66, ["Neon|Ride"] = 28.88, ["Mega"] = 78.38, ["Mega|Fly"] = 213.46, ["Mega|Ride"] = 139.8, ["Mega|Fly|Ride"] = 185.07}},
    ["rbxassetid://17822765706"] = {name = "Pink Betta Fish", prices = {["default"] = 11.82, ["Fly"] = 65.63, ["Ride"] = 183.75, ["Neon"] = 49.8, ["Neon|Ride"] = 91.6, ["Neon|Fly|Ride"] = 184.59, ["Mega"] = 236.16, ["Mega|Fly"] = 457.95, ["Mega|Ride"] = 243.01, ["Mega|Fly|Ride"] = 330.41}},
    ["rbxassetid://14146174264"] = {name = "Rock Pigeon", prices = {["default"] = 2.63, ["Neon"] = 68.25, ["Neon|Ride"] = 148.86, ["Mega"] = 761.25, ["Mega|Ride"] = 366.36, ["Mega|Fly|Ride"] = 1270.75}},
    ["rbxassetid://11758575946"] = {name = "Water Moon Bear", prices = {["default"] = 2.1, ["Fly"] = 61.85, ["Ride"] = 16.26, ["Fly|Ride"] = 52.5, ["Neon"] = 12.89, ["Neon|Ride"] = 55.06, ["Neon|Fly|Ride"] = 114.33, ["Mega"] = 282.76, ["Mega|Ride"] = 131.18, ["Mega|Fly|Ride"] = 282.76}},
    ["rbxassetid://6498256132"] = {name = "Seahorse", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 18.34, ["Fly|Ride"] = 46.05, ["Neon"] = 13.13, ["Neon|Fly"] = 61.85, ["Neon|Ride"] = 20.14, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 378.31, ["Mega|Ride"] = 158.82, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://13664973582"] = {name = "Many Mackerel", prices = {["default"] = 203.33, ["Fly"] = 393.75, ["Ride"] = 224.79, ["Neon"] = 969.06, ["Neon|Ride"] = 873.64, ["Neon|Fly|Ride"] = 989.19, ["Mega|Fly|Ride"] = 3661.88}},
    ["rbxassetid://114806716799554"] = {name = "Ringmaster Gibbon", prices = {["default"] = 2.1, ["Fly|Ride"] = 105.92, ["Neon"] = 11.82, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 98.44, ["Mega|Ride"] = 305.69}},
    ["rbxassetid://14360917588"] = {name = "Magma Moose", prices = {["default"] = 3.94, ["Ride"] = 17.07, ["Fly|Ride"] = 61.85, ["Neon"] = 16.58, ["Neon|Ride"] = 36.03, ["Neon|Fly|Ride"] = 282.79, ["Mega"] = 138.74, ["Mega|Ride"] = 242.82, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://18957942216"] = {name = "Starhopper", prices = {["default"] = 3.92, ["Fly|Ride"] = 84.74, ["Neon"] = 12.71, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 620.46, ["Mega"] = 207.57, ["Mega|Fly"] = 183.75, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 282.76}},
    ["rbxassetid://3181727071"] = {name = "Puma", prices = {["default"] = 2.1, ["Fly"] = 26.23, ["Ride"] = 15.72, ["Fly|Ride"] = 31.5, ["Neon"] = 2.1, ["Neon|Fly"] = 21.2, ["Neon|Ride"] = 15.89, ["Neon|Fly|Ride"] = 41.99, ["Mega"] = 22.92, ["Mega|Fly"] = 84, ["Mega|Ride"] = 35.51, ["Mega|Fly|Ride"] = 101.07}},
    ["rbxassetid://4841039508"] = {name = "Rock", prices = {["default"] = 4.59, ["Fly"] = 44.63, ["Ride"] = 21.2, ["Fly|Ride"] = 91.65, ["Neon"] = 14.44, ["Neon|Fly"] = 184.3, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 109.09, ["Mega"] = 120.73, ["Mega|Ride"] = 106.32, ["Mega|Fly|Ride"] = 221.5}},
    ["rbxassetid://94235745630523"] = {name = "Rainbow Trout", prices = {["default"] = 3.93, ["Fly"] = 36.03, ["Ride"] = 65.63, ["Neon"] = 10.59, ["Neon|Ride"] = 282.79, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 32.84, ["Mega|Ride"] = 423.59, ["Mega|Fly|Ride"] = 1004.07}},
    ["rbxassetid://4440867249"] = {name = "Llama", prices = {["default"] = 85.31, ["Fly"] = 127.1, ["Ride"] = 87.93, ["Fly|Ride"] = 150.67, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 437.07, ["Mega|Ride"] = 3531.6, ["Mega|Fly|Ride"] = 1553.48}},
    ["rbxassetid://11571113805"] = {name = "Bloodhound", prices = {["default"] = 5.18, ["Fly"] = 78.75, ["Neon"] = 27.29, ["Neon|Ride"] = 70.98, ["Neon|Fly|Ride"] = 253.94, ["Mega"] = 122.84, ["Mega|Ride"] = 164.07, ["Mega|Fly|Ride"] = 321.92}},
    ["rbxassetid://78423968285099"] = {name = "Wren", prices = {["default"] = 2.1, ["Ride"] = 70.97, ["Fly|Ride"] = 127.1, ["Neon"] = 6.43, ["Neon|Fly|Ride"] = 514.12, ["Mega"] = 69.57, ["Mega|Ride"] = 113.32, ["Mega|Fly|Ride"] = 381.94}},
    ["rbxassetid://110871792705214"] = {name = "Burger Bear", prices = {["default"] = 68.25, ["Fly"] = 141.92, ["Ride"] = 39.38, ["Fly|Ride"] = 350.38, ["Neon"] = 178.5, ["Neon|Fly"] = 423.65, ["Neon|Ride"] = 220.07, ["Neon|Fly|Ride"] = 332.52, ["Mega"] = 552.57, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 962.07}},
    ["rbxassetid://3181727637"] = {name = "Fennec Fox", prices = {["default"] = 2.1, ["Fly"] = 13.12, ["Ride"] = 12.44, ["Fly|Ride"] = 305.72, ["Neon"] = 2.1, ["Neon|Fly"] = 15.89, ["Neon|Ride"] = 16.96, ["Neon|Fly|Ride"] = 32.54, ["Mega"] = 20.29, ["Mega|Ride"] = 54.48, ["Mega|Fly|Ride"] = 126}},
    ["rbxassetid://115530716039589"] = {name = "Milk Choccybunny", prices = {["default"] = 2.1, ["Neon"] = 3.36, ["Neon|Ride"] = 42.38, ["Mega"] = 31.5, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 73.5}},
    ["rbxassetid://83001092186817"] = {name = "White Choccybunny", prices = {["default"] = 2.1, ["Fly"] = 70.97, ["Ride"] = 70.97, ["Fly|Ride"] = 105.92, ["Neon"] = 6.54, ["Neon|Ride"] = 68.98, ["Mega"] = 56.37, ["Mega|Ride"] = 113.7, ["Mega|Fly|Ride"] = 248.07}},
    ["rbxassetid://103795616446776"] = {name = "Waffle Wyrm", prices = {["default"] = 3.56, ["Fly"] = 45.81, ["Ride"] = 32.84, ["Fly|Ride"] = 137.41, ["Neon"] = 13.1, ["Neon|Ride"] = 64.3, ["Neon|Fly|Ride"] = 143, ["Mega"] = 91.88, ["Mega|Ride"] = 129.4, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://9982358951"] = {name = "Orangutan", prices = {["default"] = 2.1, ["Ride"] = 14.43, ["Fly|Ride"] = 24.94, ["Neon"] = 2.1, ["Neon|Ride"] = 20.94, ["Neon|Fly|Ride"] = 54.04, ["Mega"] = 13.11, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 102.38}},
    ["rbxassetid://129021417712364"] = {name = "Kage Crow", prices = {["default"] = 10.49, ["Ride"] = 42, ["Fly|Ride"] = 54.55, ["Neon"] = 43.66, ["Neon|Fly"] = 153.45, ["Neon|Ride"] = 113.33, ["Neon|Fly|Ride"] = 141.91, ["Mega"] = 305.69, ["Mega|Ride"] = 141.91, ["Mega|Fly|Ride"] = 407.4}},
    ["rbxassetid://4849941238"] = {name = "Hedgehog", prices = {["default"] = 2552.9, ["Ride"] = 2332.32, ["Fly|Ride"] = 2362.5, ["Neon|Ride"] = 9531.67, ["Neon|Fly|Ride"] = 7218.75, ["Mega|Fly|Ride"] = 29509.59}},
    ["rbxassetid://4800190144"] = {name = "Ginger Cat", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 15.43, ["Fly|Ride"] = 45.94, ["Neon"] = 7.88, ["Neon|Fly"] = 61.84, ["Neon|Ride"] = 22.92, ["Neon|Fly|Ride"] = 51.19, ["Mega"] = 52.5, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 157.49}},
    ["rbxassetid://18119333909"] = {name = "Rodeo Bull", prices = {["default"] = 2.63, ["Neon"] = 15.52, ["Neon|Fly|Ride"] = 229.01, ["Mega"] = 39.38, ["Mega|Ride"] = 142.97, ["Mega|Fly|Ride"] = 847.17}},
    ["rbxassetid://11837080223"] = {name = "Highland Cow", prices = {["default"] = 22.32, ["Ride"] = 34.13, ["Fly|Ride"] = 61.85, ["Neon"] = 89.25, ["Neon|Ride"] = 118.13, ["Mega"] = 380.24, ["Mega|Fly"] = 529.49, ["Mega|Ride"] = 382.86, ["Mega|Fly|Ride"] = 569.08}},
    ["rbxassetid://14398816006"] = {name = "Rooster", prices = {["default"] = 137.68, ["Ride"] = 175.88, ["Fly|Ride"] = 141.92, ["Neon"] = 141.91, ["Neon|Ride"] = 169.47, ["Neon|Fly|Ride"] = 1130.05, ["Mega"] = 735, ["Mega|Ride"] = 532.88, ["Mega|Fly|Ride"] = 757.32}},
    ["rbxassetid://3409444089"] = {name = "Hyena", prices = {["default"] = 157.2, ["Fly"] = 1412.82, ["Ride"] = 209.72, ["Fly|Ride"] = 246.75, ["Neon|Ride"] = 774.38, ["Neon|Fly|Ride"] = 742.88, ["Mega"] = 6353.68, ["Mega|Fly|Ride"] = 2890.34}},
    ["rbxassetid://127067345833475"] = {name = "Hummingbird", prices = {["default"] = 3.92, ["Ride"] = 31.5, ["Fly|Ride"] = 95.33, ["Neon"] = 26.25, ["Neon|Fly"] = 36.03, ["Neon|Ride"] = 110.16, ["Neon|Fly|Ride"] = 115.5, ["Mega"] = 393.75, ["Mega|Fly"] = 148.26, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://130497948875084"] = {name = "Marabou Stork", prices = {["default"] = 2.1, ["Ride"] = 63.56, ["Fly|Ride"] = 131.25, ["Neon"] = 8.49, ["Mega"] = 78.38, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 281.7}},
    ["rbxassetid://127017727552531"] = {name = "Angus Calf", prices = {["default"] = 2.1, ["Ride"] = 42.37, ["Fly|Ride"] = 99.53, ["Neon"] = 6.39, ["Neon|Ride"] = 45.81, ["Neon|Fly|Ride"] = 229.01, ["Mega"] = 64.32, ["Mega|Fly"] = 141.75, ["Mega|Ride"] = 85.32, ["Mega|Fly|Ride"] = 196.74}},
    ["rbxassetid://12779130089"] = {name = "Sprout Snail", prices = {["default"] = 14.37, ["Ride"] = 55.13, ["Fly|Ride"] = 141.92, ["Neon|Ride"] = 93.33, ["Mega"] = 476.39, ["Mega|Ride"] = 421.47, ["Mega|Fly|Ride"] = 439.04}},
    ["rbxassetid://117824155556510"] = {name = "Princess Mare", prices = {["default"] = 2.1, ["Ride"] = 52.5, ["Neon"] = 2.1, ["Neon|Ride"] = 37.08, ["Mega"] = 15.75, ["Mega|Fly"] = 99.56, ["Mega|Ride"] = 84.73}},
    ["rbxassetid://122766274014139"] = {name = "Gaelic Fae", prices = {["default"] = 82.69, ["Ride"] = 105, ["Fly|Ride"] = 169.47, ["Neon"] = 452.82, ["Neon|Ride"] = 409.5, ["Neon|Fly|Ride"] = 400.35, ["Mega"] = 1417.5, ["Mega|Fly|Ride"] = 1529.12}},
    ["rbxassetid://17255807019"] = {name = "Weevil", prices = {["default"] = 2.1, ["Ride"] = 32.29, ["Neon"] = 4.59, ["Neon|Ride"] = 151.14, ["Neon|Fly|Ride"] = 282.79, ["Mega"] = 74, ["Mega|Ride"] = 122.07}},
    ["rbxassetid://3743720235"] = {name = "Capybara", prices = {["default"] = 50.17, ["Ride"] = 82.83, ["Fly|Ride"] = 216.04, ["Neon"] = 339.94, ["Neon|Ride"] = 494.54, ["Neon|Fly|Ride"] = 702.19, ["Mega"] = 1836.22, ["Mega|Ride"] = 2824.22, ["Mega|Fly|Ride"] = 1582.07}},
    ["rbxassetid://106815320234576"] = {name = "Ehecatl", prices = {["default"] = 2.1, ["Fly"] = 19.07, ["Ride"] = 16.72, ["Fly|Ride"] = 65.56, ["Neon"] = 3.62, ["Neon|Fly"] = 70.97, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 127.1, ["Mega"] = 28.87, ["Mega|Ride"] = 135.11, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://110449571836616"] = {name = "Irish Setter", prices = {["default"] = 2.1, ["Ride"] = 2824.56, ["Neon"] = 9.71, ["Neon|Fly|Ride"] = 282.79, ["Mega"] = 65.37, ["Mega|Ride"] = 170.29, ["Mega|Fly|Ride"] = 307.13}},
    ["rbxassetid://93751644677101"] = {name = "Winter Doe", prices = {["default"] = 2.63, ["Fly"] = 84.74, ["Ride"] = 40.08, ["Neon"] = 27.57, ["Neon|Fly"] = 291.38, ["Neon|Ride"] = 44.63, ["Neon|Fly|Ride"] = 282.79, ["Mega"] = 105, ["Mega|Ride"] = 303.94, ["Mega|Fly|Ride"] = 279.58}},
    ["rbxassetid://90667836208550"] = {name = "Munchkin Cat", prices = {["default"] = 656.25, ["Fly"] = 611.44, ["Ride"] = 704.82, ["Fly|Ride"] = 599.82, ["Neon"] = 1081.5, ["Neon|Ride"] = 1181.25, ["Neon|Fly|Ride"] = 1260, ["Mega"] = 4024, ["Mega|Ride"] = 3219.57, ["Mega|Fly|Ride"] = 3543.75}},
    ["rbxassetid://3743734696"] = {name = "Rhino", prices = {["default"] = 31.03, ["Ride"] = 45.94, ["Fly|Ride"] = 96.23, ["Neon"] = 153.86, ["Neon|Ride"] = 137.41, ["Neon|Fly|Ride"] = 184.21, ["Mega"] = 1073.78, ["Mega|Ride"] = 962.07, ["Mega|Fly|Ride"] = 992.6}},
    ["rbxassetid://7734928397"] = {name = "Halloween Blue Scorpion", prices = {["default"] = 2.1, ["Fly"] = 32.96, ["Ride"] = 17.05, ["Fly|Ride"] = 40.25, ["Neon"] = 6.88, ["Neon|Fly"] = 42.38, ["Neon|Ride"] = 36.03, ["Neon|Fly|Ride"] = 105.89, ["Mega"] = 111.57, ["Mega|Ride"] = 69.57, ["Mega|Fly|Ride"] = 141.75}},
    ["rbxassetid://116859365721104"] = {name = "Shadow Dragon Ducky", prices = {["default"] = 7.86, ["Fly"] = 111.57, ["Ride"] = 40.08, ["Fly|Ride"] = 96.39, ["Neon"] = 30.17, ["Neon|Fly"] = 113.33, ["Neon|Ride"] = 54.37, ["Neon|Fly|Ride"] = 194.88, ["Mega"] = 195.83, ["Mega|Fly"] = 855.74, ["Mega|Ride"] = 249.38, ["Mega|Fly|Ride"] = 325.12}},
    ["rbxassetid://6060991084"] = {name = "Musk Ox", prices = {["default"] = 15.75, ["Ride"] = 19.29, ["Fly|Ride"] = 63.56, ["Neon"] = 45.82, ["Neon|Ride"] = 74.87, ["Neon|Fly|Ride"] = 153.42, ["Mega"] = 731.73, ["Mega|Ride"] = 282.76, ["Mega|Fly|Ride"] = 409.82}},
    ["rbxassetid://119284351481681"] = {name = "Violet Friend", prices = {["default"] = 3.86, ["Neon"] = 6.57, ["Neon|Ride"] = 70.97, ["Mega"] = 45.94, ["Mega|Ride"] = 115.73, ["Mega|Fly|Ride"] = 511.88}},
    ["rbxassetid://10971808356"] = {name = "Basilisk", prices = {["default"] = 2.63, ["Fly"] = 51.18, ["Ride"] = 15.81, ["Fly|Ride"] = 55.13, ["Neon"] = 11.63, ["Neon|Ride"] = 76.94, ["Neon|Fly|Ride"] = 62.5, ["Mega"] = 198.03, ["Mega|Ride"] = 341.18}},
    ["rbxassetid://3744706727"] = {name = "Platypus", prices = {["default"] = 107.63, ["Ride"] = 101.07, ["Fly|Ride"] = 167.19, ["Neon|Ride"] = 994.48, ["Neon|Fly|Ride"] = 705.36, ["Mega|Fly|Ride"] = 4235.79}},
    ["rbxassetid://12480556316"] = {name = "Black Macaque", prices = {["default"] = 32.8, ["Ride"] = 78.39, ["Neon"] = 152.25}},
    ["rbxassetid://4849941000"] = {name = "Dalmatian", prices = {["default"] = 2218.13, ["Ride"] = 2205, ["Fly|Ride"] = 2231.25, ["Neon"] = 12708.89, ["Neon|Fly|Ride"] = 5381.25, ["Mega|Fly|Ride"] = 19772.03}},
    ["rbxassetid://139319822015938"] = {name = "Sea Skeleton Panda", prices = {["default"] = 2.1, ["Fly"] = 65625, ["Ride"] = 22.31, ["Fly|Ride"] = 137.82, ["Neon"] = 8.49, ["Neon|Fly"] = 153.45, ["Neon|Ride"] = 52.49, ["Neon|Fly|Ride"] = 185.35, ["Mega"] = 122.07, ["Mega|Fly|Ride"] = 422.58}},
    ["rbxassetid://104838807480936"] = {name = "Winter Fawn", prices = {["default"] = 2.1, ["Ride"] = 30.91, ["Neon"] = 11.46, ["Neon|Ride"] = 47.22, ["Neon|Fly|Ride"] = 78.39, ["Mega"] = 95.82, ["Mega|Ride"] = 198.85, ["Mega|Fly|Ride"] = 301.88}},
    ["rbxassetid://100705885132301"] = {name = "Cabbit", prices = {["default"] = 1312.5, ["Ride"] = 1575, ["Fly|Ride"] = 1442.44, ["Neon|Ride"] = 4035.94, ["Neon|Fly|Ride"] = 4972.36, ["Mega|Ride"] = 16026.07, ["Mega|Fly|Ride"] = 12665.63}},
    ["rbxassetid://12480406935"] = {name = "Binturong", prices = {["default"] = 66.94, ["Neon"] = 528.5, ["Neon|Ride"] = 209.72, ["Mega|Ride"] = 654.94, ["Mega|Fly|Ride"] = 915.89}},
    ["rbxassetid://73245262062822"] = {name = "Prism Snake", prices = {["default"] = 2.1, ["Ride"] = 23.29, ["Fly|Ride"] = 423.65, ["Neon"] = 13.12, ["Neon|Ride"] = 105.92, ["Mega"] = 147, ["Mega|Ride"] = 325.12, ["Mega|Fly|Ride"] = 365.54}},
    ["rbxassetid://113717425344888"] = {name = "Magpie", prices = {["default"] = 2.1, ["Ride"] = 32.82, ["Neon"] = 3.93, ["Neon|Ride"] = 31.82, ["Mega"] = 18.38, ["Mega|Ride"] = 68.25}},
    ["rbxassetid://10318105900"] = {name = "Purple Butterfly", prices = {["default"] = 120.89, ["Ride"] = 236.25, ["Neon"] = 612.59, ["Neon|Fly"] = 551.25, ["Neon|Fly|Ride"] = 972.24, ["Mega"] = 8471.56, ["Mega|Fly|Ride"] = 2289.7}},
    ["rbxassetid://95049698731940"] = {name = "Throwback Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15503941919"] = {name = "Arctic Hare", prices = {["default"] = 2.1, ["Fly"] = 21.2, ["Ride"] = 70.96, ["Neon"] = 13.13, ["Neon|Ride"] = 61.43, ["Neon|Fly|Ride"] = 318.94, ["Mega"] = 139.8, ["Mega|Ride"] = 181.13, ["Mega|Fly|Ride"] = 402.41}},
    ["rbxassetid://10274421272"] = {name = "Royal Corgi", prices = {["default"] = 168, ["Neon"] = 576.16, ["Neon|Ride"] = 485.63, ["Neon|Fly|Ride"] = 459.38, ["Mega"] = 3017.44, ["Mega|Ride"] = 2493.75, ["Mega|Fly|Ride"] = 1509.38}},
    ["rbxassetid://13978968837"] = {name = "Bird of Paradise", prices = {["default"] = 7.33, ["Fly"] = 98.44, ["Neon"] = 30.94, ["Neon|Ride"] = 70.35, ["Mega"] = 110.24, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://3261465850"] = {name = "Pink Cat", prices = {["default"] = 269.07, ["Ride"] = 396.11, ["Fly|Ride"] = 412.91, ["Neon"] = 1038.97, ["Neon|Ride"] = 1191.75, ["Neon|Fly|Ride"] = 853.13, ["Mega|Fly|Ride"] = 4427.12}},
    ["rbxassetid://8969010905"] = {name = "Red Fox", prices = {["default"] = 3.56, ["Fly"] = 91.88, ["Ride"] = 24.94, ["Fly|Ride"] = 588, ["Neon"] = 33.91, ["Neon|Ride"] = 63.55, ["Neon|Fly|Ride"] = 134.51, ["Mega"] = 214.36, ["Mega|Ride"] = 209.98, ["Mega|Fly|Ride"] = 305.69}},
    ["rbxassetid://3181728128"] = {name = "Red Panda", prices = {["default"] = 2.1, ["Fly"] = 14.13, ["Ride"] = 15.36, ["Fly|Ride"] = 42.38, ["Neon"] = 3.54, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 28.62, ["Neon|Fly|Ride"] = 49.88, ["Mega"] = 38.06, ["Mega|Ride"] = 70.96, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://13077769577"] = {name = "Pelican", prices = {["default"] = 984.38, ["Ride"] = 984.38, ["Fly|Ride"] = 1050, ["Neon"] = 4427.66, ["Neon|Fly|Ride"] = 5649.11, ["Mega|Fly|Ride"] = 17222.68}},
    ["rbxassetid://115281603518501"] = {name = "DJ Snooze", prices = {["default"] = 3.66, ["Ride"] = 51.98, ["Neon"] = 15.9, ["Mega"] = 141.91, ["Mega|Ride"] = 210.74, ["Mega|Fly|Ride"] = 305.69}},
    ["rbxassetid://111847888001946"] = {name = "Choco Penguin", prices = {["default"] = 6.12, ["Fly"] = 28.88, ["Ride"] = 33.9, ["Fly|Ride"] = 99.57, ["Neon"] = 19.66, ["Neon|Fly"] = 52.5, ["Neon|Ride"] = 52.54, ["Neon|Fly|Ride"] = 105, ["Mega"] = 129.93, ["Mega|Ride"] = 169.45, ["Mega|Fly|Ride"] = 357}},
    ["rbxassetid://4621220487"] = {name = "Panda", prices = {["default"] = 39.38, ["Fly"] = 50.85, ["Ride"] = 43.19, ["Fly|Ride"] = 70.79, ["Neon"] = 213.94, ["Neon|Fly"] = 12600, ["Neon|Ride"] = 165.99, ["Neon|Fly|Ride"] = 137.82, ["Mega|Fly|Ride"] = 892.5}},
    ["rbxassetid://12917347184"] = {name = "Flower Power Duckling", prices = {["default"] = 21.77, ["Fly"] = 65.63, ["Ride"] = 26.25, ["Fly|Ride"] = 140.44, ["Neon"] = 61.69, ["Neon|Ride"] = 97.13, ["Neon|Fly|Ride"] = 222.14, ["Mega|Ride"] = 380.1, ["Mega|Fly|Ride"] = 421.47}},
    ["rbxassetid://93775555430694"] = {name = "Pumpkin Friend", prices = {["default"] = 30.86, ["Ride"] = 39.37, ["Fly|Ride"] = 504, ["Neon"] = 103.8, ["Neon|Ride"] = 257.25, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 654.29, ["Mega|Fly|Ride"] = 366.36}},
    ["rbxassetid://83317902236850"] = {name = "Kakapo", prices = {["default"] = 2.1, ["Ride"] = 185.3, ["Fly|Ride"] = 153.45, ["Neon"] = 2.1, ["Neon|Ride"] = 90.46, ["Mega"] = 15.9, ["Mega|Ride"] = 108.94, ["Mega|Fly|Ride"] = 139.8}},
    ["rbxassetid://5862774043"] = {name = "Ghost Bunny", prices = {["default"] = 38.56, ["Fly"] = 52.5, ["Ride"] = 45.6, ["Fly|Ride"] = 93.69, ["Neon"] = 423.65, ["Neon|Fly"] = 288.75, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 256.86, ["Mega"] = 3388.64, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://10639131895"] = {name = "Spider Crab", prices = {["default"] = 2.1, ["Fly"] = 743.1, ["Ride"] = 19.69, ["Fly|Ride"] = 105, ["Neon|Ride"] = 99.63}},
    ["rbxassetid://10193736072"] = {name = "Red Crowned Crane", prices = {["default"] = 2.1, ["Fly"] = 36.03, ["Ride"] = 18.36, ["Fly|Ride"] = 70.93, ["Neon"] = 27.49, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 64.32, ["Neon|Fly|Ride"] = 57.21, ["Mega"] = 538.97, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://13804047294"] = {name = "Arctic Tern", prices = {["default"] = 2.1, ["Ride"] = 42.37, ["Neon"] = 21, ["Neon|Fly|Ride"] = 550.74, ["Mega"] = 187.69}},
    ["rbxassetid://14883937353"] = {name = "Ghost Dog", prices = {["default"] = 31.78, ["Fly"] = 131.22, ["Ride"] = 65.58, ["Fly|Ride"] = 529.55, ["Neon"] = 104.99, ["Neon|Ride"] = 211.3, ["Neon|Fly|Ride"] = 296.56, ["Mega|Ride"] = 459.36, ["Mega|Fly|Ride"] = 528.94}},
    ["rbxassetid://103241919688695"] = {name = "2025 Birthday Butterfly", prices = {["default"] = 3.94, ["Fly"] = 65.63, ["Neon"] = 15.75, ["Neon|Ride"] = 78.75, ["Mega"] = 229.69}},
    ["rbxassetid://86594144838863"] = {name = "Tree Frog", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 2.1, ["Neon|Ride"] = 24.33, ["Mega"] = 11.74, ["Mega|Fly|Ride"] = 153.42}},
    ["rbxassetid://99048375832409"] = {name = "Shih Tzu", prices = {["default"] = 2.1, ["Fly"] = 34.12, ["Ride"] = 20.14, ["Neon"] = 2.1, ["Neon|Ride"] = 31.5, ["Neon|Fly|Ride"] = 282.79, ["Mega"] = 13.13, ["Mega|Ride"] = 30.19, ["Mega|Fly|Ride"] = 113.82}},
    ["rbxassetid://6998403122"] = {name = "Kirin", prices = {["default"] = 2.1, ["Fly"] = 29.6, ["Ride"] = 28.62, ["Fly|Ride"] = 59.01, ["Neon"] = 9.17, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 100.76, ["Mega"] = 75.96, ["Mega|Ride"] = 59.3, ["Mega|Fly|Ride"] = 111.57}},
    ["rbxassetid://15930472964"] = {name = "Gila Monster", prices = {["default"] = 2.1, ["Ride"] = 28.88, ["Fly|Ride"] = 5152.44, ["Neon"] = 18.38, ["Mega|Ride"] = 282.76, ["Mega|Fly|Ride"] = 305.69}},
    ["rbxassetid://5721843144"] = {name = "Dilophosaurus", prices = {["default"] = 2.1, ["Fly"] = 70.97, ["Ride"] = 15.74, ["Fly|Ride"] = 48.72, ["Neon"] = 15.43, ["Neon|Fly"] = 240.42, ["Neon|Ride"] = 27.56, ["Neon|Fly|Ride"] = 141.92, ["Mega"] = 190.62, ["Mega|Fly|Ride"] = 276.94}},
    ["rbxassetid://109520235810036"] = {name = "Mini Schnauzer", prices = {["default"] = 59.07, ["Ride"] = 131.25, ["Fly|Ride"] = 529.55, ["Neon"] = 170.63, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 492.19, ["Mega"] = 562.32, ["Mega|Ride"] = 706.34, ["Mega|Fly|Ride"] = 817.57}},
    ["rbxassetid://3181728229"] = {name = "Snow Cat", prices = {["default"] = 2.1, ["Fly"] = 17.19, ["Ride"] = 18.04, ["Fly|Ride"] = 42.37, ["Neon"] = 4.25, ["Neon|Fly"] = 21.2, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 44.73, ["Mega"] = 21, ["Mega|Fly"] = 42.37, ["Mega|Ride"] = 53.8, ["Mega|Fly|Ride"] = 97.44}},
    ["rbxassetid://4506925747"] = {name = "Wolf", prices = {["default"] = 7.76, ["Fly"] = 58.01, ["Ride"] = 19.06, ["Fly|Ride"] = 45.94, ["Neon"] = 26.24, ["Neon|Fly"] = 84.74, ["Neon|Ride"] = 38.04, ["Neon|Fly|Ride"] = 127.11, ["Mega"] = 522.38, ["Mega|Ride"] = 196.83, ["Mega|Fly|Ride"] = 354.38}},
    ["rbxassetid://5862774473"] = {name = "Albino Bat", prices = {["default"] = 11.8, ["Fly"] = 52.5, ["Ride"] = 21, ["Fly|Ride"] = 69.71, ["Neon"] = 160.32, ["Neon|Fly"] = 153.45, ["Neon|Ride"] = 52.49, ["Neon|Fly|Ride"] = 100.44, ["Mega"] = 1270.75, ["Mega|Ride"] = 288.75, ["Mega|Fly|Ride"] = 368.76}},
    ["rbxassetid://14978701751"] = {name = "Scarecrow", prices = {["default"] = 2.1, ["Fly"] = 140.43, ["Ride"] = 39.38, ["Fly|Ride"] = 65.63, ["Neon"] = 10.5, ["Neon|Fly"] = 76.74, ["Neon|Ride"] = 52.97, ["Neon|Fly|Ride"] = 229.01, ["Mega"] = 168.38, ["Mega|Ride"] = 175.88}},
    ["rbxassetid://10235589000"] = {name = "Corgi", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 15.73, ["Fly|Ride"] = 48.74, ["Neon"] = 2.63, ["Neon|Fly"] = 60.9, ["Neon|Ride"] = 19.07, ["Neon|Fly|Ride"] = 61.83, ["Mega"] = 98.44, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 52.74, ["Mega|Fly|Ride"] = 117.94}},
    ["rbxassetid://103710623311342"] = {name = "Ghost Chick", prices = {["default"] = 2.63, ["Ride"] = 28.62, ["Neon"] = 15.41, ["Neon|Ride"] = 62.19, ["Neon|Fly|Ride"] = 211.83, ["Mega"] = 84.73, ["Mega|Fly"] = 735, ["Mega|Ride"] = 137.68, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://4440866423"] = {name = "Cow", prices = {["default"] = 1273.12, ["Fly"] = 1312.5, ["Ride"] = 1050, ["Fly|Ride"] = 1365, ["Neon"] = 4235.8, ["Neon|Ride"] = 3037.49, ["Neon|Fly|Ride"] = 2831.07, ["Mega|Fly|Ride"] = 7086.19}},
    ["rbxassetid://15093139154"] = {name = "Slime", prices = {["default"] = 85.87, ["Ride"] = 103.07, ["Neon"] = 257.25, ["Neon|Ride"] = 458, ["Neon|Fly|Ride"] = 389.3, ["Mega"] = 1221.56, ["Mega|Fly|Ride"] = 1102.5}},
    ["rbxassetid://82170828935980"] = {name = "Dracula Fish", prices = {["default"] = 2.1, ["Fly"] = 62.93, ["Ride"] = 70.97, ["Neon"] = 5.13, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 315, ["Mega"] = 43.32, ["Mega|Ride"] = 91.68, ["Mega|Fly|Ride"] = 565.49}},
    ["rbxassetid://11109302289"] = {name = "Zombie Wolf", prices = {["default"] = 36.75, ["Ride"] = 60.98, ["Fly|Ride"] = 153.57, ["Neon"] = 226.42, ["Neon|Ride"] = 208.69, ["Neon|Fly|Ride"] = 458, ["Mega"] = 2017.22, ["Mega|Ride"] = 761.61, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://15369729071"] = {name = "Nutcracker Squirrel", prices = {["default"] = 3.42, ["Ride"] = 22.32, ["Neon"] = 24.94, ["Neon|Ride"] = 57.63, ["Neon|Fly|Ride"] = 141.92, ["Mega"] = 118.13, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 451.13}},
    ["rbxassetid://9800792849"] = {name = "Goat", prices = {["default"] = 279.65, ["Fly"] = 915.99, ["Ride"] = 507.01, ["Fly|Ride"] = 478.71, ["Neon|Ride"] = 3937.5, ["Neon|Fly|Ride"] = 1076.25, ["Mega|Fly|Ride"] = 3806.25}},
    ["rbxassetid://12509687499"] = {name = "Banded Palm Civet", prices = {["default"] = 2.1, ["Ride"] = 52.5, ["Fly|Ride"] = 183.21, ["Neon"] = 83.68, ["Neon|Ride"] = 93.21, ["Mega"] = 99.56, ["Mega|Fly"] = 282.76, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://10381386150"] = {name = "Rhino Beetle", prices = {["default"] = 2.1, ["Fly|Ride"] = 45.81, ["Neon"] = 17.19}},
    ["rbxassetid://130734656883878"] = {name = "Merry Mistletroll", prices = {["default"] = 17.07, ["Ride"] = 39.38, ["Fly|Ride"] = 91.88, ["Neon"] = 95.82, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 245.01, ["Mega|Ride"] = 328.3, ["Mega|Fly|Ride"] = 404.28}},
    ["rbxassetid://15923337068"] = {name = "Oryx", prices = {["default"] = 2.1, ["Ride"] = 42.38, ["Neon"] = 21, ["Mega|Ride"] = 282.76}},
    ["rbxassetid://6245080365"] = {name = "Ox", prices = {["default"] = 2.1, ["Fly"] = 15.78, ["Ride"] = 15.58, ["Fly|Ride"] = 31.5, ["Neon"] = 2.1, ["Neon|Fly"] = 29.58, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 138.53, ["Mega"] = 27.56, ["Mega|Ride"] = 34.42, ["Mega|Fly|Ride"] = 126}},
    ["rbxassetid://13810870050"] = {name = "African Wild Dog", prices = {["default"] = 7632.68, ["Ride"] = 5446.88, ["Fly|Ride"] = 5184.38, ["Neon"] = 31772.2, ["Neon|Fly|Ride"] = 21983.64}},
    ["rbxassetid://12596400214"] = {name = "Goldfish", prices = {["default"] = 23.63, ["Fly"] = 65.63, ["Ride"] = 305.72, ["Neon"] = 98.42, ["Neon|Ride"] = 127.1, ["Mega"] = 276.29, ["Mega|Ride"] = 305.69, ["Mega|Fly|Ride"] = 735}},
    ["rbxassetid://4736656915"] = {name = "Australian Kelpie", prices = {["default"] = 2.1, ["Fly"] = 33.08, ["Ride"] = 18, ["Fly|Ride"] = 55.13, ["Neon"] = 12.85, ["Neon|Ride"] = 38.93, ["Neon|Fly|Ride"] = 84.74, ["Mega"] = 137.68, ["Mega|Ride"] = 122.51, ["Mega|Fly|Ride"] = 274.78}},
    ["rbxassetid://3743711305"] = {name = "Crocodile", prices = {["default"] = 521.25, ["Fly"] = 840, ["Ride"] = 472.5, ["Fly|Ride"] = 551.25, ["Neon"] = 1740.39, ["Neon|Ride"] = 1299.78, ["Neon|Fly|Ride"] = 1441.13, ["Mega|Fly|Ride"] = 5503.32}},
    ["rbxassetid://74373220330198"] = {name = "Officer Gibbon", prices = {["default"] = 3.82, ["Neon"] = 16.06, ["Neon|Ride"] = 291.38, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 148.26, ["Mega|Ride"] = 195.57, ["Mega|Fly|Ride"] = 577.5}},
    ["rbxassetid://18508184138"] = {name = "Peregrine Falcon", prices = {["default"] = 3.93, ["Neon"] = 40.08, ["Neon|Ride"] = 184.3, ["Neon|Fly|Ride"] = 14121.7, ["Mega"] = 196.88, ["Mega|Ride"] = 360.93}},
    ["rbxassetid://92389214029179"] = {name = "Kaijunior", prices = {["default"] = 2.1, ["Ride"] = 27.82, ["Neon"] = 4.52, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 276.94, ["Neon|Fly|Ride"] = 109.08, ["Mega"] = 32.82, ["Mega|Ride"] = 63, ["Mega|Fly|Ride"] = 162.7}},
    ["rbxassetid://3409443986"] = {name = "Flamingo", prices = {["default"] = 978.86, ["Fly"] = 992.72, ["Ride"] = 879.38, ["Fly|Ride"] = 924, ["Neon|Ride"] = 3205.96, ["Neon|Fly|Ride"] = 2361.19, ["Mega|Fly|Ride"] = 8751.75}},
    ["rbxassetid://126933432685319"] = {name = "Cattuccino", prices = {["default"] = 3.91, ["Ride"] = 68.25, ["Neon"] = 11.82, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 102.38, ["Mega|Ride"] = 162.75, ["Mega|Fly|Ride"] = 286.44}},
    ["rbxassetid://11631390464"] = {name = "Ermine", prices = {["default"] = 5.25, ["Fly"] = 70.97, ["Ride"] = 49.88, ["Neon"] = 15.75, ["Neon|Ride"] = 61.64, ["Neon|Fly|Ride"] = 147.23, ["Mega"] = 162.75, ["Mega|Ride"] = 170.63, ["Mega|Fly|Ride"] = 274.32}},
    ["rbxassetid://4708551221"] = {name = "Emu", prices = {["default"] = 2.1, ["Fly"] = 26.23, ["Ride"] = 15.26, ["Fly|Ride"] = 61.85, ["Neon"] = 11.68, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 74.82, ["Mega"] = 283.95, ["Mega|Ride"] = 150.4, ["Mega|Fly|Ride"] = 379.39}},
    ["rbxassetid://16088266364"] = {name = "Burning Bunny", prices = {["default"] = 22.32, ["Ride"] = 92.4, ["Fly|Ride"] = 282.79, ["Neon"] = 71.79, ["Neon|Fly"] = 353.75, ["Neon|Ride"] = 153.45, ["Mega"] = 317.72, ["Mega|Ride"] = 418.3, ["Mega|Fly|Ride"] = 676.68}},
    ["rbxassetid://80832101513100"] = {name = "2026 Birthday Butterfly", prices = {["default"] = 2.1, ["Fly"] = 163.12, ["Neon"] = 3.91, ["Neon|Fly|Ride"] = 2003.73, ["Mega"] = 21, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 87.76, ["Mega|Fly|Ride"] = 263.19}},
    ["rbxassetid://14639007389"] = {name = "Caterpillar", prices = {["default"] = 590.76, ["Ride"] = 554.96, ["Fly|Ride"] = 656.25, ["Neon"] = 2966.25, ["Neon|Ride"] = 2541.78, ["Neon|Fly|Ride"] = 2362.5, ["Mega|Ride"] = 8929.78, ["Mega|Fly|Ride"] = 7350}},
    ["rbxassetid://82920146813845"] = {name = "Little Lamb", prices = {["default"] = 2.1, ["Ride"] = 52.5, ["Neon"] = 9.19, ["Neon|Ride"] = 60.38, ["Neon|Fly|Ride"] = 236.25, ["Mega"] = 85.37, ["Mega|Ride"] = 145.69, ["Mega|Fly|Ride"] = 255.93}},
    ["rbxassetid://96424154406922"] = {name = "Crimson Cape", prices = {["default"] = 2.1, ["Ride"] = 25.15, ["Neon"] = 2.63, ["Neon|Ride"] = 139.81, ["Mega"] = 28.88, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://109008428989602"] = {name = "Pangolin", prices = {["default"] = 2.1, ["Ride"] = 29.96, ["Neon"] = 2.63, ["Neon|Ride"] = 57.21, ["Mega"] = 101.07, ["Mega|Fly"] = 103.8, ["Mega|Ride"] = 59.01, ["Mega|Fly|Ride"] = 228.75}},
    ["rbxassetid://16722909218"] = {name = "Floral Eggy", prices = {["default"] = 3.92, ["Ride"] = 68.25, ["Fly|Ride"] = 105.92, ["Neon"] = 14.16, ["Neon|Ride"] = 50.85}},
    ["rbxassetid://76735046136809"] = {name = "Frostbite Cub", prices = {["default"] = 34.13, ["Fly"] = 153.45, ["Ride"] = 39.38, ["Fly|Ride"] = 167.19, ["Neon"] = 91.88, ["Neon|Ride"] = 125.89, ["Neon|Fly|Ride"] = 312.4, ["Mega"] = 419.63, ["Mega|Ride"] = 392.44, ["Mega|Fly|Ride"] = 490.01}},
    ["rbxassetid://15684947715"] = {name = "Quokka", prices = {["default"] = 17.07, ["Ride"] = 78.81, ["Fly|Ride"] = 215.28, ["Neon"] = 102.57, ["Neon|Ride"] = 130.92, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 539.09, ["Mega|Ride"] = 392.44, ["Mega|Fly|Ride"] = 485.01}},
    ["rbxassetid://5721843001"] = {name = "Deinonychus", prices = {["default"] = 2.1, ["Fly"] = 34.65, ["Ride"] = 19.07, ["Fly|Ride"] = 34.13, ["Neon"] = 15.9, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 84.74, ["Mega"] = 306.48, ["Mega|Ride"] = 138.74, ["Mega|Fly|Ride"] = 490.88}},
    ["rbxassetid://16999461770"] = {name = "Inmate Capuchin Monkey", prices = {["default"] = 7.87, ["Ride"] = 68.65, ["Neon"] = 211.83, ["Mega"] = 412.15, ["Mega|Ride"] = 777.28, ["Mega|Fly|Ride"] = 504.89}},
    ["rbxassetid://119664699815373"] = {name = "Frozen Penguin", prices = {["default"] = 2.1, ["Ride"] = 25.68, ["Fly|Ride"] = 262.23, ["Neon"] = 5.8, ["Neon|Ride"] = 28.62, ["Mega"] = 56.49, ["Mega|Ride"] = 107.63, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://5067924307"] = {name = "Business Monkey", prices = {["default"] = 19.67, ["Fly"] = 19.73, ["Ride"] = 36.01, ["Fly|Ride"] = 65.63, ["Neon|Ride"] = 131.24, ["Neon|Fly|Ride"] = 305.72, ["Mega"] = 1050, ["Mega|Ride"] = 579.26, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://126192643157832"] = {name = "Manta Ray", prices = {["default"] = 70.88, ["Neon"] = 140.69, ["Mega"] = 353.7, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://4440866911"] = {name = "Silly Duck", prices = {["default"] = 45.92, ["Fly"] = 118.13, ["Ride"] = 75.25, ["Fly|Ride"] = 123.48, ["Neon"] = 238.47, ["Neon|Fly"] = 236.24, ["Neon|Ride"] = 353.75, ["Neon|Fly|Ride"] = 423.65, ["Mega|Fly|Ride"] = 1278.12}},
    ["rbxassetid://110544962124445"] = {name = "Cake Friend", prices = {["default"] = 86.63, ["Ride"] = 94.5, ["Fly|Ride"] = 565.57, ["Neon"] = 303.97, ["Mega"] = 646.86, ["Mega|Ride"] = 1416.99, ["Mega|Fly|Ride"] = 915.89}},
    ["rbxassetid://16127157068"] = {name = "Rice Cake Rabbit", prices = {["default"] = 15.1, ["Ride"] = 93.85, ["Neon"] = 84.74, ["Neon|Ride"] = 252, ["Neon|Fly|Ride"] = 129.94, ["Mega"] = 1050, ["Mega|Ride"] = 563.37, ["Mega|Fly|Ride"] = 559.14}},
    ["rbxassetid://7734900613"] = {name = "Halloween Evil Dachshund", prices = {["default"] = 6.14, ["Fly"] = 53.37, ["Ride"] = 32.8, ["Fly|Ride"] = 98.44, ["Neon"] = 79.45, ["Neon|Fly"] = 420, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 127.09, ["Mega"] = 341.25, ["Mega|Ride"] = 190.62, ["Mega|Fly|Ride"] = 748.17}},
    ["rbxassetid://9664282145"] = {name = "Robot", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 15.65, ["Fly|Ride"] = 52.5, ["Neon"] = 2.1, ["Neon|Fly"] = 17.19, ["Neon|Ride"] = 28.62, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 27.57, ["Mega|Ride"] = 49.24, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://3261465791"] = {name = "Pink Egg", prices = {["default"] = 874.13}},
    ["rbxassetid://126725051633301"] = {name = "Headless Horse", prices = {["default"] = 19.93, ["Ride"] = 45.94, ["Fly|Ride"] = 210, ["Neon"] = 109.26, ["Neon|Ride"] = 118.11, ["Neon|Fly|Ride"] = 290.83, ["Mega"] = 393.75, ["Mega|Ride"] = 498.75, ["Mega|Fly|Ride"] = 521.03}},
    ["rbxassetid://88554799028713"] = {name = "Sneak Weasel", prices = {["default"] = 2.1, ["Ride"] = 56.44, ["Neon"] = 2.63, ["Neon|Ride"] = 33.91, ["Neon|Fly|Ride"] = 401.41, ["Mega"] = 24.92, ["Mega|Ride"] = 65.63}},
    ["rbxassetid://14639008203"] = {name = "English Sheepdog", prices = {["default"] = 30.17, ["Ride"] = 118.13, ["Fly|Ride"] = 216.86, ["Neon"] = 133.88, ["Neon|Ride"] = 282.79, ["Neon|Fly|Ride"] = 544.69, ["Mega"] = 711.38, ["Mega|Ride"] = 677.75, ["Mega|Fly|Ride"] = 703.29}},
    ["rbxassetid://133131190079833"] = {name = "Oakee", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 21, ["Mega|Ride"] = 137.4}},
    ["rbxassetid://79856043024325"] = {name = "Chestnut Glyptodon", prices = {["default"] = 2.1, ["Neon"] = 3.93, ["Neon|Ride"] = 24.94, ["Mega"] = 20.14, ["Mega|Ride"] = 104.86, ["Mega|Fly|Ride"] = 367.46}},
    ["rbxassetid://12720028898"] = {name = "Hare", prices = {["default"] = 111.57, ["Ride"] = 172.3, ["Fly|Ride"] = 232.32, ["Neon"] = 553.91, ["Neon|Ride"] = 590.63, ["Neon|Fly|Ride"] = 564.69, ["Mega|Ride"] = 2259.79, ["Mega|Fly|Ride"] = 1903.13}},
    ["rbxassetid://16897788024"] = {name = "Capuchin Monkey", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 28.62, ["Fly|Ride"] = 42, ["Neon"] = 5.25, ["Neon|Ride"] = 27.56, ["Neon|Fly|Ride"] = 169.47, ["Mega"] = 92.11, ["Mega|Ride"] = 210.74, ["Mega|Fly|Ride"] = 281.7}},
    ["rbxassetid://121639546210522"] = {name = "Amber Butterfly", prices = {["default"] = 2.1, ["Fly"] = 38.94, ["Ride"] = 19.69, ["Fly|Ride"] = 86.62, ["Neon"] = 4.61, ["Neon|Ride"] = 21.2, ["Neon|Fly|Ride"] = 105.92, ["Mega"] = 45.94, ["Mega|Fly"] = 84.73, ["Mega|Ride"] = 103.69, ["Mega|Fly|Ride"] = 165.37}},
    ["rbxassetid://79005166120532"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Neon"] = 3.93, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 33.1, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 274.8}},
    ["rbxassetid://138741319376538"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 144.38, ["Ride"] = 91.87, ["Neon"] = 4.67, ["Neon|Ride"] = 86.86, ["Mega"] = 42.37, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 180.04}},
    ["rbxassetid://133558151150234"] = {name = "Black Widow", prices = {["default"] = 25.46, ["Ride"] = 105.92, ["Fly|Ride"] = 305.72, ["Neon"] = 282.79, ["Neon|Ride"] = 325.16, ["Neon|Fly|Ride"] = 695.63, ["Mega"] = 1373.84, ["Mega|Ride"] = 1300.4, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://122945704087152"] = {name = "Chilling Spider", prices = {["default"] = 4.29, ["Ride"] = 42.38, ["Neon"] = 11.82, ["Neon|Ride"] = 111.57, ["Mega"] = 141.91, ["Mega|Ride"] = 228.99}},
    ["rbxassetid://4315743582"] = {name = "Honey Badger", prices = {["default"] = 367.5, ["Ride"] = 334.69, ["Fly|Ride"] = 444.83, ["Neon"] = 1708.73, ["Neon|Ride"] = 1312.5, ["Neon|Fly|Ride"] = 1405.69, ["Mega|Fly|Ride"] = 3675}},
    ["rbxassetid://1509389697"] = {name = "Adopt Me Boy Scooter", prices = {["default"] = 22.92}},
    ["rbxassetid://1509384540"] = {name = "Adopt Me Girl Scooter", prices = {["default"] = 20.98}},
    ["rbxassetid://1256627798"] = {name = "Adopt Me Snowboard 1", prices = {["default"] = 43.31}},
    ["rbxassetid://1256627585"] = {name = "Adopt Me Snowboard 2", prices = {["default"] = 59.05}},
    ["rbxassetid://2782643682"] = {name = "Axel", prices = {["default"] = 15.41}},
    ["rbxassetid://3009779146"] = {name = "Banana Car", prices = {["default"] = 4.59}},
    ["rbxassetid://1306904296"] = {name = "Bathtub", prices = {["default"] = 296.52}},
    ["rbxassetid://1307341557"] = {name = "Bethink Skateboard", prices = {["default"] = 21}},
    ["rbxassetid://908269395"] = {name = "Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://1509319125"] = {name = "Black Scooter", prices = {["default"] = 84.71}},
    ["rbxassetid://1306898658"] = {name = "Black Skateboard", prices = {["default"] = 8.81}},
    ["rbxassetid://1256625297"] = {name = "Black Snowboard", prices = {["default"] = 6.12}},
    ["rbxassetid://1266478264"] = {name = "Blue Neon Snowboard", prices = {["default"] = 157.5}},
    ["rbxassetid://4800244517"] = {name = "Blue Rider", prices = {["default"] = 2.1}},
    ["rbxassetid://1509318734"] = {name = "Blue Scooter", prices = {["default"] = 6.57}},
    ["rbxassetid://1306898360"] = {name = "Blue Skateboard", prices = {["default"] = 10.16}},
    ["rbxassetid://1256625905"] = {name = "Blue Snowboard", prices = {["default"] = 10.5}},
    ["rbxassetid://7165481985"] = {name = "Bubble Car", prices = {["default"] = 6.3}},
    ["rbxassetid://12115176522"] = {name = "Toxic Barrel", prices = {["default"] = 12.9}},
    ["rbxassetid://2657667116"] = {name = "Bunny Carriage", prices = {["default"] = 1233.75}},
    ["rbxassetid://6475610034"] = {name = "Butterfly Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264167"] = {name = "Camper Van", prices = {["default"] = 2.1}},
    ["rbxassetid://2758237053"] = {name = "Car", prices = {["default"] = 2.1}},
    ["rbxassetid://14465252948"] = {name = "Super Jetpack", prices = {["default"] = 656.24}},
    ["rbxassetid://4754697599"] = {name = "Choo Choo Train", prices = {["default"] = 27.4}},
    ["rbxassetid://2408035766"] = {name = "Cloud", prices = {["default"] = 1370.23}},
    ["rbxassetid://5057099424"] = {name = "Clown Car", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099515"] = {name = "Clown Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2860616529"] = {name = "Convertible", prices = {["default"] = 78.75}},
    ["rbxassetid://4470750671"] = {name = "Cookie Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8203695278"] = {name = "Snowmobile", prices = {["default"] = 6.55}},
    ["rbxassetid://8243269978"] = {name = "Zamboni", prices = {["default"] = 2.1}},
    ["rbxassetid://1509385561"] = {name = "Cupcake Scooter", prices = {["default"] = 23.15}},
    ["rbxassetid://4822522305"] = {name = "Daisy Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8517689681"] = {name = "Landsailer", prices = {["default"] = 2.1}},
    ["rbxassetid://8566306089"] = {name = "Trireme", prices = {["default"] = 2.1}},
    ["rbxassetid://6504033614"] = {name = "Dino Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://1307341942"] = {name = "Doge Skateboard", prices = {["default"] = 46.76}},
    ["rbxassetid://3486906742"] = {name = "Dogmobile", prices = {["default"] = 75.21}},
    ["rbxassetid://2880427418"] = {name = "Donut Cycle", prices = {["default"] = 19.66}},
    ["rbxassetid://3486907843"] = {name = "Donut Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2782643731"] = {name = "Douglas", prices = {["default"] = 13.91}},
    ["rbxassetid://1509391407"] = {name = "Duck Scooter", prices = {["default"] = 36.91}},
    ["rbxassetid://9291032374"] = {name = "Egg Delivery Machine", prices = {["default"] = 8.88}},
    ["rbxassetid://1509377123"] = {name = "Emoji Scooter", prices = {["default"] = 27.26}},
    ["rbxassetid://9973767611"] = {name = "Harvest Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://9973768669"] = {name = "Tractor", prices = {["default"] = 2.1}},
    ["rbxassetid://1307341332"] = {name = "Fidget Skateboard", prices = {["default"] = 17.05}},
    ["rbxassetid://1306904101"] = {name = "Fissy Skateboard", prices = {["default"] = 41.32}},
    ["rbxassetid://4823285384"] = {name = "Flower Wagon", prices = {["default"] = 6.48}},
    ["rbxassetid://7475653998"] = {name = "Fossil Paw Helicopter", prices = {["default"] = 3.7}},
    ["rbxassetid://9406027381"] = {name = "Starter Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://6475609765"] = {name = "Futuristic Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291832"] = {name = "Ghost Vehicle", prices = {["default"] = 1473.01}},
    ["rbxassetid://10905638416"] = {name = "Ancient Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760422"] = {name = "Bat Face Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://10919870588"] = {name = "Dapper Friend Carrier", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760559"] = {name = "Dirt Bike Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10967588257"] = {name = "Hot Tub Muscle Car", prices = {["default"] = 105}},
    ["rbxassetid://10905207734"] = {name = "Soapy Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9037078630"] = {name = "Horse And Carriage", prices = {["default"] = 288.75}},
    ["rbxassetid://10913434990"] = {name = "Unstable Triangle Car", prices = {["default"] = 6.56}},
    ["rbxassetid://8979306571"] = {name = "Wizard Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1512770654"] = {name = "Glass Scooter", prices = {["default"] = 7.92}},
    ["rbxassetid://1306903971"] = {name = "Glass Skateboard", prices = {["default"] = 9.19}},
    ["rbxassetid://1256627375"] = {name = "Glass Snowboard", prices = {["default"] = 28.87}},
    ["rbxassetid://1064481531"] = {name = "GoKart", prices = {["default"] = 141.91}},
    ["rbxassetid://1509326491"] = {name = "Gold Scooter", prices = {["default"] = 9.19}},
    ["rbxassetid://1306902802"] = {name = "Gold Skateboard", prices = {["default"] = 12.13}},
    ["rbxassetid://1265129435"] = {name = "Gold Snowboard", prices = {["default"] = 115.5}},
    ["rbxassetid://12519249137"] = {name = "Bumper Car", prices = {["default"] = 2.1}},
    ["rbxassetid://12519249424"] = {name = "Circus Ball Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265134428"] = {name = "Green Neon Snowboard", prices = {["default"] = 11447.29}},
    ["rbxassetid://7839195952"] = {name = "Halloween Black Ponycycle", prices = {["default"] = 20.65}},
    ["rbxassetid://11119263404"] = {name = "Headless Horseman's Biplane", prices = {["default"] = 6.57}},
    ["rbxassetid://10920073281"] = {name = "Throwing Knife Target", prices = {["default"] = 2.1}},
    ["rbxassetid://10920073157"] = {name = "Shadow Rider", prices = {["default"] = 21}},
    ["rbxassetid://11125166616"] = {name = "Unicorn Zombie Ponycycle", prices = {["default"] = 13.13}},
    ["rbxassetid://2848331544"] = {name = "Heart Hoverboard", prices = {["default"] = 15.9}},
    ["rbxassetid://2657670919"] = {name = "Horse Cycle", prices = {["default"] = 124.69}},
    ["rbxassetid://3163531592"] = {name = "Traveling House", prices = {["default"] = 23.68}},
    ["rbxassetid://4382798606"] = {name = "Hoverboard", prices = {["default"] = 15.16}},
    ["rbxassetid://6475613264"] = {name = "Hovercar", prices = {["default"] = 2.63}},
    ["rbxassetid://4797807001"] = {name = "Human Bubble", prices = {["default"] = 2.1}},
    ["rbxassetid://4588192578"] = {name = "Ice Cream Truck", prices = {["default"] = 91.88}},
    ["rbxassetid://4470749585"] = {name = "Ice Queen Sleigh", prices = {["default"] = 2.1}},
    ["rbxassetid://1509333762"] = {name = "Ice Scooter", prices = {["default"] = 9.37}},
    ["rbxassetid://1265129203"] = {name = "Ice Snowboard", prices = {["default"] = 131.25}},
    ["rbxassetid://6504033516"] = {name = "Imagination Box", prices = {["default"] = 3.89}},
    ["rbxassetid://10619155042"] = {name = "Street Racer", prices = {["default"] = 27.38}},
    ["rbxassetid://2749267159"] = {name = "Limo", prices = {["default"] = 2.1}},
    ["rbxassetid://8665606953"] = {name = "Dragon Train", prices = {["default"] = 124.69}},
    ["rbxassetid://11758583286"] = {name = "Crescent Moon Car", prices = {["default"] = 196.88}},
    ["rbxassetid://6276452323"] = {name = "Lunar Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://7165482478"] = {name = "Magical Girl Car", prices = {["default"] = 9.17}},
    ["rbxassetid://7368045552"] = {name = "Magical Princess Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1306902978"] = {name = "Melon Skateboard", prices = {["default"] = 22.03}},
    ["rbxassetid://1512742703"] = {name = "Mono-Moped", prices = {["default"] = 78.75}},
    ["rbxassetid://2758236960"] = {name = "Moped", prices = {["default"] = 22.67}},
    ["rbxassetid://2758237011"] = {name = "Motorcycle", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264226"] = {name = "Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://1509338320"] = {name = "Neon Blue Scooter", prices = {["default"] = 40.69}},
    ["rbxassetid://1306907175"] = {name = "Neon Blue Skateboard", prices = {["default"] = 81.38}},
    ["rbxassetid://1509342200"] = {name = "Neon Green Scooter", prices = {["default"] = 28.87}},
    ["rbxassetid://1306907671"] = {name = "Neon Green Skateboard", prices = {["default"] = 39.38}},
    ["rbxassetid://1509338451"] = {name = "Neon Orange Scooter", prices = {["default"] = 27.57}},
    ["rbxassetid://1306907450"] = {name = "Neon Orange Skateboard", prices = {["default"] = 32.82}},
    ["rbxassetid://1509339156"] = {name = "Neon Pink Scooter", prices = {["default"] = 82.69}},
    ["rbxassetid://1306911771"] = {name = "Neon Pink Skateboard", prices = {["default"] = 105.89}},
    ["rbxassetid://1509341495"] = {name = "Neon Red Scooter", prices = {["default"] = 49.88}},
    ["rbxassetid://1306907886"] = {name = "Neon Red Skateboard", prices = {["default"] = 59.07}},
    ["rbxassetid://1256625563"] = {name = "Orange Neon Snowboard", prices = {["default"] = 36.71}},
    ["rbxassetid://1509340494"] = {name = "Neon White Scooter", prices = {["default"] = 61.67}},
    ["rbxassetid://1309919907"] = {name = "Neon White Skateboard", prices = {["default"] = 63.4}},
    ["rbxassetid://2860616613"] = {name = "Offroader", prices = {["default"] = 2.1}},
    ["rbxassetid://1265130049"] = {name = "Pink Neon Snowboard", prices = {["default"] = 157.5}},
    ["rbxassetid://1509329807"] = {name = "Pink Scooter", prices = {["default"] = 7.72}},
    ["rbxassetid://1306898507"] = {name = "Pink Skateboard", prices = {["default"] = 7.49}},
    ["rbxassetid://4361545125"] = {name = "Pizza Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://7368040075"] = {name = "Plant Powered Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9837424665"] = {name = "Rainbow Trail Magic Carpet", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601262"] = {name = "Prince Carriage", prices = {["default"] = 6.5}},
    ["rbxassetid://2854601314"] = {name = "Princess Carriage", prices = {["default"] = 38.07}},
    ["rbxassetid://4115248893"] = {name = "Pumpkin Carriage", prices = {["default"] = 31.5}},
    ["rbxassetid://7475654312"] = {name = "Racing Monoplane", prices = {["default"] = 2.1}},
    ["rbxassetid://10967874847"] = {name = "Galleon", prices = {["default"] = 4.59}},
    ["rbxassetid://10967808228"] = {name = "Old Sail Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992442"] = {name = "RGB Monster Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992324"] = {name = "RGB UFO", prices = {["default"] = 3.47}},
    ["rbxassetid://5882026006"] = {name = "Ribcage Carriage", prices = {["default"] = 3.89}},
    ["rbxassetid://1265128894"] = {name = "Roblox Snowboard", prices = {["default"] = 590.61}},
    ["rbxassetid://4797807111"] = {name = "Rocket Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://7368052482"] = {name = "Rocket Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://1257419042"] = {name = "Rocket Sled", prices = {["default"] = 1391.48}},
    ["rbxassetid://4564588042"] = {name = "Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601162"] = {name = "Royal Carriage", prices = {["default"] = 3.93}},
    ["rbxassetid://13741294258"] = {name = "Giant Cheetah Mount", prices = {["default"] = 656.25}},
    ["rbxassetid://4470749525"] = {name = "Santa's Sleigh", prices = {["default"] = 10.49}},
    ["rbxassetid://4470749209"] = {name = "Sled", prices = {["default"] = 2.1}},
    ["rbxassetid://9342853829"] = {name = "Snow Plow", prices = {["default"] = 2.1}},
    ["rbxassetid://9343367876"] = {name = "Tundra Exploration Machine", prices = {["default"] = 2.1}},
    ["rbxassetid://1265142495"] = {name = "Snow Snowboard", prices = {["default"] = 338.88}},
    ["rbxassetid://7165482648"] = {name = "Speedboat", prices = {["default"] = 2.1}},
    ["rbxassetid://12719600101"] = {name = "Daisymobile", prices = {["default"] = 31.16}},
    ["rbxassetid://12792507038"] = {name = "Flower Truck", prices = {["default"] = 91.88}},
    ["rbxassetid://12996592162"] = {name = "Lavender Teapot Carriage", prices = {["default"] = 31.5}},
    ["rbxassetid://12996592079"] = {name = "Rose Petal Carriage", prices = {["default"] = 132.55}},
    ["rbxassetid://12996592010"] = {name = "Royal Crown Carriage", prices = {["default"] = 18.34}},
    ["rbxassetid://6504033423"] = {name = "Squirrel Car", prices = {["default"] = 2.1}},
    ["rbxassetid://6798176757"] = {name = "Standard Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://6797010981"] = {name = "Standard Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10224002323"] = {name = "Emperor's Chariot", prices = {["default"] = 9.17}},
    ["rbxassetid://10202931873"] = {name = "Orchid Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://10202932215"] = {name = "Hovercraft", prices = {["default"] = 2.1}},
    ["rbxassetid://10224209770"] = {name = "Planetary Core Car", prices = {["default"] = 2.1}},
    ["rbxassetid://10203332627"] = {name = "Medieval Wagon", prices = {["default"] = 2.1}},
    ["rbxassetid://13607580379"] = {name = "Beach Buggy", prices = {["default"] = 3.68}},
    ["rbxassetid://13683679951"] = {name = "Crabby Cruiser", prices = {["default"] = 19.69}},
    ["rbxassetid://3579315827"] = {name = "Surfboard", prices = {["default"] = 2.1}},
    ["rbxassetid://3186425945"] = {name = "SUV", prices = {["default"] = 3.94}},
    ["rbxassetid://1614139188"] = {name = "Multi-Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8727492188"] = {name = "Black Cab", prices = {["default"] = 6.38}},
    ["rbxassetid://8727477150"] = {name = "Yellow Taxi Cab", prices = {["default"] = 5.25}},
    ["rbxassetid://2783002443"] = {name = "Tiffany", prices = {["default"] = 141.75}},
    ["rbxassetid://3206264796"] = {name = "Tiny Convertible", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671636"] = {name = "Unicorn Cycle", prices = {["default"] = 171.93}},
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
    ["rbxassetid://1509328859"] = {name = "White Scooter", prices = {["default"] = 7.86}},
    ["rbxassetid://1306898856"] = {name = "White Skateboard", prices = {["default"] = 8.49}},
    ["rbxassetid://1256624956"] = {name = "White Snowboard", prices = {["default"] = 11.69}},
    ["rbxassetid://7165482807"] = {name = "Wing Trunk Car", prices = {["default"] = 13.13}},
    ["rbxassetid://8080952782"] = {name = "Festive Deliveries Present Truck", prices = {["default"] = 5.25}},
    ["rbxassetid://8190703270"] = {name = "Festive Deliveries Sleigh", prices = {["default"] = 4.87}},
    ["rbxassetid://7975097837"] = {name = "Festive Ice Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://8190703329"] = {name = "Toy Rescue Helicopter", prices = {["default"] = 9.08}},
    ["rbxassetid://11697121962"] = {name = "Candy Snowmobile", prices = {["default"] = 3.66}},
    ["rbxassetid://11574949668"] = {name = "Giant Snowball", prices = {["default"] = 14.44}},
    ["rbxassetid://11764928443"] = {name = "Gingerbread Sleigh", prices = {["default"] = 36.68}},
    ["rbxassetid://11706055135"] = {name = "Husky Sled", prices = {["default"] = 27.56}},
    ["rbxassetid://11466900358"] = {name = "Icebreaker Ship", prices = {["default"] = 2.1}},
    ["rbxassetid://11768005537"] = {name = "Ice Plane", prices = {["default"] = 9.19}},
    ["rbxassetid://11706157454"] = {name = "Snowblower Toboggan", prices = {["default"] = 11.47}},
    ["rbxassetid://11582939967"] = {name = "Strawberry Shortcake Skates", prices = {["default"] = 187.69}},
    ["rbxassetid://11582928541"] = {name = "Strawberry Shortcake Unicycle", prices = {["default"] = 3.93}},
    ["rbxassetid://4797807321"] = {name = "Witch's Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1509321524"] = {name = "Wood Scooter", prices = {["default"] = 7.64}},
    ["rbxassetid://1306899055"] = {name = "Wood Skateboard", prices = {["default"] = 9.13}},
    ["rbxassetid://4361544852"] = {name = "Airplane Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4797806115"] = {name = "Angelic Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671618"] = {name = "Anna Rattle", prices = {["default"] = 3.63}},
    ["rbxassetid://4712355837"] = {name = "Astro Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4115251996"] = {name = "Axe Rattle", prices = {["default"] = 4.66}},
    ["rbxassetid://2657667102"] = {name = "Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779116"] = {name = "Balloons", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779170"] = {name = "Banana Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779233"] = {name = "Banana Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248143"] = {name = "Banjo", prices = {["default"] = 4.86}},
    ["rbxassetid://4470749845"] = {name = "Bauble Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468615"] = {name = "Briefcase Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907018"] = {name = "Bubblegum Machine Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046064"] = {name = "Bunny Plush", prices = {["default"] = 11.71}},
    ["rbxassetid://4470749083"] = {name = "Candle", prices = {["default"] = 2.1}},
    ["rbxassetid://6710107927"] = {name = "Candy Cannon", prices = {["default"] = 7350}},
    ["rbxassetid://3082046250"] = {name = "Carrot Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035756"] = {name = "Cat Plush", prices = {["default"] = 12.99}},
    ["rbxassetid://3009779289"] = {name = "Caticorn Rattle", prices = {["default"] = 3.13}},
    ["rbxassetid://3082047003"] = {name = "Chick Plush", prices = {["default"] = 19.67}},
    ["rbxassetid://3082046215"] = {name = "Chocolate Bunny Balloon", prices = {["default"] = 78.75}},
    ["rbxassetid://1257271764"] = {name = "Christmas Cat Rattle", prices = {["default"] = 3.86}},
    ["rbxassetid://1257273388"] = {name = "Christmas Doge Rattle", prices = {["default"] = 15.75}},
    ["rbxassetid://4470749153"] = {name = "Cookie Dough Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://10979219546"] = {name = "Cotton Candy Stand", prices = {["default"] = 4.97}},
    ["rbxassetid://4115248463"] = {name = "Creepy Balloon", prices = {["default"] = 3.92}},
    ["rbxassetid://2408035767"] = {name = "Croc Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248599"] = {name = "Crossbow Grappling Hook", prices = {["default"] = 2.63}},
    ["rbxassetid://5061468734"] = {name = "Cymbal Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://4822522594"] = {name = "Dandelion Propeller", prices = {["default"] = 5.18}},
    ["rbxassetid://4797806584"] = {name = "Didgeridoo", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779323"] = {name = "Donut Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3454109877"] = {name = "Donut Throw Toy", prices = {["default"] = 40.69}},
    ["rbxassetid://3486907555"] = {name = "Dragon Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779349"] = {name = "Duck Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://1555803323"] = {name = "Egg Rattle", prices = {["default"] = 3.77}},
    ["rbxassetid://2408051109"] = {name = "Elephant Plush", prices = {["default"] = 3.82}},
    ["rbxassetid://4470750254"] = {name = "Elf Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://2657668953"] = {name = "Elf Rattle", prices = {["default"] = 3.56}},
    ["rbxassetid://5882028408"] = {name = "Eyeball Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035763"] = {name = "Fancy Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052395"] = {name = "Fancy Umbrella", prices = {["default"] = 6.5}},
    ["rbxassetid://3009779377"] = {name = "Flower Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291815"] = {name = "Flying Broomstick", prices = {["default"] = 3955.18}},
    ["rbxassetid://3454109803"] = {name = "Football Throw Toy", prices = {["default"] = 65.55}},
    ["rbxassetid://7368042855"] = {name = "Galaxy Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749638"] = {name = "Gift Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://1310513344"] = {name = "Glider", prices = {["default"] = 110.03}},
    ["rbxassetid://6936627177"] = {name = "Golden Maned Unicorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3142180004"] = {name = "Grappling Hook", prices = {["default"] = 3.03}},
    ["rbxassetid://3486907282"] = {name = "Griffin Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://1419098937"] = {name = "Heart Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://1419099271"] = {name = "Heart Plushie", prices = {["default"] = 2.63}},
    ["rbxassetid://2848331436"] = {name = "Heart Rattle", prices = {["default"] = 459.38}},
    ["rbxassetid://2657670910"] = {name = "Horse Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://3818347838"] = {name = "Hotdog Stand", prices = {["default"] = 2.63}},
    ["rbxassetid://1555807694"] = {name = "Hugging Egg", prices = {["default"] = 86.85}},
    ["rbxassetid://4470749277"] = {name = "Ice Club Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779419"] = {name = "Ice Cream Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4361546643"] = {name = "Ice Cream Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749342"] = {name = "Ice Pick Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052390"] = {name = "Inflatable Sword", prices = {["default"] = 2.63}},
    ["rbxassetid://2408051119"] = {name = "Jackhammer", prices = {["default"] = 8.81}},
    ["rbxassetid://3486908136"] = {name = "Kangaroo Pogo", prices = {["default"] = 6.38}},
    ["rbxassetid://4822522509"] = {name = "Lavender Bundle", prices = {["default"] = 2.1}},
    ["rbxassetid://3523677453"] = {name = "Lemonade Stand", prices = {["default"] = 2.63}},
    ["rbxassetid://6475613071"] = {name = "Lime Slice Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051107"] = {name = "Llama Plush", prices = {["default"] = 8.65}},
    ["rbxassetid://4661940658"] = {name = "Magic House Door", prices = {["default"] = 20.35}},
    ["rbxassetid://3009779472"] = {name = "Marsh Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779496"] = {name = "Marsh Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099190"] = {name = "Monkey Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099046"] = {name = "Monkey Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670913"] = {name = "Noob Balloon", prices = {["default"] = 3.7}},
    ["rbxassetid://3009779607"] = {name = "Octopus Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://4470749788"] = {name = "Ornament Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://7368034465"] = {name = "Pink Cat Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544972"] = {name = "Plunger Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051114"] = {name = "Puppy Plush", prices = {["default"] = 3.54}},
    ["rbxassetid://3082046011"] = {name = "Rabbit Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055079"] = {name = "Rainbow Wand", prices = {["default"] = 3.24}},
    ["rbxassetid://4470749750"] = {name = "Reindeer Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779583"] = {name = "Rocket Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749474"] = {name = "Santa Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750189"] = {name = "Santa Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468835"] = {name = "Scroll Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://6475612857"] = {name = "Shuttle Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5882028350"] = {name = "Skull Drum", prices = {["default"] = 9.19}},
    ["rbxassetid://4470749413"] = {name = "Sleigh Bells Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://6059308940"] = {name = "Snowball Launcher", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671626"] = {name = "Snowman Plush", prices = {["default"] = 2.15}},
    ["rbxassetid://4470749691"] = {name = "Snowman Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750120"] = {name = "Sock Chew Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052387"] = {name = "Squid Plush", prices = {["default"] = 3.12}},
    ["rbxassetid://5061468930"] = {name = "Staff Ingredient", prices = {["default"] = 11.46}},
    ["rbxassetid://6768659222"] = {name = "Standard Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055085"] = {name = "Starpower Wand", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779638"] = {name = "Telescope Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4710374217"] = {name = "Tennis Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4464390422"] = {name = "Turkey Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://3570154347"] = {name = "Unicorn Plush", prices = {["default"] = 178.45}},
    ["rbxassetid://2408055086"] = {name = "Wooden Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4155284126"] = {name = "Zombie Buffalo Plush", prices = {["default"] = 35.43}},
    ["rbxassetid://4880426741"] = {name = "Adventurer's Hood", prices = {["default"] = 3.93}},
    ["rbxassetid://4880426585"] = {name = "Adventurer's Sword", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048254"] = {name = "Amber Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973461"] = {name = "Angel Wings", prices = {["default"] = 1115.56}},
    ["rbxassetid://6380734633"] = {name = "Antenna", prices = {["default"] = 2.1}},
    ["rbxassetid://4849972567"] = {name = "Aviators", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973554"] = {name = "Bat Wings", prices = {["default"] = 8.38}},
    ["rbxassetid://6380843886"] = {name = "Bee Hive", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734557"] = {name = "Bee Wings", prices = {["default"] = 5.25}},
    ["rbxassetid://4849973352"] = {name = "Beret", prices = {["default"] = 2.1}},
    ["rbxassetid://5881347869"] = {name = "Bewitched Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://5415514537"] = {name = "Black 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415514707"] = {name = "Black Boots", prices = {["default"] = 37.07}},
    ["rbxassetid://5415514845"] = {name = "Black Cozy Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515017"] = {name = "Black Designer Backpack", prices = {["default"] = 15.75}},
    ["rbxassetid://4849975075"] = {name = "Black Fedora", prices = {["default"] = 2.63}},
    ["rbxassetid://5415515284"] = {name = "Black Hightops", prices = {["default"] = 7.02}},
    ["rbxassetid://5415515507"] = {name = "Black Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515653"] = {name = "Black Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5444594385"] = {name = "Blue Butterfly Wings", prices = {["default"] = 32.02}},
    ["rbxassetid://4849980085"] = {name = "Blue Cat Ear Headphones", prices = {["default"] = 19.69}},
    ["rbxassetid://5415515800"] = {name = "Blue Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048365"] = {name = "Bone Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426624"] = {name = "Briefcase", prices = {["default"] = 2.1}},
    ["rbxassetid://6706595341"] = {name = "Bunny Ear Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975457"] = {name = "Buttoned Ushanka", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978837"] = {name = "Buzz Off! Skateboard", prices = {["default"] = 5.92}},
    ["rbxassetid://5415516304"] = {name = "Cassette", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975557"] = {name = "Chef Hat", prices = {["default"] = 18.47}},
    ["rbxassetid://6380734302"] = {name = "Cherry Earrings", prices = {["default"] = 9.19}},
    ["rbxassetid://6706591422"] = {name = "Chick Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://6706592723"] = {name = "Chick Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975633"] = {name = "Chicken Hat", prices = {["default"] = 16.68}},
    ["rbxassetid://4849972658"] = {name = "Clout Goggles", prices = {["default"] = 2.63}},
    ["rbxassetid://4849975702"] = {name = "Conductor Hat", prices = {["default"] = 32.82}},
    ["rbxassetid://4936545219"] = {name = "Cutlass", prices = {["default"] = 2.1}},
    ["rbxassetid://4849972740"] = {name = "Cyborg Shades", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037745"] = {name = "Daisy Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7601648534"] = {name = "Eco Blue Reusable Bottle Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542826699"] = {name = "Eco Blue Solar Panel Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810947"] = {name = "Eco Brown Branch Headphones", prices = {["default"] = 5.15}},
    ["rbxassetid://7542815049"] = {name = "Eco Brown Hiking Backpack", prices = {["default"] = 70.96}},
    ["rbxassetid://7542816175"] = {name = "Eco Green Leaf Afro", prices = {["default"] = 2.1}},
    ["rbxassetid://7542816369"] = {name = "Eco Green Leaf Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810810"] = {name = "Eco Orange Leaf Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542820583"] = {name = "Eco Orange Maple Cape", prices = {["default"] = 6.17}},
    ["rbxassetid://7542810709"] = {name = "Eco Orange Maple Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542817978"] = {name = "Eco Orange Maple Leaf Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://7542823324"] = {name = "Eco Orange Pumpkin Eyepatch", prices = {["default"] = 5.02}},
    ["rbxassetid://7542824283"] = {name = "Eco Orange Pumpkin Pie Wings", prices = {["default"] = 61.68}},
    ["rbxassetid://7542813412"] = {name = "Eco Red Cranberry Branch Wings", prices = {["default"] = 31.48}},
    ["rbxassetid://7542821672"] = {name = "Eco Red Mushroom Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://6706593596"] = {name = "Egg Barrette", prices = {["default"] = 2.1}},
    ["rbxassetid://6706594347"] = {name = "Egg Glasses", prices = {["default"] = 3.94}},
    ["rbxassetid://4850383048"] = {name = "Elf Hat", prices = {["default"] = 43.32}},
    ["rbxassetid://4849976006"] = {name = "Explorer Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495463"] = {name = "Eyepatch", prices = {["default"] = 5.24}},
    ["rbxassetid://6060998776"] = {name = "Festive Tree Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278462"] = {name = "Firey Aura", prices = {["default"] = 3.93}},
    ["rbxassetid://4849979365"] = {name = "First Aid Bag", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976218"] = {name = "Flamenco Hat", prices = {["default"] = 3.92}},
    ["rbxassetid://6437127230"] = {name = "Flower Collar", prices = {["default"] = 3.56}},
    ["rbxassetid://6380734218"] = {name = "Flower Crown", prices = {["default"] = 2.63}},
    ["rbxassetid://5415517076"] = {name = "Flowery Hair Bow", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048455"] = {name = "Forgotten Flower", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734014"] = {name = "Froggy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://6060998635"] = {name = "Fur Boots", prices = {["default"] = 12.49}},
    ["rbxassetid://5415517473"] = {name = "Gold Chain", prices = {["default"] = 71.96}},
    ["rbxassetid://5415517604"] = {name = "Gold Circle Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://5415517745"] = {name = "Gold Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979471"] = {name = "Golden Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730894"] = {name = "Goth Shoes", prices = {["default"] = 131.25}},
    ["rbxassetid://4849976420"] = {name = "Green Lotus", prices = {["default"] = 10.49}},
    ["rbxassetid://7368039312"] = {name = "Growing Flower Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4489907389"] = {name = "Halo", prices = {["default"] = 1443.75}},
    ["rbxassetid://5444594659"] = {name = "Handheld", prices = {["default"] = 2.47}},
    ["rbxassetid://4849976512"] = {name = "Head Chef", prices = {["default"] = 196.88}},
    ["rbxassetid://5067924536"] = {name = "Head Tie", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037642"] = {name = "Headband", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979572"] = {name = "Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521592"] = {name = "Hoop Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991420"] = {name = "Ice Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991330"] = {name = "Ice Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991245"] = {name = "Ice Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973617"] = {name = "Jade Moth Wings", prices = {["default"] = 5.15}},
    ["rbxassetid://4849979214"] = {name = "Jeff's Nametag", prices = {["default"] = 125.22}},
    ["rbxassetid://5415517859"] = {name = "Jetpack", prices = {["default"] = 13.75}},
    ["rbxassetid://5067924626"] = {name = "Kitsune Mask", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973992"] = {name = "Lavender Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730364"] = {name = "Leaf Wings", prices = {["default"] = 3.89}},
    ["rbxassetid://6380730271"] = {name = "Leprechaun Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278902"] = {name = "Luggage", prices = {["default"] = 2.1}},
    ["rbxassetid://5067924890"] = {name = "Monkey King Crown", prices = {["default"] = 87.9}},
    ["rbxassetid://4849977086"] = {name = "Monocle", prices = {["default"] = 5.97}},
    ["rbxassetid://4849979887"] = {name = "Moon Tome", prices = {["default"] = 6.18}},
    ["rbxassetid://4849976759"] = {name = "Morion", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048545"] = {name = "Nautilus Shell Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976912"] = {name = "Ninja Headband", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037449"] = {name = "Orange Backpack", prices = {["default"] = 2.57}},
    ["rbxassetid://6380727237"] = {name = "Orange Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977244"] = {name = "Party Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://5415523249"] = {name = "Pearl Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727177"] = {name = "Picnic Basket", prices = {["default"] = 3.91}},
    ["rbxassetid://5415518324"] = {name = "Pink 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518474"] = {name = "Pink Boots", prices = {["default"] = 11.8}},
    ["rbxassetid://5444594884"] = {name = "Pink Butterfly Wings", prices = {["default"] = 3.66}},
    ["rbxassetid://4849979637"] = {name = "Pink Cat Ear Headphones", prices = {["default"] = 64.32}},
    ["rbxassetid://5415518613"] = {name = "Pink Designer Backpack", prices = {["default"] = 4.19}},
    ["rbxassetid://4849972826"] = {name = "Pink Heart Glasses", prices = {["default"] = 62.5}},
    ["rbxassetid://5457768184"] = {name = "Pink Hightops", prices = {["default"] = 2.63}},
    ["rbxassetid://5415518811"] = {name = "Pink Instant Camera", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977427"] = {name = "Pink Lotus", prices = {["default"] = 2.1}},
    ["rbxassetid://5415520296"] = {name = "Pink Sneakers", prices = {["default"] = 3.94}},
    ["rbxassetid://4849977514"] = {name = "Pirate Hat", prices = {["default"] = 4.59}},
    ["rbxassetid://5444711861"] = {name = "Platinum Tiara", prices = {["default"] = 9.19}},
    ["rbxassetid://4849977607"] = {name = "Propeller Hat", prices = {["default"] = 104.89}},
    ["rbxassetid://4849972928"] = {name = "Purple Heart Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727007"] = {name = "Purple Masquerade Mask", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977695"] = {name = "Purple Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037362"] = {name = "Rain Boots", prices = {["default"] = 76.13}},
    ["rbxassetid://5415520831"] = {name = "Rain Hat", prices = {["default"] = 4.59}},
    ["rbxassetid://7498079214"] = {name = "RB Battles Trophy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977830"] = {name = "Red Beanie", prices = {["default"] = 2.1}},
    ["rbxassetid://6380847814"] = {name = "Red Masquerade Mask", prices = {["default"] = 3.93}},
    ["rbxassetid://5415520972"] = {name = "Red Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521183"] = {name = "Red Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973276"] = {name = "Reindeer Antlers", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495361"] = {name = "Respectful Mustache", prices = {["default"] = 85.2}},
    ["rbxassetid://8151013513"] = {name = "RGB Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978102"] = {name = "Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495425"] = {name = "Ruff", prices = {["default"] = 21}},
    ["rbxassetid://4849978200"] = {name = "Sailor Cap", prices = {["default"] = 99.56}},
    ["rbxassetid://4850382817"] = {name = "Santa Hat", prices = {["default"] = 168}},
    ["rbxassetid://5881348094"] = {name = "Scythe", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278537"] = {name = "Shadow Aura", prices = {["default"] = 457.95}},
    ["rbxassetid://4849980009"] = {name = "Shadow Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973681"] = {name = "Shadow Wings", prices = {["default"] = 33.91}},
    ["rbxassetid://4849972466"] = {name = "Shark Fin", prices = {["default"] = 5.2}},
    ["rbxassetid://4849973100"] = {name = "Shuriken", prices = {["default"] = 2.63}},
    ["rbxassetid://5415521379"] = {name = "Silver Chain", prices = {["default"] = 2.1}},
    ["rbxassetid://4849974099"] = {name = "Skeleton Shell", prices = {["default"] = 2.63}},
    ["rbxassetid://4849974434"] = {name = "Spike Collar", prices = {["default"] = 17.05}},
    ["rbxassetid://6380723429"] = {name = "Strawberry Hat", prices = {["default"] = 67.87}},
    ["rbxassetid://4849975162"] = {name = "Sun Tome", prices = {["default"] = 2.63}},
    ["rbxassetid://4849976090"] = {name = "Sushi Skateboard", prices = {["default"] = 40.08}},
    ["rbxassetid://4849976985"] = {name = "Turtle Shell", prices = {["default"] = 4.61}},
    ["rbxassetid://4849978035"] = {name = "Watermelon Backpack", prices = {["default"] = 7.82}},
    ["rbxassetid://5415522533"] = {name = "White Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979019"] = {name = "Windup Key", prices = {["default"] = 8.59}},
    ["rbxassetid://4849977314"] = {name = "Witch Hat", prices = {["default"] = 3.52}},
    ["rbxassetid://4849978608"] = {name = "Wizard Hat", prices = {["default"] = 3.29}},
    ["rbxassetid://5415522859"] = {name = "Yellow Designer Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://5415522973"] = {name = "Yellow Instant Camera", prices = {["default"] = 2.1}},
    ["rbxassetid://5415523115"] = {name = "Yellow Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277758"] = {name = "Airplane Stroller", prices = {["default"] = 26.5}},
    ["rbxassetid://2657667120"] = {name = "Baby Basket Stroller", prices = {["default"] = 48.56}},
    ["rbxassetid://2761277454"] = {name = "Balloon Stroller", prices = {["default"] = 10.5}},
    ["rbxassetid://3009779202"] = {name = "Banana Stroller", prices = {["default"] = 3.77}},
    ["rbxassetid://3082046286"] = {name = "Bunny Stroller", prices = {["default"] = 34.92}},
    ["rbxassetid://3009779260"] = {name = "Cannon Stroller", prices = {["default"] = 7.88}},
    ["rbxassetid://3269748269"] = {name = "Car Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6475616233"] = {name = "Catapult Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248341"] = {name = "Cauldron Stroller", prices = {["default"] = 10.5}},
    ["rbxassetid://2408051111"] = {name = "Cradle Stroller", prices = {["default"] = 58.48}},
    ["rbxassetid://4361544460"] = {name = "Crate Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3486905775"] = {name = "Dog House Stroller", prices = {["default"] = 3.87}},
    ["rbxassetid://1408016951"] = {name = "Double Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1406692267"] = {name = "Droplet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277656"] = {name = "Duck Stroller", prices = {["default"] = 43.3}},
    ["rbxassetid://3082046174"] = {name = "Easter Egg Stroller", prices = {["default"] = 32.4}},
    ["rbxassetid://2761277703"] = {name = "Egg Stroller", prices = {["default"] = 2057.54}},
    ["rbxassetid://4822522123"] = {name = "Flower Stroller", prices = {["default"] = 9.85}},
    ["rbxassetid://3009779395"] = {name = "French Fries Stroller", prices = {["default"] = 7.24}},
    ["rbxassetid://3082046130"] = {name = "Half Egg Stroller", prices = {["default"] = 57.2}},
    ["rbxassetid://3486906113"] = {name = "Hatched Egg Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2848462165"] = {name = "Heart Stroller", prices = {["default"] = 568.32}},
    ["rbxassetid://6475613319"] = {name = "High Heel Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6967530077"] = {name = "Hover Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670917"] = {name = "Ice Cream Stroller", prices = {["default"] = 21.1}},
    ["rbxassetid://3486906383"] = {name = "Kangaroo Stroller", prices = {["default"] = 8.9}},
    ["rbxassetid://7368046225"] = {name = "Lunar Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936630605"] = {name = "Magic Carpet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936629525"] = {name = "Magic Moon Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6309085791"] = {name = "Palanquin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936631399"] = {name = "Pelican Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670918"] = {name = "Pizza Stroller", prices = {["default"] = 9.18}},
    ["rbxassetid://3009779443"] = {name = "Popsicle Stroller", prices = {["default"] = 7.86}},
    ["rbxassetid://6936628317"] = {name = "Princess Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://5882036757"] = {name = "Pumpkin Stroller", prices = {["default"] = 2.63}},
    ["rbxassetid://2408052388"] = {name = "Quad Stroller", prices = {["default"] = 279.57}},
    ["rbxassetid://2408035750"] = {name = "Race Car Stroller", prices = {["default"] = 53.82}},
    ["rbxassetid://6710108407"] = {name = "Rainbow Stroller", prices = {["default"] = 45.93}},
    ["rbxassetid://4470748252"] = {name = "Reindeer Stroller", prices = {["default"] = 3.89}},
    ["rbxassetid://8526099597"] = {name = "RGB Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2981204560"] = {name = "Rocket Ship Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://13986982302"] = {name = "Shopping Cart Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936628967"] = {name = "Teacup Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2982964426"] = {name = "Throne Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671637"] = {name = "Trike Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544584"] = {name = "Triple Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277803"] = {name = "Unicorn Stroller", prices = {["default"] = 90.55}},
    ["rbxassetid://2466291803"] = {name = "Vampire Stroller", prices = {["default"] = 91.76}},
    ["rbxassetid://3066606234"] = {name = "Wheelbarrow Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://113061955717247"] = {name = "Admin Abuse Box", prices = {["default"] = 2.1}},
    ["rbxassetid://5888839551"] = {name = "Bat Box", prices = {["default"] = 48.57}},
    ["rbxassetid://4510471983"] = {name = "Golden Gift", prices = {["default"] = 1002.49}},
    ["rbxassetid://5057100696"] = {name = "Monkey Box", prices = {["default"] = 183.74}},
    ["rbxassetid://6240246974"] = {name = "Ox Box", prices = {["default"] = 7.88}},
    ["rbxassetid://5067925110"] = {name = "Premium Monkey Box", prices = {["default"] = 2117.91}},
    ["rbxassetid://4621220017"] = {name = "Rat Box", prices = {["default"] = 630}},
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