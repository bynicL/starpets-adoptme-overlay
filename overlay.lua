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
    ["rbxassetid://137637490639925"] = {name = "Royal Mistletroll", prices = {["default"] = 378, ["Fly"] = 846.86, ["Ride"] = 341.25, ["Fly|Ride"] = 551.24, ["Neon"] = 9187.5, ["Neon|Ride"] = 3885, ["Neon|Fly|Ride"] = 1835.55, ["Mega|Fly|Ride"] = 6774.77}},
    ["rbxassetid://140355753768438"] = {name = "Moonbeam Peacock", prices = {["default"] = 389.43, ["Ride"] = 396.06, ["Fly|Ride"] = 609.44, ["Neon|Ride"] = 2047.5, ["Neon|Fly|Ride"] = 2823.18}},
    ["rbxassetid://18117855573"] = {name = "Balloon Unicorn", prices = {["default"] = 7057.41, ["Ride"] = 5906.24, ["Fly|Ride"] = 5629.32, ["Neon|Fly|Ride"] = 21020.67, ["Mega|Fly|Ride"] = 71511.35}},
    ["rbxassetid://75782719698946"] = {name = "Red Dutch Guinea Pig", prices = {["default"] = 102.37, ["Ride"] = 177.19, ["Fly|Ride"] = 271.01, ["Neon"] = 787.5, ["Neon|Ride"] = 780.94, ["Neon|Fly|Ride"] = 931.88, ["Mega|Fly|Ride"] = 4608.97}},
    ["rbxassetid://5067924142"] = {name = "Albino Monkey", prices = {["default"] = 845.25, ["Ride"] = 791.82, ["Fly|Ride"] = 616.88, ["Neon|Fly|Ride"] = 1482.29, ["Mega|Fly|Ride"] = 5118.75}},
    ["rbxassetid://108312620331321"] = {name = "Villain Gibbon", prices = {["default"] = 6.91, ["Ride"] = 33.45, ["Fly|Ride"] = 82.74, ["Neon"] = 34.13, ["Neon|Ride"] = 102.89, ["Neon|Fly|Ride"] = 210.67, ["Mega"] = 223.13, ["Mega|Ride"] = 456.47, ["Mega|Fly|Ride"] = 423.45}},
    ["rbxassetid://17255958862"] = {name = "Alicorn", prices = {["default"] = 2.6, ["Fly"] = 26.17, ["Ride"] = 21, ["Fly|Ride"] = 60.38, ["Neon"] = 19.69, ["Neon|Fly"] = 53.65, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 110.25, ["Mega"] = 131.25, ["Mega|Ride"] = 191.63, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://90170598608675"] = {name = "Moonbeam Butterfly", prices = {["default"] = 87.94, ["Ride"] = 163.04, ["Neon"] = 656.25, ["Neon|Fly"] = 846.97, ["Neon|Ride"] = 833.1, ["Neon|Fly|Ride"] = 1679.94, ["Mega"] = 1835.55, ["Mega|Ride"] = 2488.68, ["Mega|Fly|Ride"] = 1674.05}},
    ["rbxassetid://7126722445"] = {name = "Goldhorn", prices = {["default"] = 24.4, ["Fly"] = 988.71, ["Ride"] = 38.82, ["Fly|Ride"] = 84, ["Neon|Ride"] = 169.39, ["Neon|Fly|Ride"] = 197.97, ["Mega"] = 2100, ["Mega|Ride"] = 721.88, ["Mega|Fly|Ride"] = 737.93}},
    ["rbxassetid://13186021971"] = {name = "Cuddly Candle", prices = {["default"] = 15.74, ["Fly"] = 30.82, ["Ride"] = 28.6, ["Fly|Ride"] = 52.49, ["Neon"] = 184.23, ["Neon|Ride"] = 139.74, ["Neon|Fly|Ride"] = 210, ["Mega|Ride"] = 570.57, ["Mega|Fly|Ride"] = 609.37}},
    ["rbxassetid://14146196672"] = {name = "Gargoyle", prices = {["default"] = 31.48, ["Fly"] = 42.36, ["Ride"] = 38.82, ["Fly|Ride"] = 78.63, ["Neon"] = 274.32, ["Neon|Fly"] = 342.33, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 184.21, ["Mega|Fly|Ride"] = 847.28}},
    ["rbxassetid://129762233626342"] = {name = "Royal Moon Egg", prices = {["default"] = 64.19}},
    ["rbxassetid://89693546199400"] = {name = "Cupid Dragon", prices = {["default"] = 393.75, ["Fly"] = 393.75, ["Ride"] = 446.25, ["Fly|Ride"] = 524.01, ["Neon|Ride"] = 1176.07, ["Neon|Fly|Ride"] = 1378.13, ["Mega|Ride"] = 5021, ["Mega|Fly|Ride"] = 4615.31}},
    ["rbxassetid://8665606875"] = {name = "Dancing Dragon", prices = {["default"] = 89.57, ["Fly"] = 129.94, ["Ride"] = 111.57, ["Fly|Ride"] = 131.25, ["Neon|Ride"] = 565.29, ["Neon|Fly|Ride"] = 545.2, ["Mega|Fly|Ride"] = 2034.38}},
    ["rbxassetid://110411427278536"] = {name = "Huntsman Robin", prices = {["default"] = 2.1, ["Ride"] = 25.41, ["Neon"] = 13.65, ["Neon|Ride"] = 61.41, ["Mega"] = 114.5, ["Mega|Ride"] = 319.7, ["Mega|Fly|Ride"] = 223.86}},
    ["rbxassetid://10925517718"] = {name = "Lava Dragon", prices = {["default"] = 114.19, ["Fly"] = 131.25, ["Ride"] = 104.99, ["Fly|Ride"] = 157.49, ["Neon"] = 500.07, ["Neon|Ride"] = 565.29, ["Neon|Fly|Ride"] = 485.63, ["Mega|Fly|Ride"] = 1811.24}},
    ["rbxassetid://4797806482"] = {name = "Diamond Griffin", prices = {["default"] = 2.1, ["Fly"] = 30.9, ["Ride"] = 17, ["Fly|Ride"] = 38.17, ["Neon"] = 19.09, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 56.44, ["Neon|Fly|Ride"] = 111.57, ["Mega"] = 1019.82, ["Mega|Ride"] = 283.5, ["Mega|Fly|Ride"] = 409.68}},
    ["rbxassetid://122648024705835"] = {name = "Scarebear", prices = {["default"] = 21, ["Fly"] = 78.36, ["Ride"] = 39.38, ["Fly|Ride"] = 102.38, ["Neon"] = 128.62, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 169.39, ["Mega"] = 1100.91, ["Mega|Ride"] = 660.56, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://13104102169"] = {name = "Danger Egg", prices = {["default"] = 39.38}},
    ["rbxassetid://133163961974577"] = {name = "2D Doggy", prices = {["default"] = 57.75, ["Ride"] = 52.5, ["Fly|Ride"] = 393.75, ["Neon"] = 332.45, ["Neon|Fly"] = 423.49, ["Neon|Ride"] = 393.75, ["Mega"] = 2117.13, ["Mega|Ride"] = 1587.85, ["Mega|Fly|Ride"] = 1785}},
    ["rbxassetid://126071806166898"] = {name = "Evil Chick", prices = {["default"] = 9.19, ["Ride"] = 28.88, ["Fly|Ride"] = 140.89, ["Neon"] = 52.5, ["Neon|Ride"] = 99.52, ["Neon|Fly|Ride"] = 273.89, ["Mega"] = 1757.36, ["Mega|Ride"] = 463.66, ["Mega|Fly|Ride"] = 412.13}},
    ["rbxassetid://5721843247"] = {name = "Dodo", prices = {["default"] = 40.24, ["Fly"] = 129.17, ["Ride"] = 55.97, ["Fly|Ride"] = 113.71, ["Neon"] = 853.5, ["Neon|Ride"] = 220.2, ["Neon|Fly|Ride"] = 296.42, ["Mega"] = 1647.69, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://119640582603552"] = {name = "Violet Butterfly", prices = {["default"] = 49.43, ["Ride"] = 89.25, ["Neon"] = 184.83, ["Neon|Fly"] = 1129.64, ["Neon|Ride"] = 282.65, ["Neon|Fly|Ride"] = 367.33, ["Mega"] = 947.43, ["Mega|Ride"] = 912.92, ["Mega|Fly|Ride"] = 1065.84}},
    ["rbxassetid://16088264958"] = {name = "Volcanic Rhino", prices = {["default"] = 17.13, ["Ride"] = 34.13, ["Fly|Ride"] = 103.76, ["Neon"] = 140.39, ["Neon|Ride"] = 338.75, ["Neon|Fly|Ride"] = 351.45, ["Mega"] = 1207.92, ["Mega|Ride"] = 1422.75, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://75251818654427"] = {name = "Apple Owl", prices = {["default"] = 48.27, ["Fly"] = 152.44, ["Ride"] = 62.95, ["Fly|Ride"] = 156.69, ["Neon"] = 157.47, ["Neon|Fly"] = 197.99, ["Neon|Ride"] = 168, ["Neon|Fly|Ride"] = 409.68, ["Mega|Ride"] = 3175.69, ["Mega|Fly|Ride"] = 798.16}},
    ["rbxassetid://3181727433"] = {name = "Dragon", prices = {["default"] = 3.14, ["Fly"] = 19.43, ["Ride"] = 17.07, ["Fly|Ride"] = 41.99, ["Neon"] = 28.61, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 44.63, ["Neon|Fly|Ride"] = 100.96, ["Mega"] = 218.08, ["Mega|Fly"] = 27402.89, ["Mega|Ride"] = 256.01, ["Mega|Fly|Ride"] = 335.99}},
    ["rbxassetid://121496682360324"] = {name = "Sugar Axolotl", prices = {["default"] = 262.44, ["Ride"] = 304.88, ["Fly|Ride"] = 354.77, ["Neon"] = 1369.23, ["Neon|Ride"] = 1691.59, ["Neon|Fly|Ride"] = 1131.38, ["Mega"] = 10585.57, ["Mega|Fly|Ride"] = 5421.94}},
    ["rbxassetid://11694854226"] = {name = "Shetland Pony Light Brown", prices = {["default"] = 10.49, ["Ride"] = 26.25, ["Fly|Ride"] = 91.05, ["Neon"] = 565.35, ["Neon|Ride"] = 98.44}},
    ["rbxassetid://4797806957"] = {name = "Golden Unicorn", prices = {["default"] = 4.87, ["Fly"] = 29.92, ["Ride"] = 19.03, ["Fly|Ride"] = 45.71, ["Neon"] = 62.47, ["Neon|Ride"] = 107.28, ["Neon|Fly|Ride"] = 128.63, ["Mega|Ride"] = 439.32, ["Mega|Fly|Ride"] = 479.14}},
    ["rbxassetid://110822620060051"] = {name = "Frost Phoenix", prices = {["default"] = 62.66, ["Fly"] = 85.32, ["Ride"] = 69.49, ["Fly|Ride"] = 107.33, ["Neon"] = 228.38, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 291.38, ["Mega|Ride"] = 1181.25, ["Mega|Fly|Ride"] = 1016.23}},
    ["rbxassetid://13894724323"] = {name = "Billy Goat", prices = {["default"] = 11.79, ["Ride"] = 37.07, ["Fly|Ride"] = 99.52, ["Neon"] = 70.75, ["Neon|Ride"] = 84.47, ["Neon|Fly|Ride"] = 168.32, ["Mega"] = 656.25, ["Mega|Ride"] = 456.47, ["Mega|Fly|Ride"] = 570.57}},
    ["rbxassetid://123037843357105"] = {name = "Glormy Leo", prices = {["default"] = 162.49, ["Fly"] = 262.5, ["Ride"] = 225.74, ["Fly|Ride"] = 262.37, ["Neon"] = 657.57, ["Neon|Ride"] = 609.2, ["Neon|Fly|Ride"] = 715.32, ["Mega"] = 6351.35, ["Mega|Fly|Ride"] = 2100}},
    ["rbxassetid://12479078933"] = {name = "Southeast Asia Egg", prices = {["default"] = 24.73}},
    ["rbxassetid://122739780018633"] = {name = "Quetzalcoatl", prices = {["default"] = 3.29, ["Fly"] = 23, ["Ride"] = 21.61, ["Fly|Ride"] = 63.52, ["Neon"] = 14.44, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 63.03, ["Neon|Fly|Ride"] = 200.81, ["Mega"] = 138.99, ["Mega|Fly"] = 224.1, ["Mega|Ride"] = 124.69, ["Mega|Fly|Ride"] = 233.63}},
    ["rbxassetid://70953296065239"] = {name = "Frostbite Bear", prices = {["default"] = 293.93, ["Fly"] = 423.45, ["Ride"] = 309.75, ["Fly|Ride"] = 362.04, ["Neon"] = 1673.88, ["Neon|Ride"] = 1378.13, ["Neon|Fly|Ride"] = 1522.28, ["Mega|Ride"] = 51350.97, ["Mega|Fly|Ride"] = 5832.75}},
    ["rbxassetid://14978701948"] = {name = "Scarecrow Crow", prices = {["default"] = 6.56, ["Fly"] = 57.07, ["Ride"] = 21.19, ["Fly|Ride"] = 79.41, ["Neon"] = 65.63, ["Neon|Fly"] = 141.88, ["Neon|Ride"] = 96.11, ["Neon|Fly|Ride"] = 113.29, ["Mega"] = 648.38, ["Mega|Fly"] = 1065.84, ["Mega|Ride"] = 515.52, ["Mega|Fly|Ride"] = 513.21}},
    ["rbxassetid://11191341630"] = {name = "Jousting Horse", prices = {["default"] = 89.12, ["Ride"] = 105, ["Fly|Ride"] = 194.03, ["Neon"] = 477.48, ["Neon|Ride"] = 472.5, ["Neon|Fly|Ride"] = 539.44, ["Mega|Ride"] = 2242.04, ["Mega|Fly|Ride"] = 2031.8}},
    ["rbxassetid://76801905892592"] = {name = "Royal Aztec Egg", prices = {["default"] = 43.32}},
    ["rbxassetid://98801943598121"] = {name = "Priceless Shrimp", prices = {["default"] = 17.13, ["Ride"] = 70.94, ["Fly|Ride"] = 262.5, ["Neon"] = 142.91, ["Neon|Ride"] = 209.61, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 704.26, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 706.07}},
    ["rbxassetid://95214789806437"] = {name = "Aztec Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://18515755354"] = {name = "Cheetah", prices = {["default"] = 153.57, ["Ride"] = 157.5, ["Fly|Ride"] = 264.66, ["Neon"] = 423.49, ["Neon|Ride"] = 711.38, ["Neon|Fly|Ride"] = 587.97, ["Mega|Fly|Ride"] = 2352}},
    ["rbxassetid://18117855114"] = {name = "Corn Doggo", prices = {["default"] = 124.69, ["Fly"] = 211.74, ["Ride"] = 149.88, ["Fly|Ride"] = 229.69, ["Neon"] = 547.71, ["Neon|Ride"] = 451.5, ["Neon|Fly|Ride"] = 774.38, ["Mega"] = 1714.88, ["Mega|Fly|Ride"] = 1450.32}},
    ["rbxassetid://8972175010"] = {name = "Woodland Egg", prices = {["default"] = 47.31}},
    ["rbxassetid://3710823011"] = {name = "Golden Penguin", prices = {["default"] = 49.87, ["Fly"] = 91.31, ["Ride"] = 45.94, ["Fly|Ride"] = 70.94, ["Neon"] = 456.42, ["Neon|Ride"] = 409.68, ["Neon|Fly|Ride"] = 341.25, ["Mega"] = 4234.25, ["Mega|Fly|Ride"] = 1376.13}},
    ["rbxassetid://136490701345923"] = {name = "Glormy Crab", prices = {["default"] = 3.84, ["Fly"] = 52.52, ["Ride"] = 24.73, ["Fly|Ride"] = 141.87, ["Neon"] = 21.7, ["Neon|Fly"] = 197.97, ["Neon|Ride"] = 136.96, ["Neon|Fly|Ride"] = 211.74, ["Mega"] = 190.32, ["Mega|Fly"] = 373.16, ["Mega|Ride"] = 164.07, ["Mega|Fly|Ride"] = 319.54}},
    ["rbxassetid://14782580581"] = {name = "Vampire Dragon", prices = {["default"] = 313.69, ["Fly"] = 295.32, ["Ride"] = 301.88, ["Fly|Ride"] = 377.88, ["Neon|Ride"] = 1279.69, ["Neon|Fly|Ride"] = 1530.68, ["Mega|Fly"] = 4966.76, ["Mega|Fly|Ride"] = 4956}},
    ["rbxassetid://88405494856204"] = {name = "Solaris", prices = {["default"] = 58.93, ["Fly"] = 108.94, ["Ride"] = 68.25, ["Fly|Ride"] = 103.69, ["Neon"] = 280.87, ["Neon|Fly"] = 304.66, ["Neon|Ride"] = 264.68, ["Neon|Fly|Ride"] = 282.65, ["Mega"] = 2117.13, ["Mega|Fly|Ride"] = 1643.24}},
    ["rbxassetid://84468510887759"] = {name = "Orchid Butterfly", prices = {["default"] = 2622.64, ["Ride"] = 3098.91, ["Fly|Ride"] = 2454.38, ["Neon"] = 15214.31, ["Neon|Fly|Ride"] = 15062.96}},
    ["rbxassetid://11109286837"] = {name = "Lava Wolf", prices = {["default"] = 26.24, ["Fly"] = 141.87, ["Ride"] = 46.59, ["Fly|Ride"] = 100.45, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 296.42, ["Mega"] = 1905.42, ["Mega|Ride"] = 1890.59, ["Mega|Fly|Ride"] = 1239.58}},
    ["rbxassetid://12403863809"] = {name = "Albino Gorilla", prices = {["default"] = 99.45, ["Ride"] = 71.03, ["Fly|Ride"] = 154.88, ["Neon"] = 656.25, ["Neon|Ride"] = 412.85, ["Neon|Fly|Ride"] = 591.11, ["Mega"] = 6351.35, ["Mega|Fly|Ride"] = 2953.13}},
    ["rbxassetid://6060988121"] = {name = "Snow Owl", prices = {["default"] = 18.36, ["Fly"] = 36.74, ["Ride"] = 35.85, ["Fly|Ride"] = 94.5, ["Neon"] = 156.87, ["Neon|Fly"] = 168.89, ["Neon|Ride"] = 122.11, ["Neon|Fly|Ride"] = 195.45, ["Mega"] = 846.86, ["Mega|Ride"] = 724.63, ["Mega|Fly|Ride"] = 857.07}},
    ["rbxassetid://112630556645658"] = {name = "Moon Egg", prices = {["default"] = 7.59}},
    ["rbxassetid://10357473556"] = {name = "Golden Chow-Chow", prices = {["default"] = 59.74, ["Ride"] = 86.63, ["Fly|Ride"] = 131.25, ["Neon"] = 282.69, ["Neon|Ride"] = 359.93, ["Neon|Fly|Ride"] = 422.38, ["Mega|Fly|Ride"] = 2794.6}},
    ["rbxassetid://5721843384"] = {name = "Fossil Egg", prices = {["default"] = 38.59}},
    ["rbxassetid://92775688228060"] = {name = "Papa Moose", prices = {["default"] = 210, ["Ride"] = 315.47, ["Fly|Ride"] = 341.25, ["Neon"] = 1036.47, ["Neon|Ride"] = 1256.52, ["Neon|Fly|Ride"] = 1046.93, ["Mega|Fly|Ride"] = 5775}},
    ["rbxassetid://12479991588"] = {name = "Frost Unicorn", prices = {["default"] = 579.04, ["Ride"] = 509.25, ["Fly|Ride"] = 551.25, ["Neon|Ride"] = 2131.64, ["Neon|Fly|Ride"] = 2300.82, ["Mega|Fly|Ride"] = 6825.58}},
    ["rbxassetid://9661880325"] = {name = "Zodiac Minion Egg", prices = {["default"] = 6.04}},
    ["rbxassetid://7126719832"] = {name = "Phoenix", prices = {["default"] = 23.15, ["Fly"] = 51.95, ["Ride"] = 42, ["Fly|Ride"] = 66.94, ["Neon"] = 211.76, ["Neon|Fly"] = 304.66, ["Neon|Ride"] = 159, ["Neon|Fly|Ride"] = 181.13, ["Mega|Ride"] = 853.13, ["Mega|Fly|Ride"] = 801.75}},
    ["rbxassetid://119386690822810"] = {name = "Royal Fairytale Egg", prices = {["default"] = 10.39}},
    ["rbxassetid://4440866299"] = {name = "Crow", prices = {["default"] = 5250, ["Fly"] = 5250, ["Fly|Ride"] = 5250, ["Neon|Fly|Ride"] = 11417.44, ["Mega|Fly|Ride"] = 40473.57}},
    ["rbxassetid://4797806531"] = {name = "Diamond Unicorn", prices = {["default"] = 11.8, ["Fly"] = 52.95, ["Ride"] = 26.25, ["Fly|Ride"] = 53.43, ["Neon"] = 137.26, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 230.35, ["Mega"] = 1270.28, ["Mega|Ride"] = 496.41, ["Mega|Fly|Ride"] = 598.26}},
    ["rbxassetid://88817325500927"] = {name = "Kraken", prices = {["default"] = 12.59, ["Fly"] = 79.41, ["Ride"] = 27.57, ["Fly|Ride"] = 105.6, ["Neon"] = 108, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 846.86, ["Mega|Ride"] = 422.57, ["Mega|Fly|Ride"] = 548.35}},
    ["rbxassetid://9490243442"] = {name = "Diamond King Penguin", prices = {["default"] = 62.08, ["Fly"] = 94.5, ["Ride"] = 85.32, ["Fly|Ride"] = 142.58, ["Neon|Ride"] = 519.77, ["Neon|Fly|Ride"] = 577.55, ["Mega|Fly|Ride"] = 3530.3}},
    ["rbxassetid://107787284008278"] = {name = "Primal Kaijunior", prices = {["default"] = 7.86, ["Ride"] = 24.94, ["Fly|Ride"] = 141.87, ["Neon"] = 105.89, ["Neon|Ride"] = 113.29, ["Neon|Fly|Ride"] = 304.69, ["Mega"] = 420, ["Mega|Ride"] = 542.07, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://4506837037"] = {name = "Arctic Reindeer", prices = {["default"] = 1903.13, ["Fly"] = 2471.44, ["Ride"] = 1754.16, ["Fly|Ride"] = 1798.13, ["Neon|Fly|Ride"] = 4128.38, ["Mega|Fly|Ride"] = 10290.67}},
    ["rbxassetid://4184878149"] = {name = "Bat Dragon", prices = {["default"] = 34987.12, ["Fly"] = 33172.22, ["Ride"] = 30187.5, ["Fly|Ride"] = 21656.25, ["Neon|Ride"] = 65625, ["Neon|Fly|Ride"] = 62998.95, ["Mega"] = 210000, ["Mega|Fly|Ride"] = 191552.08}},
    ["rbxassetid://118641789458122"] = {name = "Gilded Snake", prices = {["default"] = 13.12, ["Ride"] = 52.5, ["Fly|Ride"] = 211.74, ["Neon"] = 189.52, ["Neon|Ride"] = 144.38, ["Neon|Fly|Ride"] = 295.32, ["Mega"] = 1412.13, ["Mega|Ride"] = 867.27, ["Mega|Fly|Ride"] = 954.84}},
    ["rbxassetid://71844856693163"] = {name = "Purrowl", prices = {["default"] = 2.1, ["Fly"] = 51.19, ["Ride"] = 29.69, ["Fly|Ride"] = 121.64, ["Neon"] = 10.5, ["Neon|Ride"] = 48.13, ["Neon|Fly|Ride"] = 105, ["Mega"] = 103.69, ["Mega|Ride"] = 177.19, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://7195311687"] = {name = "Mythic Egg", prices = {["default"] = 18.38}},
    ["rbxassetid://102330087609546"] = {name = "Fire Mare", prices = {["default"] = 3.86, ["Ride"] = 32.74, ["Fly|Ride"] = 105, ["Neon"] = 45.65, ["Neon|Ride"] = 52.36, ["Neon|Fly|Ride"] = 177.18, ["Mega"] = 253.16, ["Mega|Fly"] = 656.25, ["Mega|Ride"] = 270.9, ["Mega|Fly|Ride"] = 385.88}},
    ["rbxassetid://16659215347"] = {name = "Candyfloss Chick", prices = {["default"] = 1017.68, ["Ride"] = 962.34, ["Fly|Ride"] = 1064.73, ["Neon|Fly|Ride"] = 2754.94, ["Mega|Fly|Ride"] = 10346.66}},
    ["rbxassetid://9281950769"] = {name = "Sugar Glider", prices = {["default"] = 1181.25, ["Ride"] = 1181.25, ["Fly|Ride"] = 1181.25, ["Neon|Fly|Ride"] = 4233.17, ["Mega|Fly|Ride"] = 15225}},
    ["rbxassetid://15485137935"] = {name = "Fleur De Ice", prices = {["default"] = 11.8, ["Fly"] = 52.52, ["Ride"] = 31.77, ["Fly|Ride"] = 72.19, ["Neon"] = 68.25, ["Neon|Ride"] = 91.31, ["Neon|Fly|Ride"] = 189.5, ["Mega"] = 456.47, ["Mega|Ride"] = 459.37, ["Mega|Fly|Ride"] = 494.36}},
    ["rbxassetid://6498256269"] = {name = "Ocean Egg", prices = {["default"] = 24.94}},
    ["rbxassetid://8704877940"] = {name = "Lavender Dragon", prices = {["default"] = 59.01, ["Fly"] = 91.6, ["Ride"] = 72.19, ["Fly|Ride"] = 131.25, ["Neon"] = 419.91, ["Neon|Ride"] = 403.98, ["Neon|Fly|Ride"] = 412.85, ["Mega|Fly|Ride"] = 10346.66}},
    ["rbxassetid://13685038182"] = {name = "Leviathan", prices = {["default"] = 56.85, ["Ride"] = 91.88, ["Fly|Ride"] = 160.92, ["Neon"] = 450.19, ["Neon|Ride"] = 536.34, ["Neon|Fly|Ride"] = 520.83, ["Mega|Fly|Ride"] = 1947.75}},
    ["rbxassetid://4797806358"] = {name = "Diamond Dragon", prices = {["default"] = 3.92, ["Fly"] = 49.88, ["Ride"] = 18.38, ["Fly|Ride"] = 44.63, ["Neon"] = 39.38, ["Neon|Ride"] = 76.47, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 367.33, ["Mega|Fly|Ride"] = 609.37}},
    ["rbxassetid://5862774327"] = {name = "Cerberus", prices = {["default"] = 63.67, ["Fly"] = 70.71, ["Ride"] = 65.63, ["Fly|Ride"] = 111.45, ["Neon|Ride"] = 315.51, ["Neon|Fly|Ride"] = 328.13, ["Mega|Fly|Ride"] = 1041.03}},
    ["rbxassetid://74012786571707"] = {name = "Three Blind Mice", prices = {["default"] = 2.1, ["Ride"] = 31.05, ["Fly|Ride"] = 82.18, ["Neon"] = 31.18, ["Neon|Ride"] = 141.87, ["Neon|Fly|Ride"] = 124.89, ["Mega"] = 127.03, ["Mega|Ride"] = 265.49, ["Mega|Fly|Ride"] = 618.52}},
    ["rbxassetid://15931348363"] = {name = "Criosphinx", prices = {["default"] = 11.12, ["Fly"] = 22.84, ["Ride"] = 33.89, ["Fly|Ride"] = 95.82, ["Neon"] = 44.56, ["Neon|Ride"] = 63.52, ["Neon|Fly|Ride"] = 173.25, ["Mega"] = 1050, ["Mega|Fly|Ride"] = 409.5}},
    ["rbxassetid://118278167134251"] = {name = "Influencer Gibbon", prices = {["default"] = 17.07, ["Ride"] = 42.36, ["Fly|Ride"] = 213.94, ["Neon"] = 131.25, ["Neon|Ride"] = 154.56, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 627.33, ["Mega|Ride"] = 557.87, ["Mega|Fly|Ride"] = 635.15}},
    ["rbxassetid://17059982206"] = {name = "Dimorphodon", prices = {["default"] = 14.21, ["Fly"] = 84.71, ["Ride"] = 40.69, ["Fly|Ride"] = 73.31, ["Neon"] = 127.07, ["Neon|Ride"] = 70.94, ["Neon|Fly|Ride"] = 233.96, ["Mega|Fly|Ride"] = 529.29}},
    ["rbxassetid://119212313534429"] = {name = "Giant Panda", prices = {["default"] = 6774.77, ["Ride"] = 5570.25, ["Fly|Ride"] = 5709.38, ["Neon"] = 35290.23, ["Neon|Fly|Ride"] = 24132.97}},
    ["rbxassetid://6060998707"] = {name = "Frost Fury", prices = {["default"] = 237.62, ["Fly"] = 236.25, ["Ride"] = 196.88, ["Fly|Ride"] = 276.94, ["Neon"] = 656.25, ["Neon|Fly|Ride"] = 597.19, ["Mega|Fly|Ride"] = 1704.94}},
    ["rbxassetid://88882779021298"] = {name = "Kitty Bat", prices = {["default"] = 17.48, ["Fly"] = 53.67, ["Ride"] = 49.88, ["Fly|Ride"] = 102.74, ["Neon"] = 68.25, ["Neon|Fly"] = 169.39, ["Neon|Ride"] = 86.63, ["Neon|Fly|Ride"] = 196.74, ["Mega"] = 310.05, ["Mega|Fly"] = 455.44, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 432.7}},
    ["rbxassetid://16441372760"] = {name = "Diamond Mahi Mahi", prices = {["default"] = 2.1, ["Ride"] = 17.18, ["Fly|Ride"] = 52.47, ["Neon"] = 26.25, ["Neon|Fly"] = 152.92, ["Neon|Ride"] = 57.18, ["Mega"] = 456.75, ["Mega|Ride"] = 456.47}},
    ["rbxassetid://3199974169"] = {name = "Royal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://84714602656867"] = {name = "Slimingo", prices = {["default"] = 24.91, ["Fly"] = 120.73, ["Ride"] = 61.64, ["Fly|Ride"] = 133.88, ["Neon"] = 120.75, ["Neon|Fly"] = 304.66, ["Neon|Ride"] = 112.22, ["Neon|Fly|Ride"] = 282.65, ["Mega"] = 354.38, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 451.5}},
    ["rbxassetid://3409443710"] = {name = "Giraffe", prices = {["default"] = 15365.26, ["Ride"] = 15217.21, ["Fly|Ride"] = 11030.86, ["Neon|Ride"] = 29897.67, ["Neon|Fly|Ride"] = 23231.25, ["Mega|Fly|Ride"] = 131250}},
    ["rbxassetid://121215031043780"] = {name = "Velocirooster", prices = {["default"] = 42, ["Ride"] = 91.31, ["Fly|Ride"] = 182.44, ["Neon"] = 393.75, ["Neon|Ride"] = 381.09, ["Neon|Fly|Ride"] = 423.45, ["Mega"] = 2258.97, ["Mega|Fly|Ride"] = 2090.66}},
    ["rbxassetid://5067925034"] = {name = "Ninja Monkey", prices = {["default"] = 52.5, ["Fly"] = 99.52, ["Ride"] = 55, ["Fly|Ride"] = 102.26, ["Neon|Fly"] = 456.42, ["Neon|Fly|Ride"] = 335.99, ["Mega|Fly|Ride"] = 1470}},
    ["rbxassetid://10618035564"] = {name = "Baku", prices = {["default"] = 7.34, ["Ride"] = 22.84, ["Fly|Ride"] = 59.07, ["Neon"] = 61.42, ["Neon|Ride"] = 82.58, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 438.4, ["Mega|Ride"] = 341.25, ["Mega|Fly|Ride"] = 390.96}},
    ["rbxassetid://13665641282"] = {name = "Shark Puppy", prices = {["default"] = 459.38, ["Fly"] = 616.88, ["Ride"] = 498.75, ["Fly|Ride"] = 673.17, ["Neon"] = 2237.54, ["Neon|Ride"] = 1722.29, ["Neon|Fly|Ride"] = 1835.55, ["Mega|Ride"] = 4856.25, ["Mega|Fly|Ride"] = 6107.07}},
    ["rbxassetid://119447343321908"] = {name = "Tealwood Monster", prices = {["default"] = 4.29, ["Ride"] = 34.13, ["Fly|Ride"] = 78.75, ["Neon"] = 20.56, ["Neon|Ride"] = 102.87, ["Neon|Fly|Ride"] = 240.3, ["Mega"] = 131.14, ["Mega|Ride"] = 190.14, ["Mega|Fly|Ride"] = 330.28}},
    ["rbxassetid://85568505745239"] = {name = "Latte Kitsune", prices = {["default"] = 78.75, ["Fly"] = 131.25, ["Ride"] = 118.13, ["Fly|Ride"] = 197.54, ["Neon"] = 416.07, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 381.94, ["Mega|Fly|Ride"] = 1673.44}},
    ["rbxassetid://3181727727"] = {name = "Griffin", prices = {["default"] = 11.44, ["Fly"] = 18.23, ["Ride"] = 16.79, ["Fly|Ride"] = 32.82, ["Neon|Fly"] = 153.57, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 2540.55, ["Mega|Fly|Ride"] = 530.28}},
    ["rbxassetid://4822753215"] = {name = "Golden Egg", prices = {["default"] = 7.8}},
    ["rbxassetid://116463571924920"] = {name = "Prismatic Butterfly", prices = {["default"] = 66.94, ["Fly"] = 111.96, ["Ride"] = 65.63, ["Fly|Ride"] = 131.25, ["Neon"] = 565.35, ["Neon|Fly"] = 1693.92, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 353.07, ["Mega"] = 1270.28, ["Mega|Ride"] = 1321.1, ["Mega|Fly|Ride"] = 1253.31}},
    ["rbxassetid://8596153183"] = {name = "Chameleon", prices = {["default"] = 12.48, ["Fly"] = 107.29, ["Ride"] = 30.19, ["Fly|Ride"] = 96.1, ["Neon"] = 104.56, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 101.47, ["Neon|Fly|Ride"] = 182.6, ["Mega"] = 592.8, ["Mega|Ride"] = 511.88, ["Mega|Fly|Ride"] = 988.71}},
    ["rbxassetid://110774856122162"] = {name = "Gemstone Egg", prices = {["default"] = 13.13}},
    ["rbxassetid://14892649590"] = {name = "Dire Stag", prices = {["default"] = 28.01, ["Fly"] = 209.99, ["Ride"] = 52.18, ["Fly|Ride"] = 304.73, ["Neon"] = 281.63, ["Neon|Ride"] = 288.75, ["Neon|Fly|Ride"] = 621.38, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://106744890070136"] = {name = "Oakee Wizard", prices = {["default"] = 2.63, ["Ride"] = 18.27, ["Neon"] = 14.32, ["Neon|Ride"] = 141.87, ["Neon|Fly|Ride"] = 321.57, ["Mega"] = 107.63, ["Mega|Ride"] = 221.4, ["Mega|Fly|Ride"] = 257.91}},
    ["rbxassetid://9938967576"] = {name = "Chocolate Chow-Chow", prices = {["default"] = 11.17, ["Ride"] = 28.88, ["Fly|Ride"] = 84.48, ["Neon"] = 106.74, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 268.2, ["Mega"] = 592.8, ["Mega|Fly|Ride"] = 609.37}},
    ["rbxassetid://9174893483"] = {name = "Mechapup", prices = {["default"] = 282.65, ["Ride"] = 413.44, ["Fly|Ride"] = 393.75, ["Neon"] = 2090.91, ["Neon|Fly|Ride"] = 1383.55, ["Mega|Fly|Ride"] = 8891.89}},
    ["rbxassetid://15292843858"] = {name = "Mecha Meow", prices = {["default"] = 31.49, ["Ride"] = 28.6, ["Fly|Ride"] = 127.03, ["Neon"] = 153.46, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 762.19, ["Mega|Ride"] = 550.46, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://15931200262"] = {name = "Cactus Friend", prices = {["default"] = 39.26, ["Fly"] = 91.88, ["Ride"] = 62.47, ["Fly|Ride"] = 131.25, ["Neon"] = 846.97, ["Neon|Ride"] = 195.16, ["Neon|Fly|Ride"] = 274.11, ["Mega"] = 998.82, ["Mega|Ride"] = 675.57, ["Mega|Fly|Ride"] = 804.51}},
    ["rbxassetid://127221459636244"] = {name = "Strawberry Shortcake Ducky", prices = {["default"] = 20.98, ["Fly"] = 105.88, ["Ride"] = 55.13, ["Fly|Ride"] = 98.44, ["Neon"] = 69.57, ["Neon|Fly"] = 265.75, ["Neon|Ride"] = 197.97, ["Neon|Fly|Ride"] = 301.65, ["Mega"] = 236.25, ["Mega|Ride"] = 325.5, ["Mega|Fly|Ride"] = 478.48}},
    ["rbxassetid://4470748644"] = {name = "Frost Dragon", prices = {["default"] = 11287.5, ["Fly"] = 11793.52, ["Ride"] = 13125, ["Fly|Ride"] = 8914.5, ["Neon|Fly|Ride"] = 16274.99, ["Mega|Fly|Ride"] = 41801.82}},
    ["rbxassetid://15365667976"] = {name = "Chocolate Chip Bat Dragon", prices = {["default"] = 1443.74, ["Fly"] = 1759.33, ["Ride"] = 1312.5, ["Fly|Ride"] = 1312.5, ["Neon"] = 6846.1, ["Neon|Fly|Ride"] = 4042.5, ["Mega|Fly|Ride"] = 12075}},
    ["rbxassetid://16898343164"] = {name = "Pirate Ghost Capuchin Monkey", prices = {["default"] = 363.81, ["Fly"] = 359.93, ["Ride"] = 341.25, ["Fly|Ride"] = 419.9, ["Neon"] = 4261.71, ["Neon|Ride"] = 1210.13, ["Neon|Fly|Ride"] = 2256.85, ["Mega"] = 14437.5, ["Mega|Fly|Ride"] = 6351.35}},
    ["rbxassetid://6404812772"] = {name = "Golden Ladybug", prices = {["default"] = 13.13, ["Fly"] = 27.3, ["Ride"] = 19.11, ["Fly|Ride"] = 39.38, ["Neon"] = 122.82, ["Neon|Ride"] = 84, ["Neon|Fly|Ride"] = 99.75, ["Mega|Fly|Ride"] = 433.9}},
    ["rbxassetid://95029455226760"] = {name = "Easter Bunny", prices = {["default"] = 2.59, ["Ride"] = 40.2, ["Neon"] = 21, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 122.11, ["Mega"] = 140.44, ["Mega|Ride"] = 184.21, ["Mega|Fly|Ride"] = 277.36}},
    ["rbxassetid://5307473113"] = {name = "Kitsune", prices = {["default"] = 21, ["Fly"] = 42.03, ["Ride"] = 31.47, ["Fly|Ride"] = 83.58, ["Neon"] = 175.73, ["Neon|Ride"] = 135.19, ["Neon|Fly|Ride"] = 153.04, ["Mega|Fly|Ride"] = 563.07}},
    ["rbxassetid://4797806780"] = {name = "Golden Dragon", prices = {["default"] = 2.1, ["Fly"] = 19.03, ["Ride"] = 15.89, ["Fly|Ride"] = 38.93, ["Neon"] = 23.63, ["Neon|Fly"] = 169.41, ["Neon|Ride"] = 42.36, ["Neon|Fly|Ride"] = 85.32, ["Mega"] = 211.76, ["Mega|Ride"] = 240.3, ["Mega|Fly|Ride"] = 276.86}},
    ["rbxassetid://135649428081307"] = {name = "Sakura Spirit", prices = {["default"] = 268.89, ["Fly"] = 262.5, ["Ride"] = 276.94, ["Fly|Ride"] = 367.5, ["Neon"] = 2282.04, ["Neon|Ride"] = 1711.71, ["Neon|Fly|Ride"] = 1023.75, ["Mega|Fly|Ride"] = 3988.66}},
    ["rbxassetid://11109110190"] = {name = "White Amazon", prices = {["default"] = 20.87, ["Fly"] = 45.62, ["Ride"] = 33.89, ["Fly|Ride"] = 74.11, ["Neon"] = 97.13, ["Neon|Ride"] = 130.22, ["Neon|Fly|Ride"] = 157.5, ["Mega|Ride"] = 614.25, ["Mega|Fly|Ride"] = 612.48}},
    ["rbxassetid://9475753542"] = {name = "Golden Albatross", prices = {["default"] = 6.56, ["Fly"] = 28.6, ["Ride"] = 21.19, ["Fly|Ride"] = 55.13, ["Neon"] = 70.88, ["Neon|Fly"] = 113.7, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 127.03, ["Mega"] = 494.36, ["Mega|Ride"] = 423.45, ["Mega|Fly|Ride"] = 409.5}},
    ["rbxassetid://12778628831"] = {name = "Emperor Gorilla", prices = {["default"] = 380.63, ["Fly"] = 525, ["Ride"] = 304.6, ["Fly|Ride"] = 456.5, ["Mega|Fly|Ride"] = 6400.94}},
    ["rbxassetid://13672542902"] = {name = "Hot Doggo", prices = {["default"] = 1751.8, ["Ride"] = 1530.24, ["Fly|Ride"] = 1526.44, ["Neon"] = 6086.18, ["Neon|Fly|Ride"] = 4763.51, ["Mega|Fly|Ride"] = 15808.49}},
    ["rbxassetid://8070897995"] = {name = "Ice Golem", prices = {["default"] = 40.68, ["Fly"] = 66.47, ["Ride"] = 53.76, ["Fly|Ride"] = 68.62, ["Neon"] = 503.95, ["Neon|Ride"] = 271.6, ["Neon|Fly|Ride"] = 262.54, ["Mega|Fly|Ride"] = 987}},
    ["rbxassetid://128225904426926"] = {name = "Rose Dragon", prices = {["default"] = 164.07, ["Fly"] = 223.13, ["Ride"] = 194.25, ["Fly|Ride"] = 242.82, ["Neon"] = 525, ["Neon|Fly"] = 706.15, ["Neon|Ride"] = 577.5, ["Neon|Fly|Ride"] = 641.8, ["Mega|Fly|Ride"] = 2630.25}},
    ["rbxassetid://13883274830"] = {name = "Pirate Hermit Crab", prices = {["default"] = 31.77, ["Fly"] = 91.31, ["Ride"] = 42.36, ["Fly|Ride"] = 113, ["Neon"] = 211.76, ["Neon|Fly"] = 423.49, ["Neon|Ride"] = 256.18, ["Neon|Fly|Ride"] = 238.19, ["Mega"] = 721.88, ["Mega|Ride"] = 741, ["Mega|Fly|Ride"] = 1027.04}},
    ["rbxassetid://95213400890066"] = {name = "Diamond Hummingbird", prices = {["default"] = 228.26, ["Ride"] = 156.69, ["Fly|Ride"] = 289.9, ["Neon"] = 1553.11, ["Neon|Fly|Ride"] = 1693.71, ["Mega|Ride"] = 4376.09, ["Mega|Fly|Ride"] = 4233.17}},
    ["rbxassetid://10453528102"] = {name = "Diamond Butterfly", prices = {["default"] = 1443.75, ["Ride"] = 1599.49, ["Fly|Ride"] = 1181.24, ["Neon|Ride"] = 7679.84, ["Neon|Fly|Ride"] = 7030.94, ["Mega|Fly|Ride"] = 28931.41}},
    ["rbxassetid://12778628650"] = {name = "Astronaut Gorilla", prices = {["default"] = 59.07, ["Ride"] = 53.44, ["Fly|Ride"] = 275.23, ["Neon"] = 305.13, ["Neon|Fly|Ride"] = 422.38, ["Mega|Ride"] = 2328.84, ["Mega|Fly|Ride"] = 1113.61}},
    ["rbxassetid://4708551306"] = {name = "Kangaroo", prices = {["default"] = 732.97, ["Fly"] = 787.5, ["Ride"] = 714.66, ["Fly|Ride"] = 702.19, ["Neon|Fly|Ride"] = 1298.09, ["Mega|Fly|Ride"] = 3409.38}},
    ["rbxassetid://9542440966"] = {name = "Capricorn", prices = {["default"] = 24.92, ["Fly"] = 53.67, ["Ride"] = 42.36, ["Fly|Ride"] = 84.29, ["Neon"] = 205.41, ["Neon|Ride"] = 513.45, ["Neon|Fly|Ride"] = 242.82, ["Mega|Fly|Ride"] = 823.78}},
    ["rbxassetid://9678195673"] = {name = "Ancient Dragon", prices = {["default"] = 2.1, ["Fly"] = 24.07, ["Ride"] = 15.75, ["Fly|Ride"] = 48.6, ["Neon"] = 15.75, ["Neon|Fly"] = 35.39, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 131.25, ["Mega|Ride"] = 164.98, ["Mega|Fly|Ride"] = 241.27}},
    ["rbxassetid://132388343771587"] = {name = "Kelp Captain", prices = {["default"] = 31.5, ["Ride"] = 76.5, ["Fly|Ride"] = 228.26, ["Neon"] = 226.57, ["Neon|Ride"] = 252.36, ["Neon|Fly|Ride"] = 894.66, ["Mega"] = 1369.37, ["Mega|Ride"] = 1236.4, ["Mega|Fly|Ride"] = 1269.22}},
    ["rbxassetid://15148532648"] = {name = "Werewolf", prices = {["default"] = 380.49, ["Fly"] = 393.74, ["Ride"] = 383.18, ["Fly|Ride"] = 393.75, ["Neon|Ride"] = 1640.63, ["Neon|Fly|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 5646.35}},
    ["rbxassetid://86323568215409"] = {name = "Tortoiseshell Guinea Pig", prices = {["default"] = 403.74, ["Ride"] = 472.9, ["Fly|Ride"] = 853.13, ["Mega|Fly|Ride"] = 7340.04}},
    ["rbxassetid://5973019152"] = {name = "Robo Dog", prices = {["default"] = 15.25, ["Fly"] = 20.56, ["Ride"] = 22.32, ["Fly|Ride"] = 39.38, ["Neon|Ride"] = 86.63, ["Neon|Fly|Ride"] = 104.99, ["Mega|Fly|Ride"] = 468.49}},
    ["rbxassetid://7734928470"] = {name = "Halloween Golden Mummy Cat", prices = {["default"] = 6.14, ["Ride"] = 22.31, ["Fly|Ride"] = 57.75, ["Neon"] = 61.63, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 135.52, ["Mega"] = 677.49, ["Mega|Ride"] = 3304.88, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://137429532189183"] = {name = "Fire Stallion", prices = {["default"] = 2.63, ["Ride"] = 26.27, ["Fly|Ride"] = 196.88, ["Neon"] = 15.61, ["Neon|Fly"] = 304.66, ["Neon|Ride"] = 57.18, ["Neon|Fly|Ride"] = 126, ["Mega"] = 105, ["Mega|Ride"] = 181, ["Mega|Fly|Ride"] = 283.01}},
    ["rbxassetid://7215324578"] = {name = "Axolotl", prices = {["default"] = 36.53, ["Fly"] = 43.29, ["Ride"] = 39.38, ["Fly|Ride"] = 98.44, ["Neon"] = 315, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 236.25, ["Mega|Fly|Ride"] = 735}},
    ["rbxassetid://111805565268081"] = {name = "Black Widow", prices = {["default"] = 25.71, ["Ride"] = 86.82, ["Fly|Ride"] = 304.73, ["Neon"] = 281.65, ["Neon|Ride"] = 312.33, ["Neon|Fly|Ride"] = 213.41, ["Mega"] = 912.92, ["Mega|Ride"] = 1132.67, ["Mega|Fly|Ride"] = 846.86}},
    ["rbxassetid://103653773461193"] = {name = "Sunglider", prices = {["default"] = 9.18, ["Fly"] = 36.74, ["Ride"] = 28.6, ["Fly|Ride"] = 69.51, ["Neon"] = 93.18, ["Neon|Ride"] = 77.16, ["Neon|Fly|Ride"] = 144.38, ["Mega"] = 466.85, ["Mega|Ride"] = 275.62, ["Mega|Fly|Ride"] = 397.26}},
    ["rbxassetid://6498256069"] = {name = "Shark", prices = {["default"] = 33.53, ["Fly"] = 63.52, ["Ride"] = 45.44, ["Fly|Ride"] = 86.88, ["Neon"] = 211.76, ["Neon|Ride"] = 169.39, ["Neon|Fly|Ride"] = 233.96, ["Mega"] = 2100, ["Mega|Fly|Ride"] = 849.86}},
    ["rbxassetid://8663440945"] = {name = "Lunar Gold Tiger", prices = {["default"] = 2.63, ["Fly"] = 47.25, ["Ride"] = 15.85, ["Fly|Ride"] = 48.71, ["Neon"] = 20.12, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 100.43, ["Mega"] = 1689.78, ["Mega|Ride"] = 280.73, ["Mega|Fly|Ride"] = 290.07}},
    ["rbxassetid://94185217299816"] = {name = "Dracula Parrot", prices = {["default"] = 3.83, ["Fly"] = 26.25, ["Ride"] = 28.6, ["Fly|Ride"] = 52.52, ["Neon"] = 21, ["Neon|Fly"] = 241.8, ["Neon|Ride"] = 68.25, ["Neon|Fly|Ride"] = 136.9, ["Mega"] = 273.89, ["Mega|Fly"] = 211.74, ["Mega|Ride"] = 170.14, ["Mega|Fly|Ride"] = 281.96}},
    ["rbxassetid://4621220431"] = {name = "Golden Rat", prices = {["default"] = 34.13, ["Fly"] = 52.5, ["Ride"] = 43.02, ["Fly|Ride"] = 72.19, ["Neon"] = 583.35, ["Neon|Ride"] = 224.62, ["Neon|Fly|Ride"] = 196.88, ["Mega|Fly|Ride"] = 983.25}},
    ["rbxassetid://11506045996"] = {name = "Strawberry Shortcake Bat Dragon", prices = {["default"] = 1417.49, ["Fly"] = 2047.26, ["Ride"] = 1614.38, ["Fly|Ride"] = 1429.32, ["Neon|Fly|Ride"] = 3936.19, ["Mega|Fly|Ride"] = 11383.32}},
    ["rbxassetid://11758583912"] = {name = "Winged Tiger", prices = {["default"] = 393.74, ["Fly"] = 381.2, ["Ride"] = 328.13, ["Fly|Ride"] = 393.75, ["Mega|Fly|Ride"] = 7612.5}},
    ["rbxassetid://101160794933271"] = {name = "Matcha Cat", prices = {["default"] = 215.25, ["Ride"] = 309.11, ["Fly|Ride"] = 309.74, ["Neon|Ride"] = 1480.94, ["Mega|Fly|Ride"] = 4742.4}},
    ["rbxassetid://13892790514"] = {name = "Urban Egg", prices = {["default"] = 36.75}},
    ["rbxassetid://13104109574"] = {name = "Spinosaurus", prices = {["default"] = 25.41, ["Ride"] = 49.04, ["Fly|Ride"] = 124.69, ["Neon"] = 268.92, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 303.81, ["Mega"] = 988.71, ["Mega|Fly|Ride"] = 1231.12}},
    ["rbxassetid://4115248712"] = {name = "Shadow Dragon", prices = {["default"] = 31756.69, ["Fly"] = 32812.5, ["Ride"] = 25868.33, ["Fly|Ride"] = 17456.25, ["Neon|Fly|Ride"] = 36748.69, ["Mega|Fly|Ride"] = 108055.5}},
    ["rbxassetid://71457697470071"] = {name = "Arctic Dusk Dragon", prices = {["default"] = 111.57, ["Fly"] = 183.75, ["Ride"] = 156.69, ["Fly|Ride"] = 226.55, ["Neon"] = 627.68, ["Neon|Fly"] = 524.93, ["Neon|Ride"] = 456.47, ["Neon|Fly|Ride"] = 478.17, ["Mega"] = 6351.35, ["Mega|Ride"] = 6390.36, ["Mega|Fly|Ride"] = 1706.25}},
    ["rbxassetid://8566683457"] = {name = "Giant Gold Scarab", prices = {["default"] = 168, ["Ride"] = 282.65, ["Neon|Ride"] = 1684.18, ["Neon|Fly|Ride"] = 1674.05, ["Mega|Fly|Ride"] = 4412.77}},
    ["rbxassetid://16116063171"] = {name = "Rainbow Dragon", prices = {["default"] = 101.07, ["Fly"] = 195.57, ["Ride"] = 112.88, ["Fly|Ride"] = 206.43, ["Neon"] = 2822.47, ["Neon|Ride"] = 603.4, ["Neon|Fly|Ride"] = 676.43, ["Mega"] = 14085.51, ["Mega|Fly|Ride"] = 2117.13}},
    ["rbxassetid://9938967130"] = {name = "Black Chow-Chow", prices = {["default"] = 15.01, ["Fly"] = 70.76, ["Ride"] = 31.5, ["Fly|Ride"] = 89.25, ["Neon"] = 141.88, ["Neon|Fly"] = 85.32, ["Neon|Ride"] = 112.22, ["Neon|Fly|Ride"] = 150.94, ["Mega|Fly|Ride"] = 494.36}},
    ["rbxassetid://116467943923352"] = {name = "Haetae", prices = {["default"] = 3937.39, ["Ride"] = 4093.45, ["Fly|Ride"] = 3877.13, ["Neon|Ride"] = 13972.95, ["Neon|Fly|Ride"] = 13549.81, ["Mega|Fly|Ride"] = 52492.1}},
    ["rbxassetid://6531232495"] = {name = "Peacock", prices = {["default"] = 27.44, ["Fly"] = 19.69, ["Ride"] = 32.69, ["Fly|Ride"] = 53.82, ["Neon"] = 141.88, ["Neon|Ride"] = 149.63, ["Neon|Fly|Ride"] = 212.4, ["Mega|Ride"] = 684.7, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://12557346746"] = {name = "Naga Dragon", prices = {["default"] = 26.25, ["Fly"] = 91.88, ["Ride"] = 42.26, ["Fly|Ride"] = 70.94, ["Neon"] = 118.13, ["Neon|Ride"] = 156.69, ["Neon|Fly|Ride"] = 243.48, ["Mega|Fly|Ride"] = 1033.7}},
    ["rbxassetid://127697654557674"] = {name = "Candicorn", prices = {["default"] = 656.24, ["Fly"] = 897.68, ["Ride"] = 656.25, ["Fly|Ride"] = 656.24, ["Neon"] = 2158.67, ["Neon|Ride"] = 1647.19, ["Neon|Fly|Ride"] = 1764, ["Mega|Ride"] = 6986.48, ["Mega|Fly|Ride"] = 6704.91}},
    ["rbxassetid://4281674580"] = {name = "King Bee", prices = {["default"] = 11.17, ["Fly"] = 22.32, ["Ride"] = 23.21, ["Fly|Ride"] = 44.63, ["Neon"] = 73.5, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 97.19, ["Neon|Fly|Ride"] = 128.96, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://17822543288"] = {name = "Blue Betta Fish", prices = {["default"] = 11.66, ["Ride"] = 32.83, ["Fly|Ride"] = 137.63, ["Neon"] = 101.07, ["Neon|Ride"] = 111.57, ["Neon|Fly|Ride"] = 706.07, ["Mega"] = 565.29, ["Mega|Fly|Ride"] = 706.07}},
    ["rbxassetid://102300026415493"] = {name = "Moose Calf", prices = {["default"] = 65.63, ["Ride"] = 97.13, ["Fly|Ride"] = 249.38, ["Neon"] = 556.5, ["Neon|Ride"] = 423.45, ["Neon|Fly|Ride"] = 494.36, ["Mega|Fly|Ride"] = 2110.78}},
    ["rbxassetid://78419574214060"] = {name = "Christmas Spirit", prices = {["default"] = 7.86, ["Fly"] = 37.07, ["Ride"] = 35.33, ["Fly|Ride"] = 85.32, ["Neon"] = 37.43, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 68.25, ["Neon|Fly|Ride"] = 168, ["Mega"] = 173.25, ["Mega|Fly"] = 493.5, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 304.49}},
    ["rbxassetid://130642623661179"] = {name = "Cryptid", prices = {["default"] = 4183.03, ["Ride"] = 3661.88, ["Fly|Ride"] = 3596.24, ["Neon"] = 9175.65, ["Neon|Ride"] = 10194.9, ["Neon|Fly|Ride"] = 7821.18, ["Mega"] = 63513.37, ["Mega|Fly|Ride"] = 25200}},
    ["rbxassetid://101130894252942"] = {name = "Peach Owl", prices = {["default"] = 32.81, ["Fly"] = 210, ["Ride"] = 57.75, ["Fly|Ride"] = 66.21, ["Neon"] = 169.41, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 330.02, ["Mega|Fly|Ride"] = 1369.37}},
    ["rbxassetid://4440866649"] = {name = "Owl", prices = {["default"] = 7087.5, ["Ride"] = 6457.5, ["Fly|Ride"] = 6423.38, ["Neon|Fly|Ride"] = 14227.49, ["Mega|Fly|Ride"] = 55230.81}},
    ["rbxassetid://6836687169"] = {name = "Golden Griffin", prices = {["default"] = 2.1, ["Fly"] = 15.9, ["Ride"] = 15.74, ["Fly|Ride"] = 39.38, ["Neon"] = 26.25, ["Neon|Fly"] = 114.19, ["Neon|Ride"] = 38.12, ["Neon|Fly|Ride"] = 122.11, ["Mega"] = 441.62, ["Mega|Ride"] = 182.09, ["Mega|Fly|Ride"] = 422.38}},
    ["rbxassetid://76198828333546"] = {name = "Hippogriff", prices = {["default"] = 15.21, ["Fly"] = 25.96, ["Ride"] = 27.18, ["Fly|Ride"] = 52.45, ["Neon|Fly"] = 283.38, ["Neon|Ride"] = 565.29, ["Neon|Fly|Ride"] = 131.25, ["Mega|Ride"] = 1198.99, ["Mega|Fly|Ride"] = 624.75}},
    ["rbxassetid://112567270488274"] = {name = "Crystal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://10695038557"] = {name = "Maneki-Neko", prices = {["default"] = 10.5, ["Ride"] = 27.34, ["Fly|Ride"] = 83.69, ["Neon"] = 75.17, ["Neon|Ride"] = 83.45, ["Neon|Fly|Ride"] = 294, ["Mega"] = 1050, ["Mega|Ride"] = 610.32, ["Mega|Fly|Ride"] = 678.86}},
    ["rbxassetid://16911441596"] = {name = "Royal Capuchin Monkey", prices = {["default"] = 36.93, ["Fly"] = 112.27, ["Ride"] = 44.63, ["Fly|Ride"] = 99.75, ["Neon"] = 182.58, ["Neon|Ride"] = 210, ["Mega"] = 2047.5, ["Mega|Ride"] = 1075.51, ["Mega|Fly|Ride"] = 1086.09}},
    ["rbxassetid://6963387165"] = {name = "Cobra", prices = {["default"] = 13.89, ["Fly"] = 27.17, ["Ride"] = 21, ["Fly|Ride"] = 38.74, ["Neon|Ride"] = 91.31, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 1130.56, ["Mega|Fly|Ride"] = 635.15}},
    ["rbxassetid://3409444171"] = {name = "Safari Egg", prices = {["default"] = 8888.24}},
    ["rbxassetid://3743740864"] = {name = "Jungle Egg", prices = {["default"] = 3745.01}},
    ["rbxassetid://10321884333"] = {name = "Japan Egg", prices = {["default"] = 18.38}},
    ["rbxassetid://11109117895"] = {name = "Diamond Amazon", prices = {["default"] = 262.5, ["Fly"] = 423.45, ["Ride"] = 262.5, ["Fly|Ride"] = 309.11, ["Neon|Fly|Ride"] = 1058.57, ["Mega|Fly|Ride"] = 7904.26}},
    ["rbxassetid://102144672439627"] = {name = "Berry Cool Cube", prices = {["default"] = 13.12, ["Fly"] = 97.4, ["Ride"] = 35, ["Fly|Ride"] = 304.73, ["Neon"] = 97.13, ["Neon|Ride"] = 136.96, ["Neon|Fly|Ride"] = 228.24, ["Mega"] = 393.75, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 627.64}},
    ["rbxassetid://17183502626"] = {name = "Garden Egg", prices = {["default"] = 10.5}},
    ["rbxassetid://16722909609"] = {name = "Striped Eggy", prices = {["default"] = 6.24, ["Ride"] = 19.69, ["Neon"] = 262.5, ["Neon|Ride"] = 249.38, ["Mega"] = 1050, ["Mega|Fly"] = 836.28, ["Mega|Ride"] = 762.17, ["Mega|Fly|Ride"] = 777}},
    ["rbxassetid://4440866155"] = {name = "Farm Egg", prices = {["default"] = 3373.63}},
    ["rbxassetid://88361277330582"] = {name = "Naughty Mistletroll", prices = {["default"] = 72.12, ["Ride"] = 123.38, ["Fly|Ride"] = 133.39, ["Neon"] = 315, ["Neon|Ride"] = 317.58, ["Neon|Fly|Ride"] = 565.29, ["Mega|Ride"] = 1270.28, ["Mega|Fly|Ride"] = 1217.61}},
    ["rbxassetid://12778919221"] = {name = "Yule Log Dog", prices = {["default"] = 39.37, ["Ride"] = 79.41, ["Fly|Ride"] = 156.69, ["Neon"] = 236.25, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 423.54, ["Mega|Ride"] = 2823.18, ["Mega|Fly|Ride"] = 891.45}},
    ["rbxassetid://13104112588"] = {name = "Owlbear", prices = {["default"] = 176.44, ["Fly"] = 260.42, ["Ride"] = 187.69, ["Fly|Ride"] = 418.15, ["Neon"] = 1266.55, ["Neon|Ride"] = 2011.27, ["Neon|Fly|Ride"] = 1552.91, ["Mega|Fly|Ride"] = 4224.71}},
    ["rbxassetid://11192035130"] = {name = "Undead Jousting Horse", prices = {["default"] = 866.25, ["Fly"] = 2540.55, ["Ride"] = 846.55, ["Fly|Ride"] = 853.13, ["Neon|Ride"] = 4234.25, ["Neon|Fly|Ride"] = 4593.75, ["Mega|Fly|Ride"] = 18349.03}},
    ["rbxassetid://106575933009346"] = {name = "Fairytale Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://96044273915258"] = {name = "Endangered Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://129993159377616"] = {name = "Peahen", prices = {["default"] = 10.49, ["Fly"] = 145.69, ["Ride"] = 32.81, ["Fly|Ride"] = 86.63, ["Neon"] = 99.17, ["Neon|Ride"] = 204.75, ["Neon|Fly|Ride"] = 211.29, ["Mega"] = 582.22, ["Mega|Ride"] = 433.13, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://12732812236"] = {name = "Tio De Nadal", prices = {["default"] = 325, ["Ride"] = 418.15, ["Fly|Ride"] = 421.32, ["Neon|Ride"] = 2498.21, ["Neon|Fly|Ride"] = 2117.13}},
    ["rbxassetid://13936755787"] = {name = "Wrapped Doll", prices = {["default"] = 32.82}},
    ["rbxassetid://136441478335419"] = {name = "Emberlight", prices = {["default"] = 10.48, ["Ride"] = 28.88, ["Fly|Ride"] = 100.45, ["Neon"] = 67.56, ["Neon|Ride"] = 113.29, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 301.27, ["Mega|Ride"] = 351.38, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://17120184484"] = {name = "Rosy Maple Moth", prices = {["default"] = 6.86, ["Fly"] = 69.87, ["Ride"] = 27.57, ["Fly|Ride"] = 65.63, ["Neon"] = 63.54, ["Neon|Ride"] = 80.07, ["Neon|Fly|Ride"] = 108.94, ["Mega|Ride"] = 721.88, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://15932251755"] = {name = "Royal Desert Egg", prices = {["default"] = 59.06}},
    ["rbxassetid://8143039289"] = {name = "Golden Walrus", prices = {["default"] = 27.54, ["Fly"] = 30.85, ["Ride"] = 31.5, ["Fly|Ride"] = 57.18, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 141.87, ["Mega"] = 798.16, ["Mega|Ride"] = 1200.42, ["Mega|Fly|Ride"] = 1058.57}},
    ["rbxassetid://12187391973"] = {name = "Firefly", prices = {["default"] = 22.74, ["Fly"] = 42.24, ["Ride"] = 35.85, ["Fly|Ride"] = 56.44, ["Neon"] = 236.1, ["Neon|Fly"] = 237.35, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 171.13, ["Mega|Fly|Ride"] = 654.21}},
    ["rbxassetid://3743647944"] = {name = "Parrot", prices = {["default"] = 6300, ["Fly"] = 6276.38, ["Ride"] = 5511.19, ["Fly|Ride"] = 5381.25, ["Neon|Ride"] = 13972.95, ["Neon|Fly|Ride"] = 10500, ["Mega|Fly|Ride"] = 31500}},
    ["rbxassetid://128454622445076"] = {name = "Dimension Drifter", prices = {["default"] = 7.66, ["Fly"] = 42.15, ["Ride"] = 25.4, ["Fly|Ride"] = 86.75, ["Neon"] = 49.07, ["Neon|Fly"] = 134.66, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 141.87, ["Mega"] = 304.69, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://15931761708"] = {name = "Desert Egg", prices = {["default"] = 17.07}},
    ["rbxassetid://17747001377"] = {name = "Majestic Pony", prices = {["default"] = 99.75, ["Ride"] = 136.97, ["Fly|Ride"] = 268.89, ["Neon"] = 840, ["Neon|Ride"] = 469.88, ["Neon|Fly|Ride"] = 547.32, ["Mega|Ride"] = 2426.06, ["Mega|Fly|Ride"] = 2073.5}},
    ["rbxassetid://94487786469241"] = {name = "Vanilla Penguin", prices = {["default"] = 51.18, ["Fly"] = 99.75, ["Ride"] = 82.69, ["Fly|Ride"] = 301.88, ["Neon"] = 233.07, ["Neon|Ride"] = 254.06, ["Neon|Fly|Ride"] = 525, ["Mega|Ride"] = 1049.86, ["Mega|Fly|Ride"] = 1220.63}},
    ["rbxassetid://6498256211"] = {name = "Octopus", prices = {["default"] = 22.83, ["Fly"] = 70.88, ["Ride"] = 30.95, ["Fly|Ride"] = 64.13, ["Neon"] = 152.92, ["Neon|Ride"] = 124.69, ["Neon|Fly|Ride"] = 140.37, ["Mega"] = 872.82, ["Mega|Ride"] = 633.03, ["Mega|Fly|Ride"] = 613.36}},
    ["rbxassetid://110654583245787"] = {name = "Sea Turtle", prices = {["default"] = 3.78, ["Fly"] = 58.85, ["Ride"] = 22.32, ["Fly|Ride"] = 76.48, ["Neon"] = 19.56, ["Neon|Ride"] = 47.25, ["Neon|Fly|Ride"] = 115.5, ["Mega"] = 141.87, ["Mega|Fly"] = 918.75, ["Mega|Ride"] = 202.38, ["Mega|Fly|Ride"] = 274.31}},
    ["rbxassetid://8596147681"] = {name = "Squid", prices = {["default"] = 10.49, ["Fly"] = 32.83, ["Ride"] = 26.25, ["Fly|Ride"] = 68.25, ["Neon"] = 63, ["Neon|Ride"] = 84, ["Neon|Fly|Ride"] = 164.28, ["Mega"] = 423.45, ["Mega|Ride"] = 395.79, ["Mega|Fly|Ride"] = 441.82}},
    ["rbxassetid://9226723356"] = {name = "Winged Horse", prices = {["default"] = 23.63, ["Fly"] = 22.65, ["Ride"] = 27.57, ["Fly|Ride"] = 49.77, ["Neon"] = 104.82, ["Neon|Fly"] = 141.88, ["Neon|Ride"] = 184.21, ["Neon|Fly|Ride"] = 141.87, ["Mega|Fly|Ride"] = 777}},
    ["rbxassetid://4733386633"] = {name = "Aussie Egg", prices = {["default"] = 249.38}},
    ["rbxassetid://121951206021245"] = {name = "Kiwi Kiwi", prices = {["default"] = 8.49, ["Ride"] = 135.82, ["Neon"] = 115.5, ["Neon|Ride"] = 152.93, ["Mega"] = 840.52, ["Mega|Ride"] = 508.12, ["Mega|Fly|Ride"] = 1057.51}},
    ["rbxassetid://9602676771"] = {name = "Diamond Albatross", prices = {["default"] = 154.69, ["Ride"] = 128.63, ["Fly|Ride"] = 282.65, ["Mega|Fly|Ride"] = 6351.35}},
    ["rbxassetid://79965389436178"] = {name = "Sushi Penguin", prices = {["default"] = 32.81, ["Fly"] = 144.96, ["Ride"] = 91.88, ["Fly|Ride"] = 295.59, ["Neon"] = 367.5, ["Neon|Ride"] = 528.23, ["Neon|Fly|Ride"] = 3150, ["Mega"] = 1183.88, ["Mega|Ride"] = 1065.84, ["Mega|Fly|Ride"] = 1586.79}},
    ["rbxassetid://126930507653265"] = {name = "Grim Dragon", prices = {["default"] = 564.38, ["Fly"] = 584.07, ["Ride"] = 522.38, ["Fly|Ride"] = 525, ["Neon"] = 2485.81, ["Neon|Ride"] = 2100, ["Neon|Fly|Ride"] = 2806.26, ["Mega|Fly|Ride"] = 5250}},
    ["rbxassetid://87328715505907"] = {name = "Silverback Gorilla", prices = {["default"] = 157.35, ["Ride"] = 153.46, ["Fly|Ride"] = 276.94, ["Neon"] = 846.97, ["Neon|Ride"] = 777, ["Neon|Fly|Ride"] = 874.13, ["Mega"] = 2963.98, ["Mega|Fly|Ride"] = 2283.75}},
    ["rbxassetid://12733311267"] = {name = "Fool Egg", prices = {["default"] = 66.94}},
    ["rbxassetid://139472202653768"] = {name = "Admin Abuse Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://8938702589"] = {name = "Hawk", prices = {["default"] = 9.18, ["Fly"] = 25.6, ["Ride"] = 21, ["Fly|Ride"] = 70.94, ["Neon"] = 99.74, ["Neon|Fly"] = 52.5, ["Neon|Ride"] = 84.58, ["Neon|Fly|Ride"] = 119.44, ["Mega|Ride"] = 423.45, ["Mega|Fly|Ride"] = 457.31}},
    ["rbxassetid://8938703243"] = {name = "Fallow Deer", prices = {["default"] = 413.43, ["Ride"] = 413.44, ["Fly|Ride"] = 551.25, ["Neon"] = 1482.18, ["Neon|Ride"] = 1503.16, ["Neon|Fly|Ride"] = 1443.75, ["Mega|Fly|Ride"] = 4005.2}},
    ["rbxassetid://4822753124"] = {name = "Diamond Egg", prices = {["default"] = 14.16}},
    ["rbxassetid://114823420678686"] = {name = "Dragonfruit Fox", prices = {["default"] = 59.07, ["Fly"] = 206.43, ["Ride"] = 102.37, ["Fly|Ride"] = 190.32, ["Neon"] = 296.45, ["Neon|Fly"] = 1200.56, ["Neon|Ride"] = 510.02, ["Neon|Fly|Ride"] = 418.69, ["Mega"] = 1403.66, ["Mega|Ride"] = 1552.91, ["Mega|Fly|Ride"] = 1547.44}},
    ["rbxassetid://102844319137806"] = {name = "Pineapple Owl", prices = {["default"] = 143.37, ["Fly"] = 342.39, ["Ride"] = 157.49, ["Fly|Ride"] = 255.29, ["Neon"] = 897.79, ["Neon|Ride"] = 941.08, ["Neon|Fly|Ride"] = 1125.87}},
    ["rbxassetid://82296650763619"] = {name = "Angus Bull", prices = {["default"] = 3.93, ["Fly"] = 85.65, ["Ride"] = 24.91, ["Fly|Ride"] = 76.48, ["Neon"] = 26.24, ["Neon|Ride"] = 70.88, ["Mega"] = 175.29, ["Mega|Ride"] = 240.82, ["Mega|Fly|Ride"] = 269.07}},
    ["rbxassetid://12917347755"] = {name = "Sunrise Duckling", prices = {["default"] = 12.46, ["Fly"] = 42.36, ["Ride"] = 28.65, ["Fly|Ride"] = 61.64, ["Neon"] = 86.63, ["Neon|Ride"] = 82.69, ["Neon|Fly|Ride"] = 123.38}},
    ["rbxassetid://139217275750567"] = {name = "Winter Buck", prices = {["default"] = 9.08, ["Fly"] = 39.38, ["Ride"] = 30.72, ["Fly|Ride"] = 85.38, ["Neon"] = 59.07, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 149.63, ["Mega"] = 254.06, ["Mega|Ride"] = 325.5, ["Mega|Fly|Ride"] = 519.77}},
    ["rbxassetid://114331718573822"] = {name = "Mochi Meow", prices = {["default"] = 3.83, ["Fly"] = 337.8, ["Ride"] = 31.98, ["Fly|Ride"] = 89.1, ["Neon"] = 15.43, ["Neon|Ride"] = 44.55, ["Neon|Fly|Ride"] = 142.7, ["Mega"] = 118.13, ["Mega|Fly"] = 274.93, ["Mega|Ride"] = 150.94, ["Mega|Fly|Ride"] = 262.24}},
    ["rbxassetid://112560568221286"] = {name = "Strawberry Penguin", prices = {["default"] = 210, ["Fly"] = 423.45, ["Ride"] = 315, ["Fly|Ride"] = 410.86, ["Neon"] = 1270.43, ["Neon|Ride"] = 1552.91, ["Neon|Fly|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 4869.23}},
    ["rbxassetid://116818749091454"] = {name = "Dango Penguins", prices = {["default"] = 45.53, ["Fly"] = 148.32, ["Ride"] = 107.63, ["Fly|Ride"] = 179.64, ["Neon"] = 330.75, ["Neon|Fly"] = 486.94, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 498.75, ["Mega"] = 1254.25, ["Mega|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 1164.42}},
    ["rbxassetid://12480100169"] = {name = "Tree Kangaroo", prices = {["default"] = 45.94, ["Fly"] = 113.29, ["Ride"] = 57.18, ["Fly|Ride"] = 175.76, ["Neon|Ride"] = 332.64, ["Neon|Fly|Ride"] = 355.69, ["Mega|Ride"] = 2117.13, ["Mega|Fly|Ride"] = 1364.22}},
    ["rbxassetid://75106733244906"] = {name = "Golden Hummingbird", prices = {["default"] = 17.13, ["Fly"] = 65.63, ["Ride"] = 58.22, ["Fly|Ride"] = 205.38, ["Neon"] = 507.12, ["Neon|Ride"] = 197.97, ["Mega|Fly|Ride"] = 564.38}},
    ["rbxassetid://76354526914534"] = {name = "Frostclaw", prices = {["default"] = 19.85, ["Ride"] = 31.82, ["Fly|Ride"] = 93.19, ["Neon"] = 76.63, ["Neon|Ride"] = 91.34, ["Neon|Fly|Ride"] = 169.39, ["Mega"] = 311.06, ["Mega|Ride"] = 341.25, ["Mega|Fly|Ride"] = 419.58}},
    ["rbxassetid://121712578077668"] = {name = "Blue Whale", prices = {["default"] = 2.19, ["Fly"] = 28.6, ["Ride"] = 15.75, ["Fly|Ride"] = 133.39, ["Neon"] = 16, ["Neon|Ride"] = 30.8, ["Neon|Fly|Ride"] = 74.85, ["Mega"] = 105, ["Mega|Ride"] = 126.67, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://76035105070441"] = {name = "Fairy Bat Dragon", prices = {["default"] = 797.09, ["Fly"] = 1002.46, ["Ride"] = 771.75, ["Fly|Ride"] = 875.44, ["Neon"] = 3162.31, ["Neon|Ride"] = 2540.55, ["Neon|Fly|Ride"] = 2231.25, ["Mega|Fly|Ride"] = 6037.5}},
    ["rbxassetid://105346917979221"] = {name = "Aurora Fox", prices = {["default"] = 105, ["Fly"] = 304.73, ["Ride"] = 174.57, ["Fly|Ride"] = 222.55, ["Neon"] = 769.69, ["Neon|Ride"] = 912.92, ["Neon|Fly|Ride"] = 738.59, ["Mega"] = 10585.57, ["Mega|Ride"] = 2647.44, ["Mega|Fly|Ride"] = 2386}},
    ["rbxassetid://120475294381736"] = {name = "Glormy Hound", prices = {["default"] = 78.75, ["Fly"] = 97.4, ["Ride"] = 93.19, ["Fly|Ride"] = 91.31, ["Neon"] = 325.03, ["Neon|Ride"] = 312.69, ["Neon|Fly|Ride"] = 378, ["Mega"] = 1312.5, ["Mega|Ride"] = 1433.3, ["Mega|Fly|Ride"] = 1141.14}},
    ["rbxassetid://15570696642"] = {name = "Glacier Kitsune", prices = {["default"] = 103.67, ["Fly"] = 196.88, ["Ride"] = 131.02, ["Fly|Ride"] = 149.82, ["Neon"] = 706.15, ["Neon|Ride"] = 761.15, ["Neon|Fly|Ride"] = 711.09, ["Mega"] = 10585.57, ["Mega|Fly|Ride"] = 2963.98}},
    ["rbxassetid://16548792521"] = {name = "Golden Hamster", prices = {["default"] = 21.83, ["Ride"] = 27.57, ["Fly|Ride"] = 65.6, ["Neon"] = 121.76, ["Neon|Ride"] = 116.82, ["Neon|Fly|Ride"] = 131.25, ["Mega|Ride"] = 684.7, ["Mega|Fly|Ride"] = 774.38}},
    ["rbxassetid://12935498875"] = {name = "Field Mouse", prices = {["default"] = 257.17, ["Ride"] = 334.93, ["Fly|Ride"] = 365.21, ["Neon"] = 1034.93, ["Neon|Ride"] = 1039.53, ["Neon|Fly|Ride"] = 1049.05, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 4291.41}},
    ["rbxassetid://16548793509"] = {name = "Diamond Hamster", prices = {["default"] = 99.52, ["Ride"] = 65.63, ["Neon|Ride"] = 507.06, ["Mega|Fly|Ride"] = 3327.55}},
    ["rbxassetid://78823655016197"] = {name = "Jekyll Hydra", prices = {["default"] = 1115.63, ["Ride"] = 984.38, ["Fly|Ride"] = 1049.98, ["Neon"] = 13125, ["Neon|Ride"] = 3937.5, ["Neon|Fly|Ride"] = 4262.14, ["Mega"] = 50810.7, ["Mega|Fly|Ride"] = 14437.5}},
    ["rbxassetid://96735424372947"] = {name = "Glormy Dolphin", prices = {["default"] = 10.19, ["Fly"] = 61.69, ["Ride"] = 31.75, ["Fly|Ride"] = 90.56, ["Neon"] = 42.37, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 194.79, ["Mega"] = 274.96, ["Mega|Ride"] = 284.44, ["Mega|Fly|Ride"] = 347.82}},
    ["rbxassetid://16898331554"] = {name = "Princess Capuchin Monkey", prices = {["default"] = 43.26, ["Fly"] = 141.87, ["Ride"] = 59.07, ["Fly|Ride"] = 177.65, ["Neon"] = 282.69, ["Neon|Ride"] = 423.45, ["Neon|Fly|Ride"] = 475.13, ["Mega|Fly|Ride"] = 1326.93}},
    ["rbxassetid://4315743450"] = {name = "Queen Bee", prices = {["default"] = 76.59, ["Fly"] = 78.75, ["Ride"] = 45.93, ["Fly|Ride"] = 95.82, ["Neon|Ride"] = 410.81, ["Neon|Fly|Ride"] = 304.69, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://5067924789"] = {name = "Monkey King", prices = {["default"] = 1575, ["Ride"] = 1217.71, ["Fly|Ride"] = 853.13, ["Neon|Fly|Ride"] = 4234.25, ["Mega|Fly|Ride"] = 15750}},
    ["rbxassetid://10284283561"] = {name = "Black-Chested Pheasant", prices = {["default"] = 408.19, ["Fly"] = 529.29, ["Ride"] = 562.11, ["Fly|Ride"] = 527.63, ["Neon|Ride"] = 1397.3, ["Neon|Fly|Ride"] = 1260, ["Mega|Fly|Ride"] = 8186.89}},
    ["rbxassetid://15504845135"] = {name = "Candy Hare", prices = {["default"] = 102.26, ["Ride"] = 140.44, ["Fly|Ride"] = 266.77, ["Neon"] = 378, ["Neon|Ride"] = 420, ["Neon|Fly|Ride"] = 581.44, ["Mega"] = 4234.25, ["Mega|Ride"] = 4234.25, ["Mega|Fly|Ride"] = 1754}},
    ["rbxassetid://11758575657"] = {name = "Lunar Moon Bear", prices = {["default"] = 5.57, ["Fly"] = 45.94, ["Ride"] = 19.15, ["Fly|Ride"] = 61.26, ["Neon"] = 92.12, ["Neon|Ride"] = 76.13, ["Neon|Fly|Ride"] = 99.75, ["Mega"] = 590.63, ["Mega|Ride"] = 579.04, ["Mega|Fly|Ride"] = 625.63}},
    ["rbxassetid://10318105392"] = {name = "Green Butterfly", prices = {["default"] = 27.56, ["Fly"] = 48.59, ["Ride"] = 45.76, ["Fly|Ride"] = 62.27, ["Neon"] = 210, ["Neon|Fly"] = 224.46, ["Neon|Ride"] = 203.86, ["Neon|Fly|Ride"] = 189.06, ["Mega"] = 2077.69, ["Mega|Ride"] = 1270.28, ["Mega|Fly|Ride"] = 923.07}},
    ["rbxassetid://84813815094145"] = {name = "Mermicorn", prices = {["default"] = 1082.82, ["Ride"] = 1099.08, ["Fly|Ride"] = 1238.23, ["Neon"] = 4940.9, ["Neon|Ride"] = 3346.88, ["Neon|Fly|Ride"] = 3809.76, ["Mega|Fly|Ride"] = 15526.91}},
    ["rbxassetid://4507163112"] = {name = "Christmas Egg", prices = {["default"] = 754.68}},
    ["rbxassetid://14689005829"] = {name = "Blazing Lion", prices = {["default"] = 3937.5, ["Ride"] = 4466.06, ["Fly|Ride"] = 3924.38, ["Neon|Ride"] = 30339.29, ["Neon|Fly|Ride"] = 14437.5, ["Mega|Fly|Ride"] = 90330.84}},
    ["rbxassetid://123647431892215"] = {name = "Hero Gibbon", prices = {["default"] = 139.12, ["Fly"] = 210.51, ["Ride"] = 423.45, ["Fly|Ride"] = 279.47, ["Neon"] = 1692.86, ["Neon|Ride"] = 635.15, ["Neon|Fly|Ride"] = 917.78, ["Mega"] = 6351.35, ["Mega|Ride"] = 3373.63, ["Mega|Fly|Ride"] = 3423.41}},
    ["rbxassetid://106457467498193"] = {name = "Scorching Kaijunior", prices = {["default"] = 52.5, ["Fly"] = 141.87, ["Ride"] = 91.83, ["Fly|Ride"] = 336, ["Neon"] = 511.37, ["Neon|Ride"] = 421.32, ["Neon|Fly|Ride"] = 514.5, ["Mega|Ride"] = 1630.19, ["Mega|Fly|Ride"] = 1522.28}},
    ["rbxassetid://10926054030"] = {name = "Chimera", prices = {["default"] = 12.7, ["Fly"] = 38.07, ["Ride"] = 26.25, ["Fly|Ride"] = 57.88, ["Neon"] = 70.8, ["Neon|Fly"] = 141.88, ["Neon|Ride"] = 84.71, ["Neon|Fly|Ride"] = 143.21, ["Mega"] = 378, ["Mega|Ride"] = 439.32, ["Mega|Fly|Ride"] = 575.87}},
    ["rbxassetid://9490242683"] = {name = "Golden King Penguin", prices = {["default"] = 11.33, ["Fly"] = 32.83, ["Ride"] = 26.64, ["Fly|Ride"] = 42, ["Neon|Ride"] = 141.87, ["Neon|Fly|Ride"] = 275.63, ["Mega"] = 1312.5, ["Mega|Ride"] = 593.4, ["Mega|Fly|Ride"] = 782.29}},
    ["rbxassetid://17119623510"] = {name = "Mushroom Friend", prices = {["default"] = 15.74, ["Fly"] = 141.87, ["Ride"] = 33.08, ["Fly|Ride"] = 70.94, ["Neon"] = 107.61, ["Neon|Ride"] = 92.14, ["Neon|Fly|Ride"] = 137.82, ["Mega"] = 899.22, ["Mega|Ride"] = 2510.51, ["Mega|Fly|Ride"] = 958.13}},
    ["rbxassetid://17174656536"] = {name = "Golden Tortoise Beetle", prices = {["default"] = 3.78, ["Fly"] = 39.38, ["Ride"] = 23.3, ["Fly|Ride"] = 59.05, ["Neon"] = 24.33, ["Neon|Fly"] = 152.92, ["Neon|Ride"] = 38.29, ["Neon|Fly|Ride"] = 125.98, ["Mega"] = 305.82, ["Mega|Fly"] = 282.65, ["Mega|Ride"] = 235.02, ["Mega|Fly|Ride"] = 330.74}},
    ["rbxassetid://84310117840681"] = {name = "Super Saru", prices = {["default"] = 27.54, ["Ride"] = 49.88, ["Fly|Ride"] = 152.94, ["Neon"] = 113.3, ["Neon|Ride"] = 127.03, ["Neon|Fly|Ride"] = 367.5, ["Mega"] = 525, ["Mega|Ride"] = 625.12, ["Mega|Fly|Ride"] = 673.32}},
    ["rbxassetid://77177643028234"] = {name = "Phantom Dragon", prices = {["default"] = 195.56, ["Fly"] = 233.63, ["Ride"] = 196.88, ["Fly|Ride"] = 297.94, ["Neon"] = 761.08, ["Neon|Fly"] = 1065.84, ["Neon|Ride"] = 656.24, ["Neon|Fly|Ride"] = 693, ["Mega"] = 6562.5, ["Mega|Ride"] = 3530.3, ["Mega|Fly|Ride"] = 2679.23}},
    ["rbxassetid://6245080265"] = {name = "Metal Ox", prices = {["default"] = 2.1, ["Fly"] = 18.38, ["Ride"] = 12.55, ["Fly|Ride"] = 35.44, ["Neon"] = 13.13, ["Neon|Fly"] = 63.54, ["Neon|Ride"] = 28.51, ["Neon|Fly|Ride"] = 44.63, ["Mega"] = 197.97, ["Mega|Ride"] = 247.72, ["Mega|Fly|Ride"] = 184.21}},
    ["rbxassetid://3181728194"] = {name = "Unicorn", prices = {["default"] = 31.49, ["Fly"] = 95.47, ["Ride"] = 59.07, ["Fly|Ride"] = 102.38, ["Neon"] = 160.13, ["Neon|Fly"] = 304.66, ["Neon|Ride"] = 177.01, ["Neon|Fly|Ride"] = 288.74, ["Mega"] = 708.75, ["Mega|Ride"] = 630, ["Mega|Fly|Ride"] = 620.82}},
    ["rbxassetid://4708551322"] = {name = "Turtle", prices = {["default"] = 905.63, ["Ride"] = 905.63, ["Fly|Ride"] = 913.48, ["Neon|Ride"] = 2246.27, ["Neon|Fly|Ride"] = 1666.88, ["Mega|Fly|Ride"] = 4134.38}},
    ["rbxassetid://5721844281"] = {name = "T-Rex", prices = {["default"] = 23.59, ["Fly"] = 61.61, ["Ride"] = 38.04, ["Fly|Ride"] = 85.32, ["Neon"] = 239.28, ["Neon|Fly"] = 456.42, ["Neon|Ride"] = 187.16, ["Neon|Fly|Ride"] = 247.35, ["Mega"] = 1575, ["Mega|Ride"] = 960.75, ["Mega|Fly|Ride"] = 748.41}},
    ["rbxassetid://16127039676"] = {name = "Midnight Dragon", prices = {["default"] = 296.42, ["Ride"] = 262.5, ["Fly|Ride"] = 283.5, ["Neon|Ride"] = 918.75, ["Neon|Fly|Ride"] = 990.88, ["Mega|Fly|Ride"] = 4196.13}},
    ["rbxassetid://7734925172"] = {name = "Halloween White Ghost Dragon", prices = {["default"] = 91.88, ["Fly"] = 129.83, ["Ride"] = 98.44, ["Fly|Ride"] = 117.56, ["Neon|Fly"] = 563.83, ["Neon|Ride"] = 453.08, ["Neon|Fly|Ride"] = 478.48, ["Mega|Fly|Ride"] = 2011.27}},
    ["rbxassetid://18508016126"] = {name = "Bush Elephant", prices = {["default"] = 525, ["Ride"] = 580.13, ["Fly|Ride"] = 643.12, ["Neon"] = 1706.25, ["Neon|Fly|Ride"] = 1693.12, ["Mega|Fly|Ride"] = 7349.99}},
    ["rbxassetid://78218981883168"] = {name = "Coconut Friend", prices = {["default"] = 19.06, ["Fly"] = 88.93, ["Ride"] = 42, ["Fly|Ride"] = 65.63, ["Neon"] = 52.5, ["Neon|Fly"] = 184.23, ["Neon|Ride"] = 76.13, ["Neon|Fly|Ride"] = 205.38, ["Mega"] = 347.02, ["Mega|Ride"] = 565.29, ["Mega|Fly|Ride"] = 635.15}},
    ["rbxassetid://4184878050"] = {name = "Evil Unicorn", prices = {["default"] = 3675, ["Fly"] = 3675, ["Ride"] = 4200, ["Fly|Ride"] = 3634.32, ["Neon"] = 13692.19, ["Neon|Fly"] = 7607.16, ["Neon|Fly|Ride"] = 6167.44, ["Mega|Fly|Ride"] = 23371.69}},
    ["rbxassetid://103896000727935"] = {name = "Aestus", prices = {["default"] = 62.91, ["Fly"] = 127.32, ["Ride"] = 72.19, ["Fly|Ride"] = 90.57, ["Neon"] = 236.25, ["Neon|Fly"] = 365.18, ["Neon|Ride"] = 254.63, ["Neon|Fly|Ride"] = 300.14, ["Mega"] = 2117.13, ["Mega|Fly|Ride"] = 1266.57}},
    ["rbxassetid://9922229151"] = {name = "Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 20.97, ["Ride"] = 15.73, ["Fly|Ride"] = 57.18, ["Neon"] = 11.81, ["Neon|Fly"] = 50.84, ["Neon|Ride"] = 38.82, ["Neon|Fly|Ride"] = 85.24, ["Mega"] = 97.13, ["Mega|Fly"] = 451.5, ["Mega|Ride"] = 156.69, ["Mega|Fly|Ride"] = 184.21}},
    ["rbxassetid://82820245821381"] = {name = "Temple Friend", prices = {["default"] = 3.29, ["Ride"] = 18.32, ["Fly|Ride"] = 65.63, ["Neon"] = 20.55, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 141.75, ["Mega|Ride"] = 154.87, ["Mega|Fly|Ride"] = 220.5}},
    ["rbxassetid://6404812861"] = {name = "Diamond Ladybug", prices = {["default"] = 49.88, ["Fly"] = 70.94, ["Ride"] = 61.64, ["Fly|Ride"] = 80.07, ["Neon|Fly|Ride"] = 210, ["Mega|Fly|Ride"] = 1500.6}},
    ["rbxassetid://107535752953647"] = {name = "Strawberry Tortle", prices = {["default"] = 404.39, ["Ride"] = 706.13, ["Fly|Ride"] = 719.25, ["Neon"] = 3670.47, ["Neon|Ride"] = 4399.38, ["Neon|Fly|Ride"] = 3881.74, ["Mega|Fly|Ride"] = 12862.5}},
    ["rbxassetid://95844539868957"] = {name = "Amethyst Penguin", prices = {["default"] = 3650.8, ["Ride"] = 3150, ["Fly|Ride"] = 3599.11}},
    ["rbxassetid://6240249282"] = {name = "Guardian Lion", prices = {["default"] = 19.69, ["Fly"] = 39.38, ["Ride"] = 21.63, ["Fly|Ride"] = 39.37, ["Neon|Ride"] = 79.9, ["Neon|Fly|Ride"] = 136.97, ["Mega"] = 2540.55, ["Mega|Ride"] = 1999.28, ["Mega|Fly|Ride"] = 560.35}},
    ["rbxassetid://11496077150"] = {name = "Ice Moth Dragon", prices = {["default"] = 10.48, ["Fly"] = 73.48, ["Ride"] = 24.92, ["Fly|Ride"] = 52.5, ["Neon"] = 42, ["Neon|Fly"] = 138.7, ["Neon|Ride"] = 76.47, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 456.47, ["Mega|Ride"] = 409.68, ["Mega|Fly|Ride"] = 406.65}},
    ["rbxassetid://5862774166"] = {name = "Skele-Rex", prices = {["default"] = 39.37, ["Fly"] = 260.01, ["Ride"] = 40.69, ["Fly|Ride"] = 97.13, ["Neon"] = 254.1, ["Neon|Ride"] = 228.24, ["Neon|Fly|Ride"] = 253.32, ["Mega|Fly|Ride"] = 984.38}},
    ["rbxassetid://11773429123"] = {name = "Nessie", prices = {["default"] = 202.13, ["Fly"] = 229.69, ["Ride"] = 183.75, ["Fly|Ride"] = 268.63, ["Neon"] = 932.72, ["Neon|Ride"] = 836.07, ["Neon|Fly|Ride"] = 939.6, ["Mega"] = 10585.57, ["Mega|Fly|Ride"] = 3045}},
    ["rbxassetid://121782270350526"] = {name = "Dark Choccybunny", prices = {["default"] = 3.13, ["Ride"] = 32.81, ["Fly|Ride"] = 152.94, ["Neon"] = 14.44, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 153.27, ["Mega"] = 112.86, ["Mega|Fly"] = 211.74, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 281.58}},
    ["rbxassetid://129591977577854"] = {name = "Ballet Swan", prices = {["default"] = 136.49, ["Fly"] = 740.25, ["Ride"] = 114.19, ["Fly|Ride"] = 223.13, ["Neon"] = 465.94, ["Neon|Fly"] = 958.13, ["Neon|Ride"] = 557.82, ["Neon|Fly|Ride"] = 525, ["Mega|Ride"] = 2032.44, ["Mega|Fly|Ride"] = 1674.05}},
    ["rbxassetid://9669227320"] = {name = "Zodiac Minion Chick", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 14.44, ["Fly|Ride"] = 55.33, ["Neon"] = 13.13, ["Neon|Fly"] = 57.19, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 105, ["Mega"] = 275.63, ["Mega|Ride"] = 253.21, ["Mega|Fly|Ride"] = 274.32}},
    ["rbxassetid://13462536955"] = {name = "Caelum Cervi", prices = {["default"] = 189, ["Fly"] = 270.43, ["Ride"] = 196.88, ["Fly|Ride"] = 236.25, ["Neon"] = 1522.13, ["Neon|Ride"] = 918.75, ["Neon|Fly|Ride"] = 1050, ["Mega"] = 10585.57, ["Mega|Fly|Ride"] = 4564.54}},
    ["rbxassetid://10137833794"] = {name = "Green-Chested Pheasant", prices = {["default"] = 10.5, ["Fly"] = 52.5, ["Ride"] = 26.25, ["Fly|Ride"] = 70.94, ["Neon"] = 84.72, ["Neon|Fly"] = 141.88, ["Neon|Ride"] = 141.87, ["Neon|Fly|Ride"] = 141.87, ["Mega"] = 423.45, ["Mega|Ride"] = 592.8, ["Mega|Fly|Ride"] = 508.87}},
    ["rbxassetid://16994954002"] = {name = "Brachiosaurus", prices = {["default"] = 3.94, ["Fly"] = 26.25, ["Ride"] = 36.01, ["Fly|Ride"] = 99.52, ["Neon"] = 9.97, ["Neon|Ride"] = 42.36, ["Mega"] = 91.33, ["Mega|Fly"] = 423.45, ["Mega|Ride"] = 119.16, ["Mega|Fly|Ride"] = 204.9}},
    ["rbxassetid://121938982134212"] = {name = "Gecko Ducky", prices = {["default"] = 2.1, ["Ride"] = 21, ["Neon"] = 3.54, ["Mega"] = 15.74}},
    ["rbxassetid://17649624018"] = {name = "Kid Goat", prices = {["default"] = 2.1, ["Fly"] = 64.32, ["Ride"] = 45.34, ["Fly|Ride"] = 220.2, ["Neon"] = 7.23, ["Neon|Ride"] = 29.69, ["Neon|Fly|Ride"] = 215.96, ["Mega"] = 59.05, ["Mega|Fly"] = 201265.4, ["Mega|Ride"] = 72.19, ["Mega|Fly|Ride"] = 153.57}},
    ["rbxassetid://4440867127"] = {name = "Chicken", prices = {["default"] = 59.07, ["Fly"] = 156.69, ["Ride"] = 104.99, ["Fly|Ride"] = 164.07, ["Neon"] = 300.09, ["Neon|Fly"] = 423.45, ["Neon|Ride"] = 296.7, ["Neon|Fly|Ride"] = 411.59, ["Mega|Fly|Ride"] = 1168.13}},
    ["rbxassetid://5721844165"] = {name = "Tasmanian Tiger", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 16.95, ["Fly|Ride"] = 141.87, ["Neon"] = 3.92, ["Neon|Ride"] = 17.31, ["Neon|Fly|Ride"] = 77.44, ["Mega"] = 141.52, ["Mega|Fly|Ride"] = 261.45}},
    ["rbxassetid://14146063876"] = {name = "Cockroach", prices = {["default"] = 8.45, ["Neon"] = 74.68, ["Mega"] = 418.15, ["Mega|Ride"] = 413.91, ["Mega|Fly|Ride"] = 512.35}},
    ["rbxassetid://135555287601448"] = {name = "Rubber Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 68.25, ["Mega"] = 14.44, ["Mega|Fly"] = 114.18, ["Mega|Ride"] = 48.56, ["Mega|Fly|Ride"] = 281.91}},
    ["rbxassetid://9664487060"] = {name = "Ant", prices = {["default"] = 2.1, ["Fly"] = 18.62, ["Ride"] = 15.75, ["Fly|Ride"] = 30.82, ["Neon"] = 2.1, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 15.43, ["Neon|Fly|Ride"] = 152.93, ["Mega"] = 8.67, ["Mega|Fly"] = 42.36, ["Mega|Ride"] = 19.69, ["Mega|Fly|Ride"] = 58.98}},
    ["rbxassetid://3293758505"] = {name = "Otter", prices = {["default"] = 2.1, ["Fly"] = 14.78, ["Ride"] = 16.42, ["Fly|Ride"] = 39.62, ["Neon"] = 2.1, ["Neon|Fly"] = 38.13, ["Neon|Ride"] = 16.54, ["Neon|Fly|Ride"] = 62.71, ["Mega"] = 42, ["Mega|Fly"] = 70.79, ["Mega|Ride"] = 68.25, ["Mega|Fly|Ride"] = 118.02}},
    ["rbxassetid://79698905581979"] = {name = "Ms. Muffet", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 57.04, ["Mega"] = 14.15, ["Mega|Ride"] = 127.3, ["Mega|Fly|Ride"] = 213.41}},
    ["rbxassetid://13620861015"] = {name = "Flying Fish", prices = {["default"] = 2.1, ["Fly"] = 28.6, ["Ride"] = 21.13, ["Fly|Ride"] = 53.66, ["Neon"] = 5.25, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 30.09, ["Neon|Fly|Ride"] = 54.22, ["Mega"] = 45.83, ["Mega|Fly"] = 150.61, ["Mega|Ride"] = 49.77, ["Mega|Fly|Ride"] = 110.25}},
    ["rbxassetid://100439668574210"] = {name = "Jiggly Jerboa", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 12.36, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 252.2}},
    ["rbxassetid://14815828879"] = {name = "Ghost", prices = {["default"] = 2.1, ["Fly"] = 20.9, ["Ride"] = 18.38, ["Fly|Ride"] = 66.94, ["Neon"] = 5.25, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 22.95, ["Neon|Fly|Ride"] = 72.16, ["Mega"] = 39.01, ["Mega|Fly"] = 171.19, ["Mega|Ride"] = 75.66, ["Mega|Fly|Ride"] = 152.93}},
    ["rbxassetid://140565380261180"] = {name = "Galapagos Sea Lion", prices = {["default"] = 2.1, ["Ride"] = 29.54, ["Fly|Ride"] = 82.58, ["Neon"] = 2.1, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 9.09, ["Mega|Ride"] = 48.75}},
    ["rbxassetid://14146188240"] = {name = "Bluebottle Fly", prices = {["default"] = 2.1, ["Ride"] = 45.94, ["Fly|Ride"] = 139.22, ["Mega"] = 163.04, ["Mega|Fly"] = 393.75, ["Mega|Fly|Ride"] = 517.79}},
    ["rbxassetid://15930540035"] = {name = "Sandfish", prices = {["default"] = 3.93, ["Ride"] = 32.82, ["Neon"] = 27.57, ["Mega"] = 197.97}},
    ["rbxassetid://74774507671765"] = {name = "Island Tarsier", prices = {["default"] = 2.1, ["Ride"] = 21.19, ["Neon"] = 3.66, ["Neon|Ride"] = 32.81, ["Mega"] = 16.54, ["Mega|Ride"] = 62.27, ["Mega|Fly|Ride"] = 148.22}},
    ["rbxassetid://9678196095"] = {name = "Mouse", prices = {["default"] = 2.1, ["Fly"] = 25.47, ["Ride"] = 13.13, ["Fly|Ride"] = 78.75, ["Neon"] = 2.1, ["Neon|Fly"] = 28.54, ["Neon|Ride"] = 13.13, ["Neon|Fly|Ride"] = 33.71, ["Mega"] = 9.98, ["Mega|Ride"] = 18.38, ["Mega|Fly|Ride"] = 61.35}},
    ["rbxassetid://100695038890951"] = {name = "Basic Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13104111122"] = {name = "Piranha", prices = {["default"] = 3.93, ["Fly"] = 72.19, ["Ride"] = 217.88, ["Neon"] = 77.46}},
    ["rbxassetid://110856597065248"] = {name = "Bakeneko", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 48.9, ["Fly|Ride"] = 78.75, ["Neon"] = 2.63, ["Neon|Ride"] = 42.24, ["Neon|Fly|Ride"] = 70.94, ["Mega"] = 19.59, ["Mega|Ride"] = 46.59, ["Mega|Fly|Ride"] = 169.39}},
    ["rbxassetid://128979941112615"] = {name = "Dirty Ducky", prices = {["default"] = 2.63, ["Ride"] = 59.07, ["Neon"] = 10.28, ["Mega"] = 66.14, ["Mega|Ride"] = 211.74, ["Mega|Fly|Ride"] = 228.24}},
    ["rbxassetid://12479656052"] = {name = "Maleo Bird", prices = {["default"] = 2.1, ["Fly"] = 15.89, ["Ride"] = 20.15, ["Fly|Ride"] = 192.68, ["Neon"] = 15.74, ["Neon|Ride"] = 84.71, ["Neon|Fly|Ride"] = 107.84, ["Mega"] = 184.21, ["Mega|Ride"] = 127.03, ["Mega|Fly|Ride"] = 421.94}},
    ["rbxassetid://3200646599"] = {name = "Cat", prices = {["default"] = 2.1, ["Fly"] = 12.48, ["Ride"] = 25.46, ["Fly|Ride"] = 26.18, ["Neon"] = 2.1, ["Neon|Fly"] = 15.63, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 33.89, ["Mega"] = 11.68, ["Mega|Fly"] = 30.82, ["Mega|Ride"] = 20.12, ["Mega|Fly|Ride"] = 51.19}},
    ["rbxassetid://12479810452"] = {name = "Bali Starling", prices = {["default"] = 2.1, ["Fly"] = 21.19, ["Ride"] = 27.54, ["Fly|Ride"] = 49.64, ["Neon"] = 13.13, ["Neon|Ride"] = 91.31, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 141.48, ["Mega|Ride"] = 282.65, ["Mega|Fly|Ride"] = 332.07}},
    ["rbxassetid://9982819219"] = {name = "Dugong", prices = {["default"] = 11.82, ["Fly|Ride"] = 152.98, ["Neon"] = 76.48, ["Neon|Ride"] = 304.69, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 290.06, ["Mega|Ride"] = 272.6, ["Mega|Fly|Ride"] = 565.29}},
    ["rbxassetid://3181727229"] = {name = "Buffalo", prices = {["default"] = 2.1, ["Fly"] = 15.89, ["Ride"] = 15.25, ["Neon"] = 2.1, ["Neon|Fly"] = 28.61, ["Neon|Ride"] = 15.37, ["Neon|Fly|Ride"] = 56.46, ["Mega"] = 42.36, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 80.73}},
    ["rbxassetid://99694153348188"] = {name = "Urchin", prices = {["default"] = 2.1, ["Ride"] = 38.04, ["Neon"] = 7.88, ["Neon|Ride"] = 26.25, ["Mega"] = 38.1, ["Mega|Fly"] = 120.98, ["Mega|Ride"] = 96.72, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://84089584046947"] = {name = "Blue Butterfly", prices = {["default"] = 2.1, ["Ride"] = 22.82, ["Fly|Ride"] = 131.25, ["Neon"] = 3.93, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 310.37, ["Mega"] = 22.2, ["Mega|Fly|Ride"] = 176.8}},
    ["rbxassetid://124485808787576"] = {name = "Tegu", prices = {["default"] = 2.1, ["Fly"] = 57.18, ["Ride"] = 19.69, ["Neon"] = 2.1, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 3150, ["Mega"] = 10.49, ["Mega|Ride"] = 22.18, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://8938703774"] = {name = "Bullfrog", prices = {["default"] = 2.1, ["Ride"] = 13.13, ["Fly|Ride"] = 59.05, ["Neon"] = 8.38, ["Neon|Ride"] = 17.41, ["Neon|Fly|Ride"] = 168.91, ["Mega"] = 99.67, ["Mega|Ride"] = 70.94}},
    ["rbxassetid://102746202827395"] = {name = "Hopbop", prices = {["default"] = 2.1, ["Ride"] = 24.91, ["Neon"] = 3.94, ["Neon|Ride"] = 39.38, ["Mega"] = 37.07, ["Mega|Ride"] = 97.83}},
    ["rbxassetid://6498255997"] = {name = "Stingray", prices = {["default"] = 2.1, ["Fly"] = 23.3, ["Ride"] = 15.83, ["Fly|Ride"] = 46.59, ["Neon"] = 5.41, ["Neon|Fly"] = 70.75, ["Neon|Ride"] = 22.84, ["Neon|Fly|Ride"] = 89.03, ["Mega"] = 122.07, ["Mega|Ride"] = 121.75, ["Mega|Fly|Ride"] = 246.27}},
    ["rbxassetid://13104106555"] = {name = "Mosquito", prices = {["default"] = 3.93, ["Ride"] = 48.51, ["Neon"] = 57.17, ["Mega"] = 262.54, ["Mega|Ride"] = 270.38, ["Mega|Fly|Ride"] = 1164.42}},
    ["rbxassetid://5721843483"] = {name = "Ground Sloth", prices = {["default"] = 2.1, ["Ride"] = 19.06, ["Fly|Ride"] = 35.07, ["Neon"] = 10.6, ["Neon|Fly"] = 61.42, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 61.69, ["Mega"] = 315, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 203.25}},
    ["rbxassetid://4506925908"] = {name = "Robin", prices = {["default"] = 2.1, ["Fly"] = 28.13, ["Ride"] = 19.06, ["Neon"] = 14.32, ["Neon|Fly"] = 31.49, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 136.5, ["Mega|Fly"] = 71.99, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 177.12}},
    ["rbxassetid://10382786163"] = {name = "Sado Mole", prices = {["default"] = 2.1, ["Ride"] = 113.29, ["Neon"] = 19.07, ["Mega|Ride"] = 486.94}},
    ["rbxassetid://14471275373"] = {name = "Ash Zebra", prices = {["default"] = 7.87}},
    ["rbxassetid://15923574361"] = {name = "Armadillo", prices = {["default"] = 2.1, ["Ride"] = 31.5, ["Neon"] = 91.29, ["Neon|Ride"] = 28.53, ["Mega"] = 284.81, ["Mega|Ride"] = 283.71}},
    ["rbxassetid://15921927876"] = {name = "Coyote", prices = {["default"] = 2.1, ["Ride"] = 41.97, ["Neon"] = 63.57, ["Neon|Ride"] = 183.7, ["Neon|Fly|Ride"] = 113.29, ["Mega"] = 393.75, ["Mega|Ride"] = 615.57, ["Mega|Fly|Ride"] = 509.25}},
    ["rbxassetid://74353184935672"] = {name = "Sheepdog Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 31.5, ["Mega"] = 17.07, ["Mega|Ride"] = 63.52, ["Mega|Fly|Ride"] = 312.23}},
    ["rbxassetid://4748889845"] = {name = "Easter 2020 Egg", prices = {["default"] = 50.95}},
    ["rbxassetid://4752655872"] = {name = "Chick", prices = {["default"] = 3.83, ["Fly"] = 20.56, ["Ride"] = 24.68, ["Fly|Ride"] = 48.55, ["Neon"] = 40.69, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 28.53, ["Neon|Fly|Ride"] = 95.28, ["Mega"] = 264.66, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 256.95}},
    ["rbxassetid://17174085645"] = {name = "Garden Snake", prices = {["default"] = 2.1, ["Ride"] = 15.32, ["Fly|Ride"] = 45.7, ["Neon"] = 2.59, ["Neon|Ride"] = 14.95, ["Neon|Fly|Ride"] = 63, ["Mega"] = 39.38, ["Mega|Ride"] = 49.76, ["Mega|Fly|Ride"] = 484.83}},
    ["rbxassetid://17661844380"] = {name = "Show Pony", prices = {["default"] = 2.1, ["Ride"] = 107.99, ["Neon"] = 3.82, ["Neon|Ride"] = 24.94, ["Neon|Fly|Ride"] = 84.71, ["Mega"] = 31.18, ["Mega|Ride"] = 55.13, ["Mega|Fly|Ride"] = 282.65}},
    ["rbxassetid://8077196440"] = {name = "Walrus", prices = {["default"] = 2.1, ["Fly"] = 45.85, ["Ride"] = 13.13, ["Neon"] = 8.49, ["Neon|Ride"] = 24.36, ["Mega"] = 83.77, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://13104118499"] = {name = "Liger", prices = {["default"] = 4.87, ["Ride"] = 32.75, ["Neon"] = 150.94, ["Mega"] = 233.63, ["Mega|Ride"] = 265.13, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://120937667166493"] = {name = "Aye Aye", prices = {["default"] = 2.1, ["Ride"] = 30.82, ["Neon"] = 2.1, ["Mega"] = 10.84, ["Mega|Ride"] = 32.54, ["Mega|Fly|Ride"] = 129.89}},
    ["rbxassetid://3199974297"] = {name = "Cracked Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15348350458"] = {name = "Beluga Whale", prices = {["default"] = 2.1, ["Fly"] = 39.29, ["Ride"] = 16.89, ["Fly|Ride"] = 5092.5, ["Neon"] = 3.13, ["Neon|Fly"] = 38.13, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 70.94, ["Mega"] = 35.44, ["Mega|Fly"] = 103.76, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 114.19}},
    ["rbxassetid://7126719464"] = {name = "Wolpertinger", prices = {["default"] = 2.1, ["Fly"] = 17.13, ["Ride"] = 21.15, ["Fly|Ride"] = 53.58, ["Neon"] = 5.57, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 17.16, ["Neon|Fly|Ride"] = 61.62, ["Mega"] = 104.56, ["Mega|Ride"] = 100.44, ["Mega|Fly|Ride"] = 141.75}},
    ["rbxassetid://125112456358906"] = {name = "Frankenfeline", prices = {["default"] = 2.1, ["Ride"] = 69.37, ["Fly|Ride"] = 84.71, ["Neon"] = 2.1, ["Neon|Ride"] = 70.88, ["Neon|Fly|Ride"] = 82.35, ["Mega"] = 19.58, ["Mega|Ride"] = 36.75, ["Mega|Fly|Ride"] = 112.84}},
    ["rbxassetid://80556114592490"] = {name = "Japanese Snow Fairy", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Fly"] = 131.23, ["Neon|Fly|Ride"] = 158501.86, ["Mega"] = 11.81, ["Mega|Fly"] = 99.75, ["Mega|Ride"] = 52.41, ["Mega|Fly|Ride"] = 119.68}},
    ["rbxassetid://124671555129102"] = {name = "Ratatoskr", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 24.44, ["Neon"] = 3.93, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 30.82, ["Neon|Fly|Ride"] = 42, ["Mega"] = 17.04, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 78.75}},
    ["rbxassetid://116184296449988"] = {name = "Pinkypillar", prices = {["default"] = 2.1, ["Ride"] = 39.38, ["Neon"] = 2.5, ["Mega"] = 14.44, ["Mega|Ride"] = 116.8}},
    ["rbxassetid://74353532164157"] = {name = "Red Panda Ducky", prices = {["default"] = 2.1, ["Ride"] = 44.63, ["Neon"] = 3.56, ["Neon|Fly"] = 141.88, ["Neon|Ride"] = 92.11, ["Neon|Fly|Ride"] = 420, ["Mega"] = 18.38, ["Mega|Ride"] = 93.17}},
    ["rbxassetid://4708551264"] = {name = "Bandicoot", prices = {["default"] = 2.1, ["Fly"] = 17118.49, ["Ride"] = 20.63, ["Fly|Ride"] = 105, ["Neon"] = 6.38, ["Neon|Fly"] = 21.19, ["Neon|Ride"] = 20.9, ["Neon|Fly|Ride"] = 57.25, ["Mega"] = 36.74, ["Mega|Ride"] = 47.25, ["Mega|Fly|Ride"] = 99.52}},
    ["rbxassetid://12480314681"] = {name = "Malaysian Tapir", prices = {["default"] = 8.97, ["Ride"] = 63.92, ["Neon"] = 104.42, ["Neon|Ride"] = 141.87, ["Mega"] = 491.13, ["Mega|Ride"] = 418.69, ["Mega|Fly|Ride"] = 706.07}},
    ["rbxassetid://17482380743"] = {name = "Classic Teapot", prices = {["default"] = 2.1, ["Fly"] = 32.82, ["Ride"] = 30.18, ["Fly|Ride"] = 196.88, ["Neon"] = 41.15, ["Mega"] = 304.24}},
    ["rbxassetid://14146142724"] = {name = "Mongoose", prices = {["default"] = 3.54, ["Ride"] = 31.5, ["Fly|Ride"] = 422.03, ["Neon"] = 21.15, ["Neon|Ride"] = 55.13, ["Mega"] = 138.87, ["Mega|Ride"] = 236.25, ["Mega|Fly|Ride"] = 183.63}},
    ["rbxassetid://3181727351"] = {name = "Dog", prices = {["default"] = 2.1, ["Fly"] = 10.77, ["Ride"] = 11.82, ["Fly|Ride"] = 23.63, ["Neon"] = 2.1, ["Neon|Fly"] = 13.11, ["Neon|Ride"] = 11.53, ["Neon|Fly|Ride"] = 19.69, ["Mega"] = 13.12, ["Mega|Fly"] = 17.12, ["Mega|Ride"] = 16.53, ["Mega|Fly|Ride"] = 43.32}},
    ["rbxassetid://14267322852"] = {name = "Angelfish", prices = {["default"] = 3.68, ["Neon"] = 21.7, ["Neon|Fly"] = 141.88, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 91.88, ["Mega|Ride"] = 139.74}},
    ["rbxassetid://110130591707207"] = {name = "California Condor", prices = {["default"] = 2.1, ["Ride"] = 28.88, ["Neon"] = 2.1, ["Neon|Fly"] = 24.94, ["Neon|Ride"] = 31.69, ["Neon|Fly|Ride"] = 78.69, ["Mega"] = 8.77, ["Mega|Ride"] = 44.97, ["Mega|Fly|Ride"] = 79.26}},
    ["rbxassetid://123567499475377"] = {name = "Forest Sprite", prices = {["default"] = 2.1, ["Ride"] = 55.06, ["Neon"] = 2.1, ["Neon|Fly"] = 42, ["Mega"] = 14.32, ["Mega|Ride"] = 113.29, ["Mega|Fly|Ride"] = 212.63}},
    ["rbxassetid://8663441035"] = {name = "Lunar White Tiger", prices = {["default"] = 2.1, ["Fly"] = 24.36, ["Ride"] = 15.74, ["Fly|Ride"] = 47.95, ["Neon"] = 7.87, ["Neon|Fly"] = 76.9, ["Neon|Ride"] = 26.24, ["Neon|Fly|Ride"] = 91.31, ["Mega"] = 99.29, ["Mega|Ride"] = 141.75, ["Mega|Fly|Ride"] = 215.77}},
    ["rbxassetid://16000498338"] = {name = "Groundhog", prices = {["default"] = 165.37, ["Fly"] = 282.65, ["Ride"] = 184.21, ["Fly|Ride"] = 269.32, ["Neon"] = 912.83, ["Neon|Ride"] = 845.8, ["Neon|Fly|Ride"] = 846.86, ["Mega"] = 8468.46, ["Mega|Fly|Ride"] = 3423.41}},
    ["rbxassetid://73268582142443"] = {name = "Kelp Raider", prices = {["default"] = 2.1, ["Fly|Ride"] = 131.25, ["Neon"] = 9.78, ["Neon|Ride"] = 47.25, ["Neon|Fly|Ride"] = 211.74, ["Mega"] = 91.88, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://16369178617"] = {name = "Ornate Horned Frog", prices = {["default"] = 2.1, ["Fly"] = 103.68, ["Ride"] = 38.07, ["Neon"] = 51.19, ["Neon|Ride"] = 144.38, ["Neon|Fly|Ride"] = 257.25, ["Mega"] = 233.96, ["Mega|Ride"] = 410.37, ["Mega|Fly|Ride"] = 410.83}},
    ["rbxassetid://6245080170"] = {name = "Lunar Ox", prices = {["default"] = 2.1, ["Fly"] = 22.32, ["Ride"] = 11.71, ["Fly|Ride"] = 42.36, ["Neon"] = 3.82, ["Neon|Fly"] = 43.32, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 53.62, ["Mega"] = 48.7, ["Mega|Ride"] = 76.13, ["Mega|Fly|Ride"] = 109.05}},
    ["rbxassetid://92652981666929"] = {name = "Starmite", prices = {["default"] = 2.1, ["Fly"] = 36.01, ["Ride"] = 22.32, ["Fly|Ride"] = 122.81, ["Neon"] = 6.57, ["Neon|Fly"] = 42.37, ["Neon|Ride"] = 103.42, ["Mega"] = 277.36}},
    ["rbxassetid://9482496753"] = {name = "King Penguin", prices = {["default"] = 2.1, ["Fly"] = 26.23, ["Ride"] = 17.05, ["Fly|Ride"] = 34.12, ["Neon"] = 19.07, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 141.48, ["Mega"] = 144.38, ["Mega|Ride"] = 266.42, ["Mega|Fly|Ride"] = 277.36}},
    ["rbxassetid://10489161125"] = {name = "Tanuki", prices = {["default"] = 3.93, ["Ride"] = 27.36, ["Fly|Ride"] = 246.75, ["Neon"] = 17.19, ["Neon|Fly|Ride"] = 628.81, ["Mega"] = 254.37, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 282.65}},
    ["rbxassetid://7126720060"] = {name = "Wyvern", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 14.91, ["Fly|Ride"] = 38.07, ["Neon"] = 36.75, ["Neon|Fly"] = 57.19, ["Neon|Ride"] = 35.28, ["Neon|Fly|Ride"] = 57.75, ["Mega"] = 233.63, ["Mega|Ride"] = 124.73, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://4506925800"] = {name = "Swan", prices = {["default"] = 59.06, ["Fly"] = 141.87, ["Ride"] = 101.63, ["Fly|Ride"] = 105.02, ["Neon"] = 261.19, ["Neon|Fly"] = 301.87, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 418.69, ["Mega|Ride"] = 1397.82, ["Mega|Fly|Ride"] = 1693.71}},
    ["rbxassetid://13621428133"] = {name = "Tortuga de la Isla", prices = {["default"] = 196.88, ["Fly"] = 381.2, ["Ride"] = 244.42, ["Fly|Ride"] = 317.28, ["Neon"] = 2117.38, ["Neon|Ride"] = 1055.4, ["Neon|Fly|Ride"] = 963.29, ["Mega"] = 10585.57, ["Mega|Fly|Ride"] = 3576.33}},
    ["rbxassetid://6684832189"] = {name = "Lamb", prices = {["default"] = 71.85, ["Fly"] = 84, ["Ride"] = 72.19, ["Fly|Ride"] = 122.81, ["Neon"] = 367.5, ["Neon|Ride"] = 275.23, ["Neon|Fly|Ride"] = 367.5, ["Mega|Fly|Ride"] = 1045.88}},
    ["rbxassetid://122365328950491"] = {name = "Blossom Snake", prices = {["default"] = 2.61, ["Ride"] = 22.84, ["Fly|Ride"] = 103.76, ["Neon"] = 20.56, ["Neon|Ride"] = 52.5, ["Mega"] = 128.07, ["Mega|Ride"] = 122.07, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://14360919997"] = {name = "Toasty Red Panda", prices = {["default"] = 8.77, ["Ride"] = 26.25, ["Fly|Ride"] = 136.97, ["Neon"] = 48.57, ["Neon|Ride"] = 99.52, ["Neon|Fly|Ride"] = 184.21, ["Mega"] = 279.47, ["Mega|Ride"] = 297.82, ["Mega|Fly|Ride"] = 444.61}},
    ["rbxassetid://3181727278"] = {name = "Rabbit", prices = {["default"] = 2.1, ["Fly"] = 30.55, ["Ride"] = 15.73, ["Fly|Ride"] = 127.03, ["Neon"] = 3.93, ["Neon|Ride"] = 27.83, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 57.18, ["Mega|Fly"] = 111.85, ["Mega|Ride"] = 99.53, ["Mega|Fly|Ride"] = 172.57}},
    ["rbxassetid://14782579567"] = {name = "Nightmare Owl", prices = {["default"] = 2.1, ["Fly"] = 42, ["Ride"] = 21.19, ["Fly|Ride"] = 104.99, ["Neon"] = 31.5, ["Neon|Ride"] = 89.18, ["Neon|Fly|Ride"] = 107.28, ["Mega"] = 316.52, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 864.94}},
    ["rbxassetid://6498256342"] = {name = "Narwhal", prices = {["default"] = 2.1, ["Fly"] = 26.84, ["Ride"] = 17.05, ["Fly|Ride"] = 42, ["Neon"] = 10.26, ["Neon|Ride"] = 26.82, ["Neon|Fly|Ride"] = 99.52, ["Mega"] = 127.32, ["Mega|Ride"] = 129.94, ["Mega|Fly|Ride"] = 190.32}},
    ["rbxassetid://9227407648"] = {name = "Ibex", prices = {["default"] = 2.1, ["Ride"] = 24.36, ["Fly|Ride"] = 328.13, ["Neon"] = 34.12, ["Neon|Ride"] = 84.47, ["Neon|Fly|Ride"] = 63.52, ["Mega"] = 273.12, ["Mega|Ride"] = 141.87}},
    ["rbxassetid://16440727263"] = {name = "Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 28.6, ["Ride"] = 15.75, ["Neon"] = 2.1, ["Neon|Fly"] = 61.64, ["Neon|Ride"] = 23.3, ["Neon|Fly|Ride"] = 71.35, ["Mega"] = 10.5, ["Mega|Ride"] = 24.94, ["Mega|Fly|Ride"] = 81.03}},
    ["rbxassetid://10318106327"] = {name = "Yellow Butterfly", prices = {["default"] = 2.1, ["Fly"] = 55.31, ["Ride"] = 15.81, ["Fly|Ride"] = 56.44, ["Neon"] = 7.88, ["Neon|Fly"] = 70.95, ["Neon|Ride"] = 32.94, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 103.69, ["Mega|Ride"] = 111.57, ["Mega|Fly|Ride"] = 169.39}},
    ["rbxassetid://13894169749"] = {name = "Black Kite", prices = {["default"] = 2.1, ["Fly"] = 36.99, ["Ride"] = 18.38, ["Fly|Ride"] = 91.88, ["Neon"] = 20.12, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 127.03, ["Mega"] = 137.63, ["Mega|Fly|Ride"] = 270.38}},
    ["rbxassetid://4506925595"] = {name = "Polar Bear", prices = {["default"] = 99.75, ["Fly"] = 182.61, ["Ride"] = 152.98, ["Fly|Ride"] = 228.38, ["Neon"] = 532.87, ["Neon|Fly"] = 526.32, ["Neon|Ride"] = 540.44, ["Neon|Fly|Ride"] = 577.49, ["Mega|Fly|Ride"] = 1706.25}},
    ["rbxassetid://14639006189"] = {name = "Canada Goose", prices = {["default"] = 6.57, ["Fly|Ride"] = 304.73, ["Neon"] = 52.5, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 892.38, ["Mega"] = 282.19, ["Mega|Ride"] = 353.58, ["Mega|Fly|Ride"] = 317.58}},
    ["rbxassetid://5721844402"] = {name = "Triceratops", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 15.59, ["Fly|Ride"] = 74.72, ["Neon"] = 6.57, ["Neon|Fly"] = 152.93, ["Neon|Ride"] = 30.85, ["Neon|Fly|Ride"] = 128.51, ["Mega"] = 244.39, ["Mega|Ride"] = 197.97, ["Mega|Fly|Ride"] = 167.21}},
    ["rbxassetid://83805820117149"] = {name = "Golden Jaguar", prices = {["default"] = 19.74, ["Ride"] = 81.48, ["Fly|Ride"] = 156.19, ["Neon"] = 78.59, ["Neon|Ride"] = 152.93, ["Neon|Fly|Ride"] = 184.21, ["Mega"] = 409.68, ["Mega|Ride"] = 418.15, ["Mega|Fly|Ride"] = 380.63}},
    ["rbxassetid://13936754497"] = {name = "Pinocchio", prices = {["default"] = 2.1}},
    ["rbxassetid://17059776562"] = {name = "Ankylosaurus", prices = {["default"] = 2.1, ["Ride"] = 27.83, ["Neon"] = 43.47, ["Neon|Fly|Ride"] = 609.37, ["Mega"] = 239.25, ["Mega|Ride"] = 353.58, ["Mega|Fly|Ride"] = 524.9}},
    ["rbxassetid://3181727813"] = {name = "Horse", prices = {["default"] = 28.86, ["Fly"] = 31.47, ["Ride"] = 30.19, ["Fly|Ride"] = 50.69, ["Neon|Fly"] = 101818.18, ["Neon|Fly|Ride"] = 99.52, ["Mega"] = 2117.13, ["Mega|Fly|Ride"] = 1464}},
    ["rbxassetid://101098195340953"] = {name = "Mexican Wolf", prices = {["default"] = 2.1, ["Ride"] = 28.6, ["Neon"] = 2.1, ["Neon|Ride"] = 28.77, ["Neon|Fly|Ride"] = 112.22, ["Mega"] = 24.4, ["Mega|Fly"] = 171.19, ["Mega|Ride"] = 85.6, ["Mega|Fly|Ride"] = 156.85}},
    ["rbxassetid://13894408663"] = {name = "Seagull", prices = {["default"] = 2.59, ["Ride"] = 30.82, ["Fly|Ride"] = 99.52, ["Neon"] = 42.37, ["Neon|Fly|Ride"] = 214.55, ["Mega"] = 91.88, ["Mega|Fly"] = 381.15, ["Mega|Ride"] = 141.87, ["Mega|Fly|Ride"] = 253}},
    ["rbxassetid://6998403532"] = {name = "Sasquatch", prices = {["default"] = 2.1, ["Fly"] = 28.6, ["Ride"] = 15.43, ["Fly|Ride"] = 50.23, ["Neon"] = 12.69, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 25.04, ["Neon|Fly|Ride"] = 62.76, ["Mega"] = 141.99, ["Mega|Ride"] = 116.81, ["Mega|Fly|Ride"] = 228.96}},
    ["rbxassetid://108348392849720"] = {name = "Water Opossum", prices = {["default"] = 2.1, ["Ride"] = 65.63, ["Fly|Ride"] = 125.98, ["Neon"] = 3.28, ["Neon|Ride"] = 26.64, ["Mega"] = 28.88, ["Mega|Ride"] = 69.51, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://11758575705"] = {name = "Moon Rabbit", prices = {["default"] = 32.8, ["Fly"] = 52.5, ["Ride"] = 76.52, ["Neon"] = 131.29, ["Neon|Fly"] = 423.49, ["Neon|Ride"] = 225.75, ["Neon|Fly|Ride"] = 476.37, ["Mega"] = 853.13, ["Mega|Ride"] = 761.24, ["Mega|Fly|Ride"] = 826.88}},
    ["rbxassetid://15922874831"] = {name = "Roadrunner", prices = {["default"] = 3.82, ["Ride"] = 31.5, ["Fly|Ride"] = 170.62, ["Neon"] = 124.59, ["Mega"] = 207.38, ["Mega|Ride"] = 198.02, ["Mega|Fly|Ride"] = 969.66}},
    ["rbxassetid://6060988175"] = {name = "Snowman", prices = {["default"] = 2.1, ["Fly"] = 32.82, ["Ride"] = 21, ["Fly|Ride"] = 55.13, ["Neon"] = 10.5, ["Neon|Fly"] = 70.93, ["Neon|Ride"] = 40.62, ["Neon|Fly|Ride"] = 82.18, ["Mega"] = 196.86, ["Mega|Ride"] = 152.78, ["Mega|Fly|Ride"] = 203.44}},
    ["rbxassetid://12720029414"] = {name = "Wood Pigeon", prices = {["default"] = 108.3, ["Fly"] = 433.13, ["Ride"] = 141.87, ["Neon"] = 420, ["Neon|Fly|Ride"] = 565.29, ["Mega|Ride"] = 1753.5, ["Mega|Fly|Ride"] = 1765.35}},
    ["rbxassetid://136340738568203"] = {name = "Mr Whiskerpips", prices = {["default"] = 9.18, ["Fly"] = 52.5, ["Ride"] = 32.81, ["Fly|Ride"] = 78.75, ["Neon"] = 65.62, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 105.88, ["Mega"] = 315, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 383.04}},
    ["rbxassetid://127204329704553"] = {name = "German Shepherd", prices = {["default"] = 62.93, ["Fly"] = 118.12, ["Ride"] = 92.11, ["Fly|Ride"] = 228.1, ["Neon"] = 223.13, ["Neon|Ride"] = 225.75, ["Neon|Fly|Ride"] = 396.51, ["Mega"] = 1005.64, ["Mega|Ride"] = 950.01, ["Mega|Fly|Ride"] = 988.88}},
    ["rbxassetid://99868640713300"] = {name = "Puptune", prices = {["default"] = 17.83, ["Ride"] = 52.5, ["Fly|Ride"] = 104.98, ["Neon"] = 77.44, ["Neon|Ride"] = 124.68, ["Neon|Fly|Ride"] = 272.75, ["Mega"] = 334.69, ["Mega|Ride"] = 325.5, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://9993276067"] = {name = "2022 Uplift Butterfly", prices = {["default"] = 8.14, ["Fly"] = 47.32, ["Ride"] = 28.7, ["Fly|Ride"] = 91.05, ["Neon|Ride"] = 141.86, ["Neon|Fly|Ride"] = 211.8, ["Mega|Ride"] = 1058.57, ["Mega|Fly|Ride"] = 471.09}},
    ["rbxassetid://136574776317301"] = {name = "Sweetheart Rat", prices = {["default"] = 9.19, ["Ride"] = 48.7, ["Neon"] = 72.07, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 268.89, ["Mega"] = 236.25, ["Mega|Ride"] = 260.08, ["Mega|Fly|Ride"] = 477.1}},
    ["rbxassetid://17649489402"] = {name = "Cow Calf", prices = {["default"] = 6.64, ["Ride"] = 38.93, ["Neon"] = 69.89, ["Neon|Ride"] = 56.05, ["Neon|Fly|Ride"] = 282.65, ["Mega"] = 223.13, ["Mega|Ride"] = 211.32, ["Mega|Fly|Ride"] = 381.72}},
    ["rbxassetid://77869404304609"] = {name = "Budgie Witch", prices = {["default"] = 2.1, ["Ride"] = 33.89, ["Fly|Ride"] = 65.63, ["Neon"] = 2.1, ["Neon|Fly"] = 28.61, ["Neon|Ride"] = 45.71, ["Mega"] = 11.82, ["Mega|Fly|Ride"] = 706.07}},
    ["rbxassetid://111676861947081"] = {name = "The Black Dog", prices = {["default"] = 2.1, ["Ride"] = 24.36, ["Neon"] = 7.87, ["Neon|Fly"] = 105.89, ["Neon|Ride"] = 49.77, ["Mega"] = 90.56, ["Mega|Ride"] = 226.55, ["Mega|Fly|Ride"] = 317.58}},
    ["rbxassetid://13104122472"] = {name = "Borhyaena Gigantica", prices = {["default"] = 2.63, ["Ride"] = 57.18, ["Neon"] = 19.69, ["Neon|Ride"] = 295.32, ["Mega"] = 336, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://105232492496005"] = {name = "Firefighter Gibbon", prices = {["default"] = 4.11, ["Ride"] = 76.48, ["Neon"] = 16.58, ["Neon|Ride"] = 78.72, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 91.88, ["Mega|Ride"] = 157.66, ["Mega|Fly|Ride"] = 282.65}},
    ["rbxassetid://3409443514"] = {name = "Elephant", prices = {["default"] = 630, ["Ride"] = 653.63, ["Fly|Ride"] = 694.19, ["Neon|Ride"] = 2039.22, ["Neon|Fly|Ride"] = 2100, ["Mega|Fly|Ride"] = 5878.95}},
    ["rbxassetid://10137833682"] = {name = "Brown-Chested Pheasant", prices = {["default"] = 4.47, ["Fly"] = 57.18, ["Ride"] = 19.9, ["Fly|Ride"] = 70.76, ["Neon"] = 33.89, ["Neon|Ride"] = 84.48, ["Mega"] = 219.63, ["Mega|Ride"] = 278.44, ["Mega|Fly|Ride"] = 281.58}},
    ["rbxassetid://12490691849"] = {name = "Gecko", prices = {["default"] = 8.49, ["Fly"] = 70.88, ["Ride"] = 23.45, ["Fly|Ride"] = 70.76, ["Neon"] = 42.24, ["Neon|Fly"] = 315, ["Neon|Ride"] = 79.41, ["Neon|Fly|Ride"] = 190.59, ["Mega"] = 271.88, ["Mega|Ride"] = 221.03, ["Mega|Fly|Ride"] = 336}},
    ["rbxassetid://9913459163"] = {name = "Trapdoor Snail", prices = {["default"] = 2.1, ["Fly"] = 27.54, ["Ride"] = 22.2, ["Fly|Ride"] = 317.58, ["Neon"] = 22.23, ["Mega"] = 304.69, ["Mega|Ride"] = 354.38, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://124413732651376"] = {name = "Gumball Caterpillar", prices = {["default"] = 2.1, ["Fly"] = 27.54, ["Ride"] = 19.69, ["Fly|Ride"] = 74.34, ["Neon"] = 7.88, ["Neon|Ride"] = 36.66, ["Neon|Fly|Ride"] = 105, ["Mega"] = 59.07, ["Mega|Fly"] = 169.39, ["Mega|Ride"] = 94.5, ["Mega|Fly|Ride"] = 191.63}},
    ["rbxassetid://96107383056013"] = {name = "Gummy Guana", prices = {["default"] = 2.1, ["Ride"] = 19.05, ["Neon"] = 2.1, ["Neon|Ride"] = 40.15, ["Mega"] = 17.04, ["Mega|Fly"] = 91.05, ["Mega|Fly|Ride"] = 252.2}},
    ["rbxassetid://3261465951"] = {name = "Pet Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://11245006051"] = {name = "Therapy Dog", prices = {["default"] = 4.86, ["Ride"] = 39.38, ["Neon"] = 87.88, ["Neon|Ride"] = 139.36, ["Neon|Fly|Ride"] = 381.09, ["Mega"] = 423.45, ["Mega|Ride"] = 341.25, ["Mega|Fly|Ride"] = 947.43}},
    ["rbxassetid://76323474173289"] = {name = "Kelp Crewmate", prices = {["default"] = 2.1, ["Neon"] = 3.94, ["Neon|Ride"] = 45.94, ["Mega"] = 40.69, ["Mega|Ride"] = 63, ["Mega|Fly|Ride"] = 358.86}},
    ["rbxassetid://14978701264"] = {name = "Scarecrow Horse", prices = {["default"] = 2.1, ["Fly"] = 42, ["Ride"] = 21.19, ["Fly|Ride"] = 328.12, ["Neon"] = 13.13, ["Neon|Fly"] = 42, ["Neon|Ride"] = 87.94, ["Neon|Fly|Ride"] = 194.99, ["Mega"] = 136.45, ["Mega|Ride"] = 140.44, ["Mega|Fly|Ride"] = 202.2}},
    ["rbxassetid://3409443801"] = {name = "Lion", prices = {["default"] = 456.5, ["Fly"] = 756.89, ["Ride"] = 471.19, ["Fly|Ride"] = 498.75, ["Neon|Ride"] = 1420.92, ["Neon|Fly|Ride"] = 1968.75, ["Mega|Fly|Ride"] = 6633.99}},
    ["rbxassetid://13979014954"] = {name = "Fossa", prices = {["default"] = 4.72, ["Fly"] = 196.88, ["Ride"] = 70.94, ["Neon"] = 34.13, ["Neon|Ride"] = 130.2, ["Mega"] = 211.32, ["Mega|Ride"] = 213.41, ["Mega|Fly|Ride"] = 421.32}},
    ["rbxassetid://137886461285917"] = {name = "Angus Cow", prices = {["default"] = 2.1, ["Ride"] = 24.25, ["Neon"] = 3.82, ["Neon|Fly"] = 30.82, ["Neon|Ride"] = 29.69, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 40.24, ["Mega|Fly"] = 127.03, ["Mega|Ride"] = 82.69, ["Mega|Fly|Ride"] = 212.63}},
    ["rbxassetid://128343324254978"] = {name = "Blue Cat", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Neon"] = 2.1, ["Neon|Ride"] = 65.49, ["Mega"] = 15.39, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://79274485636628"] = {name = "Indian Flying Fox", prices = {["default"] = 8.44, ["Fly"] = 60.38, ["Ride"] = 37.65, ["Fly|Ride"] = 126.71, ["Neon"] = 36.52, ["Neon|Ride"] = 48.7, ["Neon|Fly|Ride"] = 154.88, ["Mega"] = 273.89, ["Mega|Fly"] = 282.65, ["Mega|Ride"] = 248.58, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://96039704958671"] = {name = "Singularity Pisces", prices = {["default"] = 10.84, ["Ride"] = 40.69, ["Fly|Ride"] = 141.87, ["Neon"] = 244.18, ["Neon|Fly|Ride"] = 845.78, ["Mega"] = 535.34, ["Mega|Ride"] = 912.92, ["Mega|Fly|Ride"] = 954.85}},
    ["rbxassetid://12489494348"] = {name = "Komodo Dragon", prices = {["default"] = 39.38, ["Neon"] = 44.63, ["Mega"] = 456.47, ["Mega|Fly|Ride"] = 912.92}},
    ["rbxassetid://14360919129"] = {name = "Flaming Zebra", prices = {["default"] = 12.85, ["Ride"] = 52.5, ["Fly|Ride"] = 65.63, ["Neon"] = 73.58, ["Neon|Fly"] = 152.92, ["Neon|Ride"] = 125.98, ["Neon|Fly|Ride"] = 281.58, ["Mega"] = 508.12, ["Mega|Ride"] = 360.94, ["Mega|Fly|Ride"] = 563.16}},
    ["rbxassetid://108242367048842"] = {name = "Honey Badger", prices = {["default"] = 334.69, ["Ride"] = 341.25, ["Fly|Ride"] = 396.02, ["Neon"] = 1835.77, ["Neon|Ride"] = 1430.31, ["Neon|Fly|Ride"] = 3175.69, ["Mega|Fly|Ride"] = 3543.75}},
    ["rbxassetid://11119262646"] = {name = "Evil Chickatrice", prices = {["default"] = 2.5, ["Fly"] = 39.35, ["Ride"] = 18.25, ["Fly|Ride"] = 42.36, ["Neon"] = 52.45, ["Neon|Ride"] = 70.94, ["Neon|Fly|Ride"] = 141.87, ["Mega|Ride"] = 252.04, ["Mega|Fly|Ride"] = 254.06}},
    ["rbxassetid://120631772928905"] = {name = "Subzero Scorpion", prices = {["default"] = 2.63, ["Ride"] = 22.32, ["Fly|Ride"] = 278.54, ["Neon"] = 112.24, ["Neon|Ride"] = 196.88, ["Mega"] = 131.25, ["Mega|Fly|Ride"] = 1270.28}},
    ["rbxassetid://70394243440806"] = {name = "Ghostly Cat", prices = {["default"] = 7.48, ["Ride"] = 26.25, ["Fly|Ride"] = 211.74, ["Neon"] = 21.78, ["Neon|Ride"] = 90.56, ["Neon|Fly|Ride"] = 313.35, ["Mega"] = 171.94, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 254.62}},
    ["rbxassetid://108186720416551"] = {name = "Storm Condor", prices = {["default"] = 2.1, ["Ride"] = 28.6, ["Fly|Ride"] = 57.18, ["Neon"] = 6.13, ["Neon|Fly"] = 65.65, ["Neon|Ride"] = 105, ["Mega"] = 45.53, ["Mega|Fly"] = 107.28, ["Mega|Ride"] = 66.71}},
    ["rbxassetid://11181152874"] = {name = "Mule", prices = {["default"] = 31.49, ["Ride"] = 63.52, ["Fly|Ride"] = 133.39, ["Neon"] = 211.76, ["Neon|Ride"] = 285.83, ["Neon|Fly|Ride"] = 456.47, ["Mega"] = 988.71, ["Mega|Ride"] = 952.71, ["Mega|Fly|Ride"] = 948.04}},
    ["rbxassetid://94781392732758"] = {name = "Onza", prices = {["default"] = 2.1, ["Fly"] = 70.88, ["Ride"] = 23.78, ["Fly|Ride"] = 142.2, ["Neon"] = 9.85, ["Neon|Fly"] = 184.23, ["Neon|Ride"] = 41.99, ["Neon|Fly|Ride"] = 115.5, ["Mega"] = 57.75, ["Mega|Fly"] = 159.86, ["Mega|Ride"] = 89.25, ["Mega|Fly|Ride"] = 242.82}},
    ["rbxassetid://102763887893057"] = {name = "Cherub Chipmunk", prices = {["default"] = 2.1, ["Fly"] = 70.94, ["Ride"] = 28.49, ["Fly|Ride"] = 105.88, ["Neon"] = 3.93, ["Neon|Ride"] = 35.93, ["Neon|Fly|Ride"] = 89.02, ["Mega"] = 23.93, ["Mega|Fly"] = 84.5, ["Mega|Ride"] = 73.43, ["Mega|Fly|Ride"] = 182.6}},
    ["rbxassetid://104845330408668"] = {name = "Icy Porcupine", prices = {["default"] = 2.1, ["Ride"] = 17.13, ["Fly|Ride"] = 262.5, ["Neon"] = 6.55, ["Neon|Ride"] = 38.82, ["Neon|Fly|Ride"] = 472.49, ["Mega"] = 62.95, ["Mega|Ride"] = 122.51, ["Mega|Fly|Ride"] = 210.16}},
    ["rbxassetid://12597275903"] = {name = "White Sand Dollar", prices = {["default"] = 76.05, ["Fly"] = 141.87, ["Ride"] = 96.34, ["Fly|Ride"] = 152.44, ["Neon"] = 359.63, ["Neon|Fly"] = 423.49, ["Neon|Ride"] = 288.75, ["Neon|Fly|Ride"] = 652.98, ["Mega"] = 1057.51, ["Mega|Fly|Ride"] = 819}},
    ["rbxassetid://9901393350"] = {name = "Irish Water Spaniel", prices = {["default"] = 332.4, ["Ride"] = 351.75, ["Fly|Ride"] = 454.22, ["Neon|Ride"] = 1099.88, ["Neon|Fly|Ride"] = 1509.38, ["Mega"] = 12702.69, ["Mega|Fly|Ride"] = 5705.67}},
    ["rbxassetid://128640048014369"] = {name = "River Otter", prices = {["default"] = 2.1, ["Neon"] = 15.53, ["Mega"] = 72.19, ["Mega|Ride"] = 127.03, ["Mega|Fly|Ride"] = 328.27}},
    ["rbxassetid://138984599254588"] = {name = "Tree Sasquatch", prices = {["default"] = 2.1, ["Ride"] = 32.94, ["Neon"] = 10.28, ["Neon|Ride"] = 52.5, ["Mega"] = 42.36, ["Mega|Ride"] = 131.07, ["Mega|Fly|Ride"] = 239.56}},
    ["rbxassetid://15870220155"] = {name = "Vulture", prices = {["default"] = 2.57, ["Fly"] = 28.6, ["Ride"] = 53.82, ["Fly|Ride"] = 52.5, ["Neon"] = 30.82, ["Mega"] = 286.13}},
    ["rbxassetid://7734902490"] = {name = "Halloween Black Mummy Cat", prices = {["default"] = 2.1, ["Ride"] = 18.24, ["Fly|Ride"] = 43.32, ["Neon"] = 6.4, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 127.07, ["Mega"] = 50.35, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 156.69}},
    ["rbxassetid://116677376014234"] = {name = "Sunflower Friend", prices = {["default"] = 2.5, ["Ride"] = 160.92, ["Neon"] = 7.23, ["Mega"] = 30.72, ["Mega|Fly|Ride"] = 989.63}},
    ["rbxassetid://13186022212"] = {name = "Grinmoire", prices = {["default"] = 2.1, ["Fly"] = 57.22, ["Ride"] = 17.67, ["Fly|Ride"] = 45.94, ["Neon"] = 3.15, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 129.94, ["Mega"] = 33.16, ["Mega|Ride"] = 49.76, ["Mega|Fly|Ride"] = 139.28}},
    ["rbxassetid://11119263014"] = {name = "Chickatrice", prices = {["default"] = 2.1, ["Fly"] = 49.64, ["Ride"] = 16.9, ["Fly|Ride"] = 49.88, ["Neon"] = 11.53, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 60.17, ["Mega"] = 186.33, ["Mega|Ride"] = 111.22, ["Mega|Fly|Ride"] = 143.8}},
    ["rbxassetid://13104110160"] = {name = "Blue Ringed Octopus", prices = {["default"] = 45.94, ["Fly"] = 96.34, ["Ride"] = 70.88, ["Fly|Ride"] = 105, ["Neon"] = 188.47, ["Neon|Ride"] = 198.57, ["Mega"] = 417.38, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 663.74}},
    ["rbxassetid://16088265753"] = {name = "Flaming Fox", prices = {["default"] = 70.7, ["Fly"] = 120.69, ["Ride"] = 91.44, ["Fly|Ride"] = 199.03, ["Neon"] = 351.5, ["Neon|Fly"] = 444.66, ["Neon|Ride"] = 431.37, ["Neon|Fly|Ride"] = 634.09, ["Mega"] = 1690.28, ["Mega|Ride"] = 1369.37, ["Mega|Fly|Ride"] = 1369.37}},
    ["rbxassetid://84105347355723"] = {name = "Gibbon", prices = {["default"] = 2.1, ["Ride"] = 21, ["Fly|Ride"] = 105, ["Neon"] = 3.65, ["Neon|Ride"] = 36.01, ["Neon|Fly|Ride"] = 228.38, ["Mega"] = 28.88, ["Mega|Ride"] = 76.13, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://9543194411"] = {name = "Swordfish", prices = {["default"] = 2.1, ["Fly"] = 14.44, ["Ride"] = 15.74, ["Fly|Ride"] = 34.01, ["Neon"] = 2.1, ["Neon|Ride"] = 17.82, ["Neon|Fly|Ride"] = 42, ["Mega"] = 42.24, ["Mega|Fly"] = 168.91, ["Mega|Ride"] = 52.49, ["Mega|Fly|Ride"] = 197.97}},
    ["rbxassetid://11706157391"] = {name = "Steppe Lion", prices = {["default"] = 2.1, ["Ride"] = 16.25, ["Fly|Ride"] = 1312.5, ["Neon"] = 39.38, ["Neon|Ride"] = 31.77, ["Mega"] = 460.69, ["Mega|Ride"] = 417.37, ["Mega|Fly|Ride"] = 635.92}},
    ["rbxassetid://18119064023"] = {name = "Bald Eagle", prices = {["default"] = 254.06, ["Fly"] = 353.58, ["Ride"] = 400.14, ["Fly|Ride"] = 431.82, ["Neon|Ride"] = 1129.49, ["Neon|Fly|Ride"] = 1129.49, ["Mega|Fly|Ride"] = 5222.93}},
    ["rbxassetid://6060991172"] = {name = "Lynx", prices = {["default"] = 21, ["Ride"] = 50.93, ["Fly|Ride"] = 197.97, ["Neon"] = 150.23, ["Neon|Ride"] = 141.87, ["Neon|Fly|Ride"] = 223.13, ["Mega|Ride"] = 609.37, ["Mega|Fly|Ride"] = 609.37}},
    ["rbxassetid://10614198346"] = {name = "Pomeranian", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 17.2, ["Neon"] = 6.86, ["Neon|Ride"] = 36.04, ["Mega"] = 68.25, ["Mega|Ride"] = 126.77, ["Mega|Fly|Ride"] = 211.74}},
    ["rbxassetid://13663102008"] = {name = "Angler Fish", prices = {["default"] = 2.1, ["Fly"] = 211.74, ["Ride"] = 65.63, ["Neon"] = 108.83, ["Mega"] = 283.81}},
    ["rbxassetid://5067925193"] = {name = "Toy Monkey", prices = {["default"] = 30.17, ["Fly"] = 258.3, ["Ride"] = 38.82, ["Fly|Ride"] = 55.11, ["Neon"] = 95.29, ["Neon|Ride"] = 141.75, ["Neon|Fly|Ride"] = 197.97, ["Mega"] = 2540.55, ["Mega|Ride"] = 1835.55, ["Mega|Fly|Ride"] = 684.7}},
    ["rbxassetid://15698960105"] = {name = "Kookaburra", prices = {["default"] = 45.65, ["Fly"] = 122.12, ["Ride"] = 99.52, ["Fly|Ride"] = 117.15, ["Neon"] = 304.66, ["Neon|Ride"] = 456.47, ["Neon|Fly|Ride"] = 433.13, ["Mega"] = 3105.82, ["Mega|Fly|Ride"] = 2090.66}},
    ["rbxassetid://14266900917"] = {name = "Ring-tailed Lemur", prices = {["default"] = 270.36, ["Fly"] = 503.89, ["Ride"] = 375.81, ["Fly|Ride"] = 315, ["Neon"] = 1151.06, ["Neon|Ride"] = 1079.74, ["Neon|Fly|Ride"] = 1270.28, ["Mega"] = 4940.31, ["Mega|Fly|Ride"] = 3504.89}},
    ["rbxassetid://10467419131"] = {name = "Leopard Cat", prices = {["default"] = 9.96, ["Ride"] = 53.81, ["Fly|Ride"] = 113.29, ["Neon"] = 92.34, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 111.57, ["Neon|Fly|Ride"] = 148.87, ["Mega"] = 379.3, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://6498256485"] = {name = "Crab", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 15.73, ["Fly|Ride"] = 57.23, ["Neon"] = 7.86, ["Neon|Fly"] = 70.95, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 95.28, ["Mega|Ride"] = 90.46, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://5721843587"] = {name = "Glyptodon", prices = {["default"] = 2.63, ["Fly"] = 29.91, ["Ride"] = 16.79, ["Fly|Ride"] = 64.93, ["Neon"] = 84.72, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 221.87, ["Mega|Ride"] = 209.89, ["Mega|Fly|Ride"] = 278.76}},
    ["rbxassetid://13979141397"] = {name = "Giant Anteater", prices = {["default"] = 319.54, ["Ride"] = 334.48, ["Fly|Ride"] = 365.98, ["Neon"] = 1312.5, ["Neon|Ride"] = 1198.39, ["Neon|Fly|Ride"] = 1520.11, ["Mega"] = 6086.81, ["Mega|Fly|Ride"] = 5021}},
    ["rbxassetid://109730629255705"] = {name = "Ruddy Duck", prices = {["default"] = 2.1, ["Neon"] = 6.56, ["Neon|Fly|Ride"] = 118125, ["Mega"] = 35.43, ["Mega|Ride"] = 278.8}},
    ["rbxassetid://6498259006"] = {name = "Clownfish", prices = {["default"] = 3.29, ["Fly"] = 96.34, ["Ride"] = 16.54, ["Fly|Ride"] = 152.94, ["Neon"] = 35.35, ["Neon|Ride"] = 34.32, ["Neon|Fly|Ride"] = 72.19, ["Mega"] = 190.59, ["Mega|Ride"] = 152.93, ["Mega|Fly|Ride"] = 240.2}},
    ["rbxassetid://11758569695"] = {name = "Amami Rabbit", prices = {["default"] = 14.44, ["Ride"] = 95.28, ["Fly|Ride"] = 211.74, ["Neon"] = 91.88, ["Neon|Ride"] = 156.69, ["Neon|Fly|Ride"] = 624.22, ["Mega"] = 492.08, ["Mega|Ride"] = 563.16, ["Mega|Fly|Ride"] = 562.11}},
    ["rbxassetid://11505509482"] = {name = "Ice Wolf", prices = {["default"] = 61.11, ["Fly"] = 99.52, ["Ride"] = 68.8, ["Fly|Ride"] = 78.75, ["Neon|Ride"] = 459.38, ["Neon|Fly|Ride"] = 378, ["Mega|Fly|Ride"] = 1520.11}},
    ["rbxassetid://9994480266"] = {name = "Royal Palace Spaniel", prices = {["default"] = 20.6, ["Fly"] = 42, ["Ride"] = 31.5, ["Fly|Ride"] = 45.94, ["Neon"] = 127.07, ["Neon|Fly"] = 117.53, ["Neon|Ride"] = 98.44, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 706.07, ["Mega|Ride"] = 494.36, ["Mega|Fly|Ride"] = 627.56}},
    ["rbxassetid://100897154120273"] = {name = "Clumpty", prices = {["default"] = 2.1, ["Ride"] = 54.26, ["Neon"] = 2.1, ["Neon|Ride"] = 30.18, ["Mega"] = 15.75, ["Mega|Fly|Ride"] = 441.62}},
    ["rbxassetid://11108831285"] = {name = "Ocelot", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 19.69, ["Neon"] = 2.1, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 66.42, ["Mega"] = 15.74, ["Mega|Ride"] = 55, ["Mega|Fly|Ride"] = 102.41}},
    ["rbxassetid://99323773370664"] = {name = "Dire Wolf", prices = {["default"] = 2.1, ["Ride"] = 45.67, ["Fly|Ride"] = 91.31, ["Neon"] = 18.9, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 61.41, ["Neon|Fly|Ride"] = 137.42, ["Mega"] = 137.82, ["Mega|Fly"] = 304.69, ["Mega|Ride"] = 175.34, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://17649307413"] = {name = "Mini Pig", prices = {["default"] = 1770.57, ["Fly"] = 2060.63, ["Ride"] = 1837.5, ["Fly|Ride"] = 1924.13, ["Neon"] = 6775.6, ["Neon|Ride"] = 5184.82, ["Neon|Fly|Ride"] = 4676.03, ["Mega|Fly|Ride"] = 12757.5}},
    ["rbxassetid://12720029753"] = {name = "Border Collie", prices = {["default"] = 609.25, ["Fly"] = 682.5, ["Ride"] = 630.92, ["Fly|Ride"] = 706.07, ["Neon|Ride"] = 1835.55, ["Neon|Fly|Ride"] = 1835.55, ["Mega"] = 13693.6, ["Mega|Fly|Ride"] = 6714.93}},
    ["rbxassetid://4440866760"] = {name = "Pig", prices = {["default"] = 338.63, ["Fly"] = 420, ["Ride"] = 402.26, ["Fly|Ride"] = 462, ["Neon|Fly"] = 1164.57, ["Neon|Ride"] = 748.13, ["Neon|Fly|Ride"] = 787.5, ["Mega|Fly|Ride"] = 2493.75}},
    ["rbxassetid://4506925854"] = {name = "Arctic Fox", prices = {["default"] = 301.88, ["Fly"] = 357, ["Ride"] = 332.64, ["Fly|Ride"] = 393.74, ["Neon"] = 851.5, ["Neon|Fly"] = 3043.1, ["Neon|Ride"] = 787.5, ["Neon|Fly|Ride"] = 749.44, ["Mega|Fly|Ride"] = 2961.86}},
    ["rbxassetid://11758575618"] = {name = "Black Moon Bear", prices = {["default"] = 2.1, ["Fly"] = 39.37, ["Ride"] = 14.86, ["Fly|Ride"] = 63.58, ["Neon"] = 6.57, ["Neon|Fly"] = 152.92, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 68.34, ["Mega"] = 52.5, ["Mega|Ride"] = 211.74, ["Mega|Fly|Ride"] = 141.87}},
    ["rbxassetid://15547272520"] = {name = "Christmas Pudding Pup", prices = {["default"] = 131.25, ["Fly"] = 211.74, ["Ride"] = 152.94, ["Fly|Ride"] = 228.37, ["Neon"] = 685.29, ["Neon|Ride"] = 590.63, ["Neon|Fly|Ride"] = 589.58, ["Mega"] = 3810.82, ["Mega|Ride"] = 3161.92, ["Mega|Fly|Ride"] = 2065.88}},
    ["rbxassetid://78519945248690"] = {name = "Zombie Chick", prices = {["default"] = 2.1, ["Fly"] = 183.75, ["Ride"] = 24.36, ["Neon"] = 3.94, ["Neon|Ride"] = 53.82, ["Mega"] = 61.35, ["Mega|Ride"] = 87.87, ["Mega|Fly|Ride"] = 170.63}},
    ["rbxassetid://10357178561"] = {name = "Ibis", prices = {["default"] = 2.1, ["Fly"] = 19.06, ["Ride"] = 16.79, ["Fly|Ride"] = 49.88, ["Neon"] = 3.94, ["Neon|Ride"] = 41.29, ["Neon|Fly|Ride"] = 63.35, ["Mega"] = 143.35, ["Mega|Ride"] = 124.92, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://96759122303055"] = {name = "Clubtail Dragonfly", prices = {["default"] = 2.1, ["Neon"] = 3.93, ["Neon|Ride"] = 76.47, ["Neon|Fly|Ride"] = 112.96, ["Mega"] = 23.07}},
    ["rbxassetid://12778628897"] = {name = "Karate Gorilla", prices = {["default"] = 50.92, ["Fly|Ride"] = 209.89, ["Neon"] = 262.57, ["Neon|Ride"] = 420, ["Mega"] = 2117.13, ["Mega|Ride"] = 719.83, ["Mega|Fly|Ride"] = 972.57}},
    ["rbxassetid://13104121371"] = {name = "Poison Dart Frog", prices = {["default"] = 2.1, ["Fly"] = 21.08, ["Ride"] = 19.29, ["Neon"] = 26.25, ["Neon|Ride"] = 36.01, ["Mega"] = 80.38, ["Mega|Ride"] = 211.74}},
    ["rbxassetid://71881209536633"] = {name = "Humbug", prices = {["default"] = 2.1, ["Ride"] = 19.09, ["Neon"] = 2.1, ["Neon|Fly"] = 40.24, ["Neon|Ride"] = 27.38, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 17, ["Mega|Ride"] = 42.36, ["Mega|Fly|Ride"] = 107.28}},
    ["rbxassetid://11109314958"] = {name = "Ghost Wolf", prices = {["default"] = 2.1, ["Fly"] = 32.82, ["Ride"] = 17.52, ["Fly|Ride"] = 45.68, ["Neon"] = 6.57, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 23.07, ["Neon|Fly|Ride"] = 68.49, ["Mega"] = 56.42, ["Mega|Fly"] = 105, ["Mega|Ride"] = 77.44, ["Mega|Fly|Ride"] = 195.57}},
    ["rbxassetid://16088267136"] = {name = "Wildfire Hawk", prices = {["default"] = 6.36, ["Fly"] = 28.6, ["Ride"] = 25.4, ["Fly|Ride"] = 68.49, ["Neon"] = 35.76, ["Neon|Ride"] = 47.25, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 189.5, ["Mega|Ride"] = 405.44, ["Mega|Fly|Ride"] = 1004.07}},
    ["rbxassetid://16898328648"] = {name = "Preppy Capuchin Monkey", prices = {["default"] = 18.38, ["Ride"] = 47.67, ["Fly|Ride"] = 107.29, ["Neon"] = 22.83, ["Neon|Ride"] = 141.87, ["Mega"] = 456.47, ["Mega|Ride"] = 550.46}},
    ["rbxassetid://15921713413"] = {name = "Thorny Devil", prices = {["default"] = 2.1, ["Ride"] = 22.31, ["Fly|Ride"] = 141.87, ["Neon"] = 32.82, ["Neon|Fly|Ride"] = 684.7, ["Mega"] = 471.07, ["Mega|Ride"] = 458.07}},
    ["rbxassetid://16441364976"] = {name = "Gold Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 25.72, ["Ride"] = 20.08, ["Fly|Ride"] = 70.94, ["Neon"] = 3.92, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 131.24, ["Mega"] = 43.32, ["Mega|Fly"] = 84.71, ["Mega|Ride"] = 124.95, ["Mega|Fly|Ride"] = 196.29}},
    ["rbxassetid://8077189117"] = {name = "Puffin", prices = {["default"] = 98.44, ["Fly"] = 264.85, ["Ride"] = 122.12, ["Fly|Ride"] = 217.88, ["Neon"] = 1270.43, ["Neon|Fly"] = 609.31, ["Neon|Ride"] = 706.07, ["Neon|Fly|Ride"] = 706.07, ["Mega"] = 8468.46, ["Mega|Ride"] = 2820, ["Mega|Fly|Ride"] = 2540.55}},
    ["rbxassetid://8663441120"] = {name = "Lunar Tiger", prices = {["default"] = 2.1, ["Fly"] = 15.84, ["Ride"] = 14.89, ["Fly|Ride"] = 39.37, ["Neon"] = 2.1, ["Neon|Ride"] = 15.94, ["Neon|Fly|Ride"] = 71.91, ["Mega"] = 26.23, ["Mega|Fly"] = 141.87, ["Mega|Ride"] = 47.45, ["Mega|Fly|Ride"] = 118.13}},
    ["rbxassetid://17174216294"] = {name = "Skunk", prices = {["default"] = 11.53, ["Fly"] = 26.25, ["Ride"] = 52.5, ["Neon"] = 72.74, ["Neon|Ride"] = 141.87, ["Neon|Fly|Ride"] = 211.74, ["Mega"] = 257.9, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 1058.57}},
    ["rbxassetid://13981141292"] = {name = "Kiwi", prices = {["default"] = 27.56, ["Ride"] = 91.31, ["Neon"] = 141.88, ["Neon|Ride"] = 413.89, ["Mega"] = 920.96, ["Mega|Ride"] = 920.14, ["Mega|Fly|Ride"] = 826.88}},
    ["rbxassetid://3409443617"] = {name = "Meerkat", prices = {["default"] = 206.06, ["Ride"] = 226.14, ["Fly|Ride"] = 410.74, ["Neon"] = 787.5, ["Neon|Ride"] = 699.57, ["Neon|Fly|Ride"] = 741, ["Mega|Fly|Ride"] = 3195.19}},
    ["rbxassetid://99042906016947"] = {name = "Seafoam Butterfly", prices = {["default"] = 15.27, ["Neon"] = 68.25, ["Mega"] = 287.44, ["Mega|Ride"] = 341.25, ["Mega|Fly|Ride"] = 1270.28}},
    ["rbxassetid://15504847683"] = {name = "Gingerbread Hare", prices = {["default"] = 7.61, ["Fly"] = 47.25, ["Ride"] = 49.87, ["Fly|Ride"] = 249.83, ["Neon"] = 118.13, ["Neon|Ride"] = 485.63, ["Neon|Fly|Ride"] = 282.65, ["Mega"] = 663.74, ["Mega|Ride"] = 473.82, ["Mega|Fly|Ride"] = 431.82}},
    ["rbxassetid://15302316802"] = {name = "Peppermint Penguin", prices = {["default"] = 976.5, ["Fly"] = 1439.82, ["Ride"] = 958.13, ["Fly|Ride"] = 1061.82, ["Neon|Ride"] = 3675, ["Neon|Fly|Ride"] = 3213, ["Mega|Fly|Ride"] = 9880.59}},
    ["rbxassetid://10318106124"] = {name = "Scarlet Butterfly", prices = {["default"] = 3.92, ["Fly"] = 21, ["Ride"] = 20.12, ["Fly|Ride"] = 68.49, ["Neon"] = 27.44, ["Neon|Fly"] = 61.63, ["Neon|Ride"] = 49.77, ["Neon|Fly|Ride"] = 105.88, ["Mega"] = 278.41, ["Mega|Fly|Ride"] = 437.07}},
    ["rbxassetid://14145989411"] = {name = "Toy Poodle", prices = {["default"] = 3.56, ["Fly"] = 13972.95, ["Ride"] = 45.94, ["Neon"] = 30.19, ["Neon|Ride"] = 99.52, ["Mega"] = 345.85, ["Mega|Fly"] = 525, ["Mega|Ride"] = 152.93, ["Mega|Fly|Ride"] = 441.62}},
    ["rbxassetid://82833859118891"] = {name = "Snowy Mammoth", prices = {["default"] = 2.1, ["Ride"] = 24.29, ["Fly|Ride"] = 56.44, ["Neon"] = 10.5, ["Neon|Ride"] = 58.21, ["Neon|Fly|Ride"] = 211.74, ["Mega"] = 93.18, ["Mega|Ride"] = 119.06, ["Mega|Fly|Ride"] = 270.37}},
    ["rbxassetid://12917346501"] = {name = "Happy Duckling", prices = {["default"] = 13.13, ["Fly"] = 71.03, ["Ride"] = 44.63, ["Fly|Ride"] = 93.77, ["Neon"] = 81.57, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 97.13, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 474.3, ["Mega|Ride"] = 388.5, ["Mega|Fly|Ride"] = 425.25}},
    ["rbxassetid://7064993901"] = {name = "2021 Uplift Butterfly", prices = {["default"] = 2.1, ["Fly"] = 28.39, ["Ride"] = 19.05, ["Fly|Ride"] = 41.08, ["Neon"] = 24.93, ["Neon|Fly"] = 37.07, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 73.5, ["Mega"] = 160.12, ["Mega|Ride"] = 118.12, ["Mega|Fly|Ride"] = 179.61}},
    ["rbxassetid://10926054144"] = {name = "Slug", prices = {["default"] = 2.1, ["Ride"] = 27.75, ["Neon"] = 10.6, ["Neon|Fly"] = 13125, ["Neon|Ride"] = 42, ["Mega"] = 93.11, ["Mega|Ride"] = 111.78}},
    ["rbxassetid://11571113906"] = {name = "Glacier Moth", prices = {["default"] = 118.13, ["Ride"] = 183.38, ["Fly|Ride"] = 304.5, ["Neon"] = 846.97, ["Neon|Fly"] = 761.08, ["Neon|Ride"] = 912.92, ["Neon|Fly|Ride"] = 735, ["Mega|Fly|Ride"] = 3336.59}},
    ["rbxassetid://73641371341710"] = {name = "Ice Cube", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 17.07, ["Neon"] = 5.8, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 64.32, ["Mega|Ride"] = 91.59, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://13077767764"] = {name = "Eel", prices = {["default"] = 5.65, ["Fly"] = 42.36, ["Ride"] = 39.38, ["Neon|Ride"] = 282.65, ["Mega"] = 125.98, ["Mega|Ride"] = 163.53, ["Mega|Fly|Ride"] = 409.68}},
    ["rbxassetid://134995672989153"] = {name = "Hammerhead Shark", prices = {["default"] = 3.99, ["Fly"] = 55.06, ["Ride"] = 42.36, ["Neon"] = 10.28, ["Neon|Ride"] = 52.5, ["Mega"] = 91.88, ["Mega|Ride"] = 136.54, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://15555939727"] = {name = "Snow Monkey", prices = {["default"] = 91.87, ["Fly"] = 196.77, ["Ride"] = 157.49, ["Fly|Ride"] = 271.69, ["Neon"] = 528.23, ["Neon|Ride"] = 480.59, ["Neon|Fly|Ride"] = 627.83, ["Mega"] = 1643.24, ["Mega|Ride"] = 1674.05, ["Mega|Fly|Ride"] = 1508.07}},
    ["rbxassetid://11758575992"] = {name = "Water Rabbit", prices = {["default"] = 33.89, ["Ride"] = 49.77, ["Fly|Ride"] = 529.29, ["Neon"] = 136.96, ["Neon|Ride"] = 228.24, ["Neon|Fly|Ride"] = 367.5, ["Mega"] = 498.75, ["Mega|Ride"] = 769.58, ["Mega|Fly|Ride"] = 532.93}},
    ["rbxassetid://90987982535884"] = {name = "Great Pyrenees", prices = {["default"] = 20.97, ["Ride"] = 45.94, ["Neon"] = 65.63, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 259.05, ["Mega"] = 420, ["Mega|Ride"] = 393.74, ["Mega|Fly|Ride"] = 466.85}},
    ["rbxassetid://84560154336174"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 30.87, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 31.5, ["Mega|Ride"] = 70.38, ["Mega|Fly|Ride"] = 273.78}},
    ["rbxassetid://4506847061"] = {name = "Reindeer", prices = {["default"] = 32.8, ["Fly"] = 78.75, ["Ride"] = 85.29, ["Fly|Ride"] = 157.5, ["Neon"] = 220.49, ["Neon|Fly"] = 250.43, ["Neon|Ride"] = 280.73, ["Neon|Fly|Ride"] = 325.5, ["Mega|Fly|Ride"] = 549.98}},
    ["rbxassetid://98687388677942"] = {name = "Moonpine", prices = {["default"] = 2.1, ["Fly"] = 19.06, ["Ride"] = 21.19, ["Neon"] = 6.57, ["Neon|Fly|Ride"] = 588, ["Mega"] = 38.03, ["Mega|Ride"] = 98.44}},
    ["rbxassetid://11109032702"] = {name = "Green Amazon", prices = {["default"] = 12.71, ["Fly"] = 53.66, ["Ride"] = 30.82, ["Fly|Ride"] = 83.64, ["Neon"] = 91.07, ["Neon|Ride"] = 41.55, ["Neon|Fly|Ride"] = 99.52, ["Mega|Ride"] = 328.17, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://3743730108"] = {name = "Black Panther", prices = {["default"] = 66.39, ["Ride"] = 92.74, ["Fly|Ride"] = 153.01, ["Neon"] = 280.03, ["Neon|Ride"] = 262.49, ["Neon|Fly|Ride"] = 518.62, ["Mega|Ride"] = 1806.97, ["Mega|Fly|Ride"] = 1545.51}},
    ["rbxassetid://3181727398"] = {name = "Chocolate Labrador", prices = {["default"] = 2.1, ["Fly"] = 40.14, ["Ride"] = 17.13, ["Fly|Ride"] = 47.25, ["Neon"] = 2.1, ["Neon|Fly"] = 22.91, ["Neon|Ride"] = 19.06, ["Neon|Fly|Ride"] = 40.68, ["Mega"] = 21.19, ["Mega|Fly"] = 99.52, ["Mega|Ride"] = 41.29, ["Mega|Fly|Ride"] = 107.56}},
    ["rbxassetid://134636987874448"] = {name = "Nebula Snake", prices = {["default"] = 2.1, ["Ride"] = 39.38, ["Fly|Ride"] = 514.99, ["Neon"] = 14.43, ["Neon|Ride"] = 89.25, ["Neon|Fly|Ride"] = 146.27, ["Mega"] = 204.84, ["Mega|Fly|Ride"] = 357.67}},
    ["rbxassetid://13104122150"] = {name = "Hippo", prices = {["default"] = 17.07, ["Ride"] = 45.65, ["Fly|Ride"] = 106.04, ["Neon"] = 118.13, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 282.65, ["Mega"] = 459.38, ["Mega|Ride"] = 609.81, ["Mega|Fly|Ride"] = 545.78}},
    ["rbxassetid://103821295208934"] = {name = "Black Rhino", prices = {["default"] = 2.1, ["Ride"] = 21, ["Fly|Ride"] = 211.74, ["Neon"] = 2.1, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 101.63, ["Mega"] = 15.42, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 331.41}},
    ["rbxassetid://14782580070"] = {name = "Undead Elk", prices = {["default"] = 2.1, ["Fly"] = 210, ["Ride"] = 19.69, ["Fly|Ride"] = 124.69, ["Neon"] = 26.22, ["Neon|Ride"] = 108.94, ["Neon|Fly|Ride"] = 420, ["Mega"] = 246.39, ["Mega|Fly"] = 787.5, ["Mega|Ride"] = 304.69, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://8566683782"] = {name = "Giant Blue Scarab", prices = {["default"] = 12.58, ["Ride"] = 32.59, ["Fly|Ride"] = 107.63, ["Neon|Ride"] = 304150.54, ["Neon|Fly|Ride"] = 288.75, ["Mega|Ride"] = 350.44, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://14850232913"] = {name = "Cute-A-Cabra", prices = {["default"] = 2.1, ["Ride"] = 42.26, ["Fly|Ride"] = 61.64, ["Neon"] = 15.74, ["Neon|Ride"] = 57.75, ["Mega"] = 211.08, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 278.41}},
    ["rbxassetid://15508248825"] = {name = "Eggnog Dog", prices = {["default"] = 4.92, ["Fly"] = 2117.13, ["Ride"] = 65.63, ["Fly|Ride"] = 240.3, ["Neon"] = 57.19, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 282.65, ["Mega"] = 282.51, ["Mega|Ride"] = 282.65, ["Mega|Fly|Ride"] = 544.22}},
    ["rbxassetid://17822797244"] = {name = "Orange Betta Fish", prices = {["default"] = 2.1, ["Ride"] = 70.7, ["Fly|Ride"] = 141.87, ["Neon"] = 7.88, ["Neon|Fly|Ride"] = 45.67, ["Mega"] = 52.52, ["Mega|Fly"] = 169.39, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://9922274393"] = {name = "Retired Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://103431939950304"] = {name = "Pink Dog", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 282.65, ["Mega"] = 34.13, ["Mega|Ride"] = 168.91, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://15227882502"] = {name = "Christmas Future Egg", prices = {["default"] = 15.7}},
    ["rbxassetid://12597276740"] = {name = "Red Sand Dollar", prices = {["default"] = 74.8, ["Fly"] = 102.38, ["Ride"] = 82.17, ["Fly|Ride"] = 118.13, ["Neon"] = 222.33, ["Neon|Ride"] = 228.24, ["Neon|Fly|Ride"] = 609.37, ["Mega|Ride"] = 774.87, ["Mega|Fly|Ride"] = 613.05}},
    ["rbxassetid://136447612467002"] = {name = "Glyptodon Ducky", prices = {["default"] = 2.1, ["Ride"] = 15.89, ["Neon"] = 2.1, ["Neon|Ride"] = 52.49, ["Mega"] = 15.74, ["Mega|Ride"] = 116.82}},
    ["rbxassetid://101033810950061"] = {name = "Sea Slug", prices = {["default"] = 522.38, ["Fly"] = 751.59, ["Ride"] = 586.92, ["Fly|Ride"] = 741, ["Neon"] = 4234.76, ["Neon|Ride"] = 2953.38, ["Neon|Fly|Ride"] = 2962.92, ["Mega"] = 16936.91, ["Mega|Fly|Ride"] = 7896.84}},
    ["rbxassetid://14353536658"] = {name = "Birthday Butterfly 2023", prices = {["default"] = 8.4, ["Ride"] = 42.36, ["Fly|Ride"] = 78.36, ["Neon|Ride"] = 39.38, ["Mega"] = 84.71, ["Mega|Ride"] = 141.87, ["Mega|Fly|Ride"] = 562.42}},
    ["rbxassetid://9938967851"] = {name = "Tan Chow-Chow", prices = {["default"] = 2.1, ["Fly"] = 89.12, ["Ride"] = 20.94, ["Fly|Ride"] = 65.54, ["Neon"] = 19.69, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 85.32, ["Mega"] = 91.88, ["Mega|Ride"] = 122.11, ["Mega|Fly|Ride"] = 226.61}},
    ["rbxassetid://14448124117"] = {name = "Chipmunk", prices = {["default"] = 18.24, ["Ride"] = 59.3, ["Fly|Ride"] = 106.32, ["Neon"] = 59.05, ["Neon|Ride"] = 122.11, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 456.47, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 452.81}},
    ["rbxassetid://13104108894"] = {name = "Lammergeier", prices = {["default"] = 2.1, ["Fly"] = 53.38, ["Ride"] = 28.95, ["Fly|Ride"] = 131.25, ["Neon"] = 52.5, ["Mega"] = 105, ["Mega|Fly|Ride"] = 989.38}},
    ["rbxassetid://14446659851"] = {name = "Raccoon", prices = {["default"] = 6.18, ["Fly"] = 28.6, ["Ride"] = 99.3, ["Fly|Ride"] = 282.65, ["Neon"] = 78.75, ["Neon|Fly"] = 28092.23, ["Neon|Ride"] = 176.36, ["Neon|Fly|Ride"] = 551.25, ["Mega"] = 381.94, ["Mega|Ride"] = 439.32, ["Mega|Fly|Ride"] = 473.23}},
    ["rbxassetid://84477079324217"] = {name = "Peachick", prices = {["default"] = 3.82, ["Fly"] = 105, ["Ride"] = 22.09, ["Neon"] = 18.98, ["Neon|Fly"] = 282.65, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 156.69, ["Mega"] = 215.25, ["Mega|Ride"] = 261.19, ["Mega|Fly|Ride"] = 323.93}},
    ["rbxassetid://9718162456"] = {name = "Donkey", prices = {["default"] = 2.1, ["Fly"] = 24.94, ["Ride"] = 15.73, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 15.89, ["Neon|Fly|Ride"] = 60.1, ["Mega"] = 10.42, ["Mega|Ride"] = 32.83}},
    ["rbxassetid://93800993117604"] = {name = "Love Bird", prices = {["default"] = 9.14, ["Fly"] = 70.94, ["Ride"] = 25.04, ["Fly|Ride"] = 124.69, ["Neon"] = 45.94, ["Neon|Fly"] = 381.15, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 210, ["Mega"] = 148.21, ["Mega|Ride"] = 329.6, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://13665143675"] = {name = "Lion Cub", prices = {["default"] = 350.4, ["Ride"] = 325.5, ["Fly|Ride"] = 456.5, ["Neon"] = 1480.5, ["Neon|Ride"] = 1023.75, ["Neon|Fly|Ride"] = 1050, ["Mega|Ride"] = 6087.96, ["Mega|Fly|Ride"] = 5940.63}},
    ["rbxassetid://13883284001"] = {name = "Ice Cream Hermit Crab", prices = {["default"] = 103.59, ["Ride"] = 182.61, ["Fly|Ride"] = 7762.41, ["Neon|Ride"] = 616.88, ["Neon|Fly|Ride"] = 777, ["Mega"] = 1825.82, ["Mega|Ride"] = 2011.27, ["Mega|Fly|Ride"] = 1756.16}},
    ["rbxassetid://8938701212"] = {name = "Woodpecker", prices = {["default"] = 2.1, ["Fly"] = 39.99, ["Ride"] = 15.8, ["Fly|Ride"] = 39.37, ["Neon"] = 8.49, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 99.52, ["Mega|Fly"] = 210.67, ["Mega|Ride"] = 143.98, ["Mega|Fly|Ride"] = 156.69}},
    ["rbxassetid://4800190034"] = {name = "Toucan", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 13.13, ["Fly|Ride"] = 32.43, ["Neon"] = 7.87, ["Neon|Fly"] = 37.01, ["Neon|Ride"] = 16.65, ["Neon|Fly|Ride"] = 61.67, ["Mega"] = 78.36, ["Mega|Ride"] = 90.57, ["Mega|Fly|Ride"] = 150.93}},
    ["rbxassetid://15886122789"] = {name = "Deathstalker Scorpion", prices = {["default"] = 2.1, ["Ride"] = 20.04, ["Fly|Ride"] = 98.44, ["Neon"] = 39.38, ["Mega"] = 141.87}},
    ["rbxassetid://12139402705"] = {name = "Sheeeeep", prices = {["default"] = 241.6, ["Ride"] = 282.19, ["Fly|Ride"] = 334.69, ["Neon"] = 1446.82, ["Neon|Ride"] = 1352.85, ["Neon|Fly|Ride"] = 1413.18, ["Mega|Fly|Ride"] = 4000.61}},
    ["rbxassetid://7126720389"] = {name = "Hydra", prices = {["default"] = 2.1, ["Fly"] = 16.65, ["Ride"] = 15.43, ["Fly|Ride"] = 34.73, ["Neon"] = 11.74, ["Neon|Fly"] = 152.92, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 74.11, ["Mega"] = 105, ["Mega|Ride"] = 143.01, ["Mega|Fly|Ride"] = 231.35}},
    ["rbxassetid://17662289865"] = {name = "Punk Pony", prices = {["default"] = 3.82, ["Ride"] = 70.94, ["Fly|Ride"] = 211, ["Neon"] = 22.39, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 456.47, ["Mega"] = 108.94, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 409.68}},
    ["rbxassetid://84009422958505"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 144.38, ["Ride"] = 91.87, ["Neon"] = 4.02, ["Neon|Ride"] = 70.94, ["Mega"] = 42.37, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 706.07}},
    ["rbxassetid://9473352533"] = {name = "Space Whale", prices = {["default"] = 13.11, ["Fly"] = 45.67, ["Ride"] = 21, ["Fly|Ride"] = 57.64, ["Neon"] = 111.57, ["Neon|Ride"] = 87.14, ["Neon|Fly|Ride"] = 341.25, ["Mega"] = 525, ["Mega|Ride"] = 474.27, ["Mega|Fly|Ride"] = 486.94}},
    ["rbxassetid://71528203783155"] = {name = "Pupcake", prices = {["default"] = 56.39, ["Ride"] = 98.44, ["Fly|Ride"] = 282.9, ["Neon"] = 145.69, ["Neon|Ride"] = 188.83, ["Neon|Fly|Ride"] = 372.75, ["Mega"] = 393.75, ["Mega|Ride"] = 597.19, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://4440867010"] = {name = "Drake", prices = {["default"] = 27.57, ["Fly"] = 91.86, ["Ride"] = 50.81, ["Fly|Ride"] = 141.87, ["Neon"] = 102.38, ["Neon|Fly"] = 290.07, ["Neon|Ride"] = 165.15, ["Neon|Fly|Ride"] = 330.28, ["Mega"] = 565.29, ["Mega|Ride"] = 635.15, ["Mega|Fly|Ride"] = 719.25}},
    ["rbxassetid://9708962205"] = {name = "Parakeet", prices = {["default"] = 2.1, ["Fly"] = 15.89, ["Ride"] = 12.73, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 13.13, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 36.75, ["Mega"] = 14.39, ["Mega|Fly"] = 68.61, ["Mega|Ride"] = 34.13, ["Mega|Fly|Ride"] = 122.07}},
    ["rbxassetid://4883302468"] = {name = "Shrew", prices = {["default"] = 178.5, ["Fly"] = 285.32, ["Ride"] = 213.94, ["Fly|Ride"] = 296.75, ["Neon"] = 636.69, ["Neon|Ride"] = 635.15, ["Neon|Fly|Ride"] = 813.75, ["Mega|Fly|Ride"] = 3530.3}},
    ["rbxassetid://11507151679"] = {name = "Irish Elk", prices = {["default"] = 5.24, ["Fly"] = 65.63, ["Ride"] = 36.01, ["Fly|Ride"] = 104.35, ["Neon"] = 78.68, ["Neon|Ride"] = 101.74, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://17163957321"] = {name = "Blue Jay", prices = {["default"] = 2.1, ["Ride"] = 15.89, ["Fly|Ride"] = 59.07, ["Neon"] = 3.93, ["Neon|Fly|Ride"] = 141.87, ["Mega"] = 42, ["Mega|Fly"] = 111.57, ["Mega|Ride"] = 117.51, ["Mega|Fly|Ride"] = 145.14}},
    ["rbxassetid://8705079225"] = {name = "Abyssinian Cat", prices = {["default"] = 2.1, ["Ride"] = 16.02, ["Fly|Ride"] = 55.05, ["Neon"] = 2.1, ["Neon|Ride"] = 22.84, ["Neon|Fly|Ride"] = 63.52, ["Mega"] = 14.43, ["Mega|Fly"] = 112.22, ["Mega|Ride"] = 54, ["Mega|Fly|Ride"] = 124.61}},
    ["rbxassetid://17059483392"] = {name = "Velociraptor", prices = {["default"] = 2.1, ["Ride"] = 20.9, ["Fly|Ride"] = 84.71, ["Neon"] = 5.25, ["Neon|Fly|Ride"] = 152.93, ["Mega"] = 95.28, ["Mega|Ride"] = 148.41, ["Mega|Fly|Ride"] = 160.12}},
    ["rbxassetid://16548686870"] = {name = "Hamster", prices = {["default"] = 10.5, ["Fly"] = 65.63, ["Ride"] = 26.25, ["Fly|Ride"] = 63, ["Neon"] = 61.62, ["Neon|Ride"] = 45.53, ["Neon|Fly|Ride"] = 124.69, ["Mega"] = 327.08, ["Mega|Ride"] = 295.32, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://13883285383"] = {name = "Castle Hermit Crab", prices = {["default"] = 6.45, ["Ride"] = 21.19, ["Neon"] = 39.96, ["Neon|Ride"] = 57.53, ["Mega"] = 230.41, ["Mega|Ride"] = 173.25, ["Mega|Fly|Ride"] = 280.08}},
    ["rbxassetid://82240382561696"] = {name = "Cocoadile", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 36.75, ["Neon|Fly|Ride"] = 54.22, ["Mega"] = 18.36, ["Mega|Fly"] = 102.38, ["Mega|Ride"] = 73.48, ["Mega|Fly|Ride"] = 176.8}},
    ["rbxassetid://74702714943302"] = {name = "Grave Owl", prices = {["default"] = 7.88, ["Ride"] = 20.25, ["Fly|Ride"] = 91.88, ["Neon"] = 22.83, ["Neon|Fly"] = 196.88, ["Neon|Ride"] = 56.97, ["Neon|Fly|Ride"] = 117.26, ["Mega"] = 106.32, ["Mega|Ride"] = 123.38, ["Mega|Fly|Ride"] = 264.66}},
    ["rbxassetid://97556530589327"] = {name = "Bison", prices = {["default"] = 2.1, ["Fly"] = 45.67, ["Ride"] = 210, ["Neon"] = 6.34, ["Neon|Ride"] = 31.48, ["Mega"] = 23.63, ["Mega|Ride"] = 70.79, ["Mega|Fly|Ride"] = 609.19}},
    ["rbxassetid://11694855214"] = {name = "Shetland Pony Dark Brown", prices = {["default"] = 2.1, ["Fly"] = 23.3, ["Ride"] = 18.38, ["Fly|Ride"] = 131.25, ["Neon"] = 3.94, ["Neon|Ride"] = 19.06, ["Neon|Fly|Ride"] = 44.54, ["Mega"] = 54.84, ["Mega|Ride"] = 72.19, ["Mega|Fly|Ride"] = 256.95}},
    ["rbxassetid://14398823196"] = {name = "Alpaca", prices = {["default"] = 1442.43, ["Ride"] = 1572.38, ["Fly|Ride"] = 1575, ["Neon|Ride"] = 7456.18, ["Neon|Fly|Ride"] = 5512.5, ["Mega|Fly|Ride"] = 13846.51}},
    ["rbxassetid://5721843716"] = {name = "Pterodactyl", prices = {["default"] = 2.1, ["Fly"] = 15.83, ["Ride"] = 15.89, ["Fly|Ride"] = 30.82, ["Neon"] = 16.93, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 24.94, ["Neon|Fly|Ride"] = 100.44, ["Mega"] = 146.09, ["Mega|Fly|Ride"] = 190.55}},
    ["rbxassetid://82057257613990"] = {name = "Unicorn Ducky", prices = {["default"] = 2.1, ["Ride"] = 62.08, ["Neon"] = 8.47, ["Mega"] = 55.06, ["Mega|Fly"] = 296.42, ["Mega|Ride"] = 129.94, ["Mega|Fly|Ride"] = 275.3}},
    ["rbxassetid://4708551366"] = {name = "Frog", prices = {["default"] = 6.22, ["Fly"] = 26.92, ["Ride"] = 22.32, ["Fly|Ride"] = 52.52, ["Neon"] = 32.82, ["Neon|Ride"] = 57.18, ["Neon|Fly|Ride"] = 98.16, ["Mega|Ride"] = 635.15, ["Mega|Fly|Ride"] = 475.31}},
    ["rbxassetid://4800189682"] = {name = "Starfish", prices = {["default"] = 2.1, ["Fly"] = 21.19, ["Ride"] = 14.44, ["Fly|Ride"] = 39.38, ["Neon"] = 3.66, ["Neon|Fly"] = 36.01, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 61.67, ["Mega|Ride"] = 77.44, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://16736753854"] = {name = "Candy Cane Snail", prices = {["default"] = 78.75, ["Ride"] = 105, ["Fly|Ride"] = 349.34, ["Neon"] = 359.97, ["Neon|Ride"] = 761.15, ["Mega"] = 1412.13, ["Mega|Ride"] = 1746.64, ["Mega|Fly|Ride"] = 1693.71}},
    ["rbxassetid://10393730410"] = {name = "Orca", prices = {["default"] = 2.1, ["Fly"] = 94.5, ["Ride"] = 15.74, ["Fly|Ride"] = 141.87, ["Neon"] = 6.57, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 141.87, ["Mega"] = 67.48, ["Mega|Ride"] = 112.88, ["Mega|Fly|Ride"] = 245.53}},
    ["rbxassetid://111642509798043"] = {name = "Toxic Kaijunior", prices = {["default"] = 2.61, ["Fly"] = 72.76, ["Ride"] = 23.63, ["Fly|Ride"] = 114.58, ["Neon"] = 10.5, ["Neon|Ride"] = 42.36, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 77.41, ["Mega|Ride"] = 127.03, ["Mega|Fly|Ride"] = 176.98}},
    ["rbxassetid://14146181621"] = {name = "Tawny Frogmouth", prices = {["default"] = 2.1, ["Ride"] = 84.48, ["Fly|Ride"] = 65.63, ["Neon"] = 16.78, ["Neon|Fly"] = 61.63, ["Neon|Ride"] = 84.5, ["Neon|Fly|Ride"] = 104.81, ["Mega"] = 105, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 181.13}},
    ["rbxassetid://9474010501"] = {name = "Ribbon Seal", prices = {["default"] = 2.1, ["Ride"] = 17.12, ["Fly|Ride"] = 43.32, ["Neon"] = 2.1, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 31.48, ["Mega|Fly"] = 410.83, ["Mega|Ride"] = 70.75, ["Mega|Fly|Ride"] = 154.88}},
    ["rbxassetid://6776872152"] = {name = "Red Squirrel", prices = {["default"] = 13.13, ["Fly"] = 42.36, ["Ride"] = 18.98, ["Fly|Ride"] = 39.38, ["Neon"] = 99.85, ["Neon|Ride"] = 76.47, ["Neon|Fly|Ride"] = 93.19, ["Mega|Ride"] = 406.26, ["Mega|Fly|Ride"] = 417.18}},
    ["rbxassetid://84140820920420"] = {name = "Siamese Cat", prices = {["default"] = 1050, ["Ride"] = 1050, ["Fly|Ride"] = 1416.18, ["Neon"] = 2528.9, ["Neon|Ride"] = 2530.5, ["Neon|Fly|Ride"] = 2694.57, ["Mega"] = 10651.34, ["Mega|Ride"] = 8186.89, ["Mega|Fly|Ride"] = 5906.25}},
    ["rbxassetid://3181727773"] = {name = "Bunny", prices = {["default"] = 2.1, ["Ride"] = 14.3, ["Fly|Ride"] = 36.75, ["Neon"] = 3.29, ["Neon|Fly"] = 37.07, ["Neon|Ride"] = 20.76, ["Neon|Fly|Ride"] = 70.18, ["Mega"] = 44.63, ["Mega|Ride"] = 59.06, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://17120012859"] = {name = "Praying Mantis", prices = {["default"] = 2.1, ["Neon"] = 104.26, ["Neon|Fly"] = 304.66, ["Neon|Ride"] = 304.69, ["Neon|Fly|Ride"] = 423.45, ["Mega"] = 282.65, ["Mega|Ride"] = 357}},
    ["rbxassetid://4440866528"] = {name = "Turkey", prices = {["default"] = 43.74, ["Fly"] = 72.19, ["Ride"] = 77.44, ["Fly|Ride"] = 131.25, ["Neon"] = 367.38, ["Neon|Fly"] = 677.57, ["Neon|Ride"] = 183.75, ["Neon|Fly|Ride"] = 228.24, ["Mega"] = 2117.13, ["Mega|Fly|Ride"] = 1575}},
    ["rbxassetid://9287841987"] = {name = "Black Springer Spaniel", prices = {["default"] = 50.88, ["Fly"] = 99.28, ["Ride"] = 32.82, ["Fly|Ride"] = 198.72, ["Neon"] = 211.76, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 565.29, ["Mega"] = 837.6, ["Mega|Ride"] = 706.07, ["Mega|Fly|Ride"] = 690.05}},
    ["rbxassetid://87613898139280"] = {name = "Ranger Beaver", prices = {["default"] = 11.66, ["Ride"] = 152.94, ["Fly|Ride"] = 68.25, ["Neon"] = 69.89, ["Neon|Ride"] = 75, ["Neon|Fly|Ride"] = 141.87, ["Mega"] = 262.5, ["Mega|Ride"] = 296.42, ["Mega|Fly|Ride"] = 367.45}},
    ["rbxassetid://88389663444803"] = {name = "Mirai Moth", prices = {["default"] = 33.09, ["Ride"] = 127.03, ["Neon"] = 99.53, ["Neon|Ride"] = 141.87, ["Mega"] = 210, ["Mega|Ride"] = 268.89, ["Mega|Fly|Ride"] = 304.69}},
    ["rbxassetid://128469688002747"] = {name = "Moonlight Moth", prices = {["default"] = 45.94, ["Ride"] = 536.71, ["Neon"] = 262.5, ["Neon|Ride"] = 353.58, ["Neon|Fly|Ride"] = 716.62, ["Mega"] = 656.16, ["Mega|Ride"] = 732.54, ["Mega|Fly|Ride"] = 651}},
    ["rbxassetid://13936753561"] = {name = "Dylan", prices = {["default"] = 9.18}},
    ["rbxassetid://10606175827"] = {name = "Koi Carp", prices = {["default"] = 5.25, ["Ride"] = 23.61, ["Fly|Ride"] = 43.32, ["Neon"] = 32.22, ["Neon|Ride"] = 84.71, ["Neon|Fly|Ride"] = 273.12, ["Mega"] = 152.1, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 272.11}},
    ["rbxassetid://84529929751558"] = {name = "Old King Coal", prices = {["default"] = 2.37, ["Ride"] = 27.54, ["Neon"] = 30.86, ["Mega"] = 167.27}},
    ["rbxassetid://11706110842"] = {name = "Snowball Pet", prices = {["default"] = 30.17, ["Fly"] = 68.49, ["Ride"] = 28.01, ["Fly|Ride"] = 82.69, ["Neon"] = 139.36, ["Neon|Ride"] = 144.38, ["Neon|Fly|Ride"] = 243.48, ["Mega|Ride"] = 426.57, ["Mega|Fly|Ride"] = 577.5}},
    ["rbxassetid://6404812664"] = {name = "Ladybug", prices = {["default"] = 3.42, ["Fly"] = 20.04, ["Ride"] = 16.99, ["Fly|Ride"] = 42.36, ["Neon"] = 13.7, ["Neon|Fly"] = 37.43, ["Neon|Ride"] = 31.48, ["Neon|Fly|Ride"] = 105.58, ["Mega"] = 367.5, ["Mega|Fly"] = 228.24, ["Mega|Ride"] = 150.84, ["Mega|Fly|Ride"] = 283.01}},
    ["rbxassetid://95046891836017"] = {name = "Clover Cow", prices = {["default"] = 3.67, ["Ride"] = 22.31, ["Fly|Ride"] = 63.52, ["Neon"] = 25.11, ["Neon|Ride"] = 49.77, ["Neon|Fly|Ride"] = 141.87, ["Mega"] = 114.19, ["Mega|Ride"] = 147, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://123759251940984"] = {name = "Oakee Knight", prices = {["default"] = 2.1, ["Neon"] = 4.47, ["Neon|Ride"] = 57.18, ["Mega"] = 42}},
    ["rbxassetid://9287842106"] = {name = "Brown Springer Spaniel", prices = {["default"] = 52.45, ["Ride"] = 70.94, ["Fly|Ride"] = 84, ["Neon"] = 150.94, ["Neon|Ride"] = 163.04, ["Neon|Fly|Ride"] = 282.65, ["Mega|Ride"] = 811.93, ["Mega|Fly|Ride"] = 905.63}},
    ["rbxassetid://83890934284839"] = {name = "Zeopod", prices = {["default"] = 2.1, ["Fly"] = 121.02, ["Ride"] = 18.9, ["Fly|Ride"] = 84.82, ["Neon"] = 12.58, ["Neon|Fly"] = 145.69, ["Neon|Ride"] = 57.18, ["Mega"] = 70.94, ["Mega|Fly|Ride"] = 609.37}},
    ["rbxassetid://107096792267421"] = {name = "General Sheepdog", prices = {["default"] = 5.25, ["Ride"] = 107.99, ["Neon"] = 50.95, ["Neon|Ride"] = 269.07, ["Neon|Fly|Ride"] = 316.52, ["Mega"] = 267.23, ["Mega|Ride"] = 426.46, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://5721844511"] = {name = "Woolly Mammoth", prices = {["default"] = 2.1, ["Ride"] = 15.89, ["Fly|Ride"] = 58.25, ["Neon"] = 17.13, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 70.76, ["Mega"] = 98.44, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 203.44}},
    ["rbxassetid://8143039445"] = {name = "Summer Walrus", prices = {["default"] = 3.82, ["Fly"] = 52.5, ["Ride"] = 21.19, ["Fly|Ride"] = 114.14, ["Neon"] = 45.94, ["Neon|Ride"] = 423.45, ["Neon|Fly|Ride"] = 228.24, ["Mega"] = 157.5, ["Mega|Ride"] = 304.81, ["Mega|Fly|Ride"] = 380.03}},
    ["rbxassetid://136696735147963"] = {name = "Chilling Spider", prices = {["default"] = 3.82, ["Ride"] = 42, ["Neon"] = 11.82, ["Neon|Ride"] = 76.47, ["Mega"] = 119.05, ["Mega|Ride"] = 152.93}},
    ["rbxassetid://133768672320906"] = {name = "Catte", prices = {["default"] = 30.19, ["Ride"] = 66.55, ["Fly|Ride"] = 269.95, ["Neon"] = 140.43, ["Neon|Ride"] = 168.32, ["Mega"] = 472.5, ["Mega|Ride"] = 791.96, ["Mega|Fly|Ride"] = 738.89}},
    ["rbxassetid://12139319231"] = {name = "Feesh", prices = {["default"] = 21.45, ["Fly"] = 76.13, ["Ride"] = 113.29, ["Neon"] = 100.56, ["Neon|Ride"] = 485.63, ["Mega"] = 342.36, ["Mega|Ride"] = 480.59}},
    ["rbxassetid://13685039170"] = {name = "Lobster", prices = {["default"] = 6.45, ["Ride"] = 30.82, ["Neon"] = 69.57, ["Neon|Ride"] = 184.21, ["Mega"] = 408.19, ["Mega|Ride"] = 633.34, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://87668315398037"] = {name = "Mecha R4BBIT", prices = {["default"] = 27.54, ["Ride"] = 104.81, ["Fly|Ride"] = 104.99, ["Neon"] = 97.13, ["Neon|Ride"] = 846.86, ["Mega"] = 634.49, ["Mega|Ride"] = 565.57, ["Mega|Fly|Ride"] = 685.79}},
    ["rbxassetid://120262676323297"] = {name = "Kelp Hunter", prices = {["default"] = 3.82, ["Ride"] = 127.42, ["Neon"] = 14.96, ["Mega"] = 525, ["Mega|Fly|Ride"] = 173.25}},
    ["rbxassetid://12403864254"] = {name = "Gorilla", prices = {["default"] = 2.1, ["Ride"] = 17.05, ["Fly|Ride"] = 26.24, ["Neon"] = 3.92, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 114.13, ["Mega"] = 40.69, ["Mega|Fly|Ride"] = 141.75}},
    ["rbxassetid://124908510040897"] = {name = "Mistletroll", prices = {["default"] = 2.1, ["Fly"] = 46.2, ["Ride"] = 27.57, ["Fly|Ride"] = 65.54, ["Neon"] = 6.57, ["Neon|Ride"] = 28.53, ["Neon|Fly|Ride"] = 156.69, ["Mega"] = 91.88, ["Mega|Ride"] = 130.18, ["Mega|Fly|Ride"] = 202.13}},
    ["rbxassetid://11189235896"] = {name = "Persian Cat", prices = {["default"] = 2.1, ["Fly"] = 19.06, ["Ride"] = 21.19, ["Fly|Ride"] = 52.41, ["Neon"] = 3.82, ["Neon|Fly"] = 33.11, ["Neon|Ride"] = 17.05, ["Neon|Fly|Ride"] = 105, ["Mega"] = 35.75, ["Mega|Ride"] = 76.47, ["Mega|Fly|Ride"] = 136.49}},
    ["rbxassetid://14457148635"] = {name = "Magma Snail", prices = {["default"] = 2.1, ["Ride"] = 27.96, ["Fly|Ride"] = 65.63, ["Neon"] = 13.13, ["Neon|Ride"] = 43.32, ["Neon|Fly|Ride"] = 263.6, ["Mega"] = 118.13, ["Mega|Ride"] = 150.94, ["Mega|Fly|Ride"] = 297.21}},
    ["rbxassetid://11694853423"] = {name = "Shetland Pony White", prices = {["default"] = 2.61, ["Ride"] = 28.49, ["Fly|Ride"] = 57.75, ["Neon"] = 65.63, ["Neon|Fly"] = 84.72, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 135.52, ["Mega"] = 456.47, ["Mega|Ride"] = 282.24, ["Mega|Fly|Ride"] = 932.59}},
    ["rbxassetid://4621220568"] = {name = "Rat", prices = {["default"] = 2.63, ["Ride"] = 19.47, ["Fly|Ride"] = 99.28, ["Neon"] = 20.27, ["Neon|Fly"] = 52.42, ["Neon|Ride"] = 44.91, ["Neon|Fly|Ride"] = 85.32, ["Mega|Fly"] = 325, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 282.65}},
    ["rbxassetid://8938702150"] = {name = "Pine Marten", prices = {["default"] = 2.1, ["Fly"] = 33.71, ["Ride"] = 15.89, ["Fly|Ride"] = 68.49, ["Neon"] = 18.38, ["Neon|Ride"] = 29.67, ["Neon|Fly|Ride"] = 159.77, ["Mega"] = 131.25, ["Mega|Ride"] = 186.33, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://120359009390464"] = {name = "Turtle Doves", prices = {["default"] = 2.1, ["Fly"] = 39.96, ["Ride"] = 55.84, ["Neon"] = 26.25, ["Neon|Fly"] = 437.07, ["Neon|Ride"] = 68.49, ["Neon|Fly|Ride"] = 150.94, ["Mega"] = 89.25, ["Mega|Fly"] = 338.75, ["Mega|Ride"] = 146.97, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://71032455578324"] = {name = "Chihuahua", prices = {["default"] = 4.25, ["Ride"] = 96.1, ["Fly|Ride"] = 525, ["Neon"] = 68.25, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 295.57, ["Mega"] = 290.07, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://11505487641"] = {name = "Ram", prices = {["default"] = 51.1, ["Fly"] = 105.88, ["Ride"] = 87.88, ["Fly|Ride"] = 131.25, ["Neon"] = 236.25, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 1522.28, ["Mega|Ride"] = 905.63, ["Mega|Fly|Ride"] = 885.93}},
    ["rbxassetid://117821626163847"] = {name = "Chanekeh", prices = {["default"] = 2.1, ["Ride"] = 32.82, ["Fly|Ride"] = 105.88, ["Neon"] = 2.1, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 20.62, ["Mega|Fly"] = 84.71, ["Mega|Ride"] = 45.4, ["Mega|Fly|Ride"] = 139.13}},
    ["rbxassetid://14266737982"] = {name = "Cassowary", prices = {["default"] = 18.38, ["Mega"] = 640.5, ["Mega|Fly|Ride"] = 1256.52}},
    ["rbxassetid://13693650831"] = {name = "Leopard Shark", prices = {["default"] = 43.31, ["Ride"] = 93.19, ["Fly|Ride"] = 281.86, ["Neon"] = 304.66, ["Neon|Fly"] = 1479.19, ["Neon|Ride"] = 267.04, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 1187.72, ["Mega|Ride"] = 984.38, ["Mega|Fly|Ride"] = 1050.1}},
    ["rbxassetid://100909868233186"] = {name = "Kappakid", prices = {["default"] = 4.19, ["Fly"] = 190.32, ["Ride"] = 27.88, ["Fly|Ride"] = 1058.57, ["Neon"] = 73.85, ["Neon|Ride"] = 67.34, ["Neon|Fly|Ride"] = 294.29, ["Mega"] = 164.07, ["Mega|Ride"] = 197.97, ["Mega|Fly|Ride"] = 197.97}},
    ["rbxassetid://127061844219486"] = {name = "Patchy Bear", prices = {["default"] = 2.1, ["Fly"] = 20.12, ["Ride"] = 16.95, ["Neon"] = 3.66, ["Neon|Ride"] = 24.36, ["Neon|Fly|Ride"] = 141.87, ["Mega"] = 18.38, ["Mega|Fly"] = 30.82, ["Mega|Ride"] = 39.46, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://6998402749"] = {name = "Merhorse", prices = {["default"] = 2.1, ["Fly"] = 15.79, ["Ride"] = 16.95, ["Fly|Ride"] = 42, ["Neon"] = 5.97, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 82.58, ["Mega"] = 190.16, ["Mega|Fly"] = 188.44, ["Mega|Ride"] = 141.99, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://3181727196"] = {name = "Beaver", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 15.28, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 91.29, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 49.09, ["Mega"] = 20.12, ["Mega|Ride"] = 93.18}},
    ["rbxassetid://10377935981"] = {name = "Badger", prices = {["default"] = 2.1, ["Fly"] = 64.32, ["Ride"] = 15.74, ["Fly|Ride"] = 93.19, ["Neon"] = 2.1, ["Neon|Ride"] = 25.47, ["Neon|Fly|Ride"] = 42.36, ["Mega"] = 31.5, ["Mega|Fly"] = 168, ["Mega|Ride"] = 52.45, ["Mega|Fly|Ride"] = 135.19}},
    ["rbxassetid://118143096743818"] = {name = "Granny Wolf", prices = {["default"] = 2.1, ["Ride"] = 42.36, ["Neon"] = 2.1, ["Neon|Ride"] = 138.08, ["Mega"] = 15.74, ["Mega|Fly|Ride"] = 169.99}},
    ["rbxassetid://18819382634"] = {name = "Singularity Beetle", prices = {["default"] = 8.49, ["Ride"] = 157.5, ["Neon"] = 26.25, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 635.15, ["Mega|Ride"] = 141.87, ["Mega|Fly|Ride"] = 823.6}},
    ["rbxassetid://13664716167"] = {name = "Ostrich", prices = {["default"] = 10.49, ["Ride"] = 21.19, ["Fly|Ride"] = 42, ["Neon"] = 68.48, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 288.74, ["Mega"] = 346.5, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 377.35}},
    ["rbxassetid://3710822879"] = {name = "Penguin", prices = {["default"] = 3.93, ["Fly"] = 19.62, ["Ride"] = 19.69, ["Fly|Ride"] = 42.26, ["Neon"] = 42.87, ["Neon|Ride"] = 38.94, ["Neon|Fly|Ride"] = 72.19, ["Mega"] = 536.34, ["Mega|Fly"] = 381.15, ["Mega|Ride"] = 393.8, ["Mega|Fly|Ride"] = 360.94}},
    ["rbxassetid://12778628745"] = {name = "Chef Gorilla", prices = {["default"] = 88.99, ["Ride"] = 159.95, ["Fly|Ride"] = 283.26, ["Neon"] = 282.69, ["Neon|Ride"] = 524.01, ["Mega"] = 1909.69, ["Mega|Ride"] = 2011.27, ["Mega|Fly|Ride"] = 1805.91}},
    ["rbxassetid://138841259551372"] = {name = "Vermilion Butterfly", prices = {["default"] = 12.74, ["Ride"] = 33.12, ["Fly|Ride"] = 149.52, ["Neon"] = 525, ["Neon|Ride"] = 152.93, ["Mega"] = 453.08, ["Mega|Fly"] = 649.98, ["Mega|Ride"] = 564.38}},
    ["rbxassetid://3181727125"] = {name = "Snow Puma", prices = {["default"] = 2.1, ["Fly"] = 16.72, ["Ride"] = 15.06, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 20.99, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 53.76, ["Mega"] = 34.26}},
    ["rbxassetid://3181728160"] = {name = "Shiba Inu", prices = {["default"] = 2.1, ["Fly"] = 21.19, ["Ride"] = 11.82, ["Fly|Ride"] = 40.69, ["Neon"] = 2.1, ["Neon|Fly"] = 25.43, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 42.67, ["Mega"] = 36.01, ["Mega|Fly"] = 141.87, ["Mega|Ride"] = 39.37, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://3261465893"] = {name = "Blue Dog", prices = {["default"] = 409.89, ["Fly"] = 607.62, ["Ride"] = 434.12, ["Fly|Ride"] = 393.75, ["Neon|Fly|Ride"] = 1835.55, ["Mega|Fly|Ride"] = 6916.62}},
    ["rbxassetid://15504846154"] = {name = "Eggnog Hare", prices = {["default"] = 3.68, ["Ride"] = 28.6, ["Fly|Ride"] = 262.5, ["Neon"] = 26.25, ["Neon|Ride"] = 105, ["Mega"] = 269.95, ["Mega|Ride"] = 381.36, ["Mega|Fly|Ride"] = 1270.28}},
    ["rbxassetid://4708551244"] = {name = "Dingo", prices = {["default"] = 2.1, ["Ride"] = 12.58, ["Fly|Ride"] = 39.38, ["Neon"] = 4.19, ["Neon|Fly"] = 127.07, ["Neon|Ride"] = 16.14, ["Neon|Fly|Ride"] = 57.18, ["Mega"] = 38.12, ["Mega|Fly"] = 127.03, ["Mega|Ride"] = 74.82, ["Mega|Fly|Ride"] = 99.31}},
    ["rbxassetid://140434791311540"] = {name = "French Bulldog", prices = {["default"] = 70.88, ["Ride"] = 117.29, ["Fly|Ride"] = 240.3, ["Neon"] = 220.5, ["Neon|Ride"] = 339.44, ["Neon|Fly|Ride"] = 846.86, ["Mega"] = 824.35, ["Mega|Ride"] = 973.88, ["Mega|Fly|Ride"] = 904.5}},
    ["rbxassetid://5067924710"] = {name = "Monkey", prices = {["default"] = 2.1, ["Ride"] = 15.75, ["Fly|Ride"] = 43.2, ["Neon"] = 10.48, ["Neon|Fly"] = 66.25, ["Neon|Ride"] = 26.23, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 103.69, ["Mega|Ride"] = 149.19, ["Mega|Fly|Ride"] = 195.38}},
    ["rbxassetid://73677246948616"] = {name = "Black Tiger", prices = {["default"] = 2.1, ["Ride"] = 21.7, ["Fly|Ride"] = 152.94, ["Neon"] = 2.1, ["Neon|Ride"] = 30.82, ["Neon|Fly|Ride"] = 150.94, ["Mega"] = 14.44, ["Mega|Fly"] = 63, ["Mega|Ride"] = 53.82, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://17662893972"] = {name = "Pretty Pony", prices = {["default"] = 51.19, ["Ride"] = 73.95, ["Fly|Ride"] = 197.97, ["Neon"] = 157.49, ["Neon|Ride"] = 150.33, ["Neon|Fly|Ride"] = 236.25, ["Mega"] = 828.86, ["Mega|Ride"] = 627.38, ["Mega|Fly|Ride"] = 702.19}},
    ["rbxassetid://16722908853"] = {name = "Dotted Eggy", prices = {["default"] = 2.1, ["Ride"] = 48.7, ["Neon"] = 5.24, ["Neon|Ride"] = 55.06, ["Neon|Fly|Ride"] = 99.52, ["Mega"] = 48.38, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 137.82}},
    ["rbxassetid://3409443896"] = {name = "Wild Boar", prices = {["default"] = 36.75, ["Fly"] = 105.62, ["Ride"] = 50.93, ["Fly|Ride"] = 140.38, ["Neon"] = 355.62, ["Neon|Ride"] = 320.76, ["Mega|Ride"] = 1693.71, ["Mega|Fly|Ride"] = 1057.51}},
    ["rbxassetid://12432807176"] = {name = "Possum", prices = {["default"] = 3.94, ["Fly"] = 52.5, ["Ride"] = 65.65, ["Neon"] = 29.3, ["Neon|Ride"] = 52.5, ["Mega"] = 192.29, ["Mega|Ride"] = 182.44, ["Mega|Fly|Ride"] = 363.11}},
    ["rbxassetid://94550121082603"] = {name = "Lionfish", prices = {["default"] = 2.1, ["Fly"] = 70.94, ["Ride"] = 19.69, ["Neon"] = 10.19, ["Neon|Ride"] = 124.47, ["Neon|Fly|Ride"] = 406.88, ["Mega"] = 98.44, ["Mega|Ride"] = 210, ["Mega|Fly|Ride"] = 565.29}},
    ["rbxassetid://15096097714"] = {name = "Evil Rock", prices = {["default"] = 45.94, ["Ride"] = 84.71, ["Fly|Ride"] = 317.58, ["Neon"] = 86.63, ["Mega|Ride"] = 2521.32}},
    ["rbxassetid://117664495619345"] = {name = "Fire Foal", prices = {["default"] = 2.1, ["Fly"] = 100.25, ["Ride"] = 18.1, ["Fly|Ride"] = 141.89, ["Neon"] = 3.92, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 97.13, ["Mega"] = 32.82, ["Mega|Ride"] = 69.86, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://8938701683"] = {name = "Red Cardinal", prices = {["default"] = 2.1, ["Fly"] = 19.06, ["Ride"] = 21, ["Fly|Ride"] = 76.48, ["Neon"] = 9.19, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 423.45, ["Mega"] = 211.15, ["Mega|Ride"] = 54.22, ["Mega|Fly|Ride"] = 423.45}},
    ["rbxassetid://12489700965"] = {name = "Tarsier", prices = {["default"] = 7.88, ["Fly"] = 63.52, ["Ride"] = 21.19, ["Fly|Ride"] = 52.5, ["Neon"] = 32.82, ["Neon|Ride"] = 65.62, ["Neon|Fly|Ride"] = 282.65, ["Mega"] = 254.49, ["Mega|Ride"] = 249.38, ["Mega|Fly|Ride"] = 426.03}},
    ["rbxassetid://11765322595"] = {name = "Gingerbread Reindeer", prices = {["default"] = 8.85, ["Fly"] = 106.09, ["Ride"] = 22.32, ["Fly|Ride"] = 61.64, ["Neon"] = 39.25, ["Neon|Fly"] = 86.63, ["Neon|Ride"] = 76.13, ["Neon|Fly|Ride"] = 118.01, ["Mega"] = 282.18, ["Mega|Ride"] = 316.52, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://16382424275"] = {name = "Nautilus", prices = {["default"] = 31.5, ["Fly"] = 43.63, ["Ride"] = 36.01, ["Fly|Ride"] = 45.93, ["Neon"] = 74.4, ["Neon|Ride"] = 76.47, ["Neon|Fly|Ride"] = 103.76, ["Mega"] = 421.32, ["Mega|Ride"] = 424.46, ["Mega|Fly|Ride"] = 383.56}},
    ["rbxassetid://93997399823425"] = {name = "Chocolate Dutch Guinea Pig", prices = {["default"] = 52.49, ["Fly"] = 114.34, ["Ride"] = 91.88, ["Fly|Ride"] = 262.79, ["Neon"] = 297.75, ["Neon|Ride"] = 287.43, ["Neon|Fly|Ride"] = 507.61, ["Mega"] = 1145.31, ["Mega|Ride"] = 1014.57, ["Mega|Fly|Ride"] = 1270.34}},
    ["rbxassetid://75866760046580"] = {name = "Skelebat", prices = {["default"] = 2.1, ["Ride"] = 40.24, ["Fly|Ride"] = 72.19, ["Neon"] = 17.05, ["Neon|Fly"] = 57.19, ["Neon|Ride"] = 61.82, ["Neon|Fly|Ride"] = 305.54, ["Mega"] = 77.32, ["Mega|Ride"] = 154.88, ["Mega|Fly|Ride"] = 272.35}},
    ["rbxassetid://111661922676557"] = {name = "Momma Moose", prices = {["default"] = 3.82, ["Ride"] = 36.53, ["Fly|Ride"] = 65.63, ["Neon"] = 20.12, ["Neon|Ride"] = 69.87, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 122.21, ["Mega|Fly"] = 282.65, ["Mega|Ride"] = 304.69, ["Mega|Fly|Ride"] = 366.28}},
    ["rbxassetid://17059860310"] = {name = "Elasmosaurus", prices = {["default"] = 7.86, ["Fly"] = 71.34, ["Ride"] = 40.69, ["Fly|Ride"] = 1412.13, ["Neon"] = 45.65, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 633.67, ["Mega|Fly|Ride"] = 846.86}},
    ["rbxassetid://10306934599"] = {name = "Camel", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 10.5, ["Fly|Ride"] = 99.52, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 13.13, ["Neon|Fly|Ride"] = 41.22, ["Mega"] = 10.42, ["Mega|Ride"] = 38.15, ["Mega|Fly|Ride"] = 80.07}},
    ["rbxassetid://13104107016"] = {name = "Puffer Fish", prices = {["default"] = 65.63, ["Ride"] = 136.97, ["Fly|Ride"] = 197.97, ["Neon"] = 183.75, ["Neon|Fly"] = 2400.06, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 315, ["Mega"] = 785.04, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 856.5}},
    ["rbxassetid://17183022910"] = {name = "Mole", prices = {["default"] = 2.1, ["Fly|Ride"] = 108.94, ["Neon"] = 2.1, ["Neon|Ride"] = 50.82, ["Mega"] = 32.82, ["Mega|Ride"] = 139.74, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://5721844051"] = {name = "Stegosaurus", prices = {["default"] = 2.1, ["Ride"] = 18.59, ["Fly|Ride"] = 132.3, ["Neon"] = 14.43, ["Neon|Ride"] = 38.21, ["Neon|Fly|Ride"] = 123.59, ["Mega"] = 157.5, ["Mega|Ride"] = 418.52, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://114921997566126"] = {name = "S'mores Raccoon", prices = {["default"] = 72.12, ["Ride"] = 131.25, ["Fly|Ride"] = 393.75, ["Neon"] = 266.44, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 529.29, ["Mega"] = 1056.45, ["Mega|Ride"] = 1075.51, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://93038040448121"] = {name = "Nurse Shark", prices = {["default"] = 2.1, ["Ride"] = 22.84, ["Neon"] = 6.03, ["Neon|Ride"] = 1372.77, ["Mega"] = 52.45, ["Mega|Ride"] = 69.57, ["Mega|Fly|Ride"] = 312.3}},
    ["rbxassetid://13936750528"] = {name = "River", prices = {["default"] = 6.12}},
    ["rbxassetid://103142927308458"] = {name = "Black-Footed Ferret", prices = {["default"] = 2.1, ["Ride"] = 61.41, ["Fly|Ride"] = 262.47, ["Neon"] = 3.87, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 321.56, ["Mega"] = 73.91, ["Mega|Ride"] = 114.19, ["Mega|Fly|Ride"] = 267.38}},
    ["rbxassetid://3199974219"] = {name = "Pet Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13803784751"] = {name = "Happy Clam", prices = {["default"] = 141.63, ["Ride"] = 178.26, ["Fly|Ride"] = 456.5, ["Neon"] = 444.71, ["Neon|Ride"] = 549.41, ["Neon|Fly|Ride"] = 723.19, ["Mega"] = 2379.65, ["Mega|Fly|Ride"] = 2054.06}},
    ["rbxassetid://13665210525"] = {name = "Warthog", prices = {["default"] = 3.92, ["Ride"] = 196.88, ["Neon"] = 111.14, ["Neon|Ride"] = 78.75, ["Mega"] = 131.25, ["Mega|Ride"] = 365.54, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://18515939072"] = {name = "Black Marlin", prices = {["default"] = 2.1, ["Fly"] = 70.94, ["Ride"] = 19.69, ["Neon"] = 5.16, ["Neon|Ride"] = 27.54, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 30.82, ["Mega|Ride"] = 99.8, ["Mega|Fly|Ride"] = 190.55}},
    ["rbxassetid://16075008092"] = {name = "Fanghorn Tortoise", prices = {["default"] = 3.89, ["Ride"] = 24.94, ["Neon"] = 33.21, ["Neon|Ride"] = 96.34, ["Mega"] = 319.54, ["Mega|Ride"] = 291, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://8566684181"] = {name = "Giant Black Scarab", prices = {["default"] = 15.49, ["Fly"] = 103.76, ["Ride"] = 20.52, ["Neon"] = 92.11, ["Neon|Ride"] = 99.52, ["Neon|Fly|Ride"] = 127.03, ["Mega"] = 391.13, ["Mega|Ride"] = 329.44, ["Mega|Fly|Ride"] = 328.12}},
    ["rbxassetid://118691035196137"] = {name = "Shiver Wolf", prices = {["default"] = 25.47, ["Ride"] = 59.07, ["Fly|Ride"] = 282.65, ["Neon"] = 118.13, ["Neon|Ride"] = 168.91, ["Neon|Fly|Ride"] = 283.5, ["Mega"] = 387.19, ["Mega|Ride"] = 418.94, ["Mega|Fly|Ride"] = 575.87}},
    ["rbxassetid://3743735223"] = {name = "Brown Bear", prices = {["default"] = 122.25, ["Fly"] = 175.76, ["Ride"] = 170.44, ["Fly|Ride"] = 259.88, ["Neon"] = 655.24, ["Neon|Fly"] = 1065.72, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 756.59, ["Mega|Fly|Ride"] = 1968.75}},
    ["rbxassetid://3934251801"] = {name = "Sloth", prices = {["default"] = 4.85, ["Fly"] = 17.07, ["Ride"] = 16.05, ["Fly|Ride"] = 33.42, ["Neon"] = 28.86, ["Neon|Fly"] = 98.44, ["Neon|Ride"] = 36.06, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 706.07, ["Mega|Ride"] = 299.59, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://12139338880"] = {name = "Frogspawn", prices = {["default"] = 3.91, ["Ride"] = 23.61, ["Fly|Ride"] = 141.72, ["Neon"] = 16.94, ["Neon|Ride"] = 304.69, ["Neon|Fly|Ride"] = 211.74, ["Mega"] = 103.69, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 450.96}},
    ["rbxassetid://8070926551"] = {name = "Snow Leopard", prices = {["default"] = 3.54, ["Fly"] = 228.26, ["Ride"] = 78.75, ["Fly|Ride"] = 141.87, ["Neon"] = 45.85, ["Neon|Ride"] = 231, ["Mega"] = 360.15, ["Mega|Ride"] = 406.88, ["Mega|Fly|Ride"] = 769.58}},
    ["rbxassetid://76712147705770"] = {name = "Tuxedo Cat", prices = {["default"] = 38.8, ["Fly"] = 131.25, ["Ride"] = 60.38, ["Fly|Ride"] = 137.82, ["Neon"] = 170.63, ["Neon|Fly"] = 423.49, ["Neon|Ride"] = 157.35, ["Neon|Fly|Ride"] = 254.63, ["Mega"] = 656.25, ["Mega|Ride"] = 875.34, ["Mega|Fly|Ride"] = 872.27}},
    ["rbxassetid://15685468962"] = {name = "Tasmanian Devil", prices = {["default"] = 13.73, ["Ride"] = 84.71, ["Neon"] = 134.59, ["Neon|Ride"] = 565.29, ["Mega"] = 421.32, ["Mega|Ride"] = 1496.25, ["Mega|Fly|Ride"] = 612.29}},
    ["rbxassetid://123288277753363"] = {name = "Tri-horned Treehopper", prices = {["default"] = 280.88, ["Ride"] = 367.49, ["Fly|Ride"] = 328.13, ["Neon"] = 1181.25, ["Neon|Ride"] = 1050, ["Mega"] = 5363.72, ["Mega|Fly|Ride"] = 5375.78}},
    ["rbxassetid://6060987821"] = {name = "Yeti", prices = {["default"] = 19.69, ["Fly"] = 141.87, ["Ride"] = 32.82, ["Fly|Ride"] = 61.69, ["Neon"] = 152.92, ["Neon|Ride"] = 141.87, ["Neon|Fly|Ride"] = 160.13, ["Mega"] = 1010.63, ["Mega|Ride"] = 655.03, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://9549841158"] = {name = "Zebra", prices = {["default"] = 2.1, ["Fly"] = 27.03, ["Ride"] = 13.13, ["Fly|Ride"] = 35.11, ["Neon"] = 2.1, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 20.12, ["Neon|Fly|Ride"] = 63.52, ["Mega"] = 14.39, ["Mega|Ride"] = 76.47, ["Mega|Fly|Ride"] = 98.44}},
    ["rbxassetid://13883282884"] = {name = "Hermit Crab", prices = {["default"] = 2.1, ["Ride"] = 45.85, ["Neon"] = 18.38, ["Neon|Ride"] = 69.87, ["Neon|Fly|Ride"] = 200.03, ["Mega"] = 226.55, ["Mega|Ride"] = 187.73, ["Mega|Fly|Ride"] = 313.35}},
    ["rbxassetid://92626539723202"] = {name = "Sea Angel", prices = {["default"] = 3.94, ["Ride"] = 36.75, ["Fly|Ride"] = 116.82, ["Neon"] = 13.36, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 304.69, ["Mega"] = 127.24, ["Mega|Fly"] = 565.29, ["Mega|Ride"] = 210.67, ["Mega|Fly|Ride"] = 315.51}},
    ["rbxassetid://15848329383"] = {name = "Jellyfish", prices = {["default"] = 556.81, ["Ride"] = 471.19, ["Fly|Ride"] = 706.07, ["Neon|Ride"] = 2493.75, ["Neon|Fly|Ride"] = 2087.49, ["Mega|Fly|Ride"] = 5034.75}},
    ["rbxassetid://5721843846"] = {name = "Sabertooth", prices = {["default"] = 2.1, ["Fly"] = 70.94, ["Ride"] = 16.79, ["Fly|Ride"] = 66.76, ["Neon"] = 13.13, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 69.96, ["Mega"] = 240.3, ["Mega|Ride"] = 197.97, ["Mega|Fly|Ride"] = 311.73}},
    ["rbxassetid://9475753090"] = {name = "Albatross", prices = {["default"] = 4.54, ["Fly"] = 21.19, ["Ride"] = 21, ["Fly|Ride"] = 57.07, ["Neon"] = 18.26, ["Neon|Ride"] = 42.36, ["Neon|Fly|Ride"] = 114.13, ["Mega"] = 290.07, ["Mega|Fly"] = 291.38, ["Mega|Ride"] = 304.69, ["Mega|Fly|Ride"] = 774.87}},
    ["rbxassetid://96894173636082"] = {name = "Clementine Owl", prices = {["default"] = 4.29, ["Fly"] = 27.54, ["Ride"] = 30.19, ["Fly|Ride"] = 69.87, ["Neon"] = 15.58, ["Neon|Fly"] = 78.73, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 97.16, ["Mega"] = 113.49, ["Mega|Ride"] = 119.41, ["Mega|Fly|Ride"] = 211.74}},
    ["rbxassetid://10318105683"] = {name = "Orange Butterfly", prices = {["default"] = 40.69, ["Fly"] = 91.31, ["Ride"] = 57.18, ["Fly|Ride"] = 63.52, ["Neon"] = 211.76, ["Neon|Ride"] = 169.39, ["Neon|Fly|Ride"] = 325, ["Mega"] = 1312.5, ["Mega|Ride"] = 845.25, ["Mega|Fly|Ride"] = 503.89}},
    ["rbxassetid://15937689999"] = {name = "Rattlesnake", prices = {["default"] = 2.1, ["Ride"] = 28.04, ["Fly|Ride"] = 57.75, ["Neon"] = 10.48, ["Neon|Ride"] = 57.18, ["Neon|Fly|Ride"] = 210, ["Mega"] = 84.83, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 139.74, ["Mega|Fly|Ride"] = 652.98}},
    ["rbxassetid://10971808447"] = {name = "Evil Basilisk", prices = {["default"] = 3.56, ["Fly"] = 52.48, ["Ride"] = 18.38, ["Fly|Ride"] = 76.48, ["Neon"] = 34.65, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 105.88, ["Mega"] = 706.07, ["Mega|Ride"] = 400.15}},
    ["rbxassetid://99104623628550"] = {name = "Snorgle", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 22.44, ["Fly|Ride"] = 70.94, ["Neon"] = 2.1, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 99.75, ["Mega"] = 106.63, ["Mega|Ride"] = 82.74, ["Mega|Fly|Ride"] = 370.13}},
    ["rbxassetid://136705425555561"] = {name = "Emperor Shrimp", prices = {["default"] = 6.39, ["Ride"] = 58.23, ["Neon"] = 59.3, ["Mega"] = 197.51, ["Mega|Ride"] = 240.3}},
    ["rbxassetid://14398819258"] = {name = "Longhorn Cow", prices = {["default"] = 8.81, ["Ride"] = 104.81, ["Neon"] = 26.25, ["Neon|Ride"] = 136.96, ["Mega"] = 264.07, ["Mega|Ride"] = 317.58, ["Mega|Fly|Ride"] = 456.47}},
    ["rbxassetid://4708551284"] = {name = "Koala", prices = {["default"] = 6.57, ["Fly"] = 42.24, ["Ride"] = 22.63, ["Fly|Ride"] = 56.44, ["Neon"] = 30.82, ["Neon|Fly"] = 76.47, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 130.36, ["Mega"] = 609.37, ["Mega|Ride"] = 311.05, ["Mega|Fly|Ride"] = 395.92}},
    ["rbxassetid://4115249264"] = {name = "Zombie Buffalo", prices = {["default"] = 170.44, ["Fly"] = 213.43, ["Ride"] = 245.44, ["Fly|Ride"] = 249.38, ["Neon"] = 1247.4, ["Neon|Ride"] = 684.7, ["Neon|Fly|Ride"] = 775.69, ["Mega|Fly|Ride"] = 4011}},
    ["rbxassetid://8939633862"] = {name = "Salamander", prices = {["default"] = 2.1, ["Fly"] = 23.3, ["Ride"] = 14.44, ["Fly|Ride"] = 55.26, ["Neon"] = 36.75, ["Neon|Ride"] = 38.06, ["Neon|Fly|Ride"] = 177.85, ["Mega"] = 175.88, ["Mega|Ride"] = 282.65, ["Mega|Fly|Ride"] = 185.07}},
    ["rbxassetid://7734902431"] = {name = "Halloween White Mummy Cat", prices = {["default"] = 2.1, ["Fly"] = 84.71, ["Ride"] = 31.77, ["Fly|Ride"] = 141.87, ["Neon"] = 11.82, ["Neon|Ride"] = 271.01, ["Neon|Fly|Ride"] = 113.29, ["Mega"] = 137.82, ["Mega|Ride"] = 136.96, ["Mega|Fly|Ride"] = 395.92}},
    ["rbxassetid://115869632070663"] = {name = "Snowball Pug", prices = {["default"] = 19.67, ["Ride"] = 76.13, ["Fly|Ride"] = 202.13, ["Neon"] = 90.56, ["Neon|Ride"] = 152.93, ["Neon|Fly|Ride"] = 281.58, ["Mega"] = 350.44, ["Mega|Ride"] = 328.13, ["Mega|Fly|Ride"] = 468.57}},
    ["rbxassetid://8077189379"] = {name = "Husky", prices = {["default"] = 31.48, ["Fly"] = 39.38, ["Ride"] = 62.99, ["Fly|Ride"] = 91.39, ["Neon"] = 228.21, ["Neon|Ride"] = 288.74, ["Neon|Fly|Ride"] = 371.44, ["Mega|Ride"] = 1050, ["Mega|Fly|Ride"] = 984.38}},
    ["rbxassetid://98003529163435"] = {name = "Maine Coon", prices = {["default"] = 8.47, ["Fly"] = 64.3, ["Ride"] = 43.29, ["Fly|Ride"] = 141.52, ["Neon"] = 26.99, ["Neon|Fly"] = 70.88, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 223.13, ["Mega"] = 190.95, ["Mega|Ride"] = 188.83, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://12488273089"] = {name = "Yellow-lipped Sea Krait", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 15.59, ["Fly|Ride"] = 58.86, ["Neon"] = 10.48, ["Neon|Ride"] = 86.63, ["Mega"] = 282.65, ["Mega|Fly|Ride"] = 252}},
    ["rbxassetid://96760582519875"] = {name = "Cozy Mistletroll", prices = {["default"] = 4.82, ["Ride"] = 38.12, ["Fly|Ride"] = 229.69, ["Neon"] = 17.07, ["Neon|Ride"] = 85.24, ["Neon|Fly|Ride"] = 136.49, ["Mega"] = 131.25, ["Mega|Fly"] = 281.58, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 259.88}},
    ["rbxassetid://85229142142232"] = {name = "Bunny Swirl", prices = {["default"] = 52.38, ["Fly"] = 65.63, ["Ride"] = 84, ["Neon"] = 177.18, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 307.13, ["Mega"] = 523.69, ["Mega|Ride"] = 552.57, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://121192022038625"] = {name = "Stygian Owl", prices = {["default"] = 2.1, ["Neon"] = 4.87, ["Neon|Fly"] = 164.07, ["Neon|Ride"] = 91.87, ["Neon|Fly|Ride"] = 151.62, ["Mega"] = 39.35, ["Mega|Fly"] = 65.63, ["Mega|Ride"] = 61.8, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://83732262844708"] = {name = "Pain au Chat", prices = {["default"] = 2.61, ["Ride"] = 210.67, ["Neon"] = 39.38, ["Neon|Ride"] = 706.07, ["Neon|Fly|Ride"] = 423.45, ["Mega"] = 189, ["Mega|Ride"] = 257.25, ["Mega|Fly|Ride"] = 305.82}},
    ["rbxassetid://12792506715"] = {name = "Goose", prices = {["default"] = 1417.5, ["Ride"] = 1384.69, ["Fly|Ride"] = 1442.32, ["Neon"] = 5647.04, ["Neon|Ride"] = 3150, ["Neon|Fly|Ride"] = 3937.5, ["Mega|Fly|Ride"] = 12468.75}},
    ["rbxassetid://12779257292"] = {name = "Pudding Cat", prices = {["default"] = 7.88, ["Ride"] = 40.24, ["Fly|Ride"] = 90.8, ["Neon"] = 46.47, ["Neon|Ride"] = 105.88, ["Neon|Fly|Ride"] = 156.45, ["Mega"] = 236.24, ["Mega|Ride"] = 249.38, ["Mega|Fly|Ride"] = 425.52}},
    ["rbxassetid://83376259738301"] = {name = "Mrs. Whiskerpips", prices = {["default"] = 2.1, ["Ride"] = 22.28, ["Fly|Ride"] = 57.02, ["Neon"] = 7.77, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 35.38, ["Neon|Fly|Ride"] = 73.5, ["Mega"] = 62.63, ["Mega|Ride"] = 92.72, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://110894046614323"] = {name = "Partridge", prices = {["default"] = 12.92, ["Ride"] = 26.25, ["Neon"] = 22.83, ["Neon|Ride"] = 141.87, ["Mega"] = 266.77, ["Mega|Fly|Ride"] = 388}},
    ["rbxassetid://114034119324343"] = {name = "Muskrat", prices = {["default"] = 2.1, ["Ride"] = 23.59, ["Fly|Ride"] = 423.45, ["Neon"] = 2.1, ["Neon|Ride"] = 26.24, ["Neon|Fly|Ride"] = 141.87, ["Mega"] = 12.32, ["Mega|Ride"] = 54.81, ["Mega|Fly|Ride"] = 99.75}},
    ["rbxassetid://15547904644"] = {name = "Harp Seal", prices = {["default"] = 72.19, ["Ride"] = 113.29, ["Fly|Ride"] = 325.22, ["Neon"] = 341.25, ["Neon|Ride"] = 416.07, ["Neon|Fly|Ride"] = 510.57, ["Mega"] = 1010.62, ["Mega|Ride"] = 1233.75, ["Mega|Fly|Ride"] = 1140.57}},
    ["rbxassetid://14978702254"] = {name = "Scarecrow Cat", prices = {["default"] = 2.1, ["Ride"] = 21.18, ["Fly|Ride"] = 131.25, ["Neon"] = 22.32, ["Neon|Ride"] = 70.94, ["Neon|Fly|Ride"] = 127.03, ["Mega"] = 192.68, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 392.74}},
    ["rbxassetid://95871612352029"] = {name = "Cold Cube", prices = {["default"] = 2.1, ["Ride"] = 24.93, ["Neon"] = 9.19, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 122.11, ["Mega|Fly|Ride"] = 415.42}},
    ["rbxassetid://114456035353449"] = {name = "Bauble Buddies", prices = {["default"] = 24.36, ["Fly"] = 78.75, ["Ride"] = 36.15, ["Fly|Ride"] = 140.27, ["Neon"] = 72.17, ["Neon|Fly"] = 211.74, ["Neon|Ride"] = 141.87, ["Neon|Fly|Ride"] = 249.38, ["Mega"] = 262.5, ["Mega|Ride"] = 281.92, ["Mega|Fly|Ride"] = 413.44}},
    ["rbxassetid://15383967605"] = {name = "Gingerbread Mouse", prices = {["default"] = 2.1, ["Fly"] = 169.32, ["Ride"] = 26.24, ["Fly|Ride"] = 90.8, ["Neon"] = 15.75, ["Neon|Ride"] = 54.95, ["Neon|Fly|Ride"] = 96.34, ["Mega"] = 223.13, ["Mega|Ride"] = 149.89, ["Mega|Fly|Ride"] = 312.3}},
    ["rbxassetid://11767069383"] = {name = "Woolly Rhino", prices = {["default"] = 41.88, ["Neon"] = 281.96, ["Neon|Ride"] = 565.29, ["Neon|Fly|Ride"] = 849.85, ["Mega"] = 1065.84, ["Mega|Ride"] = 609.37, ["Mega|Fly|Ride"] = 609.37}},
    ["rbxassetid://95133623103638"] = {name = "Samoyed", prices = {["default"] = 3.94, ["Ride"] = 57.75, ["Fly|Ride"] = 196.88, ["Neon"] = 18.36, ["Neon|Ride"] = 82.64, ["Neon|Fly|Ride"] = 131.28, ["Mega"] = 91.86, ["Mega|Ride"] = 109.5, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://8071236757"] = {name = "St Bernard", prices = {["default"] = 5.18, ["Fly"] = 65.63, ["Ride"] = 17.04, ["Fly|Ride"] = 52.5, ["Neon"] = 39.35, ["Neon|Ride"] = 68.25, ["Neon|Fly|Ride"] = 149.63, ["Mega"] = 283.71, ["Mega|Ride"] = 283.71, ["Mega|Fly|Ride"] = 347.23}},
    ["rbxassetid://14276930615"] = {name = "Alley Cat", prices = {["default"] = 142.74, ["Ride"] = 194.79, ["Fly|Ride"] = 248.51, ["Neon"] = 590.77, ["Neon|Ride"] = 467.25, ["Neon|Fly|Ride"] = 700.18, ["Mega"] = 3043.42, ["Mega|Ride"] = 2308.63, ["Mega|Fly|Ride"] = 1913.63}},
    ["rbxassetid://6498256417"] = {name = "Dolphin", prices = {["default"] = 2.1, ["Fly"] = 28.49, ["Ride"] = 16.49, ["Fly|Ride"] = 57.18, ["Neon"] = 13.13, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 21.21, ["Neon|Fly|Ride"] = 139.13, ["Mega|Ride"] = 141.86, ["Mega|Fly|Ride"] = 175.88}},
    ["rbxassetid://7734900468"] = {name = "Halloween White Skeleton Dog", prices = {["default"] = 3.84, ["Fly"] = 24.9, ["Ride"] = 19.59, ["Fly|Ride"] = 57.17, ["Neon"] = 18.25, ["Neon|Ride"] = 30.82, ["Neon|Fly|Ride"] = 141.87, ["Mega"] = 395.92, ["Mega|Ride"] = 198.57, ["Mega|Fly|Ride"] = 278.25}},
    ["rbxassetid://9982202041"] = {name = "Poodle", prices = {["default"] = 2.1, ["Fly"] = 18.36, ["Ride"] = 13.13, ["Fly|Ride"] = 52.5, ["Neon"] = 2.1, ["Neon|Fly"] = 22.97, ["Neon|Ride"] = 13.99, ["Neon|Fly|Ride"] = 49.87, ["Mega"] = 13.13, ["Mega|Fly"] = 30.19, ["Mega|Ride"] = 26.25, ["Mega|Fly|Ride"] = 76.13}},
    ["rbxassetid://73671766703168"] = {name = "Pilot Gull", prices = {["default"] = 2.1, ["Fly"] = 38.56, ["Ride"] = 20.08, ["Neon"] = 2.1, ["Neon|Ride"] = 42.36, ["Neon|Fly|Ride"] = 76.47, ["Mega"] = 13.99, ["Mega|Ride"] = 55.06, ["Mega|Fly|Ride"] = 152.93}},
    ["rbxassetid://14146127209"] = {name = "Indian Leopard", prices = {["default"] = 3.94, ["Fly"] = 132.76, ["Ride"] = 35.79, ["Neon"] = 11.33, ["Neon|Ride"] = 104.35, ["Neon|Fly|Ride"] = 503.26, ["Mega"] = 210, ["Mega|Ride"] = 189, ["Mega|Fly|Ride"] = 418.15}},
    ["rbxassetid://113558592714438"] = {name = "Seabed Creeper", prices = {["default"] = 48.71, ["Ride"] = 315, ["Neon"] = 423.49, ["Neon|Ride"] = 685.13, ["Neon|Fly|Ride"] = 630, ["Mega"] = 450.76, ["Mega|Ride"] = 577.5}},
    ["rbxassetid://4281674713"] = {name = "Bee", prices = {["default"] = 2.1, ["Fly"] = 16.95, ["Ride"] = 14.84, ["Fly|Ride"] = 39.38, ["Neon"] = 10.6, ["Neon|Fly"] = 27.92, ["Neon|Ride"] = 17.22, ["Neon|Fly|Ride"] = 62.98, ["Mega"] = 101.63, ["Mega|Fly"] = 211.74, ["Mega|Ride"] = 107.44, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://5862774392"] = {name = "Bat", prices = {["default"] = 2.1, ["Fly"] = 37.07, ["Ride"] = 19.06, ["Fly|Ride"] = 39.38, ["Neon"] = 7.87, ["Neon|Fly"] = 31.16, ["Neon|Ride"] = 27.54, ["Neon|Fly|Ride"] = 103.95, ["Mega"] = 108.93, ["Mega|Fly"] = 184.21, ["Mega|Ride"] = 91.31, ["Mega|Fly|Ride"] = 202.91}},
    ["rbxassetid://18223359092"] = {name = "Birthday Butterfly 2024", prices = {["default"] = 2.61, ["Fly"] = 129.94, ["Ride"] = 22.31, ["Fly|Ride"] = 115.71, ["Neon"] = 6.36, ["Neon|Ride"] = 26.25, ["Mega"] = 78.37, ["Mega|Fly"] = 213.46, ["Mega|Ride"] = 97.67, ["Mega|Fly|Ride"] = 179.5}},
    ["rbxassetid://17822765706"] = {name = "Pink Betta Fish", prices = {["default"] = 10.23, ["Fly"] = 65.63, ["Ride"] = 24.36, ["Neon"] = 56.81, ["Neon|Ride"] = 91.33, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 282.65, ["Mega|Fly"] = 456.47, ["Mega|Ride"] = 238.14, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://14146174264"] = {name = "Rock Pigeon", prices = {["default"] = 3.86, ["Ride"] = 42.39, ["Neon"] = 83.82, ["Mega"] = 282.65, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 423.45}},
    ["rbxassetid://11758575946"] = {name = "Water Moon Bear", prices = {["default"] = 2.1, ["Fly"] = 61.64, ["Ride"] = 17, ["Fly|Ride"] = 61.69, ["Neon"] = 10.49, ["Neon|Fly"] = 45.65, ["Neon|Ride"] = 36.01, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 176.8, ["Mega|Ride"] = 156.19, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://6498256132"] = {name = "Seahorse", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 15.75, ["Fly|Ride"] = 52.5, ["Neon"] = 12.22, ["Neon|Fly"] = 57.19, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 105, ["Mega"] = 378.31, ["Mega|Ride"] = 158.81, ["Mega|Fly|Ride"] = 223.91}},
    ["rbxassetid://13664973582"] = {name = "Many Mackerel", prices = {["default"] = 189, ["Fly"] = 393.75, ["Ride"] = 249.38, ["Fly|Ride"] = 423.45, ["Neon"] = 960.24, ["Neon|Ride"] = 1366.61, ["Neon|Fly|Ride"] = 2117.13, ["Mega"] = 3670.03, ["Mega|Fly|Ride"] = 3348.1}},
    ["rbxassetid://114806716799554"] = {name = "Ringmaster Gibbon", prices = {["default"] = 4.93, ["Fly|Ride"] = 105.88, ["Neon"] = 15.73, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 85.32, ["Mega|Ride"] = 304.69, ["Mega|Fly|Ride"] = 252.2}},
    ["rbxassetid://14360917588"] = {name = "Magma Moose", prices = {["default"] = 2.1, ["Fly"] = 28.6, ["Ride"] = 16.65, ["Fly|Ride"] = 61.66, ["Neon"] = 15.74, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 282.65, ["Mega"] = 137.63, ["Mega|Fly"] = 282.65, ["Mega|Ride"] = 156.29, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://18957942216"] = {name = "Starhopper", prices = {["default"] = 3.89, ["Fly|Ride"] = 141.87, ["Neon"] = 13.13, ["Neon|Ride"] = 21.7, ["Neon|Fly|Ride"] = 635.15, ["Mega"] = 164.1, ["Mega|Fly"] = 183.75, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 935.17}},
    ["rbxassetid://3181727071"] = {name = "Puma", prices = {["default"] = 2.1, ["Fly"] = 15.47, ["Ride"] = 15.73, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 27.33, ["Neon|Ride"] = 15.62, ["Neon|Fly|Ride"] = 41.96, ["Mega"] = 20.22, ["Mega|Fly"] = 84, ["Mega|Ride"] = 30.19, ["Mega|Fly|Ride"] = 101.07}},
    ["rbxassetid://4841039508"] = {name = "Rock", prices = {["default"] = 2.1, ["Ride"] = 18, ["Fly|Ride"] = 91.6, ["Neon"] = 8.81, ["Neon|Fly"] = 184.21, ["Neon|Ride"] = 32.8, ["Neon|Fly|Ride"] = 94.95, ["Mega"] = 138.69, ["Mega|Ride"] = 106.31, ["Mega|Fly|Ride"] = 220.5}},
    ["rbxassetid://94235745630523"] = {name = "Rainbow Trout", prices = {["default"] = 2.1, ["Fly"] = 36.01, ["Ride"] = 65.63, ["Neon"] = 8.49, ["Neon|Ride"] = 281.58, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 59.74, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 1004.07}},
    ["rbxassetid://4440867249"] = {name = "Llama", prices = {["default"] = 65.63, ["Fly"] = 113.29, ["Ride"] = 95.27, ["Fly|Ride"] = 131.25, ["Neon"] = 395.96, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 443.63, ["Mega|Ride"] = 3530.3, ["Mega|Fly|Ride"] = 1706.25}},
    ["rbxassetid://11571113805"] = {name = "Bloodhound", prices = {["default"] = 3.68, ["Fly"] = 78.75, ["Ride"] = 70.94, ["Neon"] = 19.08, ["Neon|Ride"] = 61.64, ["Neon|Fly|Ride"] = 141.87, ["Mega"] = 125.98, ["Mega|Ride"] = 150.94, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://78423968285099"] = {name = "Wren", prices = {["default"] = 2.1, ["Ride"] = 70.94, ["Neon"] = 6.14, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 512.38, ["Mega"] = 55.13, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 91.05, ["Mega|Fly|Ride"] = 211.74}},
    ["rbxassetid://110871792705214"] = {name = "Burger Bear", prices = {["default"] = 65.63, ["Fly"] = 99.75, ["Ride"] = 113.29, ["Fly|Ride"] = 215.96, ["Neon"] = 210, ["Neon|Ride"] = 267.04, ["Neon|Fly|Ride"] = 343.88, ["Mega"] = 635.15, ["Mega|Ride"] = 633.03, ["Mega|Fly|Ride"] = 988.71}},
    ["rbxassetid://3181727637"] = {name = "Fennec Fox", prices = {["default"] = 2.1, ["Fly"] = 14.42, ["Ride"] = 13.64, ["Fly|Ride"] = 56.44, ["Neon"] = 2.1, ["Neon|Fly"] = 15.75, ["Neon|Ride"] = 15.1, ["Neon|Fly|Ride"] = 32.82, ["Mega"] = 17.05, ["Mega|Ride"] = 32.64, ["Mega|Fly|Ride"] = 125.99}},
    ["rbxassetid://115530716039589"] = {name = "Milk Choccybunny", prices = {["default"] = 2.1, ["Neon"] = 3.29, ["Neon|Ride"] = 38.9, ["Neon|Fly|Ride"] = 56, ["Mega"] = 24.91, ["Mega|Fly"] = 118.13, ["Mega|Ride"] = 84.61, ["Mega|Fly|Ride"] = 177.19}},
    ["rbxassetid://83001092186817"] = {name = "White Choccybunny", prices = {["default"] = 2.1, ["Fly"] = 63.52, ["Ride"] = 42, ["Fly|Ride"] = 105.88, ["Neon"] = 6.45, ["Neon|Ride"] = 66.91, ["Mega"] = 54.99, ["Mega|Ride"] = 113.7, ["Mega|Fly|Ride"] = 227.07}},
    ["rbxassetid://103795616446776"] = {name = "Waffle Wyrm", prices = {["default"] = 2.1, ["Fly"] = 36.07, ["Ride"] = 33.39, ["Fly|Ride"] = 91.31, ["Neon"] = 15.74, ["Neon|Ride"] = 56.44, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 77.1, ["Mega|Fly"] = 154.88, ["Mega|Ride"] = 111.57, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://9982358951"] = {name = "Orangutan", prices = {["default"] = 2.1, ["Fly"] = 16.95, ["Ride"] = 12.77, ["Fly|Ride"] = 35.83, ["Neon"] = 2.1, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 14.42, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://129021417712364"] = {name = "Kage Crow", prices = {["default"] = 13.13, ["Ride"] = 105, ["Fly|Ride"] = 328.13, ["Neon"] = 66.71, ["Neon|Fly"] = 152.92, ["Neon|Ride"] = 110.11, ["Neon|Fly|Ride"] = 70.94, ["Mega"] = 422.38, ["Mega|Ride"] = 456.47, ["Mega|Fly|Ride"] = 407.4}},
    ["rbxassetid://4849941238"] = {name = "Hedgehog", prices = {["default"] = 2315.25, ["Ride"] = 2493.75, ["Fly|Ride"] = 2756.25, ["Neon|Ride"] = 10585.57, ["Neon|Fly|Ride"] = 10651.34}},
    ["rbxassetid://4800190144"] = {name = "Ginger Cat", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 15.43, ["Fly|Ride"] = 43.22, ["Neon"] = 6.5, ["Neon|Fly"] = 58.97, ["Neon|Ride"] = 20.98, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 73.41, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://18119333909"] = {name = "Rodeo Bull", prices = {["default"] = 2.1, ["Neon"] = 13.57, ["Neon|Fly|Ride"] = 228.24, ["Mega"] = 88.93, ["Mega|Fly"] = 656.25, ["Mega|Ride"] = 328.13, ["Mega|Fly|Ride"] = 846.86}},
    ["rbxassetid://11837080223"] = {name = "Highland Cow", prices = {["default"] = 21, ["Ride"] = 39.38, ["Fly|Ride"] = 61.69, ["Neon"] = 75.32, ["Neon|Ride"] = 163.04, ["Mega"] = 368.06, ["Mega|Ride"] = 682.5, ["Mega|Fly|Ride"] = 702.9}},
    ["rbxassetid://14398816006"] = {name = "Rooster", prices = {["default"] = 56.42, ["Ride"] = 127.03, ["Neon"] = 144.38, ["Neon|Ride"] = 456.47, ["Neon|Fly|Ride"] = 846.86, ["Mega"] = 735, ["Mega|Ride"] = 543.38, ["Mega|Fly|Ride"] = 565.29}},
    ["rbxassetid://3409444089"] = {name = "Hyena", prices = {["default"] = 151.25, ["Fly"] = 282.65, ["Ride"] = 191.75, ["Fly|Ride"] = 300.16, ["Neon"] = 974.01, ["Neon|Ride"] = 853.13, ["Neon|Fly|Ride"] = 962.06, ["Mega"] = 6351.35, ["Mega|Fly|Ride"] = 2890.34}},
    ["rbxassetid://127067345833475"] = {name = "Hummingbird", prices = {["default"] = 21, ["Ride"] = 30.19, ["Fly|Ride"] = 88.93, ["Neon"] = 24.29, ["Neon|Ride"] = 99.52, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 143.98, ["Mega|Fly"] = 148.22, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 437.07}},
    ["rbxassetid://130497948875084"] = {name = "Marabou Stork", prices = {["default"] = 2.1, ["Ride"] = 63.52, ["Fly|Ride"] = 131.25, ["Neon"] = 7.86, ["Neon|Ride"] = 36.01, ["Mega"] = 70.94, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://127017727552531"] = {name = "Angus Calf", prices = {["default"] = 2.1, ["Fly"] = 105, ["Ride"] = 28.61, ["Fly|Ride"] = 99.28, ["Neon"] = 6.56, ["Neon|Ride"] = 34.12, ["Neon|Fly|Ride"] = 113.29, ["Mega"] = 62.93, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 85.32, ["Mega|Fly|Ride"] = 147}},
    ["rbxassetid://12779130089"] = {name = "Sprout Snail", prices = {["default"] = 14.42, ["Ride"] = 28.6, ["Fly|Ride"] = 141.87, ["Neon|Ride"] = 1552.91, ["Mega"] = 448.85, ["Mega|Ride"] = 328.13, ["Mega|Fly|Ride"] = 439.04}},
    ["rbxassetid://117824155556510"] = {name = "Princess Mare", prices = {["default"] = 2.1, ["Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Ride"] = 26.25, ["Mega"] = 16.02, ["Mega|Fly"] = 84.71, ["Mega|Ride"] = 98.16}},
    ["rbxassetid://122766274014139"] = {name = "Gaelic Fae", prices = {["default"] = 115.4, ["Ride"] = 124.69, ["Fly|Ride"] = 147, ["Neon"] = 439.2, ["Neon|Ride"] = 379.31, ["Neon|Fly|Ride"] = 603.4, ["Mega"] = 1417.5, ["Mega|Fly|Ride"] = 1443.75}},
    ["rbxassetid://17255807019"] = {name = "Weevil", prices = {["default"] = 2.1, ["Ride"] = 32.29, ["Neon"] = 4.59, ["Neon|Ride"] = 151.14, ["Neon|Fly|Ride"] = 282.65, ["Mega"] = 73.97, ["Mega|Ride"] = 122.07}},
    ["rbxassetid://3743720235"] = {name = "Capybara", prices = {["default"] = 42.79, ["Ride"] = 98.44, ["Fly|Ride"] = 232.83, ["Neon"] = 339.94, ["Neon|Ride"] = 414.11, ["Neon|Fly|Ride"] = 475.96, ["Mega"] = 1835.55, ["Mega|Ride"] = 1552.91, ["Mega|Fly|Ride"] = 1359.2}},
    ["rbxassetid://106815320234576"] = {name = "Ehecatl", prices = {["default"] = 2.1, ["Fly"] = 19.06, ["Ride"] = 12.71, ["Fly|Ride"] = 84.71, ["Neon"] = 3.63, ["Neon|Fly"] = 70.95, ["Neon|Ride"] = 22.32, ["Mega"] = 34.13, ["Mega|Ride"] = 134.67, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://110449571836616"] = {name = "Irish Setter", prices = {["default"] = 2.1, ["Ride"] = 2823.18, ["Neon"] = 10.5, ["Mega"] = 65.5, ["Mega|Ride"] = 199.03, ["Mega|Fly|Ride"] = 357}},
    ["rbxassetid://93751644677101"] = {name = "Winter Doe", prices = {["default"] = 3.42, ["Fly"] = 84.71, ["Ride"] = 38.06, ["Fly|Ride"] = 211.74, ["Neon"] = 15.74, ["Neon|Fly"] = 271.04, ["Neon|Ride"] = 42.36, ["Neon|Fly|Ride"] = 289.86, ["Mega"] = 101.07, ["Mega|Ride"] = 296.42, ["Mega|Fly|Ride"] = 278.41}},
    ["rbxassetid://90667836208550"] = {name = "Munchkin Cat", prices = {["default"] = 472.5, ["Ride"] = 485.63, ["Fly|Ride"] = 598.5, ["Neon"] = 1391.04, ["Neon|Ride"] = 1312.49, ["Neon|Fly|Ride"] = 1363.64, ["Mega"] = 3602.79, ["Mega|Ride"] = 3525.38, ["Mega|Fly|Ride"] = 3577.75}},
    ["rbxassetid://3743734696"] = {name = "Rhino", prices = {["default"] = 32.82, ["Ride"] = 44.61, ["Fly|Ride"] = 109.05, ["Neon"] = 153.86, ["Neon|Ride"] = 205.42, ["Neon|Fly|Ride"] = 423.45, ["Mega"] = 1073.39, ["Mega|Ride"] = 962.07, ["Mega|Fly|Ride"] = 767.97}},
    ["rbxassetid://7734928397"] = {name = "Halloween Blue Scorpion", prices = {["default"] = 2.1, ["Fly"] = 32.96, ["Ride"] = 16.1, ["Fly|Ride"] = 84.71, ["Neon"] = 4.92, ["Neon|Ride"] = 22.83, ["Neon|Fly|Ride"] = 99.52, ["Mega"] = 101.07, ["Mega|Fly"] = 105, ["Mega|Ride"] = 70.88, ["Mega|Fly|Ride"] = 141.74}},
    ["rbxassetid://116859365721104"] = {name = "Shadow Dragon Ducky", prices = {["default"] = 7.64, ["Fly"] = 111.57, ["Ride"] = 26.25, ["Fly|Ride"] = 96.34, ["Neon"] = 38.07, ["Neon|Fly"] = 122.11, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 187.69, ["Mega"] = 203.44, ["Mega|Fly"] = 886.08, ["Mega|Ride"] = 267.79, ["Mega|Fly|Ride"] = 321.57}},
    ["rbxassetid://6060991084"] = {name = "Musk Ox", prices = {["default"] = 6.41, ["Ride"] = 18.27, ["Fly|Ride"] = 63.36, ["Neon"] = 45.82, ["Neon|Ride"] = 74.11, ["Neon|Fly|Ride"] = 153.57, ["Mega"] = 423.45, ["Mega|Ride"] = 304.69, ["Mega|Fly|Ride"] = 383.21}},
    ["rbxassetid://119284351481681"] = {name = "Violet Friend", prices = {["default"] = 3.29, ["Neon"] = 12.34, ["Mega"] = 41.13, ["Mega|Ride"] = 110.25, ["Mega|Fly|Ride"] = 511.88}},
    ["rbxassetid://10971808356"] = {name = "Basilisk", prices = {["default"] = 2.1, ["Fly"] = 51.19, ["Ride"] = 15.81, ["Fly|Ride"] = 55.13, ["Neon"] = 11.82, ["Neon|Ride"] = 59.07, ["Mega"] = 197.97, ["Mega|Ride"] = 136.96}},
    ["rbxassetid://3744706727"] = {name = "Platypus", prices = {["default"] = 124.69, ["Ride"] = 114.19, ["Fly|Ride"] = 182.61, ["Neon"] = 498.66, ["Neon|Ride"] = 514.14, ["Neon|Fly|Ride"] = 564.38, ["Mega"] = 4108.1, ["Mega|Fly|Ride"] = 3527.13}},
    ["rbxassetid://12480556316"] = {name = "Black Macaque", prices = {["default"] = 34.13, ["Ride"] = 210, ["Neon"] = 131.25, ["Mega|Fly|Ride"] = 912.92}},
    ["rbxassetid://4849941000"] = {name = "Dalmatian", prices = {["default"] = 2625, ["Ride"] = 2198.44, ["Fly|Ride"] = 2034.38, ["Neon"] = 12704.24, ["Neon|Fly|Ride"] = 5844.09, ["Mega|Fly|Ride"] = 16936.91}},
    ["rbxassetid://139319822015938"] = {name = "Sea Skeleton Panda", prices = {["default"] = 2.1, ["Fly"] = 65625, ["Ride"] = 22.32, ["Fly|Ride"] = 91.88, ["Neon"] = 11.34, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 48.86, ["Neon|Fly|Ride"] = 185.27, ["Mega"] = 65.65, ["Mega|Fly"] = 282.65, ["Mega|Ride"] = 104.81, ["Mega|Fly|Ride"] = 282.65}},
    ["rbxassetid://104838807480936"] = {name = "Winter Fawn", prices = {["default"] = 2.1, ["Ride"] = 17.14, ["Neon"] = 9.19, ["Neon|Ride"] = 42.36, ["Neon|Fly|Ride"] = 110.11, ["Mega"] = 81.38, ["Mega|Ride"] = 170.62, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://100705885132301"] = {name = "Cabbit", prices = {["default"] = 1311.19, ["Ride"] = 1312.5, ["Fly|Ride"] = 1483.13, ["Neon"] = 5647.04, ["Neon|Ride"] = 5325.68, ["Neon|Fly|Ride"] = 4395.57, ["Mega|Ride"] = 16029.72, ["Mega|Fly|Ride"] = 12651.19}},
    ["rbxassetid://12480406935"] = {name = "Binturong", prices = {["default"] = 52.45, ["Ride"] = 74.82, ["Fly|Ride"] = 296.75, ["Neon"] = 450.72, ["Neon|Ride"] = 846.86, ["Neon|Fly|Ride"] = 734.91, ["Mega"] = 1058.57, ["Mega|Ride"] = 1129.49, ["Mega|Fly|Ride"] = 765.19}},
    ["rbxassetid://73245262062822"] = {name = "Prism Snake", prices = {["default"] = 2.1, ["Ride"] = 37.07, ["Fly|Ride"] = 52.5, ["Neon"] = 9, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 141.87, ["Mega"] = 148.22, ["Mega|Ride"] = 351.45, ["Mega|Fly|Ride"] = 364.23}},
    ["rbxassetid://113717425344888"] = {name = "Magpie", prices = {["default"] = 2.1, ["Neon"] = 3.61, ["Neon|Fly"] = 59.36, ["Neon|Ride"] = 31.82, ["Mega"] = 19.29}},
    ["rbxassetid://10318105900"] = {name = "Purple Butterfly", prices = {["default"] = 65.58, ["Ride"] = 127.03, ["Neon"] = 610.46, ["Neon|Ride"] = 739.94, ["Neon|Fly|Ride"] = 973.88, ["Mega"] = 8468.46, ["Mega|Fly|Ride"] = 2399.76}},
    ["rbxassetid://95049698731940"] = {name = "Throwback Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15503941919"] = {name = "Arctic Hare", prices = {["default"] = 2.1, ["Ride"] = 70.93, ["Neon"] = 9.19, ["Neon|Ride"] = 41.29, ["Neon|Fly|Ride"] = 136.96, ["Mega"] = 84.69, ["Mega|Ride"] = 124.92, ["Mega|Fly|Ride"] = 423.45}},
    ["rbxassetid://10274421272"] = {name = "Royal Corgi", prices = {["default"] = 111.57, ["Ride"] = 190.55, ["Fly|Ride"] = 190.55, ["Neon"] = 501.83, ["Neon|Ride"] = 381.15, ["Neon|Fly|Ride"] = 459.38, ["Mega"] = 3017.44, ["Mega|Ride"] = 2493.75, ["Mega|Fly|Ride"] = 1552.91}},
    ["rbxassetid://13978968837"] = {name = "Bird of Paradise", prices = {["default"] = 7.23, ["Fly"] = 98.44, ["Ride"] = 28.6, ["Neon"] = 18.38, ["Neon|Ride"] = 70.35, ["Neon|Fly|Ride"] = 221.4, ["Mega"] = 110.25, ["Mega|Ride"] = 320.76, ["Mega|Fly|Ride"] = 210.67}},
    ["rbxassetid://3261465850"] = {name = "Pink Cat", prices = {["default"] = 262.5, ["Ride"] = 325.03, ["Fly|Ride"] = 408.19, ["Neon|Ride"] = 1191.75, ["Neon|Fly|Ride"] = 1050, ["Mega|Fly|Ride"] = 4184.55}},
    ["rbxassetid://8969010905"] = {name = "Red Fox", prices = {["default"] = 3.82, ["Fly"] = 91.88, ["Ride"] = 24.92, ["Fly|Ride"] = 136.5, ["Neon"] = 15.25, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 131.28, ["Mega"] = 176.8, ["Mega|Ride"] = 197.37, ["Mega|Fly|Ride"] = 301.27}},
    ["rbxassetid://3181728128"] = {name = "Red Panda", prices = {["default"] = 2.1, ["Fly"] = 14.12, ["Ride"] = 15.49, ["Fly|Ride"] = 37.59, ["Neon"] = 2.1, ["Neon|Fly"] = 38.07, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 59.07, ["Mega"] = 36.75, ["Mega|Fly"] = 49.81, ["Mega|Ride"] = 61.69, ["Mega|Fly|Ride"] = 122.07}},
    ["rbxassetid://13077769577"] = {name = "Pelican", prices = {["default"] = 984.38, ["Ride"] = 1045.88, ["Fly|Ride"] = 1170.78, ["Neon"] = 4412.33, ["Neon|Fly|Ride"] = 6086.81, ["Mega|Fly|Ride"] = 17190.97}},
    ["rbxassetid://115281603518501"] = {name = "DJ Snooze", prices = {["default"] = 2.1, ["Ride"] = 50.93, ["Neon"] = 30.82, ["Mega"] = 152.93, ["Mega|Ride"] = 192.71, ["Mega|Fly|Ride"] = 302.54}},
    ["rbxassetid://111847888001946"] = {name = "Choco Penguin", prices = {["default"] = 7.86, ["Fly"] = 28.87, ["Ride"] = 31.82, ["Fly|Ride"] = 105, ["Neon"] = 15.75, ["Neon|Fly"] = 52.5, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 104.98, ["Mega"] = 124.69, ["Mega|Ride"] = 190.55, ["Mega|Fly|Ride"] = 270.31}},
    ["rbxassetid://4621220487"] = {name = "Panda", prices = {["default"] = 35.38, ["Fly"] = 28.86, ["Ride"] = 34.13, ["Fly|Ride"] = 68.25, ["Neon"] = 279.51, ["Neon|Fly"] = 12600, ["Neon|Ride"] = 204.75, ["Neon|Fly|Ride"] = 217.88, ["Mega|Ride"] = 684.7, ["Mega|Fly|Ride"] = 821.06}},
    ["rbxassetid://12917347184"] = {name = "Flower Power Duckling", prices = {["default"] = 13.99, ["Fly"] = 65.63, ["Ride"] = 40.25, ["Fly|Ride"] = 98.44, ["Neon"] = 59.05, ["Neon|Ride"] = 83.84, ["Neon|Fly|Ride"] = 138.32, ["Mega"] = 357.8, ["Mega|Ride"] = 366.28, ["Mega|Fly|Ride"] = 423.45}},
    ["rbxassetid://93775555430694"] = {name = "Pumpkin Friend", prices = {["default"] = 24.94, ["Ride"] = 105.88, ["Fly|Ride"] = 502.69, ["Neon"] = 91.29, ["Neon|Fly"] = 127.07, ["Neon|Ride"] = 124.92, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 656.25, ["Mega|Ride"] = 603.75, ["Mega|Fly|Ride"] = 649.98}},
    ["rbxassetid://83317902236850"] = {name = "Kakapo", prices = {["default"] = 2.1, ["Ride"] = 184.89, ["Fly|Ride"] = 152.86, ["Neon"] = 2.1, ["Neon|Ride"] = 90.16, ["Neon|Fly|Ride"] = 99.52, ["Mega"] = 14.44, ["Mega|Ride"] = 103.76, ["Mega|Fly|Ride"] = 139.74}},
    ["rbxassetid://5862774043"] = {name = "Ghost Bunny", prices = {["default"] = 32.82, ["Fly"] = 45.67, ["Ride"] = 47.25, ["Fly|Ride"] = 78.75, ["Neon"] = 300.09, ["Neon|Fly"] = 288.75, ["Neon|Ride"] = 211.74, ["Neon|Fly|Ride"] = 423.45, ["Mega"] = 3387.4, ["Mega|Fly|Ride"] = 916.13}},
    ["rbxassetid://10639131895"] = {name = "Spider Crab", prices = {["default"] = 2.1, ["Fly"] = 740.67, ["Ride"] = 18.51, ["Fly|Ride"] = 105, ["Mega"] = 525}},
    ["rbxassetid://10193736072"] = {name = "Red Crowned Crane", prices = {["default"] = 2.1, ["Fly"] = 48.57, ["Ride"] = 18.38, ["Fly|Ride"] = 70.93, ["Neon"] = 27.4, ["Neon|Fly"] = 59.07, ["Neon|Ride"] = 38.82, ["Mega"] = 538.97}},
    ["rbxassetid://13804047294"] = {name = "Arctic Tern", prices = {["default"] = 2.1, ["Ride"] = 32.82, ["Neon"] = 21, ["Neon|Fly|Ride"] = 550.46, ["Mega"] = 187.69}},
    ["rbxassetid://14883937353"] = {name = "Ghost Dog", prices = {["default"] = 18.73, ["Fly"] = 131.22, ["Ride"] = 32.82, ["Fly|Ride"] = 529.29, ["Neon"] = 94.48, ["Neon|Ride"] = 171.94, ["Neon|Fly|Ride"] = 325, ["Mega|Ride"] = 459.36, ["Mega|Fly|Ride"] = 528.94}},
    ["rbxassetid://103241919688695"] = {name = "2025 Birthday Butterfly", prices = {["default"] = 7.87, ["Neon"] = 26.25, ["Neon|Ride"] = 84.71, ["Mega"] = 136.32, ["Mega|Ride"] = 127.03, ["Mega|Fly|Ride"] = 211.74}},
    ["rbxassetid://86594144838863"] = {name = "Tree Frog", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 2.1, ["Neon|Ride"] = 23.63, ["Mega"] = 11.74, ["Mega|Ride"] = 60.59, ["Mega|Fly|Ride"] = 138.69}},
    ["rbxassetid://99048375832409"] = {name = "Shih Tzu", prices = {["default"] = 2.1, ["Fly"] = 34.13, ["Ride"] = 20.12, ["Neon"] = 2.1, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 133.39, ["Mega"] = 12.73, ["Mega|Ride"] = 39.19, ["Mega|Fly|Ride"] = 125.98}},
    ["rbxassetid://6998403122"] = {name = "Kirin", prices = {["default"] = 2.1, ["Fly"] = 31.17, ["Ride"] = 15.63, ["Fly|Ride"] = 39.37, ["Neon"] = 11.42, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 72.19, ["Mega"] = 39.37, ["Mega|Ride"] = 59.3, ["Mega|Fly|Ride"] = 111.57}},
    ["rbxassetid://15930472964"] = {name = "Gila Monster", prices = {["default"] = 2.1, ["Ride"] = 28.88, ["Fly|Ride"] = 5135.55, ["Neon"] = 15.75, ["Mega"] = 268.89, ["Mega|Ride"] = 282.65, ["Mega|Fly|Ride"] = 304.69}},
    ["rbxassetid://5721843144"] = {name = "Dilophosaurus", prices = {["default"] = 2.1, ["Fly"] = 25.41, ["Ride"] = 13.13, ["Fly|Ride"] = 40.68, ["Neon"] = 11.19, ["Neon|Fly"] = 240.34, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 57.18, ["Mega"] = 230.35, ["Mega|Fly|Ride"] = 275.61}},
    ["rbxassetid://109520235810036"] = {name = "Mini Schnauzer", prices = {["default"] = 61.1, ["Ride"] = 65.63, ["Fly|Ride"] = 529.29, ["Neon"] = 196.87, ["Neon|Ride"] = 259.88, ["Neon|Fly|Ride"] = 492.19, ["Mega"] = 1412.13, ["Mega|Ride"] = 630, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://3181728229"] = {name = "Snow Cat", prices = {["default"] = 2.1, ["Fly"] = 16.85, ["Ride"] = 13.07, ["Fly|Ride"] = 42.36, ["Neon"] = 2.1, ["Neon|Fly"] = 20.69, ["Neon|Ride"] = 16.69, ["Neon|Fly|Ride"] = 48.57, ["Mega"] = 27.93, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 102.38}},
    ["rbxassetid://4506925747"] = {name = "Wolf", prices = {["default"] = 8.39, ["Fly"] = 57.86, ["Ride"] = 24.91, ["Fly|Ride"] = 65.63, ["Neon"] = 19.69, ["Neon|Fly"] = 83.66, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 301.27, ["Mega|Ride"] = 196.76, ["Mega|Fly|Ride"] = 421.32}},
    ["rbxassetid://5862774473"] = {name = "Albino Bat", prices = {["default"] = 12.75, ["Fly"] = 27.54, ["Ride"] = 19.06, ["Fly|Ride"] = 74.82, ["Neon"] = 17.13, ["Neon|Fly"] = 27.39, ["Neon|Ride"] = 51.85, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 446.25, ["Mega|Ride"] = 300.57, ["Mega|Fly|Ride"] = 490.12}},
    ["rbxassetid://14978701751"] = {name = "Scarecrow", prices = {["default"] = 2.43, ["Fly"] = 140.43, ["Ride"] = 39.38, ["Fly|Ride"] = 65.63, ["Neon"] = 10.48, ["Neon|Fly"] = 76.47, ["Neon|Ride"] = 52.95, ["Neon|Fly|Ride"] = 228.24, ["Mega"] = 177.19, ["Mega|Ride"] = 175.88, ["Mega|Fly|Ride"] = 421.32}},
    ["rbxassetid://10235589000"] = {name = "Corgi", prices = {["default"] = 2.1, ["Fly"] = 16.94, ["Ride"] = 15.89, ["Fly|Ride"] = 40.69, ["Neon"] = 3.29, ["Neon|Fly"] = 60.9, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 57.18, ["Mega"] = 40.68, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 57.75, ["Mega|Fly|Ride"] = 121.95}},
    ["rbxassetid://103710623311342"] = {name = "Ghost Chick", prices = {["default"] = 2.1, ["Ride"] = 27.67, ["Neon"] = 14.81, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 211.74, ["Mega"] = 91.88, ["Mega|Fly"] = 735, ["Mega|Ride"] = 141.75, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://4440866423"] = {name = "Cow", prices = {["default"] = 1164.19, ["Fly"] = 1168.13, ["Ride"] = 1170.75, ["Fly|Ride"] = 1191.75, ["Neon"] = 4235.8, ["Neon|Fly|Ride"] = 3122.44, ["Mega|Fly|Ride"] = 7389.38}},
    ["rbxassetid://15093139154"] = {name = "Slime", prices = {["default"] = 68.34, ["Ride"] = 109.05, ["Neon"] = 257.25, ["Neon|Ride"] = 319.54, ["Neon|Fly|Ride"] = 338.75, ["Mega"] = 3147.38, ["Mega|Fly|Ride"] = 1298.92}},
    ["rbxassetid://82170828935980"] = {name = "Dracula Fish", prices = {["default"] = 2.1, ["Fly"] = 63.37, ["Ride"] = 70.94, ["Fly|Ride"] = 152.94, ["Neon"] = 3.93, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 127.03, ["Mega"] = 59.3, ["Mega|Fly"] = 196.88, ["Mega|Ride"] = 141.87, ["Mega|Fly|Ride"] = 423.45}},
    ["rbxassetid://11109302289"] = {name = "Zombie Wolf", prices = {["default"] = 28.3, ["Ride"] = 61.64, ["Fly|Ride"] = 159.86, ["Neon"] = 170.63, ["Neon|Fly"] = 196.88, ["Neon|Ride"] = 174.56, ["Neon|Fly|Ride"] = 304.69, ["Mega"] = 2010.69, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 766.14}},
    ["rbxassetid://15369729071"] = {name = "Nutcracker Squirrel", prices = {["default"] = 2.1, ["Ride"] = 24.36, ["Neon"] = 20.98, ["Neon|Ride"] = 76.63, ["Neon|Fly|Ride"] = 141.87, ["Mega"] = 116.82, ["Mega|Ride"] = 148.22, ["Mega|Fly|Ride"] = 312.3}},
    ["rbxassetid://9800792849"] = {name = "Goat", prices = {["default"] = 300.06, ["Fly"] = 423.45, ["Ride"] = 316.32, ["Fly|Ride"] = 427.88, ["Neon"] = 2117.38, ["Neon|Ride"] = 1326.94, ["Neon|Fly|Ride"] = 1279.69, ["Mega|Fly|Ride"] = 4298.69}},
    ["rbxassetid://12509687499"] = {name = "Banded Palm Civet", prices = {["default"] = 2.1, ["Ride"] = 52.5, ["Fly|Ride"] = 182.61, ["Neon"] = 27.39, ["Neon|Ride"] = 93.17, ["Neon|Fly|Ride"] = 141.87, ["Mega"] = 84.71, ["Mega|Fly"] = 282.65, ["Mega|Ride"] = 131.25}},
    ["rbxassetid://10381386150"] = {name = "Rhino Beetle", prices = {["default"] = 2.1, ["Ride"] = 31.5, ["Fly|Ride"] = 45.67, ["Neon"] = 17.07}},
    ["rbxassetid://130734656883878"] = {name = "Merry Mistletroll", prices = {["default"] = 15.75, ["Ride"] = 65.63, ["Neon"] = 76.47, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 296.42, ["Mega|Ride"] = 357.9, ["Mega|Fly|Ride"] = 296.42}},
    ["rbxassetid://15923337068"] = {name = "Oryx", prices = {["default"] = 2.1, ["Ride"] = 42.15, ["Fly|Ride"] = 99.52, ["Neon"] = 15.75, ["Mega"] = 179.97, ["Mega|Ride"] = 211.74}},
    ["rbxassetid://6245080365"] = {name = "Ox", prices = {["default"] = 2.1, ["Fly"] = 21.15, ["Ride"] = 13.11, ["Fly|Ride"] = 32.69, ["Neon"] = 2.1, ["Neon|Fly"] = 29.58, ["Neon|Ride"] = 19.06, ["Neon|Fly|Ride"] = 137.13, ["Mega"] = 27.57, ["Mega|Ride"] = 35.81, ["Mega|Fly|Ride"] = 55.06}},
    ["rbxassetid://13810870050"] = {name = "African Wild Dog", prices = {["default"] = 6351.35, ["Ride"] = 5446.88, ["Fly|Ride"] = 4996.69, ["Neon"] = 31760.57, ["Neon|Fly|Ride"] = 18112.5, ["Mega|Fly|Ride"] = 84684.5}},
    ["rbxassetid://12596400214"] = {name = "Goldfish", prices = {["default"] = 7.88, ["Fly"] = 61.64, ["Ride"] = 304.8, ["Neon"] = 93.18, ["Neon|Ride"] = 57.18, ["Mega"] = 418.04, ["Mega|Ride"] = 313.69, ["Mega|Fly|Ride"] = 732.62}},
    ["rbxassetid://4736656915"] = {name = "Australian Kelpie", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 21.19, ["Fly|Ride"] = 51.81, ["Neon"] = 10.6, ["Neon|Ride"] = 28.04, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 130.11, ["Mega|Ride"] = 127.03, ["Mega|Fly|Ride"] = 251.32}},
    ["rbxassetid://3743711305"] = {name = "Crocodile", prices = {["default"] = 498.75, ["Fly"] = 840, ["Ride"] = 533.79, ["Fly|Ride"] = 595.88, ["Neon"] = 3281.25, ["Neon|Ride"] = 1443.75, ["Neon|Fly|Ride"] = 1550.15, ["Mega|Fly|Ride"] = 4869.23}},
    ["rbxassetid://74373220330198"] = {name = "Officer Gibbon", prices = {["default"] = 5.25, ["Ride"] = 17.05, ["Neon"] = 17.07, ["Neon|Ride"] = 291.38, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 104.31, ["Mega|Ride"] = 193.78, ["Mega|Fly|Ride"] = 577.5}},
    ["rbxassetid://18508184138"] = {name = "Peregrine Falcon", prices = {["default"] = 2.63, ["Fly"] = 131.25, ["Ride"] = 141.87, ["Neon"] = 38.13, ["Neon|Ride"] = 184.21, ["Neon|Fly|Ride"] = 14114.81, ["Mega"] = 282.19, ["Mega|Ride"] = 359.52}},
    ["rbxassetid://92389214029179"] = {name = "Kaijunior", prices = {["default"] = 2.1, ["Ride"] = 20.35, ["Fly|Ride"] = 76.62, ["Neon"] = 4.39, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 53.65, ["Neon|Fly|Ride"] = 109.05, ["Mega"] = 38.82, ["Mega|Ride"] = 79.2, ["Mega|Fly|Ride"] = 156.18}},
    ["rbxassetid://3409443986"] = {name = "Flamingo", prices = {["default"] = 943.19, ["Ride"] = 759.94, ["Fly|Ride"] = 908.25, ["Neon|Ride"] = 3195.19, ["Neon|Fly|Ride"] = 2296.88, ["Mega|Fly|Ride"] = 8751.75}},
    ["rbxassetid://126933432685319"] = {name = "Cattuccino", prices = {["default"] = 5.16, ["Fly"] = 70.94, ["Ride"] = 70.32, ["Neon"] = 21, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 196.9, ["Mega"] = 91.87, ["Mega|Ride"] = 129.94, ["Mega|Fly|Ride"] = 275.23}},
    ["rbxassetid://11631390464"] = {name = "Ermine", prices = {["default"] = 4.98, ["Fly"] = 70.94, ["Ride"] = 42.36, ["Neon"] = 14.44, ["Neon|Ride"] = 45.67, ["Neon|Fly|Ride"] = 121.75, ["Mega"] = 150.94, ["Mega|Ride"] = 189.19, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://4708551221"] = {name = "Emu", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 21.7, ["Fly|Ride"] = 38.96, ["Neon"] = 8.75, ["Neon|Ride"] = 27.54, ["Neon|Fly|Ride"] = 82.62, ["Mega"] = 283.01, ["Mega|Ride"] = 150.33, ["Mega|Fly|Ride"] = 213.85}},
    ["rbxassetid://16088266364"] = {name = "Burning Bunny", prices = {["default"] = 27.04, ["Ride"] = 47.25, ["Fly|Ride"] = 121.75, ["Neon"] = 304.91, ["Neon|Fly"] = 353.61, ["Neon|Ride"] = 141.87, ["Mega|Fly|Ride"] = 676.43}},
    ["rbxassetid://80832101513100"] = {name = "2026 Birthday Butterfly", prices = {["default"] = 2.1, ["Fly"] = 118.13, ["Ride"] = 42.36, ["Fly|Ride"] = 282.65, ["Neon"] = 3.89, ["Neon|Fly|Ride"] = 141.87, ["Mega"] = 26.25, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 211.74}},
    ["rbxassetid://14639007389"] = {name = "Caterpillar", prices = {["default"] = 575.01, ["Ride"] = 532.97, ["Fly|Ride"] = 609.44, ["Neon"] = 2966.25, ["Neon|Fly|Ride"] = 1975.66, ["Mega|Ride"] = 8900.84, ["Mega|Fly|Ride"] = 7350}},
    ["rbxassetid://82920146813845"] = {name = "Little Lamb", prices = {["default"] = 2.1, ["Ride"] = 52.5, ["Neon"] = 6.55, ["Neon|Ride"] = 77.76, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 87.93, ["Mega|Ride"] = 169.32, ["Mega|Fly|Ride"] = 285.83}},
    ["rbxassetid://96424154406922"] = {name = "Crimson Cape", prices = {["default"] = 2.1, ["Ride"] = 25.07, ["Neon"] = 2.1, ["Neon|Ride"] = 42.36, ["Neon|Fly|Ride"] = 105.88, ["Mega"] = 38.07, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://109008428989602"] = {name = "Pangolin", prices = {["default"] = 2.1, ["Ride"] = 28.75, ["Neon"] = 2.37, ["Neon|Ride"] = 52.5, ["Mega"] = 52.95, ["Mega|Fly"] = 103.76, ["Mega|Ride"] = 59.01, ["Mega|Fly|Ride"] = 230.77}},
    ["rbxassetid://16722909218"] = {name = "Floral Eggy", prices = {["default"] = 2.1, ["Ride"] = 68.25, ["Fly|Ride"] = 105.88, ["Neon"] = 13.11, ["Neon|Ride"] = 50.82, ["Mega"] = 141.87}},
    ["rbxassetid://76735046136809"] = {name = "Frostbite Cub", prices = {["default"] = 26.25, ["Fly"] = 152.94, ["Ride"] = 51.7, ["Fly|Ride"] = 137.82, ["Neon"] = 91.87, ["Neon|Fly"] = 423.49, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 312.3, ["Mega"] = 393.75, ["Mega|Ride"] = 392.44, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://15684947715"] = {name = "Quokka", prices = {["default"] = 14.12, ["Ride"] = 61.69, ["Fly|Ride"] = 206.72, ["Neon"] = 78.75, ["Neon|Ride"] = 205.42, ["Neon|Fly|Ride"] = 269.32, ["Mega"] = 419.42, ["Mega|Ride"] = 480.71, ["Mega|Fly|Ride"] = 684.7}},
    ["rbxassetid://5721843001"] = {name = "Deinonychus", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 15.89, ["Fly|Ride"] = 33.89, ["Neon"] = 15.9, ["Neon|Fly"] = 149.48, ["Neon|Ride"] = 27.54, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 306.48, ["Mega|Ride"] = 200.63, ["Mega|Fly|Ride"] = 247.72}},
    ["rbxassetid://16999461770"] = {name = "Inmate Capuchin Monkey", prices = {["default"] = 8.22, ["Ride"] = 30.86, ["Neon"] = 210.98, ["Mega"] = 282.65, ["Mega|Ride"] = 705.01, ["Mega|Fly|Ride"] = 503.26}},
    ["rbxassetid://119664699815373"] = {name = "Frozen Penguin", prices = {["default"] = 2.1, ["Ride"] = 21, ["Fly|Ride"] = 65.63, ["Neon"] = 5.25, ["Neon|Ride"] = 30.82, ["Mega"] = 61.69, ["Mega|Ride"] = 105.88, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://5067924307"] = {name = "Business Monkey", prices = {["default"] = 22.31, ["Fly"] = 134.47, ["Ride"] = 26.23, ["Fly|Ride"] = 65.63, ["Neon"] = 117.53, ["Neon|Ride"] = 131.24, ["Neon|Fly|Ride"] = 304.69, ["Mega"] = 1050, ["Mega|Ride"] = 565.29, ["Mega|Fly|Ride"] = 541.99}},
    ["rbxassetid://126192643157832"] = {name = "Manta Ray", prices = {["default"] = 39.37, ["Neon"] = 134.24, ["Neon|Ride"] = 141.87, ["Mega"] = 410.76, ["Mega|Ride"] = 1975.29, ["Mega|Fly|Ride"] = 635.15}},
    ["rbxassetid://4440866911"] = {name = "Silly Duck", prices = {["default"] = 45.92, ["Fly"] = 99.75, ["Ride"] = 91.8, ["Fly|Ride"] = 127.3, ["Neon"] = 309.99, ["Neon|Fly"] = 425.6, ["Neon|Ride"] = 352.84, ["Neon|Fly|Ride"] = 565.29, ["Mega|Ride"] = 1231.74, ["Mega|Fly|Ride"] = 1278.14}},
    ["rbxassetid://110544962124445"] = {name = "Cake Friend", prices = {["default"] = 84, ["Ride"] = 119.44, ["Fly|Ride"] = 423.45, ["Neon"] = 223.13, ["Neon|Ride"] = 385.88, ["Neon|Fly|Ride"] = 423.45, ["Mega"] = 525, ["Mega|Ride"] = 633.34, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://16127157068"] = {name = "Rice Cake Rabbit", prices = {["default"] = 17.05, ["Ride"] = 93.76, ["Fly|Ride"] = 48.7, ["Neon"] = 91.88, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 152.93, ["Mega"] = 1050, ["Mega|Ride"] = 421.32, ["Mega|Fly|Ride"] = 565.29}},
    ["rbxassetid://7734900613"] = {name = "Halloween Evil Dachshund", prices = {["default"] = 7.87, ["Fly"] = 55.12, ["Ride"] = 26.23, ["Fly|Ride"] = 99.52, ["Neon"] = 63.37, ["Neon|Fly"] = 420, ["Neon|Ride"] = 38.82, ["Mega"] = 486.94, ["Mega|Ride"] = 312.3, ["Mega|Fly|Ride"] = 432.35}},
    ["rbxassetid://9664282145"] = {name = "Robot", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 15.63, ["Fly|Ride"] = 45.94, ["Neon"] = 2.63, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 53.87, ["Mega"] = 48.28, ["Mega|Ride"] = 61.69, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://3261465791"] = {name = "Pink Egg", prices = {["default"] = 838.69}},
    ["rbxassetid://126725051633301"] = {name = "Headless Horse", prices = {["default"] = 31.49, ["Ride"] = 68.49, ["Fly|Ride"] = 210, ["Neon"] = 61.63, ["Neon|Ride"] = 107.33, ["Neon|Fly|Ride"] = 289.86, ["Mega"] = 393.75, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 460.69}},
    ["rbxassetid://88554799028713"] = {name = "Sneak Weasel", prices = {["default"] = 2.1, ["Ride"] = 56.44, ["Neon"] = 3.72, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 391.69, ["Mega"] = 30.16, ["Mega|Ride"] = 72.62, ["Mega|Fly|Ride"] = 210.67}},
    ["rbxassetid://14639008203"] = {name = "English Sheepdog", prices = {["default"] = 22.66, ["Ride"] = 70.59, ["Neon"] = 133.88, ["Neon|Ride"] = 227.11, ["Neon|Fly|Ride"] = 544.69, ["Mega"] = 630.92, ["Mega|Ride"] = 603.75, ["Mega|Fly|Ride"] = 703.29}},
    ["rbxassetid://133131190079833"] = {name = "Oakee", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 65.65, ["Mega"] = 16.95, ["Mega|Ride"] = 136.96}},
    ["rbxassetid://79856043024325"] = {name = "Chestnut Glyptodon", prices = {["default"] = 2.1, ["Neon"] = 3.94, ["Mega"] = 20.98, ["Mega|Ride"] = 127.03, ["Mega|Fly|Ride"] = 367.33}},
    ["rbxassetid://12720028898"] = {name = "Hare", prices = {["default"] = 94.5, ["Fly"] = 152.94, ["Ride"] = 162.14, ["Fly|Ride"] = 262.5, ["Neon"] = 408.19, ["Neon|Ride"] = 538.58, ["Neon|Fly|Ride"] = 568.4, ["Mega|Ride"] = 2155.25, ["Mega|Fly|Ride"] = 1837.5}},
    ["rbxassetid://16897788024"] = {name = "Capuchin Monkey", prices = {["default"] = 2.1, ["Fly"] = 61.74, ["Ride"] = 28.53, ["Fly|Ride"] = 152.94, ["Neon"] = 6.57, ["Neon|Ride"] = 32.83, ["Neon|Fly|Ride"] = 168.91, ["Mega"] = 104.31, ["Mega|Ride"] = 168.93, ["Mega|Fly|Ride"] = 281.58}},
    ["rbxassetid://121639546210522"] = {name = "Amber Butterfly", prices = {["default"] = 2.1, ["Fly"] = 38.83, ["Ride"] = 19.69, ["Fly|Ride"] = 86.62, ["Neon"] = 3.93, ["Neon|Ride"] = 27.54, ["Neon|Fly|Ride"] = 105.88, ["Mega"] = 30.82, ["Mega|Fly"] = 84.71, ["Mega|Ride"] = 103.69, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://79005166120532"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 30.87, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 31.5, ["Mega|Ride"] = 70.38, ["Mega|Fly|Ride"] = 273.78}},
    ["rbxassetid://138741319376538"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 144.38, ["Ride"] = 91.87, ["Neon"] = 4.02, ["Neon|Ride"] = 70.94, ["Mega"] = 42.37, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 706.07}},
    ["rbxassetid://133558151150234"] = {name = "Black Widow", prices = {["default"] = 25.71, ["Ride"] = 86.82, ["Fly|Ride"] = 304.73, ["Neon"] = 281.65, ["Neon|Ride"] = 312.33, ["Neon|Fly|Ride"] = 213.41, ["Mega"] = 912.92, ["Mega|Ride"] = 1132.67, ["Mega|Fly|Ride"] = 846.86}},
    ["rbxassetid://122945704087152"] = {name = "Chilling Spider", prices = {["default"] = 3.82, ["Ride"] = 42, ["Neon"] = 11.82, ["Neon|Ride"] = 76.47, ["Mega"] = 119.05, ["Mega|Ride"] = 152.93}},
    ["rbxassetid://1373237029"] = {name = "Big Head Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://2657668946"] = {name = "Cure All Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://1373237971"] = {name = "Grow Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4315743582"] = {name = "Honey Badger", prices = {["default"] = 334.69, ["Ride"] = 341.25, ["Fly|Ride"] = 396.02, ["Neon"] = 1835.77, ["Neon|Ride"] = 1430.31, ["Neon|Fly|Ride"] = 3175.69, ["Mega|Fly|Ride"] = 3543.75}},
    ["rbxassetid://1373208271"] = {name = "Hyperspeed Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4047157976"] = {name = "Fly Potion", prices = {["default"] = 68.25}},
    ["rbxassetid://3342628435"] = {name = "Ride Potion", prices = {["default"] = 39.32}},
    ["rbxassetid://1509389697"] = {name = "Adopt Me Boy Scooter", prices = {["default"] = 22.31}},
    ["rbxassetid://1509384540"] = {name = "Adopt Me Girl Scooter", prices = {["default"] = 20.57}},
    ["rbxassetid://1256627798"] = {name = "Adopt Me Snowboard 1", prices = {["default"] = 72.19}},
    ["rbxassetid://1256627585"] = {name = "Adopt Me Snowboard 2", prices = {["default"] = 59.07}},
    ["rbxassetid://2782643682"] = {name = "Axel", prices = {["default"] = 8.92}},
    ["rbxassetid://3009779146"] = {name = "Banana Car", prices = {["default"] = 6.56}},
    ["rbxassetid://1306904296"] = {name = "Bathtub", prices = {["default"] = 216.57}},
    ["rbxassetid://1307341557"] = {name = "Bethink Skateboard", prices = {["default"] = 11.81}},
    ["rbxassetid://908269395"] = {name = "Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://1509319125"] = {name = "Black Scooter", prices = {["default"] = 74.82}},
    ["rbxassetid://1306898658"] = {name = "Black Skateboard", prices = {["default"] = 8.54}},
    ["rbxassetid://1256625297"] = {name = "Black Snowboard", prices = {["default"] = 7.88}},
    ["rbxassetid://1266478264"] = {name = "Blue Neon Snowboard", prices = {["default"] = 918.75}},
    ["rbxassetid://4800244517"] = {name = "Blue Rider", prices = {["default"] = 2.1}},
    ["rbxassetid://1509318734"] = {name = "Blue Scooter", prices = {["default"] = 7.87}},
    ["rbxassetid://1306898360"] = {name = "Blue Skateboard", prices = {["default"] = 6.56}},
    ["rbxassetid://1256625905"] = {name = "Blue Snowboard", prices = {["default"] = 10.19}},
    ["rbxassetid://7165481985"] = {name = "Bubble Car", prices = {["default"] = 4.92}},
    ["rbxassetid://12115176522"] = {name = "Toxic Barrel", prices = {["default"] = 13.02}},
    ["rbxassetid://2657667116"] = {name = "Bunny Carriage", prices = {["default"] = 590.62}},
    ["rbxassetid://6475610034"] = {name = "Butterfly Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264167"] = {name = "Camper Van", prices = {["default"] = 2.1}},
    ["rbxassetid://2758237053"] = {name = "Car", prices = {["default"] = 2.1}},
    ["rbxassetid://14465252948"] = {name = "Super Jetpack", prices = {["default"] = 656.24}},
    ["rbxassetid://4754697599"] = {name = "Choo Choo Train", prices = {["default"] = 8.4}},
    ["rbxassetid://2408035766"] = {name = "Cloud", prices = {["default"] = 1370.03}},
    ["rbxassetid://5057099424"] = {name = "Clown Car", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099515"] = {name = "Clown Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2860616529"] = {name = "Convertible", prices = {["default"] = 70.94}},
    ["rbxassetid://4470750671"] = {name = "Cookie Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8203695278"] = {name = "Snowmobile", prices = {["default"] = 6.07}},
    ["rbxassetid://8243269978"] = {name = "Zamboni", prices = {["default"] = 2.1}},
    ["rbxassetid://1509385561"] = {name = "Cupcake Scooter", prices = {["default"] = 14.31}},
    ["rbxassetid://4822522305"] = {name = "Daisy Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8517689681"] = {name = "Landsailer", prices = {["default"] = 2.1}},
    ["rbxassetid://8566306089"] = {name = "Trireme", prices = {["default"] = 2.1}},
    ["rbxassetid://6504033614"] = {name = "Dino Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://1512774745"] = {name = "Doge Scooter", prices = {["default"] = 23.63}},
    ["rbxassetid://1307341942"] = {name = "Doge Skateboard", prices = {["default"] = 43.19}},
    ["rbxassetid://3486906742"] = {name = "Dogmobile", prices = {["default"] = 44.63}},
    ["rbxassetid://2880427418"] = {name = "Donut Cycle", prices = {["default"] = 23.63}},
    ["rbxassetid://3486907843"] = {name = "Donut Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2782643731"] = {name = "Douglas", prices = {["default"] = 11.81}},
    ["rbxassetid://1509391407"] = {name = "Duck Scooter", prices = {["default"] = 35.35}},
    ["rbxassetid://9291032374"] = {name = "Egg Delivery Machine", prices = {["default"] = 5.82}},
    ["rbxassetid://1509377123"] = {name = "Emoji Scooter", prices = {["default"] = 19.34}},
    ["rbxassetid://9973767611"] = {name = "Harvest Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://9973768669"] = {name = "Tractor", prices = {["default"] = 2.1}},
    ["rbxassetid://1307341332"] = {name = "Fidget Skateboard", prices = {["default"] = 15.73}},
    ["rbxassetid://1306904101"] = {name = "Fissy Skateboard", prices = {["default"] = 28.88}},
    ["rbxassetid://4823285384"] = {name = "Flower Wagon", prices = {["default"] = 5.25}},
    ["rbxassetid://7475653998"] = {name = "Fossil Paw Helicopter", prices = {["default"] = 2.61}},
    ["rbxassetid://9406027381"] = {name = "Starter Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://6475609765"] = {name = "Futuristic Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291832"] = {name = "Ghost Vehicle", prices = {["default"] = 1482}},
    ["rbxassetid://10905638416"] = {name = "Ancient Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760422"] = {name = "Bat Face Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://10919870588"] = {name = "Dapper Friend Carrier", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760559"] = {name = "Dirt Bike Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10967588257"] = {name = "Hot Tub Muscle Car", prices = {["default"] = 77.44}},
    ["rbxassetid://10905207734"] = {name = "Soapy Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9037078630"] = {name = "Horse And Carriage", prices = {["default"] = 221.82}},
    ["rbxassetid://10913434990"] = {name = "Unstable Triangle Car", prices = {["default"] = 7.76}},
    ["rbxassetid://8979306571"] = {name = "Wizard Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1512770654"] = {name = "Glass Scooter", prices = {["default"] = 7.91}},
    ["rbxassetid://1306903971"] = {name = "Glass Skateboard", prices = {["default"] = 9.17}},
    ["rbxassetid://1256627375"] = {name = "Glass Snowboard", prices = {["default"] = 41.99}},
    ["rbxassetid://1064481531"] = {name = "GoKart", prices = {["default"] = 173.72}},
    ["rbxassetid://1509326491"] = {name = "Gold Scooter", prices = {["default"] = 10.5}},
    ["rbxassetid://1306902802"] = {name = "Gold Skateboard", prices = {["default"] = 10.12}},
    ["rbxassetid://1265129435"] = {name = "Gold Snowboard", prices = {["default"] = 621.38}},
    ["rbxassetid://12519249137"] = {name = "Bumper Car", prices = {["default"] = 2.1}},
    ["rbxassetid://12519249424"] = {name = "Circus Ball Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265134428"] = {name = "Green Neon Snowboard", prices = {["default"] = 131.25}},
    ["rbxassetid://7839195952"] = {name = "Halloween Black Ponycycle", prices = {["default"] = 15.64}},
    ["rbxassetid://11119263404"] = {name = "Headless Horseman's Biplane", prices = {["default"] = 4.73}},
    ["rbxassetid://10920073281"] = {name = "Throwing Knife Target", prices = {["default"] = 2.1}},
    ["rbxassetid://10920073157"] = {name = "Shadow Rider", prices = {["default"] = 14.42}},
    ["rbxassetid://11125166616"] = {name = "Unicorn Zombie Ponycycle", prices = {["default"] = 8.4}},
    ["rbxassetid://2848331544"] = {name = "Heart Hoverboard", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670919"] = {name = "Horse Cycle", prices = {["default"] = 157.5}},
    ["rbxassetid://3163531592"] = {name = "Traveling House", prices = {["default"] = 31.5}},
    ["rbxassetid://4382798606"] = {name = "Hoverboard", prices = {["default"] = 10.5}},
    ["rbxassetid://6475613264"] = {name = "Hovercar", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807001"] = {name = "Human Bubble", prices = {["default"] = 2.1}},
    ["rbxassetid://4588192578"] = {name = "Ice Cream Truck", prices = {["default"] = 16.95}},
    ["rbxassetid://4470749585"] = {name = "Ice Queen Sleigh", prices = {["default"] = 2.1}},
    ["rbxassetid://1509333762"] = {name = "Ice Scooter", prices = {["default"] = 8.87}},
    ["rbxassetid://1265129203"] = {name = "Ice Snowboard", prices = {["default"] = 846.86}},
    ["rbxassetid://6504033516"] = {name = "Imagination Box", prices = {["default"] = 2.1}},
    ["rbxassetid://10619155042"] = {name = "Street Racer", prices = {["default"] = 18.38}},
    ["rbxassetid://2749267159"] = {name = "Limo", prices = {["default"] = 2.1}},
    ["rbxassetid://8665606953"] = {name = "Dragon Train", prices = {["default"] = 97.44}},
    ["rbxassetid://11758583286"] = {name = "Crescent Moon Car", prices = {["default"] = 196.88}},
    ["rbxassetid://6276452323"] = {name = "Lunar Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://7165482478"] = {name = "Magical Girl Car", prices = {["default"] = 12.8}},
    ["rbxassetid://7368045552"] = {name = "Magical Princess Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1306902978"] = {name = "Melon Skateboard", prices = {["default"] = 23.57}},
    ["rbxassetid://1512742703"] = {name = "Mono-Moped", prices = {["default"] = 65.62}},
    ["rbxassetid://2758236960"] = {name = "Moped", prices = {["default"] = 21}},
    ["rbxassetid://2758237011"] = {name = "Motorcycle", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264226"] = {name = "Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://1306911569"] = {name = "Neon Black Skateboard", prices = {["default"] = 1139.75}},
    ["rbxassetid://1509338320"] = {name = "Neon Blue Scooter", prices = {["default"] = 42}},
    ["rbxassetid://1306907175"] = {name = "Neon Blue Skateboard", prices = {["default"] = 77.31}},
    ["rbxassetid://1509342200"] = {name = "Neon Green Scooter", prices = {["default"] = 31.5}},
    ["rbxassetid://1306907671"] = {name = "Neon Green Skateboard", prices = {["default"] = 32.47}},
    ["rbxassetid://1509338451"] = {name = "Neon Orange Scooter", prices = {["default"] = 28.75}},
    ["rbxassetid://1306907450"] = {name = "Neon Orange Skateboard", prices = {["default"] = 23.21}},
    ["rbxassetid://1509339156"] = {name = "Neon Pink Scooter", prices = {["default"] = 103.69}},
    ["rbxassetid://1306911771"] = {name = "Neon Pink Skateboard", prices = {["default"] = 235.02}},
    ["rbxassetid://1509341495"] = {name = "Neon Red Scooter", prices = {["default"] = 28.85}},
    ["rbxassetid://1306907886"] = {name = "Neon Red Skateboard", prices = {["default"] = 39.38}},
    ["rbxassetid://1256625563"] = {name = "Orange Neon Snowboard", prices = {["default"] = 35.97}},
    ["rbxassetid://1509340494"] = {name = "Neon White Scooter", prices = {["default"] = 52.5}},
    ["rbxassetid://1309919907"] = {name = "Neon White Skateboard", prices = {["default"] = 57.23}},
    ["rbxassetid://2860616613"] = {name = "Offroader", prices = {["default"] = 2.1}},
    ["rbxassetid://1265130049"] = {name = "Pink Neon Snowboard", prices = {["default"] = 5197.5}},
    ["rbxassetid://1509329807"] = {name = "Pink Scooter", prices = {["default"] = 6.34}},
    ["rbxassetid://1306898507"] = {name = "Pink Skateboard", prices = {["default"] = 7.87}},
    ["rbxassetid://4361545125"] = {name = "Pizza Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://7368040075"] = {name = "Plant Powered Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9837424665"] = {name = "Rainbow Trail Magic Carpet", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601262"] = {name = "Prince Carriage", prices = {["default"] = 5.81}},
    ["rbxassetid://2854601314"] = {name = "Princess Carriage", prices = {["default"] = 24.94}},
    ["rbxassetid://4115248893"] = {name = "Pumpkin Carriage", prices = {["default"] = 57.18}},
    ["rbxassetid://7475654312"] = {name = "Racing Monoplane", prices = {["default"] = 2.1}},
    ["rbxassetid://10967874847"] = {name = "Galleon", prices = {["default"] = 2.63}},
    ["rbxassetid://10967808228"] = {name = "Old Sail Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992442"] = {name = "RGB Monster Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992324"] = {name = "RGB UFO", prices = {["default"] = 2.1}},
    ["rbxassetid://5882026006"] = {name = "Ribcage Carriage", prices = {["default"] = 3.78}},
    ["rbxassetid://1265128894"] = {name = "Roblox Snowboard", prices = {["default"] = 590.61}},
    ["rbxassetid://4797807111"] = {name = "Rocket Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://7368052482"] = {name = "Rocket Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://1257419042"] = {name = "Rocket Sled", prices = {["default"] = 1108.32}},
    ["rbxassetid://4564588042"] = {name = "Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601162"] = {name = "Royal Carriage", prices = {["default"] = 11.82}},
    ["rbxassetid://13741294258"] = {name = "Giant Cheetah Mount", prices = {["default"] = 522.38}},
    ["rbxassetid://4470749525"] = {name = "Santa's Sleigh", prices = {["default"] = 6.57}},
    ["rbxassetid://4470749209"] = {name = "Sled", prices = {["default"] = 2.1}},
    ["rbxassetid://9342853829"] = {name = "Snow Plow", prices = {["default"] = 2.1}},
    ["rbxassetid://9343367876"] = {name = "Tundra Exploration Machine", prices = {["default"] = 2.1}},
    ["rbxassetid://1265142495"] = {name = "Snow Snowboard", prices = {["default"] = 317.75}},
    ["rbxassetid://7165482648"] = {name = "Speedboat", prices = {["default"] = 2.1}},
    ["rbxassetid://12719600101"] = {name = "Daisymobile", prices = {["default"] = 34.12}},
    ["rbxassetid://12792507038"] = {name = "Flower Truck", prices = {["default"] = 156.69}},
    ["rbxassetid://12996592162"] = {name = "Lavender Teapot Carriage", prices = {["default"] = 47.22}},
    ["rbxassetid://12917527253"] = {name = "Rabbit Helicopter", prices = {["default"] = 34.13}},
    ["rbxassetid://12996592079"] = {name = "Rose Petal Carriage", prices = {["default"] = 104.87}},
    ["rbxassetid://12996592010"] = {name = "Royal Crown Carriage", prices = {["default"] = 15.27}},
    ["rbxassetid://6504033423"] = {name = "Squirrel Car", prices = {["default"] = 6.12}},
    ["rbxassetid://6798176757"] = {name = "Standard Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://6797010981"] = {name = "Standard Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10224002323"] = {name = "Emperor's Chariot", prices = {["default"] = 10.49}},
    ["rbxassetid://10202931873"] = {name = "Orchid Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://10202932215"] = {name = "Hovercraft", prices = {["default"] = 2.1}},
    ["rbxassetid://10224209770"] = {name = "Planetary Core Car", prices = {["default"] = 2.1}},
    ["rbxassetid://10203332627"] = {name = "Medieval Wagon", prices = {["default"] = 2.1}},
    ["rbxassetid://13607580379"] = {name = "Beach Buggy", prices = {["default"] = 3.42}},
    ["rbxassetid://13683679951"] = {name = "Crabby Cruiser", prices = {["default"] = 18.38}},
    ["rbxassetid://3579315827"] = {name = "Surfboard", prices = {["default"] = 2.1}},
    ["rbxassetid://3186425945"] = {name = "SUV", prices = {["default"] = 2.1}},
    ["rbxassetid://1614139188"] = {name = "Multi-Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8727492188"] = {name = "Black Cab", prices = {["default"] = 3.6}},
    ["rbxassetid://8727477150"] = {name = "Yellow Taxi Cab", prices = {["default"] = 5.24}},
    ["rbxassetid://2783002443"] = {name = "Tiffany", prices = {["default"] = 13.13}},
    ["rbxassetid://3206264796"] = {name = "Tiny Convertible", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671636"] = {name = "Unicorn Cycle", prices = {["default"] = 144.38}},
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
    ["rbxassetid://1265135075"] = {name = "White Neon Snowboard", prices = {["default"] = 279.57}},
    ["rbxassetid://1509328859"] = {name = "White Scooter", prices = {["default"] = 5.25}},
    ["rbxassetid://1306898856"] = {name = "White Skateboard", prices = {["default"] = 7.86}},
    ["rbxassetid://1256624956"] = {name = "White Snowboard", prices = {["default"] = 7.76}},
    ["rbxassetid://7165482807"] = {name = "Wing Trunk Car", prices = {["default"] = 30.54}},
    ["rbxassetid://8080952782"] = {name = "Festive Deliveries Present Truck", prices = {["default"] = 11.66}},
    ["rbxassetid://8190703270"] = {name = "Festive Deliveries Sleigh", prices = {["default"] = 3.93}},
    ["rbxassetid://7975097837"] = {name = "Festive Ice Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://11697121962"] = {name = "Candy Snowmobile", prices = {["default"] = 3.63}},
    ["rbxassetid://11574949668"] = {name = "Giant Snowball", prices = {["default"] = 44.63}},
    ["rbxassetid://11764928443"] = {name = "Gingerbread Sleigh", prices = {["default"] = 28.76}},
    ["rbxassetid://11706055135"] = {name = "Husky Sled", prices = {["default"] = 16.77}},
    ["rbxassetid://11466900358"] = {name = "Icebreaker Ship", prices = {["default"] = 2.1}},
    ["rbxassetid://11768005537"] = {name = "Ice Plane", prices = {["default"] = 9.16}},
    ["rbxassetid://11706157454"] = {name = "Snowblower Toboggan", prices = {["default"] = 2.1}},
    ["rbxassetid://11582939967"] = {name = "Strawberry Shortcake Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://11582928541"] = {name = "Strawberry Shortcake Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807321"] = {name = "Witch's Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1509321524"] = {name = "Wood Scooter", prices = {["default"] = 10.5}},
    ["rbxassetid://1306899055"] = {name = "Wood Skateboard", prices = {["default"] = 5.16}},
    ["rbxassetid://4361544852"] = {name = "Airplane Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4797806115"] = {name = "Angelic Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671618"] = {name = "Anna Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4712355837"] = {name = "Astro Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4115251996"] = {name = "Axe Rattle", prices = {["default"] = 3.82}},
    ["rbxassetid://2657667102"] = {name = "Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779116"] = {name = "Balloons", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779170"] = {name = "Banana Plush", prices = {["default"] = 3.86}},
    ["rbxassetid://3009779233"] = {name = "Banana Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248143"] = {name = "Banjo", prices = {["default"] = 4.6}},
    ["rbxassetid://4470749845"] = {name = "Bauble Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468615"] = {name = "Briefcase Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907018"] = {name = "Bubblegum Machine Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046064"] = {name = "Bunny Plush", prices = {["default"] = 3.93}},
    ["rbxassetid://4470749083"] = {name = "Candle", prices = {["default"] = 2.1}},
    ["rbxassetid://6710107927"] = {name = "Candy Cannon", prices = {["default"] = 7336.88}},
    ["rbxassetid://3082046250"] = {name = "Carrot Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035756"] = {name = "Cat Plush", prices = {["default"] = 11.82}},
    ["rbxassetid://3009779289"] = {name = "Caticorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3082047003"] = {name = "Chick Plush", prices = {["default"] = 11.81}},
    ["rbxassetid://3082046215"] = {name = "Chocolate Bunny Balloon", prices = {["default"] = 2.63}},
    ["rbxassetid://1257271764"] = {name = "Christmas Cat Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://1257273388"] = {name = "Christmas Doge Rattle", prices = {["default"] = 14.43}},
    ["rbxassetid://4470749153"] = {name = "Cookie Dough Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://10979219546"] = {name = "Cotton Candy Stand", prices = {["default"] = 3.93}},
    ["rbxassetid://4115248463"] = {name = "Creepy Balloon", prices = {["default"] = 3.94}},
    ["rbxassetid://2408035767"] = {name = "Croc Plush", prices = {["default"] = 7.87}},
    ["rbxassetid://4115248599"] = {name = "Crossbow Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468734"] = {name = "Cymbal Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://4822522594"] = {name = "Dandelion Propeller", prices = {["default"] = 5.02}},
    ["rbxassetid://4797806584"] = {name = "Didgeridoo", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779323"] = {name = "Donut Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3454109877"] = {name = "Donut Throw Toy", prices = {["default"] = 118.13}},
    ["rbxassetid://3486907555"] = {name = "Dragon Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779349"] = {name = "Duck Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046102"] = {name = "Easter Bunny Plush", prices = {["default"] = 28.88}},
    ["rbxassetid://1555803323"] = {name = "Egg Rattle", prices = {["default"] = 3.41}},
    ["rbxassetid://2408051109"] = {name = "Elephant Plush", prices = {["default"] = 3.82}},
    ["rbxassetid://4470750254"] = {name = "Elf Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://2657668953"] = {name = "Elf Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://5882028408"] = {name = "Eyeball Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035763"] = {name = "Fancy Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052395"] = {name = "Fancy Umbrella", prices = {["default"] = 2.52}},
    ["rbxassetid://3009779377"] = {name = "Flower Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291815"] = {name = "Flying Broomstick", prices = {["default"] = 4333.74}},
    ["rbxassetid://3454109803"] = {name = "Football Throw Toy", prices = {["default"] = 61.51}},
    ["rbxassetid://7368042855"] = {name = "Galaxy Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749638"] = {name = "Gift Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://1310513344"] = {name = "Glider", prices = {["default"] = 38.06}},
    ["rbxassetid://6936627177"] = {name = "Golden Maned Unicorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3142180004"] = {name = "Grappling Hook", prices = {["default"] = 3.03}},
    ["rbxassetid://3486907282"] = {name = "Griffin Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://1419098937"] = {name = "Heart Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://1419099271"] = {name = "Heart Plushie", prices = {["default"] = 3.89}},
    ["rbxassetid://2848331436"] = {name = "Heart Rattle", prices = {["default"] = 104.87}},
    ["rbxassetid://2657670910"] = {name = "Horse Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://3818347838"] = {name = "Hotdog Stand", prices = {["default"] = 2.1}},
    ["rbxassetid://1555807694"] = {name = "Hugging Egg", prices = {["default"] = 77.35}},
    ["rbxassetid://4470749277"] = {name = "Ice Club Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779419"] = {name = "Ice Cream Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4361546643"] = {name = "Ice Cream Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749342"] = {name = "Ice Pick Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052390"] = {name = "Inflatable Sword", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051119"] = {name = "Jackhammer", prices = {["default"] = 2.99}},
    ["rbxassetid://3486908136"] = {name = "Kangaroo Pogo", prices = {["default"] = 2.63}},
    ["rbxassetid://4822522509"] = {name = "Lavender Bundle", prices = {["default"] = 2.1}},
    ["rbxassetid://3523677453"] = {name = "Lemonade Stand", prices = {["default"] = 2.24}},
    ["rbxassetid://6475613071"] = {name = "Lime Slice Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051107"] = {name = "Llama Plush", prices = {["default"] = 6.57}},
    ["rbxassetid://4661940658"] = {name = "Magic House Door", prices = {["default"] = 13.13}},
    ["rbxassetid://3009779472"] = {name = "Marsh Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779496"] = {name = "Marsh Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099190"] = {name = "Monkey Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099046"] = {name = "Monkey Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670913"] = {name = "Noob Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779607"] = {name = "Octopus Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749788"] = {name = "Ornament Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670921"] = {name = "Phoenix Plush", prices = {["default"] = 9.17}},
    ["rbxassetid://7368034465"] = {name = "Pink Cat Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544972"] = {name = "Plunger Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051114"] = {name = "Puppy Plush", prices = {["default"] = 3.94}},
    ["rbxassetid://3082046011"] = {name = "Rabbit Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055079"] = {name = "Rainbow Wand", prices = {["default"] = 1058.57}},
    ["rbxassetid://4470749750"] = {name = "Reindeer Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779583"] = {name = "Rocket Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749474"] = {name = "Santa Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750189"] = {name = "Santa Rattle", prices = {["default"] = 2.5}},
    ["rbxassetid://5061468835"] = {name = "Scroll Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://6475612857"] = {name = "Shuttle Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5882028350"] = {name = "Skull Drum", prices = {["default"] = 3.89}},
    ["rbxassetid://4470749413"] = {name = "Sleigh Bells Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://6059308940"] = {name = "Snowball Launcher", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671626"] = {name = "Snowman Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749691"] = {name = "Snowman Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750120"] = {name = "Sock Chew Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052387"] = {name = "Squid Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468930"] = {name = "Staff Ingredient", prices = {["default"] = 11.16}},
    ["rbxassetid://6768659222"] = {name = "Standard Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055085"] = {name = "Starpower Wand", prices = {["default"] = 3.94}},
    ["rbxassetid://3009779638"] = {name = "Telescope Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4710374217"] = {name = "Tennis Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4464390422"] = {name = "Turkey Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://3977264097"] = {name = "Unicorn Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://3570154347"] = {name = "Unicorn Plush", prices = {["default"] = 164.07}},
    ["rbxassetid://2408055086"] = {name = "Wooden Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4155284126"] = {name = "Zombie Buffalo Plush", prices = {["default"] = 19.11}},
    ["rbxassetid://4880426741"] = {name = "Adventurer's Hood", prices = {["default"] = 3.73}},
    ["rbxassetid://4880426585"] = {name = "Adventurer's Sword", prices = {["default"] = 11.82}},
    ["rbxassetid://5726048254"] = {name = "Amber Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973461"] = {name = "Angel Wings", prices = {["default"] = 1181.24}},
    ["rbxassetid://6380734633"] = {name = "Antenna", prices = {["default"] = 2.1}},
    ["rbxassetid://4849972567"] = {name = "Aviators", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973554"] = {name = "Bat Wings", prices = {["default"] = 11.68}},
    ["rbxassetid://6380843886"] = {name = "Bee Hive", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734557"] = {name = "Bee Wings", prices = {["default"] = 4.25}},
    ["rbxassetid://4849973352"] = {name = "Beret", prices = {["default"] = 2.1}},
    ["rbxassetid://5881347869"] = {name = "Bewitched Hat", prices = {["default"] = 3.65}},
    ["rbxassetid://5415514537"] = {name = "Black 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415514707"] = {name = "Black Boots", prices = {["default"] = 26.25}},
    ["rbxassetid://5415514845"] = {name = "Black Cozy Hood", prices = {["default"] = 2.63}},
    ["rbxassetid://5415515017"] = {name = "Black Designer Backpack", prices = {["default"] = 12.86}},
    ["rbxassetid://4849975075"] = {name = "Black Fedora", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515284"] = {name = "Black Hightops", prices = {["default"] = 10.4}},
    ["rbxassetid://5415515507"] = {name = "Black Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426690"] = {name = "Black Scarf", prices = {["default"] = 36.75}},
    ["rbxassetid://5415515653"] = {name = "Black Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5444594385"] = {name = "Blue Butterfly Wings", prices = {["default"] = 23.63}},
    ["rbxassetid://4849980085"] = {name = "Blue Cat Ear Headphones", prices = {["default"] = 15.75}},
    ["rbxassetid://5415515800"] = {name = "Blue Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048365"] = {name = "Bone Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426624"] = {name = "Briefcase", prices = {["default"] = 2.1}},
    ["rbxassetid://6706595341"] = {name = "Bunny Ear Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975457"] = {name = "Buttoned Ushanka", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978837"] = {name = "Buzz Off! Skateboard", prices = {["default"] = 5.24}},
    ["rbxassetid://5415516304"] = {name = "Cassette", prices = {["default"] = 3}},
    ["rbxassetid://4849975557"] = {name = "Chef Hat", prices = {["default"] = 23.62}},
    ["rbxassetid://6380734302"] = {name = "Cherry Earrings", prices = {["default"] = 7.55}},
    ["rbxassetid://6706591422"] = {name = "Chick Backpack", prices = {["default"] = 2.63}},
    ["rbxassetid://6706592723"] = {name = "Chick Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975633"] = {name = "Chicken Hat", prices = {["default"] = 16.68}},
    ["rbxassetid://4849972658"] = {name = "Clout Goggles", prices = {["default"] = 3.91}},
    ["rbxassetid://4849975702"] = {name = "Conductor Hat", prices = {["default"] = 12.71}},
    ["rbxassetid://4936545219"] = {name = "Cutlass", prices = {["default"] = 3.72}},
    ["rbxassetid://4849972740"] = {name = "Cyborg Shades", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037745"] = {name = "Daisy Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7601648534"] = {name = "Eco Blue Reusable Bottle Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542826699"] = {name = "Eco Blue Solar Panel Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810947"] = {name = "Eco Brown Branch Headphones", prices = {["default"] = 5.13}},
    ["rbxassetid://7542815049"] = {name = "Eco Brown Hiking Backpack", prices = {["default"] = 69.88}},
    ["rbxassetid://7542816175"] = {name = "Eco Green Leaf Afro", prices = {["default"] = 2.1}},
    ["rbxassetid://7542816369"] = {name = "Eco Green Leaf Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810810"] = {name = "Eco Orange Leaf Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542820583"] = {name = "Eco Orange Maple Cape", prices = {["default"] = 5.24}},
    ["rbxassetid://7542810709"] = {name = "Eco Orange Maple Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542817978"] = {name = "Eco Orange Maple Leaf Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://7542823324"] = {name = "Eco Orange Pumpkin Eyepatch", prices = {["default"] = 4.19}},
    ["rbxassetid://7542824283"] = {name = "Eco Orange Pumpkin Pie Wings", prices = {["default"] = 30.98}},
    ["rbxassetid://7542813412"] = {name = "Eco Red Cranberry Branch Wings", prices = {["default"] = 19.67}},
    ["rbxassetid://7542821672"] = {name = "Eco Red Mushroom Hood", prices = {["default"] = 4.6}},
    ["rbxassetid://6706593596"] = {name = "Egg Barrette", prices = {["default"] = 2.1}},
    ["rbxassetid://6706594347"] = {name = "Egg Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4850383048"] = {name = "Elf Hat", prices = {["default"] = 28.88}},
    ["rbxassetid://4849976006"] = {name = "Explorer Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495463"] = {name = "Eyepatch", prices = {["default"] = 2.63}},
    ["rbxassetid://6060998776"] = {name = "Festive Tree Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278462"] = {name = "Firey Aura", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979365"] = {name = "First Aid Bag", prices = {["default"] = 2.1}},
    ["rbxassetid://6437127230"] = {name = "Flower Collar", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734218"] = {name = "Flower Crown", prices = {["default"] = 2.63}},
    ["rbxassetid://5415517076"] = {name = "Flowery Hair Bow", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048455"] = {name = "Forgotten Flower", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734014"] = {name = "Froggy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://6060998635"] = {name = "Fur Boots", prices = {["default"] = 2.56}},
    ["rbxassetid://5415517473"] = {name = "Gold Chain", prices = {["default"] = 104.56}},
    ["rbxassetid://5415517604"] = {name = "Gold Circle Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://5415517745"] = {name = "Gold Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979471"] = {name = "Golden Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730894"] = {name = "Goth Shoes", prices = {["default"] = 110.25}},
    ["rbxassetid://4849976420"] = {name = "Green Lotus", prices = {["default"] = 8.97}},
    ["rbxassetid://7368039312"] = {name = "Growing Flower Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4489907389"] = {name = "Halo", prices = {["default"] = 1383.38}},
    ["rbxassetid://5444594659"] = {name = "Handheld", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976512"] = {name = "Head Chef", prices = {["default"] = 170.63}},
    ["rbxassetid://5067924536"] = {name = "Head Tie", prices = {["default"] = 3.72}},
    ["rbxassetid://6404037642"] = {name = "Headband", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979572"] = {name = "Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521592"] = {name = "Hoop Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991420"] = {name = "Ice Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991330"] = {name = "Ice Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991245"] = {name = "Ice Wings", prices = {["default"] = 2.61}},
    ["rbxassetid://4849973617"] = {name = "Jade Moth Wings", prices = {["default"] = 9.19}},
    ["rbxassetid://4849979214"] = {name = "Jeff's Nametag", prices = {["default"] = 77.44}},
    ["rbxassetid://5415517859"] = {name = "Jetpack", prices = {["default"] = 2.1}},
    ["rbxassetid://5067924626"] = {name = "Kitsune Mask", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973992"] = {name = "Lavender Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730364"] = {name = "Leaf Wings", prices = {["default"] = 3.91}},
    ["rbxassetid://6380730271"] = {name = "Leprechaun Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278902"] = {name = "Luggage", prices = {["default"] = 2.1}},
    ["rbxassetid://5067924890"] = {name = "Monkey King Crown", prices = {["default"] = 42.26}},
    ["rbxassetid://4849977086"] = {name = "Monocle", prices = {["default"] = 5.25}},
    ["rbxassetid://4849979887"] = {name = "Moon Tome", prices = {["default"] = 5.75}},
    ["rbxassetid://4849976759"] = {name = "Morion", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048545"] = {name = "Nautilus Shell Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976912"] = {name = "Ninja Headband", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037449"] = {name = "Orange Backpack", prices = {["default"] = 5.25}},
    ["rbxassetid://6380727237"] = {name = "Orange Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977244"] = {name = "Party Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://5415523249"] = {name = "Pearl Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727177"] = {name = "Picnic Basket", prices = {["default"] = 2.63}},
    ["rbxassetid://5415518324"] = {name = "Pink 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518474"] = {name = "Pink Boots", prices = {["default"] = 9.08}},
    ["rbxassetid://5444594884"] = {name = "Pink Butterfly Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979637"] = {name = "Pink Cat Ear Headphones", prices = {["default"] = 52.5}},
    ["rbxassetid://5415518613"] = {name = "Pink Designer Backpack", prices = {["default"] = 19.06}},
    ["rbxassetid://4849972826"] = {name = "Pink Heart Glasses", prices = {["default"] = 72.19}},
    ["rbxassetid://5457768184"] = {name = "Pink Hightops", prices = {["default"] = 2.35}},
    ["rbxassetid://5415518811"] = {name = "Pink Instant Camera", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977427"] = {name = "Pink Lotus", prices = {["default"] = 2.1}},
    ["rbxassetid://5415520296"] = {name = "Pink Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977514"] = {name = "Pirate Hat", prices = {["default"] = 6.36}},
    ["rbxassetid://5444711861"] = {name = "Platinum Tiara", prices = {["default"] = 15.74}},
    ["rbxassetid://4849977607"] = {name = "Propeller Hat", prices = {["default"] = 120.75}},
    ["rbxassetid://4849972928"] = {name = "Purple Heart Glasses", prices = {["default"] = 9.96}},
    ["rbxassetid://6380727007"] = {name = "Purple Masquerade Mask", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977695"] = {name = "Purple Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037362"] = {name = "Rain Boots", prices = {["default"] = 51.19}},
    ["rbxassetid://5415520831"] = {name = "Rain Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://7498079214"] = {name = "RB Battles Trophy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977830"] = {name = "Red Beanie", prices = {["default"] = 2.1}},
    ["rbxassetid://6380847814"] = {name = "Red Masquerade Mask", prices = {["default"] = 3.61}},
    ["rbxassetid://5415520972"] = {name = "Red Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521183"] = {name = "Red Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973276"] = {name = "Reindeer Antlers", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495361"] = {name = "Respectful Mustache", prices = {["default"] = 85.3}},
    ["rbxassetid://8151013513"] = {name = "RGB Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978102"] = {name = "Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495425"] = {name = "Ruff", prices = {["default"] = 17.07}},
    ["rbxassetid://4849978200"] = {name = "Sailor Cap", prices = {["default"] = 148.33}},
    ["rbxassetid://4850382817"] = {name = "Santa Hat", prices = {["default"] = 114.44}},
    ["rbxassetid://5881348094"] = {name = "Scythe", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278537"] = {name = "Shadow Aura", prices = {["default"] = 26.25}},
    ["rbxassetid://4849980009"] = {name = "Shadow Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973681"] = {name = "Shadow Wings", prices = {["default"] = 110.25}},
    ["rbxassetid://4849973100"] = {name = "Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521379"] = {name = "Silver Chain", prices = {["default"] = 2.63}},
    ["rbxassetid://4849974099"] = {name = "Skeleton Shell", prices = {["default"] = 2.1}},
    ["rbxassetid://4849974434"] = {name = "Spike Collar", prices = {["default"] = 19.69}},
    ["rbxassetid://6380723429"] = {name = "Strawberry Hat", prices = {["default"] = 52.45}},
    ["rbxassetid://4849975162"] = {name = "Sun Tome", prices = {["default"] = 2.63}},
    ["rbxassetid://4849976090"] = {name = "Sushi Skateboard", prices = {["default"] = 63.67}},
    ["rbxassetid://4849976985"] = {name = "Turtle Shell", prices = {["default"] = 4.6}},
    ["rbxassetid://4849978035"] = {name = "Watermelon Backpack", prices = {["default"] = 5.5}},
    ["rbxassetid://5415522533"] = {name = "White Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979019"] = {name = "Windup Key", prices = {["default"] = 6.36}},
    ["rbxassetid://4849977314"] = {name = "Witch Hat", prices = {["default"] = 3.36}},
    ["rbxassetid://4849978608"] = {name = "Wizard Hat", prices = {["default"] = 3.24}},
    ["rbxassetid://5415522859"] = {name = "Yellow Designer Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://5415522973"] = {name = "Yellow Instant Camera", prices = {["default"] = 2.61}},
    ["rbxassetid://5415523115"] = {name = "Yellow Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277758"] = {name = "Airplane Stroller", prices = {["default"] = 30.08}},
    ["rbxassetid://2657667120"] = {name = "Baby Basket Stroller", prices = {["default"] = 28.88}},
    ["rbxassetid://2761277454"] = {name = "Balloon Stroller", prices = {["default"] = 3.82}},
    ["rbxassetid://3009779202"] = {name = "Banana Stroller", prices = {["default"] = 3.94}},
    ["rbxassetid://3082046286"] = {name = "Bunny Stroller", prices = {["default"] = 28.88}},
    ["rbxassetid://3009779260"] = {name = "Cannon Stroller", prices = {["default"] = 4.6}},
    ["rbxassetid://3269748269"] = {name = "Car Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6475616233"] = {name = "Catapult Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248341"] = {name = "Cauldron Stroller", prices = {["default"] = 4.73}},
    ["rbxassetid://2408051111"] = {name = "Cradle Stroller", prices = {["default"] = 44.5}},
    ["rbxassetid://4361544460"] = {name = "Crate Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3486905775"] = {name = "Dog House Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1408016951"] = {name = "Double Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1406692267"] = {name = "Droplet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277656"] = {name = "Duck Stroller", prices = {["default"] = 28.88}},
    ["rbxassetid://3082046174"] = {name = "Easter Egg Stroller", prices = {["default"] = 73.5}},
    ["rbxassetid://2761277703"] = {name = "Egg Stroller", prices = {["default"] = 1815.43}},
    ["rbxassetid://4822522123"] = {name = "Flower Stroller", prices = {["default"] = 8.16}},
    ["rbxassetid://3009779395"] = {name = "French Fries Stroller", prices = {["default"] = 9.11}},
    ["rbxassetid://3082046130"] = {name = "Half Egg Stroller", prices = {["default"] = 47.23}},
    ["rbxassetid://3486906113"] = {name = "Hatched Egg Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2848462165"] = {name = "Heart Stroller", prices = {["default"] = 286.5}},
    ["rbxassetid://6475613319"] = {name = "High Heel Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6967530077"] = {name = "Hover Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670917"] = {name = "Ice Cream Stroller", prices = {["default"] = 43.32}},
    ["rbxassetid://3486906383"] = {name = "Kangaroo Stroller", prices = {["default"] = 6.55}},
    ["rbxassetid://7368046225"] = {name = "Lunar Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936630605"] = {name = "Magic Carpet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936629525"] = {name = "Magic Moon Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6309085791"] = {name = "Palanquin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936631399"] = {name = "Pelican Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670918"] = {name = "Pizza Stroller", prices = {["default"] = 8.93}},
    ["rbxassetid://3009779443"] = {name = "Popsicle Stroller", prices = {["default"] = 8.32}},
    ["rbxassetid://6936628317"] = {name = "Princess Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://5882036757"] = {name = "Pumpkin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052388"] = {name = "Quad Stroller", prices = {["default"] = 129.94}},
    ["rbxassetid://2408035750"] = {name = "Race Car Stroller", prices = {["default"] = 72.19}},
    ["rbxassetid://6710108407"] = {name = "Rainbow Stroller", prices = {["default"] = 39.37}},
    ["rbxassetid://4470748252"] = {name = "Reindeer Stroller", prices = {["default"] = 3.82}},
    ["rbxassetid://8526099597"] = {name = "RGB Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2981204560"] = {name = "Rocket Ship Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://13986982302"] = {name = "Shopping Cart Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936628967"] = {name = "Teacup Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2982964426"] = {name = "Throne Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671637"] = {name = "Trike Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544584"] = {name = "Triple Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277803"] = {name = "Unicorn Stroller", prices = {["default"] = 59.07}},
    ["rbxassetid://2466291803"] = {name = "Vampire Stroller", prices = {["default"] = 89.25}},
    ["rbxassetid://3066606234"] = {name = "Wheelbarrow Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://113061955717247"] = {name = "Admin Abuse Box", prices = {["default"] = 2.1}},
    ["rbxassetid://5888839551"] = {name = "Bat Box", prices = {["default"] = 59.07}},
    ["rbxassetid://4510471983"] = {name = "Golden Gift", prices = {["default"] = 1246.88}},
    ["rbxassetid://5057100696"] = {name = "Monkey Box", prices = {["default"] = 183.69}},
    ["rbxassetid://6240246974"] = {name = "Ox Box", prices = {["default"] = 10.48}},
    ["rbxassetid://5067925110"] = {name = "Premium Monkey Box", prices = {["default"] = 1489.4}},
    ["rbxassetid://4621220017"] = {name = "Rat Box", prices = {["default"] = 539.43}},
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