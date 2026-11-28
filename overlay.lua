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
    ["rbxassetid://137637490639925"] = {name = "Royal Mistletroll", prices = {["default"] = 813.75, ["Fly"] = 1115.12, ["Ride"] = 1017.92, ["Fly|Ride"] = 976.12, ["Neon"] = 6467.01, ["Neon|Ride"] = 3066.28, ["Neon|Fly|Ride"] = 3079.92, ["Mega|Fly|Ride"] = 26250}},
    ["rbxassetid://140355753768438"] = {name = "Moonbeam Peacock", prices = {["default"] = 350.86, ["Fly"] = 554.32, ["Ride"] = 451.49, ["Fly|Ride"] = 459.38, ["Neon"] = 2787.25, ["Neon|Fly|Ride"] = 2361.19, ["Mega|Fly|Ride"] = 7942.61}},
    ["rbxassetid://18117855573"] = {name = "Balloon Unicorn", prices = {["default"] = 4987.5, ["Ride"] = 5250, ["Fly|Ride"] = 4961.25, ["Neon"] = 25778.99, ["Neon|Fly|Ride"] = 24636.96, ["Mega|Fly|Ride"] = 72369.14}},
    ["rbxassetid://75782719698946"] = {name = "Red Dutch Guinea Pig", prices = {["default"] = 132.99, ["Fly"] = 202.74, ["Ride"] = 187.22, ["Fly|Ride"] = 525, ["Neon"] = 939.54, ["Neon|Ride"] = 721.88, ["Neon|Fly|Ride"] = 1185.14, ["Mega|Fly|Ride"] = 6159.83}},
    ["rbxassetid://5067924142"] = {name = "Albino Monkey", prices = {["default"] = 477.75, ["Ride"] = 446.15, ["Fly|Ride"] = 459.38, ["Neon|Ride"] = 1713.95, ["Neon|Fly|Ride"] = 1470, ["Mega|Fly|Ride"] = 5906.25}},
    ["rbxassetid://108312620331321"] = {name = "Villain Gibbon", prices = {["default"] = 9.06, ["Ride"] = 43.63, ["Fly|Ride"] = 103.69, ["Neon"] = 21.36, ["Neon|Ride"] = 77.35, ["Neon|Fly|Ride"] = 209.03, ["Mega"] = 265.47, ["Mega|Ride"] = 265.47, ["Mega|Fly|Ride"] = 409.5}},
    ["rbxassetid://17255958862"] = {name = "Alicorn", prices = {["default"] = 3.94, ["Fly"] = 26.22, ["Ride"] = 20.9, ["Fly|Ride"] = 45.94, ["Neon"] = 23.09, ["Neon|Fly"] = 50.12, ["Neon|Ride"] = 36.75, ["Neon|Fly|Ride"] = 73.5, ["Mega"] = 160.96, ["Mega|Fly"] = 291.38, ["Mega|Ride"] = 144.24, ["Mega|Fly|Ride"] = 231.92}},
    ["rbxassetid://90170598608675"] = {name = "Moonbeam Butterfly", prices = {["default"] = 125.43, ["Fly"] = 656.25, ["Ride"] = 127.04, ["Fly|Ride"] = 154.76, ["Neon"] = 506.45, ["Neon|Ride"] = 639.6, ["Neon|Fly|Ride"] = 668.66, ["Mega|Ride"] = 1881.16, ["Mega|Fly|Ride"] = 1504.93}},
    ["rbxassetid://7126722445"] = {name = "Goldhorn", prices = {["default"] = 22.32, ["Fly"] = 62.35, ["Ride"] = 36.75, ["Fly|Ride"] = 86.52, ["Neon"] = 210.77, ["Neon|Ride"] = 163.79, ["Neon|Fly|Ride"] = 213.21, ["Mega"] = 2100, ["Mega|Ride"] = 2730, ["Mega|Fly|Ride"] = 834}},
    ["rbxassetid://13186021971"] = {name = "Cuddly Candle", prices = {["default"] = 18.38, ["Fly"] = 27.19, ["Ride"] = 28.88, ["Fly|Ride"] = 76.13, ["Neon"] = 131.66, ["Neon|Ride"] = 101.07, ["Neon|Fly|Ride"] = 167.23, ["Mega|Ride"] = 765.01, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://14146196672"] = {name = "Gargoyle", prices = {["default"] = 50.17, ["Fly"] = 397.15, ["Ride"] = 53.82, ["Fly|Ride"] = 103.48, ["Neon|Ride"] = 248.74, ["Neon|Fly|Ride"] = 237.25, ["Mega|Ride"] = 1032.55, ["Mega|Fly|Ride"] = 962.07}},
    ["rbxassetid://129762233626342"] = {name = "Royal Moon Egg", prices = {["default"] = 55.13}},
    ["rbxassetid://89693546199400"] = {name = "Cupid Dragon", prices = {["default"] = 397.09, ["Ride"] = 262.5, ["Fly|Ride"] = 393.75, ["Neon"] = 1260.57, ["Neon|Ride"] = 985.69, ["Neon|Fly|Ride"] = 1115.63, ["Mega|Fly|Ride"] = 4009.69}},
    ["rbxassetid://8665606875"] = {name = "Dancing Dragon", prices = {["default"] = 112.88, ["Fly"] = 131.66, ["Ride"] = 118.13, ["Fly|Ride"] = 144.35, ["Neon"] = 1394.15, ["Neon|Fly|Ride"] = 558.09, ["Mega|Fly|Ride"] = 1653.75}},
    ["rbxassetid://110411427278536"] = {name = "Huntsman Robin", prices = {["default"] = 2.1, ["Ride"] = 78.75, ["Fly|Ride"] = 90.93, ["Neon"] = 18.38, ["Neon|Ride"] = 67.02, ["Neon|Fly|Ride"] = 79.44, ["Mega"] = 140.05, ["Mega|Ride"] = 168.13, ["Mega|Fly|Ride"] = 349.13}},
    ["rbxassetid://10925517718"] = {name = "Lava Dragon", prices = {["default"] = 91.88, ["Fly"] = 124.69, ["Ride"] = 99.04, ["Fly|Ride"] = 147.89, ["Neon"] = 613.48, ["Neon|Ride"] = 627.06, ["Neon|Fly|Ride"] = 488.15, ["Mega"] = 2090.17, ["Mega|Fly|Ride"] = 1967.44}},
    ["rbxassetid://4797806482"] = {name = "Diamond Griffin", prices = {["default"] = 2.63, ["Fly"] = 22.44, ["Ride"] = 14.12, ["Fly|Ride"] = 45.94, ["Neon"] = 28.23, ["Neon|Fly"] = 104.52, ["Neon|Ride"] = 41.82, ["Neon|Fly|Ride"] = 70.88, ["Mega"] = 787.5, ["Mega|Ride"] = 326.82, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://122648024705835"] = {name = "Scarebear", prices = {["default"] = 32.8, ["Fly"] = 262.5, ["Ride"] = 37.69, ["Fly|Ride"] = 105, ["Neon"] = 154.88, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 687.4, ["Mega|Ride"] = 681.19, ["Mega|Fly|Ride"] = 683.23}},
    ["rbxassetid://13104102169"] = {name = "Danger Egg", prices = {["default"] = 39.31}},
    ["rbxassetid://133163961974577"] = {name = "2D Doggy", prices = {["default"] = 36.63, ["Ride"] = 101.57, ["Fly|Ride"] = 137.82, ["Neon"] = 265.47, ["Mega"] = 1522.5, ["Mega|Fly|Ride"] = 3079.92}},
    ["rbxassetid://126071806166898"] = {name = "Evil Chick", prices = {["default"] = 9.18, ["Fly"] = 41.82, ["Ride"] = 23.89, ["Fly|Ride"] = 140.05, ["Neon"] = 83.62, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 66.9, ["Neon|Fly|Ride"] = 131.66, ["Mega"] = 2656.1, ["Mega|Ride"] = 517.33, ["Mega|Fly|Ride"] = 558.09}},
    ["rbxassetid://5721843247"] = {name = "Dodo", prices = {["default"] = 34.13, ["Fly"] = 99.75, ["Ride"] = 41.96, ["Fly|Ride"] = 91.01, ["Neon"] = 262.5, ["Neon|Ride"] = 223.73, ["Neon|Fly|Ride"] = 203.44, ["Mega"] = 1681.32, ["Mega|Fly|Ride"] = 798.99}},
    ["rbxassetid://119640582603552"] = {name = "Violet Butterfly", prices = {["default"] = 41.91, ["Ride"] = 155.76, ["Fly|Ride"] = 124.2, ["Neon"] = 210, ["Neon|Ride"] = 417.95, ["Neon|Fly|Ride"] = 262.49, ["Mega"] = 1672.14, ["Mega|Ride"] = 1240.53, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://16088264958"] = {name = "Volcanic Rhino", prices = {["default"] = 52.5, ["Ride"] = 44.54, ["Fly|Ride"] = 129.94, ["Neon"] = 171.39, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 308.31, ["Mega"] = 1207.92, ["Mega|Ride"] = 871.61, ["Mega|Fly|Ride"] = 696.99}},
    ["rbxassetid://75251818654427"] = {name = "Apple Owl", prices = {["default"] = 38.93, ["Ride"] = 50.8, ["Fly|Ride"] = 98.25, ["Neon"] = 271.4, ["Neon|Ride"] = 277.16, ["Neon|Fly|Ride"] = 307.97, ["Mega|Ride"] = 3135.25, ["Mega|Fly|Ride"] = 885.21}},
    ["rbxassetid://3181727433"] = {name = "Dragon", prices = {["default"] = 3.93, ["Fly"] = 16.52, ["Ride"] = 16.96, ["Fly|Ride"] = 38.41, ["Neon"] = 20.91, ["Neon|Fly"] = 62.35, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 81.93, ["Mega"] = 140.44, ["Mega|Fly"] = 418.04, ["Mega|Ride"] = 170.63, ["Mega|Fly|Ride"] = 198.24}},
    ["rbxassetid://121496682360324"] = {name = "Sugar Axolotl", prices = {["default"] = 297.93, ["Fly"] = 365.75, ["Ride"] = 320.85, ["Fly|Ride"] = 392.6, ["Neon"] = 1421.33, ["Neon|Ride"] = 1428.63, ["Neon|Fly|Ride"] = 1416.19, ["Mega"] = 10450.8, ["Mega|Fly|Ride"] = 5389.56}},
    ["rbxassetid://11694854226"] = {name = "Shetland Pony Light Brown", prices = {["default"] = 9.16, ["Ride"] = 31.12, ["Fly|Ride"] = 135.84, ["Neon"] = 237.25, ["Neon|Ride"] = 304.5, ["Mega"] = 822.5, ["Mega|Fly|Ride"] = 692.83}},
    ["rbxassetid://4797806957"] = {name = "Golden Unicorn", prices = {["default"] = 3.35, ["Fly"] = 32.8, ["Ride"] = 15.74, ["Fly|Ride"] = 40.78, ["Neon"] = 32.8, ["Neon|Fly"] = 89.25, ["Neon|Ride"] = 39.46, ["Neon|Fly|Ride"] = 115.14, ["Mega"] = 346.99, ["Mega|Ride"] = 292.64, ["Mega|Fly|Ride"] = 330.31}},
    ["rbxassetid://110822620060051"] = {name = "Frost Phoenix", prices = {["default"] = 97.13, ["Fly"] = 118.37, ["Ride"] = 118.13, ["Fly|Ride"] = 136.91, ["Neon"] = 274.32, ["Neon|Fly"] = 349.08, ["Neon|Ride"] = 276.94, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 6119.42, ["Mega|Ride"] = 3079.54, ["Mega|Fly|Ride"] = 2014.93}},
    ["rbxassetid://13894724323"] = {name = "Billy Goat", prices = {["default"] = 13.13, ["Ride"] = 31.35, ["Fly|Ride"] = 115.5, ["Neon"] = 150.13, ["Neon|Ride"] = 84.04, ["Neon|Fly|Ride"] = 207.38, ["Mega"] = 693.95}},
    ["rbxassetid://123037843357105"] = {name = "Glormy Leo", prices = {["default"] = 207.38, ["Fly"] = 262.5, ["Ride"] = 232.31, ["Fly|Ride"] = 230.98, ["Neon"] = 770.28, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 794.28, ["Mega"] = 2487.31, ["Mega|Fly|Ride"] = 2504.02}},
    ["rbxassetid://12479078933"] = {name = "Southeast Asia Egg", prices = {["default"] = 23.63}},
    ["rbxassetid://122739780018633"] = {name = "Quetzalcoatl", prices = {["default"] = 2.63, ["Fly"] = 31.4, ["Ride"] = 27.72, ["Fly|Ride"] = 49.88, ["Neon"] = 19.67, ["Neon|Fly"] = 77.39, ["Neon|Ride"] = 41.82, ["Neon|Fly|Ride"] = 194.52, ["Mega"] = 157.5, ["Mega|Fly"] = 224.57, ["Mega|Ride"] = 170.63, ["Mega|Fly|Ride"] = 236.24}},
    ["rbxassetid://70953296065239"] = {name = "Frostbite Bear", prices = {["default"] = 459.38, ["Fly"] = 595.7, ["Ride"] = 477.75, ["Fly|Ride"] = 525, ["Neon"] = 2787.25, ["Neon|Ride"] = 2926.32, ["Neon|Fly|Ride"] = 2570.91, ["Mega|Ride"] = 51966.93, ["Mega|Fly|Ride"] = 9614.74}},
    ["rbxassetid://14978701948"] = {name = "Scarecrow Crow", prices = {["default"] = 7.88, ["Fly"] = 45.05, ["Ride"] = 26.25, ["Fly|Ride"] = 69.3, ["Neon"] = 48.09, ["Neon|Fly"] = 140.05, ["Neon|Ride"] = 70.01, ["Neon|Fly|Ride"] = 174.55, ["Mega"] = 526.32, ["Mega|Ride"] = 585.26, ["Mega|Fly|Ride"] = 655.29}},
    ["rbxassetid://11191341630"] = {name = "Jousting Horse", prices = {["default"] = 94.32, ["Ride"] = 131.25, ["Fly|Ride"] = 208.69, ["Neon"] = 683.5, ["Neon|Ride"] = 542.4, ["Neon|Fly|Ride"] = 558.09, ["Mega|Ride"] = 6074.25, ["Mega|Fly|Ride"] = 2770.08}},
    ["rbxassetid://76801905892592"] = {name = "Royal Aztec Egg", prices = {["default"] = 37.94}},
    ["rbxassetid://98801943598121"] = {name = "Priceless Shrimp", prices = {["default"] = 19.69, ["Ride"] = 57.75, ["Fly|Ride"] = 157.82, ["Neon"] = 140.05, ["Neon|Ride"] = 244.56, ["Neon|Fly|Ride"] = 472.5, ["Mega"] = 616.69, ["Mega|Ride"] = 616.69, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://95214789806437"] = {name = "Aztec Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://18515755354"] = {name = "Cheetah", prices = {["default"] = 152.92, ["Ride"] = 131.24, ["Neon"] = 697.09, ["Neon|Ride"] = 716.84, ["Neon|Fly|Ride"] = 692.91, ["Mega|Fly|Ride"] = 1968.75}},
    ["rbxassetid://18117855114"] = {name = "Corn Doggo", prices = {["default"] = 111.57, ["Fly"] = 181.83, ["Ride"] = 141.64, ["Fly|Ride"] = 261.6, ["Neon"] = 393.36, ["Neon|Ride"] = 308.27, ["Neon|Fly|Ride"] = 524.98, ["Mega"] = 1741.11, ["Mega|Ride"] = 1281, ["Mega|Fly|Ride"] = 1468.69}},
    ["rbxassetid://8972175010"] = {name = "Woodland Egg", prices = {["default"] = 51.19}},
    ["rbxassetid://3710823011"] = {name = "Golden Penguin", prices = {["default"] = 62.36, ["Fly"] = 56.44, ["Ride"] = 42, ["Fly|Ride"] = 69.29, ["Neon|Ride"] = 219.19, ["Neon|Fly|Ride"] = 308.36, ["Mega|Fly|Ride"] = 1217.78}},
    ["rbxassetid://136490701345923"] = {name = "Glormy Crab", prices = {["default"] = 4.17, ["Ride"] = 45.94, ["Fly|Ride"] = 131.25, ["Neon"] = 27.19, ["Neon|Ride"] = 56.45, ["Neon|Fly|Ride"] = 154.76, ["Mega"] = 155.29, ["Mega|Fly"] = 267.75, ["Mega|Ride"] = 250.83, ["Mega|Fly|Ride"] = 286.33}},
    ["rbxassetid://14782580581"] = {name = "Vampire Dragon", prices = {["default"] = 303.19, ["Fly"] = 374.9, ["Ride"] = 275.63, ["Fly|Ride"] = 321.01, ["Neon|Ride"] = 1672.14, ["Neon|Fly|Ride"] = 1049.84, ["Mega|Fly|Ride"] = 4681.97}},
    ["rbxassetid://88405494856204"] = {name = "Solaris", prices = {["default"] = 49.79, ["Fly"] = 89.72, ["Ride"] = 69.57, ["Fly|Ride"] = 111.78, ["Neon"] = 262.39, ["Neon|Fly"] = 297.96, ["Neon|Ride"] = 293.33, ["Neon|Fly|Ride"] = 410.81, ["Mega|Fly|Ride"] = 1233.21}},
    ["rbxassetid://84468510887759"] = {name = "Orchid Butterfly", prices = {["default"] = 3464.05, ["Fly"] = 3623.3, ["Ride"] = 3215.63, ["Fly|Ride"] = 3255}},
    ["rbxassetid://11109286837"] = {name = "Lava Wolf", prices = {["default"] = 26.38, ["Fly"] = 223.67, ["Ride"] = 39.38, ["Fly|Ride"] = 91.88, ["Neon"] = 308.36, ["Neon|Ride"] = 182.26, ["Neon|Fly|Ride"] = 279.05, ["Mega"] = 1881.16, ["Mega|Ride"] = 1860.26, ["Mega|Fly|Ride"] = 1303.23}},
    ["rbxassetid://12403863809"] = {name = "Albino Gorilla", prices = {["default"] = 91.88, ["Ride"] = 42, ["Fly|Ride"] = 94.57, ["Neon"] = 369.52, ["Neon|Ride"] = 501.65, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 6270.49, ["Mega|Fly|Ride"] = 1517.29}},
    ["rbxassetid://6060988121"] = {name = "Snow Owl", prices = {["default"] = 22.32, ["Fly"] = 59.01, ["Ride"] = 47.25, ["Fly|Ride"] = 105, ["Neon"] = 131.7, ["Neon|Ride"] = 89.25, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 2598.75, ["Mega|Fly|Ride"] = 627.38}},
    ["rbxassetid://112630556645658"] = {name = "Moon Egg", prices = {["default"] = 10.24}},
    ["rbxassetid://10357473556"] = {name = "Golden Chow-Chow", prices = {["default"] = 52.49, ["Ride"] = 77.35, ["Fly|Ride"] = 105, ["Neon"] = 438.95, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 499.56}},
    ["rbxassetid://5721843384"] = {name = "Fossil Egg", prices = {["default"] = 35.4}},
    ["rbxassetid://92775688228060"] = {name = "Papa Moose", prices = {["default"] = 131.25, ["Ride"] = 229.69, ["Fly|Ride"] = 341.25, ["Neon|Fly|Ride"] = 2090.17}},
    ["rbxassetid://12479991588"] = {name = "Frost Unicorn", prices = {["default"] = 551.24, ["Ride"] = 679.72, ["Fly|Ride"] = 774.38, ["Neon|Ride"] = 2439.23, ["Neon|Fly|Ride"] = 1903.13, ["Mega|Fly|Ride"] = 11812.5}},
    ["rbxassetid://9661880325"] = {name = "Zodiac Minion Egg", prices = {["default"] = 6.57}},
    ["rbxassetid://7126719832"] = {name = "Phoenix", prices = {["default"] = 31.5, ["Fly"] = 39.38, ["Ride"] = 31.2, ["Fly|Ride"] = 55.06, ["Neon"] = 183.62, ["Neon|Fly"] = 308.36, ["Neon|Ride"] = 140.78, ["Neon|Fly|Ride"] = 183.75, ["Mega|Fly|Ride"] = 1523.87}},
    ["rbxassetid://119386690822810"] = {name = "Royal Fairytale Egg", prices = {["default"] = 15.69}},
    ["rbxassetid://4440866299"] = {name = "Crow", prices = {["default"] = 4462.5, ["Fly|Ride"] = 4526.82, ["Neon|Fly|Ride"] = 10286.21, ["Mega|Fly|Ride"] = 40271.1}},
    ["rbxassetid://4797806531"] = {name = "Diamond Unicorn", prices = {["default"] = 6.28, ["Fly"] = 26.25, ["Ride"] = 19.69, ["Fly|Ride"] = 47.25, ["Neon"] = 42, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 188.12, ["Mega"] = 616.69, ["Mega|Ride"] = 367.4, ["Mega|Fly|Ride"] = 430.54}},
    ["rbxassetid://88817325500927"] = {name = "Kraken", prices = {["default"] = 15.69, ["Fly"] = 78.4, ["Ride"] = 23.56, ["Fly|Ride"] = 77.8, ["Neon"] = 203.44, ["Neon|Ride"] = 104.9, ["Neon|Fly|Ride"] = 223.13, ["Mega"] = 697.09, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 447.3}},
    ["rbxassetid://9490243442"] = {name = "Diamond King Penguin", prices = {["default"] = 118.08, ["Ride"] = 128.63, ["Fly|Ride"] = 187.69}},
    ["rbxassetid://107787284008278"] = {name = "Primal Kaijunior", prices = {["default"] = 10.49, ["Ride"] = 35.96, ["Fly|Ride"] = 140.05, ["Neon"] = 78.73, ["Neon|Ride"] = 171.77, ["Neon|Fly|Ride"] = 331.45, ["Mega"] = 1115.12, ["Mega|Ride"] = 838.38, ["Mega|Fly|Ride"] = 721.88}},
    ["rbxassetid://4506837037"] = {name = "Arctic Reindeer", prices = {["default"] = 2094.74, ["Fly"] = 2165.63, ["Ride"] = 2559.38, ["Fly|Ride"] = 1837.5, ["Neon|Ride"] = 5295.43, ["Neon|Fly|Ride"] = 3953.25, ["Mega|Fly|Ride"] = 10498.69}},
    ["rbxassetid://4184878149"] = {name = "Bat Dragon", prices = {["default"] = 30826.07, ["Fly"] = 26250, ["Ride"] = 24806.25, ["Fly|Ride"] = 22968.75, ["Neon|Ride"] = 65625, ["Neon|Fly|Ride"] = 61591.2, ["Mega"] = 210000, ["Mega|Fly|Ride"] = 189484.32}},
    ["rbxassetid://118641789458122"] = {name = "Gilded Snake", prices = {["default"] = 16.95, ["Fly"] = 393.75, ["Ride"] = 35.43, ["Fly|Ride"] = 90.93, ["Neon"] = 107.05, ["Neon|Ride"] = 178.38, ["Neon|Fly|Ride"] = 230.98, ["Mega"] = 1115.12, ["Mega|Ride"] = 731.57, ["Mega|Fly|Ride"] = 948.49}},
    ["rbxassetid://71844856693163"] = {name = "Purrowl", prices = {["default"] = 2.1, ["Ride"] = 28.87, ["Fly|Ride"] = 101.85, ["Neon"] = 20.91, ["Neon|Fly"] = 58.17, ["Neon|Ride"] = 39.9, ["Neon|Fly|Ride"] = 148.41, ["Mega"] = 137.82, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 235.15}},
    ["rbxassetid://7195311687"] = {name = "Mythic Egg", prices = {["default"] = 23.63}},
    ["rbxassetid://102330087609546"] = {name = "Fire Mare", prices = {["default"] = 5.6, ["Ride"] = 26.25, ["Fly|Ride"] = 70.03, ["Neon"] = 35.53, ["Neon|Ride"] = 124.35, ["Neon|Fly|Ride"] = 463.32, ["Mega"] = 183.75, ["Mega|Ride"] = 328.13, ["Mega|Fly|Ride"] = 277.36}},
    ["rbxassetid://16659215347"] = {name = "Candyfloss Chick", prices = {["default"] = 724, ["Ride"] = 704.82, ["Fly|Ride"] = 800.63, ["Neon|Ride"] = 2926.24, ["Neon|Fly|Ride"] = 2625, ["Mega"] = 11147.88, ["Mega|Fly|Ride"] = 10729.84}},
    ["rbxassetid://9281950769"] = {name = "Sugar Glider", prices = {["default"] = 909.57, ["Ride"] = 787.5, ["Fly|Ride"] = 864.94, ["Neon|Fly|Ride"] = 3714.45, ["Mega|Fly|Ride"] = 13655.02}},
    ["rbxassetid://15485137935"] = {name = "Fleur De Ice", prices = {["default"] = 12.46, ["Fly"] = 56.44, ["Ride"] = 32.82, ["Fly|Ride"] = 78.75, ["Neon"] = 140.03, ["Neon|Ride"] = 182.91, ["Neon|Fly|Ride"] = 209.03, ["Mega|Fly|Ride"] = 642.31}},
    ["rbxassetid://6498256269"] = {name = "Ocean Egg", prices = {["default"] = 32.82}},
    ["rbxassetid://8704877940"] = {name = "Lavender Dragon", prices = {["default"] = 49.81, ["Fly"] = 115.49, ["Ride"] = 68.25, ["Fly|Ride"] = 91.88, ["Neon"] = 418.04, ["Neon|Ride"] = 376.19, ["Neon|Fly|Ride"] = 367.5, ["Mega|Ride"] = 1672.14, ["Mega|Fly|Ride"] = 1598.63}},
    ["rbxassetid://13685038182"] = {name = "Leviathan", prices = {["default"] = 52.45, ["Fly"] = 91.88, ["Ride"] = 89.25, ["Fly|Ride"] = 195.57, ["Neon"] = 355.35, ["Neon|Ride"] = 558.09, ["Neon|Fly|Ride"] = 15398.39, ["Mega"] = 2106.08, ["Mega|Ride"] = 1672.14, ["Mega|Fly|Ride"] = 1249.77}},
    ["rbxassetid://4797806358"] = {name = "Diamond Dragon", prices = {["default"] = 2.61, ["Fly"] = 23.1, ["Ride"] = 18.38, ["Fly|Ride"] = 61.68, ["Neon"] = 20.91, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 105, ["Mega"] = 508.97, ["Mega|Fly|Ride"] = 397.69}},
    ["rbxassetid://5862774327"] = {name = "Cerberus", prices = {["default"] = 53.82, ["Fly"] = 93.14, ["Ride"] = 62.98, ["Fly|Ride"] = 104.99, ["Neon"] = 1115.12, ["Neon|Ride"] = 286.37, ["Neon|Fly|Ride"] = 269.33, ["Mega|Fly|Ride"] = 1023.75}},
    ["rbxassetid://74012786571707"] = {name = "Three Blind Mice", prices = {["default"] = 3.67, ["Fly"] = 26.25, ["Ride"] = 30.19, ["Neon"] = 20.91, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 156.19, ["Mega"] = 140.05, ["Mega|Fly"] = 334.44, ["Mega|Ride"] = 195.44, ["Mega|Fly|Ride"] = 522.56}},
    ["rbxassetid://15931348363"] = {name = "Criosphinx", prices = {["default"] = 12.49, ["Fly"] = 59.59, ["Ride"] = 26.25, ["Fly|Ride"] = 154.76, ["Neon"] = 147, ["Neon|Ride"] = 111.57, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 1050, ["Mega|Fly|Ride"] = 618.71}},
    ["rbxassetid://118278167134251"] = {name = "Influencer Gibbon", prices = {["default"] = 17.26, ["Ride"] = 50.84, ["Fly|Ride"] = 112.89, ["Neon"] = 209.01, ["Neon|Ride"] = 341.84, ["Neon|Fly|Ride"] = 696.99, ["Mega"] = 418.04, ["Mega|Fly|Ride"] = 972.99}},
    ["rbxassetid://17059982206"] = {name = "Dimorphodon", prices = {["default"] = 11.82, ["Fly"] = 89.9, ["Ride"] = 40.43, ["Fly|Ride"] = 70.01, ["Neon"] = 103.69, ["Neon|Ride"] = 90.93, ["Neon|Fly|Ride"] = 181.85, ["Mega"] = 1045.09, ["Mega|Ride"] = 836.08, ["Mega|Fly|Ride"] = 591.53}},
    ["rbxassetid://119212313534429"] = {name = "Giant Panda", prices = {["default"] = 6269.71, ["Ride"] = 4856.25, ["Fly|Ride"] = 3937.5, ["Neon"] = 26476.05, ["Neon|Fly|Ride"] = 25406.07}},
    ["rbxassetid://6060998707"] = {name = "Frost Fury", prices = {["default"] = 221.55, ["Fly"] = 215.28, ["Ride"] = 209.99, ["Fly|Ride"] = 264.8, ["Neon|Fly|Ride"] = 485.63, ["Mega|Fly|Ride"] = 2058.34}},
    ["rbxassetid://88882779021298"] = {name = "Kitty Bat", prices = {["default"] = 20.05, ["Fly"] = 69.3, ["Ride"] = 56.33, ["Fly|Ride"] = 93.19, ["Neon"] = 59.07, ["Neon|Fly"] = 104.62, ["Neon|Ride"] = 81.03, ["Neon|Fly|Ride"] = 170.93, ["Mega"] = 236.25, ["Mega|Fly"] = 418.04, ["Mega|Ride"] = 247.9, ["Mega|Fly|Ride"] = 328.12}},
    ["rbxassetid://16441372760"] = {name = "Diamond Mahi Mahi", prices = {["default"] = 2.37, ["Fly"] = 40.44, ["Ride"] = 17.9, ["Fly|Ride"] = 99.3, ["Neon"] = 26.25, ["Neon|Ride"] = 104.52, ["Mega"] = 140.44, ["Mega|Ride"] = 558.09}},
    ["rbxassetid://3199974169"] = {name = "Royal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://84714602656867"] = {name = "Slimingo", prices = {["default"] = 29.29, ["Fly"] = 150.13, ["Ride"] = 58.09, ["Fly|Ride"] = 160.13, ["Neon"] = 120.74, ["Neon|Fly"] = 331.45, ["Neon|Ride"] = 137.95, ["Neon|Fly|Ride"] = 270.24, ["Mega"] = 328.11, ["Mega|Ride"] = 281.72, ["Mega|Fly|Ride"] = 496.13}},
    ["rbxassetid://3409443710"] = {name = "Giraffe", prices = {["default"] = 18571.88, ["Ride"] = 11082.75, ["Fly|Ride"] = 10661.44, ["Neon|Fly|Ride"] = 23625, ["Mega|Fly|Ride"] = 90573.9}},
    ["rbxassetid://121215031043780"] = {name = "Velocirooster", prices = {["default"] = 111.82, ["Ride"] = 150.91, ["Fly|Ride"] = 188.12, ["Neon"] = 656.25, ["Neon|Fly|Ride"] = 1059.73, ["Mega"] = 4389.34, ["Mega|Fly|Ride"] = 4529.39}},
    ["rbxassetid://5067925034"] = {name = "Ninja Monkey", prices = {["default"] = 43.32, ["Fly"] = 459.38, ["Ride"] = 49.88, ["Fly|Ride"] = 65.63, ["Neon|Fly"] = 461.94, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 341.25, ["Mega|Fly|Ride"] = 2717.23}},
    ["rbxassetid://10618035564"] = {name = "Baku", prices = {["default"] = 10.45, ["Ride"] = 23, ["Fly|Ride"] = 115.49, ["Neon"] = 72.19, ["Neon|Ride"] = 83.62, ["Neon|Fly|Ride"] = 118.12, ["Mega"] = 2508.2, ["Mega|Ride"] = 492.19, ["Mega|Fly|Ride"] = 529.88}},
    ["rbxassetid://13665641282"] = {name = "Shark Puppy", prices = {["default"] = 297.66, ["Fly"] = 836.08, ["Ride"] = 367.5, ["Fly|Ride"] = 478.32, ["Neon"] = 1393.82, ["Neon|Ride"] = 1260, ["Neon|Fly|Ride"] = 1181.25, ["Mega"] = 5252.63, ["Mega|Fly|Ride"] = 5432.34}},
    ["rbxassetid://119447343321908"] = {name = "Tealwood Monster", prices = {["default"] = 7.6, ["Fly"] = 101.53, ["Ride"] = 31.5, ["Fly|Ride"] = 165.14, ["Neon"] = 25.41, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 194.03, ["Mega"] = 127.46, ["Mega|Fly"] = 278.37, ["Mega|Ride"] = 170.63, ["Mega|Fly|Ride"] = 206.94}},
    ["rbxassetid://85568505745239"] = {name = "Latte Kitsune", prices = {["default"] = 110.25, ["Ride"] = 115.86, ["Fly|Ride"] = 168.13, ["Neon"] = 328.13, ["Neon|Ride"] = 296.71, ["Neon|Fly|Ride"] = 426.56, ["Mega"] = 2157.22, ["Mega|Fly|Ride"] = 1654.7}},
    ["rbxassetid://3181727727"] = {name = "Griffin", prices = {["default"] = 9.09, ["Fly"] = 15.74, ["Ride"] = 17.88, ["Fly|Ride"] = 27.57, ["Neon"] = 31.37, ["Neon|Ride"] = 101.64, ["Neon|Fly|Ride"] = 73.55, ["Mega"] = 2508.2, ["Mega|Fly|Ride"] = 470.31}},
    ["rbxassetid://4822753215"] = {name = "Golden Egg", prices = {["default"] = 7.86}},
    ["rbxassetid://116463571924920"] = {name = "Prismatic Butterfly", prices = {["default"] = 62.99, ["Ride"] = 98.25, ["Fly|Ride"] = 525, ["Neon"] = 349.08, ["Neon|Fly"] = 1672.14, ["Neon|Ride"] = 362.65, ["Neon|Fly|Ride"] = 685.5, ["Mega|Ride"] = 1385.79, ["Mega|Fly|Ride"] = 1524.38}},
    ["rbxassetid://8596153183"] = {name = "Chameleon", prices = {["default"] = 11.21, ["Ride"] = 32.4, ["Fly|Ride"] = 77.39, ["Neon"] = 85.47, ["Neon|Ride"] = 115.48, ["Neon|Fly|Ride"] = 145.28, ["Mega"] = 393.75, ["Mega|Ride"] = 511.88, ["Mega|Fly|Ride"] = 830.03}},
    ["rbxassetid://110774856122162"] = {name = "Gemstone Egg", prices = {["default"] = 42.68}},
    ["rbxassetid://14892649590"] = {name = "Dire Stag", prices = {["default"] = 22.05, ["Fly"] = 210, ["Ride"] = 76.08, ["Fly|Ride"] = 140.9, ["Neon"] = 154.74, ["Neon|Ride"] = 140.03, ["Neon|Fly|Ride"] = 209.01, ["Mega"] = 1533.15, ["Mega|Ride"] = 947.89, ["Mega|Fly|Ride"] = 558.09}},
    ["rbxassetid://106744890070136"] = {name = "Oakee Wizard", prices = {["default"] = 3.67, ["Ride"] = 24.05, ["Neon"] = 17.89, ["Neon|Ride"] = 136.91, ["Neon|Fly|Ride"] = 321.57, ["Mega"] = 146.04, ["Mega|Ride"] = 156.78, ["Mega|Fly|Ride"] = 399.24}},
    ["rbxassetid://9938967576"] = {name = "Chocolate Chow-Chow", prices = {["default"] = 15.2, ["Ride"] = 28.55, ["Fly|Ride"] = 72.19, ["Neon"] = 212.1, ["Neon|Ride"] = 279.05, ["Neon|Fly|Ride"] = 616.69, ["Mega|Ride"] = 405.46, ["Mega|Fly|Ride"] = 627.06}},
    ["rbxassetid://9174893483"] = {name = "Mechapup", prices = {["default"] = 343.79, ["Fly"] = 437.75, ["Ride"] = 255.88, ["Fly|Ride"] = 385.88, ["Neon|Fly|Ride"] = 1312.5, ["Mega"] = 8360.64, ["Mega|Fly|Ride"] = 8778.68}},
    ["rbxassetid://15292843858"] = {name = "Mecha Meow", prices = {["default"] = 19.62, ["Ride"] = 45.05, ["Fly|Ride"] = 123.54, ["Neon"] = 244.64, ["Neon|Ride"] = 183.72, ["Neon|Fly|Ride"] = 140.05, ["Mega"] = 393.75, ["Mega|Ride"] = 590.63, ["Mega|Fly|Ride"] = 556}},
    ["rbxassetid://15931200262"] = {name = "Cactus Friend", prices = {["default"] = 39.38, ["Ride"] = 60.04, ["Fly|Ride"] = 94.05, ["Neon"] = 105, ["Neon|Fly"] = 237.25, ["Neon|Ride"] = 278.76, ["Neon|Fly|Ride"] = 137.96, ["Mega|Ride"] = 1050, ["Mega|Fly|Ride"] = 1141.24}},
    ["rbxassetid://127221459636244"] = {name = "Strawberry Shortcake Ducky", prices = {["default"] = 15.74, ["Ride"] = 49.88, ["Fly|Ride"] = 89.76, ["Neon"] = 59.73, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 308.32, ["Mega|Ride"] = 336, ["Mega|Fly|Ride"] = 521.51}},
    ["rbxassetid://4470748644"] = {name = "Frost Dragon", prices = {["default"] = 11287.5, ["Fly"] = 6562.5, ["Ride"] = 11086.29, ["Fly|Ride"] = 8268.75, ["Neon|Fly|Ride"] = 14436.19, ["Mega|Fly|Ride"] = 39372.9}},
    ["rbxassetid://15365667976"] = {name = "Chocolate Chip Bat Dragon", prices = {["default"] = 1771.88, ["Fly"] = 2194.67, ["Ride"] = 2113.13, ["Fly|Ride"] = 1701, ["Neon|Fly|Ride"] = 4515, ["Mega|Fly|Ride"] = 15104.3}},
    ["rbxassetid://16898343164"] = {name = "Pirate Ghost Capuchin Monkey", prices = {["default"] = 301.88, ["Ride"] = 376.24, ["Fly|Ride"] = 590.63, ["Neon"] = 1392.76, ["Neon|Ride"] = 1337.72, ["Neon|Fly|Ride"] = 1337.72, ["Mega"] = 14437.5, ["Mega|Fly|Ride"] = 6131.49}},
    ["rbxassetid://6404812772"] = {name = "Golden Ladybug", prices = {["default"] = 12.58, ["Fly"] = 22.05, ["Ride"] = 19.47, ["Fly|Ride"] = 30.02, ["Neon"] = 140.05, ["Neon|Ride"] = 107.63, ["Neon|Fly|Ride"] = 140.05, ["Mega|Fly|Ride"] = 616.69}},
    ["rbxassetid://95029455226760"] = {name = "Easter Bunny", prices = {["default"] = 3.93, ["Fly"] = 131.25, ["Ride"] = 45.94, ["Fly|Ride"] = 105, ["Neon"] = 20.79, ["Neon|Ride"] = 36.22, ["Neon|Fly|Ride"] = 123.59, ["Mega"] = 143.06, ["Mega|Ride"] = 217.33, ["Mega|Fly|Ride"] = 269.2}},
    ["rbxassetid://5307473113"] = {name = "Kitsune", prices = {["default"] = 36.74, ["Fly"] = 39.35, ["Ride"] = 43.32, ["Fly|Ride"] = 80.07, ["Neon"] = 182.44, ["Neon|Ride"] = 154.72, ["Neon|Fly|Ride"] = 170.63, ["Mega|Fly|Ride"] = 564.38}},
    ["rbxassetid://4797806780"] = {name = "Golden Dragon", prices = {["default"] = 2.61, ["Fly"] = 16.11, ["Ride"] = 17.07, ["Fly|Ride"] = 35.55, ["Neon"] = 20.9, ["Neon|Fly"] = 53.13, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 71.97, ["Mega"] = 262.5, ["Mega|Ride"] = 237.25, ["Mega|Fly|Ride"] = 250.17}},
    ["rbxassetid://135649428081307"] = {name = "Sakura Spirit", prices = {["default"] = 262.5, ["Fly"] = 317.62, ["Ride"] = 215.23, ["Fly|Ride"] = 279.05, ["Neon|Ride"] = 1044.05, ["Neon|Fly|Ride"] = 918.75, ["Mega|Fly|Ride"] = 4459.37}},
    ["rbxassetid://11109110190"] = {name = "White Amazon", prices = {["default"] = 19.65, ["Fly"] = 56.45, ["Ride"] = 28.23, ["Fly|Ride"] = 69.97, ["Neon"] = 121.23, ["Neon|Ride"] = 139.91, ["Neon|Fly|Ride"] = 170.62, ["Mega|Ride"] = 704.41, ["Mega|Fly|Ride"] = 656.24}},
    ["rbxassetid://9475753542"] = {name = "Golden Albatross", prices = {["default"] = 9.01, ["Fly"] = 28.23, ["Ride"] = 19.85, ["Fly|Ride"] = 32.7, ["Neon|Fly"] = 123.59, ["Neon|Ride"] = 108.55, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 418.04, ["Mega|Ride"] = 575.86, ["Mega|Fly|Ride"] = 341.76}},
    ["rbxassetid://12778628831"] = {name = "Emperor Gorilla", prices = {["default"] = 420, ["Fly"] = 656.25, ["Ride"] = 437.7, ["Fly|Ride"] = 668.87, ["Mega|Fly|Ride"] = 8778.68}},
    ["rbxassetid://13672542902"] = {name = "Hot Doggo", prices = {["default"] = 1232.05, ["Ride"] = 1210.08, ["Fly|Ride"] = 1181.25, ["Neon|Fly|Ride"] = 3570, ["Mega|Fly|Ride"] = 18389.23}},
    ["rbxassetid://8070897995"] = {name = "Ice Golem", prices = {["default"] = 69.49, ["Fly"] = 135.87, ["Ride"] = 74.21, ["Fly|Ride"] = 98.44, ["Neon"] = 558.09, ["Neon|Ride"] = 414.75, ["Neon|Fly|Ride"] = 308.36, ["Mega|Fly|Ride"] = 1312.49}},
    ["rbxassetid://128225904426926"] = {name = "Rose Dragon", prices = {["default"] = 157.5, ["Fly"] = 154.76, ["Ride"] = 164.07, ["Fly|Ride"] = 183.75, ["Neon|Ride"] = 892.5, ["Neon|Fly|Ride"] = 629.36, ["Mega|Fly|Ride"] = 5574.47}},
    ["rbxassetid://13883274830"] = {name = "Pirate Hermit Crab", prices = {["default"] = 28.23, ["Ride"] = 36.75, ["Fly|Ride"] = 230.98, ["Neon"] = 183.75, ["Neon|Ride"] = 277.71, ["Neon|Fly|Ride"] = 836.08, ["Mega|Ride"] = 923.87, ["Mega|Fly|Ride"] = 1027.81}},
    ["rbxassetid://95213400890066"] = {name = "Diamond Hummingbird", prices = {["default"] = 137.95, ["Ride"] = 141.1, ["Fly|Ride"] = 597.19, ["Neon"] = 1533.15, ["Neon|Ride"] = 1254.1, ["Neon|Fly|Ride"] = 1672.14}},
    ["rbxassetid://10453528102"] = {name = "Diamond Butterfly", prices = {["default"] = 1534.32, ["Fly"] = 2090.17, ["Ride"] = 1389.33, ["Fly|Ride"] = 1967.44, ["Mega|Fly|Ride"] = 31719.47}},
    ["rbxassetid://12778628650"] = {name = "Astronaut Gorilla", prices = {["default"] = 60.53, ["Ride"] = 91.88, ["Fly|Ride"] = 260.96, ["Neon"] = 284.81, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 229.69, ["Mega"] = 1952.23, ["Mega|Ride"] = 2299.19, ["Mega|Fly|Ride"] = 2157.22}},
    ["rbxassetid://4708551306"] = {name = "Kangaroo", prices = {["default"] = 535.5, ["Fly"] = 669.38, ["Ride"] = 553.87, ["Fly|Ride"] = 577.5, ["Neon"] = 1324.13, ["Neon|Ride"] = 1254.1, ["Neon|Fly|Ride"] = 1111.69, ["Mega|Fly|Ride"] = 3485.35}},
    ["rbxassetid://9542440966"] = {name = "Capricorn", prices = {["default"] = 36, ["Fly"] = 50.88, ["Ride"] = 45.99, ["Fly|Ride"] = 83.13, ["Neon"] = 209.03, ["Neon|Ride"] = 513.45, ["Neon|Fly|Ride"] = 219.49, ["Mega|Fly|Ride"] = 1377.79}},
    ["rbxassetid://9678195673"] = {name = "Ancient Dragon", prices = {["default"] = 2.63, ["Fly"] = 26.22, ["Ride"] = 18.23, ["Fly|Ride"] = 39.38, ["Neon"] = 19.67, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 146.32, ["Mega|Ride"] = 170.63, ["Mega|Fly|Ride"] = 190.11}},
    ["rbxassetid://132388343771587"] = {name = "Kelp Captain", prices = {["default"] = 38.74, ["Ride"] = 66.94, ["Fly|Ride"] = 252, ["Neon"] = 1254.1, ["Neon|Ride"] = 767.01, ["Mega"] = 1385.79, ["Mega|Fly|Ride"] = 1253.97}},
    ["rbxassetid://15148532648"] = {name = "Werewolf", prices = {["default"] = 433.12, ["Fly"] = 923.76, ["Ride"] = 498.65, ["Fly|Ride"] = 514.83, ["Neon|Ride"] = 1881.16, ["Neon|Fly|Ride"] = 1548.75, ["Mega|Fly|Ride"] = 6131.49}},
    ["rbxassetid://86323568215409"] = {name = "Tortoiseshell Guinea Pig", prices = {["default"] = 485.63, ["Ride"] = 576.19, ["Fly|Ride"] = 680.36, ["Neon"] = 8360.64, ["Mega|Fly|Ride"] = 12540.96}},
    ["rbxassetid://5973019152"] = {name = "Robo Dog", prices = {["default"] = 11.8, ["Fly"] = 32.71, ["Ride"] = 18.38, ["Fly|Ride"] = 35.43, ["Neon"] = 92.17, ["Neon|Ride"] = 83.61, ["Neon|Fly|Ride"] = 105, ["Mega|Fly|Ride"] = 616.09}},
    ["rbxassetid://7734928470"] = {name = "Halloween Golden Mummy Cat", prices = {["default"] = 6.57, ["Ride"] = 18.38, ["Fly|Ride"] = 75.26, ["Neon"] = 52.59, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 418.04, ["Mega"] = 697.09, ["Mega|Ride"] = 457.76, ["Mega|Fly|Ride"] = 471.35}},
    ["rbxassetid://137429532189183"] = {name = "Fire Stallion", prices = {["default"] = 3.29, ["Ride"] = 23.55, ["Fly|Ride"] = 99.31, ["Neon"] = 18.04, ["Neon|Fly"] = 111.72, ["Neon|Ride"] = 31.2, ["Neon|Fly|Ride"] = 70.03, ["Mega"] = 152.03, ["Mega|Ride"] = 157.4, ["Mega|Fly|Ride"] = 334.69}},
    ["rbxassetid://7215324578"] = {name = "Axolotl", prices = {["default"] = 28.88, ["Fly"] = 41.32, ["Ride"] = 39.38, ["Fly|Ride"] = 86.76, ["Neon|Ride"] = 249.38, ["Neon|Fly|Ride"] = 187.01, ["Mega|Fly|Ride"] = 706.74}},
    ["rbxassetid://111805565268081"] = {name = "Black Widow", prices = {["default"] = 29.46, ["Ride"] = 65.63, ["Fly|Ride"] = 616.69, ["Neon"] = 348.99, ["Neon|Ride"] = 406.88, ["Neon|Fly|Ride"] = 695.63, ["Mega|Fly|Ride"] = 1260.57}},
    ["rbxassetid://103653773461193"] = {name = "Sunglider", prices = {["default"] = 11.75, ["Fly"] = 52.5, ["Ride"] = 27.57, ["Fly|Ride"] = 68.99, ["Neon"] = 59.69, ["Neon|Fly"] = 119.16, ["Neon|Ride"] = 85.76, ["Neon|Fly|Ride"] = 154.76, ["Mega"] = 656.25, ["Mega|Ride"] = 295.32, ["Mega|Fly|Ride"] = 359.78}},
    ["rbxassetid://6498256069"] = {name = "Shark", prices = {["default"] = 30.19, ["Fly"] = 111.82, ["Ride"] = 36.69, ["Fly|Ride"] = 89.87, ["Neon"] = 209.03, ["Neon|Ride"] = 193.6, ["Neon|Fly|Ride"] = 163.52, ["Mega"] = 2100, ["Mega|Ride"] = 1201.03, ["Mega|Fly|Ride"] = 975.02}},
    ["rbxassetid://8663440945"] = {name = "Lunar Gold Tiger", prices = {["default"] = 2.43, ["Fly"] = 26.25, ["Ride"] = 14.39, ["Fly|Ride"] = 41.99, ["Neon"] = 34.29, ["Neon|Ride"] = 20.91, ["Neon|Fly|Ride"] = 103.69, ["Mega"] = 247.15, ["Mega|Ride"] = 461.94, ["Mega|Fly|Ride"] = 357.42}},
    ["rbxassetid://94185217299816"] = {name = "Dracula Parrot", prices = {["default"] = 5.25, ["Fly"] = 38.53, ["Ride"] = 27.46, ["Fly|Ride"] = 73.17, ["Neon"] = 19.85, ["Neon|Fly"] = 154.76, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 98.25, ["Mega"] = 230.98, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 230.98}},
    ["rbxassetid://4621220431"] = {name = "Golden Rat", prices = {["default"] = 32.41, ["Fly"] = 45.94, ["Ride"] = 49.13, ["Fly|Ride"] = 78.75, ["Neon"] = 417.62, ["Neon|Ride"] = 223.55, ["Neon|Fly|Ride"] = 240.19, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://11506045996"] = {name = "Strawberry Shortcake Bat Dragon", prices = {["default"] = 1756.91, ["Fly"] = 2299.19, ["Ride"] = 1771.85, ["Fly|Ride"] = 1775.82, ["Neon"] = 6621.76, ["Neon|Ride"] = 5190.92, ["Neon|Fly|Ride"] = 4081.88, ["Mega|Fly|Ride"] = 14003.07}},
    ["rbxassetid://11758583912"] = {name = "Winged Tiger", prices = {["default"] = 418.69, ["Fly"] = 558.02, ["Ride"] = 471.19, ["Fly|Ride"] = 459.38, ["Neon"] = 3079.92, ["Neon|Ride"] = 2369.21, ["Neon|Fly|Ride"] = 1704.94, ["Mega|Fly|Ride"] = 7627.01}},
    ["rbxassetid://101160794933271"] = {name = "Matcha Cat", prices = {["default"] = 250.67, ["Ride"] = 262.5, ["Fly|Ride"] = 360.94, ["Neon"] = 1337.72, ["Neon|Ride"] = 1575, ["Neon|Fly|Ride"] = 1311.19, ["Mega|Fly|Ride"] = 5475.19}},
    ["rbxassetid://13892790514"] = {name = "Urban Egg", prices = {["default"] = 44.63}},
    ["rbxassetid://13104109574"] = {name = "Spinosaurus", prices = {["default"] = 39.38, ["Fly"] = 65.63, ["Ride"] = 46.19, ["Fly|Ride"] = 78.75, ["Neon"] = 288.75, ["Neon|Ride"] = 165.04, ["Neon|Fly|Ride"] = 418.98, ["Mega"] = 1217.2, ["Mega|Ride"] = 1463.13, ["Mega|Fly|Ride"] = 662.6}},
    ["rbxassetid://4115248712"] = {name = "Shadow Dragon", prices = {["default"] = 29676.63, ["Fly"] = 20998.69, ["Ride"] = 34644.62, ["Fly|Ride"] = 15748.69, ["Neon|Fly|Ride"] = 36710.63, ["Mega|Fly|Ride"] = 89250}},
    ["rbxassetid://71457697470071"] = {name = "Arctic Dusk Dragon", prices = {["default"] = 186.38, ["Fly"] = 217.88, ["Ride"] = 196.88, ["Fly|Ride"] = 298.73, ["Neon"] = 735.32, ["Neon|Fly"] = 794.28, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 603.74, ["Mega"] = 3470.73, ["Mega|Ride"] = 4041.33, ["Mega|Fly|Ride"] = 2196.87}},
    ["rbxassetid://8566683457"] = {name = "Giant Gold Scarab", prices = {["default"] = 262.5, ["Ride"] = 249.38, ["Fly|Ride"] = 262.5, ["Neon|Fly|Ride"] = 1694.13}},
    ["rbxassetid://16116063171"] = {name = "Rainbow Dragon", prices = {["default"] = 94.39, ["Ride"] = 98.44, ["Fly|Ride"] = 126.99, ["Neon"] = 494.27, ["Neon|Ride"] = 356.76, ["Neon|Fly|Ride"] = 397.14, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 2129.61}},
    ["rbxassetid://9938967130"] = {name = "Black Chow-Chow", prices = {["default"] = 12.5, ["Fly"] = 27.19, ["Ride"] = 28.88, ["Fly|Ride"] = 125.99, ["Neon"] = 98.76, ["Neon|Ride"] = 137.39, ["Neon|Fly|Ride"] = 262.5, ["Mega|Ride"] = 391.8}},
    ["rbxassetid://116467943923352"] = {name = "Haetae", prices = {["default"] = 3541.41, ["Ride"] = 4188.19, ["Fly|Ride"] = 4062.19, ["Neon|Ride"] = 21598.67, ["Neon|Fly|Ride"] = 13125, ["Mega|Fly|Ride"] = 76639.85}},
    ["rbxassetid://6531232495"] = {name = "Peacock", prices = {["default"] = 24.2, ["Fly"] = 47.25, ["Ride"] = 30.17, ["Fly|Ride"] = 44.1, ["Neon"] = 105, ["Neon|Ride"] = 139.13, ["Neon|Fly|Ride"] = 150.93, ["Mega|Fly|Ride"] = 570.94}},
    ["rbxassetid://12557346746"] = {name = "Naga Dragon", prices = {["default"] = 41.82, ["Fly"] = 54.29, ["Ride"] = 45.85, ["Fly|Ride"] = 83.62, ["Neon|Ride"] = 271.73, ["Neon|Fly|Ride"] = 140.05, ["Mega|Fly|Ride"] = 1693.92}},
    ["rbxassetid://127697654557674"] = {name = "Candicorn", prices = {["default"] = 536.82, ["Fly"] = 692.91, ["Ride"] = 589.18, ["Fly|Ride"] = 651.63, ["Neon"] = 1575, ["Neon|Ride"] = 1501.4, ["Neon|Fly|Ride"] = 1178.62, ["Mega|Fly|Ride"] = 3856.13}},
    ["rbxassetid://4281674580"] = {name = "King Bee", prices = {["default"] = 11.34, ["Fly"] = 22.98, ["Ride"] = 20.98, ["Fly|Ride"] = 36.37, ["Neon"] = 63.05, ["Neon|Fly"] = 125.42, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 105, ["Mega|Fly|Ride"] = 416.95}},
    ["rbxassetid://17822543288"] = {name = "Blue Betta Fish", prices = {["default"] = 12.55, ["Ride"] = 36.6, ["Fly|Ride"] = 135.85, ["Neon"] = 38.89, ["Neon|Ride"] = 111.57, ["Mega"] = 415.96}},
    ["rbxassetid://102300026415493"] = {name = "Moose Calf", prices = {["default"] = 56.45, ["Ride"] = 122.07, ["Fly|Ride"] = 165.38, ["Neon"] = 497.44, ["Neon|Ride"] = 606.16, ["Neon|Fly|Ride"] = 813.75, ["Mega|Fly|Ride"] = 2966.99}},
    ["rbxassetid://78419574214060"] = {name = "Christmas Spirit", prices = {["default"] = 22.32, ["Fly"] = 90.09, ["Ride"] = 74.02, ["Fly|Ride"] = 223.67, ["Neon"] = 50.65, ["Neon|Ride"] = 83.43, ["Neon|Fly|Ride"] = 157.4, ["Mega"] = 274.98, ["Mega|Fly"] = 523.69, ["Mega|Ride"] = 227.51, ["Mega|Fly|Ride"] = 349.13}},
    ["rbxassetid://130642623661179"] = {name = "Cryptid", prices = {["default"] = 3025.83, ["Ride"] = 3631.81, ["Fly|Ride"] = 2940, ["Neon"] = 9404.69, ["Neon|Ride"] = 16938.92, ["Neon|Fly|Ride"] = 7218.74, ["Mega"] = 62704.76, ["Mega|Fly|Ride"] = 37416.2}},
    ["rbxassetid://101130894252942"] = {name = "Peach Owl", prices = {["default"] = 36.6, ["Fly"] = 210, ["Ride"] = 44.23, ["Fly|Ride"] = 98.25, ["Neon"] = 154.39, ["Neon|Ride"] = 223.13, ["Neon|Fly|Ride"] = 280.05, ["Mega|Fly|Ride"] = 892.5}},
    ["rbxassetid://4440866649"] = {name = "Owl", prices = {["default"] = 7697.31, ["Fly"] = 7875, ["Ride"] = 7804.13, ["Fly|Ride"] = 6168.75, ["Neon|Ride"] = 17985.19, ["Neon|Fly|Ride"] = 13122.38, ["Mega|Fly|Ride"] = 61172.68}},
    ["rbxassetid://6836687169"] = {name = "Golden Griffin", prices = {["default"] = 2.61, ["Fly"] = 17.07, ["Ride"] = 13.13, ["Fly|Ride"] = 23.89, ["Neon"] = 22.32, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 40.78, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 167.23, ["Mega|Ride"] = 195.44, ["Mega|Fly|Ride"] = 209.03}},
    ["rbxassetid://76198828333546"] = {name = "Hippogriff", prices = {["default"] = 16.73, ["Fly"] = 35.4, ["Ride"] = 27.19, ["Fly|Ride"] = 43.79, ["Neon|Ride"] = 280.88, ["Neon|Fly|Ride"] = 513.19, ["Mega|Ride"] = 1335.49, ["Mega|Fly|Ride"] = 923.87}},
    ["rbxassetid://112567270488274"] = {name = "Crystal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://10695038557"] = {name = "Maneki-Neko", prices = {["default"] = 9.55, ["Ride"] = 28.88, ["Fly|Ride"] = 91.88, ["Neon"] = 62.99, ["Neon|Ride"] = 153.57, ["Neon|Fly|Ride"] = 229.82, ["Mega|Ride"] = 767.1, ["Mega|Fly|Ride"] = 697.09}},
    ["rbxassetid://16911441596"] = {name = "Royal Capuchin Monkey", prices = {["default"] = 26.17, ["Fly"] = 259.34, ["Ride"] = 49.13, ["Fly|Ride"] = 131.25, ["Neon"] = 160.96, ["Neon|Ride"] = 160.96, ["Neon|Fly|Ride"] = 222.7, ["Mega"] = 735, ["Mega|Ride"] = 1672.14, ["Mega|Fly|Ride"] = 905.63}},
    ["rbxassetid://6963387165"] = {name = "Cobra", prices = {["default"] = 12.28, ["Fly"] = 20.89, ["Ride"] = 19.85, ["Fly|Ride"] = 33.46, ["Neon"] = 123.59, ["Neon|Ride"] = 96.16, ["Neon|Fly|Ride"] = 126.07, ["Mega"] = 2508.2, ["Mega|Fly|Ride"] = 616.69}},
    ["rbxassetid://3409444171"] = {name = "Safari Egg", prices = {["default"] = 8888.24}},
    ["rbxassetid://3743740864"] = {name = "Jungle Egg", prices = {["default"] = 2688.74}},
    ["rbxassetid://10321884333"] = {name = "Japan Egg", prices = {["default"] = 26.25}},
    ["rbxassetid://11109117895"] = {name = "Diamond Amazon", prices = {["default"] = 176.59, ["Fly"] = 418.04, ["Fly|Ride"] = 341.25, ["Neon|Fly|Ride"] = 1783.97, ["Mega|Fly|Ride"] = 5574.47}},
    ["rbxassetid://102144672439627"] = {name = "Berry Cool Cube", prices = {["default"] = 17.98, ["Fly"] = 129.61, ["Ride"] = 41.58, ["Fly|Ride"] = 98.44, ["Neon"] = 105.52, ["Neon|Ride"] = 105, ["Mega"] = 801.6, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 555.19}},
    ["rbxassetid://17183502626"] = {name = "Garden Egg", prices = {["default"] = 14.44}},
    ["rbxassetid://16722909609"] = {name = "Striped Eggy", prices = {["default"] = 5.25, ["Neon"] = 70.88, ["Neon|Ride"] = 181.85, ["Mega"] = 1050, ["Mega|Fly|Ride"] = 836.08}},
    ["rbxassetid://4440866155"] = {name = "Farm Egg", prices = {["default"] = 2357.25}},
    ["rbxassetid://88361277330582"] = {name = "Naughty Mistletroll", prices = {["default"] = 145.59, ["Ride"] = 184.78, ["Fly|Ride"] = 262.5, ["Neon"] = 369.55, ["Neon|Ride"] = 616.69, ["Neon|Fly|Ride"] = 840, ["Mega|Fly|Ride"] = 1750.52}},
    ["rbxassetid://12778919221"] = {name = "Yule Log Dog", prices = {["default"] = 98.44, ["Ride"] = 105, ["Fly|Ride"] = 417.01, ["Neon"] = 770.18, ["Neon|Ride"] = 549.51, ["Neon|Fly|Ride"] = 897.73, ["Mega"] = 1385.79, ["Mega|Ride"] = 2090.17, ["Mega|Fly|Ride"] = 1385.79}},
    ["rbxassetid://13104112588"] = {name = "Owlbear", prices = {["default"] = 140.41, ["Fly"] = 279.05, ["Ride"] = 183.75, ["Fly|Ride"] = 199.5, ["Neon"] = 820.32, ["Neon|Ride"] = 671.98, ["Neon|Fly|Ride"] = 826.88, ["Mega|Fly|Ride"] = 2936.07}},
    ["rbxassetid://11192035130"] = {name = "Undead Jousting Horse", prices = {["default"] = 935.5, ["Fly"] = 2508.2, ["Ride"] = 1050, ["Fly|Ride"] = 1097.97, ["Neon|Fly|Ride"] = 4542.98, ["Mega|Fly|Ride"] = 20901.59}},
    ["rbxassetid://106575933009346"] = {name = "Fairytale Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://96044273915258"] = {name = "Endangered Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://129993159377616"] = {name = "Peahen", prices = {["default"] = 15.75, ["Fly"] = 81.53, ["Ride"] = 39.38, ["Fly|Ride"] = 86.63, ["Neon"] = 132.74, ["Neon|Ride"] = 154.76, ["Neon|Fly|Ride"] = 392.65, ["Mega"] = 923.87, ["Mega|Fly|Ride"] = 785.91}},
    ["rbxassetid://12732812236"] = {name = "Tio De Nadal", prices = {["default"] = 538.13, ["Fly"] = 2100, ["Ride"] = 551.25, ["Fly|Ride"] = 745.5, ["Neon|Fly|Ride"] = 2362.5}},
    ["rbxassetid://13936755787"] = {name = "Wrapped Doll", prices = {["default"] = 45.94}},
    ["rbxassetid://136441478335419"] = {name = "Emberlight", prices = {["default"] = 10.9, ["Fly"] = 144.38, ["Ride"] = 26.57, ["Fly|Ride"] = 98.44, ["Neon"] = 60.62, ["Neon|Ride"] = 154.74, ["Neon|Fly|Ride"] = 279.05, ["Mega"] = 393.37, ["Mega|Ride"] = 385.72, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://17120184484"] = {name = "Rosy Maple Moth", prices = {["default"] = 6.57, ["Fly"] = 346.42, ["Ride"] = 23.67, ["Fly|Ride"] = 72.19, ["Neon"] = 52.24, ["Neon|Ride"] = 69.57, ["Neon|Fly|Ride"] = 202.18, ["Mega|Ride"] = 385.72, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://15932251755"] = {name = "Royal Desert Egg", prices = {["default"] = 59.07}},
    ["rbxassetid://8143039289"] = {name = "Golden Walrus", prices = {["default"] = 27.57, ["Ride"] = 26.23, ["Fly|Ride"] = 62.37, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 221.74, ["Mega|Ride"] = 1185.14, ["Mega|Fly|Ride"] = 1232.2}},
    ["rbxassetid://12187391973"] = {name = "Firefly", prices = {["default"] = 15.69, ["Fly"] = 35.81, ["Ride"] = 26.24, ["Fly|Ride"] = 76.23, ["Neon"] = 138.59, ["Neon|Fly"] = 240.21, ["Neon|Ride"] = 261.29, ["Neon|Fly|Ride"] = 274.32, ["Mega"] = 1394.15, ["Mega|Ride"] = 955.21, ["Mega|Fly|Ride"] = 853.13}},
    ["rbxassetid://3743647944"] = {name = "Parrot", prices = {["default"] = 5248.95, ["Fly"] = 11147.88, ["Ride"] = 6054.57, ["Fly|Ride"] = 4921.88, ["Neon|Fly|Ride"] = 9709.88, ["Mega|Fly|Ride"] = 35437.5}},
    ["rbxassetid://128454622445076"] = {name = "Dimension Drifter", prices = {["default"] = 10.5, ["Fly"] = 31.18, ["Ride"] = 24.2, ["Fly|Ride"] = 105, ["Neon"] = 62.71, ["Neon|Fly"] = 136.28, ["Neon|Ride"] = 85.24, ["Neon|Fly|Ride"] = 154.76, ["Mega"] = 349.08, ["Mega|Ride"] = 320.81, ["Mega|Fly|Ride"] = 454.65}},
    ["rbxassetid://15931761708"] = {name = "Desert Egg", prices = {["default"] = 17.07}},
    ["rbxassetid://17747001377"] = {name = "Majestic Pony", prices = {["default"] = 103.69, ["Fly"] = 369.97, ["Ride"] = 131.25, ["Fly|Ride"] = 157.5, ["Neon"] = 254.91, ["Neon|Ride"] = 347.71, ["Neon|Fly|Ride"] = 475.13, ["Mega|Fly|Ride"] = 1443.75}},
    ["rbxassetid://94487786469241"] = {name = "Vanilla Penguin", prices = {["default"] = 50.93, ["Fly"] = 137.95, ["Ride"] = 71.01, ["Fly|Ride"] = 127.5, ["Neon"] = 210.77, ["Neon|Ride"] = 380.63, ["Neon|Fly|Ride"] = 454.62, ["Mega|Ride"] = 1339.61, ["Mega|Fly|Ride"] = 1162.14}},
    ["rbxassetid://6498256211"] = {name = "Octopus", prices = {["default"] = 17.05, ["Fly"] = 70.71, ["Ride"] = 32.82, ["Fly|Ride"] = 63.1, ["Neon"] = 140.05, ["Neon|Ride"] = 115.33, ["Neon|Fly|Ride"] = 171.94, ["Mega|Ride"] = 537.2, ["Mega|Fly|Ride"] = 464.62}},
    ["rbxassetid://110654583245787"] = {name = "Sea Turtle", prices = {["default"] = 4.2, ["Fly"] = 32.55, ["Ride"] = 19.69, ["Fly|Ride"] = 53.13, ["Neon"] = 28.23, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 126.18, ["Mega"] = 254.02, ["Mega|Ride"] = 162.88, ["Mega|Fly|Ride"] = 242.82}},
    ["rbxassetid://8596147681"] = {name = "Squid", prices = {["default"] = 8.85, ["Fly"] = 125.42, ["Ride"] = 27.57, ["Fly|Ride"] = 72.75, ["Neon"] = 82.58, ["Neon|Ride"] = 55.84, ["Neon|Fly|Ride"] = 149.63, ["Mega"] = 320.85, ["Mega|Ride"] = 419.99, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://9226723356"] = {name = "Winged Horse", prices = {["default"] = 14.23, ["Fly"] = 21, ["Ride"] = 26.25, ["Fly|Ride"] = 42, ["Neon"] = 208.69, ["Neon|Fly"] = 209.03, ["Neon|Ride"] = 102.43, ["Neon|Fly|Ride"] = 140.03, ["Mega|Fly|Ride"] = 603.75}},
    ["rbxassetid://4733386633"] = {name = "Aussie Egg", prices = {["default"] = 181.13}},
    ["rbxassetid://121951206021245"] = {name = "Kiwi Kiwi", prices = {["default"] = 18.82, ["Fly"] = 123.56, ["Ride"] = 98.44, ["Neon"] = 95.82, ["Neon|Ride"] = 390.88, ["Mega"] = 1349.21, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 834}},
    ["rbxassetid://9602676771"] = {name = "Diamond Albatross", prices = {["default"] = 124.69, ["Ride"] = 375.2, ["Neon|Ride"] = 523.69}},
    ["rbxassetid://79965389436178"] = {name = "Sushi Penguin", prices = {["default"] = 36.6, ["Ride"] = 92.54, ["Fly|Ride"] = 162.58, ["Neon"] = 144.38, ["Neon|Ride"] = 275.63, ["Neon|Fly|Ride"] = 400.75, ["Mega"] = 1183.88, ["Mega|Ride"] = 1203.95, ["Mega|Fly|Ride"] = 958.13}},
    ["rbxassetid://126930507653265"] = {name = "Grim Dragon", prices = {["default"] = 623.44, ["Fly"] = 731.57, ["Ride"] = 590.62, ["Fly|Ride"] = 597.19, ["Neon"] = 2215.58, ["Neon|Ride"] = 2100, ["Neon|Fly|Ride"] = 1837.5, ["Mega|Fly|Ride"] = 7545.62}},
    ["rbxassetid://87328715505907"] = {name = "Silverback Gorilla", prices = {["default"] = 209.01, ["Ride"] = 262.5, ["Fly|Ride"] = 262.16, ["Neon"] = 1148.41, ["Neon|Fly"] = 3388.25, ["Neon|Ride"] = 1059.73, ["Neon|Fly|Ride"] = 1059.73, ["Mega|Ride"] = 4041.89, ["Mega|Fly|Ride"] = 3388.25}},
    ["rbxassetid://12733311267"] = {name = "Fool Egg", prices = {["default"] = 76.13}},
    ["rbxassetid://139472202653768"] = {name = "Admin Abuse Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://8938702589"] = {name = "Hawk", prices = {["default"] = 8.08, ["Fly"] = 23.63, ["Ride"] = 21.63, ["Fly|Ride"] = 46.19, ["Neon"] = 80.07, ["Neon|Ride"] = 116.02, ["Neon|Fly|Ride"] = 124.69, ["Mega|Ride"] = 308.31, ["Mega|Fly|Ride"] = 379.32}},
    ["rbxassetid://8938703243"] = {name = "Fallow Deer", prices = {["default"] = 315, ["Fly"] = 600.08, ["Ride"] = 328.13, ["Fly|Ride"] = 426.57, ["Neon"] = 1176.81, ["Neon|Ride"] = 916.13, ["Neon|Fly|Ride"] = 826.88, ["Mega|Fly|Ride"] = 3937.5}},
    ["rbxassetid://4822753124"] = {name = "Diamond Egg", prices = {["default"] = 18.38}},
    ["rbxassetid://114823420678686"] = {name = "Dragonfruit Fox", prices = {["default"] = 78.39, ["Fly"] = 178.12, ["Ride"] = 154.66, ["Fly|Ride"] = 248.3, ["Neon"] = 484.87, ["Neon|Fly"] = 1266.65, ["Neon|Ride"] = 486.94, ["Neon|Fly|Ride"] = 446.25, ["Mega"] = 2481.04, ["Mega|Ride"] = 2340.99, ["Mega|Fly|Ride"] = 1770.09}},
    ["rbxassetid://102844319137806"] = {name = "Pineapple Owl", prices = {["default"] = 133.71, ["Ride"] = 135.87, ["Fly|Ride"] = 291.38, ["Neon|Ride"] = 997.5, ["Neon|Fly|Ride"] = 700.07}},
    ["rbxassetid://82296650763619"] = {name = "Angus Bull", prices = {["default"] = 5.08, ["Ride"] = 17.07, ["Fly|Ride"] = 85.72, ["Neon"] = 33.46, ["Neon|Ride"] = 39.73, ["Neon|Fly|Ride"] = 166.69, ["Mega"] = 240.19, ["Mega|Ride"] = 506.98, ["Mega|Fly|Ride"] = 523.68}},
    ["rbxassetid://12917347755"] = {name = "Sunrise Duckling", prices = {["default"] = 13, ["Fly"] = 42, ["Ride"] = 26.25, ["Fly|Ride"] = 104.5, ["Neon"] = 91.98, ["Neon|Ride"] = 154.76, ["Neon|Fly|Ride"] = 195.44, ["Mega|Ride"] = 731.57, ["Mega|Fly|Ride"] = 616.69}},
    ["rbxassetid://139217275750567"] = {name = "Winter Buck", prices = {["default"] = 13.12, ["Fly"] = 140.05, ["Ride"] = 53.28, ["Fly|Ride"] = 142.12, ["Neon"] = 164.07, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 184.78, ["Mega"] = 328.13, ["Mega|Ride"] = 353.91, ["Mega|Fly|Ride"] = 526.74}},
    ["rbxassetid://114331718573822"] = {name = "Mochi Meow", prices = {["default"] = 4.17, ["Fly"] = 98.25, ["Ride"] = 47.24, ["Fly|Ride"] = 261.29, ["Neon"] = 19.11, ["Neon|Fly"] = 69.57, ["Neon|Ride"] = 56.44, ["Neon|Fly|Ride"] = 154.88, ["Mega"] = 171.3, ["Mega|Fly"] = 183.74, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://112560568221286"] = {name = "Strawberry Penguin", prices = {["default"] = 249.37, ["Fly"] = 418.04, ["Ride"] = 261.19, ["Fly|Ride"] = 279.05, ["Neon|Ride"] = 1246.88, ["Neon|Fly|Ride"] = 1713.52, ["Mega|Fly|Ride"] = 6270.49}},
    ["rbxassetid://116818749091454"] = {name = "Dango Penguins", prices = {["default"] = 90.56, ["Fly"] = 1049.9, ["Ride"] = 136.5, ["Fly|Ride"] = 157.5, ["Neon"] = 420, ["Neon|Ride"] = 479.06, ["Neon|Fly|Ride"] = 459.38, ["Mega"] = 1713.95, ["Mega|Ride"] = 1983.58, ["Mega|Fly|Ride"] = 1709.77}},
    ["rbxassetid://12480100169"] = {name = "Tree Kangaroo", prices = {["default"] = 72.19, ["Fly"] = 154.67, ["Ride"] = 77.44, ["Fly|Ride"] = 111.84, ["Neon"] = 554.95, ["Neon|Ride"] = 367.5, ["Neon|Fly|Ride"] = 430.5, ["Mega"] = 1601.75, ["Mega|Ride"] = 1647.95, ["Mega|Fly|Ride"] = 1365}},
    ["rbxassetid://75106733244906"] = {name = "Golden Hummingbird", prices = {["default"] = 15.69, ["Fly"] = 52.5, ["Ride"] = 50.18, ["Fly|Ride"] = 125.42, ["Neon"] = 209.03, ["Neon|Ride"] = 586.66, ["Neon|Fly|Ride"] = 487.02, ["Mega"] = 1115.12, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://76354526914534"] = {name = "Frostclaw", prices = {["default"] = 14.43, ["Ride"] = 32.23, ["Fly|Ride"] = 95.48, ["Neon"] = 111.57, ["Neon|Ride"] = 128.63, ["Neon|Fly|Ride"] = 209.03, ["Mega"] = 418.04, ["Mega|Fly"] = 525, ["Mega|Ride"] = 315.15, ["Mega|Fly|Ride"] = 554.88}},
    ["rbxassetid://121712578077668"] = {name = "Blue Whale", prices = {["default"] = 2.61, ["Fly"] = 53.59, ["Ride"] = 15.68, ["Fly|Ride"] = 30.32, ["Neon"] = 18.8, ["Neon|Ride"] = 23.6, ["Neon|Fly|Ride"] = 140.04, ["Mega"] = 173.51, ["Mega|Ride"] = 168, ["Mega|Fly|Ride"] = 213.94}},
    ["rbxassetid://76035105070441"] = {name = "Fairy Bat Dragon", prices = {["default"] = 971.22, ["Fly"] = 1114.97, ["Ride"] = 871.56, ["Fly|Ride"] = 934.49, ["Neon"] = 3002.54, ["Neon|Ride"] = 2625, ["Neon|Fly|Ride"] = 2218.13, ["Mega|Fly|Ride"] = 6562.5}},
    ["rbxassetid://105346917979221"] = {name = "Aurora Fox", prices = {["default"] = 211.47, ["Fly"] = 494.27, ["Ride"] = 223.13, ["Fly|Ride"] = 282.19, ["Neon|Ride"] = 836.08, ["Neon|Fly|Ride"] = 1005.38, ["Mega"] = 10450.8, ["Mega|Fly|Ride"] = 2829.05}},
    ["rbxassetid://120475294381736"] = {name = "Glormy Hound", prices = {["default"] = 78.73, ["Ride"] = 110.25, ["Fly|Ride"] = 190.32, ["Neon"] = 250.64, ["Neon|Ride"] = 319.55, ["Neon|Fly|Ride"] = 329.95, ["Mega"] = 1640.63, ["Mega|Ride"] = 1672.14, ["Mega|Fly|Ride"] = 1531.31}},
    ["rbxassetid://15570696642"] = {name = "Glacier Kitsune", prices = {["default"] = 131.25, ["Fly"] = 227.07, ["Ride"] = 137.82, ["Fly|Ride"] = 180.36, ["Neon"] = 668.87, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 616.67, ["Mega"] = 10450.8, ["Mega|Fly|Ride"] = 2713.05}},
    ["rbxassetid://16548792521"] = {name = "Golden Hamster", prices = {["default"] = 18.38, ["Ride"] = 27.57, ["Fly|Ride"] = 68.25, ["Neon"] = 157.49, ["Neon|Ride"] = 140.05, ["Neon|Fly|Ride"] = 262.5, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 770.28}},
    ["rbxassetid://12935498875"] = {name = "Field Mouse", prices = {["default"] = 213.94, ["Ride"] = 316.32, ["Neon"] = 1324.13, ["Neon|Ride"] = 1335.63, ["Neon|Fly|Ride"] = 1051.32, ["Mega"] = 5244.75, ["Mega|Fly|Ride"] = 3886.19}},
    ["rbxassetid://16548793509"] = {name = "Diamond Hamster", prices = {["default"] = 89.88, ["Ride"] = 108.71, ["Fly|Ride"] = 83.62, ["Neon|Ride"] = 461.94, ["Neon|Fly|Ride"] = 568.54, ["Mega|Fly|Ride"] = 1732.5}},
    ["rbxassetid://78823655016197"] = {name = "Jekyll Hydra", prices = {["default"] = 1160.45, ["Ride"] = 1043.91, ["Fly|Ride"] = 1355.81, ["Neon"] = 13125, ["Neon|Ride"] = 3762.3, ["Neon|Fly|Ride"] = 4459.37, ["Mega"] = 50163.81, ["Mega|Fly|Ride"] = 22974.02}},
    ["rbxassetid://96735424372947"] = {name = "Glormy Dolphin", prices = {["default"] = 9.98, ["Fly"] = 48.2, ["Ride"] = 30.19, ["Fly|Ride"] = 97.23, ["Neon"] = 36.98, ["Neon|Fly"] = 140.05, ["Neon|Ride"] = 52.49, ["Neon|Fly|Ride"] = 174.64, ["Mega"] = 189.95, ["Mega|Ride"] = 261.24, ["Mega|Fly|Ride"] = 437.14}},
    ["rbxassetid://16898331554"] = {name = "Princess Capuchin Monkey", prices = {["default"] = 37.63, ["Fly"] = 92.39, ["Ride"] = 61.42, ["Fly|Ride"] = 140.05, ["Neon"] = 133.11, ["Neon|Ride"] = 202.83, ["Neon|Fly|Ride"] = 413.34, ["Mega"] = 2916.38, ["Mega|Ride"] = 923.87, ["Mega|Fly|Ride"] = 940.59}},
    ["rbxassetid://4315743450"] = {name = "Queen Bee", prices = {["default"] = 68.22, ["Fly"] = 78.4, ["Ride"] = 65.46, ["Fly|Ride"] = 85.68, ["Neon|Ride"] = 410.82, ["Neon|Fly|Ride"] = 353.07, ["Mega|Fly|Ride"] = 1401.65}},
    ["rbxassetid://5067924789"] = {name = "Monkey King", prices = {["default"] = 2681.18, ["Ride"] = 918.75, ["Fly|Ride"] = 842.63, ["Neon|Fly|Ride"] = 4319.44, ["Mega|Fly|Ride"] = 15750}},
    ["rbxassetid://10284283561"] = {name = "Black-Chested Pheasant", prices = {["default"] = 279.01, ["Ride"] = 454.62, ["Fly|Ride"] = 367.5, ["Neon|Ride"] = 1672.14, ["Neon|Fly|Ride"] = 1254.1, ["Mega|Fly|Ride"] = 9084.98}},
    ["rbxassetid://15504845135"] = {name = "Candy Hare", prices = {["default"] = 98.44, ["Fly"] = 209.01, ["Ride"] = 147.79, ["Fly|Ride"] = 198.18, ["Neon"] = 522.47, ["Neon|Ride"] = 429.99, ["Neon|Fly|Ride"] = 471.19, ["Mega"] = 3957.12, ["Mega|Ride"] = 4180.33, ["Mega|Fly|Ride"] = 1833.9}},
    ["rbxassetid://11758575657"] = {name = "Lunar Moon Bear", prices = {["default"] = 5.98, ["Fly"] = 39.38, ["Ride"] = 24.71, ["Fly|Ride"] = 87.94, ["Neon"] = 35.67, ["Neon|Ride"] = 46.2, ["Neon|Fly|Ride"] = 154.76, ["Mega"] = 635.17, ["Mega|Ride"] = 508.59, ["Mega|Fly|Ride"] = 805.77}},
    ["rbxassetid://10318105392"] = {name = "Green Butterfly", prices = {["default"] = 23.63, ["Fly"] = 70.03, ["Ride"] = 48.57, ["Fly|Ride"] = 80.07, ["Neon"] = 209.03, ["Neon|Fly"] = 279.05, ["Neon|Ride"] = 204.79, ["Neon|Fly|Ride"] = 275.63, ["Mega"] = 1808, ["Mega|Fly|Ride"] = 1016.88}},
    ["rbxassetid://84813815094145"] = {name = "Mermicorn", prices = {["default"] = 813.75, ["Fly"] = 894.37, ["Ride"] = 855.44, ["Fly|Ride"] = 942.47, ["Neon|Ride"] = 5250, ["Neon|Fly|Ride"] = 2967.9, ["Mega|Fly|Ride"] = 12780.41}},
    ["rbxassetid://4507163112"] = {name = "Christmas Egg", prices = {["default"] = 761.25}},
    ["rbxassetid://14689005829"] = {name = "Blazing Lion", prices = {["default"] = 4179.82, ["Ride"] = 3774.75, ["Fly|Ride"] = 3281.25, ["Neon|Ride"] = 29953.03, ["Neon|Fly|Ride"] = 13125, ["Mega|Fly|Ride"] = 89180.8}},
    ["rbxassetid://123647431892215"] = {name = "Hero Gibbon", prices = {["default"] = 149.63, ["Fly"] = 408.19, ["Ride"] = 209.03, ["Fly|Ride"] = 380.63, ["Neon"] = 851.82, ["Neon|Ride"] = 1232.2, ["Neon|Fly|Ride"] = 851.82, ["Mega"] = 5852.46, ["Mega|Fly|Ride"] = 4598.36}},
    ["rbxassetid://106457467498193"] = {name = "Scorching Kaijunior", prices = {["default"] = 97.34, ["Ride"] = 122.07, ["Fly|Ride"] = 336, ["Neon|Ride"] = 461.88, ["Neon|Fly|Ride"] = 459.38, ["Mega|Fly|Ride"] = 2230.22}},
    ["rbxassetid://10926054030"] = {name = "Chimera", prices = {["default"] = 14.42, ["Fly"] = 131.25, ["Ride"] = 27.57, ["Fly|Ride"] = 69.57, ["Neon"] = 96.13, ["Neon|Fly"] = 328.13, ["Neon|Ride"] = 92.13, ["Neon|Fly|Ride"] = 140.04, ["Mega"] = 685.59, ["Mega|Ride"] = 836.08, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://9490242683"] = {name = "Golden King Penguin", prices = {["default"] = 8.17, ["Fly"] = 39.38, ["Ride"] = 22.91, ["Fly|Ride"] = 39.38, ["Neon|Ride"] = 154.76, ["Neon|Fly|Ride"] = 279.05, ["Mega"] = 1312.5, ["Mega|Fly|Ride"] = 696.04}},
    ["rbxassetid://17119623510"] = {name = "Mushroom Friend", prices = {["default"] = 16.21, ["Ride"] = 39.38, ["Fly|Ride"] = 105, ["Neon"] = 80.53, ["Neon|Ride"] = 78.15, ["Neon|Fly|Ride"] = 187.69, ["Mega"] = 1170.5, ["Mega|Ride"] = 859.69, ["Mega|Fly|Ride"] = 627.06}},
    ["rbxassetid://17174656536"] = {name = "Golden Tortoise Beetle", prices = {["default"] = 3.92, ["Ride"] = 20.91, ["Fly|Ride"] = 244.44, ["Neon"] = 52.45, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 154.75, ["Mega"] = 210, ["Mega|Ride"] = 288.75, ["Mega|Fly|Ride"] = 357}},
    ["rbxassetid://84310117840681"] = {name = "Super Saru", prices = {["default"] = 18.38, ["Ride"] = 38.06, ["Fly|Ride"] = 127.32, ["Neon"] = 125.42, ["Neon|Ride"] = 292.64, ["Neon|Fly|Ride"] = 313.5, ["Mega"] = 668.87, ["Mega|Ride"] = 472.5}},
    ["rbxassetid://77177643028234"] = {name = "Phantom Dragon", prices = {["default"] = 216.57, ["Fly"] = 293.25, ["Ride"] = 229.25, ["Fly|Ride"] = 306.1, ["Neon"] = 770.28, ["Neon|Ride"] = 681.19, ["Neon|Fly|Ride"] = 677.25, ["Mega"] = 6562.5, ["Mega|Ride"] = 4180.33, ["Mega|Fly|Ride"] = 3344.25}},
    ["rbxassetid://6245080265"] = {name = "Metal Ox", prices = {["default"] = 2.13, ["Fly"] = 15.43, ["Ride"] = 12.55, ["Fly|Ride"] = 27.35, ["Neon"] = 19.87, ["Neon|Fly"] = 92.39, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 52.49, ["Mega"] = 118.13, ["Mega|Ride"] = 195.44, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://3181728194"] = {name = "Unicorn", prices = {["default"] = 31.5, ["Fly"] = 76.53, ["Ride"] = 57.63, ["Fly|Ride"] = 102.42, ["Neon"] = 140.44, ["Neon|Fly"] = 150.94, ["Neon|Ride"] = 139.12, ["Neon|Fly|Ride"] = 206.07, ["Mega"] = 525, ["Mega|Ride"] = 468.93, ["Mega|Fly|Ride"] = 510.57}},
    ["rbxassetid://4708551322"] = {name = "Turtle", prices = {["default"] = 721.88, ["Fly"] = 787.5, ["Ride"] = 761.25, ["Fly|Ride"] = 728.44, ["Neon|Ride"] = 1952.23, ["Neon|Fly|Ride"] = 1509.38, ["Mega|Fly|Ride"] = 3927}},
    ["rbxassetid://5721844281"] = {name = "T-Rex", prices = {["default"] = 27.46, ["Fly"] = 69.3, ["Ride"] = 39.35, ["Fly|Ride"] = 76.11, ["Neon"] = 262.5, ["Neon|Fly"] = 461.94, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 187.69, ["Mega"] = 1575, ["Mega|Fly|Ride"] = 643.12}},
    ["rbxassetid://16127039676"] = {name = "Midnight Dragon", prices = {["default"] = 229.69, ["Fly"] = 349.08, ["Ride"] = 221.82, ["Fly|Ride"] = 303.63, ["Neon"] = 1394.15, ["Neon|Fly|Ride"] = 1030.32, ["Mega|Fly|Ride"] = 4153.15}},
    ["rbxassetid://7734925172"] = {name = "Halloween White Ghost Dragon", prices = {["default"] = 107.45, ["Fly"] = 139.08, ["Ride"] = 106.32, ["Fly|Ride"] = 149.63, ["Neon"] = 459.38, ["Neon|Fly"] = 635.42, ["Neon|Ride"] = 553.18, ["Neon|Fly|Ride"] = 543.37, ["Mega|Fly|Ride"] = 1730.06}},
    ["rbxassetid://18508016126"] = {name = "Bush Elephant", prices = {["default"] = 621.52, ["Ride"] = 602.44, ["Fly|Ride"] = 623.44, ["Neon|Ride"] = 2382.79, ["Neon|Fly|Ride"] = 2399.52, ["Mega|Fly|Ride"] = 7691.8}},
    ["rbxassetid://78218981883168"] = {name = "Coconut Friend", prices = {["default"] = 17.43, ["Ride"] = 47.25, ["Fly|Ride"] = 83.62, ["Neon"] = 68.28, ["Neon|Fly"] = 181.85, ["Neon|Ride"] = 116.24, ["Neon|Fly|Ride"] = 244.84, ["Mega"] = 386.7, ["Mega|Ride"] = 405.57, ["Mega|Fly|Ride"] = 455.12}},
    ["rbxassetid://4184878050"] = {name = "Evil Unicorn", prices = {["default"] = 3693.38, ["Fly"] = 3919.47, ["Ride"] = 3623.3, ["Fly|Ride"] = 2625, ["Neon"] = 13899.57, ["Neon|Fly|Ride"] = 5643.75, ["Mega|Fly|Ride"] = 25058.25}},
    ["rbxassetid://103896000727935"] = {name = "Aestus", prices = {["default"] = 60.38, ["Fly"] = 98.24, ["Ride"] = 91.87, ["Fly|Ride"] = 152.6, ["Neon"] = 394.77, ["Neon|Fly"] = 415.75, ["Neon|Ride"] = 397.15, ["Neon|Fly|Ride"] = 400.32, ["Mega|Fly|Ride"] = 1630.34}},
    ["rbxassetid://9922229151"] = {name = "Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 15.69, ["Ride"] = 17.05, ["Fly|Ride"] = 43.61, ["Neon"] = 19.66, ["Neon|Fly"] = 44.63, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 79.44, ["Mega"] = 146.32, ["Mega|Fly"] = 452.82, ["Mega|Ride"] = 152.57, ["Mega|Fly|Ride"] = 195.44}},
    ["rbxassetid://82820245821381"] = {name = "Temple Friend", prices = {["default"] = 2.5, ["Ride"] = 23.61, ["Neon"] = 19.67, ["Neon|Ride"] = 56.11, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 153.57, ["Mega|Ride"] = 199.5, ["Mega|Fly|Ride"] = 331.45}},
    ["rbxassetid://6404812861"] = {name = "Diamond Ladybug", prices = {["default"] = 32.82, ["Fly"] = 65.63, ["Ride"] = 64.32, ["Fly|Ride"] = 56.45, ["Neon|Ride"] = 265.47, ["Neon|Fly|Ride"] = 240.19, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://107535752953647"] = {name = "Strawberry Tortle", prices = {["default"] = 787.5, ["Ride"] = 885.94, ["Fly|Ride"] = 917.44, ["Neon"] = 6270.49, ["Neon|Fly|Ride"] = 5235.97, ["Mega|Fly|Ride"] = 25081.91}},
    ["rbxassetid://95844539868957"] = {name = "Amethyst Penguin", prices = {["default"] = 4898.75, ["Ride"] = 4947.42, ["Fly|Ride"] = 4462.5}},
    ["rbxassetid://6240249282"] = {name = "Guardian Lion", prices = {["default"] = 16.56, ["Fly"] = 24.54, ["Ride"] = 22.32, ["Fly|Ride"] = 35.44, ["Neon"] = 452.12, ["Neon|Ride"] = 98.24, ["Neon|Fly|Ride"] = 102.37, ["Mega"] = 2508.2, ["Mega|Fly|Ride"] = 555.85}},
    ["rbxassetid://11496077150"] = {name = "Ice Moth Dragon", prices = {["default"] = 13.12, ["Fly"] = 31.49, ["Ride"] = 24.93, ["Fly|Ride"] = 88.92, ["Neon"] = 81.53, ["Neon|Fly"] = 209.03, ["Neon|Ride"] = 77.35, ["Neon|Fly|Ride"] = 136.5, ["Mega"] = 923.64, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 536.83}},
    ["rbxassetid://5862774166"] = {name = "Skele-Rex", prices = {["default"] = 32.82, ["Fly"] = 157.44, ["Ride"] = 45.91, ["Fly|Ride"] = 77.16, ["Neon"] = 420.09, ["Neon|Ride"] = 251.91, ["Neon|Fly|Ride"] = 291.84, ["Mega|Fly|Ride"] = 1132.9}},
    ["rbxassetid://11773429123"] = {name = "Nessie", prices = {["default"] = 196.88, ["Fly"] = 187.06, ["Ride"] = 222.7, ["Fly|Ride"] = 291.89, ["Neon|Ride"] = 1048.69, ["Neon|Fly|Ride"] = 1084.8, ["Mega"] = 10450.8, ["Mega|Fly|Ride"] = 3655.32}},
    ["rbxassetid://121782270350526"] = {name = "Dark Choccybunny", prices = {["default"] = 3.7, ["Ride"] = 65.63, ["Fly|Ride"] = 105, ["Neon"] = 20.9, ["Neon|Fly"] = 70.95, ["Neon|Ride"] = 103.48, ["Neon|Fly|Ride"] = 154.76, ["Mega"] = 142.37, ["Mega|Ride"] = 235.8, ["Mega|Fly|Ride"] = 271.73}},
    ["rbxassetid://129591977577854"] = {name = "Ballet Swan", prices = {["default"] = 183.58, ["Fly"] = 288.72, ["Ride"] = 188.1, ["Fly|Ride"] = 282.19, ["Neon"] = 641.7, ["Neon|Ride"] = 704.45, ["Neon|Fly|Ride"] = 697.09, ["Mega"] = 3470.73, ["Mega|Fly|Ride"] = 2625}},
    ["rbxassetid://9669227320"] = {name = "Zodiac Minion Chick", prices = {["default"] = 2.52, ["Fly"] = 27.77, ["Ride"] = 14.44, ["Fly|Ride"] = 36.38, ["Neon"] = 17.72, ["Neon|Ride"] = 32.58, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 308.36, ["Mega|Ride"] = 437.07, ["Mega|Fly|Ride"] = 380.63}},
    ["rbxassetid://13462536955"] = {name = "Caelum Cervi", prices = {["default"] = 207.84, ["Fly"] = 269.64, ["Ride"] = 190.32, ["Fly|Ride"] = 223.65, ["Neon|Fly|Ride"] = 891.19, ["Mega"] = 10450.8, ["Mega|Fly|Ride"] = 3762.29}},
    ["rbxassetid://10137833794"] = {name = "Green-Chested Pheasant", prices = {["default"] = 8.71, ["Fly"] = 418, ["Ride"] = 25.47, ["Fly|Ride"] = 62.71, ["Neon"] = 123.33, ["Neon|Fly"] = 293.33, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 390.88, ["Mega"] = 547.4, ["Mega|Ride"] = 585.26, ["Mega|Fly|Ride"] = 480.75}},
    ["rbxassetid://16994954002"] = {name = "Brachiosaurus", prices = {["default"] = 2.1, ["Ride"] = 21, ["Fly|Ride"] = 111.57, ["Neon"] = 9.19, ["Neon|Fly"] = 43.32, ["Neon|Ride"] = 35.55, ["Neon|Fly|Ride"] = 69.3, ["Mega"] = 89.25, ["Mega|Fly"] = 418.04, ["Mega|Ride"] = 100.74, ["Mega|Fly|Ride"] = 471.85}},
    ["rbxassetid://121938982134212"] = {name = "Gecko Ducky", prices = {["default"] = 2.1, ["Neon"] = 4.72, ["Mega"] = 21.66, ["Mega|Ride"] = 39.35, ["Mega|Fly|Ride"] = 165.14}},
    ["rbxassetid://17649624018"] = {name = "Kid Goat", prices = {["default"] = 2.63, ["Ride"] = 66.94, ["Fly|Ride"] = 140.05, ["Neon"] = 13.21, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 83.62, ["Mega"] = 67.46, ["Mega|Fly"] = 153976.83, ["Mega|Ride"] = 70.88, ["Mega|Fly|Ride"] = 190.25}},
    ["rbxassetid://4440867127"] = {name = "Chicken", prices = {["default"] = 54.91, ["Fly"] = 131.25, ["Ride"] = 82.25, ["Fly|Ride"] = 138.59, ["Neon"] = 249.38, ["Neon|Ride"] = 288.75, ["Neon|Fly|Ride"] = 354.03, ["Mega|Ride"] = 1311.19, ["Mega|Fly|Ride"] = 1111.99}},
    ["rbxassetid://5721844165"] = {name = "Tasmanian Tiger", prices = {["default"] = 2.1, ["Fly"] = 45.82, ["Ride"] = 18.38, ["Fly|Ride"] = 29.01, ["Neon"] = 5.29, ["Neon|Ride"] = 40.61, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 124.38, ["Mega|Ride"] = 137.71, ["Mega|Fly|Ride"] = 257.25}},
    ["rbxassetid://14146063876"] = {name = "Cockroach", prices = {["default"] = 6.43, ["Ride"] = 59.04, ["Neon"] = 51.95, ["Neon|Ride"] = 98.43, ["Mega"] = 418.04, ["Mega|Ride"] = 551.34, ["Mega|Fly|Ride"] = 641.7}},
    ["rbxassetid://135555287601448"] = {name = "Rubber Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 20.9, ["Neon|Fly|Ride"] = 237.25, ["Mega"] = 23.63, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 154.69}},
    ["rbxassetid://9664487060"] = {name = "Ant", prices = {["default"] = 2.1, ["Fly"] = 16.99, ["Ride"] = 20.9, ["Fly|Ride"] = 35.55, ["Neon"] = 2.1, ["Neon|Fly"] = 20.91, ["Neon|Ride"] = 12.08, ["Neon|Fly|Ride"] = 65.61, ["Mega"] = 15.74, ["Mega|Ride"] = 19.69, ["Mega|Fly|Ride"] = 55.47}},
    ["rbxassetid://3293758505"] = {name = "Otter", prices = {["default"] = 2.1, ["Ride"] = 14.59, ["Fly|Ride"] = 32.65, ["Neon"] = 2.1, ["Neon|Fly"] = 39.35, ["Neon|Ride"] = 14.96, ["Neon|Fly|Ride"] = 41.89, ["Mega"] = 19.87, ["Mega|Ride"] = 34.2, ["Mega|Fly|Ride"] = 83.62}},
    ["rbxassetid://79698905581979"] = {name = "Ms. Muffet", prices = {["default"] = 2.1, ["Ride"] = 33.46, ["Neon"] = 2.1, ["Mega"] = 14.44, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 215.97}},
    ["rbxassetid://13620861015"] = {name = "Flying Fish", prices = {["default"] = 2.1, ["Fly"] = 31.37, ["Ride"] = 11.82, ["Fly|Ride"] = 104.52, ["Neon"] = 6.27, ["Neon|Ride"] = 91.95, ["Neon|Fly|Ride"] = 73.5, ["Mega"] = 22.23, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 70.19, ["Mega|Fly|Ride"] = 104.52}},
    ["rbxassetid://100439668574210"] = {name = "Jiggly Jerboa", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Fly|Ride"] = 140.63, ["Mega"] = 17.05, ["Mega|Ride"] = 70.88, ["Mega|Fly|Ride"] = 418.04}},
    ["rbxassetid://14815828879"] = {name = "Ghost", prices = {["default"] = 2.1, ["Fly"] = 28.23, ["Ride"] = 19.11, ["Fly|Ride"] = 48.49, ["Neon"] = 5.9, ["Neon|Fly"] = 37.96, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 35.43, ["Mega"] = 48.61, ["Mega|Fly"] = 96.15, ["Mega|Ride"] = 62.27, ["Mega|Fly|Ride"] = 92.18}},
    ["rbxassetid://140565380261180"] = {name = "Galapagos Sea Lion", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 26.25, ["Mega"] = 15.74, ["Mega|Ride"] = 46.71, ["Mega|Fly|Ride"] = 111.84}},
    ["rbxassetid://14146188240"] = {name = "Bluebottle Fly", prices = {["default"] = 2.45, ["Fly|Ride"] = 279.05, ["Neon"] = 13.99, ["Mega"] = 118.13, ["Mega|Fly|Ride"] = 209.03}},
    ["rbxassetid://15930540035"] = {name = "Sandfish", prices = {["default"] = 3.71, ["Ride"] = 56.43, ["Neon"] = 30.49}},
    ["rbxassetid://74774507671765"] = {name = "Island Tarsier", prices = {["default"] = 2.1, ["Neon"] = 3.93, ["Neon|Ride"] = 35.44, ["Mega"] = 19.66, ["Mega|Ride"] = 154.76, ["Mega|Fly|Ride"] = 139.91}},
    ["rbxassetid://9678196095"] = {name = "Mouse", prices = {["default"] = 2.05, ["Fly"] = 26.25, ["Ride"] = 14.9, ["Fly|Ride"] = 38.69, ["Neon"] = 2.1, ["Neon|Fly"] = 33.45, ["Neon|Ride"] = 15.78, ["Neon|Fly|Ride"] = 37, ["Mega"] = 12.48, ["Mega|Fly"] = 65.63, ["Mega|Ride"] = 20.94, ["Mega|Fly|Ride"] = 45.09}},
    ["rbxassetid://100695038890951"] = {name = "Basic Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13104111122"] = {name = "Piranha", prices = {["default"] = 3.93, ["Fly"] = 72.19, ["Ride"] = 218.19, ["Neon"] = 36.75, ["Mega"] = 249.79, ["Mega|Ride"] = 349.08}},
    ["rbxassetid://110856597065248"] = {name = "Bakeneko", prices = {["default"] = 2.1, ["Ride"] = 18.02, ["Fly|Ride"] = 39.38, ["Neon"] = 3.7, ["Neon|Ride"] = 30.32, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 26.23, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 88.81}},
    ["rbxassetid://128979941112615"] = {name = "Dirty Ducky", prices = {["default"] = 2.1, ["Ride"] = 70.03, ["Neon"] = 5.92, ["Neon|Fly|Ride"] = 140.05, ["Mega"] = 40.66, ["Mega|Ride"] = 233.63, ["Mega|Fly|Ride"] = 418.04}},
    ["rbxassetid://12479656052"] = {name = "Maleo Bird", prices = {["default"] = 2.1, ["Fly"] = 656.25, ["Ride"] = 32.81, ["Fly|Ride"] = 190.21, ["Neon"] = 8.91, ["Neon|Fly"] = 91.25, ["Neon|Ride"] = 41.82, ["Neon|Fly|Ride"] = 269.64, ["Mega"] = 56.44, ["Mega|Ride"] = 77.44, ["Mega|Fly|Ride"] = 280.26}},
    ["rbxassetid://3200646599"] = {name = "Cat", prices = {["default"] = 2.1, ["Fly"] = 12.39, ["Ride"] = 12.65, ["Fly|Ride"] = 20.57, ["Neon"] = 2.1, ["Neon|Fly"] = 14.32, ["Neon|Ride"] = 11.79, ["Neon|Fly|Ride"] = 28.23, ["Mega"] = 15.85, ["Mega|Ride"] = 18.47, ["Mega|Fly|Ride"] = 34.21}},
    ["rbxassetid://12479810452"] = {name = "Bali Starling", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 19.65, ["Fly|Ride"] = 40.69, ["Neon"] = 15.68, ["Neon|Ride"] = 106.04, ["Neon|Fly|Ride"] = 62.71, ["Mega"] = 78.4, ["Mega|Ride"] = 164.07, ["Mega|Fly|Ride"] = 200.45}},
    ["rbxassetid://9982819219"] = {name = "Dugong", prices = {["default"] = 2.1, ["Fly"] = 112.88, ["Neon"] = 23.08, ["Neon|Ride"] = 89.88, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 276.82, ["Mega|Ride"] = 279.24, ["Mega|Fly|Ride"] = 332.35}},
    ["rbxassetid://3181727229"] = {name = "Buffalo", prices = {["default"] = 2.1, ["Fly"] = 14.26, ["Ride"] = 13.12, ["Neon"] = 2.1, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 13.79, ["Neon|Fly|Ride"] = 36.37, ["Mega"] = 15.89, ["Mega|Fly"] = 156.19, ["Mega|Ride"] = 41.48, ["Mega|Fly|Ride"] = 123.38}},
    ["rbxassetid://99694153348188"] = {name = "Urchin", prices = {["default"] = 6.57, ["Ride"] = 22.32, ["Neon"] = 3.93, ["Neon|Fly"] = 77.35, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 105, ["Mega"] = 54.64, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 308.36}},
    ["rbxassetid://84089584046947"] = {name = "Blue Butterfly", prices = {["default"] = 2.1, ["Ride"] = 28.23, ["Fly|Ride"] = 131.25, ["Neon"] = 3.91, ["Neon|Ride"] = 81.53, ["Neon|Fly|Ride"] = 308.05, ["Mega"] = 26.36, ["Mega|Ride"] = 154.76, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://124485808787576"] = {name = "Tegu", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 31.2, ["Neon"] = 2.1, ["Neon|Fly"] = 40.69, ["Neon|Ride"] = 33.64, ["Neon|Fly|Ride"] = 39.05, ["Mega"] = 13.13, ["Mega|Ride"] = 50.82, ["Mega|Fly|Ride"] = 187.78}},
    ["rbxassetid://8938703774"] = {name = "Bullfrog", prices = {["default"] = 2.1, ["Ride"] = 17.05, ["Fly|Ride"] = 77.35, ["Neon"] = 9.17, ["Neon|Fly"] = 41.82, ["Neon|Ride"] = 17.22, ["Neon|Fly|Ride"] = 111.84, ["Mega"] = 90.57, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 494.27}},
    ["rbxassetid://102746202827395"] = {name = "Hopbop", prices = {["default"] = 2.1, ["Neon"] = 10.5, ["Neon|Ride"] = 36.98, ["Mega"] = 68.14, ["Mega|Ride"] = 119.83, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://6498255997"] = {name = "Stingray", prices = {["default"] = 2.1, ["Fly"] = 28.23, ["Ride"] = 12.89, ["Fly|Ride"] = 32.82, ["Neon"] = 3.82, ["Neon|Fly"] = 70.03, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 59.07, ["Mega"] = 60.96, ["Mega|Ride"] = 111.84, ["Mega|Fly|Ride"] = 157.49}},
    ["rbxassetid://13104106555"] = {name = "Mosquito", prices = {["default"] = 6.08, ["Ride"] = 110.8, ["Neon"] = 46.71, ["Mega"] = 296.63, ["Mega|Ride"] = 697.09, ["Mega|Fly|Ride"] = 770.28}},
    ["rbxassetid://5721843483"] = {name = "Ground Sloth", prices = {["default"] = 2.1, ["Fly"] = 19.87, ["Ride"] = 14.44, ["Fly|Ride"] = 55.91, ["Neon"] = 4.2, ["Neon|Fly"] = 81.53, ["Neon|Ride"] = 23.61, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 150.94, ["Mega|Ride"] = 92.39, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://4506925908"] = {name = "Robin", prices = {["default"] = 2.55, ["Fly"] = 16.73, ["Ride"] = 19.69, ["Fly|Ride"] = 32.82, ["Neon"] = 11.22, ["Neon|Fly"] = 56.17, ["Neon|Ride"] = 28.23, ["Neon|Fly|Ride"] = 110.25, ["Mega"] = 128.63, ["Mega|Ride"] = 150.93, ["Mega|Fly|Ride"] = 196.6}},
    ["rbxassetid://10382786163"] = {name = "Sado Mole", prices = {["default"] = 4.19, ["Fly"] = 79.47, ["Neon"] = 50.17, ["Neon|Fly"] = 181.85}},
    ["rbxassetid://14471275373"] = {name = "Ash Zebra", prices = {["default"] = 10.5, ["Neon|Ride"] = 140.05, ["Mega"] = 631.24, ["Mega|Ride"] = 976.12, ["Mega|Fly|Ride"] = 794.07}},
    ["rbxassetid://15923574361"] = {name = "Armadillo", prices = {["default"] = 3.67, ["Ride"] = 31.27, ["Fly|Ride"] = 42.95, ["Neon"] = 42, ["Mega"] = 308.31, ["Mega|Ride"] = 558.09}},
    ["rbxassetid://15921927876"] = {name = "Coyote", prices = {["default"] = 6.57, ["Ride"] = 62.37, ["Fly|Ride"] = 131.25, ["Neon"] = 33.43, ["Neon|Ride"] = 154.69, ["Mega"] = 418.04, ["Mega|Ride"] = 268.42, ["Mega|Fly|Ride"] = 404.46}},
    ["rbxassetid://74353184935672"] = {name = "Sheepdog Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Neon|Ride"] = 120.21, ["Mega"] = 15.75, ["Mega|Fly"] = 140.05, ["Mega|Fly|Ride"] = 148.32}},
    ["rbxassetid://4748889845"] = {name = "Easter 2020 Egg", prices = {["default"] = 52.49}},
    ["rbxassetid://4752655872"] = {name = "Chick", prices = {["default"] = 4.34, ["Fly"] = 21.17, ["Ride"] = 22.32, ["Fly|Ride"] = 51.19, ["Neon"] = 24.29, ["Neon|Fly"] = 223.13, ["Neon|Ride"] = 28.27, ["Neon|Fly|Ride"] = 60.15, ["Mega|Ride"] = 275.63, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://17174085645"] = {name = "Garden Snake", prices = {["default"] = 2.1, ["Fly"] = 20.91, ["Ride"] = 19.29, ["Neon"] = 3.83, ["Neon|Ride"] = 39.26, ["Neon|Fly|Ride"] = 154.76, ["Mega"] = 23.63, ["Mega|Ride"] = 68.25, ["Mega|Fly|Ride"] = 123.59}},
    ["rbxassetid://17661844380"] = {name = "Show Pony", prices = {["default"] = 2.1, ["Ride"] = 107.24, ["Fly|Ride"] = 385.72, ["Neon"] = 6.28, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 27.15, ["Mega|Ride"] = 59.01, ["Mega|Fly|Ride"] = 116.82}},
    ["rbxassetid://8077196440"] = {name = "Walrus", prices = {["default"] = 2.43, ["Fly"] = 45.94, ["Ride"] = 19.69, ["Neon"] = 13.13, ["Neon|Ride"] = 19.95, ["Neon|Fly|Ride"] = 87.28, ["Mega"] = 140.05, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 308.36}},
    ["rbxassetid://13104118499"] = {name = "Liger", prices = {["default"] = 2.1, ["Ride"] = 22.56, ["Neon|Fly|Ride"] = 171.94, ["Mega"] = 313.69, ["Mega|Ride"] = 140.05, ["Mega|Fly|Ride"] = 279.05}},
    ["rbxassetid://120937667166493"] = {name = "Aye Aye", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 23.24, ["Mega"] = 15.72, ["Mega|Fly"] = 118.13, ["Mega|Ride"] = 43.79, ["Mega|Fly|Ride"] = 161.44}},
    ["rbxassetid://3199974297"] = {name = "Cracked Egg", prices = {["default"] = 2.05}},
    ["rbxassetid://15348350458"] = {name = "Beluga Whale", prices = {["default"] = 2.1, ["Ride"] = 18.8, ["Fly|Ride"] = 278688.15, ["Neon"] = 3.93, ["Neon|Fly"] = 68.83, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 65.85, ["Mega"] = 30.12, ["Mega|Fly"] = 83.62, ["Mega|Ride"] = 57.75, ["Mega|Fly|Ride"] = 95.49}},
    ["rbxassetid://7126719464"] = {name = "Wolpertinger", prices = {["default"] = 2.1, ["Fly"] = 28.25, ["Ride"] = 17.07, ["Fly|Ride"] = 42, ["Neon"] = 2.63, ["Neon|Fly"] = 102.43, ["Neon|Ride"] = 18.36, ["Neon|Fly|Ride"] = 42.72, ["Mega"] = 140.05, ["Mega|Ride"] = 50.81, ["Mega|Fly|Ride"] = 133.44}},
    ["rbxassetid://125112456358906"] = {name = "Frankenfeline", prices = {["default"] = 2.1, ["Ride"] = 279.05, ["Neon"] = 2.76, ["Neon|Ride"] = 19.59, ["Neon|Fly|Ride"] = 70.03, ["Mega"] = 17.71, ["Mega|Fly"] = 81.53, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 111.57}},
    ["rbxassetid://80556114592490"] = {name = "Japanese Snow Fairy", prices = {["default"] = 2.1, ["Neon"] = 3.67, ["Neon|Ride"] = 32.42, ["Neon|Fly|Ride"] = 120.21, ["Mega"] = 18.36, ["Mega|Fly"] = 105, ["Mega|Ride"] = 66.07, ["Mega|Fly|Ride"] = 149.52}},
    ["rbxassetid://124671555129102"] = {name = "Ratatoskr", prices = {["default"] = 2.1, ["Fly"] = 53.31, ["Ride"] = 19.59, ["Neon"] = 2.1, ["Neon|Fly"] = 45.93, ["Neon|Ride"] = 25.1, ["Neon|Fly|Ride"] = 41.82, ["Mega"] = 16.96, ["Mega|Ride"] = 37.95, ["Mega|Fly|Ride"] = 91.88}},
    ["rbxassetid://116184296449988"] = {name = "Pinkypillar", prices = {["default"] = 2.1, ["Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Ride"] = 70.88, ["Mega"] = 14.44, ["Mega|Ride"] = 205.33}},
    ["rbxassetid://74353532164157"] = {name = "Red Panda Ducky", prices = {["default"] = 2.1, ["Neon"] = 3.73, ["Neon|Fly"] = 70.03, ["Neon|Ride"] = 77.39, ["Neon|Fly|Ride"] = 420, ["Mega"] = 21.56, ["Mega|Ride"] = 262.5}},
    ["rbxassetid://4708551264"] = {name = "Bandicoot", prices = {["default"] = 2.1, ["Fly"] = 27.44, ["Ride"] = 13.9, ["Fly|Ride"] = 52.5, ["Neon"] = 2.97, ["Neon|Ride"] = 25.1, ["Neon|Fly|Ride"] = 74.82, ["Mega"] = 41.74, ["Mega|Ride"] = 43.72, ["Mega|Fly|Ride"] = 98.43}},
    ["rbxassetid://12480314681"] = {name = "Malaysian Tapir", prices = {["default"] = 13.12, ["Ride"] = 59.07, ["Neon"] = 132.74, ["Mega"] = 412.82, ["Mega|Ride"] = 479.73, ["Mega|Fly|Ride"] = 521.51}},
    ["rbxassetid://17482380743"] = {name = "Classic Teapot", prices = {["default"] = 2.24, ["Ride"] = 39.38, ["Neon"] = 94.49, ["Neon|Ride"] = 140.05, ["Neon|Fly|Ride"] = 110.25, ["Mega"] = 418.04, ["Mega|Ride"] = 343.23, ["Mega|Fly|Ride"] = 627.06}},
    ["rbxassetid://14146142724"] = {name = "Mongoose", prices = {["default"] = 3.42, ["Ride"] = 41.82, ["Fly|Ride"] = 344.02, ["Neon"] = 41.31, ["Neon|Ride"] = 115.5, ["Mega"] = 211.74, ["Mega|Fly|Ride"] = 523.59}},
    ["rbxassetid://3181727351"] = {name = "Dog", prices = {["default"] = 2.05, ["Fly"] = 12.86, ["Ride"] = 11.43, ["Fly|Ride"] = 32.82, ["Neon"] = 2.1, ["Neon|Fly"] = 13.13, ["Neon|Ride"] = 10.48, ["Neon|Fly|Ride"] = 17.72, ["Mega"] = 16.73, ["Mega|Fly"] = 27.57, ["Mega|Ride"] = 18.52, ["Mega|Fly|Ride"] = 45.93}},
    ["rbxassetid://14267322852"] = {name = "Angelfish", prices = {["default"] = 3.54, ["Ride"] = 55.13, ["Neon"] = 10.48, ["Neon|Fly"] = 140.05, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 68.25, ["Mega|Ride"] = 154.76, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://110130591707207"] = {name = "California Condor", prices = {["default"] = 2.1, ["Fly"] = 23.01, ["Ride"] = 31.5, ["Neon"] = 2.1, ["Neon|Fly"] = 31.2, ["Neon|Ride"] = 31.37, ["Neon|Fly|Ride"] = 79.04, ["Mega"] = 18.36, ["Mega|Fly"] = 32.81, ["Mega|Ride"] = 33.66, ["Mega|Fly|Ride"] = 207.2}},
    ["rbxassetid://123567499475377"] = {name = "Forest Sprite", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Fly"] = 60.9, ["Mega"] = 14.43, ["Mega|Ride"] = 79.44, ["Mega|Fly|Ride"] = 209.03}},
    ["rbxassetid://8663441035"] = {name = "Lunar White Tiger", prices = {["default"] = 2.1, ["Fly"] = 78.75, ["Ride"] = 17.34, ["Fly|Ride"] = 52.5, ["Neon"] = 9.17, ["Neon|Fly"] = 77.39, ["Neon|Ride"] = 32.07, ["Neon|Fly|Ride"] = 102.43, ["Mega"] = 116.6, ["Mega|Ride"] = 228.89, ["Mega|Fly|Ride"] = 191.45}},
    ["rbxassetid://16000498338"] = {name = "Groundhog", prices = {["default"] = 199.4, ["Ride"] = 270.69, ["Fly|Ride"] = 326.82, ["Neon"] = 1355.78, ["Neon|Ride"] = 1050, ["Neon|Fly|Ride"] = 958.13, ["Mega"] = 8360.64, ["Mega|Fly|Ride"] = 3608.68}},
    ["rbxassetid://73268582142443"] = {name = "Kelp Raider", prices = {["default"] = 2.1, ["Neon"] = 10.19, ["Neon|Ride"] = 68.92, ["Mega"] = 69.3, ["Mega|Ride"] = 154.69, ["Mega|Fly|Ride"] = 418.04}},
    ["rbxassetid://16369178617"] = {name = "Ornate Horned Frog", prices = {["default"] = 6.57, ["Fly"] = 103.68, ["Ride"] = 24.1, ["Fly|Ride"] = 167.23, ["Neon"] = 41.29, ["Neon|Ride"] = 156.91, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 525, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 494.27}},
    ["rbxassetid://6245080170"] = {name = "Lunar Ox", prices = {["default"] = 2.1, ["Fly"] = 21.17, ["Ride"] = 15.68, ["Fly|Ride"] = 27.57, ["Neon"] = 6.56, ["Neon|Fly"] = 43.32, ["Neon|Ride"] = 23.01, ["Neon|Fly|Ride"] = 43.32, ["Mega"] = 48.57, ["Mega|Ride"] = 51.19, ["Mega|Fly|Ride"] = 123.33}},
    ["rbxassetid://92652981666929"] = {name = "Starmite", prices = {["default"] = 2.1, ["Ride"] = 24.14, ["Fly|Ride"] = 121.24, ["Neon"] = 3.96, ["Neon|Fly"] = 41.82, ["Neon|Ride"] = 103.63, ["Mega"] = 90.92, ["Mega|Ride"] = 135.87}},
    ["rbxassetid://9482496753"] = {name = "King Penguin", prices = {["default"] = 3.82, ["Fly"] = 32.82, ["Ride"] = 17.42, ["Fly|Ride"] = 33.12, ["Neon"] = 23.61, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 51.19, ["Mega"] = 160.13, ["Mega|Ride"] = 163.01, ["Mega|Fly|Ride"] = 308.36}},
    ["rbxassetid://10489161125"] = {name = "Tanuki", prices = {["default"] = 3.68, ["Ride"] = 39.6, ["Fly|Ride"] = 246.75, ["Neon"] = 29.46, ["Neon|Ride"] = 94.5, ["Neon|Fly|Ride"] = 620.8, ["Mega"] = 219.49, ["Mega|Ride"] = 292.64, ["Mega|Fly|Ride"] = 507.29}},
    ["rbxassetid://7126720060"] = {name = "Wyvern", prices = {["default"] = 2.1, ["Fly"] = 17.04, ["Ride"] = 12.73, ["Fly|Ride"] = 23.63, ["Neon"] = 18.75, ["Neon|Fly"] = 70.32, ["Neon|Ride"] = 27.28, ["Neon|Fly|Ride"] = 59.07, ["Mega|Fly"] = 384.57, ["Mega|Ride"] = 398.71, ["Mega|Fly|Ride"] = 301.88}},
    ["rbxassetid://4506925800"] = {name = "Swan", prices = {["default"] = 65.28, ["Ride"] = 92.59, ["Fly|Ride"] = 162.65, ["Neon"] = 387.63, ["Neon|Fly"] = 394.42, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 420, ["Mega|Ride"] = 1968.75, ["Mega|Fly|Ride"] = 1044.75}},
    ["rbxassetid://13621428133"] = {name = "Tortuga de la Isla", prices = {["default"] = 208.69, ["Fly"] = 313.53, ["Ride"] = 228.38, ["Fly|Ride"] = 281.71, ["Neon|Ride"] = 1115.12, ["Neon|Fly|Ride"] = 801.14, ["Mega"] = 10450.8, ["Mega|Fly|Ride"] = 3780}},
    ["rbxassetid://6684832189"] = {name = "Lamb", prices = {["default"] = 57.7, ["Fly"] = 103.68, ["Ride"] = 65.63, ["Fly|Ride"] = 115.5, ["Neon"] = 301.88, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 318.94, ["Mega|Fly|Ride"] = 1022.44}},
    ["rbxassetid://122365328950491"] = {name = "Blossom Snake", prices = {["default"] = 5.25, ["Ride"] = 278.19, ["Neon"] = 18.11, ["Neon|Ride"] = 60.62, ["Neon|Fly|Ride"] = 154.76, ["Mega"] = 237.25, ["Mega|Ride"] = 225.67, ["Mega|Fly|Ride"] = 371.01}},
    ["rbxassetid://14360919997"] = {name = "Toasty Red Panda", prices = {["default"] = 10.5, ["Ride"] = 27.78, ["Fly|Ride"] = 62.37, ["Neon"] = 78.75, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 272.55, ["Mega"] = 417.01, ["Mega|Ride"] = 336, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://3181727278"] = {name = "Rabbit", prices = {["default"] = 2.1, ["Fly"] = 31.5, ["Ride"] = 23.09, ["Fly|Ride"] = 52.5, ["Neon"] = 3.93, ["Neon|Fly"] = 129.93, ["Neon|Ride"] = 19.67, ["Neon|Fly|Ride"] = 65.58, ["Mega"] = 33.5, ["Mega|Fly"] = 65.63, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 120.62}},
    ["rbxassetid://14782579567"] = {name = "Nightmare Owl", prices = {["default"] = 5.66, ["Fly"] = 65.63, ["Ride"] = 20.91, ["Fly|Ride"] = 49.51, ["Neon"] = 22.32, ["Neon|Ride"] = 81.53, ["Neon|Fly|Ride"] = 138.59, ["Mega"] = 385.72, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://6498256342"] = {name = "Narwhal", prices = {["default"] = 2.1, ["Fly"] = 11.69, ["Ride"] = 16.26, ["Fly|Ride"] = 43.63, ["Neon"] = 10.48, ["Neon|Fly"] = 145.69, ["Neon|Ride"] = 22.97, ["Neon|Fly|Ride"] = 70.03, ["Mega"] = 131.24, ["Mega|Ride"] = 230.98, ["Mega|Fly|Ride"] = 308.36}},
    ["rbxassetid://9227407648"] = {name = "Ibex", prices = {["default"] = 3.44, ["Ride"] = 26.73, ["Fly|Ride"] = 328.13, ["Neon"] = 236.25, ["Neon|Ride"] = 56.44, ["Mega"] = 179.81, ["Mega|Ride"] = 150.94, ["Mega|Fly|Ride"] = 697.09}},
    ["rbxassetid://16440727263"] = {name = "Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 105, ["Neon"] = 2.1, ["Neon|Ride"] = 15.37, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 15.74, ["Mega|Ride"] = 41.82, ["Mega|Fly|Ride"] = 165.37}},
    ["rbxassetid://10318106327"] = {name = "Yellow Butterfly", prices = {["default"] = 2.1, ["Fly"] = 55.41, ["Ride"] = 24.92, ["Fly|Ride"] = 41.82, ["Neon"] = 8.4, ["Neon|Fly"] = 70.03, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 82.58, ["Mega"] = 140.05, ["Mega|Ride"] = 104.52, ["Mega|Fly|Ride"] = 192.29}},
    ["rbxassetid://13894169749"] = {name = "Black Kite", prices = {["default"] = 2.63, ["Fly"] = 36.58, ["Ride"] = 20.91, ["Fly|Ride"] = 32.25, ["Neon"] = 62.31, ["Neon|Ride"] = 56.45, ["Neon|Fly|Ride"] = 98.25, ["Mega"] = 154.69, ["Mega|Fly|Ride"] = 177.74}},
    ["rbxassetid://4506925595"] = {name = "Polar Bear", prices = {["default"] = 114.48, ["Fly"] = 154.76, ["Ride"] = 154.88, ["Fly|Ride"] = 190.55, ["Neon"] = 550.77, ["Neon|Ride"] = 472.5, ["Neon|Fly|Ride"] = 459.38, ["Mega|Fly|Ride"] = 1837.5}},
    ["rbxassetid://14639006189"] = {name = "Canada Goose", prices = {["default"] = 7.5, ["Ride"] = 240.91, ["Fly|Ride"] = 206.07, ["Neon"] = 55.13, ["Neon|Ride"] = 123.59, ["Neon|Fly|Ride"] = 195.44, ["Mega"] = 397.15, ["Mega|Ride"] = 418.04, ["Mega|Fly|Ride"] = 345.94}},
    ["rbxassetid://5721844402"] = {name = "Triceratops", prices = {["default"] = 2.1, ["Fly"] = 18.58, ["Ride"] = 17.26, ["Fly|Ride"] = 39.48, ["Neon"] = 11.27, ["Neon|Ride"] = 28.23, ["Neon|Fly|Ride"] = 140.04, ["Mega"] = 240, ["Mega|Ride"] = 199.5, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://83805820117149"] = {name = "Golden Jaguar", prices = {["default"] = 15.74, ["Ride"] = 49.13, ["Fly|Ride"] = 156.33, ["Neon"] = 91.88, ["Neon|Ride"] = 73.59, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 542.77, ["Mega|Ride"] = 460.9, ["Mega|Fly|Ride"] = 489.46}},
    ["rbxassetid://13936754497"] = {name = "Pinocchio", prices = {["default"] = 3.23}},
    ["rbxassetid://17059776562"] = {name = "Ankylosaurus", prices = {["default"] = 2.1, ["Ride"] = 35.7, ["Neon"] = 24.71, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 599.89, ["Mega"] = 288.75, ["Mega|Ride"] = 404.46, ["Mega|Fly|Ride"] = 1254.1}},
    ["rbxassetid://3181727813"] = {name = "Horse", prices = {["default"] = 14.44, ["Fly"] = 39.37, ["Ride"] = 26.24, ["Fly|Ride"] = 52.5, ["Neon|Fly"] = 101818.18, ["Neon|Ride"] = 119.43, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 2090.17, ["Mega|Fly|Ride"] = 697.09}},
    ["rbxassetid://101098195340953"] = {name = "Mexican Wolf", prices = {["default"] = 2.1, ["Ride"] = 33.5, ["Neon"] = 3.93, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 209.03, ["Mega"] = 27.57, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 209.99}},
    ["rbxassetid://13894408663"] = {name = "Seagull", prices = {["default"] = 3.94, ["Fly"] = 31.37, ["Ride"] = 28.22, ["Neon"] = 22.44, ["Neon|Ride"] = 230.98, ["Mega"] = 237.25, ["Mega|Fly"] = 385.72, ["Mega|Ride"] = 184.78, ["Mega|Fly|Ride"] = 309.75}},
    ["rbxassetid://6998403532"] = {name = "Sasquatch", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 13.13, ["Fly|Ride"] = 44.66, ["Neon"] = 12.44, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 70.3, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 170.62}},
    ["rbxassetid://108348392849720"] = {name = "Water Opossum", prices = {["default"] = 2.1, ["Ride"] = 65.63, ["Neon"] = 3.93, ["Neon|Ride"] = 27.72, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 15.75, ["Mega|Ride"] = 63.82, ["Mega|Fly|Ride"] = 108.68}},
    ["rbxassetid://11758575705"] = {name = "Moon Rabbit", prices = {["default"] = 18.67, ["Fly"] = 154.76, ["Ride"] = 64.68, ["Neon"] = 150.56, ["Neon|Ride"] = 210, ["Mega"] = 721.88, ["Mega|Ride"] = 808.5, ["Mega|Fly|Ride"] = 761.25}},
    ["rbxassetid://15922874831"] = {name = "Roadrunner", prices = {["default"] = 2.1, ["Ride"] = 48.07, ["Fly|Ride"] = 209.99, ["Neon"] = 44.87, ["Neon|Ride"] = 78.4, ["Mega"] = 229.82, ["Mega|Ride"] = 524.99, ["Mega|Fly|Ride"] = 976.12}},
    ["rbxassetid://6060988175"] = {name = "Snowman", prices = {["default"] = 9.93, ["Fly"] = 75.02, ["Ride"] = 31.66, ["Fly|Ride"] = 99.83, ["Neon"] = 45.97, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 63.79, ["Neon|Fly|Ride"] = 129.94, ["Mega"] = 406.88, ["Mega|Ride"] = 255.94, ["Mega|Fly|Ride"] = 361.59}},
    ["rbxassetid://12720029414"] = {name = "Wood Pigeon", prices = {["default"] = 69.49, ["Fly"] = 279.01, ["Ride"] = 99.75, ["Fly|Ride"] = 262.44, ["Neon"] = 418.04, ["Neon|Ride"] = 415.96, ["Neon|Fly|Ride"] = 418.04, ["Mega|Ride"] = 1783.97, ["Mega|Fly|Ride"] = 1812.18}},
    ["rbxassetid://136340738568203"] = {name = "Mr Whiskerpips", prices = {["default"] = 19.67, ["Fly"] = 91.88, ["Ride"] = 45.99, ["Fly|Ride"] = 247.12, ["Neon"] = 125.92, ["Neon|Ride"] = 103.69, ["Neon|Fly|Ride"] = 308.44, ["Mega"] = 369.97, ["Mega|Ride"] = 292.64, ["Mega|Fly|Ride"] = 320.25}},
    ["rbxassetid://127204329704553"] = {name = "German Shepherd", prices = {["default"] = 69.57, ["Ride"] = 65.63, ["Fly|Ride"] = 184.78, ["Neon"] = 224.23, ["Neon|Ride"] = 261.19, ["Neon|Fly|Ride"] = 267.02, ["Mega"] = 2001.32, ["Mega|Ride"] = 839.97, ["Mega|Fly|Ride"] = 866.25}},
    ["rbxassetid://99868640713300"] = {name = "Puptune", prices = {["default"] = 23.07, ["Fly"] = 196.88, ["Ride"] = 56.45, ["Fly|Ride"] = 140.03, ["Neon"] = 84.41, ["Neon|Fly"] = 249.38, ["Neon|Ride"] = 116.82, ["Neon|Fly|Ride"] = 209.77, ["Mega"] = 341.45, ["Mega|Ride"] = 304.12, ["Mega|Fly|Ride"] = 418.04}},
    ["rbxassetid://9993276067"] = {name = "2022 Uplift Butterfly", prices = {["default"] = 3.41, ["Fly"] = 28.23, ["Ride"] = 23, ["Fly|Ride"] = 65.63, ["Neon"] = 22.31, ["Neon|Ride"] = 265.47, ["Neon|Fly|Ride"] = 554.32, ["Mega"] = 288.75, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://136574776317301"] = {name = "Sweetheart Rat", prices = {["default"] = 13.11, ["Fly"] = 72.19, ["Ride"] = 125, ["Fly|Ride"] = 98.22, ["Neon"] = 94.5, ["Neon|Fly"] = 115.49, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 525, ["Mega"] = 275.63, ["Mega|Ride"] = 244.89, ["Mega|Fly|Ride"] = 511.88}},
    ["rbxassetid://17649489402"] = {name = "Cow Calf", prices = {["default"] = 8.97, ["Ride"] = 25.88, ["Fly|Ride"] = 140.05, ["Neon"] = 31.2, ["Neon|Ride"] = 87.78, ["Mega"] = 416.59, ["Mega|Ride"] = 301.43, ["Mega|Fly|Ride"] = 412.82}},
    ["rbxassetid://77869404304609"] = {name = "Budgie Witch", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 32.8, ["Neon|Fly|Ride"] = 111.57, ["Mega"] = 18.38, ["Mega|Fly"] = 125.42, ["Mega|Ride"] = 83.62, ["Mega|Fly|Ride"] = 163.91}},
    ["rbxassetid://111676861947081"] = {name = "The Black Dog", prices = {["default"] = 2.1, ["Ride"] = 27.19, ["Fly|Ride"] = 70.03, ["Neon"] = 9.17, ["Neon|Fly"] = 125.42, ["Neon|Ride"] = 21.27, ["Mega"] = 117.84, ["Mega|Ride"] = 110.25, ["Mega|Fly|Ride"] = 279.05}},
    ["rbxassetid://13104122472"] = {name = "Borhyaena Gigantica", prices = {["default"] = 2.1, ["Neon"] = 22.32, ["Neon|Ride"] = 98.44, ["Mega"] = 336, ["Mega|Ride"] = 390.88}},
    ["rbxassetid://105232492496005"] = {name = "Firefighter Gibbon", prices = {["default"] = 3.68, ["Ride"] = 17.33, ["Fly|Ride"] = 115.49, ["Neon"] = 17.94, ["Neon|Ride"] = 83.62, ["Neon|Fly|Ride"] = 278.01, ["Mega"] = 71.8, ["Mega|Ride"] = 123.59, ["Mega|Fly|Ride"] = 262.33}},
    ["rbxassetid://3409443514"] = {name = "Elephant", prices = {["default"] = 438.37, ["Fly"] = 585.52, ["Ride"] = 497.44, ["Fly|Ride"] = 531.57, ["Neon|Ride"] = 1540.55, ["Neon|Fly|Ride"] = 1496.25, ["Mega|Fly|Ride"] = 5878.95}},
    ["rbxassetid://10137833682"] = {name = "Brown-Chested Pheasant", prices = {["default"] = 3.92, ["Fly"] = 56.26, ["Ride"] = 24.94, ["Fly|Ride"] = 71.61, ["Neon"] = 37.63, ["Neon|Ride"] = 83.62, ["Neon|Fly|Ride"] = 123.59, ["Mega"] = 297.96, ["Mega|Ride"] = 279.05}},
    ["rbxassetid://12490691849"] = {name = "Gecko", prices = {["default"] = 9.17, ["Fly"] = 31.49, ["Ride"] = 40.69, ["Fly|Ride"] = 83.62, ["Neon"] = 75.66, ["Neon|Fly"] = 315, ["Neon|Ride"] = 64.22, ["Neon|Fly|Ride"] = 108.94, ["Mega"] = 305.13, ["Mega|Ride"] = 558.09, ["Mega|Fly|Ride"] = 383.79}},
    ["rbxassetid://9913459163"] = {name = "Trapdoor Snail", prices = {["default"] = 6.57, ["Fly"] = 91.88, ["Ride"] = 18.8, ["Fly|Ride"] = 313.53, ["Neon|Ride"] = 86.52, ["Mega|Ride"] = 354.38, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://124413732651376"] = {name = "Gumball Caterpillar", prices = {["default"] = 2.1, ["Fly"] = 100.32, ["Ride"] = 23.6, ["Neon"] = 7.02, ["Neon|Fly"] = 70.03, ["Neon|Ride"] = 28.23, ["Neon|Fly|Ride"] = 116.8, ["Mega"] = 56.21, ["Mega|Fly"] = 219.49, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 180.76}},
    ["rbxassetid://96107383056013"] = {name = "Gummy Guana", prices = {["default"] = 2.1, ["Ride"] = 67.1, ["Neon"] = 2.63, ["Neon|Ride"] = 17.67, ["Neon|Fly|Ride"] = 115.49, ["Mega"] = 18.45, ["Mega|Ride"] = 61.41, ["Mega|Fly|Ride"] = 185.73}},
    ["rbxassetid://3261465951"] = {name = "Blue Egg", prices = {["default"] = 1312.5}},
    ["rbxassetid://11245006051"] = {name = "Therapy Dog", prices = {["default"] = 7.86, ["Fly"] = 65.63, ["Ride"] = 38.48, ["Fly|Ride"] = 129.61, ["Neon"] = 56.45, ["Neon|Fly"] = 140.05, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 145.69, ["Mega"] = 323.93, ["Mega|Ride"] = 255.94, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://76323474173289"] = {name = "Kelp Crewmate", prices = {["default"] = 2.1, ["Ride"] = 45.36, ["Neon"] = 5.91, ["Neon|Ride"] = 70.55, ["Mega"] = 32.8, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 224.05}},
    ["rbxassetid://14978701264"] = {name = "Scarecrow Horse", prices = {["default"] = 2.24, ["Fly"] = 41.82, ["Ride"] = 19.85, ["Fly|Ride"] = 525, ["Neon"] = 8.39, ["Neon|Ride"] = 70.03, ["Neon|Fly|Ride"] = 146.67, ["Mega"] = 43.63, ["Mega|Ride"] = 140.05, ["Mega|Fly|Ride"] = 167.99}},
    ["rbxassetid://3409443801"] = {name = "Lion", prices = {["default"] = 326.82, ["Ride"] = 446.25, ["Fly|Ride"] = 446.25, ["Neon|Ride"] = 1443.75, ["Neon|Fly|Ride"] = 1246.88, ["Mega|Fly|Ride"] = 8082.65}},
    ["rbxassetid://13979014954"] = {name = "Fossa", prices = {["default"] = 6.18, ["Fly"] = 196.88, ["Ride"] = 59.07, ["Neon"] = 52.42, ["Neon|Ride"] = 131.25, ["Mega"] = 279.04, ["Mega|Ride"] = 395.07, ["Mega|Fly|Ride"] = 496.42}},
    ["rbxassetid://137886461285917"] = {name = "Angus Cow", prices = {["default"] = 2.1, ["Ride"] = 28.88, ["Neon"] = 3.93, ["Neon|Fly"] = 209.03, ["Neon|Ride"] = 31.37, ["Neon|Fly|Ride"] = 77.39, ["Mega"] = 26.25, ["Mega|Fly"] = 189, ["Mega|Ride"] = 77.44, ["Mega|Fly|Ride"] = 192.94}},
    ["rbxassetid://128343324254978"] = {name = "Blue Cat", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Fly|Ride"] = 237.25, ["Neon"] = 2.6, ["Neon|Ride"] = 52.45, ["Mega"] = 22.02, ["Mega|Ride"] = 123.58, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://79274485636628"] = {name = "Indian Flying Fox", prices = {["default"] = 7.83, ["Fly"] = 75.48, ["Ride"] = 36.98, ["Fly|Ride"] = 178.5, ["Neon"] = 36.58, ["Neon|Ride"] = 48.28, ["Neon|Fly|Ride"] = 274.87, ["Mega"] = 279.04, ["Mega|Ride"] = 308.36, ["Mega|Fly|Ride"] = 354.38}},
    ["rbxassetid://96039704958671"] = {name = "Singularity Pisces", prices = {["default"] = 5.25, ["Fly|Ride"] = 131.25, ["Neon"] = 418.04, ["Neon|Fly|Ride"] = 836.08, ["Mega"] = 488.07, ["Mega|Ride"] = 558.09, ["Mega|Fly|Ride"] = 1046.73}},
    ["rbxassetid://12489494348"] = {name = "Komodo Dragon", prices = {["default"] = 2.6, ["Neon"] = 92.24, ["Neon|Ride"] = 207.99, ["Mega"] = 279.05, ["Mega|Ride"] = 404.01, ["Mega|Fly|Ride"] = 447.3}},
    ["rbxassetid://14360919129"] = {name = "Flaming Zebra", prices = {["default"] = 6.03, ["Ride"] = 64.82, ["Fly|Ride"] = 230.98, ["Neon"] = 104.52, ["Neon|Ride"] = 108.56, ["Neon|Fly|Ride"] = 770.28, ["Mega"] = 660.19, ["Mega|Ride"] = 440.55, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://108242367048842"] = {name = "Honey Badger", prices = {["default"] = 404.15, ["Ride"] = 348.77, ["Fly|Ride"] = 692.91, ["Neon"] = 1749.57, ["Neon|Ride"] = 2090.17, ["Neon|Fly|Ride"] = 1108.64, ["Mega|Ride"] = 3747.66, ["Mega|Fly|Ride"] = 3150}},
    ["rbxassetid://11119262646"] = {name = "Evil Chickatrice", prices = {["default"] = 3.14, ["Ride"] = 32.53, ["Fly|Ride"] = 82.01, ["Neon"] = 118.27, ["Neon|Ride"] = 98.25, ["Neon|Fly|Ride"] = 104.48, ["Mega"] = 529.78, ["Mega|Ride"] = 495.38, ["Mega|Fly|Ride"] = 641.7}},
    ["rbxassetid://120631772928905"] = {name = "Subzero Scorpion", prices = {["default"] = 3.33, ["Ride"] = 41.68, ["Neon"] = 25.89, ["Mega"] = 1254.1, ["Mega|Fly|Ride"] = 418.04}},
    ["rbxassetid://70394243440806"] = {name = "Ghostly Cat", prices = {["default"] = 6.22, ["Ride"] = 59.04, ["Fly|Ride"] = 157.5, ["Neon"] = 28.88, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 230.98, ["Mega"] = 159.64, ["Mega|Ride"] = 191.63, ["Mega|Fly|Ride"] = 249.37}},
    ["rbxassetid://108186720416551"] = {name = "Storm Condor", prices = {["default"] = 2.1, ["Ride"] = 31.49, ["Fly|Ride"] = 98.25, ["Neon"] = 14.44, ["Neon|Ride"] = 63, ["Mega"] = 35.44, ["Mega|Fly"] = 125.42, ["Mega|Ride"] = 96.15, ["Mega|Fly|Ride"] = 304.5}},
    ["rbxassetid://11181152874"] = {name = "Mule", prices = {["default"] = 36.57, ["Ride"] = 45.19, ["Neon"] = 258.91, ["Neon|Ride"] = 249.38, ["Neon|Fly|Ride"] = 287.44, ["Mega"] = 815.18, ["Mega|Ride"] = 815.18, ["Mega|Fly|Ride"] = 976.12}},
    ["rbxassetid://94781392732758"] = {name = "Onza", prices = {["default"] = 2.05, ["Fly"] = 577.35, ["Ride"] = 24.9, ["Neon"] = 6.35, ["Neon|Fly"] = 181.85, ["Neon|Ride"] = 28.22, ["Neon|Fly|Ride"] = 104.52, ["Mega"] = 66.3, ["Mega|Ride"] = 83.93, ["Mega|Fly|Ride"] = 228.62}},
    ["rbxassetid://102763887893057"] = {name = "Cherub Chipmunk", prices = {["default"] = 2.1, ["Fly"] = 28.22, ["Ride"] = 31.17, ["Neon"] = 3.56, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 140.01, ["Mega"] = 36.74, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 178.01}},
    ["rbxassetid://104845330408668"] = {name = "Icy Porcupine", prices = {["default"] = 2.1, ["Fly"] = 1519.88, ["Ride"] = 23.63, ["Fly|Ride"] = 262.5, ["Neon"] = 9.19, ["Neon|Ride"] = 154.76, ["Neon|Fly|Ride"] = 295.32, ["Mega"] = 85.29, ["Mega|Ride"] = 95.08, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://12597275903"] = {name = "White Sand Dollar", prices = {["default"] = 57.74, ["Fly"] = 125.42, ["Ride"] = 62.35, ["Fly|Ride"] = 104.52, ["Neon"] = 418, ["Neon|Ride"] = 415.96, ["Neon|Fly|Ride"] = 670.04, ["Mega|Ride"] = 920.73, ["Mega|Fly|Ride"] = 901.69}},
    ["rbxassetid://9901393350"] = {name = "Irish Water Spaniel", prices = {["default"] = 231.42, ["Ride"] = 319.8, ["Fly|Ride"] = 279.05, ["Neon"] = 1365.93, ["Neon|Ride"] = 1099.87, ["Neon|Fly|Ride"] = 1540.55, ["Mega"] = 4877.4, ["Mega|Fly|Ride"] = 4593.75}},
    ["rbxassetid://128640048014369"] = {name = "River Otter", prices = {["default"] = 2.39, ["Neon"] = 26.25, ["Mega"] = 81.52, ["Mega|Ride"] = 181.92, ["Mega|Fly|Ride"] = 459.85}},
    ["rbxassetid://138984599254588"] = {name = "Tree Sasquatch", prices = {["default"] = 4.2, ["Ride"] = 65.58, ["Neon"] = 19.85, ["Neon|Ride"] = 150.13, ["Neon|Fly|Ride"] = 1712.03, ["Mega"] = 137.71, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 521.51}},
    ["rbxassetid://15870220155"] = {name = "Vulture", prices = {["default"] = 3.31, ["Fly"] = 155.57, ["Neon"] = 21.8, ["Neon|Ride"] = 62.37, ["Mega"] = 483.67, ["Mega|Ride"] = 337.84}},
    ["rbxassetid://7734902490"] = {name = "Halloween Black Mummy Cat", prices = {["default"] = 2.1, ["Fly"] = 53.23, ["Ride"] = 30.19, ["Neon"] = 6.07, ["Neon|Ride"] = 19.95, ["Neon|Fly|Ride"] = 56.45, ["Mega"] = 41.82, ["Mega|Ride"] = 96.16, ["Mega|Fly|Ride"] = 123.59}},
    ["rbxassetid://116677376014234"] = {name = "Sunflower Friend", prices = {["default"] = 2.1, ["Ride"] = 59.07, ["Neon"] = 4.56, ["Mega"] = 28.32, ["Mega|Ride"] = 206.07}},
    ["rbxassetid://13186022212"] = {name = "Grinmoire", prices = {["default"] = 2.1, ["Fly"] = 65.54, ["Ride"] = 18.8, ["Fly|Ride"] = 46.19, ["Neon"] = 5.25, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 39.38, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 279.05}},
    ["rbxassetid://11119263014"] = {name = "Chickatrice", prices = {["default"] = 2.1, ["Fly"] = 32.8, ["Ride"] = 19.69, ["Fly|Ride"] = 60.38, ["Neon"] = 8.35, ["Neon|Fly"] = 46.2, ["Neon|Ride"] = 39.26, ["Neon|Fly|Ride"] = 69.3, ["Mega"] = 220.59, ["Mega|Ride"] = 181.85, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://13104110160"] = {name = "Blue Ringed Octopus", prices = {["default"] = 34.2, ["Ride"] = 25.59, ["Fly|Ride"] = 135.87, ["Neon"] = 104.51, ["Neon|Ride"] = 140.05, ["Mega"] = 360.94, ["Mega|Fly"] = 393.75, ["Mega|Ride"] = 498.75, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://16088265753"] = {name = "Flaming Fox", prices = {["default"] = 82.22, ["Fly"] = 582.75, ["Ride"] = 76.13, ["Fly|Ride"] = 154.69, ["Neon"] = 391.35, ["Neon|Ride"] = 391.1, ["Neon|Fly|Ride"] = 556.47, ["Mega|Ride"] = 1532.1, ["Mega|Fly|Ride"] = 1475.25}},
    ["rbxassetid://84105347355723"] = {name = "Gibbon", prices = {["default"] = 2.1, ["Fly|Ride"] = 131.25, ["Neon"] = 3.82, ["Neon|Ride"] = 62.71, ["Neon|Fly|Ride"] = 275.68, ["Mega"] = 58.98, ["Mega|Ride"] = 91.35, ["Mega|Fly|Ride"] = 240.19}},
    ["rbxassetid://9543194411"] = {name = "Swordfish", prices = {["default"] = 2.1, ["Fly"] = 24.05, ["Ride"] = 18.8, ["Fly|Ride"] = 41.82, ["Neon"] = 3.94, ["Neon|Ride"] = 24.94, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 38.06, ["Mega|Fly"] = 157.5, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 124.69}},
    ["rbxassetid://11706157391"] = {name = "Steppe Lion", prices = {["default"] = 3.34, ["Ride"] = 24.94, ["Neon"] = 65.84, ["Neon|Ride"] = 148.41, ["Neon|Fly|Ride"] = 278.01, ["Mega"] = 611, ["Mega|Ride"] = 616.69, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://18119064023"] = {name = "Bald Eagle", prices = {["default"] = 236.25, ["Ride"] = 547.57, ["Fly|Ride"] = 341.25, ["Neon|Ride"] = 1463.13, ["Neon|Fly|Ride"] = 976.12, ["Mega|Fly|Ride"] = 5235.97}},
    ["rbxassetid://6060991172"] = {name = "Lynx", prices = {["default"] = 30.29, ["Fly"] = 209.9, ["Ride"] = 45.94, ["Fly|Ride"] = 95.39, ["Neon"] = 248.07, ["Neon|Ride"] = 209.03, ["Neon|Fly|Ride"] = 236.25, ["Mega|Ride"] = 590.63, ["Mega|Fly|Ride"] = 736.32}},
    ["rbxassetid://10614198346"] = {name = "Pomeranian", prices = {["default"] = 2.1, ["Fly"] = 28.23, ["Ride"] = 19.69, ["Fly|Ride"] = 53.12, ["Neon"] = 7.87, ["Neon|Ride"] = 38.84, ["Mega"] = 78.75, ["Mega|Ride"] = 111.39, ["Mega|Fly|Ride"] = 202.76}},
    ["rbxassetid://13663102008"] = {name = "Angler Fish", prices = {["default"] = 2.1, ["Fly"] = 209.03, ["Ride"] = 37.57, ["Fly|Ride"] = 142.7, ["Neon"] = 25.07, ["Neon|Ride"] = 65.63, ["Mega"] = 211.32, ["Mega|Ride"] = 431.92}},
    ["rbxassetid://5067925193"] = {name = "Toy Monkey", prices = {["default"] = 24.94, ["Fly"] = 254.99, ["Ride"] = 28.67, ["Fly|Ride"] = 58.91, ["Neon|Fly|Ride"] = 105, ["Mega"] = 2508.2, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 709.63}},
    ["rbxassetid://15698960105"] = {name = "Kookaburra", prices = {["default"] = 52.5, ["Ride"] = 140.05, ["Fly|Ride"] = 194.03, ["Neon"] = 480.75, ["Neon|Ride"] = 349.08, ["Neon|Fly|Ride"] = 418.04, ["Mega"] = 3066.28, ["Mega|Fly|Ride"] = 2060.91}},
    ["rbxassetid://14266900917"] = {name = "Ring-tailed Lemur", prices = {["default"] = 196.88, ["Fly"] = 349.02, ["Ride"] = 229.69, ["Fly|Ride"] = 341.57, ["Neon"] = 775.69, ["Neon|Ride"] = 746.2, ["Neon|Fly|Ride"] = 656.25, ["Mega|Fly|Ride"] = 3281.25}},
    ["rbxassetid://10467419131"] = {name = "Leopard Cat", prices = {["default"] = 15.73, ["Ride"] = 56.45, ["Fly|Ride"] = 119.16, ["Neon"] = 107.23, ["Neon|Ride"] = 68.19, ["Neon|Fly|Ride"] = 230.98, ["Mega"] = 487.02, ["Mega|Ride"] = 418.04, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://6498256485"] = {name = "Crab", prices = {["default"] = 2.1, ["Fly"] = 25.72, ["Ride"] = 13.13, ["Fly|Ride"] = 30.32, ["Neon"] = 9.16, ["Neon|Fly"] = 70.03, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 77.81, ["Mega"] = 61.69, ["Mega|Ride"] = 92.39, ["Mega|Fly|Ride"] = 152.6}},
    ["rbxassetid://5721843587"] = {name = "Glyptodon", prices = {["default"] = 2.1, ["Fly"] = 37.07, ["Ride"] = 23.01, ["Fly|Ride"] = 40.44, ["Neon"] = 28.23, ["Neon|Ride"] = 38.84, ["Neon|Fly|Ride"] = 91.76, ["Mega"] = 216.57, ["Mega|Ride"] = 208.69, ["Mega|Fly|Ride"] = 278.01}},
    ["rbxassetid://13979141397"] = {name = "Giant Anteater", prices = {["default"] = 258.57, ["Ride"] = 326.82, ["Fly|Ride"] = 479.7, ["Neon|Ride"] = 1789.98, ["Mega|Fly|Ride"] = 5851.5}},
    ["rbxassetid://109730629255705"] = {name = "Ruddy Duck", prices = {["default"] = 2.1, ["Ride"] = 46.01, ["Neon"] = 4.88, ["Neon|Ride"] = 215.97, ["Neon|Fly|Ride"] = 118125, ["Mega"] = 26.25, ["Mega|Ride"] = 154.76, ["Mega|Fly|Ride"] = 230.98}},
    ["rbxassetid://6498259006"] = {name = "Clownfish", prices = {["default"] = 3.2, ["Fly"] = 52.5, ["Ride"] = 17.05, ["Fly|Ride"] = 31.37, ["Neon"] = 27.04, ["Neon|Ride"] = 35.55, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 267.49, ["Mega|Ride"] = 188.93, ["Mega|Fly|Ride"] = 309.75}},
    ["rbxassetid://11758569695"] = {name = "Amami Rabbit", prices = {["default"] = 19.17, ["Ride"] = 41.82, ["Neon"] = 123.59, ["Neon|Ride"] = 279.05, ["Neon|Fly|Ride"] = 558.09, ["Mega"] = 471.32, ["Mega|Ride"] = 499.86, ["Mega|Fly|Ride"] = 1227.71}},
    ["rbxassetid://11505509482"] = {name = "Ice Wolf", prices = {["default"] = 98.43, ["Fly"] = 277.97, ["Ride"] = 112.22, ["Fly|Ride"] = 131.25, ["Neon|Ride"] = 551.25, ["Neon|Fly|Ride"] = 490.71, ["Mega|Fly|Ride"] = 1630.34}},
    ["rbxassetid://9994480266"] = {name = "Royal Palace Spaniel", prices = {["default"] = 18.38, ["Fly"] = 32.43, ["Ride"] = 21.59, ["Fly|Ride"] = 52.27, ["Neon"] = 85.32, ["Neon|Ride"] = 62.99, ["Neon|Fly|Ride"] = 140.05, ["Mega"] = 697.09, ["Mega|Ride"] = 733.69, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://100897154120273"] = {name = "Clumpty", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 39.94, ["Fly|Ride"] = 103.48, ["Neon"] = 2.1, ["Neon|Ride"] = 70.03, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 21.84, ["Mega|Ride"] = 49.12, ["Mega|Fly|Ride"] = 418.04}},
    ["rbxassetid://11108831285"] = {name = "Ocelot", prices = {["default"] = 2.05, ["Fly"] = 39.12, ["Ride"] = 18.38, ["Neon"] = 2.24, ["Neon|Fly"] = 31.2, ["Neon|Ride"] = 28.23, ["Neon|Fly|Ride"] = 68.92, ["Mega"] = 21, ["Mega|Fly"] = 85.47, ["Mega|Ride"] = 46.15, ["Mega|Fly|Ride"] = 103.42}},
    ["rbxassetid://99323773370664"] = {name = "Dire Wolf", prices = {["default"] = 9.08, ["Fly"] = 104.52, ["Ride"] = 46.75, ["Fly|Ride"] = 171.77, ["Neon"] = 31.63, ["Neon|Fly"] = 92.39, ["Neon|Ride"] = 54.92, ["Neon|Fly|Ride"] = 169.32, ["Mega"] = 131.25, ["Mega|Ride"] = 160.31, ["Mega|Fly|Ride"] = 232.32}},
    ["rbxassetid://17649307413"] = {name = "Mini Pig", prices = {["default"] = 1181.25, ["Ride"] = 1309.88, ["Fly|Ride"] = 1311.72, ["Neon"] = 3903.39, ["Neon|Ride"] = 3866.81, ["Neon|Fly|Ride"] = 3873.64, ["Mega"] = 17975.37, ["Mega|Fly|Ride"] = 13636.88}},
    ["rbxassetid://12720029753"] = {name = "Border Collie", prices = {["default"] = 459.38, ["Ride"] = 523.68, ["Fly|Ride"] = 510.06, ["Neon|Ride"] = 1907.47, ["Neon|Fly|Ride"] = 1874.25, ["Mega"] = 13857.86, ["Mega|Fly|Ride"] = 6680.57}},
    ["rbxassetid://4440866760"] = {name = "Pig", prices = {["default"] = 262.5, ["Fly"] = 451.49, ["Ride"] = 302.4, ["Fly|Ride"] = 433.13, ["Neon"] = 656.25, ["Neon|Fly"] = 836.08, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 801.14, ["Mega|Fly|Ride"] = 2428.13}},
    ["rbxassetid://4506925854"] = {name = "Arctic Fox", prices = {["default"] = 283.17, ["Fly"] = 279.05, ["Ride"] = 315, ["Fly|Ride"] = 418.69, ["Neon"] = 721.88, ["Neon|Ride"] = 808.8, ["Neon|Fly|Ride"] = 853.13, ["Mega|Ride"] = 3675, ["Mega|Fly|Ride"] = 3001.48}},
    ["rbxassetid://11758575618"] = {name = "Black Moon Bear", prices = {["default"] = 2.1, ["Fly"] = 24.05, ["Ride"] = 14.41, ["Fly|Ride"] = 28.23, ["Neon"] = 4.52, ["Neon|Ride"] = 43.1, ["Neon|Fly|Ride"] = 59.07, ["Mega"] = 83.68, ["Mega|Ride"] = 73.91, ["Mega|Fly|Ride"] = 98.44}},
    ["rbxassetid://15547272520"] = {name = "Christmas Pudding Pup", prices = {["default"] = 262.5, ["Fly"] = 412.82, ["Ride"] = 372.37, ["Fly|Ride"] = 393.75, ["Neon"] = 1078.62, ["Neon|Ride"] = 1153.59, ["Neon|Fly|Ride"] = 918.75, ["Mega"] = 3694.37, ["Mega|Ride"] = 3412.5, ["Mega|Fly|Ride"] = 3281.25}},
    ["rbxassetid://78519945248690"] = {name = "Zombie Chick", prices = {["default"] = 2.63, ["Fly"] = 183.75, ["Ride"] = 17.46, ["Neon"] = 6.56, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 254.63, ["Mega"] = 84, ["Mega|Ride"] = 129.84, ["Mega|Fly|Ride"] = 116.02}},
    ["rbxassetid://10357178561"] = {name = "Ibis", prices = {["default"] = 2.1, ["Fly"] = 19.85, ["Ride"] = 29.89, ["Fly|Ride"] = 49.88, ["Neon"] = 7.44, ["Neon|Ride"] = 62.36, ["Neon|Fly|Ride"] = 119.16, ["Mega|Ride"] = 132.74, ["Mega|Fly|Ride"] = 150.81}},
    ["rbxassetid://96759122303055"] = {name = "Clubtail Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 57.75, ["Neon"] = 3.29, ["Neon|Ride"] = 28.88, ["Mega"] = 23.44, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://12778628897"] = {name = "Karate Gorilla", prices = {["default"] = 32.33, ["Ride"] = 66.9, ["Fly|Ride"] = 459.38, ["Neon"] = 273, ["Neon|Ride"] = 420, ["Mega"] = 1540.55, ["Mega|Ride"] = 897.75, ["Mega|Fly|Ride"] = 972.57}},
    ["rbxassetid://13104121371"] = {name = "Poison Dart Frog", prices = {["default"] = 4.19, ["Fly"] = 65.61, ["Ride"] = 18.9, ["Neon"] = 32.82, ["Mega"] = 202.76, ["Mega|Ride"] = 315.62}},
    ["rbxassetid://71881209536633"] = {name = "Humbug", prices = {["default"] = 2.1, ["Ride"] = 45.94, ["Neon"] = 2.1, ["Neon|Fly"] = 44.96, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 139.91, ["Mega"] = 19.69, ["Mega|Fly"] = 100.49, ["Mega|Ride"] = 154.76, ["Mega|Fly|Ride"] = 369.47}},
    ["rbxassetid://11109314958"] = {name = "Ghost Wolf", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 18.38, ["Fly|Ride"] = 49.97, ["Neon"] = 6.02, ["Neon|Fly"] = 89.12, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 82.69, ["Mega"] = 64.32, ["Mega|Fly"] = 196.33, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 140.04}},
    ["rbxassetid://16088267136"] = {name = "Wildfire Hawk", prices = {["default"] = 2.1, ["Fly"] = 45.94, ["Ride"] = 30.32, ["Fly|Ride"] = 55.26, ["Neon"] = 25.1, ["Neon|Ride"] = 90.57, ["Neon|Fly|Ride"] = 262.4, ["Mega"] = 237.57, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://16898328648"] = {name = "Preppy Capuchin Monkey", prices = {["default"] = 9.19, ["Ride"] = 24.66, ["Fly|Ride"] = 1575, ["Neon"] = 131.25, ["Mega"] = 461.83, ["Mega|Ride"] = 334.44, ["Mega|Fly|Ride"] = 341.25}},
    ["rbxassetid://15921713413"] = {name = "Thorny Devil", prices = {["default"] = 2.1, ["Ride"] = 24.91, ["Fly|Ride"] = 87.94, ["Neon"] = 37.05, ["Neon|Ride"] = 80.07, ["Neon|Fly|Ride"] = 692.91, ["Mega"] = 431.92, ["Mega|Ride"] = 418.04}},
    ["rbxassetid://16441364976"] = {name = "Gold Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 13.88, ["Fly|Ride"] = 83.62, ["Neon"] = 3.89, ["Neon|Ride"] = 25.09, ["Neon|Fly|Ride"] = 167.23, ["Mega"] = 39.38, ["Mega|Ride"] = 124.95, ["Mega|Fly|Ride"] = 313.53}},
    ["rbxassetid://8077189117"] = {name = "Puffin", prices = {["default"] = 166.69, ["Fly"] = 196.88, ["Ride"] = 190.32, ["Fly|Ride"] = 242.82, ["Neon"] = 855.09, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 890.42, ["Neon|Fly|Ride"] = 696.99, ["Mega"] = 8360.64, ["Mega|Fly|Ride"] = 3609.73}},
    ["rbxassetid://8663441120"] = {name = "Lunar Tiger", prices = {["default"] = 2.1, ["Fly"] = 18.32, ["Ride"] = 15.68, ["Fly|Ride"] = 33.45, ["Neon"] = 2.37, ["Neon|Fly"] = 56.45, ["Neon|Ride"] = 24.23, ["Neon|Fly|Ride"] = 68.99, ["Mega"] = 39.38, ["Mega|Ride"] = 70.85, ["Mega|Fly|Ride"] = 91.88}},
    ["rbxassetid://17174216294"] = {name = "Skunk", prices = {["default"] = 13.05, ["Ride"] = 39.38, ["Fly|Ride"] = 236.25, ["Neon"] = 77.1, ["Neon|Ride"] = 146.67, ["Neon|Fly|Ride"] = 308.36, ["Mega"] = 315, ["Mega|Ride"] = 303.09, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://13981141292"] = {name = "Kiwi", prices = {["default"] = 19.09, ["Ride"] = 114.58, ["Neon"] = 137, ["Neon|Ride"] = 295.71, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 696.41, ["Mega|Ride"] = 812.44, ["Mega|Fly|Ride"] = 808.9}},
    ["rbxassetid://3409443617"] = {name = "Meerkat", prices = {["default"] = 161.43, ["Fly"] = 249.38, ["Ride"] = 196.81, ["Fly|Ride"] = 290.18, ["Neon"] = 716.63, ["Neon|Ride"] = 804.72, ["Neon|Fly|Ride"] = 770.28, ["Mega|Fly|Ride"] = 3163.47}},
    ["rbxassetid://99042906016947"] = {name = "Seafoam Butterfly", prices = {["default"] = 20.61, ["Neon"] = 111.57, ["Mega"] = 327.48, ["Mega|Ride"] = 249.38, ["Mega|Fly|Ride"] = 697.09}},
    ["rbxassetid://15504847683"] = {name = "Gingerbread Hare", prices = {["default"] = 26.25, ["Ride"] = 54.66, ["Fly|Ride"] = 626.01, ["Neon"] = 161.69, ["Neon|Ride"] = 498.75, ["Neon|Fly|Ride"] = 836.08, ["Mega"] = 597.81, ["Mega|Ride"] = 890.38, ["Mega|Fly|Ride"] = 1881.16}},
    ["rbxassetid://15302316802"] = {name = "Peppermint Penguin", prices = {["default"] = 997.5, ["Ride"] = 1048.59, ["Fly|Ride"] = 1094.86, ["Neon|Ride"] = 6270.49, ["Neon|Fly|Ride"] = 3915.93, ["Mega|Fly|Ride"] = 19508.51}},
    ["rbxassetid://10318106124"] = {name = "Scarlet Butterfly", prices = {["default"] = 11.81, ["Fly"] = 43.32, ["Ride"] = 27.19, ["Fly|Ride"] = 62.68, ["Neon"] = 37.31, ["Neon|Fly"] = 111.57, ["Neon|Ride"] = 77.38, ["Neon|Fly|Ride"] = 200.82, ["Mega"] = 173.51, ["Mega|Fly"] = 558.09, ["Mega|Ride"] = 200.95, ["Mega|Fly|Ride"] = 415.96}},
    ["rbxassetid://14145989411"] = {name = "Toy Poodle", prices = {["default"] = 3.87, ["Fly"] = 52.5, ["Ride"] = 25.78, ["Neon"] = 36.16, ["Neon|Ride"] = 157.66, ["Neon|Fly|Ride"] = 144.74, ["Mega"] = 196.88, ["Mega|Ride"] = 292.64, ["Mega|Fly|Ride"] = 279.05}},
    ["rbxassetid://82833859118891"] = {name = "Snowy Mammoth", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Fly|Ride"] = 942.38, ["Neon"] = 7.9, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 308.36, ["Mega"] = 135.19, ["Mega|Ride"] = 157.49, ["Mega|Fly|Ride"] = 556}},
    ["rbxassetid://12917346501"] = {name = "Happy Duckling", prices = {["default"] = 18.36, ["Ride"] = 33.66, ["Fly|Ride"] = 91.88, ["Neon"] = 52.5, ["Neon|Ride"] = 95.62, ["Neon|Fly|Ride"] = 171.77, ["Mega"] = 262.5, ["Mega|Ride"] = 332.07, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://7064993901"] = {name = "2021 Uplift Butterfly", prices = {["default"] = 2.1, ["Fly"] = 19.74, ["Ride"] = 14.44, ["Fly|Ride"] = 39.11, ["Neon"] = 14.06, ["Neon|Ride"] = 31.18, ["Neon|Fly|Ride"] = 68.25, ["Mega"] = 279.05, ["Mega|Ride"] = 96.16, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://10926054144"] = {name = "Slug", prices = {["default"] = 2.1, ["Ride"] = 22.32, ["Neon"] = 6.33, ["Neon|Fly"] = 13125, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 140.44, ["Mega"] = 100, ["Mega|Ride"] = 154.88, ["Mega|Fly|Ride"] = 111.84}},
    ["rbxassetid://11571113906"] = {name = "Glacier Moth", prices = {["default"] = 186.37, ["Ride"] = 447.3, ["Fly|Ride"] = 473.82, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 1385.79, ["Mega|Fly|Ride"] = 3247.08}},
    ["rbxassetid://73641371341710"] = {name = "Ice Cube", prices = {["default"] = 3.94, ["Ride"] = 27.19, ["Neon"] = 7.39, ["Neon|Fly"] = 77.39, ["Neon|Ride"] = 40.27, ["Neon|Fly|Ride"] = 9754.79, ["Mega"] = 77.52, ["Mega|Ride"] = 119.16, ["Mega|Fly|Ride"] = 223.67}},
    ["rbxassetid://13077767764"] = {name = "Eel", prices = {["default"] = 3.68, ["Fly"] = 408.19, ["Neon"] = 32.42, ["Mega"] = 209.01, ["Mega|Ride"] = 250.57}},
    ["rbxassetid://134995672989153"] = {name = "Hammerhead Shark", prices = {["default"] = 2.1, ["Fly"] = 81.53, ["Ride"] = 23.63, ["Neon"] = 7.02, ["Neon|Fly|Ride"] = 203.03, ["Mega"] = 94.5, ["Mega|Ride"] = 211.35, ["Mega|Fly|Ride"] = 385.49}},
    ["rbxassetid://15555939727"] = {name = "Snow Monkey", prices = {["default"] = 127.32, ["Ride"] = 144.38, ["Fly|Ride"] = 307.19, ["Neon"] = 393.74, ["Neon|Ride"] = 523.69, ["Neon|Fly|Ride"] = 546.59, ["Mega"] = 1812.18, ["Mega|Ride"] = 1650.2, ["Mega|Fly|Ride"] = 1588.54}},
    ["rbxassetid://11758575992"] = {name = "Water Rabbit", prices = {["default"] = 15.74, ["Ride"] = 58.91, ["Fly|Ride"] = 522.56, ["Neon"] = 120.75, ["Neon|Fly"] = 230.98, ["Neon|Fly|Ride"] = 275.63, ["Mega"] = 498.75, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 651.11}},
    ["rbxassetid://90987982535884"] = {name = "Great Pyrenees", prices = {["default"] = 17.67, ["Ride"] = 39.29, ["Neon"] = 103.15, ["Neon|Ride"] = 116.82, ["Neon|Fly|Ride"] = 158.02, ["Mega"] = 393.74, ["Mega|Ride"] = 474.52, ["Mega|Fly|Ride"] = 432.7}},
    ["rbxassetid://84560154336174"] = {name = "Jumping Spider", prices = {["default"] = 2.05, ["Ride"] = 31.18, ["Neon"] = 2.91, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 32.28, ["Mega"] = 31.44, ["Mega|Ride"] = 74.73, ["Mega|Fly|Ride"] = 209.03}},
    ["rbxassetid://4506847061"] = {name = "Reindeer", prices = {["default"] = 65.63, ["Fly"] = 78.01, ["Ride"] = 84, ["Fly|Ride"] = 169.31, ["Neon"] = 377.16, ["Neon|Ride"] = 326.08, ["Neon|Fly|Ride"] = 291.38, ["Mega|Fly|Ride"] = 903}},
    ["rbxassetid://98687388677942"] = {name = "Moonpine", prices = {["default"] = 2.1, ["Ride"] = 19.93, ["Neon"] = 6.24, ["Neon|Ride"] = 36.6, ["Neon|Fly|Ride"] = 588, ["Mega"] = 60.62}},
    ["rbxassetid://11109032702"] = {name = "Green Amazon", prices = {["default"] = 13.12, ["Fly"] = 53.82, ["Ride"] = 29.43, ["Fly|Ride"] = 98.44, ["Neon"] = 46.19, ["Neon|Ride"] = 48.09, ["Neon|Fly|Ride"] = 119.16, ["Mega"] = 380.63, ["Mega|Ride"] = 391.85, ["Mega|Fly|Ride"] = 446.93}},
    ["rbxassetid://3743730108"] = {name = "Black Panther", prices = {["default"] = 37.38, ["Ride"] = 76.13, ["Fly|Ride"] = 140.34, ["Neon"] = 225.31, ["Neon|Ride"] = 279.28, ["Neon|Fly|Ride"] = 346.19, ["Mega|Ride"] = 1120.34, ["Mega|Fly|Ride"] = 945}},
    ["rbxassetid://3181727398"] = {name = "Chocolate Labrador", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 15.7, ["Fly|Ride"] = 47.23, ["Neon"] = 2.1, ["Neon|Fly"] = 27.72, ["Neon|Ride"] = 17.05, ["Neon|Fly|Ride"] = 24.82, ["Mega"] = 18.82, ["Mega|Fly"] = 41.82, ["Mega|Ride"] = 30.32, ["Mega|Fly|Ride"] = 68.25}},
    ["rbxassetid://134636987874448"] = {name = "Nebula Snake", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Fly|Ride"] = 98.65, ["Neon"] = 15.74, ["Neon|Ride"] = 90.93, ["Neon|Fly|Ride"] = 111.46, ["Mega"] = 220.49, ["Mega|Ride"] = 128.51, ["Mega|Fly|Ride"] = 418.69}},
    ["rbxassetid://13104122150"] = {name = "Hippo", prices = {["default"] = 17.41, ["Ride"] = 71.15, ["Neon"] = 131.25, ["Neon|Ride"] = 154.74, ["Neon|Fly|Ride"] = 616.69, ["Mega"] = 558.09, ["Mega|Ride"] = 514.26, ["Mega|Fly|Ride"] = 628.68}},
    ["rbxassetid://103821295208934"] = {name = "Black Rhino", prices = {["default"] = 2.1, ["Ride"] = 23, ["Neon"] = 2.1, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 22.05, ["Mega|Ride"] = 67.45, ["Mega|Fly|Ride"] = 380.63}},
    ["rbxassetid://14782580070"] = {name = "Undead Elk", prices = {["default"] = 4.11, ["Fly"] = 210, ["Ride"] = 27.19, ["Fly|Ride"] = 94.5, ["Neon"] = 45.93, ["Neon|Ride"] = 86.73, ["Neon|Fly|Ride"] = 182.62, ["Mega"] = 627.06, ["Mega|Fly"] = 787.5, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 416.95}},
    ["rbxassetid://8566683782"] = {name = "Giant Blue Scarab", prices = {["default"] = 7.88, ["Fly"] = 41.82, ["Ride"] = 25.09, ["Fly|Ride"] = 46.2, ["Neon"] = 112.22, ["Neon|Ride"] = 77.32, ["Neon|Fly|Ride"] = 328.13, ["Mega|Ride"] = 579, ["Mega|Fly|Ride"] = 461.88}},
    ["rbxassetid://14850232913"] = {name = "Cute-A-Cabra", prices = {["default"] = 2.1, ["Ride"] = 20.96, ["Neon"] = 10.63, ["Neon|Fly"] = 699.57, ["Neon|Ride"] = 28.23, ["Mega"] = 149.62, ["Mega|Ride"] = 278.01, ["Mega|Fly|Ride"] = 274.87}},
    ["rbxassetid://15508248825"] = {name = "Eggnog Dog", prices = {["default"] = 15.75, ["Fly"] = 2090.17, ["Ride"] = 133.79, ["Neon"] = 105, ["Neon|Ride"] = 209.64, ["Neon|Fly|Ride"] = 6158.67, ["Mega"] = 288.75, ["Mega|Ride"] = 517.33, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://17822797244"] = {name = "Orange Betta Fish", prices = {["default"] = 2.1, ["Fly"] = 32.82, ["Ride"] = 22.97, ["Fly|Ride"] = 126.45, ["Neon"] = 5.91, ["Neon|Ride"] = 20.9, ["Mega"] = 81.58, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 408.19, ["Mega|Fly|Ride"] = 288.74}},
    ["rbxassetid://9922274393"] = {name = "Retired Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://103431939950304"] = {name = "Pink Dog", prices = {["default"] = 2.1, ["Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Ride"] = 28.23, ["Mega"] = 27.49, ["Mega|Ride"] = 124.38}},
    ["rbxassetid://15227882502"] = {name = "Christmas Future Egg", prices = {["default"] = 30.55}},
    ["rbxassetid://12597276740"] = {name = "Red Sand Dollar", prices = {["default"] = 52.5, ["Fly"] = 77.34, ["Ride"] = 59.11, ["Fly|Ride"] = 138.37, ["Neon"] = 223.67, ["Neon|Ride"] = 279.05, ["Neon|Fly|Ride"] = 522.56, ["Mega|Ride"] = 974.03, ["Mega|Fly|Ride"] = 767.1}},
    ["rbxassetid://136447612467002"] = {name = "Glyptodon Ducky", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Fly|Ride"] = 140.05, ["Neon"] = 2.49, ["Mega"] = 25.1, ["Mega|Ride"] = 103.48, ["Mega|Fly|Ride"] = 312.5}},
    ["rbxassetid://101033810950061"] = {name = "Sea Slug", prices = {["default"] = 523.68, ["Ride"] = 590.63, ["Fly|Ride"] = 539.21, ["Neon"] = 4180.33, ["Neon|Ride"] = 2481.04, ["Neon|Fly|Ride"] = 1575, ["Mega"] = 16721.28, ["Mega|Fly|Ride"] = 5838.88}},
    ["rbxassetid://14353536658"] = {name = "Birthday Butterfly 2023", prices = {["default"] = 3.61, ["Fly"] = 26.24, ["Ride"] = 38.96, ["Fly|Ride"] = 46.2, ["Neon"] = 28.23, ["Neon|Ride"] = 98.22, ["Neon|Fly|Ride"] = 558.09, ["Mega|Fly|Ride"] = 551.38}},
    ["rbxassetid://9938967851"] = {name = "Tan Chow-Chow", prices = {["default"] = 2.1, ["Fly"] = 91.88, ["Ride"] = 18.8, ["Fly|Ride"] = 49.13, ["Neon"] = 39.38, ["Neon|Ride"] = 35.47, ["Neon|Fly|Ride"] = 85.47, ["Mega"] = 279.05, ["Mega|Ride"] = 154.76, ["Mega|Fly|Ride"] = 249.79}},
    ["rbxassetid://14448124117"] = {name = "Chipmunk", prices = {["default"] = 14.44, ["Ride"] = 76.13, ["Fly|Ride"] = 167.23, ["Neon"] = 64.19, ["Neon|Ride"] = 140.05, ["Neon|Fly|Ride"] = 140.05, ["Mega"] = 1045.09, ["Mega|Ride"] = 550.77, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://13104108894"] = {name = "Lammergeier", prices = {["default"] = 2.47, ["Fly"] = 49.13, ["Ride"] = 31.5, ["Fly|Ride"] = 393.75, ["Neon"] = 39.38, ["Mega"] = 290.55, ["Mega|Fly|Ride"] = 708.75}},
    ["rbxassetid://14446659851"] = {name = "Raccoon", prices = {["default"] = 12.28, ["Ride"] = 91.88, ["Fly|Ride"] = 157.5, ["Neon"] = 91.88, ["Neon|Ride"] = 140.05, ["Neon|Fly|Ride"] = 279.05, ["Mega"] = 349.08, ["Mega|Ride"] = 424.99, ["Mega|Fly|Ride"] = 501.64}},
    ["rbxassetid://84477079324217"] = {name = "Peachick", prices = {["default"] = 4.96, ["Fly"] = 105, ["Ride"] = 25.31, ["Fly|Ride"] = 131.25, ["Neon"] = 24.05, ["Neon|Ride"] = 70.03, ["Neon|Fly|Ride"] = 184.78, ["Mega"] = 170.63, ["Mega|Fly"] = 482.84, ["Mega|Ride"] = 271.73}},
    ["rbxassetid://9718162456"] = {name = "Donkey", prices = {["default"] = 2.1, ["Fly"] = 41.82, ["Ride"] = 17.07, ["Fly|Ride"] = 75.26, ["Neon"] = 2.1, ["Neon|Fly"] = 41.99, ["Neon|Ride"] = 24.04, ["Neon|Fly|Ride"] = 59.99, ["Mega"] = 15.67, ["Mega|Fly"] = 77.39, ["Mega|Ride"] = 36.74, ["Mega|Fly|Ride"] = 55.42}},
    ["rbxassetid://93800993117604"] = {name = "Love Bird", prices = {["default"] = 14.21, ["Ride"] = 37.41, ["Fly|Ride"] = 56.45, ["Neon"] = 53.11, ["Neon|Fly"] = 385.72, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 120.21, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://13665143675"] = {name = "Lion Cub", prices = {["default"] = 241.26, ["Ride"] = 294.4, ["Fly|Ride"] = 308.36, ["Neon"] = 1254.1, ["Neon|Ride"] = 1246.88, ["Neon|Fly|Ride"] = 1360.71, ["Mega"] = 4965.75, ["Mega|Fly|Ride"] = 3937.5}},
    ["rbxassetid://13883284001"] = {name = "Ice Cream Hermit Crab", prices = {["default"] = 65.63, ["Ride"] = 140.05, ["Fly|Ride"] = 215.25, ["Neon"] = 377.65, ["Neon|Ride"] = 558.09, ["Neon|Fly|Ride"] = 606.16, ["Mega|Ride"] = 1952.23, ["Mega|Fly|Ride"] = 2230.22}},
    ["rbxassetid://8938701212"] = {name = "Woodpecker", prices = {["default"] = 2.1, ["Fly"] = 28.23, ["Ride"] = 24.94, ["Fly|Ride"] = 37.31, ["Neon"] = 9.06, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 53.45, ["Mega"] = 46.2, ["Mega|Fly"] = 207.99, ["Mega|Ride"] = 90.93, ["Mega|Fly|Ride"] = 154.66}},
    ["rbxassetid://4800190034"] = {name = "Toucan", prices = {["default"] = 2.1, ["Fly"] = 19.59, ["Ride"] = 12.47, ["Fly|Ride"] = 26.25, ["Neon"] = 6.29, ["Neon|Fly"] = 28.23, ["Neon|Ride"] = 18.82, ["Neon|Fly|Ride"] = 56.45, ["Mega"] = 78.68, ["Mega|Ride"] = 99.75, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://15886122789"] = {name = "Deathstalker Scorpion", prices = {["default"] = 2.1, ["Ride"] = 18.9, ["Fly|Ride"] = 98.44, ["Neon"] = 13.13, ["Neon|Fly|Ride"] = 209.03, ["Mega"] = 131.25}},
    ["rbxassetid://12139402705"] = {name = "Sheeeeep", prices = {["default"] = 227.07, ["Fly"] = 461.89, ["Ride"] = 301.88, ["Fly|Ride"] = 308.36, ["Neon"] = 2157.22, ["Neon|Ride"] = 1324.13, ["Neon|Fly|Ride"] = 1394.15, ["Mega|Ride"] = 8360.64, ["Mega|Fly|Ride"] = 4317.24}},
    ["rbxassetid://7126720389"] = {name = "Hydra", prices = {["default"] = 2.63, ["Fly"] = 20.9, ["Ride"] = 15.28, ["Fly|Ride"] = 31.73, ["Neon"] = 15.68, ["Neon|Fly"] = 154.76, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 59.07, ["Mega"] = 262.16, ["Mega|Ride"] = 154.76, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://17662289865"] = {name = "Punk Pony", prices = {["default"] = 2.35, ["Ride"] = 39.38, ["Fly|Ride"] = 209.03, ["Neon"] = 11.69, ["Neon|Ride"] = 74.21, ["Neon|Fly|Ride"] = 223.67, ["Mega"] = 84, ["Mega|Ride"] = 170.37, ["Mega|Fly|Ride"] = 331.45}},
    ["rbxassetid://84009422958505"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Ride"] = 20.91, ["Neon"] = 3.35, ["Neon|Ride"] = 26.52, ["Mega"] = 62.71, ["Mega|Ride"] = 61.87}},
    ["rbxassetid://9473352533"] = {name = "Space Whale", prices = {["default"] = 9.85, ["Fly"] = 54.74, ["Ride"] = 19.95, ["Fly|Ride"] = 45.94, ["Neon"] = 145.28, ["Neon|Fly"] = 111.84, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 219.45, ["Mega"] = 571.66, ["Mega|Ride"] = 358.49, ["Mega|Fly|Ride"] = 761.25}},
    ["rbxassetid://71528203783155"] = {name = "Pupcake", prices = {["default"] = 41.99, ["Ride"] = 65.63, ["Fly|Ride"] = 209.99, ["Neon"] = 105, ["Neon|Fly"] = 230.98, ["Neon|Ride"] = 178.33, ["Neon|Fly|Ride"] = 293.69, ["Mega"] = 548.56, ["Mega|Fly"] = 2194.67, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 497.44}},
    ["rbxassetid://4440867010"] = {name = "Drake", prices = {["default"] = 24.92, ["Fly"] = 41.82, ["Ride"] = 33.47, ["Fly|Ride"] = 61.69, ["Neon"] = 105, ["Neon|Ride"] = 162, ["Neon|Fly|Ride"] = 219.19, ["Mega|Ride"] = 783.12, ["Mega|Fly|Ride"] = 1036.88}},
    ["rbxassetid://9708962205"] = {name = "Parakeet", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 12.78, ["Fly|Ride"] = 29.08, ["Neon"] = 2.1, ["Neon|Fly"] = 27.55, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 56.45, ["Mega"] = 18.38, ["Mega|Ride"] = 43.32, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://4883302468"] = {name = "Shrew", prices = {["default"] = 183.75, ["Fly"] = 236.25, ["Ride"] = 204.75, ["Fly|Ride"] = 295.32, ["Neon|Ride"] = 912.87, ["Neon|Fly|Ride"] = 1082.71, ["Mega|Fly|Ride"] = 3342.18}},
    ["rbxassetid://11507151679"] = {name = "Irish Elk", prices = {["default"] = 9.96, ["Fly"] = 65.63, ["Ride"] = 45.94, ["Neon"] = 111.57, ["Neon|Ride"] = 137.96, ["Mega"] = 315, ["Mega|Ride"] = 433.72, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://17163957321"] = {name = "Blue Jay", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 15.74, ["Fly|Ride"] = 59.07, ["Neon"] = 15.69, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 61.67, ["Mega|Fly"] = 111.57, ["Mega|Ride"] = 66.9, ["Mega|Fly|Ride"] = 257.01}},
    ["rbxassetid://8705079225"] = {name = "Abyssinian Cat", prices = {["default"] = 2.1, ["Fly"] = 140.04, ["Ride"] = 28.23, ["Fly|Ride"] = 41.82, ["Neon"] = 2.1, ["Neon|Fly"] = 31.2, ["Neon|Ride"] = 23.62, ["Neon|Fly|Ride"] = 97.02, ["Mega"] = 22.09, ["Mega|Fly"] = 136.91, ["Mega|Ride"] = 44.94, ["Mega|Fly|Ride"] = 108.83}},
    ["rbxassetid://17059483392"] = {name = "Velociraptor", prices = {["default"] = 2.63, ["Fly"] = 20.91, ["Ride"] = 20.91, ["Fly|Ride"] = 140.05, ["Neon"] = 11.38, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 140.05, ["Mega"] = 116.7, ["Mega|Ride"] = 116.75, ["Mega|Fly|Ride"] = 418.04}},
    ["rbxassetid://16548686870"] = {name = "Hamster", prices = {["default"] = 10.13, ["Fly"] = 32.26, ["Ride"] = 19.69, ["Fly|Ride"] = 46.57, ["Neon"] = 42.25, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 124.69, ["Mega"] = 376.24, ["Mega|Ride"] = 338.39, ["Mega|Fly|Ride"] = 381.94}},
    ["rbxassetid://13883285383"] = {name = "Castle Hermit Crab", prices = {["default"] = 6.18, ["Ride"] = 39.38, ["Neon"] = 53.13, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 210, ["Mega|Ride"] = 177.19, ["Mega|Fly|Ride"] = 250.83}},
    ["rbxassetid://82240382561696"] = {name = "Cocoadile", prices = {["default"] = 2.1, ["Neon"] = 3.21, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 19.15, ["Mega|Ride"] = 58.02, ["Mega|Fly|Ride"] = 242.71}},
    ["rbxassetid://74702714943302"] = {name = "Grave Owl", prices = {["default"] = 9.26, ["Ride"] = 26.25, ["Fly|Ride"] = 94.07, ["Neon"] = 26.25, ["Neon|Fly"] = 102.92, ["Neon|Ride"] = 45.93, ["Neon|Fly|Ride"] = 119.68, ["Mega"] = 141.1, ["Mega|Ride"] = 166.19, ["Mega|Fly|Ride"] = 274.16}},
    ["rbxassetid://97556530589327"] = {name = "Bison", prices = {["default"] = 2.1, ["Ride"] = 210, ["Neon"] = 6.25, ["Neon|Ride"] = 91.81, ["Mega"] = 24.68, ["Mega|Ride"] = 56.67, ["Mega|Fly|Ride"] = 615.9}},
    ["rbxassetid://11694855214"] = {name = "Shetland Pony Dark Brown", prices = {["default"] = 2.1, ["Fly"] = 40.05, ["Ride"] = 16.73, ["Fly|Ride"] = 114.59, ["Neon"] = 6.39, ["Neon|Ride"] = 27.87, ["Neon|Fly|Ride"] = 105, ["Mega"] = 56.43, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 195.8}},
    ["rbxassetid://14398823196"] = {name = "Alpaca", prices = {["default"] = 1050, ["Ride"] = 1032.94, ["Fly|Ride"] = 1179.26, ["Neon|Fly|Ride"] = 4097.94, ["Mega|Fly|Ride"] = 14212.4}},
    ["rbxassetid://5721843716"] = {name = "Pterodactyl", prices = {["default"] = 2.1, ["Fly"] = 12.44, ["Ride"] = 15.64, ["Fly|Ride"] = 41.82, ["Neon"] = 15.85, ["Neon|Fly"] = 28.88, ["Neon|Ride"] = 28.23, ["Neon|Fly|Ride"] = 99.75, ["Mega|Fly|Ride"] = 129.94}},
    ["rbxassetid://82057257613990"] = {name = "Unicorn Ducky", prices = {["default"] = 2.1, ["Ride"] = 28.23, ["Fly|Ride"] = 65.63, ["Neon"] = 7.88, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 69.22, ["Mega|Ride"] = 83.97, ["Mega|Fly|Ride"] = 214.43}},
    ["rbxassetid://4708551366"] = {name = "Frog", prices = {["default"] = 8.55, ["Fly"] = 23.63, ["Ride"] = 23.12, ["Fly|Ride"] = 36.75, ["Neon"] = 82, ["Neon|Ride"] = 37.38, ["Neon|Fly|Ride"] = 91.88, ["Mega|Ride"] = 832.13, ["Mega|Fly|Ride"] = 348.84}},
    ["rbxassetid://4800189682"] = {name = "Starfish", prices = {["default"] = 2.1, ["Fly"] = 40.74, ["Ride"] = 13.13, ["Fly|Ride"] = 30.95, ["Neon"] = 7.76, ["Neon|Fly"] = 74.76, ["Neon|Ride"] = 18.06, ["Neon|Fly|Ride"] = 59.84, ["Mega"] = 65.63, ["Mega|Ride"] = 99.75, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://16736753854"] = {name = "Candy Cane Snail", prices = {["default"] = 49.14, ["Ride"] = 91.88, ["Neon"] = 184.84, ["Neon|Ride"] = 338.63, ["Mega"] = 769.13, ["Mega|Ride"] = 981.85}},
    ["rbxassetid://10393730410"] = {name = "Orca", prices = {["default"] = 2.1, ["Fly"] = 24.05, ["Ride"] = 21.63, ["Fly|Ride"] = 62.87, ["Neon"] = 4.64, ["Neon|Ride"] = 27.75, ["Mega"] = 77.42, ["Mega|Ride"] = 103.11, ["Mega|Fly|Ride"] = 209.03}},
    ["rbxassetid://111642509798043"] = {name = "Toxic Kaijunior", prices = {["default"] = 2.1, ["Fly"] = 73.5, ["Ride"] = 18.16, ["Fly|Ride"] = 65.63, ["Neon"] = 13.1, ["Neon|Fly"] = 146.32, ["Neon|Ride"] = 35.21, ["Neon|Fly|Ride"] = 140.04, ["Mega"] = 131.24, ["Mega|Ride"] = 237.25, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://14146181621"] = {name = "Tawny Frogmouth", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Fly|Ride"] = 65.58, ["Neon"] = 17.07, ["Neon|Fly"] = 62.37, ["Mega"] = 110.78}},
    ["rbxassetid://9474010501"] = {name = "Ribbon Seal", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 13.94, ["Fly|Ride"] = 40.78, ["Neon"] = 3.93, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 83.61, ["Mega"] = 40.78, ["Mega|Fly"] = 108.94, ["Mega|Ride"] = 73.02, ["Mega|Fly|Ride"] = 118.12}},
    ["rbxassetid://6776872152"] = {name = "Red Squirrel", prices = {["default"] = 23.61, ["Fly"] = 35.52, ["Ride"] = 16.84, ["Fly|Ride"] = 37.14, ["Neon|Ride"] = 119.16, ["Neon|Fly|Ride"] = 104.52, ["Mega"] = 836.08, ["Mega|Ride"] = 517.33, ["Mega|Fly|Ride"] = 376.24}},
    ["rbxassetid://84140820920420"] = {name = "Siamese Cat", prices = {["default"] = 761.25, ["Ride"] = 843.94, ["Fly|Ride"] = 866.25, ["Neon"] = 2015.99, ["Neon|Ride"] = 1837.5, ["Neon|Fly|Ride"] = 1939.88, ["Mega"] = 6967.56, ["Mega|Ride"] = 7664.63, ["Mega|Fly|Ride"] = 4825.19}},
    ["rbxassetid://3181727773"] = {name = "Bunny", prices = {["default"] = 2.05, ["Fly"] = 54.28, ["Ride"] = 15.26, ["Fly|Ride"] = 37.64, ["Neon"] = 3.93, ["Neon|Fly"] = 28.23, ["Neon|Ride"] = 16.73, ["Neon|Fly|Ride"] = 64.31, ["Mega"] = 31.29, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 135.48}},
    ["rbxassetid://17120012859"] = {name = "Praying Mantis", prices = {["default"] = 5.9, ["Ride"] = 53.29, ["Fly|Ride"] = 116.82, ["Neon"] = 52.5, ["Neon|Ride"] = 125.99, ["Neon|Fly|Ride"] = 209.03, ["Mega"] = 157.5, ["Mega|Ride"] = 265.59, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://4440866528"] = {name = "Turkey", prices = {["default"] = 80.64, ["Ride"] = 70.01, ["Fly|Ride"] = 154.76, ["Neon"] = 488.07, ["Neon|Ride"] = 397.57, ["Neon|Fly|Ride"] = 517.33, ["Mega"] = 2926.32, ["Mega|Fly|Ride"] = 1766.2}},
    ["rbxassetid://9287841987"] = {name = "Black Springer Spaniel", prices = {["default"] = 28.72, ["Ride"] = 90.57, ["Fly|Ride"] = 196.88, ["Neon"] = 291.38, ["Neon|Ride"] = 105, ["Mega"] = 656.25, ["Mega|Ride"] = 652.15, ["Mega|Fly|Ride"] = 836.08}},
    ["rbxassetid://87613898139280"] = {name = "Ranger Beaver", prices = {["default"] = 10.48, ["Ride"] = 32.8, ["Fly|Ride"] = 209.03, ["Neon"] = 81.36, ["Neon|Ride"] = 137.96, ["Neon|Fly|Ride"] = 209.03, ["Mega"] = 418.04, ["Mega|Ride"] = 361.6, ["Mega|Fly|Ride"] = 445.22}},
    ["rbxassetid://88389663444803"] = {name = "Mirai Moth", prices = {["default"] = 32.69, ["Fly"] = 111.84, ["Ride"] = 108.98, ["Neon"] = 121.22, ["Neon|Ride"] = 354.55, ["Neon|Fly|Ride"] = 461.94, ["Mega"] = 308.27, ["Mega|Ride"] = 340.74, ["Mega|Fly|Ride"] = 538.79}},
    ["rbxassetid://128469688002747"] = {name = "Moonlight Moth", prices = {["default"] = 14.34, ["Ride"] = 46.2, ["Neon"] = 161.54, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 525, ["Mega"] = 656.15, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 769.79}},
    ["rbxassetid://13936753561"] = {name = "Dylan", prices = {["default"] = 3.87}},
    ["rbxassetid://10606175827"] = {name = "Koi Carp", prices = {["default"] = 6.02, ["Ride"] = 27.57, ["Fly|Ride"] = 59.07, ["Neon"] = 25.93, ["Neon|Fly"] = 196.88, ["Neon|Ride"] = 62.71, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 243.38, ["Mega|Ride"] = 207.94, ["Mega|Fly|Ride"] = 237.54}},
    ["rbxassetid://84529929751558"] = {name = "Old King Coal", prices = {["default"] = 2.1, ["Ride"] = 96.93, ["Neon"] = 15.74, ["Mega"] = 367.5, ["Mega|Fly|Ride"] = 940.59}},
    ["rbxassetid://11706110842"] = {name = "Snowball Pet", prices = {["default"] = 45.87, ["Fly"] = 417, ["Ride"] = 59.07, ["Fly|Ride"] = 118.84, ["Neon"] = 292.64, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 216.57, ["Mega"] = 704.66, ["Mega|Ride"] = 628.69, ["Mega|Fly|Ride"] = 628.26}},
    ["rbxassetid://6404812664"] = {name = "Ladybug", prices = {["default"] = 3.42, ["Fly"] = 15.69, ["Ride"] = 17.07, ["Fly|Ride"] = 32.42, ["Neon"] = 19.87, ["Neon|Fly"] = 39.77, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 50.7, ["Mega"] = 328.13, ["Mega|Ride"] = 243.74, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://95046891836017"] = {name = "Clover Cow", prices = {["default"] = 3.93, ["Ride"] = 23, ["Fly|Ride"] = 83.94, ["Neon"] = 14.44, ["Neon|Fly"] = 2309.66, ["Neon|Ride"] = 26.54, ["Neon|Fly|Ride"] = 90.96, ["Mega"] = 105, ["Mega|Fly"] = 301.45, ["Mega|Ride"] = 167.23, ["Mega|Fly|Ride"] = 285.76}},
    ["rbxassetid://123759251940984"] = {name = "Oakee Knight", prices = {["default"] = 2.1, ["Neon"] = 7.62, ["Neon|Ride"] = 197.49, ["Mega"] = 140.05}},
    ["rbxassetid://9287842106"] = {name = "Brown Springer Spaniel", prices = {["default"] = 32.82, ["Fly"] = 83.62, ["Ride"] = 35.55, ["Fly|Ride"] = 73.34, ["Neon"] = 188.11, ["Neon|Ride"] = 174.55, ["Neon|Fly|Ride"] = 500.6, ["Mega|Ride"] = 767.1, ["Mega|Fly|Ride"] = 681.19}},
    ["rbxassetid://83890934284839"] = {name = "Zeopod", prices = {["default"] = 2.1, ["Ride"] = 45.94, ["Neon"] = 13.13, ["Neon|Fly"] = 145.69, ["Neon|Fly|Ride"] = 140.05, ["Mega"] = 103.48, ["Mega|Ride"] = 208.11}},
    ["rbxassetid://107096792267421"] = {name = "General Sheepdog", prices = {["default"] = 5.97, ["Ride"] = 140.63, ["Neon"] = 52.5, ["Neon|Ride"] = 154.76, ["Neon|Fly|Ride"] = 292.64, ["Mega"] = 262.5, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 1078.62}},
    ["rbxassetid://5721844511"] = {name = "Woolly Mammoth", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 15.74, ["Fly|Ride"] = 70.03, ["Neon"] = 7.86, ["Neon|Ride"] = 39.73, ["Neon|Fly|Ride"] = 81.25, ["Mega|Ride"] = 167.35, ["Mega|Fly|Ride"] = 252.92}},
    ["rbxassetid://8143039445"] = {name = "Summer Walrus", prices = {["default"] = 3.66, ["Fly"] = 52.5, ["Ride"] = 23.59, ["Neon"] = 91.88, ["Neon|Ride"] = 125.42, ["Mega"] = 308.36, ["Mega|Ride"] = 140.05, ["Mega|Fly|Ride"] = 417.38}},
    ["rbxassetid://136696735147963"] = {name = "Chilling Spider", prices = {["default"] = 3.61, ["Ride"] = 129.31, ["Neon"] = 16.73, ["Neon|Ride"] = 108.56, ["Neon|Fly|Ride"] = 209.03, ["Mega"] = 140.6, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 312.5}},
    ["rbxassetid://133768672320906"] = {name = "Catte", prices = {["default"] = 32.81, ["Fly"] = 91.88, ["Ride"] = 73.85, ["Fly|Ride"] = 131.25, ["Neon"] = 194.4, ["Neon|Ride"] = 209.03, ["Mega"] = 836.08, ["Mega|Ride"] = 1254.1, ["Mega|Fly|Ride"] = 866.25}},
    ["rbxassetid://12139319231"] = {name = "Feesh", prices = {["default"] = 18.25, ["Ride"] = 112.18, ["Neon"] = 110.94, ["Neon|Ride"] = 590.63, ["Neon|Fly|Ride"] = 385.72, ["Mega"] = 322.18, ["Mega|Ride"] = 769.13, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://13685039170"] = {name = "Lobster", prices = {["default"] = 6.93, ["Ride"] = 105, ["Neon"] = 108.45, ["Mega"] = 428.46, ["Mega|Ride"] = 1541.7, ["Mega|Fly|Ride"] = 1672.14}},
    ["rbxassetid://87668315398037"] = {name = "Mecha R4BBIT", prices = {["default"] = 10.47, ["Ride"] = 105, ["Fly|Ride"] = 262.5, ["Neon"] = 52.5, ["Neon|Ride"] = 282.19, ["Mega"] = 519.75, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 912.37}},
    ["rbxassetid://120262676323297"] = {name = "Kelp Hunter", prices = {["default"] = 5.25, ["Neon"] = 50.18, ["Mega"] = 836.08}},
    ["rbxassetid://12403864254"] = {name = "Gorilla", prices = {["default"] = 2.1, ["Fly"] = 24.9, ["Ride"] = 20.37, ["Fly|Ride"] = 52.5, ["Neon"] = 3.84, ["Neon|Fly"] = 52.5, ["Neon|Ride"] = 26.85, ["Neon|Fly|Ride"] = 59.07, ["Mega"] = 59.91, ["Mega|Ride"] = 52.68, ["Mega|Fly|Ride"] = 171.42}},
    ["rbxassetid://124908510040897"] = {name = "Mistletroll", prices = {["default"] = 4.82, ["Ride"] = 26.56, ["Fly|Ride"] = 104.52, ["Neon"] = 31.29, ["Neon|Fly"] = 461.94, ["Neon|Ride"] = 110.15, ["Neon|Fly|Ride"] = 164.07, ["Mega"] = 108.75, ["Mega|Ride"] = 236.25, ["Mega|Fly|Ride"] = 461.94}},
    ["rbxassetid://11189235896"] = {name = "Persian Cat", prices = {["default"] = 2.1, ["Fly"] = 28.23, ["Ride"] = 14.43, ["Fly|Ride"] = 32.27, ["Neon"] = 5.25, ["Neon|Fly"] = 32.42, ["Neon|Ride"] = 25.3, ["Neon|Fly|Ride"] = 66.9, ["Mega"] = 42.39, ["Mega|Ride"] = 83.62, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://14457148635"] = {name = "Magma Snail", prices = {["default"] = 2.39, ["Fly"] = 59.07, ["Ride"] = 23.09, ["Fly|Ride"] = 78.75, ["Neon"] = 15.67, ["Neon|Ride"] = 92.39, ["Neon|Fly|Ride"] = 259.2, ["Mega"] = 189.05, ["Mega|Ride"] = 137.82, ["Mega|Fly|Ride"] = 308.36}},
    ["rbxassetid://11694853423"] = {name = "Shetland Pony White", prices = {["default"] = 3.93, ["Ride"] = 27.57, ["Fly|Ride"] = 99.75, ["Neon|Ride"] = 132.74, ["Mega"] = 418.04, ["Mega|Fly|Ride"] = 974.03}},
    ["rbxassetid://4621220568"] = {name = "Rat", prices = {["default"] = 3.07, ["Fly"] = 19.69, ["Ride"] = 19.69, ["Fly|Ride"] = 43.32, ["Neon"] = 16.26, ["Neon|Ride"] = 33.49, ["Neon|Fly|Ride"] = 97.13, ["Mega"] = 232.02, ["Mega|Ride"] = 174.57, ["Mega|Fly|Ride"] = 278.25}},
    ["rbxassetid://8938702150"] = {name = "Pine Marten", prices = {["default"] = 2.1, ["Fly"] = 33.72, ["Ride"] = 20.9, ["Fly|Ride"] = 59.57, ["Neon"] = 15.68, ["Mega"] = 166.57, ["Mega|Ride"] = 124.69, ["Mega|Fly|Ride"] = 488.07}},
    ["rbxassetid://120359009390464"] = {name = "Turtle Doves", prices = {["default"] = 3.94, ["Fly"] = 918.75, ["Ride"] = 64.82, ["Neon"] = 17.14, ["Neon|Fly"] = 41.99, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 209.03, ["Mega"] = 92.02, ["Mega|Ride"] = 305.82, ["Mega|Fly|Ride"] = 290.07}},
    ["rbxassetid://71032455578324"] = {name = "Chihuahua", prices = {["default"] = 10.39, ["Ride"] = 52.5, ["Fly|Ride"] = 278.01, ["Neon"] = 91.88, ["Neon|Ride"] = 125.99, ["Neon|Fly|Ride"] = 346.46, ["Mega"] = 276.94, ["Mega|Fly"] = 976.12, ["Mega|Ride"] = 328.13, ["Mega|Fly|Ride"] = 517.33}},
    ["rbxassetid://11505487641"] = {name = "Ram", prices = {["default"] = 52.5, ["Fly"] = 184.77, ["Ride"] = 85.32, ["Fly|Ride"] = 91.88, ["Neon"] = 209.01, ["Neon|Ride"] = 275.91, ["Neon|Fly|Ride"] = 320.85, ["Mega"] = 1232.2, ["Mega|Ride"] = 997.5, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://117821626163847"] = {name = "Chanekeh", prices = {["default"] = 2.1, ["Ride"] = 19.34, ["Fly|Ride"] = 65.63, ["Neon"] = 3.4, ["Neon|Ride"] = 17.2, ["Mega"] = 17.07, ["Mega|Ride"] = 69.28, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://14266737982"] = {name = "Cassowary", prices = {["default"] = 3.66, ["Ride"] = 131.25, ["Neon"] = 49.51, ["Mega"] = 312.38, ["Mega|Ride"] = 404.46, ["Mega|Fly|Ride"] = 836.08}},
    ["rbxassetid://13693650831"] = {name = "Leopard Shark", prices = {["default"] = 51.19, ["Ride"] = 115.5, ["Neon"] = 297.62, ["Neon|Ride"] = 277.16, ["Neon|Fly|Ride"] = 614.52, ["Mega|Fly|Ride"] = 1237.4}},
    ["rbxassetid://100909868233186"] = {name = "Kappakid", prices = {["default"] = 6.29, ["Fly"] = 190.32, ["Ride"] = 32.1, ["Fly|Ride"] = 126, ["Neon"] = 24.97, ["Neon|Ride"] = 59.59, ["Neon|Fly|Ride"] = 140.05, ["Mega"] = 156.19, ["Mega|Ride"] = 195.44, ["Mega|Fly|Ride"] = 311.45}},
    ["rbxassetid://127061844219486"] = {name = "Patchy Bear", prices = {["default"] = 2.1, ["Fly"] = 157.5, ["Ride"] = 55.9, ["Fly|Ride"] = 79.41, ["Neon"] = 3.94, ["Neon|Ride"] = 26.14, ["Mega"] = 19.92, ["Mega|Fly"] = 104.52, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 122.33}},
    ["rbxassetid://6998402749"] = {name = "Merhorse", prices = {["default"] = 3.29, ["Fly"] = 23.63, ["Ride"] = 14.44, ["Fly|Ride"] = 32.82, ["Neon"] = 13.01, ["Neon|Fly"] = 26.57, ["Neon|Ride"] = 34.85, ["Neon|Fly|Ride"] = 75.64, ["Mega"] = 111.84, ["Mega|Ride"] = 140.05, ["Mega|Fly|Ride"] = 210.12}},
    ["rbxassetid://3181727196"] = {name = "Beaver", prices = {["default"] = 2.1, ["Fly"] = 12.55, ["Ride"] = 18.45, ["Neon"] = 2.63, ["Neon|Fly"] = 92.39, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 87.28, ["Mega"] = 82.01, ["Mega|Ride"] = 69.55, ["Mega|Fly|Ride"] = 120.21}},
    ["rbxassetid://10377935981"] = {name = "Badger", prices = {["default"] = 2.1, ["Ride"] = 15.65, ["Fly|Ride"] = 90.93, ["Neon"] = 3.94, ["Neon|Fly"] = 56.45, ["Neon|Ride"] = 19.66, ["Neon|Fly|Ride"] = 52.26, ["Mega"] = 35.07, ["Mega|Fly"] = 168, ["Mega|Ride"] = 65.84, ["Mega|Fly|Ride"] = 131.14}},
    ["rbxassetid://118143096743818"] = {name = "Granny Wolf", prices = {["default"] = 2.1, ["Neon"] = 2.37, ["Neon|Ride"] = 41.82, ["Mega"] = 21, ["Mega|Ride"] = 104.52, ["Mega|Fly|Ride"] = 255.94}},
    ["rbxassetid://18819382634"] = {name = "Singularity Beetle", prices = {["default"] = 5.08, ["Ride"] = 157.5, ["Fly|Ride"] = 355.35, ["Neon"] = 22.66, ["Neon|Fly"] = 140.05, ["Neon|Ride"] = 40.43, ["Neon|Fly|Ride"] = 627.06, ["Mega"] = 207.38, ["Mega|Ride"] = 292.64, ["Mega|Fly|Ride"] = 705.48}},
    ["rbxassetid://13664716167"] = {name = "Ostrich", prices = {["default"] = 6.18, ["Ride"] = 26.25, ["Fly|Ride"] = 83.62, ["Neon"] = 74.46, ["Neon|Ride"] = 135.85, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 372.06, ["Mega|Ride"] = 418.04, ["Mega|Fly|Ride"] = 364.88}},
    ["rbxassetid://3710822879"] = {name = "Penguin", prices = {["default"] = 5.25, ["Fly"] = 19.69, ["Ride"] = 16.21, ["Fly|Ride"] = 49.13, ["Neon"] = 41.74, ["Neon|Fly"] = 105.09, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 98.24, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://12778628745"] = {name = "Chef Gorilla", prices = {["default"] = 59.07, ["Ride"] = 98.22, ["Fly|Ride"] = 262.49, ["Neon"] = 538.13, ["Neon|Ride"] = 522.56, ["Mega"] = 3079.92, ["Mega|Ride"] = 1952.23}},
    ["rbxassetid://138841259551372"] = {name = "Vermilion Butterfly", prices = {["default"] = 10.49, ["Ride"] = 39.9, ["Neon"] = 65.63, ["Neon|Fly"] = 125.42, ["Mega"] = 607.03, ["Mega|Fly"] = 641.7, ["Mega|Ride"] = 575.86, ["Mega|Fly|Ride"] = 1020.48}},
    ["rbxassetid://3181727125"] = {name = "Snow Puma", prices = {["default"] = 2.1, ["Fly"] = 20.81, ["Ride"] = 14.42, ["Fly|Ride"] = 54.36, ["Neon"] = 2.61, ["Neon|Fly"] = 41.82, ["Neon|Ride"] = 19.87, ["Neon|Fly|Ride"] = 41.11, ["Mega"] = 56.45, ["Mega|Ride"] = 104.52, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://3181728160"] = {name = "Shiba Inu", prices = {["default"] = 2.1, ["Fly"] = 12.55, ["Ride"] = 13.13, ["Fly|Ride"] = 22.14, ["Neon"] = 4.9, ["Neon|Fly"] = 26.14, ["Neon|Ride"] = 16.73, ["Neon|Fly|Ride"] = 41.95, ["Mega"] = 39.34, ["Mega|Ride"] = 54.51, ["Mega|Fly|Ride"] = 94.5}},
    ["rbxassetid://3261465893"] = {name = "Blue Dog", prices = {["default"] = 366.85, ["Fly"] = 415.75, ["Ride"] = 504.42, ["Fly|Ride"] = 518.44, ["Neon|Fly|Ride"] = 1755.07}},
    ["rbxassetid://15504846154"] = {name = "Eggnog Hare", prices = {["default"] = 11.81, ["Ride"] = 72.19, ["Fly|Ride"] = 72.19, ["Neon"] = 44.65, ["Mega"] = 605.11, ["Mega|Ride"] = 369.55, ["Mega|Fly|Ride"] = 1254.1}},
    ["rbxassetid://4708551244"] = {name = "Dingo", prices = {["default"] = 2.1, ["Fly"] = 28.23, ["Ride"] = 17.07, ["Fly|Ride"] = 52.5, ["Neon"] = 3.15, ["Neon|Ride"] = 12.55, ["Neon|Fly|Ride"] = 39.31, ["Mega"] = 76.79, ["Mega|Ride"] = 56.44, ["Mega|Fly|Ride"] = 91.25}},
    ["rbxassetid://140434791311540"] = {name = "French Bulldog", prices = {["default"] = 57.74, ["Ride"] = 104.99, ["Fly|Ride"] = 270.93, ["Neon"] = 155.49, ["Neon|Ride"] = 279.05, ["Neon|Fly|Ride"] = 271.68, ["Mega"] = 881.53, ["Mega|Ride"] = 708.75, ["Mega|Fly|Ride"] = 987}},
    ["rbxassetid://5067924710"] = {name = "Monkey", prices = {["default"] = 2.1, ["Fly"] = 18.9, ["Ride"] = 13.12, ["Fly|Ride"] = 39.8, ["Neon"] = 5.18, ["Neon|Fly"] = 68.99, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 77.38, ["Mega"] = 72.45, ["Mega|Fly"] = 167.21, ["Mega|Ride"] = 92.66, ["Mega|Fly|Ride"] = 182.44}},
    ["rbxassetid://73677246948616"] = {name = "Black Tiger", prices = {["default"] = 2.1, ["Ride"] = 98.25, ["Fly|Ride"] = 1312.5, ["Neon"] = 2.63, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 33.51, ["Neon|Fly|Ride"] = 282.39, ["Mega"] = 14.43, ["Mega|Fly"] = 90.93, ["Mega|Ride"] = 56.39, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://17662893972"] = {name = "Pretty Pony", prices = {["default"] = 49.32, ["Fly"] = 144.38, ["Ride"] = 82.29, ["Neon"] = 174.43, ["Neon|Fly"] = 450.44, ["Neon|Ride"] = 203.44, ["Neon|Fly|Ride"] = 314.9, ["Mega"] = 667.73, ["Mega|Ride"] = 700.88, ["Mega|Fly|Ride"] = 771.75}},
    ["rbxassetid://16722908853"] = {name = "Dotted Eggy", prices = {["default"] = 2.1, ["Ride"] = 41.82, ["Neon"] = 6.12, ["Neon|Ride"] = 54.36, ["Mega"] = 62.36, ["Mega|Ride"] = 92.39, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://3409443896"] = {name = "Wild Boar", prices = {["default"] = 35.55, ["Fly"] = 140.05, ["Ride"] = 56.44, ["Fly|Ride"] = 207.99, ["Neon"] = 129.19, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 249.38, ["Mega|Ride"] = 1672.14, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://12432807176"] = {name = "Possum", prices = {["default"] = 3.93, ["Ride"] = 114.35, ["Neon"] = 45.19, ["Neon|Ride"] = 288.75, ["Mega"] = 209.03, ["Mega|Ride"] = 529.88, ["Mega|Fly|Ride"] = 396.58}},
    ["rbxassetid://94550121082603"] = {name = "Lionfish", prices = {["default"] = 2.61, ["Fly"] = 70.03, ["Ride"] = 18.82, ["Neon"] = 10.24, ["Neon|Ride"] = 171.83, ["Neon|Fly|Ride"] = 406.88, ["Mega"] = 138.02, ["Mega|Ride"] = 569.63, ["Mega|Fly|Ride"] = 519.75}},
    ["rbxassetid://15096097714"] = {name = "Evil Rock", prices = {["default"] = 14.36, ["Ride"] = 28.23, ["Neon"] = 399.29, ["Mega"] = 2090.17, ["Mega|Ride"] = 2607.94, ["Mega|Fly|Ride"] = 1232.2}},
    ["rbxassetid://117664495619345"] = {name = "Fire Foal", prices = {["default"] = 2.1, ["Fly"] = 104.5, ["Ride"] = 104.52, ["Neon"] = 3.94, ["Neon|Ride"] = 29.91, ["Neon|Fly|Ride"] = 127.77, ["Mega"] = 34.8, ["Mega|Fly"] = 158.61, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 273.82}},
    ["rbxassetid://8938701683"] = {name = "Red Cardinal", prices = {["default"] = 2.1, ["Fly"] = 26.78, ["Ride"] = 22.99, ["Fly|Ride"] = 72.17, ["Neon"] = 6.67, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 83.62, ["Mega"] = 195.44, ["Mega|Fly|Ride"] = 281.54}},
    ["rbxassetid://12489700965"] = {name = "Tarsier", prices = {["default"] = 6.93, ["Ride"] = 19.98, ["Fly|Ride"] = 140.05, ["Neon"] = 65.63, ["Neon|Ride"] = 82.25, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 836.08, ["Mega|Ride"] = 454.13, ["Mega|Fly|Ride"] = 465.94}},
    ["rbxassetid://11765322595"] = {name = "Gingerbread Reindeer", prices = {["default"] = 32.8, ["Ride"] = 68.25, ["Fly|Ride"] = 98.22, ["Neon"] = 139.13, ["Neon|Ride"] = 135.12, ["Neon|Fly|Ride"] = 308.31, ["Mega"] = 501.37, ["Mega|Ride"] = 645.88, ["Mega|Fly|Ride"] = 816.47}},
    ["rbxassetid://16382424275"] = {name = "Nautilus", prices = {["default"] = 34.65, ["Fly"] = 57.75, ["Ride"] = 32.81, ["Fly|Ride"] = 47.25, ["Neon"] = 83.61, ["Neon|Ride"] = 98.22, ["Neon|Fly|Ride"] = 230.98, ["Mega"] = 405.44, ["Mega|Ride"] = 362.65, ["Mega|Fly|Ride"] = 354.24}},
    ["rbxassetid://93997399823425"] = {name = "Chocolate Dutch Guinea Pig", prices = {["default"] = 53.8, ["Fly"] = 196.88, ["Ride"] = 91.88, ["Fly|Ride"] = 188.12, ["Neon"] = 284.82, ["Neon|Fly"] = 480.21, ["Neon|Ride"] = 323.33, ["Neon|Fly|Ride"] = 472.5, ["Mega"] = 1295.91, ["Mega|Ride"] = 1302, ["Mega|Fly|Ride"] = 1155}},
    ["rbxassetid://75866760046580"] = {name = "Skelebat", prices = {["default"] = 2.1, ["Ride"] = 23.61, ["Fly|Ride"] = 262.5, ["Neon"] = 16.73, ["Neon|Ride"] = 140.05, ["Neon|Fly|Ride"] = 313.53, ["Mega"] = 154.74, ["Mega|Ride"] = 154.76, ["Mega|Fly|Ride"] = 262.16}},
    ["rbxassetid://111661922676557"] = {name = "Momma Moose", prices = {["default"] = 5.33, ["Ride"] = 28.88, ["Fly|Ride"] = 118.13, ["Neon"] = 25.1, ["Neon|Ride"] = 41.82, ["Neon|Fly|Ride"] = 140.05, ["Mega"] = 140.03, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 261.29}},
    ["rbxassetid://17059860310"] = {name = "Elasmosaurus", prices = {["default"] = 8.5, ["Fly"] = 65.63, ["Ride"] = 33.46, ["Fly|Ride"] = 157.5, ["Neon"] = 38.8, ["Neon|Ride"] = 73.15, ["Neon|Fly|Ride"] = 163.06, ["Mega"] = 446.25, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://10306934599"] = {name = "Camel", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 14.49, ["Fly|Ride"] = 28.23, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 12.58, ["Neon|Fly|Ride"] = 41.78, ["Mega"] = 18.36, ["Mega|Fly"] = 70.03, ["Mega|Ride"] = 27.74, ["Mega|Fly|Ride"] = 88.75}},
    ["rbxassetid://13104107016"] = {name = "Puffer Fish", prices = {["default"] = 65.63, ["Fly"] = 140.05, ["Ride"] = 67.55, ["Fly|Ride"] = 279.05, ["Neon"] = 279.05, ["Neon|Fly"] = 2369.21, ["Neon|Ride"] = 279.05, ["Neon|Fly|Ride"] = 525, ["Mega"] = 830.86, ["Mega|Ride"] = 898.78, ["Mega|Fly|Ride"] = 885.94}},
    ["rbxassetid://17183022910"] = {name = "Mole", prices = {["default"] = 2.1, ["Fly"] = 20.91, ["Ride"] = 20.81, ["Fly|Ride"] = 89.25, ["Neon"] = 3.19, ["Neon|Fly|Ride"] = 100.49, ["Mega"] = 84.84, ["Mega|Fly"] = 111.84, ["Mega|Ride"] = 90.93, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://5721844051"] = {name = "Stegosaurus", prices = {["default"] = 2.1, ["Fly"] = 28.23, ["Ride"] = 15.74, ["Fly|Ride"] = 62.69, ["Neon"] = 10.84, ["Neon|Ride"] = 37.63, ["Neon|Fly|Ride"] = 83.15, ["Mega"] = 116.82, ["Mega|Ride"] = 418.04, ["Mega|Fly|Ride"] = 597.19}},
    ["rbxassetid://114921997566126"] = {name = "S'mores Raccoon", prices = {["default"] = 52.5, ["Fly"] = 167.22, ["Ride"] = 91.88, ["Fly|Ride"] = 195.57, ["Neon"] = 196.88, ["Neon|Ride"] = 308.36, ["Neon|Fly|Ride"] = 361.05, ["Mega"] = 931.88, ["Mega|Ride"] = 892.5, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://93038040448121"] = {name = "Nurse Shark", prices = {["default"] = 2.1, ["Ride"] = 28.2, ["Neon"] = 3.77, ["Neon|Ride"] = 1393.98, ["Neon|Fly|Ride"] = 105.1, ["Mega"] = 33.78, ["Mega|Ride"] = 85.32, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://13936750528"] = {name = "River", prices = {["default"] = 11.43}},
    ["rbxassetid://103142927308458"] = {name = "Black-Footed Ferret", prices = {["default"] = 2.1, ["Ride"] = 32.82, ["Fly|Ride"] = 208.94, ["Neon"] = 6.56, ["Neon|Ride"] = 30.97, ["Neon|Fly|Ride"] = 125.41, ["Mega"] = 36.11, ["Mega|Fly"] = 116.02, ["Mega|Ride"] = 90.48, ["Mega|Fly|Ride"] = 162.65}},
    ["rbxassetid://3199974219"] = {name = "Pet Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13803784751"] = {name = "Happy Clam", prices = {["default"] = 125.41, ["Ride"] = 170.63, ["Fly|Ride"] = 223.13, ["Neon"] = 501.65, ["Neon|Ride"] = 599.82, ["Neon|Fly|Ride"] = 735, ["Mega"] = 2230.22, ["Mega|Ride"] = 2798.74, ["Mega|Fly|Ride"] = 2379.4}},
    ["rbxassetid://13665210525"] = {name = "Warthog", prices = {["default"] = 3.76, ["Ride"] = 21, ["Neon"] = 18.38, ["Neon|Ride"] = 61.69, ["Mega"] = 134.74, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 249.33}},
    ["rbxassetid://18515939072"] = {name = "Black Marlin", prices = {["default"] = 2.1, ["Fly"] = 209.03, ["Neon"] = 3.91, ["Neon|Ride"] = 26.23, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 33.45, ["Mega|Ride"] = 77.35, ["Mega|Fly|Ride"] = 259.2}},
    ["rbxassetid://16075008092"] = {name = "Fanghorn Tortoise", prices = {["default"] = 3.62, ["Ride"] = 35.44, ["Neon"] = 17.57, ["Neon|Ride"] = 124.38, ["Neon|Fly|Ride"] = 154.76, ["Mega"] = 853.13, ["Mega|Ride"] = 627.06, ["Mega|Fly|Ride"] = 616.62}},
    ["rbxassetid://8566684181"] = {name = "Giant Black Scarab", prices = {["default"] = 11.71, ["Fly"] = 74.21, ["Ride"] = 17.34, ["Fly|Ride"] = 32.82, ["Neon"] = 63, ["Neon|Fly|Ride"] = 269.64, ["Mega"] = 230.95, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 538.13}},
    ["rbxassetid://118691035196137"] = {name = "Shiver Wolf", prices = {["default"] = 14.39, ["Ride"] = 63, ["Neon"] = 98.44, ["Neon|Ride"] = 157.7, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 538.13, ["Mega|Ride"] = 584.07, ["Mega|Fly|Ride"] = 577.5}},
    ["rbxassetid://3743735223"] = {name = "Brown Bear", prices = {["default"] = 137.82, ["Fly"] = 228.64, ["Ride"] = 181.13, ["Fly|Ride"] = 183.74, ["Neon"] = 620.46, ["Neon|Ride"] = 548.63, ["Neon|Fly|Ride"] = 557.82, ["Mega|Fly|Ride"] = 2585.55}},
    ["rbxassetid://3934251801"] = {name = "Sloth", prices = {["default"] = 7.59, ["Fly"] = 14.43, ["Ride"] = 17.05, ["Fly|Ride"] = 45.94, ["Neon"] = 40.05, ["Neon|Ride"] = 36.75, ["Neon|Fly|Ride"] = 60.87, ["Mega|Ride"] = 418.04, ["Mega|Fly|Ride"] = 354.38}},
    ["rbxassetid://12139338880"] = {name = "Frogspawn", prices = {["default"] = 2.61, ["Fly"] = 26.25, ["Ride"] = 23.59, ["Neon"] = 8.77, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 140.03, ["Mega|Ride"] = 132.56, ["Mega|Fly|Ride"] = 214.08}},
    ["rbxassetid://8070926551"] = {name = "Snow Leopard", prices = {["default"] = 6.93, ["Fly"] = 36.66, ["Ride"] = 53.82, ["Fly|Ride"] = 167.19, ["Neon"] = 73.16, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 836.08, ["Mega|Ride"] = 510.01, ["Mega|Fly|Ride"] = 1265.25}},
    ["rbxassetid://76712147705770"] = {name = "Tuxedo Cat", prices = {["default"] = 31.47, ["Ride"] = 59.14, ["Fly|Ride"] = 124.69, ["Neon"] = 162.12, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 320.85, ["Mega"] = 616.69, ["Mega|Fly"] = 976.12, ["Mega|Ride"] = 742.88, ["Mega|Fly|Ride"] = 864.78}},
    ["rbxassetid://15685468962"] = {name = "Tasmanian Devil", prices = {["default"] = 11.61, ["Fly"] = 65.63, ["Ride"] = 76.23, ["Neon"] = 124.16, ["Neon|Ride"] = 209.01, ["Mega"] = 385.59, ["Mega|Ride"] = 641.7, ["Mega|Fly|Ride"] = 729.48}},
    ["rbxassetid://123288277753363"] = {name = "Tri-horned Treehopper", prices = {["default"] = 194.25, ["Ride"] = 367.5, ["Fly|Ride"] = 459.38, ["Neon"] = 1078.53, ["Neon|Ride"] = 1181.25, ["Neon|Fly|Ride"] = 1226.94, ["Mega|Fly|Ride"] = 5642.4}},
    ["rbxassetid://6060987821"] = {name = "Yeti", prices = {["default"] = 19.69, ["Fly"] = 140.04, ["Ride"] = 36.75, ["Fly|Ride"] = 70.03, ["Neon"] = 230.98, ["Neon|Ride"] = 140.05, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 1195.69, ["Mega|Ride"] = 520.25, ["Mega|Fly|Ride"] = 695.63}},
    ["rbxassetid://9549841158"] = {name = "Zebra", prices = {["default"] = 2.1, ["Fly"] = 16.68, ["Ride"] = 11.82, ["Fly|Ride"] = 31.5, ["Neon"] = 2.1, ["Neon|Ride"] = 17, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 23, ["Mega|Fly"] = 33.46, ["Mega|Ride"] = 33.43, ["Mega|Fly|Ride"] = 108.74}},
    ["rbxassetid://13883282884"] = {name = "Hermit Crab", prices = {["default"] = 2.1, ["Ride"] = 17.34, ["Neon"] = 6.55, ["Neon|Ride"] = 39.15, ["Mega"] = 108.55, ["Mega|Ride"] = 104.9, ["Mega|Fly|Ride"] = 461.35}},
    ["rbxassetid://92626539723202"] = {name = "Sea Angel", prices = {["default"] = 2.1, ["Ride"] = 62.98, ["Fly|Ride"] = 41.82, ["Neon"] = 15.74, ["Neon|Ride"] = 77.39, ["Neon|Fly|Ride"] = 1181.25, ["Mega"] = 83.99, ["Mega|Fly"] = 299.95, ["Mega|Ride"] = 279.05, ["Mega|Fly|Ride"] = 342.57}},
    ["rbxassetid://15848329383"] = {name = "Jellyfish", prices = {["default"] = 289.8, ["Fly"] = 393.75, ["Ride"] = 367.5, ["Fly|Ride"] = 487.02, ["Neon"] = 1358.62, ["Neon|Ride"] = 1694.13, ["Neon|Fly|Ride"] = 1378.13, ["Mega|Fly|Ride"] = 4593.75}},
    ["rbxassetid://5721843846"] = {name = "Sabertooth", prices = {["default"] = 2.1, ["Fly"] = 70.03, ["Ride"] = 15.69, ["Fly|Ride"] = 41.79, ["Neon"] = 23.09, ["Neon|Ride"] = 44.63, ["Neon|Fly|Ride"] = 75.11, ["Mega|Fly|Ride"] = 457.65}},
    ["rbxassetid://9475753090"] = {name = "Albatross", prices = {["default"] = 3.93, ["Fly"] = 18.79, ["Ride"] = 14.63, ["Fly|Ride"] = 52.27, ["Neon"] = 46.2, ["Neon|Fly"] = 108.56, ["Neon|Ride"] = 35.55, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 415.96, ["Mega|Ride"] = 697.09, ["Mega|Fly|Ride"] = 224.44}},
    ["rbxassetid://96894173636082"] = {name = "Clementine Owl", prices = {["default"] = 3.29, ["Fly"] = 26.25, ["Ride"] = 22.44, ["Fly|Ride"] = 103.95, ["Neon"] = 10.48, ["Neon|Fly"] = 70.03, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 98.22, ["Mega"] = 133.79, ["Mega|Ride"] = 196.87, ["Mega|Fly|Ride"] = 274.32}},
    ["rbxassetid://10318105683"] = {name = "Orange Butterfly", prices = {["default"] = 24.94, ["Fly"] = 41.82, ["Ride"] = 28.23, ["Fly|Ride"] = 62.71, ["Neon"] = 91.88, ["Neon|Fly|Ride"] = 146.32, ["Mega"] = 940.59, ["Mega|Ride"] = 834, ["Mega|Fly|Ride"] = 610.25}},
    ["rbxassetid://15937689999"] = {name = "Rattlesnake", prices = {["default"] = 2.1, ["Fly"] = 315, ["Ride"] = 62.92, ["Fly|Ride"] = 42, ["Neon"] = 9.19, ["Neon|Ride"] = 114.19, ["Neon|Fly|Ride"] = 210, ["Mega"] = 100.64, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 596.54}},
    ["rbxassetid://10971808447"] = {name = "Evil Basilisk", prices = {["default"] = 3.51, ["Fly"] = 20.91, ["Ride"] = 26.25, ["Fly|Ride"] = 78.75, ["Neon"] = 57.37, ["Neon|Ride"] = 132.69, ["Mega"] = 697.09, ["Mega|Ride"] = 319.8, ["Mega|Fly|Ride"] = 780.94}},
    ["rbxassetid://99104623628550"] = {name = "Snorgle", prices = {["default"] = 2.1, ["Fly"] = 28.23, ["Ride"] = 30.19, ["Fly|Ride"] = 49.13, ["Neon"] = 3.84, ["Neon|Ride"] = 21.87, ["Neon|Fly|Ride"] = 209.03, ["Mega"] = 35.44, ["Mega|Ride"] = 140.86, ["Mega|Fly|Ride"] = 232.32}},
    ["rbxassetid://136705425555561"] = {name = "Emperor Shrimp", prices = {["default"] = 9.19, ["Neon"] = 44.14, ["Mega"] = 170.63, ["Mega|Fly|Ride"] = 627.06}},
    ["rbxassetid://14398819258"] = {name = "Longhorn Cow", prices = {["default"] = 10.37, ["Ride"] = 70.03, ["Fly|Ride"] = 140.05, ["Neon"] = 136.07, ["Mega"] = 287.38, ["Mega|Ride"] = 558.09, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://4708551284"] = {name = "Koala", prices = {["default"] = 8.28, ["Fly"] = 28.23, ["Ride"] = 19.55, ["Fly|Ride"] = 41.78, ["Neon"] = 28.23, ["Neon|Ride"] = 56.46, ["Neon|Fly|Ride"] = 109.73, ["Mega"] = 320.85, ["Mega|Ride"] = 314.99, ["Mega|Fly|Ride"] = 326.03}},
    ["rbxassetid://4115249264"] = {name = "Zombie Buffalo", prices = {["default"] = 179.54, ["Fly"] = 215.94, ["Ride"] = 208.69, ["Fly|Ride"] = 250.78, ["Neon"] = 942.68, ["Neon|Ride"] = 923.87, ["Neon|Fly|Ride"] = 843.94, ["Mega|Fly|Ride"] = 3108.08}},
    ["rbxassetid://8939633862"] = {name = "Salamander", prices = {["default"] = 2.63, ["Fly"] = 14.41, ["Ride"] = 13.83, ["Fly|Ride"] = 64.82, ["Neon"] = 28.23, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 138.02, ["Mega"] = 220.5, ["Mega|Ride"] = 344.14, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://7734902431"] = {name = "Halloween White Mummy Cat", prices = {["default"] = 2.1, ["Ride"] = 22.98, ["Fly|Ride"] = 59.83, ["Neon"] = 10.49, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 236.02, ["Mega"] = 124.69, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 410.82}},
    ["rbxassetid://115869632070663"] = {name = "Snowball Pug", prices = {["default"] = 53.31, ["Ride"] = 111.99, ["Fly|Ride"] = 210, ["Neon"] = 99.75, ["Neon|Ride"] = 239.48, ["Neon|Fly|Ride"] = 448.88, ["Mega"] = 336, ["Mega|Ride"] = 377.9, ["Mega|Fly|Ride"] = 435.75}},
    ["rbxassetid://8077189379"] = {name = "Husky", prices = {["default"] = 61.94, ["Ride"] = 70.03, ["Fly|Ride"] = 150.1, ["Neon"] = 328.13, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 404.41, ["Mega|Ride"] = 1132.69, ["Mega|Fly|Ride"] = 1220.63}},
    ["rbxassetid://98003529163435"] = {name = "Maine Coon", prices = {["default"] = 28.88, ["Ride"] = 56.44, ["Fly|Ride"] = 207.99, ["Neon"] = 79.78, ["Neon|Ride"] = 146.29, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 272.35, ["Mega|Ride"] = 235.12, ["Mega|Fly|Ride"] = 328.12}},
    ["rbxassetid://12488273089"] = {name = "Yellow-lipped Sea Krait", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 18.38, ["Fly|Ride"] = 33.58, ["Neon"] = 11.82, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 77.35, ["Mega"] = 68.96, ["Mega|Fly|Ride"] = 251.99}},
    ["rbxassetid://96760582519875"] = {name = "Cozy Mistletroll", prices = {["default"] = 15.64, ["Fly"] = 35.55, ["Ride"] = 90.93, ["Fly|Ride"] = 418.04, ["Neon"] = 82.69, ["Neon|Ride"] = 83.15, ["Neon|Fly|Ride"] = 418.04, ["Mega"] = 196.44, ["Mega|Ride"] = 261.19, ["Mega|Fly|Ride"] = 452.64}},
    ["rbxassetid://85229142142232"] = {name = "Bunny Swirl", prices = {["default"] = 69.57, ["Fly"] = 140.84, ["Ride"] = 136.5, ["Fly|Ride"] = 223.11, ["Neon"] = 154.88, ["Neon|Ride"] = 233.42, ["Neon|Fly|Ride"] = 314.98, ["Mega"] = 452.82, ["Mega|Ride"] = 434.44, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://121192022038625"] = {name = "Stygian Owl", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Neon"] = 4.97, ["Neon|Fly"] = 195.44, ["Neon|Ride"] = 79.8, ["Neon|Fly|Ride"] = 236.25, ["Mega"] = 40.69, ["Mega|Fly"] = 98.44, ["Mega|Ride"] = 137.95, ["Mega|Fly|Ride"] = 221.82}},
    ["rbxassetid://83732262844708"] = {name = "Pain au Chat", prices = {["default"] = 8.37, ["Ride"] = 56.44, ["Neon"] = 45.99, ["Neon|Ride"] = 393.75, ["Mega"] = 249.94, ["Mega|Ride"] = 450.44, ["Mega|Fly|Ride"] = 527}},
    ["rbxassetid://12792506715"] = {name = "Goose", prices = {["default"] = 1046.05, ["Fly"] = 1200.94, ["Ride"] = 892.5, ["Fly|Ride"] = 1031.62, ["Neon|Ride"] = 3310.89, ["Neon|Fly|Ride"] = 3260.2, ["Mega|Fly|Ride"] = 12318.49}},
    ["rbxassetid://12779257292"] = {name = "Pudding Cat", prices = {["default"] = 22.3, ["Ride"] = 74.82, ["Neon"] = 91.88, ["Neon|Ride"] = 266.51, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 517.13, ["Mega|Ride"] = 524.95, ["Mega|Fly|Ride"] = 690.94}},
    ["rbxassetid://83376259738301"] = {name = "Mrs. Whiskerpips", prices = {["default"] = 5.24, ["Fly"] = 46.82, ["Ride"] = 52.5, ["Fly|Ride"] = 262.5, ["Neon"] = 13, ["Neon|Fly"] = 88.85, ["Neon|Ride"] = 39.37, ["Neon|Fly|Ride"] = 107.63, ["Mega"] = 84.41, ["Mega|Ride"] = 107.6, ["Mega|Fly|Ride"] = 203.81}},
    ["rbxassetid://110894046614323"] = {name = "Partridge", prices = {["default"] = 9.19, ["Ride"] = 131.22, ["Neon"] = 78.75, ["Neon|Ride"] = 46.2, ["Neon|Fly|Ride"] = 157.82, ["Mega|Ride"] = 349.08, ["Mega|Fly|Ride"] = 770.28}},
    ["rbxassetid://114034119324343"] = {name = "Muskrat", prices = {["default"] = 2.1, ["Ride"] = 49.13, ["Fly|Ride"] = 41.82, ["Neon"] = 2.1, ["Neon|Ride"] = 23.08, ["Neon|Fly|Ride"] = 70.03, ["Mega"] = 16.96, ["Mega|Ride"] = 53.13, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://15547904644"] = {name = "Harp Seal", prices = {["default"] = 93.51, ["Ride"] = 136.68, ["Fly|Ride"] = 297.67, ["Neon"] = 301.88, ["Neon|Ride"] = 301.88, ["Neon|Fly|Ride"] = 435.75, ["Mega"] = 1086.74, ["Mega|Ride"] = 1224.85, ["Mega|Fly|Ride"] = 1172.07}},
    ["rbxassetid://14978702254"] = {name = "Scarecrow Cat", prices = {["default"] = 5.13, ["Fly"] = 101.07, ["Ride"] = 22.32, ["Fly|Ride"] = 808.4, ["Neon"] = 35.41, ["Neon|Ride"] = 84, ["Mega"] = 346.99, ["Mega|Ride"] = 228.89, ["Mega|Fly|Ride"] = 406.88}},
    ["rbxassetid://95871612352029"] = {name = "Cold Cube", prices = {["default"] = 2.1, ["Ride"] = 24.94, ["Neon"] = 11.58, ["Neon|Ride"] = 39.38, ["Mega"] = 154.72, ["Mega|Ride"] = 275.91, ["Mega|Fly|Ride"] = 386.54}},
    ["rbxassetid://114456035353449"] = {name = "Bauble Buddies", prices = {["default"] = 47.25, ["Fly"] = 152.06, ["Ride"] = 91.88, ["Fly|Ride"] = 91.88, ["Neon"] = 183.75, ["Neon|Ride"] = 279.01, ["Neon|Fly|Ride"] = 341.76, ["Mega"] = 393.75, ["Mega|Ride"] = 490.64, ["Mega|Fly|Ride"] = 418.59}},
    ["rbxassetid://15383967605"] = {name = "Gingerbread Mouse", prices = {["default"] = 15.74, ["Fly"] = 183.75, ["Ride"] = 45.94, ["Fly|Ride"] = 86.6, ["Neon"] = 91.88, ["Neon|Fly"] = 179.82, ["Neon|Ride"] = 230.98, ["Neon|Fly|Ride"] = 170.93, ["Mega"] = 383.78, ["Mega|Ride"] = 446.93, ["Mega|Fly|Ride"] = 623.43}},
    ["rbxassetid://11767069383"] = {name = "Woolly Rhino", prices = {["default"] = 47.08, ["Ride"] = 279.05, ["Fly|Ride"] = 656.25, ["Neon"] = 163.41, ["Neon|Ride"] = 558.09, ["Neon|Fly|Ride"] = 908.92, ["Mega"] = 1442.22, ["Mega|Ride"] = 1385.79, ["Mega|Fly|Ride"] = 1240.53}},
    ["rbxassetid://95133623103638"] = {name = "Samoyed", prices = {["default"] = 7.74, ["Neon"] = 19.65, ["Neon|Ride"] = 80.94, ["Neon|Fly|Ride"] = 224.44, ["Mega"] = 108.94, ["Mega|Ride"] = 143.97, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://8071236757"] = {name = "St Bernard", prices = {["default"] = 7.88, ["Fly"] = 39.38, ["Ride"] = 22.32, ["Fly|Ride"] = 140.05, ["Neon"] = 83.62, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 354.33, ["Mega|Ride"] = 380.63, ["Mega|Fly|Ride"] = 578.17}},
    ["rbxassetid://14276930615"] = {name = "Alley Cat", prices = {["default"] = 132.57, ["Ride"] = 156.19, ["Fly|Ride"] = 233.07, ["Neon"] = 459.38, ["Neon|Ride"] = 459.38, ["Neon|Fly|Ride"] = 624.35, ["Mega"] = 2098.69, ["Mega|Ride"] = 2361.19, ["Mega|Fly|Ride"] = 2049.42}},
    ["rbxassetid://6498256417"] = {name = "Dolphin", prices = {["default"] = 2.3, ["Fly"] = 15.54, ["Ride"] = 19.48, ["Fly|Ride"] = 43.02, ["Neon"] = 7.86, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 61.1, ["Mega"] = 99.3, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://7734900468"] = {name = "Halloween White Skeleton Dog", prices = {["default"] = 3.94, ["Fly"] = 39.94, ["Ride"] = 23.61, ["Fly|Ride"] = 62.71, ["Neon"] = 15.74, ["Neon|Ride"] = 35.41, ["Neon|Fly|Ride"] = 96.16, ["Mega"] = 200.95, ["Mega|Ride"] = 192.39, ["Mega|Fly|Ride"] = 349.08}},
    ["rbxassetid://9982202041"] = {name = "Poodle", prices = {["default"] = 2.1, ["Ride"] = 12.55, ["Fly|Ride"] = 29.61, ["Neon"] = 2.1, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 15.69, ["Neon|Fly|Ride"] = 36.57, ["Mega"] = 20.94, ["Mega|Ride"] = 31.2, ["Mega|Fly|Ride"] = 65.63}},
    ["rbxassetid://73671766703168"] = {name = "Pilot Gull", prices = {["default"] = 2.1, ["Ride"] = 31.37, ["Neon"] = 3.47, ["Neon|Ride"] = 41.82, ["Mega"] = 30.19, ["Mega|Fly"] = 118.13, ["Mega|Ride"] = 64.32, ["Mega|Fly|Ride"] = 138.59}},
    ["rbxassetid://14146127209"] = {name = "Indian Leopard", prices = {["default"] = 3.29, ["Fly"] = 131.04, ["Ride"] = 19.69, ["Neon"] = 10.95, ["Neon|Ride"] = 63, ["Mega"] = 105, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://113558592714438"] = {name = "Seabed Creeper", prices = {["default"] = 35.55, ["Ride"] = 130.97, ["Neon"] = 133.77, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 630, ["Mega"] = 433.72, ["Mega|Fly|Ride"] = 520.68}},
    ["rbxassetid://4281674713"] = {name = "Bee", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 14.15, ["Fly|Ride"] = 33.94, ["Neon"] = 14.43, ["Neon|Fly"] = 22.3, ["Neon|Ride"] = 24.46, ["Neon|Fly|Ride"] = 54.6, ["Mega"] = 154.76, ["Mega|Fly"] = 209.01, ["Mega|Ride"] = 137.96, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://5862774392"] = {name = "Bat", prices = {["default"] = 2.1, ["Fly"] = 105, ["Ride"] = 20.91, ["Fly|Ride"] = 44.1, ["Neon"] = 16.73, ["Neon|Fly"] = 68.15, ["Neon|Ride"] = 24.04, ["Neon|Fly|Ride"] = 77.33, ["Mega"] = 104.87, ["Mega|Fly"] = 195.44, ["Mega|Ride"] = 64.84, ["Mega|Fly|Ride"] = 136.91}},
    ["rbxassetid://18223359092"] = {name = "Birthday Butterfly 2024", prices = {["default"] = 2.1, ["Fly"] = 25.1, ["Ride"] = 24.93, ["Fly|Ride"] = 65.63, ["Neon"] = 5.03, ["Neon|Fly"] = 97.27, ["Neon|Ride"] = 23.07, ["Neon|Fly|Ride"] = 112.12, ["Mega"] = 103.77, ["Mega|Fly"] = 408.19, ["Mega|Ride"] = 154.76, ["Mega|Fly|Ride"] = 217.35}},
    ["rbxassetid://17822765706"] = {name = "Pink Betta Fish", prices = {["default"] = 10.39, ["Fly"] = 43.32, ["Ride"] = 131.25, ["Neon"] = 28.23, ["Neon|Ride"] = 111.82, ["Neon|Fly|Ride"] = 181.85, ["Mega"] = 244.56, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 418.04}},
    ["rbxassetid://14146174264"] = {name = "Rock Pigeon", prices = {["default"] = 5.25, ["Fly"] = 160.69, ["Neon"] = 84.82, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 728.44, ["Mega"] = 228.38, ["Mega|Ride"] = 313.69, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://11758575946"] = {name = "Water Moon Bear", prices = {["default"] = 3.93, ["Fly"] = 91.88, ["Ride"] = 18.82, ["Fly|Ride"] = 63.67, ["Neon"] = 19.65, ["Neon|Fly"] = 196.65, ["Neon|Ride"] = 60.62, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 183.75, ["Mega|Ride"] = 175.33, ["Mega|Fly|Ride"] = 279.05}},
    ["rbxassetid://6498256132"] = {name = "Seahorse", prices = {["default"] = 2.1, ["Fly"] = 20.69, ["Ride"] = 14.07, ["Fly|Ride"] = 70.88, ["Neon"] = 11.54, ["Neon|Fly"] = 85.47, ["Neon|Ride"] = 48.09, ["Neon|Fly|Ride"] = 98.25, ["Mega"] = 461.94, ["Mega|Ride"] = 154.76, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://13664973582"] = {name = "Many Mackerel", prices = {["default"] = 158.64, ["Fly"] = 393.75, ["Ride"] = 183.58, ["Fly|Ride"] = 393.75, ["Neon"] = 794.79, ["Neon|Ride"] = 920.73, ["Neon|Fly|Ride"] = 892.5, ["Mega|Fly|Ride"] = 3661.88}},
    ["rbxassetid://114806716799554"] = {name = "Ringmaster Gibbon", prices = {["default"] = 6.57, ["Ride"] = 61.74, ["Neon"] = 14.17, ["Neon|Fly|Ride"] = 230.98, ["Mega"] = 140.84, ["Mega|Ride"] = 267.88, ["Mega|Fly|Ride"] = 697.09}},
    ["rbxassetid://14360917588"] = {name = "Magma Moose", prices = {["default"] = 2.33, ["Fly"] = 32.82, ["Ride"] = 26.24, ["Fly|Ride"] = 91.69, ["Neon"] = 15.06, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 123.56, ["Mega"] = 203.44, ["Mega|Fly"] = 363.7, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 295.61}},
    ["rbxassetid://18957942216"] = {name = "Starhopper", prices = {["default"] = 2.49, ["Fly|Ride"] = 154.76, ["Neon"] = 37.8, ["Neon|Fly|Ride"] = 627.06, ["Mega"] = 412.76, ["Mega|Ride"] = 358.01, ["Mega|Fly|Ride"] = 279.05}},
    ["rbxassetid://3181727071"] = {name = "Puma", prices = {["default"] = 2.1, ["Fly"] = 26.17, ["Ride"] = 16.88, ["Fly|Ride"] = 38.19, ["Neon"] = 2.1, ["Neon|Fly"] = 17.9, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 43.19, ["Mega"] = 15.65, ["Mega|Fly|Ride"] = 47.61}},
    ["rbxassetid://4841039508"] = {name = "Rock", prices = {["default"] = 2.37, ["Fly"] = 23.91, ["Ride"] = 17.19, ["Fly|Ride"] = 57.91, ["Neon"] = 17.38, ["Neon|Ride"] = 33.45, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 209.03, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 230.98}},
    ["rbxassetid://94235745630523"] = {name = "Rainbow Trout", prices = {["default"] = 3.94, ["Ride"] = 45.94, ["Neon"] = 11.71, ["Neon|Ride"] = 279.05, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 82.69, ["Mega|Ride"] = 147.83, ["Mega|Fly|Ride"] = 450.19}},
    ["rbxassetid://4440867249"] = {name = "Llama", prices = {["default"] = 67.3, ["Fly"] = 129.61, ["Ride"] = 83.53, ["Fly|Ride"] = 158.13, ["Neon"] = 262.5, ["Neon|Ride"] = 354.37, ["Neon|Fly|Ride"] = 408.19, ["Mega|Ride"] = 3485.35, ["Mega|Fly|Ride"] = 1644.98}},
    ["rbxassetid://11571113805"] = {name = "Bloodhound", prices = {["default"] = 3.82, ["Fly"] = 65.63, ["Ride"] = 24.64, ["Fly|Ride"] = 65.54, ["Neon"] = 23.21, ["Neon|Ride"] = 62.71, ["Neon|Fly|Ride"] = 308.36, ["Mega"] = 154.62, ["Mega|Ride"] = 209.03, ["Mega|Fly|Ride"] = 229.69}},
    ["rbxassetid://78423968285099"] = {name = "Wren", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 56.45, ["Fly|Ride"] = 140.05, ["Neon"] = 9.35, ["Neon|Ride"] = 177.07, ["Neon|Fly|Ride"] = 518.02, ["Mega"] = 64.09, ["Mega|Fly"] = 407.6, ["Mega|Ride"] = 83.62, ["Mega|Fly|Ride"] = 207.99}},
    ["rbxassetid://110871792705214"] = {name = "Burger Bear", prices = {["default"] = 52.37, ["Fly"] = 124.58, ["Ride"] = 72.19, ["Fly|Ride"] = 157.5, ["Neon"] = 163.8, ["Neon|Ride"] = 156.03, ["Neon|Fly|Ride"] = 270.24, ["Mega"] = 552.57, ["Mega|Ride"] = 519.75, ["Mega|Fly|Ride"] = 734.99}},
    ["rbxassetid://3181727637"] = {name = "Fennec Fox", prices = {["default"] = 2.1, ["Ride"] = 16.73, ["Fly|Ride"] = 28.23, ["Neon"] = 2.1, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 12.55, ["Neon|Fly|Ride"] = 39.37, ["Mega"] = 18.38, ["Mega|Ride"] = 22.91, ["Mega|Fly|Ride"] = 78.75}},
    ["rbxassetid://115530716039589"] = {name = "Milk Choccybunny", prices = {["default"] = 2.1, ["Neon"] = 3.35, ["Neon|Ride"] = 140.05, ["Neon|Fly|Ride"] = 104.52, ["Mega"] = 26.25, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 81.43, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://83001092186817"] = {name = "White Choccybunny", prices = {["default"] = 2.35, ["Ride"] = 65.77, ["Neon"] = 9.19, ["Neon|Ride"] = 30.96, ["Neon|Fly|Ride"] = 181.22, ["Mega"] = 58.46, ["Mega|Ride"] = 127.32, ["Mega|Fly|Ride"] = 461.94}},
    ["rbxassetid://103795616446776"] = {name = "Waffle Wyrm", prices = {["default"] = 6.29, ["Fly"] = 56.43, ["Ride"] = 32.82, ["Fly|Ride"] = 91.86, ["Neon"] = 17.34, ["Neon|Fly"] = 83.62, ["Neon|Ride"] = 68.96, ["Neon|Fly|Ride"] = 132.72, ["Mega"] = 84.32, ["Mega|Fly"] = 187.69, ["Mega|Ride"] = 129.94, ["Mega|Fly|Ride"] = 245.06}},
    ["rbxassetid://9982358951"] = {name = "Orangutan", prices = {["default"] = 2.1, ["Fly"] = 15.69, ["Ride"] = 11.82, ["Fly|Ride"] = 24.94, ["Neon"] = 2.1, ["Neon|Ride"] = 30.18, ["Neon|Fly|Ride"] = 30.71, ["Mega"] = 18.38, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 21.41, ["Mega|Fly|Ride"] = 123.33}},
    ["rbxassetid://129021417712364"] = {name = "Kage Crow", prices = {["default"] = 9.19, ["Ride"] = 204.75, ["Neon"] = 59.83, ["Neon|Fly|Ride"] = 173.92, ["Mega"] = 376.24, ["Mega|Ride"] = 415.96, ["Mega|Fly|Ride"] = 387.74}},
    ["rbxassetid://4849941238"] = {name = "Hedgehog", prices = {["default"] = 3202.5, ["Ride"] = 3675, ["Fly|Ride"] = 2953.13, ["Neon|Fly|Ride"] = 10369.78}},
    ["rbxassetid://4800190144"] = {name = "Ginger Cat", prices = {["default"] = 2.1, ["Fly"] = 28.27, ["Ride"] = 16.73, ["Fly|Ride"] = 32.82, ["Neon"] = 5.24, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 23.01, ["Neon|Fly|Ride"] = 35.44, ["Mega"] = 51.19, ["Mega|Ride"] = 77.7, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://18119333909"] = {name = "Rodeo Bull", prices = {["default"] = 3.94, ["Ride"] = 26.25, ["Neon"] = 9.17, ["Neon|Ride"] = 70.03, ["Mega"] = 73.48, ["Mega|Ride"] = 135.87, ["Mega|Fly|Ride"] = 627.06}},
    ["rbxassetid://11837080223"] = {name = "Highland Cow", prices = {["default"] = 18.38, ["Ride"] = 30.19, ["Fly|Ride"] = 56.17, ["Neon"] = 88.92, ["Neon|Ride"] = 131.66, ["Neon|Fly|Ride"] = 209.03, ["Mega"] = 1045.09, ["Mega|Ride"] = 470.31, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://14398816006"] = {name = "Rooster", prices = {["default"] = 32.82, ["Ride"] = 101.77, ["Fly|Ride"] = 140.05, ["Neon"] = 125.03, ["Neon|Fly|Ride"] = 418.04, ["Mega"] = 481.69, ["Mega|Ride"] = 616.88, ["Mega|Fly|Ride"] = 522.56}},
    ["rbxassetid://3409444089"] = {name = "Hyena", prices = {["default"] = 120.73, ["Fly"] = 209.03, ["Ride"] = 140.03, ["Fly|Ride"] = 260.16, ["Neon"] = 1520.6, ["Neon|Ride"] = 472.5, ["Neon|Fly|Ride"] = 685.13, ["Mega"] = 6270.49, ["Mega|Ride"] = 3208.11, ["Mega|Fly|Ride"] = 3344.27}},
    ["rbxassetid://127067345833475"] = {name = "Hummingbird", prices = {["default"] = 7.34, ["Ride"] = 26.25, ["Fly|Ride"] = 111.84, ["Neon"] = 52.49, ["Neon|Fly"] = 56.45, ["Neon|Ride"] = 123.59, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 83.62, ["Mega|Ride"] = 184.78, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://130497948875084"] = {name = "Marabou Stork", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 13.52, ["Neon|Fly"] = 90.93, ["Neon|Ride"] = 34.13, ["Mega"] = 53.31, ["Mega|Ride"] = 262.24, ["Mega|Fly|Ride"] = 359.51}},
    ["rbxassetid://127017727552531"] = {name = "Angus Calf", prices = {["default"] = 2.1, ["Fly"] = 101.99, ["Ride"] = 25.5, ["Fly|Ride"] = 78.75, ["Neon"] = 8.9, ["Neon|Ride"] = 36.68, ["Mega"] = 87.28, ["Mega|Ride"] = 111.84, ["Mega|Fly|Ride"] = 279.05}},
    ["rbxassetid://12779130089"] = {name = "Sprout Snail", prices = {["default"] = 9.12, ["Neon"] = 320.85, ["Neon|Ride"] = 131.66, ["Mega"] = 374.07, ["Mega|Ride"] = 461.94, ["Mega|Fly|Ride"] = 603.75}},
    ["rbxassetid://117824155556510"] = {name = "Princess Mare", prices = {["default"] = 2.1, ["Ride"] = 70.03, ["Neon"] = 2.1, ["Neon|Ride"] = 41.82, ["Mega"] = 13.13, ["Mega|Ride"] = 167.23, ["Mega|Fly|Ride"] = 279.05}},
    ["rbxassetid://122766274014139"] = {name = "Gaelic Fae", prices = {["default"] = 83.88, ["Fly"] = 247.15, ["Ride"] = 114.58, ["Fly|Ride"] = 167.21, ["Neon"] = 355.35, ["Neon|Fly"] = 599.89, ["Neon|Ride"] = 313.53, ["Neon|Fly|Ride"] = 454.62, ["Mega"] = 1672.14, ["Mega|Ride"] = 1286.25, ["Mega|Fly|Ride"] = 1226.94}},
    ["rbxassetid://17255807019"] = {name = "Weevil", prices = {["default"] = 2.1, ["Ride"] = 32.29, ["Neon"] = 2.88, ["Mega"] = 90.93, ["Mega|Ride"] = 122.07}},
    ["rbxassetid://3743720235"] = {name = "Capybara", prices = {["default"] = 36.74, ["Ride"] = 52.5, ["Fly|Ride"] = 157.5, ["Neon"] = 261.64, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 318.94, ["Mega"] = 2625, ["Mega|Ride"] = 1118.25, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://106815320234576"] = {name = "Ehecatl", prices = {["default"] = 2.1, ["Fly"] = 21.51, ["Ride"] = 15.69, ["Fly|Ride"] = 70.03, ["Neon"] = 3.93, ["Neon|Ride"] = 26.25, ["Mega"] = 39.94, ["Mega|Ride"] = 140.05, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://110449571836616"] = {name = "Irish Setter", prices = {["default"] = 2.63, ["Fly"] = 279.05, ["Neon"] = 7.85, ["Mega"] = 63, ["Mega|Ride"] = 140.78, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://93751644677101"] = {name = "Winter Doe", prices = {["default"] = 6.5, ["Ride"] = 41.82, ["Fly|Ride"] = 140.05, ["Neon"] = 39.38, ["Neon|Fly"] = 291.38, ["Neon|Ride"] = 154.76, ["Neon|Fly|Ride"] = 682.5, ["Mega"] = 140.39, ["Mega|Ride"] = 200.95, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://90667836208550"] = {name = "Munchkin Cat", prices = {["default"] = 315, ["Fly"] = 539.32, ["Ride"] = 398.76, ["Fly|Ride"] = 459.38, ["Neon"] = 918.74, ["Neon|Ride"] = 869.82, ["Neon|Fly|Ride"] = 1050, ["Mega"] = 3344.27, ["Mega|Ride"] = 2360.9, ["Mega|Fly|Ride"] = 3018.75}},
    ["rbxassetid://3743734696"] = {name = "Rhino", prices = {["default"] = 31.17, ["Fly"] = 52.5, ["Ride"] = 58.99, ["Fly|Ride"] = 96.64, ["Neon"] = 165.38, ["Neon|Fly"] = 308.36, ["Neon|Ride"] = 186.38, ["Neon|Fly|Ride"] = 249.38, ["Mega|Ride"] = 962.07, ["Mega|Fly|Ride"] = 822.5}},
    ["rbxassetid://7734928397"] = {name = "Halloween Blue Scorpion", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 15.8, ["Fly|Ride"] = 70.86, ["Neon"] = 5.25, ["Neon|Fly"] = 135.87, ["Neon|Ride"] = 21.04, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 42, ["Mega|Ride"] = 77.35, ["Mega|Fly|Ride"] = 265.47}},
    ["rbxassetid://116859365721104"] = {name = "Shadow Dragon Ducky", prices = {["default"] = 9.01, ["Fly"] = 107.63, ["Ride"] = 28.23, ["Fly|Ride"] = 98.25, ["Neon"] = 26.23, ["Neon|Fly"] = 65.84, ["Neon|Ride"] = 51.14, ["Neon|Fly|Ride"] = 131.24, ["Mega"] = 198.19, ["Mega|Fly"] = 909.23, ["Mega|Ride"] = 273.08, ["Mega|Fly|Ride"] = 362.65}},
    ["rbxassetid://6060991084"] = {name = "Musk Ox", prices = {["default"] = 7.49, ["Ride"] = 24.68, ["Fly|Ride"] = 98.25, ["Neon"] = 105, ["Neon|Ride"] = 73.17, ["Neon|Fly|Ride"] = 136.91, ["Mega"] = 498.9, ["Mega|Ride"] = 308.31, ["Mega|Fly|Ride"] = 461.94}},
    ["rbxassetid://119284351481681"] = {name = "Violet Friend", prices = {["default"] = 2.35, ["Neon"] = 15.72, ["Neon|Ride"] = 52.5, ["Mega"] = 43.31, ["Mega|Ride"] = 122.07}},
    ["rbxassetid://10971808356"] = {name = "Basilisk", prices = {["default"] = 2.39, ["Fly"] = 86.63, ["Ride"] = 15.72, ["Fly|Ride"] = 64.24, ["Neon"] = 27.55, ["Neon|Ride"] = 41.82, ["Neon|Fly|Ride"] = 279.05, ["Mega"] = 539.32, ["Mega|Ride"] = 320.85}},
    ["rbxassetid://3744706727"] = {name = "Platypus", prices = {["default"] = 87.26, ["Ride"] = 125, ["Fly|Ride"] = 183.74, ["Neon"] = 482.84, ["Neon|Ride"] = 590.63, ["Neon|Fly|Ride"] = 620.64, ["Mega|Ride"] = 2403.7, ["Mega|Fly|Ride"] = 2165.63}},
    ["rbxassetid://12480556316"] = {name = "Black Macaque", prices = {["default"] = 32.82, ["Ride"] = 85.53, ["Fly|Ride"] = 144, ["Neon"] = 87.78, ["Neon|Ride"] = 279.05, ["Mega"] = 692.91, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 708.1}},
    ["rbxassetid://4849941000"] = {name = "Dalmatian", prices = {["default"] = 2827.54, ["Fly"] = 3343.86, ["Ride"] = 2551.5, ["Fly|Ride"] = 2526.56, ["Neon"] = 12540.96, ["Neon|Fly|Ride"] = 6445.69, ["Mega|Fly|Ride"] = 25637.91}},
    ["rbxassetid://139319822015938"] = {name = "Sea Skeleton Panda", prices = {["default"] = 2.1, ["Fly"] = 65625, ["Ride"] = 22.32, ["Fly|Ride"] = 157.5, ["Neon"] = 3.93, ["Neon|Ride"] = 33.24, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 91.87, ["Mega|Ride"] = 208.98, ["Mega|Fly|Ride"] = 422.63}},
    ["rbxassetid://104838807480936"] = {name = "Winter Fawn", prices = {["default"] = 11.34, ["Ride"] = 50.82, ["Fly|Ride"] = 54.29, ["Neon"] = 14.21, ["Neon|Ride"] = 92.39, ["Mega"] = 105, ["Mega|Ride"] = 198.18, ["Mega|Fly|Ride"] = 419.99}},
    ["rbxassetid://100705885132301"] = {name = "Cabbit", prices = {["default"] = 996.19, ["Fly"] = 1394.15, ["Ride"] = 963.38, ["Fly|Ride"] = 1128.75, ["Neon"] = 4024.62, ["Neon|Ride"] = 3239.76, ["Neon|Fly|Ride"] = 3018.75, ["Mega|Ride"] = 15825.65, ["Mega|Fly|Ride"] = 10053.75}},
    ["rbxassetid://12480406935"] = {name = "Binturong", prices = {["default"] = 36.07, ["Ride"] = 83.61, ["Neon"] = 156.29, ["Neon|Ride"] = 48.09, ["Mega"] = 590.05, ["Mega|Ride"] = 1078.62, ["Mega|Fly|Ride"] = 735}},
    ["rbxassetid://73245262062822"] = {name = "Prism Snake", prices = {["default"] = 2.1, ["Ride"] = 60.8, ["Fly|Ride"] = 44.96, ["Neon"] = 11.19, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 209.03, ["Mega|Fly|Ride"] = 278.25}},
    ["rbxassetid://113717425344888"] = {name = "Magpie", prices = {["default"] = 2.1, ["Fly"] = 19.67, ["Fly|Ride"] = 52.5, ["Neon"] = 3.67, ["Neon|Ride"] = 50.92, ["Neon|Fly|Ride"] = 42, ["Mega"] = 21, ["Mega|Ride"] = 54.29, ["Mega|Fly|Ride"] = 124.38}},
    ["rbxassetid://10318105900"] = {name = "Purple Butterfly", prices = {["default"] = 73.48, ["Ride"] = 124.69, ["Fly|Ride"] = 308.36, ["Neon"] = 315, ["Neon|Ride"] = 550.77, ["Neon|Fly|Ride"] = 787.5, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 2508.2}},
    ["rbxassetid://95049698731940"] = {name = "Throwback Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15503941919"] = {name = "Arctic Hare", prices = {["default"] = 4.93, ["Ride"] = 140.05, ["Neon"] = 16.26, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 129.94, ["Mega"] = 127.57, ["Mega|Ride"] = 210.18, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://10274421272"] = {name = "Royal Corgi", prices = {["default"] = 87.26, ["Ride"] = 209.03, ["Fly|Ride"] = 461.94, ["Neon"] = 590.63, ["Mega"] = 2090.17, ["Mega|Fly|Ride"] = 1771.87}},
    ["rbxassetid://13978968837"] = {name = "Bird of Paradise", prices = {["default"] = 8.35, ["Fly"] = 105, ["Fly|Ride"] = 111.84, ["Neon"] = 49.12, ["Neon|Ride"] = 262.42, ["Mega"] = 209.03}},
    ["rbxassetid://3261465850"] = {name = "Pink Cat", prices = {["default"] = 249.38, ["Ride"] = 270.67, ["Fly|Ride"] = 327.8, ["Neon"] = 972.99, ["Neon|Ride"] = 8360.64, ["Neon|Fly|Ride"] = 905.63, ["Mega|Fly|Ride"] = 3177.05}},
    ["rbxassetid://8969010905"] = {name = "Red Fox", prices = {["default"] = 3.05, ["Fly"] = 32.82, ["Ride"] = 22.32, ["Fly|Ride"] = 81.53, ["Neon"] = 20.97, ["Neon|Ride"] = 45.34, ["Neon|Fly|Ride"] = 96.15, ["Mega"] = 285.48, ["Mega|Ride"] = 305.82, ["Mega|Fly|Ride"] = 350.34}},
    ["rbxassetid://3181728128"] = {name = "Red Panda", prices = {["default"] = 2.05, ["Fly"] = 16.73, ["Ride"] = 12.55, ["Fly|Ride"] = 31.37, ["Neon"] = 5.15, ["Neon|Fly"] = 37.63, ["Neon|Ride"] = 23.55, ["Neon|Fly|Ride"] = 40.22, ["Mega"] = 39.38, ["Mega|Fly"] = 418.04, ["Mega|Ride"] = 77.44, ["Mega|Fly|Ride"] = 140.05}},
    ["rbxassetid://13077769577"] = {name = "Pelican", prices = {["default"] = 840.5, ["Fly"] = 976, ["Ride"] = 901.69, ["Fly|Ride"] = 892.49, ["Neon|Ride"] = 3868.66, ["Neon|Fly|Ride"] = 3448.77, ["Mega"] = 27172.07, ["Mega|Fly|Ride"] = 27869.15}},
    ["rbxassetid://115281603518501"] = {name = "DJ Snooze", prices = {["default"] = 3.93, ["Fly"] = 980.19, ["Ride"] = 36.16, ["Neon"] = 25.47, ["Neon|Ride"] = 115.49, ["Mega"] = 140.05, ["Mega|Ride"] = 130.65, ["Mega|Fly|Ride"] = 244.56}},
    ["rbxassetid://111847888001946"] = {name = "Choco Penguin", prices = {["default"] = 7.44, ["Fly"] = 56.45, ["Ride"] = 32.4, ["Fly|Ride"] = 418.04, ["Neon"] = 24.94, ["Neon|Ride"] = 53.06, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 137.44, ["Mega|Fly"] = 154.76, ["Mega|Ride"] = 192.93, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://4621220487"] = {name = "Panda", prices = {["default"] = 32.8, ["Fly"] = 38.21, ["Ride"] = 38.04, ["Fly|Ride"] = 65.63, ["Neon|Ride"] = 196.56, ["Neon|Fly|Ride"] = 162.75, ["Mega"] = 2056.73, ["Mega|Fly|Ride"] = 721.88}},
    ["rbxassetid://12917347184"] = {name = "Flower Power Duckling", prices = {["default"] = 13.13, ["Fly"] = 78.39, ["Ride"] = 26.67, ["Fly|Ride"] = 60.36, ["Neon"] = 54.48, ["Neon|Ride"] = 70.44, ["Neon|Fly|Ride"] = 154.66, ["Mega"] = 354.55, ["Mega|Ride"] = 735, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://93775555430694"] = {name = "Pumpkin Friend", prices = {["default"] = 23.63, ["Ride"] = 56.45, ["Fly|Ride"] = 636.57, ["Neon"] = 86.73, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 317.71, ["Mega|Ride"] = 494.82, ["Mega|Fly|Ride"] = 558.09}},
    ["rbxassetid://83317902236850"] = {name = "Kakapo", prices = {["default"] = 2.05, ["Fly"] = 41.82, ["Ride"] = 105, ["Fly|Ride"] = 154.76, ["Neon"] = 2.55, ["Neon|Ride"] = 41.82, ["Mega"] = 17.07, ["Mega|Ride"] = 89.25, ["Mega|Fly|Ride"] = 874.13}},
    ["rbxassetid://5862774043"] = {name = "Ghost Bunny", prices = {["default"] = 28.77, ["Fly"] = 56.42, ["Ride"] = 39.53, ["Fly|Ride"] = 91.87, ["Neon"] = 578.82, ["Neon|Fly"] = 310.21, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 224.42, ["Mega"] = 3344.27, ["Mega|Fly|Ride"] = 602.43}},
    ["rbxassetid://10639131895"] = {name = "Spider Crab", prices = {["default"] = 2.1, ["Fly"] = 749.41, ["Ride"] = 25.97, ["Fly|Ride"] = 111.81, ["Neon"] = 42, ["Neon|Ride"] = 154.76, ["Mega"] = 656.25, ["Mega|Fly|Ride"] = 558.09}},
    ["rbxassetid://10193736072"] = {name = "Red Crowned Crane", prices = {["default"] = 2.1, ["Fly"] = 35.53, ["Ride"] = 18.38, ["Fly|Ride"] = 68.25, ["Neon|Fly"] = 62.71, ["Neon|Ride"] = 64.32, ["Mega"] = 1032.55, ["Mega|Ride"] = 237.25, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://13804047294"] = {name = "Arctic Tern", prices = {["default"] = 2.1, ["Ride"] = 61.69, ["Neon"] = 105, ["Mega"] = 135.87, ["Mega|Ride"] = 164.07, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://14883937353"] = {name = "Ghost Dog", prices = {["default"] = 14.42, ["Fly"] = 262.24, ["Ride"] = 39.38, ["Neon"] = 78.73, ["Neon|Ride"] = 111.84, ["Neon|Fly|Ride"] = 207.99, ["Mega"] = 480.75, ["Mega|Ride"] = 499.56, ["Mega|Fly|Ride"] = 606.09}},
    ["rbxassetid://103241919688695"] = {name = "2025 Birthday Butterfly", prices = {["default"] = 2.1, ["Neon"] = 10.17, ["Neon|Ride"] = 78.75, ["Mega"] = 72.65, ["Mega|Fly|Ride"] = 308.05}},
    ["rbxassetid://86594144838863"] = {name = "Tree Frog", prices = {["default"] = 2.1, ["Ride"] = 27.15, ["Neon"] = 2.1, ["Neon|Ride"] = 65.63, ["Mega"] = 18.38, ["Mega|Ride"] = 43.63, ["Mega|Fly|Ride"] = 199.32}},
    ["rbxassetid://99048375832409"] = {name = "Shih Tzu", prices = {["default"] = 2.1, ["Ride"] = 28.88, ["Neon"] = 2.1, ["Neon|Fly"] = 393.65, ["Neon|Ride"] = 22.32, ["Mega"] = 17.03, ["Mega|Ride"] = 51.19, ["Mega|Fly|Ride"] = 96.76}},
    ["rbxassetid://6998403122"] = {name = "Kirin", prices = {["default"] = 2.1, ["Fly"] = 31.49, ["Ride"] = 19.84, ["Fly|Ride"] = 42.62, ["Neon"] = 6.18, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 24.94, ["Neon|Fly|Ride"] = 83.62, ["Mega"] = 86.63, ["Mega|Ride"] = 159.67, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://15930472964"] = {name = "Gila Monster", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Fly|Ride"] = 5196.71, ["Neon"] = 28.88, ["Neon|Ride"] = 1312.5, ["Neon|Fly|Ride"] = 52.27, ["Mega"] = 140.05, ["Mega|Ride"] = 158.33}},
    ["rbxassetid://5721843144"] = {name = "Dilophosaurus", prices = {["default"] = 2.1, ["Fly"] = 39.37, ["Ride"] = 16.72, ["Fly|Ride"] = 42, ["Neon"] = 12.77, ["Neon|Ride"] = 31.38, ["Neon|Fly|Ride"] = 80.07, ["Mega"] = 216.57, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 349}},
    ["rbxassetid://109520235810036"] = {name = "Mini Schnauzer", prices = {["default"] = 83.2, ["Ride"] = 109.78, ["Fly|Ride"] = 390.81, ["Neon"] = 244.55, ["Neon|Ride"] = 313.53, ["Neon|Fly|Ride"] = 1045.09, ["Mega"] = 693.95, ["Mega|Ride"] = 759.94, ["Mega|Fly|Ride"] = 815.18}},
    ["rbxassetid://3181728229"] = {name = "Snow Cat", prices = {["default"] = 2.1, ["Fly"] = 26.14, ["Ride"] = 13.13, ["Fly|Ride"] = 27.39, ["Neon"] = 6.28, ["Neon|Fly"] = 22.66, ["Neon|Ride"] = 18.8, ["Neon|Fly|Ride"] = 38.66, ["Mega"] = 23.09, ["Mega|Ride"] = 56.43, ["Mega|Fly|Ride"] = 98.25}},
    ["rbxassetid://4506925747"] = {name = "Wolf", prices = {["default"] = 7.87, ["Fly"] = 40.8, ["Ride"] = 25.46, ["Fly|Ride"] = 41.82, ["Neon"] = 37.7, ["Neon|Ride"] = 55.13, ["Neon|Fly|Ride"] = 104.99, ["Mega"] = 523.69, ["Mega|Ride"] = 301.01, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://5862774473"] = {name = "Albino Bat", prices = {["default"] = 9.18, ["Fly"] = 20.9, ["Ride"] = 30.45, ["Fly|Ride"] = 56.44, ["Neon"] = 50.93, ["Neon|Ride"] = 74.21, ["Neon|Fly|Ride"] = 137.96, ["Mega"] = 1017.92, ["Mega|Ride"] = 299.67, ["Mega|Fly|Ride"] = 385.14}},
    ["rbxassetid://14978701751"] = {name = "Scarecrow", prices = {["default"] = 2.1, ["Fly"] = 140.38, ["Neon"] = 16.64, ["Neon|Ride"] = 70.03, ["Mega"] = 150.94, ["Mega|Ride"] = 230.98}},
    ["rbxassetid://10235589000"] = {name = "Corgi", prices = {["default"] = 2.1, ["Ride"] = 15.74, ["Fly|Ride"] = 56.45, ["Neon"] = 4.2, ["Neon|Fly"] = 52.5, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 53.62, ["Mega"] = 35.35, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 134.91}},
    ["rbxassetid://103710623311342"] = {name = "Ghost Chick", prices = {["default"] = 3.94, ["Ride"] = 27.57, ["Neon"] = 13.13, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 31.82, ["Neon|Fly|Ride"] = 209.03, ["Mega"] = 110.25, ["Mega|Fly"] = 735, ["Mega|Ride"] = 138.59, ["Mega|Fly|Ride"] = 334.37}},
    ["rbxassetid://4440866423"] = {name = "Cow", prices = {["default"] = 879.38, ["Fly"] = 1255.84, ["Ride"] = 917.44, ["Fly|Ride"] = 1049.99, ["Neon"] = 2926.24, ["Neon|Ride"] = 1968.75, ["Neon|Fly|Ride"] = 2137.23, ["Mega|Fly|Ride"] = 7398.57}},
    ["rbxassetid://15093139154"] = {name = "Slime", prices = {["default"] = 53.17, ["Ride"] = 98.44, ["Fly|Ride"] = 125.42, ["Neon"] = 265.55, ["Neon|Ride"] = 279.57, ["Neon|Fly|Ride"] = 404.21, ["Mega"] = 3147.38, ["Mega|Ride"] = 1348.17, ["Mega|Fly|Ride"] = 1155}},
    ["rbxassetid://82170828935980"] = {name = "Dracula Fish", prices = {["default"] = 2.1, ["Fly"] = 62.66, ["Ride"] = 68.39, ["Neon"] = 5.98, ["Neon|Ride"] = 74.21, ["Neon|Fly|Ride"] = 315, ["Mega"] = 63.31, ["Mega|Ride"] = 91.88}},
    ["rbxassetid://11109302289"] = {name = "Zombie Wolf", prices = {["default"] = 31.49, ["Ride"] = 52.49, ["Fly|Ride"] = 262.5, ["Neon"] = 249.12, ["Neon|Ride"] = 236.02, ["Neon|Fly|Ride"] = 300.57, ["Mega"] = 656.25, ["Mega|Ride"] = 767.1, ["Mega|Fly|Ride"] = 710.07}},
    ["rbxassetid://15369729071"] = {name = "Nutcracker Squirrel", prices = {["default"] = 5.8, ["Ride"] = 36.46, ["Fly|Ride"] = 278.01, ["Neon"] = 41.77, ["Neon|Ride"] = 124.2, ["Mega"] = 265.47, ["Mega|Ride"] = 349.08, ["Mega|Fly|Ride"] = 1045.09}},
    ["rbxassetid://9800792849"] = {name = "Goat", prices = {["default"] = 291.37, ["Fly"] = 923.76, ["Ride"] = 348.22, ["Fly|Ride"] = 376.24, ["Neon"] = 1181.25, ["Neon|Ride"] = 1236.35, ["Neon|Fly|Ride"] = 1182.57, ["Mega|Fly|Ride"] = 4238.34}},
    ["rbxassetid://12509687499"] = {name = "Banded Palm Civet", prices = {["default"] = 2.63, ["Fly"] = 102.38, ["Ride"] = 21, ["Fly|Ride"] = 129.93, ["Neon"] = 8.12, ["Mega"] = 188.12, ["Mega|Fly"] = 279.05}},
    ["rbxassetid://10381386150"] = {name = "Rhino Beetle", prices = {["default"] = 2.1, ["Neon"] = 19.02, ["Neon|Ride"] = 39.38}},
    ["rbxassetid://130734656883878"] = {name = "Merry Mistletroll", prices = {["default"] = 65.63, ["Ride"] = 72.19, ["Fly|Ride"] = 209.03, ["Neon"] = 151.26, ["Neon|Ride"] = 183.75, ["Mega"] = 585.26, ["Mega|Ride"] = 974.54, ["Mega|Fly|Ride"] = 738.29}},
    ["rbxassetid://15923337068"] = {name = "Oryx", prices = {["default"] = 2.1, ["Ride"] = 19.85, ["Fly|Ride"] = 137.96, ["Neon"] = 65.63, ["Neon|Ride"] = 138.59, ["Mega"] = 175.6, ["Mega|Ride"] = 140.05, ["Mega|Fly|Ride"] = 418.04}},
    ["rbxassetid://6245080365"] = {name = "Ox", prices = {["default"] = 2.1, ["Fly"] = 20.9, ["Ride"] = 15.69, ["Fly|Ride"] = 27.98, ["Neon"] = 3.54, ["Neon|Fly"] = 31.18, ["Neon|Ride"] = 17.33, ["Neon|Fly|Ride"] = 31.35, ["Mega"] = 46.01, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 75.6}},
    ["rbxassetid://13810870050"] = {name = "African Wild Dog", prices = {["default"] = 3937.5, ["Ride"] = 3937.5, ["Fly|Ride"] = 4198.68, ["Neon"] = 25081.91, ["Neon|Fly|Ride"] = 19163.82, ["Mega|Fly|Ride"] = 78171.94}},
    ["rbxassetid://12596400214"] = {name = "Goldfish", prices = {["default"] = 5.7, ["Ride"] = 56.35, ["Neon"] = 128.56, ["Neon|Ride"] = 85.32, ["Mega"] = 259.87, ["Mega|Ride"] = 230.98, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://4736656915"] = {name = "Australian Kelpie", prices = {["default"] = 2.1, ["Fly"] = 31.37, ["Ride"] = 15.74, ["Fly|Ride"] = 48.09, ["Neon"] = 11.64, ["Neon|Fly"] = 41.82, ["Neon|Ride"] = 23.39, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 152.45, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://3743711305"] = {name = "Crocodile", prices = {["default"] = 394.01, ["Fly"] = 488.07, ["Ride"] = 433.13, ["Fly|Ride"] = 492.19, ["Neon"] = 1672.14, ["Neon|Ride"] = 1575, ["Neon|Fly|Ride"] = 1050, ["Mega|Fly|Ride"] = 5842.67}},
    ["rbxassetid://74373220330198"] = {name = "Officer Gibbon", prices = {["default"] = 4.19, ["Neon"] = 20.91, ["Neon|Ride"] = 291.38, ["Neon|Fly|Ride"] = 279.05, ["Mega"] = 131.25, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://18508184138"] = {name = "Peregrine Falcon", prices = {["default"] = 2.63, ["Fly"] = 46.19, ["Ride"] = 77.39, ["Neon"] = 28.88, ["Neon|Ride"] = 278.01, ["Neon|Fly|Ride"] = 13935.1, ["Mega"] = 279.05, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 2309.66}},
    ["rbxassetid://92389214029179"] = {name = "Kaijunior", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 20.9, ["Neon"] = 3.94, ["Neon|Ride"] = 34.65, ["Mega"] = 32.45, ["Mega|Ride"] = 65.63}},
    ["rbxassetid://3409443986"] = {name = "Flamingo", prices = {["default"] = 586.79, ["Fly"] = 851.82, ["Ride"] = 551.25, ["Fly|Ride"] = 656.25, ["Neon"] = 3851.34, ["Neon|Fly|Ride"] = 2205, ["Mega|Fly|Ride"] = 8751.75}},
    ["rbxassetid://126933432685319"] = {name = "Cattuccino", prices = {["default"] = 6.29, ["Ride"] = 45.94, ["Neon"] = 14.44, ["Neon|Ride"] = 85.99, ["Neon|Fly|Ride"] = 643.13, ["Mega"] = 131.25, ["Mega|Ride"] = 210, ["Mega|Fly|Ride"] = 453.58}},
    ["rbxassetid://11631390464"] = {name = "Ermine", prices = {["default"] = 7.6, ["Fly"] = 236.25, ["Ride"] = 52.45, ["Fly|Ride"] = 147.13, ["Neon"] = 30.28, ["Neon|Ride"] = 38.21, ["Neon|Fly|Ride"] = 127.21, ["Mega"] = 225.57, ["Mega|Ride"] = 224.62, ["Mega|Fly|Ride"] = 306.03}},
    ["rbxassetid://4708551221"] = {name = "Emu", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 14.26, ["Fly|Ride"] = 33.66, ["Neon"] = 7.86, ["Neon|Fly"] = 140.05, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 85.26, ["Mega"] = 116.71, ["Mega|Fly"] = 223.67, ["Mega|Ride"] = 140.05, ["Mega|Fly|Ride"] = 207.99}},
    ["rbxassetid://16088266364"] = {name = "Burning Bunny", prices = {["default"] = 17.07, ["Ride"] = 39.38, ["Fly|Ride"] = 115.49, ["Neon"] = 140.05, ["Neon|Ride"] = 265.47, ["Mega"] = 418.04, ["Mega|Ride"] = 452.82, ["Mega|Fly|Ride"] = 461.94}},
    ["rbxassetid://80832101513100"] = {name = "2026 Birthday Butterfly", prices = {["default"] = 2.1, ["Neon"] = 3.61, ["Neon|Ride"] = 28.23, ["Neon|Fly|Ride"] = 2020.95, ["Mega"] = 27.19, ["Mega|Ride"] = 95.81, ["Mega|Fly|Ride"] = 479.27}},
    ["rbxassetid://14639007389"] = {name = "Caterpillar", prices = {["default"] = 459.38, ["Ride"] = 492.18, ["Fly|Ride"] = 603.75, ["Neon"] = 1540.55, ["Neon|Ride"] = 2085.99, ["Neon|Fly|Ride"] = 2362.49, ["Mega|Ride"] = 9007.61, ["Mega|Fly|Ride"] = 7567.44}},
    ["rbxassetid://82920146813845"] = {name = "Little Lamb", prices = {["default"] = 2.1, ["Ride"] = 40.43, ["Neon"] = 6.27, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 184.78, ["Mega"] = 35.44, ["Mega|Ride"] = 224.66, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://96424154406922"] = {name = "Crimson Cape", prices = {["default"] = 2.1, ["Ride"] = 28.23, ["Neon"] = 5.25, ["Neon|Fly"] = 111.84, ["Neon|Ride"] = 41.63, ["Neon|Fly|Ride"] = 131.24, ["Mega"] = 34.13, ["Mega|Ride"] = 83.62, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://109008428989602"] = {name = "Pangolin", prices = {["default"] = 2.1, ["Ride"] = 52.5, ["Neon"] = 3.94, ["Neon|Ride"] = 62.71, ["Mega"] = 36.6, ["Mega|Fly"] = 154.69, ["Mega|Ride"] = 85.32, ["Mega|Fly|Ride"] = 167.37}},
    ["rbxassetid://16722909218"] = {name = "Floral Eggy", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Neon"] = 14.48}},
    ["rbxassetid://76735046136809"] = {name = "Frostbite Cub", prices = {["default"] = 45.94, ["Ride"] = 59.07, ["Fly|Ride"] = 111.84, ["Neon"] = 183.94, ["Neon|Ride"] = 209.01, ["Neon|Fly|Ride"] = 413.87, ["Mega"] = 1089.38, ["Mega|Ride"] = 523.68, ["Mega|Fly|Ride"] = 628.68}},
    ["rbxassetid://15684947715"] = {name = "Quokka", prices = {["default"] = 20.98, ["Ride"] = 77.39, ["Fly|Ride"] = 209.03, ["Neon"] = 56.31, ["Neon|Ride"] = 111.4, ["Neon|Fly|Ride"] = 209.03, ["Mega"] = 551.24, ["Mega|Ride"] = 547.4, ["Mega|Fly|Ride"] = 488.24}},
    ["rbxassetid://5721843001"] = {name = "Deinonychus", prices = {["default"] = 3.29, ["Fly"] = 34.63, ["Ride"] = 12.08, ["Fly|Ride"] = 31.49, ["Neon"] = 27.38, ["Neon|Ride"] = 24.94, ["Neon|Fly|Ride"] = 55.13, ["Mega"] = 230.98, ["Mega|Ride"] = 221.55, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://16999461770"] = {name = "Inmate Capuchin Monkey", prices = {["default"] = 7.88, ["Ride"] = 32.69, ["Neon"] = 82.51, ["Neon|Ride"] = 262.5, ["Mega"] = 320.85, ["Mega|Fly|Ride"] = 484.93}},
    ["rbxassetid://119664699815373"] = {name = "Frozen Penguin", prices = {["default"] = 2.1, ["Fly"] = 32.42, ["Ride"] = 28.29, ["Fly|Ride"] = 362.25, ["Neon"] = 9.19, ["Neon|Ride"] = 83.62, ["Mega"] = 91.88, ["Mega|Ride"] = 98.44, ["Mega|Fly|Ride"] = 191.63}},
    ["rbxassetid://5067924307"] = {name = "Business Monkey", prices = {["default"] = 12.73, ["Fly"] = 65.63, ["Ride"] = 37.64, ["Fly|Ride"] = 61.8, ["Neon"] = 131.25, ["Neon|Ride"] = 57.2, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 939.54, ["Mega|Ride"] = 923.87, ["Mega|Fly|Ride"] = 508.29}},
    ["rbxassetid://126192643157832"] = {name = "Manta Ray", prices = {["default"] = 56.44, ["Fly"] = 874.13, ["Neon"] = 150.94, ["Neon|Fly"] = 170.63, ["Mega|Fly|Ride"] = 767.1}},
    ["rbxassetid://4440866911"] = {name = "Silly Duck", prices = {["default"] = 42, ["Fly"] = 115.5, ["Ride"] = 65.63, ["Fly|Ride"] = 108.56, ["Neon"] = 297.93, ["Neon|Ride"] = 182.62, ["Neon|Fly|Ride"] = 394.78, ["Mega|Ride"] = 1376.75, ["Mega|Fly|Ride"] = 983.4}},
    ["rbxassetid://110544962124445"] = {name = "Cake Friend", prices = {["default"] = 65.63, ["Fly"] = 126.1, ["Ride"] = 98.78, ["Fly|Ride"] = 230.98, ["Neon"] = 156.19, ["Neon|Ride"] = 237.25, ["Neon|Fly|Ride"] = 364.88, ["Mega"] = 599.89, ["Mega|Ride"] = 612.19, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://16127157068"] = {name = "Rice Cake Rabbit", prices = {["default"] = 15.28, ["Ride"] = 77.35, ["Fly|Ride"] = 115.49, ["Neon"] = 104.52, ["Neon|Ride"] = 108.55, ["Mega"] = 565.68, ["Mega|Ride"] = 626.01, ["Mega|Fly|Ride"] = 1252.01}},
    ["rbxassetid://7734900613"] = {name = "Halloween Evil Dachshund", prices = {["default"] = 4.72, ["Ride"] = 36.72, ["Fly|Ride"] = 82.69, ["Neon"] = 77.39, ["Neon|Fly"] = 420, ["Neon|Ride"] = 94.5, ["Neon|Fly|Ride"] = 184.78, ["Mega"] = 262.5, ["Mega|Ride"] = 345.19, ["Mega|Fly|Ride"] = 349.07}},
    ["rbxassetid://9664282145"] = {name = "Robot", prices = {["default"] = 2.1, ["Fly"] = 18.61, ["Ride"] = 12.47, ["Fly|Ride"] = 35.14, ["Neon"] = 5.25, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 41.58, ["Neon|Fly|Ride"] = 71.61, ["Mega"] = 47.25, ["Mega|Ride"] = 82.58, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://3261465791"] = {name = "Pink Egg", prices = {["default"] = 1311.19}},
    ["rbxassetid://126725051633301"] = {name = "Headless Horse", prices = {["default"] = 20.37, ["Ride"] = 64.67, ["Fly|Ride"] = 236.25, ["Neon"] = 104.51, ["Neon|Ride"] = 140.44, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 550.77, ["Mega|Ride"] = 518.44, ["Mega|Fly|Ride"] = 544.38}},
    ["rbxassetid://88554799028713"] = {name = "Sneak Weasel", prices = {["default"] = 2.1, ["Ride"] = 56.44, ["Neon"] = 2.63, ["Neon|Ride"] = 23.61, ["Neon|Fly|Ride"] = 292.59, ["Mega"] = 18.94, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 217.88}},
    ["rbxassetid://14639008203"] = {name = "English Sheepdog", prices = {["default"] = 26.23, ["Ride"] = 65.63, ["Fly|Ride"] = 279.05, ["Neon"] = 111.57, ["Neon|Ride"] = 313.48, ["Neon|Fly|Ride"] = 438.95, ["Mega"] = 697.09, ["Mega|Ride"] = 577.42, ["Mega|Fly|Ride"] = 688.87}},
    ["rbxassetid://133131190079833"] = {name = "Oakee", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Mega"] = 16.95}},
    ["rbxassetid://79856043024325"] = {name = "Chestnut Glyptodon", prices = {["default"] = 2.1, ["Neon"] = 3.72, ["Mega"] = 31.37, ["Mega|Ride"] = 125.42, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://12720028898"] = {name = "Hare", prices = {["default"] = 103.69, ["Ride"] = 125.42, ["Fly|Ride"] = 164.07, ["Neon"] = 341.25, ["Neon|Ride"] = 558.09, ["Neon|Fly|Ride"] = 618.9, ["Mega|Ride"] = 6351.53, ["Mega|Fly|Ride"] = 1771.88}},
    ["rbxassetid://16897788024"] = {name = "Capuchin Monkey", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 16.53, ["Neon"] = 5.25, ["Neon|Ride"] = 25.78, ["Neon|Fly|Ride"] = 154.69, ["Mega"] = 60.37, ["Mega|Ride"] = 96.16, ["Mega|Fly|Ride"] = 154.69}},
    ["rbxassetid://121639546210522"] = {name = "Amber Butterfly", prices = {["default"] = 2.1, ["Fly"] = 34.92, ["Fly|Ride"] = 86.63, ["Neon"] = 5.2, ["Neon|Ride"] = 28.23, ["Neon|Fly|Ride"] = 419.99, ["Mega"] = 30.85, ["Mega|Ride"] = 124.35}},
    ["rbxassetid://79005166120532"] = {name = "Jumping Spider", prices = {["default"] = 2.05, ["Ride"] = 31.18, ["Neon"] = 2.91, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 32.28, ["Mega"] = 31.44, ["Mega|Ride"] = 74.73, ["Mega|Fly|Ride"] = 209.03}},
    ["rbxassetid://138741319376538"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Ride"] = 20.91, ["Neon"] = 3.35, ["Neon|Ride"] = 26.52, ["Mega"] = 62.71, ["Mega|Ride"] = 61.87}},
    ["rbxassetid://133558151150234"] = {name = "Black Widow", prices = {["default"] = 29.46, ["Ride"] = 65.63, ["Fly|Ride"] = 616.69, ["Neon"] = 348.99, ["Neon|Ride"] = 406.88, ["Neon|Fly|Ride"] = 695.63, ["Mega|Fly|Ride"] = 1260.57}},
    ["rbxassetid://122945704087152"] = {name = "Chilling Spider", prices = {["default"] = 3.61, ["Ride"] = 129.31, ["Neon"] = 16.73, ["Neon|Ride"] = 108.56, ["Neon|Fly|Ride"] = 209.03, ["Mega"] = 140.6, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 312.5}},
    ["rbxassetid://1373237029"] = {name = "Big Head Potion", prices = {["default"] = 2.05}},
    ["rbxassetid://2657668946"] = {name = "Cure All Potion", prices = {["default"] = 2.05}},
    ["rbxassetid://1373237971"] = {name = "Grow Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4315743582"] = {name = "Honey Badger", prices = {["default"] = 404.15, ["Ride"] = 348.77, ["Fly|Ride"] = 692.91, ["Neon"] = 1749.57, ["Neon|Ride"] = 2090.17, ["Neon|Fly|Ride"] = 1108.64, ["Mega|Ride"] = 3747.66, ["Mega|Fly|Ride"] = 3150}},
    ["rbxassetid://1373208271"] = {name = "Hyperspeed Potion", prices = {["default"] = 2.05}},
    ["rbxassetid://4047157976"] = {name = "Fly Potion", prices = {["default"] = 65.62}},
    ["rbxassetid://3342628435"] = {name = "Ride Potion", prices = {["default"] = 38.07}},
    ["rbxassetid://1509389697"] = {name = "Adopt Me Boy Scooter", prices = {["default"] = 12.73}},
    ["rbxassetid://1509384540"] = {name = "Adopt Me Girl Scooter", prices = {["default"] = 11.82}},
    ["rbxassetid://1256627798"] = {name = "Adopt Me Snowboard 1", prices = {["default"] = 522.5}},
    ["rbxassetid://1256627585"] = {name = "Adopt Me Snowboard 2", prices = {["default"] = 52.5}},
    ["rbxassetid://2782643682"] = {name = "Axel", prices = {["default"] = 20.91}},
    ["rbxassetid://3009779146"] = {name = "Banana Car", prices = {["default"] = 2.63}},
    ["rbxassetid://1306904296"] = {name = "Bathtub", prices = {["default"] = 213.94}},
    ["rbxassetid://1307341557"] = {name = "Bethink Skateboard", prices = {["default"] = 20.86}},
    ["rbxassetid://908269395"] = {name = "Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://1509319125"] = {name = "Black Scooter", prices = {["default"] = 57.75}},
    ["rbxassetid://1306898658"] = {name = "Black Skateboard", prices = {["default"] = 7.88}},
    ["rbxassetid://1256625297"] = {name = "Black Snowboard", prices = {["default"] = 7.87}},
    ["rbxassetid://1266478264"] = {name = "Blue Neon Snowboard", prices = {["default"] = 249.38}},
    ["rbxassetid://4800244517"] = {name = "Blue Rider", prices = {["default"] = 2.1}},
    ["rbxassetid://1509318734"] = {name = "Blue Scooter", prices = {["default"] = 115.48}},
    ["rbxassetid://7165481985"] = {name = "Bubble Car", prices = {["default"] = 6.57}},
    ["rbxassetid://12115176522"] = {name = "Toxic Barrel", prices = {["default"] = 13.13}},
    ["rbxassetid://2657667116"] = {name = "Bunny Carriage", prices = {["default"] = 491.13}},
    ["rbxassetid://6475610034"] = {name = "Butterfly Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264167"] = {name = "Camper Van", prices = {["default"] = 2.1}},
    ["rbxassetid://2758237053"] = {name = "Car", prices = {["default"] = 2.1}},
    ["rbxassetid://14465252948"] = {name = "Super Jetpack", prices = {["default"] = 697.01}},
    ["rbxassetid://4754697599"] = {name = "Choo Choo Train", prices = {["default"] = 12.99}},
    ["rbxassetid://2408035766"] = {name = "Cloud", prices = {["default"] = 1064.44}},
    ["rbxassetid://5057099424"] = {name = "Clown Car", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099515"] = {name = "Clown Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2860616529"] = {name = "Convertible", prices = {["default"] = 193.46}},
    ["rbxassetid://4470750671"] = {name = "Cookie Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8203695278"] = {name = "Snowmobile", prices = {["default"] = 8.97}},
    ["rbxassetid://8243269978"] = {name = "Zamboni", prices = {["default"] = 2.61}},
    ["rbxassetid://4822522305"] = {name = "Daisy Unicycle", prices = {["default"] = 2.63}},
    ["rbxassetid://8517689681"] = {name = "Landsailer", prices = {["default"] = 2.1}},
    ["rbxassetid://8566306089"] = {name = "Trireme", prices = {["default"] = 2.1}},
    ["rbxassetid://6504033614"] = {name = "Dino Truck", prices = {["default"] = 3.93}},
    ["rbxassetid://1512774745"] = {name = "Doge Scooter", prices = {["default"] = 13.13}},
    ["rbxassetid://1307341942"] = {name = "Doge Skateboard", prices = {["default"] = 32.74}},
    ["rbxassetid://3486906742"] = {name = "Dogmobile", prices = {["default"] = 41.82}},
    ["rbxassetid://2880427418"] = {name = "Donut Cycle", prices = {["default"] = 14.43}},
    ["rbxassetid://3486907843"] = {name = "Donut Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2782643731"] = {name = "Douglas", prices = {["default"] = 70.03}},
    ["rbxassetid://1509391407"] = {name = "Duck Scooter", prices = {["default"] = 18.61}},
    ["rbxassetid://9291032374"] = {name = "Egg Delivery Machine", prices = {["default"] = 4.22}},
    ["rbxassetid://1509377123"] = {name = "Emoji Scooter", prices = {["default"] = 17.05}},
    ["rbxassetid://9973767611"] = {name = "Harvest Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://9973768669"] = {name = "Tractor", prices = {["default"] = 2.1}},
    ["rbxassetid://1307341332"] = {name = "Fidget Skateboard", prices = {["default"] = 20.77}},
    ["rbxassetid://1306904101"] = {name = "Fissy Skateboard", prices = {["default"] = 15.74}},
    ["rbxassetid://4823285384"] = {name = "Flower Wagon", prices = {["default"] = 3.73}},
    ["rbxassetid://7475653998"] = {name = "Fossil Paw Helicopter", prices = {["default"] = 8.37}},
    ["rbxassetid://9406027381"] = {name = "Starter Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://6475609765"] = {name = "Futuristic Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291832"] = {name = "Ghost Vehicle", prices = {["default"] = 1443.75}},
    ["rbxassetid://10905638416"] = {name = "Ancient Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760422"] = {name = "Bat Face Roller Skates", prices = {["default"] = 2.05}},
    ["rbxassetid://10919870588"] = {name = "Dapper Friend Carrier", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760559"] = {name = "Dirt Bike Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10967588257"] = {name = "Hot Tub Muscle Car", prices = {["default"] = 97.13}},
    ["rbxassetid://10905207734"] = {name = "Soapy Skates", prices = {["default"] = 2.05}},
    ["rbxassetid://9037078630"] = {name = "Horse And Carriage", prices = {["default"] = 288.42}},
    ["rbxassetid://10913434990"] = {name = "Unstable Triangle Car", prices = {["default"] = 3.71}},
    ["rbxassetid://8979306571"] = {name = "Wizard Caravan", prices = {["default"] = 2.63}},
    ["rbxassetid://1512770654"] = {name = "Glass Scooter", prices = {["default"] = 27.18}},
    ["rbxassetid://1306903971"] = {name = "Glass Skateboard", prices = {["default"] = 8.47}},
    ["rbxassetid://1256627375"] = {name = "Glass Snowboard", prices = {["default"] = 137.95}},
    ["rbxassetid://1064481531"] = {name = "GoKart", prices = {["default"] = 131.25}},
    ["rbxassetid://1509326491"] = {name = "Gold Scooter", prices = {["default"] = 10.49}},
    ["rbxassetid://1306902802"] = {name = "Gold Skateboard", prices = {["default"] = 11.82}},
    ["rbxassetid://1265129435"] = {name = "Gold Snowboard", prices = {["default"] = 196.88}},
    ["rbxassetid://12519249137"] = {name = "Bumper Car", prices = {["default"] = 2.1}},
    ["rbxassetid://12519249424"] = {name = "Circus Ball Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265134428"] = {name = "Green Neon Snowboard", prices = {["default"] = 170.62}},
    ["rbxassetid://7839195952"] = {name = "Halloween Black Ponycycle", prices = {["default"] = 22.31}},
    ["rbxassetid://11119263404"] = {name = "Headless Horseman's Biplane", prices = {["default"] = 4.99}},
    ["rbxassetid://10920073281"] = {name = "Throwing Knife Target", prices = {["default"] = 2.1}},
    ["rbxassetid://10920073157"] = {name = "Shadow Rider", prices = {["default"] = 15.72}},
    ["rbxassetid://11125166616"] = {name = "Unicorn Zombie Ponycycle", prices = {["default"] = 7.87}},
    ["rbxassetid://2848331544"] = {name = "Heart Hoverboard", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670919"] = {name = "Horse Cycle", prices = {["default"] = 127.3}},
    ["rbxassetid://3163531592"] = {name = "Traveling House", prices = {["default"] = 35.42}},
    ["rbxassetid://4382798606"] = {name = "Hoverboard", prices = {["default"] = 7.86}},
    ["rbxassetid://6475613264"] = {name = "Hovercar", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807001"] = {name = "Human Bubble", prices = {["default"] = 2.05}},
    ["rbxassetid://4588192578"] = {name = "Ice Cream Truck", prices = {["default"] = 19.68}},
    ["rbxassetid://4470749585"] = {name = "Ice Queen Sleigh", prices = {["default"] = 2.1}},
    ["rbxassetid://1509333762"] = {name = "Ice Scooter", prices = {["default"] = 9.45}},
    ["rbxassetid://1265129203"] = {name = "Ice Snowboard", prices = {["default"] = 207.38}},
    ["rbxassetid://6504033516"] = {name = "Imagination Box", prices = {["default"] = 3.55}},
    ["rbxassetid://10619155042"] = {name = "Street Racer", prices = {["default"] = 11.69}},
    ["rbxassetid://2749267159"] = {name = "Limo", prices = {["default"] = 2.1}},
    ["rbxassetid://8665606953"] = {name = "Dragon Train", prices = {["default"] = 117.99}},
    ["rbxassetid://11758583286"] = {name = "Crescent Moon Car", prices = {["default"] = 87.28}},
    ["rbxassetid://6276452323"] = {name = "Lunar Muscle Car", prices = {["default"] = 2.63}},
    ["rbxassetid://7165482478"] = {name = "Magical Girl Car", prices = {["default"] = 6.56}},
    ["rbxassetid://7368045552"] = {name = "Magical Princess Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1306902978"] = {name = "Melon Skateboard", prices = {["default"] = 11.31}},
    ["rbxassetid://3009779540"] = {name = "Monocycle", prices = {["default"] = 26.25}},
    ["rbxassetid://1512742703"] = {name = "Mono-Moped", prices = {["default"] = 62.15}},
    ["rbxassetid://2758236960"] = {name = "Moped", prices = {["default"] = 13.1}},
    ["rbxassetid://2758237011"] = {name = "Motorcycle", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264226"] = {name = "Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://1509342852"] = {name = "Neon Black Scooter", prices = {["default"] = 21938.93}},
    ["rbxassetid://1306911569"] = {name = "Neon Black Skateboard", prices = {["default"] = 169.15}},
    ["rbxassetid://1509338320"] = {name = "Neon Blue Scooter", prices = {["default"] = 34.13}},
    ["rbxassetid://1306907175"] = {name = "Neon Blue Skateboard", prices = {["default"] = 26.24}},
    ["rbxassetid://1509342200"] = {name = "Neon Green Scooter", prices = {["default"] = 30.09}},
    ["rbxassetid://1306907671"] = {name = "Neon Green Skateboard", prices = {["default"] = 80.91}},
    ["rbxassetid://1509338451"] = {name = "Neon Orange Scooter", prices = {["default"] = 25.6}},
    ["rbxassetid://1306907450"] = {name = "Neon Orange Skateboard", prices = {["default"] = 39.38}},
    ["rbxassetid://1509339156"] = {name = "Neon Pink Scooter", prices = {["default"] = 71.12}},
    ["rbxassetid://1306911771"] = {name = "Neon Pink Skateboard", prices = {["default"] = 111.57}},
    ["rbxassetid://1509341495"] = {name = "Neon Red Scooter", prices = {["default"] = 62.46}},
    ["rbxassetid://1306907886"] = {name = "Neon Red Skateboard", prices = {["default"] = 39.38}},
    ["rbxassetid://1256625563"] = {name = "Orange Neon Snowboard", prices = {["default"] = 26.25}},
    ["rbxassetid://1509340494"] = {name = "Neon White Scooter", prices = {["default"] = 71.07}},
    ["rbxassetid://1309919907"] = {name = "Neon White Skateboard", prices = {["default"] = 31.85}},
    ["rbxassetid://2860616613"] = {name = "Offroader", prices = {["default"] = 2.1}},
    ["rbxassetid://1265130049"] = {name = "Pink Neon Snowboard", prices = {["default"] = 162.75}},
    ["rbxassetid://1509329807"] = {name = "Pink Scooter", prices = {["default"] = 8.54}},
    ["rbxassetid://1306898507"] = {name = "Pink Skateboard", prices = {["default"] = 8.95}},
    ["rbxassetid://4361545125"] = {name = "Pizza Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://7368040075"] = {name = "Plant Powered Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9837424665"] = {name = "Rainbow Trail Magic Carpet", prices = {["default"] = 2.05}},
    ["rbxassetid://2854601262"] = {name = "Prince Carriage", prices = {["default"] = 6.57}},
    ["rbxassetid://2854601314"] = {name = "Princess Carriage", prices = {["default"] = 22.31}},
    ["rbxassetid://4115248893"] = {name = "Pumpkin Carriage", prices = {["default"] = 26.71}},
    ["rbxassetid://7475654312"] = {name = "Racing Monoplane", prices = {["default"] = 2.1}},
    ["rbxassetid://10967874847"] = {name = "Galleon", prices = {["default"] = 2.63}},
    ["rbxassetid://10967808228"] = {name = "Old Sail Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992442"] = {name = "RGB Monster Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992324"] = {name = "RGB UFO", prices = {["default"] = 3.24}},
    ["rbxassetid://5882026006"] = {name = "Ribcage Carriage", prices = {["default"] = 6.5}},
    ["rbxassetid://4797807111"] = {name = "Rocket Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://7368052482"] = {name = "Rocket Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://1257419042"] = {name = "Rocket Sled", prices = {["default"] = 1393.82}},
    ["rbxassetid://4564588042"] = {name = "Roller Skates", prices = {["default"] = 2.05}},
    ["rbxassetid://2854601162"] = {name = "Royal Carriage", prices = {["default"] = 15.42}},
    ["rbxassetid://13741294258"] = {name = "Giant Cheetah Mount", prices = {["default"] = 524.9}},
    ["rbxassetid://4470749525"] = {name = "Santa's Sleigh", prices = {["default"] = 154.74}},
    ["rbxassetid://4470749209"] = {name = "Sled", prices = {["default"] = 2.1}},
    ["rbxassetid://9342853829"] = {name = "Snow Plow", prices = {["default"] = 5.12}},
    ["rbxassetid://9343367876"] = {name = "Tundra Exploration Machine", prices = {["default"] = 2.1}},
    ["rbxassetid://1265142495"] = {name = "Snow Snowboard", prices = {["default"] = 262.5}},
    ["rbxassetid://7165482648"] = {name = "Speedboat", prices = {["default"] = 2.1}},
    ["rbxassetid://12719600101"] = {name = "Daisymobile", prices = {["default"] = 31.5}},
    ["rbxassetid://12792507038"] = {name = "Flower Truck", prices = {["default"] = 66.76}},
    ["rbxassetid://12996592162"] = {name = "Lavender Teapot Carriage", prices = {["default"] = 30.9}},
    ["rbxassetid://12917527253"] = {name = "Rabbit Helicopter", prices = {["default"] = 24}},
    ["rbxassetid://12996592079"] = {name = "Rose Petal Carriage", prices = {["default"] = 43.98}},
    ["rbxassetid://12996592010"] = {name = "Royal Crown Carriage", prices = {["default"] = 23.6}},
    ["rbxassetid://6504033423"] = {name = "Squirrel Car", prices = {["default"] = 3.46}},
    ["rbxassetid://6798176757"] = {name = "Standard Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://6797010981"] = {name = "Standard Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10224002323"] = {name = "Emperor's Chariot", prices = {["default"] = 12.42}},
    ["rbxassetid://10202931873"] = {name = "Orchid Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://10202932215"] = {name = "Hovercraft", prices = {["default"] = 2.1}},
    ["rbxassetid://10224209770"] = {name = "Planetary Core Car", prices = {["default"] = 2.1}},
    ["rbxassetid://10203332627"] = {name = "Medieval Wagon", prices = {["default"] = 2.1}},
    ["rbxassetid://13607580379"] = {name = "Beach Buggy", prices = {["default"] = 6.93}},
    ["rbxassetid://13683681091"] = {name = "Beachgoer", prices = {["default"] = 3.93}},
    ["rbxassetid://13683679951"] = {name = "Crabby Cruiser", prices = {["default"] = 19.29}},
    ["rbxassetid://3579315827"] = {name = "Surfboard", prices = {["default"] = 2.1}},
    ["rbxassetid://3186425945"] = {name = "SUV", prices = {["default"] = 3.93}},
    ["rbxassetid://1614139188"] = {name = "Multi-Bike", prices = {["default"] = 2.05}},
    ["rbxassetid://8727492188"] = {name = "Black Cab", prices = {["default"] = 3.29}},
    ["rbxassetid://8727477150"] = {name = "Yellow Taxi Cab", prices = {["default"] = 10.5}},
    ["rbxassetid://2783002443"] = {name = "Tiffany", prices = {["default"] = 26.25}},
    ["rbxassetid://3206264796"] = {name = "Tiny Convertible", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671636"] = {name = "Unicorn Cycle", prices = {["default"] = 152.81}},
    ["rbxassetid://3142180107"] = {name = "Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231299"] = {name = "Bicycle", prices = {["default"] = 2.05}},
    ["rbxassetid://9108506670"] = {name = "Family Car", prices = {["default"] = 2.05}},
    ["rbxassetid://8925104785"] = {name = "Gyrocopter", prices = {["default"] = 33.17}},
    ["rbxassetid://8859231666"] = {name = "Classic Helicopter", prices = {["default"] = 2.05}},
    ["rbxassetid://8860682054"] = {name = "Classic Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231811"] = {name = "Motorbike", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506795"] = {name = "Off-Road Car", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506884"] = {name = "Open Top Speeder", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231943"] = {name = "Classic Airplane", prices = {["default"] = 2.1}},
    ["rbxassetid://9108507006"] = {name = "Sports Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8859232022"] = {name = "Tandem Bicycle", prices = {["default"] = 2.05}},
    ["rbxassetid://1509328859"] = {name = "White Scooter", prices = {["default"] = 8.45}},
    ["rbxassetid://1306898856"] = {name = "White Skateboard", prices = {["default"] = 12.71}},
    ["rbxassetid://1256624956"] = {name = "White Snowboard", prices = {["default"] = 9.27}},
    ["rbxassetid://7165482807"] = {name = "Wing Trunk Car", prices = {["default"] = 9.75}},
    ["rbxassetid://8080952782"] = {name = "Festive Deliveries Present Truck", prices = {["default"] = 85.32}},
    ["rbxassetid://8190703270"] = {name = "Festive Deliveries Sleigh", prices = {["default"] = 20.81}},
    ["rbxassetid://7975097837"] = {name = "Festive Ice Skates", prices = {["default"] = 3.93}},
    ["rbxassetid://8190703329"] = {name = "Toy Rescue Helicopter", prices = {["default"] = 13.13}},
    ["rbxassetid://11697121962"] = {name = "Candy Snowmobile", prices = {["default"] = 8.02}},
    ["rbxassetid://11574949668"] = {name = "Giant Snowball", prices = {["default"] = 9.18}},
    ["rbxassetid://11764928443"] = {name = "Gingerbread Sleigh", prices = {["default"] = 99.75}},
    ["rbxassetid://11706055135"] = {name = "Husky Sled", prices = {["default"] = 21}},
    ["rbxassetid://11466900358"] = {name = "Icebreaker Ship", prices = {["default"] = 2.1}},
    ["rbxassetid://11768005537"] = {name = "Ice Plane", prices = {["default"] = 10.49}},
    ["rbxassetid://11706157454"] = {name = "Snowblower Toboggan", prices = {["default"] = 2.63}},
    ["rbxassetid://11582939967"] = {name = "Strawberry Shortcake Skates", prices = {["default"] = 8.37}},
    ["rbxassetid://11582928541"] = {name = "Strawberry Shortcake Unicycle", prices = {["default"] = 2.63}},
    ["rbxassetid://4797807321"] = {name = "Witch's Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1509321524"] = {name = "Wood Scooter", prices = {["default"] = 7.71}},
    ["rbxassetid://1306899055"] = {name = "Wood Skateboard", prices = {["default"] = 18.47}},
    ["rbxassetid://4361544852"] = {name = "Airplane Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4797806115"] = {name = "Angelic Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671618"] = {name = "Anna Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4712355837"] = {name = "Astro Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4115251996"] = {name = "Axe Rattle", prices = {["default"] = 3.92}},
    ["rbxassetid://2657667102"] = {name = "Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779116"] = {name = "Balloons", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779170"] = {name = "Banana Plush", prices = {["default"] = 2.37}},
    ["rbxassetid://3009779233"] = {name = "Banana Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248143"] = {name = "Banjo", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749845"] = {name = "Bauble Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468615"] = {name = "Briefcase Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907018"] = {name = "Bubblegum Machine Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046064"] = {name = "Bunny Plush", prices = {["default"] = 5.25}},
    ["rbxassetid://4470749083"] = {name = "Candle", prices = {["default"] = 2.1}},
    ["rbxassetid://6710107927"] = {name = "Candy Cannon", prices = {["default"] = 7100.46}},
    ["rbxassetid://3082046250"] = {name = "Carrot Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035756"] = {name = "Cat Plush", prices = {["default"] = 14.27}},
    ["rbxassetid://3009779289"] = {name = "Caticorn Rattle", prices = {["default"] = 4.2}},
    ["rbxassetid://3082047003"] = {name = "Chick Plush", prices = {["default"] = 4.47}},
    ["rbxassetid://3082046215"] = {name = "Chocolate Bunny Balloon", prices = {["default"] = 3.93}},
    ["rbxassetid://1257271764"] = {name = "Christmas Cat Rattle", prices = {["default"] = 2.33}},
    ["rbxassetid://1257273388"] = {name = "Christmas Doge Rattle", prices = {["default"] = 13.13}},
    ["rbxassetid://4470749153"] = {name = "Cookie Dough Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://10979219546"] = {name = "Cotton Candy Stand", prices = {["default"] = 3.59}},
    ["rbxassetid://4115248463"] = {name = "Creepy Balloon", prices = {["default"] = 3.91}},
    ["rbxassetid://2408035767"] = {name = "Croc Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://4115248599"] = {name = "Crossbow Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468734"] = {name = "Cymbal Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://4822522594"] = {name = "Dandelion Propeller", prices = {["default"] = 6.55}},
    ["rbxassetid://4797806584"] = {name = "Didgeridoo", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779323"] = {name = "Donut Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3454109877"] = {name = "Donut Throw Toy", prices = {["default"] = 65.63}},
    ["rbxassetid://3486907555"] = {name = "Dragon Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779349"] = {name = "Duck Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046102"] = {name = "Easter Bunny Plush", prices = {["default"] = 4.2}},
    ["rbxassetid://1555803323"] = {name = "Egg Rattle", prices = {["default"] = 6.4}},
    ["rbxassetid://2408051109"] = {name = "Elephant Plush", prices = {["default"] = 3.94}},
    ["rbxassetid://4470750254"] = {name = "Elf Plush", prices = {["default"] = 918.75}},
    ["rbxassetid://2657668953"] = {name = "Elf Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://5882028408"] = {name = "Eyeball Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035763"] = {name = "Fancy Balloon", prices = {["default"] = 3.42}},
    ["rbxassetid://2408052395"] = {name = "Fancy Umbrella", prices = {["default"] = 2.56}},
    ["rbxassetid://3009779377"] = {name = "Flower Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291815"] = {name = "Flying Broomstick", prices = {["default"] = 4387.79}},
    ["rbxassetid://3454109803"] = {name = "Football Throw Toy", prices = {["default"] = 3.28}},
    ["rbxassetid://7368042855"] = {name = "Galaxy Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749638"] = {name = "Gift Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://1310513344"] = {name = "Glider", prices = {["default"] = 34.13}},
    ["rbxassetid://6936627177"] = {name = "Golden Maned Unicorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3142180004"] = {name = "Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907282"] = {name = "Griffin Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://1419098937"] = {name = "Heart Balloon", prices = {["default"] = 2.63}},
    ["rbxassetid://1419099271"] = {name = "Heart Plushie", prices = {["default"] = 3.65}},
    ["rbxassetid://2848331436"] = {name = "Heart Rattle", prices = {["default"] = 54.51}},
    ["rbxassetid://2657670910"] = {name = "Horse Plush", prices = {["default"] = 3.89}},
    ["rbxassetid://3818347838"] = {name = "Hotdog Stand", prices = {["default"] = 4.45}},
    ["rbxassetid://1555807694"] = {name = "Hugging Egg", prices = {["default"] = 118.13}},
    ["rbxassetid://4470749277"] = {name = "Ice Club Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779419"] = {name = "Ice Cream Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://4361546643"] = {name = "Ice Cream Rattle", prices = {["default"] = 2.05}},
    ["rbxassetid://4470749342"] = {name = "Ice Pick Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052390"] = {name = "Inflatable Sword", prices = {["default"] = 2.63}},
    ["rbxassetid://2408051119"] = {name = "Jackhammer", prices = {["default"] = 3.92}},
    ["rbxassetid://3486908136"] = {name = "Kangaroo Pogo", prices = {["default"] = 2.63}},
    ["rbxassetid://4822522509"] = {name = "Lavender Bundle", prices = {["default"] = 2.63}},
    ["rbxassetid://3523677453"] = {name = "Lemonade Stand", prices = {["default"] = 2.1}},
    ["rbxassetid://6475613071"] = {name = "Lime Slice Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051107"] = {name = "Llama Plush", prices = {["default"] = 3.94}},
    ["rbxassetid://4661940658"] = {name = "Magic House Door", prices = {["default"] = 25.02}},
    ["rbxassetid://3009779472"] = {name = "Marsh Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779496"] = {name = "Marsh Plush", prices = {["default"] = 2.6}},
    ["rbxassetid://5057099190"] = {name = "Monkey Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099046"] = {name = "Monkey Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670913"] = {name = "Noob Balloon", prices = {["default"] = 2.52}},
    ["rbxassetid://3009779607"] = {name = "Octopus Plush", prices = {["default"] = 2.21}},
    ["rbxassetid://4470749788"] = {name = "Ornament Throw Toy", prices = {["default"] = 2.05}},
    ["rbxassetid://2657670921"] = {name = "Phoenix Plush", prices = {["default"] = 7.86}},
    ["rbxassetid://7368034465"] = {name = "Pink Cat Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544972"] = {name = "Plunger Grappling Hook", prices = {["default"] = 2.05}},
    ["rbxassetid://2408051114"] = {name = "Puppy Plush", prices = {["default"] = 5.35}},
    ["rbxassetid://3082046011"] = {name = "Rabbit Rattle", prices = {["default"] = 2.57}},
    ["rbxassetid://2408055079"] = {name = "Rainbow Wand", prices = {["default"] = 2.63}},
    ["rbxassetid://4470749750"] = {name = "Reindeer Leash", prices = {["default"] = 2.71}},
    ["rbxassetid://3009779583"] = {name = "Rocket Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749474"] = {name = "Santa Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750189"] = {name = "Santa Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://5061468835"] = {name = "Scroll Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://6475612857"] = {name = "Shuttle Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5882028350"] = {name = "Skull Drum", prices = {["default"] = 4.83}},
    ["rbxassetid://4470749413"] = {name = "Sleigh Bells Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://6059308940"] = {name = "Snowball Launcher", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671626"] = {name = "Snowman Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749691"] = {name = "Snowman Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052387"] = {name = "Squid Plush", prices = {["default"] = 2.43}},
    ["rbxassetid://5061468930"] = {name = "Staff Ingredient", prices = {["default"] = 27.17}},
    ["rbxassetid://6768659222"] = {name = "Standard Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055085"] = {name = "Starpower Wand", prices = {["default"] = 3.3}},
    ["rbxassetid://3009779638"] = {name = "Telescope Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4710374217"] = {name = "Tennis Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4464390422"] = {name = "Turkey Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://3977264097"] = {name = "Unicorn Leash", prices = {["default"] = 8.55}},
    ["rbxassetid://3570154347"] = {name = "Unicorn Plush", prices = {["default"] = 98.43}},
    ["rbxassetid://2408055086"] = {name = "Wooden Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4155284126"] = {name = "Zombie Buffalo Plush", prices = {["default"] = 19.09}},
    ["rbxassetid://4880426741"] = {name = "Adventurer's Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426585"] = {name = "Adventurer's Sword", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048254"] = {name = "Amber Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973461"] = {name = "Angel Wings", prices = {["default"] = 859.27}},
    ["rbxassetid://6380734633"] = {name = "Antenna", prices = {["default"] = 2.1}},
    ["rbxassetid://4849972567"] = {name = "Aviators", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973554"] = {name = "Bat Wings", prices = {["default"] = 18.38}},
    ["rbxassetid://6380843886"] = {name = "Bee Hive", prices = {["default"] = 3.3}},
    ["rbxassetid://6380734557"] = {name = "Bee Wings", prices = {["default"] = 3.94}},
    ["rbxassetid://4849973352"] = {name = "Beret", prices = {["default"] = 2.05}},
    ["rbxassetid://5881347869"] = {name = "Bewitched Hat", prices = {["default"] = 6.56}},
    ["rbxassetid://5415514537"] = {name = "Black 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415514707"] = {name = "Black Boots", prices = {["default"] = 8.9}},
    ["rbxassetid://5415514845"] = {name = "Black Cozy Hood", prices = {["default"] = 3.29}},
    ["rbxassetid://5415515017"] = {name = "Black Designer Backpack", prices = {["default"] = 2.6}},
    ["rbxassetid://4849975075"] = {name = "Black Fedora", prices = {["default"] = 2.63}},
    ["rbxassetid://5415515284"] = {name = "Black Hightops", prices = {["default"] = 6.27}},
    ["rbxassetid://5415515507"] = {name = "Black Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426690"] = {name = "Black Scarf", prices = {["default"] = 13.12}},
    ["rbxassetid://5415515653"] = {name = "Black Sneakers", prices = {["default"] = 2.33}},
    ["rbxassetid://5444594385"] = {name = "Blue Butterfly Wings", prices = {["default"] = 45.05}},
    ["rbxassetid://4849980085"] = {name = "Blue Cat Ear Headphones", prices = {["default"] = 19.69}},
    ["rbxassetid://5415515800"] = {name = "Blue Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048365"] = {name = "Bone Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426624"] = {name = "Briefcase", prices = {["default"] = 2.1}},
    ["rbxassetid://6706595341"] = {name = "Bunny Ear Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975457"] = {name = "Buttoned Ushanka", prices = {["default"] = 3.94}},
    ["rbxassetid://4849978837"] = {name = "Buzz Off! Skateboard", prices = {["default"] = 4.98}},
    ["rbxassetid://5415516304"] = {name = "Cassette", prices = {["default"] = 3.14}},
    ["rbxassetid://4849975557"] = {name = "Chef Hat", prices = {["default"] = 18.67}},
    ["rbxassetid://6380734302"] = {name = "Cherry Earrings", prices = {["default"] = 3.93}},
    ["rbxassetid://6706591422"] = {name = "Chick Backpack", prices = {["default"] = 2.49}},
    ["rbxassetid://6706592723"] = {name = "Chick Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975633"] = {name = "Chicken Hat", prices = {["default"] = 32.82}},
    ["rbxassetid://4849972658"] = {name = "Clout Goggles", prices = {["default"] = 4.13}},
    ["rbxassetid://4849975702"] = {name = "Conductor Hat", prices = {["default"] = 30.18}},
    ["rbxassetid://4936545219"] = {name = "Cutlass", prices = {["default"] = 10.49}},
    ["rbxassetid://4849972740"] = {name = "Cyborg Shades", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037745"] = {name = "Daisy Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7601648534"] = {name = "Eco Blue Reusable Bottle Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542826699"] = {name = "Eco Blue Solar Panel Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810947"] = {name = "Eco Brown Branch Headphones", prices = {["default"] = 11.58}},
    ["rbxassetid://7542815049"] = {name = "Eco Brown Hiking Backpack", prices = {["default"] = 393.75}},
    ["rbxassetid://7542816175"] = {name = "Eco Green Leaf Afro", prices = {["default"] = 2.1}},
    ["rbxassetid://7542816369"] = {name = "Eco Green Leaf Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810810"] = {name = "Eco Orange Leaf Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542820583"] = {name = "Eco Orange Maple Cape", prices = {["default"] = 42.9}},
    ["rbxassetid://7542810709"] = {name = "Eco Orange Maple Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542817978"] = {name = "Eco Orange Maple Leaf Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://7542823324"] = {name = "Eco Orange Pumpkin Eyepatch", prices = {["default"] = 2.1}},
    ["rbxassetid://7542824283"] = {name = "Eco Orange Pumpkin Pie Wings", prices = {["default"] = 11.43}},
    ["rbxassetid://7542813412"] = {name = "Eco Red Cranberry Branch Wings", prices = {["default"] = 10.48}},
    ["rbxassetid://7542821672"] = {name = "Eco Red Mushroom Hood", prices = {["default"] = 2.5}},
    ["rbxassetid://6706593596"] = {name = "Egg Barrette", prices = {["default"] = 2.1}},
    ["rbxassetid://6706594347"] = {name = "Egg Glasses", prices = {["default"] = 3.73}},
    ["rbxassetid://4850383048"] = {name = "Elf Hat", prices = {["default"] = 78.75}},
    ["rbxassetid://4849976006"] = {name = "Explorer Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495463"] = {name = "Eyepatch", prices = {["default"] = 4.67}},
    ["rbxassetid://6060998776"] = {name = "Festive Tree Hat", prices = {["default"] = 15.75}},
    ["rbxassetid://4853278462"] = {name = "Firey Aura", prices = {["default"] = 2.93}},
    ["rbxassetid://4849979365"] = {name = "First Aid Bag", prices = {["default"] = 2.63}},
    ["rbxassetid://4849976218"] = {name = "Flamenco Hat", prices = {["default"] = 3.91}},
    ["rbxassetid://6437127230"] = {name = "Flower Collar", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734218"] = {name = "Flower Crown", prices = {["default"] = 5.02}},
    ["rbxassetid://5415517076"] = {name = "Flowery Hair Bow", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048455"] = {name = "Forgotten Flower", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734014"] = {name = "Froggy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://6060998635"] = {name = "Fur Boots", prices = {["default"] = 13.13}},
    ["rbxassetid://5415517473"] = {name = "Gold Chain", prices = {["default"] = 69.27}},
    ["rbxassetid://5415517604"] = {name = "Gold Circle Glasses", prices = {["default"] = 3.52}},
    ["rbxassetid://5415517745"] = {name = "Gold Tiara", prices = {["default"] = 3.92}},
    ["rbxassetid://4849979471"] = {name = "Golden Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730894"] = {name = "Goth Shoes", prices = {["default"] = 103.36}},
    ["rbxassetid://4849976420"] = {name = "Green Lotus", prices = {["default"] = 5.25}},
    ["rbxassetid://7368039312"] = {name = "Growing Flower Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4489907389"] = {name = "Halo", prices = {["default"] = 1109.07}},
    ["rbxassetid://5444594659"] = {name = "Handheld", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976512"] = {name = "Head Chef", prices = {["default"] = 196.88}},
    ["rbxassetid://5067924536"] = {name = "Head Tie", prices = {["default"] = 2.21}},
    ["rbxassetid://6404037642"] = {name = "Headband", prices = {["default"] = 7.88}},
    ["rbxassetid://4849979572"] = {name = "Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521592"] = {name = "Hoop Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991420"] = {name = "Ice Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991330"] = {name = "Ice Earrings", prices = {["default"] = 2.24}},
    ["rbxassetid://6060991245"] = {name = "Ice Wings", prices = {["default"] = 2.92}},
    ["rbxassetid://4849973617"] = {name = "Jade Moth Wings", prices = {["default"] = 6.57}},
    ["rbxassetid://4849979214"] = {name = "Jeff's Nametag", prices = {["default"] = 47.67}},
    ["rbxassetid://5415517859"] = {name = "Jetpack", prices = {["default"] = 2.16}},
    ["rbxassetid://5067924626"] = {name = "Kitsune Mask", prices = {["default"] = 2.35}},
    ["rbxassetid://4849973992"] = {name = "Lavender Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730271"] = {name = "Leprechaun Hat", prices = {["default"] = 6.93}},
    ["rbxassetid://4853278902"] = {name = "Luggage", prices = {["default"] = 2.1}},
    ["rbxassetid://5067924890"] = {name = "Monkey King Crown", prices = {["default"] = 32.53}},
    ["rbxassetid://4849977086"] = {name = "Monocle", prices = {["default"] = 2.86}},
    ["rbxassetid://4849979887"] = {name = "Moon Tome", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976759"] = {name = "Morion", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048545"] = {name = "Nautilus Shell Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976912"] = {name = "Ninja Headband", prices = {["default"] = 2.63}},
    ["rbxassetid://6404037449"] = {name = "Orange Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727237"] = {name = "Orange Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977244"] = {name = "Party Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://5415523249"] = {name = "Pearl Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727177"] = {name = "Picnic Basket", prices = {["default"] = 3.28}},
    ["rbxassetid://5415518324"] = {name = "Pink 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518474"] = {name = "Pink Boots", prices = {["default"] = 7.04}},
    ["rbxassetid://5444594884"] = {name = "Pink Butterfly Wings", prices = {["default"] = 2.63}},
    ["rbxassetid://4849979637"] = {name = "Pink Cat Ear Headphones", prices = {["default"] = 63.67}},
    ["rbxassetid://5415518613"] = {name = "Pink Designer Backpack", prices = {["default"] = 2.63}},
    ["rbxassetid://4849972826"] = {name = "Pink Heart Glasses", prices = {["default"] = 74.21}},
    ["rbxassetid://5457768184"] = {name = "Pink Hightops", prices = {["default"] = 2.9}},
    ["rbxassetid://5415518811"] = {name = "Pink Instant Camera", prices = {["default"] = 6.18}},
    ["rbxassetid://4849977427"] = {name = "Pink Lotus", prices = {["default"] = 2.1}},
    ["rbxassetid://5415520296"] = {name = "Pink Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977514"] = {name = "Pirate Hat", prices = {["default"] = 6.28}},
    ["rbxassetid://5444711861"] = {name = "Platinum Tiara", prices = {["default"] = 8.01}},
    ["rbxassetid://4849977607"] = {name = "Propeller Hat", prices = {["default"] = 98.44}},
    ["rbxassetid://4849972928"] = {name = "Purple Heart Glasses", prices = {["default"] = 2.99}},
    ["rbxassetid://6380727007"] = {name = "Purple Masquerade Mask", prices = {["default"] = 2.63}},
    ["rbxassetid://4849977695"] = {name = "Purple Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037362"] = {name = "Rain Boots", prices = {["default"] = 69.29}},
    ["rbxassetid://5415520831"] = {name = "Rain Hat", prices = {["default"] = 8.91}},
    ["rbxassetid://7498079214"] = {name = "RB Battles Trophy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977830"] = {name = "Red Beanie", prices = {["default"] = 2.1}},
    ["rbxassetid://6380847814"] = {name = "Red Masquerade Mask", prices = {["default"] = 3.44}},
    ["rbxassetid://5415520972"] = {name = "Red Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521183"] = {name = "Red Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973276"] = {name = "Reindeer Antlers", prices = {["default"] = 5.25}},
    ["rbxassetid://4933495361"] = {name = "Respectful Mustache", prices = {["default"] = 59.67}},
    ["rbxassetid://8151013513"] = {name = "RGB Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978102"] = {name = "Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495425"] = {name = "Ruff", prices = {["default"] = 16.69}},
    ["rbxassetid://4849978200"] = {name = "Sailor Cap", prices = {["default"] = 52.49}},
    ["rbxassetid://4850382817"] = {name = "Santa Hat", prices = {["default"] = 325.5}},
    ["rbxassetid://5881348094"] = {name = "Scythe", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278537"] = {name = "Shadow Aura", prices = {["default"] = 17.83}},
    ["rbxassetid://4849980009"] = {name = "Shadow Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973681"] = {name = "Shadow Wings", prices = {["default"] = 98.95}},
    ["rbxassetid://4849972466"] = {name = "Shark Fin", prices = {["default"] = 5.25}},
    ["rbxassetid://4849973100"] = {name = "Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521379"] = {name = "Silver Chain", prices = {["default"] = 2.63}},
    ["rbxassetid://4849974434"] = {name = "Spike Collar", prices = {["default"] = 8.91}},
    ["rbxassetid://6380723429"] = {name = "Strawberry Hat", prices = {["default"] = 54.95}},
    ["rbxassetid://4849975162"] = {name = "Sun Tome", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976090"] = {name = "Sushi Skateboard", prices = {["default"] = 28.23}},
    ["rbxassetid://4849976985"] = {name = "Turtle Shell", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978035"] = {name = "Watermelon Backpack", prices = {["default"] = 7.19}},
    ["rbxassetid://5415522308"] = {name = "White Designer Backpack", prices = {["default"] = 10.63}},
    ["rbxassetid://5415522533"] = {name = "White Purse", prices = {["default"] = 2.63}},
    ["rbxassetid://4849979019"] = {name = "Windup Key", prices = {["default"] = 13.86}},
    ["rbxassetid://4849977314"] = {name = "Witch Hat", prices = {["default"] = 2.15}},
    ["rbxassetid://4849978608"] = {name = "Wizard Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://5415522859"] = {name = "Yellow Designer Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://5415522973"] = {name = "Yellow Instant Camera", prices = {["default"] = 2.1}},
    ["rbxassetid://5415523115"] = {name = "Yellow Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277758"] = {name = "Airplane Stroller", prices = {["default"] = 24.93}},
    ["rbxassetid://2657667120"] = {name = "Baby Basket Stroller", prices = {["default"] = 38.59}},
    ["rbxassetid://2761277454"] = {name = "Balloon Stroller", prices = {["default"] = 5.23}},
    ["rbxassetid://3009779202"] = {name = "Banana Stroller", prices = {["default"] = 3.75}},
    ["rbxassetid://3082046286"] = {name = "Bunny Stroller", prices = {["default"] = 23.61}},
    ["rbxassetid://3009779260"] = {name = "Cannon Stroller", prices = {["default"] = 3.78}},
    ["rbxassetid://3269748269"] = {name = "Car Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6475616233"] = {name = "Catapult Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248341"] = {name = "Cauldron Stroller", prices = {["default"] = 6.57}},
    ["rbxassetid://2408051111"] = {name = "Cradle Stroller", prices = {["default"] = 35.79}},
    ["rbxassetid://4361544460"] = {name = "Crate Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3486905775"] = {name = "Dog House Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1408016951"] = {name = "Double Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1406692267"] = {name = "Droplet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277656"] = {name = "Duck Stroller", prices = {["default"] = 35.22}},
    ["rbxassetid://3082046174"] = {name = "Easter Egg Stroller", prices = {["default"] = 25.83}},
    ["rbxassetid://2761277703"] = {name = "Egg Stroller", prices = {["default"] = 1500.92}},
    ["rbxassetid://4822522123"] = {name = "Flower Stroller", prices = {["default"] = 5.76}},
    ["rbxassetid://3009779395"] = {name = "French Fries Stroller", prices = {["default"] = 5.86}},
    ["rbxassetid://3082046130"] = {name = "Half Egg Stroller", prices = {["default"] = 23.21}},
    ["rbxassetid://3486906113"] = {name = "Hatched Egg Stroller", prices = {["default"] = 2.63}},
    ["rbxassetid://2848462165"] = {name = "Heart Stroller", prices = {["default"] = 236.57}},
    ["rbxassetid://6475613319"] = {name = "High Heel Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6967530077"] = {name = "Hover Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670917"] = {name = "Ice Cream Stroller", prices = {["default"] = 20.84}},
    ["rbxassetid://3486906383"] = {name = "Kangaroo Stroller", prices = {["default"] = 6.43}},
    ["rbxassetid://7368046225"] = {name = "Lunar Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936630605"] = {name = "Magic Carpet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936629525"] = {name = "Magic Moon Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6309085791"] = {name = "Palanquin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936631399"] = {name = "Pelican Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670918"] = {name = "Pizza Stroller", prices = {["default"] = 7.62}},
    ["rbxassetid://3009779443"] = {name = "Popsicle Stroller", prices = {["default"] = 6.09}},
    ["rbxassetid://6936628317"] = {name = "Princess Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://5882036757"] = {name = "Pumpkin Stroller", prices = {["default"] = 3.94}},
    ["rbxassetid://2408052388"] = {name = "Quad Stroller", prices = {["default"] = 237.18}},
    ["rbxassetid://2408035750"] = {name = "Race Car Stroller", prices = {["default"] = 71.6}},
    ["rbxassetid://6710108407"] = {name = "Rainbow Stroller", prices = {["default"] = 78.75}},
    ["rbxassetid://4470748252"] = {name = "Reindeer Stroller", prices = {["default"] = 6.71}},
    ["rbxassetid://8526099597"] = {name = "RGB Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2981204560"] = {name = "Rocket Ship Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://13986982302"] = {name = "Shopping Cart Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936628967"] = {name = "Teacup Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2982964426"] = {name = "Throne Stroller", prices = {["default"] = 3.84}},
    ["rbxassetid://2657671637"] = {name = "Trike Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544584"] = {name = "Triple Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277803"] = {name = "Unicorn Stroller", prices = {["default"] = 65.63}},
    ["rbxassetid://2466291803"] = {name = "Vampire Stroller", prices = {["default"] = 106.32}},
    ["rbxassetid://3066606234"] = {name = "Wheelbarrow Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://113061955717247"] = {name = "Admin Abuse Box", prices = {["default"] = 2.1}},
    ["rbxassetid://5888839551"] = {name = "Bat Box", prices = {["default"] = 41.67}},
    ["rbxassetid://4510471983"] = {name = "Golden Gift", prices = {["default"] = 829.5}},
    ["rbxassetid://5057100696"] = {name = "Monkey Box", prices = {["default"] = 78.75}},
    ["rbxassetid://6240246974"] = {name = "Ox Box", prices = {["default"] = 6.57}},
    ["rbxassetid://5067925110"] = {name = "Premium Monkey Box", prices = {["default"] = 945}},
    ["rbxassetid://4621220017"] = {name = "Rat Box", prices = {["default"] = 556.5}},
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