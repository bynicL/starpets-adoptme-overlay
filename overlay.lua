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
    ["rbxassetid://137637490639925"] = {name = "Royal Mistletroll", prices = {["default"] = 433.13, ["Fly"] = 627.27, ["Ride"] = 446.25, ["Fly|Ride"] = 498.74, ["Neon"] = 9187.5, ["Neon|Fly|Ride"] = 3509.84, ["Mega|Fly|Ride"] = 7784.79}},
    ["rbxassetid://140355753768438"] = {name = "Moonbeam Peacock", prices = {["default"] = 408.45, ["Fly"] = 544.79, ["Ride"] = 383.85, ["Fly|Ride"] = 458.47, ["Neon|Ride"] = 2047.5, ["Neon|Fly|Ride"] = 1982.84, ["Mega|Fly|Ride"] = 7076.78}},
    ["rbxassetid://18117855573"] = {name = "Balloon Unicorn", prices = {["default"] = 5660.91, ["Ride"] = 5731.23, ["Fly|Ride"] = 4331.24, ["Neon|Fly|Ride"] = 19313.55, ["Mega|Fly|Ride"] = 63673.97}},
    ["rbxassetid://75782719698946"] = {name = "Red Dutch Guinea Pig", prices = {["default"] = 101.07, ["Ride"] = 154.88, ["Fly|Ride"] = 301.88, ["Neon"] = 623.02, ["Neon|Ride"] = 665.47, ["Neon|Fly|Ride"] = 787.5, ["Mega|Fly|Ride"] = 3032.75}},
    ["rbxassetid://5067924142"] = {name = "Albino Monkey", prices = {["default"] = 472.5, ["Fly"] = 665.47, ["Ride"] = 451.5, ["Fly|Ride"] = 521.07, ["Neon|Ride"] = 1797.21, ["Neon|Fly|Ride"] = 1378.13, ["Mega|Fly|Ride"] = 6483.27}},
    ["rbxassetid://108312620331321"] = {name = "Villain Gibbon", prices = {["default"] = 6.48, ["Ride"] = 31.8, ["Fly|Ride"] = 82.69, ["Neon"] = 31.85, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 283.4, ["Mega"] = 210, ["Mega|Ride"] = 457.72, ["Mega|Fly|Ride"] = 465.94}},
    ["rbxassetid://17255958862"] = {name = "Alicorn", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 21.24, ["Fly|Ride"] = 55.13, ["Neon"] = 15.91, ["Neon|Fly"] = 52.5, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 84, ["Mega"] = 103.67, ["Mega|Ride"] = 163.3, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://90170598608675"] = {name = "Moonbeam Butterfly", prices = {["default"] = 76.9, ["Ride"] = 127.38, ["Neon"] = 396.95, ["Neon|Fly"] = 849.09, ["Neon|Ride"] = 603.75, ["Neon|Fly|Ride"] = 446.25, ["Mega"] = 1869.26, ["Mega|Ride"] = 1910.65, ["Mega|Fly|Ride"] = 1526.49}},
    ["rbxassetid://7126722445"] = {name = "Goldhorn", prices = {["default"] = 25.7, ["Fly"] = 106.32, ["Ride"] = 26.25, ["Fly|Ride"] = 82.8, ["Neon"] = 170.63, ["Neon|Ride"] = 145.16, ["Neon|Fly|Ride"] = 216.53, ["Mega"] = 2100, ["Mega|Ride"] = 2730, ["Mega|Fly|Ride"] = 636.89}},
    ["rbxassetid://13186021971"] = {name = "Cuddly Candle", prices = {["default"] = 15.74, ["Fly"] = 52.5, ["Ride"] = 33.79, ["Fly|Ride"] = 63.7, ["Neon"] = 130.48, ["Neon|Ride"] = 191.06, ["Neon|Fly|Ride"] = 182.05, ["Mega|Ride"] = 708.02, ["Mega|Fly|Ride"] = 665.55}},
    ["rbxassetid://14146196672"] = {name = "Gargoyle", prices = {["default"] = 26.14, ["Fly"] = 138.44, ["Ride"] = 34.13, ["Fly|Ride"] = 99.75, ["Neon"] = 222.02, ["Neon|Ride"] = 137.33, ["Neon|Fly|Ride"] = 184.69, ["Mega"] = 869.68, ["Mega|Ride"] = 870.41, ["Mega|Fly|Ride"] = 749.88}},
    ["rbxassetid://129762233626342"] = {name = "Royal Moon Egg", prices = {["default"] = 54.69}},
    ["rbxassetid://89693546199400"] = {name = "Cupid Dragon", prices = {["default"] = 376.69, ["Fly"] = 420.15, ["Ride"] = 355.53, ["Fly|Ride"] = 367.5, ["Neon|Ride"] = 1272.56, ["Neon|Fly|Ride"] = 1181.25, ["Mega|Fly|Ride"] = 4009.69}},
    ["rbxassetid://8665606875"] = {name = "Dancing Dragon", prices = {["default"] = 104.94, ["Fly"] = 105, ["Ride"] = 87.28, ["Fly|Ride"] = 131.24, ["Neon"] = 1415.84, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 471.19, ["Mega|Fly|Ride"] = 1914.93}},
    ["rbxassetid://110411427278536"] = {name = "Huntsman Robin", prices = {["default"] = 2.1, ["Ride"] = 78.75, ["Fly|Ride"] = 52.5, ["Neon"] = 14.43, ["Neon|Ride"] = 71.12, ["Mega"] = 91.7, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 236.73}},
    ["rbxassetid://10925517718"] = {name = "Lava Dragon", prices = {["default"] = 106.38, ["Fly"] = 131.25, ["Ride"] = 119.73, ["Fly|Ride"] = 127.31, ["Neon"] = 512.7, ["Neon|Ride"] = 524.31, ["Neon|Fly|Ride"] = 406.88, ["Mega|Fly|Ride"] = 1968.75}},
    ["rbxassetid://4797806482"] = {name = "Diamond Griffin", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 16.21, ["Fly|Ride"] = 39.38, ["Neon"] = 21.24, ["Neon|Ride"] = 53.08, ["Neon|Fly|Ride"] = 122.47, ["Mega"] = 180.46, ["Mega|Ride"] = 283.42, ["Mega|Fly|Ride"] = 228.86}},
    ["rbxassetid://122648024705835"] = {name = "Scarebear", prices = {["default"] = 24.68, ["Fly"] = 52.5, ["Ride"] = 41.85, ["Fly|Ride"] = 94.4, ["Neon"] = 118.13, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 216.53, ["Mega"] = 806.73, ["Mega|Ride"] = 540.23, ["Mega|Fly|Ride"] = 614.17}},
    ["rbxassetid://13104102169"] = {name = "Danger Egg", prices = {["default"] = 36.75}},
    ["rbxassetid://133163961974577"] = {name = "2D Doggy", prices = {["default"] = 61.67, ["Ride"] = 106.15, ["Fly|Ride"] = 248.07, ["Neon"] = 636.82, ["Neon|Ride"] = 420.31, ["Mega"] = 1982.84, ["Mega|Fly|Ride"] = 1770.23}},
    ["rbxassetid://126071806166898"] = {name = "Evil Chick", prices = {["default"] = 6.57, ["Fly"] = 393.75, ["Ride"] = 26.21, ["Fly|Ride"] = 132.97, ["Neon"] = 61.68, ["Neon|Ride"] = 99.79, ["Neon|Fly|Ride"] = 320.44, ["Mega"] = 1762.21, ["Mega|Ride"] = 283.42, ["Mega|Fly|Ride"] = 1698.36}},
    ["rbxassetid://5721843247"] = {name = "Dodo", prices = {["default"] = 31.92, ["Fly"] = 70.07, ["Ride"] = 32.82, ["Fly|Ride"] = 78.68, ["Neon"] = 386.34, ["Neon|Ride"] = 177.19, ["Neon|Fly|Ride"] = 223.13, ["Mega"] = 1647.69, ["Mega|Fly|Ride"] = 679.35}},
    ["rbxassetid://119640582603552"] = {name = "Violet Butterfly", prices = {["default"] = 43.29, ["Ride"] = 65.63, ["Fly|Ride"] = 196.88, ["Neon"] = 210, ["Neon|Ride"] = 283.4, ["Neon|Fly|Ride"] = 318.42, ["Mega"] = 1358.68, ["Mega|Ride"] = 4245.87, ["Mega|Fly|Ride"] = 1416.01}},
    ["rbxassetid://16088264958"] = {name = "Volcanic Rhino", prices = {["default"] = 26.59, ["Ride"] = 34.13, ["Fly|Ride"] = 99.79, ["Neon"] = 139.06, ["Neon|Ride"] = 184.69, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 708.02, ["Mega|Ride"] = 1422.75, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://75251818654427"] = {name = "Apple Owl", prices = {["default"] = 47.86, ["Ride"] = 63.7, ["Fly|Ride"] = 127.38, ["Neon"] = 305.66, ["Neon|Fly"] = 1132.46, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 467.57, ["Mega|Ride"] = 1187.78, ["Mega|Fly|Ride"] = 806.73}},
    ["rbxassetid://3181727433"] = {name = "Dragon", prices = {["default"] = 2.63, ["Fly"] = 20.86, ["Ride"] = 21.24, ["Fly|Ride"] = 43.32, ["Neon"] = 17.07, ["Neon|Fly"] = 53.82, ["Neon|Ride"] = 32.87, ["Neon|Fly|Ride"] = 84, ["Mega"] = 104.6, ["Mega|Fly"] = 206.07, ["Mega|Ride"] = 94.5, ["Mega|Fly|Ride"] = 183.58}},
    ["rbxassetid://121496682360324"] = {name = "Sugar Axolotl", prices = {["default"] = 241.46, ["Ride"] = 264.8, ["Fly|Ride"] = 262.5, ["Neon|Ride"] = 1415.84, ["Neon|Fly|Ride"] = 1400.98, ["Mega"] = 10473.47, ["Mega|Fly|Ride"] = 4670.45}},
    ["rbxassetid://11694854226"] = {name = "Shetland Pony Light Brown", prices = {["default"] = 42.56, ["Ride"] = 28.68, ["Fly|Ride"] = 121.02, ["Neon"] = 164.52, ["Neon|Ride"] = 184.69, ["Neon|Fly|Ride"] = 222.89, ["Mega|Fly|Ride"] = 662.38}},
    ["rbxassetid://4797806957"] = {name = "Golden Unicorn", prices = {["default"] = 5.8, ["Fly"] = 35, ["Ride"] = 18.36, ["Fly|Ride"] = 45.81, ["Neon"] = 59.46, ["Neon|Ride"] = 60.38, ["Neon|Fly|Ride"] = 108.35, ["Mega"] = 275.63, ["Mega|Ride"] = 915.44, ["Mega|Fly|Ride"] = 494.66}},
    ["rbxassetid://110822620060051"] = {name = "Frost Phoenix", prices = {["default"] = 64.31, ["Fly"] = 81.03, ["Ride"] = 72.19, ["Fly|Ride"] = 114.19, ["Neon"] = 250.69, ["Neon|Fly"] = 424.55, ["Neon|Ride"] = 288.75, ["Neon|Fly|Ride"] = 313.69, ["Mega"] = 1231.31, ["Mega|Ride"] = 1526.49, ["Mega|Fly|Ride"] = 1361.88}},
    ["rbxassetid://13894724323"] = {name = "Billy Goat", prices = {["default"] = 9.96, ["Ride"] = 27.55, ["Fly|Ride"] = 91.6, ["Neon"] = 72.11, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 170.24, ["Mega"] = 481.92, ["Mega|Ride"] = 424.6}},
    ["rbxassetid://123037843357105"] = {name = "Glormy Leo", prices = {["default"] = 142.54, ["Ride"] = 180.52, ["Fly|Ride"] = 244.99, ["Neon"] = 568.32, ["Neon|Ride"] = 727.13, ["Neon|Fly|Ride"] = 610.35, ["Mega"] = 6368.79, ["Mega|Ride"] = 2746.3, ["Mega|Fly|Ride"] = 2231.25}},
    ["rbxassetid://12479078933"] = {name = "Southeast Asia Egg", prices = {["default"] = 25.95}},
    ["rbxassetid://122739780018633"] = {name = "Quetzalcoatl", prices = {["default"] = 2.1, ["Fly"] = 27.49, ["Ride"] = 28.88, ["Fly|Ride"] = 46.68, ["Neon"] = 14.44, ["Neon|Fly"] = 27.57, ["Neon|Ride"] = 35.38, ["Neon|Fly|Ride"] = 153.35, ["Mega"] = 126.47, ["Mega|Fly"] = 224.1, ["Mega|Ride"] = 125.99, ["Mega|Fly|Ride"] = 252}},
    ["rbxassetid://70953296065239"] = {name = "Frostbite Bear", prices = {["default"] = 241.99, ["Ride"] = 301.88, ["Fly|Ride"] = 360.87, ["Neon"] = 2137.72, ["Neon|Ride"] = 2122.68, ["Neon|Fly|Ride"] = 1312.5, ["Mega"] = 12312.99, ["Mega|Ride"] = 51492.9, ["Mega|Fly|Ride"] = 6222.3}},
    ["rbxassetid://14978701948"] = {name = "Scarecrow Crow", prices = {["default"] = 7.61, ["Ride"] = 17.8, ["Fly|Ride"] = 76.71, ["Neon"] = 41.99, ["Neon|Ride"] = 91.56, ["Neon|Fly|Ride"] = 177.26, ["Mega"] = 708.02, ["Mega|Fly"] = 1068.78, ["Mega|Ride"] = 521.19, ["Mega|Fly|Ride"] = 523.69}},
    ["rbxassetid://11191341630"] = {name = "Jousting Horse", prices = {["default"] = 82.62, ["Ride"] = 105, ["Fly|Ride"] = 145.39, ["Neon"] = 716.42, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 503.15, ["Mega|Ride"] = 2122.94, ["Mega|Fly|Ride"] = 1936.49}},
    ["rbxassetid://76801905892592"] = {name = "Royal Aztec Egg", prices = {["default"] = 37.25}},
    ["rbxassetid://98801943598121"] = {name = "Priceless Shrimp", prices = {["default"] = 17.3, ["Ride"] = 61.83, ["Fly|Ride"] = 262.5, ["Neon"] = 106.55, ["Neon|Fly|Ride"] = 443.63, ["Mega"] = 611.06, ["Mega|Ride"] = 723.19, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://95214789806437"] = {name = "Aztec Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://18515755354"] = {name = "Cheetah", prices = {["default"] = 113.86, ["Ride"] = 184.69, ["Fly|Ride"] = 234.56, ["Neon"] = 561.75, ["Neon|Fly|Ride"] = 660.19, ["Mega"] = 2830.93, ["Mega|Fly|Ride"] = 2352}},
    ["rbxassetid://18117855114"] = {name = "Corn Doggo", prices = {["default"] = 100.35, ["Ride"] = 124.69, ["Fly|Ride"] = 260.93, ["Neon"] = 337.72, ["Neon|Ride"] = 407.95, ["Neon|Fly|Ride"] = 503.09, ["Mega"] = 1678.69, ["Mega|Ride"] = 1413.7, ["Mega|Fly|Ride"] = 1529.07}},
    ["rbxassetid://8972175010"] = {name = "Woodland Egg", prices = {["default"] = 40.68}},
    ["rbxassetid://3710823011"] = {name = "Golden Penguin", prices = {["default"] = 63, ["Fly"] = 112.51, ["Ride"] = 45.94, ["Fly|Ride"] = 84.76, ["Neon|Ride"] = 343.32, ["Neon|Fly|Ride"] = 283.4, ["Mega"] = 4245.87, ["Mega|Fly|Ride"] = 1296.53}},
    ["rbxassetid://136490701345923"] = {name = "Glormy Crab", prices = {["default"] = 4.99, ["Fly"] = 41.74, ["Ride"] = 28.69, ["Fly|Ride"] = 157.5, ["Neon"] = 37.86, ["Neon|Ride"] = 103.01, ["Neon|Fly|Ride"] = 225.02, ["Mega"] = 119.81, ["Mega|Fly"] = 374.2, ["Mega|Ride"] = 225.05, ["Mega|Fly|Ride"] = 714}},
    ["rbxassetid://14782580581"] = {name = "Vampire Dragon", prices = {["default"] = 253.16, ["Fly"] = 393.78, ["Ride"] = 288.73, ["Fly|Ride"] = 305.82, ["Neon|Ride"] = 3820.82, ["Neon|Fly|Ride"] = 940.36, ["Mega|Fly|Ride"] = 3936.19}},
    ["rbxassetid://88405494856204"] = {name = "Solaris", prices = {["default"] = 42.57, ["Fly"] = 68.71, ["Ride"] = 67.93, ["Fly|Ride"] = 117.83, ["Neon"] = 280.88, ["Neon|Fly"] = 428.02, ["Neon|Ride"] = 297.55, ["Neon|Fly|Ride"] = 339.65, ["Mega|Fly|Ride"] = 1179.94}},
    ["rbxassetid://84468510887759"] = {name = "Orchid Butterfly", prices = {["default"] = 2765.44, ["Ride"] = 3150, ["Fly|Ride"] = 2625, ["Neon"] = 15263.98, ["Neon|Fly|Ride"] = 11812.5}},
    ["rbxassetid://11109286837"] = {name = "Lava Wolf", prices = {["default"] = 29.91, ["Fly"] = 43.36, ["Ride"] = 38.06, ["Fly|Ride"] = 76.71, ["Neon|Ride"] = 199.14, ["Neon|Fly|Ride"] = 227.14, ["Mega"] = 1910.65, ["Mega|Ride"] = 1939.3, ["Mega|Fly|Ride"] = 1082.7}},
    ["rbxassetid://12403863809"] = {name = "Albino Gorilla", prices = {["default"] = 49.88, ["Fly"] = 107.62, ["Ride"] = 92.16, ["Fly|Ride"] = 167.55, ["Neon"] = 393.75, ["Neon|Ride"] = 298.52, ["Neon|Fly|Ride"] = 566.77, ["Mega"] = 6368.79, ["Mega|Ride"] = 1830.87, ["Mega|Fly|Ride"] = 2972.11}},
    ["rbxassetid://6060988121"] = {name = "Snow Owl", prices = {["default"] = 19.67, ["Fly"] = 36.74, ["Ride"] = 43.5, ["Fly|Ride"] = 94.68, ["Neon"] = 168.77, ["Neon|Fly"] = 220.78, ["Neon|Ride"] = 130.56, ["Neon|Fly|Ride"] = 137.82, ["Mega"] = 2598.75, ["Mega|Fly"] = 594.44, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 580.13}},
    ["rbxassetid://112630556645658"] = {name = "Moon Egg", prices = {["default"] = 7.87}},
    ["rbxassetid://10357473556"] = {name = "Golden Chow-Chow", prices = {["default"] = 53.45, ["Ride"] = 52.5, ["Fly|Ride"] = 105, ["Neon"] = 360.87, ["Neon|Ride"] = 325.84, ["Neon|Fly|Ride"] = 438.32, ["Mega"] = 849.18, ["Mega|Fly|Ride"] = 1033.89}},
    ["rbxassetid://5721843384"] = {name = "Fossil Egg", prices = {["default"] = 36.75}},
    ["rbxassetid://92775688228060"] = {name = "Papa Moose", prices = {["default"] = 208.95, ["Ride"] = 308.53, ["Fly|Ride"] = 341.24, ["Neon|Fly|Ride"] = 1132.46, ["Mega|Fly|Ride"] = 5775}},
    ["rbxassetid://12479991588"] = {name = "Frost Unicorn", prices = {["default"] = 393.75, ["Ride"] = 523.68, ["Fly|Ride"] = 514.49, ["Neon|Ride"] = 2405, ["Neon|Fly|Ride"] = 1535.63, ["Mega"] = 10614.63, ["Mega|Fly|Ride"] = 7929.14}},
    ["rbxassetid://9661880325"] = {name = "Zodiac Minion Egg", prices = {["default"] = 4.78}},
    ["rbxassetid://7126719832"] = {name = "Phoenix", prices = {["default"] = 19.69, ["Fly"] = 44.1, ["Ride"] = 39.34, ["Fly|Ride"] = 56.65, ["Neon"] = 164.07, ["Neon|Fly"] = 198.49, ["Neon|Ride"] = 142.94, ["Neon|Fly|Ride"] = 154.88, ["Mega|Ride"] = 853.13, ["Mega|Fly|Ride"] = 763.26}},
    ["rbxassetid://119386690822810"] = {name = "Royal Fairytale Egg", prices = {["default"] = 11.52}},
    ["rbxassetid://4440866299"] = {name = "Crow", prices = {["default"] = 6179.75, ["Fly"] = 6368.02, ["Ride"] = 5389.13, ["Fly|Ride"] = 4458.04, ["Neon|Fly|Ride"] = 10353, ["Mega|Fly|Ride"] = 40173.18}},
    ["rbxassetid://4797806531"] = {name = "Diamond Unicorn", prices = {["default"] = 7.87, ["Ride"] = 20.74, ["Fly|Ride"] = 41.56, ["Neon"] = 91.87, ["Neon|Ride"] = 111.57, ["Neon|Fly|Ride"] = 232.32, ["Mega"] = 572.15, ["Mega|Ride"] = 424.6, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://88817325500927"] = {name = "Kraken", prices = {["default"] = 11.82, ["Fly"] = 79.62, ["Ride"] = 27.57, ["Fly|Ride"] = 112.65, ["Neon"] = 142.23, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 305.54, ["Mega|Ride"] = 358.79, ["Mega|Fly|Ride"] = 525.45}},
    ["rbxassetid://9490243442"] = {name = "Diamond King Penguin", prices = {["default"] = 85.32, ["Fly"] = 131.25, ["Ride"] = 91.87, ["Fly|Ride"] = 154.96, ["Neon|Ride"] = 1132.46}},
    ["rbxassetid://107787284008278"] = {name = "Primal Kaijunior", prices = {["default"] = 7.85, ["Ride"] = 27.57, ["Fly|Ride"] = 62.01, ["Neon"] = 43.73, ["Neon|Ride"] = 83.13, ["Neon|Fly|Ride"] = 707.94, ["Mega"] = 1050, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 708.02}},
    ["rbxassetid://4506837037"] = {name = "Arctic Reindeer", prices = {["default"] = 1476.62, ["Fly"] = 1743, ["Ride"] = 1783.69, ["Fly|Ride"] = 1627.5, ["Neon|Fly|Ride"] = 3212.42, ["Mega|Fly|Ride"] = 10500}},
    ["rbxassetid://4184878149"] = {name = "Bat Dragon", prices = {["default"] = 35185.01, ["Fly"] = 56605.23, ["Ride"] = 24675, ["Fly|Ride"] = 22312.5, ["Neon|Fly|Ride"] = 61034.52, ["Mega"] = 210000, ["Mega|Fly|Ride"] = 198140.03}},
    ["rbxassetid://118641789458122"] = {name = "Gilded Snake", prices = {["default"] = 11.22, ["Fly"] = 750.38, ["Ride"] = 32.82, ["Fly|Ride"] = 283.4, ["Neon"] = 139.26, ["Neon|Ride"] = 121.02, ["Neon|Fly|Ride"] = 283.5, ["Mega"] = 1470, ["Mega|Ride"] = 741.99, ["Mega|Fly|Ride"] = 1006.28}},
    ["rbxassetid://71844856693163"] = {name = "Purrowl", prices = {["default"] = 2.1, ["Fly"] = 91.88, ["Ride"] = 24.9, ["Fly|Ride"] = 130.57, ["Neon"] = 11.82, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 41.99, ["Neon|Fly|Ride"] = 113.04, ["Mega"] = 102.38, ["Mega|Fly"] = 189, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 245.44}},
    ["rbxassetid://7195311687"] = {name = "Mythic Egg", prices = {["default"] = 18.38}},
    ["rbxassetid://102330087609546"] = {name = "Fire Mare", prices = {["default"] = 4.25, ["Ride"] = 30.19, ["Fly|Ride"] = 105, ["Neon"] = 34.12, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 463.32, ["Mega"] = 170.63, ["Mega|Ride"] = 239.91, ["Mega|Fly|Ride"] = 356.52}},
    ["rbxassetid://16659215347"] = {name = "Candyfloss Chick", prices = {["default"] = 744.99, ["Ride"] = 693, ["Fly|Ride"] = 708.75, ["Neon|Ride"] = 3357.63, ["Neon|Fly|Ride"] = 2840.54, ["Mega|Fly|Ride"] = 10893.75}},
    ["rbxassetid://9281950769"] = {name = "Sugar Glider", prices = {["default"] = 1517.82, ["Ride"] = 1047.38, ["Fly|Ride"] = 1284.39, ["Neon|Ride"] = 4119.8, ["Neon|Fly|Ride"] = 3412.5, ["Mega|Fly|Ride"] = 14306.25}},
    ["rbxassetid://15485137935"] = {name = "Fleur De Ice", prices = {["default"] = 10.5, ["Fly"] = 49.9, ["Ride"] = 28.19, ["Fly|Ride"] = 99.75, ["Neon"] = 85.32, ["Neon|Ride"] = 83.36, ["Neon|Fly|Ride"] = 153.35, ["Mega"] = 686.58, ["Mega|Ride"] = 462, ["Mega|Fly|Ride"] = 418.68}},
    ["rbxassetid://6498256269"] = {name = "Ocean Egg", prices = {["default"] = 21}},
    ["rbxassetid://8704877940"] = {name = "Lavender Dragon", prices = {["default"] = 53.93, ["Fly"] = 78.48, ["Ride"] = 71.12, ["Fly|Ride"] = 107.62, ["Neon|Ride"] = 283.4, ["Neon|Fly|Ride"] = 333.94, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://13685038182"] = {name = "Leviathan", prices = {["default"] = 50.93, ["Fly"] = 212.28, ["Ride"] = 72.16, ["Fly|Ride"] = 195.57, ["Neon"] = 450.19, ["Neon|Ride"] = 611.12, ["Neon|Fly|Ride"] = 721.88, ["Mega"] = 2139.1, ["Mega|Fly|Ride"] = 4950.67}},
    ["rbxassetid://4797806358"] = {name = "Diamond Dragon", prices = {["default"] = 2.63, ["Ride"] = 20.9, ["Fly|Ride"] = 42, ["Neon"] = 27.57, ["Neon|Ride"] = 70.35, ["Neon|Fly|Ride"] = 262.49, ["Mega"] = 198.45, ["Mega|Ride"] = 283.42, ["Mega|Fly|Ride"] = 325.89}},
    ["rbxassetid://5862774327"] = {name = "Cerberus", prices = {["default"] = 45.91, ["Fly"] = 71.06, ["Ride"] = 62.41, ["Fly|Ride"] = 105, ["Neon"] = 1132.46, ["Neon|Ride"] = 238.62, ["Neon|Fly|Ride"] = 270.38, ["Mega|Fly|Ride"] = 1093.57}},
    ["rbxassetid://74012786571707"] = {name = "Three Blind Mice", prices = {["default"] = 3.94, ["Fly"] = 71.12, ["Ride"] = 27.57, ["Neon"] = 25.69, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 147.11, ["Mega"] = 112.2, ["Mega|Fly"] = 708.02, ["Mega|Ride"] = 255.31, ["Mega|Fly|Ride"] = 405.5}},
    ["rbxassetid://15931348363"] = {name = "Criosphinx", prices = {["default"] = 10.5, ["Fly"] = 64.32, ["Ride"] = 26.18, ["Fly|Ride"] = 78.75, ["Neon"] = 84, ["Neon|Ride"] = 103.69, ["Neon|Fly|Ride"] = 163.46, ["Mega"] = 611.06, ["Mega|Fly|Ride"] = 530.74}},
    ["rbxassetid://118278167134251"] = {name = "Influencer Gibbon", prices = {["default"] = 17.36, ["Ride"] = 26.59, ["Fly|Ride"] = 212.28, ["Neon"] = 127.95, ["Neon|Ride"] = 338.75, ["Neon|Fly|Ride"] = 529.61, ["Mega"] = 849.18, ["Mega|Ride"] = 835.38, ["Mega|Fly|Ride"] = 1427.35}},
    ["rbxassetid://17059982206"] = {name = "Dimorphodon", prices = {["default"] = 15.91, ["Fly"] = 28.67, ["Ride"] = 19.69, ["Fly|Ride"] = 76.71, ["Neon"] = 97.67, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 168.77, ["Mega"] = 611.06, ["Mega|Ride"] = 397, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://119212313534429"] = {name = "Giant Panda", prices = {["default"] = 5530.94, ["Ride"] = 5517.75, ["Fly|Ride"] = 5099.05, ["Neon"] = 35429.63, ["Neon|Fly|Ride"] = 19687.5, ["Mega|Fly|Ride"] = 127375.52}},
    ["rbxassetid://6060998707"] = {name = "Frost Fury", prices = {["default"] = 190.32, ["Fly"] = 196.88, ["Ride"] = 199.5, ["Fly|Ride"] = 236.25, ["Neon"] = 525, ["Neon|Ride"] = 640.86, ["Neon|Fly|Ride"] = 534.87, ["Mega|Fly|Ride"] = 1982.84}},
    ["rbxassetid://88882779021298"] = {name = "Kitty Bat", prices = {["default"] = 11.82, ["Fly"] = 70.3, ["Ride"] = 40.36, ["Fly|Ride"] = 106.32, ["Neon"] = 47.5, ["Neon|Fly"] = 99.79, ["Neon|Ride"] = 55.2, ["Neon|Fly|Ride"] = 144.38, ["Mega"] = 251.98, ["Mega|Fly"] = 454.32, ["Mega|Ride"] = 236.25, ["Mega|Fly|Ride"] = 355.31}},
    ["rbxassetid://16441372760"] = {name = "Diamond Mahi Mahi", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Fly|Ride"] = 84.92, ["Neon"] = 21, ["Neon|Ride"] = 26.25, ["Mega"] = 137.82}},
    ["rbxassetid://3199974169"] = {name = "Royal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://84714602656867"] = {name = "Slimingo", prices = {["default"] = 16.21, ["Fly"] = 120.74, ["Ride"] = 45.94, ["Fly|Ride"] = 127.39, ["Neon"] = 67.53, ["Neon|Fly"] = 305.57, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 203.43, ["Mega"] = 308.44, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 406.87}},
    ["rbxassetid://3409443710"] = {name = "Giraffe", prices = {["default"] = 18571.88, ["Ride"] = 16981.37, ["Fly|Ride"] = 10395, ["Neon|Fly|Ride"] = 21000, ["Mega|Fly|Ride"] = 99070.55}},
    ["rbxassetid://121215031043780"] = {name = "Velocirooster", prices = {["default"] = 69.57, ["Ride"] = 65.62, ["Fly|Ride"] = 154.96, ["Neon"] = 468.06, ["Neon|Ride"] = 365.33, ["Neon|Fly|Ride"] = 553.26, ["Mega"] = 2265.17, ["Mega|Fly|Ride"] = 4104.69}},
    ["rbxassetid://5067925034"] = {name = "Ninja Monkey", prices = {["default"] = 32.81, ["Fly"] = 99.79, ["Ride"] = 45.94, ["Fly|Ride"] = 103.69, ["Neon"] = 283.4, ["Neon|Fly"] = 457.77, ["Neon|Ride"] = 370.8, ["Neon|Fly|Ride"] = 308.25, ["Mega|Fly|Ride"] = 1417.5}},
    ["rbxassetid://10618035564"] = {name = "Baku", prices = {["default"] = 12.78, ["Ride"] = 18.69, ["Fly|Ride"] = 62.95, ["Neon"] = 72.19, ["Neon|Ride"] = 62.34, ["Neon|Fly|Ride"] = 137.96, ["Mega"] = 2547.53, ["Mega|Ride"] = 339.68, ["Mega|Fly|Ride"] = 380.71}},
    ["rbxassetid://13665641282"] = {name = "Shark Puppy", prices = {["default"] = 357, ["Fly"] = 440.47, ["Ride"] = 393.75, ["Fly|Ride"] = 406.88, ["Neon"] = 1344.73, ["Neon|Ride"] = 1373.38, ["Neon|Fly|Ride"] = 1443.75, ["Mega|Ride"] = 4724.98, ["Mega|Fly|Ride"] = 4580.63}},
    ["rbxassetid://119447343321908"] = {name = "Tealwood Monster", prices = {["default"] = 3.93, ["Ride"] = 28.68, ["Neon"] = 21.17, ["Neon|Ride"] = 109.34, ["Mega"] = 118.13, ["Mega|Ride"] = 157.12, ["Mega|Fly|Ride"] = 713.87}},
    ["rbxassetid://85568505745239"] = {name = "Latte Kitsune", prices = {["default"] = 91.86, ["Fly"] = 96.59, ["Ride"] = 94.49, ["Fly|Ride"] = 180.88, ["Neon"] = 367.5, ["Neon|Ride"] = 354.53, ["Neon|Fly|Ride"] = 336.66, ["Mega"] = 2171.87, ["Mega|Fly|Ride"] = 1809.94}},
    ["rbxassetid://3181727727"] = {name = "Griffin", prices = {["default"] = 11.81, ["Fly"] = 14.41, ["Ride"] = 20.19, ["Fly|Ride"] = 38.06, ["Neon|Ride"] = 61.69, ["Neon|Fly|Ride"] = 77.44, ["Mega"] = 2547.53, ["Mega|Fly|Ride"] = 426.72}},
    ["rbxassetid://4822753215"] = {name = "Golden Egg", prices = {["default"] = 8.81}},
    ["rbxassetid://116463571924920"] = {name = "Prismatic Butterfly", prices = {["default"] = 68.09, ["Fly"] = 157.49, ["Ride"] = 82.69, ["Fly|Ride"] = 212.28, ["Neon"] = 236.25, ["Neon|Fly"] = 1698.15, ["Neon|Ride"] = 322.67, ["Neon|Fly|Ride"] = 406.5, ["Mega"] = 1884.1, ["Mega|Ride"] = 1373.55, ["Mega|Fly|Ride"] = 1406.1}},
    ["rbxassetid://8596153183"] = {name = "Chameleon", prices = {["default"] = 10.39, ["Ride"] = 34.12, ["Fly|Ride"] = 69.83, ["Neon"] = 95.07, ["Neon|Ride"] = 76.69, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 380.63, ["Mega|Ride"] = 493.43, ["Mega|Fly|Ride"] = 778.63}},
    ["rbxassetid://110774856122162"] = {name = "Gemstone Egg", prices = {["default"] = 14.42}},
    ["rbxassetid://14892649590"] = {name = "Dire Stag", prices = {["default"] = 17.07, ["Fly"] = 210, ["Ride"] = 45.94, ["Fly|Ride"] = 274.75, ["Neon"] = 126, ["Neon|Ride"] = 153.36, ["Neon|Fly|Ride"] = 849.09, ["Mega"] = 691.03, ["Mega|Ride"] = 711.19, ["Mega|Fly|Ride"] = 591.94}},
    ["rbxassetid://106744890070136"] = {name = "Oakee Wizard", prices = {["default"] = 2.63, ["Ride"] = 30.19, ["Neon"] = 14.27, ["Neon|Ride"] = 142.23, ["Neon|Fly|Ride"] = 321.57, ["Mega"] = 93.9, ["Mega|Ride"] = 145.35, ["Mega|Fly|Ride"] = 390.48}},
    ["rbxassetid://9938967576"] = {name = "Chocolate Chow-Chow", prices = {["default"] = 10.39, ["Ride"] = 26.25, ["Fly|Ride"] = 90.57, ["Neon"] = 142.23, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 159.23, ["Mega"] = 549.86, ["Mega|Ride"] = 611.06, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://9174893483"] = {name = "Mechapup", prices = {["default"] = 262.5, ["Fly"] = 424.55, ["Ride"] = 290.77, ["Fly|Ride"] = 210, ["Neon"] = 1552.74, ["Neon|Fly|Ride"] = 2023.98, ["Mega|Fly|Ride"] = 7846.34}},
    ["rbxassetid://15292843858"] = {name = "Mecha Meow", prices = {["default"] = 39.38, ["Ride"] = 53.08, ["Fly|Ride"] = 137.7, ["Neon"] = 211.22, ["Neon|Ride"] = 236.25, ["Mega"] = 686.58, ["Mega|Ride"] = 433.13, ["Mega|Fly|Ride"] = 559.41}},
    ["rbxassetid://15931200262"] = {name = "Cactus Friend", prices = {["default"] = 29.93, ["Ride"] = 45.94, ["Fly|Ride"] = 140.44, ["Neon"] = 212.28, ["Neon|Ride"] = 228.89, ["Neon|Fly|Ride"] = 282.19, ["Mega|Ride"] = 1068.78, ["Mega|Fly|Ride"] = 1171.88}},
    ["rbxassetid://127221459636244"] = {name = "Strawberry Shortcake Ducky", prices = {["default"] = 19.67, ["Fly"] = 84, ["Ride"] = 75.26, ["Fly|Ride"] = 116.62, ["Neon"] = 84.88, ["Neon|Fly"] = 240.94, ["Neon|Ride"] = 136.81, ["Neon|Fly|Ride"] = 214.01, ["Mega"] = 266.18, ["Mega|Ride"] = 399.12, ["Mega|Fly|Ride"] = 398.72}},
    ["rbxassetid://4470748644"] = {name = "Frost Dragon", prices = {["default"] = 11287.5, ["Fly"] = 10685.03, ["Ride"] = 10060.32, ["Fly|Ride"] = 7479.94, ["Neon|Fly|Ride"] = 14805, ["Mega|Fly|Ride"] = 41998.95}},
    ["rbxassetid://15365667976"] = {name = "Chocolate Chip Bat Dragon", prices = {["default"] = 1479.19, ["Fly"] = 1527.1, ["Ride"] = 1179.94, ["Fly|Ride"] = 1200.94, ["Neon"] = 7629.61, ["Neon|Ride"] = 4953.26, ["Neon|Fly|Ride"] = 3150, ["Mega|Fly|Ride"] = 12993.75}},
    ["rbxassetid://16898343164"] = {name = "Pirate Ghost Capuchin Monkey", prices = {["default"] = 355.73, ["Ride"] = 334.69, ["Fly|Ride"] = 393.75, ["Neon"] = 1417.49, ["Neon|Ride"] = 3156.43, ["Neon|Fly|Ride"] = 1288.05, ["Mega"] = 14437.5, ["Mega|Fly|Ride"] = 6086.43}},
    ["rbxassetid://6404812772"] = {name = "Golden Ladybug", prices = {["default"] = 11.71, ["Fly"] = 20.19, ["Ride"] = 19.13, ["Fly|Ride"] = 39.38, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 106.32, ["Mega|Ride"] = 572.15, ["Mega|Fly|Ride"] = 495.72}},
    ["rbxassetid://95029455226760"] = {name = "Easter Bunny", prices = {["default"] = 4.27, ["Fly"] = 78.75, ["Ride"] = 28.88, ["Neon"] = 25.49, ["Neon|Ride"] = 42, ["Mega"] = 112.88, ["Mega|Ride"] = 131.24, ["Mega|Fly|Ride"] = 282.36}},
    ["rbxassetid://5307473113"] = {name = "Kitsune", prices = {["default"] = 22.29, ["Fly"] = 32.82, ["Ride"] = 32.82, ["Fly|Ride"] = 72.19, ["Neon"] = 84.92, ["Neon|Ride"] = 127.38, ["Neon|Fly|Ride"] = 139.12, ["Mega|Ride"] = 625.94, ["Mega|Fly|Ride"] = 485.63}},
    ["rbxassetid://4797806780"] = {name = "Golden Dragon", prices = {["default"] = 2.1, ["Fly"] = 27.61, ["Ride"] = 19.13, ["Fly|Ride"] = 36.98, ["Neon"] = 20.35, ["Neon|Fly"] = 63.7, ["Neon|Ride"] = 55.2, ["Neon|Fly|Ride"] = 91.49, ["Mega"] = 231.16, ["Mega|Ride"] = 207, ["Mega|Fly|Ride"] = 266.21}},
    ["rbxassetid://135649428081307"] = {name = "Sakura Spirit", prices = {["default"] = 286.13, ["Fly"] = 288.75, ["Ride"] = 227.2, ["Fly|Ride"] = 282.19, ["Neon"] = 1082.59, ["Neon|Ride"] = 1144.39, ["Neon|Fly|Ride"] = 845.25, ["Mega|Fly|Ride"] = 4441.5}},
    ["rbxassetid://11109110190"] = {name = "White Amazon", prices = {["default"] = 19.69, ["Fly"] = 45.76, ["Ride"] = 27.57, ["Fly|Ride"] = 84.09, ["Neon"] = 127.38, ["Neon|Ride"] = 108.94, ["Neon|Fly|Ride"] = 236.25, ["Mega"] = 636.89, ["Mega|Ride"] = 636.89, ["Mega|Fly|Ride"] = 670.86}},
    ["rbxassetid://9475753542"] = {name = "Golden Albatross", prices = {["default"] = 7.86, ["Fly"] = 17, ["Ride"] = 20.14, ["Fly|Ride"] = 48.84, ["Neon"] = 71.12, ["Neon|Fly"] = 113.7, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 157.1, ["Mega"] = 1575, ["Mega|Ride"] = 495.72, ["Mega|Fly|Ride"] = 762.15}},
    ["rbxassetid://12778628831"] = {name = "Emperor Gorilla", prices = {["default"] = 401.58, ["Fly"] = 525, ["Ride"] = 412.12, ["Fly|Ride"] = 440.47, ["Mega|Ride"] = 6561.35, ["Mega|Fly|Ride"] = 7076.78}},
    ["rbxassetid://13672542902"] = {name = "Hot Doggo", prices = {["default"] = 1286.15, ["Ride"] = 1290.19, ["Fly|Ride"] = 1370.25, ["Neon"] = 6106.06, ["Neon|Fly|Ride"] = 3570, ["Mega|Fly|Ride"] = 14859.44}},
    ["rbxassetid://8070897995"] = {name = "Ice Golem", prices = {["default"] = 52.5, ["Fly"] = 79.32, ["Ride"] = 39.38, ["Fly|Ride"] = 84.92, ["Neon"] = 566.77, ["Neon|Ride"] = 361.65, ["Neon|Fly|Ride"] = 304.61, ["Mega|Fly|Ride"] = 987}},
    ["rbxassetid://128225904426926"] = {name = "Rose Dragon", prices = {["default"] = 131.25, ["Fly"] = 210.65, ["Ride"] = 177.19, ["Fly|Ride"] = 199.47, ["Neon"] = 500.07, ["Neon|Ride"] = 657.36, ["Neon|Fly|Ride"] = 634.06, ["Mega|Ride"] = 1575, ["Mega|Fly|Ride"] = 2873.4}},
    ["rbxassetid://13883274830"] = {name = "Pirate Hermit Crab", prices = {["default"] = 26.73, ["Ride"] = 35.44, ["Fly|Ride"] = 66.88, ["Neon"] = 396.1, ["Neon|Ride"] = 174.07, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 924, ["Mega|Ride"] = 848.12, ["Mega|Fly|Ride"] = 1024.15}},
    ["rbxassetid://95213400890066"] = {name = "Diamond Hummingbird", prices = {["default"] = 197.82, ["Ride"] = 583.75, ["Fly|Ride"] = 305.66, ["Neon"] = 491.42, ["Neon|Ride"] = 495.67, ["Neon|Fly|Ride"] = 1698.15, ["Mega|Fly|Ride"] = 3816.21}},
    ["rbxassetid://10453528102"] = {name = "Diamond Butterfly", prices = {["default"] = 1534.32, ["Ride"] = 1625.54, ["Fly|Ride"] = 1740.01, ["Neon|Fly|Ride"] = 5250, ["Mega|Fly|Ride"] = 48827.29}},
    ["rbxassetid://12778628650"] = {name = "Astronaut Gorilla", prices = {["default"] = 56.11, ["Ride"] = 63.82, ["Fly|Ride"] = 99.79, ["Neon"] = 212.28, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 487.16, ["Mega"] = 1698.36, ["Mega|Ride"] = 2314.01, ["Mega|Fly|Ride"] = 1101.82}},
    ["rbxassetid://4708551306"] = {name = "Kangaroo", prices = {["default"] = 620.81, ["Fly"] = 675.94, ["Ride"] = 630, ["Fly|Ride"] = 590.63, ["Neon|Fly|Ride"] = 1220.63, ["Mega|Fly|Ride"] = 2756.25}},
    ["rbxassetid://9542440966"] = {name = "Capricorn", prices = {["default"] = 30.17, ["Fly"] = 42.47, ["Ride"] = 28.72, ["Fly|Ride"] = 78.75, ["Neon"] = 143.29, ["Neon|Ride"] = 188.93, ["Neon|Fly|Ride"] = 202.13, ["Mega|Fly|Ride"] = 1526.49}},
    ["rbxassetid://9678195673"] = {name = "Ancient Dragon", prices = {["default"] = 2.1, ["Fly"] = 18.38, ["Ride"] = 18.38, ["Fly|Ride"] = 42.37, ["Neon"] = 18.15, ["Neon|Fly"] = 40.3, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 68.57, ["Mega"] = 111.57, ["Mega|Ride"] = 142.25, ["Mega|Fly|Ride"] = 214.47}},
    ["rbxassetid://132388343771587"] = {name = "Kelp Captain", prices = {["default"] = 32.78, ["Ride"] = 52.5, ["Fly|Ride"] = 89.17, ["Neon"] = 190.04, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 304.61, ["Mega"] = 1312.5}},
    ["rbxassetid://15148532648"] = {name = "Werewolf", prices = {["default"] = 323.32, ["Fly"] = 387.18, ["Ride"] = 335.08, ["Fly|Ride"] = 369.77, ["Neon|Ride"] = 1575, ["Neon|Fly|Ride"] = 1428, ["Mega|Fly|Ride"] = 6408.02}},
    ["rbxassetid://86323568215409"] = {name = "Tortoiseshell Guinea Pig", prices = {["default"] = 357, ["Ride"] = 396.95, ["Fly|Ride"] = 425.25, ["Neon|Fly|Ride"] = 2096.16, ["Mega|Fly|Ride"] = 9905.58}},
    ["rbxassetid://5973019152"] = {name = "Robo Dog", prices = {["default"] = 8.71, ["Fly"] = 20.16, ["Ride"] = 19.9, ["Fly|Ride"] = 35.44, ["Neon|Ride"] = 113.57, ["Neon|Fly|Ride"] = 105, ["Mega|Fly|Ride"] = 594.61}},
    ["rbxassetid://7734928470"] = {name = "Halloween Golden Mummy Cat", prices = {["default"] = 5.23, ["Fly"] = 37.16, ["Ride"] = 20.19, ["Fly|Ride"] = 57.33, ["Neon"] = 92.35, ["Neon|Ride"] = 76.13, ["Neon|Fly|Ride"] = 78.56, ["Mega"] = 708.02, ["Mega|Ride"] = 3304.88, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://137429532189183"] = {name = "Fire Stallion", prices = {["default"] = 2.63, ["Ride"] = 23.12, ["Fly|Ride"] = 39.37, ["Neon"] = 12.84, ["Neon|Fly"] = 305.57, ["Neon|Ride"] = 49.88, ["Neon|Fly|Ride"] = 124.69, ["Mega"] = 108.68, ["Mega|Ride"] = 133.91, ["Mega|Fly|Ride"] = 317.39}},
    ["rbxassetid://7215324578"] = {name = "Axolotl", prices = {["default"] = 37.12, ["Fly"] = 46.26, ["Ride"] = 39.32, ["Fly|Ride"] = 58.86, ["Neon"] = 131.25, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 190.02, ["Mega|Fly|Ride"] = 757.32}},
    ["rbxassetid://111805565268081"] = {name = "Black Widow", prices = {["default"] = 31.16, ["Ride"] = 107.62, ["Fly|Ride"] = 127.1, ["Neon"] = 278.24, ["Neon|Ride"] = 406.88, ["Neon|Fly|Ride"] = 695.63, ["Mega"] = 1416.01, ["Mega|Ride"] = 1443.75, ["Mega|Fly|Ride"] = 1373.15}},
    ["rbxassetid://103653773461193"] = {name = "Sunglider", prices = {["default"] = 15.75, ["Fly"] = 39.38, ["Ride"] = 27.61, ["Fly|Ride"] = 65.14, ["Neon"] = 96.59, ["Neon|Fly"] = 92.93, ["Neon|Ride"] = 63.7, ["Neon|Fly|Ride"] = 137.55, ["Mega|Ride"] = 365.15, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://6498256069"] = {name = "Shark", prices = {["default"] = 13.13, ["Fly"] = 42.49, ["Ride"] = 32.82, ["Fly|Ride"] = 72.85, ["Neon"] = 254.06, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 196.86, ["Mega"] = 2100, ["Mega|Fly|Ride"] = 750.01}},
    ["rbxassetid://8663440945"] = {name = "Lunar Gold Tiger", prices = {["default"] = 2.63, ["Fly"] = 47.25, ["Ride"] = 15.75, ["Fly|Ride"] = 45.62, ["Neon"] = 19.69, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 77.02, ["Mega"] = 1698.36, ["Mega|Ride"] = 227.16, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://94185217299816"] = {name = "Dracula Parrot", prices = {["default"] = 3.56, ["Fly"] = 40.69, ["Ride"] = 22.92, ["Fly|Ride"] = 107.62, ["Neon"] = 18.52, ["Neon|Fly"] = 153.36, ["Neon|Ride"] = 36.1, ["Neon|Fly|Ride"] = 143.07, ["Mega"] = 132.69, ["Mega|Fly"] = 1132.6, ["Mega|Ride"] = 170.14, ["Mega|Fly|Ride"] = 300.57}},
    ["rbxassetid://4621220431"] = {name = "Golden Rat", prices = {["default"] = 34.29, ["Fly"] = 122.5, ["Ride"] = 48.57, ["Fly|Ride"] = 64.31, ["Neon"] = 222.89, ["Neon|Ride"] = 178.23, ["Neon|Fly|Ride"] = 216.57, ["Mega|Fly|Ride"] = 933.05}},
    ["rbxassetid://11506045996"] = {name = "Strawberry Shortcake Bat Dragon", prices = {["default"] = 1312.5, ["Fly"] = 1443.75, ["Ride"] = 1182.06, ["Fly|Ride"] = 1246.88, ["Neon|Fly|Ride"] = 3302.97, ["Mega|Fly|Ride"] = 11442.87}},
    ["rbxassetid://11758583912"] = {name = "Winged Tiger", prices = {["default"] = 397.82, ["Fly"] = 509.45, ["Ride"] = 378.94, ["Fly|Ride"] = 291.38, ["Neon|Ride"] = 2122.68, ["Neon|Fly|Ride"] = 1680, ["Mega|Fly|Ride"] = 7875}},
    ["rbxassetid://101160794933271"] = {name = "Matcha Cat", prices = {["default"] = 157.5, ["Fly"] = 261.11, ["Ride"] = 196.88, ["Fly|Ride"] = 319.6, ["Neon"] = 1066.09, ["Neon|Ride"] = 984.38, ["Neon|Fly|Ride"] = 1199.33, ["Mega|Fly|Ride"] = 4953.86}},
    ["rbxassetid://13892790514"] = {name = "Urban Egg", prices = {["default"] = 36.75}},
    ["rbxassetid://13104109574"] = {name = "Spinosaurus", prices = {["default"] = 28.73, ["Fly"] = 65.63, ["Ride"] = 51.44, ["Fly|Ride"] = 111.57, ["Neon"] = 271.43, ["Neon|Ride"] = 215.2, ["Neon|Fly|Ride"] = 418.98, ["Mega"] = 1098.54, ["Mega|Fly|Ride"] = 1231.12}},
    ["rbxassetid://4115248712"] = {name = "Shadow Dragon", prices = {["default"] = 31909.16, ["Fly"] = 32812.5, ["Ride"] = 34781.25, ["Fly|Ride"] = 17634.99, ["Neon|Fly|Ride"] = 35043.75, ["Mega|Fly|Ride"] = 99750}},
    ["rbxassetid://71457697470071"] = {name = "Arctic Dusk Dragon", prices = {["default"] = 131.25, ["Fly"] = 212.28, ["Ride"] = 144.38, ["Fly|Ride"] = 236.25, ["Neon"] = 525, ["Neon|Fly"] = 1078.03, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 462, ["Mega"] = 2406.35, ["Mega|Ride"] = 6408.02, ["Mega|Fly|Ride"] = 1706.25}},
    ["rbxassetid://8566683457"] = {name = "Giant Gold Scarab", prices = {["default"] = 186.38, ["Fly|Ride"] = 213.03, ["Neon|Fly|Ride"] = 1678.82, ["Mega|Fly|Ride"] = 4577.15}},
    ["rbxassetid://16116063171"] = {name = "Rainbow Dragon", prices = {["default"] = 111.56, ["Fly"] = 424.55, ["Ride"] = 120.41, ["Fly|Ride"] = 199.87, ["Neon"] = 566.77, ["Neon|Ride"] = 1061.36, ["Neon|Fly|Ride"] = 848.03, ["Mega"] = 14153.55, ["Mega|Fly|Ride"] = 5307.32}},
    ["rbxassetid://9938967130"] = {name = "Black Chow-Chow", prices = {["default"] = 12.47, ["Fly"] = 94.5, ["Ride"] = 33.97, ["Fly|Ride"] = 71.12, ["Neon"] = 93.41, ["Neon|Ride"] = 91.56, ["Neon|Fly|Ride"] = 190.32, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://116467943923352"] = {name = "Haetae", prices = {["default"] = 3937.39, ["Ride"] = 3366.57, ["Fly|Ride"] = 3542.44, ["Neon"] = 15263.98, ["Neon|Fly|Ride"] = 14151.85, ["Mega|Fly|Ride"] = 55620.65}},
    ["rbxassetid://6531232495"] = {name = "Peacock", prices = {["default"] = 31.5, ["Fly"] = 27.61, ["Ride"] = 27.61, ["Fly|Ride"] = 45.02, ["Neon"] = 142.23, ["Neon|Ride"] = 263.23, ["Neon|Fly|Ride"] = 169.83, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://12557346746"] = {name = "Naga Dragon", prices = {["default"] = 31.12, ["Fly"] = 74.49, ["Ride"] = 36.27, ["Fly|Ride"] = 65.63, ["Neon"] = 142.23, ["Neon|Ride"] = 206, ["Neon|Fly|Ride"] = 318.42, ["Mega|Ride"] = 1272.71, ["Mega|Fly|Ride"] = 1252.54}},
    ["rbxassetid://127697654557674"] = {name = "Candicorn", prices = {["default"] = 477.75, ["Ride"] = 525, ["Fly|Ride"] = 615.06, ["Neon"] = 1511.64, ["Neon|Ride"] = 1543.19, ["Neon|Fly|Ride"] = 1254.75, ["Mega|Fly|Ride"] = 4286.63}},
    ["rbxassetid://4281674580"] = {name = "King Bee", prices = {["default"] = 10.18, ["Fly"] = 23.4, ["Ride"] = 20.72, ["Fly|Ride"] = 44.44, ["Neon"] = 84.92, ["Neon|Ride"] = 65.62, ["Neon|Fly|Ride"] = 102.36, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://17822543288"] = {name = "Blue Betta Fish", prices = {["default"] = 12.36, ["Ride"] = 49.9, ["Fly|Ride"] = 91.88, ["Neon"] = 72.11, ["Neon|Ride"] = 84.92, ["Neon|Fly|Ride"] = 160.23, ["Mega"] = 708.02}},
    ["rbxassetid://102300026415493"] = {name = "Moose Calf", prices = {["default"] = 81.95, ["Fly"] = 113.57, ["Ride"] = 99.75, ["Fly|Ride"] = 107.62, ["Neon"] = 566.77, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 462.46, ["Mega|Fly|Ride"] = 2543.28}},
    ["rbxassetid://78419574214060"] = {name = "Christmas Spirit", prices = {["default"] = 10.5, ["Fly"] = 52.5, ["Ride"] = 45.81, ["Fly|Ride"] = 108.67, ["Neon"] = 57.33, ["Neon|Fly"] = 92.28, ["Neon|Ride"] = 87.76, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 196.88, ["Mega|Fly"] = 566.84, ["Mega|Ride"] = 185.77, ["Mega|Fly|Ride"] = 332.07}},
    ["rbxassetid://130642623661179"] = {name = "Cryptid", prices = {["default"] = 3671.07, ["Ride"] = 2811.38, ["Fly|Ride"] = 2815.32, ["Neon"] = 12207.15, ["Neon|Ride"] = 16785.82, ["Neon|Fly|Ride"] = 6693.75, ["Mega"] = 63687.77, ["Mega|Fly|Ride"] = 33401.05}},
    ["rbxassetid://101130894252942"] = {name = "Peach Owl", prices = {["default"] = 27.4, ["Fly"] = 85.31, ["Ride"] = 77.3, ["Fly|Ride"] = 220.07, ["Neon"] = 190.32, ["Neon|Ride"] = 176.19, ["Neon|Fly|Ride"] = 539.44, ["Mega|Ride"] = 954.28, ["Mega|Fly|Ride"] = 945.78}},
    ["rbxassetid://4440866649"] = {name = "Owl", prices = {["default"] = 7516.74, ["Ride"] = 7571.58, ["Fly|Ride"] = 5785.5, ["Neon|Fly|Ride"] = 15225, ["Mega|Fly|Ride"] = 56469.82}},
    ["rbxassetid://6836687169"] = {name = "Golden Griffin", prices = {["default"] = 2.1, ["Fly"] = 20.19, ["Ride"] = 14.44, ["Fly|Ride"] = 36.49, ["Neon"] = 17.07, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 28.86, ["Neon|Fly|Ride"] = 76.06, ["Mega"] = 142.25, ["Mega|Fly|Ride"] = 424.6}},
    ["rbxassetid://76198828333546"] = {name = "Hippogriff", prices = {["default"] = 13.17, ["Fly"] = 23.63, ["Ride"] = 27.2, ["Fly|Ride"] = 39.38, ["Neon"] = 114.63, ["Neon|Fly"] = 419.24, ["Neon|Ride"] = 142.23, ["Neon|Fly|Ride"] = 157.5, ["Mega|Ride"] = 1230.49, ["Mega|Fly|Ride"] = 624.75}},
    ["rbxassetid://112567270488274"] = {name = "Crystal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://10695038557"] = {name = "Maneki-Neko", prices = {["default"] = 10.65, ["Ride"] = 34.1, ["Fly|Ride"] = 88.24, ["Neon"] = 86.51, ["Neon|Ride"] = 71.12, ["Neon|Fly|Ride"] = 177.29, ["Mega"] = 627.34, ["Mega|Ride"] = 610.32, ["Mega|Fly|Ride"] = 665.55}},
    ["rbxassetid://16911441596"] = {name = "Royal Capuchin Monkey", prices = {["default"] = 42.56, ["Fly"] = 112.27, ["Ride"] = 59.07, ["Fly|Ride"] = 99.79, ["Neon"] = 142.23, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 735, ["Mega|Ride"] = 1698.36, ["Mega|Fly|Ride"] = 721.88}},
    ["rbxassetid://6963387165"] = {name = "Cobra", prices = {["default"] = 15.75, ["Fly"] = 15.93, ["Ride"] = 18.38, ["Fly|Ride"] = 38.63, ["Neon|Ride"] = 71.12, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 2547.53, ["Mega|Ride"] = 533.93, ["Mega|Fly|Ride"] = 636.89}},
    ["rbxassetid://3409444171"] = {name = "Safari Egg", prices = {["default"] = 7350}},
    ["rbxassetid://3743740864"] = {name = "Jungle Egg", prices = {["default"] = 3185.14}},
    ["rbxassetid://10321884333"] = {name = "Japan Egg", prices = {["default"] = 11.82}},
    ["rbxassetid://11109117895"] = {name = "Diamond Amazon", prices = {["default"] = 181.92, ["Fly"] = 424.55, ["Ride"] = 196.88, ["Fly|Ride"] = 656.25, ["Neon|Fly|Ride"] = 1628.3}},
    ["rbxassetid://102144672439627"] = {name = "Berry Cool Cube", prices = {["default"] = 18.12, ["Fly"] = 131.62, ["Ride"] = 35.44, ["Fly|Ride"] = 305.66, ["Neon"] = 105, ["Neon|Ride"] = 57.41, ["Neon|Fly|Ride"] = 142.25, ["Mega"] = 630, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 629.37}},
    ["rbxassetid://17183502626"] = {name = "Garden Egg", prices = {["default"] = 10.49}},
    ["rbxassetid://16722909609"] = {name = "Striped Eggy", prices = {["default"] = 11.6, ["Ride"] = 26.25, ["Neon"] = 84.92, ["Neon|Ride"] = 249.38, ["Mega"] = 1050, ["Mega|Fly"] = 835.38, ["Mega|Fly|Ride"] = 849.18}},
    ["rbxassetid://4440866155"] = {name = "Farm Egg", prices = {["default"] = 2231.25}},
    ["rbxassetid://88361277330582"] = {name = "Naughty Mistletroll", prices = {["default"] = 73.5, ["Ride"] = 118.13, ["Fly|Ride"] = 283.4, ["Neon"] = 396.95, ["Neon|Ride"] = 363, ["Neon|Fly|Ride"] = 840, ["Mega|Fly|Ride"] = 1206.1}},
    ["rbxassetid://12778919221"] = {name = "Yule Log Dog", prices = {["default"] = 59.38, ["Ride"] = 63.98, ["Fly|Ride"] = 85.32, ["Neon"] = 276.19, ["Neon|Ride"] = 212.28, ["Neon|Fly|Ride"] = 611.12, ["Mega|Fly|Ride"] = 917.7}},
    ["rbxassetid://13104112588"] = {name = "Owlbear", prices = {["default"] = 131.14, ["Fly"] = 283.4, ["Ride"] = 152.03, ["Fly|Ride"] = 181.32, ["Neon"] = 1270.67, ["Neon|Ride"] = 732.59, ["Neon|Fly|Ride"] = 740.53, ["Mega|Fly|Ride"] = 2756.25}},
    ["rbxassetid://11192035130"] = {name = "Undead Jousting Horse", prices = {["default"] = 866.88, ["Fly"] = 2547.22, ["Ride"] = 846.57, ["Fly|Ride"] = 842.42, ["Neon|Fly|Ride"] = 3281.25, ["Mega|Fly|Ride"] = 20522.33}},
    ["rbxassetid://106575933009346"] = {name = "Fairytale Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://96044273915258"] = {name = "Endangered Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://129993159377616"] = {name = "Peahen", prices = {["default"] = 12.68, ["Ride"] = 37.16, ["Fly|Ride"] = 84.92, ["Neon"] = 99.17, ["Neon|Ride"] = 110.75, ["Neon|Fly|Ride"] = 283.74, ["Mega"] = 891.64, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 636.89}},
    ["rbxassetid://12732812236"] = {name = "Tio De Nadal", prices = {["default"] = 326.55, ["Fly"] = 2100, ["Ride"] = 283.12, ["Fly|Ride"] = 360.87, ["Neon"] = 2016.55, ["Neon|Ride"] = 2122.68, ["Neon|Fly|Ride"] = 2519.93, ["Mega"] = 9199.71, ["Mega|Fly|Ride"] = 9763.35}},
    ["rbxassetid://13936755787"] = {name = "Wrapped Doll", prices = {["default"] = 39.38}},
    ["rbxassetid://136441478335419"] = {name = "Emberlight", prices = {["default"] = 12.48, ["Ride"] = 36.75, ["Fly|Ride"] = 121.8, ["Neon"] = 60.9, ["Neon|Ride"] = 112.77, ["Neon|Fly|Ride"] = 208.29, ["Mega"] = 327.8, ["Mega|Ride"] = 376.84, ["Mega|Fly|Ride"] = 415.91}},
    ["rbxassetid://17120184484"] = {name = "Rosy Maple Moth", prices = {["default"] = 6.57, ["Fly"] = 343.44, ["Ride"] = 26.25, ["Fly|Ride"] = 65.62, ["Neon"] = 45.65, ["Neon|Ride"] = 69.57, ["Neon|Fly|Ride"] = 111.57, ["Mega"] = 269.07, ["Mega|Fly|Ride"] = 318.94}},
    ["rbxassetid://15932251755"] = {name = "Royal Desert Egg", prices = {["default"] = 61.69}},
    ["rbxassetid://8143039289"] = {name = "Golden Walrus", prices = {["default"] = 17.05, ["Ride"] = 31.85, ["Fly|Ride"] = 45.94, ["Neon"] = 153.36, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 212.28, ["Mega"] = 801.42, ["Mega|Ride"] = 1203.71, ["Mega|Fly|Ride"] = 755.24}},
    ["rbxassetid://12187391973"] = {name = "Firefly", prices = {["default"] = 27.57, ["Fly"] = 32.82, ["Ride"] = 35.44, ["Fly|Ride"] = 53.82, ["Neon"] = 120.49, ["Neon|Fly"] = 140.12, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 195.57, ["Mega|Ride"] = 806.73, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://3743647944"] = {name = "Parrot", prices = {["default"] = 6578.77, ["Fly"] = 6226.87, ["Ride"] = 5511.19, ["Fly|Ride"] = 4803.75, ["Neon|Ride"] = 14151.85, ["Neon|Fly|Ride"] = 9317.44, ["Mega|Fly|Ride"] = 32652.22}},
    ["rbxassetid://128454622445076"] = {name = "Dimension Drifter", prices = {["default"] = 7.8, ["Fly"] = 153.41, ["Ride"] = 31.5, ["Fly|Ride"] = 125.25, ["Neon"] = 32.82, ["Neon|Fly"] = 135.06, ["Neon|Ride"] = 65.79, ["Neon|Fly|Ride"] = 112.07, ["Mega"] = 318.45, ["Mega|Ride"] = 297.23, ["Mega|Fly|Ride"] = 424.91}},
    ["rbxassetid://15931761708"] = {name = "Desert Egg", prices = {["default"] = 20.34}},
    ["rbxassetid://17747001377"] = {name = "Majestic Pony", prices = {["default"] = 78.75, ["Ride"] = 105, ["Fly|Ride"] = 223.6, ["Neon"] = 474.93, ["Neon|Ride"] = 418.95, ["Neon|Fly|Ride"] = 534.49, ["Mega"] = 1798.13, ["Mega|Fly|Ride"] = 1979.07}},
    ["rbxassetid://94487786469241"] = {name = "Vanilla Penguin", prices = {["default"] = 60.87, ["Fly"] = 99.79, ["Ride"] = 87.94, ["Fly|Ride"] = 182.03, ["Neon"] = 257.25, ["Neon|Ride"] = 191.14, ["Neon|Fly|Ride"] = 459.38, ["Mega|Ride"] = 1061.47, ["Mega|Fly|Ride"] = 1009.65}},
    ["rbxassetid://6498256211"] = {name = "Octopus", prices = {["default"] = 22.32, ["Fly"] = 43.87, ["Ride"] = 27.57, ["Fly|Ride"] = 64.32, ["Neon"] = 87.28, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 144.38, ["Mega"] = 590.63, ["Mega|Fly|Ride"] = 585.68}},
    ["rbxassetid://110654583245787"] = {name = "Sea Turtle", prices = {["default"] = 3.13, ["Fly"] = 58.98, ["Ride"] = 21.24, ["Fly|Ride"] = 66.73, ["Neon"] = 14.78, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 126, ["Mega"] = 108.4, ["Mega|Fly"] = 183.75, ["Mega|Ride"] = 150.42, ["Mega|Fly|Ride"] = 266.44}},
    ["rbxassetid://8596147681"] = {name = "Squid", prices = {["default"] = 10.5, ["Fly"] = 48.82, ["Ride"] = 26.54, ["Fly|Ride"] = 84.92, ["Neon"] = 58.02, ["Neon|Ride"] = 84, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 321.57, ["Mega|Ride"] = 395.79, ["Mega|Fly|Ride"] = 479.17}},
    ["rbxassetid://9226723356"] = {name = "Winged Horse", prices = {["default"] = 15.74, ["Fly"] = 20.15, ["Ride"] = 24.93, ["Fly|Ride"] = 42, ["Neon"] = 138, ["Neon|Fly"] = 212.63, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 100.78, ["Mega|Fly|Ride"] = 835.38}},
    ["rbxassetid://4733386633"] = {name = "Aussie Egg", prices = {["default"] = 196.87}},
    ["rbxassetid://121951206021245"] = {name = "Kiwi Kiwi", prices = {["default"] = 13.13, ["Ride"] = 118.13, ["Neon"] = 126, ["Neon|Fly|Ride"] = 707.94, ["Mega"] = 397.69, ["Mega|Ride"] = 708.02, ["Mega|Fly|Ride"] = 633.19}},
    ["rbxassetid://9602676771"] = {name = "Diamond Albatross", prices = {["default"] = 129.94, ["Fly"] = 168.77, ["Ride"] = 127.38, ["Fly|Ride"] = 133.74}},
    ["rbxassetid://79965389436178"] = {name = "Sushi Penguin", prices = {["default"] = 45.94, ["Ride"] = 80.07, ["Fly|Ride"] = 222.03, ["Neon"] = 207.38, ["Neon|Ride"] = 283.4, ["Neon|Fly|Ride"] = 315.67, ["Mega"] = 777, ["Mega|Ride"] = 840.7, ["Mega|Fly|Ride"] = 846.57}},
    ["rbxassetid://126930507653265"] = {name = "Grim Dragon", prices = {["default"] = 482.91, ["Fly"] = 634.23, ["Ride"] = 496.94, ["Fly|Ride"] = 535.49, ["Neon|Ride"] = 2100, ["Neon|Fly|Ride"] = 1626.19, ["Mega|Fly|Ride"] = 6652.2}},
    ["rbxassetid://87328715505907"] = {name = "Silverback Gorilla", prices = {["default"] = 168.53, ["Fly"] = 241.46, ["Ride"] = 196.88, ["Fly|Ride"] = 273.41, ["Neon"] = 1346.04, ["Neon|Ride"] = 908.51, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 8350.54, ["Mega|Fly|Ride"] = 4083.47}},
    ["rbxassetid://12733311267"] = {name = "Fool Egg", prices = {["default"] = 63}},
    ["rbxassetid://139472202653768"] = {name = "Admin Abuse Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://8938702589"] = {name = "Hawk", prices = {["default"] = 8.92, ["Fly"] = 21, ["Ride"] = 21.77, ["Fly|Ride"] = 45.94, ["Neon"] = 107.59, ["Neon|Ride"] = 49.88, ["Neon|Fly|Ride"] = 94.49, ["Mega|Ride"] = 410.8, ["Mega|Fly|Ride"] = 624.16}},
    ["rbxassetid://8938703243"] = {name = "Fallow Deer", prices = {["default"] = 249.38, ["Fly"] = 457.91, ["Ride"] = 312.38, ["Fly|Ride"] = 393.75, ["Neon"] = 1273.62, ["Neon|Ride"] = 1048.69, ["Neon|Fly|Ride"] = 1018.5, ["Mega|Fly|Ride"] = 2821.88}},
    ["rbxassetid://4822753124"] = {name = "Diamond Egg", prices = {["default"] = 13.13}},
    ["rbxassetid://114823420678686"] = {name = "Dragonfruit Fox", prices = {["default"] = 45.75, ["Fly"] = 567.99, ["Ride"] = 78.75, ["Fly|Ride"] = 196.69, ["Neon"] = 319.99, ["Neon|Fly"] = 590.63, ["Neon|Ride"] = 327.8, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 1365, ["Mega|Ride"] = 1557.18, ["Mega|Fly|Ride"] = 1470}},
    ["rbxassetid://102844319137806"] = {name = "Pineapple Owl", prices = {["default"] = 128.4, ["Ride"] = 165.51, ["Fly|Ride"] = 212.28, ["Neon|Fly"] = 988.12, ["Neon|Ride"] = 988.12, ["Neon|Fly|Ride"] = 955.21}},
    ["rbxassetid://82296650763619"] = {name = "Angus Bull", prices = {["default"] = 3.65, ["Fly"] = 106.23, ["Ride"] = 28.68, ["Fly|Ride"] = 136.5, ["Neon"] = 19.69, ["Neon|Ride"] = 61.01, ["Mega"] = 232.66, ["Mega|Ride"] = 212.82, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://12917347755"] = {name = "Sunrise Duckling", prices = {["default"] = 10.5, ["Fly"] = 45.91, ["Ride"] = 26.25, ["Fly|Ride"] = 67.94, ["Neon"] = 78.75, ["Neon|Ride"] = 117.83, ["Neon|Fly|Ride"] = 127.32, ["Mega"] = 262.5, ["Mega|Ride"] = 526.38}},
    ["rbxassetid://139217275750567"] = {name = "Winter Buck", prices = {["default"] = 13.13, ["Ride"] = 39.38, ["Fly|Ride"] = 82.98, ["Neon"] = 45.94, ["Neon|Ride"] = 79.62, ["Neon|Fly|Ride"] = 127.95, ["Mega"] = 301.88, ["Mega|Ride"] = 303.19, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://114331718573822"] = {name = "Mochi Meow", prices = {["default"] = 3.29, ["Fly"] = 339.28, ["Ride"] = 15.75, ["Fly|Ride"] = 137.41, ["Neon"] = 21, ["Neon|Fly"] = 91.56, ["Neon|Ride"] = 47.25, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 102.22, ["Mega|Fly"] = 259.02, ["Mega|Ride"] = 142.77, ["Mega|Fly|Ride"] = 203.25}},
    ["rbxassetid://112560568221286"] = {name = "Strawberry Penguin", prices = {["default"] = 301.88, ["Fly"] = 419.24, ["Ride"] = 354.15, ["Fly|Ride"] = 367.5, ["Neon|Ride"] = 1603.88, ["Neon|Fly|Ride"] = 1678.82, ["Mega|Fly|Ride"] = 5492.59}},
    ["rbxassetid://116818749091454"] = {name = "Dango Penguins", prices = {["default"] = 40.69, ["Fly"] = 77.86, ["Ride"] = 90.24, ["Fly|Ride"] = 177.19, ["Neon"] = 248.37, ["Neon|Ride"] = 227.14, ["Neon|Fly|Ride"] = 341.25, ["Mega"] = 853.13, ["Mega|Ride"] = 1023.75, ["Mega|Fly|Ride"] = 984.38}},
    ["rbxassetid://12480100169"] = {name = "Tree Kangaroo", prices = {["default"] = 59.06, ["Ride"] = 74.08, ["Fly|Ride"] = 91.6, ["Neon|Ride"] = 275.63, ["Neon|Fly|Ride"] = 424.19, ["Mega|Fly|Ride"] = 1387.32}},
    ["rbxassetid://75106733244906"] = {name = "Golden Hummingbird", prices = {["default"] = 13.47, ["Fly"] = 65.63, ["Ride"] = 58.22, ["Fly|Ride"] = 274.89, ["Neon|Ride"] = 457.77, ["Mega|Fly|Ride"] = 686.58}},
    ["rbxassetid://76354526914534"] = {name = "Frostclaw", prices = {["default"] = 15.75, ["Ride"] = 41, ["Fly|Ride"] = 84, ["Neon"] = 81.38, ["Neon|Ride"] = 101.07, ["Neon|Fly|Ride"] = 339.65, ["Mega"] = 311.07, ["Mega|Fly"] = 525, ["Mega|Ride"] = 341.25, ["Mega|Fly|Ride"] = 457.38}},
    ["rbxassetid://121712578077668"] = {name = "Blue Whale", prices = {["default"] = 2.1, ["Fly"] = 28.68, ["Ride"] = 16, ["Fly|Ride"] = 36.09, ["Neon"] = 15.75, ["Neon|Ride"] = 35.83, ["Neon|Fly|Ride"] = 100.84, ["Mega"] = 89.38, ["Mega|Ride"] = 104.9, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://76035105070441"] = {name = "Fairy Bat Dragon", prices = {["default"] = 806.91, ["Fly"] = 787.5, ["Ride"] = 742.6, ["Fly|Ride"] = 748.13, ["Neon"] = 2967.5, ["Neon|Ride"] = 1706.25, ["Neon|Fly|Ride"] = 1771.88, ["Mega|Fly|Ride"] = 5955.21}},
    ["rbxassetid://105346917979221"] = {name = "Aurora Fox", prices = {["default"] = 170.2, ["Fly"] = 254.73, ["Ride"] = 157.5, ["Fly|Ride"] = 183.75, ["Neon"] = 893.66, ["Neon|Fly"] = 2264.91, ["Neon|Ride"] = 806.64, ["Neon|Fly|Ride"] = 677.8, ["Mega"] = 10614.63, ["Mega|Ride"] = 5798.12, ["Mega|Fly|Ride"] = 2907.36}},
    ["rbxassetid://120475294381736"] = {name = "Glormy Hound", prices = {["default"] = 65.41, ["Fly"] = 76.71, ["Ride"] = 91.88, ["Fly|Ride"] = 158.53, ["Neon"] = 290.69, ["Neon|Ride"] = 304.61, ["Neon|Fly|Ride"] = 468.06, ["Mega|Ride"] = 1155, ["Mega|Fly|Ride"] = 1333.84}},
    ["rbxassetid://15570696642"] = {name = "Glacier Kitsune", prices = {["default"] = 107.63, ["Fly"] = 291.38, ["Ride"] = 131.25, ["Fly|Ride"] = 172.81, ["Neon"] = 764.17, ["Neon|Ride"] = 763.11, ["Neon|Fly|Ride"] = 750.38, ["Mega"] = 5661.86, ["Mega|Fly|Ride"] = 1984.21}},
    ["rbxassetid://16548792521"] = {name = "Golden Hamster", prices = {["default"] = 18.38, ["Ride"] = 28.66, ["Fly|Ride"] = 54.14, ["Neon"] = 98.47, ["Neon|Ride"] = 80.77, ["Neon|Fly|Ride"] = 305.82, ["Mega|Fly|Ride"] = 689.96}},
    ["rbxassetid://12935498875"] = {name = "Field Mouse", prices = {["default"] = 238.88, ["Ride"] = 262.5, ["Fly|Ride"] = 315, ["Neon"] = 1033.75, ["Neon|Ride"] = 1017.83, ["Neon|Fly|Ride"] = 1050, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 3412.5}},
    ["rbxassetid://16548793509"] = {name = "Diamond Hamster", prices = {["default"] = 63.83, ["Fly"] = 105, ["Ride"] = 71.12, ["Neon|Ride"] = 325.02, ["Mega|Fly|Ride"] = 2830.93}},
    ["rbxassetid://78823655016197"] = {name = "Jekyll Hydra", prices = {["default"] = 1147.34, ["Ride"] = 1050, ["Fly|Ride"] = 1049.99, ["Neon"] = 13125, ["Neon|Fly|Ride"] = 4043.82, ["Mega"] = 50950.22, ["Mega|Fly|Ride"] = 15960}},
    ["rbxassetid://96735424372947"] = {name = "Glormy Dolphin", prices = {["default"] = 6.57, ["Fly"] = 50.19, ["Ride"] = 38.22, ["Fly|Ride"] = 79.62, ["Neon"] = 41.41, ["Neon|Fly"] = 125.25, ["Neon|Ride"] = 54.92, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 218.68, ["Mega|Ride"] = 210, ["Mega|Fly|Ride"] = 437.07}},
    ["rbxassetid://16898331554"] = {name = "Princess Capuchin Monkey", prices = {["default"] = 36.33, ["Fly"] = 71.12, ["Ride"] = 48.57, ["Fly|Ride"] = 190, ["Neon"] = 315, ["Neon|Ride"] = 237.57, ["Neon|Fly|Ride"] = 604.43, ["Mega"] = 1008.13, ["Mega|Ride"] = 1272.71, ["Mega|Fly|Ride"] = 1010.63}},
    ["rbxassetid://4315743450"] = {name = "Queen Bee", prices = {["default"] = 58.97, ["Fly"] = 67.03, ["Ride"] = 57.33, ["Fly|Ride"] = 68.25, ["Neon|Ride"] = 410.82, ["Neon|Fly|Ride"] = 325.84, ["Mega|Fly|Ride"] = 1250.81}},
    ["rbxassetid://5067924789"] = {name = "Monkey King", prices = {["default"] = 1927.22, ["Ride"] = 1061.36, ["Fly|Ride"] = 868.2, ["Neon|Fly|Ride"] = 4812.1, ["Mega|Fly|Ride"] = 15750}},
    ["rbxassetid://10284283561"] = {name = "Black-Chested Pheasant", prices = {["default"] = 425.48, ["Ride"] = 389.52, ["Fly|Ride"] = 284.06, ["Neon|Ride"] = 1698.15, ["Neon|Fly|Ride"] = 1260, ["Mega|Fly|Ride"] = 7476.78}},
    ["rbxassetid://15504845135"] = {name = "Candy Hare", prices = {["default"] = 85.24, ["Fly"] = 119.44, ["Ride"] = 122.5, ["Fly|Ride"] = 258.99, ["Neon"] = 656.25, ["Neon|Ride"] = 456.75, ["Neon|Fly|Ride"] = 636.89, ["Mega"] = 4245.87, ["Mega|Ride"] = 2122.94, ["Mega|Fly|Ride"] = 2122.94}},
    ["rbxassetid://11758575657"] = {name = "Lunar Moon Bear", prices = {["default"] = 6.3, ["Fly"] = 28.88, ["Ride"] = 22.92, ["Fly|Ride"] = 52.45, ["Neon"] = 59.07, ["Neon|Ride"] = 117.83, ["Neon|Fly|Ride"] = 153.36, ["Mega"] = 656.25, ["Mega|Fly|Ride"] = 564.38}},
    ["rbxassetid://10318105392"] = {name = "Green Butterfly", prices = {["default"] = 37.2, ["Fly"] = 46.81, ["Ride"] = 38.03, ["Fly|Ride"] = 76.71, ["Neon"] = 210, ["Neon|Fly"] = 269.59, ["Neon|Ride"] = 138.87, ["Neon|Fly|Ride"] = 254.77, ["Mega"] = 2077.69, ["Mega|Ride"] = 1068.78, ["Mega|Fly|Ride"] = 1049.99}},
    ["rbxassetid://84813815094145"] = {name = "Mermicorn", prices = {["default"] = 918.75, ["Ride"] = 957.64, ["Fly|Ride"] = 971.25, ["Neon"] = 4953.26, ["Neon|Ride"] = 2315.25, ["Neon|Fly|Ride"] = 2853.67, ["Mega|Fly|Ride"] = 15257.93}},
    ["rbxassetid://4507163112"] = {name = "Christmas Egg", prices = {["default"] = 836.49}},
    ["rbxassetid://14689005829"] = {name = "Blazing Lion", prices = {["default"] = 3846.94, ["Ride"] = 3937.57, ["Fly|Ride"] = 3710.54, ["Neon|Ride"] = 30418.92, ["Neon|Fly|Ride"] = 15567.67, ["Mega|Fly|Ride"] = 90578.86}},
    ["rbxassetid://123647431892215"] = {name = "Hero Gibbon", prices = {["default"] = 137.82, ["Fly"] = 210.67, ["Ride"] = 396.95, ["Fly|Ride"] = 367.5, ["Neon"] = 838.69, ["Neon|Ride"] = 1221.07, ["Neon|Fly|Ride"] = 838.69, ["Mega"] = 6368.79, ["Mega|Fly|Ride"] = 3150}},
    ["rbxassetid://106457467498193"] = {name = "Scorching Kaijunior", prices = {["default"] = 38.43, ["Fly"] = 142.23, ["Ride"] = 91.87, ["Fly|Ride"] = 105, ["Neon"] = 368.29, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 389.1, ["Mega|Fly|Ride"] = 2432.9}},
    ["rbxassetid://10926054030"] = {name = "Chimera", prices = {["default"] = 9.19, ["Fly"] = 45.81, ["Ride"] = 23.91, ["Fly|Ride"] = 69.3, ["Neon"] = 79.62, ["Neon|Ride"] = 89.25, ["Neon|Fly|Ride"] = 157.63, ["Mega"] = 441, ["Mega|Ride"] = 481.92, ["Mega|Fly|Ride"] = 645.39}},
    ["rbxassetid://9490242683"] = {name = "Golden King Penguin", prices = {["default"] = 11.58, ["Fly"] = 19.69, ["Ride"] = 17.07, ["Fly|Ride"] = 52.5, ["Neon"] = 164.52, ["Neon|Ride"] = 101.85, ["Neon|Fly|Ride"] = 212.28, ["Mega"] = 1312.5, ["Mega|Ride"] = 566.84, ["Mega|Fly|Ride"] = 718.02}},
    ["rbxassetid://17119623510"] = {name = "Mushroom Friend", prices = {["default"] = 12.64, ["Ride"] = 24.86, ["Fly|Ride"] = 83.86, ["Neon"] = 87.76, ["Neon|Ride"] = 105.3, ["Neon|Fly|Ride"] = 113.81, ["Mega|Ride"] = 516.95, ["Mega|Fly|Ride"] = 708.02}},
    ["rbxassetid://17174656536"] = {name = "Golden Tortoise Beetle", prices = {["default"] = 3.41, ["Fly"] = 39.38, ["Ride"] = 17.07, ["Fly|Ride"] = 42.47, ["Neon"] = 28.68, ["Neon|Fly"] = 153.36, ["Neon|Ride"] = 38.29, ["Neon|Fly|Ride"] = 153.36, ["Mega"] = 305.71, ["Mega|Fly|Ride"] = 330.75}},
    ["rbxassetid://84310117840681"] = {name = "Super Saru", prices = {["default"] = 16.89, ["Ride"] = 57.33, ["Fly|Ride"] = 169.43, ["Neon"] = 102.89, ["Neon|Ride"] = 148.6, ["Neon|Fly|Ride"] = 242.82, ["Mega"] = 481.92, ["Mega|Ride"] = 505.32, ["Mega|Fly|Ride"] = 630.53}},
    ["rbxassetid://77177643028234"] = {name = "Phantom Dragon", prices = {["default"] = 142.54, ["Fly"] = 233.63, ["Ride"] = 199.5, ["Fly|Ride"] = 228.96, ["Neon"] = 849.09, ["Neon|Fly"] = 616.88, ["Neon|Ride"] = 689.07, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 4983.58, ["Mega|Ride"] = 4245.87, ["Mega|Fly|Ride"] = 3051.82}},
    ["rbxassetid://6245080265"] = {name = "Metal Ox", prices = {["default"] = 2.1, ["Fly"] = 18.38, ["Ride"] = 14.97, ["Fly|Ride"] = 36.75, ["Neon"] = 19.15, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 58.78, ["Mega"] = 150.94, ["Mega|Ride"] = 111.57, ["Mega|Fly|Ride"] = 199.5}},
    ["rbxassetid://3181728194"] = {name = "Unicorn", prices = {["default"] = 29.91, ["Fly"] = 68.71, ["Ride"] = 52.5, ["Fly|Ride"] = 113.57, ["Neon"] = 156.19, ["Neon|Fly"] = 207.38, ["Neon|Ride"] = 157.35, ["Neon|Fly|Ride"] = 207.38, ["Mega"] = 413.44, ["Mega|Fly"] = 594.57, ["Mega|Ride"] = 522.38, ["Mega|Fly|Ride"] = 511.38}},
    ["rbxassetid://4708551322"] = {name = "Turtle", prices = {["default"] = 774.38, ["Ride"] = 734.99, ["Fly|Ride"] = 767.82, ["Neon|Fly|Ride"] = 1437.17, ["Mega|Fly|Ride"] = 3937.5}},
    ["rbxassetid://5721844281"] = {name = "T-Rex", prices = {["default"] = 32.66, ["Fly"] = 107.56, ["Ride"] = 36.72, ["Fly|Ride"] = 76.71, ["Neon|Fly"] = 457.77, ["Neon|Ride"] = 156.61, ["Neon|Fly|Ride"] = 196.86, ["Mega"] = 1575, ["Mega|Ride"] = 895.13, ["Mega|Fly|Ride"] = 769.13}},
    ["rbxassetid://16127039676"] = {name = "Midnight Dragon", prices = {["default"] = 276.94, ["Ride"] = 204.75, ["Fly|Ride"] = 262.5, ["Neon|Ride"] = 1246.88, ["Neon|Fly|Ride"] = 992.25, ["Mega|Fly|Ride"] = 3963.75}},
    ["rbxassetid://7734925172"] = {name = "Halloween White Ghost Dragon", prices = {["default"] = 78.75, ["Fly"] = 153.41, ["Ride"] = 105, ["Fly|Ride"] = 119.44, ["Neon"] = 636.82, ["Neon|Fly"] = 645.31, ["Neon|Ride"] = 616.88, ["Neon|Fly|Ride"] = 459.38, ["Mega|Fly|Ride"] = 2100}},
    ["rbxassetid://18508016126"] = {name = "Bush Elephant", prices = {["default"] = 498.75, ["Ride"] = 459.38, ["Fly|Ride"] = 623.23, ["Neon"] = 2264.91, ["Neon|Ride"] = 2288.77, ["Neon|Fly|Ride"] = 2100, ["Mega|Fly|Ride"] = 8604.23}},
    ["rbxassetid://78218981883168"] = {name = "Coconut Friend", prices = {["default"] = 10.5, ["Fly"] = 84.73, ["Ride"] = 28.65, ["Neon"] = 55.2, ["Neon|Fly"] = 184.69, ["Neon|Ride"] = 79.62, ["Neon|Fly|Ride"] = 175.88, ["Mega"] = 214.01, ["Mega|Ride"] = 317.73, ["Mega|Fly|Ride"] = 360.89}},
    ["rbxassetid://4184878050"] = {name = "Evil Unicorn", prices = {["default"] = 3150, ["Ride"] = 4068.75, ["Fly|Ride"] = 3097.5, ["Neon"] = 14500.44, ["Neon|Fly|Ride"] = 6693.75, ["Mega|Fly|Ride"] = 25058.25}},
    ["rbxassetid://103896000727935"] = {name = "Aestus", prices = {["default"] = 47.25, ["Fly"] = 71.12, ["Ride"] = 64.32, ["Fly|Ride"] = 110.25, ["Neon"] = 246.75, ["Neon|Fly"] = 671.76, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 295.83, ["Mega|Ride"] = 2122.94, ["Mega|Fly|Ride"] = 1462.72}},
    ["rbxassetid://9922229151"] = {name = "Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 38.06, ["Ride"] = 18.19, ["Fly|Ride"] = 40.69, ["Neon"] = 14.44, ["Neon|Fly"] = 76.9, ["Neon|Ride"] = 27.83, ["Neon|Fly|Ride"] = 80.69, ["Mega"] = 94.45, ["Mega|Fly"] = 452.82, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 234.94}},
    ["rbxassetid://82820245821381"] = {name = "Temple Friend", prices = {["default"] = 2.1, ["Ride"] = 27.57, ["Fly|Ride"] = 104.03, ["Neon"] = 17.07, ["Neon|Ride"] = 50.02, ["Neon|Fly|Ride"] = 283.82, ["Mega"] = 121.15, ["Mega|Ride"] = 163.52, ["Mega|Fly|Ride"] = 203.44}},
    ["rbxassetid://6404812861"] = {name = "Diamond Ladybug", prices = {["default"] = 85.11, ["Fly"] = 92.35, ["Ride"] = 39.38, ["Fly|Ride"] = 55.2, ["Neon|Fly|Ride"] = 209.99, ["Mega|Fly|Ride"] = 1273.77}},
    ["rbxassetid://107535752953647"] = {name = "Strawberry Tortle", prices = {["default"] = 372.25, ["Fly"] = 956.88, ["Ride"] = 551.25, ["Fly|Ride"] = 566.77, ["Neon"] = 3412.5, ["Neon|Ride"] = 4905.5, ["Neon|Fly|Ride"] = 3018.75, ["Mega|Fly|Ride"] = 13731.44}},
    ["rbxassetid://95844539868957"] = {name = "Amethyst Penguin", prices = {["default"] = 3018.75, ["Ride"] = 3964.1, ["Fly|Ride"] = 3751.83}},
    ["rbxassetid://6240249282"] = {name = "Guardian Lion", prices = {["default"] = 15.78, ["Fly"] = 39.38, ["Ride"] = 26.35, ["Fly|Ride"] = 42.47, ["Neon|Ride"] = 71.12, ["Neon|Fly|Ride"] = 105, ["Mega"] = 2547.53, ["Mega|Ride"] = 2004.81, ["Mega|Fly|Ride"] = 507.33}},
    ["rbxassetid://11496077150"] = {name = "Ice Moth Dragon", prices = {["default"] = 9.13, ["Fly"] = 44.76, ["Ride"] = 28.88, ["Fly|Ride"] = 73.8, ["Neon"] = 74.82, ["Neon|Fly"] = 127.83, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 135.56, ["Mega"] = 485.63, ["Mega|Ride"] = 424.6, ["Mega|Fly|Ride"] = 456.58}},
    ["rbxassetid://5862774166"] = {name = "Skele-Rex", prices = {["default"] = 34.91, ["Fly"] = 72.18, ["Ride"] = 42, ["Fly|Ride"] = 78.75, ["Neon"] = 707.94, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 210.73, ["Mega|Fly|Ride"] = 824.75}},
    ["rbxassetid://11773429123"] = {name = "Nessie", prices = {["default"] = 170.61, ["Fly"] = 283.4, ["Ride"] = 196.88, ["Fly|Ride"] = 244.13, ["Neon"] = 771.75, ["Neon|Ride"] = 787.5, ["Neon|Fly|Ride"] = 761.25, ["Mega"] = 10614.63, ["Mega|Fly|Ride"] = 3432.87}},
    ["rbxassetid://121782270350526"] = {name = "Dark Choccybunny", prices = {["default"] = 2.63, ["Ride"] = 33.97, ["Neon"] = 13.13, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 153.36, ["Mega"] = 91.88, ["Mega|Ride"] = 129.51, ["Mega|Fly|Ride"] = 320.92}},
    ["rbxassetid://129591977577854"] = {name = "Ballet Swan", prices = {["default"] = 163.82, ["Fly"] = 301.88, ["Ride"] = 181.13, ["Fly|Ride"] = 196.88, ["Neon"] = 590.63, ["Neon|Fly"] = 962.64, ["Neon|Ride"] = 779.04, ["Neon|Fly|Ride"] = 697.1, ["Mega"] = 3114.35, ["Mega|Fly"] = 2830.93, ["Mega|Ride"] = 3114.35, ["Mega|Fly|Ride"] = 2066.68}},
    ["rbxassetid://9669227320"] = {name = "Zodiac Minion Chick", prices = {["default"] = 2.1, ["Fly"] = 19.3, ["Ride"] = 15.61, ["Fly|Ride"] = 53.08, ["Neon"] = 17.26, ["Neon|Ride"] = 32.17, ["Neon|Fly|Ride"] = 104.99, ["Mega"] = 144.38, ["Mega|Ride"] = 135.87, ["Mega|Fly|Ride"] = 231}},
    ["rbxassetid://13462536955"] = {name = "Caelum Cervi", prices = {["default"] = 174.66, ["Fly"] = 194.91, ["Ride"] = 234.56, ["Fly|Ride"] = 234.56, ["Neon"] = 1039.06, ["Neon|Fly|Ride"] = 1090.01, ["Mega"] = 10614.63, ["Mega|Fly|Ride"] = 6103.63}},
    ["rbxassetid://10137833794"] = {name = "Green-Chested Pheasant", prices = {["default"] = 11.82, ["Fly"] = 62.99, ["Ride"] = 26.17, ["Fly|Ride"] = 67.98, ["Neon"] = 87.05, ["Neon|Fly"] = 290.69, ["Neon|Ride"] = 91.28, ["Neon|Fly|Ride"] = 127.39, ["Mega"] = 297.23, ["Mega|Ride"] = 333.32, ["Mega|Fly|Ride"] = 526.38}},
    ["rbxassetid://16994954002"] = {name = "Brachiosaurus", prices = {["default"] = 2.1, ["Fly|Ride"] = 78.56, ["Neon"] = 9.17, ["Neon|Fly"] = 170.63, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 82.69, ["Mega|Fly"] = 424.6, ["Mega|Ride"] = 97.13, ["Mega|Fly|Ride"] = 215.24}},
    ["rbxassetid://121938982134212"] = {name = "Gecko Ducky", prices = {["default"] = 2.1, ["Ride"] = 42.47, ["Neon"] = 3.84, ["Mega"] = 16.72}},
    ["rbxassetid://17649624018"] = {name = "Kid Goat", prices = {["default"] = 2.63, ["Ride"] = 28.74, ["Fly|Ride"] = 101.07, ["Neon"] = 7.88, ["Neon|Ride"] = 39.87, ["Neon|Fly|Ride"] = 216.53, ["Mega"] = 65.63, ["Mega|Fly"] = 201818.01, ["Mega|Ride"] = 76.13, ["Mega|Fly|Ride"] = 202.94}},
    ["rbxassetid://4440867127"] = {name = "Chicken", prices = {["default"] = 56.05, ["Fly"] = 525, ["Ride"] = 78.75, ["Fly|Ride"] = 169.43, ["Neon"] = 236.25, ["Neon|Ride"] = 223.13, ["Neon|Fly|Ride"] = 315, ["Mega|Ride"] = 1203.71, ["Mega|Fly|Ride"] = 1168.13}},
    ["rbxassetid://5721844165"] = {name = "Tasmanian Tiger", prices = {["default"] = 2.1, ["Fly"] = 45.82, ["Ride"] = 24.43, ["Fly|Ride"] = 78.75, ["Neon"] = 6.03, ["Neon|Ride"] = 40.69, ["Neon|Fly|Ride"] = 127.38, ["Mega"] = 140.13, ["Mega|Ride"] = 165.38, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://14146063876"] = {name = "Cockroach", prices = {["default"] = 8.28, ["Ride"] = 70.98, ["Neon"] = 59.07, ["Neon|Ride"] = 196.88, ["Mega"] = 296.89, ["Mega|Ride"] = 299.92}},
    ["rbxassetid://135555287601448"] = {name = "Rubber Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 76.69, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 13.99, ["Mega|Fly"] = 114.19, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 168.93}},
    ["rbxassetid://9664487060"] = {name = "Ant", prices = {["default"] = 2.1, ["Fly"] = 15.12, ["Ride"] = 15.91, ["Fly|Ride"] = 36.1, ["Neon"] = 2.1, ["Neon|Ride"] = 15.74, ["Neon|Fly|Ride"] = 45.78, ["Mega"] = 15.75, ["Mega|Fly"] = 32.89, ["Mega|Ride"] = 16.72, ["Mega|Fly|Ride"] = 59.07}},
    ["rbxassetid://3293758505"] = {name = "Otter", prices = {["default"] = 2.1, ["Ride"] = 17.19, ["Fly|Ride"] = 44.62, ["Neon"] = 2.1, ["Neon|Fly"] = 30.19, ["Neon|Ride"] = 19.13, ["Neon|Fly|Ride"] = 254.73, ["Mega"] = 27.98, ["Mega|Fly"] = 70.88, ["Mega|Ride"] = 26.25, ["Mega|Fly|Ride"] = 97.76}},
    ["rbxassetid://79698905581979"] = {name = "Ms. Muffet", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 12.47, ["Mega|Ride"] = 57.33, ["Mega|Fly|Ride"] = 212.31}},
    ["rbxassetid://13620861015"] = {name = "Flying Fish", prices = {["default"] = 2.1, ["Fly"] = 31.85, ["Ride"] = 26.35, ["Fly|Ride"] = 106.15, ["Neon"] = 3.93, ["Neon|Ride"] = 42.47, ["Neon|Fly|Ride"] = 45.93, ["Mega"] = 210, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 38.99, ["Mega|Fly|Ride"] = 98.8}},
    ["rbxassetid://100439668574210"] = {name = "Jiggly Jerboa", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Neon|Ride"] = 142.23, ["Mega"] = 19.03, ["Mega|Ride"] = 29.44, ["Mega|Fly|Ride"] = 226.58}},
    ["rbxassetid://14815828879"] = {name = "Ghost", prices = {["default"] = 2.1, ["Fly"] = 42, ["Ride"] = 17.07, ["Fly|Ride"] = 46.34, ["Neon"] = 5.92, ["Neon|Fly"] = 37.96, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 66.86, ["Mega"] = 43.32, ["Mega|Fly"] = 78.75, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 107.63}},
    ["rbxassetid://140565380261180"] = {name = "Galapagos Sea Lion", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 305.57, ["Mega"] = 10.6, ["Mega|Ride"] = 39.37, ["Mega|Fly|Ride"] = 82.69}},
    ["rbxassetid://14146188240"] = {name = "Bluebottle Fly", prices = {["default"] = 2.1, ["Fly|Ride"] = 282.34, ["Neon"] = 17.18, ["Mega"] = 137.82, ["Mega|Ride"] = 169.84, ["Mega|Fly|Ride"] = 142.25}},
    ["rbxassetid://15930540035"] = {name = "Sandfish", prices = {["default"] = 2.1, ["Ride"] = 56.41, ["Neon"] = 28.88}},
    ["rbxassetid://74774507671765"] = {name = "Island Tarsier", prices = {["default"] = 2.1, ["Neon"] = 4.59, ["Neon|Fly"] = 53.08, ["Neon|Ride"] = 32.81, ["Mega"] = 21, ["Mega|Ride"] = 170.5, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://9678196095"] = {name = "Mouse", prices = {["default"] = 2.1, ["Fly"] = 29.77, ["Ride"] = 15.75, ["Fly|Ride"] = 25.19, ["Neon"] = 2.1, ["Neon|Fly"] = 34.13, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 10.24, ["Mega|Fly"] = 52.47, ["Mega|Ride"] = 17.07, ["Mega|Fly|Ride"] = 38.22}},
    ["rbxassetid://100695038890951"] = {name = "Basic Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13104111122"] = {name = "Piranha", prices = {["default"] = 3.82, ["Fly"] = 72.19, ["Ride"] = 218.19, ["Neon"] = 49.86, ["Neon|Ride"] = 57.33}},
    ["rbxassetid://110856597065248"] = {name = "Bakeneko", prices = {["default"] = 2.1, ["Ride"] = 52.5, ["Fly|Ride"] = 78.73, ["Neon"] = 2.63, ["Neon|Ride"] = 27.61, ["Neon|Fly|Ride"] = 33.97, ["Mega"] = 26.24, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 83.73}},
    ["rbxassetid://128979941112615"] = {name = "Dirty Ducky", prices = {["default"] = 3.14, ["Ride"] = 59.07, ["Neon"] = 6.57, ["Mega"] = 68.25, ["Mega|Ride"] = 233.63, ["Mega|Fly|Ride"] = 283.42}},
    ["rbxassetid://12479656052"] = {name = "Maleo Bird", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 20.25, ["Fly|Ride"] = 193.17, ["Neon"] = 11.81, ["Neon|Ride"] = 21.24, ["Neon|Fly|Ride"] = 107.59, ["Mega"] = 42.48, ["Mega|Ride"] = 84.93, ["Mega|Fly|Ride"] = 424.6}},
    ["rbxassetid://3200646599"] = {name = "Cat", prices = {["default"] = 2.1, ["Fly"] = 15.93, ["Ride"] = 28.68, ["Neon"] = 2.1, ["Neon|Fly"] = 12.47, ["Neon|Ride"] = 11.82, ["Neon|Fly|Ride"] = 35.44, ["Mega"] = 12.75, ["Mega|Fly"] = 23.63, ["Mega|Ride"] = 21, ["Mega|Fly|Ride"] = 40.84}},
    ["rbxassetid://12479810452"] = {name = "Bali Starling", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 20.84, ["Fly|Ride"] = 49.9, ["Neon"] = 20.19, ["Neon|Ride"] = 84.92, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 106.45, ["Mega|Ride"] = 164.07, ["Mega|Fly|Ride"] = 198.51}},
    ["rbxassetid://9982819219"] = {name = "Dugong", prices = {["default"] = 2.63, ["Ride"] = 13.13, ["Fly|Ride"] = 153.41, ["Neon"] = 55.2, ["Neon|Ride"] = 122.47, ["Neon|Fly|Ride"] = 107.59, ["Mega"] = 236.25, ["Mega|Ride"] = 298.7, ["Mega|Fly|Ride"] = 702.6}},
    ["rbxassetid://3181727229"] = {name = "Buffalo", prices = {["default"] = 2.1, ["Fly"] = 45.61, ["Ride"] = 15.75, ["Fly|Ride"] = 27.57, ["Neon"] = 2.1, ["Neon|Fly"] = 23.63, ["Neon|Ride"] = 13.1, ["Neon|Fly|Ride"] = 42, ["Mega"] = 23.47, ["Mega|Ride"] = 28.88, ["Mega|Fly|Ride"] = 70.88}},
    ["rbxassetid://99694153348188"] = {name = "Urchin", prices = {["default"] = 2.1, ["Ride"] = 31.5, ["Neon"] = 6.57, ["Neon|Ride"] = 65.63, ["Mega"] = 34.13, ["Mega|Ride"] = 84.69, ["Mega|Fly|Ride"] = 305.54}},
    ["rbxassetid://84089584046947"] = {name = "Blue Butterfly", prices = {["default"] = 2.61, ["Ride"] = 28.88, ["Fly|Ride"] = 131.25, ["Neon"] = 7.76, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 310.37, ["Mega"] = 23.62, ["Mega|Ride"] = 43.32, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://124485808787576"] = {name = "Tegu", prices = {["default"] = 2.1, ["Fly"] = 57.33, ["Ride"] = 20.19, ["Neon"] = 2.1, ["Neon|Fly"] = 40.69, ["Neon|Ride"] = 18, ["Neon|Fly|Ride"] = 3150, ["Mega"] = 11.82, ["Mega|Ride"] = 31.5, ["Mega|Fly|Ride"] = 84.84}},
    ["rbxassetid://8938703774"] = {name = "Bullfrog", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 12.74, ["Fly|Ride"] = 59.07, ["Neon"] = 55.13, ["Neon|Ride"] = 15.93, ["Neon|Fly|Ride"] = 84.92, ["Mega"] = 107.58, ["Mega|Fly"] = 75.38, ["Mega|Ride"] = 140.44}},
    ["rbxassetid://102746202827395"] = {name = "Hopbop", prices = {["default"] = 2.1, ["Neon"] = 6.39, ["Neon|Ride"] = 31.85, ["Mega"] = 31.5, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 169.84}},
    ["rbxassetid://6498255997"] = {name = "Stingray", prices = {["default"] = 2.1, ["Fly"] = 26.17, ["Ride"] = 14.96, ["Fly|Ride"] = 48.84, ["Neon"] = 9.85, ["Neon|Fly"] = 71.12, ["Neon|Ride"] = 17.09, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 89.21, ["Mega|Ride"] = 72.19, ["Mega|Fly|Ride"] = 142.25}},
    ["rbxassetid://13104106555"] = {name = "Mosquito", prices = {["default"] = 6.18, ["Neon"] = 42, ["Mega"] = 262.5, ["Mega|Ride"] = 368.34, ["Mega|Fly|Ride"] = 1167.63}},
    ["rbxassetid://5721843483"] = {name = "Ground Sloth", prices = {["default"] = 2.1, ["Ride"] = 15.93, ["Fly|Ride"] = 707.94, ["Neon"] = 9.19, ["Neon|Fly"] = 142.23, ["Neon|Ride"] = 22.44, ["Neon|Fly|Ride"] = 68.25, ["Mega"] = 137.32, ["Mega|Ride"] = 155, ["Mega|Fly|Ride"] = 170.63}},
    ["rbxassetid://4506925908"] = {name = "Robin", prices = {["default"] = 2.63, ["Fly"] = 71.12, ["Ride"] = 30.18, ["Neon"] = 16.21, ["Neon|Fly"] = 29.39, ["Neon|Ride"] = 35.26, ["Neon|Fly|Ride"] = 72.18, ["Mega"] = 105, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 194.25}},
    ["rbxassetid://10382786163"] = {name = "Sado Mole", prices = {["default"] = 2.1, ["Ride"] = 65.56, ["Fly|Ride"] = 131.25, ["Neon"] = 31.97, ["Neon|Ride"] = 71.12, ["Mega"] = 283.42, ["Mega|Fly|Ride"] = 190.32}},
    ["rbxassetid://14471275373"] = {name = "Ash Zebra", prices = {["default"] = 19.16, ["Mega"] = 525, ["Mega|Fly|Ride"] = 567}},
    ["rbxassetid://15923574361"] = {name = "Armadillo", prices = {["default"] = 3.66, ["Neon"] = 157.5, ["Neon|Ride"] = 131.25, ["Mega"] = 408.19, ["Mega|Ride"] = 283.74}},
    ["rbxassetid://15921927876"] = {name = "Coyote", prices = {["default"] = 4.87, ["Ride"] = 65.63, ["Neon"] = 53.5, ["Neon|Ride"] = 53.82, ["Neon|Fly|Ride"] = 170.63, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 566.84}},
    ["rbxassetid://74353184935672"] = {name = "Sheepdog Ducky", prices = {["default"] = 2.1, ["Neon"] = 3.29, ["Neon|Ride"] = 31.85, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 14.44, ["Mega|Ride"] = 42, ["Mega|Fly|Ride"] = 728.44}},
    ["rbxassetid://4748889845"] = {name = "Easter 2020 Egg", prices = {["default"] = 47.65}},
    ["rbxassetid://4752655872"] = {name = "Chick", prices = {["default"] = 4.36, ["Fly"] = 23.09, ["Ride"] = 18.38, ["Fly|Ride"] = 40.43, ["Neon"] = 45.78, ["Neon|Fly"] = 73.5, ["Neon|Ride"] = 41.32, ["Neon|Fly|Ride"] = 85.32, ["Mega"] = 915.44, ["Mega|Ride"] = 210, ["Mega|Fly|Ride"] = 216.55}},
    ["rbxassetid://17174085645"] = {name = "Garden Snake", prices = {["default"] = 2.1, ["Fly"] = 70.81, ["Ride"] = 15.75, ["Fly|Ride"] = 52.5, ["Neon"] = 4.61, ["Neon|Ride"] = 38.93, ["Mega"] = 23.47, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 263.82}},
    ["rbxassetid://17661844380"] = {name = "Show Pony", prices = {["default"] = 2.1, ["Ride"] = 15.75, ["Neon"] = 6.46, ["Neon|Ride"] = 24.43, ["Neon|Fly|Ride"] = 44.63, ["Mega"] = 32.81, ["Mega|Ride"] = 52.21, ["Mega|Fly|Ride"] = 314.69}},
    ["rbxassetid://8077196440"] = {name = "Walrus", prices = {["default"] = 2.1, ["Fly"] = 45.94, ["Ride"] = 28.68, ["Neon"] = 9.19, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 39.38, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://13104118499"] = {name = "Liger", prices = {["default"] = 4.33, ["Fly"] = 65.63, ["Neon"] = 35.44, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 257.92, ["Mega|Ride"] = 282.36, ["Mega|Fly|Ride"] = 390.48}},
    ["rbxassetid://120937667166493"] = {name = "Aye Aye", prices = {["default"] = 2.1, ["Ride"] = 30.92, ["Neon"] = 2.1, ["Neon|Ride"] = 50.37, ["Mega"] = 15.75, ["Mega|Fly"] = 118.13, ["Mega|Ride"] = 28.88, ["Mega|Fly|Ride"] = 132.56}},
    ["rbxassetid://3199974297"] = {name = "Cracked Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15348350458"] = {name = "Beluga Whale", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 17.46, ["Fly|Ride"] = 249375, ["Neon"] = 3.93, ["Neon|Fly"] = 40.36, ["Neon|Ride"] = 27.48, ["Neon|Fly|Ride"] = 75.55, ["Mega"] = 30.85, ["Mega|Fly"] = 99.8, ["Mega|Ride"] = 44.56, ["Mega|Fly|Ride"] = 78.75}},
    ["rbxassetid://7126719464"] = {name = "Wolpertinger", prices = {["default"] = 2.1, ["Ride"] = 15.89, ["Fly|Ride"] = 106.15, ["Neon"] = 10.5, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 69.57, ["Mega"] = 59.92, ["Mega|Ride"] = 87.94, ["Mega|Fly|Ride"] = 126.04}},
    ["rbxassetid://125112456358906"] = {name = "Frankenfeline", prices = {["default"] = 2.1, ["Fly"] = 95.82, ["Ride"] = 70.81, ["Neon"] = 2.63, ["Neon|Ride"] = 38.93, ["Neon|Fly|Ride"] = 81.38, ["Mega"] = 21, ["Mega|Ride"] = 35.44, ["Mega|Fly|Ride"] = 99.75}},
    ["rbxassetid://80556114592490"] = {name = "Japanese Snow Fairy", prices = {["default"] = 2.1, ["Neon"] = 2.37, ["Neon|Fly"] = 131.23, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 158917.87, ["Mega"] = 14.44, ["Mega|Fly"] = 105, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 123.44}},
    ["rbxassetid://124671555129102"] = {name = "Ratatoskr", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 23.37, ["Neon|Fly|Ride"] = 74.3, ["Mega"] = 19.69, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 168}},
    ["rbxassetid://116184296449988"] = {name = "Pinkypillar", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 18.19, ["Mega|Ride"] = 254.77}},
    ["rbxassetid://74353532164157"] = {name = "Red Panda Ducky", prices = {["default"] = 2.1, ["Ride"] = 44.63, ["Neon"] = 3.83, ["Neon|Fly"] = 57.33, ["Neon|Ride"] = 92.35, ["Neon|Fly|Ride"] = 420, ["Mega"] = 19.69, ["Mega|Ride"] = 93.4, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://4708551264"] = {name = "Bandicoot", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 19.66, ["Fly|Ride"] = 73.5, ["Neon"] = 3.83, ["Neon|Ride"] = 20.16, ["Neon|Fly|Ride"] = 57.28, ["Mega"] = 42.48, ["Mega|Ride"] = 43.32, ["Mega|Fly|Ride"] = 113.58}},
    ["rbxassetid://12480314681"] = {name = "Malaysian Tapir", prices = {["default"] = 6.57, ["Ride"] = 28.68, ["Neon"] = 90.57, ["Mega"] = 389.17, ["Mega|Ride"] = 454.13, ["Mega|Fly|Ride"] = 622.02}},
    ["rbxassetid://17482380743"] = {name = "Classic Teapot", prices = {["default"] = 3.83, ["Ride"] = 19.69, ["Fly|Ride"] = 196.88, ["Neon"] = 57.23, ["Neon|Ride"] = 142.23, ["Mega"] = 310.94, ["Mega|Ride"] = 339.29, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://14146142724"] = {name = "Mongoose", prices = {["default"] = 2.63, ["Ride"] = 18.33, ["Fly|Ride"] = 422.04, ["Neon"] = 26.24, ["Neon|Ride"] = 212.28, ["Mega"] = 105, ["Mega|Ride"] = 184.71, ["Mega|Fly|Ride"] = 406.88}},
    ["rbxassetid://3181727351"] = {name = "Dog", prices = {["default"] = 2.1, ["Fly"] = 15.72, ["Ride"] = 10.62, ["Neon"] = 2.1, ["Neon|Fly"] = 21.24, ["Neon|Ride"] = 17, ["Neon|Fly|Ride"] = 19.69, ["Mega"] = 11.82, ["Mega|Fly"] = 22.32, ["Mega|Ride"] = 20.61, ["Mega|Fly|Ride"] = 37.25}},
    ["rbxassetid://14267322852"] = {name = "Angelfish", prices = {["default"] = 3.92, ["Neon"] = 10.5, ["Neon|Fly"] = 142.23, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 42.48, ["Mega|Ride"] = 291.38}},
    ["rbxassetid://110130591707207"] = {name = "California Condor", prices = {["default"] = 2.1, ["Ride"] = 31.5, ["Neon"] = 2.1, ["Neon|Fly"] = 30.91, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 78.9, ["Mega"] = 11.82, ["Mega|Ride"] = 45.65, ["Mega|Fly|Ride"] = 71.13}},
    ["rbxassetid://123567499475377"] = {name = "Forest Sprite", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Neon|Fly"] = 42, ["Mega"] = 11.22, ["Mega|Ride"] = 64.32, ["Mega|Fly|Ride"] = 212.31}},
    ["rbxassetid://8663441035"] = {name = "Lunar White Tiger", prices = {["default"] = 2.1, ["Fly"] = 108.94, ["Ride"] = 19.09, ["Fly|Ride"] = 53.82, ["Neon"] = 11.8, ["Neon|Fly"] = 76.91, ["Neon|Ride"] = 28.68, ["Neon|Fly|Ride"] = 106.15, ["Mega"] = 106.76, ["Mega|Ride"] = 169.32, ["Mega|Fly|Ride"] = 216.02}},
    ["rbxassetid://16000498338"] = {name = "Groundhog", prices = {["default"] = 140.42, ["Fly"] = 283.4, ["Ride"] = 140.12, ["Fly|Ride"] = 301.88, ["Neon"] = 772.67, ["Neon|Ride"] = 849.09, ["Neon|Fly|Ride"] = 915.44, ["Mega"] = 8491.72, ["Mega|Fly|Ride"] = 2918.67}},
    ["rbxassetid://73268582142443"] = {name = "Kelp Raider", prices = {["default"] = 2.45, ["Fly|Ride"] = 131.25, ["Neon"] = 6.57, ["Neon|Ride"] = 84.42, ["Mega"] = 32.82, ["Mega|Fly|Ride"] = 405.17}},
    ["rbxassetid://16369178617"] = {name = "Ornate Horned Frog", prices = {["default"] = 7.16, ["Fly"] = 103.68, ["Ride"] = 42, ["Fly|Ride"] = 142.23, ["Neon"] = 19.13, ["Neon|Ride"] = 168, ["Neon|Fly|Ride"] = 63.7, ["Mega"] = 228.86, ["Mega|Ride"] = 699.57, ["Mega|Fly|Ride"] = 457.72}},
    ["rbxassetid://6245080170"] = {name = "Lunar Ox", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 16.2, ["Fly|Ride"] = 48.84, ["Neon"] = 3.92, ["Neon|Fly"] = 43.32, ["Neon|Ride"] = 17.05, ["Neon|Fly|Ride"] = 61.69, ["Mega"] = 62.4, ["Mega|Ride"] = 75.54, ["Mega|Fly|Ride"] = 113.58}},
    ["rbxassetid://92652981666929"] = {name = "Starmite", prices = {["default"] = 2.1, ["Ride"] = 23.42, ["Fly|Ride"] = 123.13, ["Neon"] = 9.17, ["Neon|Fly"] = 42.47, ["Neon|Ride"] = 103.51, ["Mega"] = 52.5, ["Mega|Ride"] = 183.1}},
    ["rbxassetid://9482496753"] = {name = "King Penguin", prices = {["default"] = 2.1, ["Fly"] = 22.31, ["Ride"] = 15.93, ["Fly|Ride"] = 46.72, ["Neon"] = 19.13, ["Neon|Ride"] = 82.72, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 106.16, ["Mega|Ride"] = 129.94, ["Mega|Fly|Ride"] = 254.77}},
    ["rbxassetid://10489161125"] = {name = "Tanuki", prices = {["default"] = 2.63, ["Ride"] = 21, ["Fly|Ride"] = 246.75, ["Neon"] = 63, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 630.45, ["Mega"] = 196.88, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 494.17}},
    ["rbxassetid://7126720060"] = {name = "Wyvern", prices = {["default"] = 2.1, ["Fly"] = 23.63, ["Ride"] = 13.12, ["Fly|Ride"] = 21.29, ["Neon"] = 19.69, ["Neon|Fly"] = 39.34, ["Neon|Ride"] = 25.99, ["Neon|Fly|Ride"] = 53.82, ["Mega"] = 233.63, ["Mega|Ride"] = 405.72, ["Mega|Fly|Ride"] = 211.32}},
    ["rbxassetid://4506925800"] = {name = "Swan", prices = {["default"] = 61.58, ["Fly"] = 91.6, ["Ride"] = 82.69, ["Fly|Ride"] = 113.57, ["Neon"] = 332.7, ["Neon|Fly"] = 394.42, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 393.75, ["Mega|Fly|Ride"] = 1253.99}},
    ["rbxassetid://13621428133"] = {name = "Tortuga de la Isla", prices = {["default"] = 210, ["Fly"] = 318.42, ["Ride"] = 207.73, ["Fly|Ride"] = 249.38, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 1080.31, ["Mega"] = 10614.63, ["Mega|Fly|Ride"] = 3661.73}},
    ["rbxassetid://6684832189"] = {name = "Lamb", prices = {["default"] = 52.5, ["Fly"] = 84, ["Ride"] = 52.5, ["Fly|Ride"] = 103.69, ["Neon"] = 274.32, ["Neon|Ride"] = 261.19, ["Neon|Fly|Ride"] = 295.32, ["Mega|Ride"] = 1144.29, ["Mega|Fly|Ride"] = 1064.8}},
    ["rbxassetid://122365328950491"] = {name = "Blossom Snake", prices = {["default"] = 6.93, ["Ride"] = 37.16, ["Fly|Ride"] = 153.41, ["Neon"] = 15.79, ["Neon|Ride"] = 44.63, ["Mega"] = 153.16, ["Mega|Ride"] = 299.82, ["Mega|Fly|Ride"] = 273.87}},
    ["rbxassetid://14360919997"] = {name = "Toasty Red Panda", prices = {["default"] = 7.88, ["Ride"] = 22.32, ["Fly|Ride"] = 81.38, ["Neon"] = 48.84, ["Neon|Ride"] = 291.38, ["Neon|Fly|Ride"] = 164.07, ["Mega"] = 269.63, ["Mega|Ride"] = 236.25, ["Mega|Fly|Ride"] = 344.14}},
    ["rbxassetid://3181727278"] = {name = "Rabbit", prices = {["default"] = 2.1, ["Fly"] = 31.49, ["Ride"] = 17.07, ["Fly|Ride"] = 36.86, ["Neon"] = 2.1, ["Neon|Ride"] = 27.61, ["Neon|Fly|Ride"] = 42.45, ["Mega"] = 106.36, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 99.8, ["Mega|Fly|Ride"] = 163.8}},
    ["rbxassetid://14782579567"] = {name = "Nightmare Owl", prices = {["default"] = 6.5, ["Fly"] = 21.34, ["Ride"] = 27.57, ["Fly|Ride"] = 103.69, ["Neon"] = 59.06, ["Neon|Ride"] = 89.25, ["Neon|Fly|Ride"] = 69.83, ["Mega"] = 140.13, ["Mega|Ride"] = 183.1, ["Mega|Fly|Ride"] = 280.25}},
    ["rbxassetid://6498256342"] = {name = "Narwhal", prices = {["default"] = 2.1, ["Fly"] = 14.97, ["Ride"] = 19.62, ["Fly|Ride"] = 43.32, ["Neon"] = 17.07, ["Neon|Ride"] = 38.22, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 124.69, ["Mega|Ride"] = 142.25, ["Mega|Fly|Ride"] = 153.7}},
    ["rbxassetid://9227407648"] = {name = "Ibex", prices = {["default"] = 3.93, ["Ride"] = 26.25, ["Fly|Ride"] = 328.13, ["Neon"] = 26.25, ["Neon|Ride"] = 54.28, ["Mega"] = 179.82, ["Mega|Ride"] = 178.35, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://16440727263"] = {name = "Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 28.68, ["Ride"] = 15.74, ["Neon"] = 2.1, ["Neon|Fly"] = 28.68, ["Neon|Ride"] = 16.96, ["Neon|Fly|Ride"] = 71.12, ["Mega"] = 11.54, ["Mega|Ride"] = 27.61, ["Mega|Fly|Ride"] = 85.32}},
    ["rbxassetid://10318106327"] = {name = "Yellow Butterfly", prices = {["default"] = 3.94, ["Fly"] = 27.61, ["Ride"] = 18.38, ["Fly|Ride"] = 49.98, ["Neon"] = 15.75, ["Neon|Fly"] = 71.12, ["Neon|Ride"] = 34.72, ["Neon|Fly|Ride"] = 61.81, ["Mega"] = 103.69, ["Mega|Ride"] = 84.93, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://13894169749"] = {name = "Black Kite", prices = {["default"] = 2.1, ["Fly"] = 31.85, ["Ride"] = 25.19, ["Fly|Ride"] = 112.51, ["Neon"] = 30.19, ["Neon|Fly"] = 68.69, ["Neon|Ride"] = 57.33, ["Neon|Fly|Ride"] = 566.77, ["Mega"] = 91.56, ["Mega|Fly|Ride"] = 271.69}},
    ["rbxassetid://4506925595"] = {name = "Polar Bear", prices = {["default"] = 102.26, ["Fly"] = 127.83, ["Ride"] = 114.86, ["Fly|Ride"] = 157.5, ["Neon"] = 509.45, ["Neon|Fly"] = 526.32, ["Neon|Ride"] = 432.87, ["Neon|Fly|Ride"] = 450.19, ["Mega|Fly|Ride"] = 1835.67}},
    ["rbxassetid://14639006189"] = {name = "Canada Goose", prices = {["default"] = 8.5, ["Neon"] = 45.94, ["Neon|Ride"] = 107.59, ["Neon|Fly|Ride"] = 894.72, ["Mega"] = 287.16, ["Mega|Ride"] = 458.57, ["Mega|Fly|Ride"] = 457.72}},
    ["rbxassetid://5721844402"] = {name = "Triceratops", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 15.75, ["Fly|Ride"] = 49.29, ["Neon"] = 13.11, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 32.82, ["Mega"] = 249.9, ["Mega|Fly|Ride"] = 283.5}},
    ["rbxassetid://83805820117149"] = {name = "Golden Jaguar", prices = {["default"] = 11.82, ["Ride"] = 84, ["Fly|Ride"] = 153.41, ["Neon"] = 59.07, ["Neon|Ride"] = 89.17, ["Neon|Fly|Ride"] = 177.39, ["Mega"] = 439.61, ["Mega|Ride"] = 423.54, ["Mega|Fly|Ride"] = 452.39}},
    ["rbxassetid://13936754497"] = {name = "Pinocchio", prices = {["default"] = 3.92}},
    ["rbxassetid://17059776562"] = {name = "Ankylosaurus", prices = {["default"] = 2.1, ["Ride"] = 21.21, ["Fly|Ride"] = 212.28, ["Neon"] = 99.79, ["Neon|Ride"] = 45.42, ["Neon|Fly|Ride"] = 566.77, ["Mega"] = 268.42, ["Mega|Ride"] = 354.55, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://3181727813"] = {name = "Horse", prices = {["default"] = 31.92, ["Fly"] = 32.82, ["Ride"] = 31.49, ["Fly|Ride"] = 45.94, ["Neon"] = 107.62, ["Neon|Fly"] = 101818.18, ["Neon|Ride"] = 153.36, ["Neon|Fly|Ride"] = 130.48, ["Mega"] = 2122.94, ["Mega|Ride"] = 694.21, ["Mega|Fly|Ride"] = 524.99}},
    ["rbxassetid://101098195340953"] = {name = "Mexican Wolf", prices = {["default"] = 2.1, ["Ride"] = 64.32, ["Neon"] = 2.1, ["Neon|Ride"] = 28.71, ["Neon|Fly|Ride"] = 153.36, ["Mega"] = 24.43, ["Mega|Ride"] = 59.52, ["Mega|Fly|Ride"] = 177.38}},
    ["rbxassetid://13894408663"] = {name = "Seagull", prices = {["default"] = 3.93, ["Fly"] = 26.25, ["Ride"] = 39.38, ["Neon"] = 68.69, ["Neon|Ride"] = 228.89, ["Neon|Fly|Ride"] = 191.94, ["Mega"] = 240.97, ["Mega|Fly"] = 382.2, ["Mega|Ride"] = 180.46, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://6998403532"] = {name = "Sasquatch", prices = {["default"] = 2.1, ["Fly"] = 38.07, ["Ride"] = 15.16, ["Fly|Ride"] = 57.26, ["Neon"] = 15.31, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 28.68, ["Neon|Fly|Ride"] = 71.12, ["Mega"] = 104.74, ["Mega|Ride"] = 127.32, ["Mega|Fly|Ride"] = 196.81}},
    ["rbxassetid://108348392849720"] = {name = "Water Opossum", prices = {["default"] = 2.1, ["Ride"] = 18.38, ["Neon"] = 3.93, ["Neon|Ride"] = 20.98, ["Neon|Fly|Ride"] = 283.4, ["Mega"] = 25.18, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 155.4}},
    ["rbxassetid://11758575705"] = {name = "Moon Rabbit", prices = {["default"] = 26.25, ["Fly"] = 153.41, ["Ride"] = 68.25, ["Neon"] = 196.88, ["Neon|Ride"] = 203.44, ["Neon|Fly|Ride"] = 360.94, ["Mega"] = 746.82, ["Mega|Ride"] = 915.44}},
    ["rbxassetid://15922874831"] = {name = "Roadrunner", prices = {["default"] = 3.92, ["Fly"] = 65.63, ["Ride"] = 27.09, ["Fly|Ride"] = 170.63, ["Neon"] = 17.36, ["Neon|Ride"] = 48.08, ["Mega"] = 190.11, ["Mega|Ride"] = 263.44, ["Mega|Fly|Ride"] = 266.44}},
    ["rbxassetid://6060988175"] = {name = "Snowman", prices = {["default"] = 3.94, ["Fly"] = 92.11, ["Ride"] = 34.13, ["Fly|Ride"] = 44.63, ["Neon"] = 23.62, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 47.25, ["Neon|Fly|Ride"] = 106.05, ["Mega"] = 262.24, ["Mega|Ride"] = 262.38, ["Mega|Fly|Ride"] = 236.66}},
    ["rbxassetid://12720029414"] = {name = "Wood Pigeon", prices = {["default"] = 64.32, ["Fly"] = 433.13, ["Ride"] = 105, ["Fly|Ride"] = 105, ["Neon"] = 354.5, ["Mega|Ride"] = 1755.35, ["Mega|Fly|Ride"] = 1678.69}},
    ["rbxassetid://136340738568203"] = {name = "Mr Whiskerpips", prices = {["default"] = 3.93, ["Ride"] = 32.82, ["Fly|Ride"] = 87.75, ["Neon"] = 31.08, ["Neon|Ride"] = 56.39, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 196.14, ["Mega|Ride"] = 189.27, ["Mega|Fly|Ride"] = 310.28}},
    ["rbxassetid://127204329704553"] = {name = "German Shepherd", prices = {["default"] = 69.77, ["Ride"] = 89.97, ["Fly|Ride"] = 174.92, ["Neon"] = 254.39, ["Neon|Ride"] = 275.63, ["Neon|Fly|Ride"] = 333.27, ["Mega"] = 920.31, ["Mega|Ride"] = 830.17, ["Mega|Fly|Ride"] = 812.44}},
    ["rbxassetid://99868640713300"] = {name = "Puptune", prices = {["default"] = 22.97, ["Ride"] = 45.81, ["Fly|Ride"] = 130.56, ["Neon"] = 61.69, ["Neon|Fly"] = 249.38, ["Neon|Ride"] = 84.92, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 231.53, ["Mega|Ride"] = 271.92, ["Mega|Fly|Ride"] = 360.94}},
    ["rbxassetid://9993276067"] = {name = "2022 Uplift Butterfly", prices = {["default"] = 3.78, ["Fly"] = 39.38, ["Ride"] = 105, ["Fly|Ride"] = 105, ["Neon"] = 113.57, ["Neon|Ride"] = 107.59, ["Neon|Fly|Ride"] = 424.55, ["Mega|Ride"] = 1061.47, ["Mega|Fly|Ride"] = 305.54}},
    ["rbxassetid://136574776317301"] = {name = "Sweetheart Rat", prices = {["default"] = 15.75, ["Ride"] = 45.81, ["Neon"] = 76.71, ["Neon|Ride"] = 101.07, ["Neon|Fly|Ride"] = 281.54, ["Mega"] = 236.25, ["Mega|Ride"] = 259.03, ["Mega|Fly|Ride"] = 379.35}},
    ["rbxassetid://17649489402"] = {name = "Cow Calf", prices = {["default"] = 7.56, ["Fly"] = 65.63, ["Ride"] = 19.67, ["Neon"] = 39.37, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 213.39, ["Mega"] = 229.17, ["Mega|Ride"] = 270.01, ["Mega|Fly|Ride"] = 381.72}},
    ["rbxassetid://77869404304609"] = {name = "Budgie Witch", prices = {["default"] = 2.1, ["Fly"] = 5377.79, ["Fly|Ride"] = 65.63, ["Neon"] = 2.1, ["Neon|Ride"] = 32.82, ["Mega"] = 15.75, ["Mega|Ride"] = 68.66, ["Mega|Fly|Ride"] = 170.63}},
    ["rbxassetid://111676861947081"] = {name = "The Black Dog", prices = {["default"] = 3.83, ["Ride"] = 22.92, ["Neon"] = 8.58, ["Neon|Fly"] = 106.15, ["Neon|Ride"] = 60.52, ["Mega"] = 91.91, ["Mega|Ride"] = 325.89, ["Mega|Fly|Ride"] = 305.54}},
    ["rbxassetid://13104122472"] = {name = "Borhyaena Gigantica", prices = {["default"] = 2.63, ["Neon"] = 19.69, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 305.57, ["Neon|Fly|Ride"] = 211.22, ["Mega"] = 283.42, ["Mega|Ride"] = 283.42}},
    ["rbxassetid://105232492496005"] = {name = "Firefighter Gibbon", prices = {["default"] = 3.68, ["Ride"] = 30.92, ["Neon"] = 18.38, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 92.36, ["Mega|Ride"] = 153.35, ["Mega|Fly|Ride"] = 516.48}},
    ["rbxassetid://3409443514"] = {name = "Elephant", prices = {["default"] = 448.43, ["Fly"] = 551.91, ["Ride"] = 513.19, ["Fly|Ride"] = 538.13, ["Neon"] = 1697.09, ["Neon|Ride"] = 2122.68, ["Neon|Fly|Ride"] = 1443.75, ["Mega|Fly|Ride"] = 5249.99}},
    ["rbxassetid://10137833682"] = {name = "Brown-Chested Pheasant", prices = {["default"] = 6.9, ["Fly"] = 57.22, ["Ride"] = 21, ["Fly|Ride"] = 61.83, ["Neon"] = 30.91, ["Neon|Ride"] = 63.7, ["Mega"] = 139.07, ["Mega|Ride"] = 157.12, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://12490691849"] = {name = "Gecko", prices = {["default"] = 7.8, ["Fly"] = 70.35, ["Ride"] = 28.35, ["Fly|Ride"] = 133.74, ["Neon"] = 62.99, ["Neon|Fly"] = 315, ["Neon|Ride"] = 80.91, ["Neon|Fly|Ride"] = 108.94, ["Mega"] = 283.42, ["Mega|Ride"] = 221.03, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://9913459163"] = {name = "Trapdoor Snail", prices = {["default"] = 2.1, ["Fly"] = 91.88, ["Ride"] = 15.93, ["Fly|Ride"] = 318.42, ["Neon"] = 18.54, ["Mega"] = 153.35, ["Mega|Ride"] = 354.38, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://124413732651376"] = {name = "Gumball Caterpillar", prices = {["default"] = 2.1, ["Fly"] = 31.5, ["Ride"] = 22.95, ["Neon"] = 7.17, ["Neon|Ride"] = 28.86, ["Neon|Fly|Ride"] = 129.29, ["Mega"] = 52.45, ["Mega|Ride"] = 86.52, ["Mega|Fly|Ride"] = 192.05}},
    ["rbxassetid://96107383056013"] = {name = "Gummy Guana", prices = {["default"] = 2.1, ["Ride"] = 19.13, ["Neon"] = 2.46, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 96.59, ["Mega"] = 15.74, ["Mega|Ride"] = 51.19, ["Mega|Fly|Ride"] = 106.44}},
    ["rbxassetid://3261465951"] = {name = "Blue Egg", prices = {["default"] = 1939.03}},
    ["rbxassetid://11245006051"] = {name = "Therapy Dog", prices = {["default"] = 11.7, ["Ride"] = 26.25, ["Neon"] = 48.23, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 144.38, ["Mega"] = 554.54, ["Mega|Ride"] = 313.15, ["Mega|Fly|Ride"] = 354.38}},
    ["rbxassetid://76323474173289"] = {name = "Kelp Crewmate", prices = {["default"] = 2.63, ["Neon"] = 6.57, ["Neon|Ride"] = 51.19, ["Mega"] = 37.17, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 353.73}},
    ["rbxassetid://14978701264"] = {name = "Scarecrow Horse", prices = {["default"] = 2.1, ["Fly"] = 42.47, ["Ride"] = 20.63, ["Fly|Ride"] = 424.55, ["Neon"] = 7.87, ["Neon|Fly"] = 42, ["Neon|Ride"] = 30.91, ["Neon|Fly|Ride"] = 73.5, ["Mega"] = 131.91, ["Mega|Ride"] = 140.44, ["Mega|Fly|Ride"] = 205.94}},
    ["rbxassetid://3409443801"] = {name = "Lion", prices = {["default"] = 372.82, ["Fly"] = 492.48, ["Ride"] = 400.32, ["Fly|Ride"] = 495.58, ["Neon|Ride"] = 1571.07, ["Neon|Fly|Ride"] = 1367.91, ["Mega|Fly|Ride"] = 7345.34}},
    ["rbxassetid://13979014954"] = {name = "Fossa", prices = {["default"] = 6.57, ["Fly"] = 196.88, ["Ride"] = 84.73, ["Fly|Ride"] = 142.23, ["Neon"] = 37.16, ["Neon|Ride"] = 130.19, ["Mega"] = 212.31, ["Mega|Ride"] = 167.05, ["Mega|Fly|Ride"] = 468.13}},
    ["rbxassetid://137886461285917"] = {name = "Angus Cow", prices = {["default"] = 2.1, ["Ride"] = 54.24, ["Fly|Ride"] = 61.83, ["Neon"] = 2.63, ["Neon|Ride"] = 44.65, ["Neon|Fly|Ride"] = 98.42, ["Mega"] = 23.63, ["Mega|Fly"] = 189, ["Mega|Ride"] = 42.42, ["Mega|Fly|Ride"] = 132.75}},
    ["rbxassetid://128343324254978"] = {name = "Blue Cat", prices = {["default"] = 2.1, ["Ride"] = 131.24, ["Neon"] = 3.93, ["Neon|Ride"] = 57.7, ["Neon|Fly|Ride"] = 191.06, ["Mega"] = 18.96, ["Mega|Ride"] = 103.99, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://79274485636628"] = {name = "Indian Flying Fox", prices = {["default"] = 10.48, ["Fly"] = 44.63, ["Ride"] = 20.19, ["Fly|Ride"] = 59.07, ["Neon"] = 66.41, ["Neon|Ride"] = 61.57, ["Neon|Fly|Ride"] = 158.29, ["Mega"] = 274.94, ["Mega|Ride"] = 565.69, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://96039704958671"] = {name = "Singularity Pisces", prices = {["default"] = 6.4, ["Ride"] = 42.47, ["Neon"] = 61.69, ["Neon|Fly|Ride"] = 849.09, ["Mega"] = 301.88, ["Mega|Ride"] = 468.13, ["Mega|Fly|Ride"] = 611.06}},
    ["rbxassetid://12489494348"] = {name = "Komodo Dragon", prices = {["default"] = 2.1, ["Neon"] = 57.26, ["Mega"] = 582.74, ["Mega|Fly|Ride"] = 1220.98}},
    ["rbxassetid://14360919129"] = {name = "Flaming Zebra", prices = {["default"] = 13.12, ["Ride"] = 63, ["Fly|Ride"] = 91.6, ["Neon|Ride"] = 92.12, ["Neon|Fly|Ride"] = 141.68, ["Mega"] = 566.84, ["Mega|Ride"] = 465.94, ["Mega|Fly|Ride"] = 424.6}},
    ["rbxassetid://108242367048842"] = {name = "Honey Badger", prices = {["default"] = 343.74, ["Ride"] = 341.25, ["Fly|Ride"] = 456.78, ["Neon"] = 1829.31, ["Neon|Ride"] = 1313.95, ["Neon|Fly|Ride"] = 1405.69, ["Mega|Fly|Ride"] = 3675}},
    ["rbxassetid://11119262646"] = {name = "Evil Chickatrice", prices = {["default"] = 3.93, ["Fly"] = 39.38, ["Ride"] = 19.69, ["Fly|Ride"] = 236.25, ["Neon"] = 21.24, ["Neon|Ride"] = 94.5, ["Neon|Fly|Ride"] = 184.53, ["Mega"] = 227.16, ["Mega|Ride"] = 209.99, ["Mega|Fly|Ride"] = 304.5}},
    ["rbxassetid://120631772928905"] = {name = "Subzero Scorpion", prices = {["default"] = 5.29, ["Ride"] = 28.88, ["Neon"] = 42.47, ["Mega"] = 228.38, ["Mega|Fly|Ride"] = 840}},
    ["rbxassetid://70394243440806"] = {name = "Ghostly Cat", prices = {["default"] = 7.86, ["Ride"] = 28.68, ["Fly|Ride"] = 228.97, ["Neon"] = 25.13, ["Neon|Fly"] = 42.47, ["Neon|Ride"] = 71.12, ["Mega"] = 131.14, ["Mega|Ride"] = 150.88, ["Mega|Fly|Ride"] = 257.25}},
    ["rbxassetid://108186720416551"] = {name = "Storm Condor", prices = {["default"] = 2.1, ["Ride"] = 29.93, ["Fly|Ride"] = 84.92, ["Neon"] = 6.41, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 142.23, ["Mega"] = 26.63, ["Mega|Fly"] = 107.58, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 305.54}},
    ["rbxassetid://11181152874"] = {name = "Mule", prices = {["default"] = 39.9, ["Ride"] = 57.26, ["Neon"] = 192.94, ["Neon|Ride"] = 189, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 2493.75, ["Mega|Ride"] = 1041.31, ["Mega|Fly|Ride"] = 891.62}},
    ["rbxassetid://94781392732758"] = {name = "Onza", prices = {["default"] = 2.1, ["Ride"] = 78.75, ["Fly|Ride"] = 144.36, ["Neon"] = 7.87, ["Neon|Fly"] = 184.69, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 101.07, ["Mega"] = 40.89, ["Mega|Ride"] = 71.19, ["Mega|Fly|Ride"] = 129.18}},
    ["rbxassetid://102763887893057"] = {name = "Cherub Chipmunk", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 32.82, ["Fly|Ride"] = 45.94, ["Neon"] = 2.6, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 155.76, ["Mega"] = 28.88, ["Mega|Ride"] = 63.56, ["Mega|Fly|Ride"] = 107.58}},
    ["rbxassetid://104845330408668"] = {name = "Icy Porcupine", prices = {["default"] = 2.1, ["Fly"] = 1519.88, ["Ride"] = 71.12, ["Fly|Ride"] = 71.12, ["Neon"] = 11.42, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 61.5, ["Mega|Ride"] = 78.57, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://12597275903"] = {name = "White Sand Dollar", prices = {["default"] = 57.37, ["Fly"] = 99.79, ["Ride"] = 105, ["Fly|Ride"] = 110.25, ["Neon"] = 283.4, ["Neon|Ride"] = 465.94, ["Neon|Fly|Ride"] = 423.49, ["Mega"] = 920.31, ["Mega|Ride"] = 978.37, ["Mega|Fly|Ride"] = 819}},
    ["rbxassetid://9901393350"] = {name = "Irish Water Spaniel", prices = {["default"] = 269.7, ["Ride"] = 355.69, ["Fly|Ride"] = 447.61, ["Neon|Ride"] = 1017.19, ["Neon|Fly|Ride"] = 851.82, ["Mega"] = 12737.57, ["Mega|Fly|Ride"] = 6262.65}},
    ["rbxassetid://128640048014369"] = {name = "River Otter", prices = {["default"] = 2.1, ["Neon"] = 15.61, ["Mega"] = 74.17, ["Mega|Ride"] = 150.22, ["Mega|Fly|Ride"] = 351.3}},
    ["rbxassetid://138984599254588"] = {name = "Tree Sasquatch", prices = {["default"] = 2.59, ["Ride"] = 78.75, ["Neon"] = 10.48, ["Neon|Ride"] = 114.45, ["Mega"] = 57.75, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 301.88}},
    ["rbxassetid://15870220155"] = {name = "Vulture", prices = {["default"] = 2.61, ["Fly"] = 52.5, ["Ride"] = 26.25, ["Fly|Ride"] = 63, ["Neon"] = 48.08, ["Mega"] = 288.1, ["Mega|Ride"] = 210}},
    ["rbxassetid://7734902490"] = {name = "Halloween Black Mummy Cat", prices = {["default"] = 2.1, ["Ride"] = 23.73, ["Neon"] = 3.7, ["Neon|Fly"] = 37.16, ["Neon|Ride"] = 20.61, ["Neon|Fly|Ride"] = 75.55, ["Mega"] = 45.94, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 243.39}},
    ["rbxassetid://116677376014234"] = {name = "Sunflower Friend", prices = {["default"] = 2.1, ["Neon"] = 6.45, ["Mega"] = 18.09, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://13186022212"] = {name = "Grinmoire", prices = {["default"] = 2.1, ["Fly"] = 57.33, ["Ride"] = 20.16, ["Fly|Ride"] = 45.81, ["Neon"] = 3.45, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 28.72, ["Mega|Ride"] = 76.69, ["Mega|Fly|Ride"] = 187.51}},
    ["rbxassetid://11119263014"] = {name = "Chickatrice", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 15.91, ["Fly|Ride"] = 50.13, ["Neon"] = 24.68, ["Neon|Fly"] = 31.5, ["Neon|Ride"] = 30.91, ["Neon|Fly|Ride"] = 94.49, ["Mega"] = 113.81, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 420.1}},
    ["rbxassetid://13104110160"] = {name = "Blue Ringed Octopus", prices = {["default"] = 45.94, ["Fly"] = 70.88, ["Ride"] = 65.63, ["Fly|Ride"] = 212.28, ["Neon"] = 118.13, ["Neon|Ride"] = 199.14, ["Mega"] = 534.66, ["Mega|Fly"] = 410.8, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://16088265753"] = {name = "Flaming Fox", prices = {["default"] = 62.4, ["Fly"] = 91.88, ["Ride"] = 78.75, ["Fly|Ride"] = 135.86, ["Neon"] = 261.84, ["Neon|Ride"] = 388.47, ["Neon|Fly|Ride"] = 369.36, ["Mega"] = 1678.69, ["Mega|Ride"] = 1273.77, ["Mega|Fly|Ride"] = 1296.75}},
    ["rbxassetid://84105347355723"] = {name = "Gibbon", prices = {["default"] = 2.1, ["Fly|Ride"] = 131.25, ["Neon"] = 8.5, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 228.89, ["Mega"] = 26.25, ["Mega|Ride"] = 75.51, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://9543194411"] = {name = "Swordfish", prices = {["default"] = 2.1, ["Fly"] = 33.94, ["Ride"] = 15.96, ["Fly|Ride"] = 35.49, ["Neon"] = 3.77, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 57.26, ["Mega"] = 27.55, ["Mega|Fly"] = 157.5, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 124.69}},
    ["rbxassetid://11706157391"] = {name = "Steppe Lion", prices = {["default"] = 6.57, ["Ride"] = 40.25, ["Neon"] = 71.01, ["Neon|Ride"] = 424.55, ["Mega"] = 377.42, ["Mega|Ride"] = 590.61, ["Mega|Fly|Ride"] = 637.23}},
    ["rbxassetid://18119064023"] = {name = "Bald Eagle", prices = {["default"] = 340.38, ["Fly"] = 249.38, ["Ride"] = 305.66, ["Fly|Ride"] = 308.86, ["Neon|Ride"] = 1273.62, ["Neon|Fly|Ride"] = 1476.34, ["Mega"] = 6227.62, ["Mega|Fly|Ride"] = 5661.86}},
    ["rbxassetid://6060991172"] = {name = "Lynx", prices = {["default"] = 18.19, ["Fly"] = 209.9, ["Ride"] = 62.63, ["Fly|Ride"] = 283.4, ["Neon"] = 114.19, ["Neon|Ride"] = 198.49, ["Neon|Fly|Ride"] = 395.97, ["Mega|Ride"] = 645.54, ["Mega|Fly|Ride"] = 654.94}},
    ["rbxassetid://10614198346"] = {name = "Pomeranian", prices = {["default"] = 2.1, ["Ride"] = 2122.68, ["Neon"] = 4.87, ["Neon|Ride"] = 28.88, ["Mega"] = 63.66, ["Mega|Ride"] = 87.84, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://13663102008"] = {name = "Angler Fish", prices = {["default"] = 2.63, ["Fly"] = 212.28, ["Ride"] = 15.89, ["Neon"] = 109.34, ["Neon|Ride"] = 74.3, ["Mega"] = 283.42, ["Mega|Ride"] = 153.35}},
    ["rbxassetid://5067925193"] = {name = "Toy Monkey", prices = {["default"] = 29.34, ["Fly"] = 258.99, ["Ride"] = 39.35, ["Fly|Ride"] = 57.7, ["Neon"] = 273.83, ["Neon|Ride"] = 270.12, ["Neon|Fly|Ride"] = 227.14, ["Mega"] = 2547.53, ["Mega|Ride"] = 590.63, ["Mega|Fly|Ride"] = 860.86}},
    ["rbxassetid://15698960105"] = {name = "Kookaburra", prices = {["default"] = 64.32, ["Ride"] = 99.73, ["Fly|Ride"] = 130.2, ["Neon"] = 380.63, ["Neon|Ride"] = 396.95, ["Neon|Fly|Ride"] = 367.5, ["Mega"] = 3114.35, ["Mega|Fly|Ride"] = 1967.97}},
    ["rbxassetid://14266900917"] = {name = "Ring-tailed Lemur", prices = {["default"] = 295.32, ["Fly"] = 505.21, ["Ride"] = 262.5, ["Fly|Ride"] = 421.29, ["Neon"] = 1130.37, ["Neon|Ride"] = 803.25, ["Neon|Fly|Ride"] = 957.17, ["Mega"] = 4953.86, ["Mega|Fly|Ride"] = 3084.38}},
    ["rbxassetid://10467419131"] = {name = "Leopard Cat", prices = {["default"] = 7.87, ["Ride"] = 74.82, ["Fly|Ride"] = 65.58, ["Neon"] = 77.41, ["Neon|Ride"] = 87.71, ["Neon|Fly|Ride"] = 142.23, ["Mega"] = 366.19, ["Mega|Ride"] = 374.59, ["Mega|Fly|Ride"] = 392.44}},
    ["rbxassetid://6498256485"] = {name = "Crab", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 15.93, ["Fly|Ride"] = 47.25, ["Neon"] = 6.57, ["Neon|Fly"] = 71.12, ["Neon|Ride"] = 22.91, ["Neon|Fly|Ride"] = 74.82, ["Mega"] = 127.39, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 149.63}},
    ["rbxassetid://5721843587"] = {name = "Glyptodon", prices = {["default"] = 2.63, ["Fly"] = 38.99, ["Ride"] = 21.77, ["Fly|Ride"] = 84, ["Neon"] = 26.17, ["Neon|Ride"] = 31.17, ["Neon|Fly|Ride"] = 96.36, ["Mega"] = 167.21, ["Mega|Ride"] = 147, ["Mega|Fly|Ride"] = 118.13}},
    ["rbxassetid://13979141397"] = {name = "Giant Anteater", prices = {["default"] = 262.5, ["Ride"] = 261.45, ["Fly|Ride"] = 406.88, ["Neon"] = 1312.5, ["Neon|Ride"] = 1399.13, ["Neon|Fly|Ride"] = 1429.63, ["Mega|Fly|Ride"] = 5950.3}},
    ["rbxassetid://109730629255705"] = {name = "Ruddy Duck", prices = {["default"] = 2.1, ["Neon"] = 6.57, ["Neon|Fly|Ride"] = 118125, ["Mega"] = 27.57, ["Mega|Ride"] = 131.56}},
    ["rbxassetid://6498259006"] = {name = "Clownfish", prices = {["default"] = 2.1, ["Fly"] = 21.21, ["Ride"] = 15.94, ["Fly|Ride"] = 37.01, ["Neon"] = 18.69, ["Neon|Ride"] = 37.16, ["Neon|Fly|Ride"] = 113.57, ["Mega"] = 173.76, ["Mega|Ride"] = 153.35, ["Mega|Fly|Ride"] = 218.68}},
    ["rbxassetid://11758569695"] = {name = "Amami Rabbit", prices = {["default"] = 14.44, ["Ride"] = 140.17, ["Neon"] = 104.99, ["Neon|Fly|Ride"] = 298.86, ["Mega"] = 459.38, ["Mega|Ride"] = 467.25, ["Mega|Fly|Ride"] = 458.07}},
    ["rbxassetid://11505509482"] = {name = "Ice Wolf", prices = {["default"] = 61.97, ["Fly"] = 99.79, ["Ride"] = 70.98, ["Fly|Ride"] = 91.6, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 327.48, ["Mega|Fly|Ride"] = 1698.36}},
    ["rbxassetid://9994480266"] = {name = "Royal Palace Spaniel", prices = {["default"] = 25.36, ["Fly"] = 30.19, ["Ride"] = 32.82, ["Fly|Ride"] = 57.33, ["Neon"] = 123.64, ["Neon|Ride"] = 111.57, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 875.44, ["Mega|Ride"] = 424.6, ["Mega|Fly|Ride"] = 379.58}},
    ["rbxassetid://100897154120273"] = {name = "Clumpty", prices = {["default"] = 2.1, ["Ride"] = 57.33, ["Neon"] = 2.1, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 197.65, ["Mega"] = 17.46, ["Mega|Fly|Ride"] = 424.6}},
    ["rbxassetid://11108831285"] = {name = "Ocelot", prices = {["default"] = 2.1, ["Fly"] = 22.97, ["Ride"] = 20.19, ["Neon"] = 2.1, ["Neon|Fly"] = 23.63, ["Neon|Ride"] = 26.24, ["Neon|Fly|Ride"] = 67.13, ["Mega"] = 17.07, ["Mega|Ride"] = 43.95, ["Mega|Fly|Ride"] = 102.68}},
    ["rbxassetid://99323773370664"] = {name = "Dire Wolf", prices = {["default"] = 5.25, ["Ride"] = 41.99, ["Fly|Ride"] = 121.02, ["Neon"] = 14.94, ["Neon|Fly"] = 61.57, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 133.74, ["Mega"] = 95.73, ["Mega|Ride"] = 140.44, ["Mega|Fly|Ride"] = 228.86}},
    ["rbxassetid://17649307413"] = {name = "Mini Pig", prices = {["default"] = 1636.69, ["Ride"] = 1587.32, ["Fly|Ride"] = 1986.83, ["Neon"] = 6792.56, ["Neon|Fly|Ride"] = 4405.98, ["Mega"] = 18257.16, ["Mega|Fly|Ride"] = 13636.88}},
    ["rbxassetid://12720029753"] = {name = "Border Collie", prices = {["default"] = 409.5, ["Fly"] = 595.91, ["Ride"] = 516.18, ["Fly|Ride"] = 551.25, ["Neon|Ride"] = 1575, ["Neon|Fly|Ride"] = 1864.8, ["Mega"] = 13731.44, ["Mega|Fly|Ride"] = 6300}},
    ["rbxassetid://4440866760"] = {name = "Pig", prices = {["default"] = 328.12, ["Fly"] = 472.5, ["Ride"] = 328.13, ["Fly|Ride"] = 407.79, ["Neon"] = 985.69, ["Neon|Ride"] = 656.24, ["Neon|Fly|Ride"] = 695.63, ["Mega|Fly|Ride"] = 2625}},
    ["rbxassetid://4506925854"] = {name = "Arctic Fox", prices = {["default"] = 238.88, ["Fly"] = 308.05, ["Ride"] = 282.43, ["Fly|Ride"] = 359.52, ["Neon"] = 704.02, ["Neon|Fly"] = 3052.08, ["Neon|Ride"] = 735.94, ["Neon|Fly|Ride"] = 681.71, ["Mega|Fly|Ride"] = 2533.47}},
    ["rbxassetid://11758575618"] = {name = "Black Moon Bear", prices = {["default"] = 2.1, ["Fly"] = 39.34, ["Ride"] = 15.75, ["Fly|Ride"] = 59.54, ["Neon"] = 3.93, ["Neon|Ride"] = 25.5, ["Neon|Fly|Ride"] = 60.52, ["Mega"] = 40.37, ["Mega|Ride"] = 68.46, ["Mega|Fly|Ride"] = 164.26}},
    ["rbxassetid://15547272520"] = {name = "Christmas Pudding Pup", prices = {["default"] = 158.82, ["Ride"] = 173.97, ["Fly|Ride"] = 241.5, ["Neon"] = 707.94, ["Neon|Ride"] = 498.75, ["Neon|Fly|Ride"] = 627.64, ["Mega"] = 2406.35, ["Mega|Ride"] = 4670.45, ["Mega|Fly|Ride"] = 2265.17}},
    ["rbxassetid://78519945248690"] = {name = "Zombie Chick", prices = {["default"] = 2.1, ["Fly"] = 183.75, ["Ride"] = 18.38, ["Neon"] = 11.46, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 38.93, ["Neon|Fly|Ride"] = 106.32, ["Mega"] = 114.44, ["Mega|Ride"] = 70.14, ["Mega|Fly|Ride"] = 200.82}},
    ["rbxassetid://10357178561"] = {name = "Ibis", prices = {["default"] = 2.1, ["Fly"] = 20.19, ["Ride"] = 17.19, ["Fly|Ride"] = 42, ["Neon"] = 6.3, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 686.64, ["Mega"] = 142.12, ["Mega|Ride"] = 121.03, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://96759122303055"] = {name = "Clubtail Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Ride"] = 86.63, ["Neon|Fly|Ride"] = 113.57, ["Mega"] = 26.23, ["Mega|Ride"] = 127.39}},
    ["rbxassetid://12778628897"] = {name = "Karate Gorilla", prices = {["default"] = 39.25, ["Ride"] = 66.94, ["Fly|Ride"] = 183.75, ["Neon"] = 214.02, ["Neon|Ride"] = 420, ["Mega"] = 457.72, ["Mega|Ride"] = 775.41, ["Mega|Fly|Ride"] = 849.18}},
    ["rbxassetid://13104121371"] = {name = "Poison Dart Frog", prices = {["default"] = 2.1, ["Fly"] = 65.6, ["Ride"] = 26.25, ["Neon"] = 27.72, ["Neon|Fly|Ride"] = 212.28, ["Mega"] = 105.1, ["Mega|Ride"] = 205.94}},
    ["rbxassetid://71881209536633"] = {name = "Humbug", prices = {["default"] = 2.1, ["Ride"] = 53.82, ["Neon"] = 3.29, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 14.27, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 70.88}},
    ["rbxassetid://11109314958"] = {name = "Ghost Wolf", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 17, ["Fly|Ride"] = 70.98, ["Neon"] = 10.62, ["Neon|Fly"] = 30.91, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 56.11, ["Mega"] = 41.97, ["Mega|Fly"] = 113.48, ["Mega|Ride"] = 63.71, ["Mega|Fly|Ride"] = 137.34}},
    ["rbxassetid://16088267136"] = {name = "Wildfire Hawk", prices = {["default"] = 4.27, ["Fly"] = 57.26, ["Ride"] = 20.77, ["Fly|Ride"] = 55.26, ["Neon"] = 26.8, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 196.69, ["Mega"] = 236.52, ["Mega|Ride"] = 424.6, ["Mega|Fly|Ride"] = 280.25}},
    ["rbxassetid://16898328648"] = {name = "Preppy Capuchin Monkey", prices = {["default"] = 12.38, ["Ride"] = 52.41, ["Neon"] = 115.75, ["Mega"] = 249.38, ["Mega|Ride"] = 795.05}},
    ["rbxassetid://15921713413"] = {name = "Thorny Devil", prices = {["default"] = 2.1, ["Ride"] = 24.7, ["Fly|Ride"] = 113.57, ["Neon"] = 27.69, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 686.64, ["Mega"] = 308.44, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 551.98}},
    ["rbxassetid://16441364976"] = {name = "Gold Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 19.69, ["Fly|Ride"] = 84, ["Neon"] = 3.93, ["Neon|Ride"] = 45.78, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 32.82, ["Mega|Ride"] = 124.69, ["Mega|Fly|Ride"] = 141.75}},
    ["rbxassetid://8077189117"] = {name = "Puffin", prices = {["default"] = 117.99, ["Fly"] = 196.88, ["Ride"] = 170.63, ["Fly|Ride"] = 195.57, ["Neon"] = 722.09, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 877, ["Neon|Fly|Ride"] = 1125.03, ["Mega"] = 8491.72, ["Mega|Fly|Ride"] = 2231.25}},
    ["rbxassetid://8663441120"] = {name = "Lunar Tiger", prices = {["default"] = 2.1, ["Fly"] = 18.32, ["Ride"] = 13.13, ["Fly|Ride"] = 61.69, ["Neon"] = 3.92, ["Neon|Ride"] = 15.89, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 27.57, ["Mega|Ride"] = 38.93, ["Mega|Fly|Ride"] = 118.13}},
    ["rbxassetid://17174216294"] = {name = "Skunk", prices = {["default"] = 3.89, ["Ride"] = 45.32, ["Fly|Ride"] = 131.25, ["Neon"] = 49.88, ["Neon|Ride"] = 127.38, ["Mega"] = 170.63, ["Mega|Ride"] = 276.67, ["Mega|Fly|Ride"] = 728.44}},
    ["rbxassetid://13981141292"] = {name = "Kiwi", prices = {["default"] = 37.7, ["Ride"] = 118.13, ["Neon"] = 212.63, ["Neon|Ride"] = 355.69, ["Neon|Fly|Ride"] = 426.67, ["Mega"] = 682.5, ["Mega|Ride"] = 682.5}},
    ["rbxassetid://3409443617"] = {name = "Meerkat", prices = {["default"] = 152.94, ["Fly"] = 305.66, ["Ride"] = 212, ["Fly|Ride"] = 288.75, ["Neon"] = 847.72, ["Neon|Ride"] = 695.63, ["Neon|Fly|Ride"] = 823.19, ["Mega|Fly|Ride"] = 3437.44}},
    ["rbxassetid://99042906016947"] = {name = "Seafoam Butterfly", prices = {["default"] = 14.33, ["Neon"] = 84, ["Mega"] = 287.44, ["Mega|Ride"] = 406.88, ["Mega|Fly|Ride"] = 708.02}},
    ["rbxassetid://15504847683"] = {name = "Gingerbread Hare", prices = {["default"] = 14.44, ["Fly"] = 57.75, ["Ride"] = 50.61, ["Fly|Ride"] = 424.55, ["Neon"] = 131.23, ["Neon|Ride"] = 240.94, ["Neon|Fly|Ride"] = 231, ["Mega"] = 556.5, ["Mega|Ride"] = 440.52, ["Mega|Fly|Ride"] = 551.98}},
    ["rbxassetid://15302316802"] = {name = "Peppermint Penguin", prices = {["default"] = 917.44, ["Fly"] = 1439.82, ["Ride"] = 1050, ["Fly|Ride"] = 958.13, ["Neon|Ride"] = 4245.35, ["Neon|Fly|Ride"] = 3379.69, ["Mega|Fly|Ride"] = 10610.25}},
    ["rbxassetid://10318106124"] = {name = "Scarlet Butterfly", prices = {["default"] = 9.08, ["Fly"] = 27.49, ["Ride"] = 28.68, ["Fly|Ride"] = 52.5, ["Neon"] = 32.91, ["Neon|Fly"] = 111.57, ["Neon|Ride"] = 61.57, ["Neon|Fly|Ride"] = 171.51, ["Mega"] = 302.54, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 290.67}},
    ["rbxassetid://14145989411"] = {name = "Toy Poodle", prices = {["default"] = 6.57, ["Fly"] = 14040.05, ["Ride"] = 52.5, ["Neon"] = 28.64, ["Neon|Ride"] = 63.7, ["Neon|Fly|Ride"] = 144.74, ["Mega"] = 231.99, ["Mega|Ride"] = 424.6, ["Mega|Fly|Ride"] = 240.97}},
    ["rbxassetid://82833859118891"] = {name = "Snowy Mammoth", prices = {["default"] = 2.1, ["Ride"] = 18.45, ["Fly|Ride"] = 942.38, ["Neon"] = 7.87, ["Neon|Ride"] = 26.33, ["Neon|Fly|Ride"] = 270.66, ["Mega"] = 282.36, ["Mega|Ride"] = 124.38, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://12917346501"] = {name = "Happy Duckling", prices = {["default"] = 11.59, ["Fly"] = 44.45, ["Ride"] = 52.5, ["Fly|Ride"] = 70.88, ["Neon"] = 57.26, ["Neon|Ride"] = 86.58, ["Neon|Fly|Ride"] = 199.5, ["Mega"] = 341.25, ["Mega|Ride"] = 305.54, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://7064993901"] = {name = "2021 Uplift Butterfly", prices = {["default"] = 2.63, ["Fly"] = 52.5, ["Ride"] = 15.74, ["Fly|Ride"] = 44.63, ["Neon"] = 27.57, ["Neon|Fly"] = 111.57, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 131.25, ["Mega|Fly"] = 157.61, ["Mega|Ride"] = 131.14, ["Mega|Fly|Ride"] = 170.63}},
    ["rbxassetid://10926054144"] = {name = "Slug", prices = {["default"] = 2.1, ["Ride"] = 57.38, ["Neon"] = 8.5, ["Neon|Fly"] = 13125, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 57.75, ["Mega"] = 59.07, ["Mega|Ride"] = 131.25}},
    ["rbxassetid://11571113906"] = {name = "Glacier Moth", prices = {["default"] = 139.13, ["Fly"] = 198.49, ["Ride"] = 179, ["Fly|Ride"] = 283.4, ["Neon"] = 806.64, ["Neon|Ride"] = 915.52, ["Neon|Fly|Ride"] = 821.68, ["Mega|Fly|Ride"] = 2972.11}},
    ["rbxassetid://73641371341710"] = {name = "Ice Cube", prices = {["default"] = 2.63, ["Ride"] = 21.77, ["Neon"] = 6.41, ["Neon|Ride"] = 142.23, ["Neon|Fly|Ride"] = 142.23, ["Mega"] = 61.69, ["Mega|Ride"] = 78.83, ["Mega|Fly|Ride"] = 271.21}},
    ["rbxassetid://13077767764"] = {name = "Eel", prices = {["default"] = 3.94, ["Fly"] = 42.47, ["Neon"] = 59.07, ["Neon|Ride"] = 72.19, ["Mega"] = 164.07, ["Mega|Ride"] = 163.7, ["Mega|Fly|Ride"] = 397.69}},
    ["rbxassetid://134995672989153"] = {name = "Hammerhead Shark", prices = {["default"] = 3.56, ["Fly"] = 36.86, ["Ride"] = 18.38, ["Neon"] = 17.14, ["Mega"] = 104.78, ["Mega|Ride"] = 166.06, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://15555939727"] = {name = "Snow Monkey", prices = {["default"] = 98.44, ["Fly"] = 210, ["Ride"] = 157.5, ["Fly|Ride"] = 428.15, ["Neon"] = 311.06, ["Neon|Ride"] = 507.94, ["Neon|Fly|Ride"] = 635.92, ["Mega"] = 2632.45, ["Mega|Ride"] = 1680, ["Mega|Fly|Ride"] = 1640.92}},
    ["rbxassetid://11758575992"] = {name = "Water Rabbit", prices = {["default"] = 33.94, ["Ride"] = 48.91, ["Fly|Ride"] = 99.79, ["Neon"] = 89.25, ["Neon|Ride"] = 183.75, ["Neon|Fly|Ride"] = 367.5, ["Mega"] = 566.84, ["Mega|Ride"] = 564.71, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://90987982535884"] = {name = "Great Pyrenees", prices = {["default"] = 26.25, ["Ride"] = 45.81, ["Neon"] = 85.31, ["Neon|Ride"] = 103.09, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 426.57, ["Mega|Ride"] = 430.5, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://84560154336174"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 23.63, ["Neon"] = 2.1, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 21.88, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 219.19}},
    ["rbxassetid://4506847061"] = {name = "Reindeer", prices = {["default"] = 49.87, ["Fly"] = 94.49, ["Ride"] = 77.44, ["Fly|Ride"] = 157.5, ["Neon"] = 254.73, ["Neon|Fly"] = 266.41, ["Neon|Ride"] = 205.91, ["Neon|Fly|Ride"] = 262.5, ["Mega|Fly|Ride"] = 948.81}},
    ["rbxassetid://98687388677942"] = {name = "Moonpine", prices = {["default"] = 2.1, ["Ride"] = 19.24, ["Neon"] = 4.26, ["Neon|Fly|Ride"] = 588, ["Mega"] = 55.21}},
    ["rbxassetid://11109032702"] = {name = "Green Amazon", prices = {["default"] = 39.38, ["Fly"] = 117.48, ["Ride"] = 36.1, ["Fly|Ride"] = 59.99, ["Neon"] = 36.74, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 142.54, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 380.29}},
    ["rbxassetid://3743730108"] = {name = "Black Panther", prices = {["default"] = 35.44, ["Fly"] = 84.92, ["Ride"] = 76.13, ["Fly|Ride"] = 131.25, ["Neon"] = 254.73, ["Neon|Ride"] = 299.3, ["Neon|Fly|Ride"] = 341.25, ["Mega|Fly|Ride"] = 1033.05}},
    ["rbxassetid://3181727398"] = {name = "Chocolate Labrador", prices = {["default"] = 2.1, ["Fly"] = 15.54, ["Ride"] = 14.44, ["Fly|Ride"] = 47.25, ["Neon"] = 2.1, ["Neon|Fly"] = 27.57, ["Neon|Ride"] = 17.18, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 15.7, ["Mega|Fly"] = 29.76, ["Mega|Ride"] = 28.68, ["Mega|Fly|Ride"] = 74.17}},
    ["rbxassetid://134636987874448"] = {name = "Nebula Snake", prices = {["default"] = 3.94, ["Ride"] = 45.93, ["Fly|Ride"] = 1342.64, ["Neon"] = 14.38, ["Neon|Ride"] = 91.56, ["Neon|Fly|Ride"] = 424.55, ["Mega"] = 169.84, ["Mega|Ride"] = 202.76, ["Mega|Fly|Ride"] = 292.24}},
    ["rbxassetid://13104122150"] = {name = "Hippo", prices = {["default"] = 16.1, ["Ride"] = 45.65, ["Neon"] = 94.5, ["Neon|Ride"] = 305.57, ["Neon|Fly|Ride"] = 347.82, ["Mega"] = 489.08, ["Mega|Ride"] = 402.73, ["Mega|Fly|Ride"] = 598.96}},
    ["rbxassetid://103821295208934"] = {name = "Black Rhino", prices = {["default"] = 2.1, ["Ride"] = 23.34, ["Fly|Ride"] = 212.28, ["Neon"] = 2.1, ["Neon|Ride"] = 19.57, ["Neon|Fly|Ride"] = 77.84, ["Mega"] = 14.25, ["Mega|Ride"] = 42.42, ["Mega|Fly|Ride"] = 313.04}},
    ["rbxassetid://14782580070"] = {name = "Undead Elk", prices = {["default"] = 2.63, ["Fly"] = 210, ["Ride"] = 28.68, ["Fly|Ride"] = 78.75, ["Neon"] = 28.88, ["Neon|Ride"] = 61.69, ["Neon|Fly|Ride"] = 201.68, ["Mega"] = 262.5, ["Mega|Fly"] = 787.5, ["Mega|Ride"] = 305.54, ["Mega|Fly|Ride"] = 326.82}},
    ["rbxassetid://8566683782"] = {name = "Giant Blue Scarab", prices = {["default"] = 15.91, ["Fly"] = 65.63, ["Ride"] = 26.24, ["Fly|Ride"] = 42, ["Neon|Fly|Ride"] = 328.13, ["Mega|Ride"] = 380.63, ["Mega|Fly|Ride"] = 566.84}},
    ["rbxassetid://14850232913"] = {name = "Cute-A-Cabra", prices = {["default"] = 3.94, ["Ride"] = 42.47, ["Fly|Ride"] = 77.7, ["Neon"] = 28.68, ["Neon|Ride"] = 42.47, ["Neon|Fly|Ride"] = 212.28, ["Mega"] = 99.75, ["Mega|Ride"] = 170.63, ["Mega|Fly|Ride"] = 242.1}},
    ["rbxassetid://15508248825"] = {name = "Eggnog Dog", prices = {["default"] = 13.13, ["Fly"] = 2122.68, ["Ride"] = 105, ["Fly|Ride"] = 427.73, ["Neon"] = 73.18, ["Neon|Ride"] = 114.48, ["Neon|Fly|Ride"] = 6103, ["Mega"] = 311.31, ["Mega|Ride"] = 275.63, ["Mega|Fly|Ride"] = 383.33}},
    ["rbxassetid://17822797244"] = {name = "Orange Betta Fish", prices = {["default"] = 2.3, ["Ride"] = 18.24, ["Fly|Ride"] = 196.88, ["Neon"] = 5.25, ["Neon|Ride"] = 39.38, ["Mega"] = 70.88, ["Mega|Ride"] = 47.09, ["Mega|Fly|Ride"] = 203.44}},
    ["rbxassetid://9922274393"] = {name = "Retired Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://103431939950304"] = {name = "Pink Dog", prices = {["default"] = 2.1, ["Fly"] = 61.97, ["Neon"] = 3.92, ["Neon|Fly|Ride"] = 823.97, ["Mega"] = 19.36}},
    ["rbxassetid://15227882502"] = {name = "Christmas Future Egg", prices = {["default"] = 24.94}},
    ["rbxassetid://12597276740"] = {name = "Red Sand Dollar", prices = {["default"] = 60.64, ["Fly"] = 78.75, ["Ride"] = 56.39, ["Fly|Ride"] = 113.57, ["Neon"] = 393.75, ["Neon|Fly|Ride"] = 1061.36, ["Mega|Ride"] = 708.02, ["Mega|Fly|Ride"] = 876.79}},
    ["rbxassetid://136447612467002"] = {name = "Glyptodon Ducky", prices = {["default"] = 2.1, ["Fly|Ride"] = 140.59, ["Neon"] = 2.1, ["Neon|Ride"] = 52.5, ["Mega"] = 21, ["Mega|Fly"] = 118.13, ["Mega|Ride"] = 90.42, ["Mega|Fly|Ride"] = 167.84}},
    ["rbxassetid://101033810950061"] = {name = "Sea Slug", prices = {["default"] = 493.5, ["Ride"] = 594.37, ["Fly|Ride"] = 589.32, ["Neon"] = 4245.35, ["Neon|Fly|Ride"] = 2970.69, ["Mega"] = 16983.41}},
    ["rbxassetid://14353536658"] = {name = "Birthday Butterfly 2023", prices = {["default"] = 10.5, ["Fly"] = 49.88, ["Ride"] = 26.25, ["Fly|Ride"] = 65.63, ["Neon"] = 23.94, ["Neon|Ride"] = 105.09, ["Mega"] = 142.25, ["Mega|Fly|Ride"] = 508.6}},
    ["rbxassetid://9938967851"] = {name = "Tan Chow-Chow", prices = {["default"] = 2.1, ["Fly"] = 91.88, ["Ride"] = 19.69, ["Fly|Ride"] = 40.36, ["Neon"] = 22.32, ["Neon|Ride"] = 29.77, ["Neon|Fly|Ride"] = 124.69, ["Mega"] = 113.71, ["Mega|Ride"] = 130.57, ["Mega|Fly|Ride"] = 225.05}},
    ["rbxassetid://14448124117"] = {name = "Chipmunk", prices = {["default"] = 13.13, ["Ride"] = 57.33, ["Fly|Ride"] = 106.32, ["Neon"] = 72.19, ["Neon|Ride"] = 69.57, ["Neon|Fly|Ride"] = 190, ["Mega"] = 791.86, ["Mega|Ride"] = 326.82, ["Mega|Fly|Ride"] = 459.37}},
    ["rbxassetid://13104108894"] = {name = "Lammergeier", prices = {["default"] = 3.92, ["Fly"] = 33.97, ["Ride"] = 28.95, ["Fly|Ride"] = 131.25, ["Neon"] = 13.13, ["Mega"] = 135.87, ["Mega|Ride"] = 176.24, ["Mega|Fly|Ride"] = 708.75}},
    ["rbxassetid://14446659851"] = {name = "Raccoon", prices = {["default"] = 7.87, ["Ride"] = 49.88, ["Fly|Ride"] = 157.5, ["Neon"] = 82.71, ["Neon|Fly"] = 28162.53, ["Neon|Ride"] = 52.5, ["Mega"] = 366.98, ["Mega|Ride"] = 354.55, ["Mega|Fly|Ride"] = 611.06}},
    ["rbxassetid://84477079324217"] = {name = "Peachick", prices = {["default"] = 3.93, ["Fly"] = 105, ["Ride"] = 28.68, ["Fly|Ride"] = 59.07, ["Neon"] = 18.52, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 183.11, ["Mega"] = 115.5, ["Mega|Fly"] = 422.48, ["Mega|Ride"] = 202.55, ["Mega|Fly|Ride"] = 269.63}},
    ["rbxassetid://9718162456"] = {name = "Donkey", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 15.89, ["Fly|Ride"] = 34.13, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 17.18, ["Neon|Fly|Ride"] = 42, ["Mega"] = 11.32, ["Mega|Fly"] = 61.98}},
    ["rbxassetid://93800993117604"] = {name = "Love Bird", prices = {["default"] = 15.74, ["Fly"] = 68.71, ["Ride"] = 26.25, ["Fly|Ride"] = 57.33, ["Neon"] = 22.91, ["Neon|Fly"] = 382.25, ["Neon|Ride"] = 60.01, ["Neon|Fly|Ride"] = 194.25, ["Mega"] = 142.62, ["Mega|Ride"] = 176.24, ["Mega|Fly|Ride"] = 195.57}},
    ["rbxassetid://13665143675"] = {name = "Lion Cub", prices = {["default"] = 262.29, ["Fly"] = 326.55, ["Ride"] = 291.38, ["Fly|Ride"] = 450.02, ["Neon"] = 1379.75, ["Neon|Ride"] = 1050, ["Neon|Fly|Ride"] = 1163.25, ["Mega|Fly|Ride"] = 3967.34}},
    ["rbxassetid://13883284001"] = {name = "Ice Cream Hermit Crab", prices = {["default"] = 87.94, ["Ride"] = 114.5, ["Fly|Ride"] = 283.4, ["Neon"] = 393.75, ["Neon|Ride"] = 794.21, ["Neon|Fly|Ride"] = 625.83, ["Mega"] = 4245.87, ["Mega|Ride"] = 3360, ["Mega|Fly|Ride"] = 2122.94}},
    ["rbxassetid://8938701212"] = {name = "Woodpecker", prices = {["default"] = 2.1, ["Fly"] = 40.16, ["Ride"] = 17.07, ["Fly|Ride"] = 39.37, ["Neon"] = 13.13, ["Neon|Fly"] = 23.63, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 65.63, ["Mega|Fly"] = 211.25, ["Mega|Ride"] = 153.35, ["Mega|Fly|Ride"] = 157.12}},
    ["rbxassetid://4800190034"] = {name = "Toucan", prices = {["default"] = 2.1, ["Fly"] = 18.38, ["Ride"] = 15.63, ["Fly|Ride"] = 26.25, ["Neon"] = 4.6, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 17.32, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 59.26, ["Mega|Fly"] = 153.35, ["Mega|Ride"] = 72.19, ["Mega|Fly|Ride"] = 158.82}},
    ["rbxassetid://15886122789"] = {name = "Deathstalker Scorpion", prices = {["default"] = 2.1, ["Ride"] = 22.32, ["Fly|Ride"] = 98.44, ["Neon"] = 39.38, ["Mega"] = 1132.6, ["Mega|Ride"] = 105}},
    ["rbxassetid://12139402705"] = {name = "Sheeeeep", prices = {["default"] = 216.57, ["Fly"] = 297.65, ["Ride"] = 196.88, ["Fly|Ride"] = 236.25, ["Neon|Ride"] = 1290.6, ["Neon|Fly|Ride"] = 1322.44, ["Mega|Fly|Ride"] = 4730.5}},
    ["rbxassetid://7126720389"] = {name = "Hydra", prices = {["default"] = 2.1, ["Fly"] = 18.34, ["Ride"] = 15.75, ["Fly|Ride"] = 26.59, ["Neon"] = 10.5, ["Neon|Fly"] = 153.36, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 61.1, ["Mega"] = 199.13, ["Mega|Ride"] = 142.53, ["Mega|Fly|Ride"] = 244.89}},
    ["rbxassetid://17662289865"] = {name = "Punk Pony", prices = {["default"] = 4.61, ["Ride"] = 42.47, ["Fly|Ride"] = 212.28, ["Neon"] = 18.38, ["Neon|Ride"] = 56.7, ["Mega"] = 108.36, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 229.5}},
    ["rbxassetid://84009422958505"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 144.38, ["Ride"] = 91.87, ["Neon"] = 2.63, ["Neon|Ride"] = 65.63, ["Mega"] = 42.68, ["Mega|Ride"] = 65.83}},
    ["rbxassetid://9473352533"] = {name = "Space Whale", prices = {["default"] = 20.23, ["Fly"] = 54.95, ["Ride"] = 22.92, ["Fly|Ride"] = 142.23, ["Neon"] = 105, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 157.1, ["Mega"] = 397, ["Mega|Ride"] = 501.38, ["Mega|Fly|Ride"] = 597.19}},
    ["rbxassetid://71528203783155"] = {name = "Pupcake", prices = {["default"] = 37.88, ["Ride"] = 81.76, ["Fly|Ride"] = 210, ["Neon"] = 103.69, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 317.5, ["Mega"] = 385.88, ["Mega|Fly"] = 2229.09, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 523.69}},
    ["rbxassetid://4440867010"] = {name = "Drake", prices = {["default"] = 27.43, ["Fly"] = 153.41, ["Ride"] = 39.38, ["Fly|Ride"] = 80.21, ["Neon"] = 127.31, ["Neon|Fly"] = 290.07, ["Neon|Ride"] = 210.16, ["Neon|Fly|Ride"] = 154.72, ["Mega"] = 982.93, ["Mega|Ride"] = 945, ["Mega|Fly|Ride"] = 763.26}},
    ["rbxassetid://9708962205"] = {name = "Parakeet", prices = {["default"] = 2.1, ["Ride"] = 15.74, ["Fly|Ride"] = 42, ["Neon"] = 2.1, ["Neon|Fly"] = 19.69, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 65.82, ["Mega"] = 15.69, ["Mega|Ride"] = 33.66, ["Mega|Fly|Ride"] = 144.37}},
    ["rbxassetid://4883302468"] = {name = "Shrew", prices = {["default"] = 174.57, ["Fly"] = 283.4, ["Ride"] = 192.94, ["Fly|Ride"] = 247.16, ["Neon"] = 755.68, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 920.7, ["Mega|Fly|Ride"] = 2887.5}},
    ["rbxassetid://11507151679"] = {name = "Irish Elk", prices = {["default"] = 8.97, ["Fly"] = 65.63, ["Ride"] = 39.38, ["Fly|Ride"] = 105.09, ["Neon"] = 71.7, ["Neon|Ride"] = 114.84, ["Mega"] = 457.72, ["Mega|Ride"] = 419.99, ["Mega|Fly|Ride"] = 470.61}},
    ["rbxassetid://17163957321"] = {name = "Blue Jay", prices = {["default"] = 2.1, ["Fly"] = 16, ["Ride"] = 19.69, ["Fly|Ride"] = 39.38, ["Neon"] = 7.88, ["Mega"] = 61.69, ["Mega|Fly"] = 111.57, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 144.82}},
    ["rbxassetid://8705079225"] = {name = "Abyssinian Cat", prices = {["default"] = 2.1, ["Fly"] = 28.68, ["Ride"] = 17.07, ["Fly|Ride"] = 42.47, ["Neon"] = 2.1, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 59.1, ["Mega"] = 15.74, ["Mega|Fly"] = 113.58, ["Mega|Ride"] = 28.88, ["Mega|Fly|Ride"] = 124.61}},
    ["rbxassetid://17059483392"] = {name = "Velociraptor", prices = {["default"] = 2.43, ["Ride"] = 27.57, ["Fly|Ride"] = 141.91, ["Neon"] = 17.33, ["Neon|Ride"] = 27.48, ["Neon|Fly|Ride"] = 113.96, ["Mega"] = 72.19, ["Mega|Ride"] = 141.75, ["Mega|Fly|Ride"] = 169.84}},
    ["rbxassetid://16548686870"] = {name = "Hamster", prices = {["default"] = 9.09, ["Fly"] = 45.65, ["Ride"] = 28.68, ["Fly|Ride"] = 65.58, ["Neon"] = 34.64, ["Neon|Ride"] = 53.82, ["Neon|Fly|Ride"] = 106.15, ["Mega"] = 326.1, ["Mega|Ride"] = 231, ["Mega|Fly|Ride"] = 327.8}},
    ["rbxassetid://13883285383"] = {name = "Castle Hermit Crab", prices = {["default"] = 5.92, ["Neon"] = 42.42, ["Neon|Ride"] = 84, ["Neon|Fly|Ride"] = 169.83, ["Mega"] = 183.75, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 296.63}},
    ["rbxassetid://82240382561696"] = {name = "Cocoadile", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 78.7, ["Mega"] = 15.74, ["Mega|Ride"] = 76.13, ["Mega|Fly|Ride"] = 158.87}},
    ["rbxassetid://74702714943302"] = {name = "Grave Owl", prices = {["default"] = 7.88, ["Ride"] = 38.94, ["Fly|Ride"] = 95.53, ["Neon"] = 17.07, ["Neon|Ride"] = 38.74, ["Neon|Fly|Ride"] = 117.83, ["Mega"] = 209.88, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 227.16}},
    ["rbxassetid://97556530589327"] = {name = "Bison", prices = {["default"] = 2.1, ["Fly"] = 42.47, ["Ride"] = 210, ["Neon"] = 3.93, ["Neon|Ride"] = 53.81, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 21, ["Mega|Ride"] = 50.75, ["Mega|Fly|Ride"] = 154.61}},
    ["rbxassetid://11694855214"] = {name = "Shetland Pony Dark Brown", prices = {["default"] = 2.1, ["Fly"] = 26.24, ["Ride"] = 15.59, ["Neon"] = 5.25, ["Neon|Ride"] = 25.19, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 78.57, ["Mega|Ride"] = 62.79, ["Mega|Fly|Ride"] = 114.16}},
    ["rbxassetid://14398823196"] = {name = "Alpaca", prices = {["default"] = 1181.25, ["Ride"] = 1181.25, ["Fly|Ride"] = 1424.07, ["Neon|Fly|Ride"] = 4987.5, ["Mega|Fly|Ride"] = 15910.13}},
    ["rbxassetid://5721843716"] = {name = "Pterodactyl", prices = {["default"] = 2.1, ["Fly"] = 23.63, ["Ride"] = 16.69, ["Fly|Ride"] = 42.49, ["Neon"] = 22.32, ["Neon|Ride"] = 30.91, ["Neon|Fly|Ride"] = 68.82, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://82057257613990"] = {name = "Unicorn Ducky", prices = {["default"] = 2.1, ["Ride"] = 57.75, ["Neon"] = 9.19, ["Neon|Ride"] = 63.7, ["Mega"] = 40.42, ["Mega|Fly"] = 315, ["Mega|Ride"] = 149.63, ["Mega|Fly|Ride"] = 301.88}},
    ["rbxassetid://4708551366"] = {name = "Frog", prices = {["default"] = 7.76, ["Fly"] = 42.47, ["Ride"] = 21.19, ["Fly|Ride"] = 44.26, ["Neon"] = 142.23, ["Neon|Ride"] = 33.07, ["Neon|Fly|Ride"] = 106.15, ["Mega|Ride"] = 832.13, ["Mega|Fly|Ride"] = 301.88}},
    ["rbxassetid://4800189682"] = {name = "Starfish", prices = {["default"] = 2.1, ["Fly"] = 85.05, ["Ride"] = 15.72, ["Fly|Ride"] = 32.82, ["Neon"] = 6.56, ["Neon|Fly"] = 52.5, ["Neon|Ride"] = 20.55, ["Neon|Fly|Ride"] = 62.98, ["Mega"] = 43.84, ["Mega|Ride"] = 83.68, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://16736753854"] = {name = "Candy Cane Snail", prices = {["default"] = 62.99, ["Fly"] = 142.23, ["Ride"] = 120.2, ["Fly|Ride"] = 131.25, ["Neon"] = 262.5, ["Neon|Ride"] = 262.5, ["Mega"] = 978.37, ["Mega|Ride"] = 774.38, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://10393730410"] = {name = "Orca", prices = {["default"] = 2.1, ["Fly"] = 17.19, ["Ride"] = 16.9, ["Neon"] = 6.24, ["Neon|Ride"] = 27.61, ["Mega"] = 49.46, ["Mega|Ride"] = 93.19, ["Mega|Fly|Ride"] = 280.88}},
    ["rbxassetid://111642509798043"] = {name = "Toxic Kaijunior", prices = {["default"] = 2.1, ["Fly"] = 72.7, ["Ride"] = 17.3, ["Fly|Ride"] = 31.06, ["Neon"] = 10.35, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 87.87, ["Mega|Ride"] = 108.72, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://14146181621"] = {name = "Tawny Frogmouth", prices = {["default"] = 2.1, ["Ride"] = 131.24, ["Fly|Ride"] = 65.85, ["Neon"] = 17.07, ["Neon|Fly"] = 61.81, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 105.09, ["Mega"] = 96.6, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 142.25}},
    ["rbxassetid://9474010501"] = {name = "Ribbon Seal", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 15.12, ["Fly|Ride"] = 68.71, ["Neon"] = 3.86, ["Neon|Ride"] = 20.82, ["Neon|Fly|Ride"] = 64.2, ["Mega"] = 26.17, ["Mega|Fly"] = 424.6, ["Mega|Ride"] = 53.09, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://6776872152"] = {name = "Red Squirrel", prices = {["default"] = 12.58, ["Fly"] = 21.21, ["Ride"] = 24.43, ["Fly|Ride"] = 41.41, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 143.84, ["Mega"] = 354.55, ["Mega|Ride"] = 295.82, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://84140820920420"] = {name = "Siamese Cat", prices = {["default"] = 794.07, ["Ride"] = 876.31, ["Fly|Ride"] = 984.38, ["Neon"] = 2100, ["Neon|Ride"] = 2034.38, ["Neon|Fly|Ride"] = 2068.49, ["Mega"] = 10680.78, ["Mega|Fly|Ride"] = 5722.5}},
    ["rbxassetid://3181727773"] = {name = "Bunny", prices = {["default"] = 2.1, ["Fly"] = 16.86, ["Ride"] = 16.35, ["Fly|Ride"] = 38.22, ["Neon"] = 3.93, ["Neon|Fly"] = 37.16, ["Neon|Ride"] = 17, ["Neon|Fly|Ride"] = 56.37, ["Mega"] = 35.44, ["Mega|Ride"] = 49.88, ["Mega|Fly|Ride"] = 115.5}},
    ["rbxassetid://17120012859"] = {name = "Praying Mantis", prices = {["default"] = 6.19, ["Fly|Ride"] = 116.82, ["Neon"] = 31.26, ["Neon|Fly"] = 305.57, ["Neon|Ride"] = 142.23, ["Neon|Fly|Ride"] = 424.55, ["Mega"] = 261.13, ["Mega|Ride"] = 197.61, ["Mega|Fly|Ride"] = 400}},
    ["rbxassetid://4440866528"] = {name = "Turkey", prices = {["default"] = 53.24, ["Fly"] = 99.79, ["Ride"] = 76.43, ["Fly|Ride"] = 127.63, ["Neon"] = 468.06, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 382.1, ["Mega"] = 2899.64, ["Mega|Fly|Ride"] = 1800.26}},
    ["rbxassetid://9287841987"] = {name = "Black Springer Spaniel", prices = {["default"] = 43.26, ["Fly"] = 113.55, ["Ride"] = 78.75, ["Fly|Ride"] = 105, ["Neon"] = 138.55, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 169.83, ["Mega"] = 771.7, ["Mega|Ride"] = 763.26, ["Mega|Fly|Ride"] = 710.18}},
    ["rbxassetid://87613898139280"] = {name = "Ranger Beaver", prices = {["default"] = 19.69, ["Fly|Ride"] = 142.23, ["Neon"] = 39.38, ["Neon|Ride"] = 66.94, ["Neon|Fly|Ride"] = 140.12, ["Mega"] = 325.89, ["Mega|Ride"] = 283.74, ["Mega|Fly|Ride"] = 436.91}},
    ["rbxassetid://88389663444803"] = {name = "Mirai Moth", prices = {["default"] = 40.44, ["Fly"] = 66.45, ["Ride"] = 65.63, ["Neon"] = 76.83, ["Neon|Ride"] = 86.08, ["Neon|Fly|Ride"] = 170.04, ["Mega"] = 249.38, ["Mega|Ride"] = 339.68, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://128469688002747"] = {name = "Moonlight Moth", prices = {["default"] = 53.32, ["Fly"] = 262.5, ["Neon"] = 178.33, ["Neon|Ride"] = 300.99, ["Neon|Fly|Ride"] = 716.62, ["Mega"] = 565.3, ["Mega|Ride"] = 577.5, ["Mega|Fly|Ride"] = 658.12}},
    ["rbxassetid://13936753561"] = {name = "Dylan", prices = {["default"] = 10.61}},
    ["rbxassetid://10606175827"] = {name = "Koi Carp", prices = {["default"] = 15.74, ["Ride"] = 20.31, ["Fly|Ride"] = 65.63, ["Neon"] = 26.25, ["Neon|Ride"] = 45.78, ["Neon|Fly|Ride"] = 493.5, ["Mega"] = 157.5, ["Mega|Ride"] = 128.63, ["Mega|Fly|Ride"] = 245.47}},
    ["rbxassetid://84529929751558"] = {name = "Old King Coal", prices = {["default"] = 3.78, ["Ride"] = 20.63, ["Neon"] = 57.33, ["Mega"] = 854.8, ["Mega|Fly|Ride"] = 849.18}},
    ["rbxassetid://11706110842"] = {name = "Snowball Pet", prices = {["default"] = 38.85, ["Fly"] = 423.49, ["Ride"] = 51.19, ["Fly|Ride"] = 95.53, ["Neon"] = 198.19, ["Neon|Fly"] = 191.06, ["Neon|Ride"] = 157.34, ["Neon|Fly|Ride"] = 199.5, ["Mega|Ride"] = 563.33, ["Mega|Fly|Ride"] = 557.82}},
    ["rbxassetid://6404812664"] = {name = "Ladybug", prices = {["default"] = 3.94, ["Fly"] = 19.69, ["Ride"] = 16.62, ["Fly|Ride"] = 41.29, ["Neon"] = 10.49, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 28.68, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 137.32, ["Mega|Ride"] = 162.75, ["Mega|Fly|Ride"] = 228.86}},
    ["rbxassetid://95046891836017"] = {name = "Clover Cow", prices = {["default"] = 3.81, ["Fly"] = 71.12, ["Ride"] = 28.68, ["Fly|Ride"] = 81.38, ["Neon"] = 15.63, ["Neon|Ride"] = 37.68, ["Neon|Fly|Ride"] = 107.59, ["Mega"] = 95.08, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 207.69}},
    ["rbxassetid://123759251940984"] = {name = "Oakee Knight", prices = {["default"] = 2.1, ["Neon"] = 4.85, ["Neon|Ride"] = 42.47, ["Mega"] = 22.71}},
    ["rbxassetid://9287842106"] = {name = "Brown Springer Spaniel", prices = {["default"] = 43.32, ["Ride"] = 56.86, ["Fly|Ride"] = 351.45, ["Neon"] = 127.38, ["Neon|Ride"] = 142.23, ["Neon|Fly|Ride"] = 142.23, ["Mega"] = 564.38, ["Mega|Ride"] = 572.23, ["Mega|Fly|Ride"] = 577.5}},
    ["rbxassetid://83890934284839"] = {name = "Zeopod", prices = {["default"] = 2.1, ["Fly"] = 126.04, ["Ride"] = 27.57, ["Neon"] = 4.25, ["Neon|Fly"] = 145.69, ["Mega"] = 76.69}},
    ["rbxassetid://107096792267421"] = {name = "General Sheepdog", prices = {["default"] = 3.94, ["Ride"] = 69.55, ["Neon"] = 38.07, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 297.19, ["Mega"] = 288.75, ["Mega|Ride"] = 485.63, ["Mega|Fly|Ride"] = 424.6}},
    ["rbxassetid://5721844511"] = {name = "Woolly Mammoth", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 15.73, ["Fly|Ride"] = 44.63, ["Neon"] = 15.74, ["Neon|Ride"] = 40.69, ["Neon|Fly|Ride"] = 93.19, ["Mega|Ride"] = 169.84, ["Mega|Fly|Ride"] = 206.07}},
    ["rbxassetid://8143039445"] = {name = "Summer Walrus", prices = {["default"] = 2.63, ["Fly"] = 52.5, ["Ride"] = 22.92, ["Neon"] = 78.75, ["Neon|Ride"] = 424.55, ["Neon|Fly|Ride"] = 258.64, ["Mega"] = 210, ["Mega|Ride"] = 191.08, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://136696735147963"] = {name = "Chilling Spider", prices = {["default"] = 2.1, ["Neon"] = 13.12, ["Neon|Ride"] = 110.44, ["Mega"] = 157.12, ["Mega|Ride"] = 261.85}},
    ["rbxassetid://133768672320906"] = {name = "Catte", prices = {["default"] = 26.23, ["Ride"] = 65.62, ["Fly|Ride"] = 248.07, ["Neon"] = 126, ["Neon|Ride"] = 153.36, ["Mega"] = 566.84, ["Mega|Ride"] = 564.71, ["Mega|Fly|Ride"] = 638.67}},
    ["rbxassetid://12139319231"] = {name = "Feesh", prices = {["default"] = 15.94, ["Ride"] = 36.1, ["Neon"] = 113.57, ["Neon|Ride"] = 142.74, ["Neon|Fly|Ride"] = 283.4, ["Mega"] = 990.94, ["Mega|Ride"] = 656.25}},
    ["rbxassetid://13685039170"] = {name = "Lobster", prices = {["default"] = 12.69, ["Ride"] = 65.63, ["Neon"] = 64.11, ["Mega"] = 431.82, ["Mega|Ride"] = 451.7, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://87668315398037"] = {name = "Mecha R4BBIT", prices = {["default"] = 106.38, ["Ride"] = 71.12, ["Fly|Ride"] = 210, ["Neon"] = 135.29, ["Neon|Ride"] = 787.5, ["Mega"] = 452.55, ["Mega|Ride"] = 468.13, ["Mega|Fly|Ride"] = 1046.73}},
    ["rbxassetid://120262676323297"] = {name = "Kelp Hunter", prices = {["default"] = 3.42, ["Ride"] = 127.38, ["Neon"] = 11.59, ["Mega"] = 157.5, ["Mega|Ride"] = 325.89}},
    ["rbxassetid://12403864254"] = {name = "Gorilla", prices = {["default"] = 2.1, ["Fly"] = 23.63, ["Ride"] = 17.64, ["Fly|Ride"] = 39.37, ["Neon"] = 3.82, ["Neon|Fly"] = 37.16, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 137.81, ["Mega"] = 34.31, ["Mega|Ride"] = 36.75, ["Mega|Fly|Ride"] = 169.84}},
    ["rbxassetid://124908510040897"] = {name = "Mistletroll", prices = {["default"] = 2.98, ["Ride"] = 26.25, ["Neon"] = 19.69, ["Neon|Ride"] = 40.3, ["Neon|Fly|Ride"] = 305.57, ["Mega"] = 115.77, ["Mega|Ride"] = 130.15, ["Mega|Fly|Ride"] = 212.31}},
    ["rbxassetid://11189235896"] = {name = "Persian Cat", prices = {["default"] = 2.1, ["Ride"] = 15.93, ["Fly|Ride"] = 84, ["Neon"] = 4.68, ["Neon|Ride"] = 21.83, ["Neon|Fly|Ride"] = 70.88, ["Mega"] = 30.17, ["Mega|Ride"] = 61.81, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://14457148635"] = {name = "Magma Snail", prices = {["default"] = 2.1, ["Ride"] = 54.96, ["Fly|Ride"] = 118.13, ["Neon"] = 14.44, ["Neon|Ride"] = 42.47, ["Neon|Fly|Ride"] = 142.23, ["Mega"] = 113.58, ["Mega|Ride"] = 150.94, ["Mega|Fly|Ride"] = 297.52}},
    ["rbxassetid://11694853423"] = {name = "Shetland Pony White", prices = {["default"] = 4.25, ["Ride"] = 21.3, ["Fly|Ride"] = 141.75, ["Neon"] = 33.97, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 211.22, ["Mega"] = 457.72, ["Mega|Ride"] = 424.6, ["Mega|Fly|Ride"] = 419.29}},
    ["rbxassetid://4621220568"] = {name = "Rat", prices = {["default"] = 4.81, ["Ride"] = 24.04, ["Neon"] = 15.75, ["Neon|Fly"] = 105.69, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 78.59, ["Mega"] = 225.44, ["Mega|Ride"] = 249.37, ["Mega|Fly|Ride"] = 318.11}},
    ["rbxassetid://8938702150"] = {name = "Pine Marten", prices = {["default"] = 2.1, ["Fly"] = 33.71, ["Ride"] = 16.02, ["Fly|Ride"] = 59.07, ["Neon"] = 9.19, ["Neon|Ride"] = 52.65, ["Neon|Fly|Ride"] = 72.19, ["Mega"] = 166.69, ["Mega|Ride"] = 636.89, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://120359009390464"] = {name = "Turtle Doves", prices = {["default"] = 3.93, ["Ride"] = 40.08, ["Neon"] = 12.59, ["Neon|Fly"] = 437.07, ["Neon|Ride"] = 64.32, ["Neon|Fly|Ride"] = 106.15, ["Mega"] = 43.75, ["Mega|Fly"] = 354.94, ["Mega|Ride"] = 85.24, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://71032455578324"] = {name = "Chihuahua", prices = {["default"] = 2.63, ["Ride"] = 61.69, ["Fly|Ride"] = 152.84, ["Neon"] = 64.05, ["Neon|Ride"] = 163.73, ["Neon|Fly|Ride"] = 291.38, ["Mega"] = 241.5, ["Mega|Ride"] = 360.94, ["Mega|Fly|Ride"] = 392.44}},
    ["rbxassetid://11505487641"] = {name = "Ram", prices = {["default"] = 52.37, ["Ride"] = 76.71, ["Fly|Ride"] = 196.88, ["Neon"] = 209.97, ["Neon|Ride"] = 259.8, ["Neon|Fly|Ride"] = 284.82, ["Mega"] = 2547.53, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 915.54}},
    ["rbxassetid://117821626163847"] = {name = "Chanekeh", prices = {["default"] = 2.1, ["Ride"] = 28.68, ["Neon"] = 3.94, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 31.49, ["Mega"] = 27.61, ["Mega|Fly"] = 84.93, ["Mega|Ride"] = 71.14, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://14266737982"] = {name = "Cassowary", prices = {["default"] = 19.69, ["Neon"] = 69.57, ["Mega"] = 508.6, ["Mega|Ride"] = 454.32, ["Mega|Fly|Ride"] = 424.6}},
    ["rbxassetid://13693650831"] = {name = "Leopard Shark", prices = {["default"] = 39.22, ["Ride"] = 82.9, ["Fly|Ride"] = 1039.06, ["Neon"] = 273, ["Neon|Ride"] = 354.5, ["Neon|Fly|Ride"] = 721.88, ["Mega|Ride"] = 994.45, ["Mega|Fly|Ride"] = 1131.35}},
    ["rbxassetid://100909868233186"] = {name = "Kappakid", prices = {["default"] = 8.08, ["Fly"] = 190.32, ["Ride"] = 28.3, ["Fly|Ride"] = 89.25, ["Neon"] = 35.44, ["Neon|Ride"] = 185.18, ["Mega"] = 174.25, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 308.44}},
    ["rbxassetid://127061844219486"] = {name = "Patchy Bear", prices = {["default"] = 2.1, ["Fly"] = 157.5, ["Ride"] = 20.63, ["Fly|Ride"] = 49.88, ["Neon"] = 2.63, ["Neon|Ride"] = 16.89, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 26.25, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 111.72}},
    ["rbxassetid://6998402749"] = {name = "Merhorse", prices = {["default"] = 2.1, ["Fly"] = 23.63, ["Ride"] = 21.24, ["Fly|Ride"] = 31.14, ["Neon"] = 7.88, ["Neon|Fly"] = 71.12, ["Neon|Ride"] = 34.35, ["Neon|Fly|Ride"] = 85.32, ["Mega|Ride"] = 212.31, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://3181727196"] = {name = "Beaver", prices = {["default"] = 2.1, ["Fly"] = 14.7, ["Ride"] = 15.81, ["Fly|Ride"] = 43.19, ["Neon"] = 2.1, ["Neon|Fly"] = 91.56, ["Neon|Ride"] = 21.76, ["Neon|Fly|Ride"] = 42, ["Mega"] = 20.48, ["Mega|Ride"] = 69.57, ["Mega|Fly|Ride"] = 123.15}},
    ["rbxassetid://10377935981"] = {name = "Badger", prices = {["default"] = 2.1, ["Fly"] = 64.32, ["Ride"] = 24.94, ["Fly|Ride"] = 39.38, ["Neon"] = 3.92, ["Neon|Fly"] = 42.02, ["Neon|Ride"] = 19.28, ["Neon|Fly|Ride"] = 57.75, ["Mega"] = 28.88, ["Mega|Fly"] = 168, ["Mega|Ride"] = 43.98, ["Mega|Fly|Ride"] = 131.24}},
    ["rbxassetid://118143096743818"] = {name = "Granny Wolf", prices = {["default"] = 2.1, ["Ride"] = 42.14, ["Neon"] = 2.1, ["Neon|Ride"] = 52.82, ["Mega"] = 18.38}},
    ["rbxassetid://18819382634"] = {name = "Singularity Beetle", prices = {["default"] = 6.56, ["Ride"] = 157.5, ["Fly|Ride"] = 360.87, ["Neon"] = 32.89, ["Neon|Ride"] = 42.47, ["Neon|Fly|Ride"] = 636.82, ["Mega"] = 290.67, ["Mega|Fly|Ride"] = 702.71}},
    ["rbxassetid://13664716167"] = {name = "Ostrich", prices = {["default"] = 4.76, ["Ride"] = 50.38, ["Fly|Ride"] = 71.12, ["Neon"] = 52.5, ["Neon|Ride"] = 69.57, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 345.85, ["Mega|Ride"] = 424.6, ["Mega|Fly|Ride"] = 424.6}},
    ["rbxassetid://3710822879"] = {name = "Penguin", prices = {["default"] = 4.59, ["Fly"] = 15.93, ["Ride"] = 21.24, ["Fly|Ride"] = 50.95, ["Neon"] = 32.8, ["Neon|Fly"] = 105, ["Neon|Ride"] = 32.43, ["Neon|Fly|Ride"] = 102.38, ["Mega"] = 708.02, ["Mega|Ride"] = 275.63, ["Mega|Fly|Ride"] = 364.13}},
    ["rbxassetid://12778628745"] = {name = "Chef Gorilla", prices = {["default"] = 49.83, ["Fly|Ride"] = 142.23, ["Neon"] = 354.5, ["Neon|Ride"] = 525.38, ["Mega"] = 1315.17, ["Mega|Ride"] = 1968.75}},
    ["rbxassetid://138841259551372"] = {name = "Vermilion Butterfly", prices = {["default"] = 13.13, ["Ride"] = 65.63, ["Fly|Ride"] = 149.98, ["Neon"] = 76.69, ["Neon|Ride"] = 57.33, ["Mega"] = 534.85, ["Mega|Fly"] = 651.76, ["Mega|Ride"] = 567.67}},
    ["rbxassetid://3181727125"] = {name = "Snow Puma", prices = {["default"] = 2.1, ["Fly"] = 24.43, ["Ride"] = 19.48, ["Fly|Ride"] = 57.33, ["Neon"] = 3.92, ["Neon|Fly"] = 41.99, ["Neon|Ride"] = 22.91, ["Neon|Fly|Ride"] = 57.75, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 261.13}},
    ["rbxassetid://3181728160"] = {name = "Shiba Inu", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 15.91, ["Fly|Ride"] = 30.64, ["Neon"] = 3.82, ["Neon|Fly"] = 23.37, ["Neon|Ride"] = 17.18, ["Neon|Fly|Ride"] = 42.47, ["Mega"] = 28.88, ["Mega|Ride"] = 41.91, ["Mega|Fly|Ride"] = 89.24}},
    ["rbxassetid://3261465893"] = {name = "Blue Dog", prices = {["default"] = 360.93, ["Ride"] = 421.8, ["Fly|Ride"] = 433.13, ["Neon|Fly|Ride"] = 1050, ["Mega|Fly|Ride"] = 6935.61}},
    ["rbxassetid://15504846154"] = {name = "Eggnog Hare", prices = {["default"] = 11.74, ["Ride"] = 33.97, ["Neon"] = 45.78, ["Neon|Ride"] = 169.83, ["Mega"] = 365.15, ["Mega|Ride"] = 525.45, ["Mega|Fly|Ride"] = 488.29}},
    ["rbxassetid://4708551244"] = {name = "Dingo", prices = {["default"] = 2.1, ["Fly"] = 15.94, ["Ride"] = 15.94, ["Fly|Ride"] = 52.5, ["Neon"] = 2.1, ["Neon|Ride"] = 21.24, ["Neon|Fly|Ride"] = 142.23, ["Mega"] = 42.48, ["Mega|Ride"] = 48.57, ["Mega|Fly|Ride"] = 86.97}},
    ["rbxassetid://140434791311540"] = {name = "French Bulldog", prices = {["default"] = 74.31, ["Ride"] = 106.24, ["Fly|Ride"] = 530.69, ["Neon"] = 219.96, ["Neon|Ride"] = 270.38, ["Neon|Fly|Ride"] = 533.51, ["Mega"] = 743.05, ["Mega|Ride"] = 799.42, ["Mega|Fly|Ride"] = 760.59}},
    ["rbxassetid://5067924710"] = {name = "Monkey", prices = {["default"] = 2.1, ["Fly"] = 21.25, ["Ride"] = 15.93, ["Fly|Ride"] = 80.58, ["Neon"] = 12.15, ["Neon|Fly"] = 66.93, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 72.19, ["Mega"] = 78.68, ["Mega|Fly"] = 108.94, ["Mega|Ride"] = 92.14, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://73677246948616"] = {name = "Black Tiger", prices = {["default"] = 2.1, ["Fly|Ride"] = 153.41, ["Neon"] = 2.1, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 129.5, ["Mega"] = 15.74, ["Mega|Ride"] = 68.66, ["Mega|Fly|Ride"] = 188.61}},
    ["rbxassetid://17662893972"] = {name = "Pretty Pony", prices = {["default"] = 36.75, ["Fly"] = 131.25, ["Ride"] = 65.63, ["Neon"] = 161, ["Neon|Ride"] = 183.75, ["Neon|Fly|Ride"] = 341.25, ["Mega"] = 1273.77, ["Mega|Ride"] = 627.38, ["Mega|Fly|Ride"] = 758.67}},
    ["rbxassetid://16722908853"] = {name = "Dotted Eggy", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 28.68, ["Neon"] = 5.24, ["Neon|Ride"] = 55.2, ["Mega"] = 51, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 262.49}},
    ["rbxassetid://3409443896"] = {name = "Wild Boar", prices = {["default"] = 36.16, ["Ride"] = 57.33, ["Fly|Ride"] = 144.38, ["Neon"] = 383.23, ["Neon|Ride"] = 262.5, ["Mega|Ride"] = 920.31, ["Mega|Fly|Ride"] = 915.44}},
    ["rbxassetid://12432807176"] = {name = "Possum", prices = {["default"] = 2.1, ["Ride"] = 51.19, ["Neon"] = 36.75, ["Neon|Ride"] = 71.12, ["Mega"] = 194.92, ["Mega|Ride"] = 181.52, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://94550121082603"] = {name = "Lionfish", prices = {["default"] = 2.1, ["Fly"] = 71.12, ["Ride"] = 71.12, ["Neon"] = 10.5, ["Neon|Ride"] = 92.25, ["Neon|Fly|Ride"] = 406.88, ["Mega"] = 55.13, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://15096097714"] = {name = "Evil Rock", prices = {["default"] = 27.55, ["Ride"] = 69.88, ["Fly|Ride"] = 328.13, ["Neon"] = 140.89, ["Neon|Ride"] = 256.86, ["Neon|Fly|Ride"] = 424.55, ["Mega"] = 393.75, ["Mega|Ride"] = 2605.32, ["Mega|Fly|Ride"] = 1048.73}},
    ["rbxassetid://117664495619345"] = {name = "Fire Foal", prices = {["default"] = 2.1, ["Fly"] = 25.14, ["Ride"] = 27.49, ["Fly|Ride"] = 238.11, ["Neon"] = 3.91, ["Neon|Fly"] = 65.62, ["Neon|Ride"] = 36.1, ["Neon|Fly|Ride"] = 97.13, ["Mega"] = 31.5, ["Mega|Ride"] = 80.98, ["Mega|Fly|Ride"] = 169.84}},
    ["rbxassetid://8938701683"] = {name = "Red Cardinal", prices = {["default"] = 2.1, ["Fly"] = 14.7, ["Ride"] = 23.63, ["Fly|Ride"] = 100.85, ["Neon"] = 65.63, ["Neon|Ride"] = 34.13, ["Mega"] = 127.39}},
    ["rbxassetid://12489700965"] = {name = "Tarsier", prices = {["default"] = 45.91, ["Ride"] = 27.43, ["Neon"] = 48.57, ["Neon|Ride"] = 72.42, ["Neon|Fly|Ride"] = 217.88, ["Mega"] = 297.23, ["Mega|Ride"] = 220.55, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://11765322595"] = {name = "Gingerbread Reindeer", prices = {["default"] = 6.71, ["Ride"] = 44.5, ["Fly|Ride"] = 99.61, ["Neon"] = 74.82, ["Neon|Ride"] = 100.41, ["Neon|Fly|Ride"] = 223.17, ["Mega"] = 330.75, ["Mega|Ride"] = 288.75, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://16382424275"] = {name = "Nautilus", prices = {["default"] = 38.41, ["Fly"] = 45.94, ["Ride"] = 32.82, ["Fly|Ride"] = 63.7, ["Neon"] = 61.81, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 370.13, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 359.38}},
    ["rbxassetid://93997399823425"] = {name = "Chocolate Dutch Guinea Pig", prices = {["default"] = 56.44, ["Ride"] = 99.9, ["Fly|Ride"] = 260.55, ["Neon"] = 216.46, ["Neon|Fly"] = 411.3, ["Neon|Ride"] = 288.04, ["Neon|Fly|Ride"] = 380.63, ["Mega"] = 1154.16, ["Mega|Ride"] = 1102.5, ["Mega|Fly|Ride"] = 1102.5}},
    ["rbxassetid://75866760046580"] = {name = "Skelebat", prices = {["default"] = 2.1, ["Ride"] = 21, ["Fly|Ride"] = 262.5, ["Neon"] = 9.18, ["Neon|Fly"] = 84.92, ["Neon|Ride"] = 42.47, ["Neon|Fly|Ride"] = 318.42, ["Mega"] = 76.69, ["Mega|Ride"] = 116.6, ["Mega|Fly|Ride"] = 271.74}},
    ["rbxassetid://111661922676557"] = {name = "Momma Moose", prices = {["default"] = 3.93, ["Ride"] = 26.25, ["Fly|Ride"] = 71.12, ["Neon"] = 12.78, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 173.95, ["Mega|Fly"] = 283.42, ["Mega|Ride"] = 155.8, ["Mega|Fly|Ride"] = 257.25}},
    ["rbxassetid://17059860310"] = {name = "Elasmosaurus", prices = {["default"] = 8.86, ["Ride"] = 29.77, ["Fly|Ride"] = 157.5, ["Neon"] = 45.94, ["Neon|Ride"] = 85.02, ["Neon|Fly|Ride"] = 636.72, ["Mega|Ride"] = 443.62, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://10306934599"] = {name = "Camel", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 14.81, ["Fly|Ride"] = 99.79, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 15.9, ["Neon|Fly|Ride"] = 45.78, ["Mega"] = 11.8, ["Mega|Fly"] = 76.69, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 91.35}},
    ["rbxassetid://13104107016"] = {name = "Puffer Fish", prices = {["default"] = 52.5, ["Fly"] = 113.57, ["Ride"] = 99.79, ["Fly|Ride"] = 283.4, ["Neon"] = 199.37, ["Neon|Fly"] = 2406.06, ["Neon|Ride"] = 288.75, ["Neon|Fly|Ride"] = 423.49, ["Mega"] = 955.34, ["Mega|Ride"] = 708.75, ["Mega|Fly|Ride"] = 917.54}},
    ["rbxassetid://17183022910"] = {name = "Mole", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Fly|Ride"] = 72.19, ["Neon"] = 5.02, ["Neon|Fly"] = 30.79, ["Neon|Ride"] = 184.69, ["Mega"] = 28.88, ["Mega|Fly"] = 106.16, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://5721844051"] = {name = "Stegosaurus", prices = {["default"] = 2.1, ["Fly"] = 28.49, ["Ride"] = 21, ["Fly|Ride"] = 31.82, ["Neon"] = 17.07, ["Neon|Ride"] = 65.25, ["Neon|Fly|Ride"] = 105, ["Mega"] = 134.37, ["Mega|Ride"] = 191.1, ["Mega|Fly|Ride"] = 410.17}},
    ["rbxassetid://114921997566126"] = {name = "S'mores Raccoon", prices = {["default"] = 74.82, ["Ride"] = 112.07, ["Neon"] = 234.56, ["Neon|Ride"] = 282.19, ["Neon|Fly|Ride"] = 424.55, ["Mega"] = 813.75, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://93038040448121"] = {name = "Nurse Shark", prices = {["default"] = 2.1, ["Ride"] = 36.75, ["Neon"] = 2.63, ["Neon|Fly"] = 45.78, ["Neon|Ride"] = 1417.21, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 60.04, ["Mega|Ride"] = 140.73, ["Mega|Fly|Ride"] = 241.5}},
    ["rbxassetid://13936750528"] = {name = "River", prices = {["default"] = 6.57}},
    ["rbxassetid://103142927308458"] = {name = "Black-Footed Ferret", prices = {["default"] = 2.1, ["Fly"] = 85.32, ["Ride"] = 40.08, ["Fly|Ride"] = 262.47, ["Neon"] = 5.25, ["Neon|Ride"] = 32.91, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 29.92, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 191.63}},
    ["rbxassetid://3199974219"] = {name = "Pet Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13803784751"] = {name = "Happy Clam", prices = {["default"] = 105, ["Ride"] = 131.25, ["Fly|Ride"] = 477.61, ["Neon"] = 686.7, ["Neon|Ride"] = 459.38, ["Mega|Ride"] = 2899.64, ["Mega|Fly|Ride"] = 2556.12}},
    ["rbxassetid://13665210525"] = {name = "Warthog", prices = {["default"] = 3.84, ["Ride"] = 42.47, ["Neon"] = 21, ["Neon|Ride"] = 61.64, ["Mega"] = 131.25, ["Mega|Fly|Ride"] = 297.23}},
    ["rbxassetid://18515939072"] = {name = "Black Marlin", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 3.94, ["Neon|Ride"] = 23.42, ["Neon|Fly|Ride"] = 89.17, ["Mega"] = 24.94, ["Mega|Ride"] = 99.8, ["Mega|Fly|Ride"] = 227.07}},
    ["rbxassetid://16075008092"] = {name = "Fanghorn Tortoise", prices = {["default"] = 6.39, ["Fly"] = 131.25, ["Ride"] = 28.68, ["Neon"] = 52.5, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 283.4, ["Mega"] = 350.44, ["Mega|Ride"] = 636.89, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://8566684181"] = {name = "Giant Black Scarab", prices = {["default"] = 7.88, ["Fly"] = 75.17, ["Ride"] = 21.24, ["Fly|Ride"] = 39.38, ["Neon"] = 42.47, ["Neon|Ride"] = 91.28, ["Neon|Fly|Ride"] = 97.67, ["Mega"] = 453.48, ["Mega|Fly|Ride"] = 635.83}},
    ["rbxassetid://118691035196137"] = {name = "Shiver Wolf", prices = {["default"] = 20.77, ["Ride"] = 55.86, ["Neon"] = 117.5, ["Neon|Ride"] = 109.34, ["Neon|Fly|Ride"] = 295.32, ["Mega"] = 497.44, ["Mega|Ride"] = 442.32, ["Mega|Fly|Ride"] = 515.29}},
    ["rbxassetid://3743735223"] = {name = "Brown Bear", prices = {["default"] = 117.21, ["Fly"] = 199.84, ["Ride"] = 136.49, ["Fly|Ride"] = 219.6, ["Neon"] = 849.09, ["Neon|Ride"] = 444.51, ["Neon|Fly|Ride"] = 498.75, ["Mega|Fly|Ride"] = 2356.8}},
    ["rbxassetid://3934251801"] = {name = "Sloth", prices = {["default"] = 4.67, ["Fly"] = 12.6, ["Ride"] = 15.72, ["Fly|Ride"] = 36.64, ["Neon"] = 24.44, ["Neon|Fly"] = 98.44, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 84, ["Mega|Ride"] = 328.69, ["Mega|Fly|Ride"] = 212.2}},
    ["rbxassetid://12139338880"] = {name = "Frogspawn", prices = {["default"] = 2.63, ["Ride"] = 23.37, ["Neon"] = 13.11, ["Neon|Ride"] = 42, ["Mega"] = 145.68, ["Mega|Ride"] = 227.16, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://8070926551"] = {name = "Snow Leopard", prices = {["default"] = 61.97, ["Fly"] = 218.02, ["Ride"] = 142.23, ["Fly|Ride"] = 78.75, ["Neon"] = 78.73, ["Neon|Ride"] = 107.59, ["Mega"] = 420, ["Mega|Ride"] = 406.88, ["Mega|Fly|Ride"] = 616.88}},
    ["rbxassetid://76712147705770"] = {name = "Tuxedo Cat", prices = {["default"] = 36.03, ["Ride"] = 54.39, ["Fly|Ride"] = 78.75, ["Neon"] = 178.36, ["Neon|Fly"] = 184.69, ["Neon|Ride"] = 139.06, ["Neon|Fly|Ride"] = 275.63, ["Mega|Ride"] = 735, ["Mega|Fly|Ride"] = 682.5}},
    ["rbxassetid://15685468962"] = {name = "Tasmanian Devil", prices = {["default"] = 15.67, ["Ride"] = 69.57, ["Neon"] = 113.46, ["Neon|Ride"] = 157.1, ["Mega"] = 341.25, ["Mega|Ride"] = 521.19, ["Mega|Fly|Ride"] = 611.06}},
    ["rbxassetid://123288277753363"] = {name = "Tri-horned Treehopper", prices = {["default"] = 212.61, ["Ride"] = 367.5, ["Fly|Ride"] = 459.38, ["Neon"] = 735, ["Neon|Ride"] = 1050}},
    ["rbxassetid://6060987821"] = {name = "Yeti", prices = {["default"] = 27.36, ["Ride"] = 33.23, ["Fly|Ride"] = 59.07, ["Neon"] = 125.09, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 156.98, ["Mega"] = 631.58, ["Mega|Ride"] = 509.52, ["Mega|Fly|Ride"] = 583.75}},
    ["rbxassetid://9549841158"] = {name = "Zebra", prices = {["default"] = 2.1, ["Fly"] = 18.31, ["Ride"] = 15.74, ["Fly|Ride"] = 49.9, ["Neon"] = 2.1, ["Neon|Fly"] = 51.19, ["Neon|Ride"] = 15.93, ["Neon|Fly|Ride"] = 42, ["Mega"] = 15.73, ["Mega|Ride"] = 28.68, ["Mega|Fly|Ride"] = 76.13}},
    ["rbxassetid://13883282884"] = {name = "Hermit Crab", prices = {["default"] = 2.1, ["Ride"] = 24.94, ["Neon"] = 15.93, ["Neon|Ride"] = 51.44, ["Neon|Fly|Ride"] = 212.28, ["Mega"] = 132.57, ["Mega|Ride"] = 266.44, ["Mega|Fly|Ride"] = 383.23}},
    ["rbxassetid://92626539723202"] = {name = "Sea Angel", prices = {["default"] = 3.89, ["Ride"] = 32.82, ["Fly|Ride"] = 99.79, ["Neon"] = 15.04, ["Neon|Ride"] = 60.38, ["Neon|Fly|Ride"] = 131.25, ["Mega|Fly"] = 566.84, ["Mega|Ride"] = 113.58, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://15848329383"] = {name = "Jellyfish", prices = {["default"] = 393.75, ["Fly"] = 572.39, ["Ride"] = 397.69, ["Fly|Ride"] = 475.31, ["Neon"] = 2122.68, ["Neon|Fly|Ride"] = 1312.5, ["Mega|Ride"] = 6368.79, ["Mega|Fly|Ride"] = 4920.45}},
    ["rbxassetid://5721843846"] = {name = "Sabertooth", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 17.19, ["Fly|Ride"] = 57.75, ["Neon"] = 23.63, ["Neon|Ride"] = 19.16, ["Neon|Fly|Ride"] = 82.69, ["Mega|Ride"] = 177.19, ["Mega|Fly|Ride"] = 308.06}},
    ["rbxassetid://9475753090"] = {name = "Albatross", prices = {["default"] = 3.93, ["Fly"] = 21.21, ["Ride"] = 20.67, ["Fly|Ride"] = 57.75, ["Neon|Fly"] = 38.93, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 238.84, ["Mega|Fly"] = 291.38, ["Mega|Ride"] = 177.29, ["Mega|Fly|Ride"] = 849.18}},
    ["rbxassetid://96894173636082"] = {name = "Clementine Owl", prices = {["default"] = 3.91, ["Fly"] = 21, ["Ride"] = 30.19, ["Fly|Ride"] = 57.75, ["Neon"] = 15.91, ["Neon|Fly"] = 105, ["Neon|Ride"] = 57.33, ["Neon|Fly|Ride"] = 100.85, ["Mega"] = 112.68, ["Mega|Fly"] = 113.58, ["Mega|Ride"] = 113.55, ["Mega|Fly|Ride"] = 170.63}},
    ["rbxassetid://10318105683"] = {name = "Orange Butterfly", prices = {["default"] = 39.94, ["Fly"] = 94.5, ["Ride"] = 52.5, ["Fly|Ride"] = 84.92, ["Neon"] = 157.1, ["Neon|Ride"] = 106.15, ["Mega"] = 640.08, ["Mega|Ride"] = 609.29, ["Mega|Fly|Ride"] = 566.84}},
    ["rbxassetid://15937689999"] = {name = "Rattlesnake", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 28.04, ["Fly|Ride"] = 57.33, ["Neon"] = 13.13, ["Neon|Fly|Ride"] = 210, ["Mega"] = 99.8, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 239.91, ["Mega|Fly|Ride"] = 849.85}},
    ["rbxassetid://10971808447"] = {name = "Evil Basilisk", prices = {["default"] = 3.92, ["Fly"] = 52.5, ["Ride"] = 27.57, ["Fly|Ride"] = 75.37, ["Neon"] = 109.45, ["Neon|Ride"] = 157.5, ["Mega"] = 708.02, ["Mega|Ride"] = 314.99, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://99104623628550"] = {name = "Snorgle", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 23.16, ["Fly|Ride"] = 283.4, ["Neon"] = 3.29, ["Neon|Ride"] = 35.48, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 26.25, ["Mega|Ride"] = 69.57, ["Mega|Fly|Ride"] = 283.42}},
    ["rbxassetid://136705425555561"] = {name = "Emperor Shrimp", prices = {["default"] = 4.27, ["Ride"] = 1312.89, ["Neon"] = 131.25, ["Mega"] = 263.26}},
    ["rbxassetid://14398819258"] = {name = "Longhorn Cow", prices = {["default"] = 15.47, ["Ride"] = 105.09, ["Neon"] = 40.69, ["Neon|Ride"] = 139.73, ["Mega"] = 249.38, ["Mega|Ride"] = 509.52, ["Mega|Fly|Ride"] = 508.46}},
    ["rbxassetid://4708551284"] = {name = "Koala", prices = {["default"] = 7.85, ["Fly"] = 18.38, ["Ride"] = 21.32, ["Fly|Ride"] = 55.13, ["Neon"] = 41.41, ["Neon|Fly"] = 115.95, ["Neon|Ride"] = 49.06, ["Neon|Fly|Ride"] = 85.32, ["Mega"] = 328.13, ["Mega|Ride"] = 304.81, ["Mega|Fly|Ride"] = 298.54}},
    ["rbxassetid://4115249264"] = {name = "Zombie Buffalo", prices = {["default"] = 170.2, ["Fly"] = 197.43, ["Ride"] = 185.47, ["Fly|Ride"] = 249.38, ["Neon"] = 706.13, ["Neon|Ride"] = 763.32, ["Neon|Fly|Ride"] = 788.9, ["Mega|Fly|Ride"] = 4641}},
    ["rbxassetid://8939633862"] = {name = "Salamander", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Fly|Ride"] = 56.97, ["Neon"] = 36.1, ["Neon|Ride"] = 40.07, ["Neon|Fly|Ride"] = 130.6, ["Mega"] = 199.13, ["Mega|Ride"] = 283.42, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://7734902431"] = {name = "Halloween White Mummy Cat", prices = {["default"] = 2.63, ["Ride"] = 22.32, ["Fly|Ride"] = 39.38, ["Neon"] = 11.82, ["Neon|Ride"] = 30.77, ["Neon|Fly|Ride"] = 142.8, ["Mega"] = 283.8, ["Mega|Fly"] = 263.26, ["Mega|Ride"] = 191.08, ["Mega|Fly|Ride"] = 391.79}},
    ["rbxassetid://115869632070663"] = {name = "Snowball Pug", prices = {["default"] = 32.82, ["Ride"] = 113.11, ["Fly|Ride"] = 249.38, ["Neon"] = 80.69, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 316.32, ["Mega"] = 259.88, ["Mega|Ride"] = 343.88, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://8077189379"] = {name = "Husky", prices = {["default"] = 49.73, ["Fly"] = 393.75, ["Ride"] = 67.7, ["Fly|Ride"] = 134.99, ["Neon"] = 254.73, ["Neon|Ride"] = 234.56, ["Neon|Fly|Ride"] = 297.19, ["Mega|Ride"] = 1050, ["Mega|Fly|Ride"] = 1161.25}},
    ["rbxassetid://98003529163435"] = {name = "Maine Coon", prices = {["default"] = 12.11, ["Fly"] = 64.32, ["Ride"] = 52.48, ["Fly|Ride"] = 103.69, ["Neon"] = 31.22, ["Neon|Ride"] = 84, ["Neon|Fly|Ride"] = 424.55, ["Mega"] = 170.63, ["Mega|Fly"] = 472.37, ["Mega|Ride"] = 185.78, ["Mega|Fly|Ride"] = 320.25}},
    ["rbxassetid://12488273089"] = {name = "Yellow-lipped Sea Krait", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 15.93, ["Fly|Ride"] = 59.07, ["Neon"] = 9.19, ["Neon|Ride"] = 33.53, ["Mega|Fly|Ride"] = 252}},
    ["rbxassetid://96760582519875"] = {name = "Cozy Mistletroll", prices = {["default"] = 5.25, ["Ride"] = 36.74, ["Fly|Ride"] = 164.07, ["Neon"] = 26.25, ["Neon|Ride"] = 76.13, ["Neon|Fly|Ride"] = 321.07, ["Mega"] = 94.32, ["Mega|Ride"] = 143.07, ["Mega|Fly|Ride"] = 297.93}},
    ["rbxassetid://85229142142232"] = {name = "Bunny Swirl", prices = {["default"] = 65.7, ["Ride"] = 78.75, ["Fly|Ride"] = 157.5, ["Neon"] = 140.11, ["Neon|Ride"] = 164.07, ["Neon|Fly|Ride"] = 298.55, ["Mega"] = 419.22, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 509.59}},
    ["rbxassetid://121192022038625"] = {name = "Stygian Owl", prices = {["default"] = 2.1, ["Ride"] = 39.38, ["Neon"] = 4.86, ["Neon|Fly"] = 66.94, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 236.25, ["Mega"] = 53.8, ["Mega|Ride"] = 119.26, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://83732262844708"] = {name = "Pain au Chat", prices = {["default"] = 4.14, ["Ride"] = 131.25, ["Neon"] = 38.07, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 454.27, ["Mega"] = 118.13, ["Mega|Ride"] = 354.55, ["Mega|Fly|Ride"] = 424.6}},
    ["rbxassetid://12792506715"] = {name = "Goose", prices = {["default"] = 1365, ["Fly"] = 1312.5, ["Ride"] = 1312.5, ["Fly|Ride"] = 1519.05, ["Neon"] = 3820.82, ["Neon|Ride"] = 3539.57, ["Neon|Fly|Ride"] = 3346.88, ["Mega|Ride"] = 12596.39, ["Mega|Fly|Ride"] = 13811.77}},
    ["rbxassetid://12779257292"] = {name = "Pudding Cat", prices = {["default"] = 7.76, ["Ride"] = 71.12, ["Neon"] = 39.38, ["Neon|Ride"] = 169.83, ["Neon|Fly|Ride"] = 227.14, ["Mega"] = 283.42, ["Mega|Ride"] = 327.08, ["Mega|Fly|Ride"] = 354.38}},
    ["rbxassetid://83376259738301"] = {name = "Mrs. Whiskerpips", prices = {["default"] = 2.1, ["Ride"] = 33.97, ["Fly|Ride"] = 70.39, ["Neon"] = 6.57, ["Neon|Fly"] = 71.06, ["Neon|Ride"] = 28.68, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 52.76, ["Mega|Ride"] = 71.34, ["Mega|Fly|Ride"] = 131.62}},
    ["rbxassetid://110894046614323"] = {name = "Partridge", prices = {["default"] = 13.13, ["Ride"] = 103.04, ["Mega"] = 354.55, ["Mega|Ride"] = 385.88, ["Mega|Fly|Ride"] = 410.8}},
    ["rbxassetid://114034119324343"] = {name = "Muskrat", prices = {["default"] = 2.1, ["Ride"] = 23.37, ["Fly|Ride"] = 424.55, ["Neon"] = 2.1, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 142.23, ["Mega"] = 13.71, ["Mega|Ride"] = 28.81, ["Mega|Fly|Ride"] = 113.58}},
    ["rbxassetid://15547904644"] = {name = "Harp Seal", prices = {["default"] = 71.46, ["Ride"] = 126, ["Fly|Ride"] = 228.97, ["Neon"] = 302.81, ["Neon|Ride"] = 308.01, ["Neon|Fly|Ride"] = 503.83, ["Mega"] = 1047.59, ["Mega|Ride"] = 1013.25, ["Mega|Fly|Ride"] = 1132.6}},
    ["rbxassetid://14978702254"] = {name = "Scarecrow Cat", prices = {["default"] = 3.93, ["Fly"] = 98.44, ["Ride"] = 22.92, ["Fly|Ride"] = 801.33, ["Neon"] = 31.47, ["Neon|Ride"] = 84, ["Mega"] = 240.97, ["Mega|Ride"] = 220.82, ["Mega|Fly|Ride"] = 248.39}},
    ["rbxassetid://95871612352029"] = {name = "Cold Cube", prices = {["default"] = 2.1, ["Ride"] = 18.43, ["Neon"] = 15.73, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 78.56, ["Mega"] = 52.5, ["Mega|Ride"] = 142.12, ["Mega|Fly|Ride"] = 416.73}},
    ["rbxassetid://114456035353449"] = {name = "Bauble Buddies", prices = {["default"] = 31.49, ["Fly"] = 65.63, ["Ride"] = 45.67, ["Fly|Ride"] = 130.52, ["Neon"] = 97.13, ["Neon|Ride"] = 91.8, ["Neon|Fly|Ride"] = 220.78, ["Mega"] = 308.7, ["Mega|Ride"] = 382.2, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://15383967605"] = {name = "Gingerbread Mouse", prices = {["default"] = 3.89, ["Fly"] = 170.63, ["Ride"] = 30.79, ["Fly|Ride"] = 78.75, ["Neon"] = 45.68, ["Neon|Ride"] = 85.05, ["Neon|Fly|Ride"] = 154.95, ["Mega"] = 261.85, ["Mega|Ride"] = 203.44, ["Mega|Fly|Ride"] = 413.99}},
    ["rbxassetid://11767069383"] = {name = "Woolly Rhino", prices = {["default"] = 40.37, ["Neon"] = 532.81, ["Neon|Ride"] = 933.19, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 1312.5, ["Mega|Ride"] = 1049.99, ["Mega|Fly|Ride"] = 1458.47}},
    ["rbxassetid://95133623103638"] = {name = "Samoyed", prices = {["default"] = 3.89, ["Ride"] = 57.05, ["Neon"] = 17.12, ["Neon|Ride"] = 80.63, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 74.46, ["Mega|Ride"] = 99.67, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://8071236757"] = {name = "St Bernard", prices = {["default"] = 6.03, ["Fly"] = 65.63, ["Ride"] = 17.19, ["Fly|Ride"] = 62.55, ["Neon"] = 50.06, ["Neon|Ride"] = 71.12, ["Neon|Fly|Ride"] = 142.23, ["Mega"] = 215.52, ["Mega|Ride"] = 321.29, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://14276930615"] = {name = "Alley Cat", prices = {["default"] = 99.75, ["Ride"] = 150.94, ["Fly|Ride"] = 225.17, ["Neon"] = 463.31, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 559.65, ["Mega|Ride"] = 1575, ["Mega|Fly|Ride"] = 1509.38}},
    ["rbxassetid://6498256417"] = {name = "Dolphin", prices = {["default"] = 2.1, ["Ride"] = 16.99, ["Fly|Ride"] = 105000, ["Neon"] = 15.74, ["Neon|Fly"] = 62.36, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 62.99, ["Mega"] = 65.63, ["Mega|Ride"] = 82.24, ["Mega|Fly|Ride"] = 175.27}},
    ["rbxassetid://7734900468"] = {name = "Halloween White Skeleton Dog", prices = {["default"] = 3.89, ["Fly"] = 53.82, ["Ride"] = 20.19, ["Fly|Ride"] = 57.66, ["Neon"] = 19.62, ["Neon|Ride"] = 31.39, ["Neon|Fly|Ride"] = 105, ["Mega"] = 216.09, ["Mega|Ride"] = 153.35, ["Mega|Fly|Ride"] = 222.92}},
    ["rbxassetid://9982202041"] = {name = "Poodle", prices = {["default"] = 2.1, ["Fly"] = 45.81, ["Ride"] = 15.75, ["Neon"] = 2.1, ["Neon|Fly"] = 22.91, ["Neon|Ride"] = 15.73, ["Neon|Fly|Ride"] = 45.78, ["Mega"] = 11.8, ["Mega|Fly"] = 109.35, ["Mega|Ride"] = 25.69, ["Mega|Fly|Ride"] = 77.91}},
    ["rbxassetid://73671766703168"] = {name = "Pilot Gull", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 15.75, ["Neon"] = 3.4, ["Neon|Ride"] = 42.47, ["Neon|Fly|Ride"] = 76.69, ["Mega"] = 15.27, ["Mega|Fly"] = 84.93, ["Mega|Ride"] = 30.19, ["Mega|Fly|Ride"] = 153.35}},
    ["rbxassetid://14146127209"] = {name = "Indian Leopard", prices = {["default"] = 2.1, ["Fly"] = 133.1, ["Ride"] = 41.41, ["Neon"] = 11.82, ["Neon|Ride"] = 61.81, ["Neon|Fly|Ride"] = 504.69, ["Mega"] = 146.5, ["Mega|Ride"] = 152.51, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://113558592714438"] = {name = "Seabed Creeper", prices = {["default"] = 63.83, ["Ride"] = 75.56, ["Neon"] = 98.44, ["Neon|Ride"] = 636.82, ["Neon|Fly|Ride"] = 630, ["Mega"] = 457.72, ["Mega|Ride"] = 522.25}},
    ["rbxassetid://4281674713"] = {name = "Bee", prices = {["default"] = 2.1, ["Fly"] = 17, ["Ride"] = 17, ["Fly|Ride"] = 39.11, ["Neon"] = 12.6, ["Neon|Fly"] = 30.93, ["Neon|Ride"] = 22.91, ["Neon|Fly|Ride"] = 57.33, ["Mega"] = 116.4, ["Mega|Fly"] = 92.42, ["Mega|Ride"] = 126.45, ["Mega|Fly|Ride"] = 129.94}},
    ["rbxassetid://5862774392"] = {name = "Bat", prices = {["default"] = 6.57, ["Fly"] = 105, ["Ride"] = 27.61, ["Fly|Ride"] = 65.26, ["Neon"] = 15.93, ["Neon|Fly"] = 40.43, ["Neon|Ride"] = 24.98, ["Neon|Fly|Ride"] = 75.29, ["Mega"] = 97.13, ["Mega|Fly"] = 184.71, ["Mega|Ride"] = 111.45, ["Mega|Fly|Ride"] = 129.94}},
    ["rbxassetid://18223359092"] = {name = "Birthday Butterfly 2024", prices = {["default"] = 3.93, ["Ride"] = 27.57, ["Fly|Ride"] = 115.71, ["Neon"] = 9.72, ["Neon|Ride"] = 31.5, ["Neon|Fly|Ride"] = 140.44, ["Mega"] = 142.25, ["Mega|Fly"] = 408.19, ["Mega|Ride"] = 84.88, ["Mega|Fly|Ride"] = 228.85}},
    ["rbxassetid://17822765706"] = {name = "Pink Betta Fish", prices = {["default"] = 9.18, ["Fly"] = 131.25, ["Ride"] = 131.25, ["Neon"] = 24.92, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 198.51, ["Mega"] = 239.54, ["Mega|Fly"] = 534.4, ["Mega|Ride"] = 259.76, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://14146174264"] = {name = "Rock Pigeon", prices = {["default"] = 3.93, ["Fly"] = 160.69, ["Neon"] = 85.32, ["Neon|Ride"] = 131.25, ["Mega"] = 198.51, ["Mega|Ride"] = 313.38, ["Mega|Fly|Ride"] = 763.26}},
    ["rbxassetid://11758575946"] = {name = "Water Moon Bear", prices = {["default"] = 3.19, ["Fly"] = 57.26, ["Ride"] = 17.59, ["Fly|Ride"] = 57.26, ["Neon"] = 12.08, ["Neon|Ride"] = 56.44, ["Neon|Fly|Ride"] = 71.13, ["Mega"] = 169.84, ["Mega|Ride"] = 131.18, ["Mega|Fly|Ride"] = 354.38}},
    ["rbxassetid://6498256132"] = {name = "Seahorse", prices = {["default"] = 2.1, ["Fly"] = 24.94, ["Ride"] = 15.93, ["Fly|Ride"] = 39.38, ["Neon"] = 12.73, ["Neon|Fly"] = 52.65, ["Neon|Ride"] = 30.91, ["Neon|Fly|Ride"] = 142.23, ["Mega"] = 317.39, ["Mega|Ride"] = 211.32, ["Mega|Fly|Ride"] = 186.38}},
    ["rbxassetid://13664973582"] = {name = "Many Mackerel", prices = {["default"] = 156.19, ["Fly"] = 223.13, ["Ride"] = 211.66, ["Fly|Ride"] = 296.13, ["Neon"] = 721.88, ["Neon|Ride"] = 875.51, ["Neon|Fly|Ride"] = 853.13, ["Mega|Fly|Ride"] = 3149.99}},
    ["rbxassetid://114806716799554"] = {name = "Ringmaster Gibbon", prices = {["default"] = 7.87, ["Neon"] = 15.93, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 105, ["Mega|Ride"] = 305.54}},
    ["rbxassetid://14360917588"] = {name = "Magma Moose", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Fly|Ride"] = 68.52, ["Neon"] = 23.37, ["Neon|Ride"] = 55.23, ["Neon|Fly|Ride"] = 127.38, ["Mega"] = 142.25, ["Mega|Fly"] = 369.41, ["Mega|Ride"] = 141.31, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://18957942216"] = {name = "Starhopper", prices = {["default"] = 3.94, ["Fly|Ride"] = 153.41, ["Neon"] = 13.13, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 620.46, ["Mega"] = 184.71, ["Mega|Fly"] = 183.75, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 944.35}},
    ["rbxassetid://3181727071"] = {name = "Puma", prices = {["default"] = 2.1, ["Fly"] = 12.75, ["Ride"] = 15.72, ["Fly|Ride"] = 34.47, ["Neon"] = 2.1, ["Neon|Fly"] = 21.24, ["Neon|Ride"] = 17, ["Neon|Fly|Ride"] = 42, ["Mega"] = 14.44, ["Mega|Ride"] = 36.06, ["Mega|Fly|Ride"] = 73.5}},
    ["rbxassetid://4841039508"] = {name = "Rock", prices = {["default"] = 2.1, ["Fly"] = 44.59, ["Ride"] = 15.75, ["Fly|Ride"] = 92.35, ["Neon"] = 36.75, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 98.88, ["Mega"] = 72.19, ["Mega|Ride"] = 112.88, ["Mega|Fly|Ride"] = 181.13}},
    ["rbxassetid://94235745630523"] = {name = "Rainbow Trout", prices = {["default"] = 12.6, ["Ride"] = 61.69, ["Neon"] = 7.76, ["Neon|Ride"] = 84.92, ["Neon|Fly|Ride"] = 183.11, ["Mega"] = 39.95, ["Mega|Ride"] = 115.5, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://4440867249"] = {name = "Llama", prices = {["default"] = 66.94, ["Fly"] = 84.92, ["Ride"] = 88.39, ["Fly|Ride"] = 157.1, ["Neon|Ride"] = 403.33, ["Neon|Fly|Ride"] = 377.66, ["Mega|Ride"] = 3539.99, ["Mega|Fly|Ride"] = 1706.25}},
    ["rbxassetid://11571113805"] = {name = "Bloodhound", prices = {["default"] = 2.1, ["Fly"] = 78.75, ["Ride"] = 19.69, ["Fly|Ride"] = 142.23, ["Neon"] = 22.32, ["Neon|Ride"] = 30.98, ["Neon|Fly|Ride"] = 95.53, ["Mega"] = 126.24, ["Mega|Ride"] = 165.61, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://78423968285099"] = {name = "Wren", prices = {["default"] = 2.1, ["Fly|Ride"] = 142.23, ["Neon"] = 9.13, ["Neon|Fly|Ride"] = 513.85, ["Mega"] = 81.38, ["Mega|Ride"] = 126, ["Mega|Fly|Ride"] = 368.34}},
    ["rbxassetid://110871792705214"] = {name = "Burger Bear", prices = {["default"] = 60.38, ["Fly"] = 179.82, ["Ride"] = 86.63, ["Fly|Ride"] = 282.34, ["Neon"] = 118.12, ["Neon|Ride"] = 142.54, ["Neon|Fly|Ride"] = 286.57, ["Mega"] = 535.99, ["Mega|Ride"] = 594.44, ["Mega|Fly|Ride"] = 685.13}},
    ["rbxassetid://3181727637"] = {name = "Fennec Fox", prices = {["default"] = 2.1, ["Fly"] = 11.82, ["Ride"] = 15.73, ["Fly|Ride"] = 318.42, ["Neon"] = 2.1, ["Neon|Fly"] = 36.1, ["Neon|Ride"] = 15.74, ["Neon|Fly|Ride"] = 28.88, ["Mega"] = 14.85, ["Mega|Ride"] = 31.86, ["Mega|Fly|Ride"] = 51.08}},
    ["rbxassetid://115530716039589"] = {name = "Milk Choccybunny", prices = {["default"] = 2.1, ["Ride"] = 39.38, ["Neon"] = 3.81, ["Neon|Ride"] = 38.93, ["Mega"] = 15.93, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 108.72}},
    ["rbxassetid://83001092186817"] = {name = "White Choccybunny", prices = {["default"] = 2.1, ["Ride"] = 57.33, ["Neon"] = 5.25, ["Neon|Ride"] = 69.28, ["Mega"] = 45.94, ["Mega|Ride"] = 127.2, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://103795616446776"] = {name = "Waffle Wyrm", prices = {["default"] = 3.62, ["Fly"] = 56.47, ["Ride"] = 32.82, ["Fly|Ride"] = 107.62, ["Neon"] = 11.69, ["Neon|Fly"] = 35.48, ["Neon|Ride"] = 64.32, ["Neon|Fly|Ride"] = 171.94, ["Mega"] = 80.07, ["Mega|Fly"] = 94.5, ["Mega|Ride"] = 103.69, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://9982358951"] = {name = "Orangutan", prices = {["default"] = 2.1, ["Ride"] = 13.13, ["Fly|Ride"] = 42.47, ["Neon"] = 2.1, ["Neon|Fly"] = 15.84, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 13.11, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 32.92, ["Mega|Fly|Ride"] = 98.51}},
    ["rbxassetid://129021417712364"] = {name = "Kage Crow", prices = {["default"] = 8.39, ["Ride"] = 42, ["Fly|Ride"] = 125.78, ["Neon"] = 41.83, ["Neon|Fly"] = 183.11, ["Neon|Ride"] = 71.06, ["Neon|Fly|Ride"] = 269.59, ["Mega|Ride"] = 457.72, ["Mega|Fly|Ride"] = 407.4}},
    ["rbxassetid://4849941238"] = {name = "Hedgehog", prices = {["default"] = 2165.63, ["Ride"] = 2231.25, ["Fly|Ride"] = 2073.75, ["Neon|Ride"] = 9552.02, ["Neon|Fly|Ride"] = 8770.88, ["Mega|Fly|Ride"] = 29720.97}},
    ["rbxassetid://4800190144"] = {name = "Ginger Cat", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 15.75, ["Fly|Ride"] = 45.83, ["Neon"] = 8.51, ["Neon|Fly"] = 61.57, ["Neon|Ride"] = 20.98, ["Neon|Fly|Ride"] = 57.33, ["Mega"] = 62.48, ["Mega|Ride"] = 85.58, ["Mega|Fly|Ride"] = 126.82}},
    ["rbxassetid://18119333909"] = {name = "Rodeo Bull", prices = {["default"] = 2.1, ["Ride"] = 36.1, ["Neon"] = 11.58, ["Neon|Ride"] = 70.88, ["Neon|Fly|Ride"] = 244.92, ["Mega"] = 45.78, ["Mega|Ride"] = 328.13, ["Mega|Fly|Ride"] = 636.89}},
    ["rbxassetid://11837080223"] = {name = "Highland Cow", prices = {["default"] = 17.04, ["Ride"] = 26.25, ["Fly|Ride"] = 95.86, ["Neon"] = 108.41, ["Neon|Ride"] = 89.25, ["Mega"] = 1027.48, ["Mega|Ride"] = 382.5, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://14398816006"] = {name = "Rooster", prices = {["default"] = 36.74, ["Ride"] = 68.71, ["Neon"] = 171.95, ["Neon|Fly|Ride"] = 423.49, ["Mega"] = 763.26, ["Mega|Ride"] = 543.38, ["Mega|Fly|Ride"] = 771.1}},
    ["rbxassetid://3409444089"] = {name = "Hyena", prices = {["default"] = 140.75, ["Fly"] = 284, ["Ride"] = 191.63, ["Fly|Ride"] = 231.96, ["Neon"] = 1143.26, ["Neon|Fly"] = 949.92, ["Neon|Ride"] = 611.12, ["Neon|Fly|Ride"] = 695.63, ["Mega"] = 6368.79, ["Mega|Fly|Ride"] = 3824.63}},
    ["rbxassetid://127067345833475"] = {name = "Hummingbird", prices = {["default"] = 4.6, ["Ride"] = 31.22, ["Fly|Ride"] = 95.53, ["Neon"] = 20.84, ["Neon|Ride"] = 451.5, ["Neon|Fly|Ride"] = 115.5, ["Mega"] = 157.12, ["Mega|Fly"] = 148.62, ["Mega|Ride"] = 150.94, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://130497948875084"] = {name = "Marabou Stork", prices = {["default"] = 2.1, ["Ride"] = 63.7, ["Neon"] = 11.69, ["Mega"] = 78.75, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://127017727552531"] = {name = "Angus Calf", prices = {["default"] = 2.1, ["Fly"] = 91.6, ["Ride"] = 30.84, ["Fly|Ride"] = 99.79, ["Neon"] = 6.56, ["Neon|Ride"] = 37.16, ["Neon|Fly|Ride"] = 228.89, ["Mega"] = 66.68, ["Mega|Fly"] = 142.25, ["Mega|Ride"] = 106.29, ["Mega|Fly|Ride"] = 251.99}},
    ["rbxassetid://12779130089"] = {name = "Sprout Snail", prices = {["default"] = 10.5, ["Neon"] = 283.4, ["Neon|Ride"] = 248.37, ["Mega"] = 234.61, ["Mega|Ride"] = 522.25, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://117824155556510"] = {name = "Princess Mare", prices = {["default"] = 2.1, ["Ride"] = 71.12, ["Neon"] = 2.1, ["Neon|Ride"] = 26.25, ["Mega"] = 13.13, ["Mega|Ride"] = 113.58, ["Mega|Fly|Ride"] = 254.77}},
    ["rbxassetid://122766274014139"] = {name = "Gaelic Fae", prices = {["default"] = 84, ["Fly"] = 137.39, ["Ride"] = 142.23, ["Fly|Ride"] = 131.14, ["Neon"] = 454.27, ["Neon|Ride"] = 352.38, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 23362.5, ["Mega|Fly|Ride"] = 1320.47}},
    ["rbxassetid://17255807019"] = {name = "Weevil", prices = {["default"] = 2.1, ["Ride"] = 21.24, ["Neon"] = 11.64, ["Neon|Ride"] = 151.56, ["Mega"] = 76.69, ["Mega|Ride"] = 122.45, ["Mega|Fly|Ride"] = 283.42}},
    ["rbxassetid://3743720235"] = {name = "Capybara", prices = {["default"] = 36.75, ["Fly"] = 153.41, ["Ride"] = 62.34, ["Fly|Ride"] = 161.17, ["Neon"] = 257.25, ["Neon|Ride"] = 557.52, ["Mega"] = 2122.94, ["Mega|Ride"] = 2830.93, ["Mega|Fly|Ride"] = 2265.17}},
    ["rbxassetid://106815320234576"] = {name = "Ehecatl", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 17.07, ["Fly|Ride"] = 71.12, ["Neon"] = 3.94, ["Neon|Fly"] = 80.13, ["Neon|Ride"] = 38.07, ["Mega"] = 26.25, ["Mega|Ride"] = 135.05, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://110449571836616"] = {name = "Irish Setter", prices = {["default"] = 2.13, ["Ride"] = 2830.59, ["Neon"] = 13.13, ["Mega"] = 67.66, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 305.54}},
    ["rbxassetid://93751644677101"] = {name = "Winter Doe", prices = {["default"] = 3.34, ["Ride"] = 54.96, ["Fly|Ride"] = 143.07, ["Neon"] = 25.49, ["Neon|Fly"] = 291.38, ["Neon|Ride"] = 106.15, ["Neon|Fly|Ride"] = 283.4, ["Mega"] = 91.56, ["Mega|Ride"] = 122.45, ["Mega|Fly|Ride"] = 301.88}},
    ["rbxassetid://90667836208550"] = {name = "Munchkin Cat", prices = {["default"] = 351.74, ["Ride"] = 380.58, ["Fly|Ride"] = 478.89, ["Neon"] = 895.13, ["Neon|Ride"] = 1066.57, ["Neon|Fly|Ride"] = 1273.13, ["Mega"] = 3964.58, ["Mega|Ride"] = 3084.38, ["Mega|Fly|Ride"] = 3577.75}},
    ["rbxassetid://3743734696"] = {name = "Rhino", prices = {["default"] = 31.82, ["Fly"] = 71.12, ["Ride"] = 40.68, ["Fly|Ride"] = 108.26, ["Neon"] = 168, ["Neon|Ride"] = 143.52, ["Neon|Fly|Ride"] = 168.95, ["Mega"] = 1076.34, ["Mega|Ride"] = 682.5, ["Mega|Fly|Ride"] = 680.72}},
    ["rbxassetid://7734928397"] = {name = "Halloween Blue Scorpion", prices = {["default"] = 2.1, ["Fly"] = 32.96, ["Ride"] = 14.43, ["Fly|Ride"] = 39.38, ["Neon"] = 5.72, ["Neon|Ride"] = 37.16, ["Neon|Fly|Ride"] = 117.83, ["Mega"] = 52.65, ["Mega|Ride"] = 85.32, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://116859365721104"] = {name = "Shadow Dragon Ducky", prices = {["default"] = 6.55, ["Fly"] = 109.55, ["Ride"] = 28.88, ["Fly|Ride"] = 153.41, ["Neon"] = 34.57, ["Neon|Ride"] = 48.86, ["Neon|Fly|Ride"] = 144.38, ["Mega"] = 232, ["Mega|Fly"] = 855.74, ["Mega|Ride"] = 253.32, ["Mega|Fly|Ride"] = 324.82}},
    ["rbxassetid://6060991084"] = {name = "Musk Ox", prices = {["default"] = 5.25, ["Ride"] = 19.69, ["Fly|Ride"] = 106.15, ["Neon"] = 46.23, ["Neon|Ride"] = 76.69, ["Neon|Fly|Ride"] = 156.19, ["Mega|Ride"] = 248.16, ["Mega|Fly|Ride"] = 330.75}},
    ["rbxassetid://119284351481681"] = {name = "Violet Friend", prices = {["default"] = 2.63, ["Fly|Ride"] = 283.4, ["Neon"] = 15.91, ["Mega"] = 41.42, ["Mega|Ride"] = 91.56, ["Mega|Fly|Ride"] = 511.88}},
    ["rbxassetid://10971808356"] = {name = "Basilisk", prices = {["default"] = 2.1, ["Fly"] = 86.62, ["Ride"] = 21.21, ["Fly|Ride"] = 105000, ["Neon"] = 11.61, ["Neon|Ride"] = 92.29, ["Mega"] = 143.42, ["Mega|Ride"] = 341}},
    ["rbxassetid://3744706727"] = {name = "Platypus", prices = {["default"] = 85.23, ["Ride"] = 101.07, ["Fly|Ride"] = 137.39, ["Neon"] = 468.06, ["Neon|Fly"] = 707.94, ["Neon|Ride"] = 496.52, ["Neon|Fly|Ride"] = 787.5, ["Mega|Fly|Ride"] = 3255.53}},
    ["rbxassetid://12480556316"] = {name = "Black Macaque", prices = {["default"] = 32.82, ["Ride"] = 62.63, ["Neon"] = 152.4, ["Neon|Ride"] = 203.44, ["Neon|Fly|Ride"] = 262.5, ["Mega|Ride"] = 566.84, ["Mega|Fly|Ride"] = 662.09}},
    ["rbxassetid://4849941000"] = {name = "Dalmatian", prices = {["default"] = 1837.5, ["Ride"] = 1822.56, ["Fly|Ride"] = 1822.56, ["Neon"] = 6368.02, ["Neon|Fly|Ride"] = 5250, ["Mega|Fly|Ride"] = 19669.98}},
    ["rbxassetid://139319822015938"] = {name = "Sea Skeleton Panda", prices = {["default"] = 2.63, ["Fly"] = 65493.84, ["Ride"] = 22.31, ["Fly|Ride"] = 155.93, ["Neon"] = 13.13, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 185.75, ["Mega"] = 54.85, ["Mega|Fly"] = 786.19, ["Mega|Ride"] = 80.07, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://104838807480936"] = {name = "Winter Fawn", prices = {["default"] = 5.25, ["Ride"] = 42.47, ["Fly|Ride"] = 82.69, ["Neon"] = 24.94, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 283.4, ["Mega"] = 98.44, ["Mega|Ride"] = 235.67, ["Mega|Fly|Ride"] = 366.19}},
    ["rbxassetid://100705885132301"] = {name = "Cabbit", prices = {["default"] = 1273.13, ["Fly"] = 1684.35, ["Ride"] = 1378.13, ["Fly|Ride"] = 1260, ["Neon"] = 5661.16, ["Neon|Ride"] = 5377.79, ["Neon|Fly|Ride"] = 3536.21, ["Mega"] = 15994.13, ["Mega|Ride"] = 14494.69, ["Mega|Fly|Ride"] = 12663.36}},
    ["rbxassetid://12480406935"] = {name = "Binturong", prices = {["default"] = 39.31, ["Neon"] = 226.61, ["Neon|Fly|Ride"] = 531.19, ["Mega"] = 763.88, ["Mega|Ride"] = 654.94, ["Mega|Fly|Ride"] = 732.05}},
    ["rbxassetid://73245262062822"] = {name = "Prism Snake", prices = {["default"] = 3.86, ["Ride"] = 45.94, ["Neon"] = 15.68, ["Mega"] = 85.03, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 273.67}},
    ["rbxassetid://113717425344888"] = {name = "Magpie", prices = {["default"] = 2.1, ["Ride"] = 32.82, ["Neon"] = 3.93, ["Neon|Fly"] = 59.53, ["Neon|Ride"] = 36.1, ["Mega"] = 18.38, ["Mega|Ride"] = 68.25}},
    ["rbxassetid://10318105900"] = {name = "Purple Butterfly", prices = {["default"] = 107.63, ["Ride"] = 144.66, ["Fly|Ride"] = 305.66, ["Neon"] = 607.68, ["Neon|Fly|Ride"] = 1074.08, ["Mega"] = 8491.72, ["Mega|Fly|Ride"] = 2288.58}},
    ["rbxassetid://95049698731940"] = {name = "Throwback Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15503941919"] = {name = "Arctic Hare", prices = {["default"] = 2.61, ["Ride"] = 142.23, ["Neon"] = 18.38, ["Neon|Ride"] = 45.78, ["Neon|Fly|Ride"] = 318.42, ["Mega"] = 120.75, ["Mega|Ride"] = 157.12, ["Mega|Fly|Ride"] = 424.6}},
    ["rbxassetid://10274421272"] = {name = "Royal Corgi", prices = {["default"] = 85.74, ["Fly|Ride"] = 457.91, ["Neon|Ride"] = 498.75, ["Neon|Fly|Ride"] = 658.05, ["Mega"] = 3017.44, ["Mega|Ride"] = 2493.75, ["Mega|Fly|Ride"] = 1557.18}},
    ["rbxassetid://13978968837"] = {name = "Bird of Paradise", prices = {["default"] = 6.9, ["Fly"] = 105, ["Fly|Ride"] = 113.57, ["Neon"] = 61.81, ["Neon|Ride"] = 70.35, ["Neon|Fly|Ride"] = 222.02, ["Mega"] = 111.57, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://3261465850"] = {name = "Pink Cat", prices = {["default"] = 216.56, ["Ride"] = 236.25, ["Fly|Ride"] = 305.82, ["Neon|Ride"] = 1051.71, ["Neon|Fly|Ride"] = 811.81, ["Mega|Fly|Ride"] = 3397.52}},
    ["rbxassetid://8969010905"] = {name = "Red Fox", prices = {["default"] = 3.94, ["Fly"] = 57.33, ["Ride"] = 17.05, ["Fly|Ride"] = 39.38, ["Neon"] = 74.24, ["Neon|Ride"] = 31.14, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 185.06, ["Mega|Ride"] = 209.99, ["Mega|Fly|Ride"] = 333.62}},
    ["rbxassetid://3181728128"] = {name = "Red Panda", prices = {["default"] = 2.1, ["Fly"] = 15.73, ["Ride"] = 14.97, ["Fly|Ride"] = 38.26, ["Neon"] = 3.84, ["Neon|Fly"] = 28.88, ["Neon|Ride"] = 15.96, ["Neon|Fly|Ride"] = 52.49, ["Mega"] = 32.82, ["Mega|Ride"] = 38.93, ["Mega|Fly|Ride"] = 101.79}},
    ["rbxassetid://13077769577"] = {name = "Pelican", prices = {["default"] = 964.74, ["Ride"] = 881.21, ["Fly|Ride"] = 984.38, ["Neon|Fly|Ride"] = 4245.35, ["Mega|Fly|Ride"] = 17408.01}},
    ["rbxassetid://115281603518501"] = {name = "DJ Snooze", prices = {["default"] = 3.94, ["Fly"] = 980.19, ["Ride"] = 53.82, ["Neon"] = 21, ["Neon|Ride"] = 91.56, ["Mega"] = 85.22, ["Mega|Ride"] = 195.86, ["Mega|Fly|Ride"] = 313.15}},
    ["rbxassetid://111847888001946"] = {name = "Choco Penguin", prices = {["default"] = 6.56, ["Ride"] = 42.42, ["Fly|Ride"] = 91.8, ["Neon"] = 16, ["Neon|Fly"] = 49.9, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 133.88, ["Mega"] = 142.25, ["Mega|Ride"] = 153.35, ["Mega|Fly|Ride"] = 275.71}},
    ["rbxassetid://4621220487"] = {name = "Panda", prices = {["default"] = 31.12, ["Fly"] = 41.22, ["Ride"] = 32.82, ["Fly|Ride"] = 63.2, ["Neon|Ride"] = 118.01, ["Neon|Fly|Ride"] = 157.35, ["Mega|Fly|Ride"] = 654.94}},
    ["rbxassetid://12917347184"] = {name = "Flower Power Duckling", prices = {["default"] = 11.82, ["Fly"] = 65.63, ["Ride"] = 36.1, ["Fly|Ride"] = 140.44, ["Neon"] = 54.48, ["Neon|Ride"] = 78.56, ["Neon|Fly|Ride"] = 153.36, ["Mega"] = 805.88, ["Mega|Ride"] = 424.6, ["Mega|Fly|Ride"] = 325.5}},
    ["rbxassetid://93775555430694"] = {name = "Pumpkin Friend", prices = {["default"] = 29.74, ["Ride"] = 75.56, ["Fly|Ride"] = 509.22, ["Neon"] = 77.97, ["Neon|Ride"] = 142.23, ["Neon|Fly|Ride"] = 656.25, ["Mega|Ride"] = 336.56, ["Mega|Fly|Ride"] = 413.44}},
    ["rbxassetid://83317902236850"] = {name = "Kakapo", prices = {["default"] = 2.1, ["Ride"] = 98.44, ["Fly|Ride"] = 153.41, ["Neon"] = 2.61, ["Neon|Ride"] = 90.43, ["Mega"] = 15.75, ["Mega|Ride"] = 108.94, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://5862774043"] = {name = "Ghost Bunny", prices = {["default"] = 31.47, ["Fly"] = 45.81, ["Ride"] = 40.69, ["Fly|Ride"] = 91.8, ["Neon"] = 274.66, ["Neon|Fly"] = 288.75, ["Neon|Ride"] = 235.62, ["Neon|Fly|Ride"] = 224.44, ["Mega"] = 3396.69, ["Mega|Fly|Ride"] = 1010.54}},
    ["rbxassetid://10639131895"] = {name = "Spider Crab", prices = {["default"] = 2.1, ["Fly"] = 742.95, ["Ride"] = 17.57, ["Fly|Ride"] = 105, ["Neon"] = 20.61, ["Neon|Ride"] = 41.41, ["Mega"] = 457.72, ["Mega|Ride"] = 1698.36}},
    ["rbxassetid://10193736072"] = {name = "Red Crowned Crane", prices = {["default"] = 2.1, ["Fly"] = 36.1, ["Ride"] = 18.38, ["Fly|Ride"] = 44.59, ["Neon"] = 49.9, ["Mega"] = 706.13, ["Mega|Ride"] = 184.71, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://13804047294"] = {name = "Arctic Tern", prices = {["default"] = 3.93, ["Ride"] = 126, ["Neon"] = 44.58, ["Neon|Fly|Ride"] = 1061.36, ["Mega"] = 210, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://14883937353"] = {name = "Ghost Dog", prices = {["default"] = 19.19, ["Fly"] = 262.49, ["Ride"] = 44.58, ["Fly|Ride"] = 530.69, ["Neon"] = 106.15, ["Neon|Ride"] = 106.15, ["Neon|Fly|Ride"] = 325.84, ["Mega"] = 609.29, ["Mega|Ride"] = 636.89, ["Mega|Fly|Ride"] = 523.95}},
    ["rbxassetid://103241919688695"] = {name = "2025 Birthday Butterfly", prices = {["default"] = 10.49, ["Fly"] = 65.63, ["Neon"] = 21.27, ["Neon|Ride"] = 65.63, ["Mega"] = 78.84}},
    ["rbxassetid://86594144838863"] = {name = "Tree Frog", prices = {["default"] = 2.1, ["Ride"] = 27.61, ["Neon"] = 2.1, ["Neon|Fly"] = 42.47, ["Neon|Ride"] = 65.63, ["Mega"] = 11.58, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://99048375832409"] = {name = "Shih Tzu", prices = {["default"] = 2.1, ["Fly"] = 34.13, ["Ride"] = 39.37, ["Neon"] = 2.1, ["Neon|Ride"] = 17.18, ["Neon|Fly|Ride"] = 99.79, ["Mega"] = 18.38, ["Mega|Ride"] = 40.36, ["Mega|Fly|Ride"] = 106.32}},
    ["rbxassetid://6998403122"] = {name = "Kirin", prices = {["default"] = 2.1, ["Fly"] = 31.17, ["Ride"] = 18.36, ["Fly|Ride"] = 59.04, ["Neon"] = 5.25, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 25.47, ["Neon|Fly|Ride"] = 55.2, ["Mega"] = 59.07, ["Mega|Ride"] = 160.13, ["Mega|Fly|Ride"] = 111.57}},
    ["rbxassetid://15930472964"] = {name = "Gila Monster", prices = {["default"] = 2.1, ["Ride"] = 16.93, ["Fly|Ride"] = 65.63, ["Neon"] = 19.29, ["Mega"] = 138.65}},
    ["rbxassetid://5721843144"] = {name = "Dilophosaurus", prices = {["default"] = 2.1, ["Fly"] = 19.66, ["Ride"] = 17.07, ["Fly|Ride"] = 38.06, ["Neon"] = 15.74, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 142.12, ["Mega"] = 157.5, ["Mega|Ride"] = 142.25, ["Mega|Fly|Ride"] = 363.57}},
    ["rbxassetid://109520235810036"] = {name = "Mini Schnauzer", prices = {["default"] = 61.67, ["Ride"] = 118.02, ["Fly|Ride"] = 396.95, ["Neon"] = 157.1, ["Neon|Ride"] = 305.57, ["Neon|Fly|Ride"] = 492.19, ["Mega"] = 643.13, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 882.09}},
    ["rbxassetid://3181728229"] = {name = "Snow Cat", prices = {["default"] = 2.1, ["Fly"] = 19.48, ["Ride"] = 14.43, ["Fly|Ride"] = 39.38, ["Neon"] = 2.63, ["Neon|Fly"] = 33.07, ["Neon|Ride"] = 19.67, ["Neon|Fly|Ride"] = 42, ["Mega"] = 22.01, ["Mega|Ride"] = 50.96, ["Mega|Fly|Ride"] = 88.15}},
    ["rbxassetid://4506925747"] = {name = "Wolf", prices = {["default"] = 9.18, ["Fly"] = 31.49, ["Ride"] = 27.56, ["Fly|Ride"] = 61.69, ["Neon"] = 27.57, ["Neon|Fly"] = 49.88, ["Neon|Ride"] = 49.86, ["Neon|Fly|Ride"] = 98.78, ["Mega"] = 262.5, ["Mega|Ride"] = 210, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://5862774473"] = {name = "Albino Bat", prices = {["default"] = 13.12, ["Fly"] = 42.42, ["Ride"] = 22.97, ["Fly|Ride"] = 64.32, ["Neon"] = 34.06, ["Neon|Ride"] = 48.49, ["Neon|Fly|Ride"] = 122.07, ["Mega"] = 457.72, ["Mega|Ride"] = 341.25, ["Mega|Fly|Ride"] = 303.19}},
    ["rbxassetid://14978701751"] = {name = "Scarecrow", prices = {["default"] = 2.63, ["Fly"] = 140.38, ["Ride"] = 39.38, ["Fly|Ride"] = 65.63, ["Neon"] = 7.86, ["Neon|Ride"] = 61.57, ["Mega"] = 177.19, ["Mega|Ride"] = 183.75}},
    ["rbxassetid://10235589000"] = {name = "Corgi", prices = {["default"] = 2.1, ["Fly"] = 22.92, ["Ride"] = 15.72, ["Fly|Ride"] = 39.53, ["Neon"] = 3.54, ["Neon|Fly"] = 60.9, ["Neon|Ride"] = 16.16, ["Neon|Fly|Ride"] = 61.57, ["Mega"] = 24.92, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 33.97, ["Mega|Fly|Ride"] = 120.37}},
    ["rbxassetid://103710623311342"] = {name = "Ghost Chick", prices = {["default"] = 2.1, ["Ride"] = 38.07, ["Neon"] = 11.63, ["Neon|Ride"] = 61.81, ["Neon|Fly|Ride"] = 212.28, ["Mega"] = 94.5, ["Mega|Fly"] = 735, ["Mega|Ride"] = 141.75, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://4440866423"] = {name = "Cow", prices = {["default"] = 1023.75, ["Fly"] = 1698.15, ["Ride"] = 1013.25, ["Fly|Ride"] = 1050, ["Neon|Ride"] = 2700.36, ["Neon|Fly|Ride"] = 2349.38, ["Mega|Fly|Ride"] = 7086.19}},
    ["rbxassetid://15093139154"] = {name = "Slime", prices = {["default"] = 52.33, ["Ride"] = 84, ["Fly|Ride"] = 169.83, ["Neon"] = 194.25, ["Neon|Ride"] = 215.62, ["Neon|Fly|Ride"] = 354.38, ["Mega"] = 1378.13, ["Mega|Fly|Ride"] = 1141.88}},
    ["rbxassetid://82170828935980"] = {name = "Dracula Fish", prices = {["default"] = 2.1, ["Fly"] = 62.98, ["Ride"] = 131.25, ["Neon"] = 6.57, ["Neon|Ride"] = 75.66, ["Neon|Fly|Ride"] = 315, ["Mega"] = 34.13, ["Mega|Ride"] = 91.88}},
    ["rbxassetid://11109302289"] = {name = "Zombie Wolf", prices = {["default"] = 29.86, ["Ride"] = 48.84, ["Fly|Ride"] = 113.57, ["Neon"] = 164.07, ["Neon|Ride"] = 183.75, ["Neon|Fly|Ride"] = 261.19, ["Mega"] = 1251.86, ["Mega|Ride"] = 777.69, ["Mega|Fly|Ride"] = 796.45}},
    ["rbxassetid://15369729071"] = {name = "Nutcracker Squirrel", prices = {["default"] = 4.24, ["Ride"] = 32.82, ["Neon"] = 27.57, ["Neon|Ride"] = 68.69, ["Neon|Fly|Ride"] = 228.89, ["Mega"] = 144.38, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 933.05}},
    ["rbxassetid://9800792849"] = {name = "Goat", prices = {["default"] = 216.57, ["Fly"] = 915.8, ["Ride"] = 255.94, ["Fly|Ride"] = 348.13, ["Neon|Ride"] = 1273.13, ["Neon|Fly|Ride"] = 1413.71, ["Mega|Fly|Ride"] = 3936.19}},
    ["rbxassetid://12509687499"] = {name = "Banded Palm Civet", prices = {["default"] = 2.63, ["Ride"] = 52.5, ["Fly|Ride"] = 202.64, ["Neon"] = 8.51, ["Neon|Ride"] = 57.33, ["Neon|Fly|Ride"] = 142.23, ["Mega"] = 83.87, ["Mega|Fly"] = 283.42, ["Mega|Fly|Ride"] = 1311.19}},
    ["rbxassetid://10381386150"] = {name = "Rhino Beetle", prices = {["default"] = 2.1, ["Neon"] = 105, ["Mega"] = 91.56, ["Mega|Ride"] = 72.19}},
    ["rbxassetid://130734656883878"] = {name = "Merry Mistletroll", prices = {["default"] = 15.74, ["Fly"] = 39.38, ["Ride"] = 69.57, ["Neon"] = 76, ["Neon|Ride"] = 212.28, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 672.98, ["Mega|Ride"] = 358.79, ["Mega|Fly|Ride"] = 411.64}},
    ["rbxassetid://15923337068"] = {name = "Oryx", prices = {["default"] = 2.1, ["Ride"] = 70.88, ["Neon"] = 23.37, ["Neon|Ride"] = 131.25, ["Mega"] = 242.61, ["Mega|Ride"] = 457.72, ["Mega|Fly|Ride"] = 452.01}},
    ["rbxassetid://6245080365"] = {name = "Ox", prices = {["default"] = 2.1, ["Fly"] = 15.81, ["Ride"] = 13.13, ["Fly|Ride"] = 39.37, ["Neon"] = 2.1, ["Neon|Fly"] = 23.63, ["Neon|Ride"] = 17.18, ["Neon|Fly|Ride"] = 48.82, ["Mega"] = 35.44, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 142.25}},
    ["rbxassetid://13810870050"] = {name = "African Wild Dog", prices = {["default"] = 5240.55, ["Ride"] = 4068.75, ["Fly|Ride"] = 3937.5, ["Neon"] = 31840.05, ["Neon|Fly|Ride"] = 15750, ["Mega|Fly|Ride"] = 56611.01}},
    ["rbxassetid://12596400214"] = {name = "Goldfish", prices = {["default"] = 14.37, ["Ride"] = 56.44, ["Neon"] = 126, ["Mega"] = 277.6, ["Mega|Ride"] = 403.37, ["Mega|Fly|Ride"] = 424.6}},
    ["rbxassetid://4736656915"] = {name = "Australian Kelpie", prices = {["default"] = 2.1, ["Fly"] = 32.91, ["Ride"] = 20.52, ["Fly|Ride"] = 38.21, ["Neon"] = 13.48, ["Neon|Fly"] = 22.91, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 72.16, ["Mega"] = 92.36, ["Mega|Ride"] = 122.45, ["Mega|Fly|Ride"] = 170.63}},
    ["rbxassetid://3743711305"] = {name = "Crocodile", prices = {["default"] = 380.63, ["Fly"] = 663.96, ["Ride"] = 420, ["Fly|Ride"] = 492.85, ["Neon"] = 3281.25, ["Neon|Ride"] = 1181.25, ["Neon|Fly|Ride"] = 1050, ["Mega|Fly|Ride"] = 5237.28}},
    ["rbxassetid://74373220330198"] = {name = "Officer Gibbon", prices = {["default"] = 3.93, ["Ride"] = 39.38, ["Neon"] = 26.25, ["Neon|Ride"] = 291.38, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 78.75, ["Mega|Fly|Ride"] = 577.5}},
    ["rbxassetid://18508184138"] = {name = "Peregrine Falcon", prices = {["default"] = 15.72, ["Ride"] = 31.5, ["Neon"] = 49.88, ["Neon|Fly"] = 177.26, ["Neon|Ride"] = 142.23, ["Neon|Fly|Ride"] = 274.66, ["Mega"] = 278.25, ["Mega|Ride"] = 360.94}},
    ["rbxassetid://92389214029179"] = {name = "Kaijunior", prices = {["default"] = 2.1, ["Ride"] = 17.33, ["Neon"] = 5.24, ["Neon|Ride"] = 25.47, ["Neon|Fly|Ride"] = 84.92, ["Mega"] = 45.78, ["Mega|Ride"] = 55.16, ["Mega|Fly|Ride"] = 153.35}},
    ["rbxassetid://3409443986"] = {name = "Flamingo", prices = {["default"] = 598.5, ["Fly"] = 763.56, ["Ride"] = 653.57, ["Fly|Ride"] = 647.07, ["Neon|Fly|Ride"] = 2205, ["Mega|Fly|Ride"] = 7784.79}},
    ["rbxassetid://126933432685319"] = {name = "Cattuccino", prices = {["default"] = 3.82, ["Ride"] = 68.13, ["Neon"] = 15.69, ["Neon|Ride"] = 82.43, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 103.95, ["Mega|Ride"] = 139.62, ["Mega|Fly|Ride"] = 256.71}},
    ["rbxassetid://11631390464"] = {name = "Ermine", prices = {["default"] = 6.56, ["Fly"] = 236.25, ["Ride"] = 59.07, ["Fly|Ride"] = 141.75, ["Neon"] = 19.67, ["Neon|Ride"] = 66.88, ["Neon|Fly|Ride"] = 137.82, ["Mega"] = 210.18, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://4708551221"] = {name = "Emu", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 15.74, ["Neon"] = 10.5, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 76.13, ["Mega"] = 137.32, ["Mega|Ride"] = 114.19, ["Mega|Fly|Ride"] = 200.82}},
    ["rbxassetid://16088266364"] = {name = "Burning Bunny", prices = {["default"] = 19.65, ["Ride"] = 32.82, ["Fly|Ride"] = 122.07, ["Neon"] = 169.43, ["Neon|Fly"] = 354.5, ["Neon|Ride"] = 157.1, ["Mega"] = 708.02, ["Mega|Fly|Ride"] = 704.83}},
    ["rbxassetid://80832101513100"] = {name = "2026 Birthday Butterfly", prices = {["default"] = 2.1, ["Fly|Ride"] = 262.5, ["Neon"] = 3.82, ["Neon|Fly|Ride"] = 317.36, ["Mega"] = 19.69, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 153.35}},
    ["rbxassetid://14639007389"] = {name = "Caterpillar", prices = {["default"] = 334.69, ["Ride"] = 419.24, ["Fly|Ride"] = 485.63, ["Neon"] = 2122.68, ["Neon|Fly|Ride"] = 1710.9, ["Mega|Ride"] = 8925.46, ["Mega|Fly|Ride"] = 7350}},
    ["rbxassetid://82920146813845"] = {name = "Little Lamb", prices = {["default"] = 2.1, ["Ride"] = 42.56, ["Neon"] = 6.35, ["Neon|Ride"] = 42.42, ["Neon|Fly|Ride"] = 236.25, ["Mega"] = 71.13, ["Mega|Ride"] = 157.4, ["Mega|Fly|Ride"] = 244.89}},
    ["rbxassetid://96424154406922"] = {name = "Crimson Cape", prices = {["default"] = 2.1, ["Ride"] = 25.19, ["Neon"] = 3.93, ["Neon|Ride"] = 142.23, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 27.78, ["Mega|Ride"] = 118.12, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://109008428989602"] = {name = "Pangolin", prices = {["default"] = 2.1, ["Ride"] = 29.96, ["Neon"] = 3.82, ["Neon|Ride"] = 57.28, ["Mega"] = 25.69, ["Mega|Fly"] = 37.16, ["Mega|Ride"] = 59.01, ["Mega|Fly|Ride"] = 229.69}},
    ["rbxassetid://16722909218"] = {name = "Floral Eggy", prices = {["default"] = 3.94, ["Ride"] = 19.69, ["Fly|Ride"] = 106.15, ["Neon"] = 14.18, ["Mega|Ride"] = 113.58}},
    ["rbxassetid://76735046136809"] = {name = "Frostbite Cub", prices = {["default"] = 26.23, ["Ride"] = 47.25, ["Fly|Ride"] = 148.26, ["Neon"] = 85.24, ["Neon|Ride"] = 98.43, ["Neon|Fly|Ride"] = 336.67, ["Mega"] = 393.75, ["Mega|Ride"] = 422.63, ["Mega|Fly|Ride"] = 492.19}},
    ["rbxassetid://15684947715"] = {name = "Quokka", prices = {["default"] = 22.1, ["Ride"] = 78.75, ["Fly|Ride"] = 276.94, ["Neon"] = 80.38, ["Neon|Ride"] = 129.29, ["Neon|Fly|Ride"] = 186.38, ["Mega"] = 370.62, ["Mega|Ride"] = 446.86, ["Mega|Fly|Ride"] = 488.24}},
    ["rbxassetid://5721843001"] = {name = "Deinonychus", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 15.74, ["Fly|Ride"] = 44.63, ["Neon"] = 18.38, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 76.69, ["Mega"] = 265.79, ["Mega|Ride"] = 148.97, ["Mega|Fly|Ride"] = 232.47}},
    ["rbxassetid://16999461770"] = {name = "Inmate Capuchin Monkey", prices = {["default"] = 10.54, ["Ride"] = 45.2, ["Neon"] = 212.08, ["Mega"] = 442.86, ["Mega|Ride"] = 822.65}},
    ["rbxassetid://119664699815373"] = {name = "Frozen Penguin", prices = {["default"] = 2.1, ["Fly"] = 196.88, ["Ride"] = 19.69, ["Fly|Ride"] = 362.25, ["Neon"] = 7.82, ["Neon|Ride"] = 65.63, ["Mega"] = 71.08, ["Mega|Ride"] = 124.29, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://5067924307"] = {name = "Business Monkey", prices = {["default"] = 709.46, ["Fly"] = 72.19, ["Ride"] = 27.83, ["Fly|Ride"] = 50.95, ["Neon|Ride"] = 376.79, ["Neon|Fly|Ride"] = 161.39, ["Mega"] = 1050, ["Mega|Ride"] = 580.63, ["Mega|Fly|Ride"] = 693}},
    ["rbxassetid://126192643157832"] = {name = "Manta Ray", prices = {["default"] = 49.09, ["Neon"] = 142.48, ["Mega|Ride"] = 424.6, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://4440866911"] = {name = "Silly Duck", prices = {["default"] = 44.98, ["Fly"] = 118.13, ["Ride"] = 78.75, ["Fly|Ride"] = 126, ["Neon"] = 240.94, ["Neon|Fly"] = 426.67, ["Neon|Ride"] = 279.72, ["Neon|Fly|Ride"] = 360.87, ["Mega|Ride"] = 1132.6, ["Mega|Fly|Ride"] = 1266.75}},
    ["rbxassetid://110544962124445"] = {name = "Cake Friend", prices = {["default"] = 52.5, ["Fly"] = 142.23, ["Ride"] = 78.75, ["Fly|Ride"] = 283.4, ["Neon"] = 158.74, ["Neon|Ride"] = 212.75, ["Neon|Fly|Ride"] = 227.14, ["Mega"] = 535.25, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://16127157068"] = {name = "Rice Cake Rabbit", prices = {["default"] = 27.18, ["Ride"] = 72.19, ["Neon"] = 134.8, ["Neon|Ride"] = 251.99, ["Mega"] = 563.64, ["Mega|Ride"] = 619.9, ["Mega|Fly|Ride"] = 611.06}},
    ["rbxassetid://7734900613"] = {name = "Halloween Evil Dachshund", prices = {["default"] = 5.13, ["Fly"] = 55.06, ["Ride"] = 28.88, ["Fly|Ride"] = 283.4, ["Neon"] = 56.1, ["Neon|Fly"] = 420, ["Neon|Ride"] = 65.63, ["Mega"] = 397.69, ["Mega|Ride"] = 446.25, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://9664282145"] = {name = "Robot", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 15.74, ["Fly|Ride"] = 36.86, ["Neon"] = 3.92, ["Neon|Ride"] = 28.68, ["Neon|Fly|Ride"] = 91.87, ["Mega"] = 23.24, ["Mega|Fly"] = 142.25, ["Mega|Ride"] = 49.9, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://3261465791"] = {name = "Pink Egg", prices = {["default"] = 1015.88}},
    ["rbxassetid://126725051633301"] = {name = "Headless Horse", prices = {["default"] = 22.97, ["Ride"] = 45.94, ["Fly|Ride"] = 90.45, ["Neon"] = 84.92, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 199.14, ["Mega"] = 498.75, ["Mega|Ride"] = 422.48, ["Mega|Fly|Ride"] = 1114.23}},
    ["rbxassetid://88554799028713"] = {name = "Sneak Weasel", prices = {["default"] = 2.1, ["Ride"] = 56.44, ["Neon"] = 2.1, ["Neon|Ride"] = 113.57, ["Neon|Fly|Ride"] = 292.57, ["Mega"] = 28.01, ["Mega|Ride"] = 84, ["Mega|Fly|Ride"] = 142.94}},
    ["rbxassetid://14639008203"] = {name = "English Sheepdog", prices = {["default"] = 39.38, ["Ride"] = 763.56, ["Neon"] = 174.41, ["Neon|Ride"] = 414.75, ["Neon|Fly|Ride"] = 544.69, ["Mega"] = 711.38, ["Mega|Ride"] = 683.6, ["Mega|Fly|Ride"] = 668.52}},
    ["rbxassetid://133131190079833"] = {name = "Oakee", prices = {["default"] = 2.1, ["Neon"] = 2.61, ["Mega"] = 15.23, ["Mega|Ride"] = 137.32}},
    ["rbxassetid://79856043024325"] = {name = "Chestnut Glyptodon", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Mega"] = 19.69, ["Mega|Ride"] = 102.92, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://12720028898"] = {name = "Hare", prices = {["default"] = 111.57, ["Ride"] = 144.38, ["Fly|Ride"] = 305.66, ["Neon"] = 472.5, ["Neon|Ride"] = 519.03, ["Neon|Fly|Ride"] = 566.77, ["Mega|Ride"] = 6293.59, ["Mega|Fly|Ride"] = 1903.13}},
    ["rbxassetid://16897788024"] = {name = "Capuchin Monkey", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 14.44, ["Fly|Ride"] = 153.41, ["Neon"] = 7.87, ["Neon|Ride"] = 23.63, ["Mega"] = 142.25, ["Mega|Ride"] = 274.64, ["Mega|Fly|Ride"] = 240.97}},
    ["rbxassetid://121639546210522"] = {name = "Amber Butterfly", prices = {["default"] = 2.1, ["Fly"] = 38.94, ["Fly|Ride"] = 86.63, ["Neon"] = 4.2, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 106.15, ["Mega"] = 32.82, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 166.52}},
    ["rbxassetid://79005166120532"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 23.63, ["Neon"] = 2.1, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 21.88, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 219.19}},
    ["rbxassetid://138741319376538"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 144.38, ["Ride"] = 91.87, ["Neon"] = 2.63, ["Neon|Ride"] = 65.63, ["Mega"] = 42.68, ["Mega|Ride"] = 65.83}},
    ["rbxassetid://133558151150234"] = {name = "Black Widow", prices = {["default"] = 31.16, ["Ride"] = 107.62, ["Fly|Ride"] = 127.1, ["Neon"] = 278.24, ["Neon|Ride"] = 406.88, ["Neon|Fly|Ride"] = 695.63, ["Mega"] = 1416.01, ["Mega|Ride"] = 1443.75, ["Mega|Fly|Ride"] = 1373.15}},
    ["rbxassetid://122945704087152"] = {name = "Chilling Spider", prices = {["default"] = 2.1, ["Neon"] = 13.12, ["Neon|Ride"] = 110.44, ["Mega"] = 157.12, ["Mega|Ride"] = 261.85}},
    ["rbxassetid://1373237029"] = {name = "Big Head Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://2657668946"] = {name = "Cure All Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://1373237971"] = {name = "Grow Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4315743582"] = {name = "Honey Badger", prices = {["default"] = 343.74, ["Ride"] = 341.25, ["Fly|Ride"] = 456.78, ["Neon"] = 1829.31, ["Neon|Ride"] = 1313.95, ["Neon|Fly|Ride"] = 1405.69, ["Mega|Fly|Ride"] = 3675}},
    ["rbxassetid://1373208271"] = {name = "Hyperspeed Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4047157976"] = {name = "Fly Potion", prices = {["default"] = 65.49}},
    ["rbxassetid://3342628435"] = {name = "Ride Potion", prices = {["default"] = 40.65}},
    ["rbxassetid://1509389697"] = {name = "Adopt Me Boy Scooter", prices = {["default"] = 20.97}},
    ["rbxassetid://1509384540"] = {name = "Adopt Me Girl Scooter", prices = {["default"] = 15.74}},
    ["rbxassetid://1256627798"] = {name = "Adopt Me Snowboard 1", prices = {["default"] = 43.32}},
    ["rbxassetid://1256627585"] = {name = "Adopt Me Snowboard 2", prices = {["default"] = 68.25}},
    ["rbxassetid://2782643682"] = {name = "Axel", prices = {["default"] = 8.71}},
    ["rbxassetid://3009779146"] = {name = "Banana Car", prices = {["default"] = 5.84}},
    ["rbxassetid://1306904296"] = {name = "Bathtub", prices = {["default"] = 219.18}},
    ["rbxassetid://1307341557"] = {name = "Bethink Skateboard", prices = {["default"] = 16.53}},
    ["rbxassetid://908269395"] = {name = "Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://1509319125"] = {name = "Black Scooter", prices = {["default"] = 41.85}},
    ["rbxassetid://1306898658"] = {name = "Black Skateboard", prices = {["default"] = 8.82}},
    ["rbxassetid://1256625297"] = {name = "Black Snowboard", prices = {["default"] = 9.19}},
    ["rbxassetid://1266478264"] = {name = "Blue Neon Snowboard", prices = {["default"] = 918.75}},
    ["rbxassetid://4800244517"] = {name = "Blue Rider", prices = {["default"] = 2.1}},
    ["rbxassetid://1509318734"] = {name = "Blue Scooter", prices = {["default"] = 7.87}},
    ["rbxassetid://1306898360"] = {name = "Blue Skateboard", prices = {["default"] = 10.63}},
    ["rbxassetid://1256625905"] = {name = "Blue Snowboard", prices = {["default"] = 10.5}},
    ["rbxassetid://7165481985"] = {name = "Bubble Car", prices = {["default"] = 3.71}},
    ["rbxassetid://12115176522"] = {name = "Toxic Barrel", prices = {["default"] = 6.19}},
    ["rbxassetid://2657667116"] = {name = "Bunny Carriage", prices = {["default"] = 775.48}},
    ["rbxassetid://6475610034"] = {name = "Butterfly Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264167"] = {name = "Camper Van", prices = {["default"] = 2.1}},
    ["rbxassetid://2758237053"] = {name = "Car", prices = {["default"] = 2.1}},
    ["rbxassetid://14465252948"] = {name = "Super Jetpack", prices = {["default"] = 685.86}},
    ["rbxassetid://4754697599"] = {name = "Choo Choo Train", prices = {["default"] = 7.86}},
    ["rbxassetid://2408035766"] = {name = "Cloud", prices = {["default"] = 1370.25}},
    ["rbxassetid://5057099424"] = {name = "Clown Car", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099515"] = {name = "Clown Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2860616529"] = {name = "Convertible", prices = {["default"] = 86.6}},
    ["rbxassetid://4470750671"] = {name = "Cookie Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8203695278"] = {name = "Snowmobile", prices = {["default"] = 5.49}},
    ["rbxassetid://8243269978"] = {name = "Zamboni", prices = {["default"] = 2.1}},
    ["rbxassetid://1509385561"] = {name = "Cupcake Scooter", prices = {["default"] = 18.38}},
    ["rbxassetid://4822522305"] = {name = "Daisy Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8517689681"] = {name = "Landsailer", prices = {["default"] = 2.1}},
    ["rbxassetid://8566306089"] = {name = "Trireme", prices = {["default"] = 2.1}},
    ["rbxassetid://6504033614"] = {name = "Dino Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://1512774745"] = {name = "Doge Scooter", prices = {["default"] = 23.41}},
    ["rbxassetid://1307341942"] = {name = "Doge Skateboard", prices = {["default"] = 46.8}},
    ["rbxassetid://3486906742"] = {name = "Dogmobile", prices = {["default"] = 61.69}},
    ["rbxassetid://2880427418"] = {name = "Donut Cycle", prices = {["default"] = 14.44}},
    ["rbxassetid://3486907843"] = {name = "Donut Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2782643731"] = {name = "Douglas", prices = {["default"] = 68.25}},
    ["rbxassetid://1509391407"] = {name = "Duck Scooter", prices = {["default"] = 59.83}},
    ["rbxassetid://9291032374"] = {name = "Egg Delivery Machine", prices = {["default"] = 3.94}},
    ["rbxassetid://1509377123"] = {name = "Emoji Scooter", prices = {["default"] = 198.72}},
    ["rbxassetid://9973767611"] = {name = "Harvest Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://9973768669"] = {name = "Tractor", prices = {["default"] = 2.1}},
    ["rbxassetid://1307341332"] = {name = "Fidget Skateboard", prices = {["default"] = 21.08}},
    ["rbxassetid://1306904101"] = {name = "Fissy Skateboard", prices = {["default"] = 22.3}},
    ["rbxassetid://4823285384"] = {name = "Flower Wagon", prices = {["default"] = 7.87}},
    ["rbxassetid://7475653998"] = {name = "Fossil Paw Helicopter", prices = {["default"] = 5.25}},
    ["rbxassetid://9406027381"] = {name = "Starter Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://6475609765"] = {name = "Futuristic Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291832"] = {name = "Ghost Vehicle", prices = {["default"] = 1443.75}},
    ["rbxassetid://10905638416"] = {name = "Ancient Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760422"] = {name = "Bat Face Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://10919870588"] = {name = "Dapper Friend Carrier", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760559"] = {name = "Dirt Bike Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10967588257"] = {name = "Hot Tub Muscle Car", prices = {["default"] = 93.19}},
    ["rbxassetid://10905207734"] = {name = "Soapy Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9037078630"] = {name = "Horse And Carriage", prices = {["default"] = 265.92}},
    ["rbxassetid://10913434990"] = {name = "Unstable Triangle Car", prices = {["default"] = 2.63}},
    ["rbxassetid://8979306571"] = {name = "Wizard Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1512770654"] = {name = "Glass Scooter", prices = {["default"] = 8.81}},
    ["rbxassetid://1306903971"] = {name = "Glass Skateboard", prices = {["default"] = 15.53}},
    ["rbxassetid://1256627375"] = {name = "Glass Snowboard", prices = {["default"] = 43.32}},
    ["rbxassetid://1064481531"] = {name = "GoKart", prices = {["default"] = 177.18}},
    ["rbxassetid://1509326491"] = {name = "Gold Scooter", prices = {["default"] = 8.08}},
    ["rbxassetid://1306902802"] = {name = "Gold Skateboard", prices = {["default"] = 12.29}},
    ["rbxassetid://12519249137"] = {name = "Bumper Car", prices = {["default"] = 2.1}},
    ["rbxassetid://12519249424"] = {name = "Circus Ball Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265134428"] = {name = "Green Neon Snowboard", prices = {["default"] = 11472.11}},
    ["rbxassetid://7839195952"] = {name = "Halloween Black Ponycycle", prices = {["default"] = 12.94}},
    ["rbxassetid://11119263404"] = {name = "Headless Horseman's Biplane", prices = {["default"] = 3.93}},
    ["rbxassetid://10920073281"] = {name = "Throwing Knife Target", prices = {["default"] = 2.1}},
    ["rbxassetid://10920073157"] = {name = "Shadow Rider", prices = {["default"] = 16.93}},
    ["rbxassetid://11125166616"] = {name = "Unicorn Zombie Ponycycle", prices = {["default"] = 9.18}},
    ["rbxassetid://2848331544"] = {name = "Heart Hoverboard", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670919"] = {name = "Horse Cycle", prices = {["default"] = 97.13}},
    ["rbxassetid://3163531592"] = {name = "Traveling House", prices = {["default"] = 13.57}},
    ["rbxassetid://4382798606"] = {name = "Hoverboard", prices = {["default"] = 10.85}},
    ["rbxassetid://6475613264"] = {name = "Hovercar", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807001"] = {name = "Human Bubble", prices = {["default"] = 2.1}},
    ["rbxassetid://4588192578"] = {name = "Ice Cream Truck", prices = {["default"] = 12.96}},
    ["rbxassetid://4470749585"] = {name = "Ice Queen Sleigh", prices = {["default"] = 2.1}},
    ["rbxassetid://1509333762"] = {name = "Ice Scooter", prices = {["default"] = 8.81}},
    ["rbxassetid://6504033516"] = {name = "Imagination Box", prices = {["default"] = 4.19}},
    ["rbxassetid://10619155042"] = {name = "Street Racer", prices = {["default"] = 14.44}},
    ["rbxassetid://2749267159"] = {name = "Limo", prices = {["default"] = 2.1}},
    ["rbxassetid://8665606953"] = {name = "Dragon Train", prices = {["default"] = 115.08}},
    ["rbxassetid://11758583286"] = {name = "Crescent Moon Car", prices = {["default"] = 253.41}},
    ["rbxassetid://6276452323"] = {name = "Lunar Muscle Car", prices = {["default"] = 2.63}},
    ["rbxassetid://7165482478"] = {name = "Magical Girl Car", prices = {["default"] = 6.56}},
    ["rbxassetid://7368045552"] = {name = "Magical Princess Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1306902978"] = {name = "Melon Skateboard", prices = {["default"] = 65.19}},
    ["rbxassetid://3009779540"] = {name = "Monocycle", prices = {["default"] = 26.21}},
    ["rbxassetid://1512742703"] = {name = "Mono-Moped", prices = {["default"] = 102.13}},
    ["rbxassetid://2758236960"] = {name = "Moped", prices = {["default"] = 32.99}},
    ["rbxassetid://2758237011"] = {name = "Motorcycle", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264226"] = {name = "Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://1509342852"] = {name = "Neon Black Scooter", prices = {["default"] = 18357.2}},
    ["rbxassetid://1306911569"] = {name = "Neon Black Skateboard", prices = {["default"] = 70.03}},
    ["rbxassetid://1509338320"] = {name = "Neon Blue Scooter", prices = {["default"] = 39.38}},
    ["rbxassetid://1306907175"] = {name = "Neon Blue Skateboard", prices = {["default"] = 32.82}},
    ["rbxassetid://1509342200"] = {name = "Neon Green Scooter", prices = {["default"] = 19.69}},
    ["rbxassetid://1306907671"] = {name = "Neon Green Skateboard", prices = {["default"] = 36.16}},
    ["rbxassetid://1509338451"] = {name = "Neon Orange Scooter", prices = {["default"] = 22.32}},
    ["rbxassetid://1306907450"] = {name = "Neon Orange Skateboard", prices = {["default"] = 52.45}},
    ["rbxassetid://1509339156"] = {name = "Neon Pink Scooter", prices = {["default"] = 78.72}},
    ["rbxassetid://1306911771"] = {name = "Neon Pink Skateboard", prices = {["default"] = 52.45}},
    ["rbxassetid://1509341495"] = {name = "Neon Red Scooter", prices = {["default"] = 59.57}},
    ["rbxassetid://1306907886"] = {name = "Neon Red Skateboard", prices = {["default"] = 43.32}},
    ["rbxassetid://1256625563"] = {name = "Orange Neon Snowboard", prices = {["default"] = 43.32}},
    ["rbxassetid://1509340494"] = {name = "Neon White Scooter", prices = {["default"] = 71.28}},
    ["rbxassetid://1309919907"] = {name = "Neon White Skateboard", prices = {["default"] = 110.96}},
    ["rbxassetid://2860616613"] = {name = "Offroader", prices = {["default"] = 2.1}},
    ["rbxassetid://1265130049"] = {name = "Pink Neon Snowboard", prices = {["default"] = 5197.5}},
    ["rbxassetid://1509329807"] = {name = "Pink Scooter", prices = {["default"] = 7.29}},
    ["rbxassetid://1306898507"] = {name = "Pink Skateboard", prices = {["default"] = 9.19}},
    ["rbxassetid://4361545125"] = {name = "Pizza Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://7368040075"] = {name = "Plant Powered Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9837424665"] = {name = "Rainbow Trail Magic Carpet", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601262"] = {name = "Prince Carriage", prices = {["default"] = 6.57}},
    ["rbxassetid://2854601314"] = {name = "Princess Carriage", prices = {["default"] = 17.05}},
    ["rbxassetid://4115248893"] = {name = "Pumpkin Carriage", prices = {["default"] = 36.09}},
    ["rbxassetid://7475654312"] = {name = "Racing Monoplane", prices = {["default"] = 2.1}},
    ["rbxassetid://10967874847"] = {name = "Galleon", prices = {["default"] = 2.1}},
    ["rbxassetid://10967808228"] = {name = "Old Sail Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992442"] = {name = "RGB Monster Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992324"] = {name = "RGB UFO", prices = {["default"] = 2.1}},
    ["rbxassetid://5882026006"] = {name = "Ribcage Carriage", prices = {["default"] = 5.2}},
    ["rbxassetid://1265128894"] = {name = "Roblox Snowboard", prices = {["default"] = 590.62}},
    ["rbxassetid://4797807111"] = {name = "Rocket Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://7368052482"] = {name = "Rocket Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://1257419042"] = {name = "Rocket Sled", prices = {["default"] = 801.94}},
    ["rbxassetid://4564588042"] = {name = "Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601162"] = {name = "Royal Carriage", prices = {["default"] = 12.33}},
    ["rbxassetid://13741294258"] = {name = "Giant Cheetah Mount", prices = {["default"] = 720.57}},
    ["rbxassetid://4470749525"] = {name = "Santa's Sleigh", prices = {["default"] = 11.8}},
    ["rbxassetid://4470749209"] = {name = "Sled", prices = {["default"] = 2.1}},
    ["rbxassetid://9342853829"] = {name = "Snow Plow", prices = {["default"] = 2.1}},
    ["rbxassetid://9343367876"] = {name = "Tundra Exploration Machine", prices = {["default"] = 2.1}},
    ["rbxassetid://1265142495"] = {name = "Snow Snowboard", prices = {["default"] = 382.92}},
    ["rbxassetid://7165482648"] = {name = "Speedboat", prices = {["default"] = 2.1}},
    ["rbxassetid://12719600101"] = {name = "Daisymobile", prices = {["default"] = 41.93}},
    ["rbxassetid://12792507038"] = {name = "Flower Truck", prices = {["default"] = 112.88}},
    ["rbxassetid://12996592162"] = {name = "Lavender Teapot Carriage", prices = {["default"] = 27.57}},
    ["rbxassetid://12996592079"] = {name = "Rose Petal Carriage", prices = {["default"] = 217.88}},
    ["rbxassetid://12996592010"] = {name = "Royal Crown Carriage", prices = {["default"] = 28.67}},
    ["rbxassetid://6504033423"] = {name = "Squirrel Car", prices = {["default"] = 2.1}},
    ["rbxassetid://6798176757"] = {name = "Standard Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://6797010981"] = {name = "Standard Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10224002323"] = {name = "Emperor's Chariot", prices = {["default"] = 10.6}},
    ["rbxassetid://10202931873"] = {name = "Orchid Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://10202932215"] = {name = "Hovercraft", prices = {["default"] = 2.1}},
    ["rbxassetid://10224209770"] = {name = "Planetary Core Car", prices = {["default"] = 2.1}},
    ["rbxassetid://10203332627"] = {name = "Medieval Wagon", prices = {["default"] = 2.1}},
    ["rbxassetid://13607580379"] = {name = "Beach Buggy", prices = {["default"] = 3.93}},
    ["rbxassetid://13683681091"] = {name = "Beachgoer", prices = {["default"] = 4.86}},
    ["rbxassetid://13683679951"] = {name = "Crabby Cruiser", prices = {["default"] = 525}},
    ["rbxassetid://3579315827"] = {name = "Surfboard", prices = {["default"] = 2.1}},
    ["rbxassetid://3186425945"] = {name = "SUV", prices = {["default"] = 3.94}},
    ["rbxassetid://1614139188"] = {name = "Multi-Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8727492188"] = {name = "Black Cab", prices = {["default"] = 3.14}},
    ["rbxassetid://8727477150"] = {name = "Yellow Taxi Cab", prices = {["default"] = 2.63}},
    ["rbxassetid://2783002443"] = {name = "Tiffany", prices = {["default"] = 8.71}},
    ["rbxassetid://3206264796"] = {name = "Tiny Convertible", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671636"] = {name = "Unicorn Cycle", prices = {["default"] = 192.73}},
    ["rbxassetid://3142180107"] = {name = "Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231299"] = {name = "Bicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506670"] = {name = "Family Car", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231666"] = {name = "Classic Helicopter", prices = {["default"] = 2.1}},
    ["rbxassetid://8860682054"] = {name = "Classic Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231811"] = {name = "Motorbike", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506795"] = {name = "Off-Road Car", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506884"] = {name = "Open Top Speeder", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231943"] = {name = "Classic Airplane", prices = {["default"] = 2.1}},
    ["rbxassetid://9108507006"] = {name = "Sports Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8859232022"] = {name = "Tandem Bicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265135075"] = {name = "White Neon Snowboard", prices = {["default"] = 324.19}},
    ["rbxassetid://1509328859"] = {name = "White Scooter", prices = {["default"] = 11.69}},
    ["rbxassetid://1306898856"] = {name = "White Skateboard", prices = {["default"] = 8.7}},
    ["rbxassetid://1256624956"] = {name = "White Snowboard", prices = {["default"] = 10.19}},
    ["rbxassetid://7165482807"] = {name = "Wing Trunk Car", prices = {["default"] = 14.43}},
    ["rbxassetid://8080952782"] = {name = "Festive Deliveries Present Truck", prices = {["default"] = 17.05}},
    ["rbxassetid://8190703270"] = {name = "Festive Deliveries Sleigh", prices = {["default"] = 6.56}},
    ["rbxassetid://7975097837"] = {name = "Festive Ice Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://8190703329"] = {name = "Toy Rescue Helicopter", prices = {["default"] = 13.13}},
    ["rbxassetid://11697121962"] = {name = "Candy Snowmobile", prices = {["default"] = 22.29}},
    ["rbxassetid://11574949668"] = {name = "Giant Snowball", prices = {["default"] = 14.37}},
    ["rbxassetid://11764928443"] = {name = "Gingerbread Sleigh", prices = {["default"] = 41.89}},
    ["rbxassetid://11706055135"] = {name = "Husky Sled", prices = {["default"] = 25.24}},
    ["rbxassetid://11466900358"] = {name = "Icebreaker Ship", prices = {["default"] = 2.1}},
    ["rbxassetid://11768005537"] = {name = "Ice Plane", prices = {["default"] = 9.18}},
    ["rbxassetid://11706157454"] = {name = "Snowblower Toboggan", prices = {["default"] = 2.1}},
    ["rbxassetid://11582939967"] = {name = "Strawberry Shortcake Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://11582928541"] = {name = "Strawberry Shortcake Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807321"] = {name = "Witch's Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1509321524"] = {name = "Wood Scooter", prices = {["default"] = 11.71}},
    ["rbxassetid://1306899055"] = {name = "Wood Skateboard", prices = {["default"] = 15.96}},
    ["rbxassetid://4361544852"] = {name = "Airplane Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4797806115"] = {name = "Angelic Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671618"] = {name = "Anna Rattle", prices = {["default"] = 3.93}},
    ["rbxassetid://4712355837"] = {name = "Astro Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4115251996"] = {name = "Axe Rattle", prices = {["default"] = 6.88}},
    ["rbxassetid://2657667102"] = {name = "Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779116"] = {name = "Balloons", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779170"] = {name = "Banana Plush", prices = {["default"] = 3.93}},
    ["rbxassetid://3009779233"] = {name = "Banana Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248143"] = {name = "Banjo", prices = {["default"] = 6.04}},
    ["rbxassetid://4470749845"] = {name = "Bauble Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468615"] = {name = "Briefcase Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907018"] = {name = "Bubblegum Machine Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046064"] = {name = "Bunny Plush", prices = {["default"] = 14.3}},
    ["rbxassetid://4470749083"] = {name = "Candle", prices = {["default"] = 2.1}},
    ["rbxassetid://6710107927"] = {name = "Candy Cannon", prices = {["default"] = 6851.25}},
    ["rbxassetid://3082046250"] = {name = "Carrot Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035756"] = {name = "Cat Plush", prices = {["default"] = 24.66}},
    ["rbxassetid://3009779289"] = {name = "Caticorn Rattle", prices = {["default"] = 3.36}},
    ["rbxassetid://3082046215"] = {name = "Chocolate Bunny Balloon", prices = {["default"] = 6.4}},
    ["rbxassetid://1257271764"] = {name = "Christmas Cat Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://1257273388"] = {name = "Christmas Doge Rattle", prices = {["default"] = 22.32}},
    ["rbxassetid://4470749153"] = {name = "Cookie Dough Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://10979219546"] = {name = "Cotton Candy Stand", prices = {["default"] = 6.56}},
    ["rbxassetid://4115248463"] = {name = "Creepy Balloon", prices = {["default"] = 4.76}},
    ["rbxassetid://2408035767"] = {name = "Croc Plush", prices = {["default"] = 4.65}},
    ["rbxassetid://4115248599"] = {name = "Crossbow Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468734"] = {name = "Cymbal Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://4822522594"] = {name = "Dandelion Propeller", prices = {["default"] = 5.2}},
    ["rbxassetid://4797806584"] = {name = "Didgeridoo", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779323"] = {name = "Donut Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3454109877"] = {name = "Donut Throw Toy", prices = {["default"] = 39.2}},
    ["rbxassetid://3486907555"] = {name = "Dragon Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779349"] = {name = "Duck Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://1555803323"] = {name = "Egg Rattle", prices = {["default"] = 3.4}},
    ["rbxassetid://2408051109"] = {name = "Elephant Plush", prices = {["default"] = 3.93}},
    ["rbxassetid://4470750254"] = {name = "Elf Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://2657668953"] = {name = "Elf Rattle", prices = {["default"] = 3.89}},
    ["rbxassetid://5882028408"] = {name = "Eyeball Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035763"] = {name = "Fancy Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052395"] = {name = "Fancy Umbrella", prices = {["default"] = 6.56}},
    ["rbxassetid://3009779377"] = {name = "Flower Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291815"] = {name = "Flying Broomstick", prices = {["default"] = 4108.85}},
    ["rbxassetid://3454109803"] = {name = "Football Throw Toy", prices = {["default"] = 90.83}},
    ["rbxassetid://7368042855"] = {name = "Galaxy Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749638"] = {name = "Gift Throw Toy", prices = {["default"] = 2.55}},
    ["rbxassetid://1310513344"] = {name = "Glider", prices = {["default"] = 39.38}},
    ["rbxassetid://6936627177"] = {name = "Golden Maned Unicorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3142180004"] = {name = "Grappling Hook", prices = {["default"] = 2.63}},
    ["rbxassetid://3486907282"] = {name = "Griffin Propeller", prices = {["default"] = 2.63}},
    ["rbxassetid://1419098937"] = {name = "Heart Balloon", prices = {["default"] = 2.63}},
    ["rbxassetid://1419099271"] = {name = "Heart Plushie", prices = {["default"] = 6.4}},
    ["rbxassetid://2848331436"] = {name = "Heart Rattle", prices = {["default"] = 1050}},
    ["rbxassetid://2657670910"] = {name = "Horse Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://3818347838"] = {name = "Hotdog Stand", prices = {["default"] = 3.56}},
    ["rbxassetid://4470749277"] = {name = "Ice Club Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779419"] = {name = "Ice Cream Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4361546643"] = {name = "Ice Cream Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749342"] = {name = "Ice Pick Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052390"] = {name = "Inflatable Sword", prices = {["default"] = 3.92}},
    ["rbxassetid://2408051119"] = {name = "Jackhammer", prices = {["default"] = 15.59}},
    ["rbxassetid://3486908136"] = {name = "Kangaroo Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4822522509"] = {name = "Lavender Bundle", prices = {["default"] = 2.51}},
    ["rbxassetid://3523677453"] = {name = "Lemonade Stand", prices = {["default"] = 3.92}},
    ["rbxassetid://6475613071"] = {name = "Lime Slice Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051107"] = {name = "Llama Plush", prices = {["default"] = 6.08}},
    ["rbxassetid://4661940658"] = {name = "Magic House Door", prices = {["default"] = 19.69}},
    ["rbxassetid://3009779472"] = {name = "Marsh Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779496"] = {name = "Marsh Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://5057099190"] = {name = "Monkey Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099046"] = {name = "Monkey Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779607"] = {name = "Octopus Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749788"] = {name = "Ornament Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670921"] = {name = "Phoenix Plush", prices = {["default"] = 9.19}},
    ["rbxassetid://7368034465"] = {name = "Pink Cat Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544972"] = {name = "Plunger Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051114"] = {name = "Puppy Plush", prices = {["default"] = 4.93}},
    ["rbxassetid://3082046011"] = {name = "Rabbit Rattle", prices = {["default"] = 3.54}},
    ["rbxassetid://2408055079"] = {name = "Rainbow Wand", prices = {["default"] = 3.68}},
    ["rbxassetid://4470749750"] = {name = "Reindeer Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779583"] = {name = "Rocket Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749474"] = {name = "Santa Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750189"] = {name = "Santa Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468835"] = {name = "Scroll Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://6475612857"] = {name = "Shuttle Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5882028350"] = {name = "Skull Drum", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749413"] = {name = "Sleigh Bells Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://6059308940"] = {name = "Snowball Launcher", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671626"] = {name = "Snowman Plush", prices = {["default"] = 3.67}},
    ["rbxassetid://4470749691"] = {name = "Snowman Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750120"] = {name = "Sock Chew Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052387"] = {name = "Squid Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://5061468930"] = {name = "Staff Ingredient", prices = {["default"] = 19.66}},
    ["rbxassetid://6768659222"] = {name = "Standard Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055085"] = {name = "Starpower Wand", prices = {["default"] = 5.25}},
    ["rbxassetid://3009779638"] = {name = "Telescope Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4710374217"] = {name = "Tennis Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4464390422"] = {name = "Turkey Plush", prices = {["default"] = 3.94}},
    ["rbxassetid://3977264097"] = {name = "Unicorn Leash", prices = {["default"] = 6.67}},
    ["rbxassetid://3570154347"] = {name = "Unicorn Plush", prices = {["default"] = 238.18}},
    ["rbxassetid://2408055086"] = {name = "Wooden Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4155284126"] = {name = "Zombie Buffalo Plush", prices = {["default"] = 103.68}},
    ["rbxassetid://4880426741"] = {name = "Adventurer's Hood", prices = {["default"] = 4.24}},
    ["rbxassetid://4880426585"] = {name = "Adventurer's Sword", prices = {["default"] = 5.1}},
    ["rbxassetid://5726048254"] = {name = "Amber Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973461"] = {name = "Angel Wings", prices = {["default"] = 1228.5}},
    ["rbxassetid://6380734633"] = {name = "Antenna", prices = {["default"] = 2.1}},
    ["rbxassetid://4849972567"] = {name = "Aviators", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973554"] = {name = "Bat Wings", prices = {["default"] = 10.39}},
    ["rbxassetid://6380843886"] = {name = "Bee Hive", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734557"] = {name = "Bee Wings", prices = {["default"] = 7.6}},
    ["rbxassetid://4849973352"] = {name = "Beret", prices = {["default"] = 2.1}},
    ["rbxassetid://5881347869"] = {name = "Bewitched Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://5415514537"] = {name = "Black 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415514707"] = {name = "Black Boots", prices = {["default"] = 8.38}},
    ["rbxassetid://5415514845"] = {name = "Black Cozy Hood", prices = {["default"] = 2.63}},
    ["rbxassetid://5415515017"] = {name = "Black Designer Backpack", prices = {["default"] = 18.83}},
    ["rbxassetid://4849975075"] = {name = "Black Fedora", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515284"] = {name = "Black Hightops", prices = {["default"] = 6.55}},
    ["rbxassetid://5415515507"] = {name = "Black Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426690"] = {name = "Black Scarf", prices = {["default"] = 9.17}},
    ["rbxassetid://5415515653"] = {name = "Black Sneakers", prices = {["default"] = 3.66}},
    ["rbxassetid://5444594385"] = {name = "Blue Butterfly Wings", prices = {["default"] = 19.03}},
    ["rbxassetid://4849980085"] = {name = "Blue Cat Ear Headphones", prices = {["default"] = 19.16}},
    ["rbxassetid://5415515800"] = {name = "Blue Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048365"] = {name = "Bone Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426624"] = {name = "Briefcase", prices = {["default"] = 2.1}},
    ["rbxassetid://6706595341"] = {name = "Bunny Ear Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975457"] = {name = "Buttoned Ushanka", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978837"] = {name = "Buzz Off! Skateboard", prices = {["default"] = 6.45}},
    ["rbxassetid://5415516304"] = {name = "Cassette", prices = {["default"] = 3.62}},
    ["rbxassetid://4849975557"] = {name = "Chef Hat", prices = {["default"] = 13.1}},
    ["rbxassetid://6380734302"] = {name = "Cherry Earrings", prices = {["default"] = 3.94}},
    ["rbxassetid://6706591422"] = {name = "Chick Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://6706592723"] = {name = "Chick Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975633"] = {name = "Chicken Hat", prices = {["default"] = 28.73}},
    ["rbxassetid://4849972658"] = {name = "Clout Goggles", prices = {["default"] = 4.9}},
    ["rbxassetid://4849975702"] = {name = "Conductor Hat", prices = {["default"] = 3.94}},
    ["rbxassetid://4936545219"] = {name = "Cutlass", prices = {["default"] = 3.82}},
    ["rbxassetid://4849972740"] = {name = "Cyborg Shades", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037745"] = {name = "Daisy Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7601648534"] = {name = "Eco Blue Reusable Bottle Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542826699"] = {name = "Eco Blue Solar Panel Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810947"] = {name = "Eco Brown Branch Headphones", prices = {["default"] = 5.7}},
    ["rbxassetid://7542815049"] = {name = "Eco Brown Hiking Backpack", prices = {["default"] = 71.28}},
    ["rbxassetid://7542816175"] = {name = "Eco Green Leaf Afro", prices = {["default"] = 2.1}},
    ["rbxassetid://7542816369"] = {name = "Eco Green Leaf Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810810"] = {name = "Eco Orange Leaf Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542820583"] = {name = "Eco Orange Maple Cape", prices = {["default"] = 6.39}},
    ["rbxassetid://7542810709"] = {name = "Eco Orange Maple Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542817978"] = {name = "Eco Orange Maple Leaf Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://7542823324"] = {name = "Eco Orange Pumpkin Eyepatch", prices = {["default"] = 6.45}},
    ["rbxassetid://7542824283"] = {name = "Eco Orange Pumpkin Pie Wings", prices = {["default"] = 49.88}},
    ["rbxassetid://7542813412"] = {name = "Eco Red Cranberry Branch Wings", prices = {["default"] = 32.49}},
    ["rbxassetid://7542821672"] = {name = "Eco Red Mushroom Hood", prices = {["default"] = 2.63}},
    ["rbxassetid://6706593596"] = {name = "Egg Barrette", prices = {["default"] = 2.1}},
    ["rbxassetid://6706594347"] = {name = "Egg Glasses", prices = {["default"] = 3.65}},
    ["rbxassetid://4850383048"] = {name = "Elf Hat", prices = {["default"] = 42.52}},
    ["rbxassetid://4849976006"] = {name = "Explorer Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495463"] = {name = "Eyepatch", prices = {["default"] = 10.97}},
    ["rbxassetid://6060998776"] = {name = "Festive Tree Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278462"] = {name = "Firey Aura", prices = {["default"] = 2.63}},
    ["rbxassetid://4849979365"] = {name = "First Aid Bag", prices = {["default"] = 2.1}},
    ["rbxassetid://6437127230"] = {name = "Flower Collar", prices = {["default"] = 3.59}},
    ["rbxassetid://6380734218"] = {name = "Flower Crown", prices = {["default"] = 6.33}},
    ["rbxassetid://5415517076"] = {name = "Flowery Hair Bow", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048455"] = {name = "Forgotten Flower", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734014"] = {name = "Froggy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://5415517473"] = {name = "Gold Chain", prices = {["default"] = 314.99}},
    ["rbxassetid://5415517604"] = {name = "Gold Circle Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://5415517745"] = {name = "Gold Tiara", prices = {["default"] = 6.4}},
    ["rbxassetid://4849979471"] = {name = "Golden Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730894"] = {name = "Goth Shoes", prices = {["default"] = 91.88}},
    ["rbxassetid://4849976420"] = {name = "Green Lotus", prices = {["default"] = 11.6}},
    ["rbxassetid://7368039312"] = {name = "Growing Flower Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4489907389"] = {name = "Halo", prices = {["default"] = 1833.44}},
    ["rbxassetid://5444594659"] = {name = "Handheld", prices = {["default"] = 2.6}},
    ["rbxassetid://4849976512"] = {name = "Head Chef", prices = {["default"] = 181.13}},
    ["rbxassetid://5067924536"] = {name = "Head Tie", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037642"] = {name = "Headband", prices = {["default"] = 3.94}},
    ["rbxassetid://4849979572"] = {name = "Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521592"] = {name = "Hoop Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991420"] = {name = "Ice Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991330"] = {name = "Ice Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991245"] = {name = "Ice Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973617"] = {name = "Jade Moth Wings", prices = {["default"] = 5.91}},
    ["rbxassetid://4849979214"] = {name = "Jeff's Nametag", prices = {["default"] = 57.33}},
    ["rbxassetid://5415517859"] = {name = "Jetpack", prices = {["default"] = 2.49}},
    ["rbxassetid://5067924626"] = {name = "Kitsune Mask", prices = {["default"] = 3.62}},
    ["rbxassetid://4849973992"] = {name = "Lavender Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730364"] = {name = "Leaf Wings", prices = {["default"] = 3.94}},
    ["rbxassetid://6380730271"] = {name = "Leprechaun Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278902"] = {name = "Luggage", prices = {["default"] = 2.1}},
    ["rbxassetid://5067924890"] = {name = "Monkey King Crown", prices = {["default"] = 27.55}},
    ["rbxassetid://4849977086"] = {name = "Monocle", prices = {["default"] = 9.09}},
    ["rbxassetid://4849979887"] = {name = "Moon Tome", prices = {["default"] = 6.4}},
    ["rbxassetid://4849976759"] = {name = "Morion", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048545"] = {name = "Nautilus Shell Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976912"] = {name = "Ninja Headband", prices = {["default"] = 6.89}},
    ["rbxassetid://6404037449"] = {name = "Orange Backpack", prices = {["default"] = 2.59}},
    ["rbxassetid://6380727237"] = {name = "Orange Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977244"] = {name = "Party Crown", prices = {["default"] = 2.63}},
    ["rbxassetid://5415523249"] = {name = "Pearl Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727177"] = {name = "Picnic Basket", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518324"] = {name = "Pink 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518474"] = {name = "Pink Boots", prices = {["default"] = 12.65}},
    ["rbxassetid://5444594884"] = {name = "Pink Butterfly Wings", prices = {["default"] = 3.49}},
    ["rbxassetid://4849979637"] = {name = "Pink Cat Ear Headphones", prices = {["default"] = 71.28}},
    ["rbxassetid://5415518613"] = {name = "Pink Designer Backpack", prices = {["default"] = 5.24}},
    ["rbxassetid://4849972826"] = {name = "Pink Heart Glasses", prices = {["default"] = 62.99}},
    ["rbxassetid://5457768184"] = {name = "Pink Hightops", prices = {["default"] = 2.63}},
    ["rbxassetid://5415518811"] = {name = "Pink Instant Camera", prices = {["default"] = 3.82}},
    ["rbxassetid://4849977427"] = {name = "Pink Lotus", prices = {["default"] = 2.1}},
    ["rbxassetid://5415520296"] = {name = "Pink Sneakers", prices = {["default"] = 2.63}},
    ["rbxassetid://4849977514"] = {name = "Pirate Hat", prices = {["default"] = 6.57}},
    ["rbxassetid://5444711861"] = {name = "Platinum Tiara", prices = {["default"] = 29.24}},
    ["rbxassetid://4849977607"] = {name = "Propeller Hat", prices = {["default"] = 111.45}},
    ["rbxassetid://4849972928"] = {name = "Purple Heart Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727007"] = {name = "Purple Masquerade Mask", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977695"] = {name = "Purple Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037362"] = {name = "Rain Boots", prices = {["default"] = 44.56}},
    ["rbxassetid://5415520831"] = {name = "Rain Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://7498079214"] = {name = "RB Battles Trophy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977830"] = {name = "Red Beanie", prices = {["default"] = 2.1}},
    ["rbxassetid://6380847814"] = {name = "Red Masquerade Mask", prices = {["default"] = 2.1}},
    ["rbxassetid://5415520972"] = {name = "Red Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521183"] = {name = "Red Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973276"] = {name = "Reindeer Antlers", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495361"] = {name = "Respectful Mustache", prices = {["default"] = 62.34}},
    ["rbxassetid://8151013513"] = {name = "RGB Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978102"] = {name = "Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495425"] = {name = "Ruff", prices = {["default"] = 24.9}},
    ["rbxassetid://4850382817"] = {name = "Santa Hat", prices = {["default"] = 171.29}},
    ["rbxassetid://5881348094"] = {name = "Scythe", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278537"] = {name = "Shadow Aura", prices = {["default"] = 39.38}},
    ["rbxassetid://4849980009"] = {name = "Shadow Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973681"] = {name = "Shadow Wings", prices = {["default"] = 102.13}},
    ["rbxassetid://4849972466"] = {name = "Shark Fin", prices = {["default"] = 3.41}},
    ["rbxassetid://4849973100"] = {name = "Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521379"] = {name = "Silver Chain", prices = {["default"] = 2.1}},
    ["rbxassetid://4849974099"] = {name = "Skeleton Shell", prices = {["default"] = 4.6}},
    ["rbxassetid://4849974434"] = {name = "Spike Collar", prices = {["default"] = 15.57}},
    ["rbxassetid://6380723429"] = {name = "Strawberry Hat", prices = {["default"] = 93.29}},
    ["rbxassetid://4849975162"] = {name = "Sun Tome", prices = {["default"] = 5.18}},
    ["rbxassetid://4849976090"] = {name = "Sushi Skateboard", prices = {["default"] = 6240.39}},
    ["rbxassetid://4849976985"] = {name = "Turtle Shell", prices = {["default"] = 3.13}},
    ["rbxassetid://4849978035"] = {name = "Watermelon Backpack", prices = {["default"] = 7.7}},
    ["rbxassetid://5415522308"] = {name = "White Designer Backpack", prices = {["default"] = 4.87}},
    ["rbxassetid://5415522533"] = {name = "White Purse", prices = {["default"] = 2.63}},
    ["rbxassetid://4849979019"] = {name = "Windup Key", prices = {["default"] = 9.08}},
    ["rbxassetid://4849977314"] = {name = "Witch Hat", prices = {["default"] = 4.56}},
    ["rbxassetid://4849978608"] = {name = "Wizard Hat", prices = {["default"] = 6.57}},
    ["rbxassetid://5415522859"] = {name = "Yellow Designer Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://5415522973"] = {name = "Yellow Instant Camera", prices = {["default"] = 6.45}},
    ["rbxassetid://5415523115"] = {name = "Yellow Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277758"] = {name = "Airplane Stroller", prices = {["default"] = 27.06}},
    ["rbxassetid://2657667120"] = {name = "Baby Basket Stroller", prices = {["default"] = 40.42}},
    ["rbxassetid://2761277454"] = {name = "Balloon Stroller", prices = {["default"] = 3.82}},
    ["rbxassetid://3009779202"] = {name = "Banana Stroller", prices = {["default"] = 8.55}},
    ["rbxassetid://3082046286"] = {name = "Bunny Stroller", prices = {["default"] = 36.75}},
    ["rbxassetid://3009779260"] = {name = "Cannon Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3269748269"] = {name = "Car Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6475616233"] = {name = "Catapult Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248341"] = {name = "Cauldron Stroller", prices = {["default"] = 3.93}},
    ["rbxassetid://2408051111"] = {name = "Cradle Stroller", prices = {["default"] = 182.44}},
    ["rbxassetid://4361544460"] = {name = "Crate Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3486905775"] = {name = "Dog House Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1408016951"] = {name = "Double Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1406692267"] = {name = "Droplet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277656"] = {name = "Duck Stroller", prices = {["default"] = 47.01}},
    ["rbxassetid://3082046174"] = {name = "Easter Egg Stroller", prices = {["default"] = 43.61}},
    ["rbxassetid://2761277703"] = {name = "Egg Stroller", prices = {["default"] = 2082.62}},
    ["rbxassetid://4822522123"] = {name = "Flower Stroller", prices = {["default"] = 29.08}},
    ["rbxassetid://3009779395"] = {name = "French Fries Stroller", prices = {["default"] = 6.4}},
    ["rbxassetid://3082046130"] = {name = "Half Egg Stroller", prices = {["default"] = 142.54}},
    ["rbxassetid://3486906113"] = {name = "Hatched Egg Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2848462165"] = {name = "Heart Stroller", prices = {["default"] = 568.6}},
    ["rbxassetid://6475613319"] = {name = "High Heel Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6967530077"] = {name = "Hover Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670917"] = {name = "Ice Cream Stroller", prices = {["default"] = 18.38}},
    ["rbxassetid://3486906383"] = {name = "Kangaroo Stroller", prices = {["default"] = 6.5}},
    ["rbxassetid://7368046225"] = {name = "Lunar Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936630605"] = {name = "Magic Carpet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936629525"] = {name = "Magic Moon Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6309085791"] = {name = "Palanquin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936631399"] = {name = "Pelican Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670918"] = {name = "Pizza Stroller", prices = {["default"] = 12.69}},
    ["rbxassetid://3009779443"] = {name = "Popsicle Stroller", prices = {["default"] = 5.91}},
    ["rbxassetid://6936628317"] = {name = "Princess Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://5882036757"] = {name = "Pumpkin Stroller", prices = {["default"] = 3.77}},
    ["rbxassetid://2408052388"] = {name = "Quad Stroller", prices = {["default"] = 309.75}},
    ["rbxassetid://2408035750"] = {name = "Race Car Stroller", prices = {["default"] = 72.19}},
    ["rbxassetid://6710108407"] = {name = "Rainbow Stroller", prices = {["default"] = 60.38}},
    ["rbxassetid://4470748252"] = {name = "Reindeer Stroller", prices = {["default"] = 3.92}},
    ["rbxassetid://8526099597"] = {name = "RGB Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2981204560"] = {name = "Rocket Ship Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://13986982302"] = {name = "Shopping Cart Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936628967"] = {name = "Teacup Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2982964426"] = {name = "Throne Stroller", prices = {["default"] = 6.57}},
    ["rbxassetid://2657671637"] = {name = "Trike Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544584"] = {name = "Triple Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277803"] = {name = "Unicorn Stroller", prices = {["default"] = 83.83}},
    ["rbxassetid://2466291803"] = {name = "Vampire Stroller", prices = {["default"] = 101.75}},
    ["rbxassetid://3066606234"] = {name = "Wheelbarrow Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://113061955717247"] = {name = "Admin Abuse Box", prices = {["default"] = 2.1}},
    ["rbxassetid://5888839551"] = {name = "Bat Box", prices = {["default"] = 50.8}},
    ["rbxassetid://4510471983"] = {name = "Golden Gift", prices = {["default"] = 1002.49}},
    ["rbxassetid://5057100696"] = {name = "Monkey Box", prices = {["default"] = 156.03}},
    ["rbxassetid://6240246974"] = {name = "Ox Box", prices = {["default"] = 6.55}},
    ["rbxassetid://5067925110"] = {name = "Premium Monkey Box", prices = {["default"] = 2184.52}},
    ["rbxassetid://4621220017"] = {name = "Rat Box", prices = {["default"] = 472.49}},
    ["rbxassetid://8604215904"] = {name = "RGB Reward Box", prices = {["default"] = 2.63}},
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