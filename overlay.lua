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
    ["rbxassetid://137637490639925"] = {name = "Royal Mistletroll", prices = {["default"] = 350.63, ["Ride"] = 328.13, ["Fly|Ride"] = 551.24, ["Neon"] = 9187.5, ["Neon|Ride"] = 1765.91, ["Neon|Fly|Ride"] = 1977.64, ["Mega|Fly|Ride"] = 6775.6}},
    ["rbxassetid://140355753768438"] = {name = "Moonbeam Peacock", prices = {["default"] = 387.19, ["Ride"] = 408.33, ["Fly|Ride"] = 538.13, ["Neon|Ride"] = 2047.5, ["Neon|Fly|Ride"] = 2822.47}},
    ["rbxassetid://18117855573"] = {name = "Balloon Unicorn", prices = {["default"] = 6563.82, ["Fly"] = 6633.18, ["Ride"] = 5906.25, ["Fly|Ride"] = 5773.69, ["Neon|Fly|Ride"] = 19964.65, ["Mega|Fly|Ride"] = 71284.41}},
    ["rbxassetid://75782719698946"] = {name = "Red Dutch Guinea Pig", prices = {["default"] = 114.19, ["Ride"] = 199, ["Fly|Ride"] = 277.7, ["Neon"] = 640.5, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 738.97, ["Mega|Fly|Ride"] = 4516.36}},
    ["rbxassetid://5067924142"] = {name = "Albino Monkey", prices = {["default"] = 686.2, ["Ride"] = 724.13, ["Fly|Ride"] = 616.88, ["Neon|Fly|Ride"] = 1775.82, ["Mega|Fly|Ride"] = 4856.25}},
    ["rbxassetid://108312620331321"] = {name = "Villain Gibbon", prices = {["default"] = 5.24, ["Ride"] = 33.45, ["Fly|Ride"] = 82.58, ["Neon"] = 34.13, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 457.58, ["Mega"] = 353.61, ["Mega|Ride"] = 455.02, ["Mega|Fly|Ride"] = 353.61}},
    ["rbxassetid://17255958862"] = {name = "Alicorn", prices = {["default"] = 2.1, ["Fly"] = 19.67, ["Ride"] = 24.94, ["Fly|Ride"] = 56.44, ["Neon"] = 15.74, ["Neon|Fly"] = 63.52, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 107.63, ["Mega"] = 127.3, ["Mega|Ride"] = 203.44, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://90170598608675"] = {name = "Moonbeam Butterfly", prices = {["default"] = 137.43, ["Ride"] = 156.65, ["Neon"] = 656.25, ["Neon|Fly"] = 846.76, ["Neon|Ride"] = 833.2, ["Neon|Fly|Ride"] = 1693.92, ["Mega"] = 1835.77, ["Mega|Ride"] = 1903.54, ["Mega|Fly|Ride"] = 1517.45}},
    ["rbxassetid://7126722445"] = {name = "Goldhorn", prices = {["default"] = 19.47, ["Fly"] = 152.43, ["Ride"] = 28.6, ["Fly|Ride"] = 89.25, ["Neon"] = 303.62, ["Neon|Ride"] = 169.41, ["Neon|Fly|Ride"] = 211.76, ["Mega"] = 2100, ["Mega|Ride"] = 2730, ["Mega|Fly|Ride"] = 853.14}},
    ["rbxassetid://13186021971"] = {name = "Cuddly Candle", prices = {["default"] = 19.69, ["Fly"] = 42.36, ["Ride"] = 27.57, ["Fly|Ride"] = 49.33, ["Neon"] = 184.17, ["Neon|Ride"] = 113.3, ["Neon|Fly|Ride"] = 194.25, ["Mega|Fly|Ride"] = 867.93}},
    ["rbxassetid://14146196672"] = {name = "Gargoyle", prices = {["default"] = 31.5, ["Fly"] = 136.5, ["Ride"] = 54, ["Fly|Ride"] = 78.75, ["Neon"] = 274.32, ["Neon|Fly"] = 341.15, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 303.44, ["Mega|Fly|Ride"] = 847.28}},
    ["rbxassetid://129762233626342"] = {name = "Royal Moon Egg", prices = {["default"] = 61.69}},
    ["rbxassetid://89693546199400"] = {name = "Cupid Dragon", prices = {["default"] = 376.69, ["Fly"] = 380.63, ["Ride"] = 407.65, ["Fly|Ride"] = 376.57, ["Neon|Ride"] = 1217.51, ["Neon|Fly|Ride"] = 1062.46, ["Mega|Ride"] = 5005.06, ["Mega|Fly|Ride"] = 10586.86}},
    ["rbxassetid://8665606875"] = {name = "Dancing Dragon", prices = {["default"] = 119.44, ["Fly"] = 118.13, ["Ride"] = 76.13, ["Fly|Ride"] = 123.38, ["Neon|Ride"] = 563.24, ["Neon|Fly|Ride"] = 545.2, ["Mega|Fly|Ride"] = 2454.04}},
    ["rbxassetid://110411427278536"] = {name = "Huntsman Robin", prices = {["default"] = 2.1, ["Ride"] = 25.41, ["Neon"] = 13.65, ["Neon|Ride"] = 61.42, ["Mega"] = 91.88, ["Mega|Ride"] = 319.74, ["Mega|Fly|Ride"] = 197.96}},
    ["rbxassetid://10925517718"] = {name = "Lava Dragon", prices = {["default"] = 122.07, ["Fly"] = 131.24, ["Ride"] = 105, ["Fly|Ride"] = 141.84, ["Neon"] = 500.07, ["Neon|Ride"] = 423.49, ["Neon|Fly|Ride"] = 393.74, ["Mega|Fly|Ride"] = 1811.24}},
    ["rbxassetid://4797806482"] = {name = "Diamond Griffin", prices = {["default"] = 2.1, ["Fly"] = 30.9, ["Ride"] = 16.99, ["Fly|Ride"] = 39.38, ["Neon"] = 13.48, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 56.44, ["Neon|Fly|Ride"] = 111.57, ["Mega"] = 1019.82, ["Mega|Ride"] = 283.5, ["Mega|Fly|Ride"] = 246.75}},
    ["rbxassetid://122648024705835"] = {name = "Scarebear", prices = {["default"] = 26.25, ["Ride"] = 39.38, ["Fly|Ride"] = 102.38, ["Neon"] = 128.62, ["Neon|Ride"] = 124.69, ["Neon|Fly|Ride"] = 236.25, ["Mega"] = 1101.05, ["Mega|Ride"] = 1019.82, ["Mega|Fly|Ride"] = 797.99}},
    ["rbxassetid://13104102169"] = {name = "Danger Egg", prices = {["default"] = 40.69}},
    ["rbxassetid://133163961974577"] = {name = "2D Doggy", prices = {["default"] = 55.13, ["Ride"] = 79.41, ["Fly|Ride"] = 393.75, ["Neon"] = 282.61, ["Neon|Fly"] = 423.39, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 455.02, ["Mega"] = 1977.64, ["Mega|Ride"] = 1588.05, ["Mega|Fly|Ride"] = 1785}},
    ["rbxassetid://126071806166898"] = {name = "Evil Chick", prices = {["default"] = 6.57, ["Ride"] = 28.88, ["Fly|Ride"] = 140.89, ["Neon"] = 52.5, ["Neon|Ride"] = 99.53, ["Neon|Fly|Ride"] = 156.71, ["Mega"] = 1751.78, ["Mega|Ride"] = 463.73, ["Mega|Fly|Ride"] = 412.13}},
    ["rbxassetid://5721843247"] = {name = "Dodo", prices = {["default"] = 39.38, ["Fly"] = 139.73, ["Ride"] = 53.82, ["Fly|Ride"] = 114.19, ["Neon"] = 152.39, ["Neon|Ride"] = 165.87, ["Neon|Fly|Ride"] = 156.71, ["Mega"] = 1312.5, ["Mega|Fly|Ride"] = 905.19}},
    ["rbxassetid://119640582603552"] = {name = "Violet Butterfly", prices = {["default"] = 49.27, ["Ride"] = 57.18, ["Fly|Ride"] = 184.17, ["Neon"] = 141.84, ["Neon|Fly"] = 1129.36, ["Neon|Ride"] = 282.69, ["Neon|Fly|Ride"] = 367.38, ["Mega"] = 935.89, ["Mega|Ride"] = 4234.76, ["Mega|Fly|Ride"] = 1268.32}},
    ["rbxassetid://16088264958"] = {name = "Volcanic Rhino", prices = {["default"] = 21.87, ["Ride"] = 34.13, ["Fly|Ride"] = 103.74, ["Neon"] = 140.39, ["Neon|Ride"] = 338.58, ["Neon|Fly|Ride"] = 334.56, ["Mega"] = 1207.92, ["Mega|Ride"] = 1422.75, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://75251818654427"] = {name = "Apple Owl", prices = {["default"] = 39.38, ["Fly"] = 152.43, ["Ride"] = 84.69, ["Neon"] = 157.47, ["Neon|Fly"] = 1129.36, ["Neon|Ride"] = 166.32, ["Neon|Fly|Ride"] = 282.69, ["Mega|Ride"] = 3176.08, ["Mega|Fly|Ride"] = 789.8}},
    ["rbxassetid://3181727433"] = {name = "Dragon", prices = {["default"] = 2.63, ["Fly"] = 14.43, ["Ride"] = 15.75, ["Fly|Ride"] = 41.94, ["Neon"] = 23.62, ["Neon|Fly"] = 59.07, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 98.34, ["Mega"] = 153.44, ["Mega|Fly"] = 236.25, ["Mega|Ride"] = 212.58, ["Mega|Fly|Ride"] = 295.32}},
    ["rbxassetid://121496682360324"] = {name = "Sugar Axolotl", prices = {["default"] = 308.1, ["Fly"] = 459.38, ["Ride"] = 324.95, ["Fly|Ride"] = 354.77, ["Neon"] = 1364.57, ["Neon|Ride"] = 1691.79, ["Neon|Fly|Ride"] = 1229.64, ["Mega"] = 10586.86, ["Mega|Fly|Ride"] = 5421.94}},
    ["rbxassetid://11694854226"] = {name = "Shetland Pony Light Brown", prices = {["default"] = 11.82, ["Ride"] = 26.25, ["Fly|Ride"] = 141.84, ["Neon"] = 565.22, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 189.52}},
    ["rbxassetid://4797806957"] = {name = "Golden Unicorn", prices = {["default"] = 4.86, ["Fly"] = 29.92, ["Ride"] = 15.75, ["Fly|Ride"] = 44.79, ["Neon"] = 56.44, ["Neon|Ride"] = 67.75, ["Neon|Fly|Ride"] = 126.98, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 563.24}},
    ["rbxassetid://110822620060051"] = {name = "Frost Phoenix", prices = {["default"] = 54.64, ["Fly"] = 85.32, ["Ride"] = 69.49, ["Fly|Ride"] = 125.96, ["Neon"] = 204.75, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 262.5, ["Mega|Ride"] = 1181.25, ["Mega|Fly|Ride"] = 960.24}},
    ["rbxassetid://13894724323"] = {name = "Billy Goat", prices = {["default"] = 11.64, ["Ride"] = 33.88, ["Fly|Ride"] = 115.5, ["Neon"] = 70.75, ["Neon|Ride"] = 91.07, ["Neon|Fly|Ride"] = 182.01, ["Mega"] = 1575, ["Mega|Ride"] = 455.02}},
    ["rbxassetid://123037843357105"] = {name = "Glormy Leo", prices = {["default"] = 142.54, ["Fly"] = 262.5, ["Ride"] = 217.88, ["Fly|Ride"] = 255.94, ["Neon"] = 657.57, ["Neon|Ride"] = 609.2, ["Neon|Fly|Ride"] = 708.75, ["Mega"] = 6352.13, ["Mega|Fly|Ride"] = 2100}},
    ["rbxassetid://12479078933"] = {name = "Southeast Asia Egg", prices = {["default"] = 30.18}},
    ["rbxassetid://122739780018633"] = {name = "Quetzalcoatl", prices = {["default"] = 2.1, ["Fly"] = 23.03, ["Ride"] = 20.98, ["Fly|Ride"] = 61.4, ["Neon"] = 13.13, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 62.84, ["Neon|Fly|Ride"] = 65.62, ["Mega"] = 136.21, ["Mega|Fly"] = 224.1, ["Mega|Ride"] = 126, ["Mega|Fly|Ride"] = 388.5}},
    ["rbxassetid://70953296065239"] = {name = "Frostbite Bear", prices = {["default"] = 301.88, ["Fly"] = 423.39, ["Ride"] = 309.75, ["Fly|Ride"] = 354.42, ["Neon"] = 1668.18, ["Neon|Ride"] = 1246.88, ["Neon|Fly|Ride"] = 1521.19, ["Mega|Ride"] = 51188, ["Mega|Fly|Ride"] = 5817.49}},
    ["rbxassetid://14978701948"] = {name = "Scarecrow Crow", prices = {["default"] = 7.25, ["Fly"] = 28.6, ["Ride"] = 27.57, ["Fly|Ride"] = 79.37, ["Neon"] = 80.46, ["Neon|Fly"] = 141.84, ["Neon|Ride"] = 84.76, ["Neon|Fly|Ride"] = 141.88, ["Mega"] = 648.38, ["Mega|Fly"] = 1062.46, ["Mega|Ride"] = 515.6, ["Mega|Fly|Ride"] = 513.21}},
    ["rbxassetid://11191341630"] = {name = "Jousting Horse", prices = {["default"] = 90.03, ["Ride"] = 113.77, ["Fly|Ride"] = 189, ["Neon"] = 774.79, ["Neon|Ride"] = 472.5, ["Neon|Fly|Ride"] = 539.44, ["Mega|Ride"] = 6074.25, ["Mega|Fly|Ride"] = 2020.67}},
    ["rbxassetid://76801905892592"] = {name = "Royal Aztec Egg", prices = {["default"] = 36.75}},
    ["rbxassetid://98801943598121"] = {name = "Priceless Shrimp", prices = {["default"] = 16.93, ["Ride"] = 70.92, ["Fly|Ride"] = 262.5, ["Neon"] = 138.55, ["Neon|Ride"] = 205.41, ["Neon|Fly|Ride"] = 591.51, ["Mega"] = 704.26, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 706.15}},
    ["rbxassetid://95214789806437"] = {name = "Aztec Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://18515755354"] = {name = "Cheetah", prices = {["default"] = 164.07, ["Ride"] = 192.93, ["Neon"] = 738.8, ["Neon|Ride"] = 711.38, ["Neon|Fly|Ride"] = 907.6, ["Mega|Fly|Ride"] = 2352}},
    ["rbxassetid://18117855114"] = {name = "Corn Doggo", prices = {["default"] = 156.71, ["Ride"] = 157.86, ["Fly|Ride"] = 286.31, ["Neon"] = 943.69, ["Neon|Ride"] = 282.69, ["Neon|Fly|Ride"] = 763.28, ["Mega"] = 1750.88, ["Mega|Fly|Ride"] = 1509.38}},
    ["rbxassetid://8972175010"] = {name = "Woodland Egg", prices = {["default"] = 47.33}},
    ["rbxassetid://3710823011"] = {name = "Golden Penguin", prices = {["default"] = 53.82, ["Fly"] = 91.01, ["Ride"] = 42, ["Fly|Ride"] = 82.69, ["Neon"] = 454.86, ["Neon|Ride"] = 409.73, ["Neon|Fly|Ride"] = 391.13, ["Mega"] = 4234.76, ["Mega|Fly|Ride"] = 1447.69}},
    ["rbxassetid://136490701345923"] = {name = "Glormy Crab", prices = {["default"] = 3.94, ["Fly"] = 52.48, ["Ride"] = 21, ["Fly|Ride"] = 141.84, ["Neon"] = 20.12, ["Neon|Fly"] = 57.18, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 211.76, ["Mega"] = 183.4, ["Mega|Fly"] = 371.98, ["Mega|Ride"] = 226.57, ["Mega|Fly|Ride"] = 318.52}},
    ["rbxassetid://14782580581"] = {name = "Vampire Dragon", prices = {["default"] = 313.69, ["Fly"] = 301.88, ["Ride"] = 288.74, ["Fly|Ride"] = 373.73, ["Neon|Ride"] = 3811.27, ["Neon|Fly|Ride"] = 2625, ["Mega|Fly"] = 4967.37, ["Mega|Fly|Ride"] = 4956}},
    ["rbxassetid://88405494856204"] = {name = "Solaris", prices = {["default"] = 71.68, ["Fly"] = 108.94, ["Ride"] = 77.44, ["Fly|Ride"] = 123.25, ["Neon"] = 280.88, ["Neon|Fly"] = 303.62, ["Neon|Ride"] = 303.73, ["Neon|Fly|Ride"] = 308.7, ["Mega"] = 1588.05, ["Mega|Fly|Ride"] = 7159.69}},
    ["rbxassetid://84468510887759"] = {name = "Orchid Butterfly", prices = {["default"] = 2581.69, ["Ride"] = 3098.91, ["Fly|Ride"] = 2454.38, ["Neon"] = 15162.5, ["Neon|Fly|Ride"] = 14418.25}},
    ["rbxassetid://11109286837"] = {name = "Lava Wolf", prices = {["default"] = 26.24, ["Fly"] = 70.92, ["Ride"] = 47.25, ["Fly|Ride"] = 105, ["Neon"] = 247.69, ["Neon|Ride"] = 232.36, ["Neon|Fly|Ride"] = 667.73, ["Mega"] = 1905.65, ["Mega|Ride"] = 1890.82, ["Mega|Fly|Ride"] = 1239.74}},
    ["rbxassetid://12403863809"] = {name = "Albino Gorilla", prices = {["default"] = 99.46, ["Ride"] = 120.58, ["Fly|Ride"] = 148.19, ["Neon"] = 656.25, ["Neon|Ride"] = 455.02, ["Neon|Fly|Ride"] = 589.24, ["Mega"] = 6352.13, ["Mega|Fly|Ride"] = 2381.96}},
    ["rbxassetid://6060988121"] = {name = "Snow Owl", prices = {["default"] = 22.76, ["Fly"] = 36.74, ["Ride"] = 35.44, ["Fly|Ride"] = 92.69, ["Neon"] = 170.63, ["Neon|Fly"] = 172.87, ["Neon|Ride"] = 127.08, ["Neon|Fly|Ride"] = 183.74, ["Mega"] = 846.97, ["Mega|Ride"] = 713.23, ["Mega|Fly|Ride"] = 654.94}},
    ["rbxassetid://112630556645658"] = {name = "Moon Egg", prices = {["default"] = 9.18}},
    ["rbxassetid://10357473556"] = {name = "Golden Chow-Chow", prices = {["default"] = 52.5, ["Ride"] = 49.75, ["Fly|Ride"] = 129.92, ["Neon|Ride"] = 525, ["Mega|Fly|Ride"] = 1302.87}},
    ["rbxassetid://5721843384"] = {name = "Fossil Egg", prices = {["default"] = 44.63}},
    ["rbxassetid://92775688228060"] = {name = "Papa Moose", prices = {["default"] = 208.69, ["Ride"] = 211.63, ["Fly|Ride"] = 273.09, ["Neon"] = 1362.21, ["Neon|Ride"] = 1256.68, ["Neon|Fly|Ride"] = 906.25, ["Mega|Fly|Ride"] = 5775}},
    ["rbxassetid://12479991588"] = {name = "Frost Unicorn", prices = {["default"] = 632.71, ["Ride"] = 508.2, ["Fly|Ride"] = 551.25, ["Neon|Ride"] = 2124.88, ["Neon|Fly|Ride"] = 2084.19, ["Mega|Fly|Ride"] = 5549.64}},
    ["rbxassetid://9661880325"] = {name = "Zodiac Minion Egg", prices = {["default"] = 6.33}},
    ["rbxassetid://7126719832"] = {name = "Phoenix", prices = {["default"] = 24.9, ["Fly"] = 42.3, ["Ride"] = 39.34, ["Fly|Ride"] = 61.44, ["Neon"] = 211.7, ["Neon|Fly"] = 303.62, ["Neon|Ride"] = 159, ["Neon|Fly|Ride"] = 153.29, ["Mega|Ride"] = 833.2, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://119386690822810"] = {name = "Royal Fairytale Egg", prices = {["default"] = 9.19}},
    ["rbxassetid://4440866299"] = {name = "Crow", prices = {["default"] = 5118.75, ["Fly|Ride"] = 4987.5, ["Neon|Fly"] = 14404.03, ["Neon|Fly|Ride"] = 10498.69, ["Mega|Fly|Ride"] = 40473.57}},
    ["rbxassetid://4797806531"] = {name = "Diamond Unicorn", prices = {["default"] = 10.49, ["Fly"] = 52.94, ["Ride"] = 26.24, ["Fly|Ride"] = 53.82, ["Neon"] = 75.43, ["Neon|Ride"] = 107.63, ["Neon|Fly|Ride"] = 222.48, ["Mega"] = 1270.43, ["Mega|Ride"] = 1514.63, ["Mega|Fly|Ride"] = 846.97}},
    ["rbxassetid://88817325500927"] = {name = "Kraken", prices = {["default"] = 11.81, ["Fly"] = 79.41, ["Ride"] = 28.6, ["Fly|Ride"] = 105.6, ["Neon"] = 107.98, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 846.97, ["Mega|Ride"] = 422.43, ["Mega|Fly|Ride"] = 455.02}},
    ["rbxassetid://9490243442"] = {name = "Diamond King Penguin", prices = {["default"] = 136.57, ["Fly"] = 131.25, ["Ride"] = 125.96, ["Fly|Ride"] = 147, ["Neon|Ride"] = 519.83, ["Neon|Fly|Ride"] = 577.55}},
    ["rbxassetid://107787284008278"] = {name = "Primal Kaijunior", prices = {["default"] = 5.25, ["Ride"] = 33, ["Fly|Ride"] = 141.84, ["Neon"] = 85.32, ["Neon|Ride"] = 113.3, ["Neon|Fly|Ride"] = 266.19, ["Mega"] = 1129.64, ["Mega|Ride"] = 542.07, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://4506837037"] = {name = "Arctic Reindeer", prices = {["default"] = 1903.07, ["Fly"] = 1575, ["Ride"] = 1754.16, ["Fly|Ride"] = 1691.82, ["Neon|Fly|Ride"] = 3675, ["Mega|Fly|Ride"] = 10500}},
    ["rbxassetid://4184878149"] = {name = "Bat Dragon", prices = {["default"] = 34897.24, ["Fly"] = 56450.15, ["Ride"] = 30187.5, ["Fly|Ride"] = 24990, ["Neon|Fly"] = 74293.23, ["Neon|Ride"] = 65625, ["Neon|Fly|Ride"] = 62998.95, ["Mega"] = 210000, ["Mega|Fly|Ride"] = 191575.48}},
    ["rbxassetid://118641789458122"] = {name = "Gilded Snake", prices = {["default"] = 11.82, ["Ride"] = 33, ["Fly|Ride"] = 211.7, ["Neon"] = 169.36, ["Neon|Ride"] = 79.42, ["Neon|Fly|Ride"] = 295.32, ["Mega"] = 1468.69, ["Mega|Ride"] = 864.52, ["Mega|Fly|Ride"] = 954.84}},
    ["rbxassetid://71844856693163"] = {name = "Purrowl", prices = {["default"] = 2.1, ["Fly"] = 42.36, ["Ride"] = 28.65, ["Fly|Ride"] = 76.22, ["Neon"] = 13.12, ["Neon|Fly"] = 57.18, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 98.44, ["Mega"] = 101.07, ["Mega|Fly"] = 197.99, ["Mega|Ride"] = 136.5, ["Mega|Fly|Ride"] = 316.32}},
    ["rbxassetid://7195311687"] = {name = "Mythic Egg", prices = {["default"] = 23.63}},
    ["rbxassetid://102330087609546"] = {name = "Fire Mare", prices = {["default"] = 2.1, ["Ride"] = 32.83, ["Fly|Ride"] = 99.5, ["Neon"] = 44.88, ["Neon|Ride"] = 52.36, ["Neon|Fly|Ride"] = 177.17, ["Mega"] = 261.19, ["Mega|Fly"] = 656.25, ["Mega|Ride"] = 303.73, ["Mega|Fly|Ride"] = 535.78}},
    ["rbxassetid://16659215347"] = {name = "Candyfloss Chick", prices = {["default"] = 960.75, ["Ride"] = 927.07, ["Fly|Ride"] = 1036.88, ["Neon|Fly|Ride"] = 2754.94, ["Mega|Fly|Ride"] = 12267}},
    ["rbxassetid://9281950769"] = {name = "Sugar Glider", prices = {["default"] = 1298.07, ["Ride"] = 1253.44, ["Fly|Ride"] = 1114.52, ["Neon|Fly|Ride"] = 4086.54, ["Mega|Fly|Ride"] = 15225}},
    ["rbxassetid://15485137935"] = {name = "Fleur De Ice", prices = {["default"] = 13.11, ["Fly"] = 52.35, ["Ride"] = 31.48, ["Fly|Ride"] = 72.19, ["Neon"] = 72.19, ["Neon|Ride"] = 87.94, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 455.02, ["Mega|Ride"] = 303.73, ["Mega|Fly|Ride"] = 717.78}},
    ["rbxassetid://6498256269"] = {name = "Ocean Egg", prices = {["default"] = 36.75}},
    ["rbxassetid://8704877940"] = {name = "Lavender Dragon", prices = {["default"] = 53.86, ["Fly"] = 101.06, ["Ride"] = 72.19, ["Fly|Ride"] = 130.2, ["Neon"] = 418.48, ["Neon|Ride"] = 402.7, ["Neon|Fly|Ride"] = 362.09, ["Mega|Fly|Ride"] = 10617.54}},
    ["rbxassetid://13685038182"] = {name = "Leviathan", prices = {["default"] = 65.63, ["Ride"] = 136.87, ["Fly|Ride"] = 160.9, ["Neon"] = 450.19, ["Neon|Ride"] = 521.01, ["Neon|Fly|Ride"] = 520.89, ["Mega|Fly|Ride"] = 1897.38}},
    ["rbxassetid://4797806358"] = {name = "Diamond Dragon", prices = {["default"] = 2.61, ["Ride"] = 18.35, ["Fly|Ride"] = 44.49, ["Neon"] = 39.38, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 152.44, ["Mega|Fly|Ride"] = 910.03}},
    ["rbxassetid://5862774327"] = {name = "Cerberus", prices = {["default"] = 60.9, ["Fly"] = 70.7, ["Ride"] = 65.41, ["Fly|Ride"] = 111.56, ["Neon|Ride"] = 315.51, ["Neon|Fly|Ride"] = 325.03, ["Mega|Fly|Ride"] = 1053.12}},
    ["rbxassetid://74012786571707"] = {name = "Three Blind Mice", prices = {["default"] = 2.1, ["Ride"] = 31.5, ["Fly|Ride"] = 92.09, ["Neon"] = 21, ["Neon|Ride"] = 152.44, ["Neon|Fly|Ride"] = 211.76, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 616.54}},
    ["rbxassetid://15931348363"] = {name = "Criosphinx", prices = {["default"] = 10.5, ["Fly"] = 55.06, ["Ride"] = 33.88, ["Fly|Ride"] = 95.82, ["Neon"] = 52.5, ["Neon|Ride"] = 103.59, ["Neon|Fly|Ride"] = 138.7, ["Mega"] = 1050, ["Mega|Fly|Ride"] = 466.9}},
    ["rbxassetid://118278167134251"] = {name = "Influencer Gibbon", prices = {["default"] = 18.38, ["Ride"] = 42.36, ["Neon"] = 131.25, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 628.87, ["Mega|Ride"] = 557.94, ["Mega|Fly|Ride"] = 635.22}},
    ["rbxassetid://17059982206"] = {name = "Dimorphodon", prices = {["default"] = 14.21, ["Fly"] = 84.69, ["Ride"] = 27.57, ["Fly|Ride"] = 59.01, ["Neon"] = 28.6, ["Neon|Ride"] = 112.88, ["Neon|Fly|Ride"] = 156.71, ["Mega|Fly|Ride"] = 528.3}},
    ["rbxassetid://119212313534429"] = {name = "Giant Panda", prices = {["default"] = 7052.07, ["Ride"] = 5570.25, ["Fly|Ride"] = 5512.5, ["Neon"] = 35281.61, ["Neon|Fly|Ride"] = 23997.24}},
    ["rbxassetid://6060998707"] = {name = "Frost Fury", prices = {["default"] = 237.57, ["Fly"] = 268.36, ["Ride"] = 223.12, ["Fly|Ride"] = 271.68, ["Neon"] = 656.25, ["Neon|Fly|Ride"] = 585.38, ["Mega|Fly|Ride"] = 1573.43}},
    ["rbxassetid://88882779021298"] = {name = "Kitty Bat", prices = {["default"] = 15.75, ["Fly"] = 52.35, ["Ride"] = 48.7, ["Fly|Ride"] = 101.07, ["Neon"] = 66.77, ["Neon|Ride"] = 112.88, ["Neon|Fly|Ride"] = 186.38, ["Mega"] = 309.75, ["Mega|Fly"] = 455.44, ["Mega|Ride"] = 324.18, ["Mega|Fly|Ride"] = 367.15}},
    ["rbxassetid://16441372760"] = {name = "Diamond Mahi Mahi", prices = {["default"] = 2.1, ["Ride"] = 15.74, ["Fly|Ride"] = 52.47, ["Neon"] = 26.25, ["Neon|Ride"] = 76.22, ["Mega"] = 455.02}},
    ["rbxassetid://3199974169"] = {name = "Royal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://84714602656867"] = {name = "Slimingo", prices = {["default"] = 24.94, ["Fly"] = 120.73, ["Ride"] = 68.16, ["Fly|Ride"] = 133.88, ["Neon"] = 120.75, ["Neon|Fly"] = 303.62, ["Neon|Ride"] = 369.37, ["Neon|Fly|Ride"] = 307, ["Mega"] = 353.07, ["Mega|Ride"] = 418.95, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://3409443710"] = {name = "Giraffe", prices = {["default"] = 15318.89, ["Ride"] = 15166.48, ["Fly|Ride"] = 12178.69, ["Neon|Fly|Ride"] = 23625, ["Mega|Fly|Ride"] = 131250}},
    ["rbxassetid://121215031043780"] = {name = "Velocirooster", prices = {["default"] = 80.07, ["Ride"] = 97.13, ["Fly|Ride"] = 182.44, ["Neon"] = 328.13, ["Neon|Ride"] = 381.14, ["Neon|Fly|Ride"] = 395.96, ["Mega"] = 2259.26, ["Mega|Fly|Ride"] = 2043.28}},
    ["rbxassetid://5067925034"] = {name = "Ninja Monkey", prices = {["default"] = 52.43, ["Fly"] = 100.09, ["Ride"] = 75.86, ["Fly|Ride"] = 94.49, ["Neon|Fly"] = 454.86, ["Neon|Ride"] = 335.58, ["Neon|Fly|Ride"] = 335.98, ["Mega|Fly|Ride"] = 1470}},
    ["rbxassetid://10618035564"] = {name = "Baku", prices = {["default"] = 7.88, ["Ride"] = 22.6, ["Fly|Ride"] = 52.38, ["Neon"] = 69.98, ["Neon|Ride"] = 91.02, ["Neon|Fly|Ride"] = 129.94, ["Mega"] = 409.73, ["Mega|Ride"] = 477.77, ["Mega|Fly|Ride"] = 390.96}},
    ["rbxassetid://13665641282"] = {name = "Shark Puppy", prices = {["default"] = 485.63, ["Ride"] = 497.44, ["Fly|Ride"] = 662.82, ["Neon"] = 2256.58, ["Neon|Ride"] = 1575, ["Neon|Fly|Ride"] = 1666.03, ["Mega|Ride"] = 6669.73, ["Mega|Fly|Ride"] = 6103.13}},
    ["rbxassetid://119447343321908"] = {name = "Tealwood Monster", prices = {["default"] = 3.94, ["Ride"] = 94.5, ["Fly|Ride"] = 96.33, ["Neon"] = 25.03, ["Neon|Ride"] = 57.46, ["Neon|Fly|Ride"] = 211.76, ["Mega"] = 131.1, ["Mega|Ride"] = 190.14, ["Mega|Fly|Ride"] = 728.44}},
    ["rbxassetid://85568505745239"] = {name = "Latte Kitsune", prices = {["default"] = 86.51, ["Fly"] = 131.25, ["Ride"] = 114.58, ["Fly|Ride"] = 175.88, ["Neon"] = 439.26, ["Neon|Ride"] = 439.03, ["Neon|Fly|Ride"] = 426.56, ["Mega|Ride"] = 1751.08, ["Mega|Fly|Ride"] = 1572.38}},
    ["rbxassetid://3181727727"] = {name = "Griffin", prices = {["default"] = 11.21, ["Fly"] = 18.36, ["Ride"] = 15.89, ["Fly|Ride"] = 27.57, ["Neon"] = 42.36, ["Neon|Fly"] = 152.39, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 2540.86, ["Mega|Fly|Ride"] = 527.82}},
    ["rbxassetid://4822753215"] = {name = "Golden Egg", prices = {["default"] = 6.57}},
    ["rbxassetid://116463571924920"] = {name = "Prismatic Butterfly", prices = {["default"] = 45.75, ["Ride"] = 65.63, ["Fly|Ride"] = 113.27, ["Neon"] = 493.24, ["Neon|Fly"] = 1693.51, ["Neon|Ride"] = 248.8, ["Neon|Fly|Ride"] = 353.07, ["Mega"] = 1270.43, ["Mega|Ride"] = 1321.25, ["Mega|Fly|Ride"] = 1253.31}},
    ["rbxassetid://8596153183"] = {name = "Chameleon", prices = {["default"] = 10.49, ["Fly"] = 107.23, ["Ride"] = 26.98, ["Fly|Ride"] = 91.04, ["Neon"] = 94.81, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 101.48, ["Neon|Fly|Ride"] = 136.52, ["Mega"] = 586.52, ["Mega|Ride"] = 511.88}},
    ["rbxassetid://110774856122162"] = {name = "Gemstone Egg", prices = {["default"] = 11.81}},
    ["rbxassetid://14892649590"] = {name = "Dire Stag", prices = {["default"] = 19.69, ["Fly"] = 209.99, ["Ride"] = 47.86, ["Fly|Ride"] = 303.71, ["Neon"] = 282.61, ["Neon|Ride"] = 288.75, ["Neon|Fly|Ride"] = 620.41, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://106744890070136"] = {name = "Oakee Wizard", prices = {["default"] = 2.1, ["Neon"] = 14.3, ["Neon|Ride"] = 141.88, ["Neon|Fly|Ride"] = 321.57, ["Mega"] = 107.63, ["Mega|Ride"] = 141.88, ["Mega|Fly|Ride"] = 257.1}},
    ["rbxassetid://9938967576"] = {name = "Chocolate Chow-Chow", prices = {["default"] = 12.99, ["Ride"] = 28.87, ["Fly|Ride"] = 78.35, ["Neon"] = 106.74, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 268.2, ["Mega"] = 592.88, ["Mega|Ride"] = 607.69, ["Mega|Fly|Ride"] = 607.44}},
    ["rbxassetid://9174893483"] = {name = "Mechapup", prices = {["default"] = 423.39, ["Ride"] = 413.44, ["Fly|Ride"] = 419.99, ["Neon"] = 2116.87, ["Neon|Fly|Ride"] = 1341.37, ["Mega|Fly|Ride"] = 8892.97}},
    ["rbxassetid://15292843858"] = {name = "Mecha Meow", prices = {["default"] = 35.26, ["Ride"] = 58.38, ["Fly|Ride"] = 127.02, ["Neon"] = 153.46, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 262.57, ["Mega"] = 762.19, ["Mega|Ride"] = 554.77, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://15931200262"] = {name = "Cactus Friend", prices = {["default"] = 40.69, ["Fly"] = 91.88, ["Ride"] = 63, ["Fly|Ride"] = 131.25, ["Neon"] = 846.76, ["Neon|Ride"] = 186.57, ["Neon|Fly|Ride"] = 273.12, ["Mega"] = 1365.03, ["Mega|Ride"] = 667.73, ["Mega|Fly|Ride"] = 804.62}},
    ["rbxassetid://127221459636244"] = {name = "Strawberry Shortcake Ducky", prices = {["default"] = 21.63, ["Fly"] = 105.86, ["Ride"] = 66.7, ["Fly|Ride"] = 115.24, ["Neon"] = 94.97, ["Neon|Fly"] = 265.69, ["Neon|Ride"] = 99.53, ["Neon|Fly|Ride"] = 292.42, ["Mega"] = 366.18, ["Mega|Ride"] = 325.5, ["Mega|Fly|Ride"] = 406.88}},
    ["rbxassetid://4470748644"] = {name = "Frost Dragon", prices = {["default"] = 11287.5, ["Fly"] = 11754.19, ["Ride"] = 13125, ["Fly|Ride"] = 8188.69, ["Neon|Fly|Ride"] = 16274.99, ["Mega|Fly|Ride"] = 41790}},
    ["rbxassetid://15365667976"] = {name = "Chocolate Chip Bat Dragon", prices = {["default"] = 1443.74, ["Fly"] = 1759.12, ["Ride"] = 1730.86, ["Fly|Ride"] = 1361.07, ["Neon"] = 6822.8, ["Neon|Ride"] = 4584.13, ["Neon|Fly|Ride"] = 2887.5, ["Mega|Fly|Ride"] = 13602.75}},
    ["rbxassetid://16898343164"] = {name = "Pirate Ghost Capuchin Monkey", prices = {["default"] = 338.8, ["Fly"] = 359.88, ["Ride"] = 317.55, ["Fly|Ride"] = 419.99, ["Neon"] = 4247.2, ["Neon|Ride"] = 4234.76, ["Neon|Fly|Ride"] = 2257.13, ["Mega"] = 14437.5, ["Mega|Fly|Ride"] = 6352.13}},
    ["rbxassetid://6404812772"] = {name = "Golden Ladybug", prices = {["default"] = 13.13, ["Fly"] = 34.13, ["Ride"] = 19.69, ["Fly|Ride"] = 44.6, ["Neon"] = 122.79, ["Neon|Fly"] = 127.02, ["Neon|Ride"] = 84, ["Neon|Fly|Ride"] = 99.75, ["Mega|Fly|Ride"] = 433.9}},
    ["rbxassetid://95029455226760"] = {name = "Easter Bunny", prices = {["default"] = 2.1, ["Ride"] = 25.23, ["Neon"] = 19.06, ["Neon|Fly"] = 78.35, ["Neon|Ride"] = 42.37, ["Neon|Fly|Ride"] = 91.02, ["Mega"] = 140.44, ["Mega|Fly|Ride"] = 278.87}},
    ["rbxassetid://5307473113"] = {name = "Kitsune", prices = {["default"] = 19.69, ["Fly"] = 44.47, ["Ride"] = 26.25, ["Fly|Ride"] = 85.32, ["Neon"] = 168.31, ["Neon|Ride"] = 129.69, ["Neon|Fly|Ride"] = 156.19, ["Mega|Fly|Ride"] = 700.87}},
    ["rbxassetid://4797806780"] = {name = "Golden Dragon", prices = {["default"] = 2.1, ["Fly"] = 18.8, ["Ride"] = 15.69, ["Fly|Ride"] = 31.5, ["Neon"] = 18.21, ["Neon|Fly"] = 169.36, ["Neon|Ride"] = 31.5, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 472.5, ["Mega|Ride"] = 240.34, ["Mega|Fly|Ride"] = 269.3}},
    ["rbxassetid://135649428081307"] = {name = "Sakura Spirit", prices = {["default"] = 311.07, ["Fly"] = 317.62, ["Ride"] = 276.92, ["Fly|Ride"] = 371.44, ["Neon"] = 2274.27, ["Neon|Ride"] = 1194.21, ["Neon|Fly|Ride"] = 1023.75, ["Mega|Fly|Ride"] = 3804.93}},
    ["rbxassetid://11109110190"] = {name = "White Amazon", prices = {["default"] = 19.65, ["Fly"] = 45.72, ["Ride"] = 32.82, ["Fly|Ride"] = 76.22, ["Neon"] = 97.05, ["Neon|Ride"] = 121.72, ["Neon|Fly|Ride"] = 144.38, ["Mega|Ride"] = 675.7, ["Mega|Fly|Ride"] = 647.96}},
    ["rbxassetid://9475753542"] = {name = "Golden Albatross", prices = {["default"] = 6.18, ["Fly"] = 28.6, ["Ride"] = 18.22, ["Fly|Ride"] = 79.41, ["Neon"] = 70.88, ["Neon|Fly"] = 113.7, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 127.07, ["Mega"] = 494.42, ["Mega|Ride"] = 423.49, ["Mega|Fly|Ride"] = 423.49}},
    ["rbxassetid://12778628831"] = {name = "Emperor Gorilla", prices = {["default"] = 380.63, ["Fly"] = 525, ["Ride"] = 288.74, ["Fly|Ride"] = 454.98, ["Mega|Fly|Ride"] = 6400.94}},
    ["rbxassetid://13672542902"] = {name = "Hot Doggo", prices = {["default"] = 1581.3, ["Ride"] = 1522.47, ["Fly|Ride"] = 1526.44, ["Neon"] = 6065.47, ["Neon|Fly|Ride"] = 4500.48, ["Mega|Fly|Ride"] = 19339.02}},
    ["rbxassetid://8070897995"] = {name = "Ice Golem", prices = {["default"] = 40.68, ["Fly"] = 66.47, ["Ride"] = 53.82, ["Fly|Ride"] = 68.62, ["Neon|Ride"] = 270.75, ["Neon|Fly|Ride"] = 258.23, ["Mega|Fly|Ride"] = 1048.69}},
    ["rbxassetid://128225904426926"] = {name = "Rose Dragon", prices = {["default"] = 178.5, ["Fly"] = 223.13, ["Ride"] = 196.88, ["Fly|Ride"] = 260.38, ["Neon"] = 552.23, ["Neon|Fly"] = 705.98, ["Neon|Ride"] = 679.69, ["Neon|Fly|Ride"] = 564.58, ["Mega|Fly|Ride"] = 2630.25}},
    ["rbxassetid://13883274830"] = {name = "Pirate Hermit Crab", prices = {["default"] = 26.91, ["Fly"] = 91.01, ["Ride"] = 42.34, ["Fly|Ride"] = 105, ["Neon"] = 211.7, ["Neon|Fly"] = 423.39, ["Neon|Ride"] = 256.22, ["Neon|Fly|Ride"] = 240.34, ["Mega"] = 721.88, ["Mega|Ride"] = 910.03, ["Mega|Fly|Ride"] = 1023.78}},
    ["rbxassetid://95213400890066"] = {name = "Diamond Hummingbird", prices = {["default"] = 231.81, ["Ride"] = 265.69, ["Fly|Ride"] = 288.93, ["Neon"] = 1552.73, ["Neon|Fly|Ride"] = 1693.92, ["Mega|Ride"] = 3954.21, ["Mega|Fly|Ride"] = 3954.21}},
    ["rbxassetid://10453528102"] = {name = "Diamond Butterfly", prices = {["default"] = 1443.75, ["Ride"] = 1599.29, ["Fly|Ride"] = 1181.24, ["Neon|Ride"] = 7680.78, ["Neon|Fly|Ride"] = 7027.56, ["Mega|Fly|Ride"] = 28122.92}},
    ["rbxassetid://12778628650"] = {name = "Astronaut Gorilla", prices = {["default"] = 36.01, ["Ride"] = 41.97, ["Fly|Ride"] = 275.21, ["Neon"] = 303.62, ["Mega|Ride"] = 2329.13, ["Mega|Fly|Ride"] = 1111.63}},
    ["rbxassetid://4708551306"] = {name = "Kangaroo", prices = {["default"] = 721.17, ["Ride"] = 669.38, ["Fly|Ride"] = 715.32, ["Neon|Ride"] = 1553.11, ["Neon|Fly|Ride"] = 1338.75, ["Mega|Fly|Ride"] = 3790.11}},
    ["rbxassetid://9542440966"] = {name = "Capricorn", prices = {["default"] = 35.97, ["Fly"] = 52.5, ["Ride"] = 45.5, ["Fly|Ride"] = 84, ["Neon"] = 205.34, ["Neon|Ride"] = 513.45, ["Neon|Fly|Ride"] = 156.71, ["Mega|Fly|Ride"] = 823.78}},
    ["rbxassetid://9678195673"] = {name = "Ancient Dragon", prices = {["default"] = 2.1, ["Fly"] = 31.47, ["Ride"] = 15.75, ["Fly|Ride"] = 49.8, ["Neon"] = 14.43, ["Neon|Fly"] = 36.75, ["Neon|Ride"] = 35.02, ["Neon|Fly|Ride"] = 91.76, ["Mega"] = 156.19, ["Mega|Ride"] = 141.88, ["Mega|Fly|Ride"] = 238.88}},
    ["rbxassetid://132388343771587"] = {name = "Kelp Captain", prices = {["default"] = 42.36, ["Ride"] = 76.22, ["Fly|Ride"] = 227.5, ["Neon"] = 226.52, ["Neon|Ride"] = 252.36, ["Neon|Fly|Ride"] = 891.82, ["Mega"] = 1365.03, ["Mega|Fly|Ride"] = 1259.86}},
    ["rbxassetid://15148532648"] = {name = "Werewolf", prices = {["default"] = 328.13, ["Fly"] = 315, ["Ride"] = 383.25, ["Fly|Ride"] = 419.18, ["Neon|Ride"] = 1640.63, ["Neon|Fly|Ride"] = 1693.92, ["Mega|Fly|Ride"] = 5308.78}},
    ["rbxassetid://86323568215409"] = {name = "Tortoiseshell Guinea Pig", prices = {["default"] = 432.7, ["Ride"] = 474.01, ["Fly|Ride"] = 592.74, ["Neon"] = 2116.87}},
    ["rbxassetid://5973019152"] = {name = "Robo Dog", prices = {["default"] = 14.43, ["Fly"] = 20.14, ["Ride"] = 20.6, ["Fly|Ride"] = 40.68, ["Neon|Ride"] = 86.63, ["Neon|Fly|Ride"] = 106.95, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://7734928470"] = {name = "Halloween Golden Mummy Cat", prices = {["default"] = 4.87, ["Ride"] = 22.08, ["Fly|Ride"] = 44.63, ["Neon"] = 47.25, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 134.44, ["Mega"] = 677.57, ["Mega|Ride"] = 3304.88, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://137429532189183"] = {name = "Fire Stallion", prices = {["default"] = 2.1, ["Ride"] = 28.6, ["Fly|Ride"] = 196.88, ["Neon"] = 15.59, ["Neon|Fly"] = 303.62, ["Neon|Ride"] = 57.19, ["Neon|Fly|Ride"] = 100.42, ["Mega"] = 104.99, ["Mega|Ride"] = 179.82, ["Mega|Fly|Ride"] = 334.69}},
    ["rbxassetid://7215324578"] = {name = "Axolotl", prices = {["default"] = 36.15, ["Fly"] = 40.69, ["Ride"] = 36.01, ["Fly|Ride"] = 95.31, ["Neon"] = 315, ["Neon|Ride"] = 129.18, ["Neon|Fly|Ride"] = 211.32, ["Mega|Fly|Ride"] = 720.84}},
    ["rbxassetid://111805565268081"] = {name = "Black Widow", prices = {["default"] = 24.94, ["Ride"] = 86.81, ["Fly|Ride"] = 141.84, ["Neon"] = 299.25, ["Neon|Ride"] = 312.33, ["Neon|Fly|Ride"] = 695.63, ["Mega"] = 675.7, ["Mega|Ride"] = 1053.41, ["Mega|Fly|Ride"] = 846.97}},
    ["rbxassetid://103653773461193"] = {name = "Sunglider", prices = {["default"] = 8.48, ["Fly"] = 26.25, ["Ride"] = 20.12, ["Fly|Ride"] = 70.54, ["Neon"] = 99.5, ["Neon|Ride"] = 75.8, ["Neon|Fly|Ride"] = 137.82, ["Mega"] = 466.9, ["Mega|Ride"] = 275.62, ["Mega|Fly|Ride"] = 397.16}},
    ["rbxassetid://6498256069"] = {name = "Shark", prices = {["default"] = 29.59, ["Fly"] = 84.67, ["Ride"] = 42.31, ["Fly|Ride"] = 84.96, ["Neon"] = 251.92, ["Neon|Ride"] = 197.99, ["Neon|Fly|Ride"] = 273.02, ["Mega"] = 2100, ["Mega|Fly|Ride"] = 911.86}},
    ["rbxassetid://8663440945"] = {name = "Lunar Gold Tiger", prices = {["default"] = 2.1, ["Fly"] = 47.25, ["Ride"] = 15.51, ["Fly|Ride"] = 45.51, ["Neon"] = 20.98, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 101.07, ["Mega"] = 1693.92, ["Mega|Ride"] = 279.85, ["Mega|Fly|Ride"] = 290.07}},
    ["rbxassetid://94185217299816"] = {name = "Dracula Parrot", prices = {["default"] = 3.93, ["Fly"] = 26.25, ["Ride"] = 28.6, ["Fly|Ride"] = 66.15, ["Neon"] = 21, ["Neon|Fly"] = 241.8, ["Neon|Ride"] = 43.32, ["Neon|Fly|Ride"] = 91.02, ["Mega"] = 416.07, ["Mega|Fly"] = 932.72, ["Mega|Ride"] = 170.63, ["Mega|Fly|Ride"] = 509.92}},
    ["rbxassetid://4621220431"] = {name = "Golden Rat", prices = {["default"] = 36.75, ["Fly"] = 52.5, ["Ride"] = 42, ["Fly|Ride"] = 78.75, ["Neon"] = 583.21, ["Neon|Fly"] = 363.9, ["Neon|Ride"] = 262.92, ["Neon|Fly|Ride"] = 341.25, ["Mega|Fly|Ride"] = 983.25}},
    ["rbxassetid://11506045996"] = {name = "Strawberry Shortcake Bat Dragon", prices = {["default"] = 1756.13, ["Fly"] = 1722, ["Ride"] = 1443.75, ["Fly|Ride"] = 1529.35, ["Neon|Ride"] = 5061.94, ["Neon|Fly|Ride"] = 3934.88, ["Mega|Fly|Ride"] = 11383.32}},
    ["rbxassetid://11758583912"] = {name = "Winged Tiger", prices = {["default"] = 392.43, ["Fly"] = 459.38, ["Ride"] = 379.32, ["Fly|Ride"] = 533.23, ["Neon|Fly|Ride"] = 2470.99, ["Mega|Fly|Ride"] = 7481.25}},
    ["rbxassetid://101160794933271"] = {name = "Matcha Cat", prices = {["default"] = 229.69, ["Fly"] = 261.13, ["Ride"] = 223.13, ["Fly|Ride"] = 362.24, ["Neon|Ride"] = 1496.25, ["Neon|Fly|Ride"] = 1050, ["Mega|Fly|Ride"] = 5292.38}},
    ["rbxassetid://13892790514"] = {name = "Urban Egg", prices = {["default"] = 39.37}},
    ["rbxassetid://13104109574"] = {name = "Spinosaurus", prices = {["default"] = 28.61, ["Ride"] = 41.36, ["Fly|Ride"] = 124.69, ["Neon"] = 359.15, ["Neon|Ride"] = 224.65, ["Neon|Fly|Ride"] = 283.75, ["Mega"] = 988.83, ["Mega|Fly|Ride"] = 1231.12}},
    ["rbxassetid://4115248712"] = {name = "Shadow Dragon", prices = {["default"] = 31752.81, ["Fly"] = 32812.5, ["Ride"] = 25782.09, ["Fly|Ride"] = 17259.37, ["Neon|Fly|Ride"] = 36748.69, ["Mega|Fly|Ride"] = 108055.5}},
    ["rbxassetid://71457697470071"] = {name = "Arctic Dusk Dragon", prices = {["default"] = 118.13, ["Fly"] = 168.36, ["Ride"] = 135.19, ["Fly|Ride"] = 224.4, ["Neon"] = 627.68, ["Neon|Fly"] = 1071.19, ["Neon|Ride"] = 472.5, ["Neon|Fly|Ride"] = 415.8, ["Mega"] = 6352.13, ["Mega|Ride"] = 6370.08, ["Mega|Fly|Ride"] = 1613.45}},
    ["rbxassetid://8566683457"] = {name = "Giant Gold Scarab", prices = {["default"] = 222.95, ["Ride"] = 282.61, ["Neon|Ride"] = 1684.38, ["Neon|Fly|Ride"] = 1668.74, ["Mega|Fly|Ride"] = 4398.78}},
    ["rbxassetid://16116063171"] = {name = "Rainbow Dragon", prices = {["default"] = 111.57, ["Fly"] = 271.87, ["Ride"] = 112.88, ["Fly|Ride"] = 215.25, ["Neon"] = 2682.07, ["Neon|Ride"] = 589.32, ["Neon|Fly|Ride"] = 565.69, ["Mega"] = 14116.53, ["Mega|Fly|Ride"] = 1820.04}},
    ["rbxassetid://9938967130"] = {name = "Black Chow-Chow", prices = {["default"] = 7.88, ["Fly"] = 52.5, ["Ride"] = 30.19, ["Fly|Ride"] = 87.47, ["Neon"] = 141.84, ["Neon|Fly"] = 85.32, ["Neon|Ride"] = 80.64, ["Neon|Fly|Ride"] = 182.01, ["Mega"] = 423.49, ["Mega|Fly|Ride"] = 425.44}},
    ["rbxassetid://116467943923352"] = {name = "Haetae", prices = {["default"] = 3937.39, ["Ride"] = 4089.78, ["Fly|Ride"] = 3554.95, ["Neon|Ride"] = 13974.66, ["Neon|Fly|Ride"] = 13506.82, ["Mega|Fly|Ride"] = 52325.52}},
    ["rbxassetid://6531232495"] = {name = "Peacock", prices = {["default"] = 22.76, ["Fly"] = 49.81, ["Ride"] = 32.66, ["Fly|Ride"] = 53.72, ["Neon|Ride"] = 182.01, ["Neon|Fly|Ride"] = 141.88, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://12557346746"] = {name = "Naga Dragon", prices = {["default"] = 23.63, ["Fly"] = 91.88, ["Ride"] = 36.74, ["Fly|Ride"] = 84.5, ["Neon"] = 118.13, ["Neon|Ride"] = 156.71, ["Neon|Fly|Ride"] = 243.5, ["Mega"] = 1365.03, ["Mega|Fly|Ride"] = 1045.99}},
    ["rbxassetid://127697654557674"] = {name = "Candicorn", prices = {["default"] = 650.34, ["Fly"] = 901.8, ["Ride"] = 756, ["Fly|Ride"] = 761.33, ["Neon"] = 1913.65, ["Neon|Ride"] = 1724.82, ["Neon|Fly|Ride"] = 1764, ["Mega|Ride"] = 7583.8, ["Mega|Fly|Ride"] = 6074.28}},
    ["rbxassetid://4281674580"] = {name = "King Bee", prices = {["default"] = 18.22, ["Fly"] = 22.32, ["Ride"] = 20.98, ["Fly|Ride"] = 45.94, ["Neon|Fly"] = 87.87, ["Neon|Ride"] = 107.63, ["Neon|Fly|Ride"] = 128.84, ["Mega|Fly|Ride"] = 479.07}},
    ["rbxassetid://17822543288"] = {name = "Blue Betta Fish", prices = {["default"] = 15.59, ["Ride"] = 35.28, ["Fly|Ride"] = 137.62, ["Neon"] = 99.5, ["Neon|Ride"] = 127.07, ["Neon|Fly|Ride"] = 706.15, ["Mega|Ride"] = 846.97, ["Mega|Fly|Ride"] = 706.15}},
    ["rbxassetid://102300026415493"] = {name = "Moose Calf", prices = {["default"] = 85.31, ["Fly"] = 282.61, ["Ride"] = 95.82, ["Fly|Ride"] = 249.38, ["Neon"] = 616.88, ["Neon|Ride"] = 420, ["Neon|Fly|Ride"] = 706.15, ["Mega|Ride"] = 3793.61, ["Mega|Fly|Ride"] = 2111.03}},
    ["rbxassetid://78419574214060"] = {name = "Christmas Spirit", prices = {["default"] = 7.86, ["Fly"] = 37.07, ["Ride"] = 26.25, ["Fly|Ride"] = 84, ["Neon"] = 37, ["Neon|Fly"] = 71.08, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 168, ["Mega"] = 157.5, ["Mega|Fly"] = 493.5, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 322.88}},
    ["rbxassetid://130642623661179"] = {name = "Cryptid", prices = {["default"] = 3971.09, ["Fly"] = 6824.58, ["Ride"] = 3661.88, ["Fly|Ride"] = 3281.25, ["Neon"] = 10159.13, ["Neon|Ride"] = 10162.53, ["Neon|Fly|Ride"] = 7290.93, ["Mega"] = 63521.13, ["Mega|Fly|Ride"] = 21000}},
    ["rbxassetid://101130894252942"] = {name = "Peach Owl", prices = {["default"] = 42.36, ["Fly"] = 210, ["Ride"] = 57.75, ["Fly|Ride"] = 127.02, ["Neon"] = 210.65, ["Neon|Ride"] = 211.76, ["Neon|Fly|Ride"] = 183.75, ["Mega|Fly|Ride"] = 1774.53}},
    ["rbxassetid://4440866649"] = {name = "Owl", prices = {["default"] = 6825, ["Ride"] = 6457.5, ["Fly|Ride"] = 6168.75, ["Neon|Fly|Ride"] = 14174.99, ["Mega|Fly|Ride"] = 55051.65}},
    ["rbxassetid://6836687169"] = {name = "Golden Griffin", prices = {["default"] = 2.1, ["Fly"] = 18.9, ["Ride"] = 14.26, ["Fly|Ride"] = 35.96, ["Neon"] = 21.19, ["Neon|Fly"] = 114.19, ["Neon|Ride"] = 41.3, ["Neon|Fly|Ride"] = 121.72, ["Mega"] = 440.23, ["Mega|Ride"] = 184.23, ["Mega|Fly|Ride"] = 341.97}},
    ["rbxassetid://76198828333546"] = {name = "Hippogriff", prices = {["default"] = 14.11, ["Fly"] = 26.17, ["Ride"] = 28.6, ["Fly|Ride"] = 49.88, ["Neon|Fly"] = 282.61, ["Neon|Ride"] = 565.35, ["Neon|Fly|Ride"] = 153.57, ["Mega|Ride"] = 1198.99, ["Mega|Fly|Ride"] = 624.75}},
    ["rbxassetid://112567270488274"] = {name = "Crystal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://10695038557"] = {name = "Maneki-Neko", prices = {["default"] = 10.13, ["Ride"] = 22.76, ["Fly|Ride"] = 61.44, ["Neon"] = 75.16, ["Neon|Ride"] = 83.45, ["Neon|Fly|Ride"] = 294, ["Mega"] = 671.23, ["Mega|Ride"] = 610.32, ["Mega|Fly|Ride"] = 681.81}},
    ["rbxassetid://16911441596"] = {name = "Royal Capuchin Monkey", prices = {["default"] = 35.41, ["Fly"] = 112.27, ["Ride"] = 44.62, ["Fly|Ride"] = 105, ["Neon"] = 183.75, ["Neon|Ride"] = 189, ["Mega"] = 2047.5, ["Mega|Ride"] = 1061.87, ["Mega|Fly|Ride"] = 1073.52}},
    ["rbxassetid://6963387165"] = {name = "Cobra", prices = {["default"] = 12.79, ["Fly"] = 26.25, ["Ride"] = 21.62, ["Fly|Ride"] = 42.36, ["Neon|Ride"] = 65.65, ["Neon|Fly|Ride"] = 122.88, ["Mega"] = 2540.86, ["Mega|Fly|Ride"] = 616.88}},
    ["rbxassetid://3409444171"] = {name = "Safari Egg", prices = {["default"] = 8888.24}},
    ["rbxassetid://3743740864"] = {name = "Jungle Egg", prices = {["default"] = 4181.82}},
    ["rbxassetid://10321884333"] = {name = "Japan Egg", prices = {["default"] = 19.67}},
    ["rbxassetid://11109117895"] = {name = "Diamond Amazon", prices = {["default"] = 262.5, ["Fly"] = 303.71, ["Ride"] = 262.5, ["Fly|Ride"] = 309.08, ["Neon|Fly|Ride"] = 1058.7, ["Mega|Fly|Ride"] = 7834.29}},
    ["rbxassetid://102144672439627"] = {name = "Berry Cool Cube", prices = {["default"] = 18.38, ["Fly"] = 97.39, ["Ride"] = 36.01, ["Fly|Ride"] = 141.84, ["Neon"] = 103.69, ["Neon|Ride"] = 140.44, ["Neon|Fly|Ride"] = 228.11, ["Mega"] = 393.75, ["Mega|Ride"] = 480.65, ["Mega|Fly|Ride"] = 565.35}},
    ["rbxassetid://17183502626"] = {name = "Garden Egg", prices = {["default"] = 10.49}},
    ["rbxassetid://16722909609"] = {name = "Striped Eggy", prices = {["default"] = 6.18, ["Ride"] = 21, ["Neon"] = 93.16, ["Neon|Ride"] = 249.38, ["Mega"] = 1050, ["Mega|Fly"] = 761.2, ["Mega|Ride"] = 762.27, ["Mega|Fly|Ride"] = 777.1}},
    ["rbxassetid://4440866155"] = {name = "Farm Egg", prices = {["default"] = 2383.98}},
    ["rbxassetid://88361277330582"] = {name = "Naughty Mistletroll", prices = {["default"] = 57.74, ["Ride"] = 123.38, ["Fly|Ride"] = 112.21, ["Neon"] = 262.5, ["Neon|Ride"] = 705.1, ["Neon|Fly|Ride"] = 635.22, ["Mega|Ride"] = 1270.43, ["Mega|Fly|Ride"] = 1276.79}},
    ["rbxassetid://12778919221"] = {name = "Yule Log Dog", prices = {["default"] = 38.06, ["Ride"] = 53.48, ["Fly|Ride"] = 141.84, ["Neon"] = 205.34, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 303.73, ["Mega"] = 913.66, ["Mega|Ride"] = 2823.53, ["Mega|Fly|Ride"] = 833.2}},
    ["rbxassetid://13104112588"] = {name = "Owlbear", prices = {["default"] = 182.21, ["Fly"] = 260.38, ["Ride"] = 184.75, ["Fly|Ride"] = 219, ["Neon"] = 1262.23, ["Neon|Ride"] = 1481.11, ["Neon|Fly|Ride"] = 950.71, ["Mega|Fly|Ride"] = 3599.54}},
    ["rbxassetid://11192035130"] = {name = "Undead Jousting Horse", prices = {["default"] = 866.25, ["Fly"] = 2540.24, ["Ride"] = 780.92, ["Fly|Ride"] = 853.13, ["Neon|Ride"] = 4800.1, ["Neon|Fly|Ride"] = 4593.75, ["Mega|Fly|Ride"] = 18351.26}},
    ["rbxassetid://106575933009346"] = {name = "Fairytale Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://96044273915258"] = {name = "Endangered Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://129993159377616"] = {name = "Peahen", prices = {["default"] = 13.12, ["Fly"] = 101.07, ["Ride"] = 30.73, ["Fly|Ride"] = 86.63, ["Neon"] = 99.17, ["Neon|Ride"] = 204.75, ["Neon|Fly|Ride"] = 211.26, ["Mega"] = 582.29, ["Mega|Ride"] = 328.13, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://12732812236"] = {name = "Tio De Nadal", prices = {["default"] = 268.92, ["Ride"] = 418.09, ["Fly|Ride"] = 423.39, ["Neon|Ride"] = 2498.51, ["Neon|Fly|Ride"] = 2117.38}},
    ["rbxassetid://13936755787"] = {name = "Wrapped Doll", prices = {["default"] = 32.02}},
    ["rbxassetid://136441478335419"] = {name = "Emberlight", prices = {["default"] = 10.5, ["Ride"] = 28.88, ["Fly|Ride"] = 100.37, ["Neon"] = 58.79, ["Neon|Ride"] = 106.95, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 303.73, ["Mega|Ride"] = 362.25, ["Mega|Fly|Ride"] = 456.75}},
    ["rbxassetid://17120184484"] = {name = "Rosy Maple Moth", prices = {["default"] = 6.46, ["Fly"] = 341.24, ["Ride"] = 26.18, ["Fly|Ride"] = 94.5, ["Neon"] = 70.92, ["Neon|Ride"] = 80.07, ["Neon|Fly|Ride"] = 141.75, ["Mega|Ride"] = 721.88, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://15932251755"] = {name = "Royal Desert Egg", prices = {["default"] = 57.85}},
    ["rbxassetid://8143039289"] = {name = "Golden Walrus", prices = {["default"] = 19.69, ["Ride"] = 31.48, ["Fly|Ride"] = 57.18, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 254.63, ["Mega|Ride"] = 1198.45, ["Mega|Fly|Ride"] = 1036.47}},
    ["rbxassetid://12187391973"] = {name = "Firefly", prices = {["default"] = 23.45, ["Fly"] = 42.24, ["Ride"] = 35.85, ["Fly|Ride"] = 56.43, ["Neon"] = 230.75, ["Neon|Fly"] = 236.54, ["Neon|Ride"] = 229.62, ["Neon|Fly|Ride"] = 195.57, ["Mega|Fly|Ride"] = 741.11}},
    ["rbxassetid://3743647944"] = {name = "Parrot", prices = {["default"] = 5906.25, ["Fly"] = 6900.96, ["Ride"] = 5511.19, ["Fly|Ride"] = 5236.88, ["Neon|Ride"] = 13834.92, ["Neon|Fly|Ride"] = 12600, ["Mega|Fly|Ride"] = 31500}},
    ["rbxassetid://128454622445076"] = {name = "Dimension Drifter", prices = {["default"] = 7.8, ["Fly"] = 42.15, ["Ride"] = 25.39, ["Fly|Ride"] = 78.75, ["Neon"] = 52.5, ["Neon|Fly"] = 134.19, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 311.85, ["Mega"] = 303.73, ["Mega|Ride"] = 288.75, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://15931761708"] = {name = "Desert Egg", prices = {["default"] = 18.12}},
    ["rbxassetid://17747001377"] = {name = "Majestic Pony", prices = {["default"] = 104.99, ["Ride"] = 142.22, ["Fly|Ride"] = 281.07, ["Neon"] = 635.07, ["Neon|Ride"] = 706.15, ["Neon|Fly|Ride"] = 547.32, ["Mega"] = 2188.31, ["Mega|Ride"] = 2411.54, ["Mega|Fly|Ride"] = 2157.62}},
    ["rbxassetid://94487786469241"] = {name = "Vanilla Penguin", prices = {["default"] = 52.41, ["Ride"] = 76.13, ["Fly|Ride"] = 301.88, ["Neon"] = 233.07, ["Neon|Ride"] = 254.1, ["Neon|Fly|Ride"] = 525, ["Mega"] = 1073.52, ["Mega|Ride"] = 1054.49, ["Mega|Fly|Ride"] = 1240.8}},
    ["rbxassetid://6498256211"] = {name = "Octopus", prices = {["default"] = 18.38, ["Fly"] = 57.18, ["Ride"] = 30.73, ["Fly|Ride"] = 64.13, ["Neon"] = 152.39, ["Neon|Ride"] = 114.19, ["Neon|Fly|Ride"] = 179.99, ["Mega"] = 872.82, ["Mega|Ride"] = 633.11, ["Mega|Fly|Ride"] = 827.91}},
    ["rbxassetid://110654583245787"] = {name = "Sea Turtle", prices = {["default"] = 2.1, ["Fly"] = 36.42, ["Ride"] = 19.69, ["Fly|Ride"] = 68.25, ["Neon"] = 18.38, ["Neon|Ride"] = 50.74, ["Neon|Fly|Ride"] = 114.19, ["Mega"] = 141.75, ["Mega|Fly"] = 918.75, ["Mega|Ride"] = 196.87, ["Mega|Fly|Ride"] = 296.56}},
    ["rbxassetid://8596147681"] = {name = "Squid", prices = {["default"] = 9.19, ["Ride"] = 25.04, ["Fly|Ride"] = 68.25, ["Neon"] = 68.25, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 155.92, ["Mega"] = 423.49, ["Mega|Ride"] = 395.79, ["Mega|Fly|Ride"] = 511.89}},
    ["rbxassetid://9226723356"] = {name = "Winged Horse", prices = {["default"] = 20.57, ["Fly"] = 22.65, ["Ride"] = 27.57, ["Fly|Ride"] = 45.51, ["Neon"] = 105.72, ["Neon|Fly"] = 212.63, ["Neon|Ride"] = 184.23, ["Neon|Fly|Ride"] = 131.62, ["Mega|Fly|Ride"] = 702.98}},
    ["rbxassetid://4733386633"] = {name = "Aussie Egg", prices = {["default"] = 234.94}},
    ["rbxassetid://121951206021245"] = {name = "Kiwi Kiwi", prices = {["default"] = 11.69, ["Ride"] = 119.44, ["Neon"] = 118.13, ["Neon|Ride"] = 131.25, ["Mega"] = 846.97, ["Mega|Ride"] = 571.7, ["Mega|Fly|Ride"] = 988.83}},
    ["rbxassetid://9602676771"] = {name = "Diamond Albatross", prices = {["default"] = 154.74, ["Ride"] = 128.63, ["Fly|Ride"] = 152.43, ["Mega|Fly|Ride"] = 6211.32}},
    ["rbxassetid://79965389436178"] = {name = "Sushi Penguin", prices = {["default"] = 34.13, ["Ride"] = 90.96, ["Fly|Ride"] = 212.71, ["Neon"] = 282.61, ["Neon|Ride"] = 197.94, ["Neon|Fly|Ride"] = 580.13, ["Mega|Ride"] = 971.9, ["Mega|Fly|Ride"] = 1497}},
    ["rbxassetid://126930507653265"] = {name = "Grim Dragon", prices = {["default"] = 485.63, ["Fly"] = 584.07, ["Ride"] = 521.07, ["Fly|Ride"] = 610.32, ["Neon|Ride"] = 2100, ["Neon|Fly|Ride"] = 2752.6, ["Mega|Fly|Ride"] = 5787.85}},
    ["rbxassetid://87328715505907"] = {name = "Silverback Gorilla", prices = {["default"] = 183.74, ["Ride"] = 196.88, ["Fly|Ride"] = 238.88, ["Neon"] = 773.73, ["Neon|Ride"] = 777.1, ["Neon|Fly|Ride"] = 817.31, ["Mega"] = 2823.53, ["Mega|Fly|Ride"] = 2818.23}},
    ["rbxassetid://12733311267"] = {name = "Fool Egg", prices = {["default"] = 67.77}},
    ["rbxassetid://139472202653768"] = {name = "Admin Abuse Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://8938702589"] = {name = "Hawk", prices = {["default"] = 9.17, ["Fly"] = 22.76, ["Ride"] = 21.27, ["Fly|Ride"] = 69.6, ["Neon"] = 99.74, ["Neon|Fly"] = 103.74, ["Neon|Ride"] = 98.98, ["Neon|Fly|Ride"] = 119.44, ["Mega|Ride"] = 423.49, ["Mega|Fly|Ride"] = 430}},
    ["rbxassetid://8938703243"] = {name = "Fallow Deer", prices = {["default"] = 349.36, ["Ride"] = 392.44, ["Fly|Ride"] = 472.5, ["Neon|Ride"] = 1376.3, ["Neon|Fly|Ride"] = 1176, ["Mega|Fly|Ride"] = 4185}},
    ["rbxassetid://4822753124"] = {name = "Diamond Egg", prices = {["default"] = 17.07}},
    ["rbxassetid://114823420678686"] = {name = "Dragonfruit Fox", prices = {["default"] = 61.69, ["Fly"] = 206.33, ["Ride"] = 97.12, ["Fly|Ride"] = 186.38, ["Neon"] = 352.8, ["Neon|Fly"] = 988.59, ["Neon|Ride"] = 418.69, ["Neon|Fly|Ride"] = 414.48, ["Mega"] = 2004.11, ["Mega|Fly|Ride"] = 1547.44}},
    ["rbxassetid://102844319137806"] = {name = "Pineapple Owl", prices = {["default"] = 233.92, ["Fly"] = 341.24, ["Ride"] = 165.37, ["Fly|Ride"] = 408.19, ["Neon"] = 897.56, ["Neon|Ride"] = 941.18, ["Neon|Fly|Ride"] = 1125.87}},
    ["rbxassetid://82296650763619"] = {name = "Angus Bull", prices = {["default"] = 6.3, ["Fly"] = 70.92, ["Ride"] = 24.66, ["Fly|Ride"] = 78.75, ["Neon"] = 36.01, ["Neon|Ride"] = 70.74, ["Mega"] = 175.29, ["Mega|Ride"] = 142.54, ["Mega|Fly|Ride"] = 1035.57}},
    ["rbxassetid://12917347755"] = {name = "Sunrise Duckling", prices = {["default"] = 15.75, ["Fly"] = 42.36, ["Ride"] = 28.62, ["Fly|Ride"] = 61.44, ["Neon"] = 86.63, ["Neon|Ride"] = 82.69, ["Neon|Fly|Ride"] = 118.13}},
    ["rbxassetid://139217275750567"] = {name = "Winter Buck", prices = {["default"] = 10.5, ["Fly"] = 39.38, ["Ride"] = 30.73, ["Fly|Ride"] = 85.38, ["Neon"] = 59.07, ["Neon|Ride"] = 90.04, ["Neon|Fly|Ride"] = 168.37, ["Mega"] = 254.1, ["Mega|Ride"] = 325.5, ["Mega|Fly|Ride"] = 519.83}},
    ["rbxassetid://114331718573822"] = {name = "Mochi Meow", prices = {["default"] = 3.71, ["Fly"] = 85.05, ["Ride"] = 31.28, ["Fly|Ride"] = 98.44, ["Neon"] = 17.07, ["Neon|Ride"] = 44.09, ["Neon|Fly|Ride"] = 152.44, ["Mega"] = 111.57, ["Mega|Fly"] = 274.93, ["Mega|Ride"] = 124.58, ["Mega|Fly|Ride"] = 250.78}},
    ["rbxassetid://112560568221286"] = {name = "Strawberry Penguin", prices = {["default"] = 246.99, ["Fly"] = 422.34, ["Ride"] = 322.88, ["Fly|Ride"] = 426.56, ["Neon"] = 1585.55, ["Neon|Ride"] = 1589.44, ["Neon|Fly|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 4777.56}},
    ["rbxassetid://116818749091454"] = {name = "Dango Penguins", prices = {["default"] = 63.54, ["Fly"] = 120.67, ["Ride"] = 98.44, ["Fly|Ride"] = 157.5, ["Neon"] = 330.74, ["Neon|Fly"] = 487.01, ["Neon|Ride"] = 288.75, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 1376.3, ["Mega|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 1141.88}},
    ["rbxassetid://12480100169"] = {name = "Tree Kangaroo", prices = {["default"] = 77.44, ["Fly"] = 113.27, ["Ride"] = 92.09, ["Fly|Ride"] = 182, ["Neon"] = 366.23, ["Neon|Ride"] = 294.7, ["Neon|Fly|Ride"] = 317.62, ["Mega|Ride"] = 2117.38, ["Mega|Fly|Ride"] = 1364.22}},
    ["rbxassetid://75106733244906"] = {name = "Golden Hummingbird", prices = {["default"] = 18.38, ["Ride"] = 58.22, ["Fly|Ride"] = 203.23, ["Neon"] = 508.07, ["Neon|Ride"] = 196.32, ["Mega|Fly|Ride"] = 607.44}},
    ["rbxassetid://76354526914534"] = {name = "Frostclaw", prices = {["default"] = 18.04, ["Ride"] = 31.82, ["Fly|Ride"] = 65.63, ["Neon"] = 76.63, ["Neon|Ride"] = 91.33, ["Neon|Fly|Ride"] = 151.62, ["Mega"] = 364.13, ["Mega|Ride"] = 341.25, ["Mega|Fly|Ride"] = 419.58}},
    ["rbxassetid://121712578077668"] = {name = "Blue Whale", prices = {["default"] = 2.1, ["Fly"] = 21.19, ["Ride"] = 18.25, ["Fly|Ride"] = 84.69, ["Neon"] = 15.57, ["Neon|Fly"] = 57.18, ["Neon|Ride"] = 30.95, ["Neon|Fly|Ride"] = 74.82, ["Mega"] = 78.75, ["Mega|Ride"] = 125.14, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://76035105070441"] = {name = "Fairy Bat Dragon", prices = {["default"] = 900.38, ["Fly"] = 1032.42, ["Ride"] = 918.75, ["Fly|Ride"] = 822.94, ["Neon"] = 2540.24, ["Neon|Ride"] = 2502.54, ["Neon|Fly|Ride"] = 2034.38, ["Mega|Fly|Ride"] = 6037.5}},
    ["rbxassetid://105346917979221"] = {name = "Aurora Fox", prices = {["default"] = 147, ["Fly"] = 170.62, ["Ride"] = 158.79, ["Fly|Ride"] = 221.82, ["Neon"] = 692.22, ["Neon|Ride"] = 675.7, ["Neon|Fly|Ride"] = 701.93, ["Mega"] = 10586.86, ["Mega|Ride"] = 2639.03, ["Mega|Fly|Ride"] = 2259.26}},
    ["rbxassetid://120475294381736"] = {name = "Glormy Hound", prices = {["default"] = 72.19, ["Fly"] = 97.39, ["Ride"] = 78.46, ["Fly|Ride"] = 141.84, ["Neon"] = 324.95, ["Neon|Ride"] = 241.17, ["Neon|Fly|Ride"] = 378, ["Mega|Ride"] = 1433.49, ["Mega|Fly|Ride"] = 1227}},
    ["rbxassetid://15570696642"] = {name = "Glacier Kitsune", prices = {["default"] = 141.84, ["Fly"] = 196.88, ["Ride"] = 131.24, ["Fly|Ride"] = 184.51, ["Neon"] = 705.98, ["Neon|Ride"] = 758.73, ["Neon|Fly|Ride"] = 711.17, ["Mega"] = 10586.86, ["Mega|Fly|Ride"] = 2658.37}},
    ["rbxassetid://16548792521"] = {name = "Golden Hamster", prices = {["default"] = 23.63, ["Fly"] = 131.25, ["Ride"] = 27.27, ["Fly|Ride"] = 57.74, ["Neon"] = 105.86, ["Neon|Ride"] = 116.82, ["Neon|Fly|Ride"] = 169.41, ["Mega|Ride"] = 607.44, ["Mega|Fly|Ride"] = 774.38}},
    ["rbxassetid://12935498875"] = {name = "Field Mouse", prices = {["default"] = 374.47, ["Ride"] = 317.62, ["Fly|Ride"] = 563.05, ["Neon"] = 988.59, ["Neon|Ride"] = 1036.47, ["Neon|Fly|Ride"] = 1104.22, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 4021.97}},
    ["rbxassetid://16548793509"] = {name = "Diamond Hamster", prices = {["default"] = 102.42, ["Ride"] = 141.84, ["Fly|Ride"] = 141.84, ["Neon|Ride"] = 422.43, ["Mega|Fly|Ride"] = 3317}},
    ["rbxassetid://78823655016197"] = {name = "Jekyll Hydra", prices = {["default"] = 1115.63, ["Ride"] = 984.38, ["Fly|Ride"] = 1049.85, ["Neon"] = 13125, ["Neon|Ride"] = 3937.5, ["Neon|Fly|Ride"] = 4248.62, ["Mega"] = 50816.91, ["Mega|Fly|Ride"] = 14437.5}},
    ["rbxassetid://96735424372947"] = {name = "Glormy Dolphin", prices = {["default"] = 8.88, ["Fly"] = 60.37, ["Ride"] = 29.23, ["Fly|Ride"] = 88.92, ["Neon"] = 41.62, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 190.58, ["Mega"] = 296.45, ["Mega|Ride"] = 291.38, ["Mega|Fly|Ride"] = 473.22}},
    ["rbxassetid://16898331554"] = {name = "Princess Capuchin Monkey", prices = {["default"] = 49.88, ["Fly"] = 141.84, ["Ride"] = 59.07, ["Fly|Ride"] = 152.43, ["Neon"] = 194.77, ["Neon|Ride"] = 381.14, ["Neon|Fly|Ride"] = 475.13, ["Mega|Fly|Ride"] = 1325.63}},
    ["rbxassetid://4315743450"] = {name = "Queen Bee", prices = {["default"] = 74.12, ["Fly"] = 77.97, ["Ride"] = 57.75, ["Fly|Ride"] = 89.02, ["Neon|Ride"] = 395.91, ["Neon|Fly|Ride"] = 456.75, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://5067924789"] = {name = "Monkey King", prices = {["default"] = 1575, ["Ride"] = 1213.66, ["Fly|Ride"] = 1023.75, ["Neon|Fly|Ride"] = 6070.53, ["Mega|Fly|Ride"] = 15750}},
    ["rbxassetid://10284283561"] = {name = "Black-Chested Pheasant", prices = {["default"] = 404.1, ["Fly"] = 523.93, ["Ride"] = 562.04, ["Fly|Ride"] = 523.93, ["Neon|Ride"] = 1397.48, ["Neon|Fly|Ride"] = 1260}},
    ["rbxassetid://15504845135"] = {name = "Candy Hare", prices = {["default"] = 102.38, ["Ride"] = 121.72, ["Fly|Ride"] = 244.13, ["Neon"] = 341.25, ["Neon|Ride"] = 367.5, ["Neon|Fly|Ride"] = 420, ["Mega"] = 4234.76, ["Mega|Ride"] = 4234.76, ["Mega|Fly|Ride"] = 1744.96}},
    ["rbxassetid://11758575657"] = {name = "Lunar Moon Bear", prices = {["default"] = 7.62, ["Fly"] = 45.94, ["Ride"] = 18.38, ["Fly|Ride"] = 61.4, ["Neon"] = 96.33, ["Neon|Ride"] = 69.89, ["Neon|Fly|Ride"] = 141.07, ["Mega"] = 590.63, ["Mega|Fly|Ride"] = 621.46}},
    ["rbxassetid://10318105392"] = {name = "Green Butterfly", prices = {["default"] = 40.66, ["Fly"] = 48.59, ["Ride"] = 45.75, ["Fly|Ride"] = 77.36, ["Neon"] = 288.84, ["Neon|Fly"] = 224.4, ["Neon|Ride"] = 203.86, ["Neon|Fly|Ride"] = 189.06, ["Mega"] = 2077.69, ["Mega|Ride"] = 1270.43, ["Mega|Fly|Ride"] = 879.78}},
    ["rbxassetid://84813815094145"] = {name = "Mermicorn", prices = {["default"] = 918.75, ["Ride"] = 1066.1, ["Fly|Ride"] = 1115.63, ["Neon"] = 4939.7, ["Neon|Fly|Ride"] = 3937.5, ["Mega|Fly|Ride"] = 15497.05}},
    ["rbxassetid://4507163112"] = {name = "Christmas Egg", prices = {["default"] = 753.37}},
    ["rbxassetid://14689005829"] = {name = "Blazing Lion", prices = {["default"] = 3937.5, ["Ride"] = 11156.25, ["Fly|Ride"] = 3806.25, ["Neon|Ride"] = 30343, ["Neon|Fly|Ride"] = 14437.5, ["Mega|Fly|Ride"] = 90341.87}},
    ["rbxassetid://123647431892215"] = {name = "Hero Gibbon", prices = {["default"] = 138.07, ["Fly"] = 170.62, ["Ride"] = 423.39, ["Fly|Ride"] = 282.19, ["Neon"] = 1693.51, ["Neon|Ride"] = 635.22, ["Neon|Fly|Ride"] = 917.89, ["Mega"] = 6352.13, ["Mega|Ride"] = 3374.04, ["Mega|Fly|Ride"] = 3405.73}},
    ["rbxassetid://106457467498193"] = {name = "Scorching Kaijunior", prices = {["default"] = 52.49, ["Fly"] = 141.84, ["Ride"] = 104.99, ["Fly|Ride"] = 336, ["Neon"] = 511.24, ["Neon|Ride"] = 421.37, ["Neon|Fly|Ride"] = 514.5, ["Mega|Ride"] = 1537.23, ["Mega|Fly|Ride"] = 1560.53}},
    ["rbxassetid://10926054030"] = {name = "Chimera", prices = {["default"] = 9.19, ["Fly"] = 26.25, ["Ride"] = 25.04, ["Fly|Ride"] = 57.83, ["Neon"] = 69.87, ["Neon|Fly"] = 93.16, ["Neon|Ride"] = 82.69, ["Neon|Fly|Ride"] = 141.88, ["Mega"] = 367.5, ["Mega|Ride"] = 439.37, ["Mega|Fly|Ride"] = 570.65}},
    ["rbxassetid://9490242683"] = {name = "Golden King Penguin", prices = {["default"] = 15.63, ["Fly"] = 32.08, ["Ride"] = 25.39, ["Fly|Ride"] = 57.75, ["Neon|Ride"] = 57.46, ["Neon|Fly|Ride"] = 275.63, ["Mega"] = 1312.5, ["Mega|Ride"] = 591.51, ["Mega|Fly|Ride"] = 773.92}},
    ["rbxassetid://17119623510"] = {name = "Mushroom Friend", prices = {["default"] = 10.5, ["Fly"] = 141.84, ["Ride"] = 32.83, ["Fly|Ride"] = 70.9, ["Neon"] = 99.5, ["Neon|Ride"] = 57.19, ["Neon|Fly|Ride"] = 137.82, ["Mega"] = 896.37, ["Mega|Ride"] = 2502.54, ["Mega|Fly|Ride"] = 689.21}},
    ["rbxassetid://17174656536"] = {name = "Golden Tortoise Beetle", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 18.38, ["Fly|Ride"] = 58.99, ["Neon"] = 20.71, ["Neon|Fly"] = 152.39, ["Neon|Ride"] = 38.29, ["Neon|Fly|Ride"] = 126, ["Mega"] = 304.91, ["Mega|Fly"] = 282.69, ["Mega|Ride"] = 235.05, ["Mega|Fly|Ride"] = 456.15}},
    ["rbxassetid://84310117840681"] = {name = "Super Saru", prices = {["default"] = 24.68, ["Ride"] = 49.88, ["Fly|Ride"] = 152.43, ["Neon"] = 99.49, ["Neon|Ride"] = 127.07, ["Neon|Fly|Ride"] = 282.69, ["Mega"] = 525, ["Mega|Ride"] = 529.35}},
    ["rbxassetid://77177643028234"] = {name = "Phantom Dragon", prices = {["default"] = 192.94, ["Fly"] = 233.63, ["Ride"] = 231.81, ["Fly|Ride"] = 315.88, ["Neon"] = 802.31, ["Neon|Ride"] = 656.23, ["Neon|Fly|Ride"] = 691.69, ["Mega"] = 6562.5, ["Mega|Ride"] = 3530.72, ["Mega|Fly|Ride"] = 2659.43}},
    ["rbxassetid://6245080265"] = {name = "Metal Ox", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 13.8, ["Fly|Ride"] = 34.37, ["Neon"] = 13.13, ["Neon|Fly"] = 63.52, ["Neon|Ride"] = 27.6, ["Neon|Fly|Ride"] = 57.75, ["Mega"] = 197.99, ["Mega|Ride"] = 188.47, ["Mega|Fly|Ride"] = 253.04}},
    ["rbxassetid://3181728194"] = {name = "Unicorn", prices = {["default"] = 40.23, ["Fly"] = 65.63, ["Ride"] = 59.07, ["Fly|Ride"] = 128.63, ["Neon"] = 165.12, ["Neon|Fly"] = 336.6, ["Neon|Ride"] = 210.3, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 643.13, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 549.94}},
    ["rbxassetid://4708551322"] = {name = "Turtle", prices = {["default"] = 905.63, ["Ride"] = 885.94, ["Fly|Ride"] = 889.88, ["Neon|Ride"] = 2246.55, ["Neon|Fly|Ride"] = 1575, ["Mega|Fly|Ride"] = 3937.5}},
    ["rbxassetid://5721844281"] = {name = "T-Rex", prices = {["default"] = 23.63, ["Fly"] = 61.58, ["Ride"] = 38.07, ["Fly|Ride"] = 90.57, ["Neon"] = 241.34, ["Neon|Fly"] = 454.86, ["Neon|Ride"] = 188.72, ["Neon|Fly|Ride"] = 251.98, ["Mega"] = 1575, ["Mega|Ride"] = 960.75, ["Mega|Fly|Ride"] = 1190.43}},
    ["rbxassetid://16127039676"] = {name = "Midnight Dragon", prices = {["default"] = 282.61, ["Ride"] = 249.14, ["Fly|Ride"] = 286.11, ["Neon|Ride"] = 1246.88, ["Neon|Fly|Ride"] = 990.84, ["Mega|Fly|Ride"] = 4196.64}},
    ["rbxassetid://7734925172"] = {name = "Halloween White Ghost Dragon", prices = {["default"] = 98.44, ["Fly"] = 128.63, ["Ride"] = 98.44, ["Fly|Ride"] = 131.25, ["Neon|Fly"] = 565.15, ["Neon|Ride"] = 453.13, ["Neon|Fly|Ride"] = 508.18, ["Mega|Fly|Ride"] = 1882.36}},
    ["rbxassetid://18508016126"] = {name = "Bush Elephant", prices = {["default"] = 603.75, ["Ride"] = 577.5, ["Fly|Ride"] = 643.12, ["Neon|Ride"] = 2274.07, ["Neon|Fly|Ride"] = 1679.99, ["Mega|Fly|Ride"] = 7323.74}},
    ["rbxassetid://78218981883168"] = {name = "Coconut Friend", prices = {["default"] = 17.07, ["Fly"] = 113.27, ["Ride"] = 40.66, ["Fly|Ride"] = 211.7, ["Neon"] = 59.07, ["Neon|Fly"] = 184.17, ["Neon|Ride"] = 104.95, ["Neon|Fly|Ride"] = 205.41, ["Mega"] = 525, ["Mega|Ride"] = 565.78, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://4184878050"] = {name = "Evil Unicorn", prices = {["default"] = 3675, ["Ride"] = 4200, ["Fly|Ride"] = 3096.19, ["Neon"] = 13645.57, ["Neon|Fly|Ride"] = 5904.94, ["Mega|Fly|Ride"] = 23371.69}},
    ["rbxassetid://103896000727935"] = {name = "Aestus", prices = {["default"] = 55.13, ["Fly"] = 127.02, ["Ride"] = 70.88, ["Fly|Ride"] = 91.88, ["Neon"] = 263.53, ["Neon|Fly"] = 364.02, ["Neon|Ride"] = 229.17, ["Neon|Fly|Ride"] = 304.96, ["Mega"] = 2117.38, ["Mega|Fly|Ride"] = 1266.57}},
    ["rbxassetid://9922229151"] = {name = "Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 20.96, ["Ride"] = 15.73, ["Fly|Ride"] = 52.94, ["Neon"] = 11.79, ["Neon|Fly"] = 50.82, ["Neon|Ride"] = 38.13, ["Neon|Fly|Ride"] = 78.68, ["Mega"] = 133.32, ["Mega|Fly"] = 451.5, ["Mega|Ride"] = 141.88, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://82820245821381"] = {name = "Temple Friend", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Fly|Ride"] = 65.63, ["Neon"] = 17.07, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 109.06, ["Mega"] = 141.75, ["Mega|Ride"] = 146.99, ["Mega|Fly|Ride"] = 220.5}},
    ["rbxassetid://6404812861"] = {name = "Diamond Ladybug", prices = {["default"] = 45.94, ["Fly"] = 66.7, ["Ride"] = 52.5, ["Fly|Ride"] = 71.99, ["Neon|Fly|Ride"] = 210, ["Mega|Fly|Ride"] = 1476.88}},
    ["rbxassetid://107535752953647"] = {name = "Strawberry Tortle", prices = {["default"] = 673.34, ["Ride"] = 699.07, ["Fly|Ride"] = 773.73, ["Neon"] = 2857.77, ["Neon|Ride"] = 4399.91, ["Neon|Fly|Ride"] = 3412.5, ["Mega"] = 12422.63, ["Mega|Fly|Ride"] = 11812.5}},
    ["rbxassetid://95844539868957"] = {name = "Amethyst Penguin", prices = {["default"] = 3281.25, ["Ride"] = 3150, ["Fly|Ride"] = 3661.88}},
    ["rbxassetid://6240249282"] = {name = "Guardian Lion", prices = {["default"] = 17.22, ["Fly"] = 38.96, ["Ride"] = 22.76, ["Fly|Ride"] = 43.32, ["Neon|Ride"] = 106.95, ["Neon|Fly|Ride"] = 132.56, ["Mega"] = 2540.86, ["Mega|Ride"] = 1992.94, ["Mega|Fly|Ride"] = 705.1}},
    ["rbxassetid://11496077150"] = {name = "Ice Moth Dragon", prices = {["default"] = 9.19, ["Fly"] = 31.42, ["Ride"] = 19.69, ["Fly|Ride"] = 69.57, ["Neon"] = 66.94, ["Neon|Fly"] = 138.67, ["Neon|Ride"] = 70.95, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 455.18, ["Mega|Ride"] = 409.73, ["Mega|Fly|Ride"] = 406.65}},
    ["rbxassetid://5862774166"] = {name = "Skele-Rex", prices = {["default"] = 48.57, ["Fly"] = 260.01, ["Ride"] = 43.31, ["Fly|Ride"] = 78.48, ["Neon|Ride"] = 246.75, ["Neon|Fly|Ride"] = 303.73, ["Mega|Fly|Ride"] = 984.38}},
    ["rbxassetid://11773429123"] = {name = "Nessie", prices = {["default"] = 200.82, ["Fly"] = 229.69, ["Ride"] = 215.24, ["Fly|Ride"] = 240.19, ["Neon"] = 846.76, ["Neon|Ride"] = 836.07, ["Neon|Fly|Ride"] = 1057.65, ["Mega"] = 10586.86, ["Mega|Fly|Ride"] = 3045}},
    ["rbxassetid://121782270350526"] = {name = "Dark Choccybunny", prices = {["default"] = 2.1, ["Fly|Ride"] = 152.43, ["Neon"] = 15.74, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 52.47, ["Mega"] = 112.86, ["Mega|Fly"] = 656.25, ["Mega|Ride"] = 136.52, ["Mega|Fly|Ride"] = 258.33}},
    ["rbxassetid://129591977577854"] = {name = "Ballet Swan", prices = {["default"] = 124.69, ["Fly"] = 188.97, ["Ride"] = 149.63, ["Fly|Ride"] = 223.13, ["Neon"] = 400.31, ["Neon|Fly"] = 958.13, ["Neon|Ride"] = 591.94, ["Neon|Fly|Ride"] = 525, ["Mega|Fly|Ride"] = 1837.5}},
    ["rbxassetid://9669227320"] = {name = "Zodiac Minion Chick", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 14.27, ["Fly|Ride"] = 55.33, ["Neon"] = 13.13, ["Neon|Ride"] = 27.32, ["Neon|Fly|Ride"] = 105, ["Mega"] = 249.38, ["Mega|Ride"] = 252, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://13462536955"] = {name = "Caelum Cervi", prices = {["default"] = 249.38, ["Fly"] = 279.24, ["Ride"] = 230.25, ["Fly|Ride"] = 238.88, ["Neon"] = 1516.94, ["Neon|Ride"] = 918.75, ["Neon|Fly|Ride"] = 1050, ["Mega"] = 10586.86, ["Mega|Fly|Ride"] = 4550.06}},
    ["rbxassetid://10137833794"] = {name = "Green-Chested Pheasant", prices = {["default"] = 11.82, ["Fly"] = 52.5, ["Ride"] = 26.25, ["Fly|Ride"] = 70.92, ["Neon"] = 84.69, ["Neon|Fly"] = 141.84, ["Neon|Ride"] = 141.88, ["Neon|Fly|Ride"] = 113.3, ["Mega"] = 423.49, ["Mega|Ride"] = 592.88, ["Mega|Fly|Ride"] = 524.72}},
    ["rbxassetid://16994954002"] = {name = "Brachiosaurus", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 24.92, ["Neon"] = 9.97, ["Neon|Ride"] = 41.01, ["Mega"] = 83.86, ["Mega|Fly"] = 423.49, ["Mega|Ride"] = 119.33, ["Mega|Fly|Ride"] = 204.89}},
    ["rbxassetid://121938982134212"] = {name = "Gecko Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 15.9}},
    ["rbxassetid://17649624018"] = {name = "Kid Goat", prices = {["default"] = 2.1, ["Fly"] = 64.32, ["Ride"] = 40.53, ["Fly|Ride"] = 103.69, ["Neon"] = 6.56, ["Neon|Ride"] = 29.59, ["Neon|Fly|Ride"] = 176.96, ["Mega"] = 52.49, ["Mega|Fly"] = 201289.97, ["Mega|Ride"] = 84.76, ["Mega|Fly|Ride"] = 168}},
    ["rbxassetid://4440867127"] = {name = "Chicken", prices = {["default"] = 60.38, ["Fly"] = 525, ["Ride"] = 97.13, ["Fly|Ride"] = 168, ["Neon"] = 299.09, ["Neon|Fly"] = 395.87, ["Neon|Ride"] = 379.95, ["Neon|Fly|Ride"] = 367.5, ["Mega|Fly|Ride"] = 1045.02}},
    ["rbxassetid://5721844165"] = {name = "Tasmanian Tiger", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 16.94, ["Fly|Ride"] = 141.84, ["Neon"] = 45.5, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 76.13, ["Mega"] = 141.06, ["Mega|Fly|Ride"] = 261.45}},
    ["rbxassetid://14146063876"] = {name = "Cockroach", prices = {["default"] = 6.57, ["Fly|Ride"] = 211.7, ["Neon"] = 75.86, ["Neon|Ride"] = 207.52, ["Mega|Ride"] = 404.43, ["Mega|Fly|Ride"] = 508.18}},
    ["rbxassetid://135555287601448"] = {name = "Rubber Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 33.89, ["Mega"] = 13.11, ["Mega|Fly"] = 114.19, ["Mega|Ride"] = 41.03, ["Mega|Fly|Ride"] = 271.57}},
    ["rbxassetid://9664487060"] = {name = "Ant", prices = {["default"] = 2.1, ["Fly"] = 15.89, ["Ride"] = 13.12, ["Fly|Ride"] = 30.73, ["Neon"] = 2.1, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 15.43, ["Neon|Fly|Ride"] = 67.13, ["Mega"] = 7.8, ["Mega|Fly"] = 42.37, ["Mega|Ride"] = 19.69, ["Mega|Fly|Ride"] = 61.69}},
    ["rbxassetid://3293758505"] = {name = "Otter", prices = {["default"] = 2.1, ["Fly"] = 14.78, ["Ride"] = 16.42, ["Fly|Ride"] = 39.64, ["Neon"] = 2.1, ["Neon|Fly"] = 38.12, ["Neon|Ride"] = 16.54, ["Neon|Fly|Ride"] = 60.38, ["Mega|Fly"] = 70.79, ["Mega|Ride"] = 68.23, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://79698905581979"] = {name = "Ms. Muffet", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 57.15, ["Mega"] = 13.13, ["Mega|Ride"] = 80.78, ["Mega|Fly|Ride"] = 212.73}},
    ["rbxassetid://13620861015"] = {name = "Flying Fish", prices = {["default"] = 2.1, ["Fly"] = 28.6, ["Ride"] = 31.25, ["Fly|Ride"] = 43.65, ["Neon"] = 3.93, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 30.09, ["Neon|Fly|Ride"] = 54.22, ["Mega"] = 23.3, ["Mega|Fly"] = 150.53, ["Mega|Ride"] = 54.62, ["Mega|Fly|Ride"] = 103.69}},
    ["rbxassetid://100439668574210"] = {name = "Jiggly Jerboa", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 12.46, ["Mega|Ride"] = 78.37, ["Mega|Fly|Ride"] = 152.44}},
    ["rbxassetid://14815828879"] = {name = "Ghost", prices = {["default"] = 2.1, ["Fly"] = 20.89, ["Ride"] = 18.38, ["Neon"] = 7.88, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 75.42, ["Mega"] = 59.95, ["Mega|Fly"] = 170.64, ["Mega|Ride"] = 75.51, ["Mega|Fly|Ride"] = 123.38}},
    ["rbxassetid://140565380261180"] = {name = "Galapagos Sea Lion", prices = {["default"] = 2.1, ["Ride"] = 28.6, ["Fly|Ride"] = 82.58, ["Neon"] = 2.1, ["Neon|Ride"] = 15.74, ["Neon|Fly|Ride"] = 317.62, ["Mega"] = 11.63, ["Mega|Ride"] = 48.57}},
    ["rbxassetid://14146188240"] = {name = "Bluebottle Fly", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Fly|Ride"] = 139.22, ["Neon"] = 14.44, ["Mega"] = 161.44, ["Mega|Fly"] = 393.75, ["Mega|Fly|Ride"] = 517.79}},
    ["rbxassetid://15930540035"] = {name = "Sandfish", prices = {["default"] = 2.1, ["Ride"] = 32.82, ["Neon"] = 27.57, ["Mega"] = 160.12}},
    ["rbxassetid://74774507671765"] = {name = "Island Tarsier", prices = {["default"] = 2.1, ["Ride"] = 21.19, ["Neon"] = 3.66, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 32.8, ["Mega"] = 20.12, ["Mega|Ride"] = 84.92, ["Mega|Fly|Ride"] = 148.23}},
    ["rbxassetid://9678196095"] = {name = "Mouse", prices = {["default"] = 2.1, ["Fly"] = 26.82, ["Ride"] = 13.13, ["Fly|Ride"] = 78.75, ["Neon"] = 2.1, ["Neon|Fly"] = 25.24, ["Neon|Ride"] = 13.13, ["Neon|Fly|Ride"] = 33.71, ["Mega"] = 7.88, ["Mega|Fly"] = 52.47, ["Mega|Ride"] = 18.35, ["Mega|Fly|Ride"] = 59.89}},
    ["rbxassetid://100695038890951"] = {name = "Basic Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13104111122"] = {name = "Piranha", prices = {["default"] = 3.93, ["Fly"] = 72.19, ["Ride"] = 217.88, ["Neon"] = 77.46, ["Neon|Ride"] = 36.01}},
    ["rbxassetid://110856597065248"] = {name = "Bakeneko", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 48.75, ["Neon"] = 3.93, ["Neon|Ride"] = 42.24, ["Neon|Fly|Ride"] = 70.95, ["Mega"] = 20.11, ["Mega|Ride"] = 36.75}},
    ["rbxassetid://128979941112615"] = {name = "Dirty Ducky", prices = {["default"] = 2.1, ["Ride"] = 59.07, ["Neon"] = 10.49, ["Mega"] = 66.15, ["Mega|Ride"] = 211.76, ["Mega|Fly|Ride"] = 228.15}},
    ["rbxassetid://12479656052"] = {name = "Maleo Bird", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 20.15, ["Fly|Ride"] = 192.66, ["Neon"] = 17.07, ["Neon|Ride"] = 84.72, ["Neon|Fly|Ride"] = 107.84, ["Mega"] = 184.23, ["Mega|Ride"] = 127.07, ["Mega|Fly|Ride"] = 423.49}},
    ["rbxassetid://3200646599"] = {name = "Cat", prices = {["default"] = 2.1, ["Fly"] = 10.58, ["Ride"] = 24.94, ["Fly|Ride"] = 26.18, ["Neon"] = 2.1, ["Neon|Fly"] = 15.63, ["Neon|Ride"] = 13.13, ["Neon|Fly|Ride"] = 33.52, ["Mega"] = 11.64, ["Mega|Fly"] = 28.61, ["Mega|Ride"] = 20.12, ["Mega|Fly|Ride"] = 51.19}},
    ["rbxassetid://12479810452"] = {name = "Bali Starling", prices = {["default"] = 2.1, ["Fly"] = 21.17, ["Ride"] = 27.54, ["Fly|Ride"] = 49.64, ["Neon"] = 23.63, ["Neon|Ride"] = 90.57, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 141.48, ["Mega|Ride"] = 282.69, ["Mega|Fly|Ride"] = 332.07}},
    ["rbxassetid://9982819219"] = {name = "Dugong", prices = {["default"] = 6.57, ["Ride"] = 28.6, ["Fly|Ride"] = 152.43, ["Neon"] = 76.43, ["Neon|Ride"] = 303.73, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 234.93, ["Mega|Ride"] = 298.7, ["Mega|Fly|Ride"] = 698.92}},
    ["rbxassetid://3181727229"] = {name = "Buffalo", prices = {["default"] = 2.1, ["Fly"] = 15.89, ["Ride"] = 15.25, ["Neon"] = 2.1, ["Neon|Fly"] = 28.6, ["Neon|Ride"] = 13.29, ["Neon|Fly|Ride"] = 54.59, ["Mega"] = 31.78, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 80.07}},
    ["rbxassetid://99694153348188"] = {name = "Urchin", prices = {["default"] = 2.1, ["Neon"] = 5.25, ["Neon|Ride"] = 37.07, ["Mega"] = 38.19, ["Mega|Fly"] = 120.59, ["Mega|Ride"] = 115.5, ["Mega|Fly|Ride"] = 303.73}},
    ["rbxassetid://84089584046947"] = {name = "Blue Butterfly", prices = {["default"] = 2.1, ["Fly"] = 98.98, ["Fly|Ride"] = 131.25, ["Neon"] = 3.94, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 310.37, ["Mega"] = 30.72, ["Mega|Fly|Ride"] = 192.18}},
    ["rbxassetid://124485808787576"] = {name = "Tegu", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 2.1, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 3150, ["Mega"] = 10.5, ["Mega|Ride"] = 24.94, ["Mega|Fly|Ride"] = 100.59}},
    ["rbxassetid://8938703774"] = {name = "Bullfrog", prices = {["default"] = 2.1, ["Fly"] = 28.6, ["Ride"] = 15.44, ["Fly|Ride"] = 59.04, ["Neon"] = 6.57, ["Neon|Ride"] = 17.41, ["Neon|Fly|Ride"] = 168.37, ["Mega"] = 99.53, ["Mega|Ride"] = 75.09}},
    ["rbxassetid://102746202827395"] = {name = "Hopbop", prices = {["default"] = 2.1, ["Ride"] = 24.93, ["Neon"] = 3.93, ["Neon|Ride"] = 39.38, ["Mega"] = 36.01, ["Mega|Ride"] = 95.32, ["Mega|Fly|Ride"] = 179.21}},
    ["rbxassetid://6498255997"] = {name = "Stingray", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 15.36, ["Fly|Ride"] = 41.08, ["Neon"] = 5.41, ["Neon|Fly"] = 70.75, ["Neon|Ride"] = 24.47, ["Neon|Fly|Ride"] = 85.32, ["Mega"] = 121.67, ["Mega|Ride"] = 119.65, ["Mega|Fly|Ride"] = 246.27}},
    ["rbxassetid://13104106555"] = {name = "Mosquito", prices = {["default"] = 15.89, ["Ride"] = 48.51, ["Neon|Ride"] = 282.69, ["Mega"] = 205.41, ["Mega|Ride"] = 270.38, ["Mega|Fly|Ride"] = 1164.57}},
    ["rbxassetid://5721843483"] = {name = "Ground Sloth", prices = {["default"] = 2.1, ["Ride"] = 18.22, ["Fly|Ride"] = 70.92, ["Neon"] = 9.97, ["Neon|Fly"] = 61.4, ["Neon|Ride"] = 22.77, ["Mega"] = 315, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 199.66}},
    ["rbxassetid://4506925908"] = {name = "Robin", prices = {["default"] = 2.1, ["Fly"] = 28.09, ["Ride"] = 18.36, ["Neon"] = 15.38, ["Neon|Fly"] = 31.48, ["Neon|Ride"] = 31.78, ["Neon|Fly|Ride"] = 57.75, ["Mega"] = 136.5, ["Mega|Ride"] = 192.69, ["Mega|Fly|Ride"] = 177.19}},
    ["rbxassetid://10382786163"] = {name = "Sado Mole", prices = {["default"] = 2.1, ["Ride"] = 113.24, ["Neon"] = 28.85}},
    ["rbxassetid://14471275373"] = {name = "Ash Zebra", prices = {["default"] = 13.13, ["Neon"] = 105.86, ["Mega|Ride"] = 371.62}},
    ["rbxassetid://15923574361"] = {name = "Armadillo", prices = {["default"] = 2.1, ["Neon"] = 86.44, ["Neon|Ride"] = 28.53, ["Mega"] = 284.82, ["Mega|Ride"] = 283.71}},
    ["rbxassetid://15921927876"] = {name = "Coyote", prices = {["default"] = 5.24, ["Ride"] = 39.31, ["Neon"] = 61.1, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 113.3, ["Mega"] = 393.75, ["Mega|Ride"] = 381.14, ["Mega|Fly|Ride"] = 423.49}},
    ["rbxassetid://74353184935672"] = {name = "Sheepdog Ducky", prices = {["default"] = 2.1, ["Neon"] = 3.92, ["Mega"] = 15.9, ["Mega|Ride"] = 63.54, ["Mega|Fly|Ride"] = 312.23}},
    ["rbxassetid://4748889845"] = {name = "Easter 2020 Egg", prices = {["default"] = 48.97}},
    ["rbxassetid://4752655872"] = {name = "Chick", prices = {["default"] = 2.1, ["Fly"] = 20.56, ["Ride"] = 22.32, ["Fly|Ride"] = 45.51, ["Neon"] = 39.38, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 96.5, ["Mega"] = 262.57, ["Mega|Ride"] = 275.63, ["Mega|Fly|Ride"] = 257.25}},
    ["rbxassetid://17174085645"] = {name = "Garden Snake", prices = {["default"] = 2.1, ["Ride"] = 15.32, ["Fly|Ride"] = 28.88, ["Neon"] = 3.93, ["Neon|Ride"] = 21.17, ["Neon|Fly|Ride"] = 63, ["Mega"] = 28.88, ["Mega|Ride"] = 49.81, ["Mega|Fly|Ride"] = 484.89}},
    ["rbxassetid://17661844380"] = {name = "Show Pony", prices = {["default"] = 2.1, ["Ride"] = 107.98, ["Neon"] = 3.82, ["Neon|Ride"] = 28.77, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 31.13, ["Mega|Ride"] = 55.08, ["Mega|Fly|Ride"] = 111.07}},
    ["rbxassetid://8077196440"] = {name = "Walrus", prices = {["default"] = 2.1, ["Fly"] = 45.85, ["Ride"] = 27.44, ["Neon"] = 8.49, ["Neon|Ride"] = 28.61, ["Mega"] = 86.83, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://13104118499"] = {name = "Liger", prices = {["default"] = 13.12, ["Fly"] = 65.63, ["Ride"] = 26.25, ["Neon"] = 150.94, ["Neon|Ride"] = 70.95, ["Mega"] = 233.63, ["Mega|Ride"] = 265.13, ["Mega|Fly|Ride"] = 663.8}},
    ["rbxassetid://120937667166493"] = {name = "Aye Aye", prices = {["default"] = 2.1, ["Ride"] = 30.73, ["Neon"] = 2.1, ["Mega"] = 11.79, ["Mega|Ride"] = 32.54, ["Mega|Fly|Ride"] = 129.89}},
    ["rbxassetid://3199974297"] = {name = "Cracked Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15348350458"] = {name = "Beluga Whale", prices = {["default"] = 2.1, ["Fly"] = 20.49, ["Ride"] = 16.94, ["Fly|Ride"] = 70.92, ["Neon"] = 3.68, ["Neon|Fly"] = 38.12, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 31.17, ["Mega|Fly"] = 103.77, ["Mega|Ride"] = 45.92, ["Mega|Fly|Ride"] = 110.12}},
    ["rbxassetid://7126719464"] = {name = "Wolpertinger", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 21.15, ["Fly|Ride"] = 53.55, ["Neon"] = 5.25, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 17.16, ["Neon|Fly|Ride"] = 61.62, ["Mega"] = 104.21, ["Mega|Ride"] = 67.13, ["Mega|Fly|Ride"] = 106.95}},
    ["rbxassetid://125112456358906"] = {name = "Frankenfeline", prices = {["default"] = 2.1, ["Ride"] = 69.37, ["Fly|Ride"] = 84.69, ["Neon"] = 3.84, ["Neon|Ride"] = 70.88, ["Neon|Fly|Ride"] = 82.59, ["Mega"] = 19.69, ["Mega|Ride"] = 36.75, ["Mega|Fly|Ride"] = 117.53}},
    ["rbxassetid://80556114592490"] = {name = "Japanese Snow Fairy", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Fly"] = 78.75, ["Neon|Fly|Ride"] = 158521.2, ["Mega"] = 15.75, ["Mega|Fly"] = 99.75, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 119.68}},
    ["rbxassetid://124671555129102"] = {name = "Ratatoskr", prices = {["default"] = 2.1, ["Fly"] = 26.24, ["Ride"] = 24.43, ["Neon"] = 2.1, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 28.61, ["Neon|Fly|Ride"] = 53.18, ["Mega"] = 20.1, ["Mega|Fly"] = 84, ["Mega|Ride"] = 32.8, ["Mega|Fly|Ride"] = 97.13}},
    ["rbxassetid://116184296449988"] = {name = "Pinkypillar", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 14.44, ["Mega|Ride"] = 116.81}},
    ["rbxassetid://74353532164157"] = {name = "Red Panda Ducky", prices = {["default"] = 2.1, ["Ride"] = 44.63, ["Neon"] = 2.1, ["Neon|Fly"] = 141.84, ["Neon|Ride"] = 92.12, ["Neon|Fly|Ride"] = 420, ["Mega"] = 17.84, ["Mega|Ride"] = 92.93}},
    ["rbxassetid://4708551264"] = {name = "Bandicoot", prices = {["default"] = 2.1, ["Fly"] = 17061.43, ["Ride"] = 25.41, ["Fly|Ride"] = 39.35, ["Neon"] = 3.86, ["Neon|Fly"] = 21.19, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 36.71, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 103.69}},
    ["rbxassetid://12480314681"] = {name = "Malaysian Tapir", prices = {["default"] = 38.79, ["Ride"] = 39.38, ["Neon"] = 104.42, ["Neon|Ride"] = 259.88, ["Mega"] = 546.02, ["Mega|Ride"] = 416.73, ["Mega|Fly|Ride"] = 706.15}},
    ["rbxassetid://17482380743"] = {name = "Classic Teapot", prices = {["default"] = 2.1, ["Fly"] = 32.82, ["Ride"] = 30.19, ["Fly|Ride"] = 196.88, ["Neon"] = 41.15, ["Mega"] = 262.5}},
    ["rbxassetid://14146142724"] = {name = "Mongoose", prices = {["default"] = 2.55, ["Ride"] = 31.5, ["Fly|Ride"] = 422.03, ["Neon"] = 36.01, ["Neon|Ride"] = 55.13, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 138.87, ["Mega|Ride"] = 181.05, ["Mega|Fly|Ride"] = 182.26}},
    ["rbxassetid://3181727351"] = {name = "Dog", prices = {["default"] = 2.1, ["Fly"] = 10.5, ["Ride"] = 11.29, ["Fly|Ride"] = 27.54, ["Neon"] = 2.1, ["Neon|Fly"] = 12.96, ["Neon|Ride"] = 15.74, ["Neon|Fly|Ride"] = 27.01, ["Mega"] = 11.43, ["Mega|Fly"] = 17.07, ["Mega|Ride"] = 17.32, ["Mega|Fly|Ride"] = 52.5}},
    ["rbxassetid://14267322852"] = {name = "Angelfish", prices = {["default"] = 2.1, ["Neon"] = 6.57, ["Neon|Fly"] = 141.84, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 65.63, ["Mega|Ride"] = 137.82}},
    ["rbxassetid://110130591707207"] = {name = "California Condor", prices = {["default"] = 2.1, ["Ride"] = 31.49, ["Neon"] = 2.1, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 31.78, ["Neon|Fly|Ride"] = 78.68, ["Mega"] = 8.77, ["Mega|Fly"] = 30.73, ["Mega|Ride"] = 45.89, ["Mega|Fly|Ride"] = 79.26}},
    ["rbxassetid://123567499475377"] = {name = "Forest Sprite", prices = {["default"] = 2.1, ["Ride"] = 55.06, ["Neon"] = 2.1, ["Neon|Fly"] = 42, ["Mega"] = 14.43, ["Mega|Ride"] = 113.3, ["Mega|Fly|Ride"] = 212.63}},
    ["rbxassetid://8663441035"] = {name = "Lunar White Tiger", prices = {["default"] = 2.1, ["Ride"] = 15.73, ["Fly|Ride"] = 49.88, ["Neon"] = 8.54, ["Neon|Fly"] = 76.9, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 111.48, ["Mega"] = 95.82, ["Mega|Ride"] = 105.89, ["Mega|Fly|Ride"] = 258.3}},
    ["rbxassetid://16000498338"] = {name = "Groundhog", prices = {["default"] = 157.5, ["Ride"] = 183.75, ["Fly|Ride"] = 393.75, ["Neon"] = 909.71, ["Neon|Ride"] = 845.9, ["Neon|Fly|Ride"] = 833.2, ["Mega"] = 8469.5, ["Mega|Fly|Ride"] = 3033.76}},
    ["rbxassetid://73268582142443"] = {name = "Kelp Raider", prices = {["default"] = 2.1, ["Fly|Ride"] = 131.25, ["Neon"] = 9.18, ["Neon|Ride"] = 47.25, ["Mega"] = 91.88, ["Mega|Fly|Ride"] = 393.37}},
    ["rbxassetid://16369178617"] = {name = "Ornate Horned Frog", prices = {["default"] = 6.43, ["Fly"] = 103.68, ["Ride"] = 38.07, ["Neon"] = 15.89, ["Neon|Ride"] = 144.38, ["Neon|Fly|Ride"] = 257.25, ["Mega"] = 226.57, ["Mega|Ride"] = 406.55, ["Mega|Fly|Ride"] = 409.53}},
    ["rbxassetid://6245080170"] = {name = "Lunar Ox", prices = {["default"] = 2.1, ["Fly"] = 22.32, ["Ride"] = 13.12, ["Fly|Ride"] = 42.36, ["Neon"] = 3.89, ["Neon|Fly"] = 43.32, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 61.69, ["Mega"] = 61.42, ["Mega|Ride"] = 70.91, ["Mega|Fly|Ride"] = 99.53}},
    ["rbxassetid://92652981666929"] = {name = "Starmite", prices = {["default"] = 2.1, ["Fly"] = 36.01, ["Ride"] = 15.75, ["Fly|Ride"] = 122.79, ["Neon"] = 5.25, ["Neon|Fly"] = 42.36, ["Neon|Ride"] = 103.52, ["Mega"] = 282.69}},
    ["rbxassetid://9482496753"] = {name = "King Penguin", prices = {["default"] = 3.78, ["Fly"] = 26.24, ["Ride"] = 14.44, ["Fly|Ride"] = 35.22, ["Neon"] = 19.69, ["Neon|Fly"] = 57.18, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 141.48, ["Mega"] = 144.38, ["Mega|Ride"] = 265.53, ["Mega|Fly|Ride"] = 277.39}},
    ["rbxassetid://10489161125"] = {name = "Tanuki", prices = {["default"] = 6.57, ["Ride"] = 30.19, ["Fly|Ride"] = 246.75, ["Neon"] = 20.1, ["Neon|Fly|Ride"] = 628.87, ["Mega"] = 254.1, ["Mega|Ride"] = 115.5, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://7126720060"] = {name = "Wyvern", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 14.9, ["Fly|Ride"] = 42, ["Neon"] = 37.06, ["Neon|Fly"] = 30.72, ["Neon|Ride"] = 35.28, ["Neon|Fly|Ride"] = 54.12, ["Mega"] = 233.63, ["Mega|Ride"] = 124.73, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://4506925800"] = {name = "Swan", prices = {["default"] = 57.72, ["Fly"] = 141.84, ["Ride"] = 77.44, ["Fly|Ride"] = 110.24, ["Neon"] = 262.49, ["Neon|Fly"] = 301.87, ["Neon|Ride"] = 304.77, ["Neon|Fly|Ride"] = 421.37, ["Mega|Ride"] = 1397.82, ["Mega|Fly|Ride"] = 1744.96}},
    ["rbxassetid://13621428133"] = {name = "Tortuga de la Isla", prices = {["default"] = 232.15, ["Fly"] = 379.92, ["Ride"] = 265.12, ["Fly|Ride"] = 261.19, ["Neon"] = 1552.73, ["Neon|Ride"] = 1055.52, ["Neon|Fly|Ride"] = 959.6, ["Mega"] = 10586.86, ["Mega|Fly|Ride"] = 3712.83}},
    ["rbxassetid://6684832189"] = {name = "Lamb", prices = {["default"] = 64.03, ["Fly"] = 84, ["Ride"] = 78.35, ["Fly|Ride"] = 115.5, ["Neon"] = 367.5, ["Neon|Ride"] = 303.73, ["Neon|Fly|Ride"] = 291.38, ["Mega|Fly|Ride"] = 1187.58}},
    ["rbxassetid://122365328950491"] = {name = "Blossom Snake", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Fly|Ride"] = 99.5, ["Neon"] = 19.69, ["Neon|Ride"] = 48.72, ["Neon|Fly|Ride"] = 303.73, ["Mega"] = 128.07, ["Mega|Ride"] = 122.07, ["Mega|Fly|Ride"] = 409.53}},
    ["rbxassetid://14360919997"] = {name = "Toasty Red Panda", prices = {["default"] = 8.77, ["Ride"] = 17.07, ["Fly|Ride"] = 135.37, ["Neon"] = 48.57, ["Neon|Ride"] = 99.53, ["Neon|Fly|Ride"] = 184.23, ["Mega"] = 371.98, ["Mega|Ride"] = 308.89, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://3181727278"] = {name = "Rabbit", prices = {["default"] = 2.1, ["Fly"] = 30.19, ["Ride"] = 17.07, ["Fly|Ride"] = 39.38, ["Neon"] = 3.84, ["Neon|Ride"] = 24.36, ["Neon|Fly|Ride"] = 70.95, ["Mega"] = 57.75, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 99.53, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://14782579567"] = {name = "Nightmare Owl", prices = {["default"] = 3.94, ["Fly"] = 42, ["Ride"] = 26.25, ["Fly|Ride"] = 104.99, ["Neon"] = 59.06, ["Neon|Ride"] = 73.5, ["Neon|Fly|Ride"] = 136.52, ["Mega"] = 317.62, ["Mega|Ride"] = 1178.48, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://6498256342"] = {name = "Narwhal", prices = {["default"] = 2.1, ["Fly"] = 26.84, ["Ride"] = 15.75, ["Fly|Ride"] = 45.93, ["Neon"] = 12.08, ["Neon|Ride"] = 25.23, ["Neon|Fly|Ride"] = 92.54, ["Mega"] = 124.69, ["Mega|Ride"] = 129.94, ["Mega|Fly|Ride"] = 189.27}},
    ["rbxassetid://9227407648"] = {name = "Ibex", prices = {["default"] = 2.1, ["Ride"] = 23.3, ["Fly|Ride"] = 328.13, ["Neon"] = 34.12, ["Neon|Ride"] = 34.15, ["Neon|Fly|Ride"] = 63.54, ["Mega"] = 262.56, ["Mega|Ride"] = 141.88}},
    ["rbxassetid://16440727263"] = {name = "Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 28.6, ["Ride"] = 15.75, ["Neon"] = 2.1, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 71.35, ["Mega"] = 11.82, ["Mega|Ride"] = 24.94, ["Mega|Fly|Ride"] = 81.38}},
    ["rbxassetid://10318106327"] = {name = "Yellow Butterfly", prices = {["default"] = 2.1, ["Fly"] = 55.31, ["Ride"] = 15.75, ["Fly|Ride"] = 50.82, ["Neon"] = 7.88, ["Neon|Fly"] = 70.92, ["Neon|Ride"] = 31.27, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 103.69, ["Mega|Ride"] = 111.57, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://13894169749"] = {name = "Black Kite", prices = {["default"] = 2.1, ["Fly"] = 28.6, ["Ride"] = 18.38, ["Fly|Ride"] = 91.88, ["Neon"] = 19.06, ["Neon|Ride"] = 152.44, ["Neon|Fly|Ride"] = 127.07, ["Mega"] = 137.64, ["Mega|Fly|Ride"] = 270.38}},
    ["rbxassetid://4506925595"] = {name = "Polar Bear", prices = {["default"] = 106.32, ["Fly"] = 182, ["Ride"] = 118.13, ["Fly|Ride"] = 226.47, ["Neon"] = 472.5, ["Neon|Fly"] = 526.32, ["Neon|Ride"] = 487.01, ["Neon|Fly|Ride"] = 538.11, ["Mega|Fly|Ride"] = 1639.97}},
    ["rbxassetid://14639006189"] = {name = "Canada Goose", prices = {["default"] = 5.8, ["Ride"] = 72.19, ["Neon"] = 48.7, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 889.31, ["Mega"] = 281.91, ["Mega|Ride"] = 346.5, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://5721844402"] = {name = "Triceratops", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 16.95, ["Fly|Ride"] = 70.29, ["Neon"] = 9.17, ["Neon|Fly"] = 152.44, ["Neon|Ride"] = 30.85, ["Neon|Fly|Ride"] = 106.32, ["Mega"] = 244.39, ["Mega|Ride"] = 184.23, ["Mega|Fly|Ride"] = 167.28}},
    ["rbxassetid://83805820117149"] = {name = "Golden Jaguar", prices = {["default"] = 18.95, ["Ride"] = 65.63, ["Fly|Ride"] = 205.34, ["Neon"] = 78.53, ["Neon|Ride"] = 84.71, ["Neon|Fly|Ride"] = 282.69, ["Mega"] = 409.73, ["Mega|Ride"] = 426.57, ["Mega|Fly|Ride"] = 381.94}},
    ["rbxassetid://13936754497"] = {name = "Pinocchio", prices = {["default"] = 2.63}},
    ["rbxassetid://17059776562"] = {name = "Ankylosaurus", prices = {["default"] = 2.1, ["Ride"] = 28.88, ["Neon"] = 43.46, ["Neon|Fly|Ride"] = 607.44, ["Mega"] = 275.63, ["Mega|Ride"] = 346.2, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://3181727813"] = {name = "Horse", prices = {["default"] = 28.86, ["Fly"] = 31.46, ["Ride"] = 32.82, ["Fly|Ride"] = 50.48, ["Neon|Fly"] = 101818.18, ["Neon|Fly|Ride"] = 232.32, ["Mega"] = 2117.38, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://101098195340953"] = {name = "Mexican Wolf", prices = {["default"] = 2.1, ["Ride"] = 16.95, ["Neon"] = 2.1, ["Neon|Ride"] = 28.61, ["Neon|Fly|Ride"] = 112.07, ["Mega"] = 21, ["Mega|Fly"] = 241.4, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 156.91}},
    ["rbxassetid://13894408663"] = {name = "Seagull", prices = {["default"] = 2.57, ["Fly"] = 39.38, ["Ride"] = 30.73, ["Neon"] = 30.72, ["Neon|Fly|Ride"] = 213.87, ["Mega"] = 91.88, ["Mega|Fly"] = 379.95, ["Mega|Fly|Ride"] = 353.61}},
    ["rbxassetid://6998403532"] = {name = "Sasquatch", prices = {["default"] = 2.1, ["Fly"] = 28.6, ["Ride"] = 14.44, ["Fly|Ride"] = 50.06, ["Neon"] = 12.7, ["Neon|Fly"] = 27.54, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 62.76, ["Mega"] = 127.08, ["Mega|Ride"] = 116.8, ["Mega|Fly|Ride"] = 215.27}},
    ["rbxassetid://108348392849720"] = {name = "Water Opossum", prices = {["default"] = 2.1, ["Ride"] = 65.63, ["Neon"] = 3.92, ["Neon|Ride"] = 23.3, ["Mega"] = 27.57, ["Mega|Ride"] = 69.29, ["Mega|Fly|Ride"] = 211.76}},
    ["rbxassetid://11758575705"] = {name = "Moon Rabbit", prices = {["default"] = 36.72, ["Ride"] = 76.5, ["Neon"] = 173.6, ["Neon|Ride"] = 225.75, ["Mega"] = 853.13, ["Mega|Ride"] = 761.24, ["Mega|Fly|Ride"] = 882.8}},
    ["rbxassetid://15922874831"] = {name = "Roadrunner", prices = {["default"] = 2.1, ["Fly"] = 78.75, ["Ride"] = 21.19, ["Fly|Ride"] = 170.62, ["Neon"] = 124.59, ["Mega"] = 207.38, ["Mega|Ride"] = 198.02, ["Mega|Fly|Ride"] = 964.47}},
    ["rbxassetid://6060988175"] = {name = "Snowman", prices = {["default"] = 2.1, ["Fly"] = 32.81, ["Ride"] = 21, ["Fly|Ride"] = 55.13, ["Neon"] = 15.63, ["Neon|Fly"] = 62.46, ["Neon|Ride"] = 39.57, ["Neon|Fly|Ride"] = 82.26, ["Mega"] = 196.67, ["Mega|Ride"] = 152.78, ["Mega|Fly|Ride"] = 192.94}},
    ["rbxassetid://12720029414"] = {name = "Wood Pigeon", prices = {["default"] = 84.51, ["Fly"] = 433.13, ["Ride"] = 349.2, ["Neon"] = 18316.2, ["Mega|Ride"] = 1753.5, ["Mega|Fly|Ride"] = 1744.96}},
    ["rbxassetid://136340738568203"] = {name = "Mr Whiskerpips", prices = {["default"] = 7.77, ["Ride"] = 30.19, ["Fly|Ride"] = 72.19, ["Neon"] = 59.05, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 129.94, ["Mega"] = 282.19, ["Mega|Ride"] = 262.49, ["Mega|Fly|Ride"] = 383.1}},
    ["rbxassetid://127204329704553"] = {name = "German Shepherd", prices = {["default"] = 52.5, ["Fly"] = 118.12, ["Ride"] = 91.2, ["Fly|Ride"] = 190.47, ["Neon"] = 223.13, ["Neon|Ride"] = 225.74, ["Neon|Fly|Ride"] = 377.4, ["Mega"] = 981.42, ["Mega|Ride"] = 930.61, ["Mega|Fly|Ride"] = 997.5}},
    ["rbxassetid://99868640713300"] = {name = "Puptune", prices = {["default"] = 16.89, ["Ride"] = 53.82, ["Fly|Ride"] = 6879.79, ["Neon"] = 74.6, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 259.83, ["Mega"] = 386.77, ["Mega|Ride"] = 326.82, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://9993276067"] = {name = "2022 Uplift Butterfly", prices = {["default"] = 3.84, ["Ride"] = 30.73, ["Fly|Ride"] = 91.04, ["Neon"] = 44.47, ["Neon|Ride"] = 141.83, ["Neon|Fly|Ride"] = 211.8, ["Mega|Ride"] = 529.35, ["Mega|Fly|Ride"] = 471.09}},
    ["rbxassetid://136574776317301"] = {name = "Sweetheart Rat", prices = {["default"] = 16.58, ["Ride"] = 52.94, ["Fly|Ride"] = 282.61, ["Neon"] = 72.07, ["Neon|Ride"] = 85.13, ["Neon|Fly|Ride"] = 268.92, ["Mega"] = 315.51, ["Mega|Ride"] = 258.57, ["Mega|Fly|Ride"] = 477.1}},
    ["rbxassetid://17649489402"] = {name = "Cow Calf", prices = {["default"] = 5.13, ["Ride"] = 26.25, ["Neon"] = 65.64, ["Neon|Fly"] = 113.27, ["Neon|Ride"] = 56.05, ["Neon|Fly|Ride"] = 90.57, ["Mega"] = 227.07, ["Mega|Ride"] = 376.53, ["Mega|Fly|Ride"] = 380.67}},
    ["rbxassetid://77869404304609"] = {name = "Budgie Witch", prices = {["default"] = 2.1, ["Ride"] = 33.88, ["Fly|Ride"] = 65.63, ["Neon"] = 2.1, ["Neon|Fly"] = 28.6, ["Neon|Ride"] = 45.52, ["Mega"] = 11.81, ["Mega|Ride"] = 70.95, ["Mega|Fly|Ride"] = 706.15}},
    ["rbxassetid://111676861947081"] = {name = "The Black Dog", prices = {["default"] = 3.13, ["Ride"] = 24.35, ["Neon"] = 7.86, ["Neon|Fly"] = 105.86, ["Neon|Ride"] = 49.76, ["Mega"] = 90.56, ["Mega|Ride"] = 202.23, ["Mega|Fly|Ride"] = 240.34}},
    ["rbxassetid://13104122472"] = {name = "Borhyaena Gigantica", prices = {["default"] = 2.1, ["Ride"] = 84.69, ["Neon"] = 18.36, ["Neon|Ride"] = 295.32, ["Mega"] = 336, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://105232492496005"] = {name = "Firefighter Gibbon", prices = {["default"] = 2.63, ["Ride"] = 74.97, ["Neon"] = 16.57, ["Neon|Ride"] = 78.72, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 85.32, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 282.69}},
    ["rbxassetid://3409443514"] = {name = "Elephant", prices = {["default"] = 603.75, ["Fly"] = 875.34, ["Ride"] = 602.43, ["Fly|Ride"] = 771.75, ["Neon|Ride"] = 2026.34, ["Neon|Fly|Ride"] = 1908.82, ["Mega|Fly|Ride"] = 5878.95}},
    ["rbxassetid://10137833682"] = {name = "Brown-Chested Pheasant", prices = {["default"] = 3.89, ["Fly"] = 57.18, ["Ride"] = 19.9, ["Fly|Ride"] = 70.54, ["Neon"] = 20.29, ["Neon|Ride"] = 84.48, ["Mega"] = 219.63, ["Mega|Ride"] = 280.3, ["Mega|Fly|Ride"] = 281.63}},
    ["rbxassetid://12490691849"] = {name = "Gecko", prices = {["default"] = 3.94, ["Fly"] = 70.88, ["Ride"] = 23.45, ["Fly|Ride"] = 70.76, ["Neon"] = 42.24, ["Neon|Fly"] = 315, ["Neon|Ride"] = 79.36, ["Neon|Fly|Ride"] = 78.73, ["Mega"] = 263.62, ["Mega|Ride"] = 253.04, ["Mega|Fly|Ride"] = 336}},
    ["rbxassetid://9913459163"] = {name = "Trapdoor Snail", prices = {["default"] = 2.1, ["Fly"] = 21.19, ["Ride"] = 21.19, ["Fly|Ride"] = 317.55, ["Neon"] = 60.35, ["Mega"] = 303.73, ["Mega|Ride"] = 317.62, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://124413732651376"] = {name = "Gumball Caterpillar", prices = {["default"] = 2.1, ["Fly"] = 27.54, ["Ride"] = 31.77, ["Fly|Ride"] = 63.66, ["Neon"] = 11.66, ["Neon|Ride"] = 35.81, ["Neon|Fly|Ride"] = 105, ["Mega"] = 55.82, ["Mega|Ride"] = 93.29, ["Mega|Fly|Ride"] = 191.62}},
    ["rbxassetid://96107383056013"] = {name = "Gummy Guana", prices = {["default"] = 2.1, ["Ride"] = 19.06, ["Neon"] = 2.1, ["Neon|Ride"] = 25.43, ["Neon|Fly|Ride"] = 70.88, ["Mega"] = 14.44, ["Mega|Fly"] = 79.42}},
    ["rbxassetid://3261465951"] = {name = "Pet Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://11245006051"] = {name = "Therapy Dog", prices = {["default"] = 3.92, ["Neon"] = 87.6, ["Neon|Ride"] = 78.73, ["Mega"] = 385.38, ["Mega|Ride"] = 288.75, ["Mega|Fly|Ride"] = 717.81}},
    ["rbxassetid://76323474173289"] = {name = "Kelp Crewmate", prices = {["default"] = 2.1, ["Neon"] = 6.57, ["Neon|Ride"] = 63.54, ["Neon|Fly|Ride"] = 57.75, ["Mega"] = 40.69, ["Mega|Ride"] = 63, ["Mega|Fly|Ride"] = 356.35}},
    ["rbxassetid://14978701264"] = {name = "Scarecrow Horse", prices = {["default"] = 2.1, ["Fly"] = 41.99, ["Ride"] = 24.62, ["Fly|Ride"] = 328.11, ["Neon"] = 10.5, ["Neon|Fly"] = 42, ["Neon|Ride"] = 44.48, ["Neon|Fly|Ride"] = 194.99, ["Mega"] = 136.5, ["Mega|Ride"] = 120.71, ["Mega|Fly|Ride"] = 164.11}},
    ["rbxassetid://3409443801"] = {name = "Lion", prices = {["default"] = 446.25, ["Fly"] = 755.73, ["Ride"] = 498.75, ["Fly|Ride"] = 563.07, ["Neon|Ride"] = 1312.5, ["Neon|Fly|Ride"] = 1384.41, ["Mega|Fly|Ride"] = 6634.8}},
    ["rbxassetid://13979014954"] = {name = "Fossa", prices = {["default"] = 2.63, ["Fly"] = 196.88, ["Ride"] = 70.92, ["Neon"] = 34.13, ["Neon|Ride"] = 127.07, ["Mega"] = 211.31, ["Mega|Ride"] = 212.73, ["Mega|Fly|Ride"] = 423.49}},
    ["rbxassetid://137886461285917"] = {name = "Angus Cow", prices = {["default"] = 2.1, ["Ride"] = 24.25, ["Neon"] = 3.94, ["Neon|Ride"] = 25.59, ["Neon|Fly|Ride"] = 119.44, ["Mega"] = 30.19, ["Mega|Fly"] = 124.69, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 212.62}},
    ["rbxassetid://128343324254978"] = {name = "Blue Cat", prices = {["default"] = 2.1, ["Ride"] = 26.24, ["Neon"] = 2.1, ["Neon|Ride"] = 65.49, ["Mega"] = 19.67, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 313.67}},
    ["rbxassetid://79274485636628"] = {name = "Indian Flying Fox", prices = {["default"] = 7.88, ["Fly"] = 60.38, ["Ride"] = 39.37, ["Fly|Ride"] = 110.1, ["Neon"] = 36.75, ["Neon|Ride"] = 48.57, ["Neon|Fly|Ride"] = 105.83, ["Mega"] = 276.54, ["Mega|Fly"] = 282.69, ["Mega|Ride"] = 235.23, ["Mega|Fly|Ride"] = 278.25}},
    ["rbxassetid://96039704958671"] = {name = "Singularity Pisces", prices = {["default"] = 5.25, ["Neon"] = 67.11, ["Neon|Fly|Ride"] = 845.78, ["Mega"] = 254.1, ["Mega|Ride"] = 815.2, ["Mega|Fly|Ride"] = 954.85}},
    ["rbxassetid://12489494348"] = {name = "Komodo Dragon", prices = {["default"] = 15.9, ["Neon"] = 44.62, ["Mega"] = 455.02, ["Mega|Fly|Ride"] = 910.03}},
    ["rbxassetid://14360919129"] = {name = "Flaming Zebra", prices = {["default"] = 12.81, ["Ride"] = 52.5, ["Fly|Ride"] = 65.63, ["Neon"] = 63, ["Neon|Ride"] = 125.94, ["Neon|Fly|Ride"] = 281.53, ["Mega"] = 506.63, ["Mega|Ride"] = 360.94, ["Mega|Fly|Ride"] = 565.35}},
    ["rbxassetid://108242367048842"] = {name = "Honey Badger", prices = {["default"] = 301.87, ["Ride"] = 341.25, ["Fly|Ride"] = 477.75, ["Neon"] = 1765.47, ["Neon|Ride"] = 1903.13, ["Neon|Fly|Ride"] = 3176.08, ["Mega|Fly|Ride"] = 3543.75}},
    ["rbxassetid://11119262646"] = {name = "Evil Chickatrice", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Fly|Ride"] = 99.5, ["Neon"] = 52.49, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 141.88, ["Mega|Ride"] = 193.75, ["Mega|Fly|Ride"] = 256.22}},
    ["rbxassetid://120631772928905"] = {name = "Subzero Scorpion", prices = {["default"] = 2.63, ["Ride"] = 22.32, ["Fly|Ride"] = 278.54, ["Neon"] = 112.21, ["Neon|Ride"] = 92.12, ["Mega"] = 176.81, ["Mega|Fly|Ride"] = 1200.56}},
    ["rbxassetid://70394243440806"] = {name = "Ghostly Cat", prices = {["default"] = 6.57, ["Ride"] = 26.24, ["Fly|Ride"] = 141.84, ["Neon"] = 24.94, ["Neon|Ride"] = 90.56, ["Neon|Fly|Ride"] = 313.22, ["Mega"] = 188.71, ["Mega|Ride"] = 217.88, ["Mega|Fly|Ride"] = 314.98}},
    ["rbxassetid://108186720416551"] = {name = "Storm Condor", prices = {["default"] = 2.1, ["Ride"] = 28.6, ["Fly|Ride"] = 57.23, ["Neon"] = 6.12, ["Neon|Fly"] = 65.64, ["Neon|Ride"] = 105, ["Mega"] = 36.75, ["Mega|Fly"] = 99.53, ["Mega|Ride"] = 62.74, ["Mega|Fly|Ride"] = 190.58}},
    ["rbxassetid://11181152874"] = {name = "Mule", prices = {["default"] = 31.48, ["Ride"] = 57.18, ["Fly|Ride"] = 133.38, ["Neon"] = 233.94, ["Neon|Ride"] = 229.64, ["Neon|Fly|Ride"] = 455.02, ["Mega"] = 988.83, ["Mega|Ride"] = 885.65, ["Mega|Fly|Ride"] = 948.04}},
    ["rbxassetid://94781392732758"] = {name = "Onza", prices = {["default"] = 2.1, ["Fly"] = 70.88, ["Ride"] = 22.28, ["Fly|Ride"] = 141.84, ["Neon"] = 7.86, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 36.75, ["Neon|Fly|Ride"] = 115.5, ["Mega"] = 65.62, ["Mega|Fly"] = 159.88, ["Mega|Ride"] = 81.38, ["Mega|Fly|Ride"] = 163.11}},
    ["rbxassetid://102763887893057"] = {name = "Cherub Chipmunk", prices = {["default"] = 2.1, ["Fly"] = 70.92, ["Ride"] = 28.49, ["Fly|Ride"] = 57.18, ["Neon"] = 2.63, ["Neon|Ride"] = 36.01, ["Neon|Fly|Ride"] = 89.1, ["Mega"] = 24.44, ["Mega|Ride"] = 73.43, ["Mega|Fly|Ride"] = 182.01}},
    ["rbxassetid://104845330408668"] = {name = "Icy Porcupine", prices = {["default"] = 2.1, ["Ride"] = 21.19, ["Fly|Ride"] = 262.5, ["Neon"] = 6.36, ["Neon|Ride"] = 30.73, ["Neon|Fly|Ride"] = 472.49, ["Mega"] = 62.93, ["Mega|Ride"] = 84, ["Mega|Fly|Ride"] = 210.16}},
    ["rbxassetid://12597275903"] = {name = "White Sand Dollar", prices = {["default"] = 69.89, ["Fly"] = 141.84, ["Ride"] = 78.75, ["Fly|Ride"] = 152.43, ["Neon"] = 353.53, ["Neon|Fly"] = 423.39, ["Neon|Ride"] = 288.75, ["Neon|Fly|Ride"] = 565.35, ["Mega|Fly|Ride"] = 819}},
    ["rbxassetid://9901393350"] = {name = "Irish Water Spaniel", prices = {["default"] = 332.29, ["Ride"] = 320.43, ["Fly|Ride"] = 454.98, ["Neon|Ride"] = 1365, ["Neon|Fly|Ride"] = 1509.38, ["Mega"] = 12704.24, ["Mega|Fly|Ride"] = 6067.5}},
    ["rbxassetid://128640048014369"] = {name = "River Otter", prices = {["default"] = 3.94, ["Neon"] = 15.52, ["Mega"] = 64.98, ["Mega|Fly"] = 423.49, ["Mega|Ride"] = 120.71, ["Mega|Fly|Ride"] = 325.5}},
    ["rbxassetid://138984599254588"] = {name = "Tree Sasquatch", prices = {["default"] = 2.1, ["Ride"] = 32.94, ["Neon"] = 10.28, ["Neon|Ride"] = 52.5, ["Mega"] = 59.07, ["Mega|Ride"] = 131.07, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://15870220155"] = {name = "Vulture", prices = {["default"] = 2.1, ["Ride"] = 53.82, ["Fly|Ride"] = 52.5, ["Neon"] = 44.36, ["Mega"] = 286.13}},
    ["rbxassetid://7734902490"] = {name = "Halloween Black Mummy Cat", prices = {["default"] = 2.1, ["Ride"] = 18.24, ["Fly|Ride"] = 57.18, ["Neon"] = 3.93, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 66.4, ["Mega"] = 50.46, ["Mega|Ride"] = 48.56, ["Mega|Fly|Ride"] = 126.39}},
    ["rbxassetid://116677376014234"] = {name = "Sunflower Friend", prices = {["default"] = 2.1, ["Ride"] = 160.9, ["Neon"] = 7.23, ["Mega"] = 23.3, ["Mega|Fly|Ride"] = 989.63}},
    ["rbxassetid://13186022212"] = {name = "Grinmoire", prices = {["default"] = 2.1, ["Fly"] = 57.32, ["Ride"] = 16.86, ["Fly|Ride"] = 75.16, ["Neon"] = 3.15, ["Neon|Ride"] = 15.89, ["Neon|Fly|Ride"] = 129.94, ["Mega"] = 45.54, ["Mega|Ride"] = 49.77, ["Mega|Fly|Ride"] = 139.28}},
    ["rbxassetid://11119263014"] = {name = "Chickatrice", prices = {["default"] = 2.1, ["Fly"] = 49.64, ["Ride"] = 17.05, ["Fly|Ride"] = 49.88, ["Neon"] = 10.5, ["Neon|Ride"] = 32.83, ["Neon|Fly|Ride"] = 94.49, ["Mega"] = 185.29, ["Mega|Ride"] = 111.22, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://13104110160"] = {name = "Blue Ringed Octopus", prices = {["default"] = 47.43, ["Fly"] = 95.27, ["Ride"] = 70.88, ["Fly|Ride"] = 105, ["Neon"] = 203.23, ["Neon|Ride"] = 131.25, ["Mega"] = 417.38, ["Mega|Ride"] = 472.5, ["Mega|Fly|Ride"] = 583.35}},
    ["rbxassetid://16088265753"] = {name = "Flaming Fox", prices = {["default"] = 70.56, ["Fly"] = 119.61, ["Ride"] = 89.25, ["Fly|Ride"] = 282.61, ["Neon"] = 303.62, ["Neon|Fly"] = 444.55, ["Neon|Ride"] = 379.95, ["Neon|Fly|Ride"] = 516.45, ["Mega"] = 1690.28, ["Mega|Ride"] = 1365.03, ["Mega|Fly|Ride"] = 3106.47}},
    ["rbxassetid://84105347355723"] = {name = "Gibbon", prices = {["default"] = 2.1, ["Ride"] = 21.19, ["Fly|Ride"] = 105, ["Neon"] = 2.1, ["Neon|Ride"] = 36.01, ["Neon|Fly|Ride"] = 228.38, ["Mega"] = 27.57, ["Mega|Ride"] = 76.13, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://9543194411"] = {name = "Swordfish", prices = {["default"] = 2.1, ["Fly"] = 16.74, ["Ride"] = 15.73, ["Fly|Ride"] = 34, ["Neon"] = 2.63, ["Neon|Fly"] = 13.13, ["Neon|Ride"] = 17.82, ["Neon|Fly|Ride"] = 56.7, ["Mega"] = 36.07, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 197.99}},
    ["rbxassetid://11706157391"] = {name = "Steppe Lion", prices = {["default"] = 3.15, ["Ride"] = 57.18, ["Fly|Ride"] = 1312.5, ["Neon"] = 59.01, ["Neon|Ride"] = 423.49, ["Mega"] = 460.69, ["Mega|Ride"] = 417.37, ["Mega|Fly|Ride"] = 635.92}},
    ["rbxassetid://18119064023"] = {name = "Bald Eagle", prices = {["default"] = 385.38, ["Ride"] = 400.14, ["Fly|Ride"] = 431.82, ["Neon|Ride"] = 1129.64, ["Neon|Fly|Ride"] = 1058.7, ["Mega|Fly|Ride"] = 5081.7}},
    ["rbxassetid://6060991172"] = {name = "Lynx", prices = {["default"] = 18.38, ["Fly"] = 217.88, ["Ride"] = 32.83, ["Fly|Ride"] = 266.74, ["Neon"] = 118.13, ["Neon|Ride"] = 141.8, ["Neon|Fly|Ride"] = 223.13, ["Mega|Ride"] = 766.38, ["Mega|Fly|Ride"] = 788.58}},
    ["rbxassetid://10614198346"] = {name = "Pomeranian", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 7.77, ["Neon|Ride"] = 36.03, ["Mega"] = 74.68, ["Mega|Ride"] = 127.07, ["Mega|Fly|Ride"] = 206.07}},
    ["rbxassetid://13663102008"] = {name = "Angler Fish", prices = {["default"] = 2.1, ["Fly"] = 211.7, ["Ride"] = 38.12, ["Neon"] = 108.83, ["Mega"] = 283.81}},
    ["rbxassetid://5067925193"] = {name = "Toy Monkey", prices = {["default"] = 24.94, ["Ride"] = 39.38, ["Fly|Ride"] = 48.71, ["Neon"] = 282.61, ["Neon|Ride"] = 141.75, ["Neon|Fly|Ride"] = 206.07, ["Mega"] = 2540.86, ["Mega|Ride"] = 1835.77, ["Mega|Fly|Ride"] = 682.53}},
    ["rbxassetid://15698960105"] = {name = "Kookaburra", prices = {["default"] = 75.17, ["Fly"] = 106.94, ["Ride"] = 96.33, ["Fly|Ride"] = 117.15, ["Neon"] = 395.87, ["Neon|Ride"] = 469.87, ["Neon|Fly|Ride"] = 433.13, ["Mega"] = 3106.2, ["Mega|Fly|Ride"] = 2090.91}},
    ["rbxassetid://14266900917"] = {name = "Ring-tailed Lemur", prices = {["default"] = 291.38, ["Fly"] = 503.83, ["Ride"] = 336.6, ["Fly|Ride"] = 315, ["Neon"] = 1151.06, ["Neon|Ride"] = 1181.25, ["Neon|Fly|Ride"] = 1270.43, ["Mega"] = 4940.9, ["Mega|Fly|Ride"] = 3670.47}},
    ["rbxassetid://10467419131"] = {name = "Leopard Cat", prices = {["default"] = 11.79, ["Ride"] = 53.26, ["Fly|Ride"] = 78.35, ["Neon"] = 89.56, ["Neon|Ride"] = 98.43, ["Neon|Fly|Ride"] = 190.58, ["Mega"] = 379.32, ["Mega|Ride"] = 565.35, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://6498256485"] = {name = "Crab", prices = {["default"] = 2.1, ["Fly"] = 26.24, ["Ride"] = 15.73, ["Fly|Ride"] = 57.18, ["Neon"] = 10.6, ["Neon|Fly"] = 70.92, ["Neon|Ride"] = 26.24, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 93.18, ["Mega|Ride"] = 90.57, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://5721843587"] = {name = "Glyptodon", prices = {["default"] = 2.1, ["Fly"] = 29.91, ["Ride"] = 17.07, ["Fly|Ride"] = 62.97, ["Neon"] = 30.71, ["Neon|Ride"] = 39.9, ["Neon|Fly|Ride"] = 141.88, ["Mega"] = 221.9, ["Mega|Ride"] = 159.88, ["Mega|Fly|Ride"] = 280.49}},
    ["rbxassetid://13979141397"] = {name = "Giant Anteater", prices = {["default"] = 269.94, ["Ride"] = 364.88, ["Fly|Ride"] = 365.98, ["Neon"] = 1312.5, ["Neon|Ride"] = 1198.39, ["Neon|Fly|Ride"] = 1270.43, ["Mega|Fly|Ride"] = 5865.13}},
    ["rbxassetid://109730629255705"] = {name = "Ruddy Duck", prices = {["default"] = 2.1, ["Neon"] = 6.56, ["Neon|Fly|Ride"] = 118125, ["Mega"] = 35.44, ["Mega|Ride"] = 268.92}},
    ["rbxassetid://6498259006"] = {name = "Clownfish", prices = {["default"] = 2.1, ["Fly"] = 96.33, ["Ride"] = 16.21, ["Neon"] = 17.03, ["Neon|Ride"] = 36.16, ["Neon|Fly|Ride"] = 97.05, ["Mega"] = 152.44, ["Mega|Ride"] = 127.07, ["Mega|Fly|Ride"] = 239.44}},
    ["rbxassetid://11758569695"] = {name = "Amami Rabbit", prices = {["default"] = 14.26, ["Ride"] = 91.01, ["Fly|Ride"] = 211.7, ["Neon"] = 91.88, ["Neon|Ride"] = 156.61, ["Neon|Fly|Ride"] = 472.08, ["Mega"] = 441, ["Mega|Ride"] = 508.18, ["Mega|Fly|Ride"] = 550.53}},
    ["rbxassetid://11505509482"] = {name = "Ice Wolf", prices = {["default"] = 62.95, ["Fly"] = 70.92, ["Ride"] = 70.93, ["Fly|Ride"] = 77.44, ["Neon|Ride"] = 459.38, ["Neon|Fly|Ride"] = 378, ["Mega|Fly|Ride"] = 1473.7}},
    ["rbxassetid://9994480266"] = {name = "Royal Palace Spaniel", prices = {["default"] = 21, ["Fly"] = 42, ["Ride"] = 31.76, ["Fly|Ride"] = 54.12, ["Neon"] = 119.61, ["Neon|Ride"] = 99.75, ["Neon|Fly|Ride"] = 141.88, ["Mega"] = 706.15, ["Mega|Ride"] = 494.42, ["Mega|Fly|Ride"] = 647.93}},
    ["rbxassetid://100897154120273"] = {name = "Clumpty", prices = {["default"] = 2.1, ["Ride"] = 54.26, ["Neon"] = 2.1, ["Neon|Ride"] = 29.56, ["Mega"] = 14.43, ["Mega|Fly|Ride"] = 364.02}},
    ["rbxassetid://11108831285"] = {name = "Ocelot", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 20.12, ["Neon"] = 2.1, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 66.35, ["Mega"] = 15.74, ["Mega|Ride"] = 52.95, ["Mega|Fly|Ride"] = 116.81}},
    ["rbxassetid://99323773370664"] = {name = "Dire Wolf", prices = {["default"] = 3.94, ["Ride"] = 33.88, ["Fly|Ride"] = 118.01, ["Neon"] = 14.44, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 56.39, ["Neon|Fly|Ride"] = 156.19, ["Mega"] = 130.08, ["Mega|Fly"] = 303.73, ["Mega|Ride"] = 173.24, ["Mega|Fly|Ride"] = 216.57}},
    ["rbxassetid://17649307413"] = {name = "Mini Pig", prices = {["default"] = 1769.25, ["Fly"] = 1758.75, ["Ride"] = 1796.82, ["Fly|Ride"] = 1891.24, ["Neon"] = 6773.95, ["Neon|Ride"] = 5182.29, ["Neon|Fly|Ride"] = 4678.5, ["Mega|Fly|Ride"] = 12665.63}},
    ["rbxassetid://12720029753"] = {name = "Border Collie", prices = {["default"] = 577.49, ["Fly"] = 682.5, ["Ride"] = 607.41, ["Fly|Ride"] = 753.38, ["Neon"] = 1989.86, ["Neon|Fly|Ride"] = 1949.07, ["Mega"] = 13650.14, ["Mega|Fly|Ride"] = 9034.83}},
    ["rbxassetid://4440866760"] = {name = "Pig", prices = {["default"] = 347.82, ["Fly"] = 480.55, ["Ride"] = 377.31, ["Fly|Ride"] = 459.38, ["Neon"] = 881.64, ["Neon|Fly"] = 910.03, ["Neon|Ride"] = 748.13, ["Neon|Fly|Ride"] = 827.06, ["Mega|Fly|Ride"] = 2493.74}},
    ["rbxassetid://4506925854"] = {name = "Arctic Fox", prices = {["default"] = 282.72, ["Fly"] = 381.05, ["Ride"] = 341.25, ["Fly|Ride"] = 407.96, ["Neon"] = 907.45, ["Neon|Fly"] = 3032.74, ["Neon|Ride"] = 786.47, ["Neon|Fly|Ride"] = 826.88, ["Mega|Fly|Ride"] = 4233.7}},
    ["rbxassetid://11758575618"] = {name = "Black Moon Bear", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 15.43, ["Fly|Ride"] = 65.63, ["Neon"] = 3.71, ["Neon|Fly"] = 28.6, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 70.88, ["Mega"] = 52.45, ["Mega|Ride"] = 70.95, ["Mega|Fly|Ride"] = 131.29}},
    ["rbxassetid://15547272520"] = {name = "Christmas Pudding Pup", prices = {["default"] = 127.32, ["Fly"] = 211.7, ["Ride"] = 164.07, ["Fly|Ride"] = 283.5, ["Neon"] = 608.62, ["Neon|Ride"] = 590.62, ["Neon|Fly|Ride"] = 582.75, ["Mega"] = 3810.22, ["Mega|Ride"] = 7454.22, ["Mega|Fly|Ride"] = 1934.37}},
    ["rbxassetid://78519945248690"] = {name = "Zombie Chick", prices = {["default"] = 2.1, ["Fly"] = 183.75, ["Ride"] = 24.36, ["Neon"] = 3.91, ["Neon|Ride"] = 42, ["Mega"] = 91.07, ["Mega|Ride"] = 87.94, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://10357178561"] = {name = "Ibis", prices = {["default"] = 2.1, ["Fly"] = 11.69, ["Ride"] = 16.79, ["Fly|Ride"] = 21, ["Neon"] = 12.75, ["Neon|Ride"] = 37.07, ["Neon|Fly|Ride"] = 141.88, ["Mega"] = 156.71, ["Mega|Fly"] = 121.76, ["Mega|Ride"] = 124.88, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://96759122303055"] = {name = "Clubtail Dragonfly", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 76.22, ["Neon|Fly|Ride"] = 112.96, ["Mega"] = 23.07, ["Mega|Ride"] = 128.63}},
    ["rbxassetid://12778628897"] = {name = "Karate Gorilla", prices = {["default"] = 45.94, ["Fly|Ride"] = 209.89, ["Neon"] = 262.5, ["Neon|Ride"] = 211.76, ["Mega"] = 2117.38, ["Mega|Ride"] = 722.04, ["Mega|Fly|Ride"] = 972.57}},
    ["rbxassetid://13104121371"] = {name = "Poison Dart Frog", prices = {["default"] = 2.1, ["Fly"] = 21.08, ["Ride"] = 19.29, ["Neon"] = 26.25, ["Mega"] = 113.3, ["Mega|Ride"] = 211.76}},
    ["rbxassetid://71881209536633"] = {name = "Humbug", prices = {["default"] = 2.1, ["Ride"] = 17.95, ["Neon"] = 2.1, ["Neon|Fly"] = 40.23, ["Neon|Ride"] = 27.35, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 17.54, ["Mega|Ride"] = 49.77, ["Mega|Fly|Ride"] = 106.95}},
    ["rbxassetid://11109314958"] = {name = "Ghost Wolf", prices = {["default"] = 2.1, ["Fly"] = 32.82, ["Ride"] = 17.53, ["Fly|Ride"] = 45.67, ["Neon"] = 8.49, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 22.77, ["Neon|Fly|Ride"] = 84, ["Mega"] = 45.94, ["Mega|Fly"] = 193.39, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 163.06}},
    ["rbxassetid://16088267136"] = {name = "Wildfire Hawk", prices = {["default"] = 3.73, ["Fly"] = 28.6, ["Ride"] = 25.4, ["Fly|Ride"] = 68.25, ["Neon"] = 35.76, ["Neon|Ride"] = 46.31, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 196.88, ["Mega|Ride"] = 405.48, ["Mega|Fly|Ride"] = 1004.07}},
    ["rbxassetid://16898328648"] = {name = "Preppy Capuchin Monkey", prices = {["default"] = 11.82, ["Ride"] = 46.23, ["Neon"] = 110.92, ["Mega"] = 455.02, ["Mega|Ride"] = 550.53}},
    ["rbxassetid://15921713413"] = {name = "Thorny Devil", prices = {["default"] = 2.1, ["Ride"] = 23.12, ["Fly|Ride"] = 141.84, ["Neon"] = 141.75, ["Neon|Fly|Ride"] = 682.53, ["Mega|Ride"] = 458.07}},
    ["rbxassetid://16441364976"] = {name = "Gold Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 25.72, ["Ride"] = 20.08, ["Fly|Ride"] = 70.92, ["Neon"] = 2.1, ["Neon|Ride"] = 32.8, ["Neon|Fly|Ride"] = 131.24, ["Mega"] = 38.13, ["Mega|Fly"] = 84.72, ["Mega|Ride"] = 124.95, ["Mega|Fly|Ride"] = 195.67}},
    ["rbxassetid://8077189117"] = {name = "Puffin", prices = {["default"] = 96.47, ["Fly"] = 264.85, ["Ride"] = 169.36, ["Fly|Ride"] = 217.88, ["Neon"] = 1270.13, ["Neon|Ride"] = 706.15, ["Neon|Fly|Ride"] = 758.73, ["Mega"] = 4234.76, ["Mega|Ride"] = 2820.36, ["Mega|Fly|Ride"] = 2302.28}},
    ["rbxassetid://8663441120"] = {name = "Lunar Tiger", prices = {["default"] = 2.1, ["Fly"] = 15.84, ["Ride"] = 14.89, ["Fly|Ride"] = 32.8, ["Neon"] = 2.1, ["Neon|Fly"] = 36.01, ["Neon|Ride"] = 15.46, ["Neon|Fly|Ride"] = 58.8, ["Mega"] = 26.22, ["Mega|Fly"] = 141.88, ["Mega|Ride"] = 47.4, ["Mega|Fly|Ride"] = 118.13}},
    ["rbxassetid://17174216294"] = {name = "Skunk", prices = {["default"] = 3.94, ["Ride"] = 26.25, ["Neon"] = 68.29, ["Neon|Ride"] = 70.95, ["Mega"] = 260.77, ["Mega|Ride"] = 366.32, ["Mega|Fly|Ride"] = 1056.59}},
    ["rbxassetid://13981141292"] = {name = "Kiwi", prices = {["default"] = 27.24, ["Ride"] = 91.01, ["Neon"] = 225.18, ["Neon|Ride"] = 413.89, ["Mega"] = 965.54, ["Mega|Ride"] = 917.89, ["Mega|Fly|Ride"] = 682.5}},
    ["rbxassetid://3409443617"] = {name = "Meerkat", prices = {["default"] = 195.57, ["Ride"] = 243.43, ["Fly|Ride"] = 317.55, ["Neon"] = 932.49, ["Neon|Ride"] = 699.57, ["Neon|Fly|Ride"] = 932.72, ["Mega|Fly|Ride"] = 3716.01}},
    ["rbxassetid://99042906016947"] = {name = "Seafoam Butterfly", prices = {["default"] = 14.43, ["Neon"] = 68.25, ["Mega"] = 287.44, ["Mega|Ride"] = 341.25, ["Mega|Fly|Ride"] = 1265.14}},
    ["rbxassetid://15504847683"] = {name = "Gingerbread Hare", prices = {["default"] = 7.5, ["Fly"] = 47.25, ["Ride"] = 51.18, ["Fly|Ride"] = 240.28, ["Neon"] = 122.79, ["Neon|Ride"] = 423.49, ["Neon|Fly|Ride"] = 282.69, ["Mega"] = 659.58, ["Mega|Ride"] = 471.85, ["Mega|Fly|Ride"] = 431.82}},
    ["rbxassetid://15302316802"] = {name = "Peppermint Penguin", prices = {["default"] = 971.25, ["Fly"] = 1439.82, ["Ride"] = 1050, ["Fly|Ride"] = 1061.82, ["Neon|Ride"] = 3675, ["Neon|Fly|Ride"] = 3213, ["Mega|Fly|Ride"] = 8925}},
    ["rbxassetid://10318106124"] = {name = "Scarlet Butterfly", prices = {["default"] = 7.88, ["Fly"] = 21, ["Ride"] = 20.03, ["Fly|Ride"] = 68.25, ["Neon"] = 27.44, ["Neon|Fly"] = 61.42, ["Neon|Ride"] = 46.59, ["Neon|Fly|Ride"] = 105.84, ["Mega"] = 137.64, ["Mega|Ride"] = 182.01, ["Mega|Fly|Ride"] = 435.1}},
    ["rbxassetid://14145989411"] = {name = "Toy Poodle", prices = {["default"] = 2.1, ["Fly"] = 13971.25, ["Ride"] = 45.94, ["Neon"] = 50.05, ["Neon|Ride"] = 141.88, ["Mega"] = 199.14, ["Mega|Fly"] = 525, ["Mega|Ride"] = 259.37, ["Mega|Fly|Ride"] = 464.98}},
    ["rbxassetid://82833859118891"] = {name = "Snowy Mammoth", prices = {["default"] = 2.1, ["Ride"] = 23.3, ["Fly|Ride"] = 56.39, ["Neon"] = 12.6, ["Neon|Ride"] = 38.13, ["Neon|Fly|Ride"] = 211.76, ["Mega"] = 91.88, ["Mega|Ride"] = 119.06, ["Mega|Fly|Ride"] = 196.93}},
    ["rbxassetid://12917346501"] = {name = "Happy Duckling", prices = {["default"] = 12.73, ["Fly"] = 49.75, ["Ride"] = 31.49, ["Fly|Ride"] = 93.76, ["Neon"] = 61.84, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 69.57, ["Neon|Fly|Ride"] = 170.62, ["Mega"] = 455.02, ["Mega|Ride"] = 369.81, ["Mega|Fly|Ride"] = 419.12}},
    ["rbxassetid://7064993901"] = {name = "2021 Uplift Butterfly", prices = {["default"] = 2.1, ["Fly"] = 28.39, ["Ride"] = 16.94, ["Fly|Ride"] = 40.69, ["Neon"] = 17.07, ["Neon|Fly"] = 21.19, ["Neon|Ride"] = 44.48, ["Neon|Fly|Ride"] = 79.66, ["Mega"] = 220.22, ["Mega|Fly"] = 152.44, ["Mega|Ride"] = 116.96, ["Mega|Fly|Ride"] = 179.61}},
    ["rbxassetid://10926054144"] = {name = "Slug", prices = {["default"] = 2.1, ["Ride"] = 27.71, ["Neon"] = 7.88, ["Neon|Fly"] = 13125, ["Neon|Ride"] = 42, ["Mega"] = 93.19, ["Mega|Ride"] = 111.78, ["Mega|Fly|Ride"] = 288.94}},
    ["rbxassetid://11571113906"] = {name = "Glacier Moth", prices = {["default"] = 118.13, ["Ride"] = 183.38, ["Fly|Ride"] = 304.5, ["Neon"] = 846.76, ["Neon|Fly"] = 682.29, ["Neon|Ride"] = 910.03, ["Neon|Fly|Ride"] = 787.5, ["Mega|Fly|Ride"] = 3296.76}},
    ["rbxassetid://73641371341710"] = {name = "Ice Cube", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 17.05, ["Neon"] = 6.57, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 157.49, ["Mega"] = 64.31, ["Mega|Ride"] = 91.27, ["Mega|Fly|Ride"] = 156.45}},
    ["rbxassetid://13077767764"] = {name = "Eel", prices = {["default"] = 2.63, ["Fly"] = 42.36, ["Ride"] = 39.38, ["Neon"] = 21.19, ["Neon|Ride"] = 282.69, ["Mega"] = 101.62, ["Mega|Ride"] = 247.75}},
    ["rbxassetid://134995672989153"] = {name = "Hammerhead Shark", prices = {["default"] = 2.1, ["Neon"] = 13.13, ["Neon|Ride"] = 52.49, ["Mega"] = 99.75, ["Mega|Ride"] = 157.6, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://15555939727"] = {name = "Snow Monkey", prices = {["default"] = 102.38, ["Fly"] = 210, ["Ride"] = 148.32, ["Fly|Ride"] = 281.54, ["Neon"] = 456.79, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 804.62, ["Mega"] = 2117.38, ["Mega|Ride"] = 1660.78, ["Mega|Fly|Ride"] = 1509.38}},
    ["rbxassetid://11758575992"] = {name = "Water Rabbit", prices = {["default"] = 30.18, ["Ride"] = 49.75, ["Fly|Ride"] = 529.24, ["Neon"] = 136.49, ["Neon|Ride"] = 243.51, ["Neon|Fly|Ride"] = 367.5, ["Mega"] = 457.36, ["Mega|Ride"] = 570.84, ["Mega|Fly|Ride"] = 646.69}},
    ["rbxassetid://90987982535884"] = {name = "Great Pyrenees", prices = {["default"] = 18.38, ["Ride"] = 45.51, ["Fly|Ride"] = 211.7, ["Neon"] = 65.55, ["Neon|Ride"] = 120.69, ["Neon|Fly|Ride"] = 247.75, ["Mega"] = 423.49, ["Mega|Fly"] = 706.15, ["Mega|Ride"] = 308.44, ["Mega|Fly|Ride"] = 471.19}},
    ["rbxassetid://84560154336174"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 19.06, ["Neon"] = 3.94, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 21.19, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 26.25, ["Mega|Ride"] = 62.26, ["Mega|Fly|Ride"] = 272.62}},
    ["rbxassetid://4506847061"] = {name = "Reindeer", prices = {["default"] = 32.8, ["Fly"] = 57.75, ["Ride"] = 91.87, ["Fly|Ride"] = 121.72, ["Neon"] = 220.5, ["Neon|Fly"] = 250.42, ["Neon|Ride"] = 262.48, ["Neon|Fly|Ride"] = 282.64, ["Mega|Ride"] = 751.68, ["Mega|Fly|Ride"] = 784.88}},
    ["rbxassetid://98687388677942"] = {name = "Moonpine", prices = {["default"] = 2.1, ["Fly"] = 16.95, ["Ride"] = 21.19, ["Neon"] = 6.54, ["Neon|Fly|Ride"] = 588, ["Mega"] = 35.96, ["Mega|Ride"] = 131.29}},
    ["rbxassetid://11109032702"] = {name = "Green Amazon", prices = {["default"] = 15.73, ["Fly"] = 53.48, ["Ride"] = 18.38, ["Fly|Ride"] = 83.63, ["Neon"] = 84.68, ["Neon|Ride"] = 41.3, ["Neon|Fly|Ride"] = 89.25, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://3743730108"] = {name = "Black Panther", prices = {["default"] = 57.73, ["Ride"] = 61.44, ["Fly|Ride"] = 152.43, ["Neon"] = 286.85, ["Neon|Ride"] = 211.76, ["Neon|Fly|Ride"] = 472.22, ["Mega"] = 1588.05, ["Mega|Fly|Ride"] = 1538.25}},
    ["rbxassetid://3181727398"] = {name = "Chocolate Labrador", prices = {["default"] = 2.1, ["Fly"] = 37.06, ["Ride"] = 15.16, ["Fly|Ride"] = 54, ["Neon"] = 2.1, ["Neon|Fly"] = 22.91, ["Neon|Ride"] = 16.95, ["Neon|Fly|Ride"] = 57.28, ["Mega"] = 21.19, ["Mega|Fly"] = 99.53, ["Mega|Ride"] = 41.29, ["Mega|Fly|Ride"] = 91.81}},
    ["rbxassetid://134636987874448"] = {name = "Nebula Snake", prices = {["default"] = 2.1, ["Ride"] = 39.38, ["Fly|Ride"] = 495.43, ["Neon"] = 13.11, ["Neon|Ride"] = 57.19, ["Neon|Fly|Ride"] = 141.88, ["Mega"] = 209.99, ["Mega|Fly|Ride"] = 293.98}},
    ["rbxassetid://13104122150"] = {name = "Hippo", prices = {["default"] = 14.42, ["Ride"] = 61.67, ["Fly|Ride"] = 45.94, ["Neon"] = 118.13, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 282.69, ["Mega"] = 459.32, ["Mega|Ride"] = 609.81, ["Mega|Fly|Ride"] = 604.04}},
    ["rbxassetid://103821295208934"] = {name = "Black Rhino", prices = {["default"] = 2.1, ["Ride"] = 21, ["Fly|Ride"] = 211.7, ["Neon"] = 2.1, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 101.64, ["Mega"] = 15.42, ["Mega|Ride"] = 38.96, ["Mega|Fly|Ride"] = 282.69}},
    ["rbxassetid://14782580070"] = {name = "Undead Elk", prices = {["default"] = 2.1, ["Fly"] = 210, ["Ride"] = 19.69, ["Fly|Ride"] = 124.69, ["Neon"] = 59.29, ["Neon|Ride"] = 108.94, ["Neon|Fly|Ride"] = 420, ["Mega"] = 246.39, ["Mega|Fly"] = 787.5, ["Mega|Ride"] = 303.73, ["Mega|Fly|Ride"] = 433.12}},
    ["rbxassetid://8566683782"] = {name = "Giant Blue Scarab", prices = {["default"] = 12.52, ["Fly"] = 65.63, ["Ride"] = 22.31, ["Fly|Ride"] = 107.63, ["Neon|Ride"] = 303185.34, ["Neon|Fly|Ride"] = 288.75, ["Mega|Ride"] = 350.44, ["Mega|Fly|Ride"] = 802.6}},
    ["rbxassetid://14850232913"] = {name = "Cute-A-Cabra", prices = {["default"] = 2.1, ["Ride"] = 42.36, ["Fly|Ride"] = 45.51, ["Neon"] = 19.66, ["Neon|Ride"] = 77.44, ["Mega"] = 147.94, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 239.38}},
    ["rbxassetid://15508248825"] = {name = "Eggnog Dog", prices = {["default"] = 7.86, ["Fly"] = 2116.87, ["Ride"] = 62.93, ["Fly|Ride"] = 277.32, ["Neon"] = 57.75, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 282.6, ["Mega"] = 281.44, ["Mega|Ride"] = 450.85, ["Mega|Fly|Ride"] = 529.13}},
    ["rbxassetid://17822797244"] = {name = "Orange Betta Fish", prices = {["default"] = 2.1, ["Ride"] = 70.7, ["Fly|Ride"] = 141.84, ["Neon"] = 6.36, ["Neon|Ride"] = 36.75, ["Neon|Fly|Ride"] = 91.02, ["Mega"] = 67.29, ["Mega|Fly"] = 169.41, ["Mega|Ride"] = 139.77, ["Mega|Fly|Ride"] = 226.57}},
    ["rbxassetid://9922274393"] = {name = "Retired Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://103431939950304"] = {name = "Pink Dog", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 42.31, ["Neon|Fly|Ride"] = 282.69, ["Mega"] = 34.12, ["Mega|Ride"] = 168.37, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://15227882502"] = {name = "Christmas Future Egg", prices = {["default"] = 14.44}},
    ["rbxassetid://12597276740"] = {name = "Red Sand Dollar", prices = {["default"] = 57.19, ["Fly"] = 102.38, ["Ride"] = 97.37, ["Fly|Ride"] = 118.13, ["Neon"] = 222.29, ["Neon|Ride"] = 281.63, ["Neon|Fly|Ride"] = 531.24, ["Mega|Ride"] = 777.1, ["Mega|Fly|Ride"] = 765.58}},
    ["rbxassetid://136447612467002"] = {name = "Glyptodon Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 15.73, ["Mega|Ride"] = 116.82}},
    ["rbxassetid://101033810950061"] = {name = "Sea Slug", prices = {["default"] = 498.75, ["Fly"] = 751.5, ["Ride"] = 649.88, ["Fly|Ride"] = 735.61, ["Neon"] = 2370.88, ["Neon|Ride"] = 2953.75, ["Neon|Fly|Ride"] = 3106.2, ["Mega"] = 16938.97, ["Mega|Fly|Ride"] = 7863.93}},
    ["rbxassetid://14353536658"] = {name = "Birthday Butterfly 2023", prices = {["default"] = 12.75, ["Ride"] = 42.36, ["Fly|Ride"] = 78.35, ["Neon"] = 36.01, ["Neon|Ride"] = 55.07, ["Mega"] = 84.72, ["Mega|Ride"] = 141.88, ["Mega|Fly|Ride"] = 562.42}},
    ["rbxassetid://9938967851"] = {name = "Tan Chow-Chow", prices = {["default"] = 2.57, ["Fly"] = 89.12, ["Ride"] = 16.69, ["Fly|Ride"] = 52.94, ["Neon"] = 17.07, ["Neon|Ride"] = 28.61, ["Neon|Fly|Ride"] = 74.12, ["Mega"] = 91.88, ["Mega|Ride"] = 121.72, ["Mega|Fly|Ride"] = 226.64}},
    ["rbxassetid://14448124117"] = {name = "Chipmunk", prices = {["default"] = 15.75, ["Ride"] = 52.35, ["Fly|Ride"] = 106.32, ["Neon"] = 96.33, ["Neon|Ride"] = 121.72, ["Neon|Fly|Ride"] = 295.32, ["Mega"] = 436.2, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 452.81}},
    ["rbxassetid://13104108894"] = {name = "Lammergeier", prices = {["default"] = 2.1, ["Fly"] = 53.38, ["Ride"] = 28.95, ["Fly|Ride"] = 131.25, ["Neon"] = 141.84, ["Mega"] = 294, ["Mega|Fly|Ride"] = 986.24}},
    ["rbxassetid://14446659851"] = {name = "Raccoon", prices = {["default"] = 10.5, ["Fly"] = 28.6, ["Ride"] = 98.98, ["Fly|Ride"] = 177.19, ["Neon"] = 78.73, ["Neon|Fly"] = 28085.37, ["Neon|Ride"] = 182.12, ["Neon|Fly|Ride"] = 551.25, ["Mega"] = 381.94, ["Mega|Ride"] = 368.44, ["Mega|Fly|Ride"] = 467.81}},
    ["rbxassetid://84477079324217"] = {name = "Peachick", prices = {["default"] = 2.1, ["Fly"] = 105, ["Ride"] = 22.09, ["Neon"] = 23.3, ["Neon|Fly"] = 282.61, ["Neon|Ride"] = 38.59, ["Neon|Fly|Ride"] = 141.88, ["Mega"] = 215.25, ["Mega|Ride"] = 261.19, ["Mega|Fly|Ride"] = 303.73}},
    ["rbxassetid://9718162456"] = {name = "Donkey", prices = {["default"] = 2.1, ["Fly"] = 24.94, ["Ride"] = 19.05, ["Fly|Ride"] = 22.32, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 16.95, ["Neon|Fly|Ride"] = 62.99, ["Mega"] = 10.37, ["Mega|Fly"] = 66.41, ["Mega|Ride"] = 30.73, ["Mega|Fly|Ride"] = 113.77}},
    ["rbxassetid://93800993117604"] = {name = "Love Bird", prices = {["default"] = 7.85, ["Fly"] = 70.92, ["Ride"] = 25.04, ["Fly|Ride"] = 124.69, ["Neon"] = 45.91, ["Neon|Fly"] = 379.82, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 84.72, ["Mega"] = 208.69, ["Mega|Ride"] = 328.13, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://13665143675"] = {name = "Lion Cub", prices = {["default"] = 301.87, ["Ride"] = 315, ["Fly|Ride"] = 454.98, ["Neon"] = 1480.5, ["Neon|Ride"] = 1392.19, ["Neon|Fly|Ride"] = 1050, ["Mega|Ride"] = 5810.43, ["Mega|Fly|Ride"] = 3927.57}},
    ["rbxassetid://13883284001"] = {name = "Ice Cream Hermit Crab", prices = {["default"] = 98.44, ["Ride"] = 163.01, ["Fly|Ride"] = 295.32, ["Neon"] = 480.64, ["Neon|Ride"] = 394.73, ["Neon|Fly|Ride"] = 630.99, ["Mega"] = 2102.14, ["Mega|Ride"] = 2011.52, ["Mega|Fly|Ride"] = 1638.53}},
    ["rbxassetid://8938701212"] = {name = "Woodpecker", prices = {["default"] = 2.1, ["Fly"] = 39.82, ["Ride"] = 15.31, ["Fly|Ride"] = 39.37, ["Neon"] = 6.57, ["Neon|Ride"] = 28.61, ["Neon|Fly|Ride"] = 70.95, ["Mega"] = 84.72, ["Mega|Fly"] = 210.7, ["Mega|Ride"] = 141.88, ["Mega|Fly|Ride"] = 156.71}},
    ["rbxassetid://4800190034"] = {name = "Toucan", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 14.42, ["Fly|Ride"] = 41.28, ["Neon"] = 7.88, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 19.07, ["Neon|Fly|Ride"] = 61.04, ["Mega"] = 91.02, ["Mega|Ride"] = 90.56, ["Mega|Fly|Ride"] = 194.25}},
    ["rbxassetid://15886122789"] = {name = "Deathstalker Scorpion", prices = {["default"] = 2.1, ["Ride"] = 20.98, ["Fly|Ride"] = 98.44, ["Neon"] = 75.16, ["Mega"] = 141.88}},
    ["rbxassetid://12139402705"] = {name = "Sheeeeep", prices = {["default"] = 238.23, ["Ride"] = 282.19, ["Fly|Ride"] = 288.75, ["Neon"] = 1445.3, ["Neon|Ride"] = 1404.88, ["Neon|Fly|Ride"] = 1397.48, ["Mega|Fly|Ride"] = 3753.04}},
    ["rbxassetid://7126720389"] = {name = "Hydra", prices = {["default"] = 2.1, ["Fly"] = 22.14, ["Ride"] = 13.13, ["Fly|Ride"] = 32.82, ["Neon"] = 10.5, ["Neon|Fly"] = 59.07, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 75.17, ["Mega"] = 141.88, ["Mega|Ride"] = 143.01, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://17662289865"] = {name = "Punk Pony", prices = {["default"] = 3.77, ["Ride"] = 70.92, ["Fly|Ride"] = 211, ["Neon"] = 12.71, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 25.43, ["Neon|Fly|Ride"] = 455.02, ["Mega"] = 108.94, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 409.58}},
    ["rbxassetid://84009422958505"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 144.38, ["Ride"] = 91.87, ["Neon"] = 3.86, ["Neon|Ride"] = 70.95, ["Mega"] = 37.07, ["Mega|Ride"] = 262.5}},
    ["rbxassetid://9473352533"] = {name = "Space Whale", prices = {["default"] = 11.8, ["Fly"] = 45.51, ["Ride"] = 22.76, ["Fly|Ride"] = 54, ["Neon"] = 111.57, ["Neon|Fly"] = 42, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 341.25, ["Mega"] = 741.57, ["Mega|Ride"] = 409.53, ["Mega|Fly|Ride"] = 409.5}},
    ["rbxassetid://71528203783155"] = {name = "Pupcake", prices = {["default"] = 53.82, ["Ride"] = 88.2, ["Fly|Ride"] = 211.7, ["Neon"] = 175.93, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 367.5, ["Mega"] = 508.86, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 629.35}},
    ["rbxassetid://4440867010"] = {name = "Drake", prices = {["default"] = 31.47, ["Fly"] = 91.86, ["Ride"] = 51.19, ["Fly|Ride"] = 139.73, ["Neon"] = 91.87, ["Neon|Fly"] = 290.07, ["Neon|Ride"] = 139.77, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 565.35, ["Mega|Ride"] = 635.22, ["Mega|Fly|Ride"] = 719.25}},
    ["rbxassetid://9708962205"] = {name = "Parakeet", prices = {["default"] = 2.1, ["Fly"] = 17.04, ["Ride"] = 11.96, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 13.13, ["Neon|Ride"] = 15.9, ["Neon|Fly|Ride"] = 36.75, ["Mega"] = 14.36, ["Mega|Fly"] = 68.61, ["Mega|Ride"] = 34.13, ["Mega|Fly|Ride"] = 122.07}},
    ["rbxassetid://4883302468"] = {name = "Shrew", prices = {["default"] = 194.25, ["Fly"] = 226.52, ["Ride"] = 182.43, ["Fly|Ride"] = 218.05, ["Neon"] = 597.19, ["Neon|Ride"] = 728.44, ["Neon|Fly|Ride"] = 706.52, ["Mega|Fly|Ride"] = 3530.72}},
    ["rbxassetid://11507151679"] = {name = "Irish Elk", prices = {["default"] = 11.66, ["Fly"] = 210, ["Ride"] = 28.6, ["Fly|Ride"] = 59.07, ["Neon"] = 78.68, ["Neon|Ride"] = 99.53, ["Neon|Fly|Ride"] = 182.01, ["Mega|Ride"] = 402.31, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://17163957321"] = {name = "Blue Jay", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Fly|Ride"] = 59.07, ["Neon"] = 3.89, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 141.88, ["Mega"] = 53.82, ["Mega|Fly"] = 111.57, ["Mega|Ride"] = 117.53, ["Mega|Fly|Ride"] = 149.63}},
    ["rbxassetid://8705079225"] = {name = "Abyssinian Cat", prices = {["default"] = 2.1, ["Ride"] = 16.01, ["Neon"] = 2.1, ["Neon|Ride"] = 26.18, ["Neon|Fly|Ride"] = 63.54, ["Mega"] = 19.69, ["Mega|Fly"] = 119.65, ["Mega|Ride"] = 54.01, ["Mega|Fly|Ride"] = 106.36}},
    ["rbxassetid://17059483392"] = {name = "Velociraptor", prices = {["default"] = 2.1, ["Ride"] = 20.9, ["Fly|Ride"] = 84.69, ["Neon"] = 5.25, ["Neon|Ride"] = 42.37, ["Neon|Fly|Ride"] = 152.44, ["Mega"] = 170.63, ["Mega|Ride"] = 133.94, ["Mega|Fly|Ride"] = 160.12}},
    ["rbxassetid://16548686870"] = {name = "Hamster", prices = {["default"] = 9.85, ["Fly"] = 38.69, ["Ride"] = 18.22, ["Fly|Ride"] = 62.95, ["Neon"] = 47.41, ["Neon|Ride"] = 45.63, ["Neon|Fly|Ride"] = 124.69, ["Mega"] = 327.08, ["Mega|Ride"] = 295.32, ["Mega|Fly|Ride"] = 351.75}},
    ["rbxassetid://13883285383"] = {name = "Castle Hermit Crab", prices = {["default"] = 6.55, ["Ride"] = 21.19, ["Neon"] = 27.57, ["Neon|Ride"] = 84, ["Mega"] = 189.52, ["Mega|Ride"] = 213.03, ["Mega|Fly|Ride"] = 265.54}},
    ["rbxassetid://82240382561696"] = {name = "Cocoadile", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Neon|Ride"] = 145.69, ["Mega"] = 18.31, ["Mega|Fly"] = 102.38, ["Mega|Ride"] = 73.42, ["Mega|Fly|Ride"] = 193.75}},
    ["rbxassetid://74702714943302"] = {name = "Grave Owl", prices = {["default"] = 6.57, ["Ride"] = 20.49, ["Fly|Ride"] = 91.86, ["Neon"] = 22.32, ["Neon|Fly"] = 196.88, ["Neon|Ride"] = 49.87, ["Neon|Fly|Ride"] = 127.07, ["Mega"] = 106.32, ["Mega|Ride"] = 168, ["Mega|Fly|Ride"] = 439.37}},
    ["rbxassetid://97556530589327"] = {name = "Bison", prices = {["default"] = 2.1, ["Fly"] = 45.51, ["Ride"] = 210, ["Neon"] = 2.63, ["Neon|Ride"] = 31.48, ["Mega"] = 23.62, ["Mega|Ride"] = 70.79, ["Mega|Fly|Ride"] = 607.44}},
    ["rbxassetid://11694855214"] = {name = "Shetland Pony Dark Brown", prices = {["default"] = 2.1, ["Fly"] = 23.3, ["Ride"] = 18.38, ["Fly|Ride"] = 131.25, ["Neon"] = 5.25, ["Neon|Ride"] = 22.77, ["Neon|Fly|Ride"] = 60.3, ["Mega"] = 49.76, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 193.6}},
    ["rbxassetid://14398823196"] = {name = "Alpaca", prices = {["default"] = 1417.5, ["Ride"] = 1470, ["Fly|Ride"] = 1338.75, ["Neon|Ride"] = 7058.27, ["Neon|Fly|Ride"] = 5250, ["Mega|Fly|Ride"] = 16657.37}},
    ["rbxassetid://5721843716"] = {name = "Pterodactyl", prices = {["default"] = 2.1, ["Fly"] = 15.83, ["Ride"] = 15.89, ["Fly|Ride"] = 42, ["Neon"] = 5.25, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 41.3, ["Neon|Fly|Ride"] = 48.72, ["Mega"] = 141.88, ["Mega|Fly|Ride"] = 165.38}},
    ["rbxassetid://82057257613990"] = {name = "Unicorn Ducky", prices = {["default"] = 2.1, ["Ride"] = 52.5, ["Fly|Ride"] = 113.75, ["Neon"] = 6.56, ["Neon|Fly"] = 42.36, ["Neon|Fly|Ride"] = 84.72, ["Mega"] = 105, ["Mega|Ride"] = 127.31, ["Mega|Fly|Ride"] = 299.24}},
    ["rbxassetid://4708551366"] = {name = "Frog", prices = {["default"] = 6.57, ["Fly"] = 26.87, ["Ride"] = 21.39, ["Fly|Ride"] = 52.5, ["Neon"] = 52.5, ["Neon|Ride"] = 57.17, ["Neon|Fly|Ride"] = 99.75, ["Mega|Ride"] = 477.48, ["Mega|Fly|Ride"] = 412.13}},
    ["rbxassetid://4800189682"] = {name = "Starfish", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 15.75, ["Fly|Ride"] = 32.81, ["Neon"] = 3.94, ["Neon|Fly"] = 36.01, ["Neon|Ride"] = 23.3, ["Neon|Fly|Ride"] = 52.49, ["Mega"] = 57.28, ["Mega|Ride"] = 77.44, ["Mega|Fly|Ride"] = 142.11}},
    ["rbxassetid://16736753854"] = {name = "Candy Cane Snail", prices = {["default"] = 105, ["Ride"] = 105, ["Fly|Ride"] = 349.29, ["Neon"] = 416.75, ["Neon|Ride"] = 399, ["Mega"] = 1412.3, ["Mega|Ride"] = 1693.92, ["Mega|Fly|Ride"] = 1397.48}},
    ["rbxassetid://10393730410"] = {name = "Orca", prices = {["default"] = 2.1, ["Fly"] = 94.5, ["Ride"] = 18.22, ["Fly|Ride"] = 124.69, ["Neon"] = 5.25, ["Neon|Ride"] = 59.07, ["Mega"] = 67.26, ["Mega|Ride"] = 99.53, ["Mega|Fly|Ride"] = 354.38}},
    ["rbxassetid://111642509798043"] = {name = "Toxic Kaijunior", prices = {["default"] = 2.1, ["Fly"] = 72.7, ["Ride"] = 24.94, ["Fly|Ride"] = 114.58, ["Neon"] = 14.44, ["Neon|Ride"] = 42.37, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 76.13, ["Mega|Ride"] = 127.07, ["Mega|Fly|Ride"] = 423.49}},
    ["rbxassetid://14146181621"] = {name = "Tawny Frogmouth", prices = {["default"] = 2.1, ["Ride"] = 84.47, ["Fly|Ride"] = 65.63, ["Neon"] = 17.07, ["Neon|Fly"] = 61.42, ["Neon|Ride"] = 84.72, ["Neon|Fly|Ride"] = 63.54, ["Mega"] = 68.27, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 181.13}},
    ["rbxassetid://9474010501"] = {name = "Ribbon Seal", prices = {["default"] = 2.1, ["Ride"] = 14.44, ["Fly|Ride"] = 43.32, ["Neon"] = 2.1, ["Neon|Ride"] = 27.56, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 30.73, ["Mega|Fly"] = 407.24, ["Mega|Ride"] = 55.23, ["Mega|Fly|Ride"] = 154.88}},
    ["rbxassetid://6776872152"] = {name = "Red Squirrel", prices = {["default"] = 15.75, ["Fly"] = 42.34, ["Ride"] = 18.19, ["Fly|Ride"] = 33, ["Neon"] = 98.37, ["Neon|Fly"] = 141.84, ["Neon|Ride"] = 76.53, ["Neon|Fly|Ride"] = 93.19, ["Mega|Ride"] = 404.97, ["Mega|Fly|Ride"] = 404.91}},
    ["rbxassetid://84140820920420"] = {name = "Siamese Cat", prices = {["default"] = 1072.32, ["Ride"] = 1081.5, ["Fly|Ride"] = 1095.93, ["Neon"] = 2824.5, ["Neon|Ride"] = 2399.25, ["Neon|Fly|Ride"] = 3039.75, ["Mega"] = 10617.54, ["Mega|Ride"] = 7905.22, ["Mega|Fly|Ride"] = 6562.5}},
    ["rbxassetid://3181727773"] = {name = "Bunny", prices = {["default"] = 2.1, ["Ride"] = 14.3, ["Fly|Ride"] = 36.75, ["Neon"] = 2.63, ["Neon|Fly"] = 37.06, ["Neon|Ride"] = 16.95, ["Neon|Fly|Ride"] = 70.13, ["Mega"] = 47.25, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 113.3}},
    ["rbxassetid://17120012859"] = {name = "Praying Mantis", prices = {["default"] = 4.73, ["Fly"] = 141.84, ["Ride"] = 46.58, ["Neon"] = 57.18, ["Neon|Ride"] = 288.75, ["Neon|Fly|Ride"] = 423.49, ["Mega"] = 466.9, ["Mega|Ride"] = 357, ["Mega|Fly|Ride"] = 544.18}},
    ["rbxassetid://4440866528"] = {name = "Turkey", prices = {["default"] = 43.74, ["Fly"] = 65.63, ["Ride"] = 74.6, ["Fly|Ride"] = 137.44, ["Neon"] = 367.29, ["Neon|Fly"] = 565.22, ["Neon|Ride"] = 365.51, ["Neon|Fly|Ride"] = 279.85, ["Mega"] = 2882.46, ["Mega|Fly|Ride"] = 1575}},
    ["rbxassetid://9287841987"] = {name = "Black Springer Spaniel", prices = {["default"] = 49.3, ["Fly"] = 99.47, ["Ride"] = 63.03, ["Fly|Ride"] = 198.72, ["Neon"] = 188.77, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 563.24, ["Mega"] = 834.94, ["Mega|Ride"] = 846.97, ["Mega|Fly|Ride"] = 825.78}},
    ["rbxassetid://87613898139280"] = {name = "Ranger Beaver", prices = {["default"] = 10.5, ["Ride"] = 152.43, ["Fly|Ride"] = 68.77, ["Neon"] = 67.75, ["Neon|Ride"] = 75, ["Neon|Fly|Ride"] = 141.88, ["Mega"] = 287.98, ["Mega|Ride"] = 422.43, ["Mega|Fly|Ride"] = 367.45}},
    ["rbxassetid://88389663444803"] = {name = "Mirai Moth", prices = {["default"] = 39.37, ["Ride"] = 641.53, ["Neon"] = 99.48, ["Neon|Ride"] = 141.83, ["Neon|Fly|Ride"] = 423.49, ["Mega"] = 282.69, ["Mega|Ride"] = 312.66, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://128469688002747"] = {name = "Moonlight Moth", prices = {["default"] = 28.87, ["Neon"] = 262.5, ["Neon|Ride"] = 223.13, ["Neon|Fly|Ride"] = 171.77, ["Mega"] = 775.61, ["Mega|Ride"] = 769.69, ["Mega|Fly|Ride"] = 647.73}},
    ["rbxassetid://13936753561"] = {name = "Dylan", prices = {["default"] = 9.19}},
    ["rbxassetid://10606175827"] = {name = "Koi Carp", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 32.69, ["Neon|Ride"] = 84.72, ["Neon|Fly|Ride"] = 273.06, ["Mega"] = 152.1, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://84529929751558"] = {name = "Old King Coal", prices = {["default"] = 2.1, ["Ride"] = 25.41, ["Neon"] = 30.86, ["Mega"] = 169.41}},
    ["rbxassetid://11706110842"] = {name = "Snowball Pet", prices = {["default"] = 28.87, ["Fly"] = 68.25, ["Ride"] = 34.13, ["Fly|Ride"] = 78.75, ["Neon"] = 139.36, ["Neon|Ride"] = 141.88, ["Neon|Fly|Ride"] = 240.34, ["Mega|Ride"] = 522.38, ["Mega|Fly|Ride"] = 498.78}},
    ["rbxassetid://6404812664"] = {name = "Ladybug", prices = {["default"] = 3.82, ["Fly"] = 19.46, ["Ride"] = 15.75, ["Fly|Ride"] = 40.69, ["Neon"] = 13.53, ["Neon|Fly"] = 34.13, ["Neon|Ride"] = 30.85, ["Neon|Fly|Ride"] = 83.55, ["Mega"] = 367.5, ["Mega|Fly"] = 227.52, ["Mega|Ride"] = 169.58, ["Mega|Fly|Ride"] = 252.24}},
    ["rbxassetid://95046891836017"] = {name = "Clover Cow", prices = {["default"] = 3.91, ["Ride"] = 21.67, ["Fly|Ride"] = 61.37, ["Neon"] = 27.57, ["Neon|Fly"] = 127.02, ["Neon|Ride"] = 49.75, ["Neon|Fly|Ride"] = 141.88, ["Mega"] = 118.13, ["Mega|Ride"] = 148.65, ["Mega|Fly|Ride"] = 295.39}},
    ["rbxassetid://123759251940984"] = {name = "Oakee Knight", prices = {["default"] = 2.1, ["Neon"] = 3.94, ["Neon|Ride"] = 57.19, ["Mega"] = 32.81}},
    ["rbxassetid://9287842106"] = {name = "Brown Springer Spaniel", prices = {["default"] = 51.93, ["Ride"] = 63.18, ["Fly|Ride"] = 105.86, ["Neon"] = 148.86, ["Neon|Ride"] = 211.76, ["Neon|Fly|Ride"] = 275.63, ["Mega|Ride"] = 708.32, ["Mega|Fly|Ride"] = 711.17}},
    ["rbxassetid://83890934284839"] = {name = "Zeopod", prices = {["default"] = 2.1, ["Fly"] = 121.01, ["Ride"] = 18.9, ["Fly|Ride"] = 84.82, ["Neon"] = 12.52, ["Neon|Fly"] = 145.69, ["Neon|Ride"] = 19.07, ["Mega"] = 67.77, ["Mega|Fly|Ride"] = 607.44}},
    ["rbxassetid://107096792267421"] = {name = "General Sheepdog", prices = {["default"] = 6.57, ["Ride"] = 276.94, ["Neon"] = 49.75, ["Neon|Ride"] = 269.07, ["Neon|Fly|Ride"] = 316.57, ["Mega"] = 267.23, ["Mega|Ride"] = 519.83, ["Mega|Fly|Ride"] = 381.14}},
    ["rbxassetid://5721844511"] = {name = "Woolly Mammoth", prices = {["default"] = 2.1, ["Ride"] = 15.42, ["Fly|Ride"] = 58.23, ["Neon"] = 17.07, ["Neon|Fly"] = 25.41, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 52.95, ["Mega"] = 98.44, ["Mega|Ride"] = 127.07, ["Mega|Fly|Ride"] = 182.01}},
    ["rbxassetid://8143039445"] = {name = "Summer Walrus", prices = {["default"] = 2.1, ["Fly"] = 43.23, ["Ride"] = 23.63, ["Fly|Ride"] = 65.63, ["Neon"] = 32.82, ["Neon|Ride"] = 423.49, ["Neon|Fly|Ride"] = 227.52, ["Mega"] = 157.5, ["Mega|Ride"] = 728.02, ["Mega|Fly|Ride"] = 366.32}},
    ["rbxassetid://136696735147963"] = {name = "Chilling Spider", prices = {["default"] = 2.1, ["Ride"] = 42, ["Neon"] = 13.13, ["Neon|Ride"] = 75.81, ["Neon|Fly|Ride"] = 451.5, ["Mega"] = 119.17, ["Mega|Ride"] = 121.72}},
    ["rbxassetid://133768672320906"] = {name = "Catte", prices = {["default"] = 23.62, ["Ride"] = 39.38, ["Fly|Ride"] = 175.71, ["Neon"] = 152.39, ["Neon|Ride"] = 247.75, ["Mega"] = 534.81, ["Mega|Ride"] = 743.95, ["Mega|Fly|Ride"] = 735.6}},
    ["rbxassetid://12139319231"] = {name = "Feesh", prices = {["default"] = 17.14, ["Fly"] = 76.13, ["Ride"] = 105.86, ["Neon"] = 105.2, ["Neon|Ride"] = 141.88, ["Mega"] = 988.83, ["Mega|Ride"] = 472.5, ["Mega|Fly|Ride"] = 576.74}},
    ["rbxassetid://13685039170"] = {name = "Lobster", prices = {["default"] = 13.13, ["Ride"] = 30.85, ["Neon"] = 33.88, ["Neon|Ride"] = 210, ["Mega"] = 408.19, ["Mega|Ride"] = 1518.6, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://87668315398037"] = {name = "Mecha R4BBIT", prices = {["default"] = 22.3, ["Ride"] = 104.79, ["Fly|Ride"] = 129.68, ["Neon"] = 91.88, ["Neon|Ride"] = 846.97, ["Mega"] = 634.12, ["Mega|Ride"] = 846.97, ["Mega|Fly|Ride"] = 724.5}},
    ["rbxassetid://120262676323297"] = {name = "Kelp Hunter", prices = {["default"] = 3.77, ["Ride"] = 127.42, ["Neon"] = 10.5, ["Mega"] = 525, ["Mega|Ride"] = 335.58, ["Mega|Fly|Ride"] = 173.25}},
    ["rbxassetid://12403864254"] = {name = "Gorilla", prices = {["default"] = 2.1, ["Ride"] = 17.04, ["Fly|Ride"] = 42.36, ["Neon"] = 4.82, ["Neon|Ride"] = 31.47, ["Neon|Fly|Ride"] = 111.48, ["Mega"] = 40.68, ["Mega|Fly|Ride"] = 141.75}},
    ["rbxassetid://124908510040897"] = {name = "Mistletroll", prices = {["default"] = 2.1, ["Fly"] = 46.2, ["Ride"] = 27.57, ["Fly|Ride"] = 85.32, ["Neon"] = 6.55, ["Neon|Ride"] = 37.05, ["Neon|Fly|Ride"] = 303.73, ["Mega"] = 91.87, ["Mega|Ride"] = 96.35, ["Mega|Fly|Ride"] = 202.12}},
    ["rbxassetid://11189235896"] = {name = "Persian Cat", prices = {["default"] = 2.1, ["Fly"] = 19.06, ["Ride"] = 21.19, ["Fly|Ride"] = 45.94, ["Neon"] = 3.89, ["Neon|Ride"] = 25.04, ["Neon|Fly|Ride"] = 70.95, ["Mega"] = 36.72, ["Mega|Ride"] = 68.25, ["Mega|Fly|Ride"] = 136.47}},
    ["rbxassetid://14457148635"] = {name = "Magma Snail", prices = {["default"] = 2.1, ["Ride"] = 27.96, ["Fly|Ride"] = 118.13, ["Neon"] = 11.82, ["Neon|Ride"] = 43.31, ["Neon|Fly|Ride"] = 263.63, ["Mega"] = 242.82, ["Mega|Ride"] = 150.94, ["Mega|Fly|Ride"] = 295.51}},
    ["rbxassetid://11694853423"] = {name = "Shetland Pony White", prices = {["default"] = 2.1, ["Ride"] = 28.6, ["Fly|Ride"] = 57.75, ["Neon"] = 36.75, ["Neon|Fly"] = 84.69, ["Neon|Fly|Ride"] = 141.88, ["Mega"] = 455.02, ["Mega|Ride"] = 282.24, ["Mega|Fly|Ride"] = 932.72}},
    ["rbxassetid://4621220568"] = {name = "Rat", prices = {["default"] = 2.1, ["Ride"] = 18.36, ["Fly|Ride"] = 68.25, ["Neon"] = 24.94, ["Neon|Fly"] = 52.42, ["Neon|Ride"] = 43.53, ["Neon|Fly|Ride"] = 85.32, ["Mega|Fly"] = 325.03, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 295.76}},
    ["rbxassetid://8938702150"] = {name = "Pine Marten", prices = {["default"] = 2.1, ["Fly"] = 33.71, ["Ride"] = 19.65, ["Fly|Ride"] = 60.35, ["Neon"] = 18.38, ["Neon|Ride"] = 31.78, ["Neon|Fly|Ride"] = 159.27, ["Mega"] = 131.25, ["Mega|Ride"] = 184.23, ["Mega|Fly|Ride"] = 416.34}},
    ["rbxassetid://120359009390464"] = {name = "Turtle Doves", prices = {["default"] = 2.1, ["Ride"] = 55.84, ["Neon"] = 15.75, ["Neon|Fly"] = 141.84, ["Neon|Ride"] = 70.88, ["Neon|Fly|Ride"] = 191.42, ["Mega"] = 95.82, ["Mega|Fly"] = 336.68, ["Mega|Ride"] = 124.93, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://71032455578324"] = {name = "Chihuahua", prices = {["default"] = 5.71, ["Ride"] = 78.75, ["Fly|Ride"] = 525, ["Neon"] = 64.31, ["Neon|Fly"] = 70.92, ["Neon|Ride"] = 121.72, ["Neon|Fly|Ride"] = 223.13, ["Mega"] = 262.5, ["Mega|Fly"] = 423.49, ["Mega|Ride"] = 452.82, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://11505487641"] = {name = "Ram", prices = {["default"] = 49.87, ["Fly"] = 105.86, ["Ride"] = 99.75, ["Fly|Ride"] = 131.25, ["Neon"] = 223.13, ["Neon|Ride"] = 220.5, ["Neon|Fly|Ride"] = 303.73, ["Mega"] = 2540.86, ["Mega|Ride"] = 905.63, ["Mega|Fly|Ride"] = 878.06}},
    ["rbxassetid://117821626163847"] = {name = "Chanekeh", prices = {["default"] = 2.1, ["Ride"] = 32.82, ["Fly|Ride"] = 105.86, ["Neon"] = 2.1, ["Neon|Ride"] = 31.5, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 21, ["Mega|Fly"] = 80.48, ["Mega|Ride"] = 45.4, ["Mega|Fly|Ride"] = 139.13}},
    ["rbxassetid://14266737982"] = {name = "Cassowary", prices = {["default"] = 17.32, ["Neon"] = 70.46, ["Mega"] = 640.5, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://13693650831"] = {name = "Leopard Shark", prices = {["default"] = 52.17, ["Ride"] = 93.19, ["Fly|Ride"] = 281.86, ["Neon"] = 178.5, ["Neon|Fly"] = 1479.19, ["Neon|Ride"] = 227.52, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 1187.86, ["Mega|Ride"] = 952.6, ["Mega|Fly|Ride"] = 1077.76}},
    ["rbxassetid://100909868233186"] = {name = "Kappakid", prices = {["default"] = 3.68, ["Fly"] = 190.32, ["Ride"] = 27.48, ["Fly|Ride"] = 141.84, ["Neon"] = 73.85, ["Neon|Ride"] = 67.24, ["Neon|Fly|Ride"] = 315.51, ["Mega"] = 175.2, ["Mega|Ride"] = 241.4, ["Mega|Fly|Ride"] = 245.63}},
    ["rbxassetid://127061844219486"] = {name = "Patchy Bear", prices = {["default"] = 2.1, ["Fly"] = 20.12, ["Ride"] = 16.95, ["Neon"] = 3.66, ["Neon|Ride"] = 24.34, ["Neon|Fly|Ride"] = 141.88, ["Mega"] = 20.98, ["Mega|Ride"] = 57.19, ["Mega|Fly|Ride"] = 104.99}},
    ["rbxassetid://6998402749"] = {name = "Merhorse", prices = {["default"] = 2.1, ["Fly"] = 14.44, ["Ride"] = 19.06, ["Fly|Ride"] = 42.36, ["Neon"] = 11.39, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 73.5, ["Mega"] = 189, ["Mega|Fly"] = 188.47, ["Mega|Ride"] = 127.07, ["Mega|Fly|Ride"] = 183.74}},
    ["rbxassetid://3181727196"] = {name = "Beaver", prices = {["default"] = 2.1, ["Fly"] = 20.57, ["Ride"] = 13.13, ["Fly|Ride"] = 22.32, ["Neon"] = 2.1, ["Neon|Fly"] = 90.99, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 49.14, ["Mega"] = 24.36, ["Mega|Ride"] = 36.75}},
    ["rbxassetid://10377935981"] = {name = "Badger", prices = {["default"] = 2.1, ["Fly"] = 64.32, ["Ride"] = 15.75, ["Fly|Ride"] = 91.32, ["Neon"] = 2.63, ["Neon|Ride"] = 18.22, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 36.75, ["Mega|Fly"] = 168, ["Mega|Ride"] = 44.48, ["Mega|Fly|Ride"] = 135.19}},
    ["rbxassetid://118143096743818"] = {name = "Granny Wolf", prices = {["default"] = 2.1, ["Ride"] = 42.36, ["Neon"] = 2.1, ["Neon|Ride"] = 148.41, ["Mega"] = 18.38, ["Mega|Fly|Ride"] = 169.99}},
    ["rbxassetid://18819382634"] = {name = "Singularity Beetle", prices = {["default"] = 5.16, ["Ride"] = 157.5, ["Neon"] = 26.25, ["Neon|Ride"] = 23.3, ["Neon|Fly|Ride"] = 635.22, ["Mega"] = 153.57, ["Mega|Fly|Ride"] = 823.6}},
    ["rbxassetid://13664716167"] = {name = "Ostrich", prices = {["default"] = 9.14, ["Fly"] = 39.38, ["Ride"] = 69.87, ["Fly|Ride"] = 211.7, ["Neon"] = 68.43, ["Neon|Ride"] = 70.88, ["Neon|Fly|Ride"] = 288.74, ["Mega"] = 346.5, ["Mega|Ride"] = 358.92, ["Mega|Fly|Ride"] = 706.15}},
    ["rbxassetid://3710822879"] = {name = "Penguin", prices = {["default"] = 10.6, ["Fly"] = 19.63, ["Ride"] = 18.32, ["Fly|Ride"] = 48.7, ["Neon"] = 42, ["Neon|Fly"] = 105.86, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 103.69, ["Mega"] = 534.64, ["Mega|Ride"] = 455.02, ["Mega|Fly|Ride"] = 326.09}},
    ["rbxassetid://12778628745"] = {name = "Chef Gorilla", prices = {["default"] = 61.67, ["Ride"] = 159.95, ["Fly|Ride"] = 282.61, ["Neon"] = 454.86, ["Neon|Ride"] = 515.6, ["Mega"] = 1909.69, ["Mega|Ride"] = 2011.52, ["Mega|Fly|Ride"] = 1736.26}},
    ["rbxassetid://138841259551372"] = {name = "Vermilion Butterfly", prices = {["Ride"] = 131.25, ["Fly|Ride"] = 149.01, ["Neon"] = 393.75, ["Neon|Ride"] = 152.44, ["Mega"] = 456.1, ["Mega|Fly"] = 650.04, ["Mega|Ride"] = 564.38}},
    ["rbxassetid://3181727125"] = {name = "Snow Puma", prices = {["default"] = 2.1, ["Fly"] = 16.72, ["Ride"] = 14.44, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 20.99, ["Neon|Ride"] = 16.89, ["Neon|Fly|Ride"] = 53.82, ["Mega"] = 21.19, ["Mega|Ride"] = 94.5, ["Mega|Fly|Ride"] = 515.17}},
    ["rbxassetid://3181728160"] = {name = "Shiba Inu", prices = {["default"] = 2.1, ["Fly"] = 21.19, ["Ride"] = 14.38, ["Fly|Ride"] = 34.13, ["Neon"] = 2.1, ["Neon|Fly"] = 24.36, ["Neon|Ride"] = 17.05, ["Neon|Fly|Ride"] = 42.24, ["Mega"] = 31.78, ["Mega|Fly"] = 141.88, ["Mega|Ride"] = 39.37, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://3261465893"] = {name = "Blue Dog", prices = {["default"] = 393.74, ["Fly"] = 607.56, ["Ride"] = 447.57, ["Fly|Ride"] = 585.87, ["Neon|Fly|Ride"] = 2351.25, ["Mega|Fly|Ride"] = 6917.47}},
    ["rbxassetid://15504846154"] = {name = "Eggnog Hare", prices = {["default"] = 3.94, ["Ride"] = 28.6, ["Fly|Ride"] = 262.5, ["Neon"] = 30.19, ["Neon|Ride"] = 105, ["Mega"] = 269.98, ["Mega|Ride"] = 379.95, ["Mega|Fly|Ride"] = 1270.43}},
    ["rbxassetid://4708551244"] = {name = "Dingo", prices = {["default"] = 2.1, ["Ride"] = 12.99, ["Fly|Ride"] = 26.24, ["Neon"] = 3.94, ["Neon|Fly"] = 127.02, ["Neon|Ride"] = 15.59, ["Neon|Fly|Ride"] = 57.19, ["Mega"] = 40.3, ["Mega|Fly"] = 127.07, ["Mega|Ride"] = 74.82, ["Mega|Fly|Ride"] = 99.31}},
    ["rbxassetid://140434791311540"] = {name = "French Bulldog", prices = {["default"] = 70.88, ["Ride"] = 113.53, ["Fly|Ride"] = 317.55, ["Neon"] = 225.75, ["Neon|Ride"] = 339.29, ["Neon|Fly|Ride"] = 844.85, ["Mega"] = 824.35, ["Mega|Ride"] = 849.61, ["Mega|Fly|Ride"] = 1033.57}},
    ["rbxassetid://5067924710"] = {name = "Monkey", prices = {["default"] = 2.1, ["Fly"] = 16.95, ["Ride"] = 15.75, ["Fly|Ride"] = 44.56, ["Neon"] = 10.5, ["Neon|Fly"] = 70.86, ["Neon|Ride"] = 27.54, ["Neon|Fly|Ride"] = 91.87, ["Mega"] = 103.69, ["Mega|Ride"] = 149.19, ["Mega|Fly|Ride"] = 193.2}},
    ["rbxassetid://73677246948616"] = {name = "Black Tiger", prices = {["default"] = 2.1, ["Ride"] = 21.62, ["Fly|Ride"] = 153.57, ["Neon"] = 2.1, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 154.75, ["Mega"] = 16.94, ["Mega|Fly"] = 85.32, ["Mega|Ride"] = 53.82, ["Mega|Fly|Ride"] = 144.24}},
    ["rbxassetid://17662893972"] = {name = "Pretty Pony", prices = {["default"] = 50.67, ["Ride"] = 61.69, ["Fly|Ride"] = 423.39, ["Neon"] = 152.39, ["Neon|Ride"] = 258.23, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 828.97, ["Mega|Ride"] = 627.38, ["Mega|Fly|Ride"] = 656.24}},
    ["rbxassetid://16722908853"] = {name = "Dotted Eggy", prices = {["default"] = 2.1, ["Ride"] = 48.7, ["Neon"] = 3.93, ["Neon|Ride"] = 141.88, ["Mega"] = 48.38, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://3409443896"] = {name = "Wild Boar", prices = {["default"] = 26.25, ["Fly"] = 105.86, ["Ride"] = 65.63, ["Fly|Ride"] = 139.93, ["Neon"] = 355.62, ["Neon|Ride"] = 563.24}},
    ["rbxassetid://12432807176"] = {name = "Possum", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 52.95, ["Neon"] = 29.3, ["Neon|Ride"] = 70.88, ["Mega"] = 192.11, ["Mega|Ride"] = 182.26, ["Mega|Fly|Ride"] = 363.14}},
    ["rbxassetid://94550121082603"] = {name = "Lionfish", prices = {["default"] = 2.24, ["Ride"] = 19.69, ["Fly|Ride"] = 42.36, ["Neon"] = 10.48, ["Neon|Ride"] = 121.96, ["Neon|Fly|Ride"] = 406.88, ["Mega"] = 98.44, ["Mega|Ride"] = 210, ["Mega|Fly|Ride"] = 562.59}},
    ["rbxassetid://15096097714"] = {name = "Evil Rock", prices = {["default"] = 25.71, ["Ride"] = 154.88, ["Fly|Ride"] = 317.55, ["Neon"] = 86.63, ["Mega|Ride"] = 2521.32}},
    ["rbxassetid://117664495619345"] = {name = "Fire Foal", prices = {["default"] = 2.1, ["Ride"] = 28.6, ["Fly|Ride"] = 141.84, ["Neon"] = 2.1, ["Neon|Ride"] = 30.73, ["Neon|Fly|Ride"] = 97.13, ["Mega"] = 32.8, ["Mega|Ride"] = 69.86, ["Mega|Fly|Ride"] = 220.64}},
    ["rbxassetid://8938701683"] = {name = "Red Cardinal", prices = {["default"] = 2.1, ["Fly"] = 19.05, ["Ride"] = 21.19, ["Fly|Ride"] = 76.22, ["Neon"] = 11.82, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 423.49, ["Mega"] = 300.32, ["Mega|Fly|Ride"] = 201.16}},
    ["rbxassetid://12489700965"] = {name = "Tarsier", prices = {["default"] = 9.11, ["Fly"] = 63.52, ["Ride"] = 25.57, ["Fly|Ride"] = 121.72, ["Neon"] = 32.82, ["Neon|Ride"] = 65.62, ["Neon|Fly|Ride"] = 282.69, ["Mega"] = 280.02, ["Mega|Ride"] = 366.32, ["Mega|Fly|Ride"] = 282.69}},
    ["rbxassetid://11765322595"] = {name = "Gingerbread Reindeer", prices = {["default"] = 5.25, ["Fly"] = 106.02, ["Ride"] = 18.22, ["Fly|Ride"] = 61.44, ["Neon"] = 38.85, ["Neon|Fly"] = 86.63, ["Neon|Ride"] = 74.82, ["Neon|Fly|Ride"] = 85.32, ["Mega"] = 280.05, ["Mega|Ride"] = 307.02, ["Mega|Fly|Ride"] = 309.75}},
    ["rbxassetid://16382424275"] = {name = "Nautilus", prices = {["default"] = 32.74, ["Fly"] = 45.94, ["Ride"] = 36.03, ["Fly|Ride"] = 39.38, ["Neon"] = 74.13, ["Neon|Ride"] = 76.22, ["Neon|Fly|Ride"] = 100.59, ["Mega"] = 565.35, ["Mega|Ride"] = 422.43, ["Mega|Fly|Ride"] = 408.42}},
    ["rbxassetid://93997399823425"] = {name = "Chocolate Dutch Guinea Pig", prices = {["default"] = 51.19, ["Ride"] = 91.86, ["Fly|Ride"] = 196.87, ["Neon"] = 236.25, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 371.62, ["Mega|Ride"] = 1249.76, ["Mega|Fly|Ride"] = 1115.63}},
    ["rbxassetid://75866760046580"] = {name = "Skelebat", prices = {["default"] = 2.63, ["Ride"] = 41.29, ["Fly|Ride"] = 72.19, ["Neon"] = 10.6, ["Neon|Ride"] = 61.45, ["Neon|Fly|Ride"] = 317.62, ["Mega"] = 77.32, ["Mega|Ride"] = 154.88, ["Mega|Fly|Ride"] = 272.35}},
    ["rbxassetid://111661922676557"] = {name = "Momma Moose", prices = {["default"] = 5.2, ["Ride"] = 42.36, ["Fly|Ride"] = 65.62, ["Neon"] = 20.12, ["Neon|Ride"] = 70.95, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 122.21, ["Mega|Fly"] = 282.69, ["Mega|Ride"] = 303.73, ["Mega|Fly|Ride"] = 279.74}},
    ["rbxassetid://17059860310"] = {name = "Elasmosaurus", prices = {["default"] = 7.76, ["Fly"] = 71.32, ["Ride"] = 40.69, ["Fly|Ride"] = 1411.95, ["Neon"] = 48.7, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 633.66, ["Mega|Fly|Ride"] = 477.48}},
    ["rbxassetid://10306934599"] = {name = "Camel", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 15.27, ["Fly|Ride"] = 99.5, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 12.99, ["Neon|Fly|Ride"] = 41.22, ["Mega"] = 6.57, ["Mega|Fly"] = 65.63, ["Mega|Ride"] = 44.38, ["Mega|Fly|Ride"] = 76.42}},
    ["rbxassetid://13104107016"] = {name = "Puffer Fish", prices = {["default"] = 72.19, ["Ride"] = 198.58, ["Fly|Ride"] = 197.86, ["Neon"] = 233.92, ["Neon|Fly"] = 2399.46, ["Neon|Ride"] = 303.73, ["Neon|Fly|Ride"] = 480.65, ["Mega"] = 1129.64, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 845.63}},
    ["rbxassetid://17183022910"] = {name = "Mole", prices = {["default"] = 2.1, ["Fly|Ride"] = 108.94, ["Neon"] = 4.5, ["Neon|Ride"] = 50.84, ["Mega"] = 32.82, ["Mega|Ride"] = 139.77, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://5721844051"] = {name = "Stegosaurus", prices = {["default"] = 2.1, ["Fly"] = 30.19, ["Ride"] = 15.88, ["Fly|Ride"] = 132.3, ["Neon"] = 14.26, ["Neon|Ride"] = 36.31, ["Neon|Fly|Ride"] = 123.59, ["Mega"] = 157.5, ["Mega|Ride"] = 418.52, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://114921997566126"] = {name = "S'mores Raccoon", prices = {["default"] = 72.06, ["Ride"] = 152.43, ["Fly|Ride"] = 212.71, ["Neon"] = 242.82, ["Neon|Ride"] = 234.94, ["Neon|Fly|Ride"] = 315, ["Mega"] = 1107.4, ["Mega|Ride"] = 1214.33, ["Mega|Fly|Ride"] = 1018.77}},
    ["rbxassetid://93038040448121"] = {name = "Nurse Shark", prices = {["default"] = 2.1, ["Ride"] = 25.4, ["Fly|Ride"] = 84.69, ["Neon"] = 6.02, ["Neon|Ride"] = 55.44, ["Mega"] = 51.19, ["Mega|Ride"] = 152.44, ["Mega|Fly|Ride"] = 312.33}},
    ["rbxassetid://13936750528"] = {name = "River", prices = {["default"] = 6.15}},
    ["rbxassetid://103142927308458"] = {name = "Black-Footed Ferret", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 32.82, ["Fly|Ride"] = 262.47, ["Neon"] = 3.77, ["Neon|Fly|Ride"] = 321.55, ["Mega"] = 52.5, ["Mega|Ride"] = 99.53, ["Mega|Fly|Ride"] = 263.62}},
    ["rbxassetid://3199974219"] = {name = "Pet Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13803784751"] = {name = "Happy Clam", prices = {["default"] = 131.24, ["Ride"] = 197.94, ["Fly|Ride"] = 454.98, ["Neon"] = 444.71, ["Neon|Ride"] = 553.76, ["Neon|Fly|Ride"] = 723.19, ["Mega"] = 2379.95, ["Mega|Fly|Ride"] = 2190.39}},
    ["rbxassetid://13665210525"] = {name = "Warthog", prices = {["default"] = 3.84, ["Ride"] = 196.88, ["Neon"] = 31.77, ["Neon|Ride"] = 141.46, ["Mega"] = 131.25, ["Mega|Ride"] = 176.81, ["Mega|Fly|Ride"] = 379.95}},
    ["rbxassetid://18515939072"] = {name = "Black Marlin", prices = {["default"] = 2.1, ["Fly"] = 70.92, ["Ride"] = 19.69, ["Neon"] = 5.16, ["Neon|Ride"] = 27.45, ["Neon|Fly|Ride"] = 282.69, ["Mega"] = 45.42, ["Mega|Ride"] = 99.8, ["Mega|Fly|Ride"] = 190.58}},
    ["rbxassetid://16075008092"] = {name = "Fanghorn Tortoise", prices = {["default"] = 3.89, ["Ride"] = 24.44, ["Neon"] = 33.21, ["Neon|Ride"] = 96.35, ["Neon|Fly|Ride"] = 121.72, ["Mega"] = 318.52, ["Mega|Ride"] = 635.22, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://8566684181"] = {name = "Giant Black Scarab", prices = {["default"] = 7.55, ["Fly"] = 103.47, ["Ride"] = 20.52, ["Neon"] = 92.09, ["Neon|Ride"] = 99.53, ["Neon|Fly|Ride"] = 127.07, ["Mega"] = 389.17, ["Mega|Ride"] = 329.44, ["Mega|Fly|Ride"] = 325.49}},
    ["rbxassetid://118691035196137"] = {name = "Shiver Wolf", prices = {["default"] = 22.29, ["Ride"] = 43.32, ["Fly|Ride"] = 282.61, ["Neon"] = 118.13, ["Neon|Ride"] = 169.32, ["Neon|Fly|Ride"] = 283.5, ["Mega"] = 388.5, ["Mega|Ride"] = 441, ["Mega|Fly|Ride"] = 489.14}},
    ["rbxassetid://3743735223"] = {name = "Brown Bear", prices = {["default"] = 105, ["Fly"] = 341.25, ["Ride"] = 196.87, ["Fly|Ride"] = 259.88, ["Neon"] = 652.47, ["Neon|Fly"] = 1062.09, ["Neon|Ride"] = 641.58, ["Neon|Fly|Ride"] = 446.25, ["Mega|Fly|Ride"] = 1968.75}},
    ["rbxassetid://3934251801"] = {name = "Sloth", prices = {["default"] = 5.25, ["Fly"] = 17.05, ["Ride"] = 16.05, ["Fly|Ride"] = 31.5, ["Neon"] = 28.86, ["Neon|Fly"] = 98.44, ["Neon|Ride"] = 36.05, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 706.15, ["Mega|Ride"] = 299.62, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://12139338880"] = {name = "Frogspawn", prices = {["default"] = 3.91, ["Ride"] = 24.93, ["Fly|Ride"] = 141.74, ["Neon"] = 21.19, ["Neon|Ride"] = 41.52, ["Neon|Fly|Ride"] = 211.76, ["Mega"] = 103.69, ["Mega|Fly|Ride"] = 353.38}},
    ["rbxassetid://8070926551"] = {name = "Snow Leopard", prices = {["default"] = 3.93, ["Fly"] = 227.5, ["Ride"] = 121.72, ["Neon"] = 78.75, ["Neon|Ride"] = 51.05, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 360.15, ["Mega|Ride"] = 509.25, ["Mega|Fly|Ride"] = 758.03}},
    ["rbxassetid://76712147705770"] = {name = "Tuxedo Cat", prices = {["default"] = 39.04, ["Ride"] = 52.49, ["Fly|Ride"] = 118.13, ["Neon"] = 194.54, ["Neon|Fly"] = 423.39, ["Neon|Ride"] = 178.5, ["Neon|Fly|Ride"] = 343.03, ["Mega"] = 756.69, ["Mega|Ride"] = 861.79, ["Mega|Fly|Ride"] = 825.57}},
    ["rbxassetid://15685468962"] = {name = "Tasmanian Devil", prices = {["default"] = 17.07, ["Neon"] = 117.06, ["Neon|Ride"] = 157.5, ["Mega"] = 825.8, ["Mega|Ride"] = 1496.25, ["Mega|Fly|Ride"] = 612.29}},
    ["rbxassetid://123288277753363"] = {name = "Tri-horned Treehopper", prices = {["default"] = 280.88, ["Ride"] = 314.99, ["Fly|Ride"] = 262.5, ["Neon"] = 1181.25, ["Neon|Fly|Ride"] = 1359.75, ["Mega"] = 5364.38, ["Mega|Fly|Ride"] = 5375.78}},
    ["rbxassetid://6060987821"] = {name = "Yeti", prices = {["default"] = 23.13, ["Fly"] = 141.84, ["Ride"] = 26.24, ["Fly|Ride"] = 61.69, ["Neon"] = 105.86, ["Neon|Ride"] = 113.3, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 607.44, ["Mega|Ride"] = 600.29, ["Mega|Fly|Ride"] = 599.23}},
    ["rbxassetid://9549841158"] = {name = "Zebra", prices = {["default"] = 2.1, ["Fly"] = 27.02, ["Ride"] = 15.89, ["Fly|Ride"] = 35.11, ["Neon"] = 2.1, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 16.42, ["Neon|Fly|Ride"] = 49.77, ["Mega"] = 14.05, ["Mega|Ride"] = 41.99, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://13883282884"] = {name = "Hermit Crab", prices = {["default"] = 2.1, ["Ride"] = 45.85, ["Neon"] = 182.7, ["Neon|Ride"] = 69.96, ["Neon|Fly|Ride"] = 200.03, ["Mega"] = 233.99, ["Mega|Ride"] = 188.71, ["Mega|Fly|Ride"] = 282.69}},
    ["rbxassetid://92626539723202"] = {name = "Sea Angel", prices = {["default"] = 2.63, ["Ride"] = 36.75, ["Fly|Ride"] = 116.82, ["Neon"] = 13.13, ["Neon|Ride"] = 69.35, ["Neon|Fly|Ride"] = 50.06, ["Mega"] = 98.41, ["Mega|Fly"] = 565.35, ["Mega|Ride"] = 141.88, ["Mega|Fly|Ride"] = 397.02}},
    ["rbxassetid://15848329383"] = {name = "Jellyfish", prices = {["default"] = 525, ["Ride"] = 495.95, ["Fly|Ride"] = 635.07, ["Neon|Ride"] = 2493.75, ["Neon|Fly|Ride"] = 1837.5, ["Mega|Fly|Ride"] = 5034.75}},
    ["rbxassetid://5721843846"] = {name = "Sabertooth", prices = {["default"] = 2.1, ["Fly"] = 70.88, ["Ride"] = 15.89, ["Fly|Ride"] = 66.7, ["Neon"] = 13.13, ["Neon|Ride"] = 28.61, ["Neon|Fly|Ride"] = 70.88, ["Mega"] = 239.28, ["Mega|Fly|Ride"] = 311.73}},
    ["rbxassetid://9475753090"] = {name = "Albatross", prices = {["default"] = 3.15, ["Fly"] = 21.19, ["Ride"] = 21, ["Fly|Ride"] = 56.88, ["Neon"] = 21.19, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 113.77, ["Mega"] = 287.98, ["Mega|Fly"] = 291.38, ["Mega|Ride"] = 303.73, ["Mega|Fly|Ride"] = 761.2}},
    ["rbxassetid://96894173636082"] = {name = "Clementine Owl", prices = {["default"] = 3.28, ["Fly"] = 27.54, ["Ride"] = 30.19, ["Fly|Ride"] = 68.31, ["Neon"] = 15.1, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 91.02, ["Neon|Fly|Ride"] = 131.19, ["Mega"] = 109.06, ["Mega|Ride"] = 126, ["Mega|Fly|Ride"] = 211.76}},
    ["rbxassetid://10318105683"] = {name = "Orange Butterfly", prices = {["default"] = 39.38, ["Fly"] = 91.01, ["Ride"] = 59.07, ["Fly|Ride"] = 84.69, ["Neon"] = 211.7, ["Neon|Ride"] = 169.41, ["Neon|Fly|Ride"] = 325.03, ["Mega|Ride"] = 845.25, ["Mega|Fly|Ride"] = 565.35}},
    ["rbxassetid://15937689999"] = {name = "Rattlesnake", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 33.88, ["Fly|Ride"] = 57.75, ["Neon"] = 7.86, ["Neon|Ride"] = 57.19, ["Neon|Fly|Ride"] = 210, ["Mega"] = 84.72, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 139.77, ["Mega|Fly|Ride"] = 652.98}},
    ["rbxassetid://10971808447"] = {name = "Evil Basilisk", prices = {["default"] = 2.1, ["Fly"] = 52.49, ["Ride"] = 18.38, ["Fly|Ride"] = 76.22, ["Neon"] = 33.78, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 99.53, ["Mega"] = 706.15, ["Mega|Ride"] = 381.14}},
    ["rbxassetid://99104623628550"] = {name = "Snorgle", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 22.31, ["Fly|Ride"] = 70.92, ["Neon"] = 3.94, ["Neon|Ride"] = 31.4, ["Neon|Fly|Ride"] = 99.75, ["Mega"] = 91.92, ["Mega|Ride"] = 82.74, ["Mega|Fly|Ride"] = 370.13}},
    ["rbxassetid://136705425555561"] = {name = "Emperor Shrimp", prices = {["default"] = 6.57, ["Neon"] = 57.18, ["Mega"] = 199.05, ["Mega|Ride"] = 240.34}},
    ["rbxassetid://14398819258"] = {name = "Longhorn Cow", prices = {["default"] = 8.54, ["Ride"] = 105.46, ["Neon"] = 44.47, ["Neon|Ride"] = 136.52, ["Mega"] = 264.07, ["Mega|Ride"] = 607.44, ["Mega|Fly|Ride"] = 476.43}},
    ["rbxassetid://4708551284"] = {name = "Koala", prices = {["default"] = 6.57, ["Fly"] = 28.6, ["Ride"] = 17.07, ["Fly|Ride"] = 56.43, ["Neon"] = 39.37, ["Neon|Fly"] = 86.63, ["Neon|Ride"] = 48.51, ["Neon|Fly|Ride"] = 123.42, ["Mega"] = 607.44, ["Mega|Ride"] = 310, ["Mega|Fly|Ride"] = 301.88}},
    ["rbxassetid://4115249264"] = {name = "Zombie Buffalo", prices = {["default"] = 204.79, ["Fly"] = 282.61, ["Ride"] = 197.93, ["Fly|Ride"] = 249.38, ["Neon"] = 1247.4, ["Neon|Ride"] = 3570, ["Neon|Fly|Ride"] = 656.25, ["Mega|Fly|Ride"] = 4011}},
    ["rbxassetid://8939633862"] = {name = "Salamander", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 15.89, ["Fly|Ride"] = 55.26, ["Neon"] = 36.75, ["Neon|Ride"] = 33.75, ["Neon|Fly|Ride"] = 84.72, ["Mega"] = 175.2, ["Mega|Ride"] = 284.95, ["Mega|Fly|Ride"] = 185.07}},
    ["rbxassetid://7734902431"] = {name = "Halloween White Mummy Cat", prices = {["default"] = 2.1, ["Fly"] = 84.69, ["Ride"] = 27.32, ["Fly|Ride"] = 141.84, ["Neon"] = 13.12, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 113.29, ["Mega"] = 137.82, ["Mega|Ride"] = 136.52, ["Mega|Fly|Ride"] = 395.96}},
    ["rbxassetid://115869632070663"] = {name = "Snowball Pug", prices = {["default"] = 18.38, ["Ride"] = 65.63, ["Fly|Ride"] = 202.13, ["Neon"] = 88.67, ["Neon|Ride"] = 148.03, ["Neon|Fly|Ride"] = 282.17, ["Mega"] = 326.82, ["Mega|Ride"] = 333.37, ["Mega|Fly|Ride"] = 467.25}},
    ["rbxassetid://8077189379"] = {name = "Husky", prices = {["default"] = 47.25, ["Ride"] = 78.75, ["Fly|Ride"] = 91.39, ["Neon"] = 323.9, ["Neon|Ride"] = 288.74, ["Neon|Fly|Ride"] = 519.83, ["Mega|Ride"] = 999.41, ["Mega|Fly|Ride"] = 955.77}},
    ["rbxassetid://98003529163435"] = {name = "Maine Coon", prices = {["default"] = 7.8, ["Fly"] = 64.3, ["Ride"] = 45.51, ["Fly|Ride"] = 141.06, ["Neon"] = 27.57, ["Neon|Fly"] = 70.88, ["Neon|Ride"] = 68.27, ["Neon|Fly|Ride"] = 182.2, ["Mega"] = 246.75, ["Mega|Ride"] = 188.83, ["Mega|Fly|Ride"] = 318.13}},
    ["rbxassetid://12488273089"] = {name = "Yellow-lipped Sea Krait", prices = {["default"] = 2.1, ["Ride"] = 15.59, ["Fly|Ride"] = 58.86, ["Neon"] = 10.48, ["Neon|Ride"] = 86.63, ["Mega"] = 282.69, ["Mega|Fly|Ride"] = 252}},
    ["rbxassetid://96760582519875"] = {name = "Cozy Mistletroll", prices = {["default"] = 4.85, ["Ride"] = 38.1, ["Fly|Ride"] = 229.68, ["Neon"] = 17.07, ["Neon|Ride"] = 85.24, ["Neon|Fly|Ride"] = 139.69, ["Mega"] = 129.88, ["Mega|Fly"] = 281.63, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 259.88}},
    ["rbxassetid://85229142142232"] = {name = "Bunny Swirl", prices = {["default"] = 65.54, ["Ride"] = 105, ["Fly|Ride"] = 224.4, ["Neon"] = 177.33, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 523.69, ["Mega|Ride"] = 552.02, ["Mega|Fly|Ride"] = 610.32}},
    ["rbxassetid://121192022038625"] = {name = "Stygian Owl", prices = {["default"] = 2.1, ["Ride"] = 42.37, ["Neon"] = 3.94, ["Neon|Fly"] = 105.86, ["Neon|Ride"] = 91.87, ["Neon|Fly|Ride"] = 150.94, ["Mega"] = 39.38, ["Mega|Ride"] = 103.72, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://83732262844708"] = {name = "Pain au Chat", prices = {["default"] = 2.1, ["Ride"] = 210.65, ["Neon"] = 38.74, ["Neon|Ride"] = 706.15, ["Mega"] = 259.83, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 353.07}},
    ["rbxassetid://12792506715"] = {name = "Goose", prices = {["default"] = 1410.93, ["Ride"] = 1384.69, ["Fly|Ride"] = 1351.88, ["Neon"] = 5645.67, ["Neon|Ride"] = 3150, ["Neon|Fly|Ride"] = 3754.94, ["Mega|Fly|Ride"] = 15118.69}},
    ["rbxassetid://12779257292"] = {name = "Pudding Cat", prices = {["default"] = 9.19, ["Ride"] = 45.53, ["Fly|Ride"] = 87.86, ["Neon"] = 46.47, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 156.45, ["Mega"] = 236.24, ["Mega|Ride"] = 182.44, ["Mega|Fly|Ride"] = 426.71}},
    ["rbxassetid://83376259738301"] = {name = "Mrs. Whiskerpips", prices = {["default"] = 2.1, ["Ride"] = 15.75, ["Fly|Ride"] = 57.02, ["Neon"] = 14.44, ["Neon|Fly"] = 40.23, ["Neon|Ride"] = 34.36, ["Neon|Fly|Ride"] = 95.58, ["Mega"] = 69.57, ["Mega|Fly"] = 103.77, ["Mega|Ride"] = 61.72, ["Mega|Fly|Ride"] = 172.5}},
    ["rbxassetid://110894046614323"] = {name = "Partridge", prices = {["default"] = 9.19, ["Ride"] = 26.25, ["Neon"] = 156.65, ["Mega"] = 266.81}},
    ["rbxassetid://114034119324343"] = {name = "Muskrat", prices = {["default"] = 2.1, ["Ride"] = 16.95, ["Fly|Ride"] = 423.39, ["Neon"] = 2.1, ["Neon|Ride"] = 26.24, ["Neon|Fly|Ride"] = 141.88, ["Mega"] = 11.78, ["Mega|Ride"] = 49.87, ["Mega|Fly|Ride"] = 99.75}},
    ["rbxassetid://15547904644"] = {name = "Harp Seal", prices = {["default"] = 73.5, ["Ride"] = 157.5, ["Fly|Ride"] = 299.52, ["Neon"] = 332.07, ["Neon|Ride"] = 338.8, ["Neon|Fly|Ride"] = 510.57, ["Mega"] = 1050, ["Mega|Ride"] = 978.57, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://14978702254"] = {name = "Scarecrow Cat", prices = {["default"] = 2.1, ["Ride"] = 21, ["Fly|Ride"] = 131.24, ["Neon"] = 22.99, ["Neon|Ride"] = 70.95, ["Neon|Fly|Ride"] = 127.07, ["Mega"] = 192.69, ["Mega|Ride"] = 170.63, ["Mega|Fly|Ride"] = 406.88}},
    ["rbxassetid://95871612352029"] = {name = "Cold Cube", prices = {["default"] = 2.1, ["Ride"] = 24.93, ["Neon"] = 9.19, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 121.72, ["Mega|Ride"] = 152.44, ["Mega|Fly|Ride"] = 563.73}},
    ["rbxassetid://114456035353449"] = {name = "Bauble Buddies", prices = {["default"] = 19.67, ["Fly"] = 57.18, ["Ride"] = 32.47, ["Fly|Ride"] = 136.76, ["Neon"] = 69.57, ["Neon|Fly"] = 211.7, ["Neon|Ride"] = 141.88, ["Neon|Fly|Ride"] = 249.38, ["Mega"] = 262.5, ["Mega|Ride"] = 282.69, ["Mega|Fly|Ride"] = 413.44}},
    ["rbxassetid://15383967605"] = {name = "Gingerbread Mouse", prices = {["default"] = 3.94, ["Fly"] = 169.31, ["Ride"] = 26.24, ["Fly|Ride"] = 90.8, ["Neon"] = 14.44, ["Neon|Ride"] = 75.17, ["Neon|Fly|Ride"] = 96.35, ["Mega"] = 205.41, ["Mega|Ride"] = 149.89, ["Mega|Fly|Ride"] = 287.98}},
    ["rbxassetid://11767069383"] = {name = "Woolly Rhino", prices = {["default"] = 30.18, ["Ride"] = 152.43, ["Neon"] = 317.55, ["Neon|Ride"] = 282.69, ["Mega"] = 1062.46, ["Mega|Ride"] = 862.66, ["Mega|Fly|Ride"] = 1365.03}},
    ["rbxassetid://95133623103638"] = {name = "Samoyed", prices = {["default"] = 3.89, ["Ride"] = 78.35, ["Fly|Ride"] = 196.88, ["Neon"] = 18.38, ["Neon|Ride"] = 82.57, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 85.32, ["Mega|Ride"] = 127.07, ["Mega|Fly|Ride"] = 265.52}},
    ["rbxassetid://8071236757"] = {name = "St Bernard", prices = {["default"] = 3.94, ["Fly"] = 65.63, ["Ride"] = 16.99, ["Fly|Ride"] = 52.5, ["Neon"] = 32.82, ["Neon|Ride"] = 49.76, ["Neon|Fly|Ride"] = 81.38, ["Mega"] = 282.69, ["Mega|Ride"] = 350.86, ["Mega|Fly|Ride"] = 303.85}},
    ["rbxassetid://14276930615"] = {name = "Alley Cat", prices = {["default"] = 118.13, ["Ride"] = 157.49, ["Fly|Ride"] = 303.71, ["Neon"] = 420, ["Neon|Ride"] = 590.63, ["Neon|Fly|Ride"] = 698.04, ["Mega|Ride"] = 2483.38, ["Mega|Fly|Ride"] = 2256.77}},
    ["rbxassetid://6498256417"] = {name = "Dolphin", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 15.46, ["Fly|Ride"] = 48.7, ["Neon"] = 19.67, ["Neon|Fly"] = 19.69, ["Neon|Ride"] = 27.83, ["Neon|Fly|Ride"] = 81.53, ["Mega"] = 94.84, ["Mega|Ride"] = 152.44, ["Mega|Fly|Ride"] = 193.55}},
    ["rbxassetid://7734900468"] = {name = "Halloween White Skeleton Dog", prices = {["default"] = 2.1, ["Fly"] = 24.9, ["Ride"] = 19.16, ["Fly|Ride"] = 55.76, ["Neon"] = 22.08, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 147.9, ["Mega"] = 254.1, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 278.25}},
    ["rbxassetid://9982202041"] = {name = "Poodle", prices = {["default"] = 2.1, ["Fly"] = 18.38, ["Ride"] = 13.13, ["Fly|Ride"] = 52.49, ["Neon"] = 2.1, ["Neon|Fly"] = 22.97, ["Neon|Ride"] = 14, ["Neon|Fly|Ride"] = 43.31, ["Mega"] = 11.8, ["Mega|Ride"] = 26.25, ["Mega|Fly|Ride"] = 76.13}},
    ["rbxassetid://73671766703168"] = {name = "Pilot Gull", prices = {["default"] = 2.1, ["Fly"] = 38.56, ["Ride"] = 20.08, ["Neon"] = 2.1, ["Neon|Ride"] = 42.37, ["Neon|Fly|Ride"] = 76.22, ["Mega"] = 14.44, ["Mega|Ride"] = 64.32, ["Mega|Fly|Ride"] = 152.44}},
    ["rbxassetid://14146127209"] = {name = "Indian Leopard", prices = {["default"] = 2.1, ["Fly"] = 132.74, ["Ride"] = 33.88, ["Neon"] = 11.32, ["Neon|Ride"] = 37.07, ["Mega"] = 209.63, ["Mega|Ride"] = 233.99}},
    ["rbxassetid://113558592714438"] = {name = "Seabed Creeper", prices = {["default"] = 78.75, ["Ride"] = 315, ["Neon"] = 408.19, ["Neon|Ride"] = 685.13, ["Neon|Fly|Ride"] = 630, ["Mega"] = 455.02, ["Mega|Ride"] = 796.15}},
    ["rbxassetid://4281674713"] = {name = "Bee", prices = {["default"] = 2.1, ["Fly"] = 15.91, ["Ride"] = 14.68, ["Fly|Ride"] = 34.13, ["Neon"] = 10.44, ["Neon|Fly"] = 17.07, ["Neon|Ride"] = 22.77, ["Neon|Fly|Ride"] = 53.48, ["Mega"] = 109.39, ["Mega|Fly"] = 211.76, ["Mega|Ride"] = 88.94, ["Mega|Fly|Ride"] = 156.45}},
    ["rbxassetid://5862774392"] = {name = "Bat", prices = {["default"] = 2.1, ["Fly"] = 22.32, ["Ride"] = 15.75, ["Fly|Ride"] = 63, ["Neon"] = 15.88, ["Neon|Fly"] = 34.13, ["Neon|Ride"] = 27.49, ["Neon|Fly|Ride"] = 81.38, ["Mega"] = 108.93, ["Mega|Fly"] = 154.59, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 202.83}},
    ["rbxassetid://18223359092"] = {name = "Birthday Butterfly 2024", prices = {["default"] = 4.51, ["Fly"] = 129.94, ["Ride"] = 22.3, ["Fly|Ride"] = 115.71, ["Neon"] = 12.52, ["Neon|Ride"] = 36.01, ["Mega"] = 78.36, ["Mega|Fly"] = 212.63, ["Mega|Ride"] = 98.44, ["Mega|Fly|Ride"] = 218.95}},
    ["rbxassetid://17822765706"] = {name = "Pink Betta Fish", prices = {["default"] = 7.87, ["Fly"] = 52.5, ["Ride"] = 99.5, ["Neon"] = 30.86, ["Neon|Ride"] = 91.33, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 227.59, ["Mega|Fly"] = 455.02, ["Mega|Ride"] = 238.14, ["Mega|Fly|Ride"] = 457.36}},
    ["rbxassetid://14146174264"] = {name = "Rock Pigeon", prices = {["default"] = 6.57, ["Ride"] = 42, ["Neon"] = 82.58, ["Mega"] = 761.25, ["Mega|Ride"] = 348.08, ["Mega|Fly|Ride"] = 1270.43}},
    ["rbxassetid://11758575946"] = {name = "Water Moon Bear", prices = {["default"] = 2.1, ["Fly"] = 61.44, ["Ride"] = 16.99, ["Fly|Ride"] = 61.68, ["Neon"] = 12.22, ["Neon|Fly"] = 196.65, ["Neon|Ride"] = 35.43, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 197.99, ["Mega|Ride"] = 156.19, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://6498256132"] = {name = "Seahorse", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 15.75, ["Fly|Ride"] = 52.5, ["Neon"] = 12.22, ["Neon|Fly"] = 63.52, ["Neon|Ride"] = 28.61, ["Neon|Fly|Ride"] = 105, ["Mega"] = 358.92, ["Mega|Ride"] = 158.81, ["Mega|Fly|Ride"] = 223.91}},
    ["rbxassetid://13664973582"] = {name = "Many Mackerel", prices = {["default"] = 208.25, ["Fly"] = 393.75, ["Ride"] = 249.37, ["Fly|Ride"] = 410.68, ["Neon"] = 1007.64, ["Neon|Ride"] = 1366.78, ["Neon|Fly|Ride"] = 1481.11, ["Mega|Fly|Ride"] = 3169.72}},
    ["rbxassetid://114806716799554"] = {name = "Ringmaster Gibbon", prices = {["default"] = 3.91, ["Fly|Ride"] = 105.86, ["Neon"] = 15.7, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 85.32, ["Mega|Ride"] = 304.56, ["Mega|Fly|Ride"] = 224.46}},
    ["rbxassetid://14360917588"] = {name = "Magma Moose", prices = {["default"] = 2.63, ["Fly"] = 28.6, ["Ride"] = 17.12, ["Fly|Ride"] = 61.66, ["Neon"] = 18.21, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 282.38, ["Mega"] = 134.47, ["Mega|Fly"] = 282.69, ["Mega|Ride"] = 156.61, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://18957942216"] = {name = "Starhopper", prices = {["default"] = 3.86, ["Fly|Ride"] = 141.84, ["Neon"] = 28.6, ["Neon|Ride"] = 31.78, ["Neon|Fly|Ride"] = 635.22, ["Mega"] = 165.17, ["Mega|Fly"] = 183.75, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 935.17}},
    ["rbxassetid://3181727071"] = {name = "Puma", prices = {["default"] = 2.1, ["Fly"] = 26.24, ["Ride"] = 15.75, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 27.04, ["Neon|Ride"] = 15.62, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 20.12, ["Mega|Fly"] = 84, ["Mega|Ride"] = 27.57, ["Mega|Fly|Ride"] = 98.98}},
    ["rbxassetid://4841039508"] = {name = "Rock", prices = {["default"] = 2.1, ["Fly"] = 44.6, ["Ride"] = 17.8, ["Fly|Ride"] = 91.58, ["Neon"] = 7.88, ["Neon|Fly"] = 184.17, ["Neon|Ride"] = 32.8, ["Neon|Fly|Ride"] = 105.89, ["Mega"] = 138.58, ["Mega|Ride"] = 106.3, ["Mega|Fly|Ride"] = 219.19}},
    ["rbxassetid://94235745630523"] = {name = "Rainbow Trout", prices = {["default"] = 2.1, ["Neon"] = 7.87, ["Neon|Ride"] = 281.63, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 59.75, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 1004.07}},
    ["rbxassetid://4440867249"] = {name = "Llama", prices = {["default"] = 64.32, ["Fly"] = 106.94, ["Ride"] = 95.82, ["Fly|Ride"] = 173.6, ["Neon"] = 543.57, ["Neon|Ride"] = 531.24, ["Neon|Fly|Ride"] = 443.63, ["Mega|Ride"] = 3530.72, ["Mega|Fly|Ride"] = 1706.25}},
    ["rbxassetid://11571113805"] = {name = "Bloodhound", prices = {["default"] = 2.1, ["Fly"] = 78.75, ["Ride"] = 24.5, ["Neon"] = 19.06, ["Neon|Ride"] = 61.61, ["Neon|Fly|Ride"] = 113.3, ["Mega"] = 124.93, ["Mega|Ride"] = 150.94, ["Mega|Fly|Ride"] = 456.75}},
    ["rbxassetid://78423968285099"] = {name = "Wren", prices = {["default"] = 2.1, ["Neon"] = 6.14, ["Neon|Fly|Ride"] = 510.76, ["Mega"] = 55.13, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 85.31, ["Mega|Fly|Ride"] = 381.94}},
    ["rbxassetid://110871792705214"] = {name = "Burger Bear", prices = {["default"] = 52.49, ["Fly"] = 99.75, ["Ride"] = 113.27, ["Fly|Ride"] = 213.94, ["Neon"] = 208.69, ["Neon|Ride"] = 270.56, ["Neon|Fly|Ride"] = 343.88, ["Mega"] = 671.15, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 603.75}},
    ["rbxassetid://3181727637"] = {name = "Fennec Fox", prices = {["default"] = 2.1, ["Fly"] = 19.06, ["Ride"] = 13.12, ["Fly|Ride"] = 55.31, ["Neon"] = 2.1, ["Neon|Fly"] = 15.89, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 45.52, ["Mega"] = 10.5, ["Mega|Ride"] = 32.64, ["Mega|Fly|Ride"] = 92.94}},
    ["rbxassetid://115530716039589"] = {name = "Milk Choccybunny", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 45.52, ["Mega"] = 22.3, ["Mega|Fly"] = 118.13, ["Mega|Ride"] = 79.45, ["Mega|Fly|Ride"] = 177.13}},
    ["rbxassetid://83001092186817"] = {name = "White Choccybunny", prices = {["default"] = 2.1, ["Fly"] = 63.52, ["Ride"] = 41.91, ["Fly|Ride"] = 105.86, ["Neon"] = 5.23, ["Neon|Ride"] = 70.95, ["Neon|Fly|Ride"] = 152.44, ["Mega"] = 53.82, ["Mega|Ride"] = 111.45, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://103795616446776"] = {name = "Waffle Wyrm", prices = {["default"] = 2.1, ["Fly"] = 52.36, ["Ride"] = 32.79, ["Fly|Ride"] = 84.69, ["Neon"] = 14.44, ["Neon|Ride"] = 56.43, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 77.1, ["Mega|Fly"] = 154.88, ["Mega|Ride"] = 110.25, ["Mega|Fly|Ride"] = 239.72}},
    ["rbxassetid://9982358951"] = {name = "Orangutan", prices = {["default"] = 2.1, ["Ride"] = 11.69, ["Fly|Ride"] = 34.1, ["Neon"] = 2.1, ["Neon|Ride"] = 23.3, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 14.42, ["Mega|Ride"] = 35.43, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://129021417712364"] = {name = "Kage Crow", prices = {["default"] = 12.7, ["Ride"] = 105, ["Fly|Ride"] = 328.13, ["Neon"] = 60.35, ["Neon|Fly"] = 152.39, ["Neon|Ride"] = 110.12, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 421.37, ["Mega|Ride"] = 455.02, ["Mega|Fly|Ride"] = 548.42}},
    ["rbxassetid://4849941238"] = {name = "Hedgehog", prices = {["default"] = 2100, ["Ride"] = 2493.75, ["Fly|Ride"] = 2546.25, ["Neon|Ride"] = 10586.86, ["Neon|Fly|Ride"] = 10617.54}},
    ["rbxassetid://4800190144"] = {name = "Ginger Cat", prices = {["default"] = 2.1, ["Fly"] = 37.06, ["Ride"] = 15.89, ["Fly|Ride"] = 47.25, ["Neon"] = 6.57, ["Neon|Fly"] = 30.73, ["Neon|Ride"] = 19.47, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 76.22, ["Mega|Ride"] = 88.1, ["Mega|Fly|Ride"] = 138.67}},
    ["rbxassetid://18119333909"] = {name = "Rodeo Bull", prices = {["default"] = 2.1, ["Neon"] = 13.57, ["Neon|Fly|Ride"] = 227.52, ["Mega"] = 84.72, ["Mega|Fly"] = 656.25, ["Mega|Ride"] = 105.89, ["Mega|Fly|Ride"] = 846.97}},
    ["rbxassetid://11837080223"] = {name = "Highland Cow", prices = {["default"] = 14.79, ["Fly"] = 63.52, ["Ride"] = 39.38, ["Fly|Ride"] = 61.69, ["Neon"] = 97.8, ["Neon|Ride"] = 141.75, ["Neon|Fly|Ride"] = 152.44, ["Mega"] = 368.06, ["Mega|Ride"] = 565.35, ["Mega|Fly|Ride"] = 630.99}},
    ["rbxassetid://14398816006"] = {name = "Rooster", prices = {["default"] = 56.35, ["Ride"] = 133.48, ["Neon"] = 144.38, ["Neon|Ride"] = 455.02, ["Neon|Fly|Ride"] = 846.97, ["Mega"] = 758.73, ["Mega|Ride"] = 543.38, ["Mega|Fly|Ride"] = 494.42}},
    ["rbxassetid://3409444089"] = {name = "Hyena", prices = {["default"] = 151.25, ["Fly"] = 281.96, ["Ride"] = 183.75, ["Fly|Ride"] = 275.63, ["Neon"] = 935.87, ["Neon|Ride"] = 853.13, ["Neon|Fly|Ride"] = 873.63, ["Mega"] = 6352.13, ["Mega|Fly|Ride"] = 2858.46}},
    ["rbxassetid://127067345833475"] = {name = "Hummingbird", prices = {["default"] = 5.84, ["Ride"] = 30.19, ["Fly|Ride"] = 88.92, ["Neon"] = 24.29, ["Neon|Ride"] = 99.53, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 136.52, ["Mega|Fly"] = 148.23, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 435.1}},
    ["rbxassetid://130497948875084"] = {name = "Marabou Stork", prices = {["default"] = 2.1, ["Ride"] = 63.52, ["Fly|Ride"] = 131.25, ["Neon"] = 7.86, ["Mega"] = 70.95, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://127017727552531"] = {name = "Angus Calf", prices = {["default"] = 2.1, ["Fly"] = 105, ["Ride"] = 28.6, ["Fly|Ride"] = 99.28, ["Neon"] = 5.8, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 105.67, ["Mega"] = 64.32, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 106.95, ["Mega|Fly|Ride"] = 147}},
    ["rbxassetid://12779130089"] = {name = "Sprout Snail", prices = {["default"] = 13, ["Fly"] = 57.18, ["Neon"] = 70.92, ["Neon|Ride"] = 131.25, ["Mega"] = 436.2, ["Mega|Ride"] = 430.5, ["Mega|Fly|Ride"] = 437.73}},
    ["rbxassetid://117824155556510"] = {name = "Princess Mare", prices = {["default"] = 2.1, ["Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Ride"] = 37.07, ["Mega"] = 13.13, ["Mega|Fly"] = 84.72, ["Mega|Ride"] = 98.12}},
    ["rbxassetid://122766274014139"] = {name = "Gaelic Fae", prices = {["default"] = 141.83, ["Fly|Ride"] = 169.32, ["Neon"] = 452.82, ["Neon|Ride"] = 379.32, ["Neon|Fly|Ride"] = 603.47, ["Mega"] = 1684.38, ["Mega|Fly|Ride"] = 1443.75}},
    ["rbxassetid://17255807019"] = {name = "Weevil", prices = {["default"] = 2.1, ["Ride"] = 32.29, ["Neon"] = 3.94, ["Neon|Ride"] = 151.14, ["Neon|Fly|Ride"] = 282.69, ["Mega"] = 80.48, ["Mega|Ride"] = 122.07}},
    ["rbxassetid://3743720235"] = {name = "Capybara", prices = {["default"] = 52.5, ["Ride"] = 102.4, ["Fly|Ride"] = 193.4, ["Neon"] = 318.42, ["Neon|Ride"] = 274.58, ["Neon|Fly|Ride"] = 312.33, ["Mega"] = 1835.77, ["Mega|Ride"] = 1553.11, ["Mega|Fly|Ride"] = 1357.68}},
    ["rbxassetid://106815320234576"] = {name = "Ehecatl", prices = {["default"] = 2.1, ["Fly"] = 19.06, ["Ride"] = 16.35, ["Fly|Ride"] = 84.69, ["Neon"] = 2.1, ["Neon|Fly"] = 70.92, ["Neon|Ride"] = 31.5, ["Neon|Fly|Ride"] = 99.53, ["Mega"] = 34.13, ["Mega|Ride"] = 134.25, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://110449571836616"] = {name = "Irish Setter", prices = {["default"] = 2.1, ["Ride"] = 2822.85, ["Neon"] = 13.12, ["Mega"] = 72.19, ["Mega|Ride"] = 181.68, ["Mega|Fly|Ride"] = 357}},
    ["rbxassetid://93751644677101"] = {name = "Winter Doe", prices = {["default"] = 2.61, ["Fly"] = 84.69, ["Ride"] = 32.82, ["Fly|Ride"] = 211.7, ["Neon"] = 14.44, ["Neon|Ride"] = 99.53, ["Neon|Fly|Ride"] = 288.94, ["Mega"] = 101.07, ["Mega|Ride"] = 211.76, ["Mega|Fly|Ride"] = 269.98}},
    ["rbxassetid://90667836208550"] = {name = "Munchkin Cat", prices = {["default"] = 511.88, ["Ride"] = 547.95, ["Fly|Ride"] = 572.25, ["Neon"] = 1181.25, ["Neon|Ride"] = 1182.57, ["Neon|Fly|Ride"] = 1363.64, ["Mega"] = 3951.04, ["Mega|Ride"] = 3479.44, ["Mega|Fly|Ride"] = 3576.57}},
    ["rbxassetid://3743734696"] = {name = "Rhino", prices = {["default"] = 27.56, ["Ride"] = 45.94, ["Fly|Ride"] = 95.27, ["Neon"] = 153.86, ["Neon|Ride"] = 204.77, ["Neon|Fly|Ride"] = 409.73, ["Mega"] = 1073.52, ["Mega|Ride"] = 962.07, ["Mega|Fly|Ride"] = 895.23}},
    ["rbxassetid://7734928397"] = {name = "Halloween Blue Scorpion", prices = {["default"] = 2.1, ["Fly"] = 32.96, ["Ride"] = 16.1, ["Fly|Ride"] = 84.69, ["Neon"] = 3.93, ["Neon|Ride"] = 22.82, ["Neon|Fly|Ride"] = 91.07, ["Mega"] = 68.25, ["Mega|Ride"] = 70.88, ["Mega|Fly|Ride"] = 157.49}},
    ["rbxassetid://116859365721104"] = {name = "Shadow Dragon Ducky", prices = {["default"] = 6.57, ["Fly"] = 36.01, ["Ride"] = 27.96, ["Fly|Ride"] = 87.94, ["Neon"] = 36.75, ["Neon|Fly"] = 121.69, ["Neon|Ride"] = 70.95, ["Neon|Fly|Ride"] = 186.38, ["Mega"] = 199.5, ["Mega|Fly"] = 887.71, ["Mega|Ride"] = 281.63, ["Mega|Fly|Ride"] = 331.89}},
    ["rbxassetid://6060991084"] = {name = "Musk Ox", prices = {["default"] = 3.94, ["Ride"] = 19.69, ["Fly|Ride"] = 63.36, ["Neon"] = 45.82, ["Neon|Ride"] = 70.95, ["Neon|Fly|Ride"] = 152.44, ["Mega"] = 330.32, ["Mega|Ride"] = 455.02, ["Mega|Fly|Ride"] = 353.61}},
    ["rbxassetid://119284351481681"] = {name = "Violet Friend", prices = {["default"] = 2.1, ["Neon"] = 12.34, ["Mega"] = 40.69, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 511.88}},
    ["rbxassetid://10971808356"] = {name = "Basilisk", prices = {["default"] = 2.1, ["Fly"] = 51.18, ["Ride"] = 15.48, ["Fly|Ride"] = 55.13, ["Neon"] = 28.88, ["Neon|Ride"] = 59.07, ["Mega"] = 197.99, ["Mega|Ride"] = 136.52}},
    ["rbxassetid://3744706727"] = {name = "Platypus", prices = {["default"] = 105, ["Ride"] = 122.06, ["Fly|Ride"] = 106.94, ["Neon"] = 498.53, ["Neon|Ride"] = 514.14, ["Neon|Fly|Ride"] = 564.38, ["Mega"] = 4095.06, ["Mega|Fly|Ride"] = 3386.75}},
    ["rbxassetid://12480556316"] = {name = "Black Macaque", prices = {["default"] = 45.29, ["Ride"] = 210, ["Neon"] = 141.84, ["Mega|Ride"] = 565.35, ["Mega|Fly|Ride"] = 838.24}},
    ["rbxassetid://4849941000"] = {name = "Dalmatian", prices = {["default"] = 2387.44, ["Fly"] = 2320.37, ["Ride"] = 1968.75, ["Fly|Ride"] = 2021.25, ["Neon"] = 12701.13, ["Neon|Fly|Ride"] = 6775.6, ["Mega|Fly|Ride"] = 19772.03}},
    ["rbxassetid://139319822015938"] = {name = "Sea Skeleton Panda", prices = {["default"] = 2.1, ["Fly"] = 65625, ["Ride"] = 22.32, ["Fly|Ride"] = 56.44, ["Neon"] = 10.49, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 48.86, ["Neon|Fly|Ride"] = 185.29, ["Mega"] = 59.3, ["Mega|Fly"] = 282.69, ["Mega|Ride"] = 80.07, ["Mega|Fly|Ride"] = 281.96}},
    ["rbxassetid://104838807480936"] = {name = "Winter Fawn", prices = {["default"] = 2.1, ["Ride"] = 18.22, ["Neon"] = 11.69, ["Neon|Ride"] = 57.19, ["Neon|Fly|Ride"] = 88.74, ["Mega"] = 79.01, ["Mega|Ride"] = 108.08, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://100705885132301"] = {name = "Cabbit", prices = {["default"] = 1311.19, ["Fly"] = 1467.87, ["Ride"] = 1378.12, ["Fly|Ride"] = 1438.5, ["Neon"] = 5645.67, ["Neon|Fly|Ride"] = 4885.62, ["Mega|Ride"] = 16022.15, ["Mega|Fly|Ride"] = 12651.19}},
    ["rbxassetid://12480406935"] = {name = "Binturong", prices = {["default"] = 59.07, ["Fly|Ride"] = 295.75, ["Neon"] = 456.79, ["Neon|Ride"] = 846.97, ["Neon|Fly|Ride"] = 1062.46, ["Mega"] = 1058.7, ["Mega|Ride"] = 758.59, ["Mega|Fly|Ride"] = 862.88}},
    ["rbxassetid://73245262062822"] = {name = "Prism Snake", prices = {["default"] = 2.1, ["Ride"] = 38.12, ["Fly|Ride"] = 71.99, ["Neon"] = 15.75, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 113.3, ["Mega"] = 138.7, ["Mega|Ride"] = 277.39, ["Mega|Fly|Ride"] = 364.23}},
    ["rbxassetid://113717425344888"] = {name = "Magpie", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Fly"] = 59.16, ["Neon|Ride"] = 32.82, ["Mega"] = 19.29}},
    ["rbxassetid://10318105900"] = {name = "Purple Butterfly", prices = {["default"] = 64.81, ["Ride"] = 131.25, ["Neon"] = 608.39, ["Neon|Fly|Ride"] = 974.01, ["Mega"] = 8469.5, ["Mega|Fly|Ride"] = 2540.86}},
    ["rbxassetid://95049698731940"] = {name = "Throwback Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15503941919"] = {name = "Arctic Hare", prices = {["default"] = 2.1, ["Ride"] = 70.88, ["Neon"] = 15.74, ["Neon|Ride"] = 40.69, ["Neon|Fly|Ride"] = 136.52, ["Mega"] = 84.68, ["Mega|Ride"] = 109.06, ["Mega|Fly|Ride"] = 381.14}},
    ["rbxassetid://10274421272"] = {name = "Royal Corgi", prices = {["default"] = 114.19, ["Ride"] = 169.36, ["Neon"] = 501.72, ["Neon|Ride"] = 421.37, ["Neon|Fly|Ride"] = 459.38, ["Mega"] = 3017.44, ["Mega|Ride"] = 2493.75}},
    ["rbxassetid://13978968837"] = {name = "Bird of Paradise", prices = {["default"] = 5.23, ["Fly"] = 98.44, ["Ride"] = 24.36, ["Neon"] = 18.38, ["Neon|Ride"] = 70.35, ["Mega"] = 110.25, ["Mega|Ride"] = 121.72, ["Mega|Fly|Ride"] = 210.7}},
    ["rbxassetid://3261465850"] = {name = "Pink Cat", prices = {["default"] = 261.44, ["Ride"] = 290.07, ["Fly|Ride"] = 349.13, ["Neon|Ride"] = 1026.94, ["Neon|Fly|Ride"] = 1023.75, ["Mega|Fly|Ride"] = 4171.27}},
    ["rbxassetid://8969010905"] = {name = "Red Fox", prices = {["default"] = 2.1, ["Fly"] = 91.88, ["Ride"] = 24.92, ["Fly|Ride"] = 112.88, ["Neon"] = 18.34, ["Neon|Ride"] = 52.49, ["Neon|Fly|Ride"] = 130.24, ["Mega"] = 169.41, ["Mega|Ride"] = 136.92, ["Mega|Fly|Ride"] = 299.25}},
    ["rbxassetid://3181728128"] = {name = "Red Panda", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 15.2, ["Fly|Ride"] = 36.38, ["Neon"] = 2.63, ["Neon|Fly"] = 38.07, ["Neon|Ride"] = 23.3, ["Neon|Fly|Ride"] = 53.74, ["Mega"] = 28.86, ["Mega|Ride"] = 60.38, ["Mega|Fly|Ride"] = 122.07}},
    ["rbxassetid://13077769577"] = {name = "Pelican", prices = {["default"] = 984.38, ["Ride"] = 973.77, ["Fly|Ride"] = 1141, ["Neon"] = 4397.29, ["Neon|Fly|Ride"] = 6067.5, ["Mega|Fly|Ride"] = 17193.06}},
    ["rbxassetid://115281603518501"] = {name = "DJ Snooze", prices = {["default"] = 3.52, ["Ride"] = 70.92, ["Neon"] = 38.06, ["Mega"] = 149.03, ["Mega|Ride"] = 192.71, ["Mega|Fly|Ride"] = 302.54}},
    ["rbxassetid://111847888001946"] = {name = "Choco Penguin", prices = {["default"] = 4.87, ["Fly"] = 49.75, ["Ride"] = 30.79, ["Fly|Ride"] = 105, ["Neon"] = 27.54, ["Neon|Fly"] = 52.5, ["Neon|Ride"] = 62.47, ["Neon|Fly|Ride"] = 104.98, ["Mega"] = 131.93, ["Mega|Ride"] = 147, ["Mega|Fly|Ride"] = 270.31}},
    ["rbxassetid://4621220487"] = {name = "Panda", prices = {["default"] = 28.54, ["Fly"] = 42, ["Ride"] = 36.71, ["Fly|Ride"] = 80.16, ["Neon|Fly"] = 12600, ["Neon|Ride"] = 157.49, ["Neon|Fly|Ride"] = 216.6, ["Mega|Fly|Ride"] = 957.06}},
    ["rbxassetid://12917347184"] = {name = "Flower Power Duckling", prices = {["default"] = 10.5, ["Fly"] = 65.63, ["Ride"] = 37.06, ["Fly|Ride"] = 98.44, ["Neon"] = 42.45, ["Neon|Ride"] = 52.54, ["Neon|Fly|Ride"] = 96.35, ["Mega"] = 423.49, ["Mega|Ride"] = 385.38, ["Mega|Fly|Ride"] = 390.68}},
    ["rbxassetid://93775555430694"] = {name = "Pumpkin Friend", prices = {["default"] = 25.98, ["Fly"] = 91.88, ["Ride"] = 77.95, ["Fly|Ride"] = 502.68, ["Neon"] = 91.25, ["Neon|Fly"] = 127.02, ["Neon|Ride"] = 127.07, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 531.24, ["Mega|Ride"] = 603.75, ["Mega|Fly|Ride"] = 777.1}},
    ["rbxassetid://83317902236850"] = {name = "Kakapo", prices = {["default"] = 2.1, ["Ride"] = 42.36, ["Fly|Ride"] = 152.43, ["Neon"] = 2.1, ["Neon|Ride"] = 89.88, ["Mega"] = 15.75, ["Mega|Ride"] = 99.53, ["Mega|Fly|Ride"] = 141.88}},
    ["rbxassetid://5862774043"] = {name = "Ghost Bunny", prices = {["default"] = 32.82, ["Fly"] = 45.51, ["Ride"] = 45.21, ["Fly|Ride"] = 78.75, ["Neon"] = 349.11, ["Neon|Fly"] = 288.75, ["Neon|Ride"] = 250.69, ["Neon|Fly|Ride"] = 254.1, ["Mega"] = 3387.81, ["Mega|Ride"] = 2117.38, ["Mega|Fly|Ride"] = 759.94}},
    ["rbxassetid://10639131895"] = {name = "Spider Crab", prices = {["default"] = 2.1, ["Fly"] = 738.21, ["Ride"] = 18.52, ["Fly|Ride"] = 105, ["Neon"] = 19.69}},
    ["rbxassetid://10193736072"] = {name = "Red Crowned Crane", prices = {["default"] = 2.1, ["Fly"] = 48.57, ["Ride"] = 18.38, ["Fly|Ride"] = 39.38, ["Neon"] = 27.32, ["Neon|Fly"] = 196.88, ["Neon|Ride"] = 38.69, ["Mega"] = 538.97, ["Mega|Fly|Ride"] = 152.44}},
    ["rbxassetid://13804047294"] = {name = "Arctic Tern", prices = {["default"] = 2.1, ["Ride"] = 32.82, ["Neon"] = 45.5, ["Neon|Fly|Ride"] = 548.42, ["Mega"] = 187.69}},
    ["rbxassetid://14883937353"] = {name = "Ghost Dog", prices = {["default"] = 18.19, ["Fly"] = 179.87, ["Ride"] = 38.78, ["Fly|Ride"] = 529.24, ["Neon"] = 84.69, ["Neon|Ride"] = 166.69, ["Neon|Fly|Ride"] = 241.5, ["Mega"] = 612.99, ["Mega|Fly"] = 455.02, ["Mega|Ride"] = 459.37, ["Mega|Fly|Ride"] = 528.94}},
    ["rbxassetid://103241919688695"] = {name = "2025 Birthday Butterfly", prices = {["default"] = 7.87, ["Neon"] = 18.38, ["Neon|Ride"] = 84.72, ["Mega"] = 95.79, ["Mega|Ride"] = 127.07, ["Mega|Fly|Ride"] = 211.76}},
    ["rbxassetid://86594144838863"] = {name = "Tree Frog", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 2.1, ["Neon|Ride"] = 23.63, ["Mega"] = 11.82, ["Mega|Fly|Ride"] = 124.93}},
    ["rbxassetid://99048375832409"] = {name = "Shih Tzu", prices = {["default"] = 2.1, ["Fly"] = 34.13, ["Ride"] = 20.12, ["Neon"] = 2.1, ["Neon|Ride"] = 21.19, ["Neon|Fly|Ride"] = 134.47, ["Mega"] = 11.75, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 124.68}},
    ["rbxassetid://6998403122"] = {name = "Kirin", prices = {["default"] = 2.1, ["Fly"] = 1451.38, ["Ride"] = 15.63, ["Fly|Ride"] = 58.99, ["Neon"] = 11.39, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 72.19, ["Mega"] = 39.25, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 106.95}},
    ["rbxassetid://15930472964"] = {name = "Gila Monster", prices = {["default"] = 2.1, ["Ride"] = 28.88, ["Fly|Ride"] = 5118.45, ["Neon"] = 13.13, ["Mega"] = 262.57, ["Mega|Ride"] = 282.69, ["Mega|Fly|Ride"] = 303.73}},
    ["rbxassetid://5721843144"] = {name = "Dilophosaurus", prices = {["default"] = 2.1, ["Fly"] = 25.41, ["Ride"] = 14.44, ["Fly|Ride"] = 40.68, ["Neon"] = 11.19, ["Neon|Fly"] = 240.28, ["Neon|Ride"] = 55.07, ["Neon|Fly|Ride"] = 57.15, ["Mega"] = 230.35, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://109520235810036"] = {name = "Mini Schnauzer", prices = {["default"] = 59.06, ["Ride"] = 94.5, ["Fly|Ride"] = 529.24, ["Neon"] = 186.4, ["Neon|Ride"] = 259.88, ["Neon|Fly|Ride"] = 492.19, ["Mega"] = 1412.3, ["Mega|Ride"] = 1101.05, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://3181728229"] = {name = "Snow Cat", prices = {["default"] = 2.1, ["Fly"] = 16.85, ["Ride"] = 15.36, ["Fly|Ride"] = 42.26, ["Neon"] = 2.1, ["Neon|Fly"] = 20.12, ["Neon|Ride"] = 16.52, ["Neon|Fly|Ride"] = 48.57, ["Mega"] = 26.24, ["Mega|Ride"] = 48.57, ["Mega|Fly|Ride"] = 102.38}},
    ["rbxassetid://4506925747"] = {name = "Wolf", prices = {["default"] = 6.56, ["Fly"] = 57.86, ["Ride"] = 22.31, ["Fly|Ride"] = 71.68, ["Neon"] = 23.3, ["Neon|Fly"] = 84.16, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 122.07, ["Mega"] = 291.38, ["Mega|Ride"] = 196.75, ["Mega|Fly|Ride"] = 328.1}},
    ["rbxassetid://5862774473"] = {name = "Albino Bat", prices = {["default"] = 11.81, ["Fly"] = 43.3, ["Ride"] = 16.37, ["Fly|Ride"] = 65.64, ["Neon"] = 70.92, ["Neon|Fly"] = 152.39, ["Neon|Ride"] = 42.37, ["Neon|Fly|Ride"] = 119.64, ["Mega"] = 446.25, ["Mega|Ride"] = 300.57, ["Mega|Fly|Ride"] = 390.71}},
    ["rbxassetid://14978701751"] = {name = "Scarecrow", prices = {["default"] = 2.1, ["Fly"] = 140.43, ["Ride"] = 39.38, ["Fly|Ride"] = 65.63, ["Neon"] = 10.48, ["Neon|Fly"] = 76.2, ["Neon|Ride"] = 52.95, ["Neon|Fly|Ride"] = 227.52, ["Mega"] = 177.19, ["Mega|Ride"] = 181.01, ["Mega|Fly|Ride"] = 421.37}},
    ["rbxassetid://10235589000"] = {name = "Corgi", prices = {["default"] = 2.1, ["Fly"] = 16.94, ["Ride"] = 14.44, ["Fly|Ride"] = 70.88, ["Neon"] = 2.1, ["Neon|Fly"] = 60.9, ["Neon|Ride"] = 18.19, ["Neon|Fly|Ride"] = 50.84, ["Mega"] = 28.88, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 46.52, ["Mega|Fly|Ride"] = 113.3}},
    ["rbxassetid://103710623311342"] = {name = "Ghost Chick", prices = {["default"] = 2.1, ["Ride"] = 27.67, ["Neon"] = 14.6, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 211.76, ["Mega"] = 91.88, ["Mega|Fly"] = 735, ["Mega|Ride"] = 131.29, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://4440866423"] = {name = "Cow", prices = {["default"] = 1141.88, ["Fly"] = 1115.63, ["Ride"] = 1168.13, ["Fly|Ride"] = 1115.63, ["Neon|Fly"] = 3297.69, ["Neon|Ride"] = 3488.77, ["Neon|Fly|Ride"] = 3081.75, ["Mega|Fly|Ride"] = 8964.43}},
    ["rbxassetid://15093139154"] = {name = "Slime", prices = {["default"] = 82.69, ["Ride"] = 109.34, ["Neon"] = 257.25, ["Neon|Ride"] = 303.73, ["Neon|Fly|Ride"] = 459.38, ["Mega"] = 3147.38, ["Mega|Fly|Ride"] = 1291.61}},
    ["rbxassetid://82170828935980"] = {name = "Dracula Fish", prices = {["default"] = 2.1, ["Fly"] = 63.5, ["Ride"] = 131.25, ["Fly|Ride"] = 152.43, ["Neon"] = 3.14, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 315, ["Mega"] = 59.3, ["Mega|Fly"] = 196.88, ["Mega|Ride"] = 141.88, ["Mega|Fly|Ride"] = 423.49}},
    ["rbxassetid://11109302289"] = {name = "Zombie Wolf", prices = {["default"] = 23.63, ["Ride"] = 55.13, ["Fly|Ride"] = 141.89, ["Neon"] = 152.25, ["Neon|Fly"] = 196.88, ["Neon|Ride"] = 174.55, ["Neon|Fly|Ride"] = 415.72, ["Mega"] = 2004.32, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 870.48}},
    ["rbxassetid://15369729071"] = {name = "Nutcracker Squirrel", prices = {["default"] = 2.1, ["Ride"] = 24.36, ["Neon"] = 20.97, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 141.88, ["Mega"] = 115.77, ["Mega|Ride"] = 141.88, ["Mega|Fly|Ride"] = 312.33}},
    ["rbxassetid://9800792849"] = {name = "Goat", prices = {["default"] = 275.63, ["Fly"] = 324.95, ["Ride"] = 316.32, ["Fly|Ride"] = 400.07, ["Neon|Ride"] = 1325.63, ["Neon|Fly|Ride"] = 1164.57, ["Mega|Fly|Ride"] = 4644.47}},
    ["rbxassetid://12509687499"] = {name = "Banded Palm Civet", prices = {["default"] = 2.1, ["Ride"] = 52.5, ["Fly|Ride"] = 182, ["Neon"] = 27.39, ["Neon|Ride"] = 93.18, ["Neon|Fly|Ride"] = 141.88, ["Mega"] = 84.72, ["Mega|Fly"] = 282.69, ["Mega|Ride"] = 131.25}},
    ["rbxassetid://10381386150"] = {name = "Rhino Beetle", prices = {["default"] = 2.1, ["Ride"] = 31.5, ["Fly|Ride"] = 45.51, ["Neon"] = 17.05, ["Neon|Fly|Ride"] = 57.19, ["Mega"] = 33.89}},
    ["rbxassetid://130734656883878"] = {name = "Merry Mistletroll", prices = {["default"] = 14.43, ["Ride"] = 24.36, ["Neon"] = 76.43, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 236.25, ["Mega|Ride"] = 273.02, ["Mega|Fly|Ride"] = 294}},
    ["rbxassetid://15923337068"] = {name = "Oryx", prices = {["default"] = 2.1, ["Ride"] = 42.15, ["Fly|Ride"] = 99.5, ["Neon"] = 15.74, ["Mega"] = 171.52, ["Mega|Ride"] = 211.76}},
    ["rbxassetid://6245080365"] = {name = "Ox", prices = {["default"] = 2.1, ["Fly"] = 21.15, ["Ride"] = 13.11, ["Fly|Ride"] = 42, ["Neon"] = 2.1, ["Neon|Fly"] = 29.58, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 27.57, ["Mega|Ride"] = 35.44, ["Mega|Fly|Ride"] = 120.71}},
    ["rbxassetid://13810870050"] = {name = "African Wild Dog", prices = {["default"] = 7481.74, ["Ride"] = 5141.88, ["Fly|Ride"] = 4996.69, ["Neon"] = 31752.81, ["Neon|Fly|Ride"] = 20999.99, ["Mega|Fly|Ride"] = 84554.04}},
    ["rbxassetid://12596400214"] = {name = "Goldfish", prices = {["default"] = 16.26, ["Fly"] = 28.6, ["Ride"] = 304.56, ["Neon"] = 93.17, ["Neon|Ride"] = 75.17, ["Mega"] = 483.67, ["Mega|Ride"] = 315.16, ["Mega|Fly|Ride"] = 553.71}},
    ["rbxassetid://4736656915"] = {name = "Australian Kelpie", prices = {["default"] = 2.1, ["Fly"] = 65.99, ["Ride"] = 19.69, ["Fly|Ride"] = 51.8, ["Neon"] = 14.44, ["Neon|Ride"] = 27.19, ["Neon|Fly|Ride"] = 64.32, ["Mega"] = 141.88, ["Mega|Ride"] = 127, ["Mega|Fly|Ride"] = 215.98}},
    ["rbxassetid://3743711305"] = {name = "Crocodile", prices = {["default"] = 515.71, ["Fly"] = 840, ["Ride"] = 538.13, ["Fly|Ride"] = 601.12, ["Neon"] = 3281.25, ["Neon|Ride"] = 1312.5, ["Neon|Fly|Ride"] = 1554.14, ["Mega|Fly|Ride"] = 5525.3}},
    ["rbxassetid://74373220330198"] = {name = "Officer Gibbon", prices = {["default"] = 2.63, ["Ride"] = 23.41, ["Neon"] = 17.07, ["Neon|Ride"] = 291.38, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 103.77, ["Mega|Ride"] = 160.28, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://18508184138"] = {name = "Peregrine Falcon", prices = {["default"] = 2.45, ["Fly"] = 131.25, ["Ride"] = 141.84, ["Neon"] = 38.12, ["Neon|Ride"] = 184.23, ["Neon|Fly|Ride"] = 14116.53, ["Mega"] = 282.19, ["Mega|Ride"] = 359.63, ["Mega|Fly|Ride"] = 634.16}},
    ["rbxassetid://92389214029179"] = {name = "Kaijunior", prices = {["default"] = 2.1, ["Ride"] = 14.44, ["Fly|Ride"] = 61.44, ["Neon"] = 5.25, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 109.06, ["Mega"] = 26.25, ["Mega|Ride"] = 79.37, ["Mega|Fly|Ride"] = 156.01}},
    ["rbxassetid://3409443986"] = {name = "Flamingo", prices = {["default"] = 760.73, ["Ride"] = 754.69, ["Fly|Ride"] = 840, ["Neon|Ride"] = 3185.04, ["Neon|Fly|Ride"] = 2296.87, ["Mega|Fly|Ride"] = 8751.75}},
    ["rbxassetid://126933432685319"] = {name = "Cattuccino", prices = {["default"] = 3.87, ["Fly"] = 69.87, ["Ride"] = 57.18, ["Neon"] = 18.96, ["Neon|Ride"] = 57.18, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 89.25, ["Mega|Ride"] = 122.78, ["Mega|Fly|Ride"] = 226.57}},
    ["rbxassetid://11631390464"] = {name = "Ermine", prices = {["default"] = 2.1, ["Fly"] = 70.92, ["Ride"] = 42.34, ["Neon"] = 24.36, ["Neon|Fly"] = 30.72, ["Neon|Ride"] = 45.61, ["Neon|Fly|Ride"] = 111.57, ["Mega"] = 150.94, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://4708551221"] = {name = "Emu", prices = {["default"] = 2.1, ["Ride"] = 21, ["Fly|Ride"] = 45.51, ["Neon"] = 13.13, ["Neon|Ride"] = 24.94, ["Neon|Fly|Ride"] = 82.69, ["Mega"] = 122.07, ["Mega|Ride"] = 150.34, ["Mega|Fly|Ride"] = 228.23}},
    ["rbxassetid://16088266364"] = {name = "Burning Bunny", prices = {["default"] = 26.25, ["Ride"] = 61.69, ["Fly|Ride"] = 423.39, ["Neon"] = 303.62, ["Neon|Fly"] = 353.53, ["Neon|Ride"] = 141.88, ["Mega|Fly|Ride"] = 676.51}},
    ["rbxassetid://80832101513100"] = {name = "2026 Birthday Butterfly", prices = {["default"] = 2.1, ["Fly"] = 118.13, ["Ride"] = 42.36, ["Fly|Ride"] = 142.57, ["Neon"] = 2.1, ["Neon|Ride"] = 19.07, ["Neon|Fly|Ride"] = 316.57, ["Mega"] = 26.25, ["Mega|Ride"] = 79.65, ["Mega|Fly|Ride"] = 237.06}},
    ["rbxassetid://14639007389"] = {name = "Caterpillar", prices = {["default"] = 483.83, ["Ride"] = 532.66, ["Fly|Ride"] = 607.41, ["Neon"] = 2966.25, ["Neon|Ride"] = 2275.04, ["Neon|Fly|Ride"] = 2214.78, ["Mega|Ride"] = 8872.6, ["Mega|Fly|Ride"] = 7350}},
    ["rbxassetid://82920146813845"] = {name = "Little Lamb", prices = {["default"] = 2.1, ["Ride"] = 26.24, ["Neon"] = 3.94, ["Neon|Ride"] = 68.29, ["Neon|Fly|Ride"] = 282.69, ["Mega"] = 84.72, ["Mega|Ride"] = 169.32, ["Mega|Fly|Ride"] = 795.38}},
    ["rbxassetid://96424154406922"] = {name = "Crimson Cape", prices = {["default"] = 2.1, ["Ride"] = 23.3, ["Neon"] = 2.63, ["Neon|Ride"] = 139.77, ["Neon|Fly|Ride"] = 105.89, ["Mega"] = 38.07, ["Mega|Ride"] = 102.38}},
    ["rbxassetid://109008428989602"] = {name = "Pangolin", prices = {["default"] = 2.1, ["Ride"] = 28.75, ["Neon"] = 2.1, ["Neon|Ride"] = 45.52, ["Mega"] = 36.75, ["Mega|Fly"] = 103.77, ["Mega|Ride"] = 75.17, ["Mega|Fly|Ride"] = 230.82}},
    ["rbxassetid://16722909218"] = {name = "Floral Eggy", prices = {["default"] = 2.1, ["Ride"] = 68.25, ["Fly|Ride"] = 105.86, ["Neon"] = 13.11, ["Neon|Ride"] = 42.37}},
    ["rbxassetid://76735046136809"] = {name = "Frostbite Cub", prices = {["default"] = 19.69, ["Fly"] = 243.43, ["Ride"] = 45.92, ["Fly|Ride"] = 137.82, ["Neon"] = 76.2, ["Neon|Fly"] = 423.39, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 309.16, ["Mega"] = 353.61, ["Mega|Ride"] = 392.44, ["Mega|Fly|Ride"] = 524.99}},
    ["rbxassetid://15684947715"] = {name = "Quokka", prices = {["default"] = 14.13, ["Ride"] = 61.69, ["Fly|Ride"] = 206.72, ["Neon"] = 78.68, ["Neon|Ride"] = 152.44, ["Neon|Fly|Ride"] = 268.47, ["Mega"] = 421.37, ["Mega|Ride"] = 480.38, ["Mega|Fly|Ride"] = 457.36}},
    ["rbxassetid://5721843001"] = {name = "Deinonychus", prices = {["default"] = 2.1, ["Fly"] = 17.05, ["Ride"] = 14.13, ["Fly|Ride"] = 34.13, ["Neon"] = 18.38, ["Neon|Fly"] = 148.98, ["Neon|Ride"] = 27.54, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 439.04, ["Mega|Ride"] = 200.63, ["Mega|Fly|Ride"] = 490.88}},
    ["rbxassetid://16999461770"] = {name = "Inmate Capuchin Monkey", prices = {["default"] = 13.13, ["Ride"] = 30.86, ["Neon"] = 205.2, ["Mega"] = 282.69, ["Mega|Ride"] = 705.1, ["Mega|Fly|Ride"] = 501.65}},
    ["rbxassetid://119664699815373"] = {name = "Frozen Penguin", prices = {["default"] = 2.1, ["Fly"] = 262.5, ["Ride"] = 21, ["Fly|Ride"] = 262.5, ["Neon"] = 9.19, ["Neon|Ride"] = 26.18, ["Mega"] = 61.38, ["Mega|Ride"] = 106.95, ["Mega|Fly|Ride"] = 317.62}},
    ["rbxassetid://5067924307"] = {name = "Business Monkey", prices = {["default"] = 19.69, ["Fly"] = 141.84, ["Ride"] = 22.31, ["Fly|Ride"] = 51.19, ["Neon"] = 113.27, ["Neon|Ride"] = 131.24, ["Neon|Fly|Ride"] = 303.73, ["Mega"] = 1050, ["Mega|Ride"] = 565.35, ["Mega|Fly|Ride"] = 516.45}},
    ["rbxassetid://126192643157832"] = {name = "Manta Ray", prices = {["default"] = 55.13, ["Fly"] = 105, ["Neon"] = 105.86, ["Neon|Ride"] = 141.88, ["Mega"] = 410.74, ["Mega|Ride"] = 1975.53, ["Mega|Fly|Ride"] = 635.22}},
    ["rbxassetid://4440866911"] = {name = "Silly Duck", prices = {["default"] = 45.89, ["Fly"] = 65.63, ["Ride"] = 68.25, ["Fly|Ride"] = 154.54, ["Neon"] = 309.99, ["Neon|Fly"] = 425.51, ["Neon|Ride"] = 318.24, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 1269.38, ["Mega|Ride"] = 1493.82, ["Mega|Fly|Ride"] = 1259.86}},
    ["rbxassetid://110544962124445"] = {name = "Cake Friend", prices = {["default"] = 76.95, ["Ride"] = 117.5, ["Fly|Ride"] = 197.94, ["Neon"] = 252, ["Neon|Ride"] = 303.73, ["Neon|Fly|Ride"] = 423.49, ["Mega"] = 646.36, ["Mega|Ride"] = 696.01, ["Mega|Fly|Ride"] = 706.15}},
    ["rbxassetid://16127157068"] = {name = "Rice Cake Rabbit", prices = {["default"] = 16.94, ["Ride"] = 93.76, ["Neon"] = 111.3, ["Neon|Ride"] = 152.44, ["Neon|Fly|Ride"] = 163.82, ["Mega"] = 1050, ["Mega|Ride"] = 550.53, ["Mega|Fly|Ride"] = 565.35}},
    ["rbxassetid://7734900613"] = {name = "Halloween Evil Dachshund", prices = {["default"] = 7.88, ["Fly"] = 42.36, ["Ride"] = 26.23, ["Fly|Ride"] = 104.99, ["Neon"] = 58.79, ["Neon|Fly"] = 420, ["Neon|Ride"] = 52.47, ["Mega"] = 482.78, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 531.01}},
    ["rbxassetid://9664282145"] = {name = "Robot", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 15.63, ["Fly|Ride"] = 45.94, ["Neon"] = 2.1, ["Neon|Ride"] = 28.61, ["Neon|Fly|Ride"] = 53.81, ["Mega"] = 41.99, ["Mega|Ride"] = 80.07, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://3261465791"] = {name = "Pink Egg", prices = {["default"] = 1050}},
    ["rbxassetid://126725051633301"] = {name = "Headless Horse", prices = {["default"] = 31.16, ["Ride"] = 29.59, ["Fly|Ride"] = 210, ["Neon"] = 76.43, ["Neon|Ride"] = 107.23, ["Neon|Fly|Ride"] = 317.38, ["Mega"] = 393.75, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 460.69}},
    ["rbxassetid://88554799028713"] = {name = "Sneak Weasel", prices = {["default"] = 2.1, ["Ride"] = 56.44, ["Neon"] = 2.1, ["Neon|Ride"] = 42.37, ["Neon|Fly|Ride"] = 391.74, ["Mega"] = 27.48, ["Mega|Ride"] = 72.62}},
    ["rbxassetid://14639008203"] = {name = "English Sheepdog", prices = {["default"] = 31.5, ["Ride"] = 70.19, ["Fly|Ride"] = 196.69, ["Neon"] = 133.88, ["Neon|Ride"] = 226.38, ["Neon|Fly|Ride"] = 544.69, ["Mega"] = 550.26, ["Mega|Ride"] = 603.75, ["Mega|Fly|Ride"] = 654.28}},
    ["rbxassetid://133131190079833"] = {name = "Oakee", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Mega"] = 19.07, ["Mega|Ride"] = 100.43}},
    ["rbxassetid://79856043024325"] = {name = "Chestnut Glyptodon", prices = {["default"] = 2.1, ["Neon"] = 3.94, ["Mega"] = 15.43, ["Mega|Ride"] = 127.07, ["Mega|Fly|Ride"] = 367.38}},
    ["rbxassetid://12720028898"] = {name = "Hare", prices = {["default"] = 122.73, ["Fly"] = 152.43, ["Ride"] = 160.12, ["Fly|Ride"] = 210, ["Neon"] = 472.5, ["Neon|Ride"] = 542.39, ["Neon|Fly|Ride"] = 567.35, ["Mega"] = 2119.5, ["Mega|Ride"] = 2007.29, ["Mega|Fly|Ride"] = 1837.5}},
    ["rbxassetid://16897788024"] = {name = "Capuchin Monkey", prices = {["default"] = 2.1, ["Fly"] = 61.74, ["Ride"] = 28.53, ["Fly|Ride"] = 152.43, ["Neon"] = 6.57, ["Neon|Ride"] = 30.9, ["Neon|Fly|Ride"] = 141.88, ["Mega"] = 95.82, ["Mega|Ride"] = 156.71, ["Mega|Fly|Ride"] = 243.44}},
    ["rbxassetid://121639546210522"] = {name = "Amber Butterfly", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Fly|Ride"] = 86.62, ["Neon"] = 3.93, ["Neon|Ride"] = 27.54, ["Neon|Fly|Ride"] = 105.88, ["Mega"] = 32.82, ["Mega|Fly"] = 76.23, ["Mega|Ride"] = 101.61, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://79005166120532"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 19.06, ["Neon"] = 3.94, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 21.19, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 26.25, ["Mega|Ride"] = 62.26, ["Mega|Fly|Ride"] = 272.62}},
    ["rbxassetid://138741319376538"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 144.38, ["Ride"] = 91.87, ["Neon"] = 3.86, ["Neon|Ride"] = 70.95, ["Mega"] = 37.07, ["Mega|Ride"] = 262.5}},
    ["rbxassetid://133558151150234"] = {name = "Black Widow", prices = {["default"] = 24.94, ["Ride"] = 86.81, ["Fly|Ride"] = 141.84, ["Neon"] = 299.25, ["Neon|Ride"] = 312.33, ["Neon|Fly|Ride"] = 695.63, ["Mega"] = 675.7, ["Mega|Ride"] = 1053.41, ["Mega|Fly|Ride"] = 846.97}},
    ["rbxassetid://122945704087152"] = {name = "Chilling Spider", prices = {["default"] = 2.1, ["Ride"] = 42, ["Neon"] = 13.13, ["Neon|Ride"] = 75.81, ["Neon|Fly|Ride"] = 451.5, ["Mega"] = 119.17, ["Mega|Ride"] = 121.72}},
    ["rbxassetid://1373237029"] = {name = "Big Head Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://2657668946"] = {name = "Cure All Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://1373237971"] = {name = "Grow Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4315743582"] = {name = "Honey Badger", prices = {["default"] = 301.87, ["Ride"] = 341.25, ["Fly|Ride"] = 477.75, ["Neon"] = 1765.47, ["Neon|Ride"] = 1903.13, ["Neon|Fly|Ride"] = 3176.08, ["Mega|Fly|Ride"] = 3543.75}},
    ["rbxassetid://1373208271"] = {name = "Hyperspeed Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4047157976"] = {name = "Fly Potion", prices = {["default"] = 70.33}},
    ["rbxassetid://3342628435"] = {name = "Ride Potion", prices = {["default"] = 36.75}},
    ["rbxassetid://1509389697"] = {name = "Adopt Me Boy Scooter", prices = {["default"] = 20.98}},
    ["rbxassetid://1509384540"] = {name = "Adopt Me Girl Scooter", prices = {["default"] = 20.37}},
    ["rbxassetid://1256627798"] = {name = "Adopt Me Snowboard 1", prices = {["default"] = 72.19}},
    ["rbxassetid://1256627585"] = {name = "Adopt Me Snowboard 2", prices = {["default"] = 59.07}},
    ["rbxassetid://2782643682"] = {name = "Axel", prices = {["default"] = 5.24}},
    ["rbxassetid://3009779146"] = {name = "Banana Car", prices = {["default"] = 5.25}},
    ["rbxassetid://1306904296"] = {name = "Bathtub", prices = {["default"] = 214.39}},
    ["rbxassetid://1307341557"] = {name = "Bethink Skateboard", prices = {["default"] = 10.49}},
    ["rbxassetid://908269395"] = {name = "Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://1509319125"] = {name = "Black Scooter", prices = {["default"] = 43.32}},
    ["rbxassetid://1306898658"] = {name = "Black Skateboard", prices = {["default"] = 7.86}},
    ["rbxassetid://1256625297"] = {name = "Black Snowboard", prices = {["default"] = 7.8}},
    ["rbxassetid://1266478264"] = {name = "Blue Neon Snowboard", prices = {["default"] = 918.75}},
    ["rbxassetid://4800244517"] = {name = "Blue Rider", prices = {["default"] = 2.1}},
    ["rbxassetid://1509318734"] = {name = "Blue Scooter", prices = {["default"] = 7.88}},
    ["rbxassetid://1306898360"] = {name = "Blue Skateboard", prices = {["default"] = 10.18}},
    ["rbxassetid://1256625905"] = {name = "Blue Snowboard", prices = {["default"] = 10.19}},
    ["rbxassetid://7165481985"] = {name = "Bubble Car", prices = {["default"] = 4.66}},
    ["rbxassetid://12115176522"] = {name = "Toxic Barrel", prices = {["default"] = 13.01}},
    ["rbxassetid://2657667116"] = {name = "Bunny Carriage", prices = {["default"] = 1260}},
    ["rbxassetid://6475610034"] = {name = "Butterfly Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264167"] = {name = "Camper Van", prices = {["default"] = 2.1}},
    ["rbxassetid://2758237053"] = {name = "Car", prices = {["default"] = 2.1}},
    ["rbxassetid://14465252948"] = {name = "Super Jetpack", prices = {["default"] = 656.24}},
    ["rbxassetid://4754697599"] = {name = "Choo Choo Train", prices = {["default"] = 5.25}},
    ["rbxassetid://2408035766"] = {name = "Cloud", prices = {["default"] = 1267.88}},
    ["rbxassetid://5057099424"] = {name = "Clown Car", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099515"] = {name = "Clown Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2860616529"] = {name = "Convertible", prices = {["default"] = 57.75}},
    ["rbxassetid://4470750671"] = {name = "Cookie Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8203695278"] = {name = "Snowmobile", prices = {["default"] = 5.92}},
    ["rbxassetid://8243269978"] = {name = "Zamboni", prices = {["default"] = 2.1}},
    ["rbxassetid://1509385561"] = {name = "Cupcake Scooter", prices = {["default"] = 14.44}},
    ["rbxassetid://4822522305"] = {name = "Daisy Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8517689681"] = {name = "Landsailer", prices = {["default"] = 2.1}},
    ["rbxassetid://8566306089"] = {name = "Trireme", prices = {["default"] = 2.1}},
    ["rbxassetid://6504033614"] = {name = "Dino Truck", prices = {["default"] = 3.78}},
    ["rbxassetid://1512774745"] = {name = "Doge Scooter", prices = {["default"] = 23.63}},
    ["rbxassetid://1307341942"] = {name = "Doge Skateboard", prices = {["default"] = 39.22}},
    ["rbxassetid://3486906742"] = {name = "Dogmobile", prices = {["default"] = 44.63}},
    ["rbxassetid://2880427418"] = {name = "Donut Cycle", prices = {["default"] = 24.75}},
    ["rbxassetid://3486907843"] = {name = "Donut Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2782643731"] = {name = "Douglas", prices = {["default"] = 10.49}},
    ["rbxassetid://1509391407"] = {name = "Duck Scooter", prices = {["default"] = 32.48}},
    ["rbxassetid://9291032374"] = {name = "Egg Delivery Machine", prices = {["default"] = 5.8}},
    ["rbxassetid://1509377123"] = {name = "Emoji Scooter", prices = {["default"] = 18.24}},
    ["rbxassetid://9973767611"] = {name = "Harvest Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://9973768669"] = {name = "Tractor", prices = {["default"] = 2.1}},
    ["rbxassetid://1307341332"] = {name = "Fidget Skateboard", prices = {["default"] = 13.13}},
    ["rbxassetid://1306904101"] = {name = "Fissy Skateboard", prices = {["default"] = 28.01}},
    ["rbxassetid://4823285384"] = {name = "Flower Wagon", prices = {["default"] = 6.57}},
    ["rbxassetid://7475653998"] = {name = "Fossil Paw Helicopter", prices = {["default"] = 2.61}},
    ["rbxassetid://9406027381"] = {name = "Starter Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://6475609765"] = {name = "Futuristic Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291832"] = {name = "Ghost Vehicle", prices = {["default"] = 1482.18}},
    ["rbxassetid://10905638416"] = {name = "Ancient Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760422"] = {name = "Bat Face Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://10919870588"] = {name = "Dapper Friend Carrier", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760559"] = {name = "Dirt Bike Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10967588257"] = {name = "Hot Tub Muscle Car", prices = {["default"] = 77.44}},
    ["rbxassetid://10905207734"] = {name = "Soapy Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9037078630"] = {name = "Horse And Carriage", prices = {["default"] = 221.82}},
    ["rbxassetid://10913434990"] = {name = "Unstable Triangle Car", prices = {["default"] = 6.5}},
    ["rbxassetid://8979306571"] = {name = "Wizard Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1512770654"] = {name = "Glass Scooter", prices = {["default"] = 8.27}},
    ["rbxassetid://1306903971"] = {name = "Glass Skateboard", prices = {["default"] = 9.08}},
    ["rbxassetid://1256627375"] = {name = "Glass Snowboard", prices = {["default"] = 41.96}},
    ["rbxassetid://1064481531"] = {name = "GoKart", prices = {["default"] = 164.06}},
    ["rbxassetid://1509326491"] = {name = "Gold Scooter", prices = {["default"] = 8.9}},
    ["rbxassetid://1306902802"] = {name = "Gold Skateboard", prices = {["default"] = 9.91}},
    ["rbxassetid://1265129435"] = {name = "Gold Snowboard", prices = {["default"] = 565.35}},
    ["rbxassetid://12519249137"] = {name = "Bumper Car", prices = {["default"] = 2.1}},
    ["rbxassetid://12519249424"] = {name = "Circus Ball Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265134428"] = {name = "Green Neon Snowboard", prices = {["default"] = 11378.28}},
    ["rbxassetid://7839195952"] = {name = "Halloween Black Ponycycle", prices = {["default"] = 14.44}},
    ["rbxassetid://11119263404"] = {name = "Headless Horseman's Biplane", prices = {["default"] = 3.93}},
    ["rbxassetid://10920073281"] = {name = "Throwing Knife Target", prices = {["default"] = 2.1}},
    ["rbxassetid://10920073157"] = {name = "Shadow Rider", prices = {["default"] = 14.44}},
    ["rbxassetid://11125166616"] = {name = "Unicorn Zombie Ponycycle", prices = {["default"] = 7.88}},
    ["rbxassetid://2848331544"] = {name = "Heart Hoverboard", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670919"] = {name = "Horse Cycle", prices = {["default"] = 304.5}},
    ["rbxassetid://3163531592"] = {name = "Traveling House", prices = {["default"] = 22.32}},
    ["rbxassetid://4382798606"] = {name = "Hoverboard", prices = {["default"] = 6.57}},
    ["rbxassetid://6475613264"] = {name = "Hovercar", prices = {["default"] = 3.94}},
    ["rbxassetid://4797807001"] = {name = "Human Bubble", prices = {["default"] = 2.1}},
    ["rbxassetid://4588192578"] = {name = "Ice Cream Truck", prices = {["default"] = 16.56}},
    ["rbxassetid://4470749585"] = {name = "Ice Queen Sleigh", prices = {["default"] = 2.1}},
    ["rbxassetid://1509333762"] = {name = "Ice Scooter", prices = {["default"] = 9.19}},
    ["rbxassetid://1265129203"] = {name = "Ice Snowboard", prices = {["default"] = 705.1}},
    ["rbxassetid://6504033516"] = {name = "Imagination Box", prices = {["default"] = 2.1}},
    ["rbxassetid://10619155042"] = {name = "Street Racer", prices = {["default"] = 15.73}},
    ["rbxassetid://2749267159"] = {name = "Limo", prices = {["default"] = 2.1}},
    ["rbxassetid://8665606953"] = {name = "Dragon Train", prices = {["default"] = 91.87}},
    ["rbxassetid://11758583286"] = {name = "Crescent Moon Car", prices = {["default"] = 217.88}},
    ["rbxassetid://6276452323"] = {name = "Lunar Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://7165482478"] = {name = "Magical Girl Car", prices = {["default"] = 7.24}},
    ["rbxassetid://7368045552"] = {name = "Magical Princess Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1306902978"] = {name = "Melon Skateboard", prices = {["default"] = 23.16}},
    ["rbxassetid://3009779540"] = {name = "Monocycle", prices = {["default"] = 37.07}},
    ["rbxassetid://1512742703"] = {name = "Mono-Moped", prices = {["default"] = 65.62}},
    ["rbxassetid://2758236960"] = {name = "Moped", prices = {["default"] = 21}},
    ["rbxassetid://2758237011"] = {name = "Motorcycle", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264226"] = {name = "Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://1306911569"] = {name = "Neon Black Skateboard", prices = {["default"] = 1062.85}},
    ["rbxassetid://1509338320"] = {name = "Neon Blue Scooter", prices = {["default"] = 42}},
    ["rbxassetid://1306907175"] = {name = "Neon Blue Skateboard", prices = {["default"] = 81.38}},
    ["rbxassetid://1509342200"] = {name = "Neon Green Scooter", prices = {["default"] = 31.5}},
    ["rbxassetid://1306907671"] = {name = "Neon Green Skateboard", prices = {["default"] = 32.8}},
    ["rbxassetid://1509338451"] = {name = "Neon Orange Scooter", prices = {["default"] = 23.63}},
    ["rbxassetid://1306907450"] = {name = "Neon Orange Skateboard", prices = {["default"] = 24.68}},
    ["rbxassetid://1509339156"] = {name = "Neon Pink Scooter", prices = {["default"] = 135.53}},
    ["rbxassetid://1306911771"] = {name = "Neon Pink Skateboard", prices = {["default"] = 228.37}},
    ["rbxassetid://1509341495"] = {name = "Neon Red Scooter", prices = {["default"] = 28.27}},
    ["rbxassetid://1306907886"] = {name = "Neon Red Skateboard", prices = {["default"] = 32.82}},
    ["rbxassetid://1256625563"] = {name = "Orange Neon Snowboard", prices = {["default"] = 35.44}},
    ["rbxassetid://1509340494"] = {name = "Neon White Scooter", prices = {["default"] = 43.32}},
    ["rbxassetid://1309919907"] = {name = "Neon White Skateboard", prices = {["default"] = 63.67}},
    ["rbxassetid://2860616613"] = {name = "Offroader", prices = {["default"] = 2.1}},
    ["rbxassetid://1265130049"] = {name = "Pink Neon Snowboard", prices = {["default"] = 5197.5}},
    ["rbxassetid://1509329807"] = {name = "Pink Scooter", prices = {["default"] = 4.87}},
    ["rbxassetid://1306898507"] = {name = "Pink Skateboard", prices = {["default"] = 7.76}},
    ["rbxassetid://4361545125"] = {name = "Pizza Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://7368040075"] = {name = "Plant Powered Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9837424665"] = {name = "Rainbow Trail Magic Carpet", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601262"] = {name = "Prince Carriage", prices = {["default"] = 5.18}},
    ["rbxassetid://2854601314"] = {name = "Princess Carriage", prices = {["default"] = 24.68}},
    ["rbxassetid://4115248893"] = {name = "Pumpkin Carriage", prices = {["default"] = 82.59}},
    ["rbxassetid://7475654312"] = {name = "Racing Monoplane", prices = {["default"] = 2.1}},
    ["rbxassetid://10967874847"] = {name = "Galleon", prices = {["default"] = 11.34}},
    ["rbxassetid://10967808228"] = {name = "Old Sail Boat", prices = {["default"] = 2.63}},
    ["rbxassetid://8481992442"] = {name = "RGB Monster Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992324"] = {name = "RGB UFO", prices = {["default"] = 2.1}},
    ["rbxassetid://5882026006"] = {name = "Ribcage Carriage", prices = {["default"] = 3.94}},
    ["rbxassetid://1265128894"] = {name = "Roblox Snowboard", prices = {["default"] = 590.61}},
    ["rbxassetid://4797807111"] = {name = "Rocket Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://7368052482"] = {name = "Rocket Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://1257419042"] = {name = "Rocket Sled", prices = {["default"] = 1109.52}},
    ["rbxassetid://4564588042"] = {name = "Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601162"] = {name = "Royal Carriage", prices = {["default"] = 11.82}},
    ["rbxassetid://13741294258"] = {name = "Giant Cheetah Mount", prices = {["default"] = 522.38}},
    ["rbxassetid://4470749525"] = {name = "Santa's Sleigh", prices = {["default"] = 3.86}},
    ["rbxassetid://4470749209"] = {name = "Sled", prices = {["default"] = 2.1}},
    ["rbxassetid://9342853829"] = {name = "Snow Plow", prices = {["default"] = 2.63}},
    ["rbxassetid://9343367876"] = {name = "Tundra Exploration Machine", prices = {["default"] = 2.1}},
    ["rbxassetid://1265142495"] = {name = "Snow Snowboard", prices = {["default"] = 317.75}},
    ["rbxassetid://7165482648"] = {name = "Speedboat", prices = {["default"] = 2.1}},
    ["rbxassetid://12719600101"] = {name = "Daisymobile", prices = {["default"] = 30.43}},
    ["rbxassetid://12792507038"] = {name = "Flower Truck", prices = {["default"] = 154.59}},
    ["rbxassetid://12996592162"] = {name = "Lavender Teapot Carriage", prices = {["default"] = 46.71}},
    ["rbxassetid://12917527253"] = {name = "Rabbit Helicopter", prices = {["default"] = 33.78}},
    ["rbxassetid://12996592079"] = {name = "Rose Petal Carriage", prices = {["default"] = 102.41}},
    ["rbxassetid://12996592010"] = {name = "Royal Crown Carriage", prices = {["default"] = 14.44}},
    ["rbxassetid://6504033423"] = {name = "Squirrel Car", prices = {["default"] = 2.1}},
    ["rbxassetid://6798176757"] = {name = "Standard Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://6797010981"] = {name = "Standard Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10224002323"] = {name = "Emperor's Chariot", prices = {["default"] = 10.49}},
    ["rbxassetid://10202931873"] = {name = "Orchid Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://10202932215"] = {name = "Hovercraft", prices = {["default"] = 2.1}},
    ["rbxassetid://10224209770"] = {name = "Planetary Core Car", prices = {["default"] = 2.1}},
    ["rbxassetid://10203332627"] = {name = "Medieval Wagon", prices = {["default"] = 2.1}},
    ["rbxassetid://13607580379"] = {name = "Beach Buggy", prices = {["default"] = 3.15}},
    ["rbxassetid://13683679951"] = {name = "Crabby Cruiser", prices = {["default"] = 18.38}},
    ["rbxassetid://3579315827"] = {name = "Surfboard", prices = {["default"] = 2.1}},
    ["rbxassetid://3186425945"] = {name = "SUV", prices = {["default"] = 8.4}},
    ["rbxassetid://1614139188"] = {name = "Multi-Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8727492188"] = {name = "Black Cab", prices = {["default"] = 3.61}},
    ["rbxassetid://8727477150"] = {name = "Yellow Taxi Cab", prices = {["default"] = 5.25}},
    ["rbxassetid://2783002443"] = {name = "Tiffany", prices = {["default"] = 12.99}},
    ["rbxassetid://3206264796"] = {name = "Tiny Convertible", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671636"] = {name = "Unicorn Cycle", prices = {["default"] = 278.44}},
    ["rbxassetid://3142180107"] = {name = "Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231299"] = {name = "Bicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506670"] = {name = "Family Car", prices = {["default"] = 2.1}},
    ["rbxassetid://8925104785"] = {name = "Gyrocopter", prices = {["default"] = 52.5}},
    ["rbxassetid://8859231666"] = {name = "Classic Helicopter", prices = {["default"] = 2.1}},
    ["rbxassetid://8860682054"] = {name = "Classic Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231811"] = {name = "Motorbike", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506795"] = {name = "Off-Road Car", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506884"] = {name = "Open Top Speeder", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231943"] = {name = "Classic Airplane", prices = {["default"] = 2.1}},
    ["rbxassetid://9108507006"] = {name = "Sports Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8859232022"] = {name = "Tandem Bicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265135075"] = {name = "White Neon Snowboard", prices = {["default"] = 395.96}},
    ["rbxassetid://1509328859"] = {name = "White Scooter", prices = {["default"] = 32.82}},
    ["rbxassetid://1306898856"] = {name = "White Skateboard", prices = {["default"] = 7.77}},
    ["rbxassetid://1256624956"] = {name = "White Snowboard", prices = {["default"] = 7.59}},
    ["rbxassetid://7165482807"] = {name = "Wing Trunk Car", prices = {["default"] = 10.49}},
    ["rbxassetid://8080952782"] = {name = "Festive Deliveries Present Truck", prices = {["default"] = 11.53}},
    ["rbxassetid://8190703270"] = {name = "Festive Deliveries Sleigh", prices = {["default"] = 3.93}},
    ["rbxassetid://7975097837"] = {name = "Festive Ice Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://11697121962"] = {name = "Candy Snowmobile", prices = {["default"] = 2.63}},
    ["rbxassetid://11574949668"] = {name = "Giant Snowball", prices = {["default"] = 36.38}},
    ["rbxassetid://11764928443"] = {name = "Gingerbread Sleigh", prices = {["default"] = 29.9}},
    ["rbxassetid://11706055135"] = {name = "Husky Sled", prices = {["default"] = 14.44}},
    ["rbxassetid://11466900358"] = {name = "Icebreaker Ship", prices = {["default"] = 2.1}},
    ["rbxassetid://11768005537"] = {name = "Ice Plane", prices = {["default"] = 7.76}},
    ["rbxassetid://11706157454"] = {name = "Snowblower Toboggan", prices = {["default"] = 2.1}},
    ["rbxassetid://11582939967"] = {name = "Strawberry Shortcake Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://11582928541"] = {name = "Strawberry Shortcake Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807321"] = {name = "Witch's Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1509321524"] = {name = "Wood Scooter", prices = {["default"] = 10.5}},
    ["rbxassetid://1306899055"] = {name = "Wood Skateboard", prices = {["default"] = 6.57}},
    ["rbxassetid://4361544852"] = {name = "Airplane Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4797806115"] = {name = "Angelic Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4712355837"] = {name = "Astro Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4115251996"] = {name = "Axe Rattle", prices = {["default"] = 3.82}},
    ["rbxassetid://2657667102"] = {name = "Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779116"] = {name = "Balloons", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779170"] = {name = "Banana Plush", prices = {["default"] = 3.89}},
    ["rbxassetid://3009779233"] = {name = "Banana Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248143"] = {name = "Banjo", prices = {["default"] = 4.6}},
    ["rbxassetid://4470749845"] = {name = "Bauble Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468615"] = {name = "Briefcase Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907018"] = {name = "Bubblegum Machine Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046064"] = {name = "Bunny Plush", prices = {["default"] = 3.86}},
    ["rbxassetid://4470749083"] = {name = "Candle", prices = {["default"] = 2.1}},
    ["rbxassetid://6710107927"] = {name = "Candy Cannon", prices = {["default"] = 6168.75}},
    ["rbxassetid://3082046250"] = {name = "Carrot Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035756"] = {name = "Cat Plush", prices = {["default"] = 11.64}},
    ["rbxassetid://3009779289"] = {name = "Caticorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3082047003"] = {name = "Chick Plush", prices = {["default"] = 10.49}},
    ["rbxassetid://3082046215"] = {name = "Chocolate Bunny Balloon", prices = {["default"] = 5.13}},
    ["rbxassetid://1257271764"] = {name = "Christmas Cat Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://1257273388"] = {name = "Christmas Doge Rattle", prices = {["default"] = 14.43}},
    ["rbxassetid://4470749153"] = {name = "Cookie Dough Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://10979219546"] = {name = "Cotton Candy Stand", prices = {["default"] = 5.72}},
    ["rbxassetid://4115248463"] = {name = "Creepy Balloon", prices = {["default"] = 3.89}},
    ["rbxassetid://2408035767"] = {name = "Croc Plush", prices = {["default"] = 5.25}},
    ["rbxassetid://4115248599"] = {name = "Crossbow Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468734"] = {name = "Cymbal Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://4822522594"] = {name = "Dandelion Propeller", prices = {["default"] = 5.01}},
    ["rbxassetid://4797806584"] = {name = "Didgeridoo", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779323"] = {name = "Donut Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3454109877"] = {name = "Donut Throw Toy", prices = {["default"] = 118.13}},
    ["rbxassetid://3486907555"] = {name = "Dragon Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779349"] = {name = "Duck Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046102"] = {name = "Easter Bunny Plush", prices = {["default"] = 19.69}},
    ["rbxassetid://1555803323"] = {name = "Egg Rattle", prices = {["default"] = 3.73}},
    ["rbxassetid://2408051109"] = {name = "Elephant Plush", prices = {["default"] = 3.86}},
    ["rbxassetid://4470750254"] = {name = "Elf Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://2657668953"] = {name = "Elf Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://5882028408"] = {name = "Eyeball Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035763"] = {name = "Fancy Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052395"] = {name = "Fancy Umbrella", prices = {["default"] = 3.86}},
    ["rbxassetid://3009779377"] = {name = "Flower Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291815"] = {name = "Flying Broomstick", prices = {["default"] = 4334.27}},
    ["rbxassetid://3454109803"] = {name = "Football Throw Toy", prices = {["default"] = 57.67}},
    ["rbxassetid://7368042855"] = {name = "Galaxy Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749638"] = {name = "Gift Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://1310513344"] = {name = "Glider", prices = {["default"] = 36.74}},
    ["rbxassetid://6936627177"] = {name = "Golden Maned Unicorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3142180004"] = {name = "Grappling Hook", prices = {["default"] = 2.63}},
    ["rbxassetid://3486907282"] = {name = "Griffin Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://1419098937"] = {name = "Heart Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://1419099271"] = {name = "Heart Plushie", prices = {["default"] = 3.94}},
    ["rbxassetid://2848331436"] = {name = "Heart Rattle", prices = {["default"] = 104.87}},
    ["rbxassetid://2657670910"] = {name = "Horse Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://3818347838"] = {name = "Hotdog Stand", prices = {["default"] = 3.89}},
    ["rbxassetid://4470749277"] = {name = "Ice Club Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779419"] = {name = "Ice Cream Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4361546643"] = {name = "Ice Cream Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749342"] = {name = "Ice Pick Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052390"] = {name = "Inflatable Sword", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051119"] = {name = "Jackhammer", prices = {["default"] = 3.09}},
    ["rbxassetid://3486908136"] = {name = "Kangaroo Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4822522509"] = {name = "Lavender Bundle", prices = {["default"] = 2.1}},
    ["rbxassetid://3523677453"] = {name = "Lemonade Stand", prices = {["default"] = 2.1}},
    ["rbxassetid://6475613071"] = {name = "Lime Slice Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051107"] = {name = "Llama Plush", prices = {["default"] = 7.88}},
    ["rbxassetid://4661940658"] = {name = "Magic House Door", prices = {["default"] = 15.26}},
    ["rbxassetid://3009779472"] = {name = "Marsh Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779496"] = {name = "Marsh Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099190"] = {name = "Monkey Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099046"] = {name = "Monkey Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670913"] = {name = "Noob Balloon", prices = {["default"] = 3.7}},
    ["rbxassetid://3009779607"] = {name = "Octopus Plush", prices = {["default"] = 3.42}},
    ["rbxassetid://4470749788"] = {name = "Ornament Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://7368034465"] = {name = "Pink Cat Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544972"] = {name = "Plunger Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051114"] = {name = "Puppy Plush", prices = {["default"] = 31.5}},
    ["rbxassetid://3082046011"] = {name = "Rabbit Rattle", prices = {["default"] = 2.63}},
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
    ["rbxassetid://2408052387"] = {name = "Squid Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468930"] = {name = "Staff Ingredient", prices = {["default"] = 11.15}},
    ["rbxassetid://6768659222"] = {name = "Standard Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055085"] = {name = "Starpower Wand", prices = {["default"] = 3.89}},
    ["rbxassetid://3009779638"] = {name = "Telescope Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4710374217"] = {name = "Tennis Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4464390422"] = {name = "Turkey Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://3977264097"] = {name = "Unicorn Leash", prices = {["default"] = 3.94}},
    ["rbxassetid://3570154347"] = {name = "Unicorn Plush", prices = {["default"] = 169.31}},
    ["rbxassetid://2408055086"] = {name = "Wooden Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4155284126"] = {name = "Zombie Buffalo Plush", prices = {["default"] = 18.38}},
    ["rbxassetid://4880426741"] = {name = "Adventurer's Hood", prices = {["default"] = 3.65}},
    ["rbxassetid://4880426585"] = {name = "Adventurer's Sword", prices = {["default"] = 11.82}},
    ["rbxassetid://5726048254"] = {name = "Amber Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973461"] = {name = "Angel Wings", prices = {["default"] = 1181.23}},
    ["rbxassetid://6380734633"] = {name = "Antenna", prices = {["default"] = 2.1}},
    ["rbxassetid://4849972567"] = {name = "Aviators", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973554"] = {name = "Bat Wings", prices = {["default"] = 11.68}},
    ["rbxassetid://6380843886"] = {name = "Bee Hive", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734557"] = {name = "Bee Wings", prices = {["default"] = 4.25}},
    ["rbxassetid://4849973352"] = {name = "Beret", prices = {["default"] = 2.1}},
    ["rbxassetid://5881347869"] = {name = "Bewitched Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://5415514537"] = {name = "Black 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415514707"] = {name = "Black Boots", prices = {["default"] = 27.09}},
    ["rbxassetid://5415514845"] = {name = "Black Cozy Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515017"] = {name = "Black Designer Backpack", prices = {["default"] = 12.69}},
    ["rbxassetid://4849975075"] = {name = "Black Fedora", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515284"] = {name = "Black Hightops", prices = {["default"] = 5.25}},
    ["rbxassetid://5415515507"] = {name = "Black Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426690"] = {name = "Black Scarf", prices = {["default"] = 169.41}},
    ["rbxassetid://5415515653"] = {name = "Black Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5444594385"] = {name = "Blue Butterfly Wings", prices = {["default"] = 22.32}},
    ["rbxassetid://4849980085"] = {name = "Blue Cat Ear Headphones", prices = {["default"] = 19.07}},
    ["rbxassetid://5415515800"] = {name = "Blue Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048365"] = {name = "Bone Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426624"] = {name = "Briefcase", prices = {["default"] = 2.1}},
    ["rbxassetid://6706595341"] = {name = "Bunny Ear Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975457"] = {name = "Buttoned Ushanka", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978837"] = {name = "Buzz Off! Skateboard", prices = {["default"] = 5.18}},
    ["rbxassetid://5415516304"] = {name = "Cassette", prices = {["default"] = 3}},
    ["rbxassetid://4849975557"] = {name = "Chef Hat", prices = {["default"] = 24.68}},
    ["rbxassetid://6380734302"] = {name = "Cherry Earrings", prices = {["default"] = 6.78}},
    ["rbxassetid://6706591422"] = {name = "Chick Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://6706592723"] = {name = "Chick Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975633"] = {name = "Chicken Hat", prices = {["default"] = 15.75}},
    ["rbxassetid://4849972658"] = {name = "Clout Goggles", prices = {["default"] = 5.25}},
    ["rbxassetid://4849975702"] = {name = "Conductor Hat", prices = {["default"] = 9.09}},
    ["rbxassetid://4936545219"] = {name = "Cutlass", prices = {["default"] = 2.1}},
    ["rbxassetid://4849972740"] = {name = "Cyborg Shades", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037745"] = {name = "Daisy Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7601648534"] = {name = "Eco Blue Reusable Bottle Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542826699"] = {name = "Eco Blue Solar Panel Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810947"] = {name = "Eco Brown Branch Headphones", prices = {["default"] = 5.13}},
    ["rbxassetid://7542815049"] = {name = "Eco Brown Hiking Backpack", prices = {["default"] = 69.57}},
    ["rbxassetid://7542816175"] = {name = "Eco Green Leaf Afro", prices = {["default"] = 2.1}},
    ["rbxassetid://7542816369"] = {name = "Eco Green Leaf Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810810"] = {name = "Eco Orange Leaf Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542820583"] = {name = "Eco Orange Maple Cape", prices = {["default"] = 5.97}},
    ["rbxassetid://7542810709"] = {name = "Eco Orange Maple Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542817978"] = {name = "Eco Orange Maple Leaf Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://7542823324"] = {name = "Eco Orange Pumpkin Eyepatch", prices = {["default"] = 4.17}},
    ["rbxassetid://7542824283"] = {name = "Eco Orange Pumpkin Pie Wings", prices = {["default"] = 31.01}},
    ["rbxassetid://7542813412"] = {name = "Eco Red Cranberry Branch Wings", prices = {["default"] = 19.67}},
    ["rbxassetid://7542821672"] = {name = "Eco Red Mushroom Hood", prices = {["default"] = 3.94}},
    ["rbxassetid://6706593596"] = {name = "Egg Barrette", prices = {["default"] = 2.1}},
    ["rbxassetid://6706594347"] = {name = "Egg Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4850383048"] = {name = "Elf Hat", prices = {["default"] = 19.69}},
    ["rbxassetid://4849976006"] = {name = "Explorer Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495463"] = {name = "Eyepatch", prices = {["default"] = 10.6}},
    ["rbxassetid://6060998776"] = {name = "Festive Tree Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278462"] = {name = "Firey Aura", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979365"] = {name = "First Aid Bag", prices = {["default"] = 2.1}},
    ["rbxassetid://6437127230"] = {name = "Flower Collar", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734218"] = {name = "Flower Crown", prices = {["default"] = 2.63}},
    ["rbxassetid://5415517076"] = {name = "Flowery Hair Bow", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048455"] = {name = "Forgotten Flower", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734014"] = {name = "Froggy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://6060998635"] = {name = "Fur Boots", prices = {["default"] = 2.5}},
    ["rbxassetid://5415517473"] = {name = "Gold Chain", prices = {["default"] = 104.56}},
    ["rbxassetid://5415517604"] = {name = "Gold Circle Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://5415517745"] = {name = "Gold Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979471"] = {name = "Golden Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730894"] = {name = "Goth Shoes", prices = {["default"] = 107.51}},
    ["rbxassetid://4849976420"] = {name = "Green Lotus", prices = {["default"] = 8.76}},
    ["rbxassetid://7368039312"] = {name = "Growing Flower Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4489907389"] = {name = "Halo", prices = {["default"] = 1518.5}},
    ["rbxassetid://5444594659"] = {name = "Handheld", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976512"] = {name = "Head Chef", prices = {["default"] = 157.5}},
    ["rbxassetid://5067924536"] = {name = "Head Tie", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037642"] = {name = "Headband", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979572"] = {name = "Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521592"] = {name = "Hoop Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991420"] = {name = "Ice Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991330"] = {name = "Ice Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991245"] = {name = "Ice Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973617"] = {name = "Jade Moth Wings", prices = {["default"] = 72.19}},
    ["rbxassetid://4849979214"] = {name = "Jeff's Nametag", prices = {["default"] = 72.17}},
    ["rbxassetid://5415517859"] = {name = "Jetpack", prices = {["default"] = 13.67}},
    ["rbxassetid://5067924626"] = {name = "Kitsune Mask", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973992"] = {name = "Lavender Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730364"] = {name = "Leaf Wings", prices = {["default"] = 3.92}},
    ["rbxassetid://6380730271"] = {name = "Leprechaun Hat", prices = {["default"] = 4.24}},
    ["rbxassetid://4853278902"] = {name = "Luggage", prices = {["default"] = 2.63}},
    ["rbxassetid://5067924890"] = {name = "Monkey King Crown", prices = {["default"] = 30.74}},
    ["rbxassetid://4849977086"] = {name = "Monocle", prices = {["default"] = 6.88}},
    ["rbxassetid://4849979887"] = {name = "Moon Tome", prices = {["default"] = 4.11}},
    ["rbxassetid://4849976759"] = {name = "Morion", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048545"] = {name = "Nautilus Shell Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976912"] = {name = "Ninja Headband", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037449"] = {name = "Orange Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727237"] = {name = "Orange Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977244"] = {name = "Party Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://5415523249"] = {name = "Pearl Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727177"] = {name = "Picnic Basket", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518324"] = {name = "Pink 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518474"] = {name = "Pink Boots", prices = {["default"] = 8.97}},
    ["rbxassetid://5444594884"] = {name = "Pink Butterfly Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979637"] = {name = "Pink Cat Ear Headphones", prices = {["default"] = 50.84}},
    ["rbxassetid://5415518613"] = {name = "Pink Designer Backpack", prices = {["default"] = 19.06}},
    ["rbxassetid://4849972826"] = {name = "Pink Heart Glasses", prices = {["default"] = 75.17}},
    ["rbxassetid://5457768184"] = {name = "Pink Hightops", prices = {["default"] = 2.63}},
    ["rbxassetid://5415518811"] = {name = "Pink Instant Camera", prices = {["default"] = 4.87}},
    ["rbxassetid://4849977427"] = {name = "Pink Lotus", prices = {["default"] = 2.1}},
    ["rbxassetid://5415520296"] = {name = "Pink Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977514"] = {name = "Pirate Hat", prices = {["default"] = 6.34}},
    ["rbxassetid://5444711861"] = {name = "Platinum Tiara", prices = {["default"] = 14.43}},
    ["rbxassetid://4849977607"] = {name = "Propeller Hat", prices = {["default"] = 119.44}},
    ["rbxassetid://4849972928"] = {name = "Purple Heart Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727007"] = {name = "Purple Masquerade Mask", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977695"] = {name = "Purple Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037362"] = {name = "Rain Boots", prices = {["default"] = 70.95}},
    ["rbxassetid://5415520831"] = {name = "Rain Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://7498079214"] = {name = "RB Battles Trophy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977830"] = {name = "Red Beanie", prices = {["default"] = 2.1}},
    ["rbxassetid://6380847814"] = {name = "Red Masquerade Mask", prices = {["default"] = 3.5}},
    ["rbxassetid://5415520972"] = {name = "Red Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521183"] = {name = "Red Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973276"] = {name = "Reindeer Antlers", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495361"] = {name = "Respectful Mustache", prices = {["default"] = 84.41}},
    ["rbxassetid://8151013513"] = {name = "RGB Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978102"] = {name = "Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495425"] = {name = "Ruff", prices = {["default"] = 37.07}},
    ["rbxassetid://4850382817"] = {name = "Santa Hat", prices = {["default"] = 110.23}},
    ["rbxassetid://5881348094"] = {name = "Scythe", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278537"] = {name = "Shadow Aura", prices = {["default"] = 26.25}},
    ["rbxassetid://4849980009"] = {name = "Shadow Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973681"] = {name = "Shadow Wings", prices = {["default"] = 110.25}},
    ["rbxassetid://4849973100"] = {name = "Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521379"] = {name = "Silver Chain", prices = {["default"] = 2.1}},
    ["rbxassetid://4849974099"] = {name = "Skeleton Shell", prices = {["default"] = 2.1}},
    ["rbxassetid://4849974434"] = {name = "Spike Collar", prices = {["default"] = 39.37}},
    ["rbxassetid://6380723429"] = {name = "Strawberry Hat", prices = {["default"] = 61.69}},
    ["rbxassetid://4849975162"] = {name = "Sun Tome", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976090"] = {name = "Sushi Skateboard", prices = {["default"] = 62.99}},
    ["rbxassetid://4849976985"] = {name = "Turtle Shell", prices = {["default"] = 5.25}},
    ["rbxassetid://4849978035"] = {name = "Watermelon Backpack", prices = {["default"] = 5.65}},
    ["rbxassetid://5415522308"] = {name = "White Designer Backpack", prices = {["default"] = 7.88}},
    ["rbxassetid://5415522533"] = {name = "White Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979019"] = {name = "Windup Key", prices = {["default"] = 5.25}},
    ["rbxassetid://4849977314"] = {name = "Witch Hat", prices = {["default"] = 3.3}},
    ["rbxassetid://4849978608"] = {name = "Wizard Hat", prices = {["default"] = 3.23}},
    ["rbxassetid://5415522859"] = {name = "Yellow Designer Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://5415522973"] = {name = "Yellow Instant Camera", prices = {["default"] = 6.45}},
    ["rbxassetid://5415523115"] = {name = "Yellow Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277758"] = {name = "Airplane Stroller", prices = {["default"] = 30.07}},
    ["rbxassetid://2657667120"] = {name = "Baby Basket Stroller", prices = {["default"] = 39.38}},
    ["rbxassetid://2761277454"] = {name = "Balloon Stroller", prices = {["default"] = 3.84}},
    ["rbxassetid://3009779202"] = {name = "Banana Stroller", prices = {["default"] = 3.92}},
    ["rbxassetid://3082046286"] = {name = "Bunny Stroller", prices = {["default"] = 28.58}},
    ["rbxassetid://3009779260"] = {name = "Cannon Stroller", prices = {["default"] = 7.88}},
    ["rbxassetid://3269748269"] = {name = "Car Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6475616233"] = {name = "Catapult Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248341"] = {name = "Cauldron Stroller", prices = {["default"] = 5.25}},
    ["rbxassetid://2408051111"] = {name = "Cradle Stroller", prices = {["default"] = 45.49}},
    ["rbxassetid://4361544460"] = {name = "Crate Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3486905775"] = {name = "Dog House Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1408016951"] = {name = "Double Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1406692267"] = {name = "Droplet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277656"] = {name = "Duck Stroller", prices = {["default"] = 36.75}},
    ["rbxassetid://3082046174"] = {name = "Easter Egg Stroller", prices = {["default"] = 70.14}},
    ["rbxassetid://2761277703"] = {name = "Egg Stroller", prices = {["default"] = 1815.65}},
    ["rbxassetid://4822522123"] = {name = "Flower Stroller", prices = {["default"] = 9.4}},
    ["rbxassetid://3009779395"] = {name = "French Fries Stroller", prices = {["default"] = 7.87}},
    ["rbxassetid://3082046130"] = {name = "Half Egg Stroller", prices = {["default"] = 39.38}},
    ["rbxassetid://3486906113"] = {name = "Hatched Egg Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2848462165"] = {name = "Heart Stroller", prices = {["default"] = 282.69}},
    ["rbxassetid://6475613319"] = {name = "High Heel Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6967530077"] = {name = "Hover Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670917"] = {name = "Ice Cream Stroller", prices = {["default"] = 34.13}},
    ["rbxassetid://3486906383"] = {name = "Kangaroo Stroller", prices = {["default"] = 6.57}},
    ["rbxassetid://7368046225"] = {name = "Lunar Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936630605"] = {name = "Magic Carpet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936629525"] = {name = "Magic Moon Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6309085791"] = {name = "Palanquin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936631399"] = {name = "Pelican Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670918"] = {name = "Pizza Stroller", prices = {["default"] = 10.39}},
    ["rbxassetid://3009779443"] = {name = "Popsicle Stroller", prices = {["default"] = 7.88}},
    ["rbxassetid://6936628317"] = {name = "Princess Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://5882036757"] = {name = "Pumpkin Stroller", prices = {["default"] = 3.94}},
    ["rbxassetid://2408052388"] = {name = "Quad Stroller", prices = {["default"] = 186.31}},
    ["rbxassetid://2408035750"] = {name = "Race Car Stroller", prices = {["default"] = 55.12}},
    ["rbxassetid://6710108407"] = {name = "Rainbow Stroller", prices = {["default"] = 59.85}},
    ["rbxassetid://4470748252"] = {name = "Reindeer Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://8526099597"] = {name = "RGB Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2981204560"] = {name = "Rocket Ship Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://13986982302"] = {name = "Shopping Cart Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936628967"] = {name = "Teacup Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2982964426"] = {name = "Throne Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671637"] = {name = "Trike Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544584"] = {name = "Triple Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277803"] = {name = "Unicorn Stroller", prices = {["default"] = 65.63}},
    ["rbxassetid://2466291803"] = {name = "Vampire Stroller", prices = {["default"] = 102.38}},
    ["rbxassetid://3066606234"] = {name = "Wheelbarrow Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://113061955717247"] = {name = "Admin Abuse Box", prices = {["default"] = 2.1}},
    ["rbxassetid://5888839551"] = {name = "Bat Box", prices = {["default"] = 59.06}},
    ["rbxassetid://4510471983"] = {name = "Golden Gift", prices = {["default"] = 1036.47}},
    ["rbxassetid://5057100696"] = {name = "Monkey Box", prices = {["default"] = 183.64}},
    ["rbxassetid://6240246974"] = {name = "Ox Box", prices = {["default"] = 9.19}},
    ["rbxassetid://5067925110"] = {name = "Premium Monkey Box", prices = {["default"] = 1369.95}},
    ["rbxassetid://4621220017"] = {name = "Rat Box", prices = {["default"] = 524.84}},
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