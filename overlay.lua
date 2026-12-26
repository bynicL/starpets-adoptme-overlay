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
    ["rbxassetid://137637490639925"] = {name = "Royal Mistletroll", prices = {["default"] = 459.41, ["Fly"] = 844.9, ["Ride"] = 315, ["Fly|Ride"] = 479.49, ["Neon"] = 9187.5, ["Neon|Ride"] = 3885, ["Neon|Fly|Ride"] = 1973.05, ["Mega|Fly|Ride"] = 6759.88}},
    ["rbxassetid://140355753768438"] = {name = "Moonbeam Peacock", prices = {["default"] = 389.03, ["Fly"] = 496.59, ["Ride"] = 447.57, ["Fly|Ride"] = 533.12, ["Neon|Ride"] = 2047.5, ["Neon|Fly|Ride"] = 1575}},
    ["rbxassetid://18117855573"] = {name = "Balloon Unicorn", prices = {["default"] = 7041.04, ["Ride"] = 5906.25, ["Fly|Ride"] = 6037.5, ["Neon|Fly|Ride"] = 21030.93, ["Mega|Fly|Ride"] = 71546.23}},
    ["rbxassetid://75782719698946"] = {name = "Red Dutch Guinea Pig", prices = {["default"] = 118.13, ["Ride"] = 247.15, ["Fly|Ride"] = 304.81, ["Neon"] = 787.5, ["Neon|Ride"] = 704.44, ["Neon|Fly|Ride"] = 906.26, ["Mega|Fly|Ride"] = 4629.47}},
    ["rbxassetid://5067924142"] = {name = "Albino Monkey", prices = {["default"] = 547.31, ["Fly|Ride"] = 702.19, ["Neon|Fly|Ride"] = 1775.82, ["Mega|Fly|Ride"] = 5250}},
    ["rbxassetid://108312620331321"] = {name = "Villain Gibbon", prices = {["default"] = 6.55, ["Ride"] = 33.45, ["Fly|Ride"] = 141.52, ["Neon"] = 31.77, ["Neon|Ride"] = 63.38, ["Neon|Fly|Ride"] = 210.21, ["Mega"] = 390.48, ["Mega|Ride"] = 456.68, ["Mega|Fly|Ride"] = 564.04}},
    ["rbxassetid://17255958862"] = {name = "Alicorn", prices = {["default"] = 3.02, ["Fly"] = 31.37, ["Ride"] = 24.3, ["Fly|Ride"] = 56.44, ["Neon"] = 15.73, ["Neon|Ride"] = 50.71, ["Neon|Fly|Ride"] = 116.82, ["Mega"] = 149.62, ["Mega|Ride"] = 203.44, ["Mega|Fly|Ride"] = 294.67}},
    ["rbxassetid://90170598608675"] = {name = "Moonbeam Butterfly", prices = {["default"] = 91.25, ["Ride"] = 290.07, ["Fly|Ride"] = 141.52, ["Neon"] = 656.25, ["Neon|Fly"] = 844.9, ["Neon|Ride"] = 641.57, ["Neon|Fly|Ride"] = 1689.98, ["Mega"] = 1831.52, ["Mega|Ride"] = 2673.33, ["Mega|Fly|Ride"] = 2231.25}},
    ["rbxassetid://7126722445"] = {name = "Goldhorn", prices = {["default"] = 26.23, ["Fly"] = 41.21, ["Ride"] = 45.68, ["Fly|Ride"] = 85.49, ["Neon"] = 253.47, ["Neon|Ride"] = 168.99, ["Neon|Fly|Ride"] = 236.25, ["Mega"] = 2100, ["Mega|Ride"] = 721.88, ["Mega|Fly|Ride"] = 726.6}},
    ["rbxassetid://13186021971"] = {name = "Cuddly Candle", prices = {["default"] = 19.67, ["Fly"] = 45.94, ["Ride"] = 30.19, ["Fly|Ride"] = 62.98, ["Neon"] = 197.51, ["Neon|Ride"] = 78.31, ["Neon|Fly|Ride"] = 157.5, ["Mega|Ride"] = 704.52, ["Mega|Fly|Ride"] = 565.16}},
    ["rbxassetid://14146196672"] = {name = "Gargoyle", prices = {["default"] = 28.28, ["Fly"] = 59.07, ["Ride"] = 45.85, ["Fly|Ride"] = 91.88, ["Neon"] = 273.99, ["Neon|Ride"] = 287.73, ["Neon|Fly|Ride"] = 290.07, ["Mega|Ride"] = 819.65, ["Mega|Fly|Ride"] = 847.28}},
    ["rbxassetid://129762233626342"] = {name = "Royal Moon Egg", prices = {["default"] = 52.48}},
    ["rbxassetid://89693546199400"] = {name = "Cupid Dragon", prices = {["default"] = 393.75, ["Fly"] = 421.32, ["Ride"] = 352.75, ["Fly|Ride"] = 418.3, ["Neon|Fly|Ride"] = 1688.93, ["Mega|Fly|Ride"] = 5060.42}},
    ["rbxassetid://8665606875"] = {name = "Dancing Dragon", prices = {["default"] = 105, ["Fly"] = 129.94, ["Ride"] = 111.57, ["Fly|Ride"] = 139.41, ["Neon|Ride"] = 730.61, ["Neon|Fly|Ride"] = 541.07, ["Mega|Fly|Ride"] = 2528.64}},
    ["rbxassetid://110411427278536"] = {name = "Huntsman Robin", prices = {["default"] = 2.1, ["Neon"] = 14.42, ["Neon|Ride"] = 61.26, ["Mega"] = 118.13, ["Mega|Ride"] = 318.99, ["Mega|Fly|Ride"] = 335.9}},
    ["rbxassetid://10925517718"] = {name = "Lava Dragon", prices = {["default"] = 134.08, ["Fly"] = 149.97, ["Ride"] = 118.12, ["Fly|Ride"] = 164.07, ["Neon"] = 500.07, ["Neon|Ride"] = 563.96, ["Neon|Fly|Ride"] = 458.07, ["Mega|Fly|Ride"] = 1837.49}},
    ["rbxassetid://4797806482"] = {name = "Diamond Griffin", prices = {["default"] = 2.63, ["Fly"] = 25.47, ["Ride"] = 18.26, ["Fly|Ride"] = 50.71, ["Neon"] = 22.32, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 63.39, ["Neon|Fly|Ride"] = 111.57, ["Mega"] = 177.19, ["Mega|Ride"] = 283.5, ["Mega|Fly|Ride"] = 408.72}},
    ["rbxassetid://122648024705835"] = {name = "Scarebear", prices = {["default"] = 24.3, ["Ride"] = 49.88, ["Fly|Ride"] = 114.19, ["Neon"] = 141.52, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 304.84, ["Mega"] = 1098.49, ["Mega|Ride"] = 616.27, ["Mega|Fly|Ride"] = 664.88}},
    ["rbxassetid://13104102169"] = {name = "Danger Egg", prices = {["default"] = 42}},
    ["rbxassetid://133163961974577"] = {name = "2D Doggy", prices = {["default"] = 57.75, ["Ride"] = 124.69, ["Fly|Ride"] = 393.75, ["Neon"] = 352.75, ["Neon|Fly"] = 422.45, ["Neon|Ride"] = 393.75, ["Mega|Ride"] = 1584.36, ["Mega|Fly|Ride"] = 3044.9}},
    ["rbxassetid://126071806166898"] = {name = "Evil Chick", prices = {["default"] = 6.57, ["Ride"] = 28.88, ["Fly|Ride"] = 105.62, ["Neon"] = 52.5, ["Neon|Ride"] = 90.83, ["Neon|Fly|Ride"] = 289.43, ["Mega"] = 1758.22, ["Mega|Ride"] = 465.82, ["Mega|Fly|Ride"] = 412.13}},
    ["rbxassetid://5721843247"] = {name = "Dodo", prices = {["default"] = 34.12, ["Fly"] = 128.86, ["Ride"] = 45.72, ["Fly|Ride"] = 118.13, ["Neon"] = 242.92, ["Neon|Ride"] = 242.03, ["Neon|Fly|Ride"] = 283.16, ["Mega"] = 1647.69, ["Mega|Fly|Ride"] = 1178.62}},
    ["rbxassetid://119640582603552"] = {name = "Violet Butterfly", prices = {["default"] = 41.13, ["Ride"] = 89.25, ["Fly|Ride"] = 196.88, ["Neon"] = 210, ["Neon|Fly"] = 1126.88, ["Neon|Ride"] = 281.98, ["Neon|Fly|Ride"] = 366.52, ["Mega"] = 1125.95, ["Mega|Ride"] = 1218.19, ["Mega|Fly|Ride"] = 1376.82}},
    ["rbxassetid://16088264958"] = {name = "Volcanic Rhino", prices = {["default"] = 22.32, ["Ride"] = 34.13, ["Fly|Ride"] = 103.51, ["Neon"] = 84.5, ["Neon|Ride"] = 152.99, ["Neon|Fly|Ride"] = 141.56, ["Mega"] = 1207.92, ["Mega|Ride"] = 1422.75, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://75251818654427"] = {name = "Apple Owl", prices = {["default"] = 47.3, ["Ride"] = 62.98, ["Fly|Ride"] = 166.87, ["Neon"] = 157.49, ["Neon|Fly"] = 1126.88, ["Neon|Ride"] = 144.38, ["Neon|Fly|Ride"] = 422.5, ["Mega|Ride"] = 3168.71, ["Mega|Fly|Ride"] = 1372.06}},
    ["rbxassetid://3181727433"] = {name = "Dragon", prices = {["default"] = 4.24, ["Fly"] = 19.66, ["Ride"] = 18.27, ["Fly|Ride"] = 39.38, ["Neon"] = 45.94, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 56.44, ["Neon|Fly|Ride"] = 93.5, ["Mega"] = 125.89, ["Mega|Fly"] = 27400.55, ["Mega|Fly|Ride"] = 449.97}},
    ["rbxassetid://121496682360324"] = {name = "Sugar Axolotl", prices = {["default"] = 262.49, ["Ride"] = 367.5, ["Fly|Ride"] = 328.13, ["Neon"] = 1369.87, ["Neon|Ride"] = 2957.11, ["Neon|Fly|Ride"] = 1050, ["Mega"] = 10562.31, ["Mega|Fly|Ride"] = 4719.75}},
    ["rbxassetid://11694854226"] = {name = "Shetland Pony Light Brown", prices = {["default"] = 11.74, ["Ride"] = 26.25, ["Fly|Ride"] = 90.84, ["Neon"] = 194.33, ["Neon|Ride"] = 183.75, ["Neon|Fly|Ride"] = 269.35}},
    ["rbxassetid://4797806957"] = {name = "Golden Unicorn", prices = {["default"] = 4.56, ["Fly"] = 32.81, ["Ride"] = 19.67, ["Fly|Ride"] = 45.94, ["Neon"] = 56.95, ["Neon|Ride"] = 60.38, ["Neon|Fly|Ride"] = 133.88, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 609}},
    ["rbxassetid://110822620060051"] = {name = "Frost Phoenix", prices = {["default"] = 62.97, ["Fly"] = 79.22, ["Ride"] = 65.63, ["Fly|Ride"] = 99.28, ["Neon"] = 228.38, ["Neon|Ride"] = 273, ["Neon|Fly|Ride"] = 321.57, ["Mega|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 1172.53}},
    ["rbxassetid://13894724323"] = {name = "Billy Goat", prices = {["default"] = 12.69, ["Ride"] = 39.38, ["Fly|Ride"] = 115.5, ["Neon"] = 72.21, ["Neon|Ride"] = 126.74, ["Neon|Fly|Ride"] = 141.56, ["Mega"] = 1575, ["Mega|Ride"] = 422.5}},
    ["rbxassetid://123037843357105"] = {name = "Glormy Leo", prices = {["default"] = 113.02, ["Fly"] = 262.5, ["Ride"] = 225.75, ["Fly|Ride"] = 252.27, ["Neon"] = 657.57, ["Neon|Ride"] = 609.2, ["Neon|Fly|Ride"] = 918.75, ["Mega"] = 6337.4, ["Mega|Fly|Ride"] = 2100}},
    ["rbxassetid://12479078933"] = {name = "Southeast Asia Egg", prices = {["default"] = 23.63}},
    ["rbxassetid://122739780018633"] = {name = "Quetzalcoatl", prices = {["default"] = 2.63, ["Fly"] = 23.02, ["Ride"] = 24.3, ["Fly|Ride"] = 53.82, ["Neon"] = 21.14, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 76.13, ["Neon|Fly|Ride"] = 211.26, ["Mega"] = 140.44, ["Mega|Fly"] = 224.1, ["Mega|Ride"] = 125.99, ["Mega|Fly|Ride"] = 233.63}},
    ["rbxassetid://70953296065239"] = {name = "Frostbite Bear", prices = {["default"] = 288.75, ["Ride"] = 309.75, ["Fly|Ride"] = 423.94, ["Neon"] = 7875, ["Neon|Ride"] = 1662.31, ["Neon|Fly|Ride"] = 1785, ["Mega|Ride"] = 51376.01, ["Mega|Fly|Ride"] = 5832.75}},
    ["rbxassetid://14978701948"] = {name = "Scarecrow Crow", prices = {["default"] = 5.92, ["Fly"] = 52.5, ["Ride"] = 28.53, ["Fly|Ride"] = 79.22, ["Neon"] = 105.63, ["Neon|Fly"] = 141.52, ["Neon|Ride"] = 96.12, ["Neon|Fly|Ride"] = 141.53, ["Mega"] = 648.38, ["Mega|Fly"] = 1066.35, ["Mega|Ride"] = 422.5, ["Mega|Fly|Ride"] = 513.21}},
    ["rbxassetid://11191341630"] = {name = "Jousting Horse", prices = {["default"] = 91.76, ["Ride"] = 116.82, ["Fly|Ride"] = 194.08, ["Neon"] = 773.09, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 666.77, ["Mega|Ride"] = 6074.25, ["Mega|Fly|Ride"] = 2236.83}},
    ["rbxassetid://76801905892592"] = {name = "Royal Aztec Egg", prices = {["default"] = 52.82}},
    ["rbxassetid://98801943598121"] = {name = "Priceless Shrimp", prices = {["default"] = 20.08, ["Ride"] = 97.13, ["Fly|Ride"] = 228.33, ["Neon"] = 142.91, ["Neon|Ride"] = 209.12, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 704.52, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 602.83}},
    ["rbxassetid://95214789806437"] = {name = "Aztec Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://18515755354"] = {name = "Cheetah", prices = {["default"] = 135.98, ["Ride"] = 131.25, ["Neon"] = 563.95, ["Neon|Ride"] = 704.52, ["Neon|Fly|Ride"] = 904.25, ["Mega|Fly|Ride"] = 2352}},
    ["rbxassetid://18117855114"] = {name = "Corn Doggo", prices = {["default"] = 124.52, ["Fly"] = 211.23, ["Ride"] = 146.24, ["Fly|Ride"] = 269.42, ["Neon"] = 548.13, ["Neon|Ride"] = 472.5, ["Neon|Fly|Ride"] = 627.38, ["Mega"] = 1629.21, ["Mega|Ride"] = 1302, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://8972175010"] = {name = "Woodland Egg", prices = {["default"] = 48.57}},
    ["rbxassetid://3710823011"] = {name = "Golden Penguin", prices = {["default"] = 53.82, ["Fly"] = 111.96, ["Ride"] = 61.66, ["Fly|Ride"] = 84, ["Neon"] = 456.64, ["Neon|Ride"] = 1126.88, ["Neon|Fly|Ride"] = 341.25, ["Mega"] = 4224.93, ["Mega|Fly|Ride"] = 1470}},
    ["rbxassetid://136490701345923"] = {name = "Glormy Crab", prices = {["default"] = 3.94, ["Fly"] = 52.53, ["Ride"] = 27.57, ["Fly|Ride"] = 118.13, ["Neon"] = 31.49, ["Neon|Fly"] = 197.51, ["Neon|Ride"] = 156.33, ["Neon|Fly|Ride"] = 211.26, ["Mega"] = 241.34, ["Mega|Fly"] = 373.34, ["Mega|Ride"] = 158.45, ["Mega|Fly|Ride"] = 312.38}},
    ["rbxassetid://14782580581"] = {name = "Vampire Dragon", prices = {["default"] = 315.14, ["Fly"] = 422.45, ["Ride"] = 301.88, ["Fly|Ride"] = 340.92, ["Neon|Ride"] = 1279.69, ["Neon|Fly|Ride"] = 1068.75, ["Mega|Fly"] = 4955.85, ["Mega|Fly|Ride"] = 4719.75}},
    ["rbxassetid://88405494856204"] = {name = "Solaris", prices = {["default"] = 72.19, ["Fly"] = 82.4, ["Ride"] = 73.22, ["Fly|Ride"] = 104.5, ["Neon"] = 280.88, ["Neon|Fly"] = 304.81, ["Neon|Ride"] = 264.68, ["Neon|Fly|Ride"] = 301.88, ["Mega|Fly|Ride"] = 1644.04}},
    ["rbxassetid://84468510887759"] = {name = "Orchid Butterfly", prices = {["default"] = 2436.08, ["Ride"] = 3281.25, ["Fly|Ride"] = 2493.75, ["Neon"] = 15221.45, ["Neon|Fly|Ride"] = 16593.32}},
    ["rbxassetid://11109286837"] = {name = "Lava Wolf", prices = {["default"] = 28.25, ["Fly"] = 226.02, ["Ride"] = 41.93, ["Fly|Ride"] = 110.25, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 304.84, ["Mega"] = 1901.23, ["Mega|Ride"] = 1901.23, ["Mega|Fly|Ride"] = 1208.34}},
    ["rbxassetid://12403863809"] = {name = "Albino Gorilla", prices = {["default"] = 141.52, ["Ride"] = 141.52, ["Fly|Ride"] = 113.02, ["Neon"] = 656.25, ["Neon|Ride"] = 563.97, ["Neon|Fly|Ride"] = 525, ["Mega"] = 6337.4, ["Mega|Ride"] = 2816.99, ["Mega|Fly|Ride"] = 2953.13}},
    ["rbxassetid://6060988121"] = {name = "Snow Owl", prices = {["default"] = 19.67, ["Fly"] = 38.04, ["Ride"] = 32.16, ["Fly|Ride"] = 78.75, ["Neon"] = 170.63, ["Neon|Ride"] = 125.77, ["Neon|Fly|Ride"] = 150.93, ["Mega"] = 2598.75, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://112630556645658"] = {name = "Moon Egg", prices = {["default"] = 7.59}},
    ["rbxassetid://10357473556"] = {name = "Golden Chow-Chow", prices = {["default"] = 47.2, ["Ride"] = 86.63, ["Fly|Ride"] = 141.52, ["Neon"] = 367.54, ["Neon|Ride"] = 363.32, ["Neon|Fly|Ride"] = 384.47, ["Mega|Fly|Ride"] = 1349.87}},
    ["rbxassetid://5721843384"] = {name = "Fossil Egg", prices = {["default"] = 36.75}},
    ["rbxassetid://92775688228060"] = {name = "Papa Moose", prices = {["default"] = 230.99, ["Ride"] = 271.32, ["Fly|Ride"] = 324.23, ["Neon"] = 1115.25, ["Neon|Ride"] = 1253.61, ["Neon|Fly|Ride"] = 918.75, ["Mega|Fly|Ride"] = 5775}},
    ["rbxassetid://12479991588"] = {name = "Frost Unicorn", prices = {["default"] = 633.68, ["Ride"] = 523.68, ["Fly|Ride"] = 551.25, ["Neon|Fly|Ride"] = 2323.72, ["Mega|Fly|Ride"] = 7032.39}},
    ["rbxassetid://9661880325"] = {name = "Zodiac Minion Egg", prices = {["default"] = 6.5}},
    ["rbxassetid://7126719832"] = {name = "Phoenix", prices = {["default"] = 23.63, ["Fly"] = 52.53, ["Ride"] = 32.8, ["Fly|Ride"] = 57.39, ["Neon"] = 211.23, ["Neon|Fly"] = 304.81, ["Neon|Ride"] = 150.94, ["Neon|Fly|Ride"] = 180.08, ["Mega|Ride"] = 853.13, ["Mega|Fly|Ride"] = 721.87}},
    ["rbxassetid://119386690822810"] = {name = "Royal Fairytale Egg", prices = {["default"] = 7.86}},
    ["rbxassetid://4440866299"] = {name = "Crow", prices = {["default"] = 5053.13, ["Fly"] = 5250, ["Fly|Ride"] = 5118.75, ["Neon|Fly|Ride"] = 11418.75, ["Mega|Fly|Ride"] = 39433.32}},
    ["rbxassetid://4797806531"] = {name = "Diamond Unicorn", prices = {["default"] = 6.57, ["Fly"] = 24.61, ["Ride"] = 20.98, ["Fly|Ride"] = 53.48, ["Neon"] = 141.52, ["Neon|Ride"] = 442.32, ["Neon|Fly|Ride"] = 219.93, ["Mega"] = 633.75, ["Mega|Ride"] = 1514.63, ["Mega|Fly|Ride"] = 946.03}},
    ["rbxassetid://88817325500927"] = {name = "Kraken", prices = {["default"] = 13.12, ["Fly"] = 79.22, ["Ride"] = 27.57, ["Fly|Ride"] = 105.63, ["Neon"] = 107.73, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 844.99, ["Mega|Ride"] = 421.45, ["Mega|Fly|Ride"] = 456.68}},
    ["rbxassetid://9490243442"] = {name = "Diamond King Penguin", prices = {["default"] = 141.52, ["Fly"] = 131.25, ["Ride"] = 107.33, ["Fly|Ride"] = 185.9, ["Neon|Ride"] = 518.56, ["Neon|Fly|Ride"] = 577.78}},
    ["rbxassetid://107787284008278"] = {name = "Primal Kaijunior", prices = {["default"] = 8.54, ["Ride"] = 24.94, ["Fly|Ride"] = 141.52, ["Neon"] = 63.38, ["Neon|Ride"] = 281.99, ["Neon|Fly|Ride"] = 304.84, ["Mega"] = 459.38, ["Mega|Fly"] = 564.04, ["Mega|Ride"] = 542.07, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://4506837037"] = {name = "Arctic Reindeer", prices = {["default"] = 1837.5, ["Fly"] = 2471.44, ["Ride"] = 1863.75, ["Fly|Ride"] = 1837.5, ["Neon|Fly|Ride"] = 4331.25, ["Mega|Fly|Ride"] = 10500}},
    ["rbxassetid://4184878149"] = {name = "Bat Dragon", prices = {["default"] = 32381.14, ["Fly"] = 33181.44, ["Ride"] = 30187.5, ["Fly|Ride"] = 24937.5, ["Neon|Ride"] = 65625, ["Neon|Fly|Ride"] = 62998.95, ["Mega"] = 210000, ["Mega|Fly|Ride"] = 213115.65}},
    ["rbxassetid://118641789458122"] = {name = "Gilded Snake", prices = {["default"] = 17.07, ["Ride"] = 52.5, ["Fly|Ride"] = 236.25, ["Neon"] = 183.78, ["Neon|Ride"] = 249.25, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 1468.69, ["Mega|Ride"] = 1050, ["Mega|Fly|Ride"] = 984.38}},
    ["rbxassetid://71844856693163"] = {name = "Purrowl", prices = {["default"] = 2.1, ["Fly"] = 42.26, ["Ride"] = 26.25, ["Fly|Ride"] = 211.23, ["Neon"] = 14.15, ["Neon|Ride"] = 48.55, ["Neon|Fly|Ride"] = 141.56, ["Mega"] = 124.69, ["Mega|Ride"] = 204.92, ["Mega|Fly|Ride"] = 295.32}},
    ["rbxassetid://7195311687"] = {name = "Mythic Egg", prices = {["default"] = 21.87}},
    ["rbxassetid://102330087609546"] = {name = "Fire Mare", prices = {["default"] = 4.56, ["Ride"] = 31.69, ["Fly|Ride"] = 105, ["Neon"] = 46.49, ["Neon|Ride"] = 51.44, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 261.19, ["Mega|Fly"] = 656.25, ["Mega|Ride"] = 328.13, ["Mega|Fly|Ride"] = 385.88}},
    ["rbxassetid://16659215347"] = {name = "Candyfloss Chick", prices = {["default"] = 1056.12, ["Ride"] = 1028.66, ["Fly|Ride"] = 1109.98, ["Neon|Ride"] = 2624.99, ["Neon|Fly|Ride"] = 2598.75, ["Mega|Fly|Ride"] = 12661.04}},
    ["rbxassetid://9281950769"] = {name = "Sugar Glider", prices = {["default"] = 1112.99, ["Ride"] = 1522.85, ["Fly|Ride"] = 1378.13, ["Neon|Fly|Ride"] = 3911.78, ["Mega|Ride"] = 12483.24, ["Mega|Fly|Ride"] = 11812.5}},
    ["rbxassetid://15485137935"] = {name = "Fleur De Ice", prices = {["default"] = 11.81, ["Fly"] = 45.43, ["Ride"] = 27.96, ["Fly|Ride"] = 72.19, ["Neon"] = 73.5, ["Neon|Ride"] = 91.34, ["Neon|Fly|Ride"] = 169.16, ["Mega"] = 488.66, ["Mega|Ride"] = 459.37, ["Mega|Fly|Ride"] = 488.66}},
    ["rbxassetid://6498256269"] = {name = "Ocean Egg", prices = {["default"] = 24.92}},
    ["rbxassetid://8704877940"] = {name = "Lavender Dragon", prices = {["default"] = 62.29, ["Fly"] = 70.75, ["Ride"] = 65.83, ["Fly|Ride"] = 133.29, ["Neon|Ride"] = 301.88, ["Neon|Fly|Ride"] = 395.05, ["Mega"] = 1689.98, ["Mega|Fly|Ride"] = 1674.87}},
    ["rbxassetid://13685038182"] = {name = "Leviathan", prices = {["default"] = 59.06, ["Ride"] = 137, ["Fly|Ride"] = 195.57, ["Neon"] = 450.19, ["Neon|Ride"] = 421.4, ["Neon|Fly|Ride"] = 527.07, ["Mega|Fly|Ride"] = 1949.07}},
    ["rbxassetid://4797806358"] = {name = "Diamond Dragon", prices = {["default"] = 3.92, ["Fly"] = 49.88, ["Ride"] = 23.49, ["Fly|Ride"] = 45.89, ["Neon"] = 39.38, ["Neon|Ride"] = 68.25, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 303.19, ["Mega|Ride"] = 417.22, ["Mega|Fly|Ride"] = 578.85}},
    ["rbxassetid://5862774327"] = {name = "Cerberus", prices = {["default"] = 52.41, ["Fly"] = 76.05, ["Ride"] = 63.95, ["Fly|Ride"] = 120.74, ["Neon|Fly"] = 456.64, ["Neon|Ride"] = 304.81, ["Neon|Fly|Ride"] = 322.55, ["Mega|Fly|Ride"] = 1235.8}},
    ["rbxassetid://74012786571707"] = {name = "Three Blind Mice", prices = {["default"] = 2.1, ["Ride"] = 28.88, ["Neon"] = 34.13, ["Neon|Ride"] = 106.98, ["Neon|Fly|Ride"] = 564.04, ["Mega"] = 128.87, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 732.23}},
    ["rbxassetid://15931348363"] = {name = "Criosphinx", prices = {["default"] = 11.81, ["Fly"] = 42.26, ["Ride"] = 28.46, ["Fly|Ride"] = 95.81, ["Neon"] = 45.94, ["Neon|Ride"] = 103.59, ["Neon|Fly|Ride"] = 139.13, ["Mega"] = 485.88, ["Mega|Fly|Ride"] = 493.27}},
    ["rbxassetid://118278167134251"] = {name = "Influencer Gibbon", prices = {["default"] = 22.29, ["Ride"] = 52.82, ["Fly|Ride"] = 213.94, ["Neon"] = 131.25, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 627.41, ["Mega|Ride"] = 556.65, ["Mega|Fly|Ride"] = 667.55}},
    ["rbxassetid://17059982206"] = {name = "Dimorphodon", prices = {["default"] = 14.12, ["Fly"] = 189.05, ["Ride"] = 40.69, ["Fly|Ride"] = 74.82, ["Neon"] = 63.38, ["Neon|Ride"] = 123.38, ["Neon|Fly|Ride"] = 166.9, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://119212313534429"] = {name = "Giant Panda", prices = {["default"] = 6853.88, ["Ride"] = 4856.25, ["Fly|Ride"] = 4944.19, ["Neon"] = 35204.09, ["Neon|Fly|Ride"] = 26250}},
    ["rbxassetid://6060998707"] = {name = "Frost Fury", prices = {["default"] = 196.88, ["Fly"] = 267.14, ["Ride"] = 262.5, ["Fly|Ride"] = 262.5, ["Neon"] = 656.25, ["Neon|Fly|Ride"] = 656.25, ["Mega|Fly|Ride"] = 1924.47}},
    ["rbxassetid://88882779021298"] = {name = "Kitty Bat", prices = {["default"] = 19.67, ["Fly"] = 53.67, ["Ride"] = 46.49, ["Fly|Ride"] = 122.16, ["Neon"] = 41.99, ["Neon|Fly"] = 126.75, ["Neon|Ride"] = 86.63, ["Neon|Fly|Ride"] = 187.69, ["Mega"] = 408.77, ["Mega|Fly"] = 455.44, ["Mega|Ride"] = 366.51, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://16441372760"] = {name = "Diamond Mahi Mahi", prices = {["default"] = 2.1, ["Ride"] = 19, ["Fly|Ride"] = 61.26, ["Neon"] = 26.25, ["Neon|Fly"] = 152.99, ["Neon|Ride"] = 57.04, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 456.68}},
    ["rbxassetid://3199974169"] = {name = "Royal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://84714602656867"] = {name = "Slimingo", prices = {["default"] = 32.81, ["Fly"] = 120.73, ["Ride"] = 70.76, ["Fly|Ride"] = 133.51, ["Neon"] = 120.41, ["Neon|Fly"] = 304.81, ["Neon|Ride"] = 115.24, ["Neon|Fly|Ride"] = 211.26, ["Mega"] = 320.77, ["Mega|Ride"] = 376.04, ["Mega|Fly|Ride"] = 505.32}},
    ["rbxassetid://3409443710"] = {name = "Giraffe", prices = {["default"] = 15771.83, ["Ride"] = 16744.27, ["Fly|Ride"] = 11799.38, ["Neon|Ride"] = 29912.26, ["Neon|Fly|Ride"] = 23625, ["Mega|Fly|Ride"] = 131250}},
    ["rbxassetid://121215031043780"] = {name = "Velocirooster", prices = {["default"] = 64.32, ["Ride"] = 100.47, ["Fly|Ride"] = 182.44, ["Neon"] = 417.38, ["Neon|Ride"] = 643.13, ["Neon|Fly|Ride"] = 4083.19, ["Mega"] = 2254.02, ["Mega|Fly|Ride"] = 2086.07}},
    ["rbxassetid://5067925034"] = {name = "Ninja Monkey", prices = {["default"] = 35.93, ["Fly"] = 100.09, ["Ride"] = 76.5, ["Fly|Ride"] = 108.92, ["Neon|Fly"] = 456.64, ["Neon|Ride"] = 456.64, ["Neon|Fly|Ride"] = 339.13, ["Mega|Fly|Ride"] = 1500.19}},
    ["rbxassetid://10618035564"] = {name = "Baku", prices = {["default"] = 6.54, ["Ride"] = 21, ["Fly|Ride"] = 75, ["Neon"] = 57.04, ["Neon|Ride"] = 97.18, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 438.36, ["Mega|Ride"] = 341.25, ["Mega|Fly|Ride"] = 390.96}},
    ["rbxassetid://13665641282"] = {name = "Shark Puppy", prices = {["default"] = 525, ["Fly"] = 616.88, ["Ride"] = 525, ["Fly|Ride"] = 703.5, ["Neon"] = 2238.59, ["Neon|Ride"] = 1755.47, ["Neon|Fly|Ride"] = 2036.43, ["Mega|Ride"] = 4724.98, ["Mega|Fly|Ride"] = 5879.71}},
    ["rbxassetid://119447343321908"] = {name = "Tealwood Monster", prices = {["default"] = 4.28, ["Ride"] = 94.5, ["Fly|Ride"] = 78.75, ["Neon"] = 20.56, ["Neon|Ride"] = 102.89, ["Neon|Fly|Ride"] = 211.23, ["Mega"] = 188.73, ["Mega|Ride"] = 189.67, ["Mega|Fly|Ride"] = 257.25}},
    ["rbxassetid://85568505745239"] = {name = "Latte Kitsune", prices = {["default"] = 87.31, ["Fly"] = 131.25, ["Ride"] = 103.68, ["Fly|Ride"] = 144.38, ["Neon"] = 416.07, ["Neon|Ride"] = 464.7, ["Neon|Fly|Ride"] = 393.75, ["Mega|Ride"] = 2006.85, ["Mega|Fly|Ride"] = 1680}},
    ["rbxassetid://3181727727"] = {name = "Griffin", prices = {["default"] = 8.43, ["Fly"] = 15.85, ["Ride"] = 18.23, ["Fly|Ride"] = 33.74, ["Neon|Ride"] = 84.51, ["Neon|Fly|Ride"] = 108.94, ["Mega"] = 2534.97, ["Mega|Fly|Ride"] = 529.76}},
    ["rbxassetid://4822753215"] = {name = "Golden Egg", prices = {["default"] = 5.76}},
    ["rbxassetid://116463571924920"] = {name = "Prismatic Butterfly", prices = {["default"] = 57.75, ["Fly"] = 111.93, ["Ride"] = 65.63, ["Fly|Ride"] = 262.5, ["Neon"] = 329.53, ["Neon|Fly"] = 1689.77, ["Neon|Ride"] = 350.64, ["Neon|Fly|Ride"] = 564.04, ["Mega"] = 1409.03, ["Mega|Ride"] = 1318.19, ["Mega|Fly|Ride"] = 1309.7}},
    ["rbxassetid://8596153183"] = {name = "Chameleon", prices = {["default"] = 12.47, ["Ride"] = 26.72, ["Fly|Ride"] = 99.28, ["Neon"] = 104.56, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 109.65, ["Neon|Fly|Ride"] = 176.88, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 616.85}},
    ["rbxassetid://110774856122162"] = {name = "Gemstone Egg", prices = {["default"] = 13.13}},
    ["rbxassetid://14892649590"] = {name = "Dire Stag", prices = {["default"] = 28.53, ["Fly"] = 209.99, ["Ride"] = 52.18, ["Fly|Ride"] = 432.67, ["Neon"] = 418.97, ["Neon|Ride"] = 289.38, ["Neon|Fly|Ride"] = 333.79, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://106744890070136"] = {name = "Oakee Wizard", prices = {["default"] = 3.91, ["Neon"] = 14.42, ["Neon|Ride"] = 141.52, ["Neon|Fly|Ride"] = 321.57, ["Mega"] = 107.63, ["Mega|Fly|Ride"] = 416.73}},
    ["rbxassetid://9938967576"] = {name = "Chocolate Chow-Chow", prices = {["default"] = 15.85, ["Ride"] = 31.69, ["Fly|Ride"] = 85.32, ["Neon"] = 126.75, ["Neon|Ride"] = 104.87, ["Neon|Fly|Ride"] = 268.3, ["Mega"] = 565.16, ["Mega|Fly|Ride"] = 619.5}},
    ["rbxassetid://9174893483"] = {name = "Mechapup", prices = {["default"] = 493.21, ["Ride"] = 341.25, ["Fly|Ride"] = 420.59, ["Neon"] = 2112.22, ["Neon|Fly|Ride"] = 1380.51, ["Mega|Fly|Ride"] = 8872.35}},
    ["rbxassetid://15292843858"] = {name = "Mecha Meow", prices = {["default"] = 31.49, ["Ride"] = 65.63, ["Fly|Ride"] = 91.34, ["Neon"] = 153.46, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 761.52, ["Mega|Ride"] = 518.34, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://15931200262"] = {name = "Cactus Friend", prices = {["default"] = 31.49, ["Fly"] = 91.88, ["Ride"] = 42.21, ["Fly|Ride"] = 140.44, ["Neon"] = 844.9, ["Neon|Ride"] = 179.58, ["Neon|Fly|Ride"] = 233.92, ["Mega"] = 998.82, ["Mega|Fly|Ride"] = 1161.57}},
    ["rbxassetid://127221459636244"] = {name = "Strawberry Shortcake Ducky", prices = {["default"] = 14.15, ["Fly"] = 105.63, ["Ride"] = 30.83, ["Fly|Ride"] = 113.02, ["Neon"] = 69.57, ["Neon|Fly"] = 105, ["Neon|Ride"] = 141.52, ["Neon|Fly|Ride"] = 210.21, ["Mega"] = 273, ["Mega|Ride"] = 325.5, ["Mega|Fly|Ride"] = 504}},
    ["rbxassetid://4470748644"] = {name = "Frost Dragon", prices = {["default"] = 11287.5, ["Fly"] = 11796.79, ["Ride"] = 9993.38, ["Fly|Ride"] = 8096.82, ["Neon|Fly|Ride"] = 16196.25, ["Mega|Fly|Ride"] = 41998.95}},
    ["rbxassetid://15365667976"] = {name = "Chocolate Chip Bat Dragon", prices = {["default"] = 1473.52, ["Fly"] = 1723.57, ["Ride"] = 1575, ["Fly|Ride"] = 1311.19, ["Neon"] = 7610.73, ["Neon|Fly|Ride"] = 3412.5, ["Mega|Fly|Ride"] = 11812.5}},
    ["rbxassetid://16898343164"] = {name = "Pirate Ghost Capuchin Monkey", prices = {["default"] = 337.97, ["Ride"] = 354.38, ["Fly|Ride"] = 387.6, ["Neon"] = 1689.77, ["Neon|Ride"] = 1210.13, ["Neon|Fly|Ride"] = 2251.61, ["Mega"] = 14437.5, ["Mega|Fly|Ride"] = 6337.4}},
    ["rbxassetid://6404812772"] = {name = "Golden Ladybug", prices = {["default"] = 12.55, ["Fly"] = 25.36, ["Ride"] = 17.14, ["Fly|Ride"] = 44.6, ["Neon"] = 122.52, ["Neon|Ride"] = 84, ["Neon|Fly|Ride"] = 139.44, ["Mega|Ride"] = 475.32, ["Mega|Fly|Ride"] = 456.68}},
    ["rbxassetid://95029455226760"] = {name = "Easter Bunny", prices = {["default"] = 3.94, ["Ride"] = 39.64, ["Neon"] = 13.13, ["Neon|Ride"] = 78.75, ["Mega"] = 139.1, ["Mega|Fly"] = 211.26, ["Mega|Fly|Ride"] = 324.33}},
    ["rbxassetid://5307473113"] = {name = "Kitsune", prices = {["default"] = 26.25, ["Fly"] = 42.68, ["Ride"] = 33.44, ["Fly|Ride"] = 86.63, ["Neon|Ride"] = 135.19, ["Neon|Fly|Ride"] = 144.38, ["Mega|Fly|Ride"] = 760.51}},
    ["rbxassetid://4797806780"] = {name = "Golden Dragon", prices = {["default"] = 2.1, ["Fly"] = 20.56, ["Ride"] = 17.07, ["Fly|Ride"] = 42.77, ["Neon"] = 23.25, ["Neon|Fly"] = 115.5, ["Neon|Ride"] = 45.8, ["Neon|Fly|Ride"] = 91.87, ["Mega"] = 472.5, ["Mega|Fly|Ride"] = 347.09}},
    ["rbxassetid://135649428081307"] = {name = "Sakura Spirit", prices = {["default"] = 276.07, ["Fly"] = 262.49, ["Ride"] = 276.94, ["Fly|Ride"] = 417.18, ["Neon"] = 2283.11, ["Neon|Ride"] = 1712.34, ["Neon|Fly|Ride"] = 918.75, ["Mega|Fly|Ride"] = 4818.54}},
    ["rbxassetid://11109110190"] = {name = "White Amazon", prices = {["default"] = 17.97, ["Fly"] = 45.75, ["Ride"] = 32.51, ["Fly|Ride"] = 78.75, ["Neon"] = 105.63, ["Neon|Ride"] = 130.15, ["Neon|Fly|Ride"] = 157.5, ["Mega|Ride"] = 614.25, ["Mega|Fly|Ride"] = 612.08}},
    ["rbxassetid://9475753542"] = {name = "Golden Albatross", prices = {["default"] = 6.56, ["Fly"] = 28.88, ["Ride"] = 20.14, ["Fly|Ride"] = 57.04, ["Neon"] = 68.51, ["Neon|Fly"] = 113.7, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 493.27, ["Mega|Ride"] = 493.27, ["Mega|Fly|Ride"] = 409.5}},
    ["rbxassetid://12778628831"] = {name = "Emperor Gorilla", prices = {["default"] = 380.63, ["Fly"] = 525, ["Ride"] = 443.58, ["Fly|Ride"] = 465.76, ["Mega|Ride"] = 5653.66, ["Mega|Fly|Ride"] = 6400.94}},
    ["rbxassetid://13672542902"] = {name = "Hot Doggo", prices = {["default"] = 1809.71, ["Ride"] = 1632.75, ["Fly|Ride"] = 1666.88, ["Neon"] = 6089.05, ["Neon|Fly|Ride"] = 3675, ["Mega|Fly|Ride"] = 18308.72}},
    ["rbxassetid://8070897995"] = {name = "Ice Golem", prices = {["default"] = 41.99, ["Fly"] = 66.47, ["Ride"] = 55.13, ["Fly|Ride"] = 70.7, ["Neon"] = 268.27, ["Neon|Ride"] = 271.73, ["Neon|Fly|Ride"] = 281.98, ["Mega|Fly|Ride"] = 987}},
    ["rbxassetid://128225904426926"] = {name = "Rose Dragon", prices = {["default"] = 200.82, ["Fly"] = 223.13, ["Ride"] = 195.57, ["Fly|Ride"] = 252, ["Neon"] = 552.23, ["Neon|Ride"] = 577.5, ["Neon|Fly|Ride"] = 647.27, ["Mega|Ride"] = 2521.23, ["Mega|Fly|Ride"] = 2604.69}},
    ["rbxassetid://13883274830"] = {name = "Pirate Hermit Crab", prices = {["default"] = 21, ["Fly"] = 91.34, ["Ride"] = 45.36, ["Fly|Ride"] = 99.29, ["Neon"] = 394.99, ["Neon|Fly"] = 422.45, ["Neon|Ride"] = 255.59, ["Neon|Fly|Ride"] = 272.52, ["Mega"] = 738.32, ["Mega|Ride"] = 739.37, ["Mega|Fly|Ride"] = 1745.63}},
    ["rbxassetid://95213400890066"] = {name = "Diamond Hummingbird", prices = {["default"] = 124.64, ["Ride"] = 223.91, ["Fly|Ride"] = 304.81, ["Neon"] = 704.44, ["Neon|Fly|Ride"] = 1689.98, ["Mega|Ride"] = 4647.42, ["Mega|Fly|Ride"] = 4788.97}},
    ["rbxassetid://10453528102"] = {name = "Diamond Butterfly", prices = {["default"] = 1443.75, ["Ride"] = 1708.88, ["Fly|Ride"] = 1181.24, ["Neon|Fly|Ride"] = 7040.84, ["Mega|Fly|Ride"] = 29363.22}},
    ["rbxassetid://12778628650"] = {name = "Astronaut Gorilla", prices = {["default"] = 49.09, ["Ride"] = 68.25, ["Fly|Ride"] = 183.75, ["Neon"] = 304.81, ["Neon|Fly|Ride"] = 376.04, ["Mega|Ride"] = 2323.72, ["Mega|Fly|Ride"] = 1218.19}},
    ["rbxassetid://4708551306"] = {name = "Kangaroo", prices = {["default"] = 776.89, ["Fly"] = 787.5, ["Ride"] = 721.88, ["Fly|Ride"] = 799.32, ["Neon|Fly|Ride"] = 1443.75, ["Mega|Fly|Ride"] = 3922.85}},
    ["rbxassetid://9542440966"] = {name = "Capricorn", prices = {["default"] = 31.69, ["Fly"] = 53.67, ["Ride"] = 43.95, ["Fly|Ride"] = 78.75, ["Neon"] = 204.9, ["Neon|Ride"] = 513.45, ["Neon|Fly|Ride"] = 202.13, ["Mega|Fly|Ride"] = 819.65}},
    ["rbxassetid://9678195673"] = {name = "Ancient Dragon", prices = {["default"] = 2.1, ["Fly"] = 25.65, ["Ride"] = 15.83, ["Fly|Ride"] = 43.32, ["Neon"] = 14.44, ["Neon|Fly"] = 107.66, ["Neon|Ride"] = 35.38, ["Neon|Fly|Ride"] = 98.44, ["Mega"] = 156.19, ["Mega|Ride"] = 209.14, ["Mega|Fly|Ride"] = 241.27}},
    ["rbxassetid://132388343771587"] = {name = "Kelp Captain", prices = {["default"] = 31.5, ["Ride"] = 76.06, ["Fly|Ride"] = 244.13, ["Neon"] = 228.33, ["Neon|Ride"] = 252.42, ["Neon|Fly|Ride"] = 306.33, ["Mega"] = 1370.03, ["Mega|Ride"] = 1350.93, ["Mega|Fly|Ride"] = 1372.06}},
    ["rbxassetid://15148532648"] = {name = "Werewolf", prices = {["default"] = 413.44, ["Fly"] = 479.47, ["Ride"] = 422.45, ["Fly|Ride"] = 455.49, ["Neon"] = 1422.75, ["Neon|Ride"] = 1640.63, ["Neon|Fly|Ride"] = 2251.9, ["Mega|Fly|Ride"] = 6089.78}},
    ["rbxassetid://86323568215409"] = {name = "Tortoiseshell Guinea Pig", prices = {["default"] = 420, ["Ride"] = 426.79, ["Fly|Ride"] = 598.19, ["Mega|Fly|Ride"] = 7393.63}},
    ["rbxassetid://5973019152"] = {name = "Robo Dog", prices = {["default"] = 15.73, ["Fly"] = 28.76, ["Ride"] = 21, ["Fly|Ride"] = 44.63, ["Neon|Ride"] = 96.5, ["Neon|Fly|Ride"] = 102.47, ["Mega|Fly|Ride"] = 465.73}},
    ["rbxassetid://7734928470"] = {name = "Halloween Golden Mummy Cat", prices = {["default"] = 6.33, ["Ride"] = 21.14, ["Fly|Ride"] = 57.75, ["Neon"] = 100.34, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 135.21, ["Mega"] = 676.01, ["Mega|Ride"] = 3304.88, ["Mega|Fly|Ride"] = 609.68}},
    ["rbxassetid://137429532189183"] = {name = "Fire Stallion", prices = {["default"] = 3.39, ["Ride"] = 18.27, ["Fly|Ride"] = 152.99, ["Neon"] = 15.61, ["Neon|Fly"] = 304.81, ["Neon|Ride"] = 51.77, ["Neon|Fly|Ride"] = 120.75, ["Mega"] = 106.32, ["Mega|Ride"] = 182.13, ["Mega|Fly|Ride"] = 304.84}},
    ["rbxassetid://7215324578"] = {name = "Axolotl", prices = {["default"] = 36.54, ["Fly"] = 43.42, ["Ride"] = 39.38, ["Fly|Ride"] = 81.3, ["Neon"] = 315, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 236.53, ["Mega|Fly|Ride"] = 745.78}},
    ["rbxassetid://111805565268081"] = {name = "Black Widow", prices = {["default"] = 28.88, ["Ride"] = 105.63, ["Fly|Ride"] = 304.81, ["Neon"] = 281.99, ["Neon|Ride"] = 228.33, ["Neon|Fly|Ride"] = 287.73, ["Mega"] = 1370.03, ["Mega|Ride"] = 1214.69, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://103653773461193"] = {name = "Sunglider", prices = {["default"] = 12.69, ["Fly"] = 39.34, ["Ride"] = 26.25, ["Fly|Ride"] = 74.17, ["Neon"] = 52.53, ["Neon|Fly"] = 92.93, ["Neon|Ride"] = 70.7, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 465.82, ["Mega|Ride"] = 281.93, ["Mega|Fly|Ride"] = 399.9}},
    ["rbxassetid://6498256069"] = {name = "Shark", prices = {["default"] = 27.5, ["Fly"] = 156.32, ["Ride"] = 41.25, ["Fly|Ride"] = 100.95, ["Neon"] = 211.23, ["Neon|Ride"] = 196.35, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 2100, ["Mega|Fly|Ride"] = 1027.41}},
    ["rbxassetid://8663440945"] = {name = "Lunar Gold Tiger", prices = {["default"] = 3.29, ["Fly"] = 47.25, ["Ride"] = 16.84, ["Fly|Ride"] = 57.04, ["Neon"] = 18, ["Neon|Ride"] = 48.6, ["Neon|Fly|Ride"] = 67.61, ["Mega"] = 1689.98, ["Mega|Ride"] = 249.29, ["Mega|Fly|Ride"] = 290.07}},
    ["rbxassetid://94185217299816"] = {name = "Dracula Parrot", prices = {["default"] = 4.56, ["Ride"] = 28.53, ["Fly|Ride"] = 66.15, ["Neon"] = 21, ["Neon|Fly"] = 241.85, ["Neon|Ride"] = 68.25, ["Neon|Fly|Ride"] = 123.38, ["Mega"] = 282.03, ["Mega|Fly"] = 930.56, ["Mega|Ride"] = 170.14, ["Mega|Fly|Ride"] = 282.03}},
    ["rbxassetid://4621220431"] = {name = "Golden Rat", prices = {["default"] = 28.88, ["Fly"] = 170.63, ["Ride"] = 43.1, ["Fly|Ride"] = 103.51, ["Neon"] = 264.03, ["Neon|Ride"] = 224.62, ["Neon|Fly|Ride"] = 226.07, ["Mega|Fly|Ride"] = 983.25}},
    ["rbxassetid://11506045996"] = {name = "Strawberry Shortcake Bat Dragon", prices = {["default"] = 1756.13, ["Fly"] = 2042.52, ["Ride"] = 1496.25, ["Fly|Ride"] = 1638, ["Neon|Ride"] = 6089.04, ["Neon|Fly|Ride"] = 3752.44, ["Mega|Fly|Ride"] = 11383.32}},
    ["rbxassetid://11758583912"] = {name = "Winged Tiger", prices = {["default"] = 393.75, ["Fly"] = 493.21, ["Ride"] = 379.3, ["Fly|Ride"] = 420, ["Neon|Ride"] = 2253.74, ["Neon|Fly|Ride"] = 2112.47, ["Mega|Fly|Ride"] = 7612.5}},
    ["rbxassetid://101160794933271"] = {name = "Matcha Cat", prices = {["default"] = 210, ["Ride"] = 236.24, ["Fly|Ride"] = 309.75, ["Neon"] = 1583.11, ["Neon|Ride"] = 1267.49, ["Mega|Fly|Ride"] = 7391.51}},
    ["rbxassetid://13892790514"] = {name = "Urban Egg", prices = {["default"] = 40.69}},
    ["rbxassetid://13104109574"] = {name = "Spinosaurus", prices = {["default"] = 27.49, ["Ride"] = 47.41, ["Fly|Ride"] = 123.38, ["Neon"] = 359.15, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 380.26, ["Mega"] = 986.53, ["Mega|Fly|Ride"] = 1231.12}},
    ["rbxassetid://4115248712"] = {name = "Shadow Dragon", prices = {["default"] = 31683.05, ["Fly"] = 32812.5, ["Ride"] = 25875.52, ["Fly|Ride"] = 17456.25, ["Neon|Fly|Ride"] = 35043.75, ["Mega|Fly|Ride"] = 108055.5}},
    ["rbxassetid://71457697470071"] = {name = "Arctic Dusk Dragon", prices = {["default"] = 141.52, ["Fly"] = 247.15, ["Ride"] = 157.49, ["Fly|Ride"] = 228.38, ["Neon"] = 624.3, ["Neon|Fly"] = 1075.35, ["Neon|Ride"] = 563.97, ["Neon|Fly|Ride"] = 505.31, ["Mega"] = 6337.4, ["Mega|Ride"] = 6393.47, ["Mega|Fly|Ride"] = 2361.19}},
    ["rbxassetid://8566683457"] = {name = "Giant Gold Scarab", prices = {["default"] = 168, ["Ride"] = 127.14, ["Neon|Fly|Ride"] = 1674.87, ["Mega|Fly|Ride"] = 4445.75}},
    ["rbxassetid://16116063171"] = {name = "Rainbow Dragon", prices = {["default"] = 104.89, ["Fly"] = 195.57, ["Ride"] = 128.86, ["Fly|Ride"] = 249.25, ["Neon"] = 2815.59, ["Neon|Ride"] = 609.6, ["Neon|Fly|Ride"] = 456.68, ["Mega"] = 14083.79, ["Mega|Fly|Ride"] = 3096.19}},
    ["rbxassetid://9938967130"] = {name = "Black Chow-Chow", prices = {["default"] = 12.99, ["Fly"] = 70.76, ["Ride"] = 31.5, ["Fly|Ride"] = 82.21, ["Neon"] = 141.52, ["Neon|Fly"] = 85.32, ["Neon|Ride"] = 80.64, ["Neon|Fly|Ride"] = 150.94, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://116467943923352"] = {name = "Haetae", prices = {["default"] = 3937.39, ["Ride"] = 4263.71, ["Fly|Ride"] = 3543.75, ["Neon|Ride"] = 14082.07, ["Neon|Fly|Ride"] = 9842.44, ["Mega|Fly|Ride"] = 52974.37}},
    ["rbxassetid://6531232495"] = {name = "Peacock", prices = {["default"] = 26.08, ["Fly"] = 49.87, ["Ride"] = 27.46, ["Fly|Ride"] = 45, ["Neon|Ride"] = 281.99, ["Neon|Fly|Ride"] = 189.21, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://12557346746"] = {name = "Naga Dragon", prices = {["default"] = 27.49, ["Fly"] = 91.88, ["Ride"] = 42.26, ["Fly|Ride"] = 84.5, ["Neon"] = 118.13, ["Neon|Ride"] = 211.23, ["Neon|Fly|Ride"] = 236.25, ["Mega"] = 1370.03, ["Mega|Ride"] = 2816.99, ["Mega|Fly|Ride"] = 1027.71}},
    ["rbxassetid://127697654557674"] = {name = "Candicorn", prices = {["default"] = 661.49, ["Ride"] = 677.25, ["Fly|Ride"] = 779.63, ["Neon"] = 2047.8, ["Neon|Ride"] = 1526.32, ["Neon|Fly|Ride"] = 1764, ["Mega|Ride"] = 6336.35, ["Mega|Fly|Ride"] = 5223.75}},
    ["rbxassetid://4281674580"] = {name = "King Bee", prices = {["default"] = 13.12, ["Fly"] = 24.94, ["Ride"] = 22.23, ["Fly|Ride"] = 47.23, ["Neon"] = 126.75, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 97.18, ["Neon|Fly|Ride"] = 131.25, ["Mega|Fly|Ride"] = 479.55}},
    ["rbxassetid://17822543288"] = {name = "Blue Betta Fish", prices = {["default"] = 14.41, ["Ride"] = 38.04, ["Fly|Ride"] = 137.31, ["Neon"] = 85.63, ["Neon|Ride"] = 79.22, ["Neon|Fly|Ride"] = 704.52, ["Mega"] = 564.04}},
    ["rbxassetid://102300026415493"] = {name = "Moose Calf", prices = {["default"] = 78.75, ["Ride"] = 97.18, ["Fly|Ride"] = 249.38, ["Neon"] = 623.12, ["Neon|Ride"] = 560.44, ["Neon|Fly|Ride"] = 629.53, ["Mega|Fly|Ride"] = 2139.94}},
    ["rbxassetid://78419574214060"] = {name = "Christmas Spirit", prices = {["default"] = 10.49, ["Fly"] = 84.5, ["Ride"] = 35.4, ["Fly|Ride"] = 89.72, ["Neon"] = 38.04, ["Neon|Fly"] = 84.48, ["Neon|Ride"] = 57.18, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 164.07, ["Mega|Fly"] = 560.87, ["Mega|Ride"] = 187.69, ["Mega|Fly|Ride"] = 317.63}},
    ["rbxassetid://130642623661179"] = {name = "Cryptid", prices = {["default"] = 4646.85, ["Ride"] = 3658.23, ["Fly|Ride"] = 3609.38, ["Neon"] = 10198.62, ["Neon|Ride"] = 10198.61, ["Neon|Fly|Ride"] = 7838.25, ["Mega"] = 63373.84, ["Mega|Fly|Ride"] = 25200}},
    ["rbxassetid://101130894252942"] = {name = "Peach Owl", prices = {["default"] = 38.04, ["Fly"] = 89.25, ["Ride"] = 57.75, ["Fly|Ride"] = 126.75, ["Neon"] = 196.88, ["Neon|Ride"] = 350.47, ["Neon|Fly|Ride"] = 330.02, ["Mega|Fly|Ride"] = 986.53}},
    ["rbxassetid://4440866649"] = {name = "Owl", prices = {["default"] = 6825, ["Ride"] = 6365.63, ["Fly|Ride"] = 6193.69, ["Neon|Fly|Ride"] = 14436.19, ["Mega|Fly|Ride"] = 50728.13}},
    ["rbxassetid://6836687169"] = {name = "Golden Griffin", prices = {["default"] = 2.1, ["Fly"] = 18.9, ["Ride"] = 13.13, ["Fly|Ride"] = 36.75, ["Neon"] = 15.74, ["Neon|Fly"] = 114.19, ["Neon|Ride"] = 30.83, ["Neon|Fly|Ride"] = 93.19, ["Mega"] = 262.5, ["Mega|Fly|Ride"] = 387.65}},
    ["rbxassetid://76198828333546"] = {name = "Hippogriff", prices = {["default"] = 17.12, ["Fly"] = 26.23, ["Ride"] = 27.18, ["Fly|Ride"] = 52.45, ["Neon"] = 122.52, ["Neon|Fly"] = 281.71, ["Neon|Ride"] = 141.52, ["Neon|Fly|Ride"] = 153.57, ["Mega|Ride"] = 1201.61, ["Mega|Fly|Ride"] = 624.75}},
    ["rbxassetid://112567270488274"] = {name = "Crystal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://10695038557"] = {name = "Maneki-Neko", prices = {["default"] = 10.48, ["Ride"] = 27.36, ["Fly|Ride"] = 131.25, ["Neon"] = 99.29, ["Neon|Ride"] = 83.45, ["Neon|Fly|Ride"] = 262.61, ["Mega"] = 1050, ["Mega|Ride"] = 564.04, ["Mega|Fly|Ride"] = 775.28}},
    ["rbxassetid://16911441596"] = {name = "Royal Capuchin Monkey", prices = {["default"] = 36.94, ["Fly"] = 112.27, ["Ride"] = 44.63, ["Fly|Ride"] = 99.75, ["Neon"] = 170.63, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 264.08, ["Mega"] = 2047.5, ["Mega|Ride"] = 1092.16, ["Mega|Fly|Ride"] = 1092.16}},
    ["rbxassetid://6963387165"] = {name = "Cobra", prices = {["default"] = 11.8, ["Fly"] = 28.53, ["Ride"] = 19.69, ["Fly|Ride"] = 38.04, ["Neon"] = 84.5, ["Neon|Ride"] = 152.99, ["Neon|Fly|Ride"] = 105, ["Mega"] = 1128.07, ["Mega|Fly|Ride"] = 631.64}},
    ["rbxassetid://3409444171"] = {name = "Safari Egg", prices = {["default"] = 8888.24}},
    ["rbxassetid://3743740864"] = {name = "Jungle Egg", prices = {["default"] = 4219.19}},
    ["rbxassetid://10321884333"] = {name = "Japan Egg", prices = {["default"] = 12.86}},
    ["rbxassetid://11109117895"] = {name = "Diamond Amazon", prices = {["default"] = 262.5, ["Fly"] = 304.81, ["Ride"] = 289.96, ["Fly|Ride"] = 288.75, ["Neon|Fly|Ride"] = 1803.88, ["Mega|Fly|Ride"] = 8309.39}},
    ["rbxassetid://102144672439627"] = {name = "Berry Cool Cube", prices = {["default"] = 17.1, ["Fly"] = 97.18, ["Ride"] = 34.27, ["Fly|Ride"] = 304.81, ["Neon"] = 94.5, ["Neon|Ride"] = 91.34, ["Neon|Fly|Ride"] = 227.22, ["Mega"] = 393.75, ["Mega|Ride"] = 288.75, ["Mega|Fly|Ride"] = 627.95}},
    ["rbxassetid://17183502626"] = {name = "Garden Egg", prices = {["default"] = 7.87}},
    ["rbxassetid://16722909609"] = {name = "Striped Eggy", prices = {["default"] = 6.24, ["Ride"] = 26.24, ["Neon"] = 141.52, ["Neon|Ride"] = 249.38, ["Mega"] = 704.52, ["Mega|Fly"] = 834.44, ["Mega|Ride"] = 760.51, ["Mega|Fly|Ride"] = 775.28}},
    ["rbxassetid://4440866155"] = {name = "Farm Egg", prices = {["default"] = 2388.75}},
    ["rbxassetid://88361277330582"] = {name = "Naughty Mistletroll", prices = {["default"] = 104.56, ["Ride"] = 112.88, ["Fly|Ride"] = 210.17, ["Neon"] = 423.51, ["Neon|Ride"] = 417.18, ["Mega|Fly|Ride"] = 1609.72}},
    ["rbxassetid://12778919221"] = {name = "Yule Log Dog", prices = {["default"] = 34.97, ["Ride"] = 79.22, ["Fly|Ride"] = 215.46, ["Neon"] = 324.09, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 422.5, ["Mega|Ride"] = 2816.99, ["Mega|Fly|Ride"] = 891.45}},
    ["rbxassetid://13104112588"] = {name = "Owlbear", prices = {["default"] = 157.5, ["Fly"] = 281.99, ["Ride"] = 187.69, ["Fly|Ride"] = 384.44, ["Neon"] = 1267.13, ["Neon|Ride"] = 915.66, ["Neon|Fly|Ride"] = 1056.24, ["Mega|Fly|Ride"] = 4220.72}},
    ["rbxassetid://11192035130"] = {name = "Undead Jousting Horse", prices = {["default"] = 866.25, ["Fly"] = 2534.66, ["Ride"] = 846.55, ["Fly|Ride"] = 813.74, ["Neon|Ride"] = 4928.84, ["Neon|Fly|Ride"] = 4593.75, ["Mega|Fly|Ride"] = 18308.72}},
    ["rbxassetid://106575933009346"] = {name = "Fairytale Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://96044273915258"] = {name = "Endangered Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://129993159377616"] = {name = "Peahen", prices = {["default"] = 15.99, ["Fly"] = 145.69, ["Ride"] = 32.82, ["Fly|Ride"] = 84.5, ["Neon"] = 99.17, ["Neon|Ride"] = 204.75, ["Neon|Fly|Ride"] = 230.28, ["Mega"] = 913.36, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://12732812236"] = {name = "Tio De Nadal", prices = {["default"] = 296.67, ["Ride"] = 452.82, ["Fly|Ride"] = 950.51, ["Neon|Ride"] = 2492.41, ["Neon|Fly|Ride"] = 2394.5}},
    ["rbxassetid://13936755787"] = {name = "Wrapped Doll", prices = {["default"] = 32.69}},
    ["rbxassetid://136441478335419"] = {name = "Emberlight", prices = {["default"] = 10.49, ["Ride"] = 28.88, ["Fly|Ride"] = 100.47, ["Neon"] = 67.6, ["Neon|Ride"] = 113.03, ["Neon|Fly|Ride"] = 211.26, ["Mega"] = 327.8, ["Mega|Ride"] = 362.25, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://17120184484"] = {name = "Rosy Maple Moth", prices = {["default"] = 9.17, ["Fly"] = 69.71, ["Ride"] = 28.53, ["Fly|Ride"] = 55.69, ["Neon"] = 36.75, ["Neon|Ride"] = 80.07, ["Neon|Fly|Ride"] = 108.94, ["Mega"] = 374.49, ["Mega|Ride"] = 721.88, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://15932251755"] = {name = "Royal Desert Egg", prices = {["default"] = 57.86}},
    ["rbxassetid://8143039289"] = {name = "Golden Walrus", prices = {["default"] = 14.44, ["Fly"] = 30.83, ["Ride"] = 30.19, ["Fly|Ride"] = 62.32, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 254.63, ["Mega"] = 796.42, ["Mega|Ride"] = 1195.66}},
    ["rbxassetid://12187391973"] = {name = "Firefly", prices = {["default"] = 27.57, ["Fly"] = 57.75, ["Ride"] = 46.49, ["Fly|Ride"] = 57.04, ["Neon"] = 145.69, ["Neon|Fly"] = 237.45, ["Neon|Ride"] = 230.25, ["Neon|Fly|Ride"] = 171.13}},
    ["rbxassetid://3743647944"] = {name = "Parrot", prices = {["default"] = 6300, ["Fly"] = 6450.94, ["Ride"] = 5511.18, ["Fly|Ride"] = 5558.44, ["Neon|Ride"] = 14082.07, ["Neon|Fly|Ride"] = 9776.82, ["Mega|Fly|Ride"] = 32578.1}},
    ["rbxassetid://128454622445076"] = {name = "Dimension Drifter", prices = {["default"] = 7.87, ["Fly"] = 42.15, ["Ride"] = 30.64, ["Fly|Ride"] = 80.46, ["Neon"] = 49.65, ["Neon|Fly"] = 134.72, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 378.15, ["Mega"] = 304.84, ["Mega|Ride"] = 311.6, ["Mega|Fly|Ride"] = 430.5}},
    ["rbxassetid://15931761708"] = {name = "Desert Egg", prices = {["default"] = 18.04}},
    ["rbxassetid://17747001377"] = {name = "Majestic Pony", prices = {["default"] = 126.74, ["Ride"] = 105, ["Fly|Ride"] = 249.37, ["Neon"] = 456.64, ["Neon|Ride"] = 422.45, ["Neon|Fly|Ride"] = 547.32, ["Mega|Fly|Ride"] = 2283.39}},
    ["rbxassetid://94487786469241"] = {name = "Vanilla Penguin", prices = {["default"] = 39.38, ["Fly"] = 99.75, ["Ride"] = 84.73, ["Fly|Ride"] = 276.94, ["Neon"] = 233.07, ["Neon|Ride"] = 284.95, ["Neon|Fly|Ride"] = 316.88, ["Mega|Ride"] = 1050.36, ["Mega|Fly|Ride"] = 1220.63}},
    ["rbxassetid://6498256211"] = {name = "Octopus", prices = {["default"] = 22.01, ["Fly"] = 70.88, ["Ride"] = 27.56, ["Fly|Ride"] = 66.94, ["Neon"] = 152.99, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 590.63, ["Mega|Ride"] = 686.57, ["Mega|Fly|Ride"] = 585.53}},
    ["rbxassetid://110654583245787"] = {name = "Sea Turtle", prices = {["default"] = 3.91, ["Fly"] = 59.06, ["Ride"] = 23.61, ["Fly|Ride"] = 100.33, ["Neon"] = 14.76, ["Neon|Ride"] = 46.4, ["Neon|Fly|Ride"] = 103.69, ["Mega"] = 213.51, ["Mega|Fly"] = 918.75, ["Mega|Ride"] = 313.15, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://8596147681"] = {name = "Squid", prices = {["default"] = 10.39, ["Ride"] = 27.34, ["Fly|Ride"] = 110.92, ["Neon"] = 63, ["Neon|Ride"] = 78.96, ["Neon|Fly|Ride"] = 175.23, ["Mega|Ride"] = 388.19, ["Mega|Fly|Ride"] = 482.48}},
    ["rbxassetid://9226723356"] = {name = "Winged Horse", prices = {["default"] = 23.25, ["Fly"] = 27.15, ["Ride"] = 24.9, ["Fly|Ride"] = 52.45, ["Neon"] = 170.61, ["Neon|Fly"] = 212.63, ["Neon|Ride"] = 89.34, ["Neon|Fly|Ride"] = 156.32, ["Mega|Fly|Ride"] = 523.21}},
    ["rbxassetid://4733386633"] = {name = "Aussie Egg", prices = {["default"] = 252}},
    ["rbxassetid://121951206021245"] = {name = "Kiwi Kiwi", prices = {["default"] = 12.69, ["Ride"] = 108.94, ["Neon"] = 118.13, ["Mega"] = 507.01, ["Mega|Ride"] = 564.04, ["Mega|Fly|Ride"] = 1055.19}},
    ["rbxassetid://9602676771"] = {name = "Diamond Albatross", prices = {["default"] = 105, ["Ride"] = 128.63, ["Fly|Ride"] = 162.65, ["Mega|Fly|Ride"] = 6901.42}},
    ["rbxassetid://79965389436178"] = {name = "Sushi Penguin", prices = {["default"] = 32.8, ["Ride"] = 82.29, ["Fly|Ride"] = 233.4, ["Neon"] = 465.94, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 3150, ["Mega"] = 979.58, ["Mega|Ride"] = 941.84, ["Mega|Fly|Ride"] = 1392.13}},
    ["rbxassetid://126930507653265"] = {name = "Grim Dragon", prices = {["default"] = 564.38, ["Fly"] = 610.32, ["Ride"] = 497.44, ["Fly|Ride"] = 525, ["Neon|Ride"] = 2100, ["Neon|Fly|Ride"] = 2331.11, ["Mega|Fly|Ride"] = 5250}},
    ["rbxassetid://87328715505907"] = {name = "Silverback Gorilla", prices = {["default"] = 210, ["Ride"] = 210.17, ["Fly|Ride"] = 276.94, ["Neon"] = 918.75, ["Neon|Ride"] = 950.25, ["Neon|Fly|Ride"] = 1029.81, ["Mega"] = 2957.46, ["Mega|Fly|Ride"] = 2943.72}},
    ["rbxassetid://12733311267"] = {name = "Fool Egg", prices = {["default"] = 65.62}},
    ["rbxassetid://139472202653768"] = {name = "Admin Abuse Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://8938702589"] = {name = "Hawk", prices = {["default"] = 7.85, ["Fly"] = 28.53, ["Ride"] = 22.61, ["Fly|Ride"] = 82.4, ["Neon"] = 99.75, ["Neon|Ride"] = 84.58, ["Neon|Fly|Ride"] = 111.57, ["Mega|Ride"] = 422.5, ["Mega|Fly|Ride"] = 461.58}},
    ["rbxassetid://8938703243"] = {name = "Fallow Deer", prices = {["default"] = 393.75, ["Ride"] = 459.41, ["Fly|Ride"] = 656.25, ["Neon|Ride"] = 1338.1, ["Neon|Fly|Ride"] = 1229.46, ["Mega|Fly|Ride"] = 4003.13}},
    ["rbxassetid://4822753124"] = {name = "Diamond Egg", prices = {["default"] = 16.31}},
    ["rbxassetid://114823420678686"] = {name = "Dragonfruit Fox", prices = {["default"] = 60.21, ["Fly"] = 590.63, ["Ride"] = 106.41, ["Fly|Ride"] = 190.14, ["Neon"] = 372.16, ["Neon|Fly"] = 1338.1, ["Neon|Ride"] = 458.07, ["Neon|Fly|Ride"] = 534.19, ["Mega"] = 1712.54, ["Mega|Ride"] = 2200.14, ["Mega|Fly|Ride"] = 1758.75}},
    ["rbxassetid://102844319137806"] = {name = "Pineapple Owl", prices = {["default"] = 147.91, ["Fly"] = 342.48, ["Ride"] = 166.68, ["Fly|Ride"] = 255.29, ["Neon"] = 843.84, ["Neon|Ride"] = 894.54, ["Neon|Fly|Ride"] = 1125.87, ["Mega|Ride"] = 2507.5}},
    ["rbxassetid://82296650763619"] = {name = "Angus Bull", prices = {["default"] = 3.94, ["Fly"] = 61.66, ["Ride"] = 24.92, ["Fly|Ride"] = 68.25, ["Neon"] = 26.24, ["Neon|Ride"] = 70.75, ["Mega"] = 190.14, ["Mega|Ride"] = 211.58, ["Mega|Fly|Ride"] = 269.07}},
    ["rbxassetid://12917347755"] = {name = "Sunrise Duckling", prices = {["default"] = 10.49, ["Fly"] = 42.26, ["Ride"] = 31.5, ["Fly|Ride"] = 77.44, ["Neon"] = 105.63, ["Neon|Ride"] = 84.5, ["Neon|Fly|Ride"] = 123.48}},
    ["rbxassetid://139217275750567"] = {name = "Winter Buck", prices = {["default"] = 11.8, ["Ride"] = 24.92, ["Fly|Ride"] = 84, ["Neon"] = 64.32, ["Neon|Ride"] = 90.04, ["Neon|Fly|Ride"] = 183.81, ["Mega"] = 253.52, ["Mega|Ride"] = 325.5, ["Mega|Fly|Ride"] = 636.91}},
    ["rbxassetid://114331718573822"] = {name = "Mochi Meow", prices = {["default"] = 3.91, ["Fly"] = 337.46, ["Ride"] = 37.37, ["Fly|Ride"] = 89.1, ["Neon"] = 23.6, ["Neon|Ride"] = 52.79, ["Neon|Fly|Ride"] = 118.69, ["Mega"] = 167.35, ["Mega|Fly"] = 274.93, ["Mega|Ride"] = 141.26, ["Mega|Fly|Ride"] = 325.5}},
    ["rbxassetid://112560568221286"] = {name = "Strawberry Penguin", prices = {["default"] = 261.71, ["Fly"] = 422.45, ["Ride"] = 314.99, ["Fly|Ride"] = 411.04, ["Neon"] = 1687.66, ["Neon|Ride"] = 1589.44, ["Neon|Fly|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 5480.12}},
    ["rbxassetid://116818749091454"] = {name = "Dango Penguins", prices = {["default"] = 42.26, ["Fly"] = 147.87, ["Ride"] = 89.65, ["Fly|Ride"] = 180.54, ["Neon"] = 328.13, ["Neon|Fly"] = 522.79, ["Neon|Ride"] = 511.88, ["Neon|Fly|Ride"] = 544.69, ["Mega"] = 1443.74, ["Mega|Ride"] = 1181.25, ["Mega|Fly|Ride"] = 1474.51}},
    ["rbxassetid://12480100169"] = {name = "Tree Kangaroo", prices = {["default"] = 57.75, ["Fly"] = 141.52, ["Ride"] = 70.86, ["Fly|Ride"] = 141.52, ["Neon|Ride"] = 340.71, ["Neon|Fly|Ride"] = 348.53, ["Mega|Fly|Ride"] = 1365.1}},
    ["rbxassetid://75106733244906"] = {name = "Golden Hummingbird", prices = {["default"] = 18.38, ["Fly"] = 65.63, ["Ride"] = 55.49, ["Fly|Ride"] = 204.9, ["Neon"] = 505.89, ["Neon|Ride"] = 579.92, ["Mega|Fly|Ride"] = 685.02}},
    ["rbxassetid://76354526914534"] = {name = "Frostclaw", prices = {["default"] = 15.74, ["Ride"] = 32.82, ["Fly|Ride"] = 105.63, ["Neon"] = 76.63, ["Neon|Ride"] = 91.34, ["Neon|Fly|Ride"] = 169.01, ["Mega"] = 311.07, ["Mega|Ride"] = 341.25, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://121712578077668"] = {name = "Blue Whale", prices = {["default"] = 2.63, ["Fly"] = 28.53, ["Ride"] = 18.26, ["Fly|Ride"] = 133.09, ["Neon"] = 15.74, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 111.57, ["Mega"] = 112.86, ["Mega|Ride"] = 126.55, ["Mega|Fly|Ride"] = 480.62}},
    ["rbxassetid://76035105070441"] = {name = "Fairy Bat Dragon", prices = {["default"] = 797.1, ["Fly"] = 976.04, ["Ride"] = 830.29, ["Fly|Ride"] = 874.84, ["Neon"] = 2816.64, ["Neon|Ride"] = 2781.79, ["Neon|Fly|Ride"] = 2231.25, ["Mega"] = 8731.88, ["Mega|Fly|Ride"] = 6562.5}},
    ["rbxassetid://105346917979221"] = {name = "Aurora Fox", prices = {["default"] = 156.32, ["Fly"] = 304.81, ["Ride"] = 157.5, ["Fly|Ride"] = 242.03, ["Neon"] = 775.19, ["Neon|Ride"] = 1522.84, ["Neon|Fly|Ride"] = 589.58, ["Mega"] = 10562.31, ["Mega|Ride"] = 2648.73, ["Mega|Fly|Ride"] = 2691.28}},
    ["rbxassetid://120475294381736"] = {name = "Glormy Hound", prices = {["default"] = 66.93, ["Fly"] = 152.99, ["Ride"] = 91.88, ["Fly|Ride"] = 107.33, ["Neon"] = 286.22, ["Neon|Ride"] = 312.8, ["Neon|Fly|Ride"] = 498.93, ["Mega"] = 1312.5, ["Mega|Ride"] = 1430.15, ["Mega|Fly|Ride"] = 1235.52}},
    ["rbxassetid://15570696642"] = {name = "Glacier Kitsune", prices = {["default"] = 138.37, ["Fly"] = 196.88, ["Ride"] = 131.25, ["Fly|Ride"] = 201.73, ["Neon"] = 760.4, ["Neon|Ride"] = 913.24, ["Neon|Fly|Ride"] = 688.68, ["Mega"] = 10562.31, ["Mega|Fly|Ride"] = 3714.38}},
    ["rbxassetid://16548792521"] = {name = "Golden Hamster", prices = {["default"] = 23.63, ["Ride"] = 28.88, ["Fly|Ride"] = 68.25, ["Neon"] = 157.5, ["Neon|Ride"] = 142.58, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 535.53, ["Mega|Ride"] = 685.02, ["Mega|Fly|Ride"] = 686.57}},
    ["rbxassetid://12935498875"] = {name = "Field Mouse", prices = {["default"] = 312.62, ["Ride"] = 350.86, ["Fly|Ride"] = 417.18, ["Neon"] = 1056.12, ["Neon|Ride"] = 1037.11, ["Neon|Fly|Ride"] = 1043.57, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 4566.77}},
    ["rbxassetid://16548793509"] = {name = "Diamond Hamster", prices = {["default"] = 97.13, ["Ride"] = 141.52, ["Neon|Ride"] = 506.94, ["Mega|Fly|Ride"] = 3329.19}},
    ["rbxassetid://78823655016197"] = {name = "Jekyll Hydra", prices = {["default"] = 1115.63, ["Ride"] = 984.38, ["Fly|Ride"] = 1147.53, ["Neon"] = 13125, ["Neon|Fly|Ride"] = 3638.39, ["Mega"] = 50699.07, ["Mega|Fly|Ride"] = 14437.5}},
    ["rbxassetid://96735424372947"] = {name = "Glormy Dolphin", prices = {["default"] = 15.74, ["Fly"] = 68.51, ["Ride"] = 21.14, ["Fly|Ride"] = 70.76, ["Neon"] = 45.94, ["Neon|Fly"] = 183.81, ["Neon|Ride"] = 59.06, ["Neon|Fly|Ride"] = 150.94, ["Mega"] = 295.76, ["Mega|Ride"] = 292.69, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://16898331554"] = {name = "Princess Capuchin Monkey", prices = {["default"] = 49.88, ["Fly"] = 141.52, ["Ride"] = 62.32, ["Fly|Ride"] = 196.88, ["Neon"] = 198.19, ["Neon|Ride"] = 316.89, ["Neon|Fly|Ride"] = 393.75, ["Mega|Fly|Ride"] = 1391.24}},
    ["rbxassetid://4315743450"] = {name = "Queen Bee", prices = {["default"] = 76.59, ["Fly"] = 76.13, ["Ride"] = 70.76, ["Fly|Ride"] = 78.73, ["Neon|Ride"] = 410.81, ["Neon|Fly|Ride"] = 371.86, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://5067924789"] = {name = "Monkey King", prices = {["default"] = 1575, ["Ride"] = 1218.05, ["Fly|Ride"] = 1047.37, ["Neon|Fly|Ride"] = 4224.93, ["Mega|Fly|Ride"] = 15750}},
    ["rbxassetid://10284283561"] = {name = "Black-Chested Pheasant", prices = {["default"] = 336.77, ["Fly"] = 528.06, ["Ride"] = 560.81, ["Fly|Ride"] = 527.63, ["Neon|Ride"] = 1408.86, ["Neon|Fly|Ride"] = 1260, ["Mega|Fly|Ride"] = 7886.89}},
    ["rbxassetid://15504845135"] = {name = "Candy Hare", prices = {["default"] = 111.56, ["Ride"] = 143.07, ["Fly|Ride"] = 196.88, ["Neon"] = 607.32, ["Neon|Ride"] = 456.75, ["Neon|Fly|Ride"] = 590.63, ["Mega"] = 4224.93, ["Mega|Ride"] = 4224.93, ["Mega|Fly|Ride"] = 1892.04}},
    ["rbxassetid://11758575657"] = {name = "Lunar Moon Bear", prices = {["default"] = 5.24, ["Fly"] = 45.94, ["Ride"] = 19.15, ["Fly|Ride"] = 66.94, ["Neon"] = 69.29, ["Neon|Ride"] = 91.34, ["Neon|Fly|Ride"] = 99.75, ["Mega"] = 656.25, ["Mega|Ride"] = 577.78, ["Mega|Fly|Ride"] = 536.61}},
    ["rbxassetid://10318105392"] = {name = "Green Butterfly", prices = {["default"] = 41.99, ["Fly"] = 48.57, ["Ride"] = 45.76, ["Fly|Ride"] = 65.47, ["Neon"] = 105.63, ["Neon|Fly"] = 223.91, ["Neon|Ride"] = 203.86, ["Neon|Fly|Ride"] = 189.06, ["Mega"] = 2077.69, ["Mega|Ride"] = 1267.49, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://84813815094145"] = {name = "Mermicorn", prices = {["default"] = 1161.57, ["Ride"] = 1168.13, ["Fly|Ride"] = 1170.75, ["Neon"] = 4928.84, ["Neon|Fly|Ride"] = 3937.5, ["Mega|Fly|Ride"] = 14083.79}},
    ["rbxassetid://4507163112"] = {name = "Christmas Egg", prices = {["default"] = 741.56}},
    ["rbxassetid://14689005829"] = {name = "Blazing Lion", prices = {["default"] = 4659.38, ["Ride"] = 5457.95, ["Fly|Ride"] = 3957.77, ["Neon|Ride"] = 30268.93, ["Neon|Fly|Ride"] = 14831.25, ["Mega|Fly|Ride"] = 90132.38}},
    ["rbxassetid://123647431892215"] = {name = "Hero Gibbon", prices = {["default"] = 141.74, ["Fly"] = 210.61, ["Ride"] = 422.45, ["Fly|Ride"] = 278.82, ["Neon"] = 422.45, ["Neon|Ride"] = 1218.05, ["Neon|Fly|Ride"] = 708.75, ["Mega"] = 6337.4, ["Mega|Ride"] = 3366.22, ["Mega|Fly|Ride"] = 3422.81}},
    ["rbxassetid://106457467498193"] = {name = "Scorching Kaijunior", prices = {["default"] = 78.67, ["Ride"] = 105, ["Fly|Ride"] = 91.88, ["Neon"] = 510.12, ["Neon|Ride"] = 420.34, ["Neon|Fly|Ride"] = 514.5, ["Mega|Ride"] = 1901.23, ["Mega|Fly|Ride"] = 2283.39}},
    ["rbxassetid://10926054030"] = {name = "Chimera", prices = {["default"] = 8.65, ["Fly"] = 45.68, ["Ride"] = 27.55, ["Fly|Ride"] = 57.83, ["Neon"] = 57.04, ["Neon|Ride"] = 88.2, ["Neon|Fly|Ride"] = 143.21, ["Mega"] = 378, ["Mega|Ride"] = 452.08, ["Mega|Fly|Ride"] = 577.78}},
    ["rbxassetid://9490242683"] = {name = "Golden King Penguin", prices = {["default"] = 15.63, ["Fly"] = 20.56, ["Ride"] = 26.64, ["Fly|Ride"] = 57.04, ["Neon"] = 65.49, ["Neon|Ride"] = 143.64, ["Neon|Fly|Ride"] = 281.98, ["Mega"] = 1312.5, ["Mega|Ride"] = 564.04, ["Mega|Fly|Ride"] = 974.97}},
    ["rbxassetid://17119623510"] = {name = "Mushroom Friend", prices = {["default"] = 13.09, ["Fly"] = 141.52, ["Ride"] = 24.83, ["Fly|Ride"] = 72.12, ["Neon"] = 107.62, ["Neon|Ride"] = 95.82, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 844.99, ["Mega|Ride"] = 593.61, ["Mega|Fly|Ride"] = 883.03}},
    ["rbxassetid://17174656536"] = {name = "Golden Tortoise Beetle", prices = {["default"] = 3.91, ["Fly"] = 39.38, ["Ride"] = 18.27, ["Fly|Ride"] = 59.06, ["Neon"] = 20.71, ["Neon|Ride"] = 38.29, ["Neon|Fly|Ride"] = 125.71, ["Mega"] = 304.21, ["Mega|Ride"] = 247.17, ["Mega|Fly|Ride"] = 330.74}},
    ["rbxassetid://84310117840681"] = {name = "Super Saru", prices = {["default"] = 28.53, ["Ride"] = 49.65, ["Fly|Ride"] = 152.98, ["Neon"] = 87.71, ["Neon|Ride"] = 408.19, ["Neon|Fly|Ride"] = 203.44, ["Mega"] = 525, ["Mega|Ride"] = 643.13, ["Mega|Fly|Ride"] = 725.65}},
    ["rbxassetid://77177643028234"] = {name = "Phantom Dragon", prices = {["default"] = 156.32, ["Fly"] = 233.63, ["Ride"] = 249.38, ["Fly|Ride"] = 354.38, ["Neon"] = 819.55, ["Neon|Fly"] = 616.88, ["Neon|Ride"] = 656.24, ["Neon|Fly|Ride"] = 757.32, ["Mega"] = 6562.5, ["Mega|Ride"] = 3522.54, ["Mega|Fly|Ride"] = 2816.99}},
    ["rbxassetid://6245080265"] = {name = "Metal Ox", prices = {["default"] = 2.1, ["Fly"] = 18.38, ["Ride"] = 15.31, ["Fly|Ride"] = 35.44, ["Neon"] = 13.13, ["Neon|Fly"] = 42.26, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 56.11, ["Mega"] = 844.99, ["Mega|Ride"] = 527.07, ["Mega|Fly|Ride"] = 267.75}},
    ["rbxassetid://3181728194"] = {name = "Unicorn", prices = {["default"] = 36.74, ["Fly"] = 82.69, ["Ride"] = 74.82, ["Fly|Ride"] = 137.82, ["Neon"] = 157.49, ["Neon|Fly"] = 321.07, ["Neon|Ride"] = 216.34, ["Neon|Fly|Ride"] = 318.13, ["Mega"] = 1036.18, ["Mega|Ride"] = 844.99, ["Mega|Fly|Ride"] = 654.94}},
    ["rbxassetid://4708551322"] = {name = "Turtle", prices = {["default"] = 1126.88, ["Fly"] = 1010.63, ["Ride"] = 942.38, ["Fly|Ride"] = 981.75, ["Neon|Fly|Ride"] = 1888.95, ["Mega|Fly|Ride"] = 3530.63}},
    ["rbxassetid://5721844281"] = {name = "T-Rex", prices = {["default"] = 25.96, ["Fly"] = 61.67, ["Ride"] = 39.22, ["Fly|Ride"] = 64.13, ["Neon"] = 240.81, ["Neon|Fly"] = 456.64, ["Neon|Ride"] = 194.91, ["Neon|Fly|Ride"] = 251.98, ["Mega"] = 1575, ["Mega|Ride"] = 960.75, ["Mega|Fly|Ride"] = 948.51}},
    ["rbxassetid://16127039676"] = {name = "Midnight Dragon", prices = {["default"] = 279.14, ["Fly"] = 422.45, ["Ride"] = 308.44, ["Fly|Ride"] = 349.13, ["Neon|Ride"] = 1246.88, ["Neon|Fly|Ride"] = 990.87, ["Mega|Fly|Ride"] = 3963.75}},
    ["rbxassetid://7734925172"] = {name = "Halloween White Ghost Dragon", prices = {["default"] = 98.44, ["Fly"] = 129.94, ["Ride"] = 105, ["Fly|Ride"] = 124.69, ["Neon|Fly"] = 563.96, ["Neon|Ride"] = 616.88, ["Neon|Fly|Ride"] = 510.56, ["Mega|Ride"] = 2816.99, ["Mega|Fly|Ride"] = 2231.25}},
    ["rbxassetid://18508016126"] = {name = "Bush Elephant", prices = {["default"] = 603.75, ["Ride"] = 525, ["Fly|Ride"] = 668.07, ["Neon"] = 1706.25, ["Neon|Ride"] = 2283.11, ["Neon|Fly|Ride"] = 1706.25, ["Mega|Fly|Ride"] = 7901.23}},
    ["rbxassetid://78218981883168"] = {name = "Coconut Friend", prices = {["default"] = 14.43, ["Fly"] = 88.73, ["Ride"] = 36.99, ["Fly|Ride"] = 211.23, ["Neon"] = 52.5, ["Neon|Fly"] = 105.63, ["Neon|Ride"] = 104.95, ["Neon|Fly|Ride"] = 204.92, ["Mega"] = 422.5, ["Mega|Ride"] = 311.57, ["Mega|Fly|Ride"] = 378.41}},
    ["rbxassetid://4184878050"] = {name = "Evil Unicorn", prices = {["default"] = 3675, ["Fly"] = 4504.58, ["Ride"] = 4200, ["Fly|Ride"] = 3212.42, ["Neon"] = 13698.61, ["Neon|Fly"] = 7610.73, ["Neon|Fly|Ride"] = 6429.94, ["Mega|Fly|Ride"] = 23371.69}},
    ["rbxassetid://103896000727935"] = {name = "Aestus", prices = {["default"] = 81.38, ["Fly"] = 178.5, ["Ride"] = 71.91, ["Fly|Ride"] = 91.88, ["Neon"] = 236.25, ["Neon|Fly"] = 365.31, ["Neon|Ride"] = 323.18, ["Neon|Fly|Ride"] = 409.03, ["Mega|Fly|Ride"] = 1275.24}},
    ["rbxassetid://9922229151"] = {name = "Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 35.93, ["Ride"] = 16.49, ["Fly|Ride"] = 42.71, ["Neon"] = 14.15, ["Neon|Fly"] = 85.63, ["Neon|Ride"] = 31.5, ["Neon|Fly|Ride"] = 135.19, ["Mega"] = 211.26, ["Mega|Fly"] = 451.5, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://82820245821381"] = {name = "Temple Friend", prices = {["default"] = 2.63, ["Ride"] = 25.35, ["Fly|Ride"] = 65.63, ["Neon"] = 18.64, ["Neon|Ride"] = 57.04, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 141.56, ["Mega|Ride"] = 156.32, ["Mega|Fly|Ride"] = 220.5}},
    ["rbxassetid://6404812861"] = {name = "Diamond Ladybug", prices = {["default"] = 49.88, ["Fly"] = 137, ["Ride"] = 57.7, ["Fly|Ride"] = 56.44, ["Neon|Fly|Ride"] = 223.13, ["Mega|Fly|Ride"] = 1523.03}},
    ["rbxassetid://107535752953647"] = {name = "Strawberry Tortle", prices = {["default"] = 695.99, ["Ride"] = 780.84, ["Fly|Ride"] = 813.75, ["Neon"] = 4224.43, ["Neon|Ride"] = 4389.17, ["Neon|Fly|Ride"] = 2640.6, ["Mega|Fly|Ride"] = 14700}},
    ["rbxassetid://95844539868957"] = {name = "Amethyst Penguin", prices = {["default"] = 3957.76, ["Ride"] = 3150, ["Fly|Ride"] = 3345.57}},
    ["rbxassetid://6240249282"] = {name = "Guardian Lion", prices = {["default"] = 19.67, ["Fly"] = 26.25, ["Ride"] = 23.6, ["Fly|Ride"] = 45.92, ["Neon|Ride"] = 104.56, ["Neon|Fly|Ride"] = 120.25, ["Mega"] = 2534.97, ["Mega|Ride"] = 2000.25, ["Mega|Fly|Ride"] = 628.48}},
    ["rbxassetid://11496077150"] = {name = "Ice Moth Dragon", prices = {["default"] = 6.45, ["Fly"] = 35.93, ["Ride"] = 24.94, ["Fly|Ride"] = 61.68, ["Neon"] = 68.51, ["Neon|Ride"] = 55.48, ["Neon|Fly|Ride"] = 135.14, ["Mega"] = 533.18, ["Mega|Ride"] = 518.34, ["Mega|Fly|Ride"] = 406.65}},
    ["rbxassetid://5862774166"] = {name = "Skele-Rex", prices = {["default"] = 35.44, ["Fly"] = 81.96, ["Ride"] = 39.38, ["Fly|Ride"] = 70.81, ["Neon"] = 281.99, ["Neon|Ride"] = 251.67, ["Neon|Fly|Ride"] = 336, ["Mega|Fly|Ride"] = 984.38}},
    ["rbxassetid://11773429123"] = {name = "Nessie", prices = {["default"] = 196.23, ["Fly"] = 229.69, ["Ride"] = 192.93, ["Fly|Ride"] = 273, ["Neon"] = 1025.13, ["Neon|Ride"] = 836.07, ["Neon|Fly|Ride"] = 940.06, ["Mega"] = 10562.31, ["Mega|Fly|Ride"] = 3234.45}},
    ["rbxassetid://121782270350526"] = {name = "Dark Choccybunny", prices = {["default"] = 3.76, ["Ride"] = 40.15, ["Fly|Ride"] = 152.99, ["Neon"] = 15.73, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 52.5, ["Mega"] = 112.86, ["Mega|Fly"] = 211.26, ["Mega|Ride"] = 179.54, ["Mega|Fly|Ride"] = 346.91}},
    ["rbxassetid://129591977577854"] = {name = "Ballet Swan", prices = {["default"] = 137.81, ["Fly"] = 740.25, ["Ride"] = 144.38, ["Fly|Ride"] = 268.27, ["Neon"] = 476.44, ["Neon|Fly"] = 958.13, ["Neon|Ride"] = 555.19, ["Neon|Fly|Ride"] = 514.5, ["Mega"] = 1958.28, ["Mega|Ride"] = 2055.05, ["Mega|Fly|Ride"] = 1710.41}},
    ["rbxassetid://9669227320"] = {name = "Zodiac Minion Chick", prices = {["default"] = 2.1, ["Fly"] = 15.96, ["Ride"] = 19.03, ["Fly|Ride"] = 45.68, ["Neon"] = 17.57, ["Neon|Ride"] = 28.53, ["Neon|Fly|Ride"] = 105.74, ["Mega"] = 275.63, ["Mega|Ride"] = 251.36, ["Mega|Fly|Ride"] = 282.03}},
    ["rbxassetid://13462536955"] = {name = "Caelum Cervi", prices = {["default"] = 188.99, ["Fly"] = 270.38, ["Ride"] = 209.98, ["Fly|Ride"] = 211.23, ["Neon"] = 1522.85, ["Neon|Ride"] = 918.75, ["Neon|Fly|Ride"] = 1050, ["Mega"] = 10562.31, ["Mega|Fly|Ride"] = 4566.77}},
    ["rbxassetid://10137833794"] = {name = "Green-Chested Pheasant", prices = {["default"] = 10.48, ["Fly"] = 52.5, ["Ride"] = 26.24, ["Fly|Ride"] = 76.51, ["Neon"] = 84.5, ["Neon|Fly"] = 141.52, ["Neon|Ride"] = 99.29, ["Neon|Fly|Ride"] = 141.47, ["Mega"] = 422.5, ["Mega|Ride"] = 591.5, ["Mega|Fly|Ride"] = 443.58}},
    ["rbxassetid://16994954002"] = {name = "Brachiosaurus", prices = {["default"] = 3.66, ["Ride"] = 24.93, ["Neon"] = 10.5, ["Neon|Fly"] = 170.63, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 91.33, ["Mega|Fly"] = 422.5, ["Mega|Ride"] = 126.76, ["Mega|Fly|Ride"] = 205.02}},
    ["rbxassetid://121938982134212"] = {name = "Gecko Ducky", prices = {["default"] = 2.1, ["Ride"] = 65.63, ["Neon"] = 3.76, ["Neon|Ride"] = 28.53, ["Mega"] = 18.35}},
    ["rbxassetid://17649624018"] = {name = "Kid Goat", prices = {["default"] = 3.92, ["Fly"] = 64.32, ["Ride"] = 45.42, ["Fly|Ride"] = 219.69, ["Neon"] = 7.67, ["Neon|Ride"] = 28.53, ["Neon|Fly|Ride"] = 215.49, ["Mega"] = 57.73, ["Mega|Fly"] = 200823.23, ["Mega|Ride"] = 85.32, ["Mega|Fly|Ride"] = 213.38}},
    ["rbxassetid://4440867127"] = {name = "Chicken", prices = {["default"] = 48.76, ["Fly"] = 116.45, ["Ride"] = 104.99, ["Fly|Ride"] = 153.57, ["Neon"] = 337.97, ["Neon|Fly"] = 422.45, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 396.11, ["Mega|Ride"] = 1267.49, ["Mega|Fly|Ride"] = 1168.13}},
    ["rbxassetid://5721844165"] = {name = "Tasmanian Tiger", prices = {["default"] = 2.1, ["Fly"] = 28.53, ["Ride"] = 24.3, ["Fly|Ride"] = 141.52, ["Neon"] = 45.68, ["Neon|Ride"] = 17.3, ["Neon|Fly|Ride"] = 99.3, ["Mega"] = 141.56, ["Mega|Fly|Ride"] = 261.45}},
    ["rbxassetid://14146063876"] = {name = "Cockroach", prices = {["default"] = 7.23, ["Neon"] = 75.68, ["Neon|Ride"] = 281.99, ["Mega"] = 417.22, ["Mega|Ride"] = 450.99, ["Mega|Fly|Ride"] = 580.94}},
    ["rbxassetid://135555287601448"] = {name = "Rubber Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 27.48, ["Neon|Fly|Ride"] = 239.78, ["Mega"] = 11.68, ["Mega|Fly"] = 114.19, ["Mega|Ride"] = 49.09, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://9664487060"] = {name = "Ant", prices = {["default"] = 2.1, ["Fly"] = 18.72, ["Ride"] = 15.75, ["Fly|Ride"] = 49.1, ["Neon"] = 2.1, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 84.51, ["Mega"] = 5.92, ["Mega|Fly"] = 42.26, ["Mega|Ride"] = 19.69, ["Mega|Fly|Ride"] = 59.01}},
    ["rbxassetid://3293758505"] = {name = "Otter", prices = {["default"] = 2.1, ["Fly"] = 14.78, ["Ride"] = 13.13, ["Fly|Ride"] = 40.47, ["Neon"] = 2.1, ["Neon|Ride"] = 15.85, ["Neon|Fly|Ride"] = 45.65, ["Mega"] = 26.25, ["Mega|Fly"] = 70.8, ["Mega|Ride"] = 51.19}},
    ["rbxassetid://79698905581979"] = {name = "Ms. Muffet", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 57.04, ["Mega"] = 12.21, ["Mega|Ride"] = 126.74, ["Mega|Fly|Ride"] = 183.81}},
    ["rbxassetid://13620861015"] = {name = "Flying Fish", prices = {["default"] = 2.1, ["Fly"] = 31.69, ["Ride"] = 21.14, ["Fly|Ride"] = 61.66, ["Neon"] = 13.13, ["Neon|Fly"] = 65.62, ["Neon|Ride"] = 31.03, ["Neon|Fly|Ride"] = 54.22, ["Mega"] = 14.44, ["Mega|Fly"] = 150.72, ["Mega|Ride"] = 44.1, ["Mega|Fly|Ride"] = 103.69}},
    ["rbxassetid://100439668574210"] = {name = "Jiggly Jerboa", prices = {["default"] = 2.1, ["Neon"] = 3.94, ["Mega"] = 12.84, ["Mega|Ride"] = 152.99}},
    ["rbxassetid://14815828879"] = {name = "Ghost", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 19.69, ["Fly|Ride"] = 66.7, ["Neon"] = 6.48, ["Neon|Fly"] = 35.4, ["Neon|Ride"] = 25.36, ["Neon|Fly|Ride"] = 72.16, ["Mega"] = 50.85, ["Mega|Fly"] = 171.27, ["Mega|Ride"] = 77.44, ["Mega|Fly|Ride"] = 159.51}},
    ["rbxassetid://140565380261180"] = {name = "Galapagos Sea Lion", prices = {["default"] = 2.1, ["Ride"] = 28.51, ["Fly|Ride"] = 82.4, ["Neon"] = 2.1, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 282.03, ["Mega"] = 14.94, ["Mega|Ride"] = 42}},
    ["rbxassetid://14146188240"] = {name = "Bluebottle Fly", prices = {["default"] = 2.63, ["Ride"] = 26.25, ["Fly|Ride"] = 117.24, ["Neon"] = 12.69, ["Mega"] = 162.67, ["Mega|Fly"] = 393.75, ["Mega|Fly|Ride"] = 414.1}},
    ["rbxassetid://15930540035"] = {name = "Sandfish", prices = {["default"] = 26.25, ["Ride"] = 32.82, ["Neon"] = 28.88, ["Mega"] = 183.75}},
    ["rbxassetid://74774507671765"] = {name = "Island Tarsier", prices = {["default"] = 2.1, ["Ride"] = 21.14, ["Neon"] = 3.76, ["Neon|Ride"] = 32.81, ["Mega"] = 15.75, ["Mega|Ride"] = 62.27, ["Mega|Fly|Ride"] = 196.87}},
    ["rbxassetid://9678196095"] = {name = "Mouse", prices = {["default"] = 2.1, ["Fly"] = 25.47, ["Ride"] = 15.73, ["Fly|Ride"] = 78.75, ["Neon"] = 2.1, ["Neon|Fly"] = 68.25, ["Neon|Ride"] = 14.43, ["Neon|Fly|Ride"] = 33.81, ["Mega"] = 7.23, ["Mega|Ride"] = 17.14, ["Mega|Fly|Ride"] = 61.37}},
    ["rbxassetid://100695038890951"] = {name = "Basic Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13104111122"] = {name = "Piranha", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 217.88, ["Neon"] = 46.3}},
    ["rbxassetid://110856597065248"] = {name = "Bakeneko", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 34, ["Fly|Ride"] = 78.75, ["Neon"] = 3.92, ["Neon|Ride"] = 57.04, ["Neon|Fly|Ride"] = 70.79, ["Mega"] = 22.84, ["Mega|Ride"] = 42, ["Mega|Fly|Ride"] = 202.47}},
    ["rbxassetid://128979941112615"] = {name = "Dirty Ducky", prices = {["default"] = 3.86, ["Ride"] = 59.07, ["Neon"] = 10.5, ["Mega"] = 85.31, ["Mega|Ride"] = 197.53, ["Mega|Fly|Ride"] = 262.48}},
    ["rbxassetid://12479656052"] = {name = "Maleo Bird", prices = {["default"] = 2.63, ["Fly"] = 30.18, ["Ride"] = 20.24, ["Fly|Ride"] = 192.23, ["Neon"] = 17.4, ["Neon|Ride"] = 21.14, ["Neon|Fly|Ride"] = 82.4, ["Mega"] = 208.73, ["Mega|Fly|Ride"] = 422.5}},
    ["rbxassetid://3200646599"] = {name = "Cat", prices = {["default"] = 2.1, ["Fly"] = 12.68, ["Ride"] = 26.22, ["Fly|Ride"] = 26.18, ["Neon"] = 2.1, ["Neon|Fly"] = 15.73, ["Neon|Ride"] = 13.11, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 11.8, ["Mega|Fly"] = 42.26, ["Mega|Ride"] = 20.08, ["Mega|Fly|Ride"] = 51.19}},
    ["rbxassetid://12479810452"] = {name = "Bali Starling", prices = {["default"] = 2.1, ["Ride"] = 27.57, ["Fly|Ride"] = 49.65, ["Neon"] = 17.07, ["Neon|Ride"] = 91.34, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 141.52, ["Mega|Ride"] = 282.03, ["Mega|Fly|Ride"] = 197.53}},
    ["rbxassetid://9982819219"] = {name = "Dugong", prices = {["default"] = 6.27, ["Fly|Ride"] = 152.99, ["Neon"] = 78.17, ["Neon|Ride"] = 63, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 305.08, ["Mega|Ride"] = 298.7, ["Mega|Fly|Ride"] = 564.04}},
    ["rbxassetid://3181727229"] = {name = "Buffalo", prices = {["default"] = 2.1, ["Fly"] = 15.85, ["Ride"] = 15.73, ["Neon"] = 2.1, ["Neon|Fly"] = 57.04, ["Neon|Ride"] = 15.68, ["Neon|Fly|Ride"] = 57.05, ["Mega"] = 70.79, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 79.74}},
    ["rbxassetid://99694153348188"] = {name = "Urchin", prices = {["default"] = 2.1, ["Ride"] = 38.04, ["Neon"] = 4.57, ["Neon|Ride"] = 35.93, ["Mega"] = 38.19, ["Mega|Fly"] = 121.04, ["Mega|Ride"] = 115.5, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://84089584046947"] = {name = "Blue Butterfly", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Fly|Ride"] = 131.25, ["Neon"] = 3.86, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 310.37, ["Mega"] = 28.88, ["Mega|Fly|Ride"] = 219.23}},
    ["rbxassetid://124485808787576"] = {name = "Tegu", prices = {["default"] = 2.1, ["Fly"] = 57.04, ["Ride"] = 19.67, ["Neon"] = 2.1, ["Neon|Fly"] = 40.69, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 9.18, ["Mega|Ride"] = 24.94, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://8938703774"] = {name = "Bullfrog", prices = {["default"] = 2.1, ["Ride"] = 18.38, ["Fly|Ride"] = 59.05, ["Neon"] = 17.14, ["Neon|Ride"] = 18.27, ["Neon|Fly|Ride"] = 78.17, ["Mega"] = 125.68, ["Mega|Ride"] = 126.74, ["Mega|Fly|Ride"] = 233.44}},
    ["rbxassetid://102746202827395"] = {name = "Hopbop", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Neon"] = 6.5, ["Neon|Ride"] = 41.11, ["Mega"] = 39.87, ["Mega|Ride"] = 107.84}},
    ["rbxassetid://6498255997"] = {name = "Stingray", prices = {["default"] = 2.1, ["Fly"] = 15.68, ["Ride"] = 15.83, ["Fly|Ride"] = 39.38, ["Neon"] = 7.87, ["Neon|Fly"] = 70.75, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 121.48, ["Mega|Ride"] = 126.76, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://13104106555"] = {name = "Mosquito", prices = {["default"] = 6.57, ["Ride"] = 48.51, ["Neon"] = 52.53, ["Neon|Ride"] = 75, ["Mega"] = 261.97, ["Mega|Ride"] = 269.35, ["Mega|Fly|Ride"] = 1161.86}},
    ["rbxassetid://5721843483"] = {name = "Ground Sloth", prices = {["default"] = 2.1, ["Ride"] = 21.13, ["Fly|Ride"] = 690.35, ["Neon"] = 8.39, ["Neon|Fly"] = 61.26, ["Neon|Ride"] = 16.42, ["Neon|Fly|Ride"] = 53.67, ["Mega"] = 141.52, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 265.13}},
    ["rbxassetid://4506925908"] = {name = "Robin", prices = {["default"] = 6.3, ["Fly"] = 28.13, ["Ride"] = 30.7, ["Fly|Ride"] = 33.79, ["Neon"] = 18.36, ["Neon|Fly"] = 31.49, ["Neon|Ride"] = 36.99, ["Neon|Fly|Ride"] = 90.57, ["Mega"] = 129.94, ["Mega|Fly"] = 170.63, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 194.25}},
    ["rbxassetid://10382786163"] = {name = "Sado Mole", prices = {["default"] = 3.5, ["Ride"] = 113.02, ["Neon"] = 37.85, ["Mega|Ride"] = 493.27}},
    ["rbxassetid://14471275373"] = {name = "Ash Zebra", prices = {["default"] = 12.85, ["Ride"] = 17.14, ["Neon"] = 272.85, ["Mega|Fly|Ride"] = 685.92}},
    ["rbxassetid://15923574361"] = {name = "Armadillo", prices = {["default"] = 2.1, ["Ride"] = 20.08, ["Neon"] = 10.5, ["Neon|Ride"] = 28.53, ["Mega"] = 284.82, ["Mega|Ride"] = 283.7}},
    ["rbxassetid://15921927876"] = {name = "Coyote", prices = {["default"] = 5.08, ["Ride"] = 45.94, ["Neon"] = 65.56, ["Neon|Ride"] = 87.55, ["Neon|Fly|Ride"] = 211.26, ["Mega"] = 370.75, ["Mega|Ride"] = 456.63, ["Mega|Fly|Ride"] = 514.5}},
    ["rbxassetid://74353184935672"] = {name = "Sheepdog Ducky", prices = {["default"] = 2.1, ["Ride"] = 28.88, ["Neon"] = 3.29, ["Neon|Ride"] = 31.5, ["Mega"] = 14.17, ["Mega|Fly|Ride"] = 565.48}},
    ["rbxassetid://4748889845"] = {name = "Easter 2020 Egg", prices = {["default"] = 51.18}},
    ["rbxassetid://4752655872"] = {name = "Chick", prices = {["default"] = 3.93, ["Fly"] = 20.98, ["Ride"] = 25.35, ["Fly|Ride"] = 49.88, ["Neon"] = 30.82, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 41.31, ["Neon|Fly|Ride"] = 147.9, ["Mega"] = 272.52, ["Mega|Ride"] = 196.87, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://17174085645"] = {name = "Garden Snake", prices = {["default"] = 2.1, ["Ride"] = 15.75, ["Fly|Ride"] = 45.68, ["Neon"] = 2.61, ["Neon|Ride"] = 28.53, ["Neon|Fly|Ride"] = 63, ["Mega"] = 32.82, ["Mega|Ride"] = 35.44, ["Mega|Fly|Ride"] = 483.77}},
    ["rbxassetid://17661844380"] = {name = "Show Pony", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Neon"] = 4.19, ["Neon|Ride"] = 26.09, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 35.4, ["Mega|Ride"] = 56.78, ["Mega|Fly|Ride"] = 278.85}},
    ["rbxassetid://8077196440"] = {name = "Walrus", prices = {["default"] = 6.35, ["Fly"] = 45.94, ["Ride"] = 27.55, ["Neon"] = 7.88, ["Neon|Ride"] = 19.02, ["Neon|Fly|Ride"] = 52.5, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://13104118499"] = {name = "Liger", prices = {["default"] = 5.25, ["Ride"] = 32.75, ["Neon"] = 40.69, ["Mega"] = 233.63, ["Mega|Ride"] = 265.13, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://120937667166493"] = {name = "Aye Aye", prices = {["default"] = 2.1, ["Ride"] = 30.83, ["Neon"] = 2.61, ["Mega"] = 11.8, ["Mega|Ride"] = 30.83, ["Mega|Fly|Ride"] = 132.56}},
    ["rbxassetid://3199974297"] = {name = "Cracked Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15348350458"] = {name = "Beluga Whale", prices = {["default"] = 2.1, ["Fly"] = 39.31, ["Ride"] = 16.9, ["Fly|Ride"] = 5092.5, ["Neon"] = 3.6, ["Neon|Fly"] = 40.15, ["Neon|Ride"] = 22.29, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 35.4, ["Mega|Fly"] = 109.87, ["Mega|Ride"] = 65.62, ["Mega|Fly|Ride"] = 110.24}},
    ["rbxassetid://7126719464"] = {name = "Wolpertinger", prices = {["default"] = 2.1, ["Ride"] = 18.02, ["Fly|Ride"] = 52.83, ["Neon"] = 7.8, ["Neon|Fly"] = 30.82, ["Neon|Ride"] = 18.27, ["Neon|Fly|Ride"] = 93.85, ["Mega"] = 104.56, ["Mega|Ride"] = 119.37, ["Mega|Fly|Ride"] = 109.87}},
    ["rbxassetid://125112456358906"] = {name = "Frankenfeline", prices = {["default"] = 2.1, ["Ride"] = 281.99, ["Fly|Ride"] = 75, ["Neon"] = 3.81, ["Neon|Ride"] = 24.93, ["Neon|Fly|Ride"] = 82.4, ["Mega"] = 17.07, ["Mega|Ride"] = 55.13, ["Mega|Fly|Ride"] = 122.17}},
    ["rbxassetid://80556114592490"] = {name = "Japanese Snow Fairy", prices = {["default"] = 2.1, ["Neon"] = 3.93, ["Neon|Fly"] = 131.23, ["Neon|Fly|Ride"] = 158153.63, ["Mega"] = 13.12, ["Mega|Fly"] = 105, ["Mega|Ride"] = 51.19, ["Mega|Fly|Ride"] = 120.91}},
    ["rbxassetid://124671555129102"] = {name = "Ratatoskr", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 23.25, ["Neon"] = 3.94, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 31.5, ["Neon|Fly|Ride"] = 53.82, ["Mega"] = 17.14, ["Mega|Fly"] = 84.51, ["Mega|Ride"] = 36.74, ["Mega|Fly|Ride"] = 97.13}},
    ["rbxassetid://116184296449988"] = {name = "Pinkypillar", prices = {["default"] = 2.1, ["Ride"] = 49.65, ["Neon"] = 2.1, ["Mega"] = 25.12, ["Mega|Ride"] = 116.8}},
    ["rbxassetid://74353532164157"] = {name = "Red Panda Ducky", prices = {["default"] = 2.1, ["Ride"] = 44.63, ["Neon"] = 3.93, ["Neon|Fly"] = 141.52, ["Neon|Ride"] = 76.71, ["Neon|Fly|Ride"] = 420, ["Mega"] = 28.53, ["Mega|Ride"] = 79.22}},
    ["rbxassetid://4708551264"] = {name = "Bandicoot", prices = {["default"] = 2.1, ["Fly"] = 18.38, ["Ride"] = 18.38, ["Fly|Ride"] = 105, ["Neon"] = 3.73, ["Neon|Fly"] = 21.14, ["Neon|Ride"] = 21.13, ["Neon|Fly|Ride"] = 57.75, ["Mega"] = 36.75, ["Mega|Ride"] = 43.32, ["Mega|Fly|Ride"] = 103.69}},
    ["rbxassetid://12480314681"] = {name = "Malaysian Tapir", prices = {["default"] = 4.57, ["Ride"] = 39.38, ["Neon"] = 118.13, ["Neon|Ride"] = 259.88, ["Mega"] = 391.13, ["Mega|Ride"] = 419.99, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://17482380743"] = {name = "Classic Teapot", prices = {["default"] = 2.63, ["Fly"] = 32.82, ["Ride"] = 21.14, ["Fly|Ride"] = 196.88, ["Neon"] = 42, ["Neon|Ride"] = 26.25, ["Mega"] = 304.84, ["Mega|Ride"] = 340.6}},
    ["rbxassetid://14146142724"] = {name = "Mongoose", prices = {["default"] = 3.81, ["Fly|Ride"] = 422.03, ["Neon"] = 23.61, ["Neon|Ride"] = 70.76, ["Mega"] = 138.87, ["Mega|Ride"] = 245.06, ["Mega|Fly|Ride"] = 193.31}},
    ["rbxassetid://3181727351"] = {name = "Dog", prices = {["default"] = 2.1, ["Fly"] = 12.37, ["Ride"] = 12.8, ["Fly|Ride"] = 18.38, ["Neon"] = 2.1, ["Neon|Fly"] = 19.03, ["Neon|Ride"] = 12.71, ["Neon|Fly|Ride"] = 26.25, ["Mega"] = 10.17, ["Mega|Fly"] = 17.07, ["Mega|Ride"] = 18.35, ["Mega|Fly|Ride"] = 42}},
    ["rbxassetid://14267322852"] = {name = "Angelfish", prices = {["default"] = 3.94, ["Neon"] = 30.83, ["Neon|Fly"] = 141.52, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 95.31, ["Mega|Ride"] = 139.44}},
    ["rbxassetid://110130591707207"] = {name = "California Condor", prices = {["default"] = 2.1, ["Fly"] = 17.14, ["Ride"] = 31.49, ["Neon"] = 2.1, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 31.69, ["Neon|Fly|Ride"] = 78.78, ["Mega"] = 10.48, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 79.26}},
    ["rbxassetid://123567499475377"] = {name = "Forest Sprite", prices = {["default"] = 2.1, ["Ride"] = 54.94, ["Neon"] = 3.29, ["Neon|Fly"] = 42, ["Mega"] = 13.13, ["Mega|Ride"] = 103.52}},
    ["rbxassetid://8663441035"] = {name = "Lunar White Tiger", prices = {["default"] = 2.1, ["Ride"] = 16.69, ["Fly|Ride"] = 40.05, ["Neon"] = 4.46, ["Neon|Fly"] = 76.9, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 89.25, ["Mega"] = 97.29, ["Mega|Ride"] = 134.14, ["Mega|Fly|Ride"] = 268.3}},
    ["rbxassetid://16000498338"] = {name = "Groundhog", prices = {["default"] = 189, ["Fly"] = 281.99, ["Ride"] = 183.75, ["Fly|Ride"] = 243.97, ["Neon"] = 844.9, ["Neon|Ride"] = 819.65, ["Neon|Fly|Ride"] = 842.89, ["Mega"] = 8449.85, ["Mega|Fly|Ride"] = 4224.93}},
    ["rbxassetid://73268582142443"] = {name = "Kelp Raider", prices = {["default"] = 2.1, ["Fly|Ride"] = 131.25, ["Neon"] = 10.4, ["Neon|Ride"] = 32.82, ["Mega"] = 78.75, ["Mega|Fly|Ride"] = 393.37}},
    ["rbxassetid://16369178617"] = {name = "Ornate Horned Frog", prices = {["default"] = 6.46, ["Fly"] = 103.68, ["Ride"] = 38.07, ["Neon"] = 51.44, ["Neon|Ride"] = 144.38, ["Neon|Fly|Ride"] = 257.25, ["Mega"] = 325.5, ["Mega|Ride"] = 305.84, ["Mega|Fly|Ride"] = 422.5}},
    ["rbxassetid://6245080170"] = {name = "Lunar Ox", prices = {["default"] = 2.1, ["Fly"] = 22.32, ["Ride"] = 14.23, ["Fly|Ride"] = 42.26, ["Neon"] = 3.92, ["Neon|Fly"] = 43.32, ["Neon|Ride"] = 18.64, ["Neon|Fly|Ride"] = 53.62, ["Mega"] = 39.38, ["Mega|Ride"] = 76.13, ["Mega|Fly|Ride"] = 112.96}},
    ["rbxassetid://92652981666929"] = {name = "Starmite", prices = {["default"] = 2.1, ["Fly"] = 35.93, ["Ride"] = 24.86, ["Fly|Ride"] = 122.52, ["Neon"] = 8.46, ["Neon|Fly"] = 42.26, ["Neon|Ride"] = 103.52, ["Mega"] = 603.75}},
    ["rbxassetid://9482496753"] = {name = "King Penguin", prices = {["default"] = 3.92, ["Fly"] = 32.74, ["Ride"] = 15.44, ["Fly|Ride"] = 36, ["Neon"] = 35.44, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 141.56, ["Mega"] = 144.38, ["Mega|Ride"] = 274.01, ["Mega|Fly|Ride"] = 242.94}},
    ["rbxassetid://10489161125"] = {name = "Tanuki", prices = {["default"] = 2.63, ["Ride"] = 27.48, ["Fly|Ride"] = 246.75, ["Neon"] = 24.3, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 627.41, ["Mega"] = 253.46, ["Mega|Ride"] = 251.4, ["Mega|Fly|Ride"] = 282.03}},
    ["rbxassetid://7126720060"] = {name = "Wyvern", prices = {["default"] = 2.1, ["Fly"] = 12.86, ["Ride"] = 13.12, ["Fly|Ride"] = 40.15, ["Neon"] = 57.04, ["Neon|Fly"] = 57.04, ["Neon|Ride"] = 35.28, ["Neon|Fly|Ride"] = 72.22, ["Mega"] = 233.63, ["Mega|Ride"] = 124.73, ["Mega|Fly|Ride"] = 259.18}},
    ["rbxassetid://4506925800"] = {name = "Swan", prices = {["default"] = 57.73, ["Fly"] = 141.52, ["Ride"] = 98.18, ["Fly|Ride"] = 124.68, ["Neon"] = 368.82, ["Neon|Fly"] = 334.69, ["Neon|Ride"] = 328.12, ["Neon|Fly|Ride"] = 393.75, ["Mega|Fly|Ride"] = 1253.44}},
    ["rbxassetid://13621428133"] = {name = "Tortuga de la Isla", prices = {["default"] = 262.48, ["Fly"] = 320.57, ["Ride"] = 249.38, ["Fly|Ride"] = 317.37, ["Neon"] = 2182.98, ["Neon|Ride"] = 2640.27, ["Neon|Fly|Ride"] = 1575, ["Mega"] = 10562.31, ["Mega|Ride"] = 4415.07, ["Mega|Fly|Ride"] = 4080.24}},
    ["rbxassetid://6684832189"] = {name = "Lamb", prices = {["default"] = 57.75, ["Fly"] = 84, ["Ride"] = 73.27, ["Fly|Ride"] = 98.44, ["Neon"] = 367.5, ["Neon|Ride"] = 364.88, ["Neon|Fly|Ride"] = 314.98, ["Mega|Fly|Ride"] = 1680}},
    ["rbxassetid://122365328950491"] = {name = "Blossom Snake", prices = {["default"] = 3.83, ["Ride"] = 26.38, ["Fly|Ride"] = 153.51, ["Neon"] = 27.26, ["Neon|Ride"] = 65.63, ["Mega"] = 105, ["Mega|Ride"] = 122.19, ["Mega|Fly|Ride"] = 316.98}},
    ["rbxassetid://14360919997"] = {name = "Toasty Red Panda", prices = {["default"] = 15.91, ["Ride"] = 26.25, ["Fly|Ride"] = 78.75, ["Neon"] = 48.57, ["Neon|Ride"] = 300.98, ["Neon|Fly|Ride"] = 141.56, ["Mega"] = 273, ["Mega|Ride"] = 297.82, ["Mega|Fly|Ride"] = 381.23}},
    ["rbxassetid://3181727278"] = {name = "Rabbit", prices = {["default"] = 2.1, ["Fly"] = 31.49, ["Ride"] = 16.35, ["Neon"] = 3.29, ["Neon|Ride"] = 38.07, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 27.48, ["Mega|Fly"] = 111.89, ["Mega|Ride"] = 99.53, ["Mega|Fly|Ride"] = 177.85}},
    ["rbxassetid://14782579567"] = {name = "Nightmare Owl", prices = {["default"] = 5.15, ["Fly"] = 28.5, ["Ride"] = 25.36, ["Fly|Ride"] = 104.99, ["Neon"] = 59.06, ["Neon|Ride"] = 89.18, ["Neon|Fly|Ride"] = 122.17, ["Mega"] = 525, ["Mega|Ride"] = 1182.81, ["Mega|Fly|Ride"] = 864.94}},
    ["rbxassetid://6498256342"] = {name = "Narwhal", prices = {["default"] = 2.1, ["Fly"] = 11.54, ["Ride"] = 13.13, ["Fly|Ride"] = 39.38, ["Neon"] = 10.5, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 69.74, ["Mega"] = 131.25, ["Mega|Ride"] = 138.37, ["Mega|Fly|Ride"] = 399}},
    ["rbxassetid://9227407648"] = {name = "Ibex", prices = {["default"] = 2.1, ["Ride"] = 21.14, ["Fly|Ride"] = 328.13, ["Neon"] = 34.84, ["Neon|Ride"] = 86.16, ["Mega"] = 282.03, ["Mega|Ride"] = 156.33}},
    ["rbxassetid://16440727263"] = {name = "Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 28.53, ["Ride"] = 15.73, ["Neon"] = 2.1, ["Neon|Fly"] = 61.66, ["Neon|Ride"] = 15.89, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 10.5, ["Mega|Ride"] = 35.94, ["Mega|Fly|Ride"] = 81.03}},
    ["rbxassetid://10318106327"] = {name = "Yellow Butterfly", prices = {["default"] = 2.1, ["Fly"] = 55.31, ["Ride"] = 23.08, ["Fly|Ride"] = 56.44, ["Neon"] = 11.85, ["Neon|Fly"] = 70.76, ["Neon|Ride"] = 33.8, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 103.69, ["Mega|Ride"] = 98.44, ["Mega|Fly|Ride"] = 196.45}},
    ["rbxassetid://13894169749"] = {name = "Black Kite", prices = {["default"] = 2.1, ["Fly"] = 36.99, ["Ride"] = 17.14, ["Fly|Ride"] = 91.88, ["Neon"] = 23.25, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 133.1, ["Mega"] = 138.37, ["Mega|Fly|Ride"] = 270.38}},
    ["rbxassetid://4506925595"] = {name = "Polar Bear", prices = {["default"] = 114.18, ["Ride"] = 149.97, ["Fly|Ride"] = 171.94, ["Neon"] = 609.6, ["Neon|Fly"] = 526.32, ["Neon|Ride"] = 555.51, ["Neon|Fly|Ride"] = 595.88, ["Mega|Fly|Ride"] = 1835.67}},
    ["rbxassetid://14639006189"] = {name = "Canada Goose", prices = {["default"] = 3.94, ["Fly|Ride"] = 304.81, ["Neon"] = 47.25, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 890.42, ["Mega"] = 281.91, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://5721844402"] = {name = "Triceratops", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 18.26, ["Fly|Ride"] = 57.04, ["Neon"] = 10.49, ["Neon|Fly"] = 152.99, ["Neon|Ride"] = 31.48, ["Neon|Fly|Ride"] = 129.92, ["Mega"] = 249.38, ["Mega|Ride"] = 244.34, ["Mega|Fly|Ride"] = 296.79}},
    ["rbxassetid://83805820117149"] = {name = "Golden Jaguar", prices = {["default"] = 18.38, ["Ride"] = 83.98, ["Fly|Ride"] = 156.19, ["Neon"] = 42.26, ["Neon|Ride"] = 211.23, ["Neon|Fly|Ride"] = 183.81, ["Mega"] = 421.4, ["Mega|Ride"] = 426.57, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://13936754497"] = {name = "Pinocchio", prices = {["default"] = 2.59}},
    ["rbxassetid://17059776562"] = {name = "Ankylosaurus", prices = {["default"] = 7.88, ["Ride"] = 28.53, ["Neon"] = 21.14, ["Neon|Fly|Ride"] = 609.6, ["Mega"] = 272.35, ["Mega|Ride"] = 844.99, ["Mega|Fly|Ride"] = 492.84}},
    ["rbxassetid://3181727813"] = {name = "Horse", prices = {["default"] = 31.32, ["Fly"] = 28.51, ["Ride"] = 30.8, ["Fly|Ride"] = 52.49, ["Neon|Fly"] = 101818.18, ["Neon|Ride"] = 139.41, ["Neon|Fly|Ride"] = 173.25, ["Mega"] = 2112.47, ["Mega|Fly|Ride"] = 1535.78}},
    ["rbxassetid://101098195340953"] = {name = "Mexican Wolf", prices = {["default"] = 2.1, ["Ride"] = 28.53, ["Neon"] = 2.1, ["Neon|Ride"] = 28.77, ["Neon|Fly|Ride"] = 141.43, ["Mega"] = 19.69, ["Mega|Fly"] = 171.27, ["Mega|Ride"] = 65.01, ["Mega|Fly|Ride"] = 156.91}},
    ["rbxassetid://13894408663"] = {name = "Seagull", prices = {["default"] = 2.63, ["Ride"] = 39.38, ["Fly|Ride"] = 99.29, ["Neon"] = 42.26, ["Neon|Fly|Ride"] = 214.66, ["Mega"] = 113.03, ["Mega|Fly"] = 381.33, ["Mega|Ride"] = 207.03, ["Mega|Fly|Ride"] = 249.29}},
    ["rbxassetid://6998403532"] = {name = "Sasquatch", prices = {["default"] = 2.1, ["Fly"] = 28.53, ["Ride"] = 16.84, ["Fly|Ride"] = 47.96, ["Neon"] = 12.86, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 25.19, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 104.77, ["Mega|Ride"] = 122.07, ["Mega|Fly|Ride"] = 190.31}},
    ["rbxassetid://108348392849720"] = {name = "Water Opossum", prices = {["default"] = 2.1, ["Ride"] = 65.63, ["Neon"] = 3.35, ["Neon|Ride"] = 25.12, ["Mega"] = 26.24, ["Mega|Ride"] = 71.91, ["Mega|Fly|Ride"] = 183.81}},
    ["rbxassetid://11758575705"] = {name = "Moon Rabbit", prices = {["default"] = 28.77, ["Ride"] = 63.92, ["Neon"] = 209.98, ["Neon|Ride"] = 225.75, ["Neon|Fly|Ride"] = 351.75, ["Mega"] = 874.13, ["Mega|Ride"] = 787.49, ["Mega|Fly|Ride"] = 896.44}},
    ["rbxassetid://15922874831"] = {name = "Roadrunner", prices = {["default"] = 3.92, ["Fly"] = 78.75, ["Ride"] = 30.83, ["Fly|Ride"] = 170.62, ["Neon"] = 124.64, ["Mega"] = 211.26, ["Mega|Ride"] = 211.26, ["Mega|Fly|Ride"] = 971.75}},
    ["rbxassetid://6060988175"] = {name = "Snowman", prices = {["default"] = 2.63, ["Fly"] = 32.82, ["Ride"] = 23.25, ["Fly|Ride"] = 66.55, ["Neon"] = 15.68, ["Neon|Fly"] = 262.49, ["Neon|Ride"] = 40.62, ["Neon|Fly|Ride"] = 105, ["Mega"] = 168.99, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 209.14}},
    ["rbxassetid://12720029414"] = {name = "Wood Pigeon", prices = {["default"] = 65.63, ["Fly"] = 433.13, ["Ride"] = 105, ["Fly|Ride"] = 210.17, ["Neon"] = 420, ["Mega|Ride"] = 1751.36, ["Mega|Fly|Ride"] = 1826.71}},
    ["rbxassetid://136340738568203"] = {name = "Mr Whiskerpips", prices = {["default"] = 13.11, ["Ride"] = 40.69, ["Fly|Ride"] = 78.75, ["Neon"] = 65.63, ["Neon|Ride"] = 84, ["Neon|Fly|Ride"] = 168.84, ["Mega"] = 315, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 501.12}},
    ["rbxassetid://127204329704553"] = {name = "German Shepherd", prices = {["default"] = 69.57, ["Fly"] = 196.88, ["Ride"] = 101.07, ["Fly|Ride"] = 240.79, ["Neon"] = 221.03, ["Neon|Ride"] = 205.79, ["Neon|Fly|Ride"] = 374.64, ["Mega"] = 1162.46, ["Mega|Ride"] = 1523.03}},
    ["rbxassetid://99868640713300"] = {name = "Puptune", prices = {["default"] = 19.25, ["Ride"] = 59.07, ["Fly|Ride"] = 141.52, ["Neon"] = 68.77, ["Neon|Ride"] = 98.44, ["Neon|Fly|Ride"] = 268.3, ["Mega"] = 352.79, ["Mega|Ride"] = 349.79, ["Mega|Fly|Ride"] = 493.27}},
    ["rbxassetid://9993276067"] = {name = "2022 Uplift Butterfly", prices = {["default"] = 11.68, ["Fly"] = 38.99, ["Ride"] = 28.53, ["Fly|Ride"] = 90.84, ["Neon"] = 107.33, ["Neon|Ride"] = 141.52, ["Neon|Fly|Ride"] = 211.8, ["Mega"] = 1267.49, ["Mega|Ride"] = 1056.24, ["Mega|Fly|Ride"] = 471.56}},
    ["rbxassetid://136574776317301"] = {name = "Sweetheart Rat", prices = {["default"] = 14.41, ["Fly"] = 141.52, ["Ride"] = 57.73, ["Neon"] = 72.19, ["Neon|Ride"] = 100.95, ["Neon|Fly|Ride"] = 180.63, ["Mega"] = 236.25, ["Mega|Ride"] = 258.99, ["Mega|Fly|Ride"] = 477.1}},
    ["rbxassetid://17649489402"] = {name = "Cow Calf", prices = {["default"] = 7.87, ["Ride"] = 30.82, ["Neon"] = 57.74, ["Neon|Ride"] = 61.78, ["Neon|Fly|Ride"] = 282.03, ["Mega"] = 229.17, ["Mega|Ride"] = 267.75, ["Mega|Fly|Ride"] = 347.82}},
    ["rbxassetid://77869404304609"] = {name = "Budgie Witch", prices = {["default"] = 2.1, ["Ride"] = 33.8, ["Fly|Ride"] = 65.63, ["Neon"] = 2.1, ["Neon|Fly"] = 28.53, ["Neon|Ride"] = 45.68, ["Mega"] = 11.82, ["Mega|Ride"] = 40.69, ["Mega|Fly|Ride"] = 704.52}},
    ["rbxassetid://111676861947081"] = {name = "The Black Dog", prices = {["default"] = 2.61, ["Ride"] = 210, ["Neon"] = 10.9, ["Neon|Fly"] = 105.63, ["Neon|Ride"] = 52.83, ["Mega"] = 90.57, ["Mega|Ride"] = 253.52, ["Mega|Fly|Ride"] = 295.76}},
    ["rbxassetid://13104122472"] = {name = "Borhyaena Gigantica", prices = {["default"] = 2.1, ["Ride"] = 141.52, ["Neon"] = 26.25, ["Neon|Ride"] = 295.32, ["Mega"] = 336, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://105232492496005"] = {name = "Firefighter Gibbon", prices = {["default"] = 3.92, ["Ride"] = 76.51, ["Neon"] = 16.93, ["Neon|Ride"] = 78.73, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 91.88, ["Mega|Ride"] = 284.82, ["Mega|Fly|Ride"] = 282.03}},
    ["rbxassetid://3409443514"] = {name = "Elephant", prices = {["default"] = 745.63, ["Ride"] = 653.63, ["Fly|Ride"] = 695.63, ["Neon|Ride"] = 1829.91, ["Neon|Fly|Ride"] = 1954.04, ["Mega|Fly|Ride"] = 5878.95}},
    ["rbxassetid://10137833682"] = {name = "Brown-Chested Pheasant", prices = {["default"] = 4.56, ["Fly"] = 57.04, ["Ride"] = 21, ["Fly|Ride"] = 70.8, ["Neon"] = 30.98, ["Neon|Ride"] = 259.14, ["Mega"] = 219.72, ["Mega|Ride"] = 278.59, ["Mega|Fly|Ride"] = 320.06}},
    ["rbxassetid://12490691849"] = {name = "Gecko", prices = {["default"] = 6.86, ["Fly"] = 70.88, ["Ride"] = 257.25, ["Fly|Ride"] = 70.76, ["Neon"] = 42.26, ["Neon|Fly"] = 315, ["Neon|Ride"] = 80.91, ["Neon|Fly|Ride"] = 108.94, ["Mega"] = 284.31, ["Mega|Ride"] = 221.03, ["Mega|Fly|Ride"] = 336}},
    ["rbxassetid://9913459163"] = {name = "Trapdoor Snail", prices = {["default"] = 2.9, ["Fly"] = 27.48, ["Ride"] = 23.23, ["Fly|Ride"] = 316.84, ["Neon"] = 23.24, ["Mega"] = 304.84, ["Mega|Ride"] = 354.38, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://124413732651376"] = {name = "Gumball Caterpillar", prices = {["default"] = 2.1, ["Fly"] = 31.69, ["Ride"] = 21, ["Fly|Ride"] = 84, ["Neon"] = 9.09, ["Neon|Ride"] = 38.04, ["Neon|Fly|Ride"] = 129.29, ["Mega"] = 60.43, ["Mega|Fly"] = 169.01, ["Mega|Ride"] = 94.5, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://96107383056013"] = {name = "Gummy Guana", prices = {["default"] = 2.1, ["Ride"] = 19.03, ["Neon"] = 2.45, ["Neon|Ride"] = 42, ["Mega"] = 17.05, ["Mega|Fly"] = 90.85, ["Mega|Fly|Ride"] = 232.32}},
    ["rbxassetid://3261465951"] = {name = "Pet Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://11245006051"] = {name = "Therapy Dog", prices = {["default"] = 7.87, ["Neon"] = 89.24, ["Neon|Ride"] = 141.52, ["Neon|Fly|Ride"] = 704.52, ["Mega"] = 421.45, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 514.19}},
    ["rbxassetid://76323474173289"] = {name = "Kelp Crewmate", prices = {["default"] = 2.1, ["Neon"] = 7.87, ["Neon|Ride"] = 45.94, ["Mega"] = 40.69, ["Mega|Ride"] = 85.32, ["Mega|Fly|Ride"] = 358.09}},
    ["rbxassetid://14978701264"] = {name = "Scarecrow Horse", prices = {["default"] = 2.1, ["Fly"] = 42.26, ["Ride"] = 24.62, ["Fly|Ride"] = 422.45, ["Neon"] = 10.5, ["Neon|Fly"] = 42, ["Neon|Ride"] = 27.48, ["Neon|Fly|Ride"] = 194.99, ["Mega"] = 114.18, ["Mega|Ride"] = 137, ["Mega|Fly|Ride"] = 166.9}},
    ["rbxassetid://3409443801"] = {name = "Lion", prices = {["default"] = 525, ["Fly"] = 755.13, ["Ride"] = 395.35, ["Fly|Ride"] = 563.07, ["Neon|Ride"] = 1549.51, ["Neon|Fly|Ride"] = 1541.06, ["Mega|Fly|Ride"] = 6619.41}},
    ["rbxassetid://13979014954"] = {name = "Fossa", prices = {["default"] = 6.55, ["Fly"] = 196.88, ["Ride"] = 70.76, ["Neon"] = 51.77, ["Neon|Ride"] = 129.91, ["Mega"] = 211.31, ["Mega|Ride"] = 191.52, ["Mega|Fly|Ride"] = 422.5}},
    ["rbxassetid://137886461285917"] = {name = "Angus Cow", prices = {["default"] = 2.1, ["Ride"] = 45.67, ["Neon"] = 3.94, ["Neon|Ride"] = 26.23, ["Neon|Fly|Ride"] = 172.18, ["Mega"] = 27.57, ["Mega|Fly"] = 120.42, ["Mega|Ride"] = 96.12, ["Mega|Fly|Ride"] = 389.78}},
    ["rbxassetid://128343324254978"] = {name = "Blue Cat", prices = {["default"] = 2.1, ["Ride"] = 28.53, ["Neon"] = 2.1, ["Neon|Ride"] = 65.49, ["Mega"] = 15.39, ["Mega|Ride"] = 76.13, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://79274485636628"] = {name = "Indian Flying Fox", prices = {["default"] = 10.49, ["Fly"] = 61.26, ["Ride"] = 37.65, ["Fly|Ride"] = 57.04, ["Neon"] = 42.26, ["Neon|Ride"] = 103.64, ["Neon|Fly|Ride"] = 156.71, ["Mega"] = 276.54, ["Mega|Ride"] = 248.58, ["Mega|Fly|Ride"] = 278.78}},
    ["rbxassetid://96039704958671"] = {name = "Singularity Pisces", prices = {["default"] = 8.34, ["Ride"] = 40.69, ["Neon"] = 90.84, ["Neon|Fly|Ride"] = 844.9, ["Mega"] = 535.34, ["Mega|Ride"] = 913.36, ["Mega|Fly|Ride"] = 981.1}},
    ["rbxassetid://12489494348"] = {name = "Komodo Dragon", prices = {["default"] = 9.19, ["Neon"] = 103.8, ["Mega"] = 582.74, ["Mega|Fly|Ride"] = 913.36}},
    ["rbxassetid://14360919129"] = {name = "Flaming Zebra", prices = {["default"] = 13.12, ["Ride"] = 59.07, ["Fly|Ride"] = 65.63, ["Neon"] = 74.32, ["Neon|Fly"] = 152.99, ["Neon|Ride"] = 152.09, ["Neon|Fly|Ride"] = 280.97, ["Mega"] = 525, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 627.38}},
    ["rbxassetid://108242367048842"] = {name = "Honey Badger", prices = {["default"] = 334.69, ["Ride"] = 341.25, ["Fly|Ride"] = 474.9, ["Neon"] = 1408.86, ["Neon|Ride"] = 1312.5, ["Neon|Fly|Ride"] = 3168.71, ["Mega|Fly|Ride"] = 3543.75}},
    ["rbxassetid://11119262646"] = {name = "Evil Chickatrice", prices = {["default"] = 3.97, ["Fly"] = 39.35, ["Ride"] = 18.25, ["Fly|Ride"] = 236.25, ["Neon"] = 57.75, ["Neon|Ride"] = 99.28, ["Neon|Fly|Ride"] = 153, ["Mega|Ride"] = 252.04, ["Mega|Fly|Ride"] = 257.74}},
    ["rbxassetid://120631772928905"] = {name = "Subzero Scorpion", prices = {["default"] = 3.83, ["Ride"] = 22.32, ["Fly|Ride"] = 278.82, ["Neon"] = 111.96, ["Neon|Ride"] = 141.52, ["Mega"] = 228.38, ["Mega|Fly|Ride"] = 1267.49}},
    ["rbxassetid://70394243440806"] = {name = "Ghostly Cat", prices = {["default"] = 5.91, ["Ride"] = 28.53, ["Fly|Ride"] = 183.78, ["Neon"] = 21.82, ["Neon|Ride"] = 90.57, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 171.77, ["Mega|Ride"] = 179.82, ["Mega|Fly|Ride"] = 254.63}},
    ["rbxassetid://108186720416551"] = {name = "Storm Condor", prices = {["default"] = 2.1, ["Ride"] = 28.53, ["Fly|Ride"] = 57.04, ["Neon"] = 6.17, ["Neon|Fly"] = 65.49, ["Neon|Ride"] = 131.25, ["Mega"] = 28.77, ["Mega|Fly"] = 107.34, ["Mega|Ride"] = 63.39, ["Mega|Fly|Ride"] = 142.61}},
    ["rbxassetid://11181152874"] = {name = "Mule", prices = {["default"] = 30.85, ["Ride"] = 61.66, ["Fly|Ride"] = 138.36, ["Neon"] = 174.57, ["Neon|Ride"] = 305.82, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 1409.03, ["Mega|Ride"] = 954.85, ["Mega|Fly|Ride"] = 1048.38}},
    ["rbxassetid://94781392732758"] = {name = "Onza", prices = {["default"] = 2.1, ["Fly"] = 70.76, ["Ride"] = 26.22, ["Fly|Ride"] = 219.19, ["Neon"] = 9.83, ["Neon|Fly"] = 183.78, ["Neon|Ride"] = 41.99, ["Neon|Fly|Ride"] = 107.63, ["Mega"] = 73.96, ["Mega|Fly"] = 173.23, ["Mega|Ride"] = 113.03, ["Mega|Fly|Ride"] = 242.82}},
    ["rbxassetid://102763887893057"] = {name = "Cherub Chipmunk", prices = {["default"] = 2.1, ["Fly"] = 70.76, ["Ride"] = 26.23, ["Fly|Ride"] = 141.52, ["Neon"] = 2.6, ["Neon|Ride"] = 35.93, ["Neon|Fly|Ride"] = 91.34, ["Mega"] = 34.13, ["Mega|Fly"] = 84.51, ["Mega|Ride"] = 78.17, ["Mega|Fly|Ride"] = 211.26}},
    ["rbxassetid://104845330408668"] = {name = "Icy Porcupine", prices = {["default"] = 2.1, ["Ride"] = 18.38, ["Fly|Ride"] = 262.5, ["Neon"] = 10.5, ["Neon|Fly|Ride"] = 472.5, ["Mega"] = 69.7, ["Mega|Ride"] = 141.75, ["Mega|Fly|Ride"] = 210.16}},
    ["rbxassetid://12597275903"] = {name = "White Sand Dollar", prices = {["default"] = 78.75, ["Fly"] = 141.52, ["Ride"] = 105, ["Fly|Ride"] = 152.1, ["Neon"] = 366.49, ["Neon|Fly"] = 422.45, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 652.98, ["Mega"] = 1055.19, ["Mega|Fly|Ride"] = 819}},
    ["rbxassetid://9901393350"] = {name = "Irish Water Spaniel", prices = {["default"] = 296.63, ["Ride"] = 262.5, ["Fly|Ride"] = 456.64, ["Neon|Ride"] = 1099.88, ["Neon|Fly|Ride"] = 1824.13, ["Mega"] = 12674.78, ["Mega|Fly|Ride"] = 6120.87}},
    ["rbxassetid://128640048014369"] = {name = "River Otter", prices = {["default"] = 2.1, ["Neon"] = 19.58, ["Neon|Ride"] = 105, ["Mega"] = 94.49, ["Mega|Ride"] = 244.54, ["Mega|Fly|Ride"] = 341.25}},
    ["rbxassetid://138984599254588"] = {name = "Tree Sasquatch", prices = {["default"] = 2.1, ["Ride"] = 78.75, ["Neon"] = 7.71, ["Neon|Ride"] = 52.5, ["Mega"] = 90.2, ["Mega|Ride"] = 131.07, ["Mega|Fly|Ride"] = 246.99}},
    ["rbxassetid://15870220155"] = {name = "Vulture", prices = {["default"] = 3.14, ["Fly"] = 57.04, ["Ride"] = 53.82, ["Fly|Ride"] = 52.5, ["Neon"] = 45.68, ["Mega"] = 286.79, ["Mega|Ride"] = 210, ["Mega|Fly|Ride"] = 304.84}},
    ["rbxassetid://7734902490"] = {name = "Halloween Black Mummy Cat", prices = {["default"] = 2.1, ["Ride"] = 18.25, ["Fly|Ride"] = 43.32, ["Neon"] = 11.64, ["Neon|Ride"] = 23.16, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 50.46, ["Mega|Ride"] = 66.94, ["Mega|Fly|Ride"] = 153}},
    ["rbxassetid://116677376014234"] = {name = "Sunflower Friend", prices = {["default"] = 2.1, ["Neon"] = 7.23, ["Mega"] = 28.53, ["Mega|Fly|Ride"] = 989.63}},
    ["rbxassetid://13186022212"] = {name = "Grinmoire", prices = {["default"] = 2.1, ["Fly"] = 57.31, ["Ride"] = 17.9, ["Fly|Ride"] = 45.68, ["Neon"] = 2.63, ["Neon|Ride"] = 28.86, ["Neon|Fly|Ride"] = 129.94, ["Mega"] = 30.11, ["Mega|Ride"] = 52.82, ["Mega|Fly|Ride"] = 139.41}},
    ["rbxassetid://11119263014"] = {name = "Chickatrice", prices = {["default"] = 2.1, ["Fly"] = 49.65, ["Ride"] = 16.91, ["Fly|Ride"] = 49.88, ["Neon"] = 11.54, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 78.58, ["Mega"] = 192.24, ["Mega|Ride"] = 111.34, ["Mega|Fly|Ride"] = 122.17}},
    ["rbxassetid://13104110160"] = {name = "Blue Ringed Octopus", prices = {["default"] = 32.65, ["Fly"] = 96.12, ["Ride"] = 61.68, ["Fly|Ride"] = 105, ["Neon"] = 156.32, ["Neon|Ride"] = 199.5, ["Mega"] = 456.58, ["Mega|Ride"] = 465.82, ["Mega|Fly|Ride"] = 761.52}},
    ["rbxassetid://16088265753"] = {name = "Flaming Fox", prices = {["default"] = 74.52, ["Fly"] = 121.47, ["Ride"] = 91.76, ["Fly|Ride"] = 140814.21, ["Neon"] = 352.75, ["Neon|Ride"] = 397.69, ["Neon|Fly|Ride"] = 354.9, ["Mega|Ride"] = 3241.88, ["Mega|Fly|Ride"] = 1296.75}},
    ["rbxassetid://84105347355723"] = {name = "Gibbon", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Fly|Ride"] = 105, ["Neon"] = 3.65, ["Neon|Ride"] = 35.93, ["Neon|Fly|Ride"] = 228.33, ["Mega"] = 36.75, ["Mega|Ride"] = 76.13, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://9543194411"] = {name = "Swordfish", prices = {["default"] = 2.1, ["Fly"] = 17.09, ["Ride"] = 15.74, ["Fly|Ride"] = 34.01, ["Neon"] = 2.1, ["Neon|Ride"] = 20.57, ["Neon|Fly|Ride"] = 90.57, ["Mega"] = 51.17, ["Mega|Fly"] = 168.99, ["Mega|Ride"] = 52.49, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://11706157391"] = {name = "Steppe Lion", prices = {["default"] = 2.63, ["Ride"] = 27.48, ["Fly|Ride"] = 1312.5, ["Neon"] = 59.06, ["Neon|Ride"] = 422.45, ["Mega"] = 162.67, ["Mega|Ride"] = 417.38, ["Mega|Fly|Ride"] = 635.92}},
    ["rbxassetid://18119064023"] = {name = "Bald Eagle", prices = {["default"] = 203.39, ["Fly"] = 352.75, ["Ride"] = 400.29, ["Fly|Ride"] = 704.44, ["Neon|Ride"] = 1267.34, ["Neon|Fly|Ride"] = 1338.26}},
    ["rbxassetid://6060991172"] = {name = "Lynx", prices = {["default"] = 19.69, ["Fly"] = 209.9, ["Ride"] = 45.68, ["Fly|Ride"] = 114.19, ["Neon"] = 154.88, ["Neon|Ride"] = 184.24, ["Neon|Fly|Ride"] = 359.09, ["Mega|Ride"] = 730.69, ["Mega|Fly|Ride"] = 1066.35}},
    ["rbxassetid://10614198346"] = {name = "Pomeranian", prices = {["default"] = 2.1, ["Ride"] = 21.71, ["Neon"] = 9.19, ["Neon|Ride"] = 30.18, ["Mega"] = 63, ["Mega|Ride"] = 109.43, ["Mega|Fly|Ride"] = 237.34}},
    ["rbxassetid://13663102008"] = {name = "Angler Fish", prices = {["default"] = 2.1, ["Fly"] = 211.08, ["Ride"] = 65.63, ["Mega"] = 283.81}},
    ["rbxassetid://5067925193"] = {name = "Toy Monkey", prices = {["default"] = 45.87, ["Fly"] = 256.68, ["Ride"] = 42.26, ["Fly|Ride"] = 57.7, ["Neon|Ride"] = 179.82, ["Neon|Fly|Ride"] = 200.69, ["Mega"] = 2534.97, ["Mega|Ride"] = 2100, ["Mega|Fly|Ride"] = 704.52}},
    ["rbxassetid://15698960105"] = {name = "Kookaburra", prices = {["default"] = 63.08, ["Fly"] = 137, ["Ride"] = 71.53, ["Fly|Ride"] = 117.15, ["Neon"] = 380.63, ["Neon|Ride"] = 456.64, ["Neon|Fly|Ride"] = 433.13, ["Mega"] = 3099, ["Mega|Fly|Ride"] = 2086.07}},
    ["rbxassetid://14266900917"] = {name = "Ring-tailed Lemur", prices = {["default"] = 293.04, ["Fly"] = 502.71, ["Ride"] = 422.45, ["Fly|Ride"] = 662.11, ["Neon"] = 1126.88, ["Neon|Ride"] = 983.07, ["Neon|Fly|Ride"] = 1181.25, ["Mega"] = 4929.45, ["Mega|Fly|Ride"] = 3653.42}},
    ["rbxassetid://10467419131"] = {name = "Leopard Cat", prices = {["default"] = 22.3, ["Ride"] = 57.04, ["Neon"] = 77.41, ["Neon|Ride"] = 122.74, ["Mega"] = 364.88, ["Mega|Ride"] = 406.98, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://6498256485"] = {name = "Crab", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 15.74, ["Fly|Ride"] = 61.66, ["Neon"] = 9.19, ["Neon|Fly"] = 70.76, ["Neon|Ride"] = 26.92, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 99.3, ["Mega|Ride"] = 90.55, ["Mega|Fly|Ride"] = 162.67}},
    ["rbxassetid://5721843587"] = {name = "Glyptodon", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 18.87, ["Fly|Ride"] = 82.4, ["Neon"] = 19.29, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 152.99, ["Mega"] = 210, ["Mega|Ride"] = 182.44, ["Mega|Fly|Ride"] = 278.25}},
    ["rbxassetid://13979141397"] = {name = "Giant Anteater", prices = {["default"] = 303.19, ["Ride"] = 335.36, ["Fly|Ride"] = 366.72, ["Neon"] = 1312.5, ["Neon|Ride"] = 1218.05, ["Neon|Fly|Ride"] = 1574.86, ["Mega|Fly|Ride"] = 5784.95}},
    ["rbxassetid://109730629255705"] = {name = "Ruddy Duck", prices = {["default"] = 2.1, ["Neon"] = 6.57, ["Neon|Fly|Ride"] = 118125, ["Mega"] = 39.31, ["Mega|Ride"] = 137.01}},
    ["rbxassetid://6498259006"] = {name = "Clownfish", prices = {["default"] = 3.28, ["Fly"] = 35.4, ["Ride"] = 15.85, ["Fly|Ride"] = 152.99, ["Neon"] = 36.75, ["Neon|Ride"] = 36, ["Neon|Fly|Ride"] = 97.05, ["Mega"] = 190.67, ["Mega|Ride"] = 197.53, ["Mega|Fly|Ride"] = 239.78}},
    ["rbxassetid://11758569695"] = {name = "Amami Rabbit", prices = {["default"] = 15.89, ["Ride"] = 99.21, ["Fly|Ride"] = 281.99, ["Neon"] = 105.63, ["Neon|Ride"] = 228.33, ["Mega"] = 539.51, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 535.45}},
    ["rbxassetid://11505509482"] = {name = "Ice Wolf", prices = {["default"] = 65.45, ["Fly"] = 99.29, ["Ride"] = 77.44, ["Fly|Ride"] = 96.37, ["Neon|Ride"] = 551.25, ["Neon|Fly|Ride"] = 378, ["Mega|Fly|Ride"] = 1611.83}},
    ["rbxassetid://9994480266"] = {name = "Royal Palace Spaniel", prices = {["default"] = 24.44, ["Fly"] = 72.86, ["Ride"] = 24.29, ["Fly|Ride"] = 52.5, ["Neon"] = 138.36, ["Neon|Fly"] = 117.25, ["Neon|Ride"] = 111.57, ["Neon|Fly|Ride"] = 187.16, ["Mega"] = 875.44, ["Mega|Fly|Ride"] = 589.32}},
    ["rbxassetid://100897154120273"] = {name = "Clumpty", prices = {["default"] = 2.1, ["Ride"] = 54.26, ["Neon"] = 2.1, ["Neon|Ride"] = 30.18, ["Mega"] = 15.86, ["Mega|Fly|Ride"] = 445.28}},
    ["rbxassetid://11108831285"] = {name = "Ocelot", prices = {["default"] = 2.1, ["Fly"] = 22.84, ["Ride"] = 19.69, ["Neon"] = 2.1, ["Neon|Ride"] = 39.37, ["Neon|Fly|Ride"] = 66.42, ["Mega"] = 17.07, ["Mega|Ride"] = 48.6, ["Mega|Fly|Ride"] = 104.32}},
    ["rbxassetid://99323773370664"] = {name = "Dire Wolf", prices = {["default"] = 5.24, ["Ride"] = 42, ["Fly|Ride"] = 142.59, ["Neon"] = 15.85, ["Neon|Fly"] = 184.95, ["Neon|Ride"] = 66.23, ["Neon|Fly|Ride"] = 140.12, ["Mega"] = 148.18, ["Mega|Fly"] = 304.84, ["Mega|Ride"] = 225.74, ["Mega|Fly|Ride"] = 315.83}},
    ["rbxassetid://17649307413"] = {name = "Mini Pig", prices = {["default"] = 1876.88, ["Fly"] = 2060.63, ["Ride"] = 1890, ["Fly|Ride"] = 1929.38, ["Neon"] = 6759.06, ["Neon|Ride"] = 5479.45, ["Neon|Fly|Ride"] = 5065.7, ["Mega|Fly|Ride"] = 13636.88}},
    ["rbxassetid://12720029753"] = {name = "Border Collie", prices = {["default"] = 704.44, ["Fly"] = 918.75, ["Ride"] = 704.44, ["Fly|Ride"] = 800.63, ["Neon|Fly|Ride"] = 2040.65, ["Mega"] = 13700.28, ["Mega|Fly|Ride"] = 9575.79}},
    ["rbxassetid://4440866760"] = {name = "Pig", prices = {["default"] = 328.13, ["Fly"] = 420, ["Ride"] = 420, ["Fly|Ride"] = 451.5, ["Neon|Fly"] = 1312.5, ["Neon|Ride"] = 846.57, ["Neon|Fly|Ride"] = 945, ["Mega|Fly|Ride"] = 2493.75}},
    ["rbxassetid://4506925854"] = {name = "Arctic Fox", prices = {["default"] = 305.82, ["Ride"] = 357, ["Fly|Ride"] = 408.19, ["Neon"] = 881.29, ["Neon|Fly"] = 3044.53, ["Neon|Ride"] = 787.5, ["Neon|Fly|Ride"] = 1000.27, ["Mega|Ride"] = 3168.71, ["Mega|Fly|Ride"] = 3802.44}},
    ["rbxassetid://11758575618"] = {name = "Black Moon Bear", prices = {["default"] = 2.1, ["Fly"] = 39.37, ["Ride"] = 15.85, ["Fly|Ride"] = 63.58, ["Neon"] = 4.57, ["Neon|Fly"] = 152.99, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 86.63, ["Mega"] = 40.37, ["Mega|Ride"] = 68.51, ["Mega|Fly|Ride"] = 182.44}},
    ["rbxassetid://15547272520"] = {name = "Christmas Pudding Pup", prices = {["default"] = 131.25, ["Fly"] = 211.23, ["Ride"] = 131.25, ["Fly|Ride"] = 262.5, ["Neon"] = 682.66, ["Neon|Ride"] = 511.88, ["Neon|Fly|Ride"] = 589.58, ["Mega"] = 3802.44, ["Mega|Ride"] = 3154.98, ["Mega|Fly|Ride"] = 2476.69}},
    ["rbxassetid://78519945248690"] = {name = "Zombie Chick", prices = {["default"] = 2.1, ["Fly"] = 65.62, ["Ride"] = 23.15, ["Neon"] = 6.34, ["Neon|Ride"] = 42.37, ["Neon|Fly|Ride"] = 113.19, ["Mega"] = 64.32, ["Mega|Ride"] = 87.94, ["Mega|Fly|Ride"] = 170.63}},
    ["rbxassetid://10357178561"] = {name = "Ibis", prices = {["default"] = 2.1, ["Fly"] = 21.13, ["Ride"] = 16.79, ["Fly|Ride"] = 48.6, ["Neon"] = 6.3, ["Neon|Ride"] = 45.42, ["Neon|Fly|Ride"] = 63.35, ["Mega"] = 183.81, ["Mega|Fly"] = 142.61, ["Mega|Ride"] = 135.21, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://96759122303055"] = {name = "Clubtail Dragonfly", prices = {["default"] = 2.1, ["Neon"] = 3.93, ["Neon|Ride"] = 76.51, ["Neon|Fly|Ride"] = 113.08, ["Mega"] = 23.07, ["Mega|Ride"] = 71.51}},
    ["rbxassetid://12778628897"] = {name = "Karate Gorilla", prices = {["default"] = 55.48, ["Fly|Ride"] = 209.98, ["Neon"] = 213.48, ["Neon|Ride"] = 420, ["Mega"] = 422.5, ["Mega|Ride"] = 720.37, ["Mega|Fly|Ride"] = 721.88}},
    ["rbxassetid://13104121371"] = {name = "Poison Dart Frog", prices = {["default"] = 2.5, ["Fly"] = 65.5, ["Ride"] = 19.29, ["Neon"] = 27.48, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 183.81, ["Mega"] = 80.29, ["Mega|Ride"] = 211.26}},
    ["rbxassetid://71881209536633"] = {name = "Humbug", prices = {["default"] = 2.1, ["Ride"] = 45.94, ["Neon"] = 3.65, ["Neon|Fly"] = 40.15, ["Neon|Ride"] = 27.96, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 19.26, ["Mega|Fly"] = 46.49, ["Mega|Ride"] = 57.05, ["Mega|Fly|Ride"] = 78.75}},
    ["rbxassetid://11109314958"] = {name = "Ghost Wolf", prices = {["default"] = 2.1, ["Fly"] = 32.82, ["Ride"] = 19.03, ["Fly|Ride"] = 48.6, ["Neon"] = 5.92, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 22.14, ["Neon|Fly|Ride"] = 73.5, ["Mega"] = 45.94, ["Mega|Fly"] = 105, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 252.33}},
    ["rbxassetid://16088267136"] = {name = "Wildfire Hawk", prices = {["default"] = 3.94, ["Fly"] = 28.53, ["Ride"] = 25.4, ["Fly|Ride"] = 68.51, ["Neon"] = 35.76, ["Neon|Ride"] = 47.25, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 208.95, ["Mega|Ride"] = 405.61, ["Mega|Fly|Ride"] = 1004.07}},
    ["rbxassetid://16898328648"] = {name = "Preppy Capuchin Monkey", prices = {["default"] = 29.54, ["Ride"] = 52.49, ["Fly|Ride"] = 107.33, ["Neon"] = 25.36, ["Mega"] = 280.97, ["Mega|Ride"] = 549.25, ["Mega|Fly|Ride"] = 422.44}},
    ["rbxassetid://15921713413"] = {name = "Thorny Devil", prices = {["default"] = 5.69, ["Ride"] = 22.31, ["Fly|Ride"] = 211.23, ["Neon"] = 28.88, ["Neon|Fly|Ride"] = 685.02, ["Mega"] = 485.88, ["Mega|Ride"] = 458.07}},
    ["rbxassetid://16441364976"] = {name = "Gold Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 25.72, ["Ride"] = 19.67, ["Fly|Ride"] = 84, ["Neon"] = 3.13, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 36.99, ["Mega|Fly"] = 84.51, ["Mega|Ride"] = 124.95, ["Mega|Fly|Ride"] = 196.39}},
    ["rbxassetid://8077189117"] = {name = "Puffin", prices = {["default"] = 98.16, ["Fly"] = 264.85, ["Ride"] = 123.51, ["Fly|Ride"] = 257.76, ["Neon"] = 591.43, ["Neon|Fly"] = 913.25, ["Neon|Ride"] = 704.44, ["Neon|Fly|Ride"] = 695.01, ["Mega"] = 8449.85, ["Mega|Fly|Ride"] = 2663.82}},
    ["rbxassetid://8663441120"] = {name = "Lunar Tiger", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 15.69, ["Fly|Ride"] = 41.21, ["Neon"] = 3.65, ["Neon|Fly"] = 25.36, ["Neon|Ride"] = 17.63, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 41.21, ["Mega|Fly"] = 67.61, ["Mega|Ride"] = 49.87, ["Mega|Fly|Ride"] = 113.03}},
    ["rbxassetid://17174216294"] = {name = "Skunk", prices = {["default"] = 6.55, ["Fly"] = 26.25, ["Ride"] = 38.83, ["Fly|Ride"] = 106.62, ["Neon"] = 102.38, ["Neon|Ride"] = 126, ["Mega"] = 252.61, ["Mega|Ride"] = 288.75, ["Mega|Fly|Ride"] = 728.44}},
    ["rbxassetid://13981141292"] = {name = "Kiwi", prices = {["default"] = 49.88, ["Ride"] = 51.96, ["Neon"] = 170.63, ["Neon|Ride"] = 422.45, ["Neon|Fly|Ride"] = 414.06, ["Mega"] = 687.75, ["Mega|Ride"] = 682.49, ["Mega|Fly|Ride"] = 826.88}},
    ["rbxassetid://3409443617"] = {name = "Meerkat", prices = {["default"] = 178.5, ["Ride"] = 220.5, ["Fly|Ride"] = 393.75, ["Neon|Ride"] = 721.88, ["Neon|Fly|Ride"] = 965.41, ["Mega|Fly|Ride"] = 2809.65}},
    ["rbxassetid://99042906016947"] = {name = "Seafoam Butterfly", prices = {["default"] = 17.14, ["Neon"] = 102.88, ["Neon|Fly|Ride"] = 282.03, ["Mega"] = 287.44, ["Mega|Ride"] = 406.88, ["Mega|Fly|Ride"] = 1267.49}},
    ["rbxassetid://15504847683"] = {name = "Gingerbread Hare", prices = {["default"] = 7.23, ["Fly"] = 47.25, ["Ride"] = 51.18, ["Fly|Ride"] = 281.99, ["Neon"] = 122.52, ["Neon|Ride"] = 485.63, ["Neon|Fly|Ride"] = 282.03, ["Mega"] = 425.25, ["Mega|Ride"] = 474.21, ["Mega|Fly|Ride"] = 483.67}},
    ["rbxassetid://15302316802"] = {name = "Peppermint Penguin", prices = {["default"] = 984.38, ["Fly"] = 1439.82, ["Ride"] = 1049.99, ["Fly|Ride"] = 1049.99, ["Neon|Ride"] = 3675, ["Neon|Fly|Ride"] = 3213, ["Mega"] = 13882.05, ["Mega|Fly|Ride"] = 11681.25}},
    ["rbxassetid://10318106124"] = {name = "Scarlet Butterfly", prices = {["default"] = 11.64, ["Fly"] = 26.24, ["Ride"] = 21, ["Fly|Ride"] = 51.85, ["Neon"] = 27.54, ["Neon|Fly"] = 61.66, ["Neon|Ride"] = 53.67, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 277.8, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 223.94}},
    ["rbxassetid://14145989411"] = {name = "Toy Poodle", prices = {["default"] = 3.82, ["Fly"] = 13940.55, ["Ride"] = 45.94, ["Neon"] = 23.63, ["Neon|Ride"] = 141.52, ["Neon|Fly|Ride"] = 144.74, ["Mega"] = 198.69, ["Mega|Fly"] = 525, ["Mega|Ride"] = 166.9, ["Mega|Fly|Ride"] = 464.98}},
    ["rbxassetid://82833859118891"] = {name = "Snowy Mammoth", prices = {["default"] = 2.1, ["Ride"] = 24.29, ["Fly|Ride"] = 56.39, ["Neon"] = 6.57, ["Neon|Ride"] = 42.53, ["Neon|Fly|Ride"] = 211.26, ["Mega"] = 93.19, ["Mega|Ride"] = 119.18, ["Mega|Fly|Ride"] = 278.02}},
    ["rbxassetid://12917346501"] = {name = "Happy Duckling", prices = {["default"] = 15.73, ["Fly"] = 43.32, ["Ride"] = 37.28, ["Fly|Ride"] = 126.73, ["Neon"] = 59.07, ["Neon|Ride"] = 97.13, ["Neon|Fly|Ride"] = 195.56, ["Mega"] = 456.68, ["Mega|Ride"] = 422.5, ["Mega|Fly|Ride"] = 438.36}},
    ["rbxassetid://7064993901"] = {name = "2021 Uplift Butterfly", prices = {["default"] = 2.63, ["Fly"] = 28.51, ["Ride"] = 21.84, ["Fly|Ride"] = 45.29, ["Neon"] = 13.42, ["Neon|Ride"] = 30.83, ["Neon|Fly|Ride"] = 70.79, ["Mega"] = 160.12, ["Mega|Ride"] = 131.24, ["Mega|Fly|Ride"] = 179.61}},
    ["rbxassetid://10926054144"] = {name = "Slug", prices = {["default"] = 2.1, ["Ride"] = 27.76, ["Neon"] = 11.64, ["Neon|Fly"] = 31.5, ["Neon|Ride"] = 35.93, ["Neon|Fly|Ride"] = 57.75, ["Mega"] = 94.86, ["Mega|Ride"] = 111.78}},
    ["rbxassetid://11571113906"] = {name = "Glacier Moth", prices = {["default"] = 118.13, ["Ride"] = 183.38, ["Fly|Ride"] = 262.5, ["Neon"] = 2816.64, ["Neon|Fly"] = 761.42, ["Neon|Ride"] = 913.25, ["Neon|Fly|Ride"] = 735, ["Mega|Fly|Ride"] = 3363.05}},
    ["rbxassetid://73641371341710"] = {name = "Ice Cube", prices = {["default"] = 2.1, ["Fly"] = 42.26, ["Ride"] = 22.31, ["Neon"] = 6.57, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 99.75, ["Mega"] = 61.35, ["Mega|Ride"] = 93.06, ["Mega|Fly|Ride"] = 178.5}},
    ["rbxassetid://13077767764"] = {name = "Eel", prices = {["default"] = 10.58, ["Fly"] = 42.26, ["Ride"] = 21.14, ["Neon"] = 19.03, ["Neon|Ride"] = 281.99, ["Mega"] = 164.06, ["Mega|Ride"] = 163.53, ["Mega|Fly|Ride"] = 397.69}},
    ["rbxassetid://134995672989153"] = {name = "Hammerhead Shark", prices = {["default"] = 2.61, ["Fly"] = 49.65, ["Ride"] = 24.29, ["Neon"] = 21.74, ["Neon|Ride"] = 44.38, ["Neon|Fly|Ride"] = 213.51, ["Mega"] = 99.41, ["Mega|Ride"] = 157.6, ["Mega|Fly|Ride"] = 315.94}},
    ["rbxassetid://15555939727"] = {name = "Snow Monkey", prices = {["default"] = 85.31, ["Fly"] = 196.77, ["Ride"] = 170.63, ["Fly|Ride"] = 316.84, ["Neon"] = 422.46, ["Neon|Ride"] = 487.94, ["Neon|Fly|Ride"] = 608.41, ["Mega"] = 1312.5, ["Mega|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 1508.07}},
    ["rbxassetid://11758575992"] = {name = "Water Rabbit", prices = {["default"] = 25.75, ["Ride"] = 281.99, ["Fly|Ride"] = 113.02, ["Neon"] = 228.9, ["Neon|Ride"] = 228.33, ["Neon|Fly|Ride"] = 564.04, ["Mega"] = 794.67, ["Mega|Ride"] = 729.87, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://90987982535884"] = {name = "Great Pyrenees", prices = {["default"] = 18.38, ["Ride"] = 45.94, ["Fly|Ride"] = 91.9, ["Neon"] = 103.51, ["Neon|Ride"] = 120.75, ["Neon|Fly|Ride"] = 259.85, ["Mega"] = 392.44, ["Mega|Ride"] = 444.76, ["Mega|Fly|Ride"] = 471.19}},
    ["rbxassetid://84560154336174"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Neon"] = 3.93, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 24.94, ["Mega|Ride"] = 74.82, ["Mega|Fly|Ride"] = 272.88}},
    ["rbxassetid://4506847061"] = {name = "Reindeer", prices = {["default"] = 47.24, ["Fly"] = 87.94, ["Ride"] = 85.39, ["Fly|Ride"] = 179.81, ["Neon"] = 220.49, ["Neon|Fly"] = 255.57, ["Neon|Ride"] = 269.55, ["Neon|Fly|Ride"] = 327.33, ["Mega"] = 1055.19, ["Mega|Fly|Ride"] = 784.88}},
    ["rbxassetid://98687388677942"] = {name = "Moonpine", prices = {["default"] = 2.1, ["Fly"] = 19.03, ["Ride"] = 13.12, ["Neon"] = 6.57, ["Neon|Ride"] = 23.25, ["Neon|Fly|Ride"] = 588, ["Mega"] = 38.05, ["Mega|Ride"] = 98.44}},
    ["rbxassetid://11109032702"] = {name = "Green Amazon", prices = {["default"] = 13.13, ["Fly"] = 117.48, ["Ride"] = 30.64, ["Fly|Ride"] = 84.5, ["Neon"] = 99.86, ["Neon|Ride"] = 70.76, ["Neon|Fly|Ride"] = 156.33, ["Mega|Fly"] = 844.99, ["Mega|Ride"] = 588.41, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://3743730108"] = {name = "Black Panther", prices = {["default"] = 43.32, ["Ride"] = 80.07, ["Fly|Ride"] = 162.65, ["Neon"] = 527.01, ["Neon|Ride"] = 445.35, ["Neon|Fly|Ride"] = 396.18, ["Mega|Fly|Ride"] = 1680}},
    ["rbxassetid://3181727398"] = {name = "Chocolate Labrador", prices = {["default"] = 2.1, ["Fly"] = 40.14, ["Ride"] = 16.62, ["Fly|Ride"] = 47.25, ["Neon"] = 2.1, ["Neon|Fly"] = 22.91, ["Neon|Ride"] = 15.74, ["Neon|Fly|Ride"] = 42.26, ["Mega"] = 18.36, ["Mega|Ride"] = 35.94, ["Mega|Fly|Ride"] = 141.52}},
    ["rbxassetid://134636987874448"] = {name = "Nebula Snake", prices = {["default"] = 3.54, ["Ride"] = 39.38, ["Fly|Ride"] = 527.61, ["Neon"] = 14.38, ["Neon|Ride"] = 89.25, ["Neon|Fly|Ride"] = 143.84, ["Mega"] = 169.3, ["Mega|Fly|Ride"] = 238.49}},
    ["rbxassetid://13104122150"] = {name = "Hippo", prices = {["default"] = 13.13, ["Ride"] = 61.26, ["Fly|Ride"] = 108.8, ["Neon"] = 95.94, ["Neon|Ride"] = 194.66, ["Neon|Fly|Ride"] = 229.69, ["Mega"] = 459.32, ["Mega|Ride"] = 564.04, ["Mega|Fly|Ride"] = 548.2}},
    ["rbxassetid://103821295208934"] = {name = "Black Rhino", prices = {["default"] = 2.1, ["Ride"] = 21, ["Fly|Ride"] = 211.23, ["Neon"] = 2.1, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 77.84, ["Mega"] = 11.82, ["Mega|Fly"] = 31.5, ["Mega|Ride"] = 38.04, ["Mega|Fly|Ride"] = 331.73}},
    ["rbxassetid://14782580070"] = {name = "Undead Elk", prices = {["default"] = 3.26, ["Fly"] = 210, ["Ride"] = 19.69, ["Fly|Ride"] = 107.33, ["Neon"] = 30.64, ["Neon|Ride"] = 55.13, ["Neon|Fly|Ride"] = 420, ["Mega"] = 210, ["Mega|Fly"] = 787.5, ["Mega|Ride"] = 304.84, ["Mega|Fly|Ride"] = 422.5}},
    ["rbxassetid://8566683782"] = {name = "Giant Blue Scarab", prices = {["default"] = 14.17, ["Ride"] = 32.8, ["Fly|Ride"] = 107.63, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 288.75, ["Mega|Ride"] = 354.9, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://14850232913"] = {name = "Cute-A-Cabra", prices = {["default"] = 3.92, ["Ride"] = 42.26, ["Fly|Ride"] = 77.7, ["Neon"] = 19.67, ["Neon|Ride"] = 77.44, ["Mega"] = 124.09, ["Mega|Ride"] = 226.05, ["Mega|Fly|Ride"] = 277.8}},
    ["rbxassetid://15508248825"] = {name = "Eggnog Dog", prices = {["default"] = 7.87, ["Fly"] = 2112.22, ["Ride"] = 103.67, ["Fly|Ride"] = 276.71, ["Neon"] = 65.63, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 261.97, ["Mega"] = 292.03, ["Mega|Ride"] = 450.99, ["Mega|Fly|Ride"] = 1267.49}},
    ["rbxassetid://17822797244"] = {name = "Orange Betta Fish", prices = {["default"] = 2.1, ["Ride"] = 70.76, ["Fly|Ride"] = 141.52, ["Neon"] = 7.88, ["Neon|Ride"] = 20.37, ["Neon|Fly|Ride"] = 91.91, ["Mega"] = 61.66, ["Mega|Fly"] = 169.01, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 175.38}},
    ["rbxassetid://9922274393"] = {name = "Retired Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://103431939950304"] = {name = "Pink Dog", prices = {["default"] = 2.1, ["Fly"] = 61.66, ["Neon"] = 3.92, ["Neon|Ride"] = 105.63, ["Neon|Fly|Ride"] = 684.93, ["Mega"] = 28.88, ["Mega|Ride"] = 162.75, ["Mega|Fly|Ride"] = 324.29}},
    ["rbxassetid://15227882502"] = {name = "Christmas Future Egg", prices = {["default"] = 15.73}},
    ["rbxassetid://12597276740"] = {name = "Red Sand Dollar", prices = {["default"] = 74.82, ["Fly"] = 102.38, ["Ride"] = 74.82, ["Fly|Ride"] = 118.12, ["Neon"] = 221.8, ["Neon|Ride"] = 277.77, ["Neon|Fly|Ride"] = 609.68, ["Mega|Ride"] = 773.17, ["Mega|Fly|Ride"] = 840.78}},
    ["rbxassetid://136447612467002"] = {name = "Glyptodon Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 52.49, ["Mega"] = 15.74, ["Mega|Ride"] = 45.68}},
    ["rbxassetid://101033810950061"] = {name = "Sea Slug", prices = {["default"] = 511.88, ["Ride"] = 748.13, ["Fly|Ride"] = 1250.44, ["Neon"] = 2394.19, ["Mega"] = 16899.69, ["Mega|Fly|Ride"] = 8225.94}},
    ["rbxassetid://14353536658"] = {name = "Birthday Butterfly 2023", prices = {["default"] = 7.86, ["Fly"] = 52.83, ["Ride"] = 42.26, ["Fly|Ride"] = 77.88, ["Neon"] = 30.83, ["Neon|Ride"] = 104.56, ["Mega|Fly|Ride"] = 564.04}},
    ["rbxassetid://9938967851"] = {name = "Tan Chow-Chow", prices = {["default"] = 3.5, ["Fly"] = 89.12, ["Ride"] = 22.32, ["Fly|Ride"] = 53.81, ["Neon"] = 18.38, ["Neon|Ride"] = 39.37, ["Neon|Fly|Ride"] = 85.32, ["Mega"] = 118.13, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 237.75}},
    ["rbxassetid://14448124117"] = {name = "Chipmunk", prices = {["default"] = 13.12, ["Ride"] = 39.38, ["Fly|Ride"] = 106.32, ["Neon"] = 65.61, ["Neon|Ride"] = 120.41, ["Neon|Fly|Ride"] = 253.47, ["Mega"] = 417.22, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 452.82}},
    ["rbxassetid://13104108894"] = {name = "Lammergeier", prices = {["default"] = 3.76, ["Fly"] = 53.38, ["Ride"] = 28.95, ["Fly|Ride"] = 131.25, ["Neon"] = 141.52, ["Mega"] = 137.01, ["Mega|Fly|Ride"] = 708.75}},
    ["rbxassetid://14446659851"] = {name = "Raccoon", prices = {["default"] = 9.17, ["Neon"] = 74.82, ["Neon|Fly"] = 28023.65, ["Neon|Ride"] = 137, ["Neon|Fly|Ride"] = 551.25, ["Mega"] = 426.72, ["Mega|Ride"] = 449.97, ["Mega|Fly|Ride"] = 516.48}},
    ["rbxassetid://84477079324217"] = {name = "Peachick", prices = {["default"] = 5.24, ["Fly"] = 105, ["Ride"] = 21.9, ["Neon"] = 23.63, ["Neon|Ride"] = 38.59, ["Neon|Fly|Ride"] = 182.68, ["Mega"] = 195.57, ["Mega|Ride"] = 324.29, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://9718162456"] = {name = "Donkey", prices = {["default"] = 2.1, ["Ride"] = 15.73, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 19.03, ["Neon|Fly|Ride"] = 48.6, ["Mega"] = 9.18, ["Mega|Fly"] = 66.41, ["Mega|Ride"] = 28.88}},
    ["rbxassetid://93800993117604"] = {name = "Love Bird", prices = {["default"] = 9.17, ["Fly"] = 70.76, ["Ride"] = 25.07, ["Fly|Ride"] = 63, ["Neon"] = 54.06, ["Neon|Fly"] = 381.29, ["Neon|Ride"] = 88.73, ["Neon|Fly|Ride"] = 210, ["Mega"] = 148.31, ["Mega|Ride"] = 437.07, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://13665143675"] = {name = "Lion Cub", prices = {["default"] = 315, ["Ride"] = 367.5, ["Fly|Ride"] = 461.84, ["Neon"] = 1334.92, ["Neon|Ride"] = 1003.28, ["Neon|Fly|Ride"] = 1036.88, ["Mega|Fly|Ride"] = 3784.99}},
    ["rbxassetid://13883284001"] = {name = "Ice Cream Hermit Crab", prices = {["default"] = 100.47, ["Ride"] = 161.44, ["Fly|Ride"] = 7744.41, ["Neon|Ride"] = 792.35, ["Neon|Fly|Ride"] = 708.75, ["Mega"] = 1826.71, ["Mega|Ride"] = 2006.85, ["Mega|Fly|Ride"] = 1682.98}},
    ["rbxassetid://8938701212"] = {name = "Woodpecker", prices = {["default"] = 2.1, ["Fly"] = 39.97, ["Ride"] = 17.07, ["Fly|Ride"] = 39.37, ["Neon"] = 8.61, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 153, ["Mega|Fly"] = 210.21, ["Mega|Ride"] = 150.01, ["Mega|Fly|Ride"] = 141.52}},
    ["rbxassetid://4800190034"] = {name = "Toucan", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 14.44, ["Fly|Ride"] = 31.5, ["Neon"] = 6.57, ["Neon|Fly"] = 37.79, ["Neon|Ride"] = 23.45, ["Neon|Fly|Ride"] = 77.18, ["Mega"] = 99.75, ["Mega|Fly"] = 126.76, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://15886122789"] = {name = "Deathstalker Scorpion", prices = {["default"] = 2.61, ["Ride"] = 20.08, ["Fly|Ride"] = 98.44, ["Neon"] = 39.38, ["Mega"] = 196.47}},
    ["rbxassetid://12139402705"] = {name = "Sheeeeep", prices = {["default"] = 304.81, ["Ride"] = 282.19, ["Fly|Ride"] = 422.45, ["Neon|Ride"] = 2533.6, ["Neon|Fly|Ride"] = 1540, ["Mega|Fly|Ride"] = 5434.71}},
    ["rbxassetid://7126720389"] = {name = "Hydra", prices = {["default"] = 2.1, ["Fly"] = 18.16, ["Ride"] = 15.43, ["Fly|Ride"] = 34.73, ["Neon"] = 12.59, ["Neon|Fly"] = 152.99, ["Neon|Ride"] = 27.91, ["Neon|Fly|Ride"] = 56.02, ["Mega"] = 105, ["Mega|Ride"] = 143.01, ["Mega|Fly|Ride"] = 212.38}},
    ["rbxassetid://17662289865"] = {name = "Punk Pony", prices = {["default"] = 2.63, ["Ride"] = 70.76, ["Fly|Ride"] = 211.23, ["Neon"] = 22.31, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 456.68, ["Mega"] = 108.94, ["Mega|Ride"] = 118.13}},
    ["rbxassetid://84009422958505"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 144.38, ["Ride"] = 91.87, ["Neon"] = 4.02, ["Neon|Ride"] = 86.61, ["Mega"] = 42.26, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 416.73}},
    ["rbxassetid://9473352533"] = {name = "Space Whale", prices = {["default"] = 14.59, ["Fly"] = 59.07, ["Ride"] = 19.62, ["Fly|Ride"] = 39.35, ["Neon"] = 111.57, ["Neon|Ride"] = 87.14, ["Neon|Fly|Ride"] = 341.25, ["Mega"] = 741.57, ["Mega|Ride"] = 456.68, ["Mega|Fly|Ride"] = 326.49}},
    ["rbxassetid://71528203783155"] = {name = "Pupcake", prices = {["default"] = 60.38, ["Fly"] = 101.07, ["Ride"] = 91.8, ["Fly|Ride"] = 381.29, ["Neon"] = 118.13, ["Neon|Ride"] = 247.15, ["Neon|Fly|Ride"] = 252.33, ["Mega"] = 479.54, ["Mega|Ride"] = 632.7, ["Mega|Fly|Ride"] = 771.16}},
    ["rbxassetid://4440867010"] = {name = "Drake", prices = {["default"] = 26.25, ["Fly"] = 91.86, ["Ride"] = 52.5, ["Fly|Ride"] = 70.76, ["Neon"] = 120.41, ["Neon|Fly"] = 290.07, ["Neon|Ride"] = 141.56, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 974.92, ["Mega|Ride"] = 891.48, ["Mega|Fly|Ride"] = 866.25}},
    ["rbxassetid://9708962205"] = {name = "Parakeet", prices = {["default"] = 2.1, ["Fly"] = 17.05, ["Ride"] = 15.73, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 27.48, ["Neon|Ride"] = 17.63, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 13.11, ["Mega|Fly"] = 76.51, ["Mega|Ride"] = 34.13, ["Mega|Fly|Ride"] = 100.12}},
    ["rbxassetid://4883302468"] = {name = "Shrew", prices = {["default"] = 183.75, ["Fly"] = 285.41, ["Ride"] = 210, ["Fly|Ride"] = 267.9, ["Neon"] = 656.25, ["Neon|Ride"] = 787.5, ["Neon|Fly|Ride"] = 853.13, ["Mega|Fly|Ride"] = 3083.15}},
    ["rbxassetid://11507151679"] = {name = "Irish Elk", prices = {["default"] = 6.24, ["Fly"] = 65.63, ["Ride"] = 35.93, ["Fly|Ride"] = 103.78, ["Neon"] = 78.68, ["Neon|Ride"] = 103.84, ["Mega|Ride"] = 419.99, ["Mega|Fly|Ride"] = 632.7}},
    ["rbxassetid://17163957321"] = {name = "Blue Jay", prices = {["default"] = 2.1, ["Ride"] = 15.75, ["Fly|Ride"] = 59.07, ["Neon"] = 5.24, ["Neon|Ride"] = 262.5, ["Mega"] = 42, ["Mega|Fly"] = 111.57, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 141.56}},
    ["rbxassetid://8705079225"] = {name = "Abyssinian Cat", prices = {["default"] = 2.1, ["Ride"] = 16.02, ["Neon"] = 2.1, ["Neon|Ride"] = 22.84, ["Neon|Fly|Ride"] = 44.6, ["Mega"] = 14.13, ["Mega|Fly"] = 111.98, ["Mega|Ride"] = 40.15, ["Mega|Fly|Ride"] = 137.82}},
    ["rbxassetid://17059483392"] = {name = "Velociraptor", prices = {["default"] = 2.1, ["Ride"] = 20.97, ["Fly|Ride"] = 84.5, ["Neon"] = 9.17, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 152.99, ["Mega"] = 64.31, ["Mega|Ride"] = 148.41, ["Mega|Fly|Ride"] = 213.47}},
    ["rbxassetid://16548686870"] = {name = "Hamster", prices = {["default"] = 9.12, ["Fly"] = 65.63, ["Ride"] = 23.62, ["Fly|Ride"] = 65.45, ["Neon"] = 62.83, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 124.69, ["Mega"] = 327.08, ["Mega|Ride"] = 354.38, ["Mega|Fly|Ride"] = 324.18}},
    ["rbxassetid://13883285383"] = {name = "Castle Hermit Crab", prices = {["default"] = 7.86, ["Neon"] = 27.57, ["Neon|Ride"] = 84, ["Mega"] = 253.52, ["Mega|Ride"] = 213.03, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://82240382561696"] = {name = "Cocoadile", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Neon|Ride"] = 36.75, ["Mega"] = 18.64, ["Mega|Fly"] = 102.38, ["Mega|Ride"] = 73.5, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://74702714943302"] = {name = "Grave Owl", prices = {["default"] = 7.87, ["Ride"] = 25.36, ["Fly|Ride"] = 91.87, ["Neon"] = 28.53, ["Neon|Fly"] = 196.88, ["Neon|Ride"] = 57.01, ["Neon|Fly|Ride"] = 117.24, ["Mega"] = 106.32, ["Mega|Ride"] = 124.68, ["Mega|Fly|Ride"] = 696.29}},
    ["rbxassetid://97556530589327"] = {name = "Bison", prices = {["default"] = 2.1, ["Ride"] = 210, ["Neon"] = 3.52, ["Neon|Ride"] = 31.48, ["Mega"] = 23.45, ["Mega|Ride"] = 56.37, ["Mega|Fly|Ride"] = 609.6}},
    ["rbxassetid://11694855214"] = {name = "Shetland Pony Dark Brown", prices = {["default"] = 2.1, ["Fly"] = 23.25, ["Ride"] = 18.38, ["Fly|Ride"] = 131.25, ["Neon"] = 6.35, ["Neon|Ride"] = 22.84, ["Neon|Fly|Ride"] = 81.18, ["Mega"] = 54.99, ["Mega|Ride"] = 72.19, ["Mega|Fly|Ride"] = 195.57}},
    ["rbxassetid://14398823196"] = {name = "Alpaca", prices = {["default"] = 1627.5, ["Fly"] = 1789.06, ["Ride"] = 2020.55, ["Fly|Ride"] = 1689.77, ["Neon|Ride"] = 7458.89, ["Neon|Fly|Ride"] = 4987.49, ["Mega|Fly|Ride"] = 16899.69}},
    ["rbxassetid://5721843716"] = {name = "Pterodactyl", prices = {["default"] = 2.1, ["Fly"] = 16.02, ["Ride"] = 13.12, ["Fly|Ride"] = 36.75, ["Neon"] = 17.04, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 25.36, ["Neon|Fly|Ride"] = 68.5, ["Mega|Fly|Ride"] = 143.88}},
    ["rbxassetid://82057257613990"] = {name = "Unicorn Ducky", prices = {["default"] = 2.63, ["Ride"] = 21.14, ["Neon"] = 9.18, ["Neon|Ride"] = 107.33, ["Neon|Fly|Ride"] = 105.65, ["Mega"] = 307.85, ["Mega|Ride"] = 153, ["Mega|Fly|Ride"] = 533.57}},
    ["rbxassetid://4708551366"] = {name = "Frog", prices = {["default"] = 6.56, ["Fly"] = 26.92, ["Ride"] = 19.63, ["Fly|Ride"] = 57.01, ["Neon"] = 77.44, ["Neon|Ride"] = 61.64, ["Neon|Fly|Ride"] = 134.14, ["Mega|Ride"] = 832.13, ["Mega|Fly|Ride"] = 1056.24}},
    ["rbxassetid://4800189682"] = {name = "Starfish", prices = {["default"] = 2.1, ["Fly"] = 21.14, ["Ride"] = 13.13, ["Fly|Ride"] = 31.81, ["Neon"] = 3.93, ["Neon|Fly"] = 71.84, ["Neon|Ride"] = 20.57, ["Neon|Fly|Ride"] = 65.5, ["Mega"] = 61.67, ["Mega|Ride"] = 77.44, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://16736753854"] = {name = "Candy Cane Snail", prices = {["default"] = 59.07, ["Ride"] = 117.55, ["Neon"] = 425.25, ["Neon|Ride"] = 761.42}},
    ["rbxassetid://10393730410"] = {name = "Orca", prices = {["default"] = 2.1, ["Fly"] = 94.5, ["Ride"] = 17.07, ["Neon"] = 5.24, ["Neon|Ride"] = 49.65, ["Mega"] = 46.49, ["Mega|Ride"] = 112.88, ["Mega|Fly|Ride"] = 354.38}},
    ["rbxassetid://111642509798043"] = {name = "Toxic Kaijunior", prices = {["default"] = 2.63, ["Fly"] = 72.7, ["Ride"] = 21.71, ["Fly|Ride"] = 118.13, ["Neon"] = 8.46, ["Neon|Ride"] = 38.06, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 77.41, ["Mega|Ride"] = 113.03, ["Mega|Fly|Ride"] = 382.49}},
    ["rbxassetid://14146181621"] = {name = "Tawny Frogmouth", prices = {["default"] = 2.1, ["Ride"] = 84.5, ["Fly|Ride"] = 65.63, ["Neon"] = 16.78, ["Neon|Fly"] = 61.66, ["Neon|Ride"] = 84.5, ["Neon|Fly|Ride"] = 104.57, ["Mega"] = 70.79, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 181.13}},
    ["rbxassetid://9474010501"] = {name = "Ribbon Seal", prices = {["default"] = 2.1, ["Ride"] = 17.14, ["Fly|Ride"] = 43.32, ["Neon"] = 2.63, ["Neon|Ride"] = 24.31, ["Neon|Fly|Ride"] = 60.15, ["Mega"] = 35.44, ["Mega|Fly"] = 422.5, ["Mega|Ride"] = 46.17, ["Mega|Fly|Ride"] = 137.32}},
    ["rbxassetid://6776872152"] = {name = "Red Squirrel", prices = {["default"] = 18.38, ["Fly"] = 52.5, ["Ride"] = 22.32, ["Fly|Ride"] = 50.24, ["Neon"] = 281.71, ["Neon|Ride"] = 113.02, ["Neon|Fly|Ride"] = 93.19, ["Mega|Ride"] = 380.26, ["Mega|Fly|Ride"] = 416.26}},
    ["rbxassetid://84140820920420"] = {name = "Siamese Cat", prices = {["default"] = 1050, ["Ride"] = 1036.54, ["Fly|Ride"] = 1217.99, ["Neon"] = 2587.91, ["Neon|Ride"] = 2560.69, ["Neon|Fly|Ride"] = 2614.5, ["Mega"] = 7766.95, ["Mega|Fly|Ride"] = 8400}},
    ["rbxassetid://3181727773"] = {name = "Bunny", prices = {["default"] = 2.1, ["Fly"] = 15.84, ["Ride"] = 16.23, ["Fly|Ride"] = 36.75, ["Neon"] = 2.1, ["Neon|Fly"] = 38.04, ["Neon|Ride"] = 17.12, ["Neon|Fly|Ride"] = 56.44, ["Mega"] = 49.88, ["Mega|Ride"] = 59.32, ["Mega|Fly|Ride"] = 253.55}},
    ["rbxassetid://17120012859"] = {name = "Praying Mantis", prices = {["default"] = 5.91, ["Ride"] = 87.94, ["Fly|Ride"] = 65.63, ["Neon"] = 82.4, ["Neon|Fly"] = 304.81, ["Neon|Ride"] = 215.25, ["Neon|Fly|Ride"] = 189.68, ["Mega"] = 593.61, ["Mega|Ride"] = 288.75, ["Mega|Fly|Ride"] = 611.63}},
    ["rbxassetid://4440866528"] = {name = "Turkey", prices = {["default"] = 49.88, ["Fly"] = 95.29, ["Ride"] = 77.31, ["Fly|Ride"] = 111.96, ["Neon|Ride"] = 408.73, ["Neon|Fly|Ride"] = 420.72, ["Mega"] = 2893.06, ["Mega|Fly|Ride"] = 1575}},
    ["rbxassetid://9287841987"] = {name = "Black Springer Spaniel", prices = {["default"] = 54.9, ["Fly"] = 99.29, ["Ride"] = 64.84, ["Fly|Ride"] = 205.49, ["Neon"] = 164.77, ["Neon|Ride"] = 145.04, ["Neon|Fly|Ride"] = 704.52, ["Mega"] = 674.94, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 844.99}},
    ["rbxassetid://87613898139280"] = {name = "Ranger Beaver", prices = {["default"] = 11.5, ["Ride"] = 19.69, ["Fly|Ride"] = 91.9, ["Neon"] = 72.19, ["Neon|Ride"] = 101.4, ["Neon|Fly|Ride"] = 133.1, ["Mega"] = 367.5, ["Mega|Ride"] = 452.71, ["Mega|Fly|Ride"] = 367.45}},
    ["rbxassetid://88389663444803"] = {name = "Mirai Moth", prices = {["default"] = 39.37, ["Ride"] = 459.38, ["Neon"] = 91.77, ["Neon|Ride"] = 350.47, ["Neon|Fly|Ride"] = 456.68, ["Mega"] = 210, ["Mega|Fly"] = 226.05, ["Mega|Ride"] = 323.18, ["Mega|Fly|Ride"] = 311.6}},
    ["rbxassetid://128469688002747"] = {name = "Moonlight Moth", prices = {["default"] = 35.41, ["Neon"] = 253.47, ["Neon|Ride"] = 352.75, ["Neon|Fly|Ride"] = 716.62, ["Mega"] = 605.73, ["Mega|Ride"] = 734.1, ["Mega|Fly|Ride"] = 643.53}},
    ["rbxassetid://13936753561"] = {name = "Dylan", prices = {["default"] = 9.19}},
    ["rbxassetid://10606175827"] = {name = "Koi Carp", prices = {["default"] = 5.24, ["Ride"] = 23.25, ["Fly|Ride"] = 57.75, ["Neon"] = 32.74, ["Neon|Ride"] = 84.5, ["Neon|Fly|Ride"] = 281.98, ["Mega"] = 152.12, ["Mega|Ride"] = 192.05, ["Mega|Fly|Ride"] = 606.3}},
    ["rbxassetid://84529929751558"] = {name = "Old King Coal", prices = {["default"] = 2.6, ["Neon"] = 20.08, ["Mega"] = 211.26}},
    ["rbxassetid://11706110842"] = {name = "Snowball Pet", prices = {["default"] = 31.91, ["Fly"] = 76.5, ["Ride"] = 35.81, ["Fly|Ride"] = 95.8, ["Neon"] = 139.41, ["Neon|Ride"] = 126, ["Neon|Fly|Ride"] = 251.66, ["Mega"] = 633.75, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://6404812664"] = {name = "Ladybug", prices = {["default"] = 6.15, ["Fly"] = 20.55, ["Ride"] = 14.44, ["Fly|Ride"] = 36.75, ["Neon"] = 17.07, ["Neon|Fly"] = 37.43, ["Neon|Ride"] = 28.53, ["Neon|Fly|Ride"] = 105.65, ["Mega"] = 153, ["Mega|Fly"] = 228.35, ["Mega|Ride"] = 150.93, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://95046891836017"] = {name = "Clover Cow", prices = {["default"] = 6.57, ["Ride"] = 23.3, ["Fly|Ride"] = 70.74, ["Neon"] = 19.29, ["Neon|Ride"] = 66.55, ["Neon|Fly|Ride"] = 96.12, ["Mega"] = 112.2, ["Mega|Ride"] = 148.51, ["Mega|Fly|Ride"] = 331.64}},
    ["rbxassetid://123759251940984"] = {name = "Oakee Knight", prices = {["default"] = 2.1, ["Neon"] = 3.93}},
    ["rbxassetid://9287842106"] = {name = "Brown Springer Spaniel", prices = {["default"] = 44.62, ["Ride"] = 63.58, ["Fly|Ride"] = 123.37, ["Neon"] = 144.38, ["Neon|Ride"] = 211.23, ["Neon|Fly|Ride"] = 228.85, ["Mega|Ride"] = 776.36, ["Mega|Fly|Ride"] = 1351.98}},
    ["rbxassetid://83890934284839"] = {name = "Zeopod", prices = {["default"] = 2.1, ["Fly"] = 121.02, ["Ride"] = 24.94, ["Fly|Ride"] = 141.52, ["Neon"] = 12.58, ["Neon|Fly"] = 145.69, ["Neon|Ride"] = 141.52, ["Mega"] = 68.51, ["Mega|Fly|Ride"] = 609.68}},
    ["rbxassetid://107096792267421"] = {name = "General Sheepdog", prices = {["default"] = 3.93, ["Ride"] = 78.75, ["Neon"] = 48.6, ["Neon|Ride"] = 139.41, ["Neon|Fly|Ride"] = 315.83, ["Mega"] = 301.88, ["Mega|Ride"] = 443.63, ["Mega|Fly|Ride"] = 441.84}},
    ["rbxassetid://5721844511"] = {name = "Woolly Mammoth", prices = {["default"] = 2.1, ["Ride"] = 17.05, ["Fly|Ride"] = 61.94, ["Neon"] = 25.36, ["Neon|Fly"] = 32.75, ["Neon|Ride"] = 38.43, ["Neon|Fly|Ride"] = 70.76, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 196.47}},
    ["rbxassetid://8143039445"] = {name = "Summer Walrus", prices = {["default"] = 2.63, ["Fly"] = 52.5, ["Ride"] = 16.9, ["Fly|Ride"] = 114.17, ["Neon"] = 57.74, ["Neon|Ride"] = 422.45, ["Neon|Fly|Ride"] = 228.35, ["Mega"] = 157.5, ["Mega|Ride"] = 304.81, ["Mega|Fly|Ride"] = 392.93}},
    ["rbxassetid://136696735147963"] = {name = "Chilling Spider", prices = {["default"] = 3.93, ["Ride"] = 26.25, ["Neon"] = 13.13, ["Neon|Ride"] = 111.57, ["Mega"] = 141.56, ["Mega|Ride"] = 211.26}},
    ["rbxassetid://133768672320906"] = {name = "Catte", prices = {["default"] = 24.3, ["Ride"] = 66.55, ["Fly|Ride"] = 269.32, ["Neon"] = 139.76, ["Neon|Ride"] = 167.94, ["Mega"] = 628.69, ["Mega|Ride"] = 792.35, ["Mega|Fly|Ride"] = 739.37}},
    ["rbxassetid://12139319231"] = {name = "Feesh", prices = {["default"] = 15.06, ["Fly"] = 76.13, ["Ride"] = 45.67, ["Neon"] = 114.19, ["Neon|Ride"] = 590.63, ["Mega"] = 282.07, ["Mega|Ride"] = 580.94, ["Mega|Fly|Ride"] = 655.34}},
    ["rbxassetid://13685039170"] = {name = "Lobster", prices = {["default"] = 13.13, ["Ride"] = 61.66, ["Neon"] = 122.15, ["Neon|Ride"] = 210, ["Mega"] = 431.82, ["Mega|Ride"] = 633.66, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://87668315398037"] = {name = "Mecha R4BBIT", prices = {["default"] = 26.5, ["Ride"] = 152.99, ["Fly|Ride"] = 512.57, ["Neon"] = 97.17, ["Neon|Ride"] = 844.9, ["Mega"] = 454.12, ["Mega|Ride"] = 565.57, ["Mega|Fly|Ride"] = 685.79}},
    ["rbxassetid://120262676323297"] = {name = "Kelp Hunter", prices = {["default"] = 3.92, ["Ride"] = 126.75, ["Neon"] = 15.06, ["Neon|Fly|Ride"] = 91.34, ["Mega"] = 131.25, ["Mega|Ride"] = 336.81, ["Mega|Fly|Ride"] = 173.25}},
    ["rbxassetid://12403864254"] = {name = "Gorilla", prices = {["default"] = 2.1, ["Ride"] = 14.44, ["Fly|Ride"] = 39.37, ["Neon"] = 3.72, ["Neon|Fly"] = 37.17, ["Neon|Ride"] = 40.15, ["Neon|Fly|Ride"] = 114.18, ["Mega"] = 32.82, ["Mega|Ride"] = 113.53, ["Mega|Fly|Ride"] = 209.14}},
    ["rbxassetid://124908510040897"] = {name = "Mistletroll", prices = {["default"] = 2.63, ["Fly"] = 46.2, ["Ride"] = 26.25, ["Fly|Ride"] = 141.52, ["Neon"] = 10.47, ["Neon|Ride"] = 32.82, ["Mega"] = 91.87, ["Mega|Ride"] = 129.94, ["Mega|Fly|Ride"] = 219.17}},
    ["rbxassetid://11189235896"] = {name = "Persian Cat", prices = {["default"] = 2.1, ["Fly"] = 25.36, ["Ride"] = 17.07, ["Fly|Ride"] = 52.5, ["Neon"] = 4.39, ["Neon|Fly"] = 33.12, ["Neon|Ride"] = 20.98, ["Neon|Fly|Ride"] = 105, ["Mega"] = 35.44, ["Mega|Ride"] = 139.41, ["Mega|Fly|Ride"] = 152.98}},
    ["rbxassetid://14457148635"] = {name = "Magma Snail", prices = {["default"] = 2.1, ["Ride"] = 27.96, ["Fly|Ride"] = 118.13, ["Neon"] = 14.44, ["Neon|Ride"] = 43.32, ["Neon|Fly|Ride"] = 263.02, ["Mega"] = 118.13, ["Mega|Ride"] = 150.94, ["Mega|Fly|Ride"] = 297.21}},
    ["rbxassetid://11694853423"] = {name = "Shetland Pony White", prices = {["default"] = 3.29, ["Fly"] = 28.53, ["Ride"] = 17.14, ["Fly|Ride"] = 57.75, ["Neon"] = 70.76, ["Neon|Ride"] = 99.28, ["Mega"] = 456.68, ["Mega|Ride"] = 420.4, ["Mega|Fly|Ride"] = 282.03}},
    ["rbxassetid://4621220568"] = {name = "Rat", prices = {["default"] = 2.63, ["Ride"] = 21.13, ["Fly|Ride"] = 99.28, ["Neon"] = 22.65, ["Neon|Fly"] = 52.42, ["Neon|Ride"] = 42.26, ["Neon|Fly|Ride"] = 85.32, ["Mega|Fly"] = 324.29, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 311.48}},
    ["rbxassetid://8938702150"] = {name = "Pine Marten", prices = {["default"] = 2.1, ["Fly"] = 33.71, ["Ride"] = 19.65, ["Fly|Ride"] = 70.76, ["Neon"] = 15.44, ["Neon|Ride"] = 29.69, ["Neon|Fly|Ride"] = 159.85, ["Mega"] = 131.25, ["Mega|Ride"] = 196.47, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://120359009390464"] = {name = "Turtle Doves", prices = {["default"] = 6.56, ["Ride"] = 55.84, ["Neon"] = 10.06, ["Neon|Fly"] = 437.07, ["Neon|Ride"] = 68.51, ["Neon|Fly|Ride"] = 141.52, ["Mega"] = 95.82, ["Mega|Fly"] = 352.79, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://71032455578324"] = {name = "Chihuahua", prices = {["default"] = 5.71, ["Ride"] = 92.72, ["Fly|Ride"] = 145.68, ["Neon"] = 77.44, ["Neon|Ride"] = 70.79, ["Neon|Fly|Ride"] = 420.4, ["Mega"] = 393.74, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://11505487641"] = {name = "Ram", prices = {["default"] = 50.08, ["Fly"] = 113.02, ["Ride"] = 90.84, ["Fly|Ride"] = 139.13, ["Neon"] = 249.38, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 2534.97, ["Mega|Ride"] = 905.63, ["Mega|Fly|Ride"] = 1035.56}},
    ["rbxassetid://117821626163847"] = {name = "Chanekeh", prices = {["default"] = 2.1, ["Ride"] = 35.44, ["Fly|Ride"] = 57.04, ["Neon"] = 3.29, ["Neon|Ride"] = 31.5, ["Mega"] = 19.69, ["Mega|Ride"] = 49.88, ["Mega|Fly|Ride"] = 139.13}},
    ["rbxassetid://14266737982"] = {name = "Cassowary", prices = {["default"] = 28.88, ["Mega"] = 423.29, ["Mega|Ride"] = 452.17, ["Mega|Fly|Ride"] = 1253.76}},
    ["rbxassetid://13693650831"] = {name = "Leopard Shark", prices = {["default"] = 39.37, ["Ride"] = 93.19, ["Fly|Ride"] = 281.98, ["Neon"] = 273, ["Neon|Fly"] = 1479.19, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 1157.69, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 1187.37}},
    ["rbxassetid://100909868233186"] = {name = "Kappakid", prices = {["default"] = 6.57, ["Fly"] = 190.32, ["Ride"] = 27.88, ["Fly|Ride"] = 1056.12, ["Neon"] = 75.63, ["Neon|Ride"] = 133.09, ["Neon|Fly|Ride"] = 293.65, ["Mega"] = 175.88, ["Mega|Ride"] = 249.38, ["Mega|Fly|Ride"] = 282.03}},
    ["rbxassetid://127061844219486"] = {name = "Patchy Bear", prices = {["default"] = 2.1, ["Fly"] = 157.5, ["Ride"] = 17.07, ["Fly|Ride"] = 32.75, ["Neon"] = 3.87, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 141.52, ["Mega"] = 19.09, ["Mega|Fly"] = 35.41, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 137}},
    ["rbxassetid://6998402749"] = {name = "Merhorse", prices = {["default"] = 2.1, ["Fly"] = 22.3, ["Ride"] = 16.22, ["Fly|Ride"] = 47.25, ["Neon"] = 8.8, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 20.56, ["Neon|Fly|Ride"] = 84, ["Mega"] = 207.03, ["Mega|Fly"] = 109.87, ["Mega|Ride"] = 156.33, ["Mega|Fly|Ride"] = 164.06}},
    ["rbxassetid://3181727196"] = {name = "Beaver", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 16.9, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 91.34, ["Neon|Ride"] = 16.22, ["Neon|Fly|Ride"] = 50.16, ["Mega"] = 25.36, ["Mega|Ride"] = 125.71, ["Mega|Fly|Ride"] = 146.77}},
    ["rbxassetid://10377935981"] = {name = "Badger", prices = {["default"] = 2.1, ["Fly"] = 64.32, ["Ride"] = 17.14, ["Fly|Ride"] = 93.19, ["Neon"] = 2.61, ["Neon|Ride"] = 25.47, ["Mega"] = 32.82, ["Mega|Fly"] = 168, ["Mega|Ride"] = 61.26, ["Mega|Fly|Ride"] = 135.19}},
    ["rbxassetid://118143096743818"] = {name = "Granny Wolf", prices = {["default"] = 2.1, ["Ride"] = 42.26, ["Neon"] = 2.1, ["Neon|Ride"] = 152.99, ["Mega"] = 18.38, ["Mega|Fly|Ride"] = 168.99}},
    ["rbxassetid://18819382634"] = {name = "Singularity Beetle", prices = {["default"] = 3.92, ["Ride"] = 157.5, ["Neon"] = 31.49, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 633.75, ["Mega"] = 274.01, ["Mega|Ride"] = 143.07, ["Mega|Fly|Ride"] = 823.6}},
    ["rbxassetid://13664716167"] = {name = "Ostrich", prices = {["default"] = 6.57, ["Ride"] = 18.38, ["Fly|Ride"] = 154.12, ["Neon"] = 68.52, ["Neon|Ride"] = 76.13, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 346.5, ["Mega|Fly|Ride"] = 422.5}},
    ["rbxassetid://3710822879"] = {name = "Penguin", prices = {["default"] = 4.24, ["Fly"] = 15.91, ["Ride"] = 20.98, ["Fly|Ride"] = 53.58, ["Neon"] = 42.41, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 91.8, ["Mega"] = 536.61, ["Mega|Fly"] = 381.33, ["Mega|Ride"] = 388.19, ["Mega|Fly|Ride"] = 362.29}},
    ["rbxassetid://12778628745"] = {name = "Chef Gorilla", prices = {["default"] = 105, ["Ride"] = 159.95, ["Fly|Ride"] = 131.24, ["Neon"] = 381.29, ["Neon|Ride"] = 522.79, ["Mega"] = 1909.69, ["Mega|Ride"] = 1384.73, ["Mega|Fly|Ride"] = 2097.69}},
    ["rbxassetid://138841259551372"] = {name = "Vermilion Butterfly", prices = {["default"] = 183.75, ["Ride"] = 33.12, ["Fly|Ride"] = 149.56, ["Neon"] = 525, ["Neon|Fly|Ride"] = 564.04, ["Mega"] = 458.42, ["Mega|Fly"] = 648.55, ["Mega|Ride"] = 564.38}},
    ["rbxassetid://3181727125"] = {name = "Snow Puma", prices = {["default"] = 2.1, ["Fly"] = 16.72, ["Ride"] = 15.88, ["Fly|Ride"] = 42.26, ["Neon"] = 2.1, ["Neon|Fly"] = 20.99, ["Neon|Ride"] = 32.75, ["Neon|Fly|Ride"] = 53.76, ["Mega"] = 122.17, ["Mega|Ride"] = 99.3, ["Mega|Fly|Ride"] = 317.63}},
    ["rbxassetid://3181728160"] = {name = "Shiba Inu", prices = {["default"] = 2.1, ["Fly"] = 17.12, ["Ride"] = 14.75, ["Fly|Ride"] = 31.17, ["Neon"] = 2.45, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 16.99, ["Neon|Fly|Ride"] = 38.06, ["Mega"] = 31.54, ["Mega|Fly"] = 141.56, ["Mega|Ride"] = 42, ["Mega|Fly|Ride"] = 139.44}},
    ["rbxassetid://3261465893"] = {name = "Blue Dog", prices = {["default"] = 418.68, ["Fly"] = 606.22, ["Ride"] = 479.47, ["Fly|Ride"] = 1056.12, ["Neon|Fly|Ride"] = 1718.5, ["Mega|Fly|Ride"] = 6901.42}},
    ["rbxassetid://15504846154"] = {name = "Eggnog Hare", prices = {["default"] = 6.87, ["Ride"] = 30.83, ["Fly|Ride"] = 262.5, ["Neon"] = 31.5, ["Neon|Ride"] = 105, ["Mega"] = 272.52, ["Mega|Ride"] = 381.33, ["Mega|Fly|Ride"] = 1267.33}},
    ["rbxassetid://4708551244"] = {name = "Dingo", prices = {["default"] = 2.1, ["Fly"] = 15.94, ["Ride"] = 15.74, ["Fly|Ride"] = 52.5, ["Neon"] = 4.19, ["Neon|Fly"] = 126.75, ["Neon|Ride"] = 15.79, ["Neon|Fly|Ride"] = 33.58, ["Mega"] = 37.91, ["Mega|Ride"] = 48.57, ["Mega|Fly|Ride"] = 99.31}},
    ["rbxassetid://140434791311540"] = {name = "French Bulldog", prices = {["default"] = 57.7, ["Ride"] = 86.61, ["Fly|Ride"] = 189, ["Neon"] = 227.07, ["Neon|Ride"] = 272.87, ["Neon|Fly|Ride"] = 844.99, ["Mega"] = 824.35, ["Mega|Ride"] = 913.36, ["Mega|Fly|Ride"] = 1409.03}},
    ["rbxassetid://5067924710"] = {name = "Monkey", prices = {["default"] = 2.1, ["Fly"] = 16.91, ["Ride"] = 18.09, ["Fly|Ride"] = 69.71, ["Neon"] = 11.54, ["Neon|Fly"] = 66.26, ["Neon|Ride"] = 20.63, ["Neon|Fly|Ride"] = 59.06, ["Mega"] = 103.68, ["Mega|Ride"] = 108.94, ["Mega|Fly|Ride"] = 177.19}},
    ["rbxassetid://73677246948616"] = {name = "Black Tiger", prices = {["default"] = 2.1, ["Ride"] = 21.71, ["Fly|Ride"] = 152.99, ["Neon"] = 2.1, ["Neon|Ride"] = 21.14, ["Neon|Fly|Ride"] = 154.75, ["Mega"] = 14.43, ["Mega|Fly"] = 63, ["Mega|Ride"] = 53.82, ["Mega|Fly|Ride"] = 163.91}},
    ["rbxassetid://17662893972"] = {name = "Pretty Pony", prices = {["default"] = 43.32, ["Ride"] = 52.5, ["Fly|Ride"] = 141.52, ["Neon"] = 157.49, ["Neon|Ride"] = 259.82, ["Neon|Fly|Ride"] = 311.6, ["Mega"] = 980.2, ["Mega|Ride"] = 627.38, ["Mega|Fly|Ride"] = 702.19}},
    ["rbxassetid://16722908853"] = {name = "Dotted Eggy", prices = {["default"] = 2.1, ["Ride"] = 70.76, ["Fly|Ride"] = 65.63, ["Neon"] = 5.24, ["Neon|Ride"] = 141.42, ["Mega"] = 49.88, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 153}},
    ["rbxassetid://3409443896"] = {name = "Wild Boar", prices = {["default"] = 38.06, ["Fly"] = 105.63, ["Ride"] = 59.07, ["Fly|Ride"] = 98.44, ["Neon"] = 168.72, ["Neon|Ride"] = 156.33, ["Mega|Ride"] = 1689.98, ["Mega|Fly|Ride"] = 1055.19}},
    ["rbxassetid://12432807176"] = {name = "Possum", prices = {["default"] = 3.33, ["Neon"] = 29.91, ["Neon|Ride"] = 32.82, ["Mega"] = 193.6, ["Mega|Ride"] = 182.44, ["Mega|Fly|Ride"] = 422.5}},
    ["rbxassetid://94550121082603"] = {name = "Lionfish", prices = {["default"] = 2.63, ["Ride"] = 20.08, ["Neon"] = 10.58, ["Neon|Ride"] = 121.96, ["Neon|Fly|Ride"] = 406.88, ["Mega"] = 98.44, ["Mega|Ride"] = 210, ["Mega|Fly|Ride"] = 563.41}},
    ["rbxassetid://15096097714"] = {name = "Evil Rock", prices = {["default"] = 20.87, ["Ride"] = 152.99, ["Fly|Ride"] = 281.99, ["Neon|Ride"] = 255.63, ["Mega|Ride"] = 2521.32}},
    ["rbxassetid://117664495619345"] = {name = "Fire Foal", prices = {["default"] = 2.1, ["Fly"] = 100.33, ["Ride"] = 18.1, ["Fly|Ride"] = 237.44, ["Neon"] = 3.91, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 97.13, ["Mega"] = 35.44, ["Mega|Ride"] = 80.07, ["Mega|Fly|Ride"] = 267.54}},
    ["rbxassetid://8938701683"] = {name = "Red Cardinal", prices = {["default"] = 2.1, ["Fly"] = 19.03, ["Ride"] = 21, ["Fly|Ride"] = 76.5, ["Neon"] = 11.82, ["Neon|Ride"] = 57.04, ["Neon|Fly|Ride"] = 844.99, ["Mega"] = 301.43, ["Mega|Ride"] = 57.05}},
    ["rbxassetid://12489700965"] = {name = "Tarsier", prices = {["default"] = 9.14, ["Fly"] = 63.38, ["Ride"] = 25.98, ["Fly|Ride"] = 152.99, ["Neon"] = 35.93, ["Neon|Ride"] = 65.62, ["Neon|Fly|Ride"] = 217.88, ["Mega"] = 254.49, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 392.55}},
    ["rbxassetid://11765322595"] = {name = "Gingerbread Reindeer", prices = {["default"] = 6.4, ["Fly"] = 45.68, ["Ride"] = 27.56, ["Fly|Ride"] = 54.91, ["Neon"] = 39.31, ["Neon|Fly"] = 86.63, ["Neon|Ride"] = 28.3, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 282.96, ["Mega|Ride"] = 335.9, ["Mega|Fly|Ride"] = 309.75}},
    ["rbxassetid://16382424275"] = {name = "Nautilus", prices = {["default"] = 32.82, ["Fly"] = 43.63, ["Ride"] = 42.26, ["Fly|Ride"] = 45.93, ["Neon"] = 97.18, ["Neon|Ride"] = 145.69, ["Neon|Fly|Ride"] = 85.32, ["Mega"] = 418.69, ["Mega|Ride"] = 380.21, ["Mega|Fly|Ride"] = 396.72}},
    ["rbxassetid://93997399823425"] = {name = "Chocolate Dutch Guinea Pig", prices = {["default"] = 52.5, ["Ride"] = 84.5, ["Fly|Ride"] = 320.01, ["Neon"] = 533.12, ["Neon|Ride"] = 287.43, ["Neon|Fly|Ride"] = 519.68, ["Mega|Ride"] = 1102.5, ["Mega|Fly|Ride"] = 1270.34}},
    ["rbxassetid://75866760046580"] = {name = "Skelebat", prices = {["default"] = 2.63, ["Ride"] = 40.14, ["Fly|Ride"] = 262.5, ["Neon"] = 15.85, ["Neon|Fly"] = 57.04, ["Neon|Ride"] = 62.99, ["Neon|Fly|Ride"] = 305.69, ["Mega"] = 77.32, ["Mega|Ride"] = 154.88, ["Mega|Fly|Ride"] = 272.34}},
    ["rbxassetid://111661922676557"] = {name = "Momma Moose", prices = {["default"] = 5.23, ["Ride"] = 53.67, ["Fly|Ride"] = 65.63, ["Neon"] = 28.53, ["Neon|Ride"] = 79.24, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 142.58, ["Mega|Fly"] = 282.03, ["Mega|Ride"] = 304.84, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://17059860310"] = {name = "Elasmosaurus", prices = {["default"] = 7.12, ["Fly"] = 71.49, ["Ride"] = 28.53, ["Fly|Ride"] = 1408.86, ["Neon"] = 70.88, ["Neon|Ride"] = 93.62, ["Neon|Fly|Ride"] = 633.68, ["Mega|Ride"] = 392.93, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://10306934599"] = {name = "Camel", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 14.43, ["Fly|Ride"] = 99.29, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 13.26, ["Neon|Fly|Ride"] = 41.2, ["Mega"] = 10.43, ["Mega|Fly"] = 76.13, ["Mega|Ride"] = 21, ["Mega|Fly|Ride"] = 80.07}},
    ["rbxassetid://13104107016"] = {name = "Puffer Fish", prices = {["default"] = 65.63, ["Ride"] = 105.63, ["Fly|Ride"] = 281.99, ["Neon"] = 255.94, ["Neon|Fly"] = 2394.19, ["Neon|Ride"] = 284.82, ["Neon|Fly|Ride"] = 463.83, ["Mega"] = 1127.02, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 1098.49}},
    ["rbxassetid://17183022910"] = {name = "Mole", prices = {["default"] = 2.1, ["Fly|Ride"] = 108.94, ["Neon"] = 3.83, ["Neon|Ride"] = 50.71, ["Mega"] = 39.38, ["Mega|Ride"] = 139.44, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://5721844051"] = {name = "Stegosaurus", prices = {["default"] = 2.1, ["Ride"] = 19.03, ["Fly|Ride"] = 63.37, ["Neon"] = 16.15, ["Neon|Ride"] = 61.66, ["Neon|Fly|Ride"] = 96.12, ["Mega"] = 157.5, ["Mega|Ride"] = 418.66, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://114921997566126"] = {name = "S'mores Raccoon", prices = {["default"] = 76.06, ["Fly"] = 168.99, ["Ride"] = 105, ["Fly|Ride"] = 253.47, ["Neon"] = 237.57, ["Neon|Ride"] = 326.82, ["Neon|Fly|Ride"] = 569.63, ["Mega"] = 1246.88, ["Mega|Ride"] = 903, ["Mega|Fly|Ride"] = 1240.32}},
    ["rbxassetid://93038040448121"] = {name = "Nurse Shark", prices = {["default"] = 2.1, ["Ride"] = 30.83, ["Neon"] = 4.58, ["Neon|Ride"] = 49.74, ["Mega"] = 59.07, ["Mega|Fly"] = 123.01, ["Mega|Ride"] = 153, ["Mega|Fly|Ride"] = 325.34}},
    ["rbxassetid://13936750528"] = {name = "River", prices = {["default"] = 6.57}},
    ["rbxassetid://103142927308458"] = {name = "Black-Footed Ferret", prices = {["default"] = 2.1, ["Fly"] = 68.08, ["Ride"] = 39.38, ["Fly|Ride"] = 262.47, ["Neon"] = 3.82, ["Neon|Fly|Ride"] = 321.57, ["Mega"] = 141.56, ["Mega|Fly"] = 101.07, ["Mega|Ride"] = 107.19, ["Mega|Fly|Ride"] = 582.75}},
    ["rbxassetid://3199974219"] = {name = "Pet Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13803784751"] = {name = "Happy Clam", prices = {["default"] = 119.43, ["Ride"] = 297.03, ["Fly|Ride"] = 456.64, ["Neon"] = 643.12, ["Neon|Ride"] = 786.19, ["Neon|Fly|Ride"] = 723.19, ["Mega"] = 2394.5, ["Mega|Fly|Ride"] = 2296.88}},
    ["rbxassetid://13665210525"] = {name = "Warthog", prices = {["default"] = 6.28, ["Ride"] = 196.88, ["Neon"] = 113.02, ["Neon|Ride"] = 141.52, ["Mega"] = 131.25, ["Mega|Ride"] = 208.04}},
    ["rbxassetid://18515939072"] = {name = "Black Marlin", prices = {["default"] = 2.1, ["Fly"] = 70.76, ["Ride"] = 19.69, ["Neon"] = 6.18, ["Neon|Ride"] = 42.21, ["Neon|Fly|Ride"] = 282.03, ["Mega"] = 32.81, ["Mega|Ride"] = 99.8, ["Mega|Fly|Ride"] = 197.53}},
    ["rbxassetid://16075008092"] = {name = "Fanghorn Tortoise", prices = {["default"] = 3.91, ["Ride"] = 24.94, ["Neon"] = 33.12, ["Neon|Ride"] = 53.82, ["Mega"] = 327.68, ["Mega|Ride"] = 633.75, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://8566684181"] = {name = "Giant Black Scarab", prices = {["default"] = 11.12, ["Fly"] = 103.5, ["Ride"] = 20.52, ["Neon"] = 91.88, ["Neon|Ride"] = 121.47, ["Neon|Fly|Ride"] = 408.19, ["Mega"] = 391.13, ["Mega|Ride"] = 380.26, ["Mega|Fly|Ride"] = 325.5}},
    ["rbxassetid://118691035196137"] = {name = "Shiver Wolf", prices = {["default"] = 17.07, ["Ride"] = 56.44, ["Fly|Ride"] = 99.29, ["Neon"] = 124.68, ["Neon|Ride"] = 197.51, ["Neon|Fly|Ride"] = 283.5, ["Mega"] = 459.38, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 700.3}},
    ["rbxassetid://3743735223"] = {name = "Brown Bear", prices = {["default"] = 136.35, ["Ride"] = 237.63, ["Fly|Ride"] = 274.61, ["Neon"] = 630, ["Neon|Fly"] = 1066.22, ["Neon|Ride"] = 649.69, ["Neon|Fly|Ride"] = 787.5, ["Mega|Ride"] = 2380.76, ["Mega|Fly|Ride"] = 2294.63}},
    ["rbxassetid://3934251801"] = {name = "Sloth", prices = {["default"] = 6.04, ["Fly"] = 17.07, ["Ride"] = 13.12, ["Fly|Ride"] = 34.17, ["Neon"] = 19.29, ["Neon|Fly"] = 98.44, ["Neon|Ride"] = 31.47, ["Neon|Fly|Ride"] = 86.56, ["Mega"] = 704.52, ["Mega|Ride"] = 408.77, ["Mega|Fly|Ride"] = 279.56}},
    ["rbxassetid://12139338880"] = {name = "Frogspawn", prices = {["default"] = 3.91, ["Ride"] = 32.07, ["Fly|Ride"] = 141.52, ["Neon"] = 12.59, ["Neon|Ride"] = 41.52, ["Neon|Fly|Ride"] = 211.26, ["Mega"] = 282.03}},
    ["rbxassetid://8070926551"] = {name = "Snow Leopard", prices = {["default"] = 6.55, ["Fly"] = 228.33, ["Ride"] = 42.26, ["Fly|Ride"] = 422.45, ["Neon"] = 45.93, ["Neon|Ride"] = 38.83, ["Mega"] = 367.5, ["Mega|Ride"] = 406.88, ["Mega|Fly|Ride"] = 836.43}},
    ["rbxassetid://76712147705770"] = {name = "Tuxedo Cat", prices = {["default"] = 43.31, ["Ride"] = 53.67, ["Fly|Ride"] = 141.52, ["Neon"] = 157.49, ["Neon|Fly"] = 422.45, ["Neon|Ride"] = 178.5, ["Neon|Fly|Ride"] = 254.63, ["Mega"] = 787.5, ["Mega|Ride"] = 728.44, ["Mega|Fly|Ride"] = 682.5}},
    ["rbxassetid://15685468962"] = {name = "Tasmanian Devil", prices = {["default"] = 10.24, ["Ride"] = 210, ["Neon"] = 118.13, ["Neon|Ride"] = 564.04, ["Mega"] = 446.41, ["Mega|Ride"] = 1496.25, ["Mega|Fly|Ride"] = 613.6}},
    ["rbxassetid://123288277753363"] = {name = "Tri-horned Treehopper", prices = {["default"] = 280.88, ["Ride"] = 367.49, ["Fly|Ride"] = 328.13, ["Neon"] = 984.31, ["Neon|Ride"] = 1050, ["Neon|Fly|Ride"] = 1349.87, ["Mega"] = 5351.94}},
    ["rbxassetid://6060987821"] = {name = "Yeti", prices = {["default"] = 26.23, ["Fly"] = 141.52, ["Ride"] = 33.84, ["Fly|Ride"] = 61.69, ["Neon"] = 182.67, ["Neon|Ride"] = 98.43, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 1010.63, ["Mega|Ride"] = 913.36, ["Mega|Fly|Ride"] = 658.05}},
    ["rbxassetid://9549841158"] = {name = "Zebra", prices = {["default"] = 2.1, ["Fly"] = 27.61, ["Ride"] = 15.73, ["Fly|Ride"] = 42.24, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 15.74, ["Neon|Fly|Ride"] = 52.49, ["Mega"] = 14.07, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 98.44}},
    ["rbxassetid://13883282884"] = {name = "Hermit Crab", prices = {["default"] = 2.63, ["Ride"] = 45.92, ["Neon"] = 182.7, ["Neon|Ride"] = 69.71, ["Neon|Fly|Ride"] = 200.03, ["Mega"] = 1409.03, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 382.6}},
    ["rbxassetid://92626539723202"] = {name = "Sea Angel", prices = {["default"] = 2.1, ["Ride"] = 31.49, ["Fly|Ride"] = 100.09, ["Neon"] = 13.13, ["Neon|Ride"] = 69.35, ["Neon|Fly|Ride"] = 113.03, ["Mega"] = 89.24, ["Mega|Fly"] = 564.04, ["Mega|Ride"] = 276.94, ["Mega|Fly|Ride"] = 315.51}},
    ["rbxassetid://15848329383"] = {name = "Jellyfish", prices = {["default"] = 597.05, ["Ride"] = 817.43, ["Fly|Ride"] = 2534.66, ["Neon"] = 2112.22, ["Neon|Ride"] = 1689.77, ["Neon|Fly|Ride"] = 2902.54, ["Mega|Fly|Ride"] = 5034.75}},
    ["rbxassetid://5721843846"] = {name = "Sabertooth", prices = {["default"] = 2.1, ["Fly"] = 16.95, ["Ride"] = 17.07, ["Fly|Ride"] = 66.54, ["Neon"] = 15.75, ["Neon|Ride"] = 35.93, ["Neon|Fly|Ride"] = 69.74, ["Mega|Fly|Ride"] = 233.92}},
    ["rbxassetid://9475753090"] = {name = "Albatross", prices = {["default"] = 3.76, ["Fly"] = 15.74, ["Ride"] = 21, ["Fly|Ride"] = 30.83, ["Neon"] = 15.94, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 153, ["Mega"] = 291.54, ["Mega|Fly"] = 291.38, ["Mega|Ride"] = 304.84, ["Mega|Fly|Ride"] = 773.17}},
    ["rbxassetid://96894173636082"] = {name = "Clementine Owl", prices = {["default"] = 3.91, ["Fly"] = 28.53, ["Ride"] = 30.18, ["Fly|Ride"] = 69.71, ["Neon"] = 15.75, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 27.56, ["Neon|Fly|Ride"] = 131.19, ["Mega"] = 113.96, ["Mega|Ride"] = 122.17, ["Mega|Fly|Ride"] = 304.84}},
    ["rbxassetid://10318105683"] = {name = "Orange Butterfly", prices = {["default"] = 52.49, ["Fly"] = 94.5, ["Ride"] = 141.52, ["Fly|Ride"] = 65.63, ["Neon"] = 456.64, ["Neon|Ride"] = 168.99, ["Neon|Fly|Ride"] = 422.5, ["Mega|Ride"] = 843.94, ["Mega|Fly|Ride"] = 598.5}},
    ["rbxassetid://15937689999"] = {name = "Rattlesnake", prices = {["default"] = 2.1, ["Ride"] = 28.04, ["Fly|Ride"] = 99.29, ["Neon"] = 10.48, ["Neon|Ride"] = 57.04, ["Neon|Fly|Ride"] = 210, ["Mega"] = 86.6, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 141.56, ["Mega|Fly|Ride"] = 718.6}},
    ["rbxassetid://10971808447"] = {name = "Evil Basilisk", prices = {["default"] = 3.29, ["Fly"] = 52.49, ["Ride"] = 22.2, ["Fly|Ride"] = 75, ["Neon"] = 35.94, ["Neon|Ride"] = 170.63, ["Mega"] = 704.52, ["Mega|Fly"] = 422.5, ["Mega|Ride"] = 419.99, ["Mega|Fly|Ride"] = 780.94}},
    ["rbxassetid://99104623628550"] = {name = "Snorgle", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 26.23, ["Fly|Ride"] = 70.76, ["Neon"] = 3.92, ["Neon|Ride"] = 34.27, ["Neon|Fly|Ride"] = 99.75, ["Mega"] = 32.82, ["Mega|Ride"] = 103.51, ["Mega|Fly|Ride"] = 378}},
    ["rbxassetid://136705425555561"] = {name = "Emperor Shrimp", prices = {["default"] = 3.94, ["Neon"] = 62.67, ["Neon|Fly|Ride"] = 239.78, ["Mega"] = 245.03}},
    ["rbxassetid://14398819258"] = {name = "Longhorn Cow", prices = {["default"] = 9.16, ["Ride"] = 104.56, ["Neon"] = 47.96, ["Neon|Ride"] = 149.56, ["Mega"] = 243.78, ["Mega|Ride"] = 253.52, ["Mega|Fly|Ride"] = 761.52}},
    ["rbxassetid://4708551284"] = {name = "Koala", prices = {["default"] = 7.7, ["Fly"] = 65.63, ["Ride"] = 17.07, ["Fly|Ride"] = 49.65, ["Neon"] = 44.62, ["Neon|Fly"] = 129.94, ["Neon|Ride"] = 79.22, ["Neon|Fly|Ride"] = 105, ["Mega"] = 609.68, ["Mega|Ride"] = 311.05, ["Mega|Fly|Ride"] = 388.7}},
    ["rbxassetid://4115249264"] = {name = "Zombie Buffalo", prices = {["default"] = 202.43, ["Fly"] = 281.99, ["Ride"] = 210, ["Fly|Ride"] = 236.15, ["Neon"] = 1312.5, ["Neon|Ride"] = 1904.12, ["Neon|Fly|Ride"] = 800.63, ["Mega|Fly|Ride"] = 4011}},
    ["rbxassetid://8939633862"] = {name = "Salamander", prices = {["default"] = 2.1, ["Fly"] = 23.25, ["Ride"] = 16.91, ["Fly|Ride"] = 55.79, ["Neon"] = 36.75, ["Neon|Ride"] = 39.37, ["Neon|Fly|Ride"] = 127.98, ["Mega"] = 175.84, ["Mega|Ride"] = 282.03, ["Mega|Fly|Ride"] = 209.14}},
    ["rbxassetid://7734902431"] = {name = "Halloween White Mummy Cat", prices = {["default"] = 3.93, ["Fly"] = 84.5, ["Ride"] = 20.08, ["Fly|Ride"] = 281.99, ["Neon"] = 11.05, ["Neon|Ride"] = 42.26, ["Neon|Fly|Ride"] = 141.42, ["Mega"] = 137.82, ["Mega|Ride"] = 252.67, ["Mega|Fly|Ride"] = 381.33}},
    ["rbxassetid://115869632070663"] = {name = "Snowball Pug", prices = {["default"] = 28.3, ["Fly"] = 52.5, ["Ride"] = 116.82, ["Fly|Ride"] = 196.88, ["Neon"] = 90.57, ["Neon|Ride"] = 139.41, ["Neon|Fly|Ride"] = 346.48, ["Mega"] = 287.44, ["Mega|Ride"] = 341.24, ["Mega|Fly|Ride"] = 469.23}},
    ["rbxassetid://8077189379"] = {name = "Husky", prices = {["default"] = 35.37, ["Fly"] = 65.63, ["Ride"] = 54.37, ["Fly|Ride"] = 114.06, ["Neon"] = 216.57, ["Neon|Ride"] = 288.75, ["Neon|Fly|Ride"] = 1343.54, ["Mega|Ride"] = 1267.49, ["Mega|Fly|Ride"] = 1169.52}},
    ["rbxassetid://98003529163435"] = {name = "Maine Coon", prices = {["default"] = 9.15, ["Ride"] = 43.29, ["Fly|Ride"] = 131.25, ["Neon"] = 28.82, ["Neon|Ride"] = 78.68, ["Neon|Fly|Ride"] = 223.13, ["Mega"] = 174.34, ["Mega|Fly"] = 282.03, ["Mega|Ride"] = 194.25, ["Mega|Fly|Ride"] = 300.85}},
    ["rbxassetid://12488273089"] = {name = "Yellow-lipped Sea Krait", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 15.75, ["Fly|Ride"] = 59.07, ["Neon"] = 10.58, ["Neon|Ride"] = 86.63, ["Mega"] = 282.03, ["Mega|Fly|Ride"] = 252}},
    ["rbxassetid://96760582519875"] = {name = "Cozy Mistletroll", prices = {["default"] = 6.85, ["Fly"] = 35.93, ["Ride"] = 46.49, ["Fly|Ride"] = 229.68, ["Neon"] = 19.72, ["Neon|Ride"] = 90.83, ["Neon|Fly|Ride"] = 136.49, ["Mega"] = 166.68, ["Mega|Fly"] = 280.97, ["Mega|Ride"] = 153, ["Mega|Fly|Ride"] = 259.88}},
    ["rbxassetid://85229142142232"] = {name = "Bunny Swirl", prices = {["default"] = 69.01, ["Ride"] = 80.29, ["Fly|Ride"] = 210, ["Neon"] = 139.96, ["Neon|Ride"] = 250.69, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 518.44, ["Mega|Ride"] = 574.23, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://121192022038625"] = {name = "Stygian Owl", prices = {["default"] = 2.63, ["Fly"] = 91.88, ["Neon"] = 6.33, ["Neon|Fly"] = 164.07, ["Neon|Ride"] = 30.83, ["Neon|Fly|Ride"] = 151.95, ["Mega"] = 46.64, ["Mega|Ride"] = 118.01, ["Mega|Fly|Ride"] = 308.44}},
    ["rbxassetid://83732262844708"] = {name = "Pain au Chat", prices = {["default"] = 3.94, ["Ride"] = 212.63, ["Neon"] = 42, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 395.05, ["Mega"] = 206.07, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 378.41}},
    ["rbxassetid://12792506715"] = {name = "Goose", prices = {["default"] = 1417.5, ["Ride"] = 1666.69, ["Fly|Ride"] = 1496.25, ["Neon"] = 4506.39, ["Neon|Ride"] = 3150, ["Neon|Fly|Ride"] = 3937.5, ["Mega|Fly|Ride"] = 13097.26}},
    ["rbxassetid://12779257292"] = {name = "Pudding Cat", prices = {["default"] = 9.16, ["Ride"] = 42.24, ["Fly|Ride"] = 90.83, ["Neon"] = 32.82, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 236.25, ["Mega|Ride"] = 288.75, ["Mega|Fly|Ride"] = 425.66}},
    ["rbxassetid://83376259738301"] = {name = "Mrs. Whiskerpips", prices = {["default"] = 2.61, ["Ride"] = 27.57, ["Fly|Ride"] = 51.19, ["Neon"] = 15.85, ["Neon|Ride"] = 35.41, ["Neon|Fly|Ride"] = 76.13, ["Mega"] = 72.19, ["Mega|Fly"] = 126.76, ["Mega|Ride"] = 96.26, ["Mega|Fly|Ride"] = 197.53}},
    ["rbxassetid://110894046614323"] = {name = "Partridge", prices = {["default"] = 12.91, ["Ride"] = 57.04, ["Neon"] = 26.28, ["Neon|Ride"] = 281.99, ["Mega"] = 561.93, ["Mega|Fly|Ride"] = 295.76}},
    ["rbxassetid://114034119324343"] = {name = "Muskrat", prices = {["default"] = 2.1, ["Ride"] = 23.59, ["Fly|Ride"] = 422.45, ["Neon"] = 2.1, ["Neon|Ride"] = 21.19, ["Neon|Fly|Ride"] = 141.56, ["Mega"] = 11.82, ["Mega|Ride"] = 84.5, ["Mega|Fly|Ride"] = 98.94}},
    ["rbxassetid://15547904644"] = {name = "Harp Seal", prices = {["default"] = 78.72, ["Ride"] = 105.63, ["Fly|Ride"] = 422.45, ["Neon"] = 301.88, ["Neon|Ride"] = 460.05, ["Neon|Fly|Ride"] = 503.99, ["Mega"] = 1049.99, ["Mega|Fly"] = 1309.73, ["Mega|Ride"] = 944.99, ["Mega|Fly|Ride"] = 1140.57}},
    ["rbxassetid://14978702254"] = {name = "Scarecrow Cat", prices = {["default"] = 3.82, ["Ride"] = 21.18, ["Fly|Ride"] = 131.25, ["Neon"] = 22.99, ["Neon|Ride"] = 70.76, ["Mega"] = 175.35, ["Mega|Ride"] = 245.06, ["Mega|Fly|Ride"] = 401.38}},
    ["rbxassetid://95871612352029"] = {name = "Cold Cube", prices = {["default"] = 2.1, ["Ride"] = 24.93, ["Neon"] = 9.17, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 113.03, ["Mega|Ride"] = 122.16, ["Mega|Fly|Ride"] = 180.63}},
    ["rbxassetid://114456035353449"] = {name = "Bauble Buddies", prices = {["default"] = 19.67, ["Fly"] = 60.52, ["Ride"] = 44.62, ["Fly|Ride"] = 255.59, ["Neon"] = 99.18, ["Neon|Fly"] = 211.23, ["Neon|Ride"] = 150.94, ["Neon|Fly|Ride"] = 249.38, ["Mega"] = 262.5, ["Mega|Ride"] = 321.57, ["Mega|Fly|Ride"] = 413.44}},
    ["rbxassetid://15383967605"] = {name = "Gingerbread Mouse", prices = {["default"] = 3.93, ["Fly"] = 170.62, ["Ride"] = 28.5, ["Fly|Ride"] = 90.83, ["Neon"] = 23.16, ["Neon|Ride"] = 54.95, ["Neon|Fly|Ride"] = 107.34, ["Mega"] = 141.56, ["Mega|Ride"] = 124.69, ["Mega|Fly|Ride"] = 314.77}},
    ["rbxassetid://11767069383"] = {name = "Woolly Rhino", prices = {["default"] = 39.38, ["Ride"] = 152.99, ["Neon"] = 316.83, ["Neon|Ride"] = 844.9, ["Neon|Fly|Ride"] = 880.04, ["Mega"] = 1267.49, ["Mega|Ride"] = 988.42, ["Mega|Fly|Ride"] = 1370.03}},
    ["rbxassetid://95133623103638"] = {name = "Samoyed", prices = {["default"] = 3.92, ["Ride"] = 57.75, ["Neon"] = 14.8, ["Neon|Ride"] = 83.22, ["Neon|Fly|Ride"] = 137.32, ["Mega"] = 91.86, ["Mega|Ride"] = 208.69, ["Mega|Fly|Ride"] = 242.19}},
    ["rbxassetid://8071236757"] = {name = "St Bernard", prices = {["default"] = 5.24, ["Fly"] = 28.88, ["Ride"] = 21, ["Fly|Ride"] = 54.18, ["Neon"] = 36.52, ["Neon|Ride"] = 73.95, ["Neon|Fly|Ride"] = 122.17, ["Mega"] = 340.86, ["Mega|Ride"] = 328.13, ["Mega|Fly|Ride"] = 366.19}},
    ["rbxassetid://14276930615"] = {name = "Alley Cat", prices = {["default"] = 169.32, ["Ride"] = 195.57, ["Fly|Ride"] = 422.45, ["Neon"] = 628.39, ["Neon|Ride"] = 704.44, ["Neon|Fly|Ride"] = 768.94, ["Mega|Ride"] = 3044.9, ["Mega|Fly|Ride"] = 2697.19}},
    ["rbxassetid://6498256417"] = {name = "Dolphin", prices = {["default"] = 2.1, ["Fly"] = 28.53, ["Ride"] = 20.08, ["Fly|Ride"] = 49.1, ["Neon"] = 10.35, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 21.19, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 105.65, ["Mega|Ride"] = 103.52, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://7734900468"] = {name = "Halloween White Skeleton Dog", prices = {["default"] = 3.59, ["Fly"] = 50.45, ["Ride"] = 23.62, ["Fly|Ride"] = 57.7, ["Neon"] = 18.27, ["Neon|Ride"] = 36.53, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 395.05, ["Mega|Ride"] = 194.36, ["Mega|Fly|Ride"] = 278.24}},
    ["rbxassetid://9982202041"] = {name = "Poodle", prices = {["default"] = 2.1, ["Fly"] = 18.36, ["Ride"] = 12.69, ["Fly|Ride"] = 23.25, ["Neon"] = 2.1, ["Neon|Ride"] = 17.14, ["Neon|Fly|Ride"] = 61.66, ["Mega"] = 9.12, ["Mega|Fly"] = 30.19, ["Mega|Ride"] = 27.56, ["Mega|Fly|Ride"] = 76.13}},
    ["rbxassetid://73671766703168"] = {name = "Pilot Gull", prices = {["default"] = 2.1, ["Fly"] = 38.56, ["Ride"] = 31.69, ["Neon"] = 3.42, ["Neon|Ride"] = 42.26, ["Neon|Fly|Ride"] = 76.51, ["Mega"] = 13.86, ["Mega|Fly"] = 85.32, ["Mega|Ride"] = 35.94, ["Mega|Fly|Ride"] = 153}},
    ["rbxassetid://14146127209"] = {name = "Indian Leopard", prices = {["default"] = 2.1, ["Fly"] = 132.44, ["Ride"] = 21.13, ["Neon"] = 11.33, ["Neon|Ride"] = 36.99, ["Mega"] = 255.94, ["Mega|Ride"] = 189, ["Mega|Fly|Ride"] = 417.22}},
    ["rbxassetid://113558592714438"] = {name = "Seabed Creeper", prices = {["default"] = 45.94, ["Ride"] = 141.52, ["Neon"] = 422.45, ["Neon|Ride"] = 685.13, ["Neon|Fly|Ride"] = 630, ["Mega"] = 422.5, ["Mega|Ride"] = 577.5, ["Mega|Fly|Ride"] = 564.04}},
    ["rbxassetid://4281674713"] = {name = "Bee", prices = {["default"] = 2.1, ["Fly"] = 14.44, ["Ride"] = 15.84, ["Fly|Ride"] = 34.13, ["Neon"] = 9.18, ["Neon|Fly"] = 29.55, ["Neon|Ride"] = 21.13, ["Neon|Fly|Ride"] = 53.82, ["Mega"] = 109.39, ["Mega|Fly"] = 211.26, ["Mega|Ride"] = 107.33, ["Mega|Fly|Ride"] = 171.13}},
    ["rbxassetid://5862774392"] = {name = "Bat", prices = {["default"] = 2.1, ["Fly"] = 37.8, ["Ride"] = 18.62, ["Fly|Ride"] = 59.07, ["Neon"] = 9, ["Neon|Fly"] = 53.82, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 108.94, ["Mega|Fly"] = 183.81, ["Mega|Ride"] = 91.87, ["Mega|Fly|Ride"] = 185.9}},
    ["rbxassetid://18223359092"] = {name = "Birthday Butterfly 2024", prices = {["default"] = 2.61, ["Fly"] = 129.94, ["Ride"] = 26.24, ["Fly|Ride"] = 115.71, ["Neon"] = 15.37, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 126.76, ["Mega"] = 78.37, ["Mega|Fly"] = 213.46, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 185.07}},
    ["rbxassetid://17822765706"] = {name = "Pink Betta Fish", prices = {["default"] = 10.34, ["Fly"] = 65.63, ["Ride"] = 27.48, ["Neon"] = 30.86, ["Neon|Ride"] = 91.34, ["Neon|Fly|Ride"] = 199.11, ["Mega"] = 281.98, ["Mega|Fly"] = 456.68, ["Mega|Ride"] = 238.14, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://14146174264"] = {name = "Rock Pigeon", prices = {["default"] = 3.92, ["Neon"] = 53.48, ["Mega"] = 761.25, ["Mega|Ride"] = 282.03, ["Mega|Fly|Ride"] = 422.5}},
    ["rbxassetid://11758575946"] = {name = "Water Moon Bear", prices = {["default"] = 6.35, ["Fly"] = 61.66, ["Ride"] = 21.13, ["Fly|Ride"] = 61.58, ["Neon"] = 15.68, ["Neon|Fly"] = 196.65, ["Neon|Ride"] = 42.26, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 280.97, ["Mega|Ride"] = 131.18, ["Mega|Fly|Ride"] = 278.85}},
    ["rbxassetid://6498256132"] = {name = "Seahorse", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 15.75, ["Fly|Ride"] = 46.07, ["Neon"] = 12.59, ["Neon|Fly"] = 61.66, ["Neon|Ride"] = 33.12, ["Neon|Fly|Ride"] = 141.52, ["Mega"] = 422.5, ["Mega|Ride"] = 158.32, ["Mega|Fly|Ride"] = 223.91}},
    ["rbxassetid://13664973582"] = {name = "Many Mackerel", prices = {["default"] = 188.01, ["Fly"] = 393.75, ["Ride"] = 249.38, ["Neon"] = 962.12, ["Neon|Ride"] = 1369.87, ["Neon|Fly|Ride"] = 2112.47, ["Mega"] = 3661.97, ["Mega|Fly|Ride"] = 3661.88}},
    ["rbxassetid://114806716799554"] = {name = "Ringmaster Gibbon", prices = {["default"] = 7.88, ["Fly|Ride"] = 105.63, ["Neon"] = 15.99, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 92.96, ["Mega|Ride"] = 304.84, ["Mega|Fly|Ride"] = 336.81}},
    ["rbxassetid://14360917588"] = {name = "Magma Moose", prices = {["default"] = 3.92, ["Ride"] = 19.28, ["Fly|Ride"] = 61.66, ["Neon"] = 17.07, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 127.38, ["Mega"] = 137.32, ["Mega|Ride"] = 242.82, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://18957942216"] = {name = "Starhopper", prices = {["default"] = 3.91, ["Fly|Ride"] = 84.5, ["Neon"] = 13.12, ["Neon|Ride"] = 48.6, ["Neon|Fly|Ride"] = 620.46, ["Mega"] = 197.53, ["Mega|Fly"] = 183.75, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 935.17}},
    ["rbxassetid://3181727071"] = {name = "Puma", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 15.72, ["Fly|Ride"] = 31.5, ["Neon"] = 2.1, ["Neon|Fly"] = 21.14, ["Neon|Ride"] = 15.74, ["Neon|Fly|Ride"] = 39.37, ["Mega"] = 21.14, ["Mega|Fly"] = 84, ["Mega|Ride"] = 34.64, ["Mega|Fly|Ride"] = 101.07}},
    ["rbxassetid://4841039508"] = {name = "Rock", prices = {["default"] = 2.63, ["Fly"] = 19.69, ["Ride"] = 24.3, ["Fly|Ride"] = 46.49, ["Neon"] = 15.1, ["Neon|Fly"] = 183.78, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 95.81, ["Mega"] = 141.48, ["Mega|Ride"] = 106.32, ["Mega|Fly|Ride"] = 221.53}},
    ["rbxassetid://94235745630523"] = {name = "Rainbow Trout", prices = {["default"] = 4.58, ["Fly"] = 35.93, ["Ride"] = 65.63, ["Neon"] = 10.58, ["Neon|Ride"] = 281.99, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 49.66, ["Mega|Ride"] = 422.5, ["Mega|Fly|Ride"] = 1004.07}},
    ["rbxassetid://4440867249"] = {name = "Llama", prices = {["default"] = 57.75, ["Fly"] = 113.02, ["Ride"] = 88.39, ["Fly|Ride"] = 131.25, ["Neon"] = 545.68, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 443.63, ["Mega|Ride"] = 3522.54, ["Mega|Fly|Ride"] = 1706.25}},
    ["rbxassetid://11571113805"] = {name = "Bloodhound", prices = {["default"] = 4.02, ["Fly"] = 78.75, ["Ride"] = 70.76, ["Neon"] = 21.13, ["Neon|Ride"] = 70.8, ["Neon|Fly|Ride"] = 233.44, ["Mega"] = 122.54, ["Mega|Ride"] = 150.94, ["Mega|Fly|Ride"] = 323.23}},
    ["rbxassetid://78423968285099"] = {name = "Wren", prices = {["default"] = 2.1, ["Ride"] = 70.76, ["Fly|Ride"] = 126.75, ["Neon"] = 6.28, ["Neon|Ride"] = 28.53, ["Neon|Fly|Ride"] = 512.63, ["Mega"] = 52.82, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 109.87, ["Mega|Fly|Ride"] = 381.94}},
    ["rbxassetid://110871792705214"] = {name = "Burger Bear", prices = {["default"] = 68.25, ["Fly"] = 141.75, ["Ride"] = 168.98, ["Fly|Ride"] = 176.39, ["Neon"] = 210, ["Neon|Ride"] = 249.38, ["Neon|Fly|Ride"] = 343.88, ["Mega"] = 685.02, ["Mega|Ride"] = 874.58, ["Mega|Fly|Ride"] = 596.23}},
    ["rbxassetid://3181727637"] = {name = "Fennec Fox", prices = {["default"] = 2.1, ["Fly"] = 14.44, ["Ride"] = 15.73, ["Fly|Ride"] = 57.04, ["Neon"] = 2.1, ["Neon|Fly"] = 17.12, ["Neon|Ride"] = 15.43, ["Neon|Fly|Ride"] = 34.65, ["Mega"] = 17.99, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 126}},
    ["rbxassetid://115530716039589"] = {name = "Milk Choccybunny", prices = {["default"] = 2.1, ["Neon"] = 3.56, ["Neon|Fly"] = 40.15, ["Neon|Ride"] = 38.9, ["Mega"] = 28.88, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 153, ["Mega|Fly|Ride"] = 173.14}},
    ["rbxassetid://83001092186817"] = {name = "White Choccybunny", prices = {["default"] = 2.1, ["Fly"] = 42.26, ["Ride"] = 40.69, ["Fly|Ride"] = 105.63, ["Neon"] = 6.55, ["Neon|Ride"] = 42.26, ["Neon|Fly|Ride"] = 211.26, ["Mega"] = 56.39, ["Mega|Ride"] = 113.7, ["Mega|Fly|Ride"] = 246.75}},
    ["rbxassetid://103795616446776"] = {name = "Waffle Wyrm", prices = {["default"] = 2.61, ["Fly"] = 56.46, ["Ride"] = 28.51, ["Fly|Ride"] = 101.33, ["Neon"] = 10.28, ["Neon|Ride"] = 49.87, ["Neon|Fly|Ride"] = 149.63, ["Mega"] = 91.88, ["Mega|Fly"] = 126, ["Mega|Ride"] = 128.86, ["Mega|Fly|Ride"] = 239.72}},
    ["rbxassetid://9982358951"] = {name = "Orangutan", prices = {["default"] = 2.1, ["Ride"] = 14.43, ["Fly|Ride"] = 40.53, ["Neon"] = 2.1, ["Neon|Ride"] = 21.13, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 13.11, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 147}},
    ["rbxassetid://129021417712364"] = {name = "Kage Crow", prices = {["default"] = 6.35, ["Ride"] = 105, ["Fly|Ride"] = 328.13, ["Neon"] = 83.45, ["Neon|Fly"] = 152.99, ["Neon|Ride"] = 113.02, ["Neon|Fly|Ride"] = 141.56, ["Mega"] = 304.84, ["Mega|Ride"] = 456.68, ["Mega|Fly|Ride"] = 407.4}},
    ["rbxassetid://4849941238"] = {name = "Hedgehog", prices = {["default"] = 2480.63, ["Ride"] = 2582.98, ["Fly|Ride"] = 2428.13, ["Neon|Ride"] = 10561.02, ["Neon|Fly|Ride"] = 7218.75}},
    ["rbxassetid://4800190144"] = {name = "Ginger Cat", prices = {["default"] = 2.1, ["Fly"] = 28.84, ["Ride"] = 15.43, ["Fly|Ride"] = 45.42, ["Neon"] = 7.86, ["Neon|Fly"] = 61.64, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 70.88, ["Mega"] = 51.44, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://18119333909"] = {name = "Rodeo Bull", prices = {["default"] = 3.92, ["Neon"] = 15.21, ["Neon|Fly|Ride"] = 228.35, ["Mega"] = 88.74, ["Mega|Fly"] = 656.25, ["Mega|Ride"] = 142.61, ["Mega|Fly|Ride"] = 844.99}},
    ["rbxassetid://11837080223"] = {name = "Highland Cow", prices = {["default"] = 23.24, ["Ride"] = 21.69, ["Fly|Ride"] = 77.37, ["Neon"] = 122.47, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 282.03, ["Mega"] = 368.82, ["Mega|Fly"] = 528.13, ["Mega|Ride"] = 682.5, ["Mega|Fly|Ride"] = 842.89}},
    ["rbxassetid://14398816006"] = {name = "Rooster", prices = {["default"] = 79.22, ["Ride"] = 157.5, ["Neon"] = 144.38, ["Neon|Ride"] = 107.33, ["Neon|Fly|Ride"] = 986.53, ["Mega"] = 627.41, ["Mega|Ride"] = 543.38, ["Mega|Fly|Ride"] = 666.5}},
    ["rbxassetid://3409444089"] = {name = "Hyena", prices = {["default"] = 157.2, ["Fly"] = 281.99, ["Ride"] = 253.47, ["Fly|Ride"] = 437.07, ["Neon"] = 1140.42, ["Neon|Ride"] = 774.38, ["Neon|Fly|Ride"] = 853.13, ["Mega"] = 6337.4, ["Mega|Fly|Ride"] = 2890.34}},
    ["rbxassetid://127067345833475"] = {name = "Hummingbird", prices = {["default"] = 3.92, ["Ride"] = 30.19, ["Fly|Ride"] = 95.06, ["Neon"] = 24.29, ["Neon|Fly"] = 28.53, ["Neon|Ride"] = 107.63, ["Neon|Fly|Ride"] = 115.5, ["Mega"] = 105, ["Mega|Fly"] = 147.9, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://130497948875084"] = {name = "Marabou Stork", prices = {["default"] = 2.1, ["Ride"] = 57.04, ["Fly|Ride"] = 131.25, ["Neon"] = 8.49, ["Mega"] = 75.01, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://127017727552531"] = {name = "Angus Calf", prices = {["default"] = 2.1, ["Ride"] = 42.26, ["Fly|Ride"] = 99.28, ["Neon"] = 6.34, ["Neon|Ride"] = 45.68, ["Neon|Fly|Ride"] = 95.74, ["Mega"] = 63, ["Mega|Fly"] = 141.75, ["Mega|Ride"] = 91.87, ["Mega|Fly|Ride"] = 192.81}},
    ["rbxassetid://12779130089"] = {name = "Sprout Snail", prices = {["default"] = 20.96, ["Ride"] = 55.13, ["Fly|Ride"] = 141.52, ["Neon|Ride"] = 1549.32, ["Mega"] = 476.39, ["Mega|Ride"] = 380.62, ["Mega|Fly|Ride"] = 439.04}},
    ["rbxassetid://117824155556510"] = {name = "Princess Mare", prices = {["default"] = 2.1, ["Ride"] = 52.5, ["Neon"] = 2.1, ["Neon|Ride"] = 26.25, ["Mega"] = 18.38, ["Mega|Fly"] = 84.51, ["Mega|Ride"] = 84.51}},
    ["rbxassetid://122766274014139"] = {name = "Gaelic Fae", prices = {["default"] = 109.62, ["Ride"] = 124.69, ["Fly|Ride"] = 147, ["Neon"] = 452.82, ["Neon|Ride"] = 379.32, ["Neon|Fly|Ride"] = 570.86, ["Mega"] = 1417.5, ["Mega|Fly|Ride"] = 1466.36}},
    ["rbxassetid://17255807019"] = {name = "Weevil", prices = {["default"] = 2.1, ["Ride"] = 32.29, ["Neon"] = 4.59, ["Neon|Ride"] = 151.14, ["Neon|Fly|Ride"] = 282.03, ["Mega"] = 73.8, ["Mega|Ride"] = 122.07}},
    ["rbxassetid://3743720235"] = {name = "Capybara", prices = {["default"] = 35.43, ["Ride"] = 82.67, ["Neon"] = 339.94, ["Neon|Ride"] = 377.87, ["Neon|Fly|Ride"] = 945.34, ["Mega"] = 1831.52, ["Mega|Ride"] = 1562.17}},
    ["rbxassetid://106815320234576"] = {name = "Ehecatl", prices = {["default"] = 2.1, ["Fly"] = 19.06, ["Ride"] = 16.69, ["Fly|Ride"] = 39.34, ["Neon"] = 3.93, ["Neon|Fly"] = 70.76, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 126.76, ["Mega"] = 39.38, ["Mega|Ride"] = 134.73, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://110449571836616"] = {name = "Irish Setter", prices = {["default"] = 2.63, ["Ride"] = 2816.64, ["Neon"] = 11.82, ["Mega"] = 72.19, ["Mega|Ride"] = 124.58, ["Mega|Fly|Ride"] = 357}},
    ["rbxassetid://93751644677101"] = {name = "Winter Doe", prices = {["default"] = 2.63, ["Fly"] = 84.5, ["Ride"] = 39.97, ["Fly|Ride"] = 211.23, ["Neon"] = 24.61, ["Neon|Fly"] = 270.38, ["Neon|Ride"] = 44.63, ["Neon|Fly|Ride"] = 290, ["Mega"] = 105, ["Mega|Ride"] = 295.76, ["Mega|Fly|Ride"] = 304.84}},
    ["rbxassetid://90667836208550"] = {name = "Munchkin Cat", prices = {["default"] = 358.57, ["Fly"] = 544.69, ["Ride"] = 559.13, ["Fly|Ride"] = 704.44, ["Neon"] = 1443.75, ["Neon|Ride"] = 1752.09, ["Neon|Fly|Ride"] = 1973.05, ["Mega"] = 4224.93, ["Mega|Ride"] = 3219.57, ["Mega|Fly|Ride"] = 3346.88}},
    ["rbxassetid://3743734696"] = {name = "Rhino", prices = {["default"] = 27.56, ["Ride"] = 40.68, ["Fly|Ride"] = 105, ["Neon"] = 153.86, ["Neon|Ride"] = 186.38, ["Neon|Fly|Ride"] = 204.94, ["Mega"] = 1071.04, ["Mega|Ride"] = 928.45, ["Mega|Fly|Ride"] = 865.62}},
    ["rbxassetid://7734928397"] = {name = "Halloween Blue Scorpion", prices = {["default"] = 2.1, ["Fly"] = 32.96, ["Ride"] = 17.05, ["Neon"] = 4.56, ["Neon|Ride"] = 28.53, ["Neon|Fly|Ride"] = 99.28, ["Mega"] = 111.57, ["Mega|Fly"] = 105, ["Mega|Ride"] = 70.86, ["Mega|Fly|Ride"] = 141.74}},
    ["rbxassetid://116859365721104"] = {name = "Shadow Dragon Ducky", prices = {["default"] = 9.17, ["Fly"] = 111.57, ["Ride"] = 45.94, ["Fly|Ride"] = 70.76, ["Neon"] = 30.19, ["Neon|Fly"] = 122.16, ["Neon|Ride"] = 81.38, ["Neon|Fly|Ride"] = 186.25, ["Mega"] = 195.57, ["Mega|Fly"] = 886.19, ["Mega|Ride"] = 439.71, ["Mega|Fly|Ride"] = 349.13}},
    ["rbxassetid://6060991084"] = {name = "Musk Ox", prices = {["default"] = 10.55, ["Ride"] = 19.69, ["Fly|Ride"] = 35.93, ["Neon"] = 45.82, ["Neon|Ride"] = 73.95, ["Neon|Fly|Ride"] = 153, ["Mega"] = 564.04, ["Mega|Ride"] = 282.03, ["Mega|Fly|Ride"] = 395.05}},
    ["rbxassetid://119284351481681"] = {name = "Violet Friend", prices = {["default"] = 3.75, ["Neon"] = 9.18, ["Neon|Ride"] = 28.53, ["Mega"] = 39.38, ["Mega|Ride"] = 115.43, ["Mega|Fly|Ride"] = 511.88}},
    ["rbxassetid://10971808356"] = {name = "Basilisk", prices = {["default"] = 2.63, ["Fly"] = 51.18, ["Ride"] = 15.81, ["Fly|Ride"] = 55.13, ["Neon"] = 45.68, ["Neon|Ride"] = 76.94, ["Neon|Fly|Ride"] = 101.06, ["Mega"] = 197.53, ["Mega|Ride"] = 153}},
    ["rbxassetid://3744706727"] = {name = "Platypus", prices = {["default"] = 107.57, ["Ride"] = 125.98, ["Fly|Ride"] = 164.4, ["Neon|Ride"] = 565.69, ["Neon|Fly|Ride"] = 695.63, ["Mega|Fly|Ride"] = 4223.88}},
    ["rbxassetid://12480556316"] = {name = "Black Macaque", prices = {["default"] = 51.19, ["Ride"] = 123.48, ["Neon"] = 152.25, ["Mega|Ride"] = 656.25, ["Mega|Fly|Ride"] = 913.36}},
    ["rbxassetid://4849941000"] = {name = "Dalmatian", prices = {["default"] = 2625, ["Ride"] = 2205, ["Fly|Ride"] = 2228.63, ["Neon"] = 12673.23, ["Neon|Fly|Ride"] = 4725, ["Mega|Fly|Ride"] = 19772.03}},
    ["rbxassetid://139319822015938"] = {name = "Sea Skeleton Panda", prices = {["default"] = 2.1, ["Fly"] = 65625, ["Ride"] = 22.31, ["Fly|Ride"] = 144.38, ["Neon"] = 12.55, ["Neon|Fly"] = 152.99, ["Neon|Ride"] = 49.86, ["Neon|Fly|Ride"] = 184.83, ["Mega"] = 122.07, ["Mega|Fly"] = 282.03, ["Mega|Fly|Ride"] = 282.03}},
    ["rbxassetid://104838807480936"] = {name = "Winter Fawn", prices = {["default"] = 2.1, ["Ride"] = 35.9, ["Neon"] = 10.75, ["Neon|Ride"] = 47.22, ["Neon|Fly|Ride"] = 158.29, ["Mega"] = 90.57, ["Mega|Ride"] = 170.63, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://100705885132301"] = {name = "Cabbit", prices = {["default"] = 1443.75, ["Ride"] = 1408.86, ["Fly|Ride"] = 1391.25, ["Neon|Ride"] = 5327.62, ["Neon|Fly|Ride"] = 5175.55, ["Mega|Ride"] = 15985.01, ["Mega|Fly|Ride"] = 12652.5}},
    ["rbxassetid://12480406935"] = {name = "Binturong", prices = {["default"] = 66.94, ["Neon"] = 563.97, ["Neon|Ride"] = 207.03, ["Neon|Fly|Ride"] = 704.52, ["Mega"] = 1056.24, ["Mega|Ride"] = 844.99, ["Mega|Fly|Ride"] = 1127.02}},
    ["rbxassetid://73245262062822"] = {name = "Prism Snake", prices = {["default"] = 2.1, ["Ride"] = 21.14, ["Fly|Ride"] = 211.23, ["Neon"] = 9, ["Neon|Ride"] = 105.63, ["Neon|Fly|Ride"] = 169.01, ["Mega"] = 147, ["Mega|Fly|Ride"] = 365.54}},
    ["rbxassetid://113717425344888"] = {name = "Magpie", prices = {["default"] = 2.1, ["Ride"] = 32.82, ["Neon"] = 2.63, ["Neon|Fly"] = 59.37, ["Neon|Ride"] = 31.82, ["Mega"] = 19.69, ["Mega|Ride"] = 68.25}},
    ["rbxassetid://10318105900"] = {name = "Purple Butterfly", prices = {["default"] = 115.39, ["Ride"] = 189.06, ["Neon"] = 610.74, ["Neon|Fly|Ride"] = 969.63, ["Mega"] = 8449.85, ["Mega|Fly|Ride"] = 2283.39}},
    ["rbxassetid://95049698731940"] = {name = "Throwback Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15503941919"] = {name = "Arctic Hare", prices = {["default"] = 2.1, ["Ride"] = 70.76, ["Neon"] = 10.28, ["Neon|Ride"] = 42.24, ["Neon|Fly|Ride"] = 153, ["Mega"] = 135.19, ["Mega|Ride"] = 140.44, ["Mega|Fly|Ride"] = 316.88}},
    ["rbxassetid://10274421272"] = {name = "Royal Corgi", prices = {["default"] = 111.57, ["Ride"] = 281.99, ["Neon"] = 435.14, ["Neon|Ride"] = 459.38, ["Neon|Fly|Ride"] = 459.38, ["Mega"] = 3017.44, ["Mega|Ride"] = 2493.75, ["Mega|Fly|Ride"] = 1464.75}},
    ["rbxassetid://13978968837"] = {name = "Bird of Paradise", prices = {["default"] = 2.1, ["Fly"] = 98.44, ["Neon"] = 30.82, ["Neon|Ride"] = 70.35, ["Mega"] = 110.24, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://3261465850"] = {name = "Pink Cat", prices = {["default"] = 288.75, ["Ride"] = 337.32, ["Fly|Ride"] = 341.25, ["Neon"] = 913.25, ["Neon|Ride"] = 1191.75, ["Neon|Fly|Ride"] = 1066.35, ["Mega|Fly|Ride"] = 4264.22}},
    ["rbxassetid://8969010905"] = {name = "Red Fox", prices = {["default"] = 3.45, ["Fly"] = 91.88, ["Ride"] = 22.84, ["Fly|Ride"] = 137, ["Neon"] = 28.88, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 134.13, ["Mega"] = 210.03, ["Mega|Ride"] = 204.92, ["Mega|Fly|Ride"] = 333.38}},
    ["rbxassetid://3181728128"] = {name = "Red Panda", prices = {["default"] = 2.1, ["Fly"] = 14.43, ["Ride"] = 15.85, ["Fly|Ride"] = 43.42, ["Neon"] = 2.9, ["Neon|Fly"] = 37.12, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 65.5, ["Mega"] = 38.06, ["Mega|Ride"] = 60.38, ["Mega|Fly|Ride"] = 152.99}},
    ["rbxassetid://13077769577"] = {name = "Pelican", prices = {["default"] = 984.38, ["Ride"] = 1011.76, ["Fly|Ride"] = 984.38, ["Neon"] = 4414.38, ["Neon|Fly|Ride"] = 6089.78, ["Mega|Fly|Ride"] = 17164.82}},
    ["rbxassetid://115281603518501"] = {name = "DJ Snooze", prices = {["default"] = 3.61, ["Ride"] = 50.93, ["Neon"] = 20.98, ["Mega"] = 111.57, ["Mega|Ride"] = 196.65, ["Mega|Fly|Ride"] = 304.84}},
    ["rbxassetid://111847888001946"] = {name = "Choco Penguin", prices = {["default"] = 6.12, ["Fly"] = 28.88, ["Ride"] = 34.13, ["Fly|Ride"] = 105, ["Neon"] = 16.02, ["Neon|Fly"] = 52.5, ["Neon|Ride"] = 49.65, ["Neon|Fly|Ride"] = 105, ["Mega"] = 137.82, ["Mega|Ride"] = 183.81, ["Mega|Fly|Ride"] = 308.44}},
    ["rbxassetid://4621220487"] = {name = "Panda", prices = {["default"] = 31.49, ["Fly"] = 48.57, ["Ride"] = 35.41, ["Fly|Ride"] = 65.55, ["Neon"] = 154.87, ["Neon|Fly"] = 12600, ["Neon|Ride"] = 190.11, ["Neon|Fly|Ride"] = 236.92, ["Mega|Fly|Ride"] = 892.5}},
    ["rbxassetid://12917347184"] = {name = "Flower Power Duckling", prices = {["default"] = 15.74, ["Fly"] = 65.63, ["Ride"] = 31.69, ["Fly|Ride"] = 98.44, ["Neon"] = 65.63, ["Neon|Ride"] = 82.69, ["Neon|Fly|Ride"] = 139.44, ["Mega|Ride"] = 397.16, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://93775555430694"] = {name = "Pumpkin Friend", prices = {["default"] = 28.67, ["Ride"] = 53.87, ["Fly|Ride"] = 504, ["Neon"] = 103.51, ["Neon|Ride"] = 76.6, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 656.25, ["Mega|Fly|Ride"] = 844.99}},
    ["rbxassetid://83317902236850"] = {name = "Kakapo", prices = {["default"] = 2.1, ["Ride"] = 184.94, ["Fly|Ride"] = 152.98, ["Neon"] = 2.63, ["Neon|Ride"] = 90.2, ["Mega"] = 16.9, ["Mega|Ride"] = 103.52, ["Mega|Fly|Ride"] = 139.44}},
    ["rbxassetid://5862774043"] = {name = "Ghost Bunny", prices = {["default"] = 35.43, ["Fly"] = 52.49, ["Ride"] = 44.04, ["Fly|Ride"] = 99.31, ["Neon"] = 196.88, ["Neon|Fly"] = 288.75, ["Neon|Ride"] = 250.45, ["Neon|Fly|Ride"] = 402.94, ["Mega"] = 3379.94, ["Mega|Fly|Ride"] = 2108.26}},
    ["rbxassetid://10639131895"] = {name = "Spider Crab", prices = {["default"] = 2.1, ["Fly"] = 740.88, ["Ride"] = 19.69, ["Fly|Ride"] = 105}},
    ["rbxassetid://10193736072"] = {name = "Red Crowned Crane", prices = {["default"] = 2.1, ["Fly"] = 48.57, ["Ride"] = 18.36, ["Fly|Ride"] = 45.68, ["Neon"] = 27.41, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 64.32, ["Mega"] = 538.97, ["Mega|Fly|Ride"] = 197.53}},
    ["rbxassetid://13804047294"] = {name = "Arctic Tern", prices = {["default"] = 2.1, ["Ride"] = 32.81, ["Neon"] = 21, ["Neon|Fly|Ride"] = 549.25, ["Mega"] = 187.69}},
    ["rbxassetid://14883937353"] = {name = "Ghost Dog", prices = {["default"] = 21, ["Fly"] = 131.2, ["Ride"] = 61.66, ["Fly|Ride"] = 528.06, ["Neon"] = 94.49, ["Neon|Ride"] = 211.3, ["Neon|Fly|Ride"] = 324.29, ["Mega"] = 598.89, ["Mega|Ride"] = 459.36, ["Mega|Fly|Ride"] = 528.94}},
    ["rbxassetid://103241919688695"] = {name = "2025 Birthday Butterfly", prices = {["default"] = 3.93, ["Fly"] = 65.63, ["Neon"] = 23.87, ["Neon|Ride"] = 105.63, ["Mega"] = 136.33, ["Mega|Fly|Ride"] = 211.26}},
    ["rbxassetid://86594144838863"] = {name = "Tree Frog", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 2.63, ["Neon|Ride"] = 24.33, ["Mega"] = 11.74, ["Mega|Ride"] = 113.03, ["Mega|Fly|Ride"] = 137.01}},
    ["rbxassetid://99048375832409"] = {name = "Shih Tzu", prices = {["default"] = 2.1, ["Fly"] = 34.13, ["Ride"] = 20.08, ["Neon"] = 2.1, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 141.56, ["Mega"] = 12.99, ["Mega|Ride"] = 38.83, ["Mega|Fly|Ride"] = 126.74}},
    ["rbxassetid://6998403122"] = {name = "Kirin", prices = {["default"] = 2.1, ["Fly"] = 31.17, ["Ride"] = 15.74, ["Fly|Ride"] = 39.37, ["Neon"] = 4.57, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 21.13, ["Neon|Fly|Ride"] = 100.49, ["Mega"] = 62.99, ["Mega|Ride"] = 59.3, ["Mega|Fly|Ride"] = 111.57}},
    ["rbxassetid://15930472964"] = {name = "Gila Monster", prices = {["default"] = 2.1, ["Ride"] = 28.88, ["Fly|Ride"] = 5136.99, ["Neon"] = 18.38, ["Neon|Ride"] = 28.53, ["Mega"] = 295.32, ["Mega|Ride"] = 282.03, ["Mega|Fly|Ride"] = 304.84}},
    ["rbxassetid://5721843144"] = {name = "Dilophosaurus", prices = {["default"] = 2.1, ["Fly"] = 70.76, ["Ride"] = 14.43, ["Fly|Ride"] = 48.6, ["Neon"] = 11.19, ["Neon|Fly"] = 239.75, ["Neon|Ride"] = 70.76, ["Neon|Fly|Ride"] = 42.26, ["Mega"] = 190.14, ["Mega|Fly|Ride"] = 276.93}},
    ["rbxassetid://109520235810036"] = {name = "Mini Schnauzer", prices = {["default"] = 70.86, ["Fly|Ride"] = 528.06, ["Neon"] = 170.63, ["Neon|Ride"] = 304.81, ["Neon|Fly|Ride"] = 492.19, ["Mega"] = 970.46, ["Mega|Ride"] = 775.28, ["Mega|Fly|Ride"] = 784.88}},
    ["rbxassetid://3181728229"] = {name = "Snow Cat", prices = {["default"] = 2.1, ["Fly"] = 19.48, ["Ride"] = 18.02, ["Fly|Ride"] = 54.94, ["Neon"] = 2.1, ["Neon|Fly"] = 20.53, ["Neon|Ride"] = 18.27, ["Neon|Fly|Ride"] = 44.73, ["Mega"] = 24.92, ["Mega|Ride"] = 49.1, ["Mega|Fly|Ride"] = 102.38}},
    ["rbxassetid://4506925747"] = {name = "Wolf", prices = {["default"] = 3.14, ["Fly"] = 58, ["Ride"] = 24.93, ["Fly|Ride"] = 68.76, ["Neon"] = 42.26, ["Neon|Fly"] = 84.5, ["Neon|Ride"] = 43.32, ["Neon|Fly|Ride"] = 133.09, ["Mega"] = 522.38, ["Mega|Ride"] = 196.82, ["Mega|Fly|Ride"] = 308.43}},
    ["rbxassetid://5862774473"] = {name = "Albino Bat", prices = {["default"] = 13.02, ["Fly"] = 42.68, ["Ride"] = 20.98, ["Fly|Ride"] = 68.25, ["Neon"] = 42.26, ["Neon|Fly"] = 152.99, ["Neon|Ride"] = 52.45, ["Neon|Fly|Ride"] = 101.07, ["Mega"] = 1267.49, ["Mega|Ride"] = 456.68, ["Mega|Fly|Ride"] = 368.76}},
    ["rbxassetid://14978701751"] = {name = "Scarecrow", prices = {["default"] = 2.61, ["Fly"] = 140.43, ["Ride"] = 39.38, ["Fly|Ride"] = 65.63, ["Neon"] = 12.33, ["Neon|Fly"] = 76.51, ["Neon|Ride"] = 52.83, ["Neon|Fly|Ride"] = 228.35, ["Mega"] = 177.19, ["Mega|Ride"] = 169.01, ["Mega|Fly|Ride"] = 422.5}},
    ["rbxassetid://10235589000"] = {name = "Corgi", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 14.44, ["Fly|Ride"] = 70.76, ["Neon"] = 3.94, ["Neon|Fly"] = 60.9, ["Neon|Ride"] = 18.27, ["Neon|Fly|Ride"] = 61.25, ["Mega"] = 30.19, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 44.94, ["Mega|Fly|Ride"] = 122.07}},
    ["rbxassetid://103710623311342"] = {name = "Ghost Chick", prices = {["default"] = 3.4, ["Ride"] = 28.53, ["Neon"] = 15.04, ["Neon|Ride"] = 78.75, ["Mega"] = 91.88, ["Mega|Fly"] = 735, ["Mega|Ride"] = 137.32, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://4440866423"] = {name = "Cow", prices = {["default"] = 1169.42, ["Fly"] = 1312.5, ["Ride"] = 1438.5, ["Fly|Ride"] = 1397.82, ["Neon"] = 4235.8, ["Neon|Ride"] = 3201.19, ["Neon|Fly|Ride"] = 3517.5, ["Mega|Fly|Ride"] = 9048.38}},
    ["rbxassetid://15093139154"] = {name = "Slime", prices = {["default"] = 68.25, ["Ride"] = 103.69, ["Fly|Ride"] = 196.88, ["Neon"] = 257.25, ["Neon|Ride"] = 422.45, ["Neon|Fly|Ride"] = 338.01, ["Mega"] = 3147.38, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://82170828935980"] = {name = "Dracula Fish", prices = {["default"] = 2.1, ["Fly"] = 63.38, ["Ride"] = 70.76, ["Neon"] = 5.09, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 295.76, ["Mega"] = 44.38, ["Mega|Fly"] = 196.88, ["Mega|Ride"] = 141.56, ["Mega|Fly|Ride"] = 564.04}},
    ["rbxassetid://11109302289"] = {name = "Zombie Wolf", prices = {["default"] = 31.48, ["Ride"] = 42.49, ["Fly|Ride"] = 116.45, ["Neon"] = 226.02, ["Neon|Ride"] = 200.42, ["Neon|Fly|Ride"] = 564.04, ["Mega"] = 2011.67, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 1043.57}},
    ["rbxassetid://15369729071"] = {name = "Nutcracker Squirrel", prices = {["default"] = 3.39, ["Ride"] = 18.27, ["Neon"] = 13.13, ["Neon|Ride"] = 57.63, ["Neon|Fly|Ride"] = 141.56, ["Mega"] = 116.82, ["Mega|Ride"] = 156.33, ["Mega|Fly|Ride"] = 395.05}},
    ["rbxassetid://9800792849"] = {name = "Goat", prices = {["default"] = 337.92, ["Fly"] = 913.25, ["Ride"] = 445.22, ["Fly|Ride"] = 441.47, ["Neon|Ride"] = 1536.54, ["Neon|Fly|Ride"] = 1279.69, ["Mega|Fly|Ride"] = 3465}},
    ["rbxassetid://12509687499"] = {name = "Banded Palm Civet", prices = {["default"] = 2.1, ["Ride"] = 52.5, ["Fly|Ride"] = 182.67, ["Neon"] = 27.39, ["Neon|Ride"] = 92.95, ["Neon|Fly|Ride"] = 141.56, ["Mega"] = 82.22, ["Mega|Fly"] = 282.03, ["Mega|Ride"] = 157.5}},
    ["rbxassetid://10381386150"] = {name = "Rhino Beetle", prices = {["default"] = 2.1, ["Ride"] = 31.5, ["Fly|Ride"] = 45.68, ["Neon"] = 17.07}},
    ["rbxassetid://130734656883878"] = {name = "Merry Mistletroll", prices = {["default"] = 13.12, ["Ride"] = 52.5, ["Fly|Ride"] = 84, ["Neon"] = 92.19, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 336.77, ["Mega|Ride"] = 357.02, ["Mega|Fly|Ride"] = 395.05}},
    ["rbxassetid://15923337068"] = {name = "Oryx", prices = {["default"] = 2.1, ["Ride"] = 42.24, ["Neon"] = 21, ["Mega|Ride"] = 282.03}},
    ["rbxassetid://6245080365"] = {name = "Ox", prices = {["default"] = 2.1, ["Fly"] = 15.78, ["Ride"] = 15.26, ["Fly|Ride"] = 32.69, ["Neon"] = 3.56, ["Neon|Fly"] = 29.58, ["Neon|Ride"] = 15.74, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 15.75, ["Mega|Ride"] = 35.93, ["Mega|Fly|Ride"] = 125.68}},
    ["rbxassetid://13810870050"] = {name = "African Wild Dog", prices = {["default"] = 5757.88, ["Ride"] = 5327.63, ["Fly|Ride"] = 4987.5, ["Neon"] = 31683.05, ["Neon|Fly|Ride"] = 18112.5, ["Mega|Fly|Ride"] = 84357.98}},
    ["rbxassetid://12596400214"] = {name = "Goldfish", prices = {["default"] = 10.49, ["Fly"] = 65.63, ["Ride"] = 56.44, ["Neon"] = 93.19, ["Neon|Ride"] = 141.52, ["Mega"] = 418.04, ["Mega|Ride"] = 311.6, ["Mega|Fly|Ride"] = 732.98}},
    ["rbxassetid://4736656915"] = {name = "Australian Kelpie", prices = {["default"] = 2.63, ["Ride"] = 20.08, ["Fly|Ride"] = 53.45, ["Neon"] = 17.14, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 61.66, ["Mega"] = 141.56, ["Mega|Ride"] = 125.71, ["Mega|Fly|Ride"] = 333.38}},
    ["rbxassetid://3743711305"] = {name = "Crocodile", prices = {["default"] = 501.38, ["Fly"] = 662.19, ["Ride"] = 590.63, ["Fly|Ride"] = 614.25, ["Neon"] = 1549.32, ["Neon|Ride"] = 1575, ["Neon|Fly|Ride"] = 1535.63, ["Mega|Fly|Ride"] = 5503.32}},
    ["rbxassetid://74373220330198"] = {name = "Officer Gibbon", prices = {["default"] = 6.9, ["Neon"] = 17.14, ["Neon|Ride"] = 291.38, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 113.03, ["Mega|Ride"] = 195.57, ["Mega|Fly|Ride"] = 577.5}},
    ["rbxassetid://18508184138"] = {name = "Peregrine Falcon", prices = {["default"] = 3.92, ["Fly"] = 131.25, ["Neon"] = 49.65, ["Neon|Ride"] = 183.81, ["Neon|Fly|Ride"] = 91.34, ["Mega"] = 282.19, ["Mega|Ride"] = 359.62, ["Mega|Fly|Ride"] = 549.25}},
    ["rbxassetid://92389214029179"] = {name = "Kaijunior", prices = {["default"] = 2.63, ["Ride"] = 21, ["Neon"] = 3.92, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 276.94, ["Neon|Fly|Ride"] = 108.81, ["Mega"] = 36.54, ["Mega|Ride"] = 79.22, ["Mega|Fly|Ride"] = 162.69}},
    ["rbxassetid://3409443986"] = {name = "Flamingo", prices = {["default"] = 1006.86, ["Ride"] = 761.25, ["Fly|Ride"] = 799.83, ["Neon|Ride"] = 3196.35, ["Neon|Fly|Ride"] = 2361.18, ["Mega|Fly|Ride"] = 8751.75}},
    ["rbxassetid://126933432685319"] = {name = "Cattuccino", prices = {["default"] = 6.57, ["Ride"] = 52.5, ["Fly|Ride"] = 211.23, ["Neon"] = 19.17, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 210, ["Mega"] = 115.5, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 255.94}},
    ["rbxassetid://11631390464"] = {name = "Ermine", prices = {["default"] = 5.23, ["Fly"] = 70.76, ["Ride"] = 42.24, ["Neon"] = 17.3, ["Neon|Ride"] = 60.33, ["Neon|Fly|Ride"] = 3986.24, ["Mega"] = 158.19, ["Mega|Ride"] = 226.02, ["Mega|Fly|Ride"] = 314.35}},
    ["rbxassetid://4708551221"] = {name = "Emu", prices = {["default"] = 2.1, ["Ride"] = 14.78, ["Neon"] = 11.82, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 76.51, ["Mega"] = 283.16, ["Mega|Ride"] = 150.01, ["Mega|Fly|Ride"] = 194.78}},
    ["rbxassetid://16088266364"] = {name = "Burning Bunny", prices = {["default"] = 31.49, ["Fly"] = 141.52, ["Ride"] = 92.4, ["Fly|Ride"] = 281.99, ["Neon"] = 107.75, ["Neon|Fly"] = 352.75, ["Neon|Ride"] = 141.52, ["Mega|Fly|Ride"] = 674.94}},
    ["rbxassetid://80832101513100"] = {name = "2026 Birthday Butterfly", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 42.26, ["Neon"] = 3.92, ["Neon|Fly"] = 39.38, ["Neon|Fly|Ride"] = 1997.98, ["Mega"] = 22.81, ["Mega|Ride"] = 87.76, ["Mega|Fly|Ride"] = 263.19}},
    ["rbxassetid://14639007389"] = {name = "Caterpillar", prices = {["default"] = 525.13, ["Ride"] = 591.43, ["Fly|Ride"] = 656.25, ["Neon"] = 2966.25, ["Neon|Ride"] = 2006.61, ["Neon|Fly|Ride"] = 2107.98, ["Mega"] = 8731.88, ["Mega|Ride"] = 8905.19, ["Mega|Fly|Ride"] = 7350}},
    ["rbxassetid://82920146813845"] = {name = "Little Lamb", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 52.5, ["Neon"] = 11.58, ["Neon|Ride"] = 66.55, ["Neon|Fly|Ride"] = 236.25, ["Mega"] = 73.5, ["Mega|Ride"] = 169.32, ["Mega|Fly|Ride"] = 255.94}},
    ["rbxassetid://96424154406922"] = {name = "Crimson Cape", prices = {["default"] = 2.1, ["Ride"] = 25.12, ["Neon"] = 2.63, ["Neon|Ride"] = 42.26, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 30.19, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://109008428989602"] = {name = "Pangolin", prices = {["default"] = 2.1, ["Ride"] = 29.35, ["Neon"] = 2.63, ["Neon|Ride"] = 56.44, ["Mega"] = 97.19, ["Mega|Fly"] = 103.52, ["Mega|Ride"] = 59.01, ["Mega|Fly|Ride"] = 228.17}},
    ["rbxassetid://16722909218"] = {name = "Floral Eggy", prices = {["default"] = 2.97, ["Ride"] = 68.25, ["Fly|Ride"] = 105.63, ["Neon"] = 14.16, ["Neon|Ride"] = 50.71}},
    ["rbxassetid://76735046136809"] = {name = "Frostbite Cub", prices = {["default"] = 38.06, ["Fly"] = 152.99, ["Ride"] = 42, ["Fly|Ride"] = 99.29, ["Neon"] = 91.88, ["Neon|Fly"] = 422.45, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 311.6, ["Mega"] = 393.75, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://15684947715"] = {name = "Quokka", prices = {["default"] = 19.66, ["Ride"] = 76.42, ["Fly|Ride"] = 206.72, ["Neon"] = 79.84, ["Neon|Ride"] = 205.49, ["Neon|Fly|Ride"] = 280.97, ["Mega"] = 465.73, ["Mega|Ride"] = 383.25, ["Mega|Fly|Ride"] = 522.84}},
    ["rbxassetid://5721843001"] = {name = "Deinonychus", prices = {["default"] = 2.1, ["Fly"] = 34.65, ["Ride"] = 15.74, ["Fly|Ride"] = 34.13, ["Neon"] = 15.85, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 57.75, ["Mega"] = 306.48, ["Mega|Ride"] = 138.37, ["Mega|Fly|Ride"] = 490.88}},
    ["rbxassetid://16999461770"] = {name = "Inmate Capuchin Monkey", prices = {["default"] = 8.22, ["Ride"] = 32.82, ["Neon"] = 211.03, ["Mega"] = 411.02, ["Mega|Ride"] = 703.46, ["Mega|Fly|Ride"] = 503.5}},
    ["rbxassetid://119664699815373"] = {name = "Frozen Penguin", prices = {["default"] = 2.1, ["Ride"] = 38.04, ["Fly|Ride"] = 259.88, ["Neon"] = 9.14, ["Neon|Ride"] = 28.53, ["Mega"] = 59.17, ["Mega|Ride"] = 104.57, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://5067924307"] = {name = "Business Monkey", prices = {["default"] = 22.3, ["Fly"] = 134.47, ["Ride"] = 26.25, ["Fly|Ride"] = 51.44, ["Neon|Ride"] = 131.24, ["Neon|Fly|Ride"] = 181.5, ["Mega"] = 1050, ["Mega|Ride"] = 577.78, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://126192643157832"] = {name = "Manta Ray", prices = {["default"] = 51.18, ["Neon"] = 134.24, ["Neon|Ride"] = 141.56, ["Mega"] = 352.79, ["Mega|Ride"] = 1970.94, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://4440866911"] = {name = "Silly Duck", prices = {["default"] = 39.34, ["Ride"] = 91.88, ["Fly|Ride"] = 141.52, ["Neon"] = 316.32, ["Neon|Fly"] = 236.24, ["Neon|Ride"] = 308.39, ["Neon|Fly|Ride"] = 396.18, ["Mega|Ride"] = 1298.09, ["Mega|Fly|Ride"] = 1278.12}},
    ["rbxassetid://110544962124445"] = {name = "Cake Friend", prices = {["default"] = 84.88, ["Ride"] = 122.16, ["Fly|Ride"] = 563.97, ["Neon"] = 210, ["Neon|Ride"] = 422.45, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 532.12, ["Mega|Ride"] = 945.09, ["Mega|Fly|Ride"] = 1001.32}},
    ["rbxassetid://16127157068"] = {name = "Rice Cake Rabbit", prices = {["default"] = 15.42, ["Ride"] = 93.85, ["Neon"] = 111.3, ["Neon|Ride"] = 252, ["Mega"] = 1050, ["Mega|Ride"] = 535.53, ["Mega|Fly|Ride"] = 564.04}},
    ["rbxassetid://7734900613"] = {name = "Halloween Evil Dachshund", prices = {["default"] = 6.57, ["Fly"] = 55.12, ["Ride"] = 27.41, ["Fly|Ride"] = 104.99, ["Neon"] = 39.38, ["Neon|Fly"] = 420, ["Neon|Ride"] = 52.53, ["Neon|Fly|Ride"] = 422.5, ["Mega"] = 301.88, ["Mega|Ride"] = 456.68, ["Mega|Fly|Ride"] = 433.29}},
    ["rbxassetid://9664282145"] = {name = "Robot", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 15.64, ["Fly|Ride"] = 52.5, ["Neon"] = 2.1, ["Neon|Ride"] = 28.53, ["Neon|Fly|Ride"] = 53.89, ["Mega"] = 48.18, ["Mega|Ride"] = 62.33, ["Mega|Fly|Ride"] = 145.78}},
    ["rbxassetid://3261465791"] = {name = "Pink Egg", prices = {["default"] = 874.13}},
    ["rbxassetid://126725051633301"] = {name = "Headless Horse", prices = {["default"] = 47.25, ["Ride"] = 57.04, ["Fly|Ride"] = 210, ["Neon"] = 105, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 290, ["Mega"] = 393.75, ["Mega|Ride"] = 498.75, ["Mega|Fly|Ride"] = 558.16}},
    ["rbxassetid://88554799028713"] = {name = "Sneak Weasel", prices = {["default"] = 2.1, ["Ride"] = 56.44, ["Neon"] = 3.73, ["Neon|Ride"] = 27.48, ["Neon|Fly|Ride"] = 70.79, ["Mega"] = 31.49, ["Mega|Ride"] = 65.63}},
    ["rbxassetid://14639008203"] = {name = "English Sheepdog", prices = {["default"] = 22.68, ["Ride"] = 86.63, ["Fly|Ride"] = 216.86, ["Neon"] = 133.88, ["Neon|Ride"] = 228.33, ["Neon|Fly|Ride"] = 544.69, ["Mega"] = 711.38, ["Mega|Ride"] = 719.96, ["Mega|Fly|Ride"] = 643.13}},
    ["rbxassetid://133131190079833"] = {name = "Oakee", prices = {["default"] = 2.1, ["Neon"] = 3.29, ["Mega"] = 21, ["Mega|Ride"] = 137.01}},
    ["rbxassetid://79856043024325"] = {name = "Chestnut Glyptodon", prices = {["default"] = 2.1, ["Neon"] = 3.56, ["Neon|Ride"] = 24.94, ["Mega"] = 14.44, ["Mega|Ride"] = 104.57, ["Mega|Fly|Ride"] = 366.52}},
    ["rbxassetid://12720028898"] = {name = "Hare", prices = {["default"] = 108.94, ["Ride"] = 129.94, ["Fly|Ride"] = 210, ["Neon"] = 472.49, ["Neon|Ride"] = 456.63, ["Neon|Fly|Ride"] = 568.4, ["Mega|Ride"] = 2211.77, ["Mega|Fly|Ride"] = 1903.13}},
    ["rbxassetid://16897788024"] = {name = "Capuchin Monkey", prices = {["default"] = 2.1, ["Fly"] = 103.69, ["Ride"] = 28.53, ["Fly|Ride"] = 152.99, ["Neon"] = 7.64, ["Neon|Ride"] = 24.3, ["Neon|Fly|Ride"] = 142.61, ["Mega"] = 95.82, ["Mega|Ride"] = 168.98, ["Mega|Fly|Ride"] = 280.97}},
    ["rbxassetid://121639546210522"] = {name = "Amber Butterfly", prices = {["default"] = 2.1, ["Fly"] = 38.83, ["Ride"] = 17.07, ["Fly|Ride"] = 86.62, ["Neon"] = 4.6, ["Neon|Ride"] = 21.14, ["Neon|Fly|Ride"] = 105.62, ["Mega"] = 28.88, ["Mega|Fly"] = 84.51, ["Mega|Ride"] = 103.69, ["Mega|Fly|Ride"] = 165.37}},
    ["rbxassetid://79005166120532"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Neon"] = 3.93, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 24.94, ["Mega|Ride"] = 74.82, ["Mega|Fly|Ride"] = 272.88}},
    ["rbxassetid://138741319376538"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 144.38, ["Ride"] = 91.87, ["Neon"] = 4.02, ["Neon|Ride"] = 86.61, ["Mega"] = 42.26, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 416.73}},
    ["rbxassetid://133558151150234"] = {name = "Black Widow", prices = {["default"] = 28.88, ["Ride"] = 105.63, ["Fly|Ride"] = 304.81, ["Neon"] = 281.99, ["Neon|Ride"] = 228.33, ["Neon|Fly|Ride"] = 287.73, ["Mega"] = 1370.03, ["Mega|Ride"] = 1214.69, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://122945704087152"] = {name = "Chilling Spider", prices = {["default"] = 3.93, ["Ride"] = 26.25, ["Neon"] = 13.13, ["Neon|Ride"] = 111.57, ["Mega"] = 141.56, ["Mega|Ride"] = 211.26}},
    ["rbxassetid://1373237029"] = {name = "Big Head Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://2657668946"] = {name = "Cure All Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://1373237971"] = {name = "Grow Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4315743582"] = {name = "Honey Badger", prices = {["default"] = 334.69, ["Ride"] = 341.25, ["Fly|Ride"] = 474.9, ["Neon"] = 1408.86, ["Neon|Ride"] = 1312.5, ["Neon|Fly|Ride"] = 3168.71, ["Mega|Fly|Ride"] = 3543.75}},
    ["rbxassetid://1373208271"] = {name = "Hyperspeed Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4047157976"] = {name = "Fly Potion", prices = {["default"] = 69.44}},
    ["rbxassetid://3342628435"] = {name = "Ride Potion", prices = {["default"] = 38.07}},
    ["rbxassetid://1509389697"] = {name = "Adopt Me Boy Scooter", prices = {["default"] = 17.07}},
    ["rbxassetid://1509384540"] = {name = "Adopt Me Girl Scooter", prices = {["default"] = 20.57}},
    ["rbxassetid://1256627798"] = {name = "Adopt Me Snowboard 1", prices = {["default"] = 43.3}},
    ["rbxassetid://1256627585"] = {name = "Adopt Me Snowboard 2", prices = {["default"] = 59.07}},
    ["rbxassetid://2782643682"] = {name = "Axel", prices = {["default"] = 11.82}},
    ["rbxassetid://3009779146"] = {name = "Banana Car", prices = {["default"] = 3.92}},
    ["rbxassetid://1306904296"] = {name = "Bathtub", prices = {["default"] = 219.19}},
    ["rbxassetid://1307341557"] = {name = "Bethink Skateboard", prices = {["default"] = 16.05}},
    ["rbxassetid://908269395"] = {name = "Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://1509319125"] = {name = "Black Scooter", prices = {["default"] = 40.36}},
    ["rbxassetid://1306898658"] = {name = "Black Skateboard", prices = {["default"] = 8.54}},
    ["rbxassetid://1256625297"] = {name = "Black Snowboard", prices = {["default"] = 6.06}},
    ["rbxassetid://1266478264"] = {name = "Blue Neon Snowboard", prices = {["default"] = 157.5}},
    ["rbxassetid://4800244517"] = {name = "Blue Rider", prices = {["default"] = 2.1}},
    ["rbxassetid://1509318734"] = {name = "Blue Scooter", prices = {["default"] = 6.3}},
    ["rbxassetid://1306898360"] = {name = "Blue Skateboard", prices = {["default"] = 8.02}},
    ["rbxassetid://1256625905"] = {name = "Blue Snowboard", prices = {["default"] = 6.45}},
    ["rbxassetid://7165481985"] = {name = "Bubble Car", prices = {["default"] = 5.02}},
    ["rbxassetid://12115176522"] = {name = "Toxic Barrel", prices = {["default"] = 6.57}},
    ["rbxassetid://2657667116"] = {name = "Bunny Carriage", prices = {["default"] = 735}},
    ["rbxassetid://6475610034"] = {name = "Butterfly Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264167"] = {name = "Camper Van", prices = {["default"] = 2.1}},
    ["rbxassetid://2758237053"] = {name = "Car", prices = {["default"] = 2.1}},
    ["rbxassetid://14465252948"] = {name = "Super Jetpack", prices = {["default"] = 685.85}},
    ["rbxassetid://4754697599"] = {name = "Choo Choo Train", prices = {["default"] = 10.5}},
    ["rbxassetid://2408035766"] = {name = "Cloud", prices = {["default"] = 1370.22}},
    ["rbxassetid://5057099424"] = {name = "Clown Car", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099515"] = {name = "Clown Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2860616529"] = {name = "Convertible", prices = {["default"] = 73.28}},
    ["rbxassetid://4470750671"] = {name = "Cookie Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8203695278"] = {name = "Snowmobile", prices = {["default"] = 6.24}},
    ["rbxassetid://8243269978"] = {name = "Zamboni", prices = {["default"] = 2.1}},
    ["rbxassetid://1509385561"] = {name = "Cupcake Scooter", prices = {["default"] = 21.3}},
    ["rbxassetid://4822522305"] = {name = "Daisy Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8517689681"] = {name = "Landsailer", prices = {["default"] = 2.1}},
    ["rbxassetid://8566306089"] = {name = "Trireme", prices = {["default"] = 2.1}},
    ["rbxassetid://6504033614"] = {name = "Dino Truck", prices = {["default"] = 2.63}},
    ["rbxassetid://1512774745"] = {name = "Doge Scooter", prices = {["default"] = 23.56}},
    ["rbxassetid://1307341942"] = {name = "Doge Skateboard", prices = {["default"] = 44.35}},
    ["rbxassetid://3486906742"] = {name = "Dogmobile", prices = {["default"] = 43.31}},
    ["rbxassetid://2880427418"] = {name = "Donut Cycle", prices = {["default"] = 28.87}},
    ["rbxassetid://3486907843"] = {name = "Donut Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2782643731"] = {name = "Douglas", prices = {["default"] = 13.15}},
    ["rbxassetid://1509391407"] = {name = "Duck Scooter", prices = {["default"] = 36.9}},
    ["rbxassetid://9291032374"] = {name = "Egg Delivery Machine", prices = {["default"] = 6.08}},
    ["rbxassetid://1509377123"] = {name = "Emoji Scooter", prices = {["default"] = 25.96}},
    ["rbxassetid://9973767611"] = {name = "Harvest Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://9973768669"] = {name = "Tractor", prices = {["default"] = 2.1}},
    ["rbxassetid://1307341332"] = {name = "Fidget Skateboard", prices = {["default"] = 17.05}},
    ["rbxassetid://1306904101"] = {name = "Fissy Skateboard", prices = {["default"] = 41.21}},
    ["rbxassetid://4823285384"] = {name = "Flower Wagon", prices = {["default"] = 6.45}},
    ["rbxassetid://7475653998"] = {name = "Fossil Paw Helicopter", prices = {["default"] = 3.7}},
    ["rbxassetid://9406027381"] = {name = "Starter Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://6475609765"] = {name = "Futuristic Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291832"] = {name = "Ghost Vehicle", prices = {["default"] = 1469.05}},
    ["rbxassetid://10905638416"] = {name = "Ancient Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760422"] = {name = "Bat Face Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://10919870588"] = {name = "Dapper Friend Carrier", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760559"] = {name = "Dirt Bike Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10967588257"] = {name = "Hot Tub Muscle Car", prices = {["default"] = 91.88}},
    ["rbxassetid://10905207734"] = {name = "Soapy Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9037078630"] = {name = "Horse And Carriage", prices = {["default"] = 262.5}},
    ["rbxassetid://10913434990"] = {name = "Unstable Triangle Car", prices = {["default"] = 7.87}},
    ["rbxassetid://8979306571"] = {name = "Wizard Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1512770654"] = {name = "Glass Scooter", prices = {["default"] = 7.91}},
    ["rbxassetid://1306903971"] = {name = "Glass Skateboard", prices = {["default"] = 9.08}},
    ["rbxassetid://1256627375"] = {name = "Glass Snowboard", prices = {["default"] = 42.45}},
    ["rbxassetid://1064481531"] = {name = "GoKart", prices = {["default"] = 127.32}},
    ["rbxassetid://1509326491"] = {name = "Gold Scooter", prices = {["default"] = 6.56}},
    ["rbxassetid://1306902802"] = {name = "Gold Skateboard", prices = {["default"] = 10.89}},
    ["rbxassetid://1265129435"] = {name = "Gold Snowboard", prices = {["default"] = 1005.42}},
    ["rbxassetid://12519249137"] = {name = "Bumper Car", prices = {["default"] = 2.1}},
    ["rbxassetid://12519249424"] = {name = "Circus Ball Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265134428"] = {name = "Green Neon Snowboard", prices = {["default"] = 11414.37}},
    ["rbxassetid://7839195952"] = {name = "Halloween Black Ponycycle", prices = {["default"] = 11.82}},
    ["rbxassetid://11119263404"] = {name = "Headless Horseman's Biplane", prices = {["default"] = 4.98}},
    ["rbxassetid://10920073281"] = {name = "Throwing Knife Target", prices = {["default"] = 2.1}},
    ["rbxassetid://10920073157"] = {name = "Shadow Rider", prices = {["default"] = 39.97}},
    ["rbxassetid://11125166616"] = {name = "Unicorn Zombie Ponycycle", prices = {["default"] = 10.32}},
    ["rbxassetid://2848331544"] = {name = "Heart Hoverboard", prices = {["default"] = 3.45}},
    ["rbxassetid://2657670919"] = {name = "Horse Cycle", prices = {["default"] = 86.63}},
    ["rbxassetid://3163531592"] = {name = "Traveling House", prices = {["default"] = 21.87}},
    ["rbxassetid://4382798606"] = {name = "Hoverboard", prices = {["default"] = 9.19}},
    ["rbxassetid://6475613264"] = {name = "Hovercar", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807001"] = {name = "Human Bubble", prices = {["default"] = 2.1}},
    ["rbxassetid://4588192578"] = {name = "Ice Cream Truck", prices = {["default"] = 31.68}},
    ["rbxassetid://4470749585"] = {name = "Ice Queen Sleigh", prices = {["default"] = 2.1}},
    ["rbxassetid://1509333762"] = {name = "Ice Scooter", prices = {["default"] = 9.37}},
    ["rbxassetid://1265129203"] = {name = "Ice Snowboard", prices = {["default"] = 131.25}},
    ["rbxassetid://6504033516"] = {name = "Imagination Box", prices = {["default"] = 3.72}},
    ["rbxassetid://10619155042"] = {name = "Street Racer", prices = {["default"] = 24.92}},
    ["rbxassetid://2749267159"] = {name = "Limo", prices = {["default"] = 2.1}},
    ["rbxassetid://8665606953"] = {name = "Dragon Train", prices = {["default"] = 118.13}},
    ["rbxassetid://11758583286"] = {name = "Crescent Moon Car", prices = {["default"] = 212.35}},
    ["rbxassetid://6276452323"] = {name = "Lunar Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://7165482478"] = {name = "Magical Girl Car", prices = {["default"] = 7.39}},
    ["rbxassetid://7368045552"] = {name = "Magical Princess Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1306902978"] = {name = "Melon Skateboard", prices = {["default"] = 22.02}},
    ["rbxassetid://3009779540"] = {name = "Monocycle", prices = {["default"] = 31.49}},
    ["rbxassetid://1512742703"] = {name = "Mono-Moped", prices = {["default"] = 66.92}},
    ["rbxassetid://2758236960"] = {name = "Moped", prices = {["default"] = 20.63}},
    ["rbxassetid://2758237011"] = {name = "Motorcycle", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264226"] = {name = "Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://1306911569"] = {name = "Neon Black Skateboard", prices = {["default"] = 116.58}},
    ["rbxassetid://1509338320"] = {name = "Neon Blue Scooter", prices = {["default"] = 63.92}},
    ["rbxassetid://1306907175"] = {name = "Neon Blue Skateboard", prices = {["default"] = 38.88}},
    ["rbxassetid://1509342200"] = {name = "Neon Green Scooter", prices = {["default"] = 30.19}},
    ["rbxassetid://1306907671"] = {name = "Neon Green Skateboard", prices = {["default"] = 32.81}},
    ["rbxassetid://1509338451"] = {name = "Neon Orange Scooter", prices = {["default"] = 35.93}},
    ["rbxassetid://1306907450"] = {name = "Neon Orange Skateboard", prices = {["default"] = 31.49}},
    ["rbxassetid://1509339156"] = {name = "Neon Pink Scooter", prices = {["default"] = 304.81}},
    ["rbxassetid://1306911771"] = {name = "Neon Pink Skateboard", prices = {["default"] = 141.52}},
    ["rbxassetid://1509341495"] = {name = "Neon Red Scooter", prices = {["default"] = 28.87}},
    ["rbxassetid://1306907886"] = {name = "Neon Red Skateboard", prices = {["default"] = 42}},
    ["rbxassetid://1256625563"] = {name = "Orange Neon Snowboard", prices = {["default"] = 35.97}},
    ["rbxassetid://1509340494"] = {name = "Neon White Scooter", prices = {["default"] = 53.82}},
    ["rbxassetid://1309919907"] = {name = "Neon White Skateboard", prices = {["default"] = 43.31}},
    ["rbxassetid://2860616613"] = {name = "Offroader", prices = {["default"] = 2.1}},
    ["rbxassetid://1265130049"] = {name = "Pink Neon Snowboard", prices = {["default"] = 5197.5}},
    ["rbxassetid://1509329807"] = {name = "Pink Scooter", prices = {["default"] = 7.72}},
    ["rbxassetid://1306898507"] = {name = "Pink Skateboard", prices = {["default"] = 7.45}},
    ["rbxassetid://4361545125"] = {name = "Pizza Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://7368040075"] = {name = "Plant Powered Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9837424665"] = {name = "Rainbow Trail Magic Carpet", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601262"] = {name = "Prince Carriage", prices = {["default"] = 5.92}},
    ["rbxassetid://2854601314"] = {name = "Princess Carriage", prices = {["default"] = 26.25}},
    ["rbxassetid://4115248893"] = {name = "Pumpkin Carriage", prices = {["default"] = 36.52}},
    ["rbxassetid://7475654312"] = {name = "Racing Monoplane", prices = {["default"] = 2.1}},
    ["rbxassetid://10967874847"] = {name = "Galleon", prices = {["default"] = 11.43}},
    ["rbxassetid://10967808228"] = {name = "Old Sail Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992442"] = {name = "RGB Monster Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992324"] = {name = "RGB UFO", prices = {["default"] = 2.1}},
    ["rbxassetid://5882026006"] = {name = "Ribcage Carriage", prices = {["default"] = 3.91}},
    ["rbxassetid://1265128894"] = {name = "Roblox Snowboard", prices = {["default"] = 590.61}},
    ["rbxassetid://4797807111"] = {name = "Rocket Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://7368052482"] = {name = "Rocket Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://1257419042"] = {name = "Rocket Sled", prices = {["default"] = 1349.72}},
    ["rbxassetid://4564588042"] = {name = "Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601162"] = {name = "Royal Carriage", prices = {["default"] = 6.55}},
    ["rbxassetid://13741294258"] = {name = "Giant Cheetah Mount", prices = {["default"] = 538.13}},
    ["rbxassetid://4470749525"] = {name = "Santa's Sleigh", prices = {["default"] = 14.16}},
    ["rbxassetid://4470749209"] = {name = "Sled", prices = {["default"] = 2.1}},
    ["rbxassetid://9342853829"] = {name = "Snow Plow", prices = {["default"] = 2.1}},
    ["rbxassetid://9343367876"] = {name = "Tundra Exploration Machine", prices = {["default"] = 2.1}},
    ["rbxassetid://1265142495"] = {name = "Snow Snowboard", prices = {["default"] = 317.75}},
    ["rbxassetid://7165482648"] = {name = "Speedboat", prices = {["default"] = 2.1}},
    ["rbxassetid://12719600101"] = {name = "Daisymobile", prices = {["default"] = 34.38}},
    ["rbxassetid://12792507038"] = {name = "Flower Truck", prices = {["default"] = 112.88}},
    ["rbxassetid://12996592162"] = {name = "Lavender Teapot Carriage", prices = {["default"] = 39.2}},
    ["rbxassetid://12996592079"] = {name = "Rose Petal Carriage", prices = {["default"] = 118.01}},
    ["rbxassetid://12996592010"] = {name = "Royal Crown Carriage", prices = {["default"] = 17.56}},
    ["rbxassetid://6504033423"] = {name = "Squirrel Car", prices = {["default"] = 2.61}},
    ["rbxassetid://6798176757"] = {name = "Standard Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://6797010981"] = {name = "Standard Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10224002323"] = {name = "Emperor's Chariot", prices = {["default"] = 9.19}},
    ["rbxassetid://10202931873"] = {name = "Orchid Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://10202932215"] = {name = "Hovercraft", prices = {["default"] = 2.1}},
    ["rbxassetid://10224209770"] = {name = "Planetary Core Car", prices = {["default"] = 2.1}},
    ["rbxassetid://10203332627"] = {name = "Medieval Wagon", prices = {["default"] = 2.1}},
    ["rbxassetid://13607580379"] = {name = "Beach Buggy", prices = {["default"] = 3.68}},
    ["rbxassetid://13683679951"] = {name = "Crabby Cruiser", prices = {["default"] = 19.62}},
    ["rbxassetid://3579315827"] = {name = "Surfboard", prices = {["default"] = 2.1}},
    ["rbxassetid://3186425945"] = {name = "SUV", prices = {["default"] = 3.91}},
    ["rbxassetid://1614139188"] = {name = "Multi-Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8727492188"] = {name = "Black Cab", prices = {["default"] = 2.61}},
    ["rbxassetid://8727477150"] = {name = "Yellow Taxi Cab", prices = {["default"] = 7.85}},
    ["rbxassetid://2783002443"] = {name = "Tiffany", prices = {["default"] = 13.11}},
    ["rbxassetid://3206264796"] = {name = "Tiny Convertible", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671636"] = {name = "Unicorn Cycle", prices = {["default"] = 157.5}},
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
    ["rbxassetid://1265135075"] = {name = "White Neon Snowboard", prices = {["default"] = 321.57}},
    ["rbxassetid://1509328859"] = {name = "White Scooter", prices = {["default"] = 7.88}},
    ["rbxassetid://1306898856"] = {name = "White Skateboard", prices = {["default"] = 8.45}},
    ["rbxassetid://1256624956"] = {name = "White Snowboard", prices = {["default"] = 11.44}},
    ["rbxassetid://7165482807"] = {name = "Wing Trunk Car", prices = {["default"] = 39.37}},
    ["rbxassetid://8080952782"] = {name = "Festive Deliveries Present Truck", prices = {["default"] = 4.99}},
    ["rbxassetid://8190703270"] = {name = "Festive Deliveries Sleigh", prices = {["default"] = 4.45}},
    ["rbxassetid://7975097837"] = {name = "Festive Ice Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://8190703329"] = {name = "Toy Rescue Helicopter", prices = {["default"] = 6.18}},
    ["rbxassetid://11697121962"] = {name = "Candy Snowmobile", prices = {["default"] = 3.65}},
    ["rbxassetid://11574949668"] = {name = "Giant Snowball", prices = {["default"] = 8.07}},
    ["rbxassetid://11764928443"] = {name = "Gingerbread Sleigh", prices = {["default"] = 31.12}},
    ["rbxassetid://11706055135"] = {name = "Husky Sled", prices = {["default"] = 20.98}},
    ["rbxassetid://11466900358"] = {name = "Icebreaker Ship", prices = {["default"] = 2.1}},
    ["rbxassetid://11768005537"] = {name = "Ice Plane", prices = {["default"] = 9.19}},
    ["rbxassetid://11706157454"] = {name = "Snowblower Toboggan", prices = {["default"] = 3.13}},
    ["rbxassetid://11582939967"] = {name = "Strawberry Shortcake Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://11582928541"] = {name = "Strawberry Shortcake Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807321"] = {name = "Witch's Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1509321524"] = {name = "Wood Scooter", prices = {["default"] = 8.24}},
    ["rbxassetid://1306899055"] = {name = "Wood Skateboard", prices = {["default"] = 9.12}},
    ["rbxassetid://4361544852"] = {name = "Airplane Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4797806115"] = {name = "Angelic Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671618"] = {name = "Anna Rattle", prices = {["default"] = 15.85}},
    ["rbxassetid://4712355837"] = {name = "Astro Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4115251996"] = {name = "Axe Rattle", prices = {["default"] = 3.92}},
    ["rbxassetid://2657667102"] = {name = "Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779116"] = {name = "Balloons", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779170"] = {name = "Banana Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://3009779233"] = {name = "Banana Pogo", prices = {["default"] = 2.3}},
    ["rbxassetid://4115248143"] = {name = "Banjo", prices = {["default"] = 4.81}},
    ["rbxassetid://4470749845"] = {name = "Bauble Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468615"] = {name = "Briefcase Ingredient", prices = {["default"] = 2.63}},
    ["rbxassetid://3486907018"] = {name = "Bubblegum Machine Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046064"] = {name = "Bunny Plush", prices = {["default"] = 11.69}},
    ["rbxassetid://4470749083"] = {name = "Candle", prices = {["default"] = 2.1}},
    ["rbxassetid://6710107927"] = {name = "Candy Cannon", prices = {["default"] = 7350}},
    ["rbxassetid://3082046250"] = {name = "Carrot Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035756"] = {name = "Cat Plush", prices = {["default"] = 12.73}},
    ["rbxassetid://3009779289"] = {name = "Caticorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3082047003"] = {name = "Chick Plush", prices = {["default"] = 17.73}},
    ["rbxassetid://3082046215"] = {name = "Chocolate Bunny Balloon", prices = {["default"] = 5.13}},
    ["rbxassetid://1257271764"] = {name = "Christmas Cat Rattle", prices = {["default"] = 3.77}},
    ["rbxassetid://1257273388"] = {name = "Christmas Doge Rattle", prices = {["default"] = 16.69}},
    ["rbxassetid://4470749153"] = {name = "Cookie Dough Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://10979219546"] = {name = "Cotton Candy Stand", prices = {["default"] = 5.03}},
    ["rbxassetid://4115248463"] = {name = "Creepy Balloon", prices = {["default"] = 3.94}},
    ["rbxassetid://2408035767"] = {name = "Croc Plush", prices = {["default"] = 5.25}},
    ["rbxassetid://4115248599"] = {name = "Crossbow Grappling Hook", prices = {["default"] = 4.24}},
    ["rbxassetid://5061468734"] = {name = "Cymbal Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://4822522594"] = {name = "Dandelion Propeller", prices = {["default"] = 5.17}},
    ["rbxassetid://4797806584"] = {name = "Didgeridoo", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779323"] = {name = "Donut Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3454109877"] = {name = "Donut Throw Toy", prices = {["default"] = 39.37}},
    ["rbxassetid://3486907555"] = {name = "Dragon Balloon", prices = {["default"] = 2.5}},
    ["rbxassetid://3009779349"] = {name = "Duck Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://1555803323"] = {name = "Egg Rattle", prices = {["default"] = 3.76}},
    ["rbxassetid://2408051109"] = {name = "Elephant Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750254"] = {name = "Elf Plush", prices = {["default"] = 3.07}},
    ["rbxassetid://2657668953"] = {name = "Elf Rattle", prices = {["default"] = 3.35}},
    ["rbxassetid://5882028408"] = {name = "Eyeball Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052395"] = {name = "Fancy Umbrella", prices = {["default"] = 3.93}},
    ["rbxassetid://3009779377"] = {name = "Flower Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291815"] = {name = "Flying Broomstick", prices = {["default"] = 4323.69}},
    ["rbxassetid://3454109803"] = {name = "Football Throw Toy", prices = {["default"] = 62.19}},
    ["rbxassetid://7368042855"] = {name = "Galaxy Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749638"] = {name = "Gift Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://1310513344"] = {name = "Glider", prices = {["default"] = 42.45}},
    ["rbxassetid://6936627177"] = {name = "Golden Maned Unicorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3142180004"] = {name = "Grappling Hook", prices = {["default"] = 3.03}},
    ["rbxassetid://3486907282"] = {name = "Griffin Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://1419098937"] = {name = "Heart Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://1419099271"] = {name = "Heart Plushie", prices = {["default"] = 3.93}},
    ["rbxassetid://2848331436"] = {name = "Heart Rattle", prices = {["default"] = 459.38}},
    ["rbxassetid://2657670910"] = {name = "Horse Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://3818347838"] = {name = "Hotdog Stand", prices = {["default"] = 3.67}},
    ["rbxassetid://1555807694"] = {name = "Hugging Egg", prices = {["default"] = 86.61}},
    ["rbxassetid://4470749277"] = {name = "Ice Club Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779419"] = {name = "Ice Cream Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4361546643"] = {name = "Ice Cream Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749342"] = {name = "Ice Pick Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052390"] = {name = "Inflatable Sword", prices = {["default"] = 2.63}},
    ["rbxassetid://2408051119"] = {name = "Jackhammer", prices = {["default"] = 6.19}},
    ["rbxassetid://3486908136"] = {name = "Kangaroo Pogo", prices = {["default"] = 3.93}},
    ["rbxassetid://4822522509"] = {name = "Lavender Bundle", prices = {["default"] = 2.1}},
    ["rbxassetid://3523677453"] = {name = "Lemonade Stand", prices = {["default"] = 2.63}},
    ["rbxassetid://6475613071"] = {name = "Lime Slice Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051107"] = {name = "Llama Plush", prices = {["default"] = 8.65}},
    ["rbxassetid://4661940658"] = {name = "Magic House Door", prices = {["default"] = 15.73}},
    ["rbxassetid://3009779472"] = {name = "Marsh Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779496"] = {name = "Marsh Plush", prices = {["default"] = 3.94}},
    ["rbxassetid://5057099190"] = {name = "Monkey Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099046"] = {name = "Monkey Propeller", prices = {["default"] = 2.63}},
    ["rbxassetid://2657670913"] = {name = "Noob Balloon", prices = {["default"] = 3.68}},
    ["rbxassetid://3009779607"] = {name = "Octopus Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://4470749788"] = {name = "Ornament Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670921"] = {name = "Phoenix Plush", prices = {["default"] = 14.44}},
    ["rbxassetid://7368034465"] = {name = "Pink Cat Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544972"] = {name = "Plunger Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051114"] = {name = "Puppy Plush", prices = {["default"] = 3.51}},
    ["rbxassetid://3082046011"] = {name = "Rabbit Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055079"] = {name = "Rainbow Wand", prices = {["default"] = 23.63}},
    ["rbxassetid://4470749750"] = {name = "Reindeer Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779583"] = {name = "Rocket Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749474"] = {name = "Santa Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750189"] = {name = "Santa Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468835"] = {name = "Scroll Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://6475612857"] = {name = "Shuttle Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5882028350"] = {name = "Skull Drum", prices = {["default"] = 4.46}},
    ["rbxassetid://4470749413"] = {name = "Sleigh Bells Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://6059308940"] = {name = "Snowball Launcher", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671626"] = {name = "Snowman Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749691"] = {name = "Snowman Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750120"] = {name = "Sock Chew Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052387"] = {name = "Squid Plush", prices = {["default"] = 3.94}},
    ["rbxassetid://5061468930"] = {name = "Staff Ingredient", prices = {["default"] = 11.26}},
    ["rbxassetid://6768659222"] = {name = "Standard Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055085"] = {name = "Starpower Wand", prices = {["default"] = 63}},
    ["rbxassetid://3009779638"] = {name = "Telescope Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4710374217"] = {name = "Tennis Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4464390422"] = {name = "Turkey Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://3977264097"] = {name = "Unicorn Leash", prices = {["default"] = 5.24}},
    ["rbxassetid://3570154347"] = {name = "Unicorn Plush", prices = {["default"] = 174.57}},
    ["rbxassetid://2408055086"] = {name = "Wooden Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4155284126"] = {name = "Zombie Buffalo Plush", prices = {["default"] = 29.8}},
    ["rbxassetid://4880426741"] = {name = "Adventurer's Hood", prices = {["default"] = 3.92}},
    ["rbxassetid://4880426585"] = {name = "Adventurer's Sword", prices = {["default"] = 13.13}},
    ["rbxassetid://5726048254"] = {name = "Amber Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973461"] = {name = "Angel Wings", prices = {["default"] = 1181.25}},
    ["rbxassetid://6380734633"] = {name = "Antenna", prices = {["default"] = 2.1}},
    ["rbxassetid://4849972567"] = {name = "Aviators", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973554"] = {name = "Bat Wings", prices = {["default"] = 8.39}},
    ["rbxassetid://6380843886"] = {name = "Bee Hive", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734557"] = {name = "Bee Wings", prices = {["default"] = 5.13}},
    ["rbxassetid://4849973352"] = {name = "Beret", prices = {["default"] = 2.1}},
    ["rbxassetid://5881347869"] = {name = "Bewitched Hat", prices = {["default"] = 3.29}},
    ["rbxassetid://5415514537"] = {name = "Black 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415514707"] = {name = "Black Boots", prices = {["default"] = 28.44}},
    ["rbxassetid://5415514845"] = {name = "Black Cozy Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515017"] = {name = "Black Designer Backpack", prices = {["default"] = 15.75}},
    ["rbxassetid://4849975075"] = {name = "Black Fedora", prices = {["default"] = 2.57}},
    ["rbxassetid://5415515284"] = {name = "Black Hightops", prices = {["default"] = 7.61}},
    ["rbxassetid://5415515507"] = {name = "Black Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426690"] = {name = "Black Scarf", prices = {["default"] = 15.68}},
    ["rbxassetid://5415515653"] = {name = "Black Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5444594385"] = {name = "Blue Butterfly Wings", prices = {["default"] = 27.18}},
    ["rbxassetid://4849980085"] = {name = "Blue Cat Ear Headphones", prices = {["default"] = 18.15}},
    ["rbxassetid://5415515800"] = {name = "Blue Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048365"] = {name = "Bone Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426624"] = {name = "Briefcase", prices = {["default"] = 2.1}},
    ["rbxassetid://6706595341"] = {name = "Bunny Ear Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975457"] = {name = "Buttoned Ushanka", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978837"] = {name = "Buzz Off! Skateboard", prices = {["default"] = 5.9}},
    ["rbxassetid://5415516304"] = {name = "Cassette", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975557"] = {name = "Chef Hat", prices = {["default"] = 11.79}},
    ["rbxassetid://6380734302"] = {name = "Cherry Earrings", prices = {["default"] = 9.13}},
    ["rbxassetid://6706591422"] = {name = "Chick Backpack", prices = {["default"] = 2.63}},
    ["rbxassetid://6706592723"] = {name = "Chick Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975633"] = {name = "Chicken Hat", prices = {["default"] = 11.81}},
    ["rbxassetid://4849972658"] = {name = "Clout Goggles", prices = {["default"] = 4.52}},
    ["rbxassetid://4849975702"] = {name = "Conductor Hat", prices = {["default"] = 3.83}},
    ["rbxassetid://4936545219"] = {name = "Cutlass", prices = {["default"] = 6.35}},
    ["rbxassetid://4849972740"] = {name = "Cyborg Shades", prices = {["default"] = 2.63}},
    ["rbxassetid://6404037745"] = {name = "Daisy Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7601648534"] = {name = "Eco Blue Reusable Bottle Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542826699"] = {name = "Eco Blue Solar Panel Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810947"] = {name = "Eco Brown Branch Headphones", prices = {["default"] = 5.13}},
    ["rbxassetid://7542815049"] = {name = "Eco Brown Hiking Backpack", prices = {["default"] = 28.7}},
    ["rbxassetid://7542816175"] = {name = "Eco Green Leaf Afro", prices = {["default"] = 2.1}},
    ["rbxassetid://7542816369"] = {name = "Eco Green Leaf Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810810"] = {name = "Eco Orange Leaf Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542820583"] = {name = "Eco Orange Maple Cape", prices = {["default"] = 6.13}},
    ["rbxassetid://7542810709"] = {name = "Eco Orange Maple Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542817978"] = {name = "Eco Orange Maple Leaf Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://7542823324"] = {name = "Eco Orange Pumpkin Eyepatch", prices = {["default"] = 4.66}},
    ["rbxassetid://7542824283"] = {name = "Eco Orange Pumpkin Pie Wings", prices = {["default"] = 25.96}},
    ["rbxassetid://7542813412"] = {name = "Eco Red Cranberry Branch Wings", prices = {["default"] = 30.84}},
    ["rbxassetid://7542821672"] = {name = "Eco Red Mushroom Hood", prices = {["default"] = 3.94}},
    ["rbxassetid://6706593596"] = {name = "Egg Barrette", prices = {["default"] = 2.1}},
    ["rbxassetid://6706594347"] = {name = "Egg Glasses", prices = {["default"] = 3.73}},
    ["rbxassetid://4850383048"] = {name = "Elf Hat", prices = {["default"] = 37.99}},
    ["rbxassetid://4849976006"] = {name = "Explorer Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495463"] = {name = "Eyepatch", prices = {["default"] = 11.82}},
    ["rbxassetid://6060998776"] = {name = "Festive Tree Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278462"] = {name = "Firey Aura", prices = {["default"] = 2.63}},
    ["rbxassetid://4849979365"] = {name = "First Aid Bag", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976218"] = {name = "Flamenco Hat", prices = {["default"] = 3.92}},
    ["rbxassetid://6437127230"] = {name = "Flower Collar", prices = {["default"] = 3.08}},
    ["rbxassetid://6380734218"] = {name = "Flower Crown", prices = {["default"] = 2.63}},
    ["rbxassetid://5415517076"] = {name = "Flowery Hair Bow", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048455"] = {name = "Forgotten Flower", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734014"] = {name = "Froggy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://6060998635"] = {name = "Fur Boots", prices = {["default"] = 7.88}},
    ["rbxassetid://5415517473"] = {name = "Gold Chain", prices = {["default"] = 104.56}},
    ["rbxassetid://5415517604"] = {name = "Gold Circle Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://5415517745"] = {name = "Gold Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979471"] = {name = "Golden Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730894"] = {name = "Goth Shoes", prices = {["default"] = 92.72}},
    ["rbxassetid://4849976420"] = {name = "Green Lotus", prices = {["default"] = 9.17}},
    ["rbxassetid://7368039312"] = {name = "Growing Flower Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4489907389"] = {name = "Halo", prices = {["default"] = 1533.48}},
    ["rbxassetid://5444594659"] = {name = "Handheld", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976512"] = {name = "Head Chef", prices = {["default"] = 170.46}},
    ["rbxassetid://5067924536"] = {name = "Head Tie", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037642"] = {name = "Headband", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979572"] = {name = "Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521592"] = {name = "Hoop Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991420"] = {name = "Ice Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991330"] = {name = "Ice Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991245"] = {name = "Ice Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973617"] = {name = "Jade Moth Wings", prices = {["default"] = 139.41}},
    ["rbxassetid://4849979214"] = {name = "Jeff's Nametag", prices = {["default"] = 115.5}},
    ["rbxassetid://5415517859"] = {name = "Jetpack", prices = {["default"] = 2.63}},
    ["rbxassetid://5067924626"] = {name = "Kitsune Mask", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973992"] = {name = "Lavender Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730364"] = {name = "Leaf Wings", prices = {["default"] = 3.89}},
    ["rbxassetid://6380730271"] = {name = "Leprechaun Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278902"] = {name = "Luggage", prices = {["default"] = 2.1}},
    ["rbxassetid://5067924890"] = {name = "Monkey King Crown", prices = {["default"] = 42.26}},
    ["rbxassetid://4849977086"] = {name = "Monocle", prices = {["default"] = 5.25}},
    ["rbxassetid://4849979887"] = {name = "Moon Tome", prices = {["default"] = 6.17}},
    ["rbxassetid://4849976759"] = {name = "Morion", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048545"] = {name = "Nautilus Shell Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976912"] = {name = "Ninja Headband", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037449"] = {name = "Orange Backpack", prices = {["default"] = 3.94}},
    ["rbxassetid://6380727237"] = {name = "Orange Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977244"] = {name = "Party Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://5415523249"] = {name = "Pearl Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727177"] = {name = "Picnic Basket", prices = {["default"] = 2.98}},
    ["rbxassetid://5415518324"] = {name = "Pink 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518474"] = {name = "Pink Boots", prices = {["default"] = 10.5}},
    ["rbxassetid://5444594884"] = {name = "Pink Butterfly Wings", prices = {["default"] = 3.66}},
    ["rbxassetid://4849979637"] = {name = "Pink Cat Ear Headphones", prices = {["default"] = 47.25}},
    ["rbxassetid://5415518613"] = {name = "Pink Designer Backpack", prices = {["default"] = 2.61}},
    ["rbxassetid://4849972826"] = {name = "Pink Heart Glasses", prices = {["default"] = 54.74}},
    ["rbxassetid://5457768184"] = {name = "Pink Hightops", prices = {["default"] = 2.63}},
    ["rbxassetid://5415518811"] = {name = "Pink Instant Camera", prices = {["default"] = 43.39}},
    ["rbxassetid://4849977427"] = {name = "Pink Lotus", prices = {["default"] = 2.1}},
    ["rbxassetid://5415520296"] = {name = "Pink Sneakers", prices = {["default"] = 2.51}},
    ["rbxassetid://4849977514"] = {name = "Pirate Hat", prices = {["default"] = 2.81}},
    ["rbxassetid://5444711861"] = {name = "Platinum Tiara", prices = {["default"] = 13.1}},
    ["rbxassetid://4849977607"] = {name = "Propeller Hat", prices = {["default"] = 119.21}},
    ["rbxassetid://4849972928"] = {name = "Purple Heart Glasses", prices = {["default"] = 3.92}},
    ["rbxassetid://6380727007"] = {name = "Purple Masquerade Mask", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977695"] = {name = "Purple Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037362"] = {name = "Rain Boots", prices = {["default"] = 51.43}},
    ["rbxassetid://5415520831"] = {name = "Rain Hat", prices = {["default"] = 3.94}},
    ["rbxassetid://7498079214"] = {name = "RB Battles Trophy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977830"] = {name = "Red Beanie", prices = {["default"] = 2.1}},
    ["rbxassetid://6380847814"] = {name = "Red Masquerade Mask", prices = {["default"] = 3.92}},
    ["rbxassetid://5415520972"] = {name = "Red Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521183"] = {name = "Red Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973276"] = {name = "Reindeer Antlers", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495361"] = {name = "Respectful Mustache", prices = {["default"] = 62.83}},
    ["rbxassetid://8151013513"] = {name = "RGB Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978102"] = {name = "Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495425"] = {name = "Ruff", prices = {["default"] = 9.17}},
    ["rbxassetid://4849978200"] = {name = "Sailor Cap", prices = {["default"] = 118.13}},
    ["rbxassetid://4850382817"] = {name = "Santa Hat", prices = {["default"] = 162.74}},
    ["rbxassetid://5881348094"] = {name = "Scythe", prices = {["default"] = 2.1}},
    ["rbxassetid://4849980009"] = {name = "Shadow Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973681"] = {name = "Shadow Wings", prices = {["default"] = 110.25}},
    ["rbxassetid://4849972466"] = {name = "Shark Fin", prices = {["default"] = 3.82}},
    ["rbxassetid://4849973100"] = {name = "Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521379"] = {name = "Silver Chain", prices = {["default"] = 2.1}},
    ["rbxassetid://4849974099"] = {name = "Skeleton Shell", prices = {["default"] = 2.63}},
    ["rbxassetid://4849974434"] = {name = "Spike Collar", prices = {["default"] = 10.26}},
    ["rbxassetid://6380723429"] = {name = "Strawberry Hat", prices = {["default"] = 67.73}},
    ["rbxassetid://4849975162"] = {name = "Sun Tome", prices = {["default"] = 2.63}},
    ["rbxassetid://4849976090"] = {name = "Sushi Skateboard", prices = {["default"] = 63.67}},
    ["rbxassetid://4849976985"] = {name = "Turtle Shell", prices = {["default"] = 4.6}},
    ["rbxassetid://4849978035"] = {name = "Watermelon Backpack", prices = {["default"] = 5.9}},
    ["rbxassetid://5415522533"] = {name = "White Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979019"] = {name = "Windup Key", prices = {["default"] = 8.81}},
    ["rbxassetid://4849977314"] = {name = "Witch Hat", prices = {["default"] = 3.4}},
    ["rbxassetid://4849978608"] = {name = "Wizard Hat", prices = {["default"] = 3.28}},
    ["rbxassetid://5415522859"] = {name = "Yellow Designer Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://5415522973"] = {name = "Yellow Instant Camera", prices = {["default"] = 5.25}},
    ["rbxassetid://5415523115"] = {name = "Yellow Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277758"] = {name = "Airplane Stroller", prices = {["default"] = 35.64}},
    ["rbxassetid://2657667120"] = {name = "Baby Basket Stroller", prices = {["default"] = 41.13}},
    ["rbxassetid://2761277454"] = {name = "Balloon Stroller", prices = {["default"] = 5.25}},
    ["rbxassetid://3009779202"] = {name = "Banana Stroller", prices = {["default"] = 3.93}},
    ["rbxassetid://3082046286"] = {name = "Bunny Stroller", prices = {["default"] = 31.17}},
    ["rbxassetid://3009779260"] = {name = "Cannon Stroller", prices = {["default"] = 4.86}},
    ["rbxassetid://3269748269"] = {name = "Car Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6475616233"] = {name = "Catapult Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248341"] = {name = "Cauldron Stroller", prices = {["default"] = 10.5}},
    ["rbxassetid://2408051111"] = {name = "Cradle Stroller", prices = {["default"] = 55.42}},
    ["rbxassetid://4361544460"] = {name = "Crate Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3486905775"] = {name = "Dog House Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1408016951"] = {name = "Double Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1406692267"] = {name = "Droplet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277656"] = {name = "Duck Stroller", prices = {["default"] = 39.86}},
    ["rbxassetid://3082046174"] = {name = "Easter Egg Stroller", prices = {["default"] = 29.32}},
    ["rbxassetid://2761277703"] = {name = "Egg Stroller", prices = {["default"] = 1829.18}},
    ["rbxassetid://4822522123"] = {name = "Flower Stroller", prices = {["default"] = 9.85}},
    ["rbxassetid://3009779395"] = {name = "French Fries Stroller", prices = {["default"] = 9.18}},
    ["rbxassetid://3082046130"] = {name = "Half Egg Stroller", prices = {["default"] = 49.88}},
    ["rbxassetid://3486906113"] = {name = "Hatched Egg Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2848462165"] = {name = "Heart Stroller", prices = {["default"] = 556.95}},
    ["rbxassetid://6475613319"] = {name = "High Heel Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6967530077"] = {name = "Hover Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670917"] = {name = "Ice Cream Stroller", prices = {["default"] = 65.63}},
    ["rbxassetid://3486906383"] = {name = "Kangaroo Stroller", prices = {["default"] = 9.17}},
    ["rbxassetid://7368046225"] = {name = "Lunar Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936630605"] = {name = "Magic Carpet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936629525"] = {name = "Magic Moon Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6309085791"] = {name = "Palanquin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936631399"] = {name = "Pelican Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670918"] = {name = "Pizza Stroller", prices = {["default"] = 16.06}},
    ["rbxassetid://3009779443"] = {name = "Popsicle Stroller", prices = {["default"] = 6.56}},
    ["rbxassetid://6936628317"] = {name = "Princess Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://5882036757"] = {name = "Pumpkin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052388"] = {name = "Quad Stroller", prices = {["default"] = 185.07}},
    ["rbxassetid://2408035750"] = {name = "Race Car Stroller", prices = {["default"] = 52.5}},
    ["rbxassetid://6710108407"] = {name = "Rainbow Stroller", prices = {["default"] = 44.63}},
    ["rbxassetid://4470748252"] = {name = "Reindeer Stroller", prices = {["default"] = 5.96}},
    ["rbxassetid://8526099597"] = {name = "RGB Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2981204560"] = {name = "Rocket Ship Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://13986982302"] = {name = "Shopping Cart Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936628967"] = {name = "Teacup Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2982964426"] = {name = "Throne Stroller", prices = {["default"] = 4.38}},
    ["rbxassetid://2657671637"] = {name = "Trike Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544584"] = {name = "Triple Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277803"] = {name = "Unicorn Stroller", prices = {["default"] = 75.87}},
    ["rbxassetid://2466291803"] = {name = "Vampire Stroller", prices = {["default"] = 92.87}},
    ["rbxassetid://3066606234"] = {name = "Wheelbarrow Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://113061955717247"] = {name = "Admin Abuse Box", prices = {["default"] = 2.1}},
    ["rbxassetid://5888839551"] = {name = "Bat Box", prices = {["default"] = 63.37}},
    ["rbxassetid://4510471983"] = {name = "Golden Gift", prices = {["default"] = 1002.49}},
    ["rbxassetid://5057100696"] = {name = "Monkey Box", prices = {["default"] = 183.73}},
    ["rbxassetid://6240246974"] = {name = "Ox Box", prices = {["default"] = 4.46}},
    ["rbxassetid://5067925110"] = {name = "Premium Monkey Box", prices = {["default"] = 1524.5}},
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