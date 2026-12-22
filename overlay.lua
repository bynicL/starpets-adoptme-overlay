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
    ["rbxassetid://137637490639925"] = {name = "Royal Mistletroll", prices = {["default"] = 328.12, ["Fly"] = 853.9, ["Ride"] = 367.5, ["Fly|Ride"] = 551.25, ["Neon"] = 9187.5, ["Neon|Ride"] = 3885, ["Neon|Fly|Ride"] = 2846.62, ["Mega"] = 8001, ["Mega|Fly|Ride"] = 8890.96}},
    ["rbxassetid://140355753768438"] = {name = "Moonbeam Peacock", prices = {["default"] = 389.82, ["Fly"] = 750.37, ["Ride"] = 383.85, ["Fly|Ride"] = 395.06, ["Neon|Ride"] = 2047.5, ["Neon|Fly|Ride"] = 2081.33, ["Mega|Fly|Ride"] = 7115.12}},
    ["rbxassetid://18117855573"] = {name = "Balloon Unicorn", prices = {["Ride"] = 5906.25, ["Fly|Ride"] = 5118.75, ["Neon|Fly|Ride"] = 15750, ["Mega|Fly|Ride"] = 64032.76}},
    ["rbxassetid://75782719698946"] = {name = "Red Dutch Guinea Pig", prices = {["default"] = 110.44, ["Ride"] = 150.94, ["Fly|Ride"] = 328.13, ["Neon"] = 787.5, ["Neon|Ride"] = 800.52, ["Neon|Fly|Ride"] = 787.5, ["Mega|Fly|Ride"] = 3229.96}},
    ["rbxassetid://5067924142"] = {name = "Albino Monkey", prices = {["default"] = 611.76, ["Ride"] = 525, ["Fly|Ride"] = 543.37, ["Neon|Ride"] = 1814.5, ["Neon|Fly|Ride"] = 1443.75, ["Mega|Fly|Ride"] = 6490.32}},
    ["rbxassetid://108312620331321"] = {name = "Villain Gibbon", prices = {["default"] = 7.46, ["Ride"] = 28.88, ["Fly|Ride"] = 142.7, ["Neon"] = 30.29, ["Neon|Ride"] = 85.4, ["Neon|Fly|Ride"] = 285, ["Mega"] = 170.78, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 465.94}},
    ["rbxassetid://17255958862"] = {name = "Alicorn", prices = {["default"] = 3.81, ["Fly"] = 26.24, ["Ride"] = 21.36, ["Fly|Ride"] = 53.4, ["Neon"] = 15.58, ["Neon|Ride"] = 44.6, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 152.67, ["Mega|Ride"] = 143.19, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://90170598608675"] = {name = "Moonbeam Butterfly", prices = {["default"] = 110.17, ["Ride"] = 115.29, ["Neon"] = 426.96, ["Neon|Fly"] = 853.9, ["Neon|Ride"] = 362.92, ["Neon|Fly|Ride"] = 393.75, ["Mega|Fly|Ride"] = 1594.43}},
    ["rbxassetid://7126722445"] = {name = "Goldhorn", prices = {["default"] = 31.49, ["Fly"] = 49.88, ["Ride"] = 42, ["Fly|Ride"] = 79.26, ["Neon"] = 183.75, ["Neon|Ride"] = 170.79, ["Neon|Fly|Ride"] = 184.62, ["Mega"] = 2100, ["Mega|Ride"] = 2730, ["Mega|Fly|Ride"] = 695.63}},
    ["rbxassetid://13186021971"] = {name = "Cuddly Candle", prices = {["default"] = 17.28, ["Fly"] = 52.5, ["Ride"] = 34.13, ["Fly|Ride"] = 65.26, ["Neon"] = 131.25, ["Neon|Ride"] = 149.44, ["Neon|Fly|Ride"] = 157.5, ["Mega|Ride"] = 711.84, ["Mega|Fly|Ride"] = 548.57}},
    ["rbxassetid://14146196672"] = {name = "Gargoyle", prices = {["default"] = 42.71, ["Fly"] = 83.36, ["Ride"] = 45.94, ["Fly|Ride"] = 98, ["Neon"] = 230.77, ["Neon|Ride"] = 213.48, ["Neon|Fly|Ride"] = 200.67, ["Mega|Ride"] = 830.31, ["Mega|Fly|Ride"] = 831.37}},
    ["rbxassetid://129762233626342"] = {name = "Royal Moon Egg", prices = {["default"] = 70.46}},
    ["rbxassetid://89693546199400"] = {name = "Cupid Dragon", prices = {["default"] = 327.69, ["Fly"] = 498.46, ["Ride"] = 384.26, ["Fly|Ride"] = 354.38, ["Neon"] = 1277.07, ["Neon|Ride"] = 1275.75, ["Neon|Fly|Ride"] = 1181.25, ["Mega|Fly|Ride"] = 4009.69}},
    ["rbxassetid://8665606875"] = {name = "Dancing Dragon", prices = {["default"] = 103.67, ["Fly"] = 143.04, ["Ride"] = 111.57, ["Fly|Ride"] = 130.23, ["Neon"] = 1423.85, ["Neon|Ride"] = 456.84, ["Neon|Fly|Ride"] = 420, ["Mega|Fly|Ride"] = 1914.93}},
    ["rbxassetid://110411427278536"] = {name = "Huntsman Robin", prices = {["default"] = 2.1, ["Ride"] = 78.75, ["Fly|Ride"] = 52.5, ["Neon"] = 13.12, ["Neon|Ride"] = 74.73, ["Mega"] = 118.13, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 213.05}},
    ["rbxassetid://10925517718"] = {name = "Lava Dragon", prices = {["default"] = 128.12, ["Ride"] = 119.73, ["Fly|Ride"] = 138.33, ["Neon"] = 500.07, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 458.07, ["Mega|Fly|Ride"] = 1968.75}},
    ["rbxassetid://4797806482"] = {name = "Diamond Griffin", prices = {["default"] = 2.63, ["Fly"] = 150.94, ["Ride"] = 17.07, ["Fly|Ride"] = 39.38, ["Neon"] = 26.55, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 69.23, ["Neon|Fly|Ride"] = 111.57, ["Mega"] = 170.73, ["Mega|Ride"] = 326.82, ["Mega|Fly|Ride"] = 413.02}},
    ["rbxassetid://122648024705835"] = {name = "Scarebear", prices = {["default"] = 26.25, ["Ride"] = 39.38, ["Fly|Ride"] = 99.67, ["Neon"] = 128.1, ["Neon|Ride"] = 128.1, ["Neon|Fly|Ride"] = 151.57, ["Mega"] = 636.61, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 616.02}},
    ["rbxassetid://13104102169"] = {name = "Danger Egg", prices = {["default"] = 37.94}},
    ["rbxassetid://133163961974577"] = {name = "2D Doggy", prices = {["default"] = 65.63, ["Ride"] = 124.69, ["Fly|Ride"] = 459.38, ["Neon"] = 498.46, ["Neon|Fly"] = 426.96, ["Neon|Ride"] = 421.62, ["Mega|Ride"] = 1600.82, ["Mega|Fly|Ride"] = 1850.57}},
    ["rbxassetid://126071806166898"] = {name = "Evil Chick", prices = {["default"] = 9.19, ["Ride"] = 28.88, ["Fly|Ride"] = 92.32, ["Neon"] = 82.69, ["Neon|Ride"] = 97.14, ["Neon|Fly|Ride"] = 337.3, ["Mega"] = 1776.48, ["Mega|Ride"] = 461.43, ["Mega|Fly|Ride"] = 576.8}},
    ["rbxassetid://5721843247"] = {name = "Dodo", prices = {["default"] = 35.75, ["Fly"] = 79.01, ["Ride"] = 39.38, ["Fly|Ride"] = 95.85, ["Neon"] = 157.5, ["Neon|Ride"] = 192.44, ["Neon|Fly|Ride"] = 203.25, ["Mega"] = 1681.32, ["Mega|Fly|Ride"] = 721.88}},
    ["rbxassetid://119640582603552"] = {name = "Violet Butterfly", prices = {["default"] = 55.46, ["Ride"] = 89.62, ["Fly|Ride"] = 196.88, ["Neon"] = 143.04, ["Neon|Ride"] = 283.42, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 1193.16, ["Mega|Ride"] = 1230.85, ["Mega|Fly|Ride"] = 1384.27}},
    ["rbxassetid://16088264958"] = {name = "Volcanic Rhino", prices = {["default"] = 27.57, ["Ride"] = 23.08, ["Fly|Ride"] = 110.92, ["Neon"] = 139.83, ["Neon|Ride"] = 170.79, ["Neon|Fly|Ride"] = 143.04, ["Mega"] = 711.84, ["Mega|Ride"] = 1422.75, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://75251818654427"] = {name = "Apple Owl", prices = {["default"] = 38.07, ["Ride"] = 71.53, ["Fly|Ride"] = 132.57, ["Neon"] = 177.69, ["Neon|Fly"] = 1138.88, ["Neon|Ride"] = 143.04, ["Neon|Fly|Ride"] = 285, ["Mega|Ride"] = 1197.4, ["Mega|Fly|Ride"] = 853.78}},
    ["rbxassetid://3181727433"] = {name = "Dragon", prices = {["default"] = 3.92, ["Fly"] = 21, ["Ride"] = 18.15, ["Fly|Ride"] = 45.82, ["Neon"] = 17.07, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 42.71, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 156.19, ["Mega|Fly"] = 28494.59, ["Mega|Ride"] = 154.6, ["Mega|Fly|Ride"] = 232.31}},
    ["rbxassetid://121496682360324"] = {name = "Sugar Axolotl", prices = {["default"] = 280.02, ["Ride"] = 229.17, ["Fly|Ride"] = 341.45, ["Neon|Ride"] = 2894.66, ["Neon|Fly|Ride"] = 1270.16, ["Mega"] = 10530.2, ["Mega|Fly|Ride"] = 4482.31}},
    ["rbxassetid://11694854226"] = {name = "Shetland Pony Light Brown", prices = {["default"] = 15.68, ["Ride"] = 31.49, ["Fly|Ride"] = 121.69, ["Neon"] = 143.04, ["Neon|Ride"] = 185.74, ["Neon|Fly|Ride"] = 264.72}},
    ["rbxassetid://4797806957"] = {name = "Golden Unicorn", prices = {["default"] = 3.91, ["Fly"] = 42.71, ["Ride"] = 18.36, ["Fly|Ride"] = 45.75, ["Neon"] = 62.99, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 114.19, ["Mega|Ride"] = 922.85, ["Mega|Fly|Ride"] = 449.45}},
    ["rbxassetid://110822620060051"] = {name = "Frost Phoenix", prices = {["default"] = 64.32, ["Fly"] = 89.25, ["Ride"] = 81.38, ["Fly|Ride"] = 113.75, ["Neon"] = 213.47, ["Neon|Ride"] = 249.38, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 1138.73, ["Mega|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 1423.68}},
    ["rbxassetid://13894724323"] = {name = "Billy Goat", prices = {["default"] = 12.7, ["Ride"] = 36.3, ["Fly|Ride"] = 115.5, ["Neon"] = 72.21, ["Neon|Ride"] = 92.87, ["Neon|Fly|Ride"] = 283.92, ["Mega"] = 524.02, ["Mega|Ride"] = 413.02, ["Mega|Fly|Ride"] = 448.25}},
    ["rbxassetid://123037843357105"] = {name = "Glormy Leo", prices = {["default"] = 170.63, ["Ride"] = 162.25, ["Fly|Ride"] = 240.97, ["Neon"] = 960.63, ["Neon|Ride"] = 608.04, ["Neon|Fly|Ride"] = 590.63, ["Mega"] = 6403.28, ["Mega|Ride"] = 2461.69, ["Mega|Fly|Ride"] = 2100}},
    ["rbxassetid://12479078933"] = {name = "Southeast Asia Egg", prices = {["default"] = 30.19}},
    ["rbxassetid://122739780018633"] = {name = "Quetzalcoatl", prices = {["default"] = 3.02, ["Fly"] = 27.53, ["Ride"] = 28.88, ["Fly|Ride"] = 53.82, ["Neon"] = 8.56, ["Neon|Fly"] = 5336.72, ["Neon|Ride"] = 71.53, ["Neon|Fly|Ride"] = 203.88, ["Mega"] = 104.9, ["Mega|Fly"] = 224.1, ["Mega|Ride"] = 125.99, ["Mega|Fly|Ride"] = 253.37}},
    ["rbxassetid://70953296065239"] = {name = "Frostbite Bear", prices = {["default"] = 291.37, ["Fly"] = 383.18, ["Ride"] = 328.13, ["Fly|Ride"] = 349.04, ["Neon"] = 2155.21, ["Neon|Ride"] = 1921.23, ["Neon|Fly|Ride"] = 1706.25, ["Mega"] = 12379.68, ["Mega|Ride"] = 51909.88, ["Mega|Fly|Ride"] = 6397.96}},
    ["rbxassetid://14978701948"] = {name = "Scarecrow Crow", prices = {["default"] = 6.42, ["Ride"] = 24.57, ["Fly|Ride"] = 71.37, ["Neon"] = 109.95, ["Neon|Fly"] = 143.04, ["Neon|Ride"] = 98.64, ["Neon|Fly|Ride"] = 140.9, ["Mega"] = 655.29, ["Mega|Fly"] = 1077.44, ["Mega|Ride"] = 426.89, ["Mega|Fly|Ride"] = 669.16}},
    ["rbxassetid://11191341630"] = {name = "Jousting Horse", prices = {["default"] = 82.62, ["Ride"] = 93.18, ["Fly|Ride"] = 128.1, ["Neon"] = 720.47, ["Neon|Ride"] = 425.25, ["Neon|Fly|Ride"] = 551.25, ["Mega|Ride"] = 6074.25, ["Mega|Fly|Ride"] = 1947.64}},
    ["rbxassetid://76801905892592"] = {name = "Royal Aztec Egg", prices = {["default"] = 28.88}},
    ["rbxassetid://98801943598121"] = {name = "Priceless Shrimp", prices = {["default"] = 14.25, ["Ride"] = 97.13, ["Fly|Ride"] = 262.5, ["Neon"] = 142.91, ["Neon|Fly|Ride"] = 308.06, ["Mega"] = 611.63, ["Mega|Ride"] = 723.19, ["Mega|Fly|Ride"] = 567.77}},
    ["rbxassetid://95214789806437"] = {name = "Aztec Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://18515755354"] = {name = "Cheetah", prices = {["default"] = 116.82, ["Ride"] = 131.25, ["Fly|Ride"] = 230.77, ["Neon"] = 561.75, ["Neon|Ride"] = 711.93, ["Neon|Fly|Ride"] = 801.1, ["Mega|Fly|Ride"] = 2334.29}},
    ["rbxassetid://18117855114"] = {name = "Corn Doggo", prices = {["default"] = 98.44, ["Ride"] = 142.77, ["Fly|Ride"] = 246.75, ["Neon"] = 413.07, ["Neon|Ride"] = 341.25, ["Neon|Fly|Ride"] = 528.35, ["Mega"] = 1565.62, ["Mega|Ride"] = 1424.24, ["Mega|Fly|Ride"] = 1450.32}},
    ["rbxassetid://8972175010"] = {name = "Woodland Egg", prices = {["default"] = 43.19}},
    ["rbxassetid://3710823011"] = {name = "Golden Penguin", prices = {["default"] = 71.54, ["Fly"] = 113.14, ["Ride"] = 65.63, ["Fly|Ride"] = 59.07, ["Neon|Ride"] = 421.77, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 4268.86, ["Mega|Fly|Ride"] = 1334.03}},
    ["rbxassetid://136490701345923"] = {name = "Glormy Crab", prices = {["default"] = 4.29, ["Fly"] = 41.74, ["Ride"] = 28.69, ["Fly|Ride"] = 118.13, ["Neon"] = 31.49, ["Neon|Ride"] = 156.19, ["Neon|Fly|Ride"] = 213.48, ["Mega"] = 105, ["Mega|Fly"] = 377.23, ["Mega|Fly|Ride"] = 714}},
    ["rbxassetid://14782580581"] = {name = "Vampire Dragon", prices = {["default"] = 315.14, ["Fly"] = 399.19, ["Ride"] = 262.5, ["Fly|Ride"] = 288.75, ["Neon|Ride"] = 1279.69, ["Neon|Fly|Ride"] = 984.45, ["Mega|Fly|Ride"] = 5075.65}},
    ["rbxassetid://88405494856204"] = {name = "Solaris", prices = {["default"] = 52.49, ["Fly"] = 83.27, ["Ride"] = 65.63, ["Fly|Ride"] = 121.67, ["Neon"] = 276.92, ["Neon|Fly"] = 426.96, ["Neon|Ride"] = 308.06, ["Neon|Fly|Ride"] = 308.06, ["Mega|Fly|Ride"] = 1155}},
    ["rbxassetid://84468510887759"] = {name = "Orchid Butterfly", prices = {["default"] = 2034.38, ["Ride"] = 2561.64, ["Fly|Ride"] = 2613.19, ["Neon"] = 15384.07, ["Neon|Fly|Ride"] = 16768.55}},
    ["rbxassetid://11109286837"] = {name = "Lava Wolf", prices = {["default"] = 40.57, ["Fly"] = 228.43, ["Ride"] = 51.24, ["Fly|Ride"] = 110.77, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 236.25, ["Mega"] = 1921, ["Mega|Ride"] = 1102.49, ["Mega|Fly|Ride"] = 1077.44}},
    ["rbxassetid://12403863809"] = {name = "Albino Gorilla", prices = {["default"] = 85.39, ["Ride"] = 53.08, ["Fly|Ride"] = 167.55, ["Neon"] = 315, ["Neon|Ride"] = 461.51, ["Neon|Fly|Ride"] = 630, ["Mega"] = 6403.28, ["Mega|Ride"] = 1845.69, ["Mega|Fly|Ride"] = 2195.22}},
    ["rbxassetid://6060988121"] = {name = "Snow Owl", prices = {["default"] = 26.08, ["Fly"] = 46.98, ["Ride"] = 45.94, ["Fly|Ride"] = 91.88, ["Neon"] = 151.57, ["Neon|Ride"] = 131.2, ["Neon|Fly|Ride"] = 180.33, ["Mega"] = 2598.75, ["Mega|Ride"] = 726.75, ["Mega|Fly|Ride"] = 627.38}},
    ["rbxassetid://112630556645658"] = {name = "Moon Egg", prices = {["default"] = 10.68}},
    ["rbxassetid://10357473556"] = {name = "Golden Chow-Chow", prices = {["default"] = 69.23, ["Ride"] = 78.75, ["Fly|Ride"] = 122.76, ["Neon|Ride"] = 525, ["Mega|Fly|Ride"] = 1692.27}},
    ["rbxassetid://5721843384"] = {name = "Fossil Egg", prices = {["default"] = 52.5}},
    ["rbxassetid://92775688228060"] = {name = "Papa Moose", prices = {["default"] = 252.39, ["Ride"] = 261.19, ["Fly|Ride"] = 341.24, ["Neon"] = 1423.85, ["Neon|Fly|Ride"] = 1227.19, ["Mega|Fly|Ride"] = 5775}},
    ["rbxassetid://12479991588"] = {name = "Frost Unicorn", prices = {["default"] = 498.46, ["Ride"] = 471.19, ["Fly|Ride"] = 505.32, ["Neon|Ride"] = 2418.61, ["Neon|Fly|Ride"] = 1443.75, ["Mega"] = 10672.13, ["Mega|Fly|Ride"] = 7782.13}},
    ["rbxassetid://9661880325"] = {name = "Zodiac Minion Egg", prices = {["default"] = 3.92}},
    ["rbxassetid://7126719832"] = {name = "Phoenix", prices = {["default"] = 31.06, ["Fly"] = 62.97, ["Ride"] = 45.94, ["Fly|Ride"] = 59.07, ["Neon"] = 170.79, ["Neon|Fly"] = 308.06, ["Neon|Ride"] = 159, ["Neon|Fly|Ride"] = 177.19, ["Mega|Ride"] = 839.91, ["Mega|Fly|Ride"] = 708.75}},
    ["rbxassetid://119386690822810"] = {name = "Royal Fairytale Egg", prices = {["default"] = 8.93}},
    ["rbxassetid://4440866299"] = {name = "Crow", prices = {["default"] = 6174.32, ["Fly"] = 6404.07, ["Ride"] = 6562.5, ["Fly|Ride"] = 5053.12, ["Neon|Fly|Ride"] = 11418.75, ["Mega|Fly|Ride"] = 40473.57}},
    ["rbxassetid://4797806531"] = {name = "Diamond Unicorn", prices = {["default"] = 6.18, ["Fly"] = 57.66, ["Ride"] = 19.69, ["Fly|Ride"] = 62.99, ["Neon"] = 99.75, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 170.79, ["Mega"] = 516.8, ["Mega|Ride"] = 461.43, ["Mega|Fly|Ride"] = 533.61}},
    ["rbxassetid://88817325500927"] = {name = "Kraken", prices = {["default"] = 11.82, ["Fly"] = 80.07, ["Ride"] = 27.57, ["Fly|Ride"] = 114.23, ["Neon"] = 113.96, ["Neon|Ride"] = 285, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 711.84, ["Mega|Ride"] = 490.4, ["Mega|Fly|Ride"] = 426.89}},
    ["rbxassetid://9490243442"] = {name = "Diamond King Penguin", prices = {["default"] = 85.5, ["Fly"] = 131.25, ["Ride"] = 91.87, ["Fly|Ride"] = 124.69, ["Neon|Ride"] = 1138.88, ["Neon|Fly|Ride"] = 569.98}},
    ["rbxassetid://107787284008278"] = {name = "Primal Kaijunior", prices = {["default"] = 7.44, ["Ride"] = 24.94, ["Fly|Ride"] = 128.1, ["Neon"] = 57.66, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 143.04, ["Mega"] = 459.38, ["Mega|Fly"] = 597.65, ["Mega|Ride"] = 542.07, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://4506837037"] = {name = "Arctic Reindeer", prices = {["default"] = 2099.99, ["Fly"] = 2471.44, ["Ride"] = 1535.63, ["Fly|Ride"] = 1530.38, ["Neon|Ride"] = 4000.04, ["Neon|Fly|Ride"] = 3281.25, ["Mega|Fly|Ride"] = 10500}},
    ["rbxassetid://4184878149"] = {name = "Bat Dragon", prices = {["default"] = 35378.27, ["Fly"] = 56925.63, ["Ride"] = 24018.75, ["Fly|Ride"] = 24150, ["Neon|Ride"] = 65625, ["Neon|Fly|Ride"] = 58311.75, ["Mega"] = 210000, ["Mega|Fly|Ride"] = 215330.2}},
    ["rbxassetid://118641789458122"] = {name = "Gilded Snake", prices = {["default"] = 16.01, ["Ride"] = 52.5, ["Fly|Ride"] = 262.5, ["Neon|Ride"] = 143.04, ["Neon|Fly|Ride"] = 283.5, ["Mega"] = 1468.69, ["Mega|Ride"] = 741.57, ["Mega|Fly|Ride"] = 984.38}},
    ["rbxassetid://71844856693163"] = {name = "Purrowl", prices = {["default"] = 2.1, ["Fly"] = 106.32, ["Ride"] = 31.23, ["Fly|Ride"] = 100.32, ["Neon"] = 12.81, ["Neon|Fly"] = 130.23, ["Neon|Ride"] = 42.71, ["Neon|Fly|Ride"] = 111.57, ["Mega"] = 108.94, ["Mega|Ride"] = 154.6, ["Mega|Fly|Ride"] = 252}},
    ["rbxassetid://7195311687"] = {name = "Mythic Egg", prices = {["default"] = 22.32}},
    ["rbxassetid://102330087609546"] = {name = "Fire Mare", prices = {["default"] = 5.64, ["Ride"] = 28.84, ["Fly|Ride"] = 105, ["Neon"] = 34.13, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 296.7, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 236.25, ["Mega|Fly|Ride"] = 385.3}},
    ["rbxassetid://16659215347"] = {name = "Candyfloss Chick", prices = {["default"] = 787.5, ["Fly"] = 853.7, ["Ride"] = 748.13, ["Fly|Ride"] = 813.75, ["Neon|Ride"] = 3077.06, ["Neon|Fly|Ride"] = 1968.75, ["Mega|Fly|Ride"] = 10500}},
    ["rbxassetid://9281950769"] = {name = "Sugar Glider", prices = {["default"] = 1050, ["Fly"] = 1484.73, ["Ride"] = 1018.49, ["Fly|Ride"] = 1291.5, ["Neon|Fly|Ride"] = 3215.63, ["Mega|Ride"] = 17688.59, ["Mega|Fly|Ride"] = 15318.19}},
    ["rbxassetid://15485137935"] = {name = "Fleur De Ice", prices = {["default"] = 13.89, ["Fly"] = 367.5, ["Ride"] = 30.95, ["Fly|Ride"] = 84, ["Neon"] = 109.3, ["Neon|Ride"] = 111.01, ["Neon|Fly|Ride"] = 143.03, ["Mega"] = 692.14, ["Mega|Ride"] = 459.37, ["Mega|Fly|Ride"] = 721.88}},
    ["rbxassetid://6498256269"] = {name = "Ocean Egg", prices = {["default"] = 26.13}},
    ["rbxassetid://8704877940"] = {name = "Lavender Dragon", prices = {["default"] = 68.86, ["Fly"] = 92.64, ["Ride"] = 76.13, ["Fly|Ride"] = 116.81, ["Neon"] = 405.61, ["Neon|Ride"] = 301.88, ["Neon|Fly|Ride"] = 414.75, ["Mega"] = 2134.43, ["Mega|Fly|Ride"] = 1462.13}},
    ["rbxassetid://13685038182"] = {name = "Leviathan", prices = {["default"] = 92.08, ["Ride"] = 138.48, ["Fly|Ride"] = 195.57, ["Neon"] = 426.96, ["Neon|Ride"] = 616.11, ["Neon|Fly|Ride"] = 538.13, ["Mega"] = 2150.68, ["Mega|Fly|Ride"] = 1949.07}},
    ["rbxassetid://4797806358"] = {name = "Diamond Dragon", prices = {["default"] = 3.93, ["Fly"] = 49.88, ["Ride"] = 25.64, ["Fly|Ride"] = 53.53, ["Neon"] = 23.09, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 108.89, ["Mega"] = 252, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 394.69}},
    ["rbxassetid://5862774327"] = {name = "Cerberus", prices = {["default"] = 52.5, ["Fly"] = 60.38, ["Ride"] = 63, ["Fly|Ride"] = 122.07, ["Neon|Ride"] = 249.38, ["Neon|Fly|Ride"] = 279.57, ["Mega|Fly|Ride"] = 1101.19}},
    ["rbxassetid://74012786571707"] = {name = "Three Blind Mice", prices = {["default"] = 3.91, ["Ride"] = 41.56, ["Fly|Ride"] = 105, ["Neon"] = 30.98, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 128.07, ["Mega"] = 124.69, ["Mega|Fly"] = 421.56, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 385.88}},
    ["rbxassetid://15931348363"] = {name = "Criosphinx", prices = {["default"] = 10.5, ["Fly"] = 65.63, ["Ride"] = 28.75, ["Fly|Ride"] = 80.07, ["Neon"] = 157.5, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 151.57, ["Mega"] = 616.02, ["Mega|Fly|Ride"] = 498.41}},
    ["rbxassetid://118278167134251"] = {name = "Influencer Gibbon", prices = {["default"] = 23.63, ["Ride"] = 50.18, ["Neon"] = 155.82, ["Neon|Ride"] = 157.5, ["Mega"] = 640.35, ["Mega|Ride"] = 661.68, ["Mega|Fly|Ride"] = 1374.98}},
    ["rbxassetid://17059982206"] = {name = "Dimorphodon", prices = {["default"] = 10.5, ["Fly"] = 28.67, ["Ride"] = 27.57, ["Fly|Ride"] = 71.53, ["Neon"] = 92.88, ["Neon|Ride"] = 123.38, ["Neon|Fly|Ride"] = 170.79, ["Mega|Fly|Ride"] = 542.16}},
    ["rbxassetid://119212313534429"] = {name = "Giant Panda", prices = {["default"] = 5099.14, ["Ride"] = 6806.41, ["Fly|Ride"] = 4659.38, ["Neon"] = 35578.79, ["Neon|Fly|Ride"] = 24620.39, ["Mega|Fly|Ride"] = 85377.02}},
    ["rbxassetid://6060998707"] = {name = "Frost Fury", prices = {["default"] = 210, ["Fly"] = 183.75, ["Ride"] = 216.3, ["Fly|Ride"] = 255.93, ["Neon"] = 853.9, ["Neon|Fly|Ride"] = 525, ["Mega|Fly|Ride"] = 1989.3}},
    ["rbxassetid://88882779021298"] = {name = "Kitty Bat", prices = {["default"] = 15.74, ["Fly"] = 57.66, ["Ride"] = 32.82, ["Fly|Ride"] = 108.34, ["Neon"] = 47.5, ["Neon|Fly"] = 147.7, ["Neon|Ride"] = 80.73, ["Neon|Fly|Ride"] = 144.35, ["Mega"] = 249.46, ["Mega|Ride"] = 275.63, ["Mega|Fly|Ride"] = 407.69}},
    ["rbxassetid://16441372760"] = {name = "Diamond Mahi Mahi", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Fly|Ride"] = 65.61, ["Neon"] = 17.07, ["Neon|Ride"] = 184.62}},
    ["rbxassetid://3199974169"] = {name = "Royal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://84714602656867"] = {name = "Slimingo", prices = {["default"] = 15.75, ["Fly"] = 120.73, ["Ride"] = 52.5, ["Fly|Ride"] = 114.22, ["Neon"] = 112.88, ["Neon|Fly"] = 308.06, ["Neon|Ride"] = 126.09, ["Neon|Fly|Ride"] = 259.85, ["Mega"] = 308.44, ["Mega|Ride"] = 385.3, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://3409443710"] = {name = "Giraffe", prices = {["default"] = 16459.95, ["Ride"] = 13378.09, ["Fly|Ride"] = 11287.5, ["Neon|Fly|Ride"] = 21000, ["Mega|Fly|Ride"] = 96035.28}},
    ["rbxassetid://121215031043780"] = {name = "Velocirooster", prices = {["default"] = 59.28, ["Ride"] = 97.13, ["Fly|Ride"] = 155.4, ["Neon"] = 470.72, ["Neon|Ride"] = 365.33, ["Neon|Fly|Ride"] = 456.84, ["Mega"] = 2277.45, ["Mega|Fly|Ride"] = 2362.82}},
    ["rbxassetid://5067925034"] = {name = "Ninja Monkey", prices = {["default"] = 56.95, ["Fly"] = 100.09, ["Ride"] = 65.63, ["Fly|Ride"] = 103.69, ["Neon"] = 285, ["Neon|Fly"] = 461.51, ["Neon|Fly|Ride"] = 367.5, ["Mega|Fly|Ride"] = 1417.5}},
    ["rbxassetid://10618035564"] = {name = "Baku", prices = {["default"] = 7.87, ["Ride"] = 17.07, ["Fly|Ride"] = 43.32, ["Neon"] = 64.05, ["Neon|Ride"] = 69.07, ["Neon|Fly|Ride"] = 140.44, ["Mega"] = 2561.32, ["Mega|Ride"] = 341.25, ["Mega|Fly|Ride"] = 498.41}},
    ["rbxassetid://13665641282"] = {name = "Shark Puppy", prices = {["default"] = 380.63, ["Fly"] = 555.03, ["Ride"] = 420, ["Fly|Ride"] = 446.25, ["Neon"] = 1640.63, ["Neon|Ride"] = 1384.69, ["Neon|Fly|Ride"] = 1443.75, ["Mega|Fly|Ride"] = 4579.32}},
    ["rbxassetid://119447343321908"] = {name = "Tealwood Monster", prices = {["default"] = 4.24, ["Ride"] = 37.16, ["Fly|Ride"] = 78.95, ["Neon"] = 19.69, ["Neon|Ride"] = 109.56, ["Neon|Fly|Ride"] = 285, ["Mega"] = 164.07, ["Mega|Ride"] = 177.8, ["Mega|Fly|Ride"] = 345.79}},
    ["rbxassetid://85568505745239"] = {name = "Latte Kitsune", prices = {["default"] = 95.82, ["Fly"] = 154.88, ["Ride"] = 134.43, ["Fly|Ride"] = 143.04, ["Neon"] = 334.69, ["Neon|Fly"] = 533.69, ["Neon|Ride"] = 354.54, ["Neon|Fly|Ride"] = 426.56, ["Mega|Fly|Ride"] = 1575}},
    ["rbxassetid://3181727727"] = {name = "Griffin", prices = {["default"] = 17.31, ["Fly"] = 15.75, ["Ride"] = 25.64, ["Fly|Ride"] = 39.38, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 106.75, ["Mega"] = 2561.32, ["Mega|Fly|Ride"] = 538.73}},
    ["rbxassetid://4822753215"] = {name = "Golden Egg", prices = {["default"] = 10.5}},
    ["rbxassetid://116463571924920"] = {name = "Prismatic Butterfly", prices = {["default"] = 67.25, ["Fly"] = 65.63, ["Ride"] = 78.75, ["Fly|Ride"] = 285, ["Neon"] = 236.25, ["Neon|Fly"] = 1707.77, ["Neon|Ride"] = 320.21, ["Neon|Fly|Ride"] = 384.26, ["Mega"] = 1850.57, ["Mega|Ride"] = 1353.24, ["Mega|Fly|Ride"] = 1387.39}},
    ["rbxassetid://8596153183"] = {name = "Chameleon", prices = {["default"] = 9.19, ["Ride"] = 30.17, ["Fly|Ride"] = 87.94, ["Neon"] = 97.13, ["Neon|Ride"] = 114.19, ["Neon|Fly|Ride"] = 179.82, ["Mega"] = 469.09, ["Mega|Ride"] = 470.66}},
    ["rbxassetid://110774856122162"] = {name = "Gemstone Egg", prices = {["default"] = 12.22}},
    ["rbxassetid://14892649590"] = {name = "Dire Stag", prices = {["default"] = 26.25, ["Fly"] = 210, ["Ride"] = 49.12, ["Fly|Ride"] = 276.92, ["Neon"] = 408.19, ["Neon|Ride"] = 170.79, ["Neon|Fly|Ride"] = 851.75, ["Mega"] = 1565.62, ["Mega|Ride"] = 711.84, ["Mega|Fly|Ride"] = 774.05}},
    ["rbxassetid://106744890070136"] = {name = "Oakee Wizard", prices = {["default"] = 2.63, ["Ride"] = 30.19, ["Neon"] = 13.13, ["Neon|Ride"] = 143.04, ["Neon|Fly|Ride"] = 321.57, ["Mega"] = 108.94, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 213.46}},
    ["rbxassetid://9938967576"] = {name = "Chocolate Chow-Chow", prices = {["default"] = 11.75, ["Ride"] = 30, ["Fly|Ride"] = 78.75, ["Neon"] = 106.75, ["Neon|Ride"] = 106.75, ["Neon|Fly|Ride"] = 149.43, ["Mega"] = 532.55, ["Mega|Ride"] = 616.02, ["Mega|Fly|Ride"] = 569.9}},
    ["rbxassetid://9174893483"] = {name = "Mechapup", prices = {["default"] = 393.75, ["Ride"] = 328.13, ["Fly|Ride"] = 307.91, ["Neon|Fly|Ride"] = 1821.75, ["Mega|Fly|Ride"] = 7888.84}},
    ["rbxassetid://15292843858"] = {name = "Mecha Meow", prices = {["default"] = 51.98, ["Ride"] = 52.5, ["Fly|Ride"] = 155.85, ["Neon"] = 143.07, ["Neon|Ride"] = 236.25, ["Mega"] = 769.44, ["Mega|Ride"] = 433.13, ["Mega|Fly|Ride"] = 541.98}},
    ["rbxassetid://15931200262"] = {name = "Cactus Friend", prices = {["default"] = 36.75, ["Ride"] = 45.94, ["Fly|Ride"] = 135.56, ["Neon"] = 853.9, ["Neon|Ride"] = 246.75, ["Neon|Fly|Ride"] = 269.07, ["Mega"] = 996.79, ["Mega|Fly|Ride"] = 853.78}},
    ["rbxassetid://127221459636244"] = {name = "Strawberry Shortcake Ducky", prices = {["default"] = 14.44, ["Fly"] = 42.71, ["Ride"] = 63.88, ["Fly|Ride"] = 154.62, ["Neon"] = 70.01, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 238.88, ["Mega|Ride"] = 334.68, ["Mega|Fly|Ride"] = 398.72}},
    ["rbxassetid://4470748644"] = {name = "Frost Dragon", prices = {["default"] = 11287.5, ["Fly"] = 11536.27, ["Ride"] = 10060.32, ["Fly|Ride"] = 8137.5, ["Neon|Fly|Ride"] = 13778.63, ["Mega|Fly|Ride"] = 41998.95}},
    ["rbxassetid://15365667976"] = {name = "Chocolate Chip Bat Dragon", prices = {["default"] = 1443.75, ["Ride"] = 1165.5, ["Fly|Ride"] = 1179.94, ["Neon"] = 4725, ["Neon|Fly|Ride"] = 3018.75, ["Mega|Fly|Ride"] = 12862.5}},
    ["rbxassetid://16898343164"] = {name = "Pirate Ghost Capuchin Monkey", prices = {["default"] = 378.58, ["Ride"] = 334.69, ["Fly|Ride"] = 493.49, ["Neon"] = 1423.85, ["Neon|Ride"] = 1280.83, ["Neon|Fly|Ride"] = 2277.73, ["Mega"] = 14437.5, ["Mega|Fly|Ride"] = 6119.42}},
    ["rbxassetid://6404812772"] = {name = "Golden Ladybug", prices = {["default"] = 13.13, ["Fly"] = 20.77, ["Ride"] = 18.38, ["Fly|Ride"] = 45.76, ["Neon"] = 157.5, ["Neon|Ride"] = 85.4, ["Neon|Fly|Ride"] = 108.94, ["Mega|Ride"] = 566.7, ["Mega|Fly|Ride"] = 458.83}},
    ["rbxassetid://95029455226760"] = {name = "Easter Bunny", prices = {["default"] = 3.56, ["Fly"] = 78.75, ["Ride"] = 39.24, ["Neon"] = 19.69, ["Neon|Ride"] = 53.09, ["Mega"] = 139.13, ["Mega|Fly"] = 213.46, ["Mega|Ride"] = 143.03, ["Mega|Fly|Ride"] = 271.09}},
    ["rbxassetid://5307473113"] = {name = "Kitsune", prices = {["default"] = 30.19, ["Fly"] = 42.71, ["Ride"] = 41.64, ["Fly|Ride"] = 87.87, ["Neon"] = 184.62, ["Neon|Ride"] = 143.04, ["Neon|Fly|Ride"] = 153.72, ["Mega|Fly|Ride"] = 524.99}},
    ["rbxassetid://4797806780"] = {name = "Golden Dragon", prices = {["default"] = 2.1, ["Fly"] = 27.61, ["Ride"] = 15.74, ["Fly|Ride"] = 48.07, ["Neon"] = 16.02, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 472.49, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://135649428081307"] = {name = "Sakura Spirit", prices = {["default"] = 204.75, ["Fly"] = 229.69, ["Ride"] = 231, ["Fly|Ride"] = 262.5, ["Neon"] = 1181.56, ["Neon|Ride"] = 1288.29, ["Neon|Fly|Ride"] = 983.07, ["Mega|Fly|Ride"] = 4440.19}},
    ["rbxassetid://11109110190"] = {name = "White Amazon", prices = {["default"] = 19.57, ["Fly"] = 45.76, ["Ride"] = 32.82, ["Fly|Ride"] = 84.76, ["Neon"] = 118.47, ["Neon|Ride"] = 154.62, ["Neon|Fly|Ride"] = 236.25, ["Mega|Ride"] = 640.35, ["Mega|Fly|Ride"] = 644.61}},
    ["rbxassetid://9475753542"] = {name = "Golden Albatross", prices = {["default"] = 8.56, ["Fly"] = 28.84, ["Ride"] = 20.14, ["Fly|Ride"] = 45.02, ["Neon"] = 70.88, ["Neon|Fly"] = 113.7, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 143.04, ["Mega"] = 1575, ["Mega|Ride"] = 569.9, ["Mega|Fly|Ride"] = 426.89}},
    ["rbxassetid://12778628831"] = {name = "Emperor Gorilla", prices = {["default"] = 401.47, ["Fly"] = 525, ["Ride"] = 448.97, ["Fly|Ride"] = 426.96, ["Mega|Ride"] = 5712.4, ["Mega|Fly|Ride"] = 8537.71}},
    ["rbxassetid://13672542902"] = {name = "Hot Doggo", prices = {["default"] = 1271.82, ["Ride"] = 1312.5, ["Fly|Ride"] = 1378.13, ["Neon"] = 6154.1, ["Neon|Fly|Ride"] = 3986.06, ["Mega|Ride"] = 14940.99, ["Mega|Fly|Ride"] = 14939.92}},
    ["rbxassetid://8070897995"] = {name = "Ice Golem", prices = {["default"] = 61.92, ["Fly"] = 79.32, ["Ride"] = 47.25, ["Fly|Ride"] = 85.32, ["Neon"] = 508.07, ["Neon|Ride"] = 228.43, ["Neon|Fly|Ride"] = 314.88, ["Mega|Fly|Ride"] = 984.38}},
    ["rbxassetid://128225904426926"] = {name = "Rose Dragon", prices = {["default"] = 161.59, ["Fly"] = 131.25, ["Ride"] = 195.57, ["Fly|Ride"] = 235.18, ["Neon"] = 552.23, ["Neon|Ride"] = 569.63, ["Neon|Fly|Ride"] = 525, ["Mega|Fly|Ride"] = 2747.13}},
    ["rbxassetid://13883274830"] = {name = "Pirate Hermit Crab", prices = {["default"] = 22.32, ["Ride"] = 59.07, ["Fly|Ride"] = 120.01, ["Neon"] = 250.84, ["Neon|Ride"] = 121.69, ["Neon|Fly|Ride"] = 426.96, ["Mega"] = 826.88, ["Mega|Ride"] = 697.97, ["Mega|Fly|Ride"] = 922.85}},
    ["rbxassetid://95213400890066"] = {name = "Diamond Hummingbird", prices = {["default"] = 122.07, ["Ride"] = 587.05, ["Fly|Ride"] = 308.07, ["Neon"] = 541.16, ["Neon|Fly|Ride"] = 533.61, ["Mega|Fly|Ride"] = 3847.12}},
    ["rbxassetid://10453528102"] = {name = "Diamond Butterfly", prices = {["default"] = 1443.75, ["Ride"] = 1769.92, ["Fly|Ride"] = 1378.13, ["Neon|Fly|Ride"] = 4987.5, ["Mega|Fly|Ride"] = 32016.38}},
    ["rbxassetid://12778628650"] = {name = "Astronaut Gorilla", prices = {["default"] = 57.66, ["Ride"] = 65.61, ["Fly|Ride"] = 175.88, ["Neon"] = 212.55, ["Neon|Fly|Ride"] = 769.56, ["Mega"] = 996.79, ["Mega|Ride"] = 2347.89, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://4708551306"] = {name = "Kangaroo", prices = {["default"] = 643.12, ["Ride"] = 630, ["Fly|Ride"] = 591.94, ["Neon|Fly|Ride"] = 1160.25, ["Mega|Fly|Ride"] = 2756.25}},
    ["rbxassetid://9542440966"] = {name = "Capricorn", prices = {["default"] = 36.22, ["Fly"] = 66.93, ["Ride"] = 47.25, ["Fly|Ride"] = 87.77, ["Neon|Ride"] = 154.62, ["Neon|Fly|Ride"] = 213.46, ["Mega|Fly|Ride"] = 851.65}},
    ["rbxassetid://9678195673"] = {name = "Ancient Dragon", prices = {["default"] = 2.63, ["Fly"] = 25.29, ["Ride"] = 19.06, ["Fly|Ride"] = 44.63, ["Neon"] = 17, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 79.94, ["Mega"] = 184.58, ["Mega|Fly"] = 170.73, ["Mega|Ride"] = 143.03, ["Mega|Fly|Ride"] = 241.5}},
    ["rbxassetid://132388343771587"] = {name = "Kelp Captain", prices = {["default"] = 31.16, ["Ride"] = 66.94, ["Fly|Ride"] = 244.13, ["Neon"] = 191.07, ["Neon|Ride"] = 249.38, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 1384.27}},
    ["rbxassetid://15148532648"] = {name = "Werewolf", prices = {["default"] = 325.84, ["Fly"] = 769.49, ["Ride"] = 328.13, ["Fly|Ride"] = 392.44, ["Neon|Ride"] = 1640.63, ["Neon|Fly|Ride"] = 1336.46, ["Mega|Fly|Ride"] = 6459.91}},
    ["rbxassetid://86323568215409"] = {name = "Tortoiseshell Guinea Pig", prices = {["default"] = 472.5, ["Ride"] = 393.75, ["Fly|Ride"] = 497.39, ["Neon|Fly|Ride"] = 1894.55, ["Mega|Fly|Ride"] = 7468.37}},
    ["rbxassetid://5973019152"] = {name = "Robo Dog", prices = {["default"] = 23.49, ["Fly"] = 26.25, ["Ride"] = 20.79, ["Fly|Ride"] = 45.94, ["Neon|Ride"] = 101.55, ["Neon|Fly|Ride"] = 106.75, ["Mega|Fly|Ride"] = 588.05}},
    ["rbxassetid://7734928470"] = {name = "Halloween Golden Mummy Cat", prices = {["default"] = 6.57, ["Ride"] = 27.69, ["Fly|Ride"] = 76.86, ["Neon"] = 72.19, ["Neon|Ride"] = 80.07, ["Neon|Fly|Ride"] = 143.04, ["Mega"] = 683.03, ["Mega|Ride"] = 3304.88, ["Mega|Fly|Ride"] = 477.75}},
    ["rbxassetid://137429532189183"] = {name = "Fire Stallion", prices = {["default"] = 3.93, ["Ride"] = 19.69, ["Fly|Ride"] = 196.88, ["Neon"] = 14.43, ["Neon|Fly"] = 308.06, ["Neon|Ride"] = 38.45, ["Neon|Fly|Ride"] = 124.69, ["Mega"] = 108.15, ["Mega|Ride"] = 133.88, ["Mega|Fly|Ride"] = 271.09}},
    ["rbxassetid://7215324578"] = {name = "Axolotl", prices = {["default"] = 36.31, ["Fly"] = 68.08, ["Ride"] = 39.38, ["Fly|Ride"] = 78.75, ["Neon"] = 262.5, ["Neon|Ride"] = 142.22, ["Neon|Fly|Ride"] = 230.64, ["Mega|Fly|Ride"] = 725.71}},
    ["rbxassetid://111805565268081"] = {name = "Black Widow", prices = {["default"] = 30.19, ["Ride"] = 108.47, ["Fly|Ride"] = 308.07, ["Neon"] = 262.5, ["Neon|Fly|Ride"] = 213.48, ["Mega"] = 1423.68, ["Mega|Ride"] = 1357.51, ["Mega|Fly|Ride"] = 1246.88}},
    ["rbxassetid://103653773461193"] = {name = "Sunglider", prices = {["default"] = 12.79, ["Fly"] = 39.37, ["Ride"] = 24.5, ["Fly|Ride"] = 65.14, ["Neon"] = 143.01, ["Neon|Ride"] = 77.16, ["Neon|Fly|Ride"] = 118.13, ["Mega|Ride"] = 333.36, ["Mega|Fly|Ride"] = 417.38}},
    ["rbxassetid://6498256069"] = {name = "Shark", prices = {["default"] = 22.32, ["Fly"] = 70.39, ["Ride"] = 39.35, ["Fly|Ride"] = 102.38, ["Neon"] = 170.79, ["Neon|Ride"] = 215.77, ["Neon|Fly|Ride"] = 196.86, ["Mega"] = 1494.11, ["Mega|Fly|Ride"] = 749.44}},
    ["rbxassetid://8663440945"] = {name = "Lunar Gold Tiger", prices = {["default"] = 3.29, ["Fly"] = 47.25, ["Ride"] = 17.05, ["Fly|Ride"] = 44.18, ["Neon"] = 28.84, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 1707.55, ["Mega|Ride"] = 283.89, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://94185217299816"] = {name = "Dracula Parrot", prices = {["default"] = 3.92, ["Fly"] = 62.31, ["Ride"] = 22.97, ["Fly|Ride"] = 85.4, ["Neon"] = 20.79, ["Neon|Fly"] = 244.43, ["Neon|Ride"] = 81.9, ["Neon|Fly|Ride"] = 123.44, ["Mega"] = 170.73, ["Mega|Fly"] = 185.71, ["Mega|Ride"] = 170.14, ["Mega|Fly|Ride"] = 422.63}},
    ["rbxassetid://4621220431"] = {name = "Golden Rat", prices = {["default"] = 39.38, ["Fly"] = 39.53, ["Ride"] = 47.25, ["Fly|Ride"] = 78.75, ["Neon"] = 224.16, ["Neon|Ride"] = 178.23, ["Neon|Fly|Ride"] = 165.38, ["Mega"] = 1067.22, ["Mega|Fly|Ride"] = 938.1}},
    ["rbxassetid://11506045996"] = {name = "Strawberry Shortcake Bat Dragon", prices = {["default"] = 1443.75, ["Fly"] = 1993.81, ["Ride"] = 1246.88, ["Fly|Ride"] = 1391.25, ["Neon|Fly|Ride"] = 3674.99, ["Mega|Fly|Ride"] = 12383.44}},
    ["rbxassetid://11758583912"] = {name = "Winged Tiger", prices = {["default"] = 295.32, ["Fly"] = 505.94, ["Ride"] = 328.12, ["Fly|Ride"] = 406.48, ["Neon|Ride"] = 1919.1, ["Neon|Fly|Ride"] = 2020.5, ["Mega|Fly|Ride"] = 7481.25}},
    ["rbxassetid://101160794933271"] = {name = "Matcha Cat", prices = {["default"] = 144.38, ["Fly"] = 261.13, ["Ride"] = 208.69, ["Fly|Ride"] = 285, ["Neon"] = 1201.85, ["Neon|Ride"] = 984.38, ["Neon|Fly|Ride"] = 1081.5, ["Mega|Fly|Ride"] = 4612.95}},
    ["rbxassetid://13892790514"] = {name = "Urban Egg", prices = {["default"] = 41.91}},
    ["rbxassetid://13104109574"] = {name = "Spinosaurus", prices = {["default"] = 23.63, ["Ride"] = 45.91, ["Fly|Ride"] = 143.04, ["Neon"] = 276.92, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 418.98, ["Mega"] = 1153.57, ["Mega|Fly|Ride"] = 1230.85}},
    ["rbxassetid://4115248712"] = {name = "Shadow Dragon", prices = {["default"] = 32020.27, ["Fly"] = 32812.5, ["Ride"] = 30767.96, ["Fly|Ride"] = 15617.44, ["Neon|Fly|Ride"] = 35043.75, ["Mega|Fly|Ride"] = 107665.68}},
    ["rbxassetid://71457697470071"] = {name = "Arctic Dusk Dragon", prices = {["default"] = 137.59, ["Fly"] = 185.07, ["Ride"] = 152.3, ["Fly|Ride"] = 224.43, ["Neon"] = 655.37, ["Neon|Fly"] = 1086.85, ["Neon|Ride"] = 503.81, ["Neon|Fly|Ride"] = 525, ["Mega"] = 6403.28, ["Mega|Ride"] = 6459.91, ["Mega|Fly|Ride"] = 2134.43}},
    ["rbxassetid://8566683457"] = {name = "Giant Gold Scarab", prices = {["default"] = 213.48, ["Ride"] = 298.87, ["Fly|Ride"] = 212.63, ["Neon|Fly|Ride"] = 1692.56}},
    ["rbxassetid://16116063171"] = {name = "Rainbow Dragon", prices = {["default"] = 111.56, ["Fly"] = 426.96, ["Ride"] = 123.45, ["Fly|Ride"] = 220.84, ["Neon"] = 399.19, ["Neon|Ride"] = 615.72, ["Neon|Fly|Ride"] = 498.75, ["Mega"] = 14230.22, ["Mega|Fly|Ride"] = 3201.64}},
    ["rbxassetid://9938967130"] = {name = "Black Chow-Chow", prices = {["default"] = 15.75, ["Fly"] = 52.5, ["Ride"] = 33.47, ["Fly|Ride"] = 126, ["Neon"] = 192.13, ["Neon|Ride"] = 84, ["Neon|Fly|Ride"] = 139.83, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 589.32}},
    ["rbxassetid://116467943923352"] = {name = "Haetae", prices = {["default"] = 3780.18, ["Ride"] = 3150, ["Fly|Ride"] = 2887.5, ["Neon|Fly|Ride"] = 9973.69, ["Mega|Fly|Ride"] = 52364.93}},
    ["rbxassetid://6531232495"] = {name = "Peacock", prices = {["default"] = 28.87, ["Fly"] = 49.46, ["Ride"] = 34.13, ["Fly|Ride"] = 64.32, ["Neon|Ride"] = 285, ["Neon|Fly|Ride"] = 137.82, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://12557346746"] = {name = "Naga Dragon", prices = {["default"] = 32.82, ["Fly"] = 49.19, ["Ride"] = 57.66, ["Fly|Ride"] = 95.62, ["Neon|Ride"] = 157.99, ["Neon|Fly|Ride"] = 272.2, ["Mega|Ride"] = 1172.88, ["Mega|Fly|Ride"] = 1171.14}},
    ["rbxassetid://127697654557674"] = {name = "Candicorn", prices = {["default"] = 537.59, ["Fly"] = 723.34, ["Ride"] = 538.13, ["Fly|Ride"] = 656.25, ["Neon"] = 1312.5, ["Neon|Ride"] = 1563.19, ["Neon|Fly|Ride"] = 1299.38, ["Mega|Ride"] = 7690.75, ["Mega|Fly|Ride"] = 5537.07}},
    ["rbxassetid://4281674580"] = {name = "King Bee", prices = {["default"] = 13.13, ["Fly"] = 23.08, ["Ride"] = 23.08, ["Fly|Ride"] = 42.63, ["Neon"] = 123.46, ["Neon|Ride"] = 49.88, ["Neon|Fly|Ride"] = 105, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://17822543288"] = {name = "Blue Betta Fish", prices = {["default"] = 16.02, ["Ride"] = 42.71, ["Fly|Ride"] = 91.88, ["Neon"] = 71.53, ["Neon|Ride"] = 87.54, ["Neon|Fly|Ride"] = 711.93, ["Mega"] = 569.9}},
    ["rbxassetid://102300026415493"] = {name = "Moose Calf", prices = {["default"] = 78.75, ["Ride"] = 99.75, ["Fly|Ride"] = 249.38, ["Neon"] = 923.05, ["Neon|Ride"] = 459.38, ["Neon|Fly|Ride"] = 612.67, ["Mega|Fly|Ride"] = 2204.88}},
    ["rbxassetid://78419574214060"] = {name = "Christmas Spirit", prices = {["default"] = 10.5, ["Fly"] = 45.93, ["Ride"] = 39.37, ["Fly|Ride"] = 137.82, ["Neon"] = 43.6, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 57.18, ["Neon|Fly|Ride"] = 128.1, ["Mega"] = 177.19, ["Mega|Ride"] = 219.95, ["Mega|Fly|Ride"] = 316.31}},
    ["rbxassetid://130642623661179"] = {name = "Cryptid", prices = {["default"] = 3601.5, ["Fly"] = 4000.41, ["Ride"] = 3543.75, ["Fly|Ride"] = 3642.19, ["Neon"] = 9229.99, ["Neon|Ride"] = 12808.11, ["Neon|Fly|Ride"] = 7087.5, ["Mega"] = 64032.76, ["Mega|Fly|Ride"] = 29881.97}},
    ["rbxassetid://101130894252942"] = {name = "Peach Owl", prices = {["default"] = 36.21, ["Fly"] = 55.5, ["Ride"] = 37.37, ["Fly|Ride"] = 131.25, ["Neon"] = 213.48, ["Neon|Ride"] = 228.43, ["Neon|Fly|Ride"] = 539.44, ["Mega|Ride"] = 744.93, ["Mega|Fly|Ride"] = 616.02}},
    ["rbxassetid://4440866649"] = {name = "Owl", prices = {["default"] = 7192.5, ["Fly"] = 7943.88, ["Fly|Ride"] = 6431.25, ["Neon|Fly|Ride"] = 14700, ["Mega|Fly|Ride"] = 50728.13}},
    ["rbxassetid://6836687169"] = {name = "Golden Griffin", prices = {["default"] = 2.55, ["Fly"] = 19.69, ["Ride"] = 15.99, ["Fly|Ride"] = 34.13, ["Neon"] = 15.74, ["Neon|Fly"] = 143.04, ["Neon|Ride"] = 36.75, ["Neon|Fly|Ride"] = 76.07, ["Mega"] = 143.03, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://76198828333546"] = {name = "Hippogriff", prices = {["default"] = 13.16, ["Fly"] = 23.62, ["Ride"] = 27.2, ["Fly|Ride"] = 59.78, ["Neon"] = 106.32, ["Neon|Fly"] = 285, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 153.57, ["Mega|Fly"] = 354.38, ["Mega|Ride"] = 1204.24, ["Mega|Fly|Ride"] = 624.75}},
    ["rbxassetid://112567270488274"] = {name = "Crystal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://10695038557"] = {name = "Maneki-Neko", prices = {["default"] = 9.19, ["Ride"] = 33.76, ["Fly|Ride"] = 196.88, ["Neon"] = 76.86, ["Neon|Ride"] = 131.3, ["Neon|Fly|Ride"] = 143.07, ["Mega"] = 1050, ["Mega|Ride"] = 610.32, ["Mega|Fly|Ride"] = 748.13}},
    ["rbxassetid://16911441596"] = {name = "Royal Capuchin Monkey", prices = {["default"] = 35.43, ["Fly"] = 112.27, ["Ride"] = 51.14, ["Fly|Ride"] = 99.75, ["Neon"] = 181.47, ["Neon|Ride"] = 213.48, ["Mega"] = 2047.5, ["Mega|Fly|Ride"] = 1099.88}},
    ["rbxassetid://6963387165"] = {name = "Cobra", prices = {["default"] = 14.04, ["Fly"] = 31.16, ["Ride"] = 17.8, ["Fly|Ride"] = 38.93, ["Neon"] = 85.4, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 128.1, ["Mega"] = 1139.79, ["Mega|Ride"] = 536.83, ["Mega|Fly|Ride"] = 640.35}},
    ["rbxassetid://3409444171"] = {name = "Safari Egg", prices = {["default"] = 8888.24}},
    ["rbxassetid://3743740864"] = {name = "Jungle Egg", prices = {["default"] = 3185.14}},
    ["rbxassetid://10321884333"] = {name = "Japan Egg", prices = {["default"] = 21}},
    ["rbxassetid://11109117895"] = {name = "Diamond Amazon", prices = {["default"] = 262.5, ["Fly"] = 143.04, ["Fly|Ride"] = 590.63, ["Neon|Fly|Ride"] = 1707.77}},
    ["rbxassetid://102144672439627"] = {name = "Berry Cool Cube", prices = {["default"] = 20.77, ["Fly"] = 132.37, ["Ride"] = 34.17, ["Fly|Ride"] = 308.07, ["Neon"] = 65.63, ["Neon|Ride"] = 97.14, ["Mega"] = 393.75, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 628.69}},
    ["rbxassetid://17183502626"] = {name = "Garden Egg", prices = {["default"] = 10.68}},
    ["rbxassetid://16722909609"] = {name = "Striped Eggy", prices = {["default"] = 11.75, ["Ride"] = 26.25, ["Neon"] = 262.5, ["Neon|Ride"] = 249.38, ["Mega"] = 1050, ["Mega|Fly"] = 847.39, ["Mega|Ride"] = 768.42, ["Mega|Fly|Ride"] = 783.35}},
    ["rbxassetid://4440866155"] = {name = "Farm Egg", prices = {["default"] = 2559.38}},
    ["rbxassetid://88361277330582"] = {name = "Naughty Mistletroll", prices = {["default"] = 87.17, ["Ride"] = 122.76, ["Fly|Ride"] = 230.55, ["Neon"] = 423.51, ["Neon|Ride"] = 320.21, ["Neon|Fly|Ride"] = 840, ["Mega|Fly|Ride"] = 1262.52}},
    ["rbxassetid://12778919221"] = {name = "Yule Log Dog", prices = {["default"] = 50.07, ["Ride"] = 77.32, ["Fly|Ride"] = 185.74, ["Neon"] = 185.07, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 616.11, ["Mega|Ride"] = 967.98, ["Mega|Fly|Ride"] = 892.5}},
    ["rbxassetid://13104112588"] = {name = "Owlbear", prices = {["default"] = 131.25, ["Fly"] = 285, ["Ride"] = 170.63, ["Fly|Ride"] = 212.42, ["Neon"] = 1280.72, ["Neon|Ride"] = 721.88, ["Neon|Fly|Ride"] = 825.57, ["Mega"] = 3734.19, ["Mega|Fly|Ride"] = 2756.25}},
    ["rbxassetid://11192035130"] = {name = "Undead Jousting Horse", prices = {["default"] = 871.5, ["Fly"] = 2561.64, ["Ride"] = 846.57, ["Fly|Ride"] = 840, ["Neon|Fly|Ride"] = 3281.25, ["Mega|Fly|Ride"] = 15653.9}},
    ["rbxassetid://106575933009346"] = {name = "Fairytale Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://96044273915258"] = {name = "Endangered Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://129993159377616"] = {name = "Peahen", prices = {["default"] = 10.48, ["Fly"] = 145.69, ["Ride"] = 32.82, ["Fly|Ride"] = 86.63, ["Neon"] = 84.93, ["Neon|Ride"] = 100.34, ["Neon|Fly|Ride"] = 256.18, ["Mega"] = 922.85, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://12732812236"] = {name = "Tio De Nadal", prices = {["default"] = 314.88, ["Fly"] = 2100, ["Ride"] = 262.5, ["Fly|Ride"] = 354.38, ["Neon|Ride"] = 2518.94, ["Neon|Fly|Ride"] = 2561.32, ["Mega"] = 9249.55, ["Mega|Fly|Ride"] = 9676.43}},
    ["rbxassetid://13936755787"] = {name = "Wrapped Doll", prices = {["default"] = 40.17}},
    ["rbxassetid://136441478335419"] = {name = "Emberlight", prices = {["default"] = 10.5, ["Ride"] = 40.69, ["Fly|Ride"] = 138.48, ["Neon"] = 60.9, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 498.33, ["Mega"] = 327.8, ["Mega|Ride"] = 373.54, ["Mega|Fly|Ride"] = 405.56}},
    ["rbxassetid://17120184484"] = {name = "Rosy Maple Moth", prices = {["default"] = 4.64, ["Fly"] = 346.11, ["Ride"] = 26.25, ["Fly|Ride"] = 77.78, ["Neon"] = 39.38, ["Neon|Ride"] = 80.07, ["Neon|Fly|Ride"] = 111.57, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 228.4}},
    ["rbxassetid://15932251755"] = {name = "Royal Desert Egg", prices = {["default"] = 68.25}},
    ["rbxassetid://8143039289"] = {name = "Golden Walrus", prices = {["default"] = 20.98, ["Fly"] = 36.3, ["Ride"] = 31.5, ["Fly|Ride"] = 93.94, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 201.9, ["Mega"] = 541.09, ["Mega|Ride"] = 1203.83, ["Mega|Fly|Ride"] = 557.27}},
    ["rbxassetid://12187391973"] = {name = "Firefly", prices = {["default"] = 27.57, ["Fly"] = 32.82, ["Ride"] = 35.44, ["Fly|Ride"] = 39.38, ["Neon"] = 157.96, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 170.78, ["Mega|Ride"] = 823.9, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://3743647944"] = {name = "Parrot", prices = {["default"] = 7115.99, ["Fly"] = 10368.75, ["Ride"] = 6562.5, ["Fly|Ride"] = 5075.43, ["Neon|Ride"] = 14231.96, ["Neon|Fly|Ride"] = 9026.07, ["Mega|Fly|Ride"] = 32916.64}},
    ["rbxassetid://128454622445076"] = {name = "Dimension Drifter", prices = {["default"] = 4.64, ["Fly"] = 153.49, ["Ride"] = 32.03, ["Fly|Ride"] = 81.13, ["Neon"] = 54.45, ["Neon|Fly"] = 136.16, ["Neon|Ride"] = 85.31, ["Neon|Fly|Ride"] = 242.3, ["Mega"] = 308.02, ["Mega|Ride"] = 326.58, ["Mega|Fly|Ride"] = 424.91}},
    ["rbxassetid://15931761708"] = {name = "Desert Egg", prices = {["default"] = 22.2}},
    ["rbxassetid://17747001377"] = {name = "Majestic Pony", prices = {["default"] = 104.37, ["Ride"] = 141.75, ["Fly|Ride"] = 235.62, ["Neon"] = 508.81, ["Neon|Ride"] = 392.7, ["Neon|Fly|Ride"] = 393.74, ["Mega"] = 2231.25, ["Mega|Fly|Ride"] = 1907.9}},
    ["rbxassetid://94487786469241"] = {name = "Vanilla Penguin", prices = {["default"] = 49.88, ["Fly"] = 100.34, ["Ride"] = 84, ["Fly|Ride"] = 141.75, ["Neon"] = 244.39, ["Neon|Ride"] = 285, ["Neon|Fly|Ride"] = 320.21, ["Mega|Ride"] = 1077.44, ["Mega|Fly|Ride"] = 981.68}},
    ["rbxassetid://6498256211"] = {name = "Octopus", prices = {["default"] = 28.6, ["Fly"] = 70.88, ["Ride"] = 27.55, ["Fly|Ride"] = 64.13, ["Neon"] = 154.62, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 590.63, ["Mega|Fly|Ride"] = 587.89}},
    ["rbxassetid://110654583245787"] = {name = "Sea Turtle", prices = {["default"] = 3.34, ["Fly"] = 58.93, ["Ride"] = 24.57, ["Fly|Ride"] = 71.53, ["Neon"] = 15.75, ["Neon|Ride"] = 64.05, ["Neon|Fly|Ride"] = 115.5, ["Mega"] = 143.07, ["Mega|Fly"] = 918.75, ["Mega|Ride"] = 132.86, ["Mega|Fly|Ride"] = 250.69}},
    ["rbxassetid://8596147681"] = {name = "Squid", prices = {["default"] = 9.19, ["Ride"] = 23.09, ["Fly|Ride"] = 91.88, ["Neon"] = 63.88, ["Neon|Fly"] = 128.1, ["Neon|Ride"] = 78.96, ["Neon|Fly|Ride"] = 143.04, ["Mega|Ride"] = 395.79, ["Mega|Fly|Ride"] = 470.66}},
    ["rbxassetid://9226723356"] = {name = "Winged Horse", prices = {["default"] = 23.25, ["Fly"] = 24.94, ["Ride"] = 27.88, ["Fly|Ride"] = 39.38, ["Neon"] = 138.75, ["Neon|Fly"] = 212.63, ["Neon|Ride"] = 128.1, ["Neon|Fly|Ride"] = 130.01, ["Mega|Fly|Ride"] = 535.2}},
    ["rbxassetid://4733386633"] = {name = "Aussie Egg", prices = {["default"] = 257.25}},
    ["rbxassetid://121951206021245"] = {name = "Kiwi Kiwi", prices = {["default"] = 13.53, ["Ride"] = 149.44, ["Neon"] = 88.98, ["Neon|Fly|Ride"] = 711.93, ["Mega"] = 422.63, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 769.44}},
    ["rbxassetid://9602676771"] = {name = "Diamond Albatross", prices = {["default"] = 130.37, ["Fly"] = 127.02, ["Ride"] = 356.51, ["Fly|Ride"] = 132.37}},
    ["rbxassetid://79965389436178"] = {name = "Sushi Penguin", prices = {["default"] = 32.8, ["Ride"] = 65.63, ["Fly|Ride"] = 213.48, ["Neon"] = 228.43, ["Neon|Ride"] = 288.74, ["Neon|Fly|Ride"] = 315.67, ["Mega"] = 729.75, ["Mega|Ride"] = 894.69, ["Mega|Fly|Ride"] = 950.91}},
    ["rbxassetid://126930507653265"] = {name = "Grim Dragon", prices = {["default"] = 459.38, ["Fly"] = 616.05, ["Ride"] = 514.5, ["Fly|Ride"] = 525, ["Neon|Ride"] = 2100, ["Neon|Fly|Ride"] = 1509.38, ["Mega|Fly|Ride"] = 6820.02}},
    ["rbxassetid://87328715505907"] = {name = "Silverback Gorilla", prices = {["default"] = 179.81, ["Ride"] = 210, ["Fly|Ride"] = 276.94, ["Neon"] = 1050, ["Neon|Ride"] = 996.91, ["Neon|Fly|Ride"] = 923.01, ["Mega"] = 8253.84, ["Mega|Fly|Ride"] = 3841.99}},
    ["rbxassetid://12733311267"] = {name = "Fool Egg", prices = {["default"] = 74.49}},
    ["rbxassetid://139472202653768"] = {name = "Admin Abuse Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://8938702589"] = {name = "Hawk", prices = {["default"] = 6.07, ["Fly"] = 26.25, ["Ride"] = 20.29, ["Fly|Ride"] = 74.82, ["Neon"] = 100.34, ["Neon|Ride"] = 84.58, ["Neon|Fly|Ride"] = 93.19, ["Mega|Ride"] = 426.89, ["Mega|Fly|Ride"] = 426.89}},
    ["rbxassetid://8938703243"] = {name = "Fallow Deer", prices = {["default"] = 324.18, ["Fly"] = 461.14, ["Ride"] = 300.57, ["Fly|Ride"] = 392.44, ["Neon"] = 1216.79, ["Neon|Ride"] = 1157.69, ["Neon|Fly|Ride"] = 1031.89, ["Mega|Fly|Ride"] = 3822.47}},
    ["rbxassetid://4822753124"] = {name = "Diamond Egg", prices = {["default"] = 14.44}},
    ["rbxassetid://114823420678686"] = {name = "Dragonfruit Fox", prices = {["default"] = 61.69, ["Fly"] = 142.25, ["Ride"] = 95.48, ["Fly|Ride"] = 189, ["Neon"] = 328.13, ["Neon|Fly"] = 590.63, ["Neon|Ride"] = 354.38, ["Neon|Fly|Ride"] = 523.69, ["Mega"] = 1312.5, ["Mega|Ride"] = 1423.68, ["Mega|Fly|Ride"] = 1280.67}},
    ["rbxassetid://102844319137806"] = {name = "Pineapple Owl", prices = {["default"] = 154.61, ["Ride"] = 192.94, ["Fly|Ride"] = 408.19, ["Neon|Ride"] = 904.05, ["Neon|Fly|Ride"] = 783.45, ["Mega|Fly|Ride"] = 2988.21}},
    ["rbxassetid://82296650763619"] = {name = "Angus Bull", prices = {["default"] = 5.92, ["Fly"] = 62.27, ["Ride"] = 24.94, ["Fly|Ride"] = 105, ["Neon"] = 26.25, ["Neon|Ride"] = 154.62, ["Mega"] = 236.25, ["Mega|Ride"] = 212.81, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://12917347755"] = {name = "Sunrise Duckling", prices = {["default"] = 10.5, ["Fly"] = 46.16, ["Ride"] = 34.13, ["Fly|Ride"] = 78.75, ["Neon"] = 78.75, ["Neon|Ride"] = 68.39, ["Neon|Fly|Ride"] = 127.32}},
    ["rbxassetid://139217275750567"] = {name = "Winter Buck", prices = {["default"] = 12.53, ["Fly"] = 39.38, ["Ride"] = 31.5, ["Fly|Ride"] = 89.25, ["Neon"] = 57.75, ["Neon|Ride"] = 115.29, ["Neon|Fly|Ride"] = 170.78, ["Mega"] = 315, ["Mega|Ride"] = 276.87, ["Mega|Fly|Ride"] = 1017.19}},
    ["rbxassetid://114331718573822"] = {name = "Mochi Meow", prices = {["default"] = 3.92, ["Fly"] = 715.32, ["Ride"] = 40.65, ["Fly|Ride"] = 91.88, ["Neon"] = 18.31, ["Neon|Ride"] = 45.02, ["Neon|Fly|Ride"] = 129.94, ["Mega"] = 115.5, ["Mega|Ride"] = 154.6, ["Mega|Fly|Ride"] = 246.75}},
    ["rbxassetid://112560568221286"] = {name = "Strawberry Penguin", prices = {["default"] = 262.5, ["Fly"] = 421.62, ["Ride"] = 288.73, ["Fly|Ride"] = 288.75, ["Neon"] = 1844.38, ["Neon|Ride"] = 1601.25, ["Neon|Fly|Ride"] = 1707.77, ["Mega|Fly|Ride"] = 5460.93}},
    ["rbxassetid://116818749091454"] = {name = "Dango Penguins", prices = {["default"] = 68.33, ["Fly"] = 143.04, ["Ride"] = 89.25, ["Fly|Ride"] = 199.6, ["Neon"] = 367.49, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 366.19, ["Mega"] = 946.32, ["Mega|Ride"] = 1252.93, ["Mega|Fly|Ride"] = 1115.63}},
    ["rbxassetid://12480100169"] = {name = "Tree Kangaroo", prices = {["default"] = 78.53, ["Fly"] = 143.04, ["Ride"] = 57.66, ["Neon|Ride"] = 288.75, ["Neon|Fly|Ride"] = 356.51, ["Mega|Fly|Ride"] = 1378.29}},
    ["rbxassetid://75106733244906"] = {name = "Golden Hummingbird", prices = {["default"] = 13.47, ["Fly"] = 65.63, ["Ride"] = 58.22, ["Fly|Ride"] = 208.15, ["Neon"] = 528.35, ["Neon|Ride"] = 456.18, ["Mega|Fly|Ride"] = 691.69}},
    ["rbxassetid://76354526914534"] = {name = "Frostclaw", prices = {["default"] = 15.99, ["Ride"] = 34.13, ["Fly|Ride"] = 96.08, ["Neon"] = 85.4, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 311.06, ["Mega|Ride"] = 340.32, ["Mega|Fly|Ride"] = 425.83}},
    ["rbxassetid://121712578077668"] = {name = "Blue Whale", prices = {["default"] = 2.37, ["Fly"] = 25.62, ["Ride"] = 19.69, ["Neon"] = 13.53, ["Neon|Fly"] = 34.13, ["Neon|Ride"] = 32.03, ["Neon|Fly|Ride"] = 92.53, ["Mega"] = 146.01, ["Mega|Ride"] = 124.69, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://76035105070441"] = {name = "Fairy Bat Dragon", prices = {["default"] = 787.5, ["Fly"] = 922.91, ["Ride"] = 787.5, ["Fly|Ride"] = 774.38, ["Neon"] = 3230.6, ["Neon|Ride"] = 1968.75, ["Neon|Fly|Ride"] = 1933.32, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 5863.22}},
    ["rbxassetid://105346917979221"] = {name = "Aurora Fox", prices = {["default"] = 156.19, ["Fly"] = 308.03, ["Ride"] = 185.74, ["Fly|Ride"] = 170.63, ["Neon"] = 769.58, ["Neon|Ride"] = 710.87, ["Neon|Fly|Ride"] = 735, ["Mega"] = 10672.13, ["Mega|Ride"] = 5845.07, ["Mega|Fly|Ride"] = 2965.8}},
    ["rbxassetid://120475294381736"] = {name = "Glormy Hound", prices = {["default"] = 72.58, ["Fly"] = 100.34, ["Ride"] = 91.88, ["Fly|Ride"] = 143.04, ["Neon"] = 276.92, ["Neon|Ride"] = 296.63, ["Neon|Fly|Ride"] = 343.7, ["Mega|Ride"] = 1224.57, ["Mega|Fly|Ride"] = 1331.66}},
    ["rbxassetid://15570696642"] = {name = "Glacier Kitsune", prices = {["default"] = 138.91, ["Fly"] = 269.07, ["Ride"] = 136.5, ["Fly|Ride"] = 154.62, ["Neon"] = 853.9, ["Neon|Fly|Ride"] = 577.5, ["Mega"] = 5692.53, ["Mega|Fly|Ride"] = 2362.5}},
    ["rbxassetid://16548792521"] = {name = "Golden Hamster", prices = {["default"] = 18.38, ["Ride"] = 27.62, ["Fly|Ride"] = 71.53, ["Neon"] = 157.5, ["Neon|Ride"] = 133.66, ["Neon|Fly|Ride"] = 262.5, ["Mega|Ride"] = 711.84, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://12935498875"] = {name = "Field Mouse", prices = {["default"] = 239.29, ["Ride"] = 217.88, ["Fly|Ride"] = 426.96, ["Neon"] = 1044.94, ["Neon|Ride"] = 787.5, ["Neon|Fly|Ride"] = 853.13, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 3412.5}},
    ["rbxassetid://16548793509"] = {name = "Diamond Hamster", prices = {["default"] = 106.75, ["Ride"] = 393.75, ["Mega|Fly|Ride"] = 2134.43}},
    ["rbxassetid://78823655016197"] = {name = "Jekyll Hydra", prices = {["default"] = 1174.08, ["Fly"] = 1315.15, ["Ride"] = 971.25, ["Fly|Ride"] = 1049.99, ["Neon"] = 13125, ["Neon|Ride"] = 4269.38, ["Neon|Fly|Ride"] = 3923.3, ["Mega"] = 51226.22, ["Mega|Fly|Ride"] = 15093.75}},
    ["rbxassetid://96735424372947"] = {name = "Glormy Dolphin", prices = {["default"] = 9.09, ["Fly"] = 65.63, ["Ride"] = 26.25, ["Fly|Ride"] = 84.45, ["Neon"] = 57.51, ["Neon|Fly"] = 285, ["Neon|Ride"] = 49.88, ["Neon|Fly|Ride"] = 153.57, ["Mega"] = 234.94, ["Mega|Ride"] = 249.38, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://16898331554"] = {name = "Princess Capuchin Monkey", prices = {["default"] = 42, ["Fly"] = 143.04, ["Ride"] = 45.94, ["Fly|Ride"] = 177.65, ["Neon"] = 315, ["Neon|Ride"] = 237.57, ["Neon|Fly|Ride"] = 354.22, ["Mega|Fly|Ride"] = 1403.17}},
    ["rbxassetid://4315743450"] = {name = "Queen Bee", prices = {["default"] = 57.2, ["Fly"] = 69.57, ["Ride"] = 52.5, ["Fly|Ride"] = 65.63, ["Neon|Ride"] = 410.82, ["Neon|Fly|Ride"] = 328.13, ["Mega|Fly|Ride"] = 1195.69}},
    ["rbxassetid://5067924789"] = {name = "Monkey King", prices = {["default"] = 3828.57, ["Ride"] = 846.57, ["Fly|Ride"] = 855.75, ["Neon|Fly|Ride"] = 4666.43, ["Mega|Fly|Ride"] = 15750}},
    ["rbxassetid://10284283561"] = {name = "Black-Chested Pheasant", prices = {["default"] = 426.57, ["Ride"] = 563.57, ["Fly|Ride"] = 356.51, ["Neon|Ride"] = 1707.77, ["Neon|Fly|Ride"] = 1260}},
    ["rbxassetid://15504845135"] = {name = "Candy Hare", prices = {["default"] = 85.32, ["Ride"] = 125.83, ["Fly|Ride"] = 249.77, ["Neon"] = 533.69, ["Neon|Ride"] = 413.07, ["Neon|Fly|Ride"] = 608.01, ["Mega"] = 4268.86, ["Mega|Ride"] = 4268.86, ["Mega|Fly|Ride"] = 1984.37}},
    ["rbxassetid://11758575657"] = {name = "Lunar Moon Bear", prices = {["default"] = 4.29, ["Fly"] = 45.94, ["Ride"] = 23.49, ["Fly|Ride"] = 66.94, ["Neon"] = 110.25, ["Neon|Ride"] = 121.69, ["Neon|Fly|Ride"] = 101.07, ["Mega"] = 656.25, ["Mega|Ride"] = 336, ["Mega|Fly|Ride"] = 569.9}},
    ["rbxassetid://10318105392"] = {name = "Green Butterfly", prices = {["default"] = 48.57, ["Fly"] = 48.57, ["Ride"] = 55.49, ["Fly|Ride"] = 85.4, ["Neon"] = 210, ["Neon|Ride"] = 203.86, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 2077.69, ["Mega|Ride"] = 1077.44, ["Mega|Fly|Ride"] = 984.38}},
    ["rbxassetid://84813815094145"] = {name = "Mermicorn", prices = {["default"] = 1025.07, ["Ride"] = 1128.75, ["Fly|Ride"] = 1004.07, ["Neon"] = 4981.3, ["Neon|Ride"] = 3071.83, ["Neon|Fly|Ride"] = 2804.82, ["Mega|Fly|Ride"] = 14230.22}},
    ["rbxassetid://4507163112"] = {name = "Christmas Egg", prices = {["default"] = 813.75}},
    ["rbxassetid://14689005829"] = {name = "Blazing Lion", prices = {["default"] = 4593.75, ["Ride"] = 3084.38, ["Fly|Ride"] = 3435.44, ["Neon"] = 21346.85, ["Neon|Ride"] = 30591.1, ["Neon|Fly|Ride"] = 13125, ["Mega|Fly|Ride"] = 78262.98}},
    ["rbxassetid://123647431892215"] = {name = "Hero Gibbon", prices = {["default"] = 168.56, ["Fly"] = 210.67, ["Ride"] = 461.53, ["Fly|Ride"] = 367.5, ["Neon"] = 721.88, ["Neon|Ride"] = 1231.07, ["Neon|Fly|Ride"] = 721.88, ["Mega"] = 6403.28, ["Mega|Ride"] = 3414.04, ["Mega|Fly|Ride"] = 3534.49}},
    ["rbxassetid://106457467498193"] = {name = "Scorching Kaijunior", prices = {["default"] = 64.24, ["Fly"] = 143.04, ["Ride"] = 91.85, ["Fly|Ride"] = 105, ["Neon"] = 996.91, ["Neon|Ride"] = 569.98, ["Neon|Fly|Ride"] = 380.63, ["Mega|Fly|Ride"] = 2252.91}},
    ["rbxassetid://10926054030"] = {name = "Chimera", prices = {["default"] = 12.79, ["Fly"] = 36.3, ["Ride"] = 27.55, ["Fly|Ride"] = 70.46, ["Neon"] = 66.87, ["Neon|Ride"] = 100.34, ["Neon|Fly|Ride"] = 157.63, ["Mega"] = 469.46, ["Mega|Ride"] = 481.34, ["Mega|Fly|Ride"] = 583.77}},
    ["rbxassetid://9490242683"] = {name = "Golden King Penguin", prices = {["default"] = 17.1, ["Fly"] = 22.32, ["Ride"] = 21.36, ["Fly|Ride"] = 51.19, ["Neon"] = 84.34, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 304.6, ["Mega"] = 1312.5, ["Mega|Ride"] = 569.9, ["Mega|Fly|Ride"] = 733.19}},
    ["rbxassetid://17119623510"] = {name = "Mushroom Friend", prices = {["default"] = 13.13, ["Ride"] = 33.11, ["Fly|Ride"] = 72.19, ["Neon"] = 87.76, ["Neon|Ride"] = 99.23, ["Neon|Fly|Ride"] = 154.62, ["Mega|Ride"] = 959.44, ["Mega|Fly|Ride"] = 721.88}},
    ["rbxassetid://17174656536"] = {name = "Golden Tortoise Beetle", prices = {["default"] = 3.92, ["Fly"] = 39.38, ["Ride"] = 18.38, ["Fly|Ride"] = 65.62, ["Neon"] = 27.77, ["Neon|Fly"] = 154.62, ["Neon|Ride"] = 38.29, ["Neon|Fly|Ride"] = 112.88, ["Mega"] = 229.57, ["Mega|Fly|Ride"] = 330.74}},
    ["rbxassetid://84310117840681"] = {name = "Super Saru", prices = {["default"] = 28.84, ["Ride"] = 55.52, ["Fly|Ride"] = 215.78, ["Neon"] = 89.92, ["Neon|Ride"] = 100.07, ["Neon|Fly|Ride"] = 213.48, ["Mega"] = 551.25, ["Mega|Ride"] = 656.25, ["Mega|Fly|Ride"] = 533.61}},
    ["rbxassetid://77177643028234"] = {name = "Phantom Dragon", prices = {["default"] = 200.76, ["Fly"] = 233.63, ["Ride"] = 228.43, ["Fly|Ride"] = 336.93, ["Neon"] = 740.75, ["Neon|Fly"] = 616.88, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 628.68, ["Mega"] = 5010.58, ["Mega|Fly|Ride"] = 3086.4}},
    ["rbxassetid://6245080265"] = {name = "Metal Ox", prices = {["default"] = 2.39, ["Fly"] = 21, ["Ride"] = 15.74, ["Fly|Ride"] = 36.21, ["Neon"] = 17.33, ["Neon|Fly"] = 31.16, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 61.41, ["Mega"] = 203.85, ["Mega|Ride"] = 120.75, ["Mega|Fly|Ride"] = 235.87}},
    ["rbxassetid://3181728194"] = {name = "Unicorn", prices = {["default"] = 34.12, ["Fly"] = 81.13, ["Ride"] = 62.93, ["Fly|Ride"] = 99.75, ["Neon"] = 170.63, ["Neon|Fly"] = 461.51, ["Neon|Ride"] = 177.19, ["Neon|Fly|Ride"] = 261.19, ["Mega"] = 569.9, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 601.13}},
    ["rbxassetid://4708551322"] = {name = "Turtle", prices = {["default"] = 754.69, ["Ride"] = 774.38, ["Fly|Ride"] = 761.25, ["Neon|Fly|Ride"] = 1470, ["Mega|Fly|Ride"] = 4186.88}},
    ["rbxassetid://5721844281"] = {name = "T-Rex", prices = {["default"] = 31.14, ["Fly"] = 107.56, ["Ride"] = 35.44, ["Fly|Ride"] = 81.38, ["Neon|Fly"] = 461.51, ["Neon|Ride"] = 194.91, ["Neon|Fly|Ride"] = 196.81, ["Mega"] = 1575, ["Mega|Fly|Ride"] = 769.7}},
    ["rbxassetid://16127039676"] = {name = "Midnight Dragon", prices = {["default"] = 279.14, ["Ride"] = 223.11, ["Fly|Ride"] = 315, ["Neon|Ride"] = 984.38, ["Neon|Fly|Ride"] = 992.25, ["Mega|Fly|Ride"] = 3963.75}},
    ["rbxassetid://7734925172"] = {name = "Halloween White Ghost Dragon", prices = {["default"] = 106.32, ["Fly"] = 106.75, ["Ride"] = 92.97, ["Fly|Ride"] = 127.18, ["Neon"] = 639.19, ["Neon|Fly"] = 569.83, ["Neon|Ride"] = 616.88, ["Neon|Fly|Ride"] = 510.36, ["Mega|Fly|Ride"] = 2231.25}},
    ["rbxassetid://18508016126"] = {name = "Bush Elephant", prices = {["default"] = 603.75, ["Ride"] = 525, ["Fly|Ride"] = 616.88, ["Neon|Ride"] = 1993.81, ["Neon|Fly|Ride"] = 1837.5, ["Mega|Fly|Ride"] = 7952.48}},
    ["rbxassetid://78218981883168"] = {name = "Coconut Friend", prices = {["default"] = 18.41, ["Fly"] = 85.38, ["Ride"] = 38.07, ["Neon"] = 63, ["Neon|Fly"] = 185.74, ["Neon|Ride"] = 98.44, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 525, ["Mega|Ride"] = 461.43, ["Mega|Fly|Ride"] = 360.89}},
    ["rbxassetid://4184878050"] = {name = "Evil Unicorn", prices = {["default"] = 3150, ["Fly"] = 4127.43, ["Ride"] = 4068.75, ["Fly|Ride"] = 3215.63, ["Neon"] = 13844.96, ["Neon|Fly|Ride"] = 6729.19, ["Mega|Fly|Ride"] = 25058.25}},
    ["rbxassetid://103896000727935"] = {name = "Aestus", prices = {["default"] = 57.49, ["Fly"] = 114.22, ["Ride"] = 71.35, ["Fly|Ride"] = 91.87, ["Neon"] = 246.75, ["Neon|Ride"] = 285, ["Neon|Fly|Ride"] = 277.53, ["Mega|Fly|Ride"] = 1310.49}},
    ["rbxassetid://9922229151"] = {name = "Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 42.71, ["Ride"] = 21.36, ["Fly|Ride"] = 40.69, ["Neon"] = 14.44, ["Neon|Fly"] = 76.9, ["Neon|Ride"] = 31.5, ["Neon|Fly|Ride"] = 71.53, ["Mega"] = 170.61, ["Mega|Fly"] = 452.82, ["Mega|Ride"] = 140.86, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://82820245821381"] = {name = "Temple Friend", prices = {["default"] = 3.26, ["Ride"] = 17.07, ["Fly|Ride"] = 65.63, ["Neon"] = 17.07, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 143.04, ["Mega"] = 140.89, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://6404812861"] = {name = "Diamond Ladybug", prices = {["default"] = 49.88, ["Ride"] = 57.75, ["Fly|Ride"] = 125.96, ["Neon|Fly"] = 131.25, ["Neon|Fly|Ride"] = 393.75, ["Mega|Fly|Ride"] = 1155}},
    ["rbxassetid://107535752953647"] = {name = "Strawberry Tortle", prices = {["default"] = 756, ["Ride"] = 669.38, ["Fly|Ride"] = 655.99, ["Neon"] = 3098.51, ["Neon|Ride"] = 4933.27, ["Neon|Fly|Ride"] = 3559.6, ["Mega"] = 11812.5, ["Mega|Fly|Ride"] = 25613.12}},
    ["rbxassetid://95844539868957"] = {name = "Amethyst Penguin", prices = {["default"] = 3281.25, ["Ride"] = 3150, ["Fly|Ride"] = 3603.36}},
    ["rbxassetid://6240249282"] = {name = "Guardian Lion", prices = {["default"] = 15.75, ["Fly"] = 30.87, ["Ride"] = 25.39, ["Fly|Ride"] = 42.4, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 128.1, ["Mega"] = 2561.32, ["Mega|Ride"] = 2021.03, ["Mega|Fly|Ride"] = 538.16}},
    ["rbxassetid://11496077150"] = {name = "Ice Moth Dragon", prices = {["default"] = 11.79, ["Fly"] = 32.03, ["Ride"] = 31.5, ["Fly|Ride"] = 62.31, ["Neon"] = 77.32, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 135.14, ["Mega"] = 493.74, ["Mega|Ride"] = 523.72, ["Mega|Fly|Ride"] = 456.58}},
    ["rbxassetid://5862774166"] = {name = "Skele-Rex", prices = {["default"] = 32.82, ["Fly"] = 72.19, ["Ride"] = 39.38, ["Fly|Ride"] = 65.63, ["Neon"] = 711.93, ["Neon|Ride"] = 223.13, ["Neon|Fly|Ride"] = 223.13, ["Mega|Fly|Ride"] = 984.38}},
    ["rbxassetid://11773429123"] = {name = "Nessie", prices = {["default"] = 170.61, ["Ride"] = 194.88, ["Fly|Ride"] = 223.13, ["Neon|Ride"] = 836.07, ["Neon|Fly|Ride"] = 1036.88, ["Mega"] = 10672.13, ["Mega|Fly|Ride"] = 3281.25}},
    ["rbxassetid://121782270350526"] = {name = "Dark Choccybunny", prices = {["default"] = 3.93, ["Ride"] = 33.11, ["Neon"] = 17.05, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 32.82, ["Mega"] = 112.88, ["Mega|Fly"] = 656.24, ["Mega|Ride"] = 129.94, ["Mega|Fly|Ride"] = 314.35}},
    ["rbxassetid://129591977577854"] = {name = "Ballet Swan", prices = {["default"] = 141.99, ["Fly"] = 183.75, ["Ride"] = 168.92, ["Fly|Ride"] = 253.74, ["Neon"] = 569.89, ["Neon|Ride"] = 564.38, ["Neon|Fly|Ride"] = 577.5, ["Mega"] = 1991.43, ["Mega|Ride"] = 3126.95, ["Mega|Fly|Ride"] = 1923.13}},
    ["rbxassetid://9669227320"] = {name = "Zodiac Minion Chick", prices = {["default"] = 2.63, ["Fly"] = 25.29, ["Ride"] = 19.69, ["Fly|Ride"] = 48.57, ["Neon"] = 15.27, ["Neon|Ride"] = 32.17, ["Neon|Fly|Ride"] = 105.74, ["Mega"] = 284.95, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://13462536955"] = {name = "Caelum Cervi", prices = {["default"] = 156.19, ["Fly"] = 194.91, ["Ride"] = 197.4, ["Fly|Ride"] = 213.48, ["Neon"] = 1539.16, ["Neon|Fly|Ride"] = 1067.35, ["Mega"] = 10672.13, ["Mega|Fly|Ride"] = 5691.65}},
    ["rbxassetid://10137833794"] = {name = "Green-Chested Pheasant", prices = {["default"] = 11.82, ["Fly"] = 63.92, ["Ride"] = 26.25, ["Fly|Ride"] = 242.3, ["Neon"] = 85.4, ["Neon|Fly"] = 293.07, ["Neon|Ride"] = 98.21, ["Neon|Fly|Ride"] = 285, ["Mega|Ride"] = 632.16, ["Mega|Fly|Ride"] = 530.64}},
    ["rbxassetid://16994954002"] = {name = "Brachiosaurus", prices = {["default"] = 2.1, ["Ride"] = 23.12, ["Neon"] = 10.68, ["Neon|Fly"] = 123.22, ["Neon|Ride"] = 40.57, ["Neon|Fly|Ride"] = 111.01, ["Mega"] = 109.31, ["Mega|Fly"] = 426.89, ["Mega|Ride"] = 136.84, ["Mega|Fly|Ride"] = 205.06}},
    ["rbxassetid://121938982134212"] = {name = "Gecko Ducky", prices = {["default"] = 2.1, ["Ride"] = 42.71, ["Neon"] = 3.78, ["Mega"] = 18.38, ["Mega|Ride"] = 57.64}},
    ["rbxassetid://17649624018"] = {name = "Kid Goat", prices = {["default"] = 2.9, ["Fly"] = 64.32, ["Ride"] = 28.46, ["Fly|Ride"] = 101.07, ["Neon"] = 12.79, ["Neon|Ride"] = 107.34, ["Neon|Fly|Ride"] = 98.44, ["Mega"] = 59.94, ["Mega|Fly"] = 202911.3, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 204.75}},
    ["rbxassetid://4440867127"] = {name = "Chicken", prices = {["default"] = 78.75, ["Fly"] = 155.85, ["Ride"] = 102.38, ["Fly|Ride"] = 170.63, ["Neon"] = 236.22, ["Neon|Ride"] = 223.13, ["Neon|Fly|Ride"] = 329.42, ["Mega|Fly|Ride"] = 1048.69}},
    ["rbxassetid://5721844165"] = {name = "Tasmanian Tiger", prices = {["default"] = 2.1, ["Fly"] = 45.82, ["Ride"] = 24.57, ["Fly|Ride"] = 143.04, ["Neon"] = 6.03, ["Neon|Ride"] = 17.33, ["Neon|Fly|Ride"] = 54.22, ["Mega"] = 140.89, ["Mega|Ride"] = 120.62, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://14146063876"] = {name = "Cockroach", prices = {["default"] = 6.56, ["Neon"] = 58.74, ["Neon|Ride"] = 143.04, ["Mega"] = 296.89, ["Mega|Ride"] = 384.21, ["Mega|Fly|Ride"] = 426.89}},
    ["rbxassetid://135555287601448"] = {name = "Rubber Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Neon|Ride"] = 28.8, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 10.68, ["Mega|Fly"] = 114.18, ["Mega|Ride"] = 56.11}},
    ["rbxassetid://9664487060"] = {name = "Ant", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 8.56, ["Neon"] = 2.1, ["Neon|Ride"] = 13.11, ["Neon|Fly|Ride"] = 143.04, ["Mega"] = 10.66, ["Mega|Fly"] = 33.01, ["Mega|Ride"] = 15.74, ["Mega|Fly|Ride"] = 50.77}},
    ["rbxassetid://3293758505"] = {name = "Otter", prices = {["default"] = 2.1, ["Fly"] = 14.78, ["Ride"] = 13.13, ["Fly|Ride"] = 42.6, ["Neon"] = 2.63, ["Neon|Fly"] = 39.35, ["Neon|Ride"] = 19.5, ["Neon|Fly|Ride"] = 52.5, ["Mega|Fly"] = 70.88, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://79698905581979"] = {name = "Ms. Muffet", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 13.13, ["Mega|Ride"] = 136.61, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://13620861015"] = {name = "Flying Fish", prices = {["default"] = 2.1, ["Fly"] = 32.03, ["Ride"] = 26.46, ["Fly|Ride"] = 106.73, ["Neon"] = 3.94, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 30.97, ["Mega"] = 36.33, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 44.1, ["Mega|Fly|Ride"] = 103.69}},
    ["rbxassetid://100439668574210"] = {name = "Jiggly Jerboa", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Neon|Ride"] = 143.04, ["Mega"] = 15.48, ["Mega|Ride"] = 41.64}},
    ["rbxassetid://14815828879"] = {name = "Ghost", prices = {["default"] = 2.1, ["Fly"] = 33.47, ["Ride"] = 23.49, ["Fly|Ride"] = 53.22, ["Neon"] = 5.25, ["Neon|Fly"] = 28.88, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 66.2, ["Mega"] = 59.95, ["Mega|Fly"] = 128.07, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 114.72}},
    ["rbxassetid://140565380261180"] = {name = "Galapagos Sea Lion", prices = {["default"] = 2.1, ["Fly|Ride"] = 97.14, ["Neon"] = 2.1, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 308.06, ["Mega"] = 15.75, ["Mega|Ride"] = 54.45, ["Mega|Fly|Ride"] = 59.07}},
    ["rbxassetid://14146188240"] = {name = "Bluebottle Fly", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Fly|Ride"] = 283.92, ["Neon"] = 10.68, ["Mega"] = 118.13, ["Mega|Fly"] = 393.75, ["Mega|Ride"] = 170.78, ["Mega|Fly|Ride"] = 416.73}},
    ["rbxassetid://15930540035"] = {name = "Sandfish", prices = {["default"] = 6.57, ["Ride"] = 56.41, ["Neon"] = 26.25, ["Mega"] = 183.75}},
    ["rbxassetid://74774507671765"] = {name = "Island Tarsier", prices = {["default"] = 2.1, ["Ride"] = 21.36, ["Neon"] = 6.57, ["Neon|Fly"] = 53.38, ["Neon|Ride"] = 38.07, ["Mega"] = 23.49, ["Mega|Ride"] = 62.27, ["Mega|Fly|Ride"] = 196.87}},
    ["rbxassetid://9678196095"] = {name = "Mouse", prices = {["default"] = 2.1, ["Fly"] = 30, ["Ride"] = 15.74, ["Fly|Ride"] = 78.75, ["Neon"] = 2.1, ["Neon|Fly"] = 40.37, ["Neon|Ride"] = 13.86, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 10.06, ["Mega|Fly"] = 28.84, ["Mega|Ride"] = 19.69, ["Mega|Fly|Ride"] = 60.85}},
    ["rbxassetid://100695038890951"] = {name = "Basic Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13104111122"] = {name = "Piranha", prices = {["default"] = 6.57, ["Fly"] = 72.19, ["Ride"] = 217.88, ["Neon"] = 49.86, ["Neon|Ride"] = 57.66}},
    ["rbxassetid://110856597065248"] = {name = "Bakeneko", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 34.07, ["Fly|Ride"] = 78.73, ["Neon"] = 6.95, ["Neon|Ride"] = 426.96, ["Mega"] = 26.25, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 89.25}},
    ["rbxassetid://128979941112615"] = {name = "Dirty Ducky", prices = {["default"] = 6.45, ["Ride"] = 59.07, ["Neon"] = 10.5, ["Mega"] = 68.25, ["Mega|Ride"] = 233.63, ["Mega|Fly|Ride"] = 262.49}},
    ["rbxassetid://12479656052"] = {name = "Maleo Bird", prices = {["default"] = 2.1, ["Fly"] = 30.19, ["Ride"] = 20.25, ["Fly|Ride"] = 194.28, ["Neon"] = 17.4, ["Neon|Ride"] = 90.57, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 208.73, ["Mega|Ride"] = 71.52, ["Mega|Fly|Ride"] = 426.89}},
    ["rbxassetid://3200646599"] = {name = "Cat", prices = {["default"] = 2.1, ["Fly"] = 12.83, ["Ride"] = 27.2, ["Neon"] = 2.1, ["Neon|Fly"] = 21.36, ["Neon|Ride"] = 13.13, ["Neon|Fly|Ride"] = 40.69, ["Mega"] = 10.49, ["Mega|Fly"] = 22.92, ["Mega|Ride"] = 21.93, ["Mega|Fly|Ride"] = 63.92}},
    ["rbxassetid://12479810452"] = {name = "Bali Starling", prices = {["default"] = 2.63, ["Fly"] = 23.49, ["Ride"] = 27.57, ["Fly|Ride"] = 50.06, ["Neon"] = 17.07, ["Neon|Ride"] = 85.4, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 106.45, ["Mega|Ride"] = 70.88, ["Mega|Fly|Ride"] = 199.59}},
    ["rbxassetid://9982819219"] = {name = "Dugong", prices = {["default"] = 2.63, ["Fly|Ride"] = 154.62, ["Neon"] = 81.15, ["Neon|Ride"] = 58.09, ["Neon|Fly|Ride"] = 108.47, ["Mega"] = 273.68, ["Mega|Ride"] = 298.7, ["Mega|Fly|Ride"] = 702.85}},
    ["rbxassetid://3181727229"] = {name = "Buffalo", prices = {["default"] = 2.1, ["Fly"] = 45.91, ["Ride"] = 12.31, ["Neon"] = 2.1, ["Neon|Fly"] = 36.9, ["Neon|Ride"] = 19.67, ["Neon|Fly|Ride"] = 42, ["Mega"] = 27.76, ["Mega|Ride"] = 31.48, ["Mega|Fly|Ride"] = 101.14}},
    ["rbxassetid://99694153348188"] = {name = "Urchin", prices = {["default"] = 2.1, ["Ride"] = 31.49, ["Neon"] = 4.64, ["Neon|Ride"] = 65.63, ["Mega"] = 55.13, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 308.02}},
    ["rbxassetid://84089584046947"] = {name = "Blue Butterfly", prices = {["default"] = 2.1, ["Fly|Ride"] = 131.25, ["Neon"] = 3.93, ["Neon|Ride"] = 307.37, ["Neon|Fly|Ride"] = 310.37, ["Mega"] = 26.25, ["Mega|Ride"] = 52.01, ["Mega|Fly|Ride"] = 162.75}},
    ["rbxassetid://124485808787576"] = {name = "Tegu", prices = {["default"] = 2.1, ["Fly"] = 57.66, ["Ride"] = 20.25, ["Neon"] = 2.1, ["Neon|Fly"] = 40.69, ["Neon|Ride"] = 18.36, ["Neon|Fly|Ride"] = 3150, ["Mega"] = 12.5, ["Mega|Ride"] = 26.25, ["Mega|Fly|Ride"] = 143.03}},
    ["rbxassetid://8938703774"] = {name = "Bullfrog", prices = {["default"] = 2.1, ["Ride"] = 18.47, ["Fly|Ride"] = 59.07, ["Neon"] = 13.13, ["Neon|Ride"] = 23.08, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 108.93, ["Mega|Ride"] = 136.61, ["Mega|Fly|Ride"] = 145.15}},
    ["rbxassetid://102746202827395"] = {name = "Hopbop", prices = {["default"] = 2.1, ["Neon"] = 4.19, ["Neon|Ride"] = 41.54, ["Mega"] = 39.38, ["Mega|Ride"] = 90.57, ["Mega|Fly|Ride"] = 192.11}},
    ["rbxassetid://6498255997"] = {name = "Stingray", prices = {["default"] = 2.1, ["Fly"] = 16.02, ["Ride"] = 15.28, ["Fly|Ride"] = 39.38, ["Neon"] = 9.85, ["Neon|Fly"] = 71.55, ["Neon|Ride"] = 21.25, ["Neon|Fly|Ride"] = 38.07, ["Mega"] = 121.68, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://13104106555"] = {name = "Mosquito", prices = {["default"] = 3.39, ["Ride"] = 48.57, ["Neon|Fly"] = 57.75, ["Neon|Ride"] = 79.01, ["Mega"] = 184.58, ["Mega|Ride"] = 370.34, ["Mega|Fly|Ride"] = 1173.96}},
    ["rbxassetid://5721843483"] = {name = "Ground Sloth", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Fly|Ride"] = 711.93, ["Neon"] = 9.17, ["Neon|Fly"] = 143.04, ["Neon|Ride"] = 22.92, ["Neon|Fly|Ride"] = 61.69, ["Mega"] = 138.37, ["Mega|Ride"] = 146.72, ["Mega|Fly|Ride"] = 161.44}},
    ["rbxassetid://4506925908"] = {name = "Robin", prices = {["default"] = 3.93, ["Fly"] = 26.25, ["Ride"] = 21.53, ["Neon"] = 21, ["Neon|Fly"] = 31.49, ["Neon|Ride"] = 35.26, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 131.25, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 194.25}},
    ["rbxassetid://10382786163"] = {name = "Sado Mole", prices = {["default"] = 2.1, ["Ride"] = 65.56, ["Fly|Ride"] = 131.25, ["Neon"] = 39.37, ["Mega|Ride"] = 497.34}},
    ["rbxassetid://14471275373"] = {name = "Ash Zebra", prices = {["default"] = 105, ["Mega|Fly|Ride"] = 567}},
    ["rbxassetid://15923574361"] = {name = "Armadillo", prices = {["default"] = 3.82, ["Neon"] = 28.84, ["Neon|Ride"] = 131.25, ["Mega"] = 281.14, ["Mega|Ride"] = 283.74}},
    ["rbxassetid://15921927876"] = {name = "Coyote", prices = {["default"] = 7.64, ["Ride"] = 52.8, ["Neon"] = 68.25, ["Neon|Ride"] = 87.55, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 275.71, ["Mega|Ride"] = 353.69, ["Mega|Fly|Ride"] = 568.61}},
    ["rbxassetid://74353184935672"] = {name = "Sheepdog Ducky", prices = {["default"] = 2.1, ["Ride"] = 28.88, ["Neon"] = 3.23, ["Neon|Ride"] = 37.37, ["Mega"] = 17.07, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 284.95}},
    ["rbxassetid://4748889845"] = {name = "Easter 2020 Egg", prices = {["default"] = 52.5}},
    ["rbxassetid://4752655872"] = {name = "Chick", prices = {["default"] = 7.65, ["Fly"] = 72.19, ["Ride"] = 19.69, ["Fly|Ride"] = 47.25, ["Neon"] = 62.29, ["Neon|Fly"] = 73.5, ["Neon|Ride"] = 57.66, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 358.6, ["Mega|Ride"] = 275.63, ["Mega|Fly|Ride"] = 393.74}},
    ["rbxassetid://17174085645"] = {name = "Garden Snake", prices = {["default"] = 2.1, ["Fly"] = 70.81, ["Ride"] = 15.75, ["Fly|Ride"] = 46.17, ["Neon"] = 3.91, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 39.38, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 263.82}},
    ["rbxassetid://17661844380"] = {name = "Show Pony", prices = {["default"] = 2.1, ["Neon"] = 5.24, ["Neon|Ride"] = 24.15, ["Mega"] = 72.21, ["Mega|Ride"] = 53.23, ["Mega|Fly|Ride"] = 164.36}},
    ["rbxassetid://8077196440"] = {name = "Walrus", prices = {["default"] = 2.1, ["Fly"] = 45.94, ["Ride"] = 19.23, ["Neon"] = 8.54, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 71.53, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://13104118499"] = {name = "Liger", prices = {["default"] = 3.89, ["Fly"] = 65.63, ["Ride"] = 19.69, ["Neon"] = 40.69, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 257.92, ["Mega|Ride"] = 265.13, ["Mega|Fly|Ride"] = 390.48}},
    ["rbxassetid://120937667166493"] = {name = "Aye Aye", prices = {["default"] = 2.1, ["Ride"] = 31.16, ["Neon"] = 2.1, ["Neon|Ride"] = 33.11, ["Mega"] = 16.02, ["Mega|Fly"] = 118.13, ["Mega|Ride"] = 34.12, ["Mega|Fly|Ride"] = 132.56}},
    ["rbxassetid://3199974297"] = {name = "Cracked Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15348350458"] = {name = "Beluga Whale", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 18.38, ["Fly|Ride"] = 5250, ["Neon"] = 3.92, ["Neon|Fly"] = 40.57, ["Neon|Ride"] = 17.04, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 31.16, ["Mega|Fly"] = 138.75, ["Mega|Ride"] = 49.62, ["Mega|Fly|Ride"] = 109.81}},
    ["rbxassetid://7126719464"] = {name = "Wolpertinger", prices = {["default"] = 2.1, ["Ride"] = 14.44, ["Fly|Ride"] = 42, ["Neon"] = 6.57, ["Neon|Fly"] = 71.53, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 83.27, ["Mega"] = 65.63, ["Mega|Ride"] = 72.19}},
    ["rbxassetid://125112456358906"] = {name = "Frankenfeline", prices = {["default"] = 2.1, ["Fly"] = 95.82, ["Ride"] = 70.81, ["Neon"] = 2.1, ["Neon|Ride"] = 23.08, ["Neon|Fly|Ride"] = 81.38, ["Mega"] = 22.32, ["Mega|Ride"] = 36.75, ["Mega|Fly|Ride"] = 93.19}},
    ["rbxassetid://80556114592490"] = {name = "Japanese Snow Fairy", prices = {["default"] = 2.1, ["Neon"] = 3.94, ["Neon|Fly"] = 131.23, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 159817.38, ["Mega"] = 15.74, ["Mega|Fly"] = 105, ["Mega|Ride"] = 35.44, ["Mega|Fly|Ride"] = 123.44}},
    ["rbxassetid://124671555129102"] = {name = "Ratatoskr", prices = {["default"] = 2.1, ["Fly"] = 45.94, ["Ride"] = 17.1, ["Neon"] = 2.63, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 23.49, ["Neon|Fly|Ride"] = 60.38, ["Mega"] = 19.69, ["Mega|Ride"] = 36.75, ["Mega|Fly|Ride"] = 78.75}},
    ["rbxassetid://116184296449988"] = {name = "Pinkypillar", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 20.69, ["Mega|Ride"] = 91.88}},
    ["rbxassetid://74353532164157"] = {name = "Red Panda Ducky", prices = {["default"] = 3.51, ["Ride"] = 44.63, ["Neon"] = 3.82, ["Neon|Fly"] = 57.66, ["Neon|Ride"] = 77.32, ["Neon|Fly|Ride"] = 420, ["Mega"] = 19.67, ["Mega|Ride"] = 93.4}},
    ["rbxassetid://4708551264"] = {name = "Bandicoot", prices = {["default"] = 2.1, ["Fly"] = 17304.4, ["Ride"] = 14.44, ["Neon"] = 3.81, ["Neon|Ride"] = 17.05, ["Neon|Fly|Ride"] = 57.75, ["Mega"] = 39.38, ["Mega|Fly"] = 39.38, ["Mega|Ride"] = 43.31, ["Mega|Fly|Ride"] = 108.46}},
    ["rbxassetid://12480314681"] = {name = "Malaysian Tapir", prices = {["default"] = 9.92, ["Ride"] = 78.75, ["Neon"] = 97.53, ["Neon|Ride"] = 143.07, ["Mega"] = 391.13, ["Mega|Ride"] = 452.17, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://17482380743"] = {name = "Classic Teapot", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Fly|Ride"] = 196.88, ["Neon"] = 48.99, ["Mega"] = 284.95, ["Mega|Ride"] = 337.98, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://14146142724"] = {name = "Mongoose", prices = {["default"] = 2.1, ["Ride"] = 31.14, ["Fly|Ride"] = 422.03, ["Neon"] = 24.67, ["Neon|Ride"] = 192.13, ["Mega"] = 138.87, ["Mega|Ride"] = 247.61, ["Mega|Fly|Ride"] = 406.88}},
    ["rbxassetid://3181727351"] = {name = "Dog", prices = {["default"] = 2.1, ["Fly"] = 14.31, ["Ride"] = 14.44, ["Fly|Ride"] = 77.32, ["Neon"] = 2.1, ["Neon|Fly"] = 21.36, ["Neon|Ride"] = 15.74, ["Neon|Fly|Ride"] = 30.18, ["Mega"] = 10.5, ["Mega|Fly"] = 22.31, ["Mega|Ride"] = 17.28, ["Mega|Fly|Ride"] = 45.94}},
    ["rbxassetid://14267322852"] = {name = "Angelfish", prices = {["default"] = 6.57, ["Neon"] = 5.25, ["Neon|Fly"] = 143.04, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 78.75, ["Mega|Ride"] = 143.03}},
    ["rbxassetid://110130591707207"] = {name = "California Condor", prices = {["default"] = 2.1, ["Fly"] = 17.33, ["Ride"] = 31.49, ["Neon"] = 2.1, ["Neon|Fly"] = 31.16, ["Neon|Ride"] = 31.96, ["Neon|Fly|Ride"] = 78.91, ["Mega"] = 11.82, ["Mega|Ride"] = 45.77, ["Mega|Fly|Ride"] = 77.31}},
    ["rbxassetid://123567499475377"] = {name = "Forest Sprite", prices = {["default"] = 2.1, ["Ride"] = 55.52, ["Neon"] = 2.63, ["Neon|Fly"] = 42, ["Mega"] = 13.13, ["Mega|Ride"] = 115.27}},
    ["rbxassetid://8663441035"] = {name = "Lunar White Tiger", prices = {["default"] = 2.1, ["Ride"] = 15.91, ["Fly|Ride"] = 42.68, ["Neon"] = 9.19, ["Neon|Fly"] = 76.9, ["Neon|Ride"] = 25.66, ["Neon|Fly|Ride"] = 85.32, ["Mega"] = 106.76, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 215.78}},
    ["rbxassetid://16000498338"] = {name = "Groundhog", prices = {["default"] = 149.43, ["Fly"] = 285, ["Ride"] = 249.38, ["Fly|Ride"] = 246.57, ["Neon"] = 721.54, ["Neon|Fly|Ride"] = 923.01, ["Mega"] = 8537.71, ["Mega|Fly|Ride"] = 3209.11}},
    ["rbxassetid://73268582142443"] = {name = "Kelp Raider", prices = {["default"] = 2.63, ["Fly|Ride"] = 131.25, ["Neon"] = 10.5, ["Neon|Ride"] = 84.42, ["Mega"] = 91.88, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://16369178617"] = {name = "Ornate Horned Frog", prices = {["default"] = 4.9, ["Fly"] = 103.68, ["Ride"] = 39.38, ["Neon"] = 114.22, ["Neon|Ride"] = 710.87, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 236.91, ["Mega|Ride"] = 699.57, ["Mega|Fly|Ride"] = 461.43}},
    ["rbxassetid://6245080170"] = {name = "Lunar Ox", prices = {["default"] = 2.1, ["Fly"] = 22.32, ["Ride"] = 14.85, ["Fly|Ride"] = 35.44, ["Neon"] = 4.77, ["Neon|Fly"] = 43.32, ["Neon|Ride"] = 28.84, ["Neon|Fly|Ride"] = 56.44, ["Mega"] = 53.38, ["Mega|Ride"] = 76.13, ["Mega|Fly|Ride"] = 140.44}},
    ["rbxassetid://92652981666929"] = {name = "Starmite", prices = {["default"] = 2.1, ["Fly"] = 36.3, ["Ride"] = 26.25, ["Fly|Ride"] = 123.83, ["Neon"] = 9.24, ["Neon|Fly"] = 42.71, ["Neon|Ride"] = 103.52, ["Mega"] = 153.57, ["Mega|Ride"] = 184.49}},
    ["rbxassetid://9482496753"] = {name = "King Penguin", prices = {["default"] = 3.29, ["Fly"] = 22.31, ["Ride"] = 19.22, ["Fly|Ride"] = 36.01, ["Neon"] = 19.23, ["Neon|Ride"] = 30.01, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 144.38, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 249.75}},
    ["rbxassetid://10489161125"] = {name = "Tanuki", prices = {["default"] = 3.93, ["Ride"] = 25.64, ["Fly|Ride"] = 246.75, ["Neon"] = 62.99, ["Neon|Ride"] = 137.45, ["Neon|Fly|Ride"] = 634.02, ["Mega"] = 264.1, ["Mega|Ride"] = 347.22, ["Mega|Fly|Ride"] = 483.67}},
    ["rbxassetid://7126720060"] = {name = "Wyvern", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 15.74, ["Fly|Ride"] = 35.7, ["Neon"] = 42, ["Neon|Fly"] = 39.34, ["Neon|Ride"] = 25.99, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 233.63, ["Mega|Ride"] = 418.78, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://4506925800"] = {name = "Swan", prices = {["default"] = 72.19, ["Fly"] = 78.75, ["Ride"] = 75.13, ["Fly|Ride"] = 135.76, ["Neon"] = 307.42, ["Neon|Fly"] = 394.42, ["Neon|Ride"] = 363.57, ["Neon|Fly|Ride"] = 357, ["Mega|Fly|Ride"] = 1318.28}},
    ["rbxassetid://13621428133"] = {name = "Tortuga de la Isla", prices = {["default"] = 213.48, ["Fly"] = 320.21, ["Ride"] = 196.88, ["Fly|Ride"] = 267.68, ["Neon|Ride"] = 989.63, ["Neon|Fly|Ride"] = 912.59, ["Mega"] = 10672.13, ["Mega|Fly|Ride"] = 5060.74}},
    ["rbxassetid://6684832189"] = {name = "Lamb", prices = {["default"] = 45.94, ["Fly"] = 84, ["Ride"] = 78.93, ["Fly|Ride"] = 103.69, ["Neon|Ride"] = 301.88, ["Neon|Fly|Ride"] = 328.13, ["Mega|Fly|Ride"] = 1115.63}},
    ["rbxassetid://122365328950491"] = {name = "Blossom Snake", prices = {["default"] = 5.25, ["Ride"] = 24.94, ["Fly|Ride"] = 153.51, ["Neon"] = 15.75, ["Neon|Fly"] = 46.16, ["Neon|Ride"] = 84.34, ["Mega"] = 130.19, ["Mega|Ride"] = 124.69, ["Mega|Fly|Ride"] = 352.42}},
    ["rbxassetid://14360919997"] = {name = "Toasty Red Panda", prices = {["default"] = 5.25, ["Ride"] = 42.71, ["Fly|Ride"] = 78.75, ["Neon"] = 48.82, ["Neon|Ride"] = 291.38, ["Neon|Fly|Ride"] = 185.74, ["Mega"] = 273, ["Mega|Ride"] = 309.96, ["Mega|Fly|Ride"] = 362.25}},
    ["rbxassetid://3181727278"] = {name = "Rabbit", prices = {["default"] = 2.1, ["Fly"] = 31.49, ["Ride"] = 17.07, ["Fly|Ride"] = 128.1, ["Neon"] = 3.94, ["Neon|Ride"] = 23.04, ["Neon|Fly|Ride"] = 55.52, ["Mega"] = 33.47, ["Mega|Fly"] = 91.88, ["Mega|Fly|Ride"] = 141.75}},
    ["rbxassetid://14782579567"] = {name = "Nightmare Owl", prices = {["default"] = 3.93, ["Fly"] = 28.84, ["Ride"] = 27.57, ["Fly|Ride"] = 308.07, ["Neon"] = 59.06, ["Neon|Ride"] = 89.18, ["Neon|Fly|Ride"] = 138.37, ["Mega"] = 271.09, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 268.78}},
    ["rbxassetid://6498256342"] = {name = "Narwhal", prices = {["default"] = 2.1, ["Fly"] = 28.84, ["Ride"] = 15.73, ["Fly|Ride"] = 39.64, ["Neon"] = 11.82, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 109.95, ["Mega"] = 124.69, ["Mega|Ride"] = 145.15, ["Mega|Fly|Ride"] = 177.17}},
    ["rbxassetid://9227407648"] = {name = "Ibex", prices = {["default"] = 3.94, ["Ride"] = 28.88, ["Fly|Ride"] = 328.13, ["Neon"] = 26.25, ["Neon|Ride"] = 92.31, ["Mega"] = 128.07, ["Mega|Ride"] = 215.73}},
    ["rbxassetid://16440727263"] = {name = "Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 27.69, ["Ride"] = 15.74, ["Neon"] = 2.1, ["Neon|Fly"] = 62.31, ["Neon|Ride"] = 16.96, ["Neon|Fly|Ride"] = 71.53, ["Mega"] = 10.5, ["Mega|Ride"] = 26.25, ["Mega|Fly|Ride"] = 81.03}},
    ["rbxassetid://10318106327"] = {name = "Yellow Butterfly", prices = {["default"] = 3.56, ["Fly"] = 56.44, ["Ride"] = 23.09, ["Fly|Ride"] = 50.18, ["Neon"] = 12.74, ["Neon|Fly"] = 106.75, ["Neon|Ride"] = 28.84, ["Neon|Fly|Ride"] = 55.12, ["Mega"] = 103.69, ["Mega|Ride"] = 104.13, ["Mega|Fly|Ride"] = 156.19}},
    ["rbxassetid://13894169749"] = {name = "Black Kite", prices = {["default"] = 2.1, ["Fly"] = 128.1, ["Ride"] = 21.36, ["Fly|Ride"] = 53.09, ["Neon"] = 27.69, ["Neon|Fly"] = 69.23, ["Neon|Ride"] = 42.71, ["Neon|Fly|Ride"] = 569.98, ["Mega"] = 108.46, ["Mega|Fly|Ride"] = 271.69}},
    ["rbxassetid://4506925595"] = {name = "Polar Bear", prices = {["default"] = 98.43, ["Fly"] = 142.7, ["Ride"] = 138.77, ["Fly|Ride"] = 165.38, ["Neon"] = 399, ["Neon|Fly"] = 526.32, ["Neon|Ride"] = 432.87, ["Neon|Fly|Ride"] = 450.19, ["Mega|Fly|Ride"] = 1890}},
    ["rbxassetid://14639006189"] = {name = "Canada Goose", prices = {["default"] = 6.3, ["Ride"] = 49.63, ["Neon"] = 40.51, ["Neon|Ride"] = 100.34, ["Neon|Fly|Ride"] = 899.79, ["Mega"] = 282.19, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 427.41}},
    ["rbxassetid://5721844402"] = {name = "Triceratops", prices = {["default"] = 2.63, ["Fly"] = 19.69, ["Ride"] = 17.11, ["Fly|Ride"] = 64.05, ["Neon"] = 25.57, ["Neon|Fly"] = 154.62, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 249.9, ["Mega|Ride"] = 245.47, ["Mega|Fly|Ride"] = 408.19}},
    ["rbxassetid://83805820117149"] = {name = "Golden Jaguar", prices = {["default"] = 17.33, ["Ride"] = 84, ["Fly|Ride"] = 154.51, ["Neon"] = 62.31, ["Neon|Ride"] = 65.61, ["Neon|Fly|Ride"] = 178.84, ["Mega"] = 426.89, ["Mega|Ride"] = 424.6, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://13936754497"] = {name = "Pinocchio", prices = {["default"] = 3.67}},
    ["rbxassetid://17059776562"] = {name = "Ankylosaurus", prices = {["default"] = 4.29, ["Ride"] = 40.57, ["Fly|Ride"] = 213.48, ["Neon"] = 20.25, ["Neon|Fly|Ride"] = 426.96, ["Mega"] = 139.47, ["Mega|Ride"] = 426.89, ["Mega|Fly|Ride"] = 492.85}},
    ["rbxassetid://3181727813"] = {name = "Horse", prices = {["default"] = 39.24, ["Fly"] = 31.49, ["Ride"] = 30.54, ["Fly|Ride"] = 50.76, ["Neon|Fly"] = 101818.18, ["Neon|Ride"] = 142.95, ["Neon|Fly|Ride"] = 187.11, ["Mega"] = 2134.43, ["Mega|Fly|Ride"] = 524.99}},
    ["rbxassetid://101098195340953"] = {name = "Mexican Wolf", prices = {["default"] = 2.1, ["Ride"] = 42.71, ["Neon"] = 2.63, ["Neon|Ride"] = 38.33, ["Neon|Fly|Ride"] = 215.77, ["Mega"] = 20.77, ["Mega|Fly"] = 154.6, ["Mega|Ride"] = 65.01, ["Mega|Fly|Ride"] = 170.78}},
    ["rbxassetid://13894408663"] = {name = "Seagull", prices = {["default"] = 3.93, ["Ride"] = 28.84, ["Neon"] = 69.23, ["Neon|Fly|Ride"] = 191.94, ["Mega"] = 157.5, ["Mega|Fly"] = 385.3, ["Mega|Fly|Ride"] = 256.14}},
    ["rbxassetid://6998403532"] = {name = "Sasquatch", prices = {["default"] = 2.1, ["Fly"] = 28.84, ["Ride"] = 17.33, ["Fly|Ride"] = 106.62, ["Neon"] = 15.8, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 31.5, ["Neon|Fly|Ride"] = 89.25, ["Mega"] = 104.77, ["Mega|Ride"] = 126, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://108348392849720"] = {name = "Water Opossum", prices = {["default"] = 2.1, ["Ride"] = 65.63, ["Fly|Ride"] = 127.02, ["Neon"] = 2.1, ["Neon|Ride"] = 24.57, ["Mega"] = 26.25, ["Mega|Ride"] = 62.93, ["Mega|Fly|Ride"] = 232.32}},
    ["rbxassetid://11758575705"] = {name = "Moon Rabbit", prices = {["default"] = 17.07, ["Fly"] = 154.61, ["Ride"] = 143, ["Neon"] = 184.94, ["Neon|Ride"] = 228.43, ["Neon|Fly|Ride"] = 360.94, ["Mega"] = 711.84, ["Mega|Ride"] = 711.84, ["Mega|Fly|Ride"] = 771.75}},
    ["rbxassetid://15922874831"] = {name = "Roadrunner", prices = {["default"] = 3.82, ["Ride"] = 25.47, ["Fly|Ride"] = 170.63, ["Neon"] = 10.66, ["Mega"] = 190.11, ["Mega|Ride"] = 263.44, ["Mega|Fly|Ride"] = 356.46}},
    ["rbxassetid://6060988175"] = {name = "Snowman", prices = {["default"] = 5.08, ["Fly"] = 92.11, ["Ride"] = 30.19, ["Fly|Ride"] = 34.13, ["Neon"] = 19.69, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 40.66, ["Neon|Fly|Ride"] = 70.88, ["Mega"] = 223.13, ["Mega|Ride"] = 266.58, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://12720029414"] = {name = "Wood Pigeon", prices = {["default"] = 43.32, ["Fly"] = 433.13, ["Ride"] = 105, ["Neon"] = 406.88, ["Mega|Ride"] = 1753.5, ["Mega|Fly|Ride"] = 1836.19}},
    ["rbxassetid://136340738568203"] = {name = "Mr Whiskerpips", prices = {["default"] = 11.75, ["Ride"] = 32.82, ["Fly|Ride"] = 89.18, ["Neon"] = 70.88, ["Neon|Ride"] = 54.24, ["Neon|Fly|Ride"] = 603.75, ["Mega"] = 305.23, ["Mega|Ride"] = 326.82, ["Mega|Fly|Ride"] = 310.28}},
    ["rbxassetid://127204329704553"] = {name = "German Shepherd", prices = {["default"] = 62.99, ["Ride"] = 92.53, ["Fly|Ride"] = 215.78, ["Neon"] = 221.03, ["Neon|Ride"] = 275.63, ["Neon|Fly|Ride"] = 341.25, ["Mega"] = 1999.12, ["Mega|Ride"] = 1230.85, ["Mega|Fly|Ride"] = 813.75}},
    ["rbxassetid://99868640713300"] = {name = "Puptune", prices = {["default"] = 24.28, ["Ride"] = 46.15, ["Fly|Ride"] = 170.42, ["Neon"] = 78.75, ["Neon|Fly"] = 249.38, ["Neon|Ride"] = 89.25, ["Neon|Fly|Ride"] = 261.24, ["Mega"] = 314.99, ["Mega|Ride"] = 300.57, ["Mega|Fly|Ride"] = 448.23}},
    ["rbxassetid://9993276067"] = {name = "2022 Uplift Butterfly", prices = {["default"] = 10.37, ["Fly"] = 38.99, ["Ride"] = 105, ["Fly|Ride"] = 105, ["Neon"] = 23.63, ["Neon|Ride"] = 213.48, ["Neon|Fly|Ride"] = 213.48, ["Mega|Ride"] = 1067.22, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://136574776317301"] = {name = "Sweetheart Rat", prices = {["default"] = 15.75, ["Ride"] = 65.02, ["Fly|Ride"] = 59.07, ["Neon"] = 59.99, ["Neon|Ride"] = 101.07, ["Neon|Fly|Ride"] = 524.92, ["Mega"] = 289.31, ["Mega|Ride"] = 258.56, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://17649489402"] = {name = "Cow Calf", prices = {["default"] = 7.49, ["Ride"] = 39.24, ["Neon"] = 42.71, ["Neon|Ride"] = 100.31, ["Neon|Fly|Ride"] = 213.39, ["Mega"] = 229.69, ["Mega|Ride"] = 256.14, ["Mega|Fly|Ride"] = 369.28}},
    ["rbxassetid://77869404304609"] = {name = "Budgie Witch", prices = {["default"] = 2.1, ["Fly"] = 5408.23, ["Ride"] = 39.38, ["Fly|Ride"] = 65.63, ["Neon"] = 2.1, ["Neon|Ride"] = 32.82, ["Mega"] = 14.44, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 711.84}},
    ["rbxassetid://111676861947081"] = {name = "The Black Dog", prices = {["default"] = 3.82, ["Ride"] = 23.05, ["Neon"] = 8.58, ["Neon|Ride"] = 59.64, ["Mega"] = 85.39, ["Mega|Ride"] = 267.88, ["Mega|Fly|Ride"] = 308.02}},
    ["rbxassetid://13104122472"] = {name = "Borhyaena Gigantica", prices = {["default"] = 3.94, ["Neon"] = 23.63, ["Neon|Ride"] = 295.32, ["Neon|Fly|Ride"] = 199.61, ["Mega"] = 213.46, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://105232492496005"] = {name = "Firefighter Gibbon", prices = {["default"] = 3.93, ["Ride"] = 143.04, ["Neon"] = 18.38, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 94.5, ["Mega|Ride"] = 154.6, ["Mega|Fly|Ride"] = 284.95}},
    ["rbxassetid://3409443514"] = {name = "Elephant", prices = {["default"] = 583.3, ["Ride"] = 551.25, ["Fly|Ride"] = 577.49, ["Neon|Ride"] = 1950.05, ["Neon|Fly|Ride"] = 1443.75, ["Mega|Fly|Ride"] = 5249.99}},
    ["rbxassetid://10137833682"] = {name = "Brown-Chested Pheasant", prices = {["default"] = 3.93, ["Fly"] = 57.22, ["Ride"] = 21, ["Fly|Ride"] = 71.55, ["Neon"] = 30.98, ["Neon|Ride"] = 85.4, ["Mega"] = 108.46, ["Mega|Ride"] = 426.02, ["Mega|Fly|Ride"] = 325.5}},
    ["rbxassetid://12490691849"] = {name = "Gecko", prices = {["default"] = 4.64, ["Fly"] = 70.88, ["Fly|Ride"] = 132.37, ["Neon"] = 52.5, ["Neon|Fly"] = 315, ["Neon|Ride"] = 80.91, ["Mega"] = 284.31, ["Mega|Ride"] = 221.03, ["Mega|Fly|Ride"] = 327.88}},
    ["rbxassetid://9913459163"] = {name = "Trapdoor Snail", prices = {["default"] = 8.56, ["Ride"] = 23.23, ["Fly|Ride"] = 320.21, ["Neon"] = 18.54, ["Mega"] = 416.73, ["Mega|Ride"] = 354.38, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://124413732651376"] = {name = "Gumball Caterpillar", prices = {["default"] = 2.1, ["Fly"] = 32.03, ["Ride"] = 17.07, ["Fly|Ride"] = 74.82, ["Neon"] = 6.4, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 104.99, ["Mega"] = 62.99, ["Mega|Ride"] = 94.54, ["Mega|Fly|Ride"] = 198.83}},
    ["rbxassetid://96107383056013"] = {name = "Gummy Guana", prices = {["default"] = 2.1, ["Ride"] = 19.15, ["Neon"] = 2.1, ["Neon|Ride"] = 40.57, ["Neon|Fly|Ride"] = 70.88, ["Mega"] = 16.02, ["Mega|Ride"] = 50.77, ["Mega|Fly|Ride"] = 155.82}},
    ["rbxassetid://3261465951"] = {name = "Blue Egg", prices = {["default"] = 1562.58}},
    ["rbxassetid://11245006051"] = {name = "Therapy Dog", prices = {["default"] = 7.76, ["Neon"] = 52.5, ["Neon|Ride"] = 53.69, ["Neon|Fly|Ride"] = 144.38, ["Mega"] = 256.14, ["Mega|Ride"] = 853.78, ["Mega|Fly|Ride"] = 461.43}},
    ["rbxassetid://76323474173289"] = {name = "Kelp Crewmate", prices = {["default"] = 2.1, ["Neon"] = 7.22, ["Neon|Ride"] = 45.94, ["Mega"] = 36.75, ["Mega|Ride"] = 85.32, ["Mega|Fly|Ride"] = 360.29}},
    ["rbxassetid://14978701264"] = {name = "Scarecrow Horse", prices = {["default"] = 2.1, ["Fly"] = 42.71, ["Ride"] = 23.63, ["Fly|Ride"] = 426.96, ["Neon"] = 9.19, ["Neon|Fly"] = 42, ["Neon|Ride"] = 28.84, ["Neon|Fly|Ride"] = 73.5, ["Mega"] = 118.17, ["Mega|Ride"] = 140.44, ["Mega|Fly|Ride"] = 207.06}},
    ["rbxassetid://3409443801"] = {name = "Lion", prices = {["default"] = 462, ["Fly"] = 508.76, ["Ride"] = 446.25, ["Fly|Ride"] = 511.88, ["Neon|Ride"] = 1571.07, ["Neon|Fly|Ride"] = 1246.88, ["Mega|Fly|Ride"] = 7242.13}},
    ["rbxassetid://13979014954"] = {name = "Fossa", prices = {["default"] = 9.19, ["Fly"] = 196.88, ["Ride"] = 84.62, ["Neon|Ride"] = 130.19, ["Mega"] = 211.87, ["Mega|Ride"] = 170.63, ["Mega|Fly|Ride"] = 482.2}},
    ["rbxassetid://137886461285917"] = {name = "Angus Cow", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 97.13, ["Mega"] = 28.28, ["Mega|Fly"] = 189, ["Mega|Ride"] = 88.59, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://128343324254978"] = {name = "Blue Cat", prices = {["default"] = 2.1, ["Ride"] = 28.84, ["Neon"] = 2.63, ["Neon|Ride"] = 66.14, ["Mega"] = 18.38, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 313.68}},
    ["rbxassetid://79274485636628"] = {name = "Indian Flying Fox", prices = {["default"] = 7.88, ["Fly"] = 61.92, ["Ride"] = 39.38, ["Fly|Ride"] = 105, ["Neon"] = 57.66, ["Neon|Ride"] = 111.01, ["Neon|Fly|Ride"] = 156.71, ["Mega"] = 311.73, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 278.87}},
    ["rbxassetid://96039704958671"] = {name = "Singularity Pisces", prices = {["default"] = 9.09, ["Neon"] = 61.69, ["Neon|Fly|Ride"] = 853.9, ["Mega"] = 236.25, ["Mega|Ride"] = 922.85, ["Mega|Fly|Ride"] = 1024.42}},
    ["rbxassetid://12489494348"] = {name = "Komodo Dragon", prices = {["default"] = 2.63, ["Neon"] = 106.45, ["Mega"] = 582.75, ["Mega|Fly|Ride"] = 922.85}},
    ["rbxassetid://14360919129"] = {name = "Flaming Zebra", prices = {["default"] = 18.47, ["Ride"] = 65.63, ["Fly|Ride"] = 196.88, ["Neon"] = 110.25, ["Neon|Ride"] = 92.12, ["Neon|Fly|Ride"] = 769.56, ["Mega"] = 569.9, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 639.19}},
    ["rbxassetid://108242367048842"] = {name = "Honey Badger", prices = {["default"] = 343.74, ["Ride"] = 291.38, ["Fly|Ride"] = 477.6, ["Neon"] = 1722.7, ["Neon|Ride"] = 1567.52, ["Neon|Fly|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 3675}},
    ["rbxassetid://11119262646"] = {name = "Evil Chickatrice", prices = {["default"] = 3.29, ["Fly"] = 39.35, ["Ride"] = 42, ["Fly|Ride"] = 236.25, ["Neon"] = 57.7, ["Neon|Ride"] = 94.5, ["Neon|Fly|Ride"] = 185.74, ["Mega|Ride"] = 209.98, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://120631772928905"] = {name = "Subzero Scorpion", prices = {["default"] = 4.86, ["Ride"] = 28.88, ["Neon|Ride"] = 196.88, ["Mega"] = 1280.67, ["Mega|Fly|Ride"] = 840}},
    ["rbxassetid://70394243440806"] = {name = "Ghostly Cat", prices = {["default"] = 7.87, ["Ride"] = 39.38, ["Fly|Ride"] = 285, ["Neon"] = 25.99, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 426.96, ["Mega"] = 166.66, ["Mega|Ride"] = 175.89, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://108186720416551"] = {name = "Storm Condor", prices = {["default"] = 2.1, ["Ride"] = 31.5, ["Fly|Ride"] = 71.53, ["Neon"] = 6.29, ["Neon|Fly"] = 47.25, ["Neon|Ride"] = 30.19, ["Mega"] = 32.82, ["Mega|Fly"] = 100.33, ["Mega|Ride"] = 101.07, ["Mega|Fly|Ride"] = 308.02}},
    ["rbxassetid://11181152874"] = {name = "Mule", prices = {["default"] = 51.19, ["Ride"] = 57.47, ["Neon"] = 308.07, ["Neon|Ride"] = 221.82, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 2493.75, ["Mega|Ride"] = 1077.44, ["Mega|Fly|Ride"] = 891.62}},
    ["rbxassetid://94781392732758"] = {name = "Onza", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Fly|Ride"] = 230.77, ["Neon"] = 8.07, ["Neon|Fly"] = 185.74, ["Neon|Ride"] = 36.93, ["Neon|Fly|Ride"] = 113.14, ["Mega"] = 52.5, ["Mega|Ride"] = 73.5, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://102763887893057"] = {name = "Cherub Chipmunk", prices = {["default"] = 2.1, ["Ride"] = 26.23, ["Neon"] = 3.93, ["Neon|Ride"] = 61.69, ["Neon|Fly|Ride"] = 143.04, ["Mega"] = 30.19, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 145.17}},
    ["rbxassetid://104845330408668"] = {name = "Icy Porcupine", prices = {["default"] = 2.1, ["Fly"] = 1519.88, ["Ride"] = 46.16, ["Fly|Ride"] = 262.5, ["Neon"] = 10.5, ["Neon|Ride"] = 26.24, ["Neon|Fly|Ride"] = 472.5, ["Mega"] = 72.19, ["Mega|Ride"] = 194.25, ["Mega|Fly|Ride"] = 323.37}},
    ["rbxassetid://12597275903"] = {name = "White Sand Dollar", prices = {["default"] = 59.07, ["Ride"] = 85.4, ["Fly|Ride"] = 149.44, ["Neon"] = 213.47, ["Neon|Fly"] = 426.96, ["Neon|Ride"] = 426.96, ["Neon|Fly|Ride"] = 652.98, ["Mega|Fly|Ride"] = 819}},
    ["rbxassetid://9901393350"] = {name = "Irish Water Spaniel", prices = {["default"] = 272.82, ["Ride"] = 296.75, ["Fly|Ride"] = 379.32, ["Neon|Ride"] = 1089.38, ["Neon|Fly|Ride"] = 1124.99, ["Mega"] = 12806.56, ["Mega|Fly|Ride"] = 6767.92}},
    ["rbxassetid://128640048014369"] = {name = "River Otter", prices = {["default"] = 4.29, ["Neon"] = 15.75, ["Mega"] = 78.75, ["Mega|Ride"] = 142.93, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://138984599254588"] = {name = "Tree Sasquatch", prices = {["default"] = 2.63, ["Ride"] = 78.75, ["Neon"] = 6.19, ["Neon|Ride"] = 115.39, ["Mega"] = 65.63, ["Mega|Ride"] = 99.73, ["Mega|Fly|Ride"] = 274.32}},
    ["rbxassetid://15870220155"] = {name = "Vulture", prices = {["default"] = 2.77, ["Ride"] = 53.82, ["Fly|Ride"] = 52.5, ["Neon"] = 45.94, ["Mega"] = 288.1, ["Mega|Ride"] = 341.25, ["Mega|Fly|Ride"] = 308.02}},
    ["rbxassetid://7734902490"] = {name = "Halloween Black Mummy Cat", prices = {["default"] = 2.1, ["Ride"] = 30.19, ["Fly|Ride"] = 39.38, ["Neon"] = 6.57, ["Neon|Ride"] = 25.61, ["Neon|Fly|Ride"] = 71.54, ["Mega"] = 45.94, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 141.18}},
    ["rbxassetid://116677376014234"] = {name = "Sunflower Friend", prices = {["default"] = 2.1, ["Ride"] = 162.25, ["Neon"] = 8.54, ["Mega"] = 42.71, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://13186022212"] = {name = "Grinmoire", prices = {["default"] = 2.1, ["Fly"] = 57.33, ["Ride"] = 19.48, ["Fly|Ride"] = 26.25, ["Neon"] = 3.41, ["Neon|Ride"] = 28.87, ["Neon|Fly|Ride"] = 129.94, ["Mega"] = 26.25, ["Mega|Ride"] = 95.82, ["Mega|Fly|Ride"] = 174.57}},
    ["rbxassetid://11119263014"] = {name = "Chickatrice", prices = {["default"] = 2.63, ["Fly"] = 39.37, ["Ride"] = 18.36, ["Fly|Ride"] = 49.88, ["Neon"] = 24.67, ["Neon|Fly"] = 28.84, ["Neon|Ride"] = 28.84, ["Neon|Fly|Ride"] = 94.49, ["Mega"] = 113.96, ["Mega|Ride"] = 149.43, ["Mega|Fly|Ride"] = 157.61}},
    ["rbxassetid://13104110160"] = {name = "Blue Ringed Octopus", prices = {["default"] = 45.94, ["Fly"] = 70.88, ["Ride"] = 39.38, ["Fly|Ride"] = 157.5, ["Neon"] = 135.56, ["Neon|Ride"] = 230.76, ["Mega"] = 456.62, ["Mega|Ride"] = 404.25, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://16088265753"] = {name = "Flaming Fox", prices = {["default"] = 58.99, ["Fly"] = 123.83, ["Ride"] = 77.88, ["Fly|Ride"] = 209.21, ["Neon"] = 426.96, ["Neon|Ride"] = 386.5, ["Mega"] = 1692.27, ["Mega|Ride"] = 1384.27, ["Mega|Fly|Ride"] = 1296.75}},
    ["rbxassetid://84105347355723"] = {name = "Gibbon", prices = {["default"] = 2.1, ["Ride"] = 106.75, ["Fly|Ride"] = 131.25, ["Neon"] = 3.92, ["Neon|Ride"] = 108.47, ["Neon|Fly|Ride"] = 228.38, ["Mega"] = 45.94, ["Mega|Ride"] = 215.24, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://9543194411"] = {name = "Swordfish", prices = {["default"] = 2.1, ["Fly"] = 21.46, ["Ride"] = 15.99, ["Fly|Ride"] = 53.08, ["Neon"] = 3.82, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 41.99, ["Mega"] = 26.23, ["Mega|Fly"] = 157.5, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 170.78}},
    ["rbxassetid://11706157391"] = {name = "Steppe Lion", prices = {["default"] = 6.56, ["Ride"] = 42, ["Fly|Ride"] = 1312.5, ["Neon"] = 59.06, ["Neon|Ride"] = 426.96, ["Mega"] = 619.5, ["Mega|Ride"] = 569.9, ["Mega|Fly|Ride"] = 635.92}},
    ["rbxassetid://18119064023"] = {name = "Bald Eagle", prices = {["default"] = 298.87, ["Fly"] = 356.51, ["Ride"] = 423.94, ["Fly|Ride"] = 280.73, ["Neon|Ride"] = 1280.83, ["Neon|Fly|Ride"] = 1423.85, ["Mega"] = 6261.35, ["Mega|Fly|Ride"] = 6029.64}},
    ["rbxassetid://6060991172"] = {name = "Lynx", prices = {["default"] = 18.36, ["Fly"] = 209.9, ["Ride"] = 59.37, ["Fly|Ride"] = 115.4, ["Neon"] = 240.17, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 235.87, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 654.94}},
    ["rbxassetid://10614198346"] = {name = "Pomeranian", prices = {["default"] = 2.1, ["Ride"] = 23.42, ["Neon"] = 5.24, ["Neon|Ride"] = 30.76, ["Neon|Fly|Ride"] = 100.34, ["Mega"] = 63.66, ["Mega|Ride"] = 87.84, ["Mega|Fly|Ride"] = 237.06}},
    ["rbxassetid://13663102008"] = {name = "Angler Fish", prices = {["default"] = 2.63, ["Fly"] = 213.48, ["Ride"] = 42, ["Neon"] = 109.95, ["Neon|Ride"] = 213.48, ["Mega"] = 284.95}},
    ["rbxassetid://5067925193"] = {name = "Toy Monkey", prices = {["default"] = 49.6, ["Fly"] = 256.18, ["Ride"] = 49.87, ["Fly|Ride"] = 55.12, ["Neon"] = 275.39, ["Neon|Ride"] = 183.75, ["Neon|Fly|Ride"] = 246.57, ["Mega"] = 2561.32, ["Mega|Ride"] = 2100, ["Mega|Fly|Ride"] = 797.23}},
    ["rbxassetid://15698960105"] = {name = "Kookaburra", prices = {["default"] = 65.63, ["Fly"] = 105, ["Ride"] = 72.19, ["Fly|Ride"] = 111.01, ["Neon"] = 354.38, ["Neon|Ride"] = 461.51, ["Neon|Fly|Ride"] = 356.51, ["Mega"] = 3131.21, ["Mega|Fly|Ride"] = 2154.86}},
    ["rbxassetid://14266900917"] = {name = "Ring-tailed Lemur", prices = {["default"] = 295.32, ["Fly"] = 508.07, ["Ride"] = 498.46, ["Fly|Ride"] = 396, ["Neon"] = 2134.7, ["Neon|Ride"] = 1181.25, ["Neon|Fly|Ride"] = 1050, ["Mega"] = 4980.69, ["Mega|Fly|Ride"] = 3986.06}},
    ["rbxassetid://10467419131"] = {name = "Leopard Cat", prices = {["default"] = 10.5, ["Ride"] = 105, ["Neon"] = 95.21, ["Neon|Ride"] = 143.32, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 364.88, ["Mega|Ride"] = 374.07, ["Mega|Fly|Ride"] = 546}},
    ["rbxassetid://6498256485"] = {name = "Crab", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 15.81, ["Fly|Ride"] = 62.31, ["Neon"] = 7.86, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 74.82, ["Mega"] = 65.63, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 149.63}},
    ["rbxassetid://5721843587"] = {name = "Glyptodon", prices = {["default"] = 3.92, ["Fly"] = 36.37, ["Ride"] = 17.26, ["Fly|Ride"] = 71.55, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 101.41, ["Mega"] = 167.21, ["Mega|Ride"] = 182.44, ["Mega|Fly|Ride"] = 278.24}},
    ["rbxassetid://13979141397"] = {name = "Giant Anteater", prices = {["default"] = 262.5, ["Ride"] = 307.86, ["Fly|Ride"] = 315, ["Neon"] = 1312.5, ["Neon|Ride"] = 1400.44, ["Neon|Fly|Ride"] = 1539.12, ["Mega|Fly|Ride"] = 5998.49}},
    ["rbxassetid://109730629255705"] = {name = "Ruddy Duck", prices = {["default"] = 2.1, ["Neon"] = 6.57, ["Neon|Fly|Ride"] = 118125, ["Mega"] = 53.38, ["Mega|Ride"] = 131.24}},
    ["rbxassetid://6498259006"] = {name = "Clownfish", prices = {["default"] = 6.39, ["Fly"] = 21.32, ["Ride"] = 15.94, ["Fly|Ride"] = 36.69, ["Neon"] = 31.16, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 173.93, ["Mega|Ride"] = 185.71, ["Mega|Fly|Ride"] = 205.34}},
    ["rbxassetid://11758569695"] = {name = "Amami Rabbit", prices = {["default"] = 13.86, ["Ride"] = 140.17, ["Fly|Ride"] = 285, ["Neon"] = 99.75, ["Neon|Ride"] = 157.99, ["Neon|Fly|Ride"] = 498.75, ["Mega"] = 536.82, ["Mega|Ride"] = 468.35, ["Mega|Fly|Ride"] = 674.49}},
    ["rbxassetid://11505509482"] = {name = "Ice Wolf", prices = {["default"] = 49.88, ["Fly"] = 100.34, ["Ride"] = 71.54, ["Fly|Ride"] = 98.44, ["Neon|Ride"] = 461.51, ["Neon|Fly|Ride"] = 409.87, ["Mega|Fly|Ride"] = 1536.81}},
    ["rbxassetid://9994480266"] = {name = "Royal Palace Spaniel", prices = {["default"] = 19.69, ["Fly"] = 80.77, ["Ride"] = 26.23, ["Fly|Ride"] = 59.07, ["Neon"] = 123.89, ["Neon|Fly"] = 118.49, ["Neon|Ride"] = 111.57, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 512.28, ["Mega|Fly|Ride"] = 459.37}},
    ["rbxassetid://100897154120273"] = {name = "Clumpty", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 198.55, ["Mega"] = 17.07, ["Mega|Ride"] = 85.39, ["Mega|Fly|Ride"] = 426.89}},
    ["rbxassetid://11108831285"] = {name = "Ocelot", prices = {["default"] = 2.1, ["Fly"] = 23.08, ["Ride"] = 19.69, ["Neon"] = 2.52, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 28.75, ["Neon|Fly|Ride"] = 66.42, ["Mega"] = 17.07, ["Mega|Ride"] = 43.85, ["Mega|Fly|Ride"] = 127.79}},
    ["rbxassetid://99323773370664"] = {name = "Dire Wolf", prices = {["default"] = 4.64, ["Ride"] = 50.18, ["Fly|Ride"] = 168.67, ["Neon"] = 15.74, ["Neon|Ride"] = 52.41, ["Neon|Fly|Ride"] = 121.69, ["Mega"] = 123.38, ["Mega|Fly"] = 308.02, ["Mega|Ride"] = 140.07, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://17649307413"] = {name = "Mini Pig", prices = {["default"] = 1706.25, ["Ride"] = 1430.63, ["Fly|Ride"] = 1706.25, ["Neon"] = 6831.01, ["Neon|Ride"] = 3675, ["Neon|Fly|Ride"] = 4761.52, ["Mega"] = 18356.07, ["Mega|Fly|Ride"] = 13636.88}},
    ["rbxassetid://12720029753"] = {name = "Border Collie", prices = {["default"] = 437.07, ["Ride"] = 486.94, ["Fly|Ride"] = 509.25, ["Neon|Fly|Ride"] = 1888.05, ["Mega"] = 13842.65, ["Mega|Fly|Ride"] = 7087.5}},
    ["rbxassetid://4440866760"] = {name = "Pig", prices = {["default"] = 282.19, ["Fly"] = 448.29, ["Ride"] = 367.5, ["Fly|Ride"] = 406.88, ["Neon"] = 897.63, ["Neon|Fly"] = 1443.75, ["Neon|Ride"] = 640.5, ["Neon|Fly|Ride"] = 807.72, ["Mega|Fly|Ride"] = 2611.86}},
    ["rbxassetid://4506925854"] = {name = "Arctic Fox", prices = {["default"] = 282.59, ["Fly"] = 357, ["Ride"] = 224.44, ["Fly|Ride"] = 391.13, ["Neon"] = 603.75, ["Neon|Fly"] = 3077.06, ["Neon|Ride"] = 797.32, ["Neon|Fly|Ride"] = 662.82, ["Mega|Fly|Ride"] = 2625}},
    ["rbxassetid://11758575618"] = {name = "Black Moon Bear", prices = {["default"] = 2.1, ["Fly"] = 54.46, ["Ride"] = 17.28, ["Fly|Ride"] = 67.26, ["Neon"] = 3.93, ["Neon|Fly"] = 154.62, ["Neon|Ride"] = 23.42, ["Neon|Fly|Ride"] = 57.66, ["Mega"] = 42.71, ["Mega|Ride"] = 76.49, ["Mega|Fly|Ride"] = 143.03}},
    ["rbxassetid://15547272520"] = {name = "Christmas Pudding Pup", prices = {["default"] = 129.94, ["Fly"] = 309.19, ["Ride"] = 171.13, ["Fly|Ride"] = 260.39, ["Neon"] = 865.33, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 616.88, ["Mega"] = 3135.37, ["Mega|Ride"] = 4268.86, ["Mega|Fly|Ride"] = 2362.5}},
    ["rbxassetid://78519945248690"] = {name = "Zombie Chick", prices = {["default"] = 3.29, ["Fly"] = 65.63, ["Ride"] = 21.36, ["Neon"] = 9.18, ["Neon|Ride"] = 41.64, ["Neon|Fly|Ride"] = 154.62, ["Mega"] = 49.88, ["Mega|Ride"] = 91.8, ["Mega|Fly|Ride"] = 196.23}},
    ["rbxassetid://10357178561"] = {name = "Ibis", prices = {["default"] = 2.1, ["Fly"] = 20.27, ["Ride"] = 18.38, ["Fly|Ride"] = 49.12, ["Neon"] = 6.57, ["Neon|Ride"] = 49.12, ["Neon|Fly|Ride"] = 690.73, ["Mega"] = 143.03, ["Mega|Fly"] = 144.09, ["Mega|Ride"] = 136.61, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://96759122303055"] = {name = "Clubtail Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Neon"] = 3.94, ["Mega"] = 26.22, ["Mega|Ride"] = 71.52, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://12778628897"] = {name = "Karate Gorilla", prices = {["default"] = 46.16, ["Fly|Ride"] = 210, ["Neon"] = 215.77, ["Neon|Ride"] = 420, ["Mega"] = 461.43, ["Mega|Ride"] = 775.41, ["Mega|Fly|Ride"] = 721.88}},
    ["rbxassetid://13104121371"] = {name = "Poison Dart Frog", prices = {["default"] = 2.63, ["Fly"] = 65.6, ["Ride"] = 26.25, ["Neon"] = 27.57, ["Neon|Fly|Ride"] = 185.74, ["Mega"] = 102.46, ["Mega|Ride"] = 207.06}},
    ["rbxassetid://71881209536633"] = {name = "Humbug", prices = {["default"] = 2.1, ["Fly"] = 17.33, ["Ride"] = 53.82, ["Neon"] = 3.56, ["Neon|Ride"] = 31.47, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 17.07, ["Mega|Ride"] = 80.06, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://11109314958"] = {name = "Ghost Wolf", prices = {["default"] = 2.1, ["Fly"] = 32.82, ["Ride"] = 23.08, ["Fly|Ride"] = 50.13, ["Neon"] = 5.92, ["Neon|Fly"] = 31.16, ["Neon|Ride"] = 27.56, ["Neon|Fly|Ride"] = 81.13, ["Mega"] = 57.75, ["Mega|Fly"] = 196.12, ["Mega|Ride"] = 99.75, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://16088267136"] = {name = "Wildfire Hawk", prices = {["default"] = 6.91, ["Fly"] = 42.71, ["Ride"] = 21.36, ["Fly|Ride"] = 38.99, ["Neon"] = 26.8, ["Neon|Fly|Ride"] = 196.69, ["Mega"] = 236.52, ["Mega|Ride"] = 413.02, ["Mega|Fly|Ride"] = 211.32}},
    ["rbxassetid://16898328648"] = {name = "Preppy Capuchin Monkey", prices = {["default"] = 7.61, ["Ride"] = 52.38, ["Neon"] = 113.54, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 262.5, ["Mega|Ride"] = 426.89, ["Mega|Fly|Ride"] = 426.89}},
    ["rbxassetid://15921713413"] = {name = "Thorny Devil", prices = {["default"] = 2.83, ["Ride"] = 20.26, ["Fly|Ride"] = 213.48, ["Neon"] = 71.53, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 692.26, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 541.09}},
    ["rbxassetid://16441364976"] = {name = "Gold Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 19.69, ["Fly|Ride"] = 84, ["Neon"] = 3.72, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 36.23, ["Mega|Fly"] = 106.74, ["Mega|Ride"] = 124.95, ["Mega|Fly|Ride"] = 230.73}},
    ["rbxassetid://8077189117"] = {name = "Puffin", prices = {["default"] = 114.19, ["Fly"] = 249.2, ["Ride"] = 124.69, ["Fly|Ride"] = 170.78, ["Neon"] = 676.71, ["Neon|Ride"] = 426.96, ["Neon|Fly|Ride"] = 640.42, ["Mega"] = 7115.12, ["Mega|Fly|Ride"] = 3043.7}},
    ["rbxassetid://8663441120"] = {name = "Lunar Tiger", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 14.44, ["Fly|Ride"] = 57.52, ["Neon"] = 2.1, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 34.17, ["Mega|Ride"] = 53.08, ["Mega|Fly|Ride"] = 118.13}},
    ["rbxassetid://17174216294"] = {name = "Skunk", prices = {["default"] = 23.49, ["Fly"] = 39.38, ["Ride"] = 31.13, ["Neon"] = 102.38, ["Neon|Ride"] = 127.02, ["Neon|Fly|Ride"] = 209.21, ["Mega"] = 298.83, ["Mega|Ride"] = 293.47, ["Mega|Fly|Ride"] = 426.89}},
    ["rbxassetid://13981141292"] = {name = "Kiwi", prices = {["default"] = 30.77, ["Ride"] = 57.89, ["Neon"] = 212.63, ["Neon|Ride"] = 354.38, ["Neon|Fly|Ride"] = 421.62, ["Mega"] = 640.43, ["Mega|Ride"] = 682.5}},
    ["rbxassetid://3409443617"] = {name = "Meerkat", prices = {["default"] = 157.5, ["Ride"] = 212.63, ["Fly|Ride"] = 286.8, ["Neon"] = 735, ["Neon|Ride"] = 853.9, ["Neon|Fly|Ride"] = 853.13, ["Mega|Fly|Ride"] = 2845.21}},
    ["rbxassetid://99042906016947"] = {name = "Seafoam Butterfly", prices = {["default"] = 17.05, ["Neon"] = 111.57, ["Mega"] = 287.44, ["Mega|Ride"] = 406.88, ["Mega|Fly|Ride"] = 470.66}},
    ["rbxassetid://15504847683"] = {name = "Gingerbread Hare", prices = {["default"] = 6.56, ["Fly"] = 47.25, ["Ride"] = 64.05, ["Fly|Ride"] = 285, ["Neon"] = 122.76, ["Neon|Ride"] = 492.19, ["Neon|Fly|Ride"] = 285, ["Mega"] = 421.56, ["Mega|Ride"] = 426.89, ["Mega|Fly|Ride"] = 498.41}},
    ["rbxassetid://15302316802"] = {name = "Peppermint Penguin", prices = {["default"] = 1259.4, ["Fly"] = 1439.82, ["Ride"] = 1050, ["Fly|Ride"] = 1000.13, ["Neon|Ride"] = 3675, ["Neon|Fly|Ride"] = 3213, ["Mega|Fly|Ride"] = 13518.75}},
    ["rbxassetid://10318106124"] = {name = "Scarlet Butterfly", prices = {["default"] = 4.64, ["Fly"] = 43.31, ["Ride"] = 23.08, ["Fly|Ride"] = 52.5, ["Neon"] = 40.53, ["Neon|Fly"] = 111.57, ["Neon|Ride"] = 62.31, ["Neon|Fly|Ride"] = 180.55, ["Mega"] = 379.98, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 230.73}},
    ["rbxassetid://14145989411"] = {name = "Toy Poodle", prices = {["default"] = 5.84, ["Fly"] = 14088.93, ["Ride"] = 45.94, ["Neon"] = 31.5, ["Neon|Ride"] = 61.92, ["Neon|Fly|Ride"] = 144.74, ["Mega"] = 192.11, ["Mega|Ride"] = 421.56, ["Mega|Fly|Ride"] = 409.5}},
    ["rbxassetid://82833859118891"] = {name = "Snowy Mammoth", prices = {["default"] = 2.1, ["Ride"] = 21.36, ["Fly|Ride"] = 942.38, ["Neon"] = 10.66, ["Neon|Ride"] = 42.71, ["Neon|Fly|Ride"] = 254.92, ["Mega"] = 93.19, ["Mega|Ride"] = 132.04, ["Mega|Fly|Ride"] = 279.63}},
    ["rbxassetid://12917346501"] = {name = "Happy Duckling", prices = {["default"] = 17.33, ["Ride"] = 52.5, ["Fly|Ride"] = 91.76, ["Neon"] = 83.19, ["Neon|Ride"] = 97.13, ["Neon|Fly|Ride"] = 198.18, ["Mega"] = 426.89, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 516.8}},
    ["rbxassetid://7064993901"] = {name = "2021 Uplift Butterfly", prices = {["default"] = 4.6, ["Fly"] = 28.84, ["Ride"] = 15.74, ["Fly|Ride"] = 46.17, ["Neon"] = 41.97, ["Neon|Ride"] = 24.57, ["Neon|Fly|Ride"] = 78.63, ["Mega"] = 191.05, ["Mega|Fly"] = 157.61, ["Mega|Ride"] = 179.31, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://10926054144"] = {name = "Slug", prices = {["default"] = 2.1, ["Ride"] = 27.77, ["Neon"] = 11.75, ["Neon|Fly"] = 13125, ["Neon|Ride"] = 42, ["Mega"] = 74.64, ["Mega|Ride"] = 129.94}},
    ["rbxassetid://11571113906"] = {name = "Glacier Moth", prices = {["default"] = 131.25, ["Fly"] = 170.79, ["Ride"] = 189.06, ["Fly|Ride"] = 301.88, ["Neon|Fly"] = 1077.62, ["Neon|Ride"] = 853.9, ["Neon|Fly|Ride"] = 840.02, ["Mega|Fly|Ride"] = 3847.12}},
    ["rbxassetid://73641371341710"] = {name = "Ice Cube", prices = {["default"] = 2.1, ["Ride"] = 32.03, ["Neon"] = 7.4, ["Neon|Ride"] = 31.18, ["Mega"] = 60.38, ["Mega|Fly"] = 143.03, ["Mega|Ride"] = 77.18, ["Mega|Fly|Ride"] = 192.11}},
    ["rbxassetid://13077767764"] = {name = "Eel", prices = {["default"] = 6.41, ["Fly"] = 42.71, ["Neon"] = 75.48, ["Neon|Ride"] = 285.24, ["Mega"] = 164.07, ["Mega|Ride"] = 163.7, ["Mega|Fly|Ride"] = 397.69}},
    ["rbxassetid://134995672989153"] = {name = "Hammerhead Shark", prices = {["default"] = 3.92, ["Fly"] = 64.05, ["Ride"] = 22.32, ["Neon"] = 17.07, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 99.6, ["Mega|Ride"] = 91.87, ["Mega|Fly|Ride"] = 284.76}},
    ["rbxassetid://15555939727"] = {name = "Snow Monkey", prices = {["default"] = 91.86, ["Fly"] = 210, ["Ride"] = 144.38, ["Fly|Ride"] = 242.3, ["Neon"] = 525, ["Neon|Ride"] = 524.99, ["Neon|Fly|Ride"] = 809.23, ["Mega"] = 2134.43, ["Mega|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 1550.07}},
    ["rbxassetid://11758575992"] = {name = "Water Rabbit", prices = {["default"] = 21, ["Fly"] = 55.52, ["Ride"] = 285, ["Fly|Ride"] = 114.22, ["Neon"] = 130.02, ["Neon|Ride"] = 203.7, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 498.46, ["Mega|Ride"] = 1032.33, ["Mega|Fly|Ride"] = 687.3}},
    ["rbxassetid://90987982535884"] = {name = "Great Pyrenees", prices = {["default"] = 21, ["Ride"] = 45.94, ["Fly|Ride"] = 71.53, ["Neon"] = 101.07, ["Neon|Ride"] = 131.3, ["Neon|Fly|Ride"] = 267.69, ["Mega"] = 341.25, ["Mega|Ride"] = 456.91, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://84560154336174"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 21, ["Mega|Ride"] = 74.82}},
    ["rbxassetid://4506847061"] = {name = "Reindeer", prices = {["default"] = 55.12, ["Fly"] = 92.31, ["Ride"] = 98.44, ["Fly|Ride"] = 164.07, ["Neon"] = 225.75, ["Neon|Fly"] = 317.63, ["Neon|Ride"] = 282.85, ["Neon|Fly|Ride"] = 261.18, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://98687388677942"] = {name = "Moonpine", prices = {["default"] = 2.1, ["Ride"] = 51.85, ["Neon"] = 6.57, ["Neon|Ride"] = 23.49, ["Neon|Fly|Ride"] = 588, ["Mega"] = 50.17, ["Mega|Ride"] = 98.44}},
    ["rbxassetid://11109032702"] = {name = "Green Amazon", prices = {["default"] = 9.24, ["Fly"] = 31.16, ["Ride"] = 30.7, ["Fly|Ride"] = 91.81, ["Neon"] = 108.47, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 183.75, ["Mega|Fly"] = 890.07, ["Mega|Ride"] = 588.41, ["Mega|Fly|Ride"] = 519.75}},
    ["rbxassetid://3743730108"] = {name = "Black Panther", prices = {["default"] = 43.63, ["Ride"] = 79.01, ["Fly|Ride"] = 170.79, ["Neon"] = 264.72, ["Neon|Ride"] = 285, ["Neon|Fly|Ride"] = 404.24, ["Mega|Fly|Ride"] = 1254.75}},
    ["rbxassetid://3181727398"] = {name = "Chocolate Labrador", prices = {["default"] = 2.1, ["Fly"] = 15.49, ["Ride"] = 14.31, ["Fly|Ride"] = 47.25, ["Neon"] = 2.63, ["Neon|Fly"] = 25.64, ["Neon|Ride"] = 17.33, ["Neon|Fly|Ride"] = 42.71, ["Mega"] = 15.73, ["Mega|Ride"] = 28.84, ["Mega|Fly|Ride"] = 111}},
    ["rbxassetid://134636987874448"] = {name = "Nebula Snake", prices = {["default"] = 2.1, ["Ride"] = 45.94, ["Fly|Ride"] = 1345.32, ["Neon"] = 14.39, ["Neon|Fly"] = 89.25, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 134.5, ["Mega"] = 168.63, ["Mega|Ride"] = 199.5, ["Mega|Fly|Ride"] = 256.14}},
    ["rbxassetid://13104122150"] = {name = "Hippo", prices = {["default"] = 10.5, ["Ride"] = 39.38, ["Neon"] = 118.13, ["Neon|Ride"] = 135.56, ["Neon|Fly|Ride"] = 236.25, ["Mega"] = 502.79, ["Mega|Ride"] = 402.73, ["Mega|Fly|Ride"] = 640.35}},
    ["rbxassetid://103821295208934"] = {name = "Black Rhino", prices = {["default"] = 2.1, ["Ride"] = 23.34, ["Fly|Ride"] = 213.48, ["Neon"] = 2.1, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 143.03, ["Mega"] = 18.42, ["Mega|Ride"] = 44.35, ["Mega|Fly|Ride"] = 314.84}},
    ["rbxassetid://14782580070"] = {name = "Undead Elk", prices = {["default"] = 4.44, ["Fly"] = 210, ["Ride"] = 23.63, ["Fly|Ride"] = 124.69, ["Neon"] = 26.24, ["Neon|Ride"] = 64.98, ["Neon|Fly|Ride"] = 308.06, ["Mega"] = 210, ["Mega|Fly"] = 787.5, ["Mega|Ride"] = 308.02, ["Mega|Fly|Ride"] = 324.19}},
    ["rbxassetid://8566683782"] = {name = "Giant Blue Scarab", prices = {["default"] = 4.64, ["Fly"] = 65.63, ["Ride"] = 28.82, ["Fly|Ride"] = 107.63, ["Neon|Ride"] = 57.66, ["Neon|Fly|Ride"] = 288.75, ["Mega|Ride"] = 471.72, ["Mega|Fly|Ride"] = 569.83}},
    ["rbxassetid://14850232913"] = {name = "Cute-A-Cabra", prices = {["default"] = 2.63, ["Ride"] = 27.71, ["Fly|Ride"] = 77.7, ["Neon"] = 22.98, ["Neon|Ride"] = 77.44, ["Mega"] = 121.68, ["Mega|Ride"] = 157.97, ["Mega|Fly|Ride"] = 241.5}},
    ["rbxassetid://15508248825"] = {name = "Eggnog Dog", prices = {["default"] = 14.43, ["Fly"] = 2134.7, ["Ride"] = 141.75, ["Fly|Ride"] = 280.73, ["Neon"] = 65.63, ["Neon|Ride"] = 112.18, ["Neon|Fly|Ride"] = 6152.94, ["Mega"] = 306.27, ["Mega|Ride"] = 652.98, ["Mega|Fly|Ride"] = 413.02}},
    ["rbxassetid://17822797244"] = {name = "Orange Betta Fish", prices = {["default"] = 2.1, ["Ride"] = 71.53, ["Fly|Ride"] = 143.04, ["Neon"] = 6.36, ["Neon|Ride"] = 28.84, ["Mega"] = 65.63, ["Mega|Ride"] = 87.14, ["Mega|Fly|Ride"] = 231}},
    ["rbxassetid://9922274393"] = {name = "Retired Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://103431939950304"] = {name = "Pink Dog", prices = {["default"] = 2.1, ["Fly"] = 62.31, ["Fly|Ride"] = 100.34, ["Neon"] = 4.29, ["Neon|Fly|Ride"] = 692.26, ["Mega"] = 28.84, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://15227882502"] = {name = "Christmas Future Egg", prices = {["default"] = 24.94}},
    ["rbxassetid://12597276740"] = {name = "Red Sand Dollar", prices = {["default"] = 55.13, ["Fly"] = 78.75, ["Ride"] = 70.32, ["Fly|Ride"] = 118.13, ["Neon"] = 235.89, ["Neon|Ride"] = 285, ["Neon|Fly|Ride"] = 1067.35, ["Mega|Ride"] = 1138.73, ["Mega|Fly|Ride"] = 889.88}},
    ["rbxassetid://136447612467002"] = {name = "Glyptodon Ducky", prices = {["default"] = 2.1, ["Fly|Ride"] = 143.04, ["Neon"] = 2.63, ["Neon|Ride"] = 52.5, ["Mega"] = 17.3, ["Mega|Ride"] = 93.74}},
    ["rbxassetid://101033810950061"] = {name = "Sea Slug", prices = {["default"] = 535.23, ["Ride"] = 659.98, ["Fly|Ride"] = 669.2, ["Neon"] = 4268.32, ["Neon|Ride"] = 2200.21, ["Neon|Fly|Ride"] = 2987.51, ["Mega"] = 17075.41, ["Mega|Fly|Ride"] = 8509.97}},
    ["rbxassetid://14353536658"] = {name = "Birthday Butterfly 2023", prices = {["default"] = 6.57, ["Fly"] = 49.88, ["Ride"] = 26.25, ["Fly|Ride"] = 65.63, ["Neon|Ride"] = 104.62, ["Mega"] = 208.69, ["Mega|Fly|Ride"] = 504.67}},
    ["rbxassetid://9938967851"] = {name = "Tan Chow-Chow", prices = {["default"] = 2.1, ["Fly"] = 17.33, ["Ride"] = 21, ["Fly|Ride"] = 42.56, ["Neon"] = 22.32, ["Neon|Ride"] = 34.2, ["Neon|Fly|Ride"] = 85.32, ["Mega"] = 126, ["Mega|Ride"] = 124.68, ["Mega|Fly|Ride"] = 284.95}},
    ["rbxassetid://14448124117"] = {name = "Chipmunk", prices = {["default"] = 14.44, ["Ride"] = 42.71, ["Fly|Ride"] = 106.32, ["Neon"] = 81.99, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 788.69, ["Mega|Ride"] = 406.88, ["Mega|Fly|Ride"] = 459.37}},
    ["rbxassetid://13104108894"] = {name = "Lammergeier", prices = {["default"] = 3.93, ["Fly"] = 28.84, ["Ride"] = 23.09, ["Fly|Ride"] = 131.25, ["Neon"] = 143.04, ["Mega"] = 128.07, ["Mega|Fly|Ride"] = 708.75}},
    ["rbxassetid://14446659851"] = {name = "Raccoon", prices = {["default"] = 9.8, ["Ride"] = 72.19, ["Fly|Ride"] = 285, ["Neon"] = 74.55, ["Neon|Fly"] = 28321.94, ["Neon|Ride"] = 115.59, ["Neon|Fly|Ride"] = 551.25, ["Mega"] = 363.57, ["Mega|Ride"] = 484.53, ["Mega|Fly|Ride"] = 569.9}},
    ["rbxassetid://84477079324217"] = {name = "Peachick", prices = {["default"] = 2.63, ["Fly"] = 105, ["Ride"] = 26.25, ["Fly|Ride"] = 59.07, ["Neon"] = 18.25, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 184.62, ["Mega"] = 196.88, ["Mega|Fly"] = 424.77, ["Mega|Ride"] = 143.19, ["Mega|Fly|Ride"] = 280.69}},
    ["rbxassetid://9718162456"] = {name = "Donkey", prices = {["default"] = 2.1, ["Ride"] = 13.13, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 17.1, ["Neon|Fly|Ride"] = 34.13, ["Mega"] = 11.7, ["Mega|Fly"] = 61.89, ["Mega|Ride"] = 44.84}},
    ["rbxassetid://93800993117604"] = {name = "Love Bird", prices = {["default"] = 9.17, ["Ride"] = 26.25, ["Fly|Ride"] = 57.66, ["Neon"] = 52.59, ["Neon|Fly"] = 385.38, ["Neon|Ride"] = 91.81, ["Neon|Fly|Ride"] = 230.76, ["Mega"] = 149.43, ["Mega|Ride"] = 149.43, ["Mega|Fly|Ride"] = 183.74}},
    ["rbxassetid://13665143675"] = {name = "Lion Cub", prices = {["default"] = 255.94, ["Ride"] = 319.46, ["Fly|Ride"] = 426.96, ["Neon"] = 1163, ["Neon|Ride"] = 853.13, ["Neon|Fly|Ride"] = 918.75, ["Mega|Fly|Ride"] = 4046.38}},
    ["rbxassetid://13883284001"] = {name = "Ice Cream Hermit Crab", prices = {["default"] = 101.22, ["Ride"] = 170.79, ["Fly|Ride"] = 711.75, ["Neon"] = 470.72, ["Neon|Ride"] = 616.11, ["Mega"] = 2131.78, ["Mega|Ride"] = 2027.71, ["Mega|Fly|Ride"] = 1575}},
    ["rbxassetid://8938701212"] = {name = "Woodpecker", prices = {["default"] = 2.1, ["Fly"] = 40.11, ["Ride"] = 17.07, ["Fly|Ride"] = 39.37, ["Neon"] = 9.19, ["Neon|Fly"] = 23.63, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 65.63, ["Mega|Fly"] = 212.4, ["Mega|Ride"] = 154.6, ["Mega|Fly|Ride"] = 143.03}},
    ["rbxassetid://4800190034"] = {name = "Toucan", prices = {["default"] = 2.1, ["Fly"] = 71.32, ["Ride"] = 15.73, ["Fly|Ride"] = 35.44, ["Neon"] = 5.43, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 23.49, ["Neon|Fly|Ride"] = 49.24, ["Mega"] = 99.75, ["Mega|Fly"] = 135.55, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://15886122789"] = {name = "Deathstalker Scorpion", prices = {["default"] = 2.63, ["Ride"] = 21.19, ["Fly|Ride"] = 98.44, ["Neon"] = 39.38, ["Mega"] = 1138.73, ["Mega|Ride"] = 105}},
    ["rbxassetid://12139402705"] = {name = "Sheeeeep", prices = {["default"] = 249.38, ["Fly"] = 299.95, ["Ride"] = 228.43, ["Fly|Ride"] = 315, ["Neon|Ride"] = 2491.19, ["Mega|Fly|Ride"] = 4195.23}},
    ["rbxassetid://7126720389"] = {name = "Hydra", prices = {["default"] = 2.1, ["Fly"] = 18.17, ["Ride"] = 17.26, ["Fly|Ride"] = 38.25, ["Neon"] = 16.01, ["Neon|Fly"] = 154.62, ["Neon|Ride"] = 31.16, ["Neon|Fly|Ride"] = 59.07, ["Mega"] = 105, ["Mega|Ride"] = 170.78, ["Mega|Fly|Ride"] = 284.95}},
    ["rbxassetid://17662289865"] = {name = "Punk Pony", prices = {["default"] = 2.63, ["Fly|Ride"] = 213.48, ["Neon"] = 46.08, ["Neon|Ride"] = 143.04, ["Mega"] = 108.94, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 207.31}},
    ["rbxassetid://84009422958505"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 144.38, ["Ride"] = 91.87, ["Neon"] = 4.64, ["Neon|Ride"] = 57.66, ["Mega"] = 40.57, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 181.43}},
    ["rbxassetid://9473352533"] = {name = "Space Whale", prices = {["default"] = 13.13, ["Fly"] = 59.07, ["Ride"] = 24.94, ["Fly|Ride"] = 65.63, ["Neon"] = 143.04, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 341.25, ["Mega"] = 741.57, ["Mega|Ride"] = 501.38, ["Mega|Fly|Ride"] = 541.09}},
    ["rbxassetid://71528203783155"] = {name = "Pupcake", prices = {["default"] = 52.45, ["Ride"] = 85.84, ["Fly|Ride"] = 213.04, ["Neon"] = 117.66, ["Neon|Ride"] = 198.5, ["Neon|Fly|Ride"] = 297.41, ["Mega"] = 439.69, ["Mega|Fly"] = 2241.17, ["Mega|Ride"] = 511.21, ["Mega|Fly|Ride"] = 479.07}},
    ["rbxassetid://4440867010"] = {name = "Drake", prices = {["default"] = 26.24, ["Fly"] = 91.88, ["Ride"] = 48.57, ["Fly|Ride"] = 96.08, ["Neon"] = 152.31, ["Neon|Fly"] = 290.07, ["Neon|Ride"] = 152.31, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 986.11, ["Mega|Ride"] = 945, ["Mega|Fly|Ride"] = 989.33}},
    ["rbxassetid://9708962205"] = {name = "Parakeet", prices = {["default"] = 2.1, ["Ride"] = 15.73, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 18.38, ["Neon|Ride"] = 15.91, ["Neon|Fly|Ride"] = 36.94, ["Mega"] = 12.69, ["Mega|Ride"] = 27.71, ["Mega|Fly|Ride"] = 78.75}},
    ["rbxassetid://4883302468"] = {name = "Shrew", prices = {["default"] = 177.91, ["Ride"] = 215.25, ["Fly|Ride"] = 268.17, ["Neon"] = 755.68, ["Neon|Ride"] = 590.63, ["Neon|Fly|Ride"] = 787.5, ["Mega|Fly|Ride"] = 3384.53}},
    ["rbxassetid://11507151679"] = {name = "Irish Elk", prices = {["default"] = 7.87, ["Fly"] = 65.63, ["Ride"] = 23.63, ["Neon"] = 78.75, ["Neon|Ride"] = 143.04, ["Mega"] = 399.15, ["Mega|Ride"] = 419.99}},
    ["rbxassetid://17163957321"] = {name = "Blue Jay", prices = {["default"] = 2.1, ["Fly"] = 16, ["Ride"] = 25.64, ["Fly|Ride"] = 59.07, ["Neon"] = 5.25, ["Mega"] = 53.38, ["Mega|Fly"] = 111.57, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 145.14}},
    ["rbxassetid://8705079225"] = {name = "Abyssinian Cat", prices = {["default"] = 2.1, ["Fly"] = 28.84, ["Ride"] = 17.07, ["Fly|Ride"] = 42, ["Neon"] = 2.35, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 70.46, ["Mega"] = 14.44, ["Mega|Fly"] = 113.14, ["Mega|Ride"] = 38.07, ["Mega|Fly|Ride"] = 122.07}},
    ["rbxassetid://17059483392"] = {name = "Velociraptor", prices = {["default"] = 2.63, ["Ride"] = 21, ["Fly|Ride"] = 141.91, ["Neon"] = 7.86, ["Neon|Fly|Ride"] = 7115.12, ["Mega"] = 64.32, ["Mega|Ride"] = 113.14}},
    ["rbxassetid://16548686870"] = {name = "Hamster", prices = {["default"] = 11.82, ["Fly"] = 45.91, ["Ride"] = 26.25, ["Fly|Ride"] = 54.46, ["Neon"] = 33.13, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 124.69, ["Mega"] = 298.83, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 321.56}},
    ["rbxassetid://13883285383"] = {name = "Castle Hermit Crab", prices = {["default"] = 7.76, ["Neon"] = 36.22, ["Neon|Ride"] = 78.75, ["Mega"] = 275.63, ["Mega|Ride"] = 195.32, ["Mega|Fly|Ride"] = 313.95}},
    ["rbxassetid://82240382561696"] = {name = "Cocoadile", prices = {["default"] = 2.1, ["Ride"] = 20.77, ["Fly|Ride"] = 128.1, ["Neon"] = 5.25, ["Neon|Ride"] = 42, ["Mega"] = 25.56, ["Mega|Fly"] = 102.38, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 213.47}},
    ["rbxassetid://74702714943302"] = {name = "Grave Owl", prices = {["default"] = 6.57, ["Ride"] = 28.84, ["Fly|Ride"] = 95.82, ["Neon"] = 20.77, ["Neon|Ride"] = 38.74, ["Neon|Fly|Ride"] = 118.23, ["Mega"] = 139.82, ["Mega|Ride"] = 103.68, ["Mega|Fly|Ride"] = 238.01}},
    ["rbxassetid://97556530589327"] = {name = "Bison", prices = {["default"] = 2.1, ["Fly"] = 42.71, ["Ride"] = 210, ["Neon"] = 2.63, ["Neon|Ride"] = 53.81, ["Mega"] = 24.98, ["Mega|Fly"] = 52.5, ["Mega|Ride"] = 52.49, ["Mega|Fly|Ride"] = 616.02}},
    ["rbxassetid://11694855214"] = {name = "Shetland Pony Dark Brown", prices = {["default"] = 2.1, ["Fly"] = 16.01, ["Ride"] = 30.97, ["Fly|Ride"] = 131.25, ["Neon"] = 5.25, ["Neon|Ride"] = 24.94, ["Neon|Fly|Ride"] = 100.12, ["Mega"] = 50.77, ["Mega|Ride"] = 78.4, ["Mega|Fly|Ride"] = 139.28}},
    ["rbxassetid://14398823196"] = {name = "Alpaca", prices = {["default"] = 1229.13, ["Fly"] = 1536.98, ["Ride"] = 1181.25, ["Fly|Ride"] = 1312.5, ["Neon"] = 5422.62, ["Neon|Ride"] = 5194.77, ["Neon|Fly|Ride"] = 5249.23, ["Mega|Fly|Ride"] = 17560.99}},
    ["rbxassetid://5721843716"] = {name = "Pterodactyl", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 17.33, ["Fly|Ride"] = 42, ["Neon"] = 23.49, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 41.65, ["Neon|Fly|Ride"] = 69.23, ["Mega"] = 154.6, ["Mega|Fly|Ride"] = 166.5}},
    ["rbxassetid://82057257613990"] = {name = "Unicorn Ducky", prices = {["default"] = 2.63, ["Ride"] = 78.75, ["Neon"] = 7.33, ["Neon|Ride"] = 39.38, ["Mega"] = 36.75, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 131.24, ["Mega|Fly|Ride"] = 284.95}},
    ["rbxassetid://4708551366"] = {name = "Frog", prices = {["default"] = 3.93, ["Fly"] = 26.92, ["Ride"] = 17.33, ["Fly|Ride"] = 57.64, ["Neon"] = 230.76, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 91.77, ["Mega|Ride"] = 426.89, ["Mega|Fly|Ride"] = 299.25}},
    ["rbxassetid://4800189682"] = {name = "Starfish", prices = {["default"] = 2.1, ["Fly"] = 77.32, ["Ride"] = 14.44, ["Fly|Ride"] = 32.82, ["Neon"] = 5.25, ["Neon|Fly"] = 52.5, ["Neon|Ride"] = 21.94, ["Neon|Fly|Ride"] = 68.66, ["Mega"] = 127.32, ["Mega|Ride"] = 76.85, ["Mega|Fly|Ride"] = 188.66}},
    ["rbxassetid://16736753854"] = {name = "Candy Cane Snail", prices = {["default"] = 125.96, ["Fly"] = 143.04, ["Ride"] = 128.1, ["Neon"] = 426.96, ["Neon|Ride"] = 320.21, ["Neon|Fly|Ride"] = 498.46, ["Mega"] = 1134.47, ["Mega|Ride"] = 1210.23}},
    ["rbxassetid://10393730410"] = {name = "Orca", prices = {["default"] = 2.1, ["Ride"] = 15.74, ["Neon"] = 3.93, ["Neon|Ride"] = 52.5, ["Mega"] = 51.19, ["Mega|Ride"] = 112.88, ["Mega|Fly|Ride"] = 230.73}},
    ["rbxassetid://111642509798043"] = {name = "Toxic Kaijunior", prices = {["default"] = 3.82, ["Fly"] = 72.7, ["Ride"] = 24.5, ["Fly|Ride"] = 131.25, ["Neon"] = 15.74, ["Neon|Ride"] = 42.71, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 72.19, ["Mega|Ride"] = 140.89, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://14146181621"] = {name = "Tawny Frogmouth", prices = {["default"] = 2.33, ["Ride"] = 131.23, ["Neon"] = 16.79, ["Neon|Fly"] = 62.31, ["Mega"] = 97.13, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 181.13}},
    ["rbxassetid://9474010501"] = {name = "Ribbon Seal", prices = {["default"] = 2.1, ["Ride"] = 23.36, ["Fly|Ride"] = 44.63, ["Neon"] = 2.63, ["Neon|Ride"] = 25.4, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 31.49, ["Mega|Fly"] = 426.89, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 170.73}},
    ["rbxassetid://6776872152"] = {name = "Red Squirrel", prices = {["default"] = 13.13, ["Fly"] = 26.25, ["Ride"] = 17.33, ["Fly|Ride"] = 41.74, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 93.49, ["Mega|Ride"] = 308.02, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://84140820920420"] = {name = "Siamese Cat", prices = {["default"] = 840, ["Fly"] = 1210.38, ["Ride"] = 905.28, ["Fly|Ride"] = 984.38, ["Neon"] = 2353.73, ["Neon|Ride"] = 2362.5, ["Neon|Fly|Ride"] = 2557.06, ["Mega"] = 7115.12, ["Mega|Fly|Ride"] = 5217.18}},
    ["rbxassetid://3181727773"] = {name = "Bunny", prices = {["default"] = 2.1, ["Fly"] = 16.86, ["Ride"] = 17.31, ["Fly|Ride"] = 42.71, ["Neon"] = 3.93, ["Neon|Fly"] = 21, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 49.88, ["Mega"] = 41.54, ["Mega|Ride"] = 63.11, ["Mega|Fly|Ride"] = 103.69}},
    ["rbxassetid://17120012859"] = {name = "Praying Mantis", prices = {["default"] = 4.64, ["Ride"] = 28.84, ["Fly|Ride"] = 116.82, ["Neon"] = 284.82, ["Neon|Fly"] = 308.06, ["Neon|Ride"] = 231, ["Neon|Fly|Ride"] = 426.96, ["Mega|Ride"] = 357, ["Mega|Fly|Ride"] = 400}},
    ["rbxassetid://4440866528"] = {name = "Turkey", prices = {["default"] = 70.07, ["Fly"] = 93.94, ["Ride"] = 64.26, ["Fly|Ride"] = 143.04, ["Neon|Ride"] = 308.06, ["Neon|Fly|Ride"] = 360.77, ["Mega"] = 2923.11, ["Mega|Fly|Ride"] = 1676.07}},
    ["rbxassetid://9287841987"] = {name = "Black Springer Spaniel", prices = {["default"] = 39.38, ["Fly"] = 113.15, ["Ride"] = 66.93, ["Fly|Ride"] = 213.48, ["Neon"] = 179.82, ["Neon|Ride"] = 213.94, ["Neon|Fly|Ride"] = 711.93, ["Mega"] = 525, ["Mega|Ride"] = 704.38, ["Mega|Fly|Ride"] = 711.84}},
    ["rbxassetid://87613898139280"] = {name = "Ranger Beaver", prices = {["default"] = 11.75, ["Ride"] = 25.59, ["Fly|Ride"] = 128.1, ["Neon"] = 45.94, ["Neon|Ride"] = 64.32, ["Neon|Fly|Ride"] = 108.47, ["Mega"] = 254.55, ["Mega|Ride"] = 223.13, ["Mega|Fly|Ride"] = 399.15}},
    ["rbxassetid://88389663444803"] = {name = "Mirai Moth", prices = {["default"] = 33.08, ["Ride"] = 92.42, ["Neon"] = 71.51, ["Neon|Ride"] = 100.09, ["Neon|Fly|Ride"] = 170.04, ["Mega"] = 210, ["Mega|Fly"] = 215.73, ["Mega|Ride"] = 338.63, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://128469688002747"] = {name = "Moonlight Moth", prices = {["default"] = 41.93, ["Ride"] = 541.16, ["Neon"] = 128.1, ["Neon|Ride"] = 356.51, ["Neon|Fly|Ride"] = 459.38, ["Mega"] = 609.4, ["Mega|Ride"] = 599.86, ["Mega|Fly|Ride"] = 659.54}},
    ["rbxassetid://13936753561"] = {name = "Dylan", prices = {["default"] = 13.13}},
    ["rbxassetid://10606175827"] = {name = "Koi Carp", prices = {["default"] = 3.93, ["Ride"] = 23.49, ["Fly|Ride"] = 64.98, ["Neon"] = 26.25, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 426.89, ["Mega"] = 203.13, ["Mega|Ride"] = 213.46, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://84529929751558"] = {name = "Old King Coal", prices = {["default"] = 3.78, ["Neon"] = 47.02, ["Mega"] = 569.9}},
    ["rbxassetid://11706110842"] = {name = "Snowball Pet", prices = {["default"] = 36.83, ["Fly"] = 308.03, ["Ride"] = 43.32, ["Fly|Ride"] = 95.81, ["Neon"] = 150.84, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 183.75, ["Mega|Ride"] = 564.38, ["Mega|Fly|Ride"] = 528.29}},
    ["rbxassetid://6404812664"] = {name = "Ladybug", prices = {["default"] = 3.93, ["Fly"] = 15.74, ["Ride"] = 17.07, ["Fly|Ride"] = 36.75, ["Neon"] = 14.44, ["Neon|Fly"] = 50.13, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 85.4, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://95046891836017"] = {name = "Clover Cow", prices = {["default"] = 3.82, ["Fly"] = 213.48, ["Ride"] = 25.49, ["Fly|Ride"] = 77.32, ["Neon"] = 19.69, ["Neon|Ride"] = 42.68, ["Neon|Fly|Ride"] = 115.38, ["Mega"] = 105, ["Mega|Ride"] = 154.88, ["Mega|Fly|Ride"] = 205.15}},
    ["rbxassetid://123759251940984"] = {name = "Oakee Knight", prices = {["default"] = 2.1, ["Neon"] = 4.29, ["Neon|Ride"] = 42.71, ["Mega"] = 26.24}},
    ["rbxassetid://9287842106"] = {name = "Brown Springer Spaniel", prices = {["default"] = 30.17, ["Ride"] = 52.5, ["Fly|Ride"] = 123.37, ["Neon"] = 169.73, ["Neon|Ride"] = 168, ["Neon|Fly|Ride"] = 228.37, ["Mega|Ride"] = 723.29, ["Mega|Fly|Ride"] = 702.24}},
    ["rbxassetid://83890934284839"] = {name = "Zeopod", prices = {["default"] = 2.1, ["Fly"] = 131.25, ["Ride"] = 24.94, ["Neon"] = 15.75, ["Neon|Fly"] = 145.69, ["Neon|Ride"] = 72.19, ["Mega"] = 69.22}},
    ["rbxassetid://107096792267421"] = {name = "General Sheepdog", prices = {["default"] = 5.58, ["Ride"] = 78.75, ["Neon"] = 43.85, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 298.87, ["Mega"] = 301.88, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 318.94}},
    ["rbxassetid://5721844511"] = {name = "Woolly Mammoth", prices = {["default"] = 2.1, ["Ride"] = 18.38, ["Fly|Ride"] = 61.88, ["Neon"] = 15.74, ["Neon|Ride"] = 31.16, ["Neon|Fly|Ride"] = 81.38, ["Mega|Ride"] = 170.78, ["Mega|Fly|Ride"] = 206.07}},
    ["rbxassetid://8143039445"] = {name = "Summer Walrus", prices = {["default"] = 3.29, ["Fly"] = 52.5, ["Ride"] = 23.62, ["Fly|Ride"] = 32.82, ["Neon"] = 78.75, ["Neon|Ride"] = 426.96, ["Neon|Fly|Ride"] = 260.76, ["Mega"] = 192.11, ["Mega|Ride"] = 192, ["Mega|Fly|Ride"] = 384.21}},
    ["rbxassetid://136696735147963"] = {name = "Chilling Spider", prices = {["default"] = 3.93, ["Neon"] = 15.75, ["Neon|Ride"] = 110.44, ["Neon|Fly|Ride"] = 451.5, ["Mega"] = 105, ["Mega|Ride"] = 230.73}},
    ["rbxassetid://133768672320906"] = {name = "Catte", prices = {["default"] = 25.96, ["Ride"] = 67.26, ["Fly|Ride"] = 248.07, ["Neon"] = 147, ["Neon|Ride"] = 178.5, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 569.9, ["Mega|Ride"] = 569.9, ["Mega|Fly|Ride"] = 794.07}},
    ["rbxassetid://12139319231"] = {name = "Feesh", prices = {["default"] = 27.77, ["Fly"] = 51.24, ["Ride"] = 32.82, ["Neon"] = 91.88, ["Neon|Ride"] = 137.82, ["Mega"] = 612.6, ["Mega|Ride"] = 656.25, ["Mega|Fly|Ride"] = 768.42}},
    ["rbxassetid://13685039170"] = {name = "Lobster", prices = {["default"] = 16.41, ["Ride"] = 65.63, ["Neon"] = 51.18, ["Mega"] = 431.82, ["Mega|Ride"] = 451.7, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://87668315398037"] = {name = "Mecha R4BBIT", prices = {["default"] = 31.16, ["Ride"] = 170.63, ["Fly|Ride"] = 246.92, ["Neon"] = 133.09, ["Neon|Ride"] = 853.9, ["Mega"] = 346.07, ["Mega|Ride"] = 533.61, ["Mega|Fly|Ride"] = 696.29}},
    ["rbxassetid://120262676323297"] = {name = "Kelp Hunter", prices = {["default"] = 3.93, ["Ride"] = 128.1, ["Neon"] = 11.59, ["Mega"] = 118.13}},
    ["rbxassetid://12403864254"] = {name = "Gorilla", prices = {["default"] = 2.1, ["Fly"] = 23.63, ["Ride"] = 17.64, ["Fly|Ride"] = 62.99, ["Neon"] = 5.25, ["Neon|Fly"] = 37.17, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 137.81, ["Mega"] = 40.57, ["Mega|Ride"] = 72.58, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://124908510040897"] = {name = "Mistletroll", prices = {["default"] = 3.92, ["Ride"] = 27.57, ["Neon"] = 14.44, ["Neon|Ride"] = 45.02, ["Neon|Fly|Ride"] = 308.06, ["Mega"] = 118.13, ["Mega|Ride"] = 98.2, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://11189235896"] = {name = "Persian Cat", prices = {["default"] = 2.1, ["Ride"] = 19.22, ["Fly|Ride"] = 69.57, ["Neon"] = 5.25, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 79.01, ["Mega"] = 45.92, ["Mega|Ride"] = 74.72, ["Mega|Fly|Ride"] = 143.03}},
    ["rbxassetid://14457148635"] = {name = "Magma Snail", prices = {["default"] = 2.1, ["Fly"] = 106.75, ["Ride"] = 39.38, ["Fly|Ride"] = 65.63, ["Neon"] = 15.74, ["Neon|Ride"] = 115.33, ["Neon|Fly|Ride"] = 143.04, ["Mega"] = 242.82, ["Mega|Ride"] = 150.94, ["Mega|Fly|Ride"] = 299.94}},
    ["rbxassetid://11694853423"] = {name = "Shetland Pony White", prices = {["default"] = 3.93, ["Ride"] = 28.84, ["Fly|Ride"] = 533.69, ["Neon"] = 21.36, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 162.25, ["Mega"] = 461.43, ["Mega|Fly|Ride"] = 379.94}},
    ["rbxassetid://4621220568"] = {name = "Rat", prices = {["default"] = 2.63, ["Ride"] = 21.29, ["Neon"] = 17.33, ["Neon|Ride"] = 42.71, ["Neon|Fly|Ride"] = 94.5, ["Mega"] = 157.5, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 357.53}},
    ["rbxassetid://8938702150"] = {name = "Pine Marten", prices = {["default"] = 2.52, ["Fly"] = 33.71, ["Ride"] = 23.07, ["Fly|Ride"] = 80.93, ["Neon"] = 15.74, ["Neon|Ride"] = 46.16, ["Neon|Fly|Ride"] = 72.19, ["Mega"] = 131.25, ["Mega|Ride"] = 609.4, ["Mega|Fly|Ride"] = 399.15}},
    ["rbxassetid://120359009390464"] = {name = "Turtle Doves", prices = {["default"] = 3.92, ["Ride"] = 76.86, ["Fly|Ride"] = 85.4, ["Neon"] = 10.5, ["Neon|Fly"] = 437.07, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 150.81, ["Mega"] = 117.79, ["Mega|Fly"] = 356.46, ["Mega|Ride"] = 131.28, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://71032455578324"] = {name = "Chihuahua", prices = {["default"] = 5.25, ["Ride"] = 98.44, ["Fly|Ride"] = 525, ["Neon"] = 72.19, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 370.38, ["Mega"] = 324.19, ["Mega|Ride"] = 337.32, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://11505487641"] = {name = "Ram", prices = {["default"] = 56.43, ["Ride"] = 95.82, ["Fly|Ride"] = 143.04, ["Neon"] = 208.69, ["Neon|Ride"] = 244.13, ["Neon|Fly|Ride"] = 284.81, ["Mega"] = 1057.63, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://117821626163847"] = {name = "Chanekeh", prices = {["default"] = 2.1, ["Ride"] = 42.61, ["Fly|Ride"] = 57.66, ["Neon"] = 2.1, ["Neon|Ride"] = 31.49, ["Mega"] = 19.69, ["Mega|Ride"] = 71.14, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://14266737982"] = {name = "Cassowary", prices = {["default"] = 19.69, ["Neon"] = 65.63, ["Mega"] = 504.67, ["Mega|Ride"] = 454.13, ["Mega|Fly|Ride"] = 1280.67}},
    ["rbxassetid://13693650831"] = {name = "Leopard Shark", prices = {["default"] = 51.18, ["Ride"] = 82.9, ["Fly|Ride"] = 271.11, ["Neon"] = 213.93, ["Neon|Fly"] = 1479.19, ["Neon|Ride"] = 251.53, ["Neon|Fly|Ride"] = 525, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 1126}},
    ["rbxassetid://100909868233186"] = {name = "Kappakid", prices = {["default"] = 10.44, ["Fly"] = 190.32, ["Ride"] = 56.11, ["Fly|Ride"] = 89.25, ["Neon"] = 78.75, ["Neon|Ride"] = 185.18, ["Neon|Fly|Ride"] = 318.09, ["Mega"] = 175.88, ["Mega|Ride"] = 190.32, ["Mega|Fly|Ride"] = 298.83}},
    ["rbxassetid://127061844219486"] = {name = "Patchy Bear", prices = {["default"] = 2.1, ["Fly"] = 157.5, ["Ride"] = 58.87, ["Fly|Ride"] = 79.01, ["Neon"] = 2.63, ["Neon|Ride"] = 25.64, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 21, ["Mega|Ride"] = 64.04, ["Mega|Fly|Ride"] = 111.57}},
    ["rbxassetid://6998402749"] = {name = "Merhorse", prices = {["default"] = 2.1, ["Fly"] = 2768.72, ["Ride"] = 19.22, ["Fly|Ride"] = 45.94, ["Neon"] = 15.73, ["Neon|Fly"] = 71.53, ["Neon|Ride"] = 36.3, ["Neon|Fly|Ride"] = 85.3, ["Mega"] = 344.93, ["Mega|Ride"] = 209.96, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://3181727196"] = {name = "Beaver", prices = {["default"] = 2.1, ["Fly"] = 21.36, ["Ride"] = 17.07, ["Neon"] = 2.52, ["Neon|Fly"] = 92.31, ["Neon|Ride"] = 15.9, ["Neon|Fly|Ride"] = 46.16, ["Mega"] = 21.94, ["Mega|Ride"] = 69.57, ["Mega|Fly|Ride"] = 131.52}},
    ["rbxassetid://10377935981"] = {name = "Badger", prices = {["default"] = 2.1, ["Fly"] = 64.32, ["Ride"] = 24.94, ["Fly|Ride"] = 93.19, ["Neon"] = 3.56, ["Neon|Ride"] = 44.63, ["Neon|Fly|Ride"] = 92.31, ["Mega"] = 30.97, ["Mega|Fly"] = 168, ["Mega|Ride"] = 49.66, ["Mega|Fly|Ride"] = 140.8}},
    ["rbxassetid://118143096743818"] = {name = "Granny Wolf", prices = {["default"] = 2.1, ["Ride"] = 42.71, ["Neon"] = 2.1, ["Neon|Ride"] = 52.66, ["Mega"] = 17.07}},
    ["rbxassetid://18819382634"] = {name = "Singularity Beetle", prices = {["default"] = 9.59, ["Ride"] = 157.5, ["Fly|Ride"] = 362.92, ["Neon"] = 32.82, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 640.42, ["Mega"] = 293.02, ["Mega|Fly|Ride"] = 198.52}},
    ["rbxassetid://13664716167"] = {name = "Ostrich", prices = {["default"] = 7.86, ["Ride"] = 30.97, ["Fly|Ride"] = 155.77, ["Neon"] = 52.45, ["Neon|Ride"] = 106.75, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 345.85, ["Mega|Ride"] = 426.89, ["Mega|Fly|Ride"] = 366.08}},
    ["rbxassetid://3710822879"] = {name = "Penguin", prices = {["default"] = 6.13, ["Fly"] = 27.57, ["Ride"] = 17.07, ["Fly|Ride"] = 52.5, ["Neon"] = 60.38, ["Neon|Fly"] = 104.99, ["Neon|Ride"] = 44.19, ["Neon|Fly|Ride"] = 80.07, ["Mega"] = 512.28, ["Mega|Ride"] = 354.66, ["Mega|Fly|Ride"] = 362.24}},
    ["rbxassetid://12778628745"] = {name = "Chef Gorilla", prices = {["default"] = 6.42, ["Ride"] = 160.13, ["Fly|Ride"] = 196.87, ["Neon"] = 285, ["Neon|Ride"] = 888.57, ["Mega"] = 1909.69, ["Mega|Ride"] = 1050, ["Mega|Fly|Ride"] = 1692.27}},
    ["rbxassetid://138841259551372"] = {name = "Vermilion Butterfly", prices = {["default"] = 11.48, ["Ride"] = 65.63, ["Fly|Ride"] = 151.16, ["Neon"] = 138.46, ["Neon|Ride"] = 154.62, ["Mega"] = 498.41, ["Mega|Fly"] = 655.29, ["Mega|Ride"] = 566.35}},
    ["rbxassetid://3181727125"] = {name = "Snow Puma", prices = {["default"] = 2.1, ["Fly"] = 24.57, ["Ride"] = 14.44, ["Fly|Ride"] = 42.31, ["Neon"] = 3.94, ["Neon|Fly"] = 41.99, ["Neon|Ride"] = 28.84, ["Neon|Fly|Ride"] = 53.76, ["Mega"] = 36.29}},
    ["rbxassetid://3181728160"] = {name = "Shiba Inu", prices = {["default"] = 2.1, ["Fly"] = 14.44, ["Ride"] = 12.8, ["Fly|Ride"] = 46.13, ["Neon"] = 3.73, ["Neon|Fly"] = 23.36, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 42.41, ["Mega"] = 28.88, ["Mega|Ride"] = 41.91, ["Mega|Fly|Ride"] = 89.25}},
    ["rbxassetid://3261465893"] = {name = "Blue Dog", prices = {["default"] = 392.44, ["Ride"] = 393.75, ["Fly|Ride"] = 433.13, ["Neon|Ride"] = 1957.52, ["Neon|Fly|Ride"] = 1575, ["Mega|Fly|Ride"] = 6973.18}},
    ["rbxassetid://15504846154"] = {name = "Eggnog Hare", prices = {["default"] = 5.25, ["Ride"] = 78.75, ["Fly|Ride"] = 262.5, ["Neon"] = 32.82, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 53.38, ["Mega"] = 314.84, ["Mega|Ride"] = 354.33, ["Mega|Fly|Ride"] = 456.79}},
    ["rbxassetid://4708551244"] = {name = "Dingo", prices = {["default"] = 2.1, ["Fly"] = 15.94, ["Ride"] = 15.94, ["Fly|Ride"] = 52.5, ["Neon"] = 5.23, ["Neon|Fly"] = 143.04, ["Neon|Ride"] = 16.02, ["Neon|Fly|Ride"] = 143.04, ["Mega"] = 40.3, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 118.48}},
    ["rbxassetid://140434791311540"] = {name = "French Bulldog", prices = {["default"] = 69.57, ["Ride"] = 128.1, ["Fly|Ride"] = 533.69, ["Neon"] = 216.57, ["Neon|Ride"] = 229.69, ["Neon|Fly|Ride"] = 362.03, ["Mega"] = 783.35, ["Mega|Ride"] = 783.35, ["Mega|Fly|Ride"] = 840}},
    ["rbxassetid://5067924710"] = {name = "Monkey", prices = {["default"] = 2.63, ["Ride"] = 17.28, ["Fly|Ride"] = 45.94, ["Neon"] = 10.48, ["Neon|Fly"] = 23.49, ["Neon|Ride"] = 24.2, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 154.6, ["Mega|Ride"] = 115.03, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://73677246948616"] = {name = "Black Tiger", prices = {["default"] = 2.1, ["Fly|Ride"] = 154.62, ["Neon"] = 2.52, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 154.75, ["Mega"] = 17.07, ["Mega|Ride"] = 75.45, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://17662893972"] = {name = "Pretty Pony", prices = {["default"] = 45.94, ["Ride"] = 74.82, ["Fly|Ride"] = 103.69, ["Neon"] = 246.7, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 1138.73, ["Mega|Ride"] = 783.35, ["Mega|Fly|Ride"] = 702.19}},
    ["rbxassetid://16722908853"] = {name = "Dotted Eggy", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 26.25, ["Neon"] = 5.24, ["Neon|Ride"] = 55.52, ["Mega"] = 48.38, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 261.18}},
    ["rbxassetid://3409443896"] = {name = "Wild Boar", prices = {["default"] = 31.49, ["Ride"] = 69.57, ["Fly|Ride"] = 100.34, ["Neon"] = 348.5, ["Neon|Ride"] = 213.48, ["Mega|Ride"] = 1707.56, ["Mega|Fly|Ride"] = 1026.67}},
    ["rbxassetid://12432807176"] = {name = "Possum", prices = {["default"] = 5.76, ["Ride"] = 52.5, ["Neon"] = 26.25, ["Neon|Ride"] = 47.25, ["Mega"] = 194.92, ["Mega|Ride"] = 182.44, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://94550121082603"] = {name = "Lionfish", prices = {["default"] = 2.1, ["Fly"] = 71.53, ["Ride"] = 26.25, ["Neon"] = 11.82, ["Neon|Ride"] = 127.02, ["Neon|Fly|Ride"] = 406.88, ["Mega"] = 98.44, ["Mega|Ride"] = 210, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://15096097714"] = {name = "Evil Rock", prices = {["default"] = 15.75, ["Ride"] = 39.38, ["Fly|Ride"] = 285, ["Neon"] = 183.46, ["Mega"] = 393.75, ["Mega|Ride"] = 2598.75, ["Mega|Fly|Ride"] = 711.84}},
    ["rbxassetid://117664495619345"] = {name = "Fire Foal", prices = {["default"] = 2.1, ["Fly"] = 106.75, ["Ride"] = 26.55, ["Fly|Ride"] = 239.38, ["Neon"] = 3.72, ["Neon|Ride"] = 37.37, ["Neon|Fly|Ride"] = 168, ["Mega"] = 40.48, ["Mega|Ride"] = 80.6, ["Mega|Fly|Ride"] = 135.45}},
    ["rbxassetid://8938701683"] = {name = "Red Cardinal", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 23.63, ["Fly|Ride"] = 38.99, ["Neon"] = 13.13, ["Neon|Ride"] = 28.84, ["Mega"] = 118.13}},
    ["rbxassetid://12489700965"] = {name = "Tarsier", prices = {["default"] = 6.56, ["Ride"] = 27.77, ["Fly|Ride"] = 153.57, ["Neon"] = 32.78, ["Neon|Ride"] = 65.62, ["Neon|Fly|Ride"] = 143.04, ["Mega"] = 255.98, ["Mega|Ride"] = 261.19, ["Mega|Fly|Ride"] = 407.21}},
    ["rbxassetid://11765322595"] = {name = "Gingerbread Reindeer", prices = {["default"] = 6.57, ["Ride"] = 32.81, ["Fly|Ride"] = 99.8, ["Neon"] = 59.01, ["Neon|Fly"] = 86.63, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 131.24, ["Mega"] = 321.57, ["Mega|Ride"] = 384.57, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://16382424275"] = {name = "Nautilus", prices = {["default"] = 28.84, ["Fly"] = 77.32, ["Ride"] = 28.76, ["Fly|Ride"] = 55.13, ["Neon"] = 85.39, ["Neon|Ride"] = 102.47, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 422.63, ["Mega|Ride"] = 426.89, ["Mega|Fly|Ride"] = 772.86}},
    ["rbxassetid://93997399823425"] = {name = "Chocolate Dutch Guinea Pig", prices = {["default"] = 63, ["Ride"] = 99.75, ["Fly|Ride"] = 261.19, ["Neon"] = 262.5, ["Neon|Ride"] = 288.74, ["Neon|Fly|Ride"] = 484.59, ["Mega"] = 1023.75, ["Mega|Ride"] = 1102.5, ["Mega|Fly|Ride"] = 1048.69}},
    ["rbxassetid://75866760046580"] = {name = "Skelebat", prices = {["default"] = 3.92, ["Ride"] = 40.57, ["Fly|Ride"] = 262.5, ["Neon"] = 9.19, ["Neon|Fly"] = 57.66, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 319.4, ["Mega"] = 77.32, ["Mega|Ride"] = 110.44, ["Mega|Fly|Ride"] = 272.35}},
    ["rbxassetid://111661922676557"] = {name = "Momma Moose", prices = {["default"] = 6.93, ["Ride"] = 28.84, ["Fly|Ride"] = 65.63, ["Neon"] = 39.38, ["Neon|Ride"] = 80.07, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 284.95, ["Mega|Fly"] = 284.95, ["Mega|Fly|Ride"] = 229.69}},
    ["rbxassetid://17059860310"] = {name = "Elasmosaurus", prices = {["default"] = 9.11, ["Ride"] = 22.95, ["Fly|Ride"] = 1423.85, ["Neon"] = 52.45, ["Neon|Ride"] = 67.18, ["Neon|Fly|Ride"] = 640.42, ["Mega|Ride"] = 399.15, ["Mega|Fly|Ride"] = 373.54}},
    ["rbxassetid://10306934599"] = {name = "Camel", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 15.28, ["Fly|Ride"] = 100.34, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 41.25, ["Mega"] = 10.5, ["Mega|Fly"] = 76.13, ["Mega|Ride"] = 19.69, ["Mega|Fly|Ride"] = 91.33}},
    ["rbxassetid://13104107016"] = {name = "Puffer Fish", prices = {["default"] = 55.12, ["Ride"] = 108.13, ["Neon"] = 223.13, ["Neon|Fly"] = 2419.69, ["Neon|Ride"] = 249.38, ["Neon|Fly|Ride"] = 510.2, ["Mega"] = 921.02, ["Mega|Ride"] = 708.75, ["Mega|Fly|Ride"] = 1064.02}},
    ["rbxassetid://17183022910"] = {name = "Mole", prices = {["default"] = 2.1, ["Fly|Ride"] = 72.19, ["Neon"] = 3.93, ["Neon|Ride"] = 185.74, ["Mega"] = 45.94, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://5721844051"] = {name = "Stegosaurus", prices = {["default"] = 2.1, ["Ride"] = 16.02, ["Fly|Ride"] = 64.05, ["Neon"] = 16.02, ["Neon|Ride"] = 62.13, ["Neon|Fly|Ride"] = 54.49, ["Mega"] = 134.37, ["Mega|Ride"] = 413.02, ["Mega|Fly|Ride"] = 410.17}},
    ["rbxassetid://114921997566126"] = {name = "S'mores Raccoon", prices = {["default"] = 70.88, ["Ride"] = 118.12, ["Neon"] = 223.13, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 456.84, ["Mega"] = 801.94, ["Mega|Ride"] = 903, ["Mega|Fly|Ride"] = 1363.91}},
    ["rbxassetid://93038040448121"] = {name = "Nurse Shark", prices = {["default"] = 2.1, ["Ride"] = 36.75, ["Neon"] = 3.93, ["Neon|Ride"] = 1417.21, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 48.38, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 143.03, ["Mega|Fly|Ride"] = 236.57}},
    ["rbxassetid://13936750528"] = {name = "River", prices = {["default"] = 23.49}},
    ["rbxassetid://103142927308458"] = {name = "Black-Footed Ferret", prices = {["default"] = 2.1, ["Fly"] = 68.08, ["Ride"] = 52.5, ["Fly|Ride"] = 262.47, ["Neon"] = 4.29, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 32, ["Mega|Ride"] = 98.44, ["Mega|Fly|Ride"] = 254.27}},
    ["rbxassetid://3199974219"] = {name = "Pet Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13803784751"] = {name = "Happy Clam", prices = {["default"] = 115.5, ["Ride"] = 118.13, ["Fly|Ride"] = 289.62, ["Neon"] = 769.56, ["Neon|Ride"] = 786.19, ["Neon|Fly|Ride"] = 723.14, ["Mega|Ride"] = 2923.11, ["Mega|Fly|Ride"] = 2296.88}},
    ["rbxassetid://13665210525"] = {name = "Warthog", prices = {["default"] = 3.93, ["Ride"] = 52.5, ["Neon"] = 18.38, ["Neon|Ride"] = 61.64, ["Mega"] = 150.94, ["Mega|Ride"] = 185.71}},
    ["rbxassetid://18515939072"] = {name = "Black Marlin", prices = {["default"] = 2.1, ["Ride"] = 23.09, ["Neon"] = 6.55, ["Neon|Ride"] = 23.41, ["Neon|Fly|Ride"] = 89.66, ["Mega"] = 32.82, ["Mega|Ride"] = 92.87, ["Mega|Fly|Ride"] = 211.32}},
    ["rbxassetid://16075008092"] = {name = "Fanghorn Tortoise", prices = {["default"] = 5.24, ["Ride"] = 26.25, ["Neon"] = 36.75, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 319.12, ["Mega|Ride"] = 199.59, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://8566684181"] = {name = "Giant Black Scarab", prices = {["default"] = 10.5, ["Fly"] = 75.17, ["Ride"] = 21.36, ["Fly|Ride"] = 46.17, ["Neon"] = 34.63, ["Neon|Ride"] = 91.81, ["Neon|Fly|Ride"] = 437.07, ["Mega"] = 391.79, ["Mega|Ride"] = 384.21, ["Mega|Fly|Ride"] = 326.82}},
    ["rbxassetid://118691035196137"] = {name = "Shiver Wolf", prices = {["default"] = 20.98, ["Ride"] = 56.44, ["Fly|Ride"] = 77.44, ["Neon"] = 131.25, ["Neon|Ride"] = 213.48, ["Neon|Fly|Ride"] = 275.63, ["Mega"] = 461.43, ["Mega|Ride"] = 419.99, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://3743735223"] = {name = "Brown Bear", prices = {["default"] = 127.2, ["Fly"] = 200.01, ["Ride"] = 143.04, ["Fly|Ride"] = 204.75, ["Neon"] = 553.83, ["Neon|Ride"] = 432.7, ["Neon|Fly|Ride"] = 554.96, ["Mega|Fly|Ride"] = 1916.25}},
    ["rbxassetid://3934251801"] = {name = "Sloth", prices = {["default"] = 6.07, ["Fly"] = 19.69, ["Ride"] = 17.33, ["Fly|Ride"] = 38.06, ["Neon"] = 28.88, ["Neon|Fly"] = 98.44, ["Neon|Ride"] = 40.4, ["Neon|Fly|Ride"] = 86.82, ["Mega"] = 298.83, ["Mega|Ride"] = 298.83, ["Mega|Fly|Ride"] = 279.38}},
    ["rbxassetid://12139338880"] = {name = "Frogspawn", prices = {["default"] = 4.29, ["Neon"] = 8.08, ["Neon|Ride"] = 41.54, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 284.95, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 463.18}},
    ["rbxassetid://8070926551"] = {name = "Snow Leopard", prices = {["default"] = 10.48, ["Fly"] = 218.02, ["Ride"] = 108.47, ["Neon"] = 73.84, ["Neon|Ride"] = 106.75, ["Mega"] = 420, ["Mega|Ride"] = 406.88, ["Mega|Fly|Ride"] = 336}},
    ["rbxassetid://76712147705770"] = {name = "Tuxedo Cat", prices = {["default"] = 33.29, ["Ride"] = 65.02, ["Fly|Ride"] = 86.63, ["Neon"] = 191.63, ["Neon|Fly"] = 426.96, ["Neon|Ride"] = 183.75, ["Neon|Fly|Ride"] = 249.38, ["Mega"] = 711.84, ["Mega|Ride"] = 735, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://15685468962"] = {name = "Tasmanian Devil", prices = {["default"] = 10.5, ["Ride"] = 210, ["Neon"] = 131.25, ["Neon|Ride"] = 157.99, ["Mega"] = 339.94, ["Mega|Ride"] = 524.02, ["Mega|Fly|Ride"] = 613.6}},
    ["rbxassetid://123288277753363"] = {name = "Tri-horned Treehopper", prices = {["default"] = 269.59, ["Ride"] = 367.5, ["Fly|Ride"] = 328.13, ["Neon"] = 1311.19, ["Neon|Ride"] = 1050, ["Mega"] = 5407.58}},
    ["rbxassetid://6060987821"] = {name = "Yeti", prices = {["default"] = 22.32, ["Fly"] = 298.87, ["Ride"] = 31.08, ["Fly|Ride"] = 105, ["Neon"] = 190.97, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 199.61, ["Mega"] = 1019.82, ["Mega|Ride"] = 747.07, ["Mega|Fly|Ride"] = 535.28}},
    ["rbxassetid://9549841158"] = {name = "Zebra", prices = {["default"] = 2.1, ["Fly"] = 28.76, ["Ride"] = 13.13, ["Fly|Ride"] = 42.71, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 16.02, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 15.73, ["Mega|Ride"] = 62.3, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://13883282884"] = {name = "Hermit Crab", prices = {["default"] = 2.1, ["Ride"] = 52.41, ["Neon"] = 15.75, ["Neon|Fly|Ride"] = 199.6, ["Mega"] = 308.02, ["Mega|Ride"] = 166.69, ["Mega|Fly|Ride"] = 271.09}},
    ["rbxassetid://92626539723202"] = {name = "Sea Angel", prices = {["default"] = 3.15, ["Ride"] = 32.82, ["Fly|Ride"] = 100.09, ["Neon"] = 18.04, ["Neon|Ride"] = 61.92, ["Neon|Fly|Ride"] = 121.69, ["Mega"] = 161.16, ["Mega|Fly"] = 569.9, ["Mega|Ride"] = 113.07, ["Mega|Fly|Ride"] = 341.53}},
    ["rbxassetid://15848329383"] = {name = "Jellyfish", prices = {["default"] = 415.69, ["Fly"] = 576.83, ["Ride"] = 413.44, ["Fly|Ride"] = 393.75, ["Neon"] = 2134.7, ["Neon|Ride"] = 1443.75, ["Neon|Fly|Ride"] = 1522.5, ["Mega|Ride"] = 6403.28, ["Mega|Fly|Ride"] = 5034.75}},
    ["rbxassetid://5721843846"] = {name = "Sabertooth", prices = {["default"] = 2.1, ["Fly"] = 14.44, ["Ride"] = 18.38, ["Fly|Ride"] = 64.05, ["Neon"] = 15.94, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 81.38, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 241.21}},
    ["rbxassetid://9475753090"] = {name = "Albatross", prices = {["default"] = 2.63, ["Fly"] = 21.21, ["Ride"] = 21, ["Fly|Ride"] = 57.75, ["Neon"] = 15.75, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 294.57, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 853.78}},
    ["rbxassetid://96894173636082"] = {name = "Clementine Owl", prices = {["default"] = 3.56, ["Fly"] = 71.51, ["Ride"] = 30.19, ["Fly|Ride"] = 71.53, ["Neon"] = 19.22, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 93.94, ["Mega"] = 113.96, ["Mega|Fly"] = 164.36, ["Mega|Ride"] = 184.58, ["Mega|Fly|Ride"] = 293.02}},
    ["rbxassetid://10318105683"] = {name = "Orange Butterfly", prices = {["default"] = 38.07, ["Fly"] = 94.5, ["Ride"] = 52.5, ["Fly|Ride"] = 103.84, ["Neon"] = 157.99, ["Mega"] = 640.35, ["Mega|Ride"] = 583.77, ["Mega|Fly|Ride"] = 603.75}},
    ["rbxassetid://15937689999"] = {name = "Rattlesnake", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 28.04, ["Fly|Ride"] = 100.34, ["Neon"] = 10.48, ["Neon|Fly|Ride"] = 210, ["Mega"] = 89.66, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 183.58, ["Mega|Fly|Ride"] = 849.85}},
    ["rbxassetid://10971808447"] = {name = "Evil Basilisk", prices = {["default"] = 5.24, ["Fly"] = 52.5, ["Ride"] = 23.39, ["Fly|Ride"] = 55.13, ["Neon"] = 121.04, ["Neon|Ride"] = 157.5, ["Mega"] = 711.38, ["Mega|Ride"] = 572.25, ["Mega|Fly|Ride"] = 780.94}},
    ["rbxassetid://99104623628550"] = {name = "Snorgle", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 19.69, ["Fly|Ride"] = 285, ["Neon"] = 3.91, ["Neon|Ride"] = 42.75, ["Neon|Fly|Ride"] = 99.75, ["Mega"] = 32.82, ["Mega|Ride"] = 69.57, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://136705425555561"] = {name = "Emperor Shrimp", prices = {["default"] = 6.57, ["Ride"] = 1320.32, ["Neon"] = 71.6, ["Neon|Fly|Ride"] = 184.62, ["Mega"] = 268.95}},
    ["rbxassetid://14398819258"] = {name = "Longhorn Cow", prices = {["default"] = 10.49, ["Ride"] = 28.76, ["Neon"] = 30.19, ["Neon|Ride"] = 151.15, ["Mega"] = 223.13, ["Mega|Ride"] = 284.95, ["Mega|Fly|Ride"] = 567.77}},
    ["rbxassetid://4708551284"] = {name = "Koala", prices = {["default"] = 7.86, ["Fly"] = 35.44, ["Ride"] = 42.71, ["Fly|Ride"] = 66.19, ["Neon"] = 53.38, ["Neon|Fly"] = 71.53, ["Neon|Ride"] = 61.69, ["Neon|Fly|Ride"] = 104.99, ["Mega"] = 616.02, ["Mega|Ride"] = 311.05, ["Mega|Fly|Ride"] = 319.02}},
    ["rbxassetid://4115249264"] = {name = "Zombie Buffalo", prices = {["default"] = 177.19, ["Fly"] = 498.75, ["Ride"] = 157.5, ["Fly|Ride"] = 249.38, ["Neon"] = 706.13, ["Neon|Ride"] = 805.86, ["Neon|Fly|Ride"] = 788.9, ["Mega|Fly|Ride"] = 4011}},
    ["rbxassetid://8939633862"] = {name = "Salamander", prices = {["default"] = 2.1, ["Ride"] = 17.1, ["Fly|Ride"] = 57.17, ["Neon"] = 36.18, ["Neon|Ride"] = 36.3, ["Neon|Fly|Ride"] = 130.6, ["Mega"] = 177.65, ["Mega|Ride"] = 284.95, ["Mega|Fly|Ride"] = 304.56}},
    ["rbxassetid://7734902431"] = {name = "Halloween White Mummy Cat", prices = {["default"] = 2.63, ["Fly"] = 71.53, ["Ride"] = 26.25, ["Neon"] = 11.82, ["Neon|Ride"] = 273.26, ["Neon|Fly|Ride"] = 203.44, ["Mega"] = 138.75, ["Mega|Ride"] = 254.94, ["Mega|Fly|Ride"] = 393.1}},
    ["rbxassetid://115869632070663"] = {name = "Snowball Pug", prices = {["default"] = 32.33, ["Ride"] = 89.98, ["Fly|Ride"] = 196.88, ["Neon"] = 91.6, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 315, ["Mega"] = 307.13, ["Mega|Ride"] = 389.17, ["Mega|Fly|Ride"] = 413.04}},
    ["rbxassetid://8077189379"] = {name = "Husky", prices = {["default"] = 32.82, ["Ride"] = 84, ["Fly|Ride"] = 131.25, ["Neon"] = 362.92, ["Neon|Ride"] = 228.37, ["Neon|Fly|Ride"] = 341.56, ["Mega|Ride"] = 1050, ["Mega|Fly|Ride"] = 1083.95}},
    ["rbxassetid://98003529163435"] = {name = "Maine Coon", prices = {["default"] = 10.5, ["Ride"] = 60.4, ["Fly|Ride"] = 100.38, ["Neon"] = 36.3, ["Neon|Ride"] = 95.82, ["Neon|Fly|Ride"] = 142.74, ["Mega"] = 143.03, ["Mega|Fly"] = 474.92, ["Mega|Ride"] = 210, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://12488273089"] = {name = "Yellow-lipped Sea Krait", prices = {["default"] = 2.63, ["Ride"] = 15.75, ["Fly|Ride"] = 59.07, ["Neon"] = 6.57, ["Neon|Ride"] = 33.5, ["Mega|Fly|Ride"] = 252}},
    ["rbxassetid://96760582519875"] = {name = "Cozy Mistletroll", prices = {["default"] = 6.36, ["Ride"] = 36.75, ["Fly|Ride"] = 426.96, ["Neon"] = 23.05, ["Neon|Ride"] = 37.37, ["Neon|Fly|Ride"] = 136.49, ["Mega"] = 110.25, ["Mega|Fly"] = 284.95, ["Mega|Ride"] = 251.88, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://85229142142232"] = {name = "Bunny Swirl", prices = {["default"] = 59.07, ["Ride"] = 87.47, ["Fly|Ride"] = 183.75, ["Neon"] = 142.94, ["Neon|Ride"] = 239.96, ["Neon|Fly|Ride"] = 347.82, ["Mega"] = 471.19, ["Mega|Ride"] = 451.07, ["Mega|Fly|Ride"] = 544.69}},
    ["rbxassetid://121192022038625"] = {name = "Stygian Owl", prices = {["default"] = 3.29, ["Neon"] = 6.55, ["Neon|Fly"] = 66.94, ["Neon|Ride"] = 91.87, ["Neon|Fly|Ride"] = 211.84, ["Mega"] = 42, ["Mega|Ride"] = 118.01, ["Mega|Fly|Ride"] = 271.09}},
    ["rbxassetid://83732262844708"] = {name = "Pain au Chat", prices = {["default"] = 3.92, ["Ride"] = 211.95, ["Neon"] = 39.25, ["Neon|Ride"] = 711.93, ["Neon|Fly|Ride"] = 426.96, ["Mega"] = 206.07, ["Mega|Ride"] = 354.38, ["Mega|Fly|Ride"] = 384.21}},
    ["rbxassetid://12792506715"] = {name = "Goose", prices = {["default"] = 1370.25, ["Fly"] = 1850.78, ["Ride"] = 1312.5, ["Fly|Ride"] = 1443.75, ["Neon|Ride"] = 3281.25, ["Neon|Fly|Ride"] = 3279.94, ["Mega|Fly|Ride"] = 12780.21}},
    ["rbxassetid://12779257292"] = {name = "Pudding Cat", prices = {["default"] = 11.8, ["Ride"] = 50.77, ["Neon"] = 65.63, ["Neon|Ride"] = 157.99, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 281.53, ["Mega|Ride"] = 294, ["Mega|Fly|Ride"] = 339.94}},
    ["rbxassetid://83376259738301"] = {name = "Mrs. Whiskerpips", prices = {["default"] = 2.1, ["Ride"] = 27.75, ["Fly|Ride"] = 93.94, ["Neon"] = 10.5, ["Neon|Fly"] = 42.71, ["Neon|Ride"] = 39.01, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 100.33, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 153.41}},
    ["rbxassetid://110894046614323"] = {name = "Partridge", prices = {["default"] = 13.05, ["Ride"] = 70.82, ["Neon"] = 91.17, ["Mega"] = 422.63, ["Mega|Ride"] = 385.88, ["Mega|Fly|Ride"] = 426.89}},
    ["rbxassetid://114034119324343"] = {name = "Muskrat", prices = {["default"] = 2.1, ["Ride"] = 23.59, ["Fly|Ride"] = 78.75, ["Neon"] = 2.1, ["Neon|Ride"] = 20.29, ["Mega"] = 15.73, ["Mega|Ride"] = 63, ["Mega|Fly|Ride"] = 103.69}},
    ["rbxassetid://15547904644"] = {name = "Harp Seal", prices = {["default"] = 76.13, ["Ride"] = 114.23, ["Fly|Ride"] = 315.68, ["Neon"] = 325.5, ["Neon|Ride"] = 385.38, ["Neon|Fly|Ride"] = 511.88, ["Mega"] = 1049.97, ["Mega|Ride"] = 984.38, ["Mega|Fly|Ride"] = 984.38}},
    ["rbxassetid://14978702254"] = {name = "Scarecrow Cat", prices = {["default"] = 3.93, ["Fly"] = 28.84, ["Ride"] = 31.16, ["Fly|Ride"] = 131.25, ["Neon"] = 23.42, ["Neon|Ride"] = 84, ["Mega"] = 143.01, ["Mega|Ride"] = 220.82, ["Mega|Fly|Ride"] = 242.27}},
    ["rbxassetid://95871612352029"] = {name = "Cold Cube", prices = {["default"] = 2.63, ["Ride"] = 28.84, ["Neon"] = 9.19, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 114.63, ["Mega|Ride"] = 120.75, ["Mega|Fly|Ride"] = 415.42}},
    ["rbxassetid://114456035353449"] = {name = "Bauble Buddies", prices = {["default"] = 28.86, ["Fly"] = 78.75, ["Ride"] = 32.82, ["Fly|Ride"] = 242.3, ["Neon"] = 78.75, ["Neon|Ride"] = 149.44, ["Neon|Fly|Ride"] = 215.3, ["Mega"] = 308.7, ["Mega|Ride"] = 318.04, ["Mega|Fly|Ride"] = 392.44}},
    ["rbxassetid://15383967605"] = {name = "Gingerbread Mouse", prices = {["default"] = 2.63, ["Fly"] = 170.63, ["Ride"] = 20.77, ["Fly|Ride"] = 71.51, ["Neon"] = 35.44, ["Neon|Ride"] = 98.21, ["Neon|Fly|Ride"] = 170.79, ["Mega"] = 189.97, ["Mega|Ride"] = 150.94, ["Mega|Fly|Ride"] = 416.22}},
    ["rbxassetid://11767069383"] = {name = "Woolly Rhino", prices = {["default"] = 26.25, ["Neon"] = 399.1, ["Neon|Ride"] = 853.9, ["Neon|Fly|Ride"] = 889.23, ["Mega"] = 1312.5, ["Mega|Ride"] = 1019.2, ["Mega|Fly|Ride"] = 1384.27}},
    ["rbxassetid://95133623103638"] = {name = "Samoyed", prices = {["default"] = 3.89, ["Ride"] = 68.25, ["Neon"] = 13.12, ["Neon|Ride"] = 83.22, ["Neon|Fly|Ride"] = 138.77, ["Mega"] = 130.68, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 229.04}},
    ["rbxassetid://8071236757"] = {name = "St Bernard", prices = {["default"] = 3.92, ["Fly"] = 65.63, ["Ride"] = 19.69, ["Fly|Ride"] = 49.09, ["Neon"] = 52.5, ["Neon|Ride"] = 57.66, ["Neon|Fly|Ride"] = 113.15, ["Mega"] = 347.82, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://14276930615"] = {name = "Alley Cat", prices = {["default"] = 120.75, ["Ride"] = 140.32, ["Fly|Ride"] = 289.27, ["Neon"] = 540.46, ["Neon|Ride"] = 422.69, ["Neon|Fly|Ride"] = 564.38, ["Mega|Ride"] = 1680, ["Mega|Fly|Ride"] = 1838.11}},
    ["rbxassetid://6498256417"] = {name = "Dolphin", prices = {["default"] = 2.1, ["Ride"] = 21.36, ["Fly|Ride"] = 6562.5, ["Neon"] = 12.33, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 25.64, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 154.6, ["Mega|Ride"] = 100.37, ["Mega|Fly|Ride"] = 177.35}},
    ["rbxassetid://7734900468"] = {name = "Halloween White Skeleton Dog", prices = {["default"] = 2.63, ["Fly"] = 52.59, ["Ride"] = 21.88, ["Fly|Ride"] = 57.75, ["Neon"] = 23.61, ["Neon|Ride"] = 31.39, ["Neon|Fly|Ride"] = 105, ["Mega"] = 415.11, ["Mega|Ride"] = 185.71, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://9982202041"] = {name = "Poodle", prices = {["default"] = 2.1, ["Fly"] = 18.36, ["Ride"] = 15.75, ["Fly|Ride"] = 52.5, ["Neon"] = 2.1, ["Neon|Fly"] = 22.97, ["Neon|Ride"] = 14.43, ["Neon|Fly|Ride"] = 42.52, ["Mega"] = 10.47, ["Mega|Fly"] = 85.39, ["Mega|Ride"] = 28.84, ["Mega|Fly|Ride"] = 59.07}},
    ["rbxassetid://73671766703168"] = {name = "Pilot Gull", prices = {["default"] = 2.1, ["Fly"] = 38.57, ["Ride"] = 18.47, ["Neon"] = 3.29, ["Neon|Ride"] = 42.71, ["Neon|Fly|Ride"] = 77.32, ["Mega"] = 13.13, ["Mega|Fly"] = 85.39, ["Mega|Ride"] = 55.51, ["Mega|Fly|Ride"] = 143.03}},
    ["rbxassetid://14146127209"] = {name = "Indian Leopard", prices = {["default"] = 3.94, ["Fly"] = 133.85, ["Ride"] = 38.45, ["Neon"] = 11.81, ["Neon|Ride"] = 64.32, ["Mega"] = 147, ["Mega|Ride"] = 211.32, ["Mega|Fly|Ride"] = 426.89}},
    ["rbxassetid://113558592714438"] = {name = "Seabed Creeper", prices = {["default"] = 39.38, ["Ride"] = 143.04, ["Neon"] = 126, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 630, ["Mega"] = 461.43, ["Mega|Ride"] = 569.9, ["Mega|Fly|Ride"] = 591.25}},
    ["rbxassetid://4281674713"] = {name = "Bee", prices = {["default"] = 3.91, ["Fly"] = 17.07, ["Ride"] = 15.73, ["Fly|Ride"] = 35.44, ["Neon"] = 10.33, ["Neon|Fly"] = 36.3, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 52.19, ["Mega"] = 105, ["Mega|Fly"] = 213.46, ["Mega|Ride"] = 113.96, ["Mega|Fly|Ride"] = 149.13}},
    ["rbxassetid://5862774392"] = {name = "Bat", prices = {["default"] = 2.63, ["Fly"] = 27.57, ["Ride"] = 27.57, ["Fly|Ride"] = 58.47, ["Neon"] = 10.48, ["Neon|Fly"] = 39.16, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 59.01, ["Mega"] = 108.94, ["Mega|Fly"] = 185.71, ["Mega|Ride"] = 98.44, ["Mega|Fly|Ride"] = 211.32}},
    ["rbxassetid://18223359092"] = {name = "Birthday Butterfly 2024", prices = {["default"] = 5.2, ["Fly"] = 129.94, ["Ride"] = 26.25, ["Fly|Ride"] = 115.71, ["Neon"] = 7.87, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 132.37, ["Mega"] = 93.85, ["Mega|Fly"] = 213.47, ["Mega|Ride"] = 98.47, ["Mega|Fly|Ride"] = 184.58}},
    ["rbxassetid://17822765706"] = {name = "Pink Betta Fish", prices = {["default"] = 9.24, ["Fly"] = 65.63, ["Ride"] = 27.71, ["Fly|Ride"] = 85.32, ["Neon"] = 31.5, ["Neon|Ride"] = 92.09, ["Neon|Fly|Ride"] = 184.62, ["Mega"] = 221.5, ["Mega|Fly"] = 461.43, ["Mega|Ride"] = 375.67, ["Mega|Fly|Ride"] = 328.72}},
    ["rbxassetid://14146174264"] = {name = "Rock Pigeon", prices = {["default"] = 6.56, ["Neon"] = 36.3, ["Neon|Ride"] = 250.84, ["Mega"] = 548.63, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 616.02}},
    ["rbxassetid://11758575946"] = {name = "Water Moon Bear", prices = {["default"] = 2.1, ["Fly"] = 50.18, ["Ride"] = 18.15, ["Fly|Ride"] = 61.58, ["Neon"] = 10.5, ["Neon|Fly"] = 196.65, ["Neon|Ride"] = 56.44, ["Neon|Fly|Ride"] = 138.44, ["Mega"] = 212.36, ["Mega|Ride"] = 408.19, ["Mega|Fly|Ride"] = 314.84}},
    ["rbxassetid://6498256132"] = {name = "Seahorse", prices = {["default"] = 2.1, ["Ride"] = 15.96, ["Fly|Ride"] = 89.25, ["Neon"] = 15.74, ["Neon|Fly"] = 77.32, ["Neon|Ride"] = 35.78, ["Neon|Fly|Ride"] = 143.04, ["Mega"] = 128.07, ["Mega|Ride"] = 157.97, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://13664973582"] = {name = "Many Mackerel", prices = {["default"] = 174.57, ["Fly"] = 393.75, ["Ride"] = 223.69, ["Fly|Ride"] = 326.63, ["Neon"] = 1785, ["Neon|Ride"] = 880.46, ["Neon|Fly|Ride"] = 853.13, ["Mega|Fly|Ride"] = 3661.88}},
    ["rbxassetid://114806716799554"] = {name = "Ringmaster Gibbon", prices = {["default"] = 8.52, ["Fly|Ride"] = 106.75, ["Neon"] = 15.99, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 97.13, ["Mega|Ride"] = 308.02}},
    ["rbxassetid://14360917588"] = {name = "Magma Moose", prices = {["default"] = 3.94, ["Ride"] = 20.29, ["Fly|Ride"] = 72.59, ["Neon"] = 15.1, ["Neon|Ride"] = 57.66, ["Neon|Fly|Ride"] = 100.34, ["Mega"] = 141.75, ["Mega|Fly"] = 284.95, ["Mega|Ride"] = 195.56, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://18957942216"] = {name = "Starhopper", prices = {["default"] = 6.55, ["Fly|Ride"] = 143.04, ["Neon"] = 17.33, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 640.42, ["Mega"] = 276.87, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 935.17}},
    ["rbxassetid://3181727071"] = {name = "Puma", prices = {["default"] = 2.1, ["Fly"] = 23.49, ["Ride"] = 15.74, ["Fly|Ride"] = 34.47, ["Neon"] = 2.63, ["Neon|Fly"] = 21.36, ["Neon|Ride"] = 15.89, ["Neon|Fly|Ride"] = 31.49, ["Mega"] = 16.02, ["Mega|Fly"] = 84, ["Mega|Ride"] = 35.59, ["Mega|Fly|Ride"] = 101.07}},
    ["rbxassetid://4841039508"] = {name = "Rock", prices = {["default"] = 2.63, ["Fly"] = 44.6, ["Ride"] = 21, ["Fly|Ride"] = 91.65, ["Neon"] = 10.5, ["Neon|Ride"] = 33.37, ["Neon|Fly|Ride"] = 97.96, ["Mega"] = 141.48, ["Mega|Ride"] = 106.32, ["Mega|Fly|Ride"] = 170.63}},
    ["rbxassetid://94235745630523"] = {name = "Rainbow Trout", prices = {["default"] = 5.24, ["Ride"] = 65.63, ["Neon"] = 10.66, ["Neon|Ride"] = 283.92, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 28.88, ["Mega|Ride"] = 126, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://4440867249"] = {name = "Llama", prices = {["default"] = 72.19, ["Fly"] = 143.04, ["Ride"] = 85.32, ["Fly|Ride"] = 131.25, ["Neon|Fly|Ride"] = 443.63, ["Mega|Ride"] = 3559.17, ["Mega|Fly|Ride"] = 1693.69}},
    ["rbxassetid://11571113805"] = {name = "Bloodhound", prices = {["default"] = 6.45, ["Fly"] = 78.75, ["Ride"] = 26.55, ["Fly|Ride"] = 143.04, ["Neon"] = 10.68, ["Neon|Ride"] = 65.73, ["Neon|Fly|Ride"] = 100.34, ["Mega"] = 126.24, ["Mega|Ride"] = 177.19, ["Mega|Fly|Ride"] = 356.46}},
    ["rbxassetid://78423968285099"] = {name = "Wren", prices = {["default"] = 2.1, ["Fly|Ride"] = 128.1, ["Neon"] = 6.57, ["Neon|Fly|Ride"] = 518.05, ["Mega"] = 69.22, ["Mega|Fly"] = 1780.13, ["Mega|Ride"] = 125.99, ["Mega|Fly|Ride"] = 381.94}},
    ["rbxassetid://110871792705214"] = {name = "Burger Bear", prices = {["default"] = 52.5, ["Fly"] = 143.04, ["Ride"] = 71.46, ["Fly|Ride"] = 214.61, ["Neon"] = 125.99, ["Neon|Ride"] = 223.13, ["Neon|Fly|Ride"] = 335.75, ["Mega"] = 498.75, ["Mega|Ride"] = 569.9, ["Mega|Fly|Ride"] = 661.68}},
    ["rbxassetid://3181727637"] = {name = "Fennec Fox", prices = {["default"] = 2.1, ["Fly"] = 15.54, ["Ride"] = 14.44, ["Fly|Ride"] = 320.21, ["Neon"] = 2.1, ["Neon|Fly"] = 38.06, ["Neon|Ride"] = 16.88, ["Neon|Fly|Ride"] = 34.13, ["Mega"] = 19.22, ["Mega|Ride"] = 33.47, ["Mega|Fly|Ride"] = 65.63}},
    ["rbxassetid://115530716039589"] = {name = "Milk Choccybunny", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 62.31, ["Mega"] = 30.18, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 165.33}},
    ["rbxassetid://83001092186817"] = {name = "White Choccybunny", prices = {["default"] = 2.1, ["Ride"] = 39.38, ["Neon"] = 6.56, ["Neon|Ride"] = 69.28, ["Mega"] = 65.63, ["Mega|Ride"] = 113.81, ["Mega|Fly|Ride"] = 251.98}},
    ["rbxassetid://103795616446776"] = {name = "Waffle Wyrm", prices = {["default"] = 3.61, ["Fly"] = 45.94, ["Ride"] = 26.25, ["Fly|Ride"] = 120.75, ["Neon"] = 14.44, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 128.1, ["Mega"] = 80.06, ["Mega|Fly"] = 184.58, ["Mega|Ride"] = 123.38, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://9982358951"] = {name = "Orangutan", prices = {["default"] = 2.1, ["Ride"] = 13.13, ["Fly|Ride"] = 45.94, ["Neon"] = 2.1, ["Neon|Fly"] = 15.84, ["Neon|Ride"] = 24.57, ["Neon|Fly|Ride"] = 54.46, ["Mega"] = 14.3, ["Mega|Ride"] = 28.84, ["Mega|Fly|Ride"] = 104.99}},
    ["rbxassetid://129021417712364"] = {name = "Kage Crow", prices = {["default"] = 11.55, ["Ride"] = 42, ["Fly|Ride"] = 121.69, ["Neon"] = 42.72, ["Neon|Fly"] = 184.62, ["Neon|Ride"] = 114.13, ["Neon|Fly|Ride"] = 143.03, ["Mega|Ride"] = 426.89, ["Mega|Fly|Ride"] = 407.4}},
    ["rbxassetid://4849941238"] = {name = "Hedgehog", prices = {["default"] = 2100, ["Ride"] = 2231.25, ["Fly|Ride"] = 2283.75, ["Neon|Ride"] = 9606.1, ["Neon|Fly|Ride"] = 7612.5, ["Mega|Fly|Ride"] = 29881.97}},
    ["rbxassetid://4800190144"] = {name = "Ginger Cat", prices = {["default"] = 2.1, ["Fly"] = 28.84, ["Ride"] = 13.13, ["Fly|Ride"] = 39.38, ["Neon"] = 6.39, ["Neon|Fly"] = 61.92, ["Neon|Ride"] = 24.19, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 65.63, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 143.07}},
    ["rbxassetid://18119333909"] = {name = "Rodeo Bull", prices = {["default"] = 3.92, ["Neon"] = 17.73, ["Neon|Ride"] = 33.11, ["Neon|Fly|Ride"] = 230.76, ["Mega"] = 118.13, ["Mega|Ride"] = 328.13, ["Mega|Fly|Ride"] = 640.35}},
    ["rbxassetid://11837080223"] = {name = "Highland Cow", prices = {["default"] = 14.44, ["Ride"] = 20.29, ["Fly|Ride"] = 91.88, ["Neon"] = 84, ["Neon|Ride"] = 105, ["Mega"] = 380.63, ["Mega|Ride"] = 456.82, ["Mega|Fly|Ride"] = 504}},
    ["rbxassetid://14398816006"] = {name = "Rooster", prices = {["default"] = 32.82, ["Ride"] = 157.5, ["Neon"] = 138.75, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 711.93, ["Mega"] = 512.28, ["Mega|Ride"] = 532.88, ["Mega|Fly|Ride"] = 774.38}},
    ["rbxassetid://3409444089"] = {name = "Hyena", prices = {["default"] = 149.63, ["Fly"] = 283.42, ["Ride"] = 175.88, ["Fly|Ride"] = 327.69, ["Neon"] = 1152.6, ["Neon|Ride"] = 774.38, ["Neon|Fly|Ride"] = 742.88, ["Mega"] = 6403.28, ["Mega|Fly|Ride"] = 3045.39}},
    ["rbxassetid://127067345833475"] = {name = "Hummingbird", prices = {["default"] = 5.49, ["Ride"] = 31.5, ["Fly|Ride"] = 96.08, ["Neon"] = 30.01, ["Neon|Fly"] = 36.3, ["Neon|Ride"] = 451.5, ["Neon|Fly|Ride"] = 115.5, ["Mega"] = 511.21, ["Mega|Fly"] = 149.43, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://130497948875084"] = {name = "Marabou Stork", prices = {["default"] = 2.1, ["Ride"] = 64.05, ["Neon"] = 12.7, ["Mega"] = 79, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://127017727552531"] = {name = "Angus Calf", prices = {["default"] = 2.1, ["Ride"] = 71.37, ["Fly|Ride"] = 100.34, ["Neon"] = 6.4, ["Neon|Ride"] = 49.88, ["Neon|Fly|Ride"] = 105.67, ["Mega"] = 65.58, ["Mega|Fly"] = 154.6, ["Mega|Ride"] = 111.6, ["Mega|Fly|Ride"] = 207.06}},
    ["rbxassetid://12779130089"] = {name = "Sprout Snail", prices = {["default"] = 14.84, ["Neon"] = 327.69, ["Neon|Ride"] = 249.77, ["Mega|Ride"] = 524.02, ["Mega|Fly|Ride"] = 441}},
    ["rbxassetid://117824155556510"] = {name = "Princess Mare", prices = {["default"] = 2.1, ["Ride"] = 52.5, ["Neon"] = 2.1, ["Neon|Ride"] = 26.25, ["Mega"] = 16.52, ["Mega|Fly"] = 100.33, ["Mega|Ride"] = 100.33, ["Mega|Fly|Ride"] = 256.14}},
    ["rbxassetid://122766274014139"] = {name = "Gaelic Fae", prices = {["default"] = 78.75, ["Fly"] = 138.45, ["Ride"] = 124.69, ["Fly|Ride"] = 189, ["Neon"] = 452.82, ["Neon|Ride"] = 409.5, ["Neon|Fly|Ride"] = 426.96, ["Mega"] = 3937.5, ["Mega|Fly|Ride"] = 1689.39}},
    ["rbxassetid://17255807019"] = {name = "Weevil", prices = {["default"] = 2.1, ["Ride"] = 32.29, ["Neon"] = 6.41, ["Neon|Ride"] = 154.62, ["Neon|Fly|Ride"] = 285, ["Mega"] = 92.87}},
    ["rbxassetid://3743720235"] = {name = "Capybara", prices = {["default"] = 41.97, ["Ride"] = 82.83, ["Fly|Ride"] = 124.69, ["Neon"] = 339.94, ["Neon|Ride"] = 557.52, ["Neon|Fly|Ride"] = 541.16, ["Mega"] = 1850.57, ["Mega|Ride"] = 2846.27, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://106815320234576"] = {name = "Ehecatl", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 17.07, ["Fly|Ride"] = 71.28, ["Neon"] = 3.42, ["Neon|Fly"] = 80.78, ["Neon|Ride"] = 39.38, ["Mega"] = 28.87, ["Mega|Ride"] = 136.13, ["Mega|Fly|Ride"] = 194.92}},
    ["rbxassetid://110449571836616"] = {name = "Irish Setter", prices = {["default"] = 2.1, ["Ride"] = 31.16, ["Neon"] = 17.31, ["Neon|Fly|Ride"] = 285, ["Mega"] = 64.32, ["Mega|Ride"] = 184.96, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://93751644677101"] = {name = "Winter Doe", prices = {["default"] = 4.97, ["Fly"] = 77.32, ["Ride"] = 26.25, ["Fly|Ride"] = 157.5, ["Neon"] = 31.34, ["Neon|Fly"] = 291.38, ["Neon|Ride"] = 44.63, ["Neon|Fly|Ride"] = 285, ["Mega"] = 107.63, ["Mega|Ride"] = 306.3, ["Mega|Fly|Ride"] = 308.02}},
    ["rbxassetid://90667836208550"] = {name = "Munchkin Cat", prices = {["default"] = 383.45, ["Ride"] = 524.08, ["Fly|Ride"] = 564.38, ["Neon"] = 1025.07, ["Neon|Ride"] = 1063.13, ["Neon|Fly|Ride"] = 1260, ["Mega"] = 3173.91, ["Mega|Ride"] = 2756.25, ["Mega|Fly|Ride"] = 3248}},
    ["rbxassetid://3743734696"] = {name = "Rhino", prices = {["default"] = 31.16, ["Ride"] = 45.86, ["Fly|Ride"] = 101.3, ["Neon"] = 154.62, ["Neon|Ride"] = 186.38, ["Neon|Fly|Ride"] = 211.35, ["Mega"] = 1082.17, ["Mega|Ride"] = 682.5, ["Mega|Fly|Ride"] = 766.61}},
    ["rbxassetid://7734928397"] = {name = "Halloween Blue Scorpion", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 19.69, ["Fly|Ride"] = 91.88, ["Neon"] = 6.57, ["Neon|Ride"] = 19.23, ["Neon|Fly|Ride"] = 118.47, ["Mega"] = 42, ["Mega|Ride"] = 68.25, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://116859365721104"] = {name = "Shadow Dragon Ducky", prices = {["default"] = 6.57, ["Fly"] = 109.95, ["Ride"] = 28.88, ["Fly|Ride"] = 157.6, ["Neon"] = 30.19, ["Neon|Fly"] = 123.46, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 149.63, ["Mega"] = 232, ["Mega|Fly"] = 855.75, ["Mega|Ride"] = 253.32, ["Mega|Fly|Ride"] = 358.46}},
    ["rbxassetid://6060991084"] = {name = "Musk Ox", prices = {["default"] = 5.25, ["Fly"] = 21.36, ["Ride"] = 17.26, ["Fly|Ride"] = 106.75, ["Neon"] = 52.49, ["Neon|Ride"] = 426.96, ["Neon|Fly|Ride"] = 154.6, ["Mega"] = 276.87, ["Mega|Ride"] = 284.95, ["Mega|Fly|Ride"] = 357.53}},
    ["rbxassetid://119284351481681"] = {name = "Violet Friend", prices = {["default"] = 3.92, ["Neon"] = 15.99, ["Mega"] = 55, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 511.88}},
    ["rbxassetid://10971808356"] = {name = "Basilisk", prices = {["default"] = 2.63, ["Fly"] = 86.63, ["Ride"] = 17.07, ["Fly|Ride"] = 55.13, ["Neon"] = 11.63, ["Neon|Ride"] = 65.58, ["Mega"] = 199.59, ["Mega|Ride"] = 341.83}},
    ["rbxassetid://3744706727"] = {name = "Platypus", prices = {["default"] = 104.99, ["Ride"] = 112.88, ["Fly|Ride"] = 157.5, ["Neon|Ride"] = 527.63, ["Neon|Fly|Ride"] = 787.5, ["Mega|Fly|Ride"] = 2846.27}},
    ["rbxassetid://12480556316"] = {name = "Black Macaque", prices = {["default"] = 21, ["Ride"] = 210, ["Neon"] = 150.01, ["Neon|Ride"] = 208.15, ["Mega|Ride"] = 426.89, ["Mega|Fly|Ride"] = 711.84}},
    ["rbxassetid://4849941000"] = {name = "Dalmatian", prices = {["default"] = 1876.87, ["Fly"] = 2295.74, ["Ride"] = 1890, ["Fly|Ride"] = 2022.48, ["Neon"] = 12808.11, ["Neon|Fly|Ride"] = 4667.25, ["Mega|Fly|Ride"] = 19743.45}},
    ["rbxassetid://139319822015938"] = {name = "Sea Skeleton Panda", prices = {["default"] = 2.1, ["Fly"] = 65625, ["Ride"] = 22.32, ["Fly|Ride"] = 42.57, ["Neon"] = 10.01, ["Neon|Ride"] = 59.05, ["Neon|Fly|Ride"] = 186.8, ["Mega"] = 54.85, ["Mega|Fly"] = 786.19, ["Mega|Ride"] = 80.07, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://104838807480936"] = {name = "Winter Fawn", prices = {["default"] = 5.81, ["Ride"] = 44.05, ["Neon"] = 21, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 157.99, ["Mega"] = 95.82, ["Mega|Ride"] = 113.93, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://100705885132301"] = {name = "Cabbit", prices = {["default"] = 1207.5, ["Fly"] = 1526.27, ["Ride"] = 1115.63, ["Fly|Ride"] = 1169.44, ["Neon"] = 4028.17, ["Neon|Ride"] = 4028.17, ["Neon|Fly|Ride"] = 3543.75, ["Mega"] = 16920.32, ["Mega|Ride"] = 16160.82, ["Mega|Fly|Ride"] = 12677.44}},
    ["rbxassetid://12480406935"] = {name = "Binturong", prices = {["default"] = 43.84, ["Ride"] = 74.73, ["Neon"] = 271.42, ["Neon|Ride"] = 708.42, ["Neon|Fly|Ride"] = 746.48, ["Mega"] = 763.88, ["Mega|Ride"] = 654.94, ["Mega|Fly|Ride"] = 761.25}},
    ["rbxassetid://73245262062822"] = {name = "Prism Snake", prices = {["default"] = 3.81, ["Ride"] = 42.71, ["Fly|Ride"] = 426.96, ["Neon"] = 13.12, ["Mega"] = 241.21, ["Mega|Ride"] = 223.81, ["Mega|Fly|Ride"] = 360.29}},
    ["rbxassetid://113717425344888"] = {name = "Magpie", prices = {["default"] = 2.1, ["Ride"] = 32.82, ["Neon"] = 2.63, ["Neon|Fly"] = 60.01, ["Neon|Ride"] = 32.82, ["Mega"] = 19.69, ["Mega|Ride"] = 68.25}},
    ["rbxassetid://10318105900"] = {name = "Purple Butterfly", prices = {["default"] = 117.8, ["Ride"] = 144.82, ["Fly|Ride"] = 143.04, ["Neon"] = 617.27, ["Neon|Fly|Ride"] = 1064.97, ["Mega"] = 8537.71, ["Mega|Fly|Ride"] = 2307.12}},
    ["rbxassetid://95049698731940"] = {name = "Throwback Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15503941919"] = {name = "Arctic Hare", prices = {["default"] = 4.56, ["Ride"] = 79.01, ["Neon"] = 17.82, ["Neon|Ride"] = 76.13, ["Neon|Fly|Ride"] = 154.62, ["Mega"] = 141.1, ["Mega|Ride"] = 222, ["Mega|Fly|Ride"] = 426.89}},
    ["rbxassetid://10274421272"] = {name = "Royal Corgi", prices = {["default"] = 143.04, ["Neon"] = 583.85, ["Neon|Ride"] = 498.75, ["Neon|Fly|Ride"] = 660.71, ["Mega"] = 3017.44, ["Mega|Ride"] = 2493.75, ["Mega|Fly|Ride"] = 1732.5}},
    ["rbxassetid://13978968837"] = {name = "Bird of Paradise", prices = {["default"] = 8.52, ["Fly"] = 98.44, ["Ride"] = 39.38, ["Neon"] = 62.19, ["Neon|Ride"] = 70.35, ["Mega"] = 110.24, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://3261465850"] = {name = "Pink Cat", prices = {["default"] = 258.56, ["Fly"] = 320.21, ["Ride"] = 303.47, ["Fly|Ride"] = 288.75, ["Neon|Ride"] = 1060.31, ["Neon|Fly|Ride"] = 852.03, ["Mega|Fly|Ride"] = 4614.23}},
    ["rbxassetid://8969010905"] = {name = "Red Fox", prices = {["default"] = 4.19, ["Fly"] = 32.82, ["Ride"] = 17.07, ["Fly|Ride"] = 588, ["Neon"] = 71.53, ["Neon|Ride"] = 67.26, ["Mega"] = 228.4, ["Mega|Ride"] = 209.99, ["Mega|Fly|Ride"] = 333.38}},
    ["rbxassetid://3181728128"] = {name = "Red Panda", prices = {["default"] = 2.1, ["Fly"] = 15.73, ["Ride"] = 16.02, ["Fly|Ride"] = 39.38, ["Neon"] = 3.56, ["Neon|Fly"] = 30.19, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 49.88, ["Mega"] = 38.06, ["Mega|Ride"] = 50.17, ["Mega|Fly|Ride"] = 114.19}},
    ["rbxassetid://13077769577"] = {name = "Pelican", prices = {["default"] = 1038.28, ["Fly"] = 1423.85, ["Ride"] = 984.38, ["Fly|Ride"] = 918.75, ["Neon"] = 4461.55, ["Neon|Fly|Ride"] = 6154.1, ["Mega|Fly|Ride"] = 17474.56}},
    ["rbxassetid://115281603518501"] = {name = "DJ Snooze", prices = {["default"] = 3.81, ["Ride"] = 53.06, ["Neon"] = 16.96, ["Neon|Ride"] = 92.31, ["Mega"] = 85.32, ["Mega|Ride"] = 359.41, ["Mega|Fly|Ride"] = 308.02}},
    ["rbxassetid://111847888001946"] = {name = "Choco Penguin", prices = {["default"] = 4.64, ["Fly"] = 100.32, ["Ride"] = 28.88, ["Fly|Ride"] = 98.21, ["Neon"] = 14.44, ["Neon|Fly"] = 127.02, ["Neon|Ride"] = 45.91, ["Neon|Fly|Ride"] = 105, ["Mega"] = 129.93, ["Mega|Ride"] = 189.97, ["Mega|Fly|Ride"] = 281.04}},
    ["rbxassetid://4621220487"] = {name = "Panda", prices = {["default"] = 30.18, ["Fly"] = 39.38, ["Ride"] = 36.21, ["Fly|Ride"] = 72.65, ["Neon|Fly"] = 12600, ["Neon|Ride"] = 116.82, ["Neon|Fly|Ride"] = 190.32, ["Mega|Ride"] = 768.42, ["Mega|Fly|Ride"] = 640.5}},
    ["rbxassetid://12917347184"] = {name = "Flower Power Duckling", prices = {["default"] = 13.13, ["Fly"] = 65.63, ["Ride"] = 34.13, ["Fly|Ride"] = 52.5, ["Neon"] = 52.5, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 223.84, ["Mega"] = 422.63, ["Mega|Ride"] = 426.89, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://93775555430694"] = {name = "Pumpkin Friend", prices = {["default"] = 31.82, ["Ride"] = 62.31, ["Fly|Ride"] = 509.23, ["Neon"] = 65.63, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 656.25, ["Mega|Ride"] = 494.82, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://83317902236850"] = {name = "Kakapo", prices = {["default"] = 2.1, ["Ride"] = 98.43, ["Fly|Ride"] = 154.62, ["Neon"] = 2.1, ["Neon|Ride"] = 91.1, ["Mega"] = 16.02, ["Mega|Ride"] = 108.94, ["Mega|Fly|Ride"] = 153.7}},
    ["rbxassetid://5862774043"] = {name = "Ghost Bunny", prices = {["default"] = 31.49, ["Fly"] = 52.5, ["Ride"] = 43.58, ["Fly|Ride"] = 92.32, ["Neon"] = 245.74, ["Neon|Fly"] = 288.75, ["Neon|Ride"] = 250.69, ["Neon|Fly|Ride"] = 270.38, ["Mega"] = 3415.1, ["Mega|Fly|Ride"] = 951.09}},
    ["rbxassetid://10639131895"] = {name = "Spider Crab", prices = {["default"] = 2.63, ["Fly"] = 748.72, ["Ride"] = 18.52, ["Fly|Ride"] = 105, ["Neon"] = 21, ["Neon|Ride"] = 78.64, ["Mega"] = 461.43, ["Mega|Ride"] = 1814.28}},
    ["rbxassetid://10193736072"] = {name = "Red Crowned Crane", prices = {["default"] = 2.1, ["Fly"] = 49.12, ["Ride"] = 18.36, ["Fly|Ride"] = 31.16, ["Neon"] = 49.88, ["Neon|Ride"] = 64.32, ["Mega"] = 538.73, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://13804047294"] = {name = "Arctic Tern", prices = {["default"] = 2.63, ["Ride"] = 61.69, ["Neon"] = 44.58, ["Neon|Fly|Ride"] = 530.74, ["Mega"] = 210, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://14883937353"] = {name = "Ghost Dog", prices = {["default"] = 19.59, ["Fly"] = 131.25, ["Ride"] = 46.08, ["Fly|Ride"] = 533.69, ["Neon"] = 120.63, ["Neon|Ride"] = 211.3, ["Neon|Fly|Ride"] = 298.87, ["Mega"] = 569.9, ["Mega|Ride"] = 459.36, ["Mega|Fly|Ride"] = 529.19}},
    ["rbxassetid://103241919688695"] = {name = "2025 Birthday Butterfly", prices = {["default"] = 16.02, ["Neon"] = 17.28, ["Neon|Ride"] = 78.75, ["Mega"] = 123.38}},
    ["rbxassetid://86594144838863"] = {name = "Tree Frog", prices = {["default"] = 2.1, ["Ride"] = 26.24, ["Neon"] = 2.63, ["Neon|Ride"] = 24.33, ["Mega"] = 13.13, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://99048375832409"] = {name = "Shih Tzu", prices = {["default"] = 2.1, ["Fly"] = 34.13, ["Ride"] = 39.38, ["Neon"] = 2.63, ["Neon|Ride"] = 31.5, ["Mega"] = 10.5, ["Mega|Ride"] = 39.48, ["Mega|Fly|Ride"] = 115.5}},
    ["rbxassetid://6998403122"] = {name = "Kirin", prices = {["default"] = 2.1, ["Fly"] = 29.6, ["Ride"] = 18.38, ["Fly|Ride"] = 59.01, ["Neon"] = 11.64, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 20.72, ["Neon|Fly|Ride"] = 101.55, ["Mega"] = 32.82, ["Mega|Ride"] = 64.04, ["Mega|Fly|Ride"] = 111.57}},
    ["rbxassetid://15930472964"] = {name = "Gila Monster", prices = {["default"] = 2.63, ["Ride"] = 28.88, ["Fly|Ride"] = 5192.04, ["Neon"] = 4.29, ["Mega"] = 185.71, ["Mega|Ride"] = 437.07}},
    ["rbxassetid://5721843144"] = {name = "Dilophosaurus", prices = {["default"] = 2.1, ["Fly"] = 19.66, ["Ride"] = 15.99, ["Fly|Ride"] = 49.88, ["Neon"] = 15.74, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 106.75, ["Mega"] = 192.11, ["Mega|Fly|Ride"] = 278.25}},
    ["rbxassetid://109520235810036"] = {name = "Mini Schnauzer", prices = {["default"] = 60.38, ["Ride"] = 117.91, ["Fly|Ride"] = 533.69, ["Neon"] = 143.04, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 492.19, ["Mega"] = 711.84, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 780.15}},
    ["rbxassetid://3181728229"] = {name = "Snow Cat", prices = {["default"] = 2.1, ["Fly"] = 17.33, ["Ride"] = 18.38, ["Fly|Ride"] = 133.88, ["Neon"] = 2.1, ["Neon|Fly"] = 23.49, ["Neon|Ride"] = 20.71, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 19.69, ["Mega|Fly"] = 42.71, ["Mega|Ride"] = 53.08, ["Mega|Fly|Ride"] = 113.67}},
    ["rbxassetid://4506925747"] = {name = "Wolf", prices = {["default"] = 5.92, ["Fly"] = 57.66, ["Ride"] = 17.07, ["Fly|Ride"] = 71.49, ["Neon"] = 34.44, ["Neon|Fly"] = 49.88, ["Neon|Ride"] = 45.89, ["Neon|Fly|Ride"] = 114.22, ["Mega"] = 523.69, ["Mega|Ride"] = 196.87, ["Mega|Fly|Ride"] = 354.38}},
    ["rbxassetid://5862774473"] = {name = "Albino Bat", prices = {["default"] = 9.18, ["Fly"] = 31.16, ["Ride"] = 23.63, ["Fly|Ride"] = 74.55, ["Neon"] = 59.06, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 100.44, ["Mega"] = 461.43, ["Mega|Ride"] = 313.69, ["Mega|Fly|Ride"] = 399.15}},
    ["rbxassetid://14978701751"] = {name = "Scarecrow", prices = {["default"] = 4.08, ["Fly"] = 140.43, ["Ride"] = 39.38, ["Fly|Ride"] = 65.63, ["Neon"] = 8.56, ["Neon|Fly"] = 77.32, ["Neon|Ride"] = 55.52, ["Mega"] = 177.19, ["Mega|Ride"] = 181.01, ["Mega|Fly|Ride"] = 143.03}},
    ["rbxassetid://10235589000"] = {name = "Corgi", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 16.02, ["Fly|Ride"] = 49.12, ["Neon"] = 3.62, ["Neon|Fly"] = 60.9, ["Neon|Ride"] = 20.77, ["Neon|Fly|Ride"] = 85.22, ["Mega"] = 59.07, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 53.82, ["Mega|Fly|Ride"] = 151.13}},
    ["rbxassetid://103710623311342"] = {name = "Ghost Chick", prices = {["default"] = 3.93, ["Ride"] = 28.84, ["Neon"] = 14.44, ["Neon|Ride"] = 62.31, ["Neon|Fly|Ride"] = 213.48, ["Mega"] = 94.5, ["Mega|Fly"] = 735, ["Mega|Ride"] = 141.75, ["Mega|Fly|Ride"] = 147}},
    ["rbxassetid://4440866423"] = {name = "Cow", prices = {["default"] = 1017.19, ["Fly"] = 1246.88, ["Ride"] = 1152.37, ["Fly|Ride"] = 1155, ["Neon|Ride"] = 2700.36, ["Neon|Fly|Ride"] = 2628.94, ["Mega|Fly|Ride"] = 6562.5}},
    ["rbxassetid://15093139154"] = {name = "Slime", prices = {["default"] = 56.44, ["Ride"] = 105, ["Fly|Ride"] = 184.63, ["Neon"] = 262.5, ["Neon|Ride"] = 522.38, ["Neon|Fly|Ride"] = 470.72, ["Mega"] = 853.13, ["Mega|Fly|Ride"] = 1141.88}},
    ["rbxassetid://82170828935980"] = {name = "Dracula Fish", prices = {["default"] = 2.1, ["Fly"] = 62.98, ["Ride"] = 131.25, ["Neon"] = 5.13, ["Neon|Ride"] = 75.66, ["Neon|Fly|Ride"] = 315, ["Mega"] = 34.13, ["Mega|Fly"] = 196.88, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 569.9}},
    ["rbxassetid://11109302289"] = {name = "Zombie Wolf", prices = {["default"] = 28.88, ["Ride"] = 60.85, ["Fly|Ride"] = 154.62, ["Neon"] = 166.69, ["Neon|Ride"] = 208.69, ["Neon|Fly|Ride"] = 541.16, ["Mega"] = 860.19, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://15369729071"] = {name = "Nutcracker Squirrel", prices = {["default"] = 6.57, ["Ride"] = 27.29, ["Neon"] = 26.73, ["Neon|Ride"] = 57.66, ["Neon|Fly|Ride"] = 230.76, ["Mega"] = 128.63, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 1067.22}},
    ["rbxassetid://9800792849"] = {name = "Goat", prices = {["default"] = 266.44, ["Fly"] = 922.91, ["Ride"] = 301.88, ["Fly|Ride"] = 349.13, ["Neon|Ride"] = 1273.13, ["Neon|Fly|Ride"] = 1295.36, ["Mega|Fly|Ride"] = 3936.19}},
    ["rbxassetid://12509687499"] = {name = "Banded Palm Civet", prices = {["default"] = 2.63, ["Ride"] = 52.5, ["Neon"] = 58.85, ["Mega"] = 85.39, ["Mega|Fly"] = 284.95, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 1311.19}},
    ["rbxassetid://10381386150"] = {name = "Rhino Beetle", prices = {["default"] = 2.63, ["Neon"] = 105, ["Mega|Ride"] = 100.33}},
    ["rbxassetid://130734656883878"] = {name = "Merry Mistletroll", prices = {["default"] = 14.43, ["Fly"] = 39.38, ["Ride"] = 91.88, ["Fly|Ride"] = 170.79, ["Neon"] = 76, ["Neon|Ride"] = 212.42, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 633.93, ["Mega|Ride"] = 463.18, ["Mega|Fly|Ride"] = 412.13}},
    ["rbxassetid://15923337068"] = {name = "Oryx", prices = {["default"] = 2.1, ["Ride"] = 70.88, ["Neon"] = 17.1, ["Mega"] = 199.84, ["Mega|Ride"] = 461.43}},
    ["rbxassetid://6245080365"] = {name = "Ox", prices = {["default"] = 2.1, ["Fly"] = 15.79, ["Ride"] = 12.65, ["Fly|Ride"] = 32.69, ["Neon"] = 3.83, ["Neon|Fly"] = 29.58, ["Neon|Ride"] = 17.1, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 17.31, ["Mega|Ride"] = 40.69, ["Mega|Fly|Ride"] = 134.22}},
    ["rbxassetid://13810870050"] = {name = "African Wild Dog", prices = {["default"] = 4981.3, ["Ride"] = 4067.44, ["Fly|Ride"] = 4483.88, ["Neon"] = 32020.27, ["Neon|Fly|Ride"] = 22050, ["Mega|Fly|Ride"] = 56917.67}},
    ["rbxassetid://12596400214"] = {name = "Goldfish", prices = {["default"] = 11.95, ["Ride"] = 308.03, ["Neon"] = 100.11, ["Mega"] = 276.29, ["Mega|Ride"] = 341.53, ["Mega|Fly|Ride"] = 432.48}},
    ["rbxassetid://4736656915"] = {name = "Australian Kelpie", prices = {["default"] = 2.1, ["Fly"] = 33.08, ["Ride"] = 18.47, ["Fly|Ride"] = 74.06, ["Neon"] = 12.86, ["Neon|Fly"] = 46.16, ["Neon|Ride"] = 30.28, ["Neon|Fly|Ride"] = 59.07, ["Mega"] = 140.89, ["Mega|Ride"] = 143.03, ["Mega|Fly|Ride"] = 203.44}},
    ["rbxassetid://3743711305"] = {name = "Crocodile", prices = {["default"] = 393.74, ["Fly"] = 840, ["Ride"] = 433.13, ["Fly|Ride"] = 525, ["Neon"] = 1492.96, ["Neon|Ride"] = 1387.56, ["Neon|Fly|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 5779.31}},
    ["rbxassetid://74373220330198"] = {name = "Officer Gibbon", prices = {["default"] = 8.56, ["Ride"] = 52.5, ["Neon"] = 21, ["Neon|Ride"] = 291.38, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 78.75, ["Mega|Ride"] = 195.57, ["Mega|Fly|Ride"] = 577.5}},
    ["rbxassetid://18508184138"] = {name = "Peregrine Falcon", prices = {["default"] = 6.57, ["Neon"] = 42.6, ["Neon|Fly"] = 143.04, ["Neon|Ride"] = 143.04, ["Neon|Fly|Ride"] = 14231.96, ["Mega"] = 196.88, ["Mega|Ride"] = 360.94, ["Mega|Fly|Ride"] = 639.28}},
    ["rbxassetid://92389214029179"] = {name = "Kaijunior", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 2.63, ["Neon|Ride"] = 101.07, ["Neon|Fly|Ride"] = 109.94, ["Mega"] = 32.82, ["Mega|Ride"] = 58.97, ["Mega|Fly|Ride"] = 215.73}},
    ["rbxassetid://3409443986"] = {name = "Flamingo", prices = {["default"] = 649.69, ["Ride"] = 652.32, ["Fly|Ride"] = 733.69, ["Neon|Ride"] = 3385.1, ["Neon|Fly|Ride"] = 2205, ["Mega|Fly|Ride"] = 8751.75}},
    ["rbxassetid://126933432685319"] = {name = "Cattuccino", prices = {["default"] = 3.75, ["Ride"] = 61.92, ["Neon"] = 18.38, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 103.69, ["Mega|Ride"] = 122.74, ["Mega|Fly|Ride"] = 259.39}},
    ["rbxassetid://11631390464"] = {name = "Ermine", prices = {["default"] = 2.63, ["Fly"] = 85.4, ["Ride"] = 59.07, ["Fly|Ride"] = 62.31, ["Neon"] = 19.67, ["Neon|Ride"] = 62.99, ["Neon|Fly|Ride"] = 106.75, ["Mega"] = 175.04, ["Mega|Ride"] = 189.31, ["Mega|Fly|Ride"] = 316.16}},
    ["rbxassetid://4708551221"] = {name = "Emu", prices = {["default"] = 2.1, ["Ride"] = 20.29, ["Fly|Ride"] = 40.61, ["Neon"] = 11.7, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 84, ["Mega"] = 120.62, ["Mega|Fly|Ride"] = 200.82}},
    ["rbxassetid://16088266364"] = {name = "Burning Bunny", prices = {["default"] = 23.98, ["Ride"] = 50.78, ["Fly|Ride"] = 285, ["Neon"] = 459.38, ["Neon|Fly"] = 356.51, ["Neon|Ride"] = 143.04, ["Neon|Fly|Ride"] = 525, ["Mega"] = 478.73, ["Mega|Ride"] = 426.89, ["Mega|Fly|Ride"] = 681.97}},
    ["rbxassetid://80832101513100"] = {name = "2026 Birthday Butterfly", prices = {["default"] = 2.1, ["Fly"] = 164.38, ["Fly|Ride"] = 262.5, ["Neon"] = 3.76, ["Neon|Fly|Ride"] = 319.15, ["Mega"] = 22.84, ["Mega|Ride"] = 115.27, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://14639007389"] = {name = "Caterpillar", prices = {["default"] = 330.75, ["Ride"] = 461.51, ["Fly|Ride"] = 656.25, ["Neon"] = 2966.25, ["Neon|Ride"] = 2675.85, ["Neon|Fly|Ride"] = 2362.5, ["Mega|Ride"] = 8997.72, ["Mega|Fly|Ride"] = 7350}},
    ["rbxassetid://82920146813845"] = {name = "Little Lamb", prices = {["default"] = 2.1, ["Ride"] = 53.24, ["Neon"] = 6.41, ["Neon|Ride"] = 48.38, ["Mega"] = 53.82, ["Mega|Ride"] = 145.68, ["Mega|Fly|Ride"] = 255.94}},
    ["rbxassetid://96424154406922"] = {name = "Crimson Cape", prices = {["default"] = 2.1, ["Ride"] = 25.33, ["Neon"] = 3.76, ["Neon|Ride"] = 141.75, ["Mega"] = 27.57, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://109008428989602"] = {name = "Pangolin", prices = {["default"] = 2.1, ["Ride"] = 29.96, ["Neon"] = 3.82, ["Neon|Ride"] = 57.64, ["Mega"] = 25.68, ["Mega|Fly"] = 104.61, ["Mega|Ride"] = 59.01, ["Mega|Fly|Ride"] = 232.67}},
    ["rbxassetid://16722909218"] = {name = "Floral Eggy", prices = {["default"] = 2.61, ["Ride"] = 68.25, ["Fly|Ride"] = 106.75, ["Neon"] = 14.18}},
    ["rbxassetid://76735046136809"] = {name = "Frostbite Cub", prices = {["default"] = 30.54, ["Ride"] = 42, ["Fly|Ride"] = 168.47, ["Neon"] = 85.23, ["Neon|Ride"] = 125.89, ["Neon|Fly|Ride"] = 335.35, ["Mega"] = 393.75, ["Mega|Ride"] = 392.44, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://15684947715"] = {name = "Quokka", prices = {["default"] = 17.07, ["Ride"] = 98.44, ["Fly|Ride"] = 228.43, ["Neon"] = 28.84, ["Neon|Fly"] = 213.48, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 390.13, ["Mega|Ride"] = 481.34, ["Mega|Fly|Ride"] = 634.47}},
    ["rbxassetid://5721843001"] = {name = "Deinonychus", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 15.74, ["Fly|Ride"] = 39.38, ["Neon"] = 18.04, ["Neon|Ride"] = 23.18, ["Neon|Fly|Ride"] = 68.81, ["Mega"] = 306.48, ["Mega|Ride"] = 143.03, ["Mega|Fly|Ride"] = 267.88}},
    ["rbxassetid://16999461770"] = {name = "Inmate Capuchin Monkey", prices = {["default"] = 10.17, ["Ride"] = 45.19, ["Neon"] = 213.48, ["Mega"] = 415.29}},
    ["rbxassetid://119664699815373"] = {name = "Frozen Penguin", prices = {["default"] = 2.1, ["Ride"] = 25.64, ["Fly|Ride"] = 259.88, ["Neon"] = 9.19, ["Neon|Ride"] = 46.16, ["Mega"] = 83.34, ["Mega|Ride"] = 105.67, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://5067924307"] = {name = "Business Monkey", prices = {["default"] = 22.32, ["Ride"] = 26.25, ["Fly|Ride"] = 78.75, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 210, ["Mega"] = 1050, ["Mega|Ride"] = 583.77, ["Mega|Fly|Ride"] = 681.97}},
    ["rbxassetid://126192643157832"] = {name = "Manta Ray", prices = {["default"] = 48.15, ["Neon"] = 131.25, ["Neon|Ride"] = 341.56, ["Mega"] = 639.19, ["Mega|Ride"] = 655.29, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://4440866911"] = {name = "Silly Duck", prices = {["default"] = 52.49, ["Fly"] = 100.34, ["Ride"] = 94.5, ["Fly|Ride"] = 126, ["Neon"] = 262.5, ["Neon|Ride"] = 314.88, ["Neon|Fly|Ride"] = 328.13, ["Mega|Ride"] = 1298.09, ["Mega|Fly|Ride"] = 1278.16}},
    ["rbxassetid://110544962124445"] = {name = "Cake Friend", prices = {["default"] = 62.99, ["Fly"] = 143.04, ["Ride"] = 105, ["Fly|Ride"] = 157.5, ["Neon"] = 170.5, ["Neon|Ride"] = 240.74, ["Neon|Fly|Ride"] = 493.82, ["Mega"] = 582.71, ["Mega|Ride"] = 633.93, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://16127157068"] = {name = "Rice Cake Rabbit", prices = {["default"] = 26.25, ["Ride"] = 93.85, ["Neon"] = 78.75, ["Neon|Ride"] = 251.99, ["Mega"] = 567.77, ["Mega|Ride"] = 623.27, ["Mega|Fly|Ride"] = 694.45}},
    ["rbxassetid://7734900613"] = {name = "Halloween Evil Dachshund", prices = {["default"] = 3.93, ["Fly"] = 53.38, ["Ride"] = 28.84, ["Fly|Ride"] = 105, ["Neon"] = 49.41, ["Neon|Fly"] = 420, ["Neon|Ride"] = 36.3, ["Mega"] = 393.75, ["Mega|Ride"] = 426.85, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://9664282145"] = {name = "Robot", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 15.75, ["Fly|Ride"] = 52.5, ["Neon"] = 3.29, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 27.57, ["Mega|Ride"] = 54.22, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://3261465791"] = {name = "Pink Egg", prices = {["default"] = 874.13}},
    ["rbxassetid://126725051633301"] = {name = "Headless Horse", prices = {["default"] = 24.94, ["Ride"] = 45.94, ["Fly|Ride"] = 210, ["Neon"] = 110.25, ["Neon|Ride"] = 118.11, ["Neon|Fly|Ride"] = 200.76, ["Mega"] = 393.75, ["Mega|Ride"] = 518.44, ["Mega|Fly|Ride"] = 541.02}},
    ["rbxassetid://88554799028713"] = {name = "Sneak Weasel", prices = {["default"] = 2.1, ["Ride"] = 28.84, ["Neon"] = 3.93, ["Neon|Ride"] = 33.11, ["Neon|Fly|Ride"] = 404.54, ["Mega"] = 38.43, ["Mega|Ride"] = 77.31, ["Mega|Fly|Ride"] = 308.02}},
    ["rbxassetid://14639008203"] = {name = "English Sheepdog", prices = {["default"] = 42.71, ["Ride"] = 76.13, ["Fly|Ride"] = 217.75, ["Neon"] = 157.5, ["Neon|Ride"] = 414.75, ["Neon|Fly|Ride"] = 544.69, ["Mega"] = 711.38, ["Mega|Ride"] = 683.03, ["Mega|Fly|Ride"] = 710.78}},
    ["rbxassetid://133131190079833"] = {name = "Oakee", prices = {["default"] = 2.1, ["Neon"] = 3.94, ["Mega"] = 21, ["Mega|Ride"] = 100.33}},
    ["rbxassetid://79856043024325"] = {name = "Chestnut Glyptodon", prices = {["default"] = 2.1, ["Neon"] = 3.93, ["Mega"] = 17.49, ["Mega|Ride"] = 104.99, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://12720028898"] = {name = "Hare", prices = {["default"] = 114.11, ["Ride"] = 213.48, ["Fly|Ride"] = 154.62, ["Neon"] = 480.38, ["Neon|Ride"] = 459.38, ["Neon|Fly|Ride"] = 564.69, ["Mega"] = 2277.45, ["Mega|Ride"] = 2275.31, ["Mega|Fly|Ride"] = 1903.13}},
    ["rbxassetid://16897788024"] = {name = "Capuchin Monkey", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 18.38, ["Fly|Ride"] = 154.62, ["Neon"] = 8.52, ["Neon|Ride"] = 30.9, ["Neon|Fly|Ride"] = 170.78, ["Mega"] = 92.3, ["Mega|Ride"] = 170.73, ["Mega|Fly|Ride"] = 284.95}},
    ["rbxassetid://121639546210522"] = {name = "Amber Butterfly", prices = {["default"] = 2.1, ["Fly"] = 39.22, ["Ride"] = 131.25, ["Fly|Ride"] = 86.62, ["Neon"] = 4.77, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 106.75, ["Mega"] = 28.88, ["Mega|Fly"] = 128.07, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 163.8}},
    ["rbxassetid://79005166120532"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 21, ["Mega|Ride"] = 74.82}},
    ["rbxassetid://138741319376538"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 144.38, ["Ride"] = 91.87, ["Neon"] = 4.64, ["Neon|Ride"] = 57.66, ["Mega"] = 40.57, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 181.43}},
    ["rbxassetid://133558151150234"] = {name = "Black Widow", prices = {["default"] = 30.19, ["Ride"] = 108.47, ["Fly|Ride"] = 308.07, ["Neon"] = 262.5, ["Neon|Fly|Ride"] = 213.48, ["Mega"] = 1423.68, ["Mega|Ride"] = 1357.51, ["Mega|Fly|Ride"] = 1246.88}},
    ["rbxassetid://122945704087152"] = {name = "Chilling Spider", prices = {["default"] = 3.93, ["Neon"] = 15.75, ["Neon|Ride"] = 110.44, ["Neon|Fly|Ride"] = 451.5, ["Mega"] = 105, ["Mega|Ride"] = 230.73}},
    ["rbxassetid://1373237029"] = {name = "Big Head Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://2657668946"] = {name = "Cure All Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://1373237971"] = {name = "Grow Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4315743582"] = {name = "Honey Badger", prices = {["default"] = 343.74, ["Ride"] = 291.38, ["Fly|Ride"] = 477.6, ["Neon"] = 1722.7, ["Neon|Ride"] = 1567.52, ["Neon|Fly|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 3675}},
    ["rbxassetid://1373208271"] = {name = "Hyperspeed Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4047157976"] = {name = "Fly Potion", prices = {["default"] = 70.49}},
    ["rbxassetid://3342628435"] = {name = "Ride Potion", prices = {["default"] = 37.54}},
    ["rbxassetid://1509389697"] = {name = "Adopt Me Boy Scooter", prices = {["default"] = 23.08}},
    ["rbxassetid://1509384540"] = {name = "Adopt Me Girl Scooter", prices = {["default"] = 21}},
    ["rbxassetid://1256627798"] = {name = "Adopt Me Snowboard 1", prices = {["default"] = 61.92}},
    ["rbxassetid://1256627585"] = {name = "Adopt Me Snowboard 2", prices = {["default"] = 68.19}},
    ["rbxassetid://2782643682"] = {name = "Axel", prices = {["default"] = 14.43}},
    ["rbxassetid://3009779146"] = {name = "Banana Car", prices = {["default"] = 6.57}},
    ["rbxassetid://1306904296"] = {name = "Bathtub", prices = {["default"] = 219.19}},
    ["rbxassetid://1307341557"] = {name = "Bethink Skateboard", prices = {["default"] = 23.08}},
    ["rbxassetid://908269395"] = {name = "Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://1509319125"] = {name = "Black Scooter", prices = {["default"] = 57.53}},
    ["rbxassetid://1306898658"] = {name = "Black Skateboard", prices = {["default"] = 8.81}},
    ["rbxassetid://1256625297"] = {name = "Black Snowboard", prices = {["default"] = 6.55}},
    ["rbxassetid://1266478264"] = {name = "Blue Neon Snowboard", prices = {["default"] = 918.75}},
    ["rbxassetid://4800244517"] = {name = "Blue Rider", prices = {["default"] = 2.1}},
    ["rbxassetid://1509318734"] = {name = "Blue Scooter", prices = {["default"] = 7.87}},
    ["rbxassetid://1306898360"] = {name = "Blue Skateboard", prices = {["default"] = 6.57}},
    ["rbxassetid://1256625905"] = {name = "Blue Snowboard", prices = {["default"] = 3.93}},
    ["rbxassetid://7165481985"] = {name = "Bubble Car", prices = {["default"] = 3.93}},
    ["rbxassetid://12115176522"] = {name = "Toxic Barrel", prices = {["default"] = 106.75}},
    ["rbxassetid://2657667116"] = {name = "Bunny Carriage", prices = {["default"] = 721.88}},
    ["rbxassetid://6475610034"] = {name = "Butterfly Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264167"] = {name = "Camper Van", prices = {["default"] = 2.1}},
    ["rbxassetid://2758237053"] = {name = "Car", prices = {["default"] = 2.1}},
    ["rbxassetid://14465252948"] = {name = "Super Jetpack", prices = {["default"] = 656.25}},
    ["rbxassetid://4754697599"] = {name = "Choo Choo Train", prices = {["default"] = 9.19}},
    ["rbxassetid://2408035766"] = {name = "Cloud", prices = {["default"] = 1420.64}},
    ["rbxassetid://5057099424"] = {name = "Clown Car", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099515"] = {name = "Clown Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2860616529"] = {name = "Convertible", prices = {["default"] = 86.6}},
    ["rbxassetid://4470750671"] = {name = "Cookie Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8203695278"] = {name = "Snowmobile", prices = {["default"] = 7.87}},
    ["rbxassetid://8243269978"] = {name = "Zamboni", prices = {["default"] = 2.1}},
    ["rbxassetid://1509385561"] = {name = "Cupcake Scooter", prices = {["default"] = 23.62}},
    ["rbxassetid://4822522305"] = {name = "Daisy Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8517689681"] = {name = "Landsailer", prices = {["default"] = 2.63}},
    ["rbxassetid://8566306089"] = {name = "Trireme", prices = {["default"] = 2.63}},
    ["rbxassetid://6504033614"] = {name = "Dino Truck", prices = {["default"] = 2.24}},
    ["rbxassetid://1307341942"] = {name = "Doge Skateboard", prices = {["default"] = 52.5}},
    ["rbxassetid://3486906742"] = {name = "Dogmobile", prices = {["default"] = 65.61}},
    ["rbxassetid://2880427418"] = {name = "Donut Cycle", prices = {["default"] = 19.69}},
    ["rbxassetid://3486907843"] = {name = "Donut Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2782643731"] = {name = "Douglas", prices = {["default"] = 11.68}},
    ["rbxassetid://1509391407"] = {name = "Duck Scooter", prices = {["default"] = 36.75}},
    ["rbxassetid://9291032374"] = {name = "Egg Delivery Machine", prices = {["default"] = 3.94}},
    ["rbxassetid://1509377123"] = {name = "Emoji Scooter", prices = {["default"] = 43.29}},
    ["rbxassetid://9973767611"] = {name = "Harvest Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://9973768669"] = {name = "Tractor", prices = {["default"] = 3.62}},
    ["rbxassetid://1307341332"] = {name = "Fidget Skateboard", prices = {["default"] = 17.33}},
    ["rbxassetid://1306904101"] = {name = "Fissy Skateboard", prices = {["default"] = 40.57}},
    ["rbxassetid://4823285384"] = {name = "Flower Wagon", prices = {["default"] = 6.56}},
    ["rbxassetid://7475653998"] = {name = "Fossil Paw Helicopter", prices = {["default"] = 3.82}},
    ["rbxassetid://9406027381"] = {name = "Starter Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://6475609765"] = {name = "Futuristic Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291832"] = {name = "Ghost Vehicle", prices = {["default"] = 1311.19}},
    ["rbxassetid://10905638416"] = {name = "Ancient Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760422"] = {name = "Bat Face Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://10919870588"] = {name = "Dapper Friend Carrier", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760559"] = {name = "Dirt Bike Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10967588257"] = {name = "Hot Tub Muscle Car", prices = {["default"] = 65.63}},
    ["rbxassetid://10905207734"] = {name = "Soapy Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9037078630"] = {name = "Horse And Carriage", prices = {["default"] = 196.88}},
    ["rbxassetid://10913434990"] = {name = "Unstable Triangle Car", prices = {["default"] = 7.88}},
    ["rbxassetid://8979306571"] = {name = "Wizard Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1512770654"] = {name = "Glass Scooter", prices = {["default"] = 8.81}},
    ["rbxassetid://1306903971"] = {name = "Glass Skateboard", prices = {["default"] = 10.68}},
    ["rbxassetid://1256627375"] = {name = "Glass Snowboard", prices = {["default"] = 43.32}},
    ["rbxassetid://1064481531"] = {name = "GoKart", prices = {["default"] = 131.14}},
    ["rbxassetid://1509326491"] = {name = "Gold Scooter", prices = {["default"] = 11.82}},
    ["rbxassetid://1306902802"] = {name = "Gold Skateboard", prices = {["default"] = 14.44}},
    ["rbxassetid://12519249137"] = {name = "Bumper Car", prices = {["default"] = 2.1}},
    ["rbxassetid://12519249424"] = {name = "Circus Ball Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265134428"] = {name = "Green Neon Snowboard", prices = {["default"] = 11535.13}},
    ["rbxassetid://7839195952"] = {name = "Halloween Black Ponycycle", prices = {["default"] = 53.43}},
    ["rbxassetid://11119263404"] = {name = "Headless Horseman's Biplane", prices = {["default"] = 2.63}},
    ["rbxassetid://10920073281"] = {name = "Throwing Knife Target", prices = {["default"] = 2.1}},
    ["rbxassetid://10920073157"] = {name = "Shadow Rider", prices = {["default"] = 78.75}},
    ["rbxassetid://11125166616"] = {name = "Unicorn Zombie Ponycycle", prices = {["default"] = 9.19}},
    ["rbxassetid://2848331544"] = {name = "Heart Hoverboard", prices = {["default"] = 3.77}},
    ["rbxassetid://2657670919"] = {name = "Horse Cycle", prices = {["default"] = 102.38}},
    ["rbxassetid://3163531592"] = {name = "Traveling House", prices = {["default"] = 23.63}},
    ["rbxassetid://4382798606"] = {name = "Hoverboard", prices = {["default"] = 8.54}},
    ["rbxassetid://6475613264"] = {name = "Hovercar", prices = {["default"] = 2.63}},
    ["rbxassetid://4797807001"] = {name = "Human Bubble", prices = {["default"] = 2.1}},
    ["rbxassetid://4588192578"] = {name = "Ice Cream Truck", prices = {["default"] = 36.04}},
    ["rbxassetid://4470749585"] = {name = "Ice Queen Sleigh", prices = {["default"] = 2.1}},
    ["rbxassetid://1509333762"] = {name = "Ice Scooter", prices = {["default"] = 10.19}},
    ["rbxassetid://6504033516"] = {name = "Imagination Box", prices = {["default"] = 3.92}},
    ["rbxassetid://10619155042"] = {name = "Street Racer", prices = {["default"] = 34.07}},
    ["rbxassetid://2749267159"] = {name = "Limo", prices = {["default"] = 2.1}},
    ["rbxassetid://8665606953"] = {name = "Dragon Train", prices = {["default"] = 131.25}},
    ["rbxassetid://11758583286"] = {name = "Crescent Moon Car", prices = {["default"] = 196.88}},
    ["rbxassetid://6276452323"] = {name = "Lunar Muscle Car", prices = {["default"] = 3.94}},
    ["rbxassetid://7165482478"] = {name = "Magical Girl Car", prices = {["default"] = 143}},
    ["rbxassetid://7368045552"] = {name = "Magical Princess Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1306902978"] = {name = "Melon Skateboard", prices = {["default"] = 22.29}},
    ["rbxassetid://3009779540"] = {name = "Monocycle", prices = {["default"] = 26.25}},
    ["rbxassetid://1512742703"] = {name = "Mono-Moped", prices = {["default"] = 78.41}},
    ["rbxassetid://2758236960"] = {name = "Moped", prices = {["default"] = 49.12}},
    ["rbxassetid://2758237011"] = {name = "Motorcycle", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264226"] = {name = "Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://1306911569"] = {name = "Neon Black Skateboard", prices = {["default"] = 170.63}},
    ["rbxassetid://1306907175"] = {name = "Neon Blue Skateboard", prices = {["default"] = 81.38}},
    ["rbxassetid://1509342200"] = {name = "Neon Green Scooter", prices = {["default"] = 19.69}},
    ["rbxassetid://1306907671"] = {name = "Neon Green Skateboard", prices = {["default"] = 43.88}},
    ["rbxassetid://1509338451"] = {name = "Neon Orange Scooter", prices = {["default"] = 31.5}},
    ["rbxassetid://1306907450"] = {name = "Neon Orange Skateboard", prices = {["default"] = 45.91}},
    ["rbxassetid://1306911771"] = {name = "Neon Pink Skateboard", prices = {["default"] = 59.07}},
    ["rbxassetid://1509341495"] = {name = "Neon Red Scooter", prices = {["default"] = 43.32}},
    ["rbxassetid://1306907886"] = {name = "Neon Red Skateboard", prices = {["default"] = 42}},
    ["rbxassetid://1256625563"] = {name = "Orange Neon Snowboard", prices = {["default"] = 36.72}},
    ["rbxassetid://1509340494"] = {name = "Neon White Scooter", prices = {["default"] = 61.01}},
    ["rbxassetid://1309919907"] = {name = "Neon White Skateboard", prices = {["default"] = 65.61}},
    ["rbxassetid://2860616613"] = {name = "Offroader", prices = {["default"] = 2.1}},
    ["rbxassetid://1265130049"] = {name = "Pink Neon Snowboard", prices = {["default"] = 1538.96}},
    ["rbxassetid://1509329807"] = {name = "Pink Scooter", prices = {["default"] = 7.62}},
    ["rbxassetid://1306898507"] = {name = "Pink Skateboard", prices = {["default"] = 3.93}},
    ["rbxassetid://4361545125"] = {name = "Pizza Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://7368040075"] = {name = "Plant Powered Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9837424665"] = {name = "Rainbow Trail Magic Carpet", prices = {["default"] = 17.31}},
    ["rbxassetid://2854601262"] = {name = "Prince Carriage", prices = {["default"] = 5.24}},
    ["rbxassetid://2854601314"] = {name = "Princess Carriage", prices = {["default"] = 39.38}},
    ["rbxassetid://4115248893"] = {name = "Pumpkin Carriage", prices = {["default"] = 31.98}},
    ["rbxassetid://7475654312"] = {name = "Racing Monoplane", prices = {["default"] = 2.1}},
    ["rbxassetid://10967874847"] = {name = "Galleon", prices = {["default"] = 3.21}},
    ["rbxassetid://10967808228"] = {name = "Old Sail Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992442"] = {name = "RGB Monster Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992324"] = {name = "RGB UFO", prices = {["default"] = 3.78}},
    ["rbxassetid://5882026006"] = {name = "Ribcage Carriage", prices = {["default"] = 5.25}},
    ["rbxassetid://1265128894"] = {name = "Roblox Snowboard", prices = {["default"] = 590.61}},
    ["rbxassetid://4797807111"] = {name = "Rocket Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://7368052482"] = {name = "Rocket Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://1257419042"] = {name = "Rocket Sled", prices = {["default"] = 1067.35}},
    ["rbxassetid://4564588042"] = {name = "Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601162"] = {name = "Royal Carriage", prices = {["default"] = 9.19}},
    ["rbxassetid://13741294258"] = {name = "Giant Cheetah Mount", prices = {["default"] = 711.75}},
    ["rbxassetid://4470749525"] = {name = "Santa's Sleigh", prices = {["default"] = 13.13}},
    ["rbxassetid://4470749209"] = {name = "Sled", prices = {["default"] = 2.1}},
    ["rbxassetid://9342853829"] = {name = "Snow Plow", prices = {["default"] = 4.29}},
    ["rbxassetid://9343367876"] = {name = "Tundra Exploration Machine", prices = {["default"] = 2.1}},
    ["rbxassetid://1265142495"] = {name = "Snow Snowboard", prices = {["default"] = 384.26}},
    ["rbxassetid://7165482648"] = {name = "Speedboat", prices = {["default"] = 2.1}},
    ["rbxassetid://12719600101"] = {name = "Daisymobile", prices = {["default"] = 39.19}},
    ["rbxassetid://12792507038"] = {name = "Flower Truck", prices = {["default"] = 106.75}},
    ["rbxassetid://12996592162"] = {name = "Lavender Teapot Carriage", prices = {["default"] = 64.32}},
    ["rbxassetid://12996592079"] = {name = "Rose Petal Carriage", prices = {["default"] = 170.42}},
    ["rbxassetid://12996592010"] = {name = "Royal Crown Carriage", prices = {["default"] = 28.67}},
    ["rbxassetid://6504033423"] = {name = "Squirrel Car", prices = {["default"] = 3.93}},
    ["rbxassetid://6798176757"] = {name = "Standard Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://6797010981"] = {name = "Standard Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10224002323"] = {name = "Emperor's Chariot", prices = {["default"] = 9.22}},
    ["rbxassetid://10202931873"] = {name = "Orchid Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://10202932215"] = {name = "Hovercraft", prices = {["default"] = 2.1}},
    ["rbxassetid://10224209770"] = {name = "Planetary Core Car", prices = {["default"] = 2.1}},
    ["rbxassetid://10203332627"] = {name = "Medieval Wagon", prices = {["default"] = 2.1}},
    ["rbxassetid://13607580379"] = {name = "Beach Buggy", prices = {["default"] = 3.68}},
    ["rbxassetid://13683679951"] = {name = "Crabby Cruiser", prices = {["default"] = 51.19}},
    ["rbxassetid://3579315827"] = {name = "Surfboard", prices = {["default"] = 2.1}},
    ["rbxassetid://3186425945"] = {name = "SUV", prices = {["default"] = 2.63}},
    ["rbxassetid://1614139188"] = {name = "Multi-Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8727492188"] = {name = "Black Cab", prices = {["default"] = 2.1}},
    ["rbxassetid://8727477150"] = {name = "Yellow Taxi Cab", prices = {["default"] = 7.88}},
    ["rbxassetid://2783002443"] = {name = "Tiffany", prices = {["default"] = 13.13}},
    ["rbxassetid://3206264796"] = {name = "Tiny Convertible", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671636"] = {name = "Unicorn Cycle", prices = {["default"] = 157.97}},
    ["rbxassetid://3142180107"] = {name = "Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231299"] = {name = "Bicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506670"] = {name = "Family Car", prices = {["default"] = 2.1}},
    ["rbxassetid://8925104785"] = {name = "Gyrocopter", prices = {["default"] = 65.63}},
    ["rbxassetid://8859231666"] = {name = "Classic Helicopter", prices = {["default"] = 2.57}},
    ["rbxassetid://8860682054"] = {name = "Classic Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231811"] = {name = "Motorbike", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506795"] = {name = "Off-Road Car", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506884"] = {name = "Open Top Speeder", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231943"] = {name = "Classic Airplane", prices = {["default"] = 2.1}},
    ["rbxassetid://9108507006"] = {name = "Sports Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8859232022"] = {name = "Tandem Bicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265135075"] = {name = "White Neon Snowboard", prices = {["default"] = 321.57}},
    ["rbxassetid://1509328859"] = {name = "White Scooter", prices = {["default"] = 7.88}},
    ["rbxassetid://1306898856"] = {name = "White Skateboard", prices = {["default"] = 8.81}},
    ["rbxassetid://1256624956"] = {name = "White Snowboard", prices = {["default"] = 5.25}},
    ["rbxassetid://7165482807"] = {name = "Wing Trunk Car", prices = {["default"] = 18}},
    ["rbxassetid://8080952782"] = {name = "Festive Deliveries Present Truck", prices = {["default"] = 10.5}},
    ["rbxassetid://8190703270"] = {name = "Festive Deliveries Sleigh", prices = {["default"] = 6.93}},
    ["rbxassetid://7975097837"] = {name = "Festive Ice Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://8190703329"] = {name = "Toy Rescue Helicopter", prices = {["default"] = 9.19}},
    ["rbxassetid://11697121962"] = {name = "Candy Snowmobile", prices = {["default"] = 3.68}},
    ["rbxassetid://11574949668"] = {name = "Giant Snowball", prices = {["default"] = 153.12}},
    ["rbxassetid://11764928443"] = {name = "Gingerbread Sleigh", prices = {["default"] = 39.38}},
    ["rbxassetid://11706055135"] = {name = "Husky Sled", prices = {["default"] = 28.88}},
    ["rbxassetid://11466900358"] = {name = "Icebreaker Ship", prices = {["default"] = 2.1}},
    ["rbxassetid://11768005537"] = {name = "Ice Plane", prices = {["default"] = 36.3}},
    ["rbxassetid://11706157454"] = {name = "Snowblower Toboggan", prices = {["default"] = 2.63}},
    ["rbxassetid://11582939967"] = {name = "Strawberry Shortcake Skates", prices = {["default"] = 6.56}},
    ["rbxassetid://11582928541"] = {name = "Strawberry Shortcake Unicycle", prices = {["default"] = 2.63}},
    ["rbxassetid://4797807321"] = {name = "Witch's Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1509321524"] = {name = "Wood Scooter", prices = {["default"] = 10.5}},
    ["rbxassetid://1306899055"] = {name = "Wood Skateboard", prices = {["default"] = 12.21}},
    ["rbxassetid://4361544852"] = {name = "Airplane Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4797806115"] = {name = "Angelic Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671618"] = {name = "Anna Rattle", prices = {["default"] = 3.29}},
    ["rbxassetid://4712355837"] = {name = "Astro Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4115251996"] = {name = "Axe Rattle", prices = {["default"] = 4.75}},
    ["rbxassetid://2657667102"] = {name = "Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779116"] = {name = "Balloons", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779170"] = {name = "Banana Plush", prices = {["default"] = 2.35}},
    ["rbxassetid://3009779233"] = {name = "Banana Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248143"] = {name = "Banjo", prices = {["default"] = 5.24}},
    ["rbxassetid://4470749845"] = {name = "Bauble Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468615"] = {name = "Briefcase Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907018"] = {name = "Bubblegum Machine Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046064"] = {name = "Bunny Plush", prices = {["default"] = 31.16}},
    ["rbxassetid://4470749083"] = {name = "Candle", prices = {["default"] = 2.1}},
    ["rbxassetid://6710107927"] = {name = "Candy Cannon", prices = {["default"] = 6851.25}},
    ["rbxassetid://3082046250"] = {name = "Carrot Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035756"] = {name = "Cat Plush", prices = {["default"] = 20.98}},
    ["rbxassetid://3009779289"] = {name = "Caticorn Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://3082047003"] = {name = "Chick Plush", prices = {["default"] = 28.88}},
    ["rbxassetid://3082046215"] = {name = "Chocolate Bunny Balloon", prices = {["default"] = 144.22}},
    ["rbxassetid://1257271764"] = {name = "Christmas Cat Rattle", prices = {["default"] = 3.94}},
    ["rbxassetid://1257273388"] = {name = "Christmas Doge Rattle", prices = {["default"] = 16.69}},
    ["rbxassetid://4470749153"] = {name = "Cookie Dough Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://10979219546"] = {name = "Cotton Candy Stand", prices = {["default"] = 5.25}},
    ["rbxassetid://4115248463"] = {name = "Creepy Balloon", prices = {["default"] = 2.33}},
    ["rbxassetid://2408035767"] = {name = "Croc Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248599"] = {name = "Crossbow Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468734"] = {name = "Cymbal Ingredient", prices = {["default"] = 2.63}},
    ["rbxassetid://4822522594"] = {name = "Dandelion Propeller", prices = {["default"] = 5.2}},
    ["rbxassetid://4797806584"] = {name = "Didgeridoo", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779323"] = {name = "Donut Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3454109877"] = {name = "Donut Throw Toy", prices = {["default"] = 54.46}},
    ["rbxassetid://3486907555"] = {name = "Dragon Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779349"] = {name = "Duck Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046102"] = {name = "Easter Bunny Plush", prices = {["default"] = 77.44}},
    ["rbxassetid://1555803323"] = {name = "Egg Rattle", prices = {["default"] = 3.81}},
    ["rbxassetid://2408051109"] = {name = "Elephant Plush", prices = {["default"] = 3.89}},
    ["rbxassetid://4470750254"] = {name = "Elf Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://2657668953"] = {name = "Elf Rattle", prices = {["default"] = 3.56}},
    ["rbxassetid://5882028408"] = {name = "Eyeball Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035763"] = {name = "Fancy Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052395"] = {name = "Fancy Umbrella", prices = {["default"] = 6.55}},
    ["rbxassetid://3009779377"] = {name = "Flower Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291815"] = {name = "Flying Broomstick", prices = {["default"] = 3842.45}},
    ["rbxassetid://3454109803"] = {name = "Football Throw Toy", prices = {["default"] = 83.13}},
    ["rbxassetid://7368042855"] = {name = "Galaxy Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749638"] = {name = "Gift Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://1310513344"] = {name = "Glider", prices = {["default"] = 45.94}},
    ["rbxassetid://6936627177"] = {name = "Golden Maned Unicorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3142180004"] = {name = "Grappling Hook", prices = {["default"] = 3.03}},
    ["rbxassetid://3486907282"] = {name = "Griffin Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://1419098937"] = {name = "Heart Balloon", prices = {["default"] = 2.63}},
    ["rbxassetid://1419099271"] = {name = "Heart Plushie", prices = {["default"] = 31.49}},
    ["rbxassetid://2848331436"] = {name = "Heart Rattle", prices = {["default"] = 459.38}},
    ["rbxassetid://2657670910"] = {name = "Horse Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://3818347838"] = {name = "Hotdog Stand", prices = {["default"] = 6.41}},
    ["rbxassetid://4470749277"] = {name = "Ice Club Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779419"] = {name = "Ice Cream Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4361546643"] = {name = "Ice Cream Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749342"] = {name = "Ice Pick Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052390"] = {name = "Inflatable Sword", prices = {["default"] = 2.5}},
    ["rbxassetid://2408051119"] = {name = "Jackhammer", prices = {["default"] = 14.59}},
    ["rbxassetid://3486908136"] = {name = "Kangaroo Pogo", prices = {["default"] = 17.33}},
    ["rbxassetid://4822522509"] = {name = "Lavender Bundle", prices = {["default"] = 2.1}},
    ["rbxassetid://3523677453"] = {name = "Lemonade Stand", prices = {["default"] = 3.4}},
    ["rbxassetid://6475613071"] = {name = "Lime Slice Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051107"] = {name = "Llama Plush", prices = {["default"] = 9.17}},
    ["rbxassetid://4661940658"] = {name = "Magic House Door", prices = {["default"] = 15.74}},
    ["rbxassetid://3009779472"] = {name = "Marsh Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779496"] = {name = "Marsh Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099190"] = {name = "Monkey Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099046"] = {name = "Monkey Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670913"] = {name = "Noob Balloon", prices = {["default"] = 3.93}},
    ["rbxassetid://3009779607"] = {name = "Octopus Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749788"] = {name = "Ornament Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670921"] = {name = "Phoenix Plush", prices = {["default"] = 8.97}},
    ["rbxassetid://7368034465"] = {name = "Pink Cat Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544972"] = {name = "Plunger Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051114"] = {name = "Puppy Plush", prices = {["default"] = 3.92}},
    ["rbxassetid://3082046011"] = {name = "Rabbit Rattle", prices = {["default"] = 3.34}},
    ["rbxassetid://2408055079"] = {name = "Rainbow Wand", prices = {["default"] = 3.26}},
    ["rbxassetid://4470749750"] = {name = "Reindeer Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779583"] = {name = "Rocket Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749474"] = {name = "Santa Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750189"] = {name = "Santa Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468835"] = {name = "Scroll Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://6475612857"] = {name = "Shuttle Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5882028350"] = {name = "Skull Drum", prices = {["default"] = 7.88}},
    ["rbxassetid://4470749413"] = {name = "Sleigh Bells Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://6059308940"] = {name = "Snowball Launcher", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671626"] = {name = "Snowman Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749691"] = {name = "Snowman Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750120"] = {name = "Sock Chew Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052387"] = {name = "Squid Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://5061468930"] = {name = "Staff Ingredient", prices = {["default"] = 10.5}},
    ["rbxassetid://6768659222"] = {name = "Standard Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055085"] = {name = "Starpower Wand", prices = {["default"] = 3.29}},
    ["rbxassetid://3009779638"] = {name = "Telescope Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4710374217"] = {name = "Tennis Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4464390422"] = {name = "Turkey Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://3570154347"] = {name = "Unicorn Plush", prices = {["default"] = 523.68}},
    ["rbxassetid://2408055086"] = {name = "Wooden Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4155284126"] = {name = "Zombie Buffalo Plush", prices = {["default"] = 56}},
    ["rbxassetid://4880426741"] = {name = "Adventurer's Hood", prices = {["default"] = 4.24}},
    ["rbxassetid://4880426585"] = {name = "Adventurer's Sword", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048254"] = {name = "Amber Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973461"] = {name = "Angel Wings", prices = {["default"] = 1089.67}},
    ["rbxassetid://6380734633"] = {name = "Antenna", prices = {["default"] = 2.1}},
    ["rbxassetid://4849972567"] = {name = "Aviators", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973554"] = {name = "Bat Wings", prices = {["default"] = 9.19}},
    ["rbxassetid://6380843886"] = {name = "Bee Hive", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734557"] = {name = "Bee Wings", prices = {["default"] = 7.51}},
    ["rbxassetid://4849973352"] = {name = "Beret", prices = {["default"] = 2.1}},
    ["rbxassetid://5881347869"] = {name = "Bewitched Hat", prices = {["default"] = 6.57}},
    ["rbxassetid://5415514537"] = {name = "Black 5 Panel Cap", prices = {["default"] = 2.63}},
    ["rbxassetid://5415514845"] = {name = "Black Cozy Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515017"] = {name = "Black Designer Backpack", prices = {["default"] = 18.17}},
    ["rbxassetid://4849975075"] = {name = "Black Fedora", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515284"] = {name = "Black Hightops", prices = {["default"] = 5.25}},
    ["rbxassetid://5415515507"] = {name = "Black Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426690"] = {name = "Black Scarf", prices = {["default"] = 9.17}},
    ["rbxassetid://5415515653"] = {name = "Black Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5444594385"] = {name = "Blue Butterfly Wings", prices = {["default"] = 23.63}},
    ["rbxassetid://4849980085"] = {name = "Blue Cat Ear Headphones", prices = {["default"] = 19.69}},
    ["rbxassetid://5415515800"] = {name = "Blue Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048365"] = {name = "Bone Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426624"] = {name = "Briefcase", prices = {["default"] = 2.1}},
    ["rbxassetid://6706595341"] = {name = "Bunny Ear Tiara", prices = {["default"] = 2.63}},
    ["rbxassetid://4849975457"] = {name = "Buttoned Ushanka", prices = {["default"] = 106.75}},
    ["rbxassetid://4849978837"] = {name = "Buzz Off! Skateboard", prices = {["default"] = 5.99}},
    ["rbxassetid://5415516304"] = {name = "Cassette", prices = {["default"] = 3.03}},
    ["rbxassetid://4849975557"] = {name = "Chef Hat", prices = {["default"] = 15.74}},
    ["rbxassetid://6380734302"] = {name = "Cherry Earrings", prices = {["default"] = 3.93}},
    ["rbxassetid://6706591422"] = {name = "Chick Backpack", prices = {["default"] = 2.63}},
    ["rbxassetid://6706592723"] = {name = "Chick Hat", prices = {["default"] = 6.42}},
    ["rbxassetid://4849975633"] = {name = "Chicken Hat", prices = {["default"] = 21}},
    ["rbxassetid://4849972658"] = {name = "Clout Goggles", prices = {["default"] = 3.93}},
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
    ["rbxassetid://7542810810"] = {name = "Eco Orange Leaf Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542820583"] = {name = "Eco Orange Maple Cape", prices = {["default"] = 8.56}},
    ["rbxassetid://7542810709"] = {name = "Eco Orange Maple Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542817978"] = {name = "Eco Orange Maple Leaf Scarf", prices = {["default"] = 2.63}},
    ["rbxassetid://7542823324"] = {name = "Eco Orange Pumpkin Eyepatch", prices = {["default"] = 6.45}},
    ["rbxassetid://7542813412"] = {name = "Eco Red Cranberry Branch Wings", prices = {["default"] = 32.49}},
    ["rbxassetid://7542821672"] = {name = "Eco Red Mushroom Hood", prices = {["default"] = 5.25}},
    ["rbxassetid://6706593596"] = {name = "Egg Barrette", prices = {["default"] = 2.1}},
    ["rbxassetid://6706594347"] = {name = "Egg Glasses", prices = {["default"] = 3.15}},
    ["rbxassetid://4850383048"] = {name = "Elf Hat", prices = {["default"] = 51.19}},
    ["rbxassetid://4849976006"] = {name = "Explorer Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495463"] = {name = "Eyepatch", prices = {["default"] = 6.57}},
    ["rbxassetid://6060998776"] = {name = "Festive Tree Hat", prices = {["default"] = 2.63}},
    ["rbxassetid://4853278462"] = {name = "Firey Aura", prices = {["default"] = 3.1}},
    ["rbxassetid://4849979365"] = {name = "First Aid Bag", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976218"] = {name = "Flamenco Hat", prices = {["default"] = 3.92}},
    ["rbxassetid://6437127230"] = {name = "Flower Collar", prices = {["default"] = 3.59}},
    ["rbxassetid://6380734218"] = {name = "Flower Crown", prices = {["default"] = 2.63}},
    ["rbxassetid://5415517076"] = {name = "Flowery Hair Bow", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048455"] = {name = "Forgotten Flower", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734014"] = {name = "Froggy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://6060998635"] = {name = "Fur Boots", prices = {["default"] = 13}},
    ["rbxassetid://5415517473"] = {name = "Gold Chain", prices = {["default"] = 71.27}},
    ["rbxassetid://5415517604"] = {name = "Gold Circle Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://5415517745"] = {name = "Gold Tiara", prices = {["default"] = 3.94}},
    ["rbxassetid://4849979471"] = {name = "Golden Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730894"] = {name = "Goth Shoes", prices = {["default"] = 91.7}},
    ["rbxassetid://4849976420"] = {name = "Green Lotus", prices = {["default"] = 10.5}},
    ["rbxassetid://7368039312"] = {name = "Growing Flower Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4489907389"] = {name = "Halo", prices = {["default"] = 1279.1}},
    ["rbxassetid://5444594659"] = {name = "Handheld", prices = {["default"] = 2.47}},
    ["rbxassetid://4849976512"] = {name = "Head Chef", prices = {["default"] = 181.13}},
    ["rbxassetid://6404037642"] = {name = "Headband", prices = {["default"] = 2.24}},
    ["rbxassetid://4849979572"] = {name = "Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521592"] = {name = "Hoop Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991420"] = {name = "Ice Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991330"] = {name = "Ice Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991245"] = {name = "Ice Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973617"] = {name = "Jade Moth Wings", prices = {["default"] = 5.25}},
    ["rbxassetid://4849979214"] = {name = "Jeff's Nametag", prices = {["default"] = 49.86}},
    ["rbxassetid://5415517859"] = {name = "Jetpack", prices = {["default"] = 13.86}},
    ["rbxassetid://5067924626"] = {name = "Kitsune Mask", prices = {["default"] = 3.39}},
    ["rbxassetid://4849973992"] = {name = "Lavender Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730364"] = {name = "Leaf Wings", prices = {["default"] = 3.89}},
    ["rbxassetid://6380730271"] = {name = "Leprechaun Hat", prices = {["default"] = 2.63}},
    ["rbxassetid://4853278902"] = {name = "Luggage", prices = {["default"] = 2.1}},
    ["rbxassetid://5067924890"] = {name = "Monkey King Crown", prices = {["default"] = 27.55}},
    ["rbxassetid://4849977086"] = {name = "Monocle", prices = {["default"] = 6.57}},
    ["rbxassetid://4849979887"] = {name = "Moon Tome", prices = {["default"] = 6.41}},
    ["rbxassetid://4849976759"] = {name = "Morion", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048545"] = {name = "Nautilus Shell Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976912"] = {name = "Ninja Headband", prices = {["default"] = 2.21}},
    ["rbxassetid://6404037449"] = {name = "Orange Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727237"] = {name = "Orange Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977244"] = {name = "Party Crown", prices = {["default"] = 3.94}},
    ["rbxassetid://5415523249"] = {name = "Pearl Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727177"] = {name = "Picnic Basket", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518324"] = {name = "Pink 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518474"] = {name = "Pink Boots", prices = {["default"] = 13.11}},
    ["rbxassetid://5444594884"] = {name = "Pink Butterfly Wings", prices = {["default"] = 2.63}},
    ["rbxassetid://4849979637"] = {name = "Pink Cat Ear Headphones", prices = {["default"] = 42}},
    ["rbxassetid://5415518613"] = {name = "Pink Designer Backpack", prices = {["default"] = 5.71}},
    ["rbxassetid://4849972826"] = {name = "Pink Heart Glasses", prices = {["default"] = 84}},
    ["rbxassetid://5457768184"] = {name = "Pink Hightops", prices = {["default"] = 2.63}},
    ["rbxassetid://5415518811"] = {name = "Pink Instant Camera", prices = {["default"] = 2.63}},
    ["rbxassetid://4849977427"] = {name = "Pink Lotus", prices = {["default"] = 2.1}},
    ["rbxassetid://5415520296"] = {name = "Pink Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977514"] = {name = "Pirate Hat", prices = {["default"] = 6.57}},
    ["rbxassetid://5444711861"] = {name = "Platinum Tiara", prices = {["default"] = 17.33}},
    ["rbxassetid://4849977607"] = {name = "Propeller Hat", prices = {["default"] = 108.81}},
    ["rbxassetid://4849972928"] = {name = "Purple Heart Glasses", prices = {["default"] = 2.63}},
    ["rbxassetid://6380727007"] = {name = "Purple Masquerade Mask", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977695"] = {name = "Purple Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037362"] = {name = "Rain Boots", prices = {["default"] = 59.07}},
    ["rbxassetid://5415520831"] = {name = "Rain Hat", prices = {["default"] = 2.63}},
    ["rbxassetid://7498079214"] = {name = "RB Battles Trophy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977830"] = {name = "Red Beanie", prices = {["default"] = 2.1}},
    ["rbxassetid://6380847814"] = {name = "Red Masquerade Mask", prices = {["default"] = 3.29}},
    ["rbxassetid://5415520972"] = {name = "Red Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521183"] = {name = "Red Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973276"] = {name = "Reindeer Antlers", prices = {["default"] = 2.63}},
    ["rbxassetid://4933495361"] = {name = "Respectful Mustache", prices = {["default"] = 182.13}},
    ["rbxassetid://8151013513"] = {name = "RGB Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978102"] = {name = "Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495425"] = {name = "Ruff", prices = {["default"] = 10.5}},
    ["rbxassetid://4849978200"] = {name = "Sailor Cap", prices = {["default"] = 135.56}},
    ["rbxassetid://4850382817"] = {name = "Santa Hat", prices = {["default"] = 229.57}},
    ["rbxassetid://5881348094"] = {name = "Scythe", prices = {["default"] = 2.1}},
    ["rbxassetid://4849980009"] = {name = "Shadow Shuriken", prices = {["default"] = 6.42}},
    ["rbxassetid://4849973681"] = {name = "Shadow Wings", prices = {["default"] = 94.5}},
    ["rbxassetid://4849972466"] = {name = "Shark Fin", prices = {["default"] = 8.56}},
    ["rbxassetid://4849973100"] = {name = "Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521379"] = {name = "Silver Chain", prices = {["default"] = 2.1}},
    ["rbxassetid://4849974099"] = {name = "Skeleton Shell", prices = {["default"] = 4.61}},
    ["rbxassetid://4849974434"] = {name = "Spike Collar", prices = {["default"] = 28.88}},
    ["rbxassetid://6380723429"] = {name = "Strawberry Hat", prices = {["default"] = 89.29}},
    ["rbxassetid://4849975162"] = {name = "Sun Tome", prices = {["default"] = 2.37}},
    ["rbxassetid://4849976090"] = {name = "Sushi Skateboard", prices = {["default"] = 30}},
    ["rbxassetid://4849976985"] = {name = "Turtle Shell", prices = {["default"] = 3.94}},
    ["rbxassetid://4849978035"] = {name = "Watermelon Backpack", prices = {["default"] = 9.19}},
    ["rbxassetid://5415522308"] = {name = "White Designer Backpack", prices = {["default"] = 10.5}},
    ["rbxassetid://5415522533"] = {name = "White Purse", prices = {["default"] = 2.63}},
    ["rbxassetid://4849979019"] = {name = "Windup Key", prices = {["default"] = 8.99}},
    ["rbxassetid://4849977314"] = {name = "Witch Hat", prices = {["default"] = 3.94}},
    ["rbxassetid://4849978608"] = {name = "Wizard Hat", prices = {["default"] = 3.73}},
    ["rbxassetid://5415522859"] = {name = "Yellow Designer Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://5415522973"] = {name = "Yellow Instant Camera", prices = {["default"] = 2.1}},
    ["rbxassetid://5415523115"] = {name = "Yellow Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277758"] = {name = "Airplane Stroller", prices = {["default"] = 26.5}},
    ["rbxassetid://2657667120"] = {name = "Baby Basket Stroller", prices = {["default"] = 51.19}},
    ["rbxassetid://2761277454"] = {name = "Balloon Stroller", prices = {["default"] = 2.63}},
    ["rbxassetid://3009779202"] = {name = "Banana Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046286"] = {name = "Bunny Stroller", prices = {["default"] = 36.75}},
    ["rbxassetid://3009779260"] = {name = "Cannon Stroller", prices = {["default"] = 3.61}},
    ["rbxassetid://3269748269"] = {name = "Car Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6475616233"] = {name = "Catapult Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248341"] = {name = "Cauldron Stroller", prices = {["default"] = 5.99}},
    ["rbxassetid://2408051111"] = {name = "Cradle Stroller", prices = {["default"] = 59.07}},
    ["rbxassetid://4361544460"] = {name = "Crate Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3486905775"] = {name = "Dog House Stroller", prices = {["default"] = 2.63}},
    ["rbxassetid://1408016951"] = {name = "Double Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1406692267"] = {name = "Droplet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277656"] = {name = "Duck Stroller", prices = {["default"] = 42}},
    ["rbxassetid://3082046174"] = {name = "Easter Egg Stroller", prices = {["default"] = 34.13}},
    ["rbxassetid://2761277703"] = {name = "Egg Stroller", prices = {["default"] = 2089.86}},
    ["rbxassetid://4822522123"] = {name = "Flower Stroller", prices = {["default"] = 9.97}},
    ["rbxassetid://3009779395"] = {name = "French Fries Stroller", prices = {["default"] = 6.57}},
    ["rbxassetid://3082046130"] = {name = "Half Egg Stroller", prices = {["default"] = 28.88}},
    ["rbxassetid://3486906113"] = {name = "Hatched Egg Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2848462165"] = {name = "Heart Stroller", prices = {["default"] = 196.88}},
    ["rbxassetid://6475613319"] = {name = "High Heel Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6967530077"] = {name = "Hover Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670917"] = {name = "Ice Cream Stroller", prices = {["default"] = 21.1}},
    ["rbxassetid://3486906383"] = {name = "Kangaroo Stroller", prices = {["default"] = 9.19}},
    ["rbxassetid://7368046225"] = {name = "Lunar Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936630605"] = {name = "Magic Carpet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936629525"] = {name = "Magic Moon Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6309085791"] = {name = "Palanquin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936631399"] = {name = "Pelican Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670918"] = {name = "Pizza Stroller", prices = {["default"] = 10.5}},
    ["rbxassetid://3009779443"] = {name = "Popsicle Stroller", prices = {["default"] = 14.44}},
    ["rbxassetid://6936628317"] = {name = "Princess Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://5882036757"] = {name = "Pumpkin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052388"] = {name = "Quad Stroller", prices = {["default"] = 303.07}},
    ["rbxassetid://2408035750"] = {name = "Race Car Stroller", prices = {["default"] = 62.95}},
    ["rbxassetid://6710108407"] = {name = "Rainbow Stroller", prices = {["default"] = 45.93}},
    ["rbxassetid://4470748252"] = {name = "Reindeer Stroller", prices = {["default"] = 2.63}},
    ["rbxassetid://8526099597"] = {name = "RGB Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2981204560"] = {name = "Rocket Ship Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://13986982302"] = {name = "Shopping Cart Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936628967"] = {name = "Teacup Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2982964426"] = {name = "Throne Stroller", prices = {["default"] = 6.57}},
    ["rbxassetid://2657671637"] = {name = "Trike Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544584"] = {name = "Triple Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277803"] = {name = "Unicorn Stroller", prices = {["default"] = 49.88}},
    ["rbxassetid://2466291803"] = {name = "Vampire Stroller", prices = {["default"] = 94.96}},
    ["rbxassetid://3066606234"] = {name = "Wheelbarrow Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://113061955717247"] = {name = "Admin Abuse Box", prices = {["default"] = 2.1}},
    ["rbxassetid://5888839551"] = {name = "Bat Box", prices = {["default"] = 55.44}},
    ["rbxassetid://4510471983"] = {name = "Golden Gift", prices = {["default"] = 1208.25}},
    ["rbxassetid://5057100696"] = {name = "Monkey Box", prices = {["default"] = 187.11}},
    ["rbxassetid://6240246974"] = {name = "Ox Box", prices = {["default"] = 6.57}},
    ["rbxassetid://5067925110"] = {name = "Premium Monkey Box", prices = {["default"] = 2277.73}},
    ["rbxassetid://4621220017"] = {name = "Rat Box", prices = {["default"] = 462}},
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