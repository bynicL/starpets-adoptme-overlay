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
    ["rbxassetid://137637490639925"] = {name = "Royal Mistletroll", prices = {["default"] = 636.57, ["Fly"] = 849.71, ["Ride"] = 652.15, ["Fly|Ride"] = 737.2, ["Neon|Ride"] = 2124.47, ["Neon|Fly|Ride"] = 2266.82, ["Mega|Fly|Ride"] = 9654.71}},
    ["rbxassetid://140355753768438"] = {name = "Moonbeam Peacock", prices = {["default"] = 315, ["Fly"] = 544.79, ["Ride"] = 392.44, ["Fly|Ride"] = 393.75, ["Neon|Ride"] = 2231.25, ["Neon|Fly|Ride"] = 1865.74}},
    ["rbxassetid://18117855573"] = {name = "Balloon Unicorn", prices = {["default"] = 6477.64, ["Ride"] = 5865.57, ["Fly|Ride"] = 4751.25, ["Neon|Fly|Ride"] = 22024.3, ["Mega|Fly|Ride"] = 63733.84}},
    ["rbxassetid://75782719698946"] = {name = "Red Dutch Guinea Pig", prices = {["default"] = 99.49, ["Ride"] = 170.63, ["Fly|Ride"] = 262.5, ["Neon"] = 609.45, ["Neon|Ride"] = 486.94, ["Neon|Fly|Ride"] = 787.5, ["Mega|Fly|Ride"] = 2714.25}},
    ["rbxassetid://5067924142"] = {name = "Albino Monkey", prices = {["default"] = 496.13, ["Fly"] = 665.96, ["Ride"] = 522.38, ["Fly|Ride"] = 525, ["Neon|Fly"] = 1735.7, ["Neon|Ride"] = 2058.39, ["Neon|Fly|Ride"] = 1404.38, ["Mega|Fly|Ride"] = 6356.52}},
    ["rbxassetid://108312620331321"] = {name = "Villain Gibbon", prices = {["default"] = 7.46, ["Fly"] = 84.98, ["Ride"] = 25.25, ["Fly|Ride"] = 82.69, ["Neon"] = 30.09, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 283.63, ["Mega"] = 208.69, ["Mega|Ride"] = 462.76, ["Mega|Fly|Ride"] = 465.94}},
    ["rbxassetid://17255958862"] = {name = "Alicorn", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 19.52, ["Fly|Ride"] = 65.96, ["Neon"] = 14.44, ["Neon|Fly"] = 71.18, ["Neon|Ride"] = 45.29, ["Neon|Fly|Ride"] = 105, ["Mega"] = 90.57, ["Mega|Fly"] = 303.19, ["Mega|Ride"] = 139.43, ["Mega|Fly|Ride"] = 224.44}},
    ["rbxassetid://90170598608675"] = {name = "Moonbeam Butterfly", prices = {["default"] = 73.5, ["Fly"] = 105, ["Ride"] = 140.21, ["Fly|Ride"] = 167.85, ["Neon"] = 544.69, ["Neon|Fly"] = 849.8, ["Neon|Ride"] = 359.63, ["Neon|Fly|Ride"] = 622.13, ["Mega"] = 1912.02, ["Mega|Ride"] = 1912.02, ["Mega|Fly|Ride"] = 2124.47}},
    ["rbxassetid://7126722445"] = {name = "Goldhorn", prices = {["default"] = 24.94, ["Fly"] = 27.63, ["Ride"] = 44.63, ["Fly|Ride"] = 106.23, ["Neon"] = 203.44, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 191.58, ["Mega"] = 2100, ["Mega|Ride"] = 2730, ["Mega|Fly|Ride"] = 708.75}},
    ["rbxassetid://13186021971"] = {name = "Cuddly Candle", prices = {["default"] = 13.13, ["Fly"] = 31.5, ["Ride"] = 27.44, ["Fly|Ride"] = 71.96, ["Neon"] = 122.17, ["Neon|Ride"] = 142.35, ["Neon|Fly|Ride"] = 194.91, ["Mega|Ride"] = 687.28, ["Mega|Fly|Ride"] = 694.13}},
    ["rbxassetid://14146196672"] = {name = "Gargoyle", prices = {["default"] = 31.5, ["Fly"] = 138.76, ["Ride"] = 42.5, ["Fly|Ride"] = 126.42, ["Neon"] = 224.45, ["Neon|Ride"] = 161.44, ["Neon|Fly|Ride"] = 210, ["Mega"] = 864.2, ["Mega|Ride"] = 908.22, ["Mega|Fly|Ride"] = 780.94}},
    ["rbxassetid://129762233626342"] = {name = "Royal Moon Egg", prices = {["default"] = 64.25}},
    ["rbxassetid://89693546199400"] = {name = "Cupid Dragon", prices = {["default"] = 382.24, ["Fly"] = 424.86, ["Ride"] = 328.13, ["Fly|Ride"] = 447.66, ["Neon|Fly|Ride"] = 1185.82, ["Mega|Fly|Ride"] = 4007.07}},
    ["rbxassetid://8665606875"] = {name = "Dancing Dragon", prices = {["default"] = 104.97, ["Fly"] = 133.84, ["Ride"] = 89.25, ["Fly|Ride"] = 137.82, ["Neon"] = 1417.03, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 408.19, ["Mega|Fly|Ride"] = 1898.23}},
    ["rbxassetid://110411427278536"] = {name = "Huntsman Robin", prices = {["default"] = 2.1, ["Ride"] = 78.75, ["Neon"] = 14.44, ["Neon|Ride"] = 74.37, ["Mega"] = 90.57, ["Mega|Ride"] = 127.49, ["Mega|Fly|Ride"] = 254.79}},
    ["rbxassetid://10925517718"] = {name = "Lava Dragon", prices = {["default"] = 129.61, ["Fly"] = 157.2, ["Ride"] = 110.25, ["Fly|Ride"] = 179.24, ["Neon"] = 617.78, ["Neon|Ride"] = 521.01, ["Neon|Fly|Ride"] = 435.16, ["Mega|Fly|Ride"] = 1967.44}},
    ["rbxassetid://4797806482"] = {name = "Diamond Griffin", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 17.57, ["Fly|Ride"] = 36.75, ["Neon"] = 26.25, ["Neon|Fly"] = 106.23, ["Neon|Ride"] = 31.25, ["Neon|Fly|Ride"] = 123.8, ["Mega"] = 118.13, ["Mega|Ride"] = 283.63, ["Mega|Fly|Ride"] = 231.39}},
    ["rbxassetid://122648024705835"] = {name = "Scarebear", prices = {["default"] = 26.25, ["Fly"] = 65.63, ["Ride"] = 47.44, ["Fly|Ride"] = 85.32, ["Neon"] = 118.1, ["Neon|Ride"] = 136.5, ["Neon|Fly|Ride"] = 239.86, ["Mega"] = 759.22, ["Mega|Ride"] = 616.88, ["Mega|Fly|Ride"] = 607.61}},
    ["rbxassetid://13104102169"] = {name = "Danger Egg", prices = {["default"] = 44.63}},
    ["rbxassetid://133163961974577"] = {name = "2D Doggy", prices = {["default"] = 49.94, ["Ride"] = 104.09, ["Neon"] = 293.86, ["Neon|Ride"] = 420.66, ["Mega"] = 1984.26, ["Mega|Fly|Ride"] = 1380.92}},
    ["rbxassetid://126071806166898"] = {name = "Evil Chick", prices = {["default"] = 7.86, ["Fly"] = 393.75, ["Ride"] = 26.21, ["Fly|Ride"] = 140.22, ["Neon"] = 61.69, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 69.57, ["Neon|Fly|Ride"] = 294, ["Mega"] = 1679.47, ["Mega|Ride"] = 283.63, ["Mega|Fly|Ride"] = 605.49}},
    ["rbxassetid://5721843247"] = {name = "Dodo", prices = {["default"] = 30.19, ["Fly"] = 57.37, ["Ride"] = 41.96, ["Fly|Ride"] = 76.13, ["Neon"] = 157.87, ["Neon|Fly"] = 212.46, ["Neon|Ride"] = 168.33, ["Neon|Fly|Ride"] = 231, ["Mega"] = 1681.32, ["Mega|Fly|Ride"] = 678.57}},
    ["rbxassetid://119640582603552"] = {name = "Violet Butterfly", prices = {["default"] = 39.38, ["Fly"] = 59.07, ["Ride"] = 65.63, ["Fly|Ride"] = 155.04, ["Neon"] = 210, ["Neon|Ride"] = 283.63, ["Neon|Fly|Ride"] = 257.99, ["Mega"] = 1929.65, ["Mega|Ride"] = 1251.32, ["Mega|Fly|Ride"] = 1417.03}},
    ["rbxassetid://16088264958"] = {name = "Volcanic Rhino", prices = {["default"] = 28.6, ["Ride"] = 31.49, ["Fly|Ride"] = 120.1, ["Neon"] = 104.99, ["Neon|Ride"] = 194.4, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 708.52, ["Mega|Ride"] = 749.96, ["Mega|Fly|Ride"] = 705}},
    ["rbxassetid://75251818654427"] = {name = "Apple Owl", prices = {["default"] = 31.23, ["Ride"] = 75.77, ["Fly|Ride"] = 99.87, ["Neon"] = 283.63, ["Neon|Fly"] = 1133.42, ["Neon|Ride"] = 257.25, ["Neon|Fly|Ride"] = 492.19, ["Mega|Ride"] = 3186.71, ["Mega|Fly|Ride"] = 1133.42}},
    ["rbxassetid://3181727433"] = {name = "Dragon", prices = {["default"] = 3.14, ["Fly"] = 19.69, ["Ride"] = 20.95, ["Fly|Ride"] = 47.59, ["Neon"] = 15.94, ["Neon|Fly"] = 52.5, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 81.31, ["Mega"] = 91.88, ["Mega|Fly"] = 131.74, ["Mega|Ride"] = 142.35, ["Mega|Fly|Ride"] = 231.39}},
    ["rbxassetid://121496682360324"] = {name = "Sugar Axolotl", prices = {["default"] = 275.1, ["Ride"] = 283.59, ["Fly|Ride"] = 320.81, ["Neon"] = 1529.62, ["Neon|Ride"] = 1388.36, ["Neon|Fly|Ride"] = 1499.88, ["Mega"] = 10481.05, ["Mega|Fly|Ride"] = 4941.51}},
    ["rbxassetid://11694854226"] = {name = "Shetland Pony Light Brown", prices = {["default"] = 12.17, ["Ride"] = 17.01, ["Fly|Ride"] = 63.75, ["Neon"] = 195.47, ["Neon|Ride"] = 263.45, ["Neon|Fly|Ride"] = 317.62, ["Mega"] = 630, ["Mega|Fly|Ride"] = 956.02}},
    ["rbxassetid://4797806957"] = {name = "Golden Unicorn", prices = {["default"] = 3.29, ["Fly"] = 33.27, ["Ride"] = 19, ["Fly|Ride"] = 49.79, ["Neon"] = 36.99, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 94.77, ["Mega"] = 299.71, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 472.71}},
    ["rbxassetid://110822620060051"] = {name = "Frost Phoenix", prices = {["default"] = 82.67, ["Fly"] = 95.61, ["Ride"] = 76.36, ["Fly|Ride"] = 118, ["Neon"] = 283.63, ["Neon|Fly"] = 328.13, ["Neon|Ride"] = 332.04, ["Neon|Fly|Ride"] = 305.42, ["Mega"] = 1324.61, ["Mega|Ride"] = 1189.13, ["Mega|Fly|Ride"] = 1218.39}},
    ["rbxassetid://13894724323"] = {name = "Billy Goat", prices = {["default"] = 7.86, ["Ride"] = 26.23, ["Fly|Ride"] = 84.98, ["Neon"] = 74.37, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 142.35, ["Mega"] = 521.56, ["Mega|Ride"] = 567.25}},
    ["rbxassetid://123037843357105"] = {name = "Glormy Leo", prices = {["default"] = 184.82, ["Ride"] = 196.88, ["Fly|Ride"] = 223.13, ["Neon"] = 956.02, ["Neon|Ride"] = 462.76, ["Neon|Fly|Ride"] = 637.88, ["Mega"] = 6373.4, ["Mega|Fly|Ride"] = 2332.32}},
    ["rbxassetid://12479078933"] = {name = "Southeast Asia Egg", prices = {["default"] = 24.13}},
    ["rbxassetid://122739780018633"] = {name = "Quetzalcoatl", prices = {["default"] = 3.29, ["Fly"] = 26.46, ["Ride"] = 20.84, ["Fly|Ride"] = 51, ["Neon"] = 15.73, ["Neon|Fly"] = 77.75, ["Neon|Ride"] = 40.72, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 148.95, ["Mega|Fly"] = 224.1, ["Mega|Ride"] = 125.99, ["Mega|Fly|Ride"] = 307.13}},
    ["rbxassetid://70953296065239"] = {name = "Frostbite Bear", prices = {["default"] = 301.87, ["Ride"] = 299.24, ["Fly|Ride"] = 368.61, ["Neon"] = 5663.82, ["Neon|Ride"] = 1619.62, ["Neon|Fly|Ride"] = 1417.03, ["Mega"] = 12321.89, ["Mega|Ride"] = 52058.6, ["Mega|Fly|Ride"] = 5147.58}},
    ["rbxassetid://14978701948"] = {name = "Scarecrow Crow", prices = {["default"] = 7.87, ["Fly"] = 32.82, ["Ride"] = 19.69, ["Fly|Ride"] = 69.43, ["Neon"] = 41.99, ["Neon|Ride"] = 98.65, ["Neon|Fly|Ride"] = 177.4, ["Mega"] = 708.52, ["Mega|Fly"] = 1080.52, ["Mega|Ride"] = 509.88, ["Mega|Fly|Ride"] = 580.13}},
    ["rbxassetid://11191341630"] = {name = "Jousting Horse", prices = {["default"] = 83.94, ["Ride"] = 127.47, ["Fly|Ride"] = 120.05, ["Neon"] = 597.49, ["Neon|Ride"] = 462.76, ["Neon|Fly|Ride"] = 567.25, ["Mega|Ride"] = 2110.67, ["Mega|Fly|Ride"] = 1832.14}},
    ["rbxassetid://76801905892592"] = {name = "Royal Aztec Egg", prices = {["default"] = 34.13}},
    ["rbxassetid://98801943598121"] = {name = "Priceless Shrimp", prices = {["default"] = 11.81, ["Ride"] = 40.69, ["Fly|Ride"] = 262.5, ["Neon"] = 140.18, ["Neon|Ride"] = 283.5, ["Neon|Fly|Ride"] = 601.58, ["Mega"] = 403.67, ["Mega|Ride"] = 617.78, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://95214789806437"] = {name = "Aztec Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://18515755354"] = {name = "Cheetah", prices = {["default"] = 105, ["Ride"] = 170.63, ["Fly|Ride"] = 198.19, ["Neon"] = 563.07, ["Neon|Ride"] = 463.32, ["Neon|Fly|Ride"] = 577.5, ["Mega|Ride"] = 1922.82, ["Mega|Fly|Ride"] = 2021.25}},
    ["rbxassetid://18117855114"] = {name = "Corn Doggo", prices = {["default"] = 97.76, ["Ride"] = 131.25, ["Fly|Ride"] = 216.57, ["Neon"] = 315, ["Neon|Ride"] = 382.38, ["Neon|Fly|Ride"] = 510.19, ["Mega"] = 1750.88, ["Mega|Ride"] = 1511.77, ["Mega|Fly|Ride"] = 1468.69}},
    ["rbxassetid://8972175010"] = {name = "Woodland Egg", prices = {["default"] = 47.13}},
    ["rbxassetid://3710823011"] = {name = "Golden Penguin", prices = {["default"] = 52.49, ["Fly"] = 57.36, ["Ride"] = 52.38, ["Fly|Ride"] = 71.18, ["Neon|Ride"] = 617.64, ["Neon|Fly|Ride"] = 297.94, ["Mega"] = 4248.93, ["Mega|Fly|Ride"] = 1390.28}},
    ["rbxassetid://136490701345923"] = {name = "Glormy Crab", prices = {["default"] = 3.93, ["Fly"] = 42.5, ["Ride"] = 28.69, ["Fly|Ride"] = 157.5, ["Neon"] = 26.25, ["Neon|Ride"] = 78.62, ["Neon|Fly|Ride"] = 227.33, ["Mega"] = 308.9, ["Mega|Fly"] = 378.31, ["Mega|Fly|Ride"] = 283.63}},
    ["rbxassetid://14782580581"] = {name = "Vampire Dragon", prices = {["default"] = 317.58, ["Fly"] = 382.37, ["Ride"] = 328.13, ["Fly|Ride"] = 321.57, ["Neon|Ride"] = 1346.92, ["Neon|Fly|Ride"] = 1015.29, ["Mega|Fly|Ride"] = 3412.5}},
    ["rbxassetid://88405494856204"] = {name = "Solaris", prices = {["default"] = 59.07, ["Fly"] = 84.98, ["Ride"] = 65.63, ["Fly|Ride"] = 126, ["Neon"] = 280.88, ["Neon|Fly"] = 432.68, ["Neon|Ride"] = 308.75, ["Neon|Fly|Ride"] = 380.3, ["Mega"] = 1514.76, ["Mega|Fly|Ride"] = 1307.25}},
    ["rbxassetid://84468510887759"] = {name = "Orchid Butterfly", prices = {["default"] = 3609.11, ["Ride"] = 3150, ["Fly|Ride"] = 2887.5, ["Neon"] = 15425.55}},
    ["rbxassetid://11109286837"] = {name = "Lava Wolf", prices = {["default"] = 32.48, ["Fly"] = 227.31, ["Ride"] = 36.75, ["Fly|Ride"] = 77.52, ["Neon|Ride"] = 182.72, ["Neon|Fly|Ride"] = 308.78, ["Mega"] = 1912.02, ["Mega|Ride"] = 1982.13, ["Mega|Fly|Ride"] = 1062.25}},
    ["rbxassetid://12403863809"] = {name = "Albino Gorilla", prices = {["default"] = 78.75, ["Ride"] = 59.07, ["Fly|Ride"] = 90.57, ["Neon"] = 393.75, ["Neon|Ride"] = 797.28, ["Neon|Fly|Ride"] = 546, ["Mega"] = 6373.4, ["Mega|Ride"] = 1850.99, ["Mega|Fly|Ride"] = 2974.27}},
    ["rbxassetid://6060988121"] = {name = "Snow Owl", prices = {["default"] = 24.56, ["Fly"] = 51, ["Ride"] = 40.69, ["Fly|Ride"] = 101.1, ["Neon"] = 78.75, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 2598.75, ["Mega|Fly|Ride"] = 564.38}},
    ["rbxassetid://112630556645658"] = {name = "Moon Egg", prices = {["default"] = 9.18}},
    ["rbxassetid://10357473556"] = {name = "Golden Chow-Chow", prices = {["default"] = 53.24, ["Ride"] = 78.75, ["Fly|Ride"] = 155.04, ["Neon|Ride"] = 403.67, ["Neon|Fly|Ride"] = 315, ["Mega|Fly|Ride"] = 1629.48}},
    ["rbxassetid://5721843384"] = {name = "Fossil Egg", prices = {["default"] = 31.49}},
    ["rbxassetid://92775688228060"] = {name = "Papa Moose", prices = {["default"] = 164.42, ["Ride"] = 315.4, ["Fly|Ride"] = 341.24, ["Neon|Fly|Ride"] = 925.5}},
    ["rbxassetid://12479991588"] = {name = "Frost Unicorn", prices = {["default"] = 549.94, ["Ride"] = 525, ["Fly|Ride"] = 525, ["Neon|Ride"] = 2832.99, ["Neon|Fly|Ride"] = 2006.01, ["Mega"] = 10622.32, ["Mega|Fly|Ride"] = 5775}},
    ["rbxassetid://9661880325"] = {name = "Zodiac Minion Egg", prices = {["default"] = 6.56}},
    ["rbxassetid://7126719832"] = {name = "Phoenix", prices = {["default"] = 25.72, ["Fly"] = 44.63, ["Ride"] = 37.1, ["Fly|Ride"] = 59.07, ["Neon"] = 164.07, ["Neon|Fly"] = 198.65, ["Neon|Ride"] = 152.61, ["Neon|Fly|Ride"] = 131.25, ["Mega|Ride"] = 853.13, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://119386690822810"] = {name = "Royal Fairytale Egg", prices = {["default"] = 10.49}},
    ["rbxassetid://4440866299"] = {name = "Crow", prices = {["default"] = 6014.95, ["Fly"] = 6372.62, ["Ride"] = 5389.13, ["Fly|Ride"] = 4659.38, ["Neon|Fly|Ride"] = 10353, ["Mega|Fly|Ride"] = 35408.4}},
    ["rbxassetid://4797806531"] = {name = "Diamond Unicorn", prices = {["default"] = 4.19, ["Fly"] = 36.12, ["Ride"] = 22.52, ["Fly|Ride"] = 57.38, ["Neon"] = 73.5, ["Neon|Ride"] = 66.94, ["Neon|Fly|Ride"] = 127.49, ["Mega"] = 328.13, ["Mega|Ride"] = 352.67, ["Mega|Fly|Ride"] = 370.2}},
    ["rbxassetid://88817325500927"] = {name = "Kraken", prices = {["default"] = 11.82, ["Ride"] = 39.38, ["Fly|Ride"] = 112.56, ["Neon"] = 63.75, ["Neon|Ride"] = 143.41, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 308.9, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 552.38}},
    ["rbxassetid://9490243442"] = {name = "Diamond King Penguin", prices = {["default"] = 144.37, ["Fly"] = 131.25, ["Ride"] = 91.87, ["Fly|Ride"] = 187.69, ["Neon|Ride"] = 424.91, ["Neon|Fly|Ride"] = 580.13}},
    ["rbxassetid://107787284008278"] = {name = "Primal Kaijunior", prices = {["default"] = 7.8, ["Ride"] = 26.62, ["Fly|Ride"] = 142.35, ["Neon"] = 67.61, ["Neon|Ride"] = 100.91, ["Mega"] = 1115.63, ["Mega|Ride"] = 446.16, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://4506837037"] = {name = "Arctic Reindeer", prices = {["default"] = 1574.99, ["Fly"] = 1506.75, ["Ride"] = 1771.88, ["Fly|Ride"] = 1522.5, ["Neon|Ride"] = 5382.34, ["Neon|Fly|Ride"] = 2899.32, ["Mega|Fly|Ride"] = 10500}},
    ["rbxassetid://4184878149"] = {name = "Bat Dragon", prices = {["default"] = 25954.69, ["Ride"] = 24806.25, ["Fly|Ride"] = 26085.92, ["Neon|Ride"] = 65625, ["Neon|Fly|Ride"] = 69257.6, ["Mega"] = 210000, ["Mega|Fly|Ride"] = 198283.39}},
    ["rbxassetid://118641789458122"] = {name = "Gilded Snake", prices = {["default"] = 11.8, ["Fly"] = 393.75, ["Ride"] = 54.17, ["Fly|Ride"] = 91.88, ["Neon"] = 155.04, ["Neon|Ride"] = 178.38, ["Neon|Fly|Ride"] = 313.22, ["Mega"] = 771.64, ["Mega|Ride"] = 742.51, ["Mega|Fly|Ride"] = 1023.75}},
    ["rbxassetid://71844856693163"] = {name = "Purrowl", prices = {["default"] = 2.47, ["Ride"] = 22.3, ["Fly|Ride"] = 127.02, ["Neon"] = 12.38, ["Neon|Fly"] = 127.49, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 123.64, ["Mega"] = 105, ["Mega|Fly"] = 236.25, ["Mega|Ride"] = 282.09, ["Mega|Fly|Ride"] = 238.72}},
    ["rbxassetid://7195311687"] = {name = "Mythic Egg", prices = {["default"] = 17.05}},
    ["rbxassetid://102330087609546"] = {name = "Fire Mare", prices = {["default"] = 5.57, ["Ride"] = 63, ["Fly|Ride"] = 106.23, ["Neon"] = 29.67, ["Neon|Ride"] = 47.59, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 180.43, ["Mega|Ride"] = 240.09, ["Mega|Fly|Ride"] = 384.57}},
    ["rbxassetid://16659215347"] = {name = "Candyfloss Chick", prices = {["default"] = 630, ["Ride"] = 767.69, ["Fly|Ride"] = 872.54, ["Neon|Ride"] = 2663.03, ["Neon|Fly|Ride"] = 2776.48, ["Mega|Fly|Ride"] = 9772.53}},
    ["rbxassetid://9281950769"] = {name = "Sugar Glider", prices = {["default"] = 1054.98, ["Fly"] = 1117.34, ["Ride"] = 945, ["Fly|Ride"] = 1128.75, ["Neon|Fly|Ride"] = 3018.75, ["Mega|Fly|Ride"] = 12993.75}},
    ["rbxassetid://15485137935"] = {name = "Fleur De Ice", prices = {["default"] = 13.13, ["Fly"] = 45.69, ["Ride"] = 39.22, ["Fly|Ride"] = 32.82, ["Neon"] = 91.37, ["Neon|Ride"] = 105.17, ["Neon|Fly|Ride"] = 169.16, ["Mega"] = 525, ["Mega|Ride"] = 462, ["Mega|Fly|Ride"] = 484.4}},
    ["rbxassetid://6498256269"] = {name = "Ocean Egg", prices = {["default"] = 17.36}},
    ["rbxassetid://8704877940"] = {name = "Lavender Dragon", prices = {["default"] = 55.13, ["Fly"] = 73.44, ["Ride"] = 73.5, ["Fly|Ride"] = 131.25, ["Neon|Ride"] = 301.88, ["Neon|Fly|Ride"] = 406.88, ["Mega|Fly|Ride"] = 1462.13}},
    ["rbxassetid://13685038182"] = {name = "Leviathan", prices = {["default"] = 55.13, ["Fly"] = 212.43, ["Ride"] = 73.5, ["Fly|Ride"] = 195.57, ["Neon"] = 420.15, ["Neon|Ride"] = 416.49, ["Neon|Fly|Ride"] = 467.4, ["Mega"] = 2140.64, ["Mega|Fly|Ride"] = 2231.25}},
    ["rbxassetid://4797806358"] = {name = "Diamond Dragon", prices = {["default"] = 2.63, ["Fly"] = 26.25, ["Ride"] = 23.15, ["Fly|Ride"] = 43.32, ["Neon"] = 39.26, ["Neon|Ride"] = 42.5, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 252, ["Mega|Fly"] = 283.63, ["Mega|Ride"] = 341.29, ["Mega|Fly|Ride"] = 424.91}},
    ["rbxassetid://5862774327"] = {name = "Cerberus", prices = {["default"] = 57.75, ["Fly"] = 91.34, ["Ride"] = 67.6, ["Fly|Ride"] = 128.63, ["Neon"] = 155.04, ["Neon|Ride"] = 286.78, ["Neon|Fly|Ride"] = 236.25, ["Mega|Fly|Ride"] = 1186.39}},
    ["rbxassetid://74012786571707"] = {name = "Three Blind Mice", prices = {["default"] = 2.63, ["Fly"] = 17.36, ["Ride"] = 35.44, ["Fly|Ride"] = 144.47, ["Neon"] = 26.4, ["Neon|Ride"] = 92.56, ["Neon|Fly|Ride"] = 538.88, ["Mega"] = 135.19, ["Mega|Fly"] = 1133.42, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 820.32}},
    ["rbxassetid://15931348363"] = {name = "Criosphinx", prices = {["default"] = 8.51, ["Fly"] = 48.88, ["Ride"] = 23.39, ["Fly|Ride"] = 75.95, ["Neon"] = 84, ["Neon|Ride"] = 103.69, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 315, ["Mega|Fly|Ride"] = 461.02}},
    ["rbxassetid://118278167134251"] = {name = "Influencer Gibbon", prices = {["default"] = 17.07, ["Ride"] = 37.17, ["Fly|Ride"] = 212.46, ["Neon"] = 155.08, ["Neon|Ride"] = 342.44, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 525, ["Mega|Ride"] = 1515.82}},
    ["rbxassetid://17059982206"] = {name = "Dimorphodon", prices = {["default"] = 15.75, ["Fly"] = 28.34, ["Ride"] = 22.32, ["Fly|Ride"] = 82.95, ["Neon"] = 97.28, ["Neon|Ride"] = 115.5, ["Neon|Fly|Ride"] = 167.83, ["Mega"] = 1062.25, ["Mega|Ride"] = 452.52, ["Mega|Fly|Ride"] = 679.85}},
    ["rbxassetid://119212313534429"] = {name = "Giant Panda", prices = {["default"] = 4462.5, ["Ride"] = 4856.25, ["Fly|Ride"] = 5248.69, ["Neon"] = 35408.4, ["Neon|Fly|Ride"] = 19687.5, ["Mega|Fly|Ride"] = 155794.17}},
    ["rbxassetid://6060998707"] = {name = "Frost Fury", prices = {["default"] = 210.03, ["Fly"] = 237.57, ["Ride"] = 228.38, ["Fly|Ride"] = 223.13, ["Neon"] = 525, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 524.99, ["Mega|Fly|Ride"] = 1706.25}},
    ["rbxassetid://88882779021298"] = {name = "Kitty Bat", prices = {["default"] = 18.83, ["Fly"] = 64.32, ["Ride"] = 47.56, ["Fly|Ride"] = 116.82, ["Neon"] = 54.95, ["Neon|Fly"] = 142.35, ["Neon|Ride"] = 99.87, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 253.32, ["Mega|Fly"] = 454.64, ["Mega|Ride"] = 279.72, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://16441372760"] = {name = "Diamond Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 20.2, ["Ride"] = 15.94, ["Fly|Ride"] = 84.73, ["Neon"] = 21, ["Neon|Ride"] = 184.79, ["Mega"] = 113.67}},
    ["rbxassetid://3199974169"] = {name = "Royal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://84714602656867"] = {name = "Slimingo", prices = {["default"] = 23.05, ["Fly"] = 120.73, ["Ride"] = 59.07, ["Fly|Ride"] = 127.32, ["Neon"] = 103.69, ["Neon|Fly"] = 308.9, ["Neon|Ride"] = 115.24, ["Neon|Fly|Ride"] = 183.74, ["Mega"] = 315, ["Mega|Ride"] = 354.63, ["Mega|Fly|Ride"] = 341.25}},
    ["rbxassetid://3409443710"] = {name = "Giraffe", prices = {["default"] = 18571.88, ["Ride"] = 14529.38, ["Fly|Ride"] = 10631.25, ["Neon|Fly|Ride"] = 23625, ["Mega|Fly|Ride"] = 106223.06}},
    ["rbxassetid://121215031043780"] = {name = "Velocirooster", prices = {["default"] = 74.37, ["Ride"] = 96.27, ["Fly|Ride"] = 185.11, ["Neon"] = 447.71, ["Neon|Ride"] = 401.63, ["Neon|Fly|Ride"] = 473.78, ["Mega"] = 2548.3, ["Mega|Fly|Ride"] = 1697.13}},
    ["rbxassetid://5067925034"] = {name = "Ninja Monkey", prices = {["default"] = 39.29, ["Fly"] = 99.8, ["Ride"] = 36.01, ["Fly|Ride"] = 100.42, ["Neon"] = 386.25, ["Neon|Fly"] = 462.76, ["Neon|Ride"] = 283.63, ["Neon|Fly|Ride"] = 327.28, ["Mega|Fly|Ride"] = 1222.55}},
    ["rbxassetid://10618035564"] = {name = "Baku", prices = {["default"] = 8.33, ["Ride"] = 23.63, ["Fly|Ride"] = 62.49, ["Neon"] = 59.78, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 140.22, ["Mega"] = 2549.37, ["Mega|Ride"] = 339.93, ["Mega|Fly|Ride"] = 414.9}},
    ["rbxassetid://13665641282"] = {name = "Shark Puppy", prices = {["default"] = 386.36, ["Fly"] = 849.71, ["Ride"] = 417.57, ["Fly|Ride"] = 534.7, ["Neon"] = 1312.5, ["Neon|Ride"] = 1260, ["Neon|Fly|Ride"] = 1443.75, ["Mega|Fly|Ride"] = 4959.94}},
    ["rbxassetid://119447343321908"] = {name = "Tealwood Monster", prices = {["default"] = 3.93, ["Ride"] = 27.63, ["Fly|Ride"] = 72.9, ["Neon"] = 17.05, ["Neon|Ride"] = 73.5, ["Mega"] = 106.23, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 299.25}},
    ["rbxassetid://85568505745239"] = {name = "Latte Kitsune", prices = {["default"] = 105, ["Ride"] = 102.89, ["Fly|Ride"] = 170.89, ["Neon"] = 426.57, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 426.56, ["Mega"] = 2195.72, ["Mega|Ride"] = 1544.5, ["Mega|Fly|Ride"] = 1557.55}},
    ["rbxassetid://3181727727"] = {name = "Griffin", prices = {["default"] = 11.69, ["Fly"] = 15.75, ["Ride"] = 15.84, ["Fly|Ride"] = 39.38, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 84.98, ["Mega"] = 2549.37, ["Mega|Fly|Ride"] = 409.55}},
    ["rbxassetid://4822753215"] = {name = "Golden Egg", prices = {["default"] = 10.5}},
    ["rbxassetid://116463571924920"] = {name = "Prismatic Butterfly", prices = {["default"] = 61.41, ["Fly"] = 157.49, ["Ride"] = 88.17, ["Fly|Ride"] = 525, ["Neon"] = 192.94, ["Neon|Fly"] = 359.94, ["Neon|Ride"] = 326.12, ["Neon|Fly|Ride"] = 308.9, ["Mega"] = 1961.95, ["Mega|Ride"] = 2231.25, ["Mega|Fly|Ride"] = 1388.25}},
    ["rbxassetid://8596153183"] = {name = "Chameleon", prices = {["default"] = 12.74, ["Ride"] = 31.25, ["Fly|Ride"] = 66.83, ["Neon"] = 78.75, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 144.38, ["Mega"] = 386.67, ["Mega|Ride"] = 424.91, ["Mega|Fly|Ride"] = 459.37}},
    ["rbxassetid://110774856122162"] = {name = "Gemstone Egg", prices = {["default"] = 17.03}},
    ["rbxassetid://14892649590"] = {name = "Dire Stag", prices = {["default"] = 18.38, ["Fly"] = 210, ["Ride"] = 39.38, ["Fly|Ride"] = 123.8, ["Neon"] = 201.31, ["Neon|Ride"] = 135.23, ["Neon|Fly|Ride"] = 216.35, ["Mega"] = 691.53, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 591.94}},
    ["rbxassetid://106744890070136"] = {name = "Oakee Wizard", prices = {["default"] = 3.29, ["Ride"] = 24.45, ["Neon"] = 17.05, ["Neon|Ride"] = 142.35, ["Neon|Fly|Ride"] = 321.57, ["Mega"] = 99.75, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 393.1}},
    ["rbxassetid://9938967576"] = {name = "Chocolate Chow-Chow", prices = {["default"] = 10.63, ["Ride"] = 23.15, ["Fly|Ride"] = 76.39, ["Neon"] = 71.14, ["Neon|Ride"] = 63, ["Neon|Fly|Ride"] = 211.39, ["Mega"] = 671.34, ["Mega|Ride"] = 617.78, ["Mega|Fly|Ride"] = 708.52}},
    ["rbxassetid://9174893483"] = {name = "Mechapup", prices = {["default"] = 262.5, ["Fly"] = 424.86, ["Ride"] = 199.49, ["Fly|Ride"] = 305.42, ["Neon"] = 1557.25, ["Neon|Fly|Ride"] = 2302.13, ["Mega|Fly|Ride"] = 6407.39}},
    ["rbxassetid://15292843858"] = {name = "Mecha Meow", prices = {["default"] = 22.32, ["Ride"] = 41.97, ["Fly|Ride"] = 138.76, ["Neon"] = 253.32, ["Neon|Ride"] = 212.46, ["Neon|Fly|Ride"] = 142.35, ["Mega|Ride"] = 472.5, ["Mega|Fly|Ride"] = 633.1}},
    ["rbxassetid://15931200262"] = {name = "Cactus Friend", prices = {["default"] = 39.37, ["Ride"] = 45.94, ["Fly|Ride"] = 120.02, ["Neon"] = 212.36, ["Neon|Ride"] = 206.07, ["Neon|Fly|Ride"] = 462.76, ["Mega|Ride"] = 721.88, ["Mega|Fly|Ride"] = 765.89}},
    ["rbxassetid://127221459636244"] = {name = "Strawberry Shortcake Ducky", prices = {["default"] = 22.88, ["Ride"] = 72.19, ["Fly|Ride"] = 165.73, ["Neon"] = 99.75, ["Neon|Fly"] = 241.15, ["Neon|Ride"] = 90.04, ["Neon|Fly|Ride"] = 341.25, ["Mega"] = 288.75, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://4470748644"] = {name = "Frost Dragon", prices = {["default"] = 11287.5, ["Fly"] = 9554.32, ["Ride"] = 13125, ["Fly|Ride"] = 7218.75, ["Neon|Fly|Ride"] = 14240.63, ["Mega|Fly|Ride"] = 41998.95}},
    ["rbxassetid://15365667976"] = {name = "Chocolate Chip Bat Dragon", prices = {["default"] = 1593.17, ["Fly"] = 1885.25, ["Ride"] = 1442.32, ["Fly|Ride"] = 1417.5, ["Neon"] = 7712.78, ["Neon|Fly|Ride"] = 3478.13, ["Mega|Fly|Ride"] = 13912.5}},
    ["rbxassetid://16898343164"] = {name = "Pirate Ghost Capuchin Monkey", prices = {["default"] = 376, ["Ride"] = 370.17, ["Fly|Ride"] = 491.82, ["Neon"] = 1414.61, ["Neon|Ride"] = 1042.06, ["Neon|Fly|Ride"] = 1289.14, ["Mega"] = 14437.5, ["Mega|Fly|Ride"] = 6090.84}},
    ["rbxassetid://6404812772"] = {name = "Golden Ladybug", prices = {["default"] = 9.08, ["Fly"] = 23.15, ["Ride"] = 21.25, ["Fly|Ride"] = 39.37, ["Neon|Ride"] = 92.56, ["Neon|Fly|Ride"] = 160.55, ["Mega|Ride"] = 565.11, ["Mega|Fly|Ride"] = 577.53}},
    ["rbxassetid://95029455226760"] = {name = "Easter Bunny", prices = {["default"] = 3.93, ["Fly"] = 91.88, ["Ride"] = 28.88, ["Neon"] = 17.07, ["Neon|Ride"] = 69.88, ["Neon|Fly|Ride"] = 201.31, ["Mega"] = 91.88, ["Mega|Ride"] = 131.24, ["Mega|Fly|Ride"] = 252.82}},
    ["rbxassetid://5307473113"] = {name = "Kitsune", prices = {["default"] = 30.19, ["Fly"] = 39.35, ["Ride"] = 38.06, ["Fly|Ride"] = 84, ["Neon|Fly"] = 185.91, ["Neon|Ride"] = 155.04, ["Neon|Fly|Ride"] = 142.35, ["Mega|Ride"] = 632.81, ["Mega|Fly|Ride"] = 485.63}},
    ["rbxassetid://4797806780"] = {name = "Golden Dragon", prices = {["default"] = 2.35, ["Fly"] = 17.05, ["Ride"] = 15.94, ["Fly|Ride"] = 33.71, ["Neon"] = 20.2, ["Neon|Ride"] = 34.12, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 157.22, ["Mega|Ride"] = 157.22, ["Mega|Fly|Ride"] = 285.37}},
    ["rbxassetid://135649428081307"] = {name = "Sakura Spirit", prices = {["default"] = 249.38, ["Fly"] = 287.84, ["Ride"] = 266.37, ["Fly|Ride"] = 252.56, ["Neon|Fly"] = 1049.5, ["Neon|Ride"] = 925.5, ["Neon|Fly|Ride"] = 899.07, ["Mega|Fly|Ride"] = 4444.13}},
    ["rbxassetid://11109110190"] = {name = "White Amazon", prices = {["default"] = 15.74, ["Fly"] = 32.82, ["Ride"] = 30.19, ["Fly|Ride"] = 99.87, ["Neon"] = 85.32, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 171.23, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 521.07}},
    ["rbxassetid://9475753542"] = {name = "Golden Albatross", prices = {["default"] = 10.5, ["Fly"] = 24.45, ["Ride"] = 20.14, ["Fly|Ride"] = 40.48, ["Neon"] = 99.87, ["Neon|Fly"] = 113.64, ["Neon|Ride"] = 71.18, ["Neon|Fly|Ride"] = 127.42, ["Mega"] = 1575, ["Mega|Ride"] = 538.57, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://12778628831"] = {name = "Emperor Gorilla", prices = {["default"] = 454.32, ["Fly"] = 656.25, ["Ride"] = 454.6, ["Fly|Ride"] = 480.15, ["Mega|Ride"] = 6633.43, ["Mega|Fly|Ride"] = 7081.9}},
    ["rbxassetid://13672542902"] = {name = "Hot Doggo", prices = {["default"] = 1299.38, ["Ride"] = 1228.5, ["Fly|Ride"] = 1271.82, ["Neon"] = 4971.25, ["Neon|Ride"] = 3365.17, ["Neon|Fly|Ride"] = 3504.32, ["Mega|Fly|Ride"] = 14871.24}},
    ["rbxassetid://8070897995"] = {name = "Ice Golem", prices = {["default"] = 42.5, ["Fly"] = 66.47, ["Ride"] = 52.5, ["Fly|Ride"] = 78.75, ["Neon"] = 505.64, ["Neon|Ride"] = 278.32, ["Neon|Fly|Ride"] = 210, ["Mega|Fly|Ride"] = 994.88}},
    ["rbxassetid://128225904426926"] = {name = "Rose Dragon", prices = {["default"] = 216.33, ["Fly"] = 212.43, ["Ride"] = 170.63, ["Fly|Ride"] = 247.58, ["Neon"] = 779.69, ["Neon|Fly"] = 740.4, ["Neon|Ride"] = 694.71, ["Neon|Fly|Ride"] = 647.73, ["Mega|Fly|Ride"] = 2931.77}},
    ["rbxassetid://13883274830"] = {name = "Pirate Hermit Crab", prices = {["default"] = 27.57, ["Ride"] = 28.69, ["Fly|Ride"] = 123.79, ["Neon"] = 397.24, ["Neon|Ride"] = 136.4, ["Neon|Fly|Ride"] = 159.28, ["Mega"] = 924, ["Mega|Ride"] = 920.97, ["Mega|Fly|Ride"] = 956.02}},
    ["rbxassetid://95213400890066"] = {name = "Diamond Hummingbird", prices = {["default"] = 153.5, ["Ride"] = 223.13, ["Fly|Ride"] = 597.19, ["Neon"] = 1554.06, ["Neon|Fly|Ride"] = 1686.46, ["Mega|Fly|Ride"] = 3858.15}},
    ["rbxassetid://10453528102"] = {name = "Diamond Butterfly", prices = {["default"] = 1509.38, ["Ride"] = 1839.57, ["Fly|Ride"] = 1968.75, ["Mega|Fly|Ride"] = 30541.05}},
    ["rbxassetid://12778628650"] = {name = "Astronaut Gorilla", prices = {["default"] = 71.35, ["Ride"] = 53.8, ["Fly|Ride"] = 142.35, ["Neon"] = 212.42, ["Neon|Ride"] = 423.63, ["Neon|Fly|Ride"] = 476.96, ["Mega"] = 1699.59, ["Mega|Ride"] = 2336.92, ["Mega|Fly|Ride"] = 1412.78}},
    ["rbxassetid://4708551306"] = {name = "Kangaroo", prices = {["default"] = 564.38, ["Ride"] = 565.68, ["Fly|Ride"] = 643.13, ["Neon|Ride"] = 1543.26, ["Neon|Fly|Ride"] = 1168.11, ["Mega|Fly|Ride"] = 2880.94}},
    ["rbxassetid://9542440966"] = {name = "Capricorn", prices = {["default"] = 33.56, ["Fly"] = 46.28, ["Ride"] = 45.94, ["Fly|Ride"] = 92.55, ["Neon"] = 143.41, ["Neon|Ride"] = 201.85, ["Neon|Fly|Ride"] = 201.85, ["Mega"] = 637.35, ["Mega|Fly|Ride"] = 721.9}},
    ["rbxassetid://9678195673"] = {name = "Ancient Dragon", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 17.07, ["Fly|Ride"] = 46.29, ["Neon"] = 17.01, ["Neon|Fly"] = 155.04, ["Neon|Ride"] = 36.75, ["Neon|Fly|Ride"] = 82.11, ["Mega"] = 94.45, ["Mega|Ride"] = 127.35, ["Mega|Fly|Ride"] = 229.69}},
    ["rbxassetid://132388343771587"] = {name = "Kelp Captain", prices = {["default"] = 31.37, ["Ride"] = 66.94, ["Fly|Ride"] = 244.13, ["Neon"] = 192.05, ["Neon|Ride"] = 509.88, ["Neon|Fly|Ride"] = 906.98, ["Mega"] = 1387.71, ["Mega|Ride"] = 1017.63, ["Mega|Fly|Ride"] = 1060.5}},
    ["rbxassetid://15148532648"] = {name = "Werewolf", prices = {["default"] = 498.75, ["Fly"] = 748.41, ["Ride"] = 448.32, ["Fly|Ride"] = 498.75, ["Neon"] = 2139.35, ["Neon|Ride"] = 1898.23, ["Neon|Fly|Ride"] = 1680, ["Mega|Fly|Ride"] = 7081.9}},
    ["rbxassetid://86323568215409"] = {name = "Tortoiseshell Guinea Pig", prices = {["default"] = 352.8, ["Ride"] = 496.13, ["Fly|Ride"] = 609.74, ["Neon|Fly|Ride"] = 1417.03, ["Mega|Fly|Ride"] = 7365.51}},
    ["rbxassetid://5973019152"] = {name = "Robo Dog", prices = {["default"] = 10.37, ["Fly"] = 20.19, ["Ride"] = 18.38, ["Fly|Ride"] = 40.37, ["Neon"] = 117.92, ["Neon|Ride"] = 113.38, ["Neon|Fly|Ride"] = 115.5, ["Mega|Fly|Ride"] = 468.09}},
    ["rbxassetid://7734928470"] = {name = "Halloween Golden Mummy Cat", prices = {["default"] = 7.5, ["Ride"] = 19.26, ["Fly|Ride"] = 57.38, ["Neon"] = 79.68, ["Neon|Ride"] = 76.13, ["Neon|Fly|Ride"] = 150.93, ["Mega"] = 708.52, ["Mega|Ride"] = 354.8, ["Mega|Fly|Ride"] = 375.87}},
    ["rbxassetid://137429532189183"] = {name = "Fire Stallion", prices = {["default"] = 3.12, ["Ride"] = 21.26, ["Fly|Ride"] = 66.66, ["Neon"] = 17.07, ["Neon|Fly"] = 71.08, ["Neon|Ride"] = 31.5, ["Neon|Fly|Ride"] = 124.69, ["Mega"] = 108.76, ["Mega|Ride"] = 137.37, ["Mega|Fly|Ride"] = 263.55}},
    ["rbxassetid://7215324578"] = {name = "Axolotl", prices = {["default"] = 35.41, ["Fly"] = 46.26, ["Ride"] = 41.13, ["Fly|Ride"] = 85.24, ["Neon|Ride"] = 153.57, ["Neon|Fly|Ride"] = 169.98, ["Mega|Fly|Ride"] = 759.42}},
    ["rbxassetid://111805565268081"] = {name = "Black Widow", prices = {["default"] = 26.24, ["Ride"] = 40.69, ["Fly|Ride"] = 617.78, ["Neon"] = 144.41, ["Neon|Ride"] = 406.88, ["Neon|Fly|Ride"] = 424.91, ["Mega|Ride"] = 977.82, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://103653773461193"] = {name = "Sunglider", prices = {["default"] = 10.5, ["Fly"] = 39.38, ["Ride"] = 27.57, ["Fly|Ride"] = 81.38, ["Neon"] = 49.2, ["Neon|Fly"] = 92.93, ["Neon|Ride"] = 82.87, ["Neon|Fly|Ride"] = 154.87, ["Mega"] = 393.75, ["Mega|Ride"] = 313.37, ["Mega|Fly|Ride"] = 400.3}},
    ["rbxassetid://6498256069"] = {name = "Shark", prices = {["default"] = 22.32, ["Fly"] = 42.5, ["Ride"] = 33.69, ["Fly|Ride"] = 77.53, ["Neon"] = 210.24, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 187.03, ["Mega"] = 2100, ["Mega|Fly|Ride"] = 623.44}},
    ["rbxassetid://8663440945"] = {name = "Lunar Gold Tiger", prices = {["default"] = 2.1, ["Fly"] = 430.5, ["Ride"] = 18.38, ["Fly|Ride"] = 44.63, ["Neon"] = 26.25, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 133.76, ["Mega"] = 1698.77, ["Mega|Ride"] = 462.76, ["Mega|Fly|Ride"] = 411.1}},
    ["rbxassetid://94185217299816"] = {name = "Dracula Parrot", prices = {["default"] = 3.54, ["Ride"] = 22.32, ["Fly|Ride"] = 129.94, ["Neon"] = 19.69, ["Neon|Fly"] = 154.5, ["Neon|Ride"] = 47.25, ["Neon|Fly|Ride"] = 144.38, ["Mega"] = 154.95, ["Mega|Fly"] = 1133.42, ["Mega|Ride"] = 170.46, ["Mega|Fly|Ride"] = 297.44}},
    ["rbxassetid://4621220431"] = {name = "Golden Rat", prices = {["default"] = 32.44, ["Fly"] = 38.26, ["Ride"] = 37.99, ["Fly|Ride"] = 72.19, ["Neon"] = 223.09, ["Neon|Ride"] = 204.68, ["Neon|Fly|Ride"] = 212.46, ["Mega|Fly|Ride"] = 786.19}},
    ["rbxassetid://11506045996"] = {name = "Strawberry Shortcake Bat Dragon", prices = {["default"] = 1575, ["Fly"] = 2385.5, ["Ride"] = 1422.64, ["Fly|Ride"] = 1456.88, ["Neon|Fly|Ride"] = 3478.13, ["Mega|Fly|Ride"] = 13277.9}},
    ["rbxassetid://11758583912"] = {name = "Winged Tiger", prices = {["default"] = 418.69, ["Fly"] = 439.45, ["Ride"] = 396.77, ["Fly|Ride"] = 418.69, ["Neon|Ride"] = 2394.29, ["Neon|Fly|Ride"] = 1680, ["Mega|Fly|Ride"] = 6928.69}},
    ["rbxassetid://101160794933271"] = {name = "Matcha Cat", prices = {["default"] = 183.75, ["Fly"] = 262.5, ["Ride"] = 240.19, ["Fly|Ride"] = 282.19, ["Neon"] = 787.5, ["Neon|Ride"] = 1019.75, ["Neon|Fly|Ride"] = 1222.55, ["Mega|Fly|Ride"] = 4586.67}},
    ["rbxassetid://13892790514"] = {name = "Urban Egg", prices = {["default"] = 32.82}},
    ["rbxassetid://13104109574"] = {name = "Spinosaurus", prices = {["default"] = 21.73, ["Ride"] = 27.57, ["Fly|Ride"] = 108.75, ["Neon"] = 272.11, ["Neon|Ride"] = 171.55, ["Neon|Fly|Ride"] = 253.87, ["Mega"] = 1219.34, ["Mega|Fly|Ride"] = 1231.13}},
    ["rbxassetid://4115248712"] = {name = "Shadow Dragon", prices = {["default"] = 29738.89, ["Fly"] = 32812.5, ["Ride"] = 34781.25, ["Fly|Ride"] = 15225, ["Neon|Fly|Ride"] = 34551.87, ["Mega|Fly|Ride"] = 89250}},
    ["rbxassetid://71457697470071"] = {name = "Arctic Dusk Dragon", prices = {["default"] = 142.34, ["Fly"] = 200.82, ["Ride"] = 184.82, ["Fly|Ride"] = 224.44, ["Neon"] = 636.49, ["Neon|Fly"] = 1089.78, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 420, ["Mega"] = 2974.27, ["Mega|Ride"] = 2161.02, ["Mega|Fly|Ride"] = 1627.5}},
    ["rbxassetid://8566683457"] = {name = "Giant Gold Scarab", prices = {["default"] = 201.29, ["Ride"] = 212.43, ["Fly|Ride"] = 212.46, ["Neon|Fly|Ride"] = 1697.13}},
    ["rbxassetid://16116063171"] = {name = "Rainbow Dragon", prices = {["default"] = 99.75, ["Fly"] = 424.86, ["Ride"] = 112.88, ["Fly|Ride"] = 169.95, ["Neon|Ride"] = 525.74, ["Neon|Fly|Ride"] = 462.52, ["Mega"] = 14163.79, ["Mega|Fly|Ride"] = 2104.71}},
    ["rbxassetid://9938967130"] = {name = "Black Chow-Chow", prices = {["default"] = 14.44, ["Fly"] = 60.17, ["Ride"] = 31.87, ["Fly|Ride"] = 72.45, ["Neon"] = 65.63, ["Neon|Ride"] = 73.5, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 424.91, ["Mega|Ride"] = 461.02, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://116467943923352"] = {name = "Haetae", prices = {["default"] = 3925.59, ["Ride"] = 3937.5, ["Fly|Ride"] = 3543.75, ["Neon|Fly|Ride"] = 28326.51, ["Mega|Fly|Ride"] = 56653.01}},
    ["rbxassetid://6531232495"] = {name = "Peacock", prices = {["default"] = 19.94, ["Fly"] = 42.5, ["Ride"] = 26.25, ["Fly|Ride"] = 57.37, ["Neon"] = 152.87, ["Neon|Ride"] = 127.49, ["Neon|Fly|Ride"] = 141.75, ["Mega|Fly|Ride"] = 554.93}},
    ["rbxassetid://12557346746"] = {name = "Naga Dragon", prices = {["default"] = 30.09, ["Fly"] = 74.37, ["Ride"] = 35.68, ["Fly|Ride"] = 77.53, ["Neon"] = 201.31, ["Neon|Fly|Ride"] = 210, ["Mega|Ride"] = 1273.63, ["Mega|Fly|Ride"] = 1374.54}},
    ["rbxassetid://127697654557674"] = {name = "Candicorn", prices = {["default"] = 486.28, ["Ride"] = 538.13, ["Fly|Ride"] = 603.75, ["Neon"] = 1515.82, ["Neon|Ride"] = 1179.94, ["Neon|Fly|Ride"] = 1258.74, ["Mega"] = 4957.45, ["Mega|Ride"] = 4672.77, ["Mega|Fly|Ride"] = 4305}},
    ["rbxassetid://4281674580"] = {name = "King Bee", prices = {["default"] = 12.74, ["Fly"] = 23.15, ["Ride"] = 19.69, ["Fly|Ride"] = 46.29, ["Neon|Ride"] = 77.52, ["Neon|Fly|Ride"] = 105, ["Mega|Ride"] = 590.61, ["Mega|Fly|Ride"] = 694.13}},
    ["rbxassetid://17822543288"] = {name = "Blue Betta Fish", prices = {["default"] = 11.54, ["Ride"] = 21.11, ["Fly|Ride"] = 138.11, ["Neon|Ride"] = 111.57, ["Mega"] = 1104.74, ["Mega|Fly|Ride"] = 840}},
    ["rbxassetid://102300026415493"] = {name = "Moose Calf", prices = {["default"] = 84.98, ["Fly"] = 231.35, ["Ride"] = 91.01, ["Fly|Ride"] = 127.49, ["Neon"] = 925.39, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 462.46, ["Mega|Fly|Ride"] = 1981.88}},
    ["rbxassetid://78419574214060"] = {name = "Christmas Spirit", prices = {["default"] = 19.69, ["Fly"] = 95.75, ["Ride"] = 52.5, ["Fly|Ride"] = 152.24, ["Neon"] = 63.66, ["Neon|Fly"] = 144.38, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 201.58, ["Mega"] = 182.7, ["Mega|Fly"] = 609.74, ["Mega|Ride"] = 223.13, ["Mega|Fly|Ride"] = 374.07}},
    ["rbxassetid://130642623661179"] = {name = "Cryptid", prices = {["default"] = 3675, ["Ride"] = 3346.88, ["Fly|Ride"] = 3123.75, ["Neon"] = 12340.21, ["Neon|Ride"] = 16968.8, ["Neon|Fly|Ride"] = 7743.75, ["Mega"] = 63733.84, ["Mega|Fly|Ride"] = 33987.3}},
    ["rbxassetid://101130894252942"] = {name = "Peach Owl", prices = {["default"] = 36.8, ["Fly"] = 210, ["Ride"] = 43.32, ["Fly|Ride"] = 220.5, ["Neon"] = 104.9, ["Neon|Ride"] = 231.39, ["Neon|Fly|Ride"] = 208.69, ["Mega|Fly|Ride"] = 1041.18}},
    ["rbxassetid://4440866649"] = {name = "Owl", prices = {["default"] = 7651.88, ["Ride"] = 7596.18, ["Fly|Ride"] = 6090, ["Neon|Fly|Ride"] = 14698.69, ["Mega|Fly|Ride"] = 60192.38}},
    ["rbxassetid://6836687169"] = {name = "Golden Griffin", prices = {["default"] = 2.1, ["Fly"] = 15.62, ["Ride"] = 15.94, ["Fly|Ride"] = 36.75, ["Neon"] = 17.07, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 27.6, ["Neon|Fly|Ride"] = 91.35, ["Mega"] = 127.49, ["Mega|Ride"] = 142.35, ["Mega|Fly|Ride"] = 216.35}},
    ["rbxassetid://76198828333546"] = {name = "Hippogriff", prices = {["default"] = 15.31, ["Fly"] = 21.26, ["Ride"] = 28.69, ["Fly|Ride"] = 48.57, ["Neon"] = 129.94, ["Neon|Fly"] = 419.6, ["Neon|Ride"] = 195.47, ["Neon|Fly|Ride"] = 155.04, ["Mega|Ride"] = 1286.93, ["Mega|Fly|Ride"] = 508.82}},
    ["rbxassetid://112567270488274"] = {name = "Crystal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://10695038557"] = {name = "Maneki-Neko", prices = {["default"] = 11.84, ["Ride"] = 26.23, ["Fly|Ride"] = 98.44, ["Neon"] = 57.38, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 191.22, ["Mega"] = 627.79, ["Mega|Ride"] = 482.27, ["Mega|Fly|Ride"] = 694.13}},
    ["rbxassetid://16911441596"] = {name = "Royal Capuchin Monkey", prices = {["default"] = 28.69, ["Fly"] = 112.27, ["Ride"] = 42.5, ["Fly|Ride"] = 78.75, ["Neon"] = 105, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 231.39, ["Mega"] = 735, ["Mega|Ride"] = 728.72, ["Mega|Fly|Ride"] = 774.38}},
    ["rbxassetid://6963387165"] = {name = "Cobra", prices = {["default"] = 7.87, ["Fly"] = 34.21, ["Ride"] = 18.2, ["Fly|Ride"] = 41.88, ["Neon"] = 57.86, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 83.31, ["Mega"] = 1134.48, ["Mega|Ride"] = 534.32, ["Mega|Fly|Ride"] = 617.78}},
    ["rbxassetid://3409444171"] = {name = "Safari Egg", prices = {["default"] = 7875}},
    ["rbxassetid://3743740864"] = {name = "Jungle Egg", prices = {["default"] = 3576.12}},
    ["rbxassetid://10321884333"] = {name = "Japan Egg", prices = {["default"] = 19.69}},
    ["rbxassetid://11109117895"] = {name = "Diamond Amazon", prices = {["default"] = 308.86, ["Fly"] = 326.08, ["Ride"] = 213.94, ["Fly|Ride"] = 280.44, ["Neon|Ride"] = 1699.59, ["Neon|Fly|Ride"] = 1699.59}},
    ["rbxassetid://102144672439627"] = {name = "Berry Cool Cube", prices = {["default"] = 13.13, ["Fly"] = 131.72, ["Ride"] = 24.68, ["Fly|Ride"] = 142.35, ["Neon"] = 91.2, ["Neon|Ride"] = 103.89, ["Neon|Fly|Ride"] = 202.91, ["Mega"] = 454.42, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 456.98}},
    ["rbxassetid://17183502626"] = {name = "Garden Egg", prices = {["default"] = 10.63}},
    ["rbxassetid://16722909609"] = {name = "Striped Eggy", prices = {["default"] = 15.74, ["Ride"] = 26.23, ["Neon"] = 262.5, ["Neon|Ride"] = 249.38, ["Mega"] = 386.4, ["Mega|Fly"] = 843.43, ["Mega|Fly|Ride"] = 849.8}},
    ["rbxassetid://4440866155"] = {name = "Farm Egg", prices = {["default"] = 2231.25}},
    ["rbxassetid://88361277330582"] = {name = "Naughty Mistletroll", prices = {["default"] = 72.19, ["Ride"] = 144.69, ["Fly|Ride"] = 290.35, ["Neon"] = 423.51, ["Neon|Ride"] = 424.91, ["Neon|Fly|Ride"] = 840, ["Mega|Fly|Ride"] = 1232.2}},
    ["rbxassetid://12778919221"] = {name = "Yule Log Dog", prices = {["default"] = 54.17, ["Ride"] = 64.32, ["Fly|Ride"] = 157.5, ["Neon"] = 276.19, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 698.96, ["Mega|Ride"] = 1019.75, ["Mega|Fly|Ride"] = 998.82}},
    ["rbxassetid://13104112588"] = {name = "Owlbear", prices = {["default"] = 157.5, ["Ride"] = 131.25, ["Fly|Ride"] = 210, ["Neon"] = 800.1, ["Neon|Ride"] = 854.05, ["Neon|Fly|Ride"] = 786.19, ["Mega"] = 3314.17, ["Mega|Fly|Ride"] = 2821.88}},
    ["rbxassetid://11192035130"] = {name = "Undead Jousting Horse", prices = {["default"] = 924.2, ["Fly"] = 2549.07, ["Ride"] = 935.39, ["Fly|Ride"] = 931.88, ["Neon|Fly|Ride"] = 3281.25, ["Mega|Fly|Ride"] = 22210.52}},
    ["rbxassetid://106575933009346"] = {name = "Fairytale Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://96044273915258"] = {name = "Endangered Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://129993159377616"] = {name = "Peahen", prices = {["default"] = 11.81, ["Ride"] = 42.5, ["Fly|Ride"] = 84.99, ["Neon"] = 99.17, ["Neon|Ride"] = 273.78, ["Neon|Fly|Ride"] = 437.07, ["Mega"] = 925.5, ["Mega|Ride"] = 472.5, ["Mega|Fly|Ride"] = 708.52}},
    ["rbxassetid://12732812236"] = {name = "Tio De Nadal", prices = {["default"] = 367.5, ["Fly"] = 2100, ["Ride"] = 446.1, ["Fly|Ride"] = 328.13, ["Neon"] = 2506.88, ["Neon|Ride"] = 2160.59, ["Neon|Fly|Ride"] = 2549.37, ["Mega|Fly|Ride"] = 9914.88}},
    ["rbxassetid://13936755787"] = {name = "Wrapped Doll", prices = {["default"] = 31.87}},
    ["rbxassetid://136441478335419"] = {name = "Emberlight", prices = {["default"] = 10.49, ["Ride"] = 28.88, ["Fly|Ride"] = 106.45, ["Neon"] = 49.5, ["Neon|Ride"] = 148.62, ["Neon|Fly|Ride"] = 308.9, ["Mega"] = 313.05, ["Mega|Ride"] = 441.91, ["Mega|Fly|Ride"] = 445.05}},
    ["rbxassetid://17120184484"] = {name = "Rosy Maple Moth", prices = {["default"] = 9.18, ["Fly"] = 347.03, ["Ride"] = 22.32, ["Fly|Ride"] = 65.63, ["Neon"] = 37.03, ["Neon|Ride"] = 69.57, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 269.07, ["Mega|Ride"] = 247.58, ["Mega|Fly|Ride"] = 345.19}},
    ["rbxassetid://15932251755"] = {name = "Royal Desert Egg", prices = {["default"] = 68.25}},
    ["rbxassetid://8143039289"] = {name = "Golden Walrus", prices = {["default"] = 17.78, ["Ride"] = 19.69, ["Fly|Ride"] = 71.18, ["Neon"] = 155.04, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 212.46, ["Mega"] = 823.25, ["Mega|Ride"] = 1204.59, ["Mega|Fly|Ride"] = 712.78}},
    ["rbxassetid://12187391973"] = {name = "Firefly", prices = {["default"] = 23.15, ["Fly"] = 26.25, ["Ride"] = 26.25, ["Fly|Ride"] = 59.07, ["Neon"] = 121.11, ["Neon|Fly"] = 140.22, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 164.07, ["Mega"] = 992.14, ["Mega|Ride"] = 820.05, ["Mega|Fly|Ride"] = 643.13}},
    ["rbxassetid://3743647944"] = {name = "Parrot", prices = {["default"] = 8095.88, ["Fly"] = 12993.75, ["Ride"] = 5511.19, ["Fly|Ride"] = 4725, ["Neon|Ride"] = 14163.79, ["Neon|Fly|Ride"] = 9419.82, ["Mega|Fly|Ride"] = 30697.23}},
    ["rbxassetid://128454622445076"] = {name = "Dimension Drifter", prices = {["default"] = 4.87, ["Fly"] = 42.2, ["Ride"] = 26.25, ["Fly|Ride"] = 60.38, ["Neon"] = 32.82, ["Neon|Fly"] = 136.53, ["Neon|Ride"] = 69.43, ["Neon|Fly|Ride"] = 105, ["Mega"] = 271.88, ["Mega|Ride"] = 283.63, ["Mega|Fly|Ride"] = 424.91}},
    ["rbxassetid://15931761708"] = {name = "Desert Egg", prices = {["default"] = 25.51}},
    ["rbxassetid://17747001377"] = {name = "Majestic Pony", prices = {["default"] = 92.87, ["Fly"] = 376, ["Ride"] = 127.47, ["Fly|Ride"] = 202.29, ["Neon"] = 708.52, ["Neon|Ride"] = 471.45, ["Neon|Fly|Ride"] = 517.13, ["Mega"] = 2231.25, ["Mega|Fly|Ride"] = 1915.16}},
    ["rbxassetid://94487786469241"] = {name = "Vanilla Penguin", prices = {["default"] = 62.47, ["Fly"] = 106.22, ["Ride"] = 77.44, ["Fly|Ride"] = 184.82, ["Neon"] = 238.88, ["Neon|Ride"] = 169.58, ["Neon|Fly|Ride"] = 315, ["Mega"] = 1119.6, ["Mega|Ride"] = 1125.98, ["Mega|Fly|Ride"] = 1042.74}},
    ["rbxassetid://6498256211"] = {name = "Octopus", prices = {["default"] = 14.44, ["Fly"] = 70.88, ["Ride"] = 24.94, ["Fly|Ride"] = 53.82, ["Neon"] = 99.87, ["Neon|Ride"] = 123.16, ["Neon|Fly|Ride"] = 144.38, ["Mega"] = 590.63, ["Mega|Ride"] = 705.33, ["Mega|Fly|Ride"] = 564}},
    ["rbxassetid://110654583245787"] = {name = "Sea Turtle", prices = {["default"] = 3.29, ["Fly"] = 84.98, ["Ride"] = 22.41, ["Fly|Ride"] = 76.5, ["Neon"] = 11.82, ["Neon|Fly"] = 155.04, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 135.99, ["Mega"] = 91.88, ["Mega|Fly"] = 157.22, ["Mega|Ride"] = 141.75, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://8596147681"] = {name = "Squid", prices = {["default"] = 10.18, ["Fly"] = 127.47, ["Ride"] = 24.35, ["Fly|Ride"] = 68.02, ["Neon"] = 56.43, ["Neon|Ride"] = 84, ["Neon|Fly|Ride"] = 180.48, ["Mega"] = 433.13, ["Mega|Ride"] = 395.79, ["Mega|Fly|Ride"] = 486.18}},
    ["rbxassetid://9226723356"] = {name = "Winged Horse", prices = {["default"] = 15.73, ["Fly"] = 24.68, ["Ride"] = 23.39, ["Fly|Ride"] = 45.94, ["Neon"] = 127.49, ["Neon|Fly"] = 169.98, ["Neon|Ride"] = 77.53, ["Neon|Fly|Ride"] = 105, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://4733386633"] = {name = "Aussie Egg", prices = {["default"] = 199.14}},
    ["rbxassetid://121951206021245"] = {name = "Kiwi Kiwi", prices = {["default"] = 7.88, ["Ride"] = 127.47, ["Fly|Ride"] = 708.52, ["Neon"] = 142.35, ["Neon|Fly|Ride"] = 708.52, ["Mega"] = 468.46, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 633.64}},
    ["rbxassetid://9602676771"] = {name = "Diamond Albatross", prices = {["default"] = 133.04, ["Ride"] = 122.07, ["Fly|Ride"] = 87.94, ["Neon|Ride"] = 1417.03}},
    ["rbxassetid://79965389436178"] = {name = "Sushi Penguin", prices = {["default"] = 38.04, ["Fly"] = 139.15, ["Ride"] = 84.98, ["Fly|Ride"] = 201.29, ["Neon"] = 221.94, ["Neon|Ride"] = 254.94, ["Neon|Fly|Ride"] = 326.12, ["Mega"] = 656.25, ["Mega|Ride"] = 959.97, ["Mega|Fly|Ride"] = 846.57}},
    ["rbxassetid://126930507653265"] = {name = "Grim Dragon", prices = {["default"] = 602.44, ["Fly"] = 634.23, ["Ride"] = 564.38, ["Fly|Ride"] = 664.13, ["Neon|Ride"] = 2100, ["Neon|Fly|Ride"] = 1496.25, ["Mega|Fly|Ride"] = 7081.9}},
    ["rbxassetid://87328715505907"] = {name = "Silverback Gorilla", prices = {["default"] = 169.58, ["Ride"] = 211.4, ["Fly|Ride"] = 308.9, ["Neon"] = 1347.18, ["Neon|Ride"] = 872.82, ["Neon|Fly|Ride"] = 908.22, ["Mega"] = 8356.59, ["Mega|Fly|Ride"] = 4107.66}},
    ["rbxassetid://12733311267"] = {name = "Fool Egg", prices = {["default"] = 85.32}},
    ["rbxassetid://139472202653768"] = {name = "Admin Abuse Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://8938702589"] = {name = "Hawk", prices = {["default"] = 8.49, ["Fly"] = 26.25, ["Ride"] = 24.44, ["Fly|Ride"] = 50.96, ["Neon"] = 52.5, ["Neon|Fly"] = 123.8, ["Neon|Ride"] = 105.17, ["Neon|Fly|Ride"] = 99.75, ["Mega|Ride"] = 424.91, ["Mega|Fly|Ride"] = 405.3}},
    ["rbxassetid://8938703243"] = {name = "Fallow Deer", prices = {["default"] = 327.8, ["Fly"] = 567.17, ["Ride"] = 328.13, ["Fly|Ride"] = 418.04, ["Neon|Ride"] = 1307.78, ["Neon|Fly|Ride"] = 997.5, ["Mega|Fly|Ride"] = 3148.69}},
    ["rbxassetid://4822753124"] = {name = "Diamond Egg", prices = {["default"] = 9.44}},
    ["rbxassetid://114823420678686"] = {name = "Dragonfruit Fox", prices = {["default"] = 53.11, ["Fly"] = 169.96, ["Ride"] = 115.55, ["Fly|Ride"] = 203.67, ["Neon"] = 328.13, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 354.38, ["Neon|Fly|Ride"] = 391.13, ["Mega"] = 1582.74, ["Mega|Ride"] = 1558.31, ["Mega|Fly|Ride"] = 1250.82}},
    ["rbxassetid://102844319137806"] = {name = "Pineapple Owl", prices = {["default"] = 108.74, ["Ride"] = 133.56, ["Fly|Ride"] = 170.63, ["Neon"] = 1039.95, ["Neon|Fly"] = 1061.19, ["Neon|Ride"] = 1061.19, ["Neon|Fly|Ride"] = 1132.36}},
    ["rbxassetid://82296650763619"] = {name = "Angus Bull", prices = {["default"] = 3.89, ["Fly"] = 106.22, ["Ride"] = 21.11, ["Fly|Ride"] = 92.44, ["Neon"] = 31.25, ["Neon|Ride"] = 48.88, ["Mega"] = 157.22, ["Mega|Ride"] = 254.94, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://12917347755"] = {name = "Sunrise Duckling", prices = {["default"] = 11.69, ["Fly"] = 58.43, ["Ride"] = 26.25, ["Fly|Ride"] = 78.62, ["Neon"] = 87.12, ["Neon|Ride"] = 115.24, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 301.88, ["Mega|Ride"] = 582.12, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://139217275750567"] = {name = "Winter Buck", prices = {["default"] = 9.97, ["Ride"] = 28.88, ["Fly|Ride"] = 92.56, ["Neon"] = 164.07, ["Neon|Ride"] = 169.98, ["Neon|Fly|Ride"] = 158.82, ["Mega"] = 315, ["Mega|Ride"] = 401.44, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://114331718573822"] = {name = "Mochi Meow", prices = {["default"] = 4.34, ["Fly"] = 339.89, ["Ride"] = 39.35, ["Fly|Ride"] = 106.23, ["Neon"] = 15.73, ["Neon|Ride"] = 46.26, ["Neon|Fly|Ride"] = 157.22, ["Mega"] = 105, ["Mega|Fly"] = 308.9, ["Mega|Ride"] = 157.22, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://112560568221286"] = {name = "Strawberry Penguin", prices = {["default"] = 336, ["Fly"] = 419.54, ["Ride"] = 328.13, ["Fly|Ride"] = 392.44, ["Neon|Ride"] = 1603.88, ["Neon|Fly|Ride"] = 1704.94}},
    ["rbxassetid://116818749091454"] = {name = "Dango Penguins", prices = {["default"] = 46.75, ["Fly"] = 191.13, ["Ride"] = 91.07, ["Fly|Ride"] = 204.37, ["Neon"] = 262.5, ["Neon|Ride"] = 283.63, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 875, ["Mega|Ride"] = 1115.63, ["Mega|Fly|Ride"] = 1043.44}},
    ["rbxassetid://12480100169"] = {name = "Tree Kangaroo", prices = {["default"] = 65.55, ["Fly"] = 167.45, ["Ride"] = 81.82, ["Fly|Ride"] = 108.35, ["Neon|Ride"] = 288.75, ["Neon|Fly|Ride"] = 387.45, ["Mega"] = 1604.57, ["Mega|Ride"] = 1650.86, ["Mega|Fly|Ride"] = 1387.32}},
    ["rbxassetid://75106733244906"] = {name = "Golden Hummingbird", prices = {["default"] = 14.96, ["Fly"] = 65.63, ["Ride"] = 36.12, ["Fly|Ride"] = 279.38, ["Neon|Ride"] = 587.7, ["Mega|Fly|Ride"] = 694.13}},
    ["rbxassetid://76354526914534"] = {name = "Frostclaw", prices = {["default"] = 13.13, ["Ride"] = 48.78, ["Fly|Ride"] = 78.75, ["Neon"] = 83.93, ["Neon|Ride"] = 89.25, ["Neon|Fly|Ride"] = 155.04, ["Mega"] = 313.69, ["Mega|Fly"] = 525, ["Mega|Ride"] = 353.07, ["Mega|Fly|Ride"] = 422.63}},
    ["rbxassetid://121712578077668"] = {name = "Blue Whale", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 17.01, ["Fly|Ride"] = 63.75, ["Neon"] = 12.75, ["Neon|Fly"] = 55.26, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 105, ["Mega"] = 89.66, ["Mega|Fly"] = 185.11, ["Mega|Ride"] = 103.95, ["Mega|Fly|Ride"] = 220.5}},
    ["rbxassetid://76035105070441"] = {name = "Fairy Bat Dragon", prices = {["default"] = 787.5, ["Fly"] = 963.34, ["Ride"] = 766.5, ["Fly|Ride"] = 787.5, ["Neon"] = 3085.36, ["Neon|Ride"] = 1837.5, ["Neon|Fly|Ride"] = 1935.93, ["Mega"] = 7790.42, ["Mega|Fly|Ride"] = 6088.91}},
    ["rbxassetid://105346917979221"] = {name = "Aurora Fox", prices = {["default"] = 157.35, ["Fly"] = 197.57, ["Ride"] = 220.94, ["Fly|Ride"] = 233.63, ["Neon"] = 849.8, ["Neon|Ride"] = 928.71, ["Neon|Fly|Ride"] = 677.8, ["Mega"] = 10622.32, ["Mega|Ride"] = 5861.82, ["Mega|Fly|Ride"] = 2576.38}},
    ["rbxassetid://120475294381736"] = {name = "Glormy Hound", prices = {["default"] = 74.37, ["Fly"] = 115.68, ["Ride"] = 89.25, ["Fly|Ride"] = 142.35, ["Neon"] = 283.63, ["Neon|Ride"] = 308.9, ["Neon|Fly|Ride"] = 459.38, ["Mega|Ride"] = 1224.57, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://15570696642"] = {name = "Glacier Kitsune", prices = {["default"] = 125.36, ["Fly"] = 312.88, ["Ride"] = 150.84, ["Fly|Ride"] = 162.74, ["Neon|Fly|Ride"] = 551.25, ["Mega"] = 5665.95, ["Mega|Fly|Ride"] = 2099.99}},
    ["rbxassetid://16548792521"] = {name = "Golden Hamster", prices = {["default"] = 19.48, ["Ride"] = 22.32, ["Fly|Ride"] = 75.43, ["Neon"] = 157.5, ["Neon|Ride"] = 93.44, ["Neon|Fly|Ride"] = 305.82, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 686.44}},
    ["rbxassetid://12935498875"] = {name = "Field Mouse", prices = {["default"] = 220.12, ["Ride"] = 231.35, ["Fly|Ride"] = 315, ["Neon"] = 1133.42, ["Neon|Ride"] = 1167.41, ["Neon|Fly|Ride"] = 787.5, ["Mega"] = 5244.75, ["Mega|Fly|Ride"] = 3150}},
    ["rbxassetid://16548793509"] = {name = "Diamond Hamster", prices = {["default"] = 98.76, ["Fly"] = 105, ["Ride"] = 103.95, ["Neon|Ride"] = 308.9, ["Mega|Fly|Ride"] = 1936.09}},
    ["rbxassetid://78823655016197"] = {name = "Jekyll Hydra", prices = {["default"] = 1181.25, ["Ride"] = 1115.63, ["Fly|Ride"] = 1205.43, ["Neon"] = 13125, ["Neon|Ride"] = 12746.77, ["Neon|Fly|Ride"] = 4397.33, ["Mega"] = 50987.08, ["Mega|Fly|Ride"] = 16145.92}},
    ["rbxassetid://96735424372947"] = {name = "Glormy Dolphin", prices = {["default"] = 9.18, ["Fly"] = 57.37, ["Ride"] = 31.49, ["Fly|Ride"] = 84.99, ["Neon"] = 39.38, ["Neon|Fly"] = 106.23, ["Neon|Ride"] = 67.11, ["Neon|Fly|Ride"] = 154.59, ["Mega"] = 235.2, ["Mega|Ride"] = 236.25, ["Mega|Fly|Ride"] = 280.67}},
    ["rbxassetid://16898331554"] = {name = "Princess Capuchin Monkey", prices = {["default"] = 42, ["Fly"] = 142.34, ["Ride"] = 55.94, ["Fly|Ride"] = 142.34, ["Neon"] = 315, ["Neon|Ride"] = 237.57, ["Neon|Fly|Ride"] = 567.25, ["Mega"] = 1019.21, ["Mega|Fly|Ride"] = 1051.75}},
    ["rbxassetid://4315743450"] = {name = "Queen Bee", prices = {["default"] = 58.99, ["Fly"] = 65.87, ["Ride"] = 60.64, ["Fly|Ride"] = 69.49, ["Neon|Ride"] = 410.82, ["Neon|Fly|Ride"] = 325.18, ["Mega|Fly|Ride"] = 1286.25}},
    ["rbxassetid://5067924789"] = {name = "Monkey King", prices = {["default"] = 1924.44, ["Ride"] = 920.87, ["Fly|Ride"] = 917.49, ["Neon|Fly|Ride"] = 4051.37, ["Mega|Fly|Ride"] = 15750}},
    ["rbxassetid://10284283561"] = {name = "Black-Chested Pheasant", prices = {["default"] = 315, ["Ride"] = 440.78, ["Fly|Ride"] = 347.07, ["Neon|Ride"] = 1699.59, ["Neon|Fly|Ride"] = 1260, ["Mega|Fly|Ride"] = 7558.92}},
    ["rbxassetid://15504845135"] = {name = "Candy Hare", prices = {["default"] = 78.75, ["Fly"] = 142.34, ["Ride"] = 103.69, ["Fly|Ride"] = 215.09, ["Neon"] = 879.38, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 525, ["Mega"] = 2429.41, ["Mega|Ride"] = 2090.48, ["Mega|Fly|Ride"] = 1785}},
    ["rbxassetid://11758575657"] = {name = "Lunar Moon Bear", prices = {["default"] = 5.24, ["Fly"] = 40.31, ["Ride"] = 23.39, ["Fly|Ride"] = 60.38, ["Neon"] = 39.35, ["Neon|Ride"] = 82.87, ["Neon|Fly|Ride"] = 93.49, ["Mega"] = 462.76, ["Mega|Ride"] = 508.59, ["Mega|Fly|Ride"] = 616.88}},
    ["rbxassetid://10318105392"] = {name = "Green Butterfly", prices = {["default"] = 32.16, ["Fly"] = 42.03, ["Ride"] = 45.69, ["Fly|Ride"] = 72.85, ["Neon"] = 184.85, ["Neon|Fly"] = 283.63, ["Neon|Ride"] = 133.02, ["Neon|Fly|Ride"] = 171.14, ["Mega"] = 2077.69, ["Mega|Ride"] = 1210.96, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://84813815094145"] = {name = "Mermicorn", prices = {["default"] = 845.25, ["Ride"] = 884.63, ["Fly|Ride"] = 858.59, ["Neon|Ride"] = 2362.5, ["Neon|Fly|Ride"] = 2898, ["Mega|Fly|Ride"] = 13574.58}},
    ["rbxassetid://4507163112"] = {name = "Christmas Egg", prices = {["default"] = 905.62}},
    ["rbxassetid://14689005829"] = {name = "Blazing Lion", prices = {["default"] = 3543.75, ["Ride"] = 4077.43, ["Fly|Ride"] = 3602.93, ["Neon|Ride"] = 18704.09, ["Neon|Fly|Ride"] = 21528.24, ["Mega|Fly|Ride"] = 90644.39}},
    ["rbxassetid://123647431892215"] = {name = "Hero Gibbon", prices = {["default"] = 139.12, ["Fly"] = 210.71, ["Ride"] = 462.7, ["Fly|Ride"] = 379.32, ["Neon"] = 838.69, ["Neon|Ride"] = 1234.38, ["Neon|Fly|Ride"] = 838.69, ["Mega"] = 6373.4, ["Mega|Fly|Ride"] = 3248.44}},
    ["rbxassetid://106457467498193"] = {name = "Scorching Kaijunior", prices = {["default"] = 70.2, ["Ride"] = 105, ["Fly|Ride"] = 131.25, ["Neon"] = 368.61, ["Neon|Ride"] = 354.8, ["Neon|Fly|Ride"] = 393.36, ["Mega|Ride"] = 2122.35, ["Mega|Fly|Ride"] = 3085.36}},
    ["rbxassetid://10926054030"] = {name = "Chimera", prices = {["default"] = 10.61, ["Fly"] = 42.49, ["Ride"] = 24.75, ["Fly|Ride"] = 72.19, ["Neon"] = 60.93, ["Neon|Ride"] = 94.5, ["Neon|Fly|Ride"] = 208.25, ["Mega"] = 509.88, ["Mega|Ride"] = 492.89, ["Mega|Fly|Ride"] = 617.78}},
    ["rbxassetid://9490242683"] = {name = "Golden King Penguin", prices = {["default"] = 12.86, ["Fly"] = 32.29, ["Ride"] = 19.14, ["Fly|Ride"] = 52.5, ["Neon"] = 164.67, ["Neon|Ride"] = 141.48, ["Neon|Fly|Ride"] = 242.21, ["Mega"] = 1312.5, ["Mega|Ride"] = 679.09, ["Mega|Fly|Ride"] = 643.73}},
    ["rbxassetid://17119623510"] = {name = "Mushroom Friend", prices = {["default"] = 11.58, ["Fly"] = 38.26, ["Ride"] = 36.75, ["Fly|Ride"] = 105, ["Neon"] = 87.12, ["Neon|Ride"] = 106.23, ["Neon|Fly|Ride"] = 145.06, ["Mega|Ride"] = 439.57, ["Mega|Fly|Ride"] = 476.96}},
    ["rbxassetid://17174656536"] = {name = "Golden Tortoise Beetle", prices = {["default"] = 3.41, ["Fly"] = 39.38, ["Ride"] = 18.38, ["Fly|Ride"] = 65.63, ["Neon"] = 15.94, ["Neon|Fly"] = 155.04, ["Neon|Ride"] = 40.31, ["Neon|Fly|Ride"] = 155.97, ["Mega"] = 287.75, ["Mega|Ride"] = 206.1, ["Mega|Fly|Ride"] = 330.74}},
    ["rbxassetid://84310117840681"] = {name = "Super Saru", prices = {["default"] = 19.67, ["Ride"] = 32.82, ["Fly|Ride"] = 169.98, ["Neon"] = 142.35, ["Neon|Ride"] = 161.47, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 584.25, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 666.03}},
    ["rbxassetid://77177643028234"] = {name = "Phantom Dragon", prices = {["default"] = 189, ["Fly"] = 208.23, ["Ride"] = 211.32, ["Fly|Ride"] = 225, ["Neon"] = 984.71, ["Neon|Fly"] = 872.28, ["Neon|Ride"] = 756.6, ["Neon|Fly|Ride"] = 753.38, ["Mega"] = 4987.19, ["Mega|Ride"] = 4248.93, ["Mega|Fly|Ride"] = 3018.75}},
    ["rbxassetid://6245080265"] = {name = "Metal Ox", prices = {["default"] = 2.1, ["Fly"] = 21.26, ["Ride"] = 13.47, ["Fly|Ride"] = 35.44, ["Neon"] = 17.01, ["Neon|Fly"] = 63.75, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 61.41, ["Mega"] = 156.19, ["Mega|Ride"] = 142.35, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://3181728194"] = {name = "Unicorn", prices = {["default"] = 26.25, ["Fly"] = 92.69, ["Ride"] = 55.13, ["Fly|Ride"] = 131.25, ["Neon"] = 164.07, ["Neon|Fly"] = 276.19, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 223.13, ["Mega"] = 492.19, ["Mega|Ride"] = 522.38, ["Mega|Fly|Ride"] = 518.43}},
    ["rbxassetid://4708551322"] = {name = "Turtle", prices = {["default"] = 774.37, ["Fly"] = 925.39, ["Ride"] = 748.13, ["Fly|Ride"] = 826.88, ["Neon|Ride"] = 1548.75, ["Neon|Fly|Ride"] = 1509.38, ["Mega|Fly|Ride"] = 3517.5}},
    ["rbxassetid://5721844281"] = {name = "T-Rex", prices = {["default"] = 19.69, ["Fly"] = 68.25, ["Ride"] = 27.12, ["Fly|Ride"] = 78.75, ["Neon"] = 169.98, ["Neon|Fly"] = 462.76, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 190.09, ["Mega"] = 1575, ["Mega|Ride"] = 895.13, ["Mega|Fly|Ride"] = 643.1}},
    ["rbxassetid://16127039676"] = {name = "Midnight Dragon", prices = {["default"] = 196.88, ["Fly"] = 240.05, ["Ride"] = 187.03, ["Fly|Ride"] = 282.19, ["Neon"] = 954.96, ["Neon|Ride"] = 1234.38, ["Neon|Fly|Ride"] = 918.75, ["Mega|Fly|Ride"] = 4160.07}},
    ["rbxassetid://7734925172"] = {name = "Halloween White Ghost Dragon", prices = {["default"] = 89.72, ["Fly"] = 127.32, ["Ride"] = 105, ["Fly|Ride"] = 143.06, ["Neon"] = 423.84, ["Neon|Fly"] = 645.85, ["Neon|Ride"] = 567.25, ["Neon|Fly|Ride"] = 439.69, ["Mega|Fly|Ride"] = 2100}},
    ["rbxassetid://18508016126"] = {name = "Bush Elephant", prices = {["default"] = 485.63, ["Ride"] = 559.13, ["Fly|Ride"] = 694.04, ["Neon"] = 2025.69, ["Neon|Ride"] = 2313.72, ["Neon|Fly|Ride"] = 1923.95, ["Mega|Fly|Ride"] = 8484.41}},
    ["rbxassetid://78218981883168"] = {name = "Coconut Friend", prices = {["default"] = 14.44, ["Fly"] = 85.61, ["Ride"] = 39.38, ["Neon"] = 52.5, ["Neon|Fly"] = 184.85, ["Neon|Ride"] = 70.88, ["Neon|Fly|Ride"] = 142.35, ["Mega"] = 225.18, ["Mega|Ride"] = 233.63, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://4184878050"] = {name = "Evil Unicorn", prices = {["default"] = 3281.25, ["Ride"] = 4068.75, ["Fly|Ride"] = 2867.82, ["Neon"] = 14653.93, ["Neon|Fly|Ride"] = 6168.75, ["Mega|Fly|Ride"] = 25058.25}},
    ["rbxassetid://103896000727935"] = {name = "Aestus", prices = {["default"] = 54.87, ["Fly"] = 113.32, ["Ride"] = 69.42, ["Fly|Ride"] = 118.12, ["Neon"] = 347.36, ["Neon|Fly"] = 679.09, ["Neon|Ride"] = 424.91, ["Neon|Fly|Ride"] = 354.8, ["Mega|Ride"] = 2336.92, ["Mega|Fly|Ride"] = 1510.82}},
    ["rbxassetid://9922229151"] = {name = "Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 25.47, ["Ride"] = 18.04, ["Fly|Ride"] = 21, ["Neon"] = 15.75, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 26.51, ["Neon|Fly|Ride"] = 77.44, ["Mega"] = 91.86, ["Mega|Fly"] = 452.82, ["Mega|Ride"] = 134.92, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://82820245821381"] = {name = "Temple Friend", prices = {["default"] = 3.08, ["Ride"] = 27.61, ["Fly|Ride"] = 120.05, ["Neon"] = 17.07, ["Neon|Ride"] = 36.12, ["Neon|Fly|Ride"] = 141.91, ["Mega"] = 110.91, ["Mega|Ride"] = 163.52, ["Mega|Fly|Ride"] = 231.58}},
    ["rbxassetid://6404812861"] = {name = "Diamond Ladybug", prices = {["default"] = 36.12, ["Fly"] = 40.31, ["Ride"] = 39.38, ["Fly|Ride"] = 45.94, ["Neon|Ride"] = 236.9, ["Neon|Fly|Ride"] = 223.13, ["Mega|Fly|Ride"] = 1080.52}},
    ["rbxassetid://107535752953647"] = {name = "Strawberry Tortle", prices = {["default"] = 475.83, ["Fly"] = 636.21, ["Ride"] = 594.79, ["Fly|Ride"] = 630, ["Neon|Fly|Ride"] = 3150, ["Mega|Fly|Ride"] = 12746.77}},
    ["rbxassetid://95844539868957"] = {name = "Amethyst Penguin", prices = {["default"] = 3530.63, ["Ride"] = 4020.08, ["Fly|Ride"] = 3921.75}},
    ["rbxassetid://6240249282"] = {name = "Guardian Lion", prices = {["default"] = 14.42, ["Fly"] = 40.19, ["Ride"] = 20.57, ["Fly|Ride"] = 44.35, ["Neon"] = 113.67, ["Neon|Ride"] = 139.2, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 2549.37, ["Mega|Ride"] = 2026.83, ["Mega|Fly|Ride"] = 542.31}},
    ["rbxassetid://11496077150"] = {name = "Ice Moth Dragon", prices = {["default"] = 9.18, ["Fly"] = 40.68, ["Ride"] = 20.57, ["Fly|Ride"] = 77.23, ["Neon"] = 65.96, ["Neon|Fly"] = 124.69, ["Neon|Ride"] = 63.75, ["Neon|Fly|Ride"] = 105, ["Mega"] = 420.76, ["Mega|Ride"] = 525.23, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://5862774166"] = {name = "Skele-Rex", prices = {["default"] = 44.63, ["Fly"] = 59.83, ["Ride"] = 47.25, ["Fly|Ride"] = 81.03, ["Neon"] = 262.9, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 208.26, ["Mega|Ride"] = 849.8, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://11773429123"] = {name = "Nessie", prices = {["default"] = 170.63, ["Fly"] = 203.59, ["Ride"] = 184.86, ["Fly|Ride"] = 244.13, ["Neon"] = 772.26, ["Neon|Ride"] = 918.75, ["Neon|Fly|Ride"] = 761.25, ["Mega"] = 10622.32, ["Mega|Fly|Ride"] = 3084.38}},
    ["rbxassetid://121782270350526"] = {name = "Dark Choccybunny", prices = {["default"] = 2.1, ["Ride"] = 23.16, ["Neon"] = 19.69, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 98.44, ["Neon|Fly|Ride"] = 142.35, ["Mega"] = 91.88, ["Mega|Ride"] = 148.32, ["Mega|Fly|Ride"] = 327.48}},
    ["rbxassetid://129591977577854"] = {name = "Ballet Swan", prices = {["default"] = 157.5, ["Fly"] = 231.35, ["Ride"] = 170.62, ["Fly|Ride"] = 216.57, ["Neon"] = 615.46, ["Neon|Fly"] = 963.46, ["Neon|Ride"] = 711.38, ["Neon|Fly|Ride"] = 746.82, ["Mega"] = 3460.76, ["Mega|Ride"] = 3229.2, ["Mega|Fly|Ride"] = 2624.99}},
    ["rbxassetid://9669227320"] = {name = "Zodiac Minion Chick", prices = {["default"] = 2.1, ["Fly"] = 25.45, ["Ride"] = 21.25, ["Fly|Ride"] = 43.55, ["Neon"] = 17.07, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 72.19, ["Mega"] = 164.07, ["Mega|Ride"] = 142.35, ["Mega|Fly|Ride"] = 275.62}},
    ["rbxassetid://13462536955"] = {name = "Caelum Cervi", prices = {["default"] = 240.19, ["Fly"] = 259.88, ["Ride"] = 224.44, ["Fly|Ride"] = 262.5, ["Neon"] = 1142.98, ["Neon|Fly|Ride"] = 1147.22, ["Mega"] = 10622.32, ["Mega|Fly|Ride"] = 4248.93}},
    ["rbxassetid://10137833794"] = {name = "Green-Chested Pheasant", prices = {["default"] = 9.19, ["Fly"] = 63, ["Ride"] = 26.17, ["Fly|Ride"] = 67.99, ["Neon"] = 91.37, ["Neon|Fly"] = 293.86, ["Neon|Ride"] = 97.75, ["Neon|Fly|Ride"] = 142.35, ["Mega"] = 482.27, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 508.89}},
    ["rbxassetid://16994954002"] = {name = "Brachiosaurus", prices = {["default"] = 2.1, ["Ride"] = 21.25, ["Fly|Ride"] = 84.98, ["Neon"] = 7.23, ["Neon|Fly"] = 170.63, ["Neon|Ride"] = 31.22, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 57.22, ["Mega|Fly"] = 117.92, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 308.9}},
    ["rbxassetid://121938982134212"] = {name = "Gecko Ducky", prices = {["default"] = 2.1, ["Ride"] = 42.5, ["Neon"] = 3.76, ["Neon|Ride"] = 31.25, ["Mega"] = 17.72, ["Mega|Fly|Ride"] = 318.68}},
    ["rbxassetid://17649624018"] = {name = "Kid Goat", prices = {["default"] = 2.1, ["Ride"] = 39.38, ["Fly|Ride"] = 115.5, ["Neon"] = 8.49, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 106.23, ["Mega"] = 65.47, ["Mega|Fly"] = 201964.02, ["Mega|Ride"] = 72.19, ["Mega|Fly|Ride"] = 199.5}},
    ["rbxassetid://4440867127"] = {name = "Chicken", prices = {["default"] = 47.3, ["Fly"] = 525, ["Ride"] = 90.55, ["Fly|Ride"] = 196.23, ["Neon"] = 318.68, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 313.14, ["Mega|Ride"] = 1181.25, ["Mega|Fly|Ride"] = 1332.19}},
    ["rbxassetid://5721844165"] = {name = "Tasmanian Tiger", prices = {["default"] = 2.1, ["Fly"] = 45.82, ["Ride"] = 19.14, ["Fly|Ride"] = 142.35, ["Neon"] = 6.03, ["Neon|Ride"] = 15.73, ["Neon|Fly|Ride"] = 106.23, ["Mega"] = 129.94, ["Mega|Ride"] = 142.35, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://14146063876"] = {name = "Cockroach", prices = {["default"] = 4.76, ["Ride"] = 18.38, ["Fly|Ride"] = 80.74, ["Neon"] = 78.62, ["Neon|Ride"] = 196.88, ["Mega"] = 297.93, ["Mega|Ride"] = 374.73, ["Mega|Fly|Ride"] = 567.25}},
    ["rbxassetid://135555287601448"] = {name = "Rubber Ducky", prices = {["default"] = 2.1, ["Fly|Ride"] = 84.98, ["Neon"] = 2.1, ["Neon|Ride"] = 84.99, ["Neon|Fly|Ride"] = 241.12, ["Mega"] = 13.06, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 98.44}},
    ["rbxassetid://9664487060"] = {name = "Ant", prices = {["default"] = 2.1, ["Fly"] = 15.12, ["Ride"] = 15.94, ["Fly|Ride"] = 36.12, ["Neon"] = 2.1, ["Neon|Fly"] = 13.13, ["Neon|Ride"] = 13.13, ["Neon|Fly|Ride"] = 37.03, ["Mega"] = 10.48, ["Mega|Fly"] = 41.44, ["Mega|Ride"] = 18.36, ["Mega|Fly|Ride"] = 61.68}},
    ["rbxassetid://3293758505"] = {name = "Otter", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 11.82, ["Fly|Ride"] = 43.98, ["Neon"] = 2.1, ["Neon|Fly"] = 39.35, ["Neon|Ride"] = 14.94, ["Neon|Fly|Ride"] = 41.58, ["Mega"] = 28.88, ["Mega|Fly"] = 70.88, ["Mega|Ride"] = 22.32, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://79698905581979"] = {name = "Ms. Muffet", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 12.47, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 142.35}},
    ["rbxassetid://13620861015"] = {name = "Flying Fish", prices = {["default"] = 2.1, ["Fly"] = 31.87, ["Ride"] = 14.32, ["Fly|Ride"] = 107.63, ["Neon"] = 2.1, ["Neon|Ride"] = 48.57, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 24.93, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 99.87}},
    ["rbxassetid://100439668574210"] = {name = "Jiggly Jerboa", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 14.12, ["Mega|Ride"] = 111.57, ["Mega|Fly|Ride"] = 229.07}},
    ["rbxassetid://14815828879"] = {name = "Ghost", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 17, ["Fly|Ride"] = 48.57, ["Neon"] = 4.23, ["Neon|Fly"] = 37.96, ["Neon|Ride"] = 20.15, ["Neon|Fly|Ride"] = 62.99, ["Mega"] = 39.37, ["Mega|Fly"] = 59.07, ["Mega|Ride"] = 51.08, ["Mega|Fly|Ride"] = 108.94}},
    ["rbxassetid://140565380261180"] = {name = "Galapagos Sea Lion", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 69.43, ["Mega"] = 11.81, ["Mega|Ride"] = 39.35, ["Mega|Fly|Ride"] = 283.63}},
    ["rbxassetid://14146188240"] = {name = "Bluebottle Fly", prices = {["default"] = 2.1, ["Ride"] = 140.44, ["Fly|Ride"] = 282.56, ["Neon"] = 11.8, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 144.38, ["Mega|Ride"] = 157.22, ["Mega|Fly|Ride"] = 193.34}},
    ["rbxassetid://15930540035"] = {name = "Sandfish", prices = {["default"] = 2.1, ["Ride"] = 56.41, ["Fly|Ride"] = 52.5, ["Neon"] = 28.39, ["Neon|Ride"] = 31.88, ["Neon|Fly|Ride"] = 108.75, ["Mega"] = 139.08}},
    ["rbxassetid://74774507671765"] = {name = "Island Tarsier", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Fly"] = 53.12, ["Neon|Ride"] = 32.03, ["Mega"] = 17.07, ["Mega|Ride"] = 155.04, ["Mega|Fly|Ride"] = 283.63}},
    ["rbxassetid://9678196095"] = {name = "Mouse", prices = {["default"] = 2.1, ["Fly"] = 30.09, ["Ride"] = 15.94, ["Neon"] = 2.1, ["Neon|Fly"] = 31.08, ["Neon|Ride"] = 10.5, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 10.39, ["Mega|Fly"] = 52.47, ["Mega|Ride"] = 17.05, ["Mega|Fly|Ride"] = 65.63}},
    ["rbxassetid://100695038890951"] = {name = "Basic Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13104111122"] = {name = "Piranha", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 218.19, ["Neon"] = 28.87, ["Neon|Fly|Ride"] = 77.53, ["Mega"] = 212.46, ["Mega|Ride"] = 308.9}},
    ["rbxassetid://110856597065248"] = {name = "Bakeneko", prices = {["default"] = 2.1, ["Ride"] = 52.5, ["Fly|Ride"] = 44.63, ["Neon"] = 2.63, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 127.49, ["Mega"] = 22.32, ["Mega|Ride"] = 32.8, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://128979941112615"] = {name = "Dirty Ducky", prices = {["default"] = 2.1, ["Ride"] = 58.47, ["Neon"] = 8.24, ["Mega"] = 52.5, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 283.59}},
    ["rbxassetid://12479656052"] = {name = "Maleo Bird", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 20.2, ["Fly|Ride"] = 193.34, ["Neon"] = 17, ["Neon|Fly"] = 91.41, ["Neon|Ride"] = 57.37, ["Neon|Fly|Ride"] = 127.49, ["Mega"] = 42, ["Mega|Ride"] = 83.93, ["Mega|Fly|Ride"] = 424.91}},
    ["rbxassetid://3200646599"] = {name = "Cat", prices = {["default"] = 2.1, ["Fly"] = 15.83, ["Ride"] = 95.76, ["Neon"] = 2.1, ["Neon|Fly"] = 13.12, ["Neon|Ride"] = 9.19, ["Neon|Fly|Ride"] = 36.12, ["Mega"] = 12.08, ["Mega|Fly"] = 21, ["Mega|Ride"] = 17.07, ["Mega|Fly|Ride"] = 39.38}},
    ["rbxassetid://12479810452"] = {name = "Bali Starling", prices = {["default"] = 2.1, ["Fly"] = 25.92, ["Ride"] = 27.57, ["Fly|Ride"] = 56.44, ["Neon"] = 19.14, ["Neon|Ride"] = 100.87, ["Mega"] = 106.45, ["Mega|Ride"] = 164.07, ["Mega|Fly|Ride"] = 198.65}},
    ["rbxassetid://9982819219"] = {name = "Dugong", prices = {["default"] = 2.1, ["Fly"] = 112.88, ["Neon"] = 57.38, ["Neon|Ride"] = 63.74, ["Neon|Fly|Ride"] = 113.67, ["Mega"] = 236.25, ["Mega|Ride"] = 283.02, ["Mega|Fly|Ride"] = 519.1}},
    ["rbxassetid://3181727229"] = {name = "Buffalo", prices = {["default"] = 2.1, ["Fly"] = 45.39, ["Ride"] = 12.89, ["Fly|Ride"] = 39.35, ["Neon"] = 2.1, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 15.83, ["Neon|Fly|Ride"] = 34.73, ["Mega"] = 23.63, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 29.54, ["Mega|Fly|Ride"] = 72.16}},
    ["rbxassetid://99694153348188"] = {name = "Urchin", prices = {["default"] = 2.1, ["Ride"] = 31.5, ["Neon"] = 3.93, ["Neon|Fly"] = 78.62, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 32.82, ["Mega|Ride"] = 63, ["Mega|Fly|Ride"] = 308.9}},
    ["rbxassetid://84089584046947"] = {name = "Blue Butterfly", prices = {["default"] = 2.1, ["Ride"] = 28.69, ["Fly|Ride"] = 131.25, ["Neon"] = 3.91, ["Neon|Fly"] = 75.43, ["Neon|Ride"] = 113.67, ["Neon|Fly|Ride"] = 283.63, ["Mega"] = 23.63, ["Mega|Ride"] = 42.5, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://124485808787576"] = {name = "Tegu", prices = {["default"] = 2.1, ["Fly"] = 57.37, ["Ride"] = 20.2, ["Neon"] = 2.1, ["Neon|Fly"] = 41.44, ["Neon|Ride"] = 18.72, ["Neon|Fly|Ride"] = 51.17, ["Mega"] = 10.5, ["Mega|Ride"] = 46.29, ["Mega|Fly|Ride"] = 101.99}},
    ["rbxassetid://8938703774"] = {name = "Bullfrog", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 15.49, ["Fly|Ride"] = 59.07, ["Neon"] = 3.93, ["Neon|Ride"] = 20.84, ["Neon|Fly|Ride"] = 62.49, ["Mega"] = 122.64, ["Mega|Ride"] = 140.44, ["Mega|Fly|Ride"] = 142.35}},
    ["rbxassetid://102746202827395"] = {name = "Hopbop", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Neon"] = 3.14, ["Mega"] = 39.38, ["Mega|Ride"] = 73.5}},
    ["rbxassetid://6498255997"] = {name = "Stingray", prices = {["default"] = 2.1, ["Fly"] = 15.68, ["Ride"] = 17.36, ["Fly|Ride"] = 51, ["Neon"] = 7.87, ["Neon|Fly"] = 71.14, ["Neon|Ride"] = 17.09, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 128.63, ["Mega|Fly"] = 99.87, ["Mega|Ride"] = 85.3, ["Mega|Fly|Ride"] = 117.92}},
    ["rbxassetid://13104106555"] = {name = "Mosquito", prices = {["default"] = 2.1, ["Ride"] = 48.54, ["Neon"] = 42, ["Mega"] = 288.75, ["Mega|Ride"] = 637.35, ["Mega|Fly|Ride"] = 1168.48}},
    ["rbxassetid://5721843483"] = {name = "Ground Sloth", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 13.13, ["Fly|Ride"] = 708.44, ["Neon"] = 6.35, ["Neon|Fly"] = 142.35, ["Neon|Ride"] = 23.15, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 140.44, ["Mega|Ride"] = 113.38, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://4506925908"] = {name = "Robin", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 19.69, ["Neon"] = 55.26, ["Neon|Fly"] = 32.24, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 131.25, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 194.25}},
    ["rbxassetid://10382786163"] = {name = "Sado Mole", prices = {["default"] = 2.1, ["Fly"] = 80.07, ["Ride"] = 65.62, ["Neon"] = 35.43, ["Neon|Ride"] = 71.18, ["Mega"] = 308.9, ["Mega|Fly|Ride"] = 279.38}},
    ["rbxassetid://14471275373"] = {name = "Ash Zebra", prices = {["default"] = 4.87, ["Neon"] = 156.19, ["Mega|Fly|Ride"] = 794.07}},
    ["rbxassetid://15923574361"] = {name = "Armadillo", prices = {["default"] = 2.1, ["Ride"] = 23.39, ["Neon"] = 32.16, ["Neon|Ride"] = 131.25, ["Mega"] = 283.63, ["Mega|Ride"] = 297.41, ["Mega|Fly|Ride"] = 565.11}},
    ["rbxassetid://15921927876"] = {name = "Coyote", prices = {["default"] = 13.13, ["Fly"] = 77.52, ["Ride"] = 72.19, ["Neon"] = 49.88, ["Neon|Ride"] = 120.31, ["Mega"] = 290.07, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 308.9}},
    ["rbxassetid://74353184935672"] = {name = "Sheepdog Ducky", prices = {["default"] = 2.1, ["Ride"] = 42.5, ["Neon"] = 2.63, ["Neon|Ride"] = 37.19, ["Mega"] = 13.92, ["Mega|Fly"] = 142.35, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 110.25}},
    ["rbxassetid://4748889845"] = {name = "Easter 2020 Egg", prices = {["default"] = 53.82}},
    ["rbxassetid://4752655872"] = {name = "Chick", prices = {["default"] = 3.71, ["Fly"] = 21.26, ["Ride"] = 20.19, ["Fly|Ride"] = 48.57, ["Neon"] = 21.25, ["Neon|Ride"] = 31.88, ["Neon|Fly|Ride"] = 85.32, ["Mega|Ride"] = 210, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://17174085645"] = {name = "Garden Snake", prices = {["default"] = 2.1, ["Fly"] = 70.81, ["Ride"] = 15.94, ["Fly|Ride"] = 41.99, ["Neon"] = 2.41, ["Neon|Ride"] = 33.59, ["Neon|Fly|Ride"] = 77.53, ["Mega"] = 17, ["Mega|Ride"] = 38.06, ["Mega|Fly|Ride"] = 157.22}},
    ["rbxassetid://17661844380"] = {name = "Show Pony", prices = {["default"] = 2.1, ["Ride"] = 77.44, ["Neon"] = 3.94, ["Neon|Ride"] = 23.15, ["Mega"] = 28.27, ["Mega|Ride"] = 53.24, ["Mega|Fly|Ride"] = 419.74}},
    ["rbxassetid://8077196440"] = {name = "Walrus", prices = {["default"] = 2.1, ["Fly"] = 45.94, ["Ride"] = 37.03, ["Neon"] = 12.74, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 57.75, ["Mega"] = 52.5, ["Mega|Ride"] = 109.36, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://13104118499"] = {name = "Liger", prices = {["default"] = 3.63, ["Fly"] = 65.63, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 261.19, ["Mega|Ride"] = 363.27, ["Mega|Fly|Ride"] = 508.6}},
    ["rbxassetid://120937667166493"] = {name = "Aye Aye", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 19.69, ["Mega"] = 13.13, ["Mega|Fly"] = 118.13, ["Mega|Ride"] = 37.17, ["Mega|Fly|Ride"] = 132.56}},
    ["rbxassetid://3199974297"] = {name = "Cracked Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15348350458"] = {name = "Beluga Whale", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 15.83, ["Fly|Ride"] = 57.38, ["Neon"] = 3.93, ["Neon|Fly"] = 40.38, ["Neon|Ride"] = 27.78, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 19.69, ["Mega|Ride"] = 35.05, ["Mega|Fly|Ride"] = 91.88}},
    ["rbxassetid://7126719464"] = {name = "Wolpertinger", prices = {["default"] = 2.1, ["Ride"] = 15.89, ["Fly|Ride"] = 62.49, ["Neon"] = 8.81, ["Neon|Fly"] = 71.18, ["Neon|Ride"] = 21.19, ["Neon|Fly|Ride"] = 51, ["Mega"] = 45.94, ["Mega|Ride"] = 90.57, ["Mega|Fly|Ride"] = 133.88}},
    ["rbxassetid://125112456358906"] = {name = "Frankenfeline", prices = {["default"] = 2.1, ["Fly"] = 95.82, ["Ride"] = 70.82, ["Neon"] = 2.1, ["Neon|Ride"] = 23.39, ["Neon|Fly|Ride"] = 81.38, ["Mega"] = 20.2, ["Mega|Ride"] = 33.86, ["Mega|Fly|Ride"] = 107.63}},
    ["rbxassetid://80556114592490"] = {name = "Japanese Snow Fairy", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Fly"] = 131.24, ["Neon|Ride"] = 71.18, ["Neon|Fly|Ride"] = 81, ["Mega"] = 13.13, ["Mega|Fly"] = 72.19, ["Mega|Ride"] = 68.25, ["Mega|Fly|Ride"] = 127.32}},
    ["rbxassetid://124671555129102"] = {name = "Ratatoskr", prices = {["default"] = 2.1, ["Fly"] = 28.69, ["Fly|Ride"] = 24.94, ["Neon"] = 2.1, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 22.92, ["Neon|Fly|Ride"] = 59.07, ["Mega"] = 21, ["Mega|Ride"] = 49.74, ["Mega|Fly|Ride"] = 90.4}},
    ["rbxassetid://116184296449988"] = {name = "Pinkypillar", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 21, ["Mega"] = 18.19, ["Mega|Ride"] = 39.38}},
    ["rbxassetid://74353532164157"] = {name = "Red Panda Ducky", prices = {["default"] = 2.1, ["Ride"] = 44.63, ["Neon"] = 3.31, ["Neon|Fly"] = 849.8, ["Neon|Ride"] = 99.82, ["Neon|Fly|Ride"] = 420, ["Mega"] = 19.67, ["Mega|Fly"] = 106.23, ["Mega|Ride"] = 89.24, ["Mega|Fly|Ride"] = 212.46}},
    ["rbxassetid://4708551264"] = {name = "Bandicoot", prices = {["default"] = 2.1, ["Fly"] = 21.73, ["Ride"] = 12.75, ["Fly|Ride"] = 105, ["Neon"] = 5.25, ["Neon|Ride"] = 20.62, ["Neon|Fly|Ride"] = 63.72, ["Mega"] = 28.54, ["Mega|Ride"] = 39.48, ["Mega|Fly|Ride"] = 116.08}},
    ["rbxassetid://12480314681"] = {name = "Malaysian Tapir", prices = {["default"] = 4.87, ["Ride"] = 72.19, ["Neon"] = 64.32, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 391.13, ["Mega|Ride"] = 456.75, ["Mega|Fly|Ride"] = 534.32}},
    ["rbxassetid://17482380743"] = {name = "Classic Teapot", prices = {["default"] = 2.1, ["Ride"] = 54.17, ["Neon"] = 42.75, ["Neon|Ride"] = 142.35, ["Mega"] = 308.9, ["Mega|Ride"] = 341.92, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://14146142724"] = {name = "Mongoose", prices = {["default"] = 3.94, ["Ride"] = 19.69, ["Fly|Ride"] = 424.86, ["Neon"] = 42.5, ["Neon|Ride"] = 212.46, ["Mega"] = 183.75, ["Mega|Fly|Ride"] = 414.51}},
    ["rbxassetid://3181727351"] = {name = "Dog", prices = {["default"] = 2.1, ["Fly"] = 15.72, ["Ride"] = 13.13, ["Neon"] = 2.1, ["Neon|Fly"] = 15.84, ["Neon|Ride"] = 13.13, ["Neon|Fly|Ride"] = 31.25, ["Mega"] = 12.74, ["Mega|Fly"] = 23.14, ["Mega|Ride"] = 19.4, ["Mega|Fly|Ride"] = 49.75}},
    ["rbxassetid://14267322852"] = {name = "Angelfish", prices = {["default"] = 2.1, ["Ride"] = 55.13, ["Neon"] = 6.24, ["Neon|Fly"] = 142.35, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 68.25}},
    ["rbxassetid://110130591707207"] = {name = "California Condor", prices = {["default"] = 2.1, ["Fly"] = 23.39, ["Ride"] = 31.49, ["Neon"] = 2.1, ["Neon|Fly"] = 31.16, ["Neon|Ride"] = 21.02, ["Neon|Fly|Ride"] = 78.95, ["Mega"] = 10.5, ["Mega|Ride"] = 45.69, ["Mega|Fly|Ride"] = 201.48}},
    ["rbxassetid://123567499475377"] = {name = "Forest Sprite", prices = {["default"] = 2.1, ["Ride"] = 57.37, ["Neon"] = 2.1, ["Neon|Fly"] = 42, ["Mega"] = 11.81, ["Mega|Ride"] = 142.35, ["Mega|Fly|Ride"] = 212.46}},
    ["rbxassetid://8663441035"] = {name = "Lunar White Tiger", prices = {["default"] = 2.1, ["Fly"] = 108.94, ["Ride"] = 15.91, ["Fly|Ride"] = 54.07, ["Neon"] = 10.5, ["Neon|Fly"] = 76.91, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 65.91, ["Mega"] = 108.94, ["Mega|Ride"] = 165.73, ["Mega|Fly|Ride"] = 216.25}},
    ["rbxassetid://16000498338"] = {name = "Groundhog", prices = {["default"] = 150.94, ["Fly"] = 283.59, ["Ride"] = 179.82, ["Fly|Ride"] = 301.88, ["Neon"] = 849.8, ["Neon|Ride"] = 849.19, ["Neon|Fly|Ride"] = 1034.63, ["Mega"] = 8497.86, ["Mega|Fly|Ride"] = 3215.39}},
    ["rbxassetid://73268582142443"] = {name = "Kelp Raider", prices = {["default"] = 2.1, ["Neon"] = 4.54, ["Neon|Ride"] = 48.88, ["Mega"] = 59.07, ["Mega|Ride"] = 93.5, ["Mega|Fly|Ride"] = 420.19}},
    ["rbxassetid://16369178617"] = {name = "Ornate Horned Frog", prices = {["default"] = 3.94, ["Fly"] = 103.68, ["Ride"] = 42.5, ["Fly|Ride"] = 142.35, ["Neon"] = 17.33, ["Neon|Ride"] = 167.84, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 279.38, ["Mega|Ride"] = 656.25, ["Mega|Fly|Ride"] = 1062.25}},
    ["rbxassetid://6245080170"] = {name = "Lunar Ox", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 12.65, ["Fly|Ride"] = 30.19, ["Neon"] = 5.25, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 23.16, ["Neon|Fly|Ride"] = 61.63, ["Mega"] = 63.75, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 127.49}},
    ["rbxassetid://92652981666929"] = {name = "Starmite", prices = {["default"] = 2.1, ["Ride"] = 18.38, ["Fly|Ride"] = 123.22, ["Neon"] = 8.54, ["Neon|Fly"] = 42.5, ["Neon|Ride"] = 103.52, ["Mega"] = 90.57, ["Mega|Ride"] = 185.11}},
    ["rbxassetid://9482496753"] = {name = "King Penguin", prices = {["default"] = 2.63, ["Fly"] = 22.32, ["Ride"] = 15.61, ["Fly|Ride"] = 34.13, ["Neon"] = 18.38, ["Neon|Ride"] = 56.97, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 144.38, ["Mega|Ride"] = 196.69, ["Mega|Fly|Ride"] = 308.9}},
    ["rbxassetid://10489161125"] = {name = "Tanuki", prices = {["default"] = 3.41, ["Ride"] = 19.69, ["Fly|Ride"] = 246.75, ["Neon"] = 28.67, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 630.98, ["Mega"] = 183.75, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 282.56}},
    ["rbxassetid://7126720060"] = {name = "Wyvern", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 14.01, ["Fly|Ride"] = 34.81, ["Neon"] = 19.67, ["Neon|Fly"] = 49.94, ["Neon|Ride"] = 24.68, ["Neon|Fly|Ride"] = 67.96, ["Mega"] = 233.63, ["Mega|Fly"] = 384.57, ["Mega|Ride"] = 127.3, ["Mega|Fly|Ride"] = 208.95}},
    ["rbxassetid://4506925800"] = {name = "Swan", prices = {["default"] = 56.44, ["Fly"] = 78.75, ["Ride"] = 91.88, ["Fly|Ride"] = 155.04, ["Neon"] = 308.9, ["Neon|Fly"] = 394.42, ["Neon|Ride"] = 254.94, ["Neon|Fly|Ride"] = 316.32, ["Mega|Ride"] = 1429.81, ["Mega|Fly|Ride"] = 1307.22}},
    ["rbxassetid://13621428133"] = {name = "Tortuga de la Isla", prices = {["default"] = 195.57, ["Fly"] = 203.44, ["Ride"] = 192.94, ["Fly|Ride"] = 254.05, ["Neon|Ride"] = 891.23, ["Neon|Fly|Ride"] = 956.02, ["Mega"] = 10622.32, ["Mega|Fly|Ride"] = 3117.72}},
    ["rbxassetid://6684832189"] = {name = "Lamb", prices = {["default"] = 62.87, ["Fly"] = 84, ["Ride"] = 65.58, ["Fly|Ride"] = 103.69, ["Neon"] = 274.32, ["Neon|Fly"] = 771.64, ["Neon|Ride"] = 271.68, ["Neon|Fly|Ride"] = 373.03, ["Mega"] = 1112.16, ["Mega|Ride"] = 1133.42, ["Mega|Fly|Ride"] = 892.5}},
    ["rbxassetid://122365328950491"] = {name = "Blossom Snake", prices = {["default"] = 3.94, ["Fly"] = 849.71, ["Ride"] = 26.38, ["Neon"] = 13.13, ["Neon|Ride"] = 62.88, ["Mega"] = 147, ["Mega|Ride"] = 175.88, ["Mega|Fly|Ride"] = 224.45}},
    ["rbxassetid://14360919997"] = {name = "Toasty Red Panda", prices = {["default"] = 7.86, ["Ride"] = 19.69, ["Fly|Ride"] = 78.75, ["Neon"] = 73.97, ["Neon|Ride"] = 57.88, ["Neon|Fly|Ride"] = 184.85, ["Mega"] = 249.38, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://3181727278"] = {name = "Rabbit", prices = {["default"] = 2.1, ["Fly"] = 31.49, ["Ride"] = 25.47, ["Fly|Ride"] = 42.5, ["Neon"] = 5.16, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 84.99, ["Mega"] = 24.94, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 72.19, ["Mega|Fly|Ride"] = 135.26}},
    ["rbxassetid://14782579567"] = {name = "Nightmare Owl", prices = {["default"] = 4.87, ["Fly"] = 26.25, ["Ride"] = 23.63, ["Fly|Ride"] = 103.69, ["Neon"] = 59.07, ["Neon|Fly"] = 155.04, ["Neon|Ride"] = 94.5, ["Neon|Fly|Ride"] = 82.69, ["Mega"] = 269.82, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://6498256342"] = {name = "Narwhal", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 14.44, ["Fly|Ride"] = 43.32, ["Neon"] = 28.7, ["Neon|Fly"] = 145.69, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 124.69, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 170.63}},
    ["rbxassetid://9227407648"] = {name = "Ibex", prices = {["default"] = 2.63, ["Ride"] = 15.91, ["Fly|Ride"] = 328.13, ["Neon"] = 56.44, ["Neon|Ride"] = 54.28, ["Neon|Fly|Ride"] = 138.11, ["Mega"] = 212.46, ["Mega|Ride"] = 164.07, ["Mega|Fly|Ride"] = 523.69}},
    ["rbxassetid://16440727263"] = {name = "Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 28.67, ["Ride"] = 15.74, ["Neon"] = 2.1, ["Neon|Fly"] = 62.49, ["Neon|Ride"] = 16.96, ["Neon|Fly|Ride"] = 63.75, ["Mega"] = 11.59, ["Mega|Ride"] = 28.7, ["Mega|Fly|Ride"] = 85.32}},
    ["rbxassetid://10318106327"] = {name = "Yellow Butterfly", prices = {["default"] = 2.1, ["Fly"] = 56.28, ["Ride"] = 19.14, ["Fly|Ride"] = 56.44, ["Neon"] = 10.98, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 68.18, ["Mega"] = 71.18, ["Mega|Ride"] = 104.13, ["Mega|Fly|Ride"] = 191.22}},
    ["rbxassetid://13894169749"] = {name = "Black Kite", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 18.15, ["Fly|Ride"] = 59.07, ["Neon"] = 30.19, ["Neon|Ride"] = 57.38, ["Neon|Fly|Ride"] = 567.25, ["Mega"] = 138.76, ["Mega|Fly|Ride"] = 271.69}},
    ["rbxassetid://4506925595"] = {name = "Polar Bear", prices = {["default"] = 91.86, ["Fly"] = 142.34, ["Ride"] = 131.25, ["Fly|Ride"] = 220.96, ["Neon"] = 345.06, ["Neon|Fly"] = 526.32, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 424.91, ["Mega|Fly|Ride"] = 1706.25}},
    ["rbxassetid://14639006189"] = {name = "Canada Goose", prices = {["default"] = 7.46, ["Fly"] = 84.98, ["Ride"] = 49.75, ["Neon"] = 45.49, ["Neon|Ride"] = 105.17, ["Neon|Fly|Ride"] = 283.63, ["Mega"] = 287.44, ["Mega|Ride"] = 259.88, ["Mega|Fly|Ride"] = 565.11}},
    ["rbxassetid://5721844402"] = {name = "Triceratops", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 19.14, ["Fly|Ride"] = 49.29, ["Neon"] = 24.93, ["Neon|Ride"] = 15.74, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 249.9, ["Mega|Ride"] = 245.39, ["Mega|Fly|Ride"] = 301.88}},
    ["rbxassetid://83805820117149"] = {name = "Golden Jaguar", prices = {["default"] = 13.13, ["Ride"] = 31.24, ["Fly|Ride"] = 156.19, ["Neon"] = 78.62, ["Neon|Ride"] = 108.35, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 452.66, ["Mega|Ride"] = 490.88, ["Mega|Fly|Ride"] = 496.15}},
    ["rbxassetid://13936754497"] = {name = "Pinocchio", prices = {["default"] = 3.92}},
    ["rbxassetid://17059776562"] = {name = "Ankylosaurus", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Fly|Ride"] = 212.46, ["Neon"] = 23.63, ["Neon|Ride"] = 36.74, ["Neon|Fly|Ride"] = 567.25, ["Mega"] = 273.67, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 547.98}},
    ["rbxassetid://3181727813"] = {name = "Horse", prices = {["default"] = 21, ["Fly"] = 31.49, ["Ride"] = 28.69, ["Fly|Ride"] = 53.53, ["Neon|Fly"] = 101818.18, ["Neon|Ride"] = 115.5, ["Neon|Fly|Ride"] = 152.24, ["Mega"] = 2124.47, ["Mega|Ride"] = 609.74, ["Mega|Fly|Ride"] = 524.99}},
    ["rbxassetid://101098195340953"] = {name = "Mexican Wolf", prices = {["default"] = 2.1, ["Ride"] = 21.26, ["Neon"] = 2.63, ["Neon|Ride"] = 41.64, ["Neon|Fly|Ride"] = 121.11, ["Mega"] = 18.38, ["Mega|Fly"] = 283.63, ["Mega|Ride"] = 52.49, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://13894408663"] = {name = "Seagull", prices = {["default"] = 3.29, ["Ride"] = 27.67, ["Fly|Ride"] = 567.25, ["Neon"] = 17.37, ["Neon|Ride"] = 231.39, ["Neon|Fly|Ride"] = 191.94, ["Mega"] = 247.49, ["Mega|Fly"] = 386.4, ["Mega|Ride"] = 203.44, ["Mega|Fly|Ride"] = 241.15}},
    ["rbxassetid://6998403532"] = {name = "Sasquatch", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 15.39, ["Fly|Ride"] = 52.5, ["Neon"] = 11.7, ["Neon|Ride"] = 25.99, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 104.74, ["Mega|Ride"] = 122.07, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://108348392849720"] = {name = "Water Opossum", prices = {["default"] = 2.1, ["Ride"] = 18.38, ["Fly|Ride"] = 194.38, ["Neon"] = 3.94, ["Neon|Ride"] = 20.98, ["Mega"] = 26.25, ["Mega|Ride"] = 55.13, ["Mega|Fly|Ride"] = 134.92}},
    ["rbxassetid://11758575705"] = {name = "Moon Rabbit", prices = {["default"] = 19.66, ["Fly"] = 155.02, ["Ride"] = 72.19, ["Neon"] = 164.07, ["Neon|Fly"] = 283.63, ["Neon|Ride"] = 292.69, ["Mega|Ride"] = 825.82, ["Mega|Fly|Ride"] = 773.07}},
    ["rbxassetid://15922874831"] = {name = "Roadrunner", prices = {["default"] = 3.94, ["Ride"] = 36.12, ["Fly|Ride"] = 209.99, ["Neon"] = 42.39, ["Mega"] = 201.28, ["Mega|Ride"] = 263.45, ["Mega|Fly|Ride"] = 992.14}},
    ["rbxassetid://6060988175"] = {name = "Snowman", prices = {["default"] = 3.92, ["Fly"] = 35.86, ["Ride"] = 27.57, ["Fly|Ride"] = 95.61, ["Neon"] = 26.25, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 280.88, ["Mega|Ride"] = 178.38, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://12720029414"] = {name = "Wood Pigeon", prices = {["default"] = 55.08, ["Fly"] = 210.31, ["Ride"] = 105, ["Neon"] = 424.91, ["Mega|Ride"] = 1774.64, ["Mega|Fly|Ride"] = 1836.19}},
    ["rbxassetid://136340738568203"] = {name = "Mr Whiskerpips", prices = {["default"] = 8.71, ["Fly"] = 32.94, ["Ride"] = 27.43, ["Fly|Ride"] = 88.34, ["Neon"] = 39.35, ["Neon|Ride"] = 58.36, ["Neon|Fly|Ride"] = 180.59, ["Mega"] = 216.57, ["Mega|Ride"] = 197.14, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://127204329704553"] = {name = "German Shepherd", prices = {["default"] = 71.01, ["Fly"] = 115.68, ["Ride"] = 84.99, ["Fly|Ride"] = 254.94, ["Neon"] = 210, ["Neon|Ride"] = 231, ["Neon|Fly|Ride"] = 376.69, ["Mega"] = 849.8, ["Mega|Ride"] = 761.25, ["Mega|Fly|Ride"] = 955.5}},
    ["rbxassetid://99868640713300"] = {name = "Puptune", prices = {["default"] = 15.75, ["Ride"] = 43.32, ["Fly|Ride"] = 130.68, ["Neon"] = 66.94, ["Neon|Fly"] = 249.38, ["Neon|Ride"] = 82.62, ["Neon|Fly|Ride"] = 140.44, ["Mega"] = 283.5, ["Mega|Ride"] = 300.28, ["Mega|Fly|Ride"] = 404.11}},
    ["rbxassetid://9993276067"] = {name = "2022 Uplift Butterfly", prices = {["default"] = 13.13, ["Fly"] = 26.25, ["Ride"] = 45.94, ["Fly|Ride"] = 78.75, ["Neon"] = 39.38, ["Neon|Ride"] = 63.62, ["Neon|Fly|Ride"] = 555.31, ["Mega"] = 623.56, ["Mega|Ride"] = 1062.25, ["Mega|Fly|Ride"] = 380.3}},
    ["rbxassetid://136574776317301"] = {name = "Sweetheart Rat", prices = {["default"] = 15.75, ["Ride"] = 52.5, ["Fly|Ride"] = 155.04, ["Neon"] = 46.29, ["Neon|Ride"] = 100.06, ["Neon|Fly|Ride"] = 524.85, ["Mega"] = 257.01, ["Mega|Ride"] = 259.01, ["Mega|Fly|Ride"] = 304.5}},
    ["rbxassetid://17649489402"] = {name = "Cow Calf", prices = {["default"] = 8.71, ["Fly"] = 65.63, ["Ride"] = 19.69, ["Neon"] = 39.37, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 113.67, ["Mega"] = 279.57, ["Mega|Fly"] = 567.25, ["Mega|Ride"] = 270.72, ["Mega|Fly|Ride"] = 481.69}},
    ["rbxassetid://77869404304609"] = {name = "Budgie Witch", prices = {["default"] = 2.1, ["Fly"] = 5381.7, ["Fly|Ride"] = 65.63, ["Neon"] = 2.1, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 11.82, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://111676861947081"] = {name = "The Black Dog", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Fly|Ride"] = 68, ["Neon"] = 9.16, ["Neon|Fly"] = 106.23, ["Neon|Ride"] = 60.57, ["Neon|Fly|Ride"] = 100.93, ["Mega"] = 98.44, ["Mega|Fly|Ride"] = 276.2}},
    ["rbxassetid://13104122472"] = {name = "Borhyaena Gigantica", prices = {["default"] = 2.1, ["Ride"] = 63.74, ["Neon"] = 22.36, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 211.39, ["Mega"] = 283.63, ["Mega|Ride"] = 397.29}},
    ["rbxassetid://105232492496005"] = {name = "Firefighter Gibbon", prices = {["default"] = 5.25, ["Ride"] = 31.25, ["Neon"] = 18.35, ["Neon|Ride"] = 40.51, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 123.38, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 266.64}},
    ["rbxassetid://3409443514"] = {name = "Elephant", prices = {["default"] = 459.38, ["Fly"] = 637.28, ["Ride"] = 517.07, ["Fly|Ride"] = 561.75, ["Neon|Ride"] = 1617.37, ["Neon|Fly|Ride"] = 1443.75, ["Mega|Fly|Ride"] = 5249.99}},
    ["rbxassetid://10137833682"] = {name = "Brown-Chested Pheasant", prices = {["default"] = 3.93, ["Fly"] = 57.22, ["Ride"] = 21, ["Fly|Ride"] = 62.46, ["Neon"] = 27.62, ["Neon|Ride"] = 63.74, ["Mega"] = 297.94, ["Mega|Ride"] = 283.63, ["Mega|Fly|Ride"] = 321.57}},
    ["rbxassetid://12490691849"] = {name = "Gecko", prices = {["default"] = 7.44, ["Fly"] = 70.88, ["Ride"] = 17.28, ["Fly|Ride"] = 113.67, ["Neon"] = 76.5, ["Neon|Fly"] = 315, ["Neon|Ride"] = 81, ["Mega"] = 291.06, ["Mega|Ride"] = 271.17, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://9913459163"] = {name = "Trapdoor Snail", prices = {["default"] = 3.93, ["Fly"] = 91.88, ["Ride"] = 23.23, ["Fly|Ride"] = 318.68, ["Neon"] = 18.4, ["Mega"] = 113.67, ["Mega|Ride"] = 354.38, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://124413732651376"] = {name = "Gumball Caterpillar", prices = {["default"] = 2.1, ["Fly"] = 31.24, ["Ride"] = 21, ["Neon"] = 5.25, ["Neon|Fly"] = 41.88, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 113.67, ["Mega"] = 52.17, ["Mega|Ride"] = 95.31, ["Mega|Fly|Ride"] = 192.09}},
    ["rbxassetid://96107383056013"] = {name = "Gummy Guana", prices = {["default"] = 2.1, ["Ride"] = 71.12, ["Neon"] = 2.1, ["Neon|Ride"] = 28.7, ["Neon|Fly|Ride"] = 108.75, ["Mega"] = 18.38, ["Mega|Ride"] = 38.07, ["Mega|Fly|Ride"] = 185.35}},
    ["rbxassetid://3261465951"] = {name = "Blue Egg", prices = {["default"] = 1443.75}},
    ["rbxassetid://11245006051"] = {name = "Therapy Dog", prices = {["default"] = 6.57, ["Ride"] = 31.5, ["Neon"] = 68.6, ["Neon|Ride"] = 46.29, ["Mega"] = 558.48, ["Mega|Ride"] = 388.42, ["Mega|Fly|Ride"] = 1052.68}},
    ["rbxassetid://76323474173289"] = {name = "Kelp Crewmate", prices = {["default"] = 2.1, ["Neon"] = 3.81, ["Neon|Ride"] = 53.12, ["Neon|Fly|Ride"] = 123.8, ["Mega"] = 37.17, ["Mega|Ride"] = 84.99, ["Mega|Fly|Ride"] = 222.48}},
    ["rbxassetid://14978701264"] = {name = "Scarecrow Horse", prices = {["default"] = 2.63, ["Fly"] = 42.5, ["Ride"] = 21, ["Fly|Ride"] = 525, ["Neon"] = 7.23, ["Neon|Fly"] = 42, ["Neon|Ride"] = 30.7, ["Neon|Fly|Ride"] = 73.5, ["Mega"] = 46.29, ["Mega|Ride"] = 113.67, ["Mega|Fly|Ride"] = 229.46}},
    ["rbxassetid://3409443801"] = {name = "Lion", prices = {["default"] = 393.75, ["Fly"] = 492.82, ["Ride"] = 405.57, ["Fly|Ride"] = 531.12, ["Neon|Ride"] = 1515.82, ["Neon|Fly|Ride"] = 1508.38, ["Mega|Fly|Ride"] = 7498.3}},
    ["rbxassetid://13979014954"] = {name = "Fossa", prices = {["default"] = 4.65, ["Fly"] = 196.88, ["Ride"] = 59.07, ["Fly|Ride"] = 142.35, ["Neon"] = 42.5, ["Neon|Ride"] = 130.19, ["Mega"] = 183.75, ["Mega|Ride"] = 255.91, ["Mega|Fly|Ride"] = 422.78}},
    ["rbxassetid://137886461285917"] = {name = "Angus Cow", prices = {["default"] = 2.1, ["Fly"] = 42.5, ["Ride"] = 54.38, ["Fly|Ride"] = 52.5, ["Neon"] = 3.94, ["Neon|Fly"] = 231.39, ["Neon|Ride"] = 23.16, ["Mega"] = 25.87, ["Mega|Fly"] = 63, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 170.63}},
    ["rbxassetid://128343324254978"] = {name = "Blue Cat", prices = {["default"] = 2.1, ["Ride"] = 255.94, ["Neon"] = 2.1, ["Neon|Ride"] = 17.36, ["Mega"] = 21, ["Mega|Ride"] = 65.62, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://79274485636628"] = {name = "Indian Flying Fox", prices = {["default"] = 6.57, ["Fly"] = 76.13, ["Ride"] = 32.82, ["Fly|Ride"] = 143.07, ["Neon"] = 70.11, ["Neon|Ride"] = 82.16, ["Neon|Fly|Ride"] = 210.33, ["Mega"] = 217.88, ["Mega|Ride"] = 313.37, ["Mega|Fly|Ride"] = 301.88}},
    ["rbxassetid://96039704958671"] = {name = "Singularity Pisces", prices = {["default"] = 8.4, ["Neon"] = 70.66, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 843.94, ["Mega"] = 293.86, ["Mega|Ride"] = 567.25, ["Mega|Fly|Ride"] = 616.23}},
    ["rbxassetid://12489494348"] = {name = "Komodo Dragon", prices = {["default"] = 6.56, ["Neon"] = 98.44, ["Neon|Ride"] = 283.63, ["Mega"] = 582.74, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 479.07}},
    ["rbxassetid://14360919129"] = {name = "Flaming Zebra", prices = {["default"] = 26.25, ["Ride"] = 52.5, ["Fly|Ride"] = 212.46, ["Neon"] = 74.32, ["Neon|Ride"] = 92.56, ["Neon|Fly|Ride"] = 142.35, ["Mega"] = 495.14, ["Mega|Ride"] = 478.07, ["Mega|Fly|Ride"] = 424.91}},
    ["rbxassetid://108242367048842"] = {name = "Honey Badger", prices = {["default"] = 375.77, ["Ride"] = 341.25, ["Fly|Ride"] = 552.38, ["Neon"] = 1274.69, ["Neon|Ride"] = 1558.31, ["Neon|Fly|Ride"] = 1405.69, ["Mega|Fly|Ride"] = 3726.19}},
    ["rbxassetid://11119262646"] = {name = "Evil Chickatrice", prices = {["default"] = 3.94, ["Fly"] = 39.38, ["Ride"] = 20.2, ["Fly|Ride"] = 63.75, ["Neon"] = 21, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 141.38, ["Mega"] = 721.81, ["Mega|Ride"] = 211.32, ["Mega|Fly|Ride"] = 263.31}},
    ["rbxassetid://120631772928905"] = {name = "Subzero Scorpion", prices = {["default"] = 4.52, ["Ride"] = 27.57, ["Fly|Ride"] = 99.87, ["Neon"] = 106.23, ["Mega"] = 227.33, ["Mega|Fly|Ride"] = 840}},
    ["rbxassetid://70394243440806"] = {name = "Ghostly Cat", prices = {["default"] = 6.29, ["Ride"] = 31.5, ["Fly|Ride"] = 231.39, ["Neon"] = 21, ["Neon|Ride"] = 63.75, ["Neon|Fly|Ride"] = 108.75, ["Mega"] = 157.12, ["Mega|Ride"] = 195.05, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://108186720416551"] = {name = "Storm Condor", prices = {["default"] = 2.1, ["Ride"] = 31.5, ["Fly|Ride"] = 84.98, ["Neon"] = 6.57, ["Neon|Fly"] = 140.17, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 142.35, ["Mega"] = 28.88, ["Mega|Fly"] = 109.43, ["Mega|Ride"] = 70.11, ["Mega|Fly|Ride"] = 308.9}},
    ["rbxassetid://11181152874"] = {name = "Mule", prices = {["default"] = 31.06, ["Ride"] = 53.12, ["Neon"] = 171.39, ["Neon|Ride"] = 212.46, ["Neon|Fly|Ride"] = 354.8, ["Mega"] = 2493.75, ["Mega|Ride"] = 1049.5, ["Mega|Fly|Ride"] = 891.62}},
    ["rbxassetid://94781392732758"] = {name = "Onza", prices = {["default"] = 2.1, ["Fly"] = 578.38, ["Ride"] = 19.14, ["Fly|Ride"] = 138.84, ["Neon"] = 7.76, ["Neon|Fly"] = 184.85, ["Neon|Ride"] = 31.6, ["Neon|Fly|Ride"] = 132.2, ["Mega"] = 51.19, ["Mega|Ride"] = 75.87, ["Mega|Fly|Ride"] = 127.32}},
    ["rbxassetid://102763887893057"] = {name = "Cherub Chipmunk", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Fly|Ride"] = 46.13, ["Neon"] = 3.94, ["Neon|Fly"] = 31.01, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 155.76, ["Mega"] = 28.7, ["Mega|Fly"] = 62.49, ["Mega|Ride"] = 56.44, ["Mega|Fly|Ride"] = 123.38}},
    ["rbxassetid://104845330408668"] = {name = "Icy Porcupine", prices = {["default"] = 2.1, ["Fly"] = 1519.88, ["Ride"] = 19.69, ["Fly|Ride"] = 71.18, ["Neon"] = 6.39, ["Neon|Ride"] = 62.49, ["Neon|Fly|Ride"] = 99.87, ["Mega"] = 57.75, ["Mega|Ride"] = 106.23, ["Mega|Fly|Ride"] = 149.63}},
    ["rbxassetid://12597275903"] = {name = "White Sand Dollar", prices = {["default"] = 68.25, ["Fly"] = 110.48, ["Ride"] = 65.63, ["Fly|Ride"] = 110.14, ["Neon"] = 240.09, ["Neon|Ride"] = 225.21, ["Neon|Fly|Ride"] = 708.52, ["Mega|Fly|Ride"] = 819}},
    ["rbxassetid://9901393350"] = {name = "Irish Water Spaniel", prices = {["default"] = 269.7, ["Ride"] = 305.82, ["Fly|Ride"] = 424.91, ["Neon"] = 1133.42, ["Neon|Ride"] = 1081.5, ["Neon|Fly|Ride"] = 1018.5, ["Mega"] = 12746.77, ["Mega|Fly|Ride"] = 7218.75}},
    ["rbxassetid://128640048014369"] = {name = "River Otter", prices = {["default"] = 3.93, ["Neon"] = 19.08, ["Neon|Ride"] = 34.01, ["Mega"] = 78.68, ["Mega|Fly"] = 216.57, ["Mega|Ride"] = 195.05, ["Mega|Fly|Ride"] = 441.32}},
    ["rbxassetid://138984599254588"] = {name = "Tree Sasquatch", prices = {["default"] = 2.63, ["Ride"] = 25.51, ["Neon"] = 12.74, ["Neon|Ride"] = 115.7, ["Mega"] = 73.5, ["Mega|Fly"] = 283.63, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 427.02}},
    ["rbxassetid://15870220155"] = {name = "Vulture", prices = {["default"] = 3.94, ["Fly"] = 4532.01, ["Ride"] = 22, ["Neon"] = 32.82, ["Mega"] = 289.23, ["Mega|Ride"] = 337.32, ["Mega|Fly|Ride"] = 308.9}},
    ["rbxassetid://7734902490"] = {name = "Halloween Black Mummy Cat", prices = {["default"] = 2.1, ["Ride"] = 23.73, ["Neon"] = 4.6, ["Neon|Ride"] = 30.8, ["Neon|Fly|Ride"] = 120.32, ["Mega"] = 60.56, ["Mega|Ride"] = 53.96, ["Mega|Fly|Ride"] = 127.5}},
    ["rbxassetid://116677376014234"] = {name = "Sunflower Friend", prices = {["default"] = 2.1, ["Neon"] = 6.57, ["Mega"] = 25.98}},
    ["rbxassetid://13186022212"] = {name = "Grinmoire", prices = {["default"] = 2.1, ["Fly"] = 57.75, ["Ride"] = 15.94, ["Fly|Ride"] = 23.63, ["Neon"] = 3.44, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 62.49, ["Mega"] = 31.49, ["Mega|Fly"] = 88.18, ["Mega|Ride"] = 92.56, ["Mega|Fly|Ride"] = 213.94}},
    ["rbxassetid://11119263014"] = {name = "Chickatrice", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 15.91, ["Fly|Ride"] = 35.87, ["Neon"] = 7.88, ["Neon|Fly"] = 31.25, ["Neon|Ride"] = 24.28, ["Neon|Fly|Ride"] = 57.75, ["Mega"] = 130.68, ["Mega|Ride"] = 129.94, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://13104110160"] = {name = "Blue Ringed Octopus", prices = {["default"] = 44.63, ["Fly"] = 70.88, ["Ride"] = 28.69, ["Fly|Ride"] = 113.35, ["Neon"] = 184.85, ["Mega"] = 509.88, ["Mega|Fly"] = 393.75, ["Mega|Ride"] = 557.82, ["Mega|Fly|Ride"] = 523.93}},
    ["rbxassetid://16088265753"] = {name = "Flaming Fox", prices = {["default"] = 64.32, ["Fly"] = 91.88, ["Ride"] = 84, ["Fly|Ride"] = 167.85, ["Neon"] = 403.66, ["Neon|Fly"] = 424.91, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 353.07, ["Mega|Ride"] = 1220.63, ["Mega|Fly|Ride"] = 1260}},
    ["rbxassetid://84105347355723"] = {name = "Gibbon", prices = {["default"] = 2.1, ["Ride"] = 21.26, ["Fly|Ride"] = 131.25, ["Neon"] = 8.51, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 282.19, ["Mega"] = 40.38, ["Mega|Ride"] = 46.29, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://9543194411"] = {name = "Swordfish", prices = {["default"] = 2.1, ["Fly"] = 21.9, ["Ride"] = 12.76, ["Fly|Ride"] = 39.35, ["Neon"] = 2.63, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 59.07, ["Mega"] = 27.57, ["Mega|Fly"] = 157.5, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 115.5}},
    ["rbxassetid://11706157391"] = {name = "Steppe Lion", prices = {["default"] = 3.71, ["Ride"] = 40.25, ["Fly|Ride"] = 131.25, ["Neon"] = 71.18, ["Neon|Ride"] = 424.91, ["Mega"] = 619.31, ["Mega|Ride"] = 590.63, ["Mega|Fly|Ride"] = 652.98}},
    ["rbxassetid://18119064023"] = {name = "Bald Eagle", prices = {["default"] = 259.17, ["Fly"] = 312.38, ["Ride"] = 354.76, ["Fly|Ride"] = 509.88, ["Neon|Ride"] = 1487.14, ["Mega"] = 6232.12, ["Mega|Fly|Ride"] = 6373.4}},
    ["rbxassetid://6060991172"] = {name = "Lynx", prices = {["default"] = 18.1, ["Fly"] = 209.88, ["Ride"] = 43.08, ["Fly|Ride"] = 212.46, ["Neon"] = 168, ["Neon|Ride"] = 193.2, ["Neon|Fly|Ride"] = 313.69, ["Mega|Ride"] = 630, ["Mega|Fly|Ride"] = 654.94}},
    ["rbxassetid://10614198346"] = {name = "Pomeranian", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 20.2, ["Neon"] = 6.57, ["Neon|Ride"] = 31.88, ["Neon|Fly|Ride"] = 71.18, ["Mega"] = 65.63, ["Mega|Ride"] = 110.14, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://13663102008"] = {name = "Angler Fish", prices = {["default"] = 2.1, ["Fly"] = 212.43, ["Ride"] = 15.89, ["Neon"] = 15.74, ["Neon|Ride"] = 84.99, ["Mega"] = 211.32, ["Mega|Ride"] = 308.9}},
    ["rbxassetid://5067925193"] = {name = "Toy Monkey", prices = {["default"] = 22.32, ["Fly"] = 212.43, ["Ride"] = 36.75, ["Fly|Ride"] = 57.75, ["Neon"] = 274.08, ["Neon|Ride"] = 270.12, ["Neon|Fly|Ride"] = 272.45, ["Mega"] = 2549.37, ["Mega|Ride"] = 745.5, ["Mega|Fly|Ride"] = 919.91}},
    ["rbxassetid://15698960105"] = {name = "Kookaburra", prices = {["default"] = 76.07, ["Fly"] = 184.82, ["Ride"] = 103.95, ["Fly|Ride"] = 159.67, ["Neon"] = 457.9, ["Neon|Ride"] = 460.44, ["Neon|Fly|Ride"] = 433.13, ["Mega"] = 3116.6, ["Mega|Fly|Ride"] = 2161.02}},
    ["rbxassetid://14266900917"] = {name = "Ring-tailed Lemur", prices = {["default"] = 170.63, ["Fly"] = 397.24, ["Ride"] = 250.68, ["Fly|Ride"] = 315, ["Neon"] = 920.97, ["Neon|Ride"] = 824.25, ["Neon|Fly|Ride"] = 982.8, ["Mega"] = 4957.45, ["Mega|Fly|Ride"] = 2625}},
    ["rbxassetid://10467419131"] = {name = "Leopard Cat", prices = {["default"] = 9.19, ["Fly"] = 66.93, ["Ride"] = 30.19, ["Fly|Ride"] = 155.56, ["Neon"] = 59.07, ["Neon|Ride"] = 127.49, ["Neon|Fly|Ride"] = 283.63, ["Mega"] = 367.5, ["Mega|Ride"] = 393.53, ["Mega|Fly|Ride"] = 439.69}},
    ["rbxassetid://6498256485"] = {name = "Crab", prices = {["default"] = 2.1, ["Fly"] = 17.01, ["Ride"] = 19.14, ["Fly|Ride"] = 40.51, ["Neon"] = 6.46, ["Neon|Fly"] = 71.18, ["Neon|Ride"] = 23.16, ["Neon|Fly|Ride"] = 67.98, ["Mega"] = 157.35, ["Mega|Ride"] = 142.25, ["Mega|Fly|Ride"] = 124.69}},
    ["rbxassetid://5721843587"] = {name = "Glyptodon", prices = {["default"] = 2.1, ["Fly"] = 38.99, ["Ride"] = 21.25, ["Fly|Ride"] = 48.57, ["Neon"] = 21, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 96.68, ["Mega"] = 234.63, ["Mega|Ride"] = 170.63, ["Mega|Fly|Ride"] = 240.09}},
    ["rbxassetid://13979141397"] = {name = "Giant Anteater", prices = {["default"] = 262.5, ["Ride"] = 308.44, ["Fly|Ride"] = 258.56, ["Neon"] = 1256.07, ["Neon|Ride"] = 1400.44, ["Neon|Fly|Ride"] = 1682.59, ["Mega|Fly|Ride"] = 4462.5}},
    ["rbxassetid://109730629255705"] = {name = "Ruddy Duck", prices = {["default"] = 2.1, ["Ride"] = 84.98, ["Neon"] = 6.67, ["Neon|Fly|Ride"] = 118125, ["Mega"] = 23.63, ["Mega|Ride"] = 118.13}},
    ["rbxassetid://6498259006"] = {name = "Clownfish", prices = {["default"] = 3.81, ["Fly"] = 52.5, ["Ride"] = 15.94, ["Fly|Ride"] = 71.18, ["Neon"] = 19.14, ["Neon|Ride"] = 35.53, ["Neon|Fly|Ride"] = 97.13, ["Mega"] = 168.19, ["Mega|Ride"] = 276.2, ["Mega|Fly|Ride"] = 225.21}},
    ["rbxassetid://11758569695"] = {name = "Amami Rabbit", prices = {["default"] = 11.17, ["Ride"] = 140.21, ["Neon"] = 106.32, ["Neon|Ride"] = 130.68, ["Neon|Fly|Ride"] = 318.68, ["Mega"] = 531.12, ["Mega|Ride"] = 482.84, ["Mega|Fly|Ride"] = 505.58}},
    ["rbxassetid://11505509482"] = {name = "Ice Wolf", prices = {["default"] = 64.97, ["Fly"] = 108.34, ["Ride"] = 83.92, ["Fly|Ride"] = 91.88, ["Neon"] = 325.5, ["Neon|Ride"] = 551.25, ["Neon|Fly|Ride"] = 354.38, ["Mega|Fly|Ride"] = 1374.19}},
    ["rbxassetid://9994480266"] = {name = "Royal Palace Spaniel", prices = {["default"] = 20.2, ["Fly"] = 24.94, ["Ride"] = 20.98, ["Fly|Ride"] = 57.33, ["Neon"] = 108.75, ["Neon|Ride"] = 53.48, ["Neon|Fly|Ride"] = 127.49, ["Mega"] = 708.52, ["Mega|Ride"] = 992.14, ["Mega|Fly|Ride"] = 379.58}},
    ["rbxassetid://100897154120273"] = {name = "Clumpty", prices = {["default"] = 2.1, ["Ride"] = 57.37, ["Neon"] = 2.1, ["Neon|Ride"] = 47.22, ["Neon|Fly|Ride"] = 197.59, ["Mega"] = 18.36, ["Mega|Fly|Ride"] = 424.91}},
    ["rbxassetid://11108831285"] = {name = "Ocelot", prices = {["default"] = 2.1, ["Fly"] = 23.15, ["Ride"] = 15.75, ["Fly|Ride"] = 39.38, ["Neon"] = 2.52, ["Neon|Ride"] = 28.7, ["Neon|Fly|Ride"] = 67.38, ["Mega"] = 17.05, ["Mega|Ride"] = 34.13, ["Mega|Fly|Ride"] = 77.46}},
    ["rbxassetid://99323773370664"] = {name = "Dire Wolf", prices = {["default"] = 2.63, ["Ride"] = 44.63, ["Fly|Ride"] = 131.25, ["Neon"] = 19.69, ["Neon|Fly"] = 116.13, ["Neon|Ride"] = 48.61, ["Neon|Fly|Ride"] = 142.35, ["Mega"] = 98.44, ["Mega|Ride"] = 124.69, ["Mega|Fly|Ride"] = 264.5}},
    ["rbxassetid://17649307413"] = {name = "Mini Pig", prices = {["default"] = 1430.63, ["Ride"] = 1443.75, ["Fly|Ride"] = 1429.32, ["Neon"] = 3281.25, ["Neon|Ride"] = 4248.93, ["Neon|Fly|Ride"] = 4248.93, ["Mega"] = 18270.38, ["Mega|Fly|Ride"] = 13636.88}},
    ["rbxassetid://12720029753"] = {name = "Border Collie", prices = {["default"] = 448.88, ["Ride"] = 523.69, ["Fly|Ride"] = 551.25, ["Neon|Ride"] = 2259.37, ["Neon|Fly|Ride"] = 1849.52, ["Mega"] = 13882.3, ["Mega|Fly|Ride"] = 5944.92}},
    ["rbxassetid://4440866760"] = {name = "Pig", prices = {["default"] = 312.38, ["Fly"] = 472.5, ["Ride"] = 328.13, ["Fly|Ride"] = 446.25, ["Neon"] = 737.2, ["Neon|Fly"] = 694.32, ["Neon|Ride"] = 708.75, ["Neon|Fly|Ride"] = 738.94, ["Mega|Fly|Ride"] = 2832.99}},
    ["rbxassetid://4506925854"] = {name = "Arctic Fox", prices = {["default"] = 265.13, ["Fly"] = 357, ["Ride"] = 308.44, ["Fly|Ride"] = 337.32, ["Neon"] = 679.19, ["Neon|Fly"] = 590.63, ["Neon|Ride"] = 721.88, ["Neon|Fly|Ride"] = 748.13, ["Mega|Fly|Ride"] = 2662.01}},
    ["rbxassetid://11758575618"] = {name = "Black Moon Bear", prices = {["default"] = 2.1, ["Fly"] = 28.69, ["Ride"] = 15.1, ["Fly|Ride"] = 34.73, ["Neon"] = 3.66, ["Neon|Fly"] = 155.04, ["Neon|Ride"] = 24.45, ["Neon|Fly|Ride"] = 51.19, ["Mega"] = 40.37, ["Mega|Ride"] = 120.32, ["Mega|Fly|Ride"] = 169.98}},
    ["rbxassetid://15547272520"] = {name = "Christmas Pudding Pup", prices = {["default"] = 157.5, ["Ride"] = 196.88, ["Fly|Ride"] = 291.38, ["Neon"] = 787.5, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 654.94, ["Mega"] = 2691.71, ["Mega|Ride"] = 2266.82, ["Mega|Fly|Ride"] = 1725.94}},
    ["rbxassetid://78519945248690"] = {name = "Zombie Chick", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 23.15, ["Fly|Ride"] = 36.75, ["Neon"] = 8.5, ["Neon|Ride"] = 31.25, ["Neon|Fly|Ride"] = 113.67, ["Mega"] = 39.38, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 220.5}},
    ["rbxassetid://10357178561"] = {name = "Ibis", prices = {["default"] = 2.1, ["Fly"] = 20.04, ["Ride"] = 15.94, ["Fly|Ride"] = 36.3, ["Neon"] = 11.7, ["Neon|Ride"] = 31.25, ["Neon|Fly|Ride"] = 71.18, ["Mega"] = 142.35, ["Mega|Ride"] = 135.99, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://96759122303055"] = {name = "Clubtail Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Neon"] = 3.91, ["Mega"] = 23.63, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://12778628897"] = {name = "Karate Gorilla", prices = {["default"] = 100.67, ["Ride"] = 66.94, ["Fly|Ride"] = 382.36, ["Neon"] = 262.62, ["Neon|Ride"] = 283.63, ["Mega"] = 462.76, ["Mega|Ride"] = 462.76, ["Mega|Fly|Ride"] = 956.02}},
    ["rbxassetid://13104121371"] = {name = "Poison Dart Frog", prices = {["default"] = 2.1, ["Fly"] = 65.6, ["Ride"] = 29.54, ["Neon"] = 28.6, ["Neon|Fly|Ride"] = 283.63, ["Mega"] = 142.35, ["Mega|Ride"] = 283.63}},
    ["rbxassetid://71881209536633"] = {name = "Humbug", prices = {["default"] = 2.1, ["Ride"] = 32.82, ["Neon"] = 2.1, ["Neon|Fly"] = 36.12, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 171.23, ["Mega"] = 15.75, ["Mega|Fly"] = 106.23, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 70.88}},
    ["rbxassetid://11109314958"] = {name = "Ghost Wolf", prices = {["default"] = 2.1, ["Fly"] = 31.87, ["Ride"] = 17.07, ["Fly|Ride"] = 34.13, ["Neon"] = 3.94, ["Neon|Fly"] = 71.19, ["Neon|Ride"] = 22, ["Neon|Fly|Ride"] = 54.38, ["Mega"] = 51.19, ["Mega|Fly"] = 99.8, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 140.44}},
    ["rbxassetid://16088267136"] = {name = "Wildfire Hawk", prices = {["default"] = 3.94, ["Fly"] = 55.08, ["Ride"] = 20.83, ["Fly|Ride"] = 52.5, ["Neon"] = 26.81, ["Neon|Fly"] = 42.5, ["Neon|Ride"] = 47.25, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 237.57, ["Mega|Fly|Ride"] = 424.91}},
    ["rbxassetid://16898328648"] = {name = "Preppy Capuchin Monkey", prices = {["default"] = 8.91, ["Ride"] = 32.94, ["Neon"] = 115.7, ["Neon|Ride"] = 142.35, ["Mega"] = 390.73, ["Mega|Ride"] = 339.93}},
    ["rbxassetid://15921713413"] = {name = "Thorny Devil", prices = {["default"] = 2.1, ["Ride"] = 24.45, ["Fly|Ride"] = 52.5, ["Neon"] = 20.25, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 694.13, ["Mega"] = 308.44, ["Mega|Ride"] = 459.38}},
    ["rbxassetid://16441364976"] = {name = "Gold Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 20.2, ["Fly|Ride"] = 84, ["Neon"] = 3.15, ["Neon|Ride"] = 28.7, ["Neon|Fly|Ride"] = 57.38, ["Mega"] = 38.06, ["Mega|Ride"] = 124.69, ["Mega|Fly|Ride"] = 141.75}},
    ["rbxassetid://8077189117"] = {name = "Puffin", prices = {["default"] = 131.25, ["Fly"] = 196.88, ["Ride"] = 130.2, ["Fly|Ride"] = 234.94, ["Neon"] = 1274.07, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 779.69, ["Neon|Fly|Ride"] = 1260.88, ["Mega"] = 8497.86, ["Mega|Fly|Ride"] = 2585.48}},
    ["rbxassetid://8663441120"] = {name = "Lunar Tiger", prices = {["default"] = 2.1, ["Fly"] = 18.32, ["Ride"] = 15.73, ["Fly|Ride"] = 62.49, ["Neon"] = 3.82, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 54.38, ["Mega"] = 23.39, ["Mega|Ride"] = 34.13, ["Mega|Fly|Ride"] = 82.82}},
    ["rbxassetid://17174216294"] = {name = "Skunk", prices = {["default"] = 5.25, ["Ride"] = 57.37, ["Fly|Ride"] = 142.35, ["Neon"] = 39.37, ["Neon|Ride"] = 104.41, ["Neon|Fly|Ride"] = 169.98, ["Mega"] = 229.69, ["Mega|Ride"] = 297.44, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://13981141292"] = {name = "Kiwi", prices = {["default"] = 53.11, ["Ride"] = 45.94, ["Fly|Ride"] = 170.63, ["Neon"] = 212.46, ["Neon|Ride"] = 177.32, ["Neon|Fly|Ride"] = 432.68, ["Mega"] = 687.75, ["Mega|Ride"] = 728.83, ["Mega|Fly|Ride"] = 708.52}},
    ["rbxassetid://3409443617"] = {name = "Meerkat", prices = {["default"] = 160.99, ["Ride"] = 193.77, ["Fly|Ride"] = 290.07, ["Neon"] = 878.48, ["Neon|Ride"] = 753.52, ["Neon|Fly|Ride"] = 748.13, ["Mega|Fly|Ride"] = 3412.5}},
    ["rbxassetid://99042906016947"] = {name = "Seafoam Butterfly", prices = {["default"] = 15.74, ["Neon"] = 73.5, ["Neon|Ride"] = 79.68, ["Mega"] = 286.79, ["Mega|Ride"] = 406.88, ["Mega|Fly|Ride"] = 447.71}},
    ["rbxassetid://15504847683"] = {name = "Gingerbread Hare", prices = {["default"] = 14.42, ["Fly"] = 84.98, ["Ride"] = 118.13, ["Fly|Ride"] = 424.91, ["Neon"] = 144.37, ["Neon|Ride"] = 169.98, ["Neon|Fly|Ride"] = 231, ["Mega"] = 525.81, ["Mega|Ride"] = 891.96, ["Mega|Fly|Ride"] = 552.38}},
    ["rbxassetid://15302316802"] = {name = "Peppermint Penguin", prices = {["default"] = 897.75, ["Fly"] = 1439.82, ["Ride"] = 917.44, ["Fly|Ride"] = 1036.88, ["Neon|Ride"] = 4248.93, ["Neon|Fly|Ride"] = 3478.13, ["Mega|Fly|Ride"] = 10742.82}},
    ["rbxassetid://10318106124"] = {name = "Scarlet Butterfly", prices = {["default"] = 5.25, ["Fly"] = 20.83, ["Ride"] = 27.57, ["Fly|Ride"] = 42, ["Neon"] = 19.28, ["Neon|Fly"] = 111.57, ["Neon|Ride"] = 77.53, ["Neon|Fly|Ride"] = 180.55, ["Mega"] = 127.49, ["Mega|Fly"] = 567.25, ["Mega|Ride"] = 177.19, ["Mega|Fly|Ride"] = 533.4}},
    ["rbxassetid://14145989411"] = {name = "Toy Poodle", prices = {["default"] = 3.94, ["Fly"] = 39.38, ["Ride"] = 26.25, ["Neon"] = 31.5, ["Neon|Ride"] = 61.35, ["Neon|Fly|Ride"] = 144.74, ["Mega"] = 155.04, ["Mega|Ride"] = 145.95, ["Mega|Fly|Ride"] = 229.69}},
    ["rbxassetid://82833859118891"] = {name = "Snowy Mammoth", prices = {["default"] = 2.1, ["Fly"] = 33.76, ["Ride"] = 21.26, ["Fly|Ride"] = 942.38, ["Neon"] = 3.94, ["Neon|Ride"] = 46.29, ["Neon|Fly|Ride"] = 198.65, ["Mega"] = 57.38, ["Mega|Fly"] = 147.67, ["Mega|Ride"] = 133.68, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://12917346501"] = {name = "Happy Duckling", prices = {["default"] = 11.81, ["Fly"] = 43.97, ["Ride"] = 31.87, ["Fly|Ride"] = 70.88, ["Neon"] = 63.72, ["Neon|Ride"] = 76.11, ["Neon|Fly|Ride"] = 199.5, ["Mega"] = 341.25, ["Mega|Ride"] = 313.69, ["Mega|Fly|Ride"] = 923.2}},
    ["rbxassetid://7064993901"] = {name = "2021 Uplift Butterfly", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 18.32, ["Fly|Ride"] = 49.93, ["Neon"] = 27.57, ["Neon|Fly"] = 42.5, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 282.56, ["Mega|Fly"] = 157.61, ["Mega|Ride"] = 252.82, ["Mega|Fly|Ride"] = 198.19}},
    ["rbxassetid://10926054144"] = {name = "Slug", prices = {["default"] = 2.1, ["Ride"] = 19.14, ["Neon"] = 6.39, ["Neon|Fly"] = 13125, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 129.94, ["Mega"] = 55.94, ["Mega|Ride"] = 118.13}},
    ["rbxassetid://11571113906"] = {name = "Glacier Moth", prices = {["default"] = 162.39, ["Ride"] = 205.43, ["Fly|Ride"] = 422.63, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 1388.25, ["Mega|Fly|Ride"] = 2974.27}},
    ["rbxassetid://73641371341710"] = {name = "Ice Cube", prices = {["default"] = 2.1, ["Ride"] = 36.12, ["Fly|Ride"] = 65.63, ["Neon"] = 7.87, ["Neon|Fly"] = 77.53, ["Neon|Ride"] = 31.25, ["Neon|Fly|Ride"] = 99.75, ["Mega"] = 61.69, ["Mega|Fly"] = 142.35, ["Mega|Ride"] = 92.44, ["Mega|Fly|Ride"] = 308.9}},
    ["rbxassetid://13077767764"] = {name = "Eel", prices = {["default"] = 6.57, ["Fly"] = 42.5, ["Neon"] = 59.07, ["Neon|Ride"] = 313.69, ["Mega"] = 169.32, ["Mega|Ride"] = 129.61, ["Mega|Fly|Ride"] = 397.29}},
    ["rbxassetid://134995672989153"] = {name = "Hammerhead Shark", prices = {["default"] = 2.1, ["Fly"] = 36.9, ["Ride"] = 15.91, ["Neon"] = 13.9, ["Neon|Ride"] = 36.75, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 107.63, ["Mega|Ride"] = 153.67, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://15555939727"] = {name = "Snow Monkey", prices = {["default"] = 77.44, ["Fly"] = 252, ["Ride"] = 144.38, ["Fly|Ride"] = 299.25, ["Neon"] = 311.06, ["Neon|Ride"] = 338.89, ["Neon|Fly|Ride"] = 639.85, ["Mega"] = 2655.59, ["Mega|Ride"] = 1680, ["Mega|Fly|Ride"] = 1321.57}},
    ["rbxassetid://11758575992"] = {name = "Water Rabbit", prices = {["default"] = 23.45, ["Fly"] = 39.38, ["Ride"] = 42.5, ["Fly|Ride"] = 142.35, ["Neon"] = 91.88, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 339.93, ["Mega"] = 420, ["Mega|Fly"] = 555.56, ["Mega|Ride"] = 666.03, ["Mega|Fly|Ride"] = 566.98}},
    ["rbxassetid://90987982535884"] = {name = "Great Pyrenees", prices = {["default"] = 24.94, ["Ride"] = 76.2, ["Neon"] = 98.44, ["Neon|Ride"] = 113.67, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 420, ["Mega|Ride"] = 401.35, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://84560154336174"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 31.24, ["Neon"] = 2.1, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 32.82, ["Mega"] = 23.63, ["Mega|Ride"] = 74.65, ["Mega|Fly|Ride"] = 219.19}},
    ["rbxassetid://4506847061"] = {name = "Reindeer", prices = {["default"] = 63.63, ["Fly"] = 99.86, ["Ride"] = 78.75, ["Fly|Ride"] = 155.02, ["Neon"] = 282.56, ["Neon|Fly"] = 317.62, ["Neon|Ride"] = 223.13, ["Neon|Fly|Ride"] = 301.88, ["Mega|Fly|Ride"] = 988.95}},
    ["rbxassetid://98687388677942"] = {name = "Moonpine", prices = {["default"] = 2.1, ["Ride"] = 19.02, ["Neon"] = 3.94, ["Neon|Ride"] = 92.56, ["Neon|Fly|Ride"] = 588, ["Mega"] = 57.22}},
    ["rbxassetid://11109032702"] = {name = "Green Amazon", prices = {["default"] = 11.69, ["Fly"] = 120.31, ["Ride"] = 21.09, ["Fly|Ride"] = 74.04, ["Neon"] = 28.88, ["Neon|Ride"] = 62.49, ["Neon|Fly|Ride"] = 168, ["Mega"] = 380.63, ["Mega|Ride"] = 310.2, ["Mega|Fly|Ride"] = 378.67}},
    ["rbxassetid://3743730108"] = {name = "Black Panther", prices = {["default"] = 40.94, ["Ride"] = 57.37, ["Fly|Ride"] = 131.25, ["Neon"] = 208.69, ["Neon|Fly"] = 286.81, ["Neon|Ride"] = 240.07, ["Neon|Fly|Ride"] = 346.5, ["Mega"] = 1151.47, ["Mega|Ride"] = 1007.01, ["Mega|Fly|Ride"] = 1033.05}},
    ["rbxassetid://3181727398"] = {name = "Chocolate Labrador", prices = {["default"] = 2.1, ["Fly"] = 12.76, ["Ride"] = 14.3, ["Fly|Ride"] = 47.24, ["Neon"] = 2.1, ["Neon|Fly"] = 27.55, ["Neon|Ride"] = 15.83, ["Neon|Fly|Ride"] = 39.37, ["Mega"] = 15.75, ["Mega|Ride"] = 24.94, ["Mega|Fly|Ride"] = 95.62}},
    ["rbxassetid://134636987874448"] = {name = "Nebula Snake", prices = {["default"] = 3.94, ["Ride"] = 23.15, ["Fly|Ride"] = 98.65, ["Neon"] = 15.74, ["Neon|Ride"] = 77.49, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 137.91, ["Mega|Ride"] = 202.91, ["Mega|Fly|Ride"] = 241.5}},
    ["rbxassetid://13104122150"] = {name = "Hippo", prices = {["default"] = 11.82, ["Ride"] = 36.75, ["Neon"] = 63.74, ["Neon|Ride"] = 63.75, ["Neon|Fly|Ride"] = 280.44, ["Mega"] = 509.88, ["Mega|Ride"] = 462.09, ["Mega|Fly|Ride"] = 406.88}},
    ["rbxassetid://103821295208934"] = {name = "Black Rhino", prices = {["default"] = 2.1, ["Ride"] = 18.17, ["Fly|Ride"] = 212.46, ["Neon"] = 2.1, ["Neon|Ride"] = 26.25, ["Mega"] = 13.13, ["Mega|Ride"] = 142.35, ["Mega|Fly|Ride"] = 331.42}},
    ["rbxassetid://14782580070"] = {name = "Undead Elk", prices = {["default"] = 2.1, ["Fly"] = 210, ["Ride"] = 23.63, ["Fly|Ride"] = 78.75, ["Neon"] = 19.69, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 283.49, ["Mega"] = 262.5, ["Mega|Fly"] = 787.5, ["Mega|Ride"] = 312.37, ["Mega|Fly|Ride"] = 406.88}},
    ["rbxassetid://8566683782"] = {name = "Giant Blue Scarab", prices = {["default"] = 9.18, ["Fly"] = 24.45, ["Ride"] = 17.26, ["Fly|Ride"] = 42, ["Neon"] = 92.56, ["Neon|Ride"] = 96.68, ["Neon|Fly|Ride"] = 113.67, ["Mega|Ride"] = 380.63, ["Mega|Fly|Ride"] = 420.37}},
    ["rbxassetid://14850232913"] = {name = "Cute-A-Cabra", prices = {["default"] = 2.1, ["Ride"] = 42, ["Fly|Ride"] = 77.7, ["Neon"] = 10.5, ["Neon|Fly"] = 699.57, ["Neon|Ride"] = 45.68, ["Mega"] = 115.5, ["Mega|Ride"] = 184.85, ["Mega|Fly|Ride"] = 242.95}},
    ["rbxassetid://15508248825"] = {name = "Eggnog Dog", prices = {["default"] = 9.19, ["Fly"] = 2124.22, ["Ride"] = 71.18, ["Fly|Ride"] = 397.29, ["Neon"] = 52.5, ["Neon|Ride"] = 126.42, ["Neon|Fly|Ride"] = 6169.54, ["Mega"] = 311.31, ["Mega|Ride"] = 354.8, ["Mega|Fly|Ride"] = 383.33}},
    ["rbxassetid://17822797244"] = {name = "Orange Betta Fish", prices = {["default"] = 2.1, ["Ride"] = 17.71, ["Fly|Ride"] = 126.34, ["Neon"] = 5.76, ["Neon|Ride"] = 39.38, ["Mega"] = 57.38, ["Mega|Ride"] = 103.95, ["Mega|Fly|Ride"] = 197.07}},
    ["rbxassetid://9922274393"] = {name = "Retired Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://103431939950304"] = {name = "Pink Dog", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 22.08, ["Mega|Ride"] = 172.94, ["Mega|Fly|Ride"] = 423.84}},
    ["rbxassetid://15227882502"] = {name = "Christmas Future Egg", prices = {["default"] = 29.56}},
    ["rbxassetid://12597276740"] = {name = "Red Sand Dollar", prices = {["default"] = 46.26, ["Fly"] = 78.75, ["Ride"] = 70.32, ["Fly|Ride"] = 113.66, ["Neon"] = 1050, ["Neon|Ride"] = 125.14, ["Neon|Fly|Ride"] = 1062.25, ["Mega|Ride"] = 1080.52, ["Mega|Fly|Ride"] = 889.88}},
    ["rbxassetid://136447612467002"] = {name = "Glyptodon Ducky", prices = {["default"] = 2.1, ["Fly|Ride"] = 140.59, ["Neon"] = 2.1, ["Neon|Ride"] = 52.5, ["Mega"] = 21, ["Mega|Ride"] = 84.99, ["Mega|Fly|Ride"] = 318.68}},
    ["rbxassetid://101033810950061"] = {name = "Sea Slug", prices = {["default"] = 393.74, ["Ride"] = 393.75, ["Fly|Ride"] = 589.32, ["Neon"] = 4248.93, ["Neon|Ride"] = 1697.47, ["Neon|Fly|Ride"] = 1544.5, ["Mega"] = 16995.7, ["Mega|Fly|Ride"] = 5840.63}},
    ["rbxassetid://14353536658"] = {name = "Birthday Butterfly 2023", prices = {["default"] = 2.1, ["Fly"] = 49.88, ["Ride"] = 25.72, ["Fly|Ride"] = 65.63, ["Neon"] = 24.94, ["Neon|Ride"] = 105.17, ["Neon|Fly|Ride"] = 108.75, ["Mega"] = 131.25, ["Mega|Ride"] = 282.56, ["Mega|Fly|Ride"] = 517.79}},
    ["rbxassetid://9938967851"] = {name = "Tan Chow-Chow", prices = {["default"] = 2.1, ["Fly"] = 91.88, ["Ride"] = 16.43, ["Fly|Ride"] = 59.51, ["Neon"] = 15.75, ["Neon|Ride"] = 27.06, ["Neon|Fly|Ride"] = 87.94, ["Mega"] = 97.13, ["Mega|Ride"] = 137.82, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://14448124117"] = {name = "Chipmunk", prices = {["default"] = 13.12, ["Ride"] = 57.75, ["Fly|Ride"] = 106.32, ["Neon"] = 76.92, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 198.65, ["Mega"] = 791.31, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 459.37}},
    ["rbxassetid://13104108894"] = {name = "Lammergeier", prices = {["default"] = 2.1, ["Fly"] = 34, ["Ride"] = 28.69, ["Fly|Ride"] = 196.88, ["Neon"] = 13.13, ["Mega"] = 98.44, ["Mega|Ride"] = 178.18, ["Mega|Fly|Ride"] = 708.75}},
    ["rbxassetid://14446659851"] = {name = "Raccoon", prices = {["default"] = 9.12, ["Ride"] = 59.07, ["Fly|Ride"] = 78.75, ["Neon"] = 67.2, ["Neon|Fly"] = 28186.31, ["Neon|Ride"] = 113.67, ["Neon|Fly|Ride"] = 546, ["Mega"] = 378.67, ["Mega|Ride"] = 374.85, ["Mega|Fly|Ride"] = 487.6}},
    ["rbxassetid://84477079324217"] = {name = "Peachick", prices = {["default"] = 3.03, ["Fly"] = 105, ["Ride"] = 25.33, ["Fly|Ride"] = 59.07, ["Neon"] = 14.96, ["Neon|Ride"] = 77.53, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 157.5, ["Mega|Fly"] = 490.76, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 333.38}},
    ["rbxassetid://9718162456"] = {name = "Donkey", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 13.78, ["Fly|Ride"] = 34.13, ["Neon"] = 2.1, ["Neon|Fly"] = 41.99, ["Neon|Ride"] = 15.94, ["Neon|Fly|Ride"] = 42, ["Mega"] = 11.8, ["Mega|Fly"] = 62.49, ["Mega|Ride"] = 31.5}},
    ["rbxassetid://93800993117604"] = {name = "Love Bird", prices = {["default"] = 6.45, ["Fly"] = 69.42, ["Ride"] = 38.82, ["Fly|Ride"] = 157.94, ["Neon"] = 57.86, ["Neon|Fly"] = 386.4, ["Neon|Ride"] = 56.44, ["Neon|Fly|Ride"] = 196.87, ["Mega"] = 170.63, ["Mega|Ride"] = 437.07, ["Mega|Fly|Ride"] = 313.68}},
    ["rbxassetid://13665143675"] = {name = "Lion Cub", prices = {["default"] = 302.8, ["Ride"] = 262.5, ["Fly|Ride"] = 401.25, ["Neon"] = 1480.5, ["Neon|Ride"] = 1349.06, ["Neon|Fly|Ride"] = 918.75, ["Mega|Fly|Ride"] = 4084.49}},
    ["rbxassetid://13883284001"] = {name = "Ice Cream Hermit Crab", prices = {["default"] = 97.13, ["Ride"] = 142.34, ["Fly|Ride"] = 7789.35, ["Neon"] = 416.41, ["Neon|Ride"] = 308.9, ["Neon|Fly|Ride"] = 623.55, ["Mega"] = 2118.1, ["Mega|Ride"] = 3360, ["Mega|Fly|Ride"] = 1588.13}},
    ["rbxassetid://8938701212"] = {name = "Woodpecker", prices = {["default"] = 2.1, ["Fly"] = 40.49, ["Ride"] = 15.94, ["Fly|Ride"] = 39.35, ["Neon"] = 13.13, ["Neon|Ride"] = 34.01, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 53.12, ["Mega|Fly"] = 211.39, ["Mega|Ride"] = 92.44, ["Mega|Fly|Ride"] = 142.25}},
    ["rbxassetid://4800190034"] = {name = "Toucan", prices = {["default"] = 2.1, ["Fly"] = 22.32, ["Ride"] = 13.49, ["Fly|Ride"] = 40.69, ["Neon"] = 3.21, ["Neon|Fly"] = 23.39, ["Neon|Ride"] = 23.37, ["Neon|Fly|Ride"] = 46.75, ["Mega"] = 55.16, ["Mega|Fly"] = 155.04, ["Mega|Ride"] = 63.66, ["Mega|Fly|Ride"] = 129.94}},
    ["rbxassetid://15886122789"] = {name = "Deathstalker Scorpion", prices = {["default"] = 2.63, ["Ride"] = 22.32, ["Fly|Ride"] = 98.44, ["Neon"] = 14.01, ["Mega"] = 111.57, ["Mega|Ride"] = 105}},
    ["rbxassetid://12139402705"] = {name = "Sheeeeep", prices = {["default"] = 234.97, ["Ride"] = 196.88, ["Fly|Ride"] = 291.38, ["Neon"] = 1221.57, ["Neon|Ride"] = 913.94, ["Neon|Fly|Ride"] = 1061.82, ["Mega|Fly|Ride"] = 4673.83}},
    ["rbxassetid://7126720389"] = {name = "Hydra", prices = {["default"] = 2.1, ["Fly"] = 18.38, ["Ride"] = 15.74, ["Fly|Ride"] = 32.81, ["Neon"] = 18.52, ["Neon|Fly"] = 155.04, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 46.25, ["Mega"] = 197.5, ["Mega|Ride"] = 254.94, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://17662289865"] = {name = "Punk Pony", prices = {["default"] = 3.73, ["Ride"] = 120.31, ["Fly|Ride"] = 212.43, ["Neon"] = 15.94, ["Neon|Ride"] = 56.7, ["Mega"] = 117.93, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 154.06}},
    ["rbxassetid://84009422958505"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 144.38, ["Ride"] = 91.88, ["Neon"] = 3.93, ["Neon|Ride"] = 65.63, ["Mega"] = 38.07, ["Mega|Ride"] = 65.88, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://9473352533"] = {name = "Space Whale", prices = {["default"] = 14.44, ["Fly"] = 54.95, ["Ride"] = 22.44, ["Fly|Ride"] = 52.5, ["Neon"] = 71.18, ["Neon|Fly"] = 82.87, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 105, ["Mega"] = 544.89, ["Mega|Ride"] = 501.38, ["Mega|Fly|Ride"] = 406.88}},
    ["rbxassetid://71528203783155"] = {name = "Pupcake", prices = {["default"] = 45.89, ["Ride"] = 77.69, ["Fly|Ride"] = 386.4, ["Neon"] = 90.48, ["Neon|Ride"] = 172.82, ["Neon|Fly|Ride"] = 210, ["Mega"] = 379.32, ["Mega|Fly"] = 2230.7, ["Mega|Ride"] = 419.37, ["Mega|Fly|Ride"] = 583.42}},
    ["rbxassetid://4440867010"] = {name = "Drake", prices = {["default"] = 22.58, ["Fly"] = 153.77, ["Ride"] = 41.99, ["Fly|Ride"] = 78.75, ["Neon"] = 136.58, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 1047.37, ["Mega|Ride"] = 563.79, ["Mega|Fly|Ride"] = 564.38}},
    ["rbxassetid://9708962205"] = {name = "Parakeet", prices = {["default"] = 2.1, ["Ride"] = 15.74, ["Fly|Ride"] = 42, ["Neon"] = 2.1, ["Neon|Fly"] = 13.13, ["Neon|Ride"] = 15.94, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 14.39, ["Mega|Ride"] = 33.66, ["Mega|Fly|Ride"] = 125.36}},
    ["rbxassetid://4883302468"] = {name = "Shrew", prices = {["default"] = 157.5, ["Fly"] = 236.25, ["Ride"] = 178.29, ["Fly|Ride"] = 223.13, ["Neon"] = 733, ["Neon|Ride"] = 721.88, ["Neon|Fly|Ride"] = 643.13, ["Mega|Fly|Ride"] = 3148.69}},
    ["rbxassetid://11507151679"] = {name = "Irish Elk", prices = {["default"] = 11.1, ["Fly"] = 65.63, ["Ride"] = 35.44, ["Fly|Ride"] = 105.17, ["Neon"] = 70.11, ["Neon|Ride"] = 99.86, ["Neon|Fly|Ride"] = 308.9, ["Mega"] = 350.55, ["Mega|Ride"] = 350.55, ["Mega|Fly|Ride"] = 508.06}},
    ["rbxassetid://17163957321"] = {name = "Blue Jay", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Fly|Ride"] = 57.38, ["Neon"] = 6.57, ["Neon|Ride"] = 71.18, ["Neon|Fly|Ride"] = 71.18, ["Mega"] = 61.69, ["Mega|Fly"] = 111.57, ["Mega|Ride"] = 135.99, ["Mega|Fly|Ride"] = 149.3}},
    ["rbxassetid://8705079225"] = {name = "Abyssinian Cat", prices = {["default"] = 2.1, ["Fly"] = 28.69, ["Ride"] = 17.36, ["Fly|Ride"] = 41.97, ["Neon"] = 2.24, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 63.74, ["Mega"] = 15.69, ["Mega|Fly"] = 117.92, ["Mega|Ride"] = 28.41, ["Mega|Fly|Ride"] = 104.13}},
    ["rbxassetid://17059483392"] = {name = "Velociraptor", prices = {["default"] = 2.1, ["Ride"] = 19.14, ["Fly|Ride"] = 99.87, ["Neon"] = 10.5, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 113.96, ["Mega"] = 131.25, ["Mega|Ride"] = 169.98, ["Mega|Fly|Ride"] = 354.38}},
    ["rbxassetid://16548686870"] = {name = "Hamster", prices = {["default"] = 6.57, ["Fly"] = 21, ["Ride"] = 23.97, ["Fly|Ride"] = 49.94, ["Neon"] = 27.57, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 261.44, ["Mega|Ride"] = 294.97, ["Mega|Fly|Ride"] = 300.57}},
    ["rbxassetid://13883285383"] = {name = "Castle Hermit Crab", prices = {["default"] = 6.67, ["Neon"] = 34.44, ["Neon|Ride"] = 137.94, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 262.5, ["Mega|Ride"] = 333.06, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://82240382561696"] = {name = "Cocoadile", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 57.38, ["Neon|Fly|Ride"] = 424.91, ["Mega"] = 19.69, ["Mega|Ride"] = 62.49}},
    ["rbxassetid://74702714943302"] = {name = "Grave Owl", prices = {["default"] = 6.57, ["Ride"] = 23.18, ["Fly|Ride"] = 95.62, ["Neon"] = 18.38, ["Neon|Ride"] = 32.95, ["Neon|Fly|Ride"] = 106.21, ["Mega"] = 78.75, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 265.57}},
    ["rbxassetid://97556530589327"] = {name = "Bison", prices = {["default"] = 2.1, ["Ride"] = 210, ["Neon"] = 5.25, ["Neon|Ride"] = 53.82, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 21, ["Mega|Ride"] = 39.34, ["Mega|Fly|Ride"] = 154.61}},
    ["rbxassetid://11694855214"] = {name = "Shetland Pony Dark Brown", prices = {["default"] = 2.1, ["Fly"] = 40.05, ["Ride"] = 15.94, ["Fly|Ride"] = 2832.99, ["Neon"] = 6.39, ["Neon|Ride"] = 18.32, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 33.83, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 117.91}},
    ["rbxassetid://14398823196"] = {name = "Alpaca", prices = {["default"] = 1279.69, ["Ride"] = 1218.25, ["Fly|Ride"] = 1405.42, ["Neon|Ride"] = 5735, ["Neon|Fly|Ride"] = 4396.88, ["Mega|Fly|Ride"] = 14682.94}},
    ["rbxassetid://5721843716"] = {name = "Pterodactyl", prices = {["default"] = 2.1, ["Fly"] = 19.67, ["Ride"] = 15.94, ["Fly|Ride"] = 44.63, ["Neon"] = 17.07, ["Neon|Fly"] = 35.44, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 84.98, ["Mega"] = 185.11, ["Mega|Ride"] = 142.35, ["Mega|Fly|Ride"] = 229.69}},
    ["rbxassetid://82057257613990"] = {name = "Unicorn Ducky", prices = {["default"] = 2.1, ["Ride"] = 57.74, ["Neon"] = 7.28, ["Neon|Ride"] = 36.75, ["Neon|Fly|Ride"] = 99.87, ["Mega"] = 69.43, ["Mega|Fly"] = 212.46, ["Mega|Ride"] = 153.23, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://4708551366"] = {name = "Frog", prices = {["default"] = 3.93, ["Fly"] = 28.69, ["Ride"] = 17.33, ["Fly|Ride"] = 44.63, ["Neon"] = 38.49, ["Neon|Ride"] = 40.69, ["Neon|Fly|Ride"] = 84, ["Mega"] = 381.36, ["Mega|Ride"] = 215.15, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://4800189682"] = {name = "Starfish", prices = {["default"] = 2.1, ["Fly"] = 19.14, ["Ride"] = 15.72, ["Fly|Ride"] = 31.5, ["Neon"] = 6.57, ["Neon|Fly"] = 23.63, ["Neon|Ride"] = 20.55, ["Neon|Fly|Ride"] = 53.81, ["Mega"] = 40.69, ["Mega|Ride"] = 68.25, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://16736753854"] = {name = "Candy Cane Snail", prices = {["default"] = 47.18, ["Fly"] = 142.34, ["Ride"] = 112.88, ["Fly|Ride"] = 370.2, ["Neon"] = 291.38, ["Neon|Ride"] = 341.25, ["Mega"] = 769.13, ["Mega|Ride"] = 800.63, ["Mega|Fly|Ride"] = 969.94}},
    ["rbxassetid://10393730410"] = {name = "Orca", prices = {["default"] = 2.1, ["Ride"] = 17.01, ["Fly|Ride"] = 65.63, ["Neon"] = 4.26, ["Neon|Ride"] = 28.7, ["Mega"] = 45.94, ["Mega|Ride"] = 94.5, ["Mega|Fly|Ride"] = 286.13}},
    ["rbxassetid://111642509798043"] = {name = "Toxic Kaijunior", prices = {["default"] = 2.1, ["Fly"] = 73.5, ["Ride"] = 21.26, ["Fly|Ride"] = 83.88, ["Neon"] = 9.16, ["Neon|Ride"] = 69.57, ["Neon|Fly|Ride"] = 123.8, ["Mega"] = 127.49, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 137.82}},
    ["rbxassetid://14146181621"] = {name = "Tawny Frogmouth", prices = {["default"] = 2.1, ["Fly"] = 31.87, ["Ride"] = 131.25, ["Fly|Ride"] = 65.63, ["Neon"] = 8.43, ["Neon|Fly"] = 62.49, ["Neon|Ride"] = 283.63, ["Mega"] = 75.43, ["Mega|Ride"] = 131.25}},
    ["rbxassetid://9474010501"] = {name = "Ribbon Seal", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 18.52, ["Fly|Ride"] = 52.5, ["Neon"] = 2.63, ["Neon|Ride"] = 23.16, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 30.19, ["Mega|Fly"] = 422.63, ["Mega|Ride"] = 40.95, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://6776872152"] = {name = "Red Squirrel", prices = {["default"] = 14.13, ["Fly"] = 21.26, ["Ride"] = 19.69, ["Fly|Ride"] = 36.66, ["Neon|Ride"] = 82.16, ["Neon|Fly|Ride"] = 93.5, ["Mega"] = 377.11, ["Mega|Ride"] = 339.93, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://84140820920420"] = {name = "Siamese Cat", prices = {["default"] = 822.94, ["Ride"] = 980.44, ["Fly|Ride"] = 984.38, ["Neon"] = 1904.44, ["Neon|Ride"] = 2293.33, ["Neon|Fly|Ride"] = 2068.5, ["Mega"] = 7081.9, ["Mega|Ride"] = 6303.29, ["Mega|Fly|Ride"] = 4790.62}},
    ["rbxassetid://3181727773"] = {name = "Bunny", prices = {["default"] = 2.1, ["Fly"] = 16.21, ["Ride"] = 15.75, ["Fly|Ride"] = 49.9, ["Neon"] = 3.94, ["Neon|Fly"] = 28.7, ["Neon|Ride"] = 17.93, ["Neon|Fly|Ride"] = 38.07, ["Mega"] = 29.54, ["Mega|Ride"] = 49.88, ["Mega|Fly|Ride"] = 123.32}},
    ["rbxassetid://17120012859"] = {name = "Praying Mantis", prices = {["default"] = 3.94, ["Ride"] = 26.62, ["Fly|Ride"] = 116.82, ["Neon"] = 40.38, ["Neon|Ride"] = 125.98, ["Neon|Fly|Ride"] = 90.57, ["Mega"] = 157.5, ["Mega|Ride"] = 203.75, ["Mega|Fly|Ride"] = 239.96}},
    ["rbxassetid://4440866528"] = {name = "Turkey", prices = {["default"] = 45.93, ["Fly"] = 104.06, ["Ride"] = 64.26, ["Fly|Ride"] = 135.23, ["Neon"] = 495.02, ["Neon|Ride"] = 312.33, ["Neon|Fly|Ride"] = 360.11, ["Mega"] = 2931.49, ["Mega|Fly|Ride"] = 1363.69}},
    ["rbxassetid://9287841987"] = {name = "Black Springer Spaniel", prices = {["default"] = 57.75, ["Ride"] = 308.86, ["Fly|Ride"] = 91.88, ["Neon"] = 141.39, ["Neon|Ride"] = 135.32, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 638.51, ["Mega|Ride"] = 653.62, ["Mega|Fly|Ride"] = 730.68}},
    ["rbxassetid://87613898139280"] = {name = "Ranger Beaver", prices = {["default"] = 12.01, ["Ride"] = 28.69, ["Fly|Ride"] = 170.63, ["Neon"] = 38.19, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 381.36, ["Mega|Ride"] = 341.25, ["Mega|Fly|Ride"] = 450.4}},
    ["rbxassetid://88389663444803"] = {name = "Mirai Moth", prices = {["default"] = 27.57, ["Fly"] = 71.18, ["Ride"] = 39.38, ["Neon"] = 70.11, ["Neon|Ride"] = 355.17, ["Neon|Fly|Ride"] = 212.46, ["Mega"] = 279.24, ["Mega|Ride"] = 308.9, ["Mega|Fly|Ride"] = 520.59}},
    ["rbxassetid://128469688002747"] = {name = "Moonlight Moth", prices = {["default"] = 49.94, ["Fly"] = 262.5, ["Fly|Ride"] = 46.28, ["Neon"] = 262.5, ["Neon|Ride"] = 283.63, ["Neon|Fly|Ride"] = 716.63, ["Mega"] = 644.79, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 666.03}},
    ["rbxassetid://13936753561"] = {name = "Dylan", prices = {["default"] = 7.46}},
    ["rbxassetid://10606175827"] = {name = "Koi Carp", prices = {["default"] = 4.52, ["Ride"] = 28.69, ["Neon"] = 24.94, ["Neon|Ride"] = 37.02, ["Neon|Fly|Ride"] = 142.35, ["Mega"] = 196.88, ["Mega|Ride"] = 163.61, ["Mega|Fly|Ride"] = 255.94}},
    ["rbxassetid://84529929751558"] = {name = "Old King Coal", prices = {["default"] = 2.1, ["Neon"] = 26.25, ["Mega"] = 705.23}},
    ["rbxassetid://11706110842"] = {name = "Snowball Pet", prices = {["default"] = 39.3, ["Fly"] = 106.21, ["Ride"] = 53.21, ["Fly|Ride"] = 122.17, ["Neon"] = 229.69, ["Neon|Ride"] = 192.94, ["Neon|Fly|Ride"] = 282.56, ["Mega|Ride"] = 582.75, ["Mega|Fly|Ride"] = 594.3}},
    ["rbxassetid://6404812664"] = {name = "Ladybug", prices = {["default"] = 2.1, ["Fly"] = 15.73, ["Ride"] = 15.74, ["Fly|Ride"] = 40.38, ["Neon"] = 14.21, ["Neon|Fly"] = 28.7, ["Neon|Ride"] = 18.52, ["Neon|Fly|Ride"] = 53.82, ["Mega"] = 283.63, ["Mega|Ride"] = 223.13, ["Mega|Fly|Ride"] = 177.19}},
    ["rbxassetid://95046891836017"] = {name = "Clover Cow", prices = {["default"] = 3.82, ["Fly"] = 212.43, ["Ride"] = 26.62, ["Fly|Ride"] = 155.04, ["Neon"] = 11.82, ["Neon|Fly"] = 2313.72, ["Neon|Ride"] = 38.07, ["Neon|Fly|Ride"] = 194.37, ["Mega"] = 77.44, ["Mega|Ride"] = 123.38, ["Mega|Fly|Ride"] = 212.46}},
    ["rbxassetid://123759251940984"] = {name = "Oakee Knight", prices = {["default"] = 2.1, ["Neon"] = 3.93, ["Mega"] = 28.48, ["Mega|Ride"] = 142.35}},
    ["rbxassetid://9287842106"] = {name = "Brown Springer Spaniel", prices = {["default"] = 35.44, ["Ride"] = 52.5, ["Fly|Ride"] = 102.74, ["Neon"] = 113.45, ["Neon|Ride"] = 130.55, ["Neon|Fly|Ride"] = 418.04, ["Mega"] = 459.38, ["Mega|Ride"] = 567.25, ["Mega|Fly|Ride"] = 576.19}},
    ["rbxassetid://83890934284839"] = {name = "Zeopod", prices = {["default"] = 2.1, ["Fly"] = 131.25, ["Ride"] = 27.57, ["Fly|Ride"] = 71.18, ["Neon"] = 6.3, ["Neon|Fly"] = 145.69, ["Neon|Fly|Ride"] = 223.13, ["Mega"] = 78.75, ["Mega|Ride"] = 170.63}},
    ["rbxassetid://107096792267421"] = {name = "General Sheepdog", prices = {["default"] = 8.51, ["Ride"] = 41.43, ["Neon"] = 39.38, ["Neon|Ride"] = 142.35, ["Neon|Fly|Ride"] = 297.44, ["Mega"] = 286.26, ["Mega|Ride"] = 246.75, ["Mega|Fly|Ride"] = 297.44}},
    ["rbxassetid://5721844511"] = {name = "Woolly Mammoth", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 17.07, ["Fly|Ride"] = 44.63, ["Neon"] = 19.69, ["Neon|Ride"] = 31.5, ["Neon|Fly|Ride"] = 71.18, ["Mega|Ride"] = 236.25, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://8143039445"] = {name = "Summer Walrus", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 15.94, ["Fly|Ride"] = 52.5, ["Neon"] = 28.88, ["Neon|Ride"] = 71.18, ["Neon|Fly|Ride"] = 261.47, ["Mega"] = 236.25, ["Mega|Ride"] = 297.44, ["Mega|Fly|Ride"] = 419.35}},
    ["rbxassetid://136696735147963"] = {name = "Chilling Spider", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 14.44, ["Neon|Ride"] = 97.63, ["Mega"] = 180.69, ["Mega|Ride"] = 249.38, ["Mega|Fly|Ride"] = 308.9}},
    ["rbxassetid://133768672320906"] = {name = "Catte", prices = {["default"] = 27.57, ["Ride"] = 105, ["Neon"] = 155.04, ["Neon|Ride"] = 178.5, ["Mega"] = 743.57, ["Mega|Ride"] = 656.25, ["Mega|Fly|Ride"] = 794.07}},
    ["rbxassetid://12139319231"] = {name = "Feesh", prices = {["default"] = 14.43, ["Ride"] = 42.5, ["Neon"] = 96.68, ["Neon|Ride"] = 142.74, ["Mega"] = 992.14, ["Mega|Ride"] = 748, ["Mega|Fly|Ride"] = 331.26}},
    ["rbxassetid://13685039170"] = {name = "Lobster", prices = {["default"] = 8.57, ["Ride"] = 65.63, ["Neon"] = 50.9, ["Mega"] = 334.69, ["Mega|Ride"] = 422.73, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://87668315398037"] = {name = "Mecha R4BBIT", prices = {["default"] = 19.08, ["Ride"] = 66.93, ["Fly|Ride"] = 247.58, ["Neon"] = 145.78, ["Neon|Ride"] = 787.5, ["Neon|Fly|Ride"] = 303.12, ["Mega"] = 424.91, ["Mega|Ride"] = 530.07, ["Mega|Fly|Ride"] = 576.85}},
    ["rbxassetid://120262676323297"] = {name = "Kelp Hunter", prices = {["default"] = 2.1, ["Ride"] = 127.42, ["Neon"] = 19.69, ["Mega"] = 617.78, ["Mega|Ride"] = 538.57, ["Mega|Fly|Ride"] = 567.25}},
    ["rbxassetid://12403864254"] = {name = "Gorilla", prices = {["default"] = 2.1, ["Fly"] = 23.63, ["Ride"] = 17.82, ["Fly|Ride"] = 39.38, ["Neon"] = 3.94, ["Neon|Fly"] = 37.17, ["Neon|Ride"] = 35.87, ["Neon|Fly|Ride"] = 137.82, ["Mega"] = 40.69, ["Mega|Ride"] = 61.95, ["Mega|Fly|Ride"] = 115.5}},
    ["rbxassetid://124908510040897"] = {name = "Mistletroll", prices = {["default"] = 3.29, ["Ride"] = 44.63, ["Neon"] = 17.37, ["Neon|Fly"] = 462.76, ["Neon|Ride"] = 49.79, ["Neon|Fly|Ride"] = 199.5, ["Mega"] = 127.47, ["Mega|Ride"] = 173.7, ["Mega|Fly|Ride"] = 241.14}},
    ["rbxassetid://11189235896"] = {name = "Persian Cat", prices = {["default"] = 2.1, ["Fly"] = 27.57, ["Ride"] = 15.91, ["Fly|Ride"] = 56.44, ["Neon"] = 6.39, ["Neon|Ride"] = 23.16, ["Neon|Fly|Ride"] = 71.12, ["Mega"] = 34.13, ["Mega|Fly"] = 127.49, ["Mega|Ride"] = 49.94, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://14457148635"] = {name = "Magma Snail", prices = {["default"] = 2.1, ["Ride"] = 21, ["Fly|Ride"] = 118.13, ["Neon"] = 14.44, ["Neon|Ride"] = 113.67, ["Neon|Fly|Ride"] = 142.35, ["Mega"] = 113.67, ["Mega|Ride"] = 231, ["Mega|Fly|Ride"] = 299.91}},
    ["rbxassetid://11694853423"] = {name = "Shetland Pony White", prices = {["default"] = 3.73, ["Ride"] = 19.5, ["Fly|Ride"] = 531.13, ["Neon"] = 567.25, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 211.39, ["Mega"] = 462.58, ["Mega|Ride"] = 424.91, ["Mega|Fly|Ride"] = 927.94}},
    ["rbxassetid://4621220568"] = {name = "Rat", prices = {["default"] = 2.1, ["Ride"] = 28.69, ["Fly|Ride"] = 62.47, ["Neon"] = 24.45, ["Neon|Ride"] = 37.19, ["Neon|Fly|Ride"] = 78.59, ["Mega|Ride"] = 354.38, ["Mega|Fly|Ride"] = 341.49}},
    ["rbxassetid://8938702150"] = {name = "Pine Marten", prices = {["default"] = 2.63, ["Fly"] = 33.71, ["Ride"] = 17.28, ["Fly|Ride"] = 32.92, ["Neon"] = 22, ["Neon|Ride"] = 33.97, ["Neon|Fly|Ride"] = 106.23, ["Mega"] = 166.69, ["Mega|Ride"] = 207.16, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://120359009390464"] = {name = "Turtle Doves", prices = {["default"] = 3.94, ["Ride"] = 40.49, ["Fly|Ride"] = 84, ["Neon"] = 17.07, ["Neon|Fly"] = 437.07, ["Neon|Ride"] = 74.8, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 62.99, ["Mega|Fly"] = 354.8, ["Mega|Ride"] = 102.92, ["Mega|Fly|Ride"] = 208.95}},
    ["rbxassetid://71032455578324"] = {name = "Chihuahua", prices = {["default"] = 4.26, ["Ride"] = 98.44, ["Fly|Ride"] = 169.98, ["Neon"] = 51.19, ["Neon|Ride"] = 92.44, ["Neon|Fly|Ride"] = 229.69, ["Mega"] = 262.5, ["Mega|Ride"] = 354.38, ["Mega|Fly|Ride"] = 431.82}},
    ["rbxassetid://11505487641"] = {name = "Ram", prices = {["default"] = 57.75, ["Ride"] = 76.13, ["Fly|Ride"] = 131.25, ["Neon"] = 231, ["Neon|Ride"] = 245.16, ["Neon|Fly|Ride"] = 315, ["Mega"] = 1133.42, ["Mega|Ride"] = 958.13, ["Mega|Fly|Ride"] = 892.49}},
    ["rbxassetid://117821626163847"] = {name = "Chanekeh", prices = {["default"] = 2.1, ["Ride"] = 21.26, ["Neon"] = 2.1, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 19.69, ["Mega"] = 17.07, ["Mega|Fly"] = 84.99, ["Mega|Ride"] = 45.68, ["Mega|Fly|Ride"] = 99.75}},
    ["rbxassetid://14266737982"] = {name = "Cassowary", prices = {["default"] = 10.49, ["Ride"] = 131.25, ["Neon"] = 70.46, ["Neon|Fly|Ride"] = 105, ["Mega"] = 520.42, ["Mega|Fly|Ride"] = 849.8}},
    ["rbxassetid://13693650831"] = {name = "Leopard Shark", prices = {["default"] = 44.63, ["Ride"] = 47.25, ["Fly|Ride"] = 1039.95, ["Neon"] = 190.32, ["Neon|Ride"] = 1062.25, ["Neon|Fly|Ride"] = 743.57, ["Mega|Ride"] = 950.71, ["Mega|Fly|Ride"] = 1108.79}},
    ["rbxassetid://100909868233186"] = {name = "Kappakid", prices = {["default"] = 5.59, ["Fly"] = 190.32, ["Ride"] = 23.14, ["Fly|Ride"] = 71.18, ["Neon"] = 36.75, ["Neon|Ride"] = 185.04, ["Neon|Fly|Ride"] = 140.78, ["Mega"] = 156.18, ["Mega|Ride"] = 170.63, ["Mega|Fly|Ride"] = 308.44}},
    ["rbxassetid://127061844219486"] = {name = "Patchy Bear", prices = {["default"] = 2.1, ["Fly"] = 157.5, ["Ride"] = 18.38, ["Fly|Ride"] = 123.23, ["Neon"] = 2.1, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 18.52, ["Mega|Ride"] = 42.5, ["Mega|Fly|Ride"] = 123.23}},
    ["rbxassetid://6998402749"] = {name = "Merhorse", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 9.19, ["Fly|Ride"] = 32.82, ["Neon"] = 10.71, ["Neon|Fly"] = 46.29, ["Neon|Ride"] = 31.24, ["Neon|Fly|Ride"] = 84, ["Mega"] = 318.68, ["Mega|Fly"] = 212.46, ["Mega|Ride"] = 113.67, ["Mega|Fly|Ride"] = 227.33}},
    ["rbxassetid://3181727196"] = {name = "Beaver", prices = {["default"] = 2.1, ["Fly"] = 14.57, ["Ride"] = 17, ["Fly|Ride"] = 43.19, ["Neon"] = 2.1, ["Neon|Fly"] = 15.94, ["Neon|Ride"] = 24.45, ["Neon|Fly|Ride"] = 77.97, ["Mega"] = 21, ["Mega|Ride"] = 69.57, ["Mega|Fly|Ride"] = 127.49}},
    ["rbxassetid://10377935981"] = {name = "Badger", prices = {["default"] = 2.1, ["Fly"] = 64.32, ["Ride"] = 14.18, ["Fly|Ride"] = 93.19, ["Neon"] = 3.29, ["Neon|Fly"] = 42.02, ["Neon|Ride"] = 27.62, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 22.31, ["Mega|Fly"] = 168, ["Mega|Ride"] = 53.34, ["Mega|Fly|Ride"] = 118.13}},
    ["rbxassetid://118143096743818"] = {name = "Granny Wolf", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 39.38, ["Mega"] = 17.07, ["Mega|Fly|Ride"] = 301.88}},
    ["rbxassetid://18819382634"] = {name = "Singularity Beetle", prices = {["default"] = 3.89, ["Ride"] = 105, ["Fly|Ride"] = 361.17, ["Neon"] = 31.24, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 179.53, ["Mega"] = 174.57, ["Mega|Ride"] = 113.67, ["Mega|Fly|Ride"] = 912.85}},
    ["rbxassetid://13664716167"] = {name = "Ostrich", prices = {["default"] = 15.75, ["Ride"] = 19.69, ["Fly|Ride"] = 212.43, ["Neon"] = 46.29, ["Neon|Ride"] = 71.18, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 347.07, ["Mega|Ride"] = 261.19, ["Mega|Fly|Ride"] = 482.27}},
    ["rbxassetid://3710822879"] = {name = "Penguin", prices = {["default"] = 6.57, ["Fly"] = 17.07, ["Ride"] = 19.65, ["Fly|Ride"] = 54.18, ["Neon"] = 44.63, ["Neon|Ride"] = 35.43, ["Neon|Fly|Ride"] = 108.47, ["Mega|Ride"] = 283.63, ["Mega|Fly|Ride"] = 350.44}},
    ["rbxassetid://12778628745"] = {name = "Chef Gorilla", prices = {["default"] = 91.88, ["Ride"] = 142.34, ["Fly|Ride"] = 196.87, ["Neon"] = 424.91, ["Neon|Ride"] = 525.81, ["Mega"] = 1316.13, ["Mega|Ride"] = 1501.28, ["Mega|Fly|Ride"] = 1748.44}},
    ["rbxassetid://138841259551372"] = {name = "Vermilion Butterfly", prices = {["default"] = 6.39, ["Fly"] = 77.52, ["Ride"] = 31.25, ["Fly|Ride"] = 151.55, ["Neon"] = 49.83, ["Neon|Fly"] = 127.49, ["Mega"] = 539.17, ["Mega|Fly"] = 652.23, ["Mega|Ride"] = 210.56}},
    ["rbxassetid://3181727125"] = {name = "Snow Puma", prices = {["default"] = 2.1, ["Fly"] = 18.8, ["Ride"] = 19.69, ["Fly|Ride"] = 45.94, ["Neon"] = 2.63, ["Neon|Fly"] = 17.37, ["Neon|Ride"] = 17.35, ["Neon|Fly|Ride"] = 59.49, ["Mega"] = 19.14, ["Mega|Ride"] = 78.75}},
    ["rbxassetid://3181728160"] = {name = "Shiba Inu", prices = {["default"] = 2.1, ["Fly"] = 14.69, ["Ride"] = 15.74, ["Fly|Ride"] = 32.65, ["Neon"] = 3.94, ["Neon|Fly"] = 23.37, ["Neon|Ride"] = 15.94, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 27.57, ["Mega|Fly"] = 142.35, ["Mega|Ride"] = 31.5, ["Mega|Fly|Ride"] = 89.25}},
    ["rbxassetid://3261465893"] = {name = "Blue Dog", prices = {["default"] = 360.93, ["Fly"] = 496.01, ["Ride"] = 354.03, ["Fly|Ride"] = 441, ["Neon|Fly|Ride"] = 1443.75, ["Mega|Fly|Ride"] = 6940.63}},
    ["rbxassetid://15504846154"] = {name = "Eggnog Hare", prices = {["default"] = 7.46, ["Ride"] = 82.86, ["Fly|Ride"] = 308.9, ["Neon"] = 59.07, ["Neon|Ride"] = 293.86, ["Mega"] = 449.07, ["Mega|Ride"] = 308.9, ["Mega|Fly|Ride"] = 637.35}},
    ["rbxassetid://4708551244"] = {name = "Dingo", prices = {["default"] = 2.1, ["Fly"] = 15.94, ["Ride"] = 15.75, ["Fly|Ride"] = 52.5, ["Neon"] = 3.92, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 35.44, ["Mega"] = 23.23, ["Mega|Ride"] = 46.75, ["Mega|Fly|Ride"] = 103.69}},
    ["rbxassetid://140434791311540"] = {name = "French Bulldog", prices = {["default"] = 65.68, ["Ride"] = 105, ["Fly|Ride"] = 206.1, ["Neon"] = 196.86, ["Neon|Ride"] = 261.47, ["Neon|Fly|Ride"] = 849.8, ["Mega"] = 835.98, ["Mega|Ride"] = 913.54, ["Mega|Fly|Ride"] = 867.83}},
    ["rbxassetid://5067924710"] = {name = "Monkey", prices = {["default"] = 2.1, ["Fly"] = 21.25, ["Ride"] = 19.11, ["Fly|Ride"] = 44.63, ["Neon"] = 9.12, ["Neon|Fly"] = 41.43, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 70.88, ["Mega"] = 78.75, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 249.63}},
    ["rbxassetid://73677246948616"] = {name = "Black Tiger", prices = {["default"] = 2.1, ["Fly"] = 42.5, ["Fly|Ride"] = 155.04, ["Neon"] = 2.1, ["Neon|Ride"] = 26.62, ["Neon|Fly|Ride"] = 270.88, ["Mega"] = 12.49, ["Mega|Ride"] = 84.99, ["Mega|Fly|Ride"] = 199.5}},
    ["rbxassetid://17662893972"] = {name = "Pretty Pony", prices = {["default"] = 43.71, ["Fly"] = 199.69, ["Ride"] = 65.56, ["Fly|Ride"] = 109.92, ["Neon"] = 131.25, ["Neon|Fly"] = 269.82, ["Neon|Ride"] = 183.75, ["Neon|Fly|Ride"] = 261.35, ["Mega"] = 771.33, ["Mega|Ride"] = 616.88, ["Mega|Fly|Ride"] = 702.19}},
    ["rbxassetid://16722908853"] = {name = "Dotted Eggy", prices = {["default"] = 2.1, ["Ride"] = 28.69, ["Neon"] = 4.7, ["Neon|Ride"] = 21, ["Mega"] = 49.94, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://3409443896"] = {name = "Wild Boar", prices = {["default"] = 30.93, ["Ride"] = 46.28, ["Fly|Ride"] = 198.19, ["Neon"] = 390.32, ["Neon|Ride"] = 308.9, ["Mega|Ride"] = 769.07, ["Mega|Fly|Ride"] = 1028.26}},
    ["rbxassetid://12432807176"] = {name = "Possum", prices = {["default"] = 2.1, ["Ride"] = 51.19, ["Neon"] = 36.75, ["Neon|Ride"] = 421.32, ["Mega"] = 164.07, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 522.92}},
    ["rbxassetid://94550121082603"] = {name = "Lionfish", prices = {["default"] = 2.1, ["Fly"] = 71.18, ["Ride"] = 32.82, ["Fly|Ride"] = 283.63, ["Neon"] = 12.75, ["Neon|Ride"] = 28.7, ["Neon|Fly|Ride"] = 406.88, ["Mega"] = 57.38, ["Mega|Ride"] = 569.63, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://15096097714"] = {name = "Evil Rock", prices = {["default"] = 14.63, ["Ride"] = 70.11, ["Fly|Ride"] = 283.59, ["Neon"] = 136.6, ["Neon|Ride"] = 196.88, ["Mega"] = 787.5, ["Mega|Ride"] = 2605.32, ["Mega|Fly|Ride"] = 1119.6}},
    ["rbxassetid://117664495619345"] = {name = "Fire Foal", prices = {["default"] = 2.1, ["Fly"] = 25.15, ["Ride"] = 18.15, ["Fly|Ride"] = 240.64, ["Neon"] = 3.82, ["Neon|Fly"] = 91.35, ["Neon|Ride"] = 23.16, ["Neon|Fly|Ride"] = 98.44, ["Mega"] = 31.48, ["Mega|Fly"] = 39.38, ["Mega|Ride"] = 62.47, ["Mega|Fly|Ride"] = 170.63}},
    ["rbxassetid://8938701683"] = {name = "Red Cardinal", prices = {["default"] = 2.1, ["Fly"] = 57.37, ["Ride"] = 13.79, ["Fly|Ride"] = 39.38, ["Neon"] = 72.45, ["Neon|Ride"] = 42.2, ["Neon|Fly|Ride"] = 71.18, ["Mega"] = 142.35, ["Mega|Fly|Ride"] = 141.75}},
    ["rbxassetid://12489700965"] = {name = "Tarsier", prices = {["default"] = 7.88, ["Ride"] = 25.99, ["Neon"] = 48.57, ["Neon|Ride"] = 67.11, ["Neon|Fly|Ride"] = 217.88, ["Mega"] = 321.83, ["Mega|Ride"] = 239.96, ["Mega|Fly|Ride"] = 312.38}},
    ["rbxassetid://11765322595"] = {name = "Gingerbread Reindeer", prices = {["default"] = 14.44, ["Ride"] = 60.38, ["Fly|Ride"] = 108.94, ["Neon"] = 85.32, ["Neon|Ride"] = 113.67, ["Neon|Fly|Ride"] = 249.38, ["Mega"] = 393.75, ["Mega|Ride"] = 443.36, ["Mega|Fly|Ride"] = 455.44}},
    ["rbxassetid://16382424275"] = {name = "Nautilus", prices = {["default"] = 26.34, ["Fly"] = 77.52, ["Ride"] = 32.82, ["Fly|Ride"] = 52.5, ["Neon"] = 48.88, ["Neon|Ride"] = 59.48, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 210, ["Mega|Ride"] = 280.44, ["Mega|Fly|Ride"] = 362.25}},
    ["rbxassetid://93997399823425"] = {name = "Chocolate Dutch Guinea Pig", prices = {["default"] = 59.35, ["Fly"] = 140.21, ["Ride"] = 105, ["Fly|Ride"] = 276.2, ["Neon"] = 261.19, ["Neon|Fly"] = 410.69, ["Neon|Ride"] = 287.42, ["Neon|Fly|Ride"] = 341.25, ["Mega"] = 1388.25, ["Mega|Ride"] = 1088.07, ["Mega|Fly|Ride"] = 1118.93}},
    ["rbxassetid://75866760046580"] = {name = "Skelebat", prices = {["default"] = 2.63, ["Ride"] = 23.63, ["Fly|Ride"] = 145.69, ["Neon"] = 9.19, ["Neon|Ride"] = 57.38, ["Neon|Fly|Ride"] = 318.68, ["Mega"] = 77.32, ["Mega|Ride"] = 116.6, ["Mega|Fly|Ride"] = 198.19}},
    ["rbxassetid://111661922676557"] = {name = "Momma Moose", prices = {["default"] = 2.63, ["Ride"] = 28.88, ["Fly|Ride"] = 84.98, ["Neon"] = 18.38, ["Neon|Ride"] = 70.7, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 129.12, ["Mega|Fly"] = 283.63, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 257.25}},
    ["rbxassetid://17059860310"] = {name = "Elasmosaurus", prices = {["default"] = 5.25, ["Ride"] = 44.01, ["Fly|Ride"] = 157.5, ["Neon"] = 47.22, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 637.35, ["Mega|Ride"] = 334.26, ["Mega|Fly|Ride"] = 380.63}},
    ["rbxassetid://10306934599"] = {name = "Camel", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 12.68, ["Fly|Ride"] = 34.73, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 15.94, ["Neon|Fly|Ride"] = 36.75, ["Mega"] = 10.5, ["Mega|Fly"] = 77.53, ["Mega|Ride"] = 21, ["Mega|Fly|Ride"] = 76.37}},
    ["rbxassetid://13104107016"] = {name = "Puffer Fish", prices = {["default"] = 53.76, ["Fly"] = 113.66, ["Ride"] = 106.22, ["Fly|Ride"] = 210, ["Neon"] = 169.95, ["Neon|Fly"] = 2408.1, ["Neon|Ride"] = 294, ["Neon|Fly|Ride"] = 520, ["Mega"] = 925.5, ["Mega|Ride"] = 761.25, ["Mega|Fly|Ride"] = 775.98}},
    ["rbxassetid://17183022910"] = {name = "Mole", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 23.39, ["Fly|Ride"] = 72.19, ["Neon"] = 3.94, ["Neon|Fly"] = 63.75, ["Neon|Ride"] = 184.85, ["Mega"] = 42, ["Mega|Fly"] = 113.67, ["Mega|Ride"] = 142.35, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://5721844051"] = {name = "Stegosaurus", prices = {["default"] = 2.1, ["Fly"] = 28.49, ["Ride"] = 13.12, ["Fly|Ride"] = 84.96, ["Neon"] = 24.94, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 123.38, ["Mega"] = 99.87, ["Mega|Ride"] = 142.35, ["Mega|Fly|Ride"] = 148.73}},
    ["rbxassetid://114921997566126"] = {name = "S'mores Raccoon", prices = {["default"] = 65.63, ["Ride"] = 126.45, ["Fly|Ride"] = 131.25, ["Neon"] = 196.88, ["Neon|Ride"] = 303.51, ["Neon|Fly|Ride"] = 320.24, ["Mega"] = 830.82, ["Mega|Ride"] = 935.23, ["Mega|Fly|Ride"] = 825.56}},
    ["rbxassetid://93038040448121"] = {name = "Nurse Shark", prices = {["default"] = 2.1, ["Ride"] = 24.94, ["Neon"] = 5.72, ["Neon|Ride"] = 50.92, ["Neon|Fly|Ride"] = 82.8, ["Mega"] = 42, ["Mega|Ride"] = 95.62, ["Mega|Fly|Ride"] = 231.15}},
    ["rbxassetid://13936750528"] = {name = "River", prices = {["default"] = 3.93}},
    ["rbxassetid://103142927308458"] = {name = "Black-Footed Ferret", prices = {["default"] = 2.1, ["Fly"] = 42.5, ["Ride"] = 32.82, ["Fly|Ride"] = 99.99, ["Neon"] = 3.24, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 31.5, ["Mega|Ride"] = 90.57, ["Mega|Fly|Ride"] = 195.57}},
    ["rbxassetid://3199974219"] = {name = "Pet Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13803784751"] = {name = "Happy Clam", prices = {["default"] = 105, ["Ride"] = 155.02, ["Fly|Ride"] = 290.39, ["Neon"] = 504, ["Neon|Ride"] = 518.39, ["Neon|Fly|Ride"] = 688.82, ["Mega"] = 3085.36, ["Mega|Ride"] = 2844.68, ["Mega|Fly|Ride"] = 2775.13}},
    ["rbxassetid://13665210525"] = {name = "Warthog", prices = {["default"] = 2.1, ["Ride"] = 57.37, ["Neon"] = 11.81, ["Neon|Ride"] = 31.87, ["Mega"] = 118.13, ["Mega|Ride"] = 144.41, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://18515939072"] = {name = "Black Marlin", prices = {["default"] = 2.1, ["Fly"] = 212.43, ["Neon"] = 6.57, ["Neon|Ride"] = 23.45, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 24.94, ["Mega|Ride"] = 99.8, ["Mega|Fly|Ride"] = 227.33}},
    ["rbxassetid://16075008092"] = {name = "Fanghorn Tortoise", prices = {["default"] = 2.1, ["Fly"] = 131.25, ["Ride"] = 31.25, ["Neon"] = 19.67, ["Neon|Ride"] = 55.13, ["Mega"] = 350.44, ["Mega|Ride"] = 567.25, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://8566684181"] = {name = "Giant Black Scarab", prices = {["default"] = 7.48, ["Fly"] = 75.39, ["Ride"] = 24.45, ["Fly|Ride"] = 39.38, ["Neon"] = 42.5, ["Neon|Ride"] = 114.76, ["Neon|Fly|Ride"] = 210.33, ["Mega"] = 455.44, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 389.85}},
    ["rbxassetid://118691035196137"] = {name = "Shiver Wolf", prices = {["default"] = 22, ["Ride"] = 51.19, ["Fly|Ride"] = 142.35, ["Neon"] = 99.75, ["Neon|Ride"] = 120.75, ["Neon|Fly|Ride"] = 1575, ["Mega"] = 498.75, ["Mega|Ride"] = 442.77, ["Mega|Fly|Ride"] = 511.88}},
    ["rbxassetid://3743735223"] = {name = "Brown Bear", prices = {["default"] = 110.41, ["Fly"] = 199.69, ["Ride"] = 179.47, ["Fly|Ride"] = 203.43, ["Neon"] = 498.75, ["Neon|Ride"] = 451.5, ["Neon|Fly|Ride"] = 515.24, ["Mega|Fly|Ride"] = 2383.66}},
    ["rbxassetid://3934251801"] = {name = "Sloth", prices = {["default"] = 3.94, ["Fly"] = 19.67, ["Ride"] = 15.75, ["Fly|Ride"] = 36.09, ["Neon"] = 28.33, ["Neon|Ride"] = 26.02, ["Neon|Fly|Ride"] = 74.82, ["Mega|Ride"] = 328.69, ["Mega|Fly|Ride"] = 294}},
    ["rbxassetid://12139338880"] = {name = "Frogspawn", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Fly|Ride"] = 42.5, ["Neon"] = 42.5, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 155.04, ["Mega"] = 132.86, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://8070926551"] = {name = "Snow Leopard", prices = {["default"] = 6.57, ["Fly"] = 206.07, ["Ride"] = 65.63, ["Fly|Ride"] = 223.13, ["Neon"] = 84.04, ["Neon|Ride"] = 116.82, ["Mega"] = 692.97, ["Mega|Ride"] = 446.25, ["Mega|Fly|Ride"] = 616.88}},
    ["rbxassetid://76712147705770"] = {name = "Tuxedo Cat", prices = {["default"] = 31.49, ["Fly"] = 105.16, ["Ride"] = 54.38, ["Fly|Ride"] = 78.68, ["Neon"] = 105, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 254.94, ["Mega"] = 695.63, ["Mega|Ride"] = 742.88, ["Mega|Fly|Ride"] = 708.75}},
    ["rbxassetid://15685468962"] = {name = "Tasmanian Devil", prices = {["default"] = 19.69, ["Ride"] = 65.63, ["Neon"] = 71.14, ["Neon|Ride"] = 152.98, ["Mega"] = 380.63, ["Mega|Ride"] = 380.63, ["Mega|Fly|Ride"] = 702.85}},
    ["rbxassetid://123288277753363"] = {name = "Tri-horned Treehopper", prices = {["default"] = 164.07, ["Ride"] = 212.13, ["Fly|Ride"] = 459.38, ["Neon"] = 1417.03, ["Neon|Ride"] = 1050, ["Mega"] = 4957.45, ["Mega|Fly|Ride"] = 3412.5}},
    ["rbxassetid://6060987821"] = {name = "Yeti", prices = {["default"] = 19.69, ["Ride"] = 31.5, ["Fly|Ride"] = 81.38, ["Neon"] = 52.5, ["Neon|Ride"] = 183.75, ["Neon|Fly|Ride"] = 308.44, ["Mega"] = 623.55, ["Mega|Ride"] = 637.35, ["Mega|Fly|Ride"] = 691.53}},
    ["rbxassetid://9549841158"] = {name = "Zebra", prices = {["default"] = 2.1, ["Fly"] = 18.31, ["Ride"] = 14.95, ["Fly|Ride"] = 29.96, ["Neon"] = 2.1, ["Neon|Fly"] = 28.7, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 13.13, ["Mega|Ride"] = 38.07, ["Mega|Fly|Ride"] = 98.44}},
    ["rbxassetid://13883282884"] = {name = "Hermit Crab", prices = {["default"] = 2.1, ["Ride"] = 24.94, ["Fly|Ride"] = 84.98, ["Neon"] = 9.19, ["Neon|Ride"] = 55.26, ["Neon|Fly|Ride"] = 212.42, ["Mega"] = 132.57, ["Mega|Ride"] = 313.37, ["Mega|Fly|Ride"] = 351.1}},
    ["rbxassetid://92626539723202"] = {name = "Sea Angel", prices = {["default"] = 4.2, ["Ride"] = 39.38, ["Fly|Ride"] = 157.5, ["Neon"] = 7.87, ["Neon|Ride"] = 60.38, ["Neon|Fly|Ride"] = 707.38, ["Mega"] = 52.49, ["Mega|Fly"] = 567.25, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://15848329383"] = {name = "Jellyfish", prices = {["default"] = 402.2, ["Fly"] = 578.38, ["Ride"] = 393.75, ["Fly|Ride"] = 506.63, ["Neon"] = 1274.69, ["Neon|Ride"] = 1841.91, ["Neon|Fly|Ride"] = 1699.59, ["Mega|Ride"] = 6373.4, ["Mega|Fly|Ride"] = 5028.62}},
    ["rbxassetid://5721843846"] = {name = "Sabertooth", prices = {["default"] = 2.1, ["Fly"] = 68.25, ["Ride"] = 16.95, ["Fly|Ride"] = 36.12, ["Neon"] = 15.94, ["Neon|Ride"] = 23.16, ["Neon|Fly|Ride"] = 71.18, ["Mega"] = 92.56, ["Mega|Ride"] = 181.47, ["Mega|Fly|Ride"] = 174.25}},
    ["rbxassetid://9475753090"] = {name = "Albatross", prices = {["default"] = 3.93, ["Fly"] = 21.25, ["Ride"] = 18.52, ["Fly|Ride"] = 59.03, ["Neon|Fly"] = 39.35, ["Neon|Ride"] = 88.18, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 297.44, ["Mega|Fly"] = 320.25, ["Mega|Ride"] = 283.63, ["Mega|Fly|Ride"] = 333.56}},
    ["rbxassetid://96894173636082"] = {name = "Clementine Owl", prices = {["default"] = 2.1, ["Fly"] = 71.18, ["Ride"] = 28.69, ["Fly|Ride"] = 71.18, ["Neon"] = 7.46, ["Neon|Fly"] = 71.18, ["Neon|Ride"] = 41.31, ["Neon|Fly|Ride"] = 105.15, ["Mega"] = 72.19, ["Mega|Fly"] = 127.49, ["Mega|Ride"] = 127.49, ["Mega|Fly|Ride"] = 140.44}},
    ["rbxassetid://10318105683"] = {name = "Orange Butterfly", prices = {["default"] = 27.57, ["Fly"] = 94.5, ["Ride"] = 52.5, ["Fly|Ride"] = 52.5, ["Neon"] = 118.13, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 540.27, ["Mega|Ride"] = 845.25, ["Mega|Fly|Ride"] = 606.38}},
    ["rbxassetid://15937689999"] = {name = "Rattlesnake", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 27.56, ["Fly|Ride"] = 99.86, ["Neon"] = 9.28, ["Neon|Fly|Ride"] = 142.35, ["Mega"] = 112.23, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 225.21, ["Mega|Fly|Ride"] = 915.48}},
    ["rbxassetid://10971808447"] = {name = "Evil Basilisk", prices = {["default"] = 5.25, ["Fly"] = 52.5, ["Ride"] = 22, ["Fly|Ride"] = 56.43, ["Neon"] = 28.7, ["Neon|Ride"] = 216.35, ["Mega"] = 708.52, ["Mega|Ride"] = 253.32, ["Mega|Fly|Ride"] = 780.94}},
    ["rbxassetid://99104623628550"] = {name = "Snorgle", prices = {["default"] = 2.1, ["Fly"] = 28.59, ["Ride"] = 20.56, ["Neon"] = 5.25, ["Neon|Ride"] = 41.64, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 31.5, ["Mega|Ride"] = 69.57, ["Mega|Fly|Ride"] = 225.75}},
    ["rbxassetid://136705425555561"] = {name = "Emperor Shrimp", prices = {["default"] = 9.19, ["Neon"] = 134.86, ["Mega"] = 198.65}},
    ["rbxassetid://14398819258"] = {name = "Longhorn Cow", prices = {["default"] = 7.46, ["Ride"] = 99.86, ["Fly|Ride"] = 113.67, ["Neon"] = 124.69, ["Neon|Ride"] = 142.58, ["Mega"] = 343.83, ["Mega|Ride"] = 531.13, ["Mega|Fly|Ride"] = 992.14}},
    ["rbxassetid://4708551284"] = {name = "Koala", prices = {["default"] = 8.59, ["Fly"] = 21, ["Ride"] = 18.36, ["Fly|Ride"] = 60.57, ["Neon"] = 35.44, ["Neon|Fly"] = 115.95, ["Neon|Ride"] = 56.44, ["Neon|Fly|Ride"] = 98.17, ["Mega"] = 342.06, ["Mega|Ride"] = 348.22, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://4115249264"] = {name = "Zombie Buffalo", prices = {["default"] = 172.87, ["Fly"] = 308.86, ["Ride"] = 198.19, ["Fly|Ride"] = 192.57, ["Neon"] = 706.13, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 790.32, ["Mega|Fly|Ride"] = 3018.74}},
    ["rbxassetid://8939633862"] = {name = "Salamander", prices = {["default"] = 2.1, ["Fly"] = 32.94, ["Ride"] = 15.94, ["Fly|Ride"] = 56.97, ["Neon"] = 25.47, ["Neon|Ride"] = 40.51, ["Neon|Fly|Ride"] = 135.85, ["Mega"] = 220.5, ["Mega|Ride"] = 344.76, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://7734902431"] = {name = "Halloween White Mummy Cat", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 12.74, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 201.36, ["Mega"] = 135.19, ["Mega|Fly"] = 263.45, ["Mega|Ride"] = 383.92, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://115869632070663"] = {name = "Snowball Pug", prices = {["default"] = 27.57, ["Ride"] = 99.75, ["Fly|Ride"] = 261.85, ["Neon"] = 89.25, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 316.32, ["Mega"] = 382.41, ["Mega|Ride"] = 295.32, ["Mega|Fly|Ride"] = 454.64}},
    ["rbxassetid://8077189379"] = {name = "Husky", prices = {["default"] = 43.99, ["Fly"] = 393.75, ["Ride"] = 78.96, ["Fly|Ride"] = 144.38, ["Neon"] = 212.63, ["Neon|Ride"] = 198.19, ["Neon|Fly|Ride"] = 251.99, ["Mega|Ride"] = 1268.32, ["Mega|Fly|Ride"] = 1241.31}},
    ["rbxassetid://98003529163435"] = {name = "Maine Coon", prices = {["default"] = 10.5, ["Fly"] = 68.25, ["Ride"] = 67.99, ["Fly|Ride"] = 141.38, ["Neon"] = 37.19, ["Neon|Ride"] = 99.75, ["Neon|Fly|Ride"] = 318.68, ["Mega"] = 196.87, ["Mega|Fly"] = 472.71, ["Mega|Ride"] = 185.48, ["Mega|Fly|Ride"] = 327.99}},
    ["rbxassetid://12488273089"] = {name = "Yellow-lipped Sea Krait", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 15.94, ["Fly|Ride"] = 59.07, ["Neon"] = 11.79, ["Neon|Ride"] = 28.7, ["Mega"] = 126, ["Mega|Fly|Ride"] = 252}},
    ["rbxassetid://96760582519875"] = {name = "Cozy Mistletroll", prices = {["default"] = 3.94, ["Fly"] = 49.94, ["Ride"] = 52.5, ["Fly|Ride"] = 70.11, ["Neon"] = 45.35, ["Neon|Ride"] = 95.59, ["Neon|Fly|Ride"] = 212.46, ["Mega"] = 153.56, ["Mega|Fly"] = 420, ["Mega|Ride"] = 179.82, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://85229142142232"] = {name = "Bunny Swirl", prices = {["default"] = 51, ["Ride"] = 87.47, ["Fly|Ride"] = 208.95, ["Neon"] = 131.25, ["Neon|Ride"] = 178.77, ["Neon|Fly|Ride"] = 288.47, ["Mega"] = 411.47, ["Mega|Ride"] = 406.88, ["Mega|Fly|Ride"] = 520.02}},
    ["rbxassetid://121192022038625"] = {name = "Stygian Owl", prices = {["default"] = 2.1, ["Ride"] = 71.18, ["Neon"] = 4.87, ["Neon|Fly"] = 164.07, ["Neon|Ride"] = 77.53, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 38.07, ["Mega|Fly"] = 105, ["Mega|Ride"] = 163.8, ["Mega|Fly|Ride"] = 241.14}},
    ["rbxassetid://83732262844708"] = {name = "Pain au Chat", prices = {["default"] = 3.94, ["Ride"] = 131.25, ["Fly|Ride"] = 71.18, ["Neon"] = 32.55, ["Neon|Ride"] = 283.63, ["Neon|Fly|Ride"] = 567.25, ["Mega"] = 169.32, ["Mega|Ride"] = 342.44, ["Mega|Fly|Ride"] = 462.76}},
    ["rbxassetid://12792506715"] = {name = "Goose", prices = {["default"] = 1245.56, ["Fly"] = 2124.22, ["Ride"] = 1312.5, ["Fly|Ride"] = 1375.5, ["Neon|Ride"] = 3824.04, ["Neon|Fly|Ride"] = 3248.44, ["Mega|Ride"] = 12740.4, ["Mega|Fly|Ride"] = 12262.7}},
    ["rbxassetid://12779257292"] = {name = "Pudding Cat", prices = {["default"] = 15.23, ["Ride"] = 65.62, ["Fly|Ride"] = 203.38, ["Neon"] = 65.63, ["Neon|Ride"] = 169.98, ["Neon|Fly|Ride"] = 308.9, ["Mega"] = 380.63, ["Mega|Ride"] = 393.04, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://83376259738301"] = {name = "Mrs. Whiskerpips", prices = {["default"] = 2.1, ["Ride"] = 24.14, ["Fly|Ride"] = 68.25, ["Neon"] = 9.08, ["Neon|Fly"] = 157.5, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 82.69, ["Mega"] = 77.44, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 155.04}},
    ["rbxassetid://110894046614323"] = {name = "Partridge", prices = {["default"] = 15.73, ["Ride"] = 106.44, ["Neon|Ride"] = 127.49, ["Neon|Fly|Ride"] = 142.35, ["Mega|Ride"] = 317.77}},
    ["rbxassetid://114034119324343"] = {name = "Muskrat", prices = {["default"] = 2.1, ["Fly"] = 30.09, ["Ride"] = 23.39, ["Fly|Ride"] = 424.91, ["Neon"] = 2.1, ["Neon|Ride"] = 21, ["Mega"] = 13.13, ["Mega|Ride"] = 36.75, ["Mega|Fly|Ride"] = 137.02}},
    ["rbxassetid://15547904644"] = {name = "Harp Seal", prices = {["default"] = 59.07, ["Ride"] = 131.78, ["Fly|Ride"] = 259.4, ["Neon"] = 288.75, ["Neon|Ride"] = 261.45, ["Neon|Fly|Ride"] = 567.25, ["Mega"] = 1174.69, ["Mega|Ride"] = 1080.5, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://14978702254"] = {name = "Scarecrow Cat", prices = {["default"] = 3.93, ["Fly"] = 98.44, ["Ride"] = 23.15, ["Fly|Ride"] = 809.72, ["Neon"] = 14.17, ["Neon|Ride"] = 69.43, ["Mega"] = 354.8, ["Mega|Ride"] = 220.74, ["Mega|Fly|Ride"] = 381.36}},
    ["rbxassetid://95871612352029"] = {name = "Cold Cube", prices = {["default"] = 2.1, ["Ride"] = 28.69, ["Neon"] = 7.88, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 122.11, ["Mega|Ride"] = 142.35, ["Mega|Fly|Ride"] = 418.04}},
    ["rbxassetid://114456035353449"] = {name = "Bauble Buddies", prices = {["default"] = 21, ["Fly"] = 108.74, ["Ride"] = 57.37, ["Fly|Ride"] = 114.19, ["Neon"] = 102.38, ["Neon|Ride"] = 169.98, ["Neon|Fly|Ride"] = 350.44, ["Mega"] = 385.88, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 490.88}},
    ["rbxassetid://15383967605"] = {name = "Gingerbread Mouse", prices = {["default"] = 5.25, ["Ride"] = 26.62, ["Fly|Ride"] = 91.88, ["Neon"] = 65.63, ["Neon|Fly"] = 179.82, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 154.95, ["Mega"] = 262.48, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 378.62}},
    ["rbxassetid://11767069383"] = {name = "Woolly Rhino", prices = {["default"] = 36.69, ["Neon"] = 160.39, ["Neon|Ride"] = 849.8, ["Neon|Fly|Ride"] = 902.35, ["Mega"] = 1452.94, ["Mega|Ride"] = 1358.6, ["Mega|Fly|Ride"] = 1771.81}},
    ["rbxassetid://95133623103638"] = {name = "Samoyed", prices = {["default"] = 3.94, ["Ride"] = 65.63, ["Neon"] = 10.5, ["Neon|Ride"] = 82.69, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 80.07, ["Mega|Ride"] = 130.59, ["Mega|Fly|Ride"] = 270.72}},
    ["rbxassetid://8071236757"] = {name = "St Bernard", prices = {["default"] = 3.93, ["Fly"] = 65.63, ["Ride"] = 17.46, ["Fly|Ride"] = 61.63, ["Neon"] = 49.94, ["Neon|Ride"] = 42.5, ["Neon|Fly|Ride"] = 77.53, ["Mega"] = 371.8, ["Mega|Ride"] = 333.56, ["Mega|Fly|Ride"] = 379.58}},
    ["rbxassetid://14276930615"] = {name = "Alley Cat", prices = {["default"] = 129.94, ["Ride"] = 157.5, ["Fly|Ride"] = 219.19, ["Neon"] = 531.57, ["Neon|Ride"] = 459.38, ["Neon|Fly|Ride"] = 582.75, ["Mega"] = 1926.9, ["Mega|Ride"] = 1837.5, ["Mega|Fly|Ride"] = 1575}},
    ["rbxassetid://6498256417"] = {name = "Dolphin", prices = {["default"] = 2.1, ["Fly"] = 14.69, ["Ride"] = 17, ["Fly|Ride"] = 32.82, ["Neon"] = 6.39, ["Neon|Fly"] = 42.2, ["Neon|Ride"] = 23.37, ["Neon|Fly|Ride"] = 62.74, ["Mega"] = 65.62, ["Mega|Ride"] = 82.31, ["Mega|Fly|Ride"] = 131.24}},
    ["rbxassetid://7734900468"] = {name = "Halloween White Skeleton Dog", prices = {["default"] = 3.93, ["Fly"] = 53.84, ["Ride"] = 23.15, ["Fly|Ride"] = 57.75, ["Neon"] = 21.26, ["Neon|Ride"] = 31.39, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 415.11, ["Mega|Ride"] = 207.24, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://9982202041"] = {name = "Poodle", prices = {["default"] = 2.1, ["Fly"] = 50.93, ["Ride"] = 13.9, ["Fly|Ride"] = 46.26, ["Neon"] = 2.1, ["Neon|Fly"] = 18.38, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 36.75, ["Mega"] = 12.29, ["Mega|Fly"] = 113.67, ["Mega|Ride"] = 22.32, ["Mega|Fly|Ride"] = 61.69}},
    ["rbxassetid://73671766703168"] = {name = "Pilot Gull", prices = {["default"] = 2.1, ["Ride"] = 22.25, ["Neon"] = 2.99, ["Neon|Fly"] = 42.5, ["Neon|Ride"] = 23.16, ["Neon|Fly|Ride"] = 77.53, ["Mega"] = 16.77, ["Mega|Fly"] = 83.93, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 155.04}},
    ["rbxassetid://14146127209"] = {name = "Indian Leopard", prices = {["default"] = 2.1, ["Fly"] = 133.2, ["Ride"] = 42.5, ["Neon"] = 11.34, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 510.19, ["Mega"] = 155.04, ["Mega|Ride"] = 142.35, ["Mega|Fly|Ride"] = 482.27}},
    ["rbxassetid://113558592714438"] = {name = "Seabed Creeper", prices = {["default"] = 31.48, ["Ride"] = 132.57, ["Fly|Ride"] = 142.35, ["Neon"] = 118.13, ["Neon|Ride"] = 637.35, ["Neon|Fly|Ride"] = 630, ["Mega"] = 328.13, ["Mega|Ride"] = 538.57, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://4281674713"] = {name = "Bee", prices = {["default"] = 2.1, ["Fly"] = 18.38, ["Ride"] = 13.42, ["Fly|Ride"] = 37.19, ["Neon"] = 11.59, ["Neon|Fly"] = 22.32, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 54.76, ["Mega"] = 89.18, ["Mega|Fly"] = 208.69, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 124.69}},
    ["rbxassetid://5862774392"] = {name = "Bat", prices = {["default"] = 2.1, ["Fly"] = 28.86, ["Ride"] = 19.69, ["Fly|Ride"] = 58.47, ["Neon"] = 8.51, ["Neon|Fly"] = 45.91, ["Neon|Ride"] = 30.82, ["Neon|Fly|Ride"] = 83.31, ["Mega"] = 123.38, ["Mega|Fly"] = 169.98, ["Mega|Ride"] = 124.69, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://18223359092"] = {name = "Birthday Butterfly 2024", prices = {["default"] = 2.1, ["Fly"] = 129.94, ["Ride"] = 28.69, ["Fly|Ride"] = 115.71, ["Neon"] = 9.86, ["Neon|Fly"] = 98.44, ["Neon|Ride"] = 31.28, ["Neon|Fly|Ride"] = 140.44, ["Mega"] = 97.75, ["Mega|Fly"] = 281.69, ["Mega|Ride"] = 79.68, ["Mega|Fly|Ride"] = 308.9}},
    ["rbxassetid://17822765706"] = {name = "Pink Betta Fish", prices = {["default"] = 7.48, ["Fly"] = 131.25, ["Ride"] = 91.35, ["Neon"] = 32.79, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 267.75, ["Mega"] = 170.63, ["Mega|Ride"] = 273, ["Mega|Fly|Ride"] = 424.7}},
    ["rbxassetid://14146174264"] = {name = "Rock Pigeon", prices = {["default"] = 3.93, ["Fly"] = 131.25, ["Neon"] = 32.82, ["Neon|Ride"] = 355.17, ["Mega"] = 154.88, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 269.82}},
    ["rbxassetid://11758575946"] = {name = "Water Moon Bear", prices = {["default"] = 3.94, ["Fly"] = 62.47, ["Ride"] = 15.88, ["Fly|Ride"] = 57.26, ["Neon"] = 16.94, ["Neon|Fly"] = 196.65, ["Neon|Ride"] = 31.25, ["Neon|Fly|Ride"] = 103.69, ["Mega"] = 105, ["Mega|Ride"] = 131.18, ["Mega|Fly|Ride"] = 402.29}},
    ["rbxassetid://6498256132"] = {name = "Seahorse", prices = {["default"] = 2.1, ["Fly"] = 24.94, ["Ride"] = 15.74, ["Fly|Ride"] = 36.38, ["Neon"] = 5.25, ["Neon|Fly"] = 62.49, ["Neon|Ride"] = 28.7, ["Neon|Fly|Ride"] = 92.56, ["Mega"] = 382.41, ["Mega|Ride"] = 211.32, ["Mega|Fly|Ride"] = 141.75}},
    ["rbxassetid://13664973582"] = {name = "Many Mackerel", prices = {["default"] = 155.02, ["Fly"] = 393.75, ["Ride"] = 240.05, ["Fly|Ride"] = 424.91, ["Neon"] = 721.88, ["Neon|Ride"] = 876.24, ["Neon|Fly|Ride"] = 787.5, ["Mega"] = 4248.93, ["Mega|Fly|Ride"] = 3149.99}},
    ["rbxassetid://114806716799554"] = {name = "Ringmaster Gibbon", prices = {["default"] = 3.93, ["Neon"] = 30.08, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 105, ["Mega|Ride"] = 432.68, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://14360917588"] = {name = "Magma Moose", prices = {["default"] = 2.1, ["Ride"] = 20.84, ["Fly|Ride"] = 68.98, ["Neon"] = 14.43, ["Neon|Ride"] = 55.23, ["Neon|Fly|Ride"] = 105, ["Mega"] = 142.35, ["Mega|Fly"] = 369.68, ["Mega|Ride"] = 141.31, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://18957942216"] = {name = "Starhopper", prices = {["default"] = 6.57, ["Fly|Ride"] = 142.35, ["Neon"] = 15.9, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 619.31, ["Mega"] = 394.05, ["Mega|Fly"] = 183.75, ["Mega|Ride"] = 194.4, ["Mega|Fly|Ride"] = 954.85}},
    ["rbxassetid://3181727071"] = {name = "Puma", prices = {["default"] = 2.1, ["Fly"] = 12.75, ["Ride"] = 15.72, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 27.04, ["Neon|Ride"] = 15.91, ["Neon|Fly|Ride"] = 37.19, ["Mega"] = 11.82, ["Mega|Fly"] = 84.99, ["Mega|Ride"] = 35.87, ["Mega|Fly|Ride"] = 66.94}},
    ["rbxassetid://4841039508"] = {name = "Rock", prices = {["default"] = 2.1, ["Fly"] = 44.6, ["Ride"] = 15.74, ["Fly|Ride"] = 56.44, ["Neon"] = 7.88, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 77.76, ["Mega"] = 72.19, ["Mega|Ride"] = 141.75, ["Mega|Fly|Ride"] = 181.13}},
    ["rbxassetid://94235745630523"] = {name = "Rainbow Trout", prices = {["default"] = 2.1, ["Ride"] = 22.32, ["Neon"] = 8.5, ["Neon|Ride"] = 280.44, ["Neon|Fly|Ride"] = 185.11, ["Mega"] = 35.44, ["Mega|Ride"] = 115.5, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://4440867249"] = {name = "Llama", prices = {["default"] = 68.25, ["Fly"] = 84.98, ["Ride"] = 85.38, ["Fly|Ride"] = 135.09, ["Neon"] = 424.91, ["Neon|Ride"] = 309.75, ["Neon|Fly|Ride"] = 393.75, ["Mega|Ride"] = 3542.55, ["Mega|Fly|Ride"] = 1409.6}},
    ["rbxassetid://11571113805"] = {name = "Bloodhound", prices = {["default"] = 3.94, ["Fly"] = 85.32, ["Ride"] = 17.36, ["Fly|Ride"] = 57.75, ["Neon"] = 19.04, ["Neon|Ride"] = 52.38, ["Neon|Fly|Ride"] = 121.11, ["Mega"] = 126.24, ["Mega|Ride"] = 218.84, ["Mega|Fly|Ride"] = 299.64}},
    ["rbxassetid://78423968285099"] = {name = "Wren", prices = {["default"] = 2.1, ["Ride"] = 99.86, ["Fly|Ride"] = 142.35, ["Neon"] = 6.56, ["Neon|Fly|Ride"] = 519.44, ["Mega"] = 85.32, ["Mega|Ride"] = 126, ["Mega|Fly|Ride"] = 382.41}},
    ["rbxassetid://110871792705214"] = {name = "Burger Bear", prices = {["default"] = 45.35, ["Fly"] = 196.88, ["Ride"] = 84, ["Fly|Ride"] = 262.5, ["Neon"] = 129.68, ["Neon|Ride"] = 179.82, ["Neon|Fly|Ride"] = 308.06, ["Mega"] = 420, ["Mega|Ride"] = 458.07, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://3181727637"] = {name = "Fennec Fox", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 15.74, ["Fly|Ride"] = 30.19, ["Neon"] = 2.1, ["Neon|Fly"] = 15.75, ["Neon|Ride"] = 15.74, ["Neon|Fly|Ride"] = 31.25, ["Mega"] = 14.85, ["Mega|Fly"] = 43.24, ["Mega|Ride"] = 24.94, ["Mega|Fly|Ride"] = 78.75}},
    ["rbxassetid://115530716039589"] = {name = "Milk Choccybunny", prices = {["default"] = 2.1, ["Ride"] = 19, ["Neon"] = 3.29, ["Neon|Ride"] = 24.94, ["Mega"] = 15.75, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 65.62, ["Mega|Fly|Ride"] = 240.09}},
    ["rbxassetid://83001092186817"] = {name = "White Choccybunny", prices = {["default"] = 2.1, ["Ride"] = 28.69, ["Fly|Ride"] = 131.25, ["Neon"] = 4.65, ["Neon|Ride"] = 43.51, ["Mega"] = 27.57, ["Mega|Ride"] = 126.42, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://103795616446776"] = {name = "Waffle Wyrm", prices = {["default"] = 2.1, ["Fly"] = 63.74, ["Ride"] = 36.75, ["Fly|Ride"] = 155.02, ["Neon"] = 15.75, ["Neon|Ride"] = 49.88, ["Neon|Fly|Ride"] = 173.17, ["Mega"] = 78.62, ["Mega|Fly"] = 155.1, ["Mega|Ride"] = 98.51, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://9982358951"] = {name = "Orangutan", prices = {["default"] = 2.1, ["Fly"] = 15.94, ["Ride"] = 15.91, ["Fly|Ride"] = 30.19, ["Neon"] = 2.1, ["Neon|Fly"] = 15.84, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 42, ["Mega"] = 15.73, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 35.44, ["Mega|Fly|Ride"] = 129.94}},
    ["rbxassetid://129021417712364"] = {name = "Kage Crow", prices = {["default"] = 8.5, ["Ride"] = 42, ["Fly|Ride"] = 65.63, ["Neon"] = 53.12, ["Neon|Fly"] = 185.11, ["Neon|Ride"] = 183.74, ["Neon|Fly|Ride"] = 271.95, ["Mega"] = 262.5, ["Mega|Ride"] = 422.78, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://4849941238"] = {name = "Hedgehog", prices = {["default"] = 2228.63, ["Ride"] = 2492.44, ["Fly|Ride"] = 2282.44, ["Neon|Ride"] = 7435.62, ["Neon|Fly|Ride"] = 7635.27}},
    ["rbxassetid://4800190144"] = {name = "Ginger Cat", prices = {["default"] = 2.1, ["Fly"] = 28.3, ["Ride"] = 15.94, ["Fly|Ride"] = 42, ["Neon"] = 4.65, ["Neon|Fly"] = 34.01, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 57.38, ["Mega"] = 49.88, ["Mega|Ride"] = 97.06, ["Mega|Fly|Ride"] = 163.52}},
    ["rbxassetid://18119333909"] = {name = "Rodeo Bull", prices = {["default"] = 2.1, ["Ride"] = 34.72, ["Neon"] = 11.58, ["Neon|Ride"] = 70.7, ["Neon|Fly|Ride"] = 247.58, ["Mega"] = 39.35, ["Mega|Ride"] = 328.13, ["Mega|Fly|Ride"] = 637.35}},
    ["rbxassetid://11837080223"] = {name = "Highland Cow", prices = {["default"] = 9.19, ["Ride"] = 18.38, ["Fly|Ride"] = 127.49, ["Neon"] = 68.27, ["Neon|Ride"] = 89.25, ["Mega"] = 1062.25, ["Mega|Ride"] = 404.24, ["Mega|Fly|Ride"] = 509.88}},
    ["rbxassetid://14398816006"] = {name = "Rooster", prices = {["default"] = 32.82, ["Ride"] = 63.74, ["Neon"] = 124.69, ["Neon|Fly|Ride"] = 423.84, ["Mega"] = 512.51, ["Mega|Ride"] = 538.57, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://3409444089"] = {name = "Hyena", prices = {["default"] = 126, ["Fly"] = 283.49, ["Ride"] = 194.25, ["Fly|Ride"] = 210, ["Neon"] = 637.35, ["Neon|Fly"] = 687.28, ["Neon|Ride"] = 577.49, ["Neon|Fly|Ride"] = 655.6, ["Mega|Ride"] = 3717.81, ["Mega|Fly|Ride"] = 3895.21}},
    ["rbxassetid://127067345833475"] = {name = "Hummingbird", prices = {["default"] = 3.92, ["Ride"] = 52.5, ["Fly|Ride"] = 48.88, ["Neon"] = 15.94, ["Neon|Fly"] = 48.88, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 695.63, ["Mega|Fly"] = 148.73, ["Mega|Ride"] = 141.75, ["Mega|Fly|Ride"] = 253.32}},
    ["rbxassetid://130497948875084"] = {name = "Marabou Stork", prices = {["default"] = 2.1, ["Ride"] = 63.74, ["Neon"] = 26.62, ["Neon|Ride"] = 46.29, ["Mega"] = 99.87, ["Mega|Ride"] = 249.38, ["Mega|Fly|Ride"] = 282.56}},
    ["rbxassetid://127017727552531"] = {name = "Angus Calf", prices = {["default"] = 2.1, ["Fly"] = 92.55, ["Ride"] = 32.75, ["Neon"] = 4.87, ["Neon|Ride"] = 28.49, ["Mega"] = 62.34, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://12779130089"] = {name = "Sprout Snail", prices = {["default"] = 10.5, ["Ride"] = 62.99, ["Neon"] = 39.35, ["Neon|Ride"] = 1558.31, ["Neon|Fly|Ride"] = 297.44, ["Mega"] = 253.88, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 282.56}},
    ["rbxassetid://117824155556510"] = {name = "Princess Mare", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 2.1, ["Neon|Ride"] = 15.75, ["Mega"] = 14.44, ["Mega|Ride"] = 96.66, ["Mega|Fly|Ride"] = 254.94}},
    ["rbxassetid://122766274014139"] = {name = "Gaelic Fae", prices = {["default"] = 84.98, ["Fly"] = 146.91, ["Ride"] = 104.98, ["Fly|Ride"] = 189, ["Neon"] = 525, ["Neon|Fly"] = 567.25, ["Neon|Ride"] = 261.19, ["Neon|Fly|Ride"] = 390.91, ["Mega"] = 3116.6, ["Mega|Fly|Ride"] = 1699.59}},
    ["rbxassetid://17255807019"] = {name = "Weevil", prices = {["default"] = 2.1, ["Neon"] = 12.76, ["Neon|Ride"] = 155.04, ["Neon|Fly|Ride"] = 283.63, ["Mega"] = 77.44, ["Mega|Ride"] = 122.07, ["Mega|Fly|Ride"] = 283.63}},
    ["rbxassetid://3743720235"] = {name = "Capybara", prices = {["default"] = 47.25, ["Fly"] = 155.02, ["Ride"] = 52.49, ["Fly|Ride"] = 116.82, ["Neon"] = 243.51, ["Neon|Ride"] = 296.38, ["Neon|Fly|Ride"] = 637.35, ["Mega"] = 1574.99, ["Mega|Ride"] = 1234.38, ["Mega|Fly|Ride"] = 971.25}},
    ["rbxassetid://106815320234576"] = {name = "Ehecatl", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 38.41, ["Fly|Ride"] = 71.18, ["Neon"] = 3.33, ["Neon|Fly"] = 81, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 84.99, ["Mega"] = 31.48, ["Mega|Fly"] = 313.37, ["Mega|Ride"] = 63.75, ["Mega|Fly|Ride"] = 284.17}},
    ["rbxassetid://110449571836616"] = {name = "Irish Setter", prices = {["default"] = 2.1, ["Ride"] = 2832.65, ["Neon"] = 13.11, ["Neon|Fly|Ride"] = 212.46, ["Mega"] = 63, ["Mega|Ride"] = 167.87, ["Mega|Fly|Ride"] = 357}},
    ["rbxassetid://93751644677101"] = {name = "Winter Doe", prices = {["default"] = 3.94, ["Ride"] = 22.32, ["Fly|Ride"] = 143.07, ["Neon"] = 31.34, ["Neon|Fly"] = 291.38, ["Neon|Ride"] = 62.49, ["Mega"] = 129.94, ["Mega|Ride"] = 150.94, ["Mega|Fly|Ride"] = 301.88}},
    ["rbxassetid://90667836208550"] = {name = "Munchkin Cat", prices = {["default"] = 352.09, ["Ride"] = 404.25, ["Fly|Ride"] = 462.16, ["Neon"] = 852.69, ["Neon|Ride"] = 899.07, ["Neon|Fly|Ride"] = 1286.25, ["Mega"] = 3044.47, ["Mega|Ride"] = 3080.12, ["Mega|Fly|Ride"] = 2814}},
    ["rbxassetid://3743734696"] = {name = "Rhino", prices = {["default"] = 29.56, ["Fly"] = 71.18, ["Ride"] = 36.12, ["Fly|Ride"] = 91.88, ["Neon"] = 131.23, ["Neon|Ride"] = 186.38, ["Neon|Fly|Ride"] = 144.38, ["Mega|Ride"] = 735, ["Mega|Fly|Ride"] = 735}},
    ["rbxassetid://7734928397"] = {name = "Halloween Blue Scorpion", prices = {["default"] = 2.1, ["Fly"] = 32.94, ["Ride"] = 13.13, ["Fly|Ride"] = 91.88, ["Neon"] = 5.76, ["Neon|Ride"] = 18.15, ["Neon|Fly|Ride"] = 87.94, ["Mega"] = 38.07, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 267.95}},
    ["rbxassetid://116859365721104"] = {name = "Shadow Dragon Ducky", prices = {["default"] = 6.57, ["Fly"] = 92.74, ["Ride"] = 38.06, ["Fly|Ride"] = 110.49, ["Neon"] = 28.59, ["Neon|Ride"] = 48.86, ["Neon|Fly|Ride"] = 146.94, ["Mega"] = 223.09, ["Mega|Fly"] = 855.75, ["Mega|Ride"] = 241.15, ["Mega|Fly|Ride"] = 309.89}},
    ["rbxassetid://6060991084"] = {name = "Musk Ox", prices = {["default"] = 7.87, ["Ride"] = 15.74, ["Fly|Ride"] = 63.75, ["Neon"] = 65.63, ["Neon|Ride"] = 68, ["Neon|Fly|Ride"] = 156.19, ["Mega|Ride"] = 462.57, ["Mega|Fly|Ride"] = 406.88}},
    ["rbxassetid://119284351481681"] = {name = "Violet Friend", prices = {["default"] = 3.54, ["Fly|Ride"] = 283.63, ["Neon"] = 12.86, ["Neon|Ride"] = 57.38, ["Mega"] = 43.32, ["Mega|Ride"] = 84, ["Mega|Fly|Ride"] = 582.12}},
    ["rbxassetid://10971808356"] = {name = "Basilisk", prices = {["default"] = 2.1, ["Fly"] = 86.63, ["Ride"] = 17.07, ["Fly|Ride"] = 78.75, ["Neon"] = 10.17, ["Neon|Ride"] = 76.94, ["Mega"] = 154.19, ["Mega|Ride"] = 344.54, ["Mega|Fly|Ride"] = 386.4}},
    ["rbxassetid://3744706727"] = {name = "Platypus", prices = {["default"] = 91.88, ["Ride"] = 101.07, ["Fly|Ride"] = 137.68, ["Neon|Ride"] = 496.52, ["Neon|Fly|Ride"] = 637.35, ["Mega|Fly|Ride"] = 2099.99}},
    ["rbxassetid://12480556316"] = {name = "Black Macaque", prices = {["default"] = 29.5, ["Ride"] = 210, ["Neon"] = 150.41, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 85.32, ["Mega"] = 566.98, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 708.52}},
    ["rbxassetid://4849941000"] = {name = "Dalmatian", prices = {["default"] = 1811.25, ["Fly"] = 2124.22, ["Ride"] = 1704.94, ["Fly|Ride"] = 1867.69, ["Neon"] = 12746.77, ["Neon|Fly|Ride"] = 6170.7, ["Mega|Fly|Ride"] = 21903.95}},
    ["rbxassetid://139319822015938"] = {name = "Sea Skeleton Panda", prices = {["default"] = 2.1, ["Fly"] = 65625, ["Ride"] = 22.32, ["Fly|Ride"] = 157.5, ["Neon"] = 8.5, ["Neon|Ride"] = 52.49, ["Neon|Fly|Ride"] = 218.84, ["Mega"] = 52.5, ["Mega|Fly"] = 786.19, ["Mega|Ride"] = 83.93, ["Mega|Fly|Ride"] = 408.19}},
    ["rbxassetid://104838807480936"] = {name = "Winter Fawn", prices = {["default"] = 5.77, ["Ride"] = 42.5, ["Neon"] = 32.28, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 283.44, ["Mega"] = 104.64, ["Mega|Ride"] = 127.49, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://100705885132301"] = {name = "Cabbit", prices = {["default"] = 1050, ["Ride"] = 1181.25, ["Fly|Ride"] = 1210.13, ["Neon"] = 4077.84, ["Neon|Ride"] = 4090.67, ["Neon|Fly|Ride"] = 3394.13, ["Mega"] = 15425.55, ["Mega|Ride"] = 16085.37, ["Mega|Fly|Ride"] = 14160.62}},
    ["rbxassetid://12480406935"] = {name = "Binturong", prices = {["default"] = 45.35, ["Ride"] = 52.5, ["Neon"] = 196.88, ["Neon|Fly|Ride"] = 531.13, ["Mega"] = 763.88, ["Mega|Ride"] = 654.94, ["Mega|Fly|Ride"] = 761.25}},
    ["rbxassetid://73245262062822"] = {name = "Prism Snake", prices = {["default"] = 2.1, ["Ride"] = 25.47, ["Fly|Ride"] = 131.25, ["Neon"] = 11.82, ["Neon|Ride"] = 69.4, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 229.74, ["Mega|Ride"] = 245.39, ["Mega|Fly|Ride"] = 274.98}},
    ["rbxassetid://113717425344888"] = {name = "Magpie", prices = {["default"] = 2.1, ["Fly"] = 111.57, ["Neon"] = 2.1, ["Neon|Fly"] = 60.17, ["Neon|Ride"] = 39.38, ["Mega"] = 24.75, ["Mega|Ride"] = 56.13, ["Mega|Fly|Ride"] = 142.35}},
    ["rbxassetid://10318105900"] = {name = "Purple Butterfly", prices = {["default"] = 99.86, ["Ride"] = 104.06, ["Neon"] = 664.05, ["Neon|Fly|Ride"] = 787.5, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 2323.12}},
    ["rbxassetid://95049698731940"] = {name = "Throwback Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15503941919"] = {name = "Arctic Hare", prices = {["default"] = 3.14, ["Neon"] = 12.75, ["Neon|Ride"] = 155.04, ["Neon|Fly|Ride"] = 318.68, ["Mega"] = 131.25, ["Mega|Ride"] = 166.69, ["Mega|Fly|Ride"] = 454.64}},
    ["rbxassetid://10274421272"] = {name = "Royal Corgi", prices = {["default"] = 94.32, ["Fly|Ride"] = 210, ["Neon"] = 567.25, ["Mega"] = 3017.44, ["Mega|Ride"] = 1813.24, ["Mega|Fly|Ride"] = 1784.56}},
    ["rbxassetid://13978968837"] = {name = "Bird of Paradise", prices = {["default"] = 3.94, ["Fly"] = 105, ["Ride"] = 31.5, ["Fly|Ride"] = 113.66, ["Neon"] = 27.17, ["Neon|Ride"] = 70.35, ["Neon|Fly|Ride"] = 224.45, ["Mega"] = 210, ["Mega|Ride"] = 283.63, ["Mega|Fly|Ride"] = 401.44}},
    ["rbxassetid://3261465850"] = {name = "Pink Cat", prices = {["default"] = 216.55, ["Fly"] = 277.62, ["Ride"] = 241.5, ["Fly|Ride"] = 305.81, ["Neon|Ride"] = 989.15, ["Neon|Fly|Ride"] = 813.1, ["Mega|Fly|Ride"] = 3397.52}},
    ["rbxassetid://8969010905"] = {name = "Red Fox", prices = {["default"] = 2.1, ["Fly"] = 21.25, ["Ride"] = 15.81, ["Fly|Ride"] = 78.62, ["Neon"] = 30.81, ["Neon|Ride"] = 31.5, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 212.1, ["Mega|Ride"] = 239.03, ["Mega|Fly|Ride"] = 337.32}},
    ["rbxassetid://3181728128"] = {name = "Red Panda", prices = {["default"] = 2.1, ["Fly"] = 18.38, ["Ride"] = 15.94, ["Fly|Ride"] = 27.57, ["Neon"] = 3.35, ["Neon|Fly"] = 37.19, ["Neon|Ride"] = 19.67, ["Neon|Fly|Ride"] = 59.03, ["Mega"] = 32.82, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 98.44}},
    ["rbxassetid://13077769577"] = {name = "Pelican", prices = {["default"] = 963.34, ["Fly"] = 1062.11, ["Ride"] = 947.48, ["Fly|Ride"] = 1104.6, ["Neon|Fly|Ride"] = 7574.44, ["Mega"] = 19281.35, ["Mega|Fly|Ride"] = 28326.51}},
    ["rbxassetid://115281603518501"] = {name = "DJ Snooze", prices = {["default"] = 5.24, ["Fly"] = 980.19, ["Ride"] = 53.82, ["Neon"] = 24.94, ["Neon|Ride"] = 92.56, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 104.99, ["Mega|Ride"] = 210.33, ["Mega|Fly|Ride"] = 390.09}},
    ["rbxassetid://111847888001946"] = {name = "Choco Penguin", prices = {["default"] = 3.94, ["Ride"] = 25.5, ["Fly|Ride"] = 91.88, ["Neon"] = 19.69, ["Neon|Fly"] = 112.61, ["Neon|Ride"] = 40.35, ["Neon|Fly|Ride"] = 133.88, ["Mega"] = 152.78, ["Mega|Ride"] = 136.5, ["Mega|Fly|Ride"] = 248.2}},
    ["rbxassetid://4621220487"] = {name = "Panda", prices = {["default"] = 32.82, ["Fly"] = 69.13, ["Ride"] = 36.75, ["Fly|Ride"] = 65.63, ["Neon"] = 637.35, ["Neon|Ride"] = 147.26, ["Neon|Fly|Ride"] = 142.35, ["Mega|Ride"] = 771.64, ["Mega|Fly|Ride"] = 564.36}},
    ["rbxassetid://12917347184"] = {name = "Flower Power Duckling", prices = {["default"] = 13.11, ["Fly"] = 46.28, ["Ride"] = 31.25, ["Fly|Ride"] = 68.25, ["Neon"] = 54.48, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 408.19, ["Mega"] = 236.25, ["Mega|Ride"] = 252.82, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://93775555430694"] = {name = "Pumpkin Friend", prices = {["default"] = 21, ["Ride"] = 69.57, ["Fly|Ride"] = 509.24, ["Neon"] = 77.53, ["Neon|Ride"] = 96.68, ["Neon|Fly|Ride"] = 142.35, ["Mega"] = 299.25, ["Mega|Ride"] = 313.37, ["Mega|Fly|Ride"] = 529.8}},
    ["rbxassetid://83317902236850"] = {name = "Kakapo", prices = {["default"] = 2.1, ["Ride"] = 98.44, ["Fly|Ride"] = 153.77, ["Neon"] = 2.1, ["Neon|Ride"] = 91.41, ["Neon|Fly|Ride"] = 127.49, ["Mega"] = 11.79, ["Mega|Ride"] = 111.56}},
    ["rbxassetid://5862774043"] = {name = "Ghost Bunny", prices = {["default"] = 31.5, ["Fly"] = 47.24, ["Ride"] = 37.52, ["Fly|Ride"] = 95.06, ["Neon"] = 201.12, ["Neon|Fly"] = 288.75, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 184.85, ["Mega"] = 3399.16, ["Mega|Fly|Ride"] = 1073.58}},
    ["rbxassetid://10639131895"] = {name = "Spider Crab", prices = {["default"] = 2.43, ["Fly"] = 750.72, ["Ride"] = 15.94, ["Fly|Ride"] = 98.44, ["Neon"] = 39.32, ["Neon|Ride"] = 83.92, ["Mega"] = 656.25, ["Mega|Fly|Ride"] = 496.08}},
    ["rbxassetid://10193736072"] = {name = "Red Crowned Crane", prices = {["default"] = 2.1, ["Fly"] = 36.12, ["Ride"] = 18.38, ["Fly|Ride"] = 57.38, ["Neon"] = 39.35, ["Neon|Ride"] = 64.32, ["Mega"] = 848.74, ["Mega|Ride"] = 184.85, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://13804047294"] = {name = "Arctic Tern", prices = {["default"] = 8.51, ["Ride"] = 61.69, ["Neon"] = 45.5, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 1062.25, ["Mega"] = 262.5, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://14883937353"] = {name = "Ghost Dog", prices = {["default"] = 17.36, ["Fly"] = 262.5, ["Ride"] = 53.11, ["Fly|Ride"] = 131.25, ["Neon"] = 91.88, ["Neon|Ride"] = 93.19, ["Neon|Fly|Ride"] = 308.9, ["Mega|Ride"] = 601.21, ["Mega|Fly|Ride"] = 529.19}},
    ["rbxassetid://103241919688695"] = {name = "2025 Birthday Butterfly", prices = {["default"] = 5.25, ["Fly"] = 65.63, ["Neon"] = 10.96, ["Neon|Ride"] = 78.75, ["Mega"] = 39.37, ["Mega|Fly|Ride"] = 424.91}},
    ["rbxassetid://86594144838863"] = {name = "Tree Frog", prices = {["default"] = 2.1, ["Ride"] = 15.91, ["Neon"] = 2.1, ["Neon|Fly"] = 71.18, ["Neon|Ride"] = 28.7, ["Neon|Fly|Ride"] = 206.1, ["Mega"] = 11.63, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://99048375832409"] = {name = "Shih Tzu", prices = {["default"] = 2.1, ["Fly"] = 34.72, ["Ride"] = 39.38, ["Fly|Ride"] = 138.84, ["Neon"] = 2.1, ["Neon|Ride"] = 23.39, ["Mega"] = 14.44, ["Mega|Ride"] = 35.88, ["Mega|Fly|Ride"] = 106.32}},
    ["rbxassetid://6998403122"] = {name = "Kirin", prices = {["default"] = 2.1, ["Fly"] = 27.35, ["Ride"] = 18.36, ["Fly|Ride"] = 59.07, ["Neon"] = 3.91, ["Neon|Fly"] = 142.35, ["Neon|Ride"] = 28.41, ["Neon|Fly|Ride"] = 117.91, ["Mega"] = 77.53, ["Mega|Ride"] = 104.12, ["Mega|Fly|Ride"] = 108.35}},
    ["rbxassetid://15930472964"] = {name = "Gila Monster", prices = {["default"] = 2.1, ["Ride"] = 16.93, ["Fly|Ride"] = 5205.87, ["Neon"] = 21.25, ["Mega"] = 138.65, ["Mega|Ride"] = 437.07}},
    ["rbxassetid://5721843144"] = {name = "Dilophosaurus", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 14.44, ["Fly|Ride"] = 49.91, ["Neon"] = 15.74, ["Neon|Fly"] = 77.53, ["Neon|Ride"] = 23.16, ["Neon|Fly|Ride"] = 84.41, ["Mega"] = 157.5, ["Mega|Ride"] = 141.75, ["Mega|Fly|Ride"] = 142.35}},
    ["rbxassetid://109520235810036"] = {name = "Mini Schnauzer", prices = {["default"] = 59.07, ["Ride"] = 118.06, ["Fly|Ride"] = 394.02, ["Neon"] = 140.22, ["Neon|Ride"] = 177.4, ["Neon|Fly|Ride"] = 492.19, ["Mega"] = 756.33, ["Mega|Ride"] = 654.94, ["Mega|Fly|Ride"] = 913.54}},
    ["rbxassetid://3181728229"] = {name = "Snow Cat", prices = {["default"] = 2.1, ["Fly"] = 23.6, ["Ride"] = 19.14, ["Fly|Ride"] = 45.94, ["Neon"] = 2.1, ["Neon|Fly"] = 21.26, ["Neon|Ride"] = 10.5, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 17.07, ["Mega|Ride"] = 36.54, ["Mega|Fly|Ride"] = 77.53}},
    ["rbxassetid://4506925747"] = {name = "Wolf", prices = {["default"] = 8.23, ["Fly"] = 31.24, ["Ride"] = 28.88, ["Fly|Ride"] = 63.71, ["Neon"] = 32.7, ["Neon|Fly"] = 59.07, ["Neon|Ride"] = 32.94, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 249.38, ["Mega|Ride"] = 263.08, ["Mega|Fly|Ride"] = 250.95}},
    ["rbxassetid://5862774473"] = {name = "Albino Bat", prices = {["default"] = 7.34, ["Fly"] = 42.5, ["Ride"] = 19.67, ["Fly|Ride"] = 65.63, ["Neon"] = 62.69, ["Neon|Ride"] = 54.73, ["Neon|Fly|Ride"] = 103.69, ["Mega"] = 397.29, ["Mega|Ride"] = 360.11, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://14978701751"] = {name = "Scarecrow", prices = {["default"] = 2.1, ["Fly"] = 140.38, ["Ride"] = 39.38, ["Neon"] = 7.8, ["Neon|Ride"] = 66.94, ["Mega"] = 283.63, ["Mega|Ride"] = 183.75}},
    ["rbxassetid://10235589000"] = {name = "Corgi", prices = {["default"] = 2.1, ["Fly"] = 23.15, ["Ride"] = 15.75, ["Fly|Ride"] = 35.32, ["Neon"] = 2.63, ["Neon|Fly"] = 60.9, ["Neon|Ride"] = 20.84, ["Neon|Fly|Ride"] = 57.75, ["Mega"] = 26.25, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 51.19, ["Mega|Fly|Ride"] = 126}},
    ["rbxassetid://103710623311342"] = {name = "Ghost Chick", prices = {["default"] = 2.1, ["Fly"] = 34.54, ["Ride"] = 23.15, ["Neon"] = 11.63, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 212.46, ["Mega"] = 87.39, ["Mega|Fly"] = 735, ["Mega|Ride"] = 141.75, ["Mega|Fly|Ride"] = 210.33}},
    ["rbxassetid://4440866423"] = {name = "Cow", prices = {["default"] = 1049.99, ["Ride"] = 1055.25, ["Fly|Ride"] = 1118.25, ["Neon"] = 2760.95, ["Neon|Ride"] = 2804.3, ["Neon|Fly|Ride"] = 2349.38, ["Mega|Fly|Ride"] = 7348.69}},
    ["rbxassetid://15093139154"] = {name = "Slime", prices = {["default"] = 49.88, ["Ride"] = 88.17, ["Fly|Ride"] = 240.64, ["Neon"] = 236.25, ["Neon|Ride"] = 253.36, ["Neon|Fly|Ride"] = 440.85, ["Mega"] = 1267.55, ["Mega|Ride"] = 2100, ["Mega|Fly|Ride"] = 1076.25}},
    ["rbxassetid://82170828935980"] = {name = "Dracula Fish", prices = {["default"] = 2.1, ["Fly"] = 62.98, ["Ride"] = 71.18, ["Neon"] = 4.54, ["Neon|Ride"] = 75.43, ["Neon|Fly|Ride"] = 315, ["Mega"] = 34.13, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 424.91}},
    ["rbxassetid://11109302289"] = {name = "Zombie Wolf", prices = {["default"] = 26.24, ["Ride"] = 42, ["Fly|Ride"] = 262.5, ["Neon"] = 121.63, ["Neon|Fly"] = 257.99, ["Neon|Ride"] = 183.75, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 849.8, ["Mega|Ride"] = 758.27, ["Mega|Fly|Ride"] = 861.35}},
    ["rbxassetid://15369729071"] = {name = "Nutcracker Squirrel", prices = {["default"] = 5.25, ["Ride"] = 28.5, ["Fly|Ride"] = 71.18, ["Neon"] = 48.88, ["Neon|Ride"] = 47.25, ["Neon|Fly|Ride"] = 155.04, ["Mega"] = 227.33, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 933.72}},
    ["rbxassetid://9800792849"] = {name = "Goat", prices = {["default"] = 249.38, ["Fly"] = 925.39, ["Ride"] = 249.38, ["Fly|Ride"] = 315, ["Neon"] = 1543.26, ["Neon|Ride"] = 1169.44, ["Neon|Fly|Ride"] = 1181.25, ["Mega|Ride"] = 4150.15, ["Mega|Fly|Ride"] = 3727.5}},
    ["rbxassetid://12509687499"] = {name = "Banded Palm Civet", prices = {["default"] = 2.1, ["Fly"] = 102.38, ["Ride"] = 31.87, ["Fly|Ride"] = 202.13, ["Neon"] = 11.7, ["Neon|Fly|Ride"] = 142.35, ["Mega"] = 113.67, ["Mega|Fly"] = 283.63, ["Mega|Fly|Ride"] = 424.91}},
    ["rbxassetid://10381386150"] = {name = "Rhino Beetle", prices = {["default"] = 2.1, ["Neon"] = 10.49, ["Neon|Ride"] = 140.22, ["Mega|Ride"] = 333.38}},
    ["rbxassetid://130734656883878"] = {name = "Merry Mistletroll", prices = {["default"] = 17.07, ["Ride"] = 69.57, ["Neon"] = 78.75, ["Neon|Ride"] = 177.19, ["Neon|Fly|Ride"] = 424.91, ["Mega"] = 702.72, ["Mega|Ride"] = 401.44, ["Mega|Fly|Ride"] = 669.22}},
    ["rbxassetid://15923337068"] = {name = "Oryx", prices = {["default"] = 2.1, ["Ride"] = 70.88, ["Neon"] = 20.2, ["Neon|Ride"] = 31.25, ["Mega"] = 227.33, ["Mega|Ride"] = 462.76, ["Mega|Fly|Ride"] = 326.12}},
    ["rbxassetid://6245080365"] = {name = "Ox", prices = {["default"] = 2.1, ["Fly"] = 15.81, ["Ride"] = 13.13, ["Fly|Ride"] = 28.69, ["Neon"] = 2.1, ["Neon|Fly"] = 29.58, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 38.06, ["Mega"] = 23.39, ["Mega|Ride"] = 40.38, ["Mega|Fly|Ride"] = 52.5}},
    ["rbxassetid://13810870050"] = {name = "African Wild Dog", prices = {["default"] = 4116, ["Ride"] = 4828.69, ["Fly|Ride"] = 4659.38, ["Neon"] = 31866.93, ["Neon|Fly|Ride"] = 17718.75, ["Mega|Fly|Ride"] = 56651.96}},
    ["rbxassetid://12596400214"] = {name = "Goldfish", prices = {["default"] = 8.72, ["Ride"] = 56.44, ["Neon"] = 127.49, ["Mega"] = 196.88, ["Mega|Ride"] = 252.82, ["Mega|Fly|Ride"] = 521.73}},
    ["rbxassetid://4736656915"] = {name = "Australian Kelpie", prices = {["default"] = 2.1, ["Fly"] = 23.63, ["Ride"] = 20.2, ["Fly|Ride"] = 52.5, ["Neon"] = 11.82, ["Neon|Fly"] = 46.29, ["Neon|Ride"] = 26.55, ["Neon|Fly|Ride"] = 71.18, ["Mega"] = 142.35, ["Mega|Ride"] = 127.49, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://3743711305"] = {name = "Crocodile", prices = {["default"] = 402.94, ["Fly"] = 665.96, ["Ride"] = 418.42, ["Fly|Ride"] = 518.7, ["Neon"] = 3281.25, ["Neon|Ride"] = 1299.78, ["Neon|Fly|Ride"] = 1261.56, ["Mega|Fly|Ride"] = 5503.32}},
    ["rbxassetid://74373220330198"] = {name = "Officer Gibbon", prices = {["default"] = 2.1, ["Ride"] = 39.38, ["Neon"] = 20.98, ["Neon|Ride"] = 291.38, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 86.63, ["Mega|Ride"] = 143.07, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://18508184138"] = {name = "Peregrine Falcon", prices = {["default"] = 2.1, ["Ride"] = 26.71, ["Neon"] = 41.44, ["Neon|Ride"] = 140.22, ["Neon|Fly|Ride"] = 277.67, ["Mega"] = 283.63, ["Mega|Ride"] = 360.94, ["Mega|Fly|Ride"] = 1156.86}},
    ["rbxassetid://92389214029179"] = {name = "Kaijunior", prices = {["default"] = 2.1, ["Ride"] = 39.35, ["Neon"] = 6.39, ["Neon|Ride"] = 34.12, ["Neon|Fly|Ride"] = 106.23, ["Mega"] = 48.57, ["Mega|Fly"] = 146.6, ["Mega|Ride"] = 77.44, ["Mega|Fly|Ride"] = 212.46}},
    ["rbxassetid://3409443986"] = {name = "Flamingo", prices = {["default"] = 637.88, ["Fly"] = 510.13, ["Ride"] = 654.94, ["Fly|Ride"] = 616.88, ["Neon|Ride"] = 3394.23, ["Neon|Fly|Ride"] = 2205, ["Mega|Fly|Ride"] = 8491.49}},
    ["rbxassetid://126933432685319"] = {name = "Cattuccino", prices = {["default"] = 3.14, ["Ride"] = 84.98, ["Neon"] = 24.94, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 138.84, ["Mega"] = 106.23, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://11631390464"] = {name = "Ermine", prices = {["default"] = 6.54, ["Fly"] = 142.34, ["Ride"] = 62.99, ["Fly|Ride"] = 142.35, ["Neon"] = 32.82, ["Neon|Ride"] = 66.94, ["Neon|Fly|Ride"] = 138.75, ["Mega"] = 198.19, ["Mega|Ride"] = 189.32, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://4708551221"] = {name = "Emu", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 17.36, ["Fly|Ride"] = 48.57, ["Neon"] = 11.7, ["Neon|Fly"] = 40.51, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 76.13, ["Mega"] = 65.63, ["Mega|Fly"] = 227.33, ["Mega|Ride"] = 143.07, ["Mega|Fly|Ride"] = 177.19}},
    ["rbxassetid://16088266364"] = {name = "Burning Bunny", prices = {["default"] = 16.68, ["Fly"] = 99.86, ["Ride"] = 34, ["Fly|Ride"] = 57.38, ["Neon"] = 16.09, ["Neon|Fly"] = 354.8, ["Neon|Ride"] = 106.23, ["Neon|Fly|Ride"] = 313.48, ["Mega"] = 391.13, ["Mega|Ride"] = 452.82, ["Mega|Fly|Ride"] = 708.52}},
    ["rbxassetid://80832101513100"] = {name = "2026 Birthday Butterfly", prices = {["default"] = 2.1, ["Fly|Ride"] = 262.5, ["Neon"] = 3.94, ["Neon|Fly|Ride"] = 317.62, ["Mega"] = 21, ["Mega|Ride"] = 71.18, ["Mega|Fly|Ride"] = 182.44}},
    ["rbxassetid://14639007389"] = {name = "Caterpillar", prices = {["default"] = 374.07, ["Ride"] = 400.32, ["Fly|Ride"] = 552.3, ["Neon"] = 2966.25, ["Neon|Fly|Ride"] = 2362.5, ["Mega|Ride"] = 9023.51, ["Mega|Fly|Ride"] = 7350}},
    ["rbxassetid://82920146813845"] = {name = "Little Lamb", prices = {["default"] = 2.1, ["Ride"] = 62.39, ["Fly|Ride"] = 131.25, ["Neon"] = 6.39, ["Neon|Ride"] = 71.73, ["Mega"] = 52.5, ["Mega|Ride"] = 138.84, ["Mega|Fly|Ride"] = 269.98}},
    ["rbxassetid://96424154406922"] = {name = "Crimson Cape", prices = {["default"] = 2.1, ["Ride"] = 18.52, ["Neon"] = 3.09, ["Neon|Fly"] = 113.67, ["Neon|Ride"] = 84.99, ["Mega"] = 28.88, ["Mega|Ride"] = 155.04, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://109008428989602"] = {name = "Pangolin", prices = {["default"] = 2.1, ["Ride"] = 29.98, ["Neon"] = 2.52, ["Neon|Ride"] = 18.38, ["Mega"] = 27.57, ["Mega|Fly"] = 104.12, ["Mega|Ride"] = 72.17, ["Mega|Fly|Ride"] = 229.69}},
    ["rbxassetid://16722909218"] = {name = "Floral Eggy", prices = {["default"] = 6.96, ["Ride"] = 26.25, ["Fly|Ride"] = 106.22, ["Neon"] = 10.63, ["Mega"] = 127.49, ["Mega|Ride"] = 121.11}},
    ["rbxassetid://76735046136809"] = {name = "Frostbite Cub", prices = {["default"] = 22.32, ["Ride"] = 57.37, ["Fly|Ride"] = 70.83, ["Neon"] = 87.94, ["Neon|Ride"] = 126, ["Neon|Fly|Ride"] = 99.87, ["Mega"] = 386.4, ["Mega|Ride"] = 456.75, ["Mega|Fly|Ride"] = 527.09}},
    ["rbxassetid://15684947715"] = {name = "Quokka", prices = {["default"] = 11.82, ["Ride"] = 98.44, ["Fly|Ride"] = 276.94, ["Neon"] = 85.32, ["Neon|Ride"] = 120.18, ["Neon|Fly|Ride"] = 190.32, ["Mega"] = 430.01, ["Mega|Ride"] = 462, ["Mega|Fly|Ride"] = 444.94}},
    ["rbxassetid://5721843001"] = {name = "Deinonychus", prices = {["default"] = 2.1, ["Fly"] = 28.69, ["Ride"] = 14.44, ["Fly|Ride"] = 31.5, ["Neon"] = 7.88, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 140.44, ["Mega|Ride"] = 210.33, ["Mega|Fly|Ride"] = 207.38}},
    ["rbxassetid://16999461770"] = {name = "Inmate Capuchin Monkey", prices = {["default"] = 10.5, ["Ride"] = 42.92, ["Neon"] = 156.19, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 190.32, ["Mega|Fly|Ride"] = 363.29}},
    ["rbxassetid://119664699815373"] = {name = "Frozen Penguin", prices = {["default"] = 2.1, ["Fly"] = 196.88, ["Ride"] = 15.79, ["Fly|Ride"] = 362.25, ["Neon"] = 7.23, ["Neon|Ride"] = 39.38, ["Mega"] = 52.5, ["Mega|Ride"] = 113.67, ["Mega|Fly|Ride"] = 424.91}},
    ["rbxassetid://5067924307"] = {name = "Business Monkey", prices = {["default"] = 14.44, ["Fly"] = 72.19, ["Ride"] = 19.69, ["Fly|Ride"] = 48.57, ["Neon"] = 99.75, ["Neon|Ride"] = 266.64, ["Neon|Fly|Ride"] = 210, ["Mega"] = 1050, ["Mega|Ride"] = 567.25, ["Mega|Fly|Ride"] = 693}},
    ["rbxassetid://126192643157832"] = {name = "Manta Ray", prices = {["default"] = 53.82, ["Fly"] = 874.13, ["Ride"] = 66.94, ["Fly|Ride"] = 142.34, ["Neon"] = 130.49, ["Mega"] = 377.11, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://4440866911"] = {name = "Silly Duck", prices = {["default"] = 45.68, ["Fly"] = 118.13, ["Ride"] = 77.52, ["Fly|Ride"] = 113.67, ["Neon"] = 196.88, ["Neon|Fly"] = 427.03, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 397.7, ["Mega|Ride"] = 1298.09, ["Mega|Fly|Ride"] = 1225.41}},
    ["rbxassetid://110544962124445"] = {name = "Cake Friend", prices = {["default"] = 41.96, ["Fly"] = 142.34, ["Ride"] = 102.38, ["Fly|Ride"] = 274.08, ["Neon"] = 131.25, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 813.68, ["Mega"] = 532.12, ["Mega|Ride"] = 550.26, ["Mega|Fly|Ride"] = 533.93}},
    ["rbxassetid://16127157068"] = {name = "Rice Cake Rabbit", prices = {["default"] = 20.67, ["Ride"] = 72.19, ["Neon"] = 99.75, ["Neon|Ride"] = 77.53, ["Neon|Fly|Ride"] = 485.63, ["Mega"] = 845.55, ["Mega|Ride"] = 459.37, ["Mega|Fly|Ride"] = 637.35}},
    ["rbxassetid://7734900613"] = {name = "Halloween Evil Dachshund", prices = {["default"] = 7.08, ["Fly"] = 55.08, ["Ride"] = 24.94, ["Fly|Ride"] = 84.99, ["Neon"] = 39.38, ["Neon|Fly"] = 420, ["Neon|Ride"] = 62.49, ["Neon|Fly|Ride"] = 142.35, ["Mega"] = 397.69, ["Mega|Ride"] = 339.76, ["Mega|Fly|Ride"] = 437.64}},
    ["rbxassetid://9664282145"] = {name = "Robot", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 15.74, ["Fly|Ride"] = 37.63, ["Neon"] = 2.63, ["Neon|Ride"] = 19.11, ["Neon|Fly|Ride"] = 57.38, ["Mega"] = 27.22, ["Mega|Fly"] = 142.35, ["Mega|Ride"] = 46.29, ["Mega|Fly|Ride"] = 126.42}},
    ["rbxassetid://3261465791"] = {name = "Pink Egg", prices = {["default"] = 1246.88}},
    ["rbxassetid://126725051633301"] = {name = "Headless Horse", prices = {["default"] = 24.44, ["Ride"] = 46.28, ["Fly|Ride"] = 84.99, ["Neon"] = 84, ["Neon|Ride"] = 61.62, ["Neon|Fly|Ride"] = 247.58, ["Mega"] = 422.58, ["Mega|Ride"] = 397.29, ["Mega|Fly|Ride"] = 600.34}},
    ["rbxassetid://88554799028713"] = {name = "Sneak Weasel", prices = {["default"] = 2.1, ["Ride"] = 28.91, ["Neon"] = 2.9, ["Neon|Ride"] = 112.61, ["Neon|Fly|Ride"] = 292.57, ["Mega"] = 22.32, ["Mega|Ride"] = 84, ["Mega|Fly|Ride"] = 291.38}},
    ["rbxassetid://14639008203"] = {name = "English Sheepdog", prices = {["default"] = 33.33, ["Ride"] = 59.07, ["Neon"] = 119.44, ["Neon|Ride"] = 127.49, ["Mega"] = 698.96, ["Mega|Ride"] = 742.43, ["Mega|Fly|Ride"] = 669.79}},
    ["rbxassetid://133131190079833"] = {name = "Oakee", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Mega"] = 21}},
    ["rbxassetid://79856043024325"] = {name = "Chestnut Glyptodon", prices = {["default"] = 2.1, ["Neon"] = 3.83, ["Mega"] = 14.44, ["Mega|Ride"] = 105.17, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://12720028898"] = {name = "Hare", prices = {["default"] = 110.24, ["Ride"] = 142.34, ["Fly|Ride"] = 473.71, ["Neon"] = 440.85, ["Neon|Ride"] = 423.87, ["Neon|Fly|Ride"] = 660.34, ["Mega|Ride"] = 2124.47, ["Mega|Fly|Ride"] = 1903.13}},
    ["rbxassetid://16897788024"] = {name = "Capuchin Monkey", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 18.38, ["Fly|Ride"] = 155.02, ["Neon"] = 6.57, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 99.87, ["Mega|Ride"] = 72.19, ["Mega|Fly|Ride"] = 229.07}},
    ["rbxassetid://121639546210522"] = {name = "Amber Butterfly", prices = {["default"] = 2.1, ["Fly"] = 31.87, ["Fly|Ride"] = 86.63, ["Neon"] = 5.25, ["Neon|Ride"] = 28.35, ["Neon|Fly|Ride"] = 106.23, ["Mega"] = 27.57, ["Mega|Ride"] = 114.19, ["Mega|Fly|Ride"] = 166.69}},
    ["rbxassetid://79005166120532"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 31.24, ["Neon"] = 2.1, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 32.82, ["Mega"] = 23.63, ["Mega|Ride"] = 74.65, ["Mega|Fly|Ride"] = 219.19}},
    ["rbxassetid://138741319376538"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 144.38, ["Ride"] = 91.88, ["Neon"] = 3.93, ["Neon|Ride"] = 65.63, ["Mega"] = 38.07, ["Mega|Ride"] = 65.88, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://133558151150234"] = {name = "Black Widow", prices = {["default"] = 26.24, ["Ride"] = 40.69, ["Fly|Ride"] = 617.78, ["Neon"] = 144.41, ["Neon|Ride"] = 406.88, ["Neon|Fly|Ride"] = 424.91, ["Mega|Ride"] = 977.82, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://122945704087152"] = {name = "Chilling Spider", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 14.44, ["Neon|Ride"] = 97.63, ["Mega"] = 180.69, ["Mega|Ride"] = 249.38, ["Mega|Fly|Ride"] = 308.9}},
    ["rbxassetid://1373237029"] = {name = "Big Head Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://2657668946"] = {name = "Cure All Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://1373237971"] = {name = "Grow Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4315743582"] = {name = "Honey Badger", prices = {["default"] = 375.77, ["Ride"] = 341.25, ["Fly|Ride"] = 552.38, ["Neon"] = 1274.69, ["Neon|Ride"] = 1558.31, ["Neon|Fly|Ride"] = 1405.69, ["Mega|Fly|Ride"] = 3726.19}},
    ["rbxassetid://1373208271"] = {name = "Hyperspeed Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4047157976"] = {name = "Fly Potion", prices = {["default"] = 74.82}},
    ["rbxassetid://3342628435"] = {name = "Ride Potion", prices = {["default"] = 42}},
    ["rbxassetid://1509389697"] = {name = "Adopt Me Boy Scooter", prices = {["default"] = 23.37}},
    ["rbxassetid://1509384540"] = {name = "Adopt Me Girl Scooter", prices = {["default"] = 22.04}},
    ["rbxassetid://1256627798"] = {name = "Adopt Me Snowboard 1", prices = {["default"] = 526.32}},
    ["rbxassetid://1256627585"] = {name = "Adopt Me Snowboard 2", prices = {["default"] = 157.2}},
    ["rbxassetid://2782643682"] = {name = "Axel", prices = {["default"] = 9.19}},
    ["rbxassetid://3009779146"] = {name = "Banana Car", prices = {["default"] = 2.1}},
    ["rbxassetid://1306904296"] = {name = "Bathtub", prices = {["default"] = 219.19}},
    ["rbxassetid://1307341557"] = {name = "Bethink Skateboard", prices = {["default"] = 19.93}},
    ["rbxassetid://908269395"] = {name = "Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://1509319125"] = {name = "Black Scooter", prices = {["default"] = 36.75}},
    ["rbxassetid://1306898658"] = {name = "Black Skateboard", prices = {["default"] = 6.55}},
    ["rbxassetid://1256625297"] = {name = "Black Snowboard", prices = {["default"] = 6.55}},
    ["rbxassetid://1266478264"] = {name = "Blue Neon Snowboard", prices = {["default"] = 144.38}},
    ["rbxassetid://4800244517"] = {name = "Blue Rider", prices = {["default"] = 2.1}},
    ["rbxassetid://1509318734"] = {name = "Blue Scooter", prices = {["default"] = 3.72}},
    ["rbxassetid://1306898360"] = {name = "Blue Skateboard", prices = {["default"] = 5.24}},
    ["rbxassetid://1256625905"] = {name = "Blue Snowboard", prices = {["default"] = 6.39}},
    ["rbxassetid://7165481985"] = {name = "Bubble Car", prices = {["default"] = 3.93}},
    ["rbxassetid://12115176522"] = {name = "Toxic Barrel", prices = {["default"] = 10.16}},
    ["rbxassetid://2657667116"] = {name = "Bunny Carriage", prices = {["default"] = 698.24}},
    ["rbxassetid://6475610034"] = {name = "Butterfly Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264167"] = {name = "Camper Van", prices = {["default"] = 2.1}},
    ["rbxassetid://2758237053"] = {name = "Car", prices = {["default"] = 2.1}},
    ["rbxassetid://14465252948"] = {name = "Super Jetpack", prices = {["default"] = 685.86}},
    ["rbxassetid://4754697599"] = {name = "Choo Choo Train", prices = {["default"] = 11.54}},
    ["rbxassetid://2408035766"] = {name = "Cloud", prices = {["default"] = 1179.94}},
    ["rbxassetid://5057099424"] = {name = "Clown Car", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099515"] = {name = "Clown Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2860616529"] = {name = "Convertible", prices = {["default"] = 85.32}},
    ["rbxassetid://4470750671"] = {name = "Cookie Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8203695278"] = {name = "Snowmobile", prices = {["default"] = 7.71}},
    ["rbxassetid://8243269978"] = {name = "Zamboni", prices = {["default"] = 2.1}},
    ["rbxassetid://1509385561"] = {name = "Cupcake Scooter", prices = {["default"] = 30.85}},
    ["rbxassetid://4822522305"] = {name = "Daisy Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8517689681"] = {name = "Landsailer", prices = {["default"] = 2.1}},
    ["rbxassetid://8566306089"] = {name = "Trireme", prices = {["default"] = 2.1}},
    ["rbxassetid://6504033614"] = {name = "Dino Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://1512774745"] = {name = "Doge Scooter", prices = {["default"] = 22.32}},
    ["rbxassetid://1307341942"] = {name = "Doge Skateboard", prices = {["default"] = 52.5}},
    ["rbxassetid://3486906742"] = {name = "Dogmobile", prices = {["default"] = 39.38}},
    ["rbxassetid://2880427418"] = {name = "Donut Cycle", prices = {["default"] = 34.13}},
    ["rbxassetid://3486907843"] = {name = "Donut Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2782643731"] = {name = "Douglas", prices = {["default"] = 6.56}},
    ["rbxassetid://1509391407"] = {name = "Duck Scooter", prices = {["default"] = 65.63}},
    ["rbxassetid://9291032374"] = {name = "Egg Delivery Machine", prices = {["default"] = 4.99}},
    ["rbxassetid://1509377123"] = {name = "Emoji Scooter", prices = {["default"] = 31.87}},
    ["rbxassetid://9973767611"] = {name = "Harvest Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://9973768669"] = {name = "Tractor", prices = {["default"] = 2.63}},
    ["rbxassetid://1307341332"] = {name = "Fidget Skateboard", prices = {["default"] = 19.69}},
    ["rbxassetid://1306904101"] = {name = "Fissy Skateboard", prices = {["default"] = 27.06}},
    ["rbxassetid://4823285384"] = {name = "Flower Wagon", prices = {["default"] = 2.1}},
    ["rbxassetid://7475653998"] = {name = "Fossil Paw Helicopter", prices = {["default"] = 2.49}},
    ["rbxassetid://9406027381"] = {name = "Starter Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://6475609765"] = {name = "Futuristic Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291832"] = {name = "Ghost Vehicle", prices = {["default"] = 1558.12}},
    ["rbxassetid://10905638416"] = {name = "Ancient Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760422"] = {name = "Bat Face Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://10919870588"] = {name = "Dapper Friend Carrier", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760559"] = {name = "Dirt Bike Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10905207734"] = {name = "Soapy Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9037078630"] = {name = "Horse And Carriage", prices = {["default"] = 266.83}},
    ["rbxassetid://10913434990"] = {name = "Unstable Triangle Car", prices = {["default"] = 5.25}},
    ["rbxassetid://8979306571"] = {name = "Wizard Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1512770654"] = {name = "Glass Scooter", prices = {["default"] = 6.57}},
    ["rbxassetid://1306903971"] = {name = "Glass Skateboard", prices = {["default"] = 7.27}},
    ["rbxassetid://1256627375"] = {name = "Glass Snowboard", prices = {["default"] = 57.37}},
    ["rbxassetid://1064481531"] = {name = "GoKart", prices = {["default"] = 179.73}},
    ["rbxassetid://1509326491"] = {name = "Gold Scooter", prices = {["default"] = 7.85}},
    ["rbxassetid://1306902802"] = {name = "Gold Skateboard", prices = {["default"] = 18.38}},
    ["rbxassetid://12519249137"] = {name = "Bumper Car", prices = {["default"] = 2.1}},
    ["rbxassetid://12519249424"] = {name = "Circus Ball Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265134428"] = {name = "Green Neon Snowboard", prices = {["default"] = 11566.05}},
    ["rbxassetid://7839195952"] = {name = "Halloween Black Ponycycle", prices = {["default"] = 17.07}},
    ["rbxassetid://11119263404"] = {name = "Headless Horseman's Biplane", prices = {["default"] = 4.91}},
    ["rbxassetid://10920073281"] = {name = "Throwing Knife Target", prices = {["default"] = 2.1}},
    ["rbxassetid://10920073157"] = {name = "Shadow Rider", prices = {["default"] = 27.71}},
    ["rbxassetid://11125166616"] = {name = "Unicorn Zombie Ponycycle", prices = {["default"] = 9.19}},
    ["rbxassetid://2848331544"] = {name = "Heart Hoverboard", prices = {["default"] = 3.93}},
    ["rbxassetid://2657670919"] = {name = "Horse Cycle", prices = {["default"] = 106.55}},
    ["rbxassetid://3163531592"] = {name = "Traveling House", prices = {["default"] = 23.81}},
    ["rbxassetid://4382798606"] = {name = "Hoverboard", prices = {["default"] = 10.98}},
    ["rbxassetid://6475613264"] = {name = "Hovercar", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807001"] = {name = "Human Bubble", prices = {["default"] = 2.1}},
    ["rbxassetid://4588192578"] = {name = "Ice Cream Truck", prices = {["default"] = 15.18}},
    ["rbxassetid://4470749585"] = {name = "Ice Queen Sleigh", prices = {["default"] = 2.1}},
    ["rbxassetid://1509333762"] = {name = "Ice Scooter", prices = {["default"] = 13}},
    ["rbxassetid://6504033516"] = {name = "Imagination Box", prices = {["default"] = 3.93}},
    ["rbxassetid://10619155042"] = {name = "Street Racer", prices = {["default"] = 12.74}},
    ["rbxassetid://2749267159"] = {name = "Limo", prices = {["default"] = 2.1}},
    ["rbxassetid://8665606953"] = {name = "Dragon Train", prices = {["default"] = 118.11}},
    ["rbxassetid://11758583286"] = {name = "Crescent Moon Car", prices = {["default"] = 370.17}},
    ["rbxassetid://6276452323"] = {name = "Lunar Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://7165482478"] = {name = "Magical Girl Car", prices = {["default"] = 7.39}},
    ["rbxassetid://7368045552"] = {name = "Magical Princess Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1306902978"] = {name = "Melon Skateboard", prices = {["default"] = 67.3}},
    ["rbxassetid://3009779540"] = {name = "Monocycle", prices = {["default"] = 48.85}},
    ["rbxassetid://1512742703"] = {name = "Mono-Moped", prices = {["default"] = 63}},
    ["rbxassetid://2758236960"] = {name = "Moped", prices = {["default"] = 23.16}},
    ["rbxassetid://2758237011"] = {name = "Motorcycle", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264226"] = {name = "Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://1509342852"] = {name = "Neon Black Scooter", prices = {["default"] = 18507.5}},
    ["rbxassetid://1306911569"] = {name = "Neon Black Skateboard", prices = {["default"] = 62.34}},
    ["rbxassetid://1509338320"] = {name = "Neon Blue Scooter", prices = {["default"] = 27.57}},
    ["rbxassetid://1306907175"] = {name = "Neon Blue Skateboard", prices = {["default"] = 69.57}},
    ["rbxassetid://1509342200"] = {name = "Neon Green Scooter", prices = {["default"] = 26.24}},
    ["rbxassetid://1306907671"] = {name = "Neon Green Skateboard", prices = {["default"] = 27.26}},
    ["rbxassetid://1509338451"] = {name = "Neon Orange Scooter", prices = {["default"] = 26.23}},
    ["rbxassetid://1306907450"] = {name = "Neon Orange Skateboard", prices = {["default"] = 70.11}},
    ["rbxassetid://1509339156"] = {name = "Neon Pink Scooter", prices = {["default"] = 61.56}},
    ["rbxassetid://1306911771"] = {name = "Neon Pink Skateboard", prices = {["default"] = 59.01}},
    ["rbxassetid://1509341495"] = {name = "Neon Red Scooter", prices = {["default"] = 28.87}},
    ["rbxassetid://1306907886"] = {name = "Neon Red Skateboard", prices = {["default"] = 51.19}},
    ["rbxassetid://1256625563"] = {name = "Orange Neon Snowboard", prices = {["default"] = 63.4}},
    ["rbxassetid://1509340494"] = {name = "Neon White Scooter", prices = {["default"] = 59.06}},
    ["rbxassetid://1309919907"] = {name = "Neon White Skateboard", prices = {["default"] = 134.8}},
    ["rbxassetid://2860616613"] = {name = "Offroader", prices = {["default"] = 2.1}},
    ["rbxassetid://1265130049"] = {name = "Pink Neon Snowboard", prices = {["default"] = 5197.5}},
    ["rbxassetid://1509329807"] = {name = "Pink Scooter", prices = {["default"] = 6.67}},
    ["rbxassetid://1306898507"] = {name = "Pink Skateboard", prices = {["default"] = 5.24}},
    ["rbxassetid://4361545125"] = {name = "Pizza Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://7368040075"] = {name = "Plant Powered Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9837424665"] = {name = "Rainbow Trail Magic Carpet", prices = {["default"] = 2.63}},
    ["rbxassetid://2854601262"] = {name = "Prince Carriage", prices = {["default"] = 6.38}},
    ["rbxassetid://2854601314"] = {name = "Princess Carriage", prices = {["default"] = 36.12}},
    ["rbxassetid://4115248893"] = {name = "Pumpkin Carriage", prices = {["default"] = 36.15}},
    ["rbxassetid://7475654312"] = {name = "Racing Monoplane", prices = {["default"] = 2.1}},
    ["rbxassetid://10967874847"] = {name = "Galleon", prices = {["default"] = 3.21}},
    ["rbxassetid://10967808228"] = {name = "Old Sail Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992442"] = {name = "RGB Monster Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992324"] = {name = "RGB UFO", prices = {["default"] = 2.1}},
    ["rbxassetid://5882026006"] = {name = "Ribcage Carriage", prices = {["default"] = 6.35}},
    ["rbxassetid://1265128894"] = {name = "Roblox Snowboard", prices = {["default"] = 590.63}},
    ["rbxassetid://4797807111"] = {name = "Rocket Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://7368052482"] = {name = "Rocket Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://1257419042"] = {name = "Rocket Sled", prices = {["default"] = 1047.25}},
    ["rbxassetid://4564588042"] = {name = "Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601162"] = {name = "Royal Carriage", prices = {["default"] = 17.36}},
    ["rbxassetid://13741294258"] = {name = "Giant Cheetah Mount", prices = {["default"] = 720.57}},
    ["rbxassetid://4470749525"] = {name = "Santa's Sleigh", prices = {["default"] = 15.74}},
    ["rbxassetid://4470749209"] = {name = "Sled", prices = {["default"] = 2.1}},
    ["rbxassetid://9342853829"] = {name = "Snow Plow", prices = {["default"] = 2.63}},
    ["rbxassetid://9343367876"] = {name = "Tundra Exploration Machine", prices = {["default"] = 2.1}},
    ["rbxassetid://1265142495"] = {name = "Snow Snowboard", prices = {["default"] = 183.75}},
    ["rbxassetid://7165482648"] = {name = "Speedboat", prices = {["default"] = 2.1}},
    ["rbxassetid://12719600101"] = {name = "Daisymobile", prices = {["default"] = 39.38}},
    ["rbxassetid://12792507038"] = {name = "Flower Truck", prices = {["default"] = 112.88}},
    ["rbxassetid://12917527253"] = {name = "Rabbit Helicopter", prices = {["default"] = 26.25}},
    ["rbxassetid://12996592079"] = {name = "Rose Petal Carriage", prices = {["default"] = 154.68}},
    ["rbxassetid://12996592010"] = {name = "Royal Crown Carriage", prices = {["default"] = 13.13}},
    ["rbxassetid://6504033423"] = {name = "Squirrel Car", prices = {["default"] = 2.1}},
    ["rbxassetid://6798176757"] = {name = "Standard Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://6797010981"] = {name = "Standard Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10224002323"] = {name = "Emperor's Chariot", prices = {["default"] = 10.5}},
    ["rbxassetid://10202931873"] = {name = "Orchid Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://10202932215"] = {name = "Hovercraft", prices = {["default"] = 2.1}},
    ["rbxassetid://10224209770"] = {name = "Planetary Core Car", prices = {["default"] = 2.1}},
    ["rbxassetid://10203332627"] = {name = "Medieval Wagon", prices = {["default"] = 2.1}},
    ["rbxassetid://13607580379"] = {name = "Beach Buggy", prices = {["default"] = 3.94}},
    ["rbxassetid://13683681091"] = {name = "Beachgoer", prices = {["default"] = 4.87}},
    ["rbxassetid://13683679951"] = {name = "Crabby Cruiser", prices = {["default"] = 656.25}},
    ["rbxassetid://3579315827"] = {name = "Surfboard", prices = {["default"] = 2.1}},
    ["rbxassetid://3186425945"] = {name = "SUV", prices = {["default"] = 2.1}},
    ["rbxassetid://1614139188"] = {name = "Multi-Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8727492188"] = {name = "Black Cab", prices = {["default"] = 3.94}},
    ["rbxassetid://8727477150"] = {name = "Yellow Taxi Cab", prices = {["default"] = 11.82}},
    ["rbxassetid://2783002443"] = {name = "Tiffany", prices = {["default"] = 23.39}},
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
    ["rbxassetid://1265135075"] = {name = "White Neon Snowboard", prices = {["default"] = 328.13}},
    ["rbxassetid://1509328859"] = {name = "White Scooter", prices = {["default"] = 6.57}},
    ["rbxassetid://1306898856"] = {name = "White Skateboard", prices = {["default"] = 7.71}},
    ["rbxassetid://1256624956"] = {name = "White Snowboard", prices = {["default"] = 6.57}},
    ["rbxassetid://7165482807"] = {name = "Wing Trunk Car", prices = {["default"] = 10.75}},
    ["rbxassetid://8080952782"] = {name = "Festive Deliveries Present Truck", prices = {["default"] = 21}},
    ["rbxassetid://8190703270"] = {name = "Festive Deliveries Sleigh", prices = {["default"] = 9.18}},
    ["rbxassetid://7975097837"] = {name = "Festive Ice Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://8190703329"] = {name = "Toy Rescue Helicopter", prices = {["default"] = 4.65}},
    ["rbxassetid://11697121962"] = {name = "Candy Snowmobile", prices = {["default"] = 10.76}},
    ["rbxassetid://11574949668"] = {name = "Giant Snowball", prices = {["default"] = 10.5}},
    ["rbxassetid://11764928443"] = {name = "Gingerbread Sleigh", prices = {["default"] = 89.25}},
    ["rbxassetid://11706055135"] = {name = "Husky Sled", prices = {["default"] = 31.46}},
    ["rbxassetid://11466900358"] = {name = "Icebreaker Ship", prices = {["default"] = 2.1}},
    ["rbxassetid://11768005537"] = {name = "Ice Plane", prices = {["default"] = 9.19}},
    ["rbxassetid://11706157454"] = {name = "Snowblower Toboggan", prices = {["default"] = 4.73}},
    ["rbxassetid://11582939967"] = {name = "Strawberry Shortcake Skates", prices = {["default"] = 4.19}},
    ["rbxassetid://11582928541"] = {name = "Strawberry Shortcake Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807321"] = {name = "Witch's Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1509321524"] = {name = "Wood Scooter", prices = {["default"] = 5.87}},
    ["rbxassetid://1306899055"] = {name = "Wood Skateboard", prices = {["default"] = 8.51}},
    ["rbxassetid://4361544852"] = {name = "Airplane Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4797806115"] = {name = "Angelic Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671618"] = {name = "Anna Rattle", prices = {["default"] = 3.93}},
    ["rbxassetid://4712355837"] = {name = "Astro Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4115251996"] = {name = "Axe Rattle", prices = {["default"] = 196.88}},
    ["rbxassetid://2657667102"] = {name = "Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779116"] = {name = "Balloons", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779170"] = {name = "Banana Plush", prices = {["default"] = 3.94}},
    ["rbxassetid://3009779233"] = {name = "Banana Pogo", prices = {["default"] = 2.63}},
    ["rbxassetid://4115248143"] = {name = "Banjo", prices = {["default"] = 5.92}},
    ["rbxassetid://4470749845"] = {name = "Bauble Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468615"] = {name = "Briefcase Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907018"] = {name = "Bubblegum Machine Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046064"] = {name = "Bunny Plush", prices = {["default"] = 5.64}},
    ["rbxassetid://4470749083"] = {name = "Candle", prices = {["default"] = 2.24}},
    ["rbxassetid://6710107927"] = {name = "Candy Cannon", prices = {["default"] = 6924.92}},
    ["rbxassetid://3082046250"] = {name = "Carrot Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035756"] = {name = "Cat Plush", prices = {["default"] = 142.34}},
    ["rbxassetid://3009779289"] = {name = "Caticorn Rattle", prices = {["default"] = 3.21}},
    ["rbxassetid://3082046215"] = {name = "Chocolate Bunny Balloon", prices = {["default"] = 3.94}},
    ["rbxassetid://1257271764"] = {name = "Christmas Cat Rattle", prices = {["default"] = 6.39}},
    ["rbxassetid://1257273388"] = {name = "Christmas Doge Rattle", prices = {["default"] = 20.67}},
    ["rbxassetid://4470749153"] = {name = "Cookie Dough Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://10979219546"] = {name = "Cotton Candy Stand", prices = {["default"] = 5.25}},
    ["rbxassetid://4115248463"] = {name = "Creepy Balloon", prices = {["default"] = 13.07}},
    ["rbxassetid://2408035767"] = {name = "Croc Plush", prices = {["default"] = 4.56}},
    ["rbxassetid://4115248599"] = {name = "Crossbow Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468734"] = {name = "Cymbal Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://4822522594"] = {name = "Dandelion Propeller", prices = {["default"] = 5.25}},
    ["rbxassetid://4797806584"] = {name = "Didgeridoo", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779323"] = {name = "Donut Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3454109877"] = {name = "Donut Throw Toy", prices = {["default"] = 39.37}},
    ["rbxassetid://3486907555"] = {name = "Dragon Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779349"] = {name = "Duck Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046102"] = {name = "Easter Bunny Plush", prices = {["default"] = 8.13}},
    ["rbxassetid://1555803323"] = {name = "Egg Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051109"] = {name = "Elephant Plush", prices = {["default"] = 3.46}},
    ["rbxassetid://4470750254"] = {name = "Elf Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://2657668953"] = {name = "Elf Rattle", prices = {["default"] = 6.38}},
    ["rbxassetid://5882028408"] = {name = "Eyeball Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035763"] = {name = "Fancy Balloon", prices = {["default"] = 3.93}},
    ["rbxassetid://2408052395"] = {name = "Fancy Umbrella", prices = {["default"] = 6.57}},
    ["rbxassetid://3009779377"] = {name = "Flower Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291815"] = {name = "Flying Broomstick", prices = {["default"] = 4248.42}},
    ["rbxassetid://3454109803"] = {name = "Football Throw Toy", prices = {["default"] = 210}},
    ["rbxassetid://7368042855"] = {name = "Galaxy Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749638"] = {name = "Gift Throw Toy", prices = {["default"] = 2.55}},
    ["rbxassetid://1310513344"] = {name = "Glider", prices = {["default"] = 45.94}},
    ["rbxassetid://6936627177"] = {name = "Golden Maned Unicorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3142180004"] = {name = "Grappling Hook", prices = {["default"] = 2.49}},
    ["rbxassetid://3486907282"] = {name = "Griffin Propeller", prices = {["default"] = 2.63}},
    ["rbxassetid://1419098937"] = {name = "Heart Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://1419099271"] = {name = "Heart Plushie", prices = {["default"] = 3.82}},
    ["rbxassetid://2848331436"] = {name = "Heart Rattle", prices = {["default"] = 52.5}},
    ["rbxassetid://2657670910"] = {name = "Horse Plush", prices = {["default"] = 2.6}},
    ["rbxassetid://3818347838"] = {name = "Hotdog Stand", prices = {["default"] = 4.55}},
    ["rbxassetid://1555807694"] = {name = "Hugging Egg", prices = {["default"] = 127.47}},
    ["rbxassetid://4470749277"] = {name = "Ice Club Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779419"] = {name = "Ice Cream Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4361546643"] = {name = "Ice Cream Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749342"] = {name = "Ice Pick Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052390"] = {name = "Inflatable Sword", prices = {["default"] = 6.57}},
    ["rbxassetid://3486908136"] = {name = "Kangaroo Pogo", prices = {["default"] = 3.94}},
    ["rbxassetid://4822522509"] = {name = "Lavender Bundle", prices = {["default"] = 2.61}},
    ["rbxassetid://3523677453"] = {name = "Lemonade Stand", prices = {["default"] = 2.63}},
    ["rbxassetid://6475613071"] = {name = "Lime Slice Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051107"] = {name = "Llama Plush", prices = {["default"] = 14.44}},
    ["rbxassetid://4661940658"] = {name = "Magic House Door", prices = {["default"] = 22.78}},
    ["rbxassetid://3009779472"] = {name = "Marsh Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779496"] = {name = "Marsh Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099190"] = {name = "Monkey Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099046"] = {name = "Monkey Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670913"] = {name = "Noob Balloon", prices = {["default"] = 3.94}},
    ["rbxassetid://3009779607"] = {name = "Octopus Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749788"] = {name = "Ornament Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670921"] = {name = "Phoenix Plush", prices = {["default"] = 13.34}},
    ["rbxassetid://7368034465"] = {name = "Pink Cat Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544972"] = {name = "Plunger Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051114"] = {name = "Puppy Plush", prices = {["default"] = 7.87}},
    ["rbxassetid://3082046011"] = {name = "Rabbit Rattle", prices = {["default"] = 4.26}},
    ["rbxassetid://2408055079"] = {name = "Rainbow Wand", prices = {["default"] = 4.6}},
    ["rbxassetid://4470749750"] = {name = "Reindeer Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779583"] = {name = "Rocket Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749474"] = {name = "Santa Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750189"] = {name = "Santa Rattle", prices = {["default"] = 2.86}},
    ["rbxassetid://5061468835"] = {name = "Scroll Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://6475612857"] = {name = "Shuttle Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5882028350"] = {name = "Skull Drum", prices = {["default"] = 21.25}},
    ["rbxassetid://4470749413"] = {name = "Sleigh Bells Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://6059308940"] = {name = "Snowball Launcher", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671626"] = {name = "Snowman Plush", prices = {["default"] = 5.25}},
    ["rbxassetid://4470749691"] = {name = "Snowman Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750120"] = {name = "Sock Chew Toy", prices = {["default"] = 2.63}},
    ["rbxassetid://2408052387"] = {name = "Squid Plush", prices = {["default"] = 4.26}},
    ["rbxassetid://5061468930"] = {name = "Staff Ingredient", prices = {["default"] = 24.91}},
    ["rbxassetid://6768659222"] = {name = "Standard Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055085"] = {name = "Starpower Wand", prices = {["default"] = 15.94}},
    ["rbxassetid://3009779638"] = {name = "Telescope Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4710374217"] = {name = "Tennis Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4464390422"] = {name = "Turkey Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://3977264097"] = {name = "Unicorn Leash", prices = {["default"] = 5.25}},
    ["rbxassetid://3570154347"] = {name = "Unicorn Plush", prices = {["default"] = 237.83}},
    ["rbxassetid://2408055086"] = {name = "Wooden Pogo", prices = {["default"] = 2.71}},
    ["rbxassetid://4155284126"] = {name = "Zombie Buffalo Plush", prices = {["default"] = 155.02}},
    ["rbxassetid://4880426741"] = {name = "Adventurer's Hood", prices = {["default"] = 2.63}},
    ["rbxassetid://4880426585"] = {name = "Adventurer's Sword", prices = {["default"] = 3.94}},
    ["rbxassetid://5726048254"] = {name = "Amber Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973461"] = {name = "Angel Wings", prices = {["default"] = 1274.54}},
    ["rbxassetid://6380734633"] = {name = "Antenna", prices = {["default"] = 2.1}},
    ["rbxassetid://4849972567"] = {name = "Aviators", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973554"] = {name = "Bat Wings", prices = {["default"] = 9.59}},
    ["rbxassetid://6380843886"] = {name = "Bee Hive", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734557"] = {name = "Bee Wings", prices = {["default"] = 3.93}},
    ["rbxassetid://4849973352"] = {name = "Beret", prices = {["default"] = 2.1}},
    ["rbxassetid://5881347869"] = {name = "Bewitched Hat", prices = {["default"] = 4.04}},
    ["rbxassetid://5415514537"] = {name = "Black 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415514707"] = {name = "Black Boots", prices = {["default"] = 37.17}},
    ["rbxassetid://5415514845"] = {name = "Black Cozy Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515017"] = {name = "Black Designer Backpack", prices = {["default"] = 6.57}},
    ["rbxassetid://4849975075"] = {name = "Black Fedora", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515284"] = {name = "Black Hightops", prices = {["default"] = 11.7}},
    ["rbxassetid://5415515507"] = {name = "Black Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426690"] = {name = "Black Scarf", prices = {["default"] = 26.25}},
    ["rbxassetid://5415515653"] = {name = "Black Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5444594385"] = {name = "Blue Butterfly Wings", prices = {["default"] = 11.81}},
    ["rbxassetid://4849980085"] = {name = "Blue Cat Ear Headphones", prices = {["default"] = 15.74}},
    ["rbxassetid://5415515800"] = {name = "Blue Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048365"] = {name = "Bone Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426624"] = {name = "Briefcase", prices = {["default"] = 2.1}},
    ["rbxassetid://6706595341"] = {name = "Bunny Ear Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975457"] = {name = "Buttoned Ushanka", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978837"] = {name = "Buzz Off! Skateboard", prices = {["default"] = 17.36}},
    ["rbxassetid://5415516304"] = {name = "Cassette", prices = {["default"] = 3.86}},
    ["rbxassetid://4849975557"] = {name = "Chef Hat", prices = {["default"] = 18.41}},
    ["rbxassetid://6380734302"] = {name = "Cherry Earrings", prices = {["default"] = 7.77}},
    ["rbxassetid://6706591422"] = {name = "Chick Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://6706592723"] = {name = "Chick Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975633"] = {name = "Chicken Hat", prices = {["default"] = 15.75}},
    ["rbxassetid://4849972658"] = {name = "Clout Goggles", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975702"] = {name = "Conductor Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4936545219"] = {name = "Cutlass", prices = {["default"] = 3.78}},
    ["rbxassetid://4849972740"] = {name = "Cyborg Shades", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037745"] = {name = "Daisy Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7601648534"] = {name = "Eco Blue Reusable Bottle Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542826699"] = {name = "Eco Blue Solar Panel Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810947"] = {name = "Eco Brown Branch Headphones", prices = {["default"] = 12.76}},
    ["rbxassetid://7542815049"] = {name = "Eco Brown Hiking Backpack", prices = {["default"] = 12.84}},
    ["rbxassetid://7542816175"] = {name = "Eco Green Leaf Afro", prices = {["default"] = 2.1}},
    ["rbxassetid://7542816369"] = {name = "Eco Green Leaf Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810810"] = {name = "Eco Orange Leaf Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542820583"] = {name = "Eco Orange Maple Cape", prices = {["default"] = 6.39}},
    ["rbxassetid://7542810709"] = {name = "Eco Orange Maple Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542817978"] = {name = "Eco Orange Maple Leaf Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://7542823324"] = {name = "Eco Orange Pumpkin Eyepatch", prices = {["default"] = 10.49}},
    ["rbxassetid://7542824283"] = {name = "Eco Orange Pumpkin Pie Wings", prices = {["default"] = 37.17}},
    ["rbxassetid://7542813412"] = {name = "Eco Red Cranberry Branch Wings", prices = {["default"] = 141.75}},
    ["rbxassetid://7542821672"] = {name = "Eco Red Mushroom Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://6706593596"] = {name = "Egg Barrette", prices = {["default"] = 2.1}},
    ["rbxassetid://6706594347"] = {name = "Egg Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4850383048"] = {name = "Elf Hat", prices = {["default"] = 59.07}},
    ["rbxassetid://4849976006"] = {name = "Explorer Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495463"] = {name = "Eyepatch", prices = {["default"] = 20.2}},
    ["rbxassetid://6060998776"] = {name = "Festive Tree Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278462"] = {name = "Firey Aura", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979365"] = {name = "First Aid Bag", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976218"] = {name = "Flamenco Hat", prices = {["default"] = 11.82}},
    ["rbxassetid://6437127230"] = {name = "Flower Collar", prices = {["default"] = 2.92}},
    ["rbxassetid://6380734218"] = {name = "Flower Crown", prices = {["default"] = 6.56}},
    ["rbxassetid://5415517076"] = {name = "Flowery Hair Bow", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048455"] = {name = "Forgotten Flower", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734014"] = {name = "Froggy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://6060998635"] = {name = "Fur Boots", prices = {["default"] = 7.88}},
    ["rbxassetid://5415517473"] = {name = "Gold Chain", prices = {["default"] = 65.72}},
    ["rbxassetid://5415517604"] = {name = "Gold Circle Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://5415517745"] = {name = "Gold Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979471"] = {name = "Golden Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730894"] = {name = "Goth Shoes", prices = {["default"] = 90.85}},
    ["rbxassetid://4849976420"] = {name = "Green Lotus", prices = {["default"] = 18.52}},
    ["rbxassetid://7368039312"] = {name = "Growing Flower Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4489907389"] = {name = "Halo", prices = {["default"] = 1101.4}},
    ["rbxassetid://5444594659"] = {name = "Handheld", prices = {["default"] = 4.64}},
    ["rbxassetid://4849976512"] = {name = "Head Chef", prices = {["default"] = 181.13}},
    ["rbxassetid://5067924536"] = {name = "Head Tie", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037642"] = {name = "Headband", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979572"] = {name = "Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521592"] = {name = "Hoop Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991420"] = {name = "Ice Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991330"] = {name = "Ice Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991245"] = {name = "Ice Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973617"] = {name = "Jade Moth Wings", prices = {["default"] = 5.92}},
    ["rbxassetid://4849979214"] = {name = "Jeff's Nametag", prices = {["default"] = 50.87}},
    ["rbxassetid://5415517859"] = {name = "Jetpack", prices = {["default"] = 2.63}},
    ["rbxassetid://5067924626"] = {name = "Kitsune Mask", prices = {["default"] = 4.65}},
    ["rbxassetid://4849973992"] = {name = "Lavender Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730364"] = {name = "Leaf Wings", prices = {["default"] = 3.87}},
    ["rbxassetid://6380730271"] = {name = "Leprechaun Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278902"] = {name = "Luggage", prices = {["default"] = 2.1}},
    ["rbxassetid://5067924890"] = {name = "Monkey King Crown", prices = {["default"] = 35.05}},
    ["rbxassetid://4849977086"] = {name = "Monocle", prices = {["default"] = 11.58}},
    ["rbxassetid://4849979887"] = {name = "Moon Tome", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976759"] = {name = "Morion", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048545"] = {name = "Nautilus Shell Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976912"] = {name = "Ninja Headband", prices = {["default"] = 3.94}},
    ["rbxassetid://6404037449"] = {name = "Orange Backpack", prices = {["default"] = 6.57}},
    ["rbxassetid://6380727237"] = {name = "Orange Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977244"] = {name = "Party Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://5415523249"] = {name = "Pearl Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727177"] = {name = "Picnic Basket", prices = {["default"] = 2.63}},
    ["rbxassetid://5415518324"] = {name = "Pink 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518474"] = {name = "Pink Boots", prices = {["default"] = 11.82}},
    ["rbxassetid://5444594884"] = {name = "Pink Butterfly Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979637"] = {name = "Pink Cat Ear Headphones", prices = {["default"] = 47.25}},
    ["rbxassetid://5415518613"] = {name = "Pink Designer Backpack", prices = {["default"] = 3.83}},
    ["rbxassetid://4849972826"] = {name = "Pink Heart Glasses", prices = {["default"] = 51.55}},
    ["rbxassetid://5457768184"] = {name = "Pink Hightops", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518811"] = {name = "Pink Instant Camera", prices = {["default"] = 3.52}},
    ["rbxassetid://4849977427"] = {name = "Pink Lotus", prices = {["default"] = 2.1}},
    ["rbxassetid://5415520296"] = {name = "Pink Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977514"] = {name = "Pirate Hat", prices = {["default"] = 2.63}},
    ["rbxassetid://5444711861"] = {name = "Platinum Tiara", prices = {["default"] = 59.07}},
    ["rbxassetid://4849977607"] = {name = "Propeller Hat", prices = {["default"] = 89.25}},
    ["rbxassetid://4849972928"] = {name = "Purple Heart Glasses", prices = {["default"] = 2.63}},
    ["rbxassetid://6380727007"] = {name = "Purple Masquerade Mask", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977695"] = {name = "Purple Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037362"] = {name = "Rain Boots", prices = {["default"] = 35.44}},
    ["rbxassetid://5415520831"] = {name = "Rain Hat", prices = {["default"] = 2.63}},
    ["rbxassetid://7498079214"] = {name = "RB Battles Trophy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977830"] = {name = "Red Beanie", prices = {["default"] = 2.1}},
    ["rbxassetid://6380847814"] = {name = "Red Masquerade Mask", prices = {["default"] = 2.1}},
    ["rbxassetid://5415520972"] = {name = "Red Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521183"] = {name = "Red Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973276"] = {name = "Reindeer Antlers", prices = {["default"] = 5.25}},
    ["rbxassetid://4933495361"] = {name = "Respectful Mustache", prices = {["default"] = 49.24}},
    ["rbxassetid://8151013513"] = {name = "RGB Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978102"] = {name = "Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978200"] = {name = "Sailor Cap", prices = {["default"] = 66.5}},
    ["rbxassetid://4850382817"] = {name = "Santa Hat", prices = {["default"] = 274.04}},
    ["rbxassetid://5881348094"] = {name = "Scythe", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278537"] = {name = "Shadow Aura", prices = {["default"] = 38.88}},
    ["rbxassetid://4849980009"] = {name = "Shadow Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973681"] = {name = "Shadow Wings", prices = {["default"] = 91.88}},
    ["rbxassetid://4849972466"] = {name = "Shark Fin", prices = {["default"] = 2.9}},
    ["rbxassetid://4849973100"] = {name = "Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521379"] = {name = "Silver Chain", prices = {["default"] = 7.6}},
    ["rbxassetid://4849974099"] = {name = "Skeleton Shell", prices = {["default"] = 2.63}},
    ["rbxassetid://4849974434"] = {name = "Spike Collar", prices = {["default"] = 14.38}},
    ["rbxassetid://6380723429"] = {name = "Strawberry Hat", prices = {["default"] = 94.84}},
    ["rbxassetid://4849975162"] = {name = "Sun Tome", prices = {["default"] = 7.86}},
    ["rbxassetid://4849976090"] = {name = "Sushi Skateboard", prices = {["default"] = 13.13}},
    ["rbxassetid://4849976985"] = {name = "Turtle Shell", prices = {["default"] = 3.92}},
    ["rbxassetid://4849978035"] = {name = "Watermelon Backpack", prices = {["default"] = 3.94}},
    ["rbxassetid://5415522308"] = {name = "White Designer Backpack", prices = {["default"] = 6.13}},
    ["rbxassetid://5415522533"] = {name = "White Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979019"] = {name = "Windup Key", prices = {["default"] = 9.18}},
    ["rbxassetid://4849977314"] = {name = "Witch Hat", prices = {["default"] = 4.08}},
    ["rbxassetid://4849978608"] = {name = "Wizard Hat", prices = {["default"] = 3.84}},
    ["rbxassetid://5415522859"] = {name = "Yellow Designer Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://5415522973"] = {name = "Yellow Instant Camera", prices = {["default"] = 5.25}},
    ["rbxassetid://5415523115"] = {name = "Yellow Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277758"] = {name = "Airplane Stroller", prices = {["default"] = 30.98}},
    ["rbxassetid://2657667120"] = {name = "Baby Basket Stroller", prices = {["default"] = 39.35}},
    ["rbxassetid://2761277454"] = {name = "Balloon Stroller", prices = {["default"] = 3.94}},
    ["rbxassetid://3009779202"] = {name = "Banana Stroller", prices = {["default"] = 6.38}},
    ["rbxassetid://3082046286"] = {name = "Bunny Stroller", prices = {["default"] = 39.9}},
    ["rbxassetid://3009779260"] = {name = "Cannon Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3269748269"] = {name = "Car Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6475616233"] = {name = "Catapult Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248341"] = {name = "Cauldron Stroller", prices = {["default"] = 5.24}},
    ["rbxassetid://4361544460"] = {name = "Crate Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3486905775"] = {name = "Dog House Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1408016951"] = {name = "Double Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1406692267"] = {name = "Droplet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277656"] = {name = "Duck Stroller", prices = {["default"] = 38.66}},
    ["rbxassetid://3082046174"] = {name = "Easter Egg Stroller", prices = {["default"] = 41.43}},
    ["rbxassetid://2761277703"] = {name = "Egg Stroller", prices = {["default"] = 1515.94}},
    ["rbxassetid://4822522123"] = {name = "Flower Stroller", prices = {["default"] = 6.56}},
    ["rbxassetid://3009779395"] = {name = "French Fries Stroller", prices = {["default"] = 6.57}},
    ["rbxassetid://3082046130"] = {name = "Half Egg Stroller", prices = {["default"] = 42.5}},
    ["rbxassetid://3486906113"] = {name = "Hatched Egg Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2848462165"] = {name = "Heart Stroller", prices = {["default"] = 262.5}},
    ["rbxassetid://6475613319"] = {name = "High Heel Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6967530077"] = {name = "Hover Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670917"] = {name = "Ice Cream Stroller", prices = {["default"] = 26.25}},
    ["rbxassetid://3486906383"] = {name = "Kangaroo Stroller", prices = {["default"] = 8.97}},
    ["rbxassetid://7368046225"] = {name = "Lunar Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936630605"] = {name = "Magic Carpet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936629525"] = {name = "Magic Moon Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6309085791"] = {name = "Palanquin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936631399"] = {name = "Pelican Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670918"] = {name = "Pizza Stroller", prices = {["default"] = 10.33}},
    ["rbxassetid://3009779443"] = {name = "Popsicle Stroller", prices = {["default"] = 9.83}},
    ["rbxassetid://6936628317"] = {name = "Princess Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://5882036757"] = {name = "Pumpkin Stroller", prices = {["default"] = 4.65}},
    ["rbxassetid://2408052388"] = {name = "Quad Stroller", prices = {["default"] = 206.77}},
    ["rbxassetid://2408035750"] = {name = "Race Car Stroller", prices = {["default"] = 59.07}},
    ["rbxassetid://6710108407"] = {name = "Rainbow Stroller", prices = {["default"] = 52.5}},
    ["rbxassetid://4470748252"] = {name = "Reindeer Stroller", prices = {["default"] = 6.02}},
    ["rbxassetid://8526099597"] = {name = "RGB Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2981204560"] = {name = "Rocket Ship Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://13986982302"] = {name = "Shopping Cart Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936628967"] = {name = "Teacup Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2982964426"] = {name = "Throne Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671637"] = {name = "Trike Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544584"] = {name = "Triple Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277803"] = {name = "Unicorn Stroller", prices = {["default"] = 81.36}},
    ["rbxassetid://2466291803"] = {name = "Vampire Stroller", prices = {["default"] = 112.18}},
    ["rbxassetid://3066606234"] = {name = "Wheelbarrow Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://113061955717247"] = {name = "Admin Abuse Box", prices = {["default"] = 2.1}},
    ["rbxassetid://5888839551"] = {name = "Bat Box", prices = {["default"] = 42}},
    ["rbxassetid://4510471983"] = {name = "Golden Gift", prices = {["default"] = 997.5}},
    ["rbxassetid://5057100696"] = {name = "Monkey Box", prices = {["default"] = 192.18}},
    ["rbxassetid://6240246974"] = {name = "Ox Box", prices = {["default"] = 8.33}},
    ["rbxassetid://4621220017"] = {name = "Rat Box", prices = {["default"] = 637.28}},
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