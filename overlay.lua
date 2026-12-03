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
    ["rbxassetid://137637490639925"] = {name = "Royal Mistletroll", prices = {["default"] = 549.94, ["Fly"] = 1128.5, ["Ride"] = 772.08, ["Fly|Ride"] = 824.96, ["Neon"] = 5250, ["Neon|Ride"] = 3103.08, ["Neon|Fly|Ride"] = 2797.05, ["Mega|Fly|Ride"] = 15371.51}},
    ["rbxassetid://140355753768438"] = {name = "Moonbeam Peacock", prices = {["default"] = 380.63, ["Fly"] = 502.38, ["Ride"] = 459.38, ["Fly|Ride"] = 406.88, ["Neon"] = 2820.69, ["Neon|Ride"] = 2231.25, ["Neon|Fly|Ride"] = 2361.19}},
    ["rbxassetid://18117855573"] = {name = "Balloon Unicorn", prices = {["default"] = 5697.57, ["Ride"] = 5250, ["Fly|Ride"] = 5776.1, ["Neon"] = 26088.4, ["Neon|Fly|Ride"] = 23578.59, ["Mega|Fly|Ride"] = 63457.37}},
    ["rbxassetid://75782719698946"] = {name = "Red Dutch Guinea Pig", prices = {["default"] = 133.04, ["Ride"] = 183.21, ["Fly|Ride"] = 367.5, ["Neon"] = 564.78, ["Neon|Ride"] = 846.12, ["Neon|Fly|Ride"] = 813.75, ["Mega|Fly|Ride"] = 6173.45}},
    ["rbxassetid://5067924142"] = {name = "Albino Monkey", prices = {["default"] = 458.07, ["Ride"] = 454.13, ["Fly|Ride"] = 496.13, ["Neon|Ride"] = 2119.48, ["Neon|Fly|Ride"] = 1338.75, ["Mega|Fly|Ride"] = 5643.75}},
    ["rbxassetid://108312620331321"] = {name = "Villain Gibbon", prices = {["default"] = 7.82, ["Ride"] = 42.29, ["Fly|Ride"] = 103.69, ["Neon"] = 28.44, ["Neon|Ride"] = 93.4, ["Neon|Fly|Ride"] = 282.39, ["Mega"] = 223.13, ["Mega|Ride"] = 216.03, ["Mega|Fly|Ride"] = 316.24}},
    ["rbxassetid://17255958862"] = {name = "Alicorn", prices = {["default"] = 2.61, ["Fly"] = 15.28, ["Ride"] = 20.89, ["Fly|Ride"] = 52.5, ["Neon"] = 22.25, ["Neon|Fly"] = 50.06, ["Neon|Ride"] = 36.66, ["Neon|Fly|Ride"] = 90.56, ["Mega"] = 116.82, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 142.91, ["Mega|Fly|Ride"] = 237.78}},
    ["rbxassetid://90170598608675"] = {name = "Moonbeam Butterfly", prices = {["default"] = 102.31, ["Ride"] = 99.82, ["Fly|Ride"] = 163.95, ["Neon"] = 426.57, ["Neon|Ride"] = 511.88, ["Neon|Fly|Ride"] = 621.9, ["Mega|Ride"] = 1903.74, ["Mega|Fly|Ride"] = 1504.6}},
    ["rbxassetid://7126722445"] = {name = "Goldhorn", prices = {["default"] = 18.38, ["Fly"] = 62.34, ["Ride"] = 44.58, ["Fly|Ride"] = 91.65, ["Neon"] = 278.67, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 168.33, ["Mega"] = 2100, ["Mega|Ride"] = 2730, ["Mega|Fly|Ride"] = 726.59}},
    ["rbxassetid://13186021971"] = {name = "Cuddly Candle", prices = {["default"] = 13.48, ["Fly"] = 40.21, ["Ride"] = 27.49, ["Fly|Ride"] = 45.94, ["Neon"] = 131.94, ["Neon|Ride"] = 98.44, ["Neon|Fly|Ride"] = 141.73, ["Mega|Ride"] = 768.91, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://14146196672"] = {name = "Gargoyle", prices = {["default"] = 28.86, ["Fly"] = 58.95, ["Ride"] = 48.67, ["Fly|Ride"] = 73.5, ["Neon"] = 113.17, ["Neon|Ride"] = 155.1, ["Neon|Fly|Ride"] = 183.75, ["Mega|Ride"] = 981.49, ["Mega|Fly|Ride"] = 912.19}},
    ["rbxassetid://129762233626342"] = {name = "Royal Moon Egg", prices = {["default"] = 69.57}},
    ["rbxassetid://89693546199400"] = {name = "Cupid Dragon", prices = {["default"] = 315, ["Fly"] = 315, ["Ride"] = 309.78, ["Fly|Ride"] = 262.5, ["Neon|Ride"] = 950.82, ["Neon|Fly|Ride"] = 945, ["Mega|Fly|Ride"] = 4009.69}},
    ["rbxassetid://8665606875"] = {name = "Dancing Dragon", prices = {["default"] = 98.43, ["Fly"] = 91.88, ["Ride"] = 91.88, ["Fly|Ride"] = 131.25, ["Neon"] = 1410.89, ["Neon|Ride"] = 705.46, ["Neon|Fly|Ride"] = 470.66, ["Mega|Fly|Ride"] = 2099.99}},
    ["rbxassetid://110411427278536"] = {name = "Huntsman Robin", prices = {["default"] = 2.1, ["Ride"] = 57.12, ["Fly|Ride"] = 92.04, ["Neon"] = 17.07, ["Neon|Ride"] = 57.12, ["Neon|Fly|Ride"] = 80.39, ["Mega"] = 117.42, ["Mega|Ride"] = 182.13, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://10925517718"] = {name = "Lava Dragon", prices = {["default"] = 116.19, ["Fly"] = 124.69, ["Ride"] = 91.88, ["Fly|Ride"] = 124.69, ["Neon"] = 620.85, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 483.89, ["Mega|Fly|Ride"] = 1967.44}},
    ["rbxassetid://4797806482"] = {name = "Diamond Griffin", prices = {["default"] = 2.63, ["Fly"] = 21.76, ["Ride"] = 15.88, ["Fly|Ride"] = 36.75, ["Neon"] = 26.24, ["Neon|Fly"] = 99.44, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 125.87, ["Mega"] = 184.05, ["Mega|Ride"] = 326.82, ["Mega|Fly|Ride"] = 422.63}},
    ["rbxassetid://122648024705835"] = {name = "Scarebear", prices = {["default"] = 27.57, ["Fly"] = 140.44, ["Ride"] = 42, ["Fly|Ride"] = 70.88, ["Neon"] = 154.87, ["Neon|Ride"] = 160.13, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 687.33, ["Mega|Ride"] = 729.04, ["Mega|Fly|Ride"] = 748.13}},
    ["rbxassetid://13104102169"] = {name = "Danger Egg", prices = {["default"] = 41.96}},
    ["rbxassetid://133163961974577"] = {name = "2D Doggy", prices = {["default"] = 52.5, ["Ride"] = 169.24, ["Neon"] = 282.39, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 1975.66, ["Mega|Fly|Ride"] = 3086.73}},
    ["rbxassetid://126071806166898"] = {name = "Evil Chick", prices = {["default"] = 10.4, ["Fly"] = 42.32, ["Ride"] = 27.65, ["Fly|Ride"] = 141.73, ["Neon"] = 63, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 63, ["Neon|Fly|Ride"] = 127.37, ["Mega"] = 452.68, ["Mega|Ride"] = 466.44, ["Mega|Fly|Ride"] = 618.06}},
    ["rbxassetid://5721843247"] = {name = "Dodo", prices = {["default"] = 23.17, ["Fly"] = 70.01, ["Ride"] = 39.34, ["Fly|Ride"] = 90.45, ["Neon"] = 212.25, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 141.73, ["Mega"] = 1681.32, ["Mega|Fly|Ride"] = 798}},
    ["rbxassetid://119640582603552"] = {name = "Violet Butterfly", prices = {["default"] = 40.68, ["Ride"] = 78.66, ["Fly|Ride"] = 124.2, ["Neon"] = 197.09, ["Neon|Ride"] = 423.07, ["Neon|Fly|Ride"] = 341.24, ["Mega"] = 1967.44, ["Mega|Ride"] = 1052.35, ["Mega|Fly|Ride"] = 930.57}},
    ["rbxassetid://16088264958"] = {name = "Volcanic Rhino", prices = {["default"] = 23.87, ["Ride"] = 30.43, ["Fly|Ride"] = 127.98, ["Neon"] = 105, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 408.19, ["Mega"] = 705.46, ["Mega|Ride"] = 545.74, ["Mega|Fly|Ride"] = 636.5}},
    ["rbxassetid://75251818654427"] = {name = "Apple Owl", prices = {["default"] = 33.97, ["Fly"] = 64.32, ["Ride"] = 39.38, ["Fly|Ride"] = 104.72, ["Neon"] = 317.63, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 492.19, ["Mega"] = 1128.5, ["Mega|Ride"] = 3172.88, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://3181727433"] = {name = "Dragon", prices = {["default"] = 6.35, ["Fly"] = 19.67, ["Ride"] = 15.91, ["Fly|Ride"] = 44.43, ["Neon"] = 23, ["Neon|Fly"] = 46.31, ["Neon|Ride"] = 28.43, ["Neon|Fly|Ride"] = 77.42, ["Mega"] = 131.24, ["Mega|Fly"] = 209.9, ["Mega|Ride"] = 140.05, ["Mega|Fly|Ride"] = 216.33}},
    ["rbxassetid://121496682360324"] = {name = "Sugar Axolotl", prices = {["default"] = 262.49, ["Ride"] = 282.39, ["Fly|Ride"] = 367.4, ["Neon"] = 3527.19, ["Neon|Ride"] = 2961.35, ["Neon|Fly|Ride"] = 1416.19, ["Mega"] = 10435.58, ["Mega|Fly|Ride"] = 5401.49}},
    ["rbxassetid://11694854226"] = {name = "Shetland Pony Light Brown", prices = {["default"] = 10.39, ["Ride"] = 22.56, ["Fly|Ride"] = 135.55, ["Neon"] = 240.1, ["Neon|Ride"] = 141.73, ["Neon|Fly|Ride"] = 211.54, ["Mega"] = 705.46, ["Mega|Fly|Ride"] = 702.19}},
    ["rbxassetid://4797806957"] = {name = "Golden Unicorn", prices = {["default"] = 3.86, ["Fly"] = 31.39, ["Ride"] = 16.92, ["Fly|Ride"] = 42.32, ["Neon"] = 18.38, ["Neon|Fly"] = 89.25, ["Neon|Ride"] = 33.95, ["Neon|Fly|Ride"] = 94.34, ["Mega"] = 333.17, ["Mega|Fly"] = 347.23, ["Mega|Ride"] = 452.68, ["Mega|Fly|Ride"] = 272.98}},
    ["rbxassetid://110822620060051"] = {name = "Frost Phoenix", prices = {["default"] = 78.75, ["Fly"] = 83.45, ["Ride"] = 85.32, ["Fly|Ride"] = 125.99, ["Neon"] = 249.38, ["Neon|Fly"] = 368.07, ["Neon|Ride"] = 269.07, ["Neon|Fly|Ride"] = 262.42, ["Mega"] = 1386.56, ["Mega|Ride"] = 3090.33, ["Mega|Fly|Ride"] = 1410.89}},
    ["rbxassetid://13894724323"] = {name = "Billy Goat", prices = {["default"] = 13.13, ["Ride"] = 27.56, ["Fly|Ride"] = 115.5, ["Neon"] = 70.6, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 207.38, ["Mega"] = 656.25, ["Mega|Fly|Ride"] = 564.78}},
    ["rbxassetid://123037843357105"] = {name = "Glormy Leo", prices = {["default"] = 200.82, ["Fly"] = 245.44, ["Ride"] = 239.04, ["Fly|Ride"] = 264.42, ["Neon"] = 771.9, ["Neon|Ride"] = 423.07, ["Neon|Fly|Ride"] = 702.28, ["Mega"] = 6345.75, ["Mega|Fly|Ride"] = 2625}},
    ["rbxassetid://12479078933"] = {name = "Southeast Asia Egg", prices = {["default"] = 24.91}},
    ["rbxassetid://122739780018633"] = {name = "Quetzalcoatl", prices = {["default"] = 3.93, ["Fly"] = 22.32, ["Ride"] = 22.32, ["Fly|Ride"] = 44.43, ["Neon"] = 17.07, ["Neon|Fly"] = 77.44, ["Neon|Ride"] = 33.69, ["Neon|Fly|Ride"] = 211.54, ["Mega"] = 157.4, ["Mega|Fly"] = 224.57, ["Mega|Ride"] = 170.63, ["Mega|Fly|Ride"] = 231.42}},
    ["rbxassetid://70953296065239"] = {name = "Frostbite Bear", prices = {["default"] = 456.65, ["Ride"] = 498.18, ["Fly|Ride"] = 564.38, ["Neon"] = 2397.65, ["Neon|Ride"] = 1903.74, ["Neon|Fly|Ride"] = 1968.75, ["Mega"] = 12268.44, ["Mega|Ride"] = 52081.85, ["Mega|Fly|Ride"] = 8796.05}},
    ["rbxassetid://14978701948"] = {name = "Scarecrow Crow", prices = {["default"] = 7.88, ["Ride"] = 26.24, ["Fly|Ride"] = 70.95, ["Neon"] = 31.27, ["Neon|Fly"] = 141.73, ["Neon|Ride"] = 42.39, ["Neon|Fly|Ride"] = 210, ["Mega"] = 526.32, ["Mega|Fly"] = 1081, ["Mega|Ride"] = 527.78, ["Mega|Fly|Ride"] = 663.87}},
    ["rbxassetid://11191341630"] = {name = "Jousting Horse", prices = {["default"] = 106.53, ["Ride"] = 97.23, ["Fly|Ride"] = 197.54, ["Neon"] = 691.7, ["Neon|Ride"] = 536.24, ["Neon|Fly|Ride"] = 619.21, ["Mega|Ride"] = 6074.25, ["Mega|Fly|Ride"] = 1832.04}},
    ["rbxassetid://76801905892592"] = {name = "Royal Aztec Egg", prices = {["default"] = 34.13}},
    ["rbxassetid://98801943598121"] = {name = "Priceless Shrimp", prices = {["default"] = 17.38, ["Ride"] = 52.5, ["Fly|Ride"] = 105, ["Neon"] = 155.35, ["Neon|Ride"] = 79.68, ["Neon|Fly|Ride"] = 472.5, ["Mega"] = 547.84, ["Mega|Ride"] = 618.06, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://95214789806437"] = {name = "Aztec Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://18515755354"] = {name = "Cheetah", prices = {["default"] = 125.89, ["Ride"] = 139.62, ["Fly|Ride"] = 316.24, ["Neon"] = 562.67, ["Neon|Ride"] = 647.28, ["Neon|Fly|Ride"] = 618.06, ["Mega|Ride"] = 1903.74, ["Mega|Fly|Ride"] = 1837.5}},
    ["rbxassetid://18117855114"] = {name = "Corn Doggo", prices = {["default"] = 101.32, ["Fly"] = 184.07, ["Ride"] = 123.41, ["Fly|Ride"] = 211.54, ["Neon"] = 309, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 498.74, ["Mega"] = 1692.22, ["Mega|Ride"] = 1734.51, ["Mega|Fly|Ride"] = 1468.69}},
    ["rbxassetid://8972175010"] = {name = "Woodland Egg", prices = {["default"] = 40.69}},
    ["rbxassetid://3710823011"] = {name = "Golden Penguin", prices = {["default"] = 32.82, ["Fly"] = 56.44, ["Ride"] = 45.92, ["Fly|Ride"] = 65.63, ["Neon|Ride"] = 312.01, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 4230.51, ["Mega|Fly|Ride"] = 1216.69}},
    ["rbxassetid://136490701345923"] = {name = "Glormy Crab", prices = {["default"] = 5.25, ["Fly"] = 99.75, ["Ride"] = 44.26, ["Fly|Ride"] = 131.25, ["Neon"] = 22.32, ["Neon|Ride"] = 81.38, ["Neon|Fly|Ride"] = 226.34, ["Mega"] = 122.71, ["Mega|Fly"] = 267.75, ["Mega|Fly|Ride"] = 282.92}},
    ["rbxassetid://14782580581"] = {name = "Vampire Dragon", prices = {["default"] = 281.08, ["Fly"] = 317.62, ["Ride"] = 262.5, ["Fly|Ride"] = 328.13, ["Neon|Ride"] = 1225.81, ["Neon|Fly|Ride"] = 925.32, ["Mega|Fly|Ride"] = 4687.4}},
    ["rbxassetid://88405494856204"] = {name = "Solaris", prices = {["default"] = 49.66, ["Fly"] = 78.28, ["Ride"] = 52.5, ["Fly|Ride"] = 124.82, ["Neon"] = 229.69, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 293.98, ["Neon|Fly|Ride"] = 262.5, ["Mega|Fly|Ride"] = 1990.69}},
    ["rbxassetid://84468510887759"] = {name = "Orchid Butterfly", prices = {["default"] = 2959.61, ["Fly"] = 3009.98, ["Ride"] = 3098.85, ["Fly|Ride"] = 3084.38, ["Neon"] = 15434.51, ["Neon|Fly|Ride"] = 13219.23}},
    ["rbxassetid://11109286837"] = {name = "Lava Wolf", prices = {["default"] = 26.25, ["Fly"] = 57.23, ["Ride"] = 40.69, ["Fly|Ride"] = 105, ["Neon"] = 247.88, ["Neon|Ride"] = 223.13, ["Neon|Fly|Ride"] = 217.88, ["Mega"] = 1903.74, ["Mega|Ride"] = 1057.64, ["Mega|Fly|Ride"] = 1076.67}},
    ["rbxassetid://12403863809"] = {name = "Albino Gorilla", prices = {["default"] = 70.88, ["Ride"] = 94.82, ["Fly|Ride"] = 87.72, ["Neon"] = 309, ["Neon|Ride"] = 401.91, ["Neon|Fly|Ride"] = 561.62, ["Mega"] = 6345.75, ["Mega|Ride"] = 1851.82, ["Mega|Fly|Ride"] = 1415.14}},
    ["rbxassetid://6060988121"] = {name = "Snow Owl", prices = {["default"] = 25.4, ["Fly"] = 34.75, ["Ride"] = 47.25, ["Fly|Ride"] = 72.19, ["Neon"] = 126, ["Neon|Ride"] = 117.91, ["Neon|Fly|Ride"] = 179.81, ["Mega"] = 2598.75, ["Mega|Fly|Ride"] = 606.99}},
    ["rbxassetid://112630556645658"] = {name = "Moon Egg", prices = {["default"] = 9.19}},
    ["rbxassetid://10357473556"] = {name = "Golden Chow-Chow", prices = {["default"] = 23.63, ["Ride"] = 42.32, ["Fly|Ride"] = 105, ["Neon"] = 252.79, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 278.17, ["Mega|Fly|Ride"] = 1697.89}},
    ["rbxassetid://5721843384"] = {name = "Fossil Egg", prices = {["default"] = 35.44}},
    ["rbxassetid://92775688228060"] = {name = "Papa Moose", prices = {["default"] = 244.44, ["Ride"] = 296.15, ["Fly|Ride"] = 288.75, ["Mega|Fly|Ride"] = 5641.38}},
    ["rbxassetid://12479991588"] = {name = "Frost Unicorn", prices = {["default"] = 656.25, ["Ride"] = 523.69, ["Fly|Ride"] = 577.5, ["Neon|Ride"] = 2820.69, ["Neon|Fly|Ride"] = 2379.66, ["Mega|Fly|Ride"] = 9450}},
    ["rbxassetid://9661880325"] = {name = "Zodiac Minion Egg", prices = {["default"] = 6.56}},
    ["rbxassetid://7126719832"] = {name = "Phoenix", prices = {["default"] = 20.89, ["Fly"] = 39.38, ["Ride"] = 38.07, ["Fly|Ride"] = 58.48, ["Neon"] = 172.4, ["Neon|Fly"] = 309, ["Neon|Ride"] = 163.06, ["Neon|Fly|Ride"] = 174.36, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 754.69}},
    ["rbxassetid://119386690822810"] = {name = "Royal Fairytale Egg", prices = {["default"] = 11.65}},
    ["rbxassetid://4440866299"] = {name = "Crow", prices = {["default"] = 4593.75, ["Ride"] = 5389.13, ["Fly|Ride"] = 4190.82, ["Neon|Fly|Ride"] = 9974.99, ["Mega|Fly|Ride"] = 40473.57}},
    ["rbxassetid://4797806531"] = {name = "Diamond Unicorn", prices = {["default"] = 7.65, ["Fly"] = 26.23, ["Ride"] = 20.98, ["Fly|Ride"] = 62.52, ["Neon"] = 57.12, ["Neon|Ride"] = 87.94, ["Neon|Fly|Ride"] = 154.88, ["Mega"] = 392.4, ["Mega|Ride"] = 1514.52, ["Mega|Fly|Ride"] = 425.25}},
    ["rbxassetid://88817325500927"] = {name = "Kraken", prices = {["default"] = 13.07, ["Fly"] = 79.34, ["Ride"] = 23.63, ["Fly|Ride"] = 77.8, ["Neon"] = 57.75, ["Neon|Ride"] = 69.69, ["Neon|Fly|Ride"] = 176.65, ["Mega"] = 705.46, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 452.68}},
    ["rbxassetid://9490243442"] = {name = "Diamond King Penguin", prices = {["default"] = 78.75, ["Fly"] = 131.25, ["Ride"] = 128.63, ["Fly|Ride"] = 131.25, ["Neon|Fly|Ride"] = 578.53}},
    ["rbxassetid://107787284008278"] = {name = "Primal Kaijunior", prices = {["default"] = 12.85, ["Ride"] = 26.75, ["Fly|Ride"] = 141.73, ["Neon"] = 105.77, ["Neon|Ride"] = 171.67, ["Neon|Fly|Ride"] = 377.32, ["Mega"] = 1128.5, ["Mega|Ride"] = 838.38, ["Mega|Fly|Ride"] = 984.38}},
    ["rbxassetid://4506837037"] = {name = "Arctic Reindeer", prices = {["default"] = 1575, ["Fly"] = 2007.17, ["Ride"] = 1968.75, ["Fly|Ride"] = 1470, ["Neon|Ride"] = 5358.99, ["Neon|Fly|Ride"] = 3537.18, ["Mega|Fly|Ride"] = 10500}},
    ["rbxassetid://4184878149"] = {name = "Bat Dragon", prices = {["default"] = 27680.63, ["Ride"] = 24806.25, ["Fly|Ride"] = 22968.75, ["Neon|Ride"] = 65625, ["Neon|Fly|Ride"] = 75615.9, ["Mega"] = 210000, ["Mega|Fly|Ride"] = 189484.32}},
    ["rbxassetid://118641789458122"] = {name = "Gilded Snake", prices = {["default"] = 10.5, ["Fly"] = 393.75, ["Ride"] = 35.42, ["Fly|Ride"] = 100.77, ["Neon"] = 113.17, ["Neon|Ride"] = 169.24, ["Neon|Fly|Ride"] = 232.32, ["Mega"] = 987.84, ["Mega|Ride"] = 739.29, ["Mega|Fly|Ride"] = 948.49}},
    ["rbxassetid://71844856693163"] = {name = "Purrowl", prices = {["default"] = 2.1, ["Fly"] = 30.19, ["Ride"] = 29.71, ["Fly|Ride"] = 78.75, ["Neon"] = 15.51, ["Neon|Fly"] = 74.05, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 120.75, ["Mega"] = 115.49, ["Mega|Ride"] = 178.5, ["Mega|Fly|Ride"] = 240.19}},
    ["rbxassetid://7195311687"] = {name = "Mythic Egg", prices = {["default"] = 24.5}},
    ["rbxassetid://102330087609546"] = {name = "Fire Mare", prices = {["default"] = 7.88, ["Ride"] = 20.82, ["Fly|Ride"] = 65.63, ["Neon"] = 40.57, ["Neon|Ride"] = 124.05, ["Neon|Fly|Ride"] = 463.32, ["Mega"] = 183.74, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 274.32}},
    ["rbxassetid://16659215347"] = {name = "Candyfloss Chick", prices = {["default"] = 733.29, ["Ride"] = 709.04, ["Fly|Ride"] = 733.19, ["Neon"] = 2949.19, ["Neon|Fly|Ride"] = 2491.13, ["Mega"] = 11281.68, ["Mega|Fly|Ride"] = 9056.25}},
    ["rbxassetid://9281950769"] = {name = "Sugar Glider", prices = {["default"] = 905.63, ["Ride"] = 892.5, ["Fly|Ride"] = 918.75, ["Neon|Fly|Ride"] = 3295.32, ["Mega|Fly|Ride"] = 13396.92}},
    ["rbxassetid://15485137935"] = {name = "Fleur De Ice", prices = {["default"] = 19.62, ["Fly"] = 120.4, ["Ride"] = 30.19, ["Fly|Ride"] = 78.75, ["Neon"] = 105.97, ["Neon|Ride"] = 77.56, ["Neon|Fly|Ride"] = 212.63, ["Mega|Ride"] = 1736.09, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://6498256269"] = {name = "Ocean Egg", prices = {["default"] = 30.05}},
    ["rbxassetid://8704877940"] = {name = "Lavender Dragon", prices = {["default"] = 61.62, ["Fly"] = 80.64, ["Ride"] = 64.22, ["Fly|Ride"] = 120.59, ["Neon|Ride"] = 339.43, ["Neon|Fly|Ride"] = 343.09, ["Mega|Fly|Ride"] = 1598.63}},
    ["rbxassetid://13685038182"] = {name = "Leviathan", prices = {["default"] = 45.8, ["Fly"] = 211.54, ["Ride"] = 73.5, ["Fly|Ride"] = 195.57, ["Neon"] = 351.75, ["Neon|Ride"] = 462.96, ["Neon|Fly|Ride"] = 705.46, ["Mega"] = 2131.36, ["Mega|Ride"] = 1692.22, ["Mega|Fly|Ride"] = 1022.74}},
    ["rbxassetid://4797806358"] = {name = "Diamond Dragon", prices = {["default"] = 3.12, ["Fly"] = 21.16, ["Ride"] = 16.86, ["Fly|Ride"] = 38.03, ["Neon"] = 39.38, ["Neon|Fly"] = 123.84, ["Neon|Ride"] = 60.38, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 282.39, ["Mega|Ride"] = 355.32, ["Mega|Fly|Ride"] = 379.32}},
    ["rbxassetid://5862774327"] = {name = "Cerberus", prices = {["default"] = 56.44, ["Fly"] = 91.88, ["Ride"] = 72.1, ["Fly|Ride"] = 106.31, ["Neon"] = 1128.5, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 257.25, ["Mega|Fly|Ride"] = 927}},
    ["rbxassetid://74012786571707"] = {name = "Three Blind Mice", prices = {["default"] = 2.1, ["Ride"] = 35.42, ["Fly|Ride"] = 92.61, ["Neon"] = 20.11, ["Neon|Fly"] = 156.54, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 564.78, ["Mega"] = 119.53, ["Mega|Fly"] = 338.46, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 332.11}},
    ["rbxassetid://15931348363"] = {name = "Criosphinx", prices = {["default"] = 12.5, ["Fly"] = 31.27, ["Ride"] = 28.43, ["Fly|Ride"] = 84.11, ["Neon"] = 158.81, ["Neon|Ride"] = 111.57, ["Neon|Fly|Ride"] = 164.07, ["Mega"] = 1050, ["Mega|Fly|Ride"] = 602.86}},
    ["rbxassetid://118278167134251"] = {name = "Influencer Gibbon", prices = {["default"] = 28.58, ["Ride"] = 39.37, ["Fly|Ride"] = 114.23, ["Neon"] = 210.72, ["Neon|Ride"] = 282.39, ["Neon|Fly|Ride"] = 564.78, ["Mega"] = 353.27, ["Mega|Fly|Ride"] = 703.13}},
    ["rbxassetid://17059982206"] = {name = "Dimorphodon", prices = {["default"] = 11.65, ["Fly"] = 31.84, ["Ride"] = 37.03, ["Fly|Ride"] = 36.75, ["Neon"] = 103.69, ["Neon|Ride"] = 90.92, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 1057.64, ["Mega|Ride"] = 463.81, ["Mega|Fly|Ride"] = 462.96}},
    ["rbxassetid://119212313534429"] = {name = "Giant Panda", prices = {["default"] = 5197.56, ["Ride"] = 4725, ["Fly|Ride"] = 4580.63, ["Neon"] = 35429.63, ["Neon|Fly|Ride"] = 20659.63}},
    ["rbxassetid://6060998707"] = {name = "Frost Fury", prices = {["default"] = 219.19, ["Fly"] = 242.82, ["Ride"] = 196.88, ["Fly|Ride"] = 223.13, ["Neon"] = 525, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 564.38, ["Mega|Fly|Ride"] = 1832.34}},
    ["rbxassetid://88882779021298"] = {name = "Kitty Bat", prices = {["default"] = 19.69, ["Fly"] = 46.32, ["Ride"] = 39.35, ["Fly|Ride"] = 68.25, ["Neon"] = 52.48, ["Neon|Fly"] = 104.3, ["Neon|Ride"] = 76.13, ["Neon|Fly|Ride"] = 140.44, ["Mega"] = 254.16, ["Mega|Ride"] = 241.5, ["Mega|Fly|Ride"] = 397.69}},
    ["rbxassetid://16441372760"] = {name = "Diamond Mahi Mahi", prices = {["default"] = 2.37, ["Ride"] = 15.88, ["Fly|Ride"] = 84.63, ["Neon"] = 17.07, ["Neon|Ride"] = 108.81, ["Mega"] = 141.73}},
    ["rbxassetid://3199974169"] = {name = "Royal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://84714602656867"] = {name = "Slimingo", prices = {["default"] = 22.31, ["Fly"] = 123.87, ["Ride"] = 57.12, ["Fly|Ride"] = 139.63, ["Neon"] = 84.63, ["Neon|Fly"] = 332.14, ["Neon|Ride"] = 125.21, ["Neon|Fly|Ride"] = 261.13, ["Mega"] = 343.88, ["Mega|Ride"] = 423.82, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://3409443710"] = {name = "Giraffe", prices = {["default"] = 18571.88, ["Ride"] = 10500, ["Fly|Ride"] = 10937.07, ["Neon|Fly|Ride"] = 23625, ["Mega|Fly|Ride"] = 131250}},
    ["rbxassetid://121215031043780"] = {name = "Velocirooster", prices = {["default"] = 138.58, ["Fly"] = 240.1, ["Ride"] = 131.24, ["Fly|Ride"] = 211.54, ["Neon"] = 1388.72, ["Neon|Ride"] = 1575, ["Neon|Fly|Ride"] = 815.07, ["Mega"] = 2961.35, ["Mega|Fly|Ride"] = 2623.79}},
    ["rbxassetid://5067925034"] = {name = "Ninja Monkey", prices = {["default"] = 42.32, ["Fly"] = 46.32, ["Ride"] = 52.5, ["Fly|Ride"] = 69.57, ["Neon|Fly"] = 462.92, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 328.13, ["Mega|Fly|Ride"] = 1858.5}},
    ["rbxassetid://10618035564"] = {name = "Baku", prices = {["default"] = 10.5, ["Ride"] = 20.85, ["Fly|Ride"] = 70.88, ["Neon"] = 72.19, ["Neon|Ride"] = 79.34, ["Neon|Fly|Ride"] = 141.73, ["Mega"] = 282.39, ["Mega|Ride"] = 368.82, ["Mega|Fly|Ride"] = 417.78}},
    ["rbxassetid://13665641282"] = {name = "Shark Puppy", prices = {["default"] = 334.69, ["Fly"] = 848.67, ["Ride"] = 375.38, ["Fly|Ride"] = 459.38, ["Neon"] = 1312.5, ["Neon|Ride"] = 1102.5, ["Neon|Fly|Ride"] = 1337.07, ["Mega"] = 4233.39, ["Mega|Fly|Ride"] = 5098.41}},
    ["rbxassetid://119447343321908"] = {name = "Tealwood Monster", prices = {["default"] = 6.18, ["Fly"] = 57.75, ["Ride"] = 35.32, ["Fly|Ride"] = 126.93, ["Neon"] = 32.78, ["Neon|Ride"] = 132.57, ["Mega"] = 91.8, ["Mega|Fly"] = 278.37, ["Mega|Ride"] = 155.1, ["Mega|Fly|Ride"] = 289.8}},
    ["rbxassetid://85568505745239"] = {name = "Latte Kitsune", prices = {["default"] = 102.38, ["Fly"] = 97.1, ["Ride"] = 124.14, ["Fly|Ride"] = 176.21, ["Neon"] = 498.8, ["Neon|Ride"] = 356.65, ["Neon|Fly|Ride"] = 360.94, ["Mega"] = 2161.99, ["Mega|Fly|Ride"] = 1553.48}},
    ["rbxassetid://3181727727"] = {name = "Griffin", prices = {["default"] = 9.19, ["Fly"] = 15.71, ["Ride"] = 17.05, ["Fly|Ride"] = 31.5, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 82.03, ["Mega"] = 2538.31, ["Mega|Fly|Ride"] = 351.75}},
    ["rbxassetid://4822753215"] = {name = "Golden Egg", prices = {["default"] = 6.51}},
    ["rbxassetid://116463571924920"] = {name = "Prismatic Butterfly", prices = {["default"] = 76.13, ["Ride"] = 96.26, ["Fly|Ride"] = 525, ["Neon"] = 353.27, ["Neon|Fly"] = 1692.22, ["Neon|Ride"] = 324.08, ["Neon|Fly|Ride"] = 562.67, ["Mega|Ride"] = 2231.25, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://8596153183"] = {name = "Chameleon", prices = {["default"] = 11.8, ["Ride"] = 22.2, ["Fly|Ride"] = 78.37, ["Neon"] = 82.37, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 655.74, ["Mega|Ride"] = 511.88, ["Mega|Fly|Ride"] = 681.19}},
    ["rbxassetid://110774856122162"] = {name = "Gemstone Egg", prices = {["default"] = 26.25}},
    ["rbxassetid://14892649590"] = {name = "Dire Stag", prices = {["default"] = 19.69, ["Fly"] = 210, ["Ride"] = 31.38, ["Fly|Ride"] = 138.92, ["Neon"] = 154.74, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 211.54, ["Mega"] = 1543.5, ["Mega|Ride"] = 946.59, ["Mega|Fly|Ride"] = 564.78}},
    ["rbxassetid://106744890070136"] = {name = "Oakee Wizard", prices = {["default"] = 3.92, ["Ride"] = 31.27, ["Neon"] = 17.07, ["Neon|Ride"] = 138.57, ["Neon|Fly|Ride"] = 211.54, ["Mega"] = 106.31, ["Mega|Ride"] = 258.07, ["Mega|Fly|Ride"] = 395.73}},
    ["rbxassetid://9938967576"] = {name = "Chocolate Chow-Chow", prices = {["default"] = 10.49, ["Ride"] = 27.09, ["Fly|Ride"] = 76.39, ["Neon"] = 212.1, ["Neon|Ride"] = 138.9, ["Neon|Fly|Ride"] = 282.39, ["Mega"] = 700.17, ["Mega|Ride"] = 618.06, ["Mega|Fly|Ride"] = 468.57}},
    ["rbxassetid://9174893483"] = {name = "Mechapup", prices = {["default"] = 246.75, ["Ride"] = 288.75, ["Fly|Ride"] = 321.56, ["Neon|Fly|Ride"] = 787.5, ["Mega"] = 6345.75, ["Mega|Fly|Ride"] = 6944.25}},
    ["rbxassetid://15292843858"] = {name = "Mecha Meow", prices = {["default"] = 31.5, ["Ride"] = 42.32, ["Fly|Ride"] = 129.04, ["Neon"] = 253.32, ["Neon|Ride"] = 183.73, ["Neon|Fly|Ride"] = 312.01, ["Mega"] = 845.06, ["Mega|Ride"] = 590.63, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://15931200262"] = {name = "Cactus Friend", prices = {["default"] = 28.66, ["Ride"] = 39.38, ["Fly|Ride"] = 94.5, ["Neon"] = 323.44, ["Neon|Fly"] = 197.78, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 196.73, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 763.89}},
    ["rbxassetid://127221459636244"] = {name = "Strawberry Shortcake Ducky", prices = {["default"] = 15.65, ["Fly"] = 31.5, ["Ride"] = 49.88, ["Fly|Ride"] = 91.88, ["Neon"] = 81.38, ["Neon|Fly"] = 231.47, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 155.11, ["Mega"] = 444.84, ["Mega|Ride"] = 336, ["Mega|Fly|Ride"] = 406.88}},
    ["rbxassetid://4470748644"] = {name = "Frost Dragon", prices = {["default"] = 11287.5, ["Fly"] = 10804.41, ["Ride"] = 11089.32, ["Fly|Ride"] = 7481.24, ["Neon|Fly|Ride"] = 13579.13, ["Mega|Fly|Ride"] = 39625.97}},
    ["rbxassetid://15365667976"] = {name = "Chocolate Chip Bat Dragon", prices = {["default"] = 1368.74, ["Fly"] = 1279.69, ["Ride"] = 1155.84, ["Fly|Ride"] = 1232.61, ["Neon"] = 8487.32, ["Neon|Fly|Ride"] = 3394.64, ["Mega|Fly|Ride"] = 16203.26}},
    ["rbxassetid://16898343164"] = {name = "Pirate Ghost Capuchin Monkey", prices = {["default"] = 341.25, ["Ride"] = 401.68, ["Fly|Ride"] = 548.92, ["Neon"] = 1414.44, ["Neon|Ride"] = 1163.4, ["Neon|Fly|Ride"] = 1351.66, ["Mega"] = 14437.5, ["Mega|Fly|Ride"] = 6064.43}},
    ["rbxassetid://6404812772"] = {name = "Golden Ladybug", prices = {["default"] = 11.71, ["Fly"] = 22.05, ["Ride"] = 17.94, ["Fly|Ride"] = 46.55, ["Neon|Ride"] = 105.77, ["Neon|Fly|Ride"] = 196.73, ["Mega|Fly|Ride"] = 566.5}},
    ["rbxassetid://95029455226760"] = {name = "Easter Bunny", prices = {["default"] = 4.03, ["Ride"] = 30.72, ["Fly|Ride"] = 145.98, ["Neon"] = 15.75, ["Neon|Ride"] = 36.11, ["Mega"] = 131.15, ["Mega|Ride"] = 131.24, ["Mega|Fly|Ride"] = 241.9}},
    ["rbxassetid://5307473113"] = {name = "Kitsune", prices = {["default"] = 25.41, ["Fly"] = 39.37, ["Ride"] = 39.32, ["Fly|Ride"] = 72.19, ["Neon"] = 159.71, ["Neon|Fly"] = 211.54, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 141.73, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://4797806780"] = {name = "Golden Dragon", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 13.13, ["Fly|Ride"] = 28.56, ["Neon"] = 19.63, ["Neon|Fly"] = 42.32, ["Neon|Ride"] = 37.06, ["Neon|Fly|Ride"] = 84, ["Mega"] = 169.24, ["Mega|Ride"] = 231.49, ["Mega|Fly|Ride"] = 255.94}},
    ["rbxassetid://135649428081307"] = {name = "Sakura Spirit", prices = {["default"] = 243.53, ["Fly"] = 294.16, ["Ride"] = 201.42, ["Fly|Ride"] = 262.5, ["Neon|Ride"] = 1087.84, ["Neon|Fly|Ride"] = 721.88, ["Mega|Fly|Ride"] = 4372.23}},
    ["rbxassetid://11109110190"] = {name = "White Amazon", prices = {["default"] = 15.64, ["Fly"] = 42, ["Ride"] = 30.56, ["Fly|Ride"] = 48.67, ["Neon"] = 126, ["Neon|Ride"] = 82.5, ["Neon|Fly|Ride"] = 125.99, ["Mega|Ride"] = 578.53, ["Mega|Fly|Ride"] = 524.99}},
    ["rbxassetid://9475753542"] = {name = "Golden Albatross", prices = {["default"] = 11.82, ["Fly"] = 28.23, ["Ride"] = 15.91, ["Fly|Ride"] = 32.8, ["Neon"] = 31.26, ["Neon|Fly"] = 113.17, ["Neon|Ride"] = 110.01, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 423.07, ["Mega|Ride"] = 564.78, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://12778628831"] = {name = "Emperor Gorilla", prices = {["default"] = 423.11, ["Fly"] = 656.25, ["Ride"] = 484.32, ["Fly|Ride"] = 423.07, ["Neon"] = 1269.16, ["Mega|Ride"] = 17439.33, ["Mega|Fly|Ride"] = 7578.95}},
    ["rbxassetid://13672542902"] = {name = "Hot Doggo", prices = {["default"] = 1155, ["Ride"] = 1047.89, ["Fly|Ride"] = 1183.22, ["Neon"] = 4949.68, ["Neon|Fly|Ride"] = 3570, ["Mega|Fly|Ride"] = 13125}},
    ["rbxassetid://8070897995"] = {name = "Ice Golem", prices = {["default"] = 55.13, ["Fly"] = 70.88, ["Ride"] = 65.63, ["Fly|Ride"] = 77.18, ["Neon"] = 503.44, ["Neon|Ride"] = 414.75, ["Neon|Fly|Ride"] = 278.17, ["Mega|Fly|Ride"] = 1388.86}},
    ["rbxassetid://128225904426926"] = {name = "Rose Dragon", prices = {["default"] = 137.82, ["Fly"] = 185.21, ["Ride"] = 166.08, ["Fly|Ride"] = 185.21, ["Neon"] = 488.63, ["Neon|Fly"] = 740.65, ["Neon|Ride"] = 801.69, ["Neon|Fly|Ride"] = 591.23, ["Mega|Fly|Ride"] = 3454.21}},
    ["rbxassetid://13883274830"] = {name = "Pirate Hermit Crab", prices = {["default"] = 22.19, ["Ride"] = 59.07, ["Fly|Ride"] = 70.88, ["Neon"] = 395.56, ["Neon|Ride"] = 262.9, ["Mega"] = 846.12, ["Mega|Ride"] = 925.92, ["Mega|Fly|Ride"] = 987.84}},
    ["rbxassetid://95213400890066"] = {name = "Diamond Hummingbird", prices = {["default"] = 141.75, ["Ride"] = 141.75, ["Fly|Ride"] = 597.19, ["Neon"] = 1057.64, ["Neon|Fly|Ride"] = 1057.64, ["Mega|Fly|Ride"] = 4230.51}},
    ["rbxassetid://10453528102"] = {name = "Diamond Butterfly", prices = {["default"] = 1443.75, ["Fly"] = 1686.92, ["Ride"] = 1312.48, ["Fly|Ride"] = 1601.25, ["Mega|Fly|Ride"] = 31173.9}},
    ["rbxassetid://12778628650"] = {name = "Astronaut Gorilla", prices = {["default"] = 36.75, ["Ride"] = 65.63, ["Fly|Ride"] = 261.61, ["Neon"] = 284.82, ["Neon|Ride"] = 328.13, ["Mega"] = 1975.66, ["Mega|Ride"] = 2326.79, ["Mega|Fly|Ride"] = 1966.13}},
    ["rbxassetid://4708551306"] = {name = "Kangaroo", prices = {["default"] = 573.57, ["Fly"] = 675.93, ["Ride"] = 581.44, ["Fly|Ride"] = 590.63, ["Neon|Fly|Ride"] = 1115.63, ["Mega|Fly|Ride"] = 2884.88}},
    ["rbxassetid://9542440966"] = {name = "Capricorn", prices = {["default"] = 34.13, ["Fly"] = 46.32, ["Ride"] = 39.26, ["Fly|Ride"] = 87.85, ["Neon"] = 211.54, ["Neon|Ride"] = 130.11, ["Neon|Fly|Ride"] = 233.75, ["Mega|Fly|Ride"] = 987.84}},
    ["rbxassetid://9678195673"] = {name = "Ancient Dragon", prices = {["default"] = 2.63, ["Fly"] = 21.2, ["Ride"] = 16.62, ["Fly|Ride"] = 36.75, ["Neon"] = 21, ["Neon|Fly"] = 46.34, ["Neon|Ride"] = 26.13, ["Neon|Fly|Ride"] = 81.38, ["Mega"] = 133.68, ["Mega|Ride"] = 162.94, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://132388343771587"] = {name = "Kelp Captain", prices = {["default"] = 52.5, ["Ride"] = 56.44, ["Fly|Ride"] = 252, ["Neon"] = 795.38, ["Neon|Ride"] = 315, ["Mega"] = 1388.86, ["Mega|Fly|Ride"] = 1253.97}},
    ["rbxassetid://15148532648"] = {name = "Werewolf", prices = {["default"] = 445.89, ["Fly"] = 577.47, ["Ride"] = 479.05, ["Fly|Ride"] = 544.27, ["Neon|Ride"] = 1543.96, ["Neon|Fly|Ride"] = 1378.13, ["Mega|Fly|Ride"] = 5922.7}},
    ["rbxassetid://86323568215409"] = {name = "Tortoiseshell Guinea Pig", prices = {["default"] = 551.74, ["Ride"] = 574.88, ["Fly|Ride"] = 772.08, ["Neon"] = 3527.19, ["Neon|Fly|Ride"] = 2820.69, ["Mega|Fly|Ride"] = 10717.96}},
    ["rbxassetid://5973019152"] = {name = "Robo Dog", prices = {["default"] = 6.57, ["Fly"] = 15.74, ["Ride"] = 17.06, ["Fly|Ride"] = 34.13, ["Neon"] = 143.84, ["Neon|Ride"] = 83.61, ["Neon|Fly|Ride"] = 131.25, ["Mega|Fly|Ride"] = 392.44}},
    ["rbxassetid://7734928470"] = {name = "Halloween Golden Mummy Cat", prices = {["default"] = 7.45, ["Ride"] = 20.11, ["Fly|Ride"] = 76.17, ["Neon"] = 69.82, ["Neon|Ride"] = 81.96, ["Neon|Fly|Ride"] = 423.07, ["Mega"] = 705.46, ["Mega|Ride"] = 453.22, ["Mega|Fly|Ride"] = 475.95}},
    ["rbxassetid://137429532189183"] = {name = "Fire Stallion", prices = {["default"] = 2.52, ["Ride"] = 19.48, ["Fly|Ride"] = 50.78, ["Neon"] = 17.73, ["Neon|Fly"] = 71.08, ["Neon|Ride"] = 30.7, ["Neon|Fly|Ride"] = 188.99, ["Mega"] = 111.18, ["Mega|Ride"] = 141.65, ["Mega|Fly|Ride"] = 334.69}},
    ["rbxassetid://7215324578"] = {name = "Axolotl", prices = {["default"] = 33.64, ["Fly"] = 50.51, ["Ride"] = 27.57, ["Fly|Ride"] = 78.75, ["Neon"] = 309, ["Neon|Ride"] = 192.5, ["Neon|Fly|Ride"] = 164.07, ["Mega|Fly|Ride"] = 786.72}},
    ["rbxassetid://111805565268081"] = {name = "Black Widow", prices = {["default"] = 28.88, ["Ride"] = 51.19, ["Fly|Ride"] = 525, ["Neon"] = 258.07, ["Neon|Ride"] = 406.88, ["Neon|Fly|Ride"] = 695.63, ["Mega"] = 1388.86, ["Mega|Ride"] = 1118.98, ["Mega|Fly|Ride"] = 1443.75}},
    ["rbxassetid://103653773461193"] = {name = "Sunglider", prices = {["default"] = 9.09, ["Fly"] = 52.5, ["Ride"] = 23.63, ["Fly|Ride"] = 78.43, ["Neon"] = 65.63, ["Neon|Fly"] = 97.22, ["Neon|Ride"] = 72.1, ["Neon|Fly|Ride"] = 184.05, ["Mega"] = 656.25, ["Mega|Ride"] = 264.42, ["Mega|Fly|Ride"] = 444.44}},
    ["rbxassetid://6498256069"] = {name = "Shark", prices = {["default"] = 26.17, ["Fly"] = 70.88, ["Ride"] = 32.82, ["Fly|Ride"] = 58.62, ["Neon"] = 185.07, ["Neon|Ride"] = 141.73, ["Neon|Fly|Ride"] = 181.1, ["Mega"] = 2100, ["Mega|Ride"] = 1203.68, ["Mega|Fly|Ride"] = 775.77}},
    ["rbxassetid://8663440945"] = {name = "Lunar Gold Tiger", prices = {["default"] = 2.61, ["Fly"] = 26.25, ["Ride"] = 17.07, ["Fly|Ride"] = 33.86, ["Neon"] = 19.67, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 78.25, ["Mega"] = 247.69, ["Mega|Ride"] = 462.96, ["Mega|Fly|Ride"] = 361.73}},
    ["rbxassetid://94185217299816"] = {name = "Dracula Parrot", prices = {["default"] = 3.94, ["Fly"] = 42, ["Ride"] = 22.93, ["Fly|Ride"] = 39.48, ["Neon"] = 19.84, ["Neon|Fly"] = 155.09, ["Neon|Ride"] = 41.99, ["Neon|Fly|Ride"] = 144.38, ["Mega"] = 231.49, ["Mega|Fly"] = 1128.5, ["Mega|Ride"] = 182.44, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://4621220431"] = {name = "Golden Rat", prices = {["default"] = 31.46, ["Fly"] = 39.37, ["Ride"] = 36.75, ["Fly|Ride"] = 72.19, ["Neon"] = 360.94, ["Neon|Ride"] = 224.56, ["Neon|Fly|Ride"] = 174.79, ["Mega|Fly|Ride"] = 1076.25}},
    ["rbxassetid://11506045996"] = {name = "Strawberry Shortcake Bat Dragon", prices = {["default"] = 1408.95, ["Fly"] = 1575, ["Ride"] = 1273.13, ["Fly|Ride"] = 1294.12, ["Neon"] = 4785.24, ["Neon|Fly|Ride"] = 3215.63, ["Mega|Ride"] = 20544.57, ["Mega|Fly|Ride"] = 10500}},
    ["rbxassetid://11758583912"] = {name = "Winged Tiger", prices = {["default"] = 418.69, ["Fly"] = 537.21, ["Ride"] = 444.94, ["Fly|Ride"] = 446.25, ["Neon"] = 3086.42, ["Neon|Ride"] = 1706.25, ["Neon|Fly|Ride"] = 1575, ["Mega|Fly|Ride"] = 7218.75}},
    ["rbxassetid://101160794933271"] = {name = "Matcha Cat", prices = {["default"] = 219.19, ["Ride"] = 288.75, ["Fly|Ride"] = 420, ["Neon"] = 879.38, ["Neon|Ride"] = 1128.5, ["Neon|Fly|Ride"] = 1050, ["Mega"] = 5288.12, ["Mega|Fly|Ride"] = 4961.33}},
    ["rbxassetid://13892790514"] = {name = "Urban Egg", prices = {["default"] = 38.06}},
    ["rbxassetid://13104109574"] = {name = "Spinosaurus", prices = {["default"] = 19.69, ["Fly"] = 65.63, ["Ride"] = 31.48, ["Fly|Ride"] = 131.25, ["Neon|Ride"] = 169.24, ["Neon|Fly|Ride"] = 418.98, ["Mega"] = 1219.88, ["Mega|Fly|Ride"] = 1231.12}},
    ["rbxassetid://4115248712"] = {name = "Shadow Dragon", prices = {["default"] = 29617.04, ["Fly"] = 20998.69, ["Ride"] = 34781.25, ["Fly|Ride"] = 15748.69, ["Neon|Fly|Ride"] = 36748.69, ["Mega|Fly|Ride"] = 89250}},
    ["rbxassetid://71457697470071"] = {name = "Arctic Dusk Dragon", prices = {["default"] = 170.63, ["Fly"] = 239.04, ["Ride"] = 178.5, ["Fly|Ride"] = 276.83, ["Neon"] = 525, ["Neon|Fly"] = 1090.16, ["Neon|Ride"] = 593.25, ["Neon|Fly|Ride"] = 657.41, ["Mega"] = 6345.75, ["Mega|Ride"] = 3807.46, ["Mega|Fly|Ride"] = 2187.52}},
    ["rbxassetid://8566683457"] = {name = "Giant Gold Scarab", prices = {["default"] = 155.15, ["Ride"] = 353.27, ["Neon|Fly|Ride"] = 1697.89}},
    ["rbxassetid://16116063171"] = {name = "Rainbow Dragon", prices = {["default"] = 104.99, ["Fly"] = 423.07, ["Ride"] = 105, ["Fly|Ride"] = 171.33, ["Neon"] = 480.17, ["Neon|Ride"] = 317.62, ["Neon|Fly|Ride"] = 358.38, ["Mega"] = 1946.04, ["Mega|Fly|Ride"] = 2104.71}},
    ["rbxassetid://9938967130"] = {name = "Black Chow-Chow", prices = {["default"] = 14.44, ["Fly"] = 57.12, ["Ride"] = 32.92, ["Fly|Ride"] = 84.63, ["Neon"] = 98.75, ["Neon|Ride"] = 126.26, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 622.13, ["Mega|Fly|Ride"] = 501.38}},
    ["rbxassetid://116467943923352"] = {name = "Haetae", prices = {["default"] = 3929.51, ["Ride"] = 3622.5, ["Fly|Ride"] = 3675, ["Neon|Ride"] = 13679.31, ["Neon|Fly|Ride"] = 9843.75}},
    ["rbxassetid://6531232495"] = {name = "Peacock", prices = {["default"] = 24.76, ["Fly"] = 43.32, ["Ride"] = 27.55, ["Fly|Ride"] = 54.71, ["Neon"] = 435.77, ["Neon|Ride"] = 131.96, ["Neon|Fly|Ride"] = 150.94, ["Mega|Fly|Ride"] = 570.94}},
    ["rbxassetid://12557346746"] = {name = "Naga Dragon", prices = {["default"] = 26.13, ["Ride"] = 38.1, ["Fly|Ride"] = 77.44, ["Neon|Ride"] = 209.68, ["Neon|Fly|Ride"] = 261.47, ["Mega|Fly|Ride"] = 1680}},
    ["rbxassetid://127697654557674"] = {name = "Candicorn", prices = {["default"] = 511.88, ["Ride"] = 524.9, ["Fly|Ride"] = 609, ["Neon"] = 1469.55, ["Neon|Ride"] = 1376.75, ["Neon|Fly|Ride"] = 1417.49, ["Mega|Ride"] = 5778.86, ["Mega|Fly|Ride"] = 3856.13}},
    ["rbxassetid://4281674580"] = {name = "King Bee", prices = {["default"] = 13.26, ["Fly"] = 24.91, ["Ride"] = 21.16, ["Fly|Ride"] = 42.5, ["Neon|Ride"] = 63.48, ["Neon|Fly|Ride"] = 104.9, ["Mega"] = 578.53, ["Mega|Fly|Ride"] = 498.16}},
    ["rbxassetid://17822543288"] = {name = "Blue Betta Fish", prices = {["default"] = 10.33, ["Ride"] = 65.63, ["Fly|Ride"] = 48.67, ["Neon"] = 31.81, ["Neon|Ride"] = 111.57, ["Mega|Fly|Ride"] = 840}},
    ["rbxassetid://102300026415493"] = {name = "Moose Calf", prices = {["default"] = 120.62, ["Fly"] = 231.52, ["Ride"] = 124.69, ["Fly|Ride"] = 165.37, ["Neon"] = 926.04, ["Neon|Ride"] = 551.25, ["Neon|Fly|Ride"] = 577.5, ["Mega|Fly|Ride"] = 2493.75}},
    ["rbxassetid://78419574214060"] = {name = "Christmas Spirit", prices = {["default"] = 20.99, ["Fly"] = 92.92, ["Ride"] = 59.04, ["Fly|Ride"] = 155.14, ["Neon"] = 77.57, ["Neon|Ride"] = 126, ["Neon|Fly|Ride"] = 150.94, ["Mega"] = 156.19, ["Mega|Fly"] = 324.71, ["Mega|Ride"] = 182.44, ["Mega|Fly|Ride"] = 339.94}},
    ["rbxassetid://130642623661179"] = {name = "Cryptid", prices = {["default"] = 3451.88, ["Ride"] = 2756.25, ["Fly|Ride"] = 3018.75, ["Neon"] = 10576.23, ["Neon|Ride"] = 16976.38, ["Neon|Fly|Ride"] = 8203.13, ["Mega"] = 63457.37, ["Mega|Fly|Ride"] = 36698.47}},
    ["rbxassetid://101130894252942"] = {name = "Peach Owl", prices = {["default"] = 32.82, ["Fly"] = 210, ["Ride"] = 39.38, ["Fly|Ride"] = 82.5, ["Neon"] = 205.94, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 328.13, ["Mega|Ride"] = 1081, ["Mega|Fly|Ride"] = 768.91}},
    ["rbxassetid://4440866649"] = {name = "Owl", prices = {["default"] = 6951.26, ["Ride"] = 7756.62, ["Fly|Ride"] = 5578.13, ["Neon|Fly|Ride"] = 15739.49, ["Mega|Fly|Ride"] = 61060.81}},
    ["rbxassetid://6836687169"] = {name = "Golden Griffin", prices = {["default"] = 2.1, ["Fly"] = 16.84, ["Ride"] = 13, ["Fly|Ride"] = 24.94, ["Neon"] = 22.32, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 28.56, ["Neon|Fly|Ride"] = 83.94, ["Mega"] = 156.54, ["Mega|Ride"] = 167.11, ["Mega|Fly|Ride"] = 245.39}},
    ["rbxassetid://76198828333546"] = {name = "Hippogriff", prices = {["default"] = 14.43, ["Fly"] = 28.56, ["Ride"] = 21.2, ["Fly|Ride"] = 41.36, ["Neon|Fly"] = 417.78, ["Neon|Ride"] = 564.78, ["Neon|Fly|Ride"] = 182.44, ["Mega|Ride"] = 1305.3, ["Mega|Fly|Ride"] = 904.29}},
    ["rbxassetid://112567270488274"] = {name = "Crystal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://10695038557"] = {name = "Maneki-Neko", prices = {["default"] = 8.39, ["Ride"] = 27.95, ["Fly|Ride"] = 91.88, ["Neon"] = 70.88, ["Neon|Ride"] = 70.88, ["Neon|Fly|Ride"] = 212.16, ["Mega|Ride"] = 759.4, ["Mega|Fly|Ride"] = 748.13}},
    ["rbxassetid://16911441596"] = {name = "Royal Capuchin Monkey", prices = {["default"] = 31.27, ["Fly"] = 112.13, ["Ride"] = 40.53, ["Fly|Ride"] = 61.69, ["Neon"] = 105, ["Neon|Ride"] = 162.04, ["Neon|Fly|Ride"] = 141.73, ["Mega"] = 735, ["Mega|Ride"] = 1692.22, ["Mega|Fly|Ride"] = 584.07}},
    ["rbxassetid://6963387165"] = {name = "Cobra", prices = {["default"] = 11.17, ["Fly"] = 22.11, ["Ride"] = 13.13, ["Fly|Ride"] = 32.71, ["Neon"] = 115.74, ["Neon|Ride"] = 97.32, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 1129.55, ["Mega|Fly|Ride"] = 618.06}},
    ["rbxassetid://3409444171"] = {name = "Safari Egg", prices = {["default"] = 7875}},
    ["rbxassetid://3743740864"] = {name = "Jungle Egg", prices = {["default"] = 2625}},
    ["rbxassetid://10321884333"] = {name = "Japan Egg", prices = {["default"] = 23.17}},
    ["rbxassetid://11109117895"] = {name = "Diamond Amazon", prices = {["default"] = 137.82, ["Fly"] = 324.71, ["Ride"] = 301.88, ["Fly|Ride"] = 209.43, ["Neon|Ride"] = 1764.13, ["Neon|Fly|Ride"] = 1543.96}},
    ["rbxassetid://102144672439627"] = {name = "Berry Cool Cube", prices = {["default"] = 11.82, ["Fly"] = 131.16, ["Ride"] = 39.38, ["Fly|Ride"] = 46.32, ["Neon"] = 133.28, ["Neon|Ride"] = 178.17, ["Neon|Fly|Ride"] = 207.38, ["Mega"] = 634.58, ["Mega|Ride"] = 472.5, ["Mega|Fly|Ride"] = 485.63}},
    ["rbxassetid://17183502626"] = {name = "Garden Egg", prices = {["default"] = 10.48}},
    ["rbxassetid://16722909609"] = {name = "Striped Eggy", prices = {["default"] = 5.25, ["Ride"] = 105, ["Fly|Ride"] = 57.12, ["Neon"] = 262.5, ["Neon|Ride"] = 249.38, ["Mega"] = 1050, ["Mega|Fly|Ride"] = 846.12}},
    ["rbxassetid://4440866155"] = {name = "Farm Egg", prices = {["default"] = 2100}},
    ["rbxassetid://88361277330582"] = {name = "Naughty Mistletroll", prices = {["default"] = 131.14, ["Ride"] = 131.16, ["Fly|Ride"] = 257.25, ["Neon"] = 707.44, ["Neon|Ride"] = 656.13, ["Neon|Fly|Ride"] = 729.78, ["Mega|Fly|Ride"] = 1472.23}},
    ["rbxassetid://12778919221"] = {name = "Yule Log Dog", prices = {["default"] = 64.32, ["Ride"] = 77.57, ["Fly|Ride"] = 211.54, ["Neon"] = 656.25, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 908.51, ["Mega"] = 1388.86, ["Mega|Ride"] = 1543.96, ["Mega|Fly|Ride"] = 1254.75}},
    ["rbxassetid://13104112588"] = {name = "Owlbear", prices = {["default"] = 170.35, ["Ride"] = 177.19, ["Fly|Ride"] = 269.07, ["Neon"] = 820.32, ["Neon|Ride"] = 864.94, ["Neon|Fly|Ride"] = 782.25, ["Mega|Fly|Ride"] = 2821.88}},
    ["rbxassetid://11192035130"] = {name = "Undead Jousting Horse", prices = {["default"] = 918.75, ["Fly"] = 2538.31, ["Ride"] = 1050, ["Fly|Ride"] = 956.82, ["Neon"] = 5358.99, ["Neon|Fly|Ride"] = 3384.41, ["Mega|Fly|Ride"] = 21151.41}},
    ["rbxassetid://106575933009346"] = {name = "Fairytale Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://96044273915258"] = {name = "Endangered Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://129993159377616"] = {name = "Peahen", prices = {["default"] = 14.33, ["Fly"] = 108.82, ["Ride"] = 38.07, ["Fly|Ride"] = 86.63, ["Neon"] = 79.34, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 155.1, ["Mega"] = 925.92, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 620.85}},
    ["rbxassetid://12732812236"] = {name = "Tio De Nadal", prices = {["default"] = 425.25, ["Fly"] = 2100, ["Ride"] = 341.25, ["Fly|Ride"] = 459.03, ["Neon|Ride"] = 1837.5, ["Neon|Fly|Ride"] = 4012.63, ["Mega|Fly|Ride"] = 9871.86}},
    ["rbxassetid://13936755787"] = {name = "Wrapped Doll", prices = {["default"] = 44.63}},
    ["rbxassetid://136441478335419"] = {name = "Emberlight", prices = {["default"] = 11.46, ["Fly"] = 144.38, ["Ride"] = 33.57, ["Fly|Ride"] = 138.92, ["Neon"] = 49.53, ["Neon|Ride"] = 155.1, ["Neon|Fly|Ride"] = 493.92, ["Mega"] = 393.37, ["Mega|Ride"] = 354.38, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://17120184484"] = {name = "Rosy Maple Moth", prices = {["default"] = 8.48, ["Fly"] = 347.27, ["Ride"] = 19.69, ["Fly|Ride"] = 70.88, ["Neon"] = 20.37, ["Neon|Ride"] = 46.31, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 268.66, ["Mega|Ride"] = 380.76, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://15932251755"] = {name = "Royal Desert Egg", prices = {["default"] = 73.9}},
    ["rbxassetid://8143039289"] = {name = "Golden Walrus", prices = {["default"] = 19.08, ["Ride"] = 24.34, ["Fly|Ride"] = 62.36, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 222.23, ["Mega"] = 819.68, ["Mega|Ride"] = 1199.36, ["Mega|Fly|Ride"] = 1128.5}},
    ["rbxassetid://12187391973"] = {name = "Firefly", prices = {["default"] = 28.88, ["Fly"] = 26.25, ["Ride"] = 44.21, ["Fly|Ride"] = 46.32, ["Neon|Fly"] = 240.73, ["Neon|Ride"] = 253.85, ["Neon|Fly|Ride"] = 268.66, ["Mega"] = 1382.33, ["Mega|Ride"] = 963.51, ["Mega|Fly|Ride"] = 754.69}},
    ["rbxassetid://3743647944"] = {name = "Parrot", prices = {["default"] = 5196.45, ["Fly"] = 6559.74, ["Ride"] = 6036.18, ["Fly|Ride"] = 4987.4, ["Neon|Fly|Ride"] = 9624.57, ["Mega|Fly|Ride"] = 35437.5}},
    ["rbxassetid://128454622445076"] = {name = "Dimension Drifter", prices = {["default"] = 10.39, ["Fly"] = 42.37, ["Ride"] = 26.14, ["Fly|Ride"] = 97.39, ["Neon"] = 56.39, ["Neon|Fly"] = 136.57, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 105, ["Mega"] = 317.3, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 388.29}},
    ["rbxassetid://15931761708"] = {name = "Desert Egg", prices = {["default"] = 23.63}},
    ["rbxassetid://17747001377"] = {name = "Majestic Pony", prices = {["default"] = 94.4, ["Fly"] = 374.42, ["Ride"] = 140.43, ["Fly|Ride"] = 268.66, ["Neon"] = 417.38, ["Neon|Ride"] = 343.79, ["Neon|Fly|Ride"] = 380.63, ["Mega|Fly|Ride"] = 1443.74}},
    ["rbxassetid://94487786469241"] = {name = "Vanilla Penguin", prices = {["default"] = 45.94, ["Fly"] = 183.75, ["Ride"] = 79.34, ["Fly|Ride"] = 171.33, ["Neon"] = 264.42, ["Neon|Fly"] = 296.15, ["Neon|Ride"] = 303.55, ["Neon|Fly|Ride"] = 524.99, ["Mega"] = 1114.75, ["Mega|Ride"] = 1327.52, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://6498256211"] = {name = "Octopus", prices = {["default"] = 13.12, ["Fly"] = 70.29, ["Ride"] = 23.99, ["Fly|Ride"] = 52.5, ["Neon"] = 120.59, ["Neon|Ride"] = 84.62, ["Neon|Fly|Ride"] = 155.1, ["Mega|Ride"] = 459.03, ["Mega|Fly|Ride"] = 484.32}},
    ["rbxassetid://110654583245787"] = {name = "Sea Turtle", prices = {["default"] = 3.91, ["Fly"] = 31.47, ["Ride"] = 20.08, ["Fly|Ride"] = 78.95, ["Neon"] = 23.62, ["Neon|Ride"] = 52.89, ["Neon|Fly|Ride"] = 105.5, ["Mega"] = 149.84, ["Mega|Ride"] = 177.19, ["Mega|Fly|Ride"] = 229.69}},
    ["rbxassetid://8596147681"] = {name = "Squid", prices = {["default"] = 7.88, ["Fly"] = 126.93, ["Ride"] = 25.86, ["Fly|Ride"] = 57.12, ["Neon"] = 68.25, ["Neon|Ride"] = 70.88, ["Neon|Fly|Ride"] = 113.56, ["Mega"] = 315, ["Mega|Ride"] = 400.46, ["Mega|Fly|Ride"] = 422.01}},
    ["rbxassetid://9226723356"] = {name = "Winged Horse", prices = {["default"] = 17.42, ["Fly"] = 24.93, ["Ride"] = 20.98, ["Fly|Ride"] = 41.26, ["Neon"] = 208.69, ["Neon|Fly"] = 169.24, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 113.09, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://4733386633"] = {name = "Aussie Egg", prices = {["default"] = 203.43}},
    ["rbxassetid://121951206021245"] = {name = "Kiwi Kiwi", prices = {["default"] = 15.88, ["Ride"] = 91.49, ["Neon"] = 57.12, ["Mega"] = 925.92, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://9602676771"] = {name = "Diamond Albatross", prices = {["default"] = 129.94, ["Ride"] = 133.28, ["Fly|Ride"] = 363.84}},
    ["rbxassetid://79965389436178"] = {name = "Sushi Penguin", prices = {["default"] = 31.29, ["Ride"] = 57.75, ["Fly|Ride"] = 211.54, ["Neon"] = 171.29, ["Neon|Ride"] = 303.55, ["Neon|Fly|Ride"] = 410.38, ["Mega"] = 981.75, ["Mega|Ride"] = 1127.44, ["Mega|Fly|Ride"] = 917.44}},
    ["rbxassetid://126930507653265"] = {name = "Grim Dragon", prices = {["default"] = 616.88, ["Fly"] = 742.88, ["Ride"] = 616.88, ["Fly|Ride"] = 682.5, ["Neon"] = 2009.49, ["Neon|Ride"] = 2100, ["Neon|Fly|Ride"] = 1771.88, ["Mega|Fly|Ride"] = 7261.94}},
    ["rbxassetid://87328715505907"] = {name = "Silverback Gorilla", prices = {["default"] = 157.5, ["Ride"] = 194.25, ["Fly|Ride"] = 251.99, ["Neon"] = 679.32, ["Neon|Fly"] = 1373.68, ["Neon|Ride"] = 1015.33, ["Neon|Fly|Ride"] = 1049.88, ["Mega"] = 4512.89, ["Mega|Ride"] = 4050.82, ["Mega|Fly|Ride"] = 4935.94}},
    ["rbxassetid://12733311267"] = {name = "Fool Egg", prices = {["default"] = 76.13}},
    ["rbxassetid://139472202653768"] = {name = "Admin Abuse Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://8938702589"] = {name = "Hawk", prices = {["default"] = 9.19, ["Fly"] = 23.3, ["Ride"] = 23.28, ["Fly|Ride"] = 48.57, ["Neon"] = 70.88, ["Neon|Fly"] = 230.99, ["Neon|Ride"] = 104.72, ["Neon|Fly|Ride"] = 124.69, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 376.69}},
    ["rbxassetid://8938703243"] = {name = "Fallow Deer", prices = {["default"] = 261.19, ["Fly"] = 634.58, ["Ride"] = 301.88, ["Fly|Ride"] = 383.24, ["Neon"] = 1176.81, ["Neon|Ride"] = 945, ["Neon|Fly|Ride"] = 984.38, ["Mega|Fly|Ride"] = 3346.88}},
    ["rbxassetid://4822753124"] = {name = "Diamond Egg", prices = {["default"] = 11.19}},
    ["rbxassetid://114823420678686"] = {name = "Dragonfruit Fox", prices = {["default"] = 50.78, ["Fly"] = 525, ["Ride"] = 103.69, ["Fly|Ride"] = 170.63, ["Neon"] = 341.25, ["Neon|Fly"] = 1196.19, ["Neon|Ride"] = 419.58, ["Neon|Fly|Ride"] = 519.75, ["Mega"] = 1704.9, ["Mega|Fly|Ride"] = 1770.09}},
    ["rbxassetid://102844319137806"] = {name = "Pineapple Owl", prices = {["default"] = 104.89, ["Ride"] = 126, ["Fly|Ride"] = 216.83, ["Neon|Ride"] = 997.5, ["Neon|Fly|Ride"] = 1833.93}},
    ["rbxassetid://82296650763619"] = {name = "Angus Bull", prices = {["default"] = 5.76, ["Ride"] = 23.63, ["Fly|Ride"] = 69.46, ["Neon"] = 36.46, ["Neon|Ride"] = 76.04, ["Neon|Fly|Ride"] = 169.24, ["Mega"] = 236.25, ["Mega|Ride"] = 423.05, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://12917347755"] = {name = "Sunrise Duckling", prices = {["default"] = 12.16, ["Fly"] = 23.63, ["Ride"] = 22.23, ["Fly|Ride"] = 99.44, ["Neon"] = 77.57, ["Neon|Ride"] = 141.39, ["Neon|Fly|Ride"] = 190.32, ["Mega"] = 578.53, ["Mega|Ride"] = 564.78, ["Mega|Fly|Ride"] = 614.58}},
    ["rbxassetid://139217275750567"] = {name = "Winter Buck", prices = {["default"] = 11.65, ["Ride"] = 48.69, ["Fly|Ride"] = 144.38, ["Neon"] = 164.07, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 223.13, ["Mega"] = 328.13, ["Mega|Ride"] = 471.72, ["Mega|Fly|Ride"] = 452.68}},
    ["rbxassetid://114331718573822"] = {name = "Mochi Meow", prices = {["default"] = 3.91, ["Fly"] = 52.5, ["Ride"] = 26.75, ["Fly|Ride"] = 104.72, ["Neon"] = 19.56, ["Neon|Fly"] = 78.73, ["Neon|Ride"] = 44.63, ["Neon|Fly|Ride"] = 155.1, ["Mega"] = 100.87, ["Mega|Fly"] = 183.74, ["Mega|Ride"] = 124.69, ["Mega|Fly|Ride"] = 216.57}},
    ["rbxassetid://112560568221286"] = {name = "Strawberry Penguin", prices = {["default"] = 288.65, ["Fly"] = 423.07, ["Ride"] = 301.88, ["Fly|Ride"] = 362.25, ["Neon"] = 1704.9, ["Neon|Ride"] = 1246.88, ["Neon|Fly|Ride"] = 1706.25, ["Mega|Fly|Ride"] = 6345.75}},
    ["rbxassetid://116818749091454"] = {name = "Dango Penguins", prices = {["default"] = 53.96, ["Fly"] = 126.94, ["Ride"] = 103.69, ["Fly|Ride"] = 183.73, ["Neon"] = 336, ["Neon|Ride"] = 393.36, ["Neon|Fly|Ride"] = 466.44, ["Mega"] = 1968.75, ["Mega|Ride"] = 1692.22, ["Mega|Fly|Ride"] = 1574.36}},
    ["rbxassetid://12480100169"] = {name = "Tree Kangaroo", prices = {["default"] = 68.23, ["Ride"] = 59.07, ["Fly|Ride"] = 77.57, ["Neon"] = 543.64, ["Neon|Ride"] = 288.75, ["Neon|Fly|Ride"] = 388.16, ["Mega"] = 1605.3, ["Mega|Ride"] = 1651.59, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://75106733244906"] = {name = "Golden Hummingbird", prices = {["default"] = 13.13, ["Fly"] = 52.5, ["Ride"] = 50.78, ["Fly|Ride"] = 113.17, ["Neon|Ride"] = 587.96, ["Neon|Fly|Ride"] = 492.86, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://76354526914534"] = {name = "Frostclaw", prices = {["default"] = 18.36, ["Ride"] = 44, ["Fly|Ride"] = 50.78, ["Neon"] = 86.83, ["Neon|Ride"] = 65.62, ["Neon|Fly|Ride"] = 233.75, ["Mega"] = 353.27, ["Mega|Fly"] = 525, ["Mega|Ride"] = 378.93, ["Mega|Fly|Ride"] = 502.2}},
    ["rbxassetid://121712578077668"] = {name = "Blue Whale", prices = {["default"] = 2.5, ["Fly"] = 54.06, ["Ride"] = 16.94, ["Fly|Ride"] = 56.44, ["Neon"] = 15.91, ["Neon|Ride"] = 35.05, ["Neon|Fly|Ride"] = 124.66, ["Mega"] = 108.04, ["Mega|Ride"] = 168, ["Mega|Fly|Ride"] = 207.8}},
    ["rbxassetid://76035105070441"] = {name = "Fairy Bat Dragon", prices = {["default"] = 776.97, ["Fly"] = 955.04, ["Ride"] = 782.25, ["Fly|Ride"] = 817.42, ["Neon"] = 3009.6, ["Neon|Ride"] = 2538.31, ["Neon|Fly|Ride"] = 1928.07, ["Mega|Fly|Ride"] = 6562.5}},
    ["rbxassetid://105346917979221"] = {name = "Aurora Fox", prices = {["default"] = 131.25, ["Fly"] = 495.44, ["Ride"] = 179.82, ["Fly|Ride"] = 249.61, ["Neon"] = 826.88, ["Neon|Ride"] = 925.92, ["Neon|Fly|Ride"] = 813.75, ["Mega"] = 10576.23, ["Mega|Ride"] = 5864.42, ["Mega|Fly|Ride"] = 2100}},
    ["rbxassetid://120475294381736"] = {name = "Glormy Hound", prices = {["default"] = 78.75, ["Fly"] = 126.94, ["Ride"] = 78.75, ["Fly|Ride"] = 155.93, ["Neon"] = 225.75, ["Neon|Ride"] = 275.63, ["Neon|Fly|Ride"] = 411.48, ["Mega"] = 1640.63, ["Mega|Ride"] = 1581.16, ["Mega|Fly|Ride"] = 1584.34}},
    ["rbxassetid://15570696642"] = {name = "Glacier Kitsune", prices = {["default"] = 169.55, ["Fly"] = 227.07, ["Ride"] = 156.19, ["Fly|Ride"] = 210.48, ["Neon"] = 832.36, ["Neon|Ride"] = 498.75, ["Neon|Fly|Ride"] = 570.94, ["Mega"] = 10576.23, ["Mega|Fly|Ride"] = 2496.01}},
    ["rbxassetid://16548792521"] = {name = "Golden Hamster", prices = {["default"] = 15.64, ["Ride"] = 30.19, ["Fly|Ride"] = 65.63, ["Neon"] = 157.49, ["Neon|Ride"] = 131.78, ["Neon|Fly|Ride"] = 138.57, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 774.38}},
    ["rbxassetid://12935498875"] = {name = "Field Mouse", prices = {["default"] = 187.03, ["Ride"] = 229.69, ["Fly|Ride"] = 423.07, ["Neon"] = 1269.16, ["Neon|Ride"] = 1161.28, ["Neon|Fly|Ride"] = 1050, ["Mega"] = 5244.75, ["Mega|Fly|Ride"] = 3150}},
    ["rbxassetid://16548793509"] = {name = "Diamond Hamster", prices = {["default"] = 78.21, ["Ride"] = 99.44, ["Fly|Ride"] = 74.82, ["Neon|Ride"] = 480.33, ["Neon|Fly|Ride"] = 493.92}},
    ["rbxassetid://78823655016197"] = {name = "Jekyll Hydra", prices = {["default"] = 1260, ["Ride"] = 1043.91, ["Fly|Ride"] = 1114.3, ["Neon"] = 13125, ["Neon|Ride"] = 3807.46, ["Neon|Fly|Ride"] = 4499.14, ["Mega"] = 50765.91, ["Mega|Fly|Ride"] = 19742.66}},
    ["rbxassetid://96735424372947"] = {name = "Glormy Dolphin", prices = {["default"] = 5.24, ["Fly"] = 26.25, ["Ride"] = 26.17, ["Fly|Ride"] = 78.73, ["Neon"] = 35.43, ["Neon|Fly"] = 105.77, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 243.21, ["Mega|Ride"] = 261.19, ["Mega|Fly|Ride"] = 314.99}},
    ["rbxassetid://16898331554"] = {name = "Princess Capuchin Monkey", prices = {["default"] = 36.52, ["Ride"] = 53.13, ["Fly|Ride"] = 282.39, ["Neon"] = 315, ["Neon|Ride"] = 231.49, ["Neon|Fly|Ride"] = 417.38, ["Mega"] = 946.59, ["Mega|Ride"] = 949.76, ["Mega|Fly|Ride"] = 973.03}},
    ["rbxassetid://4315743450"] = {name = "Queen Bee", prices = {["default"] = 50.95, ["Fly"] = 76.13, ["Ride"] = 53.8, ["Fly|Ride"] = 94.44, ["Neon|Ride"] = 395.56, ["Neon|Fly|Ride"] = 334.35, ["Mega|Fly|Ride"] = 1401.64}},
    ["rbxassetid://5067924789"] = {name = "Monkey King", prices = {["default"] = 2401.11, ["Ride"] = 824.74, ["Fly|Ride"] = 786.19, ["Neon|Fly|Ride"] = 4199.99, ["Mega|Fly|Ride"] = 15750}},
    ["rbxassetid://10284283561"] = {name = "Black-Chested Pheasant", prices = {["default"] = 378, ["Ride"] = 448.45, ["Fly|Ride"] = 367.4, ["Neon|Ride"] = 1692.22, ["Neon|Fly|Ride"] = 1260, ["Mega|Fly|Ride"] = 8488.2}},
    ["rbxassetid://15504845135"] = {name = "Candy Hare", prices = {["default"] = 98.18, ["Fly"] = 211.54, ["Ride"] = 120.4, ["Fly|Ride"] = 198.18, ["Neon"] = 626.12, ["Neon|Ride"] = 421.32, ["Neon|Fly|Ride"] = 471.19, ["Mega"] = 2022.78, ["Mega|Ride"] = 4229.45, ["Mega|Fly|Ride"] = 2115.69}},
    ["rbxassetid://11758575657"] = {name = "Lunar Moon Bear", prices = {["default"] = 7.75, ["Fly"] = 39.38, ["Ride"] = 19.68, ["Fly|Ride"] = 45.94, ["Neon"] = 47.25, ["Neon|Ride"] = 62.51, ["Neon|Fly|Ride"] = 136.43, ["Mega"] = 761.25, ["Mega|Ride"] = 508.59, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://10318105392"] = {name = "Green Butterfly", prices = {["default"] = 42.32, ["Fly"] = 57.11, ["Ride"] = 42, ["Fly|Ride"] = 68.25, ["Neon"] = 210, ["Neon|Fly"] = 282.39, ["Neon|Ride"] = 185.04, ["Neon|Fly|Ride"] = 215.77, ["Mega"] = 786.89, ["Mega|Ride"] = 1205.71, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://84813815094145"] = {name = "Mermicorn", prices = {["default"] = 771.75, ["Fly"] = 894.37, ["Ride"] = 787.5, ["Fly|Ride"] = 782.25, ["Neon|Ride"] = 3937.5, ["Neon|Fly|Ride"] = 2820.69, ["Mega|Fly|Ride"] = 12691.49}},
    ["rbxassetid://4507163112"] = {name = "Christmas Egg", prices = {["default"] = 750.75}},
    ["rbxassetid://14689005829"] = {name = "Blazing Lion", prices = {["default"] = 3018.75, ["Ride"] = 3018.75, ["Fly|Ride"] = 3071.25, ["Neon|Ride"] = 30312.54, ["Neon|Fly|Ride"] = 9843.75, ["Mega|Fly|Ride"] = 90251.19}},
    ["rbxassetid://123647431892215"] = {name = "Hero Gibbon", prices = {["default"] = 138.93, ["Fly"] = 142.21, ["Ride"] = 423.07, ["Fly|Ride"] = 380.63, ["Neon"] = 851.82, ["Neon|Ride"] = 1128.5, ["Neon|Fly|Ride"] = 851.82, ["Mega"] = 5922.7, ["Mega|Fly|Ride"] = 3378.06}},
    ["rbxassetid://106457467498193"] = {name = "Scorching Kaijunior", prices = {["default"] = 62.91, ["Ride"] = 122.07, ["Fly|Ride"] = 157.5, ["Neon"] = 987.84, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 459.38, ["Mega|Fly|Ride"] = 2837.63}},
    ["rbxassetid://10926054030"] = {name = "Chimera", prices = {["default"] = 10.47, ["Fly"] = 131.25, ["Ride"] = 19.69, ["Fly|Ride"] = 51.19, ["Neon"] = 72.17, ["Neon|Fly"] = 328.13, ["Neon|Ride"] = 129.94, ["Neon|Fly|Ride"] = 195.57, ["Mega"] = 582.77, ["Mega|Ride"] = 618.06, ["Mega|Fly|Ride"] = 551.57}},
    ["rbxassetid://9490242683"] = {name = "Golden King Penguin", prices = {["default"] = 11.81, ["Fly"] = 32.82, ["Ride"] = 19.57, ["Fly|Ride"] = 45.93, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 653.63, ["Mega"] = 1312.5, ["Mega|Fly|Ride"] = 729.78}},
    ["rbxassetid://17119623510"] = {name = "Mushroom Friend", prices = {["default"] = 17.03, ["Ride"] = 24.94, ["Fly|Ride"] = 104.9, ["Neon"] = 113.17, ["Neon|Ride"] = 97.13, ["Neon|Fly|Ride"] = 141.73, ["Mega|Ride"] = 497.44, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://17174656536"] = {name = "Golden Tortoise Beetle", prices = {["default"] = 3.92, ["Ride"] = 22.31, ["Fly|Ride"] = 70.88, ["Neon"] = 32.82, ["Neon|Ride"] = 52.48, ["Neon|Fly|Ride"] = 155.97, ["Mega"] = 210, ["Mega|Fly|Ride"] = 353.27}},
    ["rbxassetid://84310117840681"] = {name = "Super Saru", prices = {["default"] = 17.07, ["Ride"] = 37.91, ["Fly|Ride"] = 72.19, ["Neon"] = 95.2, ["Neon|Ride"] = 296.15, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 656.25, ["Mega|Ride"] = 711.52, ["Mega|Fly|Ride"] = 618.06}},
    ["rbxassetid://77177643028234"] = {name = "Phantom Dragon", prices = {["default"] = 196.87, ["Fly"] = 249.61, ["Ride"] = 209.99, ["Fly|Ride"] = 256.99, ["Neon"] = 728.1, ["Neon|Ride"] = 681.19, ["Neon|Fly|Ride"] = 721.88, ["Mega"] = 5641.38, ["Mega|Ride"] = 4230.51, ["Mega|Fly|Ride"] = 3299.8}},
    ["rbxassetid://6245080265"] = {name = "Metal Ox", prices = {["default"] = 2.63, ["Fly"] = 14.96, ["Ride"] = 13.13, ["Fly|Ride"] = 30.7, ["Neon"] = 21, ["Neon|Fly"] = 84.63, ["Neon|Ride"] = 20.36, ["Neon|Fly|Ride"] = 69.24, ["Mega"] = 198.85, ["Mega|Ride"] = 197.03, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://3181728194"] = {name = "Unicorn", prices = {["default"] = 31.83, ["Fly"] = 114.35, ["Ride"] = 52.5, ["Fly|Ride"] = 97.96, ["Neon"] = 135.18, ["Neon|Ride"] = 116.8, ["Neon|Fly|Ride"] = 218.12, ["Mega"] = 548.6, ["Mega|Ride"] = 417.38, ["Mega|Fly|Ride"] = 492.06}},
    ["rbxassetid://4708551322"] = {name = "Turtle", prices = {["default"] = 720.56, ["Ride"] = 660.19, ["Fly|Ride"] = 689.07, ["Neon|Ride"] = 1786.32, ["Neon|Fly|Ride"] = 1470, ["Mega|Fly|Ride"] = 3543.75}},
    ["rbxassetid://5721844281"] = {name = "T-Rex", prices = {["default"] = 19.69, ["Fly"] = 36.09, ["Ride"] = 27.57, ["Fly|Ride"] = 66.94, ["Neon|Fly"] = 462.92, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 192.5, ["Mega"] = 1575, ["Mega|Fly|Ride"] = 643.06}},
    ["rbxassetid://16127039676"] = {name = "Midnight Dragon", prices = {["default"] = 210, ["Fly"] = 299.2, ["Ride"] = 225.64, ["Fly|Ride"] = 249.38, ["Neon"] = 1410.89, ["Neon|Fly|Ride"] = 984.38, ["Mega|Fly|Ride"] = 4174.46}},
    ["rbxassetid://7734925172"] = {name = "Halloween White Ghost Dragon", prices = {["default"] = 94.96, ["Fly"] = 139.07, ["Ride"] = 92.97, ["Fly|Ride"] = 131.25, ["Neon"] = 630.03, ["Neon|Fly"] = 643.06, ["Neon|Ride"] = 523.53, ["Neon|Fly|Ride"] = 464.21, ["Mega|Fly|Ride"] = 2165.63}},
    ["rbxassetid://18508016126"] = {name = "Bush Elephant", prices = {["default"] = 570.39, ["Ride"] = 590.61, ["Fly|Ride"] = 577.5, ["Neon|Ride"] = 2271.78, ["Neon|Fly|Ride"] = 2115.26, ["Mega|Fly|Ride"] = 9877.05}},
    ["rbxassetid://78218981883168"] = {name = "Coconut Friend", prices = {["default"] = 13.9, ["Ride"] = 41.53, ["Fly|Ride"] = 65.59, ["Neon"] = 60.38, ["Neon|Fly"] = 184.05, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 317.3, ["Mega|Ride"] = 353.27, ["Mega|Fly|Ride"] = 385.55}},
    ["rbxassetid://4184878050"] = {name = "Evil Unicorn", prices = {["default"] = 3622.5, ["Fly"] = 3928.67, ["Ride"] = 3704.11, ["Fly|Ride"] = 2887.5, ["Neon"] = 13890.38, ["Neon|Ride"] = 6790.32, ["Neon|Fly|Ride"] = 5248.69, ["Mega|Fly|Ride"] = 25402.13}},
    ["rbxassetid://103896000727935"] = {name = "Aestus", prices = {["default"] = 50.92, ["Fly"] = 102.16, ["Ride"] = 65.62, ["Fly|Ride"] = 127.32, ["Neon"] = 265.32, ["Neon|Fly"] = 416.63, ["Neon|Ride"] = 274.99, ["Neon|Fly|Ride"] = 354.38, ["Mega|Fly|Ride"] = 1378.13}},
    ["rbxassetid://9922229151"] = {name = "Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 21.16, ["Ride"] = 17.43, ["Fly|Ride"] = 43.61, ["Neon"] = 15.75, ["Neon|Fly"] = 44.63, ["Neon|Ride"] = 22.23, ["Neon|Fly|Ride"] = 63.48, ["Mega"] = 119.34, ["Mega|Fly"] = 452.82, ["Mega|Ride"] = 126.94, ["Mega|Fly|Ride"] = 194.01}},
    ["rbxassetid://82820245821381"] = {name = "Temple Friend", prices = {["default"] = 2.62, ["Fly"] = 57.12, ["Ride"] = 18.37, ["Fly|Ride"] = 155.12, ["Neon"] = 14.44, ["Neon|Ride"] = 62.51, ["Neon|Fly|Ride"] = 291.67, ["Mega"] = 139.62, ["Mega|Ride"] = 180.39, ["Mega|Fly|Ride"] = 332.18}},
    ["rbxassetid://6404812861"] = {name = "Diamond Ladybug", prices = {["default"] = 28.88, ["Fly"] = 48.67, ["Ride"] = 31.5, ["Fly|Ride"] = 32.82, ["Neon|Fly|Ride"] = 184.05, ["Mega|Fly|Ride"] = 1326.28}},
    ["rbxassetid://107535752953647"] = {name = "Strawberry Tortle", prices = {["default"] = 527.83, ["Ride"] = 654.93, ["Fly|Ride"] = 841.87, ["Neon"] = 6345.75, ["Neon|Ride"] = 4089.85, ["Neon|Fly|Ride"] = 3150, ["Mega|Fly|Ride"] = 16976.38}},
    ["rbxassetid://95844539868957"] = {name = "Amethyst Penguin", prices = {["default"] = 4415.07, ["Ride"] = 4987.77, ["Fly|Ride"] = 4200}},
    ["rbxassetid://6240249282"] = {name = "Guardian Lion", prices = {["default"] = 20.98, ["Fly"] = 24.54, ["Ride"] = 21.21, ["Fly|Ride"] = 38.07, ["Neon"] = 452.12, ["Neon|Ride"] = 105.77, ["Neon|Fly|Ride"] = 115.39, ["Mega"] = 2538.31, ["Mega|Ride"] = 2027.74, ["Mega|Fly|Ride"] = 419.58}},
    ["rbxassetid://11496077150"] = {name = "Ice Moth Dragon", prices = {["default"] = 11.43, ["Fly"] = 41.69, ["Ride"] = 26.25, ["Fly|Ride"] = 72.19, ["Neon"] = 89.25, ["Neon|Fly"] = 211.54, ["Neon|Ride"] = 70.52, ["Neon|Fly|Ride"] = 116.82, ["Mega"] = 420.76, ["Mega|Ride"] = 420.94, ["Mega|Fly|Ride"] = 424.77}},
    ["rbxassetid://5862774166"] = {name = "Skele-Rex", prices = {["default"] = 34.13, ["Fly"] = 46.32, ["Ride"] = 38.98, ["Fly|Ride"] = 53.82, ["Neon"] = 294.04, ["Neon|Ride"] = 211.84, ["Neon|Fly|Ride"] = 223.02, ["Mega|Fly|Ride"] = 839.16}},
    ["rbxassetid://11773429123"] = {name = "Nessie", prices = {["default"] = 194.25, ["Ride"] = 221.82, ["Fly|Ride"] = 283.05, ["Neon|Ride"] = 998.82, ["Neon|Fly|Ride"] = 815.07, ["Mega"] = 10576.23, ["Mega|Fly|Ride"] = 3150}},
    ["rbxassetid://121782270350526"] = {name = "Dark Choccybunny", prices = {["default"] = 3.86, ["Ride"] = 65.62, ["Fly|Ride"] = 65.63, ["Neon"] = 19.69, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 104.72, ["Neon|Fly|Ride"] = 155.1, ["Mega"] = 112.77, ["Mega|Ride"] = 132.56, ["Mega|Fly|Ride"] = 574.23}},
    ["rbxassetid://129591977577854"] = {name = "Ballet Swan", prices = {["default"] = 131.25, ["Fly"] = 174.57, ["Ride"] = 150.93, ["Fly|Ride"] = 199.5, ["Neon"] = 708.85, ["Neon|Fly"] = 761.51, ["Neon|Ride"] = 706.01, ["Neon|Fly|Ride"] = 644.55, ["Mega"] = 3493.34, ["Mega|Ride"] = 3243.74, ["Mega|Fly|Ride"] = 2624.99}},
    ["rbxassetid://9669227320"] = {name = "Zodiac Minion Chick", prices = {["default"] = 2.1, ["Fly"] = 27.18, ["Ride"] = 14.44, ["Fly|Ride"] = 39.37, ["Neon"] = 17.07, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 262.5, ["Mega|Ride"] = 111.57, ["Mega|Fly|Ride"] = 314.99}},
    ["rbxassetid://13462536955"] = {name = "Caelum Cervi", prices = {["default"] = 219.82, ["Fly"] = 270.77, ["Ride"] = 207.38, ["Fly|Ride"] = 220.5, ["Neon"] = 1544.16, ["Neon|Fly|Ride"] = 892.5, ["Mega"] = 10576.23, ["Mega|Fly|Ride"] = 3604.44}},
    ["rbxassetid://10137833794"] = {name = "Green-Chested Pheasant", prices = {["default"] = 10.48, ["Fly"] = 423.94, ["Ride"] = 24.05, ["Fly|Ride"] = 72.19, ["Neon"] = 107.89, ["Neon|Fly"] = 293.96, ["Neon|Ride"] = 141.73, ["Neon|Fly|Ride"] = 156.54, ["Mega|Ride"] = 592.29, ["Mega|Fly|Ride"] = 507.6}},
    ["rbxassetid://16994954002"] = {name = "Brachiosaurus", prices = {["default"] = 2.1, ["Ride"] = 20.77, ["Fly|Ride"] = 52.5, ["Neon"] = 7.34, ["Neon|Fly"] = 170.63, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 103.59, ["Mega"] = 86.63, ["Mega|Fly"] = 423.07, ["Mega|Ride"] = 77.56, ["Mega|Fly|Ride"] = 258.33}},
    ["rbxassetid://121938982134212"] = {name = "Gecko Ducky", prices = {["default"] = 2.1, ["Ride"] = 42.32, ["Neon"] = 3.75, ["Mega"] = 12.12, ["Mega|Fly|Ride"] = 138.57}},
    ["rbxassetid://17649624018"] = {name = "Kid Goat", prices = {["default"] = 2.1, ["Ride"] = 23.17, ["Fly|Ride"] = 141.23, ["Neon"] = 6.04, ["Neon|Ride"] = 44.54, ["Neon|Fly|Ride"] = 105.34, ["Mega"] = 70.85, ["Mega|Fly"] = 154317.35, ["Mega|Ride"] = 90.97, ["Mega|Fly|Ride"] = 190.21}},
    ["rbxassetid://4440867127"] = {name = "Chicken", prices = {["default"] = 62.99, ["Fly"] = 105.78, ["Ride"] = 98.44, ["Fly|Ride"] = 156.39, ["Neon"] = 249.38, ["Neon|Ride"] = 275.57, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 1234.26, ["Mega|Ride"] = 1311.19, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://5721844165"] = {name = "Tasmanian Tiger", prices = {["default"] = 2.1, ["Fly"] = 45.82, ["Ride"] = 18.38, ["Fly|Ride"] = 28.67, ["Neon"] = 6.57, ["Neon|Ride"] = 40.14, ["Neon|Fly|Ride"] = 127.26, ["Mega"] = 129.94, ["Mega|Ride"] = 126.25, ["Mega|Fly|Ride"] = 257.25}},
    ["rbxassetid://14146063876"] = {name = "Cockroach", prices = {["default"] = 14.31, ["Ride"] = 52.08, ["Neon"] = 66.36, ["Neon|Ride"] = 111.57, ["Mega"] = 399.8, ["Mega|Ride"] = 515.01, ["Mega|Fly|Ride"] = 703.5}},
    ["rbxassetid://135555287601448"] = {name = "Rubber Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 19.05, ["Neon|Fly|Ride"] = 240.1, ["Mega"] = 14.33, ["Mega|Ride"] = 57.02, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://9664487060"] = {name = "Ant", prices = {["default"] = 2.1, ["Fly"] = 15.69, ["Ride"] = 15.88, ["Neon"] = 2.1, ["Neon|Fly"] = 17.07, ["Neon|Ride"] = 8.48, ["Neon|Fly|Ride"] = 52.41, ["Mega"] = 14.31, ["Mega|Fly"] = 41.26, ["Mega|Ride"] = 17.54, ["Mega|Fly|Ride"] = 66.61}},
    ["rbxassetid://3293758505"] = {name = "Otter", prices = {["default"] = 2.1, ["Fly"] = 21.16, ["Ride"] = 11.82, ["Fly|Ride"] = 28.88, ["Neon"] = 2.1, ["Neon|Fly"] = 39.35, ["Neon|Ride"] = 11.61, ["Neon|Fly|Ride"] = 41.62, ["Mega"] = 28.56, ["Mega|Ride"] = 40.31, ["Mega|Fly|Ride"] = 57.28}},
    ["rbxassetid://79698905581979"] = {name = "Ms. Muffet", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 33.86, ["Mega"] = 11.81, ["Mega|Fly"] = 99.44, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 211.54}},
    ["rbxassetid://13620861015"] = {name = "Flying Fish", prices = {["default"] = 2.1, ["Fly"] = 31.75, ["Ride"] = 14, ["Fly|Ride"] = 107.63, ["Neon"] = 3.93, ["Neon|Ride"] = 48.56, ["Neon|Fly|Ride"] = 73.43, ["Mega"] = 32.71, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 49.71, ["Mega|Fly|Ride"] = 78.75}},
    ["rbxassetid://100439668574210"] = {name = "Jiggly Jerboa", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 31.5, ["Neon|Fly|Ride"] = 140.63, ["Mega"] = 13.11, ["Mega|Ride"] = 86.61, ["Mega|Fly|Ride"] = 185.19}},
    ["rbxassetid://14815828879"] = {name = "Ghost", prices = {["default"] = 2.1, ["Fly"] = 23.63, ["Ride"] = 16.54, ["Fly|Ride"] = 45.15, ["Neon"] = 6.02, ["Neon|Fly"] = 37.96, ["Neon|Ride"] = 20.89, ["Neon|Fly|Ride"] = 66.85, ["Mega"] = 28.56, ["Mega|Fly"] = 119.53, ["Mega|Ride"] = 58.99, ["Mega|Fly|Ride"] = 71.03}},
    ["rbxassetid://140565380261180"] = {name = "Galapagos Sea Lion", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 16.25, ["Mega"] = 10.5, ["Mega|Ride"] = 36.91, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://14146188240"] = {name = "Bluebottle Fly", prices = {["default"] = 2.1, ["Ride"] = 142.79, ["Fly|Ride"] = 281.34, ["Neon"] = 14.34, ["Mega"] = 140.44, ["Mega|Fly|Ride"] = 197.78}},
    ["rbxassetid://15930540035"] = {name = "Sandfish", prices = {["default"] = 2.1, ["Ride"] = 56.42, ["Neon"] = 18.38}},
    ["rbxassetid://74774507671765"] = {name = "Island Tarsier", prices = {["default"] = 2.36, ["Ride"] = 17.07, ["Neon"] = 3.04, ["Neon|Ride"] = 34.13, ["Mega"] = 31.26, ["Mega|Ride"] = 155.1, ["Mega|Fly|Ride"] = 104.25}},
    ["rbxassetid://9678196095"] = {name = "Mouse", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 11.45, ["Fly|Ride"] = 24.34, ["Neon"] = 2.1, ["Neon|Fly"] = 33.07, ["Neon|Ride"] = 12.96, ["Neon|Fly|Ride"] = 26.25, ["Mega"] = 8.42, ["Mega|Ride"] = 15.49, ["Mega|Fly|Ride"] = 45.94}},
    ["rbxassetid://100695038890951"] = {name = "Basic Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13104111122"] = {name = "Piranha", prices = {["default"] = 2.1, ["Fly"] = 72.19, ["Ride"] = 218.19, ["Neon"] = 19.69, ["Mega"] = 252.79, ["Mega|Fly"] = 282.39, ["Mega|Ride"] = 351.04}},
    ["rbxassetid://110856597065248"] = {name = "Bakeneko", prices = {["default"] = 2.1, ["Ride"] = 21.16, ["Fly|Ride"] = 39.38, ["Neon"] = 4.65, ["Neon|Fly"] = 57.12, ["Neon|Ride"] = 19.06, ["Neon|Fly|Ride"] = 74.05, ["Mega"] = 23.63, ["Mega|Ride"] = 29.96, ["Mega|Fly|Ride"] = 82.69}},
    ["rbxassetid://128979941112615"] = {name = "Dirty Ducky", prices = {["default"] = 2.1, ["Ride"] = 70.88, ["Neon"] = 7.87, ["Neon|Fly|Ride"] = 141.73, ["Mega"] = 68.16, ["Mega|Ride"] = 233.63, ["Mega|Fly|Ride"] = 370.37}},
    ["rbxassetid://12479656052"] = {name = "Maleo Bird", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 32.8, ["Fly|Ride"] = 192.5, ["Neon"] = 8.81, ["Neon|Fly"] = 91.44, ["Neon|Ride"] = 42.32, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 42.32, ["Mega|Fly|Ride"] = 279.98}},
    ["rbxassetid://3200646599"] = {name = "Cat", prices = {["default"] = 2.1, ["Fly"] = 12.38, ["Ride"] = 9.75, ["Neon"] = 2.1, ["Neon|Fly"] = 11.1, ["Neon|Ride"] = 7.88, ["Neon|Fly|Ride"] = 27.51, ["Mega"] = 12.93, ["Mega|Ride"] = 15.75, ["Mega|Fly|Ride"] = 43.31}},
    ["rbxassetid://12479810452"] = {name = "Bali Starling", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 27.57, ["Fly|Ride"] = 40.69, ["Neon"] = 15.7, ["Neon|Ride"] = 111.13, ["Neon|Fly|Ride"] = 63.48, ["Mega"] = 155.1, ["Mega|Ride"] = 164.07, ["Mega|Fly|Ride"] = 184.05}},
    ["rbxassetid://9982819219"] = {name = "Dugong", prices = {["default"] = 3.93, ["Fly"] = 48.76, ["Neon"] = 37.7, ["Neon|Ride"] = 89.88, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 221.28, ["Mega|Fly"] = 316.24, ["Mega|Ride"] = 309.44, ["Mega|Fly|Ride"] = 524.35}},
    ["rbxassetid://3181727229"] = {name = "Buffalo", prices = {["default"] = 2.1, ["Fly"] = 11.44, ["Ride"] = 11.44, ["Fly|Ride"] = 71.93, ["Neon"] = 2.1, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 13.13, ["Neon|Fly|Ride"] = 31.26, ["Mega"] = 15.65, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 12.74, ["Mega|Fly|Ride"] = 116.81}},
    ["rbxassetid://99694153348188"] = {name = "Urchin", prices = {["default"] = 2.59, ["Ride"] = 15.74, ["Neon"] = 6.56, ["Neon|Fly"] = 78.28, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 42.31, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 309.03}},
    ["rbxassetid://84089584046947"] = {name = "Blue Butterfly", prices = {["default"] = 2.1, ["Ride"] = 28.88, ["Fly|Ride"] = 131.25, ["Neon"] = 2.63, ["Neon|Fly"] = 156.54, ["Neon|Ride"] = 282.39, ["Neon|Fly|Ride"] = 309.9, ["Mega"] = 28.54, ["Mega|Ride"] = 77.56, ["Mega|Fly|Ride"] = 162.75}},
    ["rbxassetid://124485808787576"] = {name = "Tegu", prices = {["default"] = 2.1, ["Fly"] = 120.59, ["Ride"] = 31.27, ["Fly|Ride"] = 42.36, ["Neon"] = 2.1, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 48.66, ["Mega"] = 13.01, ["Mega|Ride"] = 36.75, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://8938703774"] = {name = "Bullfrog", prices = {["default"] = 2.1, ["Fly"] = 27.51, ["Ride"] = 15.65, ["Fly|Ride"] = 77.44, ["Neon"] = 4.65, ["Neon|Fly"] = 42.32, ["Neon|Ride"] = 36.06, ["Neon|Fly|Ride"] = 112.12, ["Mega"] = 90.57, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 495.37}},
    ["rbxassetid://102746202827395"] = {name = "Hopbop", prices = {["default"] = 2.1, ["Ride"] = 42.45, ["Neon"] = 4.66, ["Neon|Fly"] = 32.82, ["Mega"] = 52.5, ["Mega|Ride"] = 96.79}},
    ["rbxassetid://6498255997"] = {name = "Stingray", prices = {["default"] = 2.1, ["Fly"] = 19.09, ["Ride"] = 13.86, ["Fly|Ride"] = 31.5, ["Neon"] = 4.64, ["Neon|Fly"] = 70.88, ["Neon|Ride"] = 13, ["Neon|Fly|Ride"] = 49.92, ["Mega"] = 49.72, ["Mega|Fly"] = 113.17, ["Mega|Ride"] = 105.76, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://13104106555"] = {name = "Mosquito", prices = {["default"] = 2.1, ["Ride"] = 112.12, ["Neon"] = 62.57, ["Mega"] = 296.63, ["Mega|Fly|Ride"] = 1163.4}},
    ["rbxassetid://5721843483"] = {name = "Ground Sloth", prices = {["default"] = 2.1, ["Fly"] = 15.88, ["Ride"] = 14.27, ["Fly|Ride"] = 56.44, ["Neon"] = 6.24, ["Neon|Fly"] = 82.5, ["Neon|Ride"] = 19.09, ["Neon|Fly|Ride"] = 139.78, ["Mega"] = 141.75, ["Mega|Ride"] = 155.14, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://4506925908"] = {name = "Robin", prices = {["default"] = 2.1, ["Fly"] = 12.75, ["Ride"] = 15.88, ["Fly|Ride"] = 36.75, ["Neon"] = 7.63, ["Neon|Fly"] = 19.69, ["Neon|Ride"] = 42.32, ["Neon|Fly|Ride"] = 108.21, ["Mega"] = 160.96, ["Mega|Ride"] = 72.17, ["Mega|Fly|Ride"] = 194.25}},
    ["rbxassetid://10382786163"] = {name = "Sado Mole", prices = {["default"] = 2.1, ["Fly"] = 79.47, ["Fly|Ride"] = 105, ["Neon"] = 40.78, ["Neon|Fly"] = 184.05, ["Mega"] = 282.39}},
    ["rbxassetid://14471275373"] = {name = "Ash Zebra", prices = {["default"] = 16.42, ["Neon"] = 126.34, ["Mega"] = 638.82, ["Mega|Fly|Ride"] = 528.83}},
    ["rbxassetid://15923574361"] = {name = "Armadillo", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 23.17, ["Fly|Ride"] = 65.63, ["Neon"] = 26.25, ["Mega"] = 309.03, ["Mega|Ride"] = 447.92}},
    ["rbxassetid://15921927876"] = {name = "Coyote", prices = {["default"] = 4.05, ["Ride"] = 36.74, ["Fly|Ride"] = 118.13, ["Neon"] = 43.32, ["Neon|Ride"] = 155.1, ["Mega"] = 191.63, ["Mega|Ride"] = 229.69, ["Mega|Fly|Ride"] = 349.79}},
    ["rbxassetid://74353184935672"] = {name = "Sheepdog Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 34.38, ["Mega"] = 15.84, ["Mega|Fly"] = 141.73, ["Mega|Ride"] = 84.63, ["Mega|Fly|Ride"] = 728.44}},
    ["rbxassetid://4748889845"] = {name = "Easter 2020 Egg", prices = {["default"] = 52.49}},
    ["rbxassetid://4752655872"] = {name = "Chick", prices = {["default"] = 3.85, ["Fly"] = 15.18, ["Ride"] = 15.88, ["Fly|Ride"] = 42.32, ["Neon"] = 36.75, ["Neon|Fly"] = 37.03, ["Neon|Ride"] = 32.44, ["Neon|Fly|Ride"] = 82.68, ["Mega|Ride"] = 243.27, ["Mega|Fly|Ride"] = 310.99}},
    ["rbxassetid://17174085645"] = {name = "Garden Snake", prices = {["default"] = 2.1, ["Ride"] = 9.19, ["Fly|Ride"] = 32.82, ["Neon"] = 2.1, ["Neon|Ride"] = 39.37, ["Neon|Fly|Ride"] = 63.48, ["Mega"] = 18.38, ["Mega|Ride"] = 68.25, ["Mega|Fly|Ride"] = 139.62}},
    ["rbxassetid://17661844380"] = {name = "Show Pony", prices = {["default"] = 2.1, ["Ride"] = 45.94, ["Fly|Ride"] = 386.63, ["Neon"] = 3.94, ["Neon|Ride"] = 19.67, ["Mega"] = 38.85, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 112.88}},
    ["rbxassetid://8077196440"] = {name = "Walrus", prices = {["default"] = 2.1, ["Fly"] = 45.94, ["Ride"] = 14, ["Neon"] = 3.93, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 48.67, ["Mega"] = 140.41, ["Mega|Ride"] = 197.78, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://13104118499"] = {name = "Liger", prices = {["default"] = 5.25, ["Ride"] = 28.56, ["Fly|Ride"] = 49.72, ["Neon"] = 30.43, ["Neon|Ride"] = 291.38, ["Neon|Fly|Ride"] = 172.6, ["Mega"] = 278.92, ["Mega|Ride"] = 249.38}},
    ["rbxassetid://120937667166493"] = {name = "Aye Aye", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 35.44, ["Mega"] = 11.8, ["Mega|Fly"] = 118.13, ["Mega|Ride"] = 43.09, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://3199974297"] = {name = "Cracked Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15348350458"] = {name = "Beluga Whale", prices = {["default"] = 2.1, ["Ride"] = 18.98, ["Fly|Ride"] = 57.12, ["Neon"] = 2.1, ["Neon|Fly"] = 29.29, ["Neon|Ride"] = 17.05, ["Neon|Fly|Ride"] = 66.65, ["Mega"] = 35.2, ["Mega|Fly"] = 155.1, ["Mega|Ride"] = 51.1, ["Mega|Fly|Ride"] = 85.32}},
    ["rbxassetid://7126719464"] = {name = "Wolpertinger", prices = {["default"] = 2.1, ["Fly"] = 15.11, ["Ride"] = 15.9, ["Fly|Ride"] = 52.5, ["Neon"] = 4.65, ["Neon|Fly"] = 103.66, ["Neon|Ride"] = 18.35, ["Neon|Fly|Ride"] = 42.32, ["Mega"] = 52.5, ["Mega|Ride"] = 78.28, ["Mega|Fly|Ride"] = 133.44}},
    ["rbxassetid://125112456358906"] = {name = "Frankenfeline", prices = {["default"] = 2.1, ["Fly"] = 95.2, ["Ride"] = 282.63, ["Neon"] = 3.93, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 54.69, ["Mega"] = 15.51, ["Mega|Fly"] = 57.12, ["Mega|Ride"] = 40.47, ["Mega|Fly|Ride"] = 111.57}},
    ["rbxassetid://80556114592490"] = {name = "Japanese Snow Fairy", prices = {["default"] = 2.1, ["Neon"] = 3.74, ["Neon|Ride"] = 70.88, ["Neon|Fly|Ride"] = 126.93, ["Mega"] = 13.13, ["Mega|Fly"] = 105, ["Mega|Ride"] = 52.91, ["Mega|Fly|Ride"] = 163.9}},
    ["rbxassetid://124671555129102"] = {name = "Ratatoskr", prices = {["default"] = 2.1, ["Fly"] = 60.48, ["Ride"] = 15.73, ["Fly|Ride"] = 52.41, ["Neon"] = 2.63, ["Neon|Fly"] = 45.93, ["Neon|Ride"] = 23.28, ["Neon|Fly|Ride"] = 51.1, ["Mega"] = 16.44, ["Mega|Ride"] = 44.3, ["Mega|Fly|Ride"] = 85.32}},
    ["rbxassetid://116184296449988"] = {name = "Pinkypillar", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Neon"] = 2.1, ["Neon|Ride"] = 70.88, ["Mega"] = 16.26, ["Mega|Ride"] = 401.62}},
    ["rbxassetid://74353532164157"] = {name = "Red Panda Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Fly"] = 63.48, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 420, ["Mega"] = 18.25, ["Mega|Ride"] = 262.5}},
    ["rbxassetid://4708551264"] = {name = "Bandicoot", prices = {["default"] = 2.1, ["Fly"] = 25.62, ["Ride"] = 13.8, ["Fly|Ride"] = 105, ["Neon"] = 3.94, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 74.68, ["Mega"] = 39.29, ["Mega|Ride"] = 39.48, ["Mega|Fly|Ride"] = 123.03}},
    ["rbxassetid://12480314681"] = {name = "Malaysian Tapir", prices = {["default"] = 7.85, ["Neon"] = 91.86, ["Mega"] = 418.69, ["Mega|Ride"] = 462.96, ["Mega|Fly|Ride"] = 620.85}},
    ["rbxassetid://17482380743"] = {name = "Classic Teapot", prices = {["default"] = 2.1, ["Ride"] = 31.81, ["Fly|Ride"] = 170.63, ["Neon"] = 94.5, ["Mega"] = 423.07, ["Mega|Ride"] = 345.85, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://14146142724"] = {name = "Mongoose", prices = {["default"] = 3.1, ["Ride"] = 35.1, ["Fly|Ride"] = 274.09, ["Neon"] = 17.37, ["Neon|Ride"] = 84, ["Mega"] = 309.44, ["Mega|Ride"] = 291.37, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://3181727351"] = {name = "Dog", prices = {["default"] = 2.1, ["Fly"] = 11.82, ["Ride"] = 10.47, ["Fly|Ride"] = 20.98, ["Neon"] = 2.1, ["Neon|Fly"] = 15.88, ["Neon|Ride"] = 9.86, ["Neon|Fly|Ride"] = 19.67, ["Mega"] = 9.3, ["Mega|Fly"] = 24.83, ["Mega|Ride"] = 17.05, ["Mega|Fly|Ride"] = 62.49}},
    ["rbxassetid://14267322852"] = {name = "Angelfish", prices = {["default"] = 2.1, ["Fly"] = 51.19, ["Ride"] = 55.13, ["Neon"] = 5.5, ["Neon|Fly"] = 141.73, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 68.23, ["Mega|Ride"] = 91.88}},
    ["rbxassetid://110130591707207"] = {name = "California Condor", prices = {["default"] = 2.1, ["Fly"] = 23.28, ["Ride"] = 31.5, ["Neon"] = 2.1, ["Neon|Fly"] = 21.16, ["Neon|Ride"] = 20.11, ["Neon|Fly|Ride"] = 79.04, ["Mega"] = 11.6, ["Mega|Ride"] = 35.43, ["Mega|Fly|Ride"] = 206.52}},
    ["rbxassetid://123567499475377"] = {name = "Forest Sprite", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 14.11, ["Mega|Fly"] = 69.82, ["Mega|Ride"] = 71.93, ["Mega|Fly|Ride"] = 211.54}},
    ["rbxassetid://8663441035"] = {name = "Lunar White Tiger", prices = {["default"] = 2.1, ["Fly"] = 78.75, ["Ride"] = 14.33, ["Fly|Ride"] = 62.42, ["Neon"] = 11.5, ["Neon|Fly"] = 42.32, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 58.04, ["Mega"] = 111.57, ["Mega|Ride"] = 169.24, ["Mega|Fly|Ride"] = 191.45}},
    ["rbxassetid://16000498338"] = {name = "Groundhog", prices = {["default"] = 175.88, ["Ride"] = 223.13, ["Fly|Ride"] = 278.17, ["Neon"] = 1057.64, ["Neon|Ride"] = 1050, ["Neon|Fly|Ride"] = 840, ["Mega"] = 8461, ["Mega|Fly|Ride"] = 3360}},
    ["rbxassetid://73268582142443"] = {name = "Kelp Raider", prices = {["default"] = 2.23, ["Fly|Ride"] = 52.5, ["Neon"] = 12.74, ["Neon|Ride"] = 48.8, ["Mega"] = 69.45, ["Mega|Ride"] = 125.87, ["Mega|Fly|Ride"] = 419.9}},
    ["rbxassetid://16369178617"] = {name = "Ornate Horned Frog", prices = {["default"] = 4.14, ["Fly"] = 103.68, ["Ride"] = 24.1, ["Fly|Ride"] = 141.73, ["Neon"] = 56.91, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 522.38, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 1057.64}},
    ["rbxassetid://6245080170"] = {name = "Lunar Ox", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 13, ["Fly|Ride"] = 59.76, ["Neon"] = 3.93, ["Neon|Fly"] = 28.02, ["Neon|Ride"] = 38.07, ["Neon|Fly|Ride"] = 42.31, ["Mega"] = 31.26, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 133.11}},
    ["rbxassetid://92652981666929"] = {name = "Starmite", prices = {["default"] = 2.1, ["Ride"] = 23.42, ["Fly|Ride"] = 122.71, ["Neon"] = 6.09, ["Neon|Fly"] = 42.32, ["Neon|Ride"] = 103.52, ["Mega"] = 91.29, ["Mega|Ride"] = 137.51}},
    ["rbxassetid://9482496753"] = {name = "King Penguin", prices = {["default"] = 3.94, ["Fly"] = 22.91, ["Ride"] = 14.44, ["Fly|Ride"] = 38.07, ["Neon"] = 26.24, ["Neon|Ride"] = 82.5, ["Neon|Fly|Ride"] = 77.56, ["Mega"] = 160.13, ["Mega|Ride"] = 176.04, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://10489161125"] = {name = "Tanuki", prices = {["default"] = 9.19, ["Ride"] = 28.51, ["Fly|Ride"] = 246.75, ["Neon"] = 78.75, ["Neon|Ride"] = 44.63, ["Neon|Fly|Ride"] = 628.25, ["Mega"] = 274.73, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 504.67}},
    ["rbxassetid://7126720060"] = {name = "Wyvern", prices = {["default"] = 2.1, ["Fly"] = 16.68, ["Ride"] = 11.81, ["Fly|Ride"] = 23.63, ["Neon"] = 17.73, ["Neon|Fly"] = 23.15, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 66.93, ["Mega"] = 196.88, ["Mega|Fly"] = 384.57, ["Mega|Ride"] = 398.65, ["Mega|Fly|Ride"] = 242.96}},
    ["rbxassetid://4506925800"] = {name = "Swan", prices = {["default"] = 48.57, ["Fly"] = 115.5, ["Ride"] = 64.78, ["Fly|Ride"] = 118.13, ["Neon"] = 280.47, ["Neon|Fly"] = 355.38, ["Neon|Ride"] = 288.75, ["Neon|Fly|Ride"] = 288.75, ["Mega|Ride"] = 1551.55, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://13621428133"] = {name = "Tortuga de la Isla", prices = {["default"] = 183.75, ["Fly"] = 248.07, ["Ride"] = 220.5, ["Fly|Ride"] = 262.5, ["Neon|Ride"] = 1181.25, ["Neon|Fly|Ride"] = 773.07, ["Mega"] = 10576.23, ["Mega|Fly|Ride"] = 3029.25}},
    ["rbxassetid://6684832189"] = {name = "Lamb", prices = {["default"] = 53.8, ["Fly"] = 91.86, ["Ride"] = 64.22, ["Fly|Ride"] = 107.63, ["Neon"] = 288.75, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 281.34, ["Mega|Fly|Ride"] = 1128.75}},
    ["rbxassetid://122365328950491"] = {name = "Blossom Snake", prices = {["default"] = 3.93, ["Ride"] = 77.84, ["Neon"] = 18.01, ["Neon|Ride"] = 36.72, ["Neon|Fly|Ride"] = 150.29, ["Mega"] = 210, ["Mega|Ride"] = 239.32, ["Mega|Fly|Ride"] = 293.98}},
    ["rbxassetid://14360919997"] = {name = "Toasty Red Panda", prices = {["default"] = 8.33, ["Ride"] = 27.44, ["Fly|Ride"] = 81.38, ["Neon"] = 53.26, ["Neon|Ride"] = 81.36, ["Neon|Fly|Ride"] = 197.78, ["Mega"] = 246.75, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://3181727278"] = {name = "Rabbit", prices = {["default"] = 2.1, ["Fly"] = 20.85, ["Ride"] = 17.37, ["Fly|Ride"] = 69.46, ["Neon"] = 3.93, ["Neon|Fly"] = 24.94, ["Neon|Ride"] = 17.64, ["Neon|Fly|Ride"] = 52.45, ["Mega"] = 31.26, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 64.32, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://14782579567"] = {name = "Nightmare Owl", prices = {["default"] = 6.03, ["Fly"] = 25.99, ["Ride"] = 25.15, ["Fly|Ride"] = 103.69, ["Neon"] = 35.97, ["Neon|Ride"] = 105.77, ["Neon|Fly|Ride"] = 112.12, ["Mega"] = 355.32, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 864.94}},
    ["rbxassetid://6498256342"] = {name = "Narwhal", prices = {["default"] = 2.1, ["Fly"] = 14.44, ["Ride"] = 13.13, ["Fly|Ride"] = 39.38, ["Neon"] = 10.5, ["Neon|Fly"] = 145.69, ["Neon|Ride"] = 21.95, ["Neon|Fly|Ride"] = 53.55, ["Mega"] = 131.24, ["Mega|Ride"] = 137.51, ["Mega|Fly|Ride"] = 203.44}},
    ["rbxassetid://9227407648"] = {name = "Ibex", prices = {["default"] = 2.1, ["Ride"] = 19.06, ["Fly|Ride"] = 328.13, ["Neon"] = 13.13, ["Neon|Ride"] = 57.28, ["Neon|Fly|Ride"] = 423.07, ["Mega"] = 99.44, ["Mega|Ride"] = 209.43, ["Mega|Fly|Ride"] = 155.67}},
    ["rbxassetid://16440727263"] = {name = "Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 28.56, ["Ride"] = 15.91, ["Neon"] = 2.1, ["Neon|Ride"] = 16.94, ["Neon|Fly|Ride"] = 70.88, ["Mega"] = 15.28, ["Mega|Ride"] = 35.97, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://10318106327"] = {name = "Yellow Butterfly", prices = {["default"] = 4.65, ["Fly"] = 15.88, ["Ride"] = 13.13, ["Fly|Ride"] = 57.12, ["Neon"] = 5.25, ["Neon|Fly"] = 70.71, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 76.17, ["Mega"] = 99.75, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 192.29}},
    ["rbxassetid://13894169749"] = {name = "Black Kite", prices = {["default"] = 2.1, ["Fly"] = 31.8, ["Ride"] = 20.16, ["Fly|Ride"] = 42.32, ["Neon"] = 32.68, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 70.88, ["Mega"] = 141.73, ["Mega|Fly|Ride"] = 195.16}},
    ["rbxassetid://4506925595"] = {name = "Polar Bear", prices = {["default"] = 93.14, ["Fly"] = 155.79, ["Ride"] = 124.69, ["Fly|Ride"] = 203.43, ["Neon"] = 439.68, ["Neon|Ride"] = 480.17, ["Neon|Fly|Ride"] = 471.72, ["Mega|Fly|Ride"] = 1837.5}},
    ["rbxassetid://14639006189"] = {name = "Canada Goose", prices = {["default"] = 6.6, ["Ride"] = 196.88, ["Fly|Ride"] = 206.07, ["Neon"] = 78.28, ["Neon|Ride"] = 105.77, ["Neon|Fly|Ride"] = 891.59, ["Mega"] = 282.39, ["Mega|Ride"] = 410.38, ["Mega|Fly|Ride"] = 419.62}},
    ["rbxassetid://5721844402"] = {name = "Triceratops", prices = {["default"] = 2.1, ["Fly"] = 17.77, ["Ride"] = 12.5, ["Fly|Ride"] = 63.48, ["Neon"] = 12.75, ["Neon|Ride"] = 43.89, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 249.9, ["Mega|Fly|Ride"] = 249.27}},
    ["rbxassetid://83805820117149"] = {name = "Golden Jaguar", prices = {["default"] = 31.27, ["Ride"] = 42.32, ["Fly|Ride"] = 156.19, ["Neon"] = 91.88, ["Neon|Ride"] = 115.77, ["Neon|Fly|Ride"] = 275.63, ["Mega"] = 424.24, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 590.17}},
    ["rbxassetid://13936754497"] = {name = "Pinocchio", prices = {["default"] = 3.92}},
    ["rbxassetid://17059776562"] = {name = "Ankylosaurus", prices = {["default"] = 4.86, ["Ride"] = 17.12, ["Neon"] = 13.13, ["Neon|Fly|Ride"] = 564.78, ["Mega"] = 281.54, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 633.53}},
    ["rbxassetid://3181727813"] = {name = "Horse", prices = {["default"] = 34.13, ["Fly"] = 32.82, ["Ride"] = 22.32, ["Fly|Ride"] = 35.62, ["Neon|Fly"] = 101818.18, ["Neon|Ride"] = 126.93, ["Neon|Fly|Ride"] = 125.99, ["Mega"] = 2115.26, ["Mega|Ride"] = 691.7, ["Mega|Fly|Ride"] = 523.69}},
    ["rbxassetid://101098195340953"] = {name = "Mexican Wolf", prices = {["default"] = 2.1, ["Ride"] = 63.48, ["Neon"] = 2.1, ["Neon|Ride"] = 31.26, ["Neon|Fly|Ride"] = 136.58, ["Mega"] = 24.86, ["Mega|Ride"] = 48.54, ["Mega|Fly|Ride"] = 160.81}},
    ["rbxassetid://13894408663"] = {name = "Seagull", prices = {["default"] = 2.63, ["Fly"] = 17.03, ["Ride"] = 13.12, ["Fly|Ride"] = 84.63, ["Neon"] = 22.44, ["Neon|Ride"] = 231.49, ["Neon|Fly|Ride"] = 231.49, ["Mega"] = 226.34, ["Mega|Fly"] = 386.58, ["Mega|Ride"] = 169.24, ["Mega|Fly|Ride"] = 309.75}},
    ["rbxassetid://6998403532"] = {name = "Sasquatch", prices = {["default"] = 2.1, ["Fly"] = 42.32, ["Ride"] = 13.49, ["Fly|Ride"] = 39.37, ["Neon"] = 8.49, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 110.4, ["Mega|Ride"] = 126.95, ["Mega|Fly|Ride"] = 168}},
    ["rbxassetid://108348392849720"] = {name = "Water Opossum", prices = {["default"] = 2.1, ["Ride"] = 28.55, ["Neon"] = 3.51, ["Neon|Ride"] = 27.71, ["Neon|Fly|Ride"] = 77.56, ["Mega"] = 19.67, ["Mega|Ride"] = 61.36, ["Mega|Fly|Ride"] = 103.67}},
    ["rbxassetid://11758575705"] = {name = "Moon Rabbit", prices = {["default"] = 25.88, ["Fly"] = 155.12, ["Ride"] = 39.38, ["Fly|Ride"] = 309.08, ["Neon"] = 129.94, ["Neon|Ride"] = 210, ["Mega"] = 732.78, ["Mega|Ride"] = 672, ["Mega|Fly|Ride"] = 585.38}},
    ["rbxassetid://15922874831"] = {name = "Roadrunner", prices = {["default"] = 2.63, ["Ride"] = 48.56, ["Fly|Ride"] = 209.99, ["Neon"] = 18.4, ["Neon|Ride"] = 79.34, ["Mega"] = 212.13, ["Mega|Ride"] = 309.03, ["Mega|Fly|Ride"] = 987.84}},
    ["rbxassetid://6060988175"] = {name = "Snowman", prices = {["default"] = 3.81, ["Fly"] = 29.55, ["Ride"] = 32.82, ["Fly|Ride"] = 52.5, ["Neon"] = 36.6, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 65.62, ["Neon|Fly|Ride"] = 103.69, ["Mega"] = 393.75, ["Mega|Ride"] = 240.24, ["Mega|Fly|Ride"] = 417.8}},
    ["rbxassetid://12720029414"] = {name = "Wood Pigeon", prices = {["default"] = 60.35, ["Fly"] = 433.13, ["Ride"] = 84, ["Fly|Ride"] = 353.27, ["Neon"] = 416.63, ["Neon|Ride"] = 429.39, ["Neon|Fly|Ride"] = 423.07, ["Mega|Fly|Ride"] = 1836.19}},
    ["rbxassetid://136340738568203"] = {name = "Mr Whiskerpips", prices = {["default"] = 18.04, ["Fly"] = 91.88, ["Ride"] = 59.59, ["Fly|Ride"] = 125.87, ["Neon"] = 65.62, ["Neon|Ride"] = 103.69, ["Neon|Fly|Ride"] = 171.47, ["Mega"] = 311.01, ["Mega|Ride"] = 289.88, ["Mega|Fly|Ride"] = 301.88}},
    ["rbxassetid://127204329704553"] = {name = "German Shepherd", prices = {["default"] = 78.75, ["Fly"] = 131.25, ["Ride"] = 95.89, ["Fly|Ride"] = 122.07, ["Neon"] = 157.49, ["Neon|Ride"] = 157.4, ["Neon|Fly|Ride"] = 315, ["Mega"] = 702.19, ["Mega|Ride"] = 755.87, ["Mega|Fly|Ride"] = 739.92}},
    ["rbxassetid://99868640713300"] = {name = "Puptune", prices = {["default"] = 18.35, ["Fly"] = 196.88, ["Ride"] = 44.63, ["Fly|Ride"] = 120.65, ["Neon"] = 65.42, ["Neon|Ride"] = 125.87, ["Neon|Fly|Ride"] = 232.32, ["Mega"] = 236.25, ["Mega|Fly"] = 317.3, ["Mega|Ride"] = 328.13, ["Mega|Fly|Ride"] = 334.69}},
    ["rbxassetid://9993276067"] = {name = "2022 Uplift Butterfly", prices = {["default"] = 2.7, ["Fly"] = 28.39, ["Ride"] = 23, ["Fly|Ride"] = 105, ["Neon"] = 20.08, ["Neon|Ride"] = 105.77, ["Neon|Fly|Ride"] = 555.56, ["Mega"] = 328.72, ["Mega|Fly"] = 156.54, ["Mega|Ride"] = 1057.64, ["Mega|Fly|Ride"] = 277.78}},
    ["rbxassetid://136574776317301"] = {name = "Sweetheart Rat", prices = {["default"] = 13.12, ["Fly"] = 77.7, ["Ride"] = 42.71, ["Fly|Ride"] = 70.88, ["Neon"] = 52.49, ["Neon|Ride"] = 109.1, ["Neon|Fly|Ride"] = 525, ["Mega"] = 211.57, ["Mega|Ride"] = 331.54, ["Mega|Fly|Ride"] = 360.93}},
    ["rbxassetid://17649489402"] = {name = "Cow Calf", prices = {["default"] = 10.28, ["Ride"] = 32.85, ["Fly|Ride"] = 78.68, ["Neon"] = 45.94, ["Neon|Ride"] = 57.22, ["Mega"] = 236.25, ["Mega|Fly"] = 705.46, ["Mega|Ride"] = 351.49, ["Mega|Fly|Ride"] = 394.25}},
    ["rbxassetid://77869404304609"] = {name = "Budgie Witch", prices = {["default"] = 2.1, ["Fly"] = 5358.99, ["Ride"] = 15.88, ["Neon"] = 2.1, ["Neon|Ride"] = 32.8, ["Mega"] = 15.74, ["Mega|Fly"] = 141.73, ["Mega|Ride"] = 68.24, ["Mega|Fly|Ride"] = 163.67}},
    ["rbxassetid://111676861947081"] = {name = "The Black Dog", prices = {["default"] = 3.56, ["Ride"] = 28.25, ["Neon"] = 8.59, ["Neon|Fly"] = 105.77, ["Neon|Ride"] = 81.32, ["Mega"] = 112.32, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 282.39}},
    ["rbxassetid://13104122472"] = {name = "Borhyaena Gigantica", prices = {["default"] = 2.1, ["Ride"] = 63.48, ["Neon"] = 9.19, ["Neon|Ride"] = 70.95, ["Mega"] = 247.69, ["Mega|Ride"] = 190.38}},
    ["rbxassetid://105232492496005"] = {name = "Firefighter Gibbon", prices = {["default"] = 3.67, ["Ride"] = 31.27, ["Neon"] = 17.89, ["Neon|Ride"] = 84.63, ["Neon|Fly|Ride"] = 281.34, ["Mega"] = 123.38, ["Mega|Ride"] = 111.57, ["Mega|Fly|Ride"] = 250.25}},
    ["rbxassetid://3409443514"] = {name = "Elephant", prices = {["default"] = 436.96, ["Ride"] = 452.82, ["Fly|Ride"] = 518.44, ["Neon|Ride"] = 1575, ["Neon|Fly|Ride"] = 1351.88, ["Mega|Fly|Ride"] = 5249.99}},
    ["rbxassetid://10137833682"] = {name = "Brown-Chested Pheasant", prices = {["default"] = 4.47, ["Fly"] = 56.26, ["Ride"] = 24.39, ["Fly|Ride"] = 62.52, ["Neon"] = 32.81, ["Neon|Ride"] = 51.19, ["Mega"] = 167.11, ["Mega|Ride"] = 282.39}},
    ["rbxassetid://12490691849"] = {name = "Gecko", prices = {["default"] = 5.24, ["Fly"] = 31.5, ["Ride"] = 28.49, ["Fly|Ride"] = 84.63, ["Neon"] = 78.75, ["Neon|Fly"] = 315, ["Neon|Ride"] = 416.67, ["Neon|Fly|Ride"] = 84.63, ["Mega"] = 239.04, ["Mega|Ride"] = 261.19, ["Mega|Fly|Ride"] = 341.25}},
    ["rbxassetid://9913459163"] = {name = "Trapdoor Snail", prices = {["default"] = 5.13, ["Fly"] = 91.88, ["Ride"] = 19.05, ["Fly|Ride"] = 317.3, ["Neon"] = 77.56, ["Neon|Ride"] = 155.1, ["Mega|Ride"] = 354.38, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://124413732651376"] = {name = "Gumball Caterpillar", prices = {["default"] = 2.1, ["Fly"] = 101.06, ["Ride"] = 18.38, ["Fly|Ride"] = 141.73, ["Neon"] = 6.39, ["Neon|Fly"] = 42.45, ["Neon|Ride"] = 26.21, ["Neon|Fly|Ride"] = 77.56, ["Mega"] = 42.37, ["Mega|Fly"] = 222.12, ["Mega|Ride"] = 70.88, ["Mega|Fly|Ride"] = 132.41}},
    ["rbxassetid://96107383056013"] = {name = "Gummy Guana", prices = {["default"] = 2.1, ["Ride"] = 14.42, ["Neon"] = 2.1, ["Neon|Ride"] = 20.85, ["Neon|Fly|Ride"] = 115.75, ["Mega"] = 20.15, ["Mega|Ride"] = 47.5, ["Mega|Fly|Ride"] = 185.46}},
    ["rbxassetid://3261465951"] = {name = "Blue Egg", prices = {["default"] = 1115.63}},
    ["rbxassetid://11245006051"] = {name = "Therapy Dog", prices = {["default"] = 6.57, ["Ride"] = 36.75, ["Fly|Ride"] = 323.64, ["Neon"] = 39.29, ["Neon|Fly"] = 141.73, ["Neon|Ride"] = 78.75, ["Mega"] = 525.13, ["Mega|Ride"] = 383.35, ["Mega|Fly|Ride"] = 362.78}},
    ["rbxassetid://76323474173289"] = {name = "Kelp Crewmate", prices = {["default"] = 2.1, ["Neon"] = 6.71, ["Neon|Ride"] = 70.86, ["Neon|Fly|Ride"] = 123.85, ["Mega"] = 32.69, ["Mega|Ride"] = 308.44, ["Mega|Fly|Ride"] = 155.29}},
    ["rbxassetid://14978701264"] = {name = "Scarecrow Horse", prices = {["default"] = 2.1, ["Fly"] = 42.32, ["Ride"] = 15.88, ["Fly|Ride"] = 65.63, ["Neon"] = 8.12, ["Neon|Ride"] = 46.31, ["Neon|Fly|Ride"] = 105, ["Mega"] = 52.5, ["Mega|Ride"] = 139.86, ["Mega|Fly|Ride"] = 247.75}},
    ["rbxassetid://3409443801"] = {name = "Lion", prices = {["default"] = 393.1, ["Ride"] = 412.13, ["Fly|Ride"] = 446.25, ["Neon|Ride"] = 1269.16, ["Neon|Fly|Ride"] = 1050, ["Mega|Fly|Ride"] = 7682.58}},
    ["rbxassetid://13979014954"] = {name = "Fossa", prices = {["default"] = 3.89, ["Fly"] = 196.88, ["Ride"] = 57.12, ["Neon"] = 23.56, ["Neon|Ride"] = 131.25, ["Mega"] = 480.17, ["Mega|Fly|Ride"] = 379.71}},
    ["rbxassetid://137886461285917"] = {name = "Angus Cow", prices = {["default"] = 2.1, ["Ride"] = 20.9, ["Neon"] = 3.87, ["Neon|Fly"] = 28.56, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 69.45, ["Mega"] = 23.16, ["Mega|Fly"] = 67.7, ["Mega|Ride"] = 67.19, ["Mega|Fly|Ride"] = 157.4}},
    ["rbxassetid://128343324254978"] = {name = "Blue Cat", prices = {["default"] = 2.1, ["Ride"] = 846.12, ["Fly|Ride"] = 240.1, ["Neon"] = 2.1, ["Neon|Ride"] = 52.41, ["Mega"] = 19.69, ["Mega|Ride"] = 123.83, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://79274485636628"] = {name = "Indian Flying Fox", prices = {["default"] = 10.77, ["Fly"] = 74.82, ["Ride"] = 35.97, ["Fly|Ride"] = 141.73, ["Neon"] = 37.1, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 309.03, ["Mega"] = 211.54, ["Mega|Ride"] = 312.01, ["Mega|Fly|Ride"] = 305.57}},
    ["rbxassetid://96039704958671"] = {name = "Singularity Pisces", prices = {["default"] = 10.5, ["Neon"] = 157.02, ["Neon|Fly|Ride"] = 787.5, ["Mega"] = 386.58, ["Mega|Ride"] = 564.78, ["Mega|Fly|Ride"] = 1040.17}},
    ["rbxassetid://12489494348"] = {name = "Komodo Dragon", prices = {["default"] = 2.63, ["Ride"] = 28.56, ["Neon"] = 48.93, ["Mega"] = 582.75, ["Mega|Ride"] = 368.02, ["Mega|Fly|Ride"] = 485.63}},
    ["rbxassetid://14360919129"] = {name = "Flaming Zebra", prices = {["default"] = 10.4, ["Ride"] = 49.72, ["Fly|Ride"] = 232.13, ["Neon"] = 46.32, ["Neon|Ride"] = 108.81, ["Neon|Fly|Ride"] = 771.99, ["Mega"] = 564.78, ["Mega|Ride"] = 440.55, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://108242367048842"] = {name = "Honey Badger", prices = {["default"] = 341.25, ["Ride"] = 360.94, ["Fly|Ride"] = 401.68, ["Neon"] = 1312.5, ["Neon|Ride"] = 1195.14, ["Neon|Fly|Ride"] = 1388.86, ["Mega|Fly|Ride"] = 3148.69}},
    ["rbxassetid://11119262646"] = {name = "Evil Chickatrice", prices = {["default"] = 5.17, ["Ride"] = 32.82, ["Fly|Ride"] = 45.94, ["Neon"] = 29.22, ["Neon|Ride"] = 31.5, ["Neon|Fly|Ride"] = 140.62, ["Mega"] = 529.77, ["Mega|Ride"] = 282.39, ["Mega|Fly|Ride"] = 282.39}},
    ["rbxassetid://120631772928905"] = {name = "Subzero Scorpion", prices = {["default"] = 3.94, ["Ride"] = 52.5, ["Fly|Ride"] = 99.44, ["Neon"] = 57.12, ["Mega"] = 1267.05, ["Mega|Fly|Ride"] = 971.25}},
    ["rbxassetid://70394243440806"] = {name = "Ghostly Cat", prices = {["default"] = 6.51, ["Ride"] = 41.92, ["Fly|Ride"] = 157.5, ["Neon"] = 19.85, ["Neon|Ride"] = 54.24, ["Neon|Fly|Ride"] = 86.82, ["Mega"] = 124.69, ["Mega|Ride"] = 177.15, ["Mega|Fly|Ride"] = 223.07}},
    ["rbxassetid://108186720416551"] = {name = "Storm Condor", prices = {["default"] = 2.1, ["Ride"] = 31.5, ["Fly|Ride"] = 99.44, ["Neon"] = 10.39, ["Neon|Fly"] = 139.62, ["Neon|Ride"] = 65.63, ["Mega"] = 30.56, ["Mega|Fly"] = 126.93, ["Mega|Ride"] = 101.07, ["Mega|Fly|Ride"] = 135.53}},
    ["rbxassetid://11181152874"] = {name = "Mule", prices = {["default"] = 32.76, ["Ride"] = 46.32, ["Neon"] = 183.58, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 287.44, ["Mega"] = 808.04, ["Mega|Ride"] = 925.92, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://94781392732758"] = {name = "Onza", prices = {["default"] = 2.1, ["Fly"] = 578.78, ["Ride"] = 21.16, ["Fly|Ride"] = 72.1, ["Neon"] = 7.65, ["Neon|Fly"] = 42.32, ["Neon|Ride"] = 31.26, ["Neon|Fly|Ride"] = 103.67, ["Mega"] = 55.01, ["Mega|Ride"] = 61.37, ["Mega|Fly|Ride"] = 139.62}},
    ["rbxassetid://102763887893057"] = {name = "Cherub Chipmunk", prices = {["default"] = 2.1, ["Ride"] = 21.06, ["Neon"] = 3.27, ["Neon|Fly"] = 190.38, ["Neon|Ride"] = 24.94, ["Neon|Fly|Ride"] = 138.9, ["Mega"] = 31.26, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 146.11}},
    ["rbxassetid://104845330408668"] = {name = "Icy Porcupine", prices = {["default"] = 2.1, ["Fly"] = 90.57, ["Ride"] = 27.62, ["Fly|Ride"] = 262.5, ["Neon"] = 7.88, ["Neon|Ride"] = 123.85, ["Neon|Fly|Ride"] = 295.32, ["Mega"] = 99.44, ["Mega|Ride"] = 173.86, ["Mega|Fly|Ride"] = 192.94}},
    ["rbxassetid://12597275903"] = {name = "White Sand Dollar", prices = {["default"] = 57.68, ["Fly"] = 51.19, ["Ride"] = 77.57, ["Fly|Ride"] = 104.72, ["Neon"] = 282.39, ["Neon|Ride"] = 379.71, ["Neon|Fly|Ride"] = 735.67, ["Mega|Ride"] = 846.12, ["Mega|Fly|Ride"] = 859.69}},
    ["rbxassetid://9901393350"] = {name = "Irish Water Spaniel", prices = {["default"] = 272.9, ["Ride"] = 295.32, ["Fly|Ride"] = 380.76, ["Neon"] = 1110.98, ["Neon|Ride"] = 1081.5, ["Neon|Fly|Ride"] = 1018.5, ["Mega"] = 12691.49, ["Mega|Fly|Ride"] = 5075.55}},
    ["rbxassetid://128640048014369"] = {name = "River Otter", prices = {["default"] = 3.75, ["Neon"] = 14.79, ["Mega"] = 70.79, ["Mega|Ride"] = 150.2, ["Mega|Fly|Ride"] = 444.22}},
    ["rbxassetid://138984599254588"] = {name = "Tree Sasquatch", prices = {["default"] = 3.93, ["Neon"] = 10.19, ["Neon|Fly|Ride"] = 1741.8, ["Mega"] = 91.87, ["Mega|Ride"] = 141.73, ["Mega|Fly|Ride"] = 492.86}},
    ["rbxassetid://15870220155"] = {name = "Vulture", prices = {["default"] = 3.94, ["Fly"] = 155.3, ["Neon"] = 32.81, ["Mega"] = 478.42, ["Mega|Ride"] = 337.84}},
    ["rbxassetid://7734902490"] = {name = "Halloween Black Mummy Cat", prices = {["default"] = 2.1, ["Ride"] = 19.05, ["Neon"] = 3.75, ["Neon|Ride"] = 22.28, ["Neon|Fly|Ride"] = 113.17, ["Mega"] = 41.9, ["Mega|Ride"] = 63.67, ["Mega|Fly|Ride"] = 118.52}},
    ["rbxassetid://116677376014234"] = {name = "Sunflower Friend", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 7.87, ["Mega"] = 32.82, ["Mega|Fly"] = 126.93}},
    ["rbxassetid://13186022212"] = {name = "Grinmoire", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 19.05, ["Fly|Ride"] = 45.61, ["Neon"] = 3.03, ["Neon|Ride"] = 44.01, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 35.97, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 283.18}},
    ["rbxassetid://11119263014"] = {name = "Chickatrice", prices = {["default"] = 2.1, ["Fly"] = 14.44, ["Ride"] = 15.9, ["Fly|Ride"] = 58.57, ["Neon"] = 9.08, ["Neon|Fly"] = 31.26, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 69.45, ["Mega"] = 93.03, ["Mega|Ride"] = 164.07, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://13104110160"] = {name = "Blue Ringed Octopus", prices = {["default"] = 40.21, ["Ride"] = 37.03, ["Fly|Ride"] = 84.27, ["Neon"] = 96.66, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 360.93, ["Mega|Fly"] = 393.75, ["Mega|Ride"] = 341.25, ["Mega|Fly|Ride"] = 444.22}},
    ["rbxassetid://16088265753"] = {name = "Flaming Fox", prices = {["default"] = 53.79, ["Fly"] = 582.75, ["Ride"] = 98.21, ["Fly|Ride"] = 127.32, ["Neon"] = 370.63, ["Neon|Ride"] = 328.12, ["Neon|Fly|Ride"] = 360.94, ["Mega"] = 3086.73, ["Mega|Ride"] = 1542.03, ["Mega|Fly|Ride"] = 1365}},
    ["rbxassetid://84105347355723"] = {name = "Gibbon", prices = {["default"] = 2.1, ["Ride"] = 15.88, ["Fly|Ride"] = 48.67, ["Neon"] = 3.82, ["Neon|Ride"] = 35.97, ["Neon|Fly|Ride"] = 263.69, ["Mega"] = 44.03, ["Mega|Ride"] = 91.35}},
    ["rbxassetid://9543194411"] = {name = "Swordfish", prices = {["default"] = 2.1, ["Fly"] = 21.95, ["Ride"] = 12.37, ["Fly|Ride"] = 39.32, ["Neon"] = 3.15, ["Neon|Ride"] = 15.81, ["Neon|Fly|Ride"] = 39.31, ["Mega"] = 31.49, ["Mega|Fly"] = 157.5, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 124.69}},
    ["rbxassetid://11706157391"] = {name = "Steppe Lion", prices = {["default"] = 2.97, ["Ride"] = 24.92, ["Neon"] = 26.25, ["Neon|Ride"] = 39.36, ["Neon|Fly|Ride"] = 236.25, ["Mega"] = 581.44, ["Mega|Ride"] = 618.06, ["Mega|Fly|Ride"] = 492.19}},
    ["rbxassetid://18119064023"] = {name = "Bald Eagle", prices = {["default"] = 227.07, ["Fly"] = 312.38, ["Ride"] = 281.29, ["Fly|Ride"] = 328.12, ["Neon|Ride"] = 1480.68, ["Mega"] = 5641.38, ["Mega|Fly|Ride"] = 5247.55}},
    ["rbxassetid://6060991172"] = {name = "Lynx", prices = {["default"] = 29.85, ["Fly"] = 209.89, ["Ride"] = 53.26, ["Fly|Ride"] = 120.42, ["Neon"] = 236.25, ["Neon|Ride"] = 262.74, ["Neon|Fly|Ride"] = 328.13, ["Mega|Ride"] = 611.31, ["Mega|Fly|Ride"] = 705.46}},
    ["rbxassetid://10614198346"] = {name = "Pomeranian", prices = {["default"] = 2.1, ["Ride"] = 25.47, ["Fly|Ride"] = 44, ["Neon"] = 6.38, ["Neon|Ride"] = 47.25, ["Neon|Fly|Ride"] = 113.17, ["Mega"] = 78.75, ["Mega|Ride"] = 111.17, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://13663102008"] = {name = "Angler Fish", prices = {["default"] = 2.1, ["Fly"] = 211.72, ["Ride"] = 13.17, ["Fly|Ride"] = 291.1, ["Neon"] = 18.54, ["Neon|Ride"] = 65.63, ["Mega"] = 211.32, ["Mega|Ride"] = 432.88}},
    ["rbxassetid://5067925193"] = {name = "Toy Monkey", prices = {["default"] = 24.92, ["Fly"] = 258.07, ["Ride"] = 26.25, ["Fly|Ride"] = 59.07, ["Neon|Ride"] = 987.84, ["Neon|Fly|Ride"] = 309.03, ["Mega"] = 2538.31, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://15698960105"] = {name = "Kookaburra", prices = {["default"] = 77.44, ["Ride"] = 111.57, ["Fly|Ride"] = 131.25, ["Neon"] = 527.78, ["Neon|Ride"] = 463.25, ["Neon|Fly|Ride"] = 433.13, ["Mega"] = 1388.86, ["Mega|Fly|Ride"] = 1543.96}},
    ["rbxassetid://14266900917"] = {name = "Ring-tailed Lemur", prices = {["default"] = 252.96, ["Fly"] = 203.44, ["Ride"] = 231.52, ["Fly|Ride"] = 287.44, ["Neon"] = 1041.55, ["Neon|Ride"] = 949.76, ["Neon|Fly|Ride"] = 753.38, ["Mega|Ride"] = 3284.99, ["Mega|Fly|Ride"] = 3018.94}},
    ["rbxassetid://10467419131"] = {name = "Leopard Cat", prices = {["default"] = 12.84, ["Ride"] = 45.94, ["Fly|Ride"] = 52.5, ["Neon"] = 78.66, ["Neon|Ride"] = 133.74, ["Neon|Fly|Ride"] = 771.99, ["Mega"] = 351.75, ["Mega|Ride"] = 361.73, ["Mega|Fly|Ride"] = 420.94}},
    ["rbxassetid://6498256485"] = {name = "Crab", prices = {["default"] = 2.1, ["Fly"] = 24.92, ["Ride"] = 13.11, ["Fly|Ride"] = 40.24, ["Neon"] = 8.92, ["Neon|Fly"] = 70.88, ["Neon|Ride"] = 19.98, ["Neon|Fly|Ride"] = 76.39, ["Mega"] = 99.73, ["Mega|Ride"] = 101.07, ["Mega|Fly|Ride"] = 145.69}},
    ["rbxassetid://5721843587"] = {name = "Glyptodon", prices = {["default"] = 3.94, ["Fly"] = 33.48, ["Ride"] = 16.94, ["Fly|Ride"] = 63.48, ["Neon"] = 30.18, ["Neon|Ride"] = 27.9, ["Neon|Fly|Ride"] = 77.44, ["Mega"] = 215.71, ["Mega|Ride"] = 183.65, ["Mega|Fly|Ride"] = 301.67}},
    ["rbxassetid://13979141397"] = {name = "Giant Anteater", prices = {["default"] = 273, ["Ride"] = 288.75, ["Fly|Ride"] = 432.93, ["Neon"] = 1599.13, ["Neon|Ride"] = 1551.38, ["Neon|Fly|Ride"] = 1273.13, ["Mega|Fly|Ride"] = 6205.08}},
    ["rbxassetid://109730629255705"] = {name = "Ruddy Duck", prices = {["default"] = 2.1, ["Ride"] = 46.55, ["Neon"] = 3.73, ["Neon|Ride"] = 208.34, ["Neon|Fly|Ride"] = 118125, ["Mega"] = 20.67, ["Mega|Ride"] = 118.12, ["Mega|Fly|Ride"] = 248.56}},
    ["rbxassetid://6498259006"] = {name = "Clownfish", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 14.44, ["Fly|Ride"] = 78.75, ["Neon"] = 25.51, ["Neon|Ride"] = 35.53, ["Neon|Fly|Ride"] = 78.68, ["Mega"] = 249.38, ["Mega|Ride"] = 139.32, ["Mega|Fly|Ride"] = 231.42}},
    ["rbxassetid://11758569695"] = {name = "Amami Rabbit", prices = {["default"] = 20.69, ["Ride"] = 142.01, ["Neon"] = 98.18, ["Neon|Ride"] = 253.84, ["Neon|Fly|Ride"] = 423.88, ["Mega"] = 493.92, ["Mega|Ride"] = 484.6, ["Mega|Fly|Ride"] = 528.83}},
    ["rbxassetid://11505509482"] = {name = "Ice Wolf", prices = {["default"] = 77.42, ["Fly"] = 281.34, ["Ride"] = 74.82, ["Fly|Ride"] = 110.01, ["Neon|Ride"] = 465.36, ["Neon|Fly|Ride"] = 426.57, ["Mega|Fly|Ride"] = 1481.82}},
    ["rbxassetid://9994480266"] = {name = "Royal Palace Spaniel", prices = {["default"] = 18.04, ["Fly"] = 25.45, ["Ride"] = 23.73, ["Fly|Ride"] = 52.89, ["Neon"] = 77.57, ["Neon|Ride"] = 61.43, ["Neon|Fly|Ride"] = 87.94, ["Mega"] = 705.46, ["Mega|Ride"] = 315.19, ["Mega|Fly|Ride"] = 388.5}},
    ["rbxassetid://100897154120273"] = {name = "Clumpty", prices = {["default"] = 2.1, ["Ride"] = 42.37, ["Neon"] = 2.1, ["Neon|Ride"] = 42.32, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 19.69, ["Mega|Ride"] = 49.09, ["Mega|Fly|Ride"] = 423.07}},
    ["rbxassetid://11108831285"] = {name = "Ocelot", prices = {["default"] = 2.1, ["Fly"] = 39.12, ["Ride"] = 13.13, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 31.26, ["Neon|Ride"] = 28.56, ["Neon|Fly|Ride"] = 68.11, ["Mega"] = 15.64, ["Mega|Fly"] = 46.31, ["Mega|Ride"] = 32.28, ["Mega|Fly|Ride"] = 91.5}},
    ["rbxassetid://99323773370664"] = {name = "Dire Wolf", prices = {["default"] = 4.94, ["Fly"] = 70.88, ["Ride"] = 37.41, ["Neon"] = 21.18, ["Neon|Fly"] = 115.89, ["Neon|Ride"] = 50.93, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 107.63, ["Mega|Ride"] = 153.56, ["Mega|Fly|Ride"] = 225.73}},
    ["rbxassetid://17649307413"] = {name = "Mini Pig", prices = {["default"] = 1244.25, ["Ride"] = 1245.46, ["Fly|Ride"] = 1364.99, ["Neon"] = 3959.79, ["Neon|Ride"] = 5499.65, ["Neon|Fly|Ride"] = 3806.25, ["Mega"] = 18191.13, ["Mega|Fly|Ride"] = 13636.88}},
    ["rbxassetid://12720029753"] = {name = "Border Collie", prices = {["default"] = 393.74, ["Ride"] = 446.25, ["Fly|Ride"] = 577.5, ["Neon|Ride"] = 1770.56, ["Neon|Fly|Ride"] = 1874.25, ["Mega"] = 13888.5, ["Mega|Fly|Ride"] = 6177.78}},
    ["rbxassetid://4440866760"] = {name = "Pig", prices = {["default"] = 261.09, ["Fly"] = 432.93, ["Ride"] = 275.01, ["Fly|Ride"] = 399, ["Neon"] = 656.25, ["Neon|Fly"] = 705.46, ["Neon|Ride"] = 682.5, ["Neon|Fly|Ride"] = 704.82, ["Mega|Fly|Ride"] = 2362.5}},
    ["rbxassetid://4506925854"] = {name = "Arctic Fox", prices = {["default"] = 249.03, ["Fly"] = 391.27, ["Ride"] = 300.56, ["Fly|Ride"] = 367.5, ["Neon"] = 721.87, ["Neon|Fly"] = 3086.42, ["Neon|Ride"] = 705.46, ["Neon|Fly|Ride"] = 654.94, ["Mega|Fly|Ride"] = 2690.63}},
    ["rbxassetid://11758575618"] = {name = "Black Moon Bear", prices = {["default"] = 2.1, ["Fly"] = 24.34, ["Ride"] = 12.74, ["Fly|Ride"] = 46.55, ["Neon"] = 6.43, ["Neon|Ride"] = 31.26, ["Neon|Fly|Ride"] = 54.64, ["Mega"] = 65.59, ["Mega|Ride"] = 85.31, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://15547272520"] = {name = "Christmas Pudding Pup", prices = {["default"] = 248.06, ["Fly"] = 309.08, ["Ride"] = 295.65, ["Fly|Ride"] = 341.25, ["Neon"] = 1161.28, ["Neon|Ride"] = 1014.27, ["Neon|Fly|Ride"] = 918.75, ["Mega"] = 3709.1, ["Mega|Ride"] = 3412.5, ["Mega|Fly|Ride"] = 2887.5}},
    ["rbxassetid://78519945248690"] = {name = "Zombie Chick", prices = {["default"] = 2.1, ["Fly"] = 183.75, ["Ride"] = 17.46, ["Fly|Ride"] = 78.75, ["Neon"] = 6.54, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 254.63, ["Mega"] = 70.88, ["Mega|Ride"] = 103.69, ["Mega|Fly|Ride"] = 233.75}},
    ["rbxassetid://10357178561"] = {name = "Ibis", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 12.71, ["Fly|Ride"] = 49.88, ["Neon"] = 4.65, ["Neon|Ride"] = 52.89, ["Neon|Fly|Ride"] = 84.63, ["Mega"] = 124.82, ["Mega|Ride"] = 132.56, ["Mega|Fly|Ride"] = 150.81}},
    ["rbxassetid://96759122303055"] = {name = "Clubtail Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Neon"] = 2.1, ["Neon|Ride"] = 28.88, ["Mega"] = 28.56, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://12778628897"] = {name = "Karate Gorilla", prices = {["default"] = 41.99, ["Ride"] = 70.88, ["Fly|Ride"] = 459.38, ["Neon"] = 273, ["Neon|Ride"] = 420, ["Mega"] = 2115.26, ["Mega|Ride"] = 925.92, ["Mega|Fly|Ride"] = 984.66}},
    ["rbxassetid://13104121371"] = {name = "Poison Dart Frog", prices = {["default"] = 2.1, ["Fly"] = 65.6, ["Ride"] = 14.44, ["Neon"] = 18.38, ["Neon|Fly|Ride"] = 282.39, ["Mega"] = 138.57, ["Mega|Ride"] = 324.71}},
    ["rbxassetid://71881209536633"] = {name = "Humbug", prices = {["default"] = 2.1, ["Fly"] = 15.88, ["Ride"] = 45.94, ["Neon"] = 3.29, ["Neon|Fly"] = 45.5, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 42.32, ["Mega"] = 21.63, ["Mega|Fly"] = 107.63, ["Mega|Ride"] = 66.63, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://11109314958"] = {name = "Ghost Wolf", prices = {["default"] = 2.1, ["Ride"] = 13.13, ["Fly|Ride"] = 36.75, ["Neon"] = 4.67, ["Neon|Fly"] = 86.44, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 61.37, ["Mega"] = 39.29, ["Mega|Fly"] = 178.4, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 108.95}},
    ["rbxassetid://16088267136"] = {name = "Wildfire Hawk", prices = {["default"] = 3.94, ["Fly"] = 57.12, ["Ride"] = 30.49, ["Fly|Ride"] = 55.26, ["Neon"] = 46.05, ["Neon|Ride"] = 54.41, ["Neon|Fly|Ride"] = 251.79, ["Mega"] = 237.57, ["Mega|Fly|Ride"] = 423.07}},
    ["rbxassetid://16898328648"] = {name = "Preppy Capuchin Monkey", prices = {["default"] = 9.08, ["Ride"] = 23.89, ["Neon"] = 131.25, ["Neon|Ride"] = 141.73, ["Mega"] = 288.75, ["Mega|Ride"] = 338.46, ["Mega|Fly|Ride"] = 423.07}},
    ["rbxassetid://15921713413"] = {name = "Thorny Devil", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 24.87, ["Fly|Ride"] = 84.63, ["Neon"] = 27.56, ["Neon|Ride"] = 77.6, ["Neon|Fly|Ride"] = 694.44, ["Mega"] = 309.75, ["Mega|Ride"] = 141.73, ["Mega|Fly|Ride"] = 210.48}},
    ["rbxassetid://16441364976"] = {name = "Gold Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 26.23, ["Ride"] = 17.33, ["Fly|Ride"] = 84, ["Neon"] = 4.25, ["Neon|Ride"] = 23.28, ["Neon|Fly|Ride"] = 169.24, ["Mega"] = 44.63, ["Mega|Ride"] = 124.95, ["Mega|Fly|Ride"] = 317.3}},
    ["rbxassetid://8077189117"] = {name = "Puffin", prices = {["default"] = 166.69, ["Fly"] = 201.46, ["Ride"] = 168, ["Fly|Ride"] = 252, ["Neon"] = 1221.56, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 814.38, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 5641.38, ["Mega|Fly|Ride"] = 3223.65}},
    ["rbxassetid://8663441120"] = {name = "Lunar Tiger", prices = {["default"] = 2.1, ["Fly"] = 18.32, ["Ride"] = 13.13, ["Fly|Ride"] = 31.27, ["Neon"] = 3, ["Neon|Fly"] = 78.47, ["Neon|Ride"] = 13.1, ["Neon|Fly|Ride"] = 44.63, ["Mega"] = 35.97, ["Mega|Ride"] = 47.25, ["Mega|Fly|Ride"] = 83.56}},
    ["rbxassetid://17174216294"] = {name = "Skunk", prices = {["default"] = 6.45, ["Ride"] = 39.35, ["Fly|Ride"] = 94.5, ["Neon"] = 76.37, ["Neon|Ride"] = 145.77, ["Neon|Fly|Ride"] = 295.15, ["Mega"] = 272.88, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 462.96}},
    ["rbxassetid://13981141292"] = {name = "Kiwi", prices = {["default"] = 23.63, ["Ride"] = 69.28, ["Fly|Ride"] = 170.63, ["Neon"] = 144.38, ["Neon|Ride"] = 197.78, ["Neon|Fly|Ride"] = 427.29, ["Mega"] = 721.88, ["Mega|Ride"] = 812.44, ["Mega|Fly|Ride"] = 812.27}},
    ["rbxassetid://3409443617"] = {name = "Meerkat", prices = {["default"] = 161.12, ["Fly"] = 205.23, ["Ride"] = 212.02, ["Fly|Ride"] = 210, ["Neon"] = 716.63, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 846.12, ["Mega|Ride"] = 2916.95, ["Mega|Fly|Ride"] = 2960.3}},
    ["rbxassetid://99042906016947"] = {name = "Seafoam Butterfly", prices = {["default"] = 13.68, ["Neon"] = 111.57, ["Mega"] = 326.17, ["Mega|Ride"] = 338.46, ["Mega|Fly|Ride"] = 705.46}},
    ["rbxassetid://15504847683"] = {name = "Gingerbread Hare", prices = {["default"] = 17.07, ["Ride"] = 52.5, ["Fly|Ride"] = 169.24, ["Neon"] = 169.24, ["Neon|Ride"] = 338.46, ["Neon|Fly|Ride"] = 846.12, ["Mega"] = 463.29, ["Mega|Ride"] = 892.35, ["Mega|Fly|Ride"] = 845.06}},
    ["rbxassetid://15302316802"] = {name = "Peppermint Penguin", prices = {["default"] = 861, ["Fly"] = 1246.96, ["Ride"] = 872.82, ["Fly|Ride"] = 1085.44, ["Neon|Ride"] = 6345.75, ["Neon|Fly|Ride"] = 3804.94, ["Mega|Fly|Ride"] = 18506.25}},
    ["rbxassetid://10318106124"] = {name = "Scarlet Butterfly", prices = {["default"] = 6.15, ["Fly"] = 35.89, ["Ride"] = 20.98, ["Fly|Ride"] = 62.35, ["Neon"] = 28.03, ["Neon|Fly"] = 111.57, ["Neon|Ride"] = 77.38, ["Neon|Fly|Ride"] = 200.82, ["Mega"] = 211.54, ["Mega|Fly"] = 564.78, ["Mega|Ride"] = 175.58, ["Mega|Fly|Ride"] = 532.35}},
    ["rbxassetid://14145989411"] = {name = "Toy Poodle", prices = {["default"] = 3.92, ["Fly"] = 13962.32, ["Ride"] = 35.55, ["Neon"] = 13.13, ["Neon|Ride"] = 88.82, ["Neon|Fly|Ride"] = 144.74, ["Mega"] = 210.48, ["Mega|Ride"] = 314.82, ["Mega|Fly|Ride"] = 324.71}},
    ["rbxassetid://82833859118891"] = {name = "Snowy Mammoth", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Fly|Ride"] = 942.38, ["Neon"] = 10.59, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 309.03, ["Mega"] = 91.88, ["Mega|Ride"] = 125.16, ["Mega|Fly|Ride"] = 367}},
    ["rbxassetid://12917346501"] = {name = "Happy Duckling", prices = {["default"] = 14.89, ["Fly"] = 65.63, ["Ride"] = 33.87, ["Fly|Ride"] = 163.95, ["Neon"] = 52.5, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 186.94, ["Mega"] = 341.16, ["Mega|Ride"] = 288.74, ["Mega|Fly|Ride"] = 413.44}},
    ["rbxassetid://7064993901"] = {name = "2021 Uplift Butterfly", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 19.05, ["Fly|Ride"] = 38.99, ["Neon"] = 11.58, ["Neon|Fly"] = 70.88, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 77.44, ["Mega"] = 108.95, ["Mega|Ride"] = 141.73, ["Mega|Fly|Ride"] = 155.1}},
    ["rbxassetid://10926054144"] = {name = "Slug", prices = {["default"] = 2.1, ["Ride"] = 15.74, ["Neon"] = 6.57, ["Neon|Fly"] = 13125, ["Neon|Ride"] = 25.47, ["Neon|Fly|Ride"] = 77.56, ["Mega"] = 77.65, ["Mega|Ride"] = 99.44, ["Mega|Fly|Ride"] = 111.6}},
    ["rbxassetid://11571113906"] = {name = "Glacier Moth", prices = {["default"] = 102.37, ["Ride"] = 211.54, ["Fly|Ride"] = 262.31, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 776.31, ["Mega|Fly|Ride"] = 3100.97}},
    ["rbxassetid://73641371341710"] = {name = "Ice Cube", prices = {["default"] = 2.63, ["Ride"] = 26.24, ["Neon"] = 8.48, ["Neon|Fly"] = 77.56, ["Neon|Ride"] = 27.2, ["Neon|Fly|Ride"] = 141.73, ["Mega"] = 65.58, ["Mega|Ride"] = 113.16, ["Mega|Fly|Ride"] = 177.19}},
    ["rbxassetid://13077767764"] = {name = "Eel", prices = {["default"] = 3.49, ["Fly"] = 408.19, ["Neon"] = 76.13, ["Neon|Ride"] = 313.38, ["Neon|Fly|Ride"] = 108.81, ["Mega"] = 183.75, ["Mega|Ride"] = 196.77, ["Mega|Fly|Ride"] = 330.75}},
    ["rbxassetid://134995672989153"] = {name = "Hammerhead Shark", prices = {["default"] = 2.1, ["Fly"] = 63.36, ["Ride"] = 23.62, ["Neon"] = 19.05, ["Neon|Ride"] = 48.67, ["Neon|Fly|Ride"] = 203.03, ["Mega"] = 72.19, ["Mega|Ride"] = 98.41, ["Mega|Fly|Ride"] = 325.19}},
    ["rbxassetid://15555939727"] = {name = "Snow Monkey", prices = {["default"] = 104.99, ["Fly"] = 262.5, ["Ride"] = 131.25, ["Fly|Ride"] = 414.1, ["Neon"] = 523.04, ["Neon|Ride"] = 365.95, ["Neon|Fly|Ride"] = 546, ["Mega"] = 1479.63, ["Mega|Ride"] = 1408.77, ["Mega|Fly|Ride"] = 1537.53}},
    ["rbxassetid://11758575992"] = {name = "Water Rabbit", prices = {["default"] = 28.23, ["Ride"] = 53.26, ["Fly|Ride"] = 530.25, ["Neon"] = 115.23, ["Neon|Fly"] = 155.09, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 367.5, ["Mega"] = 577.95, ["Mega|Ride"] = 446.25, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://90987982535884"] = {name = "Great Pyrenees", prices = {["default"] = 17.35, ["Ride"] = 32.81, ["Neon"] = 102.35, ["Neon|Ride"] = 142.2, ["Neon|Fly|Ride"] = 167.94, ["Mega"] = 421.46, ["Mega|Ride"] = 456.75, ["Mega|Fly|Ride"] = 431.82}},
    ["rbxassetid://84560154336174"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 31.27, ["Neon"] = 2.37, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 13.13, ["Mega"] = 26.08, ["Mega|Ride"] = 74.72}},
    ["rbxassetid://4506847061"] = {name = "Reindeer", prices = {["default"] = 72.17, ["Fly"] = 77.57, ["Ride"] = 88.51, ["Fly|Ride"] = 181.13, ["Neon"] = 314.99, ["Neon|Fly"] = 262.49, ["Neon|Ride"] = 339.96, ["Neon|Fly|Ride"] = 295.32, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://98687388677942"] = {name = "Moonpine", prices = {["default"] = 2.1, ["Ride"] = 19.29, ["Neon"] = 3.61, ["Neon|Fly|Ride"] = 588, ["Mega"] = 52.89}},
    ["rbxassetid://11109032702"] = {name = "Green Amazon", prices = {["default"] = 11.75, ["Fly"] = 140.05, ["Ride"] = 20.98, ["Fly|Ride"] = 73.28, ["Neon"] = 44.84, ["Neon|Ride"] = 42.32, ["Neon|Fly|Ride"] = 247.69, ["Mega"] = 317.68, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://3743730108"] = {name = "Black Panther", prices = {["default"] = 31.32, ["Ride"] = 46.48, ["Fly|Ride"] = 150.83, ["Neon"] = 211.54, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 213.94, ["Mega"] = 840, ["Mega|Ride"] = 1001.58, ["Mega|Fly|Ride"] = 1055.54}},
    ["rbxassetid://3181727398"] = {name = "Chocolate Labrador", prices = {["default"] = 2.1, ["Fly"] = 12.71, ["Ride"] = 13.9, ["Fly|Ride"] = 26.24, ["Neon"] = 2.1, ["Neon|Fly"] = 15.88, ["Neon|Ride"] = 12.74, ["Neon|Fly|Ride"] = 36.72, ["Mega"] = 17.33, ["Mega|Fly"] = 36.04, ["Mega|Ride"] = 30.71, ["Mega|Fly|Ride"] = 57.7}},
    ["rbxassetid://134636987874448"] = {name = "Nebula Snake", prices = {["default"] = 3.54, ["Ride"] = 24.94, ["Fly|Ride"] = 98.65, ["Neon"] = 13.02, ["Neon|Ride"] = 38.1, ["Neon|Fly|Ride"] = 98.34, ["Mega"] = 141.88, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 412.55}},
    ["rbxassetid://13104122150"] = {name = "Hippo", prices = {["default"] = 11.95, ["Ride"] = 36.94, ["Fly|Ride"] = 141.73, ["Neon"] = 85.32, ["Neon|Ride"] = 151.64, ["Neon|Fly|Ride"] = 282.39, ["Mega"] = 535.4, ["Mega|Ride"] = 510.54, ["Mega|Fly|Ride"] = 603.91}},
    ["rbxassetid://103821295208934"] = {name = "Black Rhino", prices = {["default"] = 2.1, ["Ride"] = 15.88, ["Fly|Ride"] = 211.54, ["Neon"] = 2.1, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 141.73, ["Mega"] = 16.96, ["Mega|Ride"] = 38.28, ["Mega|Fly|Ride"] = 378.3}},
    ["rbxassetid://14782580070"] = {name = "Undead Elk", prices = {["default"] = 3.29, ["Fly"] = 210, ["Ride"] = 19.66, ["Fly|Ride"] = 64.32, ["Neon"] = 16.79, ["Neon|Ride"] = 68.25, ["Neon|Fly|Ride"] = 240.51, ["Mega"] = 564.78, ["Mega|Fly"] = 787.5, ["Mega|Ride"] = 282.19, ["Mega|Fly|Ride"] = 422}},
    ["rbxassetid://8566683782"] = {name = "Giant Blue Scarab", prices = {["default"] = 12.84, ["Fly"] = 42.35, ["Ride"] = 15.88, ["Fly|Ride"] = 107.63, ["Neon"] = 72.1, ["Neon|Ride"] = 77.52, ["Neon|Fly|Ride"] = 113.17, ["Mega|Fly|Ride"] = 380.76}},
    ["rbxassetid://14850232913"] = {name = "Cute-A-Cabra", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Fly|Ride"] = 78.28, ["Neon"] = 15.59, ["Neon|Fly"] = 699.57, ["Neon|Ride"] = 39.25, ["Mega"] = 196.88, ["Mega|Ride"] = 216.44, ["Mega|Fly|Ride"] = 170.63}},
    ["rbxassetid://15508248825"] = {name = "Eggnog Dog", prices = {["default"] = 13.12, ["Fly"] = 2115.26, ["Ride"] = 49.72, ["Neon"] = 77.44, ["Neon|Ride"] = 208.69, ["Neon|Fly|Ride"] = 6172.29, ["Mega"] = 393.75, ["Mega|Ride"] = 380.76, ["Mega|Fly|Ride"] = 446.24}},
    ["rbxassetid://17822797244"] = {name = "Orange Betta Fish", prices = {["default"] = 2.1, ["Fly"] = 32.82, ["Ride"] = 18.24, ["Fly|Ride"] = 126.32, ["Neon"] = 5.25, ["Neon|Ride"] = 39.38, ["Mega"] = 157.49, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 170.63, ["Mega|Fly|Ride"] = 288.74}},
    ["rbxassetid://9922274393"] = {name = "Retired Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://103431939950304"] = {name = "Pink Dog", prices = {["default"] = 2.1, ["Ride"] = 39.38, ["Neon"] = 3.12, ["Neon|Ride"] = 21.16, ["Mega"] = 19.11, ["Mega|Ride"] = 172.4, ["Mega|Fly|Ride"] = 282.39}},
    ["rbxassetid://15227882502"] = {name = "Christmas Future Egg", prices = {["default"] = 34.65}},
    ["rbxassetid://12597276740"] = {name = "Red Sand Dollar", prices = {["default"] = 45.91, ["Fly"] = 91.88, ["Ride"] = 68.25, ["Fly|Ride"] = 110.36, ["Neon"] = 216.42, ["Neon|Ride"] = 253.85, ["Neon|Fly|Ride"] = 1057.64, ["Mega|Ride"] = 1128.5, ["Mega|Fly|Ride"] = 531.57}},
    ["rbxassetid://136447612467002"] = {name = "Glyptodon Ducky", prices = {["default"] = 2.1, ["Fly|Ride"] = 140.59, ["Neon"] = 2.1, ["Neon|Ride"] = 28.39, ["Mega"] = 19.69, ["Mega|Ride"] = 100.8, ["Mega|Fly|Ride"] = 167.11}},
    ["rbxassetid://101033810950061"] = {name = "Sea Slug", prices = {["default"] = 498.62, ["Fly"] = 637.81, ["Ride"] = 514.5, ["Fly|Ride"] = 654.94, ["Neon"] = 4230.51, ["Neon|Ride"] = 2326.79, ["Neon|Fly|Ride"] = 1312.5, ["Mega"] = 16921.97, ["Mega|Fly|Ride"] = 5633.98}},
    ["rbxassetid://14353536658"] = {name = "Birthday Butterfly 2023", prices = {["default"] = 65.63, ["Fly"] = 26.24, ["Ride"] = 38.96, ["Fly|Ride"] = 78.28, ["Neon"] = 24.5, ["Neon|Ride"] = 98.22, ["Neon|Fly|Ride"] = 231.49, ["Mega|Fly|Ride"] = 507.35}},
    ["rbxassetid://9938967851"] = {name = "Tan Chow-Chow", prices = {["default"] = 2.1, ["Fly"] = 91.88, ["Ride"] = 15.23, ["Fly|Ride"] = 46.32, ["Neon"] = 15.74, ["Neon|Ride"] = 21.21, ["Neon|Fly|Ride"] = 57.75, ["Mega"] = 280.01, ["Mega|Ride"] = 153.46, ["Mega|Fly|Ride"] = 229.69}},
    ["rbxassetid://14448124117"] = {name = "Chipmunk", prices = {["default"] = 16.53, ["Ride"] = 59.07, ["Fly|Ride"] = 106.32, ["Neon"] = 78.28, ["Neon|Ride"] = 92.04, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 790.07, ["Mega|Ride"] = 446.25, ["Mega|Fly|Ride"] = 549.97}},
    ["rbxassetid://13104108894"] = {name = "Lammergeier", prices = {["default"] = 3.94, ["Fly"] = 45.94, ["Ride"] = 31.49, ["Fly|Ride"] = 108.82, ["Neon"] = 35.44, ["Neon|Ride"] = 77.56, ["Mega"] = 229.69, ["Mega|Ride"] = 143.84, ["Mega|Fly|Ride"] = 708.75}},
    ["rbxassetid://14446659851"] = {name = "Raccoon", prices = {["default"] = 10.33, ["Ride"] = 56.44, ["Fly|Ride"] = 157.5, ["Neon"] = 65.58, ["Neon|Ride"] = 177.69, ["Neon|Fly|Ride"] = 350.44, ["Mega"] = 505.56, ["Mega|Ride"] = 255.94, ["Mega|Fly|Ride"] = 490.23}},
    ["rbxassetid://84477079324217"] = {name = "Peachick", prices = {["default"] = 4.46, ["Fly"] = 105, ["Ride"] = 24.24, ["Neon"] = 26.14, ["Neon|Ride"] = 56.81, ["Neon|Fly|Ride"] = 185.19, ["Mega"] = 157.5, ["Mega|Fly"] = 488.63, ["Mega|Ride"] = 273.94, ["Mega|Fly|Ride"] = 363.86}},
    ["rbxassetid://9718162456"] = {name = "Donkey", prices = {["default"] = 2.1, ["Fly"] = 28.56, ["Ride"] = 15.88, ["Fly|Ride"] = 19.69, ["Neon"] = 2.1, ["Neon|Fly"] = 41.99, ["Neon|Ride"] = 19.02, ["Neon|Fly|Ride"] = 59.76, ["Mega"] = 13.12, ["Mega|Fly"] = 62.66, ["Mega|Ride"] = 30.19, ["Mega|Fly|Ride"] = 126.93}},
    ["rbxassetid://93800993117604"] = {name = "Love Bird", prices = {["default"] = 11.8, ["Ride"] = 31.39, ["Fly|Ride"] = 157.94, ["Neon"] = 42, ["Neon|Fly"] = 386.54, ["Neon|Ride"] = 84.63, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 132.56, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 366.19}},
    ["rbxassetid://13665143675"] = {name = "Lion Cub", prices = {["default"] = 241.49, ["Ride"] = 276.94, ["Fly|Ride"] = 308.44, ["Neon"] = 1269.16, ["Neon|Ride"] = 989.63, ["Neon|Fly|Ride"] = 1081, ["Mega|Fly|Ride"] = 3675}},
    ["rbxassetid://13883284001"] = {name = "Ice Cream Hermit Crab", prices = {["default"] = 63.48, ["Ride"] = 108.82, ["Fly|Ride"] = 7755.57, ["Neon"] = 391.17, ["Neon|Ride"] = 423.94, ["Neon|Fly|Ride"] = 506.62, ["Mega"] = 4230.51, ["Mega|Ride"] = 1374.93, ["Mega|Fly|Ride"] = 1412.09}},
    ["rbxassetid://8938701212"] = {name = "Woodpecker", prices = {["default"] = 2.1, ["Fly"] = 28.55, ["Ride"] = 17.03, ["Fly|Ride"] = 35.23, ["Neon"] = 5.24, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 17.37, ["Neon|Fly|Ride"] = 48.7, ["Mega|Fly"] = 210.48, ["Mega|Ride"] = 92.14, ["Mega|Fly|Ride"] = 157.02}},
    ["rbxassetid://4800190034"] = {name = "Toucan", prices = {["default"] = 2.1, ["Fly"] = 18.38, ["Ride"] = 11.71, ["Fly|Ride"] = 31.5, ["Neon"] = 5.25, ["Neon|Fly"] = 25.56, ["Neon|Ride"] = 16.94, ["Neon|Fly|Ride"] = 39.2, ["Mega"] = 123.16, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 93.19, ["Mega|Fly|Ride"] = 152.24}},
    ["rbxassetid://15886122789"] = {name = "Deathstalker Scorpion", prices = {["default"] = 2.1, ["Ride"] = 18.79, ["Fly|Ride"] = 98.44, ["Neon"] = 15.88, ["Neon|Fly|Ride"] = 211.54, ["Mega"] = 131.25}},
    ["rbxassetid://12139402705"] = {name = "Sheeeeep", prices = {["default"] = 224.8, ["Fly"] = 463.02, ["Ride"] = 248.07, ["Fly|Ride"] = 307.79, ["Neon"] = 1509.24, ["Neon|Ride"] = 1076.25, ["Neon|Fly|Ride"] = 1050, ["Mega|Fly|Ride"] = 4108.55}},
    ["rbxassetid://7126720389"] = {name = "Hydra", prices = {["default"] = 2.1, ["Fly"] = 16.67, ["Ride"] = 15.74, ["Fly|Ride"] = 31.75, ["Neon"] = 15.63, ["Neon|Fly"] = 155.09, ["Neon|Ride"] = 28.86, ["Neon|Fly|Ride"] = 74.05, ["Mega"] = 262.74, ["Mega|Ride"] = 169.24, ["Mega|Fly|Ride"] = 301.88}},
    ["rbxassetid://17662289865"] = {name = "Punk Pony", prices = {["default"] = 3.81, ["Ride"] = 70.88, ["Fly|Ride"] = 211.54, ["Neon"] = 9.19, ["Neon|Ride"] = 423.07, ["Neon|Fly|Ride"] = 226.34, ["Mega"] = 133.11, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 327.48}},
    ["rbxassetid://84009422958505"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Ride"] = 15.88, ["Neon"] = 4.29, ["Neon|Ride"] = 20.99, ["Mega"] = 36.11, ["Mega|Ride"] = 93.18}},
    ["rbxassetid://9473352533"] = {name = "Space Whale", prices = {["default"] = 9.08, ["Fly"] = 54.6, ["Ride"] = 21.16, ["Fly|Ride"] = 52.5, ["Neon"] = 40.69, ["Neon|Ride"] = 74.82, ["Neon|Fly|Ride"] = 208.46, ["Mega"] = 574.97, ["Mega|Ride"] = 406.14, ["Mega|Fly|Ride"] = 590.62}},
    ["rbxassetid://71528203783155"] = {name = "Pupcake", prices = {["default"] = 39.37, ["Fly"] = 78.75, ["Ride"] = 61.77, ["Fly|Ride"] = 157.5, ["Neon"] = 83.91, ["Neon|Ride"] = 144.08, ["Neon|Fly|Ride"] = 236.02, ["Mega"] = 452.22, ["Mega|Fly"] = 2221.03, ["Mega|Ride"] = 327.8, ["Mega|Fly|Ride"] = 392.44}},
    ["rbxassetid://4440867010"] = {name = "Drake", prices = {["default"] = 20.98, ["Fly"] = 35.44, ["Ride"] = 39.53, ["Fly|Ride"] = 64.32, ["Neon"] = 119.06, ["Neon|Ride"] = 138.6, ["Neon|Fly|Ride"] = 216.57, ["Mega|Ride"] = 783.12, ["Mega|Fly|Ride"] = 614.25}},
    ["rbxassetid://9708962205"] = {name = "Parakeet", prices = {["default"] = 2.1, ["Fly"] = 12.71, ["Ride"] = 10.57, ["Fly|Ride"] = 29.98, ["Neon"] = 2.1, ["Neon|Fly"] = 27.01, ["Neon|Ride"] = 18.27, ["Neon|Fly|Ride"] = 48.34, ["Mega"] = 18.69, ["Mega|Ride"] = 30.19, ["Mega|Fly|Ride"] = 46.31}},
    ["rbxassetid://4883302468"] = {name = "Shrew", prices = {["default"] = 183.65, ["Ride"] = 204.75, ["Fly|Ride"] = 281.34, ["Neon"] = 853.13, ["Neon|Ride"] = 912.19, ["Neon|Fly|Ride"] = 987.84, ["Mega|Fly|Ride"] = 2972.82}},
    ["rbxassetid://11507151679"] = {name = "Irish Elk", prices = {["default"] = 13.68, ["Fly"] = 65.63, ["Ride"] = 36.75, ["Fly|Ride"] = 113.17, ["Neon"] = 96.93, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 282.39, ["Mega"] = 296.15, ["Mega|Ride"] = 312.96, ["Mega|Fly|Ride"] = 387.19}},
    ["rbxassetid://17163957321"] = {name = "Blue Jay", prices = {["default"] = 2.1, ["Ride"] = 15.73, ["Fly|Ride"] = 59.07, ["Neon"] = 3.71, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 70.88, ["Mega"] = 57.26, ["Mega|Fly"] = 111.57, ["Mega|Ride"] = 77.56, ["Mega|Fly|Ride"] = 260.61}},
    ["rbxassetid://8705079225"] = {name = "Abyssinian Cat", prices = {["default"] = 2.1, ["Fly"] = 141.73, ["Ride"] = 15.88, ["Fly|Ride"] = 99.75, ["Neon"] = 2.1, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 23.62, ["Neon|Fly|Ride"] = 96.42, ["Mega"] = 18.8, ["Mega|Fly"] = 126.93, ["Mega|Ride"] = 33.92, ["Mega|Fly|Ride"] = 99.8}},
    ["rbxassetid://17059483392"] = {name = "Velociraptor", prices = {["default"] = 2.1, ["Ride"] = 20.2, ["Fly|Ride"] = 141.73, ["Neon"] = 12.75, ["Neon|Ride"] = 46.03, ["Neon|Fly|Ride"] = 141.73, ["Mega"] = 110.25, ["Mega|Fly|Ride"] = 447.92}},
    ["rbxassetid://16548686870"] = {name = "Hamster", prices = {["default"] = 9.71, ["Fly"] = 30.12, ["Ride"] = 22.31, ["Fly|Ride"] = 53.26, ["Neon"] = 41.78, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 110.1, ["Mega"] = 262.74, ["Mega|Ride"] = 253.84, ["Mega|Fly|Ride"] = 309.03}},
    ["rbxassetid://13883285383"] = {name = "Castle Hermit Crab", prices = {["default"] = 6.28, ["Ride"] = 39.38, ["Neon"] = 28.65, ["Neon|Fly|Ride"] = 105, ["Mega"] = 207.18, ["Mega|Ride"] = 197.78, ["Mega|Fly|Ride"] = 309.03}},
    ["rbxassetid://82240382561696"] = {name = "Cocoadile", prices = {["default"] = 2.1, ["Ride"] = 19.05, ["Neon"] = 3.83, ["Neon|Fly"] = 70.88, ["Neon|Ride"] = 20.98, ["Mega"] = 23.16, ["Mega|Ride"] = 63.08, ["Mega|Fly|Ride"] = 154.34}},
    ["rbxassetid://74702714943302"] = {name = "Grave Owl", prices = {["default"] = 8.92, ["Ride"] = 24.82, ["Fly|Ride"] = 95.2, ["Neon"] = 17.37, ["Neon|Fly"] = 102.38, ["Neon|Ride"] = 38.74, ["Neon|Fly|Ride"] = 117.39, ["Mega"] = 141.73, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 203.9}},
    ["rbxassetid://97556530589327"] = {name = "Bison", prices = {["default"] = 2.1, ["Ride"] = 31.27, ["Neon"] = 3.89, ["Neon|Ride"] = 70.46, ["Mega"] = 19.04, ["Mega|Ride"] = 56.67, ["Mega|Fly|Ride"] = 155.1}},
    ["rbxassetid://11694855214"] = {name = "Shetland Pony Dark Brown", prices = {["default"] = 2.1, ["Fly"] = 40.05, ["Ride"] = 15, ["Fly|Ride"] = 68.45, ["Neon"] = 6.38, ["Neon|Ride"] = 21.19, ["Neon|Fly|Ride"] = 53.44, ["Mega"] = 56.43, ["Mega|Ride"] = 74.82, ["Mega|Fly|Ride"] = 195.57}},
    ["rbxassetid://14398823196"] = {name = "Alpaca", prices = {["default"] = 1050, ["Ride"] = 1181.25, ["Fly|Ride"] = 1405.42, ["Neon"] = 4865.07, ["Neon|Fly|Ride"] = 3937.5, ["Mega|Fly|Ride"] = 14243.82}},
    ["rbxassetid://5721843716"] = {name = "Pterodactyl", prices = {["default"] = 2.1, ["Fly"] = 14.01, ["Ride"] = 12.9, ["Fly|Ride"] = 19.69, ["Neon"] = 12.22, ["Neon|Ride"] = 28.38, ["Neon|Fly|Ride"] = 70.96, ["Mega|Ride"] = 211.54, ["Mega|Fly|Ride"] = 124.82}},
    ["rbxassetid://82057257613990"] = {name = "Unicorn Ducky", prices = {["default"] = 2.1, ["Ride"] = 81.29, ["Neon"] = 5.02, ["Neon|Ride"] = 85.65, ["Mega"] = 31.5, ["Mega|Ride"] = 103.61, ["Mega|Fly|Ride"] = 252.81}},
    ["rbxassetid://4708551366"] = {name = "Frog", prices = {["default"] = 8.54, ["Ride"] = 15.57, ["Fly|Ride"] = 32.81, ["Neon"] = 35.79, ["Neon|Fly"] = 33.86, ["Neon|Ride"] = 39.22, ["Neon|Fly|Ride"] = 91.76, ["Mega"] = 379.71, ["Mega|Ride"] = 209.43, ["Mega|Fly|Ride"] = 280.09}},
    ["rbxassetid://4800189682"] = {name = "Starfish", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 12.75, ["Fly|Ride"] = 26.25, ["Neon"] = 7.88, ["Neon|Fly"] = 41.22, ["Neon|Ride"] = 18.27, ["Neon|Fly|Ride"] = 56.35, ["Mega"] = 62.89, ["Mega|Ride"] = 99.65, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://16736753854"] = {name = "Candy Cane Snail", prices = {["default"] = 39.29, ["Ride"] = 92.61, ["Fly|Ride"] = 370.42, ["Neon"] = 131.25, ["Neon|Ride"] = 341.25, ["Mega"] = 769.13, ["Mega|Ride"] = 885.94, ["Mega|Fly|Ride"] = 987.84}},
    ["rbxassetid://10393730410"] = {name = "Orca", prices = {["default"] = 2.1, ["Fly"] = 28.55, ["Ride"] = 14.43, ["Fly|Ride"] = 62.35, ["Neon"] = 6.56, ["Neon|Ride"] = 26.61, ["Mega"] = 55.9, ["Mega|Ride"] = 79.59, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://111642509798043"] = {name = "Toxic Kaijunior", prices = {["default"] = 3.28, ["Fly"] = 73.41, ["Ride"] = 16.49, ["Fly|Ride"] = 90.99, ["Neon"] = 10.64, ["Neon|Fly"] = 46.31, ["Neon|Ride"] = 35.97, ["Neon|Fly|Ride"] = 134.33, ["Mega"] = 141.94, ["Mega|Ride"] = 156.72, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://14146181621"] = {name = "Tawny Frogmouth", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 141.73, ["Fly|Ride"] = 65.79, ["Neon"] = 9.18, ["Neon|Fly"] = 62.51, ["Mega"] = 113.29}},
    ["rbxassetid://9474010501"] = {name = "Ribbon Seal", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 11.65, ["Neon"] = 3.87, ["Neon|Ride"] = 19.57, ["Neon|Fly|Ride"] = 90.46, ["Mega"] = 29.3, ["Mega|Fly"] = 108.94, ["Mega|Ride"] = 65.59, ["Mega|Fly|Ride"] = 168}},
    ["rbxassetid://6776872152"] = {name = "Red Squirrel", prices = {["default"] = 9.18, ["Fly"] = 20.89, ["Ride"] = 17.04, ["Fly|Ride"] = 32.82, ["Neon|Ride"] = 120.39, ["Neon|Fly|Ride"] = 141.72, ["Mega|Ride"] = 523.53, ["Mega|Fly|Ride"] = 394}},
    ["rbxassetid://84140820920420"] = {name = "Siamese Cat", prices = {["default"] = 761.25, ["Ride"] = 735, ["Fly|Ride"] = 854.44, ["Neon"] = 1904.44, ["Neon|Ride"] = 1821.75, ["Neon|Fly|Ride"] = 1701.93, ["Mega"] = 7756.62, ["Mega|Ride"] = 5908.96, ["Mega|Fly|Ride"] = 4725}},
    ["rbxassetid://3181727773"] = {name = "Bunny", prices = {["default"] = 2.1, ["Fly"] = 21.16, ["Ride"] = 11.82, ["Fly|Ride"] = 40.94, ["Neon"] = 3.91, ["Neon|Fly"] = 28.23, ["Neon|Ride"] = 15.74, ["Neon|Fly|Ride"] = 38.21, ["Mega"] = 30.11, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 98.44}},
    ["rbxassetid://17120012859"] = {name = "Praying Mantis", prices = {["default"] = 2.63, ["Fly"] = 19.69, ["Ride"] = 17.07, ["Fly|Ride"] = 116.82, ["Neon"] = 33.84, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 168.18, ["Mega"] = 144.38, ["Mega|Ride"] = 253.84, ["Mega|Fly|Ride"] = 400}},
    ["rbxassetid://4440866528"] = {name = "Turkey", prices = {["default"] = 52.37, ["Fly"] = 138.92, ["Ride"] = 77.78, ["Fly|Ride"] = 141.73, ["Neon"] = 433.13, ["Neon|Ride"] = 323.78, ["Neon|Fly|Ride"] = 451.26, ["Mega"] = 2932.8, ["Mega|Fly|Ride"] = 1478.57}},
    ["rbxassetid://9287841987"] = {name = "Black Springer Spaniel", prices = {["default"] = 44.63, ["Ride"] = 44.63, ["Fly|Ride"] = 105.89, ["Neon"] = 141.73, ["Neon|Ride"] = 123.85, ["Neon|Fly|Ride"] = 705.46, ["Mega"] = 846.59, ["Mega|Ride"] = 694.44, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://87613898139280"] = {name = "Ranger Beaver", prices = {["default"] = 8.8, ["Ride"] = 26.23, ["Fly|Ride"] = 211.78, ["Neon"] = 72.19, ["Neon|Ride"] = 126.92, ["Neon|Fly|Ride"] = 141.9, ["Mega"] = 315, ["Mega|Ride"] = 367.4, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://88389663444803"] = {name = "Mirai Moth", prices = {["default"] = 24.94, ["Fly"] = 113.17, ["Ride"] = 103.66, ["Neon"] = 65.62, ["Neon|Ride"] = 355.32, ["Neon|Fly|Ride"] = 462.96, ["Mega"] = 307.79, ["Mega|Ride"] = 370.42, ["Mega|Fly|Ride"] = 534.85}},
    ["rbxassetid://128469688002747"] = {name = "Moonlight Moth", prices = {["default"] = 22.3, ["Ride"] = 65.58, ["Neon"] = 177.85, ["Neon|Ride"] = 317.3, ["Neon|Fly|Ride"] = 525, ["Mega"] = 654.05, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 737.56}},
    ["rbxassetid://13936753561"] = {name = "Dylan", prices = {["default"] = 5.25}},
    ["rbxassetid://10606175827"] = {name = "Koi Carp", prices = {["default"] = 5.25, ["Ride"] = 27.57, ["Neon"] = 49.81, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 57.12, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 210, ["Mega|Ride"] = 216.57, ["Mega|Fly|Ride"] = 237.44}},
    ["rbxassetid://84529929751558"] = {name = "Old King Coal", prices = {["default"] = 2.1, ["Ride"] = 96.93, ["Neon"] = 31.32, ["Mega"] = 366.93}},
    ["rbxassetid://11706110842"] = {name = "Snowball Pet", prices = {["default"] = 60.38, ["Fly"] = 105.77, ["Ride"] = 52.43, ["Fly|Ride"] = 111.57, ["Neon"] = 229.69, ["Neon|Ride"] = 164.07, ["Neon|Fly|Ride"] = 196.88, ["Mega|Ride"] = 588, ["Mega|Fly|Ride"] = 603.75}},
    ["rbxassetid://6404812664"] = {name = "Ladybug", prices = {["default"] = 3.86, ["Fly"] = 15.75, ["Ride"] = 15.53, ["Fly|Ride"] = 33.48, ["Neon"] = 19.02, ["Neon|Fly"] = 32.8, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 48.76, ["Mega"] = 268.66, ["Mega|Ride"] = 223.13, ["Mega|Fly|Ride"] = 223.07}},
    ["rbxassetid://95046891836017"] = {name = "Clover Cow", prices = {["default"] = 10.49, ["Ride"] = 21.06, ["Fly|Ride"] = 83.94, ["Neon"] = 18.27, ["Neon|Fly"] = 2314.52, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 99.21, ["Mega"] = 123.85, ["Mega|Fly"] = 301.45, ["Mega|Ride"] = 141.64, ["Mega|Fly|Ride"] = 245.6}},
    ["rbxassetid://123759251940984"] = {name = "Oakee Knight", prices = {["default"] = 2.1, ["Neon"] = 6.36, ["Mega"] = 39.38, ["Mega|Ride"] = 155.1}},
    ["rbxassetid://9287842106"] = {name = "Brown Springer Spaniel", prices = {["default"] = 39.38, ["Fly"] = 69.82, ["Ride"] = 40.68, ["Fly|Ride"] = 86.91, ["Neon"] = 105, ["Neon|Ride"] = 185.19, ["Neon|Fly|Ride"] = 210.48, ["Mega|Ride"] = 658.92, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://83890934284839"] = {name = "Zeopod", prices = {["default"] = 2.1, ["Ride"] = 31.47, ["Neon"] = 5.25, ["Neon|Fly"] = 145.69, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 223.13, ["Mega"] = 96.26}},
    ["rbxassetid://107096792267421"] = {name = "General Sheepdog", prices = {["default"] = 5.59, ["Ride"] = 216.48, ["Neon"] = 52.5, ["Neon|Ride"] = 99.44, ["Neon|Fly|Ride"] = 296.15, ["Mega"] = 304.61, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 901.62}},
    ["rbxassetid://5721844511"] = {name = "Woolly Mammoth", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 13.13, ["Fly|Ride"] = 61.69, ["Neon"] = 9.19, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 77.56, ["Mega|Ride"] = 164.73, ["Mega|Fly|Ride"] = 231.49}},
    ["rbxassetid://8143039445"] = {name = "Summer Walrus", prices = {["default"] = 3.92, ["Fly"] = 52.5, ["Ride"] = 15.88, ["Neon"] = 28.56, ["Neon|Ride"] = 126.93, ["Mega"] = 155.1, ["Mega|Ride"] = 324.71, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://136696735147963"] = {name = "Chilling Spider", prices = {["default"] = 2.63, ["Ride"] = 129.31, ["Neon"] = 20.1, ["Neon|Ride"] = 108.81, ["Neon|Fly|Ride"] = 211.54, ["Mega"] = 196.88, ["Mega|Ride"] = 261.85, ["Mega|Fly|Ride"] = 312.01}},
    ["rbxassetid://133768672320906"] = {name = "Catte", prices = {["default"] = 24.34, ["Ride"] = 46.32, ["Neon"] = 131.25, ["Neon|Ride"] = 367, ["Neon|Fly|Ride"] = 168, ["Mega"] = 1081, ["Mega|Ride"] = 987.84, ["Mega|Fly|Ride"] = 820.32}},
    ["rbxassetid://12139319231"] = {name = "Feesh", prices = {["default"] = 13.13, ["Ride"] = 38.9, ["Neon"] = 110.19, ["Neon|Ride"] = 590.63, ["Mega"] = 301.83, ["Mega|Ride"] = 274.31}},
    ["rbxassetid://13685039170"] = {name = "Lobster", prices = {["default"] = 5.25, ["Ride"] = 105, ["Neon"] = 22.31, ["Neon|Ride"] = 393.75, ["Mega"] = 739.29, ["Mega|Ride"] = 422.01, ["Mega|Fly|Ride"] = 1692.22}},
    ["rbxassetid://87668315398037"] = {name = "Mecha R4BBIT", prices = {["default"] = 11.81, ["Ride"] = 105, ["Fly|Ride"] = 262.5, ["Neon"] = 131.25, ["Neon|Ride"] = 282.19, ["Mega"] = 480.17, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 592.29}},
    ["rbxassetid://120262676323297"] = {name = "Kelp Hunter", prices = {["default"] = 6.56, ["Ride"] = 126.93, ["Neon"] = 55.13, ["Mega"] = 705.46, ["Mega|Fly|Ride"] = 564.78}},
    ["rbxassetid://12403864254"] = {name = "Gorilla", prices = {["default"] = 2.1, ["Fly"] = 23.37, ["Ride"] = 14.43, ["Fly|Ride"] = 59.05, ["Neon"] = 3.93, ["Neon|Fly"] = 52.5, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 59.07, ["Mega"] = 39.42, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 156.54}},
    ["rbxassetid://124908510040897"] = {name = "Mistletroll", prices = {["default"] = 3.91, ["Ride"] = 31.37, ["Neon"] = 15.74, ["Neon|Fly"] = 462.92, ["Neon|Ride"] = 35.43, ["Neon|Fly|Ride"] = 164.06, ["Mega"] = 158.21, ["Mega|Ride"] = 202.56, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://11189235896"] = {name = "Persian Cat", prices = {["default"] = 2.1, ["Fly"] = 27.57, ["Ride"] = 17.05, ["Fly|Ride"] = 44.56, ["Neon"] = 3.62, ["Neon|Fly"] = 32.81, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 43.32, ["Mega"] = 31.49, ["Mega|Ride"] = 59.05, ["Mega|Fly|Ride"] = 141.73}},
    ["rbxassetid://14457148635"] = {name = "Magma Snail", prices = {["default"] = 3.93, ["Fly"] = 59.07, ["Ride"] = 23.07, ["Fly|Ride"] = 118.13, ["Neon"] = 15.74, ["Neon|Ride"] = 120.59, ["Neon|Fly|Ride"] = 262.31, ["Mega"] = 420.94, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 462.96}},
    ["rbxassetid://11694853423"] = {name = "Shetland Pony White", prices = {["default"] = 4.98, ["Ride"] = 26.63, ["Fly|Ride"] = 141.73, ["Neon"] = 330, ["Neon|Ride"] = 134.33, ["Mega"] = 423.07, ["Mega|Fly|Ride"] = 925.92}},
    ["rbxassetid://4621220568"] = {name = "Rat", prices = {["default"] = 2.1, ["Fly"] = 28.01, ["Ride"] = 15.11, ["Fly|Ride"] = 45.93, ["Neon"] = 10.5, ["Neon|Fly"] = 105.69, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 78.73, ["Mega"] = 185.07, ["Mega|Ride"] = 423.07, ["Mega|Fly|Ride"] = 186.38}},
    ["rbxassetid://8938702150"] = {name = "Pine Marten", prices = {["default"] = 2.1, ["Fly"] = 33.71, ["Ride"] = 18.16, ["Fly|Ride"] = 59.47, ["Neon"] = 14.44, ["Neon|Ride"] = 79.34, ["Mega"] = 166.5, ["Mega|Fly|Ride"] = 493.92}},
    ["rbxassetid://120359009390464"] = {name = "Turtle Doves", prices = {["default"] = 3.54, ["Fly"] = 28.6, ["Ride"] = 40.69, ["Neon"] = 13.36, ["Neon|Fly"] = 41.99, ["Neon|Ride"] = 74.05, ["Neon|Fly|Ride"] = 141.72, ["Mega"] = 104.89, ["Mega|Ride"] = 216.56, ["Mega|Fly|Ride"] = 295.32}},
    ["rbxassetid://71032455578324"] = {name = "Chihuahua", prices = {["default"] = 4.25, ["Ride"] = 39.34, ["Fly|Ride"] = 70.88, ["Neon"] = 51.19, ["Neon|Ride"] = 141.73, ["Neon|Fly|Ride"] = 418.69, ["Mega"] = 208.95, ["Mega|Ride"] = 328.13, ["Mega|Fly|Ride"] = 457.89}},
    ["rbxassetid://11505487641"] = {name = "Ram", prices = {["default"] = 52.36, ["Fly"] = 99.44, ["Ride"] = 73.5, ["Fly|Ride"] = 123.38, ["Neon"] = 211.77, ["Neon|Ride"] = 211.54, ["Neon|Fly|Ride"] = 370.37, ["Mega"] = 987.83, ["Mega|Ride"] = 1001.58, ["Mega|Fly|Ride"] = 1046.07}},
    ["rbxassetid://117821626163847"] = {name = "Chanekeh", prices = {["default"] = 2.1, ["Ride"] = 19.92, ["Fly|Ride"] = 65.63, ["Neon"] = 2.1, ["Neon|Ride"] = 28.56, ["Mega"] = 27.41, ["Mega|Fly"] = 84.63, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 113.17}},
    ["rbxassetid://14266737982"] = {name = "Cassowary", prices = {["default"] = 10.61, ["Ride"] = 131.25, ["Neon"] = 84.63, ["Mega"] = 312.38, ["Mega|Ride"] = 462.96, ["Mega|Fly|Ride"] = 846.12}},
    ["rbxassetid://13693650831"] = {name = "Leopard Shark", prices = {["default"] = 44.62, ["Ride"] = 69.83, ["Neon"] = 236.4, ["Neon|Ride"] = 277.78, ["Neon|Fly|Ride"] = 423.07, ["Mega|Ride"] = 1260.96, ["Mega|Fly|Ride"] = 1381.27}},
    ["rbxassetid://100909868233186"] = {name = "Kappakid", prices = {["default"] = 3.93, ["Fly"] = 190.32, ["Ride"] = 31.29, ["Fly|Ride"] = 125.89, ["Neon"] = 17.03, ["Neon|Ride"] = 57.88, ["Neon|Fly|Ride"] = 142.09, ["Mega"] = 157.5, ["Mega|Ride"] = 249.37, ["Mega|Fly|Ride"] = 312.01}},
    ["rbxassetid://127061844219486"] = {name = "Patchy Bear", prices = {["default"] = 2.1, ["Fly"] = 157.5, ["Ride"] = 19.67, ["Fly|Ride"] = 79.19, ["Neon"] = 3.61, ["Neon|Ride"] = 20.11, ["Mega"] = 20.9, ["Mega|Ride"] = 45.36, ["Mega|Fly|Ride"] = 122.07}},
    ["rbxassetid://6998402749"] = {name = "Merhorse", prices = {["default"] = 2.1, ["Fly"] = 17.03, ["Ride"] = 16.69, ["Fly|Ride"] = 36.75, ["Neon"] = 6.55, ["Neon|Fly"] = 77.56, ["Neon|Ride"] = 23.28, ["Neon|Fly|Ride"] = 65.99, ["Mega"] = 126.93, ["Mega|Fly"] = 211.54, ["Mega|Ride"] = 140.44, ["Mega|Fly|Ride"] = 210.36}},
    ["rbxassetid://3181727196"] = {name = "Beaver", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 16.99, ["Neon"] = 2.1, ["Neon|Fly"] = 77.56, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 86.63, ["Mega"] = 18.51, ["Mega|Ride"] = 69.55, ["Mega|Fly|Ride"] = 104.72}},
    ["rbxassetid://10377935981"] = {name = "Badger", prices = {["default"] = 2.1, ["Ride"] = 12.75, ["Fly|Ride"] = 92.04, ["Neon"] = 3.94, ["Neon|Fly"] = 56.9, ["Neon|Ride"] = 24.43, ["Neon|Fly|Ride"] = 104.72, ["Mega"] = 26.25, ["Mega|Fly"] = 168, ["Mega|Ride"] = 49.81, ["Mega|Fly|Ride"] = 154.09}},
    ["rbxassetid://118143096743818"] = {name = "Granny Wolf", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 2.1, ["Neon|Ride"] = 105, ["Mega"] = 19.69, ["Mega|Ride"] = 98.84, ["Mega|Fly|Ride"] = 312.01}},
    ["rbxassetid://18819382634"] = {name = "Singularity Beetle", prices = {["default"] = 4.86, ["Ride"] = 157.5, ["Fly|Ride"] = 359.6, ["Neon"] = 17.26, ["Neon|Fly"] = 141.73, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 634.58, ["Mega"] = 293.98, ["Mega|Ride"] = 209.43, ["Mega|Fly|Ride"] = 958.79}},
    ["rbxassetid://13664716167"] = {name = "Ostrich", prices = {["default"] = 7.65, ["Ride"] = 28.88, ["Fly|Ride"] = 138.21, ["Neon"] = 62.89, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 462.96, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 364.88}},
    ["rbxassetid://3710822879"] = {name = "Penguin", prices = {["default"] = 7.76, ["Fly"] = 18.38, ["Ride"] = 16.47, ["Fly|Ride"] = 43.32, ["Neon"] = 41.74, ["Neon|Fly"] = 105.33, ["Neon|Ride"] = 40.69, ["Neon|Fly|Ride"] = 65.63, ["Mega|Ride"] = 369.12, ["Mega|Fly|Ride"] = 287.44}},
    ["rbxassetid://12778628745"] = {name = "Chef Gorilla", prices = {["default"] = 73.47, ["Ride"] = 98.9, ["Fly|Ride"] = 196.87, ["Neon"] = 211.54, ["Neon|Ride"] = 528.83, ["Mega"] = 3086.73, ["Mega|Ride"] = 1493.38, ["Mega|Fly|Ride"] = 1463.77}},
    ["rbxassetid://138841259551372"] = {name = "Vermilion Butterfly", prices = {["default"] = 11.53, ["Ride"] = 41.97, ["Fly|Ride"] = 99.44, ["Neon"] = 65.58, ["Neon|Fly"] = 126.93, ["Mega"] = 604.41, ["Mega|Fly"] = 649.39, ["Mega|Ride"] = 575.54}},
    ["rbxassetid://3181727125"] = {name = "Snow Puma", prices = {["default"] = 2.1, ["Fly"] = 18.25, ["Ride"] = 13.09, ["Fly|Ride"] = 46.55, ["Neon"] = 2.63, ["Neon|Fly"] = 42.5, ["Neon|Ride"] = 28.56, ["Neon|Fly|Ride"] = 45.68, ["Mega"] = 23.16, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://3181728160"] = {name = "Shiba Inu", prices = {["default"] = 2.1, ["Fly"] = 11.71, ["Ride"] = 14.33, ["Fly|Ride"] = 24.78, ["Neon"] = 3.78, ["Neon|Fly"] = 13.13, ["Neon|Ride"] = 15.79, ["Neon|Fly|Ride"] = 39.19, ["Mega"] = 39.32, ["Mega|Ride"] = 54.51, ["Mega|Fly|Ride"] = 59.07}},
    ["rbxassetid://3261465893"] = {name = "Blue Dog", prices = {["default"] = 366.19, ["Ride"] = 477.44, ["Fly|Ride"] = 458.07, ["Neon|Ride"] = 1833.93, ["Neon|Fly|Ride"] = 1720.77, ["Mega|Fly|Ride"] = 7135.79}},
    ["rbxassetid://15504846154"] = {name = "Eggnog Hare", prices = {["default"] = 6.26, ["Ride"] = 137.82, ["Fly|Ride"] = 74.05, ["Neon"] = 49.88, ["Neon|Ride"] = 210, ["Mega"] = 501.67, ["Mega|Ride"] = 324.4, ["Mega|Fly|Ride"] = 951.88}},
    ["rbxassetid://4708551244"] = {name = "Dingo", prices = {["default"] = 2.1, ["Fly"] = 28.44, ["Ride"] = 15.74, ["Fly|Ride"] = 47.35, ["Neon"] = 2.1, ["Neon|Ride"] = 15.94, ["Neon|Fly|Ride"] = 38.8, ["Mega"] = 26.87, ["Mega|Ride"] = 52.79, ["Mega|Fly|Ride"] = 59.07}},
    ["rbxassetid://140434791311540"] = {name = "French Bulldog", prices = {["default"] = 70.88, ["Ride"] = 117.42, ["Fly|Ride"] = 205.25, ["Neon"] = 240.38, ["Neon|Ride"] = 260.23, ["Neon|Fly|Ride"] = 242.82, ["Mega"] = 869.21, ["Mega|Ride"] = 654.94, ["Mega|Fly|Ride"] = 707.58}},
    ["rbxassetid://5067924710"] = {name = "Monkey", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 12.5, ["Fly|Ride"] = 44.63, ["Neon"] = 9.08, ["Neon|Fly"] = 69.57, ["Neon|Ride"] = 19.43, ["Neon|Fly|Ride"] = 71.91, ["Mega"] = 66.65, ["Mega|Fly"] = 141.89, ["Mega|Ride"] = 89.44, ["Mega|Fly|Ride"] = 156.18}},
    ["rbxassetid://73677246948616"] = {name = "Black Tiger", prices = {["default"] = 2.1, ["Fly"] = 42.32, ["Ride"] = 35.35, ["Fly|Ride"] = 155.12, ["Neon"] = 2.1, ["Neon|Ride"] = 17, ["Neon|Fly|Ride"] = 55.01, ["Mega"] = 16.96, ["Mega|Fly"] = 52.89, ["Mega|Ride"] = 46.31, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://17662893972"] = {name = "Pretty Pony", prices = {["default"] = 39.38, ["Fly"] = 144.38, ["Ride"] = 76.11, ["Neon"] = 111.41, ["Neon|Fly"] = 455.85, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 632.47, ["Mega|Ride"] = 630.36, ["Mega|Fly|Ride"] = 733.19}},
    ["rbxassetid://16722908853"] = {name = "Dotted Eggy", prices = {["default"] = 2.1, ["Ride"] = 42.32, ["Neon"] = 6.02, ["Neon|Ride"] = 231.49, ["Mega"] = 60.33, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://3409443896"] = {name = "Wild Boar", prices = {["default"] = 39.38, ["Fly"] = 105.77, ["Ride"] = 45.94, ["Fly|Ride"] = 208.57, ["Neon"] = 186.99, ["Neon|Ride"] = 268.66, ["Neon|Fly|Ride"] = 282.39, ["Mega|Ride"] = 1690.1, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://12432807176"] = {name = "Possum", prices = {["default"] = 2.1, ["Ride"] = 78.66, ["Neon"] = 36.75, ["Neon|Ride"] = 46.56, ["Mega"] = 196.76, ["Mega|Ride"] = 380.63, ["Mega|Fly|Ride"] = 394.42}},
    ["rbxassetid://94550121082603"] = {name = "Lionfish", prices = {["default"] = 2.63, ["Fly"] = 38.07, ["Ride"] = 19.05, ["Fly|Ride"] = 65.63, ["Neon"] = 6.55, ["Neon|Ride"] = 39.37, ["Neon|Fly|Ride"] = 406.88, ["Mega"] = 118.12, ["Mega|Ride"] = 569.63, ["Mega|Fly|Ride"] = 519.75}},
    ["rbxassetid://15096097714"] = {name = "Evil Rock", prices = {["default"] = 18.19, ["Ride"] = 141.99, ["Fly|Ride"] = 52.5, ["Neon"] = 399.26, ["Mega"] = 2113.15, ["Mega|Ride"] = 2607.94, ["Mega|Fly|Ride"] = 1269.16}},
    ["rbxassetid://117664495619345"] = {name = "Fire Foal", prices = {["default"] = 2.1, ["Fly"] = 104.25, ["Ride"] = 32.82, ["Fly|Ride"] = 240.78, ["Neon"] = 3.93, ["Neon|Ride"] = 29.9, ["Neon|Fly|Ride"] = 98.43, ["Mega"] = 31.26, ["Mega|Ride"] = 57.33, ["Mega|Fly|Ride"] = 304.49}},
    ["rbxassetid://8938701683"] = {name = "Red Cardinal", prices = {["default"] = 2.1, ["Fly"] = 50.93, ["Ride"] = 20.73, ["Fly|Ride"] = 71.99, ["Neon"] = 11.69, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 210.66}},
    ["rbxassetid://12489700965"] = {name = "Tarsier", prices = {["default"] = 7.87, ["Ride"] = 141.73, ["Neon"] = 62.99, ["Neon|Ride"] = 108.81, ["Neon|Fly|Ride"] = 111.57, ["Mega"] = 398.14, ["Mega|Ride"] = 380.76, ["Mega|Fly|Ride"] = 435.77}},
    ["rbxassetid://11765322595"] = {name = "Gingerbread Reindeer", prices = {["default"] = 24.48, ["Ride"] = 65.59, ["Fly|Ride"] = 112.12, ["Neon"] = 131.25, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 211.54, ["Mega"] = 497.43, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 623.44}},
    ["rbxassetid://16382424275"] = {name = "Nautilus", prices = {["default"] = 20.99, ["Fly"] = 65.63, ["Ride"] = 22.32, ["Fly|Ride"] = 59.24, ["Neon"] = 53.39, ["Neon|Ride"] = 99.57, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 393.75, ["Mega|Ride"] = 231.63, ["Mega|Fly|Ride"] = 316.09}},
    ["rbxassetid://93997399823425"] = {name = "Chocolate Dutch Guinea Pig", prices = {["default"] = 57.75, ["Fly"] = 118.13, ["Ride"] = 100.49, ["Fly|Ride"] = 249.38, ["Neon"] = 275.24, ["Neon|Fly"] = 411.04, ["Neon|Ride"] = 333.37, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 1023.75, ["Mega|Ride"] = 1184.45, ["Mega|Fly|Ride"] = 1071}},
    ["rbxassetid://75866760046580"] = {name = "Skelebat", prices = {["default"] = 2.63, ["Ride"] = 17.07, ["Fly|Ride"] = 262.5, ["Neon"] = 20.11, ["Neon|Ride"] = 115.75, ["Neon|Fly|Ride"] = 282.39, ["Mega"] = 103.66, ["Mega|Ride"] = 154.48, ["Mega|Fly|Ride"] = 141.73}},
    ["rbxassetid://111661922676557"] = {name = "Momma Moose", prices = {["default"] = 4.16, ["Ride"] = 27.57, ["Fly|Ride"] = 118.13, ["Neon"] = 18.37, ["Neon|Ride"] = 53.7, ["Neon|Fly|Ride"] = 141.73, ["Mega"] = 113.33, ["Mega|Fly"] = 282.39, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 263.02}},
    ["rbxassetid://17059860310"] = {name = "Elasmosaurus", prices = {["default"] = 10.5, ["Fly"] = 65.63, ["Ride"] = 28.82, ["Fly|Ride"] = 157.5, ["Neon"] = 137.82, ["Neon|Ride"] = 70.88, ["Neon|Fly|Ride"] = 163.06, ["Mega"] = 262.5, ["Mega|Ride"] = 310.12, ["Mega|Fly|Ride"] = 393.37}},
    ["rbxassetid://10306934599"] = {name = "Camel", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 12.48, ["Fly|Ride"] = 34.76, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 10.59, ["Neon|Fly|Ride"] = 39.97, ["Mega"] = 12.9, ["Mega|Fly"] = 70.88, ["Mega|Ride"] = 27.5, ["Mega|Fly|Ride"] = 110.01}},
    ["rbxassetid://13104107016"] = {name = "Puffer Fish", prices = {["default"] = 55.47, ["Ride"] = 105.77, ["Fly|Ride"] = 281.34, ["Neon"] = 247.75, ["Neon|Fly"] = 2397.65, ["Neon|Ride"] = 292.69, ["Neon|Fly|Ride"] = 525, ["Mega"] = 839.76, ["Mega|Ride"] = 785.75, ["Mega|Fly|Ride"] = 820.32}},
    ["rbxassetid://17183022910"] = {name = "Mole", prices = {["default"] = 2.1, ["Fly"] = 21.16, ["Ride"] = 15.75, ["Fly|Ride"] = 89.25, ["Neon"] = 6.57, ["Neon|Ride"] = 43.32, ["Mega"] = 62.51, ["Mega|Fly"] = 113.17, ["Mega|Ride"] = 92.6, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://5721844051"] = {name = "Stegosaurus", prices = {["default"] = 2.1, ["Fly"] = 28.23, ["Ride"] = 15.53, ["Fly|Ride"] = 63.48, ["Neon"] = 11.12, ["Neon|Ride"] = 37.03, ["Neon|Fly|Ride"] = 169.24, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 419.9}},
    ["rbxassetid://114921997566126"] = {name = "S'mores Raccoon", prices = {["default"] = 65.44, ["Fly"] = 162.91, ["Ride"] = 138.92, ["Fly|Ride"] = 52.5, ["Neon"] = 233.63, ["Neon|Ride"] = 223.13, ["Neon|Fly|Ride"] = 420, ["Mega"] = 840, ["Mega|Ride"] = 771.75, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://93038040448121"] = {name = "Nurse Shark", prices = {["default"] = 2.1, ["Ride"] = 27.41, ["Neon"] = 3.77, ["Neon|Ride"] = 1403.07, ["Mega"] = 26.14, ["Mega|Ride"] = 70.88, ["Mega|Fly|Ride"] = 243.62}},
    ["rbxassetid://13936750528"] = {name = "River", prices = {["default"] = 6.57}},
    ["rbxassetid://103142927308458"] = {name = "Black-Footed Ferret", prices = {["default"] = 2.1, ["Ride"] = 28.84, ["Fly|Ride"] = 211.54, ["Neon"] = 3.92, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 184.05, ["Mega"] = 37.03, ["Mega|Fly"] = 117.42, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 186.38}},
    ["rbxassetid://3199974219"] = {name = "Pet Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13803784751"] = {name = "Happy Clam", prices = {["default"] = 107.97, ["Ride"] = 144.38, ["Fly|Ride"] = 223.13, ["Neon"] = 504, ["Neon|Ride"] = 564.78, ["Neon|Fly|Ride"] = 735, ["Mega|Ride"] = 2832.34, ["Mega|Fly|Ride"] = 2231.25}},
    ["rbxassetid://13665210525"] = {name = "Warthog", prices = {["default"] = 2.63, ["Ride"] = 42, ["Fly|Ride"] = 155.12, ["Neon"] = 78.73, ["Neon|Ride"] = 61.69, ["Mega"] = 141.73, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://18515939072"] = {name = "Black Marlin", prices = {["default"] = 2.1, ["Neon"] = 3.08, ["Neon|Ride"] = 26.17, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 32.64, ["Mega|Ride"] = 77.42, ["Mega|Fly|Ride"] = 262.31}},
    ["rbxassetid://16075008092"] = {name = "Fanghorn Tortoise", prices = {["default"] = 5.67, ["Fly"] = 131.24, ["Ride"] = 35.43, ["Neon"] = 24.86, ["Neon|Ride"] = 92.6, ["Neon|Fly|Ride"] = 110.25, ["Mega"] = 351.15, ["Mega|Ride"] = 251.72, ["Mega|Fly|Ride"] = 616.59}},
    ["rbxassetid://8566684181"] = {name = "Giant Black Scarab", prices = {["default"] = 7.88, ["Fly"] = 75.1, ["Ride"] = 17.41, ["Fly|Ride"] = 39.38, ["Neon"] = 84.63, ["Neon|Fly|Ride"] = 141.73, ["Mega"] = 246.54, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 515.08}},
    ["rbxassetid://118691035196137"] = {name = "Shiver Wolf", prices = {["default"] = 14.34, ["Ride"] = 64.97, ["Neon"] = 62.56, ["Neon|Ride"] = 154.58, ["Neon|Fly|Ride"] = 283.19, ["Mega"] = 431.52, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 528.66}},
    ["rbxassetid://3743735223"] = {name = "Brown Bear", prices = {["default"] = 104.99, ["Fly"] = 208.51, ["Ride"] = 157.38, ["Fly|Ride"] = 167.96, ["Neon"] = 495.66, ["Neon|Ride"] = 472.5, ["Neon|Fly|Ride"] = 518.44, ["Mega|Fly|Ride"] = 2195.64}},
    ["rbxassetid://3934251801"] = {name = "Sloth", prices = {["default"] = 3.93, ["Fly"] = 14.43, ["Ride"] = 15.16, ["Fly|Ride"] = 37.03, ["Neon"] = 35.69, ["Neon|Ride"] = 26.14, ["Neon|Fly|Ride"] = 57.48, ["Mega|Ride"] = 410.49, ["Mega|Fly|Ride"] = 250.98}},
    ["rbxassetid://12139338880"] = {name = "Frogspawn", prices = {["default"] = 2.1, ["Ride"] = 15.74, ["Neon"] = 11.8, ["Neon|Ride"] = 36.09, ["Neon|Fly|Ride"] = 192.95, ["Mega"] = 146.45, ["Mega|Ride"] = 89.14, ["Mega|Fly|Ride"] = 156.07}},
    ["rbxassetid://8070926551"] = {name = "Snow Leopard", prices = {["default"] = 8.71, ["Fly"] = 231.52, ["Ride"] = 51.19, ["Fly|Ride"] = 269.14, ["Neon"] = 78.75, ["Neon|Ride"] = 56.44, ["Mega"] = 656.25, ["Mega|Ride"] = 446.25, ["Mega|Fly|Ride"] = 813.75}},
    ["rbxassetid://76712147705770"] = {name = "Tuxedo Cat", prices = {["default"] = 31.5, ["Fly"] = 46.32, ["Ride"] = 59.14, ["Fly|Ride"] = 118.13, ["Neon"] = 137.51, ["Neon|Ride"] = 169.24, ["Neon|Fly|Ride"] = 325.5, ["Mega"] = 951.88, ["Mega|Ride"] = 742.88, ["Mega|Fly|Ride"] = 834.75}},
    ["rbxassetid://15685468962"] = {name = "Tasmanian Devil", prices = {["default"] = 19.02, ["Fly"] = 65.63, ["Ride"] = 73.84, ["Neon"] = 125.93, ["Neon|Ride"] = 209.01, ["Mega"] = 433.12, ["Mega|Ride"] = 466.65, ["Mega|Fly|Ride"] = 462.96}},
    ["rbxassetid://123288277753363"] = {name = "Tri-horned Treehopper", prices = {["default"] = 161.22, ["Ride"] = 253.85, ["Fly|Ride"] = 459.38, ["Neon"] = 1057.64, ["Neon|Ride"] = 1181.25, ["Neon|Fly|Ride"] = 1692.22, ["Mega|Fly|Ride"] = 5641.38}},
    ["rbxassetid://6060987821"] = {name = "Yeti", prices = {["default"] = 19.57, ["Fly"] = 141.73, ["Ride"] = 35.44, ["Fly|Ride"] = 59.07, ["Neon"] = 105, ["Neon|Ride"] = 169.32, ["Neon|Fly|Ride"] = 231.63, ["Mega"] = 1195.69, ["Mega|Ride"] = 705.46, ["Mega|Fly|Ride"] = 614.25}},
    ["rbxassetid://9549841158"] = {name = "Zebra", prices = {["default"] = 1.74, ["Fly"] = 16.02, ["Ride"] = 12.47, ["Fly|Ride"] = 37.03, ["Neon"] = 2.1, ["Neon|Ride"] = 14.65, ["Neon|Fly|Ride"] = 37.03, ["Mega"] = 22.95, ["Mega|Ride"] = 35.44, ["Mega|Fly|Ride"] = 98.34}},
    ["rbxassetid://13883282884"] = {name = "Hermit Crab", prices = {["default"] = 2.1, ["Ride"] = 52.41, ["Neon"] = 12.71, ["Neon|Ride"] = 31.26, ["Neon|Fly|Ride"] = 211.54, ["Mega"] = 107.49, ["Mega|Ride"] = 118.38, ["Mega|Fly|Ride"] = 458.73}},
    ["rbxassetid://92626539723202"] = {name = "Sea Angel", prices = {["default"] = 2.63, ["Ride"] = 31.49, ["Fly|Ride"] = 45.94, ["Neon"] = 15.65, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 1181.25, ["Mega"] = 83.98, ["Mega|Fly"] = 303.55, ["Mega|Ride"] = 143.07, ["Mega|Fly|Ride"] = 342.57}},
    ["rbxassetid://15848329383"] = {name = "Jellyfish", prices = {["default"] = 315, ["Fly"] = 393.75, ["Ride"] = 375.38, ["Fly|Ride"] = 426.57, ["Neon"] = 2115.26, ["Neon|Ride"] = 1833.93, ["Neon|Fly|Ride"] = 1833.93, ["Mega|Ride"] = 6345.75, ["Mega|Fly|Ride"] = 5034.75}},
    ["rbxassetid://5721843846"] = {name = "Sabertooth", prices = {["default"] = 2.1, ["Fly"] = 41.26, ["Ride"] = 15.65, ["Fly|Ride"] = 66.65, ["Neon"] = 15.74, ["Neon|Ride"] = 32.81, ["Neon|Fly|Ride"] = 52.49, ["Mega"] = 208.69, ["Mega|Ride"] = 229.69, ["Mega|Fly|Ride"] = 416.67}},
    ["rbxassetid://9475753090"] = {name = "Albatross", prices = {["default"] = 10.59, ["Fly"] = 19.06, ["Ride"] = 13.13, ["Fly|Ride"] = 42.15, ["Neon"] = 19.67, ["Neon|Fly"] = 39.36, ["Neon|Ride"] = 27.51, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 304.61, ["Mega|Ride"] = 705.46, ["Mega|Fly|Ride"] = 224.44}},
    ["rbxassetid://96894173636082"] = {name = "Clementine Owl", prices = {["default"] = 3.75, ["Fly"] = 70.88, ["Ride"] = 23, ["Fly|Ride"] = 103.93, ["Neon"] = 15.91, ["Neon|Fly"] = 105, ["Neon|Ride"] = 28.56, ["Neon|Fly|Ride"] = 96.33, ["Mega"] = 128.63, ["Mega|Fly"] = 162.04, ["Mega|Ride"] = 137.51, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://10318105683"] = {name = "Orange Butterfly", prices = {["default"] = 39.37, ["Fly"] = 210, ["Ride"] = 52.5, ["Fly|Ride"] = 70.88, ["Neon"] = 77.42, ["Neon|Ride"] = 105.77, ["Neon|Fly|Ride"] = 141.73, ["Mega"] = 618.06, ["Mega|Ride"] = 845.25, ["Mega|Fly|Ride"] = 534.54}},
    ["rbxassetid://15937689999"] = {name = "Rattlesnake", prices = {["default"] = 2.1, ["Ride"] = 18.21, ["Fly|Ride"] = 42, ["Neon"] = 5.51, ["Neon|Ride"] = 114.19, ["Neon|Fly|Ride"] = 210, ["Mega"] = 108.81, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 156.54, ["Mega|Fly|Ride"] = 981.1}},
    ["rbxassetid://10971808447"] = {name = "Evil Basilisk", prices = {["default"] = 3.93, ["Fly"] = 23, ["Ride"] = 21.34, ["Fly|Ride"] = 91.88, ["Neon"] = 310.14, ["Neon|Ride"] = 126.93, ["Mega"] = 705.46, ["Mega|Ride"] = 294.04, ["Mega|Fly|Ride"] = 780.94}},
    ["rbxassetid://99104623628550"] = {name = "Snorgle", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 15.46, ["Neon"] = 6.55, ["Neon|Ride"] = 44, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 28.76, ["Mega|Ride"] = 84.63, ["Mega|Fly|Ride"] = 225.65}},
    ["rbxassetid://136705425555561"] = {name = "Emperor Shrimp", prices = {["default"] = 7.88, ["Neon"] = 31.27, ["Mega"] = 137.82, ["Mega|Fly|Ride"] = 634.58}},
    ["rbxassetid://14398819258"] = {name = "Longhorn Cow", prices = {["default"] = 10.39, ["Ride"] = 19.48, ["Fly|Ride"] = 141.73, ["Neon"] = 140.32, ["Neon|Ride"] = 59.07, ["Mega"] = 352.33, ["Mega|Ride"] = 281.34, ["Mega|Fly|Ride"] = 423.07}},
    ["rbxassetid://4708551284"] = {name = "Koala", prices = {["default"] = 7.85, ["Fly"] = 23.24, ["Ride"] = 22.01, ["Fly|Ride"] = 49.88, ["Neon"] = 39.37, ["Neon|Ride"] = 40.68, ["Neon|Fly|Ride"] = 119.53, ["Mega"] = 399.8, ["Mega|Ride"] = 311.05, ["Mega|Fly|Ride"] = 301.88}},
    ["rbxassetid://4115249264"] = {name = "Zombie Buffalo", prices = {["default"] = 147, ["Fly"] = 216.57, ["Ride"] = 196.88, ["Fly|Ride"] = 250.69, ["Neon"] = 1312.5, ["Neon|Fly"] = 895.73, ["Neon|Ride"] = 925.92, ["Neon|Fly|Ride"] = 798.52, ["Mega|Fly|Ride"] = 3103.08}},
    ["rbxassetid://8939633862"] = {name = "Salamander", prices = {["default"] = 2.1, ["Fly"] = 32.81, ["Ride"] = 14.39, ["Fly|Ride"] = 62.51, ["Neon"] = 16.94, ["Neon|Ride"] = 40.52, ["Neon|Fly|Ride"] = 136.76, ["Mega"] = 220.5, ["Mega|Ride"] = 344.96, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://7734902431"] = {name = "Halloween White Mummy Cat", prices = {["default"] = 2.1, ["Fly"] = 45.94, ["Ride"] = 22.32, ["Fly|Ride"] = 38.38, ["Neon"] = 16.93, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 243.9, ["Mega"] = 171.3, ["Mega|Fly"] = 338.46, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 527.78}},
    ["rbxassetid://115869632070663"] = {name = "Snowball Pug", prices = {["default"] = 24.34, ["Ride"] = 133.28, ["Fly|Ride"] = 527.61, ["Neon"] = 108.19, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 355.32, ["Mega"] = 262.5, ["Mega|Ride"] = 261.09, ["Mega|Fly|Ride"] = 392.44}},
    ["rbxassetid://8077189379"] = {name = "Husky", prices = {["default"] = 45.94, ["Fly"] = 104.72, ["Ride"] = 76.13, ["Fly|Ride"] = 170.63, ["Neon"] = 317.3, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 282.39, ["Mega"] = 1410.89, ["Mega|Ride"] = 1132.69, ["Mega|Fly|Ride"] = 1115.63}},
    ["rbxassetid://98003529163435"] = {name = "Maine Coon", prices = {["default"] = 14.44, ["Fly"] = 77.7, ["Ride"] = 57.75, ["Fly|Ride"] = 158.1, ["Neon"] = 42.31, ["Neon|Ride"] = 105.77, ["Neon|Fly|Ride"] = 634.58, ["Mega"] = 216.57, ["Mega|Ride"] = 233.63, ["Mega|Fly|Ride"] = 305.71}},
    ["rbxassetid://12488273089"] = {name = "Yellow-lipped Sea Krait", prices = {["default"] = 2.1, ["Fly"] = 26.24, ["Ride"] = 17.07, ["Fly|Ride"] = 39.38, ["Neon"] = 10.5, ["Neon|Ride"] = 21, ["Mega"] = 126, ["Mega|Ride"] = 286.63, ["Mega|Fly|Ride"] = 251.99}},
    ["rbxassetid://96760582519875"] = {name = "Cozy Mistletroll", prices = {["default"] = 9.18, ["Fly"] = 96.26, ["Ride"] = 57.12, ["Fly|Ride"] = 423.07, ["Neon"] = 65.62, ["Neon|Ride"] = 90.57, ["Neon|Fly|Ride"] = 528.83, ["Mega"] = 155.22, ["Mega|Ride"] = 223.13, ["Mega|Fly|Ride"] = 392.42}},
    ["rbxassetid://85229142142232"] = {name = "Bunny Swirl", prices = {["default"] = 69.3, ["Fly"] = 138.92, ["Ride"] = 125.63, ["Fly|Ride"] = 231, ["Neon"] = 152.24, ["Neon|Ride"] = 203.32, ["Neon|Fly|Ride"] = 360.94, ["Mega"] = 380.63, ["Mega|Ride"] = 387.19, ["Mega|Fly|Ride"] = 471.19}},
    ["rbxassetid://121192022038625"] = {name = "Stygian Owl", prices = {["default"] = 2.1, ["Fly"] = 84.63, ["Ride"] = 65.63, ["Neon"] = 5.25, ["Neon|Fly"] = 198.19, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 111.13, ["Mega"] = 28.56, ["Mega|Fly"] = 135.08, ["Mega|Ride"] = 120.69, ["Mega|Fly|Ride"] = 323.65}},
    ["rbxassetid://83732262844708"] = {name = "Pain au Chat", prices = {["default"] = 4.25, ["Ride"] = 67.14, ["Fly|Ride"] = 70.88, ["Neon"] = 55.13, ["Neon|Ride"] = 659.97, ["Mega"] = 236.25, ["Mega|Fly|Ride"] = 392.4}},
    ["rbxassetid://12792506715"] = {name = "Goose", prices = {["default"] = 905.63, ["Fly"] = 1164.59, ["Ride"] = 1002.75, ["Fly|Ride"] = 1106.43, ["Neon|Ride"] = 3079.92, ["Neon|Fly|Ride"] = 3448.99, ["Mega|Fly|Ride"] = 11564.06}},
    ["rbxassetid://12779257292"] = {name = "Pudding Cat", prices = {["default"] = 19.68, ["Ride"] = 84.63, ["Neon"] = 128.52, ["Neon|Ride"] = 212.03, ["Neon|Fly|Ride"] = 263.74, ["Mega"] = 367, ["Mega|Ride"] = 288.75, ["Mega|Fly|Ride"] = 507.68}},
    ["rbxassetid://83376259738301"] = {name = "Mrs. Whiskerpips", prices = {["default"] = 3.94, ["Fly"] = 45.42, ["Ride"] = 28.86, ["Fly|Ride"] = 221.33, ["Neon"] = 12.81, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 26.24, ["Neon|Fly|Ride"] = 97.13, ["Mega"] = 70.88, ["Mega|Ride"] = 105.78, ["Mega|Fly|Ride"] = 181.93}},
    ["rbxassetid://110894046614323"] = {name = "Partridge", prices = {["default"] = 9.19, ["Ride"] = 131.22, ["Neon"] = 72.19, ["Neon|Ride"] = 141.73, ["Mega|Fly|Ride"] = 564.78}},
    ["rbxassetid://114034119324343"] = {name = "Muskrat", prices = {["default"] = 2.1, ["Ride"] = 27.4, ["Fly|Ride"] = 42.32, ["Neon"] = 2.1, ["Neon|Ride"] = 22.35, ["Neon|Fly|Ride"] = 57.12, ["Mega"] = 14, ["Mega|Ride"] = 40.77, ["Mega|Fly|Ride"] = 78.75}},
    ["rbxassetid://15547904644"] = {name = "Harp Seal", prices = {["default"] = 82.68, ["Ride"] = 143.07, ["Fly|Ride"] = 196.88, ["Neon"] = 288.65, ["Neon|Ride"] = 326.82, ["Neon|Fly|Ride"] = 413.44, ["Mega"] = 1203.04, ["Mega|Ride"] = 892.49, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://14978702254"] = {name = "Scarecrow Cat", prices = {["default"] = 3.84, ["Fly"] = 98.44, ["Ride"] = 18.39, ["Fly|Ride"] = 810.29, ["Neon"] = 33.8, ["Neon|Ride"] = 84, ["Mega"] = 181.13, ["Mega|Ride"] = 228.45, ["Mega|Fly|Ride"] = 423.07}},
    ["rbxassetid://95871612352029"] = {name = "Cold Cube", prices = {["default"] = 2.1, ["Ride"] = 27.8, ["Neon"] = 9.19, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 140.94, ["Mega|Ride"] = 275.89, ["Mega|Fly|Ride"] = 423.07}},
    ["rbxassetid://114456035353449"] = {name = "Bauble Buddies", prices = {["default"] = 39.3, ["Fly"] = 152.06, ["Ride"] = 56.7, ["Fly|Ride"] = 338.46, ["Neon"] = 150.91, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 341.91, ["Mega"] = 409.48, ["Mega|Ride"] = 436.96, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://15383967605"] = {name = "Gingerbread Mouse", prices = {["default"] = 13.12, ["Fly"] = 170.63, ["Ride"] = 45.94, ["Fly|Ride"] = 113.17, ["Neon"] = 77.44, ["Neon|Fly"] = 179.82, ["Neon|Ride"] = 92.6, ["Neon|Fly|Ride"] = 169.24, ["Mega"] = 369.22, ["Mega|Ride"] = 370.13, ["Mega|Fly|Ride"] = 577.49}},
    ["rbxassetid://11767069383"] = {name = "Woolly Rhino", prices = {["default"] = 43.3, ["Ride"] = 282.39, ["Neon"] = 160.39, ["Neon|Ride"] = 564.78, ["Neon|Fly|Ride"] = 907.6, ["Mega"] = 973.03, ["Mega|Ride"] = 1388.86, ["Mega|Fly|Ride"] = 1237.16}},
    ["rbxassetid://95133623103638"] = {name = "Samoyed", prices = {["default"] = 5.25, ["Ride"] = 39.35, ["Neon"] = 19.51, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 141.72, ["Mega"] = 91.88, ["Mega|Ride"] = 124.82, ["Mega|Fly|Ride"] = 237.78}},
    ["rbxassetid://8071236757"] = {name = "St Bernard", prices = {["default"] = 6.57, ["Fly"] = 28.88, ["Ride"] = 21, ["Fly|Ride"] = 121.98, ["Neon"] = 78.53, ["Neon|Ride"] = 79.77, ["Neon|Fly|Ride"] = 101.07, ["Mega"] = 354.37, ["Mega|Ride"] = 380.63, ["Mega|Fly|Ride"] = 462.96}},
    ["rbxassetid://14276930615"] = {name = "Alley Cat", prices = {["default"] = 124.56, ["Fly"] = 226.34, ["Ride"] = 118.11, ["Fly|Ride"] = 211.54, ["Neon"] = 459.38, ["Neon|Ride"] = 426.57, ["Neon|Fly|Ride"] = 538.13, ["Mega"] = 2098.69, ["Mega|Ride"] = 2198.44, ["Mega|Fly|Ride"] = 2792.13}},
    ["rbxassetid://6498256417"] = {name = "Dolphin", prices = {["default"] = 2.1, ["Fly"] = 39.37, ["Ride"] = 12.48, ["Fly|Ride"] = 38.07, ["Neon"] = 15.91, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 18.36, ["Neon|Fly|Ride"] = 53.16, ["Mega"] = 89.08, ["Mega|Ride"] = 103.63, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://7734900468"] = {name = "Halloween White Skeleton Dog", prices = {["default"] = 5.5, ["Fly"] = 42.32, ["Ride"] = 17.37, ["Fly|Ride"] = 50.79, ["Neon"] = 26.25, ["Neon|Ride"] = 29.09, ["Neon|Fly|Ride"] = 84.28, ["Mega"] = 220.5, ["Mega|Fly"] = 326.4, ["Mega|Ride"] = 170.63, ["Mega|Fly|Ride"] = 317.3}},
    ["rbxassetid://9982202041"] = {name = "Poodle", prices = {["default"] = 2.1, ["Fly"] = 10.49, ["Ride"] = 11.8, ["Fly|Ride"] = 30.7, ["Neon"] = 2.1, ["Neon|Fly"] = 44.43, ["Neon|Ride"] = 12.75, ["Neon|Fly|Ride"] = 40.57, ["Mega"] = 11.79, ["Mega|Ride"] = 30.7, ["Mega|Fly|Ride"] = 69.82}},
    ["rbxassetid://73671766703168"] = {name = "Pilot Gull", prices = {["default"] = 2.1, ["Ride"] = 31.77, ["Neon"] = 3.46, ["Neon|Ride"] = 42.32, ["Neon|Fly|Ride"] = 77.56, ["Mega"] = 17.05, ["Mega|Fly"] = 118.13, ["Mega|Ride"] = 61.69, ["Mega|Fly|Ride"] = 102.38}},
    ["rbxassetid://14146127209"] = {name = "Indian Leopard", prices = {["default"] = 2.63, ["Fly"] = 132.63, ["Ride"] = 19.69, ["Neon"] = 22.32, ["Neon|Ride"] = 62.35, ["Mega"] = 155.11, ["Mega|Ride"] = 142.09}},
    ["rbxassetid://113558592714438"] = {name = "Seabed Creeper", prices = {["default"] = 45.85, ["Ride"] = 124.72, ["Fly|Ride"] = 211.54, ["Neon"] = 147, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 630, ["Mega"] = 400.36, ["Mega|Fly|Ride"] = 465.94}},
    ["rbxassetid://4281674713"] = {name = "Bee", prices = {["default"] = 2.1, ["Fly"] = 15.41, ["Ride"] = 14.41, ["Fly|Ride"] = 31.5, ["Neon"] = 11.59, ["Neon|Fly"] = 33.57, ["Neon|Ride"] = 23.18, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 105, ["Mega|Fly"] = 208.69, ["Mega|Ride"] = 115.5, ["Mega|Fly|Ride"] = 78.75}},
    ["rbxassetid://5862774392"] = {name = "Bat", prices = {["default"] = 2.1, ["Fly"] = 26.23, ["Ride"] = 15.75, ["Fly|Ride"] = 45.92, ["Neon"] = 7.88, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 26.76, ["Neon|Fly|Ride"] = 62.99, ["Mega"] = 104.89, ["Mega|Fly"] = 189.33, ["Mega|Ride"] = 89.25, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://18223359092"] = {name = "Birthday Butterfly 2024", prices = {["default"] = 2.1, ["Fly"] = 25.4, ["Ride"] = 24.93, ["Fly|Ride"] = 36.07, ["Neon"] = 6.55, ["Neon|Fly"] = 95.49, ["Neon|Ride"] = 31.32, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 91.88, ["Mega|Fly"] = 282.39, ["Mega|Ride"] = 155.1, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://17822765706"] = {name = "Pink Betta Fish", prices = {["default"] = 8.92, ["Fly"] = 43.32, ["Ride"] = 22.3, ["Neon"] = 28.7, ["Neon|Ride"] = 112.3, ["Neon|Fly|Ride"] = 267.75, ["Mega"] = 239.04, ["Mega|Ride"] = 300.57, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://14146174264"] = {name = "Rock Pigeon", prices = {["default"] = 7.88, ["Fly"] = 160.67, ["Fly|Ride"] = 309.08, ["Neon"] = 72.16, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 47.25, ["Mega"] = 131.25, ["Mega|Ride"] = 282.39, ["Mega|Fly|Ride"] = 761.51}},
    ["rbxassetid://11758575946"] = {name = "Water Moon Bear", prices = {["default"] = 3.92, ["Fly"] = 62.52, ["Ride"] = 16.68, ["Fly|Ride"] = 59.07, ["Neon"] = 17.37, ["Neon|Fly"] = 196.65, ["Neon|Ride"] = 28.55, ["Neon|Fly|Ride"] = 76.39, ["Mega"] = 183.75, ["Mega|Ride"] = 175.32, ["Mega|Fly|Ride"] = 290.87}},
    ["rbxassetid://6498256132"] = {name = "Seahorse", prices = {["default"] = 2.1, ["Fly"] = 20.22, ["Ride"] = 11.82, ["Fly|Ride"] = 59.07, ["Neon"] = 11.48, ["Neon|Fly"] = 62.51, ["Neon|Ride"] = 47.25, ["Neon|Fly|Ride"] = 108.5, ["Mega"] = 423.07, ["Mega|Ride"] = 145.98, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://13664973582"] = {name = "Many Mackerel", prices = {["default"] = 173.37, ["Fly"] = 266.54, ["Ride"] = 210, ["Fly|Ride"] = 280.88, ["Neon"] = 803.6, ["Neon|Ride"] = 1113, ["Neon|Fly|Ride"] = 897.75, ["Mega|Fly|Ride"] = 3661.88}},
    ["rbxassetid://114806716799554"] = {name = "Ringmaster Gibbon", prices = {["default"] = 5.24, ["Ride"] = 44.63, ["Neon"] = 26.24, ["Neon|Fly|Ride"] = 138.9, ["Mega"] = 309.47, ["Mega|Ride"] = 156.72, ["Mega|Fly|Ride"] = 423.07}},
    ["rbxassetid://14360917588"] = {name = "Magma Moose", prices = {["default"] = 2.63, ["Ride"] = 24.94, ["Fly|Ride"] = 101.85, ["Neon"] = 18.5, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 123.56, ["Mega"] = 164.07, ["Mega|Fly"] = 368.07, ["Mega|Ride"] = 236.25}},
    ["rbxassetid://18957942216"] = {name = "Starhopper", prices = {["default"] = 6.36, ["Ride"] = 53.26, ["Fly|Ride"] = 155.12, ["Neon"] = 40.69, ["Neon|Fly|Ride"] = 447.92, ["Mega"] = 412.76, ["Mega|Ride"] = 210.48, ["Mega|Fly|Ride"] = 1013.92}},
    ["rbxassetid://3181727071"] = {name = "Puma", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 10.5, ["Fly|Ride"] = 35.66, ["Neon"] = 2.1, ["Neon|Fly"] = 17.37, ["Neon|Ride"] = 14.43, ["Neon|Fly|Ride"] = 39.37, ["Mega"] = 15.75, ["Mega|Fly"] = 84.63, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 76.13}},
    ["rbxassetid://4841039508"] = {name = "Rock", prices = {["default"] = 2.1, ["Fly"] = 50.95, ["Ride"] = 15.22, ["Fly|Ride"] = 76.17, ["Neon"] = 6.56, ["Neon|Ride"] = 23.15, ["Neon|Fly|Ride"] = 92.97, ["Mega"] = 141.75, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 232.32}},
    ["rbxassetid://94235745630523"] = {name = "Rainbow Trout", prices = {["default"] = 3.83, ["Ride"] = 65.63, ["Neon"] = 9.18, ["Neon|Ride"] = 77.56, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 77.32, ["Mega|Ride"] = 148.32, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://4440867249"] = {name = "Llama", prices = {["default"] = 61.69, ["Fly"] = 77.57, ["Ride"] = 62.99, ["Fly|Ride"] = 154.88, ["Neon"] = 336.33, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 338.46, ["Mega|Ride"] = 1402.43, ["Mega|Fly|Ride"] = 1443.75}},
    ["rbxassetid://11571113805"] = {name = "Bloodhound", prices = {["default"] = 7.87, ["Fly"] = 65.63, ["Ride"] = 23.63, ["Fly|Ride"] = 65.44, ["Neon"] = 19.04, ["Neon|Ride"] = 56.7, ["Neon|Fly|Ride"] = 141.73, ["Mega"] = 122.71, ["Mega|Ride"] = 141.75, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://78423968285099"] = {name = "Wren", prices = {["default"] = 2.1, ["Ride"] = 57.12, ["Fly|Ride"] = 141.73, ["Neon"] = 4.24, ["Neon|Ride"] = 177.07, ["Neon|Fly|Ride"] = 169.44, ["Mega"] = 155.1, ["Mega|Fly"] = 412.49, ["Mega|Ride"] = 126, ["Mega|Fly|Ride"] = 380.76}},
    ["rbxassetid://110871792705214"] = {name = "Burger Bear", prices = {["default"] = 42, ["Fly"] = 210, ["Ride"] = 78.75, ["Fly|Ride"] = 262.5, ["Neon"] = 99.75, ["Neon|Ride"] = 154.88, ["Neon|Fly|Ride"] = 317.3, ["Mega"] = 552.57, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 610.32}},
    ["rbxassetid://3181727637"] = {name = "Fennec Fox", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 10.61, ["Fly|Ride"] = 28.61, ["Neon"] = 2.1, ["Neon|Fly"] = 15.88, ["Neon|Ride"] = 11.59, ["Neon|Fly|Ride"] = 32.82, ["Mega"] = 16.78, ["Mega|Fly"] = 49.72, ["Mega|Ride"] = 26.24, ["Mega|Fly|Ride"] = 78.59}},
    ["rbxassetid://115530716039589"] = {name = "Milk Choccybunny", prices = {["default"] = 2.1, ["Neon"] = 2.6, ["Neon|Ride"] = 21.16, ["Neon|Fly|Ride"] = 168.34, ["Mega"] = 19.48, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 57.28, ["Mega|Fly|Ride"] = 124.58}},
    ["rbxassetid://83001092186817"] = {name = "White Choccybunny", prices = {["default"] = 3.93, ["Ride"] = 99.57, ["Neon"] = 6.45, ["Neon|Ride"] = 84.63, ["Neon|Fly|Ride"] = 184.05, ["Mega"] = 56.97, ["Mega|Ride"] = 104.99, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://103795616446776"] = {name = "Waffle Wyrm", prices = {["default"] = 5.02, ["Fly"] = 42.47, ["Ride"] = 32.42, ["Fly|Ride"] = 94.68, ["Neon"] = 18.25, ["Neon|Fly"] = 62.85, ["Neon|Ride"] = 56.39, ["Neon|Fly|Ride"] = 158.45, ["Mega"] = 85.32, ["Mega|Fly"] = 139.13, ["Mega|Ride"] = 123.38, ["Mega|Fly|Ride"] = 208.69}},
    ["rbxassetid://9982358951"] = {name = "Orangutan", prices = {["default"] = 2.1, ["Fly"] = 15.88, ["Ride"] = 10.63, ["Fly|Ride"] = 91.34, ["Neon"] = 2.1, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 42.32, ["Mega"] = 15.7, ["Mega|Fly"] = 39.38, ["Mega|Ride"] = 42.32, ["Mega|Fly|Ride"] = 124.82}},
    ["rbxassetid://129021417712364"] = {name = "Kage Crow", prices = {["default"] = 7.19, ["Ride"] = 43.31, ["Fly|Ride"] = 65.63, ["Neon"] = 49.72, ["Neon|Ride"] = 183.74, ["Neon|Fly|Ride"] = 204.1, ["Mega"] = 346.91, ["Mega|Ride"] = 350.09, ["Mega|Fly|Ride"] = 423.07}},
    ["rbxassetid://4849941238"] = {name = "Hedgehog", prices = {["default"] = 2302.13, ["Ride"] = 2073.75, ["Fly|Ride"] = 2231.25, ["Neon|Fly|Ride"] = 11812.5, ["Mega|Fly|Ride"] = 29613.45}},
    ["rbxassetid://4800190144"] = {name = "Ginger Cat", prices = {["default"] = 2.1, ["Fly"] = 28.21, ["Ride"] = 12.75, ["Fly|Ride"] = 40.69, ["Neon"] = 6.56, ["Neon|Fly"] = 41.93, ["Neon|Ride"] = 19.59, ["Neon|Fly|Ride"] = 50.82, ["Mega"] = 61.09, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 111.56}},
    ["rbxassetid://18119333909"] = {name = "Rodeo Bull", prices = {["default"] = 3.93, ["Neon"] = 8.45, ["Neon|Ride"] = 70.88, ["Neon|Fly|Ride"] = 70.88, ["Mega"] = 75.1, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 634.58}},
    ["rbxassetid://11837080223"] = {name = "Highland Cow", prices = {["default"] = 19.69, ["Ride"] = 30.18, ["Fly|Ride"] = 157.43, ["Neon"] = 40.21, ["Neon|Ride"] = 75.08, ["Neon|Fly|Ride"] = 169.32, ["Mega"] = 423.07, ["Mega|Ride"] = 423.07, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://14398816006"] = {name = "Rooster", prices = {["default"] = 26.25, ["Ride"] = 62.52, ["Fly|Ride"] = 98.44, ["Neon"] = 125, ["Neon|Ride"] = 141.73, ["Neon|Fly|Ride"] = 422.01, ["Mega"] = 413.55, ["Mega|Ride"] = 557.82, ["Mega|Fly|Ride"] = 705.46}},
    ["rbxassetid://3409444089"] = {name = "Hyena", prices = {["default"] = 104.9, ["Fly"] = 282.43, ["Ride"] = 141.86, ["Fly|Ride"] = 220.5, ["Neon"] = 845.06, ["Neon|Ride"] = 577.5, ["Neon|Fly|Ride"] = 564.78, ["Mega"] = 6345.75, ["Mega|Ride"] = 3344.21, ["Mega|Fly|Ride"] = 2937.41}},
    ["rbxassetid://127067345833475"] = {name = "Hummingbird", prices = {["default"] = 7.88, ["Fly"] = 126.94, ["Ride"] = 21.16, ["Fly|Ride"] = 113.17, ["Neon"] = 21.2, ["Neon|Fly"] = 84.63, ["Neon|Ride"] = 44.63, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 800.63, ["Mega|Ride"] = 141.73, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://130497948875084"] = {name = "Marabou Stork", prices = {["default"] = 2.1, ["Fly"] = 21.16, ["Ride"] = 21.16, ["Neon"] = 8.61, ["Neon|Fly"] = 92.04, ["Neon|Ride"] = 34.13, ["Mega"] = 99.44, ["Mega|Ride"] = 249.38, ["Mega|Fly|Ride"] = 351.15}},
    ["rbxassetid://127017727552531"] = {name = "Angus Calf", prices = {["default"] = 2.1, ["Fly"] = 101.99, ["Ride"] = 32.81, ["Neon"] = 5.25, ["Neon|Ride"] = 28.76, ["Mega"] = 85.76, ["Mega|Ride"] = 105.77, ["Mega|Fly|Ride"] = 267.75}},
    ["rbxassetid://12779130089"] = {name = "Sprout Snail", prices = {["default"] = 5.25, ["Ride"] = 131.25, ["Neon"] = 323.57, ["Neon|Ride"] = 132.3, ["Neon|Fly|Ride"] = 296.15, ["Mega"] = 367.5, ["Mega|Ride"] = 462.96, ["Mega|Fly|Ride"] = 422.63}},
    ["rbxassetid://117824155556510"] = {name = "Princess Mare", prices = {["default"] = 2.1, ["Ride"] = 70.55, ["Neon"] = 2.1, ["Mega"] = 16.69, ["Mega|Ride"] = 128.63, ["Mega|Fly|Ride"] = 253.85}},
    ["rbxassetid://122766274014139"] = {name = "Gaelic Fae", prices = {["default"] = 83.88, ["Fly"] = 171.33, ["Ride"] = 92.89, ["Fly|Ride"] = 144.38, ["Neon"] = 355.29, ["Neon|Fly"] = 564.78, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 423.07, ["Mega"] = 1551.55, ["Mega|Ride"] = 1115.63, ["Mega|Fly|Ride"] = 1115.63}},
    ["rbxassetid://17255807019"] = {name = "Weevil", prices = {["default"] = 2.1, ["Ride"] = 32.29, ["Neon"] = 10.59, ["Mega"] = 77.56, ["Mega|Ride"] = 122.07}},
    ["rbxassetid://3743720235"] = {name = "Capybara", prices = {["default"] = 32.81, ["Fly"] = 118.08, ["Ride"] = 61.69, ["Fly|Ride"] = 137.82, ["Neon"] = 183.88, ["Neon|Ride"] = 133.28, ["Neon|Fly|Ride"] = 282.72, ["Mega"] = 1575, ["Mega|Ride"] = 1744.18, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://106815320234576"] = {name = "Ehecatl", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 52.45, ["Fly|Ride"] = 71.01, ["Neon"] = 3.87, ["Neon|Ride"] = 28.56, ["Mega"] = 52.49, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 289.42}},
    ["rbxassetid://110449571836616"] = {name = "Irish Setter", prices = {["default"] = 2.1, ["Ride"] = 2820.69, ["Neon"] = 11.46, ["Neon|Fly|Ride"] = 423.07, ["Mega"] = 59.93, ["Mega|Ride"] = 98.44, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://93751644677101"] = {name = "Winter Doe", prices = {["default"] = 7.52, ["Ride"] = 31.24, ["Fly|Ride"] = 157.5, ["Neon"] = 38.06, ["Neon|Fly"] = 291.38, ["Neon|Ride"] = 64.83, ["Neon|Fly|Ride"] = 410.28, ["Mega"] = 183.75, ["Mega|Ride"] = 288.75, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://90667836208550"] = {name = "Munchkin Cat", prices = {["default"] = 341.23, ["Fly"] = 540.59, ["Ride"] = 392.44, ["Fly|Ride"] = 418.69, ["Neon"] = 895.56, ["Neon|Ride"] = 945, ["Neon|Fly|Ride"] = 997.5, ["Mega"] = 2541.37, ["Mega|Ride"] = 2229.94, ["Mega|Fly|Ride"] = 2802.87}},
    ["rbxassetid://3743734696"] = {name = "Rhino", prices = {["default"] = 27.57, ["Fly"] = 42.56, ["Ride"] = 40.69, ["Fly|Ride"] = 83.77, ["Neon"] = 157.5, ["Neon|Ride"] = 155.96, ["Neon|Fly|Ride"] = 207.9, ["Mega|Ride"] = 769.96, ["Mega|Fly|Ride"] = 903}},
    ["rbxassetid://7734928397"] = {name = "Halloween Blue Scorpion", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 15.78, ["Fly|Ride"] = 59.06, ["Neon"] = 4.97, ["Neon|Fly"] = 137.51, ["Neon|Ride"] = 20.19, ["Neon|Fly|Ride"] = 44.67, ["Mega"] = 39.38, ["Mega|Ride"] = 76.17, ["Mega|Fly|Ride"] = 179.81}},
    ["rbxassetid://116859365721104"] = {name = "Shadow Dragon Ducky", prices = {["default"] = 3.82, ["Fly"] = 100.22, ["Ride"] = 27.56, ["Fly|Ride"] = 76.39, ["Neon"] = 19.69, ["Neon|Fly"] = 108.55, ["Neon|Ride"] = 52.41, ["Neon|Fly|Ride"] = 105, ["Mega"] = 212.2, ["Mega|Fly"] = 952.53, ["Mega|Ride"] = 212.14, ["Mega|Fly|Ride"] = 312.06}},
    ["rbxassetid://6060991084"] = {name = "Musk Ox", prices = {["default"] = 6.39, ["Fly"] = 21.16, ["Ride"] = 23.82, ["Fly|Ride"] = 49.66, ["Neon"] = 105, ["Neon|Ride"] = 69.45, ["Neon|Fly|Ride"] = 156.19, ["Mega"] = 312.01, ["Mega|Ride"] = 254.1, ["Mega|Fly|Ride"] = 462.96}},
    ["rbxassetid://119284351481681"] = {name = "Violet Friend", prices = {["default"] = 3.93, ["Ride"] = 21.05, ["Neon"] = 15.75, ["Neon|Ride"] = 65.63, ["Mega"] = 42.92, ["Mega|Ride"] = 86.63, ["Mega|Fly|Ride"] = 579.59}},
    ["rbxassetid://10971808356"] = {name = "Basilisk", prices = {["default"] = 2.1, ["Fly"] = 86.63, ["Ride"] = 15.74, ["Fly|Ride"] = 26.24, ["Neon"] = 23.16, ["Neon|Ride"] = 77.6, ["Neon|Fly|Ride"] = 282.39, ["Mega"] = 223.13, ["Mega|Ride"] = 346.22, ["Mega|Fly|Ride"] = 386.58}},
    ["rbxassetid://3744706727"] = {name = "Platypus", prices = {["default"] = 83.98, ["Ride"] = 102.38, ["Fly|Ride"] = 183.74, ["Neon"] = 438.38, ["Neon|Ride"] = 616.88, ["Neon|Fly|Ride"] = 536.81, ["Mega|Ride"] = 2396.59, ["Mega|Fly|Ride"] = 2097.38}},
    ["rbxassetid://12480556316"] = {name = "Black Macaque", prices = {["default"] = 27.57, ["Ride"] = 52.27, ["Neon"] = 135.39, ["Neon|Ride"] = 141.73, ["Mega"] = 641.99, ["Mega|Ride"] = 620.85, ["Mega|Fly|Ride"] = 692.35}},
    ["rbxassetid://4849941000"] = {name = "Dalmatian", prices = {["default"] = 2067.19, ["Fly"] = 2845.29, ["Ride"] = 1769.24, ["Fly|Ride"] = 1816.5, ["Neon"] = 12691.49, ["Neon|Fly|Ride"] = 5512.5, ["Mega|Fly|Ride"] = 22280.95}},
    ["rbxassetid://139319822015938"] = {name = "Sea Skeleton Panda", prices = {["default"] = 2.1, ["Fly"] = 65625, ["Ride"] = 22.32, ["Fly|Ride"] = 157.5, ["Neon"] = 5.75, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 217.89, ["Mega"] = 73.5, ["Mega|Fly"] = 786.19, ["Mega|Ride"] = 152.2, ["Mega|Fly|Ride"] = 423.07}},
    ["rbxassetid://104838807480936"] = {name = "Winter Fawn", prices = {["default"] = 6.57, ["Ride"] = 35.44, ["Fly|Ride"] = 282.39, ["Neon"] = 18.38, ["Neon|Ride"] = 116.82, ["Neon|Fly|Ride"] = 443.76, ["Mega"] = 118.37, ["Mega|Ride"] = 292.34, ["Mega|Fly|Ride"] = 372.74}},
    ["rbxassetid://100705885132301"] = {name = "Cabbit", prices = {["default"] = 861, ["Fly"] = 1229.82, ["Ride"] = 905.63, ["Fly|Ride"] = 943.69, ["Neon"] = 3290.15, ["Neon|Ride"] = 3384.41, ["Neon|Fly|Ride"] = 2716.88, ["Mega"] = 16203.26, ["Mega|Ride"] = 16015.6, ["Mega|Fly|Ride"] = 10368.75}},
    ["rbxassetid://12480406935"] = {name = "Binturong", prices = {["default"] = 42.97, ["Ride"] = 51.18, ["Neon"] = 224.58, ["Neon|Fly|Ride"] = 787.5, ["Mega"] = 763.88, ["Mega|Ride"] = 669.38, ["Mega|Fly|Ride"] = 980.44}},
    ["rbxassetid://73245262062822"] = {name = "Prism Snake", prices = {["default"] = 2.1, ["Ride"] = 16.16, ["Neon"] = 9.19, ["Neon|Fly|Ride"] = 178.66, ["Mega"] = 249.27, ["Mega|Ride"] = 281.34, ["Mega|Fly|Ride"] = 278.25}},
    ["rbxassetid://113717425344888"] = {name = "Magpie", prices = {["default"] = 2.1, ["Fly"] = 19.67, ["Neon"] = 3.24, ["Mega"] = 14.44, ["Mega|Ride"] = 37.07}},
    ["rbxassetid://10318105900"] = {name = "Purple Butterfly", prices = {["default"] = 94.95, ["Ride"] = 156.19, ["Fly|Ride"] = 309.08, ["Neon"] = 462.92, ["Neon|Ride"] = 557.38, ["Neon|Fly|Ride"] = 787.5, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 2424.09}},
    ["rbxassetid://95049698731940"] = {name = "Throwback Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15503941919"] = {name = "Arctic Hare", prices = {["default"] = 2.1, ["Ride"] = 55.01, ["Neon"] = 12.84, ["Neon|Ride"] = 90.57, ["Mega"] = 113.17, ["Mega|Ride"] = 147, ["Mega|Fly|Ride"] = 263.82}},
    ["rbxassetid://10274421272"] = {name = "Royal Corgi", prices = {["default"] = 99.93, ["Fly|Ride"] = 463.02, ["Neon"] = 590.63, ["Mega"] = 3017.44, ["Mega|Fly|Ride"] = 2284.48}},
    ["rbxassetid://13978968837"] = {name = "Bird of Paradise", prices = {["default"] = 2.57, ["Fly"] = 105, ["Fly|Ride"] = 113.17, ["Neon"] = 49.76, ["Neon|Ride"] = 262.33, ["Mega"] = 210, ["Mega|Ride"] = 323.65, ["Mega|Fly|Ride"] = 401.62}},
    ["rbxassetid://3261465850"] = {name = "Pink Cat", prices = {["default"] = 228.25, ["Ride"] = 262.5, ["Fly|Ride"] = 315, ["Neon"] = 1057.64, ["Neon|Ride"] = 1157.39, ["Neon|Fly|Ride"] = 786.19, ["Mega|Fly|Ride"] = 3134.25}},
    ["rbxassetid://8969010905"] = {name = "Red Fox", prices = {["default"] = 5.66, ["Fly"] = 19.05, ["Ride"] = 19.67, ["Fly|Ride"] = 63.48, ["Neon"] = 15.65, ["Neon|Ride"] = 40.21, ["Neon|Fly|Ride"] = 141.73, ["Mega"] = 282.82, ["Mega|Ride"] = 249.31, ["Mega|Fly|Ride"] = 349.35}},
    ["rbxassetid://3181728128"] = {name = "Red Panda", prices = {["default"] = 2.1, ["Fly"] = 24.43, ["Ride"] = 14.43, ["Fly|Ride"] = 32.82, ["Neon"] = 3.94, ["Neon|Fly"] = 28.56, ["Neon|Ride"] = 14.84, ["Neon|Fly|Ride"] = 45.93, ["Mega"] = 36.01, ["Mega|Fly"] = 42.32, ["Mega|Ride"] = 38.06, ["Mega|Fly|Ride"] = 99.48}},
    ["rbxassetid://13077769577"] = {name = "Pelican", prices = {["default"] = 859.69, ["Ride"] = 901.69, ["Fly|Ride"] = 905.61, ["Neon|Fly|Ride"] = 7574.44, ["Mega"] = 27498.2, ["Mega|Fly|Ride"] = 28203.63}},
    ["rbxassetid://115281603518501"] = {name = "DJ Snooze", prices = {["default"] = 5.1, ["Fly"] = 980.19, ["Ride"] = 36.69, ["Neon"] = 39.03, ["Neon|Ride"] = 91.88, ["Mega"] = 150.94, ["Mega|Ride"] = 201.21, ["Mega|Fly|Ride"] = 399.67}},
    ["rbxassetid://111847888001946"] = {name = "Choco Penguin", prices = {["default"] = 5.51, ["Fly"] = 39.38, ["Ride"] = 28.56, ["Fly|Ride"] = 62.66, ["Neon"] = 15.89, ["Neon|Fly"] = 126.93, ["Neon|Ride"] = 44.62, ["Neon|Fly|Ride"] = 124.82, ["Mega"] = 116.28, ["Mega|Fly"] = 220, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 196.67}},
    ["rbxassetid://4621220487"] = {name = "Panda", prices = {["default"] = 27.57, ["Fly"] = 28.61, ["Ride"] = 31.82, ["Fly|Ride"] = 68.35, ["Neon"] = 45.15, ["Neon|Ride"] = 128.63, ["Neon|Fly|Ride"] = 129.94, ["Mega"] = 1551.55, ["Mega|Ride"] = 1269.16, ["Mega|Fly|Ride"] = 589.32}},
    ["rbxassetid://12917347184"] = {name = "Flower Power Duckling", prices = {["default"] = 14.16, ["Fly"] = 62.42, ["Ride"] = 28.56, ["Fly|Ride"] = 72.19, ["Neon"] = 44.21, ["Neon|Fly"] = 70.88, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 138.9, ["Mega"] = 259.88, ["Mega|Ride"] = 460.69, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://93775555430694"] = {name = "Pumpkin Friend", prices = {["default"] = 20.25, ["Ride"] = 52.41, ["Fly|Ride"] = 635.25, ["Neon"] = 63.06, ["Neon|Ride"] = 80.39, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 364.49, ["Mega|Ride"] = 358.55, ["Mega|Fly|Ride"] = 480.17}},
    ["rbxassetid://83317902236850"] = {name = "Kakapo", prices = {["default"] = 2.1, ["Fly"] = 45.94, ["Ride"] = 104.99, ["Fly|Ride"] = 155.12, ["Neon"] = 2.1, ["Neon|Ride"] = 42.32, ["Mega"] = 16.02, ["Mega|Fly"] = 126.93, ["Mega|Ride"] = 89.25, ["Mega|Fly|Ride"] = 291.38}},
    ["rbxassetid://5862774043"] = {name = "Ghost Bunny", prices = {["default"] = 23.62, ["Fly"] = 49.88, ["Ride"] = 37.57, ["Fly|Ride"] = 65.63, ["Neon"] = 147.03, ["Neon|Fly"] = 309, ["Neon|Ride"] = 155.1, ["Neon|Fly|Ride"] = 210, ["Mega"] = 3384.41, ["Mega|Fly|Ride"] = 808.5}},
    ["rbxassetid://10639131895"] = {name = "Spider Crab", prices = {["default"] = 2.1, ["Fly"] = 751.26, ["Ride"] = 25.86, ["Fly|Ride"] = 99.44, ["Neon"] = 39.38, ["Neon|Ride"] = 141.73, ["Neon|Fly|Ride"] = 126.93, ["Mega"] = 211.54, ["Mega|Ride"] = 705.46}},
    ["rbxassetid://10193736072"] = {name = "Red Crowned Crane", prices = {["default"] = 2.63, ["Fly"] = 35.97, ["Ride"] = 17.75, ["Fly|Ride"] = 68.25, ["Neon"] = 62.51, ["Neon|Fly"] = 63.48, ["Neon|Ride"] = 64.32, ["Neon|Fly|Ride"] = 113.17, ["Mega"] = 1044.94, ["Mega|Ride"] = 226.63, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://13804047294"] = {name = "Arctic Tern", prices = {["default"] = 2.1, ["Ride"] = 61.69, ["Neon"] = 35.44, ["Mega"] = 136.5, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://14883937353"] = {name = "Ghost Dog", prices = {["default"] = 22.39, ["Fly"] = 262.5, ["Ride"] = 43.32, ["Fly|Ride"] = 528.83, ["Neon"] = 116.13, ["Neon|Ride"] = 108.81, ["Neon|Fly|Ride"] = 178.4, ["Mega"] = 1128.5, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 530.25}},
    ["rbxassetid://103241919688695"] = {name = "2025 Birthday Butterfly", prices = {["default"] = 3.93, ["Neon"] = 12.7, ["Neon|Ride"] = 78.75, ["Mega"] = 77.15, ["Mega|Fly|Ride"] = 309.9}},
    ["rbxassetid://86594144838863"] = {name = "Tree Frog", prices = {["default"] = 2.1, ["Ride"] = 27.15, ["Neon"] = 2.1, ["Neon|Ride"] = 31.24, ["Neon|Fly|Ride"] = 205.2, ["Mega"] = 11.82, ["Mega|Ride"] = 36.75, ["Mega|Fly|Ride"] = 198.65}},
    ["rbxassetid://99048375832409"] = {name = "Shih Tzu", prices = {["default"] = 2.1, ["Ride"] = 21.24, ["Neon"] = 2.1, ["Neon|Fly"] = 21.15, ["Neon|Ride"] = 22.02, ["Neon|Fly|Ride"] = 70.88, ["Mega"] = 13.1, ["Mega|Ride"] = 42.35, ["Mega|Fly|Ride"] = 93.82}},
    ["rbxassetid://6998403122"] = {name = "Kirin", prices = {["default"] = 2.1, ["Fly"] = 31.5, ["Ride"] = 18.1, ["Fly|Ride"] = 23.63, ["Neon"] = 4.19, ["Neon|Fly"] = 141.73, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 85.93, ["Mega|Fly"] = 155.1, ["Mega|Ride"] = 141.88, ["Mega|Fly|Ride"] = 168}},
    ["rbxassetid://15930472964"] = {name = "Gila Monster", prices = {["default"] = 2.1, ["Ride"] = 25.4, ["Fly|Ride"] = 5210.7, ["Neon"] = 15.64, ["Neon|Ride"] = 291.38, ["Mega"] = 141.2, ["Mega|Ride"] = 158.33}},
    ["rbxassetid://5721843144"] = {name = "Dilophosaurus", prices = {["default"] = 2.1, ["Fly"] = 13.11, ["Ride"] = 13.1, ["Fly|Ride"] = 41.99, ["Neon"] = 9.01, ["Neon|Ride"] = 30.11, ["Neon|Fly|Ride"] = 84.62, ["Mega"] = 215.25, ["Mega|Ride"] = 194.62, ["Mega|Fly|Ride"] = 224.23}},
    ["rbxassetid://109520235810036"] = {name = "Mini Schnauzer", prices = {["default"] = 76.18, ["Ride"] = 197.78, ["Fly|Ride"] = 394.02, ["Neon"] = 183.74, ["Neon|Ride"] = 353.27, ["Neon|Fly|Ride"] = 317.3, ["Mega"] = 564.78, ["Mega|Ride"] = 710.74, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://3181728229"] = {name = "Snow Cat", prices = {["default"] = 2.1, ["Fly"] = 25.91, ["Ride"] = 13.55, ["Fly|Ride"] = 32.82, ["Neon"] = 2.1, ["Neon|Fly"] = 14.44, ["Neon|Ride"] = 15.74, ["Neon|Fly|Ride"] = 31.26, ["Mega"] = 17.37, ["Mega|Fly"] = 42.32, ["Mega|Ride"] = 43.2, ["Mega|Fly|Ride"] = 78.75}},
    ["rbxassetid://4506925747"] = {name = "Wolf", prices = {["default"] = 6.49, ["Fly"] = 38.1, ["Ride"] = 21.92, ["Fly|Ride"] = 46.32, ["Neon"] = 35.37, ["Neon|Fly"] = 64.82, ["Neon|Ride"] = 38.21, ["Neon|Fly|Ride"] = 112.87, ["Mega"] = 262.5, ["Mega|Ride"] = 272.88, ["Mega|Fly|Ride"] = 272.99}},
    ["rbxassetid://5862774473"] = {name = "Albino Bat", prices = {["default"] = 6.57, ["Fly"] = 25.4, ["Ride"] = 18.38, ["Fly|Ride"] = 55.12, ["Neon"] = 82.21, ["Neon|Fly"] = 54.41, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 144.27, ["Mega"] = 853.13, ["Mega|Ride"] = 452.68, ["Mega|Fly|Ride"] = 309.75}},
    ["rbxassetid://14978701751"] = {name = "Scarecrow", prices = {["default"] = 2.1, ["Fly"] = 140.44, ["Neon"] = 12.96, ["Neon|Ride"] = 67.9, ["Mega"] = 197.78, ["Mega|Ride"] = 198.49}},
    ["rbxassetid://10235589000"] = {name = "Corgi", prices = {["default"] = 2.1, ["Fly"] = 28.56, ["Ride"] = 15.65, ["Fly|Ride"] = 45.94, ["Neon"] = 2.63, ["Neon|Fly"] = 60.9, ["Neon|Ride"] = 16.31, ["Neon|Fly|Ride"] = 50.78, ["Mega"] = 26.22, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 125.9}},
    ["rbxassetid://103710623311342"] = {name = "Ghost Chick", prices = {["default"] = 2.63, ["Ride"] = 26.17, ["Neon"] = 12.94, ["Neon|Ride"] = 46.56, ["Neon|Fly|Ride"] = 211.54, ["Mega"] = 108.81, ["Mega|Fly"] = 735, ["Mega|Ride"] = 141.73, ["Mega|Fly|Ride"] = 271.21}},
    ["rbxassetid://4440866423"] = {name = "Cow", prices = {["default"] = 883.55, ["Ride"] = 910.88, ["Fly|Ride"] = 963.38, ["Neon"] = 2961.35, ["Neon|Ride"] = 2229.94, ["Neon|Fly|Ride"] = 2164.31, ["Mega|Fly|Ride"] = 7349.79}},
    ["rbxassetid://15093139154"] = {name = "Slime", prices = {["default"] = 51.19, ["Ride"] = 85.32, ["Fly|Ride"] = 157.5, ["Neon"] = 249.61, ["Neon|Ride"] = 375.47, ["Neon|Fly|Ride"] = 410.38, ["Mega"] = 1050, ["Mega|Fly|Ride"] = 1128.5}},
    ["rbxassetid://82170828935980"] = {name = "Dracula Fish", prices = {["default"] = 2.1, ["Fly"] = 63.74, ["Ride"] = 68.39, ["Neon"] = 5.1, ["Neon|Ride"] = 74.62, ["Neon|Fly|Ride"] = 315, ["Mega"] = 56.44, ["Mega|Ride"] = 91.88}},
    ["rbxassetid://11109302289"] = {name = "Zombie Wolf", prices = {["default"] = 32.78, ["Ride"] = 46.31, ["Fly|Ride"] = 262.5, ["Neon"] = 123.84, ["Neon|Ride"] = 196.69, ["Neon|Fly|Ride"] = 296.15, ["Mega"] = 656.24, ["Mega|Ride"] = 965.63, ["Mega|Fly|Ride"] = 871.49}},
    ["rbxassetid://15369729071"] = {name = "Nutcracker Squirrel", prices = {["default"] = 3.93, ["Ride"] = 21, ["Neon"] = 41.77, ["Neon|Ride"] = 123.8, ["Neon|Fly|Ride"] = 231.49, ["Mega"] = 195.16, ["Mega|Fly|Ride"] = 423.07}},
    ["rbxassetid://9800792849"] = {name = "Goat", prices = {["default"] = 224.44, ["Fly"] = 926.04, ["Ride"] = 229.04, ["Fly|Ride"] = 361.56, ["Neon|Ride"] = 951.57, ["Neon|Fly|Ride"] = 1115.63, ["Mega|Fly|Ride"] = 4121.25}},
    ["rbxassetid://12509687499"] = {name = "Banded Palm Civet", prices = {["default"] = 2.1, ["Fly"] = 102.38, ["Ride"] = 22.32, ["Neon"] = 9.09, ["Mega"] = 113.17, ["Mega|Fly"] = 282.39}},
    ["rbxassetid://10381386150"] = {name = "Rhino Beetle", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Neon"] = 11.73, ["Neon|Ride"] = 65.63}},
    ["rbxassetid://130734656883878"] = {name = "Merry Mistletroll", prices = {["default"] = 19.05, ["Ride"] = 59.07, ["Fly|Ride"] = 211.54, ["Neon"] = 131.25, ["Neon|Ride"] = 224.23, ["Mega"] = 694.44, ["Mega|Ride"] = 603.75, ["Mega|Fly|Ride"] = 790.07}},
    ["rbxassetid://15923337068"] = {name = "Oryx", prices = {["default"] = 2.1, ["Ride"] = 17.84, ["Fly|Ride"] = 139.62, ["Neon"] = 52.5, ["Neon|Ride"] = 92.6, ["Mega"] = 226.34, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 423.07}},
    ["rbxassetid://6245080365"] = {name = "Ox", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 12.5, ["Fly|Ride"] = 32.82, ["Neon"] = 2.1, ["Neon|Fly"] = 31.2, ["Neon|Ride"] = 15.73, ["Neon|Fly|Ride"] = 33.13, ["Mega"] = 23.17, ["Mega|Fly"] = 55.13, ["Mega|Ride"] = 37.06, ["Mega|Fly|Ride"] = 69.47}},
    ["rbxassetid://13810870050"] = {name = "African Wild Dog", prices = {["default"] = 5811.6, ["Ride"] = 5865.22, ["Fly|Ride"] = 5643.75, ["Neon"] = 25382.97, ["Neon|Fly|Ride"] = 17718.75, ["Mega|Fly|Ride"] = 78969.53}},
    ["rbxassetid://12596400214"] = {name = "Goldfish", prices = {["default"] = 11.81, ["Ride"] = 41.08, ["Neon"] = 62.69, ["Neon|Ride"] = 59.07, ["Mega"] = 236.25, ["Mega|Ride"] = 309.75, ["Mega|Fly|Ride"] = 282.39}},
    ["rbxassetid://4736656915"] = {name = "Australian Kelpie", prices = {["default"] = 2.1, ["Fly"] = 27.51, ["Ride"] = 17.07, ["Fly|Ride"] = 35.43, ["Neon"] = 12.75, ["Neon|Fly"] = 46.31, ["Neon|Ride"] = 22.99, ["Neon|Fly|Ride"] = 71.76, ["Mega"] = 281.34, ["Mega|Ride"] = 170.63, ["Mega|Fly|Ride"] = 208.69}},
    ["rbxassetid://3743711305"] = {name = "Crocodile", prices = {["default"] = 393.75, ["Fly"] = 840, ["Ride"] = 419.66, ["Fly|Ride"] = 479.07, ["Neon"] = 3281.25, ["Neon|Ride"] = 1269.16, ["Neon|Fly|Ride"] = 1260, ["Mega|Fly|Ride"] = 5503.15}},
    ["rbxassetid://74373220330198"] = {name = "Officer Gibbon", prices = {["default"] = 5.25, ["Ride"] = 30.19, ["Neon"] = 15.88, ["Neon|Ride"] = 291.38, ["Neon|Fly|Ride"] = 282.39, ["Mega"] = 129.94, ["Mega|Ride"] = 564.78, ["Mega|Fly|Ride"] = 582.75}},
    ["rbxassetid://18508184138"] = {name = "Peregrine Falcon", prices = {["default"] = 4.2, ["Fly"] = 31.5, ["Ride"] = 42.32, ["Neon"] = 32.82, ["Neon|Ride"] = 281.34, ["Neon|Fly|Ride"] = 277.78, ["Mega"] = 309.03, ["Mega|Ride"] = 360.94, ["Mega|Fly|Ride"] = 1543.96}},
    ["rbxassetid://92389214029179"] = {name = "Kaijunior", prices = {["default"] = 2.1, ["Fly"] = 39.29, ["Ride"] = 21.16, ["Neon"] = 7.87, ["Neon|Ride"] = 28.56, ["Neon|Fly|Ride"] = 75.1, ["Mega"] = 35.83, ["Mega|Ride"] = 84.71, ["Mega|Fly|Ride"] = 225.21}},
    ["rbxassetid://3409443986"] = {name = "Flamingo", prices = {["default"] = 553.88, ["Ride"] = 590.62, ["Fly|Ride"] = 590.63, ["Neon"] = 3860.37, ["Neon|Fly|Ride"] = 2165.63, ["Mega|Fly|Ride"] = 8751.75}},
    ["rbxassetid://126933432685319"] = {name = "Cattuccino", prices = {["default"] = 4.24, ["Ride"] = 57.94, ["Neon"] = 15.73, ["Neon|Ride"] = 81.38, ["Neon|Fly|Ride"] = 317.3, ["Mega"] = 99.65, ["Mega|Ride"] = 185.91, ["Mega|Fly|Ride"] = 238.51}},
    ["rbxassetid://11631390464"] = {name = "Ermine", prices = {["default"] = 7.49, ["Fly"] = 236.25, ["Ride"] = 38.1, ["Fly|Ride"] = 138.92, ["Neon"] = 36, ["Neon|Ride"] = 55, ["Neon|Fly|Ride"] = 198.19, ["Mega"] = 156.19, ["Mega|Fly"] = 367, ["Mega|Ride"] = 205.42, ["Mega|Fly|Ride"] = 322.88}},
    ["rbxassetid://4708551221"] = {name = "Emu", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 18.5, ["Fly|Ride"] = 34.13, ["Neon"] = 11.54, ["Neon|Fly"] = 42.32, ["Neon|Ride"] = 28.56, ["Neon|Fly|Ride"] = 74.09, ["Mega"] = 115.33, ["Mega|Fly"] = 226.34, ["Mega|Ride"] = 96.26, ["Mega|Fly|Ride"] = 194.45}},
    ["rbxassetid://16088266364"] = {name = "Burning Bunny", prices = {["default"] = 22.31, ["Ride"] = 53.85, ["Fly|Ride"] = 211.54, ["Neon"] = 104.99, ["Neon|Fly|Ride"] = 309.03, ["Mega"] = 315.19, ["Mega|Ride"] = 409.32, ["Mega|Fly|Ride"] = 380.76}},
    ["rbxassetid://80832101513100"] = {name = "2026 Birthday Butterfly", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Neon|Fly|Ride"] = 2025.42, ["Mega"] = 25.32, ["Mega|Fly"] = 88.86, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 207.24}},
    ["rbxassetid://14639007389"] = {name = "Caterpillar", prices = {["default"] = 353.64, ["Ride"] = 354.37, ["Fly|Ride"] = 423.07, ["Neon"] = 2966.25, ["Neon|Ride"] = 1649.9, ["Neon|Fly|Ride"] = 2362.49, ["Mega|Ride"] = 9027.54, ["Mega|Fly|Ride"] = 7350}},
    ["rbxassetid://82920146813845"] = {name = "Little Lamb", prices = {["default"] = 2.1, ["Ride"] = 49.85, ["Neon"] = 7.88, ["Neon|Ride"] = 43.3, ["Neon|Fly|Ride"] = 141.73, ["Mega"] = 82.69, ["Mega|Ride"] = 139.76, ["Mega|Fly|Ride"] = 262.4}},
    ["rbxassetid://96424154406922"] = {name = "Crimson Cape", prices = {["default"] = 2.1, ["Ride"] = 28.56, ["Neon"] = 3.94, ["Neon|Fly"] = 113.17, ["Neon|Ride"] = 28.65, ["Mega"] = 32.82, ["Mega|Ride"] = 155.19, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://109008428989602"] = {name = "Pangolin", prices = {["default"] = 2.1, ["Ride"] = 52.5, ["Neon"] = 3.87, ["Neon|Ride"] = 62.85, ["Mega"] = 28.77, ["Mega|Fly"] = 156.54, ["Mega|Ride"] = 141.73, ["Mega|Fly|Ride"] = 225.81}},
    ["rbxassetid://16722909218"] = {name = "Floral Eggy", prices = {["default"] = 3.94, ["Ride"] = 23.28, ["Fly|Ride"] = 105.77, ["Neon"] = 7.65, ["Mega"] = 126.93, ["Mega|Ride"] = 125.87}},
    ["rbxassetid://76735046136809"] = {name = "Frostbite Cub", prices = {["default"] = 26.75, ["Ride"] = 62.99, ["Fly|Ride"] = 156.19, ["Neon"] = 97.32, ["Neon|Ride"] = 213.29, ["Neon|Fly|Ride"] = 367, ["Mega"] = 601.13, ["Mega|Ride"] = 521.07, ["Mega|Fly|Ride"] = 557.82}},
    ["rbxassetid://15684947715"] = {name = "Quokka", prices = {["default"] = 20.89, ["Ride"] = 65.63, ["Fly|Ride"] = 71.16, ["Neon"] = 92.61, ["Neon|Ride"] = 104.9, ["Neon|Fly|Ride"] = 282.39, ["Mega"] = 463, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 488.22}},
    ["rbxassetid://5721843001"] = {name = "Deinonychus", prices = {["default"] = 2.1, ["Fly"] = 15.88, ["Ride"] = 12.79, ["Fly|Ride"] = 42, ["Neon"] = 19.57, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 24.7, ["Neon|Fly|Ride"] = 55.13, ["Mega"] = 224.55, ["Mega|Ride"] = 211.54, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://16999461770"] = {name = "Inmate Capuchin Monkey", prices = {["default"] = 7.54, ["Ride"] = 17.41, ["Neon"] = 283.42, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 367.5, ["Mega"] = 281.34, ["Mega|Ride"] = 367, ["Mega|Fly|Ride"] = 987.84}},
    ["rbxassetid://119664699815373"] = {name = "Frozen Penguin", prices = {["default"] = 2.1, ["Fly"] = 35.97, ["Ride"] = 28.29, ["Fly|Ride"] = 115.48, ["Neon"] = 7.82, ["Neon|Ride"] = 40.21, ["Neon|Fly|Ride"] = 141.73, ["Mega"] = 63, ["Mega|Ride"] = 88.86, ["Mega|Fly|Ride"] = 141.75}},
    ["rbxassetid://5067924307"] = {name = "Business Monkey", prices = {["default"] = 19.69, ["Fly"] = 65.63, ["Ride"] = 27.33, ["Fly|Ride"] = 62.79, ["Neon"] = 131.25, ["Neon|Ride"] = 423.07, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 950.82, ["Mega|Ride"] = 925.92, ["Mega|Fly|Ride"] = 688.28}},
    ["rbxassetid://126192643157832"] = {name = "Manta Ray", prices = {["default"] = 41.99, ["Fly"] = 874.13, ["Ride"] = 66.94, ["Neon"] = 141.65, ["Mega|Ride"] = 422.01, ["Mega|Fly|Ride"] = 761.51}},
    ["rbxassetid://4440866911"] = {name = "Silly Duck", prices = {["default"] = 43.3, ["Fly"] = 115.49, ["Ride"] = 55.04, ["Fly|Ride"] = 140.05, ["Neon"] = 297.88, ["Neon|Fly"] = 405.05, ["Neon|Ride"] = 265.13, ["Neon|Fly|Ride"] = 393.75, ["Mega|Ride"] = 1374.01, ["Mega|Fly|Ride"] = 879.38}},
    ["rbxassetid://110544962124445"] = {name = "Cake Friend", prices = {["default"] = 52.49, ["Fly"] = 84.63, ["Ride"] = 81.29, ["Fly|Ride"] = 91.88, ["Neon"] = 170.46, ["Neon|Ride"] = 237.57, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 540.51, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 602.44}},
    ["rbxassetid://16127157068"] = {name = "Rice Cake Rabbit", prices = {["default"] = 15.75, ["Ride"] = 77.86, ["Fly|Ride"] = 115.78, ["Neon"] = 83.91, ["Neon|Ride"] = 140.99, ["Mega"] = 1050, ["Mega|Ride"] = 523.69, ["Mega|Fly|Ride"] = 640.94}},
    ["rbxassetid://7734900613"] = {name = "Halloween Evil Dachshund", prices = {["default"] = 6.56, ["Fly"] = 70.89, ["Ride"] = 18.38, ["Fly|Ride"] = 43.22, ["Neon"] = 45.94, ["Neon|Fly"] = 420, ["Neon|Ride"] = 57.38, ["Neon|Fly|Ride"] = 118.11, ["Mega"] = 466.44, ["Mega|Ride"] = 339.92, ["Mega|Fly|Ride"] = 388.39}},
    ["rbxassetid://9664282145"] = {name = "Robot", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 13, ["Fly|Ride"] = 21.98, ["Neon"] = 3.89, ["Neon|Ride"] = 41.68, ["Neon|Fly|Ride"] = 85.32, ["Mega"] = 36.2, ["Mega|Fly"] = 141.73, ["Mega|Ride"] = 83.01, ["Mega|Fly|Ride"] = 141.73}},
    ["rbxassetid://3261465791"] = {name = "Pink Egg", prices = {["default"] = 1162.48}},
    ["rbxassetid://126725051633301"] = {name = "Headless Horse", prices = {["default"] = 22.15, ["Ride"] = 63, ["Fly|Ride"] = 104.72, ["Neon"] = 98.44, ["Neon|Ride"] = 140.44, ["Neon|Fly|Ride"] = 108.81, ["Mega"] = 528.83, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 1551.55}},
    ["rbxassetid://88554799028713"] = {name = "Sneak Weasel", prices = {["default"] = 2.1, ["Ride"] = 55.86, ["Neon"] = 2.63, ["Neon|Ride"] = 59.24, ["Neon|Fly|Ride"] = 292.58, ["Mega"] = 24.94, ["Mega|Ride"] = 55.11, ["Mega|Fly|Ride"] = 112.12}},
    ["rbxassetid://14639008203"] = {name = "English Sheepdog", prices = {["default"] = 24.94, ["Ride"] = 64.32, ["Fly|Ride"] = 283.18, ["Neon"] = 91.88, ["Neon|Fly"] = 170.63, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 450.56, ["Mega"] = 711.38, ["Mega|Ride"] = 548.62, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://133131190079833"] = {name = "Oakee", prices = {["default"] = 2.1, ["Ride"] = 21, ["Neon"] = 2.1, ["Mega"] = 24.34}},
    ["rbxassetid://79856043024325"] = {name = "Chestnut Glyptodon", prices = {["default"] = 2.1, ["Neon"] = 4.5, ["Mega"] = 23.24, ["Mega|Ride"] = 104.72, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://12720028898"] = {name = "Hare", prices = {["default"] = 101.07, ["Ride"] = 131.25, ["Fly|Ride"] = 185.1, ["Neon"] = 525, ["Neon|Ride"] = 543.75, ["Neon|Fly|Ride"] = 632.35, ["Mega|Ride"] = 2299.28, ["Mega|Fly|Ride"] = 1968.74}},
    ["rbxassetid://16897788024"] = {name = "Capuchin Monkey", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 14, ["Fly|Ride"] = 155.12, ["Neon"] = 6.97, ["Neon|Ride"] = 42.32, ["Neon|Fly|Ride"] = 141.73, ["Mega"] = 60.31, ["Mega|Ride"] = 84.63, ["Mega|Fly|Ride"] = 211.54}},
    ["rbxassetid://121639546210522"] = {name = "Amber Butterfly", prices = {["default"] = 2.1, ["Fly"] = 21.16, ["Fly|Ride"] = 86.63, ["Neon"] = 3.93, ["Neon|Ride"] = 28.23, ["Neon|Fly|Ride"] = 105.77, ["Mega"] = 30.06, ["Mega|Ride"] = 123.85, ["Mega|Fly|Ride"] = 167.11}},
    ["rbxassetid://79005166120532"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 31.27, ["Neon"] = 2.37, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 13.13, ["Mega"] = 26.08, ["Mega|Ride"] = 74.72}},
    ["rbxassetid://138741319376538"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Ride"] = 15.88, ["Neon"] = 4.29, ["Neon|Ride"] = 20.99, ["Mega"] = 36.11, ["Mega|Ride"] = 93.18}},
    ["rbxassetid://133558151150234"] = {name = "Black Widow", prices = {["default"] = 28.88, ["Ride"] = 51.19, ["Fly|Ride"] = 525, ["Neon"] = 258.07, ["Neon|Ride"] = 406.88, ["Neon|Fly|Ride"] = 695.63, ["Mega"] = 1388.86, ["Mega|Ride"] = 1118.98, ["Mega|Fly|Ride"] = 1443.75}},
    ["rbxassetid://122945704087152"] = {name = "Chilling Spider", prices = {["default"] = 2.63, ["Ride"] = 129.31, ["Neon"] = 20.1, ["Neon|Ride"] = 108.81, ["Neon|Fly|Ride"] = 211.54, ["Mega"] = 196.88, ["Mega|Ride"] = 261.85, ["Mega|Fly|Ride"] = 312.01}},
    ["rbxassetid://1373237029"] = {name = "Big Head Potion", prices = {["default"] = 1.74}},
    ["rbxassetid://2657668946"] = {name = "Cure All Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://1373237971"] = {name = "Grow Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4315743582"] = {name = "Honey Badger", prices = {["default"] = 341.25, ["Ride"] = 360.94, ["Fly|Ride"] = 401.68, ["Neon"] = 1312.5, ["Neon|Ride"] = 1195.14, ["Neon|Fly|Ride"] = 1388.86, ["Mega|Fly|Ride"] = 3148.69}},
    ["rbxassetid://1373208271"] = {name = "Hyperspeed Potion", prices = {["default"] = 1.74}},
    ["rbxassetid://4047157976"] = {name = "Fly Potion", prices = {["default"] = 61.69}},
    ["rbxassetid://3342628435"] = {name = "Ride Potion", prices = {["default"] = 36.71}},
    ["rbxassetid://1509389697"] = {name = "Adopt Me Boy Scooter", prices = {["default"] = 11.82}},
    ["rbxassetid://1509384540"] = {name = "Adopt Me Girl Scooter", prices = {["default"] = 11.82}},
    ["rbxassetid://1256627798"] = {name = "Adopt Me Snowboard 1", prices = {["default"] = 526.32}},
    ["rbxassetid://1256627585"] = {name = "Adopt Me Snowboard 2", prices = {["default"] = 39.38}},
    ["rbxassetid://2782643682"] = {name = "Axel", prices = {["default"] = 17.38}},
    ["rbxassetid://3009779146"] = {name = "Banana Car", prices = {["default"] = 3.94}},
    ["rbxassetid://1306904296"] = {name = "Bathtub", prices = {["default"] = 216.56}},
    ["rbxassetid://1307341557"] = {name = "Bethink Skateboard", prices = {["default"] = 14.9}},
    ["rbxassetid://908269395"] = {name = "Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://1509319125"] = {name = "Black Scooter", prices = {["default"] = 62.48}},
    ["rbxassetid://1306898658"] = {name = "Black Skateboard", prices = {["default"] = 7.88}},
    ["rbxassetid://1256625297"] = {name = "Black Snowboard", prices = {["default"] = 7.66}},
    ["rbxassetid://1266478264"] = {name = "Blue Neon Snowboard", prices = {["default"] = 236.25}},
    ["rbxassetid://4800244517"] = {name = "Blue Rider", prices = {["default"] = 2.1}},
    ["rbxassetid://1509318734"] = {name = "Blue Scooter", prices = {["default"] = 5.25}},
    ["rbxassetid://1306898360"] = {name = "Blue Skateboard", prices = {["default"] = 9.3}},
    ["rbxassetid://1256625905"] = {name = "Blue Snowboard", prices = {["default"] = 544.67}},
    ["rbxassetid://7165481985"] = {name = "Bubble Car", prices = {["default"] = 5.08}},
    ["rbxassetid://12115176522"] = {name = "Toxic Barrel", prices = {["default"] = 12.99}},
    ["rbxassetid://2657667116"] = {name = "Bunny Carriage", prices = {["default"] = 719.25}},
    ["rbxassetid://6475610034"] = {name = "Butterfly Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264167"] = {name = "Camper Van", prices = {["default"] = 2.1}},
    ["rbxassetid://2758237053"] = {name = "Car", prices = {["default"] = 2.1}},
    ["rbxassetid://14465252948"] = {name = "Super Jetpack", prices = {["default"] = 740.4}},
    ["rbxassetid://4754697599"] = {name = "Choo Choo Train", prices = {["default"] = 14.32}},
    ["rbxassetid://2408035766"] = {name = "Cloud", prices = {["default"] = 1353.19}},
    ["rbxassetid://5057099424"] = {name = "Clown Car", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099515"] = {name = "Clown Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2860616529"] = {name = "Convertible", prices = {["default"] = 160.12}},
    ["rbxassetid://4470750671"] = {name = "Cookie Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8203695278"] = {name = "Snowmobile", prices = {["default"] = 15.65}},
    ["rbxassetid://8243269978"] = {name = "Zamboni", prices = {["default"] = 2.1}},
    ["rbxassetid://1509385561"] = {name = "Cupcake Scooter", prices = {["default"] = 11.71}},
    ["rbxassetid://4822522305"] = {name = "Daisy Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8517689681"] = {name = "Landsailer", prices = {["default"] = 2.1}},
    ["rbxassetid://8566306089"] = {name = "Trireme", prices = {["default"] = 2.1}},
    ["rbxassetid://6504033614"] = {name = "Dino Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://1512774745"] = {name = "Doge Scooter", prices = {["default"] = 7.87}},
    ["rbxassetid://1307341942"] = {name = "Doge Skateboard", prices = {["default"] = 28.88}},
    ["rbxassetid://3486906742"] = {name = "Dogmobile", prices = {["default"] = 45.94}},
    ["rbxassetid://2880427418"] = {name = "Donut Cycle", prices = {["default"] = 11.7}},
    ["rbxassetid://3486907843"] = {name = "Donut Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2782643731"] = {name = "Douglas", prices = {["default"] = 8.92}},
    ["rbxassetid://1509391407"] = {name = "Duck Scooter", prices = {["default"] = 14.31}},
    ["rbxassetid://9291032374"] = {name = "Egg Delivery Machine", prices = {["default"] = 3.78}},
    ["rbxassetid://1509377123"] = {name = "Emoji Scooter", prices = {["default"] = 14.39}},
    ["rbxassetid://9973767611"] = {name = "Harvest Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://9973768669"] = {name = "Tractor", prices = {["default"] = 2.1}},
    ["rbxassetid://1307341332"] = {name = "Fidget Skateboard", prices = {["default"] = 6.57}},
    ["rbxassetid://1306904101"] = {name = "Fissy Skateboard", prices = {["default"] = 20.98}},
    ["rbxassetid://4823285384"] = {name = "Flower Wagon", prices = {["default"] = 8.48}},
    ["rbxassetid://7475653998"] = {name = "Fossil Paw Helicopter", prices = {["default"] = 2.1}},
    ["rbxassetid://9406027381"] = {name = "Starter Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://6475609765"] = {name = "Futuristic Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291832"] = {name = "Ghost Vehicle", prices = {["default"] = 1974}},
    ["rbxassetid://10905638416"] = {name = "Ancient Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760422"] = {name = "Bat Face Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://10919870588"] = {name = "Dapper Friend Carrier", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760559"] = {name = "Dirt Bike Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10967588257"] = {name = "Hot Tub Muscle Car", prices = {["default"] = 32.82}},
    ["rbxassetid://10905207734"] = {name = "Soapy Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9037078630"] = {name = "Horse And Carriage", prices = {["default"] = 297.24}},
    ["rbxassetid://10913434990"] = {name = "Unstable Triangle Car", prices = {["default"] = 3.52}},
    ["rbxassetid://8979306571"] = {name = "Wizard Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1512770654"] = {name = "Glass Scooter", prices = {["default"] = 7.87}},
    ["rbxassetid://1306903971"] = {name = "Glass Skateboard", prices = {["default"] = 6.57}},
    ["rbxassetid://1256627375"] = {name = "Glass Snowboard", prices = {["default"] = 138.5}},
    ["rbxassetid://1064481531"] = {name = "GoKart", prices = {["default"] = 144.35}},
    ["rbxassetid://1509326491"] = {name = "Gold Scooter", prices = {["default"] = 10.5}},
    ["rbxassetid://1306902802"] = {name = "Gold Skateboard", prices = {["default"] = 7.87}},
    ["rbxassetid://1265129435"] = {name = "Gold Snowboard", prices = {["default"] = 704.48}},
    ["rbxassetid://12519249137"] = {name = "Bumper Car", prices = {["default"] = 2.1}},
    ["rbxassetid://12519249424"] = {name = "Circus Ball Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265134428"] = {name = "Green Neon Snowboard", prices = {["default"] = 170.62}},
    ["rbxassetid://7839195952"] = {name = "Halloween Black Ponycycle", prices = {["default"] = 18.27}},
    ["rbxassetid://11119263404"] = {name = "Headless Horseman's Biplane", prices = {["default"] = 3.93}},
    ["rbxassetid://10920073281"] = {name = "Throwing Knife Target", prices = {["default"] = 2.1}},
    ["rbxassetid://10920073157"] = {name = "Shadow Rider", prices = {["default"] = 14.44}},
    ["rbxassetid://11125166616"] = {name = "Unicorn Zombie Ponycycle", prices = {["default"] = 7.88}},
    ["rbxassetid://2848331544"] = {name = "Heart Hoverboard", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670919"] = {name = "Horse Cycle", prices = {["default"] = 118.13}},
    ["rbxassetid://3163531592"] = {name = "Traveling House", prices = {["default"] = 14.44}},
    ["rbxassetid://4382798606"] = {name = "Hoverboard", prices = {["default"] = 15.75}},
    ["rbxassetid://6475613264"] = {name = "Hovercar", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807001"] = {name = "Human Bubble", prices = {["default"] = 1.74}},
    ["rbxassetid://4588192578"] = {name = "Ice Cream Truck", prices = {["default"] = 16.04}},
    ["rbxassetid://4470749585"] = {name = "Ice Queen Sleigh", prices = {["default"] = 2.1}},
    ["rbxassetid://1509333762"] = {name = "Ice Scooter", prices = {["default"] = 8.55}},
    ["rbxassetid://6504033516"] = {name = "Imagination Box", prices = {["default"] = 3.94}},
    ["rbxassetid://10619155042"] = {name = "Street Racer", prices = {["default"] = 9.49}},
    ["rbxassetid://2749267159"] = {name = "Limo", prices = {["default"] = 2.1}},
    ["rbxassetid://8665606953"] = {name = "Dragon Train", prices = {["default"] = 120.12}},
    ["rbxassetid://11758583286"] = {name = "Crescent Moon Car", prices = {["default"] = 113.39}},
    ["rbxassetid://6276452323"] = {name = "Lunar Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://7165482478"] = {name = "Magical Girl Car", prices = {["default"] = 17.38}},
    ["rbxassetid://7368045552"] = {name = "Magical Princess Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1306902978"] = {name = "Melon Skateboard", prices = {["default"] = 11.38}},
    ["rbxassetid://3009779540"] = {name = "Monocycle", prices = {["default"] = 23.18}},
    ["rbxassetid://1512742703"] = {name = "Mono-Moped", prices = {["default"] = 52.5}},
    ["rbxassetid://2758236960"] = {name = "Moped", prices = {["default"] = 14.44}},
    ["rbxassetid://2758237011"] = {name = "Motorcycle", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264226"] = {name = "Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://1509342852"] = {name = "Neon Black Scooter", prices = {["default"] = 21995.93}},
    ["rbxassetid://1306911569"] = {name = "Neon Black Skateboard", prices = {["default"] = 91.83}},
    ["rbxassetid://1509338320"] = {name = "Neon Blue Scooter", prices = {["default"] = 63.63}},
    ["rbxassetid://1306907175"] = {name = "Neon Blue Skateboard", prices = {["default"] = 26.24}},
    ["rbxassetid://1509342200"] = {name = "Neon Green Scooter", prices = {["default"] = 26.23}},
    ["rbxassetid://1306907671"] = {name = "Neon Green Skateboard", prices = {["default"] = 18.38}},
    ["rbxassetid://1509338451"] = {name = "Neon Orange Scooter", prices = {["default"] = 18.38}},
    ["rbxassetid://1306907450"] = {name = "Neon Orange Skateboard", prices = {["default"] = 28.88}},
    ["rbxassetid://1509339156"] = {name = "Neon Pink Scooter", prices = {["default"] = 64.22}},
    ["rbxassetid://1306911771"] = {name = "Neon Pink Skateboard", prices = {["default"] = 91.88}},
    ["rbxassetid://1509341495"] = {name = "Neon Red Scooter", prices = {["default"] = 23.63}},
    ["rbxassetid://1306907886"] = {name = "Neon Red Skateboard", prices = {["default"] = 15.73}},
    ["rbxassetid://1256625563"] = {name = "Orange Neon Snowboard", prices = {["default"] = 26.25}},
    ["rbxassetid://1509340494"] = {name = "Neon White Scooter", prices = {["default"] = 21}},
    ["rbxassetid://1309919907"] = {name = "Neon White Skateboard", prices = {["default"] = 26.25}},
    ["rbxassetid://2860616613"] = {name = "Offroader", prices = {["default"] = 2.1}},
    ["rbxassetid://1265130049"] = {name = "Pink Neon Snowboard", prices = {["default"] = 236.25}},
    ["rbxassetid://1509329807"] = {name = "Pink Scooter", prices = {["default"] = 4.87}},
    ["rbxassetid://1306898507"] = {name = "Pink Skateboard", prices = {["default"] = 3.92}},
    ["rbxassetid://4361545125"] = {name = "Pizza Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://7368040075"] = {name = "Plant Powered Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9837424665"] = {name = "Rainbow Trail Magic Carpet", prices = {["default"] = 2.63}},
    ["rbxassetid://2854601262"] = {name = "Prince Carriage", prices = {["default"] = 3.93}},
    ["rbxassetid://2854601314"] = {name = "Princess Carriage", prices = {["default"] = 20.97}},
    ["rbxassetid://4115248893"] = {name = "Pumpkin Carriage", prices = {["default"] = 40.57}},
    ["rbxassetid://7475654312"] = {name = "Racing Monoplane", prices = {["default"] = 2.1}},
    ["rbxassetid://10967874847"] = {name = "Galleon", prices = {["default"] = 2.1}},
    ["rbxassetid://10967808228"] = {name = "Old Sail Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992442"] = {name = "RGB Monster Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992324"] = {name = "RGB UFO", prices = {["default"] = 2.61}},
    ["rbxassetid://5882026006"] = {name = "Ribcage Carriage", prices = {["default"] = 7.88}},
    ["rbxassetid://1265128894"] = {name = "Roblox Snowboard", prices = {["default"] = 705.54}},
    ["rbxassetid://4797807111"] = {name = "Rocket Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://7368052482"] = {name = "Rocket Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://1257419042"] = {name = "Rocket Sled", prices = {["default"] = 1235.26}},
    ["rbxassetid://4564588042"] = {name = "Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601162"] = {name = "Royal Carriage", prices = {["default"] = 7.85}},
    ["rbxassetid://13741294258"] = {name = "Giant Cheetah Mount", prices = {["default"] = 538.07}},
    ["rbxassetid://4470749525"] = {name = "Santa's Sleigh", prices = {["default"] = 37.48}},
    ["rbxassetid://4470749209"] = {name = "Sled", prices = {["default"] = 2.1}},
    ["rbxassetid://9342853829"] = {name = "Snow Plow", prices = {["default"] = 2.1}},
    ["rbxassetid://9343367876"] = {name = "Tundra Exploration Machine", prices = {["default"] = 2.1}},
    ["rbxassetid://1265142495"] = {name = "Snow Snowboard", prices = {["default"] = 236.25}},
    ["rbxassetid://7165482648"] = {name = "Speedboat", prices = {["default"] = 2.1}},
    ["rbxassetid://12719600101"] = {name = "Daisymobile", prices = {["default"] = 35.33}},
    ["rbxassetid://12792507038"] = {name = "Flower Truck", prices = {["default"] = 231.55}},
    ["rbxassetid://12996592162"] = {name = "Lavender Teapot Carriage", prices = {["default"] = 19.55}},
    ["rbxassetid://12917527253"] = {name = "Rabbit Helicopter", prices = {["default"] = 32.65}},
    ["rbxassetid://12996592079"] = {name = "Rose Petal Carriage", prices = {["default"] = 82.66}},
    ["rbxassetid://12996592010"] = {name = "Royal Crown Carriage", prices = {["default"] = 23.6}},
    ["rbxassetid://6504033423"] = {name = "Squirrel Car", prices = {["default"] = 7.88}},
    ["rbxassetid://6798176757"] = {name = "Standard Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://6797010981"] = {name = "Standard Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10224002323"] = {name = "Emperor's Chariot", prices = {["default"] = 10.59}},
    ["rbxassetid://10202931873"] = {name = "Orchid Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://10202932215"] = {name = "Hovercraft", prices = {["default"] = 2.1}},
    ["rbxassetid://10224209770"] = {name = "Planetary Core Car", prices = {["default"] = 2.1}},
    ["rbxassetid://10203332627"] = {name = "Medieval Wagon", prices = {["default"] = 2.1}},
    ["rbxassetid://13607580379"] = {name = "Beach Buggy", prices = {["default"] = 6.38}},
    ["rbxassetid://13683681091"] = {name = "Beachgoer", prices = {["default"] = 6.38}},
    ["rbxassetid://3579315827"] = {name = "Surfboard", prices = {["default"] = 2.1}},
    ["rbxassetid://3186425945"] = {name = "SUV", prices = {["default"] = 2.63}},
    ["rbxassetid://1614139188"] = {name = "Multi-Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8727492188"] = {name = "Black Cab", prices = {["default"] = 3.94}},
    ["rbxassetid://8727477150"] = {name = "Yellow Taxi Cab", prices = {["default"] = 11.54}},
    ["rbxassetid://2783002443"] = {name = "Tiffany", prices = {["default"] = 19.04}},
    ["rbxassetid://3206264796"] = {name = "Tiny Convertible", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671636"] = {name = "Unicorn Cycle", prices = {["default"] = 190.32}},
    ["rbxassetid://3142180107"] = {name = "Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231299"] = {name = "Bicycle", prices = {["default"] = 1.74}},
    ["rbxassetid://9108506670"] = {name = "Family Car", prices = {["default"] = 2.1}},
    ["rbxassetid://8925104785"] = {name = "Gyrocopter", prices = {["default"] = 31.23}},
    ["rbxassetid://8859231666"] = {name = "Classic Helicopter", prices = {["default"] = 2.1}},
    ["rbxassetid://8860682054"] = {name = "Classic Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231811"] = {name = "Motorbike", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506795"] = {name = "Off-Road Car", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506884"] = {name = "Open Top Speeder", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231943"] = {name = "Classic Airplane", prices = {["default"] = 2.1}},
    ["rbxassetid://9108507006"] = {name = "Sports Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8859232022"] = {name = "Tandem Bicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265135075"] = {name = "White Neon Snowboard", prices = {["default"] = 1048.69}},
    ["rbxassetid://1509328859"] = {name = "White Scooter", prices = {["default"] = 7.86}},
    ["rbxassetid://1306898856"] = {name = "White Skateboard", prices = {["default"] = 4.86}},
    ["rbxassetid://1256624956"] = {name = "White Snowboard", prices = {["default"] = 10.48}},
    ["rbxassetid://7165482807"] = {name = "Wing Trunk Car", prices = {["default"] = 14.44}},
    ["rbxassetid://8080952782"] = {name = "Festive Deliveries Present Truck", prices = {["default"] = 78.75}},
    ["rbxassetid://8190703270"] = {name = "Festive Deliveries Sleigh", prices = {["default"] = 11.46}},
    ["rbxassetid://7975097837"] = {name = "Festive Ice Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://8190703329"] = {name = "Toy Rescue Helicopter", prices = {["default"] = 7.87}},
    ["rbxassetid://11697121962"] = {name = "Candy Snowmobile", prices = {["default"] = 9.08}},
    ["rbxassetid://11574949668"] = {name = "Giant Snowball", prices = {["default"] = 14.44}},
    ["rbxassetid://11764928443"] = {name = "Gingerbread Sleigh", prices = {["default"] = 100.62}},
    ["rbxassetid://11706055135"] = {name = "Husky Sled", prices = {["default"] = 27.57}},
    ["rbxassetid://11466900358"] = {name = "Icebreaker Ship", prices = {["default"] = 2.1}},
    ["rbxassetid://11768005537"] = {name = "Ice Plane", prices = {["default"] = 10.47}},
    ["rbxassetid://11706157454"] = {name = "Snowblower Toboggan", prices = {["default"] = 5.91}},
    ["rbxassetid://11582939967"] = {name = "Strawberry Shortcake Skates", prices = {["default"] = 10.5}},
    ["rbxassetid://11582928541"] = {name = "Strawberry Shortcake Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807321"] = {name = "Witch's Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1509321524"] = {name = "Wood Scooter", prices = {["default"] = 6.14}},
    ["rbxassetid://1306899055"] = {name = "Wood Skateboard", prices = {["default"] = 6.57}},
    ["rbxassetid://4361544852"] = {name = "Airplane Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4797806115"] = {name = "Angelic Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671618"] = {name = "Anna Rattle", prices = {["default"] = 3.42}},
    ["rbxassetid://4712355837"] = {name = "Astro Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4115251996"] = {name = "Axe Rattle", prices = {["default"] = 9.14}},
    ["rbxassetid://2657667102"] = {name = "Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779116"] = {name = "Balloons", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779170"] = {name = "Banana Plush", prices = {["default"] = 2.62}},
    ["rbxassetid://3009779233"] = {name = "Banana Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248143"] = {name = "Banjo", prices = {["default"] = 2.63}},
    ["rbxassetid://4470749845"] = {name = "Bauble Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468615"] = {name = "Briefcase Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907018"] = {name = "Bubblegum Machine Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046064"] = {name = "Bunny Plush", prices = {["default"] = 6.57}},
    ["rbxassetid://4470749083"] = {name = "Candle", prices = {["default"] = 2.1}},
    ["rbxassetid://6710107927"] = {name = "Candy Cannon", prices = {["default"] = 5906.25}},
    ["rbxassetid://3082046250"] = {name = "Carrot Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035756"] = {name = "Cat Plush", prices = {["default"] = 65.62}},
    ["rbxassetid://3009779289"] = {name = "Caticorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3082047003"] = {name = "Chick Plush", prices = {["default"] = 3.91}},
    ["rbxassetid://3082046215"] = {name = "Chocolate Bunny Balloon", prices = {["default"] = 8.48}},
    ["rbxassetid://1257271764"] = {name = "Christmas Cat Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://1257273388"] = {name = "Christmas Doge Rattle", prices = {["default"] = 26.25}},
    ["rbxassetid://4470749153"] = {name = "Cookie Dough Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://10979219546"] = {name = "Cotton Candy Stand", prices = {["default"] = 19.69}},
    ["rbxassetid://4115248463"] = {name = "Creepy Balloon", prices = {["default"] = 2.61}},
    ["rbxassetid://2408035767"] = {name = "Croc Plush", prices = {["default"] = 3.23}},
    ["rbxassetid://4115248599"] = {name = "Crossbow Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468734"] = {name = "Cymbal Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://4822522594"] = {name = "Dandelion Propeller", prices = {["default"] = 2.55}},
    ["rbxassetid://4797806584"] = {name = "Didgeridoo", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779323"] = {name = "Donut Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3454109877"] = {name = "Donut Throw Toy", prices = {["default"] = 52.45}},
    ["rbxassetid://3486907555"] = {name = "Dragon Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779349"] = {name = "Duck Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046102"] = {name = "Easter Bunny Plush", prices = {["default"] = 15.51}},
    ["rbxassetid://1555803323"] = {name = "Egg Rattle", prices = {["default"] = 3.94}},
    ["rbxassetid://2408051109"] = {name = "Elephant Plush", prices = {["default"] = 6.57}},
    ["rbxassetid://4470750254"] = {name = "Elf Plush", prices = {["default"] = 5.18}},
    ["rbxassetid://2657668953"] = {name = "Elf Rattle", prices = {["default"] = 3.93}},
    ["rbxassetid://5882028408"] = {name = "Eyeball Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035763"] = {name = "Fancy Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052395"] = {name = "Fancy Umbrella", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779377"] = {name = "Flower Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291815"] = {name = "Flying Broomstick", prices = {["default"] = 4439.61}},
    ["rbxassetid://3454109803"] = {name = "Football Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://7368042855"] = {name = "Galaxy Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749638"] = {name = "Gift Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://1310513344"] = {name = "Glider", prices = {["default"] = 31.49}},
    ["rbxassetid://6936627177"] = {name = "Golden Maned Unicorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3142180004"] = {name = "Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907282"] = {name = "Griffin Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://1419098937"] = {name = "Heart Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://1419099271"] = {name = "Heart Plushie", prices = {["default"] = 3.92}},
    ["rbxassetid://2848331436"] = {name = "Heart Rattle", prices = {["default"] = 53.48}},
    ["rbxassetid://2657670910"] = {name = "Horse Plush", prices = {["default"] = 3.94}},
    ["rbxassetid://3818347838"] = {name = "Hotdog Stand", prices = {["default"] = 11.82}},
    ["rbxassetid://1555807694"] = {name = "Hugging Egg", prices = {["default"] = 91.87}},
    ["rbxassetid://4470749277"] = {name = "Ice Club Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779419"] = {name = "Ice Cream Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4361546643"] = {name = "Ice Cream Rattle", prices = {["default"] = 1.74}},
    ["rbxassetid://4470749342"] = {name = "Ice Pick Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052390"] = {name = "Inflatable Sword", prices = {["default"] = 2.63}},
    ["rbxassetid://2408051119"] = {name = "Jackhammer", prices = {["default"] = 2.1}},
    ["rbxassetid://3486908136"] = {name = "Kangaroo Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4822522509"] = {name = "Lavender Bundle", prices = {["default"] = 2.63}},
    ["rbxassetid://3523677453"] = {name = "Lemonade Stand", prices = {["default"] = 6.93}},
    ["rbxassetid://6475613071"] = {name = "Lime Slice Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051107"] = {name = "Llama Plush", prices = {["default"] = 6.71}},
    ["rbxassetid://4661940658"] = {name = "Magic House Door", prices = {["default"] = 22.04}},
    ["rbxassetid://3009779472"] = {name = "Marsh Balloon", prices = {["default"] = 2.63}},
    ["rbxassetid://3009779496"] = {name = "Marsh Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099190"] = {name = "Monkey Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099046"] = {name = "Monkey Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779607"] = {name = "Octopus Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://4470749788"] = {name = "Ornament Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670921"] = {name = "Phoenix Plush", prices = {["default"] = 6.55}},
    ["rbxassetid://7368034465"] = {name = "Pink Cat Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544972"] = {name = "Plunger Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051114"] = {name = "Puppy Plush", prices = {["default"] = 4.91}},
    ["rbxassetid://3082046011"] = {name = "Rabbit Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055079"] = {name = "Rainbow Wand", prices = {["default"] = 5.2}},
    ["rbxassetid://4470749750"] = {name = "Reindeer Leash", prices = {["default"] = 2.63}},
    ["rbxassetid://3009779583"] = {name = "Rocket Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749474"] = {name = "Santa Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750189"] = {name = "Santa Rattle", prices = {["default"] = 15.88}},
    ["rbxassetid://5061468835"] = {name = "Scroll Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://6475612857"] = {name = "Shuttle Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5882028350"] = {name = "Skull Drum", prices = {["default"] = 5.25}},
    ["rbxassetid://4470749413"] = {name = "Sleigh Bells Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://6059308940"] = {name = "Snowball Launcher", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671626"] = {name = "Snowman Plush", prices = {["default"] = 3.94}},
    ["rbxassetid://4470749691"] = {name = "Snowman Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750120"] = {name = "Sock Chew Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052387"] = {name = "Squid Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://5061468930"] = {name = "Staff Ingredient", prices = {["default"] = 24.3}},
    ["rbxassetid://6768659222"] = {name = "Standard Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055085"] = {name = "Starpower Wand", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779638"] = {name = "Telescope Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4710374217"] = {name = "Tennis Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4464390422"] = {name = "Turkey Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://3977264097"] = {name = "Unicorn Leash", prices = {["default"] = 11.71}},
    ["rbxassetid://3570154347"] = {name = "Unicorn Plush", prices = {["default"] = 91.7}},
    ["rbxassetid://2408055086"] = {name = "Wooden Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4155284126"] = {name = "Zombie Buffalo Plush", prices = {["default"] = 23.63}},
    ["rbxassetid://4880426741"] = {name = "Adventurer's Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426585"] = {name = "Adventurer's Sword", prices = {["default"] = 3.31}},
    ["rbxassetid://5726048254"] = {name = "Amber Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973461"] = {name = "Angel Wings", prices = {["default"] = 859.3}},
    ["rbxassetid://6380734633"] = {name = "Antenna", prices = {["default"] = 2.1}},
    ["rbxassetid://4849972567"] = {name = "Aviators", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973554"] = {name = "Bat Wings", prices = {["default"] = 13.01}},
    ["rbxassetid://6380843886"] = {name = "Bee Hive", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734557"] = {name = "Bee Wings", prices = {["default"] = 3.91}},
    ["rbxassetid://4849973352"] = {name = "Beret", prices = {["default"] = 1.74}},
    ["rbxassetid://5881347869"] = {name = "Bewitched Hat", prices = {["default"] = 4.3}},
    ["rbxassetid://5415514537"] = {name = "Black 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415514707"] = {name = "Black Boots", prices = {["default"] = 32.7}},
    ["rbxassetid://5415514845"] = {name = "Black Cozy Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515017"] = {name = "Black Designer Backpack", prices = {["default"] = 5.25}},
    ["rbxassetid://4849975075"] = {name = "Black Fedora", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515284"] = {name = "Black Hightops", prices = {["default"] = 5.12}},
    ["rbxassetid://5415515507"] = {name = "Black Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426690"] = {name = "Black Scarf", prices = {["default"] = 3.91}},
    ["rbxassetid://5415515653"] = {name = "Black Sneakers", prices = {["default"] = 3.89}},
    ["rbxassetid://5444594385"] = {name = "Blue Butterfly Wings", prices = {["default"] = 35.98}},
    ["rbxassetid://4849980085"] = {name = "Blue Cat Ear Headphones", prices = {["default"] = 13.85}},
    ["rbxassetid://5415515800"] = {name = "Blue Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048365"] = {name = "Bone Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426624"] = {name = "Briefcase", prices = {["default"] = 2.1}},
    ["rbxassetid://6706595341"] = {name = "Bunny Ear Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975457"] = {name = "Buttoned Ushanka", prices = {["default"] = 3.73}},
    ["rbxassetid://4849978837"] = {name = "Buzz Off! Skateboard", prices = {["default"] = 2.61}},
    ["rbxassetid://5415516304"] = {name = "Cassette", prices = {["default"] = 19.36}},
    ["rbxassetid://4849975557"] = {name = "Chef Hat", prices = {["default"] = 15.28}},
    ["rbxassetid://6380734302"] = {name = "Cherry Earrings", prices = {["default"] = 6.97}},
    ["rbxassetid://6706591422"] = {name = "Chick Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://6706592723"] = {name = "Chick Hat", prices = {["default"] = 2.63}},
    ["rbxassetid://4849975633"] = {name = "Chicken Hat", prices = {["default"] = 10.49}},
    ["rbxassetid://4849972658"] = {name = "Clout Goggles", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975702"] = {name = "Conductor Hat", prices = {["default"] = 6.33}},
    ["rbxassetid://4936545219"] = {name = "Cutlass", prices = {["default"] = 7.44}},
    ["rbxassetid://4849972740"] = {name = "Cyborg Shades", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037745"] = {name = "Daisy Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7601648534"] = {name = "Eco Blue Reusable Bottle Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542826699"] = {name = "Eco Blue Solar Panel Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810947"] = {name = "Eco Brown Branch Headphones", prices = {["default"] = 6.57}},
    ["rbxassetid://7542815049"] = {name = "Eco Brown Hiking Backpack", prices = {["default"] = 124.93}},
    ["rbxassetid://7542816175"] = {name = "Eco Green Leaf Afro", prices = {["default"] = 2.1}},
    ["rbxassetid://7542816369"] = {name = "Eco Green Leaf Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810810"] = {name = "Eco Orange Leaf Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542820583"] = {name = "Eco Orange Maple Cape", prices = {["default"] = 4.67}},
    ["rbxassetid://7542810709"] = {name = "Eco Orange Maple Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542817978"] = {name = "Eco Orange Maple Leaf Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://7542823324"] = {name = "Eco Orange Pumpkin Eyepatch", prices = {["default"] = 2.1}},
    ["rbxassetid://7542824283"] = {name = "Eco Orange Pumpkin Pie Wings", prices = {["default"] = 37.03}},
    ["rbxassetid://7542813412"] = {name = "Eco Red Cranberry Branch Wings", prices = {["default"] = 5.59}},
    ["rbxassetid://7542821672"] = {name = "Eco Red Mushroom Hood", prices = {["default"] = 3.93}},
    ["rbxassetid://6706593596"] = {name = "Egg Barrette", prices = {["default"] = 2.1}},
    ["rbxassetid://6706594347"] = {name = "Egg Glasses", prices = {["default"] = 4.25}},
    ["rbxassetid://4850383048"] = {name = "Elf Hat", prices = {["default"] = 76.99}},
    ["rbxassetid://4849976006"] = {name = "Explorer Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495463"] = {name = "Eyepatch", prices = {["default"] = 3.67}},
    ["rbxassetid://6060998776"] = {name = "Festive Tree Hat", prices = {["default"] = 6.41}},
    ["rbxassetid://4853278462"] = {name = "Firey Aura", prices = {["default"] = 2.63}},
    ["rbxassetid://4849979365"] = {name = "First Aid Bag", prices = {["default"] = 2.63}},
    ["rbxassetid://4849976218"] = {name = "Flamenco Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://6437127230"] = {name = "Flower Collar", prices = {["default"] = 5.04}},
    ["rbxassetid://6380734218"] = {name = "Flower Crown", prices = {["default"] = 4.98}},
    ["rbxassetid://5415517076"] = {name = "Flowery Hair Bow", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048455"] = {name = "Forgotten Flower", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734014"] = {name = "Froggy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://6060998635"] = {name = "Fur Boots", prices = {["default"] = 11.29}},
    ["rbxassetid://5415517473"] = {name = "Gold Chain", prices = {["default"] = 86.61}},
    ["rbxassetid://5415517604"] = {name = "Gold Circle Glasses", prices = {["default"] = 3.45}},
    ["rbxassetid://5415517745"] = {name = "Gold Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979471"] = {name = "Golden Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730894"] = {name = "Goth Shoes", prices = {["default"] = 100.36}},
    ["rbxassetid://4849976420"] = {name = "Green Lotus", prices = {["default"] = 3.94}},
    ["rbxassetid://7368039312"] = {name = "Growing Flower Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4489907389"] = {name = "Halo", prices = {["default"] = 1050}},
    ["rbxassetid://5444594659"] = {name = "Handheld", prices = {["default"] = 167.97}},
    ["rbxassetid://4849976512"] = {name = "Head Chef", prices = {["default"] = 183.06}},
    ["rbxassetid://5067924536"] = {name = "Head Tie", prices = {["default"] = 3.94}},
    ["rbxassetid://6404037642"] = {name = "Headband", prices = {["default"] = 4.25}},
    ["rbxassetid://4849979572"] = {name = "Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521592"] = {name = "Hoop Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991420"] = {name = "Ice Crown", prices = {["default"] = 2.63}},
    ["rbxassetid://6060991330"] = {name = "Ice Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991245"] = {name = "Ice Wings", prices = {["default"] = 2.49}},
    ["rbxassetid://4849973617"] = {name = "Jade Moth Wings", prices = {["default"] = 19.69}},
    ["rbxassetid://4849979214"] = {name = "Jeff's Nametag", prices = {["default"] = 35.44}},
    ["rbxassetid://5415517859"] = {name = "Jetpack", prices = {["default"] = 3.94}},
    ["rbxassetid://5067924626"] = {name = "Kitsune Mask", prices = {["default"] = 3.84}},
    ["rbxassetid://4849973992"] = {name = "Lavender Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730364"] = {name = "Leaf Wings", prices = {["default"] = 3.94}},
    ["rbxassetid://6380730271"] = {name = "Leprechaun Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278902"] = {name = "Luggage", prices = {["default"] = 2.1}},
    ["rbxassetid://5067924890"] = {name = "Monkey King Crown", prices = {["default"] = 26.25}},
    ["rbxassetid://4849977086"] = {name = "Monocle", prices = {["default"] = 6.48}},
    ["rbxassetid://4849979887"] = {name = "Moon Tome", prices = {["default"] = 3.87}},
    ["rbxassetid://4849976759"] = {name = "Morion", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048545"] = {name = "Nautilus Shell Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976912"] = {name = "Ninja Headband", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037449"] = {name = "Orange Backpack", prices = {["default"] = 2.63}},
    ["rbxassetid://6380727237"] = {name = "Orange Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977244"] = {name = "Party Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://5415523249"] = {name = "Pearl Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727177"] = {name = "Picnic Basket", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518324"] = {name = "Pink 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518474"] = {name = "Pink Boots", prices = {["default"] = 6.03}},
    ["rbxassetid://5444594884"] = {name = "Pink Butterfly Wings", prices = {["default"] = 3.94}},
    ["rbxassetid://4849979637"] = {name = "Pink Cat Ear Headphones", prices = {["default"] = 48.38}},
    ["rbxassetid://5415518613"] = {name = "Pink Designer Backpack", prices = {["default"] = 5.1}},
    ["rbxassetid://4849972826"] = {name = "Pink Heart Glasses", prices = {["default"] = 55.05}},
    ["rbxassetid://5457768184"] = {name = "Pink Hightops", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518811"] = {name = "Pink Instant Camera", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977427"] = {name = "Pink Lotus", prices = {["default"] = 2.1}},
    ["rbxassetid://5415520296"] = {name = "Pink Sneakers", prices = {["default"] = 4.86}},
    ["rbxassetid://4849977514"] = {name = "Pirate Hat", prices = {["default"] = 6.57}},
    ["rbxassetid://5444711861"] = {name = "Platinum Tiara", prices = {["default"] = 8.81}},
    ["rbxassetid://4849977607"] = {name = "Propeller Hat", prices = {["default"] = 73.41}},
    ["rbxassetid://4849972928"] = {name = "Purple Heart Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727007"] = {name = "Purple Masquerade Mask", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977695"] = {name = "Purple Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037362"] = {name = "Rain Boots", prices = {["default"] = 52.5}},
    ["rbxassetid://5415520831"] = {name = "Rain Hat", prices = {["default"] = 3.94}},
    ["rbxassetid://7498079214"] = {name = "RB Battles Trophy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977830"] = {name = "Red Beanie", prices = {["default"] = 2.1}},
    ["rbxassetid://6380847814"] = {name = "Red Masquerade Mask", prices = {["default"] = 5.18}},
    ["rbxassetid://5415520972"] = {name = "Red Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521183"] = {name = "Red Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973276"] = {name = "Reindeer Antlers", prices = {["default"] = 3.94}},
    ["rbxassetid://4933495361"] = {name = "Respectful Mustache", prices = {["default"] = 45.94}},
    ["rbxassetid://8151013513"] = {name = "RGB Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978102"] = {name = "Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495425"] = {name = "Ruff", prices = {["default"] = 13.02}},
    ["rbxassetid://4849978200"] = {name = "Sailor Cap", prices = {["default"] = 52.49}},
    ["rbxassetid://4850382817"] = {name = "Santa Hat", prices = {["default"] = 351.19}},
    ["rbxassetid://5881348094"] = {name = "Scythe", prices = {["default"] = 2.15}},
    ["rbxassetid://4853278537"] = {name = "Shadow Aura", prices = {["default"] = 33.5}},
    ["rbxassetid://4849980009"] = {name = "Shadow Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973681"] = {name = "Shadow Wings", prices = {["default"] = 126.4}},
    ["rbxassetid://4849972466"] = {name = "Shark Fin", prices = {["default"] = 3.87}},
    ["rbxassetid://4849973100"] = {name = "Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521379"] = {name = "Silver Chain", prices = {["default"] = 2.67}},
    ["rbxassetid://4849974099"] = {name = "Skeleton Shell", prices = {["default"] = 2.63}},
    ["rbxassetid://4849974434"] = {name = "Spike Collar", prices = {["default"] = 27.81}},
    ["rbxassetid://6380723429"] = {name = "Strawberry Hat", prices = {["default"] = 70.88}},
    ["rbxassetid://4849976090"] = {name = "Sushi Skateboard", prices = {["default"] = 24.34}},
    ["rbxassetid://4849976985"] = {name = "Turtle Shell", prices = {["default"] = 2.63}},
    ["rbxassetid://4849978035"] = {name = "Watermelon Backpack", prices = {["default"] = 6.77}},
    ["rbxassetid://5415522308"] = {name = "White Designer Backpack", prices = {["default"] = 5.2}},
    ["rbxassetid://5415522533"] = {name = "White Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979019"] = {name = "Windup Key", prices = {["default"] = 10.47}},
    ["rbxassetid://4849977314"] = {name = "Witch Hat", prices = {["default"] = 2.63}},
    ["rbxassetid://4849978608"] = {name = "Wizard Hat", prices = {["default"] = 6.57}},
    ["rbxassetid://5415522859"] = {name = "Yellow Designer Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://5415522973"] = {name = "Yellow Instant Camera", prices = {["default"] = 2.83}},
    ["rbxassetid://5415523115"] = {name = "Yellow Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277758"] = {name = "Airplane Stroller", prices = {["default"] = 15.65}},
    ["rbxassetid://2657667120"] = {name = "Baby Basket Stroller", prices = {["default"] = 39.38}},
    ["rbxassetid://2761277454"] = {name = "Balloon Stroller", prices = {["default"] = 2.63}},
    ["rbxassetid://3009779202"] = {name = "Banana Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046286"] = {name = "Bunny Stroller", prices = {["default"] = 31.27}},
    ["rbxassetid://3009779260"] = {name = "Cannon Stroller", prices = {["default"] = 5.25}},
    ["rbxassetid://3269748269"] = {name = "Car Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6475616233"] = {name = "Catapult Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248341"] = {name = "Cauldron Stroller", prices = {["default"] = 5.24}},
    ["rbxassetid://2408051111"] = {name = "Cradle Stroller", prices = {["default"] = 39.38}},
    ["rbxassetid://4361544460"] = {name = "Crate Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3486905775"] = {name = "Dog House Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1408016951"] = {name = "Double Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1406692267"] = {name = "Droplet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277656"] = {name = "Duck Stroller", prices = {["default"] = 28.58}},
    ["rbxassetid://3082046174"] = {name = "Easter Egg Stroller", prices = {["default"] = 15.74}},
    ["rbxassetid://2761277703"] = {name = "Egg Stroller", prices = {["default"] = 1991.22}},
    ["rbxassetid://4822522123"] = {name = "Flower Stroller", prices = {["default"] = 5.64}},
    ["rbxassetid://3009779395"] = {name = "French Fries Stroller", prices = {["default"] = 7.88}},
    ["rbxassetid://3082046130"] = {name = "Half Egg Stroller", prices = {["default"] = 19.05}},
    ["rbxassetid://3486906113"] = {name = "Hatched Egg Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2848462165"] = {name = "Heart Stroller", prices = {["default"] = 229.69}},
    ["rbxassetid://6475613319"] = {name = "High Heel Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6967530077"] = {name = "Hover Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670917"] = {name = "Ice Cream Stroller", prices = {["default"] = 13.02}},
    ["rbxassetid://3486906383"] = {name = "Kangaroo Stroller", prices = {["default"] = 13.11}},
    ["rbxassetid://7368046225"] = {name = "Lunar Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936630605"] = {name = "Magic Carpet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936629525"] = {name = "Magic Moon Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6309085791"] = {name = "Palanquin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936631399"] = {name = "Pelican Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670918"] = {name = "Pizza Stroller", prices = {["default"] = 11.81}},
    ["rbxassetid://3009779443"] = {name = "Popsicle Stroller", prices = {["default"] = 6.56}},
    ["rbxassetid://6936628317"] = {name = "Princess Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://5882036757"] = {name = "Pumpkin Stroller", prices = {["default"] = 3.82}},
    ["rbxassetid://2408052388"] = {name = "Quad Stroller", prices = {["default"] = 220.5}},
    ["rbxassetid://2408035750"] = {name = "Race Car Stroller", prices = {["default"] = 42}},
    ["rbxassetid://6710108407"] = {name = "Rainbow Stroller", prices = {["default"] = 74.82}},
    ["rbxassetid://4470748252"] = {name = "Reindeer Stroller", prices = {["default"] = 10.39}},
    ["rbxassetid://8526099597"] = {name = "RGB Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2981204560"] = {name = "Rocket Ship Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://13986982302"] = {name = "Shopping Cart Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936628967"] = {name = "Teacup Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2982964426"] = {name = "Throne Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671637"] = {name = "Trike Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544584"] = {name = "Triple Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277803"] = {name = "Unicorn Stroller", prices = {["default"] = 62.99}},
    ["rbxassetid://2466291803"] = {name = "Vampire Stroller", prices = {["default"] = 99.75}},
    ["rbxassetid://3066606234"] = {name = "Wheelbarrow Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://113061955717247"] = {name = "Admin Abuse Box", prices = {["default"] = 2.1}},
    ["rbxassetid://5888839551"] = {name = "Bat Box", prices = {["default"] = 52.5}},
    ["rbxassetid://4510471983"] = {name = "Golden Gift", prices = {["default"] = 840}},
    ["rbxassetid://5057100696"] = {name = "Monkey Box", prices = {["default"] = 105}},
    ["rbxassetid://6240246974"] = {name = "Ox Box", prices = {["default"] = 9.19}},
    ["rbxassetid://5067925110"] = {name = "Premium Monkey Box", prices = {["default"] = 1269.32}},
    ["rbxassetid://4621220017"] = {name = "Rat Box", prices = {["default"] = 472.5}},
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