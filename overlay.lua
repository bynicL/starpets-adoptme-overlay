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
    ["rbxassetid://137637490639925"] = {name = "Royal Mistletroll", prices = {["default"] = 733.69, ["Fly"] = 991.78, ["Ride"] = 759.24, ["Fly|Ride"] = 643.13, ["Neon"] = 3281.25, ["Neon|Ride"] = 2832.3, ["Neon|Fly|Ride"] = 2362.5, ["Mega|Fly|Ride"] = 9628.95}},
    ["rbxassetid://140355753768438"] = {name = "Moonbeam Peacock", prices = {["default"] = 301.59, ["Fly"] = 503.81, ["Ride"] = 424.76, ["Fly|Ride"] = 476.55, ["Neon|Ride"] = 2231.25, ["Neon|Fly|Ride"] = 1699.18}},
    ["rbxassetid://18117855573"] = {name = "Balloon Unicorn", prices = {["default"] = 7078.29, ["Ride"] = 5865.57, ["Fly|Ride"] = 6185.48, ["Neon"] = 26192.58, ["Neon|Fly|Ride"] = 22312.5, ["Mega|Fly|Ride"] = 63718.48}},
    ["rbxassetid://75782719698946"] = {name = "Red Dutch Guinea Pig", prices = {["default"] = 142.3, ["Ride"] = 170.63, ["Fly|Ride"] = 223.13, ["Neon"] = 773.91, ["Neon|Ride"] = 1018.06, ["Neon|Fly|Ride"] = 1133.14, ["Mega|Fly|Ride"] = 5426.71}},
    ["rbxassetid://5067924142"] = {name = "Albino Monkey", prices = {["default"] = 523.68, ["Fly"] = 665.79, ["Ride"] = 498.75, ["Fly|Ride"] = 559.23, ["Neon|Ride"] = 2128.22, ["Neon|Fly|Ride"] = 1378.13, ["Mega|Fly|Ride"] = 4711.88}},
    ["rbxassetid://108312620331321"] = {name = "Villain Gibbon", prices = {["default"] = 8.61, ["Ride"] = 41.26, ["Fly|Ride"] = 92.35, ["Neon"] = 33.06, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 147.62, ["Mega"] = 212.41, ["Mega|Ride"] = 216.66, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://17255958862"] = {name = "Alicorn", prices = {["default"] = 2.1, ["Fly"] = 40.69, ["Ride"] = 20.5, ["Fly|Ride"] = 57.08, ["Neon"] = 14.44, ["Neon|Fly"] = 135.92, ["Neon|Ride"] = 41.53, ["Neon|Fly|Ride"] = 103.37, ["Mega"] = 118.13, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 142.33, ["Mega|Fly|Ride"] = 257.75}},
    ["rbxassetid://90170598608675"] = {name = "Moonbeam Butterfly", prices = {["default"] = 120.64, ["Ride"] = 142.3, ["Fly|Ride"] = 184.78, ["Neon"] = 563.72, ["Neon|Fly"] = 849.39, ["Neon|Ride"] = 283.57, ["Neon|Fly|Ride"] = 623.18, ["Mega"] = 1857.09, ["Mega|Ride"] = 1911.57, ["Mega|Fly|Ride"] = 2123.97}},
    ["rbxassetid://7126722445"] = {name = "Goldhorn", prices = {["default"] = 24.92, ["Fly"] = 106.16, ["Ride"] = 34.12, ["Fly|Ride"] = 95.92, ["Neon"] = 212.63, ["Neon|Ride"] = 182.32, ["Neon|Fly|Ride"] = 236.78, ["Mega"] = 2100, ["Mega|Ride"] = 632.96, ["Mega|Fly|Ride"] = 675.74}},
    ["rbxassetid://13186021971"] = {name = "Cuddly Candle", prices = {["default"] = 17, ["Fly"] = 31.87, ["Ride"] = 26.7, ["Fly|Ride"] = 59.51, ["Neon"] = 132.33, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 155.07, ["Mega|Ride"] = 703.04, ["Mega|Fly|Ride"] = 517.37}},
    ["rbxassetid://14146196672"] = {name = "Gargoyle", prices = {["default"] = 21.15, ["Fly"] = 58.94, ["Ride"] = 46.03, ["Fly|Ride"] = 59.07, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 229.4, ["Mega|Ride"] = 944.1, ["Mega|Fly|Ride"] = 840}},
    ["rbxassetid://129762233626342"] = {name = "Royal Moon Egg", prices = {["default"] = 64.32}},
    ["rbxassetid://89693546199400"] = {name = "Cupid Dragon", prices = {["default"] = 262.5, ["Fly"] = 424.76, ["Ride"] = 288.75, ["Fly|Ride"] = 315, ["Neon|Ride"] = 985.69, ["Neon|Fly|Ride"] = 945, ["Mega|Fly|Ride"] = 4008.38}},
    ["rbxassetid://8665606875"] = {name = "Dancing Dragon", prices = {["default"] = 104.98, ["Fly"] = 142.3, ["Ride"] = 89.25, ["Fly|Ride"] = 134.61, ["Neon|Fly|Ride"] = 470.72, ["Mega|Fly|Ride"] = 2046.44}},
    ["rbxassetid://110411427278536"] = {name = "Huntsman Robin", prices = {["default"] = 2.1, ["Ride"] = 53.38, ["Fly|Ride"] = 90.57, ["Neon"] = 16.2, ["Neon|Ride"] = 57.37, ["Neon|Fly|Ride"] = 80.73, ["Mega"] = 108.94, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 423.74}},
    ["rbxassetid://10925517718"] = {name = "Lava Dragon", prices = {["default"] = 123.37, ["Fly"] = 124.69, ["Ride"] = 123.38, ["Fly|Ride"] = 170.63, ["Neon"] = 623.25, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 472.5, ["Mega|Fly|Ride"] = 1967.44}},
    ["rbxassetid://4797806482"] = {name = "Diamond Griffin", prices = {["default"] = 2.63, ["Fly"] = 21.74, ["Ride"] = 15.16, ["Fly|Ride"] = 36.75, ["Neon"] = 17.03, ["Neon|Fly"] = 106.18, ["Neon|Ride"] = 37.19, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 142.32, ["Mega|Ride"] = 326.82, ["Mega|Fly|Ride"] = 255.94}},
    ["rbxassetid://122648024705835"] = {name = "Scarebear", prices = {["default"] = 19.67, ["Fly"] = 140.44, ["Ride"] = 52.5, ["Fly|Ride"] = 109.44, ["Neon"] = 112.2, ["Neon|Ride"] = 183.75, ["Neon|Fly|Ride"] = 308.44, ["Mega"] = 1048.09, ["Mega|Ride"] = 646.77, ["Mega|Fly|Ride"] = 898.19}},
    ["rbxassetid://13104102169"] = {name = "Danger Egg", prices = {["default"] = 32.68}},
    ["rbxassetid://133163961974577"] = {name = "2D Doggy", prices = {["default"] = 48.57, ["Ride"] = 97.71, ["Fly|Ride"] = 424.76, ["Neon"] = 368.43, ["Neon|Ride"] = 328.13, ["Mega"] = 1416.69, ["Mega|Fly|Ride"] = 3095.51}},
    ["rbxassetid://126071806166898"] = {name = "Evil Chick", prices = {["default"] = 7.88, ["Fly"] = 42.49, ["Ride"] = 23.62, ["Fly|Ride"] = 140.01, ["Neon"] = 62.99, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 85.89, ["Neon|Fly|Ride"] = 127.37, ["Mega"] = 2349.11, ["Mega|Ride"] = 454.54, ["Mega|Fly|Ride"] = 619.81}},
    ["rbxassetid://5721843247"] = {name = "Dodo", prices = {["default"] = 31.48, ["Fly"] = 99.75, ["Ride"] = 51.06, ["Fly|Ride"] = 97.47, ["Neon"] = 203.89, ["Neon|Ride"] = 177.19, ["Neon|Fly|Ride"] = 234.93, ["Mega"] = 1681.32, ["Mega|Fly|Ride"] = 793.28}},
    ["rbxassetid://119640582603552"] = {name = "Violet Butterfly", prices = {["default"] = 40.65, ["Ride"] = 65.54, ["Fly|Ride"] = 196.88, ["Neon"] = 210, ["Neon|Ride"] = 254.77, ["Neon|Fly|Ride"] = 341.25, ["Mega"] = 1936.01, ["Mega|Ride"] = 1054.23, ["Mega|Fly|Ride"] = 1273}},
    ["rbxassetid://16088264958"] = {name = "Volcanic Rhino", prices = {["default"] = 26.25, ["Ride"] = 31.38, ["Fly|Ride"] = 124.04, ["Neon"] = 171.4, ["Neon|Ride"] = 234.71, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 708.36, ["Mega|Ride"] = 708.01, ["Mega|Fly|Ride"] = 694.55}},
    ["rbxassetid://75251818654427"] = {name = "Apple Owl", prices = {["default"] = 31.49, ["Fly"] = 54.16, ["Ride"] = 39.38, ["Fly|Ride"] = 98.44, ["Neon"] = 301.59, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 315, ["Mega"] = 1133.14, ["Mega|Ride"] = 3185.94}},
    ["rbxassetid://3181727433"] = {name = "Dragon", prices = {["default"] = 4.93, ["Fly"] = 16.79, ["Ride"] = 20.16, ["Fly|Ride"] = 43.62, ["Neon"] = 21, ["Neon|Fly"] = 49.88, ["Neon|Ride"] = 30.48, ["Neon|Fly|Ride"] = 81.38, ["Mega"] = 114.11, ["Mega|Fly"] = 169.93, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 206.38}},
    ["rbxassetid://121496682360324"] = {name = "Sugar Axolotl", prices = {["default"] = 255.94, ["Fly"] = 346.18, ["Ride"] = 292.69, ["Fly|Ride"] = 358.4, ["Neon|Ride"] = 1238.45, ["Neon|Fly|Ride"] = 1416.19, ["Mega"] = 10478.51, ["Mega|Fly|Ride"] = 5304.58}},
    ["rbxassetid://11694854226"] = {name = "Shetland Pony Light Brown", prices = {["default"] = 10.96, ["Ride"] = 25.49, ["Fly|Ride"] = 135.94, ["Neon"] = 241.05, ["Neon|Ride"] = 139.3, ["Mega"] = 708.36, ["Mega|Ride"] = 482.15, ["Mega|Fly|Ride"] = 637.2}},
    ["rbxassetid://4797806957"] = {name = "Golden Unicorn", prices = {["default"] = 4.25, ["Fly"] = 31.35, ["Ride"] = 19.67, ["Fly|Ride"] = 32.82, ["Neon"] = 40.37, ["Neon|Fly"] = 89.25, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 93.5, ["Mega"] = 321.8, ["Mega|Ride"] = 928.55, ["Mega|Fly|Ride"] = 283.57}},
    ["rbxassetid://110822620060051"] = {name = "Frost Phoenix", prices = {["default"] = 46.44, ["Fly"] = 72.19, ["Ride"] = 99.75, ["Fly|Ride"] = 127.39, ["Neon"] = 371.46, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 262.38, ["Mega"] = 1289.26, ["Mega|Ride"] = 3095.51, ["Mega|Fly|Ride"] = 1242.26}},
    ["rbxassetid://13894724323"] = {name = "Billy Goat", prices = {["default"] = 9.98, ["Ride"] = 27.55, ["Fly|Ride"] = 115.39, ["Neon"] = 63.73, ["Neon|Ride"] = 92.69, ["Neon|Fly|Ride"] = 207.38, ["Mega"] = 656.25, ["Mega|Fly|Ride"] = 495.95}},
    ["rbxassetid://123037843357105"] = {name = "Glormy Leo", prices = {["default"] = 162.75, ["Ride"] = 210, ["Fly|Ride"] = 265.13, ["Neon"] = 774.24, ["Neon|Ride"] = 637.2, ["Neon|Fly|Ride"] = 701.75, ["Mega"] = 6371.87, ["Mega|Fly|Ride"] = 2493.75}},
    ["rbxassetid://12479078933"] = {name = "Southeast Asia Egg", prices = {["default"] = 28.82}},
    ["rbxassetid://122739780018633"] = {name = "Quetzalcoatl", prices = {["default"] = 3.93, ["Fly"] = 18.38, ["Ride"] = 17.07, ["Fly|Ride"] = 46.68, ["Neon"] = 15.75, ["Neon|Fly"] = 39.35, ["Neon|Ride"] = 42.49, ["Neon|Fly|Ride"] = 212.41, ["Mega"] = 157.4, ["Mega|Fly"] = 224.33, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 382.33}},
    ["rbxassetid://70953296065239"] = {name = "Frostbite Bear", prices = {["default"] = 374.06, ["Ride"] = 456.75, ["Fly|Ride"] = 513.58, ["Neon"] = 1983.55, ["Neon|Ride"] = 2393.71, ["Neon|Fly|Ride"] = 1942.5, ["Mega"] = 12318.92, ["Mega|Ride"] = 52229.92, ["Mega|Fly|Ride"] = 9409.53}},
    ["rbxassetid://14978701948"] = {name = "Scarecrow Crow", prices = {["default"] = 8.5, ["Ride"] = 26.22, ["Fly|Ride"] = 65.63, ["Neon"] = 36.11, ["Neon|Ride"] = 59.21, ["Neon|Fly|Ride"] = 210, ["Mega"] = 526.32, ["Mega|Fly"] = 1084.08, ["Mega|Ride"] = 509.77, ["Mega|Fly|Ride"] = 665.87}},
    ["rbxassetid://11191341630"] = {name = "Jousting Horse", prices = {["default"] = 104.99, ["Ride"] = 106.32, ["Fly|Ride"] = 155.56, ["Neon"] = 590.63, ["Neon|Ride"] = 490.88, ["Neon|Fly|Ride"] = 615.96, ["Mega|Ride"] = 6074.25, ["Mega|Fly|Ride"] = 2476.87}},
    ["rbxassetid://76801905892592"] = {name = "Royal Aztec Egg", prices = {["default"] = 32.66}},
    ["rbxassetid://98801943598121"] = {name = "Priceless Shrimp", prices = {["default"] = 13.12, ["Ride"] = 40.69, ["Fly|Ride"] = 262.5, ["Neon"] = 147.58, ["Neon|Ride"] = 227.28, ["Neon|Fly|Ride"] = 472.5, ["Mega"] = 547.84, ["Mega|Ride"] = 619.81, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://95214789806437"] = {name = "Aztec Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://18515755354"] = {name = "Cheetah", prices = {["default"] = 136.89, ["Ride"] = 131.25, ["Fly|Ride"] = 241.05, ["Neon"] = 563.06, ["Neon|Ride"] = 446.25, ["Neon|Fly|Ride"] = 523.95, ["Mega|Fly|Ride"] = 1837.5}},
    ["rbxassetid://18117855114"] = {name = "Corn Doggo", prices = {["default"] = 98.44, ["Fly"] = 184.78, ["Ride"] = 124.69, ["Fly|Ride"] = 134.7, ["Neon"] = 393.74, ["Neon|Ride"] = 308.43, ["Neon|Fly|Ride"] = 302.6, ["Mega"] = 1699.18, ["Mega|Ride"] = 1529.26, ["Mega|Fly|Ride"] = 1468.69}},
    ["rbxassetid://8972175010"] = {name = "Woodland Egg", prices = {["default"] = 46.12}},
    ["rbxassetid://3710823011"] = {name = "Golden Penguin", prices = {["default"] = 53.08, ["Fly"] = 59.46, ["Ride"] = 45.61, ["Fly|Ride"] = 139.1, ["Neon|Ride"] = 354.58, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 4247.91, ["Mega|Fly|Ride"] = 1132.07}},
    ["rbxassetid://136490701345923"] = {name = "Glormy Crab", prices = {["default"] = 4.6, ["Fly"] = 99.84, ["Ride"] = 44.26, ["Fly|Ride"] = 131.25, ["Neon"] = 22.28, ["Neon|Ride"] = 116.05, ["Neon|Fly|Ride"] = 227.28, ["Mega"] = 121.09, ["Mega|Fly"] = 379.55, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://14782580581"] = {name = "Vampire Dragon", prices = {["default"] = 339.56, ["Fly"] = 397.15, ["Ride"] = 297.93, ["Fly|Ride"] = 304.5, ["Neon|Ride"] = 1230.84, ["Neon|Fly|Ride"] = 925.32, ["Mega|Fly|Ride"] = 4319.06}},
    ["rbxassetid://88405494856204"] = {name = "Solaris", prices = {["default"] = 49.66, ["Fly"] = 74.54, ["Ride"] = 62.66, ["Fly|Ride"] = 127.32, ["Neon"] = 283.53, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 356.08, ["Mega|Fly|Ride"] = 1399.7}},
    ["rbxassetid://84468510887759"] = {name = "Orchid Butterfly", prices = {["default"] = 3018.74, ["Ride"] = 3150, ["Fly|Ride"] = 3084.38, ["Neon"] = 15477.77, ["Neon|Fly|Ride"] = 13273.63}},
    ["rbxassetid://11109286837"] = {name = "Lava Wolf", prices = {["default"] = 28.67, ["Fly"] = 57.23, ["Ride"] = 42.49, ["Fly|Ride"] = 81.38, ["Neon"] = 155.5, ["Neon|Ride"] = 212.41, ["Neon|Fly|Ride"] = 344.1, ["Mega"] = 1911.57, ["Mega|Ride"] = 1034.38, ["Mega|Fly|Ride"] = 916.13}},
    ["rbxassetid://12403863809"] = {name = "Albino Gorilla", prices = {["default"] = 80.53, ["Ride"] = 90.57, ["Fly|Ride"] = 91.88, ["Neon"] = 309.9, ["Neon|Ride"] = 296.63, ["Neon|Fly|Ride"] = 526.96, ["Mega"] = 6371.87, ["Mega|Ride"] = 1857.09, ["Mega|Fly|Ride"] = 1857.09}},
    ["rbxassetid://6060988121"] = {name = "Snow Owl", prices = {["default"] = 15.75, ["Fly"] = 57.32, ["Ride"] = 45.29, ["Fly|Ride"] = 98.44, ["Neon"] = 206, ["Neon|Fly"] = 276.07, ["Neon|Ride"] = 132.57, ["Neon|Fly|Ride"] = 202.34, ["Mega"] = 708.36, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://112630556645658"] = {name = "Moon Egg", prices = {["default"] = 8.81}},
    ["rbxassetid://10357473556"] = {name = "Golden Chow-Chow", prices = {["default"] = 42.49, ["Ride"] = 42, ["Fly|Ride"] = 105, ["Neon"] = 196.88, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 495.95, ["Mega|Fly|Ride"] = 1244.65}},
    ["rbxassetid://5721843384"] = {name = "Fossil Egg", prices = {["default"] = 31.47}},
    ["rbxassetid://92775688228060"] = {name = "Papa Moose", prices = {["default"] = 263.5, ["Ride"] = 234.4, ["Fly|Ride"] = 341.24, ["Neon|Fly|Ride"] = 1231.9, ["Mega|Fly|Ride"] = 5947.07}},
    ["rbxassetid://12479991588"] = {name = "Frost Unicorn", prices = {["default"] = 656.25, ["Ride"] = 597.19, ["Fly|Ride"] = 699.77, ["Neon|Ride"] = 2832.3, ["Neon|Fly|Ride"] = 2263.08, ["Mega"] = 10619.76, ["Mega|Fly|Ride"] = 6431.25}},
    ["rbxassetid://9661880325"] = {name = "Zodiac Minion Egg", prices = {["default"] = 6.13}},
    ["rbxassetid://7126719832"] = {name = "Phoenix", prices = {["default"] = 21.15, ["Fly"] = 39.32, ["Ride"] = 33.66, ["Fly|Ride"] = 59.07, ["Neon"] = 190.98, ["Neon|Fly"] = 241.02, ["Neon|Ride"] = 156.13, ["Neon|Fly|Ride"] = 173.2, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 695.63}},
    ["rbxassetid://119386690822810"] = {name = "Royal Fairytale Egg", prices = {["default"] = 11.97}},
    ["rbxassetid://4440866299"] = {name = "Crow", prices = {["default"] = 4734.79, ["Fly"] = 6371.09, ["Ride"] = 5389.12, ["Fly|Ride"] = 4461.18, ["Neon|Fly|Ride"] = 9187.49, ["Mega|Fly|Ride"] = 40473.57}},
    ["rbxassetid://4797806531"] = {name = "Diamond Unicorn", prices = {["default"] = 6.57, ["Fly"] = 26.23, ["Ride"] = 19.69, ["Fly|Ride"] = 62.78, ["Neon"] = 57.36, ["Neon|Ride"] = 106.21, ["Neon|Fly|Ride"] = 104.9, ["Mega"] = 422.68, ["Mega|Ride"] = 495.21, ["Mega|Fly|Ride"] = 391.39}},
    ["rbxassetid://88817325500927"] = {name = "Kraken", prices = {["default"] = 13.06, ["Fly"] = 79.66, ["Ride"] = 32.82, ["Fly|Ride"] = 77.8, ["Neon"] = 65.84, ["Neon|Ride"] = 69.69, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 309.91, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 567.11}},
    ["rbxassetid://9490243442"] = {name = "Diamond King Penguin", prices = {["default"] = 144.38, ["Fly"] = 131.25, ["Ride"] = 122.14, ["Fly|Ride"] = 123.19, ["Neon"] = 417.84, ["Neon|Fly|Ride"] = 580.13}},
    ["rbxassetid://107787284008278"] = {name = "Primal Kaijunior", prices = {["default"] = 11.81, ["Ride"] = 30.19, ["Fly|Ride"] = 142.3, ["Neon"] = 105.13, ["Neon|Ride"] = 65.63, ["Mega"] = 1133.14, ["Mega|Ride"] = 521.82, ["Mega|Fly|Ride"] = 984.38}},
    ["rbxassetid://4506837037"] = {name = "Arctic Reindeer", prices = {["default"] = 2025.19, ["Fly"] = 2004.73, ["Ride"] = 1870.3, ["Fly|Ride"] = 1573.69, ["Neon|Ride"] = 5381.04, ["Neon|Fly|Ride"] = 3346.87, ["Mega|Fly|Ride"] = 10500}},
    ["rbxassetid://4184878149"] = {name = "Bat Dragon", prices = {["default"] = 26775, ["Ride"] = 24806.25, ["Fly|Ride"] = 21597.98, ["Neon|Ride"] = 65625, ["Neon|Fly|Ride"] = 70798.67, ["Mega"] = 210000, ["Mega|Fly|Ride"] = 198235.62}},
    ["rbxassetid://118641789458122"] = {name = "Gilded Snake", prices = {["default"] = 13.12, ["Fly"] = 393.75, ["Ride"] = 41.43, ["Fly|Ride"] = 95.19, ["Neon"] = 91.88, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 229.46, ["Mega"] = 1470, ["Mega|Ride"] = 742.33, ["Mega|Fly|Ride"] = 1023.75}},
    ["rbxassetid://71844856693163"] = {name = "Purrowl", prices = {["default"] = 2.1, ["Fly"] = 32.82, ["Ride"] = 41.43, ["Fly|Ride"] = 111.4, ["Neon"] = 15.9, ["Neon|Fly"] = 56.43, ["Neon|Ride"] = 37.19, ["Neon|Fly|Ride"] = 120.75, ["Mega"] = 110.23, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 226.93}},
    ["rbxassetid://7195311687"] = {name = "Mythic Egg", prices = {["default"] = 21.19}},
    ["rbxassetid://102330087609546"] = {name = "Fire Mare", prices = {["default"] = 3.93, ["Fly"] = 52.5, ["Ride"] = 23.68, ["Fly|Ride"] = 106.2, ["Neon"] = 31.36, ["Neon|Ride"] = 46.41, ["Neon|Fly|Ride"] = 463.32, ["Mega"] = 234.01, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 384.28}},
    ["rbxassetid://16659215347"] = {name = "Candyfloss Chick", prices = {["default"] = 708.75, ["Ride"] = 699.57, ["Fly|Ride"] = 682.87, ["Neon"] = 3806.25, ["Neon|Fly|Ride"] = 2546.62, ["Mega"] = 11328.1, ["Mega|Fly|Ride"] = 10437.1}},
    ["rbxassetid://9281950769"] = {name = "Sugar Glider", prices = {["default"] = 910.88, ["Ride"] = 1214.07, ["Fly|Ride"] = 1155, ["Neon|Fly|Ride"] = 3281.25, ["Mega|Fly|Ride"] = 13438.24}},
    ["rbxassetid://15485137935"] = {name = "Fleur De Ice", prices = {["default"] = 13.13, ["Fly"] = 74.3, ["Ride"] = 44.14, ["Fly|Ride"] = 88.14, ["Neon"] = 79.48, ["Neon|Ride"] = 117.9, ["Neon|Fly|Ride"] = 212.31, ["Mega"] = 707.3, ["Mega|Ride"] = 462, ["Mega|Fly|Ride"] = 577.5}},
    ["rbxassetid://6498256269"] = {name = "Ocean Egg", prices = {["default"] = 27.46}},
    ["rbxassetid://8704877940"] = {name = "Lavender Dragon", prices = {["default"] = 52.5, ["Fly"] = 67.34, ["Ride"] = 61.93, ["Fly|Ride"] = 112.88, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 367.5, ["Mega|Fly|Ride"] = 1311.19}},
    ["rbxassetid://13685038182"] = {name = "Leviathan", prices = {["default"] = 55.13, ["Fly"] = 212.39, ["Ride"] = 73.5, ["Fly|Ride"] = 169.15, ["Neon"] = 424.6, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 774.03, ["Mega"] = 2140.13, ["Mega|Ride"] = 1699.18, ["Mega|Fly|Ride"] = 1512.27}},
    ["rbxassetid://4797806358"] = {name = "Diamond Dragon", prices = {["default"] = 3.29, ["Fly"] = 25.72, ["Ride"] = 15.74, ["Fly|Ride"] = 52.5, ["Neon"] = 49.93, ["Neon|Fly"] = 309.9, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 208.69, ["Mega"] = 276.13, ["Mega|Ride"] = 283.57, ["Mega|Fly|Ride"] = 360.94}},
    ["rbxassetid://5862774327"] = {name = "Cerberus", prices = {["default"] = 64.31, ["Fly"] = 78.73, ["Ride"] = 65.62, ["Fly|Ride"] = 108.29, ["Neon|Ride"] = 253.31, ["Neon|Fly|Ride"] = 257.24, ["Mega|Ride"] = 1557.94, ["Mega|Fly|Ride"] = 905.63}},
    ["rbxassetid://74012786571707"] = {name = "Three Blind Mice", prices = {["default"] = 3.93, ["Fly"] = 36.75, ["Ride"] = 28.64, ["Fly|Ride"] = 85.32, ["Neon"] = 19.67, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 567.11, ["Mega"] = 118.71, ["Mega|Fly"] = 1133.14, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 440.41}},
    ["rbxassetid://15931348363"] = {name = "Criosphinx", prices = {["default"] = 11.58, ["Fly"] = 31.36, ["Ride"] = 28.88, ["Fly|Ride"] = 74.32, ["Neon"] = 99.84, ["Neon|Ride"] = 111.57, ["Neon|Fly|Ride"] = 210, ["Mega"] = 1050, ["Mega|Fly|Ride"] = 499.14}},
    ["rbxassetid://118278167134251"] = {name = "Influencer Gibbon", prices = {["default"] = 26.23, ["Ride"] = 57.33, ["Neon"] = 210.72, ["Neon|Ride"] = 283.57, ["Neon|Fly|Ride"] = 552.25, ["Mega|Fly|Ride"] = 708.01}},
    ["rbxassetid://17059982206"] = {name = "Dimorphodon", prices = {["default"] = 18.38, ["Fly"] = 31.81, ["Ride"] = 45.94, ["Fly|Ride"] = 46.1, ["Neon"] = 71.15, ["Neon|Ride"] = 90.92, ["Neon|Fly|Ride"] = 180.55, ["Mega"] = 1062, ["Mega|Ride"] = 454.54, ["Mega|Fly|Ride"] = 395.07}},
    ["rbxassetid://119212313534429"] = {name = "Giant Panda", prices = {["default"] = 4462.5, ["Ride"] = 4462.5, ["Fly|Ride"] = 4513.69, ["Neon"] = 35395.6, ["Neon|Fly|Ride"] = 19687.5}},
    ["rbxassetid://6060998707"] = {name = "Frost Fury", prices = {["default"] = 210, ["Fly"] = 246.73, ["Ride"] = 196.88, ["Fly|Ride"] = 259.88, ["Neon"] = 525, ["Neon|Fly|Ride"] = 549.94, ["Mega|Fly|Ride"] = 1824.38}},
    ["rbxassetid://88882779021298"] = {name = "Kitty Bat", prices = {["default"] = 14.44, ["Fly"] = 65.85, ["Ride"] = 39.35, ["Fly|Ride"] = 95.08, ["Neon"] = 65.62, ["Neon|Fly"] = 142.28, ["Neon|Ride"] = 76.11, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 253.02, ["Mega|Ride"] = 232.58, ["Mega|Fly|Ride"] = 349.13}},
    ["rbxassetid://16441372760"] = {name = "Diamond Mahi Mahi", prices = {["default"] = 2.63, ["Ride"] = 27.88, ["Fly|Ride"] = 65.63, ["Neon"] = 26.25, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 109.12, ["Mega|Fly|Ride"] = 318.61}},
    ["rbxassetid://3199974169"] = {name = "Royal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://84714602656867"] = {name = "Slimingo", prices = {["default"] = 24.94, ["Fly"] = 120.73, ["Ride"] = 62.78, ["Fly|Ride"] = 108.35, ["Neon"] = 105, ["Neon|Fly"] = 333.13, ["Neon|Ride"] = 124.4, ["Neon|Fly|Ride"] = 236.22, ["Mega"] = 320.77, ["Mega|Ride"] = 325.6, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://3409443710"] = {name = "Giraffe", prices = {["default"] = 18571.88, ["Ride"] = 13733.93, ["Fly|Ride"] = 10893.75, ["Neon|Fly|Ride"] = 23625, ["Mega|Fly|Ride"] = 113277.65}},
    ["rbxassetid://121215031043780"] = {name = "Velocirooster", prices = {["default"] = 114.7, ["Fly"] = 241.05, ["Ride"] = 131.23, ["Fly|Ride"] = 211.32, ["Neon"] = 1392.78, ["Neon|Ride"] = 1050, ["Neon|Fly|Ride"] = 582.75, ["Mega"] = 2973.54, ["Mega|Fly|Ride"] = 4642.67}},
    ["rbxassetid://5067925034"] = {name = "Ninja Monkey", prices = {["default"] = 41.98, ["Fly"] = 459.38, ["Ride"] = 49.74, ["Fly|Ride"] = 84, ["Neon|Fly"] = 464.27, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 291.38, ["Mega|Fly|Ride"] = 1417.5}},
    ["rbxassetid://10618035564"] = {name = "Baku", prices = {["default"] = 9.18, ["Ride"] = 21.32, ["Fly|Ride"] = 74.17, ["Neon"] = 61.61, ["Neon|Ride"] = 49.9, ["Neon|Fly|Ride"] = 142.12, ["Mega"] = 368.52, ["Mega|Ride"] = 339.3, ["Mega|Fly|Ride"] = 419.49}},
    ["rbxassetid://13665641282"] = {name = "Shark Puppy", prices = {["default"] = 328.12, ["Fly"] = 848.32, ["Ride"] = 374.33, ["Fly|Ride"] = 450.58, ["Neon"] = 1312.5, ["Neon|Ride"] = 1260, ["Neon|Fly|Ride"] = 1312.5, ["Mega"] = 4233.39, ["Mega|Fly|Ride"] = 5089.88}},
    ["rbxassetid://119447343321908"] = {name = "Tealwood Monster", prices = {["default"] = 6.56, ["Fly"] = 57.75, ["Ride"] = 28.48, ["Fly|Ride"] = 52.5, ["Neon"] = 28.64, ["Neon|Ride"] = 111.44, ["Neon|Fly|Ride"] = 133.83, ["Mega"] = 114.08, ["Mega|Fly"] = 278.37, ["Mega|Ride"] = 202.73, ["Mega|Fly|Ride"] = 308.44}},
    ["rbxassetid://85568505745239"] = {name = "Latte Kitsune", prices = {["default"] = 65.62, ["Fly"] = 148.62, ["Ride"] = 111.24, ["Fly|Ride"] = 181.53, ["Neon"] = 449.24, ["Neon|Ride"] = 355.59, ["Neon|Fly|Ride"] = 426.57, ["Mega"] = 2089.21, ["Mega|Fly|Ride"] = 1575}},
    ["rbxassetid://3181727727"] = {name = "Griffin", prices = {["default"] = 6.57, ["Fly"] = 13.12, ["Ride"] = 15.83, ["Fly|Ride"] = 31.48, ["Neon|Ride"] = 75.42, ["Neon|Fly|Ride"] = 72.39, ["Mega"] = 2548.75, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://4822753215"] = {name = "Golden Egg", prices = {["default"] = 7.45}},
    ["rbxassetid://116463571924920"] = {name = "Prismatic Butterfly", prices = {["default"] = 66.66, ["Ride"] = 96.65, ["Fly|Ride"] = 525, ["Neon"] = 410.94, ["Neon|Fly"] = 1698.77, ["Neon|Ride"] = 368.52, ["Neon|Fly|Ride"] = 422.68, ["Mega|Ride"] = 1464.48, ["Mega|Fly|Ride"] = 853.13}},
    ["rbxassetid://8596153183"] = {name = "Chameleon", prices = {["default"] = 11.03, ["Ride"] = 30.07, ["Fly|Ride"] = 79.59, ["Neon"] = 91.62, ["Neon|Ride"] = 77.79, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 390.81, ["Mega|Ride"] = 397.19, ["Mega|Fly|Ride"] = 419.58}},
    ["rbxassetid://110774856122162"] = {name = "Gemstone Egg", prices = {["default"] = 19.69}},
    ["rbxassetid://14892649590"] = {name = "Dire Stag", prices = {["default"] = 18.35, ["Fly"] = 210, ["Ride"] = 32.29, ["Fly|Ride"] = 127.43, ["Neon"] = 276.09, ["Neon|Ride"] = 144.44, ["Neon|Fly|Ride"] = 230.99, ["Mega"] = 1543.5, ["Mega|Ride"] = 623.39, ["Mega|Fly|Ride"] = 597.18}},
    ["rbxassetid://106744890070136"] = {name = "Oakee Wizard", prices = {["default"] = 3.81, ["Ride"] = 24.44, ["Neon"] = 18.38, ["Neon|Ride"] = 142.32, ["Neon|Fly|Ride"] = 321.57, ["Mega"] = 108.94, ["Mega|Ride"] = 253.82, ["Mega|Fly|Ride"] = 396.38}},
    ["rbxassetid://9938967576"] = {name = "Chocolate Chow-Chow", prices = {["default"] = 11.8, ["Ride"] = 27.66, ["Fly|Ride"] = 76.39, ["Neon"] = 50.03, ["Neon|Ride"] = 154.88, ["Neon|Fly|Ride"] = 309.91, ["Mega"] = 692.43, ["Mega|Ride"] = 424.8, ["Mega|Fly|Ride"] = 517.19}},
    ["rbxassetid://9174893483"] = {name = "Mechapup", prices = {["default"] = 242.82, ["Ride"] = 288.74, ["Fly|Ride"] = 321.46, ["Neon|Fly|Ride"] = 1380.58, ["Mega|Fly|Ride"] = 8920.59}},
    ["rbxassetid://15292843858"] = {name = "Mecha Meow", prices = {["default"] = 30.17, ["Ride"] = 42, ["Fly|Ride"] = 129.51, ["Neon"] = 223.13, ["Neon|Ride"] = 236.25, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://15931200262"] = {name = "Cactus Friend", prices = {["default"] = 43.32, ["Ride"] = 60.38, ["Fly|Ride"] = 94.5, ["Neon"] = 105, ["Neon|Ride"] = 280.51, ["Neon|Fly|Ride"] = 464.28, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://127221459636244"] = {name = "Strawberry Shortcake Ducky", prices = {["default"] = 59.07, ["Fly"] = 31.5, ["Ride"] = 70.71, ["Neon"] = 105, ["Neon|Ride"] = 142.32, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 363.36, ["Mega|Ride"] = 1005.38, ["Mega|Fly|Ride"] = 523.68}},
    ["rbxassetid://4470748644"] = {name = "Frost Dragon", prices = {["default"] = 11287.5, ["Fly"] = 9911.29, ["Ride"] = 11089.32, ["Fly|Ride"] = 7213.49, ["Neon|Fly|Ride"] = 13429.5, ["Mega|Fly|Ride"] = 39375}},
    ["rbxassetid://15365667976"] = {name = "Chocolate Chip Bat Dragon", prices = {["default"] = 1652.02, ["Fly"] = 2321.62, ["Ride"] = 1662.42, ["Fly|Ride"] = 1400.44, ["Neon"] = 7738.89, ["Neon|Fly|Ride"] = 3471.86, ["Mega|Fly|Ride"] = 15218.58}},
    ["rbxassetid://16898343164"] = {name = "Pirate Ghost Capuchin Monkey", prices = {["default"] = 334.69, ["Ride"] = 391.13, ["Fly|Ride"] = 498.75, ["Neon"] = 1413.4, ["Neon|Ride"] = 1062, ["Neon|Fly|Ride"] = 1357.21, ["Mega"] = 14437.5, ["Mega|Fly|Ride"] = 6089.37}},
    ["rbxassetid://6404812772"] = {name = "Golden Ladybug", prices = {["default"] = 10.47, ["Fly"] = 19.11, ["Ride"] = 21.25, ["Fly|Ride"] = 39.38, ["Neon"] = 106.2, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 197.39, ["Mega|Ride"] = 777.38, ["Mega|Fly|Ride"] = 567.11}},
    ["rbxassetid://95029455226760"] = {name = "Easter Bunny", prices = {["default"] = 3.93, ["Ride"] = 30.81, ["Fly|Ride"] = 146.55, ["Neon"] = 15.74, ["Neon|Ride"] = 42.49, ["Neon|Fly|Ride"] = 198.61, ["Mega"] = 128.47, ["Mega|Ride"] = 129.94, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://5307473113"] = {name = "Kitsune", prices = {["default"] = 25.41, ["Fly"] = 31.44, ["Ride"] = 39.46, ["Fly|Ride"] = 85.18, ["Neon"] = 142.29, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 163.57, ["Mega|Fly|Ride"] = 511.88}},
    ["rbxassetid://4797806780"] = {name = "Golden Dragon", prices = {["default"] = 2.63, ["Fly"] = 19.67, ["Ride"] = 13.65, ["Fly|Ride"] = 32.82, ["Neon"] = 18.31, ["Neon|Fly"] = 57.36, ["Neon|Ride"] = 37.17, ["Neon|Fly|Ride"] = 84, ["Mega"] = 164.07, ["Mega|Ride"] = 234.71, ["Mega|Fly|Ride"] = 241.5}},
    ["rbxassetid://135649428081307"] = {name = "Sakura Spirit", prices = {["default"] = 254.86, ["Fly"] = 301.88, ["Ride"] = 254.63, ["Fly|Ride"] = 281.49, ["Neon|Ride"] = 1023.75, ["Neon|Fly|Ride"] = 899.07, ["Mega"] = 4956.26, ["Mega|Fly|Ride"] = 4452}},
    ["rbxassetid://11109110190"] = {name = "White Amazon", prices = {["default"] = 14.43, ["Fly"] = 32.82, ["Ride"] = 29.07, ["Fly|Ride"] = 66.94, ["Neon"] = 157.17, ["Neon|Ride"] = 106.21, ["Neon|Fly|Ride"] = 127.32, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 763.58}},
    ["rbxassetid://9475753542"] = {name = "Golden Albatross", prices = {["default"] = 11.81, ["Fly"] = 21.25, ["Ride"] = 21.25, ["Fly|Ride"] = 32.66, ["Neon"] = 84.97, ["Neon|Fly"] = 113.25, ["Neon|Ride"] = 84.97, ["Neon|Fly|Ride"] = 136.98, ["Mega"] = 1575, ["Mega|Ride"] = 538.43, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://12778628831"] = {name = "Emperor Gorilla", prices = {["default"] = 380.63, ["Fly"] = 656.25, ["Ride"] = 484.32, ["Fly|Ride"] = 354.54, ["Neon|Ride"] = 2179.74, ["Mega|Ride"] = 17488.91, ["Mega|Fly|Ride"] = 7321.27}},
    ["rbxassetid://13672542902"] = {name = "Hot Doggo", prices = {["default"] = 1155, ["Ride"] = 1286.25, ["Fly|Ride"] = 1271.82, ["Neon"] = 4969.46, ["Neon|Fly|Ride"] = 3570, ["Mega|Fly|Ride"] = 11025}},
    ["rbxassetid://8070897995"] = {name = "Ice Golem", prices = {["default"] = 51.19, ["Fly"] = 99.84, ["Ride"] = 59.01, ["Fly|Ride"] = 78.75, ["Neon"] = 505.45, ["Neon|Ride"] = 414.75, ["Neon|Fly|Ride"] = 308.44, ["Mega|Fly|Ride"] = 1392.81}},
    ["rbxassetid://128225904426926"] = {name = "Rose Dragon", prices = {["default"] = 140.14, ["Fly"] = 239.99, ["Ride"] = 159.79, ["Fly|Ride"] = 208.69, ["Neon"] = 577.5, ["Neon|Fly"] = 742.82, ["Neon|Ride"] = 619.81, ["Neon|Fly|Ride"] = 615.96, ["Mega|Fly|Ride"] = 3044.7}},
    ["rbxassetid://13883274830"] = {name = "Pirate Hermit Crab", prices = {["default"] = 19.61, ["Ride"] = 42.47, ["Fly|Ride"] = 232.18, ["Neon"] = 283.42, ["Neon|Ride"] = 184.68, ["Neon|Fly|Ride"] = 1575, ["Mega|Ride"] = 928.55, ["Mega|Fly|Ride"] = 849.59}},
    ["rbxassetid://95213400890066"] = {name = "Diamond Hummingbird", prices = {["default"] = 143.07, ["Ride"] = 584.03, ["Fly|Ride"] = 597.19, ["Neon"] = 991.78, ["Neon|Fly|Ride"] = 991.9, ["Mega|Fly|Ride"] = 4247.91}},
    ["rbxassetid://10453528102"] = {name = "Diamond Butterfly", prices = {["default"] = 1534.32, ["Fly"] = 2103.42, ["Ride"] = 1394.14, ["Fly|Ride"] = 1601.25, ["Mega|Fly|Ride"] = 31262.53}},
    ["rbxassetid://12778628650"] = {name = "Astronaut Gorilla", prices = {["default"] = 49.91, ["Ride"] = 59.07, ["Fly|Ride"] = 198.58, ["Neon"] = 284.81, ["Neon|Ride"] = 283.57, ["Neon|Fly|Ride"] = 529.95, ["Mega"] = 1983.79, ["Mega|Ride"] = 2336.37, ["Mega|Fly|Ride"] = 1820.24}},
    ["rbxassetid://4708551306"] = {name = "Kangaroo", prices = {["default"] = 565.69, ["Fly"] = 675.94, ["Ride"] = 635.24, ["Fly|Ride"] = 615.45, ["Neon|Ride"] = 1548.33, ["Neon|Fly|Ride"] = 1102.5, ["Mega|Fly|Ride"] = 2863.01}},
    ["rbxassetid://9542440966"] = {name = "Capricorn", prices = {["default"] = 23.63, ["Fly"] = 46.57, ["Ride"] = 41.81, ["Fly|Ride"] = 90.37, ["Neon"] = 205.98, ["Neon|Ride"] = 184.79, ["Neon|Fly|Ride"] = 263.28, ["Mega|Fly|Ride"] = 785.88}},
    ["rbxassetid://9678195673"] = {name = "Ancient Dragon", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 17.07, ["Fly|Ride"] = 46.45, ["Neon"] = 10.48, ["Neon|Fly"] = 52.5, ["Neon|Ride"] = 36.75, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 111.45, ["Mega|Ride"] = 169.93, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://132388343771587"] = {name = "Kelp Captain", prices = {["default"] = 49.86, ["Ride"] = 66.94, ["Fly|Ride"] = 249.38, ["Neon"] = 424.7, ["Neon|Ride"] = 773.31, ["Neon|Fly|Ride"] = 848.53, ["Mega"] = 1392.81, ["Mega|Fly|Ride"] = 1050.31}},
    ["rbxassetid://15148532648"] = {name = "Werewolf", prices = {["default"] = 514.49, ["Fly"] = 899.07, ["Ride"] = 481.99, ["Fly|Ride"] = 517.13, ["Neon|Ride"] = 2089.21, ["Neon|Fly|Ride"] = 1443.75, ["Mega|Fly|Ride"] = 5947.07}},
    ["rbxassetid://86323568215409"] = {name = "Tortoiseshell Guinea Pig", prices = {["default"] = 459.38, ["Ride"] = 542.09, ["Fly|Ride"] = 735, ["Neon"] = 3541.27, ["Mega|Ride"] = 7929.78, ["Mega|Fly|Ride"] = 9912.49}},
    ["rbxassetid://5973019152"] = {name = "Robo Dog", prices = {["default"] = 11.8, ["Fly"] = 19.69, ["Ride"] = 21.2, ["Fly|Ride"] = 39.48, ["Neon"] = 99.84, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 131.25, ["Mega|Fly|Ride"] = 428}},
    ["rbxassetid://7734928470"] = {name = "Halloween Golden Mummy Cat", prices = {["default"] = 3.93, ["Ride"] = 19.69, ["Fly|Ride"] = 39.38, ["Neon"] = 99.85, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 398.26, ["Mega"] = 708.36, ["Mega|Ride"] = 454.54, ["Mega|Fly|Ride"] = 419.49}},
    ["rbxassetid://137429532189183"] = {name = "Fire Stallion", prices = {["default"] = 3.28, ["Ride"] = 19.48, ["Fly|Ride"] = 67.98, ["Neon"] = 13.1, ["Neon|Fly"] = 71.02, ["Neon|Ride"] = 33.13, ["Neon|Fly|Ride"] = 124.69, ["Mega"] = 105, ["Mega|Ride"] = 157.4, ["Mega|Fly|Ride"] = 334.69}},
    ["rbxassetid://7215324578"] = {name = "Axolotl", prices = {["default"] = 31.17, ["Fly"] = 43.32, ["Ride"] = 36.74, ["Fly|Ride"] = 101.07, ["Neon|Ride"] = 191.63, ["Neon|Fly|Ride"] = 229.17, ["Mega|Fly|Ride"] = 776.24}},
    ["rbxassetid://111805565268081"] = {name = "Black Widow", prices = {["default"] = 24.94, ["Ride"] = 51.19, ["Fly|Ride"] = 459.38, ["Neon"] = 184.54, ["Neon|Ride"] = 406.88, ["Neon|Fly|Ride"] = 636.14, ["Mega"] = 1392.81, ["Mega|Ride"] = 988.71, ["Mega|Fly|Ride"] = 1417.5}},
    ["rbxassetid://103653773461193"] = {name = "Sunglider", prices = {["default"] = 10.37, ["Fly"] = 52.5, ["Ride"] = 27.54, ["Fly|Ride"] = 82.45, ["Neon"] = 70.86, ["Neon|Fly"] = 92.87, ["Neon|Ride"] = 67.9, ["Neon|Fly|Ride"] = 176.37, ["Mega"] = 393.75, ["Mega|Ride"] = 276.13, ["Mega|Fly|Ride"] = 412.82}},
    ["rbxassetid://6498256069"] = {name = "Shark", prices = {["default"] = 19.69, ["Fly"] = 71.15, ["Ride"] = 36.09, ["Fly|Ride"] = 81.02, ["Neon"] = 248.36, ["Neon|Ride"] = 174.55, ["Neon|Fly|Ride"] = 251.12, ["Mega"] = 2100, ["Mega|Ride"] = 1207.12, ["Mega|Fly|Ride"] = 772.3}},
    ["rbxassetid://8663440945"] = {name = "Lunar Gold Tiger", prices = {["default"] = 2.61, ["Fly"] = 26.25, ["Ride"] = 13.13, ["Fly|Ride"] = 31.77, ["Neon"] = 16.86, ["Neon|Ride"] = 30.32, ["Neon|Fly|Ride"] = 105, ["Mega"] = 241.08, ["Mega|Ride"] = 464.28, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://94185217299816"] = {name = "Dracula Parrot", prices = {["default"] = 3.91, ["Fly"] = 57.36, ["Ride"] = 22.29, ["Fly|Ride"] = 142.12, ["Neon"] = 22.97, ["Neon|Fly"] = 155.53, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 144.37, ["Mega"] = 231.97, ["Mega|Fly"] = 1133.14, ["Mega|Ride"] = 170.46, ["Mega|Fly|Ride"] = 694.55}},
    ["rbxassetid://4621220431"] = {name = "Golden Rat", prices = {["default"] = 31.48, ["Fly"] = 39.37, ["Ride"] = 42.37, ["Fly|Ride"] = 74.46, ["Neon"] = 328.11, ["Neon|Ride"] = 213.39, ["Neon|Fly|Ride"] = 190.31, ["Mega|Fly|Ride"] = 1076.25}},
    ["rbxassetid://11506045996"] = {name = "Strawberry Shortcake Bat Dragon", prices = {["default"] = 1723.31, ["Fly"] = 1862.44, ["Ride"] = 1574.99, ["Fly|Ride"] = 1548.63, ["Neon|Fly|Ride"] = 3937.5, ["Mega|Fly|Ride"] = 14003.07}},
    ["rbxassetid://11758583912"] = {name = "Winged Tiger", prices = {["default"] = 405.57, ["Fly"] = 538.37, ["Ride"] = 367.15, ["Fly|Ride"] = 456.73, ["Neon"] = 3095.43, ["Neon|Ride"] = 1706.25, ["Neon|Fly|Ride"] = 2119.71, ["Mega|Fly|Ride"] = 7350}},
    ["rbxassetid://101160794933271"] = {name = "Matcha Cat", prices = {["default"] = 210, ["Ride"] = 261.45, ["Fly|Ride"] = 315, ["Neon"] = 914.82, ["Neon|Ride"] = 1062, ["Neon|Fly|Ride"] = 958.13, ["Mega|Fly|Ride"] = 3622.5}},
    ["rbxassetid://13892790514"] = {name = "Urban Egg", prices = {["default"] = 36.12}},
    ["rbxassetid://13104109574"] = {name = "Spinosaurus", prices = {["default"] = 24.94, ["Fly"] = 65.63, ["Ride"] = 31.16, ["Fly|Ride"] = 109.13, ["Neon"] = 538.37, ["Neon|Ride"] = 904.61, ["Neon|Fly|Ride"] = 418.98, ["Mega"] = 1223.35, ["Mega|Fly|Ride"] = 1231.12}},
    ["rbxassetid://4115248712"] = {name = "Shadow Dragon", prices = {["default"] = 29731.71, ["Fly"] = 20998.69, ["Ride"] = 34781.25, ["Fly|Ride"] = 15617.43, ["Neon|Fly|Ride"] = 36748.69, ["Mega|Fly|Ride"] = 89250}},
    ["rbxassetid://71457697470071"] = {name = "Arctic Dusk Dragon", prices = {["default"] = 159.79, ["Fly"] = 212.39, ["Ride"] = 180.91, ["Fly|Ride"] = 251.99, ["Neon"] = 696.48, ["Neon|Fly"] = 1093.33, ["Neon|Ride"] = 593.24, ["Neon|Fly|Ride"] = 721.88, ["Mega"] = 3257.09, ["Mega|Ride"] = 3115.86, ["Mega|Fly|Ride"] = 2195.29}},
    ["rbxassetid://8566683457"] = {name = "Giant Gold Scarab", prices = {["default"] = 283.53, ["Ride"] = 354.67, ["Fly|Ride"] = 509.71, ["Neon|Fly|Ride"] = 1699.18}},
    ["rbxassetid://16116063171"] = {name = "Rainbow Dragon", prices = {["default"] = 95.82, ["Fly"] = 424.76, ["Ride"] = 122.53, ["Fly|Ride"] = 199.13, ["Neon|Ride"] = 314.86, ["Neon|Fly|Ride"] = 480.02, ["Mega"] = 1946.97, ["Mega|Fly|Ride"] = 2104.71}},
    ["rbxassetid://9938967130"] = {name = "Black Chow-Chow", prices = {["default"] = 11.8, ["Fly"] = 57.36, ["Ride"] = 26.23, ["Fly|Ride"] = 84.97, ["Neon"] = 84.97, ["Neon|Ride"] = 108.21, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 622.13, ["Mega|Fly|Ride"] = 501.38}},
    ["rbxassetid://116467943923352"] = {name = "Haetae", prices = {["default"] = 3929.51, ["Ride"] = 3281.25, ["Fly|Ride"] = 3675, ["Neon|Ride"] = 13168.5, ["Neon|Fly|Ride"] = 9712.5}},
    ["rbxassetid://6531232495"] = {name = "Peacock", prices = {["default"] = 21.19, ["Fly"] = 56.44, ["Ride"] = 28.69, ["Fly|Ride"] = 47.43, ["Neon"] = 232.56, ["Neon|Ride"] = 180.51, ["Neon|Fly|Ride"] = 150.94, ["Mega|Ride"] = 643.57, ["Mega|Fly|Ride"] = 564.38}},
    ["rbxassetid://12557346746"] = {name = "Naga Dragon", prices = {["default"] = 28.69, ["Fly"] = 53.03, ["Ride"] = 32.82, ["Fly|Ride"] = 92.14, ["Neon|Ride"] = 201.97, ["Neon|Fly|Ride"] = 424.66, ["Mega|Fly|Ride"] = 1392.81}},
    ["rbxassetid://127697654557674"] = {name = "Candicorn", prices = {["default"] = 463.71, ["Fly"] = 535.5, ["Ride"] = 589.32, ["Fly|Ride"] = 564.38, ["Neon"] = 1233.75, ["Neon|Ride"] = 1259.99, ["Neon|Fly|Ride"] = 1312.49, ["Mega|Ride"] = 6085.13, ["Mega|Fly|Ride"] = 4725}},
    ["rbxassetid://4281674580"] = {name = "King Bee", prices = {["default"] = 12.34, ["Fly"] = 23.62, ["Ride"] = 15.75, ["Fly|Ride"] = 39.38, ["Neon|Ride"] = 99.85, ["Neon|Fly|Ride"] = 104.9, ["Mega|Ride"] = 594.71, ["Mega|Fly|Ride"] = 523.95}},
    ["rbxassetid://17822543288"] = {name = "Blue Betta Fish", prices = {["default"] = 9.81, ["Ride"] = 28.67, ["Fly|Ride"] = 138.05, ["Neon"] = 71.15, ["Neon|Ride"] = 111.57, ["Mega|Fly|Ride"] = 840}},
    ["rbxassetid://102300026415493"] = {name = "Moose Calf", prices = {["default"] = 104.27, ["Fly"] = 232.18, ["Ride"] = 124.68, ["Fly|Ride"] = 131.25, ["Neon"] = 619.87, ["Neon|Ride"] = 567.11, ["Neon|Fly|Ride"] = 576.45, ["Mega|Fly|Ride"] = 2047.5}},
    ["rbxassetid://78419574214060"] = {name = "Christmas Spirit", prices = {["default"] = 14.44, ["Fly"] = 106.05, ["Ride"] = 49.85, ["Fly|Ride"] = 118.13, ["Neon"] = 86.3, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 131.24, ["Mega"] = 204.89, ["Mega|Fly"] = 523.69, ["Mega|Ride"] = 195.57, ["Mega|Fly|Ride"] = 346.5}},
    ["rbxassetid://130642623661179"] = {name = "Cryptid", prices = {["default"] = 4053, ["Ride"] = 3412.5, ["Fly|Ride"] = 3543.75, ["Neon"] = 12380.49, ["Neon|Ride"] = 17024.65, ["Neon|Fly|Ride"] = 7940.63, ["Mega"] = 63718.48, ["Mega|Fly|Ride"] = 34518.75}},
    ["rbxassetid://101130894252942"] = {name = "Peach Owl", prices = {["default"] = 26.25, ["Fly"] = 54.16, ["Ride"] = 45.75, ["Fly|Ride"] = 88.48, ["Neon"] = 190.14, ["Neon|Ride"] = 232.15, ["Neon|Fly|Ride"] = 309.65, ["Mega|Fly|Ride"] = 851.95}},
    ["rbxassetid://4440866649"] = {name = "Owl", prices = {["default"] = 7428.61, ["Fly"] = 6562.5, ["Ride"] = 7893.47, ["Fly|Ride"] = 6090, ["Neon|Fly|Ride"] = 12468.75, ["Mega|Fly|Ride"] = 57750}},
    ["rbxassetid://6836687169"] = {name = "Golden Griffin", prices = {["default"] = 2.63, ["Fly"] = 16.84, ["Ride"] = 13, ["Fly|Ride"] = 35.44, ["Neon"] = 15.27, ["Neon|Fly"] = 71.15, ["Neon|Ride"] = 27.83, ["Neon|Fly|Ride"] = 46.44, ["Mega"] = 152.94, ["Mega|Ride"] = 184.79, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://76198828333546"] = {name = "Hippogriff", prices = {["default"] = 15.65, ["Fly"] = 27.63, ["Ride"] = 23.37, ["Fly|Ride"] = 39.38, ["Neon"] = 142.3, ["Neon|Fly"] = 419.4, ["Neon|Ride"] = 567.11, ["Neon|Fly|Ride"] = 177.09, ["Mega|Ride"] = 1296.11, ["Mega|Fly|Ride"] = 326.82}},
    ["rbxassetid://112567270488274"] = {name = "Crystal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://10695038557"] = {name = "Maneki-Neko", prices = {["default"] = 10.77, ["Ride"] = 30.81, ["Fly|Ride"] = 111.57, ["Neon"] = 65.62, ["Neon|Ride"] = 140.2, ["Neon|Fly|Ride"] = 189.14, ["Mega|Ride"] = 730.66, ["Mega|Fly|Ride"] = 748.13}},
    ["rbxassetid://16911441596"] = {name = "Royal Capuchin Monkey", prices = {["default"] = 15.74, ["Fly"] = 112.27, ["Ride"] = 30.09, ["Fly|Ride"] = 78.73, ["Neon"] = 105, ["Neon|Ride"] = 163.22, ["Neon|Fly|Ride"] = 309.81, ["Mega"] = 735, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 564.38}},
    ["rbxassetid://6963387165"] = {name = "Cobra", prices = {["default"] = 9.96, ["Fly"] = 22.11, ["Ride"] = 19.11, ["Fly|Ride"] = 32.82, ["Neon"] = 115.99, ["Neon|Ride"] = 92.4, ["Neon|Fly|Ride"] = 125.29, ["Mega"] = 1134.2, ["Mega|Ride"] = 637.2, ["Mega|Fly|Ride"] = 619.81}},
    ["rbxassetid://3409444171"] = {name = "Safari Egg", prices = {["default"] = 7875}},
    ["rbxassetid://3743740864"] = {name = "Jungle Egg", prices = {["default"] = 2623.69}},
    ["rbxassetid://10321884333"] = {name = "Japan Egg", prices = {["default"] = 21.74}},
    ["rbxassetid://11109117895"] = {name = "Diamond Amazon", prices = {["default"] = 182.24, ["Fly"] = 326, ["Ride"] = 301.87, ["Fly|Ride"] = 211.32, ["Neon|Ride"] = 1699.18, ["Neon|Fly|Ride"] = 1548.33}},
    ["rbxassetid://102144672439627"] = {name = "Berry Cool Cube", prices = {["default"] = 14.44, ["Fly"] = 131.69, ["Ride"] = 42.94, ["Fly|Ride"] = 139.31, ["Neon"] = 107.47, ["Neon|Ride"] = 142.05, ["Neon|Fly|Ride"] = 296.65, ["Mega"] = 454.54, ["Mega|Ride"] = 472.5, ["Mega|Fly|Ride"] = 485.63}},
    ["rbxassetid://17183502626"] = {name = "Garden Egg", prices = {["default"] = 10.35}},
    ["rbxassetid://16722909609"] = {name = "Striped Eggy", prices = {["default"] = 3.94, ["Ride"] = 26.25, ["Neon"] = 262.5, ["Neon|Ride"] = 249.38, ["Mega"] = 1050, ["Mega|Fly"] = 849.59, ["Mega|Fly|Ride"] = 849.59}},
    ["rbxassetid://4440866155"] = {name = "Farm Egg", prices = {["default"] = 2304.75}},
    ["rbxassetid://88361277330582"] = {name = "Naughty Mistletroll", prices = {["default"] = 97.12, ["Ride"] = 142.9, ["Fly|Ride"] = 257.25, ["Neon"] = 706.13, ["Neon|Ride"] = 656.13, ["Neon|Fly|Ride"] = 840, ["Mega|Fly|Ride"] = 1371.03}},
    ["rbxassetid://12778919221"] = {name = "Yule Log Dog", prices = {["default"] = 84.83, ["Ride"] = 112.88, ["Fly|Ride"] = 362.17, ["Neon"] = 392.44, ["Neon|Ride"] = 380.63, ["Neon|Fly|Ride"] = 704.1, ["Mega|Ride"] = 1133.14, ["Mega|Fly|Ride"] = 1238.45}},
    ["rbxassetid://13104112588"] = {name = "Owlbear", prices = {["default"] = 158.17, ["Ride"] = 196.88, ["Fly|Ride"] = 208.67, ["Neon"] = 920.07, ["Neon|Ride"] = 864.94, ["Neon|Fly|Ride"] = 974.38, ["Mega|Fly|Ride"] = 2821.88}},
    ["rbxassetid://11192035130"] = {name = "Undead Jousting Horse", prices = {["default"] = 932.65, ["Fly"] = 2548.45, ["Ride"] = 918.75, ["Fly|Ride"] = 1089.38, ["Neon"] = 5379.75, ["Neon|Fly|Ride"] = 3412.5, ["Mega|Fly|Ride"] = 21239.5}},
    ["rbxassetid://106575933009346"] = {name = "Fairytale Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://96044273915258"] = {name = "Endangered Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://129993159377616"] = {name = "Peahen", prices = {["default"] = 19.67, ["Fly"] = 77.79, ["Ride"] = 32.82, ["Fly|Ride"] = 86.63, ["Neon"] = 117.89, ["Neon|Ride"] = 155.55, ["Neon|Fly|Ride"] = 207.1, ["Mega"] = 928.55, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 594.71}},
    ["rbxassetid://12732812236"] = {name = "Tio De Nadal", prices = {["default"] = 393.73, ["Fly"] = 2100, ["Ride"] = 452.82, ["Fly|Ride"] = 616.88, ["Neon"] = 2505.97, ["Neon|Ride"] = 1575, ["Neon|Fly|Ride"] = 2832.3, ["Mega|Fly|Ride"] = 9912.49}},
    ["rbxassetid://13936755787"] = {name = "Wrapped Doll", prices = {["default"] = 34.23}},
    ["rbxassetid://136441478335419"] = {name = "Emberlight", prices = {["default"] = 8.49, ["Fly"] = 144.38, ["Ride"] = 27.43, ["Fly|Ride"] = 132.34, ["Neon"] = 49.51, ["Neon|Ride"] = 155.44, ["Neon|Fly|Ride"] = 495.95, ["Mega"] = 338.29, ["Mega|Ride"] = 418.69, ["Mega|Fly|Ride"] = 455.76}},
    ["rbxassetid://17120184484"] = {name = "Rosy Maple Moth", prices = {["default"] = 9.01, ["Fly"] = 348.25, ["Ride"] = 30.18, ["Fly|Ride"] = 71.15, ["Neon"] = 42.49, ["Neon|Ride"] = 45.68, ["Neon|Fly|Ride"] = 142.32, ["Mega"] = 269.07, ["Mega|Ride"] = 283.57, ["Mega|Fly|Ride"] = 423.74}},
    ["rbxassetid://15932251755"] = {name = "Royal Desert Egg", prices = {["default"] = 67.6}},
    ["rbxassetid://8143039289"] = {name = "Golden Walrus", prices = {["default"] = 19.69, ["Fly"] = 39.38, ["Ride"] = 28.24, ["Fly|Ride"] = 45.94, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 283.57, ["Mega"] = 823.04, ["Mega|Ride"] = 1049.24, ["Mega|Fly|Ride"] = 1026.94}},
    ["rbxassetid://12187391973"] = {name = "Firefly", prices = {["default"] = 27.63, ["Fly"] = 23.63, ["Ride"] = 35.38, ["Fly|Ride"] = 46.45, ["Neon"] = 134.88, ["Neon|Fly"] = 142.29, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 229.69, ["Mega"] = 991.9, ["Mega|Ride"] = 928.55, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://3743647944"] = {name = "Parrot", prices = {["default"] = 5196.45, ["Fly"] = 6346.12, ["Ride"] = 5578.12, ["Fly|Ride"] = 4818.09, ["Neon|Fly|Ride"] = 9624.57, ["Mega|Fly|Ride"] = 35437.5}},
    ["rbxassetid://128454622445076"] = {name = "Dimension Drifter", prices = {["default"] = 7.2, ["Fly"] = 42.49, ["Ride"] = 24.93, ["Fly|Ride"] = 47.22, ["Neon"] = 39.37, ["Neon|Fly"] = 136.98, ["Neon|Ride"] = 51.19, ["Neon|Fly|Ride"] = 156.18, ["Mega"] = 236.25, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 382.65}},
    ["rbxassetid://15931761708"] = {name = "Desert Egg", prices = {["default"] = 26.25}},
    ["rbxassetid://17747001377"] = {name = "Majestic Pony", prices = {["default"] = 105, ["Fly"] = 375.9, ["Ride"] = 92.71, ["Fly|Ride"] = 254.86, ["Neon"] = 417.38, ["Neon|Ride"] = 347.61, ["Neon|Fly|Ride"] = 538.13, ["Mega|Fly|Ride"] = 2530.26}},
    ["rbxassetid://94487786469241"] = {name = "Vanilla Penguin", prices = {["default"] = 45.94, ["Fly"] = 183.75, ["Ride"] = 87.46, ["Fly|Ride"] = 173.25, ["Neon"] = 244.23, ["Neon|Fly"] = 254.83, ["Neon|Ride"] = 229.67, ["Neon|Fly|Ride"] = 424.8, ["Mega"] = 1119.34, ["Mega|Ride"] = 1128.89, ["Mega|Fly|Ride"] = 1021.56}},
    ["rbxassetid://6498256211"] = {name = "Octopus", prices = {["default"] = 20.46, ["Fly"] = 54.42, ["Ride"] = 27.43, ["Fly|Ride"] = 49.85, ["Neon"] = 148.59, ["Neon|Ride"] = 102.38, ["Neon|Fly|Ride"] = 142.26, ["Mega"] = 700.91, ["Mega|Fly|Ride"] = 638.3}},
    ["rbxassetid://110654583245787"] = {name = "Sea Turtle", prices = {["default"] = 2.63, ["Fly"] = 31.47, ["Ride"] = 15.91, ["Fly|Ride"] = 59.05, ["Neon"] = 23.61, ["Neon|Fly"] = 155.53, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 105, ["Mega"] = 110.25, ["Mega|Fly"] = 918.75, ["Mega|Ride"] = 174.07, ["Mega|Fly|Ride"] = 242.82}},
    ["rbxassetid://8596147681"] = {name = "Squid", prices = {["default"] = 7.87, ["Fly"] = 127.43, ["Ride"] = 18.38, ["Fly|Ride"] = 57.1, ["Neon"] = 63.73, ["Neon|Ride"] = 63.77, ["Neon|Fly|Ride"] = 129.55, ["Mega"] = 315, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 542.05}},
    ["rbxassetid://9226723356"] = {name = "Winged Horse", prices = {["default"] = 18.36, ["Fly"] = 19.69, ["Ride"] = 23.56, ["Fly|Ride"] = 42, ["Neon"] = 142.3, ["Neon|Fly"] = 169.89, ["Neon|Ride"] = 91.87, ["Neon|Fly|Ride"] = 105, ["Mega|Fly|Ride"] = 509.77}},
    ["rbxassetid://4733386633"] = {name = "Aussie Egg", prices = {["default"] = 208.46}},
    ["rbxassetid://121951206021245"] = {name = "Kiwi Kiwi", prices = {["default"] = 6.98, ["Ride"] = 126, ["Fly|Ride"] = 708.27, ["Neon"] = 87.94, ["Neon|Fly|Ride"] = 708.36, ["Mega"] = 567.11, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 707.3}},
    ["rbxassetid://9602676771"] = {name = "Diamond Albatross", prices = {["default"] = 128.63, ["Ride"] = 133.33, ["Fly|Ride"] = 365.29, ["Neon|Ride"] = 1416.69, ["Neon|Fly|Ride"] = 679.68}},
    ["rbxassetid://79965389436178"] = {name = "Sushi Penguin", prices = {["default"] = 39.38, ["Ride"] = 66.59, ["Fly|Ride"] = 164.07, ["Neon"] = 210, ["Neon|Ride"] = 312.77, ["Neon|Fly|Ride"] = 302.27, ["Mega"] = 853.12, ["Mega|Ride"] = 989.78, ["Mega|Fly|Ride"] = 846.57}},
    ["rbxassetid://126930507653265"] = {name = "Grim Dragon", prices = {["default"] = 616.88, ["Fly"] = 731.07, ["Ride"] = 645.75, ["Fly|Ride"] = 645.04, ["Neon|Ride"] = 2100, ["Neon|Fly|Ride"] = 1745.63, ["Mega|Fly|Ride"] = 7273.9}},
    ["rbxassetid://87328715505907"] = {name = "Silverback Gorilla", prices = {["default"] = 194.25, ["Ride"] = 236.25, ["Fly|Ride"] = 236.25, ["Neon"] = 969.26, ["Neon|Ride"] = 848.47, ["Neon|Fly|Ride"] = 1133.14, ["Mega"] = 8354.57, ["Mega|Fly|Ride"] = 4110.92}},
    ["rbxassetid://12733311267"] = {name = "Fool Egg", prices = {["default"] = 75.87}},
    ["rbxassetid://139472202653768"] = {name = "Admin Abuse Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://8938702589"] = {name = "Hawk", prices = {["default"] = 8.9, ["Fly"] = 26.25, ["Ride"] = 20.25, ["Fly|Ride"] = 48.57, ["Neon"] = 99.82, ["Neon|Fly"] = 288.75, ["Neon|Ride"] = 105.15, ["Neon|Fly|Ride"] = 111.57, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 351.75}},
    ["rbxassetid://8938703243"] = {name = "Fallow Deer", prices = {["default"] = 297.67, ["Fly"] = 403.52, ["Ride"] = 336, ["Fly|Ride"] = 436.58, ["Neon"] = 1141.88, ["Neon|Ride"] = 1094.63, ["Neon|Fly|Ride"] = 1401.82, ["Mega|Fly|Ride"] = 4005.2}},
    ["rbxassetid://4822753124"] = {name = "Diamond Egg", prices = {["default"] = 14.44}},
    ["rbxassetid://114823420678686"] = {name = "Dragonfruit Fox", prices = {["default"] = 45.94, ["Fly"] = 116.82, ["Ride"] = 105, ["Fly|Ride"] = 215.19, ["Neon"] = 402.3, ["Neon|Fly"] = 1200.82, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 498.75, ["Mega"] = 1573.69, ["Mega|Fly|Ride"] = 1297.04}},
    ["rbxassetid://102844319137806"] = {name = "Pineapple Owl", prices = {["default"] = 141.64, ["Ride"] = 164.07, ["Fly|Ride"] = 212.39, ["Neon|Ride"] = 848.53, ["Neon|Fly|Ride"] = 525}},
    ["rbxassetid://82296650763619"] = {name = "Angus Bull", prices = {["default"] = 5.51, ["Ride"] = 26.25, ["Fly|Ride"] = 70.22, ["Neon"] = 40.68, ["Neon|Ride"] = 62.55, ["Neon|Fly|Ride"] = 121.09, ["Mega"] = 240.19, ["Mega|Ride"] = 227.15, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://12917347755"] = {name = "Sunrise Duckling", prices = {["default"] = 9.18, ["Fly"] = 23.63, ["Ride"] = 28.7, ["Fly|Ride"] = 99.67, ["Neon"] = 72.19, ["Neon|Ride"] = 124.2, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 412.13, ["Mega|Ride"] = 581.98, ["Mega|Fly|Ride"] = 464.28}},
    ["rbxassetid://139217275750567"] = {name = "Winter Buck", prices = {["default"] = 13.7, ["Ride"] = 54.16, ["Fly|Ride"] = 143.07, ["Neon"] = 164.07, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 184.54, ["Mega"] = 315, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 708.36}},
    ["rbxassetid://114331718573822"] = {name = "Mochi Meow", prices = {["default"] = 4.31, ["Fly"] = 339.44, ["Ride"] = 39.35, ["Fly|Ride"] = 128.31, ["Neon"] = 16.53, ["Neon|Fly"] = 99.7, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 129.93, ["Mega"] = 109.86, ["Mega|Fly"] = 188.99, ["Mega|Ride"] = 133.41, ["Mega|Fly|Ride"] = 259.88}},
    ["rbxassetid://112560568221286"] = {name = "Strawberry Penguin", prices = {["default"] = 262.5, ["Fly"] = 423.7, ["Ride"] = 299.25, ["Fly|Ride"] = 357, ["Neon|Ride"] = 1548.33, ["Neon|Fly|Ride"] = 1706.25, ["Mega|Fly|Ride"] = 5660.33}},
    ["rbxassetid://116818749091454"] = {name = "Dango Penguins", prices = {["default"] = 48.51, ["Fly"] = 1050, ["Ride"] = 68.25, ["Fly|Ride"] = 199.66, ["Neon"] = 402.94, ["Neon|Ride"] = 393.37, ["Neon|Fly|Ride"] = 529.95, ["Mega"] = 1573.69, ["Mega|Ride"] = 1590.86, ["Mega|Fly|Ride"] = 1246.88}},
    ["rbxassetid://12480100169"] = {name = "Tree Kangaroo", prices = {["default"] = 45.93, ["Ride"] = 73.48, ["Fly|Ride"] = 78.73, ["Neon"] = 488.41, ["Neon|Ride"] = 464, ["Neon|Fly|Ride"] = 388.5, ["Mega"] = 1609.86, ["Mega|Ride"] = 1656.29, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://75106733244906"] = {name = "Golden Hummingbird", prices = {["default"] = 32.92, ["Fly"] = 52.5, ["Ride"] = 26.25, ["Fly|Ride"] = 113.64, ["Neon|Ride"] = 589.63, ["Neon|Fly|Ride"] = 480.02, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 1048.69}},
    ["rbxassetid://76354526914534"] = {name = "Frostclaw", prices = {["default"] = 19.67, ["Ride"] = 49.91, ["Fly|Ride"] = 78.75, ["Neon"] = 62.68, ["Neon|Ride"] = 89.25, ["Neon|Fly|Ride"] = 154.45, ["Mega"] = 353.06, ["Mega|Fly"] = 525, ["Mega|Ride"] = 378.58, ["Mega|Fly|Ride"] = 472.19}},
    ["rbxassetid://121712578077668"] = {name = "Blue Whale", prices = {["default"] = 2.63, ["Fly"] = 53.1, ["Ride"] = 15.74, ["Fly|Ride"] = 39.38, ["Neon"] = 12.95, ["Neon|Ride"] = 30.39, ["Neon|Fly|Ride"] = 124.68, ["Mega"] = 104.05, ["Mega|Fly"] = 169.93, ["Mega|Ride"] = 130.93, ["Mega|Fly|Ride"] = 248.47}},
    ["rbxassetid://76035105070441"] = {name = "Fairy Bat Dragon", prices = {["default"] = 853.13, ["Fly"] = 1089.46, ["Ride"] = 835.33, ["Fly|Ride"] = 892.5, ["Neon|Ride"] = 2274.72, ["Neon|Fly|Ride"] = 2016, ["Mega|Fly|Ride"] = 6561.19}},
    ["rbxassetid://105346917979221"] = {name = "Aurora Fox", prices = {["default"] = 194.25, ["Fly"] = 263.36, ["Ride"] = 195.83, ["Fly|Ride"] = 235.17, ["Neon|Ride"] = 847.3, ["Neon|Fly|Ride"] = 813.75, ["Mega"] = 10619.76, ["Mega|Ride"] = 5881.11, ["Mega|Fly|Ride"] = 2073.75}},
    ["rbxassetid://120475294381736"] = {name = "Glormy Hound", prices = {["default"] = 78.73, ["Ride"] = 117.89, ["Fly|Ride"] = 142.12, ["Neon"] = 283.53, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 459.38, ["Mega"] = 1640.63, ["Mega|Ride"] = 1338.1, ["Mega|Fly|Ride"] = 1392.81}},
    ["rbxassetid://15570696642"] = {name = "Glacier Kitsune", prices = {["default"] = 142.3, ["Fly"] = 313.26, ["Ride"] = 170.63, ["Fly|Ride"] = 202.44, ["Neon"] = 619.8, ["Neon|Ride"] = 726.41, ["Neon|Fly|Ride"] = 551.25, ["Mega"] = 5664.59, ["Mega|Fly|Ride"] = 2362.5}},
    ["rbxassetid://16548792521"] = {name = "Golden Hamster", prices = {["default"] = 21, ["Ride"] = 26.25, ["Fly|Ride"] = 62.13, ["Neon"] = 109.38, ["Neon|Ride"] = 126.36, ["Neon|Fly|Ride"] = 170.63, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 678.61}},
    ["rbxassetid://12935498875"] = {name = "Field Mouse", prices = {["default"] = 210, ["Ride"] = 248.07, ["Fly|Ride"] = 407.77, ["Neon"] = 1039.18, ["Neon|Ride"] = 1166.07, ["Neon|Fly|Ride"] = 1050, ["Mega"] = 5244.75, ["Mega|Fly|Ride"] = 3150}},
    ["rbxassetid://16548793509"] = {name = "Diamond Hamster", prices = {["default"] = 66.94, ["Fly"] = 105, ["Ride"] = 89.54, ["Fly|Ride"] = 157.49, ["Neon|Ride"] = 464.28}},
    ["rbxassetid://78823655016197"] = {name = "Jekyll Hydra", prices = {["default"] = 1260, ["Ride"] = 1246.88, ["Fly|Ride"] = 1114.31, ["Neon"] = 13125, ["Neon|Ride"] = 7080.2, ["Neon|Fly|Ride"] = 4758.74, ["Mega"] = 50974.8, ["Mega|Fly|Ride"] = 19823.9}},
    ["rbxassetid://96735424372947"] = {name = "Glormy Dolphin", prices = {["default"] = 8.07, ["Fly"] = 48.56, ["Ride"] = 21.29, ["Fly|Ride"] = 91.61, ["Neon"] = 26.24, ["Neon|Fly"] = 106.16, ["Neon|Ride"] = 76.63, ["Neon|Fly|Ride"] = 154.88, ["Mega"] = 212.63, ["Mega|Ride"] = 261.19, ["Mega|Fly|Ride"] = 359.89}},
    ["rbxassetid://16898331554"] = {name = "Princess Capuchin Monkey", prices = {["default"] = 38.06, ["Ride"] = 53.64, ["Fly|Ride"] = 303.91, ["Neon"] = 315, ["Neon|Ride"] = 196.75, ["Neon|Fly|Ride"] = 291.38, ["Mega"] = 708.36, ["Mega|Ride"] = 637.2, ["Mega|Fly|Ride"] = 985.52}},
    ["rbxassetid://4315743450"] = {name = "Queen Bee", prices = {["default"] = 52.74, ["Fly"] = 59.06, ["Ride"] = 61.68, ["Fly|Ride"] = 87.45, ["Neon|Ride"] = 410.82, ["Neon|Fly|Ride"] = 309.91, ["Mega|Fly|Ride"] = 1380.68}},
    ["rbxassetid://5067924789"] = {name = "Monkey King", prices = {["default"] = 2410.41, ["Ride"] = 734.98, ["Fly|Ride"] = 784.88, ["Neon|Fly|Ride"] = 3281.25, ["Mega|Fly|Ride"] = 15750}},
    ["rbxassetid://10284283561"] = {name = "Black-Chested Pheasant", prices = {["default"] = 525, ["Fly"] = 424.76, ["Ride"] = 450.23, ["Fly|Ride"] = 275.62, ["Neon|Ride"] = 1841.48, ["Neon|Fly|Ride"] = 1260, ["Mega|Fly|Ride"] = 7738.17}},
    ["rbxassetid://15504845135"] = {name = "Candy Hare", prices = {["default"] = 98.31, ["Fly"] = 142.3, ["Ride"] = 91.88, ["Fly|Ride"] = 194.38, ["Neon"] = 417.89, ["Neon|Ride"] = 421.32, ["Neon|Fly|Ride"] = 471.19, ["Mega"] = 4199.3, ["Mega|Ride"] = 2097.41, ["Mega|Fly|Ride"] = 1966.13}},
    ["rbxassetid://11758575657"] = {name = "Lunar Moon Bear", prices = {["default"] = 7.48, ["Fly"] = 71.15, ["Ride"] = 21, ["Fly|Ride"] = 71.15, ["Neon"] = 83.91, ["Neon|Ride"] = 92.87, ["Neon|Fly|Ride"] = 142.32, ["Mega"] = 695.63, ["Mega|Ride"] = 311.07, ["Mega|Fly|Ride"] = 707.3}},
    ["rbxassetid://10318105392"] = {name = "Green Butterfly", prices = {["default"] = 39.38, ["Fly"] = 55.22, ["Ride"] = 40.87, ["Fly|Ride"] = 68.25, ["Neon"] = 210, ["Neon|Fly"] = 283.49, ["Neon|Ride"] = 149.63, ["Neon|Fly|Ride"] = 216.66, ["Mega"] = 1133.14, ["Mega|Ride"] = 1210.67, ["Mega|Fly|Ride"] = 892.5}},
    ["rbxassetid://84813815094145"] = {name = "Mermicorn", prices = {["default"] = 771.75, ["Ride"] = 787.5, ["Fly|Ride"] = 860.99, ["Neon|Ride"] = 2939.99, ["Neon|Fly|Ride"] = 3018.75, ["Mega|Fly|Ride"] = 13619.26}},
    ["rbxassetid://4507163112"] = {name = "Christmas Egg", prices = {["default"] = 945}},
    ["rbxassetid://14689005829"] = {name = "Blazing Lion", prices = {["default"] = 4593.75, ["Ride"] = 4178.39, ["Fly|Ride"] = 3690.75, ["Neon|Ride"] = 30437.27, ["Neon|Fly|Ride"] = 22656.18, ["Mega|Fly|Ride"] = 90622.54}},
    ["rbxassetid://123647431892215"] = {name = "Hero Gibbon", prices = {["default"] = 139.01, ["Fly"] = 210.71, ["Ride"] = 424.76, ["Fly|Ride"] = 380.63, ["Neon"] = 851.82, ["Neon|Ride"] = 1133.14, ["Neon|Fly|Ride"] = 851.82, ["Mega"] = 5947.07, ["Mega|Fly|Ride"] = 3328.24}},
    ["rbxassetid://106457467498193"] = {name = "Scorching Kaijunior", prices = {["default"] = 65.63, ["Ride"] = 122.07, ["Fly|Ride"] = 157.5, ["Neon"] = 991.78, ["Neon|Ride"] = 393.37, ["Neon|Fly|Ride"] = 468.35, ["Mega|Ride"] = 2121.84, ["Mega|Fly|Ride"] = 3095.51}},
    ["rbxassetid://10926054030"] = {name = "Chimera", prices = {["default"] = 7.87, ["Fly"] = 46.45, ["Ride"] = 19.67, ["Fly|Ride"] = 44.63, ["Neon"] = 49.88, ["Neon|Fly"] = 328.13, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 154.88, ["Mega"] = 567.11, ["Mega|Ride"] = 594.71, ["Mega|Fly|Ride"] = 619.6}},
    ["rbxassetid://9490242683"] = {name = "Golden King Penguin", prices = {["default"] = 17.56, ["Fly"] = 40.37, ["Ride"] = 27.57, ["Fly|Ride"] = 52.5, ["Neon"] = 99.84, ["Neon|Ride"] = 208.69, ["Neon|Fly|Ride"] = 283.57, ["Mega"] = 1312.5, ["Mega|Ride"] = 679.68, ["Mega|Fly|Ride"] = 732.78}},
    ["rbxassetid://17119623510"] = {name = "Mushroom Friend", prices = {["default"] = 14.44, ["Fly"] = 142.3, ["Ride"] = 25.35, ["Fly|Ride"] = 104.81, ["Neon"] = 105.13, ["Neon|Ride"] = 108.57, ["Neon|Fly|Ride"] = 137.44, ["Mega|Ride"] = 468.35, ["Mega|Fly|Ride"] = 509.77}},
    ["rbxassetid://17174656536"] = {name = "Golden Tortoise Beetle", prices = {["default"] = 3.89, ["Fly"] = 39.38, ["Ride"] = 19.69, ["Fly|Ride"] = 71.15, ["Neon"] = 32.81, ["Neon|Ride"] = 40.47, ["Neon|Fly|Ride"] = 155.81, ["Mega"] = 210, ["Mega|Fly|Ride"] = 330.75}},
    ["rbxassetid://84310117840681"] = {name = "Super Saru", prices = {["default"] = 24.93, ["Ride"] = 35.2, ["Fly|Ride"] = 96.35, ["Neon"] = 98.44, ["Neon|Ride"] = 286.5, ["Neon|Fly|Ride"] = 249.38, ["Mega"] = 656.25, ["Mega|Ride"] = 747.65, ["Mega|Fly|Ride"] = 737.03}},
    ["rbxassetid://77177643028234"] = {name = "Phantom Dragon", prices = {["default"] = 189, ["Fly"] = 236.25, ["Ride"] = 211.32, ["Fly|Ride"] = 236.25, ["Neon"] = 728.1, ["Neon|Fly"] = 669.38, ["Neon|Ride"] = 681.19, ["Neon|Fly|Ride"] = 695.63, ["Mega"] = 5664.59, ["Mega|Ride"] = 4247.91, ["Mega|Fly|Ride"] = 2903.45}},
    ["rbxassetid://6245080265"] = {name = "Metal Ox", prices = {["default"] = 2.1, ["Fly"] = 14.96, ["Ride"] = 11.81, ["Fly|Ride"] = 36.75, ["Neon"] = 15.74, ["Neon|Fly"] = 63.72, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 73.48, ["Mega"] = 157.5, ["Mega|Ride"] = 197.03, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://3181728194"] = {name = "Unicorn", prices = {["default"] = 30.79, ["Fly"] = 106.77, ["Ride"] = 57.31, ["Fly|Ride"] = 108.94, ["Neon"] = 164.07, ["Neon|Ride"] = 167.98, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 566.11, ["Mega|Ride"] = 523.17, ["Mega|Fly|Ride"] = 556.5}},
    ["rbxassetid://4708551322"] = {name = "Turtle", prices = {["default"] = 767.82, ["Ride"] = 730.31, ["Fly|Ride"] = 755.34, ["Neon|Ride"] = 1786.32, ["Neon|Fly|Ride"] = 1470, ["Mega|Fly|Ride"] = 3543.75}},
    ["rbxassetid://5721844281"] = {name = "T-Rex", prices = {["default"] = 26.23, ["Fly"] = 74.01, ["Ride"] = 32.81, ["Fly|Ride"] = 76.01, ["Neon"] = 127.43, ["Neon|Fly"] = 464.27, ["Neon|Ride"] = 90.57, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 1575, ["Mega|Fly|Ride"] = 643}},
    ["rbxassetid://16127039676"] = {name = "Midnight Dragon", prices = {["default"] = 240.19, ["Fly"] = 273.95, ["Ride"] = 209.79, ["Fly|Ride"] = 274.58, ["Neon|Fly|Ride"] = 997.5}},
    ["rbxassetid://7734925172"] = {name = "Halloween White Ghost Dragon", prices = {["default"] = 123.44, ["Fly"] = 116.81, ["Ride"] = 102.38, ["Fly|Ride"] = 137.82, ["Neon"] = 630.03, ["Neon|Fly"] = 645.53, ["Neon|Ride"] = 525.7, ["Neon|Fly|Ride"] = 511.88, ["Mega|Fly|Ride"] = 1968.75}},
    ["rbxassetid://18508016126"] = {name = "Bush Elephant", prices = {["default"] = 524.48, ["Ride"] = 590.47, ["Fly|Ride"] = 748.13, ["Neon"] = 2068.49, ["Neon|Fly|Ride"] = 2097.41, ["Mega|Fly|Ride"] = 6938.96}},
    ["rbxassetid://78218981883168"] = {name = "Coconut Friend", prices = {["default"] = 17, ["Ride"] = 40.58, ["Neon"] = 83.71, ["Neon|Fly"] = 278.57, ["Neon|Ride"] = 72.12, ["Neon|Fly|Ride"] = 167.81, ["Mega"] = 318.61, ["Mega|Ride"] = 358.97, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://4184878050"] = {name = "Evil Unicorn", prices = {["default"] = 3478.13, ["Fly"] = 3939.31, ["Ride"] = 4200, ["Fly|Ride"] = 3412.49, ["Neon"] = 14703.53, ["Neon|Fly|Ride"] = 5248.69, ["Mega|Fly|Ride"] = 25402.13}},
    ["rbxassetid://103896000727935"] = {name = "Aestus", prices = {["default"] = 67.54, ["Fly"] = 113.6, ["Ride"] = 74.82, ["Fly|Ride"] = 106.31, ["Neon"] = 301.88, ["Neon|Fly"] = 417.84, ["Neon|Ride"] = 325, ["Neon|Fly|Ride"] = 431.84, ["Mega|Fly|Ride"] = 1351.88}},
    ["rbxassetid://9922229151"] = {name = "Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 38.24, ["Ride"] = 20.88, ["Fly|Ride"] = 70.09, ["Neon"] = 14.43, ["Neon|Fly"] = 28.69, ["Neon|Ride"] = 28.69, ["Neon|Fly|Ride"] = 71.16, ["Mega"] = 111.54, ["Mega|Fly"] = 452.82, ["Mega|Ride"] = 152.57, ["Mega|Fly|Ride"] = 197.03}},
    ["rbxassetid://82820245821381"] = {name = "Temple Friend", prices = {["default"] = 2.63, ["Ride"] = 28.69, ["Fly|Ride"] = 155.56, ["Neon"] = 13.13, ["Neon|Ride"] = 63.73, ["Neon|Fly|Ride"] = 292.43, ["Mega"] = 124.69, ["Mega|Ride"] = 180.55, ["Mega|Fly|Ride"] = 424.8}},
    ["rbxassetid://6404812861"] = {name = "Diamond Ladybug", prices = {["default"] = 40.37, ["Fly"] = 40.31, ["Ride"] = 35.44, ["Fly|Ride"] = 45.61, ["Neon|Fly|Ride"] = 210, ["Mega|Fly|Ride"] = 1102.35}},
    ["rbxassetid://107535752953647"] = {name = "Strawberry Tortle", prices = {["default"] = 469.88, ["Ride"] = 564.38, ["Fly|Ride"] = 773.04, ["Neon"] = 5250, ["Neon|Ride"] = 3257.09, ["Neon|Fly|Ride"] = 3716.92, ["Mega"] = 15711.93, ["Mega|Fly|Ride"] = 10903.31}},
    ["rbxassetid://95844539868957"] = {name = "Amethyst Penguin", prices = {["default"] = 3937.5, ["Ride"] = 4643.22, ["Fly|Ride"] = 3673.69}},
    ["rbxassetid://6240249282"] = {name = "Guardian Lion", prices = {["default"] = 14.41, ["Fly"] = 26.66, ["Ride"] = 19.69, ["Fly|Ride"] = 34.92, ["Neon"] = 452.12, ["Neon|Ride"] = 139.2, ["Neon|Fly|Ride"] = 91.8, ["Mega"] = 552.25, ["Mega|Ride"] = 2033.5, ["Mega|Fly|Ride"] = 616.33}},
    ["rbxassetid://11496077150"] = {name = "Ice Moth Dragon", prices = {["default"] = 14.43, ["Fly"] = 39.38, ["Ride"] = 27.26, ["Fly|Ride"] = 78.75, ["Neon"] = 109.13, ["Neon|Fly"] = 212.36, ["Neon|Ride"] = 71.16, ["Neon|Fly|Ride"] = 143.94, ["Mega"] = 420.74, ["Mega|Ride"] = 420.56, ["Mega|Fly|Ride"] = 413.44}},
    ["rbxassetid://5862774166"] = {name = "Skele-Rex", prices = {["default"] = 34.12, ["Fly"] = 65.61, ["Ride"] = 38.06, ["Fly|Ride"] = 77.44, ["Neon"] = 295.17, ["Neon|Ride"] = 250.69, ["Neon|Fly|Ride"] = 237.69, ["Mega|Fly|Ride"] = 826.06}},
    ["rbxassetid://11773429123"] = {name = "Nessie", prices = {["default"] = 191.63, ["Ride"] = 198.45, ["Fly|Ride"] = 233.4, ["Neon"] = 821.88, ["Neon|Ride"] = 918.75, ["Neon|Fly|Ride"] = 807.19, ["Mega"] = 10619.76, ["Mega|Fly|Ride"] = 3148.69}},
    ["rbxassetid://121782270350526"] = {name = "Dark Choccybunny", prices = {["default"] = 3.93, ["Ride"] = 31.47, ["Fly|Ride"] = 105, ["Neon"] = 16.21, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 98.44, ["Neon|Fly|Ride"] = 155.55, ["Mega"] = 111.06, ["Mega|Ride"] = 132.45, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://129591977577854"] = {name = "Ballet Swan", prices = {["default"] = 133.14, ["Fly"] = 239.99, ["Ride"] = 150.93, ["Fly|Ride"] = 209.9, ["Neon|Ride"] = 711.38, ["Neon|Fly|Ride"] = 772.07, ["Mega"] = 3494.97, ["Mega|Ride"] = 3253.91, ["Mega|Fly|Ride"] = 2493.74}},
    ["rbxassetid://9669227320"] = {name = "Zodiac Minion Chick", prices = {["default"] = 2.1, ["Fly"] = 20.14, ["Ride"] = 14.44, ["Fly|Ride"] = 43.32, ["Neon"] = 17.07, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 212.41, ["Mega|Ride"] = 254.89, ["Mega|Fly|Ride"] = 288.74}},
    ["rbxassetid://13462536955"] = {name = "Caelum Cervi", prices = {["default"] = 213.94, ["Fly"] = 322.22, ["Ride"] = 278.24, ["Fly|Ride"] = 220.5, ["Neon"] = 1548.48, ["Neon|Fly|Ride"] = 1302, ["Mega"] = 10619.76, ["Mega|Fly|Ride"] = 4041.98}},
    ["rbxassetid://10137833794"] = {name = "Green-Chested Pheasant", prices = {["default"] = 9.17, ["Fly"] = 28.69, ["Ride"] = 24.05, ["Fly|Ride"] = 79.66, ["Neon"] = 77.44, ["Neon|Fly"] = 294.82, ["Neon|Ride"] = 140.2, ["Neon|Fly|Ride"] = 157.19, ["Mega|Ride"] = 594.71, ["Mega|Fly|Ride"] = 505.52}},
    ["rbxassetid://16994954002"] = {name = "Brachiosaurus", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Fly|Ride"] = 52.5, ["Neon"] = 9.18, ["Neon|Fly"] = 170.63, ["Neon|Ride"] = 21.25, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 50.69, ["Mega|Fly"] = 424.8, ["Mega|Ride"] = 65.62, ["Mega|Fly|Ride"] = 198.18}},
    ["rbxassetid://121938982134212"] = {name = "Gecko Ducky", prices = {["default"] = 2.1, ["Ride"] = 42.49, ["Neon"] = 3.68, ["Mega"] = 24.52, ["Mega|Fly|Ride"] = 134.89}},
    ["rbxassetid://17649624018"] = {name = "Kid Goat", prices = {["default"] = 3.67, ["Fly"] = 19.69, ["Ride"] = 23, ["Fly|Ride"] = 141.03, ["Neon"] = 6.03, ["Neon|Ride"] = 44.54, ["Neon|Fly|Ride"] = 100.91, ["Mega"] = 57.74, ["Mega|Fly"] = 154756.08, ["Mega|Ride"] = 84.77, ["Mega|Fly|Ride"] = 164.06}},
    ["rbxassetid://4440867127"] = {name = "Chicken", prices = {["default"] = 59.61, ["Fly"] = 112.58, ["Ride"] = 87.83, ["Fly|Ride"] = 154.98, ["Neon"] = 249.37, ["Neon|Ride"] = 275.36, ["Neon|Fly|Ride"] = 340.92, ["Mega|Ride"] = 1246.88, ["Mega|Fly|Ride"] = 997.5}},
    ["rbxassetid://5721844165"] = {name = "Tasmanian Tiger", prices = {["default"] = 2.1, ["Fly"] = 45.82, ["Ride"] = 24.44, ["Fly|Ride"] = 32.82, ["Neon"] = 8.51, ["Neon|Ride"] = 20.37, ["Neon|Fly|Ride"] = 133.54, ["Mega"] = 129.84, ["Mega|Ride"] = 103.69}},
    ["rbxassetid://14146063876"] = {name = "Cockroach", prices = {["default"] = 14.3, ["Ride"] = 49.88, ["Neon"] = 57.28, ["Neon|Ride"] = 122.07, ["Mega"] = 381.27, ["Mega|Ride"] = 419.49, ["Mega|Fly|Ride"] = 567.11}},
    ["rbxassetid://135555287601448"] = {name = "Rubber Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 30.9, ["Neon|Fly|Ride"] = 241.02, ["Mega"] = 14.44, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 142.32}},
    ["rbxassetid://9664487060"] = {name = "Ant", prices = {["default"] = 2.1, ["Fly"] = 15.53, ["Ride"] = 15.85, ["Fly|Ride"] = 36.11, ["Neon"] = 2.1, ["Neon|Fly"] = 15.75, ["Neon|Ride"] = 10.45, ["Neon|Fly|Ride"] = 65.61, ["Mega"] = 13.89, ["Mega|Fly"] = 41.43, ["Mega|Ride"] = 19.69, ["Mega|Fly|Ride"] = 26.24}},
    ["rbxassetid://3293758505"] = {name = "Otter", prices = {["default"] = 2.1, ["Fly"] = 21.25, ["Ride"] = 9.19, ["Fly|Ride"] = 44.12, ["Neon"] = 2.1, ["Neon|Fly"] = 39.35, ["Neon|Ride"] = 13.1, ["Neon|Fly|Ride"] = 39.37, ["Mega"] = 15.91, ["Mega|Ride"] = 42.47, ["Mega|Fly|Ride"] = 111.99}},
    ["rbxassetid://79698905581979"] = {name = "Ms. Muffet", prices = {["default"] = 2.1, ["Neon"] = 2.37, ["Mega"] = 13.13, ["Mega|Fly"] = 91.34, ["Mega|Ride"] = 54.03, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://13620861015"] = {name = "Flying Fish", prices = {["default"] = 2.1, ["Fly"] = 31.87, ["Ride"] = 13.99, ["Fly|Ride"] = 107.63, ["Neon"] = 6.38, ["Neon|Ride"] = 48.55, ["Neon|Fly|Ride"] = 73.43, ["Mega"] = 19.55, ["Mega|Fly"] = 91.87, ["Mega|Ride"] = 49.93, ["Mega|Fly|Ride"] = 107.89}},
    ["rbxassetid://100439668574210"] = {name = "Jiggly Jerboa", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 140.63, ["Mega"] = 14.42, ["Mega|Ride"] = 86.61, ["Mega|Fly|Ride"] = 212.41}},
    ["rbxassetid://14815828879"] = {name = "Ghost", prices = {["default"] = 2.1, ["Fly"] = 23.63, ["Ride"] = 11.82, ["Fly|Ride"] = 45.09, ["Neon"] = 5.25, ["Neon|Fly"] = 21.15, ["Neon|Ride"] = 20.83, ["Neon|Fly|Ride"] = 66.85, ["Mega"] = 35.35, ["Mega|Fly"] = 84.83, ["Mega|Ride"] = 55.76, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://140565380261180"] = {name = "Galapagos Sea Lion", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Fly"] = 19.69, ["Neon|Ride"] = 16.25, ["Neon|Fly|Ride"] = 309.91, ["Mega"] = 11.71, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://14146188240"] = {name = "Bluebottle Fly", prices = {["default"] = 2.1, ["Fly|Ride"] = 282.47, ["Neon"] = 21.21, ["Mega"] = 140.44, ["Mega|Ride"] = 169.93, ["Mega|Fly|Ride"] = 198.61}},
    ["rbxassetid://15930540035"] = {name = "Sandfish", prices = {["default"] = 2.1, ["Ride"] = 56.43, ["Neon"] = 31.87}},
    ["rbxassetid://74774507671765"] = {name = "Island Tarsier", prices = {["default"] = 2.1, ["Ride"] = 25.5, ["Neon"] = 2.1, ["Neon|Ride"] = 34.1, ["Mega"] = 17.07, ["Mega|Ride"] = 47.25, ["Mega|Fly|Ride"] = 279.32}},
    ["rbxassetid://9678196095"] = {name = "Mouse", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 13.02, ["Neon"] = 2.1, ["Neon|Fly"] = 32.86, ["Neon|Ride"] = 15.72, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 12.53, ["Mega|Fly"] = 53.11, ["Mega|Ride"] = 21, ["Mega|Fly|Ride"] = 62.91}},
    ["rbxassetid://100695038890951"] = {name = "Basic Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13104111122"] = {name = "Piranha", prices = {["default"] = 2.1, ["Fly"] = 72.19, ["Ride"] = 218.19, ["Fly|Ride"] = 59.07, ["Neon"] = 15.93, ["Mega"] = 157.5, ["Mega|Fly"] = 283.57, ["Mega|Ride"] = 487.49}},
    ["rbxassetid://110856597065248"] = {name = "Bakeneko", prices = {["default"] = 2.1, ["Ride"] = 23.38, ["Fly|Ride"] = 78.73, ["Neon"] = 3.93, ["Neon|Ride"] = 30.8, ["Mega"] = 23.63, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 157.84}},
    ["rbxassetid://128979941112615"] = {name = "Dirty Ducky", prices = {["default"] = 6.39, ["Ride"] = 59.07, ["Neon"] = 7.87, ["Neon|Fly|Ride"] = 142.32, ["Mega"] = 66.83, ["Mega|Ride"] = 84.97, ["Mega|Fly|Ride"] = 334.28}},
    ["rbxassetid://12479656052"] = {name = "Maleo Bird", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 22.05, ["Fly|Ride"] = 193.27, ["Neon"] = 8.81, ["Neon|Fly"] = 91.71, ["Neon|Ride"] = 42.49, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 42.49, ["Mega|Fly|Ride"] = 424.8}},
    ["rbxassetid://3200646599"] = {name = "Cat", prices = {["default"] = 2.1, ["Fly"] = 11.82, ["Ride"] = 12.71, ["Fly|Ride"] = 19.69, ["Neon"] = 2.1, ["Neon|Fly"] = 13.02, ["Neon|Ride"] = 11.81, ["Neon|Fly|Ride"] = 42.49, ["Mega"] = 11.81, ["Mega|Fly"] = 28.69, ["Mega|Ride"] = 15.94, ["Mega|Fly|Ride"] = 44.62}},
    ["rbxassetid://12479810452"] = {name = "Bali Starling", prices = {["default"] = 2.1, ["Fly"] = 26.17, ["Ride"] = 27.57, ["Fly|Ride"] = 40.69, ["Neon"] = 12.74, ["Neon|Ride"] = 106.16, ["Neon|Fly|Ride"] = 63.73, ["Mega"] = 154.88, ["Mega|Ride"] = 70.88, ["Mega|Fly|Ride"] = 140.2}},
    ["rbxassetid://9982819219"] = {name = "Dugong", prices = {["default"] = 2.1, ["Fly"] = 112.88, ["Neon"] = 73.48, ["Neon|Ride"] = 91.23, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 278.15, ["Mega|Ride"] = 269, ["Mega|Fly|Ride"] = 521.73}},
    ["rbxassetid://3181727229"] = {name = "Buffalo", prices = {["default"] = 2.1, ["Fly"] = 14.26, ["Ride"] = 11.1, ["Fly|Ride"] = 19.69, ["Neon"] = 2.1, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 13.62, ["Neon|Fly|Ride"] = 42, ["Mega"] = 18.1, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 23.63, ["Mega|Fly|Ride"] = 72.58}},
    ["rbxassetid://99694153348188"] = {name = "Urchin", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Neon"] = 7.74, ["Neon|Fly"] = 78.59, ["Neon|Ride"] = 26.24, ["Neon|Fly|Ride"] = 105, ["Mega"] = 34.31, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://84089584046947"] = {name = "Blue Butterfly", prices = {["default"] = 2.1, ["Ride"] = 28.88, ["Fly|Ride"] = 131.25, ["Neon"] = 4.72, ["Neon|Fly"] = 75.39, ["Neon|Ride"] = 81.38, ["Neon|Fly|Ride"] = 309.91, ["Mega"] = 23.63, ["Mega|Ride"] = 46.12, ["Mega|Fly|Ride"] = 162.75}},
    ["rbxassetid://124485808787576"] = {name = "Tegu", prices = {["default"] = 2.1, ["Fly"] = 121.06, ["Ride"] = 9.19, ["Fly|Ride"] = 33.94, ["Neon"] = 2.1, ["Neon|Fly"] = 42.49, ["Neon|Ride"] = 26.17, ["Neon|Fly|Ride"] = 3150, ["Mega"] = 11.68, ["Mega|Fly"] = 42.49, ["Mega|Ride"] = 36.54, ["Mega|Fly|Ride"] = 85.32}},
    ["rbxassetid://8938703774"] = {name = "Bullfrog", prices = {["default"] = 2.1, ["Ride"] = 14.44, ["Fly|Ride"] = 77.44, ["Neon"] = 7.87, ["Neon|Fly"] = 42.49, ["Neon|Ride"] = 15.91, ["Neon|Fly|Ride"] = 97.72, ["Mega"] = 127.25, ["Mega|Fly"] = 75.42, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 496.77}},
    ["rbxassetid://102746202827395"] = {name = "Hopbop", prices = {["default"] = 2.1, ["Ride"] = 15.73, ["Neon"] = 5.2, ["Neon|Ride"] = 36.12, ["Mega"] = 38.11, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 185.72}},
    ["rbxassetid://6498255997"] = {name = "Stingray", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 12.69, ["Fly|Ride"] = 42.49, ["Neon"] = 4.76, ["Neon|Fly"] = 71.06, ["Neon|Ride"] = 12.76, ["Neon|Fly|Ride"] = 46.44, ["Mega|Fly"] = 65.63, ["Mega|Ride"] = 84.97, ["Mega|Fly|Ride"] = 112.22}},
    ["rbxassetid://13104106555"] = {name = "Mosquito", prices = {["default"] = 2.1, ["Ride"] = 112.58, ["Neon"] = 59.05, ["Mega"] = 296.63, ["Mega|Ride"] = 368.52, ["Mega|Fly|Ride"] = 1168.19}},
    ["rbxassetid://5721843483"] = {name = "Ground Sloth", prices = {["default"] = 2.1, ["Fly"] = 15.94, ["Ride"] = 11.81, ["Fly|Ride"] = 56.44, ["Neon"] = 7.65, ["Neon|Fly"] = 82.83, ["Neon|Ride"] = 19.09, ["Neon|Fly|Ride"] = 139.72, ["Mega"] = 141.75, ["Mega|Ride"] = 118.31, ["Mega|Fly|Ride"] = 313.59}},
    ["rbxassetid://4506925908"] = {name = "Robin", prices = {["default"] = 3.93, ["Fly"] = 11.82, ["Ride"] = 17.41, ["Fly|Ride"] = 39.48, ["Neon"] = 13.13, ["Neon|Fly"] = 19.62, ["Neon|Ride"] = 17.42, ["Neon|Fly|Ride"] = 108.21, ["Mega"] = 161.44, ["Mega|Fly|Ride"] = 194.24}},
    ["rbxassetid://10382786163"] = {name = "Sado Mole", prices = {["default"] = 2.1, ["Fly"] = 80.07, ["Ride"] = 26.25, ["Fly|Ride"] = 105, ["Neon"] = 39.3, ["Neon|Fly"] = 184.75, ["Mega"] = 283.57, ["Mega|Ride"] = 105}},
    ["rbxassetid://14471275373"] = {name = "Ash Zebra", prices = {["default"] = 8.71, ["Neon"] = 155.56, ["Mega|Ride"] = 346.22, ["Mega|Fly|Ride"] = 526.76}},
    ["rbxassetid://15923574361"] = {name = "Armadillo", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Neon"] = 19.43, ["Mega"] = 278.25, ["Mega|Ride"] = 368.52}},
    ["rbxassetid://15921927876"] = {name = "Coyote", prices = {["default"] = 8.51, ["Fly"] = 65.63, ["Ride"] = 43.31, ["Fly|Ride"] = 78.75, ["Neon|Ride"] = 157.49, ["Mega"] = 464.28, ["Mega|Ride"] = 170.63, ["Mega|Fly|Ride"] = 283.57}},
    ["rbxassetid://74353184935672"] = {name = "Sheepdog Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.61, ["Neon|Ride"] = 34.13, ["Mega"] = 14.32, ["Mega|Fly"] = 142.32, ["Mega|Ride"] = 84.97, ["Mega|Fly|Ride"] = 707.44}},
    ["rbxassetid://4748889845"] = {name = "Easter 2020 Egg", prices = {["default"] = 53.8}},
    ["rbxassetid://4752655872"] = {name = "Chick", prices = {["default"] = 5.24, ["Fly"] = 18.52, ["Ride"] = 23.23, ["Fly|Ride"] = 41.99, ["Neon"] = 15.75, ["Neon|Ride"] = 37.05, ["Neon|Fly|Ride"] = 72.19, ["Mega"] = 333.47, ["Mega|Ride"] = 245.34, ["Mega|Fly|Ride"] = 310.1}},
    ["rbxassetid://17174085645"] = {name = "Garden Snake", prices = {["default"] = 2.1, ["Fly"] = 15.94, ["Ride"] = 15.94, ["Fly|Ride"] = 42.49, ["Neon"] = 2.63, ["Neon|Ride"] = 39.19, ["Neon|Fly|Ride"] = 77.79, ["Mega"] = 22.97, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://17661844380"] = {name = "Show Pony", prices = {["default"] = 2.1, ["Ride"] = 157.5, ["Fly|Ride"] = 387.72, ["Neon"] = 5.24, ["Neon|Ride"] = 26.25, ["Mega"] = 33.8, ["Mega|Ride"] = 54.11, ["Mega|Fly|Ride"] = 116.62}},
    ["rbxassetid://8077196440"] = {name = "Walrus", prices = {["default"] = 2.1, ["Fly"] = 45.94, ["Ride"] = 14.43, ["Neon"] = 13.13, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 86.63, ["Mega"] = 100.99, ["Mega|Ride"] = 127.45, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://13104118499"] = {name = "Liger", prices = {["default"] = 13.11, ["Neon|Fly|Ride"] = 172.6, ["Mega"] = 261.85}},
    ["rbxassetid://120937667166493"] = {name = "Aye Aye", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 35.44, ["Mega"] = 11.82, ["Mega|Fly"] = 118.13, ["Mega|Ride"] = 35.44, ["Mega|Fly|Ride"] = 132.56}},
    ["rbxassetid://3199974297"] = {name = "Cracked Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15348350458"] = {name = "Beluga Whale", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 15.91, ["Fly|Ride"] = 57.36, ["Neon"] = 3.94, ["Neon|Fly"] = 29.27, ["Neon|Ride"] = 20.2, ["Neon|Fly|Ride"] = 66.85, ["Mega"] = 38.19, ["Mega|Fly"] = 92.87, ["Mega|Ride"] = 40.69, ["Mega|Fly|Ride"] = 110.15}},
    ["rbxassetid://7126719464"] = {name = "Wolpertinger", prices = {["default"] = 2.1, ["Ride"] = 15.79, ["Fly|Ride"] = 44.63, ["Neon"] = 3.66, ["Neon|Fly"] = 71.15, ["Neon|Ride"] = 19.38, ["Neon|Fly|Ride"] = 44.08, ["Mega"] = 84.97, ["Mega|Fly|Ride"] = 100.23}},
    ["rbxassetid://125112456358906"] = {name = "Frankenfeline", prices = {["default"] = 2.1, ["Fly"] = 95.59, ["Ride"] = 105.77, ["Neon"] = 3.94, ["Neon|Ride"] = 23.38, ["Neon|Fly|Ride"] = 65.62, ["Mega"] = 19.69, ["Mega|Fly"] = 42.49, ["Mega|Ride"] = 33.34, ["Mega|Fly|Ride"] = 106.21}},
    ["rbxassetid://80556114592490"] = {name = "Japanese Snow Fairy", prices = {["default"] = 2.1, ["Ride"] = 39.38, ["Neon"] = 3.68, ["Neon|Ride"] = 71.16, ["Neon|Fly|Ride"] = 127.45, ["Mega"] = 13.12, ["Mega|Fly"] = 52.5, ["Mega|Ride"] = 57.37, ["Mega|Fly|Ride"] = 154.88}},
    ["rbxassetid://124671555129102"] = {name = "Ratatoskr", prices = {["default"] = 2.1, ["Fly"] = 19.67, ["Ride"] = 19.69, ["Fly|Ride"] = 41.91, ["Neon"] = 5.25, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 51.1, ["Mega"] = 20.9, ["Mega|Ride"] = 39.51, ["Mega|Fly|Ride"] = 65.34}},
    ["rbxassetid://116184296449988"] = {name = "Pinkypillar", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 15.75, ["Mega|Ride"] = 254.89}},
    ["rbxassetid://74353532164157"] = {name = "Red Panda Ducky", prices = {["default"] = 2.1, ["Neon"] = 3.92, ["Neon|Fly"] = 63.72, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 420, ["Mega"] = 21, ["Mega|Fly"] = 31.36, ["Mega|Ride"] = 262.5}},
    ["rbxassetid://4708551264"] = {name = "Bandicoot", prices = {["default"] = 2.1, ["Fly"] = 23.25, ["Ride"] = 13.77, ["Fly|Ride"] = 105, ["Neon"] = 3.92, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 26.25, ["Mega"] = 31.84, ["Mega|Ride"] = 39.48, ["Mega|Fly|Ride"] = 88.52}},
    ["rbxassetid://12480314681"] = {name = "Malaysian Tapir", prices = {["default"] = 4.96, ["Ride"] = 59.07, ["Fly|Ride"] = 155.56, ["Neon"] = 99.7, ["Mega"] = 393.75, ["Mega|Ride"] = 460.04, ["Mega|Fly|Ride"] = 567.11}},
    ["rbxassetid://17482380743"] = {name = "Classic Teapot", prices = {["default"] = 2.1, ["Fly"] = 42, ["Ride"] = 54.16, ["Fly|Ride"] = 157.5, ["Neon"] = 93.35, ["Mega"] = 424.8, ["Mega|Ride"] = 343.23, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://14146142724"] = {name = "Mongoose", prices = {["default"] = 2.63, ["Ride"] = 19.69, ["Fly|Ride"] = 377.58, ["Neon"] = 22.32, ["Neon|Ride"] = 101.97, ["Mega"] = 249.38, ["Mega|Ride"] = 155.4, ["Mega|Fly|Ride"] = 472.4}},
    ["rbxassetid://3181727351"] = {name = "Dog", prices = {["default"] = 2.1, ["Fly"] = 9.19, ["Ride"] = 15.75, ["Fly|Ride"] = 24.94, ["Neon"] = 2.1, ["Neon|Fly"] = 10.37, ["Neon|Ride"] = 10.5, ["Neon|Fly|Ride"] = 31.86, ["Mega"] = 12.99, ["Mega|Fly"] = 24.62, ["Mega|Ride"] = 15.74, ["Mega|Fly|Ride"] = 44.09}},
    ["rbxassetid://14267322852"] = {name = "Angelfish", prices = {["default"] = 2.1, ["Ride"] = 55.13, ["Neon"] = 10.65, ["Neon|Fly"] = 142.29, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 68.19, ["Mega|Ride"] = 155.55}},
    ["rbxassetid://110130591707207"] = {name = "California Condor", prices = {["default"] = 2.1, ["Fly"] = 15.94, ["Ride"] = 31.49, ["Neon"] = 2.1, ["Neon|Fly"] = 20.19, ["Neon|Ride"] = 31.87, ["Neon|Fly|Ride"] = 78.94, ["Mega"] = 11.82, ["Mega|Ride"] = 45.62, ["Mega|Fly|Ride"] = 205.2}},
    ["rbxassetid://123567499475377"] = {name = "Forest Sprite", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Fly"] = 60.9, ["Mega"] = 15.74, ["Mega|Fly"] = 48.86, ["Mega|Ride"] = 74.16, ["Mega|Fly|Ride"] = 212.41}},
    ["rbxassetid://8663441035"] = {name = "Lunar White Tiger", prices = {["default"] = 2.1, ["Fly"] = 19.67, ["Ride"] = 17.07, ["Fly|Ride"] = 40.8, ["Neon"] = 9.17, ["Neon|Fly"] = 77.62, ["Neon|Ride"] = 21.25, ["Neon|Fly|Ride"] = 57.93, ["Mega"] = 111.43, ["Mega|Ride"] = 223.13, ["Mega|Fly|Ride"] = 213.21}},
    ["rbxassetid://16000498338"] = {name = "Groundhog", prices = {["default"] = 149.56, ["Ride"] = 220.77, ["Fly|Ride"] = 267.61, ["Neon"] = 1416.52, ["Neon|Ride"] = 991.9, ["Neon|Fly|Ride"] = 787.5, ["Mega"] = 8495.81, ["Mega|Fly|Ride"] = 2700.62}},
    ["rbxassetid://73268582142443"] = {name = "Kelp Raider", prices = {["default"] = 2.1, ["Fly|Ride"] = 52.5, ["Neon"] = 11.34, ["Neon|Ride"] = 48.76, ["Mega"] = 62.58, ["Mega|Ride"] = 93.47, ["Mega|Fly|Ride"] = 393.65}},
    ["rbxassetid://16369178617"] = {name = "Ornate Horned Frog", prices = {["default"] = 3.93, ["Fly"] = 103.68, ["Ride"] = 24.05, ["Fly|Ride"] = 71.15, ["Neon"] = 42.49, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 262.49, ["Mega"] = 368.52, ["Mega|Ride"] = 699.57, ["Mega|Fly|Ride"] = 1062}},
    ["rbxassetid://6245080170"] = {name = "Lunar Ox", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 12.65, ["Fly|Ride"] = 46.56, ["Neon"] = 3.94, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 23.28, ["Neon|Fly|Ride"] = 36.75, ["Mega"] = 32.81, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 135.19}},
    ["rbxassetid://92652981666929"] = {name = "Starmite", prices = {["default"] = 2.1, ["Ride"] = 23.42, ["Fly|Ride"] = 123.19, ["Neon"] = 7.86, ["Neon|Fly"] = 42.49, ["Neon|Ride"] = 103.52, ["Neon|Fly|Ride"] = 63.73, ["Mega"] = 84, ["Mega|Ride"] = 138.08}},
    ["rbxassetid://9482496753"] = {name = "King Penguin", prices = {["default"] = 3.41, ["Fly"] = 22.89, ["Ride"] = 13.12, ["Fly|Ride"] = 39.38, ["Neon"] = 15.94, ["Neon|Ride"] = 23.23, ["Neon|Fly|Ride"] = 77.79, ["Mega"] = 144.38, ["Mega|Ride"] = 278.12, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://10489161125"] = {name = "Tanuki", prices = {["default"] = 3.56, ["Ride"] = 26.17, ["Fly|Ride"] = 70.09, ["Neon"] = 46.72, ["Neon|Ride"] = 137.45, ["Neon|Fly|Ride"] = 630.83, ["Mega"] = 328.13, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://7126720060"] = {name = "Wyvern", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 13.12, ["Fly|Ride"] = 30.16, ["Neon"] = 21.25, ["Neon|Fly"] = 51.37, ["Neon|Ride"] = 28.65, ["Neon|Fly|Ride"] = 70.88, ["Mega"] = 283.57, ["Mega|Fly"] = 384.57, ["Mega|Ride"] = 398.55, ["Mega|Fly|Ride"] = 157.35}},
    ["rbxassetid://4506925800"] = {name = "Swan", prices = {["default"] = 59.07, ["Fly"] = 106.2, ["Ride"] = 82.57, ["Fly|Ride"] = 155.59, ["Neon"] = 266.26, ["Neon|Fly"] = 356.75, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 354.37, ["Mega|Ride"] = 1557.94, ["Mega|Fly|Ride"] = 1354.5}},
    ["rbxassetid://13621428133"] = {name = "Tortuga de la Isla", prices = {["default"] = 199.5, ["Fly"] = 261.19, ["Ride"] = 220.49, ["Fly|Ride"] = 275.63, ["Neon|Ride"] = 1181.25, ["Neon|Fly|Ride"] = 801.14, ["Mega"] = 10619.76, ["Mega|Fly|Ride"] = 3937.5}},
    ["rbxassetid://6684832189"] = {name = "Lamb", prices = {["default"] = 47.2, ["Fly"] = 91.76, ["Ride"] = 68.25, ["Fly|Ride"] = 116.96, ["Neon"] = 288.75, ["Neon|Ride"] = 271.69, ["Neon|Fly|Ride"] = 294, ["Mega"] = 1159.69, ["Mega|Ride"] = 1104.48, ["Mega|Fly|Ride"] = 1059.61}},
    ["rbxassetid://122365328950491"] = {name = "Blossom Snake", prices = {["default"] = 8.5, ["Fly"] = 19.69, ["Ride"] = 19.69, ["Neon"] = 16.37, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 108.94, ["Mega"] = 142.32, ["Mega|Ride"] = 111.57, ["Mega|Fly|Ride"] = 232.15}},
    ["rbxassetid://14360919997"] = {name = "Toasty Red Panda", prices = {["default"] = 4.66, ["Ride"] = 23.15, ["Fly|Ride"] = 78.75, ["Neon"] = 64.98, ["Neon|Ride"] = 81.32, ["Neon|Fly|Ride"] = 198.61, ["Mega"] = 275.63, ["Mega|Ride"] = 279.32, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://3181727278"] = {name = "Rabbit", prices = {["default"] = 2.1, ["Fly"] = 31.5, ["Fly|Ride"] = 32.82, ["Neon"] = 3.94, ["Neon|Ride"] = 15.91, ["Neon|Fly|Ride"] = 105, ["Mega"] = 28.69, ["Mega|Fly"] = 92.87, ["Mega|Ride"] = 87.09, ["Mega|Fly|Ride"] = 189.05}},
    ["rbxassetid://14782579567"] = {name = "Nightmare Owl", prices = {["default"] = 7.03, ["Fly"] = 19.69, ["Ride"] = 19.69, ["Fly|Ride"] = 103.69, ["Neon"] = 105, ["Neon|Ride"] = 146.56, ["Neon|Fly|Ride"] = 112.59, ["Mega"] = 356.34, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 440.73}},
    ["rbxassetid://6498256342"] = {name = "Narwhal", prices = {["default"] = 2.1, ["Fly"] = 15.94, ["Ride"] = 15.91, ["Fly|Ride"] = 36.11, ["Neon"] = 10.89, ["Neon|Fly"] = 145.69, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 59.06, ["Mega"] = 124.69, ["Mega|Ride"] = 127.45, ["Mega|Fly|Ride"] = 190.32}},
    ["rbxassetid://9227407648"] = {name = "Ibex", prices = {["default"] = 2.1, ["Ride"] = 18.59, ["Fly|Ride"] = 328.13, ["Neon"] = 10.5, ["Neon|Ride"] = 54.06, ["Neon|Fly|Ride"] = 424.8, ["Mega"] = 179.81, ["Mega|Ride"] = 210.29, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://16440727263"] = {name = "Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 28.67, ["Ride"] = 15.91, ["Neon"] = 2.1, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 71.16, ["Mega"] = 13.13, ["Mega|Ride"] = 28.69, ["Mega|Fly|Ride"] = 131.29}},
    ["rbxassetid://10318106327"] = {name = "Yellow Butterfly", prices = {["default"] = 2.1, ["Fly"] = 10.5, ["Ride"] = 19.13, ["Fly|Ride"] = 57.36, ["Neon"] = 6.56, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 69.09, ["Mega"] = 135.95, ["Mega|Ride"] = 91.34, ["Mega|Fly|Ride"] = 192.29}},
    ["rbxassetid://13894169749"] = {name = "Black Kite", prices = {["default"] = 2.1, ["Fly"] = 31.87, ["Ride"] = 18.34, ["Fly|Ride"] = 42.49, ["Neon"] = 31.34, ["Neon|Ride"] = 57.37, ["Neon|Fly|Ride"] = 57.37, ["Mega"] = 79.67, ["Mega|Fly|Ride"] = 177.06}},
    ["rbxassetid://4506925595"] = {name = "Polar Bear", prices = {["default"] = 98.44, ["Fly"] = 144.38, ["Ride"] = 136.49, ["Fly|Ride"] = 184.95, ["Neon"] = 525, ["Neon|Ride"] = 468.57, ["Neon|Fly|Ride"] = 472.5, ["Mega"] = 1986.97, ["Mega|Fly|Ride"] = 1824.38}},
    ["rbxassetid://14639006189"] = {name = "Canada Goose", prices = {["default"] = 5.85, ["Ride"] = 36.11, ["Fly|Ride"] = 206.07, ["Neon"] = 59.01, ["Neon|Ride"] = 106.21, ["Neon|Fly|Ride"] = 849.59, ["Mega"] = 275.62, ["Mega|Ride"] = 380.63, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://5721844402"] = {name = "Triceratops", prices = {["default"] = 2.1, ["Ride"] = 16.21, ["Fly|Ride"] = 63.71, ["Neon"] = 23.23, ["Neon|Ride"] = 28.64, ["Neon|Fly|Ride"] = 53.82, ["Mega"] = 249.9, ["Mega|Fly|Ride"] = 196.77}},
    ["rbxassetid://83805820117149"] = {name = "Golden Jaguar", prices = {["default"] = 20.97, ["Ride"] = 49.13, ["Fly|Ride"] = 156.19, ["Neon"] = 45.94, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 294.54, ["Mega"] = 450.3, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 582.75}},
    ["rbxassetid://13936754497"] = {name = "Pinocchio", prices = {["default"] = 5.25}},
    ["rbxassetid://17059776562"] = {name = "Ankylosaurus", prices = {["default"] = 3.82, ["Ride"] = 17.42, ["Fly|Ride"] = 212.39, ["Neon"] = 42.47, ["Neon|Ride"] = 424.8, ["Neon|Fly|Ride"] = 567.11, ["Mega"] = 280.88, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://3181727813"] = {name = "Horse", prices = {["default"] = 27.02, ["Fly"] = 26.25, ["Ride"] = 31.16, ["Fly|Ride"] = 45.94, ["Neon|Fly"] = 101818.18, ["Neon|Ride"] = 120.64, ["Neon|Fly|Ride"] = 126.36, ["Mega"] = 2123.97, ["Mega|Ride"] = 694.55, ["Mega|Fly|Ride"] = 486.41}},
    ["rbxassetid://101098195340953"] = {name = "Mexican Wolf", prices = {["default"] = 2.1, ["Ride"] = 63.73, ["Neon"] = 3.56, ["Neon|Ride"] = 31.33, ["Neon|Fly|Ride"] = 106.79, ["Mega"] = 19.57, ["Mega|Ride"] = 45.76, ["Mega|Fly|Ride"] = 151.31}},
    ["rbxassetid://13894408663"] = {name = "Seagull", prices = {["default"] = 2.1, ["Fly"] = 31.87, ["Ride"] = 28.61, ["Neon"] = 69.66, ["Neon|Ride"] = 232.15, ["Neon|Fly|Ride"] = 232.15, ["Mega"] = 231.98, ["Mega|Fly"] = 387.68, ["Mega|Ride"] = 203.44, ["Mega|Fly|Ride"] = 411}},
    ["rbxassetid://6998403532"] = {name = "Sasquatch", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 9.31, ["Fly|Ride"] = 52.5, ["Neon"] = 11.82, ["Neon|Ride"] = 26.24, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 104.77, ["Mega|Ride"] = 128.43, ["Mega|Fly|Ride"] = 168}},
    ["rbxassetid://108348392849720"] = {name = "Water Opossum", prices = {["default"] = 2.1, ["Ride"] = 28.69, ["Neon"] = 3.62, ["Neon|Ride"] = 24.98, ["Neon|Fly|Ride"] = 77.79, ["Mega"] = 17.07, ["Mega|Ride"] = 57.66, ["Mega|Fly|Ride"] = 154.88}},
    ["rbxassetid://11758575705"] = {name = "Moon Rabbit", prices = {["default"] = 23.66, ["Fly"] = 155.56, ["Ride"] = 69.57, ["Fly|Ride"] = 217.08, ["Neon"] = 135.4, ["Neon|Ride"] = 141.75, ["Mega"] = 704.1, ["Mega|Ride"] = 719.94, ["Mega|Fly|Ride"] = 817.57}},
    ["rbxassetid://15922874831"] = {name = "Roadrunner", prices = {["default"] = 2.63, ["Ride"] = 48.86, ["Fly|Ride"] = 209.99, ["Neon"] = 47.13, ["Neon|Ride"] = 79.67, ["Mega"] = 192.47, ["Mega|Ride"] = 309.69, ["Mega|Fly|Ride"] = 991.9}},
    ["rbxassetid://6060988175"] = {name = "Snowman", prices = {["default"] = 5.25, ["Fly"] = 42.47, ["Ride"] = 43.32, ["Fly|Ride"] = 99.84, ["Neon"] = 45.93, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 70.88, ["Neon|Fly|Ride"] = 129.94, ["Mega"] = 328.12, ["Mega|Ride"] = 293.35, ["Mega|Fly|Ride"] = 415.31}},
    ["rbxassetid://12720029414"] = {name = "Wood Pigeon", prices = {["default"] = 53.1, ["Fly"] = 210.26, ["Ride"] = 84, ["Fly|Ride"] = 178.41, ["Neon"] = 417.89, ["Neon|Ride"] = 400.32, ["Neon|Fly|Ride"] = 424.8, ["Mega|Fly|Ride"] = 1699.18}},
    ["rbxassetid://136340738568203"] = {name = "Mr Whiskerpips", prices = {["default"] = 15.91, ["Fly"] = 91.88, ["Ride"] = 45.34, ["Fly|Ride"] = 88.99, ["Neon"] = 78.75, ["Neon|Ride"] = 99.75, ["Neon|Fly|Ride"] = 155.51, ["Mega"] = 308.44, ["Mega|Ride"] = 298.36, ["Mega|Fly|Ride"] = 295.32}},
    ["rbxassetid://127204329704553"] = {name = "German Shepherd", prices = {["default"] = 65.54, ["Fly"] = 116.1, ["Ride"] = 97.13, ["Fly|Ride"] = 154.6, ["Neon"] = 210, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 330.75, ["Mega"] = 779.5, ["Mega|Ride"] = 708.75, ["Mega|Fly|Ride"] = 721.88}},
    ["rbxassetid://99868640713300"] = {name = "Puptune", prices = {["default"] = 14.97, ["Fly"] = 99.84, ["Ride"] = 38.17, ["Fly|Ride"] = 99.84, ["Neon"] = 65.34, ["Neon|Fly"] = 249.38, ["Neon|Ride"] = 107.63, ["Neon|Fly|Ride"] = 159.31, ["Mega"] = 280.88, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 414.15}},
    ["rbxassetid://9993276067"] = {name = "2022 Uplift Butterfly", prices = {["default"] = 7.88, ["Fly"] = 28.88, ["Ride"] = 45.94, ["Fly|Ride"] = 105, ["Neon"] = 26.25, ["Neon|Ride"] = 28.69, ["Neon|Fly|Ride"] = 557.13, ["Mega"] = 625.62, ["Mega|Ride"] = 1062, ["Mega|Fly|Ride"] = 394.65}},
    ["rbxassetid://136574776317301"] = {name = "Sweetheart Rat", prices = {["default"] = 10.47, ["Fly"] = 77.7, ["Ride"] = 54.74, ["Fly|Ride"] = 155.56, ["Neon"] = 52.49, ["Neon|Ride"] = 139.3, ["Neon|Fly|Ride"] = 524.99, ["Mega"] = 283.07, ["Mega|Ride"] = 261.19, ["Mega|Fly|Ride"] = 314.99}},
    ["rbxassetid://17649489402"] = {name = "Cow Calf", prices = {["default"] = 6.54, ["Ride"] = 31.77, ["Fly|Ride"] = 78.75, ["Neon"] = 28.88, ["Neon|Ride"] = 36.74, ["Neon|Fly|Ride"] = 232.15, ["Mega"] = 211.97, ["Mega|Fly"] = 567.11, ["Mega|Ride"] = 283.57, ["Mega|Fly|Ride"] = 483}},
    ["rbxassetid://77869404304609"] = {name = "Budgie Witch", prices = {["default"] = 2.1, ["Fly"] = 5380.38, ["Fly|Ride"] = 65.63, ["Neon"] = 2.1, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 111.57, ["Mega"] = 13.1, ["Mega|Ride"] = 52.49, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://111676861947081"] = {name = "The Black Dog", prices = {["default"] = 2.1, ["Ride"] = 45.94, ["Fly|Ride"] = 65.63, ["Neon"] = 11.63, ["Neon|Fly"] = 42.49, ["Neon|Ride"] = 78.89, ["Neon|Fly|Ride"] = 91.87, ["Mega"] = 112.28, ["Mega|Ride"] = 124.68, ["Mega|Fly|Ride"] = 309.91}},
    ["rbxassetid://13104122472"] = {name = "Borhyaena Gigantica", prices = {["default"] = 2.1, ["Ride"] = 63.73, ["Neon"] = 23.37, ["Neon|Ride"] = 71.16, ["Mega"] = 282.51, ["Mega|Ride"] = 191.17}},
    ["rbxassetid://105232492496005"] = {name = "Firefighter Gibbon", prices = {["default"] = 6.39, ["Ride"] = 31.36, ["Neon"] = 14.39, ["Neon|Ride"] = 57.28, ["Neon|Fly|Ride"] = 282.51, ["Mega"] = 97.13, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 210.29}},
    ["rbxassetid://3409443514"] = {name = "Elephant", prices = {["default"] = 453.87, ["Ride"] = 484.32, ["Fly|Ride"] = 571.93, ["Neon|Ride"] = 1548.75, ["Neon|Fly|Ride"] = 1371.57, ["Mega|Fly|Ride"] = 5249.99}},
    ["rbxassetid://10137833682"] = {name = "Brown-Chested Pheasant", prices = {["default"] = 5.25, ["Fly"] = 56.26, ["Ride"] = 21.21, ["Fly|Ride"] = 62.64, ["Neon"] = 26.09, ["Neon|Ride"] = 63.73, ["Mega"] = 140.2, ["Mega|Ride"] = 283.57}},
    ["rbxassetid://12490691849"] = {name = "Gecko", prices = {["default"] = 6.27, ["Fly"] = 70.79, ["Ride"] = 28.33, ["Fly|Ride"] = 70.88, ["Neon"] = 70.88, ["Neon|Fly"] = 315, ["Neon|Ride"] = 142.32, ["Neon|Fly|Ride"] = 108.84, ["Mega"] = 295.24, ["Mega|Ride"] = 283.57, ["Mega|Fly|Ride"] = 325.32}},
    ["rbxassetid://9913459163"] = {name = "Trapdoor Snail", prices = {["default"] = 2.1, ["Fly"] = 91.88, ["Ride"] = 23.23, ["Fly|Ride"] = 318.57, ["Neon"] = 15.91, ["Neon|Ride"] = 121.09, ["Mega"] = 424.8, ["Mega|Ride"] = 354.38, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://124413732651376"] = {name = "Gumball Caterpillar", prices = {["default"] = 2.1, ["Fly"] = 31.85, ["Ride"] = 15.94, ["Neon"] = 6.25, ["Neon|Fly"] = 42.42, ["Neon|Ride"] = 26.09, ["Neon|Fly|Ride"] = 99.75, ["Mega"] = 40.87, ["Mega|Fly"] = 223.04, ["Mega|Ride"] = 91.33, ["Mega|Fly|Ride"] = 192.14}},
    ["rbxassetid://96107383056013"] = {name = "Gummy Guana", prices = {["default"] = 2.1, ["Ride"] = 22.08, ["Neon"] = 2.1, ["Neon|Ride"] = 30.09, ["Neon|Fly|Ride"] = 116.08, ["Mega"] = 15.74, ["Mega|Ride"] = 41.71, ["Mega|Fly|Ride"] = 185.35}},
    ["rbxassetid://3261465951"] = {name = "Blue Egg", prices = {["default"] = 1603.88}},
    ["rbxassetid://11245006051"] = {name = "Therapy Dog", prices = {["default"] = 2.23, ["Ride"] = 31.49, ["Fly|Ride"] = 323.64, ["Neon"] = 57.36, ["Neon|Fly"] = 142.29, ["Neon|Ride"] = 74.82, ["Neon|Fly|Ride"] = 142.25, ["Mega"] = 529.95, ["Mega|Ride"] = 424.8, ["Mega|Fly|Ride"] = 310.24}},
    ["rbxassetid://76323474173289"] = {name = "Kelp Crewmate", prices = {["default"] = 2.1, ["Neon"] = 5.93, ["Neon|Ride"] = 71.16, ["Neon|Fly|Ride"] = 124.2, ["Mega"] = 32.44, ["Mega|Ride"] = 308.44, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://14978701264"] = {name = "Scarecrow Horse", prices = {["default"] = 2.1, ["Fly"] = 42.49, ["Ride"] = 17.57, ["Fly|Ride"] = 525, ["Neon"] = 5.84, ["Neon|Ride"] = 70.71, ["Neon|Fly|Ride"] = 105, ["Mega"] = 52.5, ["Mega|Ride"] = 140.43, ["Mega|Fly|Ride"] = 229.4}},
    ["rbxassetid://3409443801"] = {name = "Lion", prices = {["default"] = 401.63, ["Ride"] = 397.15, ["Fly|Ride"] = 469.67, ["Neon|Ride"] = 1571.07, ["Neon|Fly|Ride"] = 1515.46, ["Mega|Fly|Ride"] = 7632.42}},
    ["rbxassetid://13979014954"] = {name = "Fossa", prices = {["default"] = 6.98, ["Fly"] = 196.88, ["Ride"] = 72.19, ["Fly|Ride"] = 142.3, ["Neon"] = 27.2, ["Neon|Ride"] = 131.25, ["Mega"] = 241.5, ["Mega|Ride"] = 262.49}},
    ["rbxassetid://137886461285917"] = {name = "Angus Cow", prices = {["default"] = 2.1, ["Ride"] = 25.5, ["Neon"] = 3.93, ["Neon|Fly"] = 232.14, ["Neon|Ride"] = 23.49, ["Mega"] = 23.41, ["Mega|Fly"] = 189, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 124.69}},
    ["rbxassetid://128343324254978"] = {name = "Blue Cat", prices = {["default"] = 2.1, ["Ride"] = 849.5, ["Neon"] = 2.97, ["Neon|Ride"] = 52.49, ["Mega"] = 18.25, ["Mega|Ride"] = 123.79, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://79274485636628"] = {name = "Indian Flying Fox", prices = {["default"] = 8.91, ["Fly"] = 74.82, ["Ride"] = 36.05, ["Fly|Ride"] = 142.3, ["Neon"] = 23.23, ["Neon|Ride"] = 39.48, ["Neon|Fly|Ride"] = 266.44, ["Mega"] = 211.32, ["Mega|Ride"] = 283.57, ["Mega|Fly|Ride"] = 309.7}},
    ["rbxassetid://96039704958671"] = {name = "Singularity Pisces", prices = {["default"] = 9.18, ["Neon"] = 42.49, ["Neon|Fly|Ride"] = 849.59, ["Mega"] = 387.68, ["Mega|Ride"] = 567.11, ["Mega|Fly|Ride"] = 623.39}},
    ["rbxassetid://12489494348"] = {name = "Komodo Dragon", prices = {["default"] = 6.39, ["Ride"] = 20.91, ["Neon"] = 106.16, ["Mega"] = 567.11, ["Mega|Ride"] = 359.55, ["Mega|Fly|Ride"] = 479.07}},
    ["rbxassetid://14360919129"] = {name = "Flaming Zebra", prices = {["default"] = 8.49, ["Ride"] = 28.69, ["Fly|Ride"] = 232.18, ["Neon|Ride"] = 65.61, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 564.99, ["Mega|Ride"] = 477.9, ["Mega|Fly|Ride"] = 507.64}},
    ["rbxassetid://108242367048842"] = {name = "Honey Badger", prices = {["default"] = 334.69, ["Ride"] = 360.94, ["Fly|Ride"] = 547.93, ["Neon"] = 1301.36, ["Neon|Ride"] = 1268.02, ["Neon|Fly|Ride"] = 1360.12, ["Mega|Ride"] = 4034.46, ["Mega|Fly|Ride"] = 3726.19}},
    ["rbxassetid://11119262646"] = {name = "Evil Chickatrice", prices = {["default"] = 3.02, ["Ride"] = 19.67, ["Fly|Ride"] = 45.93, ["Neon"] = 23.63, ["Neon|Ride"] = 39.48, ["Neon|Fly|Ride"] = 212.63, ["Mega"] = 700.56, ["Mega|Ride"] = 211.32, ["Mega|Fly|Ride"] = 254.89}},
    ["rbxassetid://120631772928905"] = {name = "Subzero Scorpion", prices = {["default"] = 2.1, ["Ride"] = 52.14, ["Fly|Ride"] = 99.84, ["Mega"] = 240.02, ["Mega|Fly|Ride"] = 971.25}},
    ["rbxassetid://70394243440806"] = {name = "Ghostly Cat", prices = {["default"] = 6.43, ["Ride"] = 26.25, ["Fly|Ride"] = 138.05, ["Neon"] = 17.01, ["Neon|Ride"] = 51.19, ["Mega"] = 151.25, ["Mega|Ride"] = 142.25, ["Mega|Fly|Ride"] = 257.78}},
    ["rbxassetid://108186720416551"] = {name = "Storm Condor", prices = {["default"] = 2.63, ["Ride"] = 31.49, ["Fly|Ride"] = 99.75, ["Neon"] = 8.6, ["Neon|Fly"] = 140.17, ["Neon|Ride"] = 58, ["Neon|Fly|Ride"] = 142.32, ["Mega"] = 35.44, ["Mega|Fly"] = 125.32, ["Mega|Ride"] = 101.07, ["Mega|Fly|Ride"] = 135.95}},
    ["rbxassetid://11181152874"] = {name = "Mule", prices = {["default"] = 26.17, ["Ride"] = 80.7, ["Neon"] = 181.99, ["Neon|Ride"] = 196.75, ["Neon|Fly|Ride"] = 318.61, ["Mega"] = 2493.75, ["Mega|Ride"] = 928.55, ["Mega|Fly|Ride"] = 891.62}},
    ["rbxassetid://94781392732758"] = {name = "Onza", prices = {["default"] = 2.1, ["Fly"] = 15.49, ["Ride"] = 27.61, ["Fly|Ride"] = 72.08, ["Neon"] = 7.6, ["Neon|Fly"] = 42.67, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 103.56, ["Mega"] = 50.16, ["Mega|Ride"] = 83.18, ["Mega|Fly|Ride"] = 116.82}},
    ["rbxassetid://102763887893057"] = {name = "Cherub Chipmunk", prices = {["default"] = 2.1, ["Ride"] = 19.08, ["Neon"] = 4.85, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 155.76, ["Mega"] = 31.85, ["Mega|Fly"] = 71.07, ["Mega|Ride"] = 43.32, ["Mega|Fly|Ride"] = 125.89}},
    ["rbxassetid://104845330408668"] = {name = "Icy Porcupine", prices = {["default"] = 2.1, ["Fly"] = 61.69, ["Ride"] = 27.61, ["Fly|Ride"] = 262.5, ["Neon"] = 17.41, ["Neon|Ride"] = 26.23, ["Neon|Fly|Ride"] = 295.32, ["Mega"] = 74.82, ["Mega|Ride"] = 94.5, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://12597275903"] = {name = "White Sand Dollar", prices = {["default"] = 56.31, ["Fly"] = 121.06, ["Ride"] = 84, ["Fly|Ride"] = 110.14, ["Neon"] = 241.05, ["Neon|Ride"] = 232.59, ["Neon|Fly|Ride"] = 718.6, ["Mega|Ride"] = 955.8, ["Mega|Fly|Ride"] = 820.32}},
    ["rbxassetid://9901393350"] = {name = "Irish Water Spaniel", prices = {["default"] = 265.22, ["Ride"] = 301.51, ["Fly|Ride"] = 354.67, ["Neon"] = 1133.01, ["Neon|Ride"] = 1019.82, ["Neon|Fly|Ride"] = 1018.5, ["Mega"] = 12743.71, ["Mega|Fly|Ride"] = 5416.84}},
    ["rbxassetid://128640048014369"] = {name = "River Otter", prices = {["default"] = 2.24, ["Neon"] = 22.35, ["Mega"] = 90.3, ["Mega|Ride"] = 184.53, ["Mega|Fly|Ride"] = 383.3}},
    ["rbxassetid://138984599254588"] = {name = "Tree Sasquatch", prices = {["default"] = 6.98, ["Ride"] = 19.69, ["Neon"] = 23.38, ["Neon|Ride"] = 120.94, ["Neon|Fly|Ride"] = 1741.66, ["Mega"] = 101.06, ["Mega|Ride"] = 201.12, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://15870220155"] = {name = "Vulture", prices = {["default"] = 2.63, ["Fly"] = 155.19, ["Ride"] = 55.13, ["Neon"] = 28.67, ["Mega"] = 475.79, ["Mega|Ride"] = 337.84}},
    ["rbxassetid://7734902490"] = {name = "Halloween Black Mummy Cat", prices = {["default"] = 2.1, ["Ride"] = 21, ["Fly|Ride"] = 52.5, ["Neon"] = 7.86, ["Neon|Ride"] = 19.59, ["Neon|Fly|Ride"] = 84.87, ["Mega"] = 41.89, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 78.75}},
    ["rbxassetid://116677376014234"] = {name = "Sunflower Friend", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 5.24, ["Mega"] = 35.44, ["Mega|Fly"] = 127.45}},
    ["rbxassetid://13186022212"] = {name = "Grinmoire", prices = {["default"] = 2.1, ["Fly"] = 57.75, ["Ride"] = 17, ["Fly|Ride"] = 45.4, ["Neon"] = 3.82, ["Neon|Ride"] = 44.01, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 36.12, ["Mega|Fly"] = 99.85, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 283.1}},
    ["rbxassetid://11119263014"] = {name = "Chickatrice", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 15.89, ["Fly|Ride"] = 56.02, ["Neon"] = 7.74, ["Neon|Fly"] = 31.36, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 84.97, ["Mega"] = 127.95, ["Mega|Ride"] = 129.94, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://13104110160"] = {name = "Blue Ringed Octopus", prices = {["default"] = 29.93, ["Ride"] = 40.37, ["Fly|Ride"] = 84.27, ["Neon"] = 125.16, ["Neon|Fly|Ride"] = 142.32, ["Mega"] = 360.94, ["Mega|Fly"] = 393.75, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 538.43}},
    ["rbxassetid://16088265753"] = {name = "Flaming Fox", prices = {["default"] = 39.38, ["Ride"] = 99.8, ["Fly|Ride"] = 127.32, ["Neon"] = 362.2, ["Neon|Ride"] = 283.57, ["Neon|Fly|Ride"] = 341.25, ["Mega"] = 3095.51, ["Mega|Ride"] = 1769.27, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://84105347355723"] = {name = "Gibbon", prices = {["default"] = 2.1, ["Fly|Ride"] = 131.25, ["Neon"] = 3.82, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 264.63, ["Mega"] = 31.4, ["Mega|Ride"] = 91.35, ["Mega|Fly|Ride"] = 228.38}},
    ["rbxassetid://9543194411"] = {name = "Swordfish", prices = {["default"] = 2.1, ["Fly"] = 21.99, ["Ride"] = 12.31, ["Fly|Ride"] = 39.29, ["Neon"] = 3.86, ["Neon|Ride"] = 15.79, ["Neon|Fly|Ride"] = 38.03, ["Mega"] = 30.15, ["Mega|Fly"] = 157.5, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 124.69}},
    ["rbxassetid://11706157391"] = {name = "Steppe Lion", prices = {["default"] = 2.1, ["Ride"] = 42.4, ["Fly|Ride"] = 131.25, ["Neon"] = 26.25, ["Neon|Ride"] = 150.82, ["Mega"] = 581.44, ["Mega|Ride"] = 619.81, ["Mega|Fly|Ride"] = 490.23}},
    ["rbxassetid://18119064023"] = {name = "Bald Eagle", prices = {["default"] = 210.26, ["Fly"] = 312.38, ["Ride"] = 212.39, ["Fly|Ride"] = 364.49, ["Neon|Ride"] = 1486.78, ["Mega"] = 6230.62, ["Mega|Fly|Ride"] = 6796.65}},
    ["rbxassetid://6060991172"] = {name = "Lynx", prices = {["default"] = 20.97, ["Fly"] = 209.89, ["Ride"] = 55.1, ["Fly|Ride"] = 144.25, ["Neon"] = 253.8, ["Neon|Ride"] = 218.7, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 708.36, ["Mega|Ride"] = 691.97, ["Mega|Fly|Ride"] = 698.16}},
    ["rbxassetid://10614198346"] = {name = "Pomeranian", prices = {["default"] = 2.1, ["Ride"] = 24.04, ["Fly|Ride"] = 57.36, ["Neon"] = 6.04, ["Neon|Ride"] = 26.25, ["Mega"] = 72.19, ["Mega|Ride"] = 91.51, ["Mega|Fly|Ride"] = 211.04}},
    ["rbxassetid://13663102008"] = {name = "Angler Fish", prices = {["default"] = 2.1, ["Fly"] = 212.02, ["Ride"] = 17.07, ["Fly|Ride"] = 291.1, ["Neon"] = 15.63, ["Neon|Ride"] = 84.93, ["Mega"] = 211.32, ["Mega|Ride"] = 434.11}},
    ["rbxassetid://5067925193"] = {name = "Toy Monkey", prices = {["default"] = 26.23, ["Fly"] = 259.1, ["Ride"] = 44.12, ["Fly|Ride"] = 59.07, ["Neon"] = 321.76, ["Neon|Ride"] = 275.63, ["Neon|Fly|Ride"] = 294.21, ["Mega"] = 2548.75, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 847.47}},
    ["rbxassetid://15698960105"] = {name = "Kookaburra", prices = {["default"] = 95.11, ["Fly"] = 464.35, ["Ride"] = 103.95, ["Fly|Ride"] = 156.14, ["Neon"] = 423.56, ["Neon|Ride"] = 463.12, ["Neon|Fly|Ride"] = 431.82, ["Mega"] = 3115.86, ["Mega|Fly|Ride"] = 2168.14}},
    ["rbxassetid://14266900917"] = {name = "Ring-tailed Lemur", prices = {["default"] = 248.25, ["Fly"] = 505.45, ["Ride"] = 271.14, ["Fly|Ride"] = 341.25, ["Neon"] = 951.85, ["Neon|Ride"] = 970.66, ["Neon|Fly|Ride"] = 1181.25, ["Mega|Fly|Ride"] = 2948.19}},
    ["rbxassetid://10467419131"] = {name = "Leopard Cat", prices = {["default"] = 10.5, ["Fly"] = 39.38, ["Ride"] = 32.82, ["Fly|Ride"] = 198.58, ["Neon"] = 77.38, ["Neon|Ride"] = 142.32, ["Neon|Fly|Ride"] = 177.37, ["Mega"] = 350.44, ["Mega|Ride"] = 375.73, ["Mega|Fly|Ride"] = 441.35}},
    ["rbxassetid://6498256485"] = {name = "Crab", prices = {["default"] = 2.1, ["Fly"] = 10.5, ["Ride"] = 13.13, ["Fly|Ride"] = 40.3, ["Neon"] = 9.18, ["Neon|Fly"] = 71.15, ["Neon|Ride"] = 19.67, ["Neon|Fly|Ride"] = 54.56, ["Mega"] = 67.37, ["Mega|Ride"] = 99.75, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://5721843587"] = {name = "Glyptodon", prices = {["default"] = 3.92, ["Fly"] = 33.48, ["Ride"] = 15.94, ["Fly|Ride"] = 48.98, ["Neon"] = 21.15, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 170.63, ["Mega|Ride"] = 183.58, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://13979141397"] = {name = "Giant Anteater", prices = {["default"] = 272.99, ["Fly"] = 395.01, ["Ride"] = 301.88, ["Fly|Ride"] = 434.14, ["Neon"] = 1605.53, ["Neon|Ride"] = 1551.38, ["Neon|Fly|Ride"] = 1354.03, ["Mega|Fly|Ride"] = 6060.71}},
    ["rbxassetid://109730629255705"] = {name = "Ruddy Duck", prices = {["default"] = 2.1, ["Ride"] = 46.74, ["Neon"] = 3.93, ["Neon|Ride"] = 201.97, ["Neon|Fly|Ride"] = 118125, ["Mega"] = 28.69, ["Mega|Ride"] = 131.24}},
    ["rbxassetid://6498259006"] = {name = "Clownfish", prices = {["default"] = 3.61, ["Fly"] = 52.5, ["Ride"] = 15.74, ["Fly|Ride"] = 55.13, ["Neon"] = 20.91, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 78.68, ["Mega"] = 249.38, ["Mega|Ride"] = 156.74, ["Mega|Fly|Ride"] = 232.1}},
    ["rbxassetid://11758569695"] = {name = "Amami Rabbit", prices = {["default"] = 14.41, ["Ride"] = 141.64, ["Fly|Ride"] = 65.63, ["Neon"] = 91.88, ["Neon|Fly|Ride"] = 509.25, ["Mega"] = 424.28, ["Mega|Ride"] = 485.97, ["Mega|Fly|Ride"] = 562.58}},
    ["rbxassetid://11505509482"] = {name = "Ice Wolf", prices = {["default"] = 61.32, ["Fly"] = 127.43, ["Ride"] = 59.07, ["Fly|Ride"] = 110.03, ["Neon|Ride"] = 469.02, ["Neon|Fly|Ride"] = 393.75, ["Mega|Fly|Ride"] = 1240.4}},
    ["rbxassetid://9994480266"] = {name = "Royal Palace Spaniel", prices = {["default"] = 13.12, ["Fly"] = 25.45, ["Ride"] = 21.93, ["Fly|Ride"] = 35.95, ["Neon"] = 66.94, ["Neon|Ride"] = 66.17, ["Neon|Fly|Ride"] = 155.44, ["Mega"] = 679.68, ["Mega|Ride"] = 733.69, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://100897154120273"] = {name = "Clumpty", prices = {["default"] = 2.1, ["Ride"] = 42.42, ["Neon"] = 2.63, ["Neon|Ride"] = 47.25, ["Neon|Fly|Ride"] = 188.9, ["Mega"] = 21, ["Mega|Fly|Ride"] = 424.8}},
    ["rbxassetid://11108831285"] = {name = "Ocelot", prices = {["default"] = 2.1, ["Fly"] = 39.16, ["Ride"] = 17.07, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 68.11, ["Mega"] = 20.35, ["Mega|Ride"] = 39.31, ["Mega|Fly|Ride"] = 78.66}},
    ["rbxassetid://99323773370664"] = {name = "Dire Wolf", prices = {["default"] = 7.25, ["Ride"] = 32.82, ["Fly|Ride"] = 157.17, ["Neon"] = 24.94, ["Neon|Fly"] = 116.13, ["Neon|Ride"] = 50.74, ["Neon|Fly|Ride"] = 164.07, ["Mega"] = 103.16, ["Mega|Ride"] = 152.24, ["Mega|Fly|Ride"] = 263.32}},
    ["rbxassetid://17649307413"] = {name = "Mini Pig", prices = {["default"] = 1351.88, ["Ride"] = 1345.32, ["Fly|Ride"] = 1626.77, ["Neon"] = 3959.79, ["Neon|Ride"] = 4247.91, ["Neon|Fly|Ride"] = 4203.94, ["Mega"] = 18265.98, ["Mega|Fly|Ride"] = 11550}},
    ["rbxassetid://12720029753"] = {name = "Border Collie", prices = {["default"] = 417.53, ["Ride"] = 456.52, ["Fly|Ride"] = 496.47, ["Neon|Ride"] = 1722.04, ["Neon|Fly|Ride"] = 1874.25, ["Mega"] = 13927.99, ["Mega|Fly|Ride"] = 6211.69}},
    ["rbxassetid://4440866760"] = {name = "Pig", prices = {["default"] = 262.5, ["Ride"] = 297.04, ["Fly|Ride"] = 408.97, ["Neon"] = 577.5, ["Neon|Fly"] = 689.43, ["Neon|Ride"] = 755.23, ["Neon|Fly|Ride"] = 738.94, ["Mega|Fly|Ride"] = 2362.5}},
    ["rbxassetid://4506925854"] = {name = "Arctic Fox", prices = {["default"] = 248.12, ["Fly"] = 406.71, ["Ride"] = 286.13, ["Fly|Ride"] = 347.82, ["Neon"] = 590.62, ["Neon|Fly"] = 3095.43, ["Neon|Ride"] = 730.35, ["Neon|Fly|Ride"] = 845.53, ["Mega"] = 5664.59, ["Mega|Fly|Ride"] = 2746.02}},
    ["rbxassetid://11758575618"] = {name = "Black Moon Bear", prices = {["default"] = 2.1, ["Fly"] = 24.43, ["Ride"] = 15.74, ["Fly|Ride"] = 32.66, ["Neon"] = 4.54, ["Neon|Fly"] = 155.53, ["Neon|Ride"] = 17.4, ["Neon|Fly|Ride"] = 54.64, ["Mega"] = 58.06, ["Mega|Ride"] = 78.73, ["Mega|Fly|Ride"] = 114.19}},
    ["rbxassetid://15547272520"] = {name = "Christmas Pudding Pup", prices = {["default"] = 216.56, ["Ride"] = 255.94, ["Fly|Ride"] = 313.95, ["Neon"] = 945, ["Neon|Ride"] = 856.1, ["Neon|Fly|Ride"] = 917.7, ["Mega"] = 2945.94, ["Mega|Ride"] = 4531.46, ["Mega|Fly|Ride"] = 2426.82}},
    ["rbxassetid://78519945248690"] = {name = "Zombie Chick", prices = {["default"] = 2.1, ["Fly"] = 78.66, ["Ride"] = 16.96, ["Fly|Ride"] = 155.56, ["Neon"] = 6.46, ["Neon|Ride"] = 24.68, ["Mega"] = 59.07, ["Mega|Ride"] = 91.8, ["Mega|Fly|Ride"] = 231.67}},
    ["rbxassetid://10357178561"] = {name = "Ibis", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 13.12, ["Fly|Ride"] = 49.69, ["Neon"] = 8.5, ["Neon|Ride"] = 52.98, ["Neon|Fly|Ride"] = 71.16, ["Mega"] = 125.32, ["Mega|Ride"] = 42.49, ["Mega|Fly|Ride"] = 144.24}},
    ["rbxassetid://96759122303055"] = {name = "Clubtail Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Neon"] = 3.94, ["Neon|Ride"] = 28.88, ["Mega"] = 31.49, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://12778628897"] = {name = "Karate Gorilla", prices = {["default"] = 29.39, ["Ride"] = 66.94, ["Fly|Ride"] = 423.7, ["Neon"] = 273, ["Neon|Ride"] = 420, ["Mega"] = 2123.97, ["Mega|Ride"] = 897.75, ["Mega|Fly|Ride"] = 972.57}},
    ["rbxassetid://13104121371"] = {name = "Poison Dart Frog", prices = {["default"] = 2.1, ["Fly"] = 65.6, ["Ride"] = 14.44, ["Neon"] = 42.47, ["Neon|Fly|Ride"] = 283.57, ["Mega"] = 142.32, ["Mega|Ride"] = 326.05}},
    ["rbxassetid://71881209536633"] = {name = "Humbug", prices = {["default"] = 2.1, ["Ride"] = 32.82, ["Neon"] = 3.5, ["Neon|Fly"] = 45.67, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 16.16, ["Mega|Fly"] = 102.24, ["Mega|Ride"] = 66.68, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://11109314958"] = {name = "Ghost Wolf", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 18.38, ["Fly|Ride"] = 32.82, ["Neon"] = 6.98, ["Neon|Fly"] = 86.63, ["Neon|Ride"] = 23.23, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 49.87, ["Mega|Fly"] = 157.19, ["Mega|Ride"] = 70.88, ["Mega|Fly|Ride"] = 146.56}},
    ["rbxassetid://16088267136"] = {name = "Wildfire Hawk", prices = {["default"] = 3.02, ["Fly"] = 57.33, ["Ride"] = 30.49, ["Fly|Ride"] = 52.5, ["Neon"] = 26.29, ["Neon|Ride"] = 51.19, ["Neon|Fly|Ride"] = 251.69, ["Mega"] = 237.57, ["Mega|Fly|Ride"] = 318.61}},
    ["rbxassetid://16898328648"] = {name = "Preppy Capuchin Monkey", prices = {["default"] = 10.74, ["Ride"] = 42.49, ["Neon"] = 116.1, ["Neon|Ride"] = 155.55, ["Neon|Fly|Ride"] = 136.98, ["Mega"] = 288.75, ["Mega|Ride"] = 339.85, ["Mega|Fly|Ride"] = 567.11}},
    ["rbxassetid://15921713413"] = {name = "Thorny Devil", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 19.69, ["Fly|Ride"] = 52.5, ["Neon"] = 22.42, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 105, ["Mega"] = 309.75, ["Mega|Ride"] = 424.8, ["Mega|Fly|Ride"] = 424.8}},
    ["rbxassetid://16441364976"] = {name = "Gold Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 26.23, ["Ride"] = 17.28, ["Fly|Ride"] = 84, ["Neon"] = 3.03, ["Neon|Ride"] = 25.5, ["Neon|Fly|Ride"] = 169.93, ["Mega"] = 38.07, ["Mega|Ride"] = 124.69, ["Mega|Fly|Ride"] = 318.61}},
    ["rbxassetid://8077189117"] = {name = "Puffin", prices = {["default"] = 177.56, ["Fly"] = 202.86, ["Ride"] = 183.54, ["Fly|Ride"] = 212.19, ["Neon"] = 1231.32, ["Neon|Ride"] = 798.34, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 3966.5, ["Mega|Fly|Ride"] = 3290.01}},
    ["rbxassetid://8663441120"] = {name = "Lunar Tiger", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 13.12, ["Fly|Ride"] = 48.86, ["Neon"] = 3.87, ["Neon|Ride"] = 19.63, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 25.5, ["Mega|Ride"] = 37.34, ["Mega|Fly|Ride"] = 118.12}},
    ["rbxassetid://17174216294"] = {name = "Skunk", prices = {["default"] = 7.86, ["Fly"] = 77.79, ["Ride"] = 87.45, ["Fly|Ride"] = 236.25, ["Neon"] = 45.94, ["Neon|Ride"] = 115.14, ["Neon|Fly|Ride"] = 283.57, ["Mega"] = 248.51, ["Mega|Ride"] = 287.44, ["Mega|Fly|Ride"] = 305.87}},
    ["rbxassetid://13981141292"] = {name = "Kiwi", prices = {["default"] = 24.05, ["Ride"] = 65.79, ["Fly|Ride"] = 170.63, ["Neon"] = 82.43, ["Neon|Ride"] = 354.38, ["Neon|Fly|Ride"] = 429.06, ["Mega"] = 696.94, ["Mega|Ride"] = 812.44, ["Mega|Fly|Ride"] = 784.82}},
    ["rbxassetid://3409443617"] = {name = "Meerkat", prices = {["default"] = 161.11, ["Fly"] = 162.52, ["Ride"] = 179.82, ["Fly|Ride"] = 272.02, ["Neon"] = 716.63, ["Neon|Ride"] = 834.75, ["Neon|Fly|Ride"] = 787.5, ["Mega|Fly|Ride"] = 3018.75}},
    ["rbxassetid://99042906016947"] = {name = "Seafoam Butterfly", prices = {["default"] = 9.08, ["Neon"] = 49.93, ["Neon|Ride"] = 99.85, ["Mega"] = 288.75, ["Mega|Ride"] = 406.88, ["Mega|Fly|Ride"] = 708.36}},
    ["rbxassetid://15504847683"] = {name = "Gingerbread Hare", prices = {["default"] = 19.67, ["Ride"] = 71.15, ["Fly|Ride"] = 636.06, ["Neon"] = 163.23, ["Neon|Ride"] = 248.51, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 598.5, ["Mega|Ride"] = 894.89, ["Mega|Fly|Ride"] = 991.9}},
    ["rbxassetid://15302316802"] = {name = "Peppermint Penguin", prices = {["default"] = 971.25, ["Fly"] = 1439.82, ["Ride"] = 1018.27, ["Fly|Ride"] = 1168.58, ["Neon|Ride"] = 6371.87, ["Neon|Fly|Ride"] = 3279.94, ["Mega|Fly|Ride"] = 13781.25}},
    ["rbxassetid://10318106124"] = {name = "Scarlet Butterfly", prices = {["default"] = 4.66, ["Fly"] = 16.53, ["Ride"] = 23.61, ["Fly|Ride"] = 45.94, ["Neon"] = 26.01, ["Neon|Fly"] = 111.57, ["Neon|Ride"] = 77.79, ["Neon|Fly|Ride"] = 197.54, ["Mega"] = 133.83, ["Mega|Fly"] = 567.11, ["Mega|Ride"] = 160.13, ["Mega|Fly|Ride"] = 330.75}},
    ["rbxassetid://14145989411"] = {name = "Toy Poodle", prices = {["default"] = 7.76, ["Fly"] = 14016.39, ["Ride"] = 32.82, ["Neon"] = 36.11, ["Neon|Ride"] = 63.61, ["Neon|Fly|Ride"] = 144.74, ["Mega"] = 212.63, ["Mega|Ride"] = 217.06, ["Mega|Fly|Ride"] = 290.99}},
    ["rbxassetid://82833859118891"] = {name = "Snowy Mammoth", prices = {["default"] = 2.1, ["Fly"] = 90.56, ["Ride"] = 21, ["Fly|Ride"] = 942.38, ["Neon"] = 10.13, ["Neon|Ride"] = 30.87, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 57.75, ["Mega|Ride"] = 139.92, ["Mega|Fly|Ride"] = 331.34}},
    ["rbxassetid://12917346501"] = {name = "Happy Duckling", prices = {["default"] = 13.17, ["Ride"] = 28.6, ["Fly|Ride"] = 127.26, ["Neon"] = 68.08, ["Neon|Ride"] = 65.58, ["Neon|Fly|Ride"] = 171.92, ["Mega"] = 328.13, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 382.38}},
    ["rbxassetid://7064993901"] = {name = "2021 Uplift Butterfly", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 18.59, ["Fly|Ride"] = 38.99, ["Neon"] = 15.75, ["Neon|Fly"] = 196.87, ["Neon|Ride"] = 30.18, ["Neon|Fly|Ride"] = 77.97, ["Mega"] = 242.15, ["Mega|Ride"] = 104.62, ["Mega|Fly|Ride"] = 216.97}},
    ["rbxassetid://10926054144"] = {name = "Slug", prices = {["default"] = 2.1, ["Ride"] = 15.75, ["Neon"] = 78.75, ["Neon|Fly"] = 13125, ["Neon|Ride"] = 26.17, ["Neon|Fly|Ride"] = 62.69, ["Mega"] = 65.65, ["Mega|Ride"] = 59.49, ["Mega|Fly|Ride"] = 182.68}},
    ["rbxassetid://11571113906"] = {name = "Glacier Moth", prices = {["default"] = 131.24, ["Ride"] = 163.54, ["Fly|Ride"] = 263.36, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 1333.85, ["Mega|Fly|Ride"] = 2610.35}},
    ["rbxassetid://73641371341710"] = {name = "Ice Cube", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 9.19, ["Neon|Fly"] = 77.77, ["Neon|Ride"] = 28.13, ["Neon|Fly|Ride"] = 142.32, ["Mega"] = 77.35, ["Mega|Fly"] = 142.32, ["Mega|Ride"] = 91.85, ["Mega|Fly|Ride"] = 232.32}},
    ["rbxassetid://13077767764"] = {name = "Eel", prices = {["default"] = 2.1, ["Fly"] = 408.19, ["Ride"] = 15.94, ["Neon"] = 24.41, ["Neon|Ride"] = 313.38, ["Neon|Fly|Ride"] = 109.12, ["Mega"] = 177.19, ["Mega|Ride"] = 169.67, ["Mega|Fly|Ride"] = 330.75}},
    ["rbxassetid://134995672989153"] = {name = "Hammerhead Shark", prices = {["default"] = 8.67, ["Fly"] = 48.82, ["Ride"] = 24.94, ["Neon"] = 29.95, ["Neon|Ride"] = 48.86, ["Neon|Fly|Ride"] = 142.32, ["Mega"] = 85.32, ["Mega|Ride"] = 169.93, ["Mega|Fly|Ride"] = 325.17}},
    ["rbxassetid://15555939727"] = {name = "Snow Monkey", prices = {["default"] = 111.3, ["Fly"] = 174.16, ["Ride"] = 157.5, ["Fly|Ride"] = 308.44, ["Neon"] = 388.49, ["Neon|Ride"] = 426.57, ["Neon|Fly|Ride"] = 546, ["Mega"] = 1699.18, ["Mega|Ride"] = 1181.25, ["Mega|Fly|Ride"] = 1530.38}},
    ["rbxassetid://11758575992"] = {name = "Water Rabbit", prices = {["default"] = 19.69, ["Ride"] = 39.38, ["Fly|Ride"] = 530.24, ["Neon"] = 98.44, ["Neon|Ride"] = 142.32, ["Neon|Fly|Ride"] = 367.5, ["Mega"] = 665.87, ["Mega|Ride"] = 446.25, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://90987982535884"] = {name = "Great Pyrenees", prices = {["default"] = 14.42, ["Ride"] = 33.74, ["Neon"] = 74.74, ["Neon|Ride"] = 127.39, ["Neon|Fly|Ride"] = 160.13, ["Mega"] = 437.07, ["Mega|Ride"] = 350.44, ["Mega|Fly|Ride"] = 431.82}},
    ["rbxassetid://84560154336174"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 31.33, ["Neon"] = 2.1, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 32.32, ["Mega"] = 18.38, ["Mega|Ride"] = 74.64}},
    ["rbxassetid://4506847061"] = {name = "Reindeer", prices = {["default"] = 75.34, ["Fly"] = 106.16, ["Ride"] = 104.07, ["Fly|Ride"] = 184.72, ["Neon"] = 297.23, ["Neon|Fly"] = 352.12, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 334.15, ["Mega|Fly|Ride"] = 1218}},
    ["rbxassetid://98687388677942"] = {name = "Moonpine", prices = {["default"] = 2.1, ["Ride"] = 19.2, ["Neon"] = 4.2, ["Neon|Fly|Ride"] = 588, ["Mega"] = 57.37}},
    ["rbxassetid://11109032702"] = {name = "Green Amazon", prices = {["default"] = 9.18, ["Fly"] = 26.25, ["Ride"] = 20.94, ["Fly|Ride"] = 69.28, ["Neon"] = 44.82, ["Neon|Ride"] = 44.12, ["Neon|Fly|Ride"] = 236.25, ["Mega"] = 296.63, ["Mega|Ride"] = 253.82, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://3743730108"] = {name = "Black Panther", prices = {["default"] = 35.43, ["Ride"] = 52.49, ["Fly|Ride"] = 139.31, ["Neon"] = 211.77, ["Neon|Ride"] = 241.03, ["Neon|Fly|Ride"] = 346.16, ["Mega"] = 918.75, ["Mega|Ride"] = 1028.01, ["Mega|Fly|Ride"] = 1039.69}},
    ["rbxassetid://3181727398"] = {name = "Chocolate Labrador", prices = {["default"] = 2.1, ["Fly"] = 11.82, ["Ride"] = 14.32, ["Fly|Ride"] = 25.54, ["Neon"] = 2.1, ["Neon|Fly"] = 27.55, ["Neon|Ride"] = 11.71, ["Neon|Fly|Ride"] = 36.03, ["Mega"] = 19.69, ["Mega|Fly"] = 32.92, ["Mega|Ride"] = 20.9, ["Mega|Fly|Ride"] = 57.75}},
    ["rbxassetid://134636987874448"] = {name = "Nebula Snake", prices = {["default"] = 2.63, ["Ride"] = 24.94, ["Fly|Ride"] = 98.65, ["Neon"] = 12.79, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 96.74, ["Mega"] = 124.69, ["Mega|Ride"] = 263.39, ["Mega|Fly|Ride"] = 283.57}},
    ["rbxassetid://13104122150"] = {name = "Hippo", prices = {["default"] = 13.57, ["Ride"] = 45.68, ["Neon"] = 125.9, ["Neon|Ride"] = 131.7, ["Neon|Fly|Ride"] = 619.39, ["Mega"] = 420, ["Mega|Ride"] = 504.87, ["Mega|Fly|Ride"] = 581.98}},
    ["rbxassetid://103821295208934"] = {name = "Black Rhino", prices = {["default"] = 2.1, ["Ride"] = 19.2, ["Fly|Ride"] = 212.39, ["Neon"] = 2.1, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 77.79, ["Mega"] = 18.38, ["Mega|Ride"] = 26.25, ["Mega|Fly|Ride"] = 332.4}},
    ["rbxassetid://14782580070"] = {name = "Undead Elk", prices = {["default"] = 8.51, ["Fly"] = 210, ["Ride"] = 20.89, ["Fly|Ride"] = 59.07, ["Neon"] = 17.4, ["Neon|Ride"] = 68.25, ["Neon|Fly|Ride"] = 157.17, ["Mega"] = 381.27, ["Mega|Fly"] = 787.5, ["Mega|Ride"] = 282.19, ["Mega|Fly|Ride"] = 423.74}},
    ["rbxassetid://8566683782"] = {name = "Giant Blue Scarab", prices = {["default"] = 8.72, ["Fly"] = 42.68, ["Ride"] = 18.38, ["Fly|Ride"] = 107.63, ["Neon"] = 52.5, ["Neon|Ride"] = 96.66, ["Neon|Fly|Ride"] = 113.65, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://14850232913"] = {name = "Cute-A-Cabra", prices = {["default"] = 2.1, ["Ride"] = 23.23, ["Fly|Ride"] = 78.48, ["Neon"] = 15.54, ["Neon|Fly"] = 699.57, ["Neon|Ride"] = 39.22, ["Mega"] = 157.49, ["Mega|Ride"] = 212.41, ["Mega|Fly|Ride"] = 243.75}},
    ["rbxassetid://15508248825"] = {name = "Eggnog Dog", prices = {["default"] = 21, ["Fly"] = 2123.71, ["Ride"] = 99.7, ["Neon"] = 77.7, ["Neon|Ride"] = 193.82, ["Neon|Fly|Ride"] = 6189.84, ["Mega"] = 314.47, ["Mega|Ride"] = 374.73, ["Mega|Fly|Ride"] = 348.16}},
    ["rbxassetid://17822797244"] = {name = "Orange Betta Fish", prices = {["default"] = 2.1, ["Ride"] = 17.71, ["Fly|Ride"] = 126.3, ["Neon"] = 5.9, ["Neon|Ride"] = 39.38, ["Mega"] = 75.44, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 288.74}},
    ["rbxassetid://9922274393"] = {name = "Retired Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://103431939950304"] = {name = "Pink Dog", prices = {["default"] = 2.1, ["Ride"] = 39.38, ["Neon"] = 3.4, ["Neon|Ride"] = 21.19, ["Mega"] = 25.5, ["Mega|Ride"] = 111.56, ["Mega|Fly|Ride"] = 334.28}},
    ["rbxassetid://15227882502"] = {name = "Christmas Future Egg", prices = {["default"] = 31.39}},
    ["rbxassetid://12597276740"] = {name = "Red Sand Dollar", prices = {["default"] = 43.42, ["Fly"] = 91.88, ["Ride"] = 47.25, ["Fly|Ride"] = 207.08, ["Neon"] = 210, ["Neon|Ride"] = 169.93, ["Neon|Fly|Ride"] = 1062, ["Mega|Ride"] = 1133.14, ["Mega|Fly|Ride"] = 750.75}},
    ["rbxassetid://136447612467002"] = {name = "Glyptodon Ducky", prices = {["default"] = 2.1, ["Fly|Ride"] = 140.59, ["Neon"] = 2.1, ["Neon|Ride"] = 28.88, ["Mega"] = 20.98, ["Mega|Ride"] = 57.28, ["Mega|Fly|Ride"] = 168}},
    ["rbxassetid://101033810950061"] = {name = "Sea Slug", prices = {["default"] = 451.68, ["Ride"] = 510.57, ["Fly|Ride"] = 654.94, ["Neon"] = 1557.55, ["Neon|Ride"] = 2266.27, ["Neon|Fly|Ride"] = 1968.75, ["Mega"] = 16991.61, ["Mega|Fly|Ride"] = 5657.16}},
    ["rbxassetid://14353536658"] = {name = "Birthday Butterfly 2023", prices = {["default"] = 8.5, ["Fly"] = 14.44, ["Ride"] = 38.96, ["Fly|Ride"] = 78.6, ["Neon"] = 19.69, ["Neon|Ride"] = 28.67, ["Neon|Fly|Ride"] = 155.55, ["Mega"] = 196.88, ["Mega|Fly|Ride"] = 520.42}},
    ["rbxassetid://9938967851"] = {name = "Tan Chow-Chow", prices = {["default"] = 2.1, ["Fly"] = 91.88, ["Ride"] = 17.9, ["Fly|Ride"] = 31.5, ["Neon"] = 21.25, ["Neon|Ride"] = 40.36, ["Neon|Fly|Ride"] = 85.87, ["Mega"] = 144.27, ["Mega|Ride"] = 137.82, ["Mega|Fly|Ride"] = 190.32}},
    ["rbxassetid://14448124117"] = {name = "Chipmunk", prices = {["default"] = 15.94, ["Ride"] = 59.06, ["Fly|Ride"] = 59.07, ["Neon"] = 71.09, ["Neon|Ride"] = 84.96, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 656.25, ["Mega|Ride"] = 446.25, ["Mega|Fly|Ride"] = 518.44}},
    ["rbxassetid://13104108894"] = {name = "Lammergeier", prices = {["default"] = 3.94, ["Fly"] = 26.25, ["Ride"] = 31.49, ["Fly|Ride"] = 393.75, ["Neon"] = 26.24, ["Neon|Ride"] = 65.63, ["Mega"] = 210, ["Mega|Ride"] = 144.44, ["Mega|Fly|Ride"] = 708.75}},
    ["rbxassetid://14446659851"] = {name = "Raccoon", prices = {["default"] = 23.63, ["Ride"] = 57.33, ["Fly|Ride"] = 124.21, ["Neon"] = 62.93, ["Neon|Fly"] = 108.94, ["Neon|Ride"] = 115.59, ["Neon|Fly|Ride"] = 545.87, ["Mega"] = 397.19, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 488.92}},
    ["rbxassetid://84477079324217"] = {name = "Peachick", prices = {["default"] = 3.94, ["Fly"] = 105, ["Ride"] = 22.08, ["Fly|Ride"] = 32.82, ["Neon"] = 15.42, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 185.72, ["Mega"] = 170.61, ["Mega|Fly"] = 490.65, ["Mega|Ride"] = 275.63}},
    ["rbxassetid://9718162456"] = {name = "Donkey", prices = {["default"] = 2.1, ["Fly"] = 15.94, ["Ride"] = 15.9, ["Fly|Ride"] = 76.47, ["Neon"] = 2.1, ["Neon|Fly"] = 41.99, ["Neon|Ride"] = 11.6, ["Neon|Fly|Ride"] = 59.76, ["Mega"] = 12.99, ["Mega|Fly"] = 37.05, ["Mega|Ride"] = 33.97, ["Mega|Fly|Ride"] = 117.9}},
    ["rbxassetid://93800993117604"] = {name = "Love Bird", prices = {["default"] = 9.18, ["Fly"] = 77.79, ["Ride"] = 39.09, ["Fly|Ride"] = 157.94, ["Neon"] = 28.65, ["Neon|Fly"] = 387.66, ["Neon|Ride"] = 47.25, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 112.22, ["Mega|Ride"] = 223.04, ["Mega|Fly|Ride"] = 366.19}},
    ["rbxassetid://13665143675"] = {name = "Lion Cub", prices = {["default"] = 259.88, ["Ride"] = 288.75, ["Fly|Ride"] = 361.04, ["Neon"] = 721.88, ["Neon|Ride"] = 989.63, ["Neon|Fly|Ride"] = 1008.89, ["Mega|Fly|Ride"] = 3281.25}},
    ["rbxassetid://13883284001"] = {name = "Ice Cream Hermit Crab", prices = {["default"] = 74.38, ["Ride"] = 100.91, ["Fly|Ride"] = 7786.54, ["Neon"] = 365.29, ["Neon|Ride"] = 341.25, ["Neon|Fly|Ride"] = 433.13, ["Mega"] = 4247.91, ["Mega|Ride"] = 3360, ["Mega|Fly|Ride"] = 1558.99}},
    ["rbxassetid://8938701212"] = {name = "Woodpecker", prices = {["default"] = 2.1, ["Fly"] = 28.81, ["Ride"] = 10.5, ["Fly|Ride"] = 39.34, ["Neon"] = 13.12, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 59.49, ["Mega|Fly"] = 211.35, ["Mega|Ride"] = 92.4, ["Mega|Fly|Ride"] = 157.12}},
    ["rbxassetid://4800190034"] = {name = "Toucan", prices = {["default"] = 2.1, ["Fly"] = 16.95, ["Ride"] = 10.63, ["Fly|Ride"] = 36.01, ["Neon"] = 6.18, ["Neon|Fly"] = 28.67, ["Neon|Ride"] = 15.74, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 60.52, ["Mega|Fly"] = 142.32, ["Mega|Ride"] = 93.19, ["Mega|Fly|Ride"] = 142.32}},
    ["rbxassetid://15886122789"] = {name = "Deathstalker Scorpion", prices = {["default"] = 2.1, ["Ride"] = 16.92, ["Fly|Ride"] = 98.44, ["Neon"] = 14.05, ["Neon|Fly|Ride"] = 212.41, ["Mega"] = 131.25, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 171.78}},
    ["rbxassetid://12139402705"] = {name = "Sheeeeep", prices = {["default"] = 222.08, ["Fly"] = 348.25, ["Ride"] = 269.4, ["Fly|Ride"] = 301.88, ["Neon"] = 1392.95, ["Neon|Ride"] = 1104.48, ["Neon|Fly|Ride"] = 1140.58, ["Mega|Fly|Ride"] = 3905.96}},
    ["rbxassetid://7126720389"] = {name = "Hydra", prices = {["default"] = 2.1, ["Fly"] = 16.64, ["Ride"] = 13.13, ["Fly|Ride"] = 34.01, ["Neon"] = 15.31, ["Neon|Fly"] = 155.53, ["Neon|Ride"] = 24.05, ["Neon|Fly|Ride"] = 99.85, ["Mega"] = 212.41, ["Mega|Ride"] = 212.41, ["Mega|Fly|Ride"] = 294}},
    ["rbxassetid://17662289865"] = {name = "Punk Pony", prices = {["default"] = 4.6, ["Ride"] = 31.36, ["Fly|Ride"] = 212.39, ["Neon"] = 24.44, ["Neon|Ride"] = 75.42, ["Neon|Fly|Ride"] = 212.41, ["Mega"] = 197.39, ["Mega|Ride"] = 113.65, ["Mega|Fly|Ride"] = 232.15}},
    ["rbxassetid://84009422958505"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 196.88, ["Ride"] = 77.79, ["Neon"] = 6.98, ["Neon|Ride"] = 26.52, ["Mega"] = 36.12, ["Mega|Ride"] = 71.16, ["Mega|Fly|Ride"] = 380.63}},
    ["rbxassetid://9473352533"] = {name = "Space Whale", prices = {["default"] = 11.54, ["Fly"] = 46.38, ["Ride"] = 17.05, ["Fly|Ride"] = 55.13, ["Neon"] = 52.5, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 97.13, ["Neon|Fly|Ride"] = 140.17, ["Mega"] = 576.95, ["Mega|Ride"] = 424.8, ["Mega|Fly|Ride"] = 436.41}},
    ["rbxassetid://71528203783155"] = {name = "Pupcake", prices = {["default"] = 39.77, ["Ride"] = 52.5, ["Fly|Ride"] = 262.5, ["Neon"] = 85.23, ["Neon|Ride"] = 167.42, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 383.34, ["Mega|Fly"] = 2230.16, ["Mega|Ride"] = 346.24, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://4440867010"] = {name = "Drake", prices = {["default"] = 20.98, ["Fly"] = 155.56, ["Ride"] = 41.97, ["Neon"] = 380.63, ["Neon|Ride"] = 170.62, ["Neon|Fly|Ride"] = 208.19, ["Mega"] = 1047.12, ["Mega|Ride"] = 783.12, ["Mega|Fly|Ride"] = 720.03}},
    ["rbxassetid://9708962205"] = {name = "Parakeet", prices = {["default"] = 2.1, ["Fly"] = 12.71, ["Ride"] = 12.52, ["Fly|Ride"] = 30.19, ["Neon"] = 2.1, ["Neon|Fly"] = 20.98, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 46.31, ["Mega"] = 15.75, ["Mega|Ride"] = 35.25, ["Mega|Fly|Ride"] = 77.44}},
    ["rbxassetid://4883302468"] = {name = "Shrew", prices = {["default"] = 170.61, ["Fly"] = 236.25, ["Ride"] = 196.88, ["Fly|Ride"] = 242.82, ["Neon"] = 828.93, ["Neon|Ride"] = 786.19, ["Neon|Fly|Ride"] = 807.01, ["Mega|Fly|Ride"] = 3249.87}},
    ["rbxassetid://11507151679"] = {name = "Irish Elk", prices = {["default"] = 9.17, ["Fly"] = 65.63, ["Ride"] = 36.01, ["Fly|Ride"] = 106.2, ["Neon"] = 63.56, ["Neon|Ride"] = 113.65, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 283.57, ["Mega|Ride"] = 311.26, ["Mega|Fly|Ride"] = 526.76}},
    ["rbxassetid://17163957321"] = {name = "Blue Jay", prices = {["default"] = 2.1, ["Fly"] = 15.89, ["Ride"] = 19.69, ["Fly|Ride"] = 59.07, ["Neon"] = 6.57, ["Neon|Fly|Ride"] = 71.14, ["Mega"] = 61.69, ["Mega|Fly"] = 111.57, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 146.22}},
    ["rbxassetid://8705079225"] = {name = "Abyssinian Cat", prices = {["default"] = 2.1, ["Fly"] = 28.69, ["Ride"] = 15.65, ["Fly|Ride"] = 42.33, ["Neon"] = 2.49, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 20.11, ["Neon|Fly|Ride"] = 96.5, ["Mega"] = 19.11, ["Mega|Fly"] = 127.45, ["Mega|Ride"] = 39.46, ["Mega|Fly|Ride"] = 105.1}},
    ["rbxassetid://17059483392"] = {name = "Velociraptor", prices = {["default"] = 2.1, ["Ride"] = 28.86, ["Fly|Ride"] = 141.91, ["Neon"] = 14.99, ["Neon|Ride"] = 19.14, ["Neon|Fly|Ride"] = 113.65, ["Mega"] = 167.99, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://16548686870"] = {name = "Hamster", prices = {["default"] = 8.71, ["Fly"] = 18.41, ["Ride"] = 27.9, ["Fly|Ride"] = 67.99, ["Neon"] = 27.57, ["Neon|Ride"] = 55.25, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 275.06, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 295.32}},
    ["rbxassetid://13883285383"] = {name = "Castle Hermit Crab", prices = {["default"] = 6.54, ["Ride"] = 39.38, ["Neon"] = 32.92, ["Neon|Ride"] = 142.32, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 275.63, ["Mega|Ride"] = 201.97, ["Mega|Fly|Ride"] = 292.03}},
    ["rbxassetid://82240382561696"] = {name = "Cocoadile", prices = {["default"] = 2.1, ["Neon"] = 3.93, ["Neon|Fly"] = 71.15, ["Neon|Ride"] = 20.24, ["Neon|Fly|Ride"] = 424.8, ["Mega"] = 20.9, ["Mega|Ride"] = 63.73, ["Mega|Fly|Ride"] = 118.02}},
    ["rbxassetid://74702714943302"] = {name = "Grave Owl", prices = {["default"] = 6.03, ["Ride"] = 24.76, ["Fly|Ride"] = 95.59, ["Neon"] = 21.19, ["Neon|Fly"] = 102.38, ["Neon|Ride"] = 28.7, ["Neon|Fly|Ride"] = 113.64, ["Mega"] = 113.65, ["Mega|Ride"] = 114.66, ["Mega|Fly|Ride"] = 227.28}},
    ["rbxassetid://97556530589327"] = {name = "Bison", prices = {["default"] = 2.1, ["Ride"] = 31.36, ["Neon"] = 3.68, ["Neon|Ride"] = 63.6, ["Mega"] = 20.15, ["Mega|Ride"] = 56.44, ["Mega|Fly|Ride"] = 155.55}},
    ["rbxassetid://11694855214"] = {name = "Shetland Pony Dark Brown", prices = {["default"] = 2.1, ["Fly"] = 40.05, ["Ride"] = 18.38, ["Fly|Ride"] = 44.63, ["Neon"] = 3.93, ["Neon|Ride"] = 24.44, ["Neon|Fly|Ride"] = 104.08, ["Mega"] = 46.57, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 195.57}},
    ["rbxassetid://14398823196"] = {name = "Alpaca", prices = {["default"] = 1089.38, ["Ride"] = 1036.88, ["Fly|Ride"] = 1365, ["Neon|Fly|Ride"] = 4702.44, ["Mega|Fly|Ride"] = 15577.06}},
    ["rbxassetid://5721843716"] = {name = "Pterodactyl", prices = {["default"] = 2.1, ["Fly"] = 19.09, ["Ride"] = 13, ["Fly|Ride"] = 26.25, ["Neon"] = 17.07, ["Neon|Fly"] = 35.44, ["Neon|Ride"] = 28.39, ["Neon|Fly|Ride"] = 70.88, ["Mega"] = 164.07, ["Mega|Ride"] = 212.41, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://82057257613990"] = {name = "Unicorn Ducky", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 83.91, ["Neon"] = 5.25, ["Neon|Ride"] = 52.5, ["Mega"] = 23.63, ["Mega|Fly"] = 315, ["Mega|Ride"] = 103.37, ["Mega|Fly|Ride"] = 303.19}},
    ["rbxassetid://4708551366"] = {name = "Frog", prices = {["default"] = 6.85, ["Ride"] = 22.1, ["Fly|Ride"] = 39.29, ["Neon"] = 27.56, ["Neon|Ride"] = 34.35, ["Neon|Fly|Ride"] = 101.79, ["Mega"] = 381.27, ["Mega|Ride"] = 228.38, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://4800189682"] = {name = "Starfish", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 12.52, ["Fly|Ride"] = 37.91, ["Neon"] = 9.19, ["Neon|Fly"] = 25.74, ["Neon|Ride"] = 16.95, ["Neon|Fly|Ride"] = 54.75, ["Mega"] = 57.33, ["Mega|Ride"] = 62.67, ["Mega|Fly|Ride"] = 137.82}},
    ["rbxassetid://16736753854"] = {name = "Candy Cane Snail", prices = {["default"] = 46.56, ["Ride"] = 82.84, ["Fly|Ride"] = 371.46, ["Neon"] = 170.63, ["Neon|Ride"] = 341.25, ["Mega"] = 769.13, ["Mega|Ride"] = 733.69, ["Mega|Fly|Ride"] = 935.62}},
    ["rbxassetid://10393730410"] = {name = "Orca", prices = {["default"] = 2.1, ["Fly"] = 28.69, ["Ride"] = 15.75, ["Fly|Ride"] = 62.3, ["Neon"] = 5.25, ["Neon|Ride"] = 32.82, ["Mega"] = 55.99, ["Mega|Ride"] = 155.48, ["Mega|Fly|Ride"] = 235.99}},
    ["rbxassetid://111642509798043"] = {name = "Toxic Kaijunior", prices = {["default"] = 5.25, ["Fly"] = 73.41, ["Ride"] = 23.38, ["Fly|Ride"] = 52.5, ["Neon"] = 24.4, ["Neon|Fly"] = 46.44, ["Neon|Ride"] = 45.68, ["Neon|Fly|Ride"] = 120.91, ["Mega"] = 131.25, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 137.82}},
    ["rbxassetid://14146181621"] = {name = "Tawny Frogmouth", prices = {["default"] = 2.1, ["Ride"] = 131.25, ["Fly|Ride"] = 65.85, ["Neon"] = 16.93, ["Neon|Fly"] = 62.69, ["Neon|Ride"] = 283.57, ["Mega"] = 82.84}},
    ["rbxassetid://9474010501"] = {name = "Ribbon Seal", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 10.5, ["Neon"] = 3.63, ["Neon|Ride"] = 19.57, ["Neon|Fly|Ride"] = 90.12, ["Mega"] = 27.9, ["Mega|Fly"] = 108.94, ["Mega|Ride"] = 57.28, ["Mega|Fly|Ride"] = 171.94}},
    ["rbxassetid://6776872152"] = {name = "Red Squirrel", prices = {["default"] = 12.92, ["Fly"] = 13.65, ["Ride"] = 23.66, ["Fly|Ride"] = 31.63, ["Neon"] = 121.06, ["Neon|Ride"] = 106.21, ["Neon|Fly|Ride"] = 119.43, ["Mega"] = 368.52, ["Mega|Ride"] = 424.8, ["Mega|Fly|Ride"] = 514.19}},
    ["rbxassetid://84140820920420"] = {name = "Siamese Cat", prices = {["default"] = 806.48, ["Ride"] = 840, ["Fly|Ride"] = 918.75, ["Neon"] = 1904.44, ["Neon|Ride"] = 1763.99, ["Neon|Fly|Ride"] = 1968.75, ["Mega"] = 7788.54, ["Mega|Ride"] = 6655.41, ["Mega|Fly|Ride"] = 4725}},
    ["rbxassetid://3181727773"] = {name = "Bunny", prices = {["default"] = 2.1, ["Fly"] = 17.8, ["Ride"] = 15.94, ["Fly|Ride"] = 142.3, ["Neon"] = 3.63, ["Neon|Fly"] = 28.65, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 39.35, ["Mega"] = 62.99, ["Mega|Ride"] = 37.27, ["Mega|Fly|Ride"] = 127.32}},
    ["rbxassetid://17120012859"] = {name = "Praying Mantis", prices = {["default"] = 3.93, ["Fly"] = 26.25, ["Ride"] = 39.38, ["Fly|Ride"] = 116.82, ["Neon"] = 28.59, ["Neon|Ride"] = 125.99, ["Neon|Fly|Ride"] = 105, ["Mega"] = 144.38, ["Mega|Ride"] = 195.44, ["Mega|Fly|Ride"] = 261.27}},
    ["rbxassetid://4440866528"] = {name = "Turkey", prices = {["default"] = 45.89, ["Fly"] = 127.39, ["Ride"] = 65.58, ["Fly|Ride"] = 127.38, ["Neon"] = 459.38, ["Neon|Ride"] = 262.49, ["Neon|Fly|Ride"] = 301.88, ["Mega"] = 2941.14, ["Mega|Fly|Ride"] = 1654.57}},
    ["rbxassetid://9287841987"] = {name = "Black Springer Spaniel", prices = {["default"] = 26.24, ["Ride"] = 30.19, ["Fly|Ride"] = 98.44, ["Neon"] = 142.3, ["Neon|Ride"] = 171.78, ["Neon|Fly|Ride"] = 708.36, ["Mega"] = 638.51, ["Mega|Ride"] = 726.41, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://87613898139280"] = {name = "Ranger Beaver", prices = {["default"] = 10.5, ["Ride"] = 24.44, ["Fly|Ride"] = 212.15, ["Neon"] = 65.63, ["Neon|Ride"] = 109.12, ["Neon|Fly|Ride"] = 142.32, ["Mega"] = 328.13, ["Mega|Ride"] = 452.71, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://88389663444803"] = {name = "Mirai Moth", prices = {["default"] = 29.6, ["Fly"] = 113.64, ["Ride"] = 104.07, ["Neon"] = 65.58, ["Neon|Ride"] = 356.34, ["Neon|Fly|Ride"] = 463.32, ["Mega"] = 306.48, ["Mega|Ride"] = 356.34, ["Mega|Fly|Ride"] = 532.23}},
    ["rbxassetid://128469688002747"] = {name = "Moonlight Moth", prices = {["default"] = 72.1, ["Ride"] = 65.58, ["Neon"] = 212.39, ["Neon|Ride"] = 283.1, ["Neon|Fly|Ride"] = 717.9, ["Mega"] = 652.98, ["Mega|Ride"] = 446.25, ["Mega|Fly|Ride"] = 734.35}},
    ["rbxassetid://13936753561"] = {name = "Dylan", prices = {["default"] = 11.8}},
    ["rbxassetid://10606175827"] = {name = "Koi Carp", prices = {["default"] = 4.19, ["Ride"] = 26.24, ["Neon"] = 40.1, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 35.85, ["Neon|Fly|Ride"] = 142.32, ["Mega"] = 210, ["Mega|Ride"] = 195.08, ["Mega|Fly|Ride"] = 236.46}},
    ["rbxassetid://84529929751558"] = {name = "Old King Coal", prices = {["default"] = 2.1, ["Neon"] = 31.7, ["Mega"] = 424.29}},
    ["rbxassetid://11706110842"] = {name = "Snowball Pet", prices = {["default"] = 45.91, ["Fly"] = 105.97, ["Ride"] = 52.5, ["Fly|Ride"] = 125.15, ["Neon"] = 229.69, ["Neon|Ride"] = 205.94, ["Neon|Fly|Ride"] = 313.29, ["Mega"] = 750.83, ["Mega|Ride"] = 582.75, ["Mega|Fly|Ride"] = 603.17}},
    ["rbxassetid://6404812664"] = {name = "Ladybug", prices = {["default"] = 3.82, ["Fly"] = 15.74, ["Ride"] = 13.71, ["Fly|Ride"] = 37.36, ["Neon"] = 20.98, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 24.92, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 325, ["Mega|Ride"] = 185.72, ["Mega|Fly|Ride"] = 216.56}},
    ["rbxassetid://95046891836017"] = {name = "Clover Cow", prices = {["default"] = 3.93, ["Fly"] = 212.39, ["Ride"] = 19.11, ["Fly|Ride"] = 83.94, ["Neon"] = 13.13, ["Neon|Fly"] = 2321.28, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 99.21, ["Mega"] = 97.49, ["Mega|Ride"] = 141.75, ["Mega|Fly|Ride"] = 242.24}},
    ["rbxassetid://123759251940984"] = {name = "Oakee Knight", prices = {["default"] = 2.1, ["Neon"] = 3.82, ["Neon|Ride"] = 42.49, ["Mega"] = 26.23, ["Mega|Ride"] = 155.55}},
    ["rbxassetid://9287842106"] = {name = "Brown Springer Spaniel", prices = {["default"] = 32.81, ["Fly"] = 148.32, ["Ride"] = 57.14, ["Fly|Ride"] = 104.07, ["Neon"] = 142.3, ["Neon|Ride"] = 184.89, ["Neon|Fly|Ride"] = 283.57, ["Mega|Ride"] = 662.68, ["Mega|Fly|Ride"] = 576.19}},
    ["rbxassetid://83890934284839"] = {name = "Zeopod", prices = {["default"] = 2.1, ["Ride"] = 28.75, ["Neon"] = 5.25, ["Neon|Fly"] = 145.69, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 223.13, ["Mega"] = 84}},
    ["rbxassetid://107096792267421"] = {name = "General Sheepdog", prices = {["default"] = 3.86, ["Ride"] = 185.68, ["Neon"] = 62.99, ["Neon|Ride"] = 142.32, ["Neon|Fly|Ride"] = 297.36, ["Mega"] = 320.25, ["Mega|Ride"] = 248.07, ["Mega|Fly|Ride"] = 950.49}},
    ["rbxassetid://5721844511"] = {name = "Woolly Mammoth", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 13.1, ["Fly|Ride"] = 57.75, ["Neon"] = 7.87, ["Neon|Ride"] = 40.69, ["Neon|Fly|Ride"] = 92.87, ["Mega|Ride"] = 165.38, ["Mega|Fly|Ride"] = 232.15}},
    ["rbxassetid://8143039445"] = {name = "Summer Walrus", prices = {["default"] = 3.93, ["Fly"] = 52.5, ["Ride"] = 21.2, ["Neon"] = 77.75, ["Neon|Fly"] = 36.11, ["Neon|Ride"] = 127.45, ["Mega"] = 288.75, ["Mega|Ride"] = 326.05, ["Mega|Fly|Ride"] = 421.98}},
    ["rbxassetid://136696735147963"] = {name = "Chilling Spider", prices = {["default"] = 3.56, ["Ride"] = 23.38, ["Neon"] = 18.34, ["Neon|Ride"] = 109.12, ["Neon|Fly|Ride"] = 212.41, ["Mega"] = 196.88, ["Mega|Ride"] = 261.19, ["Mega|Fly|Ride"] = 313.29}},
    ["rbxassetid://133768672320906"] = {name = "Catte", prices = {["default"] = 32.94, ["Fly|Ride"] = 283.53, ["Neon"] = 197.54, ["Neon|Ride"] = 212.41, ["Mega"] = 1023.77, ["Mega|Ride"] = 928.18, ["Mega|Fly|Ride"] = 708.36}},
    ["rbxassetid://12139319231"] = {name = "Feesh", prices = {["default"] = 31.46, ["Ride"] = 38.96, ["Neon"] = 121.06, ["Neon|Ride"] = 590.63, ["Mega"] = 990.94, ["Mega|Ride"] = 769.13, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://13685039170"] = {name = "Lobster", prices = {["default"] = 3.56, ["Ride"] = 105, ["Neon"] = 22.3, ["Neon|Ride"] = 393.75, ["Mega"] = 408.19, ["Mega|Ride"] = 422.68, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://87668315398037"] = {name = "Mecha R4BBIT", prices = {["default"] = 12.58, ["Ride"] = 105, ["Fly|Ride"] = 210, ["Neon"] = 208.14, ["Neon|Ride"] = 849.59, ["Neon|Fly|Ride"] = 304.11, ["Mega"] = 477.75, ["Mega|Ride"] = 529.95, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://120262676323297"] = {name = "Kelp Hunter", prices = {["default"] = 5.25, ["Ride"] = 52.5, ["Neon"] = 42.47, ["Mega"] = 708.36, ["Mega|Fly|Ride"] = 567.11}},
    ["rbxassetid://12403864254"] = {name = "Gorilla", prices = {["default"] = 2.1, ["Fly"] = 22.92, ["Ride"] = 14.43, ["Fly|Ride"] = 58.17, ["Neon"] = 5.04, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 20.98, ["Neon|Fly|Ride"] = 55.12, ["Mega"] = 26.25, ["Mega|Ride"] = 42.42, ["Mega|Fly|Ride"] = 144.37}},
    ["rbxassetid://124908510040897"] = {name = "Mistletroll", prices = {["default"] = 6.56, ["Ride"] = 31.24, ["Neon"] = 46.41, ["Neon|Fly"] = 464.27, ["Neon|Ride"] = 43.31, ["Neon|Fly|Ride"] = 160.13, ["Mega"] = 146.5, ["Mega|Ride"] = 186.92, ["Mega|Fly|Ride"] = 368.52}},
    ["rbxassetid://11189235896"] = {name = "Persian Cat", prices = {["default"] = 2.1, ["Fly"] = 15.94, ["Ride"] = 16.94, ["Fly|Ride"] = 44.56, ["Neon"] = 4.66, ["Neon|Fly"] = 33.68, ["Neon|Ride"] = 24.94, ["Neon|Fly|Ride"] = 71.16, ["Mega"] = 28.88, ["Mega|Ride"] = 44.63, ["Mega|Fly|Ride"] = 118.13}},
    ["rbxassetid://14457148635"] = {name = "Magma Snail", prices = {["default"] = 2.63, ["Fly"] = 59.07, ["Ride"] = 23.04, ["Fly|Ride"] = 65.63, ["Neon"] = 15.12, ["Neon|Ride"] = 121.09, ["Neon|Fly|Ride"] = 142.32, ["Mega"] = 359.63, ["Mega|Ride"] = 241.44}},
    ["rbxassetid://11694853423"] = {name = "Shetland Pony White", prices = {["default"] = 7.87, ["Ride"] = 25.49, ["Fly|Ride"] = 142.27, ["Neon"] = 36.25, ["Neon|Ride"] = 134.89, ["Neon|Fly|Ride"] = 242.15, ["Mega"] = 424.8, ["Mega|Fly|Ride"] = 928.55}},
    ["rbxassetid://4621220568"] = {name = "Rat", prices = {["default"] = 3.93, ["Ride"] = 20.37, ["Fly|Ride"] = 53.41, ["Neon"] = 25.5, ["Neon|Fly"] = 28.69, ["Neon|Ride"] = 28.69, ["Neon|Fly|Ride"] = 57.54, ["Mega"] = 185.07, ["Mega|Ride"] = 424.8, ["Mega|Fly|Ride"] = 274.32}},
    ["rbxassetid://8938702150"] = {name = "Pine Marten", prices = {["default"] = 2.1, ["Fly"] = 33.71, ["Ride"] = 14.44, ["Fly|Ride"] = 59.36, ["Neon"] = 14.44, ["Neon|Ride"] = 79.65, ["Mega"] = 79.3, ["Mega|Ride"] = 416.31, ["Mega|Fly|Ride"] = 420.56}},
    ["rbxassetid://120359009390464"] = {name = "Turtle Doves", prices = {["default"] = 5.24, ["Fly"] = 131.25, ["Ride"] = 24.14, ["Neon"] = 15.73, ["Neon|Fly"] = 437.07, ["Neon|Ride"] = 42.49, ["Neon|Fly|Ride"] = 174.57, ["Mega"] = 78.59, ["Mega|Ride"] = 141.62, ["Mega|Fly|Ride"] = 280.88}},
    ["rbxassetid://71032455578324"] = {name = "Chihuahua", prices = {["default"] = 3.93, ["Ride"] = 57.33, ["Fly|Ride"] = 280.24, ["Neon"] = 61.57, ["Neon|Ride"] = 183.75, ["Neon|Fly|Ride"] = 261.19, ["Mega"] = 282.19, ["Mega|Ride"] = 393.8, ["Mega|Fly|Ride"] = 498.26}},
    ["rbxassetid://11505487641"] = {name = "Ram", prices = {["default"] = 57.68, ["Fly"] = 99.84, ["Ride"] = 87.18, ["Fly|Ride"] = 139.11, ["Neon"] = 208.94, ["Neon|Ride"] = 231, ["Neon|Fly|Ride"] = 420, ["Mega"] = 2548.75, ["Mega|Ride"] = 1005.71, ["Mega|Fly|Ride"] = 915.04}},
    ["rbxassetid://117821626163847"] = {name = "Chanekeh", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 2.1, ["Neon|Ride"] = 21.25, ["Mega"] = 24.44, ["Mega|Fly"] = 84.97, ["Mega|Ride"] = 41.81, ["Mega|Fly|Ride"] = 113.65}},
    ["rbxassetid://14266737982"] = {name = "Cassowary", prices = {["default"] = 10.5, ["Ride"] = 131.25, ["Neon"] = 85.29, ["Mega"] = 312.38, ["Mega|Ride"] = 464.28, ["Mega|Fly|Ride"] = 849.59}},
    ["rbxassetid://13693650831"] = {name = "Leopard Shark", prices = {["default"] = 38.99, ["Fly"] = 42.49, ["Ride"] = 73.5, ["Fly|Ride"] = 1039.56, ["Neon"] = 196.88, ["Neon|Ride"] = 278.58, ["Mega|Ride"] = 1167.13, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://100909868233186"] = {name = "Kappakid", prices = {["default"] = 3.93, ["Fly"] = 190.32, ["Ride"] = 23.63, ["Fly|Ride"] = 91.88, ["Neon"] = 16.67, ["Neon|Ride"] = 135.02, ["Neon|Fly|Ride"] = 135.71, ["Mega"] = 141.75, ["Mega|Ride"] = 213.62, ["Mega|Fly|Ride"] = 280.38}},
    ["rbxassetid://127061844219486"] = {name = "Patchy Bear", prices = {["default"] = 2.1, ["Fly"] = 157.5, ["Ride"] = 18.38, ["Fly|Ride"] = 137.82, ["Neon"] = 3.93, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 14.85, ["Mega|Ride"] = 31.5, ["Mega|Fly|Ride"] = 101.07}},
    ["rbxassetid://6998402749"] = {name = "Merhorse", prices = {["default"] = 2.1, ["Fly"] = 18.51, ["Ride"] = 11.63, ["Fly|Ride"] = 44.56, ["Neon"] = 11.82, ["Neon|Fly"] = 74.29, ["Neon|Ride"] = 22.02, ["Neon|Fly|Ride"] = 55.13, ["Mega"] = 424.1, ["Mega|Fly"] = 212.41, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 211.03}},
    ["rbxassetid://3181727196"] = {name = "Beaver", prices = {["default"] = 2.1, ["Fly"] = 16.69, ["Ride"] = 10.48, ["Fly|Ride"] = 48.47, ["Neon"] = 2.1, ["Neon|Fly"] = 77.6, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 86.61, ["Mega"] = 17.4, ["Mega|Ride"] = 69.55, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://10377935981"] = {name = "Badger", prices = {["default"] = 2.1, ["Ride"] = 13.13, ["Fly|Ride"] = 92.39, ["Neon"] = 3.68, ["Neon|Fly"] = 28.65, ["Neon|Ride"] = 20.2, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 35.44, ["Mega|Fly"] = 168, ["Mega|Ride"] = 38.25, ["Mega|Fly|Ride"] = 157.34}},
    ["rbxassetid://118143096743818"] = {name = "Granny Wolf", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 2.56, ["Neon|Ride"] = 39.38, ["Mega"] = 19.69, ["Mega|Fly|Ride"] = 309.75}},
    ["rbxassetid://18819382634"] = {name = "Singularity Beetle", prices = {["default"] = 3.94, ["Ride"] = 157.5, ["Fly|Ride"] = 361.04, ["Neon"] = 25.49, ["Neon|Ride"] = 44.63, ["Neon|Fly|Ride"] = 637.2, ["Mega"] = 157.5, ["Mega|Ride"] = 169.93, ["Mega|Fly|Ride"] = 915.48}},
    ["rbxassetid://13664716167"] = {name = "Ostrich", prices = {["default"] = 5.23, ["Ride"] = 37.17, ["Fly|Ride"] = 42.49, ["Neon"] = 40.61, ["Neon|Fly"] = 76.46, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 454.54, ["Mega|Ride"] = 393.74, ["Mega|Fly|Ride"] = 364.88}},
    ["rbxassetid://3710822879"] = {name = "Penguin", prices = {["default"] = 6.13, ["Fly"] = 24.93, ["Ride"] = 21.21, ["Fly|Ride"] = 37.56, ["Neon"] = 32.82, ["Neon|Fly"] = 105.77, ["Neon|Ride"] = 33.84, ["Neon|Fly|Ride"] = 86.66, ["Mega"] = 294.82, ["Mega|Ride"] = 304.29, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://12778628745"] = {name = "Chef Gorilla", prices = {["default"] = 131.25, ["Ride"] = 98.9, ["Fly|Ride"] = 196.87, ["Neon"] = 212.63, ["Neon|Ride"] = 525.7, ["Mega"] = 1331.74, ["Mega|Ride"] = 1501.64, ["Mega|Fly|Ride"] = 1316.86}},
    ["rbxassetid://138841259551372"] = {name = "Vermilion Butterfly", prices = {["default"] = 8.5, ["Fly"] = 92.88, ["Ride"] = 42, ["Fly|Ride"] = 99.84, ["Neon"] = 49.83, ["Neon|Fly"] = 127.42, ["Mega"] = 571.7, ["Mega|Fly"] = 652.08, ["Mega|Ride"] = 572.92}},
    ["rbxassetid://3181727125"] = {name = "Snow Puma", prices = {["default"] = 2.1, ["Fly"] = 12.74, ["Ride"] = 17, ["Fly|Ride"] = 46.66, ["Neon"] = 2.63, ["Neon|Fly"] = 42.47, ["Neon|Ride"] = 25.47, ["Neon|Fly|Ride"] = 62.55, ["Mega"] = 26.25, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://3181728160"] = {name = "Shiba Inu", prices = {["default"] = 2.1, ["Fly"] = 11.82, ["Ride"] = 12.49, ["Fly|Ride"] = 28.8, ["Neon"] = 3.67, ["Neon|Fly"] = 21.25, ["Neon|Ride"] = 15.68, ["Neon|Fly|Ride"] = 37.46, ["Mega"] = 31.48, ["Mega|Fly"] = 142.32, ["Mega|Ride"] = 41.91, ["Mega|Fly|Ride"] = 78.75}},
    ["rbxassetid://3261465893"] = {name = "Blue Dog", prices = {["default"] = 397.69, ["Ride"] = 463.17, ["Fly|Ride"] = 420, ["Neon|Fly|Ride"] = 1575, ["Mega|Fly|Ride"] = 6938.96}},
    ["rbxassetid://15504846154"] = {name = "Eggnog Hare", prices = {["default"] = 8.54, ["Ride"] = 87.93, ["Fly|Ride"] = 131.25, ["Neon"] = 51.06, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 294.82, ["Neon|Fly|Ride"] = 69.02, ["Mega"] = 212.41, ["Mega|Ride"] = 504, ["Mega|Fly|Ride"] = 707.3}},
    ["rbxassetid://4708551244"] = {name = "Dingo", prices = {["default"] = 2.1, ["Fly"] = 15.89, ["Ride"] = 15.7, ["Fly|Ride"] = 39.84, ["Neon"] = 4.66, ["Neon|Fly"] = 15.75, ["Neon|Ride"] = 15.65, ["Neon|Fly|Ride"] = 36.28, ["Mega"] = 26.25, ["Mega|Ride"] = 42.49, ["Mega|Fly|Ride"] = 103.69}},
    ["rbxassetid://140434791311540"] = {name = "French Bulldog", prices = {["default"] = 62.53, ["Ride"] = 116.8, ["Fly|Ride"] = 178.41, ["Neon"] = 196.65, ["Neon|Ride"] = 259.49, ["Neon|Fly|Ride"] = 249.38, ["Mega"] = 843.94, ["Mega|Ride"] = 656.25, ["Mega|Fly|Ride"] = 948.94}},
    ["rbxassetid://5067924710"] = {name = "Monkey", prices = {["default"] = 2.1, ["Fly"] = 21.25, ["Ride"] = 15.91, ["Fly|Ride"] = 44.61, ["Neon"] = 8.5, ["Neon|Fly"] = 69.57, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 85.58, ["Mega"] = 77.58, ["Mega|Fly"] = 142.25, ["Mega|Ride"] = 89.22, ["Mega|Fly|Ride"] = 199.89}},
    ["rbxassetid://73677246948616"] = {name = "Black Tiger", prices = {["default"] = 2.1, ["Fly"] = 42.49, ["Ride"] = 28.54, ["Fly|Ride"] = 131.25, ["Neon"] = 2.1, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 282.91, ["Mega"] = 11.6, ["Mega|Ride"] = 47.24, ["Mega|Fly|Ride"] = 199.5}},
    ["rbxassetid://17662893972"] = {name = "Pretty Pony", prices = {["default"] = 31.17, ["Fly"] = 144.24, ["Ride"] = 69.29, ["Neon"] = 157.5, ["Neon|Fly"] = 457.62, ["Neon|Ride"] = 201.92, ["Neon|Fly|Ride"] = 262.4, ["Mega"] = 1084.08, ["Mega|Ride"] = 622.33, ["Mega|Fly|Ride"] = 640.38}},
    ["rbxassetid://16722908853"] = {name = "Dotted Eggy", prices = {["default"] = 2.1, ["Ride"] = 42.45, ["Neon"] = 4.87, ["Neon|Ride"] = 55.25, ["Neon|Fly|Ride"] = 142.32, ["Mega"] = 56.58, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://3409443896"] = {name = "Wild Boar", prices = {["default"] = 26.25, ["Fly"] = 106.2, ["Ride"] = 52.49, ["Fly|Ride"] = 210, ["Neon"] = 144.38, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 283.57, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 892.07}},
    ["rbxassetid://12432807176"] = {name = "Possum", prices = {["default"] = 2.1, ["Ride"] = 52.5, ["Neon"] = 24.86, ["Neon|Ride"] = 46.56, ["Mega"] = 185.85, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 393.1}},
    ["rbxassetid://94550121082603"] = {name = "Lionfish", prices = {["default"] = 2.1, ["Fly"] = 71.15, ["Ride"] = 71.15, ["Neon"] = 19.69, ["Neon|Ride"] = 39.22, ["Neon|Fly|Ride"] = 406.88, ["Mega"] = 91.88, ["Mega|Ride"] = 184.79, ["Mega|Fly|Ride"] = 519.75}},
    ["rbxassetid://15096097714"] = {name = "Evil Rock", prices = {["default"] = 11.8, ["Fly"] = 57.36, ["Ride"] = 37.14, ["Fly|Ride"] = 393.75, ["Neon"] = 142.3, ["Mega"] = 1983.79, ["Mega|Ride"] = 2605.32}},
    ["rbxassetid://117664495619345"] = {name = "Fire Foal", prices = {["default"] = 2.1, ["Fly"] = 99.01, ["Ride"] = 19.21, ["Fly|Ride"] = 241.46, ["Neon"] = 6.57, ["Neon|Ride"] = 23.62, ["Neon|Fly|Ride"] = 99.7, ["Mega"] = 29.13, ["Mega|Ride"] = 73.5, ["Mega|Fly|Ride"] = 283.57}},
    ["rbxassetid://8938701683"] = {name = "Red Cardinal", prices = {["default"] = 2.1, ["Fly"] = 50.93, ["Ride"] = 14.2, ["Fly|Ride"] = 32.82, ["Neon"] = 6.57, ["Neon|Ride"] = 15.94, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 306.44, ["Mega|Fly|Ride"] = 283.57}},
    ["rbxassetid://12489700965"] = {name = "Tarsier", prices = {["default"] = 8.27, ["Ride"] = 141.74, ["Neon"] = 55.12, ["Neon|Ride"] = 109.12, ["Neon|Fly|Ride"] = 217.88, ["Mega"] = 309.75, ["Mega|Ride"] = 261.09, ["Mega|Fly|Ride"] = 452.41}},
    ["rbxassetid://11765322595"] = {name = "Gingerbread Reindeer", prices = {["default"] = 34.13, ["Ride"] = 78.75, ["Fly|Ride"] = 155.56, ["Neon"] = 91.76, ["Neon|Fly"] = 283.49, ["Neon|Ride"] = 164.07, ["Neon|Fly|Ride"] = 229.69, ["Mega"] = 492.14, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 534.45}},
    ["rbxassetid://16382424275"] = {name = "Nautilus", prices = {["default"] = 27.12, ["Fly"] = 39.38, ["Ride"] = 32.82, ["Fly|Ride"] = 49.88, ["Neon"] = 57.36, ["Neon|Ride"] = 99.79, ["Neon|Fly|Ride"] = 126, ["Mega"] = 386.58, ["Mega|Ride"] = 253.82, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://93997399823425"] = {name = "Chocolate Dutch Guinea Pig", prices = {["default"] = 63, ["Fly"] = 105, ["Ride"] = 102.58, ["Fly|Ride"] = 315, ["Neon"] = 294.83, ["Neon|Fly"] = 410.06, ["Neon|Ride"] = 294, ["Neon|Fly|Ride"] = 380.63, ["Mega"] = 1274.38, ["Mega|Ride"] = 1102.5, ["Mega|Fly|Ride"] = 1039.5}},
    ["rbxassetid://75866760046580"] = {name = "Skelebat", prices = {["default"] = 6.56, ["Ride"] = 17.07, ["Fly|Ride"] = 79.66, ["Neon"] = 15.94, ["Neon|Ride"] = 63.73, ["Neon|Fly|Ride"] = 318.61, ["Mega"] = 93.19, ["Mega|Ride"] = 137.76, ["Mega|Fly|Ride"] = 211.35}},
    ["rbxassetid://111661922676557"] = {name = "Momma Moose", prices = {["default"] = 5.08, ["Ride"] = 28.88, ["Fly|Ride"] = 118.13, ["Neon"] = 14.43, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 142.32, ["Mega"] = 131.23, ["Mega|Fly"] = 283.57, ["Mega|Ride"] = 157.5}},
    ["rbxassetid://17059860310"] = {name = "Elasmosaurus", prices = {["default"] = 7.87, ["Fly"] = 85.92, ["Ride"] = 32.82, ["Fly|Ride"] = 157.5, ["Neon"] = 56.07, ["Neon|Ride"] = 76.62, ["Neon|Fly|Ride"] = 637.2, ["Mega"] = 300.56, ["Mega|Ride"] = 396.67, ["Mega|Fly|Ride"] = 380.25}},
    ["rbxassetid://10306934599"] = {name = "Camel", prices = {["default"] = 2.1, ["Fly"] = 15.73, ["Ride"] = 13.13, ["Fly|Ride"] = 34.83, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 11.82, ["Neon|Fly|Ride"] = 43.32, ["Mega"] = 13.13, ["Mega|Fly"] = 27.63, ["Mega|Ride"] = 23.61, ["Mega|Fly|Ride"] = 94.49}},
    ["rbxassetid://13104107016"] = {name = "Puffer Fish", prices = {["default"] = 40.62, ["Fly"] = 142.3, ["Ride"] = 106.2, ["Fly|Ride"] = 267.74, ["Neon"] = 157.5, ["Neon|Fly"] = 2406.93, ["Neon|Ride"] = 283.57, ["Neon|Fly|Ride"] = 525, ["Mega"] = 882.12, ["Mega|Ride"] = 784.6, ["Mega|Fly|Ride"] = 909.63}},
    ["rbxassetid://17183022910"] = {name = "Mole", prices = {["default"] = 2.1, ["Fly"] = 21.25, ["Ride"] = 20.91, ["Fly|Ride"] = 89.25, ["Neon"] = 3.46, ["Mega"] = 62.42, ["Mega|Fly"] = 113.65, ["Mega|Ride"] = 66.45, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://5721844051"] = {name = "Stegosaurus", prices = {["default"] = 2.1, ["Fly"] = 28.23, ["Ride"] = 14.83, ["Fly|Ride"] = 132.3, ["Neon"] = 24.93, ["Neon|Ride"] = 116.08, ["Neon|Fly|Ride"] = 142.09, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 419.9}},
    ["rbxassetid://114921997566126"] = {name = "S'mores Raccoon", prices = {["default"] = 65.58, ["Fly"] = 113.64, ["Ride"] = 105, ["Neon"] = 232.32, ["Neon|Ride"] = 223.13, ["Neon|Fly|Ride"] = 424.8, ["Mega"] = 840, ["Mega|Ride"] = 754.69, ["Mega|Fly|Ride"] = 893.16}},
    ["rbxassetid://93038040448121"] = {name = "Nurse Shark", prices = {["default"] = 2.1, ["Ride"] = 27.34, ["Neon"] = 3.94, ["Neon|Ride"] = 1412.6, ["Neon|Fly|Ride"] = 136.5, ["Mega"] = 23.09, ["Mega|Ride"] = 155.55, ["Mega|Fly|Ride"] = 212.41}},
    ["rbxassetid://13936750528"] = {name = "River", prices = {["default"] = 5.04}},
    ["rbxassetid://103142927308458"] = {name = "Black-Footed Ferret", prices = {["default"] = 2.1, ["Ride"] = 42.42, ["Fly|Ride"] = 99.84, ["Neon"] = 5.99, ["Neon|Ride"] = 24.94, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 33.84, ["Mega|Ride"] = 112.25, ["Mega|Fly|Ride"] = 253.82}},
    ["rbxassetid://3199974219"] = {name = "Pet Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13803784751"] = {name = "Happy Clam", prices = {["default"] = 125.48, ["Ride"] = 191.15, ["Fly|Ride"] = 227.1, ["Neon"] = 504, ["Neon|Ride"] = 524.99, ["Neon|Fly|Ride"] = 577.5, ["Mega|Ride"] = 2128.88, ["Mega|Fly|Ride"] = 2281.84}},
    ["rbxassetid://13665210525"] = {name = "Warthog", prices = {["default"] = 2.1, ["Ride"] = 18.38, ["Neon"] = 14, ["Neon|Ride"] = 61.69, ["Mega"] = 114.58, ["Mega|Ride"] = 140.2, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://18515939072"] = {name = "Black Marlin", prices = {["default"] = 2.1, ["Neon"] = 6.39, ["Neon|Ride"] = 23.38, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 32.34, ["Mega|Ride"] = 77.38, ["Mega|Fly|Ride"] = 254.89}},
    ["rbxassetid://16075008092"] = {name = "Fanghorn Tortoise", prices = {["default"] = 3.81, ["Fly"] = 131.24, ["Ride"] = 35.44, ["Neon"] = 36.15, ["Neon|Ride"] = 57.36, ["Mega"] = 350.44, ["Mega|Ride"] = 252.76, ["Mega|Fly|Ride"] = 549.62}},
    ["rbxassetid://8566684181"] = {name = "Giant Black Scarab", prices = {["default"] = 7.46, ["Fly"] = 75.41, ["Ride"] = 21.21, ["Fly|Ride"] = 39.38, ["Neon"] = 77.79, ["Neon|Ride"] = 232.15, ["Neon|Fly|Ride"] = 252.76, ["Mega"] = 246.54, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 423.74}},
    ["rbxassetid://118691035196137"] = {name = "Shiver Wolf", prices = {["default"] = 12.44, ["Ride"] = 49.88, ["Fly|Ride"] = 104.89, ["Neon"] = 52.5, ["Neon|Ride"] = 131.22, ["Neon|Fly|Ride"] = 343.88, ["Mega"] = 424.8, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 524.99}},
    ["rbxassetid://3743735223"] = {name = "Brown Bear", prices = {["default"] = 111.56, ["Fly"] = 207.77, ["Ride"] = 150.78, ["Fly|Ride"] = 176.91, ["Neon"] = 433.85, ["Neon|Ride"] = 572.15, ["Neon|Fly|Ride"] = 459.38, ["Mega|Fly|Ride"] = 2429.81}},
    ["rbxassetid://3934251801"] = {name = "Sloth", prices = {["default"] = 4.97, ["Fly"] = 26.25, ["Ride"] = 16.41, ["Fly|Ride"] = 39.35, ["Neon"] = 35.4, ["Neon|Ride"] = 37.21, ["Neon|Fly|Ride"] = 55.05, ["Mega|Ride"] = 326.05, ["Mega|Fly|Ride"] = 250.98}},
    ["rbxassetid://12139338880"] = {name = "Frogspawn", prices = {["default"] = 2.1, ["Neon"] = 11.39, ["Neon|Ride"] = 41.91, ["Neon|Fly|Ride"] = 192.95, ["Mega"] = 132.04, ["Mega|Ride"] = 92.87, ["Mega|Fly|Ride"] = 227.28}},
    ["rbxassetid://8070926551"] = {name = "Snow Leopard", prices = {["default"] = 7.76, ["Fly"] = 232.18, ["Ride"] = 53.37, ["Fly|Ride"] = 65.63, ["Neon"] = 78.75, ["Mega"] = 468.35, ["Mega|Ride"] = 446.25, ["Mega|Fly|Ride"] = 813.75}},
    ["rbxassetid://76712147705770"] = {name = "Tuxedo Cat", prices = {["default"] = 32.8, ["Fly"] = 71.15, ["Ride"] = 62.64, ["Fly|Ride"] = 118.13, ["Neon"] = 137.82, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 292.69, ["Mega"] = 840, ["Mega|Ride"] = 742.88, ["Mega|Fly|Ride"] = 728.44}},
    ["rbxassetid://15685468962"] = {name = "Tasmanian Devil", prices = {["default"] = 12.86, ["Fly"] = 52.5, ["Ride"] = 73.84, ["Neon"] = 65.62, ["Neon|Ride"] = 157.19, ["Mega"] = 419.99, ["Mega|Ride"] = 361.59, ["Mega|Fly|Ride"] = 472.59}},
    ["rbxassetid://123288277753363"] = {name = "Tri-horned Treehopper", prices = {["default"] = 169.73, ["Ride"] = 241.05, ["Fly|Ride"] = 459.38, ["Neon"] = 1416.35, ["Neon|Ride"] = 1050, ["Neon|Fly|Ride"] = 1274.38, ["Mega|Fly|Ride"] = 5729.37}},
    ["rbxassetid://6060987821"] = {name = "Yeti", prices = {["default"] = 23.61, ["Fly"] = 84.97, ["Ride"] = 34.63, ["Fly|Ride"] = 70.03, ["Neon"] = 157.16, ["Neon|Ride"] = 169.32, ["Neon|Fly|Ride"] = 163.35, ["Mega"] = 750.83, ["Mega|Ride"] = 697.25, ["Mega|Fly|Ride"] = 714.95}},
    ["rbxassetid://9549841158"] = {name = "Zebra", prices = {["default"] = 2.1, ["Fly"] = 16.09, ["Ride"] = 12.47, ["Fly|Ride"] = 31.97, ["Neon"] = 2.1, ["Neon|Ride"] = 11.68, ["Neon|Fly|Ride"] = 43.32, ["Mega"] = 15.74, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 98.44}},
    ["rbxassetid://13883282884"] = {name = "Hermit Crab", prices = {["default"] = 2.1, ["Ride"] = 52.41, ["Neon"] = 15.85, ["Neon|Ride"] = 27.2, ["Neon|Fly|Ride"] = 212.41, ["Mega"] = 94.71, ["Mega|Ride"] = 326.05, ["Mega|Fly|Ride"] = 387.68}},
    ["rbxassetid://92626539723202"] = {name = "Sea Angel", prices = {["default"] = 2.1, ["Ride"] = 84.84, ["Neon"] = 13.75, ["Neon|Ride"] = 28.69, ["Neon|Fly|Ride"] = 708.36, ["Mega"] = 69.57, ["Mega|Fly"] = 552.25, ["Mega|Ride"] = 106.16, ["Mega|Fly|Ride"] = 342.57}},
    ["rbxassetid://15848329383"] = {name = "Jellyfish", prices = {["default"] = 387.72, ["Fly"] = 393.75, ["Ride"] = 341.25, ["Fly|Ride"] = 446.25, ["Neon"] = 1698.77, ["Neon|Ride"] = 1669.05, ["Neon|Fly|Ride"] = 1614.22, ["Mega|Ride"] = 6371.87, ["Mega|Fly|Ride"] = 4725}},
    ["rbxassetid://5721843846"] = {name = "Sabertooth", prices = {["default"] = 2.1, ["Fly"] = 41.37, ["Ride"] = 15.65, ["Fly|Ride"] = 37.16, ["Neon"] = 20.2, ["Neon|Ride"] = 31.22, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 170.63, ["Mega|Ride"] = 229.69, ["Mega|Fly|Ride"] = 354.72}},
    ["rbxassetid://9475753090"] = {name = "Albatross", prices = {["default"] = 4.28, ["Fly"] = 19.11, ["Ride"] = 19.13, ["Fly|Ride"] = 42, ["Neon"] = 11.68, ["Neon|Ride"] = 57.37, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 304.81, ["Mega|Fly"] = 320.25, ["Mega|Ride"] = 708.36, ["Mega|Fly|Ride"] = 307.98}},
    ["rbxassetid://96894173636082"] = {name = "Clementine Owl", prices = {["default"] = 3.42, ["Fly"] = 71.15, ["Ride"] = 18.27, ["Fly|Ride"] = 104.3, ["Neon"] = 13.53, ["Neon|Fly"] = 71.15, ["Neon|Ride"] = 32.92, ["Neon|Fly|Ride"] = 99.79, ["Mega"] = 72.19, ["Mega|Fly"] = 155.55, ["Mega|Ride"] = 138.08, ["Mega|Fly|Ride"] = 263.48}},
    ["rbxassetid://10318105683"] = {name = "Orange Butterfly", prices = {["default"] = 31.48, ["Fly"] = 210, ["Ride"] = 52.5, ["Fly|Ride"] = 104.9, ["Neon"] = 65.63, ["Neon|Ride"] = 109.39, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 619.81, ["Mega|Ride"] = 845.25, ["Mega|Fly|Ride"] = 597.34}},
    ["rbxassetid://15937689999"] = {name = "Rattlesnake", prices = {["default"] = 2.1, ["Fly"] = 12.77, ["Ride"] = 17.84, ["Fly|Ride"] = 60.54, ["Neon"] = 11.61, ["Neon|Ride"] = 114.19, ["Neon|Fly|Ride"] = 210, ["Mega"] = 123.2, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 157.19, ["Mega|Fly|Ride"] = 919.42}},
    ["rbxassetid://10971808447"] = {name = "Evil Basilisk", prices = {["default"] = 3.28, ["Fly"] = 22.99, ["Ride"] = 15.23, ["Fly|Ride"] = 71.06, ["Neon"] = 51.08, ["Neon|Ride"] = 60.38, ["Mega"] = 708.36, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 780.94}},
    ["rbxassetid://99104623628550"] = {name = "Snorgle", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 15.89, ["Fly|Ride"] = 61.69, ["Neon"] = 5.71, ["Neon|Ride"] = 41.68, ["Neon|Fly|Ride"] = 157.46, ["Mega"] = 30.6, ["Mega|Ride"] = 70.88, ["Mega|Fly|Ride"] = 225.16}},
    ["rbxassetid://136705425555561"] = {name = "Emperor Shrimp", prices = {["default"] = 8.51, ["Neon"] = 84.97, ["Neon|Fly|Ride"] = 283.57}},
    ["rbxassetid://14398819258"] = {name = "Longhorn Cow", prices = {["default"] = 14.95, ["Ride"] = 105.13, ["Fly|Ride"] = 142.3, ["Neon"] = 139.92, ["Neon|Ride"] = 142.26, ["Mega"] = 262.5, ["Mega|Ride"] = 569.9, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://4708551284"] = {name = "Koala", prices = {["default"] = 8.87, ["Fly"] = 21.19, ["Ride"] = 19.67, ["Fly|Ride"] = 52.74, ["Neon"] = 48.71, ["Neon|Fly"] = 566.98, ["Neon|Ride"] = 36.99, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 347.28, ["Mega|Ride"] = 311.05, ["Mega|Fly|Ride"] = 295.76}},
    ["rbxassetid://4115249264"] = {name = "Zombie Buffalo", prices = {["default"] = 161.44, ["Fly"] = 216.57, ["Ride"] = 157.5, ["Fly|Ride"] = 255.76, ["Neon"] = 779.31, ["Neon|Fly"] = 890.23, ["Neon|Ride"] = 774.16, ["Neon|Fly|Ride"] = 787.5, ["Mega|Fly|Ride"] = 3340.41}},
    ["rbxassetid://8939633862"] = {name = "Salamander", prices = {["default"] = 2.1, ["Fly"] = 32.94, ["Ride"] = 14.22, ["Fly|Ride"] = 62.47, ["Neon"] = 17.05, ["Neon|Ride"] = 40.63, ["Neon|Fly|Ride"] = 136.76, ["Mega"] = 220.5, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://7734902431"] = {name = "Halloween White Mummy Cat", prices = {["default"] = 2.1, ["Fly"] = 45.94, ["Ride"] = 17.07, ["Fly|Ride"] = 38.38, ["Neon"] = 10.56, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 262.4, ["Mega"] = 191.63, ["Mega|Fly"] = 339.85, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 410.82}},
    ["rbxassetid://115869632070663"] = {name = "Snowball Pug", prices = {["default"] = 35.43, ["Ride"] = 84.93, ["Fly|Ride"] = 530.94, ["Neon"] = 85.32, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 448.88, ["Mega"] = 301.88, ["Mega|Ride"] = 300.57, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://8077189379"] = {name = "Husky", prices = {["default"] = 39.38, ["Fly"] = 91.33, ["Ride"] = 73.43, ["Fly|Ride"] = 181.6, ["Neon"] = 211.32, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 424.66, ["Mega|Ride"] = 1132.69, ["Mega|Fly|Ride"] = 1142.7}},
    ["rbxassetid://98003529163435"] = {name = "Maine Coon", prices = {["default"] = 13.59, ["Fly"] = 77.44, ["Ride"] = 54.92, ["Fly|Ride"] = 163.48, ["Neon"] = 43.32, ["Neon|Ride"] = 93.19, ["Neon|Fly|Ride"] = 501.26, ["Mega"] = 156.19, ["Mega|Fly"] = 472.59, ["Mega|Ride"] = 234.93, ["Mega|Fly|Ride"] = 348.28}},
    ["rbxassetid://12488273089"] = {name = "Yellow-lipped Sea Krait", prices = {["default"] = 2.1, ["Fly"] = 26.21, ["Ride"] = 14.84, ["Fly|Ride"] = 59.07, ["Neon"] = 11.81, ["Mega"] = 126, ["Mega|Fly|Ride"] = 251.99}},
    ["rbxassetid://96760582519875"] = {name = "Cozy Mistletroll", prices = {["default"] = 9.87, ["Fly"] = 78.6, ["Ride"] = 28.87, ["Fly|Ride"] = 71.15, ["Neon"] = 57.75, ["Neon|Ride"] = 103.69, ["Neon|Fly|Ride"] = 351.52, ["Mega"] = 184.53, ["Mega|Fly"] = 525, ["Mega|Ride"] = 227.28, ["Mega|Fly|Ride"] = 380.61}},
    ["rbxassetid://85229142142232"] = {name = "Bunny Swirl", prices = {["default"] = 59.07, ["Fly"] = 131.25, ["Ride"] = 121.86, ["Fly|Ride"] = 265.43, ["Neon"] = 157.5, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 339.85, ["Mega"] = 433.13, ["Mega|Ride"] = 439.45, ["Mega|Fly|Ride"] = 557.82}},
    ["rbxassetid://121192022038625"] = {name = "Stygian Owl", prices = {["default"] = 2.1, ["Fly"] = 92.39, ["Neon"] = 5.76, ["Neon|Fly"] = 184.75, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 236.25, ["Mega"] = 31.87, ["Mega|Ride"] = 104.97, ["Mega|Fly|Ride"] = 246.73}},
    ["rbxassetid://83732262844708"] = {name = "Pain au Chat", prices = {["default"] = 4.25, ["Ride"] = 65.63, ["Neon"] = 78.56, ["Neon|Ride"] = 652.08, ["Mega"] = 229.68, ["Mega|Ride"] = 382.33, ["Mega|Fly|Ride"] = 341.25}},
    ["rbxassetid://12792506715"] = {name = "Goose", prices = {["default"] = 1359.19, ["Fly"] = 2123.71, ["Ride"] = 1557.74, ["Fly|Ride"] = 1317.75, ["Neon"] = 4224.04, ["Neon|Ride"] = 3870.83, ["Neon|Fly|Ride"] = 3780, ["Mega|Fly|Ride"] = 11149.69}},
    ["rbxassetid://12779257292"] = {name = "Pudding Cat", prices = {["default"] = 32.81, ["Ride"] = 155.51, ["Fly|Ride"] = 210, ["Neon"] = 121.43, ["Neon|Ride"] = 156.87, ["Neon|Fly|Ride"] = 392.95, ["Mega"] = 380.2, ["Mega|Ride"] = 421.54, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://83376259738301"] = {name = "Mrs. Whiskerpips", prices = {["default"] = 3.93, ["Fly"] = 45.42, ["Ride"] = 36.11, ["Fly|Ride"] = 68.5, ["Neon"] = 10.4, ["Neon|Ride"] = 35.43, ["Neon|Fly|Ride"] = 97.05, ["Mega"] = 83.89, ["Mega|Ride"] = 98.36, ["Mega|Fly|Ride"] = 185.07}},
    ["rbxassetid://110894046614323"] = {name = "Partridge", prices = {["default"] = 10.39, ["Ride"] = 109.13, ["Neon"] = 72.08, ["Neon|Fly"] = 127.42, ["Neon|Ride"] = 142.32, ["Mega|Ride"] = 368.52, ["Mega|Fly|Ride"] = 424.8}},
    ["rbxassetid://114034119324343"] = {name = "Muskrat", prices = {["default"] = 2.1, ["Ride"] = 27.63, ["Fly|Ride"] = 203.44, ["Neon"] = 2.1, ["Neon|Ride"] = 22.35, ["Mega"] = 11.82, ["Mega|Ride"] = 31.36, ["Mega|Fly|Ride"] = 87.28}},
    ["rbxassetid://15547904644"] = {name = "Harp Seal", prices = {["default"] = 78.73, ["Ride"] = 131.25, ["Fly|Ride"] = 239.99, ["Neon"] = 242.82, ["Neon|Ride"] = 321.57, ["Neon|Fly|Ride"] = 481.3, ["Mega"] = 1207.49, ["Mega|Ride"] = 878.33, ["Mega|Fly|Ride"] = 1022.44}},
    ["rbxassetid://14978702254"] = {name = "Scarecrow Cat", prices = {["default"] = 2.63, ["Fly"] = 98.44, ["Ride"] = 17.05, ["Fly|Ride"] = 812.56, ["Neon"] = 31.36, ["Neon|Ride"] = 84, ["Neon|Fly|Ride"] = 106.21, ["Mega"] = 199.67, ["Mega|Ride"] = 202.13, ["Mega|Fly|Ride"] = 406.88}},
    ["rbxassetid://95871612352029"] = {name = "Cold Cube", prices = {["default"] = 3.93, ["Ride"] = 25.48, ["Neon"] = 10.63, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 126, ["Mega"] = 126.36, ["Mega|Ride"] = 190.11, ["Mega|Fly|Ride"] = 421.98}},
    ["rbxassetid://114456035353449"] = {name = "Bauble Buddies", prices = {["default"] = 40, ["Fly"] = 152.06, ["Ride"] = 58.48, ["Neon"] = 157.5, ["Neon|Ride"] = 186.38, ["Neon|Fly|Ride"] = 354.66, ["Mega"] = 409.47, ["Mega|Ride"] = 437.22, ["Mega|Fly|Ride"] = 490.88}},
    ["rbxassetid://15383967605"] = {name = "Gingerbread Mouse", prices = {["default"] = 15.47, ["Fly"] = 170.63, ["Ride"] = 45.91, ["Neon"] = 78.75, ["Neon|Fly"] = 179.82, ["Neon|Ride"] = 84.94, ["Neon|Fly|Ride"] = 142.32, ["Mega"] = 381.94, ["Mega|Ride"] = 397.19, ["Mega|Fly|Ride"] = 461.34}},
    ["rbxassetid://11767069383"] = {name = "Woolly Rhino", prices = {["default"] = 39.34, ["Neon"] = 160.38, ["Neon|Ride"] = 933.19, ["Neon|Fly|Ride"] = 906.29, ["Mega"] = 928.18, ["Mega|Ride"] = 1392.81, ["Mega|Fly|Ride"] = 1133.14}},
    ["rbxassetid://95133623103638"] = {name = "Samoyed", prices = {["default"] = 3.13, ["Ride"] = 49.03, ["Neon"] = 15.93, ["Neon|Ride"] = 65.55, ["Neon|Fly|Ride"] = 170.62, ["Mega"] = 87.92, ["Mega|Ride"] = 123.54, ["Mega|Fly|Ride"] = 234.94}},
    ["rbxassetid://8071236757"] = {name = "St Bernard", prices = {["default"] = 5.1, ["Fly"] = 28.88, ["Ride"] = 17.07, ["Fly|Ride"] = 106.32, ["Neon"] = 64.31, ["Neon|Ride"] = 59.8, ["Neon|Fly|Ride"] = 280.88, ["Mega"] = 354.37, ["Mega|Ride"] = 339.85, ["Mega|Fly|Ride"] = 411}},
    ["rbxassetid://14276930615"] = {name = "Alley Cat", prices = {["default"] = 115.76, ["Fly"] = 198.19, ["Ride"] = 140.06, ["Fly|Ride"] = 231.87, ["Neon"] = 516.21, ["Neon|Ride"] = 538.37, ["Neon|Fly|Ride"] = 572.25, ["Mega|Ride"] = 2198.44, ["Mega|Fly|Ride"] = 2210.1}},
    ["rbxassetid://6498256417"] = {name = "Dolphin", prices = {["default"] = 2.1, ["Fly"] = 17.41, ["Ride"] = 13.13, ["Fly|Ride"] = 32.53, ["Neon"] = 13.12, ["Neon|Fly"] = 42.49, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 57.18, ["Mega"] = 82.62, ["Mega|Ride"] = 103.19, ["Mega|Fly|Ride"] = 190.16}},
    ["rbxassetid://7734900468"] = {name = "Halloween White Skeleton Dog", prices = {["default"] = 3.93, ["Fly"] = 31.33, ["Ride"] = 21, ["Fly|Ride"] = 49.88, ["Neon"] = 23.14, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 106.21, ["Mega"] = 283.57, ["Mega|Ride"] = 188.83, ["Mega|Fly|Ride"] = 238.96}},
    ["rbxassetid://9982202041"] = {name = "Poodle", prices = {["default"] = 2.1, ["Fly"] = 12.74, ["Ride"] = 11.71, ["Fly|Ride"] = 30.17, ["Neon"] = 2.1, ["Neon|Fly"] = 19.28, ["Neon|Ride"] = 15.65, ["Neon|Fly|Ride"] = 36.75, ["Mega"] = 11.68, ["Mega|Ride"] = 23.35, ["Mega|Fly|Ride"] = 81.1}},
    ["rbxassetid://73671766703168"] = {name = "Pilot Gull", prices = {["default"] = 2.1, ["Ride"] = 26.23, ["Neon"] = 2.63, ["Neon|Fly"] = 42.49, ["Neon|Ride"] = 42.49, ["Neon|Fly|Ride"] = 77.79, ["Mega"] = 15.94, ["Mega|Fly"] = 84.97, ["Mega|Ride"] = 61.69, ["Mega|Fly|Ride"] = 155.55}},
    ["rbxassetid://14146127209"] = {name = "Indian Leopard", prices = {["default"] = 2.1, ["Fly"] = 133.17, ["Ride"] = 19.69, ["Neon"] = 12.22, ["Neon|Ride"] = 21, ["Mega"] = 105, ["Mega|Ride"] = 141, ["Mega|Fly|Ride"] = 482.15}},
    ["rbxassetid://113558592714438"] = {name = "Seabed Creeper", prices = {["default"] = 32.74, ["Fly"] = 71.15, ["Ride"] = 124.72, ["Fly|Ride"] = 169.92, ["Neon"] = 155.56, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 630, ["Mega"] = 354.72, ["Mega|Ride"] = 534.18, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://4281674713"] = {name = "Bee", prices = {["default"] = 3.14, ["Fly"] = 13.13, ["Ride"] = 14.96, ["Fly|Ride"] = 42.03, ["Neon"] = 6.55, ["Neon|Fly"] = 22.31, ["Neon|Ride"] = 18.36, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 52.45, ["Mega|Fly"] = 208.69, ["Mega|Ride"] = 115.5, ["Mega|Fly|Ride"] = 124.69}},
    ["rbxassetid://5862774392"] = {name = "Bat", prices = {["default"] = 2.63, ["Fly"] = 18.34, ["Ride"] = 17.85, ["Fly|Ride"] = 61.61, ["Neon"] = 10.35, ["Neon|Fly"] = 39.37, ["Neon|Ride"] = 23.38, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 129.94, ["Mega|Fly"] = 190.11, ["Mega|Ride"] = 69.83, ["Mega|Fly|Ride"] = 128.36}},
    ["rbxassetid://18223359092"] = {name = "Birthday Butterfly 2024", prices = {["default"] = 5.25, ["Fly"] = 129.94, ["Ride"] = 28.69, ["Fly|Ride"] = 42.63, ["Neon"] = 12.74, ["Neon|Fly"] = 95.49, ["Neon|Ride"] = 31.28, ["Neon|Fly|Ride"] = 92.4, ["Mega"] = 60.38, ["Mega|Fly"] = 283.57, ["Mega|Ride"] = 82.69, ["Mega|Fly|Ride"] = 309.91}},
    ["rbxassetid://17822765706"] = {name = "Pink Betta Fish", prices = {["default"] = 7.96, ["Fly"] = 43.32, ["Ride"] = 21.25, ["Neon"] = 45.93, ["Neon|Ride"] = 106.61, ["Neon|Fly|Ride"] = 267.75, ["Mega"] = 216.66, ["Mega|Ride"] = 254.89, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://14146174264"] = {name = "Rock Pigeon", prices = {["default"] = 3.93, ["Fly"] = 160.65, ["Neon"] = 72.16, ["Neon|Ride"] = 262.5, ["Mega"] = 169.32, ["Mega|Ride"] = 283.1, ["Mega|Fly|Ride"] = 750.83}},
    ["rbxassetid://11758575946"] = {name = "Water Moon Bear", prices = {["default"] = 4.08, ["Fly"] = 62.67, ["Ride"] = 16.68, ["Fly|Ride"] = 55.54, ["Neon"] = 6.98, ["Neon|Fly"] = 196.65, ["Neon|Ride"] = 27.64, ["Neon|Fly|Ride"] = 66.94, ["Mega"] = 183.75, ["Mega|Ride"] = 131.24, ["Mega|Fly|Ride"] = 316.49}},
    ["rbxassetid://6498256132"] = {name = "Seahorse", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 13.12, ["Fly|Ride"] = 56.44, ["Neon"] = 7.74, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 40.72, ["Neon|Fly|Ride"] = 65.62, ["Mega"] = 411, ["Mega|Ride"] = 212.2, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://13664973582"] = {name = "Many Mackerel", prices = {["default"] = 187.69, ["Fly"] = 393.75, ["Ride"] = 196.88, ["Fly|Ride"] = 273.97, ["Neon"] = 814.75, ["Neon|Ride"] = 1113, ["Neon|Fly|Ride"] = 897.75, ["Mega|Fly|Ride"] = 3661.88}},
    ["rbxassetid://114806716799554"] = {name = "Ringmaster Gibbon", prices = {["default"] = 3.94, ["Ride"] = 26.25, ["Neon"] = 20.97, ["Neon|Fly|Ride"] = 139.3, ["Mega"] = 157.5, ["Mega|Ride"] = 311.26, ["Mega|Fly|Ride"] = 424.8}},
    ["rbxassetid://14360917588"] = {name = "Magma Moose", prices = {["default"] = 2.1, ["Ride"] = 20.89, ["Fly|Ride"] = 101.85, ["Neon"] = 10.44, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 139.65, ["Mega"] = 144.38, ["Mega|Fly"] = 369.57, ["Mega|Ride"] = 293.73, ["Mega|Fly|Ride"] = 363.57}},
    ["rbxassetid://18957942216"] = {name = "Starhopper", prices = {["default"] = 3.93, ["Ride"] = 53.42, ["Fly|Ride"] = 155.56, ["Neon"] = 40.35, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 449.18, ["Mega"] = 396.67, ["Mega|Fly"] = 210, ["Mega|Ride"] = 210.88, ["Mega|Fly|Ride"] = 981.1}},
    ["rbxassetid://3181727071"] = {name = "Puma", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 11.82, ["Fly|Ride"] = 35.66, ["Neon"] = 2.1, ["Neon|Fly"] = 27.33, ["Neon|Ride"] = 14.43, ["Neon|Fly|Ride"] = 30.19, ["Mega"] = 11.71, ["Mega|Fly"] = 84.97, ["Mega|Ride"] = 38.07, ["Mega|Fly|Ride"] = 59.7}},
    ["rbxassetid://4841039508"] = {name = "Rock", prices = {["default"] = 2.63, ["Fly"] = 51.08, ["Ride"] = 16.94, ["Fly|Ride"] = 76.16, ["Neon"] = 13.11, ["Neon|Ride"] = 23.23, ["Neon|Fly|Ride"] = 86.19, ["Mega"] = 105, ["Mega|Ride"] = 85.32, ["Mega|Fly|Ride"] = 179.87}},
    ["rbxassetid://94235745630523"] = {name = "Rainbow Trout", prices = {["default"] = 2.63, ["Ride"] = 52.5, ["Neon"] = 12.48, ["Neon|Ride"] = 77.79, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 62.39, ["Mega|Ride"] = 127.45, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://4440867249"] = {name = "Llama", prices = {["default"] = 53.6, ["Fly"] = 82.84, ["Ride"] = 69.62, ["Fly|Ride"] = 137.82, ["Neon"] = 337.68, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 304.76, ["Neon|Fly|Ride"] = 334.69, ["Mega|Ride"] = 1408.19, ["Mega|Fly|Ride"] = 1212.79}},
    ["rbxassetid://11571113805"] = {name = "Bloodhound", prices = {["default"] = 3.14, ["Fly"] = 65.63, ["Ride"] = 23.63, ["Fly|Ride"] = 65.63, ["Neon"] = 19.04, ["Neon|Ride"] = 55.13, ["Neon|Fly|Ride"] = 142.28, ["Mega"] = 123.2, ["Mega|Ride"] = 111.57, ["Mega|Fly|Ride"] = 283.57}},
    ["rbxassetid://78423968285099"] = {name = "Wren", prices = {["default"] = 2.1, ["Ride"] = 99.84, ["Fly|Ride"] = 142.3, ["Neon"] = 7.39, ["Neon|Ride"] = 177.07, ["Neon|Fly|Ride"] = 127.45, ["Mega"] = 81.1, ["Mega|Fly"] = 328.13, ["Mega|Ride"] = 126, ["Mega|Fly|Ride"] = 313.29}},
    ["rbxassetid://110871792705214"] = {name = "Burger Bear", prices = {["default"] = 49.88, ["Fly"] = 196.87, ["Ride"] = 83.93, ["Fly|Ride"] = 157.5, ["Neon"] = 105, ["Neon|Ride"] = 154.47, ["Neon|Fly|Ride"] = 142.32, ["Mega"] = 459.38, ["Mega|Ride"] = 498.26, ["Mega|Fly|Ride"] = 524.99}},
    ["rbxassetid://3181727637"] = {name = "Fennec Fox", prices = {["default"] = 2.1, ["Fly"] = 15.65, ["Ride"] = 12.49, ["Fly|Ride"] = 31.49, ["Neon"] = 2.1, ["Neon|Fly"] = 15.93, ["Neon|Ride"] = 13.12, ["Neon|Fly|Ride"] = 34.36, ["Mega"] = 16.93, ["Mega|Ride"] = 31.87, ["Mega|Fly|Ride"] = 78.53}},
    ["rbxassetid://115530716039589"] = {name = "Milk Choccybunny", prices = {["default"] = 2.1, ["Ride"] = 23.23, ["Neon"] = 3.94, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 168.34, ["Mega"] = 21.25, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 57.22, ["Mega|Fly|Ride"] = 190.89}},
    ["rbxassetid://83001092186817"] = {name = "White Choccybunny", prices = {["default"] = 2.1, ["Ride"] = 99.42, ["Neon"] = 7.16, ["Neon|Ride"] = 39.38, ["Mega"] = 39.38, ["Mega|Ride"] = 104.89, ["Mega|Fly|Ride"] = 325.88}},
    ["rbxassetid://103795616446776"] = {name = "Waffle Wyrm", prices = {["default"] = 3.92, ["Fly"] = 23.63, ["Ride"] = 33.06, ["Fly|Ride"] = 94.68, ["Neon"] = 8.5, ["Neon|Fly"] = 64.78, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 106.15, ["Mega"] = 78.53, ["Mega|Fly"] = 133.5, ["Mega|Ride"] = 123.38, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://9982358951"] = {name = "Orangutan", prices = {["default"] = 2.1, ["Fly"] = 15.94, ["Ride"] = 11.75, ["Fly|Ride"] = 31.35, ["Neon"] = 2.1, ["Neon|Fly"] = 15.93, ["Neon|Ride"] = 13.13, ["Neon|Fly|Ride"] = 34.13, ["Mega"] = 23.63, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 35.97, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://129021417712364"] = {name = "Kage Crow", prices = {["default"] = 7.86, ["Ride"] = 42.49, ["Fly|Ride"] = 65.63, ["Neon"] = 40.69, ["Neon|Fly"] = 185.71, ["Neon|Ride"] = 183.74, ["Mega"] = 309.91, ["Mega|Ride"] = 464.28}},
    ["rbxassetid://4849941238"] = {name = "Hedgehog", prices = {["default"] = 1968.75, ["Ride"] = 2034.38, ["Fly|Ride"] = 2060.92, ["Neon|Fly|Ride"] = 8779.36, ["Mega|Fly|Ride"] = 26904.07}},
    ["rbxassetid://4800190144"] = {name = "Ginger Cat", prices = {["default"] = 2.1, ["Fly"] = 10.5, ["Ride"] = 14.44, ["Fly|Ride"] = 39.38, ["Neon"] = 6.23, ["Neon|Fly"] = 37.05, ["Neon|Ride"] = 17.75, ["Neon|Fly|Ride"] = 62.45, ["Mega"] = 52.34, ["Mega|Ride"] = 70.41, ["Mega|Fly|Ride"] = 152.15}},
    ["rbxassetid://18119333909"] = {name = "Rodeo Bull", prices = {["default"] = 2.1, ["Ride"] = 34.83, ["Neon"] = 9.55, ["Neon|Ride"] = 70.88, ["Neon|Fly|Ride"] = 71.16, ["Mega"] = 118.13, ["Mega|Ride"] = 328.13, ["Mega|Fly|Ride"] = 169.93}},
    ["rbxassetid://11837080223"] = {name = "Highland Cow", prices = {["default"] = 8.72, ["Ride"] = 28.64, ["Fly|Ride"] = 98.41, ["Neon"] = 67.94, ["Neon|Ride"] = 74.02, ["Neon|Fly|Ride"] = 142.32, ["Mega"] = 1062, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://14398816006"] = {name = "Rooster", prices = {["default"] = 46.44, ["Ride"] = 175.88, ["Neon"] = 103.58, ["Neon|Fly|Ride"] = 232.15, ["Mega"] = 1274.38, ["Mega|Ride"] = 557.82, ["Mega|Fly|Ride"] = 887.25}},
    ["rbxassetid://3409444089"] = {name = "Hyena", prices = {["default"] = 121.06, ["Fly"] = 283.53, ["Ride"] = 156.45, ["Fly|Ride"] = 220.27, ["Neon"] = 848.33, ["Neon|Ride"] = 577.5, ["Neon|Fly|Ride"] = 1140.15, ["Mega"] = 6371.87, ["Mega|Ride"] = 3256.03, ["Mega|Fly|Ride"] = 4106.67}},
    ["rbxassetid://127067345833475"] = {name = "Hummingbird", prices = {["default"] = 4.34, ["Fly"] = 127.43, ["Ride"] = 21.21, ["Fly|Ride"] = 109.38, ["Neon"] = 13.12, ["Neon|Fly"] = 84.96, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 749.77, ["Mega|Ride"] = 141.75, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://130497948875084"] = {name = "Marabou Stork", prices = {["default"] = 2.1, ["Ride"] = 21.21, ["Neon"] = 3.4, ["Neon|Fly"] = 92.38, ["Neon|Ride"] = 34.13, ["Mega"] = 99.8, ["Mega|Ride"] = 249.14, ["Mega|Fly|Ride"] = 347.82}},
    ["rbxassetid://127017727552531"] = {name = "Angus Calf", prices = {["default"] = 2.1, ["Fly"] = 101.99, ["Ride"] = 32.8, ["Neon"] = 7.87, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 36.68, ["Mega"] = 77.42, ["Mega|Ride"] = 113.72, ["Mega|Fly|Ride"] = 284.82}},
    ["rbxassetid://12779130089"] = {name = "Sprout Snail", prices = {["default"] = 12.37, ["Ride"] = 65.63, ["Neon"] = 28.87, ["Neon|Ride"] = 1557.94, ["Neon|Fly|Ride"] = 297.36, ["Mega"] = 367.5, ["Mega|Ride"] = 464.28, ["Mega|Fly|Ride"] = 488.53}},
    ["rbxassetid://117824155556510"] = {name = "Princess Mare", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 2.1, ["Neon|Ride"] = 42.49, ["Mega"] = 17, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 254.89}},
    ["rbxassetid://122766274014139"] = {name = "Gaelic Fae", prices = {["default"] = 76.29, ["Fly"] = 232.18, ["Ride"] = 78.75, ["Fly|Ride"] = 188.9, ["Neon"] = 359.98, ["Neon|Fly"] = 354.63, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 1416.69, ["Mega|Ride"] = 1102.5, ["Mega|Fly|Ride"] = 1548.33}},
    ["rbxassetid://17255807019"] = {name = "Weevil", prices = {["default"] = 2.1, ["Ride"] = 32.29, ["Neon"] = 13.13, ["Neon|Fly|Ride"] = 283.57, ["Mega"] = 65.63, ["Mega|Ride"] = 122.07}},
    ["rbxassetid://3743720235"] = {name = "Capybara", prices = {["default"] = 31.97, ["Fly"] = 155.56, ["Ride"] = 49.62, ["Fly|Ride"] = 137.82, ["Neon"] = 206, ["Neon|Ride"] = 418.69, ["Mega"] = 1575, ["Mega|Ride"] = 1749.14, ["Mega|Fly|Ride"] = 971.25}},
    ["rbxassetid://106815320234576"] = {name = "Ehecatl", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 39.43, ["Fly|Ride"] = 70.97, ["Neon"] = 3.84, ["Neon|Fly"] = 81.26, ["Neon|Ride"] = 39.38, ["Mega"] = 39.35, ["Mega|Ride"] = 136.98, ["Mega|Fly|Ride"] = 232.15}},
    ["rbxassetid://110449571836616"] = {name = "Irish Setter", prices = {["default"] = 2.1, ["Ride"] = 2828.54, ["Neon"] = 11.47, ["Neon|Ride"] = 71.16, ["Neon|Fly|Ride"] = 423.74, ["Mega"] = 81.81, ["Mega|Ride"] = 136.19, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://93751644677101"] = {name = "Winter Doe", prices = {["default"] = 7.23, ["Ride"] = 142.3, ["Fly|Ride"] = 143.07, ["Neon"] = 31.36, ["Neon|Ride"] = 113.75, ["Neon|Fly|Ride"] = 410.28, ["Mega"] = 142.32, ["Mega|Ride"] = 294.82, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://90667836208550"] = {name = "Munchkin Cat", prices = {["default"] = 320.52, ["Ride"] = 394.51, ["Fly|Ride"] = 459.38, ["Neon"] = 885.07, ["Neon|Ride"] = 918.74, ["Neon|Fly|Ride"] = 1166.4, ["Mega"] = 3966.5, ["Mega|Ride"] = 3016.01, ["Mega|Fly|Ride"] = 2714.42}},
    ["rbxassetid://3743734696"] = {name = "Rhino", prices = {["default"] = 24.14, ["Fly"] = 42.63, ["Ride"] = 36.74, ["Fly|Ride"] = 95.12, ["Neon"] = 202.13, ["Neon|Ride"] = 127.93, ["Neon|Fly|Ride"] = 211.32, ["Mega|Ride"] = 773.14, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://7734928397"] = {name = "Halloween Blue Scorpion", prices = {["default"] = 2.1, ["Fly"] = 39.2, ["Ride"] = 16.78, ["Fly|Ride"] = 39.38, ["Neon"] = 4.54, ["Neon|Fly"] = 138.04, ["Neon|Ride"] = 18.14, ["Neon|Fly|Ride"] = 75.7, ["Mega"] = 39.38, ["Mega|Ride"] = 60.56, ["Mega|Fly|Ride"] = 266.59}},
    ["rbxassetid://116859365721104"] = {name = "Shadow Dragon Ducky", prices = {["default"] = 5.25, ["Fly"] = 94.7, ["Ride"] = 19.13, ["Fly|Ride"] = 73.5, ["Neon"] = 42.49, ["Neon|Fly"] = 70.88, ["Neon|Ride"] = 52.75, ["Neon|Fly|Ride"] = 156.82, ["Mega"] = 196.88, ["Mega|Fly"] = 853.84, ["Mega|Ride"] = 218.78, ["Mega|Fly|Ride"] = 311.33}},
    ["rbxassetid://6060991084"] = {name = "Musk Ox", prices = {["default"] = 6.96, ["Ride"] = 23.81, ["Fly|Ride"] = 48.57, ["Neon"] = 13.13, ["Neon|Ride"] = 70.04, ["Neon|Fly|Ride"] = 156.19, ["Mega"] = 313.29, ["Mega|Ride"] = 239.01, ["Mega|Fly|Ride"] = 313.29}},
    ["rbxassetid://119284351481681"] = {name = "Violet Friend", prices = {["default"] = 3.93, ["Fly"] = 26.25, ["Fly|Ride"] = 283.53, ["Neon"] = 7.87, ["Neon|Ride"] = 28.69, ["Mega"] = 43.32, ["Mega|Ride"] = 109.12, ["Mega|Fly|Ride"] = 581.98}},
    ["rbxassetid://10971808356"] = {name = "Basilisk", prices = {["default"] = 2.1, ["Fly"] = 86.63, ["Ride"] = 15.74, ["Fly|Ride"] = 78.73, ["Neon"] = 13.09, ["Neon|Ride"] = 77.6, ["Neon|Fly|Ride"] = 191.17, ["Mega"] = 223.13, ["Mega|Ride"] = 345.77, ["Mega|Fly|Ride"] = 387.68}},
    ["rbxassetid://3744706727"] = {name = "Platypus", prices = {["default"] = 82.67, ["Ride"] = 105, ["Fly|Ride"] = 142.3, ["Neon"] = 362.14, ["Neon|Ride"] = 459.38, ["Neon|Fly|Ride"] = 530.2, ["Mega|Ride"] = 2321.34, ["Mega|Fly|Ride"] = 2099.99}},
    ["rbxassetid://12480556316"] = {name = "Black Macaque", prices = {["default"] = 36.74, ["Ride"] = 52.27, ["Neon"] = 198.58, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 212.41, ["Neon|Fly|Ride"] = 288.75, ["Mega|Ride"] = 743.39, ["Mega|Fly|Ride"] = 682.95}},
    ["rbxassetid://4849941000"] = {name = "Dalmatian", prices = {["default"] = 1706.24, ["Fly"] = 3397.93, ["Ride"] = 2136.51, ["Fly|Ride"] = 1626.59, ["Neon"] = 12742.17, ["Neon|Fly|Ride"] = 6371.87, ["Mega|Fly|Ride"] = 21944.66}},
    ["rbxassetid://139319822015938"] = {name = "Sea Skeleton Panda", prices = {["default"] = 2.1, ["Fly"] = 65625, ["Ride"] = 22.23, ["Fly|Ride"] = 157.5, ["Neon"] = 3.94, ["Neon|Ride"] = 33.18, ["Neon|Fly|Ride"] = 218.78, ["Mega"] = 65.62, ["Mega|Fly"] = 786.19, ["Mega|Ride"] = 92.87, ["Mega|Fly|Ride"] = 411}},
    ["rbxassetid://104838807480936"] = {name = "Winter Fawn", prices = {["default"] = 5.25, ["Ride"] = 54.36, ["Fly|Ride"] = 159.29, ["Neon"] = 33.64, ["Neon|Ride"] = 111.57, ["Neon|Fly|Ride"] = 296.63, ["Mega"] = 123.67, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 370.13}},
    ["rbxassetid://100705885132301"] = {name = "Cabbit", prices = {["default"] = 945, ["Fly"] = 1414.88, ["Ride"] = 983.06, ["Fly|Ride"] = 1030.32, ["Neon"] = 3290.15, ["Neon|Ride"] = 3291.07, ["Neon|Fly|Ride"] = 2625, ["Mega"] = 15476.32, ["Mega|Ride"] = 16081.49, ["Mega|Fly|Ride"] = 11609.52}},
    ["rbxassetid://12480406935"] = {name = "Binturong", prices = {["default"] = 36.71, ["Ride"] = 59.07, ["Neon"] = 174.56, ["Neon|Fly|Ride"] = 708.36, ["Mega"] = 763.88, ["Mega|Ride"] = 669.38, ["Mega|Fly|Ride"] = 742.33}},
    ["rbxassetid://73245262062822"] = {name = "Prism Snake", prices = {["default"] = 2.1, ["Ride"] = 23.38, ["Neon"] = 7.83, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 249.27, ["Mega|Ride"] = 269.07, ["Mega|Fly|Ride"] = 274.98}},
    ["rbxassetid://113717425344888"] = {name = "Magpie", prices = {["default"] = 2.1, ["Fly"] = 19.67, ["Neon"] = 3.92, ["Neon|Ride"] = 21.25, ["Mega"] = 22.08, ["Mega|Ride"] = 57.37, ["Mega|Fly|Ride"] = 125.42}},
    ["rbxassetid://10318105900"] = {name = "Purple Butterfly", prices = {["default"] = 83.19, ["Ride"] = 156.19, ["Fly|Ride"] = 656.25, ["Neon"] = 460.85, ["Neon|Ride"] = 424.8, ["Neon|Fly|Ride"] = 787.5, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 2448.93}},
    ["rbxassetid://95049698731940"] = {name = "Throwback Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15503941919"] = {name = "Arctic Hare", prices = {["default"] = 4.35, ["Neon"] = 18.38, ["Neon|Ride"] = 52.41, ["Mega"] = 150.94, ["Mega|Ride"] = 200.82, ["Mega|Fly|Ride"] = 464.28}},
    ["rbxassetid://10274421272"] = {name = "Royal Corgi", prices = {["default"] = 72.19, ["Ride"] = 197.52, ["Fly|Ride"] = 317.16, ["Mega"] = 3017.44, ["Mega|Fly|Ride"] = 2152.64}},
    ["rbxassetid://13978968837"] = {name = "Bird of Paradise", prices = {["default"] = 11.58, ["Fly"] = 105, ["Ride"] = 52.5, ["Fly|Ride"] = 113.64, ["Neon"] = 28.62, ["Neon|Ride"] = 262.18, ["Mega"] = 210, ["Mega|Ride"] = 326.05, ["Mega|Fly|Ride"] = 402.77}},
    ["rbxassetid://3261465850"] = {name = "Pink Cat", prices = {["default"] = 223.12, ["Ride"] = 258.57, ["Fly|Ride"] = 275.63, ["Neon|Ride"] = 1188.86, ["Neon|Fly|Ride"] = 783.56, ["Mega|Fly|Ride"] = 3062.07}},
    ["rbxassetid://8969010905"] = {name = "Red Fox", prices = {["default"] = 15.91, ["Fly"] = 15.94, ["Ride"] = 21.25, ["Fly|Ride"] = 59.07, ["Neon"] = 27.88, ["Neon|Ride"] = 31.32, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 212.1, ["Mega|Ride"] = 249.35, ["Mega|Fly|Ride"] = 348.39}},
    ["rbxassetid://3181728128"] = {name = "Red Panda", prices = {["default"] = 2.1, ["Fly"] = 28.69, ["Ride"] = 10.5, ["Fly|Ride"] = 39.46, ["Neon"] = 3.56, ["Neon|Fly"] = 28.64, ["Neon|Ride"] = 19.59, ["Neon|Fly|Ride"] = 35.96, ["Mega"] = 31.05, ["Mega|Ride"] = 70.65, ["Mega|Fly|Ride"] = 103.69}},
    ["rbxassetid://13077769577"] = {name = "Pelican", prices = {["default"] = 1195.56, ["Ride"] = 1050, ["Fly|Ride"] = 1274.23, ["Neon|Fly|Ride"] = 7574.44, ["Mega"] = 27611.36, ["Mega|Fly|Ride"] = 28319.69}},
    ["rbxassetid://115281603518501"] = {name = "DJ Snooze", prices = {["default"] = 4.6, ["Fly"] = 980.19, ["Ride"] = 54.53, ["Neon"] = 25.05, ["Neon|Ride"] = 52.5, ["Mega"] = 150.94, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 419.35}},
    ["rbxassetid://111847888001946"] = {name = "Choco Penguin", prices = {["default"] = 6.57, ["Fly"] = 35.44, ["Ride"] = 27.57, ["Fly|Ride"] = 283.53, ["Neon"] = 21.19, ["Neon|Fly"] = 127.42, ["Neon|Ride"] = 44.3, ["Neon|Fly|Ride"] = 117.73, ["Mega"] = 152.2, ["Mega|Fly"] = 220.91, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 219.24}},
    ["rbxassetid://4621220487"] = {name = "Panda", prices = {["default"] = 27.38, ["Fly"] = 38.19, ["Ride"] = 32.81, ["Fly|Ride"] = 76.6, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 779.5, ["Mega|Ride"] = 779.5, ["Mega|Fly|Ride"] = 577.5}},
    ["rbxassetid://12917347184"] = {name = "Flower Power Duckling", prices = {["default"] = 13.62, ["Fly"] = 44.62, ["Ride"] = 32.8, ["Fly|Ride"] = 68.02, ["Neon"] = 62.67, ["Neon|Ride"] = 42.33, ["Neon|Fly|Ride"] = 106.21, ["Mega"] = 259.88, ["Mega|Ride"] = 331.34, ["Mega|Fly|Ride"] = 452.82}},
    ["rbxassetid://93775555430694"] = {name = "Pumpkin Friend", prices = {["default"] = 18.36, ["Ride"] = 71.13, ["Fly|Ride"] = 509.25, ["Neon"] = 62.92, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 366.71, ["Mega|Ride"] = 360.03, ["Mega|Fly|Ride"] = 460.91}},
    ["rbxassetid://83317902236850"] = {name = "Kakapo", prices = {["default"] = 2.1, ["Ride"] = 98.43, ["Fly|Ride"] = 155.44, ["Neon"] = 2.1, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 82.84, ["Mega"] = 15.94, ["Mega|Fly"] = 127.45, ["Mega|Ride"] = 110.25}},
    ["rbxassetid://5862774043"] = {name = "Ghost Bunny", prices = {["default"] = 23.63, ["Fly"] = 52.5, ["Ride"] = 41.37, ["Fly|Ride"] = 82.32, ["Neon"] = 159.59, ["Neon|Fly"] = 309.9, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 195.83, ["Mega"] = 3398.34, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://10639131895"] = {name = "Spider Crab", prices = {["default"] = 2.1, ["Fly"] = 753.38, ["Ride"] = 14.36, ["Fly|Ride"] = 112.88, ["Neon"] = 39.34, ["Neon|Ride"] = 63.73, ["Neon|Fly|Ride"] = 127.45, ["Mega"] = 656.25}},
    ["rbxassetid://10193736072"] = {name = "Red Crowned Crane", prices = {["default"] = 2.1, ["Fly"] = 14.01, ["Ride"] = 17.43, ["Fly|Ride"] = 68.25, ["Neon"] = 49.93, ["Neon|Fly"] = 63.72, ["Neon|Ride"] = 64.32, ["Mega"] = 849.59, ["Mega|Ride"] = 203.93, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://13804047294"] = {name = "Arctic Tern", prices = {["default"] = 2.1, ["Ride"] = 61.69, ["Neon"] = 36.25, ["Neon|Ride"] = 78.75, ["Mega"] = 105, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://14883937353"] = {name = "Ghost Dog", prices = {["default"] = 17.57, ["Fly"] = 262.49, ["Ride"] = 43.32, ["Fly|Ride"] = 509.71, ["Neon"] = 79.65, ["Neon|Ride"] = 98.44, ["Neon|Fly|Ride"] = 177.7, ["Mega"] = 1416.69, ["Mega|Ride"] = 632.96, ["Mega|Fly|Ride"] = 529.19}},
    ["rbxassetid://103241919688695"] = {name = "2025 Birthday Butterfly", prices = {["default"] = 3.92, ["Fly"] = 65.63, ["Neon"] = 8.9, ["Neon|Ride"] = 78.75, ["Mega"] = 58.95, ["Mega|Fly|Ride"] = 309.91}},
    ["rbxassetid://86594144838863"] = {name = "Tree Frog", prices = {["default"] = 2.1, ["Ride"] = 27.15, ["Neon"] = 2.1, ["Neon|Ride"] = 15.49, ["Neon|Fly|Ride"] = 206.04, ["Mega"] = 11.81, ["Mega|Fly|Ride"] = 186.74}},
    ["rbxassetid://99048375832409"] = {name = "Shih Tzu", prices = {["default"] = 2.1, ["Ride"] = 21.21, ["Neon"] = 2.1, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 49.88, ["Mega"] = 14.97, ["Mega|Ride"] = 42.49, ["Mega|Fly|Ride"] = 110.25}},
    ["rbxassetid://6998403122"] = {name = "Kirin", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 11.63, ["Fly|Ride"] = 58.97, ["Neon"] = 4.2, ["Neon|Fly"] = 142.29, ["Neon|Ride"] = 35.99, ["Neon|Fly|Ride"] = 105, ["Mega"] = 26.87, ["Mega|Fly"] = 155.55, ["Mega|Ride"] = 38.26, ["Mega|Fly|Ride"] = 168}},
    ["rbxassetid://15930472964"] = {name = "Gila Monster", prices = {["default"] = 2.1, ["Ride"] = 24.94, ["Fly|Ride"] = 5210.69, ["Neon"] = 17.05, ["Mega"] = 140.2, ["Mega|Ride"] = 142.32}},
    ["rbxassetid://5721843144"] = {name = "Dilophosaurus", prices = {["default"] = 2.1, ["Fly"] = 15.91, ["Ride"] = 13.32, ["Fly|Ride"] = 39.46, ["Neon"] = 19.05, ["Neon|Ride"] = 30.18, ["Neon|Fly|Ride"] = 26.25, ["Mega"] = 157.5, ["Mega|Ride"] = 184.79, ["Mega|Fly|Ride"] = 198.61}},
    ["rbxassetid://109520235810036"] = {name = "Mini Schnauzer", prices = {["default"] = 66.94, ["Fly|Ride"] = 394.02, ["Neon"] = 183.74, ["Neon|Fly"] = 212.36, ["Neon|Ride"] = 318.61, ["Neon|Fly|Ride"] = 313.69, ["Mega"] = 616.88, ["Mega|Ride"] = 679.88, ["Mega|Fly|Ride"] = 849.59}},
    ["rbxassetid://3181728229"] = {name = "Snow Cat", prices = {["default"] = 2.1, ["Fly"] = 25.61, ["Ride"] = 10.5, ["Fly|Ride"] = 32.82, ["Neon"] = 2.63, ["Neon|Fly"] = 21.25, ["Neon|Ride"] = 14.23, ["Neon|Fly|Ride"] = 49.87, ["Mega"] = 17.04, ["Mega|Ride"] = 42.55, ["Mega|Fly|Ride"] = 72.1}},
    ["rbxassetid://4506925747"] = {name = "Wolf", prices = {["default"] = 6.57, ["Fly"] = 34.33, ["Ride"] = 26.25, ["Fly|Ride"] = 77.84, ["Neon"] = 27.57, ["Neon|Fly"] = 55.13, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 106.21, ["Mega"] = 261.19, ["Mega|Ride"] = 283.57, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://5862774473"] = {name = "Albino Bat", prices = {["default"] = 8.72, ["Fly"] = 32.81, ["Ride"] = 23.35, ["Fly|Ride"] = 58.83, ["Neon"] = 35.41, ["Neon|Fly"] = 52.5, ["Neon|Ride"] = 56.43, ["Neon|Fly|Ride"] = 142.32, ["Mega"] = 853.13, ["Mega|Ride"] = 447.57, ["Mega|Fly|Ride"] = 420.56}},
    ["rbxassetid://14978701751"] = {name = "Scarecrow", prices = {["default"] = 2.1, ["Fly"] = 140.38, ["Ride"] = 39.38, ["Neon"] = 11.82, ["Neon|Ride"] = 66.89, ["Mega"] = 142.32, ["Mega|Ride"] = 194.25}},
    ["rbxassetid://10235589000"] = {name = "Corgi", prices = {["default"] = 2.1, ["Ride"] = 13.13, ["Fly|Ride"] = 35.32, ["Neon"] = 3.82, ["Neon|Fly"] = 60.9, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 63.73, ["Mega"] = 28.88, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 51.7, ["Mega|Fly|Ride"] = 104.9}},
    ["rbxassetid://103710623311342"] = {name = "Ghost Chick", prices = {["default"] = 2.63, ["Ride"] = 27.57, ["Fly|Ride"] = 93.35, ["Neon"] = 10.28, ["Neon|Ride"] = 46.74, ["Neon|Fly|Ride"] = 212.41, ["Mega"] = 92.4, ["Mega|Fly"] = 735, ["Mega|Ride"] = 125.32, ["Mega|Fly|Ride"] = 263.39}},
    ["rbxassetid://4440866423"] = {name = "Cow", prices = {["default"] = 997.5, ["Ride"] = 992.25, ["Fly|Ride"] = 1128.74, ["Neon|Ride"] = 2229.94, ["Neon|Fly|Ride"] = 2273.25, ["Mega|Fly|Ride"] = 6908.16}},
    ["rbxassetid://15093139154"] = {name = "Slime", prices = {["default"] = 52.43, ["Ride"] = 90.57, ["Fly|Ride"] = 190.32, ["Neon"] = 249.43, ["Neon|Ride"] = 334.53, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 1268.02, ["Mega|Ride"] = 1209.59, ["Mega|Fly|Ride"] = 1141.88}},
    ["rbxassetid://82170828935980"] = {name = "Dracula Fish", prices = {["default"] = 2.1, ["Fly"] = 63.57, ["Ride"] = 71.06, ["Neon"] = 3.15, ["Neon|Ride"] = 43.32, ["Neon|Fly|Ride"] = 315, ["Mega"] = 39.38, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 849.59}},
    ["rbxassetid://11109302289"] = {name = "Zombie Wolf", prices = {["default"] = 29.71, ["Ride"] = 36.75, ["Fly|Ride"] = 262.5, ["Neon"] = 157.5, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 294.21, ["Mega"] = 640.5, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 874.13}},
    ["rbxassetid://15369729071"] = {name = "Nutcracker Squirrel", prices = {["default"] = 5.59, ["Ride"] = 57.36, ["Neon"] = 63, ["Neon|Ride"] = 37.95, ["Neon|Fly|Ride"] = 232.15, ["Mega"] = 238.88, ["Mega|Ride"] = 305.87, ["Mega|Fly|Ride"] = 849.59}},
    ["rbxassetid://9800792849"] = {name = "Goat", prices = {["default"] = 267.18, ["Fly"] = 928.67, ["Ride"] = 294, ["Fly|Ride"] = 343.01, ["Neon"] = 1133.01, ["Neon|Ride"] = 931.88, ["Neon|Fly|Ride"] = 984.38, ["Mega|Fly|Ride"] = 4034.46}},
    ["rbxassetid://12509687499"] = {name = "Banded Palm Civet", prices = {["default"] = 2.1, ["Fly"] = 102.38, ["Ride"] = 22.32, ["Fly|Ride"] = 26.25, ["Neon"] = 6.56, ["Neon|Fly|Ride"] = 142.32, ["Mega"] = 113.65, ["Mega|Fly"] = 283.57, ["Mega|Ride"] = 155.55}},
    ["rbxassetid://10381386150"] = {name = "Rhino Beetle", prices = {["default"] = 2.1, ["Neon"] = 18.35, ["Neon|Ride"] = 142.32, ["Mega|Ride"] = 333.38}},
    ["rbxassetid://130734656883878"] = {name = "Merry Mistletroll", prices = {["default"] = 19.67, ["Fly"] = 139.31, ["Ride"] = 103.68, ["Fly|Ride"] = 156.63, ["Neon"] = 128.89, ["Neon|Ride"] = 199.5, ["Mega"] = 696.41, ["Mega|Ride"] = 580.79, ["Mega|Fly|Ride"] = 720.03}},
    ["rbxassetid://15923337068"] = {name = "Oryx", prices = {["default"] = 2.1, ["Ride"] = 17.84, ["Fly|Ride"] = 140.18, ["Neon"] = 20.19, ["Neon|Ride"] = 92.87, ["Mega"] = 227.28, ["Mega|Ride"] = 464.28, ["Mega|Fly|Ride"] = 422.68}},
    ["rbxassetid://6245080365"] = {name = "Ox", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 12.65, ["Fly|Ride"] = 24.94, ["Neon"] = 2.63, ["Neon|Fly"] = 31.2, ["Neon|Ride"] = 15.73, ["Neon|Fly|Ride"] = 40.38, ["Mega"] = 25.5, ["Mega|Fly"] = 55.13, ["Mega|Ride"] = 42.49, ["Mega|Fly|Ride"] = 95.19}},
    ["rbxassetid://13810870050"] = {name = "African Wild Dog", prices = {["default"] = 5381.24, ["Ride"] = 5446.88, ["Fly|Ride"] = 5250, ["Neon"] = 25484.33, ["Neon|Fly|Ride"] = 16406.25, ["Mega|Fly|Ride"] = 79291.28}},
    ["rbxassetid://12596400214"] = {name = "Goldfish", prices = {["default"] = 9.17, ["Ride"] = 52.5, ["Neon"] = 70.55, ["Neon|Ride"] = 85.32, ["Mega"] = 228.33, ["Mega|Ride"] = 313.29, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://4736656915"] = {name = "Australian Kelpie", prices = {["default"] = 2.1, ["Fly"] = 23.63, ["Ride"] = 16.42, ["Fly|Ride"] = 42.42, ["Neon"] = 9.18, ["Neon|Fly"] = 46.44, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 78.56, ["Mega"] = 138.08, ["Mega|Ride"] = 138.08, ["Mega|Fly|Ride"] = 170.1}},
    ["rbxassetid://3743711305"] = {name = "Crocodile", prices = {["default"] = 388.5, ["Fly"] = 840, ["Ride"] = 387.19, ["Fly|Ride"] = 484.45, ["Neon"] = 3281.25, ["Neon|Ride"] = 1392.59, ["Neon|Fly|Ride"] = 1263.99, ["Mega|Fly|Ride"] = 5401.22}},
    ["rbxassetid://74373220330198"] = {name = "Officer Gibbon", prices = {["default"] = 2.1, ["Ride"] = 52.5, ["Neon"] = 20.89, ["Neon|Ride"] = 291.38, ["Neon|Fly|Ride"] = 283.57, ["Mega"] = 105, ["Mega|Fly|Ride"] = 582.75}},
    ["rbxassetid://18508184138"] = {name = "Peregrine Falcon", prices = {["default"] = 4.17, ["Fly"] = 92.88, ["Ride"] = 77.38, ["Neon"] = 23.29, ["Neon|Ride"] = 140.2, ["Neon|Fly|Ride"] = 14160.39, ["Mega"] = 288.75, ["Mega|Ride"] = 360.94, ["Mega|Fly|Ride"] = 1160.69}},
    ["rbxassetid://92389214029179"] = {name = "Kaijunior", prices = {["default"] = 2.1, ["Neon"] = 9.19, ["Neon|Ride"] = 28.87, ["Neon|Fly|Ride"] = 75.42, ["Mega"] = 62.69, ["Mega|Fly"] = 127.45, ["Mega|Ride"] = 78.66, ["Mega|Fly|Ride"] = 309.64}},
    ["rbxassetid://3409443986"] = {name = "Flamingo", prices = {["default"] = 584.07, ["Fly"] = 1702.92, ["Ride"] = 590.62, ["Fly|Ride"] = 622.19, ["Neon|Fly|Ride"] = 2205, ["Mega|Fly|Ride"] = 8751.75}},
    ["rbxassetid://126933432685319"] = {name = "Cattuccino", prices = {["default"] = 3.29, ["Ride"] = 58, ["Neon"] = 18.38, ["Neon|Ride"] = 90.57, ["Neon|Fly|Ride"] = 249.38, ["Mega"] = 116.44, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 282.91}},
    ["rbxassetid://11631390464"] = {name = "Ermine", prices = {["default"] = 14.96, ["Fly"] = 236.25, ["Ride"] = 44.14, ["Fly|Ride"] = 131.25, ["Neon"] = 35.69, ["Neon|Ride"] = 55.7, ["Neon|Fly|Ride"] = 124.69, ["Mega"] = 221.82, ["Mega|Fly"] = 354.72, ["Mega|Ride"] = 206.06, ["Mega|Fly|Ride"] = 321.56}},
    ["rbxassetid://4708551221"] = {name = "Emu", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 14.43, ["Fly|Ride"] = 42, ["Neon"] = 15.91, ["Neon|Ride"] = 27.54, ["Neon|Fly|Ride"] = 57.59, ["Mega"] = 129.39, ["Mega|Fly"] = 227.28, ["Mega|Ride"] = 198.61, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://16088266364"] = {name = "Burning Bunny", prices = {["default"] = 23.37, ["Fly"] = 99.84, ["Ride"] = 42.49, ["Fly|Ride"] = 118.92, ["Neon"] = 129.93, ["Neon|Fly|Ride"] = 525, ["Mega"] = 391.13, ["Mega|Ride"] = 304.81, ["Mega|Fly|Ride"] = 526.32}},
    ["rbxassetid://80832101513100"] = {name = "2026 Birthday Butterfly", prices = {["default"] = 2.1, ["Neon"] = 3.56, ["Neon|Fly|Ride"] = 317.55, ["Mega"] = 19.69, ["Mega|Ride"] = 63, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://14639007389"] = {name = "Caterpillar", prices = {["default"] = 353.41, ["Ride"] = 417.38, ["Fly|Ride"] = 525, ["Neon"] = 2966.25, ["Neon|Ride"] = 1656.69, ["Neon|Fly|Ride"] = 1838.9, ["Mega|Ride"] = 9053.21, ["Mega|Fly|Ride"] = 7030.29}},
    ["rbxassetid://82920146813845"] = {name = "Little Lamb", prices = {["default"] = 2.1, ["Ride"] = 39.37, ["Neon"] = 17.07, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 61.57, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 304.81}},
    ["rbxassetid://96424154406922"] = {name = "Crimson Cape", prices = {["default"] = 2.1, ["Ride"] = 24.44, ["Neon"] = 3.94, ["Neon|Fly"] = 113.63, ["Neon|Ride"] = 51.19, ["Mega"] = 32.82, ["Mega|Ride"] = 155.43, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://109008428989602"] = {name = "Pangolin", prices = {["default"] = 2.1, ["Ride"] = 31.75, ["Neon"] = 2.63, ["Neon|Ride"] = 62.63, ["Mega"] = 32.4, ["Mega|Fly"] = 57.37, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 225.81}},
    ["rbxassetid://16722909218"] = {name = "Floral Eggy", prices = {["default"] = 2.1, ["Ride"] = 26.24, ["Fly|Ride"] = 106.2, ["Neon"] = 7.65, ["Mega"] = 127.45, ["Mega|Ride"] = 125.32}},
    ["rbxassetid://76735046136809"] = {name = "Frostbite Cub", prices = {["default"] = 23.59, ["Fly"] = 99.84, ["Ride"] = 62.99, ["Fly|Ride"] = 156.19, ["Neon"] = 134.88, ["Neon|Ride"] = 142.32, ["Neon|Fly|Ride"] = 365.54, ["Mega"] = 601.13, ["Mega|Ride"] = 458.07, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://15684947715"] = {name = "Quokka", prices = {["default"] = 23.37, ["Ride"] = 66.93, ["Fly|Ride"] = 276.94, ["Neon"] = 91.66, ["Neon|Fly"] = 71.15, ["Neon|Ride"] = 90.56, ["Neon|Fly|Ride"] = 212.02, ["Mega"] = 288.75, ["Mega|Ride"] = 313.29, ["Mega|Fly|Ride"] = 488.18}},
    ["rbxassetid://5721843001"] = {name = "Deinonychus", prices = {["default"] = 2.1, ["Fly"] = 34.64, ["Ride"] = 14.44, ["Fly|Ride"] = 30.19, ["Neon"] = 19.51, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 31.86, ["Neon|Fly|Ride"] = 32.82, ["Mega"] = 142.32, ["Mega|Ride"] = 95.82, ["Mega|Fly|Ride"] = 207.38}},
    ["rbxassetid://16999461770"] = {name = "Inmate Capuchin Monkey", prices = {["default"] = 6.56, ["Ride"] = 64.32, ["Neon"] = 212.39, ["Neon|Fly|Ride"] = 367.5, ["Mega"] = 283.57, ["Mega|Fly|Ride"] = 435.26}},
    ["rbxassetid://119664699815373"] = {name = "Frozen Penguin", prices = {["default"] = 2.1, ["Fly"] = 196.88, ["Ride"] = 19.67, ["Fly|Ride"] = 362.25, ["Neon"] = 7.86, ["Neon|Ride"] = 83.87, ["Neon|Fly|Ride"] = 142.32, ["Mega"] = 59.48, ["Mega|Fly"] = 127.45, ["Mega|Ride"] = 89.1, ["Mega|Fly|Ride"] = 141.75}},
    ["rbxassetid://5067924307"] = {name = "Business Monkey", prices = {["default"] = 15.74, ["Fly"] = 65.61, ["Ride"] = 17.36, ["Fly|Ride"] = 52.45, ["Neon"] = 169.92, ["Neon|Ride"] = 77.79, ["Neon|Fly|Ride"] = 182.68, ["Mega"] = 954.73, ["Mega|Ride"] = 928.55, ["Mega|Fly|Ride"] = 528.71}},
    ["rbxassetid://126192643157832"] = {name = "Manta Ray", prices = {["default"] = 41.13, ["Fly"] = 874.13, ["Ride"] = 53.82, ["Neon"] = 117.37, ["Mega"] = 424.8, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://4440866911"] = {name = "Silly Duck", prices = {["default"] = 30.17, ["Fly"] = 118.13, ["Ride"] = 59.07, ["Fly|Ride"] = 105, ["Neon"] = 297.88, ["Neon|Fly"] = 354.54, ["Neon|Ride"] = 269.01, ["Neon|Fly|Ride"] = 396.38, ["Mega|Ride"] = 1298.09}},
    ["rbxassetid://110544962124445"] = {name = "Cake Friend", prices = {["default"] = 52.49, ["Fly"] = 142.3, ["Ride"] = 93.19, ["Fly|Ride"] = 127.43, ["Neon"] = 162.6, ["Neon|Ride"] = 237.57, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 567.11, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 575.93}},
    ["rbxassetid://16127157068"] = {name = "Rice Cake Rabbit", prices = {["default"] = 20, ["Ride"] = 46.45, ["Neon"] = 92.85, ["Neon|Ride"] = 252, ["Neon|Fly|Ride"] = 485.63, ["Mega"] = 1050, ["Mega|Ride"] = 459.37, ["Mega|Fly|Ride"] = 478.96}},
    ["rbxassetid://7734900613"] = {name = "Halloween Evil Dachshund", prices = {["default"] = 6.54, ["Fly"] = 57.68, ["Ride"] = 23.18, ["Fly|Ride"] = 91.33, ["Neon"] = 40.09, ["Neon|Fly"] = 420, ["Neon|Ride"] = 49.88, ["Neon|Fly|Ride"] = 105, ["Mega"] = 473.65, ["Mega|Ride"] = 236.25, ["Mega|Fly|Ride"] = 387.19}},
    ["rbxassetid://9664282145"] = {name = "Robot", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 12.49, ["Fly|Ride"] = 42.49, ["Neon"] = 3.87, ["Neon|Ride"] = 13.13, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 30.77, ["Mega|Fly"] = 142.32, ["Mega|Ride"] = 83.01, ["Mega|Fly|Ride"] = 142.32}},
    ["rbxassetid://3261465791"] = {name = "Pink Egg", prices = {["default"] = 1515.94}},
    ["rbxassetid://126725051633301"] = {name = "Headless Horse", prices = {["default"] = 18.36, ["Ride"] = 54.53, ["Fly|Ride"] = 71.15, ["Neon"] = 98.44, ["Neon|Ride"] = 140.44, ["Neon|Fly|Ride"] = 136.5, ["Mega"] = 488.53, ["Mega|Ride"] = 341.25, ["Mega|Fly|Ride"] = 623.39}},
    ["rbxassetid://88554799028713"] = {name = "Sneak Weasel", prices = {["default"] = 2.1, ["Ride"] = 55.65, ["Neon"] = 2.1, ["Neon|Ride"] = 59.46, ["Neon|Fly|Ride"] = 292.57, ["Mega"] = 23.63, ["Mega|Ride"] = 82.84, ["Mega|Fly|Ride"] = 181.61}},
    ["rbxassetid://14639008203"] = {name = "English Sheepdog", prices = {["default"] = 22.32, ["Ride"] = 30.19, ["Fly|Ride"] = 118.02, ["Neon"] = 84, ["Neon|Fly"] = 170.63, ["Neon|Ride"] = 140.74, ["Neon|Fly|Ride"] = 452.41, ["Mega"] = 567.11, ["Mega|Ride"] = 494.82, ["Mega|Fly|Ride"] = 686.75}},
    ["rbxassetid://133131190079833"] = {name = "Oakee", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Mega"] = 21, ["Mega|Ride"] = 142.32}},
    ["rbxassetid://79856043024325"] = {name = "Chestnut Glyptodon", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Mega"] = 23.61, ["Mega|Ride"] = 83.93, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://12720028898"] = {name = "Hare", prices = {["default"] = 102.88, ["Ride"] = 118.13, ["Fly|Ride"] = 180.53, ["Neon"] = 521.38, ["Neon|Ride"] = 566.62, ["Neon|Fly|Ride"] = 678.61, ["Mega|Ride"] = 2117.59, ["Mega|Fly|Ride"] = 1968.74}},
    ["rbxassetid://16897788024"] = {name = "Capuchin Monkey", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 15.44, ["Fly|Ride"] = 155.56, ["Neon"] = 7.87, ["Neon|Fly"] = 21.25, ["Neon|Ride"] = 15.94, ["Neon|Fly|Ride"] = 84.97, ["Mega"] = 82.42, ["Mega|Ride"] = 87.94, ["Mega|Fly|Ride"] = 212.41}},
    ["rbxassetid://121639546210522"] = {name = "Amber Butterfly", prices = {["default"] = 2.1, ["Fly"] = 24.93, ["Ride"] = 42.49, ["Fly|Ride"] = 86.63, ["Neon"] = 3.93, ["Neon|Fly"] = 31.36, ["Neon|Ride"] = 28.35, ["Neon|Fly|Ride"] = 106.21, ["Mega"] = 26.5, ["Mega|Ride"] = 124.2, ["Mega|Fly|Ride"] = 165.67}},
    ["rbxassetid://79005166120532"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 31.33, ["Neon"] = 2.1, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 32.32, ["Mega"] = 18.38, ["Mega|Ride"] = 74.64}},
    ["rbxassetid://138741319376538"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 196.88, ["Ride"] = 77.79, ["Neon"] = 6.98, ["Neon|Ride"] = 26.52, ["Mega"] = 36.12, ["Mega|Ride"] = 71.16, ["Mega|Fly|Ride"] = 380.63}},
    ["rbxassetid://133558151150234"] = {name = "Black Widow", prices = {["default"] = 24.94, ["Ride"] = 51.19, ["Fly|Ride"] = 459.38, ["Neon"] = 184.54, ["Neon|Ride"] = 406.88, ["Neon|Fly|Ride"] = 636.14, ["Mega"] = 1392.81, ["Mega|Ride"] = 988.71, ["Mega|Fly|Ride"] = 1417.5}},
    ["rbxassetid://122945704087152"] = {name = "Chilling Spider", prices = {["default"] = 3.56, ["Ride"] = 23.38, ["Neon"] = 18.34, ["Neon|Ride"] = 109.12, ["Neon|Fly|Ride"] = 212.41, ["Mega"] = 196.88, ["Mega|Ride"] = 261.19, ["Mega|Fly|Ride"] = 313.29}},
    ["rbxassetid://1373237029"] = {name = "Big Head Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://2657668946"] = {name = "Cure All Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://1373237971"] = {name = "Grow Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4315743582"] = {name = "Honey Badger", prices = {["default"] = 334.69, ["Ride"] = 360.94, ["Fly|Ride"] = 547.93, ["Neon"] = 1301.36, ["Neon|Ride"] = 1268.02, ["Neon|Fly|Ride"] = 1360.12, ["Mega|Ride"] = 4034.46, ["Mega|Fly|Ride"] = 3726.19}},
    ["rbxassetid://1373208271"] = {name = "Hyperspeed Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4047157976"] = {name = "Fly Potion", prices = {["default"] = 69.21}},
    ["rbxassetid://3342628435"] = {name = "Ride Potion", prices = {["default"] = 38.07}},
    ["rbxassetid://1509389697"] = {name = "Adopt Me Boy Scooter", prices = {["default"] = 13.13}},
    ["rbxassetid://1509384540"] = {name = "Adopt Me Girl Scooter", prices = {["default"] = 14.44}},
    ["rbxassetid://1256627798"] = {name = "Adopt Me Snowboard 1", prices = {["default"] = 526.32}},
    ["rbxassetid://1256627585"] = {name = "Adopt Me Snowboard 2", prices = {["default"] = 131.25}},
    ["rbxassetid://2782643682"] = {name = "Axel", prices = {["default"] = 24.93}},
    ["rbxassetid://3009779146"] = {name = "Banana Car", prices = {["default"] = 10.61}},
    ["rbxassetid://1306904296"] = {name = "Bathtub", prices = {["default"] = 196.88}},
    ["rbxassetid://1307341557"] = {name = "Bethink Skateboard", prices = {["default"] = 20.88}},
    ["rbxassetid://908269395"] = {name = "Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://1509319125"] = {name = "Black Scooter", prices = {["default"] = 17.42}},
    ["rbxassetid://1306898658"] = {name = "Black Skateboard", prices = {["default"] = 6.57}},
    ["rbxassetid://1256625297"] = {name = "Black Snowboard", prices = {["default"] = 7.85}},
    ["rbxassetid://1266478264"] = {name = "Blue Neon Snowboard", prices = {["default"] = 210}},
    ["rbxassetid://4800244517"] = {name = "Blue Rider", prices = {["default"] = 2.1}},
    ["rbxassetid://1509318734"] = {name = "Blue Scooter", prices = {["default"] = 3.82}},
    ["rbxassetid://1306898360"] = {name = "Blue Skateboard", prices = {["default"] = 6.48}},
    ["rbxassetid://1256625905"] = {name = "Blue Snowboard", prices = {["default"] = 8.06}},
    ["rbxassetid://7165481985"] = {name = "Bubble Car", prices = {["default"] = 5.13}},
    ["rbxassetid://12115176522"] = {name = "Toxic Barrel", prices = {["default"] = 12.99}},
    ["rbxassetid://2657667116"] = {name = "Bunny Carriage", prices = {["default"] = 590.61}},
    ["rbxassetid://6475610034"] = {name = "Butterfly Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264167"] = {name = "Camper Van", prices = {["default"] = 2.1}},
    ["rbxassetid://2758237053"] = {name = "Car", prices = {["default"] = 2.1}},
    ["rbxassetid://14465252948"] = {name = "Super Jetpack", prices = {["default"] = 732.68}},
    ["rbxassetid://4754697599"] = {name = "Choo Choo Train", prices = {["default"] = 17.97}},
    ["rbxassetid://2408035766"] = {name = "Cloud", prices = {["default"] = 1353.19}},
    ["rbxassetid://5057099424"] = {name = "Clown Car", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099515"] = {name = "Clown Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2860616529"] = {name = "Convertible", prices = {["default"] = 104.94}},
    ["rbxassetid://4470750671"] = {name = "Cookie Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8203695278"] = {name = "Snowmobile", prices = {["default"] = 6.15}},
    ["rbxassetid://8243269978"] = {name = "Zamboni", prices = {["default"] = 2.1}},
    ["rbxassetid://1509385561"] = {name = "Cupcake Scooter", prices = {["default"] = 11.44}},
    ["rbxassetid://4822522305"] = {name = "Daisy Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8517689681"] = {name = "Landsailer", prices = {["default"] = 2.1}},
    ["rbxassetid://8566306089"] = {name = "Trireme", prices = {["default"] = 2.1}},
    ["rbxassetid://6504033614"] = {name = "Dino Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://1512774745"] = {name = "Doge Scooter", prices = {["default"] = 24.83}},
    ["rbxassetid://1307341942"] = {name = "Doge Skateboard", prices = {["default"] = 36.03}},
    ["rbxassetid://3486906742"] = {name = "Dogmobile", prices = {["default"] = 48.56}},
    ["rbxassetid://2880427418"] = {name = "Donut Cycle", prices = {["default"] = 15.74}},
    ["rbxassetid://3486907843"] = {name = "Donut Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2782643731"] = {name = "Douglas", prices = {["default"] = 14.43}},
    ["rbxassetid://1509391407"] = {name = "Duck Scooter", prices = {["default"] = 12.44}},
    ["rbxassetid://9291032374"] = {name = "Egg Delivery Machine", prices = {["default"] = 9.31}},
    ["rbxassetid://1509377123"] = {name = "Emoji Scooter", prices = {["default"] = 16.51}},
    ["rbxassetid://9973767611"] = {name = "Harvest Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://9973768669"] = {name = "Tractor", prices = {["default"] = 5.25}},
    ["rbxassetid://1307341332"] = {name = "Fidget Skateboard", prices = {["default"] = 61.69}},
    ["rbxassetid://1306904101"] = {name = "Fissy Skateboard", prices = {["default"] = 14.41}},
    ["rbxassetid://7475653998"] = {name = "Fossil Paw Helicopter", prices = {["default"] = 2.1}},
    ["rbxassetid://9406027381"] = {name = "Starter Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://6475609765"] = {name = "Futuristic Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291832"] = {name = "Ghost Vehicle", prices = {["default"] = 984.38}},
    ["rbxassetid://10905638416"] = {name = "Ancient Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760422"] = {name = "Bat Face Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://10919870588"] = {name = "Dapper Friend Carrier", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760559"] = {name = "Dirt Bike Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10967588257"] = {name = "Hot Tub Muscle Car", prices = {["default"] = 36.72}},
    ["rbxassetid://10905207734"] = {name = "Soapy Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9037078630"] = {name = "Horse And Carriage", prices = {["default"] = 422.51}},
    ["rbxassetid://10913434990"] = {name = "Unstable Triangle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://8979306571"] = {name = "Wizard Caravan", prices = {["default"] = 5.25}},
    ["rbxassetid://1512770654"] = {name = "Glass Scooter", prices = {["default"] = 9.45}},
    ["rbxassetid://1306903971"] = {name = "Glass Skateboard", prices = {["default"] = 6.56}},
    ["rbxassetid://1256627375"] = {name = "Glass Snowboard", prices = {["default"] = 129.81}},
    ["rbxassetid://1064481531"] = {name = "GoKart", prices = {["default"] = 133.35}},
    ["rbxassetid://1509326491"] = {name = "Gold Scooter", prices = {["default"] = 9.18}},
    ["rbxassetid://1306902802"] = {name = "Gold Skateboard", prices = {["default"] = 7.83}},
    ["rbxassetid://1265129435"] = {name = "Gold Snowboard", prices = {["default"] = 707.21}},
    ["rbxassetid://12519249137"] = {name = "Bumper Car", prices = {["default"] = 2.1}},
    ["rbxassetid://12519249424"] = {name = "Circus Ball Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265134428"] = {name = "Green Neon Snowboard", prices = {["default"] = 183.75}},
    ["rbxassetid://7839195952"] = {name = "Halloween Black Ponycycle", prices = {["default"] = 36.11}},
    ["rbxassetid://11119263404"] = {name = "Headless Horseman's Biplane", prices = {["default"] = 4.5}},
    ["rbxassetid://10920073281"] = {name = "Throwing Knife Target", prices = {["default"] = 2.1}},
    ["rbxassetid://10920073157"] = {name = "Shadow Rider", prices = {["default"] = 124.69}},
    ["rbxassetid://11125166616"] = {name = "Unicorn Zombie Ponycycle", prices = {["default"] = 9.98}},
    ["rbxassetid://2848331544"] = {name = "Heart Hoverboard", prices = {["default"] = 6.97}},
    ["rbxassetid://2657670919"] = {name = "Horse Cycle", prices = {["default"] = 118.13}},
    ["rbxassetid://3163531592"] = {name = "Traveling House", prices = {["default"] = 105}},
    ["rbxassetid://4382798606"] = {name = "Hoverboard", prices = {["default"] = 78.66}},
    ["rbxassetid://6475613264"] = {name = "Hovercar", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807001"] = {name = "Human Bubble", prices = {["default"] = 2.1}},
    ["rbxassetid://4588192578"] = {name = "Ice Cream Truck", prices = {["default"] = 18.35}},
    ["rbxassetid://4470749585"] = {name = "Ice Queen Sleigh", prices = {["default"] = 2.1}},
    ["rbxassetid://1509333762"] = {name = "Ice Scooter", prices = {["default"] = 8.5}},
    ["rbxassetid://1265129203"] = {name = "Ice Snowboard", prices = {["default"] = 656.25}},
    ["rbxassetid://6504033516"] = {name = "Imagination Box", prices = {["default"] = 3.93}},
    ["rbxassetid://10619155042"] = {name = "Street Racer", prices = {["default"] = 26.24}},
    ["rbxassetid://2749267159"] = {name = "Limo", prices = {["default"] = 2.1}},
    ["rbxassetid://8665606953"] = {name = "Dragon Train", prices = {["default"] = 118.13}},
    ["rbxassetid://11758583286"] = {name = "Crescent Moon Car", prices = {["default"] = 142.15}},
    ["rbxassetid://6276452323"] = {name = "Lunar Muscle Car", prices = {["default"] = 3.93}},
    ["rbxassetid://7165482478"] = {name = "Magical Girl Car", prices = {["default"] = 17.07}},
    ["rbxassetid://7368045552"] = {name = "Magical Princess Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1306902978"] = {name = "Melon Skateboard", prices = {["default"] = 9.17}},
    ["rbxassetid://3009779540"] = {name = "Monocycle", prices = {["default"] = 27.56}},
    ["rbxassetid://1512742703"] = {name = "Mono-Moped", prices = {["default"] = 52.34}},
    ["rbxassetid://2758236960"] = {name = "Moped", prices = {["default"] = 19.08}},
    ["rbxassetid://2758237011"] = {name = "Motorcycle", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264226"] = {name = "Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://1509342852"] = {name = "Neon Black Scooter", prices = {["default"] = 22053.66}},
    ["rbxassetid://1306911569"] = {name = "Neon Black Skateboard", prices = {["default"] = 56.44}},
    ["rbxassetid://1509338320"] = {name = "Neon Blue Scooter", prices = {["default"] = 53.82}},
    ["rbxassetid://1306907175"] = {name = "Neon Blue Skateboard", prices = {["default"] = 37.94}},
    ["rbxassetid://1509342200"] = {name = "Neon Green Scooter", prices = {["default"] = 23.63}},
    ["rbxassetid://1306907671"] = {name = "Neon Green Skateboard", prices = {["default"] = 106.2}},
    ["rbxassetid://1509338451"] = {name = "Neon Orange Scooter", prices = {["default"] = 15.75}},
    ["rbxassetid://1306907450"] = {name = "Neon Orange Skateboard", prices = {["default"] = 32.82}},
    ["rbxassetid://1509339156"] = {name = "Neon Pink Scooter", prices = {["default"] = 64.32}},
    ["rbxassetid://1306911771"] = {name = "Neon Pink Skateboard", prices = {["default"] = 78.64}},
    ["rbxassetid://1509341495"] = {name = "Neon Red Scooter", prices = {["default"] = 28.07}},
    ["rbxassetid://1306907886"] = {name = "Neon Red Skateboard", prices = {["default"] = 64.84}},
    ["rbxassetid://1256625563"] = {name = "Orange Neon Snowboard", prices = {["default"] = 61.69}},
    ["rbxassetid://1509340494"] = {name = "Neon White Scooter", prices = {["default"] = 318.57}},
    ["rbxassetid://1309919907"] = {name = "Neon White Skateboard", prices = {["default"] = 34.13}},
    ["rbxassetid://2860616613"] = {name = "Offroader", prices = {["default"] = 2.1}},
    ["rbxassetid://1265130049"] = {name = "Pink Neon Snowboard", prices = {["default"] = 205.73}},
    ["rbxassetid://1509329807"] = {name = "Pink Scooter", prices = {["default"] = 5.25}},
    ["rbxassetid://1306898507"] = {name = "Pink Skateboard", prices = {["default"] = 6.64}},
    ["rbxassetid://4361545125"] = {name = "Pizza Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://7368040075"] = {name = "Plant Powered Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9837424665"] = {name = "Rainbow Trail Magic Carpet", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601262"] = {name = "Prince Carriage", prices = {["default"] = 6.56}},
    ["rbxassetid://2854601314"] = {name = "Princess Carriage", prices = {["default"] = 57.28}},
    ["rbxassetid://4115248893"] = {name = "Pumpkin Carriage", prices = {["default"] = 87.94}},
    ["rbxassetid://7475654312"] = {name = "Racing Monoplane", prices = {["default"] = 2.1}},
    ["rbxassetid://10967874847"] = {name = "Galleon", prices = {["default"] = 2.1}},
    ["rbxassetid://10967808228"] = {name = "Old Sail Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992442"] = {name = "RGB Monster Truck", prices = {["default"] = 3.93}},
    ["rbxassetid://8481992324"] = {name = "RGB UFO", prices = {["default"] = 2.1}},
    ["rbxassetid://5882026006"] = {name = "Ribcage Carriage", prices = {["default"] = 6.56}},
    ["rbxassetid://1265128894"] = {name = "Roblox Snowboard", prices = {["default"] = 706.13}},
    ["rbxassetid://4797807111"] = {name = "Rocket Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://7368052482"] = {name = "Rocket Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://1257419042"] = {name = "Rocket Sled", prices = {["default"] = 1274.23}},
    ["rbxassetid://4564588042"] = {name = "Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601162"] = {name = "Royal Carriage", prices = {["default"] = 15.91}},
    ["rbxassetid://13741294258"] = {name = "Giant Cheetah Mount", prices = {["default"] = 537.59}},
    ["rbxassetid://4470749525"] = {name = "Santa's Sleigh", prices = {["default"] = 35.44}},
    ["rbxassetid://4470749209"] = {name = "Sled", prices = {["default"] = 2.1}},
    ["rbxassetid://9342853829"] = {name = "Snow Plow", prices = {["default"] = 2.1}},
    ["rbxassetid://9343367876"] = {name = "Tundra Exploration Machine", prices = {["default"] = 2.1}},
    ["rbxassetid://1265142495"] = {name = "Snow Snowboard", prices = {["default"] = 236.25}},
    ["rbxassetid://7165482648"] = {name = "Speedboat", prices = {["default"] = 2.1}},
    ["rbxassetid://12719600101"] = {name = "Daisymobile", prices = {["default"] = 59.01}},
    ["rbxassetid://12792507038"] = {name = "Flower Truck", prices = {["default"] = 112.88}},
    ["rbxassetid://12996592162"] = {name = "Lavender Teapot Carriage", prices = {["default"] = 18.63}},
    ["rbxassetid://12917527253"] = {name = "Rabbit Helicopter", prices = {["default"] = 27.55}},
    ["rbxassetid://12996592079"] = {name = "Rose Petal Carriage", prices = {["default"] = 39.35}},
    ["rbxassetid://12996592010"] = {name = "Royal Crown Carriage", prices = {["default"] = 20.9}},
    ["rbxassetid://6504033423"] = {name = "Squirrel Car", prices = {["default"] = 11.69}},
    ["rbxassetid://6798176757"] = {name = "Standard Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://6797010981"] = {name = "Standard Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10224002323"] = {name = "Emperor's Chariot", prices = {["default"] = 10.9}},
    ["rbxassetid://10202931873"] = {name = "Orchid Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://10202932215"] = {name = "Hovercraft", prices = {["default"] = 2.1}},
    ["rbxassetid://10224209770"] = {name = "Planetary Core Car", prices = {["default"] = 2.1}},
    ["rbxassetid://10203332627"] = {name = "Medieval Wagon", prices = {["default"] = 2.1}},
    ["rbxassetid://13607580379"] = {name = "Beach Buggy", prices = {["default"] = 4.87}},
    ["rbxassetid://13683681091"] = {name = "Beachgoer", prices = {["default"] = 4.99}},
    ["rbxassetid://3579315827"] = {name = "Surfboard", prices = {["default"] = 2.1}},
    ["rbxassetid://3186425945"] = {name = "SUV", prices = {["default"] = 3.94}},
    ["rbxassetid://1614139188"] = {name = "Multi-Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8727492188"] = {name = "Black Cab", prices = {["default"] = 3.82}},
    ["rbxassetid://8727477150"] = {name = "Yellow Taxi Cab", prices = {["default"] = 6.39}},
    ["rbxassetid://2783002443"] = {name = "Tiffany", prices = {["default"] = 16.46}},
    ["rbxassetid://3206264796"] = {name = "Tiny Convertible", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671636"] = {name = "Unicorn Cycle", prices = {["default"] = 402.93}},
    ["rbxassetid://3142180107"] = {name = "Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231299"] = {name = "Bicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506670"] = {name = "Family Car", prices = {["default"] = 2.1}},
    ["rbxassetid://8925104785"] = {name = "Gyrocopter", prices = {["default"] = 18.38}},
    ["rbxassetid://8859231666"] = {name = "Classic Helicopter", prices = {["default"] = 2.1}},
    ["rbxassetid://8860682054"] = {name = "Classic Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231811"] = {name = "Motorbike", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506795"] = {name = "Off-Road Car", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506884"] = {name = "Open Top Speeder", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231943"] = {name = "Classic Airplane", prices = {["default"] = 2.1}},
    ["rbxassetid://9108507006"] = {name = "Sports Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8859232022"] = {name = "Tandem Bicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265135075"] = {name = "White Neon Snowboard", prices = {["default"] = 662.82}},
    ["rbxassetid://1509328859"] = {name = "White Scooter", prices = {["default"] = 6.98}},
    ["rbxassetid://1306898856"] = {name = "White Skateboard", prices = {["default"] = 7.27}},
    ["rbxassetid://1256624956"] = {name = "White Snowboard", prices = {["default"] = 14.44}},
    ["rbxassetid://7165482807"] = {name = "Wing Trunk Car", prices = {["default"] = 15.42}},
    ["rbxassetid://8080952782"] = {name = "Festive Deliveries Present Truck", prices = {["default"] = 52.45}},
    ["rbxassetid://8190703270"] = {name = "Festive Deliveries Sleigh", prices = {["default"] = 100.77}},
    ["rbxassetid://7975097837"] = {name = "Festive Ice Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://8190703329"] = {name = "Toy Rescue Helicopter", prices = {["default"] = 10.55}},
    ["rbxassetid://11697121962"] = {name = "Candy Snowmobile", prices = {["default"] = 9.17}},
    ["rbxassetid://11574949668"] = {name = "Giant Snowball", prices = {["default"] = 16.54}},
    ["rbxassetid://11764928443"] = {name = "Gingerbread Sleigh", prices = {["default"] = 127.38}},
    ["rbxassetid://11706055135"] = {name = "Husky Sled", prices = {["default"] = 40.94}},
    ["rbxassetid://11466900358"] = {name = "Icebreaker Ship", prices = {["default"] = 2.1}},
    ["rbxassetid://11768005537"] = {name = "Ice Plane", prices = {["default"] = 10.14}},
    ["rbxassetid://11706157454"] = {name = "Snowblower Toboggan", prices = {["default"] = 3.56}},
    ["rbxassetid://11582939967"] = {name = "Strawberry Shortcake Skates", prices = {["default"] = 3.93}},
    ["rbxassetid://11582928541"] = {name = "Strawberry Shortcake Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807321"] = {name = "Witch's Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1509321524"] = {name = "Wood Scooter", prices = {["default"] = 5.25}},
    ["rbxassetid://1306899055"] = {name = "Wood Skateboard", prices = {["default"] = 9.19}},
    ["rbxassetid://4361544852"] = {name = "Airplane Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4797806115"] = {name = "Angelic Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671618"] = {name = "Anna Rattle", prices = {["default"] = 3.3}},
    ["rbxassetid://4712355837"] = {name = "Astro Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4115251996"] = {name = "Axe Rattle", prices = {["default"] = 6.55}},
    ["rbxassetid://2657667102"] = {name = "Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779116"] = {name = "Balloons", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779170"] = {name = "Banana Plush", prices = {["default"] = 3.93}},
    ["rbxassetid://3009779233"] = {name = "Banana Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248143"] = {name = "Banjo", prices = {["default"] = 2.72}},
    ["rbxassetid://4470749845"] = {name = "Bauble Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468615"] = {name = "Briefcase Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907018"] = {name = "Bubblegum Machine Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046064"] = {name = "Bunny Plush", prices = {["default"] = 6.57}},
    ["rbxassetid://4470749083"] = {name = "Candle", prices = {["default"] = 2.1}},
    ["rbxassetid://6710107927"] = {name = "Candy Cannon", prices = {["default"] = 5775}},
    ["rbxassetid://3082046250"] = {name = "Carrot Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035756"] = {name = "Cat Plush", prices = {["default"] = 20.89}},
    ["rbxassetid://3009779289"] = {name = "Caticorn Rattle", prices = {["default"] = 2.6}},
    ["rbxassetid://3082047003"] = {name = "Chick Plush", prices = {["default"] = 3.92}},
    ["rbxassetid://3082046215"] = {name = "Chocolate Bunny Balloon", prices = {["default"] = 39.37}},
    ["rbxassetid://1257271764"] = {name = "Christmas Cat Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://4470749153"] = {name = "Cookie Dough Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://10979219546"] = {name = "Cotton Candy Stand", prices = {["default"] = 8.8}},
    ["rbxassetid://4115248463"] = {name = "Creepy Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035767"] = {name = "Croc Plush", prices = {["default"] = 7.87}},
    ["rbxassetid://4115248599"] = {name = "Crossbow Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468734"] = {name = "Cymbal Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://4822522594"] = {name = "Dandelion Propeller", prices = {["default"] = 2.45}},
    ["rbxassetid://4797806584"] = {name = "Didgeridoo", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779323"] = {name = "Donut Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3454109877"] = {name = "Donut Throw Toy", prices = {["default"] = 45.87}},
    ["rbxassetid://3486907555"] = {name = "Dragon Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779349"] = {name = "Duck Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046102"] = {name = "Easter Bunny Plush", prices = {["default"] = 5.25}},
    ["rbxassetid://1555803323"] = {name = "Egg Rattle", prices = {["default"] = 3.15}},
    ["rbxassetid://2408051109"] = {name = "Elephant Plush", prices = {["default"] = 3.93}},
    ["rbxassetid://4470750254"] = {name = "Elf Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://2657668953"] = {name = "Elf Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://5882028408"] = {name = "Eyeball Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035763"] = {name = "Fancy Balloon", prices = {["default"] = 2.63}},
    ["rbxassetid://2408052395"] = {name = "Fancy Umbrella", prices = {["default"] = 3.44}},
    ["rbxassetid://3009779377"] = {name = "Flower Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291815"] = {name = "Flying Broomstick", prices = {["default"] = 4439.61}},
    ["rbxassetid://3454109803"] = {name = "Football Throw Toy", prices = {["default"] = 2.63}},
    ["rbxassetid://7368042855"] = {name = "Galaxy Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749638"] = {name = "Gift Throw Toy", prices = {["default"] = 2.63}},
    ["rbxassetid://1310513344"] = {name = "Glider", prices = {["default"] = 40.69}},
    ["rbxassetid://6936627177"] = {name = "Golden Maned Unicorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3142180004"] = {name = "Grappling Hook", prices = {["default"] = 2.63}},
    ["rbxassetid://3486907282"] = {name = "Griffin Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://1419098937"] = {name = "Heart Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://1419099271"] = {name = "Heart Plushie", prices = {["default"] = 4.66}},
    ["rbxassetid://2848331436"] = {name = "Heart Rattle", prices = {["default"] = 65.63}},
    ["rbxassetid://2657670910"] = {name = "Horse Plush", prices = {["default"] = 3.42}},
    ["rbxassetid://3818347838"] = {name = "Hotdog Stand", prices = {["default"] = 3.56}},
    ["rbxassetid://1555807694"] = {name = "Hugging Egg", prices = {["default"] = 91.86}},
    ["rbxassetid://4470749277"] = {name = "Ice Club Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779419"] = {name = "Ice Cream Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4361546643"] = {name = "Ice Cream Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749342"] = {name = "Ice Pick Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052390"] = {name = "Inflatable Sword", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051119"] = {name = "Jackhammer", prices = {["default"] = 2.1}},
    ["rbxassetid://3486908136"] = {name = "Kangaroo Pogo", prices = {["default"] = 6.55}},
    ["rbxassetid://4822522509"] = {name = "Lavender Bundle", prices = {["default"] = 2.1}},
    ["rbxassetid://3523677453"] = {name = "Lemonade Stand", prices = {["default"] = 3.94}},
    ["rbxassetid://6475613071"] = {name = "Lime Slice Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051107"] = {name = "Llama Plush", prices = {["default"] = 7.67}},
    ["rbxassetid://4661940658"] = {name = "Magic House Door", prices = {["default"] = 24.91}},
    ["rbxassetid://3009779472"] = {name = "Marsh Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779496"] = {name = "Marsh Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://5057099190"] = {name = "Monkey Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099046"] = {name = "Monkey Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779607"] = {name = "Octopus Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://4470749788"] = {name = "Ornament Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670921"] = {name = "Phoenix Plush", prices = {["default"] = 7.02}},
    ["rbxassetid://7368034465"] = {name = "Pink Cat Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544972"] = {name = "Plunger Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051114"] = {name = "Puppy Plush", prices = {["default"] = 3.93}},
    ["rbxassetid://3082046011"] = {name = "Rabbit Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055079"] = {name = "Rainbow Wand", prices = {["default"] = 5.2}},
    ["rbxassetid://4470749750"] = {name = "Reindeer Leash", prices = {["default"] = 2.63}},
    ["rbxassetid://3009779583"] = {name = "Rocket Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749474"] = {name = "Santa Leash", prices = {["default"] = 2.63}},
    ["rbxassetid://4470750189"] = {name = "Santa Rattle", prices = {["default"] = 3.75}},
    ["rbxassetid://5061468835"] = {name = "Scroll Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://6475612857"] = {name = "Shuttle Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5882028350"] = {name = "Skull Drum", prices = {["default"] = 3.94}},
    ["rbxassetid://4470749413"] = {name = "Sleigh Bells Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://6059308940"] = {name = "Snowball Launcher", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671626"] = {name = "Snowman Plush", prices = {["default"] = 2.61}},
    ["rbxassetid://4470749691"] = {name = "Snowman Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750120"] = {name = "Sock Chew Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052387"] = {name = "Squid Plush", prices = {["default"] = 2.37}},
    ["rbxassetid://5061468930"] = {name = "Staff Ingredient", prices = {["default"] = 23.92}},
    ["rbxassetid://6768659222"] = {name = "Standard Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055085"] = {name = "Starpower Wand", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779638"] = {name = "Telescope Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4710374217"] = {name = "Tennis Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4464390422"] = {name = "Turkey Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://3977264097"] = {name = "Unicorn Leash", prices = {["default"] = 3.94}},
    ["rbxassetid://3570154347"] = {name = "Unicorn Plush", prices = {["default"] = 167.79}},
    ["rbxassetid://2408055086"] = {name = "Wooden Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4155284126"] = {name = "Zombie Buffalo Plush", prices = {["default"] = 54.55}},
    ["rbxassetid://4880426741"] = {name = "Adventurer's Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426585"] = {name = "Adventurer's Sword", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048254"] = {name = "Amber Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973461"] = {name = "Angel Wings", prices = {["default"] = 1004.06}},
    ["rbxassetid://6380734633"] = {name = "Antenna", prices = {["default"] = 2.1}},
    ["rbxassetid://4849972567"] = {name = "Aviators", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973554"] = {name = "Bat Wings", prices = {["default"] = 9.93}},
    ["rbxassetid://6380843886"] = {name = "Bee Hive", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734557"] = {name = "Bee Wings", prices = {["default"] = 3.91}},
    ["rbxassetid://4849973352"] = {name = "Beret", prices = {["default"] = 2.1}},
    ["rbxassetid://5881347869"] = {name = "Bewitched Hat", prices = {["default"] = 3.93}},
    ["rbxassetid://5415514537"] = {name = "Black 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415514707"] = {name = "Black Boots", prices = {["default"] = 14.43}},
    ["rbxassetid://5415514845"] = {name = "Black Cozy Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515017"] = {name = "Black Designer Backpack", prices = {["default"] = 3.93}},
    ["rbxassetid://4849975075"] = {name = "Black Fedora", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515507"] = {name = "Black Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426690"] = {name = "Black Scarf", prices = {["default"] = 12.9}},
    ["rbxassetid://5415515653"] = {name = "Black Sneakers", prices = {["default"] = 2.61}},
    ["rbxassetid://5444594385"] = {name = "Blue Butterfly Wings", prices = {["default"] = 19.09}},
    ["rbxassetid://4849980085"] = {name = "Blue Cat Ear Headphones", prices = {["default"] = 19.69}},
    ["rbxassetid://5415515800"] = {name = "Blue Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048365"] = {name = "Bone Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426624"] = {name = "Briefcase", prices = {["default"] = 2.1}},
    ["rbxassetid://6706595341"] = {name = "Bunny Ear Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975457"] = {name = "Buttoned Ushanka", prices = {["default"] = 3.92}},
    ["rbxassetid://4849978837"] = {name = "Buzz Off! Skateboard", prices = {["default"] = 2.1}},
    ["rbxassetid://5415516304"] = {name = "Cassette", prices = {["default"] = 10.26}},
    ["rbxassetid://4849975557"] = {name = "Chef Hat", prices = {["default"] = 13.7}},
    ["rbxassetid://6380734302"] = {name = "Cherry Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6706591422"] = {name = "Chick Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://6706592723"] = {name = "Chick Hat", prices = {["default"] = 3.94}},
    ["rbxassetid://4849975633"] = {name = "Chicken Hat", prices = {["default"] = 41.99}},
    ["rbxassetid://4849972658"] = {name = "Clout Goggles", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975702"] = {name = "Conductor Hat", prices = {["default"] = 3.91}},
    ["rbxassetid://4936545219"] = {name = "Cutlass", prices = {["default"] = 2.1}},
    ["rbxassetid://4849972740"] = {name = "Cyborg Shades", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037745"] = {name = "Daisy Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7601648534"] = {name = "Eco Blue Reusable Bottle Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542826699"] = {name = "Eco Blue Solar Panel Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810947"] = {name = "Eco Brown Branch Headphones", prices = {["default"] = 3.36}},
    ["rbxassetid://7542815049"] = {name = "Eco Brown Hiking Backpack", prices = {["default"] = 95.34}},
    ["rbxassetid://7542816175"] = {name = "Eco Green Leaf Afro", prices = {["default"] = 2.1}},
    ["rbxassetid://7542816369"] = {name = "Eco Green Leaf Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810810"] = {name = "Eco Orange Leaf Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542820583"] = {name = "Eco Orange Maple Cape", prices = {["default"] = 4.56}},
    ["rbxassetid://7542810709"] = {name = "Eco Orange Maple Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542817978"] = {name = "Eco Orange Maple Leaf Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://7542823324"] = {name = "Eco Orange Pumpkin Eyepatch", prices = {["default"] = 14.32}},
    ["rbxassetid://7542824283"] = {name = "Eco Orange Pumpkin Pie Wings", prices = {["default"] = 37.05}},
    ["rbxassetid://7542813412"] = {name = "Eco Red Cranberry Branch Wings", prices = {["default"] = 32.82}},
    ["rbxassetid://7542821672"] = {name = "Eco Red Mushroom Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://6706593596"] = {name = "Egg Barrette", prices = {["default"] = 2.1}},
    ["rbxassetid://6706594347"] = {name = "Egg Glasses", prices = {["default"] = 6.57}},
    ["rbxassetid://4850383048"] = {name = "Elf Hat", prices = {["default"] = 129.94}},
    ["rbxassetid://4849976006"] = {name = "Explorer Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495463"] = {name = "Eyepatch", prices = {["default"] = 5.2}},
    ["rbxassetid://6060998776"] = {name = "Festive Tree Hat", prices = {["default"] = 3.83}},
    ["rbxassetid://4853278462"] = {name = "Firey Aura", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979365"] = {name = "First Aid Bag", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976218"] = {name = "Flamenco Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://6437127230"] = {name = "Flower Collar", prices = {["default"] = 3.67}},
    ["rbxassetid://6380734218"] = {name = "Flower Crown", prices = {["default"] = 6.57}},
    ["rbxassetid://5415517076"] = {name = "Flowery Hair Bow", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048455"] = {name = "Forgotten Flower", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734014"] = {name = "Froggy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://5415517473"] = {name = "Gold Chain", prices = {["default"] = 76.01}},
    ["rbxassetid://5415517745"] = {name = "Gold Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979471"] = {name = "Golden Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730894"] = {name = "Goth Shoes", prices = {["default"] = 99.74}},
    ["rbxassetid://4849976420"] = {name = "Green Lotus", prices = {["default"] = 2.1}},
    ["rbxassetid://7368039312"] = {name = "Growing Flower Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4489907389"] = {name = "Halo", prices = {["default"] = 1093.32}},
    ["rbxassetid://5444594659"] = {name = "Handheld", prices = {["default"] = 4.64}},
    ["rbxassetid://4849976512"] = {name = "Head Chef", prices = {["default"] = 181.13}},
    ["rbxassetid://5067924536"] = {name = "Head Tie", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037642"] = {name = "Headband", prices = {["default"] = 3.94}},
    ["rbxassetid://4849979572"] = {name = "Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521592"] = {name = "Hoop Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991420"] = {name = "Ice Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991330"] = {name = "Ice Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991245"] = {name = "Ice Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973617"] = {name = "Jade Moth Wings", prices = {["default"] = 6.57}},
    ["rbxassetid://4849979214"] = {name = "Jeff's Nametag", prices = {["default"] = 38.19}},
    ["rbxassetid://5415517859"] = {name = "Jetpack", prices = {["default"] = 2.49}},
    ["rbxassetid://5067924626"] = {name = "Kitsune Mask", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973992"] = {name = "Lavender Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730364"] = {name = "Leaf Wings", prices = {["default"] = 154.88}},
    ["rbxassetid://6380730271"] = {name = "Leprechaun Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278902"] = {name = "Luggage", prices = {["default"] = 2.1}},
    ["rbxassetid://5067924890"] = {name = "Monkey King Crown", prices = {["default"] = 70.86}},
    ["rbxassetid://4849977086"] = {name = "Monocle", prices = {["default"] = 9.19}},
    ["rbxassetid://4849979887"] = {name = "Moon Tome", prices = {["default"] = 3.87}},
    ["rbxassetid://4849976759"] = {name = "Morion", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048545"] = {name = "Nautilus Shell Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976912"] = {name = "Ninja Headband", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037449"] = {name = "Orange Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727237"] = {name = "Orange Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977244"] = {name = "Party Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://5415523249"] = {name = "Pearl Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727177"] = {name = "Picnic Basket", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518324"] = {name = "Pink 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518474"] = {name = "Pink Boots", prices = {["default"] = 13.32}},
    ["rbxassetid://5444594884"] = {name = "Pink Butterfly Wings", prices = {["default"] = 3.5}},
    ["rbxassetid://4849979637"] = {name = "Pink Cat Ear Headphones", prices = {["default"] = 45.4}},
    ["rbxassetid://5415518613"] = {name = "Pink Designer Backpack", prices = {["default"] = 7.67}},
    ["rbxassetid://4849972826"] = {name = "Pink Heart Glasses", prices = {["default"] = 45.93}},
    ["rbxassetid://5457768184"] = {name = "Pink Hightops", prices = {["default"] = 5.24}},
    ["rbxassetid://5415518811"] = {name = "Pink Instant Camera", prices = {["default"] = 3.83}},
    ["rbxassetid://4849977427"] = {name = "Pink Lotus", prices = {["default"] = 2.1}},
    ["rbxassetid://5415520296"] = {name = "Pink Sneakers", prices = {["default"] = 2.63}},
    ["rbxassetid://4849977514"] = {name = "Pirate Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://5444711861"] = {name = "Platinum Tiara", prices = {["default"] = 10.96}},
    ["rbxassetid://4849977607"] = {name = "Propeller Hat", prices = {["default"] = 94.47}},
    ["rbxassetid://4849972928"] = {name = "Purple Heart Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727007"] = {name = "Purple Masquerade Mask", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977695"] = {name = "Purple Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037362"] = {name = "Rain Boots", prices = {["default"] = 52.5}},
    ["rbxassetid://5415520831"] = {name = "Rain Hat", prices = {["default"] = 6.57}},
    ["rbxassetid://7498079214"] = {name = "RB Battles Trophy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977830"] = {name = "Red Beanie", prices = {["default"] = 2.1}},
    ["rbxassetid://6380847814"] = {name = "Red Masquerade Mask", prices = {["default"] = 3.94}},
    ["rbxassetid://5415520972"] = {name = "Red Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521183"] = {name = "Red Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973276"] = {name = "Reindeer Antlers", prices = {["default"] = 19.11}},
    ["rbxassetid://4933495361"] = {name = "Respectful Mustache", prices = {["default"] = 44.37}},
    ["rbxassetid://8151013513"] = {name = "RGB Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978102"] = {name = "Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495425"] = {name = "Ruff", prices = {["default"] = 19.69}},
    ["rbxassetid://4849978200"] = {name = "Sailor Cap", prices = {["default"] = 52.5}},
    ["rbxassetid://4850382817"] = {name = "Santa Hat", prices = {["default"] = 353.33}},
    ["rbxassetid://5881348094"] = {name = "Scythe", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278537"] = {name = "Shadow Aura", prices = {["default"] = 28.88}},
    ["rbxassetid://4849980009"] = {name = "Shadow Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973681"] = {name = "Shadow Wings", prices = {["default"] = 120}},
    ["rbxassetid://4849972466"] = {name = "Shark Fin", prices = {["default"] = 3.86}},
    ["rbxassetid://4849973100"] = {name = "Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521379"] = {name = "Silver Chain", prices = {["default"] = 2.1}},
    ["rbxassetid://4849974099"] = {name = "Skeleton Shell", prices = {["default"] = 4.65}},
    ["rbxassetid://4849974434"] = {name = "Spike Collar", prices = {["default"] = 14.68}},
    ["rbxassetid://4849975162"] = {name = "Sun Tome", prices = {["default"] = 17.46}},
    ["rbxassetid://4849976090"] = {name = "Sushi Skateboard", prices = {["default"] = 52.5}},
    ["rbxassetid://4849976985"] = {name = "Turtle Shell", prices = {["default"] = 4.87}},
    ["rbxassetid://4849978035"] = {name = "Watermelon Backpack", prices = {["default"] = 3.94}},
    ["rbxassetid://5415522308"] = {name = "White Designer Backpack", prices = {["default"] = 7.09}},
    ["rbxassetid://5415522533"] = {name = "White Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979019"] = {name = "Windup Key", prices = {["default"] = 11.27}},
    ["rbxassetid://4849977314"] = {name = "Witch Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978608"] = {name = "Wizard Hat", prices = {["default"] = 3.94}},
    ["rbxassetid://5415522859"] = {name = "Yellow Designer Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://5415522973"] = {name = "Yellow Instant Camera", prices = {["default"] = 3.93}},
    ["rbxassetid://5415523115"] = {name = "Yellow Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277758"] = {name = "Airplane Stroller", prices = {["default"] = 65.63}},
    ["rbxassetid://2657667120"] = {name = "Baby Basket Stroller", prices = {["default"] = 76.64}},
    ["rbxassetid://2761277454"] = {name = "Balloon Stroller", prices = {["default"] = 3.59}},
    ["rbxassetid://3009779202"] = {name = "Banana Stroller", prices = {["default"] = 6.39}},
    ["rbxassetid://3082046286"] = {name = "Bunny Stroller", prices = {["default"] = 114.19}},
    ["rbxassetid://3009779260"] = {name = "Cannon Stroller", prices = {["default"] = 3.78}},
    ["rbxassetid://3269748269"] = {name = "Car Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6475616233"] = {name = "Catapult Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248341"] = {name = "Cauldron Stroller", prices = {["default"] = 8.5}},
    ["rbxassetid://2408051111"] = {name = "Cradle Stroller", prices = {["default"] = 55.13}},
    ["rbxassetid://4361544460"] = {name = "Crate Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3486905775"] = {name = "Dog House Stroller", prices = {["default"] = 3.56}},
    ["rbxassetid://1408016951"] = {name = "Double Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1406692267"] = {name = "Droplet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277656"] = {name = "Duck Stroller", prices = {["default"] = 32.42}},
    ["rbxassetid://3082046174"] = {name = "Easter Egg Stroller", prices = {["default"] = 24.94}},
    ["rbxassetid://2761277703"] = {name = "Egg Stroller", prices = {["default"] = 2034.38}},
    ["rbxassetid://4822522123"] = {name = "Flower Stroller", prices = {["default"] = 31.36}},
    ["rbxassetid://3009779395"] = {name = "French Fries Stroller", prices = {["default"] = 5.25}},
    ["rbxassetid://3082046130"] = {name = "Half Egg Stroller", prices = {["default"] = 27.57}},
    ["rbxassetid://3486906113"] = {name = "Hatched Egg Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2848462165"] = {name = "Heart Stroller", prices = {["default"] = 288.75}},
    ["rbxassetid://6475613319"] = {name = "High Heel Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6967530077"] = {name = "Hover Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670917"] = {name = "Ice Cream Stroller", prices = {["default"] = 18.38}},
    ["rbxassetid://3486906383"] = {name = "Kangaroo Stroller", prices = {["default"] = 11.17}},
    ["rbxassetid://7368046225"] = {name = "Lunar Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936630605"] = {name = "Magic Carpet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936629525"] = {name = "Magic Moon Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6309085791"] = {name = "Palanquin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936631399"] = {name = "Pelican Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670918"] = {name = "Pizza Stroller", prices = {["default"] = 9.09}},
    ["rbxassetid://3009779443"] = {name = "Popsicle Stroller", prices = {["default"] = 7.13}},
    ["rbxassetid://6936628317"] = {name = "Princess Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://5882036757"] = {name = "Pumpkin Stroller", prices = {["default"] = 3.94}},
    ["rbxassetid://2408052388"] = {name = "Quad Stroller", prices = {["default"] = 222.5}},
    ["rbxassetid://2408035750"] = {name = "Race Car Stroller", prices = {["default"] = 70.88}},
    ["rbxassetid://6710108407"] = {name = "Rainbow Stroller", prices = {["default"] = 55.76}},
    ["rbxassetid://4470748252"] = {name = "Reindeer Stroller", prices = {["default"] = 11.81}},
    ["rbxassetid://8526099597"] = {name = "RGB Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2981204560"] = {name = "Rocket Ship Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://13986982302"] = {name = "Shopping Cart Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936628967"] = {name = "Teacup Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2982964426"] = {name = "Throne Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671637"] = {name = "Trike Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544584"] = {name = "Triple Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277803"] = {name = "Unicorn Stroller", prices = {["default"] = 118.12}},
    ["rbxassetid://2466291803"] = {name = "Vampire Stroller", prices = {["default"] = 118.12}},
    ["rbxassetid://3066606234"] = {name = "Wheelbarrow Stroller", prices = {["default"] = 2.63}},
    ["rbxassetid://113061955717247"] = {name = "Admin Abuse Box", prices = {["default"] = 2.1}},
    ["rbxassetid://5888839551"] = {name = "Bat Box", prices = {["default"] = 52.36}},
    ["rbxassetid://4510471983"] = {name = "Golden Gift", prices = {["default"] = 1102.5}},
    ["rbxassetid://5057100696"] = {name = "Monkey Box", prices = {["default"] = 137.74}},
    ["rbxassetid://6240246974"] = {name = "Ox Box", prices = {["default"] = 8.72}},
    ["rbxassetid://5067925110"] = {name = "Premium Monkey Box", prices = {["default"] = 1378.13}},
    ["rbxassetid://4621220017"] = {name = "Rat Box", prices = {["default"] = 556.49}},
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