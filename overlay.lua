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
    ["rbxassetid://137637490639925"] = {name = "Royal Mistletroll", prices = {["default"] = 565.47, ["Fly"] = 989.04, ["Ride"] = 492.19, ["Fly|Ride"] = 792.07, ["Neon|Ride"] = 2824.11, ["Neon|Fly|Ride"] = 2362.5, ["Mega|Fly|Ride"] = 26250}},
    ["rbxassetid://140355753768438"] = {name = "Moonbeam Peacock", prices = {["default"] = 346.5, ["Fly"] = 553.73, ["Ride"] = 343.88, ["Fly|Ride"] = 392.24, ["Neon|Ride"] = 2231.25, ["Neon|Fly|Ride"] = 3062.36}},
    ["rbxassetid://18117855573"] = {name = "Balloon Unicorn", prices = {["default"] = 5978.58, ["Ride"] = 5865.57, ["Fly|Ride"] = 4777.5, ["Neon|Fly|Ride"] = 19031.25, ["Mega|Fly|Ride"] = 63534.17}},
    ["rbxassetid://75782719698946"] = {name = "Red Dutch Guinea Pig", prices = {["default"] = 118.13, ["Ride"] = 170.63, ["Fly|Ride"] = 239.32, ["Neon"] = 682.5, ["Neon|Ride"] = 501.64, ["Neon|Fly|Ride"] = 1129.87, ["Mega|Fly|Ride"] = 2625}},
    ["rbxassetid://5067924142"] = {name = "Albino Monkey", prices = {["default"] = 518.44, ["Ride"] = 523.66, ["Fly|Ride"] = 523.67, ["Neon|Ride"] = 2058.39, ["Neon|Fly|Ride"] = 1404.38, ["Mega|Fly|Ride"] = 4711.88}},
    ["rbxassetid://108312620331321"] = {name = "Villain Gibbon", prices = {["default"] = 7.87, ["Fly"] = 84.73, ["Ride"] = 28.18, ["Fly|Ride"] = 82.62, ["Neon"] = 42.21, ["Neon|Ride"] = 99.6, ["Neon|Fly|Ride"] = 147.2, ["Mega"] = 190.61, ["Mega|Ride"] = 461.34, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://17255958862"] = {name = "Alicorn", prices = {["default"] = 2.63, ["Fly"] = 38.66, ["Ride"] = 23.62, ["Fly|Ride"] = 63, ["Neon"] = 15.75, ["Neon|Fly"] = 63.55, ["Neon|Ride"] = 40.25, ["Neon|Fly|Ride"] = 102.38, ["Mega"] = 89.23, ["Mega|Fly"] = 303.19, ["Mega|Ride"] = 141.63, ["Mega|Fly|Ride"] = 241.5}},
    ["rbxassetid://90170598608675"] = {name = "Moonbeam Butterfly", prices = {["default"] = 87.07, ["Fly"] = 84, ["Ride"] = 288.75, ["Fly|Ride"] = 169.44, ["Neon"] = 544.69, ["Neon|Fly"] = 847.14, ["Neon|Ride"] = 603.75, ["Neon|Fly|Ride"] = 622.13, ["Mega"] = 1845.36, ["Mega|Ride"] = 1906.04, ["Mega|Fly|Ride"] = 2117.82}},
    ["rbxassetid://7126722445"] = {name = "Goldhorn", prices = {["default"] = 30.01, ["Fly"] = 48.72, ["Ride"] = 39.38, ["Fly|Ride"] = 69.45, ["Neon"] = 203.44, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 205.17, ["Mega"] = 2100, ["Mega|Ride"] = 2730, ["Mega|Fly|Ride"] = 740.25}},
    ["rbxassetid://13186021971"] = {name = "Cuddly Candle", prices = {["default"] = 15.47, ["Fly"] = 57.2, ["Ride"] = 27.54, ["Fly|Ride"] = 70.88, ["Neon"] = 131.33, ["Neon|Ride"] = 84.73, ["Neon|Fly|Ride"] = 183.75, ["Mega|Ride"] = 690.42, ["Mega|Fly|Ride"] = 675.28}},
    ["rbxassetid://14146196672"] = {name = "Gargoyle", prices = {["default"] = 26.18, ["Fly"] = 138.45, ["Ride"] = 44.63, ["Fly|Ride"] = 85.32, ["Neon"] = 223.77, ["Neon|Ride"] = 155.73, ["Neon|Fly|Ride"] = 308.44, ["Mega|Ride"] = 918.08, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://129762233626342"] = {name = "Royal Moon Egg", prices = {["default"] = 64.32}},
    ["rbxassetid://89693546199400"] = {name = "Cupid Dragon", prices = {["default"] = 328.13, ["Fly"] = 387.19, ["Ride"] = 328.13, ["Fly|Ride"] = 354.38, ["Neon|Fly|Ride"] = 1306.71, ["Mega|Fly|Ride"] = 4009.69}},
    ["rbxassetid://8665606875"] = {name = "Dancing Dragon", prices = {["default"] = 105, ["Fly"] = 105, ["Ride"] = 98.43, ["Fly|Ride"] = 118.13, ["Neon"] = 1412.59, ["Neon|Ride"] = 559.12, ["Neon|Fly|Ride"] = 420, ["Mega|Fly|Ride"] = 1866.12}},
    ["rbxassetid://110411427278536"] = {name = "Huntsman Robin", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Fly|Ride"] = 62.3, ["Neon"] = 14.43, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 80.03, ["Mega"] = 89.25, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 282.71}},
    ["rbxassetid://10925517718"] = {name = "Lava Dragon", prices = {["default"] = 99.56, ["Fly"] = 173.25, ["Ride"] = 126.03, ["Fly|Ride"] = 144.38, ["Neon"] = 615.93, ["Neon|Ride"] = 466.98, ["Neon|Fly|Ride"] = 395.52, ["Mega|Fly|Ride"] = 1967.44}},
    ["rbxassetid://4797806482"] = {name = "Diamond Griffin", prices = {["default"] = 2.63, ["Fly"] = 21, ["Ride"] = 17.33, ["Fly|Ride"] = 36.75, ["Neon"] = 16.43, ["Neon|Fly"] = 105.91, ["Neon|Ride"] = 44.49, ["Neon|Fly|Ride"] = 105, ["Mega"] = 129.94, ["Mega|Ride"] = 282.75, ["Mega|Fly|Ride"] = 2541.38}},
    ["rbxassetid://122648024705835"] = {name = "Scarebear", prices = {["default"] = 22.18, ["Fly"] = 65.63, ["Ride"] = 34.13, ["Fly|Ride"] = 107.63, ["Neon"] = 118.13, ["Neon|Ride"] = 87.28, ["Neon|Fly|Ride"] = 216.57, ["Mega"] = 756.84, ["Mega|Ride"] = 616.27, ["Mega|Fly|Ride"] = 672.41}},
    ["rbxassetid://13104102169"] = {name = "Danger Egg", prices = {["default"] = 48.57}},
    ["rbxassetid://133163961974577"] = {name = "2D Doggy", prices = {["default"] = 59.76, ["Ride"] = 124.69, ["Neon"] = 303.51, ["Neon|Ride"] = 419.34, ["Mega"] = 1978.05, ["Mega|Fly|Ride"] = 1384.02}},
    ["rbxassetid://126071806166898"] = {name = "Evil Chick", prices = {["default"] = 7.88, ["Fly"] = 393.75, ["Ride"] = 26.23, ["Fly|Ride"] = 115.5, ["Neon"] = 61.69, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 228.37, ["Neon|Fly|Ride"] = 224.51, ["Mega"] = 1679.47, ["Mega|Ride"] = 282.75, ["Mega|Fly|Ride"] = 576.69}},
    ["rbxassetid://5721843247"] = {name = "Dodo", prices = {["default"] = 26.25, ["Fly"] = 70.96, ["Ride"] = 39.38, ["Fly|Ride"] = 95.82, ["Neon"] = 157.87, ["Neon|Fly"] = 211.79, ["Neon|Ride"] = 152.29, ["Neon|Fly|Ride"] = 197.02, ["Mega"] = 1681.32, ["Mega|Fly|Ride"] = 721.88}},
    ["rbxassetid://119640582603552"] = {name = "Violet Butterfly", prices = {["default"] = 42, ["Fly"] = 59.07, ["Ride"] = 65.63, ["Fly|Ride"] = 154.56, ["Neon"] = 210, ["Neon|Ride"] = 168.83, ["Neon|Fly|Ride"] = 307.96, ["Mega"] = 1923.78, ["Mega|Ride"] = 1247.4, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://16088264958"] = {name = "Volcanic Rhino", prices = {["default"] = 31.49, ["Ride"] = 22.32, ["Fly|Ride"] = 120.1, ["Neon"] = 277.45, ["Neon|Ride"] = 194.85, ["Neon|Fly|Ride"] = 282.75, ["Mega"] = 706.3, ["Mega|Ride"] = 744.79, ["Mega|Fly|Ride"] = 692.53}},
    ["rbxassetid://75251818654427"] = {name = "Apple Owl", prices = {["default"] = 32.82, ["Ride"] = 75.78, ["Fly|Ride"] = 104.85, ["Neon"] = 199.06, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 423.63, ["Mega|Ride"] = 3176.73, ["Mega|Fly|Ride"] = 1200.81}},
    ["rbxassetid://3181727433"] = {name = "Dragon", prices = {["default"] = 3.81, ["Fly"] = 21.19, ["Ride"] = 17.07, ["Fly|Ride"] = 45.57, ["Neon"] = 26.7, ["Neon|Fly"] = 46.61, ["Neon|Ride"] = 37.98, ["Neon|Fly|Ride"] = 70.88, ["Mega"] = 98.44, ["Mega|Fly"] = 168.14, ["Mega|Ride"] = 132.93, ["Mega|Fly|Ride"] = 209.99}},
    ["rbxassetid://121496682360324"] = {name = "Sugar Axolotl", prices = {["default"] = 252, ["Ride"] = 273.72, ["Fly|Ride"] = 308.16, ["Neon"] = 1524.84, ["Neon|Ride"] = 1412.59, ["Neon|Fly|Ride"] = 1560.84, ["Mega"] = 10589.03, ["Mega|Fly|Ride"] = 5005.45}},
    ["rbxassetid://11694854226"] = {name = "Shetland Pony Light Brown", prices = {["default"] = 8.99, ["Ride"] = 30.73, ["Fly|Ride"] = 127.09, ["Neon"] = 210.74, ["Neon|Ride"] = 265.8, ["Neon|Fly|Ride"] = 316.63, ["Mega"] = 706.3, ["Mega|Ride"] = 480.75, ["Mega|Fly|Ride"] = 967.85}},
    ["rbxassetid://4797806957"] = {name = "Golden Unicorn", prices = {["default"] = 3.93, ["Fly"] = 27.43, ["Ride"] = 18.52, ["Fly|Ride"] = 45.94, ["Neon"] = 37.07, ["Neon|Fly"] = 113.32, ["Neon|Ride"] = 45, ["Neon|Fly|Ride"] = 94.77, ["Mega"] = 241.45, ["Mega|Ride"] = 922.68, ["Mega|Fly|Ride"] = 387.34}},
    ["rbxassetid://110822620060051"] = {name = "Frost Phoenix", prices = {["default"] = 77.32, ["Fly"] = 105.91, ["Ride"] = 70.96, ["Fly|Ride"] = 103.69, ["Neon"] = 307.97, ["Neon|Ride"] = 282.75, ["Neon|Fly|Ride"] = 370.13, ["Mega"] = 1320.47, ["Mega|Ride"] = 1538.57, ["Mega|Fly|Ride"] = 1214.57}},
    ["rbxassetid://13894724323"] = {name = "Billy Goat", prices = {["default"] = 11.65, ["Ride"] = 26.23, ["Fly|Ride"] = 84.73, ["Neon"] = 69.9, ["Neon|Ride"] = 88.62, ["Neon|Fly|Ride"] = 207.38, ["Mega"] = 584.75, ["Mega|Ride"] = 692.02}},
    ["rbxassetid://123037843357105"] = {name = "Glormy Leo", prices = {["default"] = 169.32, ["Ride"] = 181.92, ["Fly|Ride"] = 223.13, ["Neon"] = 989.04, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 525, ["Mega"] = 3281.56, ["Mega|Fly|Ride"] = 2362.5}},
    ["rbxassetid://12479078933"] = {name = "Southeast Asia Egg", prices = {["default"] = 28.59}},
    ["rbxassetid://122739780018633"] = {name = "Quetzalcoatl", prices = {["default"] = 2.6, ["Fly"] = 26.46, ["Ride"] = 21.19, ["Fly|Ride"] = 62.49, ["Neon"] = 14.01, ["Neon|Fly"] = 77.75, ["Neon|Ride"] = 32.84, ["Neon|Fly|Ride"] = 281.96, ["Mega"] = 146.14, ["Mega|Fly"] = 224.1, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 317.69}},
    ["rbxassetid://70953296065239"] = {name = "Frostbite Bear", prices = {["default"] = 275.63, ["Ride"] = 288.75, ["Fly|Ride"] = 370.62, ["Neon"] = 5646.09, ["Neon|Ride"] = 1614.69, ["Neon|Fly|Ride"] = 1412.59, ["Mega"] = 12283.29, ["Mega|Ride"] = 51900.2, ["Mega|Fly|Ride"] = 6982.41}},
    ["rbxassetid://14978701948"] = {name = "Scarecrow Crow", prices = {["default"] = 6.29, ["Fly"] = 32.82, ["Ride"] = 23.31, ["Fly|Ride"] = 65.63, ["Neon"] = 41.99, ["Neon|Ride"] = 98.65, ["Neon|Fly|Ride"] = 210, ["Mega"] = 706.3, ["Mega|Fly"] = 1077.23, ["Mega|Ride"] = 519.93, ["Mega|Fly|Ride"] = 568.52}},
    ["rbxassetid://11191341630"] = {name = "Jousting Horse", prices = {["default"] = 72.19, ["Ride"] = 115.5, ["Fly|Ride"] = 142.96, ["Neon"] = 328.13, ["Neon|Ride"] = 530.17, ["Neon|Fly|Ride"] = 588.76, ["Mega|Ride"] = 6074.25, ["Mega|Fly|Ride"] = 1829.8}},
    ["rbxassetid://76801905892592"] = {name = "Royal Aztec Egg", prices = {["default"] = 31.49}},
    ["rbxassetid://98801943598121"] = {name = "Priceless Shrimp", prices = {["default"] = 11.63, ["Ride"] = 36.02, ["Fly|Ride"] = 262.5, ["Neon"] = 140.18, ["Neon|Ride"] = 279.57, ["Neon|Fly|Ride"] = 432.51, ["Mega"] = 402.4, ["Mega|Ride"] = 615.89, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://95214789806437"] = {name = "Aztec Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://18515755354"] = {name = "Cheetah", prices = {["default"] = 137.82, ["Ride"] = 211.77, ["Fly|Ride"] = 228.38, ["Neon"] = 679.88, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 690.42, ["Mega|Ride"] = 1949.07, ["Mega|Fly|Ride"] = 2229.94}},
    ["rbxassetid://18117855114"] = {name = "Corn Doggo", prices = {["default"] = 99.75, ["Fly"] = 184.26, ["Ride"] = 131.25, ["Fly|Ride"] = 216.57, ["Neon"] = 332.51, ["Neon|Ride"] = 360.04, ["Neon|Fly|Ride"] = 460.69, ["Mega"] = 1750.88, ["Mega|Ride"] = 1507.04, ["Mega|Fly|Ride"] = 1383.64}},
    ["rbxassetid://8972175010"] = {name = "Woodland Egg", prices = {["default"] = 47.25}},
    ["rbxassetid://3710823011"] = {name = "Golden Penguin", prices = {["default"] = 45.94, ["Fly"] = 57.39, ["Ride"] = 52.49, ["Fly|Ride"] = 77.18, ["Neon|Ride"] = 352.95, ["Neon|Fly|Ride"] = 319.28, ["Mega"] = 4235.63, ["Mega|Fly|Ride"] = 1524.64}},
    ["rbxassetid://136490701345923"] = {name = "Glormy Crab", prices = {["default"] = 5.25, ["Fly"] = 42.37, ["Ride"] = 36.02, ["Fly|Ride"] = 157.5, ["Neon"] = 26.24, ["Neon|Ride"] = 115.35, ["Neon|Fly|Ride"] = 226.63, ["Mega"] = 115.71, ["Mega|Fly"] = 377.16, ["Mega|Ride"] = 199.5, ["Mega|Fly|Ride"] = 190.61}},
    ["rbxassetid://14782580581"] = {name = "Vampire Dragon", prices = {["default"] = 304.58, ["Fly"] = 300.57, ["Ride"] = 294, ["Fly|Ride"] = 338.63, ["Neon|Ride"] = 1342.7, ["Neon|Fly|Ride"] = 1077.56, ["Mega|Fly|Ride"] = 3937.5}},
    ["rbxassetid://88405494856204"] = {name = "Solaris", prices = {["default"] = 59.95, ["Fly"] = 99.56, ["Ride"] = 68.08, ["Fly|Ride"] = 127.1, ["Neon"] = 280.88, ["Neon|Fly"] = 346.03, ["Neon|Ride"] = 290.16, ["Neon|Fly|Ride"] = 426.57, ["Mega|Fly|Ride"] = 1307.25}},
    ["rbxassetid://84468510887759"] = {name = "Orchid Butterfly", prices = {["default"] = 3585.18, ["Ride"] = 3150, ["Fly|Ride"] = 2887.5, ["Neon"] = 15379.31}},
    ["rbxassetid://11109286837"] = {name = "Lava Wolf", prices = {["default"] = 26.23, ["Fly"] = 226.63, ["Ride"] = 32.82, ["Fly|Ride"] = 103.69, ["Neon"] = 141.9, ["Neon|Ride"] = 159.91, ["Neon|Fly|Ride"] = 307.96, ["Mega"] = 1906.04, ["Mega|Ride"] = 1129.87, ["Mega|Fly|Ride"] = 1239.99}},
    ["rbxassetid://12403863809"] = {name = "Albino Gorilla", prices = {["default"] = 69.9, ["Ride"] = 60.38, ["Fly|Ride"] = 113.32, ["Neon"] = 393.75, ["Neon|Ride"] = 338.87, ["Neon|Fly|Ride"] = 550.65, ["Mega"] = 6353.43, ["Mega|Ride"] = 1845.36, ["Mega|Fly|Ride"] = 3812.06}},
    ["rbxassetid://6060988121"] = {name = "Snow Owl", prices = {["default"] = 24.57, ["Fly"] = 65.77, ["Ride"] = 43.37, ["Fly|Ride"] = 102.38, ["Neon"] = 105, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 164.07, ["Mega"] = 562.29, ["Mega|Fly|Ride"] = 565.47}},
    ["rbxassetid://112630556645658"] = {name = "Moon Egg", prices = {["default"] = 9.71}},
    ["rbxassetid://10357473556"] = {name = "Golden Chow-Chow", prices = {["default"] = 53.29, ["Ride"] = 48.54, ["Fly|Ride"] = 154.56, ["Neon"] = 196.88, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 315, ["Mega|Fly|Ride"] = 1384.02}},
    ["rbxassetid://5721843384"] = {name = "Fossil Egg", prices = {["default"] = 31.16}},
    ["rbxassetid://92775688228060"] = {name = "Papa Moose", prices = {["default"] = 208.95, ["Ride"] = 315.4, ["Fly|Ride"] = 367.49, ["Neon|Fly|Ride"] = 1164.81}},
    ["rbxassetid://12479991588"] = {name = "Frost Unicorn", prices = {["default"] = 604.52, ["Ride"] = 582.41, ["Fly|Ride"] = 525, ["Neon|Ride"] = 2824.11, ["Neon|Fly|Ride"] = 1968.75, ["Mega|Fly|Ride"] = 5775}},
    ["rbxassetid://9661880325"] = {name = "Zodiac Minion Egg", prices = {["default"] = 6.76}},
    ["rbxassetid://7126719832"] = {name = "Phoenix", prices = {["default"] = 22.19, ["Fly"] = 36.02, ["Ride"] = 32.09, ["Fly|Ride"] = 59.07, ["Neon"] = 164.07, ["Neon|Fly"] = 184.56, ["Neon|Ride"] = 177.19, ["Neon|Fly|Ride"] = 166.32, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://119386690822810"] = {name = "Royal Fairytale Egg", prices = {["default"] = 10.5}},
    ["rbxassetid://4440866299"] = {name = "Crow", prices = {["default"] = 4734.79, ["Fly"] = 6353.43, ["Ride"] = 5389.13, ["Fly|Ride"] = 4263, ["Neon|Fly|Ride"] = 9712.5, ["Mega|Fly|Ride"] = 40338.92}},
    ["rbxassetid://4797806531"] = {name = "Diamond Unicorn", prices = {["default"] = 6.38, ["Fly"] = 36.02, ["Ride"] = 20.48, ["Fly|Ride"] = 59.07, ["Neon"] = 57.2, ["Neon|Ride"] = 53.82, ["Neon|Fly|Ride"] = 113.32, ["Mega"] = 328.13, ["Mega|Ride"] = 345.23, ["Mega|Fly|Ride"] = 351.74}},
    ["rbxassetid://88817325500927"] = {name = "Kraken", prices = {["default"] = 7.87, ["Ride"] = 28.85, ["Fly|Ride"] = 88.97, ["Neon"] = 63.55, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 307.96, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 550.65}},
    ["rbxassetid://9490243442"] = {name = "Diamond King Penguin", prices = {["default"] = 63.55, ["Fly"] = 131.25, ["Ride"] = 110.59, ["Fly|Ride"] = 184.26, ["Neon"] = 385.25, ["Neon|Ride"] = 423.57, ["Neon|Fly|Ride"] = 579.24}},
    ["rbxassetid://107787284008278"] = {name = "Primal Kaijunior", prices = {["default"] = 8.54, ["Ride"] = 37.49, ["Fly|Ride"] = 141.9, ["Neon"] = 92.14, ["Neon|Fly"] = 105.91, ["Neon|Ride"] = 92.14, ["Neon|Fly|Ride"] = 141.9, ["Mega"] = 1115.63, ["Mega|Ride"] = 402.4, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://4506837037"] = {name = "Arctic Reindeer", prices = {["default"] = 1575, ["Fly"] = 1506.75, ["Ride"] = 1509.25, ["Fly|Ride"] = 1575, ["Neon|Ride"] = 5365.47, ["Neon|Fly|Ride"] = 2966.25, ["Mega|Fly|Ride"] = 10500}},
    ["rbxassetid://4184878149"] = {name = "Bat Dragon", prices = {["default"] = 26250, ["Ride"] = 30187.5, ["Fly|Ride"] = 25889.96, ["Neon|Ride"] = 65625, ["Neon|Fly|Ride"] = 69046.88, ["Mega"] = 210000, ["Mega|Fly|Ride"] = 197662.19}},
    ["rbxassetid://118641789458122"] = {name = "Gilded Snake", prices = {["default"] = 11.82, ["Fly"] = 393.75, ["Ride"] = 42.37, ["Fly|Ride"] = 73.5, ["Neon"] = 154.56, ["Neon|Ride"] = 178.38, ["Neon|Fly|Ride"] = 312.38, ["Mega"] = 777.26, ["Mega|Ride"] = 740.18, ["Mega|Fly|Ride"] = 1023.75}},
    ["rbxassetid://71844856693163"] = {name = "Purrowl", prices = {["default"] = 2.1, ["Fly"] = 77.31, ["Ride"] = 26.13, ["Fly|Ride"] = 104.99, ["Neon"] = 11.66, ["Neon|Fly"] = 127.09, ["Neon|Ride"] = 44.49, ["Neon|Fly|Ride"] = 78.38, ["Mega"] = 93.19, ["Mega|Fly"] = 236.25, ["Mega|Ride"] = 141.38, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://7195311687"] = {name = "Mythic Egg", prices = {["default"] = 19.69}},
    ["rbxassetid://102330087609546"] = {name = "Fire Mare", prices = {["default"] = 5.08, ["Ride"] = 39.24, ["Fly|Ride"] = 105.91, ["Neon"] = 31.22, ["Neon|Ride"] = 64.61, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 179.06, ["Mega|Ride"] = 239.32, ["Mega|Fly|Ride"] = 383.45}},
    ["rbxassetid://16659215347"] = {name = "Candyfloss Chick", prices = {["default"] = 624.75, ["Fly"] = 769.84, ["Ride"] = 748.13, ["Fly|Ride"] = 748.13, ["Neon|Ride"] = 2654.69, ["Neon|Fly|Ride"] = 2559.38, ["Mega|Fly|Ride"] = 9995.99}},
    ["rbxassetid://9281950769"] = {name = "Sugar Glider", prices = {["default"] = 984.38, ["Fly"] = 1128.81, ["Ride"] = 1048.69, ["Fly|Ride"] = 1048.69, ["Neon|Fly|Ride"] = 3596.25}},
    ["rbxassetid://15485137935"] = {name = "Fleur De Ice", prices = {["default"] = 14.44, ["Fly"] = 45.54, ["Ride"] = 33.91, ["Fly|Ride"] = 68.23, ["Neon"] = 90.83, ["Neon|Ride"] = 105.91, ["Neon|Fly|Ride"] = 139.78, ["Mega"] = 525, ["Mega|Ride"] = 462, ["Mega|Fly|Ride"] = 497.7}},
    ["rbxassetid://6498256269"] = {name = "Ocean Egg", prices = {["default"] = 27.57}},
    ["rbxassetid://8704877940"] = {name = "Lavender Dragon", prices = {["default"] = 58.72, ["Fly"] = 73.5, ["Ride"] = 65.63, ["Fly|Ride"] = 141.9, ["Neon"] = 265.8, ["Neon|Ride"] = 301.88, ["Neon|Fly|Ride"] = 327.57, ["Mega|Fly|Ride"] = 1369.03}},
    ["rbxassetid://13685038182"] = {name = "Leviathan", prices = {["default"] = 54.02, ["Fly"] = 211.79, ["Ride"] = 73.5, ["Fly|Ride"] = 195.57, ["Neon"] = 420.15, ["Neon|Ride"] = 402.4, ["Neon|Fly|Ride"] = 766.64, ["Mega"] = 2133.94, ["Mega|Fly|Ride"] = 2231.25}},
    ["rbxassetid://4797806358"] = {name = "Diamond Dragon", prices = {["default"] = 3.82, ["Fly"] = 21, ["Ride"] = 16.86, ["Fly|Ride"] = 42.82, ["Neon"] = 39.38, ["Neon|Ride"] = 70.35, ["Neon|Fly|Ride"] = 138.42, ["Mega"] = 264.74, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 262.63}},
    ["rbxassetid://5862774327"] = {name = "Cerberus", prices = {["default"] = 48.44, ["Fly"] = 66.76, ["Ride"] = 67.82, ["Fly|Ride"] = 106.3, ["Neon"] = 346.03, ["Neon|Ride"] = 247.94, ["Neon|Fly|Ride"] = 264.57, ["Mega|Ride"] = 1129.87, ["Mega|Fly|Ride"] = 969.29}},
    ["rbxassetid://74012786571707"] = {name = "Three Blind Mice", prices = {["default"] = 3.68, ["Fly"] = 45.02, ["Ride"] = 32.84, ["Fly|Ride"] = 123.45, ["Neon"] = 24.36, ["Neon|Ride"] = 92.29, ["Neon|Fly|Ride"] = 565.47, ["Mega"] = 131.25, ["Mega|Fly"] = 1129.87, ["Mega|Ride"] = 281.7, ["Mega|Fly|Ride"] = 444.82}},
    ["rbxassetid://15931348363"] = {name = "Criosphinx", prices = {["default"] = 9.17, ["Fly"] = 49.79, ["Ride"] = 26.25, ["Fly|Ride"] = 75.96, ["Neon"] = 114.37, ["Neon|Ride"] = 92.29, ["Neon|Fly|Ride"] = 166.85, ["Mega|Fly|Ride"] = 423.57}},
    ["rbxassetid://118278167134251"] = {name = "Influencer Gibbon", prices = {["default"] = 11.58, ["Ride"] = 28.62, ["Fly|Ride"] = 211.79, ["Neon"] = 156.73, ["Neon|Ride"] = 341.42, ["Neon|Fly|Ride"] = 196.88, ["Mega|Ride"] = 1511.07}},
    ["rbxassetid://17059982206"] = {name = "Dimorphodon", prices = {["default"] = 10.49, ["Fly"] = 28.34, ["Ride"] = 28.61, ["Fly|Ride"] = 82.69, ["Neon"] = 97.43, ["Neon|Ride"] = 72.68, ["Neon|Fly|Ride"] = 183.42, ["Mega"] = 1058.92, ["Mega|Ride"] = 451.11, ["Mega|Fly|Ride"] = 493.46}},
    ["rbxassetid://119212313534429"] = {name = "Giant Panda", prices = {["default"] = 4462.5, ["Ride"] = 4856.25, ["Fly|Ride"] = 5056.93, ["Neon"] = 35297.48, ["Neon|Fly|Ride"] = 19687.5}},
    ["rbxassetid://6060998707"] = {name = "Frost Fury", prices = {["default"] = 208.69, ["Fly"] = 234.04, ["Ride"] = 195.38, ["Fly|Ride"] = 236.25, ["Neon"] = 525, ["Neon|Ride"] = 597.47, ["Neon|Fly|Ride"] = 518.44, ["Mega|Fly|Ride"] = 1706.25}},
    ["rbxassetid://88882779021298"] = {name = "Kitty Bat", prices = {["default"] = 19.07, ["Fly"] = 69.9, ["Ride"] = 47.77, ["Fly|Ride"] = 118.13, ["Neon"] = 55, ["Neon|Fly"] = 79.43, ["Neon|Ride"] = 70.88, ["Neon|Fly|Ride"] = 152.24, ["Mega"] = 238.88, ["Mega|Fly"] = 440.52, ["Mega|Ride"] = 234.26, ["Mega|Fly|Ride"] = 354.38}},
    ["rbxassetid://16441372760"] = {name = "Diamond Mahi Mahi", prices = {["default"] = 2.1, ["Ride"] = 17.33, ["Fly|Ride"] = 84.73, ["Neon"] = 31.5, ["Neon|Ride"] = 184.56, ["Mega"] = 205.44}},
    ["rbxassetid://3199974169"] = {name = "Royal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://84714602656867"] = {name = "Slimingo", prices = {["default"] = 22.6, ["Fly"] = 120.74, ["Ride"] = 59.07, ["Fly|Ride"] = 91.86, ["Neon"] = 112.88, ["Neon|Fly"] = 331.04, ["Neon|Ride"] = 124.39, ["Neon|Fly|Ride"] = 183.74, ["Mega"] = 320.77, ["Mega|Ride"] = 364.28, ["Mega|Fly|Ride"] = 341.25}},
    ["rbxassetid://3409443710"] = {name = "Giraffe", prices = {["default"] = 18571.88, ["Ride"] = 15395.63, ["Fly|Ride"] = 10762.5, ["Neon|Fly|Ride"] = 23625, ["Mega|Fly|Ride"] = 105890.27}},
    ["rbxassetid://121215031043780"] = {name = "Velocirooster", prices = {["default"] = 70.8, ["Fly"] = 198.02, ["Ride"] = 97.43, ["Fly|Ride"] = 131.25, ["Neon"] = 418.28, ["Neon|Ride"] = 989.04, ["Neon|Fly|Ride"] = 525.24, ["Mega"] = 2541.38, ["Mega|Fly|Ride"] = 1934.63}},
    ["rbxassetid://5067925034"] = {name = "Ninja Monkey", prices = {["default"] = 30.11, ["Fly"] = 99.56, ["Ride"] = 40.69, ["Fly|Ride"] = 90.57, ["Neon"] = 385.25, ["Neon|Fly"] = 461.37, ["Neon|Ride"] = 149.96, ["Neon|Fly|Ride"] = 328.13, ["Mega|Fly|Ride"] = 1219.87}},
    ["rbxassetid://10618035564"] = {name = "Baku", prices = {["default"] = 6.57, ["Ride"] = 17.05, ["Fly|Ride"] = 57.21, ["Neon"] = 31.78, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 141.9, ["Mega"] = 366.48, ["Mega|Ride"] = 319.03, ["Mega|Fly|Ride"] = 307.96}},
    ["rbxassetid://13665641282"] = {name = "Shark Puppy", prices = {["default"] = 360.56, ["Fly"] = 847.14, ["Ride"] = 407.33, ["Fly|Ride"] = 433.13, ["Neon"] = 1312.5, ["Neon|Ride"] = 1141.88, ["Neon|Fly|Ride"] = 1443.75, ["Mega|Fly|Ride"] = 4921.88}},
    ["rbxassetid://119447343321908"] = {name = "Tealwood Monster", prices = {["default"] = 3.81, ["Ride"] = 27.75, ["Fly|Ride"] = 105.89, ["Neon"] = 15.75, ["Neon|Ride"] = 73.5, ["Mega"] = 113.32, ["Mega|Ride"] = 187.8, ["Mega|Fly|Ride"] = 728.44}},
    ["rbxassetid://85568505745239"] = {name = "Latte Kitsune", prices = {["default"] = 89.25, ["Ride"] = 102.38, ["Fly|Ride"] = 151.13, ["Neon"] = 462, ["Neon|Ride"] = 346.43, ["Neon|Fly|Ride"] = 392.44, ["Mega"] = 2189.06, ["Mega|Ride"] = 1539.66, ["Mega|Fly|Ride"] = 1538.57}},
    ["rbxassetid://3181727727"] = {name = "Griffin", prices = {["default"] = 6.29, ["Fly"] = 13.13, ["Ride"] = 13.48, ["Fly|Ride"] = 28.61, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 77.42, ["Mega"] = 2541.38, ["Mega|Fly|Ride"] = 366.4}},
    ["rbxassetid://4822753215"] = {name = "Golden Egg", prices = {["default"] = 8.24}},
    ["rbxassetid://116463571924920"] = {name = "Prismatic Butterfly", prices = {["default"] = 65.63, ["Fly"] = 157.49, ["Ride"] = 78.75, ["Fly|Ride"] = 525, ["Neon"] = 196.88, ["Neon|Fly"] = 358.99, ["Neon|Ride"] = 325.1, ["Neon|Fly|Ride"] = 400.22, ["Mega"] = 1978.05, ["Mega|Ride"] = 2231.25, ["Mega|Fly|Ride"] = 1384.02}},
    ["rbxassetid://8596153183"] = {name = "Chameleon", prices = {["default"] = 7.88, ["Ride"] = 33.91, ["Fly|Ride"] = 70.96, ["Neon"] = 67.41, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 164.07, ["Mega"] = 388.63, ["Mega|Ride"] = 351.58, ["Mega|Fly|Ride"] = 562.29}},
    ["rbxassetid://110774856122162"] = {name = "Gemstone Egg", prices = {["default"] = 17.73}},
    ["rbxassetid://14892649590"] = {name = "Dire Stag", prices = {["default"] = 18.38, ["Fly"] = 210, ["Ride"] = 45.94, ["Fly|Ride"] = 118.13, ["Neon"] = 200.71, ["Neon|Ride"] = 154.56, ["Neon|Fly|Ride"] = 362.16, ["Mega"] = 1553.43, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 591.94}},
    ["rbxassetid://106744890070136"] = {name = "Oakee Wizard", prices = {["default"] = 2.6, ["Ride"] = 24.36, ["Neon"] = 11.82, ["Neon|Ride"] = 141.9, ["Neon|Fly|Ride"] = 321.57, ["Mega"] = 108.94, ["Mega|Ride"] = 253.09, ["Mega|Fly|Ride"] = 393.1}},
    ["rbxassetid://9938967576"] = {name = "Chocolate Chow-Chow", prices = {["default"] = 11.65, ["Ride"] = 22.32, ["Fly|Ride"] = 76.39, ["Neon"] = 59.99, ["Neon|Ride"] = 84, ["Neon|Fly|Ride"] = 210.74, ["Mega"] = 676.66, ["Mega|Ride"] = 353.69, ["Mega|Fly|Ride"] = 565.47}},
    ["rbxassetid://9174893483"] = {name = "Mechapup", prices = {["default"] = 262.5, ["Fly"] = 423.57, ["Ride"] = 231, ["Fly|Ride"] = 304.5, ["Neon|Fly|Ride"] = 1553.43, ["Mega|Fly|Ride"] = 6387.32}},
    ["rbxassetid://15292843858"] = {name = "Mecha Meow", prices = {["default"] = 31.49, ["Ride"] = 41.97, ["Fly|Ride"] = 129.1, ["Neon"] = 253.32, ["Neon|Ride"] = 211.79, ["Mega"] = 757.14, ["Mega|Ride"] = 452.82, ["Mega|Fly|Ride"] = 682.5}},
    ["rbxassetid://15931200262"] = {name = "Cactus Friend", prices = {["default"] = 39.35, ["Ride"] = 53.82, ["Fly|Ride"] = 94.5, ["Neon"] = 199.1, ["Neon|Ride"] = 206.51, ["Neon|Fly|Ride"] = 207.41, ["Mega"] = 1230.63, ["Mega|Ride"] = 721.88, ["Mega|Fly|Ride"] = 1200.81}},
    ["rbxassetid://127221459636244"] = {name = "Strawberry Shortcake Ducky", prices = {["default"] = 31.12, ["Ride"] = 97.43, ["Fly|Ride"] = 105.91, ["Neon"] = 78.73, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 359.93, ["Mega|Ride"] = 442.93, ["Mega|Fly|Ride"] = 413.44}},
    ["rbxassetid://4470748644"] = {name = "Frost Dragon", prices = {["default"] = 11287.5, ["Fly"] = 9530.14, ["Ride"] = 13125, ["Fly|Ride"] = 7348.69, ["Neon|Fly|Ride"] = 14358.75, ["Mega|Fly|Ride"] = 41998.95}},
    ["rbxassetid://15365667976"] = {name = "Chocolate Chip Bat Dragon", prices = {["default"] = 1753.53, ["Fly"] = 1845.82, ["Ride"] = 1509.38, ["Fly|Ride"] = 1286.24, ["Neon"] = 7689.66, ["Neon|Fly|Ride"] = 3478.13, ["Mega|Fly|Ride"] = 13636.88}},
    ["rbxassetid://16898343164"] = {name = "Pirate Ghost Capuchin Monkey", prices = {["default"] = 306.54, ["Ride"] = 387.19, ["Fly|Ride"] = 393.75, ["Neon"] = 1836.16, ["Neon|Ride"] = 1038.8, ["Neon|Fly|Ride"] = 2259.71, ["Mega"] = 14437.5, ["Mega|Fly|Ride"] = 6071.77}},
    ["rbxassetid://6404812772"] = {name = "Golden Ladybug", prices = {["default"] = 8.27, ["Fly"] = 23.08, ["Ride"] = 21.93, ["Fly|Ride"] = 38.13, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 160.55, ["Mega|Ride"] = 696.77, ["Mega|Fly|Ride"] = 569.29}},
    ["rbxassetid://95029455226760"] = {name = "Easter Bunny", prices = {["default"] = 3.93, ["Fly"] = 91.88, ["Ride"] = 25.43, ["Neon"] = 12.86, ["Neon|Ride"] = 78.75, ["Mega"] = 104.46, ["Mega|Ride"] = 131.24, ["Mega|Fly|Ride"] = 279.57}},
    ["rbxassetid://5307473113"] = {name = "Kitsune", prices = {["default"] = 19.56, ["Fly"] = 31.48, ["Ride"] = 34.59, ["Fly|Ride"] = 75.99, ["Neon|Fly"] = 185.33, ["Neon|Ride"] = 114.58, ["Neon|Fly|Ride"] = 141.9, ["Mega|Ride"] = 630.9, ["Mega|Fly|Ride"] = 485.63}},
    ["rbxassetid://4797806780"] = {name = "Golden Dragon", prices = {["default"] = 2.35, ["Fly"] = 17.07, ["Ride"] = 14.44, ["Fly|Ride"] = 28.61, ["Neon"] = 15.7, ["Neon|Fly"] = 57.68, ["Neon|Ride"] = 33.47, ["Neon|Fly|Ride"] = 64.58, ["Mega"] = 156.73, ["Mega|Ride"] = 230.68, ["Mega|Fly|Ride"] = 255.94}},
    ["rbxassetid://135649428081307"] = {name = "Sakura Spirit", prices = {["default"] = 261.6, ["Fly"] = 288.75, ["Ride"] = 229.69, ["Fly|Ride"] = 252.56, ["Neon"] = 951.97, ["Neon|Ride"] = 882, ["Neon|Fly|Ride"] = 899.07, ["Mega|Fly|Ride"] = 4355.24}},
    ["rbxassetid://11109110190"] = {name = "White Amazon", prices = {["default"] = 13.63, ["Fly"] = 32.82, ["Ride"] = 27.57, ["Fly|Ride"] = 66.71, ["Neon"] = 113.93, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 141.9, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 518.44}},
    ["rbxassetid://9475753542"] = {name = "Golden Albatross", prices = {["default"] = 10.6, ["Fly"] = 28.61, ["Ride"] = 19.69, ["Fly|Ride"] = 42.37, ["Neon"] = 121.78, ["Neon|Fly"] = 113.25, ["Neon|Ride"] = 70.96, ["Neon|Fly|Ride"] = 127.09, ["Mega"] = 1575, ["Mega|Ride"] = 536.88, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://12778628831"] = {name = "Emperor Gorilla", prices = {["default"] = 453.22, ["Fly"] = 656.25, ["Ride"] = 508.3, ["Fly|Ride"] = 478.64, ["Neon|Ride"] = 2166.08, ["Mega|Ride"] = 6613.26, ["Mega|Fly|Ride"] = 5606.9}},
    ["rbxassetid://13672542902"] = {name = "Hot Doggo", prices = {["default"] = 1143.69, ["Ride"] = 1178.29, ["Fly|Ride"] = 1271.82, ["Neon"] = 4955.68, ["Neon|Ride"] = 3811, ["Neon|Fly|Ride"] = 3386.38, ["Mega|Fly|Ride"] = 14824.66}},
    ["rbxassetid://8070897995"] = {name = "Ice Golem", prices = {["default"] = 55.09, ["Fly"] = 66.47, ["Ride"] = 47.25, ["Fly|Ride"] = 77.44, ["Neon"] = 504.06, ["Neon|Ride"] = 341.1, ["Neon|Fly|Ride"] = 262.5, ["Mega|Fly|Ride"] = 994.88}},
    ["rbxassetid://128225904426926"] = {name = "Rose Dragon", prices = {["default"] = 190.14, ["Fly"] = 221.5, ["Ride"] = 180.76, ["Fly|Ride"] = 210, ["Neon"] = 367.5, ["Neon|Fly"] = 738.19, ["Neon|Ride"] = 657.36, ["Neon|Fly|Ride"] = 628.29, ["Mega|Ride"] = 2824.11, ["Mega|Fly|Ride"] = 2922.59}},
    ["rbxassetid://13883274830"] = {name = "Pirate Hermit Crab", prices = {["default"] = 19.93, ["Ride"] = 31.97, ["Fly|Ride"] = 230.69, ["Neon"] = 396.04, ["Neon|Ride"] = 136.12, ["Neon|Fly|Ride"] = 158.86, ["Mega"] = 922.68, ["Mega|Ride"] = 922.68, ["Mega|Fly|Ride"] = 922.68}},
    ["rbxassetid://95213400890066"] = {name = "Diamond Hummingbird", prices = {["default"] = 153.66, ["Ride"] = 223.13, ["Fly|Ride"] = 597.19, ["Neon"] = 1549.2, ["Neon|Fly|Ride"] = 1686.46, ["Mega|Fly|Ride"] = 3846.4}},
    ["rbxassetid://10453528102"] = {name = "Diamond Butterfly", prices = {["default"] = 1509.38, ["Ride"] = 1868.81, ["Fly|Ride"] = 1836.16, ["Mega|Fly|Ride"] = 30448.13}},
    ["rbxassetid://12778628650"] = {name = "Astronaut Gorilla", prices = {["default"] = 42.37, ["Ride"] = 53.8, ["Fly|Ride"] = 141.9, ["Neon"] = 211.78, ["Neon|Ride"] = 420.93, ["Neon|Fly|Ride"] = 528.41, ["Mega"] = 1694.26, ["Mega|Ride"] = 2329.61, ["Mega|Fly|Ride"] = 1443.75}},
    ["rbxassetid://4708551306"] = {name = "Kangaroo", prices = {["default"] = 564.32, ["Ride"] = 577.5, ["Fly|Ride"] = 612.94, ["Neon|Fly|Ride"] = 1168.13, ["Mega|Fly|Ride"] = 2880.94}},
    ["rbxassetid://9542440966"] = {name = "Capricorn", prices = {["default"] = 27.56, ["Fly"] = 64.32, ["Ride"] = 40.25, ["Fly|Ride"] = 91.87, ["Neon"] = 152.5, ["Neon|Ride"] = 226.63, ["Neon|Fly|Ride"] = 183.58, ["Mega"] = 635.36, ["Mega|Fly|Ride"] = 703.74}},
    ["rbxassetid://9678195673"] = {name = "Ancient Dragon", prices = {["default"] = 2.46, ["Fly"] = 23.31, ["Ride"] = 15.75, ["Fly|Ride"] = 45, ["Neon"] = 18.38, ["Neon|Fly"] = 52.36, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 94.48, ["Mega|Ride"] = 173.79, ["Mega|Fly|Ride"] = 234.94}},
    ["rbxassetid://132388343771587"] = {name = "Kelp Captain", prices = {["default"] = 33.37, ["Ride"] = 66.94, ["Fly|Ride"] = 244.13, ["Neon"] = 211.79, ["Neon|Ride"] = 770.9, ["Neon|Fly|Ride"] = 904.23, ["Mega"] = 1384.02, ["Mega|Fly|Ride"] = 1047.27}},
    ["rbxassetid://15148532648"] = {name = "Werewolf", prices = {["default"] = 501.38, ["Fly"] = 554.88, ["Ride"] = 480.77, ["Fly|Ride"] = 525, ["Neon|Ride"] = 1666.73, ["Neon|Fly|Ride"] = 1442.32, ["Mega|Fly|Ride"] = 5718.09}},
    ["rbxassetid://86323568215409"] = {name = "Tortoiseshell Guinea Pig", prices = {["default"] = 403.35, ["Ride"] = 524.18, ["Fly|Ride"] = 610.72, ["Mega|Fly|Ride"] = 7483.28}},
    ["rbxassetid://5973019152"] = {name = "Robo Dog", prices = {["default"] = 9.18, ["Fly"] = 24.35, ["Ride"] = 17.07, ["Fly|Ride"] = 40.25, ["Neon"] = 77.28, ["Neon|Ride"] = 113.05, ["Neon|Fly|Ride"] = 107.7, ["Mega|Fly|Ride"] = 450.98}},
    ["rbxassetid://7734928470"] = {name = "Halloween Golden Mummy Cat", prices = {["default"] = 6.57, ["Ride"] = 19.66, ["Fly|Ride"] = 62.99, ["Neon"] = 57.2, ["Neon|Ride"] = 76.13, ["Neon|Fly|Ride"] = 150.93, ["Mega"] = 706.3, ["Mega|Ride"] = 353.69, ["Mega|Fly|Ride"] = 374.87}},
    ["rbxassetid://137429532189183"] = {name = "Fire Stallion", prices = {["default"] = 2.57, ["Ride"] = 28.61, ["Fly|Ride"] = 66.66, ["Neon"] = 14.43, ["Neon|Fly"] = 70.96, ["Neon|Ride"] = 35.7, ["Neon|Fly|Ride"] = 120.74, ["Mega"] = 109.88, ["Mega|Ride"] = 136.35, ["Mega|Fly|Ride"] = 280.88}},
    ["rbxassetid://7215324578"] = {name = "Axolotl", prices = {["default"] = 30.19, ["Fly"] = 46.13, ["Ride"] = 35.44, ["Fly|Ride"] = 94.5, ["Neon|Ride"] = 184.26, ["Neon|Fly|Ride"] = 229.88, ["Mega|Ride"] = 706.3, ["Mega|Fly|Ride"] = 750.84}},
    ["rbxassetid://111805565268081"] = {name = "Black Widow", prices = {["default"] = 23.3, ["Ride"] = 45.94, ["Fly|Ride"] = 127.09, ["Neon"] = 137.62, ["Neon|Ride"] = 254.16, ["Neon|Fly|Ride"] = 634.3, ["Mega|Ride"] = 977.82, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://103653773461193"] = {name = "Sunglider", prices = {["default"] = 11.1, ["Fly"] = 39.38, ["Ride"] = 27.18, ["Fly|Ride"] = 82.37, ["Neon"] = 51.19, ["Neon|Fly"] = 92.93, ["Neon|Ride"] = 82.62, ["Neon|Fly|Ride"] = 141.9, ["Mega"] = 393.75, ["Mega|Ride"] = 346.02, ["Mega|Fly|Ride"] = 401.34}},
    ["rbxassetid://6498256069"] = {name = "Shark", prices = {["default"] = 22.28, ["Fly"] = 70.47, ["Ride"] = 33.74, ["Fly|Ride"] = 90.57, ["Neon"] = 154.51, ["Neon|Ride"] = 185.3, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 2100, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://8663440945"] = {name = "Lunar Gold Tiger", prices = {["default"] = 2.63, ["Fly"] = 15.9, ["Ride"] = 15.9, ["Fly|Ride"] = 42.37, ["Neon"] = 21.19, ["Neon|Ride"] = 32.49, ["Neon|Fly|Ride"] = 123.43, ["Mega"] = 1694.26, ["Mega|Ride"] = 461.34, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://94185217299816"] = {name = "Dracula Parrot", prices = {["default"] = 3.93, ["Fly"] = 41.11, ["Ride"] = 17.33, ["Fly|Ride"] = 131.25, ["Neon"] = 21.11, ["Neon|Fly"] = 154.5, ["Neon|Ride"] = 55.36, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 168.83, ["Mega|Fly"] = 1129.87, ["Mega|Ride"] = 170.46, ["Mega|Fly|Ride"] = 296.77}},
    ["rbxassetid://4621220431"] = {name = "Golden Rat", prices = {["default"] = 30.53, ["Fly"] = 32.82, ["Ride"] = 38.04, ["Fly|Ride"] = 68.25, ["Neon"] = 252.04, ["Neon|Ride"] = 204.68, ["Neon|Fly|Ride"] = 211.79, ["Mega|Fly|Ride"] = 786.19}},
    ["rbxassetid://11506045996"] = {name = "Strawberry Shortcake Bat Dragon", prices = {["default"] = 1672.13, ["Fly"] = 1845.82, ["Ride"] = 1508.07, ["Fly|Ride"] = 1518.57, ["Neon|Fly|Ride"] = 3871.88, ["Mega|Fly|Ride"] = 13518.75}},
    ["rbxassetid://11758583912"] = {name = "Winged Tiger", prices = {["default"] = 373.79, ["Fly"] = 438.37, ["Ride"] = 328.13, ["Fly|Ride"] = 393.74, ["Neon|Ride"] = 1706.25, ["Neon|Fly|Ride"] = 1978.05, ["Mega|Fly|Ride"] = 6930}},
    ["rbxassetid://101160794933271"] = {name = "Matcha Cat", prices = {["default"] = 169.41, ["Fly"] = 246.89, ["Ride"] = 207.56, ["Fly|Ride"] = 282.19, ["Neon"] = 1056.8, ["Neon|Ride"] = 885.94, ["Neon|Fly|Ride"] = 1055.74, ["Mega|Fly|Ride"] = 3955.02}},
    ["rbxassetid://13892790514"] = {name = "Urban Egg", prices = {["default"] = 31.5}},
    ["rbxassetid://13104109574"] = {name = "Spinosaurus", prices = {["default"] = 19.99, ["Ride"] = 40.39, ["Fly|Ride"] = 108.46, ["Neon"] = 262.5, ["Neon|Ride"] = 900.89, ["Neon|Fly|Ride"] = 315.74, ["Mega"] = 1215.63, ["Mega|Fly|Ride"] = 1231.13}},
    ["rbxassetid://4115248712"] = {name = "Shadow Dragon", prices = {["default"] = 29649.3, ["Fly"] = 32812.5, ["Ride"] = 34781.25, ["Fly|Ride"] = 15735.57, ["Neon|Fly|Ride"] = 36748.69, ["Mega|Fly|Ride"] = 80580.25}},
    ["rbxassetid://71457697470071"] = {name = "Arctic Dusk Dragon", prices = {["default"] = 133.88, ["Fly"] = 203.44, ["Ride"] = 164.07, ["Fly|Ride"] = 211.79, ["Neon"] = 590.63, ["Neon|Fly"] = 1086.5, ["Neon|Ride"] = 459.38, ["Neon|Fly|Ride"] = 459.38, ["Mega"] = 2541.38, ["Mega|Ride"] = 2612.33, ["Mega|Fly|Ride"] = 1573.69}},
    ["rbxassetid://8566683457"] = {name = "Giant Gold Scarab", prices = {["default"] = 144.38, ["Ride"] = 123.26, ["Fly|Ride"] = 466.98, ["Neon|Fly|Ride"] = 1691.95}},
    ["rbxassetid://16116063171"] = {name = "Rainbow Dragon", prices = {["default"] = 90.23, ["Fly"] = 423.57, ["Ride"] = 105.91, ["Fly|Ride"] = 192.73, ["Neon"] = 510.97, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 498.69, ["Mega"] = 14119.43, ["Mega|Fly|Ride"] = 2104.71}},
    ["rbxassetid://9938967130"] = {name = "Black Chow-Chow", prices = {["default"] = 13.13, ["Fly"] = 57.2, ["Ride"] = 26.25, ["Fly|Ride"] = 84.73, ["Neon"] = 65.63, ["Neon|Ride"] = 84, ["Neon|Fly|Ride"] = 216.57, ["Mega|Ride"] = 459.58, ["Mega|Fly|Ride"] = 462}},
    ["rbxassetid://116467943923352"] = {name = "Haetae", prices = {["default"] = 3281.25, ["Ride"] = 3148.69, ["Fly|Ride"] = 3675, ["Neon|Fly|Ride"] = 28237.77}},
    ["rbxassetid://6531232495"] = {name = "Peacock", prices = {["default"] = 18.38, ["Fly"] = 36.94, ["Ride"] = 28.88, ["Fly|Ride"] = 57.75, ["Neon"] = 152.5, ["Neon|Ride"] = 184.56, ["Neon|Fly|Ride"] = 141.49, ["Mega|Fly|Ride"] = 564.38}},
    ["rbxassetid://12557346746"] = {name = "Naga Dragon", prices = {["default"] = 24.94, ["Fly"] = 74.13, ["Ride"] = 43.85, ["Fly|Ride"] = 96.36, ["Neon"] = 200.71, ["Neon|Ride"] = 156.73, ["Neon|Fly|Ride"] = 220.5, ["Mega"] = 1307.91, ["Mega|Fly|Ride"] = 1230.63}},
    ["rbxassetid://127697654557674"] = {name = "Candicorn", prices = {["default"] = 438.38, ["Fly"] = 535.5, ["Ride"] = 480.04, ["Fly|Ride"] = 643.13, ["Neon"] = 1137.94, ["Neon|Ride"] = 1179.94, ["Neon|Fly|Ride"] = 1286.25, ["Mega|Ride"] = 5080.63, ["Mega|Fly|Ride"] = 4331.25}},
    ["rbxassetid://4281674580"] = {name = "King Bee", prices = {["default"] = 14.44, ["Fly"] = 19.66, ["Ride"] = 20.97, ["Fly|Ride"] = 40.69, ["Neon"] = 95.82, ["Neon|Ride"] = 78.36, ["Neon|Fly|Ride"] = 98.44, ["Mega|Ride"] = 536.88, ["Mega|Fly|Ride"] = 480.38}},
    ["rbxassetid://17822543288"] = {name = "Blue Betta Fish", prices = {["default"] = 14.81, ["Ride"] = 21.11, ["Fly|Ride"] = 137.68, ["Neon|Ride"] = 111.57, ["Mega|Fly|Ride"] = 840}},
    ["rbxassetid://102300026415493"] = {name = "Moose Calf", prices = {["default"] = 58.42, ["Fly"] = 120.73, ["Ride"] = 106.32, ["Fly|Ride"] = 154.56, ["Neon"] = 922.73, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 462.46, ["Mega|Fly|Ride"] = 2116.86}},
    ["rbxassetid://78419574214060"] = {name = "Christmas Spirit", prices = {["default"] = 19.69, ["Fly"] = 95.94, ["Ride"] = 61.44, ["Fly|Ride"] = 144.38, ["Neon"] = 65.63, ["Neon|Fly"] = 124.69, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 182.26, ["Mega|Fly"] = 599.75, ["Mega|Ride"] = 209.99, ["Mega|Fly|Ride"] = 354.37}},
    ["rbxassetid://130642623661179"] = {name = "Cryptid", prices = {["default"] = 3675, ["Ride"] = 3346.88, ["Fly|Ride"] = 3279.94, ["Neon"] = 12303.22, ["Neon|Ride"] = 16917.93, ["Neon|Fly|Ride"] = 7743.75, ["Mega"] = 63534.17, ["Mega|Fly|Ride"] = 29334.38}},
    ["rbxassetid://101130894252942"] = {name = "Peach Owl", prices = {["default"] = 32.82, ["Fly"] = 210, ["Ride"] = 49.79, ["Fly|Ride"] = 154.56, ["Neon"] = 131.14, ["Neon|Fly"] = 141.9, ["Neon|Ride"] = 230.69, ["Neon|Fly|Ride"] = 208.85, ["Mega|Fly|Ride"] = 1092.81}},
    ["rbxassetid://4440866649"] = {name = "Owl", prices = {["default"] = 5643.75, ["Ride"] = 7690.89, ["Fly|Ride"] = 5706.75, ["Neon|Fly|Ride"] = 14700, ["Mega|Fly|Ride"] = 61134.7}},
    ["rbxassetid://6836687169"] = {name = "Golden Griffin", prices = {["default"] = 2.57, ["Fly"] = 15.63, ["Ride"] = 15.74, ["Fly|Ride"] = 32.81, ["Neon"] = 11.82, ["Neon|Fly"] = 52.5, ["Neon|Ride"] = 27.6, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 141.9, ["Mega|Ride"] = 198.02, ["Mega|Fly|Ride"] = 230.68}},
    ["rbxassetid://76198828333546"] = {name = "Hippogriff", prices = {["default"] = 15.47, ["Fly"] = 27.57, ["Ride"] = 20.69, ["Fly|Ride"] = 42.37, ["Neon"] = 129.94, ["Neon|Fly"] = 418.28, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 157.5, ["Mega|Ride"] = 1286.93, ["Mega|Fly|Ride"] = 739.13}},
    ["rbxassetid://112567270488274"] = {name = "Crystal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://10695038557"] = {name = "Maneki-Neko", prices = {["default"] = 8.49, ["Ride"] = 27.57, ["Fly|Ride"] = 59.07, ["Neon"] = 82.64, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 187.15, ["Mega|Ride"] = 613.12, ["Mega|Fly|Ride"] = 692.02}},
    ["rbxassetid://16911441596"] = {name = "Royal Capuchin Monkey", prices = {["default"] = 15.38, ["Fly"] = 112.27, ["Ride"] = 37.08, ["Fly|Ride"] = 78.75, ["Neon"] = 133.88, ["Neon|Ride"] = 163.21, ["Neon|Fly|Ride"] = 211.79, ["Mega"] = 735, ["Mega|Ride"] = 726.42, ["Mega|Fly|Ride"] = 800.63}},
    ["rbxassetid://6963387165"] = {name = "Cobra", prices = {["default"] = 8.71, ["Fly"] = 20.76, ["Ride"] = 15.49, ["Fly|Ride"] = 34.7, ["Neon"] = 69.22, ["Neon|Ride"] = 86.84, ["Neon|Fly|Ride"] = 109.09, ["Mega"] = 1130.92, ["Mega|Ride"] = 536.88, ["Mega|Fly|Ride"] = 613.59}},
    ["rbxassetid://3409444171"] = {name = "Safari Egg", prices = {["default"] = 7875}},
    ["rbxassetid://3743740864"] = {name = "Jungle Egg", prices = {["default"] = 3579.11}},
    ["rbxassetid://10321884333"] = {name = "Japan Egg", prices = {["default"] = 24.94}},
    ["rbxassetid://11109117895"] = {name = "Diamond Amazon", prices = {["default"] = 212.28, ["Fly"] = 325.1, ["Ride"] = 213.94, ["Fly|Ride"] = 279.57, ["Neon|Ride"] = 1694.26, ["Neon|Fly|Ride"] = 1694.26}},
    ["rbxassetid://102144672439627"] = {name = "Berry Cool Cube", prices = {["default"] = 14.44, ["Fly"] = 92.3, ["Ride"] = 35.44, ["Fly|Ride"] = 138.43, ["Neon"] = 91.88, ["Neon|Ride"] = 103.89, ["Neon|Fly|Ride"] = 254.16, ["Mega"] = 630, ["Mega|Ride"] = 472.5, ["Mega|Fly|Ride"] = 455.59}},
    ["rbxassetid://17183502626"] = {name = "Garden Egg", prices = {["default"] = 10.5}},
    ["rbxassetid://16722909609"] = {name = "Striped Eggy", prices = {["default"] = 15.75, ["Ride"] = 26.25, ["Neon"] = 262.5, ["Neon|Ride"] = 249.38, ["Mega"] = 1050, ["Mega|Fly"] = 842.9, ["Mega|Fly|Ride"] = 847.14}},
    ["rbxassetid://4440866155"] = {name = "Farm Egg", prices = {["default"] = 2295.57}},
    ["rbxassetid://88361277330582"] = {name = "Naughty Mistletroll", prices = {["default"] = 98.44, ["Ride"] = 142.7, ["Fly|Ride"] = 289.56, ["Neon"] = 423.57, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 840, ["Mega|Fly|Ride"] = 1243.16}},
    ["rbxassetid://12778919221"] = {name = "Yule Log Dog", prices = {["default"] = 79.38, ["Ride"] = 92.3, ["Fly|Ride"] = 338.87, ["Neon"] = 261.83, ["Neon|Ride"] = 249.38, ["Neon|Fly|Ride"] = 423.57, ["Mega|Ride"] = 989.04, ["Mega|Fly|Ride"] = 989.04}},
    ["rbxassetid://13104112588"] = {name = "Owlbear", prices = {["default"] = 153.72, ["Ride"] = 170.63, ["Fly|Ride"] = 236.25, ["Neon"] = 846.08, ["Neon|Ride"] = 864.94, ["Neon|Fly|Ride"] = 901.05, ["Mega|Fly|Ride"] = 2821.88}},
    ["rbxassetid://11192035130"] = {name = "Undead Jousting Horse", prices = {["default"] = 932.65, ["Fly"] = 2541.38, ["Ride"] = 945, ["Fly|Ride"] = 942.44, ["Neon|Fly|Ride"] = 3281.25, ["Mega|Fly|Ride"] = 17648.74}},
    ["rbxassetid://106575933009346"] = {name = "Fairytale Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://96044273915258"] = {name = "Endangered Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://129993159377616"] = {name = "Peahen", prices = {["default"] = 10.5, ["Ride"] = 41.32, ["Fly|Ride"] = 84.73, ["Neon"] = 99.56, ["Neon|Ride"] = 316.36, ["Neon|Fly|Ride"] = 437.07, ["Mega"] = 922.68, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 524.18}},
    ["rbxassetid://12732812236"] = {name = "Tio De Nadal", prices = {["default"] = 371.69, ["Fly"] = 2100, ["Ride"] = 439.45, ["Fly|Ride"] = 492.19, ["Neon"] = 2499.03, ["Neon|Ride"] = 1575, ["Neon|Fly|Ride"] = 2541.38}},
    ["rbxassetid://13936755787"] = {name = "Wrapped Doll", prices = {["default"] = 39.37}},
    ["rbxassetid://136441478335419"] = {name = "Emberlight", prices = {["default"] = 10.5, ["Ride"] = 24.94, ["Fly|Ride"] = 106.13, ["Neon"] = 61.03, ["Neon|Ride"] = 147.27, ["Neon|Fly|Ride"] = 340.25, ["Mega"] = 334.25, ["Mega|Ride"] = 457.46, ["Mega|Fly|Ride"] = 444.94}},
    ["rbxassetid://17120184484"] = {name = "Rosy Maple Moth", prices = {["default"] = 6.57, ["Fly"] = 346.11, ["Ride"] = 20.65, ["Fly|Ride"] = 65.63, ["Neon"] = 27.69, ["Neon|Ride"] = 51.19, ["Neon|Fly|Ride"] = 156.73, ["Mega"] = 269.07, ["Mega|Ride"] = 453.22, ["Mega|Fly|Ride"] = 371.44}},
    ["rbxassetid://15932251755"] = {name = "Royal Desert Egg", prices = {["default"] = 57.75}},
    ["rbxassetid://8143039289"] = {name = "Golden Walrus", prices = {["default"] = 16.88, ["Ride"] = 28.02, ["Fly|Ride"] = 59.07, ["Neon"] = 141.9, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 206.51, ["Mega"] = 820.66, ["Mega|Ride"] = 1046.21, ["Mega|Fly|Ride"] = 989.04}},
    ["rbxassetid://12187391973"] = {name = "Firefly", prices = {["default"] = 23.6, ["Fly"] = 26.25, ["Ride"] = 26.67, ["Fly|Ride"] = 59.07, ["Neon"] = 126.03, ["Neon|Fly"] = 139.79, ["Neon|Ride"] = 223.13, ["Neon|Fly|Ride"] = 180.03, ["Mega|Ride"] = 817.48, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://3743647944"] = {name = "Parrot", prices = {["default"] = 8471.24, ["Fly"] = 12993.75, ["Ride"] = 6036.19, ["Fly|Ride"] = 4830, ["Neon|Fly|Ride"] = 9419.82, ["Mega|Fly|Ride"] = 35043.75}},
    ["rbxassetid://128454622445076"] = {name = "Dimension Drifter", prices = {["default"] = 7.86, ["Fly"] = 42.37, ["Ride"] = 24.34, ["Fly|Ride"] = 100.33, ["Neon"] = 32.82, ["Neon|Fly"] = 136.12, ["Neon|Ride"] = 55.09, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 271.04, ["Mega|Ride"] = 223.13, ["Mega|Fly|Ride"] = 382.65}},
    ["rbxassetid://15931761708"] = {name = "Desert Egg", prices = {["default"] = 21.95}},
    ["rbxassetid://17747001377"] = {name = "Majestic Pony", prices = {["default"] = 94.77, ["Fly"] = 374.87, ["Ride"] = 140.44, ["Fly|Ride"] = 177.91, ["Neon"] = 579.24, ["Neon|Ride"] = 436.41, ["Neon|Fly|Ride"] = 517.13, ["Mega"] = 2231.25, ["Mega|Fly|Ride"] = 1877.87}},
    ["rbxassetid://94487786469241"] = {name = "Vanilla Penguin", prices = {["default"] = 50.39, ["Fly"] = 141.9, ["Ride"] = 103.69, ["Fly|Ride"] = 185.33, ["Neon"] = 238.49, ["Neon|Ride"] = 169.58, ["Neon|Fly|Ride"] = 334.63, ["Mega"] = 1116.1, ["Mega|Ride"] = 1122.45, ["Mega|Fly|Ride"] = 905.38}},
    ["rbxassetid://6498256211"] = {name = "Octopus", prices = {["default"] = 23.05, ["Fly"] = 70.88, ["Ride"] = 26.25, ["Fly|Ride"] = 67.99, ["Neon"] = 99.56, ["Neon|Ride"] = 119.67, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 590.63, ["Mega|Ride"] = 706.3, ["Mega|Fly|Ride"] = 634.27}},
    ["rbxassetid://110654583245787"] = {name = "Sea Turtle", prices = {["default"] = 4.25, ["Fly"] = 32.55, ["Ride"] = 21.11, ["Fly|Ride"] = 78.73, ["Neon"] = 13.13, ["Neon|Ride"] = 38.84, ["Neon|Fly|Ride"] = 141.9, ["Mega"] = 110.22, ["Mega|Fly"] = 184.26, ["Mega|Ride"] = 141.39, ["Mega|Fly|Ride"] = 241.5}},
    ["rbxassetid://8596147681"] = {name = "Squid", prices = {["default"] = 8.49, ["Fly"] = 127.09, ["Ride"] = 26.25, ["Fly|Ride"] = 71.75, ["Neon"] = 56.96, ["Neon|Ride"] = 84.73, ["Neon|Fly|Ride"] = 129.55, ["Mega"] = 433.13, ["Mega|Ride"] = 395.79, ["Mega|Fly|Ride"] = 500.78}},
    ["rbxassetid://9226723356"] = {name = "Winged Horse", prices = {["default"] = 16.72, ["Fly"] = 24.93, ["Ride"] = 23.63, ["Fly|Ride"] = 45.94, ["Neon"] = 138.73, ["Neon|Fly"] = 169.32, ["Neon|Ride"] = 78.74, ["Neon|Fly|Ride"] = 105, ["Mega|Fly|Ride"] = 523.63}},
    ["rbxassetid://4733386633"] = {name = "Aussie Egg", prices = {["default"] = 190.32}},
    ["rbxassetid://121951206021245"] = {name = "Kiwi Kiwi", prices = {["default"] = 7.86, ["Ride"] = 140.44, ["Fly|Ride"] = 706.3, ["Neon"] = 76.13, ["Neon|Fly|Ride"] = 706.3, ["Mega"] = 603.75, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 635.36}},
    ["rbxassetid://9602676771"] = {name = "Diamond Albatross", prices = {["default"] = 122.84, ["Ride"] = 156.44, ["Fly|Ride"] = 141.9, ["Neon|Ride"] = 1412.59}},
    ["rbxassetid://79965389436178"] = {name = "Sushi Penguin", prices = {["default"] = 39.14, ["Ride"] = 66.94, ["Fly|Ride"] = 218.14, ["Neon"] = 288.75, ["Neon|Ride"] = 280.62, ["Neon|Fly|Ride"] = 313.69, ["Mega"] = 721.87, ["Mega|Ride"] = 956.96, ["Mega|Fly|Ride"] = 832.13}},
    ["rbxassetid://126930507653265"] = {name = "Grim Dragon", prices = {["default"] = 609.77, ["Fly"] = 634.23, ["Ride"] = 614.25, ["Fly|Ride"] = 530.24, ["Neon|Ride"] = 1845.44, ["Neon|Fly|Ride"] = 1575, ["Mega|Fly|Ride"] = 7596.46}},
    ["rbxassetid://87328715505907"] = {name = "Silverback Gorilla", prices = {["default"] = 204.26, ["Ride"] = 236.25, ["Fly|Ride"] = 311.06, ["Neon"] = 945, ["Neon|Ride"] = 922.73, ["Neon|Fly|Ride"] = 918.08, ["Mega|Fly|Ride"] = 4658.13}},
    ["rbxassetid://12733311267"] = {name = "Fool Egg", prices = {["default"] = 84.73}},
    ["rbxassetid://139472202653768"] = {name = "Admin Abuse Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://8938702589"] = {name = "Hawk", prices = {["default"] = 7.6, ["Fly"] = 30.73, ["Ride"] = 19.06, ["Fly|Ride"] = 59.07, ["Neon"] = 39.38, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 105, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 438.29}},
    ["rbxassetid://8938703243"] = {name = "Fallow Deer", prices = {["default"] = 288.47, ["Fly"] = 480.75, ["Ride"] = 300.57, ["Fly|Ride"] = 423.57, ["Neon"] = 1253.76, ["Neon|Ride"] = 1115.63, ["Neon|Fly|Ride"] = 997.5, ["Mega|Fly|Ride"] = 3346.88}},
    ["rbxassetid://4822753124"] = {name = "Diamond Egg", prices = {["default"] = 9.18}},
    ["rbxassetid://114823420678686"] = {name = "Dragonfruit Fox", prices = {["default"] = 61.69, ["Fly"] = 141.9, ["Ride"] = 93.2, ["Fly|Ride"] = 221.34, ["Neon"] = 288.75, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 359.63, ["Neon|Fly|Ride"] = 367.5, ["Mega"] = 1387.17, ["Mega|Ride"] = 1423.19, ["Mega|Fly|Ride"] = 1457.23}},
    ["rbxassetid://102844319137806"] = {name = "Pineapple Owl", prices = {["default"] = 140.18, ["Ride"] = 133.56, ["Fly|Ride"] = 170.63, ["Neon"] = 951.97, ["Neon|Fly"] = 1057.87, ["Neon|Ride"] = 1004.07, ["Neon|Fly|Ride"] = 799.99}},
    ["rbxassetid://82296650763619"] = {name = "Angus Bull", prices = {["default"] = 3.71, ["Fly"] = 108.46, ["Ride"] = 21.11, ["Fly|Ride"] = 95.31, ["Neon"] = 29.6, ["Neon|Ride"] = 49.79, ["Mega"] = 240.19, ["Mega|Ride"] = 222.87, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://12917347755"] = {name = "Sunrise Duckling", prices = {["default"] = 11.7, ["Fly"] = 58.26, ["Ride"] = 26.14, ["Fly|Ride"] = 99.56, ["Neon"] = 65.63, ["Neon|Ride"] = 115.24, ["Neon|Fly|Ride"] = 154.54, ["Mega"] = 301.88, ["Mega|Ride"] = 580.3, ["Mega|Fly|Ride"] = 549.6}},
    ["rbxassetid://139217275750567"] = {name = "Winter Buck", prices = {["default"] = 10.5, ["Fly"] = 31.16, ["Ride"] = 30.19, ["Fly|Ride"] = 120.75, ["Neon"] = 152.24, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 315, ["Mega|Ride"] = 398.37, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://114331718573822"] = {name = "Mochi Meow", prices = {["default"] = 3.94, ["Fly"] = 337.02, ["Ride"] = 52.5, ["Fly|Ride"] = 105.91, ["Neon"] = 13.13, ["Neon|Fly"] = 230.69, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 136.5, ["Mega"] = 105.3, ["Mega|Fly"] = 258.39, ["Mega|Ride"] = 122.28, ["Mega|Fly|Ride"] = 216.57}},
    ["rbxassetid://112560568221286"] = {name = "Strawberry Penguin", prices = {["default"] = 336, ["Fly"] = 418.28, ["Ride"] = 376.95, ["Fly|Ride"] = 392.44, ["Neon|Ride"] = 1603.88, ["Neon|Fly|Ride"] = 1704.94, ["Mega|Fly|Ride"] = 5573.02}},
    ["rbxassetid://116818749091454"] = {name = "Dango Penguins", prices = {["default"] = 42, ["Fly"] = 190.61, ["Ride"] = 92.93, ["Fly|Ride"] = 203.44, ["Neon"] = 262.5, ["Neon|Ride"] = 229.69, ["Neon|Fly|Ride"] = 341.25, ["Mega"] = 918.75, ["Mega|Ride"] = 1311.19, ["Mega|Fly|Ride"] = 1115.63}},
    ["rbxassetid://12480100169"] = {name = "Tree Kangaroo", prices = {["default"] = 52.5, ["Fly"] = 167.45, ["Ride"] = 65.63, ["Fly|Ride"] = 137.68, ["Neon|Ride"] = 282.75, ["Neon|Fly|Ride"] = 388.5, ["Mega"] = 1599.69, ["Mega|Ride"] = 1645.83, ["Mega|Fly|Ride"] = 1410.48}},
    ["rbxassetid://75106733244906"] = {name = "Golden Hummingbird", prices = {["default"] = 15.84, ["Fly"] = 65.63, ["Ride"] = 33.91, ["Fly|Ride"] = 281.69, ["Neon|Ride"] = 70.96, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://76354526914534"] = {name = "Frostclaw", prices = {["default"] = 10.28, ["Ride"] = 32.8, ["Fly|Ride"] = 77.44, ["Neon"] = 80.17, ["Neon|Ride"] = 94.25, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 353.07, ["Mega|Fly"] = 525, ["Mega|Ride"] = 353.07, ["Mega|Fly|Ride"] = 422.63}},
    ["rbxassetid://121712578077668"] = {name = "Blue Whale", prices = {["default"] = 2.1, ["Fly"] = 51.72, ["Ride"] = 18.72, ["Fly|Ride"] = 57.2, ["Neon"] = 10.5, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 29.91, ["Neon|Fly|Ride"] = 105, ["Mega"] = 99.75, ["Mega|Ride"] = 113.3, ["Mega|Fly|Ride"] = 211.79}},
    ["rbxassetid://76035105070441"] = {name = "Fairy Bat Dragon", prices = {["default"] = 840, ["Fly"] = 787.5, ["Ride"] = 721.88, ["Fly|Ride"] = 721.88, ["Neon"] = 2400.55, ["Neon|Ride"] = 2625, ["Neon|Fly|Ride"] = 1935.94, ["Mega"] = 7766.01, ["Mega|Fly|Ride"] = 6353.43}},
    ["rbxassetid://105346917979221"] = {name = "Aurora Fox", prices = {["default"] = 154.51, ["Fly"] = 262.63, ["Ride"] = 164.07, ["Fly|Ride"] = 205.83, ["Neon"] = 978.08, ["Neon|Ride"] = 774.14, ["Neon|Fly|Ride"] = 677.8, ["Mega"] = 10589.03, ["Mega|Ride"] = 5843.97, ["Mega|Fly|Ride"] = 2651.76}},
    ["rbxassetid://120475294381736"] = {name = "Glormy Hound", prices = {["default"] = 70.96, ["Fly"] = 126.03, ["Ride"] = 99.56, ["Fly|Ride"] = 150.82, ["Neon"] = 268.98, ["Neon|Ride"] = 268.98, ["Neon|Fly|Ride"] = 459.38, ["Mega|Ride"] = 1224.57, ["Mega|Fly|Ride"] = 1071.63}},
    ["rbxassetid://15570696642"] = {name = "Glacier Kitsune", prices = {["default"] = 127.09, ["Fly"] = 312.39, ["Ride"] = 112.22, ["Fly|Ride"] = 154.61, ["Neon"] = 762.42, ["Neon|Fly|Ride"] = 677.72, ["Mega"] = 10589.03, ["Mega|Fly|Ride"] = 2099.99}},
    ["rbxassetid://16548792521"] = {name = "Golden Hamster", prices = {["default"] = 16.96, ["Ride"] = 28.67, ["Fly|Ride"] = 70.96, ["Neon"] = 77.44, ["Neon|Ride"] = 131.33, ["Neon|Fly|Ride"] = 305.82, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 769.3}},
    ["rbxassetid://12935498875"] = {name = "Field Mouse", prices = {["default"] = 177.19, ["Ride"] = 233.63, ["Fly|Ride"] = 262.5, ["Neon"] = 1200.81, ["Neon|Ride"] = 853.13, ["Neon|Fly|Ride"] = 1050, ["Mega"] = 5244.75, ["Mega|Fly|Ride"] = 3052.07}},
    ["rbxassetid://16548793509"] = {name = "Diamond Hamster", prices = {["default"] = 87.29, ["Fly"] = 105, ["Ride"] = 100.38, ["Fly|Ride"] = 157.49, ["Neon|Ride"] = 296.51, ["Mega|Fly|Ride"] = 1930.02}},
    ["rbxassetid://78823655016197"] = {name = "Jekyll Hydra", prices = {["default"] = 1230.93, ["Ride"] = 1152.97, ["Fly|Ride"] = 1092.81, ["Neon"] = 13125, ["Neon|Ride"] = 12706.84, ["Neon|Fly|Ride"] = 4728.7, ["Mega"] = 50827.34, ["Mega|Fly|Ride"] = 15531.99}},
    ["rbxassetid://96735424372947"] = {name = "Glormy Dolphin", prices = {["default"] = 7.6, ["Fly"] = 50.85, ["Ride"] = 32.82, ["Fly|Ride"] = 70.88, ["Neon"] = 52.96, ["Neon|Fly"] = 141.9, ["Neon|Ride"] = 60.36, ["Neon|Fly|Ride"] = 126.55, ["Mega"] = 235.2, ["Mega|Fly"] = 292.27, ["Mega|Ride"] = 236.25, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://16898331554"] = {name = "Princess Capuchin Monkey", prices = {["default"] = 33.48, ["Fly"] = 141.9, ["Ride"] = 65.63, ["Fly|Ride"] = 277.45, ["Neon"] = 262.63, ["Neon|Ride"] = 237.57, ["Neon|Fly|Ride"] = 519.37, ["Mega"] = 949.86, ["Mega|Ride"] = 908.56, ["Mega|Fly|Ride"] = 1048.95}},
    ["rbxassetid://4315743450"] = {name = "Queen Bee", prices = {["default"] = 70.51, ["Fly"] = 76.13, ["Ride"] = 61.69, ["Fly|Ride"] = 69.5, ["Neon|Ride"] = 317.69, ["Neon|Fly|Ride"] = 317.69, ["Mega|Fly|Ride"] = 1355.82}},
    ["rbxassetid://5067924789"] = {name = "Monkey King", prices = {["default"] = 2678.74, ["Ride"] = 720.57, ["Fly|Ride"] = 774.38, ["Neon|Fly|Ride"] = 2756.24, ["Mega|Fly|Ride"] = 15750}},
    ["rbxassetid://10284283561"] = {name = "Black-Chested Pheasant", prices = {["default"] = 374.87, ["Ride"] = 402.4, ["Fly|Ride"] = 262.5, ["Neon|Ride"] = 1694.26, ["Neon|Fly|Ride"] = 1260, ["Mega|Fly|Ride"] = 7535.92}},
    ["rbxassetid://15504845135"] = {name = "Candy Hare", prices = {["default"] = 78.75, ["Ride"] = 105, ["Fly|Ride"] = 214.15, ["Neon"] = 626.89, ["Neon|Ride"] = 385.25, ["Neon|Fly|Ride"] = 525, ["Mega"] = 2422.03, ["Mega|Ride"] = 2091.35, ["Mega|Fly|Ride"] = 1791.24}},
    ["rbxassetid://11758575657"] = {name = "Lunar Moon Bear", prices = {["default"] = 6.57, ["Fly"] = 40.31, ["Ride"] = 26.25, ["Fly|Ride"] = 65.42, ["Neon"] = 51.82, ["Neon|Ride"] = 71.19, ["Neon|Fly|Ride"] = 133.13, ["Mega"] = 461.34, ["Mega|Ride"] = 501.94, ["Mega|Fly|Ride"] = 682.5}},
    ["rbxassetid://10318105392"] = {name = "Green Butterfly", prices = {["default"] = 31.48, ["Fly"] = 42.03, ["Ride"] = 39.01, ["Fly|Ride"] = 69.65, ["Neon"] = 210, ["Neon|Fly"] = 282.75, ["Neon|Ride"] = 133.02, ["Neon|Fly|Ride"] = 170.71, ["Mega"] = 798.44, ["Mega|Ride"] = 1207.16, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://84813815094145"] = {name = "Mermicorn", prices = {["default"] = 844.07, ["Ride"] = 878.25, ["Fly|Ride"] = 860.99, ["Neon|Ride"] = 2756.25, ["Neon|Fly|Ride"] = 2821.87, ["Mega|Fly|Ride"] = 13533.29}},
    ["rbxassetid://4507163112"] = {name = "Christmas Egg", prices = {["default"] = 953.03}},
    ["rbxassetid://14689005829"] = {name = "Blazing Lion", prices = {["default"] = 4153.07, ["Ride"] = 4065.14, ["Fly|Ride"] = 3724.42, ["Neon|Ride"] = 23260.42, ["Neon|Fly|Ride"] = 22590.64, ["Mega|Fly|Ride"] = 90360.41}},
    ["rbxassetid://123647431892215"] = {name = "Hero Gibbon", prices = {["default"] = 139.12, ["Fly"] = 210.71, ["Ride"] = 118.13, ["Fly|Ride"] = 379.32, ["Neon"] = 851.82, ["Neon|Ride"] = 1230.68, ["Neon|Fly|Ride"] = 851.82, ["Mega"] = 5929.87, ["Mega|Fly|Ride"] = 3318.61}},
    ["rbxassetid://106457467498193"] = {name = "Scorching Kaijunior", prices = {["default"] = 62.49, ["Ride"] = 121.93, ["Fly|Ride"] = 157.5, ["Neon"] = 367.45, ["Neon|Ride"] = 368.51, ["Neon|Fly|Ride"] = 367.45, ["Mega|Ride"] = 2115.7, ["Mega|Fly|Ride"] = 3075.97}},
    ["rbxassetid://10926054030"] = {name = "Chimera", prices = {["default"] = 10.28, ["Fly"] = 42.37, ["Ride"] = 25.39, ["Fly|Ride"] = 73.43, ["Neon"] = 60.93, ["Neon|Ride"] = 76.13, ["Neon|Fly|Ride"] = 145.69, ["Mega"] = 536.88, ["Mega|Ride"] = 515.7, ["Mega|Fly|Ride"] = 571.82}},
    ["rbxassetid://9490242683"] = {name = "Golden King Penguin", prices = {["default"] = 13.12, ["Fly"] = 32.84, ["Ride"] = 17.49, ["Fly|Ride"] = 43.84, ["Neon"] = 164.14, ["Neon|Ride"] = 180.78, ["Neon|Fly|Ride"] = 274.26, ["Mega"] = 1312.5, ["Mega|Ride"] = 677.03, ["Mega|Fly|Ride"] = 583.47}},
    ["rbxassetid://17119623510"] = {name = "Mushroom Friend", prices = {["default"] = 12.71, ["Fly"] = 38.13, ["Ride"] = 27.57, ["Fly|Ride"] = 98.28, ["Neon"] = 94.95, ["Neon|Ride"] = 113.32, ["Neon|Fly|Ride"] = 145.06, ["Mega"] = 465.93, ["Mega|Ride"] = 423.56, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://17174656536"] = {name = "Golden Tortoise Beetle", prices = {["default"] = 2.63, ["Fly"] = 39.38, ["Ride"] = 18.38, ["Fly|Ride"] = 70.96, ["Neon"] = 32.82, ["Neon|Fly"] = 154.56, ["Neon|Ride"] = 40.32, ["Neon|Fly|Ride"] = 105.91, ["Mega"] = 210, ["Mega|Ride"] = 345.22, ["Mega|Fly|Ride"] = 330.75}},
    ["rbxassetid://84310117840681"] = {name = "Super Saru", prices = {["default"] = 19.69, ["Ride"] = 36.91, ["Fly|Ride"] = 169.44, ["Neon"] = 156.73, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 144.38, ["Mega"] = 565.47, ["Mega|Ride"] = 745.48, ["Mega|Fly|Ride"] = 723.16}},
    ["rbxassetid://77177643028234"] = {name = "Phantom Dragon", prices = {["default"] = 184.63, ["Fly"] = 236.25, ["Ride"] = 211.32, ["Fly|Ride"] = 246.75, ["Neon"] = 986.27, ["Neon|Fly"] = 876.6, ["Neon|Ride"] = 721.88, ["Neon|Fly|Ride"] = 754.69, ["Mega"] = 6562.5, ["Mega|Ride"] = 4235.63, ["Mega|Fly|Ride"] = 2753.16}},
    ["rbxassetid://6245080265"] = {name = "Metal Ox", prices = {["default"] = 2.1, ["Fly"] = 14.34, ["Ride"] = 14.7, ["Fly|Ride"] = 39.38, ["Neon"] = 13.13, ["Neon|Fly"] = 99.56, ["Neon|Ride"] = 25.33, ["Neon|Fly|Ride"] = 68.19, ["Mega"] = 156.19, ["Mega|Ride"] = 211.08, ["Mega|Fly|Ride"] = 170.63}},
    ["rbxassetid://3181728194"] = {name = "Unicorn", prices = {["default"] = 26.25, ["Fly"] = 69.9, ["Ride"] = 55.38, ["Fly|Ride"] = 118.81, ["Neon"] = 152.87, ["Neon|Fly"] = 275.34, ["Neon|Ride"] = 154.88, ["Neon|Fly|Ride"] = 229.04, ["Mega"] = 502.93, ["Mega|Ride"] = 522.38, ["Mega|Fly|Ride"] = 522.38}},
    ["rbxassetid://4708551322"] = {name = "Turtle", prices = {["default"] = 800.63, ["Ride"] = 768.75, ["Fly|Ride"] = 774.38, ["Neon|Ride"] = 1548.75, ["Neon|Fly|Ride"] = 1509.38, ["Mega|Fly|Ride"] = 3281.25}},
    ["rbxassetid://5721844281"] = {name = "T-Rex", prices = {["default"] = 30.19, ["Fly"] = 68.82, ["Ride"] = 28.88, ["Fly|Ride"] = 62.71, ["Neon|Fly"] = 461.37, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 1575, ["Mega|Ride"] = 895.13, ["Mega|Fly|Ride"] = 632.63}},
    ["rbxassetid://16127039676"] = {name = "Midnight Dragon", prices = {["default"] = 239.32, ["Fly"] = 239.32, ["Ride"] = 223.13, ["Fly|Ride"] = 287.44, ["Neon"] = 951.97, ["Neon|Ride"] = 1046.14, ["Neon|Fly|Ride"] = 984.38, ["Mega|Fly|Ride"] = 4147.42}},
    ["rbxassetid://7734925172"] = {name = "Halloween White Ghost Dragon", prices = {["default"] = 106.32, ["Fly"] = 127.32, ["Ride"] = 118.13, ["Fly|Ride"] = 121.78, ["Neon"] = 422.51, ["Neon|Fly"] = 643.82, ["Neon|Ride"] = 494.53, ["Neon|Fly|Ride"] = 422.51, ["Mega|Fly|Ride"] = 2231.25}},
    ["rbxassetid://18508016126"] = {name = "Bush Elephant", prices = {["default"] = 524.46, ["Ride"] = 537.18, ["Fly|Ride"] = 720.06, ["Neon"] = 2062.76, ["Neon|Fly|Ride"] = 1913.45, ["Mega|Fly|Ride"] = 11090.96}},
    ["rbxassetid://78218981883168"] = {name = "Coconut Friend", prices = {["default"] = 14.44, ["Fly"] = 85.38, ["Ride"] = 28.5, ["Fly|Ride"] = 63, ["Neon"] = 61.74, ["Neon|Fly"] = 276.83, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 337.97, ["Mega|Ride"] = 235.1, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://4184878050"] = {name = "Evil Unicorn", prices = {["default"] = 3117.19, ["Fly"] = 3939.31, ["Ride"] = 3600.28, ["Fly|Ride"] = 3066.6, ["Neon"] = 14610, ["Neon|Fly|Ride"] = 5248.68, ["Mega|Fly|Ride"] = 25058.25}},
    ["rbxassetid://103896000727935"] = {name = "Aestus", prices = {["default"] = 70.96, ["Fly"] = 136.15, ["Ride"] = 78.75, ["Fly|Ride"] = 118.13, ["Neon"] = 394.78, ["Neon|Fly"] = 322.96, ["Neon|Ride"] = 423.57, ["Neon|Fly|Ride"] = 367.12, ["Mega"] = 1482.48, ["Mega|Fly|Ride"] = 1538.57}},
    ["rbxassetid://9922229151"] = {name = "Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 38.13, ["Ride"] = 18.06, ["Fly|Ride"] = 57.2, ["Neon"] = 10.6, ["Neon|Fly"] = 88.97, ["Neon|Ride"] = 26.51, ["Neon|Fly|Ride"] = 74.13, ["Mega"] = 98.42, ["Mega|Fly"] = 452.82, ["Mega|Ride"] = 152.25, ["Mega|Fly|Ride"] = 231}},
    ["rbxassetid://82820245821381"] = {name = "Temple Friend", prices = {["default"] = 3.82, ["Ride"] = 27.56, ["Fly|Ride"] = 127.05, ["Neon"] = 11.79, ["Neon|Fly"] = 52.5, ["Neon|Ride"] = 46.6, ["Neon|Fly|Ride"] = 141.91, ["Mega"] = 113.37, ["Mega|Ride"] = 162.65, ["Mega|Fly|Ride"] = 312.39}},
    ["rbxassetid://6404812861"] = {name = "Diamond Ladybug", prices = {["default"] = 36.02, ["Fly"] = 40.32, ["Ride"] = 39.12, ["Fly|Ride"] = 44.31, ["Neon|Ride"] = 141.9, ["Neon|Fly|Ride"] = 223.13, ["Mega|Fly|Ride"] = 741.24}},
    ["rbxassetid://107535752953647"] = {name = "Strawberry Tortle", prices = {["default"] = 528.94, ["Fly"] = 707.44, ["Ride"] = 472.5, ["Fly|Ride"] = 600.42, ["Neon"] = 3388.51, ["Neon|Ride"] = 4894.26, ["Neon|Fly|Ride"] = 2911.99, ["Mega|Fly|Ride"] = 13840.07}},
    ["rbxassetid://95844539868957"] = {name = "Amethyst Penguin", prices = {["default"] = 3659.25, ["Ride"] = 4052.44, ["Fly|Ride"] = 3921.75}},
    ["rbxassetid://6240249282"] = {name = "Guardian Lion", prices = {["default"] = 15.74, ["Fly"] = 25.43, ["Ride"] = 21.19, ["Fly|Ride"] = 39.37, ["Neon"] = 620.53, ["Neon|Ride"] = 108.94, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 2541.38, ["Mega|Ride"] = 2020.67, ["Mega|Fly|Ride"] = 546.3}},
    ["rbxassetid://11496077150"] = {name = "Ice Moth Dragon", prices = {["default"] = 13.13, ["Fly"] = 56.94, ["Ride"] = 28.55, ["Fly|Ride"] = 70.96, ["Neon"] = 65.67, ["Neon|Fly"] = 105.91, ["Neon|Ride"] = 65.1, ["Neon|Fly|Ride"] = 138.33, ["Mega"] = 420.76, ["Mega|Ride"] = 523.63, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://5862774166"] = {name = "Skele-Rex", prices = {["default"] = 35.44, ["Fly"] = 62.98, ["Ride"] = 35.44, ["Fly|Ride"] = 65.62, ["Neon"] = 211.79, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 224.44, ["Mega|Fly|Ride"] = 824.75}},
    ["rbxassetid://11773429123"] = {name = "Nessie", prices = {["default"] = 182.7, ["Fly"] = 226.63, ["Ride"] = 177.19, ["Fly|Ride"] = 252.29, ["Neon"] = 791.02, ["Neon|Ride"] = 918.75, ["Neon|Fly|Ride"] = 774.38, ["Mega"] = 10589.03, ["Mega|Fly|Ride"] = 3084.38}},
    ["rbxassetid://121782270350526"] = {name = "Dark Choccybunny", prices = {["default"] = 2.63, ["Ride"] = 36.75, ["Neon"] = 14.44, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 63.55, ["Neon|Fly|Ride"] = 282.75, ["Mega"] = 91.11, ["Mega|Ride"] = 148.32, ["Mega|Fly|Ride"] = 327.48}},
    ["rbxassetid://129591977577854"] = {name = "Ballet Swan", prices = {["default"] = 159.13, ["Fly"] = 317.69, ["Ride"] = 172.62, ["Fly|Ride"] = 187.32, ["Neon"] = 599.78, ["Neon|Fly"] = 960.44, ["Neon|Ride"] = 711.38, ["Neon|Fly|Ride"] = 927.3, ["Mega"] = 3458.39, ["Mega|Ride"] = 3230.73, ["Mega|Fly|Ride"] = 2624.99}},
    ["rbxassetid://9669227320"] = {name = "Zodiac Minion Chick", prices = {["default"] = 2.1, ["Fly"] = 19.31, ["Ride"] = 18.38, ["Fly|Ride"] = 37.08, ["Neon"] = 16.96, ["Neon|Fly"] = 70.96, ["Neon|Ride"] = 31.01, ["Neon|Fly|Ride"] = 92.13, ["Mega"] = 196.88, ["Mega|Ride"] = 169.44, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://13462536955"] = {name = "Caelum Cervi", prices = {["default"] = 184.61, ["Fly"] = 322.22, ["Ride"] = 225.75, ["Fly|Ride"] = 240.39, ["Neon"] = 1303.53, ["Neon|Fly|Ride"] = 1243.16, ["Mega"] = 10589.03, ["Mega|Ride"] = 5789.04, ["Mega|Fly|Ride"] = 7034.11}},
    ["rbxassetid://10137833794"] = {name = "Green-Chested Pheasant", prices = {["default"] = 7.96, ["Fly"] = 63, ["Ride"] = 20.05, ["Fly|Ride"] = 67.78, ["Neon"] = 84.73, ["Neon|Fly"] = 292.98, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 141.9, ["Mega|Ride"] = 593, ["Mega|Fly|Ride"] = 505.32}},
    ["rbxassetid://16994954002"] = {name = "Brachiosaurus", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Fly|Ride"] = 52.5, ["Neon"] = 7.33, ["Neon|Fly"] = 170.63, ["Neon|Ride"] = 31.14, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 60.31, ["Mega|Fly"] = 423.57, ["Mega|Ride"] = 97.13, ["Mega|Fly|Ride"] = 108.05}},
    ["rbxassetid://121938982134212"] = {name = "Gecko Ducky", prices = {["default"] = 2.1, ["Ride"] = 42.37, ["Neon"] = 2.63, ["Neon|Ride"] = 31.16, ["Mega"] = 21, ["Mega|Ride"] = 52.5}},
    ["rbxassetid://17649624018"] = {name = "Kid Goat", prices = {["default"] = 2.1, ["Ride"] = 39.38, ["Fly|Ride"] = 139.63, ["Neon"] = 6.6, ["Neon|Ride"] = 28.61, ["Neon|Fly|Ride"] = 105.91, ["Mega"] = 65.63, ["Mega|Fly"] = 153779.13, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 124.69}},
    ["rbxassetid://4440867127"] = {name = "Chicken", prices = {["default"] = 49.8, ["Fly"] = 525, ["Ride"] = 75.63, ["Fly|Ride"] = 131.25, ["Neon"] = 282.19, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 301.88, ["Mega|Ride"] = 1181.25, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://5721844165"] = {name = "Tasmanian Tiger", prices = {["default"] = 2.1, ["Fly"] = 45.82, ["Ride"] = 23.31, ["Fly|Ride"] = 32.82, ["Neon"] = 6.12, ["Neon|Ride"] = 40.68, ["Neon|Fly|Ride"] = 105.91, ["Mega"] = 129.94, ["Mega|Ride"] = 141.9, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://14146063876"] = {name = "Cockroach", prices = {["default"] = 7.35, ["Ride"] = 62.61, ["Neon"] = 72.19, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 423.57, ["Mega"] = 339.94, ["Mega|Ride"] = 409.81, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://135555287601448"] = {name = "Rubber Ducky", prices = {["default"] = 2.03, ["Fly|Ride"] = 84.73, ["Neon"] = 2.1, ["Neon|Ride"] = 84.73, ["Neon|Fly|Ride"] = 240.39, ["Mega"] = 14.3, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 137.82}},
    ["rbxassetid://9664487060"] = {name = "Ant", prices = {["default"] = 2.05, ["Fly"] = 15.04, ["Ride"] = 15.9, ["Fly|Ride"] = 36.02, ["Neon"] = 2.1, ["Neon|Fly"] = 13.13, ["Neon|Ride"] = 13.13, ["Neon|Fly|Ride"] = 36.92, ["Mega"] = 9.17, ["Mega|Fly"] = 41.32, ["Mega|Ride"] = 18.36, ["Mega|Fly|Ride"] = 62.25}},
    ["rbxassetid://3293758505"] = {name = "Otter", prices = {["default"] = 2.1, ["Fly"] = 15.9, ["Ride"] = 13.13, ["Fly|Ride"] = 43.84, ["Neon"] = 2.1, ["Neon|Fly"] = 39.35, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 38.06, ["Mega"] = 28.88, ["Mega|Fly"] = 70.88, ["Mega|Ride"] = 26.25, ["Mega|Fly|Ride"] = 105.89}},
    ["rbxassetid://79698905581979"] = {name = "Ms. Muffet", prices = {["default"] = 2.03, ["Neon"] = 2.1, ["Mega"] = 11.17, ["Mega|Fly"] = 76.26, ["Mega|Ride"] = 57.2, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://13620861015"] = {name = "Flying Fish", prices = {["default"] = 2.1, ["Fly"] = 31.08, ["Ride"] = 14.43, ["Fly|Ride"] = 107.63, ["Neon"] = 6.57, ["Neon|Ride"] = 48.57, ["Neon|Fly|Ride"] = 70.45, ["Mega"] = 19.67, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 99.56}},
    ["rbxassetid://100439668574210"] = {name = "Jiggly Jerboa", prices = {["default"] = 2.1, ["Neon"] = 2.5, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 15.75, ["Mega|Ride"] = 154.55, ["Mega|Fly|Ride"] = 211.79}},
    ["rbxassetid://14815828879"] = {name = "Ghost", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 18.38, ["Fly|Ride"] = 46.16, ["Neon"] = 4.25, ["Neon|Fly"] = 28.61, ["Neon|Ride"] = 19.02, ["Neon|Fly|Ride"] = 66.86, ["Mega"] = 38.06, ["Mega|Fly"] = 78.75, ["Mega|Ride"] = 51.08, ["Mega|Fly|Ride"] = 108.94}},
    ["rbxassetid://140565380261180"] = {name = "Galapagos Sea Lion", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 69.19, ["Mega"] = 10.59, ["Mega|Ride"] = 33.91, ["Mega|Fly|Ride"] = 282.75}},
    ["rbxassetid://14146188240"] = {name = "Bluebottle Fly", prices = {["default"] = 2.1, ["Ride"] = 140.44, ["Fly|Ride"] = 281.69, ["Neon"] = 11.82, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 123.43, ["Mega|Ride"] = 169.44}},
    ["rbxassetid://15930540035"] = {name = "Sandfish", prices = {["default"] = 2.1, ["Ride"] = 56.44, ["Fly|Ride"] = 65.63, ["Neon"] = 28.39, ["Neon|Ride"] = 31.77, ["Mega"] = 139.13}},
    ["rbxassetid://74774507671765"] = {name = "Island Tarsier", prices = {["default"] = 2.1, ["Ride"] = 28.61, ["Neon"] = 4.61, ["Neon|Fly"] = 36.02, ["Neon|Ride"] = 32.69, ["Mega"] = 21, ["Mega|Ride"] = 33.78}},
    ["rbxassetid://9678196095"] = {name = "Mouse", prices = {["default"] = 2.1, ["Fly"] = 15.64, ["Ride"] = 15.65, ["Neon"] = 2.1, ["Neon|Fly"] = 31.08, ["Neon|Ride"] = 13.71, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 6.57, ["Mega|Fly"] = 52.47, ["Mega|Ride"] = 15.75, ["Mega|Fly|Ride"] = 40.69}},
    ["rbxassetid://100695038890951"] = {name = "Basic Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13104111122"] = {name = "Piranha", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 218.19, ["Neon"] = 28.61, ["Neon|Fly|Ride"] = 77.28, ["Mega"] = 211.79, ["Mega|Fly"] = 282.75}},
    ["rbxassetid://110856597065248"] = {name = "Bakeneko", prices = {["default"] = 2.1, ["Ride"] = 52.5, ["Fly|Ride"] = 44.63, ["Neon"] = 3.93, ["Neon|Ride"] = 21.11, ["Mega"] = 15.9, ["Mega|Ride"] = 32.81, ["Mega|Fly|Ride"] = 78.75}},
    ["rbxassetid://128979941112615"] = {name = "Dirty Ducky", prices = {["default"] = 2.1, ["Ride"] = 59.07, ["Neon"] = 9.28, ["Mega"] = 60.2, ["Mega|Ride"] = 103.79, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://12479656052"] = {name = "Maleo Bird", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 21.98, ["Fly|Ride"] = 192.74, ["Neon"] = 17.4, ["Neon|Fly"] = 91.12, ["Neon|Ride"] = 28.61, ["Neon|Fly|Ride"] = 127.09, ["Mega"] = 42.37, ["Mega|Ride"] = 105.91, ["Mega|Fly|Ride"] = 423.57}},
    ["rbxassetid://3200646599"] = {name = "Cat", prices = {["default"] = 2.05, ["Fly"] = 15.83, ["Ride"] = 9.18, ["Fly|Ride"] = 42.37, ["Neon"] = 2.1, ["Neon|Fly"] = 11.82, ["Neon|Ride"] = 11.21, ["Neon|Fly|Ride"] = 32.82, ["Mega"] = 10.49, ["Mega|Fly"] = 19.69, ["Mega|Ride"] = 16.78, ["Mega|Fly|Ride"] = 43.32}},
    ["rbxassetid://12479810452"] = {name = "Bali Starling", prices = {["default"] = 2.1, ["Fly"] = 25.92, ["Ride"] = 27.57, ["Fly|Ride"] = 56.44, ["Neon"] = 9.03, ["Neon|Ride"] = 102.94, ["Mega"] = 109.58, ["Mega|Ride"] = 164.07, ["Mega|Fly|Ride"] = 198.02}},
    ["rbxassetid://9982819219"] = {name = "Dugong", prices = {["default"] = 2.1, ["Fly"] = 112.88, ["Ride"] = 70.96, ["Neon"] = 61.95, ["Neon|Ride"] = 84.71, ["Neon|Fly|Ride"] = 252.1, ["Mega"] = 249.38, ["Mega|Ride"] = 283.02, ["Mega|Fly|Ride"] = 519.1}},
    ["rbxassetid://3181727229"] = {name = "Buffalo", prices = {["default"] = 2.05, ["Fly"] = 45.39, ["Ride"] = 13.12, ["Fly|Ride"] = 39.22, ["Neon"] = 2.1, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 15.84, ["Neon|Fly|Ride"] = 42, ["Mega"] = 23.63, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 40.69, ["Mega|Fly|Ride"] = 72.16}},
    ["rbxassetid://99694153348188"] = {name = "Urchin", prices = {["default"] = 2.1, ["Ride"] = 31.5, ["Neon"] = 4.61, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 105, ["Mega"] = 33.79, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 150.38}},
    ["rbxassetid://84089584046947"] = {name = "Blue Butterfly", prices = {["default"] = 2.1, ["Ride"] = 28.88, ["Fly|Ride"] = 131.25, ["Neon"] = 3.92, ["Neon|Fly"] = 75.21, ["Neon|Fly|Ride"] = 282.75, ["Mega"] = 23.63, ["Mega|Ride"] = 36.02, ["Mega|Fly|Ride"] = 162.75}},
    ["rbxassetid://124485808787576"] = {name = "Tegu", prices = {["default"] = 2.1, ["Fly"] = 57.2, ["Ride"] = 12.48, ["Fly|Ride"] = 33.83, ["Neon"] = 2.1, ["Neon|Fly"] = 41.32, ["Neon|Ride"] = 18.9, ["Neon|Fly|Ride"] = 3150, ["Mega"] = 7.88, ["Mega|Ride"] = 55.06, ["Mega|Fly|Ride"] = 113.3}},
    ["rbxassetid://8938703774"] = {name = "Bullfrog", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 12.71, ["Fly|Ride"] = 77.74, ["Neon"] = 4.57, ["Neon|Fly"] = 18.38, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 50.76, ["Mega"] = 123.38, ["Mega|Fly"] = 75.21, ["Mega|Ride"] = 140.44, ["Mega|Fly|Ride"] = 141.9}},
    ["rbxassetid://102746202827395"] = {name = "Hopbop", prices = {["default"] = 2.1, ["Ride"] = 26.24, ["Neon"] = 2.63, ["Mega"] = 48.45, ["Mega|Ride"] = 97.43, ["Mega|Fly|Ride"] = 154.62}},
    ["rbxassetid://6498255997"] = {name = "Stingray", prices = {["default"] = 2.1, ["Fly"] = 15.68, ["Ride"] = 12.08, ["Fly|Ride"] = 46.15, ["Neon"] = 4.66, ["Neon|Fly"] = 70.96, ["Neon|Ride"] = 18, ["Neon|Fly|Ride"] = 72.19, ["Mega"] = 128.63, ["Mega|Fly"] = 99.56, ["Mega|Ride"] = 85.3, ["Mega|Fly|Ride"] = 81.03}},
    ["rbxassetid://13104106555"] = {name = "Mosquito", prices = {["default"] = 2.1, ["Ride"] = 39.38, ["Neon"] = 43.76, ["Mega"] = 154.55, ["Mega|Ride"] = 635.36, ["Mega|Fly|Ride"] = 1164.81}},
    ["rbxassetid://5721843483"] = {name = "Ground Sloth", prices = {["default"] = 2.1, ["Fly"] = 15.9, ["Ride"] = 14.44, ["Fly|Ride"] = 706.3, ["Neon"] = 6.36, ["Neon|Fly"] = 141.9, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 77.28, ["Mega"] = 138.73, ["Mega|Ride"] = 80.48, ["Mega|Fly|Ride"] = 272.88}},
    ["rbxassetid://4506925908"] = {name = "Robin", prices = {["default"] = 2.1, ["Fly"] = 27.34, ["Ride"] = 17.37, ["Neon"] = 9.18, ["Neon|Fly"] = 32.84, ["Neon|Ride"] = 31.14, ["Neon|Fly|Ride"] = 77.44, ["Mega"] = 150.94, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 194.24}},
    ["rbxassetid://10382786163"] = {name = "Sado Mole", prices = {["default"] = 2.1, ["Fly"] = 80.07, ["Ride"] = 65.63, ["Neon"] = 39.37, ["Mega"] = 307.96}},
    ["rbxassetid://14471275373"] = {name = "Ash Zebra", prices = {["default"] = 15.9, ["Neon"] = 184.26, ["Mega|Ride"] = 345.22, ["Mega|Fly|Ride"] = 423.57}},
    ["rbxassetid://15923574361"] = {name = "Armadillo", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Neon"] = 57.42, ["Neon|Ride"] = 118.13, ["Mega"] = 292.97, ["Mega|Ride"] = 296.51, ["Mega|Fly|Ride"] = 563.36}},
    ["rbxassetid://15921927876"] = {name = "Coyote", prices = {["default"] = 3.92, ["Ride"] = 74.82, ["Neon"] = 42.21, ["Neon|Ride"] = 119.97, ["Neon|Fly|Ride"] = 207.61, ["Mega"] = 290.07, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 519.75}},
    ["rbxassetid://74353184935672"] = {name = "Sheepdog Ducky", prices = {["default"] = 2.1, ["Ride"] = 42.37, ["Neon"] = 2.1, ["Neon|Ride"] = 34.13, ["Mega"] = 14.11, ["Mega|Fly"] = 141.9, ["Mega|Ride"] = 42.37, ["Mega|Fly|Ride"] = 139.79}},
    ["rbxassetid://4748889845"] = {name = "Easter 2020 Egg", prices = {["default"] = 69.25}},
    ["rbxassetid://4752655872"] = {name = "Chick", prices = {["default"] = 4.25, ["Fly"] = 17.22, ["Ride"] = 21.19, ["Fly|Ride"] = 49.88, ["Neon"] = 33.91, ["Neon|Ride"] = 41.32, ["Neon|Fly|Ride"] = 62.29, ["Mega"] = 307.96, ["Mega|Ride"] = 210, ["Mega|Fly|Ride"] = 248.07}},
    ["rbxassetid://17174085645"] = {name = "Garden Snake", prices = {["default"] = 2.1, ["Fly"] = 11.66, ["Ride"] = 15.9, ["Fly|Ride"] = 41.99, ["Neon"] = 2.46, ["Neon|Ride"] = 33.63, ["Neon|Fly|Ride"] = 77.28, ["Mega"] = 18.9, ["Mega|Ride"] = 60.38, ["Mega|Fly|Ride"] = 263.82}},
    ["rbxassetid://17661844380"] = {name = "Show Pony", prices = {["default"] = 2.1, ["Ride"] = 18.47, ["Fly|Ride"] = 387.28, ["Neon"] = 4.7, ["Neon|Ride"] = 25.43, ["Mega"] = 22.62, ["Mega|Ride"] = 46.15, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://8077196440"] = {name = "Walrus", prices = {["default"] = 2.1, ["Fly"] = 45.94, ["Ride"] = 14.05, ["Neon"] = 9.18, ["Neon|Ride"] = 28.61, ["Neon|Fly|Ride"] = 70.96, ["Mega|Ride"] = 113.32, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://13104118499"] = {name = "Liger", prices = {["default"] = 3.4, ["Ride"] = 23.08, ["Neon"] = 36.02, ["Neon|Fly|Ride"] = 172.6, ["Mega"] = 261.19}},
    ["rbxassetid://120937667166493"] = {name = "Aye Aye", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 49.79, ["Mega"] = 11.46, ["Mega|Fly"] = 118.13, ["Mega|Ride"] = 33.91, ["Mega|Fly|Ride"] = 132.56}},
    ["rbxassetid://3199974297"] = {name = "Cracked Egg", prices = {["default"] = 2.05}},
    ["rbxassetid://15348350458"] = {name = "Beluga Whale", prices = {["default"] = 2.05, ["Fly"] = 39.38, ["Ride"] = 15.84, ["Fly|Ride"] = 57.2, ["Neon"] = 2.63, ["Neon|Fly"] = 29.29, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 58.42, ["Mega"] = 26.25, ["Mega|Ride"] = 33.43, ["Mega|Fly|Ride"] = 65.63}},
    ["rbxassetid://7126719464"] = {name = "Wolpertinger", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 15.9, ["Fly|Ride"] = 31.49, ["Neon"] = 5.13, ["Neon|Fly"] = 70.96, ["Neon|Ride"] = 20.89, ["Neon|Fly|Ride"] = 43.29, ["Mega"] = 45.94, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 125.92}},
    ["rbxassetid://125112456358906"] = {name = "Frankenfeline", prices = {["default"] = 2.1, ["Fly"] = 95.82, ["Ride"] = 34.13, ["Neon"] = 3.28, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 15.74, ["Mega|Ride"] = 33.34, ["Mega|Fly|Ride"] = 107.63}},
    ["rbxassetid://80556114592490"] = {name = "Japanese Snow Fairy", prices = {["default"] = 2.1, ["Ride"] = 39.38, ["Neon"] = 2.63, ["Neon|Fly"] = 131.24, ["Neon|Ride"] = 21.19, ["Neon|Fly|Ride"] = 114.19, ["Mega"] = 15.75, ["Mega|Fly"] = 72.02, ["Mega|Ride"] = 70.2, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://124671555129102"] = {name = "Ratatoskr", prices = {["default"] = 2.1, ["Fly"] = 28.61, ["Ride"] = 19.5, ["Neon"] = 3.42, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 19.57, ["Neon|Fly|Ride"] = 58.84, ["Mega"] = 19.69, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 86.37}},
    ["rbxassetid://116184296449988"] = {name = "Pinkypillar", prices = {["default"] = 2.1, ["Ride"] = 28.61, ["Neon"] = 2.1, ["Mega"] = 18.38, ["Mega|Ride"] = 250.69}},
    ["rbxassetid://74353532164157"] = {name = "Red Panda Ducky", prices = {["default"] = 2.1, ["Ride"] = 44.63, ["Neon"] = 3.31, ["Neon|Fly"] = 989.04, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 420, ["Mega"] = 17.07, ["Mega|Ride"] = 99.56}},
    ["rbxassetid://4708551264"] = {name = "Bandicoot", prices = {["default"] = 2.1, ["Fly"] = 21.76, ["Ride"] = 13.13, ["Fly|Ride"] = 105, ["Neon"] = 6.3, ["Neon|Ride"] = 20.62, ["Neon|Fly|Ride"] = 53.24, ["Mega"] = 28.55, ["Mega|Fly"] = 48.63, ["Mega|Ride"] = 39.48, ["Mega|Fly|Ride"] = 105.91}},
    ["rbxassetid://12480314681"] = {name = "Malaysian Tapir", prices = {["default"] = 4.25, ["Ride"] = 59.07, ["Neon"] = 65.58, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 391.13, ["Mega|Ride"] = 457.42, ["Mega|Fly|Ride"] = 550.65}},
    ["rbxassetid://17482380743"] = {name = "Classic Teapot", prices = {["default"] = 2.1, ["Ride"] = 54.02, ["Fly|Ride"] = 196.88, ["Neon"] = 42.76, ["Neon|Ride"] = 141.9, ["Mega"] = 307.96, ["Mega|Ride"] = 341.92, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://14146142724"] = {name = "Mongoose", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Fly|Ride"] = 422.04, ["Neon"] = 9.19, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 126.03, ["Mega"] = 183.75, ["Mega|Ride"] = 367.45, ["Mega|Fly|Ride"] = 414.51}},
    ["rbxassetid://3181727351"] = {name = "Dog", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 11.52, ["Fly|Ride"] = 36.02, ["Neon"] = 2.1, ["Neon|Fly"] = 15.84, ["Neon|Ride"] = 11.66, ["Neon|Fly|Ride"] = 25.62, ["Mega"] = 13.13, ["Mega|Fly"] = 23.31, ["Mega|Ride"] = 15.75, ["Mega|Fly|Ride"] = 32.82}},
    ["rbxassetid://14267322852"] = {name = "Angelfish", prices = {["default"] = 2.1, ["Ride"] = 55.13, ["Neon"] = 4.25, ["Neon|Fly"] = 141.9, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 68.11}},
    ["rbxassetid://110130591707207"] = {name = "California Condor", prices = {["default"] = 2.05, ["Fly"] = 23.31, ["Ride"] = 31.49, ["Neon"] = 2.1, ["Neon|Fly"] = 31.16, ["Neon|Ride"] = 31.78, ["Neon|Fly|Ride"] = 78.91, ["Mega"] = 9.19, ["Mega|Ride"] = 46.13, ["Mega|Fly|Ride"] = 203.9}},
    ["rbxassetid://123567499475377"] = {name = "Forest Sprite", prices = {["default"] = 2.1, ["Ride"] = 57.2, ["Neon"] = 2.1, ["Neon|Fly"] = 60.9, ["Mega"] = 11.82, ["Mega|Ride"] = 122.27, ["Mega|Fly|Ride"] = 211.79}},
    ["rbxassetid://8663441035"] = {name = "Lunar White Tiger", prices = {["default"] = 2.1, ["Fly"] = 108.94, ["Ride"] = 15.9, ["Fly|Ride"] = 62.85, ["Neon"] = 13.13, ["Neon|Fly"] = 76.91, ["Neon|Ride"] = 26.18, ["Neon|Fly|Ride"] = 104.47, ["Mega"] = 111.27, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 237.92}},
    ["rbxassetid://16000498338"] = {name = "Groundhog", prices = {["default"] = 135.59, ["Fly"] = 282.75, ["Ride"] = 195.83, ["Fly|Ride"] = 264.74, ["Neon"] = 1050.45, ["Neon|Ride"] = 914.82, ["Neon|Fly|Ride"] = 1055.74, ["Mega"] = 8471.24, ["Mega|Fly|Ride"] = 3219.08}},
    ["rbxassetid://73268582142443"] = {name = "Kelp Raider", prices = {["default"] = 2.1, ["Neon"] = 6.57, ["Neon|Ride"] = 84.42, ["Mega"] = 59.07, ["Mega|Ride"] = 93.2, ["Mega|Fly|Ride"] = 389.82}},
    ["rbxassetid://16369178617"] = {name = "Ornate Horned Frog", prices = {["default"] = 4.25, ["Fly"] = 103.68, ["Ride"] = 42.37, ["Neon"] = 19.65, ["Neon|Ride"] = 168, ["Neon|Fly|Ride"] = 257.25, ["Mega"] = 278.51, ["Mega|Ride"] = 699.57, ["Mega|Fly|Ride"] = 810.47}},
    ["rbxassetid://6245080170"] = {name = "Lunar Ox", prices = {["default"] = 2.1, ["Fly"] = 11.81, ["Ride"] = 12.5, ["Fly|Ride"] = 30.72, ["Neon"] = 3.93, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 23.14, ["Neon|Fly|Ride"] = 61.44, ["Mega"] = 63.55, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 118.13}},
    ["rbxassetid://92652981666929"] = {name = "Starmite", prices = {["default"] = 2.1, ["Ride"] = 23.42, ["Fly|Ride"] = 122.84, ["Neon"] = 8.54, ["Neon|Fly"] = 42.37, ["Neon|Ride"] = 103.52, ["Mega"] = 90.57, ["Mega|Ride"] = 141.9}},
    ["rbxassetid://9482496753"] = {name = "King Penguin", prices = {["default"] = 3.84, ["Fly"] = 19.69, ["Ride"] = 15.9, ["Fly|Ride"] = 28.88, ["Neon"] = 19.95, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 77.97, ["Mega"] = 144.38, ["Mega|Ride"] = 261.82, ["Mega|Fly|Ride"] = 261.82}},
    ["rbxassetid://10489161125"] = {name = "Tanuki", prices = {["default"] = 2.91, ["Ride"] = 28.88, ["Fly|Ride"] = 246.75, ["Neon"] = 39.37, ["Neon|Ride"] = 137.45, ["Neon|Fly|Ride"] = 629.01, ["Mega"] = 328.13, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 496.79}},
    ["rbxassetid://7126720060"] = {name = "Wyvern", prices = {["default"] = 2.1, ["Fly"] = 15.37, ["Ride"] = 12.72, ["Fly|Ride"] = 34.1, ["Neon"] = 15.74, ["Neon|Fly"] = 49.79, ["Neon|Ride"] = 23.93, ["Neon|Fly|Ride"] = 68.17, ["Mega"] = 233.63, ["Mega|Fly"] = 384.57, ["Mega|Ride"] = 127.3, ["Mega|Fly|Ride"] = 169.44}},
    ["rbxassetid://4506925800"] = {name = "Swan", prices = {["default"] = 59.07, ["Fly"] = 78.75, ["Ride"] = 74.92, ["Fly|Ride"] = 100.57, ["Neon"] = 282.75, ["Neon|Fly"] = 351.58, ["Neon|Ride"] = 282.75, ["Neon|Fly|Ride"] = 330.42, ["Mega|Ride"] = 1426.36, ["Mega|Fly|Ride"] = 1305.93}},
    ["rbxassetid://13621428133"] = {name = "Tortuga de la Isla", prices = {["default"] = 199.77, ["Fly"] = 203.44, ["Ride"] = 191.89, ["Fly|Ride"] = 254.16, ["Neon"] = 677.72, ["Neon|Ride"] = 888.44, ["Neon|Fly|Ride"] = 947.72, ["Mega"] = 10589.03, ["Mega|Fly|Ride"] = 3516.63}},
    ["rbxassetid://6684832189"] = {name = "Lamb", prices = {["default"] = 56.44, ["Fly"] = 84, ["Ride"] = 69.43, ["Fly|Ride"] = 103.69, ["Neon"] = 282.97, ["Neon|Fly"] = 769.33, ["Neon|Ride"] = 268.98, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 853.13, ["Mega|Ride"] = 1129.87, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://122365328950491"] = {name = "Blossom Snake", prices = {["default"] = 5.24, ["Fly"] = 847.14, ["Ride"] = 27.56, ["Neon"] = 13.12, ["Neon|Ride"] = 105.89, ["Neon|Fly|Ride"] = 148.98, ["Mega"] = 187.79, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 239.92}},
    ["rbxassetid://14360919997"] = {name = "Toasty Red Panda", prices = {["default"] = 6.55, ["Ride"] = 23.03, ["Fly|Ride"] = 78.75, ["Neon"] = 77.32, ["Neon|Ride"] = 75.32, ["Neon|Fly|Ride"] = 184.26, ["Mega"] = 273, ["Mega|Ride"] = 283.12, ["Mega|Fly|Ride"] = 362.25}},
    ["rbxassetid://3181727278"] = {name = "Rabbit", prices = {["default"] = 2.1, ["Fly"] = 31.49, ["Ride"] = 9.19, ["Fly|Ride"] = 46.6, ["Neon"] = 4.25, ["Neon|Fly"] = 48.72, ["Neon|Ride"] = 15.73, ["Neon|Fly|Ride"] = 42.37, ["Mega"] = 26.22, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 46.15, ["Mega|Fly|Ride"] = 141.9}},
    ["rbxassetid://14782579567"] = {name = "Nightmare Owl", prices = {["default"] = 3.94, ["Fly"] = 18.38, ["Ride"] = 23.63, ["Fly|Ride"] = 45.94, ["Neon"] = 105, ["Neon|Ride"] = 105.42, ["Neon|Fly|Ride"] = 82.62, ["Mega"] = 307.96, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://6498256342"] = {name = "Narwhal", prices = {["default"] = 2.1, ["Fly"] = 28.61, ["Ride"] = 15.9, ["Fly|Ride"] = 49.79, ["Neon"] = 9.19, ["Neon|Fly"] = 145.69, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 124.69, ["Mega|Ride"] = 131.5, ["Mega|Fly|Ride"] = 170.63}},
    ["rbxassetid://9227407648"] = {name = "Ibex", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Fly|Ride"] = 328.13, ["Neon"] = 25.91, ["Neon|Ride"] = 52.64, ["Neon|Fly|Ride"] = 423.57, ["Mega"] = 282.75, ["Mega|Ride"] = 178.14, ["Mega|Fly|Ride"] = 523.69}},
    ["rbxassetid://16440727263"] = {name = "Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 28.61, ["Ride"] = 15.74, ["Neon"] = 2.1, ["Neon|Fly"] = 62.3, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 63.55, ["Mega"] = 11.79, ["Mega|Ride"] = 28.61, ["Mega|Fly|Ride"] = 103.66}},
    ["rbxassetid://10318106327"] = {name = "Yellow Butterfly", prices = {["default"] = 2.1, ["Fly"] = 56.14, ["Ride"] = 19.07, ["Fly|Ride"] = 56.44, ["Neon"] = 11.66, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 64.5, ["Mega"] = 76.26, ["Mega|Ride"] = 91.39, ["Mega|Fly|Ride"] = 141.96}},
    ["rbxassetid://13894169749"] = {name = "Black Kite", prices = {["default"] = 2.1, ["Fly"] = 31.75, ["Ride"] = 18.15, ["Fly|Ride"] = 59.07, ["Neon"] = 31.16, ["Neon|Ride"] = 57.2, ["Neon|Fly|Ride"] = 565.47, ["Mega"] = 138.42, ["Mega|Fly|Ride"] = 181.13}},
    ["rbxassetid://4506925595"] = {name = "Polar Bear", prices = {["default"] = 98.44, ["Fly"] = 164.26, ["Ride"] = 128.7, ["Fly|Ride"] = 183.75, ["Neon"] = 326.82, ["Neon|Fly"] = 526.32, ["Neon|Ride"] = 432.87, ["Neon|Fly|Ride"] = 509.25, ["Mega"] = 2683.28, ["Mega|Fly|Ride"] = 1798.13}},
    ["rbxassetid://14639006189"] = {name = "Canada Goose", prices = {["default"] = 15.9, ["Fly"] = 84.73, ["Ride"] = 49.62, ["Fly|Ride"] = 206.07, ["Neon"] = 45.94, ["Neon|Ride"] = 104.85, ["Neon|Fly|Ride"] = 282.75, ["Mega"] = 288.75, ["Mega|Ride"] = 259.88, ["Mega|Fly|Ride"] = 357}},
    ["rbxassetid://5721844402"] = {name = "Triceratops", prices = {["default"] = 2.1, ["Ride"] = 15.75, ["Fly|Ride"] = 49.29, ["Neon"] = 24.94, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 249.9, ["Mega|Ride"] = 211.79, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://83805820117149"] = {name = "Golden Jaguar", prices = {["default"] = 17.37, ["Ride"] = 40.39, ["Fly|Ride"] = 156.19, ["Neon"] = 69.65, ["Neon|Ride"] = 91.86, ["Neon|Fly|Ride"] = 198.19, ["Mega"] = 536.87, ["Mega|Ride"] = 493.19, ["Mega|Fly|Ride"] = 521.25}},
    ["rbxassetid://13936754497"] = {name = "Pinocchio", prices = {["default"] = 3.93}},
    ["rbxassetid://17059776562"] = {name = "Ankylosaurus", prices = {["default"] = 2.1, ["Ride"] = 17.22, ["Fly|Ride"] = 211.79, ["Neon"] = 19.69, ["Neon|Ride"] = 36.75, ["Neon|Fly|Ride"] = 565.47, ["Mega"] = 273.67, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 547.98}},
    ["rbxassetid://3181727813"] = {name = "Horse", prices = {["default"] = 32.82, ["Fly"] = 32.82, ["Ride"] = 30.72, ["Fly|Ride"] = 45.94, ["Neon|Fly"] = 101818.18, ["Neon|Ride"] = 99.49, ["Neon|Fly|Ride"] = 151.89, ["Mega"] = 2117.82, ["Mega|Ride"] = 692.53, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://101098195340953"] = {name = "Mexican Wolf", prices = {["default"] = 2.1, ["Ride"] = 21.19, ["Neon"] = 2.63, ["Neon|Ride"] = 41.53, ["Neon|Fly|Ride"] = 115.65, ["Mega"] = 15.74, ["Mega|Ride"] = 59.06, ["Mega|Fly|Ride"] = 198.72}},
    ["rbxassetid://13894408663"] = {name = "Seagull", prices = {["default"] = 3.78, ["Ride"] = 27.98, ["Fly|Ride"] = 565.47, ["Neon"] = 17.07, ["Neon|Ride"] = 230.69, ["Neon|Fly|Ride"] = 191.47, ["Mega"] = 246.84, ["Mega|Fly"] = 385.23, ["Mega|Ride"] = 203.44, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://6998403532"] = {name = "Sasquatch", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 15.4, ["Fly|Ride"] = 44.63, ["Neon"] = 6.57, ["Neon|Ride"] = 25.99, ["Neon|Fly|Ride"] = 63.55, ["Mega"] = 104.77, ["Mega|Ride"] = 122.07, ["Mega|Fly|Ride"] = 170.62}},
    ["rbxassetid://108348392849720"] = {name = "Water Opossum", prices = {["default"] = 2.1, ["Ride"] = 65.63, ["Neon"] = 3.94, ["Neon|Ride"] = 20.98, ["Neon|Fly|Ride"] = 56.44, ["Mega"] = 28.88, ["Mega|Ride"] = 56.44, ["Mega|Fly|Ride"] = 152.24}},
    ["rbxassetid://11758575705"] = {name = "Moon Rabbit", prices = {["default"] = 38.06, ["Fly"] = 154.6, ["Ride"] = 77.31, ["Neon"] = 160.78, ["Neon|Ride"] = 240.39, ["Mega|Ride"] = 989.04, ["Mega|Fly|Ride"] = 732.38}},
    ["rbxassetid://15922874831"] = {name = "Roadrunner", prices = {["default"] = 2.1, ["Ride"] = 42.37, ["Fly|Ride"] = 84.73, ["Neon"] = 10.16, ["Mega"] = 204.68, ["Mega|Ride"] = 262.63, ["Mega|Fly|Ride"] = 989.04}},
    ["rbxassetid://6060988175"] = {name = "Snowman", prices = {["default"] = 6.3, ["Fly"] = 49.38, ["Ride"] = 31.14, ["Fly|Ride"] = 94.89, ["Neon"] = 26.25, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 69.9, ["Neon|Fly|Ride"] = 141.9, ["Mega"] = 275.63, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 305.37}},
    ["rbxassetid://12720029414"] = {name = "Wood Pigeon", prices = {["default"] = 55.09, ["Fly"] = 209.68, ["Ride"] = 84, ["Fly|Ride"] = 177.91, ["Neon"] = 423.57, ["Neon|Ride"] = 413.44, ["Mega|Ride"] = 1769.23, ["Mega|Fly|Ride"] = 1836.19}},
    ["rbxassetid://136340738568203"] = {name = "Mr Whiskerpips", prices = {["default"] = 10.49, ["Fly"] = 49.79, ["Ride"] = 28.88, ["Fly|Ride"] = 73.5, ["Neon"] = 52.5, ["Neon|Ride"] = 60.22, ["Neon|Fly|Ride"] = 184.26, ["Mega"] = 221.82, ["Mega|Ride"] = 266.7, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://127204329704553"] = {name = "German Shepherd", prices = {["default"] = 78.73, ["Fly"] = 115.38, ["Ride"] = 90.57, ["Fly|Ride"] = 170.71, ["Neon"] = 190.24, ["Neon|Ride"] = 237.57, ["Neon|Fly|Ride"] = 312.39, ["Mega"] = 1998.75, ["Mega|Ride"] = 761.25, ["Mega|Fly|Ride"] = 842.44}},
    ["rbxassetid://99868640713300"] = {name = "Puptune", prices = {["default"] = 19.69, ["Ride"] = 49.88, ["Fly|Ride"] = 91.88, ["Neon"] = 45.33, ["Neon|Fly"] = 249.38, ["Neon|Ride"] = 62.3, ["Neon|Fly|Ride"] = 140.44, ["Mega"] = 288.75, ["Mega|Ride"] = 216.57, ["Mega|Fly|Ride"] = 326.82}},
    ["rbxassetid://9993276067"] = {name = "2022 Uplift Butterfly", prices = {["default"] = 7.88, ["Fly"] = 26.25, ["Ride"] = 28.61, ["Fly|Ride"] = 105, ["Neon"] = 36.02, ["Neon|Ride"] = 70.96, ["Neon|Fly|Ride"] = 553.62, ["Mega"] = 621.67, ["Mega|Ride"] = 210, ["Mega|Fly|Ride"] = 409.81}},
    ["rbxassetid://136574776317301"] = {name = "Sweetheart Rat", prices = {["default"] = 15.75, ["Ride"] = 63, ["Fly|Ride"] = 154.56, ["Neon"] = 51.98, ["Neon|Ride"] = 101.33, ["Neon|Fly|Ride"] = 524.85, ["Mega"] = 257.01, ["Mega|Ride"] = 259.03, ["Mega|Fly|Ride"] = 313.94}},
    ["rbxassetid://17649489402"] = {name = "Cow Calf", prices = {["default"] = 7.88, ["Fly"] = 65.63, ["Ride"] = 31.49, ["Neon"] = 35.64, ["Neon|Ride"] = 103.69, ["Neon|Fly|Ride"] = 282.75, ["Mega"] = 279.8, ["Mega|Fly"] = 565.47, ["Mega|Ride"] = 266.41, ["Mega|Fly|Ride"] = 481.95}},
    ["rbxassetid://77869404304609"] = {name = "Budgie Witch", prices = {["default"] = 2.05, ["Fly"] = 28.61, ["Fly|Ride"] = 65.63, ["Neon"] = 2.1, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 11.17, ["Mega|Ride"] = 66.93, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://111676861947081"] = {name = "The Black Dog", prices = {["default"] = 3.35, ["Ride"] = 30.97, ["Fly|Ride"] = 88.97, ["Neon"] = 9.16, ["Neon|Fly"] = 105.91, ["Neon|Ride"] = 76.39, ["Neon|Fly|Ride"] = 109.53, ["Mega"] = 98.47, ["Mega|Fly|Ride"] = 275.34}},
    ["rbxassetid://13104122472"] = {name = "Borhyaena Gigantica", prices = {["default"] = 2.63, ["Ride"] = 63.55, ["Neon"] = 22.36, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 210.74, ["Mega"] = 282.75, ["Mega|Ride"] = 396.04}},
    ["rbxassetid://105232492496005"] = {name = "Firefighter Gibbon", prices = {["default"] = 2.1, ["Ride"] = 31.16, ["Neon"] = 10.31, ["Neon|Ride"] = 42.37, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 78.75, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 265.8}},
    ["rbxassetid://3409443514"] = {name = "Elephant", prices = {["default"] = 472.03, ["Ride"] = 471.19, ["Fly|Ride"] = 533.37, ["Neon|Ride"] = 1312.5, ["Neon|Fly|Ride"] = 1443.75, ["Mega|Fly|Ride"] = 5249.99}},
    ["rbxassetid://10137833682"] = {name = "Brown-Chested Pheasant", prices = {["default"] = 6.95, ["Fly"] = 57.2, ["Ride"] = 21, ["Fly|Ride"] = 62.3, ["Neon"] = 18.27, ["Neon|Ride"] = 63.37, ["Mega"] = 297.57, ["Mega|Ride"] = 282.75, ["Mega|Fly|Ride"] = 321.57}},
    ["rbxassetid://12490691849"] = {name = "Gecko", prices = {["default"] = 9.96, ["Fly"] = 70.03, ["Ride"] = 17.28, ["Fly|Ride"] = 84.73, ["Neon"] = 47.25, ["Neon|Fly"] = 315, ["Neon|Ride"] = 77.28, ["Neon|Fly|Ride"] = 107.86, ["Mega"] = 292.27, ["Mega|Ride"] = 300.75, ["Mega|Fly|Ride"] = 329.11}},
    ["rbxassetid://9913459163"] = {name = "Trapdoor Snail", prices = {["default"] = 3.89, ["Fly"] = 91.88, ["Ride"] = 23.23, ["Fly|Ride"] = 317.69, ["Neon"] = 18.4, ["Neon|Ride"] = 154.55, ["Mega"] = 113.32, ["Mega|Ride"] = 354.38, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://124413732651376"] = {name = "Gumball Caterpillar", prices = {["default"] = 2.1, ["Fly"] = 31.03, ["Ride"] = 18.47, ["Fly|Ride"] = 99.56, ["Neon"] = 3.93, ["Neon|Fly"] = 41.93, ["Neon|Ride"] = 36.02, ["Neon|Fly|Ride"] = 99.56, ["Mega"] = 49.88, ["Mega|Ride"] = 93.2, ["Mega|Fly|Ride"] = 186.35}},
    ["rbxassetid://96107383056013"] = {name = "Gummy Guana", prices = {["default"] = 2.1, ["Ride"] = 70.56, ["Neon"] = 2.1, ["Neon|Ride"] = 20.93, ["Neon|Fly|Ride"] = 98.94, ["Mega"] = 20.14, ["Mega|Ride"] = 39.15, ["Mega|Fly|Ride"] = 185.35}},
    ["rbxassetid://3261465951"] = {name = "Blue Egg", prices = {["default"] = 1443.75}},
    ["rbxassetid://11245006051"] = {name = "Therapy Dog", prices = {["default"] = 5.12, ["Ride"] = 69.9, ["Neon"] = 76.94, ["Neon|Fly"] = 141.9, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 184.55, ["Mega"] = 558.48, ["Mega|Ride"] = 395.66, ["Mega|Fly|Ride"] = 1049.37}},
    ["rbxassetid://76323474173289"] = {name = "Kelp Crewmate", prices = {["default"] = 2.1, ["Neon"] = 3.81, ["Neon|Ride"] = 56.97, ["Neon|Fly|Ride"] = 123.43, ["Mega"] = 38.12, ["Mega|Ride"] = 84.73, ["Mega|Fly|Ride"] = 222.48}},
    ["rbxassetid://14978701264"] = {name = "Scarecrow Horse", prices = {["default"] = 2.1, ["Fly"] = 42.37, ["Ride"] = 21, ["Fly|Ride"] = 524.99, ["Neon"] = 6.99, ["Neon|Ride"] = 30.7, ["Neon|Fly|Ride"] = 84, ["Mega"] = 56.91, ["Mega|Ride"] = 140.43, ["Mega|Fly|Ride"] = 228.74}},
    ["rbxassetid://3409443801"] = {name = "Lion", prices = {["default"] = 393.75, ["Ride"] = 379.32, ["Fly|Ride"] = 446.25, ["Neon|Ride"] = 1571.07, ["Neon|Fly|Ride"] = 1524.84, ["Mega|Fly|Ride"] = 7483.28}},
    ["rbxassetid://13979014954"] = {name = "Fossa", prices = {["default"] = 6.23, ["Fly"] = 196.88, ["Ride"] = 59.07, ["Fly|Ride"] = 141.9, ["Neon"] = 26.25, ["Neon|Ride"] = 130.2, ["Mega"] = 210, ["Mega|Ride"] = 255.92, ["Mega|Fly|Ride"] = 421.46}},
    ["rbxassetid://137886461285917"] = {name = "Angus Cow", prices = {["default"] = 2.1, ["Ride"] = 31.16, ["Neon"] = 3.29, ["Neon|Fly"] = 28.88, ["Neon|Ride"] = 31.78, ["Mega"] = 22.32, ["Mega|Fly"] = 189, ["Mega|Ride"] = 70.32, ["Mega|Fly|Ride"] = 170.63}},
    ["rbxassetid://128343324254978"] = {name = "Blue Cat", prices = {["default"] = 2.1, ["Ride"] = 847.14, ["Neon"] = 3.12, ["Neon|Ride"] = 49.19, ["Mega"] = 16.27, ["Mega|Ride"] = 76.68, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://79274485636628"] = {name = "Indian Flying Fox", prices = {["default"] = 6.55, ["Fly"] = 78.7, ["Ride"] = 35.44, ["Fly|Ride"] = 142.99, ["Neon"] = 21.93, ["Neon|Ride"] = 81.9, ["Neon|Fly|Ride"] = 234.94, ["Mega"] = 282.19, ["Mega|Ride"] = 231.91, ["Mega|Fly|Ride"] = 301.88}},
    ["rbxassetid://96039704958671"] = {name = "Singularity Pisces", prices = {["default"] = 8.49, ["Ride"] = 26.25, ["Neon"] = 70.71, ["Neon|Ride"] = 99.56, ["Neon|Fly|Ride"] = 843.94, ["Mega"] = 307.96, ["Mega|Ride"] = 565.47, ["Mega|Fly|Ride"] = 616.23}},
    ["rbxassetid://12489494348"] = {name = "Komodo Dragon", prices = {["default"] = 6.34, ["Ride"] = 31.16, ["Neon"] = 98.44, ["Neon|Ride"] = 282.75, ["Mega"] = 582.74, ["Mega|Fly|Ride"] = 479.07}},
    ["rbxassetid://14360919129"] = {name = "Flaming Zebra", prices = {["default"] = 9.19, ["Ride"] = 21.31, ["Fly|Ride"] = 211.79, ["Neon"] = 74.13, ["Neon|Ride"] = 109.12, ["Neon|Fly|Ride"] = 184.26, ["Mega"] = 493.65, ["Mega|Ride"] = 478.07, ["Mega|Fly|Ride"] = 466.98}},
    ["rbxassetid://108242367048842"] = {name = "Honey Badger", prices = {["default"] = 369.07, ["Ride"] = 341.25, ["Fly|Ride"] = 557, ["Neon"] = 1312.5, ["Neon|Ride"] = 1342.7, ["Neon|Fly|Ride"] = 1405.69, ["Mega|Fly|Ride"] = 3726.19}},
    ["rbxassetid://11119262646"] = {name = "Evil Chickatrice", prices = {["default"] = 4.25, ["Fly"] = 28.3, ["Ride"] = 16.78, ["Fly|Ride"] = 45.94, ["Neon"] = 23.63, ["Neon|Ride"] = 39.23, ["Neon|Fly|Ride"] = 141.38, ["Mega"] = 720.06, ["Mega|Ride"] = 262.63, ["Mega|Fly|Ride"] = 262.63}},
    ["rbxassetid://120631772928905"] = {name = "Subzero Scorpion", prices = {["default"] = 3.93, ["Ride"] = 27.57, ["Neon"] = 105.91, ["Mega"] = 1270.69, ["Mega|Fly|Ride"] = 840}},
    ["rbxassetid://70394243440806"] = {name = "Ghostly Cat", prices = {["default"] = 6.57, ["Fly"] = 39.38, ["Ride"] = 31.5, ["Fly|Ride"] = 230.69, ["Neon"] = 19.67, ["Neon|Ride"] = 65.67, ["Neon|Fly|Ride"] = 110.03, ["Mega"] = 118.13, ["Mega|Ride"] = 126.05, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://108186720416551"] = {name = "Storm Condor", prices = {["default"] = 2.1, ["Ride"] = 31.5, ["Fly|Ride"] = 84.73, ["Neon"] = 7.19, ["Neon|Fly"] = 139.79, ["Neon|Ride"] = 58, ["Neon|Fly|Ride"] = 141.9, ["Mega"] = 30.71, ["Mega|Fly"] = 109.08, ["Mega|Ride"] = 69.9, ["Mega|Fly|Ride"] = 152.25}},
    ["rbxassetid://11181152874"] = {name = "Mule", prices = {["default"] = 30.73, ["Ride"] = 57.2, ["Neon"] = 178.47, ["Neon|Ride"] = 189, ["Neon|Fly|Ride"] = 273, ["Mega"] = 2493.75, ["Mega|Ride"] = 986.91, ["Mega|Fly|Ride"] = 891.62}},
    ["rbxassetid://94781392732758"] = {name = "Onza", prices = {["default"] = 2.1, ["Fly"] = 576.83, ["Ride"] = 24.94, ["Fly|Ride"] = 141.9, ["Neon"] = 8.8, ["Neon|Fly"] = 184.26, ["Neon|Ride"] = 31.6, ["Neon|Fly|Ride"] = 168.38, ["Mega"] = 43.98, ["Mega|Ride"] = 86.63, ["Mega|Fly|Ride"] = 127.32}},
    ["rbxassetid://102763887893057"] = {name = "Cherub Chipmunk", prices = {["default"] = 2.1, ["Ride"] = 32.82, ["Fly|Ride"] = 46.13, ["Neon"] = 3.94, ["Neon|Fly"] = 31.01, ["Neon|Ride"] = 28.48, ["Neon|Fly|Ride"] = 155.76, ["Mega"] = 23.61, ["Mega|Fly"] = 51.9, ["Mega|Ride"] = 53.06, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://104845330408668"] = {name = "Icy Porcupine", prices = {["default"] = 2.1, ["Fly"] = 1519.88, ["Ride"] = 17, ["Fly|Ride"] = 70.96, ["Neon"] = 7.87, ["Neon|Ride"] = 282.75, ["Neon|Fly|Ride"] = 295.32, ["Mega"] = 59.07, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 151.95}},
    ["rbxassetid://12597275903"] = {name = "White Sand Dollar", prices = {["default"] = 52.41, ["Fly"] = 113.32, ["Ride"] = 42.37, ["Fly|Ride"] = 110.14, ["Neon"] = 240.77, ["Neon|Ride"] = 188.5, ["Neon|Fly|Ride"] = 712.04, ["Mega|Ride"] = 953.03, ["Mega|Fly|Ride"] = 819}},
    ["rbxassetid://9901393350"] = {name = "Irish Water Spaniel", prices = {["default"] = 259.88, ["Ride"] = 301.87, ["Fly|Ride"] = 423.57, ["Neon"] = 1137.28, ["Neon|Ride"] = 1019.82, ["Neon|Fly|Ride"] = 1018.5, ["Mega"] = 12706.84, ["Mega|Fly|Ride"] = 5365.47}},
    ["rbxassetid://128640048014369"] = {name = "River Otter", prices = {["default"] = 3.87, ["Neon"] = 20.77, ["Mega"] = 78.75, ["Mega|Fly"] = 215.7, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 354.37}},
    ["rbxassetid://138984599254588"] = {name = "Tree Sasquatch", prices = {["default"] = 3.09, ["Ride"] = 84, ["Neon"] = 11.65, ["Neon|Ride"] = 107.63, ["Neon|Fly|Ride"] = 141.9, ["Mega"] = 52.5, ["Mega|Ride"] = 178.23, ["Mega|Fly|Ride"] = 311.21}},
    ["rbxassetid://15870220155"] = {name = "Vulture", prices = {["default"] = 4.76, ["Ride"] = 31.16, ["Neon"] = 19.69, ["Mega"] = 252.59, ["Mega|Ride"] = 337.32, ["Mega|Fly|Ride"] = 307.96}},
    ["rbxassetid://7734902490"] = {name = "Halloween Black Mummy Cat", prices = {["default"] = 2.1, ["Ride"] = 23.76, ["Neon"] = 4.72, ["Neon|Ride"] = 20.14, ["Neon|Fly|Ride"] = 84.83, ["Mega"] = 55.37, ["Mega|Ride"] = 53.96, ["Mega|Fly|Ride"] = 599.75}},
    ["rbxassetid://116677376014234"] = {name = "Sunflower Friend", prices = {["default"] = 2.1, ["Ride"] = 59.07, ["Neon"] = 5.5, ["Mega"] = 28.27, ["Mega|Ride"] = 41.58, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://13186022212"] = {name = "Grinmoire", prices = {["default"] = 2.1, ["Fly"] = 57.75, ["Ride"] = 15.9, ["Fly|Ride"] = 45.94, ["Neon"] = 3.63, ["Neon|Ride"] = 43.19, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 31.5, ["Mega|Fly"] = 87.9, ["Mega|Ride"] = 95.82, ["Mega|Fly|Ride"] = 242.82}},
    ["rbxassetid://11119263014"] = {name = "Chickatrice", prices = {["default"] = 2.05, ["Fly"] = 65.63, ["Ride"] = 15.87, ["Fly|Ride"] = 55.13, ["Neon"] = 7.04, ["Neon|Fly"] = 31.16, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 78.38, ["Mega"] = 127.81, ["Mega|Ride"] = 129.94, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://13104110160"] = {name = "Blue Ringed Octopus", prices = {["default"] = 43.32, ["Fly"] = 70.88, ["Ride"] = 64.03, ["Fly|Ride"] = 113.35, ["Neon"] = 118.13, ["Neon|Ride"] = 127.09, ["Mega"] = 360.93, ["Mega|Fly"] = 393.75, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 501.94}},
    ["rbxassetid://16088265753"] = {name = "Flaming Fox", prices = {["default"] = 52.5, ["Fly"] = 91.88, ["Ride"] = 84, ["Fly|Ride"] = 169.44, ["Neon"] = 393.75, ["Neon|Ride"] = 354.37, ["Neon|Fly|Ride"] = 353.07, ["Mega"] = 1511.07, ["Mega|Ride"] = 1764.14, ["Mega|Fly|Ride"] = 1299.38}},
    ["rbxassetid://84105347355723"] = {name = "Gibbon", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Fly|Ride"] = 131.25, ["Neon"] = 4.25, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 282.19, ["Mega"] = 23.4, ["Mega|Ride"] = 89.98, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://9543194411"] = {name = "Swordfish", prices = {["default"] = 2.1, ["Fly"] = 21.9, ["Ride"] = 12.06, ["Fly|Ride"] = 39.23, ["Neon"] = 2.63, ["Neon|Ride"] = 15.78, ["Neon|Fly|Ride"] = 39.37, ["Mega"] = 27.41, ["Mega|Fly"] = 157.5, ["Mega|Ride"] = 46.15, ["Mega|Fly|Ride"] = 124.69}},
    ["rbxassetid://11706157391"] = {name = "Steppe Lion", prices = {["default"] = 6.95, ["Ride"] = 41.76, ["Fly|Ride"] = 131.25, ["Neon"] = 282.75, ["Neon|Ride"] = 150.38, ["Mega"] = 616.29, ["Mega|Ride"] = 590.63, ["Mega|Fly|Ride"] = 652.98}},
    ["rbxassetid://18119064023"] = {name = "Bald Eagle", prices = {["default"] = 262.5, ["Fly"] = 261.45, ["Ride"] = 422.51, ["Fly|Ride"] = 338.87, ["Neon|Ride"] = 1482.48, ["Mega|Fly|Ride"] = 6777}},
    ["rbxassetid://6060991172"] = {name = "Lynx", prices = {["default"] = 19.63, ["Fly"] = 209.88, ["Ride"] = 55.04, ["Fly|Ride"] = 105.91, ["Neon"] = 168, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 283.03, ["Mega|Ride"] = 634.08, ["Mega|Fly|Ride"] = 654.94}},
    ["rbxassetid://10614198346"] = {name = "Pomeranian", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 20.14, ["Neon"] = 3.83, ["Neon|Ride"] = 31.78, ["Mega"] = 66.94, ["Mega|Ride"] = 130.17, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://13663102008"] = {name = "Angler Fish", prices = {["default"] = 2.1, ["Fly"] = 208.93, ["Ride"] = 15.89, ["Neon"] = 15.61, ["Neon|Ride"] = 84.73, ["Mega"] = 211.32, ["Mega|Ride"] = 307.96}},
    ["rbxassetid://5067925193"] = {name = "Toy Monkey", prices = {["default"] = 22.32, ["Fly"] = 258.39, ["Ride"] = 40.74, ["Fly|Ride"] = 57.75, ["Neon"] = 277.45, ["Neon|Ride"] = 209.66, ["Neon|Fly|Ride"] = 272.45, ["Mega"] = 2541.38, ["Mega|Ride"] = 745.5, ["Mega|Fly|Ride"] = 614.18}},
    ["rbxassetid://15698960105"] = {name = "Kookaburra", prices = {["default"] = 76.07, ["Fly"] = 461.45, ["Ride"] = 62.3, ["Fly|Ride"] = 155.09, ["Neon"] = 456.75, ["Neon|Ride"] = 459.06, ["Neon|Fly|Ride"] = 413.44, ["Mega"] = 3106.84, ["Mega|Fly|Ride"] = 2154.46}},
    ["rbxassetid://14266900917"] = {name = "Ring-tailed Lemur", prices = {["default"] = 215.25, ["Fly"] = 504.06, ["Ride"] = 251.99, ["Fly|Ride"] = 315, ["Neon"] = 914.63, ["Neon|Ride"] = 840, ["Neon|Fly|Ride"] = 979.72, ["Mega"] = 4941.91, ["Mega|Fly|Ride"] = 3174.62}},
    ["rbxassetid://10467419131"] = {name = "Leopard Cat", prices = {["default"] = 7.87, ["Fly"] = 66.72, ["Ride"] = 39.38, ["Fly|Ride"] = 156.73, ["Neon"] = 59.07, ["Neon|Ride"] = 113.32, ["Neon|Fly|Ride"] = 764.01, ["Mega"] = 367.5, ["Mega|Ride"] = 388.86, ["Mega|Fly|Ride"] = 442.32}},
    ["rbxassetid://6498256485"] = {name = "Crab", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 15.9, ["Fly|Ride"] = 40.25, ["Neon"] = 6.46, ["Neon|Fly"] = 70.96, ["Neon|Ride"] = 19.07, ["Neon|Fly|Ride"] = 67.78, ["Mega"] = 156.86, ["Mega|Ride"] = 141.9, ["Mega|Fly|Ride"] = 124.69}},
    ["rbxassetid://5721843587"] = {name = "Glyptodon", prices = {["default"] = 3.87, ["Fly"] = 38.99, ["Ride"] = 16.96, ["Fly|Ride"] = 48.57, ["Neon"] = 21, ["Neon|Ride"] = 43.42, ["Neon|Fly|Ride"] = 96.68, ["Mega"] = 234.04, ["Mega|Ride"] = 181.13, ["Mega|Fly|Ride"] = 276.82}},
    ["rbxassetid://13979141397"] = {name = "Giant Anteater", prices = {["default"] = 262.5, ["Fly"] = 423.57, ["Ride"] = 301.23, ["Fly|Ride"] = 410.87, ["Neon"] = 1312.5, ["Neon|Fly"] = 1694.26, ["Neon|Ride"] = 1273.13, ["Neon|Fly|Ride"] = 1774.5, ["Mega|Fly|Ride"] = 5499.38}},
    ["rbxassetid://109730629255705"] = {name = "Ruddy Duck", prices = {["default"] = 2.1, ["Ride"] = 60.74, ["Neon"] = 4.07, ["Neon|Fly|Ride"] = 118125, ["Mega"] = 22.32, ["Mega|Ride"] = 118.13}},
    ["rbxassetid://6498259006"] = {name = "Clownfish", prices = {["default"] = 2.56, ["Fly"] = 52.5, ["Ride"] = 14.44, ["Fly|Ride"] = 55.13, ["Neon"] = 21.19, ["Neon|Ride"] = 35.53, ["Neon|Fly|Ride"] = 97.13, ["Mega"] = 210, ["Mega|Ride"] = 182.16, ["Mega|Fly|Ride"] = 234.04}},
    ["rbxassetid://11758569695"] = {name = "Amami Rabbit", prices = {["default"] = 11.82, ["Ride"] = 141.64, ["Neon"] = 77.44, ["Neon|Fly|Ride"] = 498.75, ["Mega"] = 437.33, ["Mega|Ride"] = 482.84, ["Mega|Fly|Ride"] = 510.57}},
    ["rbxassetid://11505509482"] = {name = "Ice Wolf", prices = {["default"] = 70.49, ["Fly"] = 108.02, ["Ride"] = 88.89, ["Fly|Ride"] = 117.55, ["Neon|Ride"] = 551.25, ["Neon|Fly|Ride"] = 354.38, ["Mega|Fly|Ride"] = 1439.82}},
    ["rbxassetid://9994480266"] = {name = "Royal Palace Spaniel", prices = {["default"] = 16.31, ["Fly"] = 24.94, ["Ride"] = 22.23, ["Fly|Ride"] = 53.17, ["Neon"] = 108.43, ["Neon|Ride"] = 53.48, ["Neon|Fly|Ride"] = 141.9, ["Mega"] = 706.3, ["Mega|Ride"] = 989.04, ["Mega|Fly|Ride"] = 379.58}},
    ["rbxassetid://100897154120273"] = {name = "Clumpty", prices = {["default"] = 2.1, ["Ride"] = 57.2, ["Neon"] = 2.1, ["Neon|Ride"] = 197.25, ["Neon|Fly|Ride"] = 194.29, ["Mega"] = 14.7, ["Mega|Fly|Ride"] = 423.57}},
    ["rbxassetid://11108831285"] = {name = "Ocelot", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 15.74, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Ride"] = 20.05, ["Neon|Fly|Ride"] = 67.38, ["Mega"] = 15.74, ["Mega|Ride"] = 36.01, ["Mega|Fly|Ride"] = 76.94}},
    ["rbxassetid://99323773370664"] = {name = "Dire Wolf", prices = {["default"] = 7.76, ["Ride"] = 46.16, ["Fly|Ride"] = 141.9, ["Neon"] = 22.32, ["Neon|Fly"] = 116.13, ["Neon|Ride"] = 51.85, ["Neon|Fly|Ride"] = 165.03, ["Mega"] = 111.45, ["Mega|Ride"] = 137.82, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://17649307413"] = {name = "Mini Pig", prices = {["default"] = 1431.94, ["Ride"] = 1443.75, ["Fly|Ride"] = 1778.97, ["Neon"] = 3937.5, ["Neon|Ride"] = 4235.63, ["Neon|Fly|Ride"] = 4125.51, ["Mega"] = 18213.15, ["Mega|Fly|Ride"] = 13636.88}},
    ["rbxassetid://12720029753"] = {name = "Border Collie", prices = {["default"] = 420, ["Fly"] = 565.47, ["Ride"] = 459.38, ["Fly|Ride"] = 525, ["Neon|Ride"] = 1669.22, ["Neon|Fly|Ride"] = 1864.59, ["Mega"] = 13840.07, ["Mega|Fly|Ride"] = 5627.72}},
    ["rbxassetid://4440866760"] = {name = "Pig", prices = {["default"] = 301.87, ["Ride"] = 315, ["Fly|Ride"] = 423.57, ["Neon"] = 833.38, ["Neon|Fly"] = 749.73, ["Neon|Ride"] = 590.63, ["Neon|Fly|Ride"] = 738.94, ["Mega|Fly|Ride"] = 2768.03}},
    ["rbxassetid://4506925854"] = {name = "Arctic Fox", prices = {["default"] = 225.89, ["Fly"] = 339.15, ["Ride"] = 275.63, ["Fly|Ride"] = 338.87, ["Neon"] = 775.69, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 721.88, ["Neon|Fly|Ride"] = 720.84, ["Mega"] = 4235.63, ["Mega|Ride"] = 2824.11, ["Mega|Fly|Ride"] = 2722.9}},
    ["rbxassetid://11758575618"] = {name = "Black Moon Bear", prices = {["default"] = 2.1, ["Fly"] = 28.61, ["Ride"] = 12.57, ["Fly|Ride"] = 32.86, ["Neon"] = 3.86, ["Neon|Fly"] = 154.56, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 42.37, ["Mega"] = 32.82, ["Mega|Ride"] = 54.23, ["Mega|Fly|Ride"] = 141.9}},
    ["rbxassetid://15547272520"] = {name = "Christmas Pudding Pup", prices = {["default"] = 138.74, ["Fly"] = 309.19, ["Ride"] = 196.88, ["Fly|Ride"] = 330.4, ["Neon"] = 634.3, ["Neon|Ride"] = 708.75, ["Neon|Fly|Ride"] = 720.57, ["Mega"] = 2698.1, ["Mega|Ride"] = 2612.33, ["Mega|Fly|Ride"] = 1745.63}},
    ["rbxassetid://78519945248690"] = {name = "Zombie Chick", prices = {["default"] = 2.1, ["Fly"] = 77.97, ["Ride"] = 24.36, ["Fly|Ride"] = 36.75, ["Neon"] = 6.08, ["Neon|Ride"] = 42.37, ["Neon|Fly|Ride"] = 113.32, ["Mega"] = 39.38, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 222.48}},
    ["rbxassetid://10357178561"] = {name = "Ibis", prices = {["default"] = 2.1, ["Fly"] = 20.04, ["Ride"] = 13.13, ["Fly|Ride"] = 36.3, ["Neon"] = 15.89, ["Neon|Ride"] = 40.39, ["Neon|Fly|Ride"] = 70.96, ["Mega"] = 141.9, ["Mega|Ride"] = 135.55, ["Mega|Fly|Ride"] = 144.24}},
    ["rbxassetid://96759122303055"] = {name = "Clubtail Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Neon"] = 3.91, ["Mega"] = 24.94, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://12778628897"] = {name = "Karate Gorilla", prices = {["default"] = 31.16, ["Ride"] = 66.94, ["Fly|Ride"] = 422.5, ["Neon"] = 261.83, ["Neon|Ride"] = 282.75, ["Mega"] = 1153.36, ["Mega|Ride"] = 769.3, ["Mega|Fly|Ride"] = 965.73}},
    ["rbxassetid://13104121371"] = {name = "Poison Dart Frog", prices = {["default"] = 2.1, ["Fly"] = 65.6, ["Ride"] = 29.54, ["Neon"] = 28.6, ["Neon|Fly|Ride"] = 282.75, ["Mega"] = 141.9, ["Mega|Ride"] = 296.51}},
    ["rbxassetid://71881209536633"] = {name = "Humbug", prices = {["default"] = 2.1, ["Ride"] = 15.9, ["Neon"] = 2.6, ["Neon|Fly"] = 42.37, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 170.71, ["Mega"] = 12.48, ["Mega|Fly"] = 105.91, ["Mega|Ride"] = 65.6, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://11109314958"] = {name = "Ghost Wolf", prices = {["default"] = 2.1, ["Fly"] = 36.02, ["Ride"] = 17.06, ["Fly|Ride"] = 45.54, ["Neon"] = 6.57, ["Neon|Fly"] = 78.07, ["Neon|Ride"] = 25.35, ["Neon|Fly|Ride"] = 75.21, ["Mega"] = 51.19, ["Mega|Fly"] = 99.56, ["Mega|Ride"] = 70.88, ["Mega|Fly|Ride"] = 112.88}},
    ["rbxassetid://16088267136"] = {name = "Wildfire Hawk", prices = {["default"] = 2.63, ["Fly"] = 55.08, ["Ride"] = 21.19, ["Fly|Ride"] = 55.26, ["Neon"] = 26.81, ["Neon|Ride"] = 47.25, ["Neon|Fly|Ride"] = 249.27, ["Mega"] = 237.57, ["Mega|Fly|Ride"] = 423.57}},
    ["rbxassetid://16898328648"] = {name = "Preppy Capuchin Monkey", prices = {["default"] = 6.5, ["Ride"] = 23.08, ["Neon"] = 116.18, ["Neon|Ride"] = 141.9, ["Mega"] = 389.69, ["Mega|Ride"] = 332.51, ["Mega|Fly|Ride"] = 307.96}},
    ["rbxassetid://15921713413"] = {name = "Thorny Devil", prices = {["default"] = 2.1, ["Ride"] = 27.56, ["Fly|Ride"] = 52.5, ["Neon"] = 20.25, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 692.02, ["Mega"] = 307.96, ["Mega|Ride"] = 446.36}},
    ["rbxassetid://16441364976"] = {name = "Gold Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 26.24, ["Ride"] = 20.02, ["Fly|Ride"] = 84, ["Neon"] = 3.94, ["Neon|Ride"] = 19.07, ["Neon|Fly|Ride"] = 169.44, ["Mega"] = 32.82, ["Mega|Ride"] = 124.69, ["Mega|Fly|Ride"] = 296.51}},
    ["rbxassetid://8077189117"] = {name = "Puffin", prices = {["default"] = 120.73, ["Fly"] = 196.88, ["Ride"] = 153.3, ["Fly|Ride"] = 141.75, ["Neon"] = 722.19, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 603.75, ["Neon|Fly|Ride"] = 706.3, ["Mega"] = 8471.24, ["Mega|Fly|Ride"] = 2520}},
    ["rbxassetid://8663441120"] = {name = "Lunar Tiger", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 15.73, ["Fly|Ride"] = 64.37, ["Neon"] = 2.63, ["Neon|Ride"] = 19.07, ["Neon|Fly|Ride"] = 61.48, ["Mega"] = 21, ["Mega|Ride"] = 34.73, ["Mega|Fly|Ride"] = 100.35}},
    ["rbxassetid://17174216294"] = {name = "Skunk", prices = {["default"] = 3.93, ["Fly"] = 69.23, ["Ride"] = 57.2, ["Fly|Ride"] = 141.9, ["Neon"] = 45.94, ["Neon|Ride"] = 104.41, ["Mega"] = 229.69, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 270.03}},
    ["rbxassetid://13981141292"] = {name = "Kiwi", prices = {["default"] = 23.63, ["Ride"] = 72.76, ["Fly|Ride"] = 170.63, ["Neon"] = 211.79, ["Neon|Ride"] = 201.18, ["Neon|Fly|Ride"] = 431.37, ["Mega"] = 687.75, ["Mega|Ride"] = 726.63, ["Mega|Fly|Ride"] = 694.66}},
    ["rbxassetid://3409443617"] = {name = "Meerkat", prices = {["default"] = 154.88, ["Ride"] = 217.88, ["Fly|Ride"] = 240.45, ["Neon"] = 883.14, ["Neon|Ride"] = 656.54, ["Neon|Fly|Ride"] = 787.5, ["Mega|Fly|Ride"] = 3281.25}},
    ["rbxassetid://99042906016947"] = {name = "Seafoam Butterfly", prices = {["default"] = 18.38, ["Neon"] = 74.82, ["Neon|Ride"] = 88.97, ["Mega"] = 286.79, ["Mega|Ride"] = 406.88, ["Mega|Fly|Ride"] = 461.34}},
    ["rbxassetid://15504847683"] = {name = "Gingerbread Hare", prices = {["default"] = 14.44, ["Fly"] = 84.73, ["Ride"] = 92.3, ["Fly|Ride"] = 634.3, ["Neon"] = 144.37, ["Neon|Ride"] = 169.44, ["Neon|Fly|Ride"] = 231, ["Mega"] = 524.18, ["Mega|Ride"] = 889.24, ["Mega|Fly|Ride"] = 550.65}},
    ["rbxassetid://15302316802"] = {name = "Peppermint Penguin", prices = {["default"] = 971.25, ["Fly"] = 1439.82, ["Ride"] = 994.62, ["Fly|Ride"] = 1047.36, ["Neon|Ride"] = 4166.8, ["Neon|Fly|Ride"] = 3906, ["Mega|Fly|Ride"] = 11532.94}},
    ["rbxassetid://10318106124"] = {name = "Scarlet Butterfly", prices = {["default"] = 6.92, ["Fly"] = 15.9, ["Ride"] = 27.56, ["Fly|Ride"] = 58.42, ["Neon"] = 19.28, ["Neon|Fly"] = 111.57, ["Neon|Ride"] = 77.28, ["Neon|Fly|Ride"] = 180.03, ["Mega"] = 117.56, ["Mega|Fly"] = 565.47, ["Mega|Ride"] = 177.19, ["Mega|Fly|Ride"] = 533.4}},
    ["rbxassetid://14145989411"] = {name = "Toy Poodle", prices = {["default"] = 3.94, ["Fly"] = 39.38, ["Ride"] = 53.08, ["Neon"] = 13, ["Neon|Ride"] = 61.36, ["Neon|Fly|Ride"] = 144.74, ["Mega"] = 154.55, ["Mega|Ride"] = 145.95, ["Mega|Fly|Ride"] = 229.68}},
    ["rbxassetid://82833859118891"] = {name = "Snowy Mammoth", prices = {["default"] = 2.1, ["Fly"] = 33.76, ["Ride"] = 18.38, ["Fly|Ride"] = 942.38, ["Neon"] = 8.39, ["Neon|Ride"] = 46.15, ["Neon|Fly|Ride"] = 198.02, ["Mega"] = 83.67, ["Mega|Fly"] = 147.2, ["Mega|Ride"] = 113.32, ["Mega|Fly|Ride"] = 286.05}},
    ["rbxassetid://12917346501"] = {name = "Happy Duckling", prices = {["default"] = 11.82, ["Fly"] = 46.16, ["Ride"] = 31.5, ["Fly|Ride"] = 120.75, ["Neon"] = 60.04, ["Neon|Ride"] = 76.13, ["Neon|Fly|Ride"] = 199.5, ["Mega"] = 341.25, ["Mega|Ride"] = 313.69, ["Mega|Fly|Ride"] = 453.22}},
    ["rbxassetid://7064993901"] = {name = "2021 Uplift Butterfly", prices = {["default"] = 2.1, ["Fly"] = 24.36, ["Ride"] = 18.32, ["Fly|Ride"] = 43.84, ["Neon"] = 18.38, ["Neon|Fly"] = 70.96, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 186.15, ["Mega|Ride"] = 278.92, ["Mega|Fly|Ride"] = 199.85}},
    ["rbxassetid://10926054144"] = {name = "Slug", prices = {["default"] = 2.1, ["Ride"] = 14.31, ["Neon"] = 4.61, ["Neon|Fly"] = 13125, ["Neon|Ride"] = 31.27, ["Neon|Fly|Ride"] = 129.94, ["Mega"] = 56.49, ["Mega|Ride"] = 266.44}},
    ["rbxassetid://11571113906"] = {name = "Glacier Moth", prices = {["default"] = 141.9, ["Ride"] = 198.02, ["Fly|Ride"] = 141.9, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 847.14, ["Mega|Fly|Ride"] = 3062.36}},
    ["rbxassetid://73641371341710"] = {name = "Ice Cube", prices = {["default"] = 2.1, ["Ride"] = 24.36, ["Neon"] = 3.94, ["Neon|Fly"] = 77.28, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 70.66, ["Mega"] = 42.26, ["Mega|Fly"] = 141.9, ["Mega|Ride"] = 90.04, ["Mega|Fly|Ride"] = 197.98}},
    ["rbxassetid://13077767764"] = {name = "Eel", prices = {["default"] = 2.63, ["Fly"] = 291.38, ["Neon"] = 17.18, ["Neon|Ride"] = 313.69, ["Mega"] = 169.32, ["Mega|Ride"] = 139.79, ["Mega|Fly|Ride"] = 330.75}},
    ["rbxassetid://134995672989153"] = {name = "Hammerhead Shark", prices = {["default"] = 2.1, ["Fly"] = 36.91, ["Ride"] = 24.94, ["Neon"] = 12.27, ["Neon|Ride"] = 46.02, ["Neon|Fly|Ride"] = 131.5, ["Mega"] = 76.15, ["Mega|Ride"] = 153.67, ["Mega|Fly|Ride"] = 301.6}},
    ["rbxassetid://15555939727"] = {name = "Snow Monkey", prices = {["default"] = 77.1, ["Fly"] = 173.67, ["Ride"] = 124.69, ["Fly|Ride"] = 196.88, ["Neon"] = 311.27, ["Neon|Ride"] = 338.89, ["Neon|Fly|Ride"] = 455.44, ["Mega"] = 1694.26, ["Mega|Ride"] = 1680, ["Mega|Fly|Ride"] = 1321.68}},
    ["rbxassetid://11758575992"] = {name = "Water Rabbit", prices = {["default"] = 21.67, ["Fly"] = 39.38, ["Ride"] = 39.22, ["Fly|Ride"] = 141.9, ["Neon"] = 91.88, ["Neon|Ride"] = 138.43, ["Neon|Fly|Ride"] = 353.69, ["Mega"] = 420, ["Mega|Fly"] = 553.82, ["Mega|Ride"] = 441, ["Mega|Fly|Ride"] = 408.19}},
    ["rbxassetid://90987982535884"] = {name = "Great Pyrenees", prices = {["default"] = 17.07, ["Ride"] = 33.38, ["Fly|Ride"] = 72.02, ["Neon"] = 98.65, ["Neon|Ride"] = 98.44, ["Neon|Fly|Ride"] = 210.74, ["Mega"] = 433.13, ["Mega|Ride"] = 429.87, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://84560154336174"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 31.05, ["Neon"] = 2.1, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 35.44, ["Mega"] = 24.44, ["Mega|Ride"] = 74.59, ["Mega|Fly|Ride"] = 226.63}},
    ["rbxassetid://4506847061"] = {name = "Reindeer", prices = {["default"] = 73.6, ["Fly"] = 87.94, ["Ride"] = 91.88, ["Fly|Ride"] = 170.63, ["Neon"] = 282.75, ["Neon|Fly"] = 264.32, ["Neon|Ride"] = 299.25, ["Neon|Fly|Ride"] = 314.99, ["Mega|Fly|Ride"] = 1016.57}},
    ["rbxassetid://98687388677942"] = {name = "Moonpine", prices = {["default"] = 2.1, ["Ride"] = 19.05, ["Neon"] = 6.57, ["Neon|Ride"] = 92.29, ["Neon|Fly|Ride"] = 588, ["Mega"] = 55.43}},
    ["rbxassetid://11109032702"] = {name = "Green Amazon", prices = {["default"] = 11.55, ["Fly"] = 141.38, ["Ride"] = 28.61, ["Fly|Ride"] = 73.85, ["Neon"] = 45.94, ["Neon|Ride"] = 70.96, ["Neon|Fly|Ride"] = 169.44, ["Mega"] = 380.63, ["Mega|Ride"] = 242.82, ["Mega|Fly|Ride"] = 306.08}},
    ["rbxassetid://3743730108"] = {name = "Black Panther", prices = {["default"] = 31.5, ["Ride"] = 67.78, ["Fly|Ride"] = 154.56, ["Neon"] = 201.15, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 346.16, ["Mega"] = 1147.88, ["Mega|Ride"] = 1011.27, ["Mega|Fly|Ride"] = 1030.34}},
    ["rbxassetid://3181727398"] = {name = "Chocolate Labrador", prices = {["default"] = 2.1, ["Fly"] = 11.71, ["Ride"] = 12.72, ["Fly|Ride"] = 47.25, ["Neon"] = 2.1, ["Neon|Fly"] = 27.55, ["Neon|Ride"] = 11.69, ["Neon|Fly|Ride"] = 30.19, ["Mega"] = 14.23, ["Mega|Fly"] = 28.61, ["Mega|Ride"] = 24.94, ["Mega|Fly|Ride"] = 56.44}},
    ["rbxassetid://134636987874448"] = {name = "Nebula Snake", prices = {["default"] = 2.63, ["Ride"] = 23.08, ["Fly|Ride"] = 98.21, ["Neon"] = 9.11, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 95.53, ["Mega"] = 137.88, ["Mega|Ride"] = 230.86, ["Mega|Fly|Ride"] = 239.09}},
    ["rbxassetid://13104122150"] = {name = "Hippo", prices = {["default"] = 11.81, ["Ride"] = 46.15, ["Neon"] = 63.55, ["Neon|Ride"] = 175.8, ["Neon|Fly|Ride"] = 471.22, ["Mega"] = 338.87, ["Mega|Ride"] = 499.32, ["Mega|Fly|Ride"] = 418.68}},
    ["rbxassetid://103821295208934"] = {name = "Black Rhino", prices = {["default"] = 2.1, ["Ride"] = 18.98, ["Fly|Ride"] = 211.79, ["Neon"] = 2.1, ["Neon|Ride"] = 28.88, ["Mega"] = 14.44, ["Mega|Ride"] = 147.63, ["Mega|Fly|Ride"] = 331.42}},
    ["rbxassetid://14782580070"] = {name = "Undead Elk", prices = {["default"] = 3.91, ["Fly"] = 210, ["Ride"] = 18.67, ["Fly|Ride"] = 78.75, ["Neon"] = 19.69, ["Neon|Ride"] = 62.3, ["Neon|Fly|Ride"] = 282.75, ["Mega"] = 281.7, ["Mega|Fly"] = 787.5, ["Mega|Ride"] = 311.41, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://8566683782"] = {name = "Giant Blue Scarab", prices = {["default"] = 11.82, ["Fly"] = 24.36, ["Ride"] = 19.69, ["Fly|Ride"] = 46.15, ["Neon"] = 70.88, ["Neon|Ride"] = 96.38, ["Neon|Fly|Ride"] = 113.32, ["Mega|Ride"] = 423.57, ["Mega|Fly|Ride"] = 420.37}},
    ["rbxassetid://14850232913"] = {name = "Cute-A-Cabra", prices = {["default"] = 2.1, ["Ride"] = 42.37, ["Fly|Ride"] = 77.7, ["Neon"] = 14.85, ["Neon|Fly"] = 699.57, ["Neon|Ride"] = 45.54, ["Mega"] = 124.69, ["Mega|Ride"] = 154.88, ["Mega|Fly|Ride"] = 230.68}},
    ["rbxassetid://15508248825"] = {name = "Eggnog Dog", prices = {["default"] = 7.83, ["Fly"] = 2117.82, ["Ride"] = 108.13, ["Neon"] = 45.94, ["Neon|Ride"] = 186.98, ["Neon|Fly|Ride"] = 6150.76, ["Mega"] = 282.19, ["Mega|Ride"] = 394.42, ["Mega|Fly|Ride"] = 387.19}},
    ["rbxassetid://17822797244"] = {name = "Orange Betta Fish", prices = {["default"] = 2.1, ["Ride"] = 17.71, ["Fly|Ride"] = 126.34, ["Neon"] = 4.25, ["Neon|Ride"] = 39.38, ["Mega"] = 74.82, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 176.91}},
    ["rbxassetid://9922274393"] = {name = "Retired Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://103431939950304"] = {name = "Pink Dog", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 39.38, ["Neon"] = 3.84, ["Neon|Ride"] = 42.37, ["Mega"] = 19.67, ["Mega|Ride"] = 170.71, ["Mega|Fly|Ride"] = 422.51}},
    ["rbxassetid://15227882502"] = {name = "Christmas Future Egg", prices = {["default"] = 31.38}},
    ["rbxassetid://12597276740"] = {name = "Red Sand Dollar", prices = {["default"] = 52.5, ["Fly"] = 78.75, ["Ride"] = 66.65, ["Fly|Ride"] = 113.3, ["Neon"] = 288.03, ["Neon|Ride"] = 125.94, ["Neon|Fly|Ride"] = 1058.92, ["Mega|Ride"] = 1129.87, ["Mega|Fly|Ride"] = 889.88}},
    ["rbxassetid://136447612467002"] = {name = "Glyptodon Ducky", prices = {["default"] = 2.1, ["Ride"] = 24.94, ["Fly|Ride"] = 140.59, ["Neon"] = 2.1, ["Neon|Ride"] = 28.88, ["Mega"] = 19.69, ["Mega|Ride"] = 84.73, ["Mega|Fly|Ride"] = 168}},
    ["rbxassetid://101033810950061"] = {name = "Sea Slug", prices = {["default"] = 420, ["Ride"] = 509.51, ["Fly|Ride"] = 589.32, ["Neon"] = 4235.63, ["Neon|Ride"] = 1412.59, ["Neon|Fly|Ride"] = 2964.94, ["Mega"] = 16942.46, ["Mega|Fly|Ride"] = 5840.63}},
    ["rbxassetid://14353536658"] = {name = "Birthday Butterfly 2023", prices = {["default"] = 12.72, ["Fly"] = 49.88, ["Ride"] = 26.25, ["Fly|Ride"] = 65.63, ["Neon"] = 24.94, ["Neon|Ride"] = 28.49, ["Neon|Fly|Ride"] = 108.43, ["Mega"] = 131.25, ["Mega|Fly|Ride"] = 517.79}},
    ["rbxassetid://9938967851"] = {name = "Tan Chow-Chow", prices = {["default"] = 2.1, ["Fly"] = 89.12, ["Ride"] = 15.74, ["Fly|Ride"] = 59.31, ["Neon"] = 15.75, ["Neon|Ride"] = 28.49, ["Neon|Fly|Ride"] = 87.94, ["Mega"] = 113.32, ["Mega|Ride"] = 113.32, ["Mega|Fly|Ride"] = 170.63}},
    ["rbxassetid://14448124117"] = {name = "Chipmunk", prices = {["default"] = 9.19, ["Ride"] = 59.07, ["Fly|Ride"] = 106.32, ["Neon"] = 80.07, ["Neon|Ride"] = 141.89, ["Neon|Fly|Ride"] = 282.75, ["Mega"] = 507.23, ["Mega|Ride"] = 446.25, ["Mega|Fly|Ride"] = 459.37}},
    ["rbxassetid://13104108894"] = {name = "Lammergeier", prices = {["default"] = 9.18, ["Fly"] = 33.91, ["Ride"] = 39.38, ["Fly|Ride"] = 196.88, ["Neon"] = 13.13, ["Mega"] = 98.44, ["Mega|Ride"] = 177.63, ["Mega|Fly|Ride"] = 708.75}},
    ["rbxassetid://14446659851"] = {name = "Raccoon", prices = {["default"] = 3.93, ["Ride"] = 65.42, ["Fly|Ride"] = 157.5, ["Neon"] = 56.11, ["Neon|Fly"] = 28097.99, ["Neon|Ride"] = 86.18, ["Neon|Fly|Ride"] = 544.29, ["Mega"] = 363.57, ["Mega|Ride"] = 479.91, ["Mega|Fly|Ride"] = 448.23}},
    ["rbxassetid://84477079324217"] = {name = "Peachick", prices = {["default"] = 4.36, ["Fly"] = 105, ["Ride"] = 22.19, ["Fly|Ride"] = 59.07, ["Neon"] = 15.74, ["Neon|Ride"] = 61.95, ["Neon|Fly|Ride"] = 164.07, ["Mega"] = 169.32, ["Mega|Fly"] = 489.23, ["Mega|Ride"] = 253.2, ["Mega|Fly|Ride"] = 423.57}},
    ["rbxassetid://9718162456"] = {name = "Donkey", prices = {["default"] = 2.05, ["Fly"] = 19.69, ["Ride"] = 13.78, ["Fly|Ride"] = 34.13, ["Neon"] = 2.1, ["Neon|Fly"] = 41.99, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 57.2, ["Mega"] = 9.56, ["Mega|Fly"] = 36.71, ["Mega|Ride"] = 32.84, ["Mega|Fly|Ride"] = 108.43}},
    ["rbxassetid://93800993117604"] = {name = "Love Bird", prices = {["default"] = 11.22, ["Fly"] = 69.23, ["Ride"] = 19.69, ["Fly|Ride"] = 157.94, ["Neon"] = 28.18, ["Neon|Fly"] = 385.25, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 170.63, ["Mega|Ride"] = 437.07, ["Mega|Fly|Ride"] = 253.09}},
    ["rbxassetid://13665143675"] = {name = "Lion Cub", prices = {["default"] = 237.09, ["Ride"] = 288.74, ["Fly|Ride"] = 288.75, ["Neon"] = 1480.49, ["Neon|Ride"] = 989.63, ["Neon|Fly|Ride"] = 1181.25, ["Mega|Fly|Ride"] = 3885}},
    ["rbxassetid://13883284001"] = {name = "Ice Cream Hermit Crab", prices = {["default"] = 73.5, ["Ride"] = 91.88, ["Fly|Ride"] = 7764.94, ["Neon"] = 360.93, ["Neon|Ride"] = 288.75, ["Neon|Fly|Ride"] = 525, ["Mega"] = 2117.82, ["Mega|Ride"] = 1762.03, ["Mega|Fly|Ride"] = 1496.25}},
    ["rbxassetid://8938701212"] = {name = "Woodpecker", prices = {["default"] = 2.1, ["Fly"] = 40.39, ["Ride"] = 15.9, ["Fly|Ride"] = 39.37, ["Neon"] = 13.13, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 52.96, ["Mega|Fly"] = 210.74, ["Mega|Ride"] = 92.14, ["Mega|Fly|Ride"] = 141.9}},
    ["rbxassetid://4800190034"] = {name = "Toucan", prices = {["default"] = 2.1, ["Fly"] = 20.77, ["Ride"] = 13.13, ["Fly|Ride"] = 32.82, ["Neon"] = 2.63, ["Neon|Fly"] = 22.13, ["Neon|Ride"] = 17.31, ["Neon|Fly|Ride"] = 52.48, ["Mega"] = 58.56, ["Mega|Fly"] = 127.09, ["Mega|Ride"] = 93.11, ["Mega|Fly|Ride"] = 141.9}},
    ["rbxassetid://15886122789"] = {name = "Deathstalker Scorpion", prices = {["default"] = 2.1, ["Ride"] = 17.05, ["Fly|Ride"] = 98.44, ["Neon"] = 14.01, ["Mega"] = 118.13}},
    ["rbxassetid://12139402705"] = {name = "Sheeeeep", prices = {["default"] = 207.38, ["Ride"] = 215.52, ["Fly|Ride"] = 295.32, ["Neon"] = 1217.75, ["Neon|Ride"] = 918.75, ["Neon|Fly|Ride"] = 819.61, ["Mega|Fly|Ride"] = 4287.21}},
    ["rbxassetid://7126720389"] = {name = "Hydra", prices = {["default"] = 2.1, ["Fly"] = 16.26, ["Ride"] = 12.44, ["Fly|Ride"] = 32.11, ["Neon"] = 11.81, ["Neon|Fly"] = 154.56, ["Neon|Ride"] = 26.13, ["Neon|Fly|Ride"] = 79.44, ["Mega"] = 196.97, ["Mega|Ride"] = 258.39, ["Mega|Fly|Ride"] = 187.03}},
    ["rbxassetid://17662289865"] = {name = "Punk Pony", prices = {["default"] = 5.25, ["Ride"] = 108.46, ["Fly|Ride"] = 211.79, ["Neon"] = 19.07, ["Neon|Ride"] = 56.7, ["Neon|Fly|Ride"] = 211.79, ["Mega"] = 108.43, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 154.06}},
    ["rbxassetid://84009422958505"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 196.88, ["Ride"] = 75.48, ["Neon"] = 2.86, ["Neon|Ride"] = 65.63, ["Mega"] = 30.19, ["Mega|Ride"] = 64.39, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://9473352533"] = {name = "Space Whale", prices = {["default"] = 11.66, ["Fly"] = 59.07, ["Ride"] = 19.29, ["Fly|Ride"] = 68.25, ["Neon"] = 69.09, ["Neon|Ride"] = 77.28, ["Neon|Fly|Ride"] = 111.57, ["Mega"] = 741.57, ["Mega|Ride"] = 501.38, ["Mega|Fly|Ride"] = 406.88}},
    ["rbxassetid://71528203783155"] = {name = "Pupcake", prices = {["default"] = 42, ["Ride"] = 68.52, ["Fly|Ride"] = 211.32, ["Neon"] = 98.36, ["Neon|Ride"] = 85.31, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 391.13, ["Mega|Fly"] = 2223.71, ["Mega|Ride"] = 423.62, ["Mega|Fly|Ride"] = 511.38}},
    ["rbxassetid://4440867010"] = {name = "Drake", prices = {["default"] = 21.08, ["Fly"] = 154.61, ["Ride"] = 35.44, ["Fly|Ride"] = 85.32, ["Neon"] = 136.58, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 173.25, ["Mega"] = 548.52, ["Mega|Ride"] = 562.29, ["Mega|Fly|Ride"] = 714.78}},
    ["rbxassetid://9708962205"] = {name = "Parakeet", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 15.75, ["Fly|Ride"] = 51.45, ["Neon"] = 2.1, ["Neon|Fly"] = 17.48, ["Neon|Ride"] = 15.74, ["Neon|Fly|Ride"] = 28.61, ["Mega"] = 15.21, ["Mega|Ride"] = 33.66, ["Mega|Fly|Ride"] = 98.44}},
    ["rbxassetid://4883302468"] = {name = "Shrew", prices = {["default"] = 137.82, ["Fly"] = 196.88, ["Ride"] = 192.94, ["Fly|Ride"] = 262.5, ["Neon"] = 733, ["Neon|Ride"] = 737.01, ["Neon|Fly|Ride"] = 656.25, ["Mega|Fly|Ride"] = 3148.69}},
    ["rbxassetid://11507151679"] = {name = "Irish Elk", prices = {["default"] = 15.74, ["Fly"] = 65.63, ["Ride"] = 36.01, ["Fly|Ride"] = 42.37, ["Neon"] = 65.63, ["Neon|Ride"] = 110.15, ["Mega"] = 705.25, ["Mega|Ride"] = 406.88}},
    ["rbxassetid://17163957321"] = {name = "Blue Jay", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Fly|Ride"] = 57.2, ["Neon"] = 7.87, ["Neon|Ride"] = 70.96, ["Neon|Fly|Ride"] = 70.96, ["Mega"] = 61.69, ["Mega|Fly"] = 111.57, ["Mega|Ride"] = 135.55, ["Mega|Fly|Ride"] = 149.3}},
    ["rbxassetid://8705079225"] = {name = "Abyssinian Cat", prices = {["default"] = 2.1, ["Fly"] = 28.61, ["Ride"] = 15.53, ["Fly|Ride"] = 42, ["Neon"] = 2.1, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 59.16, ["Mega"] = 15.75, ["Mega|Fly"] = 120.73, ["Mega|Ride"] = 26.98, ["Mega|Fly|Ride"] = 98.44}},
    ["rbxassetid://17059483392"] = {name = "Velociraptor", prices = {["default"] = 2.1, ["Ride"] = 27.57, ["Fly|Ride"] = 141.91, ["Neon"] = 9.65, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 113.96, ["Mega"] = 98.44, ["Mega|Ride"] = 167.05, ["Mega|Fly|Ride"] = 360.94}},
    ["rbxassetid://16548686870"] = {name = "Hamster", prices = {["default"] = 7.87, ["Fly"] = 15.9, ["Ride"] = 27.56, ["Fly|Ride"] = 58.56, ["Neon"] = 31.78, ["Neon|Ride"] = 56.44, ["Neon|Fly|Ride"] = 124.69, ["Mega"] = 261.44, ["Mega|Ride"] = 234.04, ["Mega|Fly|Ride"] = 354.31}},
    ["rbxassetid://13883285383"] = {name = "Castle Hermit Crab", prices = {["default"] = 7.82, ["Ride"] = 54.02, ["Neon"] = 27.56, ["Neon|Ride"] = 137.94, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 262.5, ["Mega|Ride"] = 351.58, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://82240382561696"] = {name = "Cocoadile", prices = {["default"] = 2.1, ["Neon"] = 2.52, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 423.57, ["Mega"] = 13, ["Mega|Ride"] = 109.08, ["Mega|Fly|Ride"] = 290.24}},
    ["rbxassetid://74702714943302"] = {name = "Grave Owl", prices = {["default"] = 6.45, ["Ride"] = 23.18, ["Fly|Ride"] = 95.31, ["Neon"] = 21.19, ["Neon|Fly"] = 102.27, ["Neon|Ride"] = 32.84, ["Neon|Fly|Ride"] = 105.91, ["Mega"] = 99.56, ["Mega|Ride"] = 141.38, ["Mega|Fly|Ride"] = 260.82}},
    ["rbxassetid://97556530589327"] = {name = "Bison", prices = {["default"] = 2.1, ["Fly"] = 42.37, ["Ride"] = 31.22, ["Neon"] = 2.56, ["Neon|Ride"] = 70.46, ["Mega"] = 19.67, ["Mega|Ride"] = 55.92, ["Mega|Fly|Ride"] = 154.61}},
    ["rbxassetid://11694855214"] = {name = "Shetland Pony Dark Brown", prices = {["default"] = 2.1, ["Fly"] = 40.05, ["Ride"] = 24.94, ["Fly|Ride"] = 62.49, ["Neon"] = 4.25, ["Neon|Ride"] = 19.45, ["Neon|Fly|Ride"] = 80.12, ["Mega"] = 33.84, ["Mega|Ride"] = 76.26, ["Mega|Fly|Ride"] = 186.38}},
    ["rbxassetid://14398823196"] = {name = "Alpaca", prices = {["default"] = 1050, ["Ride"] = 1049.96, ["Fly|Ride"] = 1397.96, ["Neon|Fly|Ride"] = 5536.04, ["Mega|Fly|Ride"] = 14535.94}},
    ["rbxassetid://5721843716"] = {name = "Pterodactyl", prices = {["default"] = 2.1, ["Fly"] = 11.82, ["Ride"] = 13.13, ["Fly|Ride"] = 25.99, ["Neon"] = 12.66, ["Neon|Fly"] = 57.2, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 83.58, ["Mega"] = 184.55, ["Mega|Ride"] = 190.61, ["Mega|Fly|Ride"] = 254.16}},
    ["rbxassetid://82057257613990"] = {name = "Unicorn Ducky", prices = {["default"] = 2.1, ["Ride"] = 60.01, ["Neon"] = 4.25, ["Neon|Ride"] = 39.34, ["Mega"] = 28.61, ["Mega|Fly"] = 315, ["Mega|Ride"] = 177.36, ["Mega|Fly|Ride"] = 303.19}},
    ["rbxassetid://4708551366"] = {name = "Frog", prices = {["default"] = 10.5, ["Fly"] = 30.19, ["Ride"] = 17.35, ["Fly|Ride"] = 39.38, ["Neon"] = 25.47, ["Neon|Ride"] = 38.99, ["Neon|Fly|Ride"] = 85.32, ["Mega"] = 380.17, ["Mega|Ride"] = 215.15, ["Mega|Fly|Ride"] = 312.38}},
    ["rbxassetid://4800189682"] = {name = "Starfish", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 15.75, ["Fly|Ride"] = 32.84, ["Neon"] = 3.81, ["Neon|Fly"] = 23.63, ["Neon|Ride"] = 15.89, ["Neon|Fly|Ride"] = 53.64, ["Mega"] = 32.82, ["Mega|Fly"] = 141.9, ["Mega|Ride"] = 67.57, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://16736753854"] = {name = "Candy Cane Snail", prices = {["default"] = 47.18, ["Fly"] = 141.9, ["Ride"] = 120.73, ["Fly|Ride"] = 369.11, ["Neon"] = 211.79, ["Neon|Ride"] = 281.69, ["Mega"] = 761.43, ["Mega|Ride"] = 708.75, ["Mega|Fly|Ride"] = 967.39}},
    ["rbxassetid://10393730410"] = {name = "Orca", prices = {["default"] = 2.1, ["Fly"] = 21.19, ["Ride"] = 13.13, ["Fly|Ride"] = 706.3, ["Neon"] = 6.57, ["Neon|Ride"] = 26.25, ["Mega"] = 52.87, ["Mega|Ride"] = 94.5, ["Mega|Fly|Ride"] = 256.27}},
    ["rbxassetid://111642509798043"] = {name = "Toxic Kaijunior", prices = {["default"] = 2.1, ["Fly"] = 72.77, ["Ride"] = 31.78, ["Fly|Ride"] = 84.73, ["Neon"] = 10.48, ["Neon|Ride"] = 48.72, ["Neon|Fly|Ride"] = 123.43, ["Mega"] = 131.23, ["Mega|Ride"] = 127.09, ["Mega|Fly|Ride"] = 137.82}},
    ["rbxassetid://14146181621"] = {name = "Tawny Frogmouth", prices = {["default"] = 2.1, ["Fly"] = 36.02, ["Ride"] = 131.24, ["Fly|Ride"] = 65.63, ["Neon"] = 10.17, ["Neon|Fly"] = 62.3, ["Neon|Ride"] = 282.75, ["Mega"] = 101.51, ["Mega|Ride"] = 131.25}},
    ["rbxassetid://9474010501"] = {name = "Ribbon Seal", prices = {["default"] = 2.1, ["Fly"] = 17.33, ["Ride"] = 19.07, ["Fly|Ride"] = 52.5, ["Neon"] = 3.77, ["Neon|Ride"] = 23.08, ["Neon|Fly|Ride"] = 68.92, ["Mega"] = 24.94, ["Mega|Fly"] = 422.63, ["Mega|Ride"] = 45.91, ["Mega|Fly|Ride"] = 99.75}},
    ["rbxassetid://6776872152"] = {name = "Red Squirrel", prices = {["default"] = 13.13, ["Fly"] = 23.3, ["Ride"] = 17.07, ["Fly|Ride"] = 31.47, ["Neon"] = 57.2, ["Neon|Ride"] = 78.86, ["Neon|Fly|Ride"] = 105.91, ["Mega"] = 351.58, ["Mega|Ride"] = 210.74, ["Mega|Fly|Ride"] = 346.27}},
    ["rbxassetid://84140820920420"] = {name = "Siamese Cat", prices = {["default"] = 757.32, ["Ride"] = 918.08, ["Fly|Ride"] = 861.79, ["Neon"] = 1837.5, ["Neon|Ride"] = 2034.38, ["Neon|Fly|Ride"] = 2068.5, ["Mega"] = 7766.01, ["Mega|Ride"] = 6212.59, ["Mega|Fly|Ride"] = 4790.62}},
    ["rbxassetid://3181727773"] = {name = "Bunny", prices = {["default"] = 2.1, ["Fly"] = 16.86, ["Ride"] = 11.81, ["Fly|Ride"] = 49.79, ["Neon"] = 2.56, ["Neon|Fly"] = 21, ["Neon|Ride"] = 17.3, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 32.82, ["Mega|Ride"] = 54.42, ["Mega|Fly|Ride"] = 113.32}},
    ["rbxassetid://17120012859"] = {name = "Praying Mantis", prices = {["default"] = 3.94, ["Ride"] = 26.55, ["Fly|Ride"] = 116.82, ["Neon"] = 23.61, ["Neon|Ride"] = 125.98, ["Neon|Fly|Ride"] = 92.29, ["Mega"] = 141.9, ["Mega|Ride"] = 203.75, ["Mega|Fly|Ride"] = 239.32}},
    ["rbxassetid://4440866528"] = {name = "Turkey", prices = {["default"] = 36.75, ["Fly"] = 105.51, ["Ride"] = 62.27, ["Fly|Ride"] = 85.32, ["Neon"] = 459.38, ["Neon|Ride"] = 234.04, ["Neon|Fly|Ride"] = 282.75, ["Mega"] = 2922.57, ["Mega|Fly|Ride"] = 1363.69}},
    ["rbxassetid://9287841987"] = {name = "Black Springer Spaniel", prices = {["default"] = 42.37, ["Ride"] = 37.99, ["Fly|Ride"] = 98.44, ["Neon"] = 141.39, ["Neon|Ride"] = 127.09, ["Neon|Fly|Ride"] = 156.19, ["Mega"] = 638.51, ["Mega|Ride"] = 651.57, ["Mega|Fly|Ride"] = 757.8}},
    ["rbxassetid://87613898139280"] = {name = "Ranger Beaver", prices = {["default"] = 12.01, ["Fly"] = 28.88, ["Ride"] = 26.25, ["Fly|Ride"] = 197.65, ["Neon"] = 43.55, ["Neon|Ride"] = 60.15, ["Neon|Fly|Ride"] = 141.9, ["Mega"] = 288.75, ["Mega|Ride"] = 363.63, ["Mega|Fly|Ride"] = 501.94}},
    ["rbxassetid://88389663444803"] = {name = "Mirai Moth", prices = {["default"] = 26.25, ["Fly"] = 70.96, ["Ride"] = 65.63, ["Neon"] = 92.14, ["Neon|Ride"] = 354.11, ["Neon|Fly|Ride"] = 459.22, ["Mega"] = 292.97, ["Mega|Ride"] = 419.34, ["Mega|Fly|Ride"] = 530.92}},
    ["rbxassetid://128469688002747"] = {name = "Moonlight Moth", prices = {["default"] = 52.5, ["Fly"] = 70.88, ["Fly|Ride"] = 131.25, ["Neon"] = 262.5, ["Neon|Ride"] = 278.92, ["Neon|Fly|Ride"] = 716.63, ["Mega"] = 642.77, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 726.48}},
    ["rbxassetid://13936753561"] = {name = "Dylan", prices = {["default"] = 10.49}},
    ["rbxassetid://10606175827"] = {name = "Koi Carp", prices = {["default"] = 4.85, ["Ride"] = 31.48, ["Neon"] = 13.13, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 141.9, ["Mega"] = 200.82, ["Mega|Ride"] = 195.08, ["Mega|Fly|Ride"] = 253.4}},
    ["rbxassetid://84529929751558"] = {name = "Old King Coal", prices = {["default"] = 4.24, ["Neon"] = 27.57, ["Neon|Ride"] = 35.78, ["Mega"] = 706.29}},
    ["rbxassetid://11706110842"] = {name = "Snowball Pet", prices = {["default"] = 39.3, ["Fly"] = 105.72, ["Ride"] = 42.37, ["Fly|Ride"] = 124.69, ["Neon"] = 229.69, ["Neon|Ride"] = 184.26, ["Neon|Fly|Ride"] = 262.63, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 602.44}},
    ["rbxassetid://6404812664"] = {name = "Ladybug", prices = {["default"] = 2.63, ["Fly"] = 15.74, ["Ride"] = 15.9, ["Fly|Ride"] = 35.44, ["Neon"] = 18.4, ["Neon|Fly"] = 36.01, ["Neon|Ride"] = 25.31, ["Neon|Fly|Ride"] = 59.07, ["Mega"] = 105, ["Mega|Ride"] = 154.55, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://95046891836017"] = {name = "Clover Cow", prices = {["default"] = 3.68, ["Fly"] = 211.79, ["Ride"] = 23.04, ["Fly|Ride"] = 91.88, ["Neon"] = 11.82, ["Neon|Fly"] = 2306.79, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 119.67, ["Mega"] = 77.7, ["Mega|Ride"] = 108, ["Mega|Fly|Ride"] = 217.88}},
    ["rbxassetid://123759251940984"] = {name = "Oakee Knight", prices = {["default"] = 2.1, ["Neon"] = 3.93, ["Mega"] = 28.5, ["Mega|Ride"] = 152.5}},
    ["rbxassetid://9287842106"] = {name = "Brown Springer Spaniel", prices = {["default"] = 45.44, ["Ride"] = 65.73, ["Fly|Ride"] = 102.74, ["Neon"] = 120.75, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 282.75, ["Mega|Fly|Ride"] = 603.75}},
    ["rbxassetid://83890934284839"] = {name = "Zeopod", prices = {["default"] = 2.1, ["Ride"] = 27.57, ["Fly|Ride"] = 70.96, ["Neon"] = 6.3, ["Neon|Fly"] = 145.69, ["Neon|Fly|Ride"] = 223.13, ["Mega"] = 84}},
    ["rbxassetid://107096792267421"] = {name = "General Sheepdog", prices = {["default"] = 4.66, ["Ride"] = 69.55, ["Neon"] = 34.13, ["Neon|Ride"] = 141.9, ["Neon|Fly|Ride"] = 296.51, ["Mega"] = 285.48, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 389.69}},
    ["rbxassetid://5721844511"] = {name = "Woolly Mammoth", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 15.9, ["Fly|Ride"] = 44.63, ["Neon"] = 21.82, ["Neon|Ride"] = 21.93, ["Neon|Fly|Ride"] = 91.71, ["Mega|Ride"] = 236.25, ["Mega|Fly|Ride"] = 281.54}},
    ["rbxassetid://8143039445"] = {name = "Summer Walrus", prices = {["default"] = 3.93, ["Fly"] = 52.5, ["Ride"] = 13.13, ["Fly|Ride"] = 115.38, ["Neon"] = 17.07, ["Neon|Ride"] = 127.09, ["Neon|Fly|Ride"] = 260.68, ["Mega"] = 288.75, ["Mega|Ride"] = 325.1, ["Mega|Fly|Ride"] = 419.35}},
    ["rbxassetid://136696735147963"] = {name = "Chilling Spider", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Neon"] = 15.75, ["Neon|Ride"] = 95.08, ["Mega"] = 180.21, ["Mega|Ride"] = 261.85}},
    ["rbxassetid://133768672320906"] = {name = "Catte", prices = {["default"] = 25.61, ["Ride"] = 105.91, ["Neon"] = 136.5, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 211.79, ["Mega"] = 847.13, ["Mega|Ride"] = 847.14, ["Mega|Fly|Ride"] = 748.13}},
    ["rbxassetid://12139319231"] = {name = "Feesh", prices = {["default"] = 15.26, ["Ride"] = 42.37, ["Neon"] = 84.73, ["Neon|Ride"] = 142.74, ["Mega"] = 989.04, ["Mega|Ride"] = 761.25, ["Mega|Fly|Ride"] = 317.69}},
    ["rbxassetid://13685039170"] = {name = "Lobster", prices = {["default"] = 3.91, ["Ride"] = 105, ["Neon"] = 137.82, ["Mega"] = 334.69, ["Mega|Ride"] = 421.46, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://87668315398037"] = {name = "Mecha R4BBIT", prices = {["default"] = 17.48, ["Ride"] = 70.03, ["Fly|Ride"] = 210, ["Neon"] = 146.49, ["Neon|Ride"] = 847.14, ["Neon|Fly|Ride"] = 302.18, ["Mega"] = 471.19, ["Mega|Ride"] = 528.41, ["Mega|Fly|Ride"] = 576.85}},
    ["rbxassetid://120262676323297"] = {name = "Kelp Hunter", prices = {["default"] = 3.42, ["Ride"] = 127.09, ["Neon"] = 40.25, ["Mega"] = 615.89, ["Mega|Fly|Ride"] = 565.47}},
    ["rbxassetid://12403864254"] = {name = "Gorilla", prices = {["default"] = 2.1, ["Fly"] = 15.48, ["Ride"] = 14.44, ["Fly|Ride"] = 52.5, ["Neon"] = 4.6, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 20.98, ["Neon|Fly|Ride"] = 59.06, ["Mega"] = 31.5, ["Mega|Ride"] = 62.29, ["Mega|Fly|Ride"] = 115.5}},
    ["rbxassetid://124908510040897"] = {name = "Mistletroll", prices = {["default"] = 3.91, ["Ride"] = 26.25, ["Neon"] = 11.82, ["Neon|Fly"] = 461.37, ["Neon|Ride"] = 49.79, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 108.67, ["Mega|Ride"] = 183.51, ["Mega|Fly|Ride"] = 317.69}},
    ["rbxassetid://11189235896"] = {name = "Persian Cat", prices = {["default"] = 2.1, ["Fly"] = 15.91, ["Ride"] = 14.44, ["Fly|Ride"] = 53.08, ["Neon"] = 3.93, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 70.91, ["Mega"] = 34.42, ["Mega|Ride"] = 44.63, ["Mega|Fly|Ride"] = 142.85}},
    ["rbxassetid://14457148635"] = {name = "Magma Snail", prices = {["default"] = 2.1, ["Ride"] = 21.78, ["Fly|Ride"] = 65.63, ["Neon"] = 12.7, ["Neon|Ride"] = 120.73, ["Neon|Fly|Ride"] = 141.9, ["Mega"] = 141.9, ["Mega|Ride"] = 231, ["Mega|Fly|Ride"] = 299.91}},
    ["rbxassetid://11694853423"] = {name = "Shetland Pony White", prices = {["default"] = 3.94, ["Ride"] = 19.5, ["Fly|Ride"] = 141.75, ["Neon"] = 36, ["Neon|Ride"] = 57.2, ["Neon|Fly|Ride"] = 210.74, ["Mega"] = 461.34, ["Mega|Fly|Ride"] = 927.94}},
    ["rbxassetid://4621220568"] = {name = "Rat", prices = {["default"] = 3.94, ["Ride"] = 19.06, ["Fly|Ride"] = 31.78, ["Neon"] = 17.31, ["Neon|Fly"] = 105.69, ["Neon|Ride"] = 37.08, ["Neon|Fly|Ride"] = 88.31, ["Mega"] = 247.8, ["Mega|Ride"] = 353.69, ["Mega|Fly|Ride"] = 356.32}},
    ["rbxassetid://8938702150"] = {name = "Pine Marten", prices = {["default"] = 2.1, ["Fly"] = 33.71, ["Ride"] = 17.28, ["Fly|Ride"] = 55.79, ["Neon"] = 14.39, ["Neon|Ride"] = 40.25, ["Mega"] = 166.69, ["Mega|Ride"] = 206.51, ["Mega|Fly|Ride"] = 419.34}},
    ["rbxassetid://120359009390464"] = {name = "Turtle Doves", prices = {["default"] = 8.49, ["Fly"] = 42.37, ["Ride"] = 27.46, ["Fly|Ride"] = 141.9, ["Neon"] = 15.75, ["Neon|Fly"] = 437.07, ["Neon|Ride"] = 60.36, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 65.63, ["Mega|Fly"] = 353.69, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://71032455578324"] = {name = "Chihuahua", prices = {["default"] = 3.94, ["Ride"] = 49.79, ["Fly|Ride"] = 70.96, ["Neon"] = 45.29, ["Neon|Ride"] = 128.51, ["Neon|Fly|Ride"] = 229.69, ["Mega"] = 283.5, ["Mega|Ride"] = 360.94, ["Mega|Fly|Ride"] = 431.82}},
    ["rbxassetid://11505487641"] = {name = "Ram", prices = {["default"] = 45.5, ["Ride"] = 62.31, ["Fly|Ride"] = 195.57, ["Neon"] = 210, ["Neon|Ride"] = 251.03, ["Neon|Fly|Ride"] = 316.63, ["Mega"] = 1129.87, ["Mega|Ride"] = 985.69, ["Mega|Fly|Ride"] = 900.37}},
    ["rbxassetid://117821626163847"] = {name = "Chanekeh", prices = {["default"] = 2.1, ["Ride"] = 19.92, ["Neon"] = 2.1, ["Neon|Ride"] = 19.69, ["Mega"] = 18.36, ["Mega|Fly"] = 84.73, ["Mega|Ride"] = 36.92, ["Mega|Fly|Ride"] = 99.75}},
    ["rbxassetid://14266737982"] = {name = "Cassowary", prices = {["default"] = 10.49, ["Ride"] = 131.25, ["Neon"] = 70.46, ["Mega"] = 520.42, ["Mega|Ride"] = 461.34, ["Mega|Fly|Ride"] = 847.14}},
    ["rbxassetid://13693650831"] = {name = "Leopard Shark", prices = {["default"] = 38.53, ["Ride"] = 52.5, ["Fly|Ride"] = 1036.68, ["Neon"] = 190.32, ["Neon|Ride"] = 226.63, ["Mega|Ride"] = 1029.99, ["Mega|Fly|Ride"] = 853.13}},
    ["rbxassetid://100909868233186"] = {name = "Kappakid", prices = {["default"] = 5.94, ["Fly"] = 190.32, ["Ride"] = 23.61, ["Fly|Ride"] = 83.67, ["Neon"] = 18.38, ["Neon|Ride"] = 184.56, ["Neon|Fly|Ride"] = 140.78, ["Mega"] = 156.18, ["Mega|Ride"] = 203.44, ["Mega|Fly|Ride"] = 307.96}},
    ["rbxassetid://127061844219486"] = {name = "Patchy Bear", prices = {["default"] = 2.1, ["Fly"] = 157.5, ["Ride"] = 17.8, ["Neon"] = 3.41, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 19.67, ["Mega|Ride"] = 35.64, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://6998402749"] = {name = "Merhorse", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 17.33, ["Fly|Ride"] = 50.67, ["Neon"] = 8.44, ["Neon|Fly"] = 46.15, ["Neon|Ride"] = 28.61, ["Neon|Fly|Ride"] = 70.96, ["Mega"] = 276.82, ["Mega|Fly"] = 211.79, ["Mega|Ride"] = 85.32, ["Mega|Fly|Ride"] = 209.68}},
    ["rbxassetid://3181727196"] = {name = "Beaver", prices = {["default"] = 2.1, ["Fly"] = 15.28, ["Ride"] = 16.96, ["Fly|Ride"] = 45.47, ["Neon"] = 3.81, ["Neon|Fly"] = 16.96, ["Neon|Ride"] = 31.78, ["Neon|Fly|Ride"] = 77.97, ["Mega"] = 22.32, ["Mega|Ride"] = 69.57, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://10377935981"] = {name = "Badger", prices = {["default"] = 2.1, ["Fly"] = 64.32, ["Ride"] = 15.9, ["Fly|Ride"] = 91.32, ["Neon"] = 3.29, ["Neon|Fly"] = 42.02, ["Neon|Ride"] = 16.96, ["Neon|Fly|Ride"] = 59.07, ["Mega"] = 21, ["Mega|Fly"] = 168, ["Mega|Ride"] = 38.04, ["Mega|Fly|Ride"] = 91.88}},
    ["rbxassetid://118143096743818"] = {name = "Granny Wolf", prices = {["default"] = 2.05, ["Neon"] = 2.1, ["Neon|Ride"] = 39.38, ["Mega"] = 14.44, ["Mega|Fly|Ride"] = 309.75}},
    ["rbxassetid://18819382634"] = {name = "Singularity Beetle", prices = {["default"] = 4.64, ["Ride"] = 131.25, ["Fly|Ride"] = 360.04, ["Neon"] = 24.18, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 635.36, ["Mega"] = 174.57, ["Mega|Ride"] = 141.9, ["Mega|Fly|Ride"] = 912.85}},
    ["rbxassetid://13664716167"] = {name = "Ostrich", prices = {["default"] = 8.49, ["Ride"] = 21, ["Fly|Ride"] = 155.75, ["Neon"] = 124.69, ["Neon|Fly"] = 50.85, ["Neon|Ride"] = 69.9, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 423.29, ["Mega|Ride"] = 261.19, ["Mega|Fly|Ride"] = 364.88}},
    ["rbxassetid://3710822879"] = {name = "Penguin", prices = {["default"] = 5.13, ["Fly"] = 16.54, ["Ride"] = 22.32, ["Fly|Ride"] = 53.67, ["Neon"] = 32.97, ["Neon|Ride"] = 38.63, ["Neon|Fly|Ride"] = 101.42, ["Mega|Ride"] = 308.11, ["Mega|Fly|Ride"] = 301.88}},
    ["rbxassetid://12778628745"] = {name = "Chef Gorilla", prices = {["default"] = 92.19, ["Ride"] = 141.9, ["Fly|Ride"] = 196.87, ["Neon"] = 353.69, ["Neon|Ride"] = 524.18, ["Mega"] = 1311.99, ["Mega|Ride"] = 1497.3, ["Mega|Fly|Ride"] = 1380.82}},
    ["rbxassetid://138841259551372"] = {name = "Vermilion Butterfly", prices = {["default"] = 9.19, ["Fly"] = 77.32, ["Ride"] = 40.39, ["Fly|Ride"] = 154.6, ["Neon"] = 73.84, ["Neon|Fly"] = 127.09, ["Mega"] = 539.17, ["Mega|Fly"] = 650.18, ["Mega|Ride"] = 570.29}},
    ["rbxassetid://3181727125"] = {name = "Snow Puma", prices = {["default"] = 2.1, ["Fly"] = 18.82, ["Ride"] = 15.75, ["Fly|Ride"] = 32.82, ["Neon"] = 2.1, ["Neon|Fly"] = 17.31, ["Neon|Ride"] = 17.31, ["Neon|Fly|Ride"] = 45.24, ["Mega"] = 19.69, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://3181728160"] = {name = "Shiba Inu", prices = {["default"] = 2.1, ["Fly"] = 11, ["Ride"] = 12.66, ["Fly|Ride"] = 32.65, ["Neon"] = 3.93, ["Neon|Fly"] = 23.31, ["Neon|Ride"] = 15.47, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 25.98, ["Mega|Fly"] = 141.9, ["Mega|Ride"] = 31.49, ["Mega|Fly|Ride"] = 89.24}},
    ["rbxassetid://3261465893"] = {name = "Blue Dog", prices = {["default"] = 350.44, ["Ride"] = 372.48, ["Fly|Ride"] = 433.13, ["Neon|Ride"] = 1384.08, ["Neon|Fly|Ride"] = 1575}},
    ["rbxassetid://15504846154"] = {name = "Eggnog Hare", prices = {["default"] = 8.49, ["Ride"] = 83.97, ["Fly|Ride"] = 131.25, ["Neon"] = 45.94, ["Neon|Ride"] = 292.98, ["Mega"] = 278.52, ["Mega|Ride"] = 385.23, ["Mega|Fly|Ride"] = 635.36}},
    ["rbxassetid://4708551244"] = {name = "Dingo", prices = {["default"] = 2.1, ["Fly"] = 15.89, ["Ride"] = 13.06, ["Fly|Ride"] = 27.69, ["Neon"] = 4.24, ["Neon|Fly"] = 23.08, ["Neon|Ride"] = 15.9, ["Neon|Fly|Ride"] = 46.15, ["Mega"] = 23.21, ["Mega|Fly"] = 50.85, ["Mega|Ride"] = 49.79, ["Mega|Fly|Ride"] = 103.69}},
    ["rbxassetid://140434791311540"] = {name = "French Bulldog", prices = {["default"] = 56.84, ["Ride"] = 91.83, ["Fly|Ride"] = 205.43, ["Neon"] = 184.28, ["Neon|Ride"] = 211.79, ["Neon|Fly|Ride"] = 545.27, ["Mega"] = 843.94, ["Mega|Ride"] = 806.16, ["Mega|Fly|Ride"] = 701.12}},
    ["rbxassetid://5067924710"] = {name = "Monkey", prices = {["default"] = 2.1, ["Fly"] = 45.94, ["Ride"] = 19.07, ["Fly|Ride"] = 44.61, ["Neon"] = 7.87, ["Neon|Fly"] = 44.07, ["Neon|Ride"] = 25.41, ["Neon|Fly|Ride"] = 70.88, ["Mega"] = 86.25, ["Mega|Ride"] = 103.43, ["Mega|Fly|Ride"] = 183.73}},
    ["rbxassetid://73677246948616"] = {name = "Black Tiger", prices = {["default"] = 2.1, ["Fly"] = 42.37, ["Ride"] = 21.19, ["Fly|Ride"] = 154.56, ["Neon"] = 2.1, ["Neon|Ride"] = 24.28, ["Neon|Fly|Ride"] = 73.82, ["Mega"] = 11.81, ["Mega|Ride"] = 47.98, ["Mega|Fly|Ride"] = 128.63}},
    ["rbxassetid://17662893972"] = {name = "Pretty Pony", prices = {["default"] = 44.19, ["Fly"] = 131.25, ["Ride"] = 65.63, ["Fly|Ride"] = 141.9, ["Neon"] = 173.67, ["Neon|Fly"] = 268.98, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 259.07, ["Mega"] = 769.3, ["Mega|Ride"] = 622.64, ["Mega|Fly|Ride"] = 702.19}},
    ["rbxassetid://16722908853"] = {name = "Dotted Eggy", prices = {["default"] = 2.1, ["Ride"] = 15.9, ["Neon"] = 4.61, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 141.9, ["Mega"] = 52.5, ["Mega|Ride"] = 72.19, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://3409443896"] = {name = "Wild Boar", prices = {["default"] = 26.91, ["Fly"] = 105.91, ["Ride"] = 48.57, ["Fly|Ride"] = 196.88, ["Neon"] = 398.29, ["Neon|Ride"] = 307.97, ["Mega|Ride"] = 731.24, ["Mega|Fly|Ride"] = 922.68}},
    ["rbxassetid://12432807176"] = {name = "Possum", prices = {["default"] = 3.36, ["Ride"] = 39.38, ["Neon"] = 20.57, ["Neon|Ride"] = 421.32, ["Mega"] = 105, ["Mega|Ride"] = 210, ["Mega|Fly|Ride"] = 521.32}},
    ["rbxassetid://94550121082603"] = {name = "Lionfish", prices = {["default"] = 2.1, ["Fly"] = 70.96, ["Ride"] = 70.96, ["Fly|Ride"] = 282.75, ["Neon"] = 9.24, ["Neon|Ride"] = 28.61, ["Neon|Fly|Ride"] = 406.88, ["Mega"] = 67.78, ["Mega|Ride"] = 569.63, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://15096097714"] = {name = "Evil Rock", prices = {["default"] = 42.37, ["Fly"] = 57.2, ["Ride"] = 28.61, ["Fly|Ride"] = 393.75, ["Neon"] = 136.6, ["Neon|Ride"] = 268.98, ["Neon|Fly|Ride"] = 423.57, ["Mega"] = 1892.27, ["Mega|Ride"] = 2605.32, ["Mega|Fly|Ride"] = 1243.16}},
    ["rbxassetid://117664495619345"] = {name = "Fire Foal", prices = {["default"] = 2.1, ["Fly"] = 25.15, ["Ride"] = 18.16, ["Fly|Ride"] = 239.92, ["Neon"] = 3.93, ["Neon|Fly"] = 91.35, ["Neon|Ride"] = 19.67, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 31.12, ["Mega|Ride"] = 72.19, ["Mega|Fly|Ride"] = 192.74}},
    ["rbxassetid://8938701683"] = {name = "Red Cardinal", prices = {["default"] = 2.1, ["Fly"] = 17.31, ["Ride"] = 13.13, ["Fly|Ride"] = 38.59, ["Neon"] = 4.98, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 70.96, ["Mega"] = 141.9, ["Mega|Fly|Ride"] = 141.75}},
    ["rbxassetid://12489700965"] = {name = "Tarsier", prices = {["default"] = 8.49, ["Ride"] = 26.25, ["Neon"] = 42.37, ["Neon|Ride"] = 96.07, ["Neon|Fly|Ride"] = 99.56, ["Mega"] = 321.83, ["Mega|Ride"] = 239.96, ["Mega|Fly|Ride"] = 312.39}},
    ["rbxassetid://11765322595"] = {name = "Gingerbread Reindeer", prices = {["default"] = 19.65, ["Ride"] = 78.59, ["Fly|Ride"] = 108.46, ["Neon"] = 92.29, ["Neon|Ride"] = 128.63, ["Neon|Fly|Ride"] = 282.75, ["Mega"] = 455.44, ["Mega|Ride"] = 478.01, ["Mega|Fly|Ride"] = 458.07}},
    ["rbxassetid://16382424275"] = {name = "Nautilus", prices = {["default"] = 25.3, ["Fly"] = 73.87, ["Ride"] = 32.82, ["Fly|Ride"] = 48.72, ["Neon"] = 63, ["Neon|Ride"] = 59.31, ["Neon|Fly|Ride"] = 91.08, ["Mega"] = 312.38, ["Mega|Ride"] = 346.5, ["Mega|Fly|Ride"] = 347.82}},
    ["rbxassetid://93997399823425"] = {name = "Chocolate Dutch Guinea Pig", prices = {["default"] = 65.55, ["Fly"] = 196.88, ["Ride"] = 111.57, ["Fly|Ride"] = 249.37, ["Neon"] = 196.88, ["Neon|Fly"] = 409.81, ["Neon|Ride"] = 206.07, ["Neon|Fly|Ride"] = 367.45, ["Mega"] = 1181.76, ["Mega|Ride"] = 1087.62, ["Mega|Fly|Ride"] = 1159.2}},
    ["rbxassetid://75866760046580"] = {name = "Skelebat", prices = {["default"] = 3.94, ["Fly"] = 42.37, ["Ride"] = 23.08, ["Fly|Ride"] = 145.69, ["Neon"] = 7.88, ["Neon|Ride"] = 63.55, ["Neon|Fly|Ride"] = 317.69, ["Mega"] = 77.32, ["Mega|Ride"] = 116.6, ["Mega|Fly|Ride"] = 198.19}},
    ["rbxassetid://111661922676557"] = {name = "Momma Moose", prices = {["default"] = 3.94, ["Ride"] = 19.69, ["Fly|Ride"] = 118.13, ["Neon"] = 17.31, ["Neon|Ride"] = 70.7, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 129.13, ["Mega|Fly"] = 282.75, ["Mega|Ride"] = 157.5}},
    ["rbxassetid://17059860310"] = {name = "Elasmosaurus", prices = {["default"] = 6.65, ["Ride"] = 45.54, ["Fly|Ride"] = 157.5, ["Neon"] = 47.25, ["Neon|Ride"] = 84.96, ["Neon|Fly|Ride"] = 635.36, ["Mega"] = 317.19, ["Mega|Ride"] = 334.26, ["Mega|Fly|Ride"] = 380.63}},
    ["rbxassetid://10306934599"] = {name = "Camel", prices = {["default"] = 2.05, ["Fly"] = 15.74, ["Ride"] = 12.68, ["Fly|Ride"] = 34.61, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 15.9, ["Neon|Fly|Ride"] = 36.75, ["Mega"] = 11.75, ["Mega|Fly"] = 70.96, ["Mega|Ride"] = 19.67, ["Mega|Fly|Ride"] = 93.17}},
    ["rbxassetid://13104107016"] = {name = "Puffer Fish", prices = {["default"] = 51.92, ["Fly"] = 113.32, ["Ride"] = 106.62, ["Fly|Ride"] = 115.5, ["Neon"] = 224.51, ["Neon|Fly"] = 2400.55, ["Neon|Ride"] = 292.69, ["Neon|Fly|Ride"] = 520, ["Mega"] = 846.08, ["Mega|Ride"] = 761.25, ["Mega|Fly|Ride"] = 832.72}},
    ["rbxassetid://17183022910"] = {name = "Mole", prices = {["default"] = 2.1, ["Fly"] = 21.19, ["Ride"] = 20.77, ["Fly|Ride"] = 89.25, ["Neon"] = 2.1, ["Neon|Fly"] = 63.55, ["Neon|Ride"] = 184.26, ["Mega"] = 42, ["Mega|Fly"] = 113.32, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://5721844051"] = {name = "Stegosaurus", prices = {["default"] = 2.1, ["Fly"] = 28.49, ["Ride"] = 15.49, ["Fly|Ride"] = 84.73, ["Neon"] = 24.65, ["Neon|Ride"] = 100.61, ["Neon|Fly|Ride"] = 124.95, ["Mega"] = 99.56, ["Mega|Ride"] = 163.08, ["Mega|Fly|Ride"] = 215.7}},
    ["rbxassetid://114921997566126"] = {name = "S'mores Raccoon", prices = {["default"] = 73.5, ["Ride"] = 105.52, ["Fly|Ride"] = 282.19, ["Neon"] = 224.75, ["Neon|Ride"] = 303.51, ["Neon|Fly|Ride"] = 320.25, ["Mega"] = 830.82, ["Mega|Ride"] = 681.19, ["Mega|Fly|Ride"] = 851.82}},
    ["rbxassetid://93038040448121"] = {name = "Nurse Shark", prices = {["default"] = 2.1, ["Ride"] = 36.75, ["Neon"] = 4.25, ["Neon|Ride"] = 49.74, ["Neon|Fly|Ride"] = 59.06, ["Mega"] = 50.39, ["Mega|Ride"] = 82.64, ["Mega|Fly|Ride"] = 239.92}},
    ["rbxassetid://13936750528"] = {name = "River", prices = {["default"] = 5.18}},
    ["rbxassetid://103142927308458"] = {name = "Black-Footed Ferret", prices = {["default"] = 2.1, ["Fly"] = 42.37, ["Ride"] = 39.38, ["Fly|Ride"] = 262.47, ["Neon"] = 3.94, ["Neon|Ride"] = 28.44, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 31.5, ["Mega|Ride"] = 68.25, ["Mega|Fly|Ride"] = 253.24}},
    ["rbxassetid://3199974219"] = {name = "Pet Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13803784751"] = {name = "Happy Clam", prices = {["default"] = 105.91, ["Ride"] = 169.44, ["Fly|Ride"] = 289.56, ["Neon"] = 479, ["Neon|Ride"] = 512.52, ["Neon|Fly|Ride"] = 472.49, ["Mega|Ride"] = 2835.75, ["Mega|Fly|Ride"] = 2539.26}},
    ["rbxassetid://13665210525"] = {name = "Warthog", prices = {["default"] = 3.93, ["Ride"] = 196.88, ["Neon"] = 11.82, ["Neon|Ride"] = 31.77, ["Mega"] = 110.25, ["Mega|Ride"] = 144.03, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://18515939072"] = {name = "Black Marlin", prices = {["default"] = 2.1, ["Fly"] = 211.79, ["Neon"] = 4.64, ["Neon|Fly"] = 18.38, ["Neon|Ride"] = 23.25, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 25.09, ["Mega|Ride"] = 98.89, ["Mega|Fly|Ride"] = 226.63}},
    ["rbxassetid://16075008092"] = {name = "Fanghorn Tortoise", prices = {["default"] = 2.63, ["Fly"] = 131.24, ["Ride"] = 31.16, ["Neon"] = 18.53, ["Neon|Ride"] = 57.2, ["Neon|Fly|Ride"] = 113.32, ["Mega"] = 351.58, ["Mega|Ride"] = 565.47, ["Mega|Fly|Ride"] = 572.91}},
    ["rbxassetid://8566684181"] = {name = "Giant Black Scarab", prices = {["default"] = 7.87, ["Fly"] = 75.18, ["Ride"] = 17.07, ["Fly|Ride"] = 36.02, ["Neon"] = 42.37, ["Neon|Ride"] = 115.35, ["Neon|Fly|Ride"] = 209.68, ["Mega"] = 169.44, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 402.4}},
    ["rbxassetid://118691035196137"] = {name = "Shiver Wolf", prices = {["default"] = 14.44, ["Ride"] = 51.19, ["Fly|Ride"] = 104.63, ["Neon"] = 117.56, ["Neon|Ride"] = 115.95, ["Neon|Fly|Ride"] = 295.43, ["Mega"] = 498.75, ["Mega|Ride"] = 441.89, ["Mega|Fly|Ride"] = 518.44}},
    ["rbxassetid://3743735223"] = {name = "Brown Bear", prices = {["default"] = 94.5, ["Fly"] = 204.73, ["Ride"] = 150.94, ["Fly|Ride"] = 205.75, ["Neon"] = 565.47, ["Neon|Ride"] = 445.59, ["Neon|Fly|Ride"] = 520.96, ["Mega|Fly|Ride"] = 2185.82}},
    ["rbxassetid://3934251801"] = {name = "Sloth", prices = {["default"] = 3.89, ["Fly"] = 24.19, ["Ride"] = 16.96, ["Fly|Ride"] = 42.37, ["Neon"] = 28.62, ["Neon|Ride"] = 27.41, ["Neon|Fly|Ride"] = 73, ["Mega|Ride"] = 328.69, ["Mega|Fly|Ride"] = 295.92}},
    ["rbxassetid://12139338880"] = {name = "Frogspawn", prices = {["default"] = 2.45, ["Ride"] = 19.69, ["Neon"] = 10.64, ["Neon|Ride"] = 38.99, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 132.86, ["Mega|Ride"] = 141.9, ["Mega|Fly|Ride"] = 227.07}},
    ["rbxassetid://8070926551"] = {name = "Snow Leopard", prices = {["default"] = 4.92, ["Fly"] = 211, ["Ride"] = 39.38, ["Fly|Ride"] = 87.67, ["Neon"] = 63.81, ["Neon|Ride"] = 78.75, ["Mega"] = 506.17, ["Mega|Ride"] = 446.25, ["Mega|Fly|Ride"] = 523.69}},
    ["rbxassetid://76712147705770"] = {name = "Tuxedo Cat", prices = {["default"] = 23.63, ["Ride"] = 67.71, ["Fly|Ride"] = 91.88, ["Neon"] = 152.25, ["Neon|Ride"] = 147, ["Neon|Fly|Ride"] = 317.68, ["Mega"] = 774.08, ["Mega|Ride"] = 742.88, ["Mega|Fly|Ride"] = 715.32}},
    ["rbxassetid://15685468962"] = {name = "Tasmanian Devil", prices = {["default"] = 13.13, ["Ride"] = 69.57, ["Neon"] = 105, ["Neon|Ride"] = 154.62, ["Mega"] = 409.77, ["Mega|Ride"] = 380.63, ["Mega|Fly|Ride"] = 704.17}},
    ["rbxassetid://123288277753363"] = {name = "Tri-horned Treehopper", prices = {["default"] = 157.5, ["Ride"] = 367.5, ["Fly|Ride"] = 459.38, ["Neon"] = 1412.59, ["Neon|Ride"] = 1050, ["Neon|Fly|Ride"] = 1270.69, ["Mega"] = 5648.2, ["Mega|Fly|Ride"] = 6353.43}},
    ["rbxassetid://6060987821"] = {name = "Yeti", prices = {["default"] = 23.08, ["Ride"] = 25.72, ["Fly|Ride"] = 81.38, ["Neon"] = 90.97, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 696.77, ["Mega|Ride"] = 697.25, ["Mega|Fly|Ride"] = 675.6}},
    ["rbxassetid://9549841158"] = {name = "Zebra", prices = {["default"] = 2.1, ["Fly"] = 18.31, ["Ride"] = 13.67, ["Fly|Ride"] = 35.78, ["Neon"] = 2.1, ["Neon|Ride"] = 13.13, ["Neon|Fly|Ride"] = 46.15, ["Mega"] = 13.11, ["Mega|Ride"] = 30.7, ["Mega|Fly|Ride"] = 98.44}},
    ["rbxassetid://13883282884"] = {name = "Hermit Crab", prices = {["default"] = 2.1, ["Ride"] = 52.41, ["Fly|Ride"] = 84.73, ["Neon"] = 7.87, ["Neon|Ride"] = 55.09, ["Neon|Fly|Ride"] = 211, ["Mega"] = 106.32, ["Mega|Ride"] = 210.51, ["Mega|Fly|Ride"] = 351.1}},
    ["rbxassetid://92626539723202"] = {name = "Sea Angel", prices = {["default"] = 2.1, ["Ride"] = 31.46, ["Fly|Ride"] = 157.5, ["Neon"] = 9.17, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 706.3, ["Mega"] = 43.32, ["Mega|Fly"] = 565.47, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 307.96}},
    ["rbxassetid://15848329383"] = {name = "Jellyfish", prices = {["default"] = 399.72, ["Fly"] = 576.81, ["Ride"] = 393.75, ["Fly|Ride"] = 432.54, ["Neon"] = 1553.43, ["Neon|Ride"] = 1341.65, ["Neon|Fly|Ride"] = 1482.37, ["Mega|Ride"] = 6353.43, ["Mega|Fly|Ride"] = 4114.69}},
    ["rbxassetid://5721843846"] = {name = "Sabertooth", prices = {["default"] = 2.1, ["Fly"] = 70.96, ["Ride"] = 12.94, ["Fly|Ride"] = 33.44, ["Neon"] = 19.26, ["Neon|Ride"] = 27.56, ["Neon|Fly|Ride"] = 70.96, ["Mega"] = 150.94, ["Mega|Ride"] = 181.47, ["Mega|Fly|Ride"] = 174.25}},
    ["rbxassetid://9475753090"] = {name = "Albatross", prices = {["default"] = 3.82, ["Fly"] = 11.81, ["Ride"] = 19.07, ["Fly|Ride"] = 36.75, ["Neon"] = 19.69, ["Neon|Fly"] = 39.23, ["Neon|Ride"] = 87.9, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 299.69, ["Mega|Fly"] = 320.25, ["Mega|Ride"] = 706.3, ["Mega|Fly|Ride"] = 332.51}},
    ["rbxassetid://96894173636082"] = {name = "Clementine Owl", prices = {["default"] = 3.94, ["Fly"] = 70.96, ["Ride"] = 24.36, ["Fly|Ride"] = 70.26, ["Neon"] = 11.82, ["Neon|Fly"] = 70.96, ["Neon|Ride"] = 41.31, ["Neon|Fly|Ride"] = 104.85, ["Mega"] = 72.19, ["Mega|Fly"] = 141.9, ["Mega|Ride"] = 138.44, ["Mega|Fly|Ride"] = 261.82}},
    ["rbxassetid://10318105683"] = {name = "Orange Butterfly", prices = {["default"] = 38.59, ["Fly"] = 94.5, ["Ride"] = 52.5, ["Fly|Ride"] = 104.89, ["Neon"] = 118.13, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 453.22, ["Mega|Ride"] = 845.01, ["Mega|Fly|Ride"] = 606.38}},
    ["rbxassetid://15937689999"] = {name = "Rattlesnake", prices = {["default"] = 2.1, ["Ride"] = 13.13, ["Fly|Ride"] = 60.37, ["Neon"] = 12.7, ["Neon|Fly|Ride"] = 210, ["Mega"] = 112.23, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 226.63, ["Mega|Fly|Ride"] = 338.87}},
    ["rbxassetid://10971808447"] = {name = "Evil Basilisk", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 20.77, ["Fly|Ride"] = 50.85, ["Neon"] = 177.92, ["Neon|Ride"] = 52.5, ["Mega"] = 706.3, ["Mega|Ride"] = 279.57, ["Mega|Fly|Ride"] = 780.94}},
    ["rbxassetid://99104623628550"] = {name = "Snorgle", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 26.25, ["Neon"] = 4.24, ["Neon|Ride"] = 41.64, ["Neon|Fly|Ride"] = 157.46, ["Mega"] = 27.57, ["Mega|Ride"] = 70.88, ["Mega|Fly|Ride"] = 139.96}},
    ["rbxassetid://136705425555561"] = {name = "Emperor Shrimp", prices = {["default"] = 7.88, ["Neon"] = 239.92}},
    ["rbxassetid://14398819258"] = {name = "Longhorn Cow", prices = {["default"] = 7.87, ["Ride"] = 100.61, ["Fly|Ride"] = 127.09, ["Neon"] = 65.63, ["Neon|Ride"] = 142.58, ["Mega"] = 343.83, ["Mega|Ride"] = 566.3, ["Mega|Fly|Ride"] = 565.47}},
    ["rbxassetid://4708551284"] = {name = "Koala", prices = {["default"] = 7.87, ["Fly"] = 39.24, ["Ride"] = 20.51, ["Fly|Ride"] = 48.72, ["Neon"] = 32.82, ["Neon|Fly"] = 49.8, ["Neon|Ride"] = 42.37, ["Neon|Fly|Ride"] = 98.17, ["Mega"] = 328.28, ["Mega|Ride"] = 317.69, ["Mega|Fly|Ride"] = 282.75}},
    ["rbxassetid://4115249264"] = {name = "Zombie Buffalo", prices = {["default"] = 154.88, ["Fly"] = 353.69, ["Ride"] = 183.75, ["Fly|Ride"] = 192.57, ["Neon"] = 565.47, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 788.9, ["Mega|Fly|Ride"] = 3018.74}},
    ["rbxassetid://8939633862"] = {name = "Salamander", prices = {["default"] = 2.1, ["Fly"] = 32.84, ["Ride"] = 15.81, ["Fly|Ride"] = 57.17, ["Neon"] = 17.05, ["Neon|Ride"] = 40.37, ["Neon|Fly|Ride"] = 135.85, ["Mega"] = 220.5, ["Mega|Ride"] = 343.71, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://7734902431"] = {name = "Halloween White Mummy Cat", prices = {["default"] = 2.1, ["Fly"] = 45.94, ["Ride"] = 19.69, ["Neon"] = 12.74, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 203.25, ["Mega"] = 144.38, ["Mega|Fly"] = 262.63, ["Mega|Ride"] = 254.9, ["Mega|Fly|Ride"] = 410.82}},
    ["rbxassetid://115869632070663"] = {name = "Snowball Pug", prices = {["default"] = 33.64, ["Ride"] = 105, ["Fly|Ride"] = 278.25, ["Neon"] = 103.59, ["Neon|Ride"] = 141.91, ["Neon|Fly|Ride"] = 317.63, ["Mega"] = 266.44, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 458.73}},
    ["rbxassetid://8077189379"] = {name = "Husky", prices = {["default"] = 35.43, ["Fly"] = 127.09, ["Ride"] = 65.58, ["Fly|Ride"] = 154.6, ["Neon"] = 210, ["Neon|Ride"] = 283.5, ["Neon|Fly|Ride"] = 457.46, ["Mega|Ride"] = 1083.27, ["Mega|Fly|Ride"] = 1057.87}},
    ["rbxassetid://98003529163435"] = {name = "Maine Coon", prices = {["default"] = 14.3, ["Fly"] = 61.6, ["Ride"] = 45.94, ["Fly|Ride"] = 105, ["Neon"] = 45, ["Neon|Ride"] = 103.4, ["Neon|Fly|Ride"] = 229.69, ["Mega"] = 164.06, ["Mega|Fly"] = 471.22, ["Mega|Ride"] = 195.24, ["Mega|Fly|Ride"] = 341.3}},
    ["rbxassetid://12488273089"] = {name = "Yellow-lipped Sea Krait", prices = {["default"] = 2.1, ["Fly"] = 26.18, ["Ride"] = 15.75, ["Fly|Ride"] = 59.07, ["Neon"] = 11.08, ["Neon|Ride"] = 28.61, ["Mega"] = 126, ["Mega|Ride"] = 127.09, ["Mega|Fly|Ride"] = 251.99}},
    ["rbxassetid://96760582519875"] = {name = "Cozy Mistletroll", prices = {["default"] = 5.25, ["Fly"] = 57.2, ["Ride"] = 56.39, ["Fly|Ride"] = 69.9, ["Neon"] = 42, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 321.07, ["Mega"] = 163.17, ["Mega|Fly"] = 420, ["Mega|Ride"] = 180.03, ["Mega|Fly|Ride"] = 330.26}},
    ["rbxassetid://85229142142232"] = {name = "Bunny Swirl", prices = {["default"] = 52.5, ["Ride"] = 80.05, ["Fly|Ride"] = 210, ["Neon"] = 131.25, ["Neon|Ride"] = 189, ["Neon|Fly|Ride"] = 310.42, ["Mega"] = 433.13, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 479.07}},
    ["rbxassetid://121192022038625"] = {name = "Stygian Owl", prices = {["default"] = 2.1, ["Fly"] = 92.14, ["Neon"] = 5.25, ["Neon|Fly"] = 183.75, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 236.25, ["Mega"] = 37.16, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 280.88}},
    ["rbxassetid://83732262844708"] = {name = "Pain au Chat", prices = {["default"] = 2.63, ["Fly|Ride"] = 70.96, ["Neon"] = 32.82, ["Neon|Ride"] = 550.65, ["Neon|Fly|Ride"] = 282.75, ["Mega"] = 203.44, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 422.51}},
    ["rbxassetid://12792506715"] = {name = "Goose", prices = {["default"] = 1050, ["Fly"] = 2117.82, ["Ride"] = 1144.77, ["Fly|Ride"] = 1299.3, ["Neon"] = 3247.67, ["Neon|Fly|Ride"] = 3248.34, ["Mega|Fly|Ride"] = 12225.4}},
    ["rbxassetid://12779257292"] = {name = "Pudding Cat", prices = {["default"] = 17.07, ["Ride"] = 65.62, ["Fly|Ride"] = 203.39, ["Neon"] = 52.5, ["Neon|Ride"] = 158.86, ["Neon|Fly|Ride"] = 341.25, ["Mega"] = 380.63, ["Mega|Ride"] = 389.69, ["Mega|Fly|Ride"] = 438.38}},
    ["rbxassetid://83376259738301"] = {name = "Mrs. Whiskerpips", prices = {["default"] = 3.21, ["Ride"] = 24.14, ["Fly|Ride"] = 68.08, ["Neon"] = 10.5, ["Neon|Ride"] = 40.25, ["Neon|Fly|Ride"] = 82.69, ["Mega"] = 59.85, ["Mega|Ride"] = 87.28, ["Mega|Fly|Ride"] = 156.19}},
    ["rbxassetid://110894046614323"] = {name = "Partridge", prices = {["default"] = 13.12, ["Ride"] = 108.46, ["Neon"] = 89.56, ["Neon|Ride"] = 127.09, ["Mega|Ride"] = 317.77, ["Mega|Fly|Ride"] = 338.87}},
    ["rbxassetid://114034119324343"] = {name = "Muskrat", prices = {["default"] = 2.1, ["Fly"] = 30, ["Ride"] = 24.36, ["Fly|Ride"] = 423.57, ["Neon"] = 2.1, ["Neon|Ride"] = 27.56, ["Mega"] = 13.13, ["Mega|Ride"] = 34.13, ["Mega|Fly|Ride"] = 127.09}},
    ["rbxassetid://15547904644"] = {name = "Harp Seal", prices = {["default"] = 76.13, ["Ride"] = 131.25, ["Fly|Ride"] = 217.38, ["Neon"] = 288.75, ["Neon|Ride"] = 325.77, ["Neon|Fly|Ride"] = 635.36, ["Mega"] = 1181.25, ["Mega|Ride"] = 892.49, ["Mega|Fly|Ride"] = 945}},
    ["rbxassetid://14978702254"] = {name = "Scarecrow Cat", prices = {["default"] = 5.25, ["Fly"] = 98.44, ["Ride"] = 16.02, ["Fly|Ride"] = 807.52, ["Neon"] = 14.17, ["Neon|Ride"] = 69.22, ["Mega"] = 196.97, ["Mega|Ride"] = 251.74, ["Mega|Fly|Ride"] = 406.88}},
    ["rbxassetid://95871612352029"] = {name = "Cold Cube", prices = {["default"] = 2.1, ["Ride"] = 28.23, ["Neon"] = 7.88, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 121.78, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 238.27}},
    ["rbxassetid://114456035353449"] = {name = "Bauble Buddies", prices = {["default"] = 26.25, ["Fly"] = 108.46, ["Ride"] = 45.94, ["Fly|Ride"] = 156.73, ["Neon"] = 101.85, ["Neon|Ride"] = 164.07, ["Neon|Fly|Ride"] = 346.5, ["Mega"] = 385.88, ["Mega|Ride"] = 408.28, ["Mega|Fly|Ride"] = 492.19}},
    ["rbxassetid://15383967605"] = {name = "Gingerbread Mouse", prices = {["default"] = 13.13, ["Fly"] = 170.63, ["Ride"] = 26.55, ["Neon"] = 65.63, ["Neon|Fly"] = 179.82, ["Neon|Ride"] = 77.75, ["Neon|Fly|Ride"] = 315, ["Mega"] = 278.25, ["Mega|Ride"] = 316.32, ["Mega|Fly|Ride"] = 378.62}},
    ["rbxassetid://11767069383"] = {name = "Woolly Rhino", prices = {["default"] = 26.25, ["Neon"] = 160.13, ["Neon|Ride"] = 847.14, ["Neon|Fly|Ride"] = 902.35, ["Mega"] = 1452.94, ["Mega|Ride"] = 1322.58, ["Mega|Fly|Ride"] = 1766.27}},
    ["rbxassetid://95133623103638"] = {name = "Samoyed", prices = {["default"] = 3.94, ["Ride"] = 54.02, ["Neon"] = 9.18, ["Neon|Ride"] = 42.37, ["Neon|Fly|Ride"] = 167.21, ["Mega"] = 70.97, ["Mega|Ride"] = 127.32, ["Mega|Fly|Ride"] = 211.11}},
    ["rbxassetid://8071236757"] = {name = "St Bernard", prices = {["default"] = 8.49, ["Fly"] = 65.63, ["Ride"] = 22.74, ["Fly|Ride"] = 44.62, ["Neon"] = 52.96, ["Neon|Ride"] = 57.94, ["Neon|Fly|Ride"] = 63, ["Mega"] = 354.38, ["Mega|Ride"] = 353.69, ["Mega|Fly|Ride"] = 392.7}},
    ["rbxassetid://14276930615"] = {name = "Alley Cat", prices = {["default"] = 99.75, ["Ride"] = 137.82, ["Fly|Ride"] = 222.12, ["Neon"] = 543.38, ["Neon|Ride"] = 549.94, ["Neon|Fly|Ride"] = 525, ["Mega"] = 1978.05, ["Mega|Ride"] = 1836.16, ["Mega|Fly|Ride"] = 1824.38}},
    ["rbxassetid://6498256417"] = {name = "Dolphin", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 13.13, ["Fly|Ride"] = 61.43, ["Neon"] = 15.73, ["Neon|Fly"] = 42.37, ["Neon|Ride"] = 23.31, ["Neon|Fly|Ride"] = 70.96, ["Mega"] = 72.19, ["Mega|Ride"] = 84.68, ["Mega|Fly|Ride"] = 169.19}},
    ["rbxassetid://7734900468"] = {name = "Halloween White Skeleton Dog", prices = {["default"] = 4.25, ["Fly"] = 54.24, ["Ride"] = 18.9, ["Fly|Ride"] = 57.23, ["Neon"] = 23.12, ["Neon|Ride"] = 33.16, ["Neon|Fly|Ride"] = 84.73, ["Mega"] = 191.6, ["Mega|Ride"] = 147.92, ["Mega|Fly|Ride"] = 233.63}},
    ["rbxassetid://9982202041"] = {name = "Poodle", prices = {["default"] = 2.05, ["Fly"] = 12.74, ["Ride"] = 12.58, ["Fly|Ride"] = 46.15, ["Neon"] = 2.1, ["Neon|Fly"] = 19.27, ["Neon|Ride"] = 12.7, ["Neon|Fly|Ride"] = 35.57, ["Mega"] = 10.5, ["Mega|Fly"] = 113.32, ["Mega|Ride"] = 23.62, ["Mega|Fly|Ride"] = 73.5}},
    ["rbxassetid://73671766703168"] = {name = "Pilot Gull", prices = {["default"] = 2.1, ["Ride"] = 22.28, ["Neon"] = 2.61, ["Neon|Fly"] = 42.37, ["Neon|Ride"] = 40.39, ["Neon|Fly|Ride"] = 77.28, ["Mega"] = 16.77, ["Mega|Fly"] = 84.73, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 154.55}},
    ["rbxassetid://14146127209"] = {name = "Indian Leopard", prices = {["default"] = 2.1, ["Fly"] = 132.8, ["Ride"] = 42.37, ["Neon"] = 11.34, ["Neon|Ride"] = 64.32, ["Mega"] = 154.55, ["Mega|Ride"] = 134.7, ["Mega|Fly|Ride"] = 480.75}},
    ["rbxassetid://113558592714438"] = {name = "Seabed Creeper", prices = {["default"] = 31.49, ["Ride"] = 132.57, ["Fly|Ride"] = 141.9, ["Neon"] = 124.69, ["Neon|Ride"] = 635.36, ["Neon|Fly|Ride"] = 630, ["Mega"] = 354.38, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://4281674713"] = {name = "Bee", prices = {["default"] = 2.1, ["Fly"] = 11.79, ["Ride"] = 14.43, ["Fly|Ride"] = 35.44, ["Neon"] = 7.72, ["Neon|Fly"] = 21.19, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 54.76, ["Mega"] = 77.44, ["Mega|Fly"] = 240.39, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 150.82}},
    ["rbxassetid://5862774392"] = {name = "Bat", prices = {["default"] = 2.63, ["Fly"] = 15.84, ["Ride"] = 21.19, ["Fly|Ride"] = 59.07, ["Neon"] = 8.44, ["Neon|Fly"] = 51.19, ["Neon|Ride"] = 21.63, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 125.99, ["Mega|Fly"] = 169.44, ["Mega|Ride"] = 127.09, ["Mega|Fly|Ride"] = 141.38}},
    ["rbxassetid://18223359092"] = {name = "Birthday Butterfly 2024", prices = {["default"] = 2.1, ["Fly"] = 129.94, ["Ride"] = 28.61, ["Fly|Ride"] = 115.71, ["Neon"] = 8.44, ["Neon|Fly"] = 98.44, ["Neon|Ride"] = 31.28, ["Neon|Fly|Ride"] = 140.44, ["Mega"] = 103.82, ["Mega|Fly"] = 281.69, ["Mega|Ride"] = 73.27, ["Mega|Fly|Ride"] = 254.16}},
    ["rbxassetid://17822765706"] = {name = "Pink Betta Fish", prices = {["default"] = 9.19, ["Fly"] = 131.25, ["Ride"] = 19.03, ["Neon"] = 39.38, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 267.75, ["Mega"] = 182.15, ["Mega|Ride"] = 273, ["Mega|Fly|Ride"] = 452.12}},
    ["rbxassetid://14146174264"] = {name = "Rock Pigeon", prices = {["default"] = 3.52, ["Fly"] = 131.25, ["Neon"] = 65.63, ["Neon|Ride"] = 363.34, ["Mega"] = 154.55, ["Mega|Ride"] = 311.28, ["Mega|Fly|Ride"] = 706.3}},
    ["rbxassetid://11758575946"] = {name = "Water Moon Bear", prices = {["default"] = 2.63, ["Fly"] = 62.3, ["Ride"] = 16.21, ["Fly|Ride"] = 57.26, ["Neon"] = 19.07, ["Neon|Fly"] = 196.65, ["Neon|Ride"] = 32.7, ["Neon|Fly|Ride"] = 115.35, ["Mega"] = 127.09, ["Mega|Ride"] = 131.18, ["Mega|Fly|Ride"] = 364.88}},
    ["rbxassetid://6498256132"] = {name = "Seahorse", prices = {["default"] = 2.1, ["Fly"] = 18.38, ["Ride"] = 13.64, ["Fly|Ride"] = 38.06, ["Neon"] = 7.66, ["Neon|Fly"] = 62.3, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 115.35, ["Mega"] = 402.4, ["Mega|Ride"] = 211.32, ["Mega|Fly|Ride"] = 152.25}},
    ["rbxassetid://13664973582"] = {name = "Many Mackerel", prices = {["default"] = 168, ["Fly"] = 230.73, ["Ride"] = 239.32, ["Fly|Ride"] = 307.97, ["Neon"] = 884.66, ["Neon|Ride"] = 1113, ["Neon|Fly|Ride"] = 787.5, ["Mega"] = 4235.63, ["Mega|Fly|Ride"] = 3149.99}},
    ["rbxassetid://114806716799554"] = {name = "Ringmaster Gibbon", prices = {["default"] = 5.25, ["Ride"] = 61.76, ["Neon"] = 23.08, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 105, ["Mega|Ride"] = 431.37, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://14360917588"] = {name = "Magma Moose", prices = {["default"] = 2.1, ["Ride"] = 16.96, ["Fly|Ride"] = 68.98, ["Neon"] = 11.66, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 105, ["Mega"] = 268.98, ["Mega|Fly"] = 368.51, ["Mega|Ride"] = 194.52, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://18957942216"] = {name = "Starhopper", prices = {["default"] = 2.63, ["Fly|Ride"] = 141.9, ["Neon"] = 10.56, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 620.53, ["Mega"] = 394.42, ["Mega|Fly"] = 183.75, ["Mega|Ride"] = 190.61, ["Mega|Fly|Ride"] = 954.85}},
    ["rbxassetid://3181727071"] = {name = "Puma", prices = {["default"] = 2.1, ["Fly"] = 10.61, ["Ride"] = 15.73, ["Fly|Ride"] = 30.19, ["Neon"] = 2.1, ["Neon|Fly"] = 27.33, ["Neon|Ride"] = 13.13, ["Neon|Fly|Ride"] = 27.01, ["Mega"] = 13.13, ["Mega|Fly"] = 84.73, ["Mega|Ride"] = 25.99, ["Mega|Fly|Ride"] = 95.55}},
    ["rbxassetid://4841039508"] = {name = "Rock", prices = {["default"] = 2.1, ["Fly"] = 48.07, ["Ride"] = 26.55, ["Fly|Ride"] = 76.26, ["Neon"] = 6.57, ["Neon|Ride"] = 28.61, ["Neon|Fly|Ride"] = 73.56, ["Mega"] = 72.19, ["Mega|Ride"] = 85.32, ["Mega|Fly|Ride"] = 147}},
    ["rbxassetid://94235745630523"] = {name = "Rainbow Trout", prices = {["default"] = 2.1, ["Ride"] = 52.5, ["Neon"] = 12.48, ["Neon|Ride"] = 282.75, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 52.5, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://4440867249"] = {name = "Llama", prices = {["default"] = 53.38, ["Fly"] = 85.2, ["Ride"] = 79.44, ["Fly|Ride"] = 150.73, ["Neon|Ride"] = 409.81, ["Neon|Fly|Ride"] = 328.13, ["Mega|Ride"] = 3531.45, ["Mega|Fly|Ride"] = 1535.1}},
    ["rbxassetid://11571113805"] = {name = "Bloodhound", prices = {["default"] = 3.94, ["Ride"] = 21.19, ["Fly|Ride"] = 57.75, ["Neon"] = 16.96, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 141.9, ["Mega"] = 126.24, ["Mega|Ride"] = 207.61, ["Mega|Fly|Ride"] = 282.75}},
    ["rbxassetid://78423968285099"] = {name = "Wren", prices = {["default"] = 2.1, ["Ride"] = 99.56, ["Fly|Ride"] = 141.9, ["Neon"] = 9.19, ["Neon|Fly|Ride"] = 517.88, ["Mega"] = 87.9, ["Mega|Ride"] = 126, ["Mega|Fly|Ride"] = 381.22}},
    ["rbxassetid://110871792705214"] = {name = "Burger Bear", prices = {["default"] = 49.88, ["Fly"] = 127.09, ["Ride"] = 91.88, ["Fly|Ride"] = 157.5, ["Neon"] = 129.94, ["Neon|Ride"] = 189.7, ["Neon|Fly|Ride"] = 282.75, ["Mega"] = 452.82, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 514.5}},
    ["rbxassetid://3181727637"] = {name = "Fennec Fox", prices = {["default"] = 2.1, ["Fly"] = 12.75, ["Ride"] = 12.11, ["Fly|Ride"] = 30.19, ["Neon"] = 2.1, ["Neon|Fly"] = 11.66, ["Neon|Ride"] = 15.9, ["Neon|Fly|Ride"] = 35.44, ["Mega"] = 13.13, ["Mega|Fly"] = 43.24, ["Mega|Ride"] = 24.94, ["Mega|Fly|Ride"] = 78.35}},
    ["rbxassetid://115530716039589"] = {name = "Milk Choccybunny", prices = {["default"] = 2.1, ["Ride"] = 18.98, ["Neon"] = 2.24, ["Neon|Ride"] = 28.49, ["Neon|Fly|Ride"] = 169.44, ["Mega"] = 19.69, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 57.2, ["Mega|Fly|Ride"] = 162.43}},
    ["rbxassetid://83001092186817"] = {name = "White Choccybunny", prices = {["default"] = 2.1, ["Ride"] = 36.02, ["Neon"] = 3.84, ["Neon|Ride"] = 46.15, ["Neon|Fly|Ride"] = 139.79, ["Mega"] = 41.45, ["Mega|Ride"] = 98.44, ["Mega|Fly|Ride"] = 282.75}},
    ["rbxassetid://103795616446776"] = {name = "Waffle Wyrm", prices = {["default"] = 4.93, ["Ride"] = 36.75, ["Fly|Ride"] = 124.97, ["Neon"] = 10.5, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 56.37, ["Neon|Fly|Ride"] = 139.22, ["Mega"] = 72.22, ["Mega|Fly"] = 154.62, ["Mega|Ride"] = 115.39, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://9982358951"] = {name = "Orangutan", prices = {["default"] = 2.1, ["Fly"] = 15.9, ["Ride"] = 15.75, ["Fly|Ride"] = 30.19, ["Neon"] = 2.1, ["Neon|Fly"] = 15.84, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 13.13, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 35.44, ["Mega|Fly|Ride"] = 72.19}},
    ["rbxassetid://129021417712364"] = {name = "Kage Crow", prices = {["default"] = 11.32, ["Fly"] = 42.37, ["Ride"] = 42.03, ["Fly|Ride"] = 65.63, ["Neon"] = 34.85, ["Neon|Fly"] = 184.56, ["Neon|Ride"] = 183.74, ["Neon|Fly|Ride"] = 271.09, ["Mega"] = 378, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://4849941238"] = {name = "Hedgehog", prices = {["default"] = 2231.25, ["Ride"] = 2492.44, ["Fly|Ride"] = 2493.74, ["Neon|Ride"] = 7412.33, ["Neon|Fly|Ride"] = 7612.04}},
    ["rbxassetid://4800190144"] = {name = "Ginger Cat", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 17.07, ["Fly|Ride"] = 38.14, ["Neon"] = 4.87, ["Neon|Fly"] = 33.91, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 42.37, ["Mega"] = 45.94, ["Mega|Ride"] = 77.44, ["Mega|Fly|Ride"] = 144.1}},
    ["rbxassetid://18119333909"] = {name = "Rodeo Bull", prices = {["default"] = 2.1, ["Ride"] = 70.96, ["Neon"] = 2.99, ["Neon|Ride"] = 70.7, ["Neon|Fly|Ride"] = 246.84, ["Mega"] = 50.76, ["Mega|Ride"] = 328.13, ["Mega|Fly|Ride"] = 635.36}},
    ["rbxassetid://11837080223"] = {name = "Highland Cow", prices = {["default"] = 21.08, ["Ride"] = 23.94, ["Fly|Ride"] = 82.31, ["Neon"] = 56.74, ["Neon|Ride"] = 113.32, ["Mega"] = 430.99, ["Mega|Ride"] = 403.69, ["Mega|Fly|Ride"] = 558.06}},
    ["rbxassetid://14398816006"] = {name = "Rooster", prices = {["default"] = 45.54, ["Ride"] = 60.37, ["Fly|Ride"] = 133.44, ["Neon"] = 108.47, ["Neon|Fly|Ride"] = 422.51, ["Mega"] = 1077.23, ["Mega|Ride"] = 543.38, ["Mega|Fly|Ride"] = 773.01}},
    ["rbxassetid://3409444089"] = {name = "Hyena", prices = {["default"] = 127.32, ["Fly"] = 282.75, ["Ride"] = 140.04, ["Fly|Ride"] = 214.28, ["Neon"] = 525, ["Neon|Ride"] = 577.5, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 6353.43, ["Mega|Ride"] = 4023.85, ["Mega|Fly|Ride"] = 4049.27}},
    ["rbxassetid://127067345833475"] = {name = "Hummingbird", prices = {["default"] = 3.92, ["Ride"] = 21.09, ["Fly|Ride"] = 48.54, ["Neon"] = 9.85, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 706.13, ["Mega|Ride"] = 141.75, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://130497948875084"] = {name = "Marabou Stork", prices = {["default"] = 2.1, ["Ride"] = 21.21, ["Neon"] = 6.34, ["Neon|Ride"] = 46.15, ["Mega"] = 97.22, ["Mega|Ride"] = 249.14, ["Mega|Fly|Ride"] = 281.69}},
    ["rbxassetid://127017727552531"] = {name = "Angus Calf", prices = {["default"] = 2.1, ["Fly"] = 92.3, ["Ride"] = 32.79, ["Neon"] = 6.13, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 57.2, ["Mega"] = 54.87, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 276.94}},
    ["rbxassetid://12779130089"] = {name = "Sprout Snail", prices = {["default"] = 10.5, ["Ride"] = 63, ["Neon"] = 325.1, ["Neon|Ride"] = 1553.43, ["Neon|Fly|Ride"] = 296.51, ["Mega"] = 367.5, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 444.29}},
    ["rbxassetid://117824155556510"] = {name = "Princess Mare", prices = {["default"] = 2.05, ["Ride"] = 19.69, ["Neon"] = 2.1, ["Neon|Ride"] = 42.37, ["Mega"] = 14.44, ["Mega|Ride"] = 114.58, ["Mega|Fly|Ride"] = 254.16}},
    ["rbxassetid://122766274014139"] = {name = "Gaelic Fae", prices = {["default"] = 72.19, ["Fly"] = 146.51, ["Ride"] = 105, ["Fly|Ride"] = 189, ["Neon"] = 236.15, ["Neon|Fly"] = 565.47, ["Neon|Ride"] = 240.39, ["Neon|Fly|Ride"] = 389.69, ["Mega"] = 1412.59, ["Mega|Ride"] = 1270.69, ["Mega|Fly|Ride"] = 1614.69}},
    ["rbxassetid://17255807019"] = {name = "Weevil", prices = {["default"] = 2.1, ["Ride"] = 32.29, ["Neon"] = 13.13, ["Neon|Ride"] = 154.56, ["Neon|Fly|Ride"] = 282.75, ["Mega"] = 77.28, ["Mega|Ride"] = 122.07, ["Mega|Fly|Ride"] = 226.63}},
    ["rbxassetid://3743720235"] = {name = "Capybara", prices = {["default"] = 29.39, ["Fly"] = 154.61, ["Ride"] = 52.49, ["Fly|Ride"] = 105, ["Neon"] = 195.38, ["Neon|Ride"] = 200.71, ["Neon|Fly|Ride"] = 312.39, ["Mega"] = 1575, ["Mega|Ride"] = 1230.63, ["Mega|Fly|Ride"] = 971.25}},
    ["rbxassetid://106815320234576"] = {name = "Ehecatl", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 38.41, ["Fly|Ride"] = 70.03, ["Neon"] = 3.61, ["Neon|Fly"] = 80.76, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 84.73, ["Mega"] = 31.48, ["Mega|Ride"] = 105.91, ["Mega|Fly|Ride"] = 284.17}},
    ["rbxassetid://110449571836616"] = {name = "Irish Setter", prices = {["default"] = 2.1, ["Ride"] = 2818.65, ["Neon"] = 13.11, ["Neon|Fly|Ride"] = 210.74, ["Mega"] = 65.63, ["Mega|Ride"] = 169.44, ["Mega|Fly|Ride"] = 331.02}},
    ["rbxassetid://93751644677101"] = {name = "Winter Doe", prices = {["default"] = 5.34, ["Ride"] = 27.69, ["Fly|Ride"] = 143.07, ["Neon"] = 30.39, ["Neon|Fly"] = 291.38, ["Neon|Ride"] = 60.37, ["Neon|Fly|Ride"] = 410.28, ["Mega"] = 141.9, ["Mega|Ride"] = 188.5, ["Mega|Fly|Ride"] = 301.88}},
    ["rbxassetid://90667836208550"] = {name = "Munchkin Cat", prices = {["default"] = 336, ["Ride"] = 378.05, ["Fly|Ride"] = 441.67, ["Neon"] = 833.44, ["Neon|Ride"] = 899.07, ["Neon|Fly|Ride"] = 984.38, ["Mega"] = 3514.82, ["Mega|Ride"] = 3219.57, ["Mega|Fly|Ride"] = 2812.69}},
    ["rbxassetid://3743734696"] = {name = "Rhino", prices = {["default"] = 30.19, ["Fly"] = 70.96, ["Ride"] = 32.82, ["Fly|Ride"] = 91.88, ["Neon"] = 131.25, ["Neon|Ride"] = 114.19, ["Neon|Fly|Ride"] = 211.32, ["Mega|Ride"] = 770.9, ["Mega|Fly|Ride"] = 677.72}},
    ["rbxassetid://7734928397"] = {name = "Halloween Blue Scorpion", prices = {["default"] = 2.1, ["Fly"] = 32.82, ["Ride"] = 15.73, ["Fly|Ride"] = 91.88, ["Neon"] = 4.61, ["Neon|Ride"] = 18.15, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 32.82, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 268.98}},
    ["rbxassetid://116859365721104"] = {name = "Shadow Dragon Ducky", prices = {["default"] = 6.25, ["Fly"] = 92.74, ["Ride"] = 28.88, ["Fly|Ride"] = 78.75, ["Neon"] = 28.59, ["Neon|Ride"] = 58.84, ["Neon|Fly|Ride"] = 169.24, ["Mega"] = 190.61, ["Mega|Fly"] = 656.25, ["Mega|Ride"] = 253.09, ["Mega|Fly|Ride"] = 329.11}},
    ["rbxassetid://6060991084"] = {name = "Musk Ox", prices = {["default"] = 7.88, ["Ride"] = 20.98, ["Fly|Ride"] = 52.5, ["Neon"] = 42.37, ["Neon|Ride"] = 39.22, ["Neon|Fly|Ride"] = 156.19, ["Mega|Ride"] = 461.34, ["Mega|Fly|Ride"] = 387.57}},
    ["rbxassetid://119284351481681"] = {name = "Violet Friend", prices = {["default"] = 2.63, ["Fly|Ride"] = 282.75, ["Neon"] = 12.85, ["Neon|Ride"] = 84.73, ["Mega"] = 56.97, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 580.3}},
    ["rbxassetid://10971808356"] = {name = "Basilisk", prices = {["default"] = 2.1, ["Fly"] = 86.63, ["Ride"] = 14.2, ["Fly|Ride"] = 78.75, ["Neon"] = 11.63, ["Neon|Ride"] = 76.94, ["Mega"] = 154.19, ["Mega|Ride"] = 343.71, ["Mega|Fly|Ride"] = 385.23}},
    ["rbxassetid://3744706727"] = {name = "Platypus", prices = {["default"] = 85.32, ["Ride"] = 101.07, ["Fly|Ride"] = 138.45, ["Neon|Ride"] = 496.52, ["Neon|Fly|Ride"] = 622.27, ["Mega|Ride"] = 2306.69, ["Mega|Fly|Ride"] = 2099.99}},
    ["rbxassetid://12480556316"] = {name = "Black Macaque", prices = {["default"] = 33.1, ["Ride"] = 85.32, ["Neon"] = 140.44, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 196.88, ["Mega|Ride"] = 603.75, ["Mega|Fly|Ride"] = 663.95}},
    ["rbxassetid://4849941000"] = {name = "Dalmatian", prices = {["default"] = 1811.25, ["Fly"] = 2096.42, ["Ride"] = 1836.19, ["Fly|Ride"] = 1886.07, ["Neon"] = 12706.84, ["Neon|Fly|Ride"] = 6389.52, ["Mega|Fly|Ride"] = 21837.31}},
    ["rbxassetid://139319822015938"] = {name = "Sea Skeleton Panda", prices = {["default"] = 2.1, ["Fly"] = 65625, ["Ride"] = 21.78, ["Fly|Ride"] = 155.93, ["Neon"] = 6.56, ["Neon|Ride"] = 52.49, ["Neon|Fly|Ride"] = 218.14, ["Mega"] = 42.37, ["Mega|Fly"] = 786.19, ["Mega|Ride"] = 86.51, ["Mega|Fly|Ride"] = 408.19}},
    ["rbxassetid://104838807480936"] = {name = "Winter Fawn", prices = {["default"] = 3.93, ["Ride"] = 35.17, ["Neon"] = 15.75, ["Neon|Ride"] = 84.66, ["Neon|Fly|Ride"] = 282.75, ["Mega"] = 111.56, ["Mega|Ride"] = 181.13, ["Mega|Fly|Ride"] = 321.57}},
    ["rbxassetid://100705885132301"] = {name = "Cabbit", prices = {["default"] = 945, ["Fly"] = 1341.65, ["Ride"] = 950.25, ["Fly|Ride"] = 1050, ["Neon"] = 4077.84, ["Neon|Ride"] = 3445.19, ["Neon|Fly|Ride"] = 2625, ["Mega"] = 15378.62, ["Mega|Ride"] = 16034.99, ["Mega|Fly|Ride"] = 12206.25}},
    ["rbxassetid://12480406935"] = {name = "Binturong", prices = {["default"] = 32.43, ["Neon"] = 141.75, ["Neon|Fly|Ride"] = 337.63, ["Mega"] = 763.88, ["Mega|Ride"] = 613.12, ["Mega|Fly|Ride"] = 817.1}},
    ["rbxassetid://73245262062822"] = {name = "Prism Snake", prices = {["default"] = 2.1, ["Ride"] = 16.9, ["Neon"] = 12.5, ["Neon|Ride"] = 92.55, ["Neon|Fly|Ride"] = 177.63, ["Mega"] = 241.85, ["Mega|Ride"] = 210.06, ["Mega|Fly|Ride"] = 274.98}},
    ["rbxassetid://113717425344888"] = {name = "Magpie", prices = {["default"] = 2.1, ["Fly"] = 111.57, ["Neon"] = 2.1, ["Neon|Fly"] = 59.99, ["Neon|Ride"] = 39.38, ["Mega"] = 20.98, ["Mega|Ride"] = 56.13}},
    ["rbxassetid://10318105900"] = {name = "Purple Butterfly", prices = {["default"] = 73.84, ["Ride"] = 110.15, ["Neon"] = 963.62, ["Neon|Fly|Ride"] = 787.5, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 2357.14}},
    ["rbxassetid://95049698731940"] = {name = "Throwback Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15503941919"] = {name = "Arctic Hare", prices = {["default"] = 5.2, ["Neon"] = 14.05, ["Neon|Ride"] = 156.73, ["Mega"] = 131.52, ["Mega|Ride"] = 168, ["Mega|Fly|Ride"] = 461.34}},
    ["rbxassetid://10274421272"] = {name = "Royal Corgi", prices = {["default"] = 77.44, ["Fly|Ride"] = 210, ["Neon"] = 494.53, ["Neon|Ride"] = 461.37, ["Mega"] = 3017.44, ["Mega|Fly|Ride"] = 1975.93}},
    ["rbxassetid://13978968837"] = {name = "Bird of Paradise", prices = {["default"] = 4.88, ["Fly"] = 105, ["Ride"] = 52.5, ["Fly|Ride"] = 113.32, ["Neon"] = 27.2, ["Neon|Ride"] = 70.35, ["Mega"] = 210, ["Mega|Ride"] = 325.1, ["Mega|Fly|Ride"] = 400.22}},
    ["rbxassetid://3261465850"] = {name = "Pink Cat", prices = {["default"] = 200.66, ["Fly"] = 276.88, ["Ride"] = 223.13, ["Fly|Ride"] = 290.07, ["Neon|Ride"] = 989.04, ["Neon|Fly|Ride"] = 787.5, ["Mega|Fly|Ride"] = 2871.75}},
    ["rbxassetid://8969010905"] = {name = "Red Fox", prices = {["default"] = 4.76, ["Fly"] = 21.11, ["Ride"] = 15.83, ["Fly|Ride"] = 49.79, ["Neon"] = 20.77, ["Neon|Ride"] = 31.14, ["Neon|Fly|Ride"] = 104.85, ["Mega"] = 212.1, ["Mega|Ride"] = 247.8, ["Mega|Fly|Ride"] = 333.96}},
    ["rbxassetid://3181728128"] = {name = "Red Panda", prices = {["default"] = 2.1, ["Fly"] = 18.96, ["Ride"] = 15.9, ["Fly|Ride"] = 31.78, ["Neon"] = 3.93, ["Neon|Fly"] = 25.43, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 42.37, ["Mega"] = 36.92, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 98.44}},
    ["rbxassetid://13077769577"] = {name = "Pelican", prices = {["default"] = 918.08, ["Fly"] = 1058.92, ["Ride"] = 980.56, ["Fly|Ride"] = 1170.7, ["Neon|Fly|Ride"] = 7574.44, ["Mega"] = 19222.7, ["Mega|Fly|Ride"] = 26142.73}},
    ["rbxassetid://115281603518501"] = {name = "DJ Snooze", prices = {["default"] = 3.93, ["Fly"] = 980.19, ["Ride"] = 53.82, ["Neon"] = 20.14, ["Neon|Ride"] = 92.29, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 105, ["Mega|Ride"] = 167.88, ["Mega|Fly|Ride"] = 874.13}},
    ["rbxassetid://111847888001946"] = {name = "Choco Penguin", prices = {["default"] = 5.96, ["Fly"] = 38.07, ["Ride"] = 37.08, ["Fly|Ride"] = 65.63, ["Neon"] = 21.72, ["Neon|Fly"] = 113.32, ["Neon|Ride"] = 49.79, ["Neon|Fly|Ride"] = 116.82, ["Mega"] = 110.62, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 242.82}},
    ["rbxassetid://4621220487"] = {name = "Panda", prices = {["default"] = 25.67, ["Fly"] = 30.86, ["Ride"] = 35.44, ["Fly|Ride"] = 65.51, ["Neon|Ride"] = 154.69, ["Neon|Fly|Ride"] = 164.07, ["Mega|Fly|Ride"] = 677.25}},
    ["rbxassetid://12917347184"] = {name = "Flower Power Duckling", prices = {["default"] = 11.82, ["Fly"] = 79.44, ["Ride"] = 26.25, ["Fly|Ride"] = 68.25, ["Neon"] = 54.48, ["Neon|Ride"] = 105.91, ["Neon|Fly|Ride"] = 107.63, ["Mega"] = 236.25, ["Mega|Ride"] = 282.75, ["Mega|Fly|Ride"] = 396.04}},
    ["rbxassetid://93775555430694"] = {name = "Pumpkin Friend", prices = {["default"] = 19.67, ["Ride"] = 70.49, ["Fly|Ride"] = 509.24, ["Neon"] = 78.73, ["Neon|Ride"] = 141.9, ["Neon|Fly|Ride"] = 141.9, ["Mega"] = 338.63, ["Mega|Ride"] = 357.56, ["Mega|Fly|Ride"] = 528.41}},
    ["rbxassetid://83317902236850"] = {name = "Kakapo", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 98.44, ["Fly|Ride"] = 154.6, ["Neon"] = 2.63, ["Neon|Ride"] = 82.69, ["Neon|Fly|Ride"] = 127.09, ["Mega"] = 13.13, ["Mega|Fly"] = 127.09, ["Mega|Ride"] = 109.31, ["Mega|Fly|Ride"] = 186.38}},
    ["rbxassetid://5862774043"] = {name = "Ghost Bunny", prices = {["default"] = 22.88, ["Fly"] = 47.25, ["Ride"] = 39.38, ["Fly|Ride"] = 82.13, ["Neon"] = 213.41, ["Neon|Fly"] = 307.97, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 223.13, ["Mega"] = 3388.51, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 847.14}},
    ["rbxassetid://10639131895"] = {name = "Spider Crab", prices = {["default"] = 2.1, ["Fly"] = 748.72, ["Ride"] = 15.74, ["Fly|Ride"] = 112.88, ["Neon"] = 39.32, ["Neon|Ride"] = 96.38, ["Mega"] = 656.25, ["Mega|Fly|Ride"] = 494.53}},
    ["rbxassetid://10193736072"] = {name = "Red Crowned Crane", prices = {["default"] = 2.1, ["Fly"] = 36.02, ["Ride"] = 18.38, ["Fly|Ride"] = 68.08, ["Neon"] = 39.23, ["Neon|Ride"] = 64.32, ["Mega"] = 847.14, ["Mega|Ride"] = 189.56, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://13804047294"] = {name = "Arctic Tern", prices = {["default"] = 2.1, ["Ride"] = 61.69, ["Neon"] = 45.5, ["Neon|Ride"] = 78.75, ["Mega"] = 262.5, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://14883937353"] = {name = "Ghost Dog", prices = {["default"] = 17.07, ["Fly"] = 262.49, ["Ride"] = 52.96, ["Fly|Ride"] = 529.47, ["Neon"] = 91.88, ["Neon|Ride"] = 98.44, ["Neon|Fly|Ride"] = 190.26, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 529.19}},
    ["rbxassetid://103241919688695"] = {name = "2025 Birthday Butterfly", prices = {["default"] = 4.34, ["Fly"] = 65.63, ["Neon"] = 8.87, ["Neon|Ride"] = 78.75, ["Mega"] = 38.59}},
    ["rbxassetid://86594144838863"] = {name = "Tree Frog", prices = {["default"] = 2.1, ["Ride"] = 27.56, ["Neon"] = 2.1, ["Neon|Ride"] = 113.05, ["Neon|Fly|Ride"] = 205.44, ["Mega"] = 11.8, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 274.98}},
    ["rbxassetid://99048375832409"] = {name = "Shih Tzu", prices = {["default"] = 2.1, ["Fly"] = 23.08, ["Ride"] = 39.38, ["Fly|Ride"] = 138.43, ["Neon"] = 2.1, ["Neon|Ride"] = 25.39, ["Mega"] = 11.82, ["Mega|Ride"] = 28.01, ["Mega|Fly|Ride"] = 106.92}},
    ["rbxassetid://6998403122"] = {name = "Kirin", prices = {["default"] = 2.1, ["Fly"] = 27.26, ["Ride"] = 15.9, ["Fly|Ride"] = 42.37, ["Neon"] = 4.09, ["Neon|Fly"] = 141.9, ["Neon|Ride"] = 28.41, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 39.04, ["Mega|Fly"] = 46.15, ["Mega|Ride"] = 104.85, ["Mega|Fly|Ride"] = 108.02}},
    ["rbxassetid://15930472964"] = {name = "Gila Monster", prices = {["default"] = 2.1, ["Ride"] = 17.33, ["Fly|Ride"] = 5190.27, ["Neon"] = 22.74, ["Neon|Ride"] = 70.96, ["Mega"] = 138.66, ["Mega|Ride"] = 437.07}},
    ["rbxassetid://5721843144"] = {name = "Dilophosaurus", prices = {["default"] = 2.1, ["Fly"] = 17.33, ["Ride"] = 14.44, ["Fly|Ride"] = 49.79, ["Neon"] = 5.24, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 84.41, ["Mega"] = 157.5, ["Mega|Ride"] = 141.75, ["Mega|Fly|Ride"] = 156.73}},
    ["rbxassetid://109520235810036"] = {name = "Mini Schnauzer", prices = {["default"] = 64.31, ["Ride"] = 118.11, ["Fly|Ride"] = 394.02, ["Neon"] = 171.53, ["Neon|Fly|Ride"] = 301.88, ["Mega"] = 940.32, ["Mega|Ride"] = 656.25, ["Mega|Fly|Ride"] = 852.77}},
    ["rbxassetid://3181728229"] = {name = "Snow Cat", prices = {["default"] = 2.1, ["Fly"] = 23.59, ["Ride"] = 12.72, ["Fly|Ride"] = 46.44, ["Neon"] = 3.73, ["Neon|Fly"] = 15.9, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 48.54, ["Mega"] = 15.9, ["Mega|Ride"] = 31.78, ["Mega|Fly|Ride"] = 78.75}},
    ["rbxassetid://4506925747"] = {name = "Wolf", prices = {["default"] = 3.93, ["Fly"] = 30.73, ["Ride"] = 30.72, ["Fly|Ride"] = 62.48, ["Neon"] = 38.07, ["Neon|Fly"] = 59.07, ["Neon|Ride"] = 42.37, ["Neon|Fly|Ride"] = 85.32, ["Mega"] = 249.38, ["Mega|Ride"] = 249.25, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://5862774473"] = {name = "Albino Bat", prices = {["default"] = 9.17, ["Fly"] = 33.29, ["Ride"] = 22.32, ["Fly|Ride"] = 69.9, ["Neon"] = 67.78, ["Neon|Ride"] = 45.36, ["Neon|Fly|Ride"] = 105, ["Mega"] = 385.23, ["Mega|Ride"] = 419.34, ["Mega|Fly|Ride"] = 347.82}},
    ["rbxassetid://14978701751"] = {name = "Scarecrow", prices = {["default"] = 2.1, ["Fly"] = 140.38, ["Ride"] = 39.38, ["Neon"] = 11.82, ["Neon|Ride"] = 66.72, ["Mega"] = 185.07, ["Mega|Ride"] = 183.04}},
    ["rbxassetid://10235589000"] = {name = "Corgi", prices = {["default"] = 2.1, ["Fly"] = 23.08, ["Ride"] = 15.74, ["Fly|Ride"] = 39.35, ["Neon"] = 3.94, ["Neon|Fly"] = 60.9, ["Neon|Ride"] = 17.82, ["Neon|Fly|Ride"] = 42.37, ["Mega"] = 26.23, ["Mega|Fly"] = 86.63, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://103710623311342"] = {name = "Ghost Chick", prices = {["default"] = 2.56, ["Ride"] = 18.2, ["Fly|Ride"] = 93.01, ["Neon"] = 11.63, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 211.79, ["Mega"] = 82.62, ["Mega|Fly"] = 735, ["Mega|Ride"] = 108.43, ["Mega|Fly|Ride"] = 211.79}},
    ["rbxassetid://4440866423"] = {name = "Cow", prices = {["default"] = 1089.38, ["Fly"] = 1250.48, ["Ride"] = 1091.74, ["Fly|Ride"] = 1165.5, ["Neon"] = 2752.3, ["Neon|Ride"] = 2683.28, ["Neon|Fly|Ride"] = 2073.75, ["Mega|Fly|Ride"] = 7395.94}},
    ["rbxassetid://15093139154"] = {name = "Slime", prices = {["default"] = 52.37, ["Ride"] = 69.83, ["Fly|Ride"] = 230.86, ["Neon"] = 228.38, ["Neon|Ride"] = 252.6, ["Neon|Fly|Ride"] = 354.75, ["Mega"] = 1267.55, ["Mega|Ride"] = 2100, ["Mega|Fly|Ride"] = 1082.82}},
    ["rbxassetid://82170828935980"] = {name = "Dracula Fish", prices = {["default"] = 2.1, ["Fly"] = 62.97, ["Ride"] = 70.96, ["Neon"] = 4.61, ["Neon|Ride"] = 74.18, ["Neon|Fly|Ride"] = 315, ["Mega"] = 52.5, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 423.57}},
    ["rbxassetid://11109302289"] = {name = "Zombie Wolf", prices = {["default"] = 26.19, ["Ride"] = 42.37, ["Fly|Ride"] = 262.5, ["Neon"] = 122.85, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 2032.2, ["Mega|Ride"] = 744.52, ["Mega|Fly|Ride"] = 701.6}},
    ["rbxassetid://15369729071"] = {name = "Nutcracker Squirrel", prices = {["default"] = 3.94, ["Ride"] = 28.5, ["Fly|Ride"] = 70.96, ["Neon"] = 13.13, ["Neon|Ride"] = 49.43, ["Neon|Fly|Ride"] = 154.55, ["Mega"] = 226.63, ["Mega|Ride"] = 288.75, ["Mega|Fly|Ride"] = 439.45}},
    ["rbxassetid://9800792849"] = {name = "Goat", prices = {["default"] = 221.82, ["Fly"] = 922.91, ["Ride"] = 236.25, ["Fly|Ride"] = 341.49, ["Neon|Ride"] = 590.63, ["Neon|Fly|Ride"] = 1202.59, ["Mega|Fly|Ride"] = 4003.13}},
    ["rbxassetid://12509687499"] = {name = "Banded Palm Civet", prices = {["default"] = 2.1, ["Fly"] = 102.38, ["Ride"] = 31.78, ["Fly|Ride"] = 202.64, ["Neon"] = 6.5, ["Neon|Ride"] = 42.37, ["Neon|Fly|Ride"] = 141.9, ["Mega"] = 113.32, ["Mega|Fly"] = 282.75, ["Mega|Ride"] = 154.55}},
    ["rbxassetid://10381386150"] = {name = "Rhino Beetle", prices = {["default"] = 2.1, ["Neon"] = 10.5, ["Neon|Ride"] = 141.9, ["Mega|Ride"] = 333.38}},
    ["rbxassetid://130734656883878"] = {name = "Merry Mistletroll", prices = {["default"] = 22.32, ["Ride"] = 69.57, ["Neon"] = 128.89, ["Neon|Ride"] = 190.32, ["Neon|Fly|Ride"] = 423.57, ["Mega"] = 702.72, ["Mega|Ride"] = 578.17, ["Mega|Fly|Ride"] = 681.85}},
    ["rbxassetid://15923337068"] = {name = "Oryx", prices = {["default"] = 2.1, ["Ride"] = 70.88, ["Neon"] = 15.9, ["Neon|Ride"] = 46.15, ["Mega"] = 226.63, ["Mega|Ride"] = 461.34, ["Mega|Fly|Ride"] = 343.09}},
    ["rbxassetid://6245080365"] = {name = "Ox", prices = {["default"] = 2.1, ["Fly"] = 15.81, ["Ride"] = 11.82, ["Fly|Ride"] = 28.61, ["Neon"] = 2.1, ["Neon|Fly"] = 30.56, ["Neon|Ride"] = 12.7, ["Neon|Fly|Ride"] = 36.02, ["Mega"] = 36.75, ["Mega|Fly"] = 55.13, ["Mega|Ride"] = 36.92, ["Mega|Fly|Ride"] = 77.44}},
    ["rbxassetid://13810870050"] = {name = "African Wild Dog", prices = {["default"] = 5230.56, ["Ride"] = 4830, ["Fly|Ride"] = 4665.94, ["Neon"] = 17648.74, ["Neon|Fly|Ride"] = 17718.75, ["Mega|Fly|Ride"] = 79064.04}},
    ["rbxassetid://12596400214"] = {name = "Goldfish", prices = {["default"] = 12.72, ["Ride"] = 56.44, ["Neon"] = 130.27, ["Mega"] = 236.25, ["Mega|Ride"] = 184.26, ["Mega|Fly|Ride"] = 523.69}},
    ["rbxassetid://4736656915"] = {name = "Australian Kelpie", prices = {["default"] = 2.1, ["Fly"] = 23.63, ["Ride"] = 17.07, ["Fly|Ride"] = 40.68, ["Neon"] = 10.5, ["Neon|Fly"] = 46.15, ["Neon|Ride"] = 26.33, ["Neon|Fly|Ride"] = 87.94, ["Mega"] = 139.79, ["Mega|Ride"] = 103.49, ["Mega|Fly|Ride"] = 208.69}},
    ["rbxassetid://3743711305"] = {name = "Crocodile", prices = {["default"] = 393.75, ["Fly"] = 538.74, ["Ride"] = 431.82, ["Fly|Ride"] = 511.47, ["Neon"] = 3281.25, ["Neon|Ride"] = 1296.49, ["Neon|Fly|Ride"] = 1265.19, ["Mega|Fly|Ride"] = 5503.32}},
    ["rbxassetid://74373220330198"] = {name = "Officer Gibbon", prices = {["default"] = 5.25, ["Ride"] = 44.63, ["Neon"] = 20.98, ["Neon|Ride"] = 291.38, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 114.19, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://18508184138"] = {name = "Peregrine Falcon", prices = {["default"] = 3.76, ["Ride"] = 28.17, ["Neon"] = 41.32, ["Neon|Ride"] = 139.79, ["Neon|Fly|Ride"] = 14119.43, ["Mega"] = 288.75, ["Mega|Ride"] = 360.94, ["Mega|Fly|Ride"] = 1153.36}},
    ["rbxassetid://92389214029179"] = {name = "Kaijunior", prices = {["default"] = 2.1, ["Ride"] = 28.61, ["Neon"] = 4.24, ["Neon|Ride"] = 57.2, ["Mega"] = 48.57, ["Mega|Fly"] = 117.56, ["Mega|Ride"] = 77.43, ["Mega|Fly|Ride"] = 196.01}},
    ["rbxassetid://3409443986"] = {name = "Flamingo", prices = {["default"] = 551.25, ["Fly"] = 1483.7, ["Ride"] = 643.13, ["Fly|Ride"] = 616.88, ["Neon|Ride"] = 3384.06, ["Neon|Fly|Ride"] = 2205, ["Mega|Fly|Ride"] = 8751.75}},
    ["rbxassetid://126933432685319"] = {name = "Cattuccino", prices = {["default"] = 3.93, ["Ride"] = 92.3, ["Fly|Ride"] = 307.97, ["Neon"] = 15.9, ["Neon|Ride"] = 73.5, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 103.95, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://11631390464"] = {name = "Ermine", prices = {["default"] = 6.4, ["Fly"] = 141.9, ["Ride"] = 62.95, ["Neon"] = 36.75, ["Neon|Ride"] = 66.49, ["Neon|Fly|Ride"] = 121.42, ["Mega"] = 178.23, ["Mega|Fly"] = 353.69, ["Mega|Ride"] = 189, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://4708551221"] = {name = "Emu", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 17.2, ["Fly|Ride"] = 32.84, ["Neon"] = 11.34, ["Neon|Fly"] = 46.15, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 77.44, ["Mega"] = 137.82, ["Mega|Fly"] = 226.63, ["Mega|Ride"] = 129.94, ["Mega|Fly|Ride"] = 177.19}},
    ["rbxassetid://16088266364"] = {name = "Burning Bunny", prices = {["default"] = 17.07, ["Fly"] = 99.56, ["Ride"] = 33.91, ["Fly|Ride"] = 99.56, ["Neon"] = 40.21, ["Neon|Fly"] = 353.69, ["Neon|Ride"] = 105.91, ["Neon|Fly|Ride"] = 313.45, ["Mega"] = 391.13, ["Mega|Ride"] = 422.51, ["Mega|Fly|Ride"] = 526.32}},
    ["rbxassetid://80832101513100"] = {name = "2026 Birthday Butterfly", prices = {["default"] = 2.1, ["Fly|Ride"] = 262.5, ["Neon"] = 3.94, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 316.63, ["Mega"] = 19.69, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 239.32}},
    ["rbxassetid://14639007389"] = {name = "Caterpillar", prices = {["default"] = 387.18, ["Ride"] = 406.88, ["Fly|Ride"] = 550.65, ["Neon"] = 2966.25, ["Neon|Fly|Ride"] = 1614.69, ["Mega|Ride"] = 8996.06, ["Mega|Fly|Ride"] = 7350}},
    ["rbxassetid://82920146813845"] = {name = "Little Lamb", prices = {["default"] = 2.1, ["Ride"] = 57.2, ["Neon"] = 9.19, ["Neon|Ride"] = 62.3, ["Neon|Fly|Ride"] = 415.22, ["Mega"] = 44.63, ["Mega|Ride"] = 140.67, ["Mega|Fly|Ride"] = 269.98}},
    ["rbxassetid://96424154406922"] = {name = "Crimson Cape", prices = {["default"] = 2.1, ["Ride"] = 18.38, ["Neon"] = 3.56, ["Neon|Fly"] = 113.32, ["Neon|Ride"] = 51.19, ["Mega"] = 28.88, ["Mega|Ride"] = 154.55, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://109008428989602"] = {name = "Pangolin", prices = {["default"] = 2.1, ["Ride"] = 22.31, ["Neon"] = 3.29, ["Neon|Ride"] = 58.47, ["Mega"] = 28.61, ["Mega|Fly"] = 103.79, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 234.04}},
    ["rbxassetid://16722909218"] = {name = "Floral Eggy", prices = {["default"] = 3.21, ["Ride"] = 26.25, ["Fly|Ride"] = 105.91, ["Neon"] = 12.7, ["Mega"] = 127.09, ["Mega|Ride"] = 121.78}},
    ["rbxassetid://76735046136809"] = {name = "Frostbite Cub", prices = {["default"] = 26.04, ["Ride"] = 51.19, ["Fly|Ride"] = 91.12, ["Neon"] = 91.08, ["Neon|Ride"] = 152.5, ["Neon|Fly|Ride"] = 350.52, ["Mega"] = 475.13, ["Mega|Ride"] = 458.07, ["Mega|Fly|Ride"] = 569.06}},
    ["rbxassetid://15684947715"] = {name = "Quokka", prices = {["default"] = 17.07, ["Ride"] = 115.24, ["Fly|Ride"] = 68.25, ["Neon"] = 85.32, ["Neon|Ride"] = 141.9, ["Neon|Fly|Ride"] = 191.02, ["Mega"] = 434.38, ["Mega|Ride"] = 462, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://5721843001"] = {name = "Deinonychus", prices = {["default"] = 2.1, ["Fly"] = 28.61, ["Ride"] = 14.44, ["Fly|Ride"] = 40.39, ["Neon"] = 19.52, ["Neon|Ride"] = 26.54, ["Neon|Fly|Ride"] = 70.96, ["Mega"] = 140.44, ["Mega|Ride"] = 211.79, ["Mega|Fly|Ride"] = 207.38}},
    ["rbxassetid://16999461770"] = {name = "Inmate Capuchin Monkey", prices = {["default"] = 6.92, ["Ride"] = 45.2, ["Neon"] = 156.19, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 190.32, ["Mega|Fly|Ride"] = 346.02}},
    ["rbxassetid://119664699815373"] = {name = "Frozen Penguin", prices = {["default"] = 2.1, ["Fly"] = 196.88, ["Ride"] = 15.79, ["Fly|Ride"] = 362.25, ["Neon"] = 7.49, ["Neon|Ride"] = 65.63, ["Mega"] = 59.07, ["Mega|Ride"] = 130.35, ["Mega|Fly|Ride"] = 423.57}},
    ["rbxassetid://5067924307"] = {name = "Business Monkey", prices = {["default"] = 17.94, ["Fly"] = 72.19, ["Ride"] = 17.36, ["Fly|Ride"] = 39.38, ["Neon"] = 100.23, ["Neon|Ride"] = 99.56, ["Neon|Fly|Ride"] = 182.15, ["Mega"] = 1050, ["Mega|Ride"] = 615.89, ["Mega|Fly|Ride"] = 453.22}},
    ["rbxassetid://126192643157832"] = {name = "Manta Ray", prices = {["default"] = 28.88, ["Fly"] = 874.13, ["Ride"] = 66.93, ["Fly|Ride"] = 141.9, ["Neon"] = 131.94, ["Mega"] = 398.15, ["Mega|Fly|Ride"] = 655.59}},
    ["rbxassetid://4440866911"] = {name = "Silly Duck", prices = {["default"] = 36.99, ["Fly"] = 118.13, ["Ride"] = 59.07, ["Fly|Ride"] = 125.99, ["Neon"] = 238.47, ["Neon|Fly"] = 312.39, ["Neon|Ride"] = 288.39, ["Neon|Fly|Ride"] = 396.38, ["Mega|Ride"] = 1736.61, ["Mega|Fly|Ride"] = 1306.93}},
    ["rbxassetid://110544962124445"] = {name = "Cake Friend", prices = {["default"] = 48.47, ["Fly"] = 105, ["Ride"] = 62.32, ["Fly|Ride"] = 174.57, ["Neon"] = 131.25, ["Neon|Ride"] = 231.3, ["Neon|Fly|Ride"] = 811.14, ["Mega"] = 544.29, ["Mega|Ride"] = 548.52, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://16127157068"] = {name = "Rice Cake Rabbit", prices = {["default"] = 21.1, ["Ride"] = 42.37, ["Neon"] = 135.55, ["Neon|Ride"] = 252, ["Mega"] = 1050, ["Mega|Ride"] = 459.37, ["Mega|Fly|Ride"] = 635.36}},
    ["rbxassetid://7734900613"] = {name = "Halloween Evil Dachshund", prices = {["default"] = 7.88, ["Fly"] = 55.11, ["Ride"] = 25.33, ["Fly|Ride"] = 78.38, ["Neon"] = 45.94, ["Neon|Fly"] = 420, ["Neon|Ride"] = 70.96, ["Neon|Fly|Ride"] = 142.96, ["Mega"] = 397.4, ["Mega|Ride"] = 345.19, ["Mega|Fly|Ride"] = 436.29}},
    ["rbxassetid://9664282145"] = {name = "Robot", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 15.49, ["Fly|Ride"] = 38.06, ["Neon"] = 2.63, ["Neon|Ride"] = 17.31, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 27.22, ["Mega|Fly"] = 141.9, ["Mega|Ride"] = 46.15, ["Mega|Fly|Ride"] = 133.44}},
    ["rbxassetid://3261465791"] = {name = "Pink Egg", prices = {["default"] = 1246.88}},
    ["rbxassetid://126725051633301"] = {name = "Headless Horse", prices = {["default"] = 20.83, ["Ride"] = 42.37, ["Fly|Ride"] = 84.41, ["Neon"] = 78.02, ["Neon|Ride"] = 127.09, ["Neon|Fly|Ride"] = 246.84, ["Mega"] = 423.57, ["Mega|Ride"] = 389.84, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://88554799028713"] = {name = "Sneak Weasel", prices = {["default"] = 2.1, ["Ride"] = 28.91, ["Neon"] = 3.73, ["Neon|Ride"] = 112.26, ["Neon|Fly|Ride"] = 292.57, ["Mega"] = 26.99, ["Mega|Ride"] = 90.83, ["Mega|Fly|Ride"] = 291.38}},
    ["rbxassetid://14639008203"] = {name = "English Sheepdog", prices = {["default"] = 22.32, ["Ride"] = 42, ["Fly|Ride"] = 158.53, ["Neon"] = 84, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 451.11, ["Mega"] = 633.24, ["Mega|Ride"] = 704.51, ["Mega|Fly|Ride"] = 671.5}},
    ["rbxassetid://133131190079833"] = {name = "Oakee", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 23.09}},
    ["rbxassetid://79856043024325"] = {name = "Chestnut Glyptodon", prices = {["default"] = 2.1, ["Neon"] = 3.29, ["Mega"] = 15.74, ["Mega|Ride"] = 104.85, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://12720028898"] = {name = "Hare", prices = {["default"] = 98.42, ["Ride"] = 131.25, ["Fly|Ride"] = 211.79, ["Neon"] = 480.38, ["Neon|Ride"] = 461.37, ["Neon|Fly|Ride"] = 660.34, ["Mega|Ride"] = 2117.82, ["Mega|Fly|Ride"] = 1903.13}},
    ["rbxassetid://16897788024"] = {name = "Capuchin Monkey", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 18.38, ["Fly|Ride"] = 154.6, ["Neon"] = 6.38, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 113.32, ["Mega"] = 107.63, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 228.37}},
    ["rbxassetid://121639546210522"] = {name = "Amber Butterfly", prices = {["default"] = 2.1, ["Fly"] = 21.33, ["Fly|Ride"] = 86.63, ["Neon"] = 4.61, ["Neon|Ride"] = 28.35, ["Neon|Fly|Ride"] = 105.91, ["Mega"] = 22.31, ["Mega|Ride"] = 116.7, ["Mega|Fly|Ride"] = 166.69}},
    ["rbxassetid://79005166120532"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 31.05, ["Neon"] = 2.1, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 35.44, ["Mega"] = 24.44, ["Mega|Ride"] = 74.59, ["Mega|Fly|Ride"] = 226.63}},
    ["rbxassetid://138741319376538"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 196.88, ["Ride"] = 75.48, ["Neon"] = 2.86, ["Neon|Ride"] = 65.63, ["Mega"] = 30.19, ["Mega|Ride"] = 64.39, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://133558151150234"] = {name = "Black Widow", prices = {["default"] = 23.3, ["Ride"] = 45.94, ["Fly|Ride"] = 127.09, ["Neon"] = 137.62, ["Neon|Ride"] = 254.16, ["Neon|Fly|Ride"] = 634.3, ["Mega|Ride"] = 977.82, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://122945704087152"] = {name = "Chilling Spider", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Neon"] = 15.75, ["Neon|Ride"] = 95.08, ["Mega"] = 180.21, ["Mega|Ride"] = 261.85}},
    ["rbxassetid://1373237029"] = {name = "Big Head Potion", prices = {["default"] = 2.05}},
    ["rbxassetid://2657668946"] = {name = "Cure All Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://1373237971"] = {name = "Grow Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4315743582"] = {name = "Honey Badger", prices = {["default"] = 369.07, ["Ride"] = 341.25, ["Fly|Ride"] = 557, ["Neon"] = 1312.5, ["Neon|Ride"] = 1342.7, ["Neon|Fly|Ride"] = 1405.69, ["Mega|Fly|Ride"] = 3726.19}},
    ["rbxassetid://1373208271"] = {name = "Hyperspeed Potion", prices = {["default"] = 2.03}},
    ["rbxassetid://4047157976"] = {name = "Fly Potion", prices = {["default"] = 73.5}},
    ["rbxassetid://3342628435"] = {name = "Ride Potion", prices = {["default"] = 42}},
    ["rbxassetid://1509389697"] = {name = "Adopt Me Boy Scooter", prices = {["default"] = 26350.7}},
    ["rbxassetid://1509384540"] = {name = "Adopt Me Girl Scooter", prices = {["default"] = 40.16}},
    ["rbxassetid://1256627798"] = {name = "Adopt Me Snowboard 1", prices = {["default"] = 526.32}},
    ["rbxassetid://1256627585"] = {name = "Adopt Me Snowboard 2", prices = {["default"] = 180.03}},
    ["rbxassetid://2782643682"] = {name = "Axel", prices = {["default"] = 9.97}},
    ["rbxassetid://3009779146"] = {name = "Banana Car", prices = {["default"] = 7.77}},
    ["rbxassetid://1306904296"] = {name = "Bathtub", prices = {["default"] = 219.19}},
    ["rbxassetid://1307341557"] = {name = "Bethink Skateboard", prices = {["default"] = 26.25}},
    ["rbxassetid://908269395"] = {name = "Bike", prices = {["default"] = 2.05}},
    ["rbxassetid://1509319125"] = {name = "Black Scooter", prices = {["default"] = 84.73}},
    ["rbxassetid://1306898658"] = {name = "Black Skateboard", prices = {["default"] = 9}},
    ["rbxassetid://1256625297"] = {name = "Black Snowboard", prices = {["default"] = 5.54}},
    ["rbxassetid://1266478264"] = {name = "Blue Neon Snowboard", prices = {["default"] = 195.57}},
    ["rbxassetid://4800244517"] = {name = "Blue Rider", prices = {["default"] = 2.1}},
    ["rbxassetid://1509318734"] = {name = "Blue Scooter", prices = {["default"] = 6.2}},
    ["rbxassetid://1306898360"] = {name = "Blue Skateboard", prices = {["default"] = 10.5}},
    ["rbxassetid://1256625905"] = {name = "Blue Snowboard", prices = {["default"] = 5.08}},
    ["rbxassetid://7165481985"] = {name = "Bubble Car", prices = {["default"] = 4.87}},
    ["rbxassetid://12115176522"] = {name = "Toxic Barrel", prices = {["default"] = 6.55}},
    ["rbxassetid://2657667116"] = {name = "Bunny Carriage", prices = {["default"] = 525}},
    ["rbxassetid://6475610034"] = {name = "Butterfly Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264167"] = {name = "Camper Van", prices = {["default"] = 2.1}},
    ["rbxassetid://2758237053"] = {name = "Car", prices = {["default"] = 2.1}},
    ["rbxassetid://14465252948"] = {name = "Super Jetpack", prices = {["default"] = 677.72}},
    ["rbxassetid://4754697599"] = {name = "Choo Choo Train", prices = {["default"] = 6.4}},
    ["rbxassetid://2408035766"] = {name = "Cloud", prices = {["default"] = 1179.92}},
    ["rbxassetid://5057099424"] = {name = "Clown Car", prices = {["default"] = 2.57}},
    ["rbxassetid://5057099515"] = {name = "Clown Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2860616529"] = {name = "Convertible", prices = {["default"] = 86.6}},
    ["rbxassetid://4470750671"] = {name = "Cookie Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8203695278"] = {name = "Snowmobile", prices = {["default"] = 10.28}},
    ["rbxassetid://8243269978"] = {name = "Zamboni", prices = {["default"] = 2.1}},
    ["rbxassetid://1509385561"] = {name = "Cupcake Scooter", prices = {["default"] = 30.87}},
    ["rbxassetid://4822522305"] = {name = "Daisy Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8517689681"] = {name = "Landsailer", prices = {["default"] = 2.1}},
    ["rbxassetid://8566306089"] = {name = "Trireme", prices = {["default"] = 2.1}},
    ["rbxassetid://6504033614"] = {name = "Dino Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://1512774745"] = {name = "Doge Scooter", prices = {["default"] = 22.32}},
    ["rbxassetid://1307341942"] = {name = "Doge Skateboard", prices = {["default"] = 40.51}},
    ["rbxassetid://3486906742"] = {name = "Dogmobile", prices = {["default"] = 40.69}},
    ["rbxassetid://2880427418"] = {name = "Donut Cycle", prices = {["default"] = 12.66}},
    ["rbxassetid://3486907843"] = {name = "Donut Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2782643731"] = {name = "Douglas", prices = {["default"] = 14.44}},
    ["rbxassetid://1509391407"] = {name = "Duck Scooter", prices = {["default"] = 66.94}},
    ["rbxassetid://9291032374"] = {name = "Egg Delivery Machine", prices = {["default"] = 3.93}},
    ["rbxassetid://1509377123"] = {name = "Emoji Scooter", prices = {["default"] = 99.21}},
    ["rbxassetid://9973767611"] = {name = "Harvest Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://9973768669"] = {name = "Tractor", prices = {["default"] = 3.62}},
    ["rbxassetid://1307341332"] = {name = "Fidget Skateboard", prices = {["default"] = 26.25}},
    ["rbxassetid://1306904101"] = {name = "Fissy Skateboard", prices = {["default"] = 28.49}},
    ["rbxassetid://4823285384"] = {name = "Flower Wagon", prices = {["default"] = 3.77}},
    ["rbxassetid://7475653998"] = {name = "Fossil Paw Helicopter", prices = {["default"] = 2.1}},
    ["rbxassetid://9406027381"] = {name = "Starter Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://6475609765"] = {name = "Futuristic Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291832"] = {name = "Ghost Vehicle", prices = {["default"] = 1609.55}},
    ["rbxassetid://10905638416"] = {name = "Ancient Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760422"] = {name = "Bat Face Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://10919870588"] = {name = "Dapper Friend Carrier", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760559"] = {name = "Dirt Bike Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10905207734"] = {name = "Soapy Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9037078630"] = {name = "Horse And Carriage", prices = {["default"] = 280.88}},
    ["rbxassetid://10913434990"] = {name = "Unstable Triangle Car", prices = {["default"] = 7.87}},
    ["rbxassetid://8979306571"] = {name = "Wizard Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1512770654"] = {name = "Glass Scooter", prices = {["default"] = 5.87}},
    ["rbxassetid://1306903971"] = {name = "Glass Skateboard", prices = {["default"] = 15.9}},
    ["rbxassetid://1256627375"] = {name = "Glass Snowboard", prices = {["default"] = 99.56}},
    ["rbxassetid://1064481531"] = {name = "GoKart", prices = {["default"] = 179.73}},
    ["rbxassetid://1509326491"] = {name = "Gold Scooter", prices = {["default"] = 9.19}},
    ["rbxassetid://1306902802"] = {name = "Gold Skateboard", prices = {["default"] = 17.78}},
    ["rbxassetid://1265129435"] = {name = "Gold Snowboard", prices = {["default"] = 702.66}},
    ["rbxassetid://12519249137"] = {name = "Bumper Car", prices = {["default"] = 2.1}},
    ["rbxassetid://12519249424"] = {name = "Circus Ball Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265134428"] = {name = "Green Neon Snowboard", prices = {["default"] = 157.5}},
    ["rbxassetid://7839195952"] = {name = "Halloween Black Ponycycle", prices = {["default"] = 12.73}},
    ["rbxassetid://11119263404"] = {name = "Headless Horseman's Biplane", prices = {["default"] = 3.92}},
    ["rbxassetid://10920073281"] = {name = "Throwing Knife Target", prices = {["default"] = 2.1}},
    ["rbxassetid://10920073157"] = {name = "Shadow Rider", prices = {["default"] = 24.44}},
    ["rbxassetid://11125166616"] = {name = "Unicorn Zombie Ponycycle", prices = {["default"] = 31.14}},
    ["rbxassetid://2848331544"] = {name = "Heart Hoverboard", prices = {["default"] = 2.56}},
    ["rbxassetid://2657670919"] = {name = "Horse Cycle", prices = {["default"] = 155.93}},
    ["rbxassetid://3163531592"] = {name = "Traveling House", prices = {["default"] = 19.69}},
    ["rbxassetid://4382798606"] = {name = "Hoverboard", prices = {["default"] = 13.13}},
    ["rbxassetid://6475613264"] = {name = "Hovercar", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807001"] = {name = "Human Bubble", prices = {["default"] = 2.05}},
    ["rbxassetid://4588192578"] = {name = "Ice Cream Truck", prices = {["default"] = 19.69}},
    ["rbxassetid://4470749585"] = {name = "Ice Queen Sleigh", prices = {["default"] = 2.1}},
    ["rbxassetid://1509333762"] = {name = "Ice Scooter", prices = {["default"] = 196.88}},
    ["rbxassetid://6504033516"] = {name = "Imagination Box", prices = {["default"] = 9.19}},
    ["rbxassetid://10619155042"] = {name = "Street Racer", prices = {["default"] = 15.74}},
    ["rbxassetid://2749267159"] = {name = "Limo", prices = {["default"] = 2.1}},
    ["rbxassetid://8665606953"] = {name = "Dragon Train", prices = {["default"] = 118.13}},
    ["rbxassetid://11758583286"] = {name = "Crescent Moon Car", prices = {["default"] = 391.81}},
    ["rbxassetid://6276452323"] = {name = "Lunar Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://7165482478"] = {name = "Magical Girl Car", prices = {["default"] = 5.24}},
    ["rbxassetid://7368045552"] = {name = "Magical Princess Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1306902978"] = {name = "Melon Skateboard", prices = {["default"] = 211.79}},
    ["rbxassetid://3009779540"] = {name = "Monocycle", prices = {["default"] = 46.16}},
    ["rbxassetid://1512742703"] = {name = "Mono-Moped", prices = {["default"] = 64.31}},
    ["rbxassetid://2758236960"] = {name = "Moped", prices = {["default"] = 23.16}},
    ["rbxassetid://2758237011"] = {name = "Motorcycle", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264226"] = {name = "Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://1509342852"] = {name = "Neon Black Scooter", prices = {["default"] = 19996.99}},
    ["rbxassetid://1306911569"] = {name = "Neon Black Skateboard", prices = {["default"] = 74.82}},
    ["rbxassetid://1509338320"] = {name = "Neon Blue Scooter", prices = {["default"] = 39.38}},
    ["rbxassetid://1306907175"] = {name = "Neon Blue Skateboard", prices = {["default"] = 31.49}},
    ["rbxassetid://1509342200"] = {name = "Neon Green Scooter", prices = {["default"] = 38.07}},
    ["rbxassetid://1306907671"] = {name = "Neon Green Skateboard", prices = {["default"] = 118.13}},
    ["rbxassetid://1509338451"] = {name = "Neon Orange Scooter", prices = {["default"] = 61.1}},
    ["rbxassetid://1306907450"] = {name = "Neon Orange Skateboard", prices = {["default"] = 57.2}},
    ["rbxassetid://1509339156"] = {name = "Neon Pink Scooter", prices = {["default"] = 180.21}},
    ["rbxassetid://1306911771"] = {name = "Neon Pink Skateboard", prices = {["default"] = 59.01}},
    ["rbxassetid://1509341495"] = {name = "Neon Red Scooter", prices = {["default"] = 55.18}},
    ["rbxassetid://1306907886"] = {name = "Neon Red Skateboard", prices = {["default"] = 59.07}},
    ["rbxassetid://1256625563"] = {name = "Orange Neon Snowboard", prices = {["default"] = 63.4}},
    ["rbxassetid://1509340494"] = {name = "Neon White Scooter", prices = {["default"] = 52.5}},
    ["rbxassetid://1309919907"] = {name = "Neon White Skateboard", prices = {["default"] = 47.73}},
    ["rbxassetid://2860616613"] = {name = "Offroader", prices = {["default"] = 2.1}},
    ["rbxassetid://1265130049"] = {name = "Pink Neon Snowboard", prices = {["default"] = 5197.5}},
    ["rbxassetid://1509329807"] = {name = "Pink Scooter", prices = {["default"] = 7.88}},
    ["rbxassetid://1306898507"] = {name = "Pink Skateboard", prices = {["default"] = 6.39}},
    ["rbxassetid://4361545125"] = {name = "Pizza Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://7368040075"] = {name = "Plant Powered Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9837424665"] = {name = "Rainbow Trail Magic Carpet", prices = {["default"] = 2.56}},
    ["rbxassetid://2854601262"] = {name = "Prince Carriage", prices = {["default"] = 5.75}},
    ["rbxassetid://2854601314"] = {name = "Princess Carriage", prices = {["default"] = 27.96}},
    ["rbxassetid://4115248893"] = {name = "Pumpkin Carriage", prices = {["default"] = 38.06}},
    ["rbxassetid://7475654312"] = {name = "Racing Monoplane", prices = {["default"] = 2.1}},
    ["rbxassetid://10967874847"] = {name = "Galleon", prices = {["default"] = 2.63}},
    ["rbxassetid://10967808228"] = {name = "Old Sail Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992442"] = {name = "RGB Monster Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992324"] = {name = "RGB UFO", prices = {["default"] = 3.21}},
    ["rbxassetid://5882026006"] = {name = "Ribcage Carriage", prices = {["default"] = 10.5}},
    ["rbxassetid://1265128894"] = {name = "Roblox Snowboard", prices = {["default"] = 2625}},
    ["rbxassetid://4797807111"] = {name = "Rocket Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://7368052482"] = {name = "Rocket Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://1257419042"] = {name = "Rocket Sled", prices = {["default"] = 1129.87}},
    ["rbxassetid://4564588042"] = {name = "Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601162"] = {name = "Royal Carriage", prices = {["default"] = 11.65}},
    ["rbxassetid://13741294258"] = {name = "Giant Cheetah Mount", prices = {["default"] = 721.88}},
    ["rbxassetid://4470749525"] = {name = "Santa's Sleigh", prices = {["default"] = 19.69}},
    ["rbxassetid://4470749209"] = {name = "Sled", prices = {["default"] = 2.1}},
    ["rbxassetid://9342853829"] = {name = "Snow Plow", prices = {["default"] = 2.1}},
    ["rbxassetid://9343367876"] = {name = "Tundra Exploration Machine", prices = {["default"] = 2.1}},
    ["rbxassetid://7165482648"] = {name = "Speedboat", prices = {["default"] = 2.1}},
    ["rbxassetid://12719600101"] = {name = "Daisymobile", prices = {["default"] = 87.89}},
    ["rbxassetid://12792507038"] = {name = "Flower Truck", prices = {["default"] = 85.32}},
    ["rbxassetid://12996592162"] = {name = "Lavender Teapot Carriage", prices = {["default"] = 29.58}},
    ["rbxassetid://12917527253"] = {name = "Rabbit Helicopter", prices = {["default"] = 23.91}},
    ["rbxassetid://12996592079"] = {name = "Rose Petal Carriage", prices = {["default"] = 81.05}},
    ["rbxassetid://12996592010"] = {name = "Royal Crown Carriage", prices = {["default"] = 13.53}},
    ["rbxassetid://6504033423"] = {name = "Squirrel Car", prices = {["default"] = 3.94}},
    ["rbxassetid://6798176757"] = {name = "Standard Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://6797010981"] = {name = "Standard Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10224002323"] = {name = "Emperor's Chariot", prices = {["default"] = 6.41}},
    ["rbxassetid://10202931873"] = {name = "Orchid Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://10202932215"] = {name = "Hovercraft", prices = {["default"] = 2.1}},
    ["rbxassetid://10224209770"] = {name = "Planetary Core Car", prices = {["default"] = 2.1}},
    ["rbxassetid://10203332627"] = {name = "Medieval Wagon", prices = {["default"] = 3.93}},
    ["rbxassetid://13607580379"] = {name = "Beach Buggy", prices = {["default"] = 4.08}},
    ["rbxassetid://13683681091"] = {name = "Beachgoer", prices = {["default"] = 5.25}},
    ["rbxassetid://13683679951"] = {name = "Crabby Cruiser", prices = {["default"] = 905.38}},
    ["rbxassetid://3579315827"] = {name = "Surfboard", prices = {["default"] = 2.1}},
    ["rbxassetid://3186425945"] = {name = "SUV", prices = {["default"] = 3.08}},
    ["rbxassetid://1614139188"] = {name = "Multi-Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8727492188"] = {name = "Black Cab", prices = {["default"] = 2.92}},
    ["rbxassetid://8727477150"] = {name = "Yellow Taxi Cab", prices = {["default"] = 5.25}},
    ["rbxassetid://2783002443"] = {name = "Tiffany", prices = {["default"] = 11.4}},
    ["rbxassetid://3206264796"] = {name = "Tiny Convertible", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671636"] = {name = "Unicorn Cycle", prices = {["default"] = 256.47}},
    ["rbxassetid://3142180107"] = {name = "Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231299"] = {name = "Bicycle", prices = {["default"] = 2.05}},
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
    ["rbxassetid://1265135075"] = {name = "White Neon Snowboard", prices = {["default"] = 367.5}},
    ["rbxassetid://1509328859"] = {name = "White Scooter", prices = {["default"] = 9.24}},
    ["rbxassetid://1306898856"] = {name = "White Skateboard", prices = {["default"] = 9608.82}},
    ["rbxassetid://1256624956"] = {name = "White Snowboard", prices = {["default"] = 6.54}},
    ["rbxassetid://7165482807"] = {name = "Wing Trunk Car", prices = {["default"] = 11.31}},
    ["rbxassetid://8080952782"] = {name = "Festive Deliveries Present Truck", prices = {["default"] = 27.57}},
    ["rbxassetid://8190703270"] = {name = "Festive Deliveries Sleigh", prices = {["default"] = 8.4}},
    ["rbxassetid://7975097837"] = {name = "Festive Ice Skates", prices = {["default"] = 4.64}},
    ["rbxassetid://8190703329"] = {name = "Toy Rescue Helicopter", prices = {["default"] = 8.6}},
    ["rbxassetid://11697121962"] = {name = "Candy Snowmobile", prices = {["default"] = 6.29}},
    ["rbxassetid://11574949668"] = {name = "Giant Snowball", prices = {["default"] = 13.1}},
    ["rbxassetid://11764928443"] = {name = "Gingerbread Sleigh", prices = {["default"] = 90.57}},
    ["rbxassetid://11706055135"] = {name = "Husky Sled", prices = {["default"] = 43.03}},
    ["rbxassetid://11466900358"] = {name = "Icebreaker Ship", prices = {["default"] = 2.1}},
    ["rbxassetid://11768005537"] = {name = "Ice Plane", prices = {["default"] = 10.5}},
    ["rbxassetid://11706157454"] = {name = "Snowblower Toboggan", prices = {["default"] = 4.99}},
    ["rbxassetid://11582939967"] = {name = "Strawberry Shortcake Skates", prices = {["default"] = 211.79}},
    ["rbxassetid://11582928541"] = {name = "Strawberry Shortcake Unicycle", prices = {["default"] = 42.37}},
    ["rbxassetid://4797807321"] = {name = "Witch's Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1509321524"] = {name = "Wood Scooter", prices = {["default"] = 5.98}},
    ["rbxassetid://1306899055"] = {name = "Wood Skateboard", prices = {["default"] = 9.18}},
    ["rbxassetid://4361544852"] = {name = "Airplane Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4797806115"] = {name = "Angelic Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671618"] = {name = "Anna Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://4712355837"] = {name = "Astro Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4115251996"] = {name = "Axe Rattle", prices = {["default"] = 4.44}},
    ["rbxassetid://2657667102"] = {name = "Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779116"] = {name = "Balloons", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779170"] = {name = "Banana Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://3009779233"] = {name = "Banana Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248143"] = {name = "Banjo", prices = {["default"] = 3.86}},
    ["rbxassetid://4470749845"] = {name = "Bauble Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468615"] = {name = "Briefcase Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907018"] = {name = "Bubblegum Machine Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046064"] = {name = "Bunny Plush", prices = {["default"] = 6.93}},
    ["rbxassetid://4470749083"] = {name = "Candle", prices = {["default"] = 2.57}},
    ["rbxassetid://6710107927"] = {name = "Candy Cannon", prices = {["default"] = 6914.65}},
    ["rbxassetid://3082046250"] = {name = "Carrot Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://2408035756"] = {name = "Cat Plush", prices = {["default"] = 12.42}},
    ["rbxassetid://3009779289"] = {name = "Caticorn Rattle", prices = {["default"] = 4.25}},
    ["rbxassetid://3082047003"] = {name = "Chick Plush", prices = {["default"] = 5.25}},
    ["rbxassetid://3082046215"] = {name = "Chocolate Bunny Balloon", prices = {["default"] = 5.18}},
    ["rbxassetid://1257271764"] = {name = "Christmas Cat Rattle", prices = {["default"] = 6.38}},
    ["rbxassetid://1257273388"] = {name = "Christmas Doge Rattle", prices = {["default"] = 20.69}},
    ["rbxassetid://4470749153"] = {name = "Cookie Dough Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://10979219546"] = {name = "Cotton Candy Stand", prices = {["default"] = 6.57}},
    ["rbxassetid://4115248463"] = {name = "Creepy Balloon", prices = {["default"] = 10.6}},
    ["rbxassetid://2408035767"] = {name = "Croc Plush", prices = {["default"] = 7.87}},
    ["rbxassetid://4115248599"] = {name = "Crossbow Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468734"] = {name = "Cymbal Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://4822522594"] = {name = "Dandelion Propeller", prices = {["default"] = 7.86}},
    ["rbxassetid://4797806584"] = {name = "Didgeridoo", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779323"] = {name = "Donut Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3454109877"] = {name = "Donut Throw Toy", prices = {["default"] = 39.37}},
    ["rbxassetid://3486907555"] = {name = "Dragon Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779349"] = {name = "Duck Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046102"] = {name = "Easter Bunny Plush", prices = {["default"] = 12.72}},
    ["rbxassetid://1555803323"] = {name = "Egg Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051109"] = {name = "Elephant Plush", prices = {["default"] = 3.94}},
    ["rbxassetid://4470750254"] = {name = "Elf Plush", prices = {["default"] = 3.93}},
    ["rbxassetid://2657668953"] = {name = "Elf Rattle", prices = {["default"] = 4.25}},
    ["rbxassetid://5882028408"] = {name = "Eyeball Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035763"] = {name = "Fancy Balloon", prices = {["default"] = 2.63}},
    ["rbxassetid://2408052395"] = {name = "Fancy Umbrella", prices = {["default"] = 6.57}},
    ["rbxassetid://3009779377"] = {name = "Flower Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291815"] = {name = "Flying Broomstick", prices = {["default"] = 4377.53}},
    ["rbxassetid://3454109803"] = {name = "Football Throw Toy", prices = {["default"] = 105.91}},
    ["rbxassetid://7368042855"] = {name = "Galaxy Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749638"] = {name = "Gift Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://1310513344"] = {name = "Glider", prices = {["default"] = 249.38}},
    ["rbxassetid://6936627177"] = {name = "Golden Maned Unicorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3142180004"] = {name = "Grappling Hook", prices = {["default"] = 2.63}},
    ["rbxassetid://3486907282"] = {name = "Griffin Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://1419098937"] = {name = "Heart Balloon", prices = {["default"] = 2.57}},
    ["rbxassetid://1419099271"] = {name = "Heart Plushie", prices = {["default"] = 3.81}},
    ["rbxassetid://2848331436"] = {name = "Heart Rattle", prices = {["default"] = 78.07}},
    ["rbxassetid://2657670910"] = {name = "Horse Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://3818347838"] = {name = "Hotdog Stand", prices = {["default"] = 4.81}},
    ["rbxassetid://1555807694"] = {name = "Hugging Egg", prices = {["default"] = 91.87}},
    ["rbxassetid://4470749277"] = {name = "Ice Club Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779419"] = {name = "Ice Cream Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4361546643"] = {name = "Ice Cream Rattle", prices = {["default"] = 2.03}},
    ["rbxassetid://4470749342"] = {name = "Ice Pick Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052390"] = {name = "Inflatable Sword", prices = {["default"] = 2.1}},
    ["rbxassetid://3486908136"] = {name = "Kangaroo Pogo", prices = {["default"] = 2.61}},
    ["rbxassetid://4822522509"] = {name = "Lavender Bundle", prices = {["default"] = 3.92}},
    ["rbxassetid://3523677453"] = {name = "Lemonade Stand", prices = {["default"] = 13.13}},
    ["rbxassetid://6475613071"] = {name = "Lime Slice Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051107"] = {name = "Llama Plush", prices = {["default"] = 10.6}},
    ["rbxassetid://4661940658"] = {name = "Magic House Door", prices = {["default"] = 24.94}},
    ["rbxassetid://3009779472"] = {name = "Marsh Balloon", prices = {["default"] = 2.37}},
    ["rbxassetid://3009779496"] = {name = "Marsh Plush", prices = {["default"] = 3.23}},
    ["rbxassetid://5057099190"] = {name = "Monkey Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099046"] = {name = "Monkey Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670913"] = {name = "Noob Balloon", prices = {["default"] = 4.25}},
    ["rbxassetid://3009779607"] = {name = "Octopus Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749788"] = {name = "Ornament Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670921"] = {name = "Phoenix Plush", prices = {["default"] = 15.9}},
    ["rbxassetid://7368034465"] = {name = "Pink Cat Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544972"] = {name = "Plunger Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051114"] = {name = "Puppy Plush", prices = {["default"] = 2.45}},
    ["rbxassetid://3082046011"] = {name = "Rabbit Rattle", prices = {["default"] = 2.56}},
    ["rbxassetid://2408055079"] = {name = "Rainbow Wand", prices = {["default"] = 4.41}},
    ["rbxassetid://4470749750"] = {name = "Reindeer Leash", prices = {["default"] = 2.63}},
    ["rbxassetid://3009779583"] = {name = "Rocket Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749474"] = {name = "Santa Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750189"] = {name = "Santa Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468835"] = {name = "Scroll Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://6475612857"] = {name = "Shuttle Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5882028350"] = {name = "Skull Drum", prices = {["default"] = 769.49}},
    ["rbxassetid://4470749413"] = {name = "Sleigh Bells Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://6059308940"] = {name = "Snowball Launcher", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671626"] = {name = "Snowman Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749691"] = {name = "Snowman Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750120"] = {name = "Sock Chew Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052387"] = {name = "Squid Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468930"] = {name = "Staff Ingredient", prices = {["default"] = 24.92}},
    ["rbxassetid://6768659222"] = {name = "Standard Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055085"] = {name = "Starpower Wand", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779638"] = {name = "Telescope Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4710374217"] = {name = "Tennis Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4464390422"] = {name = "Turkey Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://3977264097"] = {name = "Unicorn Leash", prices = {["default"] = 6.29}},
    ["rbxassetid://3570154347"] = {name = "Unicorn Plush", prices = {["default"] = 206.07}},
    ["rbxassetid://2408055086"] = {name = "Wooden Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4155284126"] = {name = "Zombie Buffalo Plush", prices = {["default"] = 45.94}},
    ["rbxassetid://4880426741"] = {name = "Adventurer's Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426585"] = {name = "Adventurer's Sword", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048254"] = {name = "Amber Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973461"] = {name = "Angel Wings", prices = {["default"] = 1044.1}},
    ["rbxassetid://6380734633"] = {name = "Antenna", prices = {["default"] = 2.1}},
    ["rbxassetid://4849972567"] = {name = "Aviators", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973554"] = {name = "Bat Wings", prices = {["default"] = 11.68}},
    ["rbxassetid://6380843886"] = {name = "Bee Hive", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734557"] = {name = "Bee Wings", prices = {["default"] = 3.93}},
    ["rbxassetid://4849973352"] = {name = "Beret", prices = {["default"] = 2.05}},
    ["rbxassetid://5881347869"] = {name = "Bewitched Hat", prices = {["default"] = 3.21}},
    ["rbxassetid://5415514537"] = {name = "Black 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415514707"] = {name = "Black Boots", prices = {["default"] = 40.25}},
    ["rbxassetid://5415514845"] = {name = "Black Cozy Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515017"] = {name = "Black Designer Backpack", prices = {["default"] = 5.18}},
    ["rbxassetid://4849975075"] = {name = "Black Fedora", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515284"] = {name = "Black Hightops", prices = {["default"] = 26.23}},
    ["rbxassetid://5415515507"] = {name = "Black Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426690"] = {name = "Black Scarf", prices = {["default"] = 3.75}},
    ["rbxassetid://5415515653"] = {name = "Black Sneakers", prices = {["default"] = 2.63}},
    ["rbxassetid://5444594385"] = {name = "Blue Butterfly Wings", prices = {["default"] = 13.86}},
    ["rbxassetid://4849980085"] = {name = "Blue Cat Ear Headphones", prices = {["default"] = 17.07}},
    ["rbxassetid://5415515800"] = {name = "Blue Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048365"] = {name = "Bone Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426624"] = {name = "Briefcase", prices = {["default"] = 2.1}},
    ["rbxassetid://6706595341"] = {name = "Bunny Ear Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975457"] = {name = "Buttoned Ushanka", prices = {["default"] = 3.86}},
    ["rbxassetid://4849978837"] = {name = "Buzz Off! Skateboard", prices = {["default"] = 2.1}},
    ["rbxassetid://5415516304"] = {name = "Cassette", prices = {["default"] = 4.99}},
    ["rbxassetid://4849975557"] = {name = "Chef Hat", prices = {["default"] = 10.5}},
    ["rbxassetid://6380734302"] = {name = "Cherry Earrings", prices = {["default"] = 2.63}},
    ["rbxassetid://6706591422"] = {name = "Chick Backpack", prices = {["default"] = 2.57}},
    ["rbxassetid://6706592723"] = {name = "Chick Hat", prices = {["default"] = 2.57}},
    ["rbxassetid://4849975633"] = {name = "Chicken Hat", prices = {["default"] = 25.39}},
    ["rbxassetid://4849972658"] = {name = "Clout Goggles", prices = {["default"] = 3.65}},
    ["rbxassetid://4849975702"] = {name = "Conductor Hat", prices = {["default"] = 2.63}},
    ["rbxassetid://4936545219"] = {name = "Cutlass", prices = {["default"] = 2.1}},
    ["rbxassetid://4849972740"] = {name = "Cyborg Shades", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037745"] = {name = "Daisy Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7601648534"] = {name = "Eco Blue Reusable Bottle Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542826699"] = {name = "Eco Blue Solar Panel Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810947"] = {name = "Eco Brown Branch Headphones", prices = {["default"] = 2.1}},
    ["rbxassetid://7542815049"] = {name = "Eco Brown Hiking Backpack", prices = {["default"] = 12.6}},
    ["rbxassetid://7542816175"] = {name = "Eco Green Leaf Afro", prices = {["default"] = 2.1}},
    ["rbxassetid://7542816369"] = {name = "Eco Green Leaf Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810810"] = {name = "Eco Orange Leaf Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542820583"] = {name = "Eco Orange Maple Cape", prices = {["default"] = 4.88}},
    ["rbxassetid://7542810709"] = {name = "Eco Orange Maple Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542817978"] = {name = "Eco Orange Maple Leaf Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://7542823324"] = {name = "Eco Orange Pumpkin Eyepatch", prices = {["default"] = 11.82}},
    ["rbxassetid://7542824283"] = {name = "Eco Orange Pumpkin Pie Wings", prices = {["default"] = 19.5}},
    ["rbxassetid://7542813412"] = {name = "Eco Red Cranberry Branch Wings", prices = {["default"] = 282.75}},
    ["rbxassetid://7542821672"] = {name = "Eco Red Mushroom Hood", prices = {["default"] = 6.46}},
    ["rbxassetid://6706593596"] = {name = "Egg Barrette", prices = {["default"] = 2.1}},
    ["rbxassetid://6706594347"] = {name = "Egg Glasses", prices = {["default"] = 7.45}},
    ["rbxassetid://4850383048"] = {name = "Elf Hat", prices = {["default"] = 64.32}},
    ["rbxassetid://4849976006"] = {name = "Explorer Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495463"] = {name = "Eyepatch", prices = {["default"] = 2.6}},
    ["rbxassetid://6060998776"] = {name = "Festive Tree Hat", prices = {["default"] = 4.82}},
    ["rbxassetid://4853278462"] = {name = "Firey Aura", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979365"] = {name = "First Aid Bag", prices = {["default"] = 2.1}},
    ["rbxassetid://6437127230"] = {name = "Flower Collar", prices = {["default"] = 2.92}},
    ["rbxassetid://6380734218"] = {name = "Flower Crown", prices = {["default"] = 6.57}},
    ["rbxassetid://5415517076"] = {name = "Flowery Hair Bow", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048455"] = {name = "Forgotten Flower", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734014"] = {name = "Froggy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://5415517473"] = {name = "Gold Chain", prices = {["default"] = 65.73}},
    ["rbxassetid://5415517604"] = {name = "Gold Circle Glasses", prices = {["default"] = 3.92}},
    ["rbxassetid://5415517745"] = {name = "Gold Tiara", prices = {["default"] = 2.56}},
    ["rbxassetid://4849979471"] = {name = "Golden Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730894"] = {name = "Goth Shoes", prices = {["default"] = 91.87}},
    ["rbxassetid://4849976420"] = {name = "Green Lotus", prices = {["default"] = 13.13}},
    ["rbxassetid://7368039312"] = {name = "Growing Flower Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4489907389"] = {name = "Halo", prices = {["default"] = 1102.49}},
    ["rbxassetid://5444594659"] = {name = "Handheld", prices = {["default"] = 4.65}},
    ["rbxassetid://4849976512"] = {name = "Head Chef", prices = {["default"] = 181.13}},
    ["rbxassetid://5067924536"] = {name = "Head Tie", prices = {["default"] = 6.95}},
    ["rbxassetid://6404037642"] = {name = "Headband", prices = {["default"] = 6.57}},
    ["rbxassetid://4849979572"] = {name = "Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521592"] = {name = "Hoop Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991420"] = {name = "Ice Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991330"] = {name = "Ice Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991245"] = {name = "Ice Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973617"] = {name = "Jade Moth Wings", prices = {["default"] = 6.02}},
    ["rbxassetid://4849979214"] = {name = "Jeff's Nametag", prices = {["default"] = 38.75}},
    ["rbxassetid://5415517859"] = {name = "Jetpack", prices = {["default"] = 2.63}},
    ["rbxassetid://5067924626"] = {name = "Kitsune Mask", prices = {["default"] = 4.64}},
    ["rbxassetid://4849973992"] = {name = "Lavender Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730364"] = {name = "Leaf Wings", prices = {["default"] = 3.87}},
    ["rbxassetid://6380730271"] = {name = "Leprechaun Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278902"] = {name = "Luggage", prices = {["default"] = 2.1}},
    ["rbxassetid://5067924890"] = {name = "Monkey King Crown", prices = {["default"] = 35.02}},
    ["rbxassetid://4849977086"] = {name = "Monocle", prices = {["default"] = 2.6}},
    ["rbxassetid://4849979887"] = {name = "Moon Tome", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976759"] = {name = "Morion", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048545"] = {name = "Nautilus Shell Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976912"] = {name = "Ninja Headband", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037449"] = {name = "Orange Backpack", prices = {["default"] = 3.94}},
    ["rbxassetid://6380727237"] = {name = "Orange Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977244"] = {name = "Party Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://5415523249"] = {name = "Pearl Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727177"] = {name = "Picnic Basket", prices = {["default"] = 2.57}},
    ["rbxassetid://5415518324"] = {name = "Pink 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518474"] = {name = "Pink Boots", prices = {["default"] = 15.75}},
    ["rbxassetid://5444594884"] = {name = "Pink Butterfly Wings", prices = {["default"] = 9.24}},
    ["rbxassetid://4849979637"] = {name = "Pink Cat Ear Headphones", prices = {["default"] = 42.37}},
    ["rbxassetid://5415518613"] = {name = "Pink Designer Backpack", prices = {["default"] = 3.93}},
    ["rbxassetid://4849972826"] = {name = "Pink Heart Glasses", prices = {["default"] = 55.09}},
    ["rbxassetid://5457768184"] = {name = "Pink Hightops", prices = {["default"] = 2.56}},
    ["rbxassetid://5415518811"] = {name = "Pink Instant Camera", prices = {["default"] = 15.9}},
    ["rbxassetid://4849977427"] = {name = "Pink Lotus", prices = {["default"] = 2.1}},
    ["rbxassetid://5415520296"] = {name = "Pink Sneakers", prices = {["default"] = 3.26}},
    ["rbxassetid://4849977514"] = {name = "Pirate Hat", prices = {["default"] = 4.19}},
    ["rbxassetid://5444711861"] = {name = "Platinum Tiara", prices = {["default"] = 13.39}},
    ["rbxassetid://4849977607"] = {name = "Propeller Hat", prices = {["default"] = 93.19}},
    ["rbxassetid://4849972928"] = {name = "Purple Heart Glasses", prices = {["default"] = 6.43}},
    ["rbxassetid://6380727007"] = {name = "Purple Masquerade Mask", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977695"] = {name = "Purple Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037362"] = {name = "Rain Boots", prices = {["default"] = 40.05}},
    ["rbxassetid://5415520831"] = {name = "Rain Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://7498079214"] = {name = "RB Battles Trophy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977830"] = {name = "Red Beanie", prices = {["default"] = 2.1}},
    ["rbxassetid://6380847814"] = {name = "Red Masquerade Mask", prices = {["default"] = 2.57}},
    ["rbxassetid://5415520972"] = {name = "Red Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521183"] = {name = "Red Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973276"] = {name = "Reindeer Antlers", prices = {["default"] = 2.61}},
    ["rbxassetid://4933495361"] = {name = "Respectful Mustache", prices = {["default"] = 59.07}},
    ["rbxassetid://8151013513"] = {name = "RGB Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978102"] = {name = "Rose", prices = {["default"] = 2.56}},
    ["rbxassetid://4933495425"] = {name = "Ruff", prices = {["default"] = 17.82}},
    ["rbxassetid://4849978200"] = {name = "Sailor Cap", prices = {["default"] = 91.08}},
    ["rbxassetid://4850382817"] = {name = "Santa Hat", prices = {["default"] = 292.69}},
    ["rbxassetid://5881348094"] = {name = "Scythe", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278537"] = {name = "Shadow Aura", prices = {["default"] = 38.88}},
    ["rbxassetid://4849980009"] = {name = "Shadow Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973681"] = {name = "Shadow Wings", prices = {["default"] = 91.88}},
    ["rbxassetid://4849972466"] = {name = "Shark Fin", prices = {["default"] = 3.41}},
    ["rbxassetid://4849973100"] = {name = "Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521379"] = {name = "Silver Chain", prices = {["default"] = 2.41}},
    ["rbxassetid://4849974099"] = {name = "Skeleton Shell", prices = {["default"] = 2.1}},
    ["rbxassetid://4849974434"] = {name = "Spike Collar", prices = {["default"] = 12.95}},
    ["rbxassetid://6380723429"] = {name = "Strawberry Hat", prices = {["default"] = 95.37}},
    ["rbxassetid://4849975162"] = {name = "Sun Tome", prices = {["default"] = 8.77}},
    ["rbxassetid://4849976090"] = {name = "Sushi Skateboard", prices = {["default"] = 20.08}},
    ["rbxassetid://4849976985"] = {name = "Turtle Shell", prices = {["default"] = 3.94}},
    ["rbxassetid://4849978035"] = {name = "Watermelon Backpack", prices = {["default"] = 4.03}},
    ["rbxassetid://5415522308"] = {name = "White Designer Backpack", prices = {["default"] = 6.14}},
    ["rbxassetid://5415522533"] = {name = "White Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979019"] = {name = "Windup Key", prices = {["default"] = 10.74}},
    ["rbxassetid://4849977314"] = {name = "Witch Hat", prices = {["default"] = 6.55}},
    ["rbxassetid://4849978608"] = {name = "Wizard Hat", prices = {["default"] = 2.61}},
    ["rbxassetid://5415522859"] = {name = "Yellow Designer Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://5415522973"] = {name = "Yellow Instant Camera", prices = {["default"] = 4.6}},
    ["rbxassetid://5415523115"] = {name = "Yellow Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277758"] = {name = "Airplane Stroller", prices = {["default"] = 30.98}},
    ["rbxassetid://2657667120"] = {name = "Baby Basket Stroller", prices = {["default"] = 39.38}},
    ["rbxassetid://2761277454"] = {name = "Balloon Stroller", prices = {["default"] = 9.19}},
    ["rbxassetid://3009779202"] = {name = "Banana Stroller", prices = {["default"] = 4.25}},
    ["rbxassetid://3082046286"] = {name = "Bunny Stroller", prices = {["default"] = 35.63}},
    ["rbxassetid://3009779260"] = {name = "Cannon Stroller", prices = {["default"] = 6.38}},
    ["rbxassetid://3269748269"] = {name = "Car Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6475616233"] = {name = "Catapult Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248341"] = {name = "Cauldron Stroller", prices = {["default"] = 6.38}},
    ["rbxassetid://2408051111"] = {name = "Cradle Stroller", prices = {["default"] = 96.75}},
    ["rbxassetid://4361544460"] = {name = "Crate Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3486905775"] = {name = "Dog House Stroller", prices = {["default"] = 3.94}},
    ["rbxassetid://1408016951"] = {name = "Double Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1406692267"] = {name = "Droplet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277656"] = {name = "Duck Stroller", prices = {["default"] = 39.38}},
    ["rbxassetid://3082046174"] = {name = "Easter Egg Stroller", prices = {["default"] = 30.19}},
    ["rbxassetid://2761277703"] = {name = "Egg Stroller", prices = {["default"] = 1515.94}},
    ["rbxassetid://4822522123"] = {name = "Flower Stroller", prices = {["default"] = 9.19}},
    ["rbxassetid://3009779395"] = {name = "French Fries Stroller", prices = {["default"] = 10.28}},
    ["rbxassetid://3082046130"] = {name = "Half Egg Stroller", prices = {["default"] = 19.48}},
    ["rbxassetid://3486906113"] = {name = "Hatched Egg Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2848462165"] = {name = "Heart Stroller", prices = {["default"] = 303.93}},
    ["rbxassetid://6475613319"] = {name = "High Heel Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6967530077"] = {name = "Hover Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670917"] = {name = "Ice Cream Stroller", prices = {["default"] = 18.38}},
    ["rbxassetid://3486906383"] = {name = "Kangaroo Stroller", prices = {["default"] = 4.99}},
    ["rbxassetid://7368046225"] = {name = "Lunar Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936630605"] = {name = "Magic Carpet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936629525"] = {name = "Magic Moon Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6309085791"] = {name = "Palanquin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936631399"] = {name = "Pelican Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670918"] = {name = "Pizza Stroller", prices = {["default"] = 9.19}},
    ["rbxassetid://3009779443"] = {name = "Popsicle Stroller", prices = {["default"] = 15.9}},
    ["rbxassetid://6936628317"] = {name = "Princess Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://5882036757"] = {name = "Pumpkin Stroller", prices = {["default"] = 2.88}},
    ["rbxassetid://2408052388"] = {name = "Quad Stroller", prices = {["default"] = 217.88}},
    ["rbxassetid://2408035750"] = {name = "Race Car Stroller", prices = {["default"] = 59.07}},
    ["rbxassetid://6710108407"] = {name = "Rainbow Stroller", prices = {["default"] = 49.88}},
    ["rbxassetid://4470748252"] = {name = "Reindeer Stroller", prices = {["default"] = 6.45}},
    ["rbxassetid://8526099597"] = {name = "RGB Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2981204560"] = {name = "Rocket Ship Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://13986982302"] = {name = "Shopping Cart Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936628967"] = {name = "Teacup Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2982964426"] = {name = "Throne Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671637"] = {name = "Trike Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544584"] = {name = "Triple Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277803"] = {name = "Unicorn Stroller", prices = {["default"] = 81.38}},
    ["rbxassetid://2466291803"] = {name = "Vampire Stroller", prices = {["default"] = 112.18}},
    ["rbxassetid://3066606234"] = {name = "Wheelbarrow Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://113061955717247"] = {name = "Admin Abuse Box", prices = {["default"] = 2.1}},
    ["rbxassetid://5888839551"] = {name = "Bat Box", prices = {["default"] = 45.94}},
    ["rbxassetid://4510471983"] = {name = "Golden Gift", prices = {["default"] = 997.5}},
    ["rbxassetid://5057100696"] = {name = "Monkey Box", prices = {["default"] = 157.5}},
    ["rbxassetid://6240246974"] = {name = "Ox Box", prices = {["default"] = 17.33}},
    ["rbxassetid://4621220017"] = {name = "Rat Box", prices = {["default"] = 577.5}},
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