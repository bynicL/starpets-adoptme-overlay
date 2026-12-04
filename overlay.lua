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
    ["rbxassetid://137637490639925"] = {name = "Royal Mistletroll", prices = {["default"] = 654.94, ["Fly"] = 1129.46, ["Ride"] = 654.94, ["Fly|Ride"] = 824.96, ["Neon"] = 5250, ["Neon|Ride"] = 3105.72, ["Neon|Fly|Ride"] = 2797.05, ["Mega|Fly|Ride"] = 15384.52}},
    ["rbxassetid://140355753768438"] = {name = "Moonbeam Peacock", prices = {["default"] = 416.49, ["Fly"] = 501.4, ["Ride"] = 423.42, ["Fly|Ride"] = 406.88, ["Neon"] = 2823.09, ["Neon|Ride"] = 2231.25, ["Neon|Fly|Ride"] = 2361.19}},
    ["rbxassetid://18117855573"] = {name = "Balloon Unicorn", prices = {["default"] = 5697.57, ["Ride"] = 5865.57, ["Fly|Ride"] = 5512.5, ["Neon"] = 26110.49, ["Neon|Fly|Ride"] = 22582.46, ["Mega|Fly|Ride"] = 63511.12}},
    ["rbxassetid://75782719698946"] = {name = "Red Dutch Guinea Pig", prices = {["default"] = 133.04, ["Ride"] = 183.75, ["Fly|Ride"] = 421.31, ["Neon"] = 819.31, ["Neon|Ride"] = 740.98, ["Neon|Fly|Ride"] = 776.96, ["Mega|Fly|Ride"] = 6160.67}},
    ["rbxassetid://5067924142"] = {name = "Albino Monkey", prices = {["default"] = 433.13, ["Ride"] = 449.76, ["Fly|Ride"] = 492.19, ["Neon|Ride"] = 2121.29, ["Neon|Fly|Ride"] = 1404.38, ["Mega|Fly|Ride"] = 4987.5}},
    ["rbxassetid://108312620331321"] = {name = "Villain Gibbon", prices = {["default"] = 7.18, ["Ride"] = 42.29, ["Fly|Ride"] = 99.52, ["Neon"] = 31.95, ["Neon|Ride"] = 93.13, ["Neon|Fly|Ride"] = 282.63, ["Mega"] = 223.13, ["Mega|Ride"] = 211.72, ["Mega|Fly|Ride"] = 316.51}},
    ["rbxassetid://17255958862"] = {name = "Alicorn", prices = {["default"] = 2.63, ["Fly"] = 30.54, ["Ride"] = 15.75, ["Fly|Ride"] = 62.58, ["Neon"] = 15.74, ["Neon|Fly"] = 50.04, ["Neon|Ride"] = 36.75, ["Neon|Fly|Ride"] = 90.46, ["Mega"] = 126, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 142.91, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://90170598608675"] = {name = "Moonbeam Butterfly", prices = {["default"] = 102.27, ["Fly"] = 93.17, ["Ride"] = 141.86, ["Fly|Ride"] = 164.09, ["Neon"] = 426.57, ["Neon|Ride"] = 511.88, ["Neon|Fly|Ride"] = 622.42, ["Mega|Ride"] = 1905.35, ["Mega|Fly|Ride"] = 1412.09}},
    ["rbxassetid://7126722445"] = {name = "Goldhorn", prices = {["default"] = 25.47, ["Fly"] = 105.82, ["Ride"] = 39.2, ["Fly|Ride"] = 89.15, ["Neon"] = 278.41, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 159.91, ["Mega"] = 2100, ["Mega|Ride"] = 2730, ["Mega|Fly|Ride"] = 689.11}},
    ["rbxassetid://13186021971"] = {name = "Cuddly Candle", prices = {["default"] = 12.71, ["Fly"] = 40.24, ["Ride"] = 27.54, ["Fly|Ride"] = 51.19, ["Neon"] = 131.72, ["Neon|Ride"] = 98.44, ["Neon|Fly|Ride"] = 141.86, ["Mega|Ride"] = 704.99, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://14146196672"] = {name = "Gargoyle", prices = {["default"] = 28.65, ["Fly"] = 58.95, ["Ride"] = 46.1, ["Fly|Ride"] = 78.75, ["Neon"] = 182.55, ["Neon|Ride"] = 154.91, ["Neon|Fly|Ride"] = 183.75, ["Mega|Ride"] = 982.32, ["Mega|Fly|Ride"] = 912.19}},
    ["rbxassetid://129762233626342"] = {name = "Royal Moon Egg", prices = {["default"] = 60.59}},
    ["rbxassetid://89693546199400"] = {name = "Cupid Dragon", prices = {["default"] = 262.5, ["Fly"] = 249.38, ["Ride"] = 288.75, ["Fly|Ride"] = 362.17, ["Neon"] = 1260.57, ["Neon|Ride"] = 951.63, ["Neon|Fly|Ride"] = 946.58, ["Mega|Fly|Ride"] = 4009.69}},
    ["rbxassetid://8665606875"] = {name = "Dancing Dragon", prices = {["default"] = 104.99, ["Fly"] = 201.04, ["Ride"] = 91.85, ["Fly|Ride"] = 134.03, ["Neon"] = 1412.09, ["Neon|Ride"] = 706.05, ["Neon|Fly|Ride"] = 509.25, ["Mega|Fly|Ride"] = 2099.99}},
    ["rbxassetid://110411427278536"] = {name = "Huntsman Robin", prices = {["default"] = 2.1, ["Ride"] = 57.18, ["Fly|Ride"] = 92.11, ["Neon"] = 18.84, ["Neon|Ride"] = 57.18, ["Neon|Fly|Ride"] = 80.47, ["Mega"] = 140.05, ["Mega|Ride"] = 182.07, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://10925517718"] = {name = "Lava Dragon", prices = {["default"] = 123.38, ["Fly"] = 111.57, ["Ride"] = 105, ["Fly|Ride"] = 142.7, ["Neon"] = 621.36, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 421.21, ["Mega|Fly|Ride"] = 1967.44}},
    ["rbxassetid://4797806482"] = {name = "Diamond Griffin", prices = {["default"] = 2.49, ["Fly"] = 21.76, ["Ride"] = 15.89, ["Fly|Ride"] = 36.75, ["Neon"] = 26.24, ["Neon|Fly"] = 99.52, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 125.97, ["Mega"] = 169.37, ["Mega|Ride"] = 326.82, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://122648024705835"] = {name = "Scarebear", prices = {["default"] = 28.6, ["Fly"] = 140.44, ["Ride"] = 36.99, ["Fly|Ride"] = 93.61, ["Neon"] = 154.82, ["Neon|Ride"] = 185.26, ["Neon|Fly|Ride"] = 195.36, ["Mega"] = 687.32, ["Mega|Ride"] = 655.6, ["Mega|Fly|Ride"] = 740.25}},
    ["rbxassetid://13104102169"] = {name = "Danger Egg", prices = {["default"] = 39.38}},
    ["rbxassetid://133163961974577"] = {name = "2D Doggy", prices = {["default"] = 49.88, ["Ride"] = 105, ["Neon"] = 282.63, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 1977.32, ["Mega|Fly|Ride"] = 3080.34}},
    ["rbxassetid://126071806166898"] = {name = "Evil Chick", prices = {["default"] = 9.26, ["Fly"] = 18.38, ["Ride"] = 27.39, ["Fly|Ride"] = 141.86, ["Neon"] = 62.41, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 127.37, ["Mega"] = 2656.47, ["Mega|Ride"] = 466.81, ["Mega|Fly|Ride"] = 616.77}},
    ["rbxassetid://5721843247"] = {name = "Dodo", prices = {["default"] = 25.45, ["Fly"] = 99.75, ["Ride"] = 48.7, ["Fly|Ride"] = 90.43, ["Neon"] = 231.27, ["Neon|Ride"] = 195.19, ["Neon|Fly|Ride"] = 236.12, ["Mega"] = 1681.32, ["Mega|Fly|Ride"] = 798}},
    ["rbxassetid://119640582603552"] = {name = "Violet Butterfly", prices = {["default"] = 40.6, ["Ride"] = 65.54, ["Fly|Ride"] = 124.2, ["Neon"] = 210, ["Neon|Ride"] = 423.42, ["Neon|Fly|Ride"] = 341.1, ["Mega"] = 1671.94, ["Mega|Ride"] = 1246.94, ["Mega|Fly|Ride"] = 930.57}},
    ["rbxassetid://16088264958"] = {name = "Volcanic Rhino", prices = {["default"] = 42.36, ["Ride"] = 17.35, ["Fly|Ride"] = 57.18, ["Neon"] = 171.4, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 706.05, ["Mega|Ride"] = 747.15, ["Mega|Fly|Ride"] = 635.13}},
    ["rbxassetid://75251818654427"] = {name = "Apple Owl", prices = {["default"] = 29.27, ["Fly"] = 96.34, ["Ride"] = 85.34, ["Fly|Ride"] = 86.58, ["Neon"] = 317.63, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 492.19, ["Mega"] = 1129.46, ["Mega|Ride"] = 3175.56, ["Mega|Fly|Ride"] = 1293.59}},
    ["rbxassetid://3181727433"] = {name = "Dragon", prices = {["default"] = 3.92, ["Fly"] = 19.65, ["Ride"] = 15.44, ["Fly|Ride"] = 35.43, ["Neon"] = 24.54, ["Neon|Fly"] = 46.19, ["Neon|Ride"] = 32.83, ["Neon|Fly|Ride"] = 77.42, ["Mega"] = 120.95, ["Mega|Fly"] = 423.42, ["Mega|Ride"] = 140.44, ["Mega|Fly|Ride"] = 152.78}},
    ["rbxassetid://121496682360324"] = {name = "Sugar Axolotl", prices = {["default"] = 262.43, ["Ride"] = 315, ["Fly|Ride"] = 367.29, ["Neon|Ride"] = 2963.87, ["Neon|Fly|Ride"] = 1416.19, ["Mega"] = 10444.42, ["Mega|Fly|Ride"] = 5389.99}},
    ["rbxassetid://11694854226"] = {name = "Shetland Pony Light Brown", prices = {["default"] = 11.64, ["Ride"] = 28.6, ["Fly|Ride"] = 135.51, ["Neon"] = 240.3, ["Neon|Ride"] = 141.86, ["Mega"] = 706.05, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 702.19}},
    ["rbxassetid://4797806957"] = {name = "Golden Unicorn", prices = {["default"] = 3.92, ["Fly"] = 31.39, ["Ride"] = 15.65, ["Fly|Ride"] = 41.99, ["Neon"] = 27.22, ["Neon|Fly"] = 89.25, ["Neon|Ride"] = 33.79, ["Neon|Fly|Ride"] = 94.34, ["Mega"] = 333.45, ["Mega|Fly"] = 346.52, ["Mega|Ride"] = 395.9, ["Mega|Fly|Ride"] = 333.11}},
    ["rbxassetid://110822620060051"] = {name = "Frost Phoenix", prices = {["default"] = 78.68, ["Fly"] = 55.2, ["Ride"] = 78.75, ["Fly|Ride"] = 127.03, ["Neon"] = 249.38, ["Neon|Ride"] = 269.07, ["Neon|Fly|Ride"] = 262.42, ["Mega"] = 1369.74, ["Mega|Ride"] = 3080.34, ["Mega|Fly|Ride"] = 1242.72}},
    ["rbxassetid://13894724323"] = {name = "Billy Goat", prices = {["default"] = 12.71, ["Ride"] = 27.56, ["Fly|Ride"] = 115.5, ["Neon"] = 70.6, ["Neon|Ride"] = 92.44, ["Neon|Fly|Ride"] = 207.38, ["Mega"] = 656.25, ["Mega|Fly|Ride"] = 533.51}},
    ["rbxassetid://123037843357105"] = {name = "Glormy Leo", prices = {["default"] = 196.87, ["Fly"] = 245.44, ["Ride"] = 226.8, ["Fly|Ride"] = 252, ["Neon"] = 770.58, ["Neon|Ride"] = 647.83, ["Neon|Fly|Ride"] = 702.28, ["Mega"] = 6351.12, ["Mega|Fly|Ride"] = 2625}},
    ["rbxassetid://12479078933"] = {name = "Southeast Asia Egg", prices = {["default"] = 21.19}},
    ["rbxassetid://122739780018633"] = {name = "Quetzalcoatl", prices = {["default"] = 3.56, ["Fly"] = 18.38, ["Ride"] = 18.38, ["Fly|Ride"] = 45.94, ["Neon"] = 24.36, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 25.41, ["Neon|Fly|Ride"] = 211.72, ["Mega"] = 157.4, ["Mega|Fly"] = 224.56, ["Mega|Ride"] = 170.63, ["Mega|Fly|Ride"] = 236.24}},
    ["rbxassetid://70953296065239"] = {name = "Frostbite Bear", prices = {["default"] = 423.3, ["Ride"] = 472.08, ["Fly|Ride"] = 538.13, ["Neon"] = 2399.67, ["Neon|Ride"] = 1905.35, ["Neon|Fly|Ride"] = 1968.75, ["Mega"] = 9239.85, ["Mega|Ride"] = 51974.1, ["Mega|Fly|Ride"] = 6929.89}},
    ["rbxassetid://14978701948"] = {name = "Scarecrow Crow", prices = {["default"] = 7.88, ["Ride"] = 17.9, ["Fly|Ride"] = 70.88, ["Neon"] = 43.32, ["Neon|Fly"] = 141.86, ["Neon|Ride"] = 42.39, ["Neon|Fly|Ride"] = 210, ["Mega"] = 526.32, ["Mega|Fly"] = 1078.76, ["Mega|Ride"] = 528.22, ["Mega|Fly|Ride"] = 663.71}},
    ["rbxassetid://11191341630"] = {name = "Jousting Horse", prices = {["default"] = 105.11, ["Ride"] = 92.37, ["Fly|Ride"] = 187.31, ["Neon"] = 692.28, ["Neon|Ride"] = 536.68, ["Neon|Fly|Ride"] = 672.38, ["Mega|Ride"] = 6074.25, ["Mega|Fly|Ride"] = 1832.04}},
    ["rbxassetid://76801905892592"] = {name = "Royal Aztec Egg", prices = {["default"] = 32.7}},
    ["rbxassetid://98801943598121"] = {name = "Priceless Shrimp", prices = {["default"] = 17.35, ["Ride"] = 40.6, ["Fly|Ride"] = 105, ["Neon"] = 155.35, ["Neon|Ride"] = 247.7, ["Neon|Fly|Ride"] = 472.5, ["Mega"] = 550.45, ["Mega|Ride"] = 616.77, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://95214789806437"] = {name = "Aztec Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://18515755354"] = {name = "Cheetah", prices = {["default"] = 112.74, ["Ride"] = 139.74, ["Fly|Ride"] = 291.14, ["Neon"] = 562.93, ["Neon|Ride"] = 647.83, ["Neon|Fly|Ride"] = 571.61, ["Mega|Ride"] = 1905.35, ["Mega|Fly|Ride"] = 1837.5}},
    ["rbxassetid://18117855114"] = {name = "Corn Doggo", prices = {["default"] = 92.3, ["Fly"] = 184.21, ["Ride"] = 141.72, ["Fly|Ride"] = 154.83, ["Neon"] = 385.77, ["Neon|Ride"] = 312.06, ["Neon|Fly|Ride"] = 446.24, ["Mega"] = 1693.64, ["Mega|Ride"] = 1735.98, ["Mega|Fly|Ride"] = 1468.69}},
    ["rbxassetid://8972175010"] = {name = "Woodland Egg", prices = {["default"] = 45.45}},
    ["rbxassetid://3710823011"] = {name = "Golden Penguin", prices = {["default"] = 42.36, ["Fly"] = 56.39, ["Ride"] = 45.91, ["Fly|Ride"] = 72.12, ["Neon|Ride"] = 475.98, ["Neon|Fly|Ride"] = 275.23, ["Mega"] = 4234.09, ["Mega|Fly|Ride"] = 1216.69}},
    ["rbxassetid://136490701345923"] = {name = "Glormy Crab", prices = {["default"] = 3.94, ["Fly"] = 99.52, ["Ride"] = 21.15, ["Fly|Ride"] = 131.25, ["Neon"] = 22.32, ["Neon|Ride"] = 81.38, ["Neon|Fly|Ride"] = 226.53, ["Mega"] = 141.86, ["Mega|Fly"] = 267.75, ["Mega|Fly|Ride"] = 282.92}},
    ["rbxassetid://14782580581"] = {name = "Vampire Dragon", prices = {["default"] = 261.82, ["Fly"] = 317.62, ["Ride"] = 262.5, ["Fly|Ride"] = 262.5, ["Neon|Ride"] = 1226.85, ["Neon|Fly|Ride"] = 838.69, ["Mega|Fly|Ride"] = 4690.31}},
    ["rbxassetid://88405494856204"] = {name = "Solaris", prices = {["default"] = 45.15, ["Fly"] = 78.35, ["Ride"] = 52.47, ["Fly|Ride"] = 115.55, ["Neon"] = 229.68, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 293.46, ["Neon|Fly|Ride"] = 262.5, ["Mega|Fly|Ride"] = 1250.82}},
    ["rbxassetid://84468510887759"] = {name = "Orchid Butterfly", prices = {["default"] = 2962.8, ["Ride"] = 3090.9, ["Fly|Ride"] = 3084.38, ["Neon"] = 15404.23, ["Neon|Fly|Ride"] = 13230.45}},
    ["rbxassetid://11109286837"] = {name = "Lava Wolf", prices = {["default"] = 25.19, ["Fly"] = 226.53, ["Ride"] = 38.66, ["Fly|Ride"] = 105, ["Neon"] = 216.04, ["Neon|Ride"] = 223.13, ["Neon|Fly|Ride"] = 202.19, ["Mega"] = 1905.35, ["Mega|Ride"] = 1031.01, ["Mega|Fly|Ride"] = 988.67}},
    ["rbxassetid://12403863809"] = {name = "Albino Gorilla", prices = {["default"] = 59.01, ["Ride"] = 95.28, ["Fly|Ride"] = 87.72, ["Neon"] = 308.46, ["Neon|Ride"] = 359.91, ["Neon|Fly|Ride"] = 524.5, ["Mega"] = 6351.12, ["Mega|Ride"] = 1847.98, ["Mega|Fly|Ride"] = 1412.09}},
    ["rbxassetid://6060988121"] = {name = "Snow Owl", prices = {["default"] = 20.37, ["Fly"] = 47.22, ["Ride"] = 46.23, ["Fly|Ride"] = 85.32, ["Neon"] = 129.94, ["Neon|Ride"] = 111.56, ["Neon|Fly|Ride"] = 199.18, ["Mega"] = 2598.75, ["Mega|Fly|Ride"] = 588.45}},
    ["rbxassetid://112630556645658"] = {name = "Moon Egg", prices = {["default"] = 8.55}},
    ["rbxassetid://10357473556"] = {name = "Golden Chow-Chow", prices = {["default"] = 45.94, ["Ride"] = 42, ["Fly|Ride"] = 105, ["Neon"] = 196.88, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 278.41, ["Mega|Fly|Ride"] = 1651.3}},
    ["rbxassetid://5721843384"] = {name = "Fossil Egg", prices = {["default"] = 32.82}},
    ["rbxassetid://92775688228060"] = {name = "Papa Moose", prices = {["default"] = 230.03, ["Ride"] = 295.34, ["Fly|Ride"] = 341.24, ["Mega|Fly|Ride"] = 5646.16}},
    ["rbxassetid://12479991588"] = {name = "Frost Unicorn", prices = {["default"] = 656.25, ["Ride"] = 523.69, ["Fly|Ride"] = 577.5, ["Neon|Ride"] = 2823.09, ["Neon|Fly|Ride"] = 2381.68, ["Mega|Fly|Ride"] = 8327.38}},
    ["rbxassetid://9661880325"] = {name = "Zodiac Minion Egg", prices = {["default"] = 6.57}},
    ["rbxassetid://7126719832"] = {name = "Phoenix", prices = {["default"] = 23.44, ["Fly"] = 39.32, ["Ride"] = 35.76, ["Fly|Ride"] = 58.94, ["Neon"] = 194.31, ["Neon|Fly"] = 308.46, ["Neon|Ride"] = 163.02, ["Neon|Fly|Ride"] = 174.36, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 695.63}},
    ["rbxassetid://119386690822810"] = {name = "Royal Fairytale Egg", prices = {["default"] = 10.49}},
    ["rbxassetid://4440866299"] = {name = "Crow", prices = {["default"] = 4593.74, ["Ride"] = 5389.13, ["Fly|Ride"] = 3937.5, ["Neon|Fly|Ride"] = 9961.88, ["Mega|Fly|Ride"] = 40473.57}},
    ["rbxassetid://4797806531"] = {name = "Diamond Unicorn", prices = {["default"] = 4.87, ["Fly"] = 25.92, ["Ride"] = 20.67, ["Fly|Ride"] = 42, ["Neon"] = 57.18, ["Neon|Ride"] = 87.94, ["Neon|Fly|Ride"] = 154.88, ["Mega"] = 286.88, ["Mega|Ride"] = 1514.52, ["Mega|Fly|Ride"] = 417.38}},
    ["rbxassetid://88817325500927"] = {name = "Kraken", prices = {["default"] = 13.06, ["Fly"] = 79.41, ["Ride"] = 23.55, ["Fly|Ride"] = 77.8, ["Neon"] = 57.75, ["Neon|Ride"] = 69.69, ["Neon|Fly|Ride"] = 176.78, ["Mega"] = 706.05, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 1458.19}},
    ["rbxassetid://9490243442"] = {name = "Diamond King Penguin", prices = {["default"] = 138.5, ["Fly"] = 131.25, ["Ride"] = 112.87, ["Fly|Ride"] = 169.37, ["Neon|Fly|Ride"] = 579.03}},
    ["rbxassetid://107787284008278"] = {name = "Primal Kaijunior", prices = {["default"] = 9.03, ["Ride"] = 26.72, ["Fly|Ride"] = 141.86, ["Neon"] = 100.01, ["Neon|Ride"] = 166.62, ["Neon|Fly|Ride"] = 376.63, ["Mega"] = 1129.46, ["Mega|Ride"] = 682.5, ["Mega|Fly|Ride"] = 721.88}},
    ["rbxassetid://4506837037"] = {name = "Arctic Reindeer", prices = {["default"] = 1575, ["Fly"] = 2003.23, ["Ride"] = 1837.5, ["Fly|Ride"] = 1362.26, ["Neon|Ride"] = 5363.53, ["Neon|Fly|Ride"] = 3346.88, ["Mega|Fly|Ride"] = 10500}},
    ["rbxassetid://4184878149"] = {name = "Bat Dragon", prices = {["default"] = 27680.63, ["Ride"] = 24806.25, ["Fly|Ride"] = 22823.07, ["Neon|Ride"] = 65625, ["Neon|Fly|Ride"] = 76861.68, ["Mega"] = 210000, ["Mega|Fly|Ride"] = 189484.32}},
    ["rbxassetid://118641789458122"] = {name = "Gilded Snake", prices = {["default"] = 13.94, ["Fly"] = 393.75, ["Ride"] = 42.36, ["Fly|Ride"] = 100.53, ["Neon"] = 113.25, ["Neon|Ride"] = 105.88, ["Neon|Fly|Ride"] = 229.69, ["Mega"] = 825.66, ["Mega|Ride"] = 739.92, ["Mega|Fly|Ride"] = 1047.57}},
    ["rbxassetid://71844856693163"] = {name = "Purrowl", prices = {["default"] = 2.63, ["Fly"] = 70.93, ["Ride"] = 32.05, ["Fly|Ride"] = 74.82, ["Neon"] = 15.47, ["Neon|Fly"] = 56.43, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 115.43, ["Mega"] = 112.87, ["Mega|Ride"] = 164.75, ["Mega|Fly|Ride"] = 240.18}},
    ["rbxassetid://7195311687"] = {name = "Mythic Egg", prices = {["default"] = 21.19}},
    ["rbxassetid://102330087609546"] = {name = "Fire Mare", prices = {["default"] = 3.73, ["Ride"] = 20.79, ["Fly|Ride"] = 57.6, ["Neon"] = 40.15, ["Neon|Ride"] = 123.96, ["Neon|Fly|Ride"] = 463.32, ["Mega"] = 183.74, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 276.94}},
    ["rbxassetid://16659215347"] = {name = "Candyfloss Chick", prices = {["default"] = 706.05, ["Ride"] = 816.78, ["Fly|Ride"] = 732.38, ["Neon|Ride"] = 2079.48, ["Neon|Fly|Ride"] = 2491.13, ["Mega"] = 11291.23, ["Mega|Fly|Ride"] = 8268.75}},
    ["rbxassetid://9281950769"] = {name = "Sugar Glider", prices = {["default"] = 910.77, ["Ride"] = 887.25, ["Fly|Ride"] = 1022.44, ["Neon|Fly|Ride"] = 3295.32, ["Mega|Fly|Ride"] = 13407.21}},
    ["rbxassetid://15485137935"] = {name = "Fleur De Ice", prices = {["default"] = 17.09, ["Fly"] = 77.42, ["Ride"] = 32.82, ["Fly|Ride"] = 78.74, ["Neon"] = 94.42, ["Neon|Ride"] = 126, ["Neon|Fly|Ride"] = 210, ["Mega|Ride"] = 462.02, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://6498256269"] = {name = "Ocean Egg", prices = {["default"] = 29.87}},
    ["rbxassetid://8704877940"] = {name = "Lavender Dragon", prices = {["default"] = 61.99, ["Fly"] = 67.33, ["Ride"] = 59.06, ["Fly|Ride"] = 120.58, ["Neon|Ride"] = 339.41, ["Neon|Fly|Ride"] = 338.73, ["Mega|Fly|Ride"] = 1598.63}},
    ["rbxassetid://13685038182"] = {name = "Leviathan", prices = {["default"] = 45.61, ["Fly"] = 211.72, ["Ride"] = 66.94, ["Fly|Ride"] = 169.32, ["Neon"] = 336, ["Neon|Ride"] = 462.12, ["Neon|Fly|Ride"] = 770.38, ["Mega"] = 2133.16, ["Mega|Ride"] = 1693.64, ["Mega|Fly|Ride"] = 1031.01}},
    ["rbxassetid://4797806358"] = {name = "Diamond Dragon", prices = {["default"] = 2.1, ["Fly"] = 21.19, ["Ride"] = 16.7, ["Fly|Ride"] = 38.03, ["Neon"] = 34.13, ["Neon|Fly"] = 123.63, ["Neon|Ride"] = 56.44, ["Neon|Fly|Ride"] = 94.5, ["Mega"] = 282.63, ["Mega|Ride"] = 354.59, ["Mega|Fly|Ride"] = 378}},
    ["rbxassetid://5862774327"] = {name = "Cerberus", prices = {["default"] = 59.83, ["Fly"] = 77.42, ["Ride"] = 64.37, ["Fly|Ride"] = 98.44, ["Neon"] = 1129.46, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 244.37, ["Mega|Fly|Ride"] = 1010.63}},
    ["rbxassetid://74012786571707"] = {name = "Three Blind Mice", prices = {["default"] = 3.67, ["Ride"] = 35.32, ["Fly|Ride"] = 92.11, ["Neon"] = 19.69, ["Neon|Ride"] = 76.22, ["Neon|Fly|Ride"] = 185.07, ["Mega"] = 123.2, ["Mega|Fly"] = 338.73, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 369.62}},
    ["rbxassetid://15931348363"] = {name = "Criosphinx", prices = {["default"] = 12.81, ["Fly"] = 31.21, ["Ride"] = 27.54, ["Fly|Ride"] = 84.69, ["Neon"] = 157.5, ["Neon|Ride"] = 111.57, ["Neon|Fly|Ride"] = 210, ["Mega"] = 1050, ["Mega|Fly|Ride"] = 577.97}},
    ["rbxassetid://118278167134251"] = {name = "Influencer Gibbon", prices = {["default"] = 25.43, ["Ride"] = 57.18, ["Fly|Ride"] = 114.34, ["Neon"] = 211.72, ["Neon|Ride"] = 282.63, ["Neon|Fly|Ride"] = 563.15, ["Mega"] = 303.8, ["Mega|Fly|Ride"] = 703.13}},
    ["rbxassetid://17059982206"] = {name = "Dimorphodon", prices = {["default"] = 12.37, ["Fly"] = 31.76, ["Ride"] = 40.53, ["Fly|Ride"] = 49.65, ["Neon"] = 103.69, ["Neon|Ride"] = 90.92, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 1058.53, ["Mega|Ride"] = 463.64, ["Mega|Fly|Ride"] = 453.06}},
    ["rbxassetid://119212313534429"] = {name = "Giant Panda", prices = {["default"] = 5197.56, ["Ride"] = 4856.25, ["Fly|Ride"] = 4559.63, ["Neon"] = 35284.68, ["Neon|Fly|Ride"] = 19687.5}},
    ["rbxassetid://6060998707"] = {name = "Frost Fury", prices = {["default"] = 203.7, ["Fly"] = 242.82, ["Ride"] = 174.57, ["Fly|Ride"] = 229.43, ["Neon"] = 525, ["Neon|Ride"] = 472.5, ["Neon|Fly|Ride"] = 563.07, ["Mega|Fly|Ride"] = 1830.78}},
    ["rbxassetid://88882779021298"] = {name = "Kitty Bat", prices = {["default"] = 20.9, ["Fly"] = 46.25, ["Ride"] = 43.2, ["Fly|Ride"] = 87.71, ["Neon"] = 65.63, ["Neon|Fly"] = 104.3, ["Neon|Ride"] = 76.13, ["Neon|Fly|Ride"] = 140.44, ["Mega"] = 236.25, ["Mega|Ride"] = 234.26, ["Mega|Fly|Ride"] = 354.59}},
    ["rbxassetid://16441372760"] = {name = "Diamond Mahi Mahi", prices = {["default"] = 2.37, ["Ride"] = 20.79, ["Fly|Ride"] = 84.69, ["Neon"] = 18.38, ["Neon|Ride"] = 105.05, ["Mega"] = 139.74}},
    ["rbxassetid://3199974169"] = {name = "Royal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://84714602656867"] = {name = "Slimingo", prices = {["default"] = 30.09, ["Fly"] = 123.63, ["Ride"] = 57.14, ["Fly|Ride"] = 122.8, ["Neon"] = 99.52, ["Neon|Fly"] = 331.57, ["Neon|Ride"] = 125.21, ["Neon|Fly|Ride"] = 261.13, ["Mega"] = 320.77, ["Mega|Ride"] = 351.44, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://3409443710"] = {name = "Giraffe", prices = {["default"] = 18571.88, ["Ride"] = 10500, ["Fly|Ride"] = 10893.75, ["Neon|Fly|Ride"] = 23625, ["Mega|Fly|Ride"] = 131250}},
    ["rbxassetid://121215031043780"] = {name = "Velocirooster", prices = {["default"] = 127.31, ["Fly"] = 240.3, ["Ride"] = 131.24, ["Fly|Ride"] = 229.69, ["Neon"] = 1386.33, ["Neon|Ride"] = 1050, ["Neon|Fly|Ride"] = 1073.36, ["Mega"] = 2963.87, ["Mega|Fly|Ride"] = 2309.97}},
    ["rbxassetid://5067925034"] = {name = "Ninja Monkey", prices = {["default"] = 42.37, ["Fly"] = 459.38, ["Ride"] = 47.24, ["Fly|Ride"] = 65.63, ["Neon|Fly"] = 462.12, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 282.63, ["Mega|Fly|Ride"] = 1847.98}},
    ["rbxassetid://10618035564"] = {name = "Baku", prices = {["default"] = 7.54, ["Ride"] = 25.23, ["Fly|Ride"] = 70.86, ["Neon"] = 72.19, ["Neon|Ride"] = 79.43, ["Neon|Fly|Ride"] = 139.74, ["Mega"] = 197.95, ["Mega|Ride"] = 211.66, ["Mega|Fly|Ride"] = 380.63}},
    ["rbxassetid://13665641282"] = {name = "Shark Puppy", prices = {["default"] = 334.25, ["Fly"] = 846.83, ["Ride"] = 365.39, ["Fly|Ride"] = 449.39, ["Neon"] = 1312.5, ["Neon|Ride"] = 1050, ["Neon|Fly|Ride"] = 1337.07, ["Mega"] = 4233.39, ["Mega|Fly|Ride"] = 5087.33}},
    ["rbxassetid://119447343321908"] = {name = "Tealwood Monster", prices = {["default"] = 5.76, ["Fly"] = 57.75, ["Ride"] = 34.54, ["Fly|Ride"] = 78.75, ["Neon"] = 20.98, ["Neon|Ride"] = 132.57, ["Mega"] = 115.54, ["Mega|Fly"] = 278.37, ["Mega|Ride"] = 154.79, ["Mega|Fly|Ride"] = 294.29}},
    ["rbxassetid://85568505745239"] = {name = "Latte Kitsune", prices = {["default"] = 96.24, ["Fly"] = 97.1, ["Ride"] = 118.01, ["Fly|Ride"] = 164.07, ["Neon"] = 447.09, ["Neon|Ride"] = 356.65, ["Neon|Fly|Ride"] = 360.94, ["Mega"] = 2157.52, ["Mega|Fly|Ride"] = 1553.48}},
    ["rbxassetid://3181727727"] = {name = "Griffin", prices = {["default"] = 8.48, ["Fly"] = 11.82, ["Ride"] = 15.89, ["Fly|Ride"] = 28.6, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 77.42, ["Mega"] = 2540.46, ["Mega|Fly|Ride"] = 351.75}},
    ["rbxassetid://4822753215"] = {name = "Golden Egg", prices = {["default"] = 6.45}},
    ["rbxassetid://116463571924920"] = {name = "Prismatic Butterfly", prices = {["default"] = 76.13, ["Ride"] = 96.34, ["Fly|Ride"] = 525, ["Neon"] = 423.42, ["Neon|Fly"] = 1693.64, ["Neon|Ride"] = 308.46, ["Neon|Fly|Ride"] = 565.26, ["Mega|Ride"] = 2231.25, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://8596153183"] = {name = "Chameleon", prices = {["default"] = 11.39, ["Ride"] = 27.57, ["Fly|Ride"] = 78.02, ["Neon"] = 89.61, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 656.3, ["Mega|Ride"] = 511.88, ["Mega|Fly|Ride"] = 590.05}},
    ["rbxassetid://110774856122162"] = {name = "Gemstone Egg", prices = {["default"] = 24.77}},
    ["rbxassetid://14892649590"] = {name = "Dire Stag", prices = {["default"] = 18.69, ["Fly"] = 210, ["Ride"] = 30.55, ["Fly|Ride"] = 138.65, ["Neon"] = 154.83, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 210.1, ["Mega"] = 1543.5, ["Mega|Ride"] = 905.05, ["Mega|Fly|Ride"] = 597.19}},
    ["rbxassetid://106744890070136"] = {name = "Oakee Wizard", prices = {["default"] = 3.68, ["Ride"] = 31.21, ["Neon"] = 19.62, ["Neon|Ride"] = 138.68, ["Neon|Fly|Ride"] = 211.72, ["Mega"] = 108.94, ["Mega|Ride"] = 253, ["Mega|Fly|Ride"] = 395.73}},
    ["rbxassetid://9938967576"] = {name = "Chocolate Chow-Chow", prices = {["default"] = 10.4, ["Ride"] = 19.69, ["Fly|Ride"] = 76.39, ["Neon"] = 49.77, ["Neon|Ride"] = 138.65, ["Neon|Fly|Ride"] = 282.63, ["Mega"] = 696.52, ["Mega|Ride"] = 616.77, ["Mega|Fly|Ride"] = 468.57}},
    ["rbxassetid://9174893483"] = {name = "Mechapup", prices = {["default"] = 246.75, ["Ride"] = 288.75, ["Fly|Ride"] = 321.55, ["Neon|Fly|Ride"] = 787.5, ["Mega"] = 6351.12, ["Mega|Fly|Ride"] = 8891.57}},
    ["rbxassetid://15292843858"] = {name = "Mecha Meow", prices = {["default"] = 31.47, ["Ride"] = 42.3, ["Fly|Ride"] = 129.15, ["Neon"] = 253.32, ["Neon|Ride"] = 183.72, ["Mega"] = 845.77, ["Mega|Ride"] = 590.63, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://15931200262"] = {name = "Cactus Friend", prices = {["default"] = 43.72, ["Ride"] = 57.18, ["Fly|Ride"] = 94.5, ["Neon"] = 141.86, ["Neon|Fly"] = 197.95, ["Neon|Ride"] = 131.14, ["Neon|Fly|Ride"] = 189, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 762.3}},
    ["rbxassetid://127221459636244"] = {name = "Strawberry Shortcake Ducky", prices = {["default"] = 16.53, ["Fly"] = 123.63, ["Ride"] = 47.25, ["Fly|Ride"] = 120.75, ["Neon"] = 72.19, ["Neon|Fly"] = 231.07, ["Neon|Ride"] = 124.88, ["Neon|Fly|Ride"] = 154.79, ["Mega"] = 367.4, ["Mega|Ride"] = 336, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://4470748644"] = {name = "Frost Dragon", prices = {["default"] = 11287.5, ["Fly"] = 10783.16, ["Ride"] = 11089.32, ["Fly|Ride"] = 7347.38, ["Neon|Fly|Ride"] = 13453.13, ["Mega|Fly|Ride"] = 39617.19}},
    ["rbxassetid://15365667976"] = {name = "Chocolate Chip Bat Dragon", prices = {["default"] = 1386.32, ["Fly"] = 1279.69, ["Ride"] = 1155, ["Fly|Ride"] = 1207.5, ["Neon"] = 7702.12, ["Neon|Fly|Ride"] = 3222.19, ["Mega|Fly|Ride"] = 14783.76}},
    ["rbxassetid://16898343164"] = {name = "Pirate Ghost Capuchin Monkey", prices = {["default"] = 334.69, ["Ride"] = 400.88, ["Fly|Ride"] = 549.39, ["Neon"] = 1411.34, ["Neon|Ride"] = 1143.21, ["Neon|Fly|Ride"] = 1354.92, ["Mega"] = 14437.5, ["Mega|Fly|Ride"] = 6069.56}},
    ["rbxassetid://6404812772"] = {name = "Golden Ladybug", prices = {["default"] = 7.87, ["Fly"] = 22.05, ["Ride"] = 15.89, ["Fly|Ride"] = 39.38, ["Neon|Ride"] = 104.81, ["Neon|Fly|Ride"] = 196.9, ["Mega|Fly|Ride"] = 523.98}},
    ["rbxassetid://95029455226760"] = {name = "Easter Bunny", prices = {["default"] = 4.54, ["Ride"] = 26.23, ["Fly|Ride"] = 46.23, ["Neon"] = 20.41, ["Neon|Ride"] = 57.18, ["Neon|Fly|Ride"] = 197.95, ["Mega"] = 130.68, ["Mega|Ride"] = 131.24, ["Mega|Fly|Ride"] = 216.57}},
    ["rbxassetid://5307473113"] = {name = "Kitsune", prices = {["default"] = 19.5, ["Fly"] = 39.32, ["Ride"] = 37.37, ["Fly|Ride"] = 74.89, ["Neon"] = 159.85, ["Neon|Fly"] = 211.72, ["Neon|Ride"] = 131.24, ["Neon|Fly|Ride"] = 131.15, ["Mega|Fly|Ride"] = 523.69}},
    ["rbxassetid://4797806780"] = {name = "Golden Dragon", prices = {["default"] = 2.5, ["Fly"] = 15.04, ["Ride"] = 12.33, ["Fly|Ride"] = 28.55, ["Neon"] = 19.63, ["Neon|Fly"] = 42.36, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 84, ["Mega"] = 168.32, ["Mega|Ride"] = 231.02, ["Mega|Fly|Ride"] = 255.94}},
    ["rbxassetid://135649428081307"] = {name = "Sakura Spirit", prices = {["default"] = 243.52, ["Fly"] = 293.45, ["Ride"] = 229.69, ["Fly|Ride"] = 288.23, ["Neon|Ride"] = 1084.8, ["Neon|Fly|Ride"] = 892.5, ["Mega|Fly|Ride"] = 3953.58}},
    ["rbxassetid://11109110190"] = {name = "White Amazon", prices = {["default"] = 11.82, ["Fly"] = 20.12, ["Ride"] = 31.49, ["Fly|Ride"] = 50.85, ["Neon"] = 121.23, ["Neon|Ride"] = 105.88, ["Neon|Fly|Ride"] = 125.99, ["Mega|Ride"] = 579.03, ["Mega|Fly|Ride"] = 524.99}},
    ["rbxassetid://9475753542"] = {name = "Golden Albatross", prices = {["default"] = 7.88, ["Fly"] = 27.54, ["Ride"] = 15.75, ["Fly|Ride"] = 32.82, ["Neon"] = 31.21, ["Neon|Fly"] = 113.27, ["Neon|Ride"] = 99.52, ["Neon|Fly|Ride"] = 84.69, ["Mega"] = 1575, ["Mega|Ride"] = 536.68, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://12778628831"] = {name = "Emperor Gorilla", prices = {["default"] = 423.42, ["Fly"] = 656.25, ["Ride"] = 484.32, ["Fly|Ride"] = 423.41, ["Neon"] = 1270.24, ["Mega|Ride"] = 17403.25, ["Mega|Fly|Ride"] = 7409.64}},
    ["rbxassetid://13672542902"] = {name = "Hot Doggo", prices = {["default"] = 1155, ["Ride"] = 1290.19, ["Fly|Ride"] = 1168.13, ["Neon"] = 4953.88, ["Neon|Fly|Ride"] = 3570, ["Mega|Fly|Ride"] = 12702.23}},
    ["rbxassetid://8070897995"] = {name = "Ice Golem", prices = {["default"] = 55.13, ["Fly"] = 70.94, ["Ride"] = 65.58, ["Fly|Ride"] = 77.16, ["Neon"] = 503.88, ["Neon|Ride"] = 414.75, ["Neon|Fly|Ride"] = 281.58, ["Mega|Fly|Ride"] = 1385.99}},
    ["rbxassetid://128225904426926"] = {name = "Rose Dragon", prices = {["default"] = 162.04, ["Fly"] = 185.28, ["Ride"] = 164.82, ["Fly|Ride"] = 208.68, ["Neon"] = 635.13, ["Neon|Fly"] = 739.38, ["Neon|Ride"] = 892.5, ["Neon|Fly|Ride"] = 646.43, ["Mega|Fly|Ride"] = 3448.67}},
    ["rbxassetid://13883274830"] = {name = "Pirate Hermit Crab", prices = {["default"] = 21.06, ["Ride"] = 56.11, ["Fly|Ride"] = 70.94, ["Neon"] = 263.48, ["Neon|Ride"] = 249.54, ["Mega|Ride"] = 924, ["Mega|Fly|Ride"] = 988.67}},
    ["rbxassetid://95213400890066"] = {name = "Diamond Hummingbird", prices = {["default"] = 141.75, ["Ride"] = 176.78, ["Fly|Ride"] = 597.19, ["Neon"] = 1058.53, ["Neon|Fly|Ride"] = 1058.53, ["Mega|Fly|Ride"] = 4234.09}},
    ["rbxassetid://10453528102"] = {name = "Diamond Butterfly", prices = {["default"] = 1443.75, ["Fly"] = 1688.35, ["Ride"] = 1258.67, ["Fly|Ride"] = 1552.87, ["Mega|Fly|Ride"] = 31109.4}},
    ["rbxassetid://12778628650"] = {name = "Astronaut Gorilla", prices = {["default"] = 57.18, ["Ride"] = 65.63, ["Fly|Ride"] = 268.89, ["Neon"] = 284.81, ["Neon|Ride"] = 328.13, ["Mega"] = 1977.32, ["Mega|Ride"] = 2328.76, ["Mega|Fly|Ride"] = 1871.48}},
    ["rbxassetid://4708551306"] = {name = "Kangaroo", prices = {["default"] = 590.63, ["Fly"] = 675.93, ["Ride"] = 549.13, ["Fly|Ride"] = 574.33, ["Neon|Fly|Ride"] = 1109.07, ["Mega|Fly|Ride"] = 2754.94}},
    ["rbxassetid://9542440966"] = {name = "Capricorn", prices = {["default"] = 30.8, ["Fly"] = 48.57, ["Ride"] = 39.22, ["Fly|Ride"] = 78.73, ["Neon"] = 211.72, ["Neon|Ride"] = 513.45, ["Neon|Fly|Ride"] = 196.88, ["Mega|Fly|Ride"] = 947.39}},
    ["rbxassetid://9678195673"] = {name = "Ancient Dragon", prices = {["default"] = 2.6, ["Fly"] = 20.83, ["Ride"] = 13.13, ["Fly|Ride"] = 36.72, ["Neon"] = 13.13, ["Neon|Fly"] = 46.1, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 78.73, ["Mega"] = 141.1, ["Mega|Ride"] = 165.93, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://132388343771587"] = {name = "Kelp Captain", prices = {["default"] = 52.5, ["Ride"] = 56.44, ["Fly|Ride"] = 252, ["Neon"] = 598.5, ["Neon|Ride"] = 423.42, ["Mega"] = 1385.99, ["Mega|Fly|Ride"] = 1375.02}},
    ["rbxassetid://15148532648"] = {name = "Werewolf", prices = {["default"] = 437.07, ["Fly"] = 577.97, ["Ride"] = 450.19, ["Fly|Ride"] = 498.74, ["Neon|Ride"] = 1595.21, ["Neon|Fly|Ride"] = 1378.13, ["Mega|Fly|Ride"] = 6210.33}},
    ["rbxassetid://86323568215409"] = {name = "Tortoiseshell Guinea Pig", prices = {["default"] = 536.13, ["Ride"] = 574.88, ["Fly|Ride"] = 787.5, ["Neon"] = 3530.17, ["Neon|Fly|Ride"] = 2823.09, ["Mega|Fly|Ride"] = 10710.11}},
    ["rbxassetid://5973019152"] = {name = "Robo Dog", prices = {["default"] = 8.65, ["Fly"] = 15.73, ["Ride"] = 18.63, ["Fly|Ride"] = 32.28, ["Neon"] = 143.98, ["Neon|Ride"] = 83.61, ["Neon|Fly|Ride"] = 131.25, ["Mega|Fly|Ride"] = 392.44}},
    ["rbxassetid://7734928470"] = {name = "Halloween Golden Mummy Cat", prices = {["default"] = 6.57, ["Ride"] = 23.3, ["Fly|Ride"] = 59.07, ["Neon"] = 69.87, ["Neon|Ride"] = 81.96, ["Neon|Fly|Ride"] = 423.42, ["Mega"] = 706.05, ["Mega|Ride"] = 453.06, ["Mega|Fly|Ride"] = 476.35}},
    ["rbxassetid://137429532189183"] = {name = "Fire Stallion", prices = {["default"] = 2.1, ["Ride"] = 17.18, ["Fly|Ride"] = 50.59, ["Neon"] = 17.73, ["Neon|Fly"] = 70.94, ["Neon|Ride"] = 35.6, ["Neon|Fly|Ride"] = 188.99, ["Mega"] = 109.99, ["Mega|Ride"] = 131.15, ["Mega|Fly|Ride"] = 262.48}},
    ["rbxassetid://7215324578"] = {name = "Axolotl", prices = {["default"] = 31.21, ["Fly"] = 50.51, ["Ride"] = 31.7, ["Fly|Ride"] = 70.93, ["Neon"] = 308.46, ["Neon|Ride"] = 249.38, ["Neon|Fly|Ride"] = 202.13, ["Mega|Fly|Ride"] = 786.72}},
    ["rbxassetid://111805565268081"] = {name = "Black Widow", prices = {["default"] = 19.69, ["Ride"] = 60.35, ["Fly|Ride"] = 525, ["Neon"] = 258.23, ["Neon|Ride"] = 406.88, ["Neon|Fly|Ride"] = 695.63, ["Mega"] = 1385.99, ["Mega|Ride"] = 985.5, ["Mega|Fly|Ride"] = 1443.75}},
    ["rbxassetid://103653773461193"] = {name = "Sunglider", prices = {["default"] = 11.71, ["Fly"] = 52.5, ["Ride"] = 23.63, ["Fly|Ride"] = 84, ["Neon"] = 65.62, ["Neon|Fly"] = 97.06, ["Neon|Ride"] = 67.76, ["Neon|Fly|Ride"] = 171.39, ["Mega"] = 656.25, ["Mega|Ride"] = 223.13, ["Mega|Fly|Ride"] = 371.44}},
    ["rbxassetid://6498256069"] = {name = "Shark", prices = {["default"] = 27.44, ["Fly"] = 70.94, ["Ride"] = 33.91, ["Fly|Ride"] = 62.95, ["Neon"] = 185.07, ["Neon|Ride"] = 215.96, ["Neon|Fly|Ride"] = 216.57, ["Mega"] = 2100, ["Mega|Ride"] = 1201.19, ["Mega|Fly|Ride"] = 775.77}},
    ["rbxassetid://8663440945"] = {name = "Lunar Gold Tiger", prices = {["default"] = 2.1, ["Fly"] = 21.19, ["Ride"] = 15.7, ["Fly|Ride"] = 32.48, ["Neon"] = 17.07, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 105, ["Mega"] = 247.19, ["Mega|Ride"] = 462.02, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://94185217299816"] = {name = "Dracula Parrot", prices = {["default"] = 3.92, ["Fly"] = 17.07, ["Ride"] = 22.93, ["Fly|Ride"] = 53.16, ["Neon"] = 22.97, ["Neon|Fly"] = 154.83, ["Neon|Ride"] = 41.97, ["Neon|Fly|Ride"] = 144.37, ["Mega"] = 231.02, ["Mega|Fly"] = 1129.46, ["Mega|Ride"] = 182.44, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://4621220431"] = {name = "Golden Rat", prices = {["default"] = 25.44, ["Fly"] = 60.38, ["Ride"] = 35.89, ["Fly|Ride"] = 52.41, ["Neon"] = 360.94, ["Neon|Ride"] = 211.62, ["Neon|Fly|Ride"] = 206.43, ["Mega|Fly|Ride"] = 1076.25}},
    ["rbxassetid://11506045996"] = {name = "Strawberry Shortcake Bat Dragon", prices = {["default"] = 1666.88, ["Fly"] = 1575, ["Ride"] = 1181.25, ["Fly|Ride"] = 1286.25, ["Neon"] = 4775.86, ["Neon|Fly|Ride"] = 3018.75, ["Mega|Ride"] = 20502.06, ["Mega|Fly|Ride"] = 9187.5}},
    ["rbxassetid://11758583912"] = {name = "Winged Tiger", prices = {["default"] = 405.57, ["Fly"] = 536.68, ["Ride"] = 443.63, ["Fly|Ride"] = 459.38, ["Neon"] = 3081.09, ["Neon|Ride"] = 1706.25, ["Neon|Fly|Ride"] = 1443.75, ["Mega|Fly|Ride"] = 7218.75}},
    ["rbxassetid://101160794933271"] = {name = "Matcha Cat", prices = {["default"] = 208.48, ["Ride"] = 262.5, ["Fly|Ride"] = 402.25, ["Neon"] = 879.38, ["Neon|Ride"] = 1128.4, ["Neon|Fly|Ride"] = 1050, ["Mega"] = 5292.6, ["Mega|Fly|Ride"] = 4783.46}},
    ["rbxassetid://13892790514"] = {name = "Urban Egg", prices = {["default"] = 41.64}},
    ["rbxassetid://13104109574"] = {name = "Spinosaurus", prices = {["default"] = 19.09, ["Fly"] = 65.63, ["Ride"] = 31.34, ["Fly|Ride"] = 131.25, ["Neon|Ride"] = 169.37, ["Neon|Fly|Ride"] = 418.98, ["Mega"] = 1217.36, ["Mega|Fly|Ride"] = 1231.12}},
    ["rbxassetid://4115248712"] = {name = "Shadow Dragon", prices = {["default"] = 29638.53, ["Fly"] = 20998.69, ["Ride"] = 34781.25, ["Fly|Ride"] = 15748.69, ["Neon|Fly|Ride"] = 36748.69, ["Mega|Fly|Ride"] = 89250}},
    ["rbxassetid://71457697470071"] = {name = "Arctic Dusk Dragon", prices = {["default"] = 170.46, ["Fly"] = 239.24, ["Ride"] = 208.01, ["Fly|Ride"] = 250.51, ["Neon"] = 714.51, ["Neon|Fly"] = 1088.27, ["Neon|Ride"] = 593.25, ["Neon|Fly|Ride"] = 610.32, ["Mega"] = 6351.12, ["Mega|Ride"] = 3810.69, ["Mega|Fly|Ride"] = 2021.25}},
    ["rbxassetid://8566683457"] = {name = "Giant Gold Scarab", prices = {["default"] = 154.83, ["Ride"] = 353.56, ["Fly|Ride"] = 262.5, ["Neon|Fly|Ride"] = 1694.79}},
    ["rbxassetid://16116063171"] = {name = "Rainbow Dragon", prices = {["default"] = 99.75, ["Fly"] = 423.42, ["Ride"] = 102.74, ["Fly|Ride"] = 170.99, ["Neon"] = 480.58, ["Neon|Ride"] = 316.31, ["Neon|Fly|Ride"] = 358.38, ["Mega"] = 1946.97, ["Mega|Fly|Ride"] = 2104.71}},
    ["rbxassetid://9938967130"] = {name = "Black Chow-Chow", prices = {["default"] = 12.37, ["Fly"] = 57.18, ["Ride"] = 32.92, ["Fly|Ride"] = 83.56, ["Neon"] = 98.75, ["Neon|Ride"] = 126.24, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 622.13, ["Mega|Fly|Ride"] = 501.38}},
    ["rbxassetid://116467943923352"] = {name = "Haetae", prices = {["default"] = 3929.51, ["Ride"] = 3570, ["Fly|Ride"] = 3675, ["Neon|Ride"] = 13690.9, ["Neon|Fly|Ride"] = 9843.75}},
    ["rbxassetid://6531232495"] = {name = "Peacock", prices = {["default"] = 24.41, ["Fly"] = 43.32, ["Ride"] = 26.23, ["Fly|Ride"] = 49.88, ["Neon"] = 436.12, ["Neon|Ride"] = 120.17, ["Neon|Fly|Ride"] = 150.94, ["Mega|Fly|Ride"] = 564.38}},
    ["rbxassetid://12557346746"] = {name = "Naga Dragon", prices = {["default"] = 19.69, ["Fly"] = 53.16, ["Ride"] = 36.23, ["Fly|Ride"] = 97.13, ["Neon|Ride"] = 196.9, ["Neon|Fly|Ride"] = 489.22, ["Mega|Fly|Ride"] = 1680}},
    ["rbxassetid://127697654557674"] = {name = "Candicorn", prices = {["default"] = 511.88, ["Ride"] = 509.25, ["Fly|Ride"] = 590.63, ["Neon"] = 1469.53, ["Neon|Ride"] = 1375.39, ["Neon|Fly|Ride"] = 1375.5, ["Mega|Ride"] = 5782.7, ["Mega|Fly|Ride"] = 3854.82}},
    ["rbxassetid://4281674580"] = {name = "King Bee", prices = {["default"] = 11.08, ["Fly"] = 23.14, ["Ride"] = 19.98, ["Fly|Ride"] = 35.43, ["Neon"] = 101.63, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 104.99, ["Mega"] = 529.27, ["Mega|Fly|Ride"] = 499.64}},
    ["rbxassetid://17822543288"] = {name = "Blue Betta Fish", prices = {["default"] = 10.12, ["Ride"] = 65.63, ["Fly|Ride"] = 48.7, ["Neon"] = 30.85, ["Neon|Ride"] = 111.57, ["Mega|Fly|Ride"] = 840}},
    ["rbxassetid://102300026415493"] = {name = "Moose Calf", prices = {["default"] = 113.11, ["Fly"] = 231.07, ["Ride"] = 124.68, ["Fly|Ride"] = 165.37, ["Neon"] = 924.21, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 577.5, ["Mega|Fly|Ride"] = 1968.75}},
    ["rbxassetid://78419574214060"] = {name = "Christmas Spirit", prices = {["default"] = 15.26, ["Fly"] = 92.92, ["Ride"] = 82.58, ["Fly|Ride"] = 134.46, ["Neon"] = 83.93, ["Neon|Ride"] = 93.35, ["Neon|Fly|Ride"] = 144.38, ["Mega"] = 195.38, ["Mega|Fly"] = 324.98, ["Mega|Ride"] = 221.82, ["Mega|Fly|Ride"] = 353.07}},
    ["rbxassetid://130642623661179"] = {name = "Cryptid", prices = {["default"] = 3689.88, ["Ride"] = 3648.75, ["Fly|Ride"] = 3143.44, ["Neon"] = 10585.19, ["Neon|Ride"] = 16945.36, ["Neon|Fly|Ride"] = 8203.13, ["Mega"] = 63511.12, ["Mega|Fly|Ride"] = 35988.6}},
    ["rbxassetid://101130894252942"] = {name = "Peach Owl", prices = {["default"] = 40.43, ["Fly"] = 209.79, ["Ride"] = 42.36, ["Fly|Ride"] = 82.58, ["Neon"] = 196.88, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 315, ["Mega|Ride"] = 1078.76, ["Mega|Fly|Ride"] = 846.83}},
    ["rbxassetid://4440866649"] = {name = "Owl", prices = {["default"] = 6930.04, ["Ride"] = 7763.2, ["Fly|Ride"] = 5840.52, ["Neon|Fly|Ride"] = 15730.32, ["Mega|Fly|Ride"] = 61112.52}},
    ["rbxassetid://6836687169"] = {name = "Golden Griffin", prices = {["default"] = 2.5, ["Fly"] = 16.84, ["Ride"] = 11.24, ["Fly|Ride"] = 26.17, ["Neon"] = 22.32, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 28.25, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 156.68, ["Mega|Ride"] = 163.02, ["Mega|Fly|Ride"] = 245.59}},
    ["rbxassetid://76198828333546"] = {name = "Hippogriff", prices = {["default"] = 17.05, ["Fly"] = 19.69, ["Ride"] = 21.19, ["Fly|Ride"] = 49.69, ["Neon|Fly"] = 418.14, ["Neon|Ride"] = 565.26, ["Neon|Fly|Ride"] = 177.19, ["Mega|Ride"] = 1305.3, ["Mega|Fly|Ride"] = 905.05}},
    ["rbxassetid://112567270488274"] = {name = "Crystal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://10695038557"] = {name = "Maneki-Neko", prices = {["default"] = 8.24, ["Ride"] = 19.46, ["Fly|Ride"] = 91.88, ["Neon"] = 104.3, ["Neon|Ride"] = 141.86, ["Neon|Fly|Ride"] = 194.06, ["Mega"] = 683.43, ["Mega|Ride"] = 759.4, ["Mega|Fly|Ride"] = 748.13}},
    ["rbxassetid://16911441596"] = {name = "Royal Capuchin Monkey", prices = {["default"] = 31.76, ["Fly"] = 112.22, ["Ride"] = 40.45, ["Fly|Ride"] = 57.75, ["Neon"] = 105, ["Neon|Ride"] = 161.76, ["Neon|Fly|Ride"] = 142.16, ["Mega"] = 735, ["Mega|Ride"] = 1693.64, ["Mega|Fly|Ride"] = 584.07}},
    ["rbxassetid://6963387165"] = {name = "Cobra", prices = {["default"] = 10.5, ["Fly"] = 18.14, ["Ride"] = 19.3, ["Fly|Ride"] = 31.24, ["Neon"] = 115.55, ["Neon|Ride"] = 97.39, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 1130.52, ["Mega|Fly|Ride"] = 616.77}},
    ["rbxassetid://3409444171"] = {name = "Safari Egg", prices = {["default"] = 7875}},
    ["rbxassetid://3743740864"] = {name = "Jungle Egg", prices = {["default"] = 2623.69}},
    ["rbxassetid://10321884333"] = {name = "Japan Egg", prices = {["default"] = 18.38}},
    ["rbxassetid://11109117895"] = {name = "Diamond Amazon", prices = {["default"] = 168, ["Fly"] = 324.98, ["Ride"] = 301.88, ["Fly|Ride"] = 210.66, ["Neon|Ride"] = 1765.63, ["Neon|Fly|Ride"] = 1541.13}},
    ["rbxassetid://102144672439627"] = {name = "Berry Cool Cube", prices = {["default"] = 15.73, ["Fly"] = 131.28, ["Ride"] = 29.12, ["Fly|Ride"] = 57.15, ["Neon"] = 118.12, ["Neon|Ride"] = 169.37, ["Neon|Fly|Ride"] = 207.38, ["Mega"] = 635.13, ["Mega|Ride"] = 472.5, ["Mega|Fly|Ride"] = 485.63}},
    ["rbxassetid://17183502626"] = {name = "Garden Egg", prices = {["default"] = 10.44}},
    ["rbxassetid://16722909609"] = {name = "Striped Eggy", prices = {["default"] = 4.23, ["Ride"] = 105, ["Fly|Ride"] = 57.18, ["Neon"] = 262.5, ["Neon|Ride"] = 28.88, ["Mega"] = 1050, ["Mega|Fly|Ride"] = 846.83}},
    ["rbxassetid://4440866155"] = {name = "Farm Egg", prices = {["default"] = 2100}},
    ["rbxassetid://88361277330582"] = {name = "Naughty Mistletroll", prices = {["default"] = 113.27, ["Ride"] = 137.55, ["Fly|Ride"] = 257.25, ["Neon"] = 706.13, ["Neon|Ride"] = 656.13, ["Neon|Fly|Ride"] = 730.4, ["Mega|Fly|Ride"] = 1439.61}},
    ["rbxassetid://12778919221"] = {name = "Yule Log Dog", prices = {["default"] = 64.31, ["Ride"] = 112.88, ["Fly|Ride"] = 211.72, ["Neon"] = 525, ["Neon|Ride"] = 656.24, ["Neon|Fly|Ride"] = 846.83, ["Mega|Ride"] = 1078.76, ["Mega|Fly|Ride"] = 1253.44}},
    ["rbxassetid://13104112588"] = {name = "Owlbear", prices = {["default"] = 144.38, ["Ride"] = 177.19, ["Fly|Ride"] = 251.94, ["Neon"] = 820.32, ["Neon|Ride"] = 864.94, ["Neon|Fly|Ride"] = 782.25, ["Mega|Fly|Ride"] = 2821.88}},
    ["rbxassetid://11192035130"] = {name = "Undead Jousting Horse", prices = {["default"] = 918.75, ["Fly"] = 2540.46, ["Ride"] = 1036.88, ["Fly|Ride"] = 956.82, ["Neon"] = 5363.53, ["Neon|Fly|Ride"] = 3412.5, ["Mega|Fly|Ride"] = 21169.33}},
    ["rbxassetid://106575933009346"] = {name = "Fairytale Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://96044273915258"] = {name = "Endangered Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://129993159377616"] = {name = "Peahen", prices = {["default"] = 14.31, ["Fly"] = 45.94, ["Ride"] = 38.07, ["Fly|Ride"] = 70.94, ["Neon"] = 72.19, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 154.83, ["Mega"] = 924, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 592.78}},
    ["rbxassetid://12732812236"] = {name = "Tio De Nadal", prices = {["default"] = 393.75, ["Fly"] = 2100, ["Ride"] = 341.25, ["Fly|Ride"] = 459.41, ["Neon"] = 2498.12, ["Neon|Ride"] = 1837.5, ["Neon|Fly|Ride"] = 4004.34, ["Mega|Fly|Ride"] = 9880.23}},
    ["rbxassetid://13936755787"] = {name = "Wrapped Doll", prices = {["default"] = 43.3}},
    ["rbxassetid://136441478335419"] = {name = "Emberlight", prices = {["default"] = 11.08, ["Fly"] = 144.38, ["Ride"] = 33.52, ["Fly|Ride"] = 138.65, ["Neon"] = 49.53, ["Neon|Ride"] = 154.83, ["Neon|Fly|Ride"] = 494.34, ["Mega"] = 393.37, ["Mega|Ride"] = 418.69, ["Mega|Fly|Ride"] = 457.29}},
    ["rbxassetid://17120184484"] = {name = "Rosy Maple Moth", prices = {["default"] = 8.23, ["Fly"] = 346.59, ["Ride"] = 24.94, ["Fly|Ride"] = 70.94, ["Neon"] = 48.7, ["Neon|Ride"] = 42.36, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 268.89, ["Mega|Ride"] = 381.08, ["Mega|Fly|Ride"] = 422.37}},
    ["rbxassetid://15932251755"] = {name = "Royal Desert Egg", prices = {["default"] = 66.12}},
    ["rbxassetid://8143039289"] = {name = "Golden Walrus", prices = {["default"] = 30.18, ["Ride"] = 26.22, ["Fly|Ride"] = 62.36, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 221.83, ["Mega"] = 820.37, ["Mega|Ride"] = 1200.38, ["Mega|Fly|Ride"] = 1129.46}},
    ["rbxassetid://12187391973"] = {name = "Firefly", prices = {["default"] = 26.25, ["Fly"] = 26.23, ["Ride"] = 39.29, ["Fly|Ride"] = 61.41, ["Neon|Fly"] = 240.32, ["Neon|Ride"] = 251.94, ["Neon|Fly|Ride"] = 229.69, ["Mega"] = 1383.51, ["Mega|Ride"] = 964.34, ["Mega|Fly|Ride"] = 721.88}},
    ["rbxassetid://3743647944"] = {name = "Parrot", prices = {["default"] = 5196.45, ["Fly"] = 12993.75, ["Ride"] = 6036.18, ["Fly|Ride"] = 4978.21, ["Neon|Fly|Ride"] = 9624.57, ["Mega|Fly|Ride"] = 35437.5}},
    ["rbxassetid://128454622445076"] = {name = "Dimension Drifter", prices = {["default"] = 9.26, ["Fly"] = 42.36, ["Ride"] = 23.61, ["Fly|Ride"] = 73.43, ["Neon"] = 47.25, ["Neon|Fly"] = 136.34, ["Neon|Ride"] = 69.34, ["Neon|Fly|Ride"] = 141.86, ["Mega"] = 317.57, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 388.29}},
    ["rbxassetid://15931761708"] = {name = "Desert Egg", prices = {["default"] = 23.33}},
    ["rbxassetid://17747001377"] = {name = "Majestic Pony", prices = {["default"] = 94.32, ["Fly"] = 374.73, ["Ride"] = 120.64, ["Fly|Ride"] = 254.05, ["Neon"] = 367.32, ["Neon|Ride"] = 343.79, ["Neon|Fly|Ride"] = 475.13, ["Mega|Fly|Ride"] = 1299.38}},
    ["rbxassetid://94487786469241"] = {name = "Vanilla Penguin", prices = {["default"] = 49.88, ["Fly"] = 183.75, ["Ride"] = 75.1, ["Fly|Ride"] = 188.43, ["Neon"] = 253, ["Neon|Fly"] = 236.25, ["Neon|Ride"] = 295.32, ["Neon|Fly|Ride"] = 524.99, ["Mega"] = 1115.69, ["Mega|Ride"] = 1128.4, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://6498256211"] = {name = "Octopus", prices = {["default"] = 12.46, ["Fly"] = 70.26, ["Ride"] = 25.26, ["Fly|Ride"] = 52.5, ["Neon"] = 141.86, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 162.75, ["Mega|Ride"] = 459.41, ["Mega|Fly|Ride"] = 484.32}},
    ["rbxassetid://110654583245787"] = {name = "Sea Turtle", prices = {["default"] = 2.1, ["Fly"] = 31.44, ["Ride"] = 22.32, ["Fly|Ride"] = 78.75, ["Neon"] = 17.83, ["Neon|Ride"] = 39.37, ["Neon|Fly|Ride"] = 105.51, ["Mega"] = 131.15, ["Mega|Fly"] = 918.75, ["Mega|Ride"] = 176.91, ["Mega|Fly|Ride"] = 216.57}},
    ["rbxassetid://8596147681"] = {name = "Squid", prices = {["default"] = 7.56, ["Fly"] = 127.03, ["Ride"] = 25.66, ["Fly|Ride"] = 57.18, ["Neon"] = 68.25, ["Neon|Ride"] = 63.88, ["Neon|Fly|Ride"] = 138.5, ["Mega"] = 315, ["Mega|Ride"] = 395.9, ["Mega|Fly|Ride"] = 421.31}},
    ["rbxassetid://9226723356"] = {name = "Winged Horse", prices = {["default"] = 15.74, ["Fly"] = 23.4, ["Ride"] = 22.16, ["Fly|Ride"] = 35.44, ["Neon"] = 208.69, ["Neon|Fly"] = 169.37, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 112.88, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://4733386633"] = {name = "Aussie Egg", prices = {["default"] = 203.44}},
    ["rbxassetid://121951206021245"] = {name = "Kiwi Kiwi", prices = {["default"] = 10.6, ["Ride"] = 91.49, ["Neon"] = 99.52, ["Mega"] = 924, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://9602676771"] = {name = "Diamond Albatross", prices = {["default"] = 127.09, ["Ride"] = 133.24, ["Fly|Ride"] = 364.14}},
    ["rbxassetid://79965389436178"] = {name = "Sushi Penguin", prices = {["default"] = 37.76, ["Ride"] = 57.2, ["Fly|Ride"] = 169.37, ["Neon"] = 154.54, ["Neon|Ride"] = 308.46, ["Neon|Fly|Ride"] = 409.65, ["Mega"] = 981.37, ["Mega|Ride"] = 1124.17, ["Mega|Fly|Ride"] = 850.5}},
    ["rbxassetid://126930507653265"] = {name = "Grim Dragon", prices = {["default"] = 616.88, ["Fly"] = 731.07, ["Ride"] = 618.19, ["Fly|Ride"] = 630, ["Neon"] = 2011.2, ["Neon|Ride"] = 2100, ["Neon|Fly|Ride"] = 1771.88, ["Mega|Fly|Ride"] = 7238.27}},
    ["rbxassetid://87328715505907"] = {name = "Silverback Gorilla", prices = {["default"] = 181.12, ["Ride"] = 236.25, ["Fly|Ride"] = 251.99, ["Neon"] = 706.05, ["Neon|Fly"] = 1371.3, ["Neon|Ride"] = 1016.19, ["Neon|Fly|Ride"] = 1242.72, ["Mega"] = 3669.9, ["Mega|Fly|Ride"] = 4940.12}},
    ["rbxassetid://12733311267"] = {name = "Fool Egg", prices = {["default"] = 83.87}},
    ["rbxassetid://139472202653768"] = {name = "Admin Abuse Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://8938702589"] = {name = "Hawk", prices = {["default"] = 9.18, ["Fly"] = 23, ["Ride"] = 18.59, ["Fly|Ride"] = 39.38, ["Neon"] = 95.28, ["Neon|Ride"] = 113.27, ["Neon|Fly|Ride"] = 124.69, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 374.07}},
    ["rbxassetid://8938703243"] = {name = "Fallow Deer", prices = {["default"] = 278.23, ["Fly"] = 635.13, ["Ride"] = 328.12, ["Fly|Ride"] = 393.74, ["Neon"] = 1176.81, ["Neon|Ride"] = 1048.95, ["Neon|Fly|Ride"] = 985.99, ["Mega|Fly|Ride"] = 4081.88}},
    ["rbxassetid://4822753124"] = {name = "Diamond Egg", prices = {["default"] = 10.19}},
    ["rbxassetid://114823420678686"] = {name = "Dragonfruit Fox", prices = {["default"] = 54, ["Fly"] = 525, ["Ride"] = 105, ["Fly|Ride"] = 180.01, ["Neon"] = 410.8, ["Neon|Fly"] = 1197.19, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 519.75, ["Mega"] = 1968.75, ["Mega|Fly|Ride"] = 1723.14}},
    ["rbxassetid://102844319137806"] = {name = "Pineapple Owl", prices = {["default"] = 104.85, ["Ride"] = 125.89, ["Fly|Ride"] = 164.07, ["Neon|Ride"] = 997.5, ["Neon|Fly|Ride"] = 1129.46}},
    ["rbxassetid://82296650763619"] = {name = "Angus Bull", prices = {["default"] = 5.24, ["Ride"] = 21.09, ["Fly|Ride"] = 69.34, ["Neon"] = 26.25, ["Neon|Ride"] = 76.04, ["Neon|Fly|Ride"] = 169.37, ["Mega"] = 240.19, ["Mega|Ride"] = 422.25, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://12917347755"] = {name = "Sunrise Duckling", prices = {["default"] = 11.87, ["Fly"] = 23.63, ["Ride"] = 21.19, ["Fly|Ride"] = 99.52, ["Neon"] = 77.42, ["Neon|Ride"] = 141.39, ["Neon|Fly|Ride"] = 190.32, ["Mega"] = 579.03, ["Mega|Ride"] = 565.26, ["Mega|Fly|Ride"] = 613.31}},
    ["rbxassetid://139217275750567"] = {name = "Winter Buck", prices = {["default"] = 15.49, ["Ride"] = 51.05, ["Fly|Ride"] = 144.38, ["Neon"] = 105, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 328.13, ["Mega|Ride"] = 423.31, ["Mega|Fly|Ride"] = 501.75}},
    ["rbxassetid://114331718573822"] = {name = "Mochi Meow", prices = {["default"] = 3.92, ["Fly"] = 70.94, ["Ride"] = 36.98, ["Fly|Ride"] = 148.2, ["Neon"] = 18.38, ["Neon|Fly"] = 78.73, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 175.88, ["Mega"] = 98.44, ["Mega|Fly"] = 188.99, ["Mega|Ride"] = 140.15, ["Mega|Fly|Ride"] = 262.38}},
    ["rbxassetid://112560568221286"] = {name = "Strawberry Penguin", prices = {["default"] = 282.19, ["Fly"] = 423.42, ["Ride"] = 273, ["Fly|Ride"] = 357, ["Neon"] = 1706.35, ["Neon|Ride"] = 1246.88, ["Neon|Fly|Ride"] = 1835.48, ["Mega|Fly|Ride"] = 6351.12}},
    ["rbxassetid://116818749091454"] = {name = "Dango Penguins", prices = {["default"] = 42.35, ["Fly"] = 1050, ["Ride"] = 96.5, ["Fly|Ride"] = 186.38, ["Neon"] = 341.25, ["Neon|Ride"] = 393.36, ["Neon|Fly|Ride"] = 616.26, ["Mega"] = 1947.69, ["Mega|Ride"] = 1692.58, ["Mega|Fly|Ride"] = 1415.15}},
    ["rbxassetid://12480100169"] = {name = "Tree Kangaroo", prices = {["default"] = 68.22, ["Ride"] = 57.75, ["Fly|Ride"] = 77.42, ["Neon"] = 536.68, ["Neon|Ride"] = 229.69, ["Neon|Fly|Ride"] = 388.5, ["Mega"] = 1601.98, ["Mega|Ride"] = 1648.18, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://75106733244906"] = {name = "Golden Hummingbird", prices = {["default"] = 13.12, ["Fly"] = 52.5, ["Ride"] = 50.82, ["Fly|Ride"] = 113.27, ["Neon|Ride"] = 586.89, ["Neon|Fly|Ride"] = 478.47, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://76354526914534"] = {name = "Frostclaw", prices = {["default"] = 19.04, ["Ride"] = 30.66, ["Fly|Ride"] = 84.92, ["Neon"] = 95.18, ["Neon|Ride"] = 65.62, ["Neon|Fly|Ride"] = 231.82, ["Mega"] = 353.06, ["Mega|Fly"] = 525, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 502.2}},
    ["rbxassetid://121712578077668"] = {name = "Blue Whale", prices = {["default"] = 2.1, ["Fly"] = 54, ["Ride"] = 19.67, ["Fly|Ride"] = 57.18, ["Neon"] = 18.25, ["Neon|Ride"] = 35.05, ["Neon|Fly|Ride"] = 124.66, ["Mega"] = 107.84, ["Mega|Ride"] = 151.49, ["Mega|Fly|Ride"] = 217.54}},
    ["rbxassetid://76035105070441"] = {name = "Fairy Bat Dragon", prices = {["default"] = 708.75, ["Fly"] = 748.13, ["Ride"] = 735, ["Fly|Ride"] = 761.25, ["Neon"] = 3003.69, ["Neon|Ride"] = 2258.89, ["Neon|Fly|Ride"] = 1771.88, ["Mega|Fly|Ride"] = 6562.5}},
    ["rbxassetid://105346917979221"] = {name = "Aurora Fox", prices = {["default"] = 195.57, ["Fly"] = 494.47, ["Ride"] = 189, ["Fly|Ride"] = 210, ["Neon"] = 826.88, ["Neon|Ride"] = 924.21, ["Neon|Fly|Ride"] = 813.75, ["Mega"] = 10585.19, ["Mega|Ride"] = 5852.31, ["Mega|Fly|Ride"] = 2100}},
    ["rbxassetid://120475294381736"] = {name = "Glormy Hound", prices = {["default"] = 78.68, ["Fly"] = 127.03, ["Ride"] = 110.1, ["Fly|Ride"] = 162.75, ["Neon"] = 225.75, ["Neon|Ride"] = 275.63, ["Neon|Fly|Ride"] = 409.6, ["Mega"] = 1640.63, ["Mega|Ride"] = 1552.87, ["Mega|Fly|Ride"] = 1551.8}},
    ["rbxassetid://15570696642"] = {name = "Glacier Kitsune", prices = {["default"] = 161.89, ["Fly"] = 227.07, ["Ride"] = 154.77, ["Fly|Ride"] = 199.5, ["Neon"] = 776.96, ["Neon|Ride"] = 619.23, ["Neon|Fly|Ride"] = 570.94, ["Mega"] = 10585.19, ["Mega|Fly|Ride"] = 2470.6}},
    ["rbxassetid://16548792521"] = {name = "Golden Hamster", prices = {["default"] = 15.64, ["Ride"] = 26.25, ["Fly|Ride"] = 65.63, ["Neon"] = 157.49, ["Neon|Ride"] = 124.69, ["Neon|Fly|Ride"] = 138.68, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 770.38}},
    ["rbxassetid://12935498875"] = {name = "Field Mouse", prices = {["default"] = 187.03, ["Ride"] = 236.25, ["Neon"] = 1270.24, ["Neon|Ride"] = 1162.26, ["Neon|Fly|Ride"] = 1050, ["Mega"] = 5244.75, ["Mega|Fly|Ride"] = 3150}},
    ["rbxassetid://16548793509"] = {name = "Diamond Hamster", prices = {["default"] = 73.38, ["Ride"] = 93.69, ["Fly|Ride"] = 156.68, ["Neon|Ride"] = 479.45, ["Neon|Fly|Ride"] = 494.34}},
    ["rbxassetid://78823655016197"] = {name = "Jekyll Hydra", prices = {["default"] = 1260, ["Ride"] = 1286.31, ["Fly|Ride"] = 1023.75, ["Neon"] = 13125, ["Neon|Ride"] = 3807.46, ["Neon|Fly|Ride"] = 4502.96, ["Mega"] = 50808.91, ["Mega|Fly|Ride"] = 19759.39}},
    ["rbxassetid://96735424372947"] = {name = "Glormy Dolphin", prices = {["default"] = 7.87, ["Fly"] = 26.25, ["Ride"] = 26.12, ["Fly|Ride"] = 78.35, ["Neon"] = 31.49, ["Neon|Fly"] = 105.84, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 154.79, ["Mega"] = 231.19, ["Mega|Ride"] = 261.19, ["Mega|Fly|Ride"] = 360.94}},
    ["rbxassetid://16898331554"] = {name = "Princess Capuchin Monkey", prices = {["default"] = 34.69, ["Ride"] = 53.08, ["Fly|Ride"] = 282.63, ["Neon"] = 175.72, ["Neon|Ride"] = 196.75, ["Neon|Fly|Ride"] = 378, ["Mega"] = 947.39, ["Mega|Ride"] = 950.57, ["Mega|Fly|Ride"] = 947.39}},
    ["rbxassetid://4315743450"] = {name = "Queen Bee", prices = {["default"] = 49.69, ["Fly"] = 76.13, ["Ride"] = 44.62, ["Fly|Ride"] = 85.5, ["Neon|Ride"] = 395.9, ["Neon|Fly|Ride"] = 328.13, ["Mega|Fly|Ride"] = 1401.63}},
    ["rbxassetid://5067924789"] = {name = "Monkey King", prices = {["default"] = 2402.85, ["Ride"] = 824.74, ["Fly|Ride"] = 784.88, ["Neon|Fly|Ride"] = 4199.99, ["Mega|Fly|Ride"] = 15750}},
    ["rbxassetid://10284283561"] = {name = "Black-Chested Pheasant", prices = {["default"] = 377.99, ["Ride"] = 448.83, ["Fly|Ride"] = 367.38, ["Neon|Ride"] = 1835.48, ["Neon|Fly|Ride"] = 1260, ["Mega|Fly|Ride"] = 5646.16}},
    ["rbxassetid://15504845135"] = {name = "Candy Hare", prices = {["default"] = 90.46, ["Fly"] = 210.66, ["Ride"] = 127.02, ["Fly|Ride"] = 198.18, ["Neon"] = 626.64, ["Neon|Ride"] = 421.32, ["Neon|Fly|Ride"] = 471.19, ["Mega"] = 2022.78, ["Mega|Ride"] = 4233.04, ["Mega|Fly|Ride"] = 1987.92}},
    ["rbxassetid://11758575657"] = {name = "Lunar Moon Bear", prices = {["default"] = 8.34, ["Fly"] = 39.38, ["Ride"] = 18.51, ["Fly|Ride"] = 65.63, ["Neon"] = 127.03, ["Neon|Ride"] = 62.58, ["Neon|Fly|Ride"] = 134.71, ["Mega"] = 761.25, ["Mega|Ride"] = 508.59, ["Mega|Fly|Ride"] = 776.96}},
    ["rbxassetid://10318105392"] = {name = "Green Butterfly", prices = {["default"] = 28.72, ["Fly"] = 57.11, ["Ride"] = 41.97, ["Fly|Ride"] = 68.25, ["Neon"] = 210, ["Neon|Fly"] = 282.63, ["Neon|Ride"] = 185.04, ["Neon|Fly|Ride"] = 215.96, ["Mega"] = 762.15, ["Mega|Ride"] = 1206.73, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://84813815094145"] = {name = "Mermicorn", prices = {["default"] = 771.74, ["Ride"] = 774.38, ["Fly|Ride"] = 826.88, ["Neon|Ride"] = 3937.5, ["Neon|Fly|Ride"] = 2821.7, ["Mega|Fly|Ride"] = 12702.23}},
    ["rbxassetid://4507163112"] = {name = "Christmas Egg", prices = {["default"] = 716.63}},
    ["rbxassetid://14689005829"] = {name = "Blazing Lion", prices = {["default"] = 3018.75, ["Ride"] = 3018.75, ["Fly|Ride"] = 3058.13, ["Neon|Ride"] = 30338.22, ["Neon|Fly|Ride"] = 9843.75, ["Mega|Fly|Ride"] = 90327.65}},
    ["rbxassetid://123647431892215"] = {name = "Hero Gibbon", prices = {["default"] = 138.62, ["Fly"] = 141.79, ["Ride"] = 423.42, ["Fly|Ride"] = 380.63, ["Neon"] = 851.82, ["Neon|Ride"] = 1129.46, ["Neon|Fly|Ride"] = 840, ["Mega"] = 5927.73, ["Mega|Fly|Ride"] = 3387.27}},
    ["rbxassetid://106457467498193"] = {name = "Scorching Kaijunior", prices = {["default"] = 62.92, ["Ride"] = 121.95, ["Fly|Ride"] = 157.5, ["Neon"] = 988.67, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 393.75, ["Mega|Ride"] = 2114.94, ["Mega|Fly|Ride"] = 3246.49}},
    ["rbxassetid://10926054030"] = {name = "Chimera", prices = {["default"] = 10.13, ["Fly"] = 131.25, ["Ride"] = 25.2, ["Fly|Ride"] = 45.91, ["Neon"] = 68.25, ["Neon|Fly"] = 328.13, ["Neon|Ride"] = 77.42, ["Neon|Fly|Ride"] = 195.56, ["Mega"] = 583.26, ["Mega|Ride"] = 616.77, ["Mega|Fly|Ride"] = 616.77}},
    ["rbxassetid://9490242683"] = {name = "Golden King Penguin", prices = {["default"] = 15.89, ["Fly"] = 32.82, ["Ride"] = 19.58, ["Fly|Ride"] = 39.38, ["Neon"] = 423.42, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 282.63, ["Mega"] = 1312.5, ["Mega|Ride"] = 677.46, ["Mega|Fly|Ride"] = 719.81}},
    ["rbxassetid://17119623510"] = {name = "Mushroom Friend", prices = {["default"] = 14.43, ["Fly"] = 28.6, ["Ride"] = 24.92, ["Fly|Ride"] = 104.9, ["Neon"] = 197.95, ["Neon|Ride"] = 114.38, ["Neon|Fly|Ride"] = 137.64, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://17174656536"] = {name = "Golden Tortoise Beetle", prices = {["default"] = 4.56, ["Ride"] = 22.31, ["Fly|Ride"] = 70.94, ["Neon"] = 32.82, ["Neon|Ride"] = 42.35, ["Neon|Fly|Ride"] = 155.97, ["Mega"] = 210, ["Mega|Fly|Ride"] = 330.75}},
    ["rbxassetid://84310117840681"] = {name = "Super Saru", prices = {["default"] = 16.92, ["Ride"] = 37.7, ["Fly|Ride"] = 72.19, ["Neon"] = 95.31, ["Neon|Ride"] = 296.4, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 656.25, ["Mega|Ride"] = 709.17, ["Mega|Fly|Ride"] = 616.77}},
    ["rbxassetid://77177643028234"] = {name = "Phantom Dragon", prices = {["default"] = 190.98, ["Fly"] = 248.77, ["Ride"] = 201.04, ["Fly|Ride"] = 249.21, ["Neon"] = 790.73, ["Neon|Ride"] = 681.19, ["Neon|Fly|Ride"] = 721.88, ["Mega"] = 5646.16, ["Mega|Ride"] = 4234.09, ["Mega|Fly|Ride"] = 3302.59}},
    ["rbxassetid://6245080265"] = {name = "Metal Ox", prices = {["default"] = 2.1, ["Fly"] = 14.96, ["Ride"] = 11.75, ["Fly|Ride"] = 39.38, ["Neon"] = 20.25, ["Neon|Fly"] = 84.69, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 74.82, ["Mega"] = 127.03, ["Mega|Ride"] = 197.03, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://3181728194"] = {name = "Unicorn", prices = {["default"] = 26.14, ["Fly"] = 87.82, ["Ride"] = 48.57, ["Fly|Ride"] = 97.39, ["Neon"] = 135.18, ["Neon|Ride"] = 140.32, ["Neon|Fly|Ride"] = 208.81, ["Mega"] = 499.23, ["Mega|Ride"] = 468.57, ["Mega|Fly|Ride"] = 485.63}},
    ["rbxassetid://4708551322"] = {name = "Turtle", prices = {["default"] = 656.24, ["Ride"] = 629.99, ["Fly|Ride"] = 718.91, ["Neon|Ride"] = 1786.32, ["Neon|Fly|Ride"] = 1470, ["Mega|Fly|Ride"] = 3543.75}},
    ["rbxassetid://5721844281"] = {name = "T-Rex", prices = {["default"] = 25.47, ["Fly"] = 73.96, ["Ride"] = 29.16, ["Fly|Ride"] = 66.94, ["Neon"] = 163.02, ["Neon|Fly"] = 423.42, ["Neon|Ride"] = 144.38, ["Neon|Fly|Ride"] = 211.72, ["Mega"] = 1575, ["Mega|Fly|Ride"] = 643.05}},
    ["rbxassetid://16127039676"] = {name = "Midnight Dragon", prices = {["default"] = 210, ["Fly"] = 299.2, ["Ride"] = 223.12, ["Fly|Ride"] = 229.69, ["Neon"] = 1412.09, ["Neon|Fly|Ride"] = 1048.69, ["Mega|Fly|Ride"] = 4177.99}},
    ["rbxassetid://7734925172"] = {name = "Halloween White Ghost Dragon", prices = {["default"] = 105, ["Fly"] = 139.02, ["Ride"] = 85.32, ["Fly|Ride"] = 140.44, ["Neon"] = 635.13, ["Neon|Fly"] = 643.59, ["Neon|Ride"] = 523.98, ["Neon|Fly|Ride"] = 464.21, ["Mega|Fly|Ride"] = 2165.63}},
    ["rbxassetid://18508016126"] = {name = "Bush Elephant", prices = {["default"] = 570.39, ["Ride"] = 590.62, ["Fly|Ride"] = 590.52, ["Neon|Ride"] = 2273.71, ["Neon|Fly|Ride"] = 2003.24, ["Mega|Fly|Ride"] = 9736.28}},
    ["rbxassetid://78218981883168"] = {name = "Coconut Friend", prices = {["default"] = 13.9, ["Ride"] = 39.29, ["Fly|Ride"] = 65.65, ["Neon"] = 82.55, ["Neon|Fly"] = 277.28, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 176.78, ["Mega"] = 317.57, ["Mega|Ride"] = 330.27, ["Mega|Fly|Ride"] = 379.23}},
    ["rbxassetid://4184878050"] = {name = "Evil Unicorn", prices = {["default"] = 3412.5, ["Fly"] = 3920.95, ["Ride"] = 3696.83, ["Fly|Ride"] = 2614.5, ["Neon"] = 13863.12, ["Neon|Ride"] = 6777.92, ["Neon|Fly|Ride"] = 5248.69, ["Mega|Fly|Ride"] = 25404.46}},
    ["rbxassetid://103896000727935"] = {name = "Aestus", prices = {["default"] = 47.25, ["Fly"] = 102.16, ["Ride"] = 78.73, ["Fly|Ride"] = 127.03, ["Neon"] = 244.8, ["Neon|Fly"] = 415.91, ["Neon|Ride"] = 324.98, ["Neon|Fly|Ride"] = 370.85, ["Mega|Fly|Ride"] = 1378.13}},
    ["rbxassetid://9922229151"] = {name = "Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 20.83, ["Ride"] = 17.07, ["Fly|Ride"] = 28.69, ["Neon"] = 19.06, ["Neon|Fly"] = 42.36, ["Neon|Ride"] = 22.31, ["Neon|Fly|Ride"] = 80.07, ["Mega"] = 119.34, ["Mega|Fly"] = 452.82, ["Mega|Ride"] = 126.94, ["Mega|Fly|Ride"] = 194.01}},
    ["rbxassetid://82820245821381"] = {name = "Temple Friend", prices = {["default"] = 2.63, ["Fly"] = 57.18, ["Ride"] = 18.36, ["Fly|Ride"] = 154.83, ["Neon"] = 16.95, ["Neon|Ride"] = 62.41, ["Neon|Fly|Ride"] = 291.06, ["Mega"] = 138.68, ["Mega|Ride"] = 143.07, ["Mega|Fly|Ride"] = 331.49}},
    ["rbxassetid://6404812861"] = {name = "Diamond Ladybug", prices = {["default"] = 28.88, ["Fly"] = 42.36, ["Ride"] = 31.47, ["Fly|Ride"] = 42.36, ["Neon|Fly|Ride"] = 210.66, ["Mega|Fly|Ride"] = 1260}},
    ["rbxassetid://107535752953647"] = {name = "Strawberry Tortle", prices = {["default"] = 524.99, ["Ride"] = 628.68, ["Fly|Ride"] = 787.5, ["Neon"] = 6351.12, ["Neon|Ride"] = 4940.12, ["Neon|Fly|Ride"] = 3543.75, ["Mega"] = 11291.23, ["Mega|Fly|Ride"] = 16941.26}},
    ["rbxassetid://95844539868957"] = {name = "Amethyst Penguin", prices = {["default"] = 4218.22, ["Ride"] = 4991.99, ["Fly|Ride"] = 4200}},
    ["rbxassetid://6240249282"] = {name = "Guardian Lion", prices = {["default"] = 15.75, ["Fly"] = 26.59, ["Ride"] = 22.29, ["Fly|Ride"] = 42.33, ["Neon"] = 452.12, ["Neon|Ride"] = 70.94, ["Neon|Fly|Ride"] = 115.39, ["Mega"] = 2540.46, ["Mega|Ride"] = 2023.53, ["Mega|Fly|Ride"] = 419.58}},
    ["rbxassetid://11496077150"] = {name = "Ice Moth Dragon", prices = {["default"] = 11.38, ["Fly"] = 41.61, ["Ride"] = 23.13, ["Fly|Ride"] = 72.19, ["Neon"] = 84.69, ["Neon|Fly"] = 211.72, ["Neon|Ride"] = 68.25, ["Neon|Fly|Ride"] = 104.99, ["Mega"] = 420.76, ["Mega|Ride"] = 421.31, ["Mega|Fly|Ride"] = 424.76}},
    ["rbxassetid://5862774166"] = {name = "Skele-Rex", prices = {["default"] = 32.81, ["Fly"] = 46.23, ["Ride"] = 38.63, ["Fly|Ride"] = 64.98, ["Neon"] = 294.03, ["Neon|Ride"] = 231, ["Neon|Fly|Ride"] = 210, ["Mega|Fly|Ride"] = 839.16}},
    ["rbxassetid://11773429123"] = {name = "Nessie", prices = {["default"] = 194.25, ["Ride"] = 221.39, ["Fly|Ride"] = 223.13, ["Neon|Ride"] = 998.82, ["Neon|Fly|Ride"] = 813.75, ["Mega"] = 10585.19, ["Mega|Fly|Ride"] = 3150}},
    ["rbxassetid://121782270350526"] = {name = "Dark Choccybunny", prices = {["default"] = 2.1, ["Ride"] = 65.62, ["Fly|Ride"] = 105, ["Neon"] = 19.52, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 104.72, ["Neon|Fly|Ride"] = 154.83, ["Mega"] = 112.59, ["Mega|Ride"] = 132.43, ["Mega|Fly|Ride"] = 574.23}},
    ["rbxassetid://129591977577854"] = {name = "Ballet Swan", prices = {["default"] = 131.99, ["Fly"] = 239.24, ["Ride"] = 141.86, ["Fly|Ride"] = 226.53, ["Neon"] = 459.38, ["Neon|Fly"] = 762.15, ["Neon|Ride"] = 565.26, ["Neon|Fly|Ride"] = 582.75, ["Mega"] = 3496.31, ["Mega|Ride"] = 3246.49, ["Mega|Fly|Ride"] = 2624.99}},
    ["rbxassetid://9669227320"] = {name = "Zodiac Minion Chick", prices = {["default"] = 2.63, ["Fly"] = 26.97, ["Ride"] = 15.49, ["Fly|Ride"] = 33.48, ["Neon"] = 18.38, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 253, ["Mega|Ride"] = 296.4, ["Mega|Fly|Ride"] = 314.99}},
    ["rbxassetid://13462536955"] = {name = "Caelum Cervi", prices = {["default"] = 195.59, ["Fly"] = 271, ["Ride"] = 203.44, ["Fly|Ride"] = 220.5, ["Neon"] = 1541.13, ["Neon|Fly|Ride"] = 892.5, ["Mega"] = 10585.19, ["Mega|Fly|Ride"] = 3604.44}},
    ["rbxassetid://10137833794"] = {name = "Green-Chested Pheasant", prices = {["default"] = 9.4, ["Fly"] = 70.94, ["Ride"] = 24.29, ["Fly|Ride"] = 84.69, ["Neon"] = 107.99, ["Neon|Fly"] = 293.46, ["Neon|Ride"] = 141.86, ["Neon|Fly|Ride"] = 156.68, ["Mega|Ride"] = 592.78, ["Mega|Fly|Ride"] = 505.99}},
    ["rbxassetid://16994954002"] = {name = "Brachiosaurus", prices = {["default"] = 2.1, ["Ride"] = 18.85, ["Fly|Ride"] = 52.5, ["Neon"] = 9.18, ["Neon|Fly"] = 170.63, ["Neon|Ride"] = 18.27, ["Neon|Fly|Ride"] = 103.59, ["Mega"] = 84.04, ["Mega|Fly"] = 423.42, ["Mega|Ride"] = 101.06, ["Mega|Fly|Ride"] = 258.23}},
    ["rbxassetid://121938982134212"] = {name = "Gecko Ducky", prices = {["default"] = 2.1, ["Ride"] = 42.36, ["Neon"] = 2.1, ["Mega"] = 13.12, ["Mega|Fly|Ride"] = 137.63}},
    ["rbxassetid://17649624018"] = {name = "Kid Goat", prices = {["default"] = 2.1, ["Ride"] = 23.07, ["Fly|Ride"] = 141.23, ["Neon"] = 7.28, ["Neon|Ride"] = 44.54, ["Neon|Fly|Ride"] = 70.94, ["Mega"] = 68.17, ["Mega|Fly"] = 153998.09, ["Mega|Ride"] = 88.89, ["Mega|Fly|Ride"] = 187.59}},
    ["rbxassetid://4440867127"] = {name = "Chicken", prices = {["default"] = 62.91, ["Fly"] = 105.88, ["Ride"] = 87.6, ["Fly|Ride"] = 156.39, ["Neon"] = 249.38, ["Neon|Ride"] = 275.52, ["Neon|Fly|Ride"] = 262.5, ["Mega|Ride"] = 1311.19, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://5721844165"] = {name = "Tasmanian Tiger", prices = {["default"] = 2.1, ["Fly"] = 45.82, ["Ride"] = 18.38, ["Fly|Ride"] = 38.06, ["Neon"] = 4.25, ["Neon|Ride"] = 40.01, ["Neon|Fly|Ride"] = 126.95, ["Mega"] = 129.94, ["Mega|Ride"] = 126.25, ["Mega|Fly|Ride"] = 257.25}},
    ["rbxassetid://14146063876"] = {name = "Cockroach", prices = {["default"] = 6.04, ["Ride"] = 50.45, ["Neon"] = 46.23, ["Neon|Ride"] = 98.44, ["Mega"] = 395.9, ["Mega|Ride"] = 525.6, ["Mega|Fly|Ride"] = 702.87}},
    ["rbxassetid://135555287601448"] = {name = "Rubber Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 19.06, ["Neon|Fly|Ride"] = 240.24, ["Mega"] = 14.41, ["Mega|Ride"] = 57.02, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://9664487060"] = {name = "Ant", prices = {["default"] = 2.1, ["Fly"] = 15.67, ["Ride"] = 15.89, ["Neon"] = 2.1, ["Neon|Fly"] = 17.07, ["Neon|Ride"] = 10.28, ["Neon|Fly|Ride"] = 27.54, ["Mega"] = 11.43, ["Mega|Fly"] = 41.29, ["Mega|Ride"] = 15.28, ["Mega|Fly|Ride"] = 66.3}},
    ["rbxassetid://3293758505"] = {name = "Otter", prices = {["default"] = 2.1, ["Fly"] = 21.19, ["Ride"] = 11.37, ["Fly|Ride"] = 28.88, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 11.46, ["Neon|Fly|Ride"] = 41.41, ["Mega"] = 19.06, ["Mega|Ride"] = 40.3, ["Mega|Fly|Ride"] = 94.16}},
    ["rbxassetid://79698905581979"] = {name = "Ms. Muffet", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 33.89, ["Mega"] = 11.82, ["Mega|Fly"] = 91.04, ["Mega|Ride"] = 55.13, ["Mega|Fly|Ride"] = 70.94}},
    ["rbxassetid://13620861015"] = {name = "Flying Fish", prices = {["default"] = 2.1, ["Fly"] = 31.77, ["Ride"] = 14, ["Fly|Ride"] = 107.63, ["Neon"] = 2.1, ["Neon|Ride"] = 48.56, ["Neon|Fly|Ride"] = 73.43, ["Mega"] = 31.66, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 44.29, ["Mega|Fly|Ride"] = 108.94}},
    ["rbxassetid://100439668574210"] = {name = "Jiggly Jerboa", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Neon|Ride"] = 31.5, ["Neon|Fly|Ride"] = 140.63, ["Mega"] = 12.71, ["Mega|Ride"] = 86.61}},
    ["rbxassetid://14815828879"] = {name = "Ghost", prices = {["default"] = 2.1, ["Fly"] = 23.63, ["Ride"] = 15.99, ["Fly|Ride"] = 45.09, ["Neon"] = 5.85, ["Neon|Fly"] = 21, ["Neon|Ride"] = 20.89, ["Neon|Fly|Ride"] = 66.94, ["Mega"] = 42.36, ["Mega|Fly"] = 89.72, ["Mega|Ride"] = 58.91, ["Mega|Fly|Ride"] = 104.9}},
    ["rbxassetid://140565380261180"] = {name = "Galapagos Sea Lion", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 16.25, ["Mega"] = 10.64, ["Mega|Ride"] = 36.91, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://14146188240"] = {name = "Bluebottle Fly", prices = {["default"] = 2.1, ["Ride"] = 142.92, ["Fly|Ride"] = 281.58, ["Neon"] = 18.24, ["Mega"] = 140.44, ["Mega|Fly|Ride"] = 197.95}},
    ["rbxassetid://15930540035"] = {name = "Sandfish", prices = {["default"] = 2.1, ["Ride"] = 56.41, ["Neon"] = 17.31}},
    ["rbxassetid://74774507671765"] = {name = "Island Tarsier", prices = {["default"] = 2.1, ["Ride"] = 17.05, ["Neon"] = 3.93, ["Neon|Ride"] = 34.13, ["Mega"] = 31.12, ["Mega|Ride"] = 103.74, ["Mega|Fly|Ride"] = 278.41}},
    ["rbxassetid://9678196095"] = {name = "Mouse", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 8.38, ["Neon"] = 2.1, ["Neon|Fly"] = 32.86, ["Neon|Ride"] = 8.4, ["Neon|Fly|Ride"] = 26.25, ["Mega"] = 11.82, ["Mega|Ride"] = 17.34, ["Mega|Fly|Ride"] = 45.94}},
    ["rbxassetid://100695038890951"] = {name = "Basic Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13104111122"] = {name = "Piranha", prices = {["default"] = 2.1, ["Fly"] = 72.19, ["Ride"] = 218.19, ["Neon"] = 77.42, ["Neon|Fly"] = 13.89, ["Mega|Fly"] = 282.63, ["Mega|Ride"] = 351.04}},
    ["rbxassetid://110856597065248"] = {name = "Bakeneko", prices = {["default"] = 2.1, ["Ride"] = 21.17, ["Fly|Ride"] = 39.38, ["Neon"] = 6.56, ["Neon|Fly"] = 57.18, ["Neon|Ride"] = 27.54, ["Mega"] = 23.63, ["Mega|Ride"] = 37.31, ["Mega|Fly|Ride"] = 113.27}},
    ["rbxassetid://128979941112615"] = {name = "Dirty Ducky", prices = {["default"] = 2.1, ["Ride"] = 70.88, ["Neon"] = 5.25, ["Neon|Fly|Ride"] = 141.86, ["Mega"] = 64.49, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 367.29}},
    ["rbxassetid://12479656052"] = {name = "Maleo Bird", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 21.96, ["Fly|Ride"] = 192.67, ["Neon"] = 52.5, ["Neon|Fly"] = 91.28, ["Neon|Ride"] = 42.36, ["Neon|Fly|Ride"] = 273.11, ["Mega"] = 40.24, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://3200646599"] = {name = "Cat", prices = {["default"] = 2.1, ["Fly"] = 12.38, ["Ride"] = 9.18, ["Neon"] = 2.1, ["Neon|Fly"] = 11.12, ["Neon|Ride"] = 10.49, ["Neon|Fly|Ride"] = 28.6, ["Mega"] = 13.13, ["Mega|Ride"] = 19.38, ["Mega|Fly|Ride"] = 44.19}},
    ["rbxassetid://12479810452"] = {name = "Bali Starling", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 27.57, ["Fly|Ride"] = 40.69, ["Neon"] = 13.89, ["Neon|Ride"] = 106.04, ["Neon|Fly|Ride"] = 63.52, ["Mega"] = 154.79, ["Mega|Ride"] = 70.94, ["Mega|Fly|Ride"] = 163.02}},
    ["rbxassetid://9982819219"] = {name = "Dugong", prices = {["default"] = 9.18, ["Fly"] = 48.76, ["Neon"] = 37.7, ["Neon|Ride"] = 91.04, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 230.79, ["Mega|Fly"] = 316.51, ["Mega|Ride"] = 308.39, ["Mega|Fly|Ride"] = 521.73}},
    ["rbxassetid://3181727229"] = {name = "Buffalo", prices = {["default"] = 2.1, ["Fly"] = 10.69, ["Ride"] = 9.16, ["Fly|Ride"] = 72, ["Neon"] = 2.1, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 12.9, ["Neon|Fly|Ride"] = 26.25, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 28.58, ["Mega|Fly|Ride"] = 110.1}},
    ["rbxassetid://99694153348188"] = {name = "Urchin", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Neon"] = 11.8, ["Neon|Fly"] = 78.35, ["Neon|Ride"] = 65.62, ["Neon|Fly|Ride"] = 105, ["Mega"] = 36.66, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 308.39}},
    ["rbxassetid://84089584046947"] = {name = "Blue Butterfly", prices = {["default"] = 2.1, ["Ride"] = 28.88, ["Fly|Ride"] = 131.25, ["Neon"] = 2.1, ["Neon|Fly"] = 156.68, ["Neon|Ride"] = 282.63, ["Neon|Fly|Ride"] = 308.46, ["Mega"] = 28.54, ["Mega|Ride"] = 77.4, ["Mega|Fly|Ride"] = 162.75}},
    ["rbxassetid://124485808787576"] = {name = "Tegu", prices = {["default"] = 2.1, ["Fly"] = 120.69, ["Ride"] = 16.95, ["Fly|Ride"] = 33.89, ["Neon"] = 2.1, ["Neon|Fly"] = 40.69, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 48.7, ["Mega"] = 12.48, ["Mega|Ride"] = 36.74, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://8938703774"] = {name = "Bullfrog", prices = {["default"] = 2.1, ["Fly"] = 27.54, ["Ride"] = 15.61, ["Fly|Ride"] = 77.44, ["Neon"] = 4.64, ["Neon|Fly"] = 42.36, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 112.22, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 494.34}},
    ["rbxassetid://102746202827395"] = {name = "Hopbop", prices = {["default"] = 2.1, ["Ride"] = 20.96, ["Neon"] = 4.65, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 36.01, ["Mega"] = 50.82, ["Mega|Ride"] = 96.79, ["Mega|Fly|Ride"] = 706.05}},
    ["rbxassetid://6498255997"] = {name = "Stingray", prices = {["default"] = 2.1, ["Fly"] = 19.03, ["Ride"] = 14.96, ["Fly|Ride"] = 31.5, ["Neon"] = 3.92, ["Neon|Fly"] = 70.94, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 49.29, ["Mega"] = 49.77, ["Mega|Fly"] = 113.27, ["Mega|Ride"] = 105.88, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://13104106555"] = {name = "Mosquito", prices = {["default"] = 2.1, ["Ride"] = 97.02, ["Neon"] = 9.26, ["Mega"] = 296.63, ["Mega|Fly|Ride"] = 1164.39}},
    ["rbxassetid://5721843483"] = {name = "Ground Sloth", prices = {["default"] = 2.1, ["Fly"] = 15.89, ["Ride"] = 14.23, ["Fly|Ride"] = 56.44, ["Neon"] = 7.38, ["Neon|Fly"] = 81.52, ["Neon|Ride"] = 19.09, ["Neon|Fly|Ride"] = 139.74, ["Mega"] = 141.75, ["Mega|Ride"] = 197.88, ["Mega|Fly|Ride"] = 313.59}},
    ["rbxassetid://4506925908"] = {name = "Robin", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 28.6, ["Fly|Ride"] = 45.51, ["Neon"] = 7.64, ["Neon|Fly"] = 19.69, ["Neon|Ride"] = 30.18, ["Neon|Fly|Ride"] = 108.21, ["Mega"] = 160.91, ["Mega|Ride"] = 62.99, ["Mega|Fly|Ride"] = 194.24}},
    ["rbxassetid://10382786163"] = {name = "Sado Mole", prices = {["default"] = 2.1, ["Fly"] = 79.47, ["Neon"] = 40.74, ["Neon|Fly"] = 184.21, ["Mega"] = 282.63}},
    ["rbxassetid://14471275373"] = {name = "Ash Zebra", prices = {["default"] = 10.39, ["Neon"] = 184.21, ["Mega"] = 639.36, ["Mega|Fly|Ride"] = 529.27}},
    ["rbxassetid://15923574361"] = {name = "Armadillo", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 23.13, ["Fly|Ride"] = 65.63, ["Neon"] = 26.25, ["Neon|Ride"] = 105, ["Mega"] = 255.93, ["Mega|Ride"] = 446.99}},
    ["rbxassetid://15921927876"] = {name = "Coyote", prices = {["default"] = 3.94, ["Ride"] = 36.74, ["Fly|Ride"] = 118.13, ["Neon|Ride"] = 164.06, ["Mega"] = 191.73, ["Mega|Ride"] = 229.69, ["Mega|Fly|Ride"] = 416.73}},
    ["rbxassetid://74353184935672"] = {name = "Sheepdog Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 34.38, ["Mega"] = 15.27, ["Mega|Fly"] = 141.86, ["Mega|Ride"] = 84.69, ["Mega|Fly|Ride"] = 728.44}},
    ["rbxassetid://4748889845"] = {name = "Easter 2020 Egg", prices = {["default"] = 49.66}},
    ["rbxassetid://4752655872"] = {name = "Chick", prices = {["default"] = 3.75, ["Fly"] = 18.52, ["Ride"] = 18.93, ["Fly|Ride"] = 48.56, ["Neon"] = 26.25, ["Neon|Fly"] = 37.07, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 82.67, ["Mega|Ride"] = 238.18, ["Mega|Fly|Ride"] = 297.94}},
    ["rbxassetid://17174085645"] = {name = "Garden Snake", prices = {["default"] = 2.1, ["Fly"] = 15.89, ["Ride"] = 15.75, ["Fly|Ride"] = 32.82, ["Neon"] = 2.63, ["Neon|Ride"] = 39.29, ["Neon|Fly|Ride"] = 63.52, ["Mega"] = 23.13, ["Mega|Ride"] = 68.25, ["Mega|Fly|Ride"] = 127.03}},
    ["rbxassetid://17661844380"] = {name = "Show Pony", prices = {["default"] = 2.1, ["Ride"] = 15.89, ["Fly|Ride"] = 385.87, ["Neon"] = 6.12, ["Neon|Ride"] = 19.63, ["Mega"] = 48.7, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 112.88}},
    ["rbxassetid://8077196440"] = {name = "Walrus", prices = {["default"] = 2.1, ["Fly"] = 45.94, ["Ride"] = 13.97, ["Neon"] = 3.92, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 49.77, ["Mega"] = 140.41, ["Mega|Ride"] = 184.21, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://13104118499"] = {name = "Liger", prices = {["default"] = 13.12, ["Ride"] = 19.67, ["Neon"] = 29.44, ["Neon|Ride"] = 291.38, ["Neon|Fly|Ride"] = 172.6, ["Mega"] = 262.5}},
    ["rbxassetid://120937667166493"] = {name = "Aye Aye", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Neon|Ride"] = 35.44, ["Mega"] = 11.8, ["Mega|Fly"] = 118.13, ["Mega|Ride"] = 43.09, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://3199974297"] = {name = "Cracked Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15348350458"] = {name = "Beluga Whale", prices = {["default"] = 2.1, ["Ride"] = 18.38, ["Fly|Ride"] = 57.18, ["Neon"] = 4.59, ["Neon|Fly"] = 29.29, ["Neon|Ride"] = 17.04, ["Neon|Fly|Ride"] = 66.7, ["Mega"] = 19.63, ["Mega|Fly"] = 154.79, ["Mega|Ride"] = 47.23, ["Mega|Fly|Ride"] = 110.1}},
    ["rbxassetid://7126719464"] = {name = "Wolpertinger", prices = {["default"] = 2.1, ["Ride"] = 15.9, ["Fly|Ride"] = 52.5, ["Neon"] = 2.1, ["Neon|Fly"] = 103.74, ["Neon|Ride"] = 19.24, ["Neon|Fly|Ride"] = 42.33, ["Mega"] = 52.5, ["Mega|Ride"] = 78.35, ["Mega|Fly|Ride"] = 133.44}},
    ["rbxassetid://125112456358906"] = {name = "Frankenfeline", prices = {["default"] = 2.1, ["Fly"] = 95.28, ["Ride"] = 105.88, ["Neon"] = 3.93, ["Neon|Ride"] = 36.01, ["Neon|Fly|Ride"] = 70.94, ["Mega"] = 23.63, ["Mega|Fly"] = 57.18, ["Mega|Ride"] = 33.89, ["Mega|Fly|Ride"] = 104.81}},
    ["rbxassetid://80556114592490"] = {name = "Japanese Snow Fairy", prices = {["default"] = 2.1, ["Neon"] = 3.75, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 127.03, ["Mega"] = 10.5, ["Mega|Fly"] = 105, ["Mega|Fly|Ride"] = 157.35}},
    ["rbxassetid://124671555129102"] = {name = "Ratatoskr", prices = {["default"] = 2.1, ["Fly"] = 60.33, ["Ride"] = 15.74, ["Fly|Ride"] = 52.41, ["Neon"] = 2.1, ["Neon|Fly"] = 42.36, ["Neon|Ride"] = 23.29, ["Neon|Fly|Ride"] = 51.1, ["Mega"] = 15.75, ["Mega|Ride"] = 42.95, ["Mega|Fly|Ride"] = 85.32}},
    ["rbxassetid://116184296449988"] = {name = "Pinkypillar", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Neon"] = 2.1, ["Neon|Ride"] = 70.88, ["Mega"] = 23.3, ["Mega|Ride"] = 400.79, ["Mega|Fly|Ride"] = 84.69}},
    ["rbxassetid://74353532164157"] = {name = "Red Panda Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Fly"] = 63.52, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 420, ["Mega"] = 19.69, ["Mega|Ride"] = 262.5}},
    ["rbxassetid://4708551264"] = {name = "Bandicoot", prices = {["default"] = 2.1, ["Fly"] = 24.83, ["Ride"] = 13.7, ["Fly|Ride"] = 105, ["Neon"] = 3.94, ["Neon|Ride"] = 19.85, ["Neon|Fly|Ride"] = 74.67, ["Mega"] = 38.11, ["Mega|Ride"] = 39.48, ["Mega|Fly|Ride"] = 98.31}},
    ["rbxassetid://12480314681"] = {name = "Malaysian Tapir", prices = {["default"] = 6.5, ["Ride"] = 59.07, ["Neon"] = 91.8, ["Mega"] = 418.69, ["Mega|Ride"] = 419.99, ["Mega|Fly|Ride"] = 620.3}},
    ["rbxassetid://17482380743"] = {name = "Classic Teapot", prices = {["default"] = 2.1, ["Ride"] = 31.81, ["Fly|Ride"] = 170.63, ["Neon"] = 94.42, ["Neon|Ride"] = 16.84, ["Mega"] = 423.42, ["Mega|Ride"] = 345.35, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://14146142724"] = {name = "Mongoose", prices = {["default"] = 2.63, ["Ride"] = 19.11, ["Fly|Ride"] = 273.11, ["Neon"] = 13.89, ["Neon|Ride"] = 84, ["Mega"] = 308.39, ["Mega|Ride"] = 262.49, ["Mega|Fly|Ride"] = 472.4}},
    ["rbxassetid://3181727351"] = {name = "Dog", prices = {["default"] = 2.1, ["Fly"] = 10.49, ["Ride"] = 10.47, ["Fly|Ride"] = 20.94, ["Neon"] = 2.1, ["Neon|Fly"] = 11.82, ["Neon|Ride"] = 11.82, ["Neon|Fly|Ride"] = 28.6, ["Mega"] = 26.25, ["Mega|Fly"] = 24.76, ["Mega|Ride"] = 21.96, ["Mega|Fly|Ride"] = 48.51}},
    ["rbxassetid://14267322852"] = {name = "Angelfish", prices = {["default"] = 3.56, ["Fly"] = 51.19, ["Ride"] = 55.13, ["Neon"] = 4.94, ["Neon|Fly"] = 141.86, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 68.22, ["Mega|Ride"] = 91.88}},
    ["rbxassetid://110130591707207"] = {name = "California Condor", prices = {["default"] = 2.1, ["Fly"] = 19.06, ["Ride"] = 31.5, ["Neon"] = 2.1, ["Neon|Fly"] = 19.06, ["Neon|Ride"] = 20.12, ["Neon|Fly|Ride"] = 78.95, ["Mega"] = 11.46, ["Mega|Ride"] = 35.43, ["Mega|Fly|Ride"] = 206.51}},
    ["rbxassetid://123567499475377"] = {name = "Forest Sprite", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Fly"] = 60.9, ["Mega"] = 13.92, ["Mega|Fly"] = 69.87, ["Mega|Ride"] = 137.46, ["Mega|Fly|Ride"] = 211.72}},
    ["rbxassetid://8663441035"] = {name = "Lunar White Tiger", prices = {["default"] = 2.1, ["Fly"] = 20.55, ["Ride"] = 14.43, ["Fly|Ride"] = 62.47, ["Neon"] = 9.16, ["Neon|Fly"] = 42.36, ["Neon|Ride"] = 30.56, ["Neon|Fly|Ride"] = 57.94, ["Mega"] = 111.57, ["Mega|Ride"] = 169.37, ["Mega|Fly|Ride"] = 191.45}},
    ["rbxassetid://16000498338"] = {name = "Groundhog", prices = {["default"] = 164.07, ["Ride"] = 221.82, ["Fly|Ride"] = 266.76, ["Neon"] = 1058.53, ["Neon|Ride"] = 1050, ["Neon|Fly|Ride"] = 853.13, ["Mega"] = 8468.16, ["Mega|Fly|Ride"] = 3244.5}},
    ["rbxassetid://73268582142443"] = {name = "Kelp Raider", prices = {["default"] = 2.1, ["Neon"] = 12.5, ["Neon|Ride"] = 48.69, ["Mega"] = 62.39, ["Mega|Ride"] = 125.97, ["Mega|Fly|Ride"] = 405.46}},
    ["rbxassetid://16369178617"] = {name = "Ornate Horned Frog", prices = {["default"] = 3.93, ["Fly"] = 103.68, ["Ride"] = 24.09, ["Fly|Ride"] = 141.86, ["Neon"] = 56.91, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 522.38, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 1058.53}},
    ["rbxassetid://6245080170"] = {name = "Lunar Ox", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 12.48, ["Fly|Ride"] = 59.76, ["Neon"] = 3.94, ["Neon|Fly"] = 28.02, ["Neon|Ride"] = 38.07, ["Neon|Fly|Ride"] = 43.22, ["Mega"] = 31.4, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 135.19}},
    ["rbxassetid://92652981666929"] = {name = "Starmite", prices = {["default"] = 2.1, ["Ride"] = 23.42, ["Fly|Ride"] = 122.8, ["Neon"] = 11.65, ["Neon|Fly"] = 42.36, ["Neon|Ride"] = 103.52, ["Mega"] = 90.57, ["Mega|Ride"] = 137.63}},
    ["rbxassetid://9482496753"] = {name = "King Penguin", prices = {["default"] = 3.83, ["Fly"] = 22.91, ["Ride"] = 11.82, ["Fly|Ride"] = 39.38, ["Neon"] = 19.67, ["Neon|Ride"] = 40.45, ["Neon|Fly|Ride"] = 62.41, ["Mega"] = 160.13, ["Mega|Ride"] = 277.22, ["Mega|Fly|Ride"] = 219.19}},
    ["rbxassetid://10489161125"] = {name = "Tanuki", prices = {["default"] = 15.68, ["Ride"] = 26.25, ["Fly|Ride"] = 45.53, ["Neon"] = 59.3, ["Neon|Ride"] = 137.45, ["Neon|Fly|Ride"] = 628.78, ["Mega"] = 273.67, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://7126720060"] = {name = "Wyvern", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 13.13, ["Fly|Ride"] = 31.21, ["Neon"] = 17.72, ["Neon|Fly"] = 23, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 69.37, ["Mega"] = 196.88, ["Mega|Fly"] = 384.57, ["Mega|Ride"] = 398.65, ["Mega|Fly|Ride"] = 230.34}},
    ["rbxassetid://4506925800"] = {name = "Swan", prices = {["default"] = 62.42, ["Fly"] = 108.62, ["Ride"] = 83.92, ["Fly|Ride"] = 118.13, ["Neon"] = 277.56, ["Neon|Fly"] = 324.98, ["Neon|Ride"] = 275.63, ["Neon|Fly|Ride"] = 288.75, ["Mega|Ride"] = 1552.87, ["Mega|Fly|Ride"] = 1354.92}},
    ["rbxassetid://13621428133"] = {name = "Tortuga de la Isla", prices = {["default"] = 196.88, ["Fly"] = 248.07, ["Ride"] = 162.75, ["Fly|Ride"] = 268.33, ["Neon|Ride"] = 1181.25, ["Neon|Fly|Ride"] = 772.3, ["Mega"] = 10585.19, ["Mega|Fly|Ride"] = 3084.38}},
    ["rbxassetid://6684832189"] = {name = "Lamb", prices = {["default"] = 53.74, ["Fly"] = 91.86, ["Ride"] = 66.21, ["Fly|Ride"] = 74.11, ["Neon"] = 288.75, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 317.81, ["Mega|Fly|Ride"] = 1128.75}},
    ["rbxassetid://122365328950491"] = {name = "Blossom Snake", prices = {["default"] = 4.98, ["Ride"] = 77.36, ["Neon"] = 17.07, ["Neon|Ride"] = 42.36, ["Neon|Fly|Ride"] = 150.29, ["Mega"] = 210, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 262.19}},
    ["rbxassetid://14360919997"] = {name = "Toasty Red Panda", prices = {["default"] = 7.8, ["Ride"] = 27.43, ["Fly|Ride"] = 81.38, ["Neon"] = 43.31, ["Neon|Ride"] = 81.33, ["Neon|Fly|Ride"] = 197.95, ["Mega"] = 246.75, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://3181727278"] = {name = "Rabbit", prices = {["default"] = 2.1, ["Fly"] = 31.5, ["Ride"] = 19.06, ["Fly|Ride"] = 69.34, ["Neon"] = 2.1, ["Neon|Fly"] = 24.94, ["Neon|Ride"] = 16.46, ["Neon|Fly|Ride"] = 95.28, ["Mega"] = 29.12, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 64.32, ["Mega|Fly|Ride"] = 184.21}},
    ["rbxassetid://14782579567"] = {name = "Nightmare Owl", prices = {["default"] = 3.94, ["Fly"] = 19.69, ["Ride"] = 25.13, ["Fly|Ride"] = 103.69, ["Neon"] = 48.7, ["Neon|Ride"] = 81.95, ["Neon|Fly|Ride"] = 112.22, ["Mega"] = 354.59, ["Mega|Ride"] = 154.79, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://6498256342"] = {name = "Narwhal", prices = {["default"] = 2.1, ["Fly"] = 19.88, ["Ride"] = 15.89, ["Fly|Ride"] = 39.38, ["Neon"] = 13.68, ["Neon|Fly"] = 145.69, ["Neon|Ride"] = 21.94, ["Neon|Fly|Ride"] = 55.38, ["Mega"] = 131.24, ["Mega|Ride"] = 140.44, ["Mega|Fly|Ride"] = 195.34}},
    ["rbxassetid://9227407648"] = {name = "Ibex", prices = {["default"] = 2.1, ["Ride"] = 18.45, ["Fly|Ride"] = 328.13, ["Neon"] = 13.12, ["Neon|Ride"] = 57.16, ["Neon|Fly|Ride"] = 423.42, ["Mega"] = 179.81, ["Mega|Ride"] = 196.6, ["Mega|Fly|Ride"] = 154.79}},
    ["rbxassetid://16440727263"] = {name = "Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 28.6, ["Ride"] = 15.89, ["Neon"] = 2.1, ["Neon|Ride"] = 16.95, ["Neon|Fly|Ride"] = 70.94, ["Mega"] = 15.18, ["Mega|Ride"] = 28.6, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://10318106327"] = {name = "Yellow Butterfly", prices = {["default"] = 2.1, ["Fly"] = 15.89, ["Ride"] = 14.44, ["Fly|Ride"] = 57.18, ["Neon"] = 15.74, ["Neon|Fly"] = 70.71, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 73.7, ["Mega"] = 99.75, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://13894169749"] = {name = "Black Kite", prices = {["default"] = 2.1, ["Fly"] = 31.77, ["Ride"] = 20.11, ["Fly|Ride"] = 35.44, ["Neon"] = 32.68, ["Neon|Ride"] = 49.77, ["Neon|Fly|Ride"] = 70.94, ["Mega"] = 122.8, ["Mega|Fly|Ride"] = 194.78}},
    ["rbxassetid://4506925595"] = {name = "Polar Bear", prices = {["default"] = 101.75, ["Fly"] = 155.79, ["Ride"] = 129.72, ["Fly|Ride"] = 191.98, ["Neon"] = 439.66, ["Neon|Ride"] = 395.51, ["Neon|Fly|Ride"] = 542.05, ["Mega|Fly|Ride"] = 1837.5}},
    ["rbxassetid://14639006189"] = {name = "Canada Goose", prices = {["default"] = 6.43, ["Ride"] = 57.18, ["Fly|Ride"] = 206.07, ["Neon"] = 70.86, ["Neon|Ride"] = 105.88, ["Neon|Fly|Ride"] = 892.35, ["Mega"] = 282.63, ["Mega|Ride"] = 409.66, ["Mega|Fly|Ride"] = 419.62}},
    ["rbxassetid://5721844402"] = {name = "Triceratops", prices = {["default"] = 2.1, ["Fly"] = 17.75, ["Ride"] = 16.21, ["Fly|Ride"] = 63.52, ["Neon"] = 17.48, ["Neon|Ride"] = 57.18, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 249.9, ["Mega|Ride"] = 255.94, ["Mega|Fly|Ride"] = 249.27}},
    ["rbxassetid://83805820117149"] = {name = "Golden Jaguar", prices = {["default"] = 20.89, ["Ride"] = 42.39, ["Fly|Ride"] = 156.19, ["Neon"] = 77.44, ["Neon|Ride"] = 115.77, ["Neon|Fly|Ride"] = 249.38, ["Mega"] = 508.22, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 592.78}},
    ["rbxassetid://13936754497"] = {name = "Pinocchio", prices = {["default"] = 3.93}},
    ["rbxassetid://17059776562"] = {name = "Ankylosaurus", prices = {["default"] = 2.1, ["Ride"] = 16.93, ["Neon"] = 13.13, ["Neon|Fly|Ride"] = 565.26, ["Mega"] = 281.54, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 282.63}},
    ["rbxassetid://3181727813"] = {name = "Horse", prices = {["default"] = 22.32, ["Fly"] = 32.82, ["Ride"] = 26.17, ["Fly|Ride"] = 36.75, ["Neon|Fly"] = 101818.18, ["Neon|Ride"] = 127.03, ["Neon|Fly|Ride"] = 126.36, ["Mega"] = 2117.05, ["Mega|Ride"] = 692.28, ["Mega|Fly|Ride"] = 464.63}},
    ["rbxassetid://101098195340953"] = {name = "Mexican Wolf", prices = {["default"] = 2.1, ["Ride"] = 63.52, ["Neon"] = 2.1, ["Neon|Ride"] = 31.21, ["Neon|Fly|Ride"] = 84.61, ["Mega"] = 19.06, ["Mega|Ride"] = 45.92, ["Mega|Fly|Ride"] = 154.79}},
    ["rbxassetid://13894408663"] = {name = "Seagull", prices = {["default"] = 3.94, ["Fly"] = 10.6, ["Ride"] = 28.59, ["Fly|Ride"] = 84.69, ["Neon"] = 15.74, ["Neon|Ride"] = 231.07, ["Neon|Fly|Ride"] = 231.07, ["Mega"] = 226.53, ["Mega|Fly"] = 385.79, ["Mega|Ride"] = 203.44, ["Mega|Fly|Ride"] = 309.75}},
    ["rbxassetid://6998403532"] = {name = "Sasquatch", prices = {["default"] = 2.1, ["Fly"] = 42.36, ["Ride"] = 12.8, ["Fly|Ride"] = 39.37, ["Neon"] = 9.64, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 99.52, ["Mega|Ride"] = 119.25, ["Mega|Fly|Ride"] = 168}},
    ["rbxassetid://108348392849720"] = {name = "Water Opossum", prices = {["default"] = 2.1, ["Ride"] = 28.5, ["Neon"] = 3.62, ["Neon|Ride"] = 27.69, ["Neon|Fly|Ride"] = 70.94, ["Mega"] = 36.75, ["Mega|Ride"] = 60.37, ["Mega|Fly|Ride"] = 204.75}},
    ["rbxassetid://11758575705"] = {name = "Moon Rabbit", prices = {["default"] = 26.25, ["Fly"] = 154.83, ["Ride"] = 29.71, ["Neon"] = 129.94, ["Neon|Ride"] = 194.57, ["Mega"] = 730.4, ["Mega|Ride"] = 672, ["Mega|Fly|Ride"] = 585.38}},
    ["rbxassetid://15922874831"] = {name = "Roadrunner", prices = {["default"] = 2.1, ["Ride"] = 59.07, ["Fly|Ride"] = 209.99, ["Neon"] = 47.14, ["Neon|Ride"] = 79.41, ["Mega"] = 211.72, ["Mega|Ride"] = 308.39, ["Mega|Fly|Ride"] = 988.67}},
    ["rbxassetid://6060988175"] = {name = "Snowman", prices = {["default"] = 7.41, ["Fly"] = 29.55, ["Ride"] = 31.66, ["Fly|Ride"] = 52.5, ["Neon"] = 49.41, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 44.63, ["Neon|Fly|Ride"] = 134.46, ["Mega"] = 328.13, ["Mega|Ride"] = 240.14, ["Mega|Fly|Ride"] = 416.73}},
    ["rbxassetid://12720029414"] = {name = "Wood Pigeon", prices = {["default"] = 57.74, ["Fly"] = 209.61, ["Ride"] = 84, ["Fly|Ride"] = 353.56, ["Neon"] = 415.91, ["Neon|Ride"] = 428.61, ["Neon|Fly|Ride"] = 423.42, ["Mega|Fly|Ride"] = 1693.64}},
    ["rbxassetid://136340738568203"] = {name = "Mr Whiskerpips", prices = {["default"] = 15.44, ["Fly"] = 91.88, ["Ride"] = 45.89, ["Fly|Ride"] = 118.13, ["Neon"] = 65.58, ["Neon|Ride"] = 103.59, ["Neon|Fly|Ride"] = 156.66, ["Mega"] = 311.01, ["Mega|Ride"] = 304.15, ["Mega|Fly|Ride"] = 301.88}},
    ["rbxassetid://127204329704553"] = {name = "German Shepherd", prices = {["default"] = 65.63, ["Ride"] = 97.63, ["Fly|Ride"] = 163.02, ["Neon"] = 144.37, ["Neon|Ride"] = 141.64, ["Neon|Fly|Ride"] = 320.83, ["Mega"] = 909.28, ["Mega|Ride"] = 755.76, ["Mega|Fly|Ride"] = 732.52}},
    ["rbxassetid://99868640713300"] = {name = "Puptune", prices = {["default"] = 17.07, ["Fly"] = 196.88, ["Ride"] = 45.52, ["Fly|Ride"] = 104.81, ["Neon"] = 65.42, ["Neon|Fly"] = 249.38, ["Neon|Ride"] = 116.82, ["Neon|Fly|Ride"] = 225.29, ["Mega"] = 229.69, ["Mega|Ride"] = 328.13, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://9993276067"] = {name = "2022 Uplift Butterfly", prices = {["default"] = 3.94, ["Fly"] = 28.39, ["Ride"] = 23, ["Fly|Ride"] = 105, ["Neon"] = 20.08, ["Neon|Ride"] = 84.69, ["Neon|Fly|Ride"] = 554.54, ["Mega"] = 622.55, ["Mega|Fly"] = 156.68, ["Mega|Ride"] = 1058.53, ["Mega|Fly|Ride"] = 392.72}},
    ["rbxassetid://136574776317301"] = {name = "Sweetheart Rat", prices = {["default"] = 11.7, ["Fly"] = 77.7, ["Ride"] = 42.68, ["Fly|Ride"] = 131.25, ["Neon"] = 52.49, ["Neon|Ride"] = 141.75, ["Neon|Fly|Ride"] = 525, ["Mega"] = 211.57, ["Mega|Ride"] = 331.56, ["Mega|Fly|Ride"] = 354.38}},
    ["rbxassetid://17649489402"] = {name = "Cow Calf", prices = {["default"] = 7.51, ["Ride"] = 32.85, ["Fly|Ride"] = 78.75, ["Neon"] = 31.18, ["Neon|Ride"] = 57.14, ["Mega"] = 234.94, ["Mega|Fly"] = 706.05, ["Mega|Ride"] = 301.43, ["Mega|Fly|Ride"] = 393.38}},
    ["rbxassetid://77869404304609"] = {name = "Budgie Witch", prices = {["default"] = 2.1, ["Fly"] = 5363.53, ["Neon"] = 2.1, ["Neon|Ride"] = 32.8, ["Neon|Fly|Ride"] = 46.23, ["Mega"] = 15.74, ["Mega|Fly"] = 141.86, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 163.67}},
    ["rbxassetid://111676861947081"] = {name = "The Black Dog", prices = {["default"] = 2.1, ["Ride"] = 32.83, ["Neon"] = 6.55, ["Neon|Fly"] = 105.88, ["Neon|Ride"] = 78.89, ["Neon|Fly|Ride"] = 105, ["Mega"] = 112.32, ["Mega|Ride"] = 124.69, ["Mega|Fly|Ride"] = 275.23}},
    ["rbxassetid://13104122472"] = {name = "Borhyaena Gigantica", prices = {["default"] = 2.1, ["Ride"] = 63.52, ["Neon"] = 9.19, ["Neon|Ride"] = 70.91, ["Mega"] = 214.83, ["Mega|Ride"] = 190.55}},
    ["rbxassetid://105232492496005"] = {name = "Firefighter Gibbon", prices = {["default"] = 3.93, ["Ride"] = 31.21, ["Neon"] = 17.89, ["Neon|Ride"] = 84.69, ["Neon|Fly|Ride"] = 281.58, ["Mega"] = 97.13, ["Mega|Ride"] = 111.57, ["Mega|Fly|Ride"] = 249.83}},
    ["rbxassetid://3409443514"] = {name = "Elephant", prices = {["default"] = 476.44, ["Ride"] = 484, ["Fly|Ride"] = 556.5, ["Neon|Ride"] = 1575, ["Neon|Fly|Ride"] = 1351.88, ["Mega|Fly|Ride"] = 5249.99}},
    ["rbxassetid://10137833682"] = {name = "Brown-Chested Pheasant", prices = {["default"] = 3.94, ["Fly"] = 56.26, ["Ride"] = 24.36, ["Fly|Ride"] = 62.53, ["Neon"] = 32.7, ["Neon|Ride"] = 119.01, ["Mega"] = 113.27, ["Mega|Ride"] = 300.32, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://12490691849"] = {name = "Gecko", prices = {["default"] = 6.36, ["Fly"] = 70.79, ["Ride"] = 28.49, ["Fly|Ride"] = 84.69, ["Neon"] = 78.75, ["Neon|Fly"] = 315, ["Neon|Ride"] = 141.86, ["Neon|Fly|Ride"] = 108.84, ["Mega"] = 282.63, ["Mega|Ride"] = 242.82, ["Mega|Fly|Ride"] = 341.25}},
    ["rbxassetid://9913459163"] = {name = "Trapdoor Snail", prices = {["default"] = 2.1, ["Fly"] = 91.88, ["Ride"] = 23.23, ["Fly|Ride"] = 317.57, ["Neon"] = 17.35, ["Neon|Ride"] = 154.83, ["Mega|Ride"] = 354.38, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://124413732651376"] = {name = "Gumball Caterpillar", prices = {["default"] = 2.1, ["Fly"] = 101.06, ["Ride"] = 20.98, ["Fly|Ride"] = 141.86, ["Neon"] = 3.94, ["Neon|Fly"] = 42.31, ["Neon|Ride"] = 26.19, ["Neon|Fly|Ride"] = 99.52, ["Mega"] = 41.92, ["Mega|Fly"] = 222.31, ["Mega|Ride"] = 70.88, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://96107383056013"] = {name = "Gummy Guana", prices = {["default"] = 2.1, ["Ride"] = 14.42, ["Neon"] = 2.1, ["Neon|Ride"] = 21.19, ["Neon|Fly|Ride"] = 115.52, ["Mega"] = 19.06, ["Mega|Ride"] = 44.5, ["Mega|Fly|Ride"] = 185.37}},
    ["rbxassetid://3261465951"] = {name = "Blue Egg", prices = {["default"] = 1115.63}},
    ["rbxassetid://11245006051"] = {name = "Therapy Dog", prices = {["default"] = 5.03, ["Ride"] = 32.71, ["Fly|Ride"] = 323.64, ["Neon"] = 35.82, ["Neon|Fly"] = 141.86, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 145.69, ["Mega"] = 523.98, ["Mega|Ride"] = 383.03, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://76323474173289"] = {name = "Kelp Crewmate", prices = {["default"] = 2.1, ["Neon"] = 6.71, ["Neon|Ride"] = 70.94, ["Neon|Fly|Ride"] = 123.63, ["Mega"] = 32.69, ["Mega|Ride"] = 308.44, ["Mega|Fly|Ride"] = 123.6}},
    ["rbxassetid://14978701264"] = {name = "Scarecrow Horse", prices = {["default"] = 2.1, ["Fly"] = 42.36, ["Ride"] = 15.88, ["Fly|Ride"] = 65.63, ["Neon"] = 8.07, ["Neon|Ride"] = 46.23, ["Neon|Fly|Ride"] = 105, ["Mega"] = 52.5, ["Mega|Ride"] = 139.86, ["Mega|Fly|Ride"] = 228.65}},
    ["rbxassetid://3409443801"] = {name = "Lion", prices = {["default"] = 367.5, ["Ride"] = 412.13, ["Fly|Ride"] = 469.3, ["Neon|Ride"] = 1552.87, ["Neon|Fly|Ride"] = 1050, ["Mega|Fly|Ride"] = 7678.52}},
    ["rbxassetid://13979014954"] = {name = "Fossa", prices = {["default"] = 3.97, ["Fly"] = 196.88, ["Ride"] = 57.18, ["Neon"] = 22.82, ["Neon|Ride"] = 131.25, ["Mega"] = 458.07}},
    ["rbxassetid://137886461285917"] = {name = "Angus Cow", prices = {["default"] = 2.1, ["Ride"] = 20.89, ["Neon"] = 3.73, ["Neon|Fly"] = 28.6, ["Neon|Ride"] = 24.34, ["Mega"] = 24.65, ["Mega|Fly"] = 189, ["Mega|Ride"] = 67.13, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://128343324254978"] = {name = "Blue Cat", prices = {["default"] = 2.1, ["Ride"] = 846.83, ["Fly|Ride"] = 240.3, ["Neon"] = 2.1, ["Neon|Ride"] = 52.39, ["Mega"] = 19.69, ["Mega|Ride"] = 123.6, ["Mega|Fly|Ride"] = 231.02}},
    ["rbxassetid://79274485636628"] = {name = "Indian Flying Fox", prices = {["default"] = 9.79, ["Fly"] = 74.82, ["Ride"] = 36.01, ["Fly|Ride"] = 141.86, ["Neon"] = 38.51, ["Neon|Ride"] = 58.93, ["Neon|Fly|Ride"] = 115.55, ["Mega"] = 211.53, ["Mega|Ride"] = 312.29, ["Mega|Fly|Ride"] = 304.87}},
    ["rbxassetid://96039704958671"] = {name = "Singularity Pisces", prices = {["default"] = 9.19, ["Neon"] = 113.27, ["Neon|Fly|Ride"] = 787.5, ["Mega"] = 385.79, ["Mega|Ride"] = 565.26, ["Mega|Fly|Ride"] = 1040.17}},
    ["rbxassetid://12489494348"] = {name = "Komodo Dragon", prices = {["default"] = 3.93, ["Ride"] = 28.6, ["Neon"] = 78.3, ["Mega"] = 582.75, ["Mega|Ride"] = 375.8, ["Mega|Fly|Ride"] = 479.07}},
    ["rbxassetid://14360919129"] = {name = "Flaming Zebra", prices = {["default"] = 9.19, ["Ride"] = 42.36, ["Fly|Ride"] = 170.46, ["Neon|Ride"] = 108.62, ["Neon|Fly|Ride"] = 565.26, ["Mega"] = 563.15, ["Mega|Ride"] = 440.55, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://108242367048842"] = {name = "Honey Badger", prices = {["default"] = 334.69, ["Ride"] = 360.94, ["Fly|Ride"] = 693.16, ["Neon"] = 1312.5, ["Neon|Ride"] = 1195.14, ["Neon|Fly|Ride"] = 1331.18, ["Mega|Fly|Ride"] = 3148.69}},
    ["rbxassetid://11119262646"] = {name = "Evil Chickatrice", prices = {["default"] = 2.1, ["Ride"] = 21.19, ["Fly|Ride"] = 45.94, ["Neon"] = 41.41, ["Neon|Ride"] = 31.5, ["Neon|Fly|Ride"] = 211.72, ["Mega"] = 529.77, ["Mega|Ride"] = 282.63, ["Mega|Fly|Ride"] = 281.58}},
    ["rbxassetid://120631772928905"] = {name = "Subzero Scorpion", prices = {["default"] = 6.57, ["Ride"] = 52.38, ["Fly|Ride"] = 99.52, ["Neon"] = 28.6, ["Mega"] = 1268.12, ["Mega|Fly|Ride"] = 971.25}},
    ["rbxassetid://70394243440806"] = {name = "Ghostly Cat", prices = {["default"] = 6.45, ["Ride"] = 41.91, ["Fly|Ride"] = 157.5, ["Neon"] = 27.98, ["Neon|Ride"] = 54.24, ["Neon|Fly|Ride"] = 70.94, ["Mega"] = 120.95, ["Mega|Ride"] = 161.19, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://108186720416551"] = {name = "Storm Condor", prices = {["default"] = 2.1, ["Ride"] = 31.5, ["Fly|Ride"] = 99.52, ["Neon"] = 10.37, ["Neon|Fly"] = 139.74, ["Neon|Ride"] = 65.63, ["Mega"] = 30.55, ["Mega|Fly"] = 127.03, ["Mega|Ride"] = 101.07, ["Mega|Fly|Ride"] = 135.51}},
    ["rbxassetid://11181152874"] = {name = "Mule", prices = {["default"] = 31.18, ["Ride"] = 83.64, ["Neon"] = 182.94, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 273, ["Mega"] = 2493.75, ["Mega|Ride"] = 973.86, ["Mega|Fly|Ride"] = 917.84}},
    ["rbxassetid://94781392732758"] = {name = "Onza", prices = {["default"] = 2.1, ["Fly"] = 577.64, ["Ride"] = 21.13, ["Fly|Ride"] = 72.1, ["Neon"] = 6.56, ["Neon|Fly"] = 42.35, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 103.64, ["Mega"] = 49.96, ["Mega|Ride"] = 61.14, ["Mega|Fly|Ride"] = 139.33}},
    ["rbxassetid://102763887893057"] = {name = "Cherub Chipmunk", prices = {["default"] = 2.1, ["Ride"] = 21, ["Neon"] = 3.92, ["Neon|Ride"] = 24.66, ["Neon|Fly|Ride"] = 115.55, ["Mega"] = 19.74, ["Mega|Ride"] = 38.04, ["Mega|Fly|Ride"] = 141.74}},
    ["rbxassetid://104845330408668"] = {name = "Icy Porcupine", prices = {["default"] = 2.1, ["Fly"] = 90.57, ["Ride"] = 19.06, ["Fly|Ride"] = 262.5, ["Neon"] = 4.86, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 295.32, ["Mega"] = 87.87, ["Mega|Ride"] = 178.25, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://12597275903"] = {name = "White Sand Dollar", prices = {["default"] = 57.67, ["Fly"] = 51.19, ["Ride"] = 76.22, ["Fly|Ride"] = 110.14, ["Neon"] = 282.63, ["Neon|Ride"] = 380.02, ["Neon|Fly|Ride"] = 718.6, ["Mega|Ride"] = 846.83, ["Mega|Fly|Ride"] = 859.69}},
    ["rbxassetid://9901393350"] = {name = "Irish Water Spaniel", prices = {["default"] = 273, ["Ride"] = 282.63, ["Fly|Ride"] = 353.56, ["Neon"] = 1136.86, ["Neon|Ride"] = 1050, ["Neon|Fly|Ride"] = 1018.5, ["Mega"] = 12702.23, ["Mega|Fly|Ride"] = 7218.75}},
    ["rbxassetid://128640048014369"] = {name = "River Otter", prices = {["default"] = 2.63, ["Neon"] = 19.85, ["Mega"] = 68.76, ["Mega|Ride"] = 154.79, ["Mega|Fly|Ride"] = 365.27}},
    ["rbxassetid://138984599254588"] = {name = "Tree Sasquatch", prices = {["default"] = 5.51, ["Ride"] = 126, ["Neon"] = 10.49, ["Neon|Fly|Ride"] = 1735.98, ["Mega"] = 91.88, ["Mega|Ride"] = 200.99, ["Mega|Fly|Ride"] = 423.42}},
    ["rbxassetid://15870220155"] = {name = "Vulture", prices = {["default"] = 3.82, ["Fly"] = 155.19, ["Neon"] = 32.81, ["Mega"] = 478.42, ["Mega|Ride"] = 341.25}},
    ["rbxassetid://7734902490"] = {name = "Halloween Black Mummy Cat", prices = {["default"] = 2.1, ["Ride"] = 19.06, ["Neon"] = 3.93, ["Neon|Ride"] = 20.88, ["Neon|Fly|Ride"] = 99.52, ["Mega"] = 41.97, ["Mega|Ride"] = 61.74, ["Mega|Fly|Ride"] = 118.5}},
    ["rbxassetid://116677376014234"] = {name = "Sunflower Friend", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 4.25, ["Mega"] = 32.81, ["Mega|Fly"] = 127.03}},
    ["rbxassetid://13186022212"] = {name = "Grinmoire", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 19.06, ["Fly|Ride"] = 45.5, ["Neon"] = 2.1, ["Neon|Ride"] = 43.92, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 30.8, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 282.35}},
    ["rbxassetid://11119263014"] = {name = "Chickatrice", prices = {["default"] = 2.1, ["Fly"] = 13.65, ["Ride"] = 13.13, ["Fly|Ride"] = 57.75, ["Neon"] = 8.87, ["Neon|Fly"] = 31.21, ["Neon|Ride"] = 29.27, ["Neon|Fly|Ride"] = 55.13, ["Mega"] = 93.03, ["Mega|Ride"] = 164.07, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://13104110160"] = {name = "Blue Ringed Octopus", prices = {["default"] = 26.25, ["Ride"] = 30.19, ["Fly|Ride"] = 84.27, ["Neon"] = 97.13, ["Mega"] = 360.93, ["Mega|Fly"] = 393.75, ["Mega|Ride"] = 341.25, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://16088265753"] = {name = "Flaming Fox", prices = {["default"] = 65.63, ["Fly"] = 582.75, ["Ride"] = 75.87, ["Fly|Ride"] = 127.32, ["Neon"] = 370.63, ["Neon|Ride"] = 308.44, ["Neon|Fly|Ride"] = 354.38, ["Mega"] = 3080.34, ["Mega|Ride"] = 1539.11, ["Mega|Fly|Ride"] = 1365}},
    ["rbxassetid://84105347355723"] = {name = "Gibbon", prices = {["default"] = 2.1, ["Ride"] = 15.89, ["Fly|Ride"] = 48.7, ["Neon"] = 3.54, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 262.19, ["Mega"] = 43.89, ["Mega|Ride"] = 91.35}},
    ["rbxassetid://9543194411"] = {name = "Swordfish", prices = {["default"] = 2.1, ["Fly"] = 21.94, ["Ride"] = 11.95, ["Fly|Ride"] = 39.29, ["Neon"] = 3.14, ["Neon|Ride"] = 15.81, ["Neon|Fly|Ride"] = 39.3, ["Mega"] = 31.2, ["Mega|Fly"] = 157.5, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 124.69}},
    ["rbxassetid://11706157391"] = {name = "Steppe Lion", prices = {["default"] = 2.1, ["Ride"] = 24.92, ["Neon"] = 26.25, ["Neon|Ride"] = 39.29, ["Mega"] = 581.44, ["Mega|Ride"] = 616.77, ["Mega|Fly|Ride"] = 490.23}},
    ["rbxassetid://18119064023"] = {name = "Bald Eagle", prices = {["default"] = 227.06, ["Fly"] = 312.38, ["Ride"] = 282.08, ["Fly|Ride"] = 211.72, ["Neon|Ride"] = 1481.94, ["Mega"] = 5646.16, ["Mega|Fly|Ride"] = 5236.69}},
    ["rbxassetid://6060991172"] = {name = "Lynx", prices = {["default"] = 24.92, ["Fly"] = 209.89, ["Ride"] = 50.86, ["Fly|Ride"] = 119.62, ["Neon"] = 278.41, ["Neon|Ride"] = 338.73, ["Neon|Fly|Ride"] = 316.51, ["Mega|Ride"] = 612.35, ["Mega|Fly|Ride"] = 706.05}},
    ["rbxassetid://10614198346"] = {name = "Pomeranian", prices = {["default"] = 2.1, ["Ride"] = 26.24, ["Neon"] = 6.36, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 113.27, ["Mega"] = 78.75, ["Mega|Ride"] = 111.12, ["Mega|Fly|Ride"] = 190.32}},
    ["rbxassetid://13663102008"] = {name = "Angler Fish", prices = {["default"] = 2.1, ["Fly"] = 211.62, ["Ride"] = 13.17, ["Fly|Ride"] = 291.1, ["Neon"] = 15.83, ["Neon|Ride"] = 84.69, ["Mega"] = 211.32, ["Mega|Ride"] = 431.99}},
    ["rbxassetid://5067925193"] = {name = "Toy Monkey", prices = {["default"] = 24.66, ["Fly"] = 258.29, ["Ride"] = 24.94, ["Fly|Ride"] = 59.07, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 314.99, ["Mega"] = 2540.46, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 635.13}},
    ["rbxassetid://15698960105"] = {name = "Kookaburra", prices = {["default"] = 77.44, ["Ride"] = 66.94, ["Fly|Ride"] = 131.25, ["Neon"] = 519.74, ["Neon|Ride"] = 462.12, ["Neon|Fly|Ride"] = 433.13, ["Mega"] = 1385.99, ["Mega|Fly|Ride"] = 2100}},
    ["rbxassetid://14266900917"] = {name = "Ring-tailed Lemur", prices = {["default"] = 221.89, ["Fly"] = 203.44, ["Ride"] = 264.29, ["Fly|Ride"] = 287.44, ["Neon"] = 1039.76, ["Neon|Ride"] = 917.75, ["Neon|Fly|Ride"] = 1129.46, ["Mega|Ride"] = 3287.78, ["Mega|Fly|Ride"] = 3031.93}},
    ["rbxassetid://10467419131"] = {name = "Leopard Cat", prices = {["default"] = 10.19, ["Ride"] = 49.79, ["Fly|Ride"] = 197.95, ["Neon"] = 78.56, ["Neon|Ride"] = 133.77, ["Neon|Fly|Ride"] = 770.38, ["Mega"] = 346.12, ["Mega|Ride"] = 375.45, ["Mega|Fly|Ride"] = 438.97}},
    ["rbxassetid://6498256485"] = {name = "Crab", prices = {["default"] = 2.1, ["Fly"] = 24.92, ["Ride"] = 12.69, ["Fly|Ride"] = 40.24, ["Neon"] = 7.82, ["Neon|Fly"] = 70.94, ["Neon|Ride"] = 19.92, ["Neon|Fly|Ride"] = 76.39, ["Mega"] = 91.04, ["Mega|Ride"] = 99.33, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://5721843587"] = {name = "Glyptodon", prices = {["default"] = 2.63, ["Fly"] = 33.48, ["Ride"] = 16.94, ["Fly|Ride"] = 46.23, ["Neon"] = 30.18, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 77.44, ["Mega"] = 215.71, ["Mega|Ride"] = 183.65, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://13979141397"] = {name = "Giant Anteater", prices = {["default"] = 273, ["Ride"] = 286.13, ["Fly|Ride"] = 423.42, ["Neon"] = 1600.49, ["Neon|Ride"] = 1551.38, ["Neon|Fly|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 6209.28}},
    ["rbxassetid://109730629255705"] = {name = "Ruddy Duck", prices = {["default"] = 2.1, ["Ride"] = 46.59, ["Neon"] = 3.94, ["Neon|Ride"] = 207.97, ["Neon|Fly|Ride"] = 118125, ["Mega"] = 19.52, ["Mega|Ride"] = 118.12, ["Mega|Fly|Ride"] = 248.77}},
    ["rbxassetid://6498259006"] = {name = "Clownfish", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 13.07, ["Fly|Ride"] = 78.75, ["Neon"] = 19.69, ["Neon|Ride"] = 35.53, ["Neon|Fly|Ride"] = 78.68, ["Mega"] = 247.7, ["Mega|Ride"] = 138.62, ["Mega|Fly|Ride"] = 231.34}},
    ["rbxassetid://11758569695"] = {name = "Amami Rabbit", prices = {["default"] = 16, ["Ride"] = 141.65, ["Neon"] = 85.23, ["Neon|Ride"] = 99.42, ["Mega"] = 451.4, ["Mega|Ride"] = 485.42, ["Mega|Fly|Ride"] = 562.58}},
    ["rbxassetid://11505509482"] = {name = "Ice Wolf", prices = {["default"] = 61.68, ["Fly"] = 281.58, ["Ride"] = 64.32, ["Fly|Ride"] = 113.27, ["Neon|Ride"] = 453.06, ["Neon|Fly|Ride"] = 426.57, ["Mega|Fly|Ride"] = 1417.18}},
    ["rbxassetid://9994480266"] = {name = "Royal Palace Spaniel", prices = {["default"] = 15.18, ["Fly"] = 25.45, ["Ride"] = 22.23, ["Fly|Ride"] = 52.5, ["Neon"] = 65.63, ["Neon|Ride"] = 54, ["Neon|Fly|Ride"] = 87.94, ["Mega"] = 706.05, ["Mega|Ride"] = 312.29, ["Mega|Fly|Ride"] = 388.5}},
    ["rbxassetid://100897154120273"] = {name = "Clumpty", prices = {["default"] = 2.1, ["Ride"] = 15.36, ["Neon"] = 2.1, ["Neon|Ride"] = 42.36, ["Neon|Fly|Ride"] = 141.86, ["Mega"] = 19.11, ["Mega|Fly|Ride"] = 423.42}},
    ["rbxassetid://11108831285"] = {name = "Ocelot", prices = {["default"] = 2.1, ["Fly"] = 39.12, ["Ride"] = 23.63, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 19.06, ["Neon|Fly|Ride"] = 68.11, ["Mega"] = 16.44, ["Mega|Fly"] = 46.23, ["Mega|Ride"] = 35.44, ["Mega|Fly|Ride"] = 90.96}},
    ["rbxassetid://99323773370664"] = {name = "Dire Wolf", prices = {["default"] = 4.47, ["Fly"] = 70.94, ["Ride"] = 30.06, ["Fly|Ride"] = 157.35, ["Neon"] = 20.89, ["Neon|Fly"] = 115.55, ["Neon|Ride"] = 57.18, ["Neon|Fly|Ride"] = 183.94, ["Mega"] = 107.63, ["Mega|Ride"] = 144.15, ["Mega|Fly|Ride"] = 225.72}},
    ["rbxassetid://17649307413"] = {name = "Mini Pig", prices = {["default"] = 1242.3, ["Ride"] = 1141.88, ["Fly|Ride"] = 1364.99, ["Neon"] = 3959.79, ["Neon|Ride"] = 5504.31, ["Neon|Fly|Ride"] = 3675, ["Mega"] = 18206.54, ["Mega|Fly|Ride"] = 13636.88}},
    ["rbxassetid://12720029753"] = {name = "Border Collie", prices = {["default"] = 393.75, ["Ride"] = 423.36, ["Fly|Ride"] = 502.81, ["Neon|Ride"] = 1728.02, ["Neon|Fly|Ride"] = 1848.42, ["Mega"] = 13859.76, ["Mega|Fly|Ride"] = 6177.78}},
    ["rbxassetid://4440866760"] = {name = "Pig", prices = {["default"] = 251.79, ["Fly"] = 395.9, ["Ride"] = 254.63, ["Fly|Ride"] = 389.16, ["Neon"] = 612, ["Neon|Fly"] = 755.79, ["Neon|Ride"] = 682.5, ["Neon|Fly|Ride"] = 654.93, ["Mega|Fly|Ride"] = 2362.5}},
    ["rbxassetid://4506925854"] = {name = "Arctic Fox", prices = {["default"] = 249.12, ["Fly"] = 390.49, ["Ride"] = 302.28, ["Fly|Ride"] = 367.49, ["Neon"] = 776.96, ["Neon|Fly"] = 3081.09, ["Neon|Ride"] = 730.34, ["Neon|Fly|Ride"] = 603.75, ["Mega|Fly|Ride"] = 2950.11}},
    ["rbxassetid://11758575618"] = {name = "Black Moon Bear", prices = {["default"] = 2.1, ["Fly"] = 24.36, ["Ride"] = 12.74, ["Fly|Ride"] = 32.82, ["Neon"] = 4.64, ["Neon|Fly"] = 154.83, ["Neon|Ride"] = 15.89, ["Neon|Fly|Ride"] = 54.64, ["Mega"] = 65.65, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://15547272520"] = {name = "Christmas Pudding Pup", prices = {["default"] = 222.92, ["Ride"] = 286.26, ["Fly|Ride"] = 393.75, ["Neon"] = 1162.26, ["Neon|Ride"] = 786.72, ["Neon|Fly|Ride"] = 918.75, ["Mega"] = 3712.24, ["Mega|Ride"] = 4655.38, ["Mega|Fly|Ride"] = 2887.5}},
    ["rbxassetid://78519945248690"] = {name = "Zombie Chick", prices = {["default"] = 2.1, ["Fly"] = 118.02, ["Ride"] = 17.46, ["Neon"] = 6.56, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 70.7, ["Mega|Ride"] = 103.69, ["Mega|Fly|Ride"] = 231.67}},
    ["rbxassetid://10357178561"] = {name = "Ibis", prices = {["default"] = 2.1, ["Fly"] = 11.82, ["Ride"] = 12.64, ["Fly|Ride"] = 49.79, ["Neon"] = 4.57, ["Neon|Ride"] = 52.95, ["Neon|Fly|Ride"] = 63.52, ["Mega"] = 124.92, ["Mega|Ride"] = 132.57, ["Mega|Fly|Ride"] = 144.24}},
    ["rbxassetid://96759122303055"] = {name = "Clubtail Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 17.38, ["Neon|Ride"] = 28.88, ["Mega"] = 31.2, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://12778628897"] = {name = "Karate Gorilla", prices = {["default"] = 41.99, ["Ride"] = 70.94, ["Fly|Ride"] = 459.38, ["Neon"] = 273, ["Neon|Ride"] = 420, ["Mega"] = 1154.99, ["Mega|Ride"] = 770.38, ["Mega|Fly|Ride"] = 972.57}},
    ["rbxassetid://13104121371"] = {name = "Poison Dart Frog", prices = {["default"] = 2.1, ["Fly"] = 65.6, ["Ride"] = 14.44, ["Neon"] = 157.5, ["Neon|Fly|Ride"] = 282.63, ["Mega"] = 141.86, ["Mega|Ride"] = 324.98}},
    ["rbxassetid://71881209536633"] = {name = "Humbug", prices = {["default"] = 2.1, ["Fly"] = 15.89, ["Ride"] = 45.94, ["Neon"] = 2.1, ["Neon|Fly"] = 45.53, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 28.6, ["Mega"] = 17.07, ["Mega|Fly"] = 107.63, ["Mega|Ride"] = 66.68, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://11109314958"] = {name = "Ghost Wolf", prices = {["default"] = 2.1, ["Ride"] = 13.13, ["Fly|Ride"] = 48.47, ["Neon"] = 7.87, ["Neon|Fly"] = 86.44, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 61.41, ["Mega"] = 39.29, ["Mega|Fly"] = 176.78, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 107.99}},
    ["rbxassetid://16088267136"] = {name = "Wildfire Hawk", prices = {["default"] = 3.03, ["Fly"] = 57.18, ["Ride"] = 30.49, ["Fly|Ride"] = 52.5, ["Neon"] = 39.38, ["Neon|Ride"] = 54.31, ["Neon|Fly|Ride"] = 242.82, ["Mega"] = 237.57, ["Mega|Fly|Ride"] = 423.42}},
    ["rbxassetid://16898328648"] = {name = "Preppy Capuchin Monkey", prices = {["default"] = 7.65, ["Ride"] = 23.89, ["Neon"] = 131.25, ["Neon|Ride"] = 141.86, ["Neon|Fly|Ride"] = 138.62, ["Mega"] = 288.75, ["Mega|Ride"] = 338.73, ["Mega|Fly|Ride"] = 423.42}},
    ["rbxassetid://15921713413"] = {name = "Thorny Devil", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 19.69, ["Fly|Ride"] = 32.83, ["Neon"] = 26.55, ["Neon|Ride"] = 79.97, ["Neon|Fly|Ride"] = 693.17, ["Mega"] = 308.39, ["Mega|Ride"] = 141.75, ["Mega|Fly|Ride"] = 210.66}},
    ["rbxassetid://16441364976"] = {name = "Gold Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 26.23, ["Ride"] = 17.31, ["Fly|Ride"] = 84, ["Neon"] = 3.76, ["Neon|Ride"] = 23.3, ["Neon|Fly|Ride"] = 169.37, ["Mega"] = 44.63, ["Mega|Ride"] = 124.95, ["Mega|Fly|Ride"] = 317.57}},
    ["rbxassetid://8077189117"] = {name = "Puffin", prices = {["default"] = 157.5, ["Fly"] = 196.88, ["Ride"] = 168, ["Fly|Ride"] = 252, ["Neon"] = 1222.6, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 802.37, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 5646.16, ["Mega|Fly|Ride"] = 3246.49}},
    ["rbxassetid://8663441120"] = {name = "Lunar Tiger", prices = {["default"] = 2.1, ["Fly"] = 18.32, ["Ride"] = 13.12, ["Fly|Ride"] = 48.7, ["Neon"] = 2.1, ["Neon|Fly"] = 78.35, ["Neon|Ride"] = 13.13, ["Neon|Fly|Ride"] = 55.06, ["Mega"] = 35.97, ["Mega|Ride"] = 37.34, ["Mega|Fly|Ride"] = 86.82}},
    ["rbxassetid://17174216294"] = {name = "Skunk", prices = {["default"] = 6.23, ["Ride"] = 39.35, ["Fly|Ride"] = 94.5, ["Neon"] = 63.45, ["Neon|Ride"] = 114.34, ["Neon|Fly|Ride"] = 294.6, ["Mega"] = 301.88, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 462.02}},
    ["rbxassetid://13981141292"] = {name = "Kiwi", prices = {["default"] = 24.61, ["Ride"] = 69.25, ["Fly|Ride"] = 170.63, ["Neon"] = 262.5, ["Neon|Ride"] = 354.38, ["Neon|Fly|Ride"] = 427.66, ["Mega"] = 696.94, ["Mega|Ride"] = 704.99, ["Mega|Fly|Ride"] = 810.85}},
    ["rbxassetid://3409443617"] = {name = "Meerkat", prices = {["default"] = 123.63, ["Fly"] = 205.37, ["Ride"] = 194.4, ["Fly|Ride"] = 258.2, ["Neon"] = 716.63, ["Neon|Ride"] = 761.65, ["Neon|Fly|Ride"] = 846.83, ["Mega|Ride"] = 2919.4, ["Mega|Fly|Ride"] = 2962.8}},
    ["rbxassetid://99042906016947"] = {name = "Seafoam Butterfly", prices = {["default"] = 13.48, ["Neon"] = 111.57, ["Neon|Ride"] = 99.52, ["Mega"] = 326.17, ["Mega|Ride"] = 338.73, ["Mega|Fly|Ride"] = 706.05}},
    ["rbxassetid://15504847683"] = {name = "Gingerbread Hare", prices = {["default"] = 11.12, ["Ride"] = 70.91, ["Fly|Ride"] = 169.37, ["Neon"] = 169.15, ["Neon|Ride"] = 338.73, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 462.29, ["Mega|Ride"] = 890.51, ["Mega|Fly|Ride"] = 845.77}},
    ["rbxassetid://15302316802"] = {name = "Peppermint Penguin", prices = {["default"] = 866.25, ["Fly"] = 1248.01, ["Ride"] = 918.75, ["Fly|Ride"] = 1082.82, ["Neon|Ride"] = 6351.12, ["Neon|Fly|Ride"] = 3675, ["Mega"] = 18560.08, ["Mega|Fly|Ride"] = 18506.25}},
    ["rbxassetid://10318106124"] = {name = "Scarlet Butterfly", prices = {["default"] = 7.49, ["Fly"] = 15.74, ["Ride"] = 27.5, ["Fly|Ride"] = 59.07, ["Neon"] = 27.2, ["Neon|Fly"] = 111.57, ["Neon|Ride"] = 77.42, ["Neon|Fly|Ride"] = 200.82, ["Mega"] = 211.72, ["Mega|Fly"] = 565.26, ["Mega|Ride"] = 175.72, ["Mega|Fly|Ride"] = 532.35}},
    ["rbxassetid://14145989411"] = {name = "Toy Poodle", prices = {["default"] = 7.62, ["Fly"] = 13972.46, ["Ride"] = 35.57, ["Neon"] = 26.24, ["Neon|Ride"] = 88.92, ["Neon|Fly|Ride"] = 144.74, ["Mega"] = 210.66, ["Mega|Ride"] = 312.29, ["Mega|Fly|Ride"] = 363.09}},
    ["rbxassetid://82833859118891"] = {name = "Snowy Mammoth", prices = {["default"] = 2.1, ["Fly"] = 92.44, ["Ride"] = 20.11, ["Fly|Ride"] = 942.38, ["Neon"] = 7.6, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 308.46, ["Mega"] = 72.1, ["Mega|Ride"] = 112.22, ["Mega|Fly|Ride"] = 362.25}},
    ["rbxassetid://12917346501"] = {name = "Happy Duckling", prices = {["default"] = 13.5, ["Ride"] = 33.1, ["Fly|Ride"] = 96.34, ["Neon"] = 82.49, ["Neon|Ride"] = 81.03, ["Neon|Fly|Ride"] = 186.94, ["Mega"] = 341.16, ["Mega|Ride"] = 288.74, ["Mega|Fly|Ride"] = 378}},
    ["rbxassetid://7064993901"] = {name = "2021 Uplift Butterfly", prices = {["default"] = 2.1, ["Fly"] = 16.95, ["Ride"] = 19.06, ["Fly|Ride"] = 38.99, ["Neon"] = 11.82, ["Neon|Fly"] = 42.36, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 79.65, ["Mega"] = 88.93, ["Mega|Fly|Ride"] = 160.13}},
    ["rbxassetid://10926054144"] = {name = "Slug", prices = {["default"] = 2.1, ["Ride"] = 13.13, ["Neon"] = 6.57, ["Neon|Fly"] = 13125, ["Neon|Ride"] = 25.47, ["Neon|Fly|Ride"] = 77.37, ["Mega"] = 70.18, ["Mega|Ride"] = 99.52, ["Mega|Fly|Ride"] = 111.6}},
    ["rbxassetid://11571113906"] = {name = "Glacier Moth", prices = {["default"] = 102.36, ["Ride"] = 211.72, ["Fly|Ride"] = 262.54, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 776.96, ["Mega|Fly|Ride"] = 3103.58}},
    ["rbxassetid://73641371341710"] = {name = "Ice Cube", prices = {["default"] = 3.94, ["Ride"] = 26.24, ["Neon"] = 7.64, ["Neon|Fly"] = 77.42, ["Neon|Ride"] = 26.5, ["Neon|Fly|Ride"] = 141.65, ["Mega"] = 65.58, ["Mega|Fly"] = 141.86, ["Mega|Ride"] = 92.11, ["Mega|Fly|Ride"] = 177.19}},
    ["rbxassetid://13077767764"] = {name = "Eel", prices = {["default"] = 3.44, ["Fly"] = 408.19, ["Ride"] = 42.36, ["Neon"] = 30.19, ["Neon|Ride"] = 313.38, ["Neon|Fly|Ride"] = 108.62, ["Mega"] = 177.19, ["Mega|Ride"] = 194.54, ["Mega|Fly|Ride"] = 330.75}},
    ["rbxassetid://134995672989153"] = {name = "Hammerhead Shark", prices = {["default"] = 2.1, ["Fly"] = 63.26, ["Ride"] = 21, ["Neon"] = 17.07, ["Neon|Ride"] = 48.7, ["Neon|Fly|Ride"] = 203.03, ["Mega"] = 78.66, ["Mega|Ride"] = 98.37, ["Mega|Fly|Ride"] = 324.85}},
    ["rbxassetid://15555939727"] = {name = "Snow Monkey", prices = {["default"] = 98.44, ["Fly"] = 262.5, ["Ride"] = 157.5, ["Fly|Ride"] = 414.1, ["Neon"] = 393.75, ["Neon|Ride"] = 519.75, ["Neon|Fly|Ride"] = 546, ["Mega"] = 1480.88, ["Mega|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 1412.09}},
    ["rbxassetid://11758575992"] = {name = "Water Rabbit", prices = {["default"] = 35.83, ["Ride"] = 53.16, ["Fly|Ride"] = 529.27, ["Neon"] = 114.91, ["Neon|Fly"] = 154.83, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 367.5, ["Mega"] = 575.36, ["Mega|Ride"] = 446.25, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://90987982535884"] = {name = "Great Pyrenees", prices = {["default"] = 18.73, ["Fly"] = 70.94, ["Ride"] = 31.21, ["Neon"] = 78.75, ["Neon|Ride"] = 138.65, ["Neon|Fly|Ride"] = 167.94, ["Mega"] = 393.74, ["Mega|Ride"] = 446.99, ["Mega|Fly|Ride"] = 431.82}},
    ["rbxassetid://84560154336174"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 31.21, ["Neon"] = 2.63, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 33.33, ["Mega"] = 22.28, ["Mega|Ride"] = 74.72}},
    ["rbxassetid://4506847061"] = {name = "Reindeer", prices = {["default"] = 64.03, ["Fly"] = 86.51, ["Ride"] = 87.76, ["Fly|Ride"] = 154.83, ["Neon"] = 288.74, ["Neon|Fly"] = 262.49, ["Neon|Ride"] = 338.7, ["Neon|Fly|Ride"] = 262.5, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://98687388677942"] = {name = "Moonpine", prices = {["default"] = 2.1, ["Ride"] = 19.29, ["Neon"] = 6.36, ["Neon|Fly|Ride"] = 588, ["Mega"] = 52.95}},
    ["rbxassetid://11109032702"] = {name = "Green Amazon", prices = {["default"] = 11.58, ["Fly"] = 138.65, ["Ride"] = 20.98, ["Fly|Ride"] = 73.28, ["Neon"] = 44.83, ["Neon|Ride"] = 54, ["Neon|Fly|Ride"] = 247.25, ["Mega"] = 317.57, ["Mega|Ride"] = 312.29, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://3743730108"] = {name = "Black Panther", prices = {["default"] = 31.47, ["Ride"] = 63.45, ["Fly|Ride"] = 137.59, ["Neon"] = 211.81, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 216.57, ["Mega"] = 840, ["Mega|Ride"] = 1002.43, ["Mega|Fly|Ride"] = 1045.84}},
    ["rbxassetid://3181727398"] = {name = "Chocolate Labrador", prices = {["default"] = 2.1, ["Fly"] = 12.49, ["Ride"] = 13.54, ["Fly|Ride"] = 26.24, ["Neon"] = 2.1, ["Neon|Fly"] = 15.88, ["Neon|Ride"] = 12.79, ["Neon|Fly|Ride"] = 36.58, ["Mega"] = 16.94, ["Mega|Fly"] = 35.97, ["Mega|Ride"] = 30.35, ["Mega|Fly|Ride"] = 57.7}},
    ["rbxassetid://134636987874448"] = {name = "Nebula Snake", prices = {["default"] = 2.1, ["Ride"] = 24.94, ["Fly|Ride"] = 98.65, ["Neon"] = 9.08, ["Neon|Ride"] = 38.12, ["Neon|Fly|Ride"] = 97.02, ["Mega"] = 141.86, ["Mega|Ride"] = 206.76, ["Mega|Fly|Ride"] = 412.55}},
    ["rbxassetid://13104122150"] = {name = "Hippo", prices = {["default"] = 14.18, ["Ride"] = 41.1, ["Fly|Ride"] = 141.86, ["Neon"] = 111.57, ["Neon|Ride"] = 151.36, ["Neon|Fly|Ride"] = 616.92, ["Mega"] = 505.89, ["Mega|Ride"] = 509.24, ["Mega|Fly|Ride"] = 586.43}},
    ["rbxassetid://103821295208934"] = {name = "Black Rhino", prices = {["default"] = 2.1, ["Ride"] = 15.89, ["Fly|Ride"] = 211.72, ["Neon"] = 2.1, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 16.69, ["Mega|Ride"] = 38.28, ["Mega|Fly|Ride"] = 334.69}},
    ["rbxassetid://14782580070"] = {name = "Undead Elk", prices = {["default"] = 2.63, ["Fly"] = 210, ["Ride"] = 19.65, ["Fly|Ride"] = 59.07, ["Neon"] = 16.95, ["Neon|Ride"] = 68.25, ["Neon|Fly|Ride"] = 211.72, ["Mega"] = 565.26, ["Mega|Fly"] = 787.5, ["Mega|Ride"] = 282.19, ["Mega|Fly|Ride"] = 422}},
    ["rbxassetid://8566683782"] = {name = "Giant Blue Scarab", prices = {["default"] = 10.08, ["Fly"] = 42.29, ["Ride"] = 17.43, ["Fly|Ride"] = 107.63, ["Neon"] = 71.91, ["Neon|Ride"] = 76.18, ["Neon|Fly|Ride"] = 113.27, ["Mega|Fly|Ride"] = 381.08}},
    ["rbxassetid://14850232913"] = {name = "Cute-A-Cabra", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Fly|Ride"] = 78.35, ["Neon"] = 15.59, ["Neon|Fly"] = 699.57, ["Neon|Ride"] = 39.22, ["Neon|Fly|Ride"] = 100.06, ["Mega"] = 196.87, ["Mega|Ride"] = 216, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://15508248825"] = {name = "Eggnog Dog", prices = {["default"] = 13.13, ["Fly"] = 2117.05, ["Ride"] = 31.49, ["Neon"] = 65.21, ["Neon|Ride"] = 208.69, ["Neon|Fly|Ride"] = 6159.53, ["Mega"] = 231.02, ["Mega|Ride"] = 288.75, ["Mega|Fly|Ride"] = 385.79}},
    ["rbxassetid://17822797244"] = {name = "Orange Betta Fish", prices = {["default"] = 2.1, ["Fly"] = 32.82, ["Ride"] = 18.24, ["Fly|Ride"] = 126.27, ["Neon"] = 5.24, ["Neon|Ride"] = 39.38, ["Mega"] = 200.08, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 270.69}},
    ["rbxassetid://9922274393"] = {name = "Retired Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://103431939950304"] = {name = "Pink Dog", prices = {["default"] = 2.1, ["Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Ride"] = 21.19, ["Mega"] = 19.08, ["Mega|Ride"] = 124.69}},
    ["rbxassetid://15227882502"] = {name = "Christmas Future Egg", prices = {["default"] = 28.86}},
    ["rbxassetid://12597276740"] = {name = "Red Sand Dollar", prices = {["default"] = 44.63, ["Fly"] = 91.88, ["Ride"] = 68.25, ["Fly|Ride"] = 109.86, ["Neon"] = 210, ["Neon|Ride"] = 254.05, ["Neon|Fly|Ride"] = 1058.53, ["Mega|Ride"] = 1129.46, ["Mega|Fly|Ride"] = 531.57}},
    ["rbxassetid://136447612467002"] = {name = "Glyptodon Ducky", prices = {["default"] = 2.1, ["Fly|Ride"] = 141.86, ["Neon"] = 2.1, ["Mega"] = 19.11, ["Mega|Ride"] = 100.49, ["Mega|Fly|Ride"] = 167.26}},
    ["rbxassetid://101033810950061"] = {name = "Sea Slug", prices = {["default"] = 498.37, ["Fly"] = 462.12, ["Ride"] = 514.5, ["Fly|Ride"] = 654.94, ["Neon"] = 1595.21, ["Neon|Ride"] = 2328.76, ["Neon|Fly|Ride"] = 1312.5, ["Mega"] = 16936.31, ["Mega|Fly|Ride"] = 5638.75}},
    ["rbxassetid://14353536658"] = {name = "Birthday Butterfly 2023", prices = {["default"] = 2.1, ["Fly"] = 26.24, ["Ride"] = 38.96, ["Fly|Ride"] = 78.35, ["Neon"] = 22.97, ["Neon|Ride"] = 98.22, ["Neon|Fly|Ride"] = 231.07, ["Mega|Fly|Ride"] = 507.35}},
    ["rbxassetid://9938967851"] = {name = "Tan Chow-Chow", prices = {["default"] = 2.1, ["Fly"] = 91.88, ["Ride"] = 15.65, ["Fly|Ride"] = 46.23, ["Neon"] = 15.72, ["Neon|Ride"] = 35.47, ["Neon|Fly|Ride"] = 61.69, ["Mega"] = 262.4, ["Mega|Ride"] = 151.7, ["Mega|Fly|Ride"] = 229.69}},
    ["rbxassetid://14448124117"] = {name = "Chipmunk", prices = {["default"] = 13.48, ["Ride"] = 59.07, ["Fly|Ride"] = 85.32, ["Neon"] = 78.33, ["Neon|Ride"] = 92.11, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 790.73, ["Mega|Ride"] = 446.25, ["Mega|Fly|Ride"] = 550.45}},
    ["rbxassetid://13104108894"] = {name = "Lammergeier", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 31.49, ["Fly|Ride"] = 393.75, ["Neon"] = 32.82, ["Neon|Ride"] = 65.63, ["Mega"] = 229.69, ["Mega|Ride"] = 143.98, ["Mega|Fly|Ride"] = 708.75}},
    ["rbxassetid://14446659851"] = {name = "Raccoon", prices = {["default"] = 8.81, ["Ride"] = 56.44, ["Fly|Ride"] = 157.5, ["Neon"] = 65.39, ["Neon|Ride"] = 140.78, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 505.99, ["Mega|Ride"] = 249.38, ["Mega|Fly|Ride"] = 488.92}},
    ["rbxassetid://84477079324217"] = {name = "Peachick", prices = {["default"] = 3.94, ["Fly"] = 105, ["Ride"] = 24.24, ["Fly|Ride"] = 131.25, ["Neon"] = 15.65, ["Neon|Ride"] = 56.81, ["Neon|Fly|Ride"] = 184.86, ["Mega"] = 157.5, ["Mega|Fly"] = 489.04, ["Mega|Ride"] = 274.17, ["Mega|Fly|Ride"] = 366.21}},
    ["rbxassetid://9718162456"] = {name = "Donkey", prices = {["default"] = 2.1, ["Fly"] = 28.6, ["Ride"] = 10.39, ["Fly|Ride"] = 76.22, ["Neon"] = 2.1, ["Neon|Fly"] = 41.99, ["Neon|Ride"] = 18.96, ["Neon|Fly|Ride"] = 59.76, ["Mega"] = 13.07, ["Mega|Fly"] = 62.34, ["Mega|Ride"] = 28.88, ["Mega|Fly|Ride"] = 84}},
    ["rbxassetid://93800993117604"] = {name = "Love Bird", prices = {["default"] = 12.74, ["Ride"] = 31.4, ["Fly|Ride"] = 157.94, ["Neon"] = 21.19, ["Neon|Fly"] = 385.87, ["Neon|Ride"] = 84.69, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 132.56, ["Mega|Ride"] = 140.93, ["Mega|Fly|Ride"] = 366.19}},
    ["rbxassetid://13665143675"] = {name = "Lion Cub", prices = {["default"] = 272.9, ["Ride"] = 276.94, ["Fly|Ride"] = 351.75, ["Neon"] = 1480.5, ["Neon|Ride"] = 989.63, ["Neon|Fly|Ride"] = 1079.03, ["Mega|Fly|Ride"] = 3281.25}},
    ["rbxassetid://13883284001"] = {name = "Ice Cream Hermit Crab", prices = {["default"] = 63, ["Ride"] = 99.52, ["Fly|Ride"] = 184.86, ["Neon"] = 390.49, ["Neon|Ride"] = 423.94, ["Neon|Fly|Ride"] = 508.1, ["Mega"] = 4234.09, ["Mega|Ride"] = 1376.09, ["Mega|Fly|Ride"] = 1410.98}},
    ["rbxassetid://8938701212"] = {name = "Woodpecker", prices = {["default"] = 2.1, ["Fly"] = 28.49, ["Ride"] = 16.95, ["Fly|Ride"] = 35.2, ["Neon"] = 5.24, ["Neon|Ride"] = 17.35, ["Neon|Fly|Ride"] = 48.67, ["Mega|Fly"] = 210.66, ["Mega|Ride"] = 92.11, ["Mega|Fly|Ride"] = 156.68}},
    ["rbxassetid://4800190034"] = {name = "Toucan", prices = {["default"] = 2.1, ["Fly"] = 18.38, ["Ride"] = 12.95, ["Fly|Ride"] = 31.5, ["Neon"] = 5.1, ["Neon|Fly"] = 28.59, ["Neon|Ride"] = 13.02, ["Neon|Fly|Ride"] = 49.69, ["Mega"] = 99.52, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 72.19, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://15886122789"] = {name = "Deathstalker Scorpion", prices = {["default"] = 2.1, ["Ride"] = 18.27, ["Fly|Ride"] = 98.44, ["Neon"] = 15.88, ["Neon|Fly|Ride"] = 211.72, ["Mega"] = 131.25}},
    ["rbxassetid://12139402705"] = {name = "Sheeeeep", prices = {["default"] = 186.27, ["Fly"] = 462.12, ["Ride"] = 210, ["Fly|Ride"] = 262.5, ["Neon"] = 1510.52, ["Neon|Ride"] = 1076.25, ["Neon|Fly|Ride"] = 984.38, ["Mega|Fly|Ride"] = 4108.55}},
    ["rbxassetid://7126720389"] = {name = "Hydra", prices = {["default"] = 2.1, ["Fly"] = 16.65, ["Ride"] = 12.59, ["Fly|Ride"] = 36.06, ["Neon"] = 15.61, ["Neon|Fly"] = 154.83, ["Neon|Ride"] = 28.5, ["Neon|Fly|Ride"] = 67.76, ["Mega"] = 262.19, ["Mega|Ride"] = 169.37, ["Mega|Fly|Ride"] = 301.88}},
    ["rbxassetid://17662289865"] = {name = "Punk Pony", prices = {["default"] = 6.57, ["Ride"] = 70.94, ["Fly|Ride"] = 211.72, ["Neon"] = 11.8, ["Neon|Ride"] = 423.42, ["Mega"] = 141.86, ["Mega|Ride"] = 154.79, ["Mega|Fly|Ride"] = 327.48}},
    ["rbxassetid://84009422958505"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Ride"] = 19.06, ["Neon"] = 6.96, ["Neon|Ride"] = 20.98, ["Neon|Fly|Ride"] = 84.69, ["Mega"] = 39.38, ["Mega|Ride"] = 93.18}},
    ["rbxassetid://9473352533"] = {name = "Space Whale", prices = {["default"] = 8.54, ["Fly"] = 54.6, ["Ride"] = 21, ["Fly|Ride"] = 45.94, ["Neon"] = 40.69, ["Neon|Ride"] = 70.14, ["Neon|Fly|Ride"] = 219.44, ["Mega"] = 571.73, ["Mega|Ride"] = 409.66, ["Mega|Fly|Ride"] = 524.99}},
    ["rbxassetid://71528203783155"] = {name = "Pupcake", prices = {["default"] = 39.19, ["Fly"] = 78.75, ["Ride"] = 62.04, ["Fly|Ride"] = 169.15, ["Neon"] = 88.13, ["Neon|Ride"] = 136.35, ["Neon|Fly|Ride"] = 236.25, ["Mega"] = 321.57, ["Mega|Fly"] = 2222.91, ["Mega|Ride"] = 327.8, ["Mega|Fly|Ride"] = 409.5}},
    ["rbxassetid://4440867010"] = {name = "Drake", prices = {["default"] = 28.88, ["Fly"] = 35.44, ["Ride"] = 39.22, ["Fly|Ride"] = 65.62, ["Neon"] = 115.55, ["Neon|Ride"] = 158.17, ["Neon|Fly|Ride"] = 216.57, ["Mega|Ride"] = 783.12, ["Mega|Fly|Ride"] = 614.25}},
    ["rbxassetid://9708962205"] = {name = "Parakeet", prices = {["default"] = 2.1, ["Fly"] = 12.71, ["Ride"] = 10.54, ["Fly|Ride"] = 29.98, ["Neon"] = 2.1, ["Neon|Fly"] = 22.93, ["Neon|Ride"] = 18.17, ["Neon|Fly|Ride"] = 46.23, ["Mega"] = 17.05, ["Mega|Ride"] = 30.19, ["Mega|Fly|Ride"] = 73.5}},
    ["rbxassetid://4883302468"] = {name = "Shrew", prices = {["default"] = 183.74, ["Ride"] = 204.75, ["Fly|Ride"] = 242.82, ["Neon"] = 960.09, ["Neon|Ride"] = 912.19, ["Neon|Fly|Ride"] = 959.02, ["Mega|Fly|Ride"] = 2972.82}},
    ["rbxassetid://11507151679"] = {name = "Irish Elk", prices = {["default"] = 8.4, ["Fly"] = 65.63, ["Ride"] = 36.01, ["Fly|Ride"] = 105.88, ["Neon"] = 96.83, ["Neon|Ride"] = 113.27, ["Neon|Fly|Ride"] = 282.19, ["Mega"] = 296.4, ["Mega|Ride"] = 303.8, ["Mega|Fly|Ride"] = 387.19}},
    ["rbxassetid://17163957321"] = {name = "Blue Jay", prices = {["default"] = 2.1, ["Fly"] = 21.19, ["Ride"] = 15.74, ["Fly|Ride"] = 59.07, ["Neon"] = 6.96, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 70.94, ["Mega"] = 61.68, ["Mega|Fly"] = 111.57, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 160.91}},
    ["rbxassetid://8705079225"] = {name = "Abyssinian Cat", prices = {["default"] = 2.1, ["Fly"] = 141.86, ["Ride"] = 15.65, ["Fly|Ride"] = 99.75, ["Neon"] = 2.1, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 20.11, ["Neon|Fly|Ride"] = 96.42, ["Mega"] = 22.09, ["Mega|Fly"] = 127.03, ["Mega|Ride"] = 33.92, ["Mega|Fly|Ride"] = 99.75}},
    ["rbxassetid://17059483392"] = {name = "Velociraptor", prices = {["default"] = 2.1, ["Fly"] = 19.06, ["Ride"] = 20.41, ["Fly|Ride"] = 141.86, ["Neon"] = 17.35, ["Neon|Ride"] = 46.02, ["Neon|Fly|Ride"] = 113.27, ["Mega"] = 110.25, ["Mega|Fly|Ride"] = 443.52}},
    ["rbxassetid://16548686870"] = {name = "Hamster", prices = {["default"] = 8.38, ["Fly"] = 28.55, ["Ride"] = 20.87, ["Fly|Ride"] = 45.51, ["Neon"] = 33.74, ["Neon|Ride"] = 40.74, ["Neon|Fly|Ride"] = 105.88, ["Mega"] = 312.29, ["Mega|Ride"] = 249.38, ["Mega|Fly|Ride"] = 286.18}},
    ["rbxassetid://13883285383"] = {name = "Castle Hermit Crab", prices = {["default"] = 6.24, ["Ride"] = 39.38, ["Neon"] = 28.66, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 275.63, ["Mega|Ride"] = 201.13, ["Mega|Fly|Ride"] = 308.39}},
    ["rbxassetid://82240382561696"] = {name = "Cocoadile", prices = {["default"] = 2.1, ["Ride"] = 19.06, ["Neon"] = 3.29, ["Neon|Fly"] = 70.94, ["Neon|Ride"] = 20.97, ["Mega"] = 21, ["Mega|Ride"] = 61.2, ["Mega|Fly|Ride"] = 153.56}},
    ["rbxassetid://74702714943302"] = {name = "Grave Owl", prices = {["default"] = 5.25, ["Ride"] = 24.81, ["Fly|Ride"] = 95.28, ["Neon"] = 25.41, ["Neon|Fly"] = 102.38, ["Neon|Ride"] = 38.74, ["Neon|Fly|Ride"] = 113.27, ["Mega"] = 141.75, ["Mega|Ride"] = 140.93, ["Mega|Fly|Ride"] = 256.18}},
    ["rbxassetid://97556530589327"] = {name = "Bison", prices = {["default"] = 2.1, ["Ride"] = 31.21, ["Neon"] = 3.89, ["Neon|Ride"] = 70.46, ["Mega"] = 17.1, ["Mega|Ride"] = 56.66, ["Mega|Fly|Ride"] = 154.79}},
    ["rbxassetid://11694855214"] = {name = "Shetland Pony Dark Brown", prices = {["default"] = 2.1, ["Fly"] = 40.03, ["Ride"] = 13.86, ["Fly|Ride"] = 44.58, ["Neon"] = 4.47, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 91.86, ["Mega"] = 56.43, ["Mega|Ride"] = 71.06, ["Mega|Fly|Ride"] = 195.57}},
    ["rbxassetid://14398823196"] = {name = "Alpaca", prices = {["default"] = 1050, ["Ride"] = 1040.82, ["Fly|Ride"] = 1312.5, ["Neon|Fly|Ride"] = 3937.5, ["Mega|Fly|Ride"] = 21169.33}},
    ["rbxassetid://5721843716"] = {name = "Pterodactyl", prices = {["default"] = 2.1, ["Fly"] = 14.01, ["Ride"] = 12.79, ["Fly|Ride"] = 26.25, ["Neon"] = 12.22, ["Neon|Ride"] = 28.38, ["Neon|Fly|Ride"] = 70.88, ["Mega|Ride"] = 211.72, ["Mega|Fly|Ride"] = 124.92}},
    ["rbxassetid://82057257613990"] = {name = "Unicorn Ducky", prices = {["default"] = 2.1, ["Ride"] = 23.63, ["Neon"] = 6.56, ["Neon|Ride"] = 32.83, ["Neon|Fly|Ride"] = 114.19, ["Mega"] = 33.89, ["Mega|Fly"] = 315, ["Mega|Ride"] = 103.56, ["Mega|Fly|Ride"] = 230.88}},
    ["rbxassetid://4708551366"] = {name = "Frog", prices = {["default"] = 7.74, ["Fly"] = 30.19, ["Ride"] = 22.32, ["Fly|Ride"] = 50.55, ["Neon"] = 19.11, ["Neon|Ride"] = 39.19, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 380.02, ["Mega|Ride"] = 226.53, ["Mega|Fly|Ride"] = 280.09}},
    ["rbxassetid://4800189682"] = {name = "Starfish", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 12.59, ["Fly|Ride"] = 25.46, ["Neon"] = 5.8, ["Neon|Fly"] = 41.13, ["Neon|Ride"] = 17.05, ["Neon|Fly|Ride"] = 54.75, ["Mega"] = 62.87, ["Mega|Ride"] = 99.52, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://16736753854"] = {name = "Candy Cane Snail", prices = {["default"] = 52.39, ["Ride"] = 77.42, ["Fly|Ride"] = 369.7, ["Neon"] = 131.25, ["Neon|Ride"] = 341.25, ["Mega"] = 1053.24, ["Mega|Ride"] = 885.94, ["Mega|Fly|Ride"] = 981.26}},
    ["rbxassetid://10393730410"] = {name = "Orca", prices = {["default"] = 2.1, ["Fly"] = 28.5, ["Ride"] = 14.43, ["Fly|Ride"] = 62.35, ["Neon"] = 4.25, ["Neon|Ride"] = 26.14, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 55.9, ["Mega|Ride"] = 79.48, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://111642509798043"] = {name = "Toxic Kaijunior", prices = {["default"] = 5.25, ["Fly"] = 73.41, ["Ride"] = 16.49, ["Fly|Ride"] = 131.25, ["Neon"] = 10.63, ["Neon|Fly"] = 46.23, ["Neon|Ride"] = 46.23, ["Neon|Fly|Ride"] = 134.46, ["Mega"] = 141.86, ["Mega|Ride"] = 156.68, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://14146181621"] = {name = "Tawny Frogmouth", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 131.25, ["Fly|Ride"] = 65.79, ["Neon"] = 6.54, ["Neon|Fly"] = 62.41, ["Mega"] = 113.27}},
    ["rbxassetid://9474010501"] = {name = "Ribbon Seal", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 15.89, ["Neon"] = 2.1, ["Neon|Ride"] = 19.57, ["Neon|Fly|Ride"] = 90.46, ["Mega"] = 27.44, ["Mega|Fly"] = 108.94, ["Mega|Ride"] = 66.94, ["Mega|Fly|Ride"] = 158.82}},
    ["rbxassetid://6776872152"] = {name = "Red Squirrel", prices = {["default"] = 14.44, ["Fly"] = 19.69, ["Ride"] = 17.72, ["Fly|Ride"] = 37.91, ["Neon|Ride"] = 120.17, ["Neon|Fly|Ride"] = 131.78, ["Mega|Ride"] = 523.98, ["Mega|Fly|Ride"] = 412.84}},
    ["rbxassetid://84140820920420"] = {name = "Siamese Cat", prices = {["default"] = 700.12, ["Ride"] = 735, ["Fly|Ride"] = 866.25, ["Neon"] = 1904.44, ["Neon|Ride"] = 1821.75, ["Neon|Fly|Ride"] = 1691.44, ["Mega"] = 7763.2, ["Mega|Fly|Ride"] = 4725}},
    ["rbxassetid://3181727773"] = {name = "Bunny", prices = {["default"] = 2.1, ["Fly"] = 21.19, ["Ride"] = 13.12, ["Fly|Ride"] = 28.88, ["Neon"] = 3.84, ["Neon|Fly"] = 28.6, ["Neon|Ride"] = 15.64, ["Neon|Fly|Ride"] = 38.07, ["Mega"] = 30.05, ["Mega|Ride"] = 43.6, ["Mega|Fly|Ride"] = 105.56}},
    ["rbxassetid://17120012859"] = {name = "Praying Mantis", prices = {["default"] = 3.65, ["Fly"] = 19.69, ["Ride"] = 16.94, ["Fly|Ride"] = 116.82, ["Neon"] = 32.83, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 168.32, ["Mega"] = 144.38, ["Mega|Ride"] = 216.56, ["Mega|Fly|Ride"] = 400}},
    ["rbxassetid://4440866528"] = {name = "Turkey", prices = {["default"] = 52.36, ["Fly"] = 127.03, ["Ride"] = 77.38, ["Fly|Ride"] = 150.2, ["Neon"] = 419.58, ["Neon|Ride"] = 307.59, ["Neon|Fly|Ride"] = 444.6, ["Mega"] = 2926.73, ["Mega|Fly|Ride"] = 1409.96}},
    ["rbxassetid://9287841987"] = {name = "Black Springer Spaniel", prices = {["default"] = 38.12, ["Ride"] = 44.61, ["Fly|Ride"] = 105.88, ["Neon"] = 141.86, ["Neon|Ride"] = 92.44, ["Neon|Fly|Ride"] = 706.05, ["Mega"] = 494.34, ["Mega|Ride"] = 693, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://87613898139280"] = {name = "Ranger Beaver", prices = {["default"] = 9.06, ["Ride"] = 26.23, ["Fly|Ride"] = 211.72, ["Neon"] = 72.19, ["Neon|Ride"] = 127.03, ["Neon|Fly|Ride"] = 141.86, ["Mega"] = 423.42, ["Mega|Ride"] = 367.4, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://88389663444803"] = {name = "Mirai Moth", prices = {["default"] = 23.34, ["Fly"] = 113.27, ["Ride"] = 103.74, ["Neon"] = 65.62, ["Neon|Ride"] = 354.67, ["Neon|Fly|Ride"] = 462.12, ["Mega"] = 306.48, ["Mega|Ride"] = 354.59, ["Mega|Fly|Ride"] = 532.23}},
    ["rbxassetid://128469688002747"] = {name = "Moonlight Moth", prices = {["default"] = 21.19, ["Ride"] = 65.58, ["Neon"] = 177.85, ["Neon|Ride"] = 317.57, ["Neon|Fly|Ride"] = 525, ["Mega"] = 654.05, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 734.93}},
    ["rbxassetid://13936753561"] = {name = "Dylan", prices = {["default"] = 7.88}},
    ["rbxassetid://10606175827"] = {name = "Koi Carp", prices = {["default"] = 4.7, ["Ride"] = 27.56, ["Neon"] = 54.43, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 35.76, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 210, ["Mega|Ride"] = 209.61, ["Mega|Fly|Ride"] = 236.99}},
    ["rbxassetid://84529929751558"] = {name = "Old King Coal", prices = {["default"] = 2.1, ["Neon"] = 32.83, ["Mega"] = 421.31}},
    ["rbxassetid://11706110842"] = {name = "Snowball Pet", prices = {["default"] = 51.19, ["Fly"] = 105.79, ["Ride"] = 46.15, ["Fly|Ride"] = 118.84, ["Neon"] = 229.69, ["Neon|Ride"] = 236.04, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 635.13, ["Mega|Ride"] = 588, ["Mega|Fly|Ride"] = 603.17}},
    ["rbxassetid://6404812664"] = {name = "Ladybug", prices = {["default"] = 2.1, ["Fly"] = 12.72, ["Ride"] = 11.81, ["Fly|Ride"] = 33.48, ["Neon"] = 18.26, ["Neon|Fly"] = 32.79, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 48.76, ["Mega"] = 254.05, ["Mega|Ride"] = 184.82, ["Mega|Fly|Ride"] = 223.06}},
    ["rbxassetid://95046891836017"] = {name = "Clover Cow", prices = {["default"] = 6.45, ["Ride"] = 23.62, ["Fly|Ride"] = 83.94, ["Neon"] = 18.24, ["Neon|Fly"] = 2310.54, ["Neon|Ride"] = 34.28, ["Neon|Fly|Ride"] = 115.55, ["Mega"] = 127.03, ["Mega|Ride"] = 118.02, ["Mega|Fly|Ride"] = 244.21}},
    ["rbxassetid://123759251940984"] = {name = "Oakee Knight", prices = {["default"] = 2.1, ["Neon"] = 4.23, ["Neon|Ride"] = 42.36, ["Mega"] = 39.34, ["Mega|Ride"] = 154.79}},
    ["rbxassetid://9287842106"] = {name = "Brown Springer Spaniel", prices = {["default"] = 29.79, ["Fly"] = 148.32, ["Ride"] = 41.04, ["Fly|Ride"] = 73.34, ["Neon"] = 105, ["Neon|Ride"] = 169.37, ["Neon|Fly|Ride"] = 210.66, ["Mega|Ride"] = 633.01, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://83890934284839"] = {name = "Zeopod", prices = {["default"] = 2.1, ["Ride"] = 28.88, ["Neon"] = 5.25, ["Neon|Fly"] = 145.69, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 223.13, ["Mega"] = 84.69}},
    ["rbxassetid://107096792267421"] = {name = "General Sheepdog", prices = {["default"] = 5.1, ["Ride"] = 216.04, ["Neon"] = 62.99, ["Neon|Ride"] = 99.52, ["Neon|Fly|Ride"] = 296.4, ["Mega"] = 296.4, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 947.39}},
    ["rbxassetid://5721844511"] = {name = "Woolly Mammoth", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 13.09, ["Fly|Ride"] = 59.07, ["Neon"] = 8.92, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 59.07, ["Mega|Ride"] = 164.73, ["Mega|Fly|Ride"] = 199.5}},
    ["rbxassetid://8143039445"] = {name = "Summer Walrus", prices = {["default"] = 3.91, ["Fly"] = 52.5, ["Ride"] = 15.88, ["Neon"] = 28.25, ["Neon|Ride"] = 127.03, ["Mega"] = 169.37, ["Mega|Ride"] = 324.98, ["Mega|Fly|Ride"] = 421.98}},
    ["rbxassetid://136696735147963"] = {name = "Chilling Spider", prices = {["default"] = 3.03, ["Ride"] = 26.25, ["Neon"] = 18.36, ["Neon|Ride"] = 108.62, ["Neon|Fly|Ride"] = 211.72, ["Mega"] = 196.88, ["Mega|Ride"] = 261.19, ["Mega|Fly|Ride"] = 312.29}},
    ["rbxassetid://133768672320906"] = {name = "Catte", prices = {["default"] = 27.53, ["Ride"] = 54.31, ["Neon"] = 161.43, ["Neon|Ride"] = 211.72, ["Mega"] = 1078.76, ["Mega|Ride"] = 988.67, ["Mega|Fly|Ride"] = 820.32}},
    ["rbxassetid://12139319231"] = {name = "Feesh", prices = {["default"] = 17.53, ["Ride"] = 38.9, ["Neon"] = 91.83, ["Neon|Ride"] = 590.63, ["Mega"] = 301.83, ["Mega|Ride"] = 274.31}},
    ["rbxassetid://13685039170"] = {name = "Lobster", prices = {["default"] = 3.93, ["Ride"] = 105, ["Neon"] = 22.31, ["Neon|Ride"] = 393.75, ["Mega"] = 431.82, ["Mega|Ride"] = 421.31, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://87668315398037"] = {name = "Mecha R4BBIT", prices = {["default"] = 13.53, ["Ride"] = 105, ["Fly|Ride"] = 262.5, ["Neon"] = 131.25, ["Neon|Ride"] = 282.19, ["Mega"] = 486.94, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 592.78}},
    ["rbxassetid://120262676323297"] = {name = "Kelp Hunter", prices = {["default"] = 2.1, ["Ride"] = 127.03, ["Neon"] = 55.13, ["Mega"] = 706.05, ["Mega|Fly|Ride"] = 565.26}},
    ["rbxassetid://12403864254"] = {name = "Gorilla", prices = {["default"] = 2.1, ["Fly"] = 23, ["Ride"] = 13.13, ["Fly|Ride"] = 57.78, ["Neon"] = 2.63, ["Neon|Fly"] = 52.5, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 59.06, ["Mega"] = 49.76, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 150.33}},
    ["rbxassetid://124908510040897"] = {name = "Mistletroll", prices = {["default"] = 2.1, ["Ride"] = 31.35, ["Fly|Ride"] = 105.88, ["Neon"] = 15.53, ["Neon|Fly"] = 462.12, ["Neon|Ride"] = 35.41, ["Neon|Fly|Ride"] = 164.07, ["Mega"] = 118.13, ["Mega|Ride"] = 226.53, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://11189235896"] = {name = "Persian Cat", prices = {["default"] = 2.1, ["Fly"] = 27.57, ["Ride"] = 17.04, ["Fly|Ride"] = 44.56, ["Neon"] = 6.36, ["Neon|Fly"] = 32.83, ["Neon|Ride"] = 15.89, ["Neon|Fly|Ride"] = 63.52, ["Mega"] = 28.88, ["Mega|Ride"] = 52.49, ["Mega|Fly|Ride"] = 141.86}},
    ["rbxassetid://14457148635"] = {name = "Magma Snail", prices = {["default"] = 2.1, ["Fly"] = 59.07, ["Ride"] = 23.07, ["Fly|Ride"] = 118.13, ["Neon"] = 15.74, ["Neon|Ride"] = 120.69, ["Neon|Fly|Ride"] = 141.86, ["Mega"] = 408.59, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://11694853423"] = {name = "Shetland Pony White", prices = {["default"] = 2.1, ["Ride"] = 23.13, ["Fly|Ride"] = 99.75, ["Neon"] = 330.27, ["Neon|Ride"] = 134.46, ["Mega"] = 423.42, ["Mega|Fly|Ride"] = 924}},
    ["rbxassetid://4621220568"] = {name = "Rat", prices = {["default"] = 3.93, ["Fly"] = 28.01, ["Ride"] = 15.11, ["Fly|Ride"] = 45.93, ["Neon"] = 20.16, ["Neon|Fly"] = 105.69, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 62.39, ["Mega"] = 185.07, ["Mega|Ride"] = 218.29, ["Mega|Fly|Ride"] = 184.52}},
    ["rbxassetid://8938702150"] = {name = "Pine Marten", prices = {["default"] = 2.1, ["Fly"] = 33.71, ["Ride"] = 18.26, ["Fly|Ride"] = 59.36, ["Neon"] = 9.19, ["Neon|Ride"] = 79.41, ["Mega"] = 162.85, ["Mega|Fly|Ride"] = 494.34}},
    ["rbxassetid://120359009390464"] = {name = "Turtle Doves", prices = {["default"] = 3.94, ["Fly"] = 28.6, ["Ride"] = 25.76, ["Neon"] = 13.36, ["Neon|Fly"] = 437.07, ["Neon|Ride"] = 63, ["Neon|Fly|Ride"] = 141.72, ["Mega"] = 98.31, ["Mega|Ride"] = 216.2, ["Mega|Fly|Ride"] = 295.32}},
    ["rbxassetid://71032455578324"] = {name = "Chihuahua", prices = {["default"] = 6.36, ["Ride"] = 42.19, ["Fly|Ride"] = 281.58, ["Neon"] = 52.38, ["Neon|Ride"] = 182.07, ["Neon|Fly|Ride"] = 418.68, ["Mega"] = 261.19, ["Mega|Ride"] = 409.58, ["Mega|Fly|Ride"] = 430.43}},
    ["rbxassetid://11505487641"] = {name = "Ram", prices = {["default"] = 43.32, ["Fly"] = 99.52, ["Ride"] = 73.5, ["Fly|Ride"] = 155.44, ["Neon"] = 185.07, ["Neon|Ride"] = 217.88, ["Neon|Fly|Ride"] = 385.79, ["Mega"] = 2540.46, ["Mega|Ride"] = 1002.43, ["Mega|Fly|Ride"] = 899.07}},
    ["rbxassetid://117821626163847"] = {name = "Chanekeh", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Fly|Ride"] = 24.94, ["Neon"] = 2.1, ["Neon|Ride"] = 28.6, ["Mega"] = 27.41, ["Mega|Fly"] = 84.69, ["Mega|Ride"] = 36.75, ["Mega|Fly|Ride"] = 99.75}},
    ["rbxassetid://14266737982"] = {name = "Cassowary", prices = {["default"] = 10.6, ["Ride"] = 131.25, ["Neon"] = 84.68, ["Mega"] = 312.38, ["Mega|Fly|Ride"] = 846.83}},
    ["rbxassetid://13693650831"] = {name = "Leopard Shark", prices = {["default"] = 39.25, ["Ride"] = 72.19, ["Neon"] = 231.07, ["Neon|Ride"] = 277.28, ["Neon|Fly|Ride"] = 423.42, ["Mega|Ride"] = 1256.48, ["Mega|Fly|Ride"] = 1270.24}},
    ["rbxassetid://100909868233186"] = {name = "Kappakid", prices = {["default"] = 4.64, ["Fly"] = 190.32, ["Ride"] = 31.21, ["Fly|Ride"] = 125.89, ["Neon"] = 16.64, ["Neon|Ride"] = 57.78, ["Neon|Fly|Ride"] = 141.86, ["Mega"] = 140.7, ["Mega|Ride"] = 249.37, ["Mega|Fly|Ride"] = 312.29}},
    ["rbxassetid://127061844219486"] = {name = "Patchy Bear", prices = {["default"] = 2.1, ["Fly"] = 157.5, ["Ride"] = 18.38, ["Fly|Ride"] = 79.19, ["Neon"] = 3.61, ["Neon|Ride"] = 25.31, ["Mega"] = 18.12, ["Mega|Ride"] = 40.66, ["Mega|Fly|Ride"] = 122.07}},
    ["rbxassetid://6998402749"] = {name = "Merhorse", prices = {["default"] = 2.1, ["Fly"] = 19.66, ["Ride"] = 15.18, ["Fly|Ride"] = 43.92, ["Neon"] = 6.56, ["Neon|Fly"] = 77.42, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 54.32, ["Mega"] = 70.86, ["Mega|Fly"] = 211.72, ["Mega|Ride"] = 133.39, ["Mega|Fly|Ride"] = 210.35}},
    ["rbxassetid://3181727196"] = {name = "Beaver", prices = {["default"] = 2.1, ["Fly"] = 23.3, ["Ride"] = 16.93, ["Fly|Ride"] = 51.19, ["Neon"] = 2.1, ["Neon|Fly"] = 77.42, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 86.62, ["Mega"] = 18.31, ["Mega|Ride"] = 69.55, ["Mega|Fly|Ride"] = 108.59}},
    ["rbxassetid://10377935981"] = {name = "Badger", prices = {["default"] = 2.1, ["Ride"] = 12.71, ["Fly|Ride"] = 92.11, ["Neon"] = 3.68, ["Neon|Fly"] = 56.9, ["Neon|Ride"] = 24.43, ["Neon|Fly|Ride"] = 104.81, ["Mega"] = 24.2, ["Mega|Fly"] = 168, ["Mega|Ride"] = 46.26, ["Mega|Fly|Ride"] = 157.04}},
    ["rbxassetid://118143096743818"] = {name = "Granny Wolf", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 2.1, ["Neon|Ride"] = 62.47, ["Neon|Fly|Ride"] = 63.52, ["Mega"] = 15.89, ["Mega|Ride"] = 77.4, ["Mega|Fly|Ride"] = 312.29}},
    ["rbxassetid://18819382634"] = {name = "Singularity Beetle", prices = {["default"] = 5.41, ["Ride"] = 157.5, ["Fly|Ride"] = 359.91, ["Neon"] = 8.24, ["Neon|Fly"] = 141.86, ["Neon|Ride"] = 40.43, ["Neon|Fly|Ride"] = 635.13, ["Mega"] = 293.39, ["Mega|Ride"] = 211.72, ["Mega|Fly|Ride"] = 915.48}},
    ["rbxassetid://13664716167"] = {name = "Ostrich", prices = {["default"] = 7.65, ["Ride"] = 37.07, ["Fly|Ride"] = 155.97, ["Neon"] = 57.06, ["Neon|Fly"] = 84.69, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 462.02, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 364.88}},
    ["rbxassetid://3710822879"] = {name = "Penguin", prices = {["default"] = 5.1, ["Fly"] = 18.38, ["Ride"] = 17.07, ["Fly|Ride"] = 38.15, ["Neon"] = 21.19, ["Neon|Fly"] = 105.15, ["Neon|Ride"] = 39.48, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 262.5, ["Mega|Ride"] = 368.39, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://12778628745"] = {name = "Chef Gorilla", prices = {["default"] = 66.85, ["Ride"] = 69.34, ["Fly|Ride"] = 196.87, ["Neon"] = 211.72, ["Neon|Ride"] = 529.27, ["Mega"] = 1327.4, ["Mega|Ride"] = 1494.64, ["Mega|Fly|Ride"] = 1460.78}},
    ["rbxassetid://138841259551372"] = {name = "Vermilion Butterfly", prices = {["default"] = 10.39, ["Ride"] = 41.99, ["Fly|Ride"] = 99.52, ["Neon"] = 49.88, ["Neon|Fly"] = 127.03, ["Mega"] = 604.41, ["Mega|Fly"] = 649.94, ["Mega|Ride"] = 572.92}},
    ["rbxassetid://3181727125"] = {name = "Snow Puma", prices = {["default"] = 2.1, ["Fly"] = 18.19, ["Ride"] = 13.09, ["Fly|Ride"] = 46.59, ["Neon"] = 2.1, ["Neon|Fly"] = 42.36, ["Neon|Ride"] = 28.59, ["Neon|Fly|Ride"] = 45.68, ["Mega"] = 23.13, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://3181728160"] = {name = "Shiba Inu", prices = {["default"] = 2.1, ["Fly"] = 11.71, ["Ride"] = 14.31, ["Fly|Ride"] = 23.29, ["Neon"] = 3.94, ["Neon|Fly"] = 16.95, ["Neon|Ride"] = 15.31, ["Neon|Fly|Ride"] = 39.19, ["Mega"] = 39.31, ["Mega|Ride"] = 54.51, ["Mega|Fly|Ride"] = 70.94}},
    ["rbxassetid://3261465893"] = {name = "Blue Dog", prices = {["default"] = 366.19, ["Ride"] = 483.53, ["Fly|Ride"] = 456.74, ["Neon|Ride"] = 1835.48, ["Neon|Fly|Ride"] = 1748.69, ["Mega|Fly|Ride"] = 7141.84}},
    ["rbxassetid://15504846154"] = {name = "Eggnog Hare", prices = {["default"] = 9.19, ["Ride"] = 87.94, ["Fly|Ride"] = 131.25, ["Neon"] = 59.01, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 367.32, ["Mega"] = 502.81, ["Mega|Ride"] = 308.62, ["Mega|Fly|Ride"] = 952.68}},
    ["rbxassetid://4708551244"] = {name = "Dingo", prices = {["default"] = 2.1, ["Fly"] = 15.89, ["Ride"] = 15.74, ["Fly|Ride"] = 47.22, ["Neon"] = 4.39, ["Neon|Ride"] = 15.89, ["Neon|Fly|Ride"] = 38.74, ["Mega"] = 26.87, ["Mega|Ride"] = 26.75, ["Mega|Fly|Ride"] = 92.82}},
    ["rbxassetid://140434791311540"] = {name = "French Bulldog", prices = {["default"] = 65.63, ["Ride"] = 117.51, ["Fly|Ride"] = 192.02, ["Neon"] = 190.35, ["Neon|Ride"] = 260.07, ["Neon|Fly|Ride"] = 351.75, ["Mega"] = 903.32, ["Mega|Ride"] = 654.94, ["Mega|Fly|Ride"] = 855.75}},
    ["rbxassetid://5067924710"] = {name = "Monkey", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 13.13, ["Fly|Ride"] = 44.63, ["Neon"] = 9.06, ["Neon|Fly"] = 69.57, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 71.91, ["Mega"] = 66.28, ["Mega|Fly"] = 141.86, ["Mega|Ride"] = 89.44, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://73677246948616"] = {name = "Black Tiger", prices = {["default"] = 2.1, ["Fly"] = 42.36, ["Ride"] = 34.18, ["Fly|Ride"] = 154.83, ["Neon"] = 2.1, ["Neon|Ride"] = 17, ["Neon|Fly|Ride"] = 280.19, ["Mega"] = 13.1, ["Mega|Ride"] = 48.57, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://17662893972"] = {name = "Pretty Pony", prices = {["default"] = 45.05, ["Fly"] = 144.38, ["Ride"] = 73.84, ["Neon"] = 158.79, ["Neon|Fly"] = 456.24, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 633.01, ["Mega|Ride"] = 629.83, ["Mega|Fly|Ride"] = 681.66}},
    ["rbxassetid://16722908853"] = {name = "Dotted Eggy", prices = {["default"] = 2.1, ["Ride"] = 42.35, ["Neon"] = 6.02, ["Neon|Ride"] = 231.07, ["Neon|Fly|Ride"] = 57.18, ["Mega"] = 57.77, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://3409443896"] = {name = "Wild Boar", prices = {["default"] = 35.44, ["Fly"] = 105.88, ["Ride"] = 52.5, ["Fly|Ride"] = 208.57, ["Neon"] = 186.38, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 301.88, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://12432807176"] = {name = "Possum", prices = {["default"] = 2.1, ["Ride"] = 78.66, ["Neon"] = 26.25, ["Neon|Ride"] = 32.82, ["Mega"] = 196.56, ["Mega|Ride"] = 380.63, ["Mega|Fly|Ride"] = 392.73}},
    ["rbxassetid://94550121082603"] = {name = "Lionfish", prices = {["default"] = 2.1, ["Ride"] = 70.94, ["Fly|Ride"] = 65.63, ["Neon"] = 6.96, ["Neon|Ride"] = 39.37, ["Neon|Fly|Ride"] = 406.88, ["Mega"] = 115.5, ["Mega|Ride"] = 184.21, ["Mega|Fly|Ride"] = 519.75}},
    ["rbxassetid://15096097714"] = {name = "Evil Rock", prices = {["default"] = 19.48, ["Ride"] = 141.99, ["Fly|Ride"] = 211.51, ["Neon"] = 399.2, ["Mega"] = 2075.77, ["Mega|Ride"] = 2607.94, ["Mega|Fly|Ride"] = 1270.24}},
    ["rbxassetid://117664495619345"] = {name = "Fire Foal", prices = {["default"] = 2.1, ["Fly"] = 104.23, ["Ride"] = 23.63, ["Fly|Ride"] = 240.32, ["Neon"] = 3.82, ["Neon|Ride"] = 23.62, ["Neon|Fly|Ride"] = 98.43, ["Mega"] = 31.68, ["Mega|Ride"] = 57.14, ["Mega|Fly|Ride"] = 304.5}},
    ["rbxassetid://8938701683"] = {name = "Red Cardinal", prices = {["default"] = 2.1, ["Fly"] = 50.93, ["Ride"] = 20.67, ["Fly|Ride"] = 39.38, ["Neon"] = 10.6, ["Neon|Ride"] = 19.06, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 99.52}},
    ["rbxassetid://12489700965"] = {name = "Tarsier", prices = {["default"] = 6.56, ["Ride"] = 141.86, ["Fly|Ride"] = 57.18, ["Neon"] = 32.82, ["Neon|Ride"] = 105.88, ["Neon|Fly|Ride"] = 111.57, ["Mega"] = 397.32, ["Mega|Ride"] = 370.8, ["Mega|Fly|Ride"] = 439.29}},
    ["rbxassetid://11765322595"] = {name = "Gingerbread Reindeer", prices = {["default"] = 15.74, ["Ride"] = 72.19, ["Fly|Ride"] = 127.03, ["Neon"] = 131.23, ["Neon|Ride"] = 166.37, ["Neon|Fly|Ride"] = 229.17, ["Mega"] = 497.41, ["Mega|Ride"] = 544.69, ["Mega|Fly|Ride"] = 577.5}},
    ["rbxassetid://16382424275"] = {name = "Nautilus", prices = {["default"] = 19.74, ["Fly"] = 52.5, ["Ride"] = 24.94, ["Fly|Ride"] = 52.95, ["Neon"] = 53.34, ["Neon|Ride"] = 99.49, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 393.75, ["Mega|Ride"] = 253, ["Mega|Fly|Ride"] = 312.29}},
    ["rbxassetid://93997399823425"] = {name = "Chocolate Dutch Guinea Pig", prices = {["default"] = 52.5, ["Fly"] = 116.94, ["Ride"] = 78.75, ["Fly|Ride"] = 249.38, ["Neon"] = 275.23, ["Neon|Fly"] = 409.45, ["Neon|Ride"] = 333.36, ["Neon|Fly|Ride"] = 346.52, ["Mega"] = 1023.75, ["Mega|Ride"] = 1126.28, ["Mega|Fly|Ride"] = 1071}},
    ["rbxassetid://75866760046580"] = {name = "Skelebat", prices = {["default"] = 3.94, ["Ride"] = 17.07, ["Fly|Ride"] = 262.5, ["Neon"] = 9.13, ["Neon|Ride"] = 63.52, ["Neon|Fly|Ride"] = 316.05, ["Mega"] = 92.42, ["Mega|Ride"] = 154.42, ["Mega|Fly|Ride"] = 275.23}},
    ["rbxassetid://111661922676557"] = {name = "Momma Moose", prices = {["default"] = 2.63, ["Ride"] = 28.88, ["Fly|Ride"] = 118.13, ["Neon"] = 15.88, ["Neon|Ride"] = 54, ["Neon|Fly|Ride"] = 141.86, ["Mega"] = 113.27, ["Mega|Fly"] = 282.63, ["Mega|Ride"] = 157.5}},
    ["rbxassetid://17059860310"] = {name = "Elasmosaurus", prices = {["default"] = 8.29, ["Fly"] = 65.63, ["Ride"] = 28.8, ["Fly|Ride"] = 157.5, ["Neon"] = 123.63, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 157.87, ["Mega"] = 223.13, ["Mega|Ride"] = 310.12, ["Mega|Fly|Ride"] = 386.8}},
    ["rbxassetid://10306934599"] = {name = "Camel", prices = {["default"] = 2.1, ["Fly"] = 15.73, ["Ride"] = 12.48, ["Fly|Ride"] = 34.68, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 10.6, ["Neon|Fly|Ride"] = 40.25, ["Mega"] = 11.44, ["Mega|Fly"] = 70.94, ["Mega|Ride"] = 27.2, ["Mega|Fly|Ride"] = 110.1}},
    ["rbxassetid://13104107016"] = {name = "Puffer Fish", prices = {["default"] = 50.92, ["Ride"] = 105.88, ["Fly|Ride"] = 281.58, ["Neon"] = 247.75, ["Neon|Fly"] = 2399.67, ["Neon|Ride"] = 292.69, ["Neon|Fly|Ride"] = 525, ["Mega"] = 840.48, ["Mega|Ride"] = 787.4, ["Mega|Fly|Ride"] = 885.94}},
    ["rbxassetid://17183022910"] = {name = "Mole", prices = {["default"] = 2.1, ["Fly"] = 21.19, ["Ride"] = 15.75, ["Fly|Ride"] = 89.25, ["Neon"] = 4.41, ["Neon|Ride"] = 43.32, ["Mega"] = 62.39, ["Mega|Fly"] = 113.27, ["Mega|Ride"] = 45.19, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://5721844051"] = {name = "Stegosaurus", prices = {["default"] = 2.1, ["Fly"] = 28.23, ["Ride"] = 15.37, ["Fly|Ride"] = 132.3, ["Neon"] = 10.08, ["Neon|Ride"] = 115.55, ["Neon|Fly|Ride"] = 169.37, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://114921997566126"] = {name = "S'mores Raccoon", prices = {["default"] = 61.46, ["Fly"] = 163.02, ["Ride"] = 138.65, ["Fly|Ride"] = 154.87, ["Neon"] = 220.67, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 493.5, ["Mega"] = 840, ["Mega|Ride"] = 767.82, ["Mega|Fly|Ride"] = 988.67}},
    ["rbxassetid://93038040448121"] = {name = "Nurse Shark", prices = {["default"] = 2.1, ["Ride"] = 27.41, ["Neon"] = 2.1, ["Neon|Ride"] = 41.99, ["Mega"] = 25.41, ["Mega|Ride"] = 69.87, ["Mega|Fly|Ride"] = 235.88}},
    ["rbxassetid://13936750528"] = {name = "River", prices = {["default"] = 6.35}},
    ["rbxassetid://103142927308458"] = {name = "Black-Footed Ferret", prices = {["default"] = 2.1, ["Ride"] = 28.82, ["Fly|Ride"] = 99.52, ["Neon"] = 3.56, ["Neon|Ride"] = 49.77, ["Neon|Fly|Ride"] = 184.21, ["Mega"] = 33.54, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 186.2}},
    ["rbxassetid://3199974219"] = {name = "Pet Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13803784751"] = {name = "Happy Clam", prices = {["default"] = 107.97, ["Ride"] = 118.13, ["Fly|Ride"] = 183.75, ["Neon"] = 504, ["Neon|Ride"] = 564.98, ["Neon|Fly|Ride"] = 735, ["Mega|Ride"] = 2165.63, ["Mega|Fly|Ride"] = 2275.37}},
    ["rbxassetid://13665210525"] = {name = "Warthog", prices = {["default"] = 2.63, ["Ride"] = 42, ["Fly|Ride"] = 154.83, ["Neon"] = 20.94, ["Neon|Ride"] = 61.69, ["Mega"] = 114.59, ["Mega|Ride"] = 104.81}},
    ["rbxassetid://18515939072"] = {name = "Black Marlin", prices = {["default"] = 2.1, ["Neon"] = 3.12, ["Neon|Fly"] = 21, ["Neon|Ride"] = 26.14, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 32.59, ["Mega|Ride"] = 77.42, ["Mega|Fly|Ride"] = 254.05}},
    ["rbxassetid://16075008092"] = {name = "Fanghorn Tortoise", prices = {["default"] = 3.67, ["Fly"] = 131.24, ["Ride"] = 35.43, ["Neon"] = 24.86, ["Neon|Ride"] = 70.94, ["Neon|Fly|Ride"] = 110.25, ["Mega"] = 351.44, ["Mega|Ride"] = 251.94, ["Mega|Fly|Ride"] = 608.99}},
    ["rbxassetid://8566684181"] = {name = "Giant Black Scarab", prices = {["default"] = 7.16, ["Fly"] = 74.21, ["Ride"] = 24.93, ["Fly|Ride"] = 39.38, ["Neon"] = 84.69, ["Neon|Fly|Ride"] = 251.94, ["Mega"] = 455.44, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 564.38}},
    ["rbxassetid://118691035196137"] = {name = "Shiver Wolf", prices = {["default"] = 13.55, ["Ride"] = 64.97, ["Fly|Ride"] = 104.99, ["Neon"] = 62.48, ["Neon|Ride"] = 154.49, ["Neon|Fly|Ride"] = 423.42, ["Mega"] = 431.9, ["Mega|Ride"] = 366.71, ["Mega|Fly|Ride"] = 528.66}},
    ["rbxassetid://3743735223"] = {name = "Brown Bear", prices = {["default"] = 105, ["Fly"] = 207.8, ["Ride"] = 157.38, ["Fly|Ride"] = 168, ["Neon"] = 494.34, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 518.42, ["Mega|Fly|Ride"] = 1977.32}},
    ["rbxassetid://3934251801"] = {name = "Sloth", prices = {["default"] = 3.93, ["Fly"] = 11.57, ["Ride"] = 15.89, ["Fly|Ride"] = 42, ["Neon"] = 35.44, ["Neon|Ride"] = 26.88, ["Neon|Fly|Ride"] = 55.13, ["Mega|Ride"] = 409.66, ["Mega|Fly|Ride"] = 250.98}},
    ["rbxassetid://12139338880"] = {name = "Frogspawn", prices = {["default"] = 3.93, ["Neon"] = 10.28, ["Neon|Ride"] = 36.09, ["Neon|Fly|Ride"] = 192.95, ["Mega"] = 131.8, ["Mega|Ride"] = 81.23, ["Mega|Fly|Ride"] = 135.14}},
    ["rbxassetid://8070926551"] = {name = "Snow Leopard", prices = {["default"] = 8.7, ["Fly"] = 53.16, ["Ride"] = 51.19, ["Fly|Ride"] = 268.89, ["Neon"] = 78.66, ["Mega"] = 415.82, ["Mega|Ride"] = 446.25, ["Mega|Fly|Ride"] = 813.75}},
    ["rbxassetid://76712147705770"] = {name = "Tuxedo Cat", prices = {["default"] = 26.8, ["Fly"] = 105.88, ["Ride"] = 52.95, ["Fly|Ride"] = 118.13, ["Neon"] = 137.82, ["Neon|Ride"] = 135.51, ["Neon|Fly|Ride"] = 317.57, ["Mega"] = 932.57, ["Mega|Ride"] = 742.88, ["Mega|Fly|Ride"] = 834.75}},
    ["rbxassetid://15685468962"] = {name = "Tasmanian Devil", prices = {["default"] = 13.13, ["Fly"] = 65.63, ["Ride"] = 73.84, ["Neon"] = 65.63, ["Neon|Ride"] = 207.48, ["Mega"] = 420, ["Mega|Ride"] = 453.06, ["Mega|Fly|Ride"] = 462.02}},
    ["rbxassetid://123288277753363"] = {name = "Tri-horned Treehopper", prices = {["default"] = 194.25, ["Ride"] = 254.05, ["Fly|Ride"] = 459.38, ["Neon"] = 1058.53, ["Neon|Ride"] = 1181.25, ["Neon|Fly|Ride"] = 1270.24, ["Mega|Fly|Ride"] = 5646.16}},
    ["rbxassetid://6060987821"] = {name = "Yeti", prices = {["default"] = 17.82, ["Fly"] = 141.86, ["Ride"] = 32.8, ["Fly|Ride"] = 57.78, ["Neon"] = 183.7, ["Neon|Ride"] = 169.32, ["Neon|Fly|Ride"] = 184.21, ["Mega"] = 1195.69, ["Mega|Ride"] = 697.58, ["Mega|Fly|Ride"] = 614.25}},
    ["rbxassetid://9549841158"] = {name = "Zebra", prices = {["default"] = 2.1, ["Fly"] = 15.99, ["Ride"] = 12.47, ["Fly|Ride"] = 33.89, ["Neon"] = 2.1, ["Neon|Ride"] = 15.69, ["Neon|Fly|Ride"] = 37.07, ["Mega"] = 13.12, ["Mega|Ride"] = 26.25, ["Mega|Fly|Ride"] = 98.15}},
    ["rbxassetid://13883282884"] = {name = "Hermit Crab", prices = {["default"] = 2.1, ["Ride"] = 52.41, ["Neon"] = 9.32, ["Neon|Ride"] = 31.16, ["Neon|Fly|Ride"] = 211.72, ["Mega"] = 100.73, ["Mega|Ride"] = 104.81, ["Mega|Fly|Ride"] = 456.1}},
    ["rbxassetid://92626539723202"] = {name = "Sea Angel", prices = {["default"] = 3.23, ["Ride"] = 65.62, ["Fly|Ride"] = 45.94, ["Neon"] = 15.54, ["Neon|Ride"] = 77.42, ["Neon|Fly|Ride"] = 1181.25, ["Mega"] = 83.98, ["Mega|Fly"] = 303.8, ["Mega|Ride"] = 111.57, ["Mega|Fly|Ride"] = 342.57}},
    ["rbxassetid://15848329383"] = {name = "Jellyfish", prices = {["default"] = 315, ["Fly"] = 393.75, ["Ride"] = 328.13, ["Fly|Ride"] = 551.25, ["Neon"] = 2117.05, ["Neon|Ride"] = 1835.48, ["Neon|Fly|Ride"] = 1833.93, ["Mega|Ride"] = 6351.12, ["Mega|Fly|Ride"] = 5034.75}},
    ["rbxassetid://5721843846"] = {name = "Sabertooth", prices = {["default"] = 2.1, ["Fly"] = 41.08, ["Ride"] = 12.71, ["Fly|Ride"] = 33.89, ["Neon"] = 17.33, ["Neon|Ride"] = 31.21, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 208.69, ["Mega|Ride"] = 229.69, ["Mega|Fly|Ride"] = 415.82}},
    ["rbxassetid://9475753090"] = {name = "Albatross", prices = {["default"] = 8.49, ["Fly"] = 19.05, ["Ride"] = 13.12, ["Fly|Ride"] = 42.15, ["Neon"] = 19.67, ["Neon|Fly"] = 39.29, ["Neon|Ride"] = 46.23, ["Neon|Fly|Ride"] = 105, ["Mega"] = 304.87, ["Mega|Fly"] = 320.25, ["Mega|Ride"] = 706.05, ["Mega|Fly|Ride"] = 224.44}},
    ["rbxassetid://96894173636082"] = {name = "Clementine Owl", prices = {["default"] = 2.1, ["Fly"] = 70.94, ["Ride"] = 22.32, ["Fly|Ride"] = 103.83, ["Neon"] = 13.55, ["Neon|Fly"] = 105, ["Neon|Ride"] = 28.58, ["Neon|Fly|Ride"] = 96.22, ["Mega"] = 128.63, ["Mega|Fly"] = 159.39, ["Mega|Ride"] = 104.98, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://10318105683"] = {name = "Orange Butterfly", prices = {["default"] = 28.76, ["Fly"] = 210, ["Ride"] = 52.5, ["Fly|Ride"] = 104.9, ["Neon"] = 77.42, ["Neon|Ride"] = 105.88, ["Neon|Fly|Ride"] = 141.86, ["Mega"] = 952.68, ["Mega|Ride"] = 844.72, ["Mega|Fly|Ride"] = 533.51}},
    ["rbxassetid://15937689999"] = {name = "Rattlesnake", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 18.09, ["Fly|Ride"] = 42, ["Neon"] = 5.52, ["Neon|Ride"] = 114.08, ["Neon|Fly|Ride"] = 210, ["Mega"] = 108.65, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 156.68, ["Mega|Fly|Ride"] = 981.1}},
    ["rbxassetid://10971808447"] = {name = "Evil Basilisk", prices = {["default"] = 4.34, ["Fly"] = 31.79, ["Ride"] = 21.99, ["Fly|Ride"] = 91.88, ["Neon"] = 307.32, ["Neon|Ride"] = 127.03, ["Mega"] = 706.05, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 780.94}},
    ["rbxassetid://99104623628550"] = {name = "Snorgle", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 15.85, ["Neon"] = 3.91, ["Neon|Ride"] = 43.92, ["Neon|Fly|Ride"] = 157.49, ["Mega"] = 30.93, ["Mega|Ride"] = 84.76, ["Mega|Fly|Ride"] = 225.54}},
    ["rbxassetid://136705425555561"] = {name = "Emperor Shrimp", prices = {["default"] = 6.54, ["Neon"] = 32.82, ["Mega"] = 164.07, ["Mega|Fly|Ride"] = 635.13}},
    ["rbxassetid://14398819258"] = {name = "Longhorn Cow", prices = {["default"] = 12.74, ["Ride"] = 19.38, ["Fly|Ride"] = 141.86, ["Neon"] = 140.12, ["Neon|Ride"] = 59.07, ["Mega"] = 340.73, ["Mega|Ride"] = 279.46, ["Mega|Fly|Ride"] = 423.94}},
    ["rbxassetid://4708551284"] = {name = "Koala", prices = {["default"] = 10.5, ["Fly"] = 22.91, ["Ride"] = 18.38, ["Fly|Ride"] = 45.53, ["Neon"] = 38.85, ["Neon|Ride"] = 39.41, ["Neon|Fly|Ride"] = 105, ["Mega"] = 591.94, ["Mega|Ride"] = 311.05, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://4115249264"] = {name = "Zombie Buffalo", prices = {["default"] = 177.19, ["Fly"] = 216.57, ["Ride"] = 174.57, ["Fly|Ride"] = 250.52, ["Neon"] = 1312.5, ["Neon|Fly"] = 886.1, ["Neon|Ride"] = 808.69, ["Neon|Fly|Ride"] = 793.91, ["Mega|Fly|Ride"] = 3102.53}},
    ["rbxassetid://8939633862"] = {name = "Salamander", prices = {["default"] = 2.1, ["Fly"] = 32.83, ["Ride"] = 14.33, ["Fly|Ride"] = 62.47, ["Neon"] = 4.64, ["Neon|Ride"] = 15.1, ["Neon|Fly|Ride"] = 136.76, ["Mega"] = 220.5, ["Mega|Ride"] = 344.19, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://7734902431"] = {name = "Halloween White Mummy Cat", prices = {["default"] = 2.63, ["Fly"] = 45.94, ["Ride"] = 22.32, ["Fly|Ride"] = 39.29, ["Neon"] = 12.37, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 170.96, ["Mega|Fly"] = 338.73, ["Mega|Ride"] = 231.02, ["Mega|Fly|Ride"] = 410.82}},
    ["rbxassetid://115869632070663"] = {name = "Snowball Pug", prices = {["default"] = 32.74, ["Ride"] = 122.48, ["Fly|Ride"] = 527.61, ["Neon"] = 98.44, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 448.88, ["Mega"] = 309.75, ["Mega|Ride"] = 339.94, ["Mega|Fly|Ride"] = 366.19}},
    ["rbxassetid://8077189379"] = {name = "Husky", prices = {["default"] = 38.21, ["Fly"] = 104.81, ["Ride"] = 65.63, ["Fly|Ride"] = 177.3, ["Neon"] = 328.02, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 400.88, ["Mega|Ride"] = 1132.69, ["Mega|Fly|Ride"] = 1115.63}},
    ["rbxassetid://98003529163435"] = {name = "Maine Coon", prices = {["default"] = 13.13, ["Fly"] = 77.7, ["Ride"] = 56.02, ["Fly|Ride"] = 158.1, ["Neon"] = 49.66, ["Neon|Ride"] = 106.32, ["Neon|Fly|Ride"] = 633.01, ["Mega"] = 197.34, ["Mega|Fly"] = 471.06, ["Mega|Ride"] = 221.82, ["Mega|Fly|Ride"] = 305.71}},
    ["rbxassetid://12488273089"] = {name = "Yellow-lipped Sea Krait", prices = {["default"] = 2.1, ["Fly"] = 26.24, ["Ride"] = 15.89, ["Fly|Ride"] = 39.38, ["Neon"] = 10.19, ["Neon|Ride"] = 21, ["Mega"] = 126, ["Mega|Ride"] = 286.88, ["Mega|Fly|Ride"] = 251.99}},
    ["rbxassetid://96760582519875"] = {name = "Cozy Mistletroll", prices = {["default"] = 7.86, ["Fly"] = 92.11, ["Ride"] = 57.75, ["Fly|Ride"] = 65.58, ["Neon"] = 52.49, ["Neon|Ride"] = 117.51, ["Neon|Fly|Ride"] = 529.27, ["Mega"] = 150.05, ["Mega|Ride"] = 223.13, ["Mega|Fly|Ride"] = 389.76}},
    ["rbxassetid://85229142142232"] = {name = "Bunny Swirl", prices = {["default"] = 63, ["Fly"] = 131.25, ["Ride"] = 105, ["Fly|Ride"] = 262.5, ["Neon"] = 143.69, ["Neon|Ride"] = 192.41, ["Neon|Fly|Ride"] = 380.63, ["Mega"] = 378, ["Mega|Ride"] = 387.19, ["Mega|Fly|Ride"] = 471.19}},
    ["rbxassetid://121192022038625"] = {name = "Stygian Owl", prices = {["default"] = 2.1, ["Fly"] = 84.69, ["Ride"] = 18.38, ["Neon"] = 3.82, ["Neon|Fly"] = 197.95, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 141.86, ["Mega"] = 23.3, ["Mega|Fly"] = 135.08, ["Mega|Ride"] = 120.52, ["Mega|Fly|Ride"] = 323.92}},
    ["rbxassetid://83732262844708"] = {name = "Pain au Chat", prices = {["default"] = 4.25, ["Ride"] = 69.34, ["Fly|Ride"] = 70.94, ["Neon"] = 42.36, ["Neon|Ride"] = 118.13, ["Mega"] = 246.75, ["Mega|Ride"] = 210.66, ["Mega|Fly|Ride"] = 385.31}},
    ["rbxassetid://12792506715"] = {name = "Goose", prices = {["default"] = 931.88, ["Fly"] = 2117.05, ["Ride"] = 997.5, ["Fly|Ride"] = 1089.27, ["Neon|Ride"] = 3079.92, ["Neon|Fly|Ride"] = 3428.82, ["Mega|Fly|Ride"] = 11642.67}},
    ["rbxassetid://12779257292"] = {name = "Pudding Cat", prices = {["default"] = 25.76, ["Ride"] = 54.31, ["Fly|Ride"] = 210, ["Neon"] = 169.37, ["Neon|Ride"] = 167.19, ["Mega"] = 364.14, ["Mega|Ride"] = 362.25, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://83376259738301"] = {name = "Mrs. Whiskerpips", prices = {["default"] = 3.81, ["Fly"] = 45.42, ["Ride"] = 19.69, ["Fly|Ride"] = 65.51, ["Neon"] = 11.31, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 26.23, ["Neon|Fly|Ride"] = 105.88, ["Mega"] = 83.91, ["Mega|Ride"] = 105.78, ["Mega|Fly|Ride"] = 175.55}},
    ["rbxassetid://110894046614323"] = {name = "Partridge", prices = {["default"] = 9.19, ["Ride"] = 131.22, ["Neon"] = 72.19, ["Mega"] = 316.49, ["Mega|Fly|Ride"] = 565.26}},
    ["rbxassetid://114034119324343"] = {name = "Muskrat", prices = {["default"] = 2.1, ["Ride"] = 27.4, ["Fly|Ride"] = 38.12, ["Neon"] = 2.1, ["Neon|Ride"] = 22.35, ["Neon|Fly|Ride"] = 76.27, ["Mega"] = 13.11, ["Mega|Ride"] = 40.51, ["Mega|Fly|Ride"] = 85.32}},
    ["rbxassetid://15547904644"] = {name = "Harp Seal", prices = {["default"] = 84.69, ["Ride"] = 131.25, ["Fly|Ride"] = 275.57, ["Neon"] = 286.02, ["Neon|Ride"] = 288.75, ["Neon|Fly|Ride"] = 413.44, ["Mega"] = 1207.49, ["Mega|Ride"] = 892.49, ["Mega|Fly|Ride"] = 1035.57}},
    ["rbxassetid://14978702254"] = {name = "Scarecrow Cat", prices = {["default"] = 3.56, ["Fly"] = 98.44, ["Ride"] = 18.39, ["Fly|Ride"] = 808.69, ["Neon"] = 34.01, ["Neon|Ride"] = 84, ["Mega"] = 181.13, ["Mega|Ride"] = 228.65, ["Mega|Fly|Ride"] = 406.88}},
    ["rbxassetid://95871612352029"] = {name = "Cold Cube", prices = {["default"] = 2.1, ["Ride"] = 27.75, ["Neon"] = 9.17, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 78.73, ["Mega|Fly|Ride"] = 353.56}},
    ["rbxassetid://114456035353449"] = {name = "Bauble Buddies", prices = {["default"] = 38.07, ["Fly"] = 141.86, ["Ride"] = 51.19, ["Fly|Ride"] = 296.4, ["Neon"] = 118.13, ["Neon|Ride"] = 211.72, ["Neon|Fly|Ride"] = 340.81, ["Mega"] = 409.49, ["Mega|Ride"] = 436.96, ["Mega|Fly|Ride"] = 498.7}},
    ["rbxassetid://15383967605"] = {name = "Gingerbread Mouse", prices = {["default"] = 9.08, ["Fly"] = 170.63, ["Ride"] = 45.94, ["Fly|Ride"] = 62.41, ["Neon"] = 63.67, ["Neon|Fly"] = 179.82, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 201.13, ["Mega"] = 381.94, ["Mega|Ride"] = 370.13, ["Mega|Fly|Ride"] = 577.49}},
    ["rbxassetid://11767069383"] = {name = "Woolly Rhino", prices = {["default"] = 41, ["Ride"] = 282.63, ["Neon"] = 160.38, ["Neon|Ride"] = 565.26, ["Neon|Fly|Ride"] = 907.6, ["Mega"] = 973.86, ["Mega|Ride"] = 1385.99, ["Mega|Fly|Ride"] = 1129.46}},
    ["rbxassetid://95133623103638"] = {name = "Samoyed", prices = {["default"] = 5.25, ["Ride"] = 42.35, ["Neon"] = 19.43, ["Neon|Ride"] = 78.67, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 78.68, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 237.03}},
    ["rbxassetid://8071236757"] = {name = "St Bernard", prices = {["default"] = 6.38, ["Fly"] = 28.88, ["Ride"] = 20.98, ["Fly|Ride"] = 113.27, ["Neon"] = 77.42, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 101.07, ["Mega"] = 354.37, ["Mega|Ride"] = 380.63, ["Mega|Fly|Ride"] = 486.93}},
    ["rbxassetid://14276930615"] = {name = "Alley Cat", prices = {["default"] = 107.63, ["Fly"] = 197.95, ["Ride"] = 131.23, ["Fly|Ride"] = 203.44, ["Neon"] = 459.38, ["Neon|Ride"] = 433.13, ["Neon|Fly|Ride"] = 538.13, ["Mega"] = 2098.69, ["Mega|Ride"] = 2198.44, ["Mega|Fly|Ride"] = 2536.23}},
    ["rbxassetid://6498256417"] = {name = "Dolphin", prices = {["default"] = 2.1, ["Fly"] = 18.38, ["Ride"] = 15.89, ["Fly|Ride"] = 38.06, ["Neon"] = 15.89, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 18.27, ["Neon|Fly|Ride"] = 49.88, ["Mega"] = 83.62, ["Mega|Ride"] = 103.52, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://7734900468"] = {name = "Halloween White Skeleton Dog", prices = {["default"] = 5.29, ["Fly"] = 54.31, ["Ride"] = 19.74, ["Fly|Ride"] = 50.51, ["Neon"] = 18.38, ["Neon|Ride"] = 31.21, ["Neon|Fly|Ride"] = 84, ["Mega"] = 220.5, ["Mega|Fly"] = 325.73, ["Mega|Ride"] = 188.93, ["Mega|Fly|Ride"] = 346.15}},
    ["rbxassetid://9982202041"] = {name = "Poodle", prices = {["default"] = 2.1, ["Fly"] = 38.21, ["Ride"] = 11.7, ["Fly|Ride"] = 30.69, ["Neon"] = 2.1, ["Neon|Fly"] = 19.59, ["Neon|Ride"] = 12.49, ["Neon|Fly|Ride"] = 40.57, ["Mega"] = 11.68, ["Mega|Ride"] = 23.63, ["Mega|Fly|Ride"] = 72.06}},
    ["rbxassetid://73671766703168"] = {name = "Pilot Gull", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Neon"] = 3.47, ["Neon|Ride"] = 42.36, ["Neon|Fly|Ride"] = 77.42, ["Mega"] = 15.28, ["Mega|Fly"] = 118.13, ["Mega|Ride"] = 61.69, ["Mega|Fly|Ride"] = 98.44}},
    ["rbxassetid://14146127209"] = {name = "Indian Leopard", prices = {["default"] = 2.1, ["Fly"] = 132.75, ["Ride"] = 19.69, ["Neon"] = 22.32, ["Neon|Ride"] = 62.35, ["Mega"] = 154.79, ["Mega|Ride"] = 141.65}},
    ["rbxassetid://113558592714438"] = {name = "Seabed Creeper", prices = {["default"] = 31.12, ["Ride"] = 124.72, ["Fly|Ride"] = 211.72, ["Neon"] = 147, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 630, ["Mega"] = 513.19, ["Mega|Fly|Ride"] = 465.94}},
    ["rbxassetid://4281674713"] = {name = "Bee", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 13.11, ["Fly|Ride"] = 28.6, ["Neon"] = 8.49, ["Neon|Fly"] = 25.41, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 41.97, ["Mega"] = 91.04, ["Mega|Fly"] = 208.69, ["Mega|Ride"] = 99.75, ["Mega|Fly|Ride"] = 120.75}},
    ["rbxassetid://5862774392"] = {name = "Bat", prices = {["default"] = 2.1, ["Fly"] = 22.32, ["Ride"] = 13.12, ["Fly|Ride"] = 57.28, ["Neon"] = 6.64, ["Neon|Fly"] = 41.99, ["Neon|Ride"] = 19.11, ["Neon|Fly|Ride"] = 62.98, ["Mega"] = 105, ["Mega|Fly"] = 189.49, ["Mega|Ride"] = 103.97, ["Mega|Fly|Ride"] = 131.14}},
    ["rbxassetid://18223359092"] = {name = "Birthday Butterfly 2024", prices = {["default"] = 2.63, ["Fly"] = 25.41, ["Ride"] = 24.93, ["Fly|Ride"] = 39.38, ["Neon"] = 6.55, ["Neon|Fly"] = 95.49, ["Neon|Ride"] = 31.26, ["Neon|Fly|Ride"] = 59.07, ["Mega"] = 87.87, ["Mega|Fly"] = 282.63, ["Mega|Ride"] = 96.72, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://17822765706"] = {name = "Pink Betta Fish", prices = {["default"] = 5.91, ["Fly"] = 43.32, ["Ride"] = 22.3, ["Neon"] = 27.54, ["Neon|Ride"] = 105.88, ["Neon|Fly|Ride"] = 141.86, ["Mega"] = 239.24, ["Mega|Ride"] = 300.57, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://14146174264"] = {name = "Rock Pigeon", prices = {["default"] = 4.64, ["Fly"] = 160.64, ["Fly|Ride"] = 308.46, ["Neon"] = 65.63, ["Neon|Ride"] = 42.35, ["Neon|Fly|Ride"] = 291.38, ["Mega"] = 169.32, ["Mega|Ride"] = 282.58, ["Mega|Fly|Ride"] = 757.91}},
    ["rbxassetid://11758575946"] = {name = "Water Moon Bear", prices = {["default"] = 2.1, ["Fly"] = 62.41, ["Ride"] = 16.67, ["Fly|Ride"] = 57.28, ["Neon"] = 16.92, ["Neon|Fly"] = 196.65, ["Neon|Ride"] = 28.5, ["Neon|Fly|Ride"] = 68.25, ["Mega"] = 183.75, ["Mega|Ride"] = 170.63, ["Mega|Fly|Ride"] = 234.94}},
    ["rbxassetid://6498256132"] = {name = "Seahorse", prices = {["default"] = 2.1, ["Fly"] = 20.22, ["Ride"] = 15.1, ["Fly|Ride"] = 52.5, ["Neon"] = 11.48, ["Neon|Fly"] = 62.41, ["Neon|Ride"] = 47.25, ["Neon|Fly|Ride"] = 108.94, ["Mega"] = 422.37, ["Mega|Ride"] = 146.09, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://13664973582"] = {name = "Many Mackerel", prices = {["default"] = 150.84, ["Fly"] = 266.76, ["Ride"] = 210, ["Fly|Ride"] = 280.88, ["Neon"] = 803.6, ["Neon|Ride"] = 1113, ["Neon|Fly|Ride"] = 892.5, ["Mega|Fly|Ride"] = 3661.88}},
    ["rbxassetid://114806716799554"] = {name = "Ringmaster Gibbon", prices = {["default"] = 4.11, ["Ride"] = 26.25, ["Neon"] = 15.74, ["Neon|Fly|Ride"] = 138.65, ["Mega"] = 308.39, ["Mega|Ride"] = 156.19, ["Mega|Fly|Ride"] = 423.42}},
    ["rbxassetid://14360917588"] = {name = "Magma Moose", prices = {["default"] = 2.1, ["Ride"] = 24.94, ["Fly|Ride"] = 101.85, ["Neon"] = 14.96, ["Neon|Fly"] = 47.25, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 123.6, ["Mega"] = 164.07, ["Mega|Fly"] = 368.39, ["Mega|Ride"] = 236.25}},
    ["rbxassetid://18957942216"] = {name = "Starhopper", prices = {["default"] = 6.36, ["Ride"] = 53.16, ["Fly|Ride"] = 154.83, ["Neon"] = 40.69, ["Neon|Fly|Ride"] = 447.09, ["Mega"] = 415.82, ["Mega|Ride"] = 210.66, ["Mega|Fly|Ride"] = 981.1}},
    ["rbxassetid://3181727071"] = {name = "Puma", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 10.5, ["Fly|Ride"] = 35.66, ["Neon"] = 2.1, ["Neon|Fly"] = 27.33, ["Neon|Ride"] = 14.43, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 14.44, ["Mega|Fly"] = 84.69, ["Mega|Ride"] = 69.87, ["Mega|Fly|Ride"] = 47.61}},
    ["rbxassetid://4841039508"] = {name = "Rock", prices = {["default"] = 2.1, ["Fly"] = 36.54, ["Ride"] = 20.82, ["Fly|Ride"] = 25.41, ["Neon"] = 14.34, ["Neon|Ride"] = 23, ["Neon|Fly|Ride"] = 89.25, ["Mega"] = 104.81, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 232.32}},
    ["rbxassetid://94235745630523"] = {name = "Rainbow Trout", prices = {["default"] = 3.42, ["Ride"] = 65.63, ["Neon"] = 11.71, ["Neon|Ride"] = 77.42, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 72.55, ["Mega|Ride"] = 137.82, ["Mega|Fly|Ride"] = 299.25}},
    ["rbxassetid://4440867249"] = {name = "Llama", prices = {["default"] = 61.69, ["Fly"] = 66.94, ["Ride"] = 70.03, ["Fly|Ride"] = 150.94, ["Neon"] = 336.62, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 337.32, ["Mega|Ride"] = 1403.6, ["Mega|Fly|Ride"] = 1404.38}},
    ["rbxassetid://11571113805"] = {name = "Bloodhound", prices = {["default"] = 3.93, ["Fly"] = 65.63, ["Ride"] = 23.63, ["Fly|Ride"] = 65.44, ["Neon"] = 19.05, ["Neon|Ride"] = 56.44, ["Neon|Fly|Ride"] = 141.86, ["Mega"] = 121.75, ["Mega|Ride"] = 141.75, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://78423968285099"] = {name = "Wren", prices = {["default"] = 2.1, ["Ride"] = 57.18, ["Fly|Ride"] = 141.86, ["Neon"] = 8.66, ["Neon|Ride"] = 177.07, ["Neon|Fly|Ride"] = 169.3, ["Mega"] = 154.79, ["Mega|Fly"] = 412.84, ["Mega|Ride"] = 126, ["Mega|Fly|Ride"] = 381.08}},
    ["rbxassetid://110871792705214"] = {name = "Burger Bear", prices = {["default"] = 42.53, ["Fly"] = 146.05, ["Ride"] = 76.38, ["Fly|Ride"] = 105, ["Neon"] = 134.46, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 317.52, ["Mega"] = 459.38, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 610.32}},
    ["rbxassetid://3181727637"] = {name = "Fennec Fox", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 14.43, ["Fly|Ride"] = 31.49, ["Neon"] = 2.1, ["Neon|Fly"] = 15.89, ["Neon|Ride"] = 13.42, ["Neon|Fly|Ride"] = 28.88, ["Mega"] = 17.07, ["Mega|Ride"] = 26.25, ["Mega|Fly|Ride"] = 78.59}},
    ["rbxassetid://115530716039589"] = {name = "Milk Choccybunny", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Neon"] = 2.63, ["Neon|Ride"] = 21.19, ["Neon|Fly|Ride"] = 168.34, ["Mega"] = 16.96, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 56.97, ["Mega|Fly|Ride"] = 124.46}},
    ["rbxassetid://83001092186817"] = {name = "White Choccybunny", prices = {["default"] = 2.1, ["Ride"] = 99.37, ["Neon"] = 5.1, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 184.25, ["Mega"] = 44.58, ["Mega|Ride"] = 74.82, ["Mega|Fly|Ride"] = 324.98}},
    ["rbxassetid://103795616446776"] = {name = "Waffle Wyrm", prices = {["default"] = 3.94, ["Fly"] = 21.17, ["Ride"] = 32.42, ["Fly|Ride"] = 142.91, ["Neon"] = 15.89, ["Neon|Fly"] = 64.79, ["Neon|Ride"] = 56.37, ["Neon|Fly|Ride"] = 105.88, ["Mega"] = 84.39, ["Mega|Fly"] = 139.12, ["Mega|Ride"] = 123.38, ["Mega|Fly|Ride"] = 217.23}},
    ["rbxassetid://9982358951"] = {name = "Orangutan", prices = {["default"] = 2.1, ["Fly"] = 15.89, ["Ride"] = 10.39, ["Fly|Ride"] = 91.34, ["Neon"] = 2.1, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 42.36, ["Mega"] = 15.75, ["Mega|Fly"] = 32.82, ["Mega|Ride"] = 42.36, ["Mega|Fly|Ride"] = 134}},
    ["rbxassetid://129021417712364"] = {name = "Kage Crow", prices = {["default"] = 5.9, ["Ride"] = 43.31, ["Fly|Ride"] = 65.63, ["Neon"] = 50.93, ["Neon|Ride"] = 183.74, ["Neon|Fly|Ride"] = 200.17, ["Mega"] = 347.22, ["Mega|Ride"] = 350.39, ["Mega|Fly|Ride"] = 409.66}},
    ["rbxassetid://4849941238"] = {name = "Hedgehog", prices = {["default"] = 2302.13, ["Ride"] = 2067.19, ["Fly|Ride"] = 2100, ["Neon|Fly|Ride"] = 9843.75, ["Mega|Fly|Ride"] = 28227.53}},
    ["rbxassetid://4800190144"] = {name = "Ginger Cat", prices = {["default"] = 2.1, ["Fly"] = 28.2, ["Ride"] = 15.26, ["Fly|Ride"] = 57.75, ["Neon"] = 6.76, ["Neon|Fly"] = 41.88, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 47.25, ["Mega"] = 60.38, ["Mega|Ride"] = 76.22, ["Mega|Fly|Ride"] = 151.02}},
    ["rbxassetid://18119333909"] = {name = "Rodeo Bull", prices = {["default"] = 3.93, ["Ride"] = 34.68, ["Neon"] = 7.88, ["Neon|Ride"] = 70.94, ["Neon|Fly|Ride"] = 70.94, ["Mega"] = 63.52, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 635.13}},
    ["rbxassetid://11837080223"] = {name = "Highland Cow", prices = {["default"] = 16.1, ["Ride"] = 29.97, ["Fly|Ride"] = 131.25, ["Neon"] = 57.18, ["Neon|Ride"] = 75.08, ["Neon|Fly|Ride"] = 169.32, ["Mega"] = 391.67, ["Mega|Ride"] = 414.95, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://14398816006"] = {name = "Rooster", prices = {["default"] = 32.07, ["Ride"] = 62.89, ["Fly|Ride"] = 98.44, ["Neon"] = 125, ["Neon|Ride"] = 127.03, ["Neon|Fly|Ride"] = 422.37, ["Mega"] = 413.89, ["Mega|Ride"] = 557.82, ["Mega|Fly|Ride"] = 706.05}},
    ["rbxassetid://3409444089"] = {name = "Hyena", prices = {["default"] = 105, ["Fly"] = 282.63, ["Ride"] = 141.86, ["Fly|Ride"] = 158.82, ["Neon"] = 845.77, ["Neon|Ride"] = 551.25, ["Neon|Fly|Ride"] = 676.41, ["Mega"] = 6351.12, ["Mega|Ride"] = 3322.71, ["Mega|Fly|Ride"] = 2937.41}},
    ["rbxassetid://127067345833475"] = {name = "Hummingbird", prices = {["default"] = 4.5, ["Fly"] = 127.03, ["Ride"] = 21.19, ["Fly|Ride"] = 109.05, ["Neon"] = 21.13, ["Neon|Fly"] = 84.69, ["Neon|Ride"] = 44.63, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 800.63, ["Mega|Ride"] = 141.75, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://130497948875084"] = {name = "Marabou Stork", prices = {["default"] = 2.1, ["Fly"] = 21.19, ["Ride"] = 21.19, ["Neon"] = 7.86, ["Neon|Fly"] = 92.11, ["Neon|Ride"] = 34.13, ["Mega"] = 99.52, ["Mega|Ride"] = 249.14, ["Mega|Fly|Ride"] = 347.82}},
    ["rbxassetid://127017727552531"] = {name = "Angus Calf", prices = {["default"] = 2.1, ["Fly"] = 101.99, ["Ride"] = 32.81, ["Neon"] = 7.38, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 35.43, ["Mega"] = 86.41, ["Mega|Ride"] = 104.81, ["Mega|Fly|Ride"] = 267.75}},
    ["rbxassetid://12779130089"] = {name = "Sprout Snail", prices = {["default"] = 9.97, ["Ride"] = 131.25, ["Neon"] = 324.98, ["Neon|Ride"] = 132.3, ["Neon|Fly|Ride"] = 296.4, ["Mega"] = 367.5, ["Mega|Ride"] = 462.02, ["Mega|Fly|Ride"] = 561.1}},
    ["rbxassetid://117824155556510"] = {name = "Princess Mare", prices = {["default"] = 2.1, ["Ride"] = 70.55, ["Neon"] = 2.1, ["Neon|Ride"] = 18.38, ["Mega"] = 16.68, ["Mega|Ride"] = 124.78, ["Mega|Fly|Ride"] = 254.05}},
    ["rbxassetid://122766274014139"] = {name = "Gaelic Fae", prices = {["default"] = 78.75, ["Fly"] = 170.99, ["Ride"] = 92.89, ["Fly|Ride"] = 188.9, ["Neon"] = 338.63, ["Neon|Fly"] = 565.26, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 423.42, ["Mega"] = 1552.87, ["Mega|Ride"] = 1115.63, ["Mega|Fly|Ride"] = 1115.63}},
    ["rbxassetid://17255807019"] = {name = "Weevil", prices = {["default"] = 2.1, ["Ride"] = 32.29, ["Neon"] = 11.65, ["Neon|Fly|Ride"] = 282.63, ["Mega"] = 77.4, ["Mega|Ride"] = 122.07}},
    ["rbxassetid://3743720235"] = {name = "Capybara", prices = {["default"] = 28.39, ["Fly"] = 154.83, ["Ride"] = 56.6, ["Fly|Ride"] = 137.82, ["Neon"] = 157.47, ["Neon|Ride"] = 133.68, ["Neon|Fly|Ride"] = 277.67, ["Mega"] = 1575, ["Mega|Ride"] = 1740.57, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://106815320234576"] = {name = "Ehecatl", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 52.45, ["Fly|Ride"] = 70.85, ["Neon"] = 3.86, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 52.49, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 262.19}},
    ["rbxassetid://110449571836616"] = {name = "Irish Setter", prices = {["default"] = 2.1, ["Ride"] = 2823.09, ["Neon"] = 11.46, ["Neon|Fly|Ride"] = 423.42, ["Mega"] = 55.13, ["Mega|Ride"] = 113.27, ["Mega|Fly|Ride"] = 635.13}},
    ["rbxassetid://93751644677101"] = {name = "Winter Doe", prices = {["default"] = 6.35, ["Ride"] = 41.82, ["Fly|Ride"] = 157.5, ["Neon"] = 43.32, ["Neon|Fly"] = 291.38, ["Neon|Ride"] = 113.24, ["Neon|Fly|Ride"] = 409.66, ["Mega"] = 173.25, ["Mega|Ride"] = 288.75, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://90667836208550"] = {name = "Munchkin Cat", prices = {["default"] = 328.13, ["Ride"] = 391.13, ["Fly|Ride"] = 489.57, ["Neon"] = 826.87, ["Neon|Ride"] = 945, ["Neon|Fly|Ride"] = 944.9, ["Mega"] = 3953.58, ["Mega|Ride"] = 2229.94, ["Mega|Fly|Ride"] = 2793.02}},
    ["rbxassetid://3743734696"] = {name = "Rhino", prices = {["default"] = 26.13, ["Fly"] = 42.35, ["Ride"] = 40.69, ["Fly|Ride"] = 95.5, ["Neon"] = 131.25, ["Neon|Ride"] = 155.79, ["Neon|Fly|Ride"] = 209.9, ["Mega|Ride"] = 770.61, ["Mega|Fly|Ride"] = 826.88}},
    ["rbxassetid://7734928397"] = {name = "Halloween Blue Scorpion", prices = {["default"] = 2.1, ["Fly"] = 39.32, ["Ride"] = 13.13, ["Fly|Ride"] = 58.47, ["Neon"] = 4.92, ["Neon|Fly"] = 137.63, ["Neon|Ride"] = 20.19, ["Neon|Fly|Ride"] = 41.19, ["Mega"] = 34.01, ["Mega|Ride"] = 67.76, ["Mega|Fly|Ride"] = 266.6}},
    ["rbxassetid://116859365721104"] = {name = "Shadow Dragon Ducky", prices = {["default"] = 5.8, ["Fly"] = 100.09, ["Ride"] = 33.5, ["Fly|Ride"] = 76.39, ["Neon"] = 28.88, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 105, ["Mega"] = 159.15, ["Mega|Fly"] = 950.57, ["Mega|Ride"] = 211.68, ["Mega|Fly|Ride"] = 312.38}},
    ["rbxassetid://6060991084"] = {name = "Musk Ox", prices = {["default"] = 6.36, ["Fly"] = 21.19, ["Ride"] = 26.25, ["Fly|Ride"] = 49.66, ["Neon"] = 105, ["Neon|Ride"] = 70.93, ["Neon|Fly|Ride"] = 156.19, ["Mega"] = 312.29, ["Mega|Ride"] = 254.05, ["Mega|Fly|Ride"] = 421.31}},
    ["rbxassetid://119284351481681"] = {name = "Violet Friend", prices = {["default"] = 2.63, ["Ride"] = 21.05, ["Neon"] = 15.75, ["Neon|Ride"] = 65.63, ["Mega"] = 45.94, ["Mega|Ride"] = 86.63, ["Mega|Fly|Ride"] = 580.08}},
    ["rbxassetid://10971808356"] = {name = "Basilisk", prices = {["default"] = 2.1, ["Fly"] = 86.63, ["Ride"] = 14.42, ["Fly|Ride"] = 46.23, ["Neon"] = 12.72, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 282.63, ["Mega"] = 223.13, ["Mega|Ride"] = 344.19, ["Mega|Fly|Ride"] = 385.79}},
    ["rbxassetid://3744706727"] = {name = "Platypus", prices = {["default"] = 74.82, ["Ride"] = 99.28, ["Fly|Ride"] = 183.74, ["Neon"] = 438.38, ["Neon|Ride"] = 616.88, ["Neon|Fly|Ride"] = 530.2, ["Mega|Ride"] = 2399.67, ["Mega|Fly|Ride"] = 2097.38}},
    ["rbxassetid://12480556316"] = {name = "Black Macaque", prices = {["default"] = 32.02, ["Ride"] = 85.24, ["Neon"] = 135.49, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 189.49, ["Mega|Ride"] = 616.88, ["Mega|Fly|Ride"] = 681.66}},
    ["rbxassetid://4849941000"] = {name = "Dalmatian", prices = {["default"] = 1903.02, ["Fly"] = 3387.27, ["Ride"] = 1758.75, ["Fly|Ride"] = 1693.26, ["Neon"] = 12702.23, ["Neon|Fly|Ride"] = 5151.07, ["Mega|Fly|Ride"] = 22299.83}},
    ["rbxassetid://139319822015938"] = {name = "Sea Skeleton Panda", prices = {["default"] = 2.1, ["Fly"] = 65625, ["Ride"] = 22.32, ["Fly|Ride"] = 157.5, ["Neon"] = 5.18, ["Neon|Ride"] = 32.82, ["Mega"] = 70.88, ["Mega|Fly"] = 786.19, ["Mega|Ride"] = 152.2, ["Mega|Fly|Ride"] = 422.37}},
    ["rbxassetid://104838807480936"] = {name = "Winter Fawn", prices = {["default"] = 5.03, ["Ride"] = 42.77, ["Fly|Ride"] = 282.63, ["Neon"] = 21, ["Neon|Ride"] = 67.76, ["Neon|Fly|Ride"] = 423.42, ["Mega"] = 90.57, ["Mega|Ride"] = 229.69, ["Mega|Fly|Ride"] = 288.74}},
    ["rbxassetid://100705885132301"] = {name = "Cabbit", prices = {["default"] = 860.14, ["Fly"] = 1229.82, ["Ride"] = 905.63, ["Fly|Ride"] = 918.75, ["Neon"] = 3290.15, ["Neon|Ride"] = 3387.27, ["Neon|Fly|Ride"] = 2677.5, ["Mega"] = 15400.51, ["Mega|Ride"] = 16029.16, ["Mega|Fly|Ride"] = 8531.25}},
    ["rbxassetid://12480406935"] = {name = "Binturong", prices = {["default"] = 35.37, ["Ride"] = 51.19, ["Neon"] = 282.63, ["Neon|Fly|Ride"] = 787.5, ["Mega"] = 763.88, ["Mega|Ride"] = 669.38, ["Mega|Fly|Ride"] = 846.83}},
    ["rbxassetid://73245262062822"] = {name = "Prism Snake", prices = {["default"] = 2.1, ["Ride"] = 16.16, ["Neon"] = 9.19, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 108.57, ["Mega"] = 249.06, ["Mega|Ride"] = 273.11, ["Mega|Fly|Ride"] = 276.15}},
    ["rbxassetid://113717425344888"] = {name = "Magpie", prices = {["default"] = 2.1, ["Fly"] = 19.67, ["Neon"] = 2.63, ["Mega"] = 14.44, ["Mega|Ride"] = 36.99}},
    ["rbxassetid://10318105900"] = {name = "Purple Butterfly", prices = {["default"] = 72.19, ["Ride"] = 156.19, ["Fly|Ride"] = 308.46, ["Neon"] = 459.41, ["Neon|Ride"] = 557.85, ["Neon|Fly|Ride"] = 211.72, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 2442.02}},
    ["rbxassetid://95049698731940"] = {name = "Throwback Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15503941919"] = {name = "Arctic Hare", prices = {["default"] = 3.94, ["Ride"] = 55.06, ["Neon"] = 12.68, ["Neon|Ride"] = 90.57, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 113.27, ["Mega|Ride"] = 147, ["Mega|Fly|Ride"] = 263.82}},
    ["rbxassetid://10274421272"] = {name = "Royal Corgi", prices = {["default"] = 94.92, ["Fly|Ride"] = 462.12, ["Neon"] = 590.63, ["Neon|Ride"] = 317.57, ["Mega"] = 3017.44, ["Mega|Fly|Ride"] = 2286.41}},
    ["rbxassetid://13978968837"] = {name = "Bird of Paradise", prices = {["default"] = 2.57, ["Fly"] = 105, ["Fly|Ride"] = 113.27, ["Neon"] = 49.65, ["Neon|Ride"] = 262.32, ["Mega"] = 210, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 400.79}},
    ["rbxassetid://3261465850"] = {name = "Pink Cat", prices = {["default"] = 216.55, ["Fly"] = 282.63, ["Ride"] = 262.5, ["Fly|Ride"] = 307.61, ["Neon"] = 988.67, ["Neon|Ride"] = 1155.28, ["Neon|Fly|Ride"] = 786.19, ["Mega|Fly|Ride"] = 3134.25}},
    ["rbxassetid://8969010905"] = {name = "Red Fox", prices = {["default"] = 3.59, ["Fly"] = 19.06, ["Ride"] = 19.67, ["Fly|Ride"] = 42.36, ["Neon"] = 15.74, ["Neon|Ride"] = 31.21, ["Neon|Fly|Ride"] = 231.07, ["Mega"] = 280.88, ["Mega|Ride"] = 249.31, ["Mega|Fly|Ride"] = 348.92}},
    ["rbxassetid://3181728128"] = {name = "Red Panda", prices = {["default"] = 2.1, ["Fly"] = 24.43, ["Ride"] = 14.38, ["Fly|Ride"] = 33.28, ["Neon"] = 3.89, ["Neon|Fly"] = 28.59, ["Neon|Ride"] = 14.84, ["Neon|Fly|Ride"] = 45.93, ["Mega"] = 33.64, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 99.48}},
    ["rbxassetid://13077769577"] = {name = "Pelican", prices = {["default"] = 859.69, ["Ride"] = 901.69, ["Fly|Ride"] = 905.63, ["Neon|Fly|Ride"] = 7574.44, ["Mega"] = 27521.49, ["Mega|Fly|Ride"] = 28227.53}},
    ["rbxassetid://115281603518501"] = {name = "DJ Snooze", prices = {["default"] = 8.35, ["Fly"] = 980.19, ["Ride"] = 36.68, ["Neon"] = 25.36, ["Neon|Ride"] = 91.88, ["Mega"] = 150.94, ["Mega|Ride"] = 201.13, ["Mega|Fly|Ride"] = 399.67}},
    ["rbxassetid://111847888001946"] = {name = "Choco Penguin", prices = {["default"] = 5.33, ["Fly"] = 32.82, ["Ride"] = 28.25, ["Fly|Ride"] = 60.77, ["Neon"] = 21.19, ["Neon|Fly"] = 127.03, ["Neon|Ride"] = 45.93, ["Neon|Fly|Ride"] = 117.51, ["Mega"] = 116.28, ["Mega|Fly"] = 220.19, ["Mega|Ride"] = 196.69, ["Mega|Fly|Ride"] = 219.19}},
    ["rbxassetid://4621220487"] = {name = "Panda", prices = {["default"] = 28.02, ["Fly"] = 28.54, ["Ride"] = 34.13, ["Fly|Ride"] = 59.06, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 1129.46, ["Mega|Ride"] = 1270.24, ["Mega|Fly|Ride"] = 560.44}},
    ["rbxassetid://12917347184"] = {name = "Flower Power Duckling", prices = {["default"] = 9.16, ["Fly"] = 44.47, ["Ride"] = 28.6, ["Fly|Ride"] = 69.72, ["Neon"] = 44.21, ["Neon|Fly"] = 70.94, ["Neon|Ride"] = 42.33, ["Neon|Fly|Ride"] = 138.62, ["Mega"] = 259.88, ["Mega|Ride"] = 421.31, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://93775555430694"] = {name = "Pumpkin Friend", prices = {["default"] = 19.08, ["Ride"] = 52.41, ["Fly|Ride"] = 636.57, ["Neon"] = 63.06, ["Neon|Ride"] = 80.47, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 364.49, ["Mega|Ride"] = 358.85, ["Mega|Fly|Ride"] = 466.81}},
    ["rbxassetid://83317902236850"] = {name = "Kakapo", prices = {["default"] = 2.1, ["Ride"] = 101.85, ["Fly|Ride"] = 150.62, ["Neon"] = 2.1, ["Neon|Ride"] = 42.36, ["Mega"] = 15.52, ["Mega|Fly"] = 127.03, ["Mega|Ride"] = 110.25, ["Mega|Fly|Ride"] = 291.38}},
    ["rbxassetid://5862774043"] = {name = "Ghost Bunny", prices = {["default"] = 27.57, ["Fly"] = 49.88, ["Ride"] = 34.59, ["Fly|Ride"] = 87.82, ["Neon"] = 240.3, ["Neon|Fly"] = 308.46, ["Neon|Ride"] = 144.38, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 3387.27, ["Mega|Fly|Ride"] = 704.42}},
    ["rbxassetid://10639131895"] = {name = "Spider Crab", prices = {["default"] = 2.1, ["Fly"] = 749.77, ["Ride"] = 25.78, ["Fly|Ride"] = 99.6, ["Neon"] = 4.64, ["Neon|Ride"] = 113.27, ["Neon|Fly|Ride"] = 127.03, ["Mega"] = 211.72, ["Mega|Ride"] = 706.05}},
    ["rbxassetid://10193736072"] = {name = "Red Crowned Crane", prices = {["default"] = 2.1, ["Fly"] = 34.76, ["Ride"] = 17.54, ["Fly|Ride"] = 68.17, ["Neon"] = 62.47, ["Neon|Fly"] = 63.52, ["Neon|Ride"] = 64.32, ["Neon|Fly|Ride"] = 113.27, ["Mega"] = 1045.84, ["Mega|Ride"] = 210.66, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://13804047294"] = {name = "Arctic Tern", prices = {["default"] = 2.1, ["Ride"] = 61.69, ["Neon"] = 38.12, ["Mega"] = 136.5, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://14883937353"] = {name = "Ghost Dog", prices = {["default"] = 23.55, ["Fly"] = 262.49, ["Ride"] = 43.32, ["Fly|Ride"] = 508.1, ["Neon"] = 138.65, ["Neon|Ride"] = 110.92, ["Neon|Fly|Ride"] = 178.19, ["Mega"] = 1412.09, ["Mega|Ride"] = 1412.09, ["Mega|Fly|Ride"] = 530.25}},
    ["rbxassetid://103241919688695"] = {name = "2025 Birthday Butterfly", prices = {["default"] = 3.92, ["Neon"] = 9.18, ["Neon|Ride"] = 78.75, ["Mega"] = 76.89, ["Mega|Fly|Ride"] = 308.39}},
    ["rbxassetid://86594144838863"] = {name = "Tree Frog", prices = {["default"] = 2.1, ["Ride"] = 27.15, ["Neon"] = 2.1, ["Neon|Ride"] = 31.21, ["Neon|Fly|Ride"] = 205.37, ["Mega"] = 11.37, ["Mega|Ride"] = 36.75, ["Mega|Fly|Ride"] = 192.89}},
    ["rbxassetid://99048375832409"] = {name = "Shih Tzu", prices = {["default"] = 2.1, ["Ride"] = 21.19, ["Neon"] = 2.1, ["Neon|Fly"] = 21.15, ["Neon|Ride"] = 21.96, ["Neon|Fly|Ride"] = 64.71, ["Mega"] = 12.7, ["Mega|Ride"] = 42.36, ["Mega|Fly|Ride"] = 78.35}},
    ["rbxassetid://6998403122"] = {name = "Kirin", prices = {["default"] = 2.1, ["Fly"] = 31.5, ["Ride"] = 11.57, ["Fly|Ride"] = 25.59, ["Neon"] = 4.2, ["Neon|Fly"] = 141.86, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 105, ["Mega"] = 85.65, ["Mega|Fly"] = 154.79, ["Mega|Ride"] = 117.5, ["Mega|Fly|Ride"] = 168}},
    ["rbxassetid://15930472964"] = {name = "Gila Monster", prices = {["default"] = 2.1, ["Ride"] = 25.41, ["Fly|Ride"] = 5198.66, ["Neon"] = 3.94, ["Neon|Ride"] = 291.38, ["Mega"] = 140.44, ["Mega|Ride"] = 437.07}},
    ["rbxassetid://5721843144"] = {name = "Dilophosaurus", prices = {["default"] = 2.1, ["Fly"] = 13.11, ["Ride"] = 13.1, ["Fly|Ride"] = 72.19, ["Neon"] = 19.05, ["Neon|Ride"] = 30.06, ["Neon|Fly|Ride"] = 84.69, ["Mega"] = 208.69, ["Mega|Ride"] = 184.21, ["Mega|Fly|Ride"] = 211.63}},
    ["rbxassetid://109520235810036"] = {name = "Mini Schnauzer", prices = {["default"] = 73.41, ["Fly|Ride"] = 395.9, ["Neon"] = 183.74, ["Neon|Ride"] = 353.56, ["Neon|Fly|Ride"] = 313.69, ["Mega"] = 616.88, ["Mega|Ride"] = 704.99, ["Mega|Fly|Ride"] = 726.16}},
    ["rbxassetid://3181728229"] = {name = "Snow Cat", prices = {["default"] = 2.1, ["Fly"] = 25.8, ["Ride"] = 12.66, ["Fly|Ride"] = 31.21, ["Neon"] = 2.63, ["Neon|Fly"] = 13.13, ["Neon|Ride"] = 15.74, ["Neon|Fly|Ride"] = 45.53, ["Mega"] = 17.07, ["Mega|Fly"] = 34.13, ["Mega|Ride"] = 32.8, ["Mega|Fly|Ride"] = 98.65}},
    ["rbxassetid://4506925747"] = {name = "Wolf", prices = {["default"] = 5.25, ["Fly"] = 36.01, ["Ride"] = 21.66, ["Fly|Ride"] = 77.9, ["Neon"] = 35.76, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 35.79, ["Neon|Fly|Ride"] = 107.16, ["Mega"] = 262.5, ["Mega|Ride"] = 277.57, ["Mega|Fly|Ride"] = 272.99}},
    ["rbxassetid://5862774473"] = {name = "Albino Bat", prices = {["default"] = 10.17, ["Fly"] = 25.41, ["Ride"] = 18.36, ["Fly|Ride"] = 55.11, ["Neon"] = 82, ["Neon|Fly"] = 62.41, ["Neon|Ride"] = 57.3, ["Neon|Fly|Ride"] = 77.37, ["Mega"] = 853.13, ["Mega|Ride"] = 453.06, ["Mega|Fly|Ride"] = 377.34}},
    ["rbxassetid://14978701751"] = {name = "Scarecrow", prices = {["default"] = 2.1, ["Fly"] = 140.38, ["Neon"] = 12.49, ["Neon|Ride"] = 66.7, ["Mega"] = 197.95, ["Mega|Ride"] = 197.95}},
    ["rbxassetid://10235589000"] = {name = "Corgi", prices = {["default"] = 2.1, ["Fly"] = 28.6, ["Ride"] = 13.84, ["Fly|Ride"] = 39.35, ["Neon"] = 3.94, ["Neon|Fly"] = 60.9, ["Neon|Ride"] = 16.8, ["Neon|Fly|Ride"] = 31.5, ["Mega"] = 26.21, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 50.96, ["Mega|Fly|Ride"] = 125.9}},
    ["rbxassetid://103710623311342"] = {name = "Ghost Chick", prices = {["default"] = 2.1, ["Ride"] = 27.57, ["Fly|Ride"] = 93.17, ["Neon"] = 12.58, ["Neon|Ride"] = 46.59, ["Neon|Fly|Ride"] = 211.72, ["Mega"] = 108.59, ["Mega|Fly"] = 735, ["Mega|Ride"] = 117.51, ["Mega|Fly|Ride"] = 271}},
    ["rbxassetid://4440866423"] = {name = "Cow", prices = {["default"] = 984.25, ["Fly"] = 1121.51, ["Ride"] = 928.12, ["Fly|Ride"] = 1080.45, ["Neon"] = 2963.87, ["Neon|Ride"] = 2229.94, ["Neon|Fly|Ride"] = 2164.32, ["Mega|Fly|Ride"] = 7318.5}},
    ["rbxassetid://15093139154"] = {name = "Slime", prices = {["default"] = 51.14, ["Ride"] = 85.32, ["Fly|Ride"] = 126.07, ["Neon"] = 249.83, ["Neon|Ride"] = 375.8, ["Neon|Fly|Ride"] = 381.08, ["Mega"] = 1050, ["Mega|Fly|Ride"] = 1129.46}},
    ["rbxassetid://82170828935980"] = {name = "Dracula Fish", prices = {["default"] = 2.1, ["Fly"] = 63.5, ["Ride"] = 70.94, ["Neon"] = 5.1, ["Neon|Ride"] = 74.62, ["Neon|Fly|Ride"] = 315, ["Mega"] = 33.89, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 846.83}},
    ["rbxassetid://11109302289"] = {name = "Zombie Wolf", prices = {["default"] = 32.45, ["Ride"] = 46.31, ["Fly|Ride"] = 104.81, ["Neon"] = 111.46, ["Neon|Ride"] = 141.86, ["Neon|Fly|Ride"] = 294.29, ["Mega"] = 656.24, ["Mega|Ride"] = 965.39, ["Mega|Fly|Ride"] = 870.34}},
    ["rbxassetid://15369729071"] = {name = "Nutcracker Squirrel", prices = {["default"] = 7.83, ["Ride"] = 21, ["Neon"] = 41.77, ["Neon|Ride"] = 123.59, ["Neon|Fly|Ride"] = 231.07, ["Mega"] = 376.68, ["Mega|Fly|Ride"] = 1058.53}},
    ["rbxassetid://9800792849"] = {name = "Goat", prices = {["default"] = 223.13, ["Fly"] = 924.21, ["Ride"] = 223.13, ["Fly|Ride"] = 328.13, ["Neon"] = 918.75, ["Neon|Ride"] = 951.57, ["Neon|Fly|Ride"] = 1115.63, ["Mega|Fly|Ride"] = 3530.17}},
    ["rbxassetid://12509687499"] = {name = "Banded Palm Civet", prices = {["default"] = 2.1, ["Fly"] = 102.38, ["Ride"] = 22.32, ["Neon"] = 9.09, ["Neon|Ride"] = 73.5, ["Mega"] = 127.03, ["Mega|Fly"] = 282.63}},
    ["rbxassetid://10381386150"] = {name = "Rhino Beetle", prices = {["default"] = 2.1, ["Neon"] = 18.36, ["Neon|Ride"] = 52.95, ["Mega|Ride"] = 333.38}},
    ["rbxassetid://130734656883878"] = {name = "Merry Mistletroll", prices = {["default"] = 28.88, ["Ride"] = 52.5, ["Fly|Ride"] = 156.68, ["Neon"] = 120.95, ["Neon|Ride"] = 224.42, ["Mega"] = 693, ["Mega|Ride"] = 471.19, ["Mega|Fly|Ride"] = 738.29}},
    ["rbxassetid://15923337068"] = {name = "Oryx", prices = {["default"] = 2.1, ["Ride"] = 17.84, ["Fly|Ride"] = 139.74, ["Neon"] = 65.63, ["Neon|Ride"] = 92.44, ["Mega"] = 226.53, ["Mega|Ride"] = 124.92, ["Mega|Fly|Ride"] = 423.42}},
    ["rbxassetid://6245080365"] = {name = "Ox", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 12.64, ["Fly|Ride"] = 28.88, ["Neon"] = 2.1, ["Neon|Fly"] = 31.2, ["Neon|Ride"] = 15.89, ["Neon|Fly|Ride"] = 26.25, ["Mega"] = 23.13, ["Mega|Fly"] = 55.13, ["Mega|Ride"] = 35.44, ["Mega|Fly|Ride"] = 68.92}},
    ["rbxassetid://13810870050"] = {name = "African Wild Dog", prices = {["default"] = 5643.75, ["Ride"] = 5853.69, ["Fly|Ride"] = 5056.99, ["Neon"] = 25404.46, ["Neon|Fly|Ride"] = 17718.75, ["Mega|Fly|Ride"] = 79036.42}},
    ["rbxassetid://12596400214"] = {name = "Goldfish", prices = {["default"] = 11.42, ["Ride"] = 21.27, ["Neon"] = 46.23, ["Neon|Ride"] = 52.5, ["Mega"] = 228.38, ["Mega|Ride"] = 309.75, ["Mega|Fly|Ride"] = 338.73}},
    ["rbxassetid://4736656915"] = {name = "Australian Kelpie", prices = {["default"] = 2.1, ["Fly"] = 27.54, ["Ride"] = 17.06, ["Fly|Ride"] = 32.8, ["Neon"] = 15.75, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 71.67, ["Mega"] = 277.35, ["Mega|Ride"] = 169.37, ["Mega|Fly|Ride"] = 184.47}},
    ["rbxassetid://3743711305"] = {name = "Crocodile", prices = {["default"] = 386.53, ["Fly"] = 840, ["Ride"] = 393.75, ["Fly|Ride"] = 476.06, ["Neon"] = 1341.16, ["Neon|Ride"] = 1575, ["Neon|Fly|Ride"] = 1249.57, ["Mega|Fly|Ride"] = 5482.7}},
    ["rbxassetid://74373220330198"] = {name = "Officer Gibbon", prices = {["default"] = 3.29, ["Ride"] = 30.19, ["Neon"] = 21, ["Neon|Ride"] = 291.38, ["Neon|Fly|Ride"] = 282.63, ["Mega"] = 129.94, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 582.75}},
    ["rbxassetid://18508184138"] = {name = "Peregrine Falcon", prices = {["default"] = 4.17, ["Fly"] = 31.5, ["Ride"] = 42.33, ["Neon"] = 26.25, ["Neon|Ride"] = 281.58, ["Neon|Fly|Ride"] = 277.28, ["Mega"] = 308.39, ["Mega|Ride"] = 360.94, ["Mega|Fly|Ride"] = 1540.75}},
    ["rbxassetid://92389214029179"] = {name = "Kaijunior", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Neon"] = 3.94, ["Neon|Ride"] = 29.85, ["Neon|Fly|Ride"] = 75.13, ["Mega"] = 35.35, ["Mega|Ride"] = 83.56, ["Mega|Fly|Ride"] = 197.78}},
    ["rbxassetid://3409443986"] = {name = "Flamingo", prices = {["default"] = 586.79, ["Ride"] = 577.5, ["Fly|Ride"] = 653.63, ["Neon"] = 3852.8, ["Neon|Fly|Ride"] = 2165.63, ["Mega|Fly|Ride"] = 8751.75}},
    ["rbxassetid://126933432685319"] = {name = "Cattuccino", prices = {["default"] = 3.91, ["Ride"] = 57.75, ["Neon"] = 11.47, ["Neon|Ride"] = 81.38, ["Neon|Fly|Ride"] = 317.57, ["Mega"] = 99.65, ["Mega|Ride"] = 184.79, ["Mega|Fly|Ride"] = 296.25}},
    ["rbxassetid://11631390464"] = {name = "Ermine", prices = {["default"] = 6.17, ["Fly"] = 236.25, ["Ride"] = 39.38, ["Fly|Ride"] = 154.88, ["Neon"] = 36.27, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 198.19, ["Mega"] = 154.88, ["Mega|Fly"] = 367.32, ["Mega|Ride"] = 196.67, ["Mega|Fly|Ride"] = 322.87}},
    ["rbxassetid://4708551221"] = {name = "Emu", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 16.95, ["Fly|Ride"] = 34.13, ["Neon"] = 11.54, ["Neon|Fly"] = 42.36, ["Neon|Ride"] = 28.02, ["Neon|Fly|Ride"] = 74.12, ["Mega"] = 115.33, ["Mega|Fly"] = 226.53, ["Mega|Ride"] = 125.11, ["Mega|Fly|Ride"] = 196.9}},
    ["rbxassetid://16088266364"] = {name = "Burning Bunny", prices = {["default"] = 18.47, ["Ride"] = 53.74, ["Fly|Ride"] = 115.55, ["Neon"] = 104.97, ["Neon|Fly|Ride"] = 308.46, ["Mega"] = 317.57, ["Mega|Ride"] = 409.66, ["Mega|Fly|Ride"] = 526.32}},
    ["rbxassetid://80832101513100"] = {name = "2026 Birthday Butterfly", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Neon|Fly|Ride"] = 2021.72, ["Mega"] = 23.4, ["Mega|Fly"] = 88.93, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 206.91}},
    ["rbxassetid://14639007389"] = {name = "Caterpillar", prices = {["default"] = 354.33, ["Ride"] = 354.37, ["Fly|Ride"] = 477.41, ["Neon"] = 2966.25, ["Neon|Ride"] = 1651.3, ["Neon|Fly|Ride"] = 1903.12, ["Mega|Ride"] = 9008.86, ["Mega|Fly|Ride"] = 4940.12}},
    ["rbxassetid://82920146813845"] = {name = "Little Lamb", prices = {["default"] = 2.1, ["Ride"] = 44.47, ["Fly|Ride"] = 86.66, ["Neon"] = 10.45, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 164.07, ["Mega"] = 78.35, ["Mega|Ride"] = 127.05, ["Mega|Fly|Ride"] = 261.09}},
    ["rbxassetid://96424154406922"] = {name = "Crimson Cape", prices = {["default"] = 2.1, ["Ride"] = 27.54, ["Neon"] = 3.94, ["Neon|Fly"] = 113.27, ["Neon|Ride"] = 41.52, ["Neon|Fly|Ride"] = 131.24, ["Mega"] = 32.82, ["Mega|Ride"] = 154.79, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://109008428989602"] = {name = "Pangolin", prices = {["default"] = 2.1, ["Ride"] = 39.38, ["Neon"] = 3.56, ["Neon|Ride"] = 62.71, ["Mega"] = 52.95, ["Mega|Fly"] = 141.86, ["Mega|Ride"] = 141.86, ["Mega|Fly|Ride"] = 225.81}},
    ["rbxassetid://16722909218"] = {name = "Floral Eggy", prices = {["default"] = 2.63, ["Ride"] = 23.29, ["Fly|Ride"] = 105.88, ["Neon"] = 7.65, ["Mega"] = 127.03, ["Mega|Ride"] = 124.92}},
    ["rbxassetid://76735046136809"] = {name = "Frostbite Cub", prices = {["default"] = 26.75, ["Fly"] = 99.52, ["Ride"] = 60.35, ["Fly|Ride"] = 105.88, ["Neon"] = 151.7, ["Neon|Ride"] = 184.86, ["Neon|Fly|Ride"] = 367.32, ["Mega"] = 601.13, ["Mega|Ride"] = 521.07, ["Mega|Fly|Ride"] = 536.82}},
    ["rbxassetid://15684947715"] = {name = "Quokka", prices = {["default"] = 15.23, ["Ride"] = 54, ["Fly|Ride"] = 69.49, ["Neon"] = 92.81, ["Neon|Ride"] = 104.89, ["Mega"] = 462.02, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 488.22}},
    ["rbxassetid://5721843001"] = {name = "Deinonychus", prices = {["default"] = 2.1, ["Fly"] = 32.81, ["Ride"] = 13.12, ["Fly|Ride"] = 42.35, ["Neon"] = 12.9, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 20.43, ["Neon|Fly|Ride"] = 55.13, ["Mega"] = 141.86, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 207.38}},
    ["rbxassetid://16999461770"] = {name = "Inmate Capuchin Monkey", prices = {["default"] = 3.82, ["Ride"] = 17.41, ["Neon"] = 282.39, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 367.5, ["Mega"] = 281.58, ["Mega|Fly|Ride"] = 509.36}},
    ["rbxassetid://119664699815373"] = {name = "Frozen Penguin", prices = {["default"] = 2.1, ["Fly"] = 196.88, ["Ride"] = 26.25, ["Fly|Ride"] = 362.25, ["Neon"] = 7.72, ["Neon|Ride"] = 34.68, ["Neon|Fly|Ride"] = 141.86, ["Mega"] = 67.76, ["Mega|Ride"] = 86.82, ["Mega|Fly|Ride"] = 141.75}},
    ["rbxassetid://5067924307"] = {name = "Business Monkey", prices = {["default"] = 18.38, ["Fly"] = 65.63, ["Ride"] = 23.13, ["Fly|Ride"] = 62.58, ["Neon"] = 181.02, ["Neon|Ride"] = 68.08, ["Neon|Fly|Ride"] = 207.38, ["Mega"] = 951.63, ["Mega|Ride"] = 924, ["Mega|Fly|Ride"] = 628.78}},
    ["rbxassetid://126192643157832"] = {name = "Manta Ray", prices = {["default"] = 41.89, ["Fly"] = 874.13, ["Ride"] = 66.94, ["Neon"] = 141.65, ["Mega"] = 423.42, ["Mega|Ride"] = 422.37, ["Mega|Fly|Ride"] = 762.15}},
    ["rbxassetid://4440866911"] = {name = "Silly Duck", prices = {["default"] = 38.12, ["Fly"] = 118.13, ["Ride"] = 55.01, ["Fly|Ride"] = 131.25, ["Neon"] = 297.88, ["Neon|Fly"] = 353.56, ["Neon|Ride"] = 265.12, ["Neon|Fly|Ride"] = 393.75, ["Mega|Ride"] = 1298.09, ["Mega|Fly|Ride"] = 879.38}},
    ["rbxassetid://110544962124445"] = {name = "Cake Friend", prices = {["default"] = 45.94, ["Fly"] = 84.69, ["Ride"] = 78.66, ["Fly|Ride"] = 119.62, ["Neon"] = 170.46, ["Neon|Ride"] = 215.25, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 525.24, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 598.49}},
    ["rbxassetid://16127157068"] = {name = "Rice Cake Rabbit", prices = {["default"] = 19.77, ["Ride"] = 78.35, ["Fly|Ride"] = 115.55, ["Neon"] = 83.91, ["Neon|Ride"] = 141.96, ["Mega"] = 1050, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 628.78}},
    ["rbxassetid://7734900613"] = {name = "Halloween Evil Dachshund", prices = {["default"] = 5.7, ["Fly"] = 67.4, ["Ride"] = 22.32, ["Fly|Ride"] = 41.99, ["Neon"] = 45.94, ["Neon|Fly"] = 420, ["Neon|Ride"] = 49.88, ["Neon|Fly|Ride"] = 118.12, ["Mega"] = 422.37, ["Mega|Ride"] = 339.92, ["Mega|Fly|Ride"] = 384.92}},
    ["rbxassetid://9664282145"] = {name = "Robot", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 11, ["Fly|Ride"] = 21.97, ["Neon"] = 3.88, ["Neon|Ride"] = 41.61, ["Neon|Fly|Ride"] = 85.32, ["Mega"] = 33.76, ["Mega|Fly"] = 141.86, ["Mega|Ride"] = 83.01, ["Mega|Fly|Ride"] = 141.86}},
    ["rbxassetid://3261465791"] = {name = "Pink Egg", prices = {["default"] = 1163.33}},
    ["rbxassetid://126725051633301"] = {name = "Headless Horse", prices = {["default"] = 21.84, ["Ride"] = 59.07, ["Fly|Ride"] = 99.52, ["Neon"] = 123.63, ["Neon|Ride"] = 140.44, ["Neon|Fly|Ride"] = 127.03, ["Mega"] = 501.27, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 592.78}},
    ["rbxassetid://88554799028713"] = {name = "Sneak Weasel", prices = {["default"] = 2.1, ["Ride"] = 55.65, ["Neon"] = 2.1, ["Neon|Ride"] = 59.28, ["Neon|Fly|Ride"] = 292.58, ["Mega"] = 24.78, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 112.22}},
    ["rbxassetid://14639008203"] = {name = "English Sheepdog", prices = {["default"] = 25.65, ["Ride"] = 64.32, ["Fly|Ride"] = 282.35, ["Neon"] = 99.49, ["Neon|Fly"] = 170.63, ["Neon|Ride"] = 139.74, ["Neon|Fly|Ride"] = 450.95, ["Mega"] = 711.38, ["Mega|Ride"] = 542.07, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://133131190079833"] = {name = "Oakee", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 23.3}},
    ["rbxassetid://79856043024325"] = {name = "Chestnut Glyptodon", prices = {["default"] = 2.1, ["Neon"] = 3.94, ["Mega"] = 23, ["Mega|Ride"] = 104.81, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://12720028898"] = {name = "Hare", prices = {["default"] = 95.82, ["Ride"] = 131.25, ["Fly|Ride"] = 188.43, ["Neon"] = 525, ["Neon|Ride"] = 420, ["Neon|Fly|Ride"] = 635.08, ["Mega|Ride"] = 2301.24, ["Mega|Fly|Ride"] = 1968.74}},
    ["rbxassetid://16897788024"] = {name = "Capuchin Monkey", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 13.62, ["Fly|Ride"] = 40.24, ["Neon"] = 7.86, ["Neon|Ride"] = 42.36, ["Neon|Fly|Ride"] = 84.69, ["Mega"] = 60.31, ["Mega|Ride"] = 84.69, ["Mega|Fly|Ride"] = 211.72}},
    ["rbxassetid://121639546210522"] = {name = "Amber Butterfly", prices = {["default"] = 2.1, ["Fly"] = 21.19, ["Fly|Ride"] = 86.63, ["Neon"] = 3.92, ["Neon|Fly"] = 31.21, ["Neon|Ride"] = 28.35, ["Neon|Fly|Ride"] = 105.88, ["Mega"] = 29.75, ["Mega|Ride"] = 123.6, ["Mega|Fly|Ride"] = 167.26}},
    ["rbxassetid://79005166120532"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 31.21, ["Neon"] = 2.63, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 33.33, ["Mega"] = 22.28, ["Mega|Ride"] = 74.72}},
    ["rbxassetid://138741319376538"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Ride"] = 19.06, ["Neon"] = 6.96, ["Neon|Ride"] = 20.98, ["Neon|Fly|Ride"] = 84.69, ["Mega"] = 39.38, ["Mega|Ride"] = 93.18}},
    ["rbxassetid://133558151150234"] = {name = "Black Widow", prices = {["default"] = 19.69, ["Ride"] = 60.35, ["Fly|Ride"] = 525, ["Neon"] = 258.23, ["Neon|Ride"] = 406.88, ["Neon|Fly|Ride"] = 695.63, ["Mega"] = 1385.99, ["Mega|Ride"] = 985.5, ["Mega|Fly|Ride"] = 1443.75}},
    ["rbxassetid://122945704087152"] = {name = "Chilling Spider", prices = {["default"] = 3.03, ["Ride"] = 26.25, ["Neon"] = 18.36, ["Neon|Ride"] = 108.62, ["Neon|Fly|Ride"] = 211.72, ["Mega"] = 196.88, ["Mega|Ride"] = 261.19, ["Mega|Fly|Ride"] = 312.29}},
    ["rbxassetid://1373237029"] = {name = "Big Head Potion", prices = {["default"] = 1.74}},
    ["rbxassetid://2657668946"] = {name = "Cure All Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://1373237971"] = {name = "Grow Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4315743582"] = {name = "Honey Badger", prices = {["default"] = 334.69, ["Ride"] = 360.94, ["Fly|Ride"] = 693.16, ["Neon"] = 1312.5, ["Neon|Ride"] = 1195.14, ["Neon|Fly|Ride"] = 1331.18, ["Mega|Fly|Ride"] = 3148.69}},
    ["rbxassetid://1373208271"] = {name = "Hyperspeed Potion", prices = {["default"] = 1.74}},
    ["rbxassetid://4047157976"] = {name = "Fly Potion", prices = {["default"] = 58.54}},
    ["rbxassetid://3342628435"] = {name = "Ride Potion", prices = {["default"] = 36.09}},
    ["rbxassetid://1509389697"] = {name = "Adopt Me Boy Scooter", prices = {["default"] = 11.82}},
    ["rbxassetid://1509384540"] = {name = "Adopt Me Girl Scooter", prices = {["default"] = 10.48}},
    ["rbxassetid://1256627798"] = {name = "Adopt Me Snowboard 1", prices = {["default"] = 526.32}},
    ["rbxassetid://1256627585"] = {name = "Adopt Me Snowboard 2", prices = {["default"] = 131.25}},
    ["rbxassetid://2782643682"] = {name = "Axel", prices = {["default"] = 10.19}},
    ["rbxassetid://3009779146"] = {name = "Banana Car", prices = {["default"] = 6.17}},
    ["rbxassetid://1306904296"] = {name = "Bathtub", prices = {["default"] = 216.57}},
    ["rbxassetid://1307341557"] = {name = "Bethink Skateboard", prices = {["default"] = 10.5}},
    ["rbxassetid://908269395"] = {name = "Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://1509319125"] = {name = "Black Scooter", prices = {["default"] = 49.66}},
    ["rbxassetid://1306898658"] = {name = "Black Skateboard", prices = {["default"] = 6.77}},
    ["rbxassetid://1256625297"] = {name = "Black Snowboard", prices = {["default"] = 6.38}},
    ["rbxassetid://1266478264"] = {name = "Blue Neon Snowboard", prices = {["default"] = 234.94}},
    ["rbxassetid://4800244517"] = {name = "Blue Rider", prices = {["default"] = 2.1}},
    ["rbxassetid://1509318734"] = {name = "Blue Scooter", prices = {["default"] = 4.94}},
    ["rbxassetid://1306898360"] = {name = "Blue Skateboard", prices = {["default"] = 8.97}},
    ["rbxassetid://1256625905"] = {name = "Blue Snowboard", prices = {["default"] = 131.23}},
    ["rbxassetid://7165481985"] = {name = "Bubble Car", prices = {["default"] = 5.08}},
    ["rbxassetid://12115176522"] = {name = "Toxic Barrel", prices = {["default"] = 12.99}},
    ["rbxassetid://2657667116"] = {name = "Bunny Carriage", prices = {["default"] = 630}},
    ["rbxassetid://6475610034"] = {name = "Butterfly Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264167"] = {name = "Camper Van", prices = {["default"] = 2.1}},
    ["rbxassetid://2758237053"] = {name = "Car", prices = {["default"] = 2.1}},
    ["rbxassetid://14465252948"] = {name = "Super Jetpack", prices = {["default"] = 738.06}},
    ["rbxassetid://4754697599"] = {name = "Choo Choo Train", prices = {["default"] = 7.87}},
    ["rbxassetid://2408035766"] = {name = "Cloud", prices = {["default"] = 1285.53}},
    ["rbxassetid://5057099424"] = {name = "Clown Car", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099515"] = {name = "Clown Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2860616529"] = {name = "Convertible", prices = {["default"] = 133.88}},
    ["rbxassetid://4470750671"] = {name = "Cookie Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8203695278"] = {name = "Snowmobile", prices = {["default"] = 8.71}},
    ["rbxassetid://8243269978"] = {name = "Zamboni", prices = {["default"] = 2.1}},
    ["rbxassetid://1509385561"] = {name = "Cupcake Scooter", prices = {["default"] = 11.61}},
    ["rbxassetid://4822522305"] = {name = "Daisy Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8517689681"] = {name = "Landsailer", prices = {["default"] = 2.1}},
    ["rbxassetid://8566306089"] = {name = "Trireme", prices = {["default"] = 2.1}},
    ["rbxassetid://6504033614"] = {name = "Dino Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://1512774745"] = {name = "Doge Scooter", prices = {["default"] = 11.82}},
    ["rbxassetid://1307341942"] = {name = "Doge Skateboard", prices = {["default"] = 22.32}},
    ["rbxassetid://3486906742"] = {name = "Dogmobile", prices = {["default"] = 47.25}},
    ["rbxassetid://2880427418"] = {name = "Donut Cycle", prices = {["default"] = 13.12}},
    ["rbxassetid://3486907843"] = {name = "Donut Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2782643731"] = {name = "Douglas", prices = {["default"] = 7.86}},
    ["rbxassetid://1509391407"] = {name = "Duck Scooter", prices = {["default"] = 13.11}},
    ["rbxassetid://9291032374"] = {name = "Egg Delivery Machine", prices = {["default"] = 3.78}},
    ["rbxassetid://1509377123"] = {name = "Emoji Scooter", prices = {["default"] = 16.64}},
    ["rbxassetid://9973767611"] = {name = "Harvest Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://9973768669"] = {name = "Tractor", prices = {["default"] = 2.1}},
    ["rbxassetid://1307341332"] = {name = "Fidget Skateboard", prices = {["default"] = 21}},
    ["rbxassetid://1306904101"] = {name = "Fissy Skateboard", prices = {["default"] = 20.97}},
    ["rbxassetid://4823285384"] = {name = "Flower Wagon", prices = {["default"] = 6.57}},
    ["rbxassetid://7475653998"] = {name = "Fossil Paw Helicopter", prices = {["default"] = 2.1}},
    ["rbxassetid://9406027381"] = {name = "Starter Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://6475609765"] = {name = "Futuristic Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291832"] = {name = "Ghost Vehicle", prices = {["default"] = 1575}},
    ["rbxassetid://10905638416"] = {name = "Ancient Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760422"] = {name = "Bat Face Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://10919870588"] = {name = "Dapper Friend Carrier", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760559"] = {name = "Dirt Bike Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10967588257"] = {name = "Hot Tub Muscle Car", prices = {["default"] = 32.81}},
    ["rbxassetid://10905207734"] = {name = "Soapy Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9037078630"] = {name = "Horse And Carriage", prices = {["default"] = 300.02}},
    ["rbxassetid://10913434990"] = {name = "Unstable Triangle Car", prices = {["default"] = 3.42}},
    ["rbxassetid://8979306571"] = {name = "Wizard Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1512770654"] = {name = "Glass Scooter", prices = {["default"] = 7.87}},
    ["rbxassetid://1306903971"] = {name = "Glass Skateboard", prices = {["default"] = 6.56}},
    ["rbxassetid://1256627375"] = {name = "Glass Snowboard", prices = {["default"] = 127.03}},
    ["rbxassetid://1064481531"] = {name = "GoKart", prices = {["default"] = 144.35}},
    ["rbxassetid://1509326491"] = {name = "Gold Scooter", prices = {["default"] = 9.7}},
    ["rbxassetid://1306902802"] = {name = "Gold Skateboard", prices = {["default"] = 7.86}},
    ["rbxassetid://1265129435"] = {name = "Gold Snowboard", prices = {["default"] = 704.99}},
    ["rbxassetid://12519249137"] = {name = "Bumper Car", prices = {["default"] = 2.1}},
    ["rbxassetid://12519249424"] = {name = "Circus Ball Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265134428"] = {name = "Green Neon Snowboard", prices = {["default"] = 170.62}},
    ["rbxassetid://7839195952"] = {name = "Halloween Black Ponycycle", prices = {["default"] = 15.89}},
    ["rbxassetid://11119263404"] = {name = "Headless Horseman's Biplane", prices = {["default"] = 4.91}},
    ["rbxassetid://10920073281"] = {name = "Throwing Knife Target", prices = {["default"] = 2.1}},
    ["rbxassetid://10920073157"] = {name = "Shadow Rider", prices = {["default"] = 27.74}},
    ["rbxassetid://11125166616"] = {name = "Unicorn Zombie Ponycycle", prices = {["default"] = 6.36}},
    ["rbxassetid://2848331544"] = {name = "Heart Hoverboard", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670919"] = {name = "Horse Cycle", prices = {["default"] = 118.13}},
    ["rbxassetid://3163531592"] = {name = "Traveling House", prices = {["default"] = 19.52}},
    ["rbxassetid://4382798606"] = {name = "Hoverboard", prices = {["default"] = 8.29}},
    ["rbxassetid://6475613264"] = {name = "Hovercar", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807001"] = {name = "Human Bubble", prices = {["default"] = 1.74}},
    ["rbxassetid://4588192578"] = {name = "Ice Cream Truck", prices = {["default"] = 12.12}},
    ["rbxassetid://4470749585"] = {name = "Ice Queen Sleigh", prices = {["default"] = 2.1}},
    ["rbxassetid://1509333762"] = {name = "Ice Scooter", prices = {["default"] = 8.55}},
    ["rbxassetid://1265129203"] = {name = "Ice Snowboard", prices = {["default"] = 656.25}},
    ["rbxassetid://6504033516"] = {name = "Imagination Box", prices = {["default"] = 6.57}},
    ["rbxassetid://10619155042"] = {name = "Street Racer", prices = {["default"] = 9.17}},
    ["rbxassetid://2749267159"] = {name = "Limo", prices = {["default"] = 2.1}},
    ["rbxassetid://8665606953"] = {name = "Dragon Train", prices = {["default"] = 120.75}},
    ["rbxassetid://11758583286"] = {name = "Crescent Moon Car", prices = {["default"] = 111.77}},
    ["rbxassetid://6276452323"] = {name = "Lunar Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://7165482478"] = {name = "Magical Girl Car", prices = {["default"] = 17.05}},
    ["rbxassetid://7368045552"] = {name = "Magical Princess Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1306902978"] = {name = "Melon Skateboard", prices = {["default"] = 9.19}},
    ["rbxassetid://3009779540"] = {name = "Monocycle", prices = {["default"] = 22.95}},
    ["rbxassetid://1512742703"] = {name = "Mono-Moped", prices = {["default"] = 52.5}},
    ["rbxassetid://2758236960"] = {name = "Moped", prices = {["default"] = 11.82}},
    ["rbxassetid://2758237011"] = {name = "Motorcycle", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264226"] = {name = "Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://1509342852"] = {name = "Neon Black Scooter", prices = {["default"] = 21945.09}},
    ["rbxassetid://1306911569"] = {name = "Neon Black Skateboard", prices = {["default"] = 91.58}},
    ["rbxassetid://1509338320"] = {name = "Neon Blue Scooter", prices = {["default"] = 63.52}},
    ["rbxassetid://1306907175"] = {name = "Neon Blue Skateboard", prices = {["default"] = 26.24}},
    ["rbxassetid://1509342200"] = {name = "Neon Green Scooter", prices = {["default"] = 26.23}},
    ["rbxassetid://1306907671"] = {name = "Neon Green Skateboard", prices = {["default"] = 37.07}},
    ["rbxassetid://1509338451"] = {name = "Neon Orange Scooter", prices = {["default"] = 18.36}},
    ["rbxassetid://1306907450"] = {name = "Neon Orange Skateboard", prices = {["default"] = 28.85}},
    ["rbxassetid://1509339156"] = {name = "Neon Pink Scooter", prices = {["default"] = 55.95}},
    ["rbxassetid://1306911771"] = {name = "Neon Pink Skateboard", prices = {["default"] = 91.88}},
    ["rbxassetid://1509341495"] = {name = "Neon Red Scooter", prices = {["default"] = 22.4}},
    ["rbxassetid://1306907886"] = {name = "Neon Red Skateboard", prices = {["default"] = 52.5}},
    ["rbxassetid://1256625563"] = {name = "Orange Neon Snowboard", prices = {["default"] = 62.39}},
    ["rbxassetid://1509340494"] = {name = "Neon White Scooter", prices = {["default"] = 23.6}},
    ["rbxassetid://1309919907"] = {name = "Neon White Skateboard", prices = {["default"] = 26.25}},
    ["rbxassetid://2860616613"] = {name = "Offroader", prices = {["default"] = 2.1}},
    ["rbxassetid://1265130049"] = {name = "Pink Neon Snowboard", prices = {["default"] = 236.25}},
    ["rbxassetid://1509329807"] = {name = "Pink Scooter", prices = {["default"] = 4.87}},
    ["rbxassetid://1306898507"] = {name = "Pink Skateboard", prices = {["default"] = 6.76}},
    ["rbxassetid://4361545125"] = {name = "Pizza Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://7368040075"] = {name = "Plant Powered Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9837424665"] = {name = "Rainbow Trail Magic Carpet", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601262"] = {name = "Prince Carriage", prices = {["default"] = 6.55}},
    ["rbxassetid://2854601314"] = {name = "Princess Carriage", prices = {["default"] = 20.67}},
    ["rbxassetid://4115248893"] = {name = "Pumpkin Carriage", prices = {["default"] = 56.99}},
    ["rbxassetid://7475654312"] = {name = "Racing Monoplane", prices = {["default"] = 2.1}},
    ["rbxassetid://10967874847"] = {name = "Galleon", prices = {["default"] = 2.1}},
    ["rbxassetid://10967808228"] = {name = "Old Sail Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992442"] = {name = "RGB Monster Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992324"] = {name = "RGB UFO", prices = {["default"] = 2.1}},
    ["rbxassetid://5882026006"] = {name = "Ribcage Carriage", prices = {["default"] = 3.94}},
    ["rbxassetid://1265128894"] = {name = "Roblox Snowboard", prices = {["default"] = 706.13}},
    ["rbxassetid://4797807111"] = {name = "Rocket Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://7368052482"] = {name = "Rocket Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://1257419042"] = {name = "Rocket Sled", prices = {["default"] = 1386.02}},
    ["rbxassetid://4564588042"] = {name = "Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601162"] = {name = "Royal Carriage", prices = {["default"] = 9.18}},
    ["rbxassetid://13741294258"] = {name = "Giant Cheetah Mount", prices = {["default"] = 535.45}},
    ["rbxassetid://4470749525"] = {name = "Santa's Sleigh", prices = {["default"] = 24.35}},
    ["rbxassetid://4470749209"] = {name = "Sled", prices = {["default"] = 2.1}},
    ["rbxassetid://9342853829"] = {name = "Snow Plow", prices = {["default"] = 2.1}},
    ["rbxassetid://9343367876"] = {name = "Tundra Exploration Machine", prices = {["default"] = 2.1}},
    ["rbxassetid://1265142495"] = {name = "Snow Snowboard", prices = {["default"] = 183.75}},
    ["rbxassetid://7165482648"] = {name = "Speedboat", prices = {["default"] = 2.1}},
    ["rbxassetid://12719600101"] = {name = "Daisymobile", prices = {["default"] = 29.3}},
    ["rbxassetid://12792507038"] = {name = "Flower Truck", prices = {["default"] = 231.02}},
    ["rbxassetid://12996592162"] = {name = "Lavender Teapot Carriage", prices = {["default"] = 19.4}},
    ["rbxassetid://12917527253"] = {name = "Rabbit Helicopter", prices = {["default"] = 31.32}},
    ["rbxassetid://12996592079"] = {name = "Rose Petal Carriage", prices = {["default"] = 82.63}},
    ["rbxassetid://12996592010"] = {name = "Royal Crown Carriage", prices = {["default"] = 20.76}},
    ["rbxassetid://6504033423"] = {name = "Squirrel Car", prices = {["default"] = 2.1}},
    ["rbxassetid://6798176757"] = {name = "Standard Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://6797010981"] = {name = "Standard Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10224002323"] = {name = "Emperor's Chariot", prices = {["default"] = 10.6}},
    ["rbxassetid://10202931873"] = {name = "Orchid Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://10202932215"] = {name = "Hovercraft", prices = {["default"] = 2.1}},
    ["rbxassetid://10224209770"] = {name = "Planetary Core Car", prices = {["default"] = 2.1}},
    ["rbxassetid://10203332627"] = {name = "Medieval Wagon", prices = {["default"] = 2.1}},
    ["rbxassetid://13607580379"] = {name = "Beach Buggy", prices = {["default"] = 6.38}},
    ["rbxassetid://13683681091"] = {name = "Beachgoer", prices = {["default"] = 4.99}},
    ["rbxassetid://3579315827"] = {name = "Surfboard", prices = {["default"] = 2.1}},
    ["rbxassetid://3186425945"] = {name = "SUV", prices = {["default"] = 3.93}},
    ["rbxassetid://1614139188"] = {name = "Multi-Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8727492188"] = {name = "Black Cab", prices = {["default"] = 3.94}},
    ["rbxassetid://8727477150"] = {name = "Yellow Taxi Cab", prices = {["default"] = 5.1}},
    ["rbxassetid://2783002443"] = {name = "Tiffany", prices = {["default"] = 18.98}},
    ["rbxassetid://3206264796"] = {name = "Tiny Convertible", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671636"] = {name = "Unicorn Cycle", prices = {["default"] = 157.5}},
    ["rbxassetid://3142180107"] = {name = "Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231299"] = {name = "Bicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506670"] = {name = "Family Car", prices = {["default"] = 2.1}},
    ["rbxassetid://8925104785"] = {name = "Gyrocopter", prices = {["default"] = 31.17}},
    ["rbxassetid://8859231666"] = {name = "Classic Helicopter", prices = {["default"] = 2.1}},
    ["rbxassetid://8860682054"] = {name = "Classic Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231811"] = {name = "Motorbike", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506795"] = {name = "Off-Road Car", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506884"] = {name = "Open Top Speeder", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231943"] = {name = "Classic Airplane", prices = {["default"] = 2.1}},
    ["rbxassetid://9108507006"] = {name = "Sports Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8859232022"] = {name = "Tandem Bicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265135075"] = {name = "White Neon Snowboard", prices = {["default"] = 1048.69}},
    ["rbxassetid://1509328859"] = {name = "White Scooter", prices = {["default"] = 10.5}},
    ["rbxassetid://1306898856"] = {name = "White Skateboard", prices = {["default"] = 7.45}},
    ["rbxassetid://1256624956"] = {name = "White Snowboard", prices = {["default"] = 7.65}},
    ["rbxassetid://7165482807"] = {name = "Wing Trunk Car", prices = {["default"] = 8.91}},
    ["rbxassetid://8080952782"] = {name = "Festive Deliveries Present Truck", prices = {["default"] = 78.75}},
    ["rbxassetid://8190703270"] = {name = "Festive Deliveries Sleigh", prices = {["default"] = 10.18}},
    ["rbxassetid://7975097837"] = {name = "Festive Ice Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://8190703329"] = {name = "Toy Rescue Helicopter", prices = {["default"] = 7.64}},
    ["rbxassetid://11697121962"] = {name = "Candy Snowmobile", prices = {["default"] = 8.8}},
    ["rbxassetid://11574949668"] = {name = "Giant Snowball", prices = {["default"] = 21.96}},
    ["rbxassetid://11764928443"] = {name = "Gingerbread Sleigh", prices = {["default"] = 91.88}},
    ["rbxassetid://11706055135"] = {name = "Husky Sled", prices = {["default"] = 26.23}},
    ["rbxassetid://11466900358"] = {name = "Icebreaker Ship", prices = {["default"] = 2.1}},
    ["rbxassetid://11768005537"] = {name = "Ice Plane", prices = {["default"] = 10.47}},
    ["rbxassetid://11706157454"] = {name = "Snowblower Toboggan", prices = {["default"] = 5.91}},
    ["rbxassetid://11582939967"] = {name = "Strawberry Shortcake Skates", prices = {["default"] = 5.86}},
    ["rbxassetid://11582928541"] = {name = "Strawberry Shortcake Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807321"] = {name = "Witch's Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1509321524"] = {name = "Wood Scooter", prices = {["default"] = 6.22}},
    ["rbxassetid://1306899055"] = {name = "Wood Skateboard", prices = {["default"] = 6.57}},
    ["rbxassetid://4361544852"] = {name = "Airplane Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4797806115"] = {name = "Angelic Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671618"] = {name = "Anna Rattle", prices = {["default"] = 3.42}},
    ["rbxassetid://4712355837"] = {name = "Astro Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4115251996"] = {name = "Axe Rattle", prices = {["default"] = 6.56}},
    ["rbxassetid://2657667102"] = {name = "Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779116"] = {name = "Balloons", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779170"] = {name = "Banana Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779233"] = {name = "Banana Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248143"] = {name = "Banjo", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749845"] = {name = "Bauble Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468615"] = {name = "Briefcase Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907018"] = {name = "Bubblegum Machine Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046064"] = {name = "Bunny Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749083"] = {name = "Candle", prices = {["default"] = 2.1}},
    ["rbxassetid://6710107927"] = {name = "Candy Cannon", prices = {["default"] = 4987.5}},
    ["rbxassetid://3082046250"] = {name = "Carrot Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035756"] = {name = "Cat Plush", prices = {["default"] = 18.25}},
    ["rbxassetid://3009779289"] = {name = "Caticorn Rattle", prices = {["default"] = 2.61}},
    ["rbxassetid://3082047003"] = {name = "Chick Plush", prices = {["default"] = 3.91}},
    ["rbxassetid://3082046215"] = {name = "Chocolate Bunny Balloon", prices = {["default"] = 4.25}},
    ["rbxassetid://1257271764"] = {name = "Christmas Cat Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://1257273388"] = {name = "Christmas Doge Rattle", prices = {["default"] = 31.5}},
    ["rbxassetid://4470749153"] = {name = "Cookie Dough Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://10979219546"] = {name = "Cotton Candy Stand", prices = {["default"] = 4.72}},
    ["rbxassetid://4115248463"] = {name = "Creepy Balloon", prices = {["default"] = 3.39}},
    ["rbxassetid://2408035767"] = {name = "Croc Plush", prices = {["default"] = 3.1}},
    ["rbxassetid://4115248599"] = {name = "Crossbow Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468734"] = {name = "Cymbal Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://4822522594"] = {name = "Dandelion Propeller", prices = {["default"] = 2.45}},
    ["rbxassetid://4797806584"] = {name = "Didgeridoo", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779323"] = {name = "Donut Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3454109877"] = {name = "Donut Throw Toy", prices = {["default"] = 52.26}},
    ["rbxassetid://3486907555"] = {name = "Dragon Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779349"] = {name = "Duck Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046102"] = {name = "Easter Bunny Plush", prices = {["default"] = 6.98}},
    ["rbxassetid://1555803323"] = {name = "Egg Rattle", prices = {["default"] = 3.93}},
    ["rbxassetid://2408051109"] = {name = "Elephant Plush", prices = {["default"] = 6.57}},
    ["rbxassetid://4470750254"] = {name = "Elf Plush", prices = {["default"] = 3.93}},
    ["rbxassetid://2657668953"] = {name = "Elf Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://5882028408"] = {name = "Eyeball Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035763"] = {name = "Fancy Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052395"] = {name = "Fancy Umbrella", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779377"] = {name = "Flower Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291815"] = {name = "Flying Broomstick", prices = {["default"] = 4466.41}},
    ["rbxassetid://3454109803"] = {name = "Football Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://7368042855"] = {name = "Galaxy Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749638"] = {name = "Gift Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://1310513344"] = {name = "Glider", prices = {["default"] = 22.32}},
    ["rbxassetid://6936627177"] = {name = "Golden Maned Unicorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3142180004"] = {name = "Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907282"] = {name = "Griffin Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://1419098937"] = {name = "Heart Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://1419099271"] = {name = "Heart Plushie", prices = {["default"] = 8.48}},
    ["rbxassetid://2848331436"] = {name = "Heart Rattle", prices = {["default"] = 53.21}},
    ["rbxassetid://2657670910"] = {name = "Horse Plush", prices = {["default"] = 3.94}},
    ["rbxassetid://3818347838"] = {name = "Hotdog Stand", prices = {["default"] = 4.72}},
    ["rbxassetid://1555807694"] = {name = "Hugging Egg", prices = {["default"] = 91.87}},
    ["rbxassetid://4470749277"] = {name = "Ice Club Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779419"] = {name = "Ice Cream Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4361546643"] = {name = "Ice Cream Rattle", prices = {["default"] = 1.74}},
    ["rbxassetid://4470749342"] = {name = "Ice Pick Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052390"] = {name = "Inflatable Sword", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051119"] = {name = "Jackhammer", prices = {["default"] = 2.1}},
    ["rbxassetid://3486908136"] = {name = "Kangaroo Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4822522509"] = {name = "Lavender Bundle", prices = {["default"] = 2.1}},
    ["rbxassetid://3523677453"] = {name = "Lemonade Stand", prices = {["default"] = 7.88}},
    ["rbxassetid://6475613071"] = {name = "Lime Slice Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051107"] = {name = "Llama Plush", prices = {["default"] = 6.6}},
    ["rbxassetid://4661940658"] = {name = "Magic House Door", prices = {["default"] = 17.83}},
    ["rbxassetid://3009779472"] = {name = "Marsh Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779496"] = {name = "Marsh Plush", prices = {["default"] = 2.41}},
    ["rbxassetid://5057099190"] = {name = "Monkey Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099046"] = {name = "Monkey Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779607"] = {name = "Octopus Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749788"] = {name = "Ornament Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670921"] = {name = "Phoenix Plush", prices = {["default"] = 7.88}},
    ["rbxassetid://7368034465"] = {name = "Pink Cat Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544972"] = {name = "Plunger Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051114"] = {name = "Puppy Plush", prices = {["default"] = 4.76}},
    ["rbxassetid://3082046011"] = {name = "Rabbit Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055079"] = {name = "Rainbow Wand", prices = {["default"] = 4.55}},
    ["rbxassetid://4470749750"] = {name = "Reindeer Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779583"] = {name = "Rocket Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749474"] = {name = "Santa Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750189"] = {name = "Santa Rattle", prices = {["default"] = 4.13}},
    ["rbxassetid://5061468835"] = {name = "Scroll Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://6475612857"] = {name = "Shuttle Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749413"] = {name = "Sleigh Bells Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://6059308940"] = {name = "Snowball Launcher", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671626"] = {name = "Snowman Plush", prices = {["default"] = 3.93}},
    ["rbxassetid://4470749691"] = {name = "Snowman Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052387"] = {name = "Squid Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://5061468930"] = {name = "Staff Ingredient", prices = {["default"] = 24.28}},
    ["rbxassetid://6768659222"] = {name = "Standard Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055085"] = {name = "Starpower Wand", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779638"] = {name = "Telescope Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4710374217"] = {name = "Tennis Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4464390422"] = {name = "Turkey Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://3977264097"] = {name = "Unicorn Leash", prices = {["default"] = 8.85}},
    ["rbxassetid://3570154347"] = {name = "Unicorn Plush", prices = {["default"] = 91.7}},
    ["rbxassetid://2408055086"] = {name = "Wooden Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4155284126"] = {name = "Zombie Buffalo Plush", prices = {["default"] = 15.73}},
    ["rbxassetid://4880426741"] = {name = "Adventurer's Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426585"] = {name = "Adventurer's Sword", prices = {["default"] = 3.3}},
    ["rbxassetid://5726048254"] = {name = "Amber Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973461"] = {name = "Angel Wings", prices = {["default"] = 918.75}},
    ["rbxassetid://6380734633"] = {name = "Antenna", prices = {["default"] = 2.1}},
    ["rbxassetid://4849972567"] = {name = "Aviators", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973554"] = {name = "Bat Wings", prices = {["default"] = 11.82}},
    ["rbxassetid://6380843886"] = {name = "Bee Hive", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734557"] = {name = "Bee Wings", prices = {["default"] = 3.91}},
    ["rbxassetid://4849973352"] = {name = "Beret", prices = {["default"] = 2.1}},
    ["rbxassetid://5881347869"] = {name = "Bewitched Hat", prices = {["default"] = 4.31}},
    ["rbxassetid://5415514537"] = {name = "Black 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415514707"] = {name = "Black Boots", prices = {["default"] = 18.8}},
    ["rbxassetid://5415514845"] = {name = "Black Cozy Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515017"] = {name = "Black Designer Backpack", prices = {["default"] = 8.49}},
    ["rbxassetid://4849975075"] = {name = "Black Fedora", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515284"] = {name = "Black Hightops", prices = {["default"] = 5.12}},
    ["rbxassetid://5415515507"] = {name = "Black Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426690"] = {name = "Black Scarf", prices = {["default"] = 2.61}},
    ["rbxassetid://5415515653"] = {name = "Black Sneakers", prices = {["default"] = 3.59}},
    ["rbxassetid://5444594385"] = {name = "Blue Butterfly Wings", prices = {["default"] = 32.82}},
    ["rbxassetid://4849980085"] = {name = "Blue Cat Ear Headphones", prices = {["default"] = 13.01}},
    ["rbxassetid://5415515800"] = {name = "Blue Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048365"] = {name = "Bone Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426624"] = {name = "Briefcase", prices = {["default"] = 2.1}},
    ["rbxassetid://6706595341"] = {name = "Bunny Ear Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975457"] = {name = "Buttoned Ushanka", prices = {["default"] = 4.87}},
    ["rbxassetid://4849978837"] = {name = "Buzz Off! Skateboard", prices = {["default"] = 2.61}},
    ["rbxassetid://5415516304"] = {name = "Cassette", prices = {["default"] = 15.63}},
    ["rbxassetid://4849975557"] = {name = "Chef Hat", prices = {["default"] = 10.5}},
    ["rbxassetid://6380734302"] = {name = "Cherry Earrings", prices = {["default"] = 6.36}},
    ["rbxassetid://6706591422"] = {name = "Chick Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://6706592723"] = {name = "Chick Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975633"] = {name = "Chicken Hat", prices = {["default"] = 10.19}},
    ["rbxassetid://4849972658"] = {name = "Clout Goggles", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975702"] = {name = "Conductor Hat", prices = {["default"] = 5.18}},
    ["rbxassetid://4936545219"] = {name = "Cutlass", prices = {["default"] = 6.65}},
    ["rbxassetid://4849972740"] = {name = "Cyborg Shades", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037745"] = {name = "Daisy Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7601648534"] = {name = "Eco Blue Reusable Bottle Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542826699"] = {name = "Eco Blue Solar Panel Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810947"] = {name = "Eco Brown Branch Headphones", prices = {["default"] = 6.56}},
    ["rbxassetid://7542815049"] = {name = "Eco Brown Hiking Backpack", prices = {["default"] = 116.9}},
    ["rbxassetid://7542816175"] = {name = "Eco Green Leaf Afro", prices = {["default"] = 2.1}},
    ["rbxassetid://7542816369"] = {name = "Eco Green Leaf Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810810"] = {name = "Eco Orange Leaf Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542820583"] = {name = "Eco Orange Maple Cape", prices = {["default"] = 4.56}},
    ["rbxassetid://7542810709"] = {name = "Eco Orange Maple Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542817978"] = {name = "Eco Orange Maple Leaf Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://7542823324"] = {name = "Eco Orange Pumpkin Eyepatch", prices = {["default"] = 2.1}},
    ["rbxassetid://7542824283"] = {name = "Eco Orange Pumpkin Pie Wings", prices = {["default"] = 36.99}},
    ["rbxassetid://7542813412"] = {name = "Eco Red Cranberry Branch Wings", prices = {["default"] = 6.36}},
    ["rbxassetid://7542821672"] = {name = "Eco Red Mushroom Hood", prices = {["default"] = 3.29}},
    ["rbxassetid://6706593596"] = {name = "Egg Barrette", prices = {["default"] = 2.1}},
    ["rbxassetid://6706594347"] = {name = "Egg Glasses", prices = {["default"] = 3.92}},
    ["rbxassetid://4850383048"] = {name = "Elf Hat", prices = {["default"] = 77.44}},
    ["rbxassetid://4849976006"] = {name = "Explorer Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495463"] = {name = "Eyepatch", prices = {["default"] = 3.35}},
    ["rbxassetid://6060998776"] = {name = "Festive Tree Hat", prices = {["default"] = 3.03}},
    ["rbxassetid://4853278462"] = {name = "Firey Aura", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979365"] = {name = "First Aid Bag", prices = {["default"] = 2.77}},
    ["rbxassetid://4849976218"] = {name = "Flamenco Hat", prices = {["default"] = 2.63}},
    ["rbxassetid://6437127230"] = {name = "Flower Collar", prices = {["default"] = 5.03}},
    ["rbxassetid://6380734218"] = {name = "Flower Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://5415517076"] = {name = "Flowery Hair Bow", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048455"] = {name = "Forgotten Flower", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734014"] = {name = "Froggy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://6060998635"] = {name = "Fur Boots", prices = {["default"] = 11.32}},
    ["rbxassetid://5415517473"] = {name = "Gold Chain", prices = {["default"] = 86.51}},
    ["rbxassetid://5415517604"] = {name = "Gold Circle Glasses", prices = {["default"] = 3.34}},
    ["rbxassetid://5415517745"] = {name = "Gold Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979471"] = {name = "Golden Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730894"] = {name = "Goth Shoes", prices = {["default"] = 91.8}},
    ["rbxassetid://4849976420"] = {name = "Green Lotus", prices = {["default"] = 2.1}},
    ["rbxassetid://7368039312"] = {name = "Growing Flower Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4489907389"] = {name = "Halo", prices = {["default"] = 1050}},
    ["rbxassetid://5444594659"] = {name = "Handheld", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976512"] = {name = "Head Chef", prices = {["default"] = 181.13}},
    ["rbxassetid://5067924536"] = {name = "Head Tie", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037642"] = {name = "Headband", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979572"] = {name = "Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521592"] = {name = "Hoop Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991420"] = {name = "Ice Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991330"] = {name = "Ice Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991245"] = {name = "Ice Wings", prices = {["default"] = 2.3}},
    ["rbxassetid://4849973617"] = {name = "Jade Moth Wings", prices = {["default"] = 19.69}},
    ["rbxassetid://4849979214"] = {name = "Jeff's Nametag", prices = {["default"] = 35.32}},
    ["rbxassetid://5415517859"] = {name = "Jetpack", prices = {["default"] = 3.93}},
    ["rbxassetid://5067924626"] = {name = "Kitsune Mask", prices = {["default"] = 2.35}},
    ["rbxassetid://4849973992"] = {name = "Lavender Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730271"] = {name = "Leprechaun Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278902"] = {name = "Luggage", prices = {["default"] = 2.1}},
    ["rbxassetid://5067924890"] = {name = "Monkey King Crown", prices = {["default"] = 23.61}},
    ["rbxassetid://4849977086"] = {name = "Monocle", prices = {["default"] = 4.97}},
    ["rbxassetid://4849979887"] = {name = "Moon Tome", prices = {["default"] = 3.87}},
    ["rbxassetid://4849976759"] = {name = "Morion", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048545"] = {name = "Nautilus Shell Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976912"] = {name = "Ninja Headband", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037449"] = {name = "Orange Backpack", prices = {["default"] = 3.93}},
    ["rbxassetid://6380727237"] = {name = "Orange Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977244"] = {name = "Party Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://5415523249"] = {name = "Pearl Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727177"] = {name = "Picnic Basket", prices = {["default"] = 2.63}},
    ["rbxassetid://5415518324"] = {name = "Pink 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518474"] = {name = "Pink Boots", prices = {["default"] = 6.02}},
    ["rbxassetid://5444594884"] = {name = "Pink Butterfly Wings", prices = {["default"] = 3.34}},
    ["rbxassetid://4849979637"] = {name = "Pink Cat Ear Headphones", prices = {["default"] = 45.54}},
    ["rbxassetid://5415518613"] = {name = "Pink Designer Backpack", prices = {["default"] = 3.94}},
    ["rbxassetid://4849972826"] = {name = "Pink Heart Glasses", prices = {["default"] = 55.04}},
    ["rbxassetid://5457768184"] = {name = "Pink Hightops", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518811"] = {name = "Pink Instant Camera", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977427"] = {name = "Pink Lotus", prices = {["default"] = 2.1}},
    ["rbxassetid://5415520296"] = {name = "Pink Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977514"] = {name = "Pirate Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://5444711861"] = {name = "Platinum Tiara", prices = {["default"] = 8.8}},
    ["rbxassetid://4849977607"] = {name = "Propeller Hat", prices = {["default"] = 91.55}},
    ["rbxassetid://4849972928"] = {name = "Purple Heart Glasses", prices = {["default"] = 2.63}},
    ["rbxassetid://6380727007"] = {name = "Purple Masquerade Mask", prices = {["default"] = 3.94}},
    ["rbxassetid://4849977695"] = {name = "Purple Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037362"] = {name = "Rain Boots", prices = {["default"] = 52.5}},
    ["rbxassetid://5415520831"] = {name = "Rain Hat", prices = {["default"] = 2.63}},
    ["rbxassetid://7498079214"] = {name = "RB Battles Trophy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977830"] = {name = "Red Beanie", prices = {["default"] = 2.1}},
    ["rbxassetid://6380847814"] = {name = "Red Masquerade Mask", prices = {["default"] = 4.29}},
    ["rbxassetid://5415520972"] = {name = "Red Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521183"] = {name = "Red Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973276"] = {name = "Reindeer Antlers", prices = {["default"] = 11.82}},
    ["rbxassetid://4933495361"] = {name = "Respectful Mustache", prices = {["default"] = 45.35}},
    ["rbxassetid://8151013513"] = {name = "RGB Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978102"] = {name = "Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495425"] = {name = "Ruff", prices = {["default"] = 12.8}},
    ["rbxassetid://4849978200"] = {name = "Sailor Cap", prices = {["default"] = 50.8}},
    ["rbxassetid://4850382817"] = {name = "Santa Hat", prices = {["default"] = 345.19}},
    ["rbxassetid://5881348094"] = {name = "Scythe", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278537"] = {name = "Shadow Aura", prices = {["default"] = 31.85}},
    ["rbxassetid://4849980009"] = {name = "Shadow Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973681"] = {name = "Shadow Wings", prices = {["default"] = 121.12}},
    ["rbxassetid://4849972466"] = {name = "Shark Fin", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973100"] = {name = "Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521379"] = {name = "Silver Chain", prices = {["default"] = 7.6}},
    ["rbxassetid://4849974099"] = {name = "Skeleton Shell", prices = {["default"] = 2.63}},
    ["rbxassetid://4849974434"] = {name = "Spike Collar", prices = {["default"] = 14.43}},
    ["rbxassetid://6380723429"] = {name = "Strawberry Hat", prices = {["default"] = 85.32}},
    ["rbxassetid://4849975162"] = {name = "Sun Tome", prices = {["default"] = 31.5}},
    ["rbxassetid://4849976090"] = {name = "Sushi Skateboard", prices = {["default"] = 21.92}},
    ["rbxassetid://4849976985"] = {name = "Turtle Shell", prices = {["default"] = 2.63}},
    ["rbxassetid://4849978035"] = {name = "Watermelon Backpack", prices = {["default"] = 6.12}},
    ["rbxassetid://5415522308"] = {name = "White Designer Backpack", prices = {["default"] = 5.2}},
    ["rbxassetid://5415522533"] = {name = "White Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979019"] = {name = "Windup Key", prices = {["default"] = 11.81}},
    ["rbxassetid://4849977314"] = {name = "Witch Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978608"] = {name = "Wizard Hat", prices = {["default"] = 4.72}},
    ["rbxassetid://5415522859"] = {name = "Yellow Designer Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://5415522973"] = {name = "Yellow Instant Camera", prices = {["default"] = 17.07}},
    ["rbxassetid://5415523115"] = {name = "Yellow Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277758"] = {name = "Airplane Stroller", prices = {["default"] = 23.13}},
    ["rbxassetid://2657667120"] = {name = "Baby Basket Stroller", prices = {["default"] = 1058.53}},
    ["rbxassetid://2761277454"] = {name = "Balloon Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779202"] = {name = "Banana Stroller", prices = {["default"] = 2.63}},
    ["rbxassetid://3082046286"] = {name = "Bunny Stroller", prices = {["default"] = 36.75}},
    ["rbxassetid://3009779260"] = {name = "Cannon Stroller", prices = {["default"] = 5.25}},
    ["rbxassetid://3269748269"] = {name = "Car Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6475616233"] = {name = "Catapult Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248341"] = {name = "Cauldron Stroller", prices = {["default"] = 4.86}},
    ["rbxassetid://2408051111"] = {name = "Cradle Stroller", prices = {["default"] = 39.38}},
    ["rbxassetid://4361544460"] = {name = "Crate Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3486905775"] = {name = "Dog House Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1408016951"] = {name = "Double Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1406692267"] = {name = "Droplet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277656"] = {name = "Duck Stroller", prices = {["default"] = 31.39}},
    ["rbxassetid://3082046174"] = {name = "Easter Egg Stroller", prices = {["default"] = 15.74}},
    ["rbxassetid://2761277703"] = {name = "Egg Stroller", prices = {["default"] = 2117.05}},
    ["rbxassetid://4822522123"] = {name = "Flower Stroller", prices = {["default"] = 5.71}},
    ["rbxassetid://3009779395"] = {name = "French Fries Stroller", prices = {["default"] = 7.88}},
    ["rbxassetid://3082046130"] = {name = "Half Egg Stroller", prices = {["default"] = 19.08}},
    ["rbxassetid://3486906113"] = {name = "Hatched Egg Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2848462165"] = {name = "Heart Stroller", prices = {["default"] = 229.69}},
    ["rbxassetid://6475613319"] = {name = "High Heel Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6967530077"] = {name = "Hover Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670917"] = {name = "Ice Cream Stroller", prices = {["default"] = 15.73}},
    ["rbxassetid://3486906383"] = {name = "Kangaroo Stroller", prices = {["default"] = 7.28}},
    ["rbxassetid://7368046225"] = {name = "Lunar Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936630605"] = {name = "Magic Carpet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936629525"] = {name = "Magic Moon Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6309085791"] = {name = "Palanquin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936631399"] = {name = "Pelican Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670918"] = {name = "Pizza Stroller", prices = {["default"] = 11.81}},
    ["rbxassetid://3009779443"] = {name = "Popsicle Stroller", prices = {["default"] = 6.57}},
    ["rbxassetid://6936628317"] = {name = "Princess Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://5882036757"] = {name = "Pumpkin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052388"] = {name = "Quad Stroller", prices = {["default"] = 222.99}},
    ["rbxassetid://2408035750"] = {name = "Race Car Stroller", prices = {["default"] = 72.19}},
    ["rbxassetid://6710108407"] = {name = "Rainbow Stroller", prices = {["default"] = 59.07}},
    ["rbxassetid://4470748252"] = {name = "Reindeer Stroller", prices = {["default"] = 7.44}},
    ["rbxassetid://8526099597"] = {name = "RGB Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2981204560"] = {name = "Rocket Ship Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://13986982302"] = {name = "Shopping Cart Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936628967"] = {name = "Teacup Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2982964426"] = {name = "Throne Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671637"] = {name = "Trike Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544584"] = {name = "Triple Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277803"] = {name = "Unicorn Stroller", prices = {["default"] = 93.19}},
    ["rbxassetid://2466291803"] = {name = "Vampire Stroller", prices = {["default"] = 106.32}},
    ["rbxassetid://3066606234"] = {name = "Wheelbarrow Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://113061955717247"] = {name = "Admin Abuse Box", prices = {["default"] = 2.1}},
    ["rbxassetid://5888839551"] = {name = "Bat Box", prices = {["default"] = 52.49}},
    ["rbxassetid://4510471983"] = {name = "Golden Gift", prices = {["default"] = 787.5}},
    ["rbxassetid://5057100696"] = {name = "Monkey Box", prices = {["default"] = 118.02}},
    ["rbxassetid://6240246974"] = {name = "Ox Box", prices = {["default"] = 9.19}},
    ["rbxassetid://5067925110"] = {name = "Premium Monkey Box", prices = {["default"] = 1386.02}},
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