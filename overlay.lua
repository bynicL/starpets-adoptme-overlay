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
    ["rbxassetid://137637490639925"] = {name = "Royal Mistletroll", prices = {["default"] = 553.88, ["Fly"] = 1137.38, ["Ride"] = 773.07, ["Fly|Ride"] = 761.25, ["Neon"] = 5250, ["Neon|Ride"] = 2842.89, ["Neon|Fly|Ride"] = 2797.05, ["Mega|Fly|Ride"] = 9170.6}},
    ["rbxassetid://140355753768438"] = {name = "Moonbeam Peacock", prices = {["default"] = 354.35, ["Fly"] = 505.93, ["Ride"] = 426.39, ["Fly|Ride"] = 406.88, ["Neon|Ride"] = 2231.25, ["Neon|Fly|Ride"] = 2361.19}},
    ["rbxassetid://18117855573"] = {name = "Balloon Unicorn", prices = {["default"] = 7105.6, ["Ride"] = 5865.57, ["Fly|Ride"] = 5630.63, ["Neon"] = 26293.61, ["Neon|Fly|Ride"] = 22645.25, ["Mega|Fly|Ride"] = 63956.55}},
    ["rbxassetid://75782719698946"] = {name = "Red Dutch Guinea Pig", prices = {["default"] = 131.25, ["Ride"] = 154.72, ["Fly|Ride"] = 262.5, ["Neon"] = 777.53, ["Neon|Ride"] = 915.66, ["Neon|Fly|Ride"] = 1137.38, ["Mega|Fly|Ride"] = 6217.87}},
    ["rbxassetid://5067924142"] = {name = "Albino Monkey", prices = {["default"] = 523.68, ["Fly"] = 668.36, ["Ride"] = 433.13, ["Fly|Ride"] = 485.63, ["Neon|Ride"] = 2136.17, ["Neon|Fly|Ride"] = 1404.38, ["Mega|Fly|Ride"] = 4987.5}},
    ["rbxassetid://108312620331321"] = {name = "Villain Gibbon", prices = {["default"] = 7.87, ["Ride"] = 42.35, ["Fly|Ride"] = 100.22, ["Neon"] = 31.63, ["Neon|Ride"] = 93.81, ["Neon|Fly|Ride"] = 284.62, ["Mega"] = 223.13, ["Mega|Ride"] = 212.31, ["Mega|Fly|Ride"] = 318.73}},
    ["rbxassetid://17255958862"] = {name = "Alicorn", prices = {["default"] = 3.28, ["Fly"] = 30.19, ["Ride"] = 18.38, ["Fly|Ride"] = 52.5, ["Neon"] = 14.44, ["Neon|Fly"] = 49.95, ["Neon|Ride"] = 35.85, ["Neon|Fly|Ride"] = 105.39, ["Mega"] = 124.52, ["Mega|Fly"] = 181.23, ["Mega|Ride"] = 142.9, ["Mega|Fly|Ride"] = 229.69}},
    ["rbxassetid://90170598608675"] = {name = "Moonbeam Butterfly", prices = {["default"] = 100.15, ["Ride"] = 124.74, ["Fly|Ride"] = 165.23, ["Neon"] = 566.03, ["Neon|Ride"] = 511.88, ["Neon|Fly|Ride"] = 626.79, ["Mega|Ride"] = 1918.71, ["Mega|Fly|Ride"] = 1515.44}},
    ["rbxassetid://7126722445"] = {name = "Goldhorn", prices = {["default"] = 31.49, ["Fly"] = 105.82, ["Ride"] = 42.63, ["Fly|Ride"] = 88.35, ["Neon"] = 280.35, ["Neon|Ride"] = 179.82, ["Neon|Fly|Ride"] = 200.42, ["Mega"] = 2100, ["Mega|Ride"] = 638.51, ["Mega|Fly|Ride"] = 675.09}},
    ["rbxassetid://13186021971"] = {name = "Cuddly Candle", prices = {["default"] = 13.11, ["Fly"] = 40.52, ["Ride"] = 28.76, ["Fly|Ride"] = 59.71, ["Neon"] = 132.9, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 142.86, ["Mega|Ride"] = 709.93, ["Mega|Fly|Ride"] = 517.37}},
    ["rbxassetid://14146196672"] = {name = "Gargoyle", prices = {["default"] = 28.64, ["Fly"] = 54.38, ["Ride"] = 39.64, ["Fly|Ride"] = 78.75, ["Neon"] = 262.5, ["Neon|Ride"] = 236.65, ["Neon|Fly|Ride"] = 167.84, ["Mega|Ride"] = 947.64, ["Mega|Fly|Ride"] = 912.19}},
    ["rbxassetid://129762233626342"] = {name = "Royal Moon Egg", prices = {["default"] = 60.29}},
    ["rbxassetid://89693546199400"] = {name = "Cupid Dragon", prices = {["default"] = 262.5, ["Fly"] = 412.68, ["Ride"] = 328.78, ["Fly|Ride"] = 379.3, ["Neon|Ride"] = 985.69, ["Neon|Fly|Ride"] = 938.44, ["Mega|Fly|Ride"] = 4009.69}},
    ["rbxassetid://8665606875"] = {name = "Dancing Dragon", prices = {["default"] = 100.22, ["Fly"] = 148.18, ["Ride"] = 89.25, ["Fly|Ride"] = 135.23, ["Neon"] = 1421.99, ["Neon|Fly|Ride"] = 509.25, ["Mega|Fly|Ride"] = 2099.98}},
    ["rbxassetid://110411427278536"] = {name = "Huntsman Robin", prices = {["default"] = 2.5, ["Ride"] = 53.64, ["Fly|Ride"] = 92.76, ["Neon"] = 17.07, ["Neon|Ride"] = 42.66, ["Neon|Fly|Ride"] = 81.03, ["Mega"] = 140.05, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 425.33}},
    ["rbxassetid://10925517718"] = {name = "Lava Dragon", prices = {["default"] = 123.38, ["Fly"] = 124.69, ["Ride"] = 131.25, ["Fly|Ride"] = 178.5, ["Neon"] = 625.72, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 424.86, ["Mega|Fly|Ride"] = 1967.44}},
    ["rbxassetid://4797806482"] = {name = "Diamond Griffin", prices = {["default"] = 2.63, ["Fly"] = 21.74, ["Ride"] = 12.79, ["Fly|Ride"] = 34.47, ["Neon"] = 24.05, ["Neon|Fly"] = 106.61, ["Neon|Ride"] = 50.12, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 169.51, ["Mega|Ride"] = 326.82, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://122648024705835"] = {name = "Scarebear", prices = {["default"] = 31.35, ["Fly"] = 140.44, ["Ride"] = 62.97, ["Fly|Ride"] = 106.61, ["Neon"] = 142.76, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 311.26, ["Mega"] = 687.32, ["Mega|Ride"] = 511.38, ["Mega|Fly|Ride"] = 949.77}},
    ["rbxassetid://13104102169"] = {name = "Danger Egg", prices = {["default"] = 38.06}},
    ["rbxassetid://133163961974577"] = {name = "2D Doggy", prices = {["default"] = 54.8, ["Ride"] = 170.57, ["Fly|Ride"] = 426.39, ["Neon"] = 236.25, ["Mega"] = 1597.86, ["Mega|Fly|Ride"] = 3108.95}},
    ["rbxassetid://126071806166898"] = {name = "Evil Chick", prices = {["default"] = 7.19, ["Fly"] = 42.66, ["Ride"] = 23.62, ["Fly|Ride"] = 142.86, ["Neon"] = 62.97, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 60.77, ["Neon|Fly|Ride"] = 127.37, ["Mega"] = 2357.88, ["Mega|Ride"] = 469.03, ["Mega|Fly|Ride"] = 622.5}},
    ["rbxassetid://5721843247"] = {name = "Dodo", prices = {["default"] = 29.28, ["Fly"] = 99.75, ["Ride"] = 49.76, ["Fly|Ride"] = 90.43, ["Neon"] = 91.88, ["Neon|Ride"] = 196.69, ["Neon|Fly|Ride"] = 234.94, ["Mega"] = 1681.32, ["Mega|Fly|Ride"] = 798}},
    ["rbxassetid://119640582603552"] = {name = "Violet Butterfly", prices = {["default"] = 32.82, ["Ride"] = 65.54, ["Fly|Ride"] = 124.2, ["Neon"] = 210, ["Neon|Ride"] = 426.39, ["Neon|Fly|Ride"] = 226.22, ["Mega"] = 1671.94, ["Mega|Ride"] = 1060.63, ["Mega|Fly|Ride"] = 1278.38}},
    ["rbxassetid://16088264958"] = {name = "Volcanic Rhino", prices = {["default"] = 33.06, ["Ride"] = 31.4, ["Fly|Ride"] = 57.58, ["Neon"] = 171.4, ["Neon|Ride"] = 235.59, ["Neon|Fly|Ride"] = 284.62, ["Mega"] = 711, ["Mega|Ride"] = 752.57, ["Mega|Fly|Ride"] = 639.64}},
    ["rbxassetid://75251818654427"] = {name = "Apple Owl", prices = {["default"] = 37.99, ["Fly"] = 97.02, ["Ride"] = 83, ["Fly|Ride"] = 70.88, ["Neon"] = 317.63, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 315, ["Mega"] = 1137.38, ["Mega|Ride"] = 3197.84, ["Mega|Fly|Ride"] = 1305.61}},
    ["rbxassetid://3181727433"] = {name = "Dragon", prices = {["default"] = 3.92, ["Fly"] = 16.92, ["Ride"] = 18.38, ["Fly|Ride"] = 43.62, ["Neon"] = 27.43, ["Neon|Fly"] = 46.6, ["Neon|Ride"] = 28.8, ["Neon|Fly|Ride"] = 81.29, ["Mega"] = 110.2, ["Mega|Fly"] = 28450.32, ["Mega|Ride"] = 140.44, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://121496682360324"] = {name = "Sugar Axolotl", prices = {["default"] = 255.94, ["Ride"] = 292.69, ["Fly|Ride"] = 367.19, ["Neon|Ride"] = 2984.66, ["Neon|Fly|Ride"] = 1416.19, ["Mega"] = 10517.68, ["Mega|Fly|Ride"] = 5329.72}},
    ["rbxassetid://11694854226"] = {name = "Shetland Pony Light Brown", prices = {["default"] = 11.61, ["Ride"] = 28.8, ["Fly|Ride"] = 135.87, ["Neon"] = 241.98, ["Neon|Ride"] = 139.9, ["Mega"] = 711, ["Mega|Fly|Ride"] = 639.59}},
    ["rbxassetid://4797806957"] = {name = "Golden Unicorn", prices = {["default"] = 4.99, ["Fly"] = 31.39, ["Ride"] = 20.06, ["Fly|Ride"] = 36.74, ["Neon"] = 42.66, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 91.24, ["Mega"] = 330.45, ["Mega|Fly"] = 349.73, ["Mega|Ride"] = 284.62, ["Mega|Fly|Ride"] = 334.69}},
    ["rbxassetid://110822620060051"] = {name = "Frost Phoenix", prices = {["default"] = 78.68, ["Fly"] = 72.19, ["Ride"] = 105.52, ["Fly|Ride"] = 101.42, ["Neon"] = 249.38, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 262.38, ["Mega"] = 1294.08, ["Mega|Ride"] = 3108.95, ["Mega|Fly|Ride"] = 1249.31}},
    ["rbxassetid://13894724323"] = {name = "Billy Goat", prices = {["default"] = 12.74, ["Ride"] = 27.56, ["Fly|Ride"] = 115.5, ["Neon"] = 70.6, ["Neon|Ride"] = 92.69, ["Neon|Fly|Ride"] = 114.07, ["Mega"] = 656.25, ["Mega|Fly|Ride"] = 505.28}},
    ["rbxassetid://123037843357105"] = {name = "Glormy Leo", prices = {["default"] = 183.75, ["Fly"] = 245.44, ["Ride"] = 241.98, ["Fly|Ride"] = 265.13, ["Neon"] = 777.54, ["Neon|Ride"] = 624.66, ["Neon|Fly|Ride"] = 707.8, ["Mega"] = 6395.67, ["Mega|Fly|Ride"] = 2493.75}},
    ["rbxassetid://12479078933"] = {name = "Southeast Asia Egg", prices = {["default"] = 32.82}},
    ["rbxassetid://122739780018633"] = {name = "Quetzalcoatl", prices = {["default"] = 3.84, ["Fly"] = 18.38, ["Ride"] = 27.72, ["Fly|Ride"] = 45.94, ["Neon"] = 20.98, ["Neon|Fly"] = 77.37, ["Neon|Ride"] = 28.35, ["Neon|Fly|Ride"] = 213.21, ["Mega"] = 157.4, ["Mega|Fly"] = 224.33, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://70953296065239"] = {name = "Frostbite Bear", prices = {["default"] = 404.25, ["Ride"] = 433.13, ["Fly|Ride"] = 544.69, ["Neon"] = 2416.51, ["Neon|Ride"] = 2413.3, ["Neon|Fly|Ride"] = 1942.5, ["Mega"] = 12364.94, ["Mega|Ride"] = 52456.62, ["Mega|Fly|Ride"] = 9450.36}},
    ["rbxassetid://14978701948"] = {name = "Scarecrow Crow", prices = {["default"] = 6.54, ["Ride"] = 26.23, ["Fly|Ride"] = 70.88, ["Neon"] = 42, ["Neon|Fly"] = 142.86, ["Neon|Ride"] = 42.39, ["Neon|Fly|Ride"] = 210, ["Mega"] = 526.32, ["Mega|Fly"] = 1088.78, ["Mega|Ride"] = 527.66, ["Mega|Fly|Ride"] = 668.36}},
    ["rbxassetid://11191341630"] = {name = "Jousting Horse", prices = {["default"] = 90.41, ["Ride"] = 102.38, ["Fly|Ride"] = 160.49, ["Neon"] = 697.15, ["Neon|Ride"] = 433.13, ["Neon|Fly|Ride"] = 673.31, ["Mega|Ride"] = 6074.25, ["Mega|Fly|Ride"] = 1974.37}},
    ["rbxassetid://76801905892592"] = {name = "Royal Aztec Egg", prices = {["default"] = 32.12}},
    ["rbxassetid://98801943598121"] = {name = "Priceless Shrimp", prices = {["default"] = 17.51, ["Ride"] = 40.69, ["Fly|Ride"] = 105, ["Neon"] = 155.35, ["Neon|Ride"] = 249.44, ["Neon|Fly|Ride"] = 472.5, ["Mega"] = 554.3, ["Mega|Ride"] = 622.5, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://95214789806437"] = {name = "Aztec Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://18515755354"] = {name = "Cheetah", prices = {["default"] = 150.94, ["Ride"] = 198.59, ["Fly|Ride"] = 233.16, ["Neon"] = 562.93, ["Neon|Ride"] = 446.25, ["Neon|Fly|Ride"] = 618.27, ["Mega|Fly|Ride"] = 1837.5}},
    ["rbxassetid://18117855114"] = {name = "Corn Doggo", prices = {["default"] = 99.75, ["Fly"] = 185.5, ["Ride"] = 141.75, ["Fly|Ride"] = 241.98, ["Neon"] = 385.87, ["Neon|Ride"] = 307.85, ["Neon|Fly|Ride"] = 361.59, ["Mega"] = 1705.52, ["Mega|Ride"] = 1748.16, ["Mega|Fly|Ride"] = 1468.69}},
    ["rbxassetid://8972175010"] = {name = "Woodland Egg", prices = {["default"] = 47.24}},
    ["rbxassetid://3710823011"] = {name = "Golden Penguin", prices = {["default"] = 52.91, ["Fly"] = 53.31, ["Ride"] = 45.65, ["Fly|Ride"] = 73.5, ["Neon|Ride"] = 480.29, ["Neon|Fly|Ride"] = 294, ["Mega"] = 4263.79, ["Mega|Fly|Ride"] = 1207.5}},
    ["rbxassetid://136490701345923"] = {name = "Glormy Crab", prices = {["default"] = 5.41, ["Fly"] = 100.22, ["Ride"] = 44.05, ["Fly|Ride"] = 131.25, ["Neon"] = 22.28, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 228.13, ["Mega"] = 124.69, ["Mega|Fly"] = 381.21, ["Mega|Ride"] = 142.86, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://14782580581"] = {name = "Vampire Dragon", prices = {["default"] = 339.56, ["Fly"] = 288.74, ["Ride"] = 297.94, ["Fly|Ride"] = 308.13, ["Neon|Fly"] = 1108.59, ["Neon|Ride"] = 1235.43, ["Neon|Fly|Ride"] = 925.32, ["Mega|Fly|Ride"] = 3150}},
    ["rbxassetid://88405494856204"] = {name = "Solaris", prices = {["default"] = 51.19, ["Fly"] = 78.48, ["Ride"] = 51.19, ["Fly|Ride"] = 126.86, ["Neon"] = 196.88, ["Neon|Fly"] = 223.13, ["Neon|Ride"] = 296.09, ["Neon|Fly|Ride"] = 356.04, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://84468510887759"] = {name = "Orchid Butterfly", prices = {["default"] = 3497.12, ["Ride"] = 2756.25, ["Fly|Ride"] = 3084.38, ["Neon"] = 15543.49, ["Neon|Fly|Ride"] = 13323.22}},
    ["rbxassetid://11109286837"] = {name = "Lava Wolf", prices = {["default"] = 24.68, ["Fly"] = 228.13, ["Ride"] = 36.75, ["Fly|Ride"] = 106.32, ["Neon"] = 216.61, ["Neon|Ride"] = 223.13, ["Neon|Fly|Ride"] = 349.64, ["Mega"] = 1918.71, ["Mega|Ride"] = 1038.24, ["Mega|Fly|Ride"] = 886.89}},
    ["rbxassetid://12403863809"] = {name = "Albino Gorilla", prices = {["default"] = 79.96, ["Ride"] = 90.57, ["Fly|Ride"] = 87.72, ["Neon"] = 311.26, ["Neon|Ride"] = 298.48, ["Neon|Fly|Ride"] = 529.25, ["Mega"] = 6395.67, ["Mega|Ride"] = 1865.14, ["Mega|Fly|Ride"] = 1422.16}},
    ["rbxassetid://6060988121"] = {name = "Snow Owl", prices = {["default"] = 22.16, ["Fly"] = 53.63, ["Ride"] = 44.63, ["Fly|Ride"] = 86.02, ["Neon"] = 124.69, ["Neon|Ride"] = 118.02, ["Neon|Fly|Ride"] = 198.98, ["Mega"] = 2598.75, ["Mega|Fly|Ride"] = 589.46}},
    ["rbxassetid://112630556645658"] = {name = "Moon Egg", prices = {["default"] = 8.11}},
    ["rbxassetid://10357473556"] = {name = "Golden Chow-Chow", prices = {["default"] = 45.94, ["Ride"] = 42, ["Fly|Ride"] = 105, ["Neon"] = 196.88, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 279.29, ["Mega|Fly|Ride"] = 1421.99}},
    ["rbxassetid://5721843384"] = {name = "Fossil Egg", prices = {["default"] = 44.79}},
    ["rbxassetid://92775688228060"] = {name = "Papa Moose", prices = {["default"] = 284.62, ["Ride"] = 242.49, ["Fly|Ride"] = 341.24, ["Mega|Fly|Ride"] = 5685.75}},
    ["rbxassetid://12479991588"] = {name = "Frost Unicorn", prices = {["default"] = 721.88, ["Ride"] = 597.19, ["Fly|Ride"] = 602.44, ["Neon|Ride"] = 2842.89, ["Neon|Fly|Ride"] = 2274.74, ["Mega|Fly|Ride"] = 8400}},
    ["rbxassetid://9661880325"] = {name = "Zodiac Minion Egg", prices = {["default"] = 6.41}},
    ["rbxassetid://7126719832"] = {name = "Phoenix", prices = {["default"] = 19.69, ["Fly"] = 36.75, ["Ride"] = 32.82, ["Fly|Ride"] = 67.55, ["Neon"] = 187.92, ["Neon|Fly"] = 284.62, ["Neon|Ride"] = 142.86, ["Neon|Fly|Ride"] = 173.24, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 695.63}},
    ["rbxassetid://119386690822810"] = {name = "Royal Fairytale Egg", prices = {["default"] = 11.82}},
    ["rbxassetid://4440866299"] = {name = "Crow", prices = {["default"] = 4593.74, ["Fly"] = 6395.67, ["Ride"] = 5755.32, ["Fly|Ride"] = 4331.25, ["Neon|Fly|Ride"] = 9948.74, ["Mega|Fly|Ride"] = 40473.57}},
    ["rbxassetid://4797806531"] = {name = "Diamond Unicorn", prices = {["default"] = 8.22, ["Fly"] = 25.91, ["Ride"] = 21.32, ["Fly|Ride"] = 63.97, ["Neon"] = 58.97, ["Neon|Ride"] = 68.25, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 425.33, ["Mega|Ride"] = 497.6, ["Mega|Fly|Ride"] = 405.57}},
    ["rbxassetid://88817325500927"] = {name = "Kraken", prices = {["default"] = 9.17, ["Fly"] = 79.96, ["Ride"] = 27.57, ["Fly|Ride"] = 39.38, ["Neon"] = 57.75, ["Neon|Ride"] = 69.69, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 319.8, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 1458.19}},
    ["rbxassetid://9490243442"] = {name = "Diamond King Penguin", prices = {["default"] = 144.38, ["Fly"] = 131.25, ["Ride"] = 128.61, ["Fly|Ride"] = 170.57, ["Neon|Fly|Ride"] = 583.09}},
    ["rbxassetid://107787284008278"] = {name = "Primal Kaijunior", prices = {["default"] = 12.84, ["Ride"] = 24.94, ["Fly|Ride"] = 142.86, ["Neon"] = 100.01, ["Neon|Ride"] = 166.41, ["Neon|Fly|Ride"] = 137.45, ["Mega"] = 1137.38, ["Mega|Ride"] = 527.58, ["Mega|Fly|Ride"] = 984.38}},
    ["rbxassetid://4506837037"] = {name = "Arctic Reindeer", prices = {["default"] = 1718.32, ["Fly"] = 2165.63, ["Ride"] = 1848.35, ["Fly|Ride"] = 1522.5, ["Neon|Ride"] = 5401.14, ["Neon|Fly|Ride"] = 3346.88, ["Mega|Fly|Ride"] = 10500}},
    ["rbxassetid://4184878149"] = {name = "Bat Dragon", prices = {["default"] = 27680.63, ["Ride"] = 24806.25, ["Fly|Ride"] = 20868.75, ["Neon|Ride"] = 65625, ["Neon|Fly|Ride"] = 76125, ["Mega"] = 210000, ["Mega|Fly|Ride"] = 198976.28}},
    ["rbxassetid://118641789458122"] = {name = "Gilded Snake", prices = {["default"] = 13, ["Fly"] = 393.75, ["Ride"] = 42.66, ["Fly|Ride"] = 100.22, ["Neon"] = 113.25, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 225.75, ["Mega"] = 1137.38, ["Mega|Ride"] = 745.11, ["Mega|Fly|Ride"] = 1034.24}},
    ["rbxassetid://71844856693163"] = {name = "Purrowl", prices = {["default"] = 2.63, ["Fly"] = 68.23, ["Ride"] = 36.15, ["Fly|Ride"] = 137.57, ["Neon"] = 11.82, ["Neon|Fly"] = 56.43, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 108.23, ["Mega"] = 114.34, ["Mega|Ride"] = 144.24, ["Mega|Fly|Ride"] = 238.88}},
    ["rbxassetid://7195311687"] = {name = "Mythic Egg", prices = {["default"] = 19.57}},
    ["rbxassetid://102330087609546"] = {name = "Fire Mare", prices = {["default"] = 3.94, ["Fly"] = 52.5, ["Ride"] = 20.82, ["Fly|Ride"] = 63, ["Neon"] = 40.36, ["Neon|Ride"] = 117.69, ["Neon|Fly|Ride"] = 463.32, ["Mega"] = 258.8, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 389.36}},
    ["rbxassetid://16659215347"] = {name = "Candyfloss Chick", prices = {["default"] = 708.75, ["Ride"] = 686.46, ["Fly|Ride"] = 728.44, ["Neon"] = 3806.25, ["Neon|Fly|Ride"] = 2349.38, ["Mega"] = 11370.42, ["Mega|Fly|Ride"] = 10476.1}},
    ["rbxassetid://9281950769"] = {name = "Sugar Glider", prices = {["default"] = 1236.52, ["Ride"] = 997.5, ["Fly|Ride"] = 1161.57, ["Neon|Fly|Ride"] = 3287.82, ["Mega|Fly|Ride"] = 13502.31}},
    ["rbxassetid://15485137935"] = {name = "Fleur De Ice", prices = {["default"] = 19.46, ["Fly"] = 74.62, ["Ride"] = 42, ["Fly|Ride"] = 88.49, ["Neon"] = 86.27, ["Neon|Ride"] = 114.21, ["Neon|Fly|Ride"] = 275.63, ["Mega|Ride"] = 462, ["Mega|Fly|Ride"] = 577.5}},
    ["rbxassetid://6498256269"] = {name = "Ocean Egg", prices = {["default"] = 27.57}},
    ["rbxassetid://8704877940"] = {name = "Lavender Dragon", prices = {["default"] = 58.63, ["Fly"] = 99.75, ["Ride"] = 65.21, ["Fly|Ride"] = 93.28, ["Neon"] = 481.83, ["Neon|Ride"] = 249.38, ["Neon|Fly|Ride"] = 341.12, ["Mega|Fly|Ride"] = 1417.73}},
    ["rbxassetid://13685038182"] = {name = "Leviathan", prices = {["default"] = 63.97, ["Fly"] = 213.21, ["Ride"] = 73.5, ["Fly|Ride"] = 169.15, ["Neon"] = 336, ["Neon|Ride"] = 466.3, ["Neon|Fly|Ride"] = 777.54, ["Mega"] = 2148.12, ["Mega|Ride"] = 1705.52, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://4797806358"] = {name = "Diamond Dragon", prices = {["default"] = 2.63, ["Fly"] = 25.72, ["Ride"] = 16.57, ["Fly|Ride"] = 38.04, ["Neon"] = 21, ["Neon|Ride"] = 56.44, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 283.56, ["Mega|Ride"] = 357.89, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://5862774327"] = {name = "Cerberus", prices = {["default"] = 55.7, ["Fly"] = 78.75, ["Ride"] = 76.06, ["Fly|Ride"] = 105, ["Neon"] = 1137.38, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 257.25, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://74012786571707"] = {name = "Three Blind Mice", prices = {["default"] = 2.63, ["Ride"] = 28.64, ["Fly|Ride"] = 92.76, ["Neon"] = 21, ["Neon|Ride"] = 74.82, ["Neon|Fly|Ride"] = 569.02, ["Mega"] = 118.71, ["Mega|Fly"] = 1137.38, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 833.26}},
    ["rbxassetid://15931348363"] = {name = "Criosphinx", prices = {["default"] = 11.69, ["Fly"] = 31.49, ["Ride"] = 28.44, ["Fly|Ride"] = 74.63, ["Neon"] = 78.75, ["Neon|Ride"] = 138.58, ["Neon|Fly|Ride"] = 210, ["Mega"] = 1050, ["Mega|Fly|Ride"] = 631.04}},
    ["rbxassetid://118278167134251"] = {name = "Influencer Gibbon", prices = {["default"] = 28.61, ["Ride"] = 113.01, ["Fly|Ride"] = 115.14, ["Neon"] = 213.21, ["Neon|Ride"] = 284.62, ["Neon|Fly|Ride"] = 567.1, ["Mega|Fly|Ride"] = 708.01}},
    ["rbxassetid://17059982206"] = {name = "Dimorphodon", prices = {["default"] = 18.38, ["Fly"] = 31.75, ["Ride"] = 45.94, ["Fly|Ride"] = 52.12, ["Neon"] = 103.69, ["Neon|Ride"] = 71.44, ["Neon|Fly|Ride"] = 164.07, ["Mega"] = 1065.95, ["Mega|Ride"] = 466.9, ["Mega|Fly|Ride"] = 456.24}},
    ["rbxassetid://119212313534429"] = {name = "Giant Panda", prices = {["default"] = 4593.75, ["Ride"] = 4593.75, ["Fly|Ride"] = 4555.08, ["Neon"] = 35429.63, ["Neon|Fly|Ride"] = 19687.5}},
    ["rbxassetid://6060998707"] = {name = "Frost Fury", prices = {["default"] = 209.99, ["Fly"] = 234.66, ["Ride"] = 209.99, ["Fly|Ride"] = 284.62, ["Neon"] = 525, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 525, ["Mega|Fly|Ride"] = 1832.34}},
    ["rbxassetid://88882779021298"] = {name = "Kitty Bat", prices = {["default"] = 23.29, ["Fly"] = 61.85, ["Ride"] = 43.2, ["Fly|Ride"] = 100.22, ["Neon"] = 48.62, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 69.72, ["Neon|Fly|Ride"] = 140.44, ["Mega"] = 236.24, ["Mega|Ride"] = 234.26, ["Mega|Fly|Ride"] = 400.6}},
    ["rbxassetid://16441372760"] = {name = "Diamond Mahi Mahi", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Fly|Ride"] = 85.3, ["Neon"] = 16.01, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 52.5, ["Mega"] = 142.86}},
    ["rbxassetid://3199974169"] = {name = "Royal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://84714602656867"] = {name = "Slimingo", prices = {["default"] = 25.66, ["Fly"] = 121.26, ["Ride"] = 40.69, ["Fly|Ride"] = 109.59, ["Neon"] = 116.82, ["Neon|Fly"] = 334.58, ["Neon|Ride"] = 124.4, ["Neon|Fly|Ride"] = 319.8, ["Mega"] = 320.77, ["Mega|Ride"] = 423.94, ["Mega|Fly|Ride"] = 443.63}},
    ["rbxassetid://3409443710"] = {name = "Giraffe", prices = {["default"] = 18571.88, ["Ride"] = 14213.29, ["Fly|Ride"] = 10893.75, ["Neon|Fly|Ride"] = 23625, ["Mega|Fly|Ride"] = 131250}},
    ["rbxassetid://121215031043780"] = {name = "Velocirooster", prices = {["default"] = 124.69, ["Ride"] = 131.24, ["Fly|Ride"] = 213.21, ["Neon"] = 1398.87, ["Neon|Ride"] = 1050, ["Neon|Fly|Ride"] = 958.12, ["Mega"] = 2984.66, ["Mega|Fly|Ride"] = 4662.82}},
    ["rbxassetid://5067925034"] = {name = "Ninja Monkey", prices = {["default"] = 42, ["Fly"] = 459.38, ["Ride"] = 49.87, ["Fly|Ride"] = 98.44, ["Neon|Fly"] = 466.3, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 262.5, ["Mega|Fly|Ride"] = 1858.5}},
    ["rbxassetid://10618035564"] = {name = "Baku", prices = {["default"] = 7.65, ["Ride"] = 21, ["Fly|Ride"] = 71.31, ["Neon"] = 62.94, ["Neon|Ride"] = 82.67, ["Neon|Fly|Ride"] = 99.47, ["Mega"] = 369.9, ["Mega|Ride"] = 340.91, ["Mega|Fly|Ride"] = 406.88}},
    ["rbxassetid://13665641282"] = {name = "Shark Puppy", prices = {["default"] = 328.01, ["Fly"] = 852.5, ["Ride"] = 367.5, ["Fly|Ride"] = 354.38, ["Neon"] = 1312.5, ["Neon|Ride"] = 1421.99, ["Neon|Fly|Ride"] = 1323.56, ["Mega"] = 4233.39, ["Mega|Fly|Ride"] = 5123.01}},
    ["rbxassetid://119447343321908"] = {name = "Tealwood Monster", prices = {["default"] = 6.92, ["Fly"] = 57.75, ["Ride"] = 33.5, ["Fly|Ride"] = 78.75, ["Neon"] = 32.17, ["Neon|Ride"] = 57.58, ["Mega"] = 115.54, ["Mega|Fly"] = 278.37, ["Mega|Ride"] = 203.61, ["Mega|Fly|Ride"] = 296.35}},
    ["rbxassetid://85568505745239"] = {name = "Latte Kitsune", prices = {["default"] = 95.49, ["Fly"] = 185.5, ["Ride"] = 111.3, ["Fly|Ride"] = 183.75, ["Neon"] = 282.19, ["Neon|Ride"] = 356.65, ["Neon|Fly|Ride"] = 380.63, ["Mega"] = 2177.55, ["Mega|Fly|Ride"] = 1575}},
    ["rbxassetid://3181727727"] = {name = "Griffin", prices = {["default"] = 7.46, ["Fly"] = 14.44, ["Ride"] = 15.86, ["Fly|Ride"] = 32.4, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 77.12, ["Mega"] = 2558.28, ["Mega|Fly|Ride"] = 351.75}},
    ["rbxassetid://4822753215"] = {name = "Golden Egg", prices = {["default"] = 6.57}},
    ["rbxassetid://116463571924920"] = {name = "Prismatic Butterfly", prices = {["default"] = 73.18, ["Ride"] = 97.02, ["Fly|Ride"] = 525, ["Neon"] = 426.39, ["Neon|Fly"] = 1705.52, ["Neon|Ride"] = 369.9, ["Neon|Fly|Ride"] = 569.22, ["Mega|Ride"] = 2231.25, ["Mega|Fly|Ride"] = 1538.74}},
    ["rbxassetid://8596153183"] = {name = "Chameleon", prices = {["default"] = 10, ["Ride"] = 24.93, ["Fly|Ride"] = 81, ["Neon"] = 83.15, ["Neon|Ride"] = 58.97, ["Neon|Fly|Ride"] = 214.51, ["Mega"] = 392.27, ["Mega|Ride"] = 511.88, ["Mega|Fly|Ride"] = 498.26}},
    ["rbxassetid://110774856122162"] = {name = "Gemstone Egg", prices = {["default"] = 22.05}},
    ["rbxassetid://14892649590"] = {name = "Dire Stag", prices = {["default"] = 19.69, ["Fly"] = 210, ["Ride"] = 44.31, ["Fly|Ride"] = 139.9, ["Neon"] = 202.84, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 200.42, ["Mega"] = 1543.5, ["Mega|Ride"] = 682.22, ["Mega|Fly|Ride"] = 597.18}},
    ["rbxassetid://106744890070136"] = {name = "Oakee Wizard", prices = {["default"] = 3.91, ["Ride"] = 31.49, ["Neon"] = 19.69, ["Neon|Ride"] = 142.86, ["Neon|Fly|Ride"] = 213.21, ["Mega"] = 108.94, ["Mega|Ride"] = 254.78, ["Mega|Fly|Ride"] = 396.38}},
    ["rbxassetid://9938967576"] = {name = "Chocolate Chow-Chow", prices = {["default"] = 13.94, ["Ride"] = 27.07, ["Fly|Ride"] = 76.39, ["Neon"] = 50.03, ["Neon|Ride"] = 154.88, ["Neon|Fly|Ride"] = 311.26, ["Mega"] = 701.42, ["Mega|Ride"] = 585.2, ["Mega|Fly|Ride"] = 468.57}},
    ["rbxassetid://9174893483"] = {name = "Mechapup", prices = {["default"] = 216.57, ["Fly"] = 349.64, ["Ride"] = 288.74, ["Fly|Ride"] = 321.49, ["Neon|Fly|Ride"] = 1385.73, ["Mega"] = 6395.67, ["Mega|Fly|Ride"] = 8953.93}},
    ["rbxassetid://15292843858"] = {name = "Mecha Meow", prices = {["default"] = 30.18, ["Ride"] = 41.97, ["Fly|Ride"] = 129.51, ["Neon"] = 253.32, ["Neon|Ride"] = 183.72, ["Mega"] = 851.71, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://15931200262"] = {name = "Cactus Friend", prices = {["default"] = 48.57, ["Ride"] = 60.38, ["Fly|Ride"] = 94.5, ["Neon"] = 105, ["Neon|Fly"] = 199.35, ["Neon|Ride"] = 209.84, ["Neon|Fly|Ride"] = 189, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 769.38}},
    ["rbxassetid://127221459636244"] = {name = "Strawberry Shortcake Ducky", prices = {["default"] = 21.33, ["Ride"] = 45.54, ["Fly|Ride"] = 116.73, ["Neon"] = 81.37, ["Neon|Ride"] = 156.22, ["Neon|Fly|Ride"] = 233.16, ["Mega"] = 363.57, ["Mega|Ride"] = 336, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://4470748644"] = {name = "Frost Dragon", prices = {["default"] = 11287.5, ["Fly"] = 9949.52, ["Ride"] = 11089.32, ["Fly|Ride"] = 6985.12, ["Neon|Fly|Ride"] = 13429.5, ["Mega|Fly|Ride"] = 47250}},
    ["rbxassetid://15365667976"] = {name = "Chocolate Chip Bat Dragon", prices = {["default"] = 1632, ["Fly"] = 2331.41, ["Ride"] = 1639.43, ["Fly|Ride"] = 1522.5, ["Neon"] = 7771.76, ["Neon|Fly|Ride"] = 3150, ["Mega|Fly|Ride"] = 15319.35}},
    ["rbxassetid://16898343164"] = {name = "Pirate Ghost Capuchin Monkey", prices = {["default"] = 334.69, ["Ride"] = 392.44, ["Fly|Ride"] = 498.75, ["Neon"] = 1420.06, ["Neon|Ride"] = 1065.95, ["Neon|Fly|Ride"] = 1362.29, ["Mega"] = 14437.5, ["Mega|Fly|Ride"] = 6112.13}},
    ["rbxassetid://6404812772"] = {name = "Golden Ladybug", prices = {["default"] = 10.5, ["Fly"] = 22.01, ["Ride"] = 18.38, ["Fly|Ride"] = 32, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 131.25, ["Mega|Fly|Ride"] = 547.92}},
    ["rbxassetid://95029455226760"] = {name = "Easter Bunny", prices = {["default"] = 3.94, ["Ride"] = 14.44, ["Fly|Ride"] = 147.12, ["Neon"] = 19.34, ["Neon|Ride"] = 49.05, ["Neon|Fly|Ride"] = 199.35, ["Mega"] = 130.1, ["Mega|Ride"] = 131.24, ["Mega|Fly|Ride"] = 216.57}},
    ["rbxassetid://5307473113"] = {name = "Kitsune", prices = {["default"] = 27.35, ["Fly"] = 31.48, ["Ride"] = 35.43, ["Fly|Ride"] = 75.26, ["Neon"] = 142.86, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 167.88, ["Mega|Fly|Ride"] = 564.38}},
    ["rbxassetid://4797806780"] = {name = "Golden Dragon", prices = {["default"] = 3.94, ["Fly"] = 19.67, ["Ride"] = 11.82, ["Fly|Ride"] = 34.99, ["Neon"] = 19.15, ["Neon|Fly"] = 57.58, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 84, ["Mega"] = 170.57, ["Mega|Ride"] = 233.16, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://135649428081307"] = {name = "Sakura Spirit", prices = {["default"] = 262.5, ["Fly"] = 298.48, ["Ride"] = 254.63, ["Fly|Ride"] = 315, ["Neon|Ride"] = 1095.78, ["Neon|Fly|Ride"] = 905.63, ["Mega|Fly|Ride"] = 3981.29}},
    ["rbxassetid://11109110190"] = {name = "White Amazon", prices = {["default"] = 19.69, ["Fly"] = 32.82, ["Ride"] = 29.07, ["Fly|Ride"] = 66.89, ["Neon"] = 164.17, ["Neon|Ride"] = 83.03, ["Neon|Fly|Ride"] = 125.99, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://9475753542"] = {name = "Golden Albatross", prices = {["default"] = 7.8, ["Fly"] = 21.31, ["Ride"] = 20.27, ["Fly|Ride"] = 32.66, ["Neon|Fly"] = 113.25, ["Neon|Ride"] = 100.22, ["Neon|Fly|Ride"] = 127.94, ["Mega"] = 1575, ["Mega|Ride"] = 540.45, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://12778628831"] = {name = "Emperor Gorilla", prices = {["default"] = 380.63, ["Fly"] = 656.25, ["Ride"] = 484.32, ["Fly|Ride"] = 531.92, ["Neon|Ride"] = 2189.2, ["Mega|Ride"] = 17564.82, ["Mega|Fly|Ride"] = 7391.26}},
    ["rbxassetid://13672542902"] = {name = "Hot Doggo", prices = {["default"] = 1155, ["Ride"] = 1181.25, ["Fly|Ride"] = 1370.25, ["Neon"] = 4988.63, ["Neon|Fly|Ride"] = 3570, ["Mega|Fly|Ride"] = 12600}},
    ["rbxassetid://8070897995"] = {name = "Ice Golem", prices = {["default"] = 39.38, ["Fly"] = 100.22, ["Ride"] = 60.78, ["Fly|Ride"] = 78.75, ["Neon"] = 507.4, ["Neon|Ride"] = 414.75, ["Neon|Fly|Ride"] = 327.26, ["Mega|Fly|Ride"] = 1398.87}},
    ["rbxassetid://128225904426926"] = {name = "Rose Dragon", prices = {["default"] = 155.64, ["Fly"] = 241.97, ["Ride"] = 160.13, ["Fly|Ride"] = 208.58, ["Neon"] = 587.2, ["Neon|Fly"] = 746.06, ["Neon|Ride"] = 622.5, ["Neon|Fly|Ride"] = 615.34, ["Mega|Fly|Ride"] = 3402.5}},
    ["rbxassetid://13883274830"] = {name = "Pirate Hermit Crab", prices = {["default"] = 26.25, ["Ride"] = 48.07, ["Fly|Ride"] = 233.16, ["Neon"] = 284.61, ["Neon|Ride"] = 213.21, ["Mega|Ride"] = 932.57, ["Mega|Fly|Ride"] = 995.6}},
    ["rbxassetid://95213400890066"] = {name = "Diamond Hummingbird", prices = {["default"] = 141.75, ["Ride"] = 127.32, ["Fly|Ride"] = 597.19, ["Neon"] = 1038.24, ["Neon|Fly|Ride"] = 1038.24}},
    ["rbxassetid://10453528102"] = {name = "Diamond Butterfly", prices = {["default"] = 1443.75, ["Fly"] = 2103.42, ["Ride"] = 1394.14, ["Fly|Ride"] = 1601.25, ["Mega|Fly|Ride"] = 31398.21}},
    ["rbxassetid://12778628650"] = {name = "Astronaut Gorilla", prices = {["default"] = 53.31, ["Ride"] = 59.07, ["Fly|Ride"] = 270.77, ["Neon"] = 284.81, ["Neon|Ride"] = 341.12, ["Neon|Fly|Ride"] = 531.92, ["Mega"] = 1991.2, ["Mega|Ride"] = 2345.09, ["Mega|Fly|Ride"] = 1837.5}},
    ["rbxassetid://4708551306"] = {name = "Kangaroo", prices = {["default"] = 620.82, ["Fly"] = 675.94, ["Ride"] = 614.25, ["Fly|Ride"] = 630, ["Neon|Ride"] = 1555.07, ["Neon|Fly|Ride"] = 1050, ["Mega|Fly|Ride"] = 2493.75}},
    ["rbxassetid://9542440966"] = {name = "Capricorn", prices = {["default"] = 30.56, ["Fly"] = 49.05, ["Ride"] = 37.24, ["Fly|Ride"] = 85.05, ["Neon"] = 213.21, ["Neon|Ride"] = 513.45, ["Neon|Fly|Ride"] = 267.75, ["Mega|Fly|Ride"] = 852.77}},
    ["rbxassetid://9678195673"] = {name = "Ancient Dragon", prices = {["default"] = 2.63, ["Fly"] = 14.44, ["Ride"] = 16.74, ["Fly|Ride"] = 34.12, ["Neon"] = 14.44, ["Neon|Fly"] = 51.18, ["Neon|Ride"] = 36.15, ["Neon|Fly|Ride"] = 64.32, ["Mega"] = 121.41, ["Mega|Ride"] = 163.2, ["Mega|Fly|Ride"] = 246.75}},
    ["rbxassetid://132388343771587"] = {name = "Kelp Captain", prices = {["default"] = 52.5, ["Ride"] = 66.94, ["Fly|Ride"] = 252, ["Neon"] = 598.5, ["Neon|Ride"] = 780.28, ["Neon|Fly|Ride"] = 851.71, ["Mega"] = 1398.87, ["Mega|Fly|Ride"] = 1064.89}},
    ["rbxassetid://15148532648"] = {name = "Werewolf", prices = {["default"] = 501.01, ["Fly"] = 899.07, ["Ride"] = 511.88, ["Fly|Ride"] = 514.4, ["Neon|Ride"] = 1710.1, ["Neon|Fly|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 6252.83}},
    ["rbxassetid://86323568215409"] = {name = "Tortoiseshell Guinea Pig", prices = {["default"] = 482.87, ["Ride"] = 553.88, ["Fly|Ride"] = 751.03, ["Neon"] = 3554.94, ["Neon|Fly|Ride"] = 2842.89, ["Mega|Fly|Ride"] = 9949.52}},
    ["rbxassetid://5973019152"] = {name = "Robo Dog", prices = {["default"] = 9.19, ["Fly"] = 16.62, ["Ride"] = 20.48, ["Fly|Ride"] = 39.38, ["Neon"] = 100.22, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 85.26, ["Mega|Fly|Ride"] = 508.91}},
    ["rbxassetid://7734928470"] = {name = "Halloween Golden Mummy Cat", prices = {["default"] = 7.39, ["Ride"] = 21.94, ["Fly|Ride"] = 32.82, ["Neon"] = 100.27, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 426.39, ["Mega"] = 711, ["Mega|Ride"] = 456.24, ["Mega|Fly|Ride"] = 477.75}},
    ["rbxassetid://137429532189183"] = {name = "Fire Stallion", prices = {["default"] = 3.94, ["Fly"] = 39.38, ["Ride"] = 17.14, ["Fly|Ride"] = 50.29, ["Neon"] = 14.44, ["Neon|Fly"] = 71.34, ["Neon|Ride"] = 36.26, ["Neon|Fly|Ride"] = 188.99, ["Mega"] = 109.78, ["Mega|Ride"] = 129.84, ["Mega|Fly|Ride"] = 334.69}},
    ["rbxassetid://7215324578"] = {name = "Axolotl", prices = {["default"] = 24.61, ["Fly"] = 55.44, ["Ride"] = 35.44, ["Fly|Ride"] = 70.88, ["Neon"] = 311.26, ["Neon|Ride"] = 191.88, ["Neon|Fly|Ride"] = 218.02, ["Mega|Fly|Ride"] = 786.19}},
    ["rbxassetid://111805565268081"] = {name = "Black Widow", prices = {["default"] = 26.25, ["Ride"] = 57.58, ["Fly|Ride"] = 622.5, ["Neon"] = 198.28, ["Neon|Ride"] = 406.88, ["Neon|Fly|Ride"] = 638.51, ["Mega"] = 1398.87, ["Mega|Ride"] = 992.4, ["Mega|Fly|Ride"] = 1417.5}},
    ["rbxassetid://103653773461193"] = {name = "Sunglider", prices = {["default"] = 8.81, ["Fly"] = 52.5, ["Ride"] = 27.56, ["Fly|Ride"] = 84, ["Neon"] = 70.88, ["Neon|Fly"] = 93.27, ["Neon|Ride"] = 68.23, ["Neon|Fly|Ride"] = 171.39, ["Mega"] = 426.39, ["Mega|Ride"] = 406.88, ["Mega|Fly|Ride"] = 442.05}},
    ["rbxassetid://6498256069"] = {name = "Shark", prices = {["default"] = 24.86, ["Fly"] = 71.44, ["Ride"] = 34, ["Fly|Ride"] = 85.32, ["Neon"] = 249.47, ["Neon|Ride"] = 183.65, ["Neon|Fly|Ride"] = 216.57, ["Mega"] = 2100, ["Mega|Ride"] = 1212.36, ["Mega|Fly|Ride"] = 774.93}},
    ["rbxassetid://8663440945"] = {name = "Lunar Gold Tiger", prices = {["default"] = 3.94, ["Fly"] = 21.34, ["Ride"] = 15.16, ["Fly|Ride"] = 39.37, ["Neon"] = 14.44, ["Neon|Ride"] = 30.32, ["Neon|Fly|Ride"] = 84, ["Mega"] = 249.44, ["Mega|Ride"] = 466.3, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://94185217299816"] = {name = "Dracula Parrot", prices = {["default"] = 3.91, ["Fly"] = 57.58, ["Ride"] = 22.32, ["Fly|Ride"] = 142.85, ["Neon"] = 22.97, ["Neon|Fly"] = 156.22, ["Neon|Ride"] = 41.96, ["Neon|Fly|Ride"] = 118.33, ["Mega"] = 232.32, ["Mega|Fly"] = 1137.38, ["Mega|Ride"] = 170.46, ["Mega|Fly|Ride"] = 711}},
    ["rbxassetid://4621220431"] = {name = "Golden Rat", prices = {["default"] = 32.06, ["Fly"] = 49.05, ["Ride"] = 36.75, ["Fly|Ride"] = 78.75, ["Neon"] = 328.13, ["Neon|Ride"] = 202.54, ["Neon|Fly|Ride"] = 190.32, ["Mega|Fly|Ride"] = 1076.25}},
    ["rbxassetid://11506045996"] = {name = "Strawberry Shortcake Bat Dragon", prices = {["default"] = 1589.44, ["Fly"] = 1509.38, ["Ride"] = 1575, ["Fly|Ride"] = 1645.94, ["Neon"] = 4819.03, ["Neon|Fly|Ride"] = 3412.5, ["Mega|Ride"] = 20692.4, ["Mega|Fly|Ride"] = 12792.86}},
    ["rbxassetid://11758583912"] = {name = "Winged Tiger", prices = {["default"] = 405.57, ["Fly"] = 537.21, ["Ride"] = 388.12, ["Fly|Ride"] = 405.03, ["Neon"] = 3108.95, ["Neon|Ride"] = 1706.25, ["Neon|Fly|Ride"] = 1704.94, ["Mega|Fly|Ride"] = 7338.97}},
    ["rbxassetid://101160794933271"] = {name = "Matcha Cat", prices = {["default"] = 195.76, ["Ride"] = 281.88, ["Fly|Ride"] = 328.13, ["Neon"] = 914.82, ["Neon|Ride"] = 1137.38, ["Neon|Fly|Ride"] = 918.75, ["Mega|Fly|Ride"] = 3937.5}},
    ["rbxassetid://13892790514"] = {name = "Urban Egg", prices = {["default"] = 39.22}},
    ["rbxassetid://13104109574"] = {name = "Spinosaurus", prices = {["default"] = 22.15, ["Fly"] = 65.63, ["Ride"] = 31.22, ["Fly|Ride"] = 109.59, ["Neon|Ride"] = 426.39, ["Neon|Fly|Ride"] = 418.98, ["Mega"] = 1296.2, ["Mega|Fly|Ride"] = 1231.12}},
    ["rbxassetid://4115248712"] = {name = "Shadow Dragon", prices = {["default"] = 29846.4, ["Fly"] = 20998.69, ["Ride"] = 34781.25, ["Fly|Ride"] = 15743.44, ["Neon|Fly|Ride"] = 35748.62, ["Mega|Fly|Ride"] = 89250}},
    ["rbxassetid://71457697470071"] = {name = "Arctic Dusk Dragon", prices = {["default"] = 209.67, ["Fly"] = 223.13, ["Ride"] = 221.82, ["Fly|Ride"] = 262.5, ["Neon"] = 638.51, ["Neon|Fly"] = 1098.11, ["Neon|Ride"] = 593.25, ["Neon|Fly|Ride"] = 722.75, ["Mega"] = 3482.46, ["Mega|Ride"] = 3269.25, ["Mega|Fly|Ride"] = 2829.03}},
    ["rbxassetid://8566683457"] = {name = "Giant Gold Scarab", prices = {["default"] = 5250, ["Ride"] = 356.04, ["Neon|Fly|Ride"] = 1710.1}},
    ["rbxassetid://16116063171"] = {name = "Rainbow Dragon", prices = {["default"] = 99.65, ["Fly"] = 426.39, ["Ride"] = 65.63, ["Fly|Ride"] = 213.21, ["Neon"] = 483.95, ["Neon|Ride"] = 314.94, ["Neon|Fly|Ride"] = 540.45, ["Mega"] = 1946.97, ["Mega|Fly|Ride"] = 2104.71}},
    ["rbxassetid://9938967130"] = {name = "Black Chow-Chow", prices = {["default"] = 12.68, ["Fly"] = 57.58, ["Ride"] = 26.25, ["Fly|Ride"] = 85.3, ["Neon"] = 91.68, ["Neon|Ride"] = 113.92, ["Neon|Fly|Ride"] = 142.86, ["Mega|Fly|Ride"] = 501.38}},
    ["rbxassetid://116467943923352"] = {name = "Haetae", prices = {["default"] = 3933.45, ["Ride"] = 3570, ["Fly|Ride"] = 3675, ["Neon|Ride"] = 13217.7, ["Neon|Fly|Ride"] = 9843.75}},
    ["rbxassetid://6531232495"] = {name = "Peacock", prices = {["default"] = 20.96, ["Fly"] = 56.44, ["Ride"] = 23.63, ["Fly|Ride"] = 46.88, ["Neon"] = 439.19, ["Neon|Ride"] = 186.54, ["Neon|Fly|Ride"] = 150.94, ["Mega|Fly|Ride"] = 564.38}},
    ["rbxassetid://12557346746"] = {name = "Naga Dragon", prices = {["default"] = 23.25, ["Fly"] = 142.86, ["Ride"] = 38.38, ["Fly|Ride"] = 97.13, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 426.39, ["Mega|Fly|Ride"] = 1398.87}},
    ["rbxassetid://127697654557674"] = {name = "Candicorn", prices = {["default"] = 511.88, ["Fly"] = 746.18, ["Ride"] = 536.82, ["Fly|Ride"] = 576.19, ["Neon"] = 1469.46, ["Neon|Ride"] = 1375.39, ["Neon|Fly|Ride"] = 1364.88, ["Mega|Ride"] = 5823.26, ["Mega|Fly|Ride"] = 6394.6}},
    ["rbxassetid://4281674580"] = {name = "King Bee", prices = {["default"] = 14.42, ["Fly"] = 23.14, ["Ride"] = 21.04, ["Fly|Ride"] = 39.35, ["Neon|Ride"] = 100.22, ["Neon|Fly|Ride"] = 104.72, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://17822543288"] = {name = "Blue Betta Fish", prices = {["default"] = 10.39, ["Ride"] = 49.04, ["Fly|Ride"] = 49.04, ["Neon"] = 79.96, ["Neon|Ride"] = 111.57, ["Mega|Fly|Ride"] = 840}},
    ["rbxassetid://102300026415493"] = {name = "Moose Calf", prices = {["default"] = 65.55, ["Fly"] = 233.16, ["Ride"] = 124.67, ["Fly|Ride"] = 165.37, ["Neon"] = 652.81, ["Neon|Ride"] = 711, ["Neon|Fly|Ride"] = 577.5, ["Mega|Fly|Ride"] = 2131.9}},
    ["rbxassetid://78419574214060"] = {name = "Christmas Spirit", prices = {["default"] = 17.04, ["Fly"] = 92.92, ["Ride"] = 72.16, ["Fly|Ride"] = 112.22, ["Neon"] = 86.34, ["Neon|Ride"] = 97.71, ["Neon|Fly|Ride"] = 156.22, ["Mega"] = 205.94, ["Mega|Fly"] = 523.69, ["Mega|Ride"] = 208.69, ["Mega|Fly|Ride"] = 346.5}},
    ["rbxassetid://130642623661179"] = {name = "Cryptid", prices = {["default"] = 4053, ["Ride"] = 3806.25, ["Fly|Ride"] = 3543.75, ["Neon"] = 10659.44, ["Neon|Ride"] = 17098.54, ["Neon|Fly|Ride"] = 8203.13, ["Mega"] = 63956.55, ["Mega|Fly|Ride"] = 37306.92}},
    ["rbxassetid://101130894252942"] = {name = "Peach Owl", prices = {["default"] = 31.48, ["Fly"] = 54.38, ["Ride"] = 44.63, ["Fly|Ride"] = 88.6, ["Neon"] = 190.32, ["Neon|Ride"] = 223.13, ["Neon|Fly|Ride"] = 311.85, ["Mega|Fly|Ride"] = 852.77}},
    ["rbxassetid://4440866649"] = {name = "Owl", prices = {["default"] = 6931.53, ["Fly"] = 6562.5, ["Ride"] = 7817.64, ["Fly|Ride"] = 6103.13, ["Neon|Fly|Ride"] = 13909.88, ["Mega|Fly|Ride"] = 61541.12}},
    ["rbxassetid://6836687169"] = {name = "Golden Griffin", prices = {["default"] = 2.1, ["Fly"] = 16.85, ["Ride"] = 15.74, ["Fly|Ride"] = 28.8, ["Neon"] = 20.35, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 28.14, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 142.86, ["Mega|Ride"] = 164.17, ["Mega|Fly|Ride"] = 242.82}},
    ["rbxassetid://76198828333546"] = {name = "Hippogriff", prices = {["default"] = 15.88, ["Fly"] = 19.69, ["Ride"] = 19.69, ["Fly|Ride"] = 50.14, ["Neon"] = 142.86, ["Neon|Fly"] = 421.07, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 177.09, ["Mega|Ride"] = 1296.11, ["Mega|Fly|Ride"] = 911.39}},
    ["rbxassetid://112567270488274"] = {name = "Crystal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://10695038557"] = {name = "Maneki-Neko", prices = {["default"] = 8.22, ["Ride"] = 27.71, ["Fly|Ride"] = 114.07, ["Neon"] = 99.3, ["Neon|Ride"] = 153.57, ["Neon|Fly|Ride"] = 190, ["Mega"] = 683.43, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 748.13}},
    ["rbxassetid://16911441596"] = {name = "Royal Capuchin Monkey", prices = {["default"] = 28.8, ["Fly"] = 112.27, ["Ride"] = 30.19, ["Fly|Ride"] = 78.75, ["Neon"] = 105, ["Neon|Ride"] = 163.22, ["Neon|Fly|Ride"] = 129.94, ["Mega"] = 735, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 564.38}},
    ["rbxassetid://6963387165"] = {name = "Cobra", prices = {["default"] = 10.13, ["Fly"] = 19.11, ["Ride"] = 18.42, ["Fly|Ride"] = 32.82, ["Neon"] = 116.59, ["Neon|Ride"] = 98.09, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 1138.44, ["Mega|Fly|Ride"] = 622.5}},
    ["rbxassetid://3409444171"] = {name = "Safari Egg", prices = {["default"] = 7875}},
    ["rbxassetid://3743740864"] = {name = "Jungle Egg", prices = {["default"] = 2623.69}},
    ["rbxassetid://10321884333"] = {name = "Japan Egg", prices = {["default"] = 26.09}},
    ["rbxassetid://11109117895"] = {name = "Diamond Amazon", prices = {["default"] = 182.24, ["Fly"] = 327.26, ["Ride"] = 199.35, ["Fly|Ride"] = 211.32, ["Neon|Ride"] = 1705.52, ["Neon|Fly|Ride"] = 1555.07}},
    ["rbxassetid://102144672439627"] = {name = "Berry Cool Cube", prices = {["default"] = 13.11, ["Fly"] = 132.2, ["Ride"] = 41.91, ["Fly|Ride"] = 98.44, ["Neon"] = 107.49, ["Neon|Ride"] = 85.3, ["Neon|Fly|Ride"] = 296.65, ["Mega"] = 520.2, ["Mega|Ride"] = 472.5, ["Mega|Fly|Ride"] = 485.63}},
    ["rbxassetid://17183502626"] = {name = "Garden Egg", prices = {["default"] = 10.39}},
    ["rbxassetid://16722909609"] = {name = "Striped Eggy", prices = {["default"] = 4.24, ["Ride"] = 26.25, ["Neon"] = 262.5, ["Neon|Ride"] = 249.38, ["Mega"] = 1050, ["Mega|Fly|Ride"] = 852.77}},
    ["rbxassetid://4440866155"] = {name = "Farm Egg", prices = {["default"] = 2334.82}},
    ["rbxassetid://88361277330582"] = {name = "Naughty Mistletroll", prices = {["default"] = 104.73, ["Ride"] = 142.91, ["Fly|Ride"] = 257.25, ["Neon"] = 706.13, ["Neon|Ride"] = 656.13, ["Neon|Fly|Ride"] = 735.51, ["Mega|Fly|Ride"] = 1393.2}},
    ["rbxassetid://12778919221"] = {name = "Yule Log Dog", prices = {["default"] = 78.75, ["Ride"] = 108.94, ["Fly|Ride"] = 363.72, ["Neon"] = 392.44, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 810.13, ["Mega|Ride"] = 1137.38, ["Mega|Fly|Ride"] = 1108.59}},
    ["rbxassetid://13104112588"] = {name = "Owlbear", prices = {["default"] = 165.47, ["Ride"] = 196.88, ["Fly|Ride"] = 245.18, ["Neon"] = 820.32, ["Neon|Ride"] = 761.25, ["Neon|Fly|Ride"] = 967.32, ["Mega|Fly|Ride"] = 2795.63}},
    ["rbxassetid://11192035130"] = {name = "Undead Jousting Horse", prices = {["default"] = 917.84, ["Fly"] = 2558.28, ["Ride"] = 1036.88, ["Fly|Ride"] = 1088.78, ["Neon"] = 5401.14, ["Neon|Fly|Ride"] = 3412.5, ["Mega|Fly|Ride"] = 21318.86}},
    ["rbxassetid://106575933009346"] = {name = "Fairytale Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://96044273915258"] = {name = "Endangered Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://129993159377616"] = {name = "Peahen", prices = {["default"] = 14.3, ["Fly"] = 45.94, ["Ride"] = 32.82, ["Fly|Ride"] = 86.63, ["Neon"] = 93.82, ["Neon|Ride"] = 156.22, ["Neon|Fly|Ride"] = 156.27, ["Mega"] = 932.57, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 596.95}},
    ["rbxassetid://12732812236"] = {name = "Tio De Nadal", prices = {["default"] = 393.74, ["Fly"] = 2100, ["Ride"] = 341.25, ["Fly|Ride"] = 616.88, ["Neon"] = 2515.65, ["Neon|Ride"] = 1575, ["Neon|Fly|Ride"] = 4041.5, ["Mega|Fly|Ride"] = 9949.52}},
    ["rbxassetid://13936755787"] = {name = "Wrapped Doll", prices = {["default"] = 41.58}},
    ["rbxassetid://136441478335419"] = {name = "Emberlight", prices = {["default"] = 11.81, ["Fly"] = 144.38, ["Ride"] = 36.26, ["Fly|Ride"] = 138.74, ["Neon"] = 49.53, ["Neon|Ride"] = 116.82, ["Neon|Fly|Ride"] = 497.81, ["Mega"] = 340.66, ["Mega|Ride"] = 418.69, ["Mega|Fly|Ride"] = 455.76}},
    ["rbxassetid://17120184484"] = {name = "Rosy Maple Moth", prices = {["default"] = 8.47, ["Fly"] = 349.73, ["Ride"] = 19.69, ["Fly|Ride"] = 71.44, ["Neon"] = 49.05, ["Neon|Ride"] = 45.85, ["Neon|Fly|Ride"] = 200.82, ["Mega"] = 269.07, ["Mega|Ride"] = 373.04, ["Mega|Fly|Ride"] = 425.33}},
    ["rbxassetid://15932251755"] = {name = "Royal Desert Egg", prices = {["default"] = 66.09}},
    ["rbxassetid://8143039289"] = {name = "Golden Walrus", prices = {["default"] = 30.17, ["Ride"] = 27.57, ["Fly|Ride"] = 45.94, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 223.83, ["Mega"] = 826.12, ["Mega|Ride"] = 1208.79, ["Mega|Fly|Ride"] = 1170.42}},
    ["rbxassetid://12187391973"] = {name = "Firefly", prices = {["default"] = 26.17, ["Fly"] = 26.23, ["Ride"] = 35.48, ["Fly|Ride"] = 38.33, ["Neon"] = 142.86, ["Neon|Fly"] = 242.49, ["Neon|Ride"] = 253.71, ["Neon|Fly|Ride"] = 229.69, ["Mega"] = 1393.2, ["Mega|Ride"] = 971.1, ["Mega|Fly|Ride"] = 708.75}},
    ["rbxassetid://3743647944"] = {name = "Parrot", prices = {["default"] = 5196.45, ["Fly"] = 12993.75, ["Ride"] = 5620.13, ["Fly|Ride"] = 4929.75, ["Neon|Fly|Ride"] = 9624.57, ["Mega|Fly|Ride"] = 35437.5}},
    ["rbxassetid://128454622445076"] = {name = "Dimension Drifter", prices = {["default"] = 10.02, ["Fly"] = 42.47, ["Ride"] = 23.16, ["Fly|Ride"] = 73.43, ["Neon"] = 39.38, ["Neon|Fly"] = 137.57, ["Neon|Ride"] = 54.76, ["Neon|Fly|Ride"] = 142.86, ["Mega"] = 281.43, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 382.65}},
    ["rbxassetid://15931761708"] = {name = "Desert Egg", prices = {["default"] = 32}},
    ["rbxassetid://17747001377"] = {name = "Majestic Pony", prices = {["default"] = 94.5, ["Fly"] = 377.35, ["Ride"] = 130.71, ["Fly|Ride"] = 270.77, ["Neon"] = 417.38, ["Neon|Ride"] = 347.61, ["Neon|Fly|Ride"] = 605.01, ["Mega|Fly|Ride"] = 2541.25}},
    ["rbxassetid://94487786469241"] = {name = "Vanilla Penguin", prices = {["default"] = 66.85, ["Fly"] = 183.75, ["Ride"] = 75.15, ["Fly|Ride"] = 131.25, ["Neon"] = 245.18, ["Neon|Fly"] = 270.77, ["Neon|Ride"] = 283.5, ["Neon|Fly|Ride"] = 318.73, ["Mega"] = 1123.52, ["Mega|Ride"] = 1133.11, ["Mega|Fly|Ride"] = 1023.75}},
    ["rbxassetid://6498256211"] = {name = "Octopus", prices = {["default"] = 16.94, ["Fly"] = 63.39, ["Ride"] = 19.69, ["Fly|Ride"] = 71.44, ["Neon"] = 142.86, ["Neon|Ride"] = 84.62, ["Neon|Fly|Ride"] = 162.74, ["Mega|Fly|Ride"] = 484.32}},
    ["rbxassetid://110654583245787"] = {name = "Sea Turtle", prices = {["default"] = 3.94, ["Fly"] = 31.44, ["Ride"] = 18.42, ["Fly|Ride"] = 65.63, ["Neon"] = 18.36, ["Neon|Fly"] = 156.22, ["Neon|Ride"] = 35.49, ["Neon|Fly|Ride"] = 105.51, ["Mega"] = 111.57, ["Mega|Fly"] = 918.75, ["Mega|Ride"] = 176.96, ["Mega|Fly|Ride"] = 229.69}},
    ["rbxassetid://8596147681"] = {name = "Squid", prices = {["default"] = 7.8, ["Fly"] = 127.94, ["Ride"] = 24.2, ["Fly|Ride"] = 57.11, ["Neon"] = 68.25, ["Neon|Ride"] = 63.82, ["Neon|Fly|Ride"] = 129.74, ["Mega"] = 315, ["Mega|Ride"] = 395.79, ["Mega|Fly|Ride"] = 561.75}},
    ["rbxassetid://9226723356"] = {name = "Winged Horse", prices = {["default"] = 15.99, ["Fly"] = 20.98, ["Ride"] = 20.27, ["Fly|Ride"] = 42.56, ["Neon"] = 156.19, ["Neon|Fly"] = 170.57, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 104.99, ["Mega|Fly|Ride"] = 511.66}},
    ["rbxassetid://4733386633"] = {name = "Aussie Egg", prices = {["default"] = 208.57}},
    ["rbxassetid://121951206021245"] = {name = "Kiwi Kiwi", prices = {["default"] = 17.05, ["Ride"] = 129.94, ["Neon"] = 87.75, ["Mega"] = 654.5, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 668.36}},
    ["rbxassetid://9602676771"] = {name = "Diamond Albatross", prices = {["default"] = 115.77, ["Ride"] = 133.33, ["Fly|Ride"] = 366.71}},
    ["rbxassetid://79965389436178"] = {name = "Sushi Penguin", prices = {["default"] = 44.63, ["Ride"] = 62.97, ["Fly|Ride"] = 131.25, ["Neon"] = 242.82, ["Neon|Ride"] = 261.19, ["Neon|Fly|Ride"] = 396.96, ["Mega"] = 918.75, ["Mega|Ride"] = 1134.18, ["Mega|Fly|Ride"] = 850.5}},
    ["rbxassetid://126930507653265"] = {name = "Grim Dragon", prices = {["default"] = 616.88, ["Fly"] = 731.07, ["Ride"] = 651.05, ["Fly|Ride"] = 656.25, ["Neon|Ride"] = 2100, ["Neon|Fly|Ride"] = 1745.63, ["Mega|Fly|Ride"] = 7259.15}},
    ["rbxassetid://87328715505907"] = {name = "Silverback Gorilla", prices = {["default"] = 194.25, ["Ride"] = 196.88, ["Fly|Ride"] = 251.99, ["Neon"] = 994.88, ["Neon|Fly"] = 1383.71, ["Neon|Ride"] = 1023.2, ["Neon|Fly|Ride"] = 1204.52, ["Mega"] = 8385.79, ["Mega|Fly|Ride"] = 4690.16}},
    ["rbxassetid://12733311267"] = {name = "Fool Egg", prices = {["default"] = 92.76}},
    ["rbxassetid://139472202653768"] = {name = "Admin Abuse Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://8938702589"] = {name = "Hawk", prices = {["default"] = 8.91, ["Fly"] = 26.25, ["Ride"] = 18.2, ["Fly|Ride"] = 48.57, ["Neon"] = 71.44, ["Neon|Fly"] = 288.75, ["Neon|Ride"] = 105.54, ["Neon|Fly|Ride"] = 111.57, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 370.13}},
    ["rbxassetid://8938703243"] = {name = "Fallow Deer", prices = {["default"] = 367.49, ["Fly"] = 489.62, ["Ride"] = 378, ["Fly|Ride"] = 441, ["Neon"] = 1176.81, ["Neon|Ride"] = 1048.95, ["Neon|Fly|Ride"] = 1190.06, ["Mega|Fly|Ride"] = 4081.88}},
    ["rbxassetid://4822753124"] = {name = "Diamond Egg", prices = {["default"] = 11.82}},
    ["rbxassetid://114823420678686"] = {name = "Dragonfruit Fox", prices = {["default"] = 61.85, ["Fly"] = 459.38, ["Ride"] = 131.25, ["Fly|Ride"] = 230.11, ["Neon"] = 410.8, ["Neon|Ride"] = 390.74, ["Neon|Fly|Ride"] = 519.65, ["Mega"] = 1575, ["Mega|Fly|Ride"] = 1561.88}},
    ["rbxassetid://102844319137806"] = {name = "Pineapple Owl", prices = {["default"] = 104.7, ["Ride"] = 111.57, ["Fly|Ride"] = 210, ["Neon|Ride"] = 997.5, ["Neon|Fly|Ride"] = 1137.38}},
    ["rbxassetid://82296650763619"] = {name = "Angus Bull", prices = {["default"] = 5.96, ["Ride"] = 28.8, ["Fly|Ride"] = 70.22, ["Neon"] = 33.45, ["Neon|Ride"] = 31.21, ["Neon|Fly|Ride"] = 170.57, ["Mega"] = 240.19, ["Mega|Ride"] = 425.04, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://12917347755"] = {name = "Sunrise Duckling", prices = {["default"] = 11.82, ["Fly"] = 23.63, ["Ride"] = 23.34, ["Fly|Ride"] = 100.22, ["Neon"] = 142.86, ["Neon|Ride"] = 124.74, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 424.27, ["Mega|Ride"] = 569.22, ["Mega|Fly|Ride"] = 619}},
    ["rbxassetid://139217275750567"] = {name = "Winter Buck", prices = {["default"] = 13.13, ["Ride"] = 51.35, ["Fly|Ride"] = 144.38, ["Neon"] = 164.07, ["Neon|Ride"] = 164.07, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 328.13, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 537.25}},
    ["rbxassetid://114331718573822"] = {name = "Mochi Meow", prices = {["default"] = 3.92, ["Fly"] = 71.1, ["Ride"] = 31.5, ["Fly|Ride"] = 140.31, ["Neon"] = 18.38, ["Neon|Fly"] = 52.49, ["Neon|Ride"] = 53.45, ["Neon|Fly|Ride"] = 131.74, ["Mega"] = 110.25, ["Mega|Fly"] = 188.99, ["Mega|Ride"] = 141.09, ["Mega|Fly|Ride"] = 252}},
    ["rbxassetid://112560568221286"] = {name = "Strawberry Penguin", prices = {["default"] = 236.25, ["Fly"] = 426.39, ["Ride"] = 301.88, ["Fly|Ride"] = 357, ["Neon"] = 1718.32, ["Neon|Ride"] = 1705.52, ["Neon|Fly|Ride"] = 1771.88, ["Mega|Fly|Ride"] = 5685.75}},
    ["rbxassetid://116818749091454"] = {name = "Dango Penguins", prices = {["default"] = 53.31, ["Fly"] = 1050, ["Ride"] = 116.7, ["Fly|Ride"] = 183.58, ["Neon"] = 393.75, ["Neon|Ride"] = 393.37, ["Neon|Fly|Ride"] = 616.88, ["Mega"] = 1590.4, ["Mega|Ride"] = 1635.17, ["Mega|Fly|Ride"] = 1400.83}},
    ["rbxassetid://12480100169"] = {name = "Tree Kangaroo", prices = {["default"] = 65.54, ["Ride"] = 72.19, ["Fly|Ride"] = 103.68, ["Neon"] = 540.45, ["Neon|Ride"] = 305.94, ["Neon|Fly|Ride"] = 388.5, ["Mega|Ride"] = 1102.5, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://75106733244906"] = {name = "Golden Hummingbird", prices = {["default"] = 33.06, ["Fly"] = 52.5, ["Ride"] = 45.85, ["Fly|Ride"] = 114.07, ["Neon|Ride"] = 592.19, ["Neon|Fly|Ride"] = 481.83, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://76354526914534"] = {name = "Frostclaw", prices = {["default"] = 20.93, ["Ride"] = 44.31, ["Fly|Ride"] = 84.92, ["Neon"] = 92.06, ["Neon|Ride"] = 87.94, ["Neon|Fly|Ride"] = 221.73, ["Mega"] = 262.5, ["Mega|Fly"] = 525, ["Mega|Ride"] = 381.9, ["Mega|Fly|Ride"] = 465.82}},
    ["rbxassetid://121712578077668"] = {name = "Blue Whale", prices = {["default"] = 2.1, ["Fly"] = 54.38, ["Ride"] = 19.2, ["Fly|Ride"] = 39.38, ["Neon"] = 14.44, ["Neon|Ride"] = 28.76, ["Neon|Fly|Ride"] = 91.86, ["Mega"] = 107.34, ["Mega|Ride"] = 132.04, ["Mega|Fly|Ride"] = 260.86}},
    ["rbxassetid://76035105070441"] = {name = "Fairy Bat Dragon", prices = {["default"] = 708.75, ["Fly"] = 900.78, ["Ride"] = 787.5, ["Fly|Ride"] = 816.38, ["Neon"] = 3554.94, ["Neon|Ride"] = 2274.72, ["Neon|Fly|Ride"] = 2086.88, ["Mega|Fly|Ride"] = 6562.5}},
    ["rbxassetid://105346917979221"] = {name = "Aurora Fox", prices = {["default"] = 190.32, ["Fly"] = 264.36, ["Ride"] = 183.58, ["Fly|Ride"] = 236.25, ["Neon"] = 826.88, ["Neon|Ride"] = 895.4, ["Neon|Fly|Ride"] = 813.75, ["Mega"] = 10659.44, ["Mega|Ride"] = 5906.63, ["Mega|Fly|Ride"] = 2073.75}},
    ["rbxassetid://120475294381736"] = {name = "Glormy Hound", prices = {["default"] = 78.7, ["Fly"] = 127.94, ["Ride"] = 102.6, ["Fly|Ride"] = 85.3, ["Neon"] = 296.35, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 356.04, ["Mega"] = 1640.63, ["Mega|Ride"] = 1550.96, ["Mega|Fly|Ride"] = 1485.93}},
    ["rbxassetid://15570696642"] = {name = "Glacier Kitsune", prices = {["default"] = 179.73, ["Fly"] = 314.47, ["Ride"] = 142.86, ["Fly|Ride"] = 212.63, ["Neon"] = 782.42, ["Neon|Ride"] = 699.44, ["Neon|Fly|Ride"] = 551.25, ["Mega"] = 10659.44, ["Mega|Fly|Ride"] = 2468.74}},
    ["rbxassetid://16548792521"] = {name = "Golden Hamster", prices = {["default"] = 61.69, ["Ride"] = 26.25, ["Fly|Ride"] = 64.05, ["Neon"] = 157.5, ["Neon|Ride"] = 104.99, ["Neon|Fly|Ride"] = 213.21, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 774.38}},
    ["rbxassetid://12935498875"] = {name = "Field Mouse", prices = {["default"] = 196.87, ["Ride"] = 236.25, ["Fly|Ride"] = 426.39, ["Neon"] = 1222.66, ["Neon|Ride"] = 1171.49, ["Neon|Fly|Ride"] = 1050, ["Mega"] = 5244.75, ["Mega|Fly|Ride"] = 3150}},
    ["rbxassetid://16548793509"] = {name = "Diamond Hamster", prices = {["default"] = 70.75, ["Ride"] = 92.3, ["Fly|Ride"] = 157.49, ["Neon|Ride"] = 483.78}},
    ["rbxassetid://78823655016197"] = {name = "Jekyll Hydra", prices = {["default"] = 1260, ["Ride"] = 1258.57, ["Fly|Ride"] = 1023.75, ["Neon"] = 13125, ["Neon|Ride"] = 3837.41, ["Neon|Fly|Ride"] = 4406.62, ["Mega"] = 51165.26, ["Mega|Fly|Ride"] = 19897.97}},
    ["rbxassetid://96735424372947"] = {name = "Glormy Dolphin", prices = {["default"] = 7.85, ["Fly"] = 47.25, ["Ride"] = 27.57, ["Fly|Ride"] = 78.75, ["Neon"] = 33.48, ["Neon|Fly"] = 106.61, ["Neon|Ride"] = 57.58, ["Neon|Fly|Ride"] = 146.89, ["Mega"] = 212.63, ["Mega|Ride"] = 261.19, ["Mega|Fly|Ride"] = 360.94}},
    ["rbxassetid://16898331554"] = {name = "Princess Capuchin Monkey", prices = {["default"] = 39.38, ["Ride"] = 53.64, ["Fly|Ride"] = 284.62, ["Neon"] = 315, ["Neon|Ride"] = 196.75, ["Neon|Fly|Ride"] = 291.38, ["Mega"] = 954.03, ["Mega|Ride"] = 924.18, ["Mega|Fly|Ride"] = 954.03}},
    ["rbxassetid://4315743450"] = {name = "Queen Bee", prices = {["default"] = 48.57, ["Fly"] = 76.13, ["Ride"] = 59.07, ["Fly|Ride"] = 69.21, ["Neon|Ride"] = 383.75, ["Neon|Fly|Ride"] = 328.13, ["Mega|Fly|Ride"] = 1384.69}},
    ["rbxassetid://5067924789"] = {name = "Monkey King", prices = {["default"] = 2706.78, ["Ride"] = 734.99, ["Fly|Ride"] = 735, ["Neon|Fly|Ride"] = 3281.25, ["Mega|Fly|Ride"] = 15750}},
    ["rbxassetid://10284283561"] = {name = "Black-Chested Pheasant", prices = {["default"] = 364.87, ["Fly"] = 426.39, ["Ride"] = 451.98, ["Fly|Ride"] = 284.81, ["Neon|Ride"] = 1705.52, ["Neon|Fly|Ride"] = 1260, ["Mega|Fly|Ride"] = 7771.76}},
    ["rbxassetid://15504845135"] = {name = "Candy Hare", prices = {["default"] = 103.69, ["Fly"] = 212.14, ["Ride"] = 117.17, ["Fly|Ride"] = 191.88, ["Neon"] = 425.38, ["Neon|Ride"] = 421.32, ["Neon|Fly|Ride"] = 425.33, ["Mega"] = 4217.53, ["Mega|Ride"] = 2116.97, ["Mega|Fly|Ride"] = 1998.89}},
    ["rbxassetid://11758575657"] = {name = "Lunar Moon Bear", prices = {["default"] = 6.57, ["Fly"] = 71.44, ["Ride"] = 17.89, ["Fly|Ride"] = 71.44, ["Neon"] = 93.82, ["Neon|Ride"] = 77.74, ["Neon|Fly|Ride"] = 142.86, ["Mega"] = 695.63, ["Mega|Ride"] = 508.59, ["Mega|Fly|Ride"] = 780.28}},
    ["rbxassetid://10318105392"] = {name = "Green Butterfly", prices = {["default"] = 44.78, ["Fly"] = 57.11, ["Ride"] = 41.97, ["Fly|Ride"] = 68.25, ["Neon"] = 210, ["Neon|Fly"] = 284.62, ["Neon|Ride"] = 175.77, ["Neon|Fly|Ride"] = 217.47, ["Mega"] = 763.24, ["Mega|Ride"] = 1215.19, ["Mega|Fly|Ride"] = 892.5}},
    ["rbxassetid://84813815094145"] = {name = "Mermicorn", prices = {["default"] = 771.75, ["Ride"] = 703.5, ["Fly|Ride"] = 853.13, ["Neon|Ride"] = 2939.99, ["Neon|Fly|Ride"] = 3038.44, ["Mega|Fly|Ride"] = 12791.33}},
    ["rbxassetid://4507163112"] = {name = "Christmas Egg", prices = {["default"] = 716.63}},
    ["rbxassetid://14689005829"] = {name = "Blazing Lion", prices = {["default"] = 4593.75, ["Ride"] = 3005.63, ["Fly|Ride"] = 3255, ["Neon|Ride"] = 30550.99, ["Neon|Fly|Ride"] = 22740.83, ["Mega|Fly|Ride"] = 90961.14}},
    ["rbxassetid://123647431892215"] = {name = "Hero Gibbon", prices = {["default"] = 138.73, ["Fly"] = 241.97, ["Ride"] = 426.39, ["Fly|Ride"] = 380.63, ["Neon"] = 851.82, ["Neon|Ride"] = 1137.38, ["Neon|Fly|Ride"] = 851.82, ["Mega"] = 5969.3, ["Mega|Fly|Ride"] = 3340.67}},
    ["rbxassetid://106457467498193"] = {name = "Scorching Kaijunior", prices = {["default"] = 62.98, ["Ride"] = 121.95, ["Fly|Ride"] = 157.5, ["Neon"] = 995.6, ["Neon|Ride"] = 426.39, ["Neon|Fly|Ride"] = 393.75, ["Mega|Ride"] = 2129.77, ["Mega|Fly|Ride"] = 3268.86}},
    ["rbxassetid://10926054030"] = {name = "Chimera", prices = {["default"] = 9.19, ["Fly"] = 46.65, ["Ride"] = 26.24, ["Fly|Ride"] = 45.94, ["Neon"] = 68.23, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 569.22, ["Mega|Ride"] = 596.95, ["Mega|Fly|Ride"] = 622.13}},
    ["rbxassetid://9490242683"] = {name = "Golden King Penguin", prices = {["default"] = 19.38, ["Fly"] = 40.52, ["Ride"] = 23.63, ["Fly|Ride"] = 50.12, ["Neon"] = 426.39, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 284.62, ["Mega"] = 1312.5, ["Mega|Ride"] = 682.22, ["Mega|Fly|Ride"] = 639.59}},
    ["rbxassetid://17119623510"] = {name = "Mushroom Friend", prices = {["default"] = 14.44, ["Fly"] = 142.86, ["Ride"] = 28.86, ["Fly|Ride"] = 104.81, ["Neon"] = 116.59, ["Neon|Ride"] = 108.57, ["Neon|Fly|Ride"] = 137.6, ["Mega|Ride"] = 470.1, ["Mega|Fly|Ride"] = 615.55}},
    ["rbxassetid://17174656536"] = {name = "Golden Tortoise Beetle", prices = {["default"] = 3.94, ["Ride"] = 19.69, ["Fly|Ride"] = 71.44, ["Neon"] = 32.82, ["Neon|Ride"] = 42.42, ["Neon|Fly|Ride"] = 155.97, ["Mega"] = 210, ["Mega|Fly|Ride"] = 330.75}},
    ["rbxassetid://84310117840681"] = {name = "Super Saru", prices = {["default"] = 15.74, ["Ride"] = 24.71, ["Fly|Ride"] = 91.88, ["Neon"] = 95.31, ["Neon|Ride"] = 283.55, ["Neon|Fly|Ride"] = 249.38, ["Mega"] = 656.25, ["Mega|Ride"] = 750.44, ["Mega|Fly|Ride"] = 746.18}},
    ["rbxassetid://77177643028234"] = {name = "Phantom Dragon", prices = {["default"] = 183.75, ["Fly"] = 236.25, ["Ride"] = 210, ["Fly|Ride"] = 280.19, ["Neon|Ride"] = 681.19, ["Neon|Fly|Ride"] = 695.63, ["Mega"] = 5685.75, ["Mega|Ride"] = 4263.79, ["Mega|Fly|Ride"] = 3310.13}},
    ["rbxassetid://6245080265"] = {name = "Metal Ox", prices = {["default"] = 2.37, ["Fly"] = 14.96, ["Ride"] = 11.68, ["Fly|Ride"] = 39.38, ["Neon"] = 21.11, ["Neon|Fly"] = 93.28, ["Neon|Ride"] = 28.77, ["Neon|Fly|Ride"] = 74.8, ["Mega"] = 200.42, ["Mega|Ride"] = 197.03, ["Mega|Fly|Ride"] = 255.3}},
    ["rbxassetid://3181728194"] = {name = "Unicorn", prices = {["default"] = 34.12, ["Fly"] = 107, ["Ride"] = 60.1, ["Fly|Ride"] = 111.57, ["Neon"] = 168.25, ["Neon|Ride"] = 140.44, ["Neon|Fly|Ride"] = 223.13, ["Mega"] = 514.5, ["Mega|Ride"] = 574.33, ["Mega|Fly|Ride"] = 619.18}},
    ["rbxassetid://4708551322"] = {name = "Turtle", prices = {["default"] = 815.07, ["Ride"] = 729.54, ["Fly|Ride"] = 785.93, ["Neon|Ride"] = 1786.32, ["Neon|Fly|Ride"] = 1410.94, ["Mega|Fly|Ride"] = 3543.75}},
    ["rbxassetid://5721844281"] = {name = "T-Rex", prices = {["default"] = 21, ["Fly"] = 74.01, ["Ride"] = 28.88, ["Fly|Ride"] = 76.04, ["Neon"] = 196.88, ["Neon|Fly"] = 466.3, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 164.07, ["Mega"] = 1575, ["Mega|Ride"] = 852.77, ["Mega|Fly|Ride"] = 643}},
    ["rbxassetid://16127039676"] = {name = "Midnight Dragon", prices = {["default"] = 210, ["Fly"] = 302.74, ["Ride"] = 216.56, ["Fly|Ride"] = 254.63, ["Neon"] = 1421.99, ["Neon|Fly|Ride"] = 997.5}},
    ["rbxassetid://7734925172"] = {name = "Halloween White Ghost Dragon", prices = {["default"] = 104.9, ["Fly"] = 116.81, ["Ride"] = 85.32, ["Fly|Ride"] = 149.63, ["Neon"] = 639.59, ["Neon|Fly"] = 648.11, ["Neon|Ride"] = 527.66, ["Neon|Fly|Ride"] = 511.88, ["Mega|Fly|Ride"] = 1995}},
    ["rbxassetid://18508016126"] = {name = "Bush Elephant", prices = {["default"] = 576.94, ["Ride"] = 590.5, ["Fly|Ride"] = 577.5, ["Neon|Fly|Ride"] = 2131.9, ["Mega|Fly|Ride"] = 8527.56}},
    ["rbxassetid://78218981883168"] = {name = "Coconut Friend", prices = {["default"] = 17.07, ["Ride"] = 40.62, ["Neon"] = 84, ["Neon|Fly"] = 185.5, ["Neon|Ride"] = 72.12, ["Neon|Fly|Ride"] = 178.03, ["Mega"] = 332.59, ["Mega|Ride"] = 287.82, ["Mega|Fly|Ride"] = 381.9}},
    ["rbxassetid://4184878050"] = {name = "Evil Unicorn", prices = {["default"] = 2887.5, ["Fly"] = 3939.31, ["Ride"] = 3768.12, ["Fly|Ride"] = 2625, ["Neon"] = 14765.98, ["Neon|Ride"] = 6839.19, ["Neon|Fly|Ride"] = 5248.69, ["Mega|Fly|Ride"] = 25402.13}},
    ["rbxassetid://103896000727935"] = {name = "Aestus", prices = {["default"] = 54.8, ["Fly"] = 102.16, ["Ride"] = 78.75, ["Fly|Ride"] = 122.59, ["Neon"] = 229.51, ["Neon|Fly"] = 419.67, ["Neon|Ride"] = 349.73, ["Neon|Fly|Ride"] = 370.85, ["Mega|Fly|Ride"] = 1351.88}},
    ["rbxassetid://9922229151"] = {name = "Dragonfly", prices = {["default"] = 2.61, ["Fly"] = 21.33, ["Ride"] = 16.79, ["Fly|Ride"] = 59.71, ["Neon"] = 19.66, ["Neon|Fly"] = 36.26, ["Neon|Ride"] = 24.6, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 116.82, ["Mega|Fly"] = 452.82, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 197.03}},
    ["rbxassetid://82820245821381"] = {name = "Temple Friend", prices = {["default"] = 3.63, ["Ride"] = 28.8, ["Fly|Ride"] = 156.22, ["Neon"] = 16.51, ["Neon|Ride"] = 62.97, ["Neon|Fly|Ride"] = 293.77, ["Mega"] = 131.13, ["Mega|Ride"] = 152.73, ["Mega|Fly|Ride"] = 426.39}},
    ["rbxassetid://6404812861"] = {name = "Diamond Ladybug", prices = {["default"] = 28.86, ["Fly"] = 40.31, ["Ride"] = 27.57, ["Fly|Ride"] = 49.04, ["Neon|Fly|Ride"] = 210, ["Mega|Fly|Ride"] = 1260}},
    ["rbxassetid://107535752953647"] = {name = "Strawberry Tortle", prices = {["default"] = 478.8, ["Ride"] = 564.38, ["Fly|Ride"] = 838.91, ["Neon|Ride"] = 4548.39, ["Neon|Fly|Ride"] = 4157.19, ["Mega"] = 15775.96, ["Mega|Fly|Ride"] = 14175}},
    ["rbxassetid://95844539868957"] = {name = "Amethyst Penguin", prices = {["default"] = 3937.5, ["Ride"] = 4662.82, ["Fly|Ride"] = 4200}},
    ["rbxassetid://6240249282"] = {name = "Guardian Lion", prices = {["default"] = 14.78, ["Fly"] = 26.66, ["Ride"] = 21, ["Fly|Ride"] = 41.3, ["Neon"] = 452.12, ["Neon|Ride"] = 78.12, ["Neon|Fly|Ride"] = 99.75, ["Mega"] = 2558.28, ["Mega|Ride"] = 2042.33, ["Mega|Fly|Ride"] = 619}},
    ["rbxassetid://11496077150"] = {name = "Ice Moth Dragon", prices = {["default"] = 14.39, ["Fly"] = 31.55, ["Ride"] = 26.18, ["Fly|Ride"] = 85.78, ["Neon"] = 52.49, ["Neon|Fly"] = 213.21, ["Neon|Ride"] = 99.75, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 420.76, ["Mega|Ride"] = 422.13, ["Mega|Fly|Ride"] = 424.66}},
    ["rbxassetid://5862774166"] = {name = "Skele-Rex", prices = {["default"] = 42, ["Fly"] = 65.62, ["Ride"] = 37.97, ["Fly|Ride"] = 65.54, ["Neon"] = 294.02, ["Neon|Ride"] = 213.21, ["Neon|Fly|Ride"] = 206.8, ["Mega|Fly|Ride"] = 839.16}},
    ["rbxassetid://11773429123"] = {name = "Nessie", prices = {["default"] = 191.63, ["Ride"] = 210, ["Fly|Ride"] = 282.19, ["Neon"] = 825.06, ["Neon|Ride"] = 1048.69, ["Neon|Fly|Ride"] = 807.19, ["Mega"] = 10659.44, ["Mega|Fly|Ride"] = 3148.69}},
    ["rbxassetid://121782270350526"] = {name = "Dark Choccybunny", prices = {["default"] = 3.89, ["Ride"] = 32.82, ["Fly|Ride"] = 105, ["Neon"] = 21.3, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 52.49, ["Neon|Fly|Ride"] = 156.22, ["Mega"] = 111.92, ["Mega|Ride"] = 132.45, ["Mega|Fly|Ride"] = 523.04}},
    ["rbxassetid://129591977577854"] = {name = "Ballet Swan", prices = {["default"] = 140.44, ["Fly"] = 212.15, ["Ride"] = 150.94, ["Fly|Ride"] = 180.27, ["Neon|Fly"] = 767.49, ["Neon|Ride"] = 711.38, ["Neon|Fly|Ride"] = 745.11, ["Mega"] = 3509.1, ["Mega|Ride"] = 3269.25, ["Mega|Fly|Ride"] = 2611.88}},
    ["rbxassetid://9669227320"] = {name = "Zodiac Minion Chick", prices = {["default"] = 2.63, ["Fly"] = 20.26, ["Ride"] = 14.7, ["Fly|Ride"] = 31.49, ["Neon"] = 18.15, ["Neon|Ride"] = 34.12, ["Neon|Fly|Ride"] = 82.19, ["Mega"] = 213.21, ["Mega|Ride"] = 298.48, ["Mega|Fly|Ride"] = 314.99}},
    ["rbxassetid://13462536955"] = {name = "Caelum Cervi", prices = {["default"] = 199.32, ["Fly"] = 322.22, ["Ride"] = 203.44, ["Fly|Ride"] = 220.5, ["Neon"] = 1555.07, ["Neon|Fly|Ride"] = 1302, ["Mega"] = 10659.44, ["Mega|Fly|Ride"] = 3604.44}},
    ["rbxassetid://10137833794"] = {name = "Green-Chested Pheasant", prices = {["default"] = 10.5, ["Fly"] = 28.8, ["Ride"] = 24.05, ["Fly|Ride"] = 83.15, ["Neon"] = 92.76, ["Neon|Fly"] = 296.1, ["Neon|Ride"] = 140.72, ["Neon|Fly|Ride"] = 157.77, ["Mega|Ride"] = 596.95, ["Mega|Fly|Ride"] = 510.6}},
    ["rbxassetid://16994954002"] = {name = "Brachiosaurus", prices = {["default"] = 2.1, ["Ride"] = 18.36, ["Fly|Ride"] = 71.44, ["Neon"] = 8.77, ["Neon|Fly"] = 170.63, ["Neon|Ride"] = 30.33, ["Neon|Fly|Ride"] = 65.5, ["Mega"] = 66.21, ["Mega|Fly"] = 426.39, ["Mega|Ride"] = 101.07, ["Mega|Fly|Ride"] = 221.64}},
    ["rbxassetid://121938982134212"] = {name = "Gecko Ducky", prices = {["default"] = 2.1, ["Ride"] = 42.66, ["Neon"] = 2.63, ["Mega"] = 17.07, ["Mega|Fly|Ride"] = 136.45}},
    ["rbxassetid://17649624018"] = {name = "Kid Goat", prices = {["default"] = 2.1, ["Ride"] = 23.33, ["Fly|Ride"] = 141.12, ["Neon"] = 6.96, ["Neon|Ride"] = 44.54, ["Neon|Fly|Ride"] = 70.88, ["Mega"] = 54.48, ["Mega|Fly"] = 155427.78, ["Mega|Ride"] = 89.25, ["Mega|Fly|Ride"] = 177.09}},
    ["rbxassetid://4440867127"] = {name = "Chicken", prices = {["default"] = 62.83, ["Fly"] = 525, ["Ride"] = 94.5, ["Fly|Ride"] = 156.18, ["Neon"] = 249.38, ["Neon|Ride"] = 275.46, ["Neon|Fly|Ride"] = 275.63, ["Mega|Ride"] = 1246.88, ["Mega|Fly|Ride"] = 997.5}},
    ["rbxassetid://5721844165"] = {name = "Tasmanian Tiger", prices = {["default"] = 2.1, ["Fly"] = 45.82, ["Ride"] = 18.38, ["Fly|Ride"] = 40.52, ["Neon"] = 4.25, ["Neon|Ride"] = 27.85, ["Neon|Fly|Ride"] = 127.16, ["Mega"] = 129.94, ["Mega|Ride"] = 85.22, ["Mega|Fly|Ride"] = 257.25}},
    ["rbxassetid://14146063876"] = {name = "Cockroach", prices = {["default"] = 7.86, ["Ride"] = 49.85, ["Neon"] = 57.52, ["Neon|Ride"] = 122.07, ["Mega"] = 383.75, ["Mega|Ride"] = 170.63, ["Mega|Fly|Ride"] = 637.45}},
    ["rbxassetid://135555287601448"] = {name = "Rubber Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 30.94, ["Neon|Fly|Ride"] = 241.98, ["Mega"] = 13.13, ["Mega|Ride"] = 67.17, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://9664487060"] = {name = "Ant", prices = {["default"] = 2.1, ["Fly"] = 15.63, ["Ride"] = 15.85, ["Fly|Ride"] = 36.26, ["Neon"] = 2.1, ["Neon|Fly"] = 15.75, ["Neon|Ride"] = 11.47, ["Neon|Fly|Ride"] = 65.61, ["Mega"] = 14.42, ["Mega|Fly"] = 41.58, ["Mega|Ride"] = 23.46, ["Mega|Fly|Ride"] = 52.5}},
    ["rbxassetid://3293758505"] = {name = "Otter", prices = {["default"] = 2.1, ["Fly"] = 21.33, ["Ride"] = 9.19, ["Fly|Ride"] = 32.82, ["Neon"] = 2.1, ["Neon|Fly"] = 39.35, ["Neon|Ride"] = 14.95, ["Neon|Fly|Ride"] = 40.69, ["Mega"] = 19.69, ["Mega|Fly"] = 70.38, ["Mega|Ride"] = 34.44, ["Mega|Fly|Ride"] = 70.55}},
    ["rbxassetid://79698905581979"] = {name = "Ms. Muffet", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 14.44, ["Mega|Fly"] = 91.68, ["Mega|Ride"] = 55.13, ["Mega|Fly|Ride"] = 213.21}},
    ["rbxassetid://13620861015"] = {name = "Flying Fish", prices = {["default"] = 2.1, ["Fly"] = 32, ["Ride"] = 14, ["Fly|Ride"] = 107.63, ["Neon"] = 2.63, ["Neon|Ride"] = 48.57, ["Neon|Fly|Ride"] = 73.43, ["Mega"] = 24.92, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 26.84, ["Mega|Fly|Ride"] = 74.82}},
    ["rbxassetid://100439668574210"] = {name = "Jiggly Jerboa", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Neon|Fly|Ride"] = 140.63, ["Mega"] = 13.13, ["Mega|Ride"] = 86.61}},
    ["rbxassetid://14815828879"] = {name = "Ghost", prices = {["default"] = 2.1, ["Fly"] = 23.63, ["Ride"] = 14.6, ["Fly|Ride"] = 45.09, ["Neon"] = 3.94, ["Neon|Fly"] = 37.96, ["Neon|Ride"] = 20.87, ["Neon|Fly|Ride"] = 66.94, ["Mega"] = 36.75, ["Mega|Fly"] = 84.83, ["Mega|Ride"] = 58.84, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://140565380261180"] = {name = "Galapagos Sea Lion", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Fly"] = 19.69, ["Neon|Ride"] = 16.25, ["Mega"] = 11.69, ["Mega|Ride"] = 41.58, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://14146188240"] = {name = "Bluebottle Fly", prices = {["default"] = 2.1, ["Fly|Ride"] = 283.56, ["Neon"] = 33.06, ["Mega"] = 85.3, ["Mega|Fly|Ride"] = 199.35}},
    ["rbxassetid://15930540035"] = {name = "Sandfish", prices = {["default"] = 2.1, ["Ride"] = 56.43, ["Neon"] = 15.44, ["Mega"] = 71.44}},
    ["rbxassetid://74774507671765"] = {name = "Island Tarsier", prices = {["default"] = 2.1, ["Ride"] = 28.8, ["Neon"] = 2.1, ["Neon|Ride"] = 34.13, ["Mega"] = 22.05, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 280.35}},
    ["rbxassetid://9678196095"] = {name = "Mouse", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 13.02, ["Neon"] = 2.1, ["Neon|Fly"] = 32.75, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 36.26, ["Mega"] = 14.65, ["Mega|Ride"] = 21, ["Mega|Fly|Ride"] = 63}},
    ["rbxassetid://100695038890951"] = {name = "Basic Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13104111122"] = {name = "Piranha", prices = {["default"] = 2.1, ["Fly"] = 72.19, ["Ride"] = 218.19, ["Fly|Ride"] = 98.44, ["Neon"] = 77.46, ["Mega"] = 142.86, ["Mega|Fly"] = 284.62, ["Mega|Ride"] = 489.62}},
    ["rbxassetid://110856597065248"] = {name = "Bakeneko", prices = {["default"] = 2.1, ["Ride"] = 21.33, ["Fly|Ride"] = 78.73, ["Neon"] = 3.94, ["Neon|Ride"] = 30.93, ["Mega"] = 21, ["Mega|Ride"] = 45.85, ["Mega|Fly|Ride"] = 84}},
    ["rbxassetid://128979941112615"] = {name = "Dirty Ducky", prices = {["default"] = 2.1, ["Ride"] = 59.07, ["Neon"] = 14.44, ["Neon|Fly|Ride"] = 142.86, ["Mega"] = 68.25, ["Mega|Ride"] = 87.94, ["Mega|Fly|Ride"] = 335.74}},
    ["rbxassetid://12479656052"] = {name = "Maleo Bird", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 22.16, ["Fly|Ride"] = 194.02, ["Neon"] = 18.38, ["Neon|Fly"] = 92.11, ["Neon|Ride"] = 42.66, ["Neon|Fly|Ride"] = 275.03, ["Mega"] = 42.66, ["Mega|Fly|Ride"] = 426.39}},
    ["rbxassetid://3200646599"] = {name = "Cat", prices = {["default"] = 2.1, ["Fly"] = 12.38, ["Ride"] = 12.75, ["Neon"] = 2.1, ["Neon|Fly"] = 13.02, ["Neon|Ride"] = 11.81, ["Neon|Fly|Ride"] = 23.33, ["Mega"] = 10.5, ["Mega|Fly"] = 21, ["Mega|Ride"] = 17.07, ["Mega|Fly|Ride"] = 53.31}},
    ["rbxassetid://12479810452"] = {name = "Bali Starling", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 27.57, ["Fly|Ride"] = 40.69, ["Neon"] = 13.92, ["Neon|Ride"] = 106.61, ["Neon|Fly|Ride"] = 63.97, ["Mega"] = 154.88, ["Mega|Ride"] = 70.93, ["Mega|Fly|Ride"] = 142.86}},
    ["rbxassetid://9982819219"] = {name = "Dugong", prices = {["default"] = 2.1, ["Fly"] = 48.76, ["Neon"] = 77.33, ["Neon|Ride"] = 91.72, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 281.27, ["Mega|Ride"] = 298.73, ["Mega|Fly|Ride"] = 521.73}},
    ["rbxassetid://3181727229"] = {name = "Buffalo", prices = {["default"] = 2.1, ["Fly"] = 9.98, ["Ride"] = 9.19, ["Fly|Ride"] = 26.25, ["Neon"] = 2.1, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 11.42, ["Neon|Fly|Ride"] = 47.75, ["Mega"] = 17.07, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 28.48, ["Mega|Fly|Ride"] = 72.92}},
    ["rbxassetid://99694153348188"] = {name = "Urchin", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Neon"] = 7.85, ["Neon|Fly"] = 78.89, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 105, ["Mega"] = 34.65, ["Mega|Ride"] = 52.48, ["Mega|Fly|Ride"] = 311.26}},
    ["rbxassetid://84089584046947"] = {name = "Blue Butterfly", prices = {["default"] = 2.1, ["Ride"] = 28.88, ["Fly|Ride"] = 131.25, ["Neon"] = 3.94, ["Neon|Fly"] = 157.77, ["Neon|Ride"] = 81.31, ["Neon|Fly|Ride"] = 311.26, ["Mega"] = 25.59, ["Mega|Ride"] = 73.5, ["Mega|Fly|Ride"] = 162.75}},
    ["rbxassetid://124485808787576"] = {name = "Tegu", prices = {["default"] = 2.1, ["Fly"] = 121.53, ["Ride"] = 16, ["Fly|Ride"] = 34.12, ["Neon"] = 2.1, ["Neon|Fly"] = 40.69, ["Neon|Ride"] = 21.72, ["Neon|Fly|Ride"] = 45.48, ["Mega"] = 12.48, ["Mega|Ride"] = 36.58, ["Mega|Fly|Ride"] = 98.44}},
    ["rbxassetid://8938703774"] = {name = "Bullfrog", prices = {["default"] = 2.1, ["Fly"] = 16.01, ["Ride"] = 14.99, ["Fly|Ride"] = 77.44, ["Neon"] = 5.1, ["Neon|Fly"] = 42.66, ["Neon|Ride"] = 28.8, ["Neon|Fly|Ride"] = 113.01, ["Mega"] = 127.94, ["Mega|Ride"] = 57.58, ["Mega|Fly|Ride"] = 498.93}},
    ["rbxassetid://102746202827395"] = {name = "Hopbop", prices = {["default"] = 2.1, ["Ride"] = 19.65, ["Neon"] = 5.24, ["Neon|Ride"] = 36.26, ["Mega"] = 49.79, ["Mega|Ride"] = 78.1, ["Mega|Fly|Ride"] = 186.54}},
    ["rbxassetid://6498255997"] = {name = "Stingray", prices = {["default"] = 2.1, ["Fly"] = 16, ["Ride"] = 12.47, ["Fly|Ride"] = 31.49, ["Neon"] = 5.66, ["Neon|Fly"] = 71.43, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 63.97, ["Mega"] = 185.5, ["Mega|Fly"] = 114.07, ["Mega|Ride"] = 85.3, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://13104106555"] = {name = "Mosquito", prices = {["default"] = 2.63, ["Ride"] = 111.43, ["Neon"] = 59.07, ["Mega"] = 296.63, ["Mega|Ride"] = 639.59, ["Mega|Fly|Ride"] = 1172.55}},
    ["rbxassetid://5721843483"] = {name = "Ground Sloth", prices = {["default"] = 2.1, ["Fly"] = 16.01, ["Ride"] = 13.12, ["Fly|Ride"] = 56.44, ["Neon"] = 4.87, ["Neon|Fly"] = 81.52, ["Neon|Ride"] = 19.09, ["Neon|Fly|Ride"] = 139.72, ["Mega"] = 141.75, ["Mega|Ride"] = 118.31, ["Mega|Fly|Ride"] = 313.59}},
    ["rbxassetid://4506925908"] = {name = "Robin", prices = {["default"] = 2.1, ["Fly"] = 21.33, ["Ride"] = 10.5, ["Fly|Ride"] = 42.66, ["Neon"] = 9.19, ["Neon|Fly"] = 19.69, ["Neon|Ride"] = 42.66, ["Neon|Fly|Ride"] = 108.21, ["Mega"] = 157.38, ["Mega|Fly|Ride"] = 194.24}},
    ["rbxassetid://10382786163"] = {name = "Sado Mole", prices = {["default"] = 2.1, ["Fly"] = 79.47, ["Neon"] = 39.63, ["Neon|Fly"] = 185.5, ["Mega"] = 284.62}},
    ["rbxassetid://14471275373"] = {name = "Ash Zebra", prices = {["default"] = 16.01, ["Neon"] = 156.22, ["Mega"] = 643.84, ["Mega|Ride"] = 347.51, ["Mega|Fly|Ride"] = 532.98}},
    ["rbxassetid://15923574361"] = {name = "Armadillo", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 17.07, ["Neon"] = 19.67, ["Neon|Ride"] = 105, ["Mega"] = 193.26, ["Mega|Ride"] = 369.9, ["Mega|Fly|Ride"] = 569.22}},
    ["rbxassetid://15921927876"] = {name = "Coyote", prices = {["default"] = 7.87, ["Ride"] = 43.32, ["Fly|Ride"] = 118.13, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 142.86, ["Mega"] = 311.26, ["Mega|Ride"] = 201.53, ["Mega|Fly|Ride"] = 383.75}},
    ["rbxassetid://74353184935672"] = {name = "Sheepdog Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Neon|Ride"] = 34.38, ["Mega"] = 14.44, ["Mega|Fly"] = 142.86, ["Mega|Ride"] = 85.3, ["Mega|Fly|Ride"] = 728.44}},
    ["rbxassetid://4748889845"] = {name = "Easter 2020 Egg", prices = {["default"] = 54.51}},
    ["rbxassetid://4752655872"] = {name = "Chick", prices = {["default"] = 5.96, ["Fly"] = 18.52, ["Ride"] = 21.33, ["Fly|Ride"] = 48.57, ["Neon"] = 35.59, ["Neon|Fly"] = 223.13, ["Neon|Ride"] = 32.44, ["Neon|Fly|Ride"] = 82.67, ["Mega|Ride"] = 240.92, ["Mega|Fly|Ride"] = 282.95}},
    ["rbxassetid://17174085645"] = {name = "Garden Snake", prices = {["default"] = 2.1, ["Fly"] = 16.01, ["Ride"] = 16.01, ["Fly|Ride"] = 39.38, ["Neon"] = 2.63, ["Neon|Ride"] = 39.25, ["Neon|Fly|Ride"] = 109.59, ["Mega"] = 23.33, ["Mega|Ride"] = 68.25, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://17661844380"] = {name = "Show Pony", prices = {["default"] = 2.1, ["Ride"] = 157.5, ["Fly|Ride"] = 389.36, ["Neon"] = 2.63, ["Neon|Ride"] = 26.22, ["Mega"] = 40.51, ["Mega|Ride"] = 58.06, ["Mega|Fly|Ride"] = 112.88}},
    ["rbxassetid://8077196440"] = {name = "Walrus", prices = {["default"] = 2.1, ["Fly"] = 45.94, ["Ride"] = 14.43, ["Neon"] = 8.55, ["Neon|Ride"] = 21.32, ["Neon|Fly|Ride"] = 86.63, ["Mega"] = 85.26, ["Mega|Ride"] = 127.94, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://13104118499"] = {name = "Liger", prices = {["default"] = 13.13, ["Neon"] = 22.5, ["Neon|Fly|Ride"] = 172.6, ["Mega"] = 261.85}},
    ["rbxassetid://120937667166493"] = {name = "Aye Aye", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 35.44, ["Mega"] = 10.5, ["Mega|Fly"] = 118.13, ["Mega|Ride"] = 43.08, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://3199974297"] = {name = "Cracked Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15348350458"] = {name = "Beluga Whale", prices = {["default"] = 2.1, ["Ride"] = 18.38, ["Fly|Ride"] = 57.58, ["Neon"] = 2.1, ["Neon|Fly"] = 29.27, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 66.94, ["Mega"] = 31.49, ["Mega|Fly"] = 156.22, ["Mega|Ride"] = 40.69, ["Mega|Fly|Ride"] = 110.25}},
    ["rbxassetid://7126719464"] = {name = "Wolpertinger", prices = {["default"] = 2.1, ["Ride"] = 15.86, ["Fly|Ride"] = 44.63, ["Neon"] = 3.86, ["Neon|Fly"] = 71.44, ["Neon|Ride"] = 23.45, ["Neon|Fly|Ride"] = 44.3, ["Mega"] = 52.5, ["Mega|Ride"] = 62.97, ["Mega|Fly|Ride"] = 133.44}},
    ["rbxassetid://125112456358906"] = {name = "Frankenfeline", prices = {["default"] = 2.1, ["Fly"] = 95.82, ["Ride"] = 105.83, ["Neon"] = 2.1, ["Neon|Ride"] = 19.67, ["Neon|Fly|Ride"] = 71.44, ["Mega"] = 14.44, ["Mega|Fly"] = 53.31, ["Mega|Ride"] = 33.86, ["Mega|Fly|Ride"] = 111.57}},
    ["rbxassetid://80556114592490"] = {name = "Japanese Snow Fairy", prices = {["default"] = 2.1, ["Neon"] = 3.68, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 127.94, ["Mega"] = 18.38, ["Mega|Fly"] = 52.5, ["Mega|Ride"] = 62.99, ["Mega|Fly|Ride"] = 78.75}},
    ["rbxassetid://124671555129102"] = {name = "Ratatoskr", prices = {["default"] = 2.1, ["Fly"] = 60.33, ["Ride"] = 18.66, ["Fly|Ride"] = 52.41, ["Neon"] = 5.25, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 51.1, ["Mega"] = 21, ["Mega|Ride"] = 39.51, ["Mega|Fly|Ride"] = 65.63}},
    ["rbxassetid://116184296449988"] = {name = "Pinkypillar", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Neon"] = 2.1, ["Mega"] = 18.38, ["Mega|Ride"] = 255.85, ["Mega|Fly|Ride"] = 86.27}},
    ["rbxassetid://74353532164157"] = {name = "Red Panda Ducky", prices = {["default"] = 2.1, ["Neon"] = 3.29, ["Neon|Fly"] = 63.97, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 420, ["Mega"] = 19.66, ["Mega|Ride"] = 262.5}},
    ["rbxassetid://4708551264"] = {name = "Bandicoot", prices = {["default"] = 2.1, ["Fly"] = 24.02, ["Ride"] = 13.75, ["Fly|Ride"] = 106.61, ["Neon"] = 2.1, ["Neon|Ride"] = 16.14, ["Neon|Fly|Ride"] = 74.67, ["Mega"] = 36.21, ["Mega|Ride"] = 39.48, ["Mega|Fly|Ride"] = 93.51}},
    ["rbxassetid://12480314681"] = {name = "Malaysian Tapir", prices = {["default"] = 6.55, ["Ride"] = 59.07, ["Neon"] = 78.11, ["Mega"] = 395.73, ["Mega|Ride"] = 460.04, ["Mega|Fly|Ride"] = 604.4}},
    ["rbxassetid://17482380743"] = {name = "Classic Teapot", prices = {["default"] = 2.1, ["Fly"] = 42.66, ["Ride"] = 54.38, ["Fly|Ride"] = 157.5, ["Neon"] = 94.49, ["Mega"] = 426.39, ["Mega|Ride"] = 343.23, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://14146142724"] = {name = "Mongoose", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Fly|Ride"] = 275.03, ["Neon"] = 28.8, ["Neon|Ride"] = 65.63, ["Mega"] = 284.29, ["Mega|Ride"] = 156.19, ["Mega|Fly|Ride"] = 472.4}},
    ["rbxassetid://3181727351"] = {name = "Dog", prices = {["default"] = 2.1, ["Fly"] = 11.82, ["Ride"] = 12.8, ["Fly|Ride"] = 23.63, ["Neon"] = 2.1, ["Neon|Fly"] = 11.71, ["Neon|Ride"] = 9.19, ["Neon|Fly|Ride"] = 22.32, ["Mega"] = 13.13, ["Mega|Fly"] = 24.65, ["Mega|Ride"] = 20.98, ["Mega|Fly|Ride"] = 53.55}},
    ["rbxassetid://14267322852"] = {name = "Angelfish", prices = {["default"] = 2.1, ["Ride"] = 55.13, ["Neon"] = 28.8, ["Neon|Fly"] = 142.86, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 68.2, ["Mega|Ride"] = 85.3}},
    ["rbxassetid://110130591707207"] = {name = "California Condor", prices = {["default"] = 2.1, ["Fly"] = 16.01, ["Ride"] = 31.5, ["Neon"] = 2.1, ["Neon|Fly"] = 22.17, ["Neon|Ride"] = 32, ["Neon|Fly|Ride"] = 78.95, ["Mega"] = 12.89, ["Mega|Ride"] = 45.82, ["Mega|Fly|Ride"] = 205.21}},
    ["rbxassetid://123567499475377"] = {name = "Forest Sprite", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Fly"] = 60.9, ["Mega"] = 11.8, ["Mega|Fly"] = 49.05, ["Mega|Ride"] = 74.62, ["Mega|Fly|Ride"] = 212.15}},
    ["rbxassetid://8663441035"] = {name = "Lunar White Tiger", prices = {["default"] = 2.1, ["Ride"] = 17.51, ["Fly|Ride"] = 40.81, ["Neon"] = 9.11, ["Neon|Fly"] = 42.66, ["Neon|Ride"] = 29.89, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 111.45, ["Mega|Ride"] = 170.57, ["Mega|Fly|Ride"] = 191.45}},
    ["rbxassetid://16000498338"] = {name = "Groundhog", prices = {["default"] = 149.58, ["Ride"] = 221.82, ["Fly|Ride"] = 262.5, ["Neon"] = 1421.99, ["Neon|Ride"] = 1050, ["Neon|Fly|Ride"] = 1279.15, ["Mega"] = 8527.56, ["Mega|Fly|Ride"] = 3244.5}},
    ["rbxassetid://73268582142443"] = {name = "Kelp Raider", prices = {["default"] = 2.1, ["Neon"] = 11.7, ["Neon|Ride"] = 49.05, ["Mega"] = 55.97, ["Mega|Ride"] = 93.82, ["Mega|Fly|Ride"] = 393.65}},
    ["rbxassetid://16369178617"] = {name = "Ornate Horned Frog", prices = {["default"] = 3.94, ["Fly"] = 103.68, ["Ride"] = 24.07, ["Fly|Ride"] = 28.88, ["Neon"] = 55.23, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 522.38, ["Mega|Ride"] = 699.57, ["Mega|Fly|Ride"] = 1065.95}},
    ["rbxassetid://6245080170"] = {name = "Lunar Ox", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 11.82, ["Fly|Ride"] = 46.91, ["Neon"] = 3.93, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 23.28, ["Neon|Fly|Ride"] = 43.22, ["Mega"] = 33.78, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 135.19}},
    ["rbxassetid://92652981666929"] = {name = "Starmite", prices = {["default"] = 2.1, ["Ride"] = 23.42, ["Fly|Ride"] = 123.67, ["Neon"] = 8.6, ["Neon|Fly"] = 42.66, ["Neon|Ride"] = 103.52, ["Neon|Fly|Ride"] = 63.97, ["Mega"] = 90.57, ["Mega|Ride"] = 138.58}},
    ["rbxassetid://9482496753"] = {name = "King Penguin", prices = {["default"] = 3.41, ["Fly"] = 22.89, ["Ride"] = 11.82, ["Fly|Ride"] = 38.38, ["Neon"] = 13.13, ["Neon|Ride"] = 34.99, ["Neon|Fly|Ride"] = 85.3, ["Mega"] = 160.13, ["Mega|Ride"] = 218.16, ["Mega|Fly|Ride"] = 219.19}},
    ["rbxassetid://10489161125"] = {name = "Tanuki", prices = {["default"] = 3.52, ["Ride"] = 26.25, ["Fly|Ride"] = 45.85, ["Neon"] = 51.22, ["Neon|Ride"] = 137.45, ["Neon|Fly|Ride"] = 633.19, ["Mega"] = 273.67, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://7126720060"] = {name = "Wyvern", prices = {["default"] = 2.63, ["Fly"] = 17.07, ["Ride"] = 13, ["Fly|Ride"] = 22.32, ["Neon"] = 25.18, ["Neon|Fly"] = 22.98, ["Neon|Ride"] = 28.77, ["Neon|Fly|Ride"] = 64.32, ["Mega"] = 196.88, ["Mega|Fly"] = 384.57, ["Mega|Ride"] = 398.66, ["Mega|Fly|Ride"] = 177.85}},
    ["rbxassetid://4506925800"] = {name = "Swan", prices = {["default"] = 57.84, ["Fly"] = 115.5, ["Ride"] = 83.92, ["Fly|Ride"] = 157.5, ["Neon"] = 271.9, ["Neon|Fly"] = 358.18, ["Neon|Ride"] = 275.63, ["Neon|Fly|Ride"] = 356.04, ["Mega|Ride"] = 1563.76, ["Mega|Fly|Ride"] = 1354.5}},
    ["rbxassetid://13621428133"] = {name = "Tortuga de la Isla", prices = {["default"] = 187.69, ["Fly"] = 261.19, ["Ride"] = 220.5, ["Fly|Ride"] = 248.57, ["Neon|Ride"] = 1181.25, ["Neon|Fly|Ride"] = 801.94, ["Mega"] = 10659.44, ["Mega|Fly|Ride"] = 3150}},
    ["rbxassetid://6684832189"] = {name = "Lamb", prices = {["default"] = 51.38, ["Fly"] = 91.76, ["Ride"] = 68.23, ["Fly|Ride"] = 118.13, ["Neon"] = 288.75, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 306.85, ["Mega|Ride"] = 1136.31, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://122365328950491"] = {name = "Blossom Snake", prices = {["default"] = 5.25, ["Fly"] = 28.8, ["Ride"] = 65.63, ["Neon"] = 16.9, ["Neon|Ride"] = 38.07, ["Neon|Fly|Ride"] = 108.94, ["Mega"] = 142.86, ["Mega|Ride"] = 111.57, ["Mega|Fly|Ride"] = 295.32}},
    ["rbxassetid://14360919997"] = {name = "Toasty Red Panda", prices = {["default"] = 7.88, ["Ride"] = 23.26, ["Fly|Ride"] = 81.38, ["Neon"] = 64.98, ["Neon|Ride"] = 81.35, ["Neon|Fly|Ride"] = 199.35, ["Mega"] = 275.63, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://3181727278"] = {name = "Rabbit", prices = {["default"] = 2.1, ["Fly"] = 31.5, ["Ride"] = 10.5, ["Fly|Ride"] = 43.72, ["Neon"] = 3.93, ["Neon|Fly"] = 31.5, ["Neon|Ride"] = 15.99, ["Neon|Fly|Ride"] = 95.94, ["Mega"] = 27.74, ["Mega|Fly"] = 93.28, ["Mega|Ride"] = 45.85, ["Mega|Fly|Ride"] = 153.02}},
    ["rbxassetid://14782579567"] = {name = "Nightmare Owl", prices = {["default"] = 4.87, ["Fly"] = 19.3, ["Ride"] = 22.92, ["Fly|Ride"] = 106.61, ["Neon"] = 49.05, ["Neon|Ride"] = 147.12, ["Neon|Fly|Ride"] = 113.01, ["Mega"] = 357.89, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 864.94}},
    ["rbxassetid://6498256342"] = {name = "Narwhal", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 14, ["Fly|Ride"] = 39.38, ["Neon"] = 15.88, ["Neon|Fly"] = 145.69, ["Neon|Ride"] = 22.28, ["Neon|Fly|Ride"] = 59.07, ["Mega"] = 124.69, ["Mega|Ride"] = 139.65, ["Mega|Fly|Ride"] = 195.34}},
    ["rbxassetid://9227407648"] = {name = "Ibex", prices = {["default"] = 5.25, ["Ride"] = 16.25, ["Fly|Ride"] = 328.13, ["Neon"] = 13.1, ["Neon|Ride"] = 57.58, ["Neon|Fly|Ride"] = 426.39, ["Mega"] = 179.81, ["Mega|Ride"] = 197.88, ["Mega|Fly|Ride"] = 154.92}},
    ["rbxassetid://16440727263"] = {name = "Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 28.8, ["Ride"] = 15.91, ["Neon"] = 2.1, ["Neon|Ride"] = 16.96, ["Neon|Fly|Ride"] = 71.44, ["Mega"] = 15.28, ["Mega|Ride"] = 27.74, ["Mega|Fly|Ride"] = 131.29}},
    ["rbxassetid://10318106327"] = {name = "Yellow Butterfly", prices = {["default"] = 2.1, ["Fly"] = 56.44, ["Ride"] = 14.44, ["Fly|Ride"] = 57.58, ["Neon"] = 8.55, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 69.09, ["Mega"] = 154.88, ["Mega|Ride"] = 91.68, ["Mega|Fly|Ride"] = 199.35}},
    ["rbxassetid://13894169749"] = {name = "Black Kite", prices = {["default"] = 2.1, ["Fly"] = 31.77, ["Ride"] = 20.27, ["Fly|Ride"] = 42.66, ["Neon"] = 32.68, ["Neon|Ride"] = 57.58, ["Neon|Fly|Ride"] = 71.44, ["Mega"] = 121.53, ["Mega|Fly|Ride"] = 186.33}},
    ["rbxassetid://4506925595"] = {name = "Polar Bear", prices = {["default"] = 104.99, ["Fly"] = 144.94, ["Ride"] = 152.78, ["Fly|Ride"] = 207.79, ["Neon"] = 525, ["Neon|Ride"] = 395.07, ["Neon|Fly|Ride"] = 542.07, ["Mega|Fly|Ride"] = 1836.19}},
    ["rbxassetid://14639006189"] = {name = "Canada Goose", prices = {["default"] = 5.85, ["Ride"] = 57.58, ["Fly|Ride"] = 206.07, ["Neon"] = 59.19, ["Neon|Ride"] = 106.61, ["Neon|Fly|Ride"] = 898.61, ["Mega"] = 288.75, ["Mega|Ride"] = 409.34, ["Mega|Fly|Ride"] = 418.57}},
    ["rbxassetid://5721844402"] = {name = "Triceratops", prices = {["default"] = 2.1, ["Fly"] = 17.77, ["Ride"] = 16.21, ["Fly|Ride"] = 63.97, ["Neon"] = 25.59, ["Neon|Ride"] = 36.15, ["Neon|Fly|Ride"] = 62.97, ["Mega"] = 85.3, ["Mega|Fly|Ride"] = 196.77}},
    ["rbxassetid://83805820117149"] = {name = "Golden Jaguar", prices = {["default"] = 22.3, ["Ride"] = 42.35, ["Fly|Ride"] = 156.19, ["Neon"] = 39.38, ["Neon|Ride"] = 115.77, ["Neon|Fly|Ride"] = 203.44, ["Mega"] = 527.66, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 622.22}},
    ["rbxassetid://13936754497"] = {name = "Pinocchio", prices = {["default"] = 5.25}},
    ["rbxassetid://17059776562"] = {name = "Ankylosaurus", prices = {["default"] = 2.1, ["Ride"] = 20.98, ["Neon"] = 75.69, ["Neon|Fly|Ride"] = 569.22, ["Mega"] = 280.88, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://3181727813"] = {name = "Horse", prices = {["default"] = 22.31, ["Fly"] = 32.82, ["Ride"] = 26.25, ["Fly|Ride"] = 49.04, ["Neon|Fly"] = 101818.18, ["Neon|Ride"] = 121.52, ["Neon|Fly|Ride"] = 126.36, ["Mega"] = 2131.9, ["Mega|Ride"] = 697.15, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://101098195340953"] = {name = "Mexican Wolf", prices = {["default"] = 2.1, ["Ride"] = 63.97, ["Neon"] = 2.63, ["Neon|Ride"] = 15.74, ["Neon|Fly|Ride"] = 84.96, ["Mega"] = 19.2, ["Mega|Ride"] = 45.83, ["Mega|Fly|Ride"] = 151.56}},
    ["rbxassetid://13894408663"] = {name = "Seagull", prices = {["default"] = 6.57, ["Fly"] = 23.47, ["Ride"] = 28.62, ["Neon"] = 15.74, ["Neon|Ride"] = 233.16, ["Neon|Fly|Ride"] = 233.16, ["Mega"] = 228.1, ["Mega|Fly"] = 389.36, ["Mega|Ride"] = 203.44, ["Mega|Fly|Ride"] = 426.39}},
    ["rbxassetid://6998403532"] = {name = "Sasquatch", prices = {["default"] = 2.1, ["Ride"] = 15.74, ["Fly|Ride"] = 39.37, ["Neon"] = 10.28, ["Neon|Ride"] = 30.18, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 104.77, ["Mega|Ride"] = 103.41, ["Mega|Fly|Ride"] = 168}},
    ["rbxassetid://108348392849720"] = {name = "Water Opossum", prices = {["default"] = 2.1, ["Ride"] = 15.89, ["Neon"] = 3.54, ["Neon|Ride"] = 24.99, ["Neon|Fly|Ride"] = 71.44, ["Mega"] = 26.17, ["Mega|Ride"] = 60.11, ["Mega|Fly|Ride"] = 156.22}},
    ["rbxassetid://11758575705"] = {name = "Moon Rabbit", prices = {["default"] = 20.9, ["Fly"] = 156.22, ["Ride"] = 64.22, ["Neon"] = 142.86, ["Neon|Ride"] = 141.75, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 703.54, ["Mega|Ride"] = 638.51, ["Mega|Fly|Ride"] = 585.38}},
    ["rbxassetid://15922874831"] = {name = "Roadrunner", prices = {["default"] = 2.1, ["Ride"] = 59.07, ["Fly|Ride"] = 209.99, ["Neon"] = 47.14, ["Neon|Ride"] = 79.96, ["Mega"] = 192.47, ["Mega|Ride"] = 311.21, ["Mega|Fly|Ride"] = 995.6}},
    ["rbxassetid://6060988175"] = {name = "Snowman", prices = {["default"] = 15.75, ["Fly"] = 29.55, ["Ride"] = 36.25, ["Fly|Ride"] = 52.5, ["Neon"] = 51.31, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 36.75, ["Neon|Fly|Ride"] = 209.84, ["Mega"] = 328.13, ["Mega|Ride"] = 240.03, ["Mega|Fly|Ride"] = 415.31}},
    ["rbxassetid://12720029414"] = {name = "Wood Pigeon", prices = {["default"] = 53.13, ["Fly"] = 211.07, ["Ride"] = 84, ["Fly|Ride"] = 356.04, ["Neon"] = 196.88, ["Neon|Ride"] = 432.49, ["Neon|Fly|Ride"] = 426.39, ["Mega|Fly|Ride"] = 1704.46}},
    ["rbxassetid://136340738568203"] = {name = "Mr Whiskerpips", prices = {["default"] = 15.74, ["Ride"] = 44.79, ["Fly|Ride"] = 87.35, ["Neon"] = 82.03, ["Neon|Ride"] = 99.75, ["Neon|Fly|Ride"] = 153.5, ["Mega"] = 308.44, ["Mega|Ride"] = 327.26, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://127204329704553"] = {name = "German Shepherd", prices = {["default"] = 61.09, ["Fly"] = 262.5, ["Ride"] = 85.26, ["Fly|Ride"] = 155.65, ["Neon"] = 183.2, ["Neon|Ride"] = 156.06, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 881.54, ["Mega|Ride"] = 755.99, ["Mega|Fly|Ride"] = 740.25}},
    ["rbxassetid://99868640713300"] = {name = "Puptune", prices = {["default"] = 18.19, ["Ride"] = 32.82, ["Fly|Ride"] = 109.59, ["Neon"] = 65.42, ["Neon|Ride"] = 114.07, ["Neon|Fly|Ride"] = 210, ["Mega"] = 229.69, ["Mega|Ride"] = 319.41, ["Mega|Fly|Ride"] = 491.54}},
    ["rbxassetid://9993276067"] = {name = "2022 Uplift Butterfly", prices = {["default"] = 8.55, ["Fly"] = 28.39, ["Ride"] = 23, ["Fly|Ride"] = 105, ["Neon"] = 19.99, ["Neon|Ride"] = 79.96, ["Neon|Fly|Ride"] = 559.55, ["Mega"] = 628.34, ["Mega|Ride"] = 1065.95, ["Mega|Fly|Ride"] = 396.36}},
    ["rbxassetid://136574776317301"] = {name = "Sweetheart Rat", prices = {["default"] = 11.08, ["Fly"] = 77.7, ["Ride"] = 44.63, ["Fly|Ride"] = 156.22, ["Neon"] = 45.94, ["Neon|Ride"] = 108.65, ["Neon|Fly|Ride"] = 525, ["Mega"] = 273.66, ["Mega|Ride"] = 318.71, ["Mega|Fly|Ride"] = 314.99}},
    ["rbxassetid://17649489402"] = {name = "Cow Calf", prices = {["default"] = 6.57, ["Ride"] = 32.7, ["Fly|Ride"] = 78.75, ["Neon"] = 31.18, ["Neon|Ride"] = 36.74, ["Neon|Fly|Ride"] = 284.62, ["Mega"] = 211.97, ["Mega|Fly"] = 711, ["Mega|Ride"] = 317.67, ["Mega|Fly|Ride"] = 337.24}},
    ["rbxassetid://77869404304609"] = {name = "Budgie Witch", prices = {["default"] = 2.1, ["Fly"] = 5401.14, ["Neon"] = 2.1, ["Neon|Ride"] = 32.82, ["Mega"] = 14.97, ["Mega|Fly"] = 142.86, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 163.66}},
    ["rbxassetid://111676861947081"] = {name = "The Black Dog", prices = {["default"] = 3.4, ["Ride"] = 210, ["Neon"] = 8.55, ["Neon|Fly"] = 100.22, ["Neon|Ride"] = 78.89, ["Neon|Fly|Ride"] = 104.99, ["Mega"] = 112.29, ["Mega|Ride"] = 124.69, ["Mega|Fly|Ride"] = 277.15}},
    ["rbxassetid://13104122472"] = {name = "Borhyaena Gigantica", prices = {["default"] = 2.1, ["Ride"] = 63.97, ["Neon"] = 23.47, ["Neon|Ride"] = 70.91, ["Mega"] = 186.54, ["Mega|Ride"] = 191.88}},
    ["rbxassetid://105232492496005"] = {name = "Firefighter Gibbon", prices = {["default"] = 2.1, ["Ride"] = 31.49, ["Neon"] = 17.89, ["Neon|Ride"] = 57.58, ["Neon|Fly|Ride"] = 283.56, ["Mega"] = 97.13, ["Mega|Ride"] = 111.57, ["Mega|Fly|Ride"] = 228.13}},
    ["rbxassetid://3409443514"] = {name = "Elephant", prices = {["default"] = 476.44, ["Ride"] = 484.32, ["Fly|Ride"] = 574.88, ["Neon|Ride"] = 1548.75, ["Neon|Fly|Ride"] = 1496.25, ["Mega|Fly|Ride"] = 5249.99}},
    ["rbxassetid://10137833682"] = {name = "Brown-Chested Pheasant", prices = {["default"] = 7.86, ["Fly"] = 56.26, ["Ride"] = 21.32, ["Fly|Ride"] = 62.53, ["Neon"] = 32.69, ["Neon|Ride"] = 51.1, ["Mega"] = 140.72, ["Mega|Ride"] = 284.62, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://12490691849"] = {name = "Gecko", prices = {["default"] = 3.94, ["Fly"] = 70.79, ["Ride"] = 28.33, ["Fly|Ride"] = 70.88, ["Neon"] = 71.44, ["Neon|Fly"] = 315, ["Neon|Ride"] = 142.86, ["Neon|Fly|Ride"] = 108.84, ["Mega"] = 305.94, ["Mega|Ride"] = 249.44, ["Mega|Fly|Ride"] = 284.62}},
    ["rbxassetid://9913459163"] = {name = "Trapdoor Snail", prices = {["default"] = 4.59, ["Ride"] = 17.07, ["Fly|Ride"] = 319.8, ["Neon"] = 71.44, ["Neon|Ride"] = 156.22, ["Mega|Ride"] = 354.38, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://124413732651376"] = {name = "Gumball Caterpillar", prices = {["default"] = 2.1, ["Fly"] = 31.98, ["Ride"] = 21.63, ["Neon"] = 6.57, ["Neon|Fly"] = 42.47, ["Neon|Ride"] = 26.13, ["Neon|Fly|Ride"] = 106.61, ["Mega"] = 47.25, ["Mega|Fly"] = 223.86, ["Mega|Ride"] = 90.57, ["Mega|Fly|Ride"] = 153.57}},
    ["rbxassetid://96107383056013"] = {name = "Gummy Guana", prices = {["default"] = 2.1, ["Ride"] = 14.44, ["Neon"] = 2.1, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 116.59, ["Mega"] = 15.28, ["Mega|Ride"] = 41.71, ["Mega|Fly|Ride"] = 185.36}},
    ["rbxassetid://3261465951"] = {name = "Blue Egg", prices = {["default"] = 1603.88}},
    ["rbxassetid://11245006051"] = {name = "Therapy Dog", prices = {["default"] = 9.19, ["Ride"] = 31.4, ["Fly|Ride"] = 323.64, ["Neon"] = 85.25, ["Neon|Fly"] = 142.86, ["Neon|Ride"] = 74.82, ["Neon|Fly|Ride"] = 170.57, ["Mega"] = 527.66, ["Mega|Ride"] = 426.39, ["Mega|Fly|Ride"] = 311.26}},
    ["rbxassetid://76323474173289"] = {name = "Kelp Crewmate", prices = {["default"] = 2.1, ["Neon"] = 5.93, ["Neon|Ride"] = 71.44, ["Neon|Fly|Ride"] = 124.74, ["Mega"] = 32.69, ["Mega|Ride"] = 308.44, ["Mega|Fly|Ride"] = 121.26}},
    ["rbxassetid://14978701264"] = {name = "Scarecrow Horse", prices = {["default"] = 2.1, ["Fly"] = 42.66, ["Ride"] = 17.57, ["Fly|Ride"] = 91.68, ["Neon"] = 7.03, ["Neon|Ride"] = 46.65, ["Neon|Fly|Ride"] = 71.44, ["Mega"] = 52.5, ["Mega|Ride"] = 139.86, ["Mega|Fly|Ride"] = 230.27}},
    ["rbxassetid://3409443801"] = {name = "Lion", prices = {["default"] = 361.59, ["Ride"] = 412.13, ["Fly|Ride"] = 469.77, ["Neon|Ride"] = 1563.76, ["Neon|Fly|Ride"] = 1706.25, ["Mega|Fly|Ride"] = 7722.75}},
    ["rbxassetid://13979014954"] = {name = "Fossa", prices = {["default"] = 5.07, ["Fly"] = 196.88, ["Ride"] = 57.58, ["Fly|Ride"] = 142.86, ["Neon"] = 21.63, ["Neon|Ride"] = 131.25, ["Mega"] = 284.61, ["Mega|Ride"] = 262.24}},
    ["rbxassetid://137886461285917"] = {name = "Angus Cow", prices = {["default"] = 2.1, ["Ride"] = 20.87, ["Neon"] = 3.73, ["Neon|Fly"] = 233.16, ["Neon|Ride"] = 23.61, ["Neon|Fly|Ride"] = 71.44, ["Mega"] = 21.33, ["Mega|Fly"] = 189, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://128343324254978"] = {name = "Blue Cat", prices = {["default"] = 2.1, ["Ride"] = 852.77, ["Fly|Ride"] = 241.98, ["Neon"] = 2.63, ["Neon|Ride"] = 52.5, ["Mega"] = 19.5, ["Mega|Ride"] = 123.79, ["Mega|Fly|Ride"] = 156.22}},
    ["rbxassetid://79274485636628"] = {name = "Indian Flying Fox", prices = {["default"] = 7.45, ["Fly"] = 74.82, ["Ride"] = 36.26, ["Fly|Ride"] = 49.05, ["Neon"] = 34.2, ["Neon|Ride"] = 59.47, ["Neon|Fly|Ride"] = 122.59, ["Mega"] = 211.32, ["Mega|Ride"] = 207.87, ["Mega|Fly|Ride"] = 311.26}},
    ["rbxassetid://96039704958671"] = {name = "Singularity Pisces", prices = {["default"] = 6.57, ["Ride"] = 52.5, ["Neon"] = 92.49, ["Neon|Fly|Ride"] = 114.07, ["Mega"] = 389.36, ["Mega|Ride"] = 569.22, ["Mega|Fly|Ride"] = 1024.42}},
    ["rbxassetid://12489494348"] = {name = "Komodo Dragon", prices = {["default"] = 2.1, ["Ride"] = 28.77, ["Neon"] = 78.3, ["Mega"] = 579.89, ["Mega|Ride"] = 359.5, ["Mega|Fly|Ride"] = 479.07}},
    ["rbxassetid://14360919129"] = {name = "Flaming Zebra", prices = {["default"] = 15.74, ["Ride"] = 36.26, ["Fly|Ride"] = 232.93, ["Neon|Ride"] = 108.67, ["Neon|Fly|Ride"] = 398.68, ["Mega"] = 567.1, ["Mega|Ride"] = 479.69, ["Mega|Fly|Ride"] = 624.66}},
    ["rbxassetid://108242367048842"] = {name = "Honey Badger", prices = {["default"] = 334.69, ["Ride"] = 360.94, ["Fly|Ride"] = 569.22, ["Neon"] = 1312.5, ["Neon|Ride"] = 2131.9, ["Neon|Fly|Ride"] = 1235.66, ["Mega|Ride"] = 4049.53, ["Mega|Fly|Ride"] = 3148.69}},
    ["rbxassetid://11119262646"] = {name = "Evil Chickatrice", prices = {["default"] = 4.29, ["Ride"] = 21.19, ["Fly|Ride"] = 45.94, ["Neon"] = 51.31, ["Neon|Ride"] = 39.65, ["Neon|Fly|Ride"] = 284.62, ["Mega"] = 529.77, ["Mega|Ride"] = 213.21, ["Mega|Fly|Ride"] = 255.85}},
    ["rbxassetid://120631772928905"] = {name = "Subzero Scorpion", prices = {["default"] = 4.23, ["Ride"] = 52.24, ["Fly|Ride"] = 100.22, ["Neon"] = 28.67, ["Mega"] = 283.56, ["Mega|Fly|Ride"] = 971.25}},
    ["rbxassetid://70394243440806"] = {name = "Ghostly Cat", prices = {["default"] = 6.43, ["Ride"] = 31.47, ["Fly|Ride"] = 157.5, ["Neon"] = 27.57, ["Neon|Ride"] = 68.23, ["Neon|Fly|Ride"] = 118.33, ["Mega"] = 120.95, ["Mega|Ride"] = 173.78, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://108186720416551"] = {name = "Storm Condor", prices = {["default"] = 2.63, ["Ride"] = 31.5, ["Fly|Ride"] = 100.21, ["Neon"] = 9.19, ["Neon|Fly"] = 140.72, ["Neon|Ride"] = 61.74, ["Neon|Fly|Ride"] = 142.86, ["Mega"] = 35.44, ["Mega|Fly"] = 125.79, ["Mega|Ride"] = 101.07, ["Mega|Fly|Ride"] = 136.45}},
    ["rbxassetid://11181152874"] = {name = "Mule", prices = {["default"] = 31.49, ["Ride"] = 81.03, ["Neon"] = 181.83, ["Neon|Ride"] = 196.75, ["Neon|Fly|Ride"] = 319.8, ["Mega"] = 2493.75, ["Mega|Ride"] = 932.57, ["Mega|Fly|Ride"] = 892.5}},
    ["rbxassetid://94781392732758"] = {name = "Onza", prices = {["default"] = 2.1, ["Fly"] = 582.87, ["Ride"] = 17.05, ["Fly|Ride"] = 72.08, ["Neon"] = 7.46, ["Neon|Fly"] = 42.67, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 103.61, ["Mega"] = 55.13, ["Mega|Ride"] = 83.92, ["Mega|Fly|Ride"] = 127.81}},
    ["rbxassetid://102763887893057"] = {name = "Cherub Chipmunk", prices = {["default"] = 2.1, ["Ride"] = 19.09, ["Neon"] = 3.93, ["Neon|Ride"] = 32.91, ["Neon|Fly|Ride"] = 155.76, ["Mega"] = 28.77, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 141.58}},
    ["rbxassetid://104845330408668"] = {name = "Icy Porcupine", prices = {["default"] = 2.1, ["Fly"] = 61.69, ["Ride"] = 27.62, ["Fly|Ride"] = 262.5, ["Neon"] = 23.47, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 295.32, ["Mega"] = 85.3, ["Mega|Ride"] = 131.65, ["Mega|Fly|Ride"] = 284.62}},
    ["rbxassetid://12597275903"] = {name = "White Sand Dollar", prices = {["default"] = 104.03, ["Fly"] = 121.53, ["Ride"] = 87.45, ["Fly|Ride"] = 110.14, ["Neon"] = 284.62, ["Neon|Ride"] = 368.83, ["Neon|Fly|Ride"] = 718.6, ["Mega|Fly|Ride"] = 820.32}},
    ["rbxassetid://9901393350"] = {name = "Irish Water Spaniel", prices = {["default"] = 255.61, ["Ride"] = 282.63, ["Fly|Ride"] = 356.04, ["Neon"] = 1144.84, ["Neon|Ride"] = 1099.88, ["Neon|Fly|Ride"] = 1018.5, ["Mega"] = 12791.33, ["Mega|Fly|Ride"] = 5440.35}},
    ["rbxassetid://128640048014369"] = {name = "River Otter", prices = {["default"] = 2.24, ["Neon"] = 10.5, ["Neon|Ride"] = 93.28, ["Mega"] = 70.88, ["Mega|Ride"] = 155.09, ["Mega|Fly|Ride"] = 392.27}},
    ["rbxassetid://138984599254588"] = {name = "Tree Sasquatch", prices = {["default"] = 3.93, ["Neon"] = 18.34, ["Neon|Fly|Ride"] = 1746.42, ["Mega"] = 101.07, ["Mega|Ride"] = 201.12, ["Mega|Fly|Ride"] = 426.39}},
    ["rbxassetid://15870220155"] = {name = "Vulture", prices = {["default"] = 2.1, ["Fly"] = 155.19, ["Ride"] = 55.13, ["Neon"] = 28.8, ["Mega"] = 475.79, ["Mega|Ride"] = 341.25}},
    ["rbxassetid://7734902490"] = {name = "Halloween Black Mummy Cat", prices = {["default"] = 2.1, ["Ride"] = 21, ["Fly|Ride"] = 52.5, ["Neon"] = 6.57, ["Neon|Ride"] = 20.88, ["Neon|Fly|Ride"] = 85.24, ["Mega"] = 41.55, ["Mega|Ride"] = 61.72, ["Mega|Fly|Ride"] = 104.98}},
    ["rbxassetid://116677376014234"] = {name = "Sunflower Friend", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 6.57, ["Neon|Ride"] = 19.69, ["Mega"] = 44.79, ["Mega|Fly"] = 127.94}},
    ["rbxassetid://13186022212"] = {name = "Grinmoire", prices = {["default"] = 2.1, ["Fly"] = 57.75, ["Ride"] = 17.07, ["Fly|Ride"] = 45.4, ["Neon"] = 3.7, ["Neon|Ride"] = 44.01, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 29.89, ["Mega|Fly"] = 100.22, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 284.45}},
    ["rbxassetid://11119263014"] = {name = "Chickatrice", prices = {["default"] = 2.1, ["Fly"] = 93.82, ["Ride"] = 15.9, ["Fly|Ride"] = 56.02, ["Neon"] = 8.61, ["Neon|Fly"] = 31.49, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 127.95, ["Mega|Ride"] = 129.94, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://13104110160"] = {name = "Blue Ringed Octopus", prices = {["default"] = 31.86, ["Ride"] = 30.19, ["Fly|Ride"] = 84.27, ["Neon"] = 97.13, ["Mega"] = 360.93, ["Mega|Fly"] = 393.75, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://16088265753"] = {name = "Flaming Fox", prices = {["default"] = 58.43, ["Fly"] = 582.75, ["Ride"] = 98.44, ["Fly|Ride"] = 91.88, ["Neon"] = 509.54, ["Neon|Ride"] = 288.75, ["Neon|Fly|Ride"] = 341.25, ["Mega"] = 3108.95, ["Mega|Ride"] = 1562.69, ["Mega|Fly|Ride"] = 1365}},
    ["rbxassetid://84105347355723"] = {name = "Gibbon", prices = {["default"] = 2.1, ["Ride"] = 21.33, ["Fly|Ride"] = 131.25, ["Neon"] = 3.82, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 272.79, ["Mega"] = 31.91, ["Mega|Ride"] = 91.35}},
    ["rbxassetid://9543194411"] = {name = "Swordfish", prices = {["default"] = 2.1, ["Fly"] = 22.11, ["Ride"] = 11.94, ["Fly|Ride"] = 39.3, ["Neon"] = 3.89, ["Neon|Ride"] = 15.81, ["Neon|Fly|Ride"] = 38.04, ["Mega"] = 28.29, ["Mega|Fly"] = 157.5, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 124.69}},
    ["rbxassetid://11706157391"] = {name = "Steppe Lion", prices = {["default"] = 4.29, ["Ride"] = 42.66, ["Fly|Ride"] = 131.25, ["Neon"] = 26.25, ["Neon|Ride"] = 151.38, ["Mega"] = 581.44, ["Mega|Ride"] = 622.5, ["Mega|Fly|Ride"] = 490.23}},
    ["rbxassetid://18119064023"] = {name = "Bald Eagle", prices = {["default"] = 251.73, ["Fly"] = 312.38, ["Ride"] = 282.08, ["Fly|Ride"] = 262.5, ["Neon|Ride"] = 1492.34, ["Mega"] = 5685.75, ["Mega|Fly|Ride"] = 6822.04}},
    ["rbxassetid://6060991172"] = {name = "Lynx", prices = {["default"] = 19.67, ["Fly"] = 209.89, ["Ride"] = 64.21, ["Fly|Ride"] = 144.98, ["Neon"] = 270.77, ["Neon|Ride"] = 327.26, ["Neon|Fly|Ride"] = 328.13, ["Mega|Ride"] = 612.35, ["Mega|Fly|Ride"] = 736.32}},
    ["rbxassetid://10614198346"] = {name = "Pomeranian", prices = {["default"] = 2.1, ["Ride"] = 21.33, ["Fly|Ride"] = 57.58, ["Neon"] = 6.57, ["Neon|Ride"] = 39.34, ["Mega"] = 62.91, ["Mega|Ride"] = 110.06, ["Mega|Fly|Ride"] = 223.44}},
    ["rbxassetid://13663102008"] = {name = "Angler Fish", prices = {["default"] = 2.1, ["Fly"] = 213.05, ["Ride"] = 13.17, ["Fly|Ride"] = 291.1, ["Neon"] = 15.73, ["Neon|Ride"] = 85.3, ["Mega"] = 211.32, ["Mega|Ride"] = 435.99}},
    ["rbxassetid://5067925193"] = {name = "Toy Monkey", prices = {["default"] = 24.62, ["Fly"] = 260.1, ["Ride"] = 33.06, ["Fly|Ride"] = 59.07, ["Neon|Ride"] = 275.63, ["Neon|Fly|Ride"] = 295.68, ["Mega"] = 2558.28, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://15698960105"] = {name = "Kookaburra", prices = {["default"] = 77.44, ["Fly"] = 466.3, ["Ride"] = 98.44, ["Fly|Ride"] = 185.5, ["Neon"] = 424.27, ["Neon|Ride"] = 466.3, ["Neon|Fly|Ride"] = 433.13, ["Mega"] = 1398.87, ["Mega|Fly|Ride"] = 2100}},
    ["rbxassetid://14266900917"] = {name = "Ring-tailed Lemur", prices = {["default"] = 232.32, ["Fly"] = 507.4, ["Ride"] = 273, ["Fly|Ride"] = 301.88, ["Neon"] = 979.2, ["Neon|Ride"] = 989.21, ["Neon|Fly|Ride"] = 1043.57, ["Mega|Fly|Ride"] = 3303.37}},
    ["rbxassetid://10467419131"] = {name = "Leopard Cat", prices = {["default"] = 9.19, ["Ride"] = 39.38, ["Fly|Ride"] = 199.35, ["Neon"] = 68.16, ["Neon|Ride"] = 112.76, ["Neon|Fly|Ride"] = 178.03, ["Mega"] = 350.44, ["Mega|Ride"] = 398.85, ["Mega|Fly|Ride"] = 895.54}},
    ["rbxassetid://6498256485"] = {name = "Crab", prices = {["default"] = 2.1, ["Fly"] = 24.92, ["Ride"] = 11.65, ["Fly|Ride"] = 40.25, ["Neon"] = 7.82, ["Neon|Fly"] = 71.44, ["Neon|Ride"] = 19.85, ["Neon|Fly|Ride"] = 76.39, ["Mega"] = 63.97, ["Mega|Ride"] = 99.75, ["Mega|Fly|Ride"] = 139.9}},
    ["rbxassetid://5721843587"] = {name = "Glyptodon", prices = {["default"] = 2.1, ["Fly"] = 33.48, ["Ride"] = 16.96, ["Fly|Ride"] = 63.97, ["Neon"] = 30.06, ["Neon|Ride"] = 38.82, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 170.46, ["Mega|Ride"] = 183.58, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://13979141397"] = {name = "Giant Anteater", prices = {["default"] = 319.93, ["Ride"] = 288.75, ["Fly|Ride"] = 435.99, ["Neon"] = 1611.72, ["Neon|Ride"] = 1551.38, ["Mega|Fly|Ride"] = 5969.3}},
    ["rbxassetid://109730629255705"] = {name = "Ruddy Duck", prices = {["default"] = 2.1, ["Ride"] = 46.92, ["Neon"] = 3.94, ["Neon|Ride"] = 202.84, ["Neon|Fly|Ride"] = 118125, ["Mega"] = 19.52, ["Mega|Ride"] = 139.9}},
    ["rbxassetid://6498259006"] = {name = "Clownfish", prices = {["default"] = 3.29, ["Fly"] = 52.5, ["Ride"] = 13.01, ["Fly|Ride"] = 78.75, ["Neon"] = 16.7, ["Neon|Ride"] = 26.23, ["Neon|Fly|Ride"] = 78.68, ["Mega"] = 249.38, ["Mega|Ride"] = 139.74, ["Mega|Fly|Ride"] = 232.97}},
    ["rbxassetid://11758569695"] = {name = "Amami Rabbit", prices = {["default"] = 14.41, ["Ride"] = 141.64, ["Neon"] = 105, ["Neon|Ride"] = 99.65, ["Mega"] = 367.49, ["Mega|Ride"] = 488.82, ["Mega|Fly|Ride"] = 562.58}},
    ["rbxassetid://11505509482"] = {name = "Ice Wolf", prices = {["default"] = 61.58, ["Fly"] = 283.56, ["Ride"] = 59.07, ["Fly|Ride"] = 93.34, ["Neon|Ride"] = 426.39, ["Neon|Fly|Ride"] = 393.75, ["Mega|Fly|Ride"] = 1471.01}},
    ["rbxassetid://9994480266"] = {name = "Royal Palace Spaniel", prices = {["default"] = 15.53, ["Fly"] = 25.45, ["Ride"] = 21.95, ["Fly|Ride"] = 53.31, ["Neon"] = 59.07, ["Neon|Ride"] = 68.23, ["Neon|Fly|Ride"] = 116.59, ["Mega"] = 711, ["Mega|Ride"] = 326.19, ["Mega|Fly|Ride"] = 393.74}},
    ["rbxassetid://100897154120273"] = {name = "Clumpty", prices = {["default"] = 2.1, ["Ride"] = 42.63, ["Neon"] = 2.1, ["Neon|Ride"] = 71.44, ["Neon|Fly|Ride"] = 181.06, ["Mega"] = 18.36, ["Mega|Fly|Ride"] = 426.39}},
    ["rbxassetid://11108831285"] = {name = "Ocelot", prices = {["default"] = 2.1, ["Fly"] = 39.16, ["Ride"] = 17.07, ["Fly|Ride"] = 39.38, ["Neon"] = 2.63, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 27.72, ["Neon|Fly|Ride"] = 68.11, ["Mega"] = 14.44, ["Mega|Ride"] = 36.26, ["Mega|Fly|Ride"] = 90.19}},
    ["rbxassetid://99323773370664"] = {name = "Dire Wolf", prices = {["default"] = 5.8, ["Ride"] = 50.12, ["Fly|Ride"] = 131.25, ["Neon"] = 25.81, ["Neon|Fly"] = 116.13, ["Neon|Ride"] = 50.75, ["Neon|Fly|Ride"] = 178.5, ["Mega"] = 111.45, ["Mega|Ride"] = 134.67, ["Mega|Fly|Ride"] = 225.75}},
    ["rbxassetid://17649307413"] = {name = "Mini Pig", prices = {["default"] = 1351.88, ["Ride"] = 1299.38, ["Fly|Ride"] = 1437.09, ["Neon"] = 3959.79, ["Neon|Ride"] = 5542.91, ["Neon|Fly|Ride"] = 3412.5, ["Mega"] = 18334.22, ["Mega|Fly|Ride"] = 13636.88}},
    ["rbxassetid://12720029753"] = {name = "Border Collie", prices = {["default"] = 446.25, ["Ride"] = 465.94, ["Fly|Ride"] = 540.38, ["Neon|Ride"] = 1833.44, ["Neon|Fly|Ride"] = 1874.25, ["Mega"] = 13988.44, ["Mega|Fly|Ride"] = 6211.69}},
    ["rbxassetid://4440866760"] = {name = "Pig", prices = {["default"] = 261.19, ["Fly"] = 427.83, ["Ride"] = 330.65, ["Fly|Ride"] = 399, ["Neon"] = 577.5, ["Neon|Fly"] = 761.1, ["Neon|Ride"] = 782.42, ["Neon|Fly|Ride"] = 630, ["Mega|Fly|Ride"] = 2362.5}},
    ["rbxassetid://4506925854"] = {name = "Arctic Fox", prices = {["default"] = 263.08, ["Fly"] = 308, ["Ride"] = 335.79, ["Fly|Ride"] = 435.37, ["Neon"] = 818.99, ["Neon|Fly"] = 3108.95, ["Neon|Ride"] = 623.44, ["Neon|Fly|Ride"] = 721.88, ["Mega"] = 5685.75, ["Mega|Fly|Ride"] = 2958.38}},
    ["rbxassetid://11758575618"] = {name = "Black Moon Bear", prices = {["default"] = 2.1, ["Fly"] = 24.53, ["Ride"] = 16, ["Fly|Ride"] = 32.82, ["Neon"] = 4.55, ["Neon|Fly"] = 156.22, ["Neon|Ride"] = 31.12, ["Neon|Fly|Ride"] = 54.64, ["Mega"] = 51.85, ["Mega|Ride"] = 78.72, ["Mega|Fly|Ride"] = 131.13}},
    ["rbxassetid://15547272520"] = {name = "Christmas Pudding Pup", prices = {["default"] = 229.69, ["Ride"] = 236.25, ["Fly|Ride"] = 288.75, ["Neon"] = 1097.94, ["Neon|Ride"] = 852.77, ["Neon|Fly|Ride"] = 853.13, ["Mega"] = 3695.64, ["Mega|Ride"] = 4688.03, ["Mega|Fly|Ride"] = 2789.07}},
    ["rbxassetid://78519945248690"] = {name = "Zombie Chick", prices = {["default"] = 2.1, ["Fly"] = 78.66, ["Ride"] = 17.07, ["Fly|Ride"] = 156.22, ["Neon"] = 6.57, ["Neon|Ride"] = 28.6, ["Mega"] = 59.07, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 231.67}},
    ["rbxassetid://10357178561"] = {name = "Ibis", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 13.12, ["Fly|Ride"] = 49.79, ["Neon"] = 8.55, ["Neon|Ride"] = 52.98, ["Neon|Fly|Ride"] = 71.44, ["Mega"] = 125.79, ["Mega|Ride"] = 42.66, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://96759122303055"] = {name = "Clubtail Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Neon"] = 3.94, ["Neon|Ride"] = 28.88, ["Mega"] = 31.49, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://12778628897"] = {name = "Karate Gorilla", prices = {["default"] = 41.96, ["Ride"] = 66.94, ["Fly|Ride"] = 425.33, ["Neon"] = 273, ["Neon|Ride"] = 420, ["Mega"] = 1165.71, ["Mega|Ride"] = 638.51, ["Mega|Fly|Ride"] = 972.57}},
    ["rbxassetid://13104121371"] = {name = "Poison Dart Frog", prices = {["default"] = 2.1, ["Fly"] = 65.6, ["Ride"] = 14.44, ["Neon"] = 157.5, ["Neon|Fly|Ride"] = 284.62, ["Mega"] = 142.86, ["Mega|Ride"] = 327.26}},
    ["rbxassetid://71881209536633"] = {name = "Humbug", prices = {["default"] = 2.1, ["Ride"] = 32.82, ["Neon"] = 2.1, ["Neon|Fly"] = 45.85, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 16.14, ["Mega|Fly"] = 102.24, ["Mega|Ride"] = 66.68, ["Mega|Fly|Ride"] = 356.04}},
    ["rbxassetid://11109314958"] = {name = "Ghost Wolf", prices = {["default"] = 2.1, ["Ride"] = 16.72, ["Fly|Ride"] = 32.82, ["Neon"] = 8.55, ["Neon|Fly"] = 86.44, ["Neon|Ride"] = 23.33, ["Neon|Fly|Ride"] = 54.38, ["Mega"] = 39.25, ["Mega|Fly"] = 157.77, ["Mega|Ride"] = 75.7, ["Mega|Fly|Ride"] = 131.13}},
    ["rbxassetid://16088267136"] = {name = "Wildfire Hawk", prices = {["default"] = 3.02, ["Fly"] = 57.58, ["Ride"] = 30.49, ["Fly|Ride"] = 52.5, ["Neon"] = 26.81, ["Neon|Ride"] = 52.49, ["Neon|Fly|Ride"] = 251.79, ["Mega"] = 237.57, ["Mega|Fly|Ride"] = 426.39}},
    ["rbxassetid://16898328648"] = {name = "Preppy Capuchin Monkey", prices = {["default"] = 10.14, ["Ride"] = 23.89, ["Neon"] = 131.25, ["Neon|Ride"] = 142.86, ["Neon|Fly|Ride"] = 137.57, ["Mega"] = 288.75, ["Mega|Ride"] = 341.12, ["Mega|Fly|Ride"] = 314.47}},
    ["rbxassetid://15921713413"] = {name = "Thorny Devil", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 19.69, ["Fly|Ride"] = 52.5, ["Neon"] = 22.67, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 309.75, ["Mega|Ride"] = 426.39, ["Mega|Fly|Ride"] = 426.39}},
    ["rbxassetid://16441364976"] = {name = "Gold Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 26.23, ["Ride"] = 17.3, ["Fly|Ride"] = 84, ["Neon"] = 3.82, ["Neon|Ride"] = 25.59, ["Neon|Fly|Ride"] = 170.57, ["Mega"] = 44.63, ["Mega|Ride"] = 124.95, ["Mega|Fly|Ride"] = 185.5}},
    ["rbxassetid://8077189117"] = {name = "Puffin", prices = {["default"] = 143.07, ["Fly"] = 202.86, ["Ride"] = 166.69, ["Fly|Ride"] = 249.38, ["Neon"] = 1231.17, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 808, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 4263.79, ["Mega|Fly|Ride"] = 3269.25}},
    ["rbxassetid://8663441120"] = {name = "Lunar Tiger", prices = {["default"] = 2.1, ["Fly"] = 18.32, ["Ride"] = 13.12, ["Fly|Ride"] = 49.04, ["Neon"] = 3.86, ["Neon|Ride"] = 19.63, ["Neon|Fly|Ride"] = 53.31, ["Mega"] = 31.49, ["Mega|Ride"] = 31.5, ["Mega|Fly|Ride"] = 100.22}},
    ["rbxassetid://17174216294"] = {name = "Skunk", prices = {["default"] = 3.93, ["Fly"] = 93.28, ["Ride"] = 87.42, ["Fly|Ride"] = 236.25, ["Neon"] = 53.94, ["Neon|Ride"] = 115.14, ["Mega"] = 298.48, ["Mega|Ride"] = 318.73, ["Mega|Fly|Ride"] = 425.33}},
    ["rbxassetid://13981141292"] = {name = "Kiwi", prices = {["default"] = 18.38, ["Ride"] = 69.21, ["Fly|Ride"] = 64.32, ["Neon"] = 159.45, ["Neon|Ride"] = 354.38, ["Neon|Fly|Ride"] = 430.65, ["Mega"] = 696.94, ["Mega|Ride"] = 711, ["Mega|Fly|Ride"] = 816.54}},
    ["rbxassetid://3409443617"] = {name = "Meerkat", prices = {["default"] = 161.14, ["Fly"] = 206.07, ["Ride"] = 183.74, ["Fly|Ride"] = 289.78, ["Neon"] = 716.63, ["Neon|Ride"] = 588.93, ["Neon|Fly|Ride"] = 839.99, ["Mega|Ride"] = 2939.89, ["Mega|Fly|Ride"] = 2984.66}},
    ["rbxassetid://99042906016947"] = {name = "Seafoam Butterfly", prices = {["default"] = 10.5, ["Neon"] = 50.11, ["Neon|Ride"] = 100.22, ["Mega"] = 326.17, ["Mega|Ride"] = 191.88, ["Mega|Fly|Ride"] = 711}},
    ["rbxassetid://15504847683"] = {name = "Gingerbread Hare", prices = {["default"] = 17.07, ["Ride"] = 70.91, ["Fly|Ride"] = 638.51, ["Neon"] = 144.38, ["Neon|Ride"] = 341.12, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 619.49, ["Mega|Ride"] = 898.77, ["Mega|Fly|Ride"] = 852.77}},
    ["rbxassetid://15302316802"] = {name = "Peppermint Penguin", prices = {["default"] = 997.5, ["Fly"] = 1251.43, ["Ride"] = 984.38, ["Fly|Ride"] = 1089.38, ["Neon|Ride"] = 6395.67, ["Neon|Fly|Ride"] = 3279.94, ["Mega"] = 17054.03, ["Mega|Fly|Ride"] = 15223.69}},
    ["rbxassetid://10318106124"] = {name = "Scarlet Butterfly", prices = {["default"] = 7.59, ["Fly"] = 15.7, ["Ride"] = 23.63, ["Fly|Ride"] = 45.94, ["Neon"] = 26.23, ["Neon|Fly"] = 111.57, ["Neon|Ride"] = 78.11, ["Neon|Fly|Ride"] = 200.82, ["Mega"] = 134.32, ["Mega|Fly"] = 569.22, ["Mega|Ride"] = 160.13, ["Mega|Fly|Ride"] = 426.39}},
    ["rbxassetid://14145989411"] = {name = "Toy Poodle", prices = {["default"] = 4.46, ["Fly"] = 14070.46, ["Ride"] = 35.55, ["Neon"] = 32, ["Neon|Ride"] = 63.97, ["Neon|Fly|Ride"] = 144.74, ["Mega"] = 212.63, ["Mega|Ride"] = 314.47, ["Mega|Fly|Ride"] = 426.39}},
    ["rbxassetid://82833859118891"] = {name = "Snowy Mammoth", prices = {["default"] = 2.1, ["Fly"] = 93.28, ["Ride"] = 16.42, ["Fly|Ride"] = 942.38, ["Neon"] = 6.56, ["Neon|Ride"] = 38.48, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 72.01, ["Mega|Ride"] = 140.64, ["Mega|Fly|Ride"] = 327.26}},
    ["rbxassetid://12917346501"] = {name = "Happy Duckling", prices = {["default"] = 11.82, ["Fly"] = 39.38, ["Ride"] = 32.82, ["Fly|Ride"] = 125.79, ["Neon"] = 65.63, ["Neon|Ride"] = 65.58, ["Neon|Fly|Ride"] = 139.9, ["Mega"] = 341.16, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 427.72}},
    ["rbxassetid://7064993901"] = {name = "2021 Uplift Butterfly", prices = {["default"] = 2.1, ["Fly"] = 16.49, ["Ride"] = 19.69, ["Fly|Ride"] = 38.99, ["Neon"] = 10.03, ["Neon|Fly"] = 196.88, ["Neon|Ride"] = 19.52, ["Neon|Fly|Ride"] = 72.28, ["Mega"] = 271.83, ["Mega|Fly|Ride"] = 219.08}},
    ["rbxassetid://10926054144"] = {name = "Slug", prices = {["default"] = 2.1, ["Ride"] = 17.49, ["Neon"] = 6.57, ["Neon|Fly"] = 13125, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 69.85, ["Mega"] = 65.88, ["Mega|Ride"] = 88.49, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://11571113906"] = {name = "Glacier Moth", prices = {["default"] = 101.06, ["Ride"] = 213.21, ["Fly|Ride"] = 264.36, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 782.42, ["Mega|Fly|Ride"] = 3097.64}},
    ["rbxassetid://73641371341710"] = {name = "Ice Cube", prices = {["default"] = 2.1, ["Ride"] = 26.22, ["Neon"] = 7.62, ["Neon|Fly"] = 78.12, ["Neon|Ride"] = 21.27, ["Neon|Fly|Ride"] = 65.54, ["Mega"] = 57.75, ["Mega|Fly"] = 142.86, ["Mega|Ride"] = 85.3, ["Mega|Fly|Ride"] = 177.19}},
    ["rbxassetid://13077767764"] = {name = "Eel", prices = {["default"] = 3.26, ["Neon"] = 26.23, ["Neon|Ride"] = 313.38, ["Neon|Fly|Ride"] = 98.44, ["Mega"] = 177.19, ["Mega|Ride"] = 195.96, ["Mega|Fly|Ride"] = 330.75}},
    ["rbxassetid://134995672989153"] = {name = "Hammerhead Shark", prices = {["default"] = 2.1, ["Fly"] = 57.01, ["Ride"] = 20.98, ["Neon"] = 30.19, ["Neon|Ride"] = 49.05, ["Neon|Fly|Ride"] = 203.03, ["Mega"] = 78.66, ["Mega|Ride"] = 98.44, ["Mega|Fly|Ride"] = 325.18}},
    ["rbxassetid://15555939727"] = {name = "Snow Monkey", prices = {["default"] = 92.29, ["Fly"] = 262.5, ["Ride"] = 191.88, ["Fly|Ride"] = 310.07, ["Neon"] = 388.49, ["Neon|Ride"] = 518.7, ["Neon|Fly|Ride"] = 546, ["Mega"] = 1491.27, ["Mega|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 1449.7}},
    ["rbxassetid://11758575992"] = {name = "Water Rabbit", prices = {["default"] = 24.94, ["Ride"] = 98.09, ["Fly|Ride"] = 530.25, ["Neon"] = 97.01, ["Neon|Ride"] = 204.02, ["Neon|Fly|Ride"] = 367.5, ["Mega"] = 575.36, ["Mega|Ride"] = 446.25, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://90987982535884"] = {name = "Great Pyrenees", prices = {["default"] = 19.69, ["Ride"] = 21, ["Neon"] = 78.7, ["Neon|Ride"] = 132.57, ["Neon|Fly|Ride"] = 191.88, ["Mega"] = 393.74, ["Mega|Ride"] = 360.94, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://84560154336174"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 31.48, ["Neon"] = 2.1, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 32.31, ["Mega"] = 18.38, ["Mega|Ride"] = 74.65}},
    ["rbxassetid://4506847061"] = {name = "Reindeer", prices = {["default"] = 65.58, ["Fly"] = 86.63, ["Ride"] = 105.89, ["Fly|Ride"] = 231, ["Neon"] = 308.44, ["Neon|Fly"] = 428.53, ["Neon|Ride"] = 339.62, ["Neon|Fly|Ride"] = 275.63, ["Mega|Fly|Ride"] = 1269.19}},
    ["rbxassetid://98687388677942"] = {name = "Moonpine", prices = {["default"] = 2.1, ["Ride"] = 19.26, ["Neon"] = 4.29, ["Neon|Fly|Ride"] = 588, ["Mega"] = 57.58}},
    ["rbxassetid://11109032702"] = {name = "Green Amazon", prices = {["default"] = 7.88, ["Fly"] = 26.25, ["Ride"] = 20.97, ["Fly|Ride"] = 69.28, ["Neon"] = 63.97, ["Neon|Ride"] = 42.66, ["Neon|Fly|Ride"] = 242.49, ["Mega"] = 296.63, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://3743730108"] = {name = "Black Panther", prices = {["default"] = 38.91, ["Ride"] = 59.58, ["Fly|Ride"] = 97.21, ["Neon"] = 211.76, ["Neon|Ride"] = 189, ["Neon|Fly|Ride"] = 346.16, ["Mega"] = 840, ["Mega|Ride"] = 1021.19, ["Mega|Fly|Ride"] = 1053.17}},
    ["rbxassetid://3181727398"] = {name = "Chocolate Labrador", prices = {["default"] = 2.1, ["Fly"] = 10.44, ["Ride"] = 11.46, ["Fly|Ride"] = 25.59, ["Neon"] = 2.1, ["Neon|Fly"] = 31.48, ["Neon|Ride"] = 11.82, ["Neon|Fly|Ride"] = 36.45, ["Mega"] = 19.69, ["Mega|Fly"] = 33.06, ["Mega|Ride"] = 28.67, ["Mega|Fly|Ride"] = 57.72}},
    ["rbxassetid://134636987874448"] = {name = "Nebula Snake", prices = {["default"] = 2.1, ["Ride"] = 24.94, ["Fly|Ride"] = 98.65, ["Neon"] = 8.97, ["Neon|Ride"] = 21.06, ["Neon|Fly|Ride"] = 97.02, ["Mega"] = 127.94, ["Mega|Fly|Ride"] = 409.5}},
    ["rbxassetid://13104122150"] = {name = "Hippo", prices = {["default"] = 9.19, ["Ride"] = 33.44, ["Fly|Ride"] = 71.44, ["Neon"] = 103.95, ["Neon|Ride"] = 311.26, ["Neon|Fly|Ride"] = 622.42, ["Mega"] = 505.71, ["Mega|Ride"] = 509.24, ["Mega|Fly|Ride"] = 590.55}},
    ["rbxassetid://103821295208934"] = {name = "Black Rhino", prices = {["default"] = 2.1, ["Ride"] = 15.89, ["Fly|Ride"] = 213.21, ["Neon"] = 2.1, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 16.37, ["Mega|Ride"] = 38.27, ["Mega|Fly|Ride"] = 332.73}},
    ["rbxassetid://14782580070"] = {name = "Undead Elk", prices = {["default"] = 3.29, ["Fly"] = 210, ["Ride"] = 20.97, ["Fly|Ride"] = 59.07, ["Neon"] = 16.96, ["Neon|Ride"] = 68.25, ["Neon|Fly|Ride"] = 170.57, ["Mega"] = 382.69, ["Mega|Fly"] = 787.5, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 425.33}},
    ["rbxassetid://8566683782"] = {name = "Giant Blue Scarab", prices = {["default"] = 9.03, ["Fly"] = 42.53, ["Ride"] = 17.43, ["Fly|Ride"] = 36.26, ["Neon"] = 52.5, ["Neon|Ride"] = 76.89, ["Neon|Fly|Ride"] = 114.07, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://14850232913"] = {name = "Cute-A-Cabra", prices = {["default"] = 3.36, ["Ride"] = 27.74, ["Fly|Ride"] = 78.89, ["Neon"] = 15.58, ["Neon|Fly"] = 699.57, ["Neon|Ride"] = 39.2, ["Neon|Fly|Ride"] = 100.06, ["Mega"] = 164.06, ["Mega|Ride"] = 216.57, ["Mega|Fly|Ride"] = 228.12}},
    ["rbxassetid://15508248825"] = {name = "Eggnog Dog", prices = {["default"] = 19.69, ["Fly"] = 2131.9, ["Ride"] = 100.22, ["Neon"] = 62.32, ["Neon|Ride"] = 194.69, ["Neon|Fly|Ride"] = 425.33, ["Mega"] = 233.29, ["Mega|Ride"] = 288.75, ["Mega|Fly|Ride"] = 330.65}},
    ["rbxassetid://17822797244"] = {name = "Orange Betta Fish", prices = {["default"] = 2.1, ["Fly"] = 32.82, ["Ride"] = 17.71, ["Fly|Ride"] = 126.3, ["Neon"] = 5.25, ["Neon|Ride"] = 32.82, ["Mega"] = 75.45, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 253.78}},
    ["rbxassetid://9922274393"] = {name = "Retired Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://103431939950304"] = {name = "Pink Dog", prices = {["default"] = 2.1, ["Ride"] = 39.38, ["Neon"] = 2.1, ["Mega"] = 18.87, ["Mega|Ride"] = 114.08, ["Mega|Fly|Ride"] = 426.39}},
    ["rbxassetid://15227882502"] = {name = "Christmas Future Egg", prices = {["default"] = 29.48}},
    ["rbxassetid://12597276740"] = {name = "Red Sand Dollar", prices = {["default"] = 44.63, ["Fly"] = 91.88, ["Ride"] = 67.17, ["Fly|Ride"] = 110.65, ["Neon"] = 210, ["Neon|Ride"] = 255.85, ["Neon|Fly|Ride"] = 1065.95, ["Mega|Ride"] = 1137.38, ["Mega|Fly|Ride"] = 750.75}},
    ["rbxassetid://136447612467002"] = {name = "Glyptodon Ducky", prices = {["default"] = 2.1, ["Fly|Ride"] = 142.86, ["Neon"] = 2.63, ["Mega"] = 21, ["Mega|Ride"] = 71.44, ["Mega|Fly|Ride"] = 162.04}},
    ["rbxassetid://101033810950061"] = {name = "Sea Slug", prices = {["default"] = 453.95, ["Fly"] = 466.3, ["Ride"] = 511.88, ["Fly|Ride"] = 654.94, ["Neon"] = 1606.4, ["Neon|Ride"] = 2345.09, ["Neon|Fly|Ride"] = 1312.5, ["Mega"] = 17055.09, ["Mega|Fly|Ride"] = 5678.29}},
    ["rbxassetid://14353536658"] = {name = "Birthday Butterfly 2023", prices = {["default"] = 4.29, ["Fly"] = 49.88, ["Ride"] = 38.96, ["Fly|Ride"] = 78.89, ["Neon"] = 22.93, ["Neon|Ride"] = 98.22, ["Neon|Fly|Ride"] = 202.84, ["Mega|Fly|Ride"] = 520.42}},
    ["rbxassetid://9938967851"] = {name = "Tan Chow-Chow", prices = {["default"] = 4.69, ["Fly"] = 14.44, ["Ride"] = 15.68, ["Fly|Ride"] = 40.3, ["Neon"] = 22.86, ["Neon|Ride"] = 35.47, ["Neon|Fly|Ride"] = 86.26, ["Mega"] = 272.79, ["Mega|Ride"] = 137.82, ["Mega|Fly|Ride"] = 213.21}},
    ["rbxassetid://14448124117"] = {name = "Chipmunk", prices = {["default"] = 8.66, ["Ride"] = 59.06, ["Fly|Ride"] = 85.32, ["Neon"] = 88.49, ["Neon|Ride"] = 85.3, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 478.63, ["Mega|Ride"] = 446.25, ["Mega|Fly|Ride"] = 518.44}},
    ["rbxassetid://13104108894"] = {name = "Lammergeier", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 31.49, ["Fly|Ride"] = 393.75, ["Neon"] = 26.25, ["Neon|Ride"] = 71.44, ["Mega"] = 210, ["Mega|Ride"] = 144.98, ["Mega|Fly|Ride"] = 708.75}},
    ["rbxassetid://14446659851"] = {name = "Raccoon", prices = {["default"] = 25.59, ["Ride"] = 50.11, ["Fly|Ride"] = 156.22, ["Neon"] = 62.93, ["Neon|Fly"] = 108.94, ["Neon|Ride"] = 115.59, ["Neon|Fly|Ride"] = 547.92, ["Mega"] = 483.78, ["Mega|Ride"] = 260.1, ["Mega|Fly|Ride"] = 488.92}},
    ["rbxassetid://84477079324217"] = {name = "Peachick", prices = {["default"] = 3.92, ["Fly"] = 105, ["Ride"] = 25.03, ["Fly|Ride"] = 131.25, ["Neon"] = 15.51, ["Neon|Ride"] = 56.81, ["Neon|Fly|Ride"] = 186.54, ["Mega"] = 157.5, ["Mega|Fly"] = 492.48, ["Mega|Ride"] = 275.63}},
    ["rbxassetid://9718162456"] = {name = "Donkey", prices = {["default"] = 2.1, ["Fly"] = 28.8, ["Ride"] = 9.19, ["Fly|Ride"] = 76.76, ["Neon"] = 2.1, ["Neon|Fly"] = 41.99, ["Neon|Ride"] = 11.65, ["Neon|Fly|Ride"] = 59.76, ["Mega"] = 12.99, ["Mega|Fly"] = 37.21, ["Mega|Ride"] = 28.77, ["Mega|Fly|Ride"] = 84}},
    ["rbxassetid://93800993117604"] = {name = "Love Bird", prices = {["default"] = 4.66, ["Fly"] = 52.5, ["Ride"] = 31.4, ["Fly|Ride"] = 157.94, ["Neon"] = 16.01, ["Neon|Fly"] = 389.36, ["Neon|Ride"] = 85.3, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 125.93, ["Mega|Ride"] = 223.86, ["Mega|Fly|Ride"] = 366.19}},
    ["rbxassetid://13665143675"] = {name = "Lion Cub", prices = {["default"] = 247.58, ["Ride"] = 305.94, ["Fly|Ride"] = 359.63, ["Neon"] = 1480.5, ["Neon|Ride"] = 954.03, ["Neon|Fly|Ride"] = 1082.82, ["Mega|Fly|Ride"] = 3281.25}},
    ["rbxassetid://13883284001"] = {name = "Ice Cream Hermit Crab", prices = {["default"] = 74.38, ["Ride"] = 101.4, ["Fly|Ride"] = 7816.57, ["Neon"] = 383.75, ["Neon|Ride"] = 405.07, ["Neon|Fly|Ride"] = 639.59, ["Mega"] = 4263.79, ["Mega|Ride"] = 1705.52, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://8938701212"] = {name = "Woodpecker", prices = {["default"] = 2.1, ["Fly"] = 40.81, ["Ride"] = 11.64, ["Fly|Ride"] = 24.5, ["Neon"] = 16.01, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 59.71, ["Mega|Fly"] = 212.15, ["Mega|Ride"] = 92.35, ["Mega|Fly|Ride"] = 157.77}},
    ["rbxassetid://4800190034"] = {name = "Toucan", prices = {["default"] = 2.1, ["Fly"] = 12.79, ["Ride"] = 12.17, ["Fly|Ride"] = 31.5, ["Neon"] = 4.5, ["Neon|Fly"] = 28.59, ["Neon|Ride"] = 19.2, ["Neon|Fly|Ride"] = 53.23, ["Mega"] = 59.71, ["Mega|Fly"] = 142.86, ["Mega|Ride"] = 93.19, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://15886122789"] = {name = "Deathstalker Scorpion", prices = {["default"] = 2.1, ["Ride"] = 18.31, ["Fly|Ride"] = 98.44, ["Neon"] = 12.42, ["Neon|Fly|Ride"] = 213.21, ["Mega"] = 131.25}},
    ["rbxassetid://12139402705"] = {name = "Sheeeeep", prices = {["default"] = 231.99, ["Ride"] = 258.8, ["Fly|Ride"] = 312.31, ["Neon"] = 2177.55, ["Neon|Ride"] = 1108.59, ["Neon|Fly|Ride"] = 984.38, ["Mega|Fly|Ride"] = 3937.61}},
    ["rbxassetid://7126720389"] = {name = "Hydra", prices = {["default"] = 2.1, ["Fly"] = 16.63, ["Ride"] = 13.96, ["Fly|Ride"] = 27.57, ["Neon"] = 15.58, ["Neon|Fly"] = 156.22, ["Neon|Ride"] = 24.52, ["Neon|Fly|Ride"] = 83.1, ["Mega"] = 264.64, ["Mega|Ride"] = 213.21, ["Mega|Fly|Ride"] = 301.88}},
    ["rbxassetid://17662289865"] = {name = "Punk Pony", prices = {["default"] = 4.24, ["Ride"] = 31.49, ["Fly|Ride"] = 213.21, ["Neon"] = 16.01, ["Neon|Ride"] = 75.7, ["Mega"] = 84, ["Mega|Ride"] = 105.54, ["Mega|Fly|Ride"] = 289.11}},
    ["rbxassetid://84009422958505"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 10.5, ["Ride"] = 16.01, ["Neon"] = 6.98, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 85.24, ["Mega"] = 26.25, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 380.63}},
    ["rbxassetid://9473352533"] = {name = "Space Whale", prices = {["default"] = 10.39, ["Fly"] = 54.6, ["Ride"] = 18.29, ["Fly|Ride"] = 52.5, ["Neon"] = 148.16, ["Neon|Ride"] = 74.82, ["Neon|Fly|Ride"] = 328.12, ["Mega"] = 576.95, ["Mega|Ride"] = 501.38, ["Mega|Fly|Ride"] = 436.41}},
    ["rbxassetid://71528203783155"] = {name = "Pupcake", prices = {["default"] = 40.62, ["Ride"] = 71.29, ["Fly|Ride"] = 169.15, ["Neon"] = 104.9, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 263.55, ["Mega"] = 321.57, ["Mega|Fly"] = 2238.5, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://4440867010"] = {name = "Drake", prices = {["default"] = 21, ["Fly"] = 156.22, ["Ride"] = 33.08, ["Fly|Ride"] = 94.54, ["Neon"] = 90.57, ["Neon|Ride"] = 198.12, ["Neon|Fly|Ride"] = 208.48, ["Mega|Ride"] = 783.12, ["Mega|Fly|Ride"] = 2068.5}},
    ["rbxassetid://9708962205"] = {name = "Parakeet", prices = {["default"] = 2.1, ["Fly"] = 12.71, ["Ride"] = 12.52, ["Fly|Ride"] = 29.98, ["Neon"] = 2.1, ["Neon|Fly"] = 22.91, ["Neon|Ride"] = 15.39, ["Neon|Fly|Ride"] = 46.34, ["Mega"] = 17.05, ["Mega|Ride"] = 38.06, ["Mega|Fly|Ride"] = 72.19}},
    ["rbxassetid://4883302468"] = {name = "Shrew", prices = {["default"] = 196.34, ["Ride"] = 199.5, ["Fly|Ride"] = 242.82, ["Neon"] = 918.49, ["Neon|Ride"] = 786.19, ["Neon|Fly|Ride"] = 924.18, ["Mega|Fly|Ride"] = 2972.82}},
    ["rbxassetid://11507151679"] = {name = "Irish Elk", prices = {["default"] = 7.64, ["Fly"] = 65.63, ["Ride"] = 36.01, ["Fly|Ride"] = 106.61, ["Neon"] = 78.89, ["Neon|Ride"] = 114.07, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 250.51, ["Mega|Ride"] = 305.97, ["Mega|Fly|Ride"] = 387.19}},
    ["rbxassetid://17163957321"] = {name = "Blue Jay", prices = {["default"] = 2.1, ["Fly"] = 21.2, ["Ride"] = 19.69, ["Fly|Ride"] = 59.07, ["Neon"] = 7.88, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 71.44, ["Mega"] = 61.69, ["Mega|Fly"] = 111.57, ["Mega|Ride"] = 48.98, ["Mega|Fly|Ride"] = 153.92}},
    ["rbxassetid://8705079225"] = {name = "Abyssinian Cat", prices = {["default"] = 2.1, ["Fly"] = 28.8, ["Ride"] = 15.74, ["Fly|Ride"] = 42.63, ["Neon"] = 2.1, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 20.11, ["Neon|Fly|Ride"] = 96.42, ["Mega"] = 14.44, ["Mega|Fly"] = 127.94, ["Mega|Ride"] = 46.92, ["Mega|Fly|Ride"] = 99.8}},
    ["rbxassetid://17059483392"] = {name = "Velociraptor", prices = {["default"] = 2.1, ["Ride"] = 28.88, ["Fly|Ride"] = 141.91, ["Neon"] = 15.63, ["Neon|Fly|Ride"] = 114.09, ["Mega"] = 170.63, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://16548686870"] = {name = "Hamster", prices = {["default"] = 8.11, ["Fly"] = 15.96, ["Ride"] = 27.57, ["Fly|Ride"] = 43.46, ["Neon"] = 31.84, ["Neon|Ride"] = 58.96, ["Neon|Fly|Ride"] = 94.5, ["Mega"] = 388.01, ["Mega|Ride"] = 249.38, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://13883285383"] = {name = "Castle Hermit Crab", prices = {["default"] = 6.56, ["Ride"] = 39.38, ["Neon"] = 53.64, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 275.63, ["Mega|Ride"] = 185.21, ["Mega|Fly|Ride"] = 311.26}},
    ["rbxassetid://82240382561696"] = {name = "Cocoadile", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Fly"] = 71.44, ["Neon|Ride"] = 20.26, ["Mega"] = 18.38, ["Mega|Ride"] = 57.58, ["Mega|Fly|Ride"] = 153.11}},
    ["rbxassetid://74702714943302"] = {name = "Grave Owl", prices = {["default"] = 6.06, ["Ride"] = 24.75, ["Fly|Ride"] = 95.94, ["Neon"] = 23.47, ["Neon|Fly"] = 102.27, ["Neon|Ride"] = 28.8, ["Neon|Fly|Ride"] = 114.06, ["Mega"] = 118.13, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 254.78}},
    ["rbxassetid://97556530589327"] = {name = "Bison", prices = {["default"] = 2.1, ["Ride"] = 31.49, ["Neon"] = 3.89, ["Neon|Ride"] = 70.46, ["Mega"] = 24.68, ["Mega|Ride"] = 56.66, ["Mega|Fly|Ride"] = 155.7}},
    ["rbxassetid://11694855214"] = {name = "Shetland Pony Dark Brown", prices = {["default"] = 2.1, ["Fly"] = 40, ["Ride"] = 12.68, ["Fly|Ride"] = 44.58, ["Neon"] = 5.25, ["Neon|Ride"] = 20.99, ["Neon|Fly|Ride"] = 106.61, ["Mega"] = 50.01, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 195.57}},
    ["rbxassetid://14398823196"] = {name = "Alpaca", prices = {["default"] = 1050, ["Ride"] = 1042.13, ["Fly|Ride"] = 1453.96, ["Neon|Fly|Ride"] = 3806.25, ["Mega|Fly|Ride"] = 15635.26}},
    ["rbxassetid://5721843716"] = {name = "Pterodactyl", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 13, ["Fly|Ride"] = 26.25, ["Neon"] = 12.18, ["Neon|Ride"] = 28.39, ["Neon|Fly|Ride"] = 70.88, ["Mega"] = 164.07, ["Mega|Ride"] = 213.21, ["Mega|Fly|Ride"] = 149.63}},
    ["rbxassetid://82057257613990"] = {name = "Unicorn Ducky", prices = {["default"] = 2.1, ["Ride"] = 84.23, ["Neon"] = 5.25, ["Neon|Ride"] = 62.97, ["Neon|Fly|Ride"] = 142.86, ["Mega"] = 32.82, ["Mega|Fly"] = 315, ["Mega|Ride"] = 103.55, ["Mega|Fly|Ride"] = 244.13}},
    ["rbxassetid://4708551366"] = {name = "Frog", prices = {["default"] = 9.18, ["Ride"] = 18.38, ["Fly|Ride"] = 39.38, ["Neon"] = 27.72, ["Neon|Ride"] = 37.1, ["Neon|Fly|Ride"] = 87.28, ["Mega"] = 362.44, ["Mega|Ride"] = 227.33, ["Mega|Fly|Ride"] = 280.09}},
    ["rbxassetid://4800189682"] = {name = "Starfish", prices = {["default"] = 2.1, ["Fly"] = 36.26, ["Ride"] = 12.84, ["Fly|Ride"] = 36.26, ["Neon"] = 4.6, ["Neon|Fly"] = 27.12, ["Neon|Ride"] = 17.26, ["Neon|Fly|Ride"] = 54.51, ["Mega"] = 61.68, ["Mega|Ride"] = 78.66, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://16736753854"] = {name = "Candy Cane Snail", prices = {["default"] = 46.66, ["Ride"] = 83.15, ["Fly|Ride"] = 373.04, ["Neon"] = 158.86, ["Neon|Ride"] = 341.25, ["Mega"] = 1060.63, ["Mega|Ride"] = 748.13, ["Mega|Fly|Ride"] = 984.95}},
    ["rbxassetid://10393730410"] = {name = "Orca", prices = {["default"] = 2.1, ["Fly"] = 28.55, ["Ride"] = 14.43, ["Fly|Ride"] = 59.07, ["Neon"] = 3.94, ["Neon|Ride"] = 16.27, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 55.99, ["Mega|Ride"] = 125.78, ["Mega|Fly|Ride"] = 354.38}},
    ["rbxassetid://111642509798043"] = {name = "Toxic Kaijunior", prices = {["default"] = 3.94, ["Fly"] = 73.41, ["Ride"] = 16.49, ["Fly|Ride"] = 131.25, ["Neon"] = 25.41, ["Neon|Fly"] = 46.65, ["Neon|Ride"] = 37.32, ["Neon|Fly|Ride"] = 122.58, ["Mega"] = 105, ["Mega|Ride"] = 156.66, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://14146181621"] = {name = "Tawny Frogmouth", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 131.24, ["Fly|Ride"] = 65.85, ["Neon"] = 3.94, ["Neon|Fly"] = 62.97, ["Mega"] = 85.25}},
    ["rbxassetid://9474010501"] = {name = "Ribbon Seal", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 19.69, ["Neon"] = 2.63, ["Neon|Ride"] = 19.57, ["Neon|Fly|Ride"] = 90.46, ["Mega"] = 22.32, ["Mega|Fly"] = 426.39, ["Mega|Ride"] = 59.71, ["Mega|Fly|Ride"] = 171.94}},
    ["rbxassetid://6776872152"] = {name = "Red Squirrel", prices = {["default"] = 14.36, ["Fly"] = 14.43, ["Ride"] = 22.32, ["Fly|Ride"] = 31.65, ["Neon|Ride"] = 118.92, ["Neon|Fly|Ride"] = 131.73, ["Mega|Ride"] = 527.66, ["Mega|Fly|Ride"] = 417.64}},
    ["rbxassetid://84140820920420"] = {name = "Siamese Cat", prices = {["default"] = 775.69, ["Ride"] = 766.5, ["Fly|Ride"] = 1019.54, ["Neon"] = 1904.44, ["Neon|Ride"] = 1764, ["Neon|Fly|Ride"] = 1903.13, ["Mega"] = 5861.64, ["Mega|Fly|Ride"] = 4725}},
    ["rbxassetid://3181727773"] = {name = "Bunny", prices = {["default"] = 2.1, ["Fly"] = 21.17, ["Ride"] = 11.68, ["Fly|Ride"] = 142.86, ["Neon"] = 3.63, ["Neon|Fly"] = 28.8, ["Neon|Ride"] = 16.31, ["Neon|Fly|Ride"] = 54.38, ["Mega"] = 65.63, ["Mega|Ride"] = 41.42, ["Mega|Fly|Ride"] = 105.56}},
    ["rbxassetid://17120012859"] = {name = "Praying Mantis", prices = {["default"] = 5.25, ["Fly"] = 19.69, ["Ride"] = 13.13, ["Fly|Ride"] = 116.82, ["Neon"] = 28.74, ["Neon|Ride"] = 125.99, ["Neon|Fly|Ride"] = 169.51, ["Mega"] = 144.38, ["Mega|Ride"] = 195.44, ["Mega|Fly|Ride"] = 353.91}},
    ["rbxassetid://4440866528"] = {name = "Turkey", prices = {["default"] = 48.55, ["Fly"] = 127.39, ["Ride"] = 74.82, ["Fly|Ride"] = 156.08, ["Neon"] = 466.3, ["Neon|Ride"] = 307.13, ["Neon|Fly|Ride"] = 367.5, ["Mega"] = 2953.91, ["Mega|Fly|Ride"] = 1349.5}},
    ["rbxassetid://9287841987"] = {name = "Black Springer Spaniel", prices = {["default"] = 31.46, ["Ride"] = 44.61, ["Fly|Ride"] = 102.38, ["Neon"] = 142.86, ["Neon|Ride"] = 159.91, ["Neon|Fly|Ride"] = 711, ["Mega"] = 638.51, ["Mega|Ride"] = 715.76, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://87613898139280"] = {name = "Ranger Beaver", prices = {["default"] = 11.48, ["Ride"] = 28.77, ["Fly|Ride"] = 212.19, ["Neon"] = 65.63, ["Neon|Ride"] = 47.25, ["Neon|Fly|Ride"] = 142.25, ["Mega"] = 341.12, ["Mega|Ride"] = 367.4, ["Mega|Fly|Ride"] = 439.19}},
    ["rbxassetid://88389663444803"] = {name = "Mirai Moth", prices = {["default"] = 57.66, ["Fly"] = 114.02, ["Ride"] = 91.68, ["Neon"] = 65.63, ["Neon|Ride"] = 357.89, ["Neon|Fly|Ride"] = 463.32, ["Mega"] = 306.48, ["Mega|Ride"] = 357.89, ["Mega|Fly|Ride"] = 532.23}},
    ["rbxassetid://128469688002747"] = {name = "Moonlight Moth", prices = {["default"] = 38.07, ["Neon"] = 177.85, ["Neon|Ride"] = 284.45, ["Neon|Fly|Ride"] = 525, ["Mega"] = 652.98, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 733.62}},
    ["rbxassetid://13936753561"] = {name = "Dylan", prices = {["default"] = 18.66}},
    ["rbxassetid://10606175827"] = {name = "Koi Carp", prices = {["default"] = 4.31, ["Ride"] = 16.35, ["Neon"] = 40.27, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 36.15, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 210, ["Mega|Ride"] = 195.08, ["Mega|Fly|Ride"] = 236.78}},
    ["rbxassetid://84529929751558"] = {name = "Old King Coal", prices = {["default"] = 2.1, ["Neon"] = 31.85, ["Mega"] = 424.26}},
    ["rbxassetid://11706110842"] = {name = "Snowball Pet", prices = {["default"] = 46.78, ["Fly"] = 106.6, ["Ride"] = 52.43, ["Fly|Ride"] = 111.57, ["Neon"] = 229.69, ["Neon|Ride"] = 236.04, ["Neon|Fly|Ride"] = 262.5, ["Mega|Ride"] = 582.75, ["Mega|Fly|Ride"] = 603.17}},
    ["rbxassetid://6404812664"] = {name = "Ladybug", prices = {["default"] = 2.1, ["Fly"] = 15.53, ["Ride"] = 14.2, ["Fly|Ride"] = 33.24, ["Neon"] = 14.99, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 24.94, ["Neon|Fly|Ride"] = 78.11, ["Mega"] = 142.86, ["Mega|Ride"] = 140.72, ["Mega|Fly|Ride"] = 223.02}},
    ["rbxassetid://95046891836017"] = {name = "Clover Cow", prices = {["default"] = 3.94, ["Ride"] = 23.61, ["Fly|Ride"] = 83.94, ["Neon"] = 14.25, ["Neon|Fly"] = 2331.41, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 122.59, ["Mega"] = 109.59, ["Mega|Ride"] = 145.69, ["Mega|Fly|Ride"] = 243.5}},
    ["rbxassetid://123759251940984"] = {name = "Oakee Knight", prices = {["default"] = 2.1, ["Neon"] = 3.71, ["Neon|Ride"] = 42.66, ["Mega"] = 31.46, ["Mega|Ride"] = 156.22}},
    ["rbxassetid://9287842106"] = {name = "Brown Springer Spaniel", prices = {["default"] = 34.7, ["Fly"] = 148.32, ["Ride"] = 39.38, ["Fly|Ride"] = 106.46, ["Neon"] = 105, ["Neon|Ride"] = 185.69, ["Neon|Fly|Ride"] = 356.04, ["Mega|Ride"] = 503.14, ["Mega|Fly|Ride"] = 577.5}},
    ["rbxassetid://83890934284839"] = {name = "Zeopod", prices = {["default"] = 2.1, ["Ride"] = 28.82, ["Fly|Ride"] = 71.44, ["Neon"] = 5.25, ["Neon|Fly"] = 145.69, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 223.13, ["Mega"] = 84}},
    ["rbxassetid://107096792267421"] = {name = "General Sheepdog", prices = {["default"] = 4.86, ["Ride"] = 262.5, ["Neon"] = 62.99, ["Neon|Ride"] = 144.38, ["Neon|Fly|Ride"] = 298.48, ["Mega"] = 262.24, ["Mega|Ride"] = 248.07, ["Mega|Fly|Ride"] = 929.52}},
    ["rbxassetid://5721844511"] = {name = "Woolly Mammoth", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 15.74, ["Fly|Ride"] = 59.07, ["Neon"] = 10.43, ["Neon|Ride"] = 33.06, ["Neon|Fly|Ride"] = 59.07, ["Mega|Ride"] = 164.73, ["Mega|Fly|Ride"] = 233.16}},
    ["rbxassetid://8143039445"] = {name = "Summer Walrus", prices = {["default"] = 3.86, ["Fly"] = 52.5, ["Ride"] = 21.31, ["Neon"] = 91.88, ["Neon|Ride"] = 127.94, ["Mega"] = 288.75, ["Mega|Ride"] = 327.26, ["Mega|Fly|Ride"] = 421.98}},
    ["rbxassetid://136696735147963"] = {name = "Chilling Spider", prices = {["default"] = 2.1, ["Ride"] = 32.82, ["Neon"] = 18.36, ["Neon|Ride"] = 109.59, ["Neon|Fly|Ride"] = 213.21, ["Mega"] = 196.88, ["Mega|Ride"] = 261.19, ["Mega|Fly|Ride"] = 314.47}},
    ["rbxassetid://133768672320906"] = {name = "Catte", prices = {["default"] = 31.58, ["Ride"] = 203.44, ["Neon"] = 145.69, ["Neon|Ride"] = 368.33, ["Mega"] = 699.44, ["Mega|Ride"] = 995.6, ["Mega|Fly|Ride"] = 735}},
    ["rbxassetid://12139319231"] = {name = "Feesh", prices = {["default"] = 16.67, ["Ride"] = 38.96, ["Neon"] = 39.38, ["Neon|Ride"] = 590.63, ["Mega"] = 301.82, ["Mega|Ride"] = 769.13}},
    ["rbxassetid://13685039170"] = {name = "Lobster", prices = {["default"] = 4.86, ["Ride"] = 105, ["Neon"] = 22.29, ["Neon|Ride"] = 393.75, ["Mega"] = 408.19, ["Mega|Ride"] = 424.27, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://87668315398037"] = {name = "Mecha R4BBIT", prices = {["default"] = 13.53, ["Ride"] = 105, ["Fly|Ride"] = 262.5, ["Neon"] = 131.25, ["Neon|Ride"] = 852.77, ["Mega"] = 426.23, ["Mega|Ride"] = 527.66, ["Mega|Fly|Ride"] = 583.09}},
    ["rbxassetid://120262676323297"] = {name = "Kelp Hunter", prices = {["default"] = 3.94, ["Ride"] = 127.94, ["Neon"] = 46.65, ["Mega"] = 711, ["Mega|Fly|Ride"] = 569.22}},
    ["rbxassetid://12403864254"] = {name = "Gorilla", prices = {["default"] = 2.1, ["Fly"] = 22.95, ["Ride"] = 14.44, ["Fly|Ride"] = 58.17, ["Neon"] = 6.41, ["Neon|Fly"] = 52.5, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 55.12, ["Mega"] = 28.88, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 147.12}},
    ["rbxassetid://124908510040897"] = {name = "Mistletroll", prices = {["default"] = 2.1, ["Ride"] = 14.44, ["Neon"] = 15.72, ["Neon|Fly"] = 466.3, ["Neon|Ride"] = 110.15, ["Neon|Fly|Ride"] = 205.09, ["Mega"] = 156.22, ["Mega|Ride"] = 189.76, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://11189235896"] = {name = "Persian Cat", prices = {["default"] = 2.1, ["Fly"] = 27.57, ["Ride"] = 17.05, ["Fly|Ride"] = 44.56, ["Neon"] = 4.24, ["Neon|Fly"] = 33.06, ["Neon|Ride"] = 24.94, ["Neon|Fly|Ride"] = 64.56, ["Mega"] = 34.42, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 142.86}},
    ["rbxassetid://14457148635"] = {name = "Magma Snail", prices = {["default"] = 2.1, ["Fly"] = 59.07, ["Ride"] = 23.04, ["Fly|Ride"] = 118.13, ["Neon"] = 15.74, ["Neon|Ride"] = 121.53, ["Neon|Fly|Ride"] = 142.86, ["Mega"] = 359.85, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://11694853423"] = {name = "Shetland Pony White", prices = {["default"] = 5.1, ["Ride"] = 19.69, ["Fly|Ride"] = 142.85, ["Neon"] = 36.25, ["Neon|Ride"] = 135.39, ["Neon|Fly|Ride"] = 243.06, ["Mega"] = 426.39, ["Mega|Fly|Ride"] = 932.57}},
    ["rbxassetid://4621220568"] = {name = "Rat", prices = {["default"] = 6.56, ["Fly"] = 11.82, ["Ride"] = 22.31, ["Fly|Ride"] = 45.93, ["Neon"] = 16.47, ["Neon|Fly"] = 105.69, ["Neon|Ride"] = 28.61, ["Neon|Fly|Ride"] = 57.54, ["Mega"] = 185.07, ["Mega|Ride"] = 220.02, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://8938702150"] = {name = "Pine Marten", prices = {["default"] = 2.1, ["Fly"] = 33.71, ["Ride"] = 18.36, ["Fly|Ride"] = 59.36, ["Neon"] = 7.88, ["Neon|Ride"] = 79.96, ["Mega"] = 107.94, ["Mega|Fly|Ride"] = 497.81}},
    ["rbxassetid://120359009390464"] = {name = "Turtle Doves", prices = {["default"] = 7.77, ["Fly"] = 131.24, ["Ride"] = 24.15, ["Neon"] = 12.48, ["Neon|Fly"] = 41.99, ["Neon|Ride"] = 54.38, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 97.78, ["Mega|Ride"] = 190.19, ["Mega|Fly|Ride"] = 295.32}},
    ["rbxassetid://71032455578324"] = {name = "Chihuahua", prices = {["default"] = 9.19, ["Ride"] = 60.38, ["Fly|Ride"] = 281.43, ["Neon"] = 52.47, ["Neon|Ride"] = 186.54, ["Neon|Fly|Ride"] = 387.18, ["Mega"] = 350.25, ["Mega|Ride"] = 451.15, ["Mega|Fly|Ride"] = 455.63}},
    ["rbxassetid://11505487641"] = {name = "Ram", prices = {["default"] = 52.33, ["Fly"] = 100.22, ["Ride"] = 84.96, ["Fly|Ride"] = 127.94, ["Neon"] = 185.07, ["Neon|Ride"] = 231, ["Neon|Fly|Ride"] = 311.26, ["Mega"] = 959.6, ["Mega|Ride"] = 1009.46, ["Mega|Fly|Ride"] = 914.82}},
    ["rbxassetid://117821626163847"] = {name = "Chanekeh", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 2.1, ["Neon|Ride"] = 28.8, ["Mega"] = 15.75, ["Mega|Fly"] = 85.3, ["Mega|Ride"] = 36.75, ["Mega|Fly|Ride"] = 99.75}},
    ["rbxassetid://14266737982"] = {name = "Cassowary", prices = {["default"] = 14.44, ["Ride"] = 131.25, ["Neon"] = 85.3, ["Mega"] = 312.38, ["Mega|Ride"] = 466.3, ["Mega|Fly|Ride"] = 852.77}},
    ["rbxassetid://13693650831"] = {name = "Leopard Shark", prices = {["default"] = 37.21, ["Ride"] = 46.65, ["Fly|Ride"] = 1043.57, ["Neon"] = 210, ["Neon|Ride"] = 279.79, ["Neon|Fly|Ride"] = 626.79, ["Mega|Ride"] = 1264.73, ["Mega|Fly|Ride"] = 1251.43}},
    ["rbxassetid://100909868233186"] = {name = "Kappakid", prices = {["default"] = 7.88, ["Fly"] = 190.32, ["Ride"] = 23.63, ["Fly|Ride"] = 93.18, ["Neon"] = 15.99, ["Neon|Ride"] = 135.71, ["Neon|Fly|Ride"] = 142.85, ["Mega"] = 156.19, ["Mega|Ride"] = 217.67, ["Mega|Fly|Ride"] = 284.62}},
    ["rbxassetid://127061844219486"] = {name = "Patchy Bear", prices = {["default"] = 2.1, ["Fly"] = 157.5, ["Ride"] = 18.38, ["Fly|Ride"] = 79.19, ["Neon"] = 2.1, ["Neon|Ride"] = 23.63, ["Mega"] = 15.74, ["Mega|Ride"] = 39.35, ["Mega|Fly|Ride"] = 122.07}},
    ["rbxassetid://6998402749"] = {name = "Merhorse", prices = {["default"] = 2.1, ["Fly"] = 19.66, ["Ride"] = 14.15, ["Fly|Ride"] = 37.73, ["Neon"] = 6.56, ["Neon|Fly"] = 74.62, ["Neon|Ride"] = 23.24, ["Neon|Fly|Ride"] = 57.26, ["Mega"] = 259.91, ["Mega|Fly"] = 213.21, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 211.03}},
    ["rbxassetid://3181727196"] = {name = "Beaver", prices = {["default"] = 2.1, ["Fly"] = 16.79, ["Ride"] = 16.89, ["Fly|Ride"] = 48.57, ["Neon"] = 2.1, ["Neon|Fly"] = 78.12, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 86.6, ["Mega"] = 17.07, ["Mega|Ride"] = 69.55, ["Mega|Fly|Ride"] = 109.57}},
    ["rbxassetid://10377935981"] = {name = "Badger", prices = {["default"] = 2.1, ["Ride"] = 14.44, ["Fly|Ride"] = 92.76, ["Neon"] = 3.68, ["Neon|Fly"] = 56.9, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 105.54, ["Mega"] = 24.91, ["Mega|Fly"] = 168, ["Mega|Ride"] = 49.76, ["Mega|Fly|Ride"] = 168.19}},
    ["rbxassetid://118143096743818"] = {name = "Granny Wolf", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 2.1, ["Neon|Ride"] = 42.66, ["Neon|Fly|Ride"] = 63.97, ["Mega"] = 21, ["Mega|Fly|Ride"] = 309.75}},
    ["rbxassetid://18819382634"] = {name = "Singularity Beetle", prices = {["default"] = 5.28, ["Ride"] = 157.5, ["Fly|Ride"] = 362.44, ["Neon"] = 31.49, ["Neon|Ride"] = 40.43, ["Neon|Fly|Ride"] = 639.59, ["Mega"] = 157.5, ["Mega|Ride"] = 213.19, ["Mega|Fly|Ride"] = 915.48}},
    ["rbxassetid://13664716167"] = {name = "Ostrich", prices = {["default"] = 6.55, ["Ride"] = 37.32, ["Fly|Ride"] = 70.38, ["Neon"] = 56.76, ["Neon|Fly"] = 76.76, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 212.15, ["Mega"] = 470.1, ["Mega|Ride"] = 479.69, ["Mega|Fly|Ride"] = 364.88}},
    ["rbxassetid://3710822879"] = {name = "Penguin", prices = {["default"] = 5.39, ["Fly"] = 17.05, ["Ride"] = 14.44, ["Fly|Ride"] = 40.47, ["Neon"] = 32.82, ["Neon|Fly"] = 105.77, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 65.62, ["Mega|Ride"] = 305.76, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://12778628745"] = {name = "Chef Gorilla", prices = {["default"] = 66.75, ["Fly|Ride"] = 196.87, ["Neon"] = 212.63, ["Neon|Ride"] = 531.92, ["Mega"] = 1336.71, ["Mega|Ride"] = 1120.31, ["Mega|Fly|Ride"] = 1447.56}},
    ["rbxassetid://138841259551372"] = {name = "Vermilion Butterfly", prices = {["default"] = 11.79, ["Ride"] = 41.97, ["Fly|Ride"] = 65.63, ["Neon"] = 49.83, ["Neon|Fly"] = 127.94, ["Mega"] = 571.7, ["Mega|Fly"] = 654.5, ["Mega|Ride"] = 572.92}},
    ["rbxassetid://3181727125"] = {name = "Snow Puma", prices = {["default"] = 2.1, ["Fly"] = 16, ["Ride"] = 12.64, ["Fly|Ride"] = 46.92, ["Neon"] = 2.1, ["Neon|Fly"] = 42.61, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 45.57, ["Mega"] = 28.8, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://3181728160"] = {name = "Shiba Inu", prices = {["default"] = 2.1, ["Fly"] = 11.82, ["Ride"] = 14.43, ["Fly|Ride"] = 30.55, ["Neon"] = 2.63, ["Neon|Fly"] = 20.25, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 31.17, ["Mega"] = 31.98, ["Mega|Ride"] = 52.41, ["Mega|Fly|Ride"] = 78.75}},
    ["rbxassetid://3261465893"] = {name = "Blue Dog", prices = {["default"] = 397.69, ["Ride"] = 484.05, ["Fly|Ride"] = 420, ["Neon|Fly|Ride"] = 1760.96, ["Mega|Fly|Ride"] = 6964.89}},
    ["rbxassetid://15504846154"] = {name = "Eggnog Hare", prices = {["default"] = 10.49, ["Ride"] = 87.93, ["Fly|Ride"] = 131.25, ["Neon"] = 69.96, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 284.62, ["Mega"] = 505.21, ["Mega|Ride"] = 318.73, ["Mega|Fly|Ride"] = 852.77}},
    ["rbxassetid://4708551244"] = {name = "Dingo", prices = {["default"] = 2.1, ["Fly"] = 15.89, ["Ride"] = 15.74, ["Fly|Ride"] = 47.11, ["Neon"] = 2.1, ["Neon|Ride"] = 15.54, ["Neon|Fly|Ride"] = 32.11, ["Mega"] = 26.87, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 103.69}},
    ["rbxassetid://140434791311540"] = {name = "French Bulldog", prices = {["default"] = 65.63, ["Ride"] = 117.5, ["Fly|Ride"] = 181.94, ["Neon"] = 204.75, ["Neon|Ride"] = 259.8, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 848.66, ["Mega|Ride"] = 649.69, ["Mega|Fly|Ride"] = 1052.65}},
    ["rbxassetid://5067924710"] = {name = "Monkey", prices = {["default"] = 2.1, ["Fly"] = 16.94, ["Ride"] = 13.34, ["Fly|Ride"] = 44.61, ["Neon"] = 8.38, ["Neon|Fly"] = 69.57, ["Neon|Ride"] = 23.37, ["Neon|Fly|Ride"] = 78.89, ["Mega"] = 66.12, ["Mega|Fly"] = 142.87, ["Mega|Ride"] = 102.59, ["Mega|Fly|Ride"] = 165.38}},
    ["rbxassetid://73677246948616"] = {name = "Black Tiger", prices = {["default"] = 2.1, ["Fly"] = 42.66, ["Ride"] = 35.35, ["Fly|Ride"] = 156.22, ["Neon"] = 2.52, ["Neon|Ride"] = 17, ["Neon|Fly|Ride"] = 55.44, ["Mega"] = 12.74, ["Mega|Ride"] = 35.44, ["Mega|Fly|Ride"] = 237.71}},
    ["rbxassetid://17662893972"] = {name = "Pretty Pony", prices = {["default"] = 52.5, ["Fly"] = 144.24, ["Ride"] = 71.44, ["Neon"] = 157.5, ["Neon|Fly"] = 459.44, ["Neon|Ride"] = 144.98, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 637.45, ["Mega|Ride"] = 631.04, ["Mega|Fly|Ride"] = 716.63}},
    ["rbxassetid://16722908853"] = {name = "Dotted Eggy", prices = {["default"] = 2.1, ["Ride"] = 42.45, ["Neon"] = 6.02, ["Neon|Ride"] = 55.44, ["Neon|Fly|Ride"] = 142.86, ["Mega"] = 56.58, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://3409443896"] = {name = "Wild Boar", prices = {["default"] = 26.98, ["Fly"] = 106.61, ["Ride"] = 52.5, ["Fly|Ride"] = 208.57, ["Neon"] = 142.87, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 284.62, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 895.4}},
    ["rbxassetid://12432807176"] = {name = "Possum", prices = {["default"] = 2.1, ["Ride"] = 45.85, ["Neon"] = 26.24, ["Neon|Ride"] = 32.82, ["Mega"] = 104.9, ["Mega|Ride"] = 380.63, ["Mega|Fly|Ride"] = 393.1}},
    ["rbxassetid://94550121082603"] = {name = "Lionfish", prices = {["default"] = 2.1, ["Fly"] = 71.44, ["Ride"] = 71.44, ["Neon"] = 11.48, ["Neon|Ride"] = 39.31, ["Neon|Fly|Ride"] = 406.88, ["Mega"] = 98.44, ["Mega|Ride"] = 185.5, ["Mega|Fly|Ride"] = 519.75}},
    ["rbxassetid://15096097714"] = {name = "Evil Rock", prices = {["default"] = 11.65, ["Fly"] = 57.58, ["Ride"] = 141.99, ["Fly|Ride"] = 78.75, ["Neon"] = 399.04, ["Mega"] = 2046.62, ["Mega|Ride"] = 2607.94, ["Mega|Fly|Ride"] = 1279.15}},
    ["rbxassetid://117664495619345"] = {name = "Fire Foal", prices = {["default"] = 2.1, ["Fly"] = 99.01, ["Ride"] = 19.67, ["Fly|Ride"] = 242.49, ["Neon"] = 3.82, ["Neon|Ride"] = 23.62, ["Neon|Fly|Ride"] = 100.21, ["Mega"] = 26.96, ["Mega|Ride"] = 73.5, ["Mega|Fly|Ride"] = 304.5}},
    ["rbxassetid://8938701683"] = {name = "Red Cardinal", prices = {["default"] = 2.1, ["Fly"] = 17.51, ["Ride"] = 14.25, ["Fly|Ride"] = 39.38, ["Neon"] = 6.69, ["Neon|Ride"] = 18.23, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 226, ["Mega|Ride"] = 213.21, ["Mega|Fly|Ride"] = 284.62}},
    ["rbxassetid://12489700965"] = {name = "Tarsier", prices = {["default"] = 9.18, ["Ride"] = 141.74, ["Neon"] = 37.27, ["Neon|Ride"] = 108.89, ["Neon|Fly|Ride"] = 231, ["Mega"] = 324.65, ["Mega|Ride"] = 260.56, ["Mega|Fly|Ride"] = 442.38}},
    ["rbxassetid://11765322595"] = {name = "Gingerbread Reindeer", prices = {["default"] = 24.34, ["Fly"] = 93.28, ["Ride"] = 39.38, ["Fly|Ride"] = 160.02, ["Neon"] = 115.96, ["Neon|Ride"] = 170.56, ["Neon|Fly|Ride"] = 236.25, ["Mega"] = 497.28, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://16382424275"] = {name = "Nautilus", prices = {["default"] = 26.01, ["Fly"] = 52.5, ["Ride"] = 32.82, ["Fly|Ride"] = 53.31, ["Neon"] = 71.44, ["Neon|Ride"] = 100.22, ["Neon|Fly|Ride"] = 116.59, ["Mega"] = 389.82, ["Mega|Ride"] = 254.78, ["Mega|Fly|Ride"] = 302.79}},
    ["rbxassetid://93997399823425"] = {name = "Chocolate Dutch Guinea Pig", prices = {["default"] = 59.07, ["Fly"] = 118.13, ["Ride"] = 102.38, ["Fly|Ride"] = 330.45, ["Neon"] = 262.5, ["Neon|Fly"] = 411.97, ["Neon|Ride"] = 303.85, ["Neon|Fly|Ride"] = 380.63, ["Mega"] = 1351.88, ["Mega|Ride"] = 1126.28, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://75866760046580"] = {name = "Skelebat", prices = {["default"] = 6.41, ["Ride"] = 17.04, ["Fly|Ride"] = 262.5, ["Neon"] = 29.92, ["Neon|Ride"] = 63.97, ["Neon|Fly|Ride"] = 319.8, ["Mega"] = 93.19, ["Mega|Ride"] = 138.53, ["Mega|Fly|Ride"] = 212.15}},
    ["rbxassetid://111661922676557"] = {name = "Momma Moose", prices = {["default"] = 4.6, ["Ride"] = 16.01, ["Fly|Ride"] = 118.13, ["Neon"] = 15.86, ["Neon|Ride"] = 54.32, ["Neon|Fly|Ride"] = 142.86, ["Mega"] = 132.9, ["Mega|Fly"] = 284.62, ["Mega|Ride"] = 157.5}},
    ["rbxassetid://17059860310"] = {name = "Elasmosaurus", prices = {["default"] = 6.35, ["Fly"] = 86.27, ["Ride"] = 32.8, ["Fly|Ride"] = 157.5, ["Neon"] = 98.44, ["Neon|Ride"] = 86.63, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 305.94, ["Mega|Ride"] = 398.68, ["Mega|Fly|Ride"] = 380.63}},
    ["rbxassetid://10306934599"] = {name = "Camel", prices = {["default"] = 2.1, ["Fly"] = 15.73, ["Ride"] = 12.48, ["Fly|Ride"] = 34.99, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 10.6, ["Neon|Fly|Ride"] = 55.43, ["Mega"] = 13.13, ["Mega|Fly"] = 71.44, ["Mega|Ride"] = 24.53, ["Mega|Fly|Ride"] = 94.49}},
    ["rbxassetid://13104107016"] = {name = "Puffer Fish", prices = {["default"] = 61.6, ["Fly"] = 142.86, ["Ride"] = 106.61, ["Fly|Ride"] = 267.74, ["Neon"] = 247.75, ["Neon|Fly"] = 2416.51, ["Neon|Ride"] = 292.69, ["Neon|Fly|Ride"] = 525, ["Mega"] = 796.27, ["Mega|Ride"] = 785.56, ["Mega|Fly|Ride"] = 949.54}},
    ["rbxassetid://17183022910"] = {name = "Mole", prices = {["default"] = 2.1, ["Fly"] = 21.33, ["Ride"] = 15.75, ["Fly|Ride"] = 89.25, ["Neon"] = 2.1, ["Neon|Ride"] = 43.32, ["Mega"] = 62.42, ["Mega|Fly"] = 114.07, ["Mega|Ride"] = 61.79, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://5721844051"] = {name = "Stegosaurus", prices = {["default"] = 2.1, ["Fly"] = 28.23, ["Ride"] = 15.08, ["Fly|Ride"] = 132.3, ["Neon"] = 9.32, ["Neon|Ride"] = 68.23, ["Neon|Fly|Ride"] = 142.77, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 419.9}},
    ["rbxassetid://114921997566126"] = {name = "S'mores Raccoon", prices = {["default"] = 69.57, ["Ride"] = 122.33, ["Neon"] = 223.13, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 498.75, ["Mega"] = 840, ["Mega|Ride"] = 754.69, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://93038040448121"] = {name = "Nurse Shark", prices = {["default"] = 2.1, ["Ride"] = 27.4, ["Neon"] = 8.55, ["Neon|Ride"] = 41.99, ["Mega"] = 25.97, ["Mega|Ride"] = 62.97, ["Mega|Fly|Ride"] = 238.06}},
    ["rbxassetid://13936750528"] = {name = "River", prices = {["default"] = 5.08}},
    ["rbxassetid://103142927308458"] = {name = "Black-Footed Ferret", prices = {["default"] = 2.1, ["Ride"] = 32.81, ["Fly|Ride"] = 52.5, ["Neon"] = 3.93, ["Neon|Ride"] = 34.99, ["Neon|Fly|Ride"] = 142.86, ["Mega"] = 44.07, ["Mega|Ride"] = 106.83, ["Mega|Fly|Ride"] = 206.74}},
    ["rbxassetid://3199974219"] = {name = "Pet Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13803784751"] = {name = "Happy Clam", prices = {["default"] = 99.75, ["Ride"] = 198.28, ["Fly|Ride"] = 212.15, ["Neon"] = 504, ["Neon|Ride"] = 524.99, ["Neon|Fly|Ride"] = 735, ["Mega|Ride"] = 2128.88, ["Mega|Fly|Ride"] = 2290.38}},
    ["rbxassetid://13665210525"] = {name = "Warthog", prices = {["default"] = 2.52, ["Ride"] = 18.38, ["Neon"] = 17.26, ["Neon|Ride"] = 61.69, ["Mega"] = 114.59, ["Mega|Ride"] = 79.95, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://18515939072"] = {name = "Black Marlin", prices = {["default"] = 2.1, ["Neon"] = 3.92, ["Neon|Fly"] = 21, ["Neon|Ride"] = 23.46, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 32.45, ["Mega|Ride"] = 77.42, ["Mega|Fly|Ride"] = 255.85}},
    ["rbxassetid://16075008092"] = {name = "Fanghorn Tortoise", prices = {["default"] = 2.88, ["Fly"] = 131.24, ["Ride"] = 35.43, ["Neon"] = 36.26, ["Neon|Ride"] = 57.58, ["Neon|Fly|Ride"] = 85.32, ["Mega"] = 353.91, ["Mega|Ride"] = 253.71, ["Mega|Fly|Ride"] = 549.62}},
    ["rbxassetid://8566684181"] = {name = "Giant Black Scarab", prices = {["default"] = 9.11, ["Fly"] = 74.21, ["Ride"] = 24.68, ["Fly|Ride"] = 39.38, ["Neon"] = 85.3, ["Neon|Ride"] = 233.16, ["Neon|Fly|Ride"] = 253.71, ["Mega"] = 455.44, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 382.69}},
    ["rbxassetid://118691035196137"] = {name = "Shiver Wolf", prices = {["default"] = 15.75, ["Ride"] = 64.97, ["Fly|Ride"] = 104.95, ["Neon"] = 71.54, ["Neon|Ride"] = 154.4, ["Neon|Fly|Ride"] = 343.88, ["Mega"] = 434.91, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://3743735223"] = {name = "Brown Bear", prices = {["default"] = 108.29, ["Fly"] = 207.78, ["Ride"] = 155.73, ["Fly|Ride"] = 223.86, ["Neon"] = 434.76, ["Neon|Ride"] = 577.77, ["Neon|Fly|Ride"] = 459.38, ["Mega|Fly|Ride"] = 2331.41}},
    ["rbxassetid://3934251801"] = {name = "Sloth", prices = {["default"] = 5.6, ["Fly"] = 14.15, ["Ride"] = 14.44, ["Fly|Ride"] = 36.53, ["Neon"] = 30.33, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 55, ["Mega|Ride"] = 384.27, ["Mega|Fly|Ride"] = 250.98}},
    ["rbxassetid://12139338880"] = {name = "Frogspawn", prices = {["default"] = 3.93, ["Ride"] = 21, ["Neon"] = 11.39, ["Neon|Ride"] = 39.29, ["Neon|Fly|Ride"] = 192.95, ["Mega"] = 146.99, ["Mega|Ride"] = 71.44, ["Mega|Fly|Ride"] = 235.4}},
    ["rbxassetid://8070926551"] = {name = "Snow Leopard", prices = {["default"] = 9.19, ["Fly"] = 233.16, ["Ride"] = 38.96, ["Fly|Ride"] = 139.9, ["Neon"] = 78.64, ["Neon|Ride"] = 87.94, ["Neon|Fly|Ride"] = 276.09, ["Mega"] = 434.44, ["Mega|Ride"] = 446.25, ["Mega|Fly|Ride"] = 813.75}},
    ["rbxassetid://76712147705770"] = {name = "Tuxedo Cat", prices = {["default"] = 31.4, ["Fly"] = 71.44, ["Ride"] = 51.18, ["Fly|Ride"] = 124.69, ["Neon"] = 137.82, ["Neon|Ride"] = 183.65, ["Neon|Fly|Ride"] = 292.69, ["Mega"] = 911.39, ["Mega|Ride"] = 742.88, ["Mega|Fly|Ride"] = 771.75}},
    ["rbxassetid://15685468962"] = {name = "Tasmanian Devil", prices = {["default"] = 12.86, ["Fly"] = 65.63, ["Ride"] = 73.84, ["Neon"] = 65.63, ["Neon|Ride"] = 208.92, ["Mega"] = 420, ["Mega|Ride"] = 406.88, ["Mega|Fly|Ride"] = 479.69}},
    ["rbxassetid://123288277753363"] = {name = "Tri-horned Treehopper", prices = {["default"] = 142.86, ["Ride"] = 255.85, ["Fly|Ride"] = 459.38, ["Neon"] = 1421.99, ["Neon|Ride"] = 1137.38, ["Neon|Fly|Ride"] = 1279.15, ["Mega|Fly|Ride"] = 5685.75}},
    ["rbxassetid://6060987821"] = {name = "Yeti", prices = {["default"] = 23.63, ["Fly"] = 142.86, ["Ride"] = 36.75, ["Fly|Ride"] = 63.97, ["Neon"] = 156.08, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 210, ["Mega"] = 1181.25, ["Mega|Ride"] = 702.48, ["Mega|Fly|Ride"] = 728.47}},
    ["rbxassetid://9549841158"] = {name = "Zebra", prices = {["default"] = 2.1, ["Fly"] = 16.15, ["Ride"] = 12.47, ["Fly|Ride"] = 31.97, ["Neon"] = 2.1, ["Neon|Ride"] = 11.82, ["Neon|Fly|Ride"] = 49.05, ["Mega"] = 15.75, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 98.24}},
    ["rbxassetid://13883282884"] = {name = "Hermit Crab", prices = {["default"] = 2.1, ["Ride"] = 52.41, ["Neon"] = 15.96, ["Neon|Ride"] = 20.6, ["Neon|Fly|Ride"] = 213.21, ["Mega"] = 39.38, ["Mega|Ride"] = 327.26, ["Mega|Fly|Ride"] = 456.1}},
    ["rbxassetid://92626539723202"] = {name = "Sea Angel", prices = {["default"] = 3.15, ["Ride"] = 65.61, ["Neon"] = 14.9, ["Neon|Ride"] = 77.42, ["Neon|Fly|Ride"] = 710.91, ["Mega"] = 83.98, ["Mega|Fly"] = 554.3, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 342.57}},
    ["rbxassetid://15848329383"] = {name = "Jellyfish", prices = {["default"] = 387.72, ["Fly"] = 393.75, ["Ride"] = 387.72, ["Fly|Ride"] = 506.16, ["Neon"] = 1705.52, ["Neon|Ride"] = 1563.76, ["Neon|Fly|Ride"] = 1696.11, ["Mega|Ride"] = 6395.67, ["Mega|Fly|Ride"] = 5034.75}},
    ["rbxassetid://5721843846"] = {name = "Sabertooth", prices = {["default"] = 2.1, ["Fly"] = 41.37, ["Ride"] = 11.08, ["Fly|Ride"] = 28.77, ["Neon"] = 32.81, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 196.88, ["Mega|Ride"] = 229.69, ["Mega|Fly|Ride"] = 419.67}},
    ["rbxassetid://9475753090"] = {name = "Albatross", prices = {["default"] = 5.25, ["Fly"] = 19.2, ["Ride"] = 14.36, ["Fly|Ride"] = 42.15, ["Neon"] = 19.67, ["Neon|Fly"] = 39.65, ["Neon|Ride"] = 57.58, ["Neon|Fly|Ride"] = 105, ["Mega"] = 307, ["Mega|Fly"] = 320.25, ["Mega|Ride"] = 711, ["Mega|Fly|Ride"] = 309.15}},
    ["rbxassetid://96894173636082"] = {name = "Clementine Owl", prices = {["default"] = 2.63, ["Fly"] = 71.44, ["Ride"] = 18.38, ["Fly|Ride"] = 104.11, ["Neon"] = 11.81, ["Neon|Fly"] = 71.44, ["Neon|Ride"] = 28.58, ["Neon|Fly|Ride"] = 100.22, ["Mega"] = 125.1, ["Mega|Fly"] = 156.22, ["Mega|Ride"] = 142.86, ["Mega|Fly|Ride"] = 144.24}},
    ["rbxassetid://10318105683"] = {name = "Orange Butterfly", prices = {["default"] = 32.81, ["Fly"] = 210, ["Ride"] = 52.5, ["Fly|Ride"] = 105, ["Neon"] = 77.44, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 622.5, ["Mega|Ride"] = 845.25, ["Mega|Fly|Ride"] = 606.38}},
    ["rbxassetid://15937689999"] = {name = "Rattlesnake", prices = {["default"] = 2.1, ["Ride"] = 17.94, ["Fly|Ride"] = 42, ["Neon"] = 5.52, ["Neon|Ride"] = 114.19, ["Neon|Fly|Ride"] = 210, ["Mega"] = 123.66, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 157.77, ["Mega|Fly|Ride"] = 919.42}},
    ["rbxassetid://10971808447"] = {name = "Evil Basilisk", prices = {["default"] = 2.1, ["Fly"] = 22.99, ["Ride"] = 17.51, ["Fly|Ride"] = 91.88, ["Neon"] = 233.16, ["Neon|Ride"] = 127.94, ["Mega"] = 711, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 780.94}},
    ["rbxassetid://99104623628550"] = {name = "Snorgle", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 15.94, ["Fly|Ride"] = 61.69, ["Neon"] = 3.94, ["Neon|Ride"] = 42.98, ["Neon|Fly|Ride"] = 157.46, ["Mega"] = 30.87, ["Mega|Ride"] = 71.43, ["Mega|Fly|Ride"] = 225.35}},
    ["rbxassetid://136705425555561"] = {name = "Emperor Shrimp", prices = {["default"] = 9.19, ["Neon"] = 24.53, ["Neon|Fly|Ride"] = 284.62, ["Mega"] = 164.07}},
    ["rbxassetid://14398819258"] = {name = "Longhorn Cow", prices = {["default"] = 10.49, ["Fly|Ride"] = 142.86, ["Neon"] = 139.92, ["Neon|Ride"] = 59.07, ["Mega"] = 343.83, ["Mega|Fly|Ride"] = 423.94}},
    ["rbxassetid://4708551284"] = {name = "Koala", prices = {["default"] = 7.88, ["Fly"] = 22.88, ["Ride"] = 17.07, ["Fly|Ride"] = 45.94, ["Neon"] = 36.26, ["Neon|Ride"] = 38.22, ["Neon|Fly|Ride"] = 102.35, ["Mega"] = 591.94, ["Mega|Ride"] = 311.05, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://4115249264"] = {name = "Zombie Buffalo", prices = {["default"] = 154.76, ["Fly"] = 216.57, ["Ride"] = 157.5, ["Fly|Ride"] = 274.32, ["Neon"] = 782.42, ["Neon|Fly"] = 894.11, ["Neon|Ride"] = 932.57, ["Neon|Fly|Ride"] = 804.8, ["Mega|Fly|Ride"] = 3127.49}},
    ["rbxassetid://8939633862"] = {name = "Salamander", prices = {["default"] = 2.1, ["Fly"] = 33.06, ["Ride"] = 11.81, ["Fly|Ride"] = 62.51, ["Neon"] = 71.44, ["Neon|Ride"] = 40.81, ["Neon|Fly|Ride"] = 136.76, ["Mega"] = 220.5, ["Mega|Ride"] = 347.3, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://7734902431"] = {name = "Halloween White Mummy Cat", prices = {["default"] = 3.21, ["Fly"] = 45.94, ["Ride"] = 22.17, ["Fly|Ride"] = 57.58, ["Neon"] = 11.05, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 190.32, ["Mega"] = 191.63, ["Mega|Fly"] = 341.12, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 410.82}},
    ["rbxassetid://115869632070663"] = {name = "Snowball Pug", prices = {["default"] = 45.83, ["Ride"] = 85.26, ["Fly|Ride"] = 353.91, ["Neon"] = 102.38, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 343.89, ["Mega"] = 309.75, ["Mega|Ride"] = 343.88, ["Mega|Fly|Ride"] = 469.23}},
    ["rbxassetid://8077189379"] = {name = "Husky", prices = {["default"] = 57.58, ["Fly"] = 72.19, ["Ride"] = 77.42, ["Fly|Ride"] = 153.5, ["Neon"] = 277.15, ["Neon|Ride"] = 298.47, ["Neon|Fly|Ride"] = 393.75, ["Mega|Ride"] = 1132.69, ["Mega|Fly|Ride"] = 1178.63}},
    ["rbxassetid://98003529163435"] = {name = "Maine Coon", prices = {["default"] = 18.35, ["Fly"] = 77.44, ["Ride"] = 59.07, ["Fly|Ride"] = 142.85, ["Neon"] = 46.82, ["Neon|Ride"] = 90.85, ["Neon|Fly|Ride"] = 569.22, ["Mega"] = 221.5, ["Mega|Fly"] = 474.36, ["Mega|Ride"] = 234.71, ["Mega|Fly|Ride"] = 305.82}},
    ["rbxassetid://12488273089"] = {name = "Yellow-lipped Sea Krait", prices = {["default"] = 2.1, ["Fly"] = 26.22, ["Ride"] = 14.94, ["Fly|Ride"] = 33.55, ["Neon"] = 11.82, ["Mega"] = 126, ["Mega|Fly|Ride"] = 251.99}},
    ["rbxassetid://96760582519875"] = {name = "Cozy Mistletroll", prices = {["default"] = 12.48, ["Fly"] = 85.3, ["Ride"] = 57.75, ["Fly|Ride"] = 45.94, ["Neon"] = 45.94, ["Neon|Ride"] = 90.57, ["Neon|Fly|Ride"] = 420, ["Mega"] = 228.38, ["Mega|Fly"] = 525, ["Mega|Ride"] = 252, ["Mega|Fly|Ride"] = 381.89}},
    ["rbxassetid://85229142142232"] = {name = "Bunny Swirl", prices = {["default"] = 59.06, ["Fly"] = 131.25, ["Ride"] = 116.45, ["Fly|Ride"] = 211.98, ["Neon"] = 131.15, ["Neon|Ride"] = 177.01, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 433.13, ["Mega|Ride"] = 422.21, ["Mega|Fly|Ride"] = 602.44}},
    ["rbxassetid://121192022038625"] = {name = "Stygian Owl", prices = {["default"] = 2.1, ["Fly"] = 92.76, ["Neon"] = 7.4, ["Neon|Fly"] = 199.35, ["Neon|Ride"] = 93.82, ["Neon|Fly|Ride"] = 236.25, ["Mega"] = 32, ["Mega|Ride"] = 104.97, ["Mega|Fly|Ride"] = 325.45}},
    ["rbxassetid://83732262844708"] = {name = "Pain au Chat", prices = {["default"] = 4.28, ["Ride"] = 78.75, ["Neon"] = 31.5, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 284.62, ["Mega"] = 242.82, ["Mega|Ride"] = 466.3, ["Mega|Fly|Ride"] = 476.42}},
    ["rbxassetid://12792506715"] = {name = "Goose", prices = {["default"] = 1208.82, ["Fly"] = 2131.9, ["Ride"] = 1155, ["Fly|Ride"] = 1207.5, ["Neon|Ride"] = 2817.94, ["Neon|Fly|Ride"] = 4974.06, ["Mega|Fly|Ride"] = 11191.35}},
    ["rbxassetid://12779257292"] = {name = "Pudding Cat", prices = {["default"] = 23.35, ["Ride"] = 279.57, ["Fly|Ride"] = 210, ["Neon"] = 117.9, ["Neon|Ride"] = 162.29, ["Neon|Fly|Ride"] = 394.42, ["Mega"] = 381.63, ["Mega|Ride"] = 426.39, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://83376259738301"] = {name = "Mrs. Whiskerpips", prices = {["default"] = 5.58, ["Fly"] = 45.42, ["Ride"] = 19.67, ["Fly|Ride"] = 68.79, ["Neon"] = 10.5, ["Neon|Ride"] = 39.22, ["Neon|Fly|Ride"] = 132.9, ["Mega"] = 83.89, ["Mega|Ride"] = 103.59, ["Mega|Fly|Ride"] = 203.44}},
    ["rbxassetid://110894046614323"] = {name = "Partridge", prices = {["default"] = 10.49, ["Ride"] = 131.22, ["Neon"] = 72.13, ["Neon|Fly"] = 127.94, ["Mega|Ride"] = 327.68, ["Mega|Fly|Ride"] = 569.22}},
    ["rbxassetid://114034119324343"] = {name = "Muskrat", prices = {["default"] = 2.1, ["Ride"] = 27.72, ["Fly|Ride"] = 319.8, ["Neon"] = 2.1, ["Neon|Ride"] = 22.35, ["Neon|Fly|Ride"] = 76.95, ["Mega"] = 11.82, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 91.88}},
    ["rbxassetid://15547904644"] = {name = "Harp Seal", prices = {["default"] = 85.2, ["Ride"] = 143.07, ["Fly|Ride"] = 240.92, ["Neon"] = 283.4, ["Neon|Ride"] = 326.82, ["Neon|Fly|Ride"] = 492.64, ["Mega"] = 1207.49, ["Mega|Ride"] = 892.49, ["Mega|Fly|Ride"] = 1021.13}},
    ["rbxassetid://14978702254"] = {name = "Scarecrow Cat", prices = {["default"] = 3.86, ["Fly"] = 98.44, ["Ride"] = 17.3, ["Fly|Ride"] = 816, ["Neon"] = 31.47, ["Neon|Ride"] = 84, ["Mega"] = 310.21, ["Mega|Ride"] = 232.32, ["Mega|Fly|Ride"] = 406.88}},
    ["rbxassetid://95871612352029"] = {name = "Cold Cube", prices = {["default"] = 2.1, ["Ride"] = 25.49, ["Neon"] = 9.18, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 78.72, ["Mega|Fly|Ride"] = 284.62}},
    ["rbxassetid://114456035353449"] = {name = "Bauble Buddies", prices = {["default"] = 51.7, ["Fly"] = 152.06, ["Ride"] = 73.45, ["Neon"] = 169.58, ["Neon|Ride"] = 177.19, ["Neon|Fly|Ride"] = 343.89, ["Mega"] = 409.47, ["Mega|Ride"] = 436.96, ["Mega|Fly|Ride"] = 497.44}},
    ["rbxassetid://15383967605"] = {name = "Gingerbread Mouse", prices = {["default"] = 9.12, ["Fly"] = 170.63, ["Ride"] = 45.74, ["Fly|Ride"] = 105, ["Neon"] = 57.75, ["Neon|Fly"] = 179.82, ["Neon|Ride"] = 93.28, ["Neon|Fly|Ride"] = 142.86, ["Mega"] = 393.75, ["Mega|Ride"] = 451.15, ["Mega|Fly|Ride"] = 461.34}},
    ["rbxassetid://11767069383"] = {name = "Woolly Rhino", prices = {["default"] = 41, ["Ride"] = 284.62, ["Neon"] = 160.38, ["Neon|Ride"] = 569.22, ["Neon|Fly|Ride"] = 906.29, ["Mega"] = 931.65, ["Mega|Ride"] = 1464.62, ["Mega|Fly|Ride"] = 1137.38}},
    ["rbxassetid://95133623103638"] = {name = "Samoyed", prices = {["default"] = 5.67, ["Ride"] = 28.75, ["Neon"] = 20.37, ["Neon|Ride"] = 80.58, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 91.66, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 255.3}},
    ["rbxassetid://8071236757"] = {name = "St Bernard", prices = {["default"] = 7.23, ["Fly"] = 28.88, ["Ride"] = 19.19, ["Fly|Ride"] = 100.22, ["Neon"] = 47.25, ["Neon|Ride"] = 59.84, ["Neon|Fly|Ride"] = 280.88, ["Mega"] = 354.38, ["Mega|Ride"] = 394.42, ["Mega|Fly|Ride"] = 424.27}},
    ["rbxassetid://14276930615"] = {name = "Alley Cat", prices = {["default"] = 129.94, ["Fly"] = 198.19, ["Ride"] = 133.65, ["Fly|Ride"] = 211.32, ["Neon"] = 459.38, ["Neon|Ride"] = 446.25, ["Neon|Fly|Ride"] = 621.71, ["Mega"] = 2098.69, ["Mega|Ride"] = 2198.44, ["Mega|Fly|Ride"] = 1968.75}},
    ["rbxassetid://6498256417"] = {name = "Dolphin", prices = {["default"] = 2.1, ["Fly"] = 18.04, ["Ride"] = 13.13, ["Fly|Ride"] = 29.32, ["Neon"] = 16.01, ["Neon|Fly"] = 42.66, ["Neon|Ride"] = 23.55, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 84.23, ["Mega|Ride"] = 103.42, ["Mega|Fly|Ride"] = 190.99}},
    ["rbxassetid://7734900468"] = {name = "Halloween White Skeleton Dog", prices = {["default"] = 3.92, ["Fly"] = 54.79, ["Ride"] = 15.75, ["Fly|Ride"] = 50.53, ["Neon"] = 15.75, ["Neon|Ride"] = 34.01, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 220.5, ["Mega|Fly"] = 328.74, ["Mega|Ride"] = 188.76, ["Mega|Fly|Ride"] = 341.25}},
    ["rbxassetid://9982202041"] = {name = "Poodle", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 11.69, ["Fly|Ride"] = 32, ["Neon"] = 2.1, ["Neon|Fly"] = 19.47, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 46.92, ["Mega"] = 11.69, ["Mega|Ride"] = 23.63, ["Mega|Fly|Ride"] = 72.12}},
    ["rbxassetid://73671766703168"] = {name = "Pilot Gull", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Neon"] = 3.15, ["Neon|Ride"] = 42.66, ["Neon|Fly|Ride"] = 78.12, ["Mega"] = 15.18, ["Mega|Fly"] = 118.13, ["Mega|Ride"] = 61.69, ["Mega|Fly|Ride"] = 139.9}},
    ["rbxassetid://14146127209"] = {name = "Indian Leopard", prices = {["default"] = 2.1, ["Fly"] = 133.67, ["Ride"] = 19.69, ["Neon"] = 12.32, ["Neon|Ride"] = 66.29, ["Mega"] = 131.25, ["Mega|Ride"] = 142.7}},
    ["rbxassetid://113558592714438"] = {name = "Seabed Creeper", prices = {["default"] = 45.5, ["Ride"] = 124.72, ["Fly|Ride"] = 213.21, ["Neon"] = 147, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 630, ["Mega"] = 356.04, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://4281674713"] = {name = "Bee", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 14.44, ["Fly|Ride"] = 28.88, ["Neon"] = 7.77, ["Neon|Fly"] = 19.69, ["Neon|Ride"] = 20.86, ["Neon|Fly|Ride"] = 55.08, ["Mega"] = 89.25, ["Mega|Fly"] = 208.69, ["Mega|Ride"] = 115.5, ["Mega|Fly|Ride"] = 156.16}},
    ["rbxassetid://5862774392"] = {name = "Bat", prices = {["default"] = 6.38, ["Fly"] = 18.38, ["Ride"] = 19.69, ["Fly|Ride"] = 49.81, ["Neon"] = 11.82, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 62.99, ["Mega"] = 129.94, ["Mega|Fly"] = 190.82, ["Mega|Ride"] = 114.07, ["Mega|Fly|Ride"] = 153.5}},
    ["rbxassetid://18223359092"] = {name = "Birthday Butterfly 2024", prices = {["default"] = 2.1, ["Fly"] = 129.94, ["Ride"] = 24.94, ["Fly|Ride"] = 42.63, ["Neon"] = 12.8, ["Neon|Fly"] = 95.49, ["Neon|Ride"] = 31.28, ["Neon|Fly|Ride"] = 58.97, ["Mega"] = 72.19, ["Mega|Fly"] = 408.19, ["Mega|Ride"] = 83.09, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://17822765706"] = {name = "Pink Betta Fish", prices = {["default"] = 9.18, ["Fly"] = 43.32, ["Ride"] = 50.12, ["Neon"] = 49.05, ["Neon|Ride"] = 106.61, ["Neon|Fly|Ride"] = 141.86, ["Mega"] = 241.98, ["Mega|Ride"] = 298.48, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://14146174264"] = {name = "Rock Pigeon", prices = {["default"] = 4.47, ["Fly"] = 160.68, ["Neon"] = 14.34, ["Neon|Ride"] = 42.66, ["Mega"] = 169.32, ["Mega|Ride"] = 284.45, ["Mega|Fly|Ride"] = 753.63}},
    ["rbxassetid://11758575946"] = {name = "Water Moon Bear", prices = {["default"] = 3.94, ["Fly"] = 62.45, ["Ride"] = 16, ["Fly|Ride"] = 57.25, ["Neon"] = 15.72, ["Neon|Fly"] = 196.65, ["Neon|Ride"] = 28.8, ["Neon|Fly|Ride"] = 66.94, ["Mega"] = 183.75, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://6498256132"] = {name = "Seahorse", prices = {["default"] = 2.1, ["Fly"] = 20.22, ["Ride"] = 15.75, ["Fly|Ride"] = 69.57, ["Neon"] = 139.85, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 40.73, ["Neon|Fly|Ride"] = 153.57, ["Mega"] = 425.33, ["Mega|Ride"] = 154.74, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://13664973582"] = {name = "Many Mackerel", prices = {["default"] = 150.81, ["Fly"] = 393.75, ["Ride"] = 264.36, ["Fly|Ride"] = 280.88, ["Neon"] = 867.69, ["Neon|Ride"] = 1113, ["Neon|Fly|Ride"] = 897.75, ["Mega|Fly|Ride"] = 3661.88}},
    ["rbxassetid://114806716799554"] = {name = "Ringmaster Gibbon", prices = {["default"] = 7.01, ["Ride"] = 26.25, ["Neon"] = 21.33, ["Neon|Fly|Ride"] = 284.62, ["Mega"] = 309.28, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 426.39}},
    ["rbxassetid://14360917588"] = {name = "Magma Moose", prices = {["default"] = 3.71, ["Ride"] = 14.44, ["Fly|Ride"] = 101.85, ["Neon"] = 15.06, ["Neon|Fly"] = 47.25, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 139.65, ["Mega"] = 144.38, ["Mega|Fly"] = 370.97, ["Mega|Ride"] = 236.25}},
    ["rbxassetid://18957942216"] = {name = "Starhopper", prices = {["default"] = 4.99, ["Ride"] = 53.64, ["Fly|Ride"] = 156.22, ["Neon"] = 40.69, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 451.15, ["Mega"] = 398.68, ["Mega|Fly"] = 210, ["Mega|Ride"] = 284.62, ["Mega|Fly|Ride"] = 981.1}},
    ["rbxassetid://3181727071"] = {name = "Puma", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 11.82, ["Fly|Ride"] = 35.66, ["Neon"] = 2.1, ["Neon|Fly"] = 10.5, ["Neon|Ride"] = 14.43, ["Neon|Fly|Ride"] = 32.82, ["Mega"] = 11.82, ["Mega|Fly"] = 85.3, ["Mega|Ride"] = 42.66, ["Mega|Fly|Ride"] = 62.97}},
    ["rbxassetid://4841039508"] = {name = "Rock", prices = {["default"] = 2.1, ["Fly"] = 51.18, ["Ride"] = 20.99, ["Fly|Ride"] = 76.16, ["Neon"] = 13.1, ["Neon|Ride"] = 22.15, ["Neon|Fly|Ride"] = 86.19, ["Mega"] = 115.5, ["Mega|Ride"] = 85.32, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://94235745630523"] = {name = "Rainbow Trout", prices = {["default"] = 3.83, ["Ride"] = 28.8, ["Neon"] = 7.88, ["Neon|Ride"] = 78.12, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 63.08, ["Mega|Ride"] = 124.69, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://4440867249"] = {name = "Llama", prices = {["default"] = 61.69, ["Fly"] = 131.13, ["Ride"] = 70.03, ["Fly|Ride"] = 144.38, ["Neon"] = 338.99, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 334.69, ["Mega|Ride"] = 1413.46, ["Mega|Fly|Ride"] = 1435.84}},
    ["rbxassetid://11571113805"] = {name = "Bloodhound", prices = {["default"] = 4.03, ["Fly"] = 65.63, ["Ride"] = 18.38, ["Fly|Ride"] = 62.34, ["Neon"] = 19.04, ["Neon|Ride"] = 55.13, ["Neon|Fly|Ride"] = 142.85, ["Mega"] = 122.59, ["Mega|Ride"] = 129.94, ["Mega|Fly|Ride"] = 241.98}},
    ["rbxassetid://78423968285099"] = {name = "Wren", prices = {["default"] = 2.1, ["Ride"] = 57.58, ["Fly|Ride"] = 142.86, ["Neon"] = 7.01, ["Neon|Ride"] = 177.07, ["Neon|Fly|Ride"] = 523.41, ["Mega"] = 88.49, ["Mega|Fly"] = 415.73, ["Mega|Ride"] = 126, ["Mega|Fly|Ride"] = 383.75}},
    ["rbxassetid://110871792705214"] = {name = "Burger Bear", prices = {["default"] = 44.31, ["Fly"] = 114.07, ["Ride"] = 72.05, ["Fly|Ride"] = 255.94, ["Neon"] = 105, ["Neon|Ride"] = 156.19, ["Neon|Fly|Ride"] = 286.52, ["Mega"] = 459.38, ["Mega|Ride"] = 498.26, ["Mega|Fly|Ride"] = 485.62}},
    ["rbxassetid://3181727637"] = {name = "Fennec Fox", prices = {["default"] = 2.1, ["Fly"] = 15.65, ["Ride"] = 12.77, ["Fly|Ride"] = 31.5, ["Neon"] = 2.1, ["Neon|Fly"] = 16.01, ["Neon|Ride"] = 12.32, ["Neon|Fly|Ride"] = 35.25, ["Mega"] = 17.05, ["Mega|Ride"] = 32, ["Mega|Fly|Ride"] = 78.58}},
    ["rbxassetid://115530716039589"] = {name = "Milk Choccybunny", prices = {["default"] = 2.1, ["Neon"] = 3.68, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 168.34, ["Mega"] = 15.75, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 56.32, ["Mega|Fly|Ride"] = 115.27}},
    ["rbxassetid://83001092186817"] = {name = "White Choccybunny", prices = {["default"] = 3.83, ["Ride"] = 99.43, ["Neon"] = 4.87, ["Neon|Ride"] = 69.57, ["Mega"] = 40.69, ["Mega|Ride"] = 74.82, ["Mega|Fly|Ride"] = 314.47}},
    ["rbxassetid://103795616446776"] = {name = "Waffle Wyrm", prices = {["default"] = 4.87, ["Fly"] = 59.71, ["Ride"] = 32.82, ["Fly|Ride"] = 94.68, ["Neon"] = 18.38, ["Neon|Fly"] = 64.78, ["Neon|Ride"] = 56.37, ["Neon|Fly|Ride"] = 174.57, ["Mega"] = 80.12, ["Mega|Fly"] = 187.69, ["Mega|Ride"] = 101.42, ["Mega|Fly|Ride"] = 217.88}},
    ["rbxassetid://9982358951"] = {name = "Orangutan", prices = {["default"] = 2.1, ["Fly"] = 16.01, ["Ride"] = 11.78, ["Fly|Ride"] = 36.12, ["Neon"] = 2.1, ["Neon|Fly"] = 16.01, ["Neon|Ride"] = 13.13, ["Neon|Fly|Ride"] = 42.66, ["Mega"] = 15.7, ["Mega|Fly"] = 28.88, ["Mega|Ride"] = 36.03, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://129021417712364"] = {name = "Kage Crow", prices = {["default"] = 9.17, ["Ride"] = 43.32, ["Fly|Ride"] = 65.63, ["Neon"] = 40.69, ["Neon|Fly"] = 186.54, ["Neon|Ride"] = 183.74, ["Neon|Fly|Ride"] = 200.17, ["Mega"] = 348.58, ["Mega|Ride"] = 426.39}},
    ["rbxassetid://4849941238"] = {name = "Hedgehog", prices = {["default"] = 2231.25, ["Ride"] = 2034.38, ["Fly|Ride"] = 2098.69, ["Neon|Fly|Ride"] = 9059.46, ["Mega|Fly|Ride"] = 28425.5}},
    ["rbxassetid://4800190144"] = {name = "Ginger Cat", prices = {["default"] = 2.1, ["Fly"] = 10.5, ["Ride"] = 11.82, ["Fly|Ride"] = 39.38, ["Neon"] = 5.25, ["Neon|Fly"] = 38.36, ["Neon|Ride"] = 17.82, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 49.83, ["Mega|Ride"] = 76.43, ["Mega|Fly|Ride"] = 183.77}},
    ["rbxassetid://18119333909"] = {name = "Rodeo Bull", prices = {["default"] = 2.1, ["Ride"] = 34.99, ["Neon"] = 6.96, ["Neon|Ride"] = 71.44, ["Neon|Fly|Ride"] = 71.44, ["Mega"] = 42.62, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 255.85}},
    ["rbxassetid://11837080223"] = {name = "Highland Cow", prices = {["default"] = 10.49, ["Fly"] = 42.66, ["Ride"] = 29.81, ["Fly|Ride"] = 131.24, ["Neon"] = 57.18, ["Neon|Ride"] = 47.25, ["Neon|Fly|Ride"] = 169.32, ["Mega"] = 1065.95, ["Mega|Ride"] = 314.47, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://14398816006"] = {name = "Rooster", prices = {["default"] = 156.19, ["Ride"] = 446.49, ["Neon"] = 125, ["Neon|Fly|Ride"] = 424.86, ["Mega"] = 426.39, ["Mega|Ride"] = 557.82, ["Mega|Fly|Ride"] = 1456.88}},
    ["rbxassetid://3409444089"] = {name = "Hyena", prices = {["default"] = 139.95, ["Fly"] = 282.86, ["Ride"] = 166.69, ["Fly|Ride"] = 229.69, ["Neon"] = 851.71, ["Neon|Ride"] = 577.5, ["Neon|Fly|Ride"] = 995.6, ["Mega"] = 6395.67, ["Mega|Ride"] = 3295.9, ["Mega|Fly|Ride"] = 2625}},
    ["rbxassetid://127067345833475"] = {name = "Hummingbird", prices = {["default"] = 4.34, ["Fly"] = 127.94, ["Ride"] = 21.31, ["Fly|Ride"] = 109.8, ["Neon"] = 13.12, ["Neon|Fly"] = 85.3, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 816, ["Mega|Ride"] = 141.75, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://130497948875084"] = {name = "Marabou Stork", prices = {["default"] = 2.1, ["Ride"] = 21.33, ["Neon"] = 4.46, ["Neon|Fly"] = 92.76, ["Neon|Ride"] = 34.13, ["Mega"] = 100.22, ["Mega|Ride"] = 249.38, ["Mega|Fly|Ride"] = 347.82}},
    ["rbxassetid://127017727552531"] = {name = "Angus Calf", prices = {["default"] = 2.1, ["Fly"] = 101.99, ["Ride"] = 32.81, ["Neon"] = 5.34, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 23.6, ["Neon|Fly|Ride"] = 42.66, ["Mega"] = 71.44, ["Mega|Ride"] = 106.63, ["Mega|Fly|Ride"] = 286.13}},
    ["rbxassetid://12779130089"] = {name = "Sprout Snail", prices = {["default"] = 12.81, ["Ride"] = 65.63, ["Neon"] = 28.88, ["Neon|Ride"] = 132.3, ["Neon|Fly|Ride"] = 298.48, ["Mega"] = 367.5, ["Mega|Ride"] = 466.3, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://117824155556510"] = {name = "Princess Mare", prices = {["default"] = 2.1, ["Ride"] = 70.55, ["Neon"] = 2.1, ["Neon|Ride"] = 26.25, ["Mega"] = 12.5, ["Mega|Ride"] = 124.78, ["Mega|Fly|Ride"] = 255.85}},
    ["rbxassetid://122766274014139"] = {name = "Gaelic Fae", prices = {["default"] = 73.5, ["Fly"] = 172.54, ["Ride"] = 78.75, ["Fly|Ride"] = 188.9, ["Neon"] = 357.89, ["Neon|Fly"] = 356.04, ["Neon|Ride"] = 293.77, ["Neon|Fly|Ride"] = 420, ["Mega"] = 262500, ["Mega|Ride"] = 1115.63, ["Mega|Fly|Ride"] = 1464.62}},
    ["rbxassetid://17255807019"] = {name = "Weevil", prices = {["default"] = 2.1, ["Ride"] = 32.29, ["Neon"] = 11.65, ["Neon|Fly|Ride"] = 284.62, ["Mega"] = 73.5, ["Mega|Ride"] = 122.07}},
    ["rbxassetid://3743720235"] = {name = "Capybara", prices = {["default"] = 31.23, ["Fly"] = 156.22, ["Ride"] = 49.66, ["Fly|Ride"] = 137.82, ["Neon"] = 157.5, ["Neon|Ride"] = 418.69, ["Neon|Fly|Ride"] = 278.25, ["Mega"] = 1575, ["Mega|Ride"] = 1756.73, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://106815320234576"] = {name = "Ehecatl", prices = {["default"] = 2.1, ["Fly"] = 52.49, ["Ride"] = 39.64, ["Fly|Ride"] = 71.31, ["Neon"] = 3.84, ["Neon|Ride"] = 28.8, ["Mega"] = 45.89, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 264.64}},
    ["rbxassetid://110449571836616"] = {name = "Irish Setter", prices = {["default"] = 2.1, ["Ride"] = 2842.89, ["Neon"] = 6.35, ["Neon|Fly|Ride"] = 426.39, ["Mega"] = 59.07, ["Mega|Ride"] = 108.74, ["Mega|Fly|Ride"] = 639.59}},
    ["rbxassetid://93751644677101"] = {name = "Winter Doe", prices = {["default"] = 4.69, ["Ride"] = 42.66, ["Fly|Ride"] = 142.86, ["Neon"] = 36.93, ["Neon|Fly"] = 291.38, ["Neon|Ride"] = 114.26, ["Neon|Fly|Ride"] = 410.28, ["Mega"] = 138.58, ["Mega|Ride"] = 288.75, ["Mega|Fly|Ride"] = 356.04}},
    ["rbxassetid://90667836208550"] = {name = "Munchkin Cat", prices = {["default"] = 341.25, ["Ride"] = 392.44, ["Fly|Ride"] = 472.5, ["Neon"] = 893.81, ["Neon|Ride"] = 930.57, ["Neon|Fly|Ride"] = 1004.07, ["Mega"] = 3981.31, ["Mega|Ride"] = 3169.69, ["Mega|Fly|Ride"] = 2812.93}},
    ["rbxassetid://3743734696"] = {name = "Rhino", prices = {["default"] = 25.99, ["Fly"] = 42.63, ["Ride"] = 40.69, ["Fly|Ride"] = 95.39, ["Neon"] = 98.44, ["Neon|Ride"] = 127.94, ["Neon|Fly|Ride"] = 209.9, ["Mega|Ride"] = 776.02, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://7734928397"] = {name = "Halloween Blue Scorpion", prices = {["default"] = 2.1, ["Fly"] = 39.34, ["Ride"] = 16.79, ["Fly|Ride"] = 51.48, ["Neon"] = 4.57, ["Neon|Fly"] = 138.58, ["Neon|Ride"] = 20.19, ["Neon|Fly|Ride"] = 75.7, ["Mega"] = 39.9, ["Mega|Ride"] = 63.97, ["Mega|Fly|Ride"] = 266.6}},
    ["rbxassetid://116859365721104"] = {name = "Shadow Dragon Ducky", prices = {["default"] = 9.19, ["Fly"] = 66.05, ["Ride"] = 33.5, ["Fly|Ride"] = 76.39, ["Neon"] = 23.63, ["Neon|Ride"] = 42.66, ["Neon|Fly|Ride"] = 105, ["Mega"] = 197.34, ["Mega|Fly"] = 959.39, ["Mega|Ride"] = 230.83, ["Mega|Fly|Ride"] = 309.75}},
    ["rbxassetid://6060991084"] = {name = "Musk Ox", prices = {["default"] = 4.87, ["Ride"] = 23.81, ["Fly|Ride"] = 49.66, ["Neon"] = 53.65, ["Neon|Ride"] = 71.44, ["Neon|Fly|Ride"] = 156.19, ["Mega"] = 314.47, ["Mega|Ride"] = 251.58, ["Mega|Fly|Ride"] = 362.44}},
    ["rbxassetid://119284351481681"] = {name = "Violet Friend", prices = {["default"] = 6.57, ["Fly|Ride"] = 284.62, ["Neon"] = 15.75, ["Neon|Ride"] = 59.07, ["Mega"] = 45.94, ["Mega|Ride"] = 121.12, ["Mega|Fly|Ride"] = 584.15}},
    ["rbxassetid://10971808356"] = {name = "Basilisk", prices = {["default"] = 2.1, ["Fly"] = 55.13, ["Ride"] = 16.01, ["Fly|Ride"] = 46.25, ["Neon"] = 10.66, ["Neon|Ride"] = 78, ["Neon|Fly|Ride"] = 284.62, ["Mega"] = 223.13, ["Mega|Ride"] = 344.5, ["Mega|Fly|Ride"] = 389.36}},
    ["rbxassetid://3744706727"] = {name = "Platypus", prices = {["default"] = 83.4, ["Ride"] = 105, ["Fly|Ride"] = 183.74, ["Neon|Ride"] = 616.88, ["Neon|Fly|Ride"] = 536.81, ["Mega|Ride"] = 2487.63, ["Mega|Fly|Ride"] = 2097.38}},
    ["rbxassetid://12480556316"] = {name = "Black Macaque", prices = {["default"] = 28.88, ["Ride"] = 85.24, ["Neon"] = 284.62, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 213.21, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 647.05, ["Mega|Ride"] = 625.72, ["Mega|Fly|Ride"] = 693}},
    ["rbxassetid://4849941000"] = {name = "Dalmatian", prices = {["default"] = 1798.13, ["Fly"] = 3411.02, ["Ride"] = 2349.36, ["Fly|Ride"] = 1836.19, ["Neon"] = 12791.33, ["Neon|Fly|Ride"] = 4994.07, ["Mega|Fly|Ride"] = 22314.46}},
    ["rbxassetid://139319822015938"] = {name = "Sea Skeleton Panda", prices = {["default"] = 2.1, ["Fly"] = 65625, ["Ride"] = 22.32, ["Fly|Ride"] = 157.5, ["Neon"] = 5.18, ["Neon|Ride"] = 33.23, ["Neon|Fly|Ride"] = 219.6, ["Mega"] = 63.97, ["Mega|Fly"] = 786.19, ["Mega|Ride"] = 126.83, ["Mega|Fly|Ride"] = 412.54}},
    ["rbxassetid://104838807480936"] = {name = "Winter Fawn", prices = {["default"] = 16.01, ["Ride"] = 42.77, ["Fly|Ride"] = 159.91, ["Neon"] = 28.88, ["Neon|Ride"] = 116.82, ["Neon|Fly|Ride"] = 305.26, ["Mega"] = 142.86, ["Mega|Ride"] = 229.57, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://100705885132301"] = {name = "Cabbit", prices = {["default"] = 917.44, ["Fly"] = 1229.82, ["Ride"] = 984.38, ["Fly|Ride"] = 1126.52, ["Neon"] = 3290.15, ["Neon|Ride"] = 3411.02, ["Neon|Fly|Ride"] = 2676.19, ["Mega"] = 15543.49, ["Mega|Ride"] = 16141.58, ["Mega|Fly|Ride"] = 11655.03}},
    ["rbxassetid://12480406935"] = {name = "Binturong", prices = {["default"] = 38.62, ["Ride"] = 39.38, ["Fly|Ride"] = 52.5, ["Neon"] = 164.07, ["Neon|Ride"] = 213.21, ["Neon|Fly|Ride"] = 787.5, ["Mega"] = 729.12, ["Mega|Ride"] = 669.38, ["Mega|Fly|Ride"] = 1128.75}},
    ["rbxassetid://73245262062822"] = {name = "Prism Snake", prices = {["default"] = 2.1, ["Ride"] = 18.31, ["Neon"] = 9.18, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 179.53, ["Mega"] = 249.27, ["Mega|Ride"] = 270.77, ["Mega|Fly|Ride"] = 274.98}},
    ["rbxassetid://113717425344888"] = {name = "Magpie", prices = {["default"] = 2.1, ["Fly"] = 19.67, ["Neon"] = 3.5, ["Mega"] = 23.47, ["Mega|Ride"] = 49.04}},
    ["rbxassetid://10318105900"] = {name = "Purple Butterfly", prices = {["default"] = 102.33, ["Ride"] = 156.19, ["Fly|Ride"] = 311.26, ["Neon"] = 462.63, ["Neon|Ride"] = 561.77, ["Neon|Fly|Ride"] = 918.75, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 2459.15}},
    ["rbxassetid://95049698731940"] = {name = "Throwback Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15503941919"] = {name = "Arctic Hare", prices = {["default"] = 2.63, ["Ride"] = 157.5, ["Neon"] = 18.61, ["Neon|Ride"] = 90.57, ["Mega"] = 137.82, ["Mega|Ride"] = 146.97, ["Mega|Fly|Ride"] = 263.82}},
    ["rbxassetid://10274421272"] = {name = "Royal Corgi", prices = {["default"] = 124.11, ["Fly|Ride"] = 466.3, ["Neon"] = 590.63, ["Mega"] = 3017.44, ["Mega|Fly|Ride"] = 2272.61}},
    ["rbxassetid://13978968837"] = {name = "Bird of Paradise", prices = {["default"] = 2.57, ["Fly"] = 105, ["Fly|Ride"] = 114.07, ["Neon"] = 42.62, ["Neon|Ride"] = 262.23, ["Mega"] = 210, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 404.51}},
    ["rbxassetid://3261465850"] = {name = "Pink Cat", prices = {["default"] = 228.38, ["Ride"] = 262.5, ["Fly|Ride"] = 305.81, ["Neon"] = 966.83, ["Neon|Ride"] = 1193.88, ["Neon|Fly|Ride"] = 710.07, ["Mega|Fly|Ride"] = 3062.07}},
    ["rbxassetid://8969010905"] = {name = "Red Fox", prices = {["default"] = 5.25, ["Fly"] = 28.77, ["Ride"] = 14.44, ["Fly|Ride"] = 65.3, ["Neon"] = 34.99, ["Neon|Ride"] = 31.12, ["Neon|Fly|Ride"] = 233.16, ["Mega"] = 280.87, ["Mega|Ride"] = 249.37, ["Mega|Fly|Ride"] = 348.71}},
    ["rbxassetid://3181728128"] = {name = "Red Panda", prices = {["default"] = 2.1, ["Fly"] = 24.41, ["Ride"] = 14.42, ["Fly|Ride"] = 42, ["Neon"] = 3.29, ["Neon|Fly"] = 28.5, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 46.65, ["Mega"] = 31.06, ["Mega|Ride"] = 70.88, ["Mega|Fly|Ride"] = 113.01}},
    ["rbxassetid://13077769577"] = {name = "Pelican", prices = {["default"] = 1200.69, ["Ride"] = 1050, ["Fly|Ride"] = 1277.01, ["Neon|Fly|Ride"] = 7574.44, ["Mega"] = 27714.51, ["Mega|Fly|Ride"] = 28425.5}},
    ["rbxassetid://115281603518501"] = {name = "DJ Snooze", prices = {["default"] = 3.77, ["Fly"] = 980.19, ["Ride"] = 36.67, ["Neon"] = 25.09, ["Neon|Ride"] = 105, ["Mega"] = 134.32, ["Mega|Ride"] = 201.7, ["Mega|Fly|Ride"] = 419.35}},
    ["rbxassetid://111847888001946"] = {name = "Choco Penguin", prices = {["default"] = 5.9, ["Fly"] = 35.44, ["Ride"] = 27.74, ["Fly|Ride"] = 79.96, ["Neon"] = 23.7, ["Neon|Fly"] = 127.94, ["Neon|Ride"] = 46.13, ["Neon|Fly|Ride"] = 118.33, ["Mega"] = 167.07, ["Mega|Fly"] = 221.73, ["Mega|Ride"] = 196.69, ["Mega|Fly|Ride"] = 219.09}},
    ["rbxassetid://4621220487"] = {name = "Panda", prices = {["default"] = 33.38, ["Fly"] = 28.58, ["Ride"] = 34.13, ["Fly|Ride"] = 70.88, ["Neon"] = 132.9, ["Neon|Ride"] = 144.94, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 1137.38, ["Mega|Fly|Ride"] = 577.5}},
    ["rbxassetid://12917347184"] = {name = "Flower Power Duckling", prices = {["default"] = 11.22, ["Fly"] = 44.79, ["Ride"] = 30.94, ["Fly|Ride"] = 68.02, ["Neon"] = 41.25, ["Neon|Ride"] = 50.06, ["Neon|Fly|Ride"] = 100.22, ["Mega"] = 259.88, ["Mega|Ride"] = 327.15, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://93775555430694"] = {name = "Pumpkin Friend", prices = {["default"] = 18.45, ["Ride"] = 28.8, ["Fly|Ride"] = 636.57, ["Neon"] = 62.99, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 364.49, ["Mega|Ride"] = 361.36, ["Mega|Fly|Ride"] = 470.1}},
    ["rbxassetid://83317902236850"] = {name = "Kakapo", prices = {["default"] = 2.1, ["Ride"] = 98.43, ["Fly|Ride"] = 155.71, ["Neon"] = 2.52, ["Neon|Ride"] = 84.23, ["Mega"] = 17.07, ["Mega|Fly"] = 127.94, ["Mega|Ride"] = 110.25, ["Mega|Fly|Ride"] = 186.56}},
    ["rbxassetid://5862774043"] = {name = "Ghost Bunny", prices = {["default"] = 25.97, ["Fly"] = 49.88, ["Ride"] = 39.43, ["Fly|Ride"] = 84, ["Neon"] = 159.59, ["Neon|Fly"] = 310.21, ["Neon|Ride"] = 179.09, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 3411.02, ["Mega|Fly|Ride"] = 808.5}},
    ["rbxassetid://10639131895"] = {name = "Spider Crab", prices = {["default"] = 3.82, ["Fly"] = 756.56, ["Ride"] = 14.42, ["Fly|Ride"] = 99.6, ["Neon"] = 39.37, ["Neon|Ride"] = 63.97, ["Neon|Fly|Ride"] = 127.94, ["Mega"] = 218}},
    ["rbxassetid://10193736072"] = {name = "Red Crowned Crane", prices = {["default"] = 2.63, ["Fly"] = 14.01, ["Ride"] = 18.38, ["Fly|Ride"] = 68.25, ["Neon"] = 62.91, ["Neon|Fly"] = 63.97, ["Neon|Ride"] = 64.32, ["Mega"] = 852.77, ["Mega|Ride"] = 204.68, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://13804047294"] = {name = "Arctic Tern", prices = {["default"] = 2.1, ["Ride"] = 61.69, ["Neon"] = 36.25, ["Mega"] = 105, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://14883937353"] = {name = "Ghost Dog", prices = {["default"] = 16.63, ["Fly"] = 262.49, ["Ride"] = 39.38, ["Fly|Ride"] = 137.82, ["Neon"] = 100.93, ["Neon|Ride"] = 111.19, ["Neon|Fly|Ride"] = 178, ["Mega"] = 1421.99, ["Mega|Ride"] = 638.51, ["Mega|Fly|Ride"] = 628.69}},
    ["rbxassetid://103241919688695"] = {name = "2025 Birthday Butterfly", prices = {["default"] = 3.92, ["Ride"] = 19.2, ["Neon"] = 8.92, ["Neon|Ride"] = 78.75, ["Mega"] = 65.73, ["Mega|Fly|Ride"] = 311.26}},
    ["rbxassetid://86594144838863"] = {name = "Tree Frog", prices = {["default"] = 2.1, ["Ride"] = 27.15, ["Neon"] = 2.1, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 206.8, ["Mega"] = 11.82, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 186.74}},
    ["rbxassetid://99048375832409"] = {name = "Shih Tzu", prices = {["default"] = 2.1, ["Ride"] = 21.21, ["Neon"] = 2.1, ["Neon|Fly"] = 21.33, ["Neon|Ride"] = 22.17, ["Mega"] = 18.36, ["Mega|Ride"] = 42.63, ["Mega|Fly|Ride"] = 109.59}},
    ["rbxassetid://6998403122"] = {name = "Kirin", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 10.49, ["Fly|Ride"] = 59.07, ["Neon"] = 3.93, ["Neon|Fly"] = 142.86, ["Neon|Ride"] = 36.75, ["Neon|Fly|Ride"] = 105, ["Mega"] = 39.22, ["Mega|Fly"] = 156.22, ["Mega|Ride"] = 60.77, ["Mega|Fly|Ride"] = 168}},
    ["rbxassetid://15930472964"] = {name = "Gila Monster", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Fly|Ride"] = 5244.17, ["Neon"] = 28.8, ["Mega"] = 140.44, ["Mega|Ride"] = 284.62}},
    ["rbxassetid://5721843144"] = {name = "Dilophosaurus", prices = {["default"] = 2.1, ["Fly"] = 16, ["Ride"] = 12.85, ["Fly|Ride"] = 72.19, ["Neon"] = 19.05, ["Neon|Ride"] = 30.18, ["Neon|Fly|Ride"] = 80.07, ["Mega"] = 196.88, ["Mega|Ride"] = 185.5, ["Mega|Fly|Ride"] = 211.63}},
    ["rbxassetid://109520235810036"] = {name = "Mini Schnauzer", prices = {["default"] = 66.85, ["Fly|Ride"] = 398.68, ["Neon"] = 183.63, ["Neon|Fly"] = 255.85, ["Neon|Ride"] = 356.04, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 616.88, ["Mega|Ride"] = 681.15, ["Mega|Fly|Ride"] = 852.77}},
    ["rbxassetid://3181728229"] = {name = "Snow Cat", prices = {["default"] = 2.1, ["Fly"] = 25.76, ["Ride"] = 12.47, ["Fly|Ride"] = 31.49, ["Neon"] = 2.1, ["Neon|Fly"] = 11.73, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 49.88, ["Mega"] = 17.07, ["Mega|Fly"] = 39.38, ["Mega|Ride"] = 42.56, ["Mega|Fly|Ride"] = 89.41}},
    ["rbxassetid://4506925747"] = {name = "Wolf", prices = {["default"] = 7.88, ["Fly"] = 34.33, ["Ride"] = 24.2, ["Fly|Ride"] = 77.87, ["Neon"] = 27.57, ["Neon|Fly"] = 68.23, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 262.5, ["Mega|Ride"] = 284.62, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://5862774473"] = {name = "Albino Bat", prices = {["default"] = 9.19, ["Fly"] = 30.33, ["Ride"] = 18.38, ["Fly|Ride"] = 53.76, ["Neon"] = 82.79, ["Neon|Ride"] = 57.3, ["Neon|Fly|Ride"] = 143.73, ["Mega"] = 853.13, ["Mega|Ride"] = 456.24, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://14978701751"] = {name = "Scarecrow", prices = {["default"] = 2.1, ["Fly"] = 140.38, ["Neon"] = 12.42, ["Neon|Ride"] = 67.17, ["Mega"] = 142.86, ["Mega|Ride"] = 195.08}},
    ["rbxassetid://10235589000"] = {name = "Corgi", prices = {["default"] = 2.1, ["Ride"] = 10.66, ["Fly|Ride"] = 35.32, ["Neon"] = 3.93, ["Neon|Fly"] = 60.9, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 35.44, ["Mega"] = 28.88, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 51.7, ["Mega|Fly|Ride"] = 125.9}},
    ["rbxassetid://103710623311342"] = {name = "Ghost Chick", prices = {["default"] = 2.63, ["Ride"] = 27.57, ["Fly|Ride"] = 93.82, ["Neon"] = 6.41, ["Neon|Ride"] = 46.91, ["Neon|Fly|Ride"] = 213.21, ["Mega"] = 109.59, ["Mega|Fly"] = 735, ["Mega|Ride"] = 98.44, ["Mega|Fly|Ride"] = 270.77}},
    ["rbxassetid://4440866423"] = {name = "Cow", prices = {["default"] = 983.4, ["Ride"] = 1023.75, ["Fly|Ride"] = 1088.07, ["Neon|Ride"] = 2229.94, ["Neon|Fly|Ride"] = 2359.35, ["Mega|Fly|Ride"] = 7153.13}},
    ["rbxassetid://15093139154"] = {name = "Slime", prices = {["default"] = 51.14, ["Ride"] = 85.32, ["Neon"] = 249.44, ["Neon|Ride"] = 257.64, ["Neon|Fly|Ride"] = 382.69, ["Mega"] = 1050, ["Mega|Ride"] = 1384.67, ["Mega|Fly|Ride"] = 1141.88}},
    ["rbxassetid://82170828935980"] = {name = "Dracula Fish", prices = {["default"] = 2.1, ["Fly"] = 63.89, ["Ride"] = 71.43, ["Neon"] = 5.25, ["Neon|Ride"] = 43.32, ["Neon|Fly|Ride"] = 315, ["Mega"] = 39.38, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 852.77}},
    ["rbxassetid://11109302289"] = {name = "Zombie Wolf", prices = {["default"] = 39.29, ["Ride"] = 52.41, ["Fly|Ride"] = 262.5, ["Neon"] = 137.82, ["Neon|Ride"] = 159.6, ["Neon|Fly|Ride"] = 294.21, ["Mega"] = 656.24, ["Mega|Ride"] = 805.87, ["Mega|Fly|Ride"] = 895.82}},
    ["rbxassetid://15369729071"] = {name = "Nutcracker Squirrel", prices = {["default"] = 3.93, ["Ride"] = 23.59, ["Neon"] = 30.19, ["Neon|Ride"] = 70.5, ["Neon|Fly|Ride"] = 233.16, ["Mega"] = 238.88, ["Mega|Ride"] = 318.73, ["Mega|Fly|Ride"] = 885.82}},
    ["rbxassetid://9800792849"] = {name = "Goat", prices = {["default"] = 278.15, ["Fly"] = 932.57, ["Ride"] = 255.94, ["Fly|Ride"] = 328.13, ["Neon"] = 1236.52, ["Neon|Ride"] = 931.88, ["Neon|Fly|Ride"] = 1182.57, ["Mega|Fly|Ride"] = 4046.33}},
    ["rbxassetid://12509687499"] = {name = "Banded Palm Civet", prices = {["default"] = 2.1, ["Fly"] = 102.38, ["Ride"] = 22.32, ["Neon"] = 8.95, ["Neon|Ride"] = 73.5, ["Neon|Fly|Ride"] = 142.86, ["Mega"] = 121.53, ["Mega|Fly"] = 284.62, ["Mega|Ride"] = 105.54}},
    ["rbxassetid://10381386150"] = {name = "Rhino Beetle", prices = {["default"] = 2.1, ["Neon"] = 18.35, ["Neon|Ride"] = 53.31, ["Mega|Ride"] = 333.38}},
    ["rbxassetid://130734656883878"] = {name = "Merry Mistletroll", prices = {["default"] = 21, ["Ride"] = 91.87, ["Fly|Ride"] = 157.77, ["Neon"] = 126.05, ["Neon|Ride"] = 199.5, ["Mega"] = 681.15, ["Mega|Ride"] = 580.79, ["Mega|Fly|Ride"] = 732.33}},
    ["rbxassetid://15923337068"] = {name = "Oryx", prices = {["default"] = 2.1, ["Ride"] = 17.84, ["Fly|Ride"] = 140.72, ["Neon"] = 156.19, ["Neon|Ride"] = 93.28, ["Mega"] = 228.13, ["Mega|Ride"] = 127.94, ["Mega|Fly|Ride"] = 426.39}},
    ["rbxassetid://6245080365"] = {name = "Ox", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 12.64, ["Fly|Ride"] = 26.25, ["Neon"] = 2.1, ["Neon|Fly"] = 31.2, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 42.66, ["Mega"] = 23.33, ["Mega|Fly"] = 55.13, ["Mega|Ride"] = 28.8, ["Mega|Fly|Ride"] = 68.92}},
    ["rbxassetid://13810870050"] = {name = "African Wild Dog", prices = {["default"] = 5381.25, ["Ride"] = 5132.56, ["Fly|Ride"] = 5460.98, ["Neon"] = 25582.64, ["Neon|Fly|Ride"] = 17062.5, ["Mega|Fly|Ride"] = 79589.67}},
    ["rbxassetid://12596400214"] = {name = "Goldfish", prices = {["default"] = 7.87, ["Ride"] = 52.5, ["Neon"] = 131.13, ["Neon|Ride"] = 85.32, ["Mega"] = 228.38, ["Mega|Ride"] = 309.75, ["Mega|Fly|Ride"] = 347.4}},
    ["rbxassetid://4736656915"] = {name = "Australian Kelpie", prices = {["default"] = 2.1, ["Fly"] = 27.61, ["Ride"] = 16.04, ["Fly|Ride"] = 45.48, ["Neon"] = 16.01, ["Neon|Fly"] = 46.65, ["Neon|Ride"] = 23.3, ["Neon|Fly|Ride"] = 74.62, ["Mega"] = 118.13, ["Mega|Ride"] = 165.23, ["Mega|Fly|Ride"] = 184.73}},
    ["rbxassetid://3743711305"] = {name = "Crocodile", prices = {["default"] = 389.82, ["Fly"] = 490.86, ["Ride"] = 393.75, ["Fly|Ride"] = 426.39, ["Neon"] = 1278.08, ["Neon|Ride"] = 1321.79, ["Neon|Fly|Ride"] = 1050, ["Mega|Fly|Ride"] = 3936.19}},
    ["rbxassetid://74373220330198"] = {name = "Officer Gibbon", prices = {["default"] = 3.45, ["Ride"] = 30.19, ["Neon"] = 21, ["Neon|Ride"] = 291.38, ["Neon|Fly|Ride"] = 284.62, ["Mega"] = 128.63, ["Mega|Ride"] = 569.22, ["Mega|Fly|Ride"] = 582.75}},
    ["rbxassetid://18508184138"] = {name = "Peregrine Falcon", prices = {["default"] = 3.93, ["Fly"] = 110.25, ["Ride"] = 77.38, ["Neon"] = 26.25, ["Neon|Ride"] = 283.56, ["Neon|Fly|Ride"] = 14213.29, ["Mega"] = 288.75, ["Mega|Ride"] = 360.94, ["Mega|Fly|Ride"] = 1165.71}},
    ["rbxassetid://92389214029179"] = {name = "Kaijunior", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 6.13, ["Neon|Ride"] = 29.74, ["Neon|Fly|Ride"] = 75.69, ["Mega"] = 39.38, ["Mega|Fly"] = 127.94, ["Mega|Ride"] = 83.01, ["Mega|Fly|Ride"] = 185.31}},
    ["rbxassetid://3409443986"] = {name = "Flamingo", prices = {["default"] = 570.94, ["Fly"] = 830.82, ["Ride"] = 590.63, ["Fly|Ride"] = 525, ["Neon|Fly|Ride"] = 2100, ["Mega|Fly|Ride"] = 7771.76}},
    ["rbxassetid://126933432685319"] = {name = "Cattuccino", prices = {["default"] = 3.89, ["Ride"] = 61.84, ["Neon"] = 18.38, ["Neon|Ride"] = 78.12, ["Neon|Fly|Ride"] = 303.81, ["Mega"] = 73.5, ["Mega|Ride"] = 181.22, ["Mega|Fly|Ride"] = 293.84}},
    ["rbxassetid://11631390464"] = {name = "Ermine", prices = {["default"] = 6.45, ["Fly"] = 236.25, ["Ride"] = 56.44, ["Neon"] = 32.82, ["Neon|Ride"] = 89.25, ["Neon|Fly|Ride"] = 114.66, ["Mega"] = 222.92, ["Mega|Fly"] = 356.04, ["Mega|Ride"] = 189, ["Mega|Fly|Ride"] = 322.87}},
    ["rbxassetid://4708551221"] = {name = "Emu", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 20.27, ["Fly|Ride"] = 34.13, ["Neon"] = 11.54, ["Neon|Fly"] = 42.66, ["Neon|Ride"] = 28.02, ["Neon|Fly|Ride"] = 57.58, ["Mega"] = 115.33, ["Mega|Fly"] = 228.13, ["Mega|Ride"] = 226, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://16088266364"] = {name = "Burning Bunny", prices = {["default"] = 33.66, ["Fly"] = 100.22, ["Ride"] = 53.74, ["Fly|Ride"] = 118.92, ["Neon"] = 104.87, ["Neon|Fly|Ride"] = 311.26, ["Mega"] = 391.13, ["Mega|Ride"] = 305.94, ["Mega|Fly|Ride"] = 356.04}},
    ["rbxassetid://80832101513100"] = {name = "2026 Birthday Butterfly", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Fly|Ride"] = 318.73, ["Mega"] = 18.37, ["Mega|Fly"] = 89.54, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://14639007389"] = {name = "Caterpillar", prices = {["default"] = 353.41, ["Ride"] = 396.51, ["Fly|Ride"] = 525, ["Neon"] = 2966.25, ["Neon|Ride"] = 1662.88, ["Neon|Fly|Ride"] = 1903.12, ["Mega|Ride"] = 9092.5, ["Mega|Fly|Ride"] = 4953.85}},
    ["rbxassetid://82920146813845"] = {name = "Little Lamb", prices = {["default"] = 2.1, ["Ride"] = 45.94, ["Neon"] = 7.88, ["Neon|Ride"] = 59.71, ["Mega"] = 61.69, ["Mega|Ride"] = 143.78, ["Mega|Fly|Ride"] = 261.09}},
    ["rbxassetid://96424154406922"] = {name = "Crimson Cape", prices = {["default"] = 2.1, ["Ride"] = 25.59, ["Neon"] = 3.93, ["Neon|Fly"] = 114.07, ["Neon|Ride"] = 50.87, ["Mega"] = 32.82, ["Mega|Ride"] = 156.22, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://109008428989602"] = {name = "Pangolin", prices = {["default"] = 2.1, ["Ride"] = 32, ["Neon"] = 3.46, ["Neon|Ride"] = 62.65, ["Mega"] = 32.58, ["Mega|Fly"] = 71.44, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 225.81}},
    ["rbxassetid://16722909218"] = {name = "Floral Eggy", prices = {["default"] = 2.1, ["Ride"] = 26.24, ["Fly|Ride"] = 106.61, ["Neon"] = 7.65, ["Mega"] = 127.94, ["Mega|Ride"] = 125.79}},
    ["rbxassetid://76735046136809"] = {name = "Frostbite Cub", prices = {["default"] = 29.82, ["Fly"] = 100.22, ["Ride"] = 63, ["Fly|Ride"] = 65.63, ["Neon"] = 158.71, ["Neon|Ride"] = 211.98, ["Neon|Fly|Ride"] = 365.54, ["Mega"] = 601.13, ["Mega|Ride"] = 521.07, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://15684947715"] = {name = "Quokka", prices = {["default"] = 12.36, ["Ride"] = 71.44, ["Fly|Ride"] = 68.12, ["Neon"] = 91.77, ["Neon|Ride"] = 104.87, ["Neon|Fly|Ride"] = 213.21, ["Mega"] = 447.7, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 488.19}},
    ["rbxassetid://5721843001"] = {name = "Deinonychus", prices = {["default"] = 2.1, ["Fly"] = 34.64, ["Ride"] = 14.12, ["Fly|Ride"] = 30.54, ["Neon"] = 19.55, ["Neon|Ride"] = 19.15, ["Neon|Fly|Ride"] = 55.13, ["Mega"] = 142.86, ["Mega|Ride"] = 212.15, ["Mega|Fly|Ride"] = 185.07}},
    ["rbxassetid://16999461770"] = {name = "Inmate Capuchin Monkey", prices = {["default"] = 9.19, ["Ride"] = 45.2, ["Neon"] = 282.39, ["Neon|Fly|Ride"] = 367.5, ["Mega"] = 283.56, ["Mega|Ride"] = 369.9, ["Mega|Fly|Ride"] = 466.3}},
    ["rbxassetid://119664699815373"] = {name = "Frozen Penguin", prices = {["default"] = 2.1, ["Fly"] = 196.88, ["Ride"] = 19.69, ["Fly|Ride"] = 362.25, ["Neon"] = 7.69, ["Neon|Ride"] = 83.87, ["Neon|Fly|Ride"] = 142.86, ["Mega"] = 61.85, ["Mega|Fly"] = 127.94, ["Mega|Ride"] = 87.4, ["Mega|Fly|Ride"] = 141.75}},
    ["rbxassetid://5067924307"] = {name = "Business Monkey", prices = {["default"] = 17.07, ["Fly"] = 65.63, ["Ride"] = 21, ["Fly|Ride"] = 52.45, ["Neon"] = 182.3, ["Neon|Ride"] = 68.08, ["Neon|Fly|Ride"] = 210, ["Mega"] = 958.3, ["Mega|Ride"] = 932.57, ["Mega|Fly|Ride"] = 532.27}},
    ["rbxassetid://126192643157832"] = {name = "Manta Ray", prices = {["default"] = 41.57, ["Fly"] = 874.13, ["Ride"] = 66.94, ["Neon"] = 117.69, ["Mega"] = 426.39, ["Mega|Ride"] = 425.33, ["Mega|Fly|Ride"] = 767.21}},
    ["rbxassetid://4440866911"] = {name = "Silly Duck", prices = {["default"] = 41.99, ["Fly"] = 118.13, ["Ride"] = 65.54, ["Fly|Ride"] = 129.94, ["Neon"] = 297.88, ["Neon|Fly"] = 356.04, ["Neon|Ride"] = 246.75, ["Neon|Fly|Ride"] = 396.38, ["Mega|Ride"] = 1648.32, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://110544962124445"] = {name = "Cake Friend", prices = {["default"] = 55.13, ["Fly"] = 142.86, ["Ride"] = 78.59, ["Neon"] = 168, ["Neon|Ride"] = 181.25, ["Neon|Fly|Ride"] = 352.84, ["Mega"] = 604.4, ["Mega|Ride"] = 531.92, ["Mega|Fly|Ride"] = 598.35}},
    ["rbxassetid://16127157068"] = {name = "Rice Cake Rabbit", prices = {["default"] = 18.47, ["Ride"] = 78.89, ["Neon"] = 99.75, ["Neon|Ride"] = 141.96, ["Neon|Fly|Ride"] = 485.63, ["Mega"] = 1050, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 480.75}},
    ["rbxassetid://7734900613"] = {name = "Halloween Evil Dachshund", prices = {["default"] = 6.14, ["Fly"] = 57.73, ["Ride"] = 19.69, ["Fly|Ride"] = 77.44, ["Neon"] = 40.22, ["Neon|Fly"] = 420, ["Neon|Ride"] = 49.88, ["Neon|Fly|Ride"] = 122.85, ["Mega"] = 475.42, ["Mega|Ride"] = 318.73, ["Mega|Fly|Ride"] = 387.19}},
    ["rbxassetid://9664282145"] = {name = "Robot", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 12.99, ["Fly|Ride"] = 32, ["Neon"] = 3.86, ["Neon|Ride"] = 41.97, ["Neon|Fly|Ride"] = 42, ["Mega"] = 32, ["Mega|Fly"] = 142.86, ["Mega|Ride"] = 83.01, ["Mega|Fly|Ride"] = 142.86}},
    ["rbxassetid://3261465791"] = {name = "Pink Egg", prices = {["default"] = 1515.94}},
    ["rbxassetid://126725051633301"] = {name = "Headless Horse", prices = {["default"] = 18.23, ["Ride"] = 59.07, ["Fly|Ride"] = 85.3, ["Neon"] = 124.74, ["Neon|Fly"] = 190.82, ["Neon|Ride"] = 140.44, ["Neon|Fly|Ride"] = 136.5, ["Mega"] = 498.93, ["Mega|Ride"] = 374.07}},
    ["rbxassetid://88554799028713"] = {name = "Sneak Weasel", prices = {["default"] = 2.1, ["Ride"] = 10.5, ["Neon"] = 3.26, ["Neon|Ride"] = 59.7, ["Neon|Fly|Ride"] = 292.58, ["Mega"] = 24.62, ["Mega|Ride"] = 55.11, ["Mega|Fly|Ride"] = 135.39}},
    ["rbxassetid://14639008203"] = {name = "English Sheepdog", prices = {["default"] = 33.06, ["Ride"] = 61.09, ["Fly|Ride"] = 118.02, ["Neon"] = 105, ["Neon|Fly"] = 170.63, ["Neon|Ride"] = 114.07, ["Neon|Fly|Ride"] = 454.1, ["Mega"] = 511.66, ["Mega|Ride"] = 509.24, ["Mega|Fly|Ride"] = 724.65}},
    ["rbxassetid://133131190079833"] = {name = "Oakee", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Mega"] = 18.38}},
    ["rbxassetid://79856043024325"] = {name = "Chestnut Glyptodon", prices = {["default"] = 2.1, ["Neon"] = 3.93, ["Mega"] = 27.57, ["Mega|Ride"] = 105.4, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://12720028898"] = {name = "Hare", prices = {["default"] = 86.15, ["Ride"] = 126.47, ["Fly|Ride"] = 191.88, ["Neon"] = 459.38, ["Neon|Ride"] = 602.44, ["Neon|Fly|Ride"] = 635.08, ["Mega|Ride"] = 2257.68, ["Mega|Fly|Ride"] = 1968.74}},
    ["rbxassetid://16897788024"] = {name = "Capuchin Monkey", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 14.44, ["Fly|Ride"] = 156.22, ["Neon"] = 7.86, ["Neon|Ride"] = 36.26, ["Neon|Fly|Ride"] = 85.3, ["Mega"] = 60.31, ["Mega|Ride"] = 87.94, ["Mega|Fly|Ride"] = 213.21}},
    ["rbxassetid://121639546210522"] = {name = "Amber Butterfly", prices = {["default"] = 2.1, ["Fly"] = 21.2, ["Fly|Ride"] = 86.63, ["Neon"] = 5.25, ["Neon|Ride"] = 28.35, ["Neon|Fly|Ride"] = 106.61, ["Mega"] = 29.65, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 142.86}},
    ["rbxassetid://79005166120532"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 31.48, ["Neon"] = 2.1, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 32.31, ["Mega"] = 18.38, ["Mega|Ride"] = 74.65}},
    ["rbxassetid://138741319376538"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 10.5, ["Ride"] = 16.01, ["Neon"] = 6.98, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 85.24, ["Mega"] = 26.25, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 380.63}},
    ["rbxassetid://133558151150234"] = {name = "Black Widow", prices = {["default"] = 26.25, ["Ride"] = 57.58, ["Fly|Ride"] = 622.5, ["Neon"] = 198.28, ["Neon|Ride"] = 406.88, ["Neon|Fly|Ride"] = 638.51, ["Mega"] = 1398.87, ["Mega|Ride"] = 992.4, ["Mega|Fly|Ride"] = 1417.5}},
    ["rbxassetid://122945704087152"] = {name = "Chilling Spider", prices = {["default"] = 2.1, ["Ride"] = 32.82, ["Neon"] = 18.36, ["Neon|Ride"] = 109.59, ["Neon|Fly|Ride"] = 213.21, ["Mega"] = 196.88, ["Mega|Ride"] = 261.19, ["Mega|Fly|Ride"] = 314.47}},
    ["rbxassetid://1373237029"] = {name = "Big Head Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://2657668946"] = {name = "Cure All Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://1373237971"] = {name = "Grow Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4315743582"] = {name = "Honey Badger", prices = {["default"] = 334.69, ["Ride"] = 360.94, ["Fly|Ride"] = 569.22, ["Neon"] = 1312.5, ["Neon|Ride"] = 2131.9, ["Neon|Fly|Ride"] = 1235.66, ["Mega|Ride"] = 4049.53, ["Mega|Fly|Ride"] = 3148.69}},
    ["rbxassetid://1373208271"] = {name = "Hyperspeed Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4047157976"] = {name = "Fly Potion", prices = {["default"] = 55.99}},
    ["rbxassetid://3342628435"] = {name = "Ride Potion", prices = {["default"] = 39.38}},
    ["rbxassetid://1509389697"] = {name = "Adopt Me Boy Scooter", prices = {["default"] = 17.51}},
    ["rbxassetid://1509384540"] = {name = "Adopt Me Girl Scooter", prices = {["default"] = 14.44}},
    ["rbxassetid://1256627798"] = {name = "Adopt Me Snowboard 1", prices = {["default"] = 44.63}},
    ["rbxassetid://1256627585"] = {name = "Adopt Me Snowboard 2", prices = {["default"] = 131.25}},
    ["rbxassetid://2782643682"] = {name = "Axel", prices = {["default"] = 7.88}},
    ["rbxassetid://3009779146"] = {name = "Banana Car", prices = {["default"] = 11.74}},
    ["rbxassetid://1306904296"] = {name = "Bathtub", prices = {["default"] = 196.88}},
    ["rbxassetid://1307341557"] = {name = "Bethink Skateboard", prices = {["default"] = 20.88}},
    ["rbxassetid://908269395"] = {name = "Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://1509319125"] = {name = "Black Scooter", prices = {["default"] = 52.49}},
    ["rbxassetid://1306898658"] = {name = "Black Skateboard", prices = {["default"] = 5.92}},
    ["rbxassetid://1256625297"] = {name = "Black Snowboard", prices = {["default"] = 7.65}},
    ["rbxassetid://1266478264"] = {name = "Blue Neon Snowboard", prices = {["default"] = 210}},
    ["rbxassetid://4800244517"] = {name = "Blue Rider", prices = {["default"] = 2.1}},
    ["rbxassetid://1509318734"] = {name = "Blue Scooter", prices = {["default"] = 3.93}},
    ["rbxassetid://1306898360"] = {name = "Blue Skateboard", prices = {["default"] = 8.91}},
    ["rbxassetid://1256625905"] = {name = "Blue Snowboard", prices = {["default"] = 8.49}},
    ["rbxassetid://7165481985"] = {name = "Bubble Car", prices = {["default"] = 6.51}},
    ["rbxassetid://12115176522"] = {name = "Toxic Barrel", prices = {["default"] = 12.99}},
    ["rbxassetid://2657667116"] = {name = "Bunny Carriage", prices = {["default"] = 629.99}},
    ["rbxassetid://6475610034"] = {name = "Butterfly Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264167"] = {name = "Camper Van", prices = {["default"] = 2.1}},
    ["rbxassetid://2758237053"] = {name = "Car", prices = {["default"] = 2.1}},
    ["rbxassetid://14465252948"] = {name = "Super Jetpack", prices = {["default"] = 711.09}},
    ["rbxassetid://4754697599"] = {name = "Choo Choo Train", prices = {["default"] = 11.08}},
    ["rbxassetid://2408035766"] = {name = "Cloud", prices = {["default"] = 1353.19}},
    ["rbxassetid://5057099424"] = {name = "Clown Car", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099515"] = {name = "Clown Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2860616529"] = {name = "Convertible", prices = {["default"] = 104.98}},
    ["rbxassetid://4470750671"] = {name = "Cookie Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8203695278"] = {name = "Snowmobile", prices = {["default"] = 6.98}},
    ["rbxassetid://8243269978"] = {name = "Zamboni", prices = {["default"] = 2.1}},
    ["rbxassetid://1509385561"] = {name = "Cupcake Scooter", prices = {["default"] = 11.71}},
    ["rbxassetid://4822522305"] = {name = "Daisy Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8517689681"] = {name = "Landsailer", prices = {["default"] = 2.1}},
    ["rbxassetid://8566306089"] = {name = "Trireme", prices = {["default"] = 2.1}},
    ["rbxassetid://6504033614"] = {name = "Dino Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://1512774745"] = {name = "Doge Scooter", prices = {["default"] = 17.07}},
    ["rbxassetid://1307341942"] = {name = "Doge Skateboard", prices = {["default"] = 40.51}},
    ["rbxassetid://3486906742"] = {name = "Dogmobile", prices = {["default"] = 48.09}},
    ["rbxassetid://2880427418"] = {name = "Donut Cycle", prices = {["default"] = 19.2}},
    ["rbxassetid://3486907843"] = {name = "Donut Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2782643731"] = {name = "Douglas", prices = {["default"] = 11.82}},
    ["rbxassetid://1509391407"] = {name = "Duck Scooter", prices = {["default"] = 14.31}},
    ["rbxassetid://9291032374"] = {name = "Egg Delivery Machine", prices = {["default"] = 3.78}},
    ["rbxassetid://1509377123"] = {name = "Emoji Scooter", prices = {["default"] = 16.63}},
    ["rbxassetid://9973767611"] = {name = "Harvest Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://9973768669"] = {name = "Tractor", prices = {["default"] = 2.1}},
    ["rbxassetid://1307341332"] = {name = "Fidget Skateboard", prices = {["default"] = 61.69}},
    ["rbxassetid://1306904101"] = {name = "Fissy Skateboard", prices = {["default"] = 20.9}},
    ["rbxassetid://4823285384"] = {name = "Flower Wagon", prices = {["default"] = 13.12}},
    ["rbxassetid://7475653998"] = {name = "Fossil Paw Helicopter", prices = {["default"] = 2.1}},
    ["rbxassetid://9406027381"] = {name = "Starter Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://6475609765"] = {name = "Futuristic Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291832"] = {name = "Ghost Vehicle", prices = {["default"] = 1437.19}},
    ["rbxassetid://10905638416"] = {name = "Ancient Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760422"] = {name = "Bat Face Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://10919870588"] = {name = "Dapper Friend Carrier", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760559"] = {name = "Dirt Bike Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10967588257"] = {name = "Hot Tub Muscle Car", prices = {["default"] = 36.74}},
    ["rbxassetid://10905207734"] = {name = "Soapy Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9037078630"] = {name = "Horse And Carriage", prices = {["default"] = 299.81}},
    ["rbxassetid://10913434990"] = {name = "Unstable Triangle Car", prices = {["default"] = 3.34}},
    ["rbxassetid://8979306571"] = {name = "Wizard Caravan", prices = {["default"] = 2.63}},
    ["rbxassetid://1512770654"] = {name = "Glass Scooter", prices = {["default"] = 7.87}},
    ["rbxassetid://1306903971"] = {name = "Glass Skateboard", prices = {["default"] = 6.56}},
    ["rbxassetid://1256627375"] = {name = "Glass Snowboard", prices = {["default"] = 138.54}},
    ["rbxassetid://1064481531"] = {name = "GoKart", prices = {["default"] = 194.25}},
    ["rbxassetid://1509326491"] = {name = "Gold Scooter", prices = {["default"] = 10.5}},
    ["rbxassetid://1306902802"] = {name = "Gold Skateboard", prices = {["default"] = 7.38}},
    ["rbxassetid://1265129435"] = {name = "Gold Snowboard", prices = {["default"] = 709.93}},
    ["rbxassetid://12519249137"] = {name = "Bumper Car", prices = {["default"] = 2.1}},
    ["rbxassetid://12519249424"] = {name = "Circus Ball Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265134428"] = {name = "Green Neon Snowboard", prices = {["default"] = 183.75}},
    ["rbxassetid://7839195952"] = {name = "Halloween Black Ponycycle", prices = {["default"] = 10.5}},
    ["rbxassetid://11119263404"] = {name = "Headless Horseman's Biplane", prices = {["default"] = 4.68}},
    ["rbxassetid://10920073281"] = {name = "Throwing Knife Target", prices = {["default"] = 2.1}},
    ["rbxassetid://10920073157"] = {name = "Shadow Rider", prices = {["default"] = 7.86}},
    ["rbxassetid://11125166616"] = {name = "Unicorn Zombie Ponycycle", prices = {["default"] = 6.57}},
    ["rbxassetid://2848331544"] = {name = "Heart Hoverboard", prices = {["default"] = 7.47}},
    ["rbxassetid://2657670919"] = {name = "Horse Cycle", prices = {["default"] = 118.13}},
    ["rbxassetid://3163531592"] = {name = "Traveling House", prices = {["default"] = 54.38}},
    ["rbxassetid://4382798606"] = {name = "Hoverboard", prices = {["default"] = 7.88}},
    ["rbxassetid://6475613264"] = {name = "Hovercar", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807001"] = {name = "Human Bubble", prices = {["default"] = 2.1}},
    ["rbxassetid://4588192578"] = {name = "Ice Cream Truck", prices = {["default"] = 22.32}},
    ["rbxassetid://4470749585"] = {name = "Ice Queen Sleigh", prices = {["default"] = 5.24}},
    ["rbxassetid://1509333762"] = {name = "Ice Scooter", prices = {["default"] = 8.21}},
    ["rbxassetid://1265129203"] = {name = "Ice Snowboard", prices = {["default"] = 656.25}},
    ["rbxassetid://6504033516"] = {name = "Imagination Box", prices = {["default"] = 6.57}},
    ["rbxassetid://10619155042"] = {name = "Street Racer", prices = {["default"] = 10.22}},
    ["rbxassetid://2749267159"] = {name = "Limo", prices = {["default"] = 2.1}},
    ["rbxassetid://8665606953"] = {name = "Dragon Train", prices = {["default"] = 133.54}},
    ["rbxassetid://11758583286"] = {name = "Crescent Moon Car", prices = {["default"] = 112.87}},
    ["rbxassetid://6276452323"] = {name = "Lunar Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://7165482478"] = {name = "Magical Girl Car", prices = {["default"] = 7.95}},
    ["rbxassetid://7368045552"] = {name = "Magical Princess Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1306902978"] = {name = "Melon Skateboard", prices = {["default"] = 11.37}},
    ["rbxassetid://3009779540"] = {name = "Monocycle", prices = {["default"] = 26.25}},
    ["rbxassetid://1512742703"] = {name = "Mono-Moped", prices = {["default"] = 63}},
    ["rbxassetid://2758236960"] = {name = "Moped", prices = {["default"] = 14.44}},
    ["rbxassetid://2758237011"] = {name = "Motorcycle", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264226"] = {name = "Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://1509342852"] = {name = "Neon Black Scooter", prices = {["default"] = 22148.36}},
    ["rbxassetid://1306911569"] = {name = "Neon Black Skateboard", prices = {["default"] = 85.09}},
    ["rbxassetid://1509338320"] = {name = "Neon Blue Scooter", prices = {["default"] = 51.12}},
    ["rbxassetid://1306907175"] = {name = "Neon Blue Skateboard", prices = {["default"] = 28.88}},
    ["rbxassetid://1509342200"] = {name = "Neon Green Scooter", prices = {["default"] = 26.23}},
    ["rbxassetid://1306907671"] = {name = "Neon Green Skateboard", prices = {["default"] = 106.61}},
    ["rbxassetid://1509338451"] = {name = "Neon Orange Scooter", prices = {["default"] = 19.69}},
    ["rbxassetid://1306907450"] = {name = "Neon Orange Skateboard", prices = {["default"] = 20.98}},
    ["rbxassetid://1509339156"] = {name = "Neon Pink Scooter", prices = {["default"] = 64.32}},
    ["rbxassetid://1306911771"] = {name = "Neon Pink Skateboard", prices = {["default"] = 85.24}},
    ["rbxassetid://1509341495"] = {name = "Neon Red Scooter", prices = {["default"] = 22.32}},
    ["rbxassetid://1306907886"] = {name = "Neon Red Skateboard", prices = {["default"] = 74.94}},
    ["rbxassetid://1256625563"] = {name = "Orange Neon Snowboard", prices = {["default"] = 64.32}},
    ["rbxassetid://1509340494"] = {name = "Neon White Scooter", prices = {["default"] = 34.13}},
    ["rbxassetid://1309919907"] = {name = "Neon White Skateboard", prices = {["default"] = 26.25}},
    ["rbxassetid://2860616613"] = {name = "Offroader", prices = {["default"] = 2.1}},
    ["rbxassetid://1265130049"] = {name = "Pink Neon Snowboard", prices = {["default"] = 216.57}},
    ["rbxassetid://1509329807"] = {name = "Pink Scooter", prices = {["default"] = 3.7}},
    ["rbxassetid://1306898507"] = {name = "Pink Skateboard", prices = {["default"] = 6.35}},
    ["rbxassetid://4361545125"] = {name = "Pizza Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://7368040075"] = {name = "Plant Powered Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9837424665"] = {name = "Rainbow Trail Magic Carpet", prices = {["default"] = 6.57}},
    ["rbxassetid://2854601262"] = {name = "Prince Carriage", prices = {["default"] = 5.25}},
    ["rbxassetid://2854601314"] = {name = "Princess Carriage", prices = {["default"] = 17.07}},
    ["rbxassetid://4115248893"] = {name = "Pumpkin Carriage", prices = {["default"] = 56.44}},
    ["rbxassetid://7475654312"] = {name = "Racing Monoplane", prices = {["default"] = 2.1}},
    ["rbxassetid://10967874847"] = {name = "Galleon", prices = {["default"] = 2.1}},
    ["rbxassetid://10967808228"] = {name = "Old Sail Boat", prices = {["default"] = 2.41}},
    ["rbxassetid://8481992442"] = {name = "RGB Monster Truck", prices = {["default"] = 2.63}},
    ["rbxassetid://8481992324"] = {name = "RGB UFO", prices = {["default"] = 7.01}},
    ["rbxassetid://5882026006"] = {name = "Ribcage Carriage", prices = {["default"] = 5.25}},
    ["rbxassetid://1265128894"] = {name = "Roblox Snowboard", prices = {["default"] = 706.13}},
    ["rbxassetid://4797807111"] = {name = "Rocket Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://7368052482"] = {name = "Rocket Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://1257419042"] = {name = "Rocket Sled", prices = {["default"] = 1395.09}},
    ["rbxassetid://4564588042"] = {name = "Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601162"] = {name = "Royal Carriage", prices = {["default"] = 13.13}},
    ["rbxassetid://13741294258"] = {name = "Giant Cheetah Mount", prices = {["default"] = 531.56}},
    ["rbxassetid://4470749525"] = {name = "Santa's Sleigh", prices = {["default"] = 777.54}},
    ["rbxassetid://4470749209"] = {name = "Sled", prices = {["default"] = 2.1}},
    ["rbxassetid://9342853829"] = {name = "Snow Plow", prices = {["default"] = 2.1}},
    ["rbxassetid://9343367876"] = {name = "Tundra Exploration Machine", prices = {["default"] = 2.63}},
    ["rbxassetid://1265142495"] = {name = "Snow Snowboard", prices = {["default"] = 236.25}},
    ["rbxassetid://7165482648"] = {name = "Speedboat", prices = {["default"] = 2.1}},
    ["rbxassetid://12719600101"] = {name = "Daisymobile", prices = {["default"] = 27.57}},
    ["rbxassetid://12792507038"] = {name = "Flower Truck", prices = {["default"] = 130.06}},
    ["rbxassetid://12996592162"] = {name = "Lavender Teapot Carriage", prices = {["default"] = 19.52}},
    ["rbxassetid://12917527253"] = {name = "Rabbit Helicopter", prices = {["default"] = 26.73}},
    ["rbxassetid://12996592079"] = {name = "Rose Petal Carriage", prices = {["default"] = 56.68}},
    ["rbxassetid://12996592010"] = {name = "Royal Crown Carriage", prices = {["default"] = 20.72}},
    ["rbxassetid://6504033423"] = {name = "Squirrel Car", prices = {["default"] = 6.41}},
    ["rbxassetid://6798176757"] = {name = "Standard Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://6797010981"] = {name = "Standard Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10224002323"] = {name = "Emperor's Chariot", prices = {["default"] = 11.48}},
    ["rbxassetid://10202931873"] = {name = "Orchid Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://10202932215"] = {name = "Hovercraft", prices = {["default"] = 2.1}},
    ["rbxassetid://10224209770"] = {name = "Planetary Core Car", prices = {["default"] = 2.1}},
    ["rbxassetid://10203332627"] = {name = "Medieval Wagon", prices = {["default"] = 2.1}},
    ["rbxassetid://13607580379"] = {name = "Beach Buggy", prices = {["default"] = 4.87}},
    ["rbxassetid://13683681091"] = {name = "Beachgoer", prices = {["default"] = 2.1}},
    ["rbxassetid://3579315827"] = {name = "Surfboard", prices = {["default"] = 2.1}},
    ["rbxassetid://3186425945"] = {name = "SUV", prices = {["default"] = 2.63}},
    ["rbxassetid://1614139188"] = {name = "Multi-Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8727492188"] = {name = "Black Cab", prices = {["default"] = 2.1}},
    ["rbxassetid://8727477150"] = {name = "Yellow Taxi Cab", prices = {["default"] = 3.94}},
    ["rbxassetid://2783002443"] = {name = "Tiffany", prices = {["default"] = 9.19}},
    ["rbxassetid://3206264796"] = {name = "Tiny Convertible", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671636"] = {name = "Unicorn Cycle", prices = {["default"] = 1172.06}},
    ["rbxassetid://3142180107"] = {name = "Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231299"] = {name = "Bicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506670"] = {name = "Family Car", prices = {["default"] = 2.1}},
    ["rbxassetid://8925104785"] = {name = "Gyrocopter", prices = {["default"] = 20.1}},
    ["rbxassetid://8859231666"] = {name = "Classic Helicopter", prices = {["default"] = 2.63}},
    ["rbxassetid://8860682054"] = {name = "Classic Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231811"] = {name = "Motorbike", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506795"] = {name = "Off-Road Car", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506884"] = {name = "Open Top Speeder", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231943"] = {name = "Classic Airplane", prices = {["default"] = 2.1}},
    ["rbxassetid://9108507006"] = {name = "Sports Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8859232022"] = {name = "Tandem Bicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265135075"] = {name = "White Neon Snowboard", prices = {["default"] = 1048.69}},
    ["rbxassetid://1509328859"] = {name = "White Scooter", prices = {["default"] = 3.93}},
    ["rbxassetid://1306898856"] = {name = "White Skateboard", prices = {["default"] = 6.5}},
    ["rbxassetid://1256624956"] = {name = "White Snowboard", prices = {["default"] = 14.44}},
    ["rbxassetid://7165482807"] = {name = "Wing Trunk Car", prices = {["default"] = 24.94}},
    ["rbxassetid://8080952782"] = {name = "Festive Deliveries Present Truck", prices = {["default"] = 59.07}},
    ["rbxassetid://8190703270"] = {name = "Festive Deliveries Sleigh", prices = {["default"] = 10.5}},
    ["rbxassetid://7975097837"] = {name = "Festive Ice Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://8190703329"] = {name = "Toy Rescue Helicopter", prices = {["default"] = 7.87}},
    ["rbxassetid://11697121962"] = {name = "Candy Snowmobile", prices = {["default"] = 13}},
    ["rbxassetid://11574949668"] = {name = "Giant Snowball", prices = {["default"] = 45.85}},
    ["rbxassetid://11764928443"] = {name = "Gingerbread Sleigh", prices = {["default"] = 139.9}},
    ["rbxassetid://11706055135"] = {name = "Husky Sled", prices = {["default"] = 105}},
    ["rbxassetid://11466900358"] = {name = "Icebreaker Ship", prices = {["default"] = 2.1}},
    ["rbxassetid://11768005537"] = {name = "Ice Plane", prices = {["default"] = 10.45}},
    ["rbxassetid://11706157454"] = {name = "Snowblower Toboggan", prices = {["default"] = 5.91}},
    ["rbxassetid://11582939967"] = {name = "Strawberry Shortcake Skates", prices = {["default"] = 2.43}},
    ["rbxassetid://11582928541"] = {name = "Strawberry Shortcake Unicycle", prices = {["default"] = 5.25}},
    ["rbxassetid://4797807321"] = {name = "Witch's Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1509321524"] = {name = "Wood Scooter", prices = {["default"] = 5.24}},
    ["rbxassetid://1306899055"] = {name = "Wood Skateboard", prices = {["default"] = 6.57}},
    ["rbxassetid://4361544852"] = {name = "Airplane Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4797806115"] = {name = "Angelic Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671618"] = {name = "Anna Rattle", prices = {["default"] = 3.42}},
    ["rbxassetid://4712355837"] = {name = "Astro Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4115251996"] = {name = "Axe Rattle", prices = {["default"] = 6.5}},
    ["rbxassetid://2657667102"] = {name = "Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779116"] = {name = "Balloons", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779170"] = {name = "Banana Plush", prices = {["default"] = 3.94}},
    ["rbxassetid://3009779233"] = {name = "Banana Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248143"] = {name = "Banjo", prices = {["default"] = 2.63}},
    ["rbxassetid://4470749845"] = {name = "Bauble Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468615"] = {name = "Briefcase Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907018"] = {name = "Bubblegum Machine Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046064"] = {name = "Bunny Plush", prices = {["default"] = 6.57}},
    ["rbxassetid://4470749083"] = {name = "Candle", prices = {["default"] = 2.1}},
    ["rbxassetid://6710107927"] = {name = "Candy Cannon", prices = {["default"] = 4987.5}},
    ["rbxassetid://3082046250"] = {name = "Carrot Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035756"] = {name = "Cat Plush", prices = {["default"] = 13.13}},
    ["rbxassetid://3009779289"] = {name = "Caticorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3082047003"] = {name = "Chick Plush", prices = {["default"] = 3.91}},
    ["rbxassetid://3082046215"] = {name = "Chocolate Bunny Balloon", prices = {["default"] = 8.55}},
    ["rbxassetid://1257271764"] = {name = "Christmas Cat Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://1257273388"] = {name = "Christmas Doge Rattle", prices = {["default"] = 31.49}},
    ["rbxassetid://4470749153"] = {name = "Cookie Dough Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://10979219546"] = {name = "Cotton Candy Stand", prices = {["default"] = 7.85}},
    ["rbxassetid://4115248463"] = {name = "Creepy Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035767"] = {name = "Croc Plush", prices = {["default"] = 4.69}},
    ["rbxassetid://4115248599"] = {name = "Crossbow Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468734"] = {name = "Cymbal Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://4822522594"] = {name = "Dandelion Propeller", prices = {["default"] = 2.45}},
    ["rbxassetid://4797806584"] = {name = "Didgeridoo", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779323"] = {name = "Donut Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3454109877"] = {name = "Donut Throw Toy", prices = {["default"] = 52.14}},
    ["rbxassetid://3486907555"] = {name = "Dragon Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779349"] = {name = "Duck Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046102"] = {name = "Easter Bunny Plush", prices = {["default"] = 7.86}},
    ["rbxassetid://1555803323"] = {name = "Egg Rattle", prices = {["default"] = 3.73}},
    ["rbxassetid://2408051109"] = {name = "Elephant Plush", prices = {["default"] = 6.41}},
    ["rbxassetid://4470750254"] = {name = "Elf Plush", prices = {["default"] = 3.81}},
    ["rbxassetid://2657668953"] = {name = "Elf Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://5882028408"] = {name = "Eyeball Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035763"] = {name = "Fancy Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052395"] = {name = "Fancy Umbrella", prices = {["default"] = 3.44}},
    ["rbxassetid://3009779377"] = {name = "Flower Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291815"] = {name = "Flying Broomstick", prices = {["default"] = 4507.79}},
    ["rbxassetid://3454109803"] = {name = "Football Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://7368042855"] = {name = "Galaxy Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749638"] = {name = "Gift Throw Toy", prices = {["default"] = 2.63}},
    ["rbxassetid://1310513344"] = {name = "Glider", prices = {["default"] = 65.63}},
    ["rbxassetid://6936627177"] = {name = "Golden Maned Unicorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3142180004"] = {name = "Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907282"] = {name = "Griffin Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://1419098937"] = {name = "Heart Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://1419099271"] = {name = "Heart Plushie", prices = {["default"] = 3.92}},
    ["rbxassetid://2848331436"] = {name = "Heart Rattle", prices = {["default"] = 49.88}},
    ["rbxassetid://2657670910"] = {name = "Horse Plush", prices = {["default"] = 3.93}},
    ["rbxassetid://3818347838"] = {name = "Hotdog Stand", prices = {["default"] = 5.25}},
    ["rbxassetid://1555807694"] = {name = "Hugging Egg", prices = {["default"] = 91.86}},
    ["rbxassetid://4470749277"] = {name = "Ice Club Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779419"] = {name = "Ice Cream Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4361546643"] = {name = "Ice Cream Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749342"] = {name = "Ice Pick Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052390"] = {name = "Inflatable Sword", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051119"] = {name = "Jackhammer", prices = {["default"] = 2.1}},
    ["rbxassetid://3486908136"] = {name = "Kangaroo Pogo", prices = {["default"] = 4.29}},
    ["rbxassetid://4822522509"] = {name = "Lavender Bundle", prices = {["default"] = 2.1}},
    ["rbxassetid://3523677453"] = {name = "Lemonade Stand", prices = {["default"] = 3.87}},
    ["rbxassetid://6475613071"] = {name = "Lime Slice Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051107"] = {name = "Llama Plush", prices = {["default"] = 6.57}},
    ["rbxassetid://4661940658"] = {name = "Magic House Door", prices = {["default"] = 39.37}},
    ["rbxassetid://3009779472"] = {name = "Marsh Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779496"] = {name = "Marsh Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099190"] = {name = "Monkey Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099046"] = {name = "Monkey Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779607"] = {name = "Octopus Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://4470749788"] = {name = "Ornament Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670921"] = {name = "Phoenix Plush", prices = {["default"] = 10.5}},
    ["rbxassetid://7368034465"] = {name = "Pink Cat Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544972"] = {name = "Plunger Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051114"] = {name = "Puppy Plush", prices = {["default"] = 4.59}},
    ["rbxassetid://3082046011"] = {name = "Rabbit Rattle", prices = {["default"] = 2.57}},
    ["rbxassetid://2408055079"] = {name = "Rainbow Wand", prices = {["default"] = 8.55}},
    ["rbxassetid://4470749750"] = {name = "Reindeer Leash", prices = {["default"] = 4.29}},
    ["rbxassetid://3009779583"] = {name = "Rocket Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749474"] = {name = "Santa Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750189"] = {name = "Santa Rattle", prices = {["default"] = 3.75}},
    ["rbxassetid://5061468835"] = {name = "Scroll Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://6475612857"] = {name = "Shuttle Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5882028350"] = {name = "Skull Drum", prices = {["default"] = 5.25}},
    ["rbxassetid://4470749413"] = {name = "Sleigh Bells Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://6059308940"] = {name = "Snowball Launcher", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671626"] = {name = "Snowman Plush", prices = {["default"] = 3.93}},
    ["rbxassetid://4470749691"] = {name = "Snowman Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750120"] = {name = "Sock Chew Toy", prices = {["default"] = 3.92}},
    ["rbxassetid://2408052387"] = {name = "Squid Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://5061468930"] = {name = "Staff Ingredient", prices = {["default"] = 24.39}},
    ["rbxassetid://6768659222"] = {name = "Standard Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055085"] = {name = "Starpower Wand", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779638"] = {name = "Telescope Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4710374217"] = {name = "Tennis Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4464390422"] = {name = "Turkey Plush", prices = {["default"] = 3.94}},
    ["rbxassetid://3977264097"] = {name = "Unicorn Leash", prices = {["default"] = 5.25}},
    ["rbxassetid://3570154347"] = {name = "Unicorn Plush", prices = {["default"] = 98.44}},
    ["rbxassetid://2408055086"] = {name = "Wooden Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4155284126"] = {name = "Zombie Buffalo Plush", prices = {["default"] = 14.44}},
    ["rbxassetid://4880426741"] = {name = "Adventurer's Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426585"] = {name = "Adventurer's Sword", prices = {["default"] = 2.61}},
    ["rbxassetid://5726048254"] = {name = "Amber Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973461"] = {name = "Angel Wings", prices = {["default"] = 1243.82}},
    ["rbxassetid://6380734633"] = {name = "Antenna", prices = {["default"] = 2.1}},
    ["rbxassetid://4849972567"] = {name = "Aviators", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973554"] = {name = "Bat Wings", prices = {["default"] = 11.74}},
    ["rbxassetid://6380843886"] = {name = "Bee Hive", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734557"] = {name = "Bee Wings", prices = {["default"] = 3.91}},
    ["rbxassetid://4849973352"] = {name = "Beret", prices = {["default"] = 2.1}},
    ["rbxassetid://5881347869"] = {name = "Bewitched Hat", prices = {["default"] = 3.93}},
    ["rbxassetid://5415514537"] = {name = "Black 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415514707"] = {name = "Black Boots", prices = {["default"] = 14.43}},
    ["rbxassetid://5415514845"] = {name = "Black Cozy Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515017"] = {name = "Black Designer Backpack", prices = {["default"] = 8.49}},
    ["rbxassetid://4849975075"] = {name = "Black Fedora", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515284"] = {name = "Black Hightops", prices = {["default"] = 6.12}},
    ["rbxassetid://5415515507"] = {name = "Black Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426690"] = {name = "Black Scarf", prices = {["default"] = 7.88}},
    ["rbxassetid://5415515653"] = {name = "Black Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5444594385"] = {name = "Blue Butterfly Wings", prices = {["default"] = 31.5}},
    ["rbxassetid://4849980085"] = {name = "Blue Cat Ear Headphones", prices = {["default"] = 7.35}},
    ["rbxassetid://5415515800"] = {name = "Blue Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048365"] = {name = "Bone Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426624"] = {name = "Briefcase", prices = {["default"] = 2.1}},
    ["rbxassetid://6706595341"] = {name = "Bunny Ear Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975457"] = {name = "Buttoned Ushanka", prices = {["default"] = 6.04}},
    ["rbxassetid://4849978837"] = {name = "Buzz Off! Skateboard", prices = {["default"] = 2.1}},
    ["rbxassetid://5415516304"] = {name = "Cassette", prices = {["default"] = 10.54}},
    ["rbxassetid://4849975557"] = {name = "Chef Hat", prices = {["default"] = 15.26}},
    ["rbxassetid://6380734302"] = {name = "Cherry Earrings", prices = {["default"] = 6.41}},
    ["rbxassetid://6706591422"] = {name = "Chick Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://6706592723"] = {name = "Chick Hat", prices = {["default"] = 2.24}},
    ["rbxassetid://4849975633"] = {name = "Chicken Hat", prices = {["default"] = 31.49}},
    ["rbxassetid://4849972658"] = {name = "Clout Goggles", prices = {["default"] = 4.29}},
    ["rbxassetid://4849975702"] = {name = "Conductor Hat", prices = {["default"] = 4.87}},
    ["rbxassetid://4936545219"] = {name = "Cutlass", prices = {["default"] = 3.29}},
    ["rbxassetid://4849972740"] = {name = "Cyborg Shades", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037745"] = {name = "Daisy Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7601648534"] = {name = "Eco Blue Reusable Bottle Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542826699"] = {name = "Eco Blue Solar Panel Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810947"] = {name = "Eco Brown Branch Headphones", prices = {["default"] = 3.93}},
    ["rbxassetid://7542815049"] = {name = "Eco Brown Hiking Backpack", prices = {["default"] = 109.14}},
    ["rbxassetid://7542816175"] = {name = "Eco Green Leaf Afro", prices = {["default"] = 2.1}},
    ["rbxassetid://7542816369"] = {name = "Eco Green Leaf Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810810"] = {name = "Eco Orange Leaf Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542820583"] = {name = "Eco Orange Maple Cape", prices = {["default"] = 4.46}},
    ["rbxassetid://7542810709"] = {name = "Eco Orange Maple Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542817978"] = {name = "Eco Orange Maple Leaf Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://7542823324"] = {name = "Eco Orange Pumpkin Eyepatch", prices = {["default"] = 14.32}},
    ["rbxassetid://7542824283"] = {name = "Eco Orange Pumpkin Pie Wings", prices = {["default"] = 37.21}},
    ["rbxassetid://7542813412"] = {name = "Eco Red Cranberry Branch Wings", prices = {["default"] = 33.06}},
    ["rbxassetid://7542821672"] = {name = "Eco Red Mushroom Hood", prices = {["default"] = 3.29}},
    ["rbxassetid://6706593596"] = {name = "Egg Barrette", prices = {["default"] = 2.1}},
    ["rbxassetid://6706594347"] = {name = "Egg Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4850383048"] = {name = "Elf Hat", prices = {["default"] = 70.14}},
    ["rbxassetid://4849976006"] = {name = "Explorer Hat", prices = {["default"] = 3.44}},
    ["rbxassetid://4933495463"] = {name = "Eyepatch", prices = {["default"] = 2.1}},
    ["rbxassetid://6060998776"] = {name = "Festive Tree Hat", prices = {["default"] = 10.39}},
    ["rbxassetid://4853278462"] = {name = "Firey Aura", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979365"] = {name = "First Aid Bag", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976218"] = {name = "Flamenco Hat", prices = {["default"] = 3.62}},
    ["rbxassetid://6437127230"] = {name = "Flower Collar", prices = {["default"] = 3.68}},
    ["rbxassetid://6380734218"] = {name = "Flower Crown", prices = {["default"] = 4.69}},
    ["rbxassetid://5415517076"] = {name = "Flowery Hair Bow", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048455"] = {name = "Forgotten Flower", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734014"] = {name = "Froggy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://5415517473"] = {name = "Gold Chain", prices = {["default"] = 86.35}},
    ["rbxassetid://5415517604"] = {name = "Gold Circle Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://5415517745"] = {name = "Gold Tiara", prices = {["default"] = 3.94}},
    ["rbxassetid://4849979471"] = {name = "Golden Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730894"] = {name = "Goth Shoes", prices = {["default"] = 91.88}},
    ["rbxassetid://4849976420"] = {name = "Green Lotus", prices = {["default"] = 2.1}},
    ["rbxassetid://7368039312"] = {name = "Growing Flower Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4489907389"] = {name = "Halo", prices = {["default"] = 1050}},
    ["rbxassetid://5444594659"] = {name = "Handheld", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976512"] = {name = "Head Chef", prices = {["default"] = 170.63}},
    ["rbxassetid://5067924536"] = {name = "Head Tie", prices = {["default"] = 3.29}},
    ["rbxassetid://6404037642"] = {name = "Headband", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979572"] = {name = "Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521592"] = {name = "Hoop Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991420"] = {name = "Ice Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991330"] = {name = "Ice Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991245"] = {name = "Ice Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973617"] = {name = "Jade Moth Wings", prices = {["default"] = 19.69}},
    ["rbxassetid://4849979214"] = {name = "Jeff's Nametag", prices = {["default"] = 34.12}},
    ["rbxassetid://5415517859"] = {name = "Jetpack", prices = {["default"] = 2.49}},
    ["rbxassetid://5067924626"] = {name = "Kitsune Mask", prices = {["default"] = 6.41}},
    ["rbxassetid://4849973992"] = {name = "Lavender Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730364"] = {name = "Leaf Wings", prices = {["default"] = 156.19}},
    ["rbxassetid://6380730271"] = {name = "Leprechaun Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278902"] = {name = "Luggage", prices = {["default"] = 2.1}},
    ["rbxassetid://5067924890"] = {name = "Monkey King Crown", prices = {["default"] = 32.82}},
    ["rbxassetid://4849977086"] = {name = "Monocle", prices = {["default"] = 5.97}},
    ["rbxassetid://4849979887"] = {name = "Moon Tome", prices = {["default"] = 3.87}},
    ["rbxassetid://4849976759"] = {name = "Morion", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048545"] = {name = "Nautilus Shell Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976912"] = {name = "Ninja Headband", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037449"] = {name = "Orange Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727237"] = {name = "Orange Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977244"] = {name = "Party Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://5415523249"] = {name = "Pearl Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727177"] = {name = "Picnic Basket", prices = {["default"] = 2.63}},
    ["rbxassetid://5415518324"] = {name = "Pink 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518474"] = {name = "Pink Boots", prices = {["default"] = 3.94}},
    ["rbxassetid://5444594884"] = {name = "Pink Butterfly Wings", prices = {["default"] = 2.63}},
    ["rbxassetid://4849979637"] = {name = "Pink Cat Ear Headphones", prices = {["default"] = 45.94}},
    ["rbxassetid://5415518613"] = {name = "Pink Designer Backpack", prices = {["default"] = 5.9}},
    ["rbxassetid://4849972826"] = {name = "Pink Heart Glasses", prices = {["default"] = 54.38}},
    ["rbxassetid://5457768184"] = {name = "Pink Hightops", prices = {["default"] = 4.25}},
    ["rbxassetid://5415518811"] = {name = "Pink Instant Camera", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977427"] = {name = "Pink Lotus", prices = {["default"] = 2.1}},
    ["rbxassetid://5415520296"] = {name = "Pink Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977514"] = {name = "Pirate Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://5444711861"] = {name = "Platinum Tiara", prices = {["default"] = 13.91}},
    ["rbxassetid://4849977607"] = {name = "Propeller Hat", prices = {["default"] = 82.43}},
    ["rbxassetid://4849972928"] = {name = "Purple Heart Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727007"] = {name = "Purple Masquerade Mask", prices = {["default"] = 3.94}},
    ["rbxassetid://4849977695"] = {name = "Purple Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037362"] = {name = "Rain Boots", prices = {["default"] = 52.41}},
    ["rbxassetid://5415520831"] = {name = "Rain Hat", prices = {["default"] = 6.29}},
    ["rbxassetid://7498079214"] = {name = "RB Battles Trophy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977830"] = {name = "Red Beanie", prices = {["default"] = 2.1}},
    ["rbxassetid://6380847814"] = {name = "Red Masquerade Mask", prices = {["default"] = 3.94}},
    ["rbxassetid://5415520972"] = {name = "Red Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521183"] = {name = "Red Sneakers", prices = {["default"] = 2.63}},
    ["rbxassetid://4849973276"] = {name = "Reindeer Antlers", prices = {["default"] = 6.57}},
    ["rbxassetid://4933495361"] = {name = "Respectful Mustache", prices = {["default"] = 44.54}},
    ["rbxassetid://8151013513"] = {name = "RGB Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978102"] = {name = "Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495425"] = {name = "Ruff", prices = {["default"] = 14.44}},
    ["rbxassetid://4849978200"] = {name = "Sailor Cap", prices = {["default"] = 52.5}},
    ["rbxassetid://4850382817"] = {name = "Santa Hat", prices = {["default"] = 345.19}},
    ["rbxassetid://5881348094"] = {name = "Scythe", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278537"] = {name = "Shadow Aura", prices = {["default"] = 31.38}},
    ["rbxassetid://4849980009"] = {name = "Shadow Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973681"] = {name = "Shadow Wings", prices = {["default"] = 113.08}},
    ["rbxassetid://4849972466"] = {name = "Shark Fin", prices = {["default"] = 3.87}},
    ["rbxassetid://4849973100"] = {name = "Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://4849974099"] = {name = "Skeleton Shell", prices = {["default"] = 2.63}},
    ["rbxassetid://4849974434"] = {name = "Spike Collar", prices = {["default"] = 11.53}},
    ["rbxassetid://6380723429"] = {name = "Strawberry Hat", prices = {["default"] = 91.88}},
    ["rbxassetid://4849975162"] = {name = "Sun Tome", prices = {["default"] = 12.59}},
    ["rbxassetid://4849976090"] = {name = "Sushi Skateboard", prices = {["default"] = 21.15}},
    ["rbxassetid://4849976985"] = {name = "Turtle Shell", prices = {["default"] = 2.63}},
    ["rbxassetid://4849978035"] = {name = "Watermelon Backpack", prices = {["default"] = 6.12}},
    ["rbxassetid://5415522308"] = {name = "White Designer Backpack", prices = {["default"] = 7.18}},
    ["rbxassetid://5415522533"] = {name = "White Purse", prices = {["default"] = 2.49}},
    ["rbxassetid://4849979019"] = {name = "Windup Key", prices = {["default"] = 11.7}},
    ["rbxassetid://4849977314"] = {name = "Witch Hat", prices = {["default"] = 2.63}},
    ["rbxassetid://4849978608"] = {name = "Wizard Hat", prices = {["default"] = 6.12}},
    ["rbxassetid://5415522859"] = {name = "Yellow Designer Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://5415522973"] = {name = "Yellow Instant Camera", prices = {["default"] = 3.93}},
    ["rbxassetid://5415523115"] = {name = "Yellow Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277758"] = {name = "Airplane Stroller", prices = {["default"] = 18.38}},
    ["rbxassetid://2657667120"] = {name = "Baby Basket Stroller", prices = {["default"] = 49.88}},
    ["rbxassetid://2761277454"] = {name = "Balloon Stroller", prices = {["default"] = 3.6}},
    ["rbxassetid://3009779202"] = {name = "Banana Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046286"] = {name = "Bunny Stroller", prices = {["default"] = 37.32}},
    ["rbxassetid://3009779260"] = {name = "Cannon Stroller", prices = {["default"] = 2.63}},
    ["rbxassetid://3269748269"] = {name = "Car Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6475616233"] = {name = "Catapult Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248341"] = {name = "Cauldron Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051111"] = {name = "Cradle Stroller", prices = {["default"] = 39.37}},
    ["rbxassetid://4361544460"] = {name = "Crate Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3486905775"] = {name = "Dog House Stroller", prices = {["default"] = 3.94}},
    ["rbxassetid://1408016951"] = {name = "Double Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1406692267"] = {name = "Droplet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277656"] = {name = "Duck Stroller", prices = {["default"] = 31.39}},
    ["rbxassetid://3082046174"] = {name = "Easter Egg Stroller", prices = {["default"] = 22.32}},
    ["rbxassetid://2761277703"] = {name = "Egg Stroller", prices = {["default"] = 2100}},
    ["rbxassetid://4822522123"] = {name = "Flower Stroller", prices = {["default"] = 10.5}},
    ["rbxassetid://3009779395"] = {name = "French Fries Stroller", prices = {["default"] = 6.54}},
    ["rbxassetid://3082046130"] = {name = "Half Egg Stroller", prices = {["default"] = 27.46}},
    ["rbxassetid://3486906113"] = {name = "Hatched Egg Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2848462165"] = {name = "Heart Stroller", prices = {["default"] = 288.75}},
    ["rbxassetid://6475613319"] = {name = "High Heel Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6967530077"] = {name = "Hover Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670917"] = {name = "Ice Cream Stroller", prices = {["default"] = 15.74}},
    ["rbxassetid://3486906383"] = {name = "Kangaroo Stroller", prices = {["default"] = 7.88}},
    ["rbxassetid://7368046225"] = {name = "Lunar Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936630605"] = {name = "Magic Carpet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936629525"] = {name = "Magic Moon Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6309085791"] = {name = "Palanquin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936631399"] = {name = "Pelican Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670918"] = {name = "Pizza Stroller", prices = {["default"] = 9.19}},
    ["rbxassetid://3009779443"] = {name = "Popsicle Stroller", prices = {["default"] = 4.87}},
    ["rbxassetid://6936628317"] = {name = "Princess Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://5882036757"] = {name = "Pumpkin Stroller", prices = {["default"] = 3.94}},
    ["rbxassetid://2408052388"] = {name = "Quad Stroller", prices = {["default"] = 284.1}},
    ["rbxassetid://2408035750"] = {name = "Race Car Stroller", prices = {["default"] = 72.19}},
    ["rbxassetid://6710108407"] = {name = "Rainbow Stroller", prices = {["default"] = 57.66}},
    ["rbxassetid://4470748252"] = {name = "Reindeer Stroller", prices = {["default"] = 7.88}},
    ["rbxassetid://8526099597"] = {name = "RGB Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2981204560"] = {name = "Rocket Ship Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://13986982302"] = {name = "Shopping Cart Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936628967"] = {name = "Teacup Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2982964426"] = {name = "Throne Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671637"] = {name = "Trike Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544584"] = {name = "Triple Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277803"] = {name = "Unicorn Stroller", prices = {["default"] = 119.44}},
    ["rbxassetid://2466291803"] = {name = "Vampire Stroller", prices = {["default"] = 106.32}},
    ["rbxassetid://3066606234"] = {name = "Wheelbarrow Stroller", prices = {["default"] = 2.63}},
    ["rbxassetid://113061955717247"] = {name = "Admin Abuse Box", prices = {["default"] = 2.1}},
    ["rbxassetid://5888839551"] = {name = "Bat Box", prices = {["default"] = 52.42}},
    ["rbxassetid://4510471983"] = {name = "Golden Gift", prices = {["default"] = 707.42}},
    ["rbxassetid://5057100696"] = {name = "Monkey Box", prices = {["default"] = 167.99}},
    ["rbxassetid://6240246974"] = {name = "Ox Box", prices = {["default"] = 13.07}},
    ["rbxassetid://5067925110"] = {name = "Premium Monkey Box", prices = {["default"] = 1398.87}},
    ["rbxassetid://4621220017"] = {name = "Rat Box", prices = {["default"] = 556.49}},
    ["rbxassetid://8604215904"] = {name = "RGB Reward Box", prices = {["default"] = 2.61}},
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