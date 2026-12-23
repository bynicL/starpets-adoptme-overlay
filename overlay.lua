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
    ["rbxassetid://137637490639925"] = {name = "Royal Mistletroll", prices = {["default"] = 328.13, ["Fly"] = 853.69, ["Ride"] = 346.5, ["Fly|Ride"] = 551.25, ["Neon"] = 9187.5, ["Neon|Ride"] = 3885, ["Neon|Fly|Ride"] = 2561.32, ["Mega"] = 8001, ["Mega|Fly|Ride"] = 8889.89}},
    ["rbxassetid://140355753768438"] = {name = "Moonbeam Peacock", prices = {["default"] = 389.82, ["Fly"] = 750.18, ["Ride"] = 383.85, ["Fly|Ride"] = 396.37, ["Neon|Ride"] = 2047.5, ["Neon|Fly|Ride"] = 2081.07, ["Mega|Fly|Ride"] = 7114.26}},
    ["rbxassetid://18117855573"] = {name = "Balloon Unicorn", prices = {["default"] = 5846.86, ["Ride"] = 5906.25, ["Fly|Ride"] = 5381.25, ["Neon|Fly|Ride"] = 15750, ["Mega|Fly|Ride"] = 64025.01}},
    ["rbxassetid://75782719698946"] = {name = "Red Dutch Guinea Pig", prices = {["default"] = 110.44, ["Ride"] = 148.31, ["Fly|Ride"] = 328.13, ["Neon"] = 787.5, ["Neon|Ride"] = 800.43, ["Neon|Fly|Ride"] = 787.5, ["Mega|Fly|Ride"] = 3414.69}},
    ["rbxassetid://5067924142"] = {name = "Albino Monkey", prices = {["default"] = 611.76, ["Ride"] = 525, ["Fly|Ride"] = 543.37, ["Neon|Ride"] = 1814.28, ["Neon|Fly|Ride"] = 1443.75, ["Mega|Fly|Ride"] = 6490.32}},
    ["rbxassetid://108312620331321"] = {name = "Villain Gibbon", prices = {["default"] = 7.45, ["Ride"] = 28.88, ["Fly|Ride"] = 143, ["Neon"] = 31.91, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 157.97, ["Mega"] = 170.63, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 465.94}},
    ["rbxassetid://17255958862"] = {name = "Alicorn", prices = {["default"] = 3.89, ["Fly"] = 26.23, ["Ride"] = 15.74, ["Fly|Ride"] = 53.4, ["Neon"] = 18.2, ["Neon|Ride"] = 47.25, ["Neon|Fly|Ride"] = 90.57, ["Mega"] = 182.12, ["Mega|Ride"] = 249.38, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://90170598608675"] = {name = "Moonbeam Butterfly", prices = {["default"] = 109.55, ["Ride"] = 115.27, ["Neon"] = 426.89, ["Neon|Fly"] = 853.78, ["Neon|Ride"] = 459.38, ["Neon|Fly|Ride"] = 356.46, ["Mega|Fly|Ride"] = 1599.57}},
    ["rbxassetid://7126722445"] = {name = "Goldhorn", prices = {["default"] = 30.19, ["Fly"] = 50.17, ["Ride"] = 39.23, ["Fly|Ride"] = 79.26, ["Neon"] = 246.1, ["Neon|Ride"] = 170.78, ["Neon|Fly|Ride"] = 194.24, ["Mega"] = 2100, ["Mega|Ride"] = 2730, ["Mega|Fly|Ride"] = 708.75}},
    ["rbxassetid://13186021971"] = {name = "Cuddly Candle", prices = {["default"] = 17.07, ["Fly"] = 52.5, ["Ride"] = 32.8, ["Fly|Ride"] = 70.38, ["Neon"] = 131.25, ["Neon|Ride"] = 149.43, ["Neon|Fly|Ride"] = 187.98, ["Mega|Ride"] = 711.76, ["Mega|Fly|Ride"] = 548.49}},
    ["rbxassetid://14146196672"] = {name = "Gargoyle", prices = {["default"] = 28.84, ["Fly"] = 83.36, ["Ride"] = 45.94, ["Fly|Ride"] = 98, ["Neon"] = 230.71, ["Neon|Ride"] = 213.46, ["Neon|Fly|Ride"] = 200.65, ["Mega|Ride"] = 830.2, ["Mega|Fly|Ride"] = 825.93}},
    ["rbxassetid://129762233626342"] = {name = "Royal Moon Egg", prices = {["default"] = 65.63}},
    ["rbxassetid://89693546199400"] = {name = "Cupid Dragon", prices = {["default"] = 378, ["Fly"] = 498.41, ["Ride"] = 408.72, ["Fly|Ride"] = 315, ["Neon"] = 1277.07, ["Neon|Ride"] = 1275.75, ["Neon|Fly|Ride"] = 1385.94, ["Mega|Fly|Ride"] = 4009.69}},
    ["rbxassetid://8665606875"] = {name = "Dancing Dragon", prices = {["default"] = 103.67, ["Fly"] = 143.03, ["Ride"] = 112.79, ["Fly|Ride"] = 130.23, ["Neon"] = 1423.68, ["Neon|Ride"] = 456.79, ["Neon|Fly|Ride"] = 420, ["Mega|Fly|Ride"] = 1914.93}},
    ["rbxassetid://110411427278536"] = {name = "Huntsman Robin", prices = {["default"] = 2.1, ["Ride"] = 78.75, ["Fly|Ride"] = 52.5, ["Neon"] = 14.42, ["Neon|Ride"] = 74.72, ["Mega"] = 118.13, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 213.05}},
    ["rbxassetid://10925517718"] = {name = "Lava Dragon", prices = {["default"] = 121.67, ["Ride"] = 119.73, ["Fly|Ride"] = 105, ["Neon"] = 500.07, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 458.07, ["Mega|Fly|Ride"] = 1968.74}},
    ["rbxassetid://4797806482"] = {name = "Diamond Griffin", prices = {["default"] = 2.63, ["Fly"] = 150.94, ["Ride"] = 17.07, ["Fly|Ride"] = 36.75, ["Neon"] = 26.55, ["Neon|Ride"] = 62.98, ["Neon|Fly|Ride"] = 126, ["Mega"] = 170.73, ["Mega|Ride"] = 326.82, ["Mega|Fly|Ride"] = 412.97}},
    ["rbxassetid://122648024705835"] = {name = "Scarebear", prices = {["default"] = 28.81, ["Ride"] = 39.38, ["Fly|Ride"] = 97.13, ["Neon"] = 128.1, ["Neon|Ride"] = 128.07, ["Neon|Fly|Ride"] = 212.4, ["Mega"] = 636.61, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 596.39}},
    ["rbxassetid://13104102169"] = {name = "Danger Egg", prices = {["default"] = 37.94}},
    ["rbxassetid://133163961974577"] = {name = "2D Doggy", prices = {["default"] = 59.07, ["Ride"] = 114.19, ["Fly|Ride"] = 459.38, ["Neon"] = 498.41, ["Neon|Fly"] = 426.89, ["Neon|Ride"] = 421.56, ["Mega|Ride"] = 1600.64, ["Mega|Fly|Ride"] = 1565.43}},
    ["rbxassetid://126071806166898"] = {name = "Evil Chick", prices = {["default"] = 6.57, ["Ride"] = 26.23, ["Fly|Ride"] = 92.3, ["Neon"] = 82.69, ["Neon|Ride"] = 97.13, ["Neon|Fly|Ride"] = 337.25, ["Mega"] = 1776.42, ["Mega|Ride"] = 461.29, ["Mega|Fly|Ride"] = 576.6}},
    ["rbxassetid://5721843247"] = {name = "Dodo", prices = {["default"] = 35.43, ["Fly"] = 78.98, ["Ride"] = 36.75, ["Fly|Ride"] = 95.85, ["Neon"] = 388.48, ["Neon|Ride"] = 192.11, ["Neon|Fly|Ride"] = 203.25, ["Mega"] = 1681.32, ["Mega|Fly|Ride"] = 809.82}},
    ["rbxassetid://119640582603552"] = {name = "Violet Butterfly", prices = {["default"] = 51.63, ["Ride"] = 89.62, ["Fly|Ride"] = 196.88, ["Neon"] = 143.03, ["Neon|Ride"] = 284.95, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 1186.76, ["Mega|Ride"] = 1230.45, ["Mega|Fly|Ride"] = 1383.83}},
    ["rbxassetid://16088264958"] = {name = "Volcanic Rhino", prices = {["default"] = 27.57, ["Ride"] = 34.13, ["Fly|Ride"] = 110.92, ["Neon"] = 139.82, ["Neon|Ride"] = 170.78, ["Neon|Fly|Ride"] = 408.19, ["Mega"] = 711.84, ["Mega|Ride"] = 1422.75, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://75251818654427"] = {name = "Apple Owl", prices = {["default"] = 35.44, ["Ride"] = 71.51, ["Fly|Ride"] = 132.57, ["Neon"] = 131.25, ["Neon|Fly"] = 1138.73, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 426.89, ["Mega|Ride"] = 1197.02, ["Mega|Fly|Ride"] = 852.62}},
    ["rbxassetid://3181727433"] = {name = "Dragon", prices = {["default"] = 3.24, ["Fly"] = 21, ["Ride"] = 15.75, ["Fly|Ride"] = 45.82, ["Neon"] = 23.62, ["Neon|Fly"] = 28.88, ["Neon|Ride"] = 40.69, ["Neon|Fly|Ride"] = 87.28, ["Mega"] = 190.19, ["Mega|Fly"] = 28494.59, ["Mega|Ride"] = 228.37, ["Mega|Fly|Ride"] = 232.31}},
    ["rbxassetid://121496682360324"] = {name = "Sugar Axolotl", prices = {["default"] = 280.01, ["Ride"] = 229.17, ["Fly|Ride"] = 341.45, ["Neon|Ride"] = 2894.29, ["Neon|Fly|Ride"] = 1274.27, ["Mega"] = 10530.2, ["Mega|Fly|Ride"] = 4479.63}},
    ["rbxassetid://11694854226"] = {name = "Shetland Pony Light Brown", prices = {["default"] = 15.65, ["Ride"] = 31.49, ["Fly|Ride"] = 121.68, ["Neon"] = 143.03, ["Neon|Ride"] = 170.78, ["Neon|Fly|Ride"] = 264.68}},
    ["rbxassetid://4797806957"] = {name = "Golden Unicorn", prices = {["default"] = 6.41, ["Fly"] = 32.82, ["Ride"] = 13.13, ["Fly|Ride"] = 45.75, ["Neon"] = 62.97, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 114.19, ["Mega|Ride"] = 922.56, ["Mega|Fly|Ride"] = 447.57}},
    ["rbxassetid://110822620060051"] = {name = "Frost Phoenix", prices = {["default"] = 63, ["Fly"] = 89.25, ["Ride"] = 81.38, ["Fly|Ride"] = 108.98, ["Neon"] = 213.94, ["Neon|Ride"] = 249.38, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 1138.73, ["Mega|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 1107.71}},
    ["rbxassetid://13894724323"] = {name = "Billy Goat", prices = {["default"] = 12.7, ["Ride"] = 40.69, ["Fly|Ride"] = 115.5, ["Neon"] = 72.34, ["Neon|Ride"] = 92.87, ["Neon|Fly|Ride"] = 283.89, ["Mega"] = 524.02, ["Mega|Ride"] = 412.97, ["Mega|Fly|Ride"] = 448.19}},
    ["rbxassetid://123037843357105"] = {name = "Glormy Leo", prices = {["default"] = 154.6, ["Ride"] = 162.21, ["Fly|Ride"] = 209.99, ["Neon"] = 960.5, ["Neon|Ride"] = 493.69, ["Neon|Fly|Ride"] = 590.63, ["Mega"] = 6403.28, ["Mega|Ride"] = 2460.89, ["Mega|Fly|Ride"] = 2100}},
    ["rbxassetid://12479078933"] = {name = "Southeast Asia Egg", prices = {["default"] = 30.17}},
    ["rbxassetid://122739780018633"] = {name = "Quetzalcoatl", prices = {["default"] = 2.63, ["Fly"] = 27.5, ["Ride"] = 28.88, ["Fly|Ride"] = 53.82, ["Neon"] = 17.99, ["Neon|Fly"] = 5336.07, ["Neon|Ride"] = 71.52, ["Neon|Fly|Ride"] = 203.85, ["Mega"] = 104.9, ["Mega|Fly"] = 224.1, ["Mega|Ride"] = 125.99, ["Mega|Fly|Ride"] = 253.37}},
    ["rbxassetid://70953296065239"] = {name = "Frostbite Bear", prices = {["default"] = 291.38, ["Fly"] = 383.15, ["Ride"] = 328.13, ["Fly|Ride"] = 307.99, ["Neon"] = 2154.7, ["Neon|Ride"] = 1918.86, ["Neon|Fly|Ride"] = 1706.25, ["Mega"] = 12379.68, ["Mega|Ride"] = 51892.93, ["Mega|Fly|Ride"] = 6397.17}},
    ["rbxassetid://14978701948"] = {name = "Scarecrow Crow", prices = {["default"] = 5.92, ["Fly"] = 57.68, ["Ride"] = 24.55, ["Fly|Ride"] = 95.75, ["Neon"] = 109.94, ["Neon|Fly"] = 143.03, ["Neon|Ride"] = 98.63, ["Neon|Fly|Ride"] = 107.45, ["Mega"] = 655.29, ["Mega|Fly"] = 1077.39, ["Mega|Ride"] = 426.85, ["Mega|Fly|Ride"] = 669.08}},
    ["rbxassetid://11191341630"] = {name = "Jousting Horse", prices = {["default"] = 82.69, ["Ride"] = 93.17, ["Fly|Ride"] = 122.74, ["Neon"] = 720.38, ["Neon|Ride"] = 425.25, ["Neon|Fly|Ride"] = 551.25, ["Mega|Ride"] = 6074.25, ["Mega|Fly|Ride"] = 1947.64}},
    ["rbxassetid://76801905892592"] = {name = "Royal Aztec Egg", prices = {["default"] = 31.49}},
    ["rbxassetid://98801943598121"] = {name = "Priceless Shrimp", prices = {["default"] = 13.13, ["Ride"] = 57.64, ["Fly|Ride"] = 230.71, ["Neon"] = 142.91, ["Neon|Ride"] = 308.01, ["Neon|Fly|Ride"] = 308.01, ["Mega"] = 611.63, ["Mega|Ride"] = 723.19, ["Mega|Fly|Ride"] = 567.71}},
    ["rbxassetid://95214789806437"] = {name = "Aztec Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://18515755354"] = {name = "Cheetah", prices = {["default"] = 127.31, ["Ride"] = 131.14, ["Neon"] = 561.75, ["Neon|Ride"] = 711.84, ["Neon|Fly|Ride"] = 801.1, ["Mega|Fly|Ride"] = 2334.29}},
    ["rbxassetid://18117855114"] = {name = "Corn Doggo", prices = {["default"] = 97.76, ["Ride"] = 127, ["Fly|Ride"] = 246.52, ["Neon"] = 421.56, ["Neon|Ride"] = 341.25, ["Neon|Fly|Ride"] = 569.9, ["Mega"] = 1524, ["Mega|Ride"] = 1399.21, ["Mega|Fly|Ride"] = 1450.32}},
    ["rbxassetid://8972175010"] = {name = "Woodland Egg", prices = {["default"] = 45.91}},
    ["rbxassetid://3710823011"] = {name = "Golden Penguin", prices = {["default"] = 45.93, ["Fly"] = 113.14, ["Ride"] = 42, ["Fly|Ride"] = 84.29, ["Neon|Ride"] = 421.77, ["Neon|Fly|Ride"] = 326.82, ["Mega"] = 4268.86, ["Mega|Fly|Ride"] = 1280.51}},
    ["rbxassetid://136490701345923"] = {name = "Glormy Crab", prices = {["default"] = 5.25, ["Fly"] = 41.74, ["Ride"] = 28.69, ["Fly|Ride"] = 118.13, ["Neon"] = 31.49, ["Neon|Ride"] = 156.19, ["Neon|Fly|Ride"] = 213.46, ["Mega"] = 105, ["Mega|Fly|Ride"] = 714}},
    ["rbxassetid://14782580581"] = {name = "Vampire Dragon", prices = {["default"] = 315.14, ["Fly"] = 399.1, ["Ride"] = 262.5, ["Fly|Ride"] = 288.75, ["Neon|Ride"] = 1279.69, ["Neon|Fly|Ride"] = 984.45, ["Mega|Fly|Ride"] = 5073.98}},
    ["rbxassetid://88405494856204"] = {name = "Solaris", prices = {["default"] = 51.19, ["Fly"] = 83.24, ["Ride"] = 65.63, ["Fly|Ride"] = 121.67, ["Neon"] = 276.86, ["Neon|Fly"] = 426.89, ["Neon|Ride"] = 284.95, ["Neon|Fly|Ride"] = 262.5, ["Mega|Fly|Ride"] = 1109.07}},
    ["rbxassetid://84468510887759"] = {name = "Orchid Butterfly", prices = {["default"] = 2034.38, ["Ride"] = 2561.02, ["Fly|Ride"] = 2613.19, ["Neon"] = 15380.36, ["Neon|Fly|Ride"] = 16765.03}},
    ["rbxassetid://11109286837"] = {name = "Lava Wolf", prices = {["default"] = 19.69, ["Fly"] = 228.37, ["Ride"] = 42.98, ["Fly|Ride"] = 110.25, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 615.99, ["Mega"] = 1921, ["Mega|Ride"] = 1102.49, ["Mega|Fly|Ride"] = 1077.08}},
    ["rbxassetid://12403863809"] = {name = "Albino Gorilla", prices = {["default"] = 85.39, ["Ride"] = 97.12, ["Fly|Ride"] = 167.55, ["Neon"] = 315, ["Neon|Ride"] = 461.41, ["Neon|Fly|Ride"] = 630, ["Mega"] = 6403.28, ["Mega|Ride"] = 1845.1, ["Mega|Fly|Ride"] = 2194.5}},
    ["rbxassetid://6060988121"] = {name = "Snow Owl", prices = {["default"] = 30.45, ["Fly"] = 46.97, ["Ride"] = 42, ["Fly|Ride"] = 91.88, ["Neon"] = 151.56, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 169.86, ["Mega"] = 2598.75, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 593.78}},
    ["rbxassetid://112630556645658"] = {name = "Moon Egg", prices = {["default"] = 9.12}},
    ["rbxassetid://10357473556"] = {name = "Golden Chow-Chow", prices = {["default"] = 72.19, ["Ride"] = 78.75, ["Fly|Ride"] = 122.74, ["Neon|Ride"] = 525, ["Mega|Fly|Ride"] = 1691.73}},
    ["rbxassetid://5721843384"] = {name = "Fossil Egg", prices = {["default"] = 39.38}},
    ["rbxassetid://92775688228060"] = {name = "Papa Moose", prices = {["default"] = 252.35, ["Ride"] = 261.19, ["Fly|Ride"] = 341.25, ["Neon"] = 1423.68, ["Neon|Fly|Ride"] = 1227.19, ["Mega|Fly|Ride"] = 5775}},
    ["rbxassetid://12479991588"] = {name = "Frost Unicorn", prices = {["default"] = 498.41, ["Ride"] = 471.19, ["Fly|Ride"] = 498.98, ["Neon|Ride"] = 2418.32, ["Neon|Fly|Ride"] = 1443.75, ["Mega"] = 10672.13, ["Mega|Fly|Ride"] = 7781.19}},
    ["rbxassetid://9661880325"] = {name = "Zodiac Minion Egg", prices = {["default"] = 2.63}},
    ["rbxassetid://7126719832"] = {name = "Phoenix", prices = {["default"] = 28.88, ["Fly"] = 62.97, ["Ride"] = 26.25, ["Fly|Ride"] = 45.94, ["Neon"] = 199.59, ["Neon|Fly"] = 192.11, ["Neon|Ride"] = 159, ["Neon|Fly|Ride"] = 170.63, ["Mega|Ride"] = 839.82, ["Mega|Fly|Ride"] = 708.75}},
    ["rbxassetid://119386690822810"] = {name = "Royal Fairytale Egg", prices = {["default"] = 9.18}},
    ["rbxassetid://4440866299"] = {name = "Crow", prices = {["default"] = 6174.32, ["Fly"] = 6402.52, ["Ride"] = 6562.49, ["Fly|Ride"] = 5053.12, ["Neon|Fly|Ride"] = 11418.75, ["Mega|Fly|Ride"] = 40473.57}},
    ["rbxassetid://4797806531"] = {name = "Diamond Unicorn", prices = {["default"] = 6.56, ["Fly"] = 57.64, ["Ride"] = 20.74, ["Fly|Ride"] = 64.32, ["Neon"] = 99.75, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 170.78, ["Mega"] = 516.78, ["Mega|Ride"] = 498.35, ["Mega|Fly|Ride"] = 533.55}},
    ["rbxassetid://88817325500927"] = {name = "Kraken", prices = {["default"] = 13.13, ["Fly"] = 80.05, ["Ride"] = 27.57, ["Fly|Ride"] = 114.2, ["Neon"] = 113.96, ["Neon|Ride"] = 284.95, ["Neon|Fly|Ride"] = 199.59, ["Mega"] = 711.84, ["Mega|Ride"] = 945, ["Mega|Fly|Ride"] = 554.91}},
    ["rbxassetid://9490243442"] = {name = "Diamond King Penguin", prices = {["default"] = 52.5, ["Fly"] = 131.25, ["Ride"] = 91.87, ["Fly|Ride"] = 124.69, ["Neon|Ride"] = 1138.73, ["Neon|Fly|Ride"] = 569.9}},
    ["rbxassetid://107787284008278"] = {name = "Primal Kaijunior", prices = {["default"] = 7.44, ["Ride"] = 24.94, ["Fly|Ride"] = 128.07, ["Neon"] = 57.64, ["Neon|Ride"] = 230.71, ["Neon|Fly|Ride"] = 143.03, ["Mega"] = 1138.73, ["Mega|Fly"] = 597.65, ["Mega|Ride"] = 542.07, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://4506837037"] = {name = "Arctic Reindeer", prices = {["default"] = 1725.93, ["Fly"] = 2471.44, ["Ride"] = 1522.5, ["Fly|Ride"] = 1548.75, ["Neon|Fly|Ride"] = 3542.58, ["Mega|Fly|Ride"] = 10500}},
    ["rbxassetid://4184878149"] = {name = "Bat Dragon", prices = {["default"] = 35376.57, ["Fly"] = 56911.84, ["Ride"] = 24018.75, ["Fly|Ride"] = 24150, ["Neon|Ride"] = 65625, ["Neon|Fly|Ride"] = 58311.75, ["Mega"] = 210000, ["Mega|Fly|Ride"] = 215259.87}},
    ["rbxassetid://118641789458122"] = {name = "Gilded Snake", prices = {["default"] = 16.01, ["Ride"] = 52.5, ["Fly|Ride"] = 262.5, ["Neon|Ride"] = 143.03, ["Neon|Fly|Ride"] = 283.5, ["Mega"] = 1468.69, ["Mega|Ride"] = 741.57, ["Mega|Fly|Ride"] = 984.38}},
    ["rbxassetid://71844856693163"] = {name = "Purrowl", prices = {["default"] = 2.63, ["Fly"] = 106.32, ["Ride"] = 39.03, ["Fly|Ride"] = 78.75, ["Neon"] = 13.13, ["Neon|Fly"] = 130.22, ["Neon|Ride"] = 40.68, ["Neon|Fly|Ride"] = 111.57, ["Mega"] = 114.19, ["Mega|Ride"] = 151.02, ["Mega|Fly|Ride"] = 252}},
    ["rbxassetid://7195311687"] = {name = "Mythic Egg", prices = {["default"] = 14.44}},
    ["rbxassetid://102330087609546"] = {name = "Fire Mare", prices = {["default"] = 5.64, ["Ride"] = 33.09, ["Fly|Ride"] = 93.93, ["Neon"] = 34.13, ["Neon|Ride"] = 53.82, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 296.7, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 236.25, ["Mega|Fly|Ride"] = 385.88}},
    ["rbxassetid://16659215347"] = {name = "Candyfloss Chick", prices = {["default"] = 996.79, ["Fly"] = 853.67, ["Ride"] = 748.12, ["Fly|Ride"] = 853.13, ["Neon|Ride"] = 3076.31, ["Neon|Fly|Ride"] = 1968.75, ["Mega|Fly|Ride"] = 10500}},
    ["rbxassetid://9281950769"] = {name = "Sugar Glider", prices = {["default"] = 997.5, ["Fly"] = 1484.66, ["Ride"] = 1018.49, ["Fly|Ride"] = 1173.56, ["Neon|Ride"] = 3846.83, ["Neon|Fly|Ride"] = 3215.63, ["Mega|Ride"] = 17682.81, ["Mega|Fly|Ride"] = 15318.19}},
    ["rbxassetid://15485137935"] = {name = "Fleur De Ice", prices = {["default"] = 13.89, ["Fly"] = 367.5, ["Ride"] = 31.15, ["Fly|Ride"] = 84, ["Neon"] = 109.3, ["Neon|Ride"] = 123.38, ["Neon|Fly|Ride"] = 143.03, ["Mega"] = 460.37, ["Mega|Ride"] = 459.37, ["Mega|Fly|Ride"] = 721.88}},
    ["rbxassetid://6498256269"] = {name = "Ocean Egg", prices = {["default"] = 30.19}},
    ["rbxassetid://8704877940"] = {name = "Lavender Dragon", prices = {["default"] = 68.25, ["Fly"] = 92.28, ["Ride"] = 62.99, ["Fly|Ride"] = 116.8, ["Neon"] = 405.56, ["Neon|Ride"] = 301.88, ["Neon|Fly|Ride"] = 412.95, ["Mega"] = 2134.43, ["Mega|Fly|Ride"] = 1462.13}},
    ["rbxassetid://13685038182"] = {name = "Leviathan", prices = {["default"] = 92.08, ["Ride"] = 138.42, ["Fly|Ride"] = 195.57, ["Neon"] = 421.56, ["Neon|Ride"] = 615.97, ["Neon|Fly|Ride"] = 567.77, ["Mega"] = 2150.68, ["Mega|Fly|Ride"] = 1949.07}},
    ["rbxassetid://4797806358"] = {name = "Diamond Dragon", prices = {["default"] = 3.89, ["Fly"] = 23.47, ["Ride"] = 23.49, ["Fly|Ride"] = 53.54, ["Neon"] = 31.5, ["Neon|Ride"] = 71.52, ["Neon|Fly|Ride"] = 170.78, ["Mega"] = 569.9, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 394.69}},
    ["rbxassetid://5862774327"] = {name = "Cerberus", prices = {["default"] = 59.8, ["Fly"] = 70.09, ["Ride"] = 63, ["Fly|Ride"] = 111.57, ["Neon"] = 356.46, ["Neon|Ride"] = 362.25, ["Neon|Fly|Ride"] = 279.57, ["Mega|Fly|Ride"] = 1101.19}},
    ["rbxassetid://74012786571707"] = {name = "Three Blind Mice", prices = {["default"] = 3.94, ["Ride"] = 19.69, ["Neon"] = 26.25, ["Neon|Ride"] = 79, ["Neon|Fly|Ride"] = 128.07, ["Mega"] = 118.22, ["Mega|Fly"] = 421.56, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 356.43}},
    ["rbxassetid://15931348363"] = {name = "Criosphinx", prices = {["default"] = 10.5, ["Fly"] = 65.63, ["Ride"] = 28.75, ["Fly|Ride"] = 80.07, ["Neon"] = 157.5, ["Neon|Ride"] = 103.69, ["Neon|Fly|Ride"] = 151.56, ["Mega"] = 1050, ["Mega|Fly|Ride"] = 498.35}},
    ["rbxassetid://118278167134251"] = {name = "Influencer Gibbon", prices = {["default"] = 17.4, ["Ride"] = 50.18, ["Neon"] = 155.82, ["Neon|Ride"] = 341.44, ["Mega"] = 640.35, ["Mega|Ride"] = 661.61, ["Mega|Fly|Ride"] = 1374.98}},
    ["rbxassetid://17059982206"] = {name = "Dimorphodon", prices = {["default"] = 13.84, ["Fly"] = 28.67, ["Ride"] = 27.57, ["Fly|Ride"] = 71.51, ["Neon"] = 92.87, ["Neon|Ride"] = 123.38, ["Neon|Fly|Ride"] = 115.36, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://119212313534429"] = {name = "Giant Panda", prices = {["default"] = 5098.52, ["Ride"] = 6804.61, ["Fly|Ride"] = 4659.38, ["Neon"] = 35574.48, ["Neon|Fly|Ride"] = 24599.27, ["Mega|Fly|Ride"] = 85366.68}},
    ["rbxassetid://6060998707"] = {name = "Frost Fury", prices = {["default"] = 190.31, ["Fly"] = 271.09, ["Ride"] = 220.5, ["Fly|Ride"] = 242.82, ["Neon|Fly|Ride"] = 525, ["Mega|Fly|Ride"] = 1931.44}},
    ["rbxassetid://88882779021298"] = {name = "Kitty Bat", prices = {["default"] = 11.82, ["Fly"] = 57.64, ["Ride"] = 32.82, ["Fly|Ride"] = 99.91, ["Neon"] = 47.5, ["Neon|Fly"] = 147.67, ["Neon|Ride"] = 76.47, ["Neon|Fly|Ride"] = 144.35, ["Mega"] = 249.46, ["Mega|Ride"] = 275.63, ["Mega|Fly|Ride"] = 382.17}},
    ["rbxassetid://16441372760"] = {name = "Diamond Mahi Mahi", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Fly|Ride"] = 65.6, ["Neon"] = 17.07, ["Neon|Ride"] = 184.57}},
    ["rbxassetid://3199974169"] = {name = "Royal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://84714602656867"] = {name = "Slimingo", prices = {["default"] = 17.07, ["Fly"] = 120.73, ["Ride"] = 64.32, ["Fly|Ride"] = 114.18, ["Neon"] = 112.88, ["Neon|Fly"] = 307.99, ["Neon|Ride"] = 126.09, ["Neon|Fly|Ride"] = 260.37, ["Mega"] = 308.44, ["Mega|Ride"] = 385.18, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://3409443710"] = {name = "Giraffe", prices = {["default"] = 16304.58, ["Ride"] = 13374.83, ["Fly|Ride"] = 11287.5, ["Neon|Fly|Ride"] = 21000, ["Mega|Fly|Ride"] = 98171.69}},
    ["rbxassetid://121215031043780"] = {name = "Velocirooster", prices = {["default"] = 59.28, ["Ride"] = 100.32, ["Fly|Ride"] = 211.32, ["Neon"] = 470.66, ["Neon|Ride"] = 1050, ["Neon|Fly|Ride"] = 456.79, ["Mega"] = 2277.45, ["Mega|Fly|Ride"] = 2355.07}},
    ["rbxassetid://5067925034"] = {name = "Ninja Monkey", prices = {["default"] = 43.31, ["Fly"] = 100.09, ["Ride"] = 65.63, ["Fly|Ride"] = 103.69, ["Neon"] = 284.95, ["Neon|Fly"] = 461.41, ["Neon|Fly|Ride"] = 367.5, ["Mega|Fly|Ride"] = 1417.5}},
    ["rbxassetid://10618035564"] = {name = "Baku", prices = {["default"] = 16.02, ["Ride"] = 17.05, ["Fly|Ride"] = 43.32, ["Neon"] = 64.04, ["Neon|Ride"] = 69.09, ["Neon|Fly|Ride"] = 140.44, ["Mega"] = 442.91, ["Mega|Ride"] = 341.25, ["Mega|Fly|Ride"] = 384.56}},
    ["rbxassetid://13665641282"] = {name = "Shark Puppy", prices = {["default"] = 414.75, ["Fly"] = 554.96, ["Ride"] = 420, ["Fly|Ride"] = 446.25, ["Neon"] = 1640.63, ["Neon|Ride"] = 1384.69, ["Neon|Fly|Ride"] = 1443.75, ["Mega|Ride"] = 4724.98, ["Mega|Fly|Ride"] = 4579.32}},
    ["rbxassetid://119447343321908"] = {name = "Tealwood Monster", prices = {["default"] = 4.24, ["Ride"] = 37.17, ["Fly|Ride"] = 79, ["Neon"] = 21, ["Neon|Ride"] = 109.56, ["Mega"] = 164.07, ["Mega|Ride"] = 177.79, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://85568505745239"] = {name = "Latte Kitsune", prices = {["default"] = 90.57, ["Fly"] = 154.88, ["Ride"] = 96.06, ["Fly|Ride"] = 168, ["Neon"] = 380.63, ["Neon|Ride"] = 354.54, ["Neon|Fly|Ride"] = 426.56, ["Mega|Fly|Ride"] = 1575}},
    ["rbxassetid://3181727727"] = {name = "Griffin", prices = {["default"] = 16.02, ["Fly"] = 13.13, ["Ride"] = 23.13, ["Fly|Ride"] = 34.31, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 106.74, ["Mega"] = 2561.32, ["Mega|Fly|Ride"] = 480.21}},
    ["rbxassetid://4822753215"] = {name = "Golden Egg", prices = {["default"] = 9.83}},
    ["rbxassetid://116463571924920"] = {name = "Prismatic Butterfly", prices = {["default"] = 67.25, ["Ride"] = 78.75, ["Fly|Ride"] = 284.95, ["Neon"] = 236.25, ["Neon|Fly"] = 1707.56, ["Neon|Ride"] = 323.37, ["Neon|Fly|Ride"] = 384.21, ["Mega"] = 1707.56, ["Mega|Ride"] = 1353.08, ["Mega|Fly|Ride"] = 1380.82}},
    ["rbxassetid://8596153183"] = {name = "Chameleon", prices = {["default"] = 11.81, ["Fly"] = 46.16, ["Ride"] = 28.88, ["Fly|Ride"] = 82.67, ["Neon"] = 97.13, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 114.19, ["Neon|Fly|Ride"] = 215.41, ["Mega"] = 469.09, ["Mega|Ride"] = 470.59}},
    ["rbxassetid://110774856122162"] = {name = "Gemstone Egg", prices = {["default"] = 12.59}},
    ["rbxassetid://14892649590"] = {name = "Dire Stag", prices = {["default"] = 28.84, ["Fly"] = 209.99, ["Ride"] = 49.1, ["Fly|Ride"] = 276.86, ["Neon"] = 408.19, ["Neon|Ride"] = 170.78, ["Neon|Fly|Ride"] = 851.65, ["Mega"] = 1565.62, ["Mega|Fly|Ride"] = 808.86}},
    ["rbxassetid://106744890070136"] = {name = "Oakee Wizard", prices = {["default"] = 3.91, ["Ride"] = 30.19, ["Neon"] = 17.07, ["Neon|Ride"] = 143.03, ["Neon|Fly|Ride"] = 321.57, ["Mega"] = 107.63, ["Mega|Fly|Ride"] = 314.81}},
    ["rbxassetid://9938967576"] = {name = "Chocolate Chow-Chow", prices = {["default"] = 13.11, ["Ride"] = 32.03, ["Fly|Ride"] = 78.75, ["Neon"] = 106.74, ["Neon|Ride"] = 106.74, ["Neon|Fly|Ride"] = 149.43, ["Mega"] = 529.35, ["Mega|Ride"] = 615.81, ["Mega|Fly|Ride"] = 619.5}},
    ["rbxassetid://9174893483"] = {name = "Mechapup", prices = {["default"] = 393.75, ["Ride"] = 314.77, ["Fly|Ride"] = 307.91, ["Neon|Fly|Ride"] = 1821.75, ["Mega|Fly|Ride"] = 7887.9}},
    ["rbxassetid://15292843858"] = {name = "Mecha Meow", prices = {["default"] = 39.24, ["Ride"] = 31.15, ["Fly|Ride"] = 153.7, ["Neon"] = 143.07, ["Neon|Ride"] = 236.25, ["Mega"] = 656.25, ["Mega|Ride"] = 433.13, ["Mega|Fly|Ride"] = 538.1}},
    ["rbxassetid://15931200262"] = {name = "Cactus Friend", prices = {["default"] = 45.94, ["Ride"] = 60.38, ["Fly|Ride"] = 135.55, ["Neon"] = 853.78, ["Neon|Ride"] = 246.75, ["Neon|Fly|Ride"] = 249.38, ["Mega"] = 996.79, ["Mega|Fly|Ride"] = 853.69}},
    ["rbxassetid://127221459636244"] = {name = "Strawberry Shortcake Ducky", prices = {["default"] = 18.23, ["Fly"] = 53.08, ["Ride"] = 63.88, ["Fly|Ride"] = 143.03, ["Neon"] = 57.75, ["Neon|Fly"] = 196.88, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 238.87, ["Mega|Ride"] = 334.68, ["Mega|Fly|Ride"] = 398.72}},
    ["rbxassetid://4470748644"] = {name = "Frost Dragon", prices = {["default"] = 11287.5, ["Fly"] = 11535.71, ["Ride"] = 10060.32, ["Fly|Ride"] = 8137.5, ["Neon|Fly|Ride"] = 13778.63, ["Mega|Fly|Ride"] = 41998.95}},
    ["rbxassetid://15365667976"] = {name = "Chocolate Chip Bat Dragon", prices = {["default"] = 1443.75, ["Ride"] = 1165.49, ["Fly|Ride"] = 1179.94, ["Neon"] = 4725, ["Neon|Fly|Ride"] = 3018.74, ["Mega|Fly|Ride"] = 12862.5}},
    ["rbxassetid://16898343164"] = {name = "Pirate Ghost Capuchin Monkey", prices = {["default"] = 355.73, ["Ride"] = 334.69, ["Fly|Ride"] = 429.77, ["Neon"] = 1423.68, ["Neon|Ride"] = 1280.67, ["Neon|Fly|Ride"] = 2277.45, ["Mega"] = 14437.5, ["Mega|Fly|Ride"] = 6118.68}},
    ["rbxassetid://6404812772"] = {name = "Golden Ladybug", prices = {["default"] = 13.13, ["Fly"] = 20.77, ["Ride"] = 18.38, ["Fly|Ride"] = 45.76, ["Neon"] = 157.5, ["Neon|Ride"] = 85.39, ["Neon|Fly|Ride"] = 108.94, ["Mega|Ride"] = 566.64, ["Mega|Fly|Ride"] = 458.83}},
    ["rbxassetid://95029455226760"] = {name = "Easter Bunny", prices = {["default"] = 3.56, ["Fly"] = 78.75, ["Ride"] = 123.8, ["Neon"] = 18.38, ["Neon|Ride"] = 49.62, ["Mega"] = 139.13, ["Mega|Fly"] = 213.46, ["Mega|Ride"] = 143, ["Mega|Fly|Ride"] = 271.06}},
    ["rbxassetid://5307473113"] = {name = "Kitsune", prices = {["default"] = 30.19, ["Fly"] = 42.68, ["Ride"] = 41.64, ["Fly|Ride"] = 79.37, ["Neon|Ride"] = 135.18, ["Neon|Fly|Ride"] = 105, ["Mega|Fly|Ride"] = 524.98}},
    ["rbxassetid://4797806780"] = {name = "Golden Dragon", prices = {["default"] = 2.1, ["Fly"] = 21.36, ["Ride"] = 17.46, ["Fly|Ride"] = 41.99, ["Neon"] = 20.35, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 472.49, ["Mega|Fly|Ride"] = 341.48}},
    ["rbxassetid://135649428081307"] = {name = "Sakura Spirit", prices = {["default"] = 204.75, ["Fly"] = 283.85, ["Ride"] = 231, ["Fly|Ride"] = 262.5, ["Neon"] = 1181.41, ["Neon|Ride"] = 1423.68, ["Neon|Fly|Ride"] = 1155, ["Mega|Fly|Ride"] = 4440.19}},
    ["rbxassetid://11109110190"] = {name = "White Amazon", prices = {["default"] = 19.57, ["Fly"] = 45.75, ["Ride"] = 31.5, ["Fly|Ride"] = 79.84, ["Neon"] = 118.47, ["Neon|Ride"] = 143.03, ["Neon|Fly|Ride"] = 228.4, ["Mega|Ride"] = 640.26, ["Mega|Fly|Ride"] = 646.57}},
    ["rbxassetid://9475753542"] = {name = "Golden Albatross", prices = {["default"] = 8.56, ["Fly"] = 28.84, ["Ride"] = 20.14, ["Fly|Ride"] = 45, ["Neon"] = 70.88, ["Neon|Fly"] = 113.7, ["Neon|Ride"] = 83.26, ["Neon|Fly|Ride"] = 143.03, ["Mega"] = 1575, ["Mega|Ride"] = 569.84, ["Mega|Fly|Ride"] = 424.71}},
    ["rbxassetid://12778628831"] = {name = "Emperor Gorilla", prices = {["default"] = 401.47, ["Fly"] = 525, ["Ride"] = 448.97, ["Fly|Ride"] = 426.07, ["Mega|Ride"] = 5710.55, ["Mega|Fly|Ride"] = 8536.68}},
    ["rbxassetid://13672542902"] = {name = "Hot Doggo", prices = {["default"] = 1273.13, ["Ride"] = 1312.5, ["Fly|Ride"] = 1378.13, ["Neon"] = 6152.61, ["Neon|Fly|Ride"] = 3982.85, ["Mega|Ride"] = 14939.18, ["Mega|Fly|Ride"] = 14938.11}},
    ["rbxassetid://8070897995"] = {name = "Ice Golem", prices = {["default"] = 52.5, ["Fly"] = 79.32, ["Ride"] = 47.25, ["Fly|Ride"] = 85.32, ["Neon"] = 508.01, ["Neon|Ride"] = 228.4, ["Neon|Fly|Ride"] = 230.71, ["Mega|Fly|Ride"] = 984.38}},
    ["rbxassetid://128225904426926"] = {name = "Rose Dragon", prices = {["default"] = 161.59, ["Fly"] = 171.94, ["Ride"] = 191.17, ["Fly|Ride"] = 199.18, ["Neon"] = 552.23, ["Neon|Ride"] = 569.77, ["Neon|Fly|Ride"] = 590.62, ["Mega|Fly|Ride"] = 2746.8}},
    ["rbxassetid://13883274830"] = {name = "Pirate Hermit Crab", prices = {["default"] = 22.32, ["Ride"] = 36.75, ["Fly|Ride"] = 119.97, ["Neon"] = 399.15, ["Neon|Ride"] = 143.03, ["Neon|Fly|Ride"] = 395.95, ["Mega"] = 826.88, ["Mega|Ride"] = 694.68, ["Mega|Fly|Ride"] = 922.56}},
    ["rbxassetid://95213400890066"] = {name = "Diamond Hummingbird", prices = {["default"] = 122.07, ["Ride"] = 586.91, ["Fly|Ride"] = 307.99, ["Neon"] = 541.09, ["Neon|Fly|Ride"] = 533.61, ["Mega|Fly|Ride"] = 3845.86}},
    ["rbxassetid://10453528102"] = {name = "Diamond Butterfly", prices = {["default"] = 1443.75, ["Ride"] = 1769.21, ["Fly|Ride"] = 1378.12, ["Neon|Fly|Ride"] = 4987.5, ["Mega|Fly|Ride"] = 32012.51}},
    ["rbxassetid://12778628650"] = {name = "Astronaut Gorilla", prices = {["default"] = 57.64, ["Ride"] = 65.61, ["Fly|Ride"] = 175.88, ["Neon"] = 511.88, ["Neon|Fly|Ride"] = 747.07, ["Mega"] = 996.79, ["Mega|Ride"] = 2347.59, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://4708551306"] = {name = "Kangaroo", prices = {["default"] = 643.12, ["Ride"] = 643.13, ["Fly|Ride"] = 706.13, ["Neon|Ride"] = 1494.11, ["Neon|Fly|Ride"] = 1158.93, ["Mega|Fly|Ride"] = 2756.25}},
    ["rbxassetid://9542440966"] = {name = "Capricorn", prices = {["default"] = 36.28, ["Fly"] = 66.92, ["Ride"] = 41.06, ["Fly|Ride"] = 87.94, ["Neon|Ride"] = 154.59, ["Neon|Fly|Ride"] = 202.13, ["Mega|Fly|Ride"] = 851.55}},
    ["rbxassetid://9678195673"] = {name = "Ancient Dragon", prices = {["default"] = 2.37, ["Fly"] = 25.29, ["Ride"] = 17.28, ["Fly|Ride"] = 43.32, ["Neon"] = 17, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 82.67, ["Mega"] = 123.47, ["Mega|Fly"] = 170.73, ["Mega|Ride"] = 128.08, ["Mega|Fly|Ride"] = 241.5}},
    ["rbxassetid://132388343771587"] = {name = "Kelp Captain", prices = {["default"] = 31.16, ["Ride"] = 66.94, ["Fly|Ride"] = 244.13, ["Neon"] = 191.05, ["Neon|Ride"] = 249.38, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 1384.22}},
    ["rbxassetid://15148532648"] = {name = "Werewolf", prices = {["default"] = 325.84, ["Fly"] = 484.53, ["Ride"] = 327.33, ["Fly|Ride"] = 411.2, ["Neon"] = 1420.48, ["Neon|Ride"] = 1640.63, ["Neon|Fly|Ride"] = 1319.1, ["Mega|Fly|Ride"] = 6457.81}},
    ["rbxassetid://86323568215409"] = {name = "Tortoiseshell Guinea Pig", prices = {["default"] = 416.77, ["Ride"] = 393.75, ["Fly|Ride"] = 583.71, ["Neon|Fly|Ride"] = 1894.32, ["Mega|Fly|Ride"] = 7467.47}},
    ["rbxassetid://5973019152"] = {name = "Robo Dog", prices = {["default"] = 17.07, ["Fly"] = 21, ["Ride"] = 20.79, ["Fly|Ride"] = 44.63, ["Neon|Ride"] = 101.54, ["Neon|Fly|Ride"] = 106.74, ["Mega|Fly|Ride"] = 587.97}},
    ["rbxassetid://7734928470"] = {name = "Halloween Golden Mummy Cat", prices = {["default"] = 5.91, ["Ride"] = 22.99, ["Fly|Ride"] = 76.85, ["Neon"] = 72.19, ["Neon|Ride"] = 80.06, ["Neon|Fly|Ride"] = 143.03, ["Mega"] = 683.03, ["Mega|Ride"] = 3304.88, ["Mega|Fly|Ride"] = 477.75}},
    ["rbxassetid://137429532189183"] = {name = "Fire Stallion", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Fly|Ride"] = 196.88, ["Neon"] = 14.42, ["Neon|Fly"] = 307.99, ["Neon|Ride"] = 38.43, ["Neon|Fly|Ride"] = 124.69, ["Mega"] = 108.15, ["Mega|Ride"] = 133.88, ["Mega|Fly|Ride"] = 271.06}},
    ["rbxassetid://7215324578"] = {name = "Axolotl", prices = {["default"] = 36.31, ["Fly"] = 52.5, ["Ride"] = 39.38, ["Fly|Ride"] = 78.75, ["Neon"] = 262.5, ["Neon|Ride"] = 170.78, ["Neon|Fly|Ride"] = 217.2, ["Mega|Fly|Ride"] = 725.63}},
    ["rbxassetid://111805565268081"] = {name = "Black Widow", prices = {["default"] = 30.18, ["Ride"] = 108.43, ["Fly|Ride"] = 307.99, ["Neon"] = 262.5, ["Neon|Ride"] = 327.66, ["Neon|Fly|Ride"] = 213.46, ["Mega"] = 1423.68, ["Mega|Ride"] = 1357.35, ["Mega|Fly|Ride"] = 1246.88}},
    ["rbxassetid://103653773461193"] = {name = "Sunglider", prices = {["default"] = 12.79, ["Fly"] = 39.37, ["Ride"] = 24.5, ["Fly|Ride"] = 36.75, ["Neon"] = 114.2, ["Neon|Ride"] = 77.16, ["Neon|Fly|Ride"] = 138.75, ["Mega|Ride"] = 333.36, ["Mega|Fly|Ride"] = 401}},
    ["rbxassetid://6498256069"] = {name = "Shark", prices = {["default"] = 34.13, ["Fly"] = 70.39, ["Ride"] = 39.35, ["Fly|Ride"] = 70.88, ["Neon"] = 170.78, ["Neon|Ride"] = 207.06, ["Neon|Fly|Ride"] = 213.46, ["Mega"] = 1494.11, ["Mega|Fly|Ride"] = 749.44}},
    ["rbxassetid://8663440945"] = {name = "Lunar Gold Tiger", prices = {["default"] = 2.63, ["Fly"] = 47.25, ["Ride"] = 17.05, ["Fly|Ride"] = 44.18, ["Neon"] = 23.08, ["Neon|Ride"] = 32.81, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 1707.56, ["Mega|Ride"] = 283.76, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://94185217299816"] = {name = "Dracula Parrot", prices = {["default"] = 3.75, ["Fly"] = 62.3, ["Ride"] = 22.97, ["Fly|Ride"] = 85.39, ["Neon"] = 21, ["Neon|Fly"] = 243.87, ["Neon|Ride"] = 81.9, ["Neon|Fly|Ride"] = 123.44, ["Mega"] = 187.85, ["Mega|Fly"] = 177.17, ["Mega|Ride"] = 170.63, ["Mega|Fly|Ride"] = 421.52}},
    ["rbxassetid://4621220431"] = {name = "Golden Rat", prices = {["default"] = 32.82, ["Fly"] = 39.53, ["Ride"] = 47.25, ["Fly|Ride"] = 78.75, ["Neon"] = 224.14, ["Neon|Ride"] = 183.75, ["Neon|Fly|Ride"] = 165.38, ["Mega"] = 1067.22, ["Mega|Fly|Ride"] = 934.79}},
    ["rbxassetid://11506045996"] = {name = "Strawberry Shortcake Bat Dragon", prices = {["default"] = 1443.75, ["Fly"] = 1707.36, ["Ride"] = 1312.5, ["Fly|Ride"] = 1312.49, ["Neon|Fly|Ride"] = 3674.99, ["Mega|Fly|Ride"] = 11812.5}},
    ["rbxassetid://11758583912"] = {name = "Winged Tiger", prices = {["default"] = 295.32, ["Fly"] = 505.88, ["Ride"] = 328.13, ["Fly|Ride"] = 398.98, ["Neon|Ride"] = 1918.86, ["Neon|Fly|Ride"] = 2020.26, ["Mega|Fly|Ride"] = 8137.5}},
    ["rbxassetid://101160794933271"] = {name = "Matcha Cat", prices = {["default"] = 169.31, ["Fly"] = 261.13, ["Ride"] = 208.69, ["Fly|Ride"] = 284.93, ["Neon"] = 1201.7, ["Neon|Ride"] = 1188.74, ["Neon|Fly|Ride"] = 1081.5, ["Mega|Fly|Ride"] = 4612.39}},
    ["rbxassetid://13892790514"] = {name = "Urban Egg", prices = {["default"] = 40.68}},
    ["rbxassetid://13104109574"] = {name = "Spinosaurus", prices = {["default"] = 32.81, ["Ride"] = 49.06, ["Fly|Ride"] = 143.03, ["Neon"] = 276.86, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 418.98, ["Mega"] = 1153.52, ["Mega|Fly|Ride"] = 1230.45}},
    ["rbxassetid://4115248712"] = {name = "Shadow Dragon", prices = {["default"] = 32016.38, ["Fly"] = 32812.5, ["Ride"] = 26142.36, ["Fly|Ride"] = 15617.44, ["Neon|Fly|Ride"] = 35043.75, ["Mega|Fly|Ride"] = 107630.52}},
    ["rbxassetid://71457697470071"] = {name = "Arctic Dusk Dragon", prices = {["default"] = 137.59, ["Fly"] = 185.07, ["Ride"] = 138.43, ["Fly|Ride"] = 199.56, ["Neon"] = 640.35, ["Neon|Fly"] = 1086.58, ["Neon|Ride"] = 503.74, ["Neon|Fly|Ride"] = 525, ["Mega"] = 6403.28, ["Mega|Ride"] = 6457.81, ["Mega|Fly|Ride"] = 2132.04}},
    ["rbxassetid://8566683457"] = {name = "Giant Gold Scarab", prices = {["default"] = 168, ["Ride"] = 298.79, ["Fly|Ride"] = 212.63, ["Neon|Fly|Ride"] = 1692.2}},
    ["rbxassetid://16116063171"] = {name = "Rainbow Dragon", prices = {["default"] = 111.56, ["Fly"] = 328.13, ["Ride"] = 128.06, ["Fly|Ride"] = 233.49, ["Neon"] = 399.15, ["Neon|Ride"] = 615.97, ["Neon|Fly|Ride"] = 492.19, ["Mega"] = 14230.22, ["Mega|Fly|Ride"] = 3201.27}},
    ["rbxassetid://9938967130"] = {name = "Black Chow-Chow", prices = {["default"] = 15.74, ["Fly"] = 52.5, ["Ride"] = 36.75, ["Fly|Ride"] = 126, ["Neon"] = 192.11, ["Neon|Ride"] = 84, ["Neon|Fly|Ride"] = 139.82, ["Mega|Fly|Ride"] = 569.84}},
    ["rbxassetid://116467943923352"] = {name = "Haetae", prices = {["default"] = 3780.18, ["Ride"] = 3150, ["Fly|Ride"] = 2887.5, ["Neon|Fly|Ride"] = 9973.69, ["Mega|Fly|Ride"] = 52353.26}},
    ["rbxassetid://6531232495"] = {name = "Peacock", prices = {["default"] = 15.75, ["Fly"] = 49.46, ["Ride"] = 31.15, ["Fly|Ride"] = 64.32, ["Neon|Ride"] = 284.95, ["Neon|Fly|Ride"] = 137.82, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://12557346746"] = {name = "Naga Dragon", prices = {["default"] = 28.75, ["Fly"] = 49.19, ["Ride"] = 42.7, ["Fly|Ride"] = 91.8, ["Neon"] = 129.94, ["Neon|Fly|Ride"] = 269.07, ["Mega|Ride"] = 1172.75, ["Mega|Fly|Ride"] = 1074.46}},
    ["rbxassetid://127697654557674"] = {name = "Candicorn", prices = {["default"] = 538.13, ["Fly"] = 711.76, ["Ride"] = 538.13, ["Fly|Ride"] = 643.13, ["Neon"] = 1592.29, ["Neon|Ride"] = 1515.99, ["Neon|Fly|Ride"] = 1312.5, ["Mega|Ride"] = 7688.23, ["Mega|Fly|Ride"] = 5535.8}},
    ["rbxassetid://4281674580"] = {name = "King Bee", prices = {["default"] = 14.44, ["Fly"] = 24.67, ["Ride"] = 21, ["Fly|Ride"] = 48.57, ["Neon"] = 123.44, ["Neon|Ride"] = 76.13, ["Neon|Fly|Ride"] = 105, ["Mega|Fly|Ride"] = 447.29}},
    ["rbxassetid://17822543288"] = {name = "Blue Betta Fish", prices = {["default"] = 15.75, ["Ride"] = 42.7, ["Fly|Ride"] = 91.88, ["Neon"] = 71.52, ["Neon|Ride"] = 87.53, ["Neon|Fly|Ride"] = 711.84, ["Mega"] = 569.9}},
    ["rbxassetid://102300026415493"] = {name = "Moose Calf", prices = {["default"] = 78.75, ["Ride"] = 99.75, ["Fly|Ride"] = 249.38, ["Neon"] = 922.8, ["Neon|Ride"] = 459.38, ["Neon|Fly|Ride"] = 612.6, ["Mega|Fly|Ride"] = 2204.62}},
    ["rbxassetid://78419574214060"] = {name = "Christmas Spirit", prices = {["default"] = 10.49, ["Fly"] = 45.93, ["Ride"] = 39.37, ["Fly|Ride"] = 107.82, ["Neon"] = 43.56, ["Neon|Fly"] = 91.87, ["Neon|Ride"] = 57.18, ["Neon|Fly|Ride"] = 128.07, ["Mega"] = 173.25, ["Mega|Ride"] = 190.2, ["Mega|Fly|Ride"] = 316.31}},
    ["rbxassetid://130642623661179"] = {name = "Cryptid", prices = {["default"] = 3601.5, ["Fly"] = 3999.44, ["Ride"] = 3543.75, ["Fly|Ride"] = 3337.84, ["Neon"] = 9227.76, ["Neon|Ride"] = 16919.09, ["Neon|Fly|Ride"] = 6825, ["Mega"] = 64032.76, ["Mega|Fly|Ride"] = 30449.25}},
    ["rbxassetid://101130894252942"] = {name = "Peach Owl", prices = {["default"] = 33.09, ["Fly"] = 55.5, ["Ride"] = 57.75, ["Fly|Ride"] = 131.25, ["Neon"] = 184.57, ["Neon|Ride"] = 228.4, ["Neon|Fly|Ride"] = 340.3, ["Mega|Ride"] = 744.84, ["Mega|Fly|Ride"] = 615.81}},
    ["rbxassetid://4440866649"] = {name = "Owl", prices = {["default"] = 7192.5, ["Ride"] = 7796.15, ["Fly|Ride"] = 6234.38, ["Neon|Fly|Ride"] = 14700, ["Mega|Fly|Ride"] = 50728.13}},
    ["rbxassetid://6836687169"] = {name = "Golden Griffin", prices = {["default"] = 2.52, ["Fly"] = 20.22, ["Ride"] = 15.99, ["Fly|Ride"] = 35.44, ["Neon"] = 15.74, ["Neon|Fly"] = 106.32, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 76.07, ["Mega"] = 141.48, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://76198828333546"] = {name = "Hippogriff", prices = {["default"] = 13.17, ["Fly"] = 21.36, ["Ride"] = 27.2, ["Fly|Ride"] = 52.49, ["Neon"] = 106.32, ["Neon|Fly"] = 284.95, ["Neon|Ride"] = 104.99, ["Neon|Fly|Ride"] = 153.57, ["Mega|Fly"] = 354.38, ["Mega|Ride"] = 1204.24, ["Mega|Fly|Ride"] = 624.75}},
    ["rbxassetid://112567270488274"] = {name = "Crystal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://10695038557"] = {name = "Maneki-Neko", prices = {["default"] = 10.19, ["Ride"] = 33.75, ["Fly|Ride"] = 196.88, ["Neon"] = 71.99, ["Neon|Ride"] = 83.98, ["Neon|Fly|Ride"] = 143.07, ["Mega"] = 1050, ["Mega|Ride"] = 610.32, ["Mega|Fly|Ride"] = 748.13}},
    ["rbxassetid://16911441596"] = {name = "Royal Capuchin Monkey", prices = {["default"] = 35.43, ["Fly"] = 112.27, ["Ride"] = 51.14, ["Fly|Ride"] = 99.75, ["Neon"] = 181.43, ["Neon|Ride"] = 213.46, ["Mega"] = 2047.5, ["Mega|Fly|Ride"] = 1099.88}},
    ["rbxassetid://6963387165"] = {name = "Cobra", prices = {["default"] = 14.04, ["Fly"] = 31.15, ["Ride"] = 19.24, ["Fly|Ride"] = 36.29, ["Neon"] = 85.39, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 114.2, ["Mega"] = 1139.79, ["Mega|Ride"] = 536.75, ["Mega|Fly|Ride"] = 640.26}},
    ["rbxassetid://3409444171"] = {name = "Safari Egg", prices = {["default"] = 8888.24}},
    ["rbxassetid://3743740864"] = {name = "Jungle Egg", prices = {["default"] = 3185.14}},
    ["rbxassetid://10321884333"] = {name = "Japan Egg", prices = {["default"] = 19.67}},
    ["rbxassetid://11109117895"] = {name = "Diamond Amazon", prices = {["default"] = 262.5, ["Fly"] = 426.85, ["Ride"] = 290.94, ["Fly|Ride"] = 196.88, ["Neon|Fly|Ride"] = 1707.56}},
    ["rbxassetid://102144672439627"] = {name = "Berry Cool Cube", prices = {["default"] = 18.09, ["Fly"] = 132.34, ["Ride"] = 39.38, ["Fly|Ride"] = 307.99, ["Neon"] = 65.63, ["Neon|Ride"] = 93.93, ["Mega"] = 548.63, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 628.69}},
    ["rbxassetid://17183502626"] = {name = "Garden Egg", prices = {["default"] = 8.54}},
    ["rbxassetid://16722909609"] = {name = "Striped Eggy", prices = {["default"] = 11.75, ["Ride"] = 26.24, ["Neon"] = 262.5, ["Neon|Ride"] = 249.38, ["Mega"] = 1050, ["Mega|Fly"] = 847.39, ["Mega|Ride"] = 768.32, ["Mega|Fly|Ride"] = 783.25}},
    ["rbxassetid://4440866155"] = {name = "Farm Egg", prices = {["default"] = 2559.38}},
    ["rbxassetid://88361277330582"] = {name = "Naughty Mistletroll", prices = {["default"] = 86.63, ["Ride"] = 122.73, ["Fly|Ride"] = 230.53, ["Neon"] = 328.13, ["Neon|Ride"] = 284.95, ["Neon|Fly|Ride"] = 1138.73, ["Mega|Fly|Ride"] = 1262.38}},
    ["rbxassetid://12778919221"] = {name = "Yule Log Dog", prices = {["default"] = 52.5, ["Ride"] = 63, ["Fly|Ride"] = 157.5, ["Neon"] = 185.07, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 615.99, ["Mega|Ride"] = 967.85, ["Mega|Fly|Ride"] = 892.5}},
    ["rbxassetid://13104112588"] = {name = "Owlbear", prices = {["default"] = 152.96, ["Fly"] = 284.93, ["Ride"] = 170.63, ["Fly|Ride"] = 209.19, ["Neon"] = 1280.37, ["Neon|Ride"] = 721.88, ["Neon|Fly|Ride"] = 922.63, ["Mega"] = 3734.19, ["Mega|Fly|Ride"] = 2821.88}},
    ["rbxassetid://11192035130"] = {name = "Undead Jousting Horse", prices = {["default"] = 871.5, ["Fly"] = 2561.02, ["Ride"] = 846.57, ["Fly|Ride"] = 840, ["Neon|Fly|Ride"] = 3281.25, ["Mega|Fly|Ride"] = 15652}},
    ["rbxassetid://106575933009346"] = {name = "Fairytale Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://96044273915258"] = {name = "Endangered Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://129993159377616"] = {name = "Peahen", prices = {["default"] = 10.48, ["Fly"] = 145.69, ["Ride"] = 32.82, ["Fly|Ride"] = 86.63, ["Neon"] = 84.93, ["Neon|Ride"] = 100.33, ["Neon|Fly|Ride"] = 256.14, ["Mega"] = 922.82, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://12732812236"] = {name = "Tio De Nadal", prices = {["default"] = 314.84, ["Fly"] = 2100, ["Ride"] = 262.5, ["Fly|Ride"] = 320.18, ["Neon|Ride"] = 2518.64, ["Neon|Fly|Ride"] = 2561.32, ["Mega"] = 9249.55, ["Mega|Fly|Ride"] = 9675.26}},
    ["rbxassetid://13936755787"] = {name = "Wrapped Doll", prices = {["default"] = 38.43}},
    ["rbxassetid://136441478335419"] = {name = "Emberlight", prices = {["default"] = 10.5, ["Ride"] = 40.69, ["Fly|Ride"] = 166.11, ["Neon"] = 60.89, ["Neon|Ride"] = 104.97, ["Neon|Fly|Ride"] = 498.33, ["Mega"] = 327.48, ["Mega|Ride"] = 369.23, ["Mega|Fly|Ride"] = 408.24}},
    ["rbxassetid://17120184484"] = {name = "Rosy Maple Moth", prices = {["default"] = 6.4, ["Fly"] = 42.71, ["Ride"] = 26.25, ["Fly|Ride"] = 32.82, ["Neon"] = 39.38, ["Neon|Ride"] = 80.06, ["Neon|Fly|Ride"] = 111.57, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 228.37}},
    ["rbxassetid://15932251755"] = {name = "Royal Desert Egg", prices = {["default"] = 67.89}},
    ["rbxassetid://8143039289"] = {name = "Golden Walrus", prices = {["default"] = 20.98, ["Fly"] = 36.29, ["Ride"] = 31.5, ["Fly|Ride"] = 93.92, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 201.88, ["Mega"] = 541.09, ["Mega|Ride"] = 1203.68, ["Mega|Fly|Ride"] = 557.21}},
    ["rbxassetid://12187391973"] = {name = "Firefly", prices = {["default"] = 27.64, ["Fly"] = 32.82, ["Ride"] = 35.44, ["Fly|Ride"] = 45.94, ["Neon"] = 157.96, ["Neon|Fly"] = 239.94, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 170.78, ["Mega|Ride"] = 823.8, ["Mega|Fly|Ride"] = 615.51}},
    ["rbxassetid://3743647944"] = {name = "Parrot", prices = {["default"] = 5976.41, ["Fly"] = 6450.94, ["Ride"] = 6562.5, ["Fly|Ride"] = 5075.43, ["Neon|Ride"] = 14230.22, ["Neon|Fly|Ride"] = 9026.07, ["Mega|Fly|Ride"] = 32905.88}},
    ["rbxassetid://128454622445076"] = {name = "Dimension Drifter", prices = {["default"] = 4.64, ["Fly"] = 153.49, ["Ride"] = 32.03, ["Fly|Ride"] = 81.13, ["Neon"] = 54.45, ["Neon|Ride"] = 85.31, ["Neon|Fly|Ride"] = 242.27, ["Mega"] = 308.01, ["Mega|Ride"] = 284.93, ["Mega|Fly|Ride"] = 424.91}},
    ["rbxassetid://15931761708"] = {name = "Desert Egg", prices = {["default"] = 13.12}},
    ["rbxassetid://17747001377"] = {name = "Majestic Pony", prices = {["default"] = 104.37, ["Fly"] = 157.94, ["Ride"] = 144.34, ["Fly|Ride"] = 222, ["Neon"] = 725.71, ["Neon|Ride"] = 392.7, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 2231.25, ["Mega|Fly|Ride"] = 1907.67}},
    ["rbxassetid://94487786469241"] = {name = "Vanilla Penguin", prices = {["default"] = 54.57, ["Fly"] = 100.32, ["Ride"] = 68.25, ["Fly|Ride"] = 84, ["Neon"] = 244.39, ["Neon|Ride"] = 284.95, ["Neon|Fly|Ride"] = 320.18, ["Mega|Ride"] = 1077.08, ["Mega|Fly|Ride"] = 978.69}},
    ["rbxassetid://6498256211"] = {name = "Octopus", prices = {["default"] = 21.84, ["Fly"] = 70.88, ["Ride"] = 27.57, ["Fly|Ride"] = 64.13, ["Neon"] = 154.59, ["Neon|Ride"] = 124.69, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 590.63, ["Mega|Fly|Ride"] = 587.89}},
    ["rbxassetid://110654583245787"] = {name = "Sea Turtle", prices = {["default"] = 3.93, ["Fly"] = 58.93, ["Ride"] = 19.67, ["Fly|Ride"] = 76.84, ["Neon"] = 20.22, ["Neon|Ride"] = 62.3, ["Neon|Fly|Ride"] = 154.59, ["Mega"] = 143.07, ["Mega|Fly"] = 918.75, ["Mega|Ride"] = 185.69, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://8596147681"] = {name = "Squid", prices = {["default"] = 13.11, ["Ride"] = 26.25, ["Fly|Ride"] = 91.88, ["Neon"] = 63.88, ["Neon|Fly"] = 128.07, ["Neon|Ride"] = 78.96, ["Neon|Fly|Ride"] = 143.03, ["Mega|Ride"] = 395.79, ["Mega|Fly|Ride"] = 470.59}},
    ["rbxassetid://9226723356"] = {name = "Winged Horse", prices = {["default"] = 15.73, ["Fly"] = 24.94, ["Ride"] = 24.55, ["Fly|Ride"] = 46.65, ["Neon"] = 138.75, ["Neon|Fly"] = 212.63, ["Neon|Ride"] = 128.07, ["Neon|Fly|Ride"] = 130.01, ["Mega|Fly|Ride"] = 812.39}},
    ["rbxassetid://4733386633"] = {name = "Aussie Egg", prices = {["default"] = 259.88}},
    ["rbxassetid://121951206021245"] = {name = "Kiwi Kiwi", prices = {["default"] = 13.13, ["Ride"] = 149.4, ["Neon"] = 88.99, ["Neon|Fly|Ride"] = 711.84, ["Mega"] = 422.63, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 746.96}},
    ["rbxassetid://9602676771"] = {name = "Diamond Albatross", prices = {["default"] = 130.37, ["Fly"] = 127.01, ["Ride"] = 341.48, ["Fly|Ride"] = 132.35}},
    ["rbxassetid://79965389436178"] = {name = "Sushi Penguin", prices = {["default"] = 42, ["Ride"] = 65.63, ["Fly|Ride"] = 213.46, ["Neon"] = 228.4, ["Neon|Ride"] = 288.74, ["Neon|Fly|Ride"] = 317.62, ["Mega"] = 729.75, ["Mega|Ride"] = 885.02, ["Mega|Fly|Ride"] = 958.13}},
    ["rbxassetid://126930507653265"] = {name = "Grim Dragon", prices = {["default"] = 459.38, ["Fly"] = 615.89, ["Ride"] = 495.66, ["Fly|Ride"] = 519.75, ["Neon|Ride"] = 2100, ["Neon|Fly|Ride"] = 1509.38, ["Mega|Fly|Ride"] = 6114.41}},
    ["rbxassetid://87328715505907"] = {name = "Silverback Gorilla", prices = {["default"] = 179.81, ["Ride"] = 210, ["Fly|Ride"] = 276.94, ["Neon"] = 1050, ["Neon|Ride"] = 996.79, ["Neon|Fly|Ride"] = 922.82, ["Mega"] = 8253.84, ["Mega|Fly|Ride"] = 3837.25}},
    ["rbxassetid://12733311267"] = {name = "Fool Egg", prices = {["default"] = 73.5}},
    ["rbxassetid://139472202653768"] = {name = "Admin Abuse Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://8938702589"] = {name = "Hawk", prices = {["default"] = 10.5, ["Fly"] = 26.25, ["Ride"] = 23.08, ["Fly|Ride"] = 64.04, ["Neon"] = 99.75, ["Neon|Ride"] = 84.58, ["Neon|Fly|Ride"] = 93.19, ["Mega|Ride"] = 426.85, ["Mega|Fly|Ride"] = 424.71}},
    ["rbxassetid://8938703243"] = {name = "Fallow Deer", prices = {["default"] = 308.44, ["Fly"] = 461.14, ["Ride"] = 295.32, ["Fly|Ride"] = 380.62, ["Neon"] = 1352.16, ["Neon|Ride"] = 1169.98, ["Neon|Fly|Ride"] = 996.79, ["Mega|Fly|Ride"] = 3821.99}},
    ["rbxassetid://4822753124"] = {name = "Diamond Egg", prices = {["default"] = 14.44}},
    ["rbxassetid://114823420678686"] = {name = "Dragonfruit Fox", prices = {["default"] = 59.07, ["Fly"] = 142.25, ["Ride"] = 89.86, ["Fly|Ride"] = 174.93, ["Neon"] = 328.13, ["Neon|Fly"] = 590.63, ["Neon|Ride"] = 347.82, ["Neon|Fly|Ride"] = 485.63, ["Mega"] = 1260, ["Mega|Ride"] = 1355.21, ["Mega|Fly|Ride"] = 1538.35}},
    ["rbxassetid://102844319137806"] = {name = "Pineapple Owl", prices = {["default"] = 154.61, ["Fly"] = 154.55, ["Ride"] = 192.94, ["Fly|Ride"] = 408.19, ["Neon|Ride"] = 903.94, ["Neon|Fly|Ride"] = 798.29, ["Mega|Fly|Ride"] = 2987.84}},
    ["rbxassetid://82296650763619"] = {name = "Angus Bull", prices = {["default"] = 5.25, ["Fly"] = 62.27, ["Ride"] = 27.76, ["Fly|Ride"] = 105, ["Neon"] = 26.25, ["Neon|Ride"] = 153.49, ["Mega"] = 236.25, ["Mega|Ride"] = 212.81, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://12917347755"] = {name = "Sunrise Duckling", prices = {["default"] = 10.5, ["Fly"] = 46.16, ["Ride"] = 34.61, ["Fly|Ride"] = 50.17, ["Neon"] = 78.75, ["Neon|Fly"] = 157.97, ["Neon|Ride"] = 114.13, ["Neon|Fly|Ride"] = 127.32}},
    ["rbxassetid://139217275750567"] = {name = "Winter Buck", prices = {["default"] = 11.82, ["Fly"] = 39.38, ["Ride"] = 19.69, ["Fly|Ride"] = 89.25, ["Neon"] = 65.63, ["Neon|Ride"] = 115.27, ["Neon|Fly|Ride"] = 170.73, ["Mega"] = 315, ["Mega|Ride"] = 276.78, ["Mega|Fly|Ride"] = 1017.19}},
    ["rbxassetid://114331718573822"] = {name = "Mochi Meow", prices = {["default"] = 3.93, ["Fly"] = 339.28, ["Ride"] = 41.64, ["Fly|Ride"] = 91.88, ["Neon"] = 14.44, ["Neon|Ride"] = 44.87, ["Neon|Fly|Ride"] = 129.94, ["Mega"] = 115.5, ["Mega|Fly"] = 305.84, ["Mega|Ride"] = 154.6, ["Mega|Fly|Ride"] = 246.75}},
    ["rbxassetid://112560568221286"] = {name = "Strawberry Penguin", prices = {["default"] = 316.18, ["Fly"] = 421.52, ["Ride"] = 315, ["Fly|Ride"] = 367.5, ["Neon"] = 1844.16, ["Neon|Ride"] = 1601.25, ["Neon|Fly|Ride"] = 1707.56, ["Mega|Fly|Ride"] = 5459.15}},
    ["rbxassetid://116818749091454"] = {name = "Dango Penguins", prices = {["default"] = 57.62, ["Fly"] = 143.03, ["Ride"] = 89.24, ["Fly|Ride"] = 183.54, ["Neon"] = 367.49, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 426.02, ["Mega"] = 946.32, ["Mega|Ride"] = 1280.51, ["Mega|Fly|Ride"] = 1115.63}},
    ["rbxassetid://12480100169"] = {name = "Tree Kangaroo", prices = {["default"] = 65.55, ["Fly"] = 143, ["Ride"] = 74.55, ["Neon|Ride"] = 318.28, ["Neon|Fly|Ride"] = 314.84, ["Mega|Fly|Ride"] = 1377.83}},
    ["rbxassetid://75106733244906"] = {name = "Golden Hummingbird", prices = {["default"] = 20.29, ["Fly"] = 65.63, ["Ride"] = 58.22, ["Fly|Ride"] = 208.13, ["Neon"] = 528.29, ["Neon|Ride"] = 456.18, ["Mega|Fly|Ride"] = 691.69}},
    ["rbxassetid://76354526914534"] = {name = "Frostclaw", prices = {["default"] = 17.99, ["Ride"] = 50.17, ["Fly|Ride"] = 96.07, ["Neon"] = 95.75, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 181.43, ["Mega"] = 393.75, ["Mega|Ride"] = 242.82, ["Mega|Fly|Ride"] = 412.97}},
    ["rbxassetid://121712578077668"] = {name = "Blue Whale", prices = {["default"] = 2.37, ["Fly"] = 25.62, ["Ride"] = 21.93, ["Neon"] = 13.13, ["Neon|Fly"] = 34.13, ["Neon|Ride"] = 32.03, ["Neon|Fly|Ride"] = 92.53, ["Mega"] = 116.82, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 188.99}},
    ["rbxassetid://76035105070441"] = {name = "Fairy Bat Dragon", prices = {["default"] = 797.1, ["Fly"] = 1032.24, ["Ride"] = 830.29, ["Fly|Ride"] = 771.75, ["Neon"] = 2983.95, ["Neon|Ride"] = 1968.75, ["Neon|Fly|Ride"] = 2218.13, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 5872.06}},
    ["rbxassetid://105346917979221"] = {name = "Aurora Fox", prices = {["default"] = 156.19, ["Fly"] = 308.02, ["Ride"] = 179.75, ["Fly|Ride"] = 144.38, ["Neon"] = 769.38, ["Neon|Fly"] = 2134.43, ["Neon|Ride"] = 710.78, ["Neon|Fly|Ride"] = 747.07, ["Mega"] = 10672.13, ["Mega|Ride"] = 5843.16, ["Mega|Fly|Ride"] = 2965.44}},
    ["rbxassetid://120475294381736"] = {name = "Glormy Hound", prices = {["default"] = 72.58, ["Fly"] = 100.33, ["Ride"] = 91.88, ["Fly|Ride"] = 143.03, ["Neon"] = 276.86, ["Neon|Ride"] = 296.63, ["Neon|Fly|Ride"] = 347.92, ["Mega|Ride"] = 1224.57, ["Mega|Fly|Ride"] = 1305.4}},
    ["rbxassetid://15570696642"] = {name = "Glacier Kitsune", prices = {["default"] = 138.91, ["Fly"] = 269.07, ["Ride"] = 136.5, ["Fly|Ride"] = 210, ["Neon"] = 853.78, ["Neon|Fly|Ride"] = 577.5, ["Mega"] = 5692.53, ["Mega|Fly|Ride"] = 3985.57}},
    ["rbxassetid://16548792521"] = {name = "Golden Hamster", prices = {["default"] = 18.38, ["Ride"] = 27.62, ["Fly|Ride"] = 71.52, ["Neon"] = 154.59, ["Neon|Ride"] = 143.03, ["Neon|Fly|Ride"] = 262.5, ["Mega|Ride"] = 691.92, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://12935498875"] = {name = "Field Mouse", prices = {["default"] = 239.29, ["Ride"] = 217.88, ["Fly|Ride"] = 424.77, ["Neon"] = 1044.81, ["Neon|Ride"] = 787.5, ["Neon|Fly|Ride"] = 1150.47, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 3412.5}},
    ["rbxassetid://16548793509"] = {name = "Diamond Hamster", prices = {["default"] = 155.82, ["Ride"] = 393.75, ["Mega|Fly|Ride"] = 1993.32}},
    ["rbxassetid://78823655016197"] = {name = "Jekyll Hydra", prices = {["default"] = 1173.96, ["Fly"] = 1315.09, ["Ride"] = 984.38, ["Fly|Ride"] = 1049.99, ["Neon"] = 13125, ["Neon|Ride"] = 4268.86, ["Neon|Fly|Ride"] = 3630.34, ["Mega"] = 51226.22, ["Mega|Fly|Ride"] = 15093.75}},
    ["rbxassetid://96735424372947"] = {name = "Glormy Dolphin", prices = {["default"] = 9.06, ["Fly"] = 65.63, ["Ride"] = 21, ["Fly|Ride"] = 82.21, ["Neon"] = 55.46, ["Neon|Fly"] = 284.95, ["Neon|Ride"] = 54.55, ["Neon|Fly|Ride"] = 153.57, ["Mega"] = 234.93, ["Mega|Ride"] = 249.38, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://16898331554"] = {name = "Princess Capuchin Monkey", prices = {["default"] = 41.99, ["Fly"] = 143, ["Ride"] = 45.94, ["Fly|Ride"] = 177.65, ["Neon"] = 206.07, ["Neon|Fly"] = 284.95, ["Neon|Ride"] = 237.57, ["Neon|Fly|Ride"] = 354.15, ["Mega|Ride"] = 482.33, ["Mega|Fly|Ride"] = 1403.17}},
    ["rbxassetid://4315743450"] = {name = "Queen Bee", prices = {["default"] = 57.2, ["Fly"] = 69.57, ["Ride"] = 78.75, ["Fly|Ride"] = 62.34, ["Neon|Ride"] = 410.81, ["Neon|Fly|Ride"] = 393.75, ["Mega|Fly|Ride"] = 1195.69}},
    ["rbxassetid://5067924789"] = {name = "Monkey King", prices = {["default"] = 1850.57, ["Ride"] = 846.57, ["Fly|Ride"] = 855.75, ["Neon|Fly|Ride"] = 4665.88, ["Mega|Fly|Ride"] = 15750}},
    ["rbxassetid://10284283561"] = {name = "Black-Chested Pheasant", prices = {["default"] = 426.57, ["Ride"] = 563.45, ["Fly|Ride"] = 356.46, ["Neon|Ride"] = 1707.56, ["Neon|Fly|Ride"] = 1260}},
    ["rbxassetid://15504845135"] = {name = "Candy Hare", prices = {["default"] = 95.82, ["Ride"] = 118.13, ["Fly|Ride"] = 249.71, ["Neon"] = 533.61, ["Neon|Ride"] = 413.02, ["Neon|Fly|Ride"] = 584.99, ["Mega"] = 4268.86, ["Mega|Ride"] = 4268.35, ["Mega|Fly|Ride"] = 1911.49}},
    ["rbxassetid://11758575657"] = {name = "Lunar Moon Bear", prices = {["default"] = 4.29, ["Fly"] = 45.94, ["Ride"] = 21.38, ["Fly|Ride"] = 91.88, ["Neon"] = 110.25, ["Neon|Ride"] = 121.68, ["Neon|Fly|Ride"] = 154.59, ["Mega"] = 656.25, ["Mega|Ride"] = 336, ["Mega|Fly|Ride"] = 569.84}},
    ["rbxassetid://10318105392"] = {name = "Green Butterfly", prices = {["default"] = 42, ["Fly"] = 48.57, ["Ride"] = 42, ["Fly|Ride"] = 61.24, ["Neon"] = 210, ["Neon|Fly"] = 226.26, ["Neon|Ride"] = 203.86, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 2077.69, ["Mega|Ride"] = 1077.08, ["Mega|Fly|Ride"] = 984.38}},
    ["rbxassetid://84813815094145"] = {name = "Mermicorn", prices = {["default"] = 1025.07, ["Ride"] = 1128.75, ["Fly|Ride"] = 1118.25, ["Neon"] = 4980.69, ["Neon|Ride"] = 3071.45, ["Neon|Fly|Ride"] = 2800.3, ["Mega"] = 14230.22, ["Mega|Fly|Ride"] = 14228.5}},
    ["rbxassetid://4507163112"] = {name = "Christmas Egg", prices = {["default"] = 906.17}},
    ["rbxassetid://14689005829"] = {name = "Blazing Lion", prices = {["default"] = 3691.45, ["Ride"] = 3084.38, ["Fly|Ride"] = 3494.4, ["Neon"] = 21344.26, ["Neon|Ride"] = 30587.4, ["Neon|Fly|Ride"] = 13125, ["Mega|Fly|Ride"] = 78253.51}},
    ["rbxassetid://123647431892215"] = {name = "Hero Gibbon", prices = {["default"] = 168.56, ["Fly"] = 210.66, ["Ride"] = 461.34, ["Fly|Ride"] = 367.5, ["Neon"] = 721.88, ["Neon|Ride"] = 1230.76, ["Neon|Fly|Ride"] = 721.88, ["Mega"] = 6403.28, ["Mega|Ride"] = 3413.61, ["Mega|Fly|Ride"] = 3533.35}},
    ["rbxassetid://106457467498193"] = {name = "Scorching Kaijunior", prices = {["default"] = 64.24, ["Fly"] = 143.03, ["Ride"] = 105, ["Fly|Ride"] = 105, ["Neon"] = 996.79, ["Neon|Ride"] = 569.9, ["Neon|Fly|Ride"] = 380.63, ["Mega|Fly|Ride"] = 2248.36}},
    ["rbxassetid://10926054030"] = {name = "Chimera", prices = {["default"] = 13.11, ["Fly"] = 36.29, ["Ride"] = 27.55, ["Fly|Ride"] = 70.88, ["Neon"] = 154.59, ["Neon|Ride"] = 100.33, ["Neon|Fly|Ride"] = 143.03, ["Mega"] = 404.25, ["Mega|Ride"] = 481.27, ["Mega|Fly|Ride"] = 583.71}},
    ["rbxassetid://9490242683"] = {name = "Golden King Penguin", prices = {["default"] = 17.1, ["Fly"] = 22.32, ["Ride"] = 21.34, ["Fly|Ride"] = 51.19, ["Neon"] = 84.33, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 304.54, ["Mega"] = 1312.5, ["Mega|Ride"] = 569.84, ["Mega|Fly|Ride"] = 733.1}},
    ["rbxassetid://17119623510"] = {name = "Mushroom Friend", prices = {["default"] = 13.12, ["Ride"] = 33.08, ["Fly|Ride"] = 72.19, ["Neon"] = 87.76, ["Neon|Ride"] = 85.39, ["Neon|Fly|Ride"] = 154.88, ["Mega|Ride"] = 959.32, ["Mega|Fly|Ride"] = 721.88}},
    ["rbxassetid://17174656536"] = {name = "Golden Tortoise Beetle", prices = {["default"] = 3.92, ["Fly"] = 39.38, ["Ride"] = 18.38, ["Fly|Ride"] = 65.62, ["Neon"] = 27.76, ["Neon|Fly"] = 154.59, ["Neon|Ride"] = 38.29, ["Neon|Fly|Ride"] = 154.59, ["Mega"] = 229.57, ["Mega|Fly|Ride"] = 330.74}},
    ["rbxassetid://84310117840681"] = {name = "Super Saru", prices = {["default"] = 22.3, ["Ride"] = 62.29, ["Fly|Ride"] = 215.72, ["Neon"] = 89.82, ["Neon|Ride"] = 100.3, ["Neon|Fly|Ride"] = 213.46, ["Mega"] = 551.25, ["Mega|Ride"] = 656.25, ["Mega|Fly|Ride"] = 533.55}},
    ["rbxassetid://77177643028234"] = {name = "Phantom Dragon", prices = {["default"] = 200.68, ["Fly"] = 233.63, ["Ride"] = 225.2, ["Fly|Ride"] = 305.38, ["Neon"] = 721.88, ["Neon|Fly"] = 1077.36, ["Neon|Ride"] = 656.24, ["Neon|Fly|Ride"] = 628.68, ["Mega"] = 5010.58, ["Mega|Fly|Ride"] = 3081.75}},
    ["rbxassetid://6245080265"] = {name = "Metal Ox", prices = {["default"] = 2.63, ["Fly"] = 21.36, ["Ride"] = 15.74, ["Fly|Ride"] = 36.21, ["Neon"] = 19.43, ["Neon|Fly"] = 31.16, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 69.24, ["Mega"] = 213.46, ["Mega|Ride"] = 120.75, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://3181728194"] = {name = "Unicorn", prices = {["default"] = 34.12, ["Fly"] = 107.39, ["Ride"] = 62.83, ["Fly|Ride"] = 104.98, ["Neon"] = 170.63, ["Neon|Fly"] = 323, ["Neon|Ride"] = 177.19, ["Neon|Fly|Ride"] = 210, ["Mega"] = 569.9, ["Mega|Fly"] = 596.58, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://4708551322"] = {name = "Turtle", prices = {["default"] = 754.69, ["Ride"] = 774.36, ["Fly|Ride"] = 767.82, ["Neon|Fly|Ride"] = 1574.99, ["Mega|Fly|Ride"] = 3885}},
    ["rbxassetid://5721844281"] = {name = "T-Rex", prices = {["default"] = 26.25, ["Fly"] = 107.55, ["Ride"] = 35.44, ["Fly|Ride"] = 91.8, ["Neon|Fly"] = 461.41, ["Neon|Ride"] = 194.91, ["Neon|Fly|Ride"] = 210, ["Mega"] = 1575, ["Mega|Fly|Ride"] = 785.64}},
    ["rbxassetid://16127039676"] = {name = "Midnight Dragon", prices = {["default"] = 279.14, ["Ride"] = 223.11, ["Fly|Ride"] = 315, ["Neon|Ride"] = 984.38, ["Neon|Fly|Ride"] = 992.25, ["Mega|Fly|Ride"] = 3963.75}},
    ["rbxassetid://7734925172"] = {name = "Halloween White Ghost Dragon", prices = {["default"] = 106.32, ["Fly"] = 129.94, ["Ride"] = 85.38, ["Fly|Ride"] = 126.69, ["Neon"] = 639.19, ["Neon|Fly"] = 569.9, ["Neon|Ride"] = 616.88, ["Neon|Fly|Ride"] = 510.43, ["Mega|Fly|Ride"] = 2231.25}},
    ["rbxassetid://18508016126"] = {name = "Bush Elephant", prices = {["default"] = 603.75, ["Ride"] = 525, ["Fly|Ride"] = 616.88, ["Neon|Ride"] = 2213.42, ["Neon|Fly|Ride"] = 2226.21, ["Mega|Fly|Ride"] = 7912.15}},
    ["rbxassetid://78218981883168"] = {name = "Coconut Friend", prices = {["default"] = 17.49, ["Ride"] = 38.07, ["Neon"] = 76.13, ["Neon|Fly"] = 185.71, ["Neon|Ride"] = 98.44, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 525, ["Mega|Ride"] = 461.29, ["Mega|Fly|Ride"] = 360.89}},
    ["rbxassetid://4184878050"] = {name = "Evil Unicorn", prices = {["default"] = 3150, ["Ride"] = 4068.75, ["Fly|Ride"] = 3215.63, ["Neon"] = 13841.63, ["Neon|Fly|Ride"] = 6729.19, ["Mega|Fly|Ride"] = 25058.25}},
    ["rbxassetid://103896000727935"] = {name = "Aestus", prices = {["default"] = 57.49, ["Fly"] = 92.29, ["Ride"] = 71.35, ["Fly|Ride"] = 100.09, ["Neon"] = 246.75, ["Neon|Ride"] = 222, ["Neon|Fly|Ride"] = 277.49, ["Mega|Fly|Ride"] = 1310.33}},
    ["rbxassetid://9922229151"] = {name = "Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 42.71, ["Ride"] = 14.95, ["Fly|Ride"] = 62.3, ["Neon"] = 14.44, ["Neon|Fly"] = 76.9, ["Neon|Ride"] = 31.16, ["Neon|Fly|Ride"] = 71.52, ["Mega"] = 125.95, ["Mega|Fly"] = 452.82, ["Mega|Ride"] = 140.86, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://82820245821381"] = {name = "Temple Friend", prices = {["default"] = 2.63, ["Ride"] = 18.38, ["Fly|Ride"] = 65.63, ["Neon"] = 17.07, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 143.03, ["Mega"] = 138.44, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 177.19}},
    ["rbxassetid://6404812861"] = {name = "Diamond Ladybug", prices = {["default"] = 85.39, ["Fly"] = 170.63, ["Ride"] = 57.75, ["Fly|Ride"] = 66.92, ["Neon|Fly|Ride"] = 393.75, ["Mega|Fly|Ride"] = 1155}},
    ["rbxassetid://107535752953647"] = {name = "Strawberry Tortle", prices = {["default"] = 610.32, ["Ride"] = 669.38, ["Fly|Ride"] = 613.68, ["Neon"] = 3098.12, ["Neon|Ride"] = 4932.67, ["Neon|Fly|Ride"] = 3559.17, ["Mega"] = 11812.5, ["Mega|Fly|Ride"] = 25610.02}},
    ["rbxassetid://95844539868957"] = {name = "Amethyst Penguin", prices = {["default"] = 2493.75, ["Ride"] = 3150, ["Fly|Ride"] = 3605.06}},
    ["rbxassetid://6240249282"] = {name = "Guardian Lion", prices = {["default"] = 14.47, ["Fly"] = 26.25, ["Ride"] = 21.31, ["Fly|Ride"] = 42.61, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 128.07, ["Mega"] = 2561.32, ["Mega|Ride"] = 2020.37, ["Mega|Fly|Ride"] = 626.39}},
    ["rbxassetid://11496077150"] = {name = "Ice Moth Dragon", prices = {["default"] = 11.79, ["Fly"] = 32.03, ["Ride"] = 27.69, ["Fly|Ride"] = 62.29, ["Neon"] = 77.31, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 135.13, ["Mega"] = 493.55, ["Mega|Ride"] = 523.56, ["Mega|Fly|Ride"] = 456.58}},
    ["rbxassetid://5862774166"] = {name = "Skele-Rex", prices = {["default"] = 32.82, ["Fly"] = 72.19, ["Ride"] = 39.38, ["Fly|Ride"] = 77.44, ["Neon"] = 271.09, ["Neon|Ride"] = 223.13, ["Neon|Fly|Ride"] = 262.5, ["Mega|Fly|Ride"] = 984.38}},
    ["rbxassetid://11773429123"] = {name = "Nessie", prices = {["default"] = 196.92, ["Ride"] = 219.11, ["Fly|Ride"] = 223.13, ["Neon|Ride"] = 836.07, ["Neon|Fly|Ride"] = 1036.88, ["Mega"] = 10672.13, ["Mega|Fly|Ride"] = 3281.25}},
    ["rbxassetid://121782270350526"] = {name = "Dark Choccybunny", prices = {["default"] = 3.29, ["Ride"] = 21, ["Neon"] = 17.05, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 154.59, ["Mega"] = 119.44, ["Mega|Fly"] = 656.24, ["Mega|Ride"] = 129.94, ["Mega|Fly|Ride"] = 314.35}},
    ["rbxassetid://129591977577854"] = {name = "Ballet Swan", prices = {["default"] = 142.06, ["Fly"] = 183.75, ["Ride"] = 168.91, ["Fly|Ride"] = 244.71, ["Neon"] = 569.89, ["Neon|Fly"] = 967.98, ["Neon|Ride"] = 564.38, ["Neon|Fly|Ride"] = 577.5, ["Mega"] = 1976.49, ["Mega|Ride"] = 1978.39, ["Mega|Fly|Ride"] = 2154.15}},
    ["rbxassetid://9669227320"] = {name = "Zodiac Minion Chick", prices = {["default"] = 2.63, ["Fly"] = 21.88, ["Ride"] = 18.57, ["Fly|Ride"] = 48.57, ["Neon"] = 15.27, ["Neon|Ride"] = 33.54, ["Neon|Fly|Ride"] = 105.74, ["Mega"] = 284.95, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://13462536955"] = {name = "Caelum Cervi", prices = {["default"] = 276.88, ["Fly"] = 194.91, ["Ride"] = 213.44, ["Fly|Ride"] = 213.46, ["Neon"] = 1538.74, ["Neon|Ride"] = 2768.34, ["Neon|Fly|Ride"] = 1065.09, ["Mega"] = 10672.13, ["Mega|Fly|Ride"] = 5228.51}},
    ["rbxassetid://10137833794"] = {name = "Green-Chested Pheasant", prices = {["default"] = 11.82, ["Fly"] = 63.92, ["Ride"] = 26.54, ["Fly|Ride"] = 213.46, ["Neon"] = 85.39, ["Neon|Fly"] = 293, ["Neon|Ride"] = 89.66, ["Neon|Fly|Ride"] = 284.95, ["Mega|Ride"] = 631.96, ["Mega|Fly|Ride"] = 530.48}},
    ["rbxassetid://16994954002"] = {name = "Brachiosaurus", prices = {["default"] = 2.1, ["Ride"] = 23.12, ["Neon"] = 17.07, ["Neon|Fly"] = 170.63, ["Neon|Ride"] = 40.57, ["Neon|Fly|Ride"] = 111, ["Mega"] = 96.1, ["Mega|Fly"] = 426.89, ["Mega|Ride"] = 120.44, ["Mega|Fly|Ride"] = 205.05}},
    ["rbxassetid://121938982134212"] = {name = "Gecko Ducky", prices = {["default"] = 2.1, ["Ride"] = 42.7, ["Neon"] = 3.78, ["Mega"] = 21.36}},
    ["rbxassetid://17649624018"] = {name = "Kid Goat", prices = {["default"] = 3.93, ["Fly"] = 64.32, ["Ride"] = 28.46, ["Fly|Ride"] = 101.07, ["Neon"] = 10.65, ["Neon|Ride"] = 28.84, ["Neon|Fly|Ride"] = 98.44, ["Mega"] = 66.92, ["Mega|Fly"] = 202911.3, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 188.67}},
    ["rbxassetid://4440867127"] = {name = "Chicken", prices = {["default"] = 68.98, ["Fly"] = 155.81, ["Ride"] = 97.73, ["Fly|Ride"] = 154.4, ["Neon"] = 236.22, ["Neon|Ride"] = 249.38, ["Neon|Fly|Ride"] = 329.42, ["Mega|Fly|Ride"] = 1168.13}},
    ["rbxassetid://5721844165"] = {name = "Tasmanian Tiger", prices = {["default"] = 2.1, ["Fly"] = 45.82, ["Ride"] = 24.55, ["Fly|Ride"] = 143.03, ["Neon"] = 5.91, ["Neon|Ride"] = 40.69, ["Neon|Fly|Ride"] = 54.23, ["Mega"] = 141.69, ["Mega|Ride"] = 120.59, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://14146063876"] = {name = "Cockroach", prices = {["default"] = 6.4, ["Neon"] = 58.73, ["Neon|Ride"] = 143.03, ["Mega"] = 297.94, ["Mega|Ride"] = 384.17, ["Mega|Fly|Ride"] = 426.85}},
    ["rbxassetid://135555287601448"] = {name = "Rubber Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 28.8, ["Neon|Fly|Ride"] = 242.27, ["Mega"] = 13.11, ["Mega|Fly"] = 114.18, ["Mega|Ride"] = 56.11, ["Mega|Fly|Ride"] = 213.44}},
    ["rbxassetid://9664487060"] = {name = "Ant", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 11.55, ["Neon"] = 2.1, ["Neon|Ride"] = 13.18, ["Neon|Fly|Ride"] = 154.59, ["Mega"] = 11.5, ["Mega|Fly"] = 41.64, ["Mega|Ride"] = 20.29, ["Mega|Fly|Ride"] = 48.45}},
    ["rbxassetid://3293758505"] = {name = "Otter", prices = {["default"] = 2.1, ["Fly"] = 14.78, ["Ride"] = 13.13, ["Fly|Ride"] = 42.56, ["Neon"] = 4.29, ["Neon|Fly"] = 30.19, ["Neon|Ride"] = 15.23, ["Neon|Fly|Ride"] = 52.49, ["Mega"] = 36.29, ["Mega|Fly"] = 70.88, ["Mega|Ride"] = 40.57, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://79698905581979"] = {name = "Ms. Muffet", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 13.13, ["Mega|Ride"] = 57.64, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://13620861015"] = {name = "Flying Fish", prices = {["default"] = 2.1, ["Fly"] = 32.03, ["Ride"] = 26.46, ["Fly|Ride"] = 107.05, ["Neon"] = 3.93, ["Neon|Ride"] = 30.97, ["Mega"] = 36.33, ["Mega|Fly"] = 114.2, ["Mega|Ride"] = 44.1, ["Mega|Fly|Ride"] = 110.25}},
    ["rbxassetid://100439668574210"] = {name = "Jiggly Jerboa", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Neon|Ride"] = 143.03, ["Mega"] = 15.48, ["Mega|Ride"] = 41.64}},
    ["rbxassetid://14815828879"] = {name = "Ghost", prices = {["default"] = 2.1, ["Fly"] = 33.46, ["Ride"] = 27.57, ["Fly|Ride"] = 53.22, ["Neon"] = 5.25, ["Neon|Fly"] = 28.88, ["Neon|Ride"] = 23.16, ["Neon|Fly|Ride"] = 66.2, ["Mega"] = 59.95, ["Mega|Fly"] = 128.07, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 114.7}},
    ["rbxassetid://140565380261180"] = {name = "Galapagos Sea Lion", prices = {["default"] = 2.1, ["Fly|Ride"] = 83.24, ["Neon"] = 2.1, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 308.01, ["Mega"] = 15.74, ["Mega|Ride"] = 53.82, ["Mega|Fly|Ride"] = 52.5}},
    ["rbxassetid://14146188240"] = {name = "Bluebottle Fly", prices = {["default"] = 2.1, ["Ride"] = 140.44, ["Fly|Ride"] = 283.85, ["Neon"] = 10.66, ["Mega"] = 116.82, ["Mega|Fly"] = 393.75, ["Mega|Fly|Ride"] = 416.73}},
    ["rbxassetid://15930540035"] = {name = "Sandfish", prices = {["default"] = 6.57, ["Ride"] = 56.41, ["Neon"] = 26.25}},
    ["rbxassetid://74774507671765"] = {name = "Island Tarsier", prices = {["default"] = 2.1, ["Ride"] = 21.36, ["Neon"] = 3.83, ["Neon|Fly"] = 53.38, ["Neon|Ride"] = 38.07, ["Neon|Fly|Ride"] = 77.31, ["Mega"] = 23.08, ["Mega|Ride"] = 57.64, ["Mega|Fly|Ride"] = 196.87}},
    ["rbxassetid://9678196095"] = {name = "Mouse", prices = {["default"] = 2.1, ["Fly"] = 30, ["Ride"] = 15.74, ["Fly|Ride"] = 78.75, ["Neon"] = 2.1, ["Neon|Fly"] = 40.37, ["Neon|Ride"] = 13.26, ["Neon|Fly|Ride"] = 40.39, ["Mega"] = 10.06, ["Mega|Fly"] = 28.84, ["Mega|Ride"] = 19.69, ["Mega|Fly|Ride"] = 59.28}},
    ["rbxassetid://100695038890951"] = {name = "Basic Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13104111122"] = {name = "Piranha", prices = {["default"] = 6.57, ["Fly"] = 72.19, ["Ride"] = 217.88, ["Neon"] = 42.71, ["Neon|Ride"] = 40.57}},
    ["rbxassetid://110856597065248"] = {name = "Bakeneko", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 34.07, ["Fly|Ride"] = 78.73, ["Neon"] = 4.94, ["Neon|Ride"] = 426.89, ["Mega"] = 26.25, ["Mega|Ride"] = 40.69, ["Mega|Fly|Ride"] = 143.37}},
    ["rbxassetid://128979941112615"] = {name = "Dirty Ducky", prices = {["default"] = 3.94, ["Ride"] = 59.07, ["Neon"] = 10.5, ["Mega"] = 65.62, ["Mega|Ride"] = 233.63, ["Mega|Fly|Ride"] = 262.49}},
    ["rbxassetid://12479656052"] = {name = "Maleo Bird", prices = {["default"] = 2.1, ["Fly"] = 30.19, ["Ride"] = 20.25, ["Fly|Ride"] = 194.24, ["Neon"] = 17.4, ["Neon|Ride"] = 21.36, ["Neon|Fly|Ride"] = 77.31, ["Mega"] = 42.71, ["Mega|Ride"] = 71.51, ["Mega|Fly|Ride"] = 426.85}},
    ["rbxassetid://3200646599"] = {name = "Cat", prices = {["default"] = 2.1, ["Fly"] = 13.1, ["Ride"] = 27.2, ["Neon"] = 2.1, ["Neon|Fly"] = 24.55, ["Neon|Ride"] = 11.82, ["Neon|Fly|Ride"] = 42, ["Mega"] = 7.87, ["Mega|Fly"] = 24.94, ["Mega|Ride"] = 20.98, ["Mega|Fly|Ride"] = 44.88}},
    ["rbxassetid://12479810452"] = {name = "Bali Starling", prices = {["default"] = 2.1, ["Fly"] = 23.49, ["Ride"] = 27.57, ["Fly|Ride"] = 50.06, ["Neon"] = 17.07, ["Neon|Ride"] = 85.39, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 106.45, ["Mega|Ride"] = 70.88, ["Mega|Fly|Ride"] = 199.56}},
    ["rbxassetid://9982819219"] = {name = "Dugong", prices = {["default"] = 10.5, ["Fly|Ride"] = 154.59, ["Neon"] = 81.15, ["Neon|Ride"] = 307.99, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 273.68, ["Mega|Ride"] = 298.7, ["Mega|Fly|Ride"] = 426.85}},
    ["rbxassetid://3181727229"] = {name = "Buffalo", prices = {["default"] = 2.1, ["Fly"] = 45.89, ["Ride"] = 12.31, ["Neon"] = 2.1, ["Neon|Fly"] = 57.44, ["Neon|Ride"] = 19.67, ["Neon|Fly|Ride"] = 42, ["Mega"] = 28.84, ["Mega|Ride"] = 31.48, ["Mega|Fly|Ride"] = 101.07}},
    ["rbxassetid://99694153348188"] = {name = "Urchin", prices = {["default"] = 2.63, ["Ride"] = 31.49, ["Neon"] = 4.64, ["Neon|Ride"] = 65.63, ["Mega"] = 46.16, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 307.91}},
    ["rbxassetid://84089584046947"] = {name = "Blue Butterfly", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Fly|Ride"] = 131.25, ["Neon"] = 3.93, ["Neon|Ride"] = 307.99, ["Neon|Fly|Ride"] = 310.37, ["Mega"] = 26.25, ["Mega|Ride"] = 52.01, ["Mega|Fly|Ride"] = 162.75}},
    ["rbxassetid://124485808787576"] = {name = "Tegu", prices = {["default"] = 2.1, ["Fly"] = 57.64, ["Ride"] = 20.24, ["Neon"] = 2.1, ["Neon|Fly"] = 42.71, ["Neon|Ride"] = 18.36, ["Neon|Fly|Ride"] = 3150, ["Mega"] = 11.75, ["Mega|Fly"] = 35.44, ["Mega|Ride"] = 26.25, ["Mega|Fly|Ride"] = 141.75}},
    ["rbxassetid://8938703774"] = {name = "Bullfrog", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 18.47, ["Fly|Ride"] = 59.07, ["Neon"] = 13.13, ["Neon|Ride"] = 23.08, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 108.44, ["Mega|Ride"] = 136.6, ["Mega|Fly|Ride"] = 170.69}},
    ["rbxassetid://102746202827395"] = {name = "Hopbop", prices = {["default"] = 2.1, ["Neon"] = 4.19, ["Neon|Ride"] = 41.53, ["Mega"] = 31.16, ["Mega|Ride"] = 88.8, ["Mega|Fly|Ride"] = 192.09}},
    ["rbxassetid://6498255997"] = {name = "Stingray", prices = {["default"] = 2.1, ["Fly"] = 26.17, ["Ride"] = 15.28, ["Fly|Ride"] = 39.38, ["Neon"] = 7.88, ["Neon|Fly"] = 71.54, ["Neon|Ride"] = 21.25, ["Neon|Fly|Ride"] = 102.38, ["Mega"] = 89.2, ["Mega|Fly|Ride"] = 357.67}},
    ["rbxassetid://13104106555"] = {name = "Mosquito", prices = {["default"] = 2.1, ["Ride"] = 48.57, ["Neon|Fly"] = 57.75, ["Neon|Ride"] = 79, ["Mega"] = 184.57, ["Mega|Ride"] = 370.29, ["Mega|Fly|Ride"] = 1173.81}},
    ["rbxassetid://5721843483"] = {name = "Ground Sloth", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Fly|Ride"] = 711.76, ["Neon"] = 9.17, ["Neon|Fly"] = 143.03, ["Neon|Ride"] = 22.92, ["Neon|Fly|Ride"] = 61.69, ["Mega"] = 142.99, ["Mega|Ride"] = 146.68, ["Mega|Fly|Ride"] = 152.3}},
    ["rbxassetid://4506925908"] = {name = "Robin", prices = {["default"] = 3.92, ["Fly"] = 26.25, ["Ride"] = 30.96, ["Neon"] = 20.96, ["Neon|Fly"] = 31.49, ["Neon|Ride"] = 35.26, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 143.38, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 187.99}},
    ["rbxassetid://10382786163"] = {name = "Sado Mole", prices = {["default"] = 2.1, ["Ride"] = 65.56, ["Neon"] = 38.07, ["Mega"] = 271.09, ["Mega|Ride"] = 497.28}},
    ["rbxassetid://14471275373"] = {name = "Ash Zebra", prices = {["default"] = 105, ["Mega|Fly|Ride"] = 567}},
    ["rbxassetid://15923574361"] = {name = "Armadillo", prices = {["default"] = 3.82, ["Ride"] = 26.25, ["Neon"] = 157.5, ["Mega"] = 281.14, ["Mega|Ride"] = 283.5, ["Mega|Fly|Ride"] = 320.14}},
    ["rbxassetid://15921927876"] = {name = "Coyote", prices = {["default"] = 3.93, ["Ride"] = 52.8, ["Neon"] = 68.25, ["Neon|Ride"] = 87.55, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 277.49, ["Mega|Ride"] = 512.22, ["Mega|Fly|Ride"] = 533.6}},
    ["rbxassetid://74353184935672"] = {name = "Sheepdog Ducky", prices = {["default"] = 2.1, ["Ride"] = 28.88, ["Neon"] = 2.63, ["Neon|Ride"] = 37.28, ["Mega"] = 17.07, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 128.06}},
    ["rbxassetid://4748889845"] = {name = "Easter 2020 Egg", prices = {["default"] = 55.11}},
    ["rbxassetid://4752655872"] = {name = "Chick", prices = {["default"] = 5.13, ["Fly"] = 72.19, ["Ride"] = 19.69, ["Fly|Ride"] = 47.25, ["Neon"] = 62.3, ["Neon|Fly"] = 73.5, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 279.63, ["Mega|Ride"] = 275.62, ["Mega|Fly|Ride"] = 252}},
    ["rbxassetid://17174085645"] = {name = "Garden Snake", prices = {["default"] = 2.1, ["Fly"] = 70.81, ["Ride"] = 15.73, ["Fly|Ride"] = 46.16, ["Neon"] = 3.91, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 38.43, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 263.82}},
    ["rbxassetid://17661844380"] = {name = "Show Pony", prices = {["default"] = 2.1, ["Neon"] = 4.72, ["Neon|Ride"] = 24.15, ["Mega"] = 41.64, ["Mega|Ride"] = 53.23, ["Mega|Fly|Ride"] = 128.06}},
    ["rbxassetid://8077196440"] = {name = "Walrus", prices = {["default"] = 2.63, ["Fly"] = 45.94, ["Ride"] = 19.22, ["Neon"] = 6.57, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 71.52, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://13104118499"] = {name = "Liger", prices = {["default"] = 2.63, ["Fly"] = 65.63, ["Ride"] = 19.69, ["Fly|Ride"] = 50.17, ["Neon"] = 40.69, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 257.92, ["Mega|Ride"] = 265.13, ["Mega|Fly|Ride"] = 390.48}},
    ["rbxassetid://120937667166493"] = {name = "Aye Aye", prices = {["default"] = 2.1, ["Ride"] = 31.15, ["Neon"] = 2.63, ["Neon|Ride"] = 33.09, ["Mega"] = 13.69, ["Mega|Fly"] = 118.13, ["Mega|Ride"] = 34.1, ["Mega|Fly|Ride"] = 132.56}},
    ["rbxassetid://3199974297"] = {name = "Cracked Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15348350458"] = {name = "Beluga Whale", prices = {["default"] = 2.1, ["Fly"] = 39.37, ["Ride"] = 18.38, ["Fly|Ride"] = 5250, ["Neon"] = 3.92, ["Neon|Fly"] = 40.57, ["Neon|Ride"] = 17.04, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 31.16, ["Mega|Fly"] = 138.75, ["Mega|Ride"] = 49.61, ["Mega|Fly|Ride"] = 109.81}},
    ["rbxassetid://7126719464"] = {name = "Wolpertinger", prices = {["default"] = 2.1, ["Ride"] = 14.44, ["Fly|Ride"] = 42, ["Neon"] = 6.57, ["Neon|Fly"] = 34.61, ["Neon|Ride"] = 18.36, ["Neon|Fly|Ride"] = 83.26, ["Mega"] = 65.63, ["Mega|Ride"] = 87.94}},
    ["rbxassetid://125112456358906"] = {name = "Frankenfeline", prices = {["default"] = 2.1, ["Fly"] = 95.82, ["Ride"] = 70.81, ["Neon"] = 2.63, ["Neon|Ride"] = 23.08, ["Neon|Fly|Ride"] = 81.38, ["Mega"] = 22.32, ["Mega|Ride"] = 44.93, ["Mega|Fly|Ride"] = 93.11}},
    ["rbxassetid://80556114592490"] = {name = "Japanese Snow Fairy", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Neon|Fly"] = 131.23, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 159798.03, ["Mega"] = 15.73, ["Mega|Fly"] = 105, ["Mega|Ride"] = 35.44, ["Mega|Fly|Ride"] = 123.44}},
    ["rbxassetid://124671555129102"] = {name = "Ratatoskr", prices = {["default"] = 2.1, ["Fly"] = 45.94, ["Ride"] = 17.09, ["Neon"] = 3.93, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 23.49, ["Neon|Fly|Ride"] = 60.38, ["Mega"] = 19.69, ["Mega|Fly"] = 106.74, ["Mega|Ride"] = 31.15, ["Mega|Fly|Ride"] = 168}},
    ["rbxassetid://116184296449988"] = {name = "Pinkypillar", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 20.69, ["Mega|Ride"] = 91.87}},
    ["rbxassetid://74353532164157"] = {name = "Red Panda Ducky", prices = {["default"] = 3.51, ["Ride"] = 44.63, ["Neon"] = 3.82, ["Neon|Fly"] = 57.64, ["Neon|Ride"] = 77.31, ["Neon|Fly|Ride"] = 420, ["Mega"] = 19.67, ["Mega|Ride"] = 93.4}},
    ["rbxassetid://4708551264"] = {name = "Bandicoot", prices = {["default"] = 2.1, ["Fly"] = 17299.84, ["Ride"] = 20.77, ["Neon"] = 3.81, ["Neon|Ride"] = 17.05, ["Neon|Fly|Ride"] = 57.75, ["Mega"] = 39.38, ["Mega|Ride"] = 43.31, ["Mega|Fly|Ride"] = 103.81}},
    ["rbxassetid://12480314681"] = {name = "Malaysian Tapir", prices = {["default"] = 9.92, ["Ride"] = 105, ["Neon"] = 84, ["Neon|Ride"] = 174.57, ["Mega"] = 391.13, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://17482380743"] = {name = "Classic Teapot", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Fly|Ride"] = 196.88, ["Neon"] = 48.99, ["Mega"] = 284.95, ["Mega|Ride"] = 337.98, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://14146142724"] = {name = "Mongoose", prices = {["default"] = 2.1, ["Ride"] = 31.15, ["Fly|Ride"] = 422.03, ["Neon"] = 15.36, ["Neon|Ride"] = 192.11, ["Neon|Fly|Ride"] = 62.3, ["Mega"] = 138.87, ["Mega|Ride"] = 247.58, ["Mega|Fly|Ride"] = 207.38}},
    ["rbxassetid://3181727351"] = {name = "Dog", prices = {["default"] = 2.1, ["Fly"] = 13.64, ["Ride"] = 10.28, ["Fly|Ride"] = 76.49, ["Neon"] = 2.1, ["Neon|Fly"] = 21.36, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 18.38, ["Mega"] = 10.92, ["Mega|Fly"] = 22.31, ["Mega|Ride"] = 17.28, ["Mega|Fly|Ride"] = 40.68}},
    ["rbxassetid://14267322852"] = {name = "Angelfish", prices = {["default"] = 4.64, ["Neon"] = 13.13, ["Neon|Fly"] = 143.03, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 78.75, ["Mega|Ride"] = 143}},
    ["rbxassetid://110130591707207"] = {name = "California Condor", prices = {["default"] = 2.1, ["Fly"] = 17.31, ["Ride"] = 31.49, ["Neon"] = 2.1, ["Neon|Fly"] = 31.16, ["Neon|Ride"] = 31.96, ["Neon|Fly|Ride"] = 78.89, ["Mega"] = 11.82, ["Mega|Ride"] = 45.89, ["Mega|Fly|Ride"] = 77.27}},
    ["rbxassetid://123567499475377"] = {name = "Forest Sprite", prices = {["default"] = 2.1, ["Ride"] = 55.51, ["Neon"] = 3.84, ["Neon|Fly"] = 42, ["Mega"] = 15.74, ["Mega|Ride"] = 115.26}},
    ["rbxassetid://8663441035"] = {name = "Lunar White Tiger", prices = {["default"] = 2.1, ["Ride"] = 15.91, ["Fly|Ride"] = 42.68, ["Neon"] = 8.39, ["Neon|Fly"] = 76.9, ["Neon|Ride"] = 25.66, ["Mega"] = 179.08, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 215.77}},
    ["rbxassetid://16000498338"] = {name = "Groundhog", prices = {["default"] = 149.43, ["Fly"] = 284.93, ["Ride"] = 249.38, ["Fly|Ride"] = 246.54, ["Neon"] = 721.46, ["Neon|Fly|Ride"] = 922.82, ["Mega"] = 8537.71, ["Mega|Fly|Ride"] = 2899.72}},
    ["rbxassetid://73268582142443"] = {name = "Kelp Raider", prices = {["default"] = 2.1, ["Neon"] = 10.35, ["Neon|Ride"] = 84.42, ["Mega"] = 91.88, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://16369178617"] = {name = "Ornate Horned Frog", prices = {["default"] = 4.9, ["Fly"] = 103.68, ["Ride"] = 39.38, ["Neon"] = 19.17, ["Neon|Ride"] = 710.78, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 236.91, ["Mega|Ride"] = 310.15, ["Mega|Fly|Ride"] = 461.29}},
    ["rbxassetid://6245080170"] = {name = "Lunar Ox", prices = {["default"] = 2.1, ["Fly"] = 22.32, ["Ride"] = 14.84, ["Fly|Ride"] = 35.43, ["Neon"] = 4.66, ["Neon|Fly"] = 17.1, ["Neon|Ride"] = 19.93, ["Neon|Fly|Ride"] = 56.44, ["Mega"] = 53.38, ["Mega|Ride"] = 76.13, ["Mega|Fly|Ride"] = 140.44}},
    ["rbxassetid://92652981666929"] = {name = "Starmite", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Fly|Ride"] = 123.8, ["Neon"] = 9.24, ["Neon|Fly"] = 42.71, ["Neon|Ride"] = 103.52, ["Mega"] = 153.57, ["Mega|Ride"] = 184.49}},
    ["rbxassetid://9482496753"] = {name = "King Penguin", prices = {["default"] = 2.1, ["Fly"] = 22.3, ["Ride"] = 17.09, ["Fly|Ride"] = 36.01, ["Neon"] = 19.22, ["Neon|Ride"] = 30, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 144.38, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 249.71}},
    ["rbxassetid://10489161125"] = {name = "Tanuki", prices = {["default"] = 3.94, ["Ride"] = 25.62, ["Fly|Ride"] = 246.75, ["Neon"] = 62.99, ["Neon|Ride"] = 137.45, ["Neon|Fly|Ride"] = 633.93, ["Mega"] = 264.1, ["Mega|Ride"] = 347.89, ["Mega|Fly|Ride"] = 426.85}},
    ["rbxassetid://7126720060"] = {name = "Wyvern", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 15.75, ["Fly|Ride"] = 35.7, ["Neon"] = 42, ["Neon|Fly"] = 50.17, ["Neon|Ride"] = 25.99, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 233.63, ["Mega|Ride"] = 412.97, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://4506925800"] = {name = "Swan", prices = {["default"] = 72.19, ["Fly"] = 78.75, ["Ride"] = 71.37, ["Fly|Ride"] = 133.88, ["Neon"] = 307.42, ["Neon|Fly"] = 394.42, ["Neon|Ride"] = 363.56, ["Neon|Fly|Ride"] = 357, ["Mega|Fly|Ride"] = 1294.08}},
    ["rbxassetid://13621428133"] = {name = "Tortuga de la Isla", prices = {["default"] = 209.34, ["Fly"] = 320.14, ["Ride"] = 183.75, ["Fly|Ride"] = 266.69, ["Neon|Ride"] = 845.24, ["Neon|Fly|Ride"] = 912.49, ["Mega"] = 10672.13, ["Mega|Fly|Ride"] = 10670.84}},
    ["rbxassetid://6684832189"] = {name = "Lamb", prices = {["default"] = 60.77, ["Fly"] = 84, ["Ride"] = 65.63, ["Fly|Ride"] = 105, ["Neon|Ride"] = 301.88, ["Neon|Fly|Ride"] = 328.13, ["Mega|Fly|Ride"] = 1347.73}},
    ["rbxassetid://122365328950491"] = {name = "Blossom Snake", prices = {["default"] = 5.24, ["Ride"] = 24.92, ["Fly|Ride"] = 153.51, ["Neon"] = 17.31, ["Neon|Fly"] = 46.16, ["Neon|Ride"] = 84.33, ["Mega"] = 130.19, ["Mega|Ride"] = 124.69, ["Mega|Fly|Ride"] = 320.19}},
    ["rbxassetid://14360919997"] = {name = "Toasty Red Panda", prices = {["default"] = 11, ["Ride"] = 28.84, ["Fly|Ride"] = 63, ["Neon"] = 48.82, ["Neon|Ride"] = 291.38, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 273, ["Mega|Ride"] = 309.94, ["Mega|Fly|Ride"] = 377.53}},
    ["rbxassetid://3181727278"] = {name = "Rabbit", prices = {["default"] = 2.1, ["Fly"] = 31.49, ["Ride"] = 17.04, ["Fly|Ride"] = 128.07, ["Neon"] = 3.94, ["Neon|Ride"] = 23.04, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 33.28, ["Mega|Fly"] = 91.88, ["Mega|Fly|Ride"] = 141.75}},
    ["rbxassetid://14782579567"] = {name = "Nightmare Owl", prices = {["default"] = 5.25, ["Fly"] = 28.84, ["Ride"] = 27.57, ["Fly|Ride"] = 307.99, ["Neon"] = 59.06, ["Neon|Ride"] = 89.18, ["Neon|Fly|Ride"] = 138.37, ["Mega"] = 308.01, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 864.94}},
    ["rbxassetid://6498256342"] = {name = "Narwhal", prices = {["default"] = 2.1, ["Fly"] = 28.81, ["Ride"] = 15.74, ["Fly|Ride"] = 39.64, ["Neon"] = 11.82, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 52.48, ["Mega"] = 124.69, ["Mega|Ride"] = 230.66, ["Mega|Fly|Ride"] = 172.72}},
    ["rbxassetid://9227407648"] = {name = "Ibex", prices = {["default"] = 2.63, ["Ride"] = 24.55, ["Fly|Ride"] = 328.13, ["Neon"] = 26.25, ["Neon|Ride"] = 92.3, ["Mega"] = 125.95, ["Mega|Ride"] = 215.65}},
    ["rbxassetid://16440727263"] = {name = "Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 27.69, ["Ride"] = 15.73, ["Neon"] = 2.1, ["Neon|Fly"] = 62.3, ["Neon|Ride"] = 31.14, ["Neon|Fly|Ride"] = 71.52, ["Mega"] = 11.82, ["Mega|Ride"] = 31.15, ["Mega|Fly|Ride"] = 81.03}},
    ["rbxassetid://10318106327"] = {name = "Yellow Butterfly", prices = {["default"] = 2.1, ["Fly"] = 56.44, ["Ride"] = 25.62, ["Fly|Ride"] = 42.71, ["Neon"] = 12.74, ["Neon|Fly"] = 106.74, ["Neon|Ride"] = 34.72, ["Neon|Fly|Ride"] = 55.11, ["Mega"] = 103.69, ["Mega|Ride"] = 104.13, ["Mega|Fly|Ride"] = 156.19}},
    ["rbxassetid://13894169749"] = {name = "Black Kite", prices = {["default"] = 2.1, ["Fly"] = 128.06, ["Ride"] = 18.36, ["Fly|Ride"] = 53.08, ["Neon"] = 30.19, ["Neon|Fly"] = 69.22, ["Neon|Ride"] = 57.64, ["Neon|Fly|Ride"] = 569.9, ["Mega"] = 108.44, ["Mega|Fly|Ride"] = 271.69}},
    ["rbxassetid://4506925595"] = {name = "Polar Bear", prices = {["default"] = 98.43, ["Fly"] = 142.69, ["Ride"] = 147.2, ["Fly|Ride"] = 171.94, ["Neon"] = 399, ["Neon|Fly"] = 526.32, ["Neon|Ride"] = 528.29, ["Neon|Fly|Ride"] = 450.19, ["Mega|Fly|Ride"] = 1835.67}},
    ["rbxassetid://14639006189"] = {name = "Canada Goose", prices = {["default"] = 6.29, ["Ride"] = 49.62, ["Neon"] = 40.51, ["Neon|Ride"] = 100.33, ["Neon|Fly|Ride"] = 899.69, ["Mega"] = 281.91, ["Mega|Ride"] = 337.21, ["Mega|Fly|Ride"] = 461.29}},
    ["rbxassetid://5721844402"] = {name = "Triceratops", prices = {["default"] = 2.63, ["Fly"] = 21, ["Ride"] = 13.13, ["Fly|Ride"] = 49.28, ["Neon"] = 25.57, ["Neon|Fly"] = 154.59, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 131.24, ["Mega"] = 249.9, ["Mega|Ride"] = 245.44, ["Mega|Fly|Ride"] = 262.49}},
    ["rbxassetid://83805820117149"] = {name = "Golden Jaguar", prices = {["default"] = 17.32, ["Ride"] = 42.7, ["Fly|Ride"] = 156.19, ["Neon"] = 62.3, ["Neon|Ride"] = 65.61, ["Neon|Fly|Ride"] = 178.81, ["Mega"] = 426.89, ["Mega|Ride"] = 426.57, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://13936754497"] = {name = "Pinocchio", prices = {["default"] = 3.67}},
    ["rbxassetid://17059776562"] = {name = "Ankylosaurus", prices = {["default"] = 8.56, ["Ride"] = 40.57, ["Fly|Ride"] = 213.46, ["Neon"] = 51.24, ["Neon|Fly|Ride"] = 615.99, ["Mega"] = 141.75, ["Mega|Ride"] = 426.85, ["Mega|Fly|Ride"] = 492.85}},
    ["rbxassetid://3181727813"] = {name = "Horse", prices = {["default"] = 34.13, ["Fly"] = 31.49, ["Ride"] = 19.69, ["Fly|Ride"] = 42, ["Neon|Fly"] = 101818.18, ["Neon|Ride"] = 166.5, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 2134.43, ["Mega|Fly|Ride"] = 524.99}},
    ["rbxassetid://101098195340953"] = {name = "Mexican Wolf", prices = {["default"] = 2.1, ["Ride"] = 42.7, ["Neon"] = 3.35, ["Neon|Ride"] = 38.33, ["Neon|Fly|Ride"] = 153.6, ["Mega"] = 20.27, ["Mega|Fly"] = 154.59, ["Mega|Ride"] = 65.01, ["Mega|Fly|Ride"] = 169.68}},
    ["rbxassetid://13894408663"] = {name = "Seagull", prices = {["default"] = 2.63, ["Ride"] = 13.13, ["Neon"] = 69.22, ["Neon|Fly|Ride"] = 191.94, ["Mega"] = 199.59, ["Mega|Fly"] = 385.29, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://6998403532"] = {name = "Sasquatch", prices = {["default"] = 2.1, ["Fly"] = 28.84, ["Ride"] = 26.25, ["Fly|Ride"] = 35.43, ["Neon"] = 13.13, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 31.5, ["Neon|Fly|Ride"] = 63, ["Mega"] = 104.77, ["Mega|Ride"] = 126, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://108348392849720"] = {name = "Water Opossum", prices = {["default"] = 2.1, ["Ride"] = 65.63, ["Fly|Ride"] = 127.01, ["Neon"] = 3.66, ["Neon|Ride"] = 24.55, ["Mega"] = 26.25, ["Mega|Ride"] = 62.93, ["Mega|Fly|Ride"] = 143}},
    ["rbxassetid://11758575705"] = {name = "Moon Rabbit", prices = {["default"] = 27.55, ["Fly"] = 154.55, ["Ride"] = 143, ["Neon"] = 170.63, ["Neon|Fly"] = 569.9, ["Neon|Ride"] = 228.4, ["Neon|Fly|Ride"] = 360.94, ["Mega"] = 706.13, ["Mega|Ride"] = 708.75, ["Mega|Fly|Ride"] = 771.75}},
    ["rbxassetid://15922874831"] = {name = "Roadrunner", prices = {["default"] = 3.56, ["Fly"] = 65.63, ["Ride"] = 25.47, ["Fly|Ride"] = 170.62, ["Neon"] = 10.66, ["Mega"] = 190.11, ["Mega|Ride"] = 249.71, ["Mega|Fly|Ride"] = 356.43}},
    ["rbxassetid://6060988175"] = {name = "Snowman", prices = {["default"] = 2.1, ["Fly"] = 92.11, ["Ride"] = 27.56, ["Fly|Ride"] = 69.55, ["Neon"] = 19.67, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 40.66, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 223.13, ["Mega|Ride"] = 260.3, ["Mega|Fly|Ride"] = 249.14}},
    ["rbxassetid://12720029414"] = {name = "Wood Pigeon", prices = {["default"] = 43.32, ["Fly"] = 433.13, ["Ride"] = 105, ["Fly|Ride"] = 179.31, ["Neon"] = 406.88, ["Mega|Ride"] = 1753.5, ["Mega|Fly|Ride"] = 1836.19}},
    ["rbxassetid://136340738568203"] = {name = "Mr Whiskerpips", prices = {["default"] = 10.48, ["Ride"] = 32.82, ["Fly|Ride"] = 89.18, ["Neon"] = 56.44, ["Neon|Ride"] = 100.33, ["Neon|Fly|Ride"] = 150.22, ["Mega"] = 305.23, ["Mega|Ride"] = 274.76, ["Mega|Fly|Ride"] = 310.28}},
    ["rbxassetid://127204329704553"] = {name = "German Shepherd", prices = {["default"] = 62.99, ["Ride"] = 103.24, ["Fly|Ride"] = 226.26, ["Neon"] = 213.46, ["Neon|Ride"] = 275.62, ["Neon|Fly|Ride"] = 341.25, ["Mega"] = 1999.04, ["Mega|Ride"] = 817, ["Mega|Fly|Ride"] = 813.75}},
    ["rbxassetid://99868640713300"] = {name = "Puptune", prices = {["default"] = 17.84, ["Ride"] = 46.15, ["Fly|Ride"] = 170.42, ["Neon"] = 78.75, ["Neon|Fly"] = 249.38, ["Neon|Ride"] = 98.44, ["Neon|Fly|Ride"] = 320.11, ["Mega"] = 314.99, ["Mega|Ride"] = 300.57, ["Mega|Fly|Ride"] = 395.69}},
    ["rbxassetid://9993276067"] = {name = "2022 Uplift Butterfly", prices = {["default"] = 3.94, ["Fly"] = 38.99, ["Ride"] = 105, ["Fly|Ride"] = 105, ["Neon|Ride"] = 213.46, ["Neon|Fly|Ride"] = 213.46, ["Mega|Ride"] = 1067.1, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://136574776317301"] = {name = "Sweetheart Rat", prices = {["default"] = 15.72, ["Ride"] = 65.01, ["Fly|Ride"] = 87.94, ["Neon"] = 59.99, ["Neon|Ride"] = 101.07, ["Neon|Fly|Ride"] = 184.54, ["Mega"] = 296.52, ["Mega|Ride"] = 258.56, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://17649489402"] = {name = "Cow Calf", prices = {["default"] = 6.55, ["Ride"] = 39.23, ["Neon"] = 44.84, ["Neon|Ride"] = 57.94, ["Neon|Fly|Ride"] = 213.39, ["Mega"] = 229.69, ["Mega|Ride"] = 266.66, ["Mega|Fly|Ride"] = 370.26}},
    ["rbxassetid://77869404304609"] = {name = "Budgie Witch", prices = {["default"] = 2.1, ["Fly"] = 5406.93, ["Fly|Ride"] = 65.63, ["Neon"] = 2.1, ["Neon|Ride"] = 32.82, ["Mega"] = 14.44, ["Mega|Ride"] = 71.51, ["Mega|Fly|Ride"] = 711.76}},
    ["rbxassetid://111676861947081"] = {name = "The Black Dog", prices = {["default"] = 3.29, ["Ride"] = 26.25, ["Neon"] = 8.58, ["Neon|Ride"] = 59.64, ["Mega"] = 91.82, ["Mega|Ride"] = 267.87, ["Mega|Fly|Ride"] = 307.91}},
    ["rbxassetid://13104122472"] = {name = "Borhyaena Gigantica", prices = {["default"] = 3.94, ["Neon"] = 23.63, ["Neon|Ride"] = 295.32, ["Neon|Fly|Ride"] = 199.59, ["Mega"] = 283.4, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://105232492496005"] = {name = "Firefighter Gibbon", prices = {["default"] = 3.92, ["Ride"] = 143, ["Neon"] = 18.38, ["Neon|Ride"] = 78.73, ["Neon|Fly|Ride"] = 217.72, ["Mega"] = 114.2, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 284.93}},
    ["rbxassetid://3409443514"] = {name = "Elephant", prices = {["default"] = 583.3, ["Ride"] = 525, ["Fly|Ride"] = 577.49, ["Neon|Ride"] = 1769.43, ["Neon|Fly|Ride"] = 1443.74, ["Mega|Fly|Ride"] = 5249.99}},
    ["rbxassetid://10137833682"] = {name = "Brown-Chested Pheasant", prices = {["default"] = 3.93, ["Fly"] = 57.22, ["Ride"] = 21, ["Fly|Ride"] = 71.53, ["Neon"] = 30.98, ["Neon|Ride"] = 160.13, ["Mega"] = 114.19, ["Mega|Ride"] = 426.02, ["Mega|Fly|Ride"] = 325.5}},
    ["rbxassetid://12490691849"] = {name = "Gecko", prices = {["default"] = 3.94, ["Fly"] = 70.88, ["Fly|Ride"] = 132.35, ["Neon"] = 50.76, ["Neon|Fly"] = 315, ["Neon|Ride"] = 39.38, ["Mega"] = 461.42, ["Mega|Ride"] = 221.03, ["Mega|Fly|Ride"] = 326.87}},
    ["rbxassetid://9913459163"] = {name = "Trapdoor Snail", prices = {["default"] = 3.94, ["Ride"] = 23.23, ["Fly|Ride"] = 320.18, ["Neon"] = 18.53, ["Mega"] = 416.73, ["Mega|Ride"] = 354.38, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://124413732651376"] = {name = "Gumball Caterpillar", prices = {["default"] = 2.1, ["Fly"] = 32.03, ["Ride"] = 17.07, ["Fly|Ride"] = 74.82, ["Neon"] = 5.39, ["Neon|Ride"] = 28.84, ["Neon|Fly|Ride"] = 104.99, ["Mega"] = 57.37, ["Mega|Ride"] = 94.48, ["Mega|Fly|Ride"] = 196.9}},
    ["rbxassetid://96107383056013"] = {name = "Gummy Guana", prices = {["default"] = 2.1, ["Ride"] = 16.06, ["Neon"] = 2.43, ["Neon|Ride"] = 40.57, ["Neon|Fly|Ride"] = 70.88, ["Mega"] = 17.05, ["Mega|Ride"] = 48.45, ["Mega|Fly|Ride"] = 155.81}},
    ["rbxassetid://3261465951"] = {name = "Blue Egg", prices = {["default"] = 1562.58}},
    ["rbxassetid://11245006051"] = {name = "Therapy Dog", prices = {["default"] = 6.57, ["Ride"] = 57.64, ["Neon"] = 52.5, ["Neon|Ride"] = 53.69, ["Neon|Fly|Ride"] = 144.38, ["Mega"] = 256.14, ["Mega|Ride"] = 682.95, ["Mega|Fly|Ride"] = 517.78}},
    ["rbxassetid://76323474173289"] = {name = "Kelp Crewmate", prices = {["default"] = 2.1, ["Neon"] = 7.22, ["Neon|Ride"] = 53.38, ["Mega"] = 36.75, ["Mega|Ride"] = 85.32, ["Mega|Fly|Ride"] = 360.29}},
    ["rbxassetid://14978701264"] = {name = "Scarecrow Horse", prices = {["default"] = 2.1, ["Fly"] = 42.7, ["Ride"] = 23.63, ["Fly|Ride"] = 426.89, ["Neon"] = 10.5, ["Neon|Fly"] = 42, ["Neon|Ride"] = 28.84, ["Neon|Fly|Ride"] = 73.5, ["Mega"] = 109.94, ["Mega|Ride"] = 140.44, ["Mega|Fly|Ride"] = 207.03}},
    ["rbxassetid://3409443801"] = {name = "Lion", prices = {["default"] = 462, ["Fly"] = 508.64, ["Ride"] = 443.63, ["Fly|Ride"] = 502.79, ["Neon|Ride"] = 1571.07, ["Neon|Fly|Ride"] = 1246.88, ["Mega|Fly|Ride"] = 7239.1}},
    ["rbxassetid://13979014954"] = {name = "Fossa", prices = {["default"] = 4.6, ["Fly"] = 196.88, ["Ride"] = 85.38, ["Neon|Ride"] = 130.19, ["Mega"] = 211.87, ["Mega|Ride"] = 170.63, ["Mega|Fly|Ride"] = 426.85}},
    ["rbxassetid://137886461285917"] = {name = "Angus Cow", prices = {["default"] = 2.1, ["Neon"] = 3.93, ["Neon|Ride"] = 21, ["Mega"] = 28.28, ["Mega|Fly"] = 189, ["Mega|Ride"] = 92.96, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://128343324254978"] = {name = "Blue Cat", prices = {["default"] = 2.1, ["Ride"] = 196.88, ["Neon"] = 2.63, ["Neon|Ride"] = 65.49, ["Mega"] = 18.38, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://79274485636628"] = {name = "Indian Flying Fox", prices = {["default"] = 6.56, ["Fly"] = 61.9, ["Ride"] = 39.38, ["Fly|Ride"] = 100.01, ["Neon"] = 57.64, ["Neon|Ride"] = 111, ["Neon|Fly|Ride"] = 156.71, ["Mega"] = 311.73, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 278.87}},
    ["rbxassetid://96039704958671"] = {name = "Singularity Pisces", prices = {["default"] = 8.61, ["Neon"] = 91.8, ["Neon|Fly|Ride"] = 853.78, ["Mega"] = 1280.67, ["Mega|Ride"] = 456.72, ["Mega|Fly|Ride"] = 1024.42}},
    ["rbxassetid://12489494348"] = {name = "Komodo Dragon", prices = {["default"] = 6.57, ["Neon"] = 106.45, ["Mega"] = 582.75, ["Mega|Fly|Ride"] = 922.56}},
    ["rbxassetid://14360919129"] = {name = "Flaming Zebra", prices = {["default"] = 18.47, ["Ride"] = 65.63, ["Fly|Ride"] = 196.88, ["Neon"] = 110.25, ["Neon|Ride"] = 92.12, ["Neon|Fly|Ride"] = 769.4, ["Mega"] = 569.9, ["Mega|Ride"] = 478.07, ["Mega|Fly|Ride"] = 639.19}},
    ["rbxassetid://108242367048842"] = {name = "Honey Badger", prices = {["default"] = 343.74, ["Ride"] = 341.25, ["Fly|Ride"] = 475.99, ["Neon"] = 1722.5, ["Neon|Ride"] = 1567.52, ["Neon|Fly|Ride"] = 1137.67, ["Mega|Fly|Ride"] = 3675}},
    ["rbxassetid://11119262646"] = {name = "Evil Chickatrice", prices = {["default"] = 3.29, ["Fly"] = 39.35, ["Ride"] = 42, ["Fly|Ride"] = 236.25, ["Neon"] = 57.75, ["Neon|Ride"] = 94.49, ["Neon|Fly|Ride"] = 189.97, ["Mega|Ride"] = 209.98, ["Mega|Fly|Ride"] = 249.74}},
    ["rbxassetid://120631772928905"] = {name = "Subzero Scorpion", prices = {["default"] = 3.91, ["Ride"] = 28.88, ["Neon|Ride"] = 196.88, ["Mega"] = 1280.67, ["Mega|Fly|Ride"] = 840}},
    ["rbxassetid://70394243440806"] = {name = "Ghostly Cat", prices = {["default"] = 7.87, ["Ride"] = 39.38, ["Fly|Ride"] = 284.93, ["Neon"] = 24.94, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 426.89, ["Mega"] = 166.66, ["Mega|Ride"] = 181.42, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://108186720416551"] = {name = "Storm Condor", prices = {["default"] = 2.1, ["Ride"] = 31.5, ["Fly|Ride"] = 71.51, ["Neon"] = 6.28, ["Neon|Fly"] = 47.25, ["Neon|Ride"] = 30.19, ["Mega"] = 32.82, ["Mega|Fly"] = 100.33, ["Mega|Ride"] = 71.51, ["Mega|Fly|Ride"] = 307.91}},
    ["rbxassetid://11181152874"] = {name = "Mule", prices = {["default"] = 49.09, ["Ride"] = 57.47, ["Neon"] = 328.13, ["Neon|Ride"] = 305.82, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 2493.75, ["Mega|Ride"] = 1077.08, ["Mega|Fly|Ride"] = 891.62}},
    ["rbxassetid://94781392732758"] = {name = "Onza", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Fly|Ride"] = 230.71, ["Neon"] = 7.87, ["Neon|Fly"] = 185.71, ["Neon|Ride"] = 36.92, ["Neon|Fly|Ride"] = 107.63, ["Mega"] = 52.5, ["Mega|Ride"] = 78.26, ["Mega|Fly|Ride"] = 170.75}},
    ["rbxassetid://102763887893057"] = {name = "Cherub Chipmunk", prices = {["default"] = 2.1, ["Ride"] = 26.23, ["Neon"] = 3.93, ["Neon|Ride"] = 42.71, ["Neon|Fly|Ride"] = 143.01, ["Mega"] = 30.19, ["Mega|Ride"] = 63, ["Mega|Fly|Ride"] = 132.86}},
    ["rbxassetid://104845330408668"] = {name = "Icy Porcupine", prices = {["default"] = 2.1, ["Fly"] = 1519.88, ["Ride"] = 46.15, ["Fly|Ride"] = 262.5, ["Neon"] = 10.49, ["Neon|Ride"] = 26.24, ["Neon|Fly|Ride"] = 472.5, ["Mega"] = 71.65, ["Mega|Ride"] = 194.25, ["Mega|Fly|Ride"] = 213.44}},
    ["rbxassetid://12597275903"] = {name = "White Sand Dollar", prices = {["default"] = 78.75, ["Ride"] = 85.38, ["Neon"] = 423.29, ["Neon|Fly"] = 426.89, ["Neon|Ride"] = 426.8, ["Neon|Fly|Ride"] = 652.98, ["Mega|Fly|Ride"] = 819}},
    ["rbxassetid://9901393350"] = {name = "Irish Water Spaniel", prices = {["default"] = 272.82, ["Ride"] = 300.93, ["Fly|Ride"] = 388.5, ["Neon|Ride"] = 1089.38, ["Neon|Fly|Ride"] = 1124.86, ["Mega"] = 12806.56, ["Mega|Fly|Ride"] = 6304.43}},
    ["rbxassetid://128640048014369"] = {name = "River Otter", prices = {["default"] = 4.55, ["Neon"] = 15.73, ["Neon|Ride"] = 91.88, ["Mega"] = 77.44, ["Mega|Ride"] = 135.26, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://138984599254588"] = {name = "Tree Sasquatch", prices = {["default"] = 2.63, ["Ride"] = 78.75, ["Neon"] = 9.96, ["Neon|Ride"] = 115.36, ["Mega"] = 60.24, ["Mega|Ride"] = 99.73, ["Mega|Fly|Ride"] = 274.32}},
    ["rbxassetid://15870220155"] = {name = "Vulture", prices = {["default"] = 5.25, ["Ride"] = 53.82, ["Fly|Ride"] = 52.5, ["Neon"] = 45.94, ["Mega"] = 288.1, ["Mega|Ride"] = 341.25}},
    ["rbxassetid://7734902490"] = {name = "Halloween Black Mummy Cat", prices = {["default"] = 2.1, ["Ride"] = 30.19, ["Neon"] = 6.57, ["Neon|Ride"] = 25.6, ["Neon|Fly|Ride"] = 71.53, ["Mega"] = 45.89, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 141.18}},
    ["rbxassetid://116677376014234"] = {name = "Sunflower Friend", prices = {["default"] = 2.1, ["Ride"] = 162.21, ["Neon"] = 8.54, ["Mega"] = 44.79, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://13186022212"] = {name = "Grinmoire", prices = {["default"] = 2.1, ["Fly"] = 57.32, ["Ride"] = 19.48, ["Fly|Ride"] = 45.94, ["Neon"] = 3.4, ["Neon|Ride"] = 28.87, ["Neon|Fly|Ride"] = 129.94, ["Mega"] = 30.19, ["Mega|Ride"] = 95.82, ["Mega|Fly|Ride"] = 174.39}},
    ["rbxassetid://11119263014"] = {name = "Chickatrice", prices = {["default"] = 2.63, ["Fly"] = 39.37, ["Ride"] = 18.47, ["Fly|Ride"] = 49.88, ["Neon"] = 9.19, ["Neon|Fly"] = 28.84, ["Neon|Ride"] = 28.84, ["Neon|Fly|Ride"] = 94.49, ["Mega"] = 113.96, ["Mega|Ride"] = 111.57, ["Mega|Fly|Ride"] = 157.61}},
    ["rbxassetid://13104110160"] = {name = "Blue Ringed Octopus", prices = {["default"] = 43.31, ["Fly"] = 70.88, ["Ride"] = 39.37, ["Fly|Ride"] = 157.5, ["Neon"] = 136.5, ["Neon|Ride"] = 199.5, ["Mega"] = 456.63, ["Mega|Ride"] = 557.82, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://16088265753"] = {name = "Flaming Fox", prices = {["default"] = 59.06, ["Fly"] = 123.81, ["Ride"] = 76.13, ["Fly|Ride"] = 160.1, ["Neon"] = 426.89, ["Neon|Ride"] = 320.18, ["Neon|Fly|Ride"] = 426.89, ["Mega"] = 1692.2, ["Mega|Ride"] = 1383.83, ["Mega|Fly|Ride"] = 1296.75}},
    ["rbxassetid://84105347355723"] = {name = "Gibbon", prices = {["default"] = 2.1, ["Ride"] = 106.73, ["Fly|Ride"] = 131.25, ["Neon"] = 3.14, ["Neon|Ride"] = 108.44, ["Neon|Fly|Ride"] = 228.37, ["Mega"] = 45.94, ["Mega|Ride"] = 215.24, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://9543194411"] = {name = "Swordfish", prices = {["default"] = 2.1, ["Fly"] = 21.46, ["Ride"] = 15.99, ["Fly|Ride"] = 39.32, ["Neon"] = 3.82, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 57.26, ["Mega"] = 26.23, ["Mega|Fly"] = 157.5, ["Mega|Ride"] = 52.49, ["Mega|Fly|Ride"] = 170.75}},
    ["rbxassetid://11706157391"] = {name = "Steppe Lion", prices = {["default"] = 4.87, ["Ride"] = 54.44, ["Fly|Ride"] = 1312.5, ["Neon"] = 59.06, ["Neon|Ride"] = 426.89, ["Mega"] = 619.5, ["Mega|Ride"] = 490.87, ["Mega|Fly|Ride"] = 635.92}},
    ["rbxassetid://18119064023"] = {name = "Bald Eagle", prices = {["default"] = 337.25, ["Fly"] = 356.46, ["Ride"] = 423.94, ["Fly|Ride"] = 280.66, ["Neon|Ride"] = 1280.67, ["Mega"] = 6261.35, ["Mega|Fly|Ride"] = 6027.67}},
    ["rbxassetid://6060991172"] = {name = "Lynx", prices = {["default"] = 26.24, ["Fly"] = 209.9, ["Ride"] = 57.37, ["Fly|Ride"] = 115.36, ["Neon"] = 157.49, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 235.87, ["Mega|Ride"] = 669.08, ["Mega|Fly|Ride"] = 654.94}},
    ["rbxassetid://10614198346"] = {name = "Pomeranian", prices = {["default"] = 2.1, ["Ride"] = 23.42, ["Neon"] = 6.57, ["Neon|Ride"] = 30.76, ["Mega"] = 63.66, ["Mega|Ride"] = 87.84, ["Mega|Fly|Ride"] = 245.83}},
    ["rbxassetid://13663102008"] = {name = "Angler Fish", prices = {["default"] = 2.63, ["Fly"] = 213.44, ["Ride"] = 42, ["Neon"] = 109.94, ["Neon|Ride"] = 213.46, ["Mega"] = 248.73}},
    ["rbxassetid://5067925193"] = {name = "Toy Monkey", prices = {["default"] = 55.08, ["Fly"] = 260.42, ["Ride"] = 40.69, ["Fly|Ride"] = 55.12, ["Neon"] = 275.36, ["Neon|Ride"] = 275.63, ["Neon|Fly|Ride"] = 212.4, ["Mega"] = 2561.32, ["Mega|Ride"] = 2100, ["Mega|Fly|Ride"] = 797.13}},
    ["rbxassetid://15698960105"] = {name = "Kookaburra", prices = {["default"] = 87, ["Ride"] = 64.23, ["Fly|Ride"] = 111, ["Neon"] = 354.38, ["Neon|Ride"] = 426.89, ["Neon|Fly|Ride"] = 356.46, ["Mega"] = 3131.21, ["Mega|Fly|Ride"] = 1993.32}},
    ["rbxassetid://14266900917"] = {name = "Ring-tailed Lemur", prices = {["default"] = 293.04, ["Fly"] = 508.01, ["Ride"] = 286.47, ["Fly|Ride"] = 369.28, ["Neon"] = 1254.28, ["Neon|Ride"] = 1181.25, ["Neon|Fly|Ride"] = 1019.91, ["Mega"] = 4980.69, ["Mega|Fly|Ride"] = 3985.57}},
    ["rbxassetid://10467419131"] = {name = "Leopard Cat", prices = {["default"] = 10.48, ["Ride"] = 131.25, ["Neon"] = 21.36, ["Neon|Ride"] = 143.32, ["Neon|Fly|Ride"] = 143.03, ["Mega"] = 364.88, ["Mega|Ride"] = 374.64, ["Mega|Fly|Ride"] = 528.22}},
    ["rbxassetid://6498256485"] = {name = "Crab", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 15.81, ["Fly|Ride"] = 62.3, ["Neon"] = 7.86, ["Neon|Ride"] = 30, ["Neon|Fly|Ride"] = 74.82, ["Mega"] = 85.39, ["Mega|Ride"] = 91.87, ["Mega|Fly|Ride"] = 149.63}},
    ["rbxassetid://5721843587"] = {name = "Glyptodon", prices = {["default"] = 3.42, ["Fly"] = 36.37, ["Ride"] = 17.26, ["Fly|Ride"] = 84.33, ["Neon|Ride"] = 38.48, ["Neon|Fly|Ride"] = 57.64, ["Mega"] = 167.21, ["Mega|Ride"] = 182.44, ["Mega|Fly|Ride"] = 255.2}},
    ["rbxassetid://13979141397"] = {name = "Giant Anteater", prices = {["default"] = 262.5, ["Ride"] = 347.91, ["Fly|Ride"] = 315, ["Neon"] = 1312.5, ["Neon|Ride"] = 1575, ["Neon|Fly|Ride"] = 1538.79, ["Mega|Fly|Ride"] = 5996.52}},
    ["rbxassetid://109730629255705"] = {name = "Ruddy Duck", prices = {["default"] = 2.1, ["Neon"] = 6.57, ["Neon|Fly|Ride"] = 118125, ["Mega"] = 40.57, ["Mega|Ride"] = 130.76}},
    ["rbxassetid://6498259006"] = {name = "Clownfish", prices = {["default"] = 6.04, ["Fly"] = 21.32, ["Ride"] = 14.44, ["Fly|Ride"] = 53.08, ["Neon"] = 23.63, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 157.5, ["Mega|Ride"] = 185.69, ["Mega|Fly|Ride"] = 205.28}},
    ["rbxassetid://11758569695"] = {name = "Amami Rabbit", prices = {["default"] = 16.2, ["Ride"] = 140.17, ["Fly|Ride"] = 284.95, ["Neon"] = 102.38, ["Neon|Ride"] = 134.49, ["Neon|Fly|Ride"] = 498.75, ["Mega"] = 536.82, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 623.19}},
    ["rbxassetid://11505509482"] = {name = "Ice Wolf", prices = {["default"] = 49.87, ["Fly"] = 100.32, ["Ride"] = 77.28, ["Fly|Ride"] = 98.44, ["Neon|Ride"] = 461.41, ["Neon|Fly|Ride"] = 407.69, ["Mega|Fly|Ride"] = 1408.57}},
    ["rbxassetid://9994480266"] = {name = "Royal Palace Spaniel", prices = {["default"] = 19.69, ["Fly"] = 80.74, ["Ride"] = 26.23, ["Fly|Ride"] = 58.84, ["Neon"] = 123.89, ["Neon|Fly"] = 118.48, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 875.44, ["Mega|Ride"] = 404.25, ["Mega|Fly|Ride"] = 426.27}},
    ["rbxassetid://100897154120273"] = {name = "Clumpty", prices = {["default"] = 2.1, ["Ride"] = 57.52, ["Neon"] = 2.1, ["Neon|Ride"] = 30.18, ["Neon|Fly|Ride"] = 198.52, ["Mega"] = 17.07, ["Mega|Fly|Ride"] = 449.75}},
    ["rbxassetid://11108831285"] = {name = "Ocelot", prices = {["default"] = 2.1, ["Fly"] = 23.08, ["Ride"] = 19.69, ["Neon"] = 2.63, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 28.74, ["Neon|Fly|Ride"] = 66.42, ["Mega"] = 13.12, ["Mega|Fly"] = 31.16, ["Mega|Ride"] = 59.77, ["Mega|Fly|Ride"] = 114.19}},
    ["rbxassetid://99323773370664"] = {name = "Dire Wolf", prices = {["default"] = 3.92, ["Ride"] = 41.55, ["Fly|Ride"] = 149.97, ["Neon"] = 15.73, ["Neon|Ride"] = 42.68, ["Neon|Fly|Ride"] = 131.24, ["Mega"] = 105, ["Mega|Fly"] = 308.01, ["Mega|Ride"] = 140.07, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://17649307413"] = {name = "Mini Pig", prices = {["default"] = 1430.63, ["Ride"] = 1430.63, ["Fly|Ride"] = 1634.53, ["Neon"] = 6830.17, ["Neon|Ride"] = 3675, ["Neon|Fly|Ride"] = 4760.52, ["Mega"] = 18356.07, ["Mega|Fly|Ride"] = 13636.88}},
    ["rbxassetid://12720029753"] = {name = "Border Collie", prices = {["default"] = 437.07, ["Fly"] = 595.91, ["Ride"] = 483, ["Fly|Ride"] = 509.25, ["Neon|Fly|Ride"] = 1890.69, ["Mega"] = 13842.05, ["Mega|Fly|Ride"] = 7087.5}},
    ["rbxassetid://4440866760"] = {name = "Pig", prices = {["default"] = 284.95, ["Fly"] = 456.72, ["Ride"] = 328.13, ["Fly|Ride"] = 406.88, ["Neon"] = 897.41, ["Neon|Fly"] = 1443.75, ["Neon|Ride"] = 640.5, ["Neon|Fly|Ride"] = 829.5, ["Mega|Fly|Ride"] = 2611.86}},
    ["rbxassetid://4506925854"] = {name = "Arctic Fox", prices = {["default"] = 238.92, ["Fly"] = 356.46, ["Ride"] = 288.75, ["Fly|Ride"] = 377.35, ["Neon"] = 603.75, ["Neon|Fly"] = 853.78, ["Neon|Ride"] = 813.45, ["Neon|Fly|Ride"] = 662.82, ["Mega|Fly|Ride"] = 2625}},
    ["rbxassetid://11758575618"] = {name = "Black Moon Bear", prices = {["default"] = 2.1, ["Ride"] = 20.29, ["Fly|Ride"] = 66.94, ["Neon"] = 3.93, ["Neon|Fly"] = 154.59, ["Neon|Ride"] = 23.42, ["Neon|Fly|Ride"] = 57.64, ["Mega"] = 43.32, ["Mega|Ride"] = 76.48, ["Mega|Fly|Ride"] = 104.9}},
    ["rbxassetid://15547272520"] = {name = "Christmas Pudding Pup", prices = {["default"] = 131.25, ["Fly"] = 309.18, ["Ride"] = 164.39, ["Fly|Ride"] = 254.27, ["Neon"] = 853.78, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 616.35, ["Mega"] = 3841.99, ["Mega|Ride"] = 4268.35, ["Mega|Fly|Ride"] = 2231.25}},
    ["rbxassetid://78519945248690"] = {name = "Zombie Chick", prices = {["default"] = 2.1, ["Fly"] = 183.75, ["Ride"] = 21.36, ["Neon"] = 6.34, ["Neon|Ride"] = 41.64, ["Neon|Fly|Ride"] = 154.59, ["Mega"] = 65.01, ["Mega|Ride"] = 91.8, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://10357178561"] = {name = "Ibis", prices = {["default"] = 2.1, ["Fly"] = 11.82, ["Ride"] = 18.38, ["Fly|Ride"] = 49.1, ["Neon"] = 6.57, ["Neon|Ride"] = 49.1, ["Neon|Fly|Ride"] = 690.73, ["Mega"] = 143.03, ["Mega|Fly"] = 144.09, ["Mega|Ride"] = 136.6, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://96759122303055"] = {name = "Clubtail Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Neon"] = 3.94, ["Mega"] = 28.84, ["Mega|Ride"] = 71.51}},
    ["rbxassetid://12778628897"] = {name = "Karate Gorilla", prices = {["default"] = 46.14, ["Fly|Ride"] = 209.99, ["Neon"] = 215.72, ["Neon|Ride"] = 420, ["Mega"] = 2134.43, ["Mega|Ride"] = 775.41, ["Mega|Fly|Ride"] = 907.04}},
    ["rbxassetid://13104121371"] = {name = "Poison Dart Frog", prices = {["default"] = 2.63, ["Fly"] = 65.56, ["Ride"] = 26.25, ["Neon"] = 27.57, ["Neon|Fly|Ride"] = 185.71, ["Mega"] = 102.46, ["Mega|Ride"] = 207.03}},
    ["rbxassetid://71881209536633"] = {name = "Humbug", prices = {["default"] = 2.1, ["Ride"] = 53.82, ["Neon"] = 3.52, ["Neon|Ride"] = 37.38, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 17.07, ["Mega|Ride"] = 80.05, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://11109314958"] = {name = "Ghost Wolf", prices = {["default"] = 2.1, ["Fly"] = 32.82, ["Ride"] = 21.36, ["Fly|Ride"] = 50.11, ["Neon"] = 5.92, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 25.12, ["Neon|Fly|Ride"] = 81.13, ["Mega"] = 57.75, ["Mega|Fly"] = 105, ["Mega|Ride"] = 99.75, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://16088267136"] = {name = "Wildfire Hawk", prices = {["default"] = 4.97, ["Fly"] = 42.71, ["Ride"] = 21.31, ["Fly|Ride"] = 38.99, ["Neon"] = 35.75, ["Neon|Ride"] = 47.25, ["Neon|Fly|Ride"] = 196.69, ["Mega"] = 236.52, ["Mega|Ride"] = 412.97, ["Mega|Fly|Ride"] = 211.3}},
    ["rbxassetid://16898328648"] = {name = "Preppy Capuchin Monkey", prices = {["default"] = 7.61, ["Ride"] = 52.38, ["Fly|Ride"] = 64.32, ["Neon"] = 113.54, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 262.5, ["Mega|Ride"] = 426.85, ["Mega|Fly|Ride"] = 399.1}},
    ["rbxassetid://15921713413"] = {name = "Thorny Devil", prices = {["default"] = 2.83, ["Ride"] = 20.26, ["Fly|Ride"] = 213.46, ["Neon"] = 71.52, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 692.11, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 541.03}},
    ["rbxassetid://16441364976"] = {name = "Gold Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 19.69, ["Fly|Ride"] = 84, ["Neon"] = 3.72, ["Neon|Ride"] = 104.97, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 26.24, ["Mega|Fly"] = 106.74, ["Mega|Ride"] = 124.95, ["Mega|Fly|Ride"] = 230.66}},
    ["rbxassetid://8077189117"] = {name = "Puffin", prices = {["default"] = 114.18, ["Fly"] = 249.13, ["Ride"] = 124.69, ["Fly|Ride"] = 170.7, ["Neon"] = 676.64, ["Neon|Ride"] = 426.89, ["Neon|Fly|Ride"] = 612.6, ["Mega"] = 7115.12, ["Mega|Fly|Ride"] = 3030.54}},
    ["rbxassetid://8663441120"] = {name = "Lunar Tiger", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 14.43, ["Fly|Ride"] = 62.3, ["Neon"] = 4.29, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 34.17, ["Mega|Ride"] = 53.07, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://17174216294"] = {name = "Skunk", prices = {["default"] = 6.56, ["Fly"] = 39.38, ["Ride"] = 31.13, ["Neon"] = 45.94, ["Neon|Ride"] = 127.01, ["Neon|Fly|Ride"] = 209.19, ["Mega"] = 254.27, ["Mega|Ride"] = 282.91, ["Mega|Fly|Ride"] = 430.05}},
    ["rbxassetid://13981141292"] = {name = "Kiwi", prices = {["default"] = 30.19, ["Ride"] = 53.73, ["Neon"] = 212.63, ["Neon|Ride"] = 354.38, ["Neon|Fly|Ride"] = 421.56, ["Mega"] = 645.21, ["Mega|Ride"] = 682.49, ["Mega|Fly|Ride"] = 925.17}},
    ["rbxassetid://3409443617"] = {name = "Meerkat", prices = {["default"] = 157.5, ["Ride"] = 208.69, ["Fly|Ride"] = 271.09, ["Neon"] = 735, ["Neon|Fly|Ride"] = 853.13, ["Mega|Fly|Ride"] = 2845.94}},
    ["rbxassetid://99042906016947"] = {name = "Seafoam Butterfly", prices = {["default"] = 14.44, ["Neon"] = 111.57, ["Mega"] = 287.44, ["Mega|Ride"] = 406.88, ["Mega|Fly|Ride"] = 1280.51}},
    ["rbxassetid://15504847683"] = {name = "Gingerbread Hare", prices = {["default"] = 6.55, ["Fly"] = 47.25, ["Ride"] = 53.81, ["Fly|Ride"] = 284.95, ["Neon"] = 111.57, ["Neon|Ride"] = 491.7, ["Neon|Fly|Ride"] = 284.95, ["Mega"] = 421.56, ["Mega|Ride"] = 356.43, ["Mega|Fly|Ride"] = 498.35}},
    ["rbxassetid://15302316802"] = {name = "Peppermint Penguin", prices = {["default"] = 1312.5, ["Fly"] = 1439.82, ["Ride"] = 1029, ["Fly|Ride"] = 1000.13, ["Neon|Ride"] = 3675, ["Neon|Fly|Ride"] = 3213, ["Mega|Fly|Ride"] = 11156.25}},
    ["rbxassetid://10318106124"] = {name = "Scarlet Butterfly", prices = {["default"] = 3.94, ["Fly"] = 43.31, ["Ride"] = 21, ["Fly|Ride"] = 52.5, ["Neon"] = 39.32, ["Neon|Fly"] = 111.57, ["Neon|Ride"] = 62.3, ["Neon|Fly|Ride"] = 180.55, ["Mega"] = 379.98, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 230.66}},
    ["rbxassetid://14145989411"] = {name = "Toy Poodle", prices = {["default"] = 5.13, ["Fly"] = 14087.22, ["Ride"] = 52.5, ["Neon"] = 31.5, ["Neon|Ride"] = 61.92, ["Neon|Fly|Ride"] = 144.74, ["Mega"] = 195, ["Mega|Ride"] = 280.66, ["Mega|Fly|Ride"] = 409.5}},
    ["rbxassetid://82833859118891"] = {name = "Snowy Mammoth", prices = {["default"] = 2.1, ["Ride"] = 13.13, ["Fly|Ride"] = 769.38, ["Neon"] = 14.44, ["Neon|Ride"] = 23.62, ["Neon|Fly|Ride"] = 255.02, ["Mega"] = 93.19, ["Mega|Ride"] = 132.04, ["Mega|Fly|Ride"] = 279.6}},
    ["rbxassetid://12917346501"] = {name = "Happy Duckling", prices = {["default"] = 13.13, ["Ride"] = 52.5, ["Fly|Ride"] = 91.76, ["Neon"] = 57.68, ["Neon|Ride"] = 97.13, ["Neon|Fly|Ride"] = 198.18, ["Mega"] = 426.89, ["Mega|Ride"] = 385.18, ["Mega|Fly|Ride"] = 542.09}},
    ["rbxassetid://7064993901"] = {name = "2021 Uplift Butterfly", prices = {["default"] = 4.19, ["Fly"] = 28.84, ["Ride"] = 23.63, ["Fly|Ride"] = 46.15, ["Neon"] = 42, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 78.63, ["Mega"] = 184.57, ["Mega|Fly"] = 157.61, ["Mega|Ride"] = 173.95, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://10926054144"] = {name = "Slug", prices = {["default"] = 2.1, ["Ride"] = 27.76, ["Neon"] = 11.68, ["Neon|Fly"] = 13125, ["Neon|Ride"] = 64.04, ["Mega"] = 74.64, ["Mega|Ride"] = 129.94}},
    ["rbxassetid://11571113906"] = {name = "Glacier Moth", prices = {["default"] = 131.25, ["Fly"] = 170.78, ["Ride"] = 189.06, ["Fly|Ride"] = 301.88, ["Neon|Fly"] = 1077.36, ["Neon|Ride"] = 853.78, ["Neon|Fly|Ride"] = 839.91, ["Mega|Fly|Ride"] = 3845.86}},
    ["rbxassetid://73641371341710"] = {name = "Ice Cube", prices = {["default"] = 2.1, ["Ride"] = 77.27, ["Neon"] = 7.39, ["Neon|Ride"] = 31.18, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 60.38, ["Mega|Fly"] = 143.03, ["Mega|Ride"] = 77.18, ["Mega|Fly|Ride"] = 189.96}},
    ["rbxassetid://13077767764"] = {name = "Eel", prices = {["default"] = 5.86, ["Fly"] = 42.71, ["Neon"] = 75.48, ["Neon|Ride"] = 313.69, ["Mega"] = 164.07, ["Mega|Ride"] = 163.7, ["Mega|Fly|Ride"] = 397.69}},
    ["rbxassetid://134995672989153"] = {name = "Hammerhead Shark", prices = {["default"] = 3.12, ["Fly"] = 36.84, ["Ride"] = 22.32, ["Neon"] = 8.59, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 99.42, ["Mega|Ride"] = 91.87, ["Mega|Fly|Ride"] = 155.65}},
    ["rbxassetid://15555939727"] = {name = "Snow Monkey", prices = {["default"] = 91.86, ["Fly"] = 196.37, ["Ride"] = 167.57, ["Fly|Ride"] = 242.27, ["Neon"] = 525, ["Neon|Ride"] = 520, ["Neon|Fly|Ride"] = 640.35, ["Mega"] = 1677.83, ["Mega|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 1550.07}},
    ["rbxassetid://11758575992"] = {name = "Water Rabbit", prices = {["default"] = 19.67, ["Fly"] = 55.51, ["Ride"] = 26.25, ["Fly|Ride"] = 114.22, ["Neon"] = 130.02, ["Neon|Ride"] = 203.44, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 484.53, ["Mega|Ride"] = 534.27, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://90987982535884"] = {name = "Great Pyrenees", prices = {["default"] = 20.98, ["Ride"] = 45.94, ["Fly|Ride"] = 71.52, ["Neon"] = 104.61, ["Neon|Ride"] = 85.31, ["Neon|Fly|Ride"] = 267.63, ["Mega"] = 392.44, ["Mega|Ride"] = 456.01, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://84560154336174"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 21, ["Neon"] = 3.42, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 34.13, ["Mega|Ride"] = 74.82}},
    ["rbxassetid://4506847061"] = {name = "Reindeer", prices = {["default"] = 55.12, ["Fly"] = 87.94, ["Ride"] = 95.05, ["Fly|Ride"] = 162.75, ["Neon"] = 203.44, ["Neon|Fly"] = 262.79, ["Neon|Ride"] = 282.85, ["Neon|Fly|Ride"] = 320.18, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://98687388677942"] = {name = "Moonpine", prices = {["default"] = 2.1, ["Ride"] = 51.85, ["Neon"] = 5.25, ["Neon|Ride"] = 23.49, ["Neon|Fly|Ride"] = 588, ["Mega"] = 32.82, ["Mega|Ride"] = 98.44}},
    ["rbxassetid://11109032702"] = {name = "Green Amazon", prices = {["default"] = 13.13, ["Fly"] = 31.15, ["Ride"] = 30.7, ["Fly|Ride"] = 91.8, ["Neon"] = 108.42, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 392.75, ["Mega|Ride"] = 588.41, ["Mega|Fly|Ride"] = 515.42}},
    ["rbxassetid://3743730108"] = {name = "Black Panther", prices = {["default"] = 43.63, ["Ride"] = 77.44, ["Fly|Ride"] = 143.39, ["Neon"] = 239.94, ["Neon|Ride"] = 356.46, ["Neon|Fly|Ride"] = 404.49, ["Mega|Fly|Ride"] = 1254.75}},
    ["rbxassetid://3181727398"] = {name = "Chocolate Labrador", prices = {["default"] = 2.1, ["Fly"] = 15.49, ["Ride"] = 16.02, ["Fly|Ride"] = 51.24, ["Neon"] = 2.63, ["Neon|Fly"] = 25.64, ["Neon|Ride"] = 17.33, ["Neon|Fly|Ride"] = 19.69, ["Mega"] = 15.73, ["Mega|Ride"] = 28.84, ["Mega|Fly|Ride"] = 72.17}},
    ["rbxassetid://134636987874448"] = {name = "Nebula Snake", prices = {["default"] = 2.21, ["Ride"] = 45.94, ["Fly|Ride"] = 711.84, ["Neon"] = 14.44, ["Neon|Fly"] = 89.25, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 134.49, ["Mega"] = 168.63, ["Mega|Ride"] = 199.5, ["Mega|Fly|Ride"] = 256.12}},
    ["rbxassetid://13104122150"] = {name = "Hippo", prices = {["default"] = 12.47, ["Ride"] = 39.38, ["Neon"] = 106.74, ["Neon|Ride"] = 213.46, ["Neon|Fly|Ride"] = 334.69, ["Mega"] = 492.28, ["Mega|Ride"] = 402.73, ["Mega|Fly|Ride"] = 838.35}},
    ["rbxassetid://103821295208934"] = {name = "Black Rhino", prices = {["default"] = 2.1, ["Ride"] = 23.34, ["Fly|Ride"] = 213.46, ["Neon"] = 2.1, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 143.03, ["Mega"] = 15.74, ["Mega|Ride"] = 44.35, ["Mega|Fly|Ride"] = 314.81}},
    ["rbxassetid://14782580070"] = {name = "Undead Elk", prices = {["default"] = 3.93, ["Fly"] = 210, ["Ride"] = 23.63, ["Fly|Ride"] = 124.69, ["Neon"] = 26.25, ["Neon|Ride"] = 64.98, ["Neon|Fly|Ride"] = 308.01, ["Mega"] = 210, ["Mega|Fly"] = 787.5, ["Mega|Ride"] = 307.91, ["Mega|Fly|Ride"] = 324.19}},
    ["rbxassetid://8566683782"] = {name = "Giant Blue Scarab", prices = {["default"] = 11.82, ["Fly"] = 65.63, ["Ride"] = 15.74, ["Fly|Ride"] = 107.63, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 288.75, ["Mega|Ride"] = 471.68, ["Mega|Fly|Ride"] = 569.83}},
    ["rbxassetid://14850232913"] = {name = "Cute-A-Cabra", prices = {["default"] = 2.63, ["Ride"] = 27.69, ["Fly|Ride"] = 77.7, ["Neon"] = 22.98, ["Neon|Ride"] = 39.48, ["Mega"] = 118.48, ["Mega|Ride"] = 157.94, ["Mega|Fly|Ride"] = 242.1}},
    ["rbxassetid://15508248825"] = {name = "Eggnog Dog", prices = {["default"] = 12.81, ["Fly"] = 2134.18, ["Ride"] = 104.99, ["Fly|Ride"] = 280.69, ["Neon"] = 65.63, ["Neon|Ride"] = 112.18, ["Neon|Fly|Ride"] = 6151.64, ["Mega"] = 306.3, ["Mega|Ride"] = 652.98, ["Mega|Fly|Ride"] = 394.89}},
    ["rbxassetid://17822797244"] = {name = "Orange Betta Fish", prices = {["default"] = 2.1, ["Ride"] = 71.51, ["Fly|Ride"] = 143, ["Neon"] = 6.36, ["Neon|Ride"] = 28.84, ["Mega"] = 65.63, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 231}},
    ["rbxassetid://9922274393"] = {name = "Retired Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://103431939950304"] = {name = "Pink Dog", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Fly|Ride"] = 100.32, ["Neon"] = 4.61, ["Neon|Fly|Ride"] = 692.11, ["Mega"] = 28.84}},
    ["rbxassetid://15227882502"] = {name = "Christmas Future Egg", prices = {["default"] = 28.86}},
    ["rbxassetid://12597276740"] = {name = "Red Sand Dollar", prices = {["default"] = 69.57, ["Fly"] = 78.75, ["Ride"] = 70.3, ["Fly|Ride"] = 118.12, ["Neon"] = 393.75, ["Neon|Ride"] = 284.95, ["Neon|Fly|Ride"] = 1067.22, ["Mega|Ride"] = 1138.59, ["Mega|Fly|Ride"] = 885.94}},
    ["rbxassetid://136447612467002"] = {name = "Glyptodon Ducky", prices = {["default"] = 2.1, ["Fly|Ride"] = 143.03, ["Neon"] = 2.63, ["Neon|Ride"] = 52.5, ["Mega"] = 17.07, ["Mega|Ride"] = 93.74}},
    ["rbxassetid://101033810950061"] = {name = "Sea Slug", prices = {["default"] = 533.14, ["Ride"] = 659.72, ["Fly|Ride"] = 1280.67, ["Neon"] = 4268.86, ["Neon|Ride"] = 1891.71, ["Mega"] = 17075.41, ["Mega|Fly|Ride"] = 8508.93}},
    ["rbxassetid://14353536658"] = {name = "Birthday Butterfly 2023", prices = {["default"] = 6.43, ["Fly"] = 53.37, ["Ride"] = 26.25, ["Fly|Ride"] = 65.62, ["Neon|Ride"] = 104.62, ["Mega"] = 208.69, ["Mega|Fly|Ride"] = 504.67}},
    ["rbxassetid://9938967851"] = {name = "Tan Chow-Chow", prices = {["default"] = 2.63, ["Fly"] = 17.33, ["Ride"] = 21, ["Fly|Ride"] = 42.55, ["Neon"] = 22.32, ["Neon|Ride"] = 36.75, ["Neon|Fly|Ride"] = 85.32, ["Mega"] = 125.99, ["Mega|Ride"] = 124.68, ["Mega|Fly|Ride"] = 271.65}},
    ["rbxassetid://14448124117"] = {name = "Chipmunk", prices = {["default"] = 14.44, ["Ride"] = 42.71, ["Fly|Ride"] = 106.32, ["Neon"] = 71.52, ["Neon|Ride"] = 262.5, ["Mega"] = 788.69, ["Mega|Ride"] = 406.88, ["Mega|Fly|Ride"] = 459.37}},
    ["rbxassetid://13104108894"] = {name = "Lammergeier", prices = {["default"] = 6.57, ["Fly"] = 28.84, ["Ride"] = 23.08, ["Fly|Ride"] = 196.88, ["Neon"] = 143.03, ["Mega"] = 128.07, ["Mega|Fly|Ride"] = 708.75}},
    ["rbxassetid://14446659851"] = {name = "Raccoon", prices = {["default"] = 9.8, ["Ride"] = 72.19, ["Fly|Ride"] = 284.95, ["Neon"] = 74.53, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 115.59, ["Neon|Fly|Ride"] = 551.25, ["Mega"] = 363.57, ["Mega|Ride"] = 461.29, ["Mega|Fly|Ride"] = 533.55}},
    ["rbxassetid://84477079324217"] = {name = "Peachick", prices = {["default"] = 3.82, ["Fly"] = 105, ["Ride"] = 23.08, ["Fly|Ride"] = 59.07, ["Neon"] = 18.25, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 184.57, ["Mega"] = 191.05, ["Mega|Fly"] = 424.77, ["Mega|Ride"] = 195.28, ["Mega|Fly|Ride"] = 245.44}},
    ["rbxassetid://9718162456"] = {name = "Donkey", prices = {["default"] = 2.1, ["Ride"] = 13.13, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 17.1, ["Neon|Fly|Ride"] = 34.13, ["Mega"] = 11.69, ["Mega|Fly"] = 61.89, ["Mega|Ride"] = 44.83}},
    ["rbxassetid://93800993117604"] = {name = "Love Bird", prices = {["default"] = 9.14, ["Ride"] = 26.25, ["Fly|Ride"] = 57.64, ["Neon"] = 52.59, ["Neon|Fly"] = 385.27, ["Neon|Ride"] = 90.57, ["Neon|Fly|Ride"] = 230.71, ["Mega"] = 149.43, ["Mega|Ride"] = 149.4, ["Mega|Fly|Ride"] = 183.74}},
    ["rbxassetid://13665143675"] = {name = "Lion Cub", prices = {["default"] = 231, ["Ride"] = 314.81, ["Fly|Ride"] = 380.63, ["Neon"] = 1162.71, ["Neon|Ride"] = 853.13, ["Neon|Fly|Ride"] = 1102.5, ["Mega|Fly|Ride"] = 3913.23}},
    ["rbxassetid://13883284001"] = {name = "Ice Cream Hermit Crab", prices = {["default"] = 101.22, ["Ride"] = 152.94, ["Fly|Ride"] = 711.84, ["Neon|Ride"] = 308.01, ["Neon|Fly|Ride"] = 640.35, ["Mega"] = 2131.69, ["Mega|Ride"] = 2027.47, ["Mega|Fly|Ride"] = 1716.51}},
    ["rbxassetid://8938701212"] = {name = "Woodpecker", prices = {["default"] = 2.1, ["Fly"] = 40.1, ["Ride"] = 17.05, ["Fly|Ride"] = 39.37, ["Neon"] = 9.19, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 65.63, ["Mega|Fly"] = 212.4, ["Mega|Ride"] = 154.54, ["Mega|Fly|Ride"] = 143}},
    ["rbxassetid://4800190034"] = {name = "Toucan", prices = {["default"] = 2.1, ["Fly"] = 17.31, ["Ride"] = 13.65, ["Fly|Ride"] = 31.5, ["Neon"] = 5.41, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 70.88, ["Mega"] = 55.13, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 164.06}},
    ["rbxassetid://15886122789"] = {name = "Deathstalker Scorpion", prices = {["default"] = 2.1, ["Ride"] = 21.19, ["Fly|Ride"] = 98.44, ["Neon"] = 39.38, ["Mega"] = 1138.73, ["Mega|Ride"] = 105}},
    ["rbxassetid://12139402705"] = {name = "Sheeeeep", prices = {["default"] = 240.12, ["Ride"] = 228.4, ["Fly|Ride"] = 328.13, ["Neon|Ride"] = 2445.37, ["Mega|Fly|Ride"] = 4178.72}},
    ["rbxassetid://7126720389"] = {name = "Hydra", prices = {["default"] = 2.1, ["Fly"] = 18.17, ["Ride"] = 16.89, ["Fly|Ride"] = 33.69, ["Neon"] = 16.01, ["Neon|Fly"] = 154.59, ["Neon|Ride"] = 31.16, ["Neon|Fly|Ride"] = 59.06, ["Mega"] = 154.59, ["Mega|Ride"] = 170.75, ["Mega|Fly|Ride"] = 237.04}},
    ["rbxassetid://17662289865"] = {name = "Punk Pony", prices = {["default"] = 2.63, ["Ride"] = 100.32, ["Fly|Ride"] = 213.44, ["Neon"] = 46.08, ["Neon|Ride"] = 143.03, ["Mega"] = 108.94, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://84009422958505"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 144.38, ["Ride"] = 91.86, ["Neon"] = 5.24, ["Neon|Ride"] = 61.69, ["Mega"] = 42.71, ["Mega|Ride"] = 262.5}},
    ["rbxassetid://9473352533"] = {name = "Space Whale", prices = {["default"] = 13.13, ["Fly"] = 59.07, ["Ride"] = 24.92, ["Fly|Ride"] = 143.01, ["Neon"] = 111.57, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 341.25, ["Mega"] = 741.57, ["Mega|Ride"] = 501.38, ["Mega|Fly|Ride"] = 541.03}},
    ["rbxassetid://71528203783155"] = {name = "Pupcake", prices = {["default"] = 36.74, ["Ride"] = 84, ["Fly|Ride"] = 213.03, ["Neon"] = 84, ["Neon|Ride"] = 169.65, ["Neon|Fly|Ride"] = 297.41, ["Mega"] = 439.69, ["Mega|Fly"] = 2241.17, ["Mega|Ride"] = 461, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://4440867010"] = {name = "Drake", prices = {["default"] = 24.94, ["Fly"] = 91.88, ["Ride"] = 45.94, ["Fly|Ride"] = 85.37, ["Neon"] = 152.28, ["Neon|Fly"] = 290.07, ["Neon|Ride"] = 152.28, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 986.11, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 988.13}},
    ["rbxassetid://9708962205"] = {name = "Parakeet", prices = {["default"] = 2.1, ["Ride"] = 15.73, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 18.38, ["Neon|Ride"] = 15.91, ["Neon|Fly|Ride"] = 36.94, ["Mega"] = 12.6, ["Mega|Ride"] = 27.76, ["Mega|Fly|Ride"] = 104.6}},
    ["rbxassetid://4883302468"] = {name = "Shrew", prices = {["default"] = 178.75, ["Ride"] = 187.34, ["Fly|Ride"] = 224.64, ["Neon"] = 755.68, ["Neon|Ride"] = 838.06, ["Neon|Fly|Ride"] = 787.5, ["Mega|Fly|Ride"] = 3383.44}},
    ["rbxassetid://11507151679"] = {name = "Irish Elk", prices = {["default"] = 10.49, ["Fly"] = 65.63, ["Ride"] = 46.97, ["Fly|Ride"] = 106.74, ["Neon"] = 118.13, ["Neon|Ride"] = 143.03, ["Mega"] = 710.78, ["Mega|Ride"] = 419.99, ["Mega|Fly|Ride"] = 533.55}},
    ["rbxassetid://17163957321"] = {name = "Blue Jay", prices = {["default"] = 2.1, ["Ride"] = 25.62, ["Fly|Ride"] = 59.07, ["Neon"] = 5.25, ["Neon|Ride"] = 17.07, ["Mega"] = 53.38, ["Mega|Fly"] = 111.57, ["Mega|Ride"] = 128.06, ["Mega|Fly|Ride"] = 145.14}},
    ["rbxassetid://8705079225"] = {name = "Abyssinian Cat", prices = {["default"] = 2.1, ["Fly"] = 28.84, ["Ride"] = 17.07, ["Fly|Ride"] = 42, ["Neon"] = 2.37, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 70.46, ["Mega"] = 15.75, ["Mega|Fly"] = 113.14, ["Mega|Ride"] = 38.43, ["Mega|Fly|Ride"] = 122.07}},
    ["rbxassetid://17059483392"] = {name = "Velociraptor", prices = {["default"] = 2.63, ["Ride"] = 21, ["Fly|Ride"] = 141.91, ["Neon"] = 7.86, ["Neon|Fly|Ride"] = 7115.12, ["Mega"] = 70.35, ["Mega|Ride"] = 113.13}},
    ["rbxassetid://16548686870"] = {name = "Hamster", prices = {["default"] = 10.44, ["Fly"] = 65.63, ["Ride"] = 26.25, ["Fly|Ride"] = 57.75, ["Neon"] = 36.75, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 124.69, ["Mega"] = 326.91, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 321.55}},
    ["rbxassetid://13883285383"] = {name = "Castle Hermit Crab", prices = {["default"] = 6.57, ["Neon"] = 36.22, ["Neon|Ride"] = 84, ["Mega"] = 275.63, ["Mega|Ride"] = 195.28, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://82240382561696"] = {name = "Cocoadile", prices = {["default"] = 2.1, ["Fly|Ride"] = 128.07, ["Neon"] = 4.29, ["Neon|Ride"] = 42, ["Mega"] = 25.56, ["Mega|Fly"] = 102.38, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 211.3}},
    ["rbxassetid://74702714943302"] = {name = "Grave Owl", prices = {["default"] = 6.55, ["Ride"] = 28.84, ["Fly|Ride"] = 95.82, ["Neon"] = 19.69, ["Neon|Ride"] = 100.33, ["Neon|Fly|Ride"] = 144.37, ["Mega"] = 135.55, ["Mega|Ride"] = 103.68, ["Mega|Fly|Ride"] = 212.3}},
    ["rbxassetid://97556530589327"] = {name = "Bison", prices = {["default"] = 2.1, ["Fly"] = 42.7, ["Ride"] = 210, ["Neon"] = 2.63, ["Neon|Ride"] = 53.8, ["Mega"] = 30, ["Mega|Fly"] = 52.5, ["Mega|Ride"] = 51.43, ["Mega|Fly|Ride"] = 615.81}},
    ["rbxassetid://11694855214"] = {name = "Shetland Pony Dark Brown", prices = {["default"] = 2.1, ["Fly"] = 16.01, ["Ride"] = 14.44, ["Fly|Ride"] = 131.25, ["Neon"] = 5.25, ["Neon|Ride"] = 24.94, ["Neon|Fly|Ride"] = 81.3, ["Mega"] = 44.99, ["Mega|Ride"] = 75.52, ["Mega|Fly|Ride"] = 139.28}},
    ["rbxassetid://14398823196"] = {name = "Alpaca", prices = {["default"] = 1229.13, ["Ride"] = 1602.78, ["Fly|Ride"] = 1431.88, ["Neon|Ride"] = 5151.44, ["Neon|Fly|Ride"] = 5083.23, ["Mega|Fly|Ride"] = 17558.87}},
    ["rbxassetid://5721843716"] = {name = "Pterodactyl", prices = {["default"] = 2.1, ["Fly"] = 24.94, ["Ride"] = 17.31, ["Fly|Ride"] = 42, ["Neon"] = 23.49, ["Neon|Fly"] = 65.63, ["Neon|Fly|Ride"] = 69.22, ["Mega"] = 154.59, ["Mega|Fly|Ride"] = 157.94}},
    ["rbxassetid://82057257613990"] = {name = "Unicorn Ducky", prices = {["default"] = 2.63, ["Ride"] = 73.5, ["Neon"] = 8.55, ["Neon|Ride"] = 28.84, ["Mega"] = 42.71, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 131.24, ["Mega|Fly|Ride"] = 279.6}},
    ["rbxassetid://4708551366"] = {name = "Frog", prices = {["default"] = 3.93, ["Fly"] = 26.92, ["Ride"] = 18.36, ["Fly|Ride"] = 57.64, ["Neon"] = 230.71, ["Neon|Ride"] = 55.13, ["Neon|Fly|Ride"] = 102.3, ["Mega|Ride"] = 426.85, ["Mega|Fly|Ride"] = 299.25}},
    ["rbxassetid://4800189682"] = {name = "Starfish", prices = {["default"] = 2.1, ["Fly"] = 85.05, ["Ride"] = 10.5, ["Fly|Ride"] = 32.82, ["Neon"] = 5.46, ["Neon|Fly"] = 52.5, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 62.3, ["Mega"] = 127.32, ["Mega|Ride"] = 76.85, ["Mega|Fly|Ride"] = 188.66}},
    ["rbxassetid://16736753854"] = {name = "Candy Cane Snail", prices = {["default"] = 84, ["Fly"] = 143, ["Ride"] = 128.06, ["Neon"] = 426.89, ["Neon|Ride"] = 426.89, ["Neon|Fly|Ride"] = 498.41, ["Mega"] = 1134.47, ["Mega|Fly|Ride"] = 1280.51}},
    ["rbxassetid://10393730410"] = {name = "Orca", prices = {["default"] = 2.1, ["Ride"] = 15.74, ["Fly|Ride"] = 42.71, ["Neon"] = 3.92, ["Neon|Ride"] = 52.5, ["Mega"] = 51.19, ["Mega|Ride"] = 112.88, ["Mega|Fly|Ride"] = 230.69}},
    ["rbxassetid://111642509798043"] = {name = "Toxic Kaijunior", prices = {["default"] = 2.63, ["Fly"] = 72.7, ["Ride"] = 21.38, ["Fly|Ride"] = 92.3, ["Neon"] = 10.5, ["Neon|Ride"] = 44.73, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 74.8, ["Mega|Ride"] = 140.87, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://14146181621"] = {name = "Tawny Frogmouth", prices = {["default"] = 2.33, ["Ride"] = 131.25, ["Fly|Ride"] = 65.63, ["Neon"] = 16.78, ["Neon|Fly"] = 62.3, ["Mega"] = 97.13, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 181.13}},
    ["rbxassetid://9474010501"] = {name = "Ribbon Seal", prices = {["default"] = 2.1, ["Ride"] = 23.36, ["Fly|Ride"] = 44.63, ["Neon"] = 3.65, ["Neon|Ride"] = 25.39, ["Neon|Fly|Ride"] = 59.01, ["Mega"] = 31.49, ["Mega|Fly"] = 426.89, ["Mega|Ride"] = 46.17, ["Mega|Fly|Ride"] = 226.42}},
    ["rbxassetid://6776872152"] = {name = "Red Squirrel", prices = {["default"] = 11.81, ["Fly"] = 26.25, ["Ride"] = 21.36, ["Fly|Ride"] = 54.44, ["Neon|Ride"] = 65.62, ["Neon|Fly|Ride"] = 93.49, ["Mega|Ride"] = 286, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://84140820920420"] = {name = "Siamese Cat", prices = {["default"] = 924, ["Fly"] = 1210.23, ["Ride"] = 971.25, ["Fly|Ride"] = 1050, ["Neon"] = 2700.07, ["Neon|Ride"] = 2362.5, ["Neon|Fly|Ride"] = 2557.06, ["Mega"] = 6393.69, ["Mega|Fly|Ride"] = 5217.18}},
    ["rbxassetid://3181727773"] = {name = "Bunny", prices = {["default"] = 2.1, ["Fly"] = 16.86, ["Ride"] = 17.1, ["Fly|Ride"] = 42.71, ["Neon"] = 3.93, ["Neon|Fly"] = 21, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 49.88, ["Mega"] = 34.61, ["Mega|Ride"] = 63.09, ["Mega|Fly|Ride"] = 103.69}},
    ["rbxassetid://17120012859"] = {name = "Praying Mantis", prices = {["default"] = 5.23, ["Ride"] = 28.84, ["Fly|Ride"] = 116.82, ["Neon|Fly"] = 307.99, ["Neon|Ride"] = 231, ["Neon|Fly|Ride"] = 426.89, ["Mega"] = 1850.57, ["Mega|Ride"] = 357}},
    ["rbxassetid://4440866528"] = {name = "Turkey", prices = {["default"] = 61.14, ["Fly"] = 93.92, ["Ride"] = 64.26, ["Fly|Ride"] = 143, ["Neon"] = 322.31, ["Neon|Ride"] = 307.99, ["Neon|Fly|Ride"] = 358.6, ["Mega"] = 2922.99, ["Mega|Fly|Ride"] = 1676.07}},
    ["rbxassetid://9287841987"] = {name = "Black Springer Spaniel", prices = {["default"] = 47.81, ["Fly"] = 100.32, ["Ride"] = 100.32, ["Fly|Ride"] = 213.46, ["Neon"] = 160.1, ["Neon|Ride"] = 213.94, ["Neon|Fly|Ride"] = 711.38, ["Mega"] = 717.18, ["Mega|Ride"] = 704.29, ["Mega|Fly|Ride"] = 699.61}},
    ["rbxassetid://87613898139280"] = {name = "Ranger Beaver", prices = {["default"] = 12.79, ["Ride"] = 25.59, ["Fly|Ride"] = 128.07, ["Neon"] = 45.94, ["Neon|Ride"] = 64.31, ["Neon|Fly|Ride"] = 77.31, ["Mega"] = 249.38, ["Mega|Ride"] = 223.13, ["Mega|Fly|Ride"] = 399.1}},
    ["rbxassetid://88389663444803"] = {name = "Mirai Moth", prices = {["default"] = 53.39, ["Ride"] = 91.35, ["Neon"] = 71.51, ["Neon|Ride"] = 354.14, ["Neon|Fly|Ride"] = 170.04, ["Mega"] = 228.35, ["Mega|Fly"] = 215.72, ["Mega|Ride"] = 338.63, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://128469688002747"] = {name = "Moonlight Moth", prices = {["default"] = 41.88, ["Ride"] = 541.03, ["Neon"] = 125.95, ["Neon|Ride"] = 356.46, ["Neon|Fly|Ride"] = 459.38, ["Mega"] = 609.4, ["Mega|Ride"] = 629.6, ["Mega|Fly|Ride"] = 659.54}},
    ["rbxassetid://13936753561"] = {name = "Dylan", prices = {["default"] = 11.95}},
    ["rbxassetid://10606175827"] = {name = "Koi Carp", prices = {["default"] = 5.24, ["Ride"] = 23.49, ["Fly|Ride"] = 64.98, ["Neon"] = 39.38, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 426.89, ["Mega"] = 208.13, ["Mega|Ride"] = 194.03, ["Mega|Fly|Ride"] = 236.02}},
    ["rbxassetid://84529929751558"] = {name = "Old King Coal", prices = {["default"] = 3.93, ["Neon"] = 47.02, ["Mega"] = 569.9}},
    ["rbxassetid://11706110842"] = {name = "Snowball Pet", prices = {["default"] = 36.74, ["Fly"] = 308.02, ["Ride"] = 39.35, ["Fly|Ride"] = 95.8, ["Neon"] = 150.84, ["Neon|Ride"] = 114.86, ["Neon|Fly|Ride"] = 183.75, ["Mega|Ride"] = 564.38, ["Mega|Fly|Ride"] = 557.81}},
    ["rbxassetid://6404812664"] = {name = "Ladybug", prices = {["default"] = 6.3, ["Fly"] = 20.77, ["Ride"] = 17.09, ["Fly|Ride"] = 26.25, ["Neon"] = 14.44, ["Neon|Fly"] = 50.12, ["Neon|Ride"] = 30.97, ["Neon|Fly|Ride"] = 46.16, ["Mega"] = 385.29, ["Mega|Ride"] = 169.57, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://95046891836017"] = {name = "Clover Cow", prices = {["default"] = 3.77, ["Fly"] = 213.44, ["Ride"] = 25.99, ["Fly|Ride"] = 77.31, ["Neon"] = 15.73, ["Neon|Ride"] = 38.48, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 118.13, ["Mega|Ride"] = 113.13, ["Mega|Fly|Ride"] = 200.71}},
    ["rbxassetid://123759251940984"] = {name = "Oakee Knight", prices = {["default"] = 2.1, ["Neon"] = 4.29, ["Neon|Ride"] = 42.71, ["Mega"] = 27.55}},
    ["rbxassetid://9287842106"] = {name = "Brown Springer Spaniel", prices = {["default"] = 45.93, ["Ride"] = 52.49, ["Fly|Ride"] = 123.37, ["Neon"] = 284.95, ["Neon|Ride"] = 168, ["Neon|Fly|Ride"] = 228.37, ["Mega"] = 498.41, ["Mega|Ride"] = 723.06, ["Mega|Fly|Ride"] = 711.76}},
    ["rbxassetid://83890934284839"] = {name = "Zeopod", prices = {["default"] = 2.1, ["Fly"] = 131.25, ["Ride"] = 24.94, ["Neon"] = 15.75, ["Neon|Fly"] = 145.69, ["Neon|Ride"] = 72.19, ["Mega"] = 69.22}},
    ["rbxassetid://107096792267421"] = {name = "General Sheepdog", prices = {["default"] = 5.58, ["Ride"] = 78.75, ["Neon"] = 43.84, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 298.83, ["Mega"] = 301.88, ["Mega|Ride"] = 459.37, ["Mega|Fly|Ride"] = 318.94}},
    ["rbxassetid://5721844511"] = {name = "Woolly Mammoth", prices = {["default"] = 2.1, ["Ride"] = 18.38, ["Fly|Ride"] = 61.88, ["Neon"] = 15.74, ["Neon|Ride"] = 31.16, ["Neon|Fly|Ride"] = 81.38, ["Mega|Ride"] = 170.75, ["Mega|Fly|Ride"] = 206.07}},
    ["rbxassetid://8143039445"] = {name = "Summer Walrus", prices = {["default"] = 7.88, ["Fly"] = 52.5, ["Ride"] = 23.61, ["Fly|Ride"] = 52.5, ["Neon"] = 78.73, ["Neon|Ride"] = 426.89, ["Neon|Fly|Ride"] = 260.71, ["Mega"] = 192.11, ["Mega|Ride"] = 192, ["Mega|Fly|Ride"] = 384.17}},
    ["rbxassetid://136696735147963"] = {name = "Chilling Spider", prices = {["default"] = 3.83, ["Neon"] = 23.63, ["Neon|Ride"] = 110.44, ["Mega"] = 105, ["Mega|Ride"] = 230.66}},
    ["rbxassetid://133768672320906"] = {name = "Catte", prices = {["default"] = 25.96, ["Ride"] = 67.25, ["Fly|Ride"] = 248.07, ["Neon"] = 147, ["Neon|Ride"] = 178.5, ["Mega"] = 569.9, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 794.07}},
    ["rbxassetid://12139319231"] = {name = "Feesh", prices = {["default"] = 23.63, ["Fly"] = 51.24, ["Ride"] = 32.82, ["Neon"] = 91.88, ["Neon|Ride"] = 185.71, ["Mega"] = 612.3, ["Mega|Ride"] = 656.25, ["Mega|Fly|Ride"] = 768.32}},
    ["rbxassetid://13685039170"] = {name = "Lobster", prices = {["default"] = 9.19, ["Ride"] = 65.62, ["Neon"] = 51.18, ["Mega"] = 569.9, ["Mega|Ride"] = 451.7, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://87668315398037"] = {name = "Mecha R4BBIT", prices = {["default"] = 31.14, ["Ride"] = 170.63, ["Fly|Ride"] = 39.38, ["Neon"] = 133.09, ["Neon|Ride"] = 853.78, ["Mega"] = 442.57, ["Mega|Ride"] = 533.55, ["Mega|Fly|Ride"] = 695.76}},
    ["rbxassetid://120262676323297"] = {name = "Kelp Hunter", prices = {["default"] = 3.93, ["Ride"] = 128.06, ["Neon"] = 11.59, ["Mega"] = 118.13, ["Mega|Ride"] = 340.19}},
    ["rbxassetid://12403864254"] = {name = "Gorilla", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 17.64, ["Fly|Ride"] = 39.37, ["Neon"] = 5.23, ["Neon|Fly"] = 37.17, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 137.82, ["Mega"] = 40.69, ["Mega|Ride"] = 72.43, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://124908510040897"] = {name = "Mistletroll", prices = {["default"] = 3.92, ["Ride"] = 27.57, ["Neon"] = 14.43, ["Neon|Ride"] = 45, ["Neon|Fly|Ride"] = 308.01, ["Mega"] = 97.13, ["Mega|Ride"] = 98.19, ["Mega|Fly|Ride"] = 213.44}},
    ["rbxassetid://11189235896"] = {name = "Persian Cat", prices = {["default"] = 2.1, ["Ride"] = 19.22, ["Fly|Ride"] = 69.57, ["Neon"] = 5.24, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 79, ["Mega"] = 45.92, ["Mega|Ride"] = 75.78, ["Mega|Fly|Ride"] = 143}},
    ["rbxassetid://14457148635"] = {name = "Magma Snail", prices = {["default"] = 2.63, ["Ride"] = 26.25, ["Fly|Ride"] = 118.13, ["Neon"] = 15.74, ["Neon|Ride"] = 42.71, ["Neon|Fly|Ride"] = 143.03, ["Mega"] = 242.82, ["Mega|Ride"] = 150.94, ["Mega|Fly|Ride"] = 299.84}},
    ["rbxassetid://11694853423"] = {name = "Shetland Pony White", prices = {["default"] = 3.89, ["Ride"] = 28.84, ["Fly|Ride"] = 533.61, ["Neon"] = 21.36, ["Neon|Ride"] = 78.73, ["Neon|Fly|Ride"] = 162.24, ["Mega"] = 461.42, ["Mega|Ride"] = 426.85, ["Mega|Fly|Ride"] = 379.91}},
    ["rbxassetid://4621220568"] = {name = "Rat", prices = {["default"] = 2.61, ["Ride"] = 21.29, ["Neon"] = 26.25, ["Neon|Fly"] = 57.75, ["Neon|Ride"] = 42.71, ["Neon|Fly|Ride"] = 78.58, ["Mega"] = 293.01, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 357.49}},
    ["rbxassetid://8938702150"] = {name = "Pine Marten", prices = {["default"] = 2.63, ["Fly"] = 33.71, ["Ride"] = 17.07, ["Fly|Ride"] = 80.93, ["Neon"] = 15.74, ["Neon|Ride"] = 70.46, ["Neon|Fly|Ride"] = 72.19, ["Mega"] = 131.25, ["Mega|Ride"] = 569.84, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://120359009390464"] = {name = "Turtle Doves", prices = {["default"] = 3.92, ["Ride"] = 55.89, ["Fly|Ride"] = 85.39, ["Neon"] = 9.19, ["Neon|Fly"] = 437.07, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 192.11, ["Mega"] = 117.8, ["Mega|Fly"] = 356.46, ["Mega|Ride"] = 129.94, ["Mega|Fly|Ride"] = 236.01}},
    ["rbxassetid://71032455578324"] = {name = "Chihuahua", prices = {["default"] = 5.54, ["Ride"] = 92.98, ["Fly|Ride"] = 525, ["Neon"] = 65.1, ["Neon|Ride"] = 111.57, ["Neon|Fly|Ride"] = 370.34, ["Mega"] = 325.54, ["Mega|Ride"] = 337.32, ["Mega|Fly|Ride"] = 533.55}},
    ["rbxassetid://11505487641"] = {name = "Ram", prices = {["default"] = 41.99, ["Ride"] = 95.82, ["Fly|Ride"] = 143, ["Neon"] = 208.69, ["Neon|Ride"] = 217.72, ["Neon|Fly|Ride"] = 305.82, ["Mega"] = 1057.63, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 989.21}},
    ["rbxassetid://117821626163847"] = {name = "Chanekeh", prices = {["default"] = 2.1, ["Ride"] = 42.68, ["Fly|Ride"] = 24.55, ["Neon"] = 2.1, ["Neon|Ride"] = 31.49, ["Mega"] = 19.69, ["Mega|Ride"] = 71.14, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://14266737982"] = {name = "Cassowary", prices = {["default"] = 19.69, ["Neon"] = 70.46, ["Mega"] = 504.67, ["Mega|Ride"] = 454.13, ["Mega|Fly|Ride"] = 1280.51}},
    ["rbxassetid://13693650831"] = {name = "Leopard Shark", prices = {["default"] = 48.56, ["Ride"] = 82.9, ["Fly|Ride"] = 270.56, ["Neon"] = 213.93, ["Neon|Fly"] = 1479.19, ["Neon|Ride"] = 251.47, ["Neon|Fly|Ride"] = 525, ["Mega|Ride"] = 1111.91, ["Mega|Fly|Ride"] = 1014.82}},
    ["rbxassetid://100909868233186"] = {name = "Kappakid", prices = {["default"] = 10.44, ["Fly"] = 190.32, ["Ride"] = 56.11, ["Fly|Ride"] = 89.25, ["Neon"] = 78.63, ["Neon|Ride"] = 184.99, ["Neon|Fly|Ride"] = 297.76, ["Mega"] = 199.59, ["Mega|Ride"] = 190.2, ["Mega|Fly|Ride"] = 320.14}},
    ["rbxassetid://127061844219486"] = {name = "Patchy Bear", prices = {["default"] = 2.1, ["Fly"] = 157.5, ["Ride"] = 20.77, ["Fly|Ride"] = 79, ["Neon"] = 2.63, ["Neon|Ride"] = 27.76, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 21, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 111.57}},
    ["rbxassetid://6998402749"] = {name = "Merhorse", prices = {["default"] = 2.1, ["Fly"] = 2768.59, ["Ride"] = 19.22, ["Fly|Ride"] = 45.94, ["Neon"] = 7.86, ["Neon|Fly"] = 71.52, ["Neon|Ride"] = 26.24, ["Neon|Fly|Ride"] = 85.3, ["Mega"] = 302.04, ["Mega|Fly"] = 208.13, ["Mega|Ride"] = 209.9, ["Mega|Fly|Ride"] = 183.74}},
    ["rbxassetid://3181727196"] = {name = "Beaver", prices = {["default"] = 2.1, ["Fly"] = 21.36, ["Ride"] = 17.07, ["Neon"] = 2.52, ["Neon|Fly"] = 92.3, ["Neon|Ride"] = 16.12, ["Neon|Fly|Ride"] = 49.88, ["Mega"] = 23.08, ["Mega|Ride"] = 69.57, ["Mega|Fly|Ride"] = 131.49}},
    ["rbxassetid://10377935981"] = {name = "Badger", prices = {["default"] = 2.1, ["Fly"] = 64.32, ["Ride"] = 24.94, ["Fly|Ride"] = 65.63, ["Neon"] = 3.56, ["Neon|Ride"] = 44.63, ["Neon|Fly|Ride"] = 92.3, ["Mega"] = 30.6, ["Mega|Fly"] = 168, ["Mega|Ride"] = 49.66, ["Mega|Fly|Ride"] = 135.19}},
    ["rbxassetid://118143096743818"] = {name = "Granny Wolf", prices = {["default"] = 2.1, ["Ride"] = 42.7, ["Neon"] = 2.1, ["Neon|Ride"] = 52.66, ["Mega"] = 17.07}},
    ["rbxassetid://18819382634"] = {name = "Singularity Beetle", prices = {["default"] = 6.55, ["Ride"] = 157.5, ["Fly|Ride"] = 362.86, ["Neon"] = 32.82, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 640.35, ["Mega"] = 293.01, ["Mega|Fly|Ride"] = 198.5}},
    ["rbxassetid://13664716167"] = {name = "Ostrich", prices = {["default"] = 7.23, ["Ride"] = 30.96, ["Fly|Ride"] = 155.72, ["Neon"] = 52.45, ["Neon|Ride"] = 106.74, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 345.85, ["Mega|Ride"] = 426.85, ["Mega|Fly|Ride"] = 361.75}},
    ["rbxassetid://3710822879"] = {name = "Penguin", prices = {["default"] = 6.13, ["Fly"] = 27.57, ["Ride"] = 23.18, ["Fly|Ride"] = 56.44, ["Neon"] = 60.38, ["Neon|Fly"] = 104.99, ["Neon|Ride"] = 44.19, ["Neon|Fly|Ride"] = 91.8, ["Mega"] = 512.28, ["Mega|Ride"] = 354.66, ["Mega|Fly|Ride"] = 362.24}},
    ["rbxassetid://12778628745"] = {name = "Chef Gorilla", prices = {["default"] = 77.44, ["Ride"] = 160.13, ["Fly|Ride"] = 196.87, ["Neon"] = 284.95, ["Neon|Ride"] = 888.57, ["Mega"] = 1909.69, ["Mega|Ride"] = 2027.47, ["Mega|Fly|Ride"] = 1600.64}},
    ["rbxassetid://138841259551372"] = {name = "Vermilion Butterfly", prices = {["default"] = 11.48, ["Ride"] = 65.63, ["Fly|Ride"] = 151.1, ["Neon"] = 138.44, ["Neon|Ride"] = 154.59, ["Mega"] = 498.41, ["Mega|Fly"] = 655.29, ["Mega|Ride"] = 566.35}},
    ["rbxassetid://3181727125"] = {name = "Snow Puma", prices = {["default"] = 2.1, ["Fly"] = 24.5, ["Ride"] = 14.44, ["Fly|Ride"] = 42.31, ["Neon"] = 2.1, ["Neon|Fly"] = 41.99, ["Neon|Ride"] = 28.76, ["Neon|Fly|Ride"] = 53.76, ["Mega"] = 36.29}},
    ["rbxassetid://3181728160"] = {name = "Shiba Inu", prices = {["default"] = 2.1, ["Fly"] = 14.44, ["Ride"] = 12.79, ["Fly|Ride"] = 40.69, ["Neon"] = 3.73, ["Neon|Fly"] = 23.36, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 42, ["Mega"] = 28.88, ["Mega|Ride"] = 41.91, ["Mega|Fly|Ride"] = 87.94}},
    ["rbxassetid://3261465893"] = {name = "Blue Dog", prices = {["default"] = 443.62, ["Ride"] = 393.74, ["Fly|Ride"] = 456.74, ["Neon|Ride"] = 1957.28, ["Neon|Fly|Ride"] = 1928.92, ["Mega|Fly|Ride"] = 6972.34}},
    ["rbxassetid://15504846154"] = {name = "Eggnog Hare", prices = {["default"] = 4.29, ["Ride"] = 78.75, ["Fly|Ride"] = 262.5, ["Neon"] = 32.8, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 170.63, ["Mega"] = 284.95, ["Mega|Ride"] = 302.01, ["Mega|Fly|Ride"] = 426.88}},
    ["rbxassetid://4708551244"] = {name = "Dingo", prices = {["default"] = 2.1, ["Fly"] = 15.94, ["Ride"] = 15.94, ["Fly|Ride"] = 52.5, ["Neon"] = 5.23, ["Neon|Fly"] = 143.03, ["Neon|Ride"] = 17.1, ["Neon|Fly|Ride"] = 142.22, ["Mega"] = 40.3, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 154.54}},
    ["rbxassetid://140434791311540"] = {name = "French Bulldog", prices = {["default"] = 69.57, ["Ride"] = 109.8, ["Fly|Ride"] = 533.61, ["Neon"] = 216.57, ["Neon|Ride"] = 229.69, ["Neon|Fly|Ride"] = 362.03, ["Mega"] = 783.35, ["Mega|Ride"] = 749.32, ["Mega|Fly|Ride"] = 840}},
    ["rbxassetid://5067924710"] = {name = "Monkey", prices = {["default"] = 2.1, ["Ride"] = 17.26, ["Fly|Ride"] = 45.94, ["Neon"] = 10.49, ["Neon|Fly"] = 66.26, ["Neon|Ride"] = 24.2, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 94.5, ["Mega|Ride"] = 115.03, ["Mega|Fly|Ride"] = 196.69}},
    ["rbxassetid://73677246948616"] = {name = "Black Tiger", prices = {["default"] = 2.1, ["Fly|Ride"] = 154.59, ["Neon"] = 2.63, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 154.75, ["Mega"] = 17.05, ["Mega|Ride"] = 66.91, ["Mega|Fly|Ride"] = 187.69}},
    ["rbxassetid://17662893972"] = {name = "Pretty Pony", prices = {["default"] = 45.94, ["Ride"] = 74.82, ["Fly|Ride"] = 128.07, ["Neon"] = 200.91, ["Neon|Ride"] = 252.35, ["Neon|Fly|Ride"] = 519.75, ["Mega"] = 763.08, ["Mega|Ride"] = 762.98, ["Mega|Fly|Ride"] = 702.19}},
    ["rbxassetid://16722908853"] = {name = "Dotted Eggy", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 26.25, ["Neon"] = 5.24, ["Neon|Ride"] = 143.03, ["Mega"] = 48.38, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 261.18}},
    ["rbxassetid://3409443896"] = {name = "Wild Boar", prices = {["default"] = 31.46, ["Ride"] = 57.26, ["Fly|Ride"] = 100.33, ["Neon"] = 354.14, ["Neon|Ride"] = 213.46, ["Mega|Ride"] = 1707.36, ["Mega|Fly|Ride"] = 959.32}},
    ["rbxassetid://12432807176"] = {name = "Possum", prices = {["default"] = 3.92, ["Ride"] = 51.19, ["Neon"] = 32.18, ["Neon|Ride"] = 47.25, ["Mega"] = 194.72, ["Mega|Ride"] = 168.66, ["Mega|Fly|Ride"] = 320.14}},
    ["rbxassetid://94550121082603"] = {name = "Lionfish", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Neon"] = 11.82, ["Neon|Ride"] = 127.01, ["Neon|Fly|Ride"] = 406.88, ["Mega"] = 98.44, ["Mega|Ride"] = 210, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://15096097714"] = {name = "Evil Rock", prices = {["default"] = 21, ["Ride"] = 39.38, ["Fly|Ride"] = 284.93, ["Neon"] = 183.42, ["Mega"] = 393.75, ["Mega|Ride"] = 2598.75, ["Mega|Fly|Ride"] = 669.08}},
    ["rbxassetid://117664495619345"] = {name = "Fire Foal", prices = {["default"] = 2.1, ["Fly"] = 106.73, ["Ride"] = 26.54, ["Fly|Ride"] = 239.38, ["Neon"] = 3.94, ["Neon|Ride"] = 31.5, ["Neon|Fly|Ride"] = 168, ["Mega"] = 40.48, ["Mega|Ride"] = 91.87, ["Mega|Fly|Ride"] = 128.06}},
    ["rbxassetid://8938701683"] = {name = "Red Cardinal", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 23.63, ["Fly|Ride"] = 38.99, ["Neon"] = 13.13, ["Neon|Ride"] = 28.84, ["Mega"] = 304.54}},
    ["rbxassetid://12489700965"] = {name = "Tarsier", prices = {["default"] = 8.54, ["Ride"] = 27.76, ["Fly|Ride"] = 153.57, ["Neon"] = 32.82, ["Neon|Ride"] = 65.61, ["Neon|Fly|Ride"] = 143.01, ["Mega"] = 280.02, ["Mega|Ride"] = 261.19, ["Mega|Fly|Ride"] = 400.46}},
    ["rbxassetid://11765322595"] = {name = "Gingerbread Reindeer", prices = {["default"] = 6.56, ["Ride"] = 26.25, ["Fly|Ride"] = 99.75, ["Neon"] = 56.05, ["Neon|Fly"] = 86.63, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 131.24, ["Mega"] = 321.57, ["Mega|Ride"] = 362.83, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://16382424275"] = {name = "Nautilus", prices = {["default"] = 21.36, ["Fly"] = 77.31, ["Ride"] = 32.82, ["Fly|Ride"] = 55.12, ["Neon"] = 103.69, ["Neon|Ride"] = 102.46, ["Neon|Fly|Ride"] = 108.94, ["Mega"] = 422.63, ["Mega|Ride"] = 426.85, ["Mega|Fly|Ride"] = 634.93}},
    ["rbxassetid://93997399823425"] = {name = "Chocolate Dutch Guinea Pig", prices = {["default"] = 61.68, ["Ride"] = 98.43, ["Fly|Ride"] = 157.97, ["Neon"] = 270.88, ["Neon|Ride"] = 288.74, ["Neon|Fly|Ride"] = 484.53, ["Mega"] = 1023.75, ["Mega|Ride"] = 1016.92, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://75866760046580"] = {name = "Skelebat", prices = {["default"] = 3.26, ["Ride"] = 49.1, ["Fly|Ride"] = 262.5, ["Neon"] = 9.19, ["Neon|Fly"] = 57.64, ["Neon|Ride"] = 64.04, ["Neon|Fly|Ride"] = 319.38, ["Mega"] = 65.63, ["Mega|Ride"] = 110.44, ["Mega|Fly|Ride"] = 272.34}},
    ["rbxassetid://111661922676557"] = {name = "Momma Moose", prices = {["default"] = 6.45, ["Ride"] = 23.98, ["Fly|Ride"] = 65.63, ["Neon"] = 39.38, ["Neon|Ride"] = 80.06, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 155.66, ["Mega|Fly"] = 284.95, ["Mega|Fly|Ride"] = 229.69}},
    ["rbxassetid://17059860310"] = {name = "Elasmosaurus", prices = {["default"] = 9.11, ["Fly"] = 71.5, ["Ride"] = 54.23, ["Fly|Ride"] = 1423.68, ["Neon"] = 36.75, ["Neon|Ride"] = 67.18, ["Neon|Fly|Ride"] = 640.35, ["Mega|Ride"] = 399.1, ["Mega|Fly|Ride"] = 373.49}},
    ["rbxassetid://10306934599"] = {name = "Camel", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 15.28, ["Fly|Ride"] = 100.32, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 15.99, ["Neon|Fly|Ride"] = 41.22, ["Mega"] = 10.44, ["Mega|Ride"] = 60.84, ["Mega|Fly|Ride"] = 91.33}},
    ["rbxassetid://13104107016"] = {name = "Puffer Fish", prices = {["default"] = 55.11, ["Ride"] = 39.37, ["Neon"] = 223.13, ["Neon|Fly"] = 2419.38, ["Neon|Ride"] = 249.38, ["Neon|Fly|Ride"] = 510.15, ["Mega"] = 921.02, ["Mega|Ride"] = 708.75, ["Mega|Fly|Ride"] = 935.68}},
    ["rbxassetid://17183022910"] = {name = "Mole", prices = {["default"] = 2.1, ["Fly|Ride"] = 72.19, ["Neon"] = 3.92, ["Neon|Ride"] = 185.71, ["Mega"] = 45.94, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://5721844051"] = {name = "Stegosaurus", prices = {["default"] = 2.63, ["Fly"] = 28.49, ["Ride"] = 17.09, ["Fly|Ride"] = 64.04, ["Neon"] = 10.49, ["Neon|Ride"] = 62.13, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 134.37, ["Mega|Ride"] = 412.97, ["Mega|Fly|Ride"] = 410.17}},
    ["rbxassetid://114921997566126"] = {name = "S'mores Raccoon", prices = {["default"] = 70.88, ["Ride"] = 118.11, ["Neon"] = 223.13, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 484.49, ["Mega"] = 1077.39, ["Mega|Ride"] = 903, ["Mega|Fly|Ride"] = 1275.18}},
    ["rbxassetid://93038040448121"] = {name = "Nurse Shark", prices = {["default"] = 2.1, ["Ride"] = 36.74, ["Neon"] = 3.93, ["Neon|Ride"] = 1417.21, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 48.38, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 143, ["Mega|Fly|Ride"] = 236.88}},
    ["rbxassetid://13936750528"] = {name = "River", prices = {["default"] = 23.49}},
    ["rbxassetid://103142927308458"] = {name = "Black-Footed Ferret", prices = {["default"] = 2.1, ["Fly"] = 45, ["Ride"] = 47.6, ["Fly|Ride"] = 262.47, ["Neon"] = 5.24, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 28.65, ["Mega|Ride"] = 105.14, ["Mega|Fly|Ride"] = 254.24}},
    ["rbxassetid://3199974219"] = {name = "Pet Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13803784751"] = {name = "Happy Clam", prices = {["default"] = 115.5, ["Ride"] = 144.38, ["Fly|Ride"] = 289.53, ["Neon"] = 769.57, ["Neon|Ride"] = 786.19, ["Neon|Fly|Ride"] = 723.14, ["Mega|Ride"] = 2922.15, ["Mega|Fly|Ride"] = 2296.88}},
    ["rbxassetid://13665210525"] = {name = "Warthog", prices = {["default"] = 3.93, ["Ride"] = 196.88, ["Neon"] = 18.36, ["Neon|Ride"] = 61.64, ["Mega"] = 157.97, ["Mega|Ride"] = 183.54}},
    ["rbxassetid://18515939072"] = {name = "Black Marlin", prices = {["default"] = 2.1, ["Ride"] = 23.08, ["Neon"] = 6.41, ["Neon|Ride"] = 23.41, ["Neon|Fly|Ride"] = 89.66, ["Mega"] = 32.82, ["Mega|Ride"] = 92.86, ["Mega|Fly|Ride"] = 211.3}},
    ["rbxassetid://16075008092"] = {name = "Fanghorn Tortoise", prices = {["default"] = 3.94, ["Ride"] = 26.25, ["Neon"] = 36.75, ["Neon|Ride"] = 54.45, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 319.12, ["Mega|Ride"] = 320.14, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://8566684181"] = {name = "Giant Black Scarab", prices = {["default"] = 10.5, ["Fly"] = 75.77, ["Ride"] = 21.36, ["Neon"] = 34.61, ["Neon|Ride"] = 91.8, ["Neon|Fly|Ride"] = 437.07, ["Mega"] = 391.79, ["Mega|Ride"] = 384.17, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://118691035196137"] = {name = "Shiver Wolf", prices = {["default"] = 21, ["Ride"] = 46.15, ["Fly|Ride"] = 77.44, ["Neon"] = 143.03, ["Neon|Ride"] = 213.94, ["Neon|Fly|Ride"] = 283.5, ["Mega"] = 461.42, ["Mega|Ride"] = 419.99, ["Mega|Fly|Ride"] = 456.72}},
    ["rbxassetid://3743735223"] = {name = "Brown Bear", prices = {["default"] = 124.67, ["Fly"] = 200.01, ["Ride"] = 155.7, ["Fly|Ride"] = 203.44, ["Neon"] = 630, ["Neon|Ride"] = 432.7, ["Neon|Fly|Ride"] = 623.44, ["Mega|Fly|Ride"] = 1916.25}},
    ["rbxassetid://3934251801"] = {name = "Sloth", prices = {["default"] = 3.93, ["Fly"] = 19.69, ["Ride"] = 18.47, ["Fly|Ride"] = 39.38, ["Neon"] = 28.88, ["Neon|Fly"] = 98.44, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 86.63, ["Mega"] = 298.83, ["Mega|Ride"] = 298.79, ["Mega|Fly|Ride"] = 371.52}},
    ["rbxassetid://12139338880"] = {name = "Frogspawn", prices = {["default"] = 2.63, ["Ride"] = 57.64, ["Neon"] = 13.12, ["Neon|Ride"] = 41.53, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 284.95, ["Mega|Ride"] = 157.33, ["Mega|Fly|Ride"] = 461}},
    ["rbxassetid://8070926551"] = {name = "Snow Leopard", prices = {["default"] = 9.19, ["Fly"] = 218.02, ["Ride"] = 108.42, ["Fly|Ride"] = 213.46, ["Neon"] = 73.84, ["Neon|Ride"] = 92.3, ["Neon|Fly|Ride"] = 213.46, ["Mega"] = 420, ["Mega|Ride"] = 406.88, ["Mega|Fly|Ride"] = 336}},
    ["rbxassetid://76712147705770"] = {name = "Tuxedo Cat", prices = {["default"] = 44.63, ["Ride"] = 42.71, ["Fly|Ride"] = 86.63, ["Neon"] = 157.49, ["Neon|Fly"] = 426.89, ["Neon|Ride"] = 134.67, ["Neon|Fly|Ride"] = 249.38, ["Mega|Ride"] = 735, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://15685468962"] = {name = "Tasmanian Devil", prices = {["default"] = 6.57, ["Ride"] = 209.99, ["Neon"] = 131.25, ["Neon|Ride"] = 157.97, ["Mega"] = 341.25, ["Mega|Ride"] = 523.95, ["Mega|Fly|Ride"] = 613.6}},
    ["rbxassetid://123288277753363"] = {name = "Tri-horned Treehopper", prices = {["default"] = 284.95, ["Ride"] = 320.14, ["Fly|Ride"] = 328.13, ["Neon"] = 1311.19, ["Neon|Ride"] = 1050, ["Neon|Fly|Ride"] = 1366.04, ["Mega"] = 5407.58}},
    ["rbxassetid://6060987821"] = {name = "Yeti", prices = {["default"] = 26.59, ["Fly"] = 143, ["Ride"] = 19.69, ["Fly|Ride"] = 62.95, ["Neon"] = 190.97, ["Neon|Ride"] = 161.16, ["Neon|Fly|Ride"] = 160.1, ["Mega"] = 1019.82, ["Mega|Ride"] = 740.57, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://9549841158"] = {name = "Zebra", prices = {["default"] = 2.1, ["Fly"] = 28.75, ["Ride"] = 16.02, ["Fly|Ride"] = 39.37, ["Neon"] = 2.1, ["Neon|Fly"] = 51.19, ["Neon|Ride"] = 16.02, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 14.42, ["Mega|Ride"] = 34.16, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://13883282884"] = {name = "Hermit Crab", prices = {["default"] = 2.63, ["Ride"] = 52.41, ["Neon"] = 14.79, ["Neon|Fly|Ride"] = 199.59, ["Mega"] = 308.01, ["Mega|Ride"] = 166.69, ["Mega|Fly|Ride"] = 271.06}},
    ["rbxassetid://92626539723202"] = {name = "Sea Angel", prices = {["default"] = 2.63, ["Ride"] = 32.82, ["Fly|Ride"] = 100.09, ["Neon"] = 12.59, ["Neon|Ride"] = 61.92, ["Neon|Fly|Ride"] = 121.68, ["Mega"] = 116.8, ["Mega|Fly"] = 569.9, ["Mega|Ride"] = 240.11, ["Mega|Fly|Ride"] = 290.36}},
    ["rbxassetid://15848329383"] = {name = "Jellyfish", prices = {["default"] = 415.69, ["Fly"] = 576.68, ["Ride"] = 413.44, ["Fly|Ride"] = 461.41, ["Neon"] = 2134.43, ["Neon|Ride"] = 1443.75, ["Neon|Fly|Ride"] = 1522.5, ["Mega|Ride"] = 6402.52, ["Mega|Fly|Ride"] = 5034.75}},
    ["rbxassetid://5721843846"] = {name = "Sabertooth", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 18.36, ["Fly|Ride"] = 64.04, ["Neon"] = 15.94, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 81.38, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 213.44}},
    ["rbxassetid://9475753090"] = {name = "Albatross", prices = {["default"] = 3.81, ["Fly"] = 21.21, ["Ride"] = 21, ["Fly|Ride"] = 57.75, ["Neon"] = 28.84, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 294.57, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 853.69}},
    ["rbxassetid://96894173636082"] = {name = "Clementine Owl", prices = {["default"] = 3.92, ["Fly"] = 71.51, ["Ride"] = 30.19, ["Fly|Ride"] = 71.51, ["Neon"] = 15.59, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 93.93, ["Mega"] = 113.96, ["Mega|Fly"] = 164.36, ["Mega|Ride"] = 184.53, ["Mega|Fly|Ride"] = 213.44}},
    ["rbxassetid://10318105683"] = {name = "Orange Butterfly", prices = {["default"] = 38.06, ["Fly"] = 94.5, ["Ride"] = 52.5, ["Fly|Ride"] = 85.39, ["Neon"] = 140.76, ["Mega"] = 640.35, ["Mega|Ride"] = 583.71, ["Mega|Fly|Ride"] = 603.75}},
    ["rbxassetid://15937689999"] = {name = "Rattlesnake", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 28.04, ["Fly|Ride"] = 100.32, ["Neon"] = 10.48, ["Neon|Fly|Ride"] = 210, ["Mega"] = 89.66, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 170.75, ["Mega|Fly|Ride"] = 849.85}},
    ["rbxassetid://10971808447"] = {name = "Evil Basilisk", prices = {["default"] = 5.24, ["Fly"] = 52.5, ["Ride"] = 23.63, ["Fly|Ride"] = 55.13, ["Neon"] = 121.04, ["Neon|Ride"] = 157.5, ["Mega"] = 711.38, ["Mega|Fly"] = 785.49, ["Mega|Ride"] = 572.25, ["Mega|Fly|Ride"] = 780.94}},
    ["rbxassetid://99104623628550"] = {name = "Snorgle", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 19.69, ["Fly|Ride"] = 284.95, ["Neon"] = 3.91, ["Neon|Ride"] = 51.14, ["Neon|Fly|Ride"] = 99.75, ["Mega"] = 26.24, ["Mega|Ride"] = 69.57, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://136705425555561"] = {name = "Emperor Shrimp", prices = {["default"] = 4.25, ["Ride"] = 1320, ["Neon"] = 71.6, ["Neon|Fly|Ride"] = 184.57, ["Mega"] = 249.75}},
    ["rbxassetid://14398819258"] = {name = "Longhorn Cow", prices = {["default"] = 6.57, ["Ride"] = 28.76, ["Neon"] = 30.19, ["Neon|Ride"] = 151.12, ["Mega"] = 223.13, ["Mega|Ride"] = 284.93, ["Mega|Fly|Ride"] = 567.71}},
    ["rbxassetid://4708551284"] = {name = "Koala", prices = {["default"] = 7.86, ["Fly"] = 65.63, ["Ride"] = 26.25, ["Fly|Ride"] = 55.2, ["Neon"] = 71.35, ["Neon|Fly"] = 71.52, ["Neon|Ride"] = 61.69, ["Neon|Fly|Ride"] = 112.88, ["Mega"] = 615.99, ["Mega|Ride"] = 311.05, ["Mega|Fly|Ride"] = 319.02}},
    ["rbxassetid://4115249264"] = {name = "Zombie Buffalo", prices = {["default"] = 177.19, ["Fly"] = 498.75, ["Ride"] = 137.82, ["Fly|Ride"] = 249.38, ["Neon"] = 706.13, ["Neon|Ride"] = 851.68, ["Neon|Fly|Ride"] = 788.9, ["Mega|Fly|Ride"] = 4799.76}},
    ["rbxassetid://8939633862"] = {name = "Salamander", prices = {["default"] = 2.1, ["Ride"] = 17.09, ["Fly|Ride"] = 56.95, ["Neon"] = 36.18, ["Neon|Ride"] = 36.29, ["Neon|Fly|Ride"] = 130.6, ["Mega"] = 177.65, ["Mega|Ride"] = 284.95, ["Mega|Fly|Ride"] = 304.45}},
    ["rbxassetid://7734902431"] = {name = "Halloween White Mummy Cat", prices = {["default"] = 2.63, ["Fly"] = 71.52, ["Ride"] = 26.25, ["Fly|Ride"] = 284.95, ["Neon"] = 10.5, ["Neon|Ride"] = 273.21, ["Neon|Fly|Ride"] = 142.8, ["Mega"] = 143.03, ["Mega|Ride"] = 254.86, ["Mega|Fly|Ride"] = 385.18}},
    ["rbxassetid://115869632070663"] = {name = "Snowball Pug", prices = {["default"] = 31.46, ["Ride"] = 105, ["Fly|Ride"] = 196.88, ["Neon"] = 91.6, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 262.49, ["Mega"] = 307.13, ["Mega|Ride"] = 343.88, ["Mega|Fly|Ride"] = 434.33}},
    ["rbxassetid://8077189379"] = {name = "Husky", prices = {["default"] = 42, ["Fly"] = 393.75, ["Ride"] = 85.39, ["Fly|Ride"] = 123.78, ["Neon"] = 362.86, ["Neon|Ride"] = 219.18, ["Neon|Fly|Ride"] = 325.26, ["Mega|Ride"] = 1050, ["Mega|Fly|Ride"] = 1083.83}},
    ["rbxassetid://98003529163435"] = {name = "Maine Coon", prices = {["default"] = 7.87, ["Ride"] = 60.35, ["Fly|Ride"] = 100, ["Neon"] = 36.28, ["Neon|Ride"] = 95.82, ["Neon|Fly|Ride"] = 367.5, ["Mega"] = 143.03, ["Mega|Fly"] = 474.92, ["Mega|Ride"] = 210, ["Mega|Fly|Ride"] = 320.14}},
    ["rbxassetid://12488273089"] = {name = "Yellow-lipped Sea Krait", prices = {["default"] = 2.63, ["Ride"] = 16.02, ["Fly|Ride"] = 59.07, ["Neon"] = 6.57, ["Neon|Ride"] = 33.5, ["Mega|Fly|Ride"] = 252}},
    ["rbxassetid://96760582519875"] = {name = "Cozy Mistletroll", prices = {["default"] = 5.25, ["Ride"] = 36.75, ["Fly|Ride"] = 426.89, ["Neon"] = 21.36, ["Neon|Ride"] = 76.49, ["Neon|Fly|Ride"] = 136.49, ["Mega"] = 110.15, ["Mega|Fly"] = 284.95, ["Mega|Ride"] = 284.93, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://85229142142232"] = {name = "Bunny Swirl", prices = {["default"] = 62.93, ["Ride"] = 87.47, ["Fly|Ride"] = 183.75, ["Neon"] = 165.38, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 334.57, ["Mega"] = 471.19, ["Mega|Ride"] = 451.07, ["Mega|Fly|Ride"] = 535.5}},
    ["rbxassetid://121192022038625"] = {name = "Stygian Owl", prices = {["default"] = 3.84, ["Neon"] = 6.5, ["Neon|Fly"] = 66.94, ["Neon|Ride"] = 91.87, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 51.18, ["Mega|Ride"] = 118.01, ["Mega|Fly|Ride"] = 271.06}},
    ["rbxassetid://83732262844708"] = {name = "Pain au Chat", prices = {["default"] = 3.93, ["Ride"] = 211.95, ["Neon"] = 42, ["Neon|Ride"] = 711.84, ["Neon|Fly|Ride"] = 426.89, ["Mega"] = 206.07, ["Mega|Ride"] = 313.49, ["Mega|Fly|Ride"] = 369.23}},
    ["rbxassetid://12792506715"] = {name = "Goose", prices = {["default"] = 1181.25, ["Fly"] = 1850.57, ["Ride"] = 1437.19, ["Fly|Ride"] = 1443.75, ["Neon|Ride"] = 4267.98, ["Neon|Fly|Ride"] = 3937.5, ["Mega|Ride"] = 12663.1, ["Mega|Fly|Ride"] = 11382.59}},
    ["rbxassetid://12779257292"] = {name = "Pudding Cat", prices = {["default"] = 11.78, ["Ride"] = 26.25, ["Fly|Ride"] = 115.5, ["Neon"] = 65.63, ["Neon|Ride"] = 157.97, ["Neon|Fly|Ride"] = 213.46, ["Mega"] = 268.95, ["Mega|Ride"] = 294, ["Mega|Fly|Ride"] = 339.94}},
    ["rbxassetid://83376259738301"] = {name = "Mrs. Whiskerpips", prices = {["default"] = 2.1, ["Ride"] = 27.75, ["Fly|Ride"] = 93.93, ["Neon"] = 10.49, ["Neon|Fly"] = 42.71, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 79.33, ["Mega|Ride"] = 87.94, ["Mega|Fly|Ride"] = 153.41}},
    ["rbxassetid://110894046614323"] = {name = "Partridge", prices = {["default"] = 10.5, ["Ride"] = 70.82, ["Neon"] = 42.71, ["Mega"] = 422.63, ["Mega|Ride"] = 385.88, ["Mega|Fly|Ride"] = 362.83}},
    ["rbxassetid://114034119324343"] = {name = "Muskrat", prices = {["default"] = 2.1, ["Ride"] = 23.59, ["Fly|Ride"] = 78.75, ["Neon"] = 2.1, ["Neon|Ride"] = 20.29, ["Mega"] = 15.47, ["Mega|Ride"] = 62.99, ["Mega|Fly|Ride"] = 103.69}},
    ["rbxassetid://15547904644"] = {name = "Harp Seal", prices = {["default"] = 73.5, ["Ride"] = 114.19, ["Fly|Ride"] = 315.68, ["Neon"] = 305.82, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 511.88, ["Mega"] = 1049.97, ["Mega|Ride"] = 955.5, ["Mega|Fly|Ride"] = 984.38}},
    ["rbxassetid://14978702254"] = {name = "Scarecrow Cat", prices = {["default"] = 3.94, ["Fly"] = 28.84, ["Ride"] = 31.15, ["Fly|Ride"] = 131.25, ["Neon"] = 23.42, ["Neon|Ride"] = 84, ["Mega"] = 143.03, ["Mega|Ride"] = 220.82, ["Mega|Fly|Ride"] = 224.1}},
    ["rbxassetid://95871612352029"] = {name = "Cold Cube", prices = {["default"] = 2.63, ["Ride"] = 28.84, ["Neon"] = 9.19, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 114.63, ["Mega|Ride"] = 140.87, ["Mega|Fly|Ride"] = 415.42}},
    ["rbxassetid://114456035353449"] = {name = "Bauble Buddies", prices = {["default"] = 27.55, ["Fly"] = 78.75, ["Ride"] = 26.25, ["Fly|Ride"] = 258.28, ["Neon"] = 78.75, ["Neon|Ride"] = 128.07, ["Neon|Fly|Ride"] = 215.3, ["Mega"] = 308.7, ["Mega|Ride"] = 307.91, ["Mega|Fly|Ride"] = 392.44}},
    ["rbxassetid://15383967605"] = {name = "Gingerbread Mouse", prices = {["default"] = 4.86, ["Fly"] = 170.63, ["Ride"] = 20.77, ["Fly|Ride"] = 71.51, ["Neon"] = 35.44, ["Neon|Ride"] = 98.2, ["Neon|Fly|Ride"] = 170.78, ["Mega"] = 189.97, ["Mega|Ride"] = 150.94, ["Mega|Fly|Ride"] = 405.51}},
    ["rbxassetid://11767069383"] = {name = "Woolly Rhino", prices = {["default"] = 26.25, ["Ride"] = 154.55, ["Neon"] = 399.15, ["Neon|Ride"] = 853.78, ["Neon|Fly|Ride"] = 889.23, ["Mega"] = 1312.5, ["Mega|Ride"] = 1019.08, ["Mega|Fly|Ride"] = 1383.83}},
    ["rbxassetid://95133623103638"] = {name = "Samoyed", prices = {["default"] = 3.89, ["Ride"] = 68.25, ["Neon"] = 13.11, ["Neon|Ride"] = 83.22, ["Neon|Fly|Ride"] = 138.75, ["Mega"] = 112.81, ["Mega|Ride"] = 106.76, ["Mega|Fly|Ride"] = 216.85}},
    ["rbxassetid://8071236757"] = {name = "St Bernard", prices = {["default"] = 4.2, ["Fly"] = 65.63, ["Ride"] = 19.69, ["Fly|Ride"] = 49.08, ["Neon"] = 66.61, ["Neon|Ride"] = 57.64, ["Neon|Fly|Ride"] = 113.14, ["Mega"] = 347.82, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 455.52}},
    ["rbxassetid://14276930615"] = {name = "Alley Cat", prices = {["default"] = 118.13, ["Ride"] = 150.81, ["Fly|Ride"] = 284.95, ["Neon"] = 540.32, ["Neon|Ride"] = 451.5, ["Neon|Fly|Ride"] = 564.38, ["Mega|Ride"] = 1993.32, ["Mega|Fly|Ride"] = 2005.06}},
    ["rbxassetid://6498256417"] = {name = "Dolphin", prices = {["default"] = 3.93, ["Ride"] = 16.02, ["Fly|Ride"] = 39.37, ["Neon"] = 12.34, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 106.74, ["Mega|Ride"] = 100.34, ["Mega|Fly|Ride"] = 177.66}},
    ["rbxassetid://7734900468"] = {name = "Halloween White Skeleton Dog", prices = {["default"] = 2.61, ["Fly"] = 52.59, ["Ride"] = 21.88, ["Fly|Ride"] = 57.75, ["Neon"] = 23.61, ["Neon|Ride"] = 31.39, ["Neon|Fly|Ride"] = 105, ["Mega"] = 415.11, ["Mega|Ride"] = 212.19, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://9982202041"] = {name = "Poodle", prices = {["default"] = 2.1, ["Fly"] = 18.36, ["Ride"] = 15.75, ["Fly|Ride"] = 52.5, ["Neon"] = 2.1, ["Neon|Fly"] = 22.97, ["Neon|Ride"] = 14.43, ["Neon|Fly|Ride"] = 42.52, ["Mega"] = 10.44, ["Mega|Fly"] = 85.39, ["Mega|Ride"] = 28.84, ["Mega|Fly|Ride"] = 76.01}},
    ["rbxassetid://73671766703168"] = {name = "Pilot Gull", prices = {["default"] = 2.1, ["Fly"] = 38.57, ["Ride"] = 21.31, ["Neon"] = 3.29, ["Neon|Ride"] = 42.71, ["Neon|Fly|Ride"] = 77.31, ["Mega"] = 13.11, ["Mega|Fly"] = 85.32, ["Mega|Ride"] = 55.51, ["Mega|Fly|Ride"] = 143}},
    ["rbxassetid://14146127209"] = {name = "Indian Leopard", prices = {["default"] = 2.63, ["Fly"] = 133.84, ["Ride"] = 38.43, ["Neon"] = 11.81, ["Neon|Ride"] = 64.32, ["Mega"] = 147, ["Mega|Ride"] = 207.03, ["Mega|Fly|Ride"] = 426.85}},
    ["rbxassetid://113558592714438"] = {name = "Seabed Creeper", prices = {["default"] = 98.44, ["Ride"] = 143, ["Neon"] = 170.78, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 630, ["Mega"] = 461.26, ["Mega|Ride"] = 569.84, ["Mega|Fly|Ride"] = 591.18}},
    ["rbxassetid://4281674713"] = {name = "Bee", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 14.43, ["Fly|Ride"] = 35.44, ["Neon"] = 13.11, ["Neon|Fly"] = 36.22, ["Neon|Ride"] = 28.84, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 114.2, ["Mega|Fly"] = 213.46, ["Mega|Ride"] = 113.96, ["Mega|Fly|Ride"] = 149.15}},
    ["rbxassetid://5862774392"] = {name = "Bat", prices = {["default"] = 2.1, ["Fly"] = 27.57, ["Ride"] = 27.57, ["Fly|Ride"] = 58.47, ["Neon"] = 10.48, ["Neon|Fly"] = 39.16, ["Neon|Ride"] = 23.72, ["Neon|Fly|Ride"] = 59.01, ["Mega"] = 108.94, ["Mega|Fly"] = 185.71, ["Mega|Ride"] = 104.95, ["Mega|Fly|Ride"] = 172.41}},
    ["rbxassetid://18223359092"] = {name = "Birthday Butterfly 2024", prices = {["default"] = 4.97, ["Fly"] = 129.94, ["Ride"] = 26.25, ["Fly|Ride"] = 115.71, ["Neon"] = 7.87, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 132.35, ["Mega"] = 93.85, ["Mega|Fly"] = 213.46, ["Mega|Ride"] = 98.46, ["Mega|Fly|Ride"] = 184.53}},
    ["rbxassetid://17822765706"] = {name = "Pink Betta Fish", prices = {["default"] = 6.45, ["Fly"] = 65.63, ["Ride"] = 27.71, ["Fly|Ride"] = 85.32, ["Neon"] = 31.5, ["Neon|Ride"] = 92.09, ["Neon|Fly|Ride"] = 184.57, ["Mega"] = 221.49, ["Mega|Fly"] = 461.42, ["Mega|Ride"] = 284.93, ["Mega|Fly|Ride"] = 328.68}},
    ["rbxassetid://14146174264"] = {name = "Rock Pigeon", prices = {["default"] = 5.25, ["Neon"] = 36.29, ["Neon|Ride"] = 250.81, ["Mega"] = 228.4, ["Mega|Ride"] = 313.38, ["Mega|Fly|Ride"] = 615.81}},
    ["rbxassetid://11758575946"] = {name = "Water Moon Bear", prices = {["default"] = 2.1, ["Fly"] = 50.17, ["Ride"] = 18.15, ["Fly|Ride"] = 61.58, ["Neon"] = 10.49, ["Neon|Fly"] = 196.65, ["Neon|Ride"] = 56.44, ["Neon|Fly|Ride"] = 138.44, ["Mega"] = 212.36, ["Mega|Ride"] = 408.19, ["Mega|Fly|Ride"] = 284.93}},
    ["rbxassetid://6498256132"] = {name = "Seahorse", prices = {["default"] = 2.1, ["Ride"] = 17.31, ["Fly|Ride"] = 46.07, ["Neon"] = 13.13, ["Neon|Fly"] = 77.31, ["Neon|Ride"] = 31.16, ["Neon|Fly|Ride"] = 143.01, ["Mega"] = 140.89, ["Mega|Ride"] = 157.94, ["Mega|Fly|Ride"] = 184.53}},
    ["rbxassetid://13664973582"] = {name = "Many Mackerel", prices = {["default"] = 175.12, ["Fly"] = 393.75, ["Ride"] = 229.34, ["Fly|Ride"] = 326.58, ["Neon"] = 1785, ["Neon|Ride"] = 880.35, ["Neon|Fly|Ride"] = 787.5, ["Mega|Fly|Ride"] = 3661.88}},
    ["rbxassetid://114806716799554"] = {name = "Ringmaster Gibbon", prices = {["default"] = 8.52, ["Fly|Ride"] = 106.74, ["Neon"] = 15.99, ["Neon|Fly|Ride"] = 138.44, ["Mega"] = 85.39, ["Mega|Ride"] = 307.91}},
    ["rbxassetid://14360917588"] = {name = "Magma Moose", prices = {["default"] = 2.63, ["Ride"] = 20.29, ["Fly|Ride"] = 72.58, ["Neon"] = 15.44, ["Neon|Ride"] = 57.64, ["Neon|Fly|Ride"] = 100.33, ["Mega"] = 141.75, ["Mega|Fly"] = 284.95, ["Mega|Ride"] = 195.56, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://18957942216"] = {name = "Starhopper", prices = {["default"] = 5.81, ["Fly|Ride"] = 143.03, ["Neon"] = 17.31, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 620.46, ["Mega"] = 276.86, ["Mega|Fly"] = 183.75, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 935.17}},
    ["rbxassetid://3181727071"] = {name = "Puma", prices = {["default"] = 2.1, ["Fly"] = 23.49, ["Ride"] = 15.74, ["Fly|Ride"] = 34.47, ["Neon"] = 2.63, ["Neon|Fly"] = 21.36, ["Neon|Ride"] = 15.89, ["Neon|Fly|Ride"] = 31.5, ["Mega"] = 15.72, ["Mega|Fly"] = 84, ["Mega|Ride"] = 35.59, ["Mega|Fly|Ride"] = 101.07}},
    ["rbxassetid://4841039508"] = {name = "Rock", prices = {["default"] = 2.61, ["Fly"] = 44.6, ["Ride"] = 32.82, ["Fly|Ride"] = 91.65, ["Neon"] = 10.49, ["Neon|Ride"] = 33.37, ["Neon|Fly|Ride"] = 80.58, ["Mega"] = 141.48, ["Mega|Ride"] = 106.32, ["Mega|Fly|Ride"] = 170.63}},
    ["rbxassetid://94235745630523"] = {name = "Rainbow Trout", prices = {["default"] = 5.24, ["Ride"] = 28.84, ["Neon"] = 10.66, ["Neon|Ride"] = 283.89, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 33.08, ["Mega|Ride"] = 126, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://4440867249"] = {name = "Llama", prices = {["default"] = 72.19, ["Fly"] = 140.87, ["Ride"] = 83.16, ["Fly|Ride"] = 131.25, ["Neon|Fly|Ride"] = 403.43, ["Mega|Ride"] = 3558.74, ["Mega|Fly|Ride"] = 1688.14}},
    ["rbxassetid://11571113805"] = {name = "Bloodhound", prices = {["default"] = 3.13, ["Fly"] = 78.75, ["Ride"] = 26.54, ["Fly|Ride"] = 143.03, ["Neon"] = 28.84, ["Neon|Ride"] = 65.73, ["Neon|Fly|Ride"] = 100.33, ["Mega"] = 126.24, ["Mega|Ride"] = 177.19, ["Mega|Fly|Ride"] = 356.43}},
    ["rbxassetid://78423968285099"] = {name = "Wren", prices = {["default"] = 2.1, ["Fly|Ride"] = 128.07, ["Neon"] = 6.57, ["Neon|Fly|Ride"] = 517.94, ["Mega"] = 69.22, ["Mega|Fly"] = 1780.13, ["Mega|Ride"] = 125.99, ["Mega|Fly|Ride"] = 381.94}},
    ["rbxassetid://110871792705214"] = {name = "Burger Bear", prices = {["default"] = 51.19, ["Fly"] = 143, ["Ride"] = 102.38, ["Fly|Ride"] = 206.46, ["Neon"] = 154.55, ["Neon|Ride"] = 213.46, ["Neon|Fly|Ride"] = 335.68, ["Mega"] = 498.75, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 650.7}},
    ["rbxassetid://3181727637"] = {name = "Fennec Fox", prices = {["default"] = 2.1, ["Fly"] = 13.1, ["Ride"] = 14.44, ["Fly|Ride"] = 320.18, ["Neon"] = 2.1, ["Neon|Fly"] = 38.06, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 34.13, ["Mega"] = 20.29, ["Mega|Ride"] = 33.46, ["Mega|Fly|Ride"] = 63.61}},
    ["rbxassetid://115530716039589"] = {name = "Milk Choccybunny", prices = {["default"] = 2.1, ["Neon"] = 3.51, ["Neon|Ride"] = 23.63, ["Mega"] = 16.02, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 55.62, ["Mega|Fly|Ride"] = 174.91}},
    ["rbxassetid://83001092186817"] = {name = "White Choccybunny", prices = {["default"] = 2.1, ["Ride"] = 42, ["Neon"] = 6.55, ["Neon|Ride"] = 69.28, ["Mega"] = 63.11, ["Mega|Ride"] = 113.81, ["Mega|Fly|Ride"] = 251.98}},
    ["rbxassetid://103795616446776"] = {name = "Waffle Wyrm", prices = {["default"] = 3.61, ["Fly"] = 45.94, ["Ride"] = 26.25, ["Fly|Ride"] = 120.75, ["Neon"] = 13.13, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 143, ["Mega"] = 91.88, ["Mega|Ride"] = 123.38, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://9982358951"] = {name = "Orangutan", prices = {["default"] = 2.1, ["Ride"] = 13.13, ["Fly|Ride"] = 42.72, ["Neon"] = 2.1, ["Neon|Ride"] = 43.84, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 15.73, ["Mega|Fly|Ride"] = 104.99}},
    ["rbxassetid://129021417712364"] = {name = "Kage Crow", prices = {["default"] = 11.54, ["Ride"] = 42, ["Fly|Ride"] = 121.68, ["Neon"] = 42.72, ["Neon|Ride"] = 114.13, ["Neon|Fly|Ride"] = 143.03, ["Mega|Ride"] = 426.85, ["Mega|Fly|Ride"] = 407.4}},
    ["rbxassetid://4849941238"] = {name = "Hedgehog", prices = {["default"] = 2100, ["Ride"] = 1968.75, ["Fly|Ride"] = 2273.25, ["Neon|Ride"] = 9604.92, ["Neon|Fly|Ride"] = 7612.5, ["Mega|Fly|Ride"] = 29736.44}},
    ["rbxassetid://4800190144"] = {name = "Ginger Cat", prices = {["default"] = 2.1, ["Fly"] = 28.84, ["Ride"] = 13.11, ["Fly|Ride"] = 39.38, ["Neon"] = 6.56, ["Neon|Fly"] = 61.9, ["Neon|Ride"] = 21.17, ["Neon|Fly|Ride"] = 54.63, ["Mega"] = 65.63, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 143.07}},
    ["rbxassetid://18119333909"] = {name = "Rodeo Bull", prices = {["default"] = 3.92, ["Neon"] = 17.73, ["Neon|Ride"] = 33.09, ["Neon|Fly|Ride"] = 230.71, ["Mega"] = 118.13, ["Mega|Ride"] = 328.13, ["Mega|Fly|Ride"] = 640.26}},
    ["rbxassetid://11837080223"] = {name = "Highland Cow", prices = {["default"] = 14.43, ["Ride"] = 20.29, ["Fly|Ride"] = 91.88, ["Neon"] = 69.57, ["Neon|Ride"] = 105, ["Mega"] = 381.94, ["Mega|Ride"] = 456.67, ["Mega|Fly|Ride"] = 504}},
    ["rbxassetid://14398816006"] = {name = "Rooster", prices = {["default"] = 42.94, ["Ride"] = 143, ["Neon"] = 138.75, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 711.84, ["Mega"] = 512.28, ["Mega|Ride"] = 532.88, ["Mega|Fly|Ride"] = 774.38}},
    ["rbxassetid://3409444089"] = {name = "Hyena", prices = {["default"] = 149.63, ["Fly"] = 283.42, ["Ride"] = 175.88, ["Fly|Ride"] = 185.71, ["Neon"] = 1152.33, ["Neon|Ride"] = 774.38, ["Neon|Fly|Ride"] = 962.04, ["Mega"] = 6403.28, ["Mega|Fly|Ride"] = 3044.13}},
    ["rbxassetid://127067345833475"] = {name = "Hummingbird", prices = {["default"] = 4.59, ["Ride"] = 31.5, ["Fly|Ride"] = 96.07, ["Neon"] = 30, ["Neon|Fly"] = 36.29, ["Neon|Ride"] = 451.5, ["Neon|Fly|Ride"] = 115.5, ["Mega"] = 511.21, ["Mega|Fly"] = 149.43, ["Mega|Ride"] = 154.54, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://130497948875084"] = {name = "Marabou Stork", prices = {["default"] = 2.1, ["Ride"] = 64.04, ["Neon"] = 12.7, ["Mega"] = 79, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://127017727552531"] = {name = "Angus Calf", prices = {["default"] = 2.1, ["Ride"] = 57.64, ["Fly|Ride"] = 100.33, ["Neon"] = 6.39, ["Neon|Ride"] = 49.88, ["Neon|Fly|Ride"] = 105.67, ["Mega"] = 65.7, ["Mega|Fly"] = 154.59, ["Mega|Ride"] = 82.62, ["Mega|Fly|Ride"] = 213.94}},
    ["rbxassetid://12779130089"] = {name = "Sprout Snail", prices = {["default"] = 14.42, ["Neon"] = 327.66, ["Neon|Ride"] = 249.75, ["Mega|Ride"] = 525.02, ["Mega|Fly|Ride"] = 441}},
    ["rbxassetid://117824155556510"] = {name = "Princess Mare", prices = {["default"] = 2.1, ["Ride"] = 52.5, ["Neon"] = 2.1, ["Neon|Ride"] = 26.25, ["Mega"] = 16.52, ["Mega|Fly"] = 100.33, ["Mega|Ride"] = 100.32, ["Mega|Fly|Ride"] = 256.12}},
    ["rbxassetid://122766274014139"] = {name = "Gaelic Fae", prices = {["default"] = 90.57, ["Fly"] = 138.42, ["Ride"] = 105, ["Fly|Ride"] = 189, ["Neon"] = 452.82, ["Neon|Ride"] = 409.5, ["Mega"] = 3937.5, ["Mega|Fly|Ride"] = 1689.39}},
    ["rbxassetid://17255807019"] = {name = "Weevil", prices = {["default"] = 2.1, ["Ride"] = 32.29, ["Neon"] = 6.41, ["Neon|Fly|Ride"] = 284.95, ["Mega"] = 85.39}},
    ["rbxassetid://3743720235"] = {name = "Capybara", prices = {["default"] = 42.77, ["Neon"] = 339.94, ["Neon|Ride"] = 426.89, ["Neon|Fly|Ride"] = 533.61, ["Mega"] = 1850.57, ["Mega|Ride"] = 1814.06, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://106815320234576"] = {name = "Ehecatl", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 17.07, ["Fly|Ride"] = 71.27, ["Neon"] = 3.62, ["Neon|Fly"] = 80.76, ["Neon|Ride"] = 39.38, ["Mega"] = 28.87, ["Mega|Ride"] = 136.1, ["Mega|Fly|Ride"] = 194.92}},
    ["rbxassetid://110449571836616"] = {name = "Irish Setter", prices = {["default"] = 2.63, ["Ride"] = 31.15, ["Neon"] = 16.02, ["Neon|Fly|Ride"] = 284.95, ["Mega"] = 64.32, ["Mega|Ride"] = 173.25, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://93751644677101"] = {name = "Winter Doe", prices = {["default"] = 3.6, ["Fly"] = 77.28, ["Ride"] = 26.25, ["Fly|Ride"] = 157.5, ["Neon"] = 31.34, ["Neon|Fly"] = 291.38, ["Neon|Ride"] = 44.63, ["Neon|Fly|Ride"] = 284.95, ["Mega"] = 107.63, ["Mega|Ride"] = 306.27, ["Mega|Fly|Ride"] = 307.91}},
    ["rbxassetid://90667836208550"] = {name = "Munchkin Cat", prices = {["default"] = 383.44, ["Ride"] = 389.82, ["Fly|Ride"] = 484.53, ["Neon"] = 1025.07, ["Neon|Ride"] = 1063.13, ["Neon|Fly|Ride"] = 1260, ["Mega"] = 4055.42, ["Mega|Ride"] = 2690.63, ["Mega|Fly|Ride"] = 3412.5}},
    ["rbxassetid://3743734696"] = {name = "Rhino", prices = {["default"] = 32.79, ["Ride"] = 43.31, ["Fly|Ride"] = 101.3, ["Neon"] = 122.74, ["Neon|Ride"] = 170.73, ["Neon|Fly|Ride"] = 161.16, ["Mega"] = 1082.17, ["Mega|Ride"] = 682.5, ["Mega|Fly|Ride"] = 763.65}},
    ["rbxassetid://7734928397"] = {name = "Halloween Blue Scorpion", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 19.69, ["Fly|Ride"] = 91.88, ["Neon"] = 6.57, ["Neon|Ride"] = 19.22, ["Neon|Fly|Ride"] = 114.19, ["Mega"] = 42, ["Mega|Ride"] = 68.23, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://116859365721104"] = {name = "Shadow Dragon Ducky", prices = {["default"] = 7.96, ["Fly"] = 109.93, ["Ride"] = 36.92, ["Fly|Ride"] = 157.94, ["Neon"] = 30.19, ["Neon|Fly"] = 123.44, ["Neon|Ride"] = 49.88, ["Neon|Fly|Ride"] = 149.63, ["Mega"] = 231, ["Mega|Fly"] = 855.75, ["Mega|Ride"] = 253.32, ["Mega|Fly|Ride"] = 356.43}},
    ["rbxassetid://6060991084"] = {name = "Musk Ox", prices = {["default"] = 5.25, ["Fly"] = 21.36, ["Ride"] = 19.69, ["Fly|Ride"] = 106.74, ["Neon"] = 85.39, ["Neon|Ride"] = 426.89, ["Neon|Fly|Ride"] = 154.59, ["Mega"] = 230.71, ["Mega|Ride"] = 284.93, ["Mega|Fly|Ride"] = 356.43}},
    ["rbxassetid://119284351481681"] = {name = "Violet Friend", prices = {["default"] = 2.63, ["Neon"] = 14.74, ["Mega"] = 55.13, ["Mega|Ride"] = 118.53, ["Mega|Fly|Ride"] = 511.88}},
    ["rbxassetid://10971808356"] = {name = "Basilisk", prices = {["default"] = 2.1, ["Fly"] = 86.62, ["Ride"] = 14.43, ["Fly|Ride"] = 55.13, ["Neon"] = 11.63, ["Neon|Ride"] = 65.58, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 199.59, ["Mega|Ride"] = 341.83}},
    ["rbxassetid://3744706727"] = {name = "Platypus", prices = {["default"] = 98.44, ["Ride"] = 112.86, ["Fly|Ride"] = 157.5, ["Neon|Ride"] = 527.63, ["Neon|Fly|Ride"] = 787.5, ["Mega|Fly|Ride"] = 2845.94}},
    ["rbxassetid://12480556316"] = {name = "Black Macaque", prices = {["default"] = 32.82, ["Ride"] = 78.98, ["Neon"] = 149.97, ["Neon|Ride"] = 208.13, ["Mega|Ride"] = 426.57, ["Mega|Fly|Ride"] = 710.7}},
    ["rbxassetid://4849941000"] = {name = "Dalmatian", prices = {["default"] = 1876.86, ["Fly"] = 2295.62, ["Ride"] = 1804.68, ["Fly|Ride"] = 1834.88, ["Neon"] = 12806.56, ["Neon|Fly|Ride"] = 4667.25, ["Mega|Fly|Ride"] = 19734.65}},
    ["rbxassetid://139319822015938"] = {name = "Sea Skeleton Panda", prices = {["default"] = 2.63, ["Fly"] = 65625, ["Ride"] = 22.32, ["Fly|Ride"] = 42.57, ["Neon"] = 10.01, ["Neon|Ride"] = 72.58, ["Neon|Fly|Ride"] = 186.75, ["Mega"] = 54.85, ["Mega|Fly"] = 786.19, ["Mega|Fly|Ride"] = 217.7}},
    ["rbxassetid://104838807480936"] = {name = "Winter Fawn", prices = {["default"] = 5.25, ["Ride"] = 35.62, ["Neon"] = 19.69, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 569.9, ["Mega"] = 95.82, ["Mega|Ride"] = 201.42, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://100705885132301"] = {name = "Cabbit", prices = {["default"] = 1207.5, ["Fly"] = 1569.7, ["Ride"] = 1141.86, ["Fly|Ride"] = 1205.34, ["Neon"] = 4027.68, ["Neon|Ride"] = 4027.68, ["Neon|Fly|Ride"] = 3543.75, ["Mega"] = 16919.6, ["Mega|Ride"] = 16158.86, ["Mega|Fly|Ride"] = 12677.44}},
    ["rbxassetid://12480406935"] = {name = "Binturong", prices = {["default"] = 41.94, ["Ride"] = 74.7, ["Neon"] = 271.42, ["Neon|Ride"] = 708.24, ["Neon|Fly|Ride"] = 711.84, ["Mega"] = 763.88, ["Mega|Ride"] = 851.55, ["Mega|Fly|Ride"] = 761.25}},
    ["rbxassetid://73245262062822"] = {name = "Prism Snake", prices = {["default"] = 3.81, ["Ride"] = 42.7, ["Fly|Ride"] = 52.49, ["Neon"] = 13.12, ["Neon|Ride"] = 106.74, ["Mega"] = 149.43, ["Mega|Ride"] = 327.6, ["Mega|Fly|Ride"] = 360.29}},
    ["rbxassetid://113717425344888"] = {name = "Magpie", prices = {["default"] = 2.1, ["Ride"] = 32.82, ["Neon"] = 3.93, ["Neon|Ride"] = 32.82, ["Mega"] = 19.69, ["Mega|Ride"] = 68.25}},
    ["rbxassetid://10318105900"] = {name = "Purple Butterfly", prices = {["default"] = 116.63, ["Ride"] = 236.25, ["Fly|Ride"] = 143.03, ["Neon"] = 617.13, ["Neon|Fly"] = 459.38, ["Neon|Fly|Ride"] = 1065.09, ["Mega"] = 8537.71, ["Mega|Fly|Ride"] = 2306.37}},
    ["rbxassetid://95049698731940"] = {name = "Throwback Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15503941919"] = {name = "Arctic Hare", prices = {["default"] = 3.93, ["Ride"] = 78.83, ["Neon"] = 17.82, ["Neon|Ride"] = 76.11, ["Neon|Fly|Ride"] = 154.59, ["Mega"] = 141.1, ["Mega|Ride"] = 182.48, ["Mega|Fly|Ride"] = 405.51}},
    ["rbxassetid://10274421272"] = {name = "Royal Corgi", prices = {["default"] = 111.57, ["Neon"] = 583.77, ["Neon|Ride"] = 498.75, ["Neon|Fly|Ride"] = 660.62, ["Mega"] = 3017.44, ["Mega|Ride"] = 2493.75, ["Mega|Fly|Ride"] = 1732.5}},
    ["rbxassetid://13978968837"] = {name = "Bird of Paradise", prices = {["default"] = 7.33, ["Fly"] = 98.44, ["Neon"] = 62.19, ["Neon|Ride"] = 70.35, ["Mega"] = 110.24, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://3261465850"] = {name = "Pink Cat", prices = {["default"] = 241.5, ["Fly"] = 320.18, ["Ride"] = 307.13, ["Fly|Ride"] = 292.43, ["Neon|Ride"] = 1060.05, ["Neon|Fly|Ride"] = 853.13, ["Mega|Fly|Ride"] = 4553.27}},
    ["rbxassetid://8969010905"] = {name = "Red Fox", prices = {["default"] = 2.63, ["Fly"] = 32.82, ["Ride"] = 24.94, ["Fly|Ride"] = 588, ["Neon"] = 24.94, ["Neon|Ride"] = 67.25, ["Mega"] = 230.71, ["Mega|Ride"] = 209.99, ["Mega|Fly|Ride"] = 333.38}},
    ["rbxassetid://3181728128"] = {name = "Red Panda", prices = {["default"] = 2.1, ["Fly"] = 15.73, ["Ride"] = 14.43, ["Fly|Ride"] = 27.57, ["Neon"] = 3.56, ["Neon|Fly"] = 39.14, ["Neon|Ride"] = 24.55, ["Neon|Fly|Ride"] = 49.88, ["Mega"] = 39.38, ["Mega|Ride"] = 71.51, ["Mega|Fly|Ride"] = 114.19}},
    ["rbxassetid://13077769577"] = {name = "Pelican", prices = {["default"] = 1038.23, ["Fly"] = 1079.9, ["Ride"] = 984.38, ["Fly|Ride"] = 918.75, ["Neon"] = 4460.48, ["Neon|Fly|Ride"] = 6152.81, ["Mega|Fly|Ride"] = 17457.5}},
    ["rbxassetid://115281603518501"] = {name = "DJ Snooze", prices = {["default"] = 3.78, ["Ride"] = 53.06, ["Neon"] = 9.19, ["Mega"] = 85.32, ["Mega|Ride"] = 359.37, ["Mega|Fly|Ride"] = 307.91}},
    ["rbxassetid://111847888001946"] = {name = "Choco Penguin", prices = {["default"] = 6.3, ["Fly"] = 100.32, ["Ride"] = 28.87, ["Fly|Ride"] = 98.2, ["Neon"] = 22.32, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 46.97, ["Neon|Fly|Ride"] = 105, ["Mega"] = 129.93, ["Mega|Ride"] = 186.75, ["Mega|Fly|Ride"] = 320.14}},
    ["rbxassetid://4621220487"] = {name = "Panda", prices = {["default"] = 30.18, ["Fly"] = 39.38, ["Ride"] = 35.68, ["Fly|Ride"] = 72.65, ["Neon|Fly"] = 12600, ["Neon|Ride"] = 161.16, ["Neon|Fly|Ride"] = 190.32, ["Mega|Ride"] = 768.32, ["Mega|Fly|Ride"] = 853.69}},
    ["rbxassetid://12917347184"] = {name = "Flower Power Duckling", prices = {["default"] = 11.82, ["Fly"] = 65.63, ["Ride"] = 31.15, ["Fly|Ride"] = 52.5, ["Neon"] = 52.5, ["Neon|Ride"] = 85.39, ["Neon|Fly|Ride"] = 223.79, ["Mega"] = 365.01, ["Mega|Ride"] = 356.43, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://93775555430694"] = {name = "Pumpkin Friend", prices = {["default"] = 31.49, ["Ride"] = 62.29, ["Fly|Ride"] = 509.23, ["Neon"] = 65.63, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 569.9, ["Mega|Ride"] = 494.82, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://83317902236850"] = {name = "Kakapo", prices = {["default"] = 2.1, ["Ride"] = 98.43, ["Fly|Ride"] = 154.59, ["Neon"] = 2.63, ["Neon|Ride"] = 91.1, ["Mega"] = 16.02, ["Mega|Ride"] = 108.94, ["Mega|Fly|Ride"] = 153.67}},
    ["rbxassetid://5862774043"] = {name = "Ghost Bunny", prices = {["default"] = 19.69, ["Fly"] = 39.38, ["Ride"] = 44.63, ["Fly|Ride"] = 93.69, ["Neon"] = 320.18, ["Neon|Fly"] = 288.75, ["Neon|Ride"] = 250.69, ["Neon|Fly|Ride"] = 269.07, ["Mega"] = 3415.1, ["Mega|Fly|Ride"] = 950.02}},
    ["rbxassetid://10639131895"] = {name = "Spider Crab", prices = {["default"] = 2.1, ["Fly"] = 748.69, ["Ride"] = 20.77, ["Fly|Ride"] = 105, ["Neon"] = 21, ["Neon|Ride"] = 78.64, ["Mega"] = 461.42, ["Mega|Ride"] = 1814.06}},
    ["rbxassetid://10193736072"] = {name = "Red Crowned Crane", prices = {["default"] = 2.1, ["Fly"] = 49.1, ["Ride"] = 18.38, ["Fly|Ride"] = 31.16, ["Neon"] = 49.88, ["Neon|Ride"] = 64.32, ["Mega"] = 538.7, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://13804047294"] = {name = "Arctic Tern", prices = {["default"] = 3.49, ["Ride"] = 61.68, ["Neon"] = 44.58, ["Neon|Fly|Ride"] = 1067.22, ["Mega"] = 210, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://14883937353"] = {name = "Ghost Dog", prices = {["default"] = 18.38, ["Fly"] = 131.24, ["Ride"] = 46.15, ["Fly|Ride"] = 105.67, ["Neon"] = 114.2, ["Neon|Ride"] = 211.31, ["Neon|Fly|Ride"] = 298.83, ["Mega"] = 630, ["Mega|Ride"] = 459.36, ["Mega|Fly|Ride"] = 529.19}},
    ["rbxassetid://103241919688695"] = {name = "2025 Birthday Butterfly", prices = {["default"] = 10.5, ["Fly"] = 65.63, ["Neon"] = 17.28, ["Neon|Ride"] = 78.75, ["Mega"] = 73.18}},
    ["rbxassetid://86594144838863"] = {name = "Tree Frog", prices = {["default"] = 2.1, ["Ride"] = 26.24, ["Neon"] = 2.1, ["Neon|Ride"] = 24.33, ["Mega"] = 13.13, ["Mega|Ride"] = 35.77, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://99048375832409"] = {name = "Shih Tzu", prices = {["default"] = 2.1, ["Fly"] = 34.12, ["Ride"] = 39.38, ["Neon"] = 2.63, ["Neon|Ride"] = 46.16, ["Mega"] = 13.11, ["Mega|Ride"] = 39.22, ["Mega|Fly|Ride"] = 117.57}},
    ["rbxassetid://6998403122"] = {name = "Kirin", prices = {["default"] = 2.1, ["Fly"] = 29.6, ["Ride"] = 18.38, ["Fly|Ride"] = 58.99, ["Neon"] = 11.64, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 20.72, ["Neon|Fly|Ride"] = 101.53, ["Mega"] = 32.82, ["Mega|Ride"] = 64.04, ["Mega|Fly|Ride"] = 111.57}},
    ["rbxassetid://15930472964"] = {name = "Gila Monster", prices = {["default"] = 2.63, ["Ride"] = 28.88, ["Fly|Ride"] = 5190.62, ["Neon"] = 10.66, ["Mega|Ride"] = 437.07}},
    ["rbxassetid://5721843144"] = {name = "Dilophosaurus", prices = {["default"] = 2.1, ["Fly"] = 19.65, ["Ride"] = 15.99, ["Fly|Ride"] = 49.87, ["Neon"] = 15.74, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 106.74, ["Mega"] = 170.63, ["Mega|Fly|Ride"] = 278.25}},
    ["rbxassetid://109520235810036"] = {name = "Mini Schnauzer", prices = {["default"] = 60.25, ["Ride"] = 77.28, ["Fly|Ride"] = 533.61, ["Neon"] = 138.75, ["Neon|Ride"] = 170.78, ["Neon|Fly|Ride"] = 492.19, ["Mega"] = 569.9, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 780.05}},
    ["rbxassetid://3181728229"] = {name = "Snow Cat", prices = {["default"] = 2.1, ["Fly"] = 17.31, ["Ride"] = 18.38, ["Fly|Ride"] = 133.88, ["Neon"] = 2.1, ["Neon|Fly"] = 23.49, ["Neon|Ride"] = 20.71, ["Neon|Fly|Ride"] = 45.93, ["Mega"] = 19.69, ["Mega|Fly"] = 42.71, ["Mega|Ride"] = 53.07, ["Mega|Fly|Ride"] = 113.43}},
    ["rbxassetid://4506925747"] = {name = "Wolf", prices = {["default"] = 3.14, ["Fly"] = 42.68, ["Ride"] = 27.49, ["Fly|Ride"] = 68.77, ["Neon"] = 24.93, ["Neon|Fly"] = 55.13, ["Neon|Ride"] = 38.96, ["Neon|Fly|Ride"] = 106.12, ["Mega"] = 523.69, ["Mega|Ride"] = 261.78, ["Mega|Fly|Ride"] = 293.42}},
    ["rbxassetid://5862774473"] = {name = "Albino Bat", prices = {["default"] = 9.18, ["Fly"] = 31.15, ["Ride"] = 23.08, ["Fly|Ride"] = 63, ["Neon"] = 46.16, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 100.44, ["Mega"] = 482.18, ["Mega|Ride"] = 313.69, ["Mega|Fly|Ride"] = 370.84}},
    ["rbxassetid://14978701751"] = {name = "Scarecrow", prices = {["default"] = 2.63, ["Fly"] = 140.43, ["Ride"] = 39.38, ["Fly|Ride"] = 65.63, ["Neon"] = 8.56, ["Neon|Fly"] = 77.31, ["Neon|Ride"] = 55.51, ["Mega"] = 177.19, ["Mega|Ride"] = 181.01, ["Mega|Fly|Ride"] = 143}},
    ["rbxassetid://10235589000"] = {name = "Corgi", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 16.02, ["Fly|Ride"] = 49.1, ["Neon"] = 2.63, ["Neon|Fly"] = 60.9, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 85.39, ["Mega"] = 59.07, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 55.13, ["Mega|Fly|Ride"] = 149.93}},
    ["rbxassetid://103710623311342"] = {name = "Ghost Chick", prices = {["default"] = 4.92, ["Ride"] = 28.84, ["Neon"] = 10.5, ["Neon|Ride"] = 62.3, ["Neon|Fly|Ride"] = 213.46, ["Mega"] = 94.5, ["Mega|Fly"] = 735, ["Mega|Ride"] = 154.54, ["Mega|Fly|Ride"] = 147}},
    ["rbxassetid://4440866423"] = {name = "Cow", prices = {["default"] = 1017.19, ["Fly"] = 1246.88, ["Ride"] = 1050, ["Fly|Ride"] = 1107.75, ["Neon|Ride"] = 2820.66, ["Neon|Fly|Ride"] = 2628.94, ["Mega|Fly|Ride"] = 6562.5}},
    ["rbxassetid://15093139154"] = {name = "Slime", prices = {["default"] = 56.44, ["Ride"] = 112.88, ["Fly|Ride"] = 184.57, ["Neon"] = 262.5, ["Neon|Ride"] = 522.38, ["Neon|Fly|Ride"] = 470.66, ["Mega"] = 853.13, ["Mega|Fly|Ride"] = 1141.88}},
    ["rbxassetid://82170828935980"] = {name = "Dracula Fish", prices = {["default"] = 2.63, ["Fly"] = 62.98, ["Ride"] = 131.25, ["Neon"] = 5.13, ["Neon|Ride"] = 75.66, ["Neon|Fly|Ride"] = 315, ["Mega"] = 43.32, ["Mega|Fly"] = 196.88, ["Mega|Ride"] = 91.88}},
    ["rbxassetid://11109302289"] = {name = "Zombie Wolf", prices = {["default"] = 31.16, ["Ride"] = 45.89, ["Fly|Ride"] = 154.59, ["Neon"] = 166.69, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 541.09, ["Mega"] = 860.19, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://15369729071"] = {name = "Nutcracker Squirrel", prices = {["default"] = 6.43, ["Ride"] = 27.29, ["Neon"] = 26.73, ["Neon|Ride"] = 57.63, ["Neon|Fly|Ride"] = 230.71, ["Mega"] = 124.69, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 1067.1}},
    ["rbxassetid://9800792849"] = {name = "Goat", prices = {["default"] = 345.79, ["Fly"] = 922.88, ["Ride"] = 301.88, ["Fly|Ride"] = 349.13, ["Neon|Ride"] = 1273.13, ["Neon|Fly|Ride"] = 1305.7, ["Mega|Fly|Ride"] = 3935.74}},
    ["rbxassetid://12509687499"] = {name = "Banded Palm Civet", prices = {["default"] = 2.63, ["Ride"] = 52.5, ["Neon"] = 58.85, ["Mega"] = 85.39, ["Mega|Fly"] = 284.95, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 1311.19}},
    ["rbxassetid://10381386150"] = {name = "Rhino Beetle", prices = {["default"] = 2.1, ["Fly|Ride"] = 50.77, ["Neon"] = 105, ["Mega|Ride"] = 100.32}},
    ["rbxassetid://130734656883878"] = {name = "Merry Mistletroll", prices = {["default"] = 17.07, ["Fly"] = 39.38, ["Ride"] = 91.88, ["Neon"] = 76, ["Neon|Ride"] = 212.4, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 612.6, ["Mega|Ride"] = 463.14, ["Mega|Fly|Ride"] = 408.72}},
    ["rbxassetid://15923337068"] = {name = "Oryx", prices = {["default"] = 2.1, ["Ride"] = 70.88, ["Neon"] = 17.1, ["Mega"] = 199.59, ["Mega|Ride"] = 461.29}},
    ["rbxassetid://6245080365"] = {name = "Ox", prices = {["default"] = 2.1, ["Fly"] = 15.79, ["Ride"] = 12.65, ["Fly|Ride"] = 32.69, ["Neon"] = 3.83, ["Neon|Fly"] = 29.58, ["Neon|Ride"] = 17.1, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 28.77, ["Mega|Ride"] = 40.69, ["Mega|Fly|Ride"] = 134.22}},
    ["rbxassetid://13810870050"] = {name = "African Wild Dog", prices = {["default"] = 4951.88, ["Ride"] = 4067.44, ["Fly|Ride"] = 4961.25, ["Neon"] = 32016.38, ["Neon|Fly|Ride"] = 22050, ["Mega|Fly|Ride"] = 56910.78}},
    ["rbxassetid://12596400214"] = {name = "Goldfish", prices = {["default"] = 17.1, ["Ride"] = 307.96, ["Neon"] = 99.74, ["Mega"] = 276.29, ["Mega|Ride"] = 313.69, ["Mega|Fly|Ride"] = 432.48}},
    ["rbxassetid://4736656915"] = {name = "Australian Kelpie", prices = {["default"] = 2.1, ["Fly"] = 33.08, ["Ride"] = 20.29, ["Fly|Ride"] = 74.05, ["Neon"] = 12.85, ["Neon|Fly"] = 46.16, ["Neon|Ride"] = 30.28, ["Neon|Fly|Ride"] = 52.49, ["Mega"] = 140.89, ["Mega|Ride"] = 143, ["Mega|Fly|Ride"] = 203.44}},
    ["rbxassetid://3743711305"] = {name = "Crocodile", prices = {["default"] = 481.69, ["Fly"] = 840, ["Ride"] = 420, ["Fly|Ride"] = 525, ["Neon"] = 1492.6, ["Neon|Ride"] = 1385.25, ["Neon|Fly|Ride"] = 1692.2, ["Mega|Fly|Ride"] = 5777.43}},
    ["rbxassetid://74373220330198"] = {name = "Officer Gibbon", prices = {["default"] = 6.95, ["Ride"] = 52.5, ["Neon"] = 21, ["Neon|Ride"] = 291.38, ["Neon|Fly|Ride"] = 284.95, ["Mega"] = 78.75, ["Mega|Ride"] = 195.57, ["Mega|Fly|Ride"] = 577.5}},
    ["rbxassetid://18508184138"] = {name = "Peregrine Falcon", prices = {["default"] = 5.25, ["Neon"] = 42.6, ["Neon|Fly"] = 143.03, ["Neon|Ride"] = 143.03, ["Neon|Fly|Ride"] = 14230.22, ["Mega"] = 282.19, ["Mega|Ride"] = 360.93, ["Mega|Fly|Ride"] = 639.2}},
    ["rbxassetid://92389214029179"] = {name = "Kaijunior", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 3.92, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 101.07, ["Neon|Fly|Ride"] = 109.94, ["Mega"] = 45.48, ["Mega|Ride"] = 58.97, ["Mega|Fly|Ride"] = 142.12}},
    ["rbxassetid://3409443986"] = {name = "Flamingo", prices = {["default"] = 649.69, ["Ride"] = 652.31, ["Fly|Ride"] = 727.73, ["Neon|Fly|Ride"] = 2426.82, ["Mega|Fly|Ride"] = 8751.75}},
    ["rbxassetid://126933432685319"] = {name = "Cattuccino", prices = {["default"] = 3.67, ["Ride"] = 64.04, ["Neon"] = 18.36, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 106.32, ["Mega|Ride"] = 128.06, ["Mega|Fly|Ride"] = 266.66}},
    ["rbxassetid://11631390464"] = {name = "Ermine", prices = {["default"] = 3.81, ["Fly"] = 85.38, ["Ride"] = 59.07, ["Neon"] = 21, ["Neon|Ride"] = 62.99, ["Neon|Fly|Ride"] = 106.74, ["Mega"] = 143.39, ["Mega|Ride"] = 170.14, ["Mega|Fly|Ride"] = 269.53}},
    ["rbxassetid://4708551221"] = {name = "Emu", prices = {["default"] = 2.63, ["Ride"] = 16.72, ["Fly|Ride"] = 40.61, ["Neon"] = 11.7, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 69.22, ["Mega"] = 120.62, ["Mega|Fly|Ride"] = 197.85}},
    ["rbxassetid://16088266364"] = {name = "Burning Bunny", prices = {["default"] = 30.98, ["Ride"] = 53.37, ["Fly|Ride"] = 284.95, ["Neon"] = 459.38, ["Neon|Fly"] = 356.46, ["Neon|Ride"] = 143.03, ["Neon|Fly|Ride"] = 525, ["Mega"] = 478.72, ["Mega|Ride"] = 421.52, ["Mega|Fly|Ride"] = 533.55}},
    ["rbxassetid://80832101513100"] = {name = "2026 Birthday Butterfly", prices = {["default"] = 2.1, ["Fly"] = 164.35, ["Neon"] = 2.63, ["Neon|Fly|Ride"] = 319.12, ["Mega"] = 22.82, ["Mega|Ride"] = 118.47, ["Mega|Fly|Ride"] = 264.66}},
    ["rbxassetid://14639007389"] = {name = "Caterpillar", prices = {["default"] = 367.5, ["Ride"] = 461.51, ["Fly|Ride"] = 656.25, ["Neon"] = 2966.25, ["Neon|Ride"] = 2675.52, ["Neon|Fly|Ride"] = 2362.5, ["Mega|Ride"] = 8994.79, ["Mega|Fly|Ride"] = 7350}},
    ["rbxassetid://82920146813845"] = {name = "Little Lamb", prices = {["default"] = 2.1, ["Ride"] = 53.24, ["Neon"] = 6.4, ["Neon|Ride"] = 48.38, ["Mega"] = 53.81, ["Mega|Ride"] = 145.68, ["Mega|Fly|Ride"] = 255.94}},
    ["rbxassetid://96424154406922"] = {name = "Crimson Cape", prices = {["default"] = 2.1, ["Ride"] = 25.33, ["Neon"] = 3.76, ["Neon|Ride"] = 140.89, ["Mega"] = 27.56, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://109008428989602"] = {name = "Pangolin", prices = {["default"] = 2.1, ["Ride"] = 29.96, ["Neon"] = 3.82, ["Neon|Ride"] = 57.64, ["Mega"] = 25.68, ["Mega|Fly"] = 104.61, ["Mega|Ride"] = 59.01, ["Mega|Fly|Ride"] = 232.63}},
    ["rbxassetid://16722909218"] = {name = "Floral Eggy", prices = {["default"] = 2.61, ["Ride"] = 68.25, ["Fly|Ride"] = 106.73, ["Neon"] = 14.18}},
    ["rbxassetid://76735046136809"] = {name = "Frostbite Cub", prices = {["default"] = 32.82, ["Ride"] = 42, ["Fly|Ride"] = 168.42, ["Neon"] = 103.25, ["Neon|Ride"] = 125.89, ["Neon|Fly|Ride"] = 335.35, ["Mega"] = 419.63, ["Mega|Ride"] = 392.44, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://15684947715"] = {name = "Quokka", prices = {["default"] = 19.09, ["Ride"] = 81.36, ["Fly|Ride"] = 169.77, ["Neon"] = 72.11, ["Neon|Fly"] = 143.03, ["Neon|Ride"] = 143.03, ["Neon|Fly|Ride"] = 170.46, ["Mega"] = 390.13, ["Mega|Ride"] = 408.72, ["Mega|Fly|Ride"] = 634.26}},
    ["rbxassetid://5721843001"] = {name = "Deinonychus", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 15.74, ["Fly|Ride"] = 39.38, ["Neon"] = 17.07, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 68.81, ["Mega"] = 306.48, ["Mega|Ride"] = 143, ["Mega|Fly|Ride"] = 234.23}},
    ["rbxassetid://16999461770"] = {name = "Inmate Capuchin Monkey", prices = {["default"] = 8.22, ["Ride"] = 35.78, ["Neon"] = 213.46, ["Mega"] = 415.28, ["Mega|Ride"] = 825.93}},
    ["rbxassetid://119664699815373"] = {name = "Frozen Penguin", prices = {["default"] = 2.1, ["Ride"] = 25.62, ["Fly|Ride"] = 259.88, ["Neon"] = 9.19, ["Neon|Ride"] = 21, ["Mega"] = 83.34, ["Mega|Ride"] = 105.63, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://5067924307"] = {name = "Business Monkey", prices = {["default"] = 27.6, ["Ride"] = 42.7, ["Fly|Ride"] = 78.75, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 210, ["Mega"] = 1050, ["Mega|Ride"] = 583.71, ["Mega|Fly|Ride"] = 681.89}},
    ["rbxassetid://126192643157832"] = {name = "Manta Ray", prices = {["default"] = 52.5, ["Neon"] = 130.77, ["Neon|Ride"] = 341.53, ["Mega"] = 639.19, ["Mega|Ride"] = 655.19, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://4440866911"] = {name = "Silly Duck", prices = {["default"] = 51.18, ["Fly"] = 100.32, ["Ride"] = 78.49, ["Fly|Ride"] = 170.72, ["Neon"] = 262.49, ["Neon|Ride"] = 314.84, ["Neon|Fly|Ride"] = 370.34, ["Mega|Ride"] = 1298.09, ["Mega|Fly|Ride"] = 1278.14}},
    ["rbxassetid://110544962124445"] = {name = "Cake Friend", prices = {["default"] = 62.88, ["Fly"] = 143.03, ["Ride"] = 104.99, ["Fly|Ride"] = 150.94, ["Neon"] = 170.5, ["Neon|Ride"] = 235.87, ["Neon|Fly|Ride"] = 493.73, ["Mega"] = 597.65, ["Mega|Ride"] = 611.25, ["Mega|Fly|Ride"] = 746.96}},
    ["rbxassetid://16127157068"] = {name = "Rice Cake Rabbit", prices = {["default"] = 24.94, ["Ride"] = 93.85, ["Neon"] = 138.75, ["Neon|Ride"] = 252, ["Mega"] = 567.77, ["Mega|Ride"] = 623.19, ["Mega|Fly|Ride"] = 694.22}},
    ["rbxassetid://7734900613"] = {name = "Halloween Evil Dachshund", prices = {["default"] = 3.93, ["Fly"] = 53.37, ["Ride"] = 28.84, ["Fly|Ride"] = 105, ["Neon"] = 49.41, ["Neon|Fly"] = 420, ["Neon|Ride"] = 65.35, ["Mega"] = 393.75, ["Mega|Ride"] = 426.85, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://9664282145"] = {name = "Robot", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 13.13, ["Fly|Ride"] = 52.5, ["Neon"] = 3.29, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 28.77, ["Mega|Ride"] = 54.22, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://3261465791"] = {name = "Pink Egg", prices = {["default"] = 874.13}},
    ["rbxassetid://126725051633301"] = {name = "Headless Horse", prices = {["default"] = 24.93, ["Ride"] = 45.94, ["Fly|Ride"] = 210, ["Neon"] = 110.25, ["Neon|Ride"] = 118.11, ["Neon|Fly|Ride"] = 200.72, ["Mega"] = 471.19, ["Mega|Ride"] = 518.44, ["Mega|Fly|Ride"] = 532.49}},
    ["rbxassetid://88554799028713"] = {name = "Sneak Weasel", prices = {["default"] = 2.1, ["Ride"] = 28.84, ["Neon"] = 3.71, ["Neon|Ride"] = 33.09, ["Neon|Fly|Ride"] = 404.49, ["Mega"] = 20.98, ["Mega|Ride"] = 76.13, ["Mega|Fly|Ride"] = 307.91}},
    ["rbxassetid://14639008203"] = {name = "English Sheepdog", prices = {["default"] = 30.18, ["Ride"] = 711.76, ["Fly|Ride"] = 118.01, ["Neon"] = 157.5, ["Neon|Ride"] = 414.75, ["Neon|Fly|Ride"] = 544.69, ["Mega"] = 711.38, ["Mega|Ride"] = 682.95, ["Mega|Fly|Ride"] = 640.26}},
    ["rbxassetid://133131190079833"] = {name = "Oakee", prices = {["default"] = 2.1, ["Neon"] = 3.93, ["Mega"] = 23.49, ["Mega|Ride"] = 100.32}},
    ["rbxassetid://79856043024325"] = {name = "Chestnut Glyptodon", prices = {["default"] = 2.1, ["Neon"] = 3.93, ["Mega"] = 17.07, ["Mega|Ride"] = 104.95, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://12720028898"] = {name = "Hare", prices = {["default"] = 114.11, ["Ride"] = 139.57, ["Fly|Ride"] = 154.59, ["Neon"] = 480.38, ["Neon|Ride"] = 433.13, ["Neon|Fly|Ride"] = 341.53, ["Mega|Ride"] = 2275.04, ["Mega|Fly|Ride"] = 1968.74}},
    ["rbxassetid://16897788024"] = {name = "Capuchin Monkey", prices = {["default"] = 2.1, ["Fly"] = 103.69, ["Ride"] = 18.38, ["Fly|Ride"] = 154.55, ["Neon"] = 7.86, ["Neon|Ride"] = 30.9, ["Neon|Fly|Ride"] = 170.73, ["Mega"] = 96.91, ["Mega|Ride"] = 164.07, ["Mega|Fly|Ride"] = 284.93}},
    ["rbxassetid://121639546210522"] = {name = "Amber Butterfly", prices = {["default"] = 2.1, ["Fly"] = 39.22, ["Ride"] = 19.69, ["Fly|Ride"] = 86.62, ["Neon"] = 4.77, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 106.74, ["Mega"] = 28.84, ["Mega|Fly"] = 128.07, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 163.8}},
    ["rbxassetid://79005166120532"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 21, ["Neon"] = 3.42, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 34.13, ["Mega|Ride"] = 74.82}},
    ["rbxassetid://138741319376538"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 144.38, ["Ride"] = 91.86, ["Neon"] = 5.24, ["Neon|Ride"] = 61.69, ["Mega"] = 42.71, ["Mega|Ride"] = 262.5}},
    ["rbxassetid://133558151150234"] = {name = "Black Widow", prices = {["default"] = 30.18, ["Ride"] = 108.43, ["Fly|Ride"] = 307.99, ["Neon"] = 262.5, ["Neon|Ride"] = 327.66, ["Neon|Fly|Ride"] = 213.46, ["Mega"] = 1423.68, ["Mega|Ride"] = 1357.35, ["Mega|Fly|Ride"] = 1246.88}},
    ["rbxassetid://122945704087152"] = {name = "Chilling Spider", prices = {["default"] = 3.83, ["Neon"] = 23.63, ["Neon|Ride"] = 110.44, ["Mega"] = 105, ["Mega|Ride"] = 230.66}},
    ["rbxassetid://1373237029"] = {name = "Big Head Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://2657668946"] = {name = "Cure All Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://1373237971"] = {name = "Grow Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4315743582"] = {name = "Honey Badger", prices = {["default"] = 343.74, ["Ride"] = 341.25, ["Fly|Ride"] = 475.99, ["Neon"] = 1722.5, ["Neon|Ride"] = 1567.52, ["Neon|Fly|Ride"] = 1137.67, ["Mega|Fly|Ride"] = 3675}},
    ["rbxassetid://1373208271"] = {name = "Hyperspeed Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4047157976"] = {name = "Fly Potion", prices = {["default"] = 65.63}},
    ["rbxassetid://3342628435"] = {name = "Ride Potion", prices = {["default"] = 34.12}},
    ["rbxassetid://1509389697"] = {name = "Adopt Me Boy Scooter", prices = {["default"] = 23.63}},
    ["rbxassetid://1509384540"] = {name = "Adopt Me Girl Scooter", prices = {["default"] = 21}},
    ["rbxassetid://1256627798"] = {name = "Adopt Me Snowboard 1", prices = {["default"] = 61.92}},
    ["rbxassetid://1256627585"] = {name = "Adopt Me Snowboard 2", prices = {["default"] = 68.18}},
    ["rbxassetid://2782643682"] = {name = "Axel", prices = {["default"] = 11.8}},
    ["rbxassetid://3009779146"] = {name = "Banana Car", prices = {["default"] = 6.48}},
    ["rbxassetid://1306904296"] = {name = "Bathtub", prices = {["default"] = 219.19}},
    ["rbxassetid://1307341557"] = {name = "Bethink Skateboard", prices = {["default"] = 23.08}},
    ["rbxassetid://908269395"] = {name = "Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://1509319125"] = {name = "Black Scooter", prices = {["default"] = 57.53}},
    ["rbxassetid://1306898658"] = {name = "Black Skateboard", prices = {["default"] = 8.8}},
    ["rbxassetid://1256625297"] = {name = "Black Snowboard", prices = {["default"] = 9.19}},
    ["rbxassetid://1266478264"] = {name = "Blue Neon Snowboard", prices = {["default"] = 918.75}},
    ["rbxassetid://4800244517"] = {name = "Blue Rider", prices = {["default"] = 2.1}},
    ["rbxassetid://1509318734"] = {name = "Blue Scooter", prices = {["default"] = 7.76}},
    ["rbxassetid://1306898360"] = {name = "Blue Skateboard", prices = {["default"] = 10.18}},
    ["rbxassetid://1256625905"] = {name = "Blue Snowboard", prices = {["default"] = 10.19}},
    ["rbxassetid://7165481985"] = {name = "Bubble Car", prices = {["default"] = 2.63}},
    ["rbxassetid://12115176522"] = {name = "Toxic Barrel", prices = {["default"] = 106.32}},
    ["rbxassetid://2657667116"] = {name = "Bunny Carriage", prices = {["default"] = 656.25}},
    ["rbxassetid://6475610034"] = {name = "Butterfly Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264167"] = {name = "Camper Van", prices = {["default"] = 2.1}},
    ["rbxassetid://2758237053"] = {name = "Car", prices = {["default"] = 2.1}},
    ["rbxassetid://14465252948"] = {name = "Super Jetpack", prices = {["default"] = 656.24}},
    ["rbxassetid://4754697599"] = {name = "Choo Choo Train", prices = {["default"] = 10.14}},
    ["rbxassetid://2408035766"] = {name = "Cloud", prices = {["default"] = 1312.47}},
    ["rbxassetid://5057099424"] = {name = "Clown Car", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099515"] = {name = "Clown Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2860616529"] = {name = "Convertible", prices = {["default"] = 85.31}},
    ["rbxassetid://4470750671"] = {name = "Cookie Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8203695278"] = {name = "Snowmobile", prices = {["default"] = 10.5}},
    ["rbxassetid://8243269978"] = {name = "Zamboni", prices = {["default"] = 2.1}},
    ["rbxassetid://1509385561"] = {name = "Cupcake Scooter", prices = {["default"] = 23.09}},
    ["rbxassetid://4822522305"] = {name = "Daisy Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8517689681"] = {name = "Landsailer", prices = {["default"] = 2.63}},
    ["rbxassetid://8566306089"] = {name = "Trireme", prices = {["default"] = 2.63}},
    ["rbxassetid://6504033614"] = {name = "Dino Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://1307341942"] = {name = "Doge Skateboard", prices = {["default"] = 46.78}},
    ["rbxassetid://3486906742"] = {name = "Dogmobile", prices = {["default"] = 65.6}},
    ["rbxassetid://2880427418"] = {name = "Donut Cycle", prices = {["default"] = 19.66}},
    ["rbxassetid://3486907843"] = {name = "Donut Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2782643731"] = {name = "Douglas", prices = {["default"] = 7.86}},
    ["rbxassetid://1509391407"] = {name = "Duck Scooter", prices = {["default"] = 36.75}},
    ["rbxassetid://9291032374"] = {name = "Egg Delivery Machine", prices = {["default"] = 3.93}},
    ["rbxassetid://1509377123"] = {name = "Emoji Scooter", prices = {["default"] = 43.24}},
    ["rbxassetid://9973767611"] = {name = "Harvest Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://9973768669"] = {name = "Tractor", prices = {["default"] = 2.63}},
    ["rbxassetid://1307341332"] = {name = "Fidget Skateboard", prices = {["default"] = 17.33}},
    ["rbxassetid://1306904101"] = {name = "Fissy Skateboard", prices = {["default"] = 40.57}},
    ["rbxassetid://4823285384"] = {name = "Flower Wagon", prices = {["default"] = 6.55}},
    ["rbxassetid://7475653998"] = {name = "Fossil Paw Helicopter", prices = {["default"] = 3.82}},
    ["rbxassetid://9406027381"] = {name = "Starter Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://6475609765"] = {name = "Futuristic Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291832"] = {name = "Ghost Vehicle", prices = {["default"] = 1181.25}},
    ["rbxassetid://10905638416"] = {name = "Ancient Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760422"] = {name = "Bat Face Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://10919870588"] = {name = "Dapper Friend Carrier", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760559"] = {name = "Dirt Bike Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10967588257"] = {name = "Hot Tub Muscle Car", prices = {["default"] = 65.63}},
    ["rbxassetid://10905207734"] = {name = "Soapy Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9037078630"] = {name = "Horse And Carriage", prices = {["default"] = 170.46}},
    ["rbxassetid://10913434990"] = {name = "Unstable Triangle Car", prices = {["default"] = 7.87}},
    ["rbxassetid://8979306571"] = {name = "Wizard Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1512770654"] = {name = "Glass Scooter", prices = {["default"] = 8.81}},
    ["rbxassetid://1306903971"] = {name = "Glass Skateboard", prices = {["default"] = 10.68}},
    ["rbxassetid://1256627375"] = {name = "Glass Snowboard", prices = {["default"] = 43.32}},
    ["rbxassetid://1064481531"] = {name = "GoKart", prices = {["default"] = 131.14}},
    ["rbxassetid://1509326491"] = {name = "Gold Scooter", prices = {["default"] = 11.82}},
    ["rbxassetid://1306902802"] = {name = "Gold Skateboard", prices = {["default"] = 17.07}},
    ["rbxassetid://1265129435"] = {name = "Gold Snowboard", prices = {["default"] = 10672.13}},
    ["rbxassetid://12519249137"] = {name = "Bumper Car", prices = {["default"] = 2.1}},
    ["rbxassetid://12519249424"] = {name = "Circus Ball Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265134428"] = {name = "Green Neon Snowboard", prices = {["default"] = 11534.57}},
    ["rbxassetid://7839195952"] = {name = "Halloween Black Ponycycle", prices = {["default"] = 14.44}},
    ["rbxassetid://11119263404"] = {name = "Headless Horseman's Biplane", prices = {["default"] = 3.93}},
    ["rbxassetid://10920073281"] = {name = "Throwing Knife Target", prices = {["default"] = 2.1}},
    ["rbxassetid://10920073157"] = {name = "Shadow Rider", prices = {["default"] = 10.5}},
    ["rbxassetid://11125166616"] = {name = "Unicorn Zombie Ponycycle", prices = {["default"] = 9.18}},
    ["rbxassetid://2848331544"] = {name = "Heart Hoverboard", prices = {["default"] = 3.76}},
    ["rbxassetid://2657670919"] = {name = "Horse Cycle", prices = {["default"] = 102.38}},
    ["rbxassetid://3163531592"] = {name = "Traveling House", prices = {["default"] = 22.32}},
    ["rbxassetid://4382798606"] = {name = "Hoverboard", prices = {["default"] = 7.7}},
    ["rbxassetid://6475613264"] = {name = "Hovercar", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807001"] = {name = "Human Bubble", prices = {["default"] = 2.1}},
    ["rbxassetid://4588192578"] = {name = "Ice Cream Truck", prices = {["default"] = 35.44}},
    ["rbxassetid://4470749585"] = {name = "Ice Queen Sleigh", prices = {["default"] = 2.1}},
    ["rbxassetid://1509333762"] = {name = "Ice Scooter", prices = {["default"] = 10.19}},
    ["rbxassetid://1265129203"] = {name = "Ice Snowboard", prices = {["default"] = 10672.13}},
    ["rbxassetid://6504033516"] = {name = "Imagination Box", prices = {["default"] = 3.56}},
    ["rbxassetid://10619155042"] = {name = "Street Racer", prices = {["default"] = 34.07}},
    ["rbxassetid://2749267159"] = {name = "Limo", prices = {["default"] = 2.1}},
    ["rbxassetid://8665606953"] = {name = "Dragon Train", prices = {["default"] = 131.25}},
    ["rbxassetid://11758583286"] = {name = "Crescent Moon Car", prices = {["default"] = 196.88}},
    ["rbxassetid://6276452323"] = {name = "Lunar Muscle Car", prices = {["default"] = 9.19}},
    ["rbxassetid://7165482478"] = {name = "Magical Girl Car", prices = {["default"] = 12.81}},
    ["rbxassetid://7368045552"] = {name = "Magical Princess Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1306902978"] = {name = "Melon Skateboard", prices = {["default"] = 22.28}},
    ["rbxassetid://3009779540"] = {name = "Monocycle", prices = {["default"] = 44.84}},
    ["rbxassetid://1512742703"] = {name = "Mono-Moped", prices = {["default"] = 85.32}},
    ["rbxassetid://2758236960"] = {name = "Moped", prices = {["default"] = 49.1}},
    ["rbxassetid://2758237011"] = {name = "Motorcycle", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264226"] = {name = "Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://1306911569"] = {name = "Neon Black Skateboard", prices = {["default"] = 1152.43}},
    ["rbxassetid://1306907175"] = {name = "Neon Blue Skateboard", prices = {["default"] = 81.38}},
    ["rbxassetid://1509342200"] = {name = "Neon Green Scooter", prices = {["default"] = 28.88}},
    ["rbxassetid://1306907671"] = {name = "Neon Green Skateboard", prices = {["default"] = 39.38}},
    ["rbxassetid://1509338451"] = {name = "Neon Orange Scooter", prices = {["default"] = 31.49}},
    ["rbxassetid://1306907450"] = {name = "Neon Orange Skateboard", prices = {["default"] = 42}},
    ["rbxassetid://1306911771"] = {name = "Neon Pink Skateboard", prices = {["default"] = 59.07}},
    ["rbxassetid://1509341495"] = {name = "Neon Red Scooter", prices = {["default"] = 43.32}},
    ["rbxassetid://1306907886"] = {name = "Neon Red Skateboard", prices = {["default"] = 42}},
    ["rbxassetid://1256625563"] = {name = "Orange Neon Snowboard", prices = {["default"] = 36.72}},
    ["rbxassetid://1509340494"] = {name = "Neon White Scooter", prices = {["default"] = 61.01}},
    ["rbxassetid://1309919907"] = {name = "Neon White Skateboard", prices = {["default"] = 65.61}},
    ["rbxassetid://2860616613"] = {name = "Offroader", prices = {["default"] = 2.1}},
    ["rbxassetid://1265130049"] = {name = "Pink Neon Snowboard", prices = {["default"] = 1538.88}},
    ["rbxassetid://1509329807"] = {name = "Pink Scooter", prices = {["default"] = 7.76}},
    ["rbxassetid://1306898507"] = {name = "Pink Skateboard", prices = {["default"] = 10.5}},
    ["rbxassetid://4361545125"] = {name = "Pizza Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://7368040075"] = {name = "Plant Powered Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9837424665"] = {name = "Rainbow Trail Magic Carpet", prices = {["default"] = 210}},
    ["rbxassetid://2854601262"] = {name = "Prince Carriage", prices = {["default"] = 5.24}},
    ["rbxassetid://2854601314"] = {name = "Princess Carriage", prices = {["default"] = 35.44}},
    ["rbxassetid://4115248893"] = {name = "Pumpkin Carriage", prices = {["default"] = 28.88}},
    ["rbxassetid://7475654312"] = {name = "Racing Monoplane", prices = {["default"] = 2.15}},
    ["rbxassetid://10967874847"] = {name = "Galleon", prices = {["default"] = 2.63}},
    ["rbxassetid://10967808228"] = {name = "Old Sail Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992442"] = {name = "RGB Monster Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992324"] = {name = "RGB UFO", prices = {["default"] = 3.5}},
    ["rbxassetid://5882026006"] = {name = "Ribcage Carriage", prices = {["default"] = 5.25}},
    ["rbxassetid://1265128894"] = {name = "Roblox Snowboard", prices = {["default"] = 590.61}},
    ["rbxassetid://4797807111"] = {name = "Rocket Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://7368052482"] = {name = "Rocket Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://1257419042"] = {name = "Rocket Sled", prices = {["default"] = 1028.09}},
    ["rbxassetid://4564588042"] = {name = "Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601162"] = {name = "Royal Carriage", prices = {["default"] = 6.57}},
    ["rbxassetid://13741294258"] = {name = "Giant Cheetah Mount", prices = {["default"] = 711.75}},
    ["rbxassetid://4470749525"] = {name = "Santa's Sleigh", prices = {["default"] = 13.12}},
    ["rbxassetid://4470749209"] = {name = "Sled", prices = {["default"] = 2.1}},
    ["rbxassetid://9342853829"] = {name = "Snow Plow", prices = {["default"] = 2.63}},
    ["rbxassetid://9343367876"] = {name = "Tundra Exploration Machine", prices = {["default"] = 2.1}},
    ["rbxassetid://1265142495"] = {name = "Snow Snowboard", prices = {["default"] = 384.21}},
    ["rbxassetid://7165482648"] = {name = "Speedboat", prices = {["default"] = 2.1}},
    ["rbxassetid://12719600101"] = {name = "Daisymobile", prices = {["default"] = 31.46}},
    ["rbxassetid://12792507038"] = {name = "Flower Truck", prices = {["default"] = 106.74}},
    ["rbxassetid://12996592162"] = {name = "Lavender Teapot Carriage", prices = {["default"] = 64.32}},
    ["rbxassetid://12996592079"] = {name = "Rose Petal Carriage", prices = {["default"] = 143.14}},
    ["rbxassetid://12996592010"] = {name = "Royal Crown Carriage", prices = {["default"] = 28.67}},
    ["rbxassetid://6504033423"] = {name = "Squirrel Car", prices = {["default"] = 2.63}},
    ["rbxassetid://6798176757"] = {name = "Standard Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://6797010981"] = {name = "Standard Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10224002323"] = {name = "Emperor's Chariot", prices = {["default"] = 9.22}},
    ["rbxassetid://10202931873"] = {name = "Orchid Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://10202932215"] = {name = "Hovercraft", prices = {["default"] = 2.1}},
    ["rbxassetid://10224209770"] = {name = "Planetary Core Car", prices = {["default"] = 2.1}},
    ["rbxassetid://10203332627"] = {name = "Medieval Wagon", prices = {["default"] = 2.1}},
    ["rbxassetid://13607580379"] = {name = "Beach Buggy", prices = {["default"] = 3.68}},
    ["rbxassetid://13683679951"] = {name = "Crabby Cruiser", prices = {["default"] = 51.18}},
    ["rbxassetid://3579315827"] = {name = "Surfboard", prices = {["default"] = 2.1}},
    ["rbxassetid://3186425945"] = {name = "SUV", prices = {["default"] = 2.1}},
    ["rbxassetid://1614139188"] = {name = "Multi-Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8727492188"] = {name = "Black Cab", prices = {["default"] = 2.1}},
    ["rbxassetid://8727477150"] = {name = "Yellow Taxi Cab", prices = {["default"] = 5.25}},
    ["rbxassetid://2783002443"] = {name = "Tiffany", prices = {["default"] = 13.13}},
    ["rbxassetid://3206264796"] = {name = "Tiny Convertible", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671636"] = {name = "Unicorn Cycle", prices = {["default"] = 157.97}},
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
    ["rbxassetid://1509328859"] = {name = "White Scooter", prices = {["default"] = 9.75}},
    ["rbxassetid://1306898856"] = {name = "White Skateboard", prices = {["default"] = 8.81}},
    ["rbxassetid://1256624956"] = {name = "White Snowboard", prices = {["default"] = 10.5}},
    ["rbxassetid://7165482807"] = {name = "Wing Trunk Car", prices = {["default"] = 17.99}},
    ["rbxassetid://8080952782"] = {name = "Festive Deliveries Present Truck", prices = {["default"] = 6.57}},
    ["rbxassetid://8190703270"] = {name = "Festive Deliveries Sleigh", prices = {["default"] = 6.57}},
    ["rbxassetid://7975097837"] = {name = "Festive Ice Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://8190703329"] = {name = "Toy Rescue Helicopter", prices = {["default"] = 9.18}},
    ["rbxassetid://11697121962"] = {name = "Candy Snowmobile", prices = {["default"] = 2.63}},
    ["rbxassetid://11574949668"] = {name = "Giant Snowball", prices = {["default"] = 153.12}},
    ["rbxassetid://11764928443"] = {name = "Gingerbread Sleigh", prices = {["default"] = 36.72}},
    ["rbxassetid://11706055135"] = {name = "Husky Sled", prices = {["default"] = 28.88}},
    ["rbxassetid://11466900358"] = {name = "Icebreaker Ship", prices = {["default"] = 2.1}},
    ["rbxassetid://11768005537"] = {name = "Ice Plane", prices = {["default"] = 34.13}},
    ["rbxassetid://11706157454"] = {name = "Snowblower Toboggan", prices = {["default"] = 3.14}},
    ["rbxassetid://11582939967"] = {name = "Strawberry Shortcake Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://11582928541"] = {name = "Strawberry Shortcake Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807321"] = {name = "Witch's Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1509321524"] = {name = "Wood Scooter", prices = {["default"] = 10.49}},
    ["rbxassetid://1306899055"] = {name = "Wood Skateboard", prices = {["default"] = 12.21}},
    ["rbxassetid://4361544852"] = {name = "Airplane Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4797806115"] = {name = "Angelic Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671618"] = {name = "Anna Rattle", prices = {["default"] = 3.29}},
    ["rbxassetid://4712355837"] = {name = "Astro Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4115251996"] = {name = "Axe Rattle", prices = {["default"] = 4.75}},
    ["rbxassetid://2657667102"] = {name = "Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779116"] = {name = "Balloons", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779170"] = {name = "Banana Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779233"] = {name = "Banana Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248143"] = {name = "Banjo", prices = {["default"] = 5.23}},
    ["rbxassetid://4470749845"] = {name = "Bauble Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468615"] = {name = "Briefcase Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907018"] = {name = "Bubblegum Machine Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046064"] = {name = "Bunny Plush", prices = {["default"] = 31.16}},
    ["rbxassetid://4470749083"] = {name = "Candle", prices = {["default"] = 2.1}},
    ["rbxassetid://6710107927"] = {name = "Candy Cannon", prices = {["default"] = 6851.25}},
    ["rbxassetid://3082046250"] = {name = "Carrot Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035756"] = {name = "Cat Plush", prices = {["default"] = 18.38}},
    ["rbxassetid://3009779289"] = {name = "Caticorn Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://3082047003"] = {name = "Chick Plush", prices = {["default"] = 28.86}},
    ["rbxassetid://3082046215"] = {name = "Chocolate Bunny Balloon", prices = {["default"] = 5.64}},
    ["rbxassetid://1257271764"] = {name = "Christmas Cat Rattle", prices = {["default"] = 3.94}},
    ["rbxassetid://1257273388"] = {name = "Christmas Doge Rattle", prices = {["default"] = 16.69}},
    ["rbxassetid://4470749153"] = {name = "Cookie Dough Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://10979219546"] = {name = "Cotton Candy Stand", prices = {["default"] = 5.15}},
    ["rbxassetid://4115248463"] = {name = "Creepy Balloon", prices = {["default"] = 3.94}},
    ["rbxassetid://2408035767"] = {name = "Croc Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248599"] = {name = "Crossbow Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468734"] = {name = "Cymbal Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://4822522594"] = {name = "Dandelion Propeller", prices = {["default"] = 5.2}},
    ["rbxassetid://4797806584"] = {name = "Didgeridoo", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779323"] = {name = "Donut Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3454109877"] = {name = "Donut Throw Toy", prices = {["default"] = 54.45}},
    ["rbxassetid://3486907555"] = {name = "Dragon Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779349"] = {name = "Duck Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046102"] = {name = "Easter Bunny Plush", prices = {["default"] = 6.56}},
    ["rbxassetid://1555803323"] = {name = "Egg Rattle", prices = {["default"] = 3.77}},
    ["rbxassetid://2408051109"] = {name = "Elephant Plush", prices = {["default"] = 3.89}},
    ["rbxassetid://4470750254"] = {name = "Elf Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://2657668953"] = {name = "Elf Rattle", prices = {["default"] = 3.56}},
    ["rbxassetid://5882028408"] = {name = "Eyeball Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035763"] = {name = "Fancy Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052395"] = {name = "Fancy Umbrella", prices = {["default"] = 6.55}},
    ["rbxassetid://3009779377"] = {name = "Flower Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291815"] = {name = "Flying Broomstick", prices = {["default"] = 4369.18}},
    ["rbxassetid://3454109803"] = {name = "Football Throw Toy", prices = {["default"] = 83.13}},
    ["rbxassetid://7368042855"] = {name = "Galaxy Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749638"] = {name = "Gift Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://1310513344"] = {name = "Glider", prices = {["default"] = 44.63}},
    ["rbxassetid://6936627177"] = {name = "Golden Maned Unicorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3142180004"] = {name = "Grappling Hook", prices = {["default"] = 3.03}},
    ["rbxassetid://3486907282"] = {name = "Griffin Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://1419098937"] = {name = "Heart Balloon", prices = {["default"] = 2.63}},
    ["rbxassetid://1419099271"] = {name = "Heart Plushie", prices = {["default"] = 2.1}},
    ["rbxassetid://2848331436"] = {name = "Heart Rattle", prices = {["default"] = 459.38}},
    ["rbxassetid://2657670910"] = {name = "Horse Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://3818347838"] = {name = "Hotdog Stand", prices = {["default"] = 3.94}},
    ["rbxassetid://4470749277"] = {name = "Ice Club Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779419"] = {name = "Ice Cream Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4361546643"] = {name = "Ice Cream Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749342"] = {name = "Ice Pick Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052390"] = {name = "Inflatable Sword", prices = {["default"] = 2.5}},
    ["rbxassetid://2408051119"] = {name = "Jackhammer", prices = {["default"] = 14.59}},
    ["rbxassetid://3486908136"] = {name = "Kangaroo Pogo", prices = {["default"] = 17.33}},
    ["rbxassetid://4822522509"] = {name = "Lavender Bundle", prices = {["default"] = 2.1}},
    ["rbxassetid://3523677453"] = {name = "Lemonade Stand", prices = {["default"] = 3.93}},
    ["rbxassetid://6475613071"] = {name = "Lime Slice Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051107"] = {name = "Llama Plush", prices = {["default"] = 9.17}},
    ["rbxassetid://4661940658"] = {name = "Magic House Door", prices = {["default"] = 13.12}},
    ["rbxassetid://3009779472"] = {name = "Marsh Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779496"] = {name = "Marsh Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099190"] = {name = "Monkey Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099046"] = {name = "Monkey Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670913"] = {name = "Noob Balloon", prices = {["default"] = 3.94}},
    ["rbxassetid://3009779607"] = {name = "Octopus Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749788"] = {name = "Ornament Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670921"] = {name = "Phoenix Plush", prices = {["default"] = 10.5}},
    ["rbxassetid://7368034465"] = {name = "Pink Cat Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544972"] = {name = "Plunger Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051114"] = {name = "Puppy Plush", prices = {["default"] = 3.66}},
    ["rbxassetid://3082046011"] = {name = "Rabbit Rattle", prices = {["default"] = 3.34}},
    ["rbxassetid://2408055079"] = {name = "Rainbow Wand", prices = {["default"] = 2.63}},
    ["rbxassetid://4470749750"] = {name = "Reindeer Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779583"] = {name = "Rocket Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749474"] = {name = "Santa Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750189"] = {name = "Santa Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468835"] = {name = "Scroll Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://6475612857"] = {name = "Shuttle Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5882028350"] = {name = "Skull Drum", prices = {["default"] = 7.87}},
    ["rbxassetid://4470749413"] = {name = "Sleigh Bells Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://6059308940"] = {name = "Snowball Launcher", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671626"] = {name = "Snowman Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749691"] = {name = "Snowman Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750120"] = {name = "Sock Chew Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052387"] = {name = "Squid Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://5061468930"] = {name = "Staff Ingredient", prices = {["default"] = 10.49}},
    ["rbxassetid://6768659222"] = {name = "Standard Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055085"] = {name = "Starpower Wand", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779638"] = {name = "Telescope Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4710374217"] = {name = "Tennis Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4464390422"] = {name = "Turkey Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://3570154347"] = {name = "Unicorn Plush", prices = {["default"] = 178.5}},
    ["rbxassetid://2408055086"] = {name = "Wooden Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4155284126"] = {name = "Zombie Buffalo Plush", prices = {["default"] = 56}},
    ["rbxassetid://4880426741"] = {name = "Adventurer's Hood", prices = {["default"] = 4.08}},
    ["rbxassetid://4880426585"] = {name = "Adventurer's Sword", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048254"] = {name = "Amber Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973461"] = {name = "Angel Wings", prices = {["default"] = 1089.67}},
    ["rbxassetid://6380734633"] = {name = "Antenna", prices = {["default"] = 2.1}},
    ["rbxassetid://4849972567"] = {name = "Aviators", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973554"] = {name = "Bat Wings", prices = {["default"] = 9.17}},
    ["rbxassetid://6380843886"] = {name = "Bee Hive", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734557"] = {name = "Bee Wings", prices = {["default"] = 7.51}},
    ["rbxassetid://4849973352"] = {name = "Beret", prices = {["default"] = 2.1}},
    ["rbxassetid://5881347869"] = {name = "Bewitched Hat", prices = {["default"] = 5.25}},
    ["rbxassetid://5415514537"] = {name = "Black 5 Panel Cap", prices = {["default"] = 2.63}},
    ["rbxassetid://5415514707"] = {name = "Black Boots", prices = {["default"] = 22.32}},
    ["rbxassetid://5415514845"] = {name = "Black Cozy Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515017"] = {name = "Black Designer Backpack", prices = {["default"] = 17.04}},
    ["rbxassetid://4849975075"] = {name = "Black Fedora", prices = {["default"] = 6.95}},
    ["rbxassetid://5415515284"] = {name = "Black Hightops", prices = {["default"] = 6.41}},
    ["rbxassetid://5415515507"] = {name = "Black Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426690"] = {name = "Black Scarf", prices = {["default"] = 9.17}},
    ["rbxassetid://5415515653"] = {name = "Black Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5444594385"] = {name = "Blue Butterfly Wings", prices = {["default"] = 23.63}},
    ["rbxassetid://4849980085"] = {name = "Blue Cat Ear Headphones", prices = {["default"] = 19.69}},
    ["rbxassetid://5415515800"] = {name = "Blue Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048365"] = {name = "Bone Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426624"] = {name = "Briefcase", prices = {["default"] = 2.1}},
    ["rbxassetid://6706595341"] = {name = "Bunny Ear Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975457"] = {name = "Buttoned Ushanka", prices = {["default"] = 52.5}},
    ["rbxassetid://4849978837"] = {name = "Buzz Off! Skateboard", prices = {["default"] = 5.99}},
    ["rbxassetid://5415516304"] = {name = "Cassette", prices = {["default"] = 2.61}},
    ["rbxassetid://4849975557"] = {name = "Chef Hat", prices = {["default"] = 18.09}},
    ["rbxassetid://6380734302"] = {name = "Cherry Earrings", prices = {["default"] = 3.93}},
    ["rbxassetid://6706591422"] = {name = "Chick Backpack", prices = {["default"] = 2.63}},
    ["rbxassetid://6706592723"] = {name = "Chick Hat", prices = {["default"] = 2.63}},
    ["rbxassetid://4849975633"] = {name = "Chicken Hat", prices = {["default"] = 23.6}},
    ["rbxassetid://4849972658"] = {name = "Clout Goggles", prices = {["default"] = 4.91}},
    ["rbxassetid://4849975702"] = {name = "Conductor Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4936545219"] = {name = "Cutlass", prices = {["default"] = 2.1}},
    ["rbxassetid://4849972740"] = {name = "Cyborg Shades", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037745"] = {name = "Daisy Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7601648534"] = {name = "Eco Blue Reusable Bottle Backpack", prices = {["default"] = 11.81}},
    ["rbxassetid://7542826699"] = {name = "Eco Blue Solar Panel Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810947"] = {name = "Eco Brown Branch Headphones", prices = {["default"] = 5.16}},
    ["rbxassetid://7542815049"] = {name = "Eco Brown Hiking Backpack", prices = {["default"] = 71.52}},
    ["rbxassetid://7542816175"] = {name = "Eco Green Leaf Afro", prices = {["default"] = 2.1}},
    ["rbxassetid://7542816369"] = {name = "Eco Green Leaf Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810810"] = {name = "Eco Orange Leaf Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542820583"] = {name = "Eco Orange Maple Cape", prices = {["default"] = 6.18}},
    ["rbxassetid://7542810709"] = {name = "Eco Orange Maple Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542817978"] = {name = "Eco Orange Maple Leaf Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://7542823324"] = {name = "Eco Orange Pumpkin Eyepatch", prices = {["default"] = 6.29}},
    ["rbxassetid://7542813412"] = {name = "Eco Red Cranberry Branch Wings", prices = {["default"] = 32.49}},
    ["rbxassetid://7542821672"] = {name = "Eco Red Mushroom Hood", prices = {["default"] = 3.93}},
    ["rbxassetid://6706593596"] = {name = "Egg Barrette", prices = {["default"] = 2.1}},
    ["rbxassetid://6706594347"] = {name = "Egg Glasses", prices = {["default"] = 2.63}},
    ["rbxassetid://4850383048"] = {name = "Elf Hat", prices = {["default"] = 45.94}},
    ["rbxassetid://4849976006"] = {name = "Explorer Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495463"] = {name = "Eyepatch", prices = {["default"] = 5.24}},
    ["rbxassetid://6060998776"] = {name = "Festive Tree Hat", prices = {["default"] = 2.63}},
    ["rbxassetid://4853278462"] = {name = "Firey Aura", prices = {["default"] = 2.63}},
    ["rbxassetid://4849979365"] = {name = "First Aid Bag", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976218"] = {name = "Flamenco Hat", prices = {["default"] = 3.92}},
    ["rbxassetid://6437127230"] = {name = "Flower Collar", prices = {["default"] = 3.59}},
    ["rbxassetid://6380734218"] = {name = "Flower Crown", prices = {["default"] = 2.63}},
    ["rbxassetid://5415517076"] = {name = "Flowery Hair Bow", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048455"] = {name = "Forgotten Flower", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734014"] = {name = "Froggy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://6060998635"] = {name = "Fur Boots", prices = {["default"] = 12.74}},
    ["rbxassetid://5415517473"] = {name = "Gold Chain", prices = {["default"] = 71.25}},
    ["rbxassetid://5415517604"] = {name = "Gold Circle Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://5415517745"] = {name = "Gold Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979471"] = {name = "Golden Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730894"] = {name = "Goth Shoes", prices = {["default"] = 91.7}},
    ["rbxassetid://4849976420"] = {name = "Green Lotus", prices = {["default"] = 10.5}},
    ["rbxassetid://7368039312"] = {name = "Growing Flower Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4489907389"] = {name = "Halo", prices = {["default"] = 1240.71}},
    ["rbxassetid://5444594659"] = {name = "Handheld", prices = {["default"] = 2.47}},
    ["rbxassetid://4849976512"] = {name = "Head Chef", prices = {["default"] = 170.63}},
    ["rbxassetid://6404037642"] = {name = "Headband", prices = {["default"] = 2.63}},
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
    ["rbxassetid://6380730271"] = {name = "Leprechaun Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278902"] = {name = "Luggage", prices = {["default"] = 2.1}},
    ["rbxassetid://5067924890"] = {name = "Monkey King Crown", prices = {["default"] = 27.54}},
    ["rbxassetid://4849977086"] = {name = "Monocle", prices = {["default"] = 5.98}},
    ["rbxassetid://4849979887"] = {name = "Moon Tome", prices = {["default"] = 6.41}},
    ["rbxassetid://4849976759"] = {name = "Morion", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048545"] = {name = "Nautilus Shell Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976912"] = {name = "Ninja Headband", prices = {["default"] = 2.45}},
    ["rbxassetid://6404037449"] = {name = "Orange Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727237"] = {name = "Orange Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977244"] = {name = "Party Crown", prices = {["default"] = 3.93}},
    ["rbxassetid://5415523249"] = {name = "Pearl Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727177"] = {name = "Picnic Basket", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518324"] = {name = "Pink 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518474"] = {name = "Pink Boots", prices = {["default"] = 11.8}},
    ["rbxassetid://5444594884"] = {name = "Pink Butterfly Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979637"] = {name = "Pink Cat Ear Headphones", prices = {["default"] = 51.76}},
    ["rbxassetid://5415518613"] = {name = "Pink Designer Backpack", prices = {["default"] = 5.71}},
    ["rbxassetid://4849972826"] = {name = "Pink Heart Glasses", prices = {["default"] = 66.83}},
    ["rbxassetid://5457768184"] = {name = "Pink Hightops", prices = {["default"] = 2.63}},
    ["rbxassetid://5415518811"] = {name = "Pink Instant Camera", prices = {["default"] = 2.63}},
    ["rbxassetid://4849977427"] = {name = "Pink Lotus", prices = {["default"] = 2.1}},
    ["rbxassetid://5415520296"] = {name = "Pink Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977514"] = {name = "Pirate Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://5444711861"] = {name = "Platinum Tiara", prices = {["default"] = 17.33}},
    ["rbxassetid://4849977607"] = {name = "Propeller Hat", prices = {["default"] = 108.81}},
    ["rbxassetid://4849972928"] = {name = "Purple Heart Glasses", prices = {["default"] = 2.63}},
    ["rbxassetid://6380727007"] = {name = "Purple Masquerade Mask", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977695"] = {name = "Purple Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037362"] = {name = "Rain Boots", prices = {["default"] = 59.07}},
    ["rbxassetid://5415520831"] = {name = "Rain Hat", prices = {["default"] = 2.63}},
    ["rbxassetid://7498079214"] = {name = "RB Battles Trophy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977830"] = {name = "Red Beanie", prices = {["default"] = 2.1}},
    ["rbxassetid://5415520972"] = {name = "Red Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521183"] = {name = "Red Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973276"] = {name = "Reindeer Antlers", prices = {["default"] = 2.63}},
    ["rbxassetid://4933495361"] = {name = "Respectful Mustache", prices = {["default"] = 94.5}},
    ["rbxassetid://8151013513"] = {name = "RGB Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978102"] = {name = "Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495425"] = {name = "Ruff", prices = {["default"] = 5.25}},
    ["rbxassetid://4849978200"] = {name = "Sailor Cap", prices = {["default"] = 128.07}},
    ["rbxassetid://4850382817"] = {name = "Santa Hat", prices = {["default"] = 211.31}},
    ["rbxassetid://5881348094"] = {name = "Scythe", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278537"] = {name = "Shadow Aura", prices = {["default"] = 49.88}},
    ["rbxassetid://4849980009"] = {name = "Shadow Shuriken", prices = {["default"] = 6.42}},
    ["rbxassetid://4849973681"] = {name = "Shadow Wings", prices = {["default"] = 114.72}},
    ["rbxassetid://4849972466"] = {name = "Shark Fin", prices = {["default"] = 8.56}},
    ["rbxassetid://4849973100"] = {name = "Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521379"] = {name = "Silver Chain", prices = {["default"] = 2.1}},
    ["rbxassetid://4849974099"] = {name = "Skeleton Shell", prices = {["default"] = 4.61}},
    ["rbxassetid://4849974434"] = {name = "Spike Collar", prices = {["default"] = 21.36}},
    ["rbxassetid://6380723429"] = {name = "Strawberry Hat", prices = {["default"] = 89.29}},
    ["rbxassetid://4849975162"] = {name = "Sun Tome", prices = {["default"] = 2.63}},
    ["rbxassetid://4849976090"] = {name = "Sushi Skateboard", prices = {["default"] = 33.09}},
    ["rbxassetid://4849976985"] = {name = "Turtle Shell", prices = {["default"] = 7.88}},
    ["rbxassetid://4849978035"] = {name = "Watermelon Backpack", prices = {["default"] = 9.19}},
    ["rbxassetid://5415522308"] = {name = "White Designer Backpack", prices = {["default"] = 3.94}},
    ["rbxassetid://5415522533"] = {name = "White Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979019"] = {name = "Windup Key", prices = {["default"] = 8.99}},
    ["rbxassetid://4849977314"] = {name = "Witch Hat", prices = {["default"] = 3.59}},
    ["rbxassetid://4849978608"] = {name = "Wizard Hat", prices = {["default"] = 3.73}},
    ["rbxassetid://5415522859"] = {name = "Yellow Designer Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://5415522973"] = {name = "Yellow Instant Camera", prices = {["default"] = 6.45}},
    ["rbxassetid://5415523115"] = {name = "Yellow Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277758"] = {name = "Airplane Stroller", prices = {["default"] = 26.5}},
    ["rbxassetid://2657667120"] = {name = "Baby Basket Stroller", prices = {["default"] = 48.57}},
    ["rbxassetid://2761277454"] = {name = "Balloon Stroller", prices = {["default"] = 2.63}},
    ["rbxassetid://3009779202"] = {name = "Banana Stroller", prices = {["default"] = 3.82}},
    ["rbxassetid://3082046286"] = {name = "Bunny Stroller", prices = {["default"] = 36.74}},
    ["rbxassetid://3009779260"] = {name = "Cannon Stroller", prices = {["default"] = 3.61}},
    ["rbxassetid://3269748269"] = {name = "Car Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6475616233"] = {name = "Catapult Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248341"] = {name = "Cauldron Stroller", prices = {["default"] = 5.99}},
    ["rbxassetid://2408051111"] = {name = "Cradle Stroller", prices = {["default"] = 59.05}},
    ["rbxassetid://4361544460"] = {name = "Crate Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3486905775"] = {name = "Dog House Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1408016951"] = {name = "Double Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1406692267"] = {name = "Droplet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277656"] = {name = "Duck Stroller", prices = {["default"] = 45.91}},
    ["rbxassetid://3082046174"] = {name = "Easter Egg Stroller", prices = {["default"] = 34.13}},
    ["rbxassetid://2761277703"] = {name = "Egg Stroller", prices = {["default"] = 2085.35}},
    ["rbxassetid://4822522123"] = {name = "Flower Stroller", prices = {["default"] = 9.86}},
    ["rbxassetid://3009779395"] = {name = "French Fries Stroller", prices = {["default"] = 7.23}},
    ["rbxassetid://3082046130"] = {name = "Half Egg Stroller", prices = {["default"] = 39.38}},
    ["rbxassetid://3486906113"] = {name = "Hatched Egg Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2848462165"] = {name = "Heart Stroller", prices = {["default"] = 196.87}},
    ["rbxassetid://6475613319"] = {name = "High Heel Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6967530077"] = {name = "Hover Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670917"] = {name = "Ice Cream Stroller", prices = {["default"] = 19.25}},
    ["rbxassetid://3486906383"] = {name = "Kangaroo Stroller", prices = {["default"] = 9.17}},
    ["rbxassetid://7368046225"] = {name = "Lunar Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936630605"] = {name = "Magic Carpet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936629525"] = {name = "Magic Moon Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6309085791"] = {name = "Palanquin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936631399"] = {name = "Pelican Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670918"] = {name = "Pizza Stroller", prices = {["default"] = 10.47}},
    ["rbxassetid://3009779443"] = {name = "Popsicle Stroller", prices = {["default"] = 7.85}},
    ["rbxassetid://6936628317"] = {name = "Princess Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://5882036757"] = {name = "Pumpkin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052388"] = {name = "Quad Stroller", prices = {["default"] = 303.07}},
    ["rbxassetid://2408035750"] = {name = "Race Car Stroller", prices = {["default"] = 62.95}},
    ["rbxassetid://6710108407"] = {name = "Rainbow Stroller", prices = {["default"] = 52.5}},
    ["rbxassetid://4470748252"] = {name = "Reindeer Stroller", prices = {["default"] = 3.92}},
    ["rbxassetid://8526099597"] = {name = "RGB Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2981204560"] = {name = "Rocket Ship Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://13986982302"] = {name = "Shopping Cart Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936628967"] = {name = "Teacup Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2982964426"] = {name = "Throne Stroller", prices = {["default"] = 4.5}},
    ["rbxassetid://2657671637"] = {name = "Trike Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544584"] = {name = "Triple Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277803"] = {name = "Unicorn Stroller", prices = {["default"] = 52.5}},
    ["rbxassetid://2466291803"] = {name = "Vampire Stroller", prices = {["default"] = 94.5}},
    ["rbxassetid://3066606234"] = {name = "Wheelbarrow Stroller", prices = {["default"] = 2.37}},
    ["rbxassetid://113061955717247"] = {name = "Admin Abuse Box", prices = {["default"] = 2.1}},
    ["rbxassetid://5888839551"] = {name = "Bat Box", prices = {["default"] = 48.01}},
    ["rbxassetid://4510471983"] = {name = "Golden Gift", prices = {["default"] = 1178.22}},
    ["rbxassetid://5057100696"] = {name = "Monkey Box", prices = {["default"] = 187.11}},
    ["rbxassetid://6240246974"] = {name = "Ox Box", prices = {["default"] = 6.57}},
    ["rbxassetid://5067925110"] = {name = "Premium Monkey Box", prices = {["default"] = 2277.45}},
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