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
    ["rbxassetid://137637490639925"] = {name = "Royal Mistletroll", prices = {["default"] = 792.09, ["Fly"] = 1114.98, ["Ride"] = 1017.8, ["Fly|Ride"] = 976.12, ["Neon"] = 6466.22, ["Neon|Ride"] = 3065.9, ["Neon|Fly|Ride"] = 3079.55, ["Mega|Fly|Ride"] = 26250}},
    ["rbxassetid://140355753768438"] = {name = "Moonbeam Peacock", prices = {["default"] = 350.85, ["Fly"] = 554.27, ["Ride"] = 451.43, ["Fly|Ride"] = 459.38, ["Neon"] = 2786.89, ["Neon|Fly|Ride"] = 2361.19, ["Mega|Fly|Ride"] = 7941.64}},
    ["rbxassetid://18117855573"] = {name = "Balloon Unicorn", prices = {["default"] = 4987.5, ["Ride"] = 5250, ["Fly|Ride"] = 4961.25, ["Neon"] = 25775.82, ["Neon|Fly|Ride"] = 23863.77, ["Mega|Fly|Ride"] = 62697.08}},
    ["rbxassetid://75782719698946"] = {name = "Red Dutch Guinea Pig", prices = {["default"] = 116.82, ["Fly"] = 202.74, ["Ride"] = 187.69, ["Fly|Ride"] = 525, ["Neon"] = 939.43, ["Neon|Ride"] = 721.88, ["Neon|Fly|Ride"] = 656.25, ["Mega|Fly|Ride"] = 6159.07}},
    ["rbxassetid://5067924142"] = {name = "Albino Monkey", prices = {["default"] = 479.07, ["Ride"] = 472.5, ["Fly|Ride"] = 485.63, ["Neon|Fly|Ride"] = 1468.68, ["Mega|Fly|Ride"] = 5906.25}},
    ["rbxassetid://108312620331321"] = {name = "Villain Gibbon", prices = {["default"] = 8.39, ["Ride"] = 45.93, ["Fly|Ride"] = 103.69, ["Neon"] = 41.58, ["Neon|Ride"] = 70.03, ["Neon|Fly|Ride"] = 209.01, ["Mega"] = 265.43, ["Mega|Ride"] = 265.47, ["Mega|Fly|Ride"] = 409.5}},
    ["rbxassetid://17255958862"] = {name = "Alicorn", prices = {["default"] = 4.19, ["Fly"] = 32.82, ["Ride"] = 20.9, ["Fly|Ride"] = 45.93, ["Neon"] = 23.09, ["Neon|Fly"] = 50.12, ["Neon|Ride"] = 36.74, ["Neon|Fly|Ride"] = 90.46, ["Mega"] = 160.94, ["Mega|Fly"] = 291.38, ["Mega|Ride"] = 144.22, ["Mega|Fly|Ride"] = 231.92}},
    ["rbxassetid://90170598608675"] = {name = "Moonbeam Butterfly", prices = {["default"] = 125.41, ["Fly"] = 656.25, ["Ride"] = 102.92, ["Fly|Ride"] = 154.74, ["Neon"] = 506.45, ["Neon|Ride"] = 639.53, ["Neon|Fly|Ride"] = 668.58, ["Mega|Ride"] = 1880.93, ["Mega|Fly|Ride"] = 1504.75}},
    ["rbxassetid://7126722445"] = {name = "Goldhorn", prices = {["default"] = 30.38, ["Fly"] = 62.35, ["Ride"] = 38.63, ["Fly|Ride"] = 83.61, ["Neon"] = 279.01, ["Neon|Ride"] = 183.74, ["Neon|Fly|Ride"] = 213.21, ["Mega"] = 2100, ["Mega|Ride"] = 2730, ["Mega|Fly|Ride"] = 770.19}},
    ["rbxassetid://13186021971"] = {name = "Cuddly Candle", prices = {["default"] = 19.31, ["Fly"] = 27.18, ["Ride"] = 28.88, ["Fly|Ride"] = 71.38, ["Neon"] = 131.65, ["Neon|Ride"] = 101.07, ["Neon|Fly|Ride"] = 167.22, ["Mega|Ride"] = 767.01, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://14146196672"] = {name = "Gargoyle", prices = {["default"] = 52.9, ["Fly"] = 397.09, ["Ride"] = 45.91, ["Fly|Ride"] = 98.24, ["Neon"] = 167.22, ["Neon|Ride"] = 248.72, ["Neon|Fly|Ride"] = 236.25, ["Mega|Ride"] = 1032.42, ["Mega|Fly|Ride"] = 962.07}},
    ["rbxassetid://129762233626342"] = {name = "Royal Moon Egg", prices = {["default"] = 55.08}},
    ["rbxassetid://89693546199400"] = {name = "Cupid Dragon", prices = {["default"] = 346.18, ["Fly"] = 354.38, ["Ride"] = 308.32, ["Fly|Ride"] = 389.82, ["Neon"] = 1260.57, ["Neon|Ride"] = 985.69, ["Neon|Fly|Ride"] = 1115.63, ["Mega|Fly|Ride"] = 4009.69}},
    ["rbxassetid://8665606875"] = {name = "Dancing Dragon", prices = {["default"] = 114.19, ["Fly"] = 131.65, ["Ride"] = 118.13, ["Fly|Ride"] = 135.37, ["Neon"] = 1393.98, ["Neon|Fly|Ride"] = 558.02, ["Mega|Fly|Ride"] = 1653.75}},
    ["rbxassetid://110411427278536"] = {name = "Huntsman Robin", prices = {["default"] = 2.1, ["Ride"] = 78.75, ["Fly|Ride"] = 90.92, ["Neon"] = 18.38, ["Neon|Ride"] = 67.02, ["Neon|Fly|Ride"] = 70.03, ["Mega|Ride"] = 181.83, ["Mega|Fly|Ride"] = 349.13}},
    ["rbxassetid://10925517718"] = {name = "Lava Dragon", prices = {["default"] = 91.88, ["Fly"] = 124.69, ["Ride"] = 116.82, ["Fly|Ride"] = 148.32, ["Neon"] = 613.4, ["Neon|Ride"] = 626.99, ["Neon|Fly|Ride"] = 488.13, ["Mega"] = 2089.91, ["Mega|Fly|Ride"] = 1967.44}},
    ["rbxassetid://4797806482"] = {name = "Diamond Griffin", prices = {["default"] = 2.24, ["Fly"] = 22.44, ["Ride"] = 15.73, ["Fly|Ride"] = 38.06, ["Neon"] = 28.23, ["Neon|Fly"] = 104.51, ["Neon|Ride"] = 28.23, ["Neon|Fly|Ride"] = 70.88, ["Mega"] = 787.5, ["Mega|Ride"] = 326.82, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://122648024705835"] = {name = "Scarebear", prices = {["default"] = 28.23, ["Fly"] = 262.5, ["Ride"] = 34.47, ["Fly|Ride"] = 105, ["Neon"] = 111.57, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 687.39, ["Mega|Ride"] = 686.06, ["Mega|Fly|Ride"] = 683.23}},
    ["rbxassetid://13104102169"] = {name = "Danger Egg", prices = {["default"] = 43.05}},
    ["rbxassetid://133163961974577"] = {name = "2D Doggy", prices = {["default"] = 36.75, ["Ride"] = 131.25, ["Fly|Ride"] = 150.94, ["Neon"] = 262.5, ["Mega"] = 1522.5, ["Mega|Fly|Ride"] = 3079.55}},
    ["rbxassetid://126071806166898"] = {name = "Evil Chick", prices = {["default"] = 9.17, ["Fly"] = 41.82, ["Ride"] = 21, ["Fly|Ride"] = 140.04, ["Neon"] = 83.62, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 85.46, ["Neon|Fly|Ride"] = 131.65, ["Mega"] = 2655.77, ["Mega|Ride"] = 461.89, ["Mega|Fly|Ride"] = 558.02}},
    ["rbxassetid://5721843247"] = {name = "Dodo", prices = {["default"] = 26.25, ["Fly"] = 99.75, ["Ride"] = 41.96, ["Fly|Ride"] = 90.99, ["Neon"] = 255.21, ["Neon|Ride"] = 215.28, ["Neon|Fly|Ride"] = 254.63, ["Mega"] = 1681.32, ["Mega|Fly|Ride"] = 798.99}},
    ["rbxassetid://119640582603552"] = {name = "Violet Butterfly", prices = {["default"] = 41.89, ["Ride"] = 155.76, ["Fly|Ride"] = 124.2, ["Neon"] = 209.99, ["Neon|Ride"] = 418, ["Neon|Fly|Ride"] = 262.49, ["Mega"] = 1671.94, ["Mega|Ride"] = 1240.38, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://16088264958"] = {name = "Volcanic Rhino", prices = {["default"] = 25.62, ["Ride"] = 44.56, ["Fly|Ride"] = 44.63, ["Neon"] = 171.39, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 308.27, ["Mega"] = 1207.92, ["Mega|Ride"] = 869.4, ["Mega|Fly|Ride"] = 696.99}},
    ["rbxassetid://75251818654427"] = {name = "Apple Owl", prices = {["default"] = 38.84, ["Ride"] = 83.62, ["Fly|Ride"] = 98.24, ["Neon"] = 271.37, ["Neon|Ride"] = 277.14, ["Neon|Fly|Ride"] = 307.97, ["Mega|Ride"] = 3134.87, ["Mega|Fly|Ride"] = 880.9}},
    ["rbxassetid://3181727433"] = {name = "Dragon", prices = {["default"] = 3.92, ["Fly"] = 16.52, ["Ride"] = 16.96, ["Fly|Ride"] = 38.06, ["Neon"] = 22.98, ["Neon|Fly"] = 62.35, ["Neon|Ride"] = 39.37, ["Neon|Fly|Ride"] = 73.03, ["Mega"] = 140.44, ["Mega|Fly"] = 418, ["Mega|Ride"] = 162.86, ["Mega|Fly|Ride"] = 217.88}},
    ["rbxassetid://121496682360324"] = {name = "Sugar Axolotl", prices = {["default"] = 297.93, ["Fly"] = 365.75, ["Ride"] = 412.13, ["Fly|Ride"] = 392.6, ["Neon"] = 1421.15, ["Neon|Ride"] = 1428.46, ["Neon|Fly|Ride"] = 1416.19, ["Mega"] = 10449.52, ["Mega|Fly|Ride"] = 5388.9}},
    ["rbxassetid://11694854226"] = {name = "Shetland Pony Light Brown", prices = {["default"] = 8.33, ["Ride"] = 30.55, ["Fly|Ride"] = 133.76, ["Neon"] = 237.22, ["Neon|Ride"] = 209.01, ["Mega|Fly|Ride"] = 692.83}},
    ["rbxassetid://4797806957"] = {name = "Golden Unicorn", prices = {["default"] = 3.34, ["Fly"] = 32.78, ["Ride"] = 15.73, ["Fly|Ride"] = 40.69, ["Neon"] = 29.65, ["Neon|Fly"] = 89.25, ["Neon|Ride"] = 35.53, ["Neon|Fly|Ride"] = 117.69, ["Mega"] = 346.94, ["Mega|Ride"] = 292.6, ["Mega|Fly|Ride"] = 308.27}},
    ["rbxassetid://110822620060051"] = {name = "Frost Phoenix", prices = {["default"] = 85.32, ["Fly"] = 118.37, ["Ride"] = 118.13, ["Fly|Ride"] = 133.76, ["Neon"] = 274.32, ["Neon|Fly"] = 349.02, ["Neon|Ride"] = 276.94, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 6118.67, ["Mega|Ride"] = 3079.55, ["Mega|Fly|Ride"] = 2014.69}},
    ["rbxassetid://13894724323"] = {name = "Billy Goat", prices = {["default"] = 11.82, ["Ride"] = 31.34, ["Fly|Ride"] = 115.5, ["Neon"] = 150.12, ["Neon|Ride"] = 84, ["Neon|Fly|Ride"] = 207.38, ["Mega"] = 693.87, ["Mega|Ride"] = 558.02}},
    ["rbxassetid://123037843357105"] = {name = "Glormy Leo", prices = {["default"] = 184.75, ["Fly"] = 262.5, ["Ride"] = 231.91, ["Fly|Ride"] = 259.17, ["Neon"] = 770.19, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 770.44, ["Mega"] = 2487, ["Mega|Fly|Ride"] = 2501.62}},
    ["rbxassetid://12479078933"] = {name = "Southeast Asia Egg", prices = {["default"] = 22.92}},
    ["rbxassetid://122739780018633"] = {name = "Quetzalcoatl", prices = {["default"] = 2.1, ["Fly"] = 31.39, ["Ride"] = 23.1, ["Fly|Ride"] = 49.88, ["Neon"] = 19.66, ["Neon|Fly"] = 77.38, ["Neon|Ride"] = 41.82, ["Neon|Fly|Ride"] = 165.52, ["Mega"] = 157.5, ["Mega|Fly"] = 224.57, ["Mega|Ride"] = 170.63, ["Mega|Fly|Ride"] = 236.24}},
    ["rbxassetid://70953296065239"] = {name = "Frostbite Bear", prices = {["default"] = 458.07, ["Fly"] = 595.64, ["Ride"] = 477.75, ["Fly|Ride"] = 525, ["Neon"] = 2647.93, ["Neon|Ride"] = 2925.98, ["Neon|Fly|Ride"] = 2564.33, ["Mega|Ride"] = 51960.57, ["Mega|Fly|Ride"] = 7698.26}},
    ["rbxassetid://14978701948"] = {name = "Scarecrow Crow", prices = {["default"] = 7.38, ["Fly"] = 45.05, ["Ride"] = 17.26, ["Fly|Ride"] = 69.29, ["Neon"] = 48.08, ["Neon|Fly"] = 140.04, ["Neon|Ride"] = 70.01, ["Neon|Fly|Ride"] = 174.51, ["Mega"] = 526.32, ["Mega|Ride"] = 585.19, ["Mega|Fly|Ride"] = 655.19}},
    ["rbxassetid://11191341630"] = {name = "Jousting Horse", prices = {["default"] = 84, ["Ride"] = 131.25, ["Fly|Ride"] = 208.69, ["Neon"] = 683.42, ["Neon|Ride"] = 542.35, ["Neon|Fly|Ride"] = 558.02, ["Mega|Ride"] = 6074.25, ["Mega|Fly|Ride"] = 2771.25}},
    ["rbxassetid://76801905892592"] = {name = "Royal Aztec Egg", prices = {["default"] = 37.8}},
    ["rbxassetid://98801943598121"] = {name = "Priceless Shrimp", prices = {["default"] = 23.64, ["Ride"] = 57.75, ["Fly|Ride"] = 157.81, ["Neon"] = 136.9, ["Neon|Ride"] = 244.53, ["Neon|Fly|Ride"] = 472.5, ["Mega"] = 616.62, ["Mega|Ride"] = 616.62, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://95214789806437"] = {name = "Aztec Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://18515755354"] = {name = "Cheetah", prices = {["default"] = 143.33, ["Ride"] = 123.04, ["Neon"] = 513.19, ["Neon|Ride"] = 716.84, ["Neon|Fly|Ride"] = 656.25, ["Mega|Fly|Ride"] = 1968.75}},
    ["rbxassetid://18117855114"] = {name = "Corn Doggo", prices = {["default"] = 111.57, ["Fly"] = 181.83, ["Ride"] = 141.72, ["Fly|Ride"] = 261.6, ["Neon"] = 393.36, ["Neon|Ride"] = 406.88, ["Neon|Fly|Ride"] = 459.38, ["Mega"] = 1740.89, ["Mega|Ride"] = 1281, ["Mega|Fly|Ride"] = 1468.69}},
    ["rbxassetid://8972175010"] = {name = "Woodland Egg", prices = {["default"] = 51.14}},
    ["rbxassetid://3710823011"] = {name = "Golden Penguin", prices = {["default"] = 46.46, ["Fly"] = 56.44, ["Ride"] = 35.63, ["Fly|Ride"] = 69.29, ["Neon|Ride"] = 219.19, ["Neon|Fly|Ride"] = 314.18, ["Mega|Fly|Ride"] = 1217.78}},
    ["rbxassetid://136490701345923"] = {name = "Glormy Crab", prices = {["default"] = 3.93, ["Ride"] = 32.82, ["Fly|Ride"] = 131.25, ["Neon"] = 36.75, ["Neon|Ride"] = 62.36, ["Neon|Fly|Ride"] = 154.74, ["Mega"] = 155.29, ["Mega|Fly"] = 267.75, ["Mega|Ride"] = 250.81, ["Mega|Fly|Ride"] = 286.33}},
    ["rbxassetid://14782580581"] = {name = "Vampire Dragon", prices = {["default"] = 303.19, ["Fly"] = 375.8, ["Ride"] = 297.94, ["Fly|Ride"] = 326.22, ["Neon|Ride"] = 1671.94, ["Neon|Fly|Ride"] = 1049.84, ["Mega|Fly|Ride"] = 4681.4}},
    ["rbxassetid://88405494856204"] = {name = "Solaris", prices = {["default"] = 63.04, ["Fly"] = 89.71, ["Ride"] = 69.54, ["Fly|Ride"] = 111.57, ["Neon"] = 262.38, ["Neon|Fly"] = 297.92, ["Neon|Ride"] = 293.3, ["Neon|Fly|Ride"] = 410.82, ["Mega|Fly|Ride"] = 1240.38}},
    ["rbxassetid://84468510887759"] = {name = "Orchid Butterfly", prices = {["default"] = 3464.05, ["Fly"] = 3622.86, ["Ride"] = 3150, ["Fly|Ride"] = 3412.5, ["Neon"] = 15396.5}},
    ["rbxassetid://11109286837"] = {name = "Lava Wolf", prices = {["default"] = 26.36, ["Fly"] = 223.63, ["Ride"] = 39.38, ["Fly|Ride"] = 91.88, ["Neon"] = 308.32, ["Neon|Ride"] = 147.67, ["Neon|Fly|Ride"] = 279.01, ["Mega"] = 1880.93, ["Mega|Ride"] = 1880.93, ["Mega|Fly|Ride"] = 1298.9}},
    ["rbxassetid://12403863809"] = {name = "Albino Gorilla", prices = {["default"] = 52.5, ["Ride"] = 115.48, ["Fly|Ride"] = 94.06, ["Neon"] = 369.52, ["Neon|Ride"] = 501.58, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 6269.72, ["Mega|Fly|Ride"] = 1517.29}},
    ["rbxassetid://6060988121"] = {name = "Snow Owl", prices = {["default"] = 22.28, ["Fly"] = 59.01, ["Ride"] = 38.66, ["Fly|Ride"] = 99.65, ["Neon"] = 131.67, ["Neon|Ride"] = 98.44, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 2598.75, ["Mega|Fly|Ride"] = 595.26}},
    ["rbxassetid://112630556645658"] = {name = "Moon Egg", prices = {["default"] = 10.24}},
    ["rbxassetid://10357473556"] = {name = "Golden Chow-Chow", prices = {["default"] = 49.2, ["Ride"] = 77.34, ["Fly|Ride"] = 105, ["Neon"] = 438.9, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 488.01}},
    ["rbxassetid://5721843384"] = {name = "Fossil Egg", prices = {["default"] = 35.37}},
    ["rbxassetid://92775688228060"] = {name = "Papa Moose", prices = {["default"] = 196.88, ["Ride"] = 229.69, ["Fly|Ride"] = 341.25, ["Neon|Fly|Ride"] = 1671.94}},
    ["rbxassetid://12479991588"] = {name = "Frost Unicorn", prices = {["default"] = 551.24, ["Ride"] = 690.37, ["Fly|Ride"] = 774.38, ["Neon|Ride"] = 2368.92, ["Neon|Fly|Ride"] = 1837.5, ["Mega|Fly|Ride"] = 11812.5}},
    ["rbxassetid://9661880325"] = {name = "Zodiac Minion Egg", prices = {["default"] = 6.23}},
    ["rbxassetid://7126719832"] = {name = "Phoenix", prices = {["default"] = 29.53, ["Fly"] = 35.63, ["Ride"] = 31.18, ["Fly|Ride"] = 59.07, ["Neon"] = 183.62, ["Neon|Fly"] = 308.32, ["Neon|Ride"] = 156.18, ["Neon|Fly|Ride"] = 177.19, ["Mega|Fly|Ride"] = 849.82}},
    ["rbxassetid://119386690822810"] = {name = "Royal Fairytale Egg", prices = {["default"] = 11.81}},
    ["rbxassetid://4440866299"] = {name = "Crow", prices = {["default"] = 4735.84, ["Fly|Ride"] = 4526.82, ["Neon|Fly|Ride"] = 10286.21, ["Mega|Fly|Ride"] = 40266.16}},
    ["rbxassetid://4797806531"] = {name = "Diamond Unicorn", prices = {["default"] = 4.96, ["Fly"] = 26.25, ["Ride"] = 19.69, ["Fly|Ride"] = 47.25, ["Neon"] = 42, ["Neon|Ride"] = 87.94, ["Neon|Fly|Ride"] = 187.04, ["Mega"] = 521.45, ["Mega|Ride"] = 367.4, ["Mega|Fly|Ride"] = 430.5}},
    ["rbxassetid://88817325500927"] = {name = "Kraken", prices = {["default"] = 15.67, ["Fly"] = 78.39, ["Ride"] = 27.57, ["Fly|Ride"] = 77.8, ["Neon"] = 203.44, ["Neon|Ride"] = 104.9, ["Neon|Fly|Ride"] = 223.13, ["Mega"] = 697.01, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 447.25}},
    ["rbxassetid://9490243442"] = {name = "Diamond King Penguin", prices = {["default"] = 118.08, ["Ride"] = 110.25, ["Fly|Ride"] = 157.5}},
    ["rbxassetid://107787284008278"] = {name = "Primal Kaijunior", prices = {["default"] = 9.18, ["Ride"] = 35.44, ["Fly|Ride"] = 140.04, ["Neon"] = 50.43, ["Neon|Ride"] = 171.77, ["Neon|Fly|Ride"] = 331.41, ["Mega"] = 1114.98, ["Mega|Ride"] = 838.38, ["Mega|Fly|Ride"] = 721.88}},
    ["rbxassetid://4506837037"] = {name = "Arctic Reindeer", prices = {["default"] = 2094.74, ["Fly"] = 2471.44, ["Ride"] = 2559.38, ["Fly|Ride"] = 1771.88, ["Neon|Ride"] = 5294.79, ["Neon|Fly|Ride"] = 3953.25, ["Mega|Fly|Ride"] = 10498.69}},
    ["rbxassetid://4184878149"] = {name = "Bat Dragon", prices = {["default"] = 30826.07, ["Fly"] = 26250, ["Ride"] = 24806.25, ["Fly|Ride"] = 22968.75, ["Neon|Ride"] = 65625, ["Neon|Fly|Ride"] = 61583.67, ["Mega"] = 210000, ["Mega|Fly|Ride"] = 189484.32}},
    ["rbxassetid://118641789458122"] = {name = "Gilded Snake", prices = {["default"] = 16.92, ["Fly"] = 393.75, ["Ride"] = 35.43, ["Fly|Ride"] = 90.92, ["Neon"] = 107.05, ["Neon|Ride"] = 178.38, ["Neon|Fly|Ride"] = 230.95, ["Mega"] = 1114.98, ["Mega|Ride"] = 731.48, ["Mega|Fly|Ride"] = 948.49}},
    ["rbxassetid://71844856693163"] = {name = "Purrowl", prices = {["default"] = 2.05, ["Fly"] = 98.24, ["Ride"] = 28.02, ["Fly|Ride"] = 101.85, ["Neon"] = 14.43, ["Neon|Fly"] = 56.43, ["Neon|Ride"] = 35.14, ["Neon|Fly|Ride"] = 110.2, ["Mega"] = 123.41, ["Mega|Ride"] = 144.24, ["Mega|Fly|Ride"] = 242.82}},
    ["rbxassetid://7195311687"] = {name = "Mythic Egg", prices = {["default"] = 22.14}},
    ["rbxassetid://102330087609546"] = {name = "Fire Mare", prices = {["default"] = 4.11, ["Ride"] = 26.23, ["Fly|Ride"] = 70.03, ["Neon"] = 34.13, ["Neon|Ride"] = 124.35, ["Neon|Fly|Ride"] = 463.32, ["Mega"] = 183.75, ["Mega|Ride"] = 328.13, ["Mega|Fly|Ride"] = 276.94}},
    ["rbxassetid://16659215347"] = {name = "Candyfloss Chick", prices = {["default"] = 748.74, ["Ride"] = 694.46, ["Fly|Ride"] = 746.08, ["Neon"] = 2949.19, ["Neon|Ride"] = 2925.88, ["Neon|Fly|Ride"] = 2625, ["Mega"] = 11146.51, ["Mega|Fly|Ride"] = 10723.31}},
    ["rbxassetid://9281950769"] = {name = "Sugar Glider", prices = {["default"] = 909.57, ["Ride"] = 917.44, ["Fly|Ride"] = 864.92, ["Neon|Fly|Ride"] = 3899.78, ["Mega|Fly|Ride"] = 13394.29}},
    ["rbxassetid://15485137935"] = {name = "Fleur De Ice", prices = {["default"] = 7.88, ["Fly"] = 56.44, ["Ride"] = 32.82, ["Fly|Ride"] = 78.68, ["Neon"] = 140.01, ["Neon|Ride"] = 167.22, ["Neon|Fly|Ride"] = 196.88, ["Mega|Fly|Ride"] = 642.31}},
    ["rbxassetid://6498256269"] = {name = "Ocean Egg", prices = {["default"] = 29.51}},
    ["rbxassetid://8704877940"] = {name = "Lavender Dragon", prices = {["default"] = 62.45, ["Fly"] = 115.48, ["Ride"] = 73.48, ["Fly|Ride"] = 125.41, ["Neon"] = 341.72, ["Neon|Ride"] = 376.19, ["Neon|Fly|Ride"] = 367.5, ["Mega|Ride"] = 1671.94, ["Mega|Fly|Ride"] = 1598.63}},
    ["rbxassetid://13685038182"] = {name = "Leviathan", prices = {["default"] = 73.75, ["Fly"] = 91.88, ["Ride"] = 89.25, ["Fly|Ride"] = 195.57, ["Neon"] = 355.3, ["Neon|Ride"] = 558.02, ["Neon|Fly|Ride"] = 15396.5, ["Mega"] = 2105.82, ["Mega|Ride"] = 1671.94, ["Mega|Fly|Ride"] = 1228.88}},
    ["rbxassetid://4797806358"] = {name = "Diamond Dragon", prices = {["default"] = 2.24, ["Fly"] = 23.1, ["Ride"] = 20.91, ["Fly|Ride"] = 38.07, ["Neon"] = 30.32, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 105, ["Mega"] = 558.02, ["Mega|Fly|Ride"] = 397.69}},
    ["rbxassetid://5862774327"] = {name = "Cerberus", prices = {["default"] = 52.5, ["Fly"] = 85.32, ["Ride"] = 57.89, ["Fly|Ride"] = 104.99, ["Neon"] = 1114.98, ["Neon|Ride"] = 284.81, ["Neon|Fly|Ride"] = 269.06, ["Mega|Fly|Ride"] = 1006.69}},
    ["rbxassetid://74012786571707"] = {name = "Three Blind Mice", prices = {["default"] = 3.28, ["Ride"] = 45.93, ["Neon"] = 20.9, ["Neon|Ride"] = 56.45, ["Neon|Fly|Ride"] = 156.19, ["Mega"] = 140.4, ["Mega|Fly"] = 334.4, ["Mega|Ride"] = 195.42, ["Mega|Fly|Ride"] = 415.91}},
    ["rbxassetid://15931348363"] = {name = "Criosphinx", prices = {["default"] = 11.08, ["Fly"] = 59.57, ["Ride"] = 24.94, ["Fly|Ride"] = 154.74, ["Neon"] = 147, ["Neon|Ride"] = 111.57, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 1050, ["Mega|Fly|Ride"] = 618.62}},
    ["rbxassetid://118278167134251"] = {name = "Influencer Gibbon", prices = {["default"] = 17.78, ["Ride"] = 50.82, ["Fly|Ride"] = 112.88, ["Neon"] = 209.01, ["Neon|Ride"] = 341.8, ["Neon|Fly|Ride"] = 696.99, ["Mega"] = 418, ["Mega|Fly|Ride"] = 972.87}},
    ["rbxassetid://17059982206"] = {name = "Dimorphodon", prices = {["default"] = 10.74, ["Fly"] = 89.88, ["Ride"] = 40.43, ["Fly|Ride"] = 70.01, ["Neon"] = 103.69, ["Neon|Ride"] = 90.92, ["Neon|Fly|Ride"] = 181.83, ["Mega"] = 1044.96, ["Mega|Ride"] = 835.97, ["Mega|Fly|Ride"] = 578.92}},
    ["rbxassetid://119212313534429"] = {name = "Giant Panda", prices = {["default"] = 6268.66, ["Ride"] = 4856.25, ["Fly|Ride"] = 3937.5, ["Neon"] = 26472.8, ["Neon|Fly|Ride"] = 25402.96}},
    ["rbxassetid://6060998707"] = {name = "Frost Fury", prices = {["default"] = 221.55, ["Fly"] = 216.56, ["Ride"] = 195.87, ["Fly|Ride"] = 247.11, ["Neon|Fly|Ride"] = 485.62, ["Mega|Fly|Ride"] = 2015.97}},
    ["rbxassetid://88882779021298"] = {name = "Kitty Bat", prices = {["default"] = 20.05, ["Fly"] = 65.62, ["Ride"] = 54.3, ["Fly|Ride"] = 65.63, ["Neon"] = 61.69, ["Neon|Fly"] = 104.62, ["Neon|Ride"] = 78.73, ["Neon|Fly|Ride"] = 169.32, ["Mega"] = 236.25, ["Mega|Fly"] = 418, ["Mega|Ride"] = 246.52, ["Mega|Fly|Ride"] = 320.24}},
    ["rbxassetid://16441372760"] = {name = "Diamond Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 40.43, ["Ride"] = 19.88, ["Fly|Ride"] = 99.29, ["Neon"] = 26.25, ["Neon|Ride"] = 104.51, ["Mega"] = 140.44, ["Mega|Ride"] = 558.02}},
    ["rbxassetid://3199974169"] = {name = "Royal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://84714602656867"] = {name = "Slimingo", prices = {["default"] = 33.55, ["Fly"] = 150.12, ["Ride"] = 47.38, ["Fly|Ride"] = 160.13, ["Neon"] = 116.82, ["Neon|Fly"] = 331.41, ["Neon|Ride"] = 125.41, ["Neon|Fly|Ride"] = 261.18, ["Mega"] = 308.27, ["Mega|Ride"] = 281.72, ["Mega|Fly|Ride"] = 496.13}},
    ["rbxassetid://3409443710"] = {name = "Giraffe", prices = {["default"] = 18571.88, ["Ride"] = 11082.75, ["Fly|Ride"] = 10661.44, ["Neon|Fly|Ride"] = 23625, ["Mega|Fly|Ride"] = 90562.8}},
    ["rbxassetid://121215031043780"] = {name = "Velocirooster", prices = {["default"] = 111.82, ["Ride"] = 150.91, ["Fly|Ride"] = 188.1, ["Neon"] = 656.25, ["Neon|Fly|Ride"] = 1059.59, ["Mega"] = 4388.82, ["Mega|Fly|Ride"] = 4528.83}},
    ["rbxassetid://5067925034"] = {name = "Ninja Monkey", prices = {["default"] = 43.32, ["Fly"] = 459.38, ["Ride"] = 36.75, ["Fly|Ride"] = 65.63, ["Neon|Fly"] = 461.89, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 341.25, ["Mega|Fly|Ride"] = 2089.91}},
    ["rbxassetid://10618035564"] = {name = "Baku", prices = {["default"] = 8.33, ["Ride"] = 22.32, ["Fly|Ride"] = 115.48, ["Neon"] = 72.19, ["Neon|Ride"] = 83.62, ["Neon|Fly|Ride"] = 111.56, ["Mega"] = 2507.9, ["Mega|Ride"] = 492.19, ["Mega|Fly|Ride"] = 486.96}},
    ["rbxassetid://13665641282"] = {name = "Shark Puppy", prices = {["default"] = 349.02, ["Fly"] = 835.97, ["Ride"] = 367.5, ["Fly|Ride"] = 459.38, ["Neon"] = 1385.79, ["Neon|Ride"] = 1181.25, ["Neon|Fly|Ride"] = 1181.25, ["Mega"] = 5113.64, ["Mega|Fly|Ride"] = 5431.68}},
    ["rbxassetid://119447343321908"] = {name = "Tealwood Monster", prices = {["default"] = 6.28, ["Fly"] = 101.53, ["Ride"] = 35.1, ["Fly|Ride"] = 154.67, ["Neon"] = 25.41, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 194, ["Mega"] = 137.82, ["Mega|Fly"] = 278.37, ["Mega|Ride"] = 170.63, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://85568505745239"] = {name = "Latte Kitsune", prices = {["default"] = 110.25, ["Fly"] = 209.01, ["Ride"] = 108.6, ["Fly|Ride"] = 154.61, ["Neon"] = 328.13, ["Neon|Ride"] = 329.99, ["Neon|Fly|Ride"] = 426.56, ["Mega"] = 2156.96, ["Mega|Fly|Ride"] = 1522.74}},
    ["rbxassetid://3181727727"] = {name = "Griffin", prices = {["default"] = 8.87, ["Fly"] = 15.74, ["Ride"] = 17.88, ["Fly|Ride"] = 23.1, ["Neon"] = 31.37, ["Neon|Ride"] = 101.07, ["Neon|Fly|Ride"] = 73.55, ["Mega"] = 2507.9, ["Mega|Fly|Ride"] = 456.66}},
    ["rbxassetid://4822753215"] = {name = "Golden Egg", prices = {["default"] = 7.87}},
    ["rbxassetid://116463571924920"] = {name = "Prismatic Butterfly", prices = {["default"] = 62.99, ["Ride"] = 98.24, ["Fly|Ride"] = 525, ["Neon"] = 308.32, ["Neon|Fly"] = 1671.94, ["Neon|Ride"] = 350.07, ["Neon|Fly|Ride"] = 685.51, ["Mega|Ride"] = 1385.63, ["Mega|Fly|Ride"] = 1524.18}},
    ["rbxassetid://8596153183"] = {name = "Chameleon", prices = {["default"] = 11.21, ["Ride"] = 37.63, ["Fly|Ride"] = 77.38, ["Neon"] = 85.46, ["Neon|Ride"] = 115.48, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 393.75, ["Mega|Ride"] = 511.88, ["Mega|Fly|Ride"] = 806.71}},
    ["rbxassetid://110774856122162"] = {name = "Gemstone Egg", prices = {["default"] = 31.38}},
    ["rbxassetid://14892649590"] = {name = "Dire Stag", prices = {["default"] = 22.04, ["Fly"] = 210, ["Ride"] = 52.49, ["Fly|Ride"] = 140.89, ["Neon"] = 154.74, ["Neon|Ride"] = 140.04, ["Neon|Fly|Ride"] = 209.01, ["Mega"] = 1532.95, ["Mega|Ride"] = 947.79, ["Mega|Fly|Ride"] = 554.88}},
    ["rbxassetid://106744890070136"] = {name = "Oakee Wizard", prices = {["default"] = 3.14, ["Ride"] = 24.05, ["Neon"] = 18.36, ["Neon|Ride"] = 136.9, ["Neon|Fly|Ride"] = 321.57, ["Mega"] = 109.66, ["Mega|Ride"] = 257.08, ["Mega|Fly|Ride"] = 399.18}},
    ["rbxassetid://9938967576"] = {name = "Chocolate Chow-Chow", prices = {["default"] = 13.09, ["Ride"] = 28.53, ["Fly|Ride"] = 72.19, ["Neon"] = 212.1, ["Neon|Ride"] = 154.88, ["Neon|Fly|Ride"] = 616.62, ["Mega|Ride"] = 328.43, ["Mega|Fly|Ride"] = 626.99}},
    ["rbxassetid://9174893483"] = {name = "Mechapup", prices = {["default"] = 343.79, ["Fly"] = 437.75, ["Ride"] = 322.88, ["Fly|Ride"] = 308.27, ["Neon|Fly|Ride"] = 1312.5, ["Mega"] = 8359.63, ["Mega|Fly|Ride"] = 8777.61}},
    ["rbxassetid://15292843858"] = {name = "Mecha Meow", prices = {["default"] = 19.62, ["Ride"] = 49.13, ["Fly|Ride"] = 123.56, ["Neon"] = 190.4, ["Neon|Ride"] = 183.72, ["Neon|Fly|Ride"] = 140.04, ["Mega"] = 393.75, ["Mega|Ride"] = 590.63, ["Mega|Fly|Ride"] = 546.52}},
    ["rbxassetid://15931200262"] = {name = "Cactus Friend", prices = {["default"] = 41.11, ["Ride"] = 65.62, ["Fly|Ride"] = 94.05, ["Neon"] = 105, ["Neon|Fly"] = 237.22, ["Neon|Ride"] = 278.76, ["Neon|Fly|Ride"] = 137.95, ["Mega|Ride"] = 1050, ["Mega|Fly|Ride"] = 1141.09}},
    ["rbxassetid://127221459636244"] = {name = "Strawberry Shortcake Ducky", prices = {["default"] = 10.48, ["Fly"] = 83.62, ["Ride"] = 49.88, ["Fly|Ride"] = 111.82, ["Neon"] = 77.44, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 308.32, ["Mega|Ride"] = 336, ["Mega|Fly|Ride"] = 521.45}},
    ["rbxassetid://4470748644"] = {name = "Frost Dragon", prices = {["default"] = 11287.5, ["Fly"] = 11084.93, ["Ride"] = 11084.93, ["Fly|Ride"] = 7875, ["Neon|Fly|Ride"] = 14306.25, ["Mega|Fly|Ride"] = 39372.9}},
    ["rbxassetid://15365667976"] = {name = "Chocolate Chip Bat Dragon", prices = {["default"] = 1661.16, ["Fly"] = 2194.41, ["Ride"] = 2008.49, ["Fly|Ride"] = 1614.38, ["Neon|Fly|Ride"] = 4515, ["Mega|Fly|Ride"] = 16406.25}},
    ["rbxassetid://16898343164"] = {name = "Pirate Ghost Capuchin Monkey", prices = {["default"] = 328.13, ["Ride"] = 391.86, ["Fly|Ride"] = 590.63, ["Neon"] = 1392.6, ["Neon|Ride"] = 1709.55, ["Neon|Fly|Ride"] = 1337.56, ["Mega"] = 14437.5, ["Mega|Fly|Ride"] = 6130.74}},
    ["rbxassetid://6404812772"] = {name = "Golden Ladybug", prices = {["default"] = 12.22, ["Fly"] = 19.69, ["Ride"] = 20.81, ["Fly|Ride"] = 33.46, ["Neon|Ride"] = 107.65, ["Neon|Fly|Ride"] = 140.04, ["Mega|Fly|Ride"] = 616.62}},
    ["rbxassetid://95029455226760"] = {name = "Easter Bunny", prices = {["default"] = 3.92, ["Fly"] = 131.25, ["Ride"] = 45.94, ["Fly|Ride"] = 105, ["Neon"] = 24.94, ["Neon|Ride"] = 26.23, ["Neon|Fly|Ride"] = 123.56, ["Mega"] = 153.56, ["Mega|Ride"] = 169.32, ["Mega|Fly|Ride"] = 269.07}},
    ["rbxassetid://5307473113"] = {name = "Kitsune", prices = {["default"] = 26.24, ["Fly"] = 39.35, ["Ride"] = 41.82, ["Fly|Ride"] = 80.07, ["Neon"] = 182.43, ["Neon|Ride"] = 154.71, ["Neon|Fly|Ride"] = 157.5, ["Mega|Fly|Ride"] = 564.38}},
    ["rbxassetid://4797806780"] = {name = "Golden Dragon", prices = {["default"] = 2.1, ["Fly"] = 14.44, ["Ride"] = 15.74, ["Fly|Ride"] = 35.55, ["Neon"] = 20.89, ["Neon|Fly"] = 53.12, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 58.31, ["Mega"] = 223.13, ["Mega|Ride"] = 237.22, ["Mega|Fly|Ride"] = 249.74}},
    ["rbxassetid://135649428081307"] = {name = "Sakura Spirit", prices = {["default"] = 262.49, ["Fly"] = 317.61, ["Ride"] = 239.85, ["Fly|Ride"] = 279.01, ["Neon|Ride"] = 1043.91, ["Neon|Fly|Ride"] = 918.75, ["Mega|Fly|Ride"] = 4458.82}},
    ["rbxassetid://11109110190"] = {name = "White Amazon", prices = {["default"] = 17.34, ["Fly"] = 56.45, ["Ride"] = 33.45, ["Fly|Ride"] = 69.57, ["Neon"] = 121.23, ["Neon|Ride"] = 131.14, ["Neon|Fly|Ride"] = 170.62, ["Mega|Ride"] = 704.31, ["Mega|Fly|Ride"] = 656.24}},
    ["rbxassetid://9475753542"] = {name = "Golden Albatross", prices = {["default"] = 5.24, ["Fly"] = 18.57, ["Ride"] = 19.85, ["Fly|Ride"] = 30.64, ["Neon|Fly"] = 123.56, ["Neon|Ride"] = 108.55, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 1575, ["Mega|Ride"] = 575.78, ["Mega|Fly|Ride"] = 362.61}},
    ["rbxassetid://12778628831"] = {name = "Emperor Gorilla", prices = {["default"] = 420, ["Fly"] = 656.25, ["Ride"] = 484.32, ["Fly|Ride"] = 620.71, ["Mega|Fly|Ride"] = 8772.38}},
    ["rbxassetid://13672542902"] = {name = "Hot Doggo", prices = {["default"] = 1079.48, ["Ride"] = 1210.08, ["Fly|Ride"] = 1176, ["Neon"] = 6159.07, ["Neon|Ride"] = 3412.5, ["Neon|Fly|Ride"] = 3570, ["Mega|Fly|Ride"] = 18386.97}},
    ["rbxassetid://8070897995"] = {name = "Ice Golem", prices = {["default"] = 50.69, ["Fly"] = 135.85, ["Ride"] = 78.75, ["Fly|Ride"] = 98.44, ["Neon"] = 558.02, ["Neon|Ride"] = 414.75, ["Neon|Fly|Ride"] = 299.92, ["Mega|Fly|Ride"] = 1312.49}},
    ["rbxassetid://128225904426926"] = {name = "Rose Dragon", prices = {["default"] = 154.74, ["Fly"] = 195.42, ["Ride"] = 164.07, ["Fly|Ride"] = 183.75, ["Neon"] = 731.48, ["Neon|Ride"] = 770.13, ["Neon|Fly|Ride"] = 626.89, ["Mega|Fly|Ride"] = 5573.78}},
    ["rbxassetid://13883274830"] = {name = "Pirate Hermit Crab", prices = {["default"] = 31.18, ["Ride"] = 56.45, ["Fly|Ride"] = 98.24, ["Neon"] = 183.75, ["Neon|Ride"] = 277.71, ["Neon|Fly|Ride"] = 835.97, ["Mega|Ride"] = 923.76, ["Mega|Fly|Ride"] = 1027.68}},
    ["rbxassetid://95213400890066"] = {name = "Diamond Hummingbird", prices = {["default"] = 105.52, ["Ride"] = 141.1, ["Fly|Ride"] = 248.72, ["Neon"] = 1532.95, ["Neon|Ride"] = 1253.97, ["Neon|Fly|Ride"] = 1671.94, ["Mega|Fly|Ride"] = 4179.82}},
    ["rbxassetid://10453528102"] = {name = "Diamond Butterfly", prices = {["default"] = 1534.32, ["Fly"] = 1876.74, ["Ride"] = 1387.95, ["Fly|Ride"] = 1967.44, ["Mega|Fly|Ride"] = 31715.59}},
    ["rbxassetid://12778628650"] = {name = "Astronaut Gorilla", prices = {["default"] = 60.53, ["Ride"] = 91.88, ["Fly|Ride"] = 52.5, ["Neon"] = 284.81, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 229.69, ["Mega"] = 1951.99, ["Mega|Ride"] = 2298.91, ["Mega|Fly|Ride"] = 2089.91}},
    ["rbxassetid://4708551306"] = {name = "Kangaroo", prices = {["default"] = 535.5, ["Fly"] = 669.37, ["Ride"] = 553.87, ["Fly|Ride"] = 583.52, ["Neon"] = 1323.97, ["Neon|Ride"] = 1393.98, ["Neon|Fly|Ride"] = 1111.69, ["Mega|Fly|Ride"] = 3413.87}},
    ["rbxassetid://9542440966"] = {name = "Capricorn", prices = {["default"] = 35.97, ["Fly"] = 50.88, ["Ride"] = 45.99, ["Fly|Ride"] = 95.94, ["Neon"] = 202.74, ["Neon|Ride"] = 513.45, ["Neon|Fly|Ride"] = 219.47, ["Mega|Fly|Ride"] = 1377.79}},
    ["rbxassetid://9678195673"] = {name = "Ancient Dragon", prices = {["default"] = 2.63, ["Fly"] = 18.54, ["Ride"] = 17.52, ["Fly|Ride"] = 39.38, ["Neon"] = 19.69, ["Neon|Fly"] = 39.37, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 84, ["Mega"] = 135.53, ["Mega|Ride"] = 170.63, ["Mega|Fly|Ride"] = 190.11}},
    ["rbxassetid://132388343771587"] = {name = "Kelp Captain", prices = {["default"] = 38.74, ["Ride"] = 66.94, ["Fly|Ride"] = 252, ["Neon"] = 1253.97, ["Neon|Ride"] = 767.01, ["Mega"] = 1385.63, ["Mega|Fly|Ride"] = 1253.97}},
    ["rbxassetid://15148532648"] = {name = "Werewolf", prices = {["default"] = 420, ["Fly"] = 570.55, ["Ride"] = 498.65, ["Fly|Ride"] = 508.22, ["Neon|Ride"] = 1893.68, ["Neon|Fly|Ride"] = 1548.75, ["Mega|Fly|Ride"] = 6130.74}},
    ["rbxassetid://86323568215409"] = {name = "Tortoiseshell Guinea Pig", prices = {["default"] = 485.63, ["Ride"] = 576.19, ["Fly|Ride"] = 680.28, ["Neon"] = 8359.63}},
    ["rbxassetid://5973019152"] = {name = "Robo Dog", prices = {["default"] = 6.56, ["Fly"] = 32.8, ["Ride"] = 18.36, ["Fly|Ride"] = 32.22, ["Neon"] = 74.67, ["Neon|Ride"] = 83.61, ["Neon|Fly|Ride"] = 105, ["Mega|Fly|Ride"] = 616.09}},
    ["rbxassetid://7734928470"] = {name = "Halloween Golden Mummy Cat", prices = {["default"] = 6.54, ["Ride"] = 19.69, ["Fly|Ride"] = 75.25, ["Neon"] = 52.59, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 418, ["Mega"] = 697.01, ["Mega|Ride"] = 457.7, ["Mega|Fly|Ride"] = 471.29}},
    ["rbxassetid://137429532189183"] = {name = "Fire Stallion", prices = {["default"] = 3.15, ["Ride"] = 23.55, ["Fly|Ride"] = 99.31, ["Neon"] = 17.62, ["Neon|Fly"] = 111.7, ["Neon|Ride"] = 25.39, ["Neon|Fly|Ride"] = 70.01, ["Mega"] = 152.03, ["Mega|Ride"] = 157.4, ["Mega|Fly|Ride"] = 334.69}},
    ["rbxassetid://7215324578"] = {name = "Axolotl", prices = {["default"] = 29.5, ["Fly"] = 56.44, ["Ride"] = 31.18, ["Fly|Ride"] = 85.32, ["Neon|Ride"] = 242.44, ["Neon|Fly|Ride"] = 187.03, ["Mega|Fly|Ride"] = 706.74}},
    ["rbxassetid://111805565268081"] = {name = "Black Widow", prices = {["default"] = 26.25, ["Ride"] = 65.63, ["Fly|Ride"] = 616.62, ["Neon"] = 348.99, ["Neon|Ride"] = 406.88, ["Neon|Fly|Ride"] = 695.63, ["Mega|Fly|Ride"] = 1260.57}},
    ["rbxassetid://103653773461193"] = {name = "Sunglider", prices = {["default"] = 11.16, ["Fly"] = 52.5, ["Ride"] = 27.56, ["Fly|Ride"] = 68.98, ["Neon"] = 59.69, ["Neon|Fly"] = 119.14, ["Neon|Ride"] = 85.65, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 656.25, ["Mega|Ride"] = 295.32, ["Mega|Fly|Ride"] = 359.34}},
    ["rbxassetid://6498256069"] = {name = "Shark", prices = {["default"] = 25.47, ["Fly"] = 111.82, ["Ride"] = 36.69, ["Fly|Ride"] = 87.94, ["Neon"] = 209.01, ["Neon|Ride"] = 183.91, ["Neon|Fly|Ride"] = 190.19, ["Mega"] = 2100, ["Mega|Ride"] = 1200.88, ["Mega|Fly|Ride"] = 954.08}},
    ["rbxassetid://8663440945"] = {name = "Lunar Gold Tiger", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 14.39, ["Fly|Ride"] = 41.99, ["Neon"] = 34.29, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 103.69, ["Mega"] = 247.11, ["Mega|Ride"] = 461.89, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://94185217299816"] = {name = "Dracula Parrot", prices = {["default"] = 4.91, ["Fly"] = 31.22, ["Ride"] = 27.44, ["Fly|Ride"] = 73.16, ["Neon"] = 19.83, ["Neon|Fly"] = 154.74, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 97.78, ["Mega"] = 230.95, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 227.81}},
    ["rbxassetid://4621220431"] = {name = "Golden Rat", prices = {["default"] = 26.21, ["Fly"] = 45.94, ["Ride"] = 30.05, ["Fly|Ride"] = 78.75, ["Neon"] = 417.63, ["Neon|Ride"] = 223.54, ["Neon|Fly|Ride"] = 240.19, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://11506045996"] = {name = "Strawberry Shortcake Bat Dragon", prices = {["default"] = 1811.25, ["Fly"] = 2231.25, ["Ride"] = 1614.38, ["Fly|Ride"] = 1655.06, ["Neon"] = 6620.95, ["Neon|Ride"] = 5190.29, ["Neon|Fly|Ride"] = 4186.88, ["Mega|Fly|Ride"] = 14003.07}},
    ["rbxassetid://11758583912"] = {name = "Winged Tiger", prices = {["default"] = 418.69, ["Fly"] = 558.02, ["Ride"] = 471.19, ["Fly|Ride"] = 459.38, ["Neon"] = 3079.55, ["Neon|Ride"] = 2368.92, ["Neon|Fly|Ride"] = 1704.94, ["Mega|Fly|Ride"] = 7626.07}},
    ["rbxassetid://101160794933271"] = {name = "Matcha Cat", prices = {["default"] = 236.2, ["Ride"] = 301.88, ["Fly|Ride"] = 360.94, ["Neon"] = 1337.56, ["Neon|Ride"] = 1575, ["Neon|Fly|Ride"] = 1311.19, ["Mega|Fly|Ride"] = 5467.2}},
    ["rbxassetid://13892790514"] = {name = "Urban Egg", prices = {["default"] = 40.77}},
    ["rbxassetid://13104109574"] = {name = "Spinosaurus", prices = {["default"] = 22.31, ["Fly"] = 65.63, ["Ride"] = 31.5, ["Fly|Ride"] = 78.75, ["Neon"] = 288.75, ["Neon|Ride"] = 133.7, ["Neon|Fly|Ride"] = 418.98, ["Mega"] = 1217.05, ["Mega|Ride"] = 1462.95, ["Mega|Fly|Ride"] = 976}},
    ["rbxassetid://4115248712"] = {name = "Shadow Dragon", prices = {["default"] = 29676.63, ["Fly"] = 20998.69, ["Ride"] = 34640.39, ["Fly|Ride"] = 15748.69, ["Neon|Fly|Ride"] = 36710.63, ["Mega|Fly|Ride"] = 89250}},
    ["rbxassetid://71457697470071"] = {name = "Arctic Dusk Dragon", prices = {["default"] = 186.38, ["Fly"] = 259.82, ["Ride"] = 202.13, ["Fly|Ride"] = 239.95, ["Neon"] = 435.75, ["Neon|Fly"] = 808.81, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 603.74, ["Mega"] = 3470.31, ["Mega|Ride"] = 4040.84, ["Mega|Fly|Ride"] = 2066.51}},
    ["rbxassetid://8566683457"] = {name = "Giant Gold Scarab", prices = {["default"] = 140.04, ["Ride"] = 292.6, ["Neon|Fly|Ride"] = 1693.93}},
    ["rbxassetid://16116063171"] = {name = "Rainbow Dragon", prices = {["default"] = 94.39, ["Ride"] = 98.44, ["Fly|Ride"] = 102.78, ["Neon"] = 494.22, ["Neon|Ride"] = 356.76, ["Neon|Fly|Ride"] = 397.11, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 2129.61}},
    ["rbxassetid://9938967130"] = {name = "Black Chow-Chow", prices = {["default"] = 12.49, ["Fly"] = 27.18, ["Ride"] = 26.64, ["Fly|Ride"] = 72.19, ["Neon"] = 98.76, ["Neon|Ride"] = 137.39, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 622.13, ["Mega|Ride"] = 317.39}},
    ["rbxassetid://116467943923352"] = {name = "Haetae", prices = {["default"] = 3937.39, ["Ride"] = 4186.88, ["Fly|Ride"] = 3806.25, ["Neon|Ride"] = 13933.4, ["Neon|Fly|Ride"] = 13125, ["Mega|Fly|Ride"] = 69663.78}},
    ["rbxassetid://6531232495"] = {name = "Peacock", prices = {["default"] = 24.19, ["Fly"] = 47.25, ["Ride"] = 30.17, ["Fly|Ride"] = 47.51, ["Neon"] = 105, ["Neon|Ride"] = 139.13, ["Neon|Fly|Ride"] = 145.68, ["Mega|Fly|Ride"] = 570.94}},
    ["rbxassetid://12557346746"] = {name = "Naga Dragon", prices = {["default"] = 29.8, ["Fly"] = 54.29, ["Ride"] = 45.85, ["Fly|Ride"] = 97.13, ["Neon|Ride"] = 209.01, ["Neon|Fly|Ride"] = 140.04, ["Mega|Fly|Ride"] = 1693.92}},
    ["rbxassetid://127697654557674"] = {name = "Candicorn", prices = {["default"] = 513.72, ["Fly"] = 741.32, ["Ride"] = 550.71, ["Fly|Ride"] = 649.69, ["Neon"] = 1574.99, ["Neon|Ride"] = 1500.29, ["Neon|Fly|Ride"] = 1178.62, ["Mega|Fly|Ride"] = 3849.57}},
    ["rbxassetid://4281674580"] = {name = "King Bee", prices = {["default"] = 11.33, ["Fly"] = 22.97, ["Ride"] = 19.95, ["Fly|Ride"] = 30.19, ["Neon"] = 140.04, ["Neon|Fly"] = 125.41, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 105, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://17822543288"] = {name = "Blue Betta Fish", prices = {["default"] = 12.77, ["Ride"] = 36.59, ["Fly|Ride"] = 135.85, ["Neon"] = 35, ["Neon|Ride"] = 111.57, ["Mega"] = 415.91}},
    ["rbxassetid://102300026415493"] = {name = "Moose Calf", prices = {["default"] = 107.89, ["Ride"] = 122.07, ["Fly|Ride"] = 165.38, ["Neon"] = 1019.82, ["Neon|Ride"] = 625.94, ["Neon|Fly|Ride"] = 735, ["Mega|Fly|Ride"] = 2962.45}},
    ["rbxassetid://78419574214060"] = {name = "Christmas Spirit", prices = {["default"] = 19.09, ["Fly"] = 90.09, ["Ride"] = 77.9, ["Fly|Ride"] = 165.48, ["Neon"] = 49.66, ["Neon|Ride"] = 132.25, ["Neon|Fly|Ride"] = 157.4, ["Mega"] = 274.98, ["Mega|Fly"] = 523.69, ["Mega|Ride"] = 227.51, ["Mega|Fly|Ride"] = 349.13}},
    ["rbxassetid://130642623661179"] = {name = "Cryptid", prices = {["default"] = 3025.83, ["Ride"] = 3631.36, ["Fly|Ride"] = 2937.38, ["Neon"] = 12316.98, ["Neon|Ride"] = 16936.85, ["Neon|Fly|Ride"] = 9258.1, ["Mega"] = 62697.08, ["Mega|Fly|Ride"] = 38445.75}},
    ["rbxassetid://101130894252942"] = {name = "Peach Owl", prices = {["default"] = 36.6, ["Fly"] = 210, ["Ride"] = 45.94, ["Fly|Ride"] = 98.24, ["Neon"] = 154.54, ["Neon|Ride"] = 223.13, ["Neon|Fly|Ride"] = 280.05, ["Mega|Fly|Ride"] = 892.5}},
    ["rbxassetid://4440866649"] = {name = "Owl", prices = {["default"] = 7304.07, ["Fly"] = 7875, ["Ride"] = 7804.13, ["Fly|Ride"] = 6168.75, ["Neon|Ride"] = 17983, ["Neon|Fly|Ride"] = 13122.38, ["Mega|Fly|Ride"] = 61165.18}},
    ["rbxassetid://6836687169"] = {name = "Golden Griffin", prices = {["default"] = 2.1, ["Fly"] = 13.42, ["Ride"] = 13.13, ["Fly|Ride"] = 23.89, ["Neon"] = 22.32, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 31.19, ["Neon|Fly|Ride"] = 65.62, ["Mega"] = 144.38, ["Mega|Ride"] = 195.42, ["Mega|Fly|Ride"] = 209.01}},
    ["rbxassetid://76198828333546"] = {name = "Hippogriff", prices = {["default"] = 16.73, ["Fly"] = 35.4, ["Ride"] = 27.17, ["Fly|Ride"] = 35.47, ["Neon"] = 115.48, ["Neon|Ride"] = 280.88, ["Neon|Fly|Ride"] = 513.19, ["Mega|Ride"] = 1335.49, ["Mega|Fly|Ride"] = 923.76}},
    ["rbxassetid://112567270488274"] = {name = "Crystal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://10695038557"] = {name = "Maneki-Neko", prices = {["default"] = 9.55, ["Ride"] = 28.88, ["Fly|Ride"] = 91.88, ["Neon"] = 118.95, ["Neon|Ride"] = 153.57, ["Neon|Fly|Ride"] = 229.8, ["Mega|Ride"] = 767.01, ["Mega|Fly|Ride"] = 697.01}},
    ["rbxassetid://16911441596"] = {name = "Royal Capuchin Monkey", prices = {["default"] = 18.47, ["Fly"] = 254.63, ["Ride"] = 49.13, ["Fly|Ride"] = 129.94, ["Neon"] = 160.94, ["Neon|Ride"] = 160.94, ["Neon|Fly|Ride"] = 222.7, ["Mega"] = 735, ["Mega|Ride"] = 1671.94, ["Mega|Fly|Ride"] = 905.63}},
    ["rbxassetid://6963387165"] = {name = "Cobra", prices = {["default"] = 11.82, ["Fly"] = 20.89, ["Ride"] = 19.45, ["Fly|Ride"] = 32.82, ["Neon"] = 123.56, ["Neon|Ride"] = 96.15, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 2507.9, ["Mega|Fly|Ride"] = 616.62}},
    ["rbxassetid://3409444171"] = {name = "Safari Egg", prices = {["default"] = 8888.24}},
    ["rbxassetid://3743740864"] = {name = "Jungle Egg", prices = {["default"] = 2688.74}},
    ["rbxassetid://10321884333"] = {name = "Japan Egg", prices = {["default"] = 24.61}},
    ["rbxassetid://11109117895"] = {name = "Diamond Amazon", prices = {["default"] = 176.4, ["Fly"] = 418, ["Fly|Ride"] = 656.25, ["Neon|Fly|Ride"] = 1783.76}},
    ["rbxassetid://102144672439627"] = {name = "Berry Cool Cube", prices = {["default"] = 23.55, ["Fly"] = 129.59, ["Ride"] = 39.38, ["Fly|Ride"] = 98.44, ["Neon"] = 102.35, ["Neon|Ride"] = 105, ["Mega"] = 801.49, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 555.19}},
    ["rbxassetid://17183502626"] = {name = "Garden Egg", prices = {["default"] = 11.17}},
    ["rbxassetid://16722909609"] = {name = "Striped Eggy", prices = {["default"] = 5.24, ["Neon"] = 70.88, ["Neon|Ride"] = 181.83, ["Mega"] = 1050, ["Mega|Fly|Ride"] = 835.97}},
    ["rbxassetid://4440866155"] = {name = "Farm Egg", prices = {["default"] = 2336.25}},
    ["rbxassetid://88361277330582"] = {name = "Naughty Mistletroll", prices = {["default"] = 145.57, ["Ride"] = 184.77, ["Fly|Ride"] = 262.5, ["Neon"] = 369.52, ["Neon|Ride"] = 616.62, ["Neon|Fly|Ride"] = 840, ["Mega|Fly|Ride"] = 1765.98}},
    ["rbxassetid://12778919221"] = {name = "Yule Log Dog", prices = {["default"] = 98.38, ["Ride"] = 105, ["Fly|Ride"] = 416.95, ["Neon"] = 770.18, ["Neon|Ride"] = 445.13, ["Neon|Fly|Ride"] = 897.63, ["Mega"] = 1385.63, ["Mega|Ride"] = 2089.91, ["Mega|Fly|Ride"] = 1385.63}},
    ["rbxassetid://13104112588"] = {name = "Owlbear", prices = {["default"] = 140.04, ["Fly"] = 279.01, ["Ride"] = 181.13, ["Fly|Ride"] = 199.5, ["Neon"] = 820.32, ["Neon|Ride"] = 671.98, ["Neon|Fly|Ride"] = 826.88, ["Mega|Fly|Ride"] = 2926.88}},
    ["rbxassetid://11192035130"] = {name = "Undead Jousting Horse", prices = {["default"] = 935.5, ["Fly"] = 2507.9, ["Ride"] = 1050, ["Fly|Ride"] = 1097.97, ["Neon|Fly|Ride"] = 4528.13, ["Mega|Fly|Ride"] = 20898}},
    ["rbxassetid://106575933009346"] = {name = "Fairytale Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://96044273915258"] = {name = "Endangered Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://129993159377616"] = {name = "Peahen", prices = {["default"] = 14.78, ["Fly"] = 81.52, ["Ride"] = 39.73, ["Fly|Ride"] = 86.63, ["Neon"] = 132.72, ["Neon|Ride"] = 154.74, ["Neon|Fly|Ride"] = 392.6, ["Mega"] = 923.76, ["Mega|Fly|Ride"] = 785.81}},
    ["rbxassetid://12732812236"] = {name = "Tio De Nadal", prices = {["default"] = 538.13, ["Fly"] = 2100, ["Ride"] = 551.25, ["Fly|Ride"] = 745.5, ["Neon|Fly|Ride"] = 4003.29}},
    ["rbxassetid://13936755787"] = {name = "Wrapped Doll", prices = {["default"] = 41.82}},
    ["rbxassetid://136441478335419"] = {name = "Emberlight", prices = {["default"] = 12.11, ["Fly"] = 144.38, ["Ride"] = 31.19, ["Fly|Ride"] = 98.44, ["Neon"] = 60.62, ["Neon|Ride"] = 154.74, ["Neon|Fly|Ride"] = 279.01, ["Mega"] = 393.37, ["Mega|Ride"] = 385.67, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://17120184484"] = {name = "Rosy Maple Moth", prices = {["default"] = 6.22, ["Fly"] = 346.42, ["Ride"] = 23.1, ["Fly|Ride"] = 72.19, ["Neon"] = 52.24, ["Neon|Ride"] = 69.57, ["Neon|Fly|Ride"] = 202.18, ["Mega|Ride"] = 385.67, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://15932251755"] = {name = "Royal Desert Egg", prices = {["default"] = 58.8}},
    ["rbxassetid://8143039289"] = {name = "Golden Walrus", prices = {["default"] = 13.53, ["Ride"] = 26.23, ["Fly|Ride"] = 31.6, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 221.72, ["Mega|Ride"] = 1184.99, ["Mega|Fly|Ride"] = 1149.46}},
    ["rbxassetid://12187391973"] = {name = "Firefly", prices = {["default"] = 15.69, ["Fly"] = 35.81, ["Ride"] = 26.24, ["Fly|Ride"] = 73.95, ["Neon"] = 138.58, ["Neon|Fly"] = 240.19, ["Neon|Ride"] = 209.01, ["Neon|Fly|Ride"] = 274.32, ["Mega"] = 1391.9, ["Mega|Ride"] = 953.02, ["Mega|Fly|Ride"] = 853.13}},
    ["rbxassetid://3743647944"] = {name = "Parrot", prices = {["default"] = 5248.95, ["Fly"] = 11146.51, ["Ride"] = 6054.56, ["Fly|Ride"] = 4790.63, ["Neon|Fly|Ride"] = 9709.88, ["Mega|Fly|Ride"] = 35437.5}},
    ["rbxassetid://128454622445076"] = {name = "Dimension Drifter", prices = {["default"] = 10.23, ["Fly"] = 31.17, ["Ride"] = 24.2, ["Fly|Ride"] = 105, ["Neon"] = 56.44, ["Neon|Fly"] = 136.26, ["Neon|Ride"] = 85.24, ["Neon|Fly|Ride"] = 154.74, ["Mega"] = 334.4, ["Mega|Ride"] = 320.81, ["Mega|Fly|Ride"] = 454.65}},
    ["rbxassetid://15931761708"] = {name = "Desert Egg", prices = {["default"] = 26.22}},
    ["rbxassetid://17747001377"] = {name = "Majestic Pony", prices = {["default"] = 103.69, ["Fly"] = 369.93, ["Ride"] = 131.25, ["Fly|Ride"] = 157.5, ["Neon"] = 284.21, ["Neon|Ride"] = 347.71, ["Neon|Fly|Ride"] = 474.43, ["Mega|Fly|Ride"] = 1443.75}},
    ["rbxassetid://94487786469241"] = {name = "Vanilla Penguin", prices = {["default"] = 48.57, ["Fly"] = 137.95, ["Ride"] = 72.19, ["Fly|Ride"] = 127.5, ["Neon"] = 235.09, ["Neon|Ride"] = 378, ["Neon|Fly|Ride"] = 430.53, ["Mega|Ride"] = 1339.44, ["Mega|Fly|Ride"] = 1156.78}},
    ["rbxassetid://6498256211"] = {name = "Octopus", prices = {["default"] = 19.69, ["Fly"] = 70.7, ["Ride"] = 32.02, ["Fly|Ride"] = 63.1, ["Neon"] = 140.04, ["Neon|Ride"] = 98.22, ["Neon|Fly|Ride"] = 179.74, ["Mega|Fly|Ride"] = 464.62}},
    ["rbxassetid://110654583245787"] = {name = "Sea Turtle", prices = {["default"] = 3.93, ["Fly"] = 32.54, ["Ride"] = 23.63, ["Fly|Ride"] = 66.99, ["Neon"] = 24.3, ["Neon|Ride"] = 39.22, ["Neon|Fly|Ride"] = 126.18, ["Mega"] = 138.53, ["Mega|Ride"] = 172.73, ["Mega|Fly|Ride"] = 242.82}},
    ["rbxassetid://8596147681"] = {name = "Squid", prices = {["default"] = 5.25, ["Fly"] = 125.41, ["Ride"] = 26.38, ["Fly|Ride"] = 52.39, ["Neon"] = 65.63, ["Neon|Ride"] = 56.44, ["Neon|Fly|Ride"] = 149.63, ["Mega"] = 320.82, ["Mega|Ride"] = 419.99, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://9226723356"] = {name = "Winged Horse", prices = {["default"] = 12.22, ["Fly"] = 19.11, ["Ride"] = 22.31, ["Fly|Ride"] = 41.99, ["Neon"] = 208.69, ["Neon|Fly"] = 209.01, ["Neon|Ride"] = 102.42, ["Neon|Fly|Ride"] = 140.03, ["Mega|Fly"] = 697.01, ["Mega|Fly|Ride"] = 603.75}},
    ["rbxassetid://4733386633"] = {name = "Aussie Egg", prices = {["default"] = 216.57}},
    ["rbxassetid://121951206021245"] = {name = "Kiwi Kiwi", prices = {["default"] = 18.57, ["Fly"] = 123.56, ["Ride"] = 98.44, ["Neon"] = 92.75, ["Neon|Ride"] = 390.83, ["Mega"] = 1349.06, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 819.27}},
    ["rbxassetid://9602676771"] = {name = "Diamond Albatross", prices = {["default"] = 129.84, ["Ride"] = 375.16, ["Neon|Ride"] = 393.75}},
    ["rbxassetid://79965389436178"] = {name = "Sushi Penguin", prices = {["default"] = 30.16, ["Ride"] = 91.76, ["Fly|Ride"] = 131.71, ["Neon"] = 204.04, ["Neon|Ride"] = 275.63, ["Neon|Fly|Ride"] = 400.7, ["Mega"] = 1183.88, ["Mega|Ride"] = 1149.46, ["Mega|Fly|Ride"] = 958.13}},
    ["rbxassetid://126930507653265"] = {name = "Grim Dragon", prices = {["default"] = 656.25, ["Fly"] = 731.07, ["Ride"] = 616.87, ["Fly|Ride"] = 597.19, ["Neon"] = 2215.32, ["Neon|Ride"] = 2100, ["Neon|Fly|Ride"] = 1837.5, ["Mega|Fly|Ride"] = 7544.69}},
    ["rbxassetid://87328715505907"] = {name = "Silverback Gorilla", prices = {["default"] = 261.19, ["Ride"] = 262.5, ["Fly|Ride"] = 262.16, ["Neon"] = 1038.19, ["Neon|Fly"] = 1370.62, ["Neon|Ride"] = 1059.59, ["Neon|Fly|Ride"] = 1039.74, ["Mega"] = 8220.64, ["Mega|Ride"] = 4041.39, ["Mega|Fly|Ride"] = 3387.84}},
    ["rbxassetid://12733311267"] = {name = "Fool Egg", prices = {["default"] = 73.43}},
    ["rbxassetid://139472202653768"] = {name = "Admin Abuse Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://8938702589"] = {name = "Hawk", prices = {["default"] = 8.08, ["Fly"] = 23.63, ["Ride"] = 17.09, ["Fly|Ride"] = 46.18, ["Neon"] = 39.38, ["Neon|Fly"] = 230.99, ["Neon|Ride"] = 111.82, ["Neon|Fly|Ride"] = 124.69, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 379.32}},
    ["rbxassetid://8938703243"] = {name = "Fallow Deer", prices = {["default"] = 324.19, ["Fly"] = 600.08, ["Ride"] = 324.18, ["Fly|Ride"] = 393.75, ["Neon"] = 1176.81, ["Neon|Ride"] = 912.19, ["Neon|Fly|Ride"] = 853.13, ["Mega|Fly|Ride"] = 3885}},
    ["rbxassetid://4822753124"] = {name = "Diamond Egg", prices = {["default"] = 13.12}},
    ["rbxassetid://114823420678686"] = {name = "Dragonfruit Fox", prices = {["default"] = 97.12, ["Fly"] = 178.12, ["Ride"] = 151.52, ["Fly|Ride"] = 237.74, ["Neon"] = 525, ["Neon|Fly"] = 1393.98, ["Neon|Ride"] = 486.94, ["Neon|Fly|Ride"] = 519.75, ["Mega"] = 2438.93, ["Mega|Fly|Ride"] = 1770.09}},
    ["rbxassetid://102844319137806"] = {name = "Pineapple Owl", prices = {["default"] = 133.69, ["Ride"] = 135.85, ["Fly|Ride"] = 291.38, ["Neon|Ride"] = 997.5, ["Neon|Fly|Ride"] = 876.72}},
    ["rbxassetid://82296650763619"] = {name = "Angus Bull", prices = {["default"] = 3.93, ["Ride"] = 17.07, ["Fly|Ride"] = 62.83, ["Neon"] = 28.22, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 166.69, ["Mega"] = 240.19, ["Mega|Ride"] = 506.91, ["Mega|Fly|Ride"] = 523.68}},
    ["rbxassetid://12917347755"] = {name = "Sunrise Duckling", prices = {["default"] = 13, ["Fly"] = 42, ["Ride"] = 24.62, ["Fly|Ride"] = 104.5, ["Neon"] = 91.96, ["Neon|Ride"] = 154.74, ["Neon|Fly|Ride"] = 195.42, ["Mega|Fly|Ride"] = 616.62}},
    ["rbxassetid://139217275750567"] = {name = "Winter Buck", prices = {["default"] = 13.12, ["Ride"] = 65.62, ["Fly|Ride"] = 142.12, ["Neon"] = 164.07, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 184.77, ["Mega"] = 328.13, ["Mega|Ride"] = 353.91, ["Mega|Fly|Ride"] = 526.67}},
    ["rbxassetid://114331718573822"] = {name = "Mochi Meow", prices = {["default"] = 3.94, ["Fly"] = 98.24, ["Ride"] = 47.24, ["Fly|Ride"] = 104.71, ["Neon"] = 19.08, ["Neon|Fly"] = 69.57, ["Neon|Ride"] = 56.75, ["Neon|Fly|Ride"] = 114.43, ["Mega"] = 139.02, ["Mega|Fly"] = 183.74, ["Mega|Ride"] = 153.35, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://112560568221286"] = {name = "Strawberry Penguin", prices = {["default"] = 249.38, ["Fly"] = 288.75, ["Ride"] = 261.19, ["Fly|Ride"] = 387.19, ["Neon|Ride"] = 1246.88, ["Neon|Fly|Ride"] = 1706.25, ["Mega|Fly|Ride"] = 6269.72}},
    ["rbxassetid://116818749091454"] = {name = "Dango Penguins", prices = {["default"] = 94.06, ["Fly"] = 1049.9, ["Ride"] = 154.74, ["Fly|Ride"] = 244.53, ["Neon"] = 420, ["Neon|Ride"] = 479.06, ["Neon|Fly|Ride"] = 523.69, ["Mega"] = 1860.03, ["Mega|Ride"] = 1983.33, ["Mega|Fly|Ride"] = 1707.46}},
    ["rbxassetid://12480100169"] = {name = "Tree Kangaroo", prices = {["default"] = 70.88, ["Fly"] = 154.67, ["Ride"] = 77.44, ["Fly|Ride"] = 119.14, ["Neon"] = 543.38, ["Neon|Ride"] = 367.5, ["Neon|Fly|Ride"] = 425.25, ["Mega"] = 1601.55, ["Mega|Ride"] = 1647.74, ["Mega|Fly|Ride"] = 1365}},
    ["rbxassetid://75106733244906"] = {name = "Golden Hummingbird", prices = {["default"] = 15.68, ["Fly"] = 52.5, ["Ride"] = 50.17, ["Fly|Ride"] = 125.41, ["Neon"] = 209.01, ["Neon|Ride"] = 586.59, ["Neon|Fly|Ride"] = 486.96, ["Mega"] = 1114.98, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://76354526914534"] = {name = "Frostclaw", prices = {["default"] = 20.81, ["Ride"] = 26.25, ["Fly|Ride"] = 94.92, ["Neon"] = 111.57, ["Neon|Ride"] = 128.63, ["Neon|Fly|Ride"] = 209.01, ["Mega"] = 417.38, ["Mega|Fly"] = 525, ["Mega|Ride"] = 376.2, ["Mega|Fly|Ride"] = 531.9}},
    ["rbxassetid://121712578077668"] = {name = "Blue Whale", prices = {["default"] = 2.35, ["Fly"] = 53.59, ["Ride"] = 15.68, ["Fly|Ride"] = 66.89, ["Neon"] = 18.5, ["Neon|Ride"] = 27.26, ["Neon|Fly|Ride"] = 140.03, ["Mega"] = 173.48, ["Mega|Ride"] = 168, ["Mega|Fly|Ride"] = 213.94}},
    ["rbxassetid://76035105070441"] = {name = "Fairy Bat Dragon", prices = {["default"] = 933.32, ["Fly"] = 1114.97, ["Ride"] = 827.97, ["Fly|Ride"] = 928.34, ["Neon"] = 3002.19, ["Neon|Ride"] = 2625, ["Neon|Fly|Ride"] = 2218.13, ["Mega|Fly|Ride"] = 6562.5}},
    ["rbxassetid://105346917979221"] = {name = "Aurora Fox", prices = {["default"] = 211.47, ["Fly"] = 558.02, ["Ride"] = 211.97, ["Fly|Ride"] = 282.18, ["Neon|Ride"] = 834.75, ["Neon|Fly|Ride"] = 853.13, ["Mega"] = 10449.52, ["Mega|Fly|Ride"] = 2821.39}},
    ["rbxassetid://120475294381736"] = {name = "Glormy Hound", prices = {["default"] = 78.72, ["Ride"] = 78.75, ["Fly|Ride"] = 167.22, ["Neon"] = 203.03, ["Neon|Ride"] = 319.55, ["Neon|Fly|Ride"] = 267.27, ["Mega"] = 1640.63, ["Mega|Ride"] = 1671.94, ["Mega|Fly|Ride"] = 1531.11}},
    ["rbxassetid://15570696642"] = {name = "Glacier Kitsune", prices = {["default"] = 131.25, ["Fly"] = 227.07, ["Ride"] = 137.82, ["Fly|Ride"] = 144.38, ["Neon"] = 668.78, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 616.62, ["Mega"] = 10449.52, ["Mega|Fly|Ride"] = 2703.3}},
    ["rbxassetid://16548792521"] = {name = "Golden Hamster", prices = {["default"] = 15.75, ["Ride"] = 27.57, ["Fly|Ride"] = 68.25, ["Neon"] = 157.49, ["Neon|Ride"] = 140.04, ["Neon|Fly|Ride"] = 262.5, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 770.19}},
    ["rbxassetid://12935498875"] = {name = "Field Mouse", prices = {["default"] = 213.92, ["Ride"] = 276.94, ["Fly|Ride"] = 418, ["Neon"] = 1310.38, ["Neon|Ride"] = 1323.97, ["Neon|Fly|Ride"] = 1051.32, ["Mega"] = 5244.75, ["Mega|Fly|Ride"] = 3150}},
    ["rbxassetid://16548793509"] = {name = "Diamond Hamster", prices = {["default"] = 90.8, ["Ride"] = 108.68, ["Fly|Ride"] = 78.75, ["Neon|Ride"] = 461.89, ["Neon|Fly|Ride"] = 568.46, ["Mega|Fly|Ride"] = 1732.5}},
    ["rbxassetid://78823655016197"] = {name = "Jekyll Hydra", prices = {["default"] = 1246.88, ["Ride"] = 1043.44, ["Fly|Ride"] = 1354.49, ["Neon"] = 13125, ["Neon|Ride"] = 3761.84, ["Neon|Fly|Ride"] = 4458.82, ["Mega"] = 50157.68, ["Mega|Fly|Ride"] = 23964.92}},
    ["rbxassetid://96735424372947"] = {name = "Glormy Dolphin", prices = {["default"] = 9.19, ["Fly"] = 48.2, ["Ride"] = 26.25, ["Fly|Ride"] = 85.24, ["Neon"] = 35.35, ["Neon|Fly"] = 140, ["Neon|Ride"] = 52.49, ["Neon|Fly|Ride"] = 176.86, ["Mega"] = 189.95, ["Mega|Ride"] = 261.19, ["Mega|Fly|Ride"] = 436.14}},
    ["rbxassetid://16898331554"] = {name = "Princess Capuchin Monkey", prices = {["default"] = 37.63, ["Ride"] = 54.78, ["Fly|Ride"] = 140.04, ["Neon"] = 315, ["Neon|Ride"] = 202.83, ["Neon|Fly|Ride"] = 413.34, ["Mega"] = 2916.38, ["Mega|Ride"] = 935.24, ["Mega|Fly|Ride"] = 940.47}},
    ["rbxassetid://4315743450"] = {name = "Queen Bee", prices = {["default"] = 68.22, ["Fly"] = 83.62, ["Ride"] = 59.07, ["Fly|Ride"] = 85.68, ["Neon|Ride"] = 390.83, ["Neon|Fly|Ride"] = 353.07, ["Mega|Fly|Ride"] = 1401.65}},
    ["rbxassetid://5067924789"] = {name = "Monkey King", prices = {["default"] = 2681.18, ["Ride"] = 1049.99, ["Fly|Ride"] = 853.13, ["Neon|Fly|Ride"] = 4319.44, ["Mega|Fly|Ride"] = 15750}},
    ["rbxassetid://10284283561"] = {name = "Black-Chested Pheasant", prices = {["default"] = 404.41, ["Ride"] = 453.52, ["Fly|Ride"] = 367.48, ["Neon|Ride"] = 1671.94, ["Neon|Fly|Ride"] = 1253.97, ["Mega|Fly|Ride"] = 9083.88}},
    ["rbxassetid://15504845135"] = {name = "Candy Hare", prices = {["default"] = 115.5, ["Fly"] = 209.01, ["Ride"] = 147.79, ["Fly|Ride"] = 198.18, ["Neon"] = 328.12, ["Neon|Ride"] = 421.32, ["Neon|Fly|Ride"] = 471.19, ["Mega"] = 3957.09, ["Mega|Ride"] = 4179.82, ["Mega|Fly|Ride"] = 1833.9}},
    ["rbxassetid://11758575657"] = {name = "Lunar Moon Bear", prices = {["default"] = 5.97, ["Fly"] = 39.38, ["Ride"] = 24.71, ["Fly|Ride"] = 86.63, ["Neon"] = 35.67, ["Neon|Ride"] = 46.19, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 635.1, ["Mega|Ride"] = 508.59, ["Mega|Fly|Ride"] = 805.68}},
    ["rbxassetid://10318105392"] = {name = "Green Butterfly", prices = {["default"] = 26.25, ["Fly"] = 70.03, ["Ride"] = 45.68, ["Fly|Ride"] = 80.07, ["Neon"] = 209.01, ["Neon|Fly"] = 279.01, ["Neon|Ride"] = 204.79, ["Neon|Fly|Ride"] = 275.63, ["Mega"] = 1807.78, ["Mega|Fly|Ride"] = 1016.75}},
    ["rbxassetid://84813815094145"] = {name = "Mermicorn", prices = {["default"] = 866.25, ["Fly"] = 894.37, ["Ride"] = 835.96, ["Fly|Ride"] = 912.19, ["Neon|Ride"] = 3937.5, ["Neon|Fly|Ride"] = 2967.54, ["Mega|Fly|Ride"] = 12778.85}},
    ["rbxassetid://4507163112"] = {name = "Christmas Egg", prices = {["default"] = 761.25}},
    ["rbxassetid://14689005829"] = {name = "Blazing Lion", prices = {["default"] = 4179.82, ["Ride"] = 3774.75, ["Fly|Ride"] = 3281.25, ["Neon|Ride"] = 29949.36, ["Neon|Fly|Ride"] = 13125, ["Mega|Fly|Ride"] = 89169.88}},
    ["rbxassetid://123647431892215"] = {name = "Hero Gibbon", prices = {["default"] = 149.63, ["Fly"] = 408.19, ["Ride"] = 131.25, ["Fly|Ride"] = 380.63, ["Neon"] = 851.82, ["Neon|Ride"] = 1232.05, ["Neon|Fly|Ride"] = 851.82, ["Mega"] = 5851.75, ["Mega|Fly|Ride"] = 4597.8}},
    ["rbxassetid://106457467498193"] = {name = "Scorching Kaijunior", prices = {["default"] = 97.34, ["Ride"] = 122.07, ["Fly|Ride"] = 336, ["Neon|Ride"] = 461.88, ["Neon|Fly|Ride"] = 459.38, ["Mega|Fly|Ride"] = 2229.93}},
    ["rbxassetid://10926054030"] = {name = "Chimera", prices = {["default"] = 9.81, ["Fly"] = 131.25, ["Ride"] = 27.57, ["Fly|Ride"] = 68.25, ["Neon"] = 96.13, ["Neon|Ride"] = 74.64, ["Neon|Fly|Ride"] = 195.57, ["Mega"] = 685.51, ["Mega|Ride"] = 835.97, ["Mega|Fly|Ride"] = 616.62}},
    ["rbxassetid://9490242683"] = {name = "Golden King Penguin", prices = {["default"] = 12.44, ["Fly"] = 26.25, ["Ride"] = 22.91, ["Fly|Ride"] = 39.37, ["Neon|Ride"] = 154.74, ["Neon|Fly|Ride"] = 279.01, ["Mega"] = 1312.5, ["Mega|Fly|Ride"] = 695.96}},
    ["rbxassetid://17119623510"] = {name = "Mushroom Friend", prices = {["default"] = 15.69, ["Ride"] = 39.35, ["Fly|Ride"] = 105, ["Neon"] = 79.06, ["Neon|Ride"] = 61.41, ["Neon|Fly|Ride"] = 187.69, ["Mega"] = 1170.37, ["Mega|Ride"] = 859.69, ["Mega|Fly|Ride"] = 626.99}},
    ["rbxassetid://17174656536"] = {name = "Golden Tortoise Beetle", prices = {["default"] = 3.7, ["Ride"] = 22.32, ["Fly|Ride"] = 244.44, ["Neon"] = 52.45, ["Neon|Ride"] = 46.2, ["Neon|Fly|Ride"] = 154.74, ["Mega"] = 210, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 357}},
    ["rbxassetid://84310117840681"] = {name = "Super Saru", prices = {["default"] = 15.74, ["Ride"] = 38.03, ["Fly|Ride"] = 127.32, ["Neon"] = 125.42, ["Neon|Ride"] = 292.6, ["Neon|Fly|Ride"] = 313.5, ["Mega"] = 668.78, ["Mega|Ride"] = 472.5, ["Mega|Fly|Ride"] = 731.48}},
    ["rbxassetid://77177643028234"] = {name = "Phantom Dragon", prices = {["default"] = 216.57, ["Fly"] = 292.69, ["Ride"] = 185.69, ["Fly|Ride"] = 282.66, ["Neon"] = 728.1, ["Neon|Ride"] = 681.19, ["Neon|Fly|Ride"] = 677.25, ["Mega"] = 6562.5, ["Mega|Ride"] = 4179.82, ["Mega|Fly|Ride"] = 3341.77}},
    ["rbxassetid://6245080265"] = {name = "Metal Ox", prices = {["default"] = 2.1, ["Fly"] = 15.43, ["Ride"] = 13.12, ["Fly|Ride"] = 27.35, ["Neon"] = 17.26, ["Neon|Fly"] = 92.39, ["Neon|Ride"] = 24.62, ["Neon|Fly|Ride"] = 41.79, ["Mega"] = 157.5, ["Mega|Ride"] = 195.42, ["Mega|Fly|Ride"] = 157.49}},
    ["rbxassetid://3181728194"] = {name = "Unicorn", prices = {["default"] = 30.19, ["Fly"] = 76.53, ["Ride"] = 54.11, ["Fly|Ride"] = 82.67, ["Neon"] = 125.42, ["Neon|Fly"] = 150.94, ["Neon|Ride"] = 150.94, ["Neon|Fly|Ride"] = 204.74, ["Mega"] = 582.94, ["Mega|Ride"] = 468.55, ["Mega|Fly|Ride"] = 495.26}},
    ["rbxassetid://4708551322"] = {name = "Turtle", prices = {["default"] = 721.88, ["Fly"] = 787.5, ["Ride"] = 747.34, ["Fly|Ride"] = 727.13, ["Neon|Ride"] = 1951.99, ["Neon|Fly|Ride"] = 1509.38, ["Mega|Fly|Ride"] = 3934.88}},
    ["rbxassetid://5721844281"] = {name = "T-Rex", prices = {["default"] = 23.62, ["Fly"] = 69.29, ["Ride"] = 39.26, ["Fly|Ride"] = 76.11, ["Neon"] = 245.58, ["Neon|Fly"] = 461.89, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 187.69, ["Mega"] = 1575, ["Mega|Fly|Ride"] = 629.99}},
    ["rbxassetid://16127039676"] = {name = "Midnight Dragon", prices = {["default"] = 229.68, ["Fly"] = 349.02, ["Ride"] = 221.81, ["Fly|Ride"] = 303.82, ["Neon"] = 1393.98, ["Neon|Fly|Ride"] = 1030.32, ["Mega|Fly|Ride"] = 4149.51}},
    ["rbxassetid://7734925172"] = {name = "Halloween White Ghost Dragon", prices = {["default"] = 104.24, ["Fly"] = 139.08, ["Ride"] = 106.32, ["Fly|Ride"] = 149.47, ["Neon"] = 590.63, ["Neon|Fly"] = 635.35, ["Neon|Ride"] = 553.1, ["Neon|Fly|Ride"] = 543.37, ["Mega|Fly|Ride"] = 1730.06}},
    ["rbxassetid://18508016126"] = {name = "Bush Elephant", prices = {["default"] = 621.46, ["Ride"] = 602.44, ["Fly|Ride"] = 623.44, ["Neon|Fly|Ride"] = 2399.22, ["Mega|Fly|Ride"] = 9854.04}},
    ["rbxassetid://78218981883168"] = {name = "Coconut Friend", prices = {["default"] = 13.96, ["Ride"] = 44.1, ["Fly|Ride"] = 83.62, ["Neon"] = 86.1, ["Neon|Fly"] = 181.83, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 383.5, ["Mega|Ride"] = 463.32, ["Mega|Fly|Ride"] = 455.06}},
    ["rbxassetid://4184878050"] = {name = "Evil Unicorn", prices = {["default"] = 3693.38, ["Fly"] = 3919, ["Ride"] = 3936.19, ["Fly|Ride"] = 2992.5, ["Neon"] = 13897.87, ["Neon|Fly|Ride"] = 5643.75, ["Mega|Fly|Ride"] = 25058.25}},
    ["rbxassetid://103896000727935"] = {name = "Aestus", prices = {["default"] = 60.37, ["Fly"] = 98.24, ["Ride"] = 91.87, ["Fly|Ride"] = 150.94, ["Neon"] = 370.08, ["Neon|Fly"] = 415.7, ["Neon|Ride"] = 395, ["Neon|Fly|Ride"] = 400.32, ["Mega|Fly|Ride"] = 1671.94}},
    ["rbxassetid://9922229151"] = {name = "Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 15.69, ["Ride"] = 15.73, ["Fly|Ride"] = 43.61, ["Neon"] = 27.3, ["Neon|Fly"] = 44.63, ["Neon|Ride"] = 34.12, ["Neon|Fly|Ride"] = 79.43, ["Mega"] = 146.31, ["Mega|Fly"] = 452.82, ["Mega|Ride"] = 152.57, ["Mega|Fly|Ride"] = 200.92}},
    ["rbxassetid://82820245821381"] = {name = "Temple Friend", prices = {["default"] = 2.5, ["Ride"] = 23.61, ["Neon"] = 19.67, ["Neon|Ride"] = 59.05, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 345.27, ["Mega|Ride"] = 199.5, ["Mega|Fly|Ride"] = 331.41}},
    ["rbxassetid://6404812861"] = {name = "Diamond Ladybug", prices = {["default"] = 32.82, ["Fly"] = 65.63, ["Ride"] = 39.35, ["Fly|Ride"] = 41.82, ["Neon|Ride"] = 265.43, ["Neon|Fly|Ride"] = 240.19, ["Mega|Fly|Ride"] = 1295.76}},
    ["rbxassetid://107535752953647"] = {name = "Strawberry Tortle", prices = {["default"] = 780.6, ["Ride"] = 885.94, ["Fly|Ride"] = 917.44, ["Neon"] = 6269.72, ["Neon|Fly|Ride"] = 4007.4, ["Mega|Fly|Ride"] = 26472.8}},
    ["rbxassetid://95844539868957"] = {name = "Amethyst Penguin", prices = {["default"] = 4899.35, ["Ride"] = 4946.81, ["Fly|Ride"] = 4458.82}},
    ["rbxassetid://6240249282"] = {name = "Guardian Lion", prices = {["default"] = 16.53, ["Fly"] = 24.54, ["Ride"] = 22.3, ["Fly|Ride"] = 35.43, ["Neon"] = 452.12, ["Neon|Ride"] = 98.24, ["Neon|Fly|Ride"] = 102.38, ["Mega"] = 2507.9, ["Mega|Fly|Ride"] = 581.01}},
    ["rbxassetid://11496077150"] = {name = "Ice Moth Dragon", prices = {["default"] = 11.81, ["Fly"] = 31.49, ["Ride"] = 24.93, ["Fly|Ride"] = 70.03, ["Neon"] = 81.52, ["Neon|Fly"] = 209.01, ["Neon|Ride"] = 77.33, ["Neon|Fly|Ride"] = 136.5, ["Mega"] = 923.62, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 523.3}},
    ["rbxassetid://5862774166"] = {name = "Skele-Rex", prices = {["default"] = 38.89, ["Fly"] = 157.44, ["Ride"] = 45.91, ["Fly|Ride"] = 70.03, ["Neon"] = 420.09, ["Neon|Ride"] = 250.69, ["Neon|Fly|Ride"] = 291.84, ["Mega|Fly|Ride"] = 1132.74}},
    ["rbxassetid://11773429123"] = {name = "Nessie", prices = {["default"] = 196.88, ["Ride"] = 236.25, ["Fly|Ride"] = 291.89, ["Neon|Ride"] = 1048.69, ["Neon|Fly|Ride"] = 1095.12, ["Mega"] = 10449.52, ["Mega|Fly|Ride"] = 3655.32}},
    ["rbxassetid://121782270350526"] = {name = "Dark Choccybunny", prices = {["default"] = 3.7, ["Ride"] = 65.63, ["Fly|Ride"] = 105, ["Neon"] = 20.87, ["Neon|Fly"] = 70.95, ["Neon|Ride"] = 103.47, ["Neon|Fly|Ride"] = 154.74, ["Mega"] = 142.37, ["Mega|Ride"] = 194.25, ["Mega|Fly|Ride"] = 271.69}},
    ["rbxassetid://129591977577854"] = {name = "Ballet Swan", prices = {["default"] = 164.04, ["Fly"] = 209.01, ["Ride"] = 188.09, ["Fly|Ride"] = 282.19, ["Neon"] = 641.62, ["Neon|Ride"] = 704.37, ["Neon|Fly|Ride"] = 696.99, ["Mega"] = 3467.17, ["Mega|Fly|Ride"] = 2625}},
    ["rbxassetid://9669227320"] = {name = "Zodiac Minion Chick", prices = {["default"] = 2.1, ["Fly"] = 27.76, ["Ride"] = 14.44, ["Fly|Ride"] = 34.12, ["Neon"] = 14.36, ["Neon|Ride"] = 31.82, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 301.88, ["Mega|Ride"] = 437.07, ["Mega|Fly|Ride"] = 367.49}},
    ["rbxassetid://13462536955"] = {name = "Caelum Cervi", prices = {["default"] = 154.74, ["Fly"] = 269.61, ["Ride"] = 190.32, ["Fly|Ride"] = 221.55, ["Neon"] = 1540.35, ["Neon|Fly|Ride"] = 891.19, ["Mega"] = 10449.52, ["Mega|Fly|Ride"] = 3761.84}},
    ["rbxassetid://10137833794"] = {name = "Green-Chested Pheasant", prices = {["default"] = 8.69, ["Fly"] = 418, ["Ride"] = 25.47, ["Fly|Ride"] = 62.71, ["Neon"] = 123.32, ["Neon|Fly"] = 293.3, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 390.83, ["Mega"] = 547.34, ["Mega|Ride"] = 585.19, ["Mega|Fly|Ride"] = 480.69}},
    ["rbxassetid://16994954002"] = {name = "Brachiosaurus", prices = {["default"] = 2.1, ["Ride"] = 21, ["Fly|Ride"] = 62.71, ["Neon"] = 9.18, ["Neon|Fly"] = 43.32, ["Neon|Ride"] = 35.53, ["Neon|Fly|Ride"] = 103.59, ["Mega"] = 89.25, ["Mega|Fly"] = 418, ["Mega|Ride"] = 100.74, ["Mega|Fly|Ride"] = 471.85}},
    ["rbxassetid://121938982134212"] = {name = "Gecko Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.25, ["Mega"] = 22.05, ["Mega|Ride"] = 38.21, ["Mega|Fly|Ride"] = 165.13}},
    ["rbxassetid://17649624018"] = {name = "Kid Goat", prices = {["default"] = 2.1, ["Ride"] = 66.93, ["Fly|Ride"] = 140.04, ["Neon"] = 10.48, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 140.04, ["Mega"] = 52.97, ["Mega|Fly"] = 153958, ["Mega|Ride"] = 65.44, ["Mega|Fly|Ride"] = 193.4}},
    ["rbxassetid://4440867127"] = {name = "Chicken", prices = {["default"] = 51.66, ["Fly"] = 131.25, ["Ride"] = 82.74, ["Fly|Ride"] = 152.43, ["Neon"] = 249.38, ["Neon|Ride"] = 288.75, ["Neon|Fly|Ride"] = 354.03, ["Mega|Ride"] = 1311.19, ["Mega|Fly|Ride"] = 1086.75}},
    ["rbxassetid://5721844165"] = {name = "Tasmanian Tiger", prices = {["default"] = 2.1, ["Fly"] = 45.82, ["Ride"] = 18.38, ["Fly|Ride"] = 29.01, ["Neon"] = 6.25, ["Neon|Ride"] = 40.61, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 124.37, ["Mega|Ride"] = 136.2, ["Mega|Fly|Ride"] = 257.25}},
    ["rbxassetid://14146063876"] = {name = "Cockroach", prices = {["default"] = 8.49, ["Ride"] = 57.26, ["Neon"] = 36.74, ["Neon|Ride"] = 98.43, ["Mega"] = 393.75, ["Mega|Ride"] = 541.3, ["Mega|Fly|Ride"] = 641.62}},
    ["rbxassetid://135555287601448"] = {name = "Rubber Ducky", prices = {["default"] = 2.05, ["Neon"] = 2.59, ["Neon|Ride"] = 15.74, ["Neon|Fly|Ride"] = 237.22, ["Mega"] = 17.52, ["Mega|Ride"] = 56.67, ["Mega|Fly|Ride"] = 154.67}},
    ["rbxassetid://9664487060"] = {name = "Ant", prices = {["default"] = 2.05, ["Fly"] = 16.99, ["Ride"] = 20.9, ["Fly|Ride"] = 35.55, ["Neon"] = 2.1, ["Neon|Fly"] = 20.91, ["Neon|Ride"] = 12.07, ["Neon|Fly|Ride"] = 65.61, ["Mega"] = 15.72, ["Mega|Fly"] = 40.77, ["Mega|Ride"] = 23.63, ["Mega|Fly|Ride"] = 61.79}},
    ["rbxassetid://3293758505"] = {name = "Otter", prices = {["default"] = 2.1, ["Ride"] = 14.59, ["Fly|Ride"] = 31.65, ["Neon"] = 2.1, ["Neon|Fly"] = 39.35, ["Neon|Ride"] = 12.59, ["Neon|Fly|Ride"] = 41.89, ["Mega"] = 32.82, ["Mega|Ride"] = 27.71, ["Mega|Fly|Ride"] = 78.95}},
    ["rbxassetid://79698905581979"] = {name = "Ms. Muffet", prices = {["default"] = 2.05, ["Ride"] = 33.46, ["Neon"] = 2.1, ["Mega"] = 14.44, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 215.94}},
    ["rbxassetid://13620861015"] = {name = "Flying Fish", prices = {["default"] = 2.1, ["Fly"] = 31.37, ["Ride"] = 11.82, ["Fly|Ride"] = 104.51, ["Neon"] = 6.28, ["Neon|Ride"] = 91.97, ["Neon|Fly|Ride"] = 73.37, ["Mega"] = 219.4, ["Mega|Fly"] = 65.63, ["Mega|Ride"] = 56.86, ["Mega|Fly|Ride"] = 98.24}},
    ["rbxassetid://100439668574210"] = {name = "Jiggly Jerboa", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Fly|Ride"] = 140.63, ["Mega"] = 17.03, ["Mega|Ride"] = 70.88, ["Mega|Fly|Ride"] = 418}},
    ["rbxassetid://14815828879"] = {name = "Ghost", prices = {["default"] = 2.1, ["Fly"] = 28.22, ["Ride"] = 19.09, ["Fly|Ride"] = 48.49, ["Neon"] = 5.9, ["Neon|Fly"] = 37.95, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 35.44, ["Mega"] = 44.87, ["Mega|Fly"] = 95.6, ["Mega|Ride"] = 56.73, ["Mega|Fly|Ride"] = 98.36}},
    ["rbxassetid://140565380261180"] = {name = "Galapagos Sea Lion", prices = {["default"] = 2.05, ["Neon"] = 2.1, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 19.69, ["Mega"] = 16.79, ["Mega|Ride"] = 45.85, ["Mega|Fly|Ride"] = 111.82}},
    ["rbxassetid://14146188240"] = {name = "Bluebottle Fly", prices = {["default"] = 2.45, ["Fly|Ride"] = 279.01, ["Neon"] = 13.99, ["Mega"] = 118.13, ["Mega|Fly|Ride"] = 209.01}},
    ["rbxassetid://15930540035"] = {name = "Sandfish", prices = {["default"] = 2.71, ["Ride"] = 56.43, ["Neon"] = 30.49}},
    ["rbxassetid://74774507671765"] = {name = "Island Tarsier", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 35.44, ["Mega"] = 19.66, ["Mega|Ride"] = 154.74, ["Mega|Fly|Ride"] = 139.91}},
    ["rbxassetid://9678196095"] = {name = "Mouse", prices = {["default"] = 2.05, ["Fly"] = 30.05, ["Ride"] = 14.9, ["Fly|Ride"] = 38.68, ["Neon"] = 2.1, ["Neon|Fly"] = 33.46, ["Neon|Ride"] = 15.78, ["Neon|Fly|Ride"] = 36.31, ["Mega"] = 14.43, ["Mega|Ride"] = 20.89, ["Mega|Fly|Ride"] = 61.64}},
    ["rbxassetid://100695038890951"] = {name = "Basic Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13104111122"] = {name = "Piranha", prices = {["default"] = 3.93, ["Fly"] = 72.19, ["Ride"] = 218.19, ["Neon"] = 36.75, ["Mega"] = 249.76, ["Mega|Ride"] = 348.7}},
    ["rbxassetid://110856597065248"] = {name = "Bakeneko", prices = {["default"] = 2.1, ["Ride"] = 17.83, ["Fly|Ride"] = 39.38, ["Neon"] = 3.7, ["Neon|Ride"] = 29.4, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 25.44, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 85.31}},
    ["rbxassetid://128979941112615"] = {name = "Dirty Ducky", prices = {["default"] = 2.1, ["Ride"] = 70.03, ["Neon"] = 6.57, ["Neon|Fly|Ride"] = 140.04, ["Mega"] = 40.62, ["Mega|Ride"] = 233.63, ["Mega|Fly|Ride"] = 418}},
    ["rbxassetid://12479656052"] = {name = "Maleo Bird", prices = {["default"] = 2.1, ["Fly"] = 656.25, ["Ride"] = 32.79, ["Fly|Ride"] = 190.19, ["Neon"] = 8.91, ["Neon|Fly"] = 91.24, ["Neon|Ride"] = 41.82, ["Neon|Fly|Ride"] = 269.61, ["Mega"] = 56.44, ["Mega|Ride"] = 77.44, ["Mega|Fly|Ride"] = 280.26}},
    ["rbxassetid://3200646599"] = {name = "Cat", prices = {["default"] = 2.05, ["Fly"] = 12.38, ["Ride"] = 12.63, ["Fly|Ride"] = 20.57, ["Neon"] = 2.1, ["Neon|Fly"] = 14.32, ["Neon|Ride"] = 11.73, ["Neon|Fly|Ride"] = 29.8, ["Mega"] = 15.9, ["Mega|Ride"] = 18.38, ["Mega|Fly|Ride"] = 36.86}},
    ["rbxassetid://12479810452"] = {name = "Bali Starling", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 19.65, ["Fly|Ride"] = 40.69, ["Neon"] = 15.68, ["Neon|Ride"] = 106.04, ["Neon|Fly|Ride"] = 62.71, ["Mega"] = 78.38, ["Mega|Ride"] = 164.07, ["Mega|Fly|Ride"] = 200.45}},
    ["rbxassetid://9982819219"] = {name = "Dugong", prices = {["default"] = 2.1, ["Fly"] = 112.88, ["Neon"] = 22.4, ["Neon|Ride"] = 89.88, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 270.67, ["Mega|Ride"] = 226.21, ["Mega|Fly|Ride"] = 332.31}},
    ["rbxassetid://3181727229"] = {name = "Buffalo", prices = {["default"] = 2.05, ["Fly"] = 14.26, ["Ride"] = 13.12, ["Fly|Ride"] = 29.54, ["Neon"] = 3.29, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 13.75, ["Neon|Fly|Ride"] = 29.48, ["Mega"] = 15.89, ["Mega|Fly"] = 156.19, ["Mega|Ride"] = 41.48, ["Mega|Fly|Ride"] = 108.54}},
    ["rbxassetid://99694153348188"] = {name = "Urchin", prices = {["default"] = 4.64, ["Ride"] = 15.28, ["Neon"] = 3.94, ["Neon|Fly"] = 77.34, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 105, ["Mega"] = 54.64, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 308.27}},
    ["rbxassetid://84089584046947"] = {name = "Blue Butterfly", prices = {["default"] = 2.1, ["Ride"] = 28.23, ["Fly|Ride"] = 131.25, ["Neon"] = 3.87, ["Neon|Ride"] = 81.52, ["Neon|Fly|Ride"] = 308.01, ["Mega"] = 20.71, ["Mega|Ride"] = 154.74, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://124485808787576"] = {name = "Tegu", prices = {["default"] = 2.05, ["Fly"] = 26.25, ["Ride"] = 31.18, ["Neon"] = 2.1, ["Neon|Fly"] = 40.69, ["Neon|Ride"] = 35.41, ["Neon|Fly|Ride"] = 35.15, ["Mega"] = 13.12, ["Mega|Ride"] = 50.82, ["Mega|Fly|Ride"] = 187.78}},
    ["rbxassetid://8938703774"] = {name = "Bullfrog", prices = {["default"] = 2.1, ["Ride"] = 15.75, ["Fly|Ride"] = 77.33, ["Neon"] = 8.39, ["Neon|Fly"] = 41.82, ["Neon|Ride"] = 17.22, ["Neon|Fly|Ride"] = 110.79, ["Mega"] = 90.57, ["Mega|Ride"] = 59.06, ["Mega|Fly|Ride"] = 494.22}},
    ["rbxassetid://102746202827395"] = {name = "Hopbop", prices = {["default"] = 2.1, ["Neon"] = 10.5, ["Neon|Ride"] = 45.94, ["Mega"] = 65.63, ["Mega|Ride"] = 109.97, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://6498255997"] = {name = "Stingray", prices = {["default"] = 2.05, ["Fly"] = 28.23, ["Ride"] = 11.59, ["Fly|Ride"] = 32.82, ["Neon"] = 4.52, ["Neon|Fly"] = 70.03, ["Neon|Ride"] = 16.67, ["Neon|Fly|Ride"] = 55.08, ["Mega"] = 49.39, ["Mega|Ride"] = 110.78, ["Mega|Fly|Ride"] = 157.49}},
    ["rbxassetid://13104106555"] = {name = "Mosquito", prices = {["default"] = 6.08, ["Ride"] = 82.62, ["Neon"] = 46.71, ["Mega"] = 296.63, ["Mega|Ride"] = 696.94, ["Mega|Fly|Ride"] = 770.19}},
    ["rbxassetid://5721843483"] = {name = "Ground Sloth", prices = {["default"] = 2.05, ["Fly"] = 19.87, ["Ride"] = 14.43, ["Fly|Ride"] = 55.13, ["Neon"] = 9.11, ["Neon|Fly"] = 81.52, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 150.22, ["Mega|Ride"] = 92.39, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://4506925908"] = {name = "Robin", prices = {["default"] = 2.39, ["Fly"] = 16.73, ["Ride"] = 19.69, ["Fly|Ride"] = 32.8, ["Neon"] = 9.11, ["Neon|Fly"] = 56.17, ["Neon|Ride"] = 48.57, ["Neon|Fly|Ride"] = 89.32, ["Mega"] = 120.31, ["Mega|Ride"] = 150.93, ["Mega|Fly|Ride"] = 194.5}},
    ["rbxassetid://10382786163"] = {name = "Sado Mole", prices = {["default"] = 4.19, ["Fly"] = 79.47, ["Neon"] = 50.17, ["Neon|Fly"] = 181.83}},
    ["rbxassetid://14471275373"] = {name = "Ash Zebra", prices = {["default"] = 10.48, ["Ride"] = 52.26, ["Neon|Ride"] = 140.04, ["Mega"] = 631.17, ["Mega|Ride"] = 976, ["Mega|Fly|Ride"] = 794.07}},
    ["rbxassetid://15923574361"] = {name = "Armadillo", prices = {["default"] = 2.1, ["Ride"] = 24.61, ["Fly|Ride"] = 34.8, ["Neon"] = 138.03, ["Mega"] = 308.27, ["Mega|Ride"] = 558.02}},
    ["rbxassetid://15921927876"] = {name = "Coyote", prices = {["default"] = 6.57, ["Ride"] = 74.21, ["Fly|Ride"] = 131.25, ["Neon"] = 47.61, ["Neon|Ride"] = 163.97, ["Mega"] = 418, ["Mega|Ride"] = 268.42, ["Mega|Fly|Ride"] = 404.41}},
    ["rbxassetid://74353184935672"] = {name = "Sheepdog Ducky", prices = {["default"] = 2.05, ["Neon"] = 2.1, ["Neon|Ride"] = 34.38, ["Mega"] = 15.74, ["Mega|Fly"] = 140.04, ["Mega|Fly|Ride"] = 148.32}},
    ["rbxassetid://4748889845"] = {name = "Easter 2020 Egg", prices = {["default"] = 52.5}},
    ["rbxassetid://4752655872"] = {name = "Chick", prices = {["default"] = 5.24, ["Fly"] = 21.17, ["Ride"] = 22.31, ["Fly|Ride"] = 51.17, ["Neon"] = 19.69, ["Neon|Fly"] = 223.13, ["Neon|Ride"] = 25.72, ["Neon|Fly|Ride"] = 48.72, ["Mega|Ride"] = 275.63, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://17174085645"] = {name = "Garden Snake", prices = {["default"] = 2.05, ["Fly"] = 20.91, ["Ride"] = 16.53, ["Neon"] = 3.82, ["Neon|Ride"] = 39.26, ["Neon|Fly|Ride"] = 154.74, ["Mega"] = 23.62, ["Mega|Ride"] = 68.25, ["Mega|Fly|Ride"] = 123.56}},
    ["rbxassetid://17661844380"] = {name = "Show Pony", prices = {["default"] = 2.05, ["Ride"] = 86.88, ["Fly|Ride"] = 23.61, ["Neon"] = 5.25, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 24.92, ["Mega|Ride"] = 59.01, ["Mega|Fly|Ride"] = 116.82}},
    ["rbxassetid://8077196440"] = {name = "Walrus", prices = {["default"] = 2.41, ["Fly"] = 45.94, ["Ride"] = 17.48, ["Neon"] = 10.5, ["Neon|Ride"] = 19.95, ["Neon|Fly|Ride"] = 87.28, ["Mega"] = 140.03, ["Mega|Fly|Ride"] = 308.32}},
    ["rbxassetid://13104118499"] = {name = "Liger", prices = {["default"] = 3.52, ["Ride"] = 22.56, ["Neon|Fly|Ride"] = 171.77, ["Mega"] = 313.69}},
    ["rbxassetid://120937667166493"] = {name = "Aye Aye", prices = {["default"] = 2.05, ["Neon"] = 2.1, ["Neon|Ride"] = 18.84, ["Mega"] = 14.43, ["Mega|Fly"] = 118.13, ["Mega|Ride"] = 44.62, ["Mega|Fly|Ride"] = 161.44}},
    ["rbxassetid://3199974297"] = {name = "Cracked Egg", prices = {["default"] = 2.05}},
    ["rbxassetid://15348350458"] = {name = "Beluga Whale", prices = {["default"] = 2.1, ["Ride"] = 18.8, ["Fly|Ride"] = 278654.01, ["Neon"] = 2.57, ["Neon|Fly"] = 29.29, ["Neon|Ride"] = 18.36, ["Neon|Fly|Ride"] = 65.84, ["Mega"] = 35.41, ["Mega|Fly"] = 83.62, ["Mega|Ride"] = 57.75, ["Mega|Fly|Ride"] = 92.64}},
    ["rbxassetid://7126719464"] = {name = "Wolpertinger", prices = {["default"] = 2.05, ["Fly"] = 28.25, ["Ride"] = 17.07, ["Fly|Ride"] = 42, ["Neon"] = 2.63, ["Neon|Fly"] = 102.42, ["Neon|Ride"] = 18.36, ["Neon|Fly|Ride"] = 34.61, ["Mega"] = 140.04, ["Mega|Ride"] = 41.18, ["Mega|Fly|Ride"] = 133.44}},
    ["rbxassetid://125112456358906"] = {name = "Frankenfeline", prices = {["default"] = 2.05, ["Ride"] = 279.01, ["Neon"] = 2.1, ["Neon|Ride"] = 19.59, ["Neon|Fly|Ride"] = 67.87, ["Mega"] = 17.71, ["Mega|Fly"] = 81.52, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 111.57}},
    ["rbxassetid://80556114592490"] = {name = "Japanese Snow Fairy", prices = {["default"] = 2.1, ["Neon"] = 2.61, ["Neon|Ride"] = 32.41, ["Neon|Fly|Ride"] = 120.18, ["Mega"] = 19.79, ["Mega|Fly"] = 105, ["Mega|Ride"] = 41.82, ["Mega|Fly|Ride"] = 158.74}},
    ["rbxassetid://124671555129102"] = {name = "Ratatoskr", prices = {["default"] = 2.1, ["Fly"] = 53.27, ["Ride"] = 19.58, ["Neon"] = 2.1, ["Neon|Fly"] = 45.93, ["Neon|Ride"] = 25.09, ["Neon|Fly|Ride"] = 51.19, ["Mega"] = 16.94, ["Mega|Ride"] = 36.81, ["Mega|Fly|Ride"] = 91.88}},
    ["rbxassetid://116184296449988"] = {name = "Pinkypillar", prices = {["default"] = 2.1, ["Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Ride"] = 70.88, ["Mega"] = 14.44, ["Mega|Ride"] = 205.33}},
    ["rbxassetid://74353532164157"] = {name = "Red Panda Ducky", prices = {["default"] = 2.1, ["Neon"] = 3.94, ["Neon|Fly"] = 70.03, ["Neon|Ride"] = 77.38, ["Neon|Fly|Ride"] = 420, ["Mega"] = 20.96, ["Mega|Ride"] = 262.5}},
    ["rbxassetid://4708551264"] = {name = "Bandicoot", prices = {["default"] = 2.05, ["Fly"] = 27.44, ["Ride"] = 13.48, ["Fly|Ride"] = 52.5, ["Neon"] = 3.66, ["Neon|Ride"] = 25.09, ["Neon|Fly|Ride"] = 74.79, ["Mega"] = 59.92, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 98.43}},
    ["rbxassetid://12480314681"] = {name = "Malaysian Tapir", prices = {["default"] = 12.01, ["Ride"] = 59.07, ["Neon"] = 77.38, ["Neon|Ride"] = 78.68, ["Mega"] = 412.77, ["Mega|Ride"] = 479.73, ["Mega|Fly|Ride"] = 683.42}},
    ["rbxassetid://17482380743"] = {name = "Classic Teapot", prices = {["default"] = 2.05, ["Ride"] = 39.38, ["Fly|Ride"] = 170.63, ["Neon"] = 94.48, ["Neon|Ride"] = 140.04, ["Neon|Fly|Ride"] = 110.25, ["Mega"] = 418, ["Mega|Ride"] = 343.23, ["Mega|Fly|Ride"] = 626.99}},
    ["rbxassetid://14146142724"] = {name = "Mongoose", prices = {["default"] = 3.68, ["Ride"] = 41.82, ["Fly|Ride"] = 344.02, ["Neon"] = 10.19, ["Neon|Ride"] = 83.97, ["Mega"] = 223.62, ["Mega|Fly|Ride"] = 523.59}},
    ["rbxassetid://3181727351"] = {name = "Dog", prices = {["default"] = 2.05, ["Fly"] = 12.84, ["Ride"] = 11.43, ["Fly|Ride"] = 32.82, ["Neon"] = 2.05, ["Neon|Fly"] = 13.13, ["Neon|Ride"] = 10.47, ["Neon|Fly|Ride"] = 25.23, ["Mega"] = 26.25, ["Mega|Fly"] = 27.57, ["Mega|Ride"] = 19.03, ["Mega|Fly|Ride"] = 45.94}},
    ["rbxassetid://14267322852"] = {name = "Angelfish", prices = {["default"] = 2.59, ["Ride"] = 55.13, ["Neon"] = 10.34, ["Neon|Fly"] = 140.04, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 68.25, ["Mega|Ride"] = 154.74, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://110130591707207"] = {name = "California Condor", prices = {["default"] = 2.1, ["Fly"] = 23, ["Ride"] = 31.5, ["Neon"] = 2.1, ["Neon|Fly"] = 31.19, ["Neon|Ride"] = 31.37, ["Neon|Fly|Ride"] = 79.04, ["Mega"] = 13.12, ["Mega|Fly"] = 32.81, ["Mega|Ride"] = 35.43, ["Mega|Fly|Ride"] = 207.2}},
    ["rbxassetid://123567499475377"] = {name = "Forest Sprite", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Neon|Fly"] = 60.9, ["Mega"] = 13.99, ["Mega|Ride"] = 79.43, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://8663441035"] = {name = "Lunar White Tiger", prices = {["default"] = 2.05, ["Fly"] = 78.75, ["Ride"] = 15.89, ["Fly|Ride"] = 52.5, ["Neon"] = 8.61, ["Neon|Fly"] = 77.38, ["Neon|Ride"] = 32.4, ["Neon|Fly|Ride"] = 55.13, ["Mega"] = 116.6, ["Mega|Ride"] = 228.85, ["Mega|Fly|Ride"] = 191.45}},
    ["rbxassetid://16000498338"] = {name = "Groundhog", prices = {["default"] = 199.4, ["Ride"] = 269.61, ["Fly|Ride"] = 326.82, ["Neon"] = 1355.61, ["Neon|Ride"] = 1050, ["Neon|Fly|Ride"] = 958.13, ["Mega"] = 8359.63, ["Mega|Fly|Ride"] = 3600.92}},
    ["rbxassetid://73268582142443"] = {name = "Kelp Raider", prices = {["default"] = 2.1, ["Ride"] = 20.91, ["Fly|Ride"] = 52.5, ["Neon"] = 9.9, ["Neon|Ride"] = 68.92, ["Mega"] = 69.29, ["Mega|Fly|Ride"] = 418}},
    ["rbxassetid://16369178617"] = {name = "Ornate Horned Frog", prices = {["default"] = 6.5, ["Fly"] = 103.68, ["Ride"] = 24.1, ["Fly|Ride"] = 167.22, ["Neon"] = 40.05, ["Neon|Ride"] = 156.91, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 525, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://6245080170"] = {name = "Lunar Ox", prices = {["default"] = 2.1, ["Fly"] = 21.15, ["Ride"] = 15.67, ["Fly|Ride"] = 27.57, ["Neon"] = 3.94, ["Neon|Fly"] = 43.32, ["Neon|Ride"] = 23, ["Neon|Fly|Ride"] = 43.32, ["Mega"] = 48.56, ["Mega|Ride"] = 51.19, ["Mega|Fly|Ride"] = 123.32}},
    ["rbxassetid://92652981666929"] = {name = "Starmite", prices = {["default"] = 2.1, ["Ride"] = 24.14, ["Fly|Ride"] = 121.23, ["Neon"] = 6.09, ["Neon|Fly"] = 41.82, ["Neon|Ride"] = 103.63, ["Mega"] = 90.92, ["Mega|Ride"] = 135.85}},
    ["rbxassetid://9482496753"] = {name = "King Penguin", prices = {["default"] = 2.63, ["Fly"] = 31.84, ["Ride"] = 15.72, ["Fly|Ride"] = 26.02, ["Neon"] = 23.61, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 51.19, ["Mega"] = 160.13, ["Mega|Ride"] = 170.89, ["Mega|Fly|Ride"] = 308.32}},
    ["rbxassetid://10489161125"] = {name = "Tanuki", prices = {["default"] = 3.81, ["Ride"] = 39.6, ["Fly|Ride"] = 39.38, ["Neon"] = 23.87, ["Neon|Ride"] = 94.5, ["Neon|Fly|Ride"] = 620.71, ["Mega"] = 217.35, ["Mega|Ride"] = 290.51, ["Mega|Fly|Ride"] = 507.29}},
    ["rbxassetid://7126720060"] = {name = "Wyvern", prices = {["default"] = 2.1, ["Fly"] = 17.04, ["Ride"] = 12.73, ["Fly|Ride"] = 26.24, ["Neon"] = 18.72, ["Neon|Fly"] = 70.32, ["Neon|Ride"] = 27.28, ["Neon|Fly|Ride"] = 44.6, ["Mega|Fly"] = 384.57, ["Mega|Ride"] = 398.69, ["Mega|Fly|Ride"] = 301.88}},
    ["rbxassetid://4506925800"] = {name = "Swan", prices = {["default"] = 52.64, ["Ride"] = 92.58, ["Fly|Ride"] = 160.94, ["Neon"] = 387.63, ["Neon|Fly"] = 394.41, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 420, ["Mega|Ride"] = 1968.75, ["Mega|Fly|Ride"] = 1044.75}},
    ["rbxassetid://13621428133"] = {name = "Tortuga de la Isla", prices = {["default"] = 208.68, ["Fly"] = 313.5, ["Ride"] = 228.38, ["Fly|Ride"] = 281.71, ["Neon|Ride"] = 2612.38, ["Neon|Fly|Ride"] = 801.14, ["Mega"] = 10449.52, ["Mega|Fly|Ride"] = 3780}},
    ["rbxassetid://6684832189"] = {name = "Lamb", prices = {["default"] = 57.7, ["Fly"] = 103.68, ["Ride"] = 65.63, ["Fly|Ride"] = 115.5, ["Neon"] = 215.94, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 318.94, ["Mega|Fly|Ride"] = 1022.44}},
    ["rbxassetid://122365328950491"] = {name = "Blossom Snake", prices = {["default"] = 5.25, ["Ride"] = 77.33, ["Neon"] = 18.11, ["Neon|Ride"] = 60.62, ["Neon|Fly|Ride"] = 154.74, ["Mega"] = 237.22, ["Mega|Ride"] = 225.67, ["Mega|Fly|Ride"] = 369.93}},
    ["rbxassetid://14360919997"] = {name = "Toasty Red Panda", prices = {["default"] = 10.49, ["Ride"] = 27.57, ["Fly|Ride"] = 62.36, ["Neon"] = 78.75, ["Neon|Ride"] = 91.87, ["Neon|Fly|Ride"] = 140.04, ["Mega"] = 416.95, ["Mega|Ride"] = 336, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://3181727278"] = {name = "Rabbit", prices = {["default"] = 2.1, ["Fly"] = 31.5, ["Ride"] = 19.69, ["Fly|Ride"] = 52.5, ["Neon"] = 5.94, ["Neon|Fly"] = 129.93, ["Neon|Ride"] = 19.67, ["Neon|Fly|Ride"] = 65.58, ["Mega"] = 33.49, ["Mega|Fly"] = 65.63, ["Mega|Ride"] = 65.62, ["Mega|Fly|Ride"] = 97.69}},
    ["rbxassetid://14782579567"] = {name = "Nightmare Owl", prices = {["default"] = 5.24, ["Fly"] = 65.63, ["Ride"] = 24.94, ["Fly|Ride"] = 49.51, ["Neon"] = 18.17, ["Neon|Ride"] = 81.52, ["Neon|Fly|Ride"] = 138.58, ["Mega"] = 385.67, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://6498256342"] = {name = "Narwhal", prices = {["default"] = 2.05, ["Fly"] = 12.99, ["Ride"] = 15.27, ["Fly|Ride"] = 43.62, ["Neon"] = 10.48, ["Neon|Fly"] = 145.69, ["Neon|Ride"] = 22.97, ["Neon|Fly|Ride"] = 69.57, ["Mega"] = 131.24, ["Mega|Ride"] = 140.44, ["Mega|Fly|Ride"] = 308.31}},
    ["rbxassetid://9227407648"] = {name = "Ibex", prices = {["default"] = 3.13, ["Ride"] = 26.5, ["Fly|Ride"] = 328.13, ["Neon"] = 22.51, ["Neon|Ride"] = 56.44, ["Mega"] = 179.81, ["Mega|Ride"] = 141.52, ["Mega|Fly|Ride"] = 697.01}},
    ["rbxassetid://16440727263"] = {name = "Mahi Mahi", prices = {["default"] = 2.05, ["Fly"] = 13.13, ["Neon"] = 2.1, ["Neon|Ride"] = 15.37, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 15.74, ["Mega|Ride"] = 41.82, ["Mega|Fly|Ride"] = 164.06}},
    ["rbxassetid://10318106327"] = {name = "Yellow Butterfly", prices = {["default"] = 2.1, ["Fly"] = 55.4, ["Ride"] = 20.2, ["Fly|Ride"] = 41.82, ["Neon"] = 8.37, ["Neon|Fly"] = 70.03, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 82.57, ["Mega"] = 140.04, ["Mega|Ride"] = 104.51, ["Mega|Fly|Ride"] = 192.29}},
    ["rbxassetid://13894169749"] = {name = "Black Kite", prices = {["default"] = 2.63, ["Fly"] = 36.58, ["Ride"] = 20.9, ["Fly|Ride"] = 35.83, ["Neon"] = 62.31, ["Neon|Ride"] = 56.45, ["Neon|Fly|Ride"] = 98.24, ["Mega"] = 140.04, ["Mega|Fly|Ride"] = 143.98}},
    ["rbxassetid://4506925595"] = {name = "Polar Bear", prices = {["default"] = 114.08, ["Fly"] = 243.7, ["Ride"] = 146.99, ["Fly|Ride"] = 190.55, ["Neon"] = 577.35, ["Neon|Ride"] = 472.5, ["Neon|Fly|Ride"] = 459.38, ["Mega|Fly|Ride"] = 1837.5}},
    ["rbxassetid://14639006189"] = {name = "Canada Goose", prices = {["default"] = 7.44, ["Ride"] = 240.91, ["Fly|Ride"] = 111.82, ["Neon"] = 55.13, ["Neon|Ride"] = 123.56, ["Neon|Fly|Ride"] = 195.42, ["Mega"] = 390.83, ["Mega|Ride"] = 418, ["Mega|Fly|Ride"] = 345.9}},
    ["rbxassetid://5721844402"] = {name = "Triceratops", prices = {["default"] = 2.1, ["Fly"] = 18.5, ["Ride"] = 17.28, ["Fly|Ride"] = 39.48, ["Neon"] = 18.38, ["Neon|Ride"] = 23.78, ["Neon|Fly|Ride"] = 140.04, ["Mega"] = 240, ["Mega|Ride"] = 199.5, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://83805820117149"] = {name = "Golden Jaguar", prices = {["default"] = 15.73, ["Ride"] = 49.13, ["Fly|Ride"] = 156.33, ["Neon"] = 86.61, ["Neon|Ride"] = 59.62, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 542.72, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 489.46}},
    ["rbxassetid://13936754497"] = {name = "Pinocchio", prices = {["default"] = 3.23}},
    ["rbxassetid://17059776562"] = {name = "Ankylosaurus", prices = {["default"] = 2.1, ["Ride"] = 31.18, ["Neon"] = 15.74, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 626.99, ["Mega"] = 288.75, ["Mega|Ride"] = 404.41, ["Mega|Fly|Ride"] = 1253.97}},
    ["rbxassetid://3181727813"] = {name = "Horse", prices = {["default"] = 18.41, ["Fly"] = 39.37, ["Ride"] = 32.4, ["Fly|Ride"] = 52.5, ["Neon|Fly"] = 101818.18, ["Neon|Ride"] = 103.47, ["Neon|Fly|Ride"] = 125.41, ["Mega"] = 2089.91, ["Mega|Fly|Ride"] = 697.01}},
    ["rbxassetid://101098195340953"] = {name = "Mexican Wolf", prices = {["default"] = 2.05, ["Ride"] = 33.5, ["Neon"] = 3.93, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 209.01, ["Mega"] = 27.81, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 209.77}},
    ["rbxassetid://13894408663"] = {name = "Seagull", prices = {["default"] = 3.92, ["Fly"] = 17.03, ["Ride"] = 28.22, ["Neon"] = 15.74, ["Neon|Ride"] = 230.95, ["Mega"] = 237.22, ["Mega|Fly"] = 385.67, ["Mega|Ride"] = 170.9, ["Mega|Fly|Ride"] = 309.75}},
    ["rbxassetid://6998403532"] = {name = "Sasquatch", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 15.75, ["Fly|Ride"] = 36.18, ["Neon"] = 10.48, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 70.3, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 170.62}},
    ["rbxassetid://108348392849720"] = {name = "Water Opossum", prices = {["default"] = 2.1, ["Ride"] = 65.63, ["Neon"] = 2.61, ["Neon|Ride"] = 27.71, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 15.75, ["Mega|Ride"] = 62.69, ["Mega|Fly|Ride"] = 108.68}},
    ["rbxassetid://11758575705"] = {name = "Moon Rabbit", prices = {["default"] = 30.24, ["Fly"] = 154.74, ["Ride"] = 44.96, ["Neon"] = 150.41, ["Neon|Ride"] = 210, ["Mega"] = 721.88, ["Mega|Ride"] = 803.97, ["Mega|Fly|Ride"] = 761.25}},
    ["rbxassetid://15922874831"] = {name = "Roadrunner", prices = {["default"] = 2.1, ["Ride"] = 48.07, ["Fly|Ride"] = 209.99, ["Neon"] = 44.86, ["Neon|Ride"] = 78.39, ["Mega"] = 229.8, ["Mega|Ride"] = 524.99, ["Mega|Fly|Ride"] = 976}},
    ["rbxassetid://6060988175"] = {name = "Snowman", prices = {["default"] = 9.9, ["Fly"] = 75, ["Ride"] = 28.88, ["Fly|Ride"] = 99.83, ["Neon"] = 49.33, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 49.56, ["Neon|Fly|Ride"] = 129.83, ["Mega"] = 406.88, ["Mega|Ride"] = 248.07, ["Mega|Fly|Ride"] = 361.59}},
    ["rbxassetid://12720029414"] = {name = "Wood Pigeon", prices = {["default"] = 65.16, ["Fly"] = 42, ["Ride"] = 99.75, ["Fly|Ride"] = 262.44, ["Neon"] = 558.02, ["Neon|Ride"] = 415.91, ["Neon|Fly|Ride"] = 443.42, ["Mega|Ride"] = 1783.76, ["Mega|Fly|Ride"] = 1811.96}},
    ["rbxassetid://136340738568203"] = {name = "Mr Whiskerpips", prices = {["default"] = 24.55, ["Fly"] = 91.88, ["Ride"] = 45.99, ["Fly|Ride"] = 247.09, ["Neon"] = 93.06, ["Neon|Ride"] = 93.09, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 369.93, ["Mega|Ride"] = 275.89, ["Mega|Fly|Ride"] = 320.25}},
    ["rbxassetid://127204329704553"] = {name = "German Shepherd", prices = {["default"] = 69.49, ["Ride"] = 65.63, ["Fly|Ride"] = 184.77, ["Neon"] = 208.79, ["Neon|Ride"] = 261.19, ["Neon|Fly|Ride"] = 267.02, ["Mega"] = 761.25, ["Mega|Ride"] = 839.97, ["Mega|Fly|Ride"] = 865.39}},
    ["rbxassetid://99868640713300"] = {name = "Puptune", prices = {["default"] = 23.05, ["Fly"] = 196.88, ["Ride"] = 56.44, ["Fly|Ride"] = 140.03, ["Neon"] = 78.78, ["Neon|Fly"] = 249.38, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 209.77, ["Mega"] = 341.45, ["Mega|Ride"] = 304.21, ["Mega|Fly|Ride"] = 349.02}},
    ["rbxassetid://9993276067"] = {name = "2022 Uplift Butterfly", prices = {["default"] = 3.35, ["Fly"] = 28.23, ["Ride"] = 23, ["Fly|Ride"] = 65.63, ["Neon"] = 22.31, ["Neon|Ride"] = 265.43, ["Neon|Fly|Ride"] = 554.27, ["Mega"] = 288.75, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://136574776317301"] = {name = "Sweetheart Rat", prices = {["default"] = 11.43, ["Fly"] = 72.19, ["Ride"] = 125, ["Fly|Ride"] = 83.62, ["Neon"] = 72.19, ["Neon|Fly"] = 115.48, ["Neon|Ride"] = 102.52, ["Neon|Fly|Ride"] = 525, ["Mega"] = 275.63, ["Mega|Ride"] = 272.08, ["Mega|Fly|Ride"] = 511.87}},
    ["rbxassetid://17649489402"] = {name = "Cow Calf", prices = {["default"] = 9.17, ["Ride"] = 25.88, ["Fly|Ride"] = 78.75, ["Neon"] = 60.62, ["Neon|Ride"] = 83.62, ["Mega"] = 416.59, ["Mega|Ride"] = 301.43, ["Mega|Fly|Ride"] = 427.25}},
    ["rbxassetid://77869404304609"] = {name = "Budgie Witch", prices = {["default"] = 2.05, ["Neon"] = 2.1, ["Neon|Ride"] = 32.8, ["Neon|Fly|Ride"] = 111.57, ["Mega"] = 18.36, ["Mega|Fly"] = 125.41, ["Mega|Ride"] = 83.62, ["Mega|Fly|Ride"] = 163.91}},
    ["rbxassetid://111676861947081"] = {name = "The Black Dog", prices = {["default"] = 2.1, ["Ride"] = 27.18, ["Neon"] = 9.16, ["Neon|Fly"] = 125.41, ["Neon|Ride"] = 83.83, ["Mega"] = 117.84, ["Mega|Ride"] = 110.25, ["Mega|Fly|Ride"] = 279.01}},
    ["rbxassetid://13104122472"] = {name = "Borhyaena Gigantica", prices = {["default"] = 2.1, ["Neon"] = 22.32, ["Neon|Ride"] = 98.44, ["Mega"] = 336, ["Mega|Ride"] = 390.83}},
    ["rbxassetid://105232492496005"] = {name = "Firefighter Gibbon", prices = {["default"] = 3.68, ["Ride"] = 17.33, ["Fly|Ride"] = 115.48, ["Neon"] = 17.93, ["Neon|Ride"] = 83.62, ["Neon|Fly|Ride"] = 277.97, ["Mega"] = 71.8, ["Mega|Ride"] = 104.51, ["Mega|Fly|Ride"] = 262.31}},
    ["rbxassetid://3409443514"] = {name = "Elephant", prices = {["default"] = 438.37, ["Fly"] = 585.44, ["Ride"] = 497.44, ["Fly|Ride"] = 531.57, ["Neon|Ride"] = 1679.11, ["Neon|Fly|Ride"] = 1388.26, ["Mega|Fly|Ride"] = 5878.95}},
    ["rbxassetid://10137833682"] = {name = "Brown-Chested Pheasant", prices = {["default"] = 6.28, ["Fly"] = 56.26, ["Ride"] = 24.94, ["Fly|Ride"] = 71.6, ["Neon"] = 37.64, ["Neon|Ride"] = 83.62, ["Neon|Fly|Ride"] = 123.56, ["Mega"] = 297.92, ["Mega|Ride"] = 279.01}},
    ["rbxassetid://12490691849"] = {name = "Gecko", prices = {["default"] = 9.14, ["Fly"] = 31.49, ["Ride"] = 40.69, ["Fly|Ride"] = 83.62, ["Neon"] = 75.66, ["Neon|Fly"] = 315, ["Neon|Ride"] = 415.7, ["Neon|Fly|Ride"] = 108.94, ["Mega"] = 304.1, ["Mega|Ride"] = 558.02, ["Mega|Fly|Ride"] = 383.74}},
    ["rbxassetid://9913459163"] = {name = "Trapdoor Snail", prices = {["default"] = 2.1, ["Fly"] = 91.88, ["Ride"] = 18.8, ["Fly|Ride"] = 313.5, ["Neon|Ride"] = 86.52, ["Mega|Ride"] = 354.38, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://124413732651376"] = {name = "Gumball Caterpillar", prices = {["default"] = 2.1, ["Fly"] = 100.33, ["Ride"] = 23.6, ["Neon"] = 7.01, ["Neon|Fly"] = 70.03, ["Neon|Ride"] = 28.22, ["Neon|Fly|Ride"] = 116.79, ["Mega"] = 56.21, ["Mega|Fly"] = 219.47, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 175.34}},
    ["rbxassetid://96107383056013"] = {name = "Gummy Guana", prices = {["default"] = 2.1, ["Ride"] = 65.08, ["Neon"] = 2.63, ["Neon|Ride"] = 15.9, ["Neon|Fly|Ride"] = 115.48, ["Mega"] = 18.4, ["Mega|Ride"] = 59.57, ["Mega|Fly|Ride"] = 185.73}},
    ["rbxassetid://3261465951"] = {name = "Blue Egg", prices = {["default"] = 1312.5}},
    ["rbxassetid://11245006051"] = {name = "Therapy Dog", prices = {["default"] = 7.02, ["Fly"] = 65.63, ["Ride"] = 38.48, ["Fly|Ride"] = 323.64, ["Neon"] = 56.45, ["Neon|Fly"] = 140.04, ["Neon|Ride"] = 78.73, ["Neon|Fly|Ride"] = 145.69, ["Mega"] = 262.38, ["Mega|Ride"] = 255.93, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://76323474173289"] = {name = "Kelp Crewmate", prices = {["default"] = 2.1, ["Ride"] = 45.36, ["Neon"] = 5.91, ["Neon|Ride"] = 73.91, ["Mega"] = 32.8, ["Mega|Ride"] = 308.44, ["Mega|Fly|Ride"] = 224.02}},
    ["rbxassetid://14978701264"] = {name = "Scarecrow Horse", prices = {["default"] = 2.24, ["Fly"] = 41.82, ["Ride"] = 19.85, ["Fly|Ride"] = 525, ["Neon"] = 10.46, ["Neon|Ride"] = 70.03, ["Neon|Fly|Ride"] = 105, ["Mega"] = 43.63, ["Mega|Ride"] = 140.04, ["Mega|Fly|Ride"] = 209.99}},
    ["rbxassetid://3409443801"] = {name = "Lion", prices = {["default"] = 315, ["Ride"] = 409.95, ["Fly|Ride"] = 423.94, ["Neon|Ride"] = 1443.75, ["Neon|Fly|Ride"] = 1246.88, ["Mega|Fly|Ride"] = 8081.67}},
    ["rbxassetid://13979014954"] = {name = "Fossa", prices = {["default"] = 6.13, ["Fly"] = 196.88, ["Ride"] = 59.07, ["Neon"] = 50.85, ["Neon|Ride"] = 131.25, ["Mega"] = 279.01, ["Mega|Ride"] = 395.07, ["Mega|Fly|Ride"] = 496.36}},
    ["rbxassetid://137886461285917"] = {name = "Angus Cow", prices = {["default"] = 2.1, ["Ride"] = 28.35, ["Neon"] = 4.19, ["Neon|Fly"] = 209.01, ["Neon|Ride"] = 31.37, ["Neon|Fly|Ride"] = 83.62, ["Mega"] = 30.18, ["Mega|Fly"] = 189, ["Mega|Ride"] = 70.86, ["Mega|Fly|Ride"] = 187.2}},
    ["rbxassetid://128343324254978"] = {name = "Blue Cat", prices = {["default"] = 2.1, ["Ride"] = 25.47, ["Fly|Ride"] = 237.22, ["Neon"] = 2.1, ["Neon|Ride"] = 52.45, ["Mega"] = 22.28, ["Mega|Ride"] = 123.56, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://79274485636628"] = {name = "Indian Flying Fox", prices = {["default"] = 10.84, ["Fly"] = 75.48, ["Ride"] = 36.98, ["Fly|Ride"] = 178.5, ["Neon"] = 41.82, ["Neon|Ride"] = 48.28, ["Neon|Fly|Ride"] = 274.83, ["Mega"] = 279.3, ["Mega|Ride"] = 308.27, ["Mega|Fly|Ride"] = 347.82}},
    ["rbxassetid://96039704958671"] = {name = "Singularity Pisces", prices = {["default"] = 5.2, ["Fly|Ride"] = 52.5, ["Neon"] = 418, ["Neon|Fly|Ride"] = 835.97, ["Mega"] = 488.01, ["Mega|Ride"] = 558.02, ["Mega|Fly|Ride"] = 1046.73}},
    ["rbxassetid://12489494348"] = {name = "Komodo Dragon", prices = {["default"] = 3.14, ["Neon"] = 74.69, ["Neon|Ride"] = 207.97, ["Mega"] = 279.01, ["Mega|Ride"] = 404.01, ["Mega|Fly|Ride"] = 447.25}},
    ["rbxassetid://14360919129"] = {name = "Flaming Zebra", prices = {["default"] = 10.48, ["Ride"] = 64.8, ["Fly|Ride"] = 230.95, ["Neon"] = 104.51, ["Neon|Ride"] = 108.55, ["Neon|Fly|Ride"] = 770.19, ["Mega"] = 488.01, ["Mega|Ride"] = 440.55, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://108242367048842"] = {name = "Honey Badger", prices = {["default"] = 349.79, ["Ride"] = 348.78, ["Fly|Ride"] = 404.41, ["Neon"] = 1749.35, ["Neon|Ride"] = 2089.91, ["Neon|Fly|Ride"] = 1405.69, ["Mega|Ride"] = 3747.21, ["Mega|Fly|Ride"] = 3150}},
    ["rbxassetid://11119262646"] = {name = "Evil Chickatrice", prices = {["default"] = 3.13, ["Ride"] = 30.08, ["Fly|Ride"] = 82, ["Neon"] = 40.51, ["Neon|Ride"] = 98.24, ["Neon|Fly|Ride"] = 104.48, ["Mega"] = 529.78, ["Mega|Ride"] = 492.18, ["Mega|Fly|Ride"] = 641.62}},
    ["rbxassetid://120631772928905"] = {name = "Subzero Scorpion", prices = {["default"] = 3.14, ["Ride"] = 65.63, ["Neon"] = 25.89, ["Mega"] = 1253.97, ["Mega|Fly|Ride"] = 418}},
    ["rbxassetid://70394243440806"] = {name = "Ghostly Cat", prices = {["default"] = 6.19, ["Ride"] = 52.5, ["Fly|Ride"] = 157.5, ["Neon"] = 28.86, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 230.94, ["Mega"] = 159.64, ["Mega|Ride"] = 191.63, ["Mega|Fly|Ride"] = 249.35}},
    ["rbxassetid://108186720416551"] = {name = "Storm Condor", prices = {["default"] = 2.1, ["Ride"] = 31.49, ["Fly|Ride"] = 98.24, ["Neon"] = 14.44, ["Neon|Ride"] = 63, ["Mega"] = 35.41, ["Mega|Fly"] = 125.41, ["Mega|Ride"] = 96.15, ["Mega|Fly|Ride"] = 304.5}},
    ["rbxassetid://11181152874"] = {name = "Mule", prices = {["default"] = 35.44, ["Ride"] = 45.19, ["Neon"] = 258.91, ["Neon|Ride"] = 249.38, ["Neon|Fly|Ride"] = 287.44, ["Mega"] = 2493.75, ["Mega|Ride"] = 833.88, ["Mega|Fly|Ride"] = 970.29}},
    ["rbxassetid://94781392732758"] = {name = "Onza", prices = {["default"] = 2.1, ["Fly"] = 577.35, ["Ride"] = 24.9, ["Fly|Ride"] = 86.61, ["Neon"] = 7.87, ["Neon|Fly"] = 181.83, ["Neon|Ride"] = 33.59, ["Neon|Fly|Ride"] = 104.51, ["Mega"] = 68.19, ["Mega|Ride"] = 83.91, ["Mega|Fly|Ride"] = 228.62}},
    ["rbxassetid://102763887893057"] = {name = "Cherub Chipmunk", prices = {["default"] = 2.1, ["Fly"] = 28.22, ["Ride"] = 31.14, ["Neon"] = 3.56, ["Neon|Fly"] = 137.82, ["Neon|Ride"] = 24.05, ["Neon|Fly|Ride"] = 140.04, ["Mega"] = 26.22, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 178}},
    ["rbxassetid://104845330408668"] = {name = "Icy Porcupine", prices = {["default"] = 2.1, ["Fly"] = 1519.88, ["Ride"] = 20.89, ["Fly|Ride"] = 262.5, ["Neon"] = 9.19, ["Neon|Ride"] = 154.74, ["Neon|Fly|Ride"] = 295.32, ["Mega"] = 85.29, ["Mega|Ride"] = 95.08, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://12597275903"] = {name = "White Sand Dollar", prices = {["default"] = 57.7, ["Fly"] = 125.41, ["Ride"] = 77.37, ["Fly|Ride"] = 104.51, ["Neon"] = 418, ["Neon|Ride"] = 415.91, ["Neon|Fly|Ride"] = 670.04, ["Mega|Ride"] = 920.62, ["Mega|Fly|Ride"] = 901.69}},
    ["rbxassetid://9901393350"] = {name = "Irish Water Spaniel", prices = {["default"] = 231.42, ["Ride"] = 312.38, ["Fly|Ride"] = 415.91, ["Neon"] = 1365.76, ["Neon|Ride"] = 1099.87, ["Neon|Fly|Ride"] = 1253.97, ["Mega"] = 4876.8, ["Mega|Fly|Ride"] = 4593.75}},
    ["rbxassetid://128640048014369"] = {name = "River Otter", prices = {["default"] = 6.56, ["Neon"] = 20.9, ["Mega"] = 85.29, ["Mega|Ride"] = 147.36, ["Mega|Fly|Ride"] = 459.79}},
    ["rbxassetid://138984599254588"] = {name = "Tree Sasquatch", prices = {["default"] = 5.94, ["Ride"] = 65.58, ["Neon"] = 49.87, ["Neon|Ride"] = 41.82, ["Neon|Fly|Ride"] = 1712.03, ["Mega"] = 137.7, ["Mega|Ride"] = 249.38, ["Mega|Fly|Ride"] = 521.45}},
    ["rbxassetid://15870220155"] = {name = "Vulture", prices = {["default"] = 3.29, ["Fly"] = 155.57, ["Neon"] = 17.64, ["Neon|Ride"] = 62.36, ["Mega"] = 483.67, ["Mega|Ride"] = 337.84}},
    ["rbxassetid://7734902490"] = {name = "Halloween Black Mummy Cat", prices = {["default"] = 2.1, ["Fly"] = 53.23, ["Ride"] = 30.19, ["Neon"] = 3.51, ["Neon|Ride"] = 18.96, ["Neon|Fly|Ride"] = 56.45, ["Mega"] = 41.79, ["Mega|Ride"] = 87.68, ["Mega|Fly|Ride"] = 123.54}},
    ["rbxassetid://116677376014234"] = {name = "Sunflower Friend", prices = {["default"] = 2.1, ["Ride"] = 59.07, ["Neon"] = 10.5, ["Mega"] = 28.27, ["Mega|Ride"] = 206.07}},
    ["rbxassetid://13186022212"] = {name = "Grinmoire", prices = {["default"] = 2.1, ["Fly"] = 65.54, ["Ride"] = 18.8, ["Fly|Ride"] = 46.19, ["Neon"] = 5.25, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 35.74, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 279.01}},
    ["rbxassetid://11119263014"] = {name = "Chickatrice", prices = {["default"] = 2.63, ["Fly"] = 32.8, ["Ride"] = 19.69, ["Fly|Ride"] = 58.57, ["Neon"] = 6.5, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 39.26, ["Neon|Fly|Ride"] = 69.29, ["Mega"] = 220.56, ["Mega|Ride"] = 181.83, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://13104110160"] = {name = "Blue Ringed Octopus", prices = {["default"] = 36.75, ["Ride"] = 25.59, ["Fly|Ride"] = 135.85, ["Neon"] = 104.51, ["Neon|Ride"] = 140.04, ["Mega"] = 360.94, ["Mega|Fly"] = 393.75, ["Mega|Ride"] = 498.75, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://16088265753"] = {name = "Flaming Fox", prices = {["default"] = 70.83, ["Fly"] = 582.75, ["Ride"] = 75.87, ["Fly|Ride"] = 154.67, ["Neon"] = 403.45, ["Neon|Ride"] = 389.81, ["Neon|Fly|Ride"] = 556.41, ["Mega|Ride"] = 1531.91, ["Mega|Fly|Ride"] = 1455.37}},
    ["rbxassetid://84105347355723"] = {name = "Gibbon", prices = {["default"] = 2.1, ["Fly|Ride"] = 131.25, ["Neon"] = 3.82, ["Neon|Ride"] = 62.71, ["Neon|Fly|Ride"] = 270.66, ["Mega"] = 58.97, ["Mega|Ride"] = 91.35, ["Mega|Fly|Ride"] = 240.19}},
    ["rbxassetid://9543194411"] = {name = "Swordfish", prices = {["default"] = 2.05, ["Fly"] = 22.82, ["Ride"] = 18.8, ["Fly|Ride"] = 41.82, ["Neon"] = 3.93, ["Neon|Ride"] = 24.94, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 38.07, ["Mega|Fly"] = 157.5, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 124.69}},
    ["rbxassetid://11706157391"] = {name = "Steppe Lion", prices = {["default"] = 3.29, ["Ride"] = 26.25, ["Neon"] = 65.84, ["Neon|Ride"] = 148.4, ["Neon|Fly|Ride"] = 277.97, ["Mega"] = 611, ["Mega|Ride"] = 616.62, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://18119064023"] = {name = "Bald Eagle", prices = {["default"] = 236.25, ["Ride"] = 279.01, ["Fly|Ride"] = 341.24, ["Neon|Ride"] = 1462.95, ["Neon|Fly|Ride"] = 976, ["Mega|Fly|Ride"] = 5235.34}},
    ["rbxassetid://6060991172"] = {name = "Lynx", prices = {["default"] = 28.8, ["Fly"] = 209.9, ["Ride"] = 45.94, ["Fly|Ride"] = 98.34, ["Neon"] = 248.07, ["Neon|Ride"] = 320.82, ["Neon|Fly|Ride"] = 236.25, ["Mega|Ride"] = 590.63, ["Mega|Fly|Ride"] = 736.32}},
    ["rbxassetid://10614198346"] = {name = "Pomeranian", prices = {["default"] = 2.1, ["Fly"] = 28.23, ["Ride"] = 19.69, ["Fly|Ride"] = 53.12, ["Neon"] = 7.87, ["Neon|Ride"] = 48.35, ["Mega"] = 78.73, ["Mega|Ride"] = 111.39, ["Mega|Fly|Ride"] = 223.63}},
    ["rbxassetid://13663102008"] = {name = "Angler Fish", prices = {["default"] = 2.05, ["Fly"] = 209.01, ["Ride"] = 30.44, ["Fly|Ride"] = 142.7, ["Neon"] = 25.09, ["Neon|Ride"] = 65.63, ["Mega"] = 211.32, ["Mega|Ride"] = 431.86}},
    ["rbxassetid://5067925193"] = {name = "Toy Monkey", prices = {["default"] = 23.92, ["Fly"] = 254.99, ["Ride"] = 27.23, ["Fly|Ride"] = 58.9, ["Mega"] = 2507.9, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 704.31}},
    ["rbxassetid://15698960105"] = {name = "Kookaburra", prices = {["default"] = 77.44, ["Ride"] = 140.04, ["Fly|Ride"] = 98.81, ["Neon"] = 480.69, ["Neon|Ride"] = 469.88, ["Neon|Fly|Ride"] = 418, ["Mega"] = 2309.37, ["Mega|Fly|Ride"] = 1985.42}},
    ["rbxassetid://14266900917"] = {name = "Ring-tailed Lemur", prices = {["default"] = 196.88, ["Fly"] = 349.02, ["Ride"] = 236.25, ["Fly|Ride"] = 341.25, ["Neon"] = 775.69, ["Neon|Ride"] = 976, ["Neon|Fly|Ride"] = 656.25, ["Mega|Fly|Ride"] = 3339.68}},
    ["rbxassetid://10467419131"] = {name = "Leopard Cat", prices = {["default"] = 77.44, ["Ride"] = 59.07, ["Fly|Ride"] = 119.14, ["Neon"] = 112.87, ["Neon|Ride"] = 68.19, ["Neon|Fly|Ride"] = 616.62, ["Mega"] = 480.69, ["Mega|Ride"] = 418, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://6498256485"] = {name = "Crab", prices = {["default"] = 2.1, ["Fly"] = 25.71, ["Ride"] = 13.13, ["Fly|Ride"] = 30.3, ["Neon"] = 7.87, ["Neon|Fly"] = 70.03, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 76.39, ["Mega"] = 61.69, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 152.58}},
    ["rbxassetid://5721843587"] = {name = "Glyptodon", prices = {["default"] = 3.93, ["Fly"] = 35.96, ["Ride"] = 19.45, ["Fly|Ride"] = 41.58, ["Neon"] = 28.23, ["Neon|Ride"] = 34.8, ["Neon|Fly|Ride"] = 77.37, ["Mega"] = 215.25, ["Mega|Ride"] = 208.69, ["Mega|Fly|Ride"] = 277.73}},
    ["rbxassetid://13979141397"] = {name = "Giant Anteater", prices = {["default"] = 273.67, ["Ride"] = 326.82, ["Fly|Ride"] = 479.66, ["Neon|Ride"] = 1240.72, ["Neon|Fly|Ride"] = 1485.93, ["Mega|Fly|Ride"] = 5850.77}},
    ["rbxassetid://109730629255705"] = {name = "Ruddy Duck", prices = {["default"] = 2.1, ["Ride"] = 45.99, ["Neon"] = 4.87, ["Neon|Ride"] = 215.94, ["Neon|Fly|Ride"] = 118125, ["Mega"] = 26.25, ["Mega|Ride"] = 154.74, ["Mega|Fly|Ride"] = 230.95}},
    ["rbxassetid://6498259006"] = {name = "Clownfish", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 17.05, ["Fly|Ride"] = 59.04, ["Neon"] = 19.69, ["Neon|Ride"] = 35.53, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 267.49, ["Mega|Ride"] = 188.93, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://11758569695"] = {name = "Amami Rabbit", prices = {["default"] = 17.22, ["Ride"] = 41.82, ["Neon"] = 112.3, ["Neon|Ride"] = 279.01, ["Neon|Fly|Ride"] = 558.02, ["Mega"] = 471.32, ["Mega|Ride"] = 555.93, ["Mega|Fly|Ride"] = 1227.71}},
    ["rbxassetid://11505509482"] = {name = "Ice Wolf", prices = {["default"] = 98.42, ["Fly"] = 277.97, ["Ride"] = 116.81, ["Fly|Ride"] = 131.25, ["Neon|Ride"] = 551.25, ["Neon|Fly|Ride"] = 490.71, ["Mega|Fly|Ride"] = 1619.69}},
    ["rbxassetid://9994480266"] = {name = "Royal Palace Spaniel", prices = {["default"] = 18.38, ["Fly"] = 31.82, ["Ride"] = 21.6, ["Fly|Ride"] = 52.26, ["Neon"] = 85.32, ["Neon|Ride"] = 62.99, ["Neon|Fly|Ride"] = 134.8, ["Mega"] = 697.01, ["Mega|Ride"] = 733.69, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://100897154120273"] = {name = "Clumpty", prices = {["default"] = 2.05, ["Fly"] = 52.5, ["Ride"] = 41.79, ["Fly|Ride"] = 103.47, ["Neon"] = 2.1, ["Neon|Ride"] = 70.03, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 21.95, ["Mega|Ride"] = 49.12, ["Mega|Fly|Ride"] = 418}},
    ["rbxassetid://11108831285"] = {name = "Ocelot", prices = {["default"] = 2.1, ["Fly"] = 39.12, ["Ride"] = 18.38, ["Neon"] = 2.24, ["Neon|Fly"] = 31.19, ["Neon|Ride"] = 28.23, ["Neon|Fly|Ride"] = 68.86, ["Mega"] = 20.98, ["Mega|Fly"] = 85.46, ["Mega|Ride"] = 45.91, ["Mega|Fly|Ride"] = 102.57}},
    ["rbxassetid://99323773370664"] = {name = "Dire Wolf", prices = {["default"] = 11.49, ["Fly"] = 104.51, ["Ride"] = 46.68, ["Fly|Ride"] = 171.77, ["Neon"] = 31.61, ["Neon|Fly"] = 92.39, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 169.39, ["Mega"] = 117.37, ["Mega|Ride"] = 154.39, ["Mega|Fly|Ride"] = 232.32}},
    ["rbxassetid://17649307413"] = {name = "Mini Pig", prices = {["default"] = 1181.25, ["Ride"] = 1307.25, ["Fly|Ride"] = 1311.72, ["Neon"] = 3902.9, ["Neon|Ride"] = 3866.34, ["Neon|Fly|Ride"] = 3920.44, ["Mega"] = 17973.18, ["Mega|Fly|Ride"] = 13636.88}},
    ["rbxassetid://12720029753"] = {name = "Border Collie", prices = {["default"] = 459.38, ["Ride"] = 523.68, ["Fly|Ride"] = 506.14, ["Neon|Ride"] = 1928.11, ["Neon|Fly|Ride"] = 1874.25, ["Mega"] = 13856.17, ["Mega|Fly|Ride"] = 6680.57}},
    ["rbxassetid://4440866760"] = {name = "Pig", prices = {["default"] = 262.5, ["Ride"] = 302.4, ["Fly|Ride"] = 393.75, ["Neon"] = 525, ["Neon|Fly"] = 835.97, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 800.47, ["Mega|Fly|Ride"] = 2428.13}},
    ["rbxassetid://4506925854"] = {name = "Arctic Fox", prices = {["default"] = 271.68, ["Fly"] = 353.17, ["Ride"] = 304.5, ["Fly|Ride"] = 387.19, ["Neon"] = 721.87, ["Neon|Ride"] = 794.27, ["Neon|Fly|Ride"] = 853.13, ["Mega|Ride"] = 3675, ["Mega|Fly|Ride"] = 3079.55}},
    ["rbxassetid://11758575618"] = {name = "Black Moon Bear", prices = {["default"] = 2.1, ["Fly"] = 24.05, ["Ride"] = 14.38, ["Fly|Ride"] = 33.94, ["Neon"] = 4.51, ["Neon|Ride"] = 41.79, ["Neon|Fly|Ride"] = 59.07, ["Mega"] = 83.68, ["Mega|Ride"] = 100.46, ["Mega|Fly|Ride"] = 138.58}},
    ["rbxassetid://15547272520"] = {name = "Christmas Pudding Pup", prices = {["default"] = 275.63, ["Fly"] = 412.77, ["Ride"] = 305.23, ["Fly|Ride"] = 524.55, ["Neon"] = 1078.49, ["Neon|Ride"] = 1185.33, ["Neon|Fly|Ride"] = 918.75, ["Mega"] = 3693.93, ["Mega|Ride"] = 3412.5, ["Mega|Fly|Ride"] = 3281.25}},
    ["rbxassetid://78519945248690"] = {name = "Zombie Chick", prices = {["default"] = 2.63, ["Fly"] = 183.75, ["Ride"] = 17.46, ["Fly|Ride"] = 40.77, ["Neon"] = 6.56, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 254.63, ["Mega"] = 84, ["Mega|Ride"] = 129.84, ["Mega|Fly|Ride"] = 116}},
    ["rbxassetid://10357178561"] = {name = "Ibis", prices = {["default"] = 2.1, ["Fly"] = 19.85, ["Ride"] = 29.89, ["Fly|Ride"] = 49.88, ["Neon"] = 7.41, ["Neon|Ride"] = 62.36, ["Neon|Fly|Ride"] = 119.14, ["Mega|Ride"] = 132.72, ["Mega|Fly|Ride"] = 150.81}},
    ["rbxassetid://96759122303055"] = {name = "Clubtail Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 57.75, ["Neon"] = 3.28, ["Neon|Ride"] = 28.88, ["Mega"] = 23.44, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://12778628897"] = {name = "Karate Gorilla", prices = {["default"] = 45.02, ["Ride"] = 66.89, ["Fly|Ride"] = 459.38, ["Neon"] = 273, ["Neon|Ride"] = 420, ["Mega"] = 1540.35, ["Mega|Ride"] = 897.75, ["Mega|Fly|Ride"] = 972.57}},
    ["rbxassetid://13104121371"] = {name = "Poison Dart Frog", prices = {["default"] = 3.92, ["Fly"] = 65.61, ["Ride"] = 18.9, ["Neon"] = 32.82, ["Mega"] = 202.74}},
    ["rbxassetid://71881209536633"] = {name = "Humbug", prices = {["default"] = 2.1, ["Ride"] = 45.94, ["Neon"] = 2.1, ["Neon|Fly"] = 44.96, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 139.91, ["Mega"] = 19.69, ["Mega|Fly"] = 100.47, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 369.52}},
    ["rbxassetid://11109314958"] = {name = "Ghost Wolf", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 15.37, ["Fly|Ride"] = 49.97, ["Neon"] = 6.02, ["Neon|Fly"] = 89.12, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 82.69, ["Mega"] = 64.32, ["Mega|Fly"] = 196.31, ["Mega|Ride"] = 84, ["Mega|Fly|Ride"] = 140.04}},
    ["rbxassetid://16088267136"] = {name = "Wildfire Hawk", prices = {["default"] = 2.1, ["Fly"] = 56.45, ["Ride"] = 30.32, ["Fly|Ride"] = 55.26, ["Neon"] = 25.09, ["Neon|Ride"] = 90.57, ["Neon|Fly|Ride"] = 262.4, ["Mega"] = 237.57, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://16898328648"] = {name = "Preppy Capuchin Monkey", prices = {["default"] = 10.45, ["Ride"] = 24.66, ["Fly|Ride"] = 1575, ["Neon"] = 21, ["Mega"] = 461.89, ["Mega|Ride"] = 334.4, ["Mega|Fly|Ride"] = 418}},
    ["rbxassetid://15921713413"] = {name = "Thorny Devil", prices = {["default"] = 3.49, ["Ride"] = 24.91, ["Fly|Ride"] = 87.94, ["Neon"] = 37.05, ["Neon|Ride"] = 80.07, ["Neon|Fly|Ride"] = 692.83, ["Mega"] = 334.4, ["Mega|Ride"] = 418}},
    ["rbxassetid://16441364976"] = {name = "Gold Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 17.32, ["Fly|Ride"] = 83.62, ["Neon"] = 3.93, ["Neon|Ride"] = 25.09, ["Neon|Fly|Ride"] = 167.22, ["Mega"] = 39.38, ["Mega|Ride"] = 124.95, ["Mega|Fly|Ride"] = 313.5}},
    ["rbxassetid://8077189117"] = {name = "Puffin", prices = {["default"] = 164.07, ["Fly"] = 250.81, ["Ride"] = 190.32, ["Fly|Ride"] = 255.94, ["Neon"] = 1253.97, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 890.31, ["Neon|Fly|Ride"] = 525, ["Mega"] = 8359.63, ["Mega|Fly|Ride"] = 3609.27}},
    ["rbxassetid://8663441120"] = {name = "Lunar Tiger", prices = {["default"] = 2.05, ["Fly"] = 18.32, ["Ride"] = 15.65, ["Fly|Ride"] = 32.82, ["Neon"] = 2.19, ["Neon|Fly"] = 56.45, ["Neon|Ride"] = 24.22, ["Neon|Fly|Ride"] = 66.89, ["Mega"] = 35.55, ["Mega|Ride"] = 70.85, ["Mega|Fly|Ride"] = 118.13}},
    ["rbxassetid://17174216294"] = {name = "Skunk", prices = {["default"] = 12.99, ["Ride"] = 39.38, ["Fly|Ride"] = 94.5, ["Neon"] = 76.36, ["Neon|Ride"] = 146.66, ["Neon|Fly|Ride"] = 308.32, ["Mega"] = 315, ["Mega|Ride"] = 303.06, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://13981141292"] = {name = "Kiwi", prices = {["default"] = 23.6, ["Ride"] = 114.58, ["Neon"] = 136.98, ["Neon|Ride"] = 295.74, ["Mega"] = 696.94, ["Mega|Ride"] = 812.44, ["Mega|Fly|Ride"] = 808.81}},
    ["rbxassetid://3409443617"] = {name = "Meerkat", prices = {["default"] = 161.44, ["Fly"] = 249.38, ["Ride"] = 196.8, ["Fly|Ride"] = 278.25, ["Neon"] = 716.63, ["Neon|Ride"] = 804.62, ["Neon|Fly|Ride"] = 770.28, ["Mega|Fly|Ride"] = 3163.08}},
    ["rbxassetid://99042906016947"] = {name = "Seafoam Butterfly", prices = {["default"] = 15.75, ["Neon"] = 111.57, ["Mega"] = 327.48, ["Mega|Ride"] = 249.38, ["Mega|Fly|Ride"] = 697.01}},
    ["rbxassetid://15504847683"] = {name = "Gingerbread Hare", prices = {["default"] = 26.24, ["Ride"] = 313.5, ["Fly|Ride"] = 625.94, ["Neon"] = 170.92, ["Neon|Ride"] = 498.75, ["Neon|Fly|Ride"] = 835.97, ["Mega"] = 595.62, ["Mega|Ride"] = 890.28, ["Mega|Fly|Ride"] = 1253.97}},
    ["rbxassetid://15302316802"] = {name = "Peppermint Penguin", prices = {["default"] = 987, ["Ride"] = 1048.59, ["Fly|Ride"] = 1094.86, ["Neon|Ride"] = 6269.72, ["Neon|Fly|Ride"] = 4164.15, ["Mega|Fly|Ride"] = 19506.12}},
    ["rbxassetid://10318106124"] = {name = "Scarlet Butterfly", prices = {["default"] = 6.57, ["Fly"] = 43.32, ["Ride"] = 27.18, ["Fly|Ride"] = 62.68, ["Neon"] = 37.28, ["Neon|Fly"] = 111.57, ["Neon|Ride"] = 77.38, ["Neon|Fly|Ride"] = 200.82, ["Mega"] = 173.48, ["Mega|Fly"] = 558.02, ["Mega|Ride"] = 200.92, ["Mega|Fly|Ride"] = 415.91}},
    ["rbxassetid://14145989411"] = {name = "Toy Poodle", prices = {["default"] = 3.93, ["Fly"] = 13793.37, ["Ride"] = 38.83, ["Neon"] = 38.06, ["Neon|Ride"] = 157.65, ["Neon|Fly|Ride"] = 144.74, ["Mega"] = 196.88, ["Mega|Ride"] = 292.6, ["Mega|Fly|Ride"] = 279.01}},
    ["rbxassetid://82833859118891"] = {name = "Snowy Mammoth", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Fly|Ride"] = 942.38, ["Neon"] = 10.17, ["Neon|Ride"] = 61.77, ["Neon|Fly|Ride"] = 308.32, ["Mega"] = 135.19, ["Mega|Ride"] = 140.04, ["Mega|Fly|Ride"] = 550.7}},
    ["rbxassetid://12917346501"] = {name = "Happy Duckling", prices = {["default"] = 15.08, ["Ride"] = 33.64, ["Fly|Ride"] = 91.88, ["Neon"] = 52.5, ["Neon|Ride"] = 93.95, ["Neon|Fly|Ride"] = 194.64, ["Mega"] = 328.02, ["Mega|Ride"] = 332.07, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://7064993901"] = {name = "2021 Uplift Butterfly", prices = {["default"] = 2.52, ["Fly"] = 19.74, ["Ride"] = 14.44, ["Fly|Ride"] = 39.11, ["Neon"] = 11.4, ["Neon|Ride"] = 31.17, ["Neon|Fly|Ride"] = 54.29, ["Mega"] = 279.01, ["Mega|Ride"] = 96.06, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://10926054144"] = {name = "Slug", prices = {["default"] = 2.1, ["Ride"] = 22.3, ["Neon"] = 6.33, ["Neon|Fly"] = 13125, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 140.44, ["Mega"] = 96.97, ["Mega|Ride"] = 154.88, ["Mega|Fly|Ride"] = 140.01}},
    ["rbxassetid://11571113906"] = {name = "Glacier Moth", prices = {["default"] = 186.36, ["Ride"] = 447.25, ["Fly|Ride"] = 473.82, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 1385.63, ["Mega|Fly|Ride"] = 3239.37}},
    ["rbxassetid://73641371341710"] = {name = "Ice Cube", prices = {["default"] = 3.94, ["Ride"] = 27.22, ["Neon"] = 7.7, ["Neon|Fly"] = 77.38, ["Neon|Ride"] = 39.9, ["Neon|Fly|Ride"] = 9753.59, ["Mega"] = 77.49, ["Mega|Ride"] = 98.22, ["Mega|Fly|Ride"] = 223.63}},
    ["rbxassetid://13077767764"] = {name = "Eel", prices = {["default"] = 3.67, ["Fly"] = 408.19, ["Neon"] = 32.41, ["Mega"] = 209.01, ["Mega|Ride"] = 250.57}},
    ["rbxassetid://134995672989153"] = {name = "Hammerhead Shark", prices = {["default"] = 2.1, ["Fly"] = 81.53, ["Ride"] = 23.63, ["Neon"] = 7.22, ["Neon|Fly|Ride"] = 203.03, ["Mega"] = 95.8, ["Mega|Ride"] = 211.32, ["Mega|Fly|Ride"] = 385.48}},
    ["rbxassetid://15555939727"] = {name = "Snow Monkey", prices = {["default"] = 119.24, ["Fly"] = 354.9, ["Ride"] = 145.57, ["Fly|Ride"] = 307.15, ["Neon"] = 393.74, ["Neon|Ride"] = 414.75, ["Neon|Fly|Ride"] = 548.63, ["Mega"] = 1811.96, ["Mega|Ride"] = 1532.95, ["Mega|Fly|Ride"] = 1785}},
    ["rbxassetid://11758575992"] = {name = "Water Rabbit", prices = {["default"] = 39.27, ["Ride"] = 58.89, ["Fly|Ride"] = 522.5, ["Neon"] = 120.75, ["Neon|Fly"] = 230.95, ["Neon|Fly|Ride"] = 275.63, ["Mega"] = 498.75, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 654.45}},
    ["rbxassetid://90987982535884"] = {name = "Great Pyrenees", prices = {["default"] = 21.17, ["Ride"] = 39.29, ["Neon"] = 103.14, ["Neon|Ride"] = 116.82, ["Neon|Fly|Ride"] = 167.94, ["Mega"] = 393.73, ["Mega|Ride"] = 486.68, ["Mega|Fly|Ride"] = 431.39}},
    ["rbxassetid://84560154336174"] = {name = "Jumping Spider", prices = {["default"] = 2.05, ["Ride"] = 31.18, ["Neon"] = 2.1, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 34.37, ["Mega"] = 31.44, ["Mega|Fly"] = 42, ["Mega|Ride"] = 74.73, ["Mega|Fly|Ride"] = 209.01}},
    ["rbxassetid://4506847061"] = {name = "Reindeer", prices = {["default"] = 66.45, ["Fly"] = 127.5, ["Ride"] = 119.81, ["Fly|Ride"] = 170.63, ["Neon"] = 353.25, ["Neon|Ride"] = 209.01, ["Neon|Fly|Ride"] = 291.38, ["Mega|Fly|Ride"] = 903}},
    ["rbxassetid://98687388677942"] = {name = "Moonpine", prices = {["default"] = 2.1, ["Ride"] = 19.93, ["Neon"] = 5.24, ["Neon|Ride"] = 36.59, ["Neon|Fly|Ride"] = 588, ["Mega"] = 60.62}},
    ["rbxassetid://11109032702"] = {name = "Green Amazon", prices = {["default"] = 13.1, ["Fly"] = 53.82, ["Ride"] = 26.5, ["Fly|Ride"] = 98.44, ["Neon"] = 46.19, ["Neon|Ride"] = 48.07, ["Neon|Fly|Ride"] = 119.14, ["Mega"] = 380.63, ["Mega|Ride"] = 380.62, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://3743730108"] = {name = "Black Panther", prices = {["default"] = 35.48, ["Ride"] = 76.13, ["Fly|Ride"] = 140.44, ["Neon"] = 225.31, ["Neon|Ride"] = 250.89, ["Neon|Fly|Ride"] = 346.18, ["Mega|Ride"] = 1120.21, ["Mega|Fly|Ride"] = 945}},
    ["rbxassetid://3181727398"] = {name = "Chocolate Labrador", prices = {["default"] = 2.05, ["Fly"] = 13.13, ["Ride"] = 15.7, ["Fly|Ride"] = 47.23, ["Neon"] = 2.1, ["Neon|Fly"] = 27.72, ["Neon|Ride"] = 14.75, ["Neon|Fly|Ride"] = 20.11, ["Mega"] = 18.83, ["Mega|Fly"] = 41.82, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 68.25}},
    ["rbxassetid://134636987874448"] = {name = "Nebula Snake", prices = {["default"] = 2.59, ["Ride"] = 19.69, ["Fly|Ride"] = 98.65, ["Neon"] = 15.73, ["Neon|Ride"] = 56.59, ["Neon|Fly|Ride"] = 111.46, ["Mega"] = 220.49, ["Mega|Ride"] = 104.1, ["Mega|Fly|Ride"] = 418.69}},
    ["rbxassetid://13104122150"] = {name = "Hippo", prices = {["default"] = 17.38, ["Ride"] = 74.89, ["Neon"] = 131.25, ["Neon|Ride"] = 153.57, ["Neon|Fly|Ride"] = 616.62, ["Mega"] = 558.02, ["Mega|Ride"] = 512.38, ["Mega|Fly|Ride"] = 628.68}},
    ["rbxassetid://103821295208934"] = {name = "Black Rhino", prices = {["default"] = 2.05, ["Ride"] = 23, ["Neon"] = 2.1, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 22.31, ["Mega|Ride"] = 66.21, ["Mega|Fly|Ride"] = 380.63}},
    ["rbxassetid://14782580070"] = {name = "Undead Elk", prices = {["default"] = 3.92, ["Fly"] = 210, ["Ride"] = 27.18, ["Fly|Ride"] = 94.5, ["Neon"] = 40.68, ["Neon|Ride"] = 86.72, ["Neon|Fly|Ride"] = 182.62, ["Mega"] = 626.99, ["Mega|Fly"] = 787.5, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 416.95}},
    ["rbxassetid://8566683782"] = {name = "Giant Blue Scarab", prices = {["default"] = 13.42, ["Fly"] = 41.82, ["Ride"] = 25.07, ["Fly|Ride"] = 46.19, ["Neon"] = 112.22, ["Neon|Ride"] = 77.38, ["Neon|Fly|Ride"] = 328.13, ["Mega|Ride"] = 578.92, ["Mega|Fly|Ride"] = 461.88}},
    ["rbxassetid://14850232913"] = {name = "Cute-A-Cabra", prices = {["default"] = 3.56, ["Ride"] = 16.96, ["Neon"] = 11.79, ["Neon|Fly"] = 699.57, ["Neon|Ride"] = 28.22, ["Mega"] = 169.31, ["Mega|Ride"] = 277.97, ["Mega|Fly|Ride"] = 270.66}},
    ["rbxassetid://15508248825"] = {name = "Eggnog Dog", prices = {["default"] = 20.31, ["Fly"] = 2089.91, ["Ride"] = 38.07, ["Neon"] = 104.99, ["Neon|Ride"] = 209.63, ["Neon|Fly|Ride"] = 6157.92, ["Mega"] = 288.75, ["Mega|Ride"] = 514.13, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://17822797244"] = {name = "Orange Betta Fish", prices = {["default"] = 2.1, ["Fly"] = 32.82, ["Ride"] = 22.97, ["Fly|Ride"] = 126.45, ["Neon"] = 5.23, ["Neon|Ride"] = 20.9, ["Mega"] = 157.49, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 408.19, ["Mega|Fly|Ride"] = 270.69}},
    ["rbxassetid://9922274393"] = {name = "Retired Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://103431939950304"] = {name = "Pink Dog", prices = {["default"] = 2.05, ["Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Ride"] = 28.23, ["Mega"] = 28.88, ["Mega|Ride"] = 124.36, ["Mega|Fly|Ride"] = 418}},
    ["rbxassetid://15227882502"] = {name = "Christmas Future Egg", prices = {["default"] = 30.12}},
    ["rbxassetid://12597276740"] = {name = "Red Sand Dollar", prices = {["default"] = 52.5, ["Fly"] = 77.34, ["Ride"] = 57.33, ["Fly|Ride"] = 140.04, ["Neon"] = 223.63, ["Neon|Ride"] = 279.01, ["Neon|Fly|Ride"] = 522.5, ["Mega|Ride"] = 973.91, ["Mega|Fly|Ride"] = 767.01}},
    ["rbxassetid://136447612467002"] = {name = "Glyptodon Ducky", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Fly|Ride"] = 140.04, ["Neon"] = 2.49, ["Mega"] = 23, ["Mega|Ride"] = 104.51, ["Mega|Fly|Ride"] = 312.45}},
    ["rbxassetid://101033810950061"] = {name = "Sea Slug", prices = {["default"] = 523.68, ["Ride"] = 590.63, ["Fly|Ride"] = 539.21, ["Neon"] = 4179.82, ["Neon|Ride"] = 2480.73, ["Neon|Fly|Ride"] = 2362.5, ["Mega"] = 16719.24, ["Mega|Fly|Ride"] = 5838.16}},
    ["rbxassetid://14353536658"] = {name = "Birthday Butterfly 2023", prices = {["default"] = 2.1, ["Fly"] = 26.24, ["Ride"] = 38.96, ["Fly|Ride"] = 55.13, ["Neon"] = 28.23, ["Neon|Ride"] = 98.22, ["Neon|Fly|Ride"] = 558.02, ["Mega|Fly|Ride"] = 541.3}},
    ["rbxassetid://9938967851"] = {name = "Tan Chow-Chow", prices = {["default"] = 2.05, ["Fly"] = 91.88, ["Ride"] = 15.68, ["Fly|Ride"] = 45.99, ["Neon"] = 39.38, ["Neon|Ride"] = 35.47, ["Neon|Fly|Ride"] = 85.46, ["Mega"] = 275.89, ["Mega|Ride"] = 154.74, ["Mega|Fly|Ride"] = 249.76}},
    ["rbxassetid://14448124117"] = {name = "Chipmunk", prices = {["default"] = 14.33, ["Ride"] = 65.63, ["Fly|Ride"] = 167.22, ["Neon"] = 64.19, ["Neon|Ride"] = 140.04, ["Neon|Fly|Ride"] = 140.04, ["Mega"] = 1044.96, ["Mega|Ride"] = 550.7, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://13104108894"] = {name = "Lammergeier", prices = {["default"] = 2.3, ["Fly"] = 49.13, ["Ride"] = 31.5, ["Fly|Ride"] = 393.75, ["Neon"] = 39.37, ["Mega"] = 290.51, ["Mega|Fly|Ride"] = 708.75}},
    ["rbxassetid://14446659851"] = {name = "Raccoon", prices = {["default"] = 8.61, ["Ride"] = 91.88, ["Fly|Ride"] = 157.5, ["Neon"] = 91.87, ["Neon|Ride"] = 140.78, ["Neon|Fly|Ride"] = 279.01, ["Mega"] = 308.31, ["Mega|Ride"] = 424.94, ["Mega|Fly|Ride"] = 501.58}},
    ["rbxassetid://84477079324217"] = {name = "Peachick", prices = {["default"] = 7.07, ["Fly"] = 105, ["Ride"] = 25.31, ["Fly|Ride"] = 131.25, ["Neon"] = 26.25, ["Neon|Ride"] = 70.03, ["Neon|Fly|Ride"] = 184.77, ["Mega"] = 170.63, ["Mega|Fly"] = 482.78, ["Mega|Ride"] = 271.69}},
    ["rbxassetid://9718162456"] = {name = "Donkey", prices = {["default"] = 2.05, ["Fly"] = 41.82, ["Ride"] = 17.07, ["Fly|Ride"] = 75.25, ["Neon"] = 2.1, ["Neon|Fly"] = 41.99, ["Neon|Ride"] = 24.04, ["Neon|Fly|Ride"] = 59.99, ["Mega"] = 15.67, ["Mega|Fly"] = 77.38, ["Mega|Ride"] = 36.74, ["Mega|Fly|Ride"] = 44.91}},
    ["rbxassetid://93800993117604"] = {name = "Love Bird", prices = {["default"] = 12.15, ["Ride"] = 39.37, ["Fly|Ride"] = 56.45, ["Neon"] = 53.11, ["Neon|Fly"] = 385.67, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 120.18, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://13665143675"] = {name = "Lion Cub", prices = {["default"] = 241.23, ["Ride"] = 294.51, ["Fly|Ride"] = 301.88, ["Neon"] = 1253.97, ["Neon|Ride"] = 1246.88, ["Neon|Fly|Ride"] = 1345.32, ["Mega"] = 4965.14, ["Mega|Fly|Ride"] = 3937.5}},
    ["rbxassetid://13883284001"] = {name = "Ice Cream Hermit Crab", prices = {["default"] = 78.75, ["Ride"] = 140.04, ["Fly|Ride"] = 135.29, ["Neon"] = 377.6, ["Neon|Ride"] = 554.88, ["Neon|Fly|Ride"] = 599.83, ["Mega"] = 4179.82, ["Mega|Ride"] = 1951.99, ["Mega|Fly|Ride"] = 2201.73}},
    ["rbxassetid://8938701212"] = {name = "Woodpecker", prices = {["default"] = 2.05, ["Fly"] = 28.23, ["Ride"] = 24.94, ["Fly|Ride"] = 37.31, ["Neon"] = 7.34, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 53.45, ["Mega"] = 46.2, ["Mega|Fly"] = 207.97, ["Mega|Ride"] = 90.92, ["Mega|Fly|Ride"] = 154.66}},
    ["rbxassetid://4800190034"] = {name = "Toucan", prices = {["default"] = 2.05, ["Fly"] = 19.59, ["Ride"] = 12.44, ["Fly|Ride"] = 26.25, ["Neon"] = 6.3, ["Neon|Fly"] = 28.22, ["Neon|Ride"] = 19.62, ["Neon|Fly|Ride"] = 54.79, ["Mega"] = 73.97, ["Mega|Ride"] = 93.19, ["Mega|Fly|Ride"] = 137.82}},
    ["rbxassetid://15886122789"] = {name = "Deathstalker Scorpion", prices = {["default"] = 2.1, ["Ride"] = 18.9, ["Fly|Ride"] = 98.44, ["Neon"] = 13.13, ["Neon|Fly|Ride"] = 209.01, ["Mega"] = 131.25}},
    ["rbxassetid://12139402705"] = {name = "Sheeeeep", prices = {["default"] = 227.07, ["Fly"] = 461.89, ["Ride"] = 261.19, ["Fly|Ride"] = 308.32, ["Neon"] = 2156.96, ["Neon|Ride"] = 1260, ["Neon|Fly|Ride"] = 1393.98, ["Mega|Ride"] = 8359.63, ["Mega|Fly|Ride"] = 4171.13}},
    ["rbxassetid://7126720389"] = {name = "Hydra", prices = {["default"] = 2.1, ["Fly"] = 20.9, ["Ride"] = 15.74, ["Fly|Ride"] = 29.82, ["Neon"] = 13.7, ["Neon|Fly"] = 154.74, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 55.38, ["Mega"] = 262.14, ["Mega|Ride"] = 154.74, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://17662289865"] = {name = "Punk Pony", prices = {["default"] = 3.52, ["Ride"] = 39.38, ["Fly|Ride"] = 209.01, ["Neon"] = 11.82, ["Neon|Ride"] = 74.21, ["Neon|Fly|Ride"] = 223.63, ["Mega"] = 87.78, ["Mega|Ride"] = 170.34, ["Mega|Fly|Ride"] = 331.41}},
    ["rbxassetid://84009422958505"] = {name = "Tarantula", prices = {["default"] = 2.05, ["Ride"] = 20.91, ["Neon"] = 3.35, ["Neon|Ride"] = 26.52, ["Mega"] = 62.71, ["Mega|Ride"] = 93.19}},
    ["rbxassetid://9473352533"] = {name = "Space Whale", prices = {["default"] = 10.49, ["Fly"] = 54.74, ["Ride"] = 19.69, ["Fly|Ride"] = 39.38, ["Neon"] = 145.26, ["Neon|Fly"] = 111.82, ["Neon|Ride"] = 85.22, ["Neon|Fly|Ride"] = 219.44, ["Mega"] = 571.58, ["Mega|Ride"] = 358.43, ["Mega|Fly|Ride"] = 761.25}},
    ["rbxassetid://71528203783155"] = {name = "Pupcake", prices = {["default"] = 45.93, ["Ride"] = 70.03, ["Fly|Ride"] = 115.48, ["Neon"] = 105, ["Neon|Fly"] = 230.95, ["Neon|Ride"] = 167.03, ["Neon|Fly|Ride"] = 293.69, ["Mega"] = 502.64, ["Mega|Fly"] = 2194.41, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 465.94}},
    ["rbxassetid://4440867010"] = {name = "Drake", prices = {["default"] = 23.07, ["Fly"] = 41.82, ["Ride"] = 36.84, ["Fly|Ride"] = 61.69, ["Neon"] = 105, ["Neon|Ride"] = 157.13, ["Neon|Fly|Ride"] = 219.19, ["Mega|Ride"] = 783.12, ["Mega|Fly|Ride"] = 1036.88}},
    ["rbxassetid://9708962205"] = {name = "Parakeet", prices = {["default"] = 2.05, ["Fly"] = 16.67, ["Ride"] = 12.74, ["Fly|Ride"] = 29.08, ["Neon"] = 2.1, ["Neon|Fly"] = 22.35, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 56.45, ["Mega"] = 25.09, ["Mega|Ride"] = 43.32, ["Mega|Fly|Ride"] = 91.8}},
    ["rbxassetid://4883302468"] = {name = "Shrew", prices = {["default"] = 183.74, ["Fly"] = 236.25, ["Ride"] = 192.97, ["Fly|Ride"] = 295.32, ["Neon|Ride"] = 912.87, ["Neon|Fly|Ride"] = 1114.98, ["Mega|Fly|Ride"] = 3341.77}},
    ["rbxassetid://11507151679"] = {name = "Irish Elk", prices = {["default"] = 25.24, ["Fly"] = 65.63, ["Ride"] = 45.94, ["Neon"] = 111.55, ["Neon|Ride"] = 137.95, ["Mega"] = 315, ["Mega|Ride"] = 412.77, ["Mega|Fly|Ride"] = 341.25}},
    ["rbxassetid://17163957321"] = {name = "Blue Jay", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 15.73, ["Fly|Ride"] = 59.07, ["Neon"] = 4.97, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 61.67, ["Mega|Fly"] = 111.57, ["Mega|Ride"] = 66.89, ["Mega|Fly|Ride"] = 257.01}},
    ["rbxassetid://8705079225"] = {name = "Abyssinian Cat", prices = {["default"] = 2.1, ["Fly"] = 140.04, ["Ride"] = 28.23, ["Fly|Ride"] = 41.82, ["Neon"] = 2.63, ["Neon|Fly"] = 31.19, ["Neon|Ride"] = 23.62, ["Neon|Fly|Ride"] = 97.02, ["Mega"] = 22.05, ["Mega|Fly"] = 136.9, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 108.83}},
    ["rbxassetid://17059483392"] = {name = "Velociraptor", prices = {["default"] = 2.43, ["Fly"] = 20.91, ["Ride"] = 20.91, ["Fly|Ride"] = 140.04, ["Neon"] = 10.49, ["Neon|Ride"] = 23, ["Neon|Fly|Ride"] = 140.04, ["Mega"] = 114.19, ["Mega|Ride"] = 128.62, ["Mega|Fly|Ride"] = 418}},
    ["rbxassetid://16548686870"] = {name = "Hamster", prices = {["default"] = 10.08, ["Fly"] = 32.26, ["Ride"] = 19.69, ["Fly|Ride"] = 46.57, ["Neon"] = 42.25, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 124.69, ["Mega"] = 376.2, ["Mega|Ride"] = 338.39, ["Mega|Fly|Ride"] = 380.63}},
    ["rbxassetid://13883285383"] = {name = "Castle Hermit Crab", prices = {["default"] = 8.33, ["Ride"] = 39.38, ["Neon"] = 53.12, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 210, ["Mega|Ride"] = 170.63, ["Mega|Fly|Ride"] = 249.76}},
    ["rbxassetid://82240382561696"] = {name = "Cocoadile", prices = {["default"] = 2.1, ["Ride"] = 52.41, ["Neon"] = 2.6, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 18.77, ["Mega|Ride"] = 52.22, ["Mega|Fly|Ride"] = 215.94}},
    ["rbxassetid://74702714943302"] = {name = "Grave Owl", prices = {["default"] = 9.24, ["Ride"] = 26.22, ["Fly|Ride"] = 94.06, ["Neon"] = 26.25, ["Neon|Fly"] = 102.38, ["Neon|Ride"] = 45.93, ["Neon|Fly|Ride"] = 119.68, ["Mega"] = 141.08, ["Mega|Ride"] = 166.16, ["Mega|Fly|Ride"] = 256.03}},
    ["rbxassetid://97556530589327"] = {name = "Bison", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 6.25, ["Neon|Ride"] = 91.8, ["Neon|Fly|Ride"] = 108.55, ["Mega"] = 24.68, ["Mega|Ride"] = 56.67, ["Mega|Fly|Ride"] = 614.3}},
    ["rbxassetid://11694855214"] = {name = "Shetland Pony Dark Brown", prices = {["default"] = 2.1, ["Fly"] = 40.05, ["Ride"] = 15.74, ["Fly|Ride"] = 114.59, ["Neon"] = 5.66, ["Neon|Ride"] = 25.09, ["Neon|Fly|Ride"] = 105, ["Mega"] = 56.41, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 195.57}},
    ["rbxassetid://14398823196"] = {name = "Alpaca", prices = {["default"] = 1050, ["Ride"] = 1032.94, ["Fly|Ride"] = 1179.26, ["Neon|Fly|Ride"] = 4097.94, ["Mega|Fly|Ride"] = 14210.65}},
    ["rbxassetid://5721843716"] = {name = "Pterodactyl", prices = {["default"] = 2.1, ["Fly"] = 13.68, ["Ride"] = 15.75, ["Fly|Ride"] = 41.82, ["Neon"] = 12.75, ["Neon|Fly"] = 28.87, ["Neon|Ride"] = 28.23, ["Neon|Fly|Ride"] = 99.75, ["Mega|Fly|Ride"] = 129.94}},
    ["rbxassetid://82057257613990"] = {name = "Unicorn Ducky", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 15.75, ["Neon"] = 7.87, ["Neon|Ride"] = 23.61, ["Neon|Fly|Ride"] = 131.12, ["Mega"] = 65.83, ["Mega|Ride"] = 83.92, ["Mega|Fly|Ride"] = 214.43}},
    ["rbxassetid://4708551366"] = {name = "Frog", prices = {["default"] = 8.49, ["Fly"] = 23.63, ["Ride"] = 19.66, ["Fly|Ride"] = 51.19, ["Neon"] = 41.82, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 91.88, ["Mega|Ride"] = 832.13, ["Mega|Fly|Ride"] = 336.11}},
    ["rbxassetid://4800189682"] = {name = "Starfish", prices = {["default"] = 2.05, ["Fly"] = 40.74, ["Ride"] = 13.13, ["Fly|Ride"] = 32.81, ["Neon"] = 7.72, ["Neon|Fly"] = 41.79, ["Neon|Ride"] = 17.52, ["Neon|Fly|Ride"] = 59.84, ["Mega"] = 65.63, ["Mega|Ride"] = 97.34, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://16736753854"] = {name = "Candy Cane Snail", prices = {["default"] = 45.13, ["Ride"] = 85.32, ["Neon"] = 149.72, ["Neon|Ride"] = 338.63, ["Mega"] = 769.13, ["Mega|Ride"] = 981.85, ["Mega|Fly|Ride"] = 905.99}},
    ["rbxassetid://10393730410"] = {name = "Orca", prices = {["default"] = 2.1, ["Fly"] = 24.05, ["Ride"] = 21.63, ["Fly|Ride"] = 62.87, ["Neon"] = 4.65, ["Neon|Ride"] = 27.75, ["Mega"] = 77.42, ["Mega|Ride"] = 94.59, ["Mega|Fly|Ride"] = 209.01}},
    ["rbxassetid://111642509798043"] = {name = "Toxic Kaijunior", prices = {["default"] = 2.1, ["Fly"] = 73.5, ["Ride"] = 18.16, ["Fly|Ride"] = 65.63, ["Neon"] = 12.48, ["Neon|Fly"] = 146.31, ["Neon|Ride"] = 35.2, ["Neon|Fly|Ride"] = 140.04, ["Mega"] = 131.24, ["Mega|Ride"] = 237.22, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://14146181621"] = {name = "Tawny Frogmouth", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Fly|Ride"] = 65.58, ["Neon"] = 17.07, ["Neon|Fly"] = 62.36, ["Mega"] = 110.78}},
    ["rbxassetid://9474010501"] = {name = "Ribbon Seal", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 17.54, ["Fly|Ride"] = 40.77, ["Neon"] = 3.92, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 90.57, ["Mega"] = 43.07, ["Mega|Fly"] = 108.94, ["Mega|Ride"] = 69.27, ["Mega|Fly|Ride"] = 118.13}},
    ["rbxassetid://6776872152"] = {name = "Red Squirrel", prices = {["default"] = 14.76, ["Fly"] = 35.52, ["Ride"] = 16.84, ["Fly|Ride"] = 37.14, ["Neon|Ride"] = 119.14, ["Neon|Fly|Ride"] = 111.82, ["Mega"] = 835.97, ["Mega|Ride"] = 517.27, ["Mega|Fly|Ride"] = 375.16}},
    ["rbxassetid://84140820920420"] = {name = "Siamese Cat", prices = {["default"] = 761.25, ["Ride"] = 826.87, ["Fly|Ride"] = 866.25, ["Neon"] = 2015.99, ["Neon|Ride"] = 1837.5, ["Neon|Fly|Ride"] = 1935.94, ["Mega"] = 6966.7, ["Mega|Ride"] = 7663.68, ["Mega|Fly|Ride"] = 4818.63}},
    ["rbxassetid://3181727773"] = {name = "Bunny", prices = {["default"] = 2.05, ["Fly"] = 54.29, ["Ride"] = 13.9, ["Fly|Ride"] = 37.64, ["Neon"] = 3.93, ["Neon|Fly"] = 28.23, ["Neon|Ride"] = 16.69, ["Neon|Fly|Ride"] = 63.71, ["Mega"] = 31.29, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 135.48}},
    ["rbxassetid://17120012859"] = {name = "Praying Mantis", prices = {["default"] = 5.77, ["Ride"] = 53.29, ["Fly|Ride"] = 35.44, ["Neon"] = 52.5, ["Neon|Ride"] = 125.99, ["Neon|Fly|Ride"] = 209.01, ["Mega"] = 157.5, ["Mega|Ride"] = 265.59, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://4440866528"] = {name = "Turkey", prices = {["default"] = 68.18, ["Ride"] = 69.55, ["Fly|Ride"] = 154.74, ["Neon"] = 501.59, ["Neon|Ride"] = 397.57, ["Neon|Fly|Ride"] = 517.27, ["Mega"] = 2925.98, ["Mega|Fly|Ride"] = 1761.8}},
    ["rbxassetid://9287841987"] = {name = "Black Springer Spaniel", prices = {["default"] = 35.4, ["Ride"] = 90.57, ["Fly|Ride"] = 196.88, ["Neon"] = 135.85, ["Neon|Ride"] = 105, ["Mega"] = 656.25, ["Mega|Ride"] = 692.83}},
    ["rbxassetid://87613898139280"] = {name = "Ranger Beaver", prices = {["default"] = 10.44, ["Ride"] = 32.43, ["Fly|Ride"] = 209.01, ["Neon"] = 81.36, ["Neon|Ride"] = 137.94, ["Neon|Fly|Ride"] = 209.01, ["Mega"] = 418, ["Mega|Ride"] = 361.57, ["Mega|Fly|Ride"] = 445.16}},
    ["rbxassetid://88389663444803"] = {name = "Mirai Moth", prices = {["default"] = 32.69, ["Fly"] = 111.82, ["Ride"] = 108.98, ["Neon"] = 121.22, ["Neon|Ride"] = 354.51, ["Neon|Fly|Ride"] = 461.89, ["Mega"] = 320.82, ["Mega|Ride"] = 340.74, ["Mega|Fly|Ride"] = 538.79}},
    ["rbxassetid://128469688002747"] = {name = "Moonlight Moth", prices = {["default"] = 10.49, ["Ride"] = 65.58, ["Neon"] = 161.54, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 525, ["Mega"] = 656.15, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 769.79}},
    ["rbxassetid://13936753561"] = {name = "Dylan", prices = {["default"] = 3.63}},
    ["rbxassetid://10606175827"] = {name = "Koi Carp", prices = {["default"] = 7.86, ["Ride"] = 27.57, ["Fly|Ride"] = 59.07, ["Neon"] = 21.04, ["Neon|Ride"] = 62.66, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 243.34, ["Mega|Ride"] = 208.69, ["Mega|Fly|Ride"] = 237.34}},
    ["rbxassetid://84529929751558"] = {name = "Old King Coal", prices = {["default"] = 2.1, ["Ride"] = 96.93, ["Neon"] = 11.82, ["Mega"] = 367.5, ["Mega|Fly|Ride"] = 940.47}},
    ["rbxassetid://11706110842"] = {name = "Snowball Pet", prices = {["default"] = 45.87, ["Fly"] = 416.95, ["Ride"] = 59.01, ["Fly|Ride"] = 105, ["Neon"] = 279.01, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 216.57, ["Mega"] = 704.66, ["Mega|Ride"] = 628.69, ["Mega|Fly|Ride"] = 628.26}},
    ["rbxassetid://6404812664"] = {name = "Ladybug", prices = {["default"] = 3.42, ["Fly"] = 15.69, ["Ride"] = 14.11, ["Fly|Ride"] = 32.42, ["Neon"] = 20.62, ["Neon|Fly"] = 26.24, ["Neon|Ride"] = 22.29, ["Neon|Fly|Ride"] = 50.7, ["Mega"] = 328.13, ["Mega|Ride"] = 254.08, ["Mega|Fly|Ride"] = 223.12}},
    ["rbxassetid://95046891836017"] = {name = "Clover Cow", prices = {["default"] = 3.81, ["Ride"] = 23, ["Fly|Ride"] = 83.94, ["Neon"] = 16.79, ["Neon|Fly"] = 2309.37, ["Neon|Ride"] = 23.87, ["Neon|Fly|Ride"] = 90.96, ["Mega"] = 105, ["Mega|Fly"] = 301.45, ["Mega|Ride"] = 160.94, ["Mega|Fly|Ride"] = 258.07}},
    ["rbxassetid://123759251940984"] = {name = "Oakee Knight", prices = {["default"] = 2.1, ["Neon"] = 7.62, ["Neon|Ride"] = 197.46, ["Mega"] = 138.58}},
    ["rbxassetid://9287842106"] = {name = "Brown Springer Spaniel", prices = {["default"] = 38.8, ["Fly"] = 83.62, ["Ride"] = 39.64, ["Fly|Ride"] = 73.34, ["Neon"] = 112.65, ["Neon|Ride"] = 521.45, ["Neon|Fly|Ride"] = 500.54, ["Mega"] = 835.97, ["Mega|Ride"] = 752.38, ["Mega|Fly|Ride"] = 681.19}},
    ["rbxassetid://83890934284839"] = {name = "Zeopod", prices = {["default"] = 2.1, ["Ride"] = 45.94, ["Neon"] = 13.13, ["Neon|Fly"] = 145.69, ["Neon|Fly|Ride"] = 140.04, ["Mega"] = 99.31, ["Mega|Ride"] = 208.11}},
    ["rbxassetid://107096792267421"] = {name = "General Sheepdog", prices = {["default"] = 5.96, ["Ride"] = 276.94, ["Neon"] = 52.49, ["Neon|Ride"] = 154.74, ["Neon|Fly|Ride"] = 292.6, ["Mega"] = 262.5, ["Mega|Ride"] = 1151.07, ["Mega|Fly|Ride"] = 1078.49}},
    ["rbxassetid://5721844511"] = {name = "Woolly Mammoth", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 15.74, ["Fly|Ride"] = 70.03, ["Neon"] = 10.8, ["Neon|Ride"] = 39.73, ["Neon|Fly|Ride"] = 131.25, ["Mega|Ride"] = 167.35, ["Mega|Fly|Ride"] = 252.9}},
    ["rbxassetid://8143039445"] = {name = "Summer Walrus", prices = {["default"] = 6.57, ["Fly"] = 52.5, ["Ride"] = 23.59, ["Neon"] = 91.88, ["Neon|Ride"] = 418, ["Mega"] = 308.32, ["Mega|Ride"] = 150.12, ["Mega|Fly|Ride"] = 417.38}},
    ["rbxassetid://136696735147963"] = {name = "Chilling Spider", prices = {["default"] = 2.88, ["Ride"] = 129.31, ["Neon"] = 28.23, ["Neon|Ride"] = 108.55, ["Neon|Fly|Ride"] = 209.01, ["Mega"] = 140.6, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 312.45}},
    ["rbxassetid://133768672320906"] = {name = "Catte", prices = {["default"] = 32.81, ["Fly"] = 91.88, ["Ride"] = 71.61, ["Neon"] = 140.04, ["Neon|Ride"] = 209.01, ["Mega"] = 835.97, ["Mega|Ride"] = 1253.97, ["Mega|Fly|Ride"] = 866.25}},
    ["rbxassetid://12139319231"] = {name = "Feesh", prices = {["default"] = 16.44, ["Ride"] = 90.61, ["Neon"] = 110.93, ["Neon|Ride"] = 590.63, ["Neon|Fly|Ride"] = 385.67, ["Mega"] = 322.18, ["Mega|Ride"] = 769.12}},
    ["rbxassetid://13685039170"] = {name = "Lobster", prices = {["default"] = 2.1, ["Ride"] = 105, ["Fly|Ride"] = 70.03, ["Neon"] = 108.45, ["Mega"] = 428.4, ["Mega|Ride"] = 1541.52, ["Mega|Fly|Ride"] = 1671.94}},
    ["rbxassetid://87668315398037"] = {name = "Mecha R4BBIT", prices = {["default"] = 10.43, ["Ride"] = 105, ["Fly|Ride"] = 262.5, ["Neon"] = 59.07, ["Neon|Ride"] = 282.19, ["Neon|Fly|Ride"] = 279.01, ["Mega"] = 511.88, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 912.27}},
    ["rbxassetid://120262676323297"] = {name = "Kelp Hunter", prices = {["default"] = 5.94, ["Neon"] = 50.17, ["Mega"] = 835.97}},
    ["rbxassetid://12403864254"] = {name = "Gorilla", prices = {["default"] = 2.1, ["Fly"] = 24.9, ["Ride"] = 19, ["Fly|Ride"] = 52.5, ["Neon"] = 3.63, ["Neon|Fly"] = 52.5, ["Neon|Ride"] = 21.77, ["Neon|Fly|Ride"] = 59.07, ["Mega"] = 47.95, ["Mega|Ride"] = 39.56, ["Mega|Fly|Ride"] = 170.63}},
    ["rbxassetid://124908510040897"] = {name = "Mistletroll", prices = {["default"] = 5.24, ["Ride"] = 29.54, ["Neon"] = 31.29, ["Neon|Fly"] = 461.89, ["Neon|Ride"] = 110.15, ["Neon|Fly|Ride"] = 164.07, ["Mega"] = 114.6, ["Mega|Ride"] = 236.25, ["Mega|Fly|Ride"] = 558.02}},
    ["rbxassetid://11189235896"] = {name = "Persian Cat", prices = {["default"] = 2.1, ["Fly"] = 28.23, ["Ride"] = 14.43, ["Fly|Ride"] = 45.94, ["Neon"] = 5.3, ["Neon|Fly"] = 32.41, ["Neon|Ride"] = 25.3, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 42.39, ["Mega|Ride"] = 87.99, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://14457148635"] = {name = "Magma Snail", prices = {["default"] = 2.39, ["Fly"] = 59.07, ["Ride"] = 23.08, ["Neon"] = 15.68, ["Neon|Ride"] = 87.76, ["Neon|Fly|Ride"] = 259.17, ["Mega"] = 189.05, ["Mega|Ride"] = 137.82, ["Mega|Fly|Ride"] = 308.32}},
    ["rbxassetid://11694853423"] = {name = "Shetland Pony White", prices = {["default"] = 2.61, ["Ride"] = 27.57, ["Fly|Ride"] = 99.75, ["Neon|Ride"] = 142.04, ["Mega"] = 418, ["Mega|Fly|Ride"] = 973.91}},
    ["rbxassetid://4621220568"] = {name = "Rat", prices = {["default"] = 5.81, ["Fly"] = 19.67, ["Ride"] = 19.69, ["Fly|Ride"] = 53.82, ["Neon"] = 15.44, ["Neon|Ride"] = 33.45, ["Neon|Fly|Ride"] = 97.12, ["Mega"] = 231.77, ["Mega|Ride"] = 174.57, ["Mega|Fly|Ride"] = 278.25}},
    ["rbxassetid://8938702150"] = {name = "Pine Marten", prices = {["default"] = 2.1, ["Fly"] = 33.72, ["Ride"] = 15.69, ["Fly|Ride"] = 59.57, ["Neon"] = 15.67, ["Neon|Ride"] = 460.73, ["Mega"] = 166.56, ["Mega|Ride"] = 124.69, ["Mega|Fly|Ride"] = 488.01}},
    ["rbxassetid://120359009390464"] = {name = "Turtle Doves", prices = {["default"] = 3.92, ["Fly"] = 918.75, ["Ride"] = 56.44, ["Neon"] = 16.23, ["Neon|Fly"] = 41.99, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 200.92, ["Mega"] = 281.32, ["Mega|Ride"] = 305.82, ["Mega|Fly|Ride"] = 290.07}},
    ["rbxassetid://71032455578324"] = {name = "Chihuahua", prices = {["default"] = 10.44, ["Ride"] = 52.5, ["Fly|Ride"] = 277.97, ["Neon"] = 72.19, ["Neon|Ride"] = 182.44, ["Neon|Fly|Ride"] = 346.42, ["Mega"] = 275.63, ["Mega|Fly"] = 976, ["Mega|Ride"] = 328.13, ["Mega|Fly|Ride"] = 444.57}},
    ["rbxassetid://11505487641"] = {name = "Ram", prices = {["default"] = 49.22, ["Fly"] = 184.77, ["Ride"] = 85.32, ["Fly|Ride"] = 91.88, ["Neon"] = 209.01, ["Neon|Ride"] = 265.43, ["Neon|Fly|Ride"] = 369.52, ["Mega"] = 1232.05, ["Mega|Ride"] = 997.5, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://117821626163847"] = {name = "Chanekeh", prices = {["default"] = 2.05, ["Ride"] = 19.34, ["Fly|Ride"] = 65.63, ["Neon"] = 2.49, ["Neon|Ride"] = 28.23, ["Mega"] = 20.1, ["Mega|Ride"] = 69.28, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://14266737982"] = {name = "Cassowary", prices = {["default"] = 3.63, ["Ride"] = 131.25, ["Neon"] = 49.51, ["Mega"] = 312.38, ["Mega|Ride"] = 404.41, ["Mega|Fly|Ride"] = 835.97}},
    ["rbxassetid://13693650831"] = {name = "Leopard Shark", prices = {["default"] = 46.18, ["Ride"] = 115.5, ["Neon"] = 159.47, ["Neon|Ride"] = 277.14, ["Neon|Fly|Ride"] = 614.44, ["Mega|Fly|Ride"] = 1253.97}},
    ["rbxassetid://100909868233186"] = {name = "Kappakid", prices = {["default"] = 5.58, ["Fly"] = 190.32, ["Ride"] = 32.08, ["Fly|Ride"] = 126, ["Neon"] = 24.97, ["Neon|Ride"] = 59.57, ["Neon|Fly|Ride"] = 140.04, ["Mega"] = 156.19, ["Mega|Ride"] = 249.37, ["Mega|Fly|Ride"] = 308.27}},
    ["rbxassetid://127061844219486"] = {name = "Patchy Bear", prices = {["default"] = 2.1, ["Fly"] = 157.5, ["Ride"] = 55.89, ["Fly|Ride"] = 79.38, ["Neon"] = 3.93, ["Neon|Ride"] = 20.88, ["Mega"] = 20.96, ["Mega|Fly"] = 104.51, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 118.68}},
    ["rbxassetid://6998402749"] = {name = "Merhorse", prices = {["default"] = 2.1, ["Fly"] = 23.62, ["Ride"] = 14.44, ["Fly|Ride"] = 32.8, ["Neon"] = 10.89, ["Neon|Fly"] = 25.41, ["Neon|Ride"] = 34.85, ["Neon|Fly|Ride"] = 83.62, ["Mega"] = 104.51, ["Mega|Ride"] = 140.04, ["Mega|Fly|Ride"] = 209}},
    ["rbxassetid://3181727196"] = {name = "Beaver", prices = {["default"] = 2.05, ["Fly"] = 12.55, ["Ride"] = 13.12, ["Neon"] = 2.49, ["Neon|Fly"] = 92.39, ["Neon|Ride"] = 15.69, ["Neon|Fly|Ride"] = 87.25, ["Mega"] = 82, ["Mega|Ride"] = 69.55, ["Mega|Fly|Ride"] = 120.18}},
    ["rbxassetid://10377935981"] = {name = "Badger", prices = {["default"] = 2.1, ["Ride"] = 14.67, ["Fly|Ride"] = 90.92, ["Neon"] = 3.93, ["Neon|Fly"] = 56.45, ["Neon|Ride"] = 19.67, ["Neon|Fly|Ride"] = 49.13, ["Mega"] = 35.05, ["Mega|Fly"] = 168, ["Mega|Ride"] = 61.69, ["Mega|Fly|Ride"] = 131.14}},
    ["rbxassetid://118143096743818"] = {name = "Granny Wolf", prices = {["default"] = 2.05, ["Neon"] = 2.1, ["Neon|Ride"] = 41.82, ["Mega"] = 19.69, ["Mega|Ride"] = 104.51, ["Mega|Fly|Ride"] = 255.94}},
    ["rbxassetid://18819382634"] = {name = "Singularity Beetle", prices = {["default"] = 3.92, ["Ride"] = 157.5, ["Fly|Ride"] = 355.3, ["Neon"] = 21.98, ["Neon|Fly"] = 140.04, ["Neon|Ride"] = 40.43, ["Neon|Fly|Ride"] = 626.99, ["Mega"] = 207.38, ["Mega|Ride"] = 292.6, ["Mega|Fly|Ride"] = 705.48}},
    ["rbxassetid://13664716167"] = {name = "Ostrich", prices = {["default"] = 7.44, ["Ride"] = 26.25, ["Fly|Ride"] = 83.62, ["Neon"] = 74.46, ["Neon|Ride"] = 94.59, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 362.61, ["Mega|Ride"] = 417.99, ["Mega|Fly|Ride"] = 364.88}},
    ["rbxassetid://3710822879"] = {name = "Penguin", prices = {["default"] = 5.25, ["Fly"] = 15.74, ["Ride"] = 18.8, ["Fly|Ride"] = 37.43, ["Neon"] = 41.7, ["Neon|Fly"] = 105.09, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 103.69, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://12778628745"] = {name = "Chef Gorilla", prices = {["default"] = 59.07, ["Ride"] = 98.22, ["Fly|Ride"] = 262.49, ["Neon"] = 538.13, ["Neon|Ride"] = 522.5, ["Mega"] = 3079.55, ["Mega|Ride"] = 1951.99}},
    ["rbxassetid://138841259551372"] = {name = "Vermilion Butterfly", prices = {["default"] = 10.32, ["Ride"] = 39.89, ["Neon"] = 65.63, ["Neon|Fly"] = 125.41, ["Mega"] = 607.03, ["Mega|Fly"] = 641.62, ["Mega|Ride"] = 575.77, ["Mega|Fly|Ride"] = 1020.48}},
    ["rbxassetid://3181727125"] = {name = "Snow Puma", prices = {["default"] = 2.05, ["Fly"] = 20.79, ["Ride"] = 16.7, ["Fly|Ride"] = 54.33, ["Neon"] = 2.61, ["Neon|Fly"] = 41.82, ["Neon|Ride"] = 19.85, ["Neon|Fly|Ride"] = 33.32, ["Mega"] = 56.45, ["Mega|Ride"] = 104.51, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://3181728160"] = {name = "Shiba Inu", prices = {["default"] = 2.05, ["Fly"] = 12.55, ["Ride"] = 13.11, ["Fly|Ride"] = 21.72, ["Neon"] = 3.96, ["Neon|Fly"] = 26.14, ["Neon|Ride"] = 16.73, ["Neon|Fly|Ride"] = 41.95, ["Mega"] = 39.34, ["Mega|Ride"] = 54.51, ["Mega|Fly|Ride"] = 94.5}},
    ["rbxassetid://3261465893"] = {name = "Blue Dog", prices = {["default"] = 366.85, ["Ride"] = 426.5, ["Fly|Ride"] = 488.57, ["Neon|Fly|Ride"] = 1794.34}},
    ["rbxassetid://15504846154"] = {name = "Eggnog Hare", prices = {["default"] = 11.8, ["Ride"] = 23, ["Fly|Ride"] = 72.19, ["Neon"] = 44.65, ["Neon|Ride"] = 210, ["Mega"] = 605.04, ["Mega|Ride"] = 369.52, ["Mega|Fly|Ride"] = 1253.97}},
    ["rbxassetid://4708551244"] = {name = "Dingo", prices = {["default"] = 2.05, ["Fly"] = 28.23, ["Ride"] = 17.07, ["Fly|Ride"] = 26.25, ["Neon"] = 11.5, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 39.3, ["Mega"] = 62.22, ["Mega|Ride"] = 47.66, ["Mega|Fly|Ride"] = 91.24}},
    ["rbxassetid://140434791311540"] = {name = "French Bulldog", prices = {["default"] = 57.66, ["Ride"] = 104.99, ["Fly|Ride"] = 270.93, ["Neon"] = 155.49, ["Neon|Ride"] = 292.62, ["Neon|Fly|Ride"] = 349.02, ["Mega"] = 881.53, ["Mega|Ride"] = 708.75, ["Mega|Fly|Ride"] = 987}},
    ["rbxassetid://5067924710"] = {name = "Monkey", prices = {["default"] = 2.1, ["Fly"] = 15.79, ["Ride"] = 13.13, ["Fly|Ride"] = 52.75, ["Neon"] = 4.94, ["Neon|Fly"] = 68.98, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 77.38, ["Mega"] = 72.37, ["Mega|Fly"] = 167.21, ["Mega|Ride"] = 92.64, ["Mega|Fly|Ride"] = 182.43}},
    ["rbxassetid://73677246948616"] = {name = "Black Tiger", prices = {["default"] = 2.05, ["Ride"] = 61.66, ["Fly|Ride"] = 1312.5, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 281.29, ["Mega"] = 18.04, ["Mega|Fly"] = 90.92, ["Mega|Ride"] = 56.39, ["Mega|Fly|Ride"] = 261.18}},
    ["rbxassetid://17662893972"] = {name = "Pretty Pony", prices = {["default"] = 49.3, ["Fly"] = 144.38, ["Ride"] = 82.25, ["Neon"] = 174.41, ["Neon|Fly"] = 450.39, ["Neon|Ride"] = 203.44, ["Neon|Fly|Ride"] = 314.9, ["Mega"] = 558.02, ["Mega|Ride"] = 700.88, ["Mega|Fly|Ride"] = 771.75}},
    ["rbxassetid://16722908853"] = {name = "Dotted Eggy", prices = {["default"] = 2.1, ["Ride"] = 41.82, ["Neon"] = 6.12, ["Neon|Ride"] = 54.34, ["Mega"] = 62.36, ["Mega|Ride"] = 92.39, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://3409443896"] = {name = "Wild Boar", prices = {["default"] = 31.79, ["Fly"] = 140.04, ["Ride"] = 56.44, ["Fly|Ride"] = 206.92, ["Neon"] = 104.66, ["Neon|Ride"] = 196.88, ["Mega|Ride"] = 1671.94, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://12432807176"] = {name = "Possum", prices = {["default"] = 3.68, ["Ride"] = 114.33, ["Neon"] = 45.7, ["Neon|Ride"] = 66.94, ["Mega"] = 164.07, ["Mega|Ride"] = 529.8, ["Mega|Fly|Ride"] = 396.58}},
    ["rbxassetid://94550121082603"] = {name = "Lionfish", prices = {["default"] = 2.1, ["Fly"] = 70.03, ["Ride"] = 18.82, ["Neon"] = 9.59, ["Neon|Ride"] = 171.82, ["Neon|Fly|Ride"] = 406.88, ["Mega"] = 138.02, ["Mega|Ride"] = 569.63, ["Mega|Fly|Ride"] = 519.75}},
    ["rbxassetid://15096097714"] = {name = "Evil Rock", prices = {["default"] = 10.19, ["Ride"] = 28.23, ["Neon"] = 399.27, ["Mega"] = 2089.91, ["Mega|Ride"] = 2607.94, ["Mega|Fly|Ride"] = 1232.05}},
    ["rbxassetid://117664495619345"] = {name = "Fire Foal", prices = {["default"] = 2.1, ["Fly"] = 104.51, ["Ride"] = 104.51, ["Fly|Ride"] = 240.19, ["Neon"] = 6.29, ["Neon|Ride"] = 26.24, ["Neon|Fly|Ride"] = 127.76, ["Mega"] = 44.63, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 273.79}},
    ["rbxassetid://8938701683"] = {name = "Red Cardinal", prices = {["default"] = 2.05, ["Fly"] = 26.78, ["Ride"] = 22.99, ["Fly|Ride"] = 72.17, ["Neon"] = 6.66, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 77.34, ["Mega"] = 304.85, ["Mega|Fly|Ride"] = 281.54}},
    ["rbxassetid://12489700965"] = {name = "Tarsier", prices = {["default"] = 6.92, ["Ride"] = 19.98, ["Fly|Ride"] = 140.04, ["Neon"] = 65.63, ["Neon|Ride"] = 82.25, ["Neon|Fly|Ride"] = 230.95, ["Mega"] = 418, ["Mega|Ride"] = 433.32, ["Mega|Fly|Ride"] = 465.94}},
    ["rbxassetid://11765322595"] = {name = "Gingerbread Reindeer", prices = {["default"] = 30.44, ["Fly"] = 83.62, ["Ride"] = 65.63, ["Fly|Ride"] = 74.8, ["Neon"] = 139.13, ["Neon|Ride"] = 131.08, ["Neon|Fly|Ride"] = 305.12, ["Mega"] = 501.36, ["Mega|Ride"] = 677.81, ["Mega|Fly|Ride"] = 816.38}},
    ["rbxassetid://16382424275"] = {name = "Nautilus", prices = {["default"] = 31.37, ["Fly"] = 57.75, ["Ride"] = 32.79, ["Fly|Ride"] = 47.25, ["Neon"] = 82.61, ["Neon|Ride"] = 98.22, ["Neon|Fly|Ride"] = 231.94, ["Mega"] = 393.75, ["Mega|Ride"] = 349.02, ["Mega|Fly|Ride"] = 354.24}},
    ["rbxassetid://93997399823425"] = {name = "Chocolate Dutch Guinea Pig", prices = {["default"] = 55.08, ["Fly"] = 196.88, ["Ride"] = 102.52, ["Fly|Ride"] = 225.72, ["Neon"] = 284.81, ["Neon|Fly"] = 480.21, ["Neon|Ride"] = 351.04, ["Neon|Fly|Ride"] = 472.5, ["Mega"] = 1050, ["Mega|Ride"] = 1302, ["Mega|Fly|Ride"] = 1123.5}},
    ["rbxassetid://75866760046580"] = {name = "Skelebat", prices = {["default"] = 2.1, ["Ride"] = 23.61, ["Fly|Ride"] = 262.5, ["Neon"] = 10.5, ["Neon|Ride"] = 140.04, ["Neon|Fly|Ride"] = 313.48, ["Mega"] = 154.74, ["Mega|Ride"] = 154.7, ["Mega|Fly|Ride"] = 262.14}},
    ["rbxassetid://111661922676557"] = {name = "Momma Moose", prices = {["default"] = 3.93, ["Ride"] = 28.88, ["Fly|Ride"] = 118.13, ["Neon"] = 25.09, ["Neon|Ride"] = 41.77, ["Neon|Fly|Ride"] = 140.04, ["Mega"] = 140.03, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 261.26}},
    ["rbxassetid://17059860310"] = {name = "Elasmosaurus", prices = {["default"] = 8.49, ["Fly"] = 65.63, ["Ride"] = 31.77, ["Fly|Ride"] = 157.5, ["Neon"] = 137.82, ["Neon|Ride"] = 73.13, ["Neon|Fly|Ride"] = 163.06, ["Mega"] = 446.25, ["Mega|Ride"] = 418, ["Mega|Fly|Ride"] = 445.82}},
    ["rbxassetid://10306934599"] = {name = "Camel", prices = {["default"] = 2.05, ["Fly"] = 15.75, ["Ride"] = 14.49, ["Fly|Ride"] = 28.23, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 12.58, ["Neon|Fly|Ride"] = 41.77, ["Mega"] = 18.36, ["Mega|Fly"] = 70.03, ["Mega|Ride"] = 33.46, ["Mega|Fly|Ride"] = 71.91}},
    ["rbxassetid://13104107016"] = {name = "Puffer Fish", prices = {["default"] = 65.63, ["Fly"] = 140.04, ["Ride"] = 54.69, ["Fly|Ride"] = 279.01, ["Neon"] = 279.01, ["Neon|Fly"] = 2368.92, ["Neon|Ride"] = 263.34, ["Neon|Fly|Ride"] = 525, ["Mega"] = 822.39, ["Mega|Ride"] = 897.63, ["Mega|Fly|Ride"] = 885.94}},
    ["rbxassetid://17183022910"] = {name = "Mole", prices = {["default"] = 2.1, ["Fly"] = 20.91, ["Ride"] = 20.81, ["Fly|Ride"] = 89.25, ["Neon"] = 3.14, ["Neon|Fly|Ride"] = 69.29, ["Mega"] = 84.84, ["Mega|Fly"] = 111.82, ["Mega|Ride"] = 88.19, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://5721844051"] = {name = "Stegosaurus", prices = {["default"] = 2.1, ["Fly"] = 28.23, ["Ride"] = 15.74, ["Fly|Ride"] = 62.71, ["Neon"] = 22.35, ["Neon|Ride"] = 37.62, ["Neon|Fly|Ride"] = 140.04, ["Mega"] = 116.82, ["Mega|Ride"] = 418, ["Mega|Fly|Ride"] = 597.19}},
    ["rbxassetid://114921997566126"] = {name = "S'mores Raccoon", prices = {["default"] = 57.74, ["Fly"] = 167.22, ["Ride"] = 98.44, ["Fly|Ride"] = 232.32, ["Neon"] = 196.88, ["Neon|Ride"] = 314.44, ["Neon|Fly|Ride"] = 361.05, ["Mega"] = 931.88, ["Mega|Ride"] = 892.5, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://93038040448121"] = {name = "Nurse Shark", prices = {["default"] = 2.1, ["Ride"] = 28.18, ["Neon"] = 3.75, ["Neon|Ride"] = 1393.98, ["Mega"] = 33.78, ["Mega|Ride"] = 85.31, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://13936750528"] = {name = "River", prices = {["default"] = 5.24}},
    ["rbxassetid://103142927308458"] = {name = "Black-Footed Ferret", prices = {["default"] = 2.1, ["Ride"] = 32.82, ["Fly|Ride"] = 208.93, ["Neon"] = 6.57, ["Neon|Ride"] = 30.4, ["Neon|Fly|Ride"] = 125.4, ["Mega"] = 36.11, ["Mega|Fly"] = 116, ["Mega|Ride"] = 90.48, ["Mega|Fly|Ride"] = 162.65}},
    ["rbxassetid://3199974219"] = {name = "Pet Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13803784751"] = {name = "Happy Clam", prices = {["default"] = 125.41, ["Ride"] = 170.63, ["Fly|Ride"] = 223.13, ["Neon"] = 501.58, ["Neon|Ride"] = 599.82, ["Neon|Fly|Ride"] = 735, ["Mega"] = 2089.91, ["Mega|Ride"] = 2798.39, ["Mega|Fly|Ride"] = 2244.34}},
    ["rbxassetid://13665210525"] = {name = "Warthog", prices = {["default"] = 3.67, ["Ride"] = 21, ["Neon"] = 18.38, ["Neon|Ride"] = 61.69, ["Mega"] = 171.67, ["Mega|Ride"] = 294.41, ["Mega|Fly|Ride"] = 249.33}},
    ["rbxassetid://18515939072"] = {name = "Black Marlin", prices = {["default"] = 2.1, ["Neon"] = 3.87, ["Neon|Ride"] = 26.23, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 33.45, ["Mega|Ride"] = 77.34, ["Mega|Fly|Ride"] = 259.17}},
    ["rbxassetid://16075008092"] = {name = "Fanghorn Tortoise", prices = {["default"] = 3.54, ["Ride"] = 35.44, ["Neon"] = 12.74, ["Neon|Ride"] = 124.37, ["Neon|Fly|Ride"] = 154.74, ["Mega"] = 853.13, ["Mega|Ride"] = 626.99, ["Mega|Fly|Ride"] = 616.62}},
    ["rbxassetid://8566684181"] = {name = "Giant Black Scarab", prices = {["default"] = 10.5, ["Fly"] = 74.21, ["Ride"] = 17.34, ["Fly|Ride"] = 32.82, ["Neon"] = 63, ["Neon|Fly|Ride"] = 269.61, ["Mega"] = 230.95, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 538.13}},
    ["rbxassetid://118691035196137"] = {name = "Shiver Wolf", prices = {["default"] = 14.36, ["Ride"] = 92.38, ["Fly|Ride"] = 131.25, ["Neon"] = 98.44, ["Neon|Ride"] = 154.74, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 538.13, ["Mega|Ride"] = 583.49, ["Mega|Fly|Ride"] = 616.87}},
    ["rbxassetid://3743735223"] = {name = "Brown Bear", prices = {["default"] = 129.62, ["Fly"] = 228.64, ["Ride"] = 179.82, ["Fly|Ride"] = 183.72, ["Neon"] = 620.46, ["Neon|Ride"] = 548.63, ["Neon|Fly|Ride"] = 538.13, ["Mega|Fly|Ride"] = 3065.9}},
    ["rbxassetid://3934251801"] = {name = "Sloth", prices = {["default"] = 7.54, ["Fly"] = 14.42, ["Ride"] = 16.92, ["Fly|Ride"] = 40.05, ["Neon"] = 40.68, ["Neon|Ride"] = 36.74, ["Neon|Fly|Ride"] = 63.48, ["Mega|Ride"] = 418, ["Mega|Fly|Ride"] = 354.38}},
    ["rbxassetid://12139338880"] = {name = "Frogspawn", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 23.59, ["Neon"] = 8.77, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 145.25, ["Mega|Ride"] = 132.56, ["Mega|Fly|Ride"] = 214.08}},
    ["rbxassetid://8070926551"] = {name = "Snow Leopard", prices = {["default"] = 8.33, ["Fly"] = 230.95, ["Ride"] = 53.82, ["Fly|Ride"] = 167.22, ["Neon"] = 27.24, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 796.73, ["Mega|Ride"] = 505.77, ["Mega|Fly|Ride"] = 1265.25}},
    ["rbxassetid://76712147705770"] = {name = "Tuxedo Cat", prices = {["default"] = 29.51, ["Ride"] = 59.14, ["Fly|Ride"] = 124.69, ["Neon"] = 162.1, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 642.67, ["Mega|Fly"] = 976, ["Mega|Ride"] = 742.88, ["Mega|Fly|Ride"] = 851.69}},
    ["rbxassetid://15685468962"] = {name = "Tasmanian Devil", prices = {["default"] = 9.18, ["Fly"] = 65.63, ["Ride"] = 76.23, ["Neon"] = 127.32, ["Neon|Ride"] = 209.01, ["Mega"] = 385.56, ["Mega|Ride"] = 638.48, ["Mega|Fly|Ride"] = 729.39}},
    ["rbxassetid://123288277753363"] = {name = "Tri-horned Treehopper", prices = {["default"] = 178.69, ["Ride"] = 367.5, ["Fly|Ride"] = 459.38, ["Neon"] = 1044.96, ["Neon|Ride"] = 1181.25, ["Neon|Fly|Ride"] = 1226.79, ["Mega|Fly|Ride"] = 5637.53}},
    ["rbxassetid://6060987821"] = {name = "Yeti", prices = {["default"] = 21, ["Fly"] = 140.04, ["Ride"] = 36.75, ["Fly|Ride"] = 70.03, ["Neon"] = 200.92, ["Neon|Ride"] = 184.77, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 1195.69, ["Mega|Ride"] = 519.75, ["Mega|Fly|Ride"] = 626.99}},
    ["rbxassetid://9549841158"] = {name = "Zebra", prices = {["default"] = 2.05, ["Fly"] = 16.67, ["Ride"] = 13, ["Fly|Ride"] = 31.5, ["Neon"] = 2.1, ["Neon|Ride"] = 15.68, ["Neon|Fly|Ride"] = 26.25, ["Mega"] = 24.94, ["Mega|Fly"] = 33.46, ["Mega|Ride"] = 37.14, ["Mega|Fly|Ride"] = 108.74}},
    ["rbxassetid://13883282884"] = {name = "Hermit Crab", prices = {["default"] = 2.1, ["Ride"] = 56.44, ["Neon"] = 6.55, ["Neon|Ride"] = 39.15, ["Mega"] = 108.54, ["Mega|Ride"] = 98.36, ["Mega|Fly|Ride"] = 461.35}},
    ["rbxassetid://92626539723202"] = {name = "Sea Angel", prices = {["default"] = 2.63, ["Ride"] = 62.98, ["Neon"] = 12.06, ["Neon|Ride"] = 77.38, ["Neon|Fly|Ride"] = 1181.25, ["Mega"] = 83.99, ["Mega|Fly"] = 299.92, ["Mega|Ride"] = 275.89, ["Mega|Fly|Ride"] = 342.57}},
    ["rbxassetid://15848329383"] = {name = "Jellyfish", prices = {["default"] = 344.54, ["Fly"] = 393.75, ["Ride"] = 367.5, ["Fly|Ride"] = 486.94, ["Neon"] = 1504.75, ["Neon|Ride"] = 1693.93, ["Neon|Fly|Ride"] = 1378.13, ["Mega|Fly|Ride"] = 4593.75}},
    ["rbxassetid://5721843846"] = {name = "Sabertooth", prices = {["default"] = 2.1, ["Fly"] = 70.03, ["Ride"] = 15.69, ["Fly|Ride"] = 36.59, ["Neon"] = 18.47, ["Neon|Ride"] = 44.63, ["Neon|Fly|Ride"] = 74.53, ["Mega|Ride"] = 229.69, ["Mega|Fly|Ride"] = 457.65}},
    ["rbxassetid://9475753090"] = {name = "Albatross", prices = {["default"] = 3.93, ["Fly"] = 18.79, ["Ride"] = 15.74, ["Fly|Ride"] = 52.26, ["Neon"] = 46.2, ["Neon|Fly"] = 108.55, ["Neon|Ride"] = 28.23, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 415.91, ["Mega|Ride"] = 697.01, ["Mega|Fly|Ride"] = 224.44}},
    ["rbxassetid://96894173636082"] = {name = "Clementine Owl", prices = {["default"] = 3.51, ["Fly"] = 26.25, ["Ride"] = 22.42, ["Fly|Ride"] = 103.93, ["Neon"] = 11.82, ["Neon|Fly"] = 70.03, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 98.22, ["Mega"] = 129.57, ["Mega|Ride"] = 196.87, ["Mega|Fly|Ride"] = 274.32}},
    ["rbxassetid://10318105683"] = {name = "Orange Butterfly", prices = {["default"] = 23.33, ["Fly"] = 41.82, ["Ride"] = 28.23, ["Fly|Ride"] = 56.45, ["Neon"] = 91.88, ["Neon|Ride"] = 125.41, ["Neon|Fly|Ride"] = 146.31, ["Mega"] = 940.47, ["Mega|Ride"] = 833.88, ["Mega|Fly|Ride"] = 613.47}},
    ["rbxassetid://15937689999"] = {name = "Rattlesnake", prices = {["default"] = 2.1, ["Fly"] = 315, ["Ride"] = 62.92, ["Fly|Ride"] = 42, ["Neon"] = 9.08, ["Neon|Ride"] = 114.19, ["Neon|Fly|Ride"] = 210, ["Mega"] = 81.51, ["Mega|Fly"] = 262.5, ["Mega|Fly|Ride"] = 596.54}},
    ["rbxassetid://10971808447"] = {name = "Evil Basilisk", prices = {["default"] = 6.57, ["Fly"] = 20.9, ["Ride"] = 26.25, ["Fly|Ride"] = 78.75, ["Neon"] = 57.37, ["Neon|Ride"] = 132.69, ["Mega"] = 697.01, ["Mega|Ride"] = 319.77, ["Mega|Fly|Ride"] = 780.94}},
    ["rbxassetid://99104623628550"] = {name = "Snorgle", prices = {["default"] = 2.05, ["Fly"] = 28.23, ["Ride"] = 25.47, ["Fly|Ride"] = 60.62, ["Neon"] = 3.54, ["Neon|Ride"] = 17.73, ["Mega"] = 31.89, ["Mega|Ride"] = 140.86, ["Mega|Fly|Ride"] = 232.32}},
    ["rbxassetid://136705425555561"] = {name = "Emperor Shrimp", prices = {["default"] = 9.37, ["Neon"] = 44.14, ["Mega"] = 170.63, ["Mega|Fly|Ride"] = 626.99}},
    ["rbxassetid://14398819258"] = {name = "Longhorn Cow", prices = {["default"] = 10.34, ["Fly|Ride"] = 140.04, ["Neon"] = 136.07, ["Mega"] = 287.38, ["Mega|Ride"] = 558.02, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://4708551284"] = {name = "Koala", prices = {["default"] = 8.25, ["Fly"] = 28.23, ["Ride"] = 19.55, ["Fly|Ride"] = 41.77, ["Neon"] = 28.23, ["Neon|Ride"] = 54.29, ["Neon|Fly|Ride"] = 123.37, ["Mega"] = 587.28, ["Mega|Ride"] = 313.68, ["Mega|Fly|Ride"] = 350.7}},
    ["rbxassetid://4115249264"] = {name = "Zombie Buffalo", prices = {["default"] = 188.99, ["Fly"] = 215.94, ["Ride"] = 208.69, ["Fly|Ride"] = 250.78, ["Neon"] = 942.56, ["Neon|Ride"] = 923.76, ["Neon|Fly|Ride"] = 843.94, ["Mega|Fly|Ride"] = 3107.7}},
    ["rbxassetid://8939633862"] = {name = "Salamander", prices = {["default"] = 2.1, ["Fly"] = 14.41, ["Ride"] = 13.83, ["Fly|Ride"] = 64.79, ["Neon"] = 28.23, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 138.02, ["Mega"] = 220.5, ["Mega|Ride"] = 344.11, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://7734902431"] = {name = "Halloween White Mummy Cat", prices = {["default"] = 2.1, ["Ride"] = 22.98, ["Fly|Ride"] = 56.1, ["Neon"] = 9.85, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 236.02, ["Mega"] = 124.69, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 410.82}},
    ["rbxassetid://115869632070663"] = {name = "Snowball Pug", prices = {["default"] = 48.07, ["Ride"] = 60.62, ["Fly|Ride"] = 522.5, ["Neon"] = 118.13, ["Neon|Ride"] = 240.17, ["Neon|Fly|Ride"] = 448.88, ["Mega"] = 369.52, ["Mega|Ride"] = 354.38, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://8077189379"] = {name = "Husky", prices = {["default"] = 55.65, ["Ride"] = 82.35, ["Fly|Ride"] = 157.81, ["Neon"] = 328.13, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 404.41, ["Mega|Ride"] = 1132.69, ["Mega|Fly|Ride"] = 1220.63}},
    ["rbxassetid://98003529163435"] = {name = "Maine Coon", prices = {["default"] = 29.17, ["Ride"] = 58.88, ["Fly|Ride"] = 207.96, ["Neon"] = 79.77, ["Neon|Ride"] = 95.28, ["Neon|Fly|Ride"] = 174.51, ["Mega"] = 259.88, ["Mega|Ride"] = 235.12, ["Mega|Fly|Ride"] = 328.12}},
    ["rbxassetid://12488273089"] = {name = "Yellow-lipped Sea Krait", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 12.55, ["Fly|Ride"] = 39.38, ["Neon"] = 11.82, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 70.03, ["Mega"] = 70.03, ["Mega|Fly|Ride"] = 251.99}},
    ["rbxassetid://96760582519875"] = {name = "Cozy Mistletroll", prices = {["default"] = 6.55, ["Fly|Ride"] = 418, ["Neon"] = 82.69, ["Neon|Ride"] = 110.79, ["Neon|Fly|Ride"] = 418, ["Mega"] = 196.43, ["Mega|Ride"] = 261.18, ["Mega|Fly|Ride"] = 451.49}},
    ["rbxassetid://85229142142232"] = {name = "Bunny Swirl", prices = {["default"] = 65.63, ["Fly"] = 140.84, ["Ride"] = 131.25, ["Fly|Ride"] = 223.1, ["Neon"] = 154.55, ["Neon|Ride"] = 189, ["Neon|Fly|Ride"] = 287.44, ["Mega"] = 452.82, ["Mega|Ride"] = 433.13, ["Mega|Fly|Ride"] = 511.38}},
    ["rbxassetid://121192022038625"] = {name = "Stygian Owl", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Neon"] = 3.93, ["Neon|Fly"] = 195.42, ["Neon|Ride"] = 65.62, ["Neon|Fly|Ride"] = 236.25, ["Mega"] = 38.78, ["Mega|Fly"] = 98.44, ["Mega|Ride"] = 117.94, ["Mega|Fly|Ride"] = 221.82}},
    ["rbxassetid://83732262844708"] = {name = "Pain au Chat", prices = {["default"] = 6.57, ["Ride"] = 56.44, ["Fly|Ride"] = 346.42, ["Neon"] = 41.82, ["Neon|Ride"] = 393.75, ["Mega"] = 250.68, ["Mega|Ride"] = 450.39, ["Mega|Fly|Ride"] = 499.79}},
    ["rbxassetid://12792506715"] = {name = "Goose", prices = {["default"] = 1045, ["Fly"] = 1200.94, ["Ride"] = 892.5, ["Fly|Ride"] = 1030.32, ["Neon|Ride"] = 3079.92, ["Neon|Fly|Ride"] = 3260.2, ["Mega|Fly|Ride"] = 13375.39}},
    ["rbxassetid://12779257292"] = {name = "Pudding Cat", prices = {["default"] = 27.57, ["Ride"] = 72.19, ["Fly|Ride"] = 196.88, ["Neon"] = 170.63, ["Neon|Ride"] = 266.48, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 514.13, ["Mega|Ride"] = 524.95, ["Mega|Fly|Ride"] = 625.94}},
    ["rbxassetid://83376259738301"] = {name = "Mrs. Whiskerpips", prices = {["default"] = 4.19, ["Fly"] = 46.82, ["Ride"] = 28.88, ["Fly|Ride"] = 262.5, ["Neon"] = 12.96, ["Neon|Fly"] = 88.83, ["Neon|Ride"] = 39.35, ["Neon|Fly|Ride"] = 107.62, ["Mega"] = 84.4, ["Mega|Ride"] = 98.24, ["Mega|Fly|Ride"] = 181.83}},
    ["rbxassetid://110894046614323"] = {name = "Partridge", prices = {["default"] = 9.18, ["Ride"] = 131.22, ["Neon"] = 78.75, ["Neon|Ride"] = 46.2, ["Neon|Fly|Ride"] = 157.81, ["Mega|Fly|Ride"] = 626.99}},
    ["rbxassetid://114034119324343"] = {name = "Muskrat", prices = {["default"] = 2.05, ["Ride"] = 49.13, ["Fly|Ride"] = 41.82, ["Neon"] = 2.1, ["Neon|Ride"] = 23.09, ["Neon|Fly|Ride"] = 70.01, ["Mega"] = 16.95, ["Mega|Ride"] = 53.12, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://15547904644"] = {name = "Harp Seal", prices = {["default"] = 73.47, ["Ride"] = 98.24, ["Fly|Ride"] = 290.14, ["Neon"] = 311.07, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 435.75, ["Mega"] = 1128.74, ["Mega|Ride"] = 1078.49, ["Mega|Fly|Ride"] = 1147.44}},
    ["rbxassetid://14978702254"] = {name = "Scarecrow Cat", prices = {["default"] = 5.1, ["Fly"] = 101.07, ["Ride"] = 19.55, ["Fly|Ride"] = 808.28, ["Neon"] = 35.41, ["Neon|Ride"] = 84, ["Mega"] = 136.9, ["Mega|Ride"] = 228.38, ["Mega|Fly|Ride"] = 406.88}},
    ["rbxassetid://95871612352029"] = {name = "Cold Cube", prices = {["default"] = 2.1, ["Ride"] = 24.94, ["Neon"] = 6.28, ["Neon|Ride"] = 39.38, ["Mega"] = 166.16, ["Mega|Ride"] = 275.89, ["Mega|Fly|Ride"] = 386.54}},
    ["rbxassetid://114456035353449"] = {name = "Bauble Buddies", prices = {["default"] = 45.85, ["Fly"] = 126, ["Ride"] = 51.38, ["Fly|Ride"] = 91.88, ["Neon"] = 183.75, ["Neon|Ride"] = 279.01, ["Neon|Fly|Ride"] = 341.71, ["Mega"] = 457.7, ["Mega|Ride"] = 490.64, ["Mega|Fly|Ride"] = 418.59}},
    ["rbxassetid://15383967605"] = {name = "Gingerbread Mouse", prices = {["default"] = 16.85, ["Fly"] = 183.75, ["Ride"] = 45.94, ["Fly|Ride"] = 86.6, ["Neon"] = 91.88, ["Neon|Fly"] = 179.82, ["Neon|Ride"] = 230.95, ["Neon|Fly|Ride"] = 170.9, ["Mega"] = 380.08, ["Mega|Ride"] = 446.88, ["Mega|Fly|Ride"] = 623.43}},
    ["rbxassetid://11767069383"] = {name = "Woolly Rhino", prices = {["default"] = 47.02, ["Ride"] = 279.01, ["Fly|Ride"] = 656.25, ["Neon"] = 160.42, ["Neon|Ride"] = 558.02, ["Neon|Fly|Ride"] = 908.92, ["Mega"] = 1442.04, ["Mega|Ride"] = 1385.63, ["Mega|Fly|Ride"] = 1233.06}},
    ["rbxassetid://95133623103638"] = {name = "Samoyed", prices = {["default"] = 8.12, ["Ride"] = 40.69, ["Neon"] = 19.65, ["Neon|Ride"] = 80.83, ["Neon|Fly|Ride"] = 236.24, ["Mega"] = 108.94, ["Mega|Ride"] = 143.95, ["Mega|Fly|Ride"] = 182.45}},
    ["rbxassetid://8071236757"] = {name = "St Bernard", prices = {["default"] = 8.45, ["Fly"] = 39.38, ["Ride"] = 21.19, ["Fly|Ride"] = 85.52, ["Neon"] = 83.62, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 354.33, ["Mega|Ride"] = 380.63, ["Mega|Fly|Ride"] = 558.02}},
    ["rbxassetid://14276930615"] = {name = "Alley Cat", prices = {["default"] = 129.83, ["Ride"] = 156.19, ["Fly|Ride"] = 221.55, ["Neon"] = 459.38, ["Neon|Ride"] = 459.38, ["Neon|Fly|Ride"] = 623.44, ["Mega"] = 2098.69, ["Mega|Ride"] = 2361.19, ["Mega|Fly|Ride"] = 2049.16}},
    ["rbxassetid://6498256417"] = {name = "Dolphin", prices = {["default"] = 2.05, ["Fly"] = 15.69, ["Ride"] = 19.46, ["Fly|Ride"] = 42.75, ["Neon"] = 7.86, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 23.1, ["Neon|Fly|Ride"] = 61.1, ["Mega"] = 99.21, ["Mega|Ride"] = 104.99, ["Mega|Fly|Ride"] = 144.37}},
    ["rbxassetid://7734900468"] = {name = "Halloween White Skeleton Dog", prices = {["default"] = 4.54, ["Fly"] = 41.79, ["Ride"] = 23.61, ["Fly|Ride"] = 62.71, ["Neon"] = 35.55, ["Neon|Ride"] = 33.21, ["Neon|Fly|Ride"] = 96.15, ["Mega"] = 200.92, ["Mega|Ride"] = 192.39, ["Mega|Fly|Ride"] = 349.02}},
    ["rbxassetid://9982202041"] = {name = "Poodle", prices = {["default"] = 2.05, ["Ride"] = 16.68, ["Fly|Ride"] = 28.71, ["Neon"] = 2.1, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 15.69, ["Neon|Fly|Ride"] = 36.57, ["Mega"] = 20.93, ["Mega|Ride"] = 30.27, ["Mega|Fly|Ride"] = 60.51}},
    ["rbxassetid://73671766703168"] = {name = "Pilot Gull", prices = {["default"] = 2.1, ["Ride"] = 31.37, ["Neon"] = 3.47, ["Neon|Ride"] = 41.82, ["Mega"] = 27.18, ["Mega|Fly"] = 118.13, ["Mega|Ride"] = 64.32, ["Mega|Fly|Ride"] = 138.58}},
    ["rbxassetid://14146127209"] = {name = "Indian Leopard", prices = {["default"] = 2.1, ["Fly"] = 131.04, ["Ride"] = 19.69, ["Neon"] = 10.63, ["Neon|Ride"] = 63, ["Mega"] = 108.55, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 418}},
    ["rbxassetid://113558592714438"] = {name = "Seabed Creeper", prices = {["default"] = 35.55, ["Ride"] = 124.72, ["Neon"] = 133.77, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 630, ["Mega"] = 433.68, ["Mega|Fly|Ride"] = 520.68}},
    ["rbxassetid://4281674713"] = {name = "Bee", prices = {["default"] = 2.05, ["Fly"] = 15.73, ["Ride"] = 15.75, ["Fly|Ride"] = 37.62, ["Neon"] = 12.57, ["Neon|Fly"] = 22.3, ["Neon|Ride"] = 24.46, ["Neon|Fly|Ride"] = 53.81, ["Mega"] = 138.79, ["Mega|Fly"] = 208.69, ["Mega|Ride"] = 137.95, ["Mega|Fly|Ride"] = 161.69}},
    ["rbxassetid://5862774392"] = {name = "Bat", prices = {["default"] = 2.1, ["Fly"] = 28.28, ["Ride"] = 20.71, ["Fly|Ride"] = 68.98, ["Neon"] = 18.82, ["Neon|Fly"] = 41.99, ["Neon|Ride"] = 23.3, ["Neon|Fly|Ride"] = 70.01, ["Mega"] = 104.89, ["Mega|Fly"] = 111.82, ["Mega|Ride"] = 120.18, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://18223359092"] = {name = "Birthday Butterfly 2024", prices = {["default"] = 2.1, ["Fly"] = 25.09, ["Ride"] = 24.92, ["Fly|Ride"] = 52.5, ["Neon"] = 4.31, ["Neon|Fly"] = 95.49, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 87.94, ["Mega"] = 103.77, ["Mega|Fly"] = 408.19, ["Mega|Ride"] = 154.74, ["Mega|Fly|Ride"] = 176.07}},
    ["rbxassetid://17822765706"] = {name = "Pink Betta Fish", prices = {["default"] = 10.37, ["Fly"] = 43.32, ["Ride"] = 131.25, ["Neon"] = 26.25, ["Neon|Ride"] = 111.82, ["Neon|Fly|Ride"] = 181.83, ["Mega"] = 244.53, ["Mega|Ride"] = 223.13, ["Mega|Fly|Ride"] = 344.56}},
    ["rbxassetid://14146174264"] = {name = "Rock Pigeon", prices = {["default"] = 3.63, ["Fly"] = 160.69, ["Neon"] = 84.81, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 728.44, ["Mega"] = 228.38, ["Mega|Ride"] = 313.69, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://11758575946"] = {name = "Water Moon Bear", prices = {["default"] = 3.81, ["Fly"] = 91.88, ["Ride"] = 18.82, ["Fly|Ride"] = 62.4, ["Neon"] = 19.65, ["Neon|Fly"] = 196.65, ["Neon|Ride"] = 60.62, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 183.75, ["Mega|Ride"] = 175.32, ["Mega|Fly|Ride"] = 279.01}},
    ["rbxassetid://6498256132"] = {name = "Seahorse", prices = {["default"] = 2.1, ["Fly"] = 18.38, ["Ride"] = 11.8, ["Fly|Ride"] = 70.88, ["Neon"] = 11.53, ["Neon|Fly"] = 85.46, ["Neon|Ride"] = 48.07, ["Neon|Fly|Ride"] = 107.63, ["Mega"] = 461.89, ["Mega|Ride"] = 154.74, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://13664973582"] = {name = "Many Mackerel", prices = {["default"] = 150.67, ["Fly"] = 393.75, ["Ride"] = 232.32, ["Fly|Ride"] = 320.82, ["Neon"] = 794.79, ["Neon|Ride"] = 918.53, ["Neon|Fly|Ride"] = 892.5, ["Mega|Fly|Ride"] = 3661.88}},
    ["rbxassetid://114806716799554"] = {name = "Ringmaster Gibbon", prices = {["default"] = 2.1, ["Ride"] = 61.74, ["Neon"] = 11.48, ["Neon|Fly|Ride"] = 230.95, ["Mega"] = 308.32, ["Mega|Ride"] = 267.88, ["Mega|Fly|Ride"] = 697.01}},
    ["rbxassetid://14360917588"] = {name = "Magma Moose", prices = {["default"] = 2.1, ["Fly"] = 32.82, ["Ride"] = 26.23, ["Fly|Ride"] = 91.69, ["Neon"] = 5.25, ["Neon|Ride"] = 39.27, ["Neon|Fly|Ride"] = 123.56, ["Mega"] = 203.44, ["Mega|Fly"] = 363.66, ["Mega|Ride"] = 459.38}},
    ["rbxassetid://18957942216"] = {name = "Starhopper", prices = {["default"] = 2.37, ["Fly|Ride"] = 154.74, ["Neon"] = 37.8, ["Neon|Fly|Ride"] = 626.99, ["Mega"] = 412.76, ["Mega|Ride"] = 357.96, ["Mega|Fly|Ride"] = 279.01}},
    ["rbxassetid://3181727071"] = {name = "Puma", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 16.88, ["Fly|Ride"] = 38.19, ["Neon"] = 2.1, ["Neon|Fly"] = 14.52, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 43.18, ["Mega"] = 15.65, ["Mega|Fly|Ride"] = 47.6}},
    ["rbxassetid://4841039508"] = {name = "Rock", prices = {["default"] = 2.1, ["Fly"] = 19.38, ["Ride"] = 15.01, ["Fly|Ride"] = 57.91, ["Neon"] = 17.38, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 209.01, ["Mega|Ride"] = 124.69, ["Mega|Fly|Ride"] = 232.32}},
    ["rbxassetid://94235745630523"] = {name = "Rainbow Trout", prices = {["default"] = 2.1, ["Ride"] = 45.94, ["Neon"] = 11.71, ["Neon|Ride"] = 279.01, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 80.19, ["Mega|Ride"] = 147.82, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://4440867249"] = {name = "Llama", prices = {["default"] = 63.9, ["Fly"] = 129.59, ["Ride"] = 73.84, ["Fly|Ride"] = 144.24, ["Neon"] = 262.5, ["Neon|Ride"] = 349.02, ["Neon|Fly|Ride"] = 408.19, ["Mega|Ride"] = 3484.92, ["Mega|Fly|Ride"] = 1630.13}},
    ["rbxassetid://11571113805"] = {name = "Bloodhound", prices = {["default"] = 3.81, ["Fly"] = 65.63, ["Ride"] = 24.64, ["Fly|Ride"] = 65.54, ["Neon"] = 23.21, ["Neon|Ride"] = 62.71, ["Neon|Fly|Ride"] = 308.32, ["Mega"] = 154.62, ["Mega|Ride"] = 209.01, ["Mega|Fly|Ride"] = 229.69}},
    ["rbxassetid://78423968285099"] = {name = "Wren", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 56.45, ["Fly|Ride"] = 140.04, ["Neon"] = 9.35, ["Neon|Ride"] = 177.07, ["Neon|Fly|Ride"] = 517.95, ["Mega"] = 63.19, ["Mega|Fly"] = 407.54, ["Mega|Ride"] = 126, ["Mega|Fly|Ride"] = 207.97}},
    ["rbxassetid://110871792705214"] = {name = "Burger Bear", prices = {["default"] = 51.19, ["Fly"] = 154.6, ["Ride"] = 72.11, ["Fly|Ride"] = 157.5, ["Neon"] = 163.8, ["Neon|Ride"] = 156.19, ["Neon|Fly|Ride"] = 270.21, ["Mega"] = 552.57, ["Mega|Ride"] = 511.88, ["Mega|Fly|Ride"] = 734.99}},
    ["rbxassetid://3181727637"] = {name = "Fennec Fox", prices = {["default"] = 2.05, ["Ride"] = 11.49, ["Fly|Ride"] = 31.49, ["Neon"] = 2.1, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 12.55, ["Neon|Fly|Ride"] = 39.34, ["Mega"] = 18.38, ["Mega|Ride"] = 22.23, ["Mega|Fly|Ride"] = 78.75}},
    ["rbxassetid://115530716039589"] = {name = "Milk Choccybunny", prices = {["default"] = 2.1, ["Neon"] = 3.35, ["Neon|Ride"] = 140.03, ["Neon|Fly|Ride"] = 104.51, ["Mega"] = 22.41, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 81.43, ["Mega|Fly|Ride"] = 144.24}},
    ["rbxassetid://83001092186817"] = {name = "White Choccybunny", prices = {["default"] = 2.63, ["Ride"] = 65.77, ["Neon"] = 8.92, ["Neon|Ride"] = 74.82, ["Mega"] = 58.46, ["Mega|Ride"] = 127.2, ["Mega|Fly|Ride"] = 461.88}},
    ["rbxassetid://103795616446776"] = {name = "Waffle Wyrm", prices = {["default"] = 3.6, ["Fly"] = 56.44, ["Ride"] = 31.5, ["Fly|Ride"] = 91.85, ["Neon"] = 16.05, ["Neon|Ride"] = 68.95, ["Neon|Fly|Ride"] = 108.68, ["Mega"] = 99.75, ["Mega|Fly"] = 187.69, ["Mega|Ride"] = 129.94, ["Mega|Fly|Ride"] = 245.04}},
    ["rbxassetid://9982358951"] = {name = "Orangutan", prices = {["default"] = 2.05, ["Fly"] = 15.69, ["Ride"] = 11.82, ["Fly|Ride"] = 24.94, ["Neon"] = 2.1, ["Neon|Ride"] = 30.18, ["Neon|Fly|Ride"] = 30.71, ["Mega"] = 23.63, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 35.44, ["Mega|Fly|Ride"] = 123.32}},
    ["rbxassetid://129021417712364"] = {name = "Kage Crow", prices = {["default"] = 7.86, ["Ride"] = 204.75, ["Neon"] = 59.83, ["Neon|Fly|Ride"] = 173.92, ["Mega"] = 376.2, ["Mega|Ride"] = 415.91, ["Mega|Fly|Ride"] = 387.69}},
    ["rbxassetid://4849941238"] = {name = "Hedgehog", prices = {["default"] = 3202.5, ["Ride"] = 3084.38, ["Fly|Ride"] = 2953.13, ["Neon|Fly|Ride"] = 10369.78}},
    ["rbxassetid://4800190144"] = {name = "Ginger Cat", prices = {["default"] = 2.05, ["Fly"] = 14.44, ["Ride"] = 16.73, ["Fly|Ride"] = 32.79, ["Neon"] = 5.24, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 20.9, ["Neon|Fly|Ride"] = 45.44, ["Mega"] = 78.75, ["Mega|Ride"] = 94.49, ["Mega|Fly|Ride"] = 118.13}},
    ["rbxassetid://18119333909"] = {name = "Rodeo Bull", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Neon"] = 9.17, ["Neon|Ride"] = 70.03, ["Mega"] = 59.53, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 626.99}},
    ["rbxassetid://11837080223"] = {name = "Highland Cow", prices = {["default"] = 16.73, ["Ride"] = 28.3, ["Fly|Ride"] = 56.15, ["Neon"] = 140.04, ["Neon|Ride"] = 108.55, ["Neon|Fly|Ride"] = 209.01, ["Mega"] = 1044.96, ["Mega|Ride"] = 470.25, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://14398816006"] = {name = "Rooster", prices = {["default"] = 32.82, ["Ride"] = 82.46, ["Fly|Ride"] = 140.04, ["Neon"] = 108.54, ["Neon|Ride"] = 209.01, ["Neon|Fly|Ride"] = 418, ["Mega"] = 481.69, ["Mega|Ride"] = 616.88, ["Mega|Fly|Ride"] = 558.88}},
    ["rbxassetid://3409444089"] = {name = "Hyena", prices = {["default"] = 120.72, ["Fly"] = 279.01, ["Ride"] = 140.03, ["Fly|Ride"] = 236.25, ["Neon"] = 1520.43, ["Neon|Ride"] = 472.5, ["Neon|Fly|Ride"] = 685.13, ["Mega"] = 6269.72, ["Mega|Ride"] = 3210.02, ["Mega|Fly|Ride"] = 3330.27}},
    ["rbxassetid://127067345833475"] = {name = "Hummingbird", prices = {["default"] = 7.87, ["Ride"] = 26.25, ["Fly|Ride"] = 111.82, ["Neon"] = 52.49, ["Neon|Fly"] = 56.45, ["Neon|Ride"] = 123.56, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 83.62, ["Mega|Ride"] = 184.77, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://130497948875084"] = {name = "Marabou Stork", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 13.65, ["Neon|Fly"] = 90.92, ["Neon|Ride"] = 20.91, ["Mega"] = 62.71, ["Mega|Ride"] = 262.24, ["Mega|Fly|Ride"] = 349.02}},
    ["rbxassetid://127017727552531"] = {name = "Angus Calf", prices = {["default"] = 2.1, ["Fly"] = 101.99, ["Ride"] = 26.25, ["Fly|Ride"] = 78.75, ["Neon"] = 8.9, ["Neon|Ride"] = 36.68, ["Mega"] = 87.25, ["Mega|Ride"] = 112.53, ["Mega|Fly|Ride"] = 279.01}},
    ["rbxassetid://12779130089"] = {name = "Sprout Snail", prices = {["default"] = 9.12, ["Neon"] = 320.82, ["Neon|Ride"] = 131.65, ["Neon|Fly|Ride"] = 140.04, ["Mega"] = 374.07, ["Mega|Ride"] = 461.89, ["Mega|Fly|Ride"] = 603.75}},
    ["rbxassetid://117824155556510"] = {name = "Princess Mare", prices = {["default"] = 2.1, ["Ride"] = 70.03, ["Neon"] = 2.1, ["Neon|Ride"] = 41.82, ["Mega"] = 16.79, ["Mega|Ride"] = 161.69, ["Mega|Fly|Ride"] = 279.01}},
    ["rbxassetid://122766274014139"] = {name = "Gaelic Fae", prices = {["default"] = 83.81, ["Fly"] = 247.1, ["Ride"] = 111.57, ["Fly|Ride"] = 125.41, ["Neon"] = 354.51, ["Neon|Fly"] = 599.83, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 418, ["Mega"] = 1671.94, ["Mega|Ride"] = 1286.25, ["Mega|Fly|Ride"] = 1239.56}},
    ["rbxassetid://17255807019"] = {name = "Weevil", prices = {["default"] = 2.1, ["Ride"] = 32.29, ["Neon"] = 3.94, ["Mega"] = 90.92, ["Mega|Ride"] = 137.82}},
    ["rbxassetid://3743720235"] = {name = "Capybara", prices = {["default"] = 36.71, ["Ride"] = 51.79, ["Fly|Ride"] = 157.5, ["Neon"] = 261.64, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 318.94, ["Mega"] = 2625, ["Mega|Ride"] = 1740.12, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://106815320234576"] = {name = "Ehecatl", prices = {["default"] = 2.1, ["Fly"] = 17.42, ["Ride"] = 15.69, ["Fly|Ride"] = 70.03, ["Neon"] = 3.93, ["Neon|Ride"] = 26.25, ["Mega"] = 41.79, ["Mega|Ride"] = 140.04, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://110449571836616"] = {name = "Irish Setter", prices = {["default"] = 2.1, ["Fly"] = 279.01, ["Neon"] = 7.8, ["Neon|Fly|Ride"] = 418, ["Mega"] = 63, ["Mega|Ride"] = 144.37, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://93751644677101"] = {name = "Winter Doe", prices = {["default"] = 6.45, ["Ride"] = 41.82, ["Fly|Ride"] = 140.04, ["Neon"] = 21.95, ["Neon|Fly"] = 291.38, ["Neon|Ride"] = 68.98, ["Neon|Fly|Ride"] = 681.18, ["Mega"] = 140.39, ["Mega|Ride"] = 209.79, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://90667836208550"] = {name = "Munchkin Cat", prices = {["default"] = 301.17, ["Fly"] = 539.25, ["Ride"] = 396.04, ["Fly|Ride"] = 456.75, ["Neon"] = 917.84, ["Neon|Ride"] = 868.87, ["Neon|Fly|Ride"] = 1048.69, ["Mega"] = 3130.7, ["Mega|Ride"] = 2360.9, ["Mega|Fly|Ride"] = 2844.26}},
    ["rbxassetid://3743734696"] = {name = "Rhino", prices = {["default"] = 28.01, ["Fly"] = 52.5, ["Ride"] = 58.98, ["Fly|Ride"] = 97.41, ["Neon"] = 165.38, ["Neon|Fly"] = 308.32, ["Neon|Ride"] = 186.38, ["Neon|Fly|Ride"] = 249.38, ["Mega|Ride"] = 962.07, ["Mega|Fly|Ride"] = 822.39}},
    ["rbxassetid://7734928397"] = {name = "Halloween Blue Scorpion", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 15.79, ["Fly|Ride"] = 70.86, ["Neon"] = 5.24, ["Neon|Fly"] = 135.85, ["Neon|Ride"] = 21.04, ["Neon|Fly|Ride"] = 55.12, ["Mega"] = 42, ["Mega|Ride"] = 77.33, ["Mega|Fly|Ride"] = 265.43}},
    ["rbxassetid://116859365721104"] = {name = "Shadow Dragon Ducky", prices = {["default"] = 8.74, ["Fly"] = 107.62, ["Ride"] = 28.23, ["Fly|Ride"] = 98.24, ["Neon"] = 26.22, ["Neon|Fly"] = 65.84, ["Neon|Ride"] = 51.12, ["Neon|Fly|Ride"] = 131.24, ["Mega"] = 198.19, ["Mega|Fly"] = 909.13, ["Mega|Ride"] = 273.08, ["Mega|Fly|Ride"] = 312.52}},
    ["rbxassetid://6060991084"] = {name = "Musk Ox", prices = {["default"] = 7.08, ["Ride"] = 24.68, ["Fly|Ride"] = 52.5, ["Neon"] = 105, ["Neon|Ride"] = 73.16, ["Neon|Fly|Ride"] = 136.9, ["Mega"] = 498.84, ["Mega|Ride"] = 308.27, ["Mega|Fly|Ride"] = 461.89}},
    ["rbxassetid://119284351481681"] = {name = "Violet Friend", prices = {["default"] = 3.44, ["Neon"] = 13.17, ["Neon|Ride"] = 52.5, ["Mega"] = 43.31, ["Mega|Ride"] = 124.69}},
    ["rbxassetid://10971808356"] = {name = "Basilisk", prices = {["default"] = 2.1, ["Fly"] = 15.69, ["Ride"] = 15.7, ["Fly|Ride"] = 64.23, ["Neon"] = 27.56, ["Neon|Ride"] = 41.82, ["Neon|Fly|Ride"] = 279.01, ["Mega"] = 539.25, ["Mega|Ride"] = 320.82}},
    ["rbxassetid://3744706727"] = {name = "Platypus", prices = {["default"] = 78.73, ["Ride"] = 118.13, ["Fly|Ride"] = 183.74, ["Neon"] = 482.78, ["Neon|Ride"] = 590.63, ["Neon|Fly|Ride"] = 581.93, ["Mega|Ride"] = 2403.4, ["Mega|Fly|Ride"] = 2165.63}},
    ["rbxassetid://12480556316"] = {name = "Black Macaque", prices = {["default"] = 32.82, ["Ride"] = 70.03, ["Fly|Ride"] = 144, ["Neon"] = 89.88, ["Neon|Ride"] = 279.01, ["Mega"] = 692.83, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 708.1}},
    ["rbxassetid://4849941000"] = {name = "Dalmatian", prices = {["default"] = 2288.99, ["Fly"] = 3343.86, ["Ride"] = 2551.5, ["Fly|Ride"] = 2520, ["Neon"] = 12539.43, ["Neon|Fly|Ride"] = 6445.69, ["Mega|Fly|Ride"] = 25634.77}},
    ["rbxassetid://139319822015938"] = {name = "Sea Skeleton Panda", prices = {["default"] = 2.1, ["Fly"] = 65625, ["Ride"] = 22.32, ["Fly|Ride"] = 157.5, ["Neon"] = 6.55, ["Neon|Ride"] = 33.23, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 105, ["Mega|Ride"] = 208.69, ["Mega|Fly|Ride"] = 422.63}},
    ["rbxassetid://104838807480936"] = {name = "Winter Fawn", prices = {["default"] = 6.55, ["Ride"] = 42.77, ["Fly|Ride"] = 279.01, ["Neon"] = 48.49, ["Neon|Ride"] = 75.25, ["Mega"] = 110.66, ["Mega|Ride"] = 198.16, ["Mega|Fly|Ride"] = 409.49}},
    ["rbxassetid://100705885132301"] = {name = "Cabbit", prices = {["default"] = 996.19, ["Fly"] = 1393.98, ["Ride"] = 918.74, ["Fly|Ride"] = 1126.13, ["Neon"] = 3121.29, ["Neon|Ride"] = 3239.36, ["Neon|Fly|Ride"] = 3018.75, ["Mega|Ride"] = 15823.7, ["Mega|Fly|Ride"] = 10053.75}},
    ["rbxassetid://12480406935"] = {name = "Binturong", prices = {["default"] = 36.07, ["Ride"] = 77.74, ["Neon"] = 209.03, ["Neon|Ride"] = 177.19, ["Mega"] = 590.63, ["Mega|Ride"] = 1078.49, ["Mega|Fly|Ride"] = 735}},
    ["rbxassetid://73245262062822"] = {name = "Prism Snake", prices = {["default"] = 2.1, ["Ride"] = 49.27, ["Fly|Ride"] = 49.23, ["Neon"] = 11.19, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 209.01, ["Mega|Fly|Ride"] = 278.25}},
    ["rbxassetid://113717425344888"] = {name = "Magpie", prices = {["default"] = 2.1, ["Fly"] = 19.67, ["Fly|Ride"] = 52.5, ["Neon"] = 3.41, ["Mega"] = 24.94, ["Mega|Ride"] = 46.2, ["Mega|Fly|Ride"] = 124.37}},
    ["rbxassetid://10318105900"] = {name = "Purple Butterfly", prices = {["default"] = 73.43, ["Ride"] = 124.69, ["Fly|Ride"] = 308.32, ["Neon"] = 315, ["Neon|Ride"] = 550.7, ["Neon|Fly|Ride"] = 787.5, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 2507.9}},
    ["rbxassetid://95049698731940"] = {name = "Throwback Egg", prices = {["default"] = 2.05}},
    ["rbxassetid://15503941919"] = {name = "Arctic Hare", prices = {["default"] = 4.9, ["Neon"] = 11.21, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 129.94, ["Mega"] = 170.62, ["Mega|Ride"] = 208.68, ["Mega|Fly|Ride"] = 263.82}},
    ["rbxassetid://10274421272"] = {name = "Royal Corgi", prices = {["default"] = 65.62, ["Ride"] = 209.01, ["Fly|Ride"] = 461.89, ["Neon"] = 590.63, ["Mega"] = 2089.91, ["Mega|Fly|Ride"] = 1771.87}},
    ["rbxassetid://13978968837"] = {name = "Bird of Paradise", prices = {["default"] = 3.93, ["Fly"] = 105, ["Fly|Ride"] = 111.82, ["Neon"] = 49.12, ["Neon|Ride"] = 262.42, ["Mega"] = 209.01}},
    ["rbxassetid://3261465850"] = {name = "Pink Cat", prices = {["default"] = 206.73, ["Ride"] = 270.42, ["Fly|Ride"] = 321.24, ["Neon"] = 972.87, ["Neon|Ride"] = 8359.63, ["Neon|Fly|Ride"] = 813.75, ["Mega|Fly|Ride"] = 3172.49}},
    ["rbxassetid://8969010905"] = {name = "Red Fox", prices = {["default"] = 3.21, ["Fly"] = 32.82, ["Ride"] = 22.32, ["Fly|Ride"] = 81.52, ["Neon"] = 20.97, ["Neon|Ride"] = 45.34, ["Neon|Fly|Ride"] = 94.06, ["Mega"] = 285.48, ["Mega|Ride"] = 305.82, ["Mega|Fly|Ride"] = 350.34}},
    ["rbxassetid://3181728128"] = {name = "Red Panda", prices = {["default"] = 2.05, ["Fly"] = 16.73, ["Ride"] = 14.68, ["Fly|Ride"] = 33.46, ["Neon"] = 3.93, ["Neon|Fly"] = 37.63, ["Neon|Ride"] = 22.36, ["Neon|Fly|Ride"] = 39.48, ["Mega"] = 39.38, ["Mega|Fly"] = 279.01, ["Mega|Ride"] = 77.44, ["Mega|Fly|Ride"] = 125.41}},
    ["rbxassetid://13077769577"] = {name = "Pelican", prices = {["default"] = 720.02, ["Fly"] = 976, ["Ride"] = 901.69, ["Fly|Ride"] = 892.49, ["Neon|Ride"] = 3868.18, ["Neon|Fly|Ride"] = 3444.17, ["Mega"] = 27168.74, ["Mega|Fly|Ride"] = 27865.72}},
    ["rbxassetid://115281603518501"] = {name = "DJ Snooze", prices = {["default"] = 6.28, ["Fly"] = 980.19, ["Ride"] = 36.74, ["Fly|Ride"] = 65.63, ["Neon"] = 23.88, ["Neon|Ride"] = 115.48, ["Mega"] = 86.62, ["Mega|Ride"] = 105.82, ["Mega|Fly|Ride"] = 244.53}},
    ["rbxassetid://111847888001946"] = {name = "Choco Penguin", prices = {["default"] = 7.44, ["Fly"] = 56.45, ["Ride"] = 32.38, ["Fly|Ride"] = 59.07, ["Neon"] = 24.91, ["Neon|Ride"] = 41.82, ["Neon|Fly|Ride"] = 115.48, ["Mega"] = 137.42, ["Mega|Fly"] = 154.74, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://4621220487"] = {name = "Panda", prices = {["default"] = 32.78, ["Fly"] = 38.21, ["Ride"] = 38.03, ["Fly|Ride"] = 65.63, ["Neon|Ride"] = 195.41, ["Neon|Fly|Ride"] = 162.75, ["Mega"] = 2056.48, ["Mega|Fly|Ride"] = 721.88}},
    ["rbxassetid://12917347184"] = {name = "Flower Power Duckling", prices = {["default"] = 15.63, ["Fly"] = 78.39, ["Ride"] = 26.67, ["Fly|Ride"] = 60.36, ["Neon"] = 61.69, ["Neon|Ride"] = 70.44, ["Neon|Fly|Ride"] = 154.67, ["Mega"] = 354.51, ["Mega|Ride"] = 735, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://93775555430694"] = {name = "Pumpkin Friend", prices = {["default"] = 23.63, ["Ride"] = 52.5, ["Fly|Ride"] = 636.57, ["Neon"] = 81.52, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 320.82, ["Mega|Ride"] = 494.82, ["Mega|Fly|Ride"] = 558.02}},
    ["rbxassetid://83317902236850"] = {name = "Kakapo", prices = {["default"] = 2.05, ["Fly"] = 41.82, ["Ride"] = 105, ["Fly|Ride"] = 154.74, ["Neon"] = 2.1, ["Neon|Ride"] = 41.82, ["Mega"] = 17.03, ["Mega|Ride"] = 89.25, ["Mega|Fly|Ride"] = 874.13}},
    ["rbxassetid://5862774043"] = {name = "Ghost Bunny", prices = {["default"] = 25.8, ["Fly"] = 49.3, ["Ride"] = 40.72, ["Fly|Ride"] = 83.62, ["Neon"] = 578.82, ["Neon|Fly"] = 310.21, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 223.13, ["Mega"] = 3343.86, ["Mega|Fly|Ride"] = 602.43}},
    ["rbxassetid://10639131895"] = {name = "Spider Crab", prices = {["default"] = 2.1, ["Fly"] = 749.41, ["Ride"] = 25.97, ["Fly|Ride"] = 111.82, ["Neon"] = 41.99, ["Neon|Ride"] = 154.74, ["Mega"] = 656.25, ["Mega|Fly|Ride"] = 558.02}},
    ["rbxassetid://10193736072"] = {name = "Red Crowned Crane", prices = {["default"] = 2.1, ["Fly"] = 35.55, ["Ride"] = 18.38, ["Fly|Ride"] = 68.25, ["Neon|Fly"] = 62.71, ["Neon|Ride"] = 64.32, ["Mega"] = 1032.42, ["Mega|Ride"] = 237.22, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://13804047294"] = {name = "Arctic Tern", prices = {["default"] = 2.1, ["Ride"] = 61.69, ["Neon"] = 105, ["Mega"] = 135.85, ["Mega|Ride"] = 164.07, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://14883937353"] = {name = "Ghost Dog", prices = {["default"] = 14.42, ["Fly"] = 262.24, ["Ride"] = 39.38, ["Neon"] = 78.73, ["Neon|Ride"] = 111.82, ["Neon|Fly|Ride"] = 207.97, ["Mega"] = 479.64, ["Mega|Ride"] = 499.5, ["Mega|Fly|Ride"] = 606.09}},
    ["rbxassetid://103241919688695"] = {name = "2025 Birthday Butterfly", prices = {["default"] = 2.1, ["Neon"] = 10.18, ["Neon|Ride"] = 78.75, ["Mega"] = 72.65, ["Mega|Fly|Ride"] = 308.01}},
    ["rbxassetid://86594144838863"] = {name = "Tree Frog", prices = {["default"] = 2.05, ["Ride"] = 27.15, ["Neon"] = 2.1, ["Neon|Ride"] = 65.63, ["Mega"] = 17.07, ["Mega|Ride"] = 45.93, ["Mega|Fly|Ride"] = 199.32}},
    ["rbxassetid://99048375832409"] = {name = "Shih Tzu", prices = {["default"] = 2.05, ["Ride"] = 15.28, ["Neon"] = 2.1, ["Neon|Fly"] = 393.65, ["Neon|Ride"] = 15.49, ["Mega"] = 16.96, ["Mega|Ride"] = 49.88, ["Mega|Fly|Ride"] = 96.75}},
    ["rbxassetid://6998403122"] = {name = "Kirin", prices = {["default"] = 2.1, ["Fly"] = 31.49, ["Ride"] = 18.8, ["Fly|Ride"] = 42.53, ["Neon"] = 6.17, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 24.94, ["Neon|Fly|Ride"] = 83.62, ["Mega"] = 86.63, ["Mega|Ride"] = 159.64, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://15930472964"] = {name = "Gila Monster", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Fly|Ride"] = 5196.08, ["Neon"] = 19.57, ["Neon|Ride"] = 1312.5, ["Mega"] = 140.04, ["Mega|Ride"] = 154.74}},
    ["rbxassetid://5721843144"] = {name = "Dilophosaurus", prices = {["default"] = 2.05, ["Fly"] = 13.12, ["Ride"] = 14.05, ["Fly|Ride"] = 41.99, ["Neon"] = 12.77, ["Neon|Ride"] = 31.38, ["Neon|Fly|Ride"] = 80.07, ["Mega"] = 216.57, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 349}},
    ["rbxassetid://109520235810036"] = {name = "Mini Schnauzer", prices = {["default"] = 71.27, ["Ride"] = 146.31, ["Fly|Ride"] = 390.81, ["Neon"] = 183.75, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 1044.96, ["Mega"] = 691.78, ["Mega|Ride"] = 759.94, ["Mega|Fly|Ride"] = 835.97}},
    ["rbxassetid://3181728229"] = {name = "Snow Cat", prices = {["default"] = 2.05, ["Fly"] = 26.13, ["Ride"] = 13.11, ["Fly|Ride"] = 27.39, ["Neon"] = 4.17, ["Neon|Fly"] = 22.66, ["Neon|Ride"] = 18.8, ["Neon|Fly|Ride"] = 35.6, ["Mega"] = 23.07, ["Mega|Ride"] = 56.42, ["Mega|Fly|Ride"] = 98.22}},
    ["rbxassetid://4506925747"] = {name = "Wolf", prices = {["default"] = 7.34, ["Fly"] = 33.06, ["Ride"] = 23.62, ["Fly|Ride"] = 41.82, ["Neon"] = 36.68, ["Neon|Ride"] = 51.01, ["Neon|Fly|Ride"] = 85.94, ["Mega"] = 523.69, ["Mega|Ride"] = 299.91, ["Mega|Fly|Ride"] = 301.34}},
    ["rbxassetid://5862774473"] = {name = "Albino Bat", prices = {["default"] = 9.43, ["Fly"] = 20.9, ["Ride"] = 28.39, ["Fly|Ride"] = 55.08, ["Neon"] = 41.26, ["Neon|Ride"] = 74.21, ["Neon|Fly|Ride"] = 137.95, ["Mega"] = 1017.8, ["Mega|Ride"] = 242.74, ["Mega|Fly|Ride"] = 385.14}},
    ["rbxassetid://14978701751"] = {name = "Scarecrow", prices = {["default"] = 2.1, ["Fly"] = 140.38, ["Neon"] = 16.63, ["Neon|Ride"] = 70.03, ["Mega"] = 150.94, ["Mega|Ride"] = 230.94}},
    ["rbxassetid://10235589000"] = {name = "Corgi", prices = {["default"] = 2.05, ["Ride"] = 15.73, ["Fly|Ride"] = 56.45, ["Neon"] = 3.93, ["Neon|Fly"] = 52.5, ["Neon|Ride"] = 16.96, ["Neon|Fly|Ride"] = 56.44, ["Mega"] = 35.35, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 134.91}},
    ["rbxassetid://103710623311342"] = {name = "Ghost Chick", prices = {["default"] = 3.33, ["Ride"] = 27.57, ["Neon"] = 13.11, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 31.82, ["Neon|Fly|Ride"] = 209.01, ["Mega"] = 110.25, ["Mega|Fly"] = 735, ["Mega|Ride"] = 138.58, ["Mega|Fly|Ride"] = 334.35}},
    ["rbxassetid://4440866423"] = {name = "Cow", prices = {["default"] = 879.35, ["Fly"] = 853.13, ["Ride"] = 917.44, ["Fly|Ride"] = 1036.88, ["Neon"] = 2925.88, ["Neon|Ride"] = 2346.75, ["Neon|Fly|Ride"] = 2276.23, ["Mega|Fly|Ride"] = 7398.57}},
    ["rbxassetid://15093139154"] = {name = "Slime", prices = {["default"] = 53.17, ["Ride"] = 98.44, ["Fly|Ride"] = 126.07, ["Neon"] = 265.59, ["Neon|Ride"] = 279.57, ["Neon|Fly|Ride"] = 404.15, ["Mega"] = 3147.38, ["Mega|Ride"] = 1253.97, ["Mega|Fly|Ride"] = 1155}},
    ["rbxassetid://82170828935980"] = {name = "Dracula Fish", prices = {["default"] = 2.1, ["Fly"] = 62.66, ["Ride"] = 68.39, ["Neon"] = 5.91, ["Neon|Ride"] = 74.21, ["Neon|Fly|Ride"] = 315, ["Mega"] = 63.31, ["Mega|Ride"] = 91.88}},
    ["rbxassetid://11109302289"] = {name = "Zombie Wolf", prices = {["default"] = 33.59, ["Ride"] = 52.49, ["Fly|Ride"] = 71.6, ["Neon"] = 249.12, ["Neon|Ride"] = 229.46, ["Neon|Fly|Ride"] = 300.57, ["Mega"] = 656.25, ["Mega|Ride"] = 793.13, ["Mega|Fly|Ride"] = 710.07}},
    ["rbxassetid://15369729071"] = {name = "Nutcracker Squirrel", prices = {["default"] = 3.92, ["Ride"] = 61.66, ["Fly|Ride"] = 277.97, ["Neon"] = 41.77, ["Neon|Ride"] = 123.56, ["Mega"] = 265.43, ["Mega|Ride"] = 349.02, ["Mega|Fly|Ride"] = 1044.96}},
    ["rbxassetid://9800792849"] = {name = "Goat", prices = {["default"] = 259.5, ["Ride"] = 315, ["Fly|Ride"] = 374.11, ["Neon"] = 1181.25, ["Neon|Ride"] = 1236.19, ["Neon|Fly|Ride"] = 1147.37, ["Mega|Fly|Ride"] = 4084.34}},
    ["rbxassetid://12509687499"] = {name = "Banded Palm Civet", prices = {["default"] = 2.37, ["Fly"] = 102.38, ["Ride"] = 21, ["Fly|Ride"] = 129.93, ["Neon"] = 9.01, ["Mega"] = 188.1, ["Mega|Fly"] = 279.01}},
    ["rbxassetid://10381386150"] = {name = "Rhino Beetle", prices = {["default"] = 2.1, ["Neon"] = 18.38, ["Neon|Ride"] = 39.38}},
    ["rbxassetid://130734656883878"] = {name = "Merry Mistletroll", prices = {["default"] = 39, ["Ride"] = 103.69, ["Fly|Ride"] = 209.01, ["Neon"] = 140.04, ["Neon|Ride"] = 254.99, ["Mega"] = 634.3, ["Mega|Ride"] = 974.54, ["Mega|Fly|Ride"] = 577.5}},
    ["rbxassetid://15923337068"] = {name = "Oryx", prices = {["default"] = 2.1, ["Ride"] = 19.87, ["Fly|Ride"] = 137.95, ["Neon"] = 65.63, ["Neon|Ride"] = 138.58, ["Mega"] = 175.56, ["Mega|Ride"] = 140.04, ["Mega|Fly|Ride"] = 418}},
    ["rbxassetid://6245080365"] = {name = "Ox", prices = {["default"] = 2.05, ["Fly"] = 20.9, ["Ride"] = 15.69, ["Fly|Ride"] = 27.98, ["Neon"] = 2.91, ["Neon|Fly"] = 31.18, ["Neon|Ride"] = 17.34, ["Neon|Fly|Ride"] = 43.32, ["Mega"] = 41.79, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 75.6}},
    ["rbxassetid://13810870050"] = {name = "African Wild Dog", prices = {["default"] = 3937.5, ["Ride"] = 3937.5, ["Fly|Ride"] = 4198.68, ["Neon"] = 25078.85, ["Neon|Fly|Ride"] = 19163.82, ["Mega|Fly|Ride"] = 78162.36}},
    ["rbxassetid://12596400214"] = {name = "Goldfish", prices = {["default"] = 5.67, ["Ride"] = 56.35, ["Neon"] = 128.55, ["Neon|Ride"] = 85.32, ["Mega"] = 196.87, ["Mega|Ride"] = 232.32, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://4736656915"] = {name = "Australian Kelpie", prices = {["default"] = 2.1, ["Fly"] = 31.37, ["Ride"] = 15.74, ["Fly|Ride"] = 48.08, ["Neon"] = 10.59, ["Neon|Fly"] = 41.82, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 152.43, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://3743711305"] = {name = "Crocodile", prices = {["default"] = 406.59, ["Fly"] = 488.01, ["Ride"] = 406.88, ["Fly|Ride"] = 477.64, ["Neon"] = 1671.94, ["Neon|Ride"] = 1575, ["Neon|Fly|Ride"] = 1227.94, ["Mega|Fly|Ride"] = 5842.67}},
    ["rbxassetid://74373220330198"] = {name = "Officer Gibbon", prices = {["default"] = 4.19, ["Ride"] = 30.19, ["Neon"] = 20.91, ["Neon|Ride"] = 291.38, ["Neon|Fly|Ride"] = 279.01, ["Mega"] = 131.25, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://18508184138"] = {name = "Peregrine Falcon", prices = {["default"] = 3.45, ["Fly"] = 31.19, ["Ride"] = 77.38, ["Neon"] = 25.99, ["Neon|Ride"] = 277.97, ["Neon|Fly|Ride"] = 13933.4, ["Mega"] = 279.01, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 2309.37}},
    ["rbxassetid://92389214029179"] = {name = "Kaijunior", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 17.16, ["Neon"] = 3.93, ["Neon|Ride"] = 30.05, ["Mega"] = 28.87, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 558.02}},
    ["rbxassetid://3409443986"] = {name = "Flamingo", prices = {["default"] = 586.79, ["Fly"] = 845.25, ["Ride"] = 576.94, ["Fly|Ride"] = 656.24, ["Neon"] = 3850.87, ["Neon|Fly|Ride"] = 2205, ["Mega|Fly|Ride"] = 8751.75}},
    ["rbxassetid://126933432685319"] = {name = "Cattuccino", prices = {["default"] = 3.92, ["Ride"] = 45.94, ["Neon"] = 17.07, ["Neon|Ride"] = 98.22, ["Neon|Fly|Ride"] = 154.74, ["Mega"] = 130.1, ["Mega|Ride"] = 210, ["Mega|Fly|Ride"] = 383.51}},
    ["rbxassetid://11631390464"] = {name = "Ermine", prices = {["default"] = 5.18, ["Fly"] = 236.25, ["Ride"] = 50.87, ["Fly|Ride"] = 154.87, ["Neon"] = 39.35, ["Neon|Ride"] = 38.21, ["Neon|Fly|Ride"] = 125.41, ["Mega"] = 250.71, ["Mega|Ride"] = 208.69, ["Mega|Fly|Ride"] = 306.03}},
    ["rbxassetid://4708551221"] = {name = "Emu", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 14.26, ["Fly|Ride"] = 33.64, ["Neon"] = 20.81, ["Neon|Ride"] = 19.93, ["Neon|Fly|Ride"] = 85.32, ["Mega"] = 118.89, ["Mega|Fly"] = 223.63, ["Mega|Ride"] = 161.99, ["Mega|Fly|Ride"] = 207.97}},
    ["rbxassetid://16088266364"] = {name = "Burning Bunny", prices = {["default"] = 17.05, ["Ride"] = 39.38, ["Fly|Ride"] = 115.48, ["Neon"] = 140.03, ["Neon|Ride"] = 265.43, ["Mega"] = 415.91, ["Mega|Ride"] = 452.82, ["Mega|Fly|Ride"] = 460.84}},
    ["rbxassetid://80832101513100"] = {name = "2026 Birthday Butterfly", prices = {["default"] = 2.1, ["Neon"] = 2.37, ["Neon|Ride"] = 28.23, ["Neon|Fly|Ride"] = 2020.7, ["Mega"] = 26.24, ["Mega|Ride"] = 87.94, ["Mega|Fly|Ride"] = 211.31}},
    ["rbxassetid://14639007389"] = {name = "Caterpillar", prices = {["default"] = 459.38, ["Ride"] = 492.18, ["Fly|Ride"] = 603.75, ["Neon"] = 1540.35, ["Neon|Ride"] = 2085.74, ["Neon|Fly|Ride"] = 2362.49, ["Mega|Ride"] = 9006.51, ["Mega|Fly|Ride"] = 7521.57}},
    ["rbxassetid://82920146813845"] = {name = "Little Lamb", prices = {["default"] = 2.05, ["Ride"] = 40.43, ["Neon"] = 6.27, ["Neon|Ride"] = 58.05, ["Neon|Fly|Ride"] = 178.99, ["Mega"] = 35.44, ["Mega|Fly"] = 225.72, ["Mega|Ride"] = 181, ["Mega|Fly|Ride"] = 263.26}},
    ["rbxassetid://96424154406922"] = {name = "Crimson Cape", prices = {["default"] = 2.05, ["Ride"] = 28.23, ["Neon"] = 5.25, ["Neon|Fly"] = 111.82, ["Neon|Ride"] = 41.62, ["Neon|Fly|Ride"] = 131.24, ["Mega"] = 34.13, ["Mega|Ride"] = 83.62, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://109008428989602"] = {name = "Pangolin", prices = {["default"] = 2.1, ["Ride"] = 52.5, ["Neon"] = 3.93, ["Neon|Ride"] = 62.71, ["Mega"] = 36.6, ["Mega|Fly"] = 154.67, ["Mega|Ride"] = 85.32, ["Mega|Fly|Ride"] = 167.37}},
    ["rbxassetid://16722909218"] = {name = "Floral Eggy", prices = {["default"] = 2.55, ["Ride"] = 26.25, ["Neon"] = 8.12}},
    ["rbxassetid://76735046136809"] = {name = "Frostbite Cub", prices = {["default"] = 45.91, ["Ride"] = 63.29, ["Fly|Ride"] = 111.57, ["Neon"] = 183.92, ["Neon|Ride"] = 209.01, ["Neon|Fly|Ride"] = 413.82, ["Mega"] = 770.19, ["Mega|Ride"] = 523.69, ["Mega|Fly|Ride"] = 628.68}},
    ["rbxassetid://15684947715"] = {name = "Quokka", prices = {["default"] = 17.32, ["Ride"] = 77.38, ["Fly|Ride"] = 209, ["Neon"] = 56.31, ["Neon|Ride"] = 111.4, ["Neon|Fly|Ride"] = 195.42, ["Mega"] = 517.27, ["Mega|Ride"] = 547.34, ["Mega|Fly|Ride"] = 488.24}},
    ["rbxassetid://5721843001"] = {name = "Deinonychus", prices = {["default"] = 3.1, ["Fly"] = 34.64, ["Ride"] = 14.7, ["Fly|Ride"] = 31.49, ["Neon"] = 27.34, ["Neon|Ride"] = 24.92, ["Neon|Fly|Ride"] = 55.13, ["Mega"] = 230.95, ["Mega|Ride"] = 221.55, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://16999461770"] = {name = "Inmate Capuchin Monkey", prices = {["default"] = 7.56, ["Ride"] = 26.5, ["Neon"] = 66.86, ["Neon|Ride"] = 262.5, ["Mega"] = 277.97, ["Mega|Fly|Ride"] = 484.87}},
    ["rbxassetid://119664699815373"] = {name = "Frozen Penguin", prices = {["default"] = 2.1, ["Fly"] = 32.41, ["Ride"] = 28.29, ["Fly|Ride"] = 115.48, ["Neon"] = 9.19, ["Neon|Ride"] = 83.62, ["Neon|Fly|Ride"] = 140.04, ["Mega"] = 91.88, ["Mega|Ride"] = 98.44, ["Mega|Fly|Ride"] = 191.63}},
    ["rbxassetid://5067924307"] = {name = "Business Monkey", prices = {["default"] = 17.71, ["Fly"] = 65.63, ["Ride"] = 29.33, ["Fly|Ride"] = 61.79, ["Neon"] = 131.25, ["Neon|Ride"] = 57.2, ["Neon|Fly|Ride"] = 207.38, ["Mega"] = 939.43, ["Mega|Ride"] = 923.76, ["Mega|Fly|Ride"] = 646.93}},
    ["rbxassetid://126192643157832"] = {name = "Manta Ray", prices = {["default"] = 56.46, ["Fly"] = 874.13, ["Neon"] = 150.94, ["Neon|Fly"] = 170.63, ["Mega"] = 418, ["Mega|Fly|Ride"] = 767.01}},
    ["rbxassetid://4440866911"] = {name = "Silly Duck", prices = {["default"] = 44.58, ["Fly"] = 115.5, ["Ride"] = 65.62, ["Fly|Ride"] = 144.38, ["Neon"] = 297.93, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 394.78, ["Mega|Ride"] = 1376.75, ["Mega|Fly|Ride"] = 983.4}},
    ["rbxassetid://110544962124445"] = {name = "Cake Friend", prices = {["default"] = 59.01, ["Fly"] = 126.1, ["Ride"] = 98.78, ["Fly|Ride"] = 230.95, ["Neon"] = 156.16, ["Neon|Ride"] = 237.25, ["Neon|Fly|Ride"] = 364.88, ["Mega"] = 604, ["Mega|Ride"] = 392.7, ["Mega|Fly|Ride"] = 692.83}},
    ["rbxassetid://16127157068"] = {name = "Rice Cake Rabbit", prices = {["default"] = 15.27, ["Ride"] = 77.34, ["Fly|Ride"] = 115.48, ["Neon"] = 104.51, ["Neon|Ride"] = 108.55, ["Mega"] = 565.68, ["Mega|Ride"] = 625.94, ["Mega|Fly|Ride"] = 1252.91}},
    ["rbxassetid://7734900613"] = {name = "Halloween Evil Dachshund", prices = {["default"] = 5.25, ["Ride"] = 23.14, ["Fly|Ride"] = 78.75, ["Neon"] = 77.38, ["Neon|Fly"] = 420, ["Neon|Ride"] = 94.5, ["Neon|Fly|Ride"] = 123.54, ["Mega"] = 262.5, ["Mega|Ride"] = 345.19, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://9664282145"] = {name = "Robot", prices = {["default"] = 2.1, ["Fly"] = 15.09, ["Ride"] = 13.13, ["Fly|Ride"] = 34.48, ["Neon"] = 3.92, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 41.58, ["Neon|Fly|Ride"] = 85.32, ["Mega"] = 47.25, ["Mega|Ride"] = 83.62, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://3261465791"] = {name = "Pink Egg", prices = {["default"] = 1311.19}},
    ["rbxassetid://126725051633301"] = {name = "Headless Horse", prices = {["default"] = 19.11, ["Ride"] = 64.67, ["Fly|Ride"] = 236.25, ["Neon"] = 98.44, ["Neon|Ride"] = 140.44, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 550.7, ["Mega|Ride"] = 518.44, ["Mega|Fly|Ride"] = 544.38}},
    ["rbxassetid://88554799028713"] = {name = "Sneak Weasel", prices = {["default"] = 2.1, ["Ride"] = 56.44, ["Neon"] = 2.1, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 292.58, ["Mega"] = 35.55, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 217.88}},
    ["rbxassetid://14639008203"] = {name = "English Sheepdog", prices = {["default"] = 39.73, ["Ride"] = 65.63, ["Fly|Ride"] = 279.01, ["Neon"] = 111.57, ["Neon|Ride"] = 313.48, ["Neon|Fly|Ride"] = 438.9, ["Mega"] = 697.01, ["Mega|Ride"] = 577.35, ["Mega|Fly|Ride"] = 684.66}},
    ["rbxassetid://133131190079833"] = {name = "Oakee", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 13.71}},
    ["rbxassetid://79856043024325"] = {name = "Chestnut Glyptodon", prices = {["default"] = 2.1, ["Neon"] = 3.73, ["Mega"] = 31.37, ["Mega|Ride"] = 125.41, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://12720028898"] = {name = "Hare", prices = {["default"] = 98.42, ["Ride"] = 111.82, ["Fly|Ride"] = 164.07, ["Neon"] = 341.25, ["Neon|Ride"] = 433.68, ["Neon|Fly|Ride"] = 618.9, ["Mega|Ride"] = 6350.75, ["Mega|Fly|Ride"] = 1968.74}},
    ["rbxassetid://16897788024"] = {name = "Capuchin Monkey", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 14.74, ["Neon"] = 4.61, ["Neon|Ride"] = 40.43, ["Neon|Fly|Ride"] = 154.67, ["Mega"] = 60.37, ["Mega|Ride"] = 96.15, ["Mega|Fly|Ride"] = 154.67}},
    ["rbxassetid://121639546210522"] = {name = "Amber Butterfly", prices = {["default"] = 2.1, ["Fly"] = 34.92, ["Fly|Ride"] = 86.63, ["Neon"] = 4.98, ["Neon|Ride"] = 28.23, ["Neon|Fly|Ride"] = 419.99, ["Mega"] = 30.84, ["Mega|Ride"] = 124.35}},
    ["rbxassetid://79005166120532"] = {name = "Jumping Spider", prices = {["default"] = 2.05, ["Ride"] = 31.18, ["Neon"] = 2.1, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 34.37, ["Mega"] = 31.44, ["Mega|Fly"] = 42, ["Mega|Ride"] = 74.73, ["Mega|Fly|Ride"] = 209.01}},
    ["rbxassetid://138741319376538"] = {name = "Tarantula", prices = {["default"] = 2.05, ["Ride"] = 20.91, ["Neon"] = 3.35, ["Neon|Ride"] = 26.52, ["Mega"] = 62.71, ["Mega|Ride"] = 93.19}},
    ["rbxassetid://133558151150234"] = {name = "Black Widow", prices = {["default"] = 26.25, ["Ride"] = 65.63, ["Fly|Ride"] = 616.62, ["Neon"] = 348.99, ["Neon|Ride"] = 406.88, ["Neon|Fly|Ride"] = 695.63, ["Mega|Fly|Ride"] = 1260.57}},
    ["rbxassetid://122945704087152"] = {name = "Chilling Spider", prices = {["default"] = 2.88, ["Ride"] = 129.31, ["Neon"] = 28.23, ["Neon|Ride"] = 108.55, ["Neon|Fly|Ride"] = 209.01, ["Mega"] = 140.6, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 312.45}},
    ["rbxassetid://1373237029"] = {name = "Big Head Potion", prices = {["default"] = 2.05}},
    ["rbxassetid://2657668946"] = {name = "Cure All Potion", prices = {["default"] = 2.05}},
    ["rbxassetid://1373237971"] = {name = "Grow Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4315743582"] = {name = "Honey Badger", prices = {["default"] = 349.79, ["Ride"] = 348.78, ["Fly|Ride"] = 404.41, ["Neon"] = 1749.35, ["Neon|Ride"] = 2089.91, ["Neon|Fly|Ride"] = 1405.69, ["Mega|Ride"] = 3747.21, ["Mega|Fly|Ride"] = 3150}},
    ["rbxassetid://1373208271"] = {name = "Hyperspeed Potion", prices = {["default"] = 2.05}},
    ["rbxassetid://4047157976"] = {name = "Fly Potion", prices = {["default"] = 63.67}},
    ["rbxassetid://3342628435"] = {name = "Ride Potion", prices = {["default"] = 36.74}},
    ["rbxassetid://1509389697"] = {name = "Adopt Me Boy Scooter", prices = {["default"] = 11.47}},
    ["rbxassetid://1509384540"] = {name = "Adopt Me Girl Scooter", prices = {["default"] = 15.69}},
    ["rbxassetid://1256627798"] = {name = "Adopt Me Snowboard 1", prices = {["default"] = 522.5}},
    ["rbxassetid://1256627585"] = {name = "Adopt Me Snowboard 2", prices = {["default"] = 52.49}},
    ["rbxassetid://2782643682"] = {name = "Axel", prices = {["default"] = 20.9}},
    ["rbxassetid://3009779146"] = {name = "Banana Car", prices = {["default"] = 3.83}},
    ["rbxassetid://1306904296"] = {name = "Bathtub", prices = {["default"] = 213.94}},
    ["rbxassetid://1307341557"] = {name = "Bethink Skateboard", prices = {["default"] = 19.56}},
    ["rbxassetid://908269395"] = {name = "Bike", prices = {["default"] = 2.05}},
    ["rbxassetid://1509319125"] = {name = "Black Scooter", prices = {["default"] = 39.37}},
    ["rbxassetid://1306898658"] = {name = "Black Skateboard", prices = {["default"] = 7.09}},
    ["rbxassetid://1256625297"] = {name = "Black Snowboard", prices = {["default"] = 7.74}},
    ["rbxassetid://1266478264"] = {name = "Blue Neon Snowboard", prices = {["default"] = 249.38}},
    ["rbxassetid://4800244517"] = {name = "Blue Rider", prices = {["default"] = 2.05}},
    ["rbxassetid://1509318734"] = {name = "Blue Scooter", prices = {["default"] = 57.75}},
    ["rbxassetid://1306898360"] = {name = "Blue Skateboard", prices = {["default"] = 4.82}},
    ["rbxassetid://7165481985"] = {name = "Bubble Car", prices = {["default"] = 6.57}},
    ["rbxassetid://12115176522"] = {name = "Toxic Barrel", prices = {["default"] = 13.12}},
    ["rbxassetid://2657667116"] = {name = "Bunny Carriage", prices = {["default"] = 491.13}},
    ["rbxassetid://6475610034"] = {name = "Butterfly Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264167"] = {name = "Camper Van", prices = {["default"] = 2.05}},
    ["rbxassetid://2758237053"] = {name = "Car", prices = {["default"] = 2.1}},
    ["rbxassetid://14465252948"] = {name = "Super Jetpack", prices = {["default"] = 697.01}},
    ["rbxassetid://4754697599"] = {name = "Choo Choo Train", prices = {["default"] = 12.94}},
    ["rbxassetid://2408035766"] = {name = "Cloud", prices = {["default"] = 1353.19}},
    ["rbxassetid://5057099424"] = {name = "Clown Car", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099515"] = {name = "Clown Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2860616529"] = {name = "Convertible", prices = {["default"] = 193.4}},
    ["rbxassetid://4470750671"] = {name = "Cookie Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8203695278"] = {name = "Snowmobile", prices = {["default"] = 15.69}},
    ["rbxassetid://8243269978"] = {name = "Zamboni", prices = {["default"] = 2.6}},
    ["rbxassetid://4822522305"] = {name = "Daisy Unicycle", prices = {["default"] = 2.63}},
    ["rbxassetid://8517689681"] = {name = "Landsailer", prices = {["default"] = 2.1}},
    ["rbxassetid://8566306089"] = {name = "Trireme", prices = {["default"] = 2.1}},
    ["rbxassetid://6504033614"] = {name = "Dino Truck", prices = {["default"] = 3.94}},
    ["rbxassetid://1512774745"] = {name = "Doge Scooter", prices = {["default"] = 18.19}},
    ["rbxassetid://1307341942"] = {name = "Doge Skateboard", prices = {["default"] = 29.48}},
    ["rbxassetid://3486906742"] = {name = "Dogmobile", prices = {["default"] = 45.92}},
    ["rbxassetid://2880427418"] = {name = "Donut Cycle", prices = {["default"] = 14.26}},
    ["rbxassetid://3486907843"] = {name = "Donut Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2782643731"] = {name = "Douglas", prices = {["default"] = 70.01}},
    ["rbxassetid://1509391407"] = {name = "Duck Scooter", prices = {["default"] = 18.59}},
    ["rbxassetid://9291032374"] = {name = "Egg Delivery Machine", prices = {["default"] = 3.26}},
    ["rbxassetid://1509377123"] = {name = "Emoji Scooter", prices = {["default"] = 17.03}},
    ["rbxassetid://9973767611"] = {name = "Harvest Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://9973768669"] = {name = "Tractor", prices = {["default"] = 2.1}},
    ["rbxassetid://1307341332"] = {name = "Fidget Skateboard", prices = {["default"] = 20.77}},
    ["rbxassetid://1306904101"] = {name = "Fissy Skateboard", prices = {["default"] = 13.13}},
    ["rbxassetid://4823285384"] = {name = "Flower Wagon", prices = {["default"] = 3.62}},
    ["rbxassetid://7475653998"] = {name = "Fossil Paw Helicopter", prices = {["default"] = 8.34}},
    ["rbxassetid://9406027381"] = {name = "Starter Bike", prices = {["default"] = 2.05}},
    ["rbxassetid://6475609765"] = {name = "Futuristic Unicycle", prices = {["default"] = 2.05}},
    ["rbxassetid://2466291832"] = {name = "Ghost Vehicle", prices = {["default"] = 1443.75}},
    ["rbxassetid://10905638416"] = {name = "Ancient Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760422"] = {name = "Bat Face Roller Skates", prices = {["default"] = 2.05}},
    ["rbxassetid://10919870588"] = {name = "Dapper Friend Carrier", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760559"] = {name = "Dirt Bike Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10967588257"] = {name = "Hot Tub Muscle Car", prices = {["default"] = 97.13}},
    ["rbxassetid://10905207734"] = {name = "Soapy Skates", prices = {["default"] = 2.05}},
    ["rbxassetid://9037078630"] = {name = "Horse And Carriage", prices = {["default"] = 297.26}},
    ["rbxassetid://10913434990"] = {name = "Unstable Triangle Car", prices = {["default"] = 3.67}},
    ["rbxassetid://8979306571"] = {name = "Wizard Caravan", prices = {["default"] = 3.28}},
    ["rbxassetid://1512770654"] = {name = "Glass Scooter", prices = {["default"] = 8.28}},
    ["rbxassetid://1306903971"] = {name = "Glass Skateboard", prices = {["default"] = 8.45}},
    ["rbxassetid://1256627375"] = {name = "Glass Snowboard", prices = {["default"] = 137.94}},
    ["rbxassetid://1064481531"] = {name = "GoKart", prices = {["default"] = 131.25}},
    ["rbxassetid://1509326491"] = {name = "Gold Scooter", prices = {["default"] = 9.44}},
    ["rbxassetid://1306902802"] = {name = "Gold Skateboard", prices = {["default"] = 10.5}},
    ["rbxassetid://1265129435"] = {name = "Gold Snowboard", prices = {["default"] = 196.88}},
    ["rbxassetid://12519249137"] = {name = "Bumper Car", prices = {["default"] = 2.63}},
    ["rbxassetid://12519249424"] = {name = "Circus Ball Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265134428"] = {name = "Green Neon Snowboard", prices = {["default"] = 180.39}},
    ["rbxassetid://7839195952"] = {name = "Halloween Black Ponycycle", prices = {["default"] = 16.15}},
    ["rbxassetid://11119263404"] = {name = "Headless Horseman's Biplane", prices = {["default"] = 4.99}},
    ["rbxassetid://10920073281"] = {name = "Throwing Knife Target", prices = {["default"] = 2.05}},
    ["rbxassetid://10920073157"] = {name = "Shadow Rider", prices = {["default"] = 15.67}},
    ["rbxassetid://11125166616"] = {name = "Unicorn Zombie Ponycycle", prices = {["default"] = 8.01}},
    ["rbxassetid://2848331544"] = {name = "Heart Hoverboard", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670919"] = {name = "Horse Cycle", prices = {["default"] = 127.26}},
    ["rbxassetid://3163531592"] = {name = "Traveling House", prices = {["default"] = 35.41}},
    ["rbxassetid://4382798606"] = {name = "Hoverboard", prices = {["default"] = 7.86}},
    ["rbxassetid://6475613264"] = {name = "Hovercar", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807001"] = {name = "Human Bubble", prices = {["default"] = 2.05}},
    ["rbxassetid://4588192578"] = {name = "Ice Cream Truck", prices = {["default"] = 15.75}},
    ["rbxassetid://4470749585"] = {name = "Ice Queen Sleigh", prices = {["default"] = 2.1}},
    ["rbxassetid://1509333762"] = {name = "Ice Scooter", prices = {["default"] = 9.08}},
    ["rbxassetid://1265129203"] = {name = "Ice Snowboard", prices = {["default"] = 207.38}},
    ["rbxassetid://6504033516"] = {name = "Imagination Box", prices = {["default"] = 3.55}},
    ["rbxassetid://10619155042"] = {name = "Street Racer", prices = {["default"] = 11.69}},
    ["rbxassetid://2749267159"] = {name = "Limo", prices = {["default"] = 2.05}},
    ["rbxassetid://8665606953"] = {name = "Dragon Train", prices = {["default"] = 118.64}},
    ["rbxassetid://11758583286"] = {name = "Crescent Moon Car", prices = {["default"] = 87.28}},
    ["rbxassetid://6276452323"] = {name = "Lunar Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://7165482478"] = {name = "Magical Girl Car", prices = {["default"] = 6.56}},
    ["rbxassetid://7368045552"] = {name = "Magical Princess Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1306902978"] = {name = "Melon Skateboard", prices = {["default"] = 7.85}},
    ["rbxassetid://3009779540"] = {name = "Monocycle", prices = {["default"] = 26.25}},
    ["rbxassetid://1512742703"] = {name = "Mono-Moped", prices = {["default"] = 55.13}},
    ["rbxassetid://2758236960"] = {name = "Moped", prices = {["default"] = 13.1}},
    ["rbxassetid://2758237011"] = {name = "Motorcycle", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264226"] = {name = "Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://1509342852"] = {name = "Neon Black Scooter", prices = {["default"] = 21938.93}},
    ["rbxassetid://1306911569"] = {name = "Neon Black Skateboard", prices = {["default"] = 169.13}},
    ["rbxassetid://1509338320"] = {name = "Neon Blue Scooter", prices = {["default"] = 154.74}},
    ["rbxassetid://1306907175"] = {name = "Neon Blue Skateboard", prices = {["default"] = 26.24}},
    ["rbxassetid://1509342200"] = {name = "Neon Green Scooter", prices = {["default"] = 30.09}},
    ["rbxassetid://1306907671"] = {name = "Neon Green Skateboard", prices = {["default"] = 72.92}},
    ["rbxassetid://1509338451"] = {name = "Neon Orange Scooter", prices = {["default"] = 25.6}},
    ["rbxassetid://1306907450"] = {name = "Neon Orange Skateboard", prices = {["default"] = 34.86}},
    ["rbxassetid://1509339156"] = {name = "Neon Pink Scooter", prices = {["default"] = 68.81}},
    ["rbxassetid://1306911771"] = {name = "Neon Pink Skateboard", prices = {["default"] = 111.57}},
    ["rbxassetid://1509341495"] = {name = "Neon Red Scooter", prices = {["default"] = 59.01}},
    ["rbxassetid://1306907886"] = {name = "Neon Red Skateboard", prices = {["default"] = 39.37}},
    ["rbxassetid://1256625563"] = {name = "Orange Neon Snowboard", prices = {["default"] = 26.25}},
    ["rbxassetid://1309919907"] = {name = "Neon White Skateboard", prices = {["default"] = 31.49}},
    ["rbxassetid://2860616613"] = {name = "Offroader", prices = {["default"] = 2.05}},
    ["rbxassetid://1265130049"] = {name = "Pink Neon Snowboard", prices = {["default"] = 269.61}},
    ["rbxassetid://1509329807"] = {name = "Pink Scooter", prices = {["default"] = 8.47}},
    ["rbxassetid://1306898507"] = {name = "Pink Skateboard", prices = {["default"] = 8.95}},
    ["rbxassetid://4361545125"] = {name = "Pizza Unicycle", prices = {["default"] = 2.05}},
    ["rbxassetid://7368040075"] = {name = "Plant Powered Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9837424665"] = {name = "Rainbow Trail Magic Carpet", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601262"] = {name = "Prince Carriage", prices = {["default"] = 6.57}},
    ["rbxassetid://2854601314"] = {name = "Princess Carriage", prices = {["default"] = 20.9}},
    ["rbxassetid://4115248893"] = {name = "Pumpkin Carriage", prices = {["default"] = 23.26}},
    ["rbxassetid://7475654312"] = {name = "Racing Monoplane", prices = {["default"] = 2.1}},
    ["rbxassetid://10967874847"] = {name = "Galleon", prices = {["default"] = 2.5}},
    ["rbxassetid://10967808228"] = {name = "Old Sail Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992442"] = {name = "RGB Monster Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992324"] = {name = "RGB UFO", prices = {["default"] = 3.56}},
    ["rbxassetid://5882026006"] = {name = "Ribcage Carriage", prices = {["default"] = 5.25}},
    ["rbxassetid://4797807111"] = {name = "Rocket Racer", prices = {["default"] = 2.05}},
    ["rbxassetid://7368052482"] = {name = "Rocket Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://1257419042"] = {name = "Rocket Sled", prices = {["default"] = 1393.98}},
    ["rbxassetid://4564588042"] = {name = "Roller Skates", prices = {["default"] = 2.05}},
    ["rbxassetid://2854601162"] = {name = "Royal Carriage", prices = {["default"] = 15.42}},
    ["rbxassetid://13741294258"] = {name = "Giant Cheetah Mount", prices = {["default"] = 523.17}},
    ["rbxassetid://4470749525"] = {name = "Santa's Sleigh", prices = {["default"] = 40.68}},
    ["rbxassetid://4470749209"] = {name = "Sled", prices = {["default"] = 2.1}},
    ["rbxassetid://9342853829"] = {name = "Snow Plow", prices = {["default"] = 5.12}},
    ["rbxassetid://9343367876"] = {name = "Tundra Exploration Machine", prices = {["default"] = 2.1}},
    ["rbxassetid://1265142495"] = {name = "Snow Snowboard", prices = {["default"] = 249.38}},
    ["rbxassetid://7165482648"] = {name = "Speedboat", prices = {["default"] = 2.1}},
    ["rbxassetid://12719600101"] = {name = "Daisymobile", prices = {["default"] = 29.23}},
    ["rbxassetid://12792507038"] = {name = "Flower Truck", prices = {["default"] = 66.76}},
    ["rbxassetid://12996592162"] = {name = "Lavender Teapot Carriage", prices = {["default"] = 30.87}},
    ["rbxassetid://12917527253"] = {name = "Rabbit Helicopter", prices = {["default"] = 23.99}},
    ["rbxassetid://12996592079"] = {name = "Rose Petal Carriage", prices = {["default"] = 43.98}},
    ["rbxassetid://12996592010"] = {name = "Royal Crown Carriage", prices = {["default"] = 19.67}},
    ["rbxassetid://6504033423"] = {name = "Squirrel Car", prices = {["default"] = 7.87}},
    ["rbxassetid://6798176757"] = {name = "Standard Roller Skates", prices = {["default"] = 2.05}},
    ["rbxassetid://6797010981"] = {name = "Standard Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10224002323"] = {name = "Emperor's Chariot", prices = {["default"] = 12.55}},
    ["rbxassetid://10202931873"] = {name = "Orchid Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://10202932215"] = {name = "Hovercraft", prices = {["default"] = 2.1}},
    ["rbxassetid://10224209770"] = {name = "Planetary Core Car", prices = {["default"] = 2.1}},
    ["rbxassetid://10203332627"] = {name = "Medieval Wagon", prices = {["default"] = 2.1}},
    ["rbxassetid://13607580379"] = {name = "Beach Buggy", prices = {["default"] = 6.95}},
    ["rbxassetid://13683681091"] = {name = "Beachgoer", prices = {["default"] = 3.93}},
    ["rbxassetid://13683679951"] = {name = "Crabby Cruiser", prices = {["default"] = 18.73}},
    ["rbxassetid://3579315827"] = {name = "Surfboard", prices = {["default"] = 2.05}},
    ["rbxassetid://3186425945"] = {name = "SUV", prices = {["default"] = 3.93}},
    ["rbxassetid://1614139188"] = {name = "Multi-Bike", prices = {["default"] = 2.05}},
    ["rbxassetid://8727492188"] = {name = "Black Cab", prices = {["default"] = 3.24}},
    ["rbxassetid://8727477150"] = {name = "Yellow Taxi Cab", prices = {["default"] = 5.25}},
    ["rbxassetid://2783002443"] = {name = "Tiffany", prices = {["default"] = 32.82}},
    ["rbxassetid://3206264796"] = {name = "Tiny Convertible", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671636"] = {name = "Unicorn Cycle", prices = {["default"] = 153.56}},
    ["rbxassetid://3142180107"] = {name = "Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231299"] = {name = "Bicycle", prices = {["default"] = 2.05}},
    ["rbxassetid://9108506670"] = {name = "Family Car", prices = {["default"] = 2.05}},
    ["rbxassetid://8925104785"] = {name = "Gyrocopter", prices = {["default"] = 32.81}},
    ["rbxassetid://8859231666"] = {name = "Classic Helicopter", prices = {["default"] = 2.1}},
    ["rbxassetid://8860682054"] = {name = "Classic Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231811"] = {name = "Motorbike", prices = {["default"] = 2.05}},
    ["rbxassetid://9108506795"] = {name = "Off-Road Car", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506884"] = {name = "Open Top Speeder", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231943"] = {name = "Classic Airplane", prices = {["default"] = 2.1}},
    ["rbxassetid://9108507006"] = {name = "Sports Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8859232022"] = {name = "Tandem Bicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1509328859"] = {name = "White Scooter", prices = {["default"] = 8.48}},
    ["rbxassetid://1306898856"] = {name = "White Skateboard", prices = {["default"] = 8.39}},
    ["rbxassetid://1256624956"] = {name = "White Snowboard", prices = {["default"] = 9.28}},
    ["rbxassetid://7165482807"] = {name = "Wing Trunk Car", prices = {["default"] = 9.75}},
    ["rbxassetid://8080952782"] = {name = "Festive Deliveries Present Truck", prices = {["default"] = 85.31}},
    ["rbxassetid://8190703270"] = {name = "Festive Deliveries Sleigh", prices = {["default"] = 12.11}},
    ["rbxassetid://7975097837"] = {name = "Festive Ice Skates", prices = {["default"] = 3.93}},
    ["rbxassetid://8190703329"] = {name = "Toy Rescue Helicopter", prices = {["default"] = 13.13}},
    ["rbxassetid://11697121962"] = {name = "Candy Snowmobile", prices = {["default"] = 12.44}},
    ["rbxassetid://11574949668"] = {name = "Giant Snowball", prices = {["default"] = 11.79}},
    ["rbxassetid://11764928443"] = {name = "Gingerbread Sleigh", prices = {["default"] = 97.05}},
    ["rbxassetid://11706055135"] = {name = "Husky Sled", prices = {["default"] = 33.8}},
    ["rbxassetid://11466900358"] = {name = "Icebreaker Ship", prices = {["default"] = 2.1}},
    ["rbxassetid://11768005537"] = {name = "Ice Plane", prices = {["default"] = 10.48}},
    ["rbxassetid://11706157454"] = {name = "Snowblower Toboggan", prices = {["default"] = 2.63}},
    ["rbxassetid://11582939967"] = {name = "Strawberry Shortcake Skates", prices = {["default"] = 474.92}},
    ["rbxassetid://11582928541"] = {name = "Strawberry Shortcake Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807321"] = {name = "Witch's Caravan", prices = {["default"] = 2.05}},
    ["rbxassetid://1509321524"] = {name = "Wood Scooter", prices = {["default"] = 6.96}},
    ["rbxassetid://1306899055"] = {name = "Wood Skateboard", prices = {["default"] = 7.03}},
    ["rbxassetid://4361544852"] = {name = "Airplane Propeller", prices = {["default"] = 2.05}},
    ["rbxassetid://4797806115"] = {name = "Angelic Propeller", prices = {["default"] = 2.05}},
    ["rbxassetid://2657671618"] = {name = "Anna Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4712355837"] = {name = "Astro Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4115251996"] = {name = "Axe Rattle", prices = {["default"] = 2.6}},
    ["rbxassetid://2657667102"] = {name = "Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779116"] = {name = "Balloons", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779170"] = {name = "Banana Plush", prices = {["default"] = 2.24}},
    ["rbxassetid://3009779233"] = {name = "Banana Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248143"] = {name = "Banjo", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749845"] = {name = "Bauble Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468615"] = {name = "Briefcase Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907018"] = {name = "Bubblegum Machine Rattle", prices = {["default"] = 2.05}},
    ["rbxassetid://3082046064"] = {name = "Bunny Plush", prices = {["default"] = 8.34}},
    ["rbxassetid://4470749083"] = {name = "Candle", prices = {["default"] = 2.1}},
    ["rbxassetid://6710107927"] = {name = "Candy Cannon", prices = {["default"] = 7262.42}},
    ["rbxassetid://3082046250"] = {name = "Carrot Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035756"] = {name = "Cat Plush", prices = {["default"] = 10.48}},
    ["rbxassetid://3009779289"] = {name = "Caticorn Rattle", prices = {["default"] = 4.19}},
    ["rbxassetid://3082047003"] = {name = "Chick Plush", prices = {["default"] = 4.07}},
    ["rbxassetid://3082046215"] = {name = "Chocolate Bunny Balloon", prices = {["default"] = 3.93}},
    ["rbxassetid://1257271764"] = {name = "Christmas Cat Rattle", prices = {["default"] = 2.33}},
    ["rbxassetid://1257273388"] = {name = "Christmas Doge Rattle", prices = {["default"] = 13.11}},
    ["rbxassetid://4470749153"] = {name = "Cookie Dough Plush", prices = {["default"] = 2.05}},
    ["rbxassetid://10979219546"] = {name = "Cotton Candy Stand", prices = {["default"] = 7.76}},
    ["rbxassetid://4115248463"] = {name = "Creepy Balloon", prices = {["default"] = 2.69}},
    ["rbxassetid://2408035767"] = {name = "Croc Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://4115248599"] = {name = "Crossbow Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468734"] = {name = "Cymbal Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://4822522594"] = {name = "Dandelion Propeller", prices = {["default"] = 2.63}},
    ["rbxassetid://4797806584"] = {name = "Didgeridoo", prices = {["default"] = 2.05}},
    ["rbxassetid://3009779323"] = {name = "Donut Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3454109877"] = {name = "Donut Throw Toy", prices = {["default"] = 65.56}},
    ["rbxassetid://3486907555"] = {name = "Dragon Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779349"] = {name = "Duck Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046102"] = {name = "Easter Bunny Plush", prices = {["default"] = 4.28}},
    ["rbxassetid://1555803323"] = {name = "Egg Rattle", prices = {["default"] = 6.39}},
    ["rbxassetid://2408051109"] = {name = "Elephant Plush", prices = {["default"] = 3.92}},
    ["rbxassetid://4470750254"] = {name = "Elf Plush", prices = {["default"] = 7.45}},
    ["rbxassetid://2657668953"] = {name = "Elf Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://5882028408"] = {name = "Eyeball Rattle", prices = {["default"] = 2.05}},
    ["rbxassetid://2408035763"] = {name = "Fancy Balloon", prices = {["default"] = 3.41}},
    ["rbxassetid://2408052395"] = {name = "Fancy Umbrella", prices = {["default"] = 2.52}},
    ["rbxassetid://3009779377"] = {name = "Flower Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291815"] = {name = "Flying Broomstick", prices = {["default"] = 4387.79}},
    ["rbxassetid://3454109803"] = {name = "Football Throw Toy", prices = {["default"] = 3.24}},
    ["rbxassetid://7368042855"] = {name = "Galaxy Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749638"] = {name = "Gift Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://1310513344"] = {name = "Glider", prices = {["default"] = 38.83}},
    ["rbxassetid://6936627177"] = {name = "Golden Maned Unicorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3142180004"] = {name = "Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907282"] = {name = "Griffin Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://1419098937"] = {name = "Heart Balloon", prices = {["default"] = 2.63}},
    ["rbxassetid://1419099271"] = {name = "Heart Plushie", prices = {["default"] = 2.1}},
    ["rbxassetid://2848331436"] = {name = "Heart Rattle", prices = {["default"] = 54.51}},
    ["rbxassetid://2657670910"] = {name = "Horse Plush", prices = {["default"] = 3.87}},
    ["rbxassetid://3818347838"] = {name = "Hotdog Stand", prices = {["default"] = 3.82}},
    ["rbxassetid://1555807694"] = {name = "Hugging Egg", prices = {["default"] = 118.13}},
    ["rbxassetid://4470749277"] = {name = "Ice Club Rattle", prices = {["default"] = 2.05}},
    ["rbxassetid://3009779419"] = {name = "Ice Cream Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://4361546643"] = {name = "Ice Cream Rattle", prices = {["default"] = 2.05}},
    ["rbxassetid://4470749342"] = {name = "Ice Pick Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052390"] = {name = "Inflatable Sword", prices = {["default"] = 2.63}},
    ["rbxassetid://2408051119"] = {name = "Jackhammer", prices = {["default"] = 2.63}},
    ["rbxassetid://3486908136"] = {name = "Kangaroo Pogo", prices = {["default"] = 2.05}},
    ["rbxassetid://4822522509"] = {name = "Lavender Bundle", prices = {["default"] = 2.63}},
    ["rbxassetid://3523677453"] = {name = "Lemonade Stand", prices = {["default"] = 3.93}},
    ["rbxassetid://6475613071"] = {name = "Lime Slice Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051107"] = {name = "Llama Plush", prices = {["default"] = 9.19}},
    ["rbxassetid://4661940658"] = {name = "Magic House Door", prices = {["default"] = 23.44}},
    ["rbxassetid://3009779472"] = {name = "Marsh Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779496"] = {name = "Marsh Plush", prices = {["default"] = 2.43}},
    ["rbxassetid://5057099190"] = {name = "Monkey Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099046"] = {name = "Monkey Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670913"] = {name = "Noob Balloon", prices = {["default"] = 2.5}},
    ["rbxassetid://3009779607"] = {name = "Octopus Plush", prices = {["default"] = 2.21}},
    ["rbxassetid://4470749788"] = {name = "Ornament Throw Toy", prices = {["default"] = 2.05}},
    ["rbxassetid://2657670921"] = {name = "Phoenix Plush", prices = {["default"] = 7.85}},
    ["rbxassetid://7368034465"] = {name = "Pink Cat Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544972"] = {name = "Plunger Grappling Hook", prices = {["default"] = 2.05}},
    ["rbxassetid://2408051114"] = {name = "Puppy Plush", prices = {["default"] = 4.98}},
    ["rbxassetid://3082046011"] = {name = "Rabbit Rattle", prices = {["default"] = 2.56}},
    ["rbxassetid://2408055079"] = {name = "Rainbow Wand", prices = {["default"] = 5.65}},
    ["rbxassetid://4470749750"] = {name = "Reindeer Leash", prices = {["default"] = 2.63}},
    ["rbxassetid://3009779583"] = {name = "Rocket Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749474"] = {name = "Santa Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750189"] = {name = "Santa Rattle", prices = {["default"] = 2.61}},
    ["rbxassetid://5061468835"] = {name = "Scroll Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://6475612857"] = {name = "Shuttle Pogo", prices = {["default"] = 2.05}},
    ["rbxassetid://5882028350"] = {name = "Skull Drum", prices = {["default"] = 4.82}},
    ["rbxassetid://4470749413"] = {name = "Sleigh Bells Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://6059308940"] = {name = "Snowball Launcher", prices = {["default"] = 2.05}},
    ["rbxassetid://2657671626"] = {name = "Snowman Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749691"] = {name = "Snowman Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750120"] = {name = "Sock Chew Toy", prices = {["default"] = 2.05}},
    ["rbxassetid://2408052387"] = {name = "Squid Plush", prices = {["default"] = 2.43}},
    ["rbxassetid://5061468930"] = {name = "Staff Ingredient", prices = {["default"] = 26.77}},
    ["rbxassetid://6768659222"] = {name = "Standard Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055085"] = {name = "Starpower Wand", prices = {["default"] = 3.23}},
    ["rbxassetid://3009779638"] = {name = "Telescope Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4710374217"] = {name = "Tennis Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4464390422"] = {name = "Turkey Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://3977264097"] = {name = "Unicorn Leash", prices = {["default"] = 8.55}},
    ["rbxassetid://3570154347"] = {name = "Unicorn Plush", prices = {["default"] = 98.31}},
    ["rbxassetid://2408055086"] = {name = "Wooden Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4155284126"] = {name = "Zombie Buffalo Plush", prices = {["default"] = 15.26}},
    ["rbxassetid://4880426741"] = {name = "Adventurer's Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426585"] = {name = "Adventurer's Sword", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048254"] = {name = "Amber Earrings", prices = {["default"] = 2.05}},
    ["rbxassetid://4849973461"] = {name = "Angel Wings", prices = {["default"] = 859.27}},
    ["rbxassetid://6380734633"] = {name = "Antenna", prices = {["default"] = 2.1}},
    ["rbxassetid://4849972567"] = {name = "Aviators", prices = {["default"] = 2.05}},
    ["rbxassetid://4849973554"] = {name = "Bat Wings", prices = {["default"] = 18.04}},
    ["rbxassetid://6380843886"] = {name = "Bee Hive", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734557"] = {name = "Bee Wings", prices = {["default"] = 3.94}},
    ["rbxassetid://4849973352"] = {name = "Beret", prices = {["default"] = 2.05}},
    ["rbxassetid://5881347869"] = {name = "Bewitched Hat", prices = {["default"] = 2.49}},
    ["rbxassetid://5415514537"] = {name = "Black 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415514707"] = {name = "Black Boots", prices = {["default"] = 5.1}},
    ["rbxassetid://5415514845"] = {name = "Black Cozy Hood", prices = {["default"] = 3.29}},
    ["rbxassetid://5415515017"] = {name = "Black Designer Backpack", prices = {["default"] = 2.59}},
    ["rbxassetid://4849975075"] = {name = "Black Fedora", prices = {["default"] = 2.63}},
    ["rbxassetid://5415515284"] = {name = "Black Hightops", prices = {["default"] = 6.24}},
    ["rbxassetid://5415515507"] = {name = "Black Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426690"] = {name = "Black Scarf", prices = {["default"] = 13.09}},
    ["rbxassetid://5415515653"] = {name = "Black Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849980085"] = {name = "Blue Cat Ear Headphones", prices = {["default"] = 12.59}},
    ["rbxassetid://5415515800"] = {name = "Blue Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048365"] = {name = "Bone Wings", prices = {["default"] = 2.05}},
    ["rbxassetid://4880426624"] = {name = "Briefcase", prices = {["default"] = 2.1}},
    ["rbxassetid://6706595341"] = {name = "Bunny Ear Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975457"] = {name = "Buttoned Ushanka", prices = {["default"] = 2.61}},
    ["rbxassetid://4849978837"] = {name = "Buzz Off! Skateboard", prices = {["default"] = 4.7}},
    ["rbxassetid://5415516304"] = {name = "Cassette", prices = {["default"] = 3.14}},
    ["rbxassetid://4849975557"] = {name = "Chef Hat", prices = {["default"] = 13.1}},
    ["rbxassetid://6380734302"] = {name = "Cherry Earrings", prices = {["default"] = 3.93}},
    ["rbxassetid://6706591422"] = {name = "Chick Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://6706592723"] = {name = "Chick Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975633"] = {name = "Chicken Hat", prices = {["default"] = 78.75}},
    ["rbxassetid://4849972658"] = {name = "Clout Goggles", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975702"] = {name = "Conductor Hat", prices = {["default"] = 7.97}},
    ["rbxassetid://4936545219"] = {name = "Cutlass", prices = {["default"] = 10.43}},
    ["rbxassetid://4849972740"] = {name = "Cyborg Shades", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037745"] = {name = "Daisy Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7601648534"] = {name = "Eco Blue Reusable Bottle Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542826699"] = {name = "Eco Blue Solar Panel Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810947"] = {name = "Eco Brown Branch Headphones", prices = {["default"] = 8.33}},
    ["rbxassetid://7542815049"] = {name = "Eco Brown Hiking Backpack", prices = {["default"] = 138.6}},
    ["rbxassetid://7542816175"] = {name = "Eco Green Leaf Afro", prices = {["default"] = 2.1}},
    ["rbxassetid://7542816369"] = {name = "Eco Green Leaf Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810810"] = {name = "Eco Orange Leaf Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542820583"] = {name = "Eco Orange Maple Cape", prices = {["default"] = 20.97}},
    ["rbxassetid://7542810709"] = {name = "Eco Orange Maple Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542817978"] = {name = "Eco Orange Maple Leaf Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://7542823324"] = {name = "Eco Orange Pumpkin Eyepatch", prices = {["default"] = 2.1}},
    ["rbxassetid://7542824283"] = {name = "Eco Orange Pumpkin Pie Wings", prices = {["default"] = 11.27}},
    ["rbxassetid://7542813412"] = {name = "Eco Red Cranberry Branch Wings", prices = {["default"] = 9.43}},
    ["rbxassetid://7542821672"] = {name = "Eco Red Mushroom Hood", prices = {["default"] = 2.63}},
    ["rbxassetid://6706593596"] = {name = "Egg Barrette", prices = {["default"] = 2.05}},
    ["rbxassetid://6706594347"] = {name = "Egg Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4850383048"] = {name = "Elf Hat", prices = {["default"] = 78.72}},
    ["rbxassetid://4849976006"] = {name = "Explorer Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495463"] = {name = "Eyepatch", prices = {["default"] = 4.66}},
    ["rbxassetid://6060998776"] = {name = "Festive Tree Hat", prices = {["default"] = 6.45}},
    ["rbxassetid://4853278462"] = {name = "Firey Aura", prices = {["default"] = 2.93}},
    ["rbxassetid://4849979365"] = {name = "First Aid Bag", prices = {["default"] = 2.63}},
    ["rbxassetid://4849976218"] = {name = "Flamenco Hat", prices = {["default"] = 3.89}},
    ["rbxassetid://6437127230"] = {name = "Flower Collar", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734218"] = {name = "Flower Crown", prices = {["default"] = 5.16}},
    ["rbxassetid://5415517076"] = {name = "Flowery Hair Bow", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048455"] = {name = "Forgotten Flower", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734014"] = {name = "Froggy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://6060998635"] = {name = "Fur Boots", prices = {["default"] = 12.36}},
    ["rbxassetid://5415517473"] = {name = "Gold Chain", prices = {["default"] = 62.82}},
    ["rbxassetid://5415517604"] = {name = "Gold Circle Glasses", prices = {["default"] = 3.44}},
    ["rbxassetid://5415517745"] = {name = "Gold Tiara", prices = {["default"] = 3.92}},
    ["rbxassetid://4849979471"] = {name = "Golden Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730894"] = {name = "Goth Shoes", prices = {["default"] = 103.21}},
    ["rbxassetid://4849976420"] = {name = "Green Lotus", prices = {["default"] = 5.25}},
    ["rbxassetid://7368039312"] = {name = "Growing Flower Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4489907389"] = {name = "Halo", prices = {["default"] = 1109.07}},
    ["rbxassetid://5444594659"] = {name = "Handheld", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976512"] = {name = "Head Chef", prices = {["default"] = 196.88}},
    ["rbxassetid://5067924536"] = {name = "Head Tie", prices = {["default"] = 2.21}},
    ["rbxassetid://6404037642"] = {name = "Headband", prices = {["default"] = 3.93}},
    ["rbxassetid://4849979572"] = {name = "Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521592"] = {name = "Hoop Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991420"] = {name = "Ice Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991330"] = {name = "Ice Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991245"] = {name = "Ice Wings", prices = {["default"] = 2.63}},
    ["rbxassetid://4849973617"] = {name = "Jade Moth Wings", prices = {["default"] = 6.56}},
    ["rbxassetid://4849979214"] = {name = "Jeff's Nametag", prices = {["default"] = 45.91}},
    ["rbxassetid://5415517859"] = {name = "Jetpack", prices = {["default"] = 2.25}},
    ["rbxassetid://5067924626"] = {name = "Kitsune Mask", prices = {["default"] = 2.35}},
    ["rbxassetid://4849973992"] = {name = "Lavender Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730364"] = {name = "Leaf Wings", prices = {["default"] = 4.86}},
    ["rbxassetid://6380730271"] = {name = "Leprechaun Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278902"] = {name = "Luggage", prices = {["default"] = 2.05}},
    ["rbxassetid://5067924890"] = {name = "Monkey King Crown", prices = {["default"] = 32.52}},
    ["rbxassetid://4849977086"] = {name = "Monocle", prices = {["default"] = 5.57}},
    ["rbxassetid://4849979887"] = {name = "Moon Tome", prices = {["default"] = 9.26}},
    ["rbxassetid://4849976759"] = {name = "Morion", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048545"] = {name = "Nautilus Shell Necklace", prices = {["default"] = 2.05}},
    ["rbxassetid://4849976912"] = {name = "Ninja Headband", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037449"] = {name = "Orange Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727237"] = {name = "Orange Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977244"] = {name = "Party Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://5415523249"] = {name = "Pearl Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727177"] = {name = "Picnic Basket", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518324"] = {name = "Pink 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518474"] = {name = "Pink Boots", prices = {["default"] = 5.25}},
    ["rbxassetid://5444594884"] = {name = "Pink Butterfly Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979637"] = {name = "Pink Cat Ear Headphones", prices = {["default"] = 52.45}},
    ["rbxassetid://5415518613"] = {name = "Pink Designer Backpack", prices = {["default"] = 2.26}},
    ["rbxassetid://4849972826"] = {name = "Pink Heart Glasses", prices = {["default"] = 53.97}},
    ["rbxassetid://5457768184"] = {name = "Pink Hightops", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518811"] = {name = "Pink Instant Camera", prices = {["default"] = 6.55}},
    ["rbxassetid://4849977427"] = {name = "Pink Lotus", prices = {["default"] = 2.1}},
    ["rbxassetid://5415520296"] = {name = "Pink Sneakers", prices = {["default"] = 2.05}},
    ["rbxassetid://4849977514"] = {name = "Pirate Hat", prices = {["default"] = 6.57}},
    ["rbxassetid://5444711861"] = {name = "Platinum Tiara", prices = {["default"] = 7.96}},
    ["rbxassetid://4849977607"] = {name = "Propeller Hat", prices = {["default"] = 97.02}},
    ["rbxassetid://4849972928"] = {name = "Purple Heart Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727007"] = {name = "Purple Masquerade Mask", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977695"] = {name = "Purple Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037362"] = {name = "Rain Boots", prices = {["default"] = 69.29}},
    ["rbxassetid://5415520831"] = {name = "Rain Hat", prices = {["default"] = 6.55}},
    ["rbxassetid://7498079214"] = {name = "RB Battles Trophy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977830"] = {name = "Red Beanie", prices = {["default"] = 2.1}},
    ["rbxassetid://6380847814"] = {name = "Red Masquerade Mask", prices = {["default"] = 3.45}},
    ["rbxassetid://5415520972"] = {name = "Red Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521183"] = {name = "Red Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973276"] = {name = "Reindeer Antlers", prices = {["default"] = 2.63}},
    ["rbxassetid://4933495361"] = {name = "Respectful Mustache", prices = {["default"] = 59.59}},
    ["rbxassetid://8151013513"] = {name = "RGB Headset", prices = {["default"] = 2.05}},
    ["rbxassetid://4849978102"] = {name = "Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495425"] = {name = "Ruff", prices = {["default"] = 16.68}},
    ["rbxassetid://4849978200"] = {name = "Sailor Cap", prices = {["default"] = 52.49}},
    ["rbxassetid://4850382817"] = {name = "Santa Hat", prices = {["default"] = 325.49}},
    ["rbxassetid://5881348094"] = {name = "Scythe", prices = {["default"] = 2.15}},
    ["rbxassetid://4853278537"] = {name = "Shadow Aura", prices = {["default"] = 47.2}},
    ["rbxassetid://4849980009"] = {name = "Shadow Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973681"] = {name = "Shadow Wings", prices = {["default"] = 116.4}},
    ["rbxassetid://4849972466"] = {name = "Shark Fin", prices = {["default"] = 3.89}},
    ["rbxassetid://4849973100"] = {name = "Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521379"] = {name = "Silver Chain", prices = {["default"] = 2.1}},
    ["rbxassetid://4849974434"] = {name = "Spike Collar", prices = {["default"] = 6.54}},
    ["rbxassetid://6380723429"] = {name = "Strawberry Hat", prices = {["default"] = 72.01}},
    ["rbxassetid://4849975162"] = {name = "Sun Tome", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976090"] = {name = "Sushi Skateboard", prices = {["default"] = 28.23}},
    ["rbxassetid://4849976985"] = {name = "Turtle Shell", prices = {["default"] = 3.89}},
    ["rbxassetid://4849978035"] = {name = "Watermelon Backpack", prices = {["default"] = 7.18}},
    ["rbxassetid://5415522308"] = {name = "White Designer Backpack", prices = {["default"] = 10.58}},
    ["rbxassetid://5415522533"] = {name = "White Purse", prices = {["default"] = 2.47}},
    ["rbxassetid://4849979019"] = {name = "Windup Key", prices = {["default"] = 13.84}},
    ["rbxassetid://4849977314"] = {name = "Witch Hat", prices = {["default"] = 2.13}},
    ["rbxassetid://4849978608"] = {name = "Wizard Hat", prices = {["default"] = 3.93}},
    ["rbxassetid://5415522859"] = {name = "Yellow Designer Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://5415522973"] = {name = "Yellow Instant Camera", prices = {["default"] = 3.92}},
    ["rbxassetid://5415523115"] = {name = "Yellow Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277758"] = {name = "Airplane Stroller", prices = {["default"] = 46.19}},
    ["rbxassetid://2657667120"] = {name = "Baby Basket Stroller", prices = {["default"] = 35.41}},
    ["rbxassetid://2761277454"] = {name = "Balloon Stroller", prices = {["default"] = 20.81}},
    ["rbxassetid://3009779202"] = {name = "Banana Stroller", prices = {["default"] = 3.75}},
    ["rbxassetid://3082046286"] = {name = "Bunny Stroller", prices = {["default"] = 23.61}},
    ["rbxassetid://3009779260"] = {name = "Cannon Stroller", prices = {["default"] = 3.82}},
    ["rbxassetid://3269748269"] = {name = "Car Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6475616233"] = {name = "Catapult Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248341"] = {name = "Cauldron Stroller", prices = {["default"] = 4.9}},
    ["rbxassetid://2408051111"] = {name = "Cradle Stroller", prices = {["default"] = 35.79}},
    ["rbxassetid://4361544460"] = {name = "Crate Stroller", prices = {["default"] = 2.05}},
    ["rbxassetid://3486905775"] = {name = "Dog House Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1408016951"] = {name = "Double Stroller", prices = {["default"] = 2.05}},
    ["rbxassetid://1406692267"] = {name = "Droplet Stroller", prices = {["default"] = 2.05}},
    ["rbxassetid://2761277656"] = {name = "Duck Stroller", prices = {["default"] = 40.67}},
    ["rbxassetid://3082046174"] = {name = "Easter Egg Stroller", prices = {["default"] = 24.94}},
    ["rbxassetid://2761277703"] = {name = "Egg Stroller", prices = {["default"] = 1496.25}},
    ["rbxassetid://4822522123"] = {name = "Flower Stroller", prices = {["default"] = 5.77}},
    ["rbxassetid://3009779395"] = {name = "French Fries Stroller", prices = {["default"] = 7.28}},
    ["rbxassetid://3082046130"] = {name = "Half Egg Stroller", prices = {["default"] = 22.52}},
    ["rbxassetid://3486906113"] = {name = "Hatched Egg Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2848462165"] = {name = "Heart Stroller", prices = {["default"] = 236.57}},
    ["rbxassetid://6475613319"] = {name = "High Heel Stroller", prices = {["default"] = 2.05}},
    ["rbxassetid://6967530077"] = {name = "Hover Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670917"] = {name = "Ice Cream Stroller", prices = {["default"] = 20.91}},
    ["rbxassetid://3486906383"] = {name = "Kangaroo Stroller", prices = {["default"] = 3.93}},
    ["rbxassetid://7368046225"] = {name = "Lunar Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936630605"] = {name = "Magic Carpet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936629525"] = {name = "Magic Moon Stroller", prices = {["default"] = 2.05}},
    ["rbxassetid://6309085791"] = {name = "Palanquin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936631399"] = {name = "Pelican Stroller", prices = {["default"] = 2.05}},
    ["rbxassetid://2657670918"] = {name = "Pizza Stroller", prices = {["default"] = 11.54}},
    ["rbxassetid://3009779443"] = {name = "Popsicle Stroller", prices = {["default"] = 7.49}},
    ["rbxassetid://6936628317"] = {name = "Princess Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://5882036757"] = {name = "Pumpkin Stroller", prices = {["default"] = 3.14}},
    ["rbxassetid://2408052388"] = {name = "Quad Stroller", prices = {["default"] = 237.17}},
    ["rbxassetid://6710108407"] = {name = "Rainbow Stroller", prices = {["default"] = 62.25}},
    ["rbxassetid://4470748252"] = {name = "Reindeer Stroller", prices = {["default"] = 26.25}},
    ["rbxassetid://8526099597"] = {name = "RGB Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2981204560"] = {name = "Rocket Ship Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://13986982302"] = {name = "Shopping Cart Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936628967"] = {name = "Teacup Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2982964426"] = {name = "Throne Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671637"] = {name = "Trike Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544584"] = {name = "Triple Stroller", prices = {["default"] = 2.05}},
    ["rbxassetid://2761277803"] = {name = "Unicorn Stroller", prices = {["default"] = 66.94}},
    ["rbxassetid://2466291803"] = {name = "Vampire Stroller", prices = {["default"] = 106.21}},
    ["rbxassetid://3066606234"] = {name = "Wheelbarrow Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://113061955717247"] = {name = "Admin Abuse Box", prices = {["default"] = 2.1}},
    ["rbxassetid://5888839551"] = {name = "Bat Box", prices = {["default"] = 41.67}},
    ["rbxassetid://4510471983"] = {name = "Golden Gift", prices = {["default"] = 829.5}},
    ["rbxassetid://5057100696"] = {name = "Monkey Box", prices = {["default"] = 104.51}},
    ["rbxassetid://6240246974"] = {name = "Ox Box", prices = {["default"] = 6.13}},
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