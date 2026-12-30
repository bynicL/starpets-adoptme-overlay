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
    ["rbxassetid://137637490639925"] = {name = "Royal Mistletroll", prices = {["default"] = 262.5, ["Fly"] = 860.61, ["Ride"] = 288.75, ["Fly|Ride"] = 551.24, ["Neon"] = 9187.5, ["Neon|Ride"] = 1794.35, ["Neon|Fly|Ride"] = 2009.49, ["Mega|Fly|Ride"] = 9777.51}},
    ["rbxassetid://140355753768438"] = {name = "Moonbeam Peacock", prices = {["default"] = 406.08, ["Ride"] = 425.25, ["Fly|Ride"] = 535.5, ["Neon|Ride"] = 3074.72, ["Neon|Fly|Ride"] = 2867.94}},
    ["rbxassetid://18117855573"] = {name = "Balloon Unicorn", prices = {["default"] = 6563.82, ["Ride"] = 5906.25, ["Fly|Ride"] = 5735.63, ["Neon|Fly|Ride"] = 20324.81, ["Mega|Fly|Ride"] = 72251.93}},
    ["rbxassetid://75782719698946"] = {name = "Red Dutch Guinea Pig", prices = {["default"] = 123.64, ["Ride"] = 191.75, ["Fly|Ride"] = 266.8, ["Neon"] = 603.75, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 953.12, ["Mega|Fly|Ride"] = 4572.99}},
    ["rbxassetid://5067924142"] = {name = "Albino Monkey", prices = {["default"] = 686.2, ["Ride"] = 757.05, ["Fly|Ride"] = 616.88, ["Neon|Fly|Ride"] = 1775.82, ["Mega|Fly|Ride"] = 6165.38}},
    ["rbxassetid://108312620331321"] = {name = "Villain Gibbon", prices = {["default"] = 6.36, ["Ride"] = 33.45, ["Fly|Ride"] = 82.58, ["Neon"] = 34.13, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 116.82, ["Mega"] = 359.31, ["Mega|Ride"] = 461.19, ["Mega|Fly|Ride"] = 599.54}},
    ["rbxassetid://17255958862"] = {name = "Alicorn", prices = {["default"] = 2.1, ["Fly"] = 33.36, ["Ride"] = 24.94, ["Fly|Ride"] = 60.38, ["Neon"] = 15.74, ["Neon|Ride"] = 40.69, ["Neon|Fly|Ride"] = 115.5, ["Mega"] = 111.88, ["Mega|Ride"] = 188.99, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://90170598608675"] = {name = "Moonbeam Butterfly", prices = {["default"] = 129.09, ["Fly"] = 72.19, ["Ride"] = 139.86, ["Neon"] = 694.32, ["Neon|Fly"] = 860.61, ["Neon|Ride"] = 846.62, ["Neon|Fly|Ride"] = 1707.21, ["Mega"] = 1865.34, ["Mega|Ride"] = 1319.95, ["Mega|Fly|Ride"] = 1389.87}},
    ["rbxassetid://7126722445"] = {name = "Goldhorn", prices = {["default"] = 23.39, ["Fly"] = 154.48, ["Ride"] = 42, ["Fly|Ride"] = 85.49, ["Neon"] = 307.82, ["Neon|Ride"] = 173.25, ["Neon|Fly|Ride"] = 236.25, ["Mega"] = 2100, ["Mega|Ride"] = 721.88, ["Mega|Fly|Ride"] = 988.56}},
    ["rbxassetid://13186021971"] = {name = "Cuddly Candle", prices = {["default"] = 19.67, ["Fly"] = 43.04, ["Ride"] = 26.25, ["Fly|Ride"] = 51.97, ["Neon"] = 201.17, ["Neon|Ride"] = 115.12, ["Neon|Fly|Ride"] = 144.16, ["Mega|Fly|Ride"] = 572.33}},
    ["rbxassetid://14146196672"] = {name = "Gargoyle", prices = {["default"] = 40.69, ["Fly"] = 138.34, ["Ride"] = 52.5, ["Fly|Ride"] = 103.28, ["Neon"] = 274.32, ["Neon|Fly"] = 345.87, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 307.85, ["Mega|Ride"] = 932.68, ["Mega|Fly|Ride"] = 937.81}},
    ["rbxassetid://129762233626342"] = {name = "Royal Moon Egg", prices = {["default"] = 64.32}},
    ["rbxassetid://89693546199400"] = {name = "Cupid Dragon", prices = {["default"] = 330.23, ["Fly"] = 354.38, ["Ride"] = 395.9, ["Fly|Ride"] = 461.47, ["Neon|Fly|Ride"] = 1378.13, ["Mega|Ride"] = 5073, ["Mega|Fly|Ride"] = 4776.3}},
    ["rbxassetid://8665606875"] = {name = "Dancing Dragon", prices = {["default"] = 105, ["Fly"] = 129.94, ["Ride"] = 111.57, ["Fly|Ride"] = 184.48, ["Neon|Ride"] = 572.31, ["Neon|Fly|Ride"] = 545.2, ["Mega|Fly|Ride"] = 2374.17}},
    ["rbxassetid://110411427278536"] = {name = "Huntsman Robin", prices = {["default"] = 2.1, ["Ride"] = 74.82, ["Neon"] = 13.13, ["Neon|Ride"] = 62.42, ["Mega"] = 91.88, ["Mega|Fly|Ride"] = 197.96}},
    ["rbxassetid://10925517718"] = {name = "Lava Dragon", prices = {["default"] = 122.07, ["Ride"] = 128.63, ["Fly|Ride"] = 165.38, ["Neon"] = 562.17, ["Neon|Ride"] = 460.43, ["Neon|Fly|Ride"] = 393.75, ["Mega|Fly|Ride"] = 1771.88}},
    ["rbxassetid://4797806482"] = {name = "Diamond Griffin", prices = {["default"] = 2.1, ["Fly"] = 23.67, ["Ride"] = 16.15, ["Fly|Ride"] = 39.38, ["Neon"] = 13.13, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 111.57, ["Mega"] = 1019.82, ["Mega|Ride"] = 326.82, ["Mega|Fly|Ride"] = 239.35}},
    ["rbxassetid://122648024705835"] = {name = "Scarebear", prices = {["default"] = 26.24, ["Ride"] = 53.82, ["Fly|Ride"] = 78.75, ["Neon"] = 184.21, ["Neon|Ride"] = 155.7, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 525, ["Mega|Ride"] = 661.6, ["Mega|Fly|Ride"] = 798}},
    ["rbxassetid://13104102169"] = {name = "Danger Egg", prices = {["default"] = 40.69}},
    ["rbxassetid://133163961974577"] = {name = "2D Doggy", prices = {["default"] = 57.28, ["Ride"] = 258.2, ["Fly|Ride"] = 717.53, ["Neon"] = 249.38, ["Neon|Fly"] = 430.32, ["Neon|Ride"] = 393.75, ["Mega"] = 2009.49, ["Mega|Ride"] = 1613.62, ["Mega|Fly|Ride"] = 1785}},
    ["rbxassetid://126071806166898"] = {name = "Evil Chick", prices = {["default"] = 11.82, ["Ride"] = 28.88, ["Fly|Ride"] = 140.89, ["Neon"] = 52.5, ["Neon|Ride"] = 100.62, ["Neon|Fly|Ride"] = 159.23, ["Mega|Ride"] = 471.19, ["Mega|Fly|Ride"] = 456.59}},
    ["rbxassetid://5721843247"] = {name = "Dodo", prices = {["default"] = 32.81, ["Fly"] = 141.81, ["Ride"] = 52.49, ["Fly|Ride"] = 113.28, ["Neon"] = 276.71, ["Neon|Ride"] = 231.48, ["Neon|Fly|Ride"] = 353.98, ["Mega"] = 1286.25, ["Mega|Ride"] = 1844.73, ["Mega|Fly|Ride"] = 916.13}},
    ["rbxassetid://119640582603552"] = {name = "Violet Butterfly", prices = {["default"] = 49.23, ["Ride"] = 57.18, ["Fly|Ride"] = 187.2, ["Neon"] = 210, ["Neon|Fly"] = 1147.83, ["Neon|Ride"] = 287.24, ["Neon|Fly|Ride"] = 359.31, ["Mega"] = 950.97, ["Mega|Ride"] = 4302.97, ["Mega|Fly|Ride"] = 1288.75}},
    ["rbxassetid://16088264958"] = {name = "Volcanic Rhino", prices = {["default"] = 21.87, ["Ride"] = 31.14, ["Fly|Ride"] = 105.44, ["Neon"] = 140.39, ["Neon|Ride"] = 338.79, ["Neon|Fly|Ride"] = 603.75, ["Mega"] = 1207.92, ["Mega|Ride"] = 1422.75, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://75251818654427"] = {name = "Apple Owl", prices = {["default"] = 45.7, ["Fly"] = 154.91, ["Ride"] = 86.08, ["Neon"] = 144.15, ["Neon|Fly"] = 1147.83, ["Neon|Ride"] = 166.32, ["Neon|Fly|Ride"] = 287.24, ["Mega|Ride"] = 3227.23, ["Mega|Fly|Ride"] = 774.55}},
    ["rbxassetid://3181727433"] = {name = "Dragon", prices = {["default"] = 3.94, ["Fly"] = 16.95, ["Ride"] = 17.07, ["Fly|Ride"] = 45.94, ["Neon"] = 22.32, ["Neon|Fly"] = 86.08, ["Neon|Ride"] = 44.18, ["Neon|Fly|Ride"] = 91.87, ["Mega"] = 129.1, ["Mega|Fly"] = 236.25, ["Mega|Ride"] = 212.58, ["Mega|Fly|Ride"] = 286.95}},
    ["rbxassetid://121496682360324"] = {name = "Sugar Axolotl", prices = {["default"] = 287.2, ["Fly"] = 459.38, ["Ride"] = 287.24, ["Fly|Ride"] = 354.77, ["Neon"] = 1383.45, ["Neon|Ride"] = 1719.04, ["Neon|Fly|Ride"] = 1229.64, ["Mega"] = 10757.41, ["Mega|Fly|Ride"] = 5421.94}},
    ["rbxassetid://11694854226"] = {name = "Shetland Pony Light Brown", prices = {["default"] = 11.74, ["Ride"] = 26.25, ["Fly|Ride"] = 144.16, ["Neon"] = 156.19, ["Neon|Ride"] = 144.16, ["Neon|Fly|Ride"] = 170.63}},
    ["rbxassetid://4797806957"] = {name = "Golden Unicorn", prices = {["default"] = 3.93, ["Fly"] = 46.12, ["Ride"] = 19.21, ["Fly|Ride"] = 45.94, ["Neon"] = 56.44, ["Neon|Ride"] = 78.49, ["Neon|Fly|Ride"] = 98.44, ["Mega|Ride"] = 430.32, ["Mega|Fly|Ride"] = 530.9}},
    ["rbxassetid://110822620060051"] = {name = "Frost Phoenix", prices = {["default"] = 55.13, ["Fly"] = 70.95, ["Ride"] = 63, ["Fly|Ride"] = 116.96, ["Neon"] = 175.77, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 1290.9, ["Mega|Ride"] = 903.65, ["Mega|Fly|Ride"] = 1004.76}},
    ["rbxassetid://13894724323"] = {name = "Billy Goat", prices = {["default"] = 15.48, ["Ride"] = 32.82, ["Fly|Ride"] = 118.13, ["Neon"] = 72.21, ["Neon|Ride"] = 85.31, ["Neon|Fly|Ride"] = 172.14, ["Mega"] = 541.9, ["Mega|Ride"] = 461.19}},
    ["rbxassetid://123037843357105"] = {name = "Glormy Leo", prices = {["default"] = 169.4, ["Fly"] = 262.5, ["Ride"] = 196.24, ["Fly|Ride"] = 263.64, ["Neon"] = 603.75, ["Neon|Ride"] = 725.06, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 6454.46, ["Mega|Fly|Ride"] = 2100}},
    ["rbxassetid://12479078933"] = {name = "Southeast Asia Egg", prices = {["default"] = 18.38}},
    ["rbxassetid://122739780018633"] = {name = "Quetzalcoatl", prices = {["default"] = 3.56, ["Fly"] = 21.53, ["Ride"] = 19.69, ["Fly|Ride"] = 54.01, ["Neon"] = 14.44, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 174.57, ["Mega"] = 108.4, ["Mega|Ride"] = 124.69, ["Mega|Fly|Ride"] = 388.5}},
    ["rbxassetid://70953296065239"] = {name = "Frostbite Bear", prices = {["default"] = 244.18, ["Fly"] = 417.41, ["Ride"] = 326.82, ["Fly|Ride"] = 347.82, ["Neon"] = 1537.94, ["Neon|Ride"] = 1246.88, ["Neon|Fly|Ride"] = 1521.19, ["Mega|Ride"] = 51882.76, ["Mega|Fly|Ride"] = 5881.09}},
    ["rbxassetid://14978701948"] = {name = "Scarecrow Crow", prices = {["default"] = 8.61, ["Fly"] = 57.66, ["Ride"] = 27.57, ["Fly|Ride"] = 79.37, ["Neon"] = 79.59, ["Neon|Fly"] = 144.16, ["Neon|Ride"] = 84.76, ["Neon|Fly|Ride"] = 144.16, ["Mega"] = 648.38, ["Mega|Fly"] = 1076.87, ["Mega|Ride"] = 523.89, ["Mega|Fly|Ride"] = 513.21}},
    ["rbxassetid://11191341630"] = {name = "Jousting Horse", prices = {["default"] = 103.69, ["Fly"] = 129.1, ["Ride"] = 107.16, ["Fly|Ride"] = 272.06, ["Neon"] = 615.64, ["Neon|Ride"] = 467.25, ["Neon|Fly|Ride"] = 500.07, ["Mega|Ride"] = 6074.25, ["Mega|Fly|Ride"] = 2044.54}},
    ["rbxassetid://76801905892592"] = {name = "Royal Aztec Egg", prices = {["default"] = 43.32}},
    ["rbxassetid://98801943598121"] = {name = "Priceless Shrimp", prices = {["default"] = 15.89, ["Ride"] = 72.09, ["Fly|Ride"] = 262.5, ["Neon"] = 66.7, ["Neon|Ride"] = 208.71, ["Neon|Fly|Ride"] = 430.32, ["Mega"] = 704.26, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 769.04}},
    ["rbxassetid://95214789806437"] = {name = "Aztec Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://18515755354"] = {name = "Cheetah", prices = {["default"] = 193.62, ["Ride"] = 356.5, ["Neon|Ride"] = 711.38, ["Mega|Fly|Ride"] = 2352}},
    ["rbxassetid://18117855114"] = {name = "Corn Doggo", prices = {["default"] = 157.5, ["Ride"] = 201.17, ["Fly|Ride"] = 290.99, ["Neon"] = 461.16, ["Neon|Ride"] = 330.27, ["Neon|Fly|Ride"] = 717.53, ["Mega"] = 1750.88, ["Mega|Ride"] = 1721.21, ["Mega|Fly|Ride"] = 1509.38}},
    ["rbxassetid://8972175010"] = {name = "Woodland Egg", prices = {["default"] = 39.38}},
    ["rbxassetid://3710823011"] = {name = "Golden Penguin", prices = {["default"] = 51.12, ["Fly"] = 91.25, ["Ride"] = 45.91, ["Fly|Ride"] = 82.69, ["Neon"] = 461.16, ["Neon|Ride"] = 429.24, ["Neon|Fly|Ride"] = 391.13, ["Mega"] = 4302.97, ["Mega|Fly|Ride"] = 1447.69}},
    ["rbxassetid://136490701345923"] = {name = "Glormy Crab", prices = {["default"] = 6.04, ["Fly"] = 53.04, ["Ride"] = 26.24, ["Fly|Ride"] = 144.16, ["Neon"] = 19.38, ["Neon|Fly"] = 201.17, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 215.16, ["Mega"] = 190.32, ["Mega|Fly"] = 377.03, ["Mega|Fly|Ride"] = 338.87}},
    ["rbxassetid://14782580581"] = {name = "Vampire Dragon", prices = {["default"] = 313.69, ["Fly"] = 301.88, ["Ride"] = 301.88, ["Fly|Ride"] = 374.07, ["Neon|Ride"] = 3872.68, ["Neon|Fly|Ride"] = 2625, ["Mega|Fly|Ride"] = 4946.82}},
    ["rbxassetid://88405494856204"] = {name = "Solaris", prices = {["default"] = 67.24, ["Fly"] = 108.94, ["Ride"] = 77.44, ["Fly|Ride"] = 103.69, ["Neon"] = 250.51, ["Neon|Fly"] = 307.82, ["Neon|Ride"] = 261.71, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 1611.48, ["Mega|Fly|Ride"] = 2151.5}},
    ["rbxassetid://84468510887759"] = {name = "Orchid Butterfly", prices = {["default"] = 2530.04, ["Ride"] = 3098.91, ["Fly|Ride"] = 2454.38, ["Neon"] = 15372.34, ["Neon|Fly|Ride"] = 14548.32}},
    ["rbxassetid://11109286837"] = {name = "Lava Wolf", prices = {["default"] = 26.25, ["Fly"] = 230.22, ["Ride"] = 37.67, ["Fly|Ride"] = 105, ["Neon"] = 247.68, ["Neon|Ride"] = 232.36, ["Neon|Fly|Ride"] = 670.69, ["Mega"] = 1936.34, ["Mega|Ride"] = 1921.28, ["Mega|Fly|Ride"] = 1291.33}},
    ["rbxassetid://12403863809"] = {name = "Albino Gorilla", prices = {["default"] = 99.46, ["Ride"] = 122.2, ["Fly|Ride"] = 112.88, ["Neon"] = 656.25, ["Neon|Ride"] = 461.16, ["Neon|Fly|Ride"] = 597.23, ["Mega"] = 6454.46, ["Mega|Fly|Ride"] = 1999.24}},
    ["rbxassetid://6060988121"] = {name = "Snow Owl", prices = {["default"] = 22.73, ["Fly"] = 39.88, ["Ride"] = 32.82, ["Fly|Ride"] = 92.53, ["Neon"] = 170.63, ["Neon|Fly"] = 175.25, ["Neon|Ride"] = 127.32, ["Neon|Fly|Ride"] = 195.57, ["Mega"] = 846.97, ["Mega|Ride"] = 736.76, ["Mega|Fly|Ride"] = 616.88}},
    ["rbxassetid://112630556645658"] = {name = "Moon Egg", prices = {["default"] = 9.45}},
    ["rbxassetid://10357473556"] = {name = "Golden Chow-Chow", prices = {["default"] = 52.48, ["Ride"] = 49.5, ["Fly|Ride"] = 124.69, ["Neon|Ride"] = 525}},
    ["rbxassetid://5721843384"] = {name = "Fossil Egg", prices = {["default"] = 36.75}},
    ["rbxassetid://92775688228060"] = {name = "Papa Moose", prices = {["default"] = 208.68, ["Ride"] = 215.16, ["Fly|Ride"] = 271.69, ["Neon"] = 1384.49, ["Neon|Ride"] = 1276.92, ["Neon|Fly|Ride"] = 920.84, ["Mega|Fly|Ride"] = 5775}},
    ["rbxassetid://12479991588"] = {name = "Frost Unicorn", prices = {["default"] = 589.6, ["Fly"] = 615.54, ["Ride"] = 506.88, ["Fly|Ride"] = 551.25, ["Neon|Fly|Ride"] = 1882.56, ["Mega|Fly|Ride"] = 5738.01}},
    ["rbxassetid://9661880325"] = {name = "Zodiac Minion Egg", prices = {["default"] = 6.33}},
    ["rbxassetid://7126719832"] = {name = "Phoenix", prices = {["default"] = 24.87, ["Fly"] = 42.3, ["Ride"] = 42, ["Fly|Ride"] = 64.13, ["Neon"] = 273.26, ["Neon|Fly"] = 307.82, ["Neon|Ride"] = 159, ["Neon|Fly|Ride"] = 179.29, ["Mega|Ride"] = 817.59, ["Mega|Fly|Ride"] = 801.75}},
    ["rbxassetid://119386690822810"] = {name = "Royal Fairytale Egg", prices = {["default"] = 9.18}},
    ["rbxassetid://4440866299"] = {name = "Crow", prices = {["default"] = 5118.75, ["Fly|Ride"] = 4856.25, ["Neon|Fly|Ride"] = 10762.5, ["Mega|Fly|Ride"] = 40473.57}},
    ["rbxassetid://4797806531"] = {name = "Diamond Unicorn", prices = {["default"] = 10.13, ["Ride"] = 21.53, ["Fly|Ride"] = 57.75, ["Neon"] = 108.52, ["Neon|Ride"] = 107.63, ["Neon|Fly|Ride"] = 273.26, ["Mega"] = 717.53, ["Mega|Ride"] = 1514.63, ["Mega|Fly|Ride"] = 858.45}},
    ["rbxassetid://88817325500927"] = {name = "Kraken", prices = {["default"] = 11.81, ["Fly"] = 80.7, ["Ride"] = 27.99, ["Fly|Ride"] = 105.6, ["Neon"] = 109.74, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 860.61, ["Mega|Ride"] = 429.24, ["Mega|Fly|Ride"] = 461.19}},
    ["rbxassetid://9490243442"] = {name = "Diamond King Penguin", prices = {["default"] = 131.03, ["Ride"] = 128.63, ["Fly|Ride"] = 142.58, ["Neon|Ride"] = 528.21, ["Neon|Fly|Ride"] = 1538.06}},
    ["rbxassetid://107787284008278"] = {name = "Primal Kaijunior", prices = {["default"] = 9.18, ["Ride"] = 33.45, ["Fly|Ride"] = 129.1, ["Neon"] = 57.75, ["Neon|Ride"] = 112.25, ["Neon|Fly|Ride"] = 307.85, ["Mega"] = 430.32, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://4506837037"] = {name = "Arctic Reindeer", prices = {["default"] = 1574.93, ["Fly"] = 2247.68, ["Ride"] = 1754.16, ["Fly|Ride"] = 1572.38, ["Neon|Fly|Ride"] = 4302.97, ["Mega|Fly|Ride"] = 10498.69}},
    ["rbxassetid://4184878149"] = {name = "Bat Dragon", prices = {["default"] = 35348.35, ["Fly"] = 57373.54, ["Ride"] = 30187.5, ["Fly|Ride"] = 24990, ["Neon|Fly"] = 75321.41, ["Neon|Ride"] = 65625, ["Neon|Fly|Ride"] = 62998.95, ["Mega"] = 210000, ["Mega|Fly|Ride"] = 194661.63}},
    ["rbxassetid://118641789458122"] = {name = "Gilded Snake", prices = {["default"] = 12.84, ["Ride"] = 32.05, ["Fly|Ride"] = 215.16, ["Neon"] = 149.14, ["Neon|Ride"] = 144.16, ["Neon|Fly|Ride"] = 295.32, ["Mega"] = 1468.69, ["Mega|Ride"] = 1115.63, ["Mega|Fly|Ride"] = 954.84}},
    ["rbxassetid://71844856693163"] = {name = "Purrowl", prices = {["default"] = 2.1, ["Fly"] = 31.21, ["Ride"] = 30.16, ["Fly|Ride"] = 78.75, ["Neon"] = 11.81, ["Neon|Fly"] = 61.34, ["Neon|Ride"] = 51.11, ["Neon|Fly|Ride"] = 98.44, ["Mega"] = 97.13, ["Mega|Ride"] = 165.67, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://7195311687"] = {name = "Mythic Egg", prices = {["default"] = 19.57}},
    ["rbxassetid://102330087609546"] = {name = "Fire Mare", prices = {["default"] = 4.98, ["Ride"] = 32.74, ["Fly|Ride"] = 101.14, ["Neon"] = 31.49, ["Neon|Ride"] = 58.05, ["Neon|Fly|Ride"] = 144.16, ["Mega"] = 261.19, ["Mega|Fly"] = 656.25, ["Mega|Ride"] = 307.85, ["Mega|Fly|Ride"] = 543.05}},
    ["rbxassetid://16659215347"] = {name = "Candyfloss Chick", prices = {["default"] = 960.75, ["Ride"] = 853.13, ["Fly|Ride"] = 892.5, ["Neon|Fly|Ride"] = 2754.94, ["Mega|Fly|Ride"] = 12450.63}},
    ["rbxassetid://9281950769"] = {name = "Sugar Glider", prices = {["default"] = 1304.6, ["Ride"] = 1219.32, ["Fly|Ride"] = 1229.81, ["Neon|Fly|Ride"] = 4152.38, ["Mega|Fly|Ride"] = 14686.88}},
    ["rbxassetid://15485137935"] = {name = "Fleur De Ice", prices = {["default"] = 11.58, ["Fly"] = 53.04, ["Ride"] = 26.24, ["Fly|Ride"] = 97.58, ["Neon"] = 72.08, ["Neon|Ride"] = 91.09, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 461.19, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 684.2}},
    ["rbxassetid://6498256269"] = {name = "Ocean Egg", prices = {["default"] = 26.24}},
    ["rbxassetid://8704877940"] = {name = "Lavender Dragon", prices = {["default"] = 62.99, ["Fly"] = 101.07, ["Ride"] = 76.13, ["Fly|Ride"] = 130.19, ["Neon"] = 424.27, ["Neon|Ride"] = 398.04, ["Neon|Fly|Ride"] = 367.92, ["Mega|Fly|Ride"] = 1865.34}},
    ["rbxassetid://13685038182"] = {name = "Leviathan", prices = {["default"] = 76.31, ["Ride"] = 136.87, ["Fly|Ride"] = 163.53, ["Neon"] = 450.19, ["Neon|Ride"] = 521.01, ["Neon|Fly|Ride"] = 529.28, ["Mega|Fly|Ride"] = 1947.75}},
    ["rbxassetid://4797806358"] = {name = "Diamond Dragon", prices = {["default"] = 2.1, ["Ride"] = 15.74, ["Fly|Ride"] = 43.14, ["Neon"] = 39.38, ["Neon|Fly"] = 71.01, ["Neon|Ride"] = 72.09, ["Neon|Fly|Ride"] = 244.21, ["Mega"] = 615.69, ["Mega|Fly|Ride"] = 617.49}},
    ["rbxassetid://5862774327"] = {name = "Cerberus", prices = {["default"] = 59.82, ["Fly"] = 70.68, ["Ride"] = 65.4, ["Fly|Ride"] = 111.56, ["Neon|Ride"] = 315.51, ["Neon|Fly|Ride"] = 328.12, ["Mega|Fly|Ride"] = 1110.46}},
    ["rbxassetid://74012786571707"] = {name = "Three Blind Mice", prices = {["default"] = 2.1, ["Ride"] = 34.12, ["Neon"] = 21, ["Neon|Ride"] = 152.06, ["Neon|Fly|Ride"] = 430.32, ["Mega"] = 144.16, ["Mega|Ride"] = 172.14, ["Mega|Fly|Ride"] = 645.45}},
    ["rbxassetid://15931348363"] = {name = "Criosphinx", prices = {["default"] = 10.48, ["Fly"] = 36.59, ["Ride"] = 29.5, ["Fly|Ride"] = 95.82, ["Neon"] = 58.1, ["Neon|Ride"] = 103.58, ["Neon|Fly|Ride"] = 140.94, ["Mega"] = 1050, ["Mega|Fly|Ride"] = 474.42}},
    ["rbxassetid://118278167134251"] = {name = "Influencer Gibbon", prices = {["default"] = 18.38, ["Ride"] = 61.42, ["Fly|Ride"] = 65.63, ["Neon"] = 131.25, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 639, ["Mega|Ride"] = 566.93, ["Mega|Fly|Ride"] = 1179.3}},
    ["rbxassetid://17059982206"] = {name = "Dimorphodon", prices = {["default"] = 11.82, ["Fly"] = 85.12, ["Ride"] = 27.57, ["Fly|Ride"] = 59.01, ["Neon"] = 144.16, ["Neon|Ride"] = 112.98, ["Neon|Fly|Ride"] = 105, ["Mega|Ride"] = 385.1, ["Mega|Fly|Ride"] = 528.21}},
    ["rbxassetid://119212313534429"] = {name = "Giant Panda", prices = {["default"] = 6851.25, ["Ride"] = 5570.25, ["Fly|Ride"] = 5643.75, ["Neon"] = 35429.63, ["Neon|Fly|Ride"] = 24524.73}},
    ["rbxassetid://6060998707"] = {name = "Frost Fury", prices = {["default"] = 237.56, ["Fly"] = 240.19, ["Ride"] = 249.38, ["Fly|Ride"] = 271.67, ["Neon"] = 656.25, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 573.56, ["Mega|Fly|Ride"] = 1640.63}},
    ["rbxassetid://88882779021298"] = {name = "Kitty Bat", prices = {["default"] = 18.38, ["Fly"] = 50.57, ["Ride"] = 49.85, ["Fly|Ride"] = 101.07, ["Neon"] = 78.75, ["Neon|Ride"] = 96.36, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 352.66, ["Mega|Ride"] = 351.74, ["Mega|Fly|Ride"] = 391.12}},
    ["rbxassetid://16441372760"] = {name = "Diamond Mahi Mahi", prices = {["default"] = 2.1, ["Ride"] = 15.74, ["Fly|Ride"] = 52.47, ["Neon"] = 26.25, ["Neon|Ride"] = 57, ["Mega"] = 461.19, ["Mega|Fly|Ride"] = 1538.06}},
    ["rbxassetid://3199974169"] = {name = "Royal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://84714602656867"] = {name = "Slimingo", prices = {["default"] = 24.65, ["Fly"] = 120.73, ["Ride"] = 64.3, ["Fly|Ride"] = 133.88, ["Neon"] = 120.75, ["Neon|Fly"] = 307.82, ["Neon|Ride"] = 144.16, ["Neon|Fly|Ride"] = 287.24, ["Mega"] = 354.38, ["Mega|Ride"] = 418.95, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://3409443710"] = {name = "Giraffe", prices = {["default"] = 15523.91, ["Ride"] = 15525.06, ["Fly|Ride"] = 12600, ["Neon|Fly|Ride"] = 23625, ["Mega|Fly|Ride"] = 131250}},
    ["rbxassetid://121215031043780"] = {name = "Velocirooster", prices = {["default"] = 79.61, ["Ride"] = 97.13, ["Fly|Ride"] = 182.44, ["Neon"] = 328.13, ["Neon|Ride"] = 373.47, ["Neon|Fly|Ride"] = 380.83, ["Mega"] = 2295.65, ["Mega|Fly|Ride"] = 2009.49}},
    ["rbxassetid://5067925034"] = {name = "Ninja Monkey", prices = {["default"] = 52.43, ["Fly"] = 100.09, ["Ride"] = 65.63, ["Fly|Ride"] = 127.32, ["Neon|Fly"] = 461.16, ["Neon|Ride"] = 340.11, ["Neon|Fly|Ride"] = 335.98, ["Mega|Fly|Ride"] = 1470}},
    ["rbxassetid://10618035564"] = {name = "Baku", prices = {["default"] = 7.87, ["Ride"] = 22.58, ["Fly|Ride"] = 52.38, ["Neon"] = 152.78, ["Neon|Ride"] = 94.67, ["Neon|Fly|Ride"] = 129.94, ["Mega"] = 416.33, ["Mega|Ride"] = 484.25, ["Mega|Fly|Ride"] = 390.96}},
    ["rbxassetid://13665641282"] = {name = "Shark Puppy", prices = {["default"] = 473.82, ["Fly"] = 616.88, ["Ride"] = 498.75, ["Fly|Ride"] = 615.34, ["Neon"] = 2293.5, ["Neon|Ride"] = 1470, ["Neon|Fly|Ride"] = 1666.03, ["Mega|Ride"] = 6598.61, ["Mega|Fly|Ride"] = 6149.85}},
    ["rbxassetid://119447343321908"] = {name = "Tealwood Monster", prices = {["default"] = 4.59, ["Ride"] = 37.17, ["Neon"] = 21, ["Neon|Ride"] = 102.88, ["Neon|Fly|Ride"] = 144.16, ["Mega"] = 131.1, ["Mega|Ride"] = 190.14, ["Mega|Fly|Ride"] = 372.6}},
    ["rbxassetid://85568505745239"] = {name = "Latte Kitsune", prices = {["default"] = 83.91, ["Fly"] = 131.25, ["Ride"] = 114.19, ["Fly|Ride"] = 169.32, ["Neon"] = 446.44, ["Neon|Ride"] = 446.11, ["Neon|Fly|Ride"] = 459.38, ["Mega|Fly|Ride"] = 1567.13}},
    ["rbxassetid://3181727727"] = {name = "Griffin", prices = {["default"] = 11.19, ["Fly"] = 18.35, ["Ride"] = 19.38, ["Fly|Ride"] = 38.07, ["Neon"] = 43.04, ["Neon|Fly"] = 154.5, ["Neon|Fly|Ride"] = 120.75, ["Mega"] = 2581.79, ["Mega|Fly|Ride"] = 534.98}},
    ["rbxassetid://4822753215"] = {name = "Golden Egg", prices = {["default"] = 7.71}},
    ["rbxassetid://116463571924920"] = {name = "Prismatic Butterfly", prices = {["default"] = 65.63, ["Fly"] = 170.62, ["Ride"] = 76.13, ["Fly|Ride"] = 131.25, ["Neon"] = 501.32, ["Neon|Fly"] = 1721.21, ["Neon|Ride"] = 252.81, ["Neon|Fly|Ride"] = 574.47, ["Mega"] = 1288.75, ["Mega|Ride"] = 1342.55, ["Mega|Fly|Ride"] = 1253.31}},
    ["rbxassetid://8596153183"] = {name = "Chameleon", prices = {["default"] = 10.49, ["Fly"] = 106.32, ["Ride"] = 26.25, ["Fly|Ride"] = 85.99, ["Neon"] = 95.82, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 99.75, ["Neon|Fly|Ride"] = 223.13, ["Mega|Ride"] = 511.88, ["Mega|Fly|Ride"] = 715.82}},
    ["rbxassetid://110774856122162"] = {name = "Gemstone Egg", prices = {["default"] = 14.23}},
    ["rbxassetid://14892649590"] = {name = "Dire Stag", prices = {["default"] = 17.07, ["Fly"] = 209.99, ["Ride"] = 45.87, ["Fly|Ride"] = 307.82, ["Neon"] = 287.24, ["Neon|Ride"] = 215.14, ["Neon|Fly|Ride"] = 618.56, ["Mega"] = 1056.39, ["Mega|Fly|Ride"] = 1036.88}},
    ["rbxassetid://106744890070136"] = {name = "Oakee Wizard", prices = {["default"] = 2.1, ["Ride"] = 18.46, ["Neon"] = 14.27, ["Neon|Ride"] = 144.16, ["Neon|Fly|Ride"] = 321.57, ["Mega"] = 105, ["Mega|Ride"] = 129.1, ["Mega|Fly|Ride"] = 414.1}},
    ["rbxassetid://9938967576"] = {name = "Chocolate Chow-Chow", prices = {["default"] = 13.13, ["Ride"] = 28.87, ["Fly|Ride"] = 65.63, ["Neon"] = 106.74, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 268.2, ["Mega"] = 602.43, ["Mega|Ride"] = 617.49, ["Mega|Fly|Ride"] = 615.69}},
    ["rbxassetid://9174893483"] = {name = "Mechapup", prices = {["default"] = 328.13, ["Ride"] = 412.13, ["Fly|Ride"] = 418.69, ["Neon"] = 2151.5, ["Neon|Fly|Ride"] = 1362.98, ["Mega|Fly|Ride"] = 5916.59}},
    ["rbxassetid://15292843858"] = {name = "Mecha Meow", prices = {["default"] = 32.82, ["Ride"] = 57.75, ["Fly|Ride"] = 118.13, ["Neon"] = 153.46, ["Neon|Ride"] = 236.25, ["Mega"] = 762.19, ["Mega|Ride"] = 612.24, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://15931200262"] = {name = "Cactus Friend", prices = {["default"] = 39.37, ["Ride"] = 67.78, ["Fly|Ride"] = 131.25, ["Neon"] = 154.5, ["Neon|Ride"] = 215.16, ["Neon|Fly|Ride"] = 274.16, ["Mega"] = 1383.55, ["Mega|Ride"] = 717.53, ["Mega|Fly|Ride"] = 1161.57}},
    ["rbxassetid://127221459636244"] = {name = "Strawberry Shortcake Ducky", prices = {["default"] = 15.74, ["Fly"] = 101.13, ["Ride"] = 52.5, ["Fly|Ride"] = 115.24, ["Neon"] = 94.96, ["Neon|Ride"] = 99.53, ["Neon|Fly|Ride"] = 296.39, ["Mega"] = 288.74, ["Mega|Ride"] = 325.5, ["Mega|Fly|Ride"] = 504}},
    ["rbxassetid://4470748644"] = {name = "Frost Dragon", prices = {["default"] = 11287.5, ["Fly"] = 11796.79, ["Ride"] = 13125, ["Fly|Ride"] = 8529.94, ["Neon|Fly|Ride"] = 17062.5, ["Mega|Fly|Ride"] = 41671.88}},
    ["rbxassetid://15365667976"] = {name = "Chocolate Chip Bat Dragon", prices = {["default"] = 1417.49, ["Fly"] = 1787.89, ["Ride"] = 1443.75, ["Fly|Ride"] = 1433.25, ["Neon"] = 6917.21, ["Neon|Fly|Ride"] = 4003.12, ["Mega|Fly|Ride"] = 13597.5}},
    ["rbxassetid://16898343164"] = {name = "Pirate Ghost Capuchin Monkey", prices = {["default"] = 343.51, ["Fly"] = 365.76, ["Ride"] = 308.1, ["Fly|Ride"] = 328.13, ["Neon"] = 4305.97, ["Neon|Ride"] = 1968.75, ["Neon|Fly|Ride"] = 2293.5, ["Mega"] = 14437.5, ["Mega|Fly|Ride"] = 6454.46}},
    ["rbxassetid://6404812772"] = {name = "Golden Ladybug", prices = {["default"] = 13.13, ["Fly"] = 34.13, ["Ride"] = 18.9, ["Fly|Ride"] = 44.6, ["Neon"] = 124.81, ["Neon|Fly"] = 129.1, ["Neon|Ride"] = 84, ["Neon|Fly|Ride"] = 105.34, ["Mega|Ride"] = 484.1, ["Mega|Fly|Ride"] = 433.9}},
    ["rbxassetid://95029455226760"] = {name = "Easter Bunny", prices = {["default"] = 4.62, ["Ride"] = 34.13, ["Neon"] = 17.31, ["Neon|Fly"] = 79.62, ["Neon|Ride"] = 42.35, ["Neon|Fly|Ride"] = 78.06, ["Mega"] = 136.5, ["Mega|Fly|Ride"] = 564.38}},
    ["rbxassetid://5307473113"] = {name = "Kitsune", prices = {["default"] = 19.67, ["Fly"] = 44.48, ["Ride"] = 39.38, ["Fly|Ride"] = 101.07, ["Neon"] = 170.64, ["Neon|Ride"] = 135.19, ["Neon|Fly|Ride"] = 154.51, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://4797806780"] = {name = "Golden Dragon", prices = {["default"] = 2.1, ["Fly"] = 18.8, ["Ride"] = 15.74, ["Fly|Ride"] = 38.3, ["Neon"] = 18.38, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 39.22, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 201.17, ["Mega|Ride"] = 215.16}},
    ["rbxassetid://135649428081307"] = {name = "Sakura Spirit", prices = {["default"] = 311.06, ["Fly"] = 317.62, ["Ride"] = 359.31, ["Fly|Ride"] = 308.44, ["Neon"] = 2305.74, ["Neon|Ride"] = 1276.92, ["Neon|Fly|Ride"] = 1230.21, ["Mega|Fly|Ride"] = 3782.33}},
    ["rbxassetid://11109110190"] = {name = "White Amazon", prices = {["default"] = 12.69, ["Fly"] = 45.66, ["Ride"] = 31.77, ["Fly|Ride"] = 78.75, ["Neon"] = 97.05, ["Neon|Ride"] = 123.37, ["Neon|Fly|Ride"] = 157.5, ["Mega|Ride"] = 684.87, ["Mega|Fly|Ride"] = 652.64}},
    ["rbxassetid://9475753542"] = {name = "Golden Albatross", prices = {["default"] = 6.18, ["Fly"] = 29.06, ["Ride"] = 15.89, ["Fly|Ride"] = 80.7, ["Neon"] = 70.88, ["Neon|Fly"] = 113.7, ["Neon|Ride"] = 85.33, ["Neon|Fly|Ride"] = 105, ["Mega"] = 502.39, ["Mega|Ride"] = 430.32, ["Mega|Fly|Ride"] = 717.53}},
    ["rbxassetid://12778628831"] = {name = "Emperor Gorilla", prices = {["default"] = 380.63, ["Fly"] = 525, ["Ride"] = 287.24, ["Fly|Ride"] = 461.16, ["Mega|Fly|Ride"] = 8893.16}},
    ["rbxassetid://13672542902"] = {name = "Hot Doggo", prices = {["default"] = 2124.35, ["Ride"] = 1680.15, ["Fly|Ride"] = 1621.14, ["Neon"] = 6149.41, ["Neon|Ride"] = 3393.98, ["Neon|Fly|Ride"] = 4572.99, ["Mega|Fly|Ride"] = 19650.57}},
    ["rbxassetid://8070897995"] = {name = "Ice Golem", prices = {["default"] = 40.68, ["Fly"] = 58.1, ["Ride"] = 53.82, ["Fly|Ride"] = 72.09, ["Neon|Ride"] = 274.4, ["Neon|Fly|Ride"] = 256.93, ["Mega|Fly|Ride"] = 1048.69}},
    ["rbxassetid://128225904426926"] = {name = "Rose Dragon", prices = {["default"] = 202.13, ["Fly"] = 223.13, ["Ride"] = 195.57, ["Fly|Ride"] = 255.94, ["Neon"] = 552.23, ["Neon|Fly"] = 717.53, ["Neon|Ride"] = 679.68, ["Neon|Fly|Ride"] = 561.75, ["Mega|Fly|Ride"] = 2630.25}},
    ["rbxassetid://13883274830"] = {name = "Pirate Hermit Crab", prices = {["default"] = 25.82, ["Fly"] = 92.24, ["Ride"] = 28.88, ["Fly|Ride"] = 105, ["Neon"] = 198.86, ["Neon|Fly"] = 430.32, ["Neon|Ride"] = 205.48, ["Neon|Fly|Ride"] = 288.25, ["Mega"] = 721.88, ["Mega|Ride"] = 922.37, ["Mega|Fly|Ride"] = 1037.68}},
    ["rbxassetid://95213400890066"] = {name = "Diamond Hummingbird", prices = {["default"] = 192.69, ["Ride"] = 270.03, ["Fly|Ride"] = 292.84, ["Neon"] = 1578.12, ["Neon|Fly|Ride"] = 1721.21, ["Mega|Ride"] = 4017.9, ["Mega|Fly|Ride"] = 4014.68}},
    ["rbxassetid://10453528102"] = {name = "Diamond Butterfly", prices = {["default"] = 1311.19, ["Ride"] = 1625.46, ["Fly|Ride"] = 1181.24, ["Neon|Ride"] = 7804.51, ["Neon|Fly|Ride"] = 7121.41, ["Mega|Fly|Ride"] = 28572.74}},
    ["rbxassetid://12778628650"] = {name = "Astronaut Gorilla", prices = {["default"] = 59.07, ["Ride"] = 48.97, ["Fly|Ride"] = 91.88, ["Neon"] = 307.82, ["Neon|Fly|Ride"] = 403.43, ["Mega|Ride"] = 2366.65, ["Mega|Fly|Ride"] = 1108.03}},
    ["rbxassetid://4708551306"] = {name = "Kangaroo", prices = {["default"] = 721.17, ["Ride"] = 656.25, ["Fly|Ride"] = 682.5, ["Neon|Fly|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 3150}},
    ["rbxassetid://9542440966"] = {name = "Capricorn", prices = {["default"] = 36.07, ["Fly"] = 57.18, ["Ride"] = 30.72, ["Fly|Ride"] = 85.32, ["Neon"] = 208.71, ["Neon|Ride"] = 184.48, ["Neon|Fly|Ride"] = 252.51, ["Mega|Fly|Ride"] = 823.78}},
    ["rbxassetid://9678195673"] = {name = "Ancient Dragon", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 21.53, ["Fly|Ride"] = 45.94, ["Neon"] = 16.15, ["Neon|Fly"] = 70.88, ["Neon|Ride"] = 32.81, ["Neon|Fly|Ride"] = 94.5, ["Mega"] = 132.55, ["Mega|Ride"] = 159.23, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://132388343771587"] = {name = "Kelp Captain", prices = {["default"] = 28.88, ["Ride"] = 66.87, ["Fly|Ride"] = 230.6, ["Neon"] = 230.22, ["Neon|Ride"] = 252.36, ["Mega"] = 1383.55, ["Mega|Fly|Ride"] = 1280.14}},
    ["rbxassetid://15148532648"] = {name = "Werewolf", prices = {["default"] = 328.12, ["Fly"] = 488.35, ["Ride"] = 365.76, ["Fly|Ride"] = 364.69, ["Neon|Ride"] = 1640.63, ["Neon|Fly|Ride"] = 1456.88, ["Mega|Fly|Ride"] = 5012.97}},
    ["rbxassetid://86323568215409"] = {name = "Tortoiseshell Guinea Pig", prices = {["default"] = 426.57, ["Ride"] = 483, ["Fly|Ride"] = 602.43}},
    ["rbxassetid://5973019152"] = {name = "Robo Dog", prices = {["default"] = 13.71, ["Fly"] = 20.14, ["Ride"] = 19.77, ["Fly|Ride"] = 38.96, ["Neon|Ride"] = 129.1, ["Neon|Fly|Ride"] = 124.69, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://7734928470"] = {name = "Halloween Golden Mummy Cat", prices = {["default"] = 5.24, ["Fly"] = 49.49, ["Ride"] = 19.69, ["Fly|Ride"] = 43.32, ["Neon"] = 61.34, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 134.44, ["Mega"] = 688.49, ["Mega|Ride"] = 3304.88, ["Mega|Fly|Ride"] = 606.38}},
    ["rbxassetid://137429532189183"] = {name = "Fire Stallion", prices = {["default"] = 2.1, ["Ride"] = 29.06, ["Fly|Ride"] = 196.88, ["Neon"] = 15.59, ["Neon|Fly"] = 307.82, ["Neon|Ride"] = 58.1, ["Neon|Fly|Ride"] = 115.12, ["Mega"] = 104.99, ["Mega|Ride"] = 182.13, ["Mega|Fly|Ride"] = 277.39}},
    ["rbxassetid://7215324578"] = {name = "Axolotl", prices = {["default"] = 32.82, ["Fly"] = 43.29, ["Ride"] = 45.94, ["Fly|Ride"] = 101.07, ["Neon"] = 315, ["Neon|Ride"] = 287.24, ["Neon|Fly|Ride"] = 211.32, ["Mega|Fly|Ride"] = 720.84}},
    ["rbxassetid://111805565268081"] = {name = "Black Widow", prices = {["default"] = 24.93, ["Ride"] = 106.32, ["Fly|Ride"] = 307.82, ["Neon"] = 299.25, ["Neon|Ride"] = 301.22, ["Neon|Fly|Ride"] = 695.63, ["Mega"] = 615.69, ["Mega|Ride"] = 1065, ["Mega|Fly|Ride"] = 850.92}},
    ["rbxassetid://103653773461193"] = {name = "Sunglider", prices = {["default"] = 9.17, ["Fly"] = 32.78, ["Ride"] = 27.68, ["Fly|Ride"] = 67.3, ["Neon"] = 92.25, ["Neon|Ride"] = 75.8, ["Neon|Fly|Ride"] = 137.82, ["Mega"] = 474.42, ["Mega|Ride"] = 275.62, ["Mega|Fly|Ride"] = 397.16}},
    ["rbxassetid://6498256069"] = {name = "Shark", prices = {["default"] = 29.58, ["Fly"] = 72.09, ["Ride"] = 42.31, ["Fly|Ride"] = 81.38, ["Neon|Ride"] = 253.32, ["Neon|Fly|Ride"] = 290.47, ["Mega"] = 2100, ["Mega|Fly|Ride"] = 924.23}},
    ["rbxassetid://8663440945"] = {name = "Lunar Gold Tiger", prices = {["default"] = 3.84, ["Fly"] = 47.25, ["Ride"] = 14.74, ["Fly|Ride"] = 40.73, ["Neon"] = 20.45, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 101.06, ["Mega"] = 230.22, ["Mega|Ride"] = 283.42, ["Mega|Fly|Ride"] = 290.07}},
    ["rbxassetid://94185217299816"] = {name = "Dracula Parrot", prices = {["default"] = 2.63, ["Fly"] = 26.25, ["Ride"] = 26.24, ["Fly|Ride"] = 66.15, ["Neon"] = 21, ["Neon|Fly"] = 242.43, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 115.12, ["Mega"] = 416.07, ["Mega|Fly"] = 215.16, ["Mega|Ride"] = 170.63, ["Mega|Fly|Ride"] = 430.32}},
    ["rbxassetid://4621220431"] = {name = "Golden Rat", prices = {["default"] = 36.75, ["Fly"] = 52.5, ["Ride"] = 52.19, ["Fly|Ride"] = 92.25, ["Neon"] = 317.37, ["Neon|Ride"] = 258.2, ["Neon|Fly|Ride"] = 298.7, ["Mega|Fly|Ride"] = 983.25}},
    ["rbxassetid://11506045996"] = {name = "Strawberry Shortcake Bat Dragon", prices = {["default"] = 1756.13, ["Fly"] = 1312.5, ["Ride"] = 1370.25, ["Fly|Ride"] = 1770.57, ["Neon|Fly|Ride"] = 3845.1, ["Mega|Fly|Ride"] = 11383.32}},
    ["rbxassetid://11758583912"] = {name = "Winged Tiger", prices = {["default"] = 392.43, ["Fly"] = 439.72, ["Ride"] = 379.32, ["Fly|Ride"] = 523.69, ["Neon|Fly|Ride"] = 2480.67, ["Mega|Fly|Ride"] = 7612.5}},
    ["rbxassetid://101160794933271"] = {name = "Matcha Cat", prices = {["default"] = 230.2, ["Fly"] = 430.25, ["Ride"] = 303.19, ["Fly|Ride"] = 362.25, ["Neon|Ride"] = 1496.25, ["Neon|Fly|Ride"] = 1865.34, ["Mega|Fly|Ride"] = 5877.85}},
    ["rbxassetid://13892790514"] = {name = "Urban Egg", prices = {["default"] = 36.39}},
    ["rbxassetid://13104109574"] = {name = "Spinosaurus", prices = {["default"] = 28.61, ["Fly"] = 93.59, ["Ride"] = 41.34, ["Fly|Ride"] = 120.94, ["Neon"] = 359.15, ["Neon|Ride"] = 259.88, ["Neon|Fly|Ride"] = 330.57, ["Mega"] = 1004.76, ["Mega|Fly|Ride"] = 1231.13}},
    ["rbxassetid://4115248712"] = {name = "Shadow Dragon", prices = {["default"] = 32268.33, ["Fly"] = 32812.5, ["Ride"] = 26129.09, ["Fly|Ride"] = 16484.99, ["Neon|Fly|Ride"] = 36748.69, ["Mega|Fly|Ride"] = 108055.5}},
    ["rbxassetid://71457697470071"] = {name = "Arctic Dusk Dragon", prices = {["default"] = 118.13, ["Fly"] = 154.48, ["Ride"] = 135.19, ["Fly|Ride"] = 228.38, ["Neon"] = 548.93, ["Neon|Fly"] = 1086.01, ["Neon|Ride"] = 564.62, ["Neon|Fly|Ride"] = 415.8, ["Mega"] = 1901.92, ["Mega|Ride"] = 6456.54, ["Mega|Fly|Ride"] = 1575}},
    ["rbxassetid://8566683457"] = {name = "Giant Gold Scarab", prices = {["default"] = 225.93, ["Ride"] = 282.68, ["Fly|Ride"] = 287.24, ["Neon|Ride"] = 1711.52, ["Neon|Fly|Ride"] = 1691.39, ["Mega|Fly|Ride"] = 4302.97}},
    ["rbxassetid://16116063171"] = {name = "Rainbow Dragon", prices = {["default"] = 111.57, ["Fly"] = 154.47, ["Ride"] = 138.36, ["Fly|Ride"] = 213.94, ["Neon"] = 2581.79, ["Neon|Ride"] = 481.69, ["Neon|Fly|Ride"] = 730.98, ["Mega"] = 14343.94, ["Mega|Fly|Ride"] = 1934.2}},
    ["rbxassetid://9938967130"] = {name = "Black Chow-Chow", prices = {["default"] = 15.1, ["Fly"] = 52.5, ["Ride"] = 30.19, ["Fly|Ride"] = 87.47, ["Neon"] = 141.86, ["Neon|Fly"] = 230.22, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 273.26, ["Mega"] = 317.37, ["Mega|Fly|Ride"] = 382.98}},
    ["rbxassetid://116467943923352"] = {name = "Haetae", prices = {["default"] = 3937.39, ["Fly"] = 4159.91, ["Ride"] = 4156.67, ["Fly|Ride"] = 4200, ["Neon|Fly|Ride"] = 13682.07, ["Mega|Fly|Ride"] = 53035.71}},
    ["rbxassetid://6531232495"] = {name = "Peacock", prices = {["default"] = 18.36, ["Fly"] = 48.57, ["Ride"] = 31.14, ["Fly|Ride"] = 45.67, ["Neon|Ride"] = 149.63, ["Neon|Fly|Ride"] = 144.16, ["Mega|Ride"] = 691.79, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://12557346746"] = {name = "Naga Dragon", prices = {["default"] = 23.63, ["Fly"] = 91.88, ["Ride"] = 38.07, ["Fly|Ride"] = 91.88, ["Neon|Ride"] = 159.23, ["Neon|Fly|Ride"] = 243.5, ["Mega"] = 1383.55, ["Mega|Fly|Ride"] = 1033.7}},
    ["rbxassetid://127697654557674"] = {name = "Candicorn", prices = {["default"] = 630, ["Fly"] = 1004.63, ["Ride"] = 851.82, ["Fly|Ride"] = 960.75, ["Neon"] = 3498.79, ["Neon|Ride"] = 2183.77, ["Neon|Fly|Ride"] = 1764, ["Mega|Ride"] = 7686.74, ["Mega|Fly|Ride"] = 6768.57}},
    ["rbxassetid://4281674580"] = {name = "King Bee", prices = {["default"] = 12.53, ["Fly"] = 22.31, ["Ride"] = 18.52, ["Fly|Ride"] = 45.92, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 107.63, ["Neon|Fly|Ride"] = 128.84, ["Mega|Fly|Ride"] = 613.19}},
    ["rbxassetid://17822543288"] = {name = "Blue Betta Fish", prices = {["default"] = 15.75, ["Ride"] = 35.75, ["Fly|Ride"] = 139.86, ["Neon"] = 101.07, ["Neon|Ride"] = 129.1, ["Neon|Fly|Ride"] = 717.53, ["Mega|Fly|Ride"] = 430.32}},
    ["rbxassetid://102300026415493"] = {name = "Moose Calf", prices = {["default"] = 72.09, ["Fly"] = 287.2, ["Ride"] = 95.82, ["Fly|Ride"] = 249.38, ["Neon"] = 623.95, ["Neon|Ride"] = 420, ["Neon|Fly|Ride"] = 536.82, ["Mega|Ride"] = 4042.65, ["Mega|Fly|Ride"] = 2124.61}},
    ["rbxassetid://78419574214060"] = {name = "Christmas Spirit", prices = {["default"] = 7.87, ["Fly"] = 37.07, ["Ride"] = 31.16, ["Fly|Ride"] = 78.75, ["Neon"] = 36.99, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 168, ["Mega"] = 157.5, ["Mega|Fly"] = 493.5, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 357.47}},
    ["rbxassetid://130642623661179"] = {name = "Cryptid", prices = {["default"] = 4235.26, ["Fly"] = 6916.44, ["Ride"] = 3661.88, ["Fly|Ride"] = 3673.69, ["Neon"] = 10299.73, ["Neon|Ride"] = 10299.73, ["Neon|Fly|Ride"] = 7349.99, ["Mega"] = 64544.41, ["Mega|Fly|Ride"] = 21000}},
    ["rbxassetid://101130894252942"] = {name = "Peach Owl", prices = {["default"] = 78.75, ["Fly"] = 154.47, ["Ride"] = 57.75, ["Fly|Ride"] = 174.09, ["Neon"] = 201.17, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 183.75, ["Mega|Fly|Ride"] = 1147.83}},
    ["rbxassetid://4440866649"] = {name = "Owl", prices = {["default"] = 6825, ["Ride"] = 6457.5, ["Fly|Ride"] = 6300, ["Neon|Fly|Ride"] = 14175, ["Mega|Fly|Ride"] = 50201.58}},
    ["rbxassetid://6836687169"] = {name = "Golden Griffin", prices = {["default"] = 2.1, ["Fly"] = 18.9, ["Ride"] = 15.74, ["Fly|Ride"] = 32.81, ["Neon"] = 21.53, ["Neon|Fly"] = 77.44, ["Neon|Ride"] = 37.67, ["Neon|Fly|Ride"] = 120.75, ["Mega"] = 446.2, ["Mega|Ride"] = 159.23, ["Mega|Fly|Ride"] = 282.94}},
    ["rbxassetid://76198828333546"] = {name = "Hippogriff", prices = {["default"] = 18.46, ["Fly"] = 25.91, ["Ride"] = 27.57, ["Fly|Ride"] = 49.59, ["Neon|Fly"] = 282.38, ["Neon|Ride"] = 574.47, ["Neon|Fly|Ride"] = 153.57, ["Mega|Ride"] = 1198.99, ["Mega|Fly|Ride"] = 624.75}},
    ["rbxassetid://112567270488274"] = {name = "Crystal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://10695038557"] = {name = "Maneki-Neko", prices = {["default"] = 11.82, ["Ride"] = 27.34, ["Fly|Ride"] = 196.88, ["Neon"] = 76.39, ["Neon|Ride"] = 66.94, ["Neon|Fly|Ride"] = 430.32, ["Mega"] = 682.03, ["Mega|Ride"] = 610.32, ["Mega|Fly|Ride"] = 605.66}},
    ["rbxassetid://16911441596"] = {name = "Royal Capuchin Monkey", prices = {["default"] = 30.64, ["Fly"] = 112.27, ["Ride"] = 44.63, ["Fly|Ride"] = 105, ["Neon"] = 178.23, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 105, ["Mega"] = 2047.5, ["Mega|Ride"] = 1078.98, ["Mega|Fly|Ride"] = 1088.67}},
    ["rbxassetid://6963387165"] = {name = "Cobra", prices = {["default"] = 12.7, ["Fly"] = 26.25, ["Ride"] = 17.3, ["Fly|Ride"] = 42.47, ["Neon|Ride"] = 154.5, ["Neon|Fly|Ride"] = 116.82, ["Mega"] = 2581.79, ["Mega|Fly|Ride"] = 460.43}},
    ["rbxassetid://3409444171"] = {name = "Safari Egg", prices = {["default"] = 8888.24}},
    ["rbxassetid://3743740864"] = {name = "Jungle Egg", prices = {["default"] = 4226.79}},
    ["rbxassetid://10321884333"] = {name = "Japan Egg", prices = {["default"] = 20.34}},
    ["rbxassetid://11109117895"] = {name = "Diamond Amazon", prices = {["default"] = 262.5, ["Fly"] = 307.78, ["Ride"] = 262.5, ["Fly|Ride"] = 310.96, ["Neon|Fly|Ride"] = 1075.76, ["Mega|Fly|Ride"] = 7960.49}},
    ["rbxassetid://102144672439627"] = {name = "Berry Cool Cube", prices = {["default"] = 15.74, ["Fly"] = 96.83, ["Ride"] = 29.06, ["Fly|Ride"] = 141.86, ["Neon"] = 72.19, ["Neon|Ride"] = 140.44, ["Neon|Fly|Ride"] = 228.11, ["Mega"] = 380.63, ["Mega|Ride"] = 488.41, ["Mega|Fly|Ride"] = 545.42}},
    ["rbxassetid://17183502626"] = {name = "Garden Egg", prices = {["default"] = 10.37}},
    ["rbxassetid://16722909609"] = {name = "Striped Eggy", prices = {["default"] = 7.88, ["Ride"] = 19.69, ["Neon"] = 54.88, ["Neon|Ride"] = 249.38, ["Mega"] = 1050, ["Mega|Fly"] = 770.25, ["Mega|Ride"] = 774.55, ["Mega|Fly|Ride"] = 789.6}},
    ["rbxassetid://4440866155"] = {name = "Farm Egg", prices = {["default"] = 2362.5}},
    ["rbxassetid://88361277330582"] = {name = "Naughty Mistletroll", prices = {["default"] = 78.75, ["Ride"] = 123.38, ["Fly|Ride"] = 114.05, ["Neon"] = 262.49, ["Neon|Ride"] = 716.45, ["Neon|Fly|Ride"] = 574.47, ["Mega|Ride"] = 1290.9, ["Mega|Fly|Ride"] = 1288.75}},
    ["rbxassetid://12778919221"] = {name = "Yule Log Dog", prices = {["default"] = 45.39, ["Ride"] = 89.25, ["Fly|Ride"] = 115.12, ["Neon"] = 187.2, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 430.32, ["Mega"] = 928.38, ["Mega|Ride"] = 2869.01, ["Mega|Fly|Ride"] = 850.92}},
    ["rbxassetid://13104112588"] = {name = "Owlbear", prices = {["default"] = 182.21, ["Fly"] = 287.24, ["Ride"] = 183.15, ["Fly|Ride"] = 768.89, ["Neon"] = 1279.69, ["Neon|Fly"] = 1004.76, ["Neon|Ride"] = 947.75, ["Neon|Fly|Ride"] = 936.63, ["Mega|Fly|Ride"] = 3583.3}},
    ["rbxassetid://11192035130"] = {name = "Undead Jousting Horse", prices = {["default"] = 840.26, ["Fly"] = 2581.79, ["Ride"] = 787.48, ["Fly|Ride"] = 853.13, ["Neon|Ride"] = 4877.41, ["Neon|Fly|Ride"] = 4593.75, ["Mega|Fly|Ride"] = 18646.89}},
    ["rbxassetid://106575933009346"] = {name = "Fairytale Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://96044273915258"] = {name = "Endangered Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://129993159377616"] = {name = "Peahen", prices = {["default"] = 13.99, ["Fly"] = 101.07, ["Ride"] = 32.82, ["Fly|Ride"] = 108.38, ["Neon"] = 99.17, ["Neon|Ride"] = 204.75, ["Neon|Fly|Ride"] = 107.47, ["Mega"] = 562.64, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://12732812236"] = {name = "Tio De Nadal", prices = {["default"] = 385.35, ["Ride"] = 416.33, ["Fly|Ride"] = 430.32, ["Neon|Ride"] = 2538.77, ["Neon|Fly|Ride"] = 2151.5}},
    ["rbxassetid://13936755787"] = {name = "Wrapped Doll", prices = {["default"] = 32.82}},
    ["rbxassetid://136441478335419"] = {name = "Emberlight", prices = {["default"] = 11.06, ["Ride"] = 28.88, ["Fly|Ride"] = 77.25, ["Neon"] = 67.57, ["Neon|Ride"] = 92.25, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 307.85, ["Mega|Ride"] = 458.07, ["Mega|Fly|Ride"] = 456.75}},
    ["rbxassetid://17120184484"] = {name = "Rosy Maple Moth", prices = {["default"] = 8.23, ["Fly"] = 340.92, ["Ride"] = 26.53, ["Fly|Ride"] = 94.5, ["Neon"] = 73.7, ["Neon|Ride"] = 77.25, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 430.32, ["Mega|Ride"] = 431.22, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://15932251755"] = {name = "Royal Desert Egg", prices = {["default"] = 57.74}},
    ["rbxassetid://8143039289"] = {name = "Golden Walrus", prices = {["default"] = 19.67, ["Ride"] = 29.06, ["Fly|Ride"] = 57.44, ["Neon"] = 157.07, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 254.63, ["Mega|Ride"] = 1217.75, ["Mega|Fly|Ride"] = 1053.17}},
    ["rbxassetid://12187391973"] = {name = "Firefly", prices = {["default"] = 23.45, ["Fly"] = 42.24, ["Ride"] = 30.19, ["Fly|Ride"] = 57.89, ["Neon"] = 234.53, ["Neon|Ride"] = 229.62, ["Neon|Fly|Ride"] = 195.57, ["Mega"] = 932.68, ["Mega|Fly|Ride"] = 707.86}},
    ["rbxassetid://3743647944"] = {name = "Parrot", prices = {["default"] = 5906.25, ["Fly"] = 6895.51, ["Ride"] = 6562.5, ["Fly|Ride"] = 5906.25, ["Neon|Ride"] = 13913.64, ["Neon|Fly|Ride"] = 11484.38, ["Mega|Fly|Ride"] = 32899.44}},
    ["rbxassetid://128454622445076"] = {name = "Dimension Drifter", prices = {["default"] = 6.57, ["Fly"] = 42.15, ["Ride"] = 21.63, ["Fly|Ride"] = 65.62, ["Neon"] = 45.94, ["Neon|Fly"] = 136.06, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 305.82, ["Mega"] = 307.85, ["Mega|Ride"] = 287.24, ["Mega|Fly|Ride"] = 430.5}},
    ["rbxassetid://15931761708"] = {name = "Desert Egg", prices = {["default"] = 19.48}},
    ["rbxassetid://17747001377"] = {name = "Majestic Pony", prices = {["default"] = 152.76, ["Ride"] = 169.32, ["Fly|Ride"] = 281.06, ["Neon"] = 645.45, ["Neon|Ride"] = 574.47, ["Neon|Fly|Ride"] = 669.38, ["Mega"] = 2223.57, ["Mega|Ride"] = 2414.3, ["Mega|Fly|Ride"] = 1877.17}},
    ["rbxassetid://94487786469241"] = {name = "Vanilla Penguin", prices = {["default"] = 53.82, ["Ride"] = 82.69, ["Fly|Ride"] = 168.6, ["Neon"] = 233.07, ["Neon|Ride"] = 255.63, ["Neon|Fly|Ride"] = 307.85, ["Mega"] = 1090.82, ["Mega|Ride"] = 1139.22, ["Mega|Fly|Ride"] = 1097.27}},
    ["rbxassetid://6498256211"] = {name = "Octopus", prices = {["default"] = 15.75, ["Fly"] = 70.88, ["Ride"] = 30.72, ["Fly|Ride"] = 62.27, ["Neon"] = 119.42, ["Neon|Ride"] = 115.5, ["Neon|Fly|Ride"] = 179.49, ["Mega"] = 872.82, ["Mega|Ride"] = 631.47, ["Mega|Fly|Ride"] = 717.53}},
    ["rbxassetid://110654583245787"] = {name = "Sea Turtle", prices = {["default"] = 3.73, ["Fly"] = 36.75, ["Ride"] = 20.14, ["Fly|Ride"] = 72.09, ["Neon"] = 18.38, ["Neon|Ride"] = 50.74, ["Neon|Fly|Ride"] = 114.18, ["Mega"] = 118.13, ["Mega|Fly"] = 574.47, ["Mega|Ride"] = 172.14, ["Mega|Fly|Ride"] = 282.82}},
    ["rbxassetid://8596147681"] = {name = "Squid", prices = {["default"] = 12.32, ["Ride"] = 28.61, ["Fly|Ride"] = 68.25, ["Neon"] = 63.88, ["Neon|Fly"] = 123.37, ["Neon|Ride"] = 83.93, ["Neon|Fly|Ride"] = 145.94, ["Mega"] = 430.32, ["Mega|Ride"] = 395.79, ["Mega|Fly|Ride"] = 521.15}},
    ["rbxassetid://9226723356"] = {name = "Winged Horse", prices = {["default"] = 19.48, ["Fly"] = 22.65, ["Ride"] = 26.24, ["Fly|Ride"] = 45.39, ["Neon"] = 105.72, ["Neon|Fly"] = 212.63, ["Neon|Ride"] = 187.2, ["Neon|Fly|Ride"] = 131.62, ["Mega|Ride"] = 645.45, ["Mega|Fly|Ride"] = 571.23}},
    ["rbxassetid://4733386633"] = {name = "Aussie Egg", prices = {["default"] = 223.13}},
    ["rbxassetid://121951206021245"] = {name = "Kiwi Kiwi", prices = {["default"] = 12.92, ["Ride"] = 119.44, ["Neon"] = 83.92, ["Mega"] = 501.02, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 1001.54}},
    ["rbxassetid://9602676771"] = {name = "Diamond Albatross", prices = {["default"] = 215.14, ["Ride"] = 42, ["Fly|Ride"] = 184.46, ["Neon|Fly|Ride"] = 1147.83, ["Mega|Fly|Ride"] = 6311.39}},
    ["rbxassetid://79965389436178"] = {name = "Sushi Penguin", prices = {["default"] = 40.74, ["Fly"] = 146.42, ["Ride"] = 90.96, ["Fly|Ride"] = 195.81, ["Neon"] = 300.57, ["Neon|Ride"] = 376.52, ["Neon|Fly|Ride"] = 580.12, ["Mega|Ride"] = 1076.87, ["Mega|Fly|Ride"] = 1161.82}},
    ["rbxassetid://126930507653265"] = {name = "Grim Dragon", prices = {["default"] = 564.38, ["Fly"] = 584.07, ["Ride"] = 521.07, ["Fly|Ride"] = 588, ["Neon|Ride"] = 2100, ["Neon|Fly|Ride"] = 2786.18, ["Mega|Fly|Ride"] = 5250}},
    ["rbxassetid://87328715505907"] = {name = "Silverback Gorilla", prices = {["default"] = 182.7, ["Ride"] = 196.88, ["Fly|Ride"] = 219.47, ["Neon"] = 786.38, ["Neon|Ride"] = 717.53, ["Neon|Fly|Ride"] = 816.38, ["Mega"] = 2869.01, ["Mega|Fly|Ride"] = 2775.94}},
    ["rbxassetid://12733311267"] = {name = "Fool Egg", prices = {["default"] = 61.69}},
    ["rbxassetid://139472202653768"] = {name = "Admin Abuse Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://8938702589"] = {name = "Hawk", prices = {["default"] = 8.5, ["Fly"] = 26.23, ["Ride"] = 20.98, ["Fly|Ride"] = 69.6, ["Neon"] = 99.75, ["Neon|Fly"] = 105.44, ["Neon|Ride"] = 100.32, ["Neon|Fly|Ride"] = 111.57, ["Mega|Ride"] = 430.32}},
    ["rbxassetid://8938703243"] = {name = "Fallow Deer", prices = {["default"] = 337.32, ["Ride"] = 341.24, ["Fly|Ride"] = 433.13, ["Neon"] = 1155, ["Neon|Ride"] = 1398.48, ["Neon|Fly|Ride"] = 1176, ["Mega|Fly|Ride"] = 4343.18}},
    ["rbxassetid://4822753124"] = {name = "Diamond Egg", prices = {["default"] = 14.01}},
    ["rbxassetid://114823420678686"] = {name = "Dragonfruit Fox", prices = {["default"] = 54.87, ["Fly"] = 170.63, ["Ride"] = 105, ["Fly|Ride"] = 183.75, ["Neon"] = 375.38, ["Neon|Fly"] = 574.47, ["Neon|Ride"] = 392.44, ["Neon|Fly|Ride"] = 414.48, ["Mega"] = 1466.43, ["Mega|Fly|Ride"] = 1535.82}},
    ["rbxassetid://102844319137806"] = {name = "Pineapple Owl", prices = {["default"] = 228.04, ["Ride"] = 216.57, ["Fly|Ride"] = 291.38, ["Neon"] = 957.43, ["Neon|Ride"] = 956.34, ["Neon|Fly|Ride"] = 1125.87}},
    ["rbxassetid://82296650763619"] = {name = "Angus Bull", prices = {["default"] = 3.15, ["Fly"] = 50.58, ["Ride"] = 24.66, ["Fly|Ride"] = 78.75, ["Neon"] = 26.25, ["Neon|Ride"] = 70.88, ["Mega"] = 175.29, ["Mega|Ride"] = 211.6, ["Mega|Fly|Ride"] = 1034.25}},
    ["rbxassetid://12917347755"] = {name = "Sunrise Duckling", prices = {["default"] = 12.17, ["Fly"] = 85.32, ["Ride"] = 28.61, ["Fly|Ride"] = 64.56, ["Neon"] = 86.63, ["Neon|Ride"] = 82.69, ["Neon|Fly|Ride"] = 118.13}},
    ["rbxassetid://139217275750567"] = {name = "Winter Buck", prices = {["default"] = 9.03, ["Fly"] = 39.38, ["Ride"] = 31.49, ["Fly|Ride"] = 85.38, ["Neon"] = 40.89, ["Neon|Ride"] = 90.04, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 258.2, ["Mega|Ride"] = 325.5, ["Mega|Fly|Ride"] = 524.98}},
    ["rbxassetid://114331718573822"] = {name = "Mochi Meow", prices = {["default"] = 3.87, ["Fly"] = 84.71, ["Ride"] = 31.49, ["Fly|Ride"] = 262.5, ["Neon"] = 15.75, ["Neon|Ride"] = 44.09, ["Neon|Fly|Ride"] = 168.27, ["Mega"] = 98.42, ["Mega|Fly"] = 274.93, ["Mega|Ride"] = 146.99, ["Mega|Fly|Ride"] = 259.88}},
    ["rbxassetid://112560568221286"] = {name = "Strawberry Penguin", prices = {["default"] = 314.67, ["Fly"] = 429.18, ["Ride"] = 321.66, ["Fly|Ride"] = 461.16, ["Neon"] = 1596.41, ["Neon|Ride"] = 1578.12, ["Neon|Fly|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 4611.81}},
    ["rbxassetid://116818749091454"] = {name = "Dango Penguins", prices = {["default"] = 63.4, ["Fly"] = 184.46, ["Ride"] = 101.14, ["Fly|Ride"] = 179.82, ["Neon"] = 321.56, ["Neon|Fly"] = 474.42, ["Neon|Ride"] = 421.94, ["Neon|Fly|Ride"] = 459.38, ["Mega"] = 1393.1, ["Mega|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 1196.67}},
    ["rbxassetid://12480100169"] = {name = "Tree Kangaroo", prices = {["default"] = 65.63, ["Fly"] = 115.11, ["Ride"] = 75.34, ["Fly|Ride"] = 184.46, ["Neon"] = 644.38, ["Neon|Ride"] = 294.7, ["Neon|Fly|Ride"] = 398.93, ["Mega|Ride"] = 1645.28, ["Mega|Fly|Ride"] = 1475.78}},
    ["rbxassetid://75106733244906"] = {name = "Golden Hummingbird", prices = {["default"] = 24.75, ["Ride"] = 58.22, ["Fly|Ride"] = 204.41, ["Neon"] = 474.42, ["Neon|Ride"] = 144.16, ["Mega|Fly|Ride"] = 564.38}},
    ["rbxassetid://76354526914534"] = {name = "Frostclaw", prices = {["default"] = 14.44, ["Ride"] = 32.82, ["Neon"] = 76.13, ["Neon|Ride"] = 91.33, ["Neon|Fly|Ride"] = 202.93, ["Mega"] = 359.31, ["Mega|Ride"] = 341.25, ["Mega|Fly|Ride"] = 502.69}},
    ["rbxassetid://121712578077668"] = {name = "Blue Whale", prices = {["default"] = 2.1, ["Fly"] = 29.06, ["Ride"] = 18.25, ["Fly|Ride"] = 61.69, ["Neon"] = 15.57, ["Neon|Fly"] = 58.1, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 74.82, ["Mega"] = 85.31, ["Mega|Ride"] = 125.14, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://76035105070441"] = {name = "Fairy Bat Dragon", prices = {["default"] = 874.13, ["Fly"] = 1018.62, ["Ride"] = 741.57, ["Fly|Ride"] = 912.19, ["Neon"] = 2581.79, ["Neon|Fly"] = 2796.94, ["Neon|Ride"] = 2581.79, ["Neon|Fly|Ride"] = 2231.25, ["Mega|Fly|Ride"] = 5998.13}},
    ["rbxassetid://105346917979221"] = {name = "Aurora Fox", prices = {["default"] = 152.17, ["Fly"] = 307.78, ["Ride"] = 157.49, ["Fly|Ride"] = 223.13, ["Neon"] = 645.45, ["Neon|Ride"] = 1537.94, ["Neon|Fly|Ride"] = 676.44, ["Mega"] = 10757.41, ["Mega|Ride"] = 2674.86, ["Mega|Fly|Ride"] = 2424.73}},
    ["rbxassetid://120475294381736"] = {name = "Glormy Hound", prices = {["default"] = 72.19, ["Fly"] = 98.98, ["Ride"] = 58.1, ["Fly|Ride"] = 122.07, ["Neon"] = 330.27, ["Neon|Ride"] = 317.37, ["Neon|Fly|Ride"] = 378, ["Mega|Ride"] = 1456.56, ["Mega|Fly|Ride"] = 1246.77}},
    ["rbxassetid://15570696642"] = {name = "Glacier Kitsune", prices = {["default"] = 207.5, ["Fly"] = 196.88, ["Ride"] = 201.17, ["Fly|Ride"] = 189, ["Neon"] = 717.53, ["Neon|Ride"] = 742.81, ["Neon|Fly|Ride"] = 722.64, ["Mega"] = 10757.41, ["Mega|Fly|Ride"] = 2558.12}},
    ["rbxassetid://16548792521"] = {name = "Golden Hamster", prices = {["default"] = 23.63, ["Fly"] = 131.25, ["Ride"] = 27.57, ["Fly|Ride"] = 76.39, ["Neon"] = 107.59, ["Neon|Ride"] = 116.82, ["Neon|Fly|Ride"] = 171.06, ["Mega|Ride"] = 615.69, ["Mega|Fly|Ride"] = 774.38}},
    ["rbxassetid://12935498875"] = {name = "Field Mouse", prices = {["default"] = 304.56, ["Ride"] = 322.74, ["Fly|Ride"] = 570.63, ["Neon"] = 932.68, ["Neon|Ride"] = 1018.75, ["Neon|Fly|Ride"] = 1117.71, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 3965.19}},
    ["rbxassetid://16548793509"] = {name = "Diamond Hamster", prices = {["default"] = 102.14, ["Ride"] = 115.12, ["Fly|Ride"] = 144.16, ["Neon|Ride"] = 429.24, ["Mega|Fly|Ride"] = 3362.02}},
    ["rbxassetid://78823655016197"] = {name = "Jekyll Hydra", prices = {["default"] = 1075.62, ["Ride"] = 984.38, ["Fly|Ride"] = 984.38, ["Neon"] = 13125, ["Neon|Ride"] = 3937.5, ["Neon|Fly|Ride"] = 4057.71, ["Mega"] = 51635.54, ["Mega|Fly|Ride"] = 17063.67}},
    ["rbxassetid://96735424372947"] = {name = "Glormy Dolphin", prices = {["default"] = 9.17, ["Fly"] = 111.53, ["Ride"] = 30.13, ["Fly|Ride"] = 88.98, ["Neon"] = 46.13, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 249.38, ["Mega"] = 303.18, ["Mega|Ride"] = 290.07, ["Mega|Fly|Ride"] = 509.92}},
    ["rbxassetid://16898331554"] = {name = "Princess Capuchin Monkey", prices = {["default"] = 49.3, ["Fly"] = 144.15, ["Ride"] = 52.5, ["Fly|Ride"] = 154.5, ["Neon"] = 142.01, ["Neon|Ride"] = 373.3, ["Neon|Fly|Ride"] = 539.39, ["Mega|Fly|Ride"] = 1286.24}},
    ["rbxassetid://4315743450"] = {name = "Queen Bee", prices = {["default"] = 76.23, ["Fly"] = 91.88, ["Ride"] = 72.28, ["Fly|Ride"] = 87.24, ["Neon|Ride"] = 314.99, ["Neon|Fly|Ride"] = 456.75, ["Mega|Fly|Ride"] = 1181.17}},
    ["rbxassetid://5067924789"] = {name = "Monkey King", prices = {["default"] = 1575, ["Ride"] = 945, ["Fly|Ride"] = 958.13, ["Neon|Fly|Ride"] = 6168.3, ["Mega|Fly|Ride"] = 15750}},
    ["rbxassetid://10284283561"] = {name = "Black-Chested Pheasant", prices = {["default"] = 408.19, ["Fly"] = 532.45, ["Fly|Ride"] = 516.37, ["Neon|Ride"] = 1431.83, ["Neon|Fly|Ride"] = 1260}},
    ["rbxassetid://15504845135"] = {name = "Candy Hare", prices = {["default"] = 102.38, ["Ride"] = 130.73, ["Fly|Ride"] = 244.13, ["Neon"] = 533.79, ["Neon|Ride"] = 367.5, ["Neon|Fly|Ride"] = 571.23, ["Mega"] = 4302.97, ["Mega|Fly|Ride"] = 1845.99}},
    ["rbxassetid://11758575657"] = {name = "Lunar Moon Bear", prices = {["default"] = 6.57, ["Fly"] = 45.94, ["Ride"] = 18.38, ["Fly|Ride"] = 61.34, ["Neon"] = 96.33, ["Neon|Ride"] = 66.71, ["Neon|Fly|Ride"] = 151.06, ["Mega"] = 590.63, ["Mega|Ride"] = 458.07, ["Mega|Fly|Ride"] = 631.47}},
    ["rbxassetid://10318105392"] = {name = "Green Butterfly", prices = {["default"] = 31.49, ["Fly"] = 78.75, ["Ride"] = 45.75, ["Fly|Ride"] = 78.41, ["Neon"] = 296.92, ["Neon|Ride"] = 203.86, ["Neon|Fly|Ride"] = 189.06, ["Mega"] = 1004.76, ["Mega|Ride"] = 1290.9, ["Mega|Fly|Ride"] = 836.94}},
    ["rbxassetid://84813815094145"] = {name = "Mermicorn", prices = {["default"] = 1082.82, ["Ride"] = 1133.08, ["Fly|Ride"] = 1115.63, ["Neon|Fly|Ride"] = 3936.19, ["Mega|Fly|Ride"] = 15718.73}},
    ["rbxassetid://4507163112"] = {name = "Christmas Egg", prices = {["default"] = 748.13}},
    ["rbxassetid://14689005829"] = {name = "Blazing Lion", prices = {["default"] = 4724.99, ["Ride"] = 11156.25, ["Fly|Ride"] = 3644.89, ["Neon|Ride"] = 30831.8, ["Neon|Fly|Ride"] = 13781.25, ["Mega|Fly|Ride"] = 92227.51}},
    ["rbxassetid://123647431892215"] = {name = "Hero Gibbon", prices = {["default"] = 129.09, ["Fly"] = 144.38, ["Ride"] = 430.32, ["Fly|Ride"] = 282.19, ["Neon"] = 1721.21, ["Neon|Ride"] = 645.45, ["Neon|Fly|Ride"] = 932.68, ["Mega"] = 6454.46, ["Mega|Ride"] = 3428.4, ["Mega|Fly|Ride"] = 3448.49}},
    ["rbxassetid://106457467498193"] = {name = "Scorching Kaijunior", prices = {["default"] = 52.49, ["Fly"] = 144.15, ["Ride"] = 104.99, ["Fly|Ride"] = 336, ["Neon"] = 1147.83, ["Neon|Ride"] = 428.16, ["Neon|Fly|Ride"] = 514.5, ["Mega|Ride"] = 1549.09, ["Mega|Fly|Ride"] = 1562}},
    ["rbxassetid://10926054030"] = {name = "Chimera", prices = {["default"] = 8.91, ["Fly"] = 26.25, ["Ride"] = 24.35, ["Fly|Ride"] = 45.94, ["Neon"] = 58.1, ["Neon|Fly"] = 94.67, ["Neon|Ride"] = 76.13, ["Neon|Fly|Ride"] = 123.73, ["Mega"] = 341.24, ["Mega|Ride"] = 446.44, ["Mega|Fly|Ride"] = 579.84}},
    ["rbxassetid://9490242683"] = {name = "Golden King Penguin", prices = {["default"] = 11.33, ["Fly"] = 32.08, ["Ride"] = 26.64, ["Fly|Ride"] = 58.1, ["Neon|Ride"] = 57.46, ["Neon|Fly|Ride"] = 275.63, ["Mega"] = 1312.5, ["Mega|Ride"] = 599.54, ["Mega|Fly|Ride"] = 758.35}},
    ["rbxassetid://17119623510"] = {name = "Mushroom Friend", prices = {["default"] = 13.12, ["Fly"] = 144.16, ["Ride"] = 34.43, ["Fly|Ride"] = 68.23, ["Neon"] = 94.67, ["Neon|Ride"] = 84.71, ["Neon|Fly|Ride"] = 137.82, ["Mega"] = 908.55, ["Mega|Ride"] = 2536.51, ["Mega|Fly|Ride"] = 743.34}},
    ["rbxassetid://17174656536"] = {name = "Golden Tortoise Beetle", prices = {["default"] = 3.56, ["Fly"] = 23.67, ["Ride"] = 18.38, ["Fly|Ride"] = 58.99, ["Neon"] = 24.31, ["Neon|Ride"] = 38.26, ["Neon|Fly|Ride"] = 128.03, ["Mega"] = 301.88, ["Mega|Fly"] = 287.24, ["Mega|Fly|Ride"] = 454.37}},
    ["rbxassetid://84310117840681"] = {name = "Super Saru", prices = {["default"] = 24.68, ["Ride"] = 49.88, ["Fly|Ride"] = 154.5, ["Neon"] = 177.19, ["Neon|Ride"] = 129.1, ["Neon|Fly|Ride"] = 367.5, ["Mega"] = 577.5, ["Mega|Ride"] = 528.94, ["Mega|Fly|Ride"] = 731.51}},
    ["rbxassetid://77177643028234"] = {name = "Phantom Dragon", prices = {["default"] = 193.43, ["Fly"] = 233.63, ["Ride"] = 226.12, ["Fly|Ride"] = 315.88, ["Neon"] = 815.42, ["Neon|Ride"] = 656.23, ["Neon|Fly|Ride"] = 691.69, ["Mega"] = 3227.23, ["Mega|Ride"] = 3587.61, ["Mega|Fly|Ride"] = 2653.87}},
    ["rbxassetid://6245080265"] = {name = "Metal Ox", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 13.8, ["Fly|Ride"] = 36.01, ["Neon"] = 11.82, ["Neon|Fly"] = 93.6, ["Neon|Ride"] = 24.93, ["Neon|Fly|Ride"] = 59.07, ["Mega"] = 201.17, ["Mega|Ride"] = 189.37, ["Mega|Fly|Ride"] = 257.12}},
    ["rbxassetid://3181728194"] = {name = "Unicorn", prices = {["default"] = 32.82, ["Fly"] = 105, ["Ride"] = 59.07, ["Fly|Ride"] = 128.61, ["Neon"] = 165.38, ["Neon|Fly"] = 307.82, ["Neon|Ride"] = 187.2, ["Neon|Fly|Ride"] = 262.45, ["Mega"] = 589.32, ["Mega|Ride"] = 709.14, ["Mega|Fly|Ride"] = 561.75}},
    ["rbxassetid://4708551322"] = {name = "Turtle", prices = {["default"] = 879.38, ["Ride"] = 990.94, ["Fly|Ride"] = 969.94, ["Neon|Ride"] = 2290.76, ["Neon|Fly|Ride"] = 1574.99, ["Mega|Fly|Ride"] = 3936.19}},
    ["rbxassetid://5721844281"] = {name = "T-Rex", prices = {["default"] = 22.68, ["Fly"] = 107.63, ["Ride"] = 36.75, ["Fly|Ride"] = 90.56, ["Neon|Ride"] = 219.7, ["Neon|Fly|Ride"] = 252, ["Mega"] = 1575, ["Mega|Fly|Ride"] = 1053.81}},
    ["rbxassetid://16127039676"] = {name = "Midnight Dragon", prices = {["default"] = 305.49, ["Fly"] = 279.85, ["Ride"] = 291.38, ["Fly|Ride"] = 341.3, ["Neon|Ride"] = 1246.88, ["Neon|Fly|Ride"] = 989.62, ["Mega|Fly|Ride"] = 4275.01}},
    ["rbxassetid://7734925172"] = {name = "Halloween White Ghost Dragon", prices = {["default"] = 95.48, ["Fly"] = 128.63, ["Ride"] = 98.44, ["Fly|Ride"] = 131.25, ["Neon|Fly"] = 565.29, ["Neon|Ride"] = 460.43, ["Neon|Fly|Ride"] = 459.38, ["Mega|Fly|Ride"] = 1639.44}},
    ["rbxassetid://18508016126"] = {name = "Bush Elephant", prices = {["default"] = 603.75, ["Ride"] = 609.71, ["Fly|Ride"] = 682.5, ["Neon|Ride"] = 2305.74, ["Neon|Fly|Ride"] = 1706.25, ["Mega|Fly|Ride"] = 7323.75}},
    ["rbxassetid://78218981883168"] = {name = "Coconut Friend", prices = {["default"] = 17.05, ["Fly"] = 114.14, ["Ride"] = 36.58, ["Fly|Ride"] = 138.18, ["Neon"] = 72.09, ["Neon|Fly"] = 185.05, ["Neon|Ride"] = 107.1, ["Neon|Fly|Ride"] = 243.13, ["Mega"] = 373.3, ["Mega|Ride"] = 565.78, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://4184878050"] = {name = "Evil Unicorn", prices = {["default"] = 3675, ["Fly"] = 3939.31, ["Ride"] = 4087.83, ["Fly|Ride"] = 3279.15, ["Neon"] = 13834.41, ["Neon|Fly|Ride"] = 5511.19, ["Mega|Fly|Ride"] = 23371.69}},
    ["rbxassetid://103896000727935"] = {name = "Aestus", prices = {["default"] = 66.09, ["Fly"] = 129.1, ["Ride"] = 66.71, ["Fly|Ride"] = 116.82, ["Neon"] = 263.53, ["Neon|Fly"] = 368.93, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 410.46, ["Mega"] = 2151.5, ["Mega|Fly|Ride"] = 1285.31}},
    ["rbxassetid://9922229151"] = {name = "Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 15.73, ["Fly|Ride"] = 53.04, ["Neon"] = 11.79, ["Neon|Fly"] = 50.81, ["Neon|Ride"] = 38.29, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 111.9, ["Mega|Fly"] = 451.5, ["Mega|Ride"] = 129.1, ["Mega|Fly|Ride"] = 169.67}},
    ["rbxassetid://82820245821381"] = {name = "Temple Friend", prices = {["default"] = 2.63, ["Ride"] = 18.26, ["Fly|Ride"] = 60.25, ["Neon"] = 15.48, ["Neon|Ride"] = 43.04, ["Neon|Fly|Ride"] = 110.82, ["Mega"] = 141.75, ["Mega|Ride"] = 147, ["Mega|Fly|Ride"] = 220.5}},
    ["rbxassetid://6404812861"] = {name = "Diamond Ladybug", prices = {["default"] = 45.93, ["Fly"] = 64.55, ["Ride"] = 39.38, ["Fly|Ride"] = 65.63, ["Neon|Fly|Ride"] = 210, ["Mega|Fly|Ride"] = 1387.72}},
    ["rbxassetid://107535752953647"] = {name = "Strawberry Tortle", prices = {["default"] = 550.73, ["Ride"] = 699.07, ["Fly|Ride"] = 846.56, ["Neon"] = 3587.61, ["Neon|Ride"] = 4470.79, ["Neon|Fly|Ride"] = 3412.5, ["Mega"] = 12622.75, ["Mega|Fly|Ride"] = 11550}},
    ["rbxassetid://95844539868957"] = {name = "Amethyst Penguin", prices = {["default"] = 3084.38, ["Ride"] = 3150, ["Fly|Ride"] = 3442.39}},
    ["rbxassetid://6240249282"] = {name = "Guardian Lion", prices = {["default"] = 15.73, ["Fly"] = 38.96, ["Ride"] = 19.67, ["Fly|Ride"] = 45.94, ["Neon|Ride"] = 108.39, ["Neon|Fly|Ride"] = 132.55, ["Mega"] = 2581.79, ["Mega|Ride"] = 2019.98, ["Mega|Fly|Ride"] = 588.7}},
    ["rbxassetid://11496077150"] = {name = "Ice Moth Dragon", prices = {["default"] = 6.57, ["Fly"] = 46.12, ["Ride"] = 23.63, ["Fly|Ride"] = 64.56, ["Neon"] = 67.12, ["Neon|Fly"] = 140.94, ["Neon|Ride"] = 74.89, ["Neon|Fly|Ride"] = 175.38, ["Mega"] = 461.19, ["Mega|Ride"] = 416.33, ["Mega|Fly|Ride"] = 406.65}},
    ["rbxassetid://5862774166"] = {name = "Skele-Rex", prices = {["default"] = 45.92, ["Fly"] = 260.01, ["Ride"] = 42, ["Fly|Ride"] = 85.32, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 319.75, ["Mega|Fly|Ride"] = 984.38}},
    ["rbxassetid://11773429123"] = {name = "Nessie", prices = {["default"] = 202.13, ["Fly"] = 229.69, ["Ride"] = 215.23, ["Fly|Ride"] = 276.94, ["Neon"] = 817.59, ["Neon|Ride"] = 836.07, ["Neon|Fly|Ride"] = 1005.27, ["Mega"] = 10757.41, ["Mega|Fly|Ride"] = 2887.5}},
    ["rbxassetid://121782270350526"] = {name = "Dark Choccybunny", prices = {["default"] = 3.86, ["Ride"] = 40.89, ["Fly|Ride"] = 154.5, ["Neon"] = 15.74, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 52.47, ["Mega"] = 112.86, ["Mega|Fly"] = 656.25, ["Mega|Ride"] = 136.35, ["Mega|Fly|Ride"] = 267.22}},
    ["rbxassetid://129591977577854"] = {name = "Ballet Swan", prices = {["default"] = 122.99, ["Fly"] = 567, ["Ride"] = 161.38, ["Fly|Ride"] = 215.16, ["Neon"] = 628.21, ["Neon|Fly"] = 717.53, ["Neon|Ride"] = 557.82, ["Neon|Fly|Ride"] = 525, ["Mega|Fly|Ride"] = 1837.5}},
    ["rbxassetid://9669227320"] = {name = "Zodiac Minion Chick", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 14.26, ["Fly|Ride"] = 55.32, ["Neon"] = 11.81, ["Neon|Fly"] = 55.95, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 104.99, ["Mega"] = 252, ["Mega|Ride"] = 252, ["Mega|Fly|Ride"] = 387.28}},
    ["rbxassetid://13462536955"] = {name = "Caelum Cervi", prices = {["default"] = 249.38, ["Fly"] = 286.16, ["Ride"] = 223.77, ["Fly|Ride"] = 221.82, ["Neon"] = 1537.94, ["Neon|Ride"] = 1050, ["Neon|Fly|Ride"] = 1050, ["Mega"] = 10757.41, ["Mega|Fly|Ride"] = 4458.47}},
    ["rbxassetid://10137833794"] = {name = "Green-Chested Pheasant", prices = {["default"] = 9.19, ["Fly"] = 52.5, ["Ride"] = 26.25, ["Fly|Ride"] = 77.25, ["Neon"] = 86.08, ["Neon|Fly"] = 115.12, ["Neon|Ride"] = 107.59, ["Neon|Fly|Ride"] = 113.3, ["Mega"] = 430.32, ["Mega|Ride"] = 602.43, ["Mega|Fly|Ride"] = 530.37}},
    ["rbxassetid://16994954002"] = {name = "Brachiosaurus", prices = {["default"] = 2.1, ["Ride"] = 24.92, ["Neon"] = 9.87, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 136.06, ["Mega"] = 87.94, ["Mega|Fly"] = 430.32, ["Mega|Ride"] = 119.33, ["Mega|Fly|Ride"] = 204.88}},
    ["rbxassetid://121938982134212"] = {name = "Gecko Ducky", prices = {["default"] = 2.1, ["Neon"] = 3.84, ["Mega"] = 21.53}},
    ["rbxassetid://17649624018"] = {name = "Kid Goat", prices = {["default"] = 2.1, ["Fly"] = 64.32, ["Ride"] = 40.53, ["Fly|Ride"] = 223.77, ["Neon"] = 6.55, ["Neon|Ride"] = 29.06, ["Neon|Fly|Ride"] = 176.96, ["Mega"] = 53.76, ["Mega|Fly"] = 116.82, ["Mega|Ride"] = 84.76, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://4440867127"] = {name = "Chicken", prices = {["default"] = 63, ["Fly"] = 525, ["Ride"] = 111.4, ["Fly|Ride"] = 169.32, ["Neon"] = 343.88, ["Neon|Fly"] = 359.31, ["Neon|Ride"] = 373.3, ["Neon|Fly|Ride"] = 360.15, ["Mega|Fly|Ride"] = 1045.02}},
    ["rbxassetid://5721844165"] = {name = "Tasmanian Tiger", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 16.94, ["Fly|Ride"] = 141.88, ["Neon"] = 3.93, ["Neon|Ride"] = 26.24, ["Neon|Fly|Ride"] = 72.19, ["Mega"] = 141.06, ["Mega|Fly|Ride"] = 261.45}},
    ["rbxassetid://14146063876"] = {name = "Cockroach", prices = {["default"] = 5.86, ["Neon"] = 74.68, ["Neon|Ride"] = 286.16, ["Mega"] = 536.82, ["Mega|Ride"] = 404.43, ["Mega|Fly|Ride"] = 475.98}},
    ["rbxassetid://135555287601448"] = {name = "Rubber Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 28.88, ["Mega"] = 13.11, ["Mega|Fly"] = 144.16, ["Mega|Ride"] = 38.17, ["Mega|Fly|Ride"] = 274.32}},
    ["rbxassetid://9664487060"] = {name = "Ant", prices = {["default"] = 2.1, ["Fly"] = 18.69, ["Ride"] = 11.81, ["Fly|Ride"] = 65.63, ["Neon"] = 2.1, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 15.42, ["Neon|Fly|Ride"] = 50.75, ["Mega"] = 9.17, ["Mega|Fly"] = 43.83, ["Mega|Ride"] = 19.69, ["Mega|Fly|Ride"] = 59.07}},
    ["rbxassetid://3293758505"] = {name = "Otter", prices = {["default"] = 2.1, ["Fly"] = 15.89, ["Ride"] = 16.42, ["Fly|Ride"] = 39.64, ["Neon"] = 2.63, ["Neon|Fly"] = 38.75, ["Neon|Ride"] = 16.53, ["Neon|Fly|Ride"] = 59.07, ["Mega|Ride"] = 68.25, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://79698905581979"] = {name = "Ms. Muffet", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 57.15, ["Neon|Fly|Ride"] = 96.83, ["Mega"] = 11.82, ["Mega|Ride"] = 81.87}},
    ["rbxassetid://13620861015"] = {name = "Flying Fish", prices = {["default"] = 2.1, ["Fly"] = 28.6, ["Ride"] = 31.25, ["Fly|Ride"] = 43.65, ["Neon"] = 3.93, ["Neon|Fly"] = 64.32, ["Neon|Ride"] = 31.03, ["Mega"] = 23.45, ["Mega|Fly"] = 152.2, ["Mega|Ride"] = 50.87, ["Mega|Fly|Ride"] = 105.35}},
    ["rbxassetid://100439668574210"] = {name = "Jiggly Jerboa", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 11.82, ["Mega|Ride"] = 64.56, ["Mega|Fly|Ride"] = 115.32}},
    ["rbxassetid://14815828879"] = {name = "Ghost", prices = {["default"] = 2.1, ["Fly"] = 20.89, ["Ride"] = 18.35, ["Fly|Ride"] = 73.16, ["Neon"] = 6.28, ["Neon|Fly"] = 35.44, ["Neon|Ride"] = 26.24, ["Neon|Fly|Ride"] = 75.91, ["Mega"] = 59.95, ["Mega|Fly"] = 115.12, ["Mega|Ride"] = 74.82, ["Mega|Fly|Ride"] = 236.14}},
    ["rbxassetid://140565380261180"] = {name = "Galapagos Sea Lion", prices = {["default"] = 2.1, ["Ride"] = 26.53, ["Fly|Ride"] = 83.92, ["Neon"] = 2.1, ["Neon|Ride"] = 102.89, ["Neon|Fly|Ride"] = 322.74, ["Mega"] = 12.93, ["Mega|Ride"] = 48.57}},
    ["rbxassetid://14146188240"] = {name = "Bluebottle Fly", prices = {["default"] = 2.63, ["Ride"] = 26.25, ["Fly|Ride"] = 139.22, ["Neon"] = 14.44, ["Mega"] = 161.44, ["Mega|Fly"] = 393.75, ["Mega|Fly|Ride"] = 517.79}},
    ["rbxassetid://15930540035"] = {name = "Sandfish", prices = {["default"] = 3.93, ["Ride"] = 32.82, ["Neon"] = 30.19, ["Mega"] = 103.69}},
    ["rbxassetid://74774507671765"] = {name = "Island Tarsier", prices = {["default"] = 2.1, ["Ride"] = 21.53, ["Neon"] = 3.66, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 32.8, ["Mega"] = 22.32, ["Mega|Ride"] = 84.92, ["Mega|Fly|Ride"] = 150.62}},
    ["rbxassetid://9678196095"] = {name = "Mouse", prices = {["default"] = 2.1, ["Fly"] = 9.19, ["Ride"] = 13.12, ["Fly|Ride"] = 78.75, ["Neon"] = 2.1, ["Neon|Fly"] = 25.23, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 33.02, ["Mega"] = 9.9, ["Mega|Ride"] = 19.69, ["Mega|Fly|Ride"] = 59.89}},
    ["rbxassetid://100695038890951"] = {name = "Basic Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13104111122"] = {name = "Piranha", prices = {["default"] = 3.94, ["Fly"] = 72.19, ["Ride"] = 217.88, ["Neon"] = 77.46, ["Neon|Ride"] = 36.59}},
    ["rbxassetid://110856597065248"] = {name = "Bakeneko", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 46.12, ["Neon"] = 2.63, ["Neon|Ride"] = 42.24, ["Neon|Fly|Ride"] = 72.09, ["Mega"] = 19.66, ["Mega|Ride"] = 35.43}},
    ["rbxassetid://128979941112615"] = {name = "Dirty Ducky", prices = {["default"] = 2.63, ["Ride"] = 59.07, ["Neon"] = 10.49, ["Mega"] = 76.39, ["Mega|Ride"] = 215.16, ["Mega|Fly|Ride"] = 228.15}},
    ["rbxassetid://12479656052"] = {name = "Maleo Bird", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 20.14, ["Fly|Ride"] = 195.81, ["Neon"] = 17.07, ["Neon|Ride"] = 90.57, ["Neon|Fly|Ride"] = 107.84, ["Mega"] = 179.66, ["Mega|Ride"] = 129.1, ["Mega|Fly|Ride"] = 430.32}},
    ["rbxassetid://3200646599"] = {name = "Cat", prices = {["default"] = 2.1, ["Fly"] = 12.48, ["Ride"] = 24.92, ["Neon"] = 2.1, ["Neon|Fly"] = 15.73, ["Neon|Ride"] = 13.12, ["Neon|Fly|Ride"] = 29.14, ["Mega"] = 10.49, ["Mega|Fly"] = 29.06, ["Mega|Ride"] = 18.38, ["Mega|Fly|Ride"] = 51.19}},
    ["rbxassetid://12479810452"] = {name = "Bali Starling", prices = {["default"] = 2.1, ["Fly"] = 21.53, ["Ride"] = 27.53, ["Fly|Ride"] = 50.06, ["Neon"] = 23.63, ["Neon|Ride"] = 90.57, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 152.24, ["Mega|Ride"] = 287.24, ["Mega|Fly|Ride"] = 332.07}},
    ["rbxassetid://9982819219"] = {name = "Dugong", prices = {["default"] = 6.55, ["Fly|Ride"] = 154.5, ["Neon"] = 75.54, ["Neon|Ride"] = 307.82, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 304.49, ["Mega|Ride"] = 298.7, ["Mega|Fly|Ride"] = 698.92}},
    ["rbxassetid://3181727229"] = {name = "Buffalo", prices = {["default"] = 2.1, ["Fly"] = 16.15, ["Ride"] = 15.25, ["Neon"] = 2.1, ["Neon|Fly"] = 27.99, ["Neon|Ride"] = 13.57, ["Neon|Fly|Ride"] = 50.32, ["Mega"] = 27.99, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 91.88}},
    ["rbxassetid://99694153348188"] = {name = "Urchin", prices = {["default"] = 2.1, ["Neon"] = 5.25, ["Neon|Ride"] = 37.67, ["Mega"] = 26.25, ["Mega|Fly"] = 122.24, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 307.85}},
    ["rbxassetid://84089584046947"] = {name = "Blue Butterfly", prices = {["default"] = 2.1, ["Fly|Ride"] = 131.25, ["Neon"] = 3.86, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 310.37, ["Mega"] = 31.21, ["Mega|Fly|Ride"] = 179.66}},
    ["rbxassetid://124485808787576"] = {name = "Tegu", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 2.1, ["Neon|Fly"] = 40.69, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 3150, ["Mega"] = 11.63, ["Mega|Ride"] = 24.94, ["Mega|Fly|Ride"] = 105.44}},
    ["rbxassetid://8938703774"] = {name = "Bullfrog", prices = {["default"] = 2.1, ["Fly"] = 29.06, ["Ride"] = 15.44, ["Fly|Ride"] = 58.97, ["Neon"] = 19.03, ["Neon|Ride"] = 23.63, ["Mega"] = 97.92, ["Mega|Ride"] = 76.11}},
    ["rbxassetid://102746202827395"] = {name = "Hopbop", prices = {["default"] = 2.1, ["Ride"] = 24.93, ["Neon"] = 5.25, ["Neon|Ride"] = 31.14, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 35.64, ["Mega|Ride"] = 91.88}},
    ["rbxassetid://6498255997"] = {name = "Stingray", prices = {["default"] = 2.1, ["Fly"] = 24.76, ["Ride"] = 14.58, ["Fly|Ride"] = 39.46, ["Neon"] = 5.41, ["Neon|Fly"] = 70.75, ["Neon|Ride"] = 24.46, ["Neon|Fly|Ride"] = 72.09, ["Mega"] = 116.8, ["Mega|Ride"] = 121.57, ["Mega|Fly|Ride"] = 246.27}},
    ["rbxassetid://13104106555"] = {name = "Mosquito", prices = {["default"] = 12.92, ["Ride"] = 48.51, ["Fly|Ride"] = 45.94, ["Mega"] = 262.5, ["Mega|Fly|Ride"] = 1183.33}},
    ["rbxassetid://5721843483"] = {name = "Ground Sloth", prices = {["default"] = 2.1, ["Ride"] = 17.05, ["Fly|Ride"] = 69.51, ["Neon"] = 7.87, ["Neon|Fly"] = 43.32, ["Neon|Ride"] = 22.31, ["Mega"] = 315, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 199.66}},
    ["rbxassetid://4506925908"] = {name = "Robin", prices = {["default"] = 2.1, ["Fly"] = 28.08, ["Ride"] = 13.13, ["Neon"] = 11.81, ["Neon|Fly"] = 31.49, ["Neon|Ride"] = 27.99, ["Neon|Fly|Ride"] = 57.75, ["Mega"] = 136.5, ["Mega|Ride"] = 184.49, ["Mega|Fly|Ride"] = 177.19}},
    ["rbxassetid://10382786163"] = {name = "Sado Mole", prices = {["default"] = 2.1, ["Ride"] = 113.29, ["Neon"] = 28.88, ["Neon|Ride"] = 154.5, ["Mega"] = 214.09, ["Mega|Ride"] = 430.32}},
    ["rbxassetid://14471275373"] = {name = "Ash Zebra", prices = {["default"] = 13.11, ["Neon"] = 287.24, ["Mega|Ride"] = 377.6}},
    ["rbxassetid://15923574361"] = {name = "Armadillo", prices = {["default"] = 2.63, ["Neon"] = 3.94, ["Neon|Ride"] = 94.5, ["Mega"] = 283.5, ["Mega|Ride"] = 283.7}},
    ["rbxassetid://15921927876"] = {name = "Coyote", prices = {["default"] = 3.92, ["Ride"] = 35.44, ["Neon"] = 44.56, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 291.38, ["Mega|Ride"] = 373.3, ["Mega|Fly|Ride"] = 409.5}},
    ["rbxassetid://74353184935672"] = {name = "Sheepdog Ducky", prices = {["default"] = 2.1, ["Neon"] = 3.92, ["Mega"] = 17.07, ["Mega|Ride"] = 64.56, ["Mega|Fly|Ride"] = 299.08}},
    ["rbxassetid://4748889845"] = {name = "Easter 2020 Egg", prices = {["default"] = 48.56}},
    ["rbxassetid://4752655872"] = {name = "Chick", prices = {["default"] = 3.26, ["Fly"] = 20.56, ["Ride"] = 21.63, ["Fly|Ride"] = 48.51, ["Neon"] = 39.38, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 36.41, ["Neon|Fly|Ride"] = 96.5, ["Mega"] = 242.82, ["Mega|Ride"] = 275.63, ["Mega|Fly|Ride"] = 258.5}},
    ["rbxassetid://17174085645"] = {name = "Garden Snake", prices = {["default"] = 2.1, ["Ride"] = 13.69, ["Fly|Ride"] = 62.27, ["Neon"] = 3.93, ["Neon|Ride"] = 21.19, ["Neon|Fly|Ride"] = 63, ["Mega"] = 34.13, ["Mega|Ride"] = 49.81, ["Mega|Fly|Ride"] = 492.71}},
    ["rbxassetid://17661844380"] = {name = "Show Pony", prices = {["default"] = 2.1, ["Ride"] = 109.74, ["Fly|Ride"] = 107.59, ["Neon"] = 3.92, ["Neon|Ride"] = 24.94, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 31.17, ["Mega|Ride"] = 55.08, ["Mega|Fly|Ride"] = 142.52}},
    ["rbxassetid://8077196440"] = {name = "Walrus", prices = {["default"] = 2.1, ["Fly"] = 45.85, ["Ride"] = 27.44, ["Neon"] = 7.87, ["Neon|Ride"] = 28.71, ["Mega"] = 83.77, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://13104118499"] = {name = "Liger", prices = {["default"] = 16.9, ["Ride"] = 32.75, ["Neon"] = 40.69, ["Neon|Ride"] = 72.09, ["Mega"] = 233.63, ["Mega|Ride"] = 265.13, ["Mega|Fly|Ride"] = 670.2}},
    ["rbxassetid://120937667166493"] = {name = "Aye Aye", prices = {["default"] = 2.1, ["Ride"] = 30.81, ["Neon"] = 2.63, ["Neon|Ride"] = 39.38, ["Mega"] = 14.44, ["Mega|Ride"] = 32.54, ["Mega|Fly|Ride"] = 129.89}},
    ["rbxassetid://3199974297"] = {name = "Cracked Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15348350458"] = {name = "Beluga Whale", prices = {["default"] = 2.1, ["Fly"] = 20.74, ["Ride"] = 16.88, ["Fly|Ride"] = 70.88, ["Neon"] = 2.63, ["Neon|Fly"] = 38.75, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 31.18, ["Mega|Fly"] = 101.14, ["Mega|Ride"] = 45.92, ["Mega|Fly|Ride"] = 111.55}},
    ["rbxassetid://7126719464"] = {name = "Wolpertinger", prices = {["default"] = 2.1, ["Fly"] = 17.19, ["Ride"] = 21.13, ["Fly|Ride"] = 53.53, ["Neon"] = 5.24, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 18.36, ["Neon|Fly|Ride"] = 61.62, ["Mega"] = 105.44, ["Mega|Ride"] = 115.12, ["Mega|Fly|Ride"] = 105.44}},
    ["rbxassetid://125112456358906"] = {name = "Frankenfeline", prices = {["default"] = 2.1, ["Ride"] = 66.92, ["Fly|Ride"] = 86.08, ["Neon"] = 3.83, ["Neon|Ride"] = 65.3, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 21, ["Mega|Ride"] = 35.44, ["Mega|Fly|Ride"] = 115.63}},
    ["rbxassetid://80556114592490"] = {name = "Japanese Snow Fairy", prices = {["default"] = 2.1, ["Neon"] = 3.94, ["Neon|Fly"] = 131.23, ["Neon|Fly|Ride"] = 161074.87, ["Mega"] = 13.11, ["Mega|Fly"] = 99.75, ["Mega|Ride"] = 52.41, ["Mega|Fly|Ride"] = 116.24}},
    ["rbxassetid://124671555129102"] = {name = "Ratatoskr", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 24.44, ["Neon"] = 2.1, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 23.67, ["Neon|Fly|Ride"] = 53.72, ["Mega"] = 19.69, ["Mega|Fly"] = 84, ["Mega|Ride"] = 32.8, ["Mega|Fly|Ride"] = 78.75}},
    ["rbxassetid://116184296449988"] = {name = "Pinkypillar", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Mega"] = 19.74, ["Mega|Ride"] = 116.82}},
    ["rbxassetid://74353532164157"] = {name = "Red Panda Ducky", prices = {["default"] = 2.1, ["Ride"] = 44.63, ["Neon"] = 3.84, ["Neon|Ride"] = 93.6, ["Neon|Fly|Ride"] = 420, ["Mega"] = 18.36, ["Mega|Ride"] = 93.4}},
    ["rbxassetid://4708551264"] = {name = "Bandicoot", prices = {["default"] = 2.1, ["Fly"] = 17291.06, ["Ride"] = 25.83, ["Fly|Ride"] = 39.35, ["Neon"] = 3.63, ["Neon|Fly"] = 43.04, ["Neon|Ride"] = 18.36, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 36.71, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 99.52}},
    ["rbxassetid://12480314681"] = {name = "Malaysian Tapir", prices = {["default"] = 7.88, ["Ride"] = 39.38, ["Neon"] = 104.42, ["Mega"] = 553.43, ["Mega|Ride"] = 416.07, ["Mega|Fly|Ride"] = 562.64}},
    ["rbxassetid://17482380743"] = {name = "Classic Teapot", prices = {["default"] = 2.1, ["Ride"] = 30.19, ["Fly|Ride"] = 196.88, ["Neon"] = 57.75, ["Mega"] = 236.25}},
    ["rbxassetid://14146142724"] = {name = "Mongoose", prices = {["default"] = 5.25, ["Fly|Ride"] = 422.03, ["Neon"] = 23.63, ["Neon|Ride"] = 44.62, ["Mega"] = 150.94, ["Mega|Ride"] = 187.2, ["Mega|Fly|Ride"] = 182.26}},
    ["rbxassetid://3181727351"] = {name = "Dog", prices = {["default"] = 2.1, ["Fly"] = 10.49, ["Ride"] = 11.97, ["Neon"] = 2.1, ["Neon|Fly"] = 13.11, ["Neon|Ride"] = 14.43, ["Neon|Fly|Ride"] = 32.82, ["Mega"] = 10.5, ["Mega|Fly"] = 22.31, ["Mega|Ride"] = 18.35, ["Mega|Fly|Ride"] = 53.82}},
    ["rbxassetid://14267322852"] = {name = "Angelfish", prices = {["default"] = 2.1, ["Neon"] = 6.57, ["Neon|Fly"] = 144.16, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 65.63, ["Mega|Ride"] = 137.82}},
    ["rbxassetid://110130591707207"] = {name = "California Condor", prices = {["default"] = 2.1, ["Ride"] = 31.49, ["Neon"] = 2.1, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 32.28, ["Neon|Fly|Ride"] = 78.68, ["Mega"] = 9.18, ["Mega|Ride"] = 45.89, ["Mega|Fly|Ride"] = 198.85}},
    ["rbxassetid://123567499475377"] = {name = "Forest Sprite", prices = {["default"] = 2.1, ["Ride"] = 55.95, ["Neon"] = 2.63, ["Neon|Fly"] = 42, ["Mega"] = 13.1, ["Mega|Ride"] = 112.88}},
    ["rbxassetid://8663441035"] = {name = "Lunar White Tiger", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 15.75, ["Fly|Ride"] = 49.88, ["Neon"] = 7.82, ["Neon|Fly"] = 76.9, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 108.4, ["Mega"] = 95.82, ["Mega|Ride"] = 101.14, ["Mega|Fly|Ride"] = 258.3}},
    ["rbxassetid://16000498338"] = {name = "Groundhog", prices = {["default"] = 154.47, ["Ride"] = 180.08, ["Fly|Ride"] = 393.75, ["Neon"] = 922.31, ["Neon|Ride"] = 846.62, ["Neon|Fly|Ride"] = 860.61, ["Mega"] = 8605.93, ["Mega|Fly|Ride"] = 3074.93}},
    ["rbxassetid://73268582142443"] = {name = "Kelp Raider", prices = {["default"] = 2.1, ["Fly|Ride"] = 154.5, ["Neon"] = 9.18, ["Neon|Ride"] = 47.25, ["Mega"] = 91.87, ["Mega|Fly|Ride"] = 393.37}},
    ["rbxassetid://16369178617"] = {name = "Ornate Horned Frog", prices = {["default"] = 4.62, ["Fly"] = 103.68, ["Ride"] = 42, ["Neon"] = 15.89, ["Neon|Ride"] = 144.38, ["Neon|Fly|Ride"] = 257.25, ["Mega"] = 228.08, ["Mega|Ride"] = 408.8, ["Mega|Fly|Ride"] = 415.08}},
    ["rbxassetid://6245080170"] = {name = "Lunar Ox", prices = {["default"] = 2.1, ["Fly"] = 22.32, ["Ride"] = 13.13, ["Fly|Ride"] = 42.82, ["Neon"] = 3.89, ["Neon|Fly"] = 43.32, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 61.69, ["Mega"] = 58.1, ["Mega|Ride"] = 70.93, ["Mega|Fly|Ride"] = 154.88}},
    ["rbxassetid://92652981666929"] = {name = "Starmite", prices = {["default"] = 2.1, ["Fly"] = 36.59, ["Ride"] = 22.32, ["Fly|Ride"] = 124.81, ["Neon"] = 7.87, ["Neon|Fly"] = 43.04, ["Neon|Ride"] = 103.52, ["Mega"] = 287.24}},
    ["rbxassetid://9482496753"] = {name = "King Penguin", prices = {["default"] = 3.89, ["Fly"] = 26.25, ["Ride"] = 14.44, ["Fly|Ride"] = 35.44, ["Neon"] = 26.25, ["Neon|Fly"] = 58.1, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 92.53, ["Mega"] = 144.38, ["Mega|Ride"] = 265.53, ["Mega|Fly|Ride"] = 281.87}},
    ["rbxassetid://10489161125"] = {name = "Tanuki", prices = {["default"] = 3.12, ["Ride"] = 27.36, ["Fly|Ride"] = 246.75, ["Neon"] = 20.11, ["Neon|Fly|Ride"] = 639, ["Mega"] = 196.88, ["Mega|Ride"] = 115.5, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://7126720060"] = {name = "Wyvern", prices = {["default"] = 2.1, ["Fly"] = 19.06, ["Ride"] = 14.44, ["Fly|Ride"] = 42, ["Neon"] = 37.67, ["Neon|Fly"] = 58.1, ["Neon|Ride"] = 35.28, ["Neon|Fly|Ride"] = 69.19, ["Mega"] = 233.63, ["Mega|Ride"] = 124.73, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://4506925800"] = {name = "Swan", prices = {["default"] = 57.7, ["Fly"] = 144.16, ["Ride"] = 78.75, ["Fly|Ride"] = 130.08, ["Neon"] = 262.49, ["Neon|Fly"] = 394.42, ["Neon|Ride"] = 304.77, ["Neon|Fly|Ride"] = 423.49, ["Mega|Ride"] = 1435.05, ["Mega|Fly|Ride"] = 1456.56}},
    ["rbxassetid://13621428133"] = {name = "Tortuga de la Isla", prices = {["default"] = 248.78, ["Fly"] = 385, ["Ride"] = 246.75, ["Fly|Ride"] = 322.74, ["Neon"] = 1075.76, ["Neon|Ride"] = 968.18, ["Neon|Fly|Ride"] = 975.07, ["Mega"] = 10757.41, ["Mega|Fly|Ride"] = 3771.56}},
    ["rbxassetid://6684832189"] = {name = "Lamb", prices = {["default"] = 57.74, ["Fly"] = 84, ["Ride"] = 72.19, ["Fly|Ride"] = 122.66, ["Neon"] = 367.5, ["Neon|Ride"] = 368.93, ["Neon|Fly|Ride"] = 408.8, ["Mega|Fly|Ride"] = 1203.69}},
    ["rbxassetid://122365328950491"] = {name = "Blossom Snake", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Fly|Ride"] = 101.14, ["Neon"] = 19.66, ["Neon|Ride"] = 43.83, ["Neon|Fly|Ride"] = 307.85, ["Mega"] = 128.07, ["Mega|Ride"] = 119.44, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://14360919997"] = {name = "Toasty Red Panda", prices = {["default"] = 8.75, ["Ride"] = 23.63, ["Fly|Ride"] = 137.17, ["Neon"] = 48.57, ["Neon|Ride"] = 97.92, ["Neon|Fly|Ride"] = 287.24, ["Mega"] = 359.31, ["Mega|Ride"] = 312.9, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://3181727278"] = {name = "Rabbit", prices = {["default"] = 2.1, ["Fly"] = 30.19, ["Ride"] = 14.44, ["Fly|Ride"] = 53.81, ["Neon"] = 2.63, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 70.93, ["Mega"] = 210, ["Mega|Fly"] = 91.88, ["Mega|Fly|Ride"] = 155.5}},
    ["rbxassetid://14782579567"] = {name = "Nightmare Owl", prices = {["default"] = 3.75, ["Fly"] = 42, ["Ride"] = 26.25, ["Fly|Ride"] = 146.31, ["Neon"] = 59.06, ["Neon|Ride"] = 89.18, ["Neon|Fly|Ride"] = 138.36, ["Mega"] = 342.11, ["Mega|Ride"] = 1194.46, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://6498256342"] = {name = "Narwhal", prices = {["default"] = 2.1, ["Fly"] = 26.84, ["Ride"] = 15.74, ["Fly|Ride"] = 42, ["Neon"] = 7.88, ["Neon|Ride"] = 25.23, ["Neon|Fly|Ride"] = 79.62, ["Mega"] = 124.69, ["Mega|Ride"] = 129.94, ["Mega|Fly|Ride"] = 264.65}},
    ["rbxassetid://9227407648"] = {name = "Ibex", prices = {["default"] = 2.1, ["Ride"] = 23.67, ["Fly|Ride"] = 328.13, ["Neon"] = 31.14, ["Neon|Ride"] = 34.6, ["Mega"] = 262.56, ["Mega|Ride"] = 161.38}},
    ["rbxassetid://16440727263"] = {name = "Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 29.06, ["Ride"] = 15.74, ["Neon"] = 2.1, ["Neon|Ride"] = 23.29, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 11.8, ["Mega|Ride"] = 24.94, ["Mega|Fly|Ride"] = 81.38}},
    ["rbxassetid://10318106327"] = {name = "Yellow Butterfly", prices = {["default"] = 3.94, ["Fly"] = 43.04, ["Ride"] = 15.79, ["Fly|Ride"] = 51.65, ["Neon"] = 10.5, ["Neon|Fly"] = 72.09, ["Neon|Ride"] = 31.6, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 103.69, ["Mega|Ride"] = 142.01, ["Mega|Fly|Ride"] = 181.05}},
    ["rbxassetid://13894169749"] = {name = "Black Kite", prices = {["default"] = 2.1, ["Fly"] = 29.06, ["Ride"] = 17.22, ["Fly|Ride"] = 91.88, ["Neon"] = 19.38, ["Neon|Ride"] = 154.5, ["Neon|Fly|Ride"] = 115.12, ["Mega"] = 136.64, ["Mega|Fly|Ride"] = 271.69}},
    ["rbxassetid://4506925595"] = {name = "Polar Bear", prices = {["default"] = 107.51, ["Fly"] = 184.45, ["Ride"] = 144.16, ["Fly|Ride"] = 215.16, ["Neon"] = 472.5, ["Neon|Fly"] = 526.32, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 525, ["Mega|Fly|Ride"] = 1575}},
    ["rbxassetid://14639006189"] = {name = "Canada Goose", prices = {["default"] = 17.3, ["Neon"] = 47.65, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 903.65, ["Mega"] = 281.91, ["Mega|Ride"] = 351.78, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://5721844402"] = {name = "Triceratops", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 16.95, ["Fly|Ride"] = 70.29, ["Neon"] = 10.5, ["Neon|Fly"] = 154.5, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 106.32, ["Mega"] = 244.39, ["Mega|Fly|Ride"] = 167.21}},
    ["rbxassetid://83805820117149"] = {name = "Golden Jaguar", prices = {["default"] = 18.94, ["Ride"] = 65.63, ["Fly|Ride"] = 208.71, ["Neon"] = 80.37, ["Neon|Ride"] = 85.22, ["Neon|Fly|Ride"] = 287.24, ["Mega"] = 408.8, ["Mega|Ride"] = 426.57, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://13936754497"] = {name = "Pinocchio", prices = {["default"] = 3.29}},
    ["rbxassetid://17059776562"] = {name = "Ankylosaurus", prices = {["default"] = 2.1, ["Ride"] = 28.88, ["Neon"] = 43.45, ["Neon|Ride"] = 55.95, ["Neon|Fly|Ride"] = 615.54, ["Mega"] = 275.63, ["Mega|Ride"] = 860.61, ["Mega|Fly|Ride"] = 524.9}},
    ["rbxassetid://3181727813"] = {name = "Horse", prices = {["default"] = 28.88, ["Fly"] = 31.44, ["Ride"] = 28.88, ["Fly|Ride"] = 63.6, ["Neon|Fly"] = 101818.18, ["Neon|Ride"] = 144.38, ["Neon|Fly|Ride"] = 257.12, ["Mega"] = 2151.5, ["Mega|Fly|Ride"] = 584.07}},
    ["rbxassetid://101098195340953"] = {name = "Mexican Wolf", prices = {["default"] = 2.1, ["Ride"] = 17.22, ["Neon"] = 2.1, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 112.07, ["Mega"] = 21, ["Mega|Fly"] = 245.28, ["Mega|Ride"] = 78.73, ["Mega|Fly|Ride"] = 154.51}},
    ["rbxassetid://13894408663"] = {name = "Seagull", prices = {["default"] = 3.65, ["Fly"] = 33.36, ["Ride"] = 39.38, ["Neon"] = 31.14, ["Neon|Fly|Ride"] = 216.77, ["Mega"] = 91.88, ["Mega|Fly"] = 385.1, ["Mega|Fly|Ride"] = 287.24}},
    ["rbxassetid://6998403532"] = {name = "Sasquatch", prices = {["default"] = 2.1, ["Fly"] = 28.6, ["Ride"] = 13.13, ["Fly|Ride"] = 107.59, ["Neon"] = 12.7, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 62.76, ["Mega"] = 115.12, ["Mega|Ride"] = 116.81, ["Mega|Fly|Ride"] = 238.95}},
    ["rbxassetid://108348392849720"] = {name = "Water Opossum", prices = {["default"] = 2.1, ["Ride"] = 65.63, ["Neon"] = 3.92, ["Neon|Ride"] = 26.64, ["Neon|Fly|Ride"] = 86.08, ["Mega"] = 29.06, ["Mega|Ride"] = 70.23, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://11758575705"] = {name = "Moon Rabbit", prices = {["default"] = 31.14, ["Ride"] = 89.3, ["Neon"] = 122.66, ["Neon|Ride"] = 225.75, ["Mega"] = 1147.83, ["Mega|Ride"] = 750.74, ["Mega|Fly|Ride"] = 826.88}},
    ["rbxassetid://15922874831"] = {name = "Roadrunner", prices = {["default"] = 3.76, ["Ride"] = 21.53, ["Fly|Ride"] = 170.62, ["Neon"] = 124.59, ["Mega"] = 207.38, ["Mega|Ride"] = 198.02, ["Mega|Fly|Ride"] = 978.94}},
    ["rbxassetid://6060988175"] = {name = "Snowman", prices = {["default"] = 2.1, ["Fly"] = 32.8, ["Ride"] = 20.88, ["Fly|Ride"] = 47.34, ["Neon"] = 14.44, ["Neon|Fly"] = 101.14, ["Neon|Ride"] = 40.61, ["Neon|Fly|Ride"] = 82.26, ["Mega"] = 196.67, ["Mega|Ride"] = 112.22, ["Mega|Fly|Ride"] = 164.06}},
    ["rbxassetid://12720029414"] = {name = "Wood Pigeon", prices = {["default"] = 105.51, ["Fly"] = 433.13, ["Ride"] = 144.16, ["Neon"] = 18316.2, ["Mega|Ride"] = 1753.5, ["Mega|Fly|Ride"] = 1768.65}},
    ["rbxassetid://136340738568203"] = {name = "Mr Whiskerpips", prices = {["default"] = 5.25, ["Ride"] = 30.19, ["Fly|Ride"] = 72.19, ["Neon"] = 39.37, ["Neon|Ride"] = 71.14, ["Neon|Fly|Ride"] = 131.14, ["Mega"] = 281.91, ["Mega|Ride"] = 295.32, ["Mega|Fly|Ride"] = 373.3}},
    ["rbxassetid://127204329704553"] = {name = "German Shepherd", prices = {["default"] = 90.58, ["Fly"] = 101.13, ["Ride"] = 78.75, ["Fly|Ride"] = 190.46, ["Neon"] = 223.13, ["Neon|Ride"] = 282.19, ["Neon|Fly|Ride"] = 400.68, ["Mega"] = 1998.07, ["Mega|Ride"] = 1147.83, ["Mega|Fly|Ride"] = 1047.78}},
    ["rbxassetid://99868640713300"] = {name = "Puptune", prices = {["default"] = 13.13, ["Ride"] = 53.82, ["Fly|Ride"] = 154.5, ["Neon"] = 91.88, ["Neon|Ride"] = 150.62, ["Neon|Fly|Ride"] = 254.38, ["Mega"] = 717.53, ["Mega|Ride"] = 320.28, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://9993276067"] = {name = "2022 Uplift Butterfly", prices = {["default"] = 97.13, ["Fly"] = 64.55, ["Ride"] = 28.6, ["Fly|Ride"] = 92.53, ["Neon|Ride"] = 135.53, ["Neon|Fly|Ride"] = 211.8, ["Mega|Ride"] = 537.89, ["Mega|Fly|Ride"] = 471.09}},
    ["rbxassetid://136574776317301"] = {name = "Sweetheart Rat", prices = {["default"] = 16.93, ["Ride"] = 57.04, ["Fly|Ride"] = 160.13, ["Neon"] = 70.88, ["Neon|Ride"] = 85.13, ["Neon|Fly|Ride"] = 273.26, ["Mega"] = 430.32, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 534.85}},
    ["rbxassetid://17649489402"] = {name = "Cow Calf", prices = {["default"] = 5.12, ["Ride"] = 18.38, ["Neon"] = 51.19, ["Neon|Fly"] = 115.12, ["Neon|Ride"] = 55.95, ["Neon|Fly|Ride"] = 106.51, ["Mega"] = 227.07, ["Mega|Ride"] = 344.26, ["Mega|Fly|Ride"] = 373.3}},
    ["rbxassetid://77869404304609"] = {name = "Budgie Witch", prices = {["default"] = 2.1, ["Ride"] = 34.43, ["Fly|Ride"] = 65.63, ["Neon"] = 2.1, ["Neon|Fly"] = 29.06, ["Neon|Ride"] = 46.13, ["Mega"] = 11.82, ["Mega|Ride"] = 72.09, ["Mega|Fly|Ride"] = 717.53}},
    ["rbxassetid://111676861947081"] = {name = "The Black Dog", prices = {["default"] = 2.1, ["Ride"] = 210, ["Neon"] = 10.59, ["Neon|Ride"] = 52.5, ["Mega"] = 90.56, ["Mega|Ride"] = 201.17, ["Mega|Fly|Ride"] = 1075.76}},
    ["rbxassetid://13104122472"] = {name = "Borhyaena Gigantica", prices = {["default"] = 2.1, ["Ride"] = 86.08, ["Neon"] = 20.98, ["Neon|Ride"] = 295.32, ["Mega"] = 336, ["Mega|Fly|Ride"] = 392.7}},
    ["rbxassetid://105232492496005"] = {name = "Firefighter Gibbon", prices = {["default"] = 3.89, ["Ride"] = 58.1, ["Neon"] = 16.57, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 90.83, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 287.24}},
    ["rbxassetid://3409443514"] = {name = "Elephant", prices = {["default"] = 599.82, ["Fly"] = 803.59, ["Ride"] = 577.5, ["Fly|Ride"] = 702.19, ["Neon|Ride"] = 1435.04, ["Neon|Fly|Ride"] = 1903.13, ["Mega|Fly|Ride"] = 5878.95}},
    ["rbxassetid://10137833682"] = {name = "Brown-Chested Pheasant", prices = {["default"] = 3.93, ["Fly"] = 57.22, ["Ride"] = 20.97, ["Fly|Ride"] = 71.49, ["Neon"] = 26.14, ["Neon|Ride"] = 81.48, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 219.63, ["Mega|Ride"] = 284.01, ["Mega|Fly|Ride"] = 286.16}},
    ["rbxassetid://12490691849"] = {name = "Gecko", prices = {["default"] = 3.93, ["Fly"] = 70.88, ["Ride"] = 21.83, ["Fly|Ride"] = 70.76, ["Neon"] = 40.69, ["Neon|Fly"] = 315, ["Neon|Ride"] = 79.36, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 267.87, ["Mega|Ride"] = 257.27, ["Mega|Fly|Ride"] = 336}},
    ["rbxassetid://9913459163"] = {name = "Trapdoor Snail", prices = {["default"] = 2.6, ["Ride"] = 16.58, ["Fly|Ride"] = 322.74, ["Neon"] = 61.34, ["Mega"] = 301.22, ["Mega|Ride"] = 317.37, ["Mega|Fly|Ride"] = 457.42}},
    ["rbxassetid://124413732651376"] = {name = "Gumball Caterpillar", prices = {["default"] = 2.1, ["Fly"] = 29.06, ["Ride"] = 24.76, ["Fly|Ride"] = 65.63, ["Neon"] = 7.74, ["Neon|Fly"] = 27.99, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 105, ["Mega"] = 55.8, ["Mega|Ride"] = 93.45, ["Mega|Fly|Ride"] = 191.62}},
    ["rbxassetid://96107383056013"] = {name = "Gummy Guana", prices = {["default"] = 2.1, ["Ride"] = 19.38, ["Neon"] = 2.1, ["Neon|Ride"] = 40.15, ["Mega"] = 17.04, ["Mega|Fly"] = 64.56, ["Mega|Fly|Ride"] = 344.94}},
    ["rbxassetid://3261465951"] = {name = "Blue Egg", prices = {["default"] = 1509.38}},
    ["rbxassetid://11245006051"] = {name = "Therapy Dog", prices = {["default"] = 3.92, ["Ride"] = 43.04, ["Neon"] = 87.94, ["Neon|Ride"] = 78.72, ["Neon|Fly|Ride"] = 214.46, ["Mega"] = 378.68, ["Mega|Ride"] = 288.75, ["Mega|Fly|Ride"] = 727.21}},
    ["rbxassetid://76323474173289"] = {name = "Kelp Crewmate", prices = {["default"] = 2.1, ["Neon"] = 6.56, ["Neon|Ride"] = 64.56, ["Neon|Fly|Ride"] = 53.82, ["Mega"] = 26.25, ["Mega|Ride"] = 85.32, ["Mega|Fly|Ride"] = 356.35}},
    ["rbxassetid://14978701264"] = {name = "Scarecrow Horse", prices = {["default"] = 2.1, ["Fly"] = 41.99, ["Ride"] = 20.45, ["Fly|Ride"] = 328.11, ["Neon"] = 10.5, ["Neon|Fly"] = 42, ["Neon|Ride"] = 45.2, ["Neon|Fly|Ride"] = 194.99, ["Mega"] = 131.25, ["Mega|Ride"] = 122.66, ["Mega|Fly|Ride"] = 204.41}},
    ["rbxassetid://3409443801"] = {name = "Lion", prices = {["default"] = 482.18, ["Ride"] = 525, ["Fly|Ride"] = 551.25, ["Neon|Ride"] = 1207.5, ["Neon|Fly|Ride"] = 1514.62, ["Mega|Fly|Ride"] = 6741.68}},
    ["rbxassetid://13979014954"] = {name = "Fossa", prices = {["default"] = 6.54, ["Fly"] = 196.88, ["Ride"] = 72.08, ["Neon"] = 34.13, ["Neon|Ride"] = 129.1, ["Mega"] = 211.31, ["Mega|Ride"] = 227.07, ["Mega|Fly|Ride"] = 430.32}},
    ["rbxassetid://137886461285917"] = {name = "Angus Cow", prices = {["default"] = 2.1, ["Neon"] = 3.94, ["Neon|Ride"] = 25.59, ["Neon|Fly|Ride"] = 127.99, ["Mega"] = 30.17, ["Mega|Fly"] = 124.69, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 208.36}},
    ["rbxassetid://128343324254978"] = {name = "Blue Cat", prices = {["default"] = 2.1, ["Ride"] = 26.24, ["Neon"] = 2.1, ["Neon|Ride"] = 52.5, ["Mega"] = 19.67, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 313.67}},
    ["rbxassetid://79274485636628"] = {name = "Indian Flying Fox", prices = {["default"] = 7.77, ["Fly"] = 60.38, ["Ride"] = 30.64, ["Fly|Ride"] = 100.01, ["Neon"] = 62.27, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 48.57, ["Neon|Fly|Ride"] = 154.88, ["Mega"] = 276.54, ["Mega|Fly"] = 287.24, ["Mega|Ride"] = 235.23, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://96039704958671"] = {name = "Singularity Pisces", prices = {["default"] = 5.25, ["Neon"] = 86.08, ["Neon|Fly|Ride"] = 855.75, ["Mega"] = 1290.9, ["Mega|Ride"] = 828.33, ["Mega|Fly|Ride"] = 954.85}},
    ["rbxassetid://12489494348"] = {name = "Komodo Dragon", prices = {["default"] = 11.17, ["Fly|Ride"] = 101.14, ["Neon"] = 131.25, ["Mega"] = 307.85, ["Mega|Fly|Ride"] = 922.37}},
    ["rbxassetid://14360919129"] = {name = "Flaming Zebra", prices = {["default"] = 12.84, ["Ride"] = 52.5, ["Fly|Ride"] = 65.63, ["Neon"] = 110.25, ["Neon|Ride"] = 125.94, ["Neon|Fly|Ride"] = 287.24, ["Mega"] = 506.63, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 626.07}},
    ["rbxassetid://108242367048842"] = {name = "Honey Badger", prices = {["default"] = 328.12, ["Ride"] = 341.25, ["Fly|Ride"] = 477.75, ["Neon"] = 1764.23, ["Neon|Ride"] = 1865.34, ["Neon|Fly|Ride"] = 3227.23, ["Mega|Fly|Ride"] = 3543.75}},
    ["rbxassetid://11119262646"] = {name = "Evil Chickatrice", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Fly|Ride"] = 101.14, ["Neon"] = 52.45, ["Neon|Ride"] = 64.56, ["Neon|Fly|Ride"] = 144.16, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 260.34}},
    ["rbxassetid://120631772928905"] = {name = "Subzero Scorpion", prices = {["default"] = 6.57, ["Ride"] = 28.88, ["Fly|Ride"] = 278.54, ["Neon"] = 114.05, ["Neon|Ride"] = 93.6, ["Mega"] = 144.16, ["Mega|Fly|Ride"] = 1219.92}},
    ["rbxassetid://70394243440806"] = {name = "Ghostly Cat", prices = {["default"] = 6.56, ["Ride"] = 32.28, ["Fly|Ride"] = 144.16, ["Neon"] = 24.76, ["Neon|Ride"] = 86.72, ["Neon|Fly|Ride"] = 148.32, ["Mega"] = 215.62, ["Mega|Ride"] = 200.63, ["Mega|Fly|Ride"] = 430.32}},
    ["rbxassetid://108186720416551"] = {name = "Storm Condor", prices = {["default"] = 2.1, ["Ride"] = 29.06, ["Fly|Ride"] = 70.96, ["Neon"] = 6.09, ["Neon|Ride"] = 105, ["Mega"] = 29.06, ["Mega|Fly"] = 101.14, ["Mega|Ride"] = 101.07, ["Mega|Fly|Ride"] = 193.65}},
    ["rbxassetid://11181152874"] = {name = "Mule", prices = {["default"] = 40.69, ["Ride"] = 105, ["Fly|Ride"] = 135.56, ["Neon"] = 215.16, ["Neon|Ride"] = 229.64, ["Neon|Fly|Ride"] = 461.19, ["Mega"] = 1004.76, ["Mega|Ride"] = 899.92, ["Mega|Fly|Ride"] = 948.04}},
    ["rbxassetid://94781392732758"] = {name = "Onza", prices = {["default"] = 2.1, ["Fly"] = 72.09, ["Ride"] = 14.44, ["Fly|Ride"] = 144.16, ["Neon"] = 7.86, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 123.38, ["Mega"] = 68.25, ["Mega|Fly"] = 162.45, ["Mega|Ride"] = 84, ["Mega|Fly|Ride"] = 215.62}},
    ["rbxassetid://102763887893057"] = {name = "Cherub Chipmunk", prices = {["default"] = 2.1, ["Fly"] = 72.09, ["Ride"] = 28.49, ["Fly|Ride"] = 58.1, ["Neon"] = 3.83, ["Neon|Ride"] = 43.04, ["Neon|Fly|Ride"] = 126.95, ["Mega"] = 36.75, ["Mega|Ride"] = 73.43, ["Mega|Fly|Ride"] = 215.16}},
    ["rbxassetid://104845330408668"] = {name = "Icy Porcupine", prices = {["default"] = 2.1, ["Ride"] = 29.06, ["Fly|Ride"] = 262.5, ["Neon"] = 6.56, ["Neon|Fly|Ride"] = 471.19, ["Mega"] = 62.95, ["Mega|Ride"] = 78.41, ["Mega|Fly|Ride"] = 210.16}},
    ["rbxassetid://12597275903"] = {name = "White Sand Dollar", prices = {["default"] = 76.13, ["Ride"] = 50.58, ["Fly|Ride"] = 154.5, ["Neon"] = 364.49, ["Neon|Fly"] = 430.32, ["Neon|Ride"] = 288.75, ["Neon|Fly|Ride"] = 563.73, ["Mega|Fly|Ride"] = 819}},
    ["rbxassetid://9901393350"] = {name = "Irish Water Spaniel", prices = {["default"] = 289.03, ["Ride"] = 311.01, ["Fly|Ride"] = 452.82, ["Neon|Ride"] = 1365, ["Neon|Fly|Ride"] = 1506.05, ["Mega"] = 12908.89, ["Mega|Fly|Ride"] = 5919.26}},
    ["rbxassetid://128640048014369"] = {name = "River Otter", prices = {["default"] = 2.1, ["Ride"] = 123.73, ["Neon"] = 15.42, ["Neon|Ride"] = 133.75, ["Mega"] = 71.7, ["Mega|Ride"] = 152.25, ["Mega|Fly|Ride"] = 324.19}},
    ["rbxassetid://138984599254588"] = {name = "Tree Sasquatch", prices = {["default"] = 2.1, ["Ride"] = 32.94, ["Neon"] = 6.41, ["Neon|Ride"] = 50.93, ["Mega"] = 70.88, ["Mega|Ride"] = 124.5, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://15870220155"] = {name = "Vulture", prices = {["default"] = 3.09, ["Ride"] = 53.82, ["Neon"] = 44.98, ["Mega"] = 286.13}},
    ["rbxassetid://7734902490"] = {name = "Halloween Black Mummy Cat", prices = {["default"] = 2.1, ["Ride"] = 18.24, ["Fly|Ride"] = 58.1, ["Neon"] = 3.93, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 50.35, ["Mega|Ride"] = 61.34, ["Mega|Fly|Ride"] = 126}},
    ["rbxassetid://116677376014234"] = {name = "Sunflower Friend", prices = {["default"] = 2.1, ["Ride"] = 163.53, ["Neon"] = 7.23, ["Mega"] = 26.24, ["Mega|Fly|Ride"] = 989.63}},
    ["rbxassetid://13186022212"] = {name = "Grinmoire", prices = {["default"] = 2.1, ["Fly"] = 57.22, ["Ride"] = 17.05, ["Fly|Ride"] = 76.39, ["Neon"] = 3.29, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 86.08, ["Mega"] = 43.04, ["Mega|Ride"] = 50.58, ["Mega|Fly|Ride"] = 139.28}},
    ["rbxassetid://11119263014"] = {name = "Chickatrice", prices = {["default"] = 2.1, ["Fly"] = 49.64, ["Ride"] = 17.04, ["Fly|Ride"] = 49.88, ["Neon"] = 10.49, ["Neon|Ride"] = 39.22, ["Neon|Fly|Ride"] = 94.5, ["Mega"] = 187.2, ["Mega|Ride"] = 111.22, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://13104110160"] = {name = "Blue Ringed Octopus", prices = {["default"] = 36.74, ["Fly"] = 95.7, ["Ride"] = 55, ["Fly|Ride"] = 105, ["Neon"] = 206.55, ["Neon|Ride"] = 131.25, ["Mega"] = 417.38, ["Mega|Ride"] = 472.5, ["Mega|Fly|Ride"] = 591.67}},
    ["rbxassetid://16088265753"] = {name = "Flaming Fox", prices = {["default"] = 70.59, ["Fly"] = 121.55, ["Ride"] = 78.75, ["Fly|Ride"] = 287.24, ["Neon"] = 353.94, ["Neon|Fly"] = 451.83, ["Neon|Ride"] = 348.55, ["Mega"] = 1690.28, ["Mega|Ride"] = 2869.01, ["Mega|Fly|Ride"] = 3106.47}},
    ["rbxassetid://84105347355723"] = {name = "Gibbon", prices = {["default"] = 2.1, ["Ride"] = 21.53, ["Fly|Ride"] = 131.25, ["Neon"] = 2.1, ["Neon|Ride"] = 36.45, ["Neon|Fly|Ride"] = 228.38, ["Mega"] = 27.57, ["Mega|Ride"] = 74.6, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://9543194411"] = {name = "Swordfish", prices = {["default"] = 2.1, ["Fly"] = 16.74, ["Ride"] = 15.72, ["Fly|Ride"] = 34, ["Neon"] = 2.1, ["Neon|Ride"] = 17.82, ["Neon|Fly|Ride"] = 90.57, ["Mega"] = 36.07, ["Mega|Ride"] = 76.11, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://11706157391"] = {name = "Steppe Lion", prices = {["default"] = 8.52, ["Fly|Ride"] = 1312.5, ["Neon"] = 39.35, ["Neon|Ride"] = 430.32, ["Mega"] = 460.69, ["Mega|Ride"] = 417.37, ["Mega|Fly|Ride"] = 634.6}},
    ["rbxassetid://18119064023"] = {name = "Bald Eagle", prices = {["default"] = 244.18, ["Ride"] = 322.74, ["Fly|Ride"] = 431.82, ["Neon|Ride"] = 1147.83, ["Neon|Fly|Ride"] = 1435.05, ["Mega|Fly|Ride"] = 5163.57}},
    ["rbxassetid://6060991172"] = {name = "Lynx", prices = {["default"] = 32.61, ["Fly"] = 217.88, ["Ride"] = 41.97, ["Fly|Ride"] = 115.5, ["Neon"] = 148.32, ["Neon|Ride"] = 141.8, ["Neon|Fly|Ride"] = 223.13, ["Mega|Ride"] = 772.5, ["Mega|Fly|Ride"] = 761.17}},
    ["rbxassetid://10614198346"] = {name = "Pomeranian", prices = {["default"] = 2.1, ["Ride"] = 16.94, ["Neon"] = 9.19, ["Neon|Ride"] = 50.81, ["Mega"] = 71.29, ["Mega|Ride"] = 108.4, ["Mega|Fly|Ride"] = 206.07}},
    ["rbxassetid://13663102008"] = {name = "Angler Fish", prices = {["default"] = 2.1, ["Fly"] = 212.09, ["Ride"] = 65.63, ["Neon"] = 101.14, ["Mega"] = 283.81}},
    ["rbxassetid://5067925193"] = {name = "Toy Monkey", prices = {["default"] = 24.93, ["Ride"] = 39.37, ["Fly|Ride"] = 48.71, ["Neon"] = 287.24, ["Neon|Ride"] = 138.91, ["Neon|Fly|Ride"] = 206.07, ["Mega"] = 2581.79, ["Mega|Ride"] = 1865.34, ["Mega|Fly|Ride"] = 1230.21}},
    ["rbxassetid://15698960105"] = {name = "Kookaburra", prices = {["default"] = 75.17, ["Fly"] = 106.81, ["Ride"] = 97.92, ["Fly|Ride"] = 117.15, ["Neon"] = 402.33, ["Neon|Ride"] = 469.87, ["Neon|Fly|Ride"] = 433.13, ["Mega"] = 3156.23, ["Mega|Fly|Ride"] = 2124.61}},
    ["rbxassetid://14266900917"] = {name = "Ring-tailed Lemur", prices = {["default"] = 251.71, ["Fly"] = 512.01, ["Ride"] = 322.74, ["Fly|Ride"] = 387.28, ["Neon"] = 2117.07, ["Neon|Ride"] = 1181.25, ["Neon|Fly|Ride"] = 1247.88, ["Mega"] = 5020.5, ["Mega|Fly|Ride"] = 3526.38}},
    ["rbxassetid://10467419131"] = {name = "Leopard Cat", prices = {["default"] = 9.19, ["Ride"] = 42, ["Fly|Ride"] = 108.39, ["Neon"] = 82.57, ["Neon|Ride"] = 96.44, ["Neon|Fly|Ride"] = 193.06, ["Mega"] = 574.47, ["Mega|Ride"] = 472.5, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://6498256485"] = {name = "Crab", prices = {["default"] = 2.1, ["Fly"] = 26.24, ["Ride"] = 17.07, ["Fly|Ride"] = 58.1, ["Neon"] = 2.63, ["Neon|Fly"] = 72.09, ["Neon|Ride"] = 26.13, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 88.23, ["Mega|Ride"] = 90.46, ["Mega|Fly|Ride"] = 235.6}},
    ["rbxassetid://5721843587"] = {name = "Glyptodon", prices = {["default"] = 2.1, ["Fly"] = 29.91, ["Ride"] = 16.49, ["Fly|Ride"] = 62.97, ["Neon"] = 14.44, ["Neon|Ride"] = 39.51, ["Neon|Fly|Ride"] = 105, ["Mega"] = 213.91, ["Mega|Ride"] = 187.2, ["Mega|Fly|Ride"] = 280.49}},
    ["rbxassetid://13979141397"] = {name = "Giant Anteater", prices = {["default"] = 258.57, ["Ride"] = 364.88, ["Fly|Ride"] = 365.98, ["Neon"] = 1230.12, ["Neon|Ride"] = 1290.9, ["Neon|Fly|Ride"] = 1578.12}},
    ["rbxassetid://109730629255705"] = {name = "Ruddy Duck", prices = {["default"] = 2.1, ["Neon"] = 6.57, ["Neon|Fly|Ride"] = 118125, ["Mega"] = 35.44, ["Mega|Ride"] = 139.99}},
    ["rbxassetid://6498259006"] = {name = "Clownfish", prices = {["default"] = 3.87, ["Fly"] = 97.91, ["Ride"] = 16.21, ["Fly|Ride"] = 34.43, ["Neon"] = 11.82, ["Neon|Ride"] = 36.59, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 154.51, ["Mega|Ride"] = 128.03, ["Mega|Fly|Ride"] = 241.65}},
    ["rbxassetid://11758569695"] = {name = "Amami Rabbit", prices = {["default"] = 17.07, ["Ride"] = 86.08, ["Fly|Ride"] = 211.32, ["Neon"] = 91.87, ["Neon|Ride"] = 138.36, ["Neon|Fly|Ride"] = 478.49, ["Mega"] = 430.5, ["Mega|Ride"] = 512.06, ["Mega|Fly|Ride"] = 561.91}},
    ["rbxassetid://11505509482"] = {name = "Ice Wolf", prices = {["default"] = 62.99, ["Fly"] = 101.13, ["Ride"] = 70.93, ["Fly|Ride"] = 86.08, ["Neon|Ride"] = 459.38, ["Neon|Fly|Ride"] = 413.1, ["Mega|Fly|Ride"] = 1419.99}},
    ["rbxassetid://9994480266"] = {name = "Royal Palace Spaniel", prices = {["default"] = 22.09, ["Fly"] = 42, ["Ride"] = 36.91, ["Fly|Ride"] = 62.27, ["Neon"] = 115.11, ["Neon|Ride"] = 99.75, ["Neon|Fly|Ride"] = 154.51, ["Mega"] = 645.45, ["Mega|Ride"] = 493.48, ["Mega|Fly|Ride"] = 572.33}},
    ["rbxassetid://100897154120273"] = {name = "Clumpty", prices = {["default"] = 2.1, ["Ride"] = 54.26, ["Neon"] = 2.1, ["Neon|Ride"] = 29.56, ["Mega"] = 13.13, ["Mega|Ride"] = 111.89, ["Mega|Fly|Ride"] = 368.96}},
    ["rbxassetid://11108831285"] = {name = "Ocelot", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 20.11, ["Neon"] = 2.1, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 66.35, ["Mega"] = 15.73, ["Mega|Ride"] = 53.96, ["Mega|Fly|Ride"] = 116.81}},
    ["rbxassetid://99323773370664"] = {name = "Dire Wolf", prices = {["default"] = 6.48, ["Ride"] = 34.43, ["Fly|Ride"] = 127.97, ["Neon"] = 27.99, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 45.36, ["Neon|Fly|Ride"] = 154.56, ["Mega"] = 170.63, ["Mega|Fly"] = 215.16, ["Mega|Ride"] = 173.24, ["Mega|Fly|Ride"] = 287.24}},
    ["rbxassetid://17649307413"] = {name = "Mini Pig", prices = {["default"] = 1706.24, ["Fly"] = 1758.75, ["Ride"] = 1837.5, ["Fly|Ride"] = 1785, ["Neon"] = 6884.75, ["Neon|Ride"] = 5994.92, ["Neon|Fly|Ride"] = 4987.03, ["Mega|Fly|Ride"] = 12600}},
    ["rbxassetid://12720029753"] = {name = "Border Collie", prices = {["default"] = 628.95, ["Fly"] = 682.5, ["Ride"] = 645.45, ["Fly|Ride"] = 787.5, ["Neon|Fly|Ride"] = 1895.71, ["Mega"] = 17211.86, ["Mega|Fly|Ride"] = 8032.57}},
    ["rbxassetid://4440866760"] = {name = "Pig", prices = {["default"] = 430.25, ["Fly"] = 480.64, ["Ride"] = 378, ["Fly|Ride"] = 499.15, ["Neon"] = 881.61, ["Neon|Fly"] = 1183.33, ["Neon|Ride"] = 748.13, ["Neon|Fly|Ride"] = 874.13, ["Mega|Fly|Ride"] = 2493.75}},
    ["rbxassetid://4506925854"] = {name = "Arctic Fox", prices = {["default"] = 313.68, ["Fly"] = 373.3, ["Ride"] = 341.25, ["Fly|Ride"] = 393.75, ["Neon"] = 907.32, ["Neon|Fly"] = 3074.72, ["Neon|Ride"] = 786.47, ["Neon|Fly|Ride"] = 807.19, ["Mega|Fly|Ride"] = 4087.83}},
    ["rbxassetid://11758575618"] = {name = "Black Moon Bear", prices = {["default"] = 2.1, ["Ride"] = 14.43, ["Fly|Ride"] = 52.5, ["Neon"] = 3.7, ["Neon|Fly"] = 154.5, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 77.26, ["Mega"] = 52.45, ["Mega|Ride"] = 161.38, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://15547272520"] = {name = "Christmas Pudding Pup", prices = {["default"] = 127.32, ["Fly"] = 215.14, ["Ride"] = 187.2, ["Fly|Ride"] = 286.13, ["Neon"] = 623.95, ["Neon|Ride"] = 582.73, ["Neon|Fly|Ride"] = 582.73, ["Mega"] = 3858.69, ["Mega|Ride"] = 2429.04, ["Mega|Fly|Ride"] = 1903.12}},
    ["rbxassetid://78519945248690"] = {name = "Zombie Chick", prices = {["default"] = 2.1, ["Fly"] = 183.75, ["Ride"] = 17.22, ["Neon"] = 3.91, ["Neon|Ride"] = 29.06, ["Mega"] = 67.47, ["Mega|Ride"] = 53.81, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://10357178561"] = {name = "Ibis", prices = {["default"] = 2.1, ["Fly"] = 19.38, ["Ride"] = 16.79, ["Fly|Ride"] = 49.88, ["Neon"] = 3.93, ["Neon|Ride"] = 37.07, ["Neon|Fly|Ride"] = 141.86, ["Mega"] = 159.23, ["Mega|Ride"] = 126.95, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://96759122303055"] = {name = "Clubtail Dragonfly", prices = {["default"] = 2.1, ["Neon"] = 3.93, ["Neon|Ride"] = 77.25, ["Neon|Fly|Ride"] = 112.96, ["Mega"] = 26.25, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://12778628897"] = {name = "Karate Gorilla", prices = {["default"] = 46.82, ["Ride"] = 58.1, ["Fly|Ride"] = 209.89, ["Neon"] = 276.71, ["Neon|Ride"] = 201.17, ["Mega"] = 2151.5, ["Mega|Ride"] = 733.67, ["Mega|Fly|Ride"] = 925.15}},
    ["rbxassetid://13104121371"] = {name = "Poison Dart Frog", prices = {["default"] = 2.1, ["Fly"] = 21.06, ["Ride"] = 19.29, ["Neon"] = 26.25, ["Mega"] = 115.12, ["Mega|Ride"] = 229.45}},
    ["rbxassetid://71881209536633"] = {name = "Humbug", prices = {["default"] = 2.1, ["Ride"] = 17.94, ["Neon"] = 2.1, ["Neon|Fly"] = 40.89, ["Neon|Ride"] = 27.36, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 17.05, ["Mega|Ride"] = 50.58, ["Mega|Fly|Ride"] = 108.4}},
    ["rbxassetid://11109314958"] = {name = "Ghost Wolf", prices = {["default"] = 2.1, ["Fly"] = 32.82, ["Ride"] = 17.07, ["Fly|Ride"] = 44.72, ["Neon"] = 5.25, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 24.76, ["Neon|Fly|Ride"] = 84, ["Mega"] = 44.63, ["Mega|Fly"] = 105, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 144.16}},
    ["rbxassetid://16088267136"] = {name = "Wildfire Hawk", prices = {["default"] = 4.62, ["Fly"] = 31.14, ["Ride"] = 21.19, ["Fly|Ride"] = 69.18, ["Neon"] = 11.82, ["Neon|Ride"] = 47.25, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 196.88, ["Mega|Ride"] = 412.02, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://16898328648"] = {name = "Preppy Capuchin Monkey", prices = {["default"] = 12.07, ["Ride"] = 44.2, ["Fly|Ride"] = 108.39, ["Neon"] = 110.92, ["Mega"] = 461.19, ["Mega|Ride"] = 461.19}},
    ["rbxassetid://15921713413"] = {name = "Thorny Devil", prices = {["default"] = 2.1, ["Ride"] = 23.09, ["Fly|Ride"] = 144.16, ["Neon"] = 185.8, ["Neon|Fly|Ride"] = 691.79, ["Mega"] = 387.28, ["Mega|Ride"] = 458.07}},
    ["rbxassetid://16441364976"] = {name = "Gold Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 25.72, ["Ride"] = 19.36, ["Fly|Ride"] = 72.09, ["Neon"] = 2.1, ["Neon|Ride"] = 32.8, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 37.67, ["Mega|Ride"] = 124.95, ["Mega|Fly|Ride"] = 198.32}},
    ["rbxassetid://8077189117"] = {name = "Puffin", prices = {["default"] = 95.82, ["Fly"] = 264.85, ["Ride"] = 129.1, ["Fly|Ride"] = 217.88, ["Neon"] = 1271.22, ["Neon|Ride"] = 843.4, ["Neon|Fly|Ride"] = 696.94, ["Mega"] = 8605.93, ["Mega|Fly|Ride"] = 2339.37}},
    ["rbxassetid://8663441120"] = {name = "Lunar Tiger", prices = {["default"] = 2.1, ["Fly"] = 15.84, ["Ride"] = 13.71, ["Fly|Ride"] = 32.8, ["Neon"] = 3.47, ["Neon|Fly"] = 25.83, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 58.79, ["Mega"] = 26.19, ["Mega|Fly"] = 144.16, ["Mega|Ride"] = 47.4, ["Mega|Fly|Ride"] = 118.13}},
    ["rbxassetid://17174216294"] = {name = "Skunk", prices = {["default"] = 5.25, ["Ride"] = 45.94, ["Neon"] = 62.27, ["Neon|Ride"] = 108.39, ["Mega"] = 276.76, ["Mega|Ride"] = 312.18, ["Mega|Fly|Ride"] = 1072.53}},
    ["rbxassetid://13981141292"] = {name = "Kiwi", prices = {["default"] = 39.8, ["Ride"] = 89.25, ["Fly|Ride"] = 172.14, ["Neon"] = 244.42, ["Neon|Ride"] = 307.74, ["Neon|Fly|Ride"] = 421.32, ["Mega"] = 921.63, ["Mega|Ride"] = 932.68, ["Mega|Fly|Ride"] = 682.5}},
    ["rbxassetid://3409443617"] = {name = "Meerkat", prices = {["default"] = 188.99, ["Ride"] = 244.12, ["Fly|Ride"] = 328.13, ["Neon"] = 947.75, ["Neon|Ride"] = 699.57, ["Neon|Fly|Ride"] = 900.87, ["Mega|Fly|Ride"] = 2941.1}},
    ["rbxassetid://99042906016947"] = {name = "Seafoam Butterfly", prices = {["default"] = 14.44, ["Neon"] = 68.25, ["Mega"] = 288.75, ["Mega|Ride"] = 341.25, ["Mega|Fly|Ride"] = 1285.53}},
    ["rbxassetid://15504847683"] = {name = "Gingerbread Hare", prices = {["default"] = 6.56, ["Fly"] = 47.25, ["Ride"] = 51.19, ["Fly|Ride"] = 234.53, ["Neon"] = 124.69, ["Neon|Ride"] = 430.32, ["Neon|Fly|Ride"] = 287.24, ["Mega"] = 670.2, ["Mega|Ride"] = 471.85, ["Mega|Fly|Ride"] = 1048.04}},
    ["rbxassetid://15302316802"] = {name = "Peppermint Penguin", prices = {["default"] = 1050, ["Fly"] = 1439.82, ["Ride"] = 1049.99, ["Fly|Ride"] = 1128.75, ["Neon|Ride"] = 3675, ["Neon|Fly|Ride"] = 3213, ["Mega|Fly|Ride"] = 8925}},
    ["rbxassetid://10318106124"] = {name = "Scarlet Butterfly", prices = {["default"] = 7.87, ["Fly"] = 31.48, ["Ride"] = 17.22, ["Fly|Ride"] = 68.18, ["Neon"] = 27.44, ["Neon|Fly"] = 62.27, ["Neon|Ride"] = 46.13, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 264.48, ["Mega|Fly|Ride"] = 435.1}},
    ["rbxassetid://14145989411"] = {name = "Toy Poodle", prices = {["default"] = 3.77, ["Fly"] = 14198.07, ["Ride"] = 45.94, ["Neon"] = 30.19, ["Neon|Ride"] = 79.62, ["Mega"] = 202.35, ["Mega|Fly"] = 525, ["Mega|Ride"] = 430.32, ["Mega|Fly|Ride"] = 464.98}},
    ["rbxassetid://82833859118891"] = {name = "Snowy Mammoth", prices = {["default"] = 2.1, ["Ride"] = 21, ["Fly|Ride"] = 56.39, ["Neon"] = 8.61, ["Neon|Ride"] = 38.12, ["Neon|Fly|Ride"] = 211.76, ["Mega"] = 84.99, ["Mega|Ride"] = 119.42, ["Mega|Fly|Ride"] = 201.17}},
    ["rbxassetid://12917346501"] = {name = "Happy Duckling", prices = {["default"] = 11.81, ["Fly"] = 70.93, ["Ride"] = 32.82, ["Fly|Ride"] = 93.75, ["Neon"] = 60.59, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 75.32, ["Neon|Fly|Ride"] = 170.61, ["Mega"] = 460.43, ["Mega|Ride"] = 364.88, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://7064993901"] = {name = "2021 Uplift Butterfly", prices = {["default"] = 3.92, ["Fly"] = 26.24, ["Ride"] = 16.93, ["Fly|Ride"] = 50.57, ["Neon"] = 27.57, ["Neon|Ride"] = 42.88, ["Neon|Fly|Ride"] = 78.57, ["Mega"] = 160.12, ["Mega|Ride"] = 116.96, ["Mega|Fly|Ride"] = 178.5}},
    ["rbxassetid://10926054144"] = {name = "Slug", prices = {["default"] = 2.63, ["Ride"] = 27.71, ["Neon|Fly"] = 13125, ["Neon|Ride"] = 42, ["Mega"] = 93.19, ["Mega|Ride"] = 129.94, ["Mega|Fly|Ride"] = 292.86}},
    ["rbxassetid://11571113906"] = {name = "Glacier Moth", prices = {["default"] = 144.15, ["Ride"] = 183.38, ["Fly|Ride"] = 304.5, ["Neon"] = 860.61, ["Neon|Fly"] = 691.73, ["Neon|Ride"] = 922.31, ["Neon|Fly|Ride"] = 787.5, ["Mega|Fly|Ride"] = 3320.83}},
    ["rbxassetid://73641371341710"] = {name = "Ice Cube", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 22.32, ["Neon"] = 3.94, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 282.19, ["Mega"] = 64.32, ["Mega|Ride"] = 86.62, ["Mega|Fly|Ride"] = 156.45}},
    ["rbxassetid://13077767764"] = {name = "Eel", prices = {["default"] = 4.17, ["Fly"] = 43.04, ["Ride"] = 39.38, ["Neon|Ride"] = 287.24, ["Mega"] = 107.59, ["Mega|Ride"] = 269.8}},
    ["rbxassetid://134995672989153"] = {name = "Hammerhead Shark", prices = {["default"] = 3.93, ["Neon"] = 13.13, ["Neon|Ride"] = 52.5, ["Mega"] = 98.7, ["Mega|Ride"] = 183.1, ["Mega|Fly|Ride"] = 170.63}},
    ["rbxassetid://15555939727"] = {name = "Snow Monkey", prices = {["default"] = 91.88, ["Fly"] = 196.77, ["Ride"] = 107.59, ["Fly|Ride"] = 281.54, ["Neon"] = 428.14, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 627.83, ["Mega"] = 2151.5, ["Mega|Ride"] = 1683.32, ["Mega|Fly|Ride"] = 1508.07}},
    ["rbxassetid://11758575992"] = {name = "Water Rabbit", prices = {["default"] = 30.18, ["Ride"] = 50.58, ["Fly|Ride"] = 537.89, ["Neon"] = 134.91, ["Neon|Ride"] = 177.56, ["Neon|Fly|Ride"] = 367.5, ["Mega"] = 572.31, ["Mega|Ride"] = 615.68, ["Mega|Fly|Ride"] = 627.17}},
    ["rbxassetid://90987982535884"] = {name = "Great Pyrenees", prices = {["default"] = 12.46, ["Fly"] = 39.38, ["Ride"] = 45.94, ["Fly|Ride"] = 215.16, ["Neon"] = 65.54, ["Neon|Ride"] = 117.76, ["Neon|Fly|Ride"] = 251.74, ["Mega"] = 428.16, ["Mega|Fly"] = 717.53, ["Mega|Ride"] = 308.43, ["Mega|Fly|Ride"] = 471.19}},
    ["rbxassetid://84560154336174"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 16.15, ["Neon"] = 3.94, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 21.53, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 33.15, ["Mega|Ride"] = 64.2, ["Mega|Fly|Ride"] = 275.58}},
    ["rbxassetid://4506847061"] = {name = "Reindeer", prices = {["default"] = 32.79, ["Fly"] = 82.71, ["Ride"] = 85.3, ["Fly|Ride"] = 150.94, ["Neon"] = 220.5, ["Neon|Fly"] = 250.41, ["Neon|Ride"] = 262.48, ["Neon|Fly|Ride"] = 283.39, ["Mega|Ride"] = 763.79, ["Mega|Fly|Ride"] = 784.88}},
    ["rbxassetid://98687388677942"] = {name = "Moonpine", prices = {["default"] = 2.1, ["Ride"] = 21.53, ["Neon"] = 4.85, ["Neon|Fly|Ride"] = 588, ["Mega"] = 34.43, ["Mega|Ride"] = 101.14}},
    ["rbxassetid://11109032702"] = {name = "Green Amazon", prices = {["default"] = 12.55, ["Fly"] = 54.2, ["Ride"] = 30.66, ["Fly|Ride"] = 83.92, ["Neon"] = 86.08, ["Neon|Ride"] = 58.1, ["Neon|Fly|Ride"] = 84.71, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://3743730108"] = {name = "Black Panther", prices = {["default"] = 52.49, ["Ride"] = 86.63, ["Fly|Ride"] = 159.04, ["Neon"] = 307.13, ["Neon|Ride"] = 211.68, ["Neon|Fly|Ride"] = 472.22, ["Mega"] = 1613.62, ["Mega|Fly|Ride"] = 1519.88}},
    ["rbxassetid://3181727398"] = {name = "Chocolate Labrador", prices = {["default"] = 2.1, ["Fly"] = 37.67, ["Ride"] = 14.99, ["Fly|Ride"] = 53.81, ["Neon"] = 2.1, ["Neon|Fly"] = 22.67, ["Neon|Ride"] = 12.7, ["Neon|Fly|Ride"] = 55.95, ["Mega"] = 21.53, ["Mega|Fly"] = 101.14, ["Mega|Ride"] = 41.83, ["Mega|Fly|Ride"] = 91.87}},
    ["rbxassetid://134636987874448"] = {name = "Nebula Snake", prices = {["default"] = 2.63, ["Ride"] = 38.07, ["Fly|Ride"] = 480.56, ["Neon"] = 13.13, ["Neon|Fly"] = 58.1, ["Neon|Ride"] = 57.46, ["Neon|Fly|Ride"] = 144.16, ["Mega"] = 184.49, ["Mega|Fly|Ride"] = 293.98}},
    ["rbxassetid://13104122150"] = {name = "Hippo", prices = {["default"] = 14.44, ["Ride"] = 57.89, ["Fly|Ride"] = 96.73, ["Neon"] = 118.13, ["Neon|Ride"] = 201.17, ["Neon|Fly|Ride"] = 282.65, ["Mega"] = 459.38, ["Mega|Ride"] = 609.81, ["Mega|Fly|Ride"] = 714.31}},
    ["rbxassetid://103821295208934"] = {name = "Black Rhino", prices = {["default"] = 2.1, ["Ride"] = 21, ["Fly|Ride"] = 215.16, ["Neon"] = 2.1, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 77.84, ["Mega"] = 14.7, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 287.24}},
    ["rbxassetid://14782580070"] = {name = "Undead Elk", prices = {["default"] = 2.1, ["Fly"] = 210, ["Ride"] = 25.83, ["Fly|Ride"] = 144.16, ["Neon"] = 36.59, ["Neon|Ride"] = 62.27, ["Neon|Fly|Ride"] = 420, ["Mega"] = 246.39, ["Mega|Fly"] = 787.5, ["Mega|Ride"] = 307.85, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://8566683782"] = {name = "Giant Blue Scarab", prices = {["default"] = 14.16, ["Ride"] = 17.05, ["Fly|Ride"] = 107.63, ["Neon"] = 328.13, ["Neon|Ride"] = 307278.18, ["Neon|Fly|Ride"] = 288.75, ["Mega|Fly|Ride"] = 532.5}},
    ["rbxassetid://14850232913"] = {name = "Cute-A-Cabra", prices = {["default"] = 2.1, ["Ride"] = 42.35, ["Fly|Ride"] = 61.58, ["Neon"] = 19.67, ["Neon|Ride"] = 72.19, ["Mega"] = 211.08, ["Mega|Ride"] = 221.38, ["Mega|Fly|Ride"] = 278.02}},
    ["rbxassetid://15508248825"] = {name = "Eggnog Dog", prices = {["default"] = 7.86, ["Fly"] = 2151.23, ["Ride"] = 61.69, ["Fly|Ride"] = 281.87, ["Neon"] = 62.99, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 395.89, ["Mega"] = 281.44, ["Mega|Ride"] = 273.26, ["Mega|Fly|Ride"] = 523.89}},
    ["rbxassetid://17822797244"] = {name = "Orange Betta Fish", prices = {["default"] = 2.1, ["Ride"] = 70.7, ["Fly|Ride"] = 144.16, ["Neon"] = 6.47, ["Neon|Fly|Ride"] = 92.25, ["Mega"] = 63.49, ["Mega|Ride"] = 144.16, ["Mega|Fly|Ride"] = 228.08}},
    ["rbxassetid://9922274393"] = {name = "Retired Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://103431939950304"] = {name = "Pink Dog", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Neon|Ride"] = 42.31, ["Neon|Fly|Ride"] = 822.08, ["Mega"] = 31.49, ["Mega|Ride"] = 170.65, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://15227882502"] = {name = "Christmas Future Egg", prices = {["default"] = 15.7}},
    ["rbxassetid://12597276740"] = {name = "Red Sand Dollar", prices = {["default"] = 74.82, ["Fly"] = 100.3, ["Ride"] = 153.57, ["Fly|Ride"] = 115.12, ["Neon"] = 222.33, ["Neon|Ride"] = 230.6, ["Neon|Fly|Ride"] = 529.67, ["Mega|Ride"] = 789.6, ["Mega|Fly|Ride"] = 800.37}},
    ["rbxassetid://136447612467002"] = {name = "Glyptodon Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 15.42, ["Mega|Ride"] = 114.48}},
    ["rbxassetid://101033810950061"] = {name = "Sea Slug", prices = {["default"] = 517.13, ["Fly"] = 763.79, ["Ride"] = 586.92, ["Fly|Ride"] = 615.64, ["Neon"] = 4302.97, ["Neon|Ride"] = 2581.79, ["Neon|Fly|Ride"] = 3156.23, ["Mega"] = 17211.86, ["Mega|Fly|Ride"] = 7988.46}},
    ["rbxassetid://14353536658"] = {name = "Birthday Butterfly 2023", prices = {["default"] = 26.25, ["Ride"] = 43.04, ["Fly|Ride"] = 78.72, ["Neon"] = 36.59, ["Mega|Ride"] = 142.01, ["Mega|Fly|Ride"] = 562.42}},
    ["rbxassetid://9938967851"] = {name = "Tan Chow-Chow", prices = {["default"] = 2.1, ["Fly"] = 91.88, ["Ride"] = 16.69, ["Fly|Ride"] = 62.99, ["Neon"] = 17.31, ["Neon|Ride"] = 31.14, ["Neon|Fly|Ride"] = 85.32, ["Mega"] = 86.08, ["Mega|Ride"] = 111.89, ["Mega|Fly|Ride"] = 215.16}},
    ["rbxassetid://14448124117"] = {name = "Chipmunk", prices = {["default"] = 15.25, ["Ride"] = 38.07, ["Fly|Ride"] = 106.32, ["Neon"] = 97.92, ["Neon|Ride"] = 123.37, ["Neon|Fly|Ride"] = 352.86, ["Mega"] = 488.41, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 452.81}},
    ["rbxassetid://13104108894"] = {name = "Lammergeier", prices = {["default"] = 2.63, ["Fly"] = 36.02, ["Ride"] = 39.38, ["Fly|Ride"] = 131.25, ["Neon"] = 144.16, ["Mega"] = 294, ["Mega|Fly|Ride"] = 999.63}},
    ["rbxassetid://14446659851"] = {name = "Raccoon", prices = {["default"] = 6.18, ["Ride"] = 100.3, ["Fly|Ride"] = 287.24, ["Neon"] = 65.62, ["Neon|Fly"] = 28544.78, ["Neon|Ride"] = 177.19, ["Neon|Fly|Ride"] = 551.25, ["Mega"] = 373.3, ["Mega|Ride"] = 363.57, ["Mega|Fly|Ride"] = 465.55}},
    ["rbxassetid://84477079324217"] = {name = "Peachick", prices = {["default"] = 2.1, ["Fly"] = 144.15, ["Ride"] = 22.09, ["Neon"] = 23.63, ["Neon|Fly"] = 287.24, ["Neon|Ride"] = 38.07, ["Neon|Fly|Ride"] = 129.1, ["Mega"] = 215.25, ["Mega|Ride"] = 300.15, ["Mega|Fly|Ride"] = 306.41}},
    ["rbxassetid://9718162456"] = {name = "Donkey", prices = {["default"] = 2.1, ["Fly"] = 24.94, ["Ride"] = 19.06, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 16.15, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 10.35, ["Mega|Fly"] = 66.41, ["Mega|Ride"] = 31.15, ["Mega|Fly|Ride"] = 110.51}},
    ["rbxassetid://93800993117604"] = {name = "Love Bird", prices = {["default"] = 7.86, ["Fly"] = 72.09, ["Ride"] = 25.07, ["Fly|Ride"] = 124.69, ["Neon"] = 45.91, ["Neon|Fly"] = 385.07, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 208.04, ["Mega"] = 208.69, ["Mega|Ride"] = 308.44, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://13665143675"] = {name = "Lion Cub", prices = {["default"] = 339.13, ["Fly"] = 374.37, ["Ride"] = 262.49, ["Fly|Ride"] = 505.61, ["Neon"] = 1480.5, ["Neon|Ride"] = 1247.88, ["Neon|Fly|Ride"] = 1266.03, ["Mega|Fly|Ride"] = 3984.04}},
    ["rbxassetid://13883284001"] = {name = "Ice Cream Hermit Crab", prices = {["default"] = 99.74, ["Ride"] = 101.07, ["Fly|Ride"] = 7888.41, ["Neon"] = 615.64, ["Neon|Ride"] = 551.25, ["Neon|Fly|Ride"] = 746.59, ["Mega"] = 2130.66, ["Mega|Ride"] = 3360, ["Mega|Fly|Ride"] = 1639.87}},
    ["rbxassetid://8938701212"] = {name = "Woodpecker", prices = {["default"] = 2.1, ["Fly"] = 32.82, ["Ride"] = 15.3, ["Fly|Ride"] = 39.37, ["Neon"] = 4.61, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 72.09, ["Mega"] = 86.08, ["Mega|Fly"] = 214.09, ["Mega|Ride"] = 146.05, ["Mega|Fly|Ride"] = 156.71}},
    ["rbxassetid://4800190034"] = {name = "Toucan", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 13.55, ["Fly|Ride"] = 32.82, ["Neon"] = 7.85, ["Neon|Fly"] = 50.58, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 45.39, ["Mega"] = 96.83, ["Mega|Ride"] = 90.55, ["Mega|Fly|Ride"] = 194.08}},
    ["rbxassetid://15886122789"] = {name = "Deathstalker Scorpion", prices = {["default"] = 2.1, ["Ride"] = 17.22, ["Fly|Ride"] = 98.44, ["Neon"] = 36.59, ["Mega"] = 178.59}},
    ["rbxassetid://12139402705"] = {name = "Sheeeeep", prices = {["default"] = 252, ["Ride"] = 282.19, ["Fly|Ride"] = 287.24, ["Neon"] = 1376.95, ["Neon|Ride"] = 1427.53, ["Neon|Fly|Ride"] = 1417.84, ["Mega|Fly|Ride"] = 3819.29}},
    ["rbxassetid://7126720389"] = {name = "Hydra", prices = {["default"] = 2.1, ["Fly"] = 22.14, ["Ride"] = 14.44, ["Fly|Ride"] = 32.82, ["Neon"] = 10.5, ["Neon|Fly"] = 59.07, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 73.16, ["Mega"] = 148.47, ["Mega|Ride"] = 143.01, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://17662289865"] = {name = "Punk Pony", prices = {["default"] = 3.73, ["Fly|Ride"] = 211, ["Neon"] = 17.28, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 461.19, ["Mega"] = 108.94, ["Mega|Ride"] = 118.13}},
    ["rbxassetid://84009422958505"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 144.38, ["Ride"] = 91.88, ["Neon"] = 3.86, ["Neon|Ride"] = 72.09, ["Mega"] = 37.67, ["Mega|Ride"] = 322.85, ["Mega|Fly|Ride"] = 717.53}},
    ["rbxassetid://9473352533"] = {name = "Space Whale", prices = {["default"] = 10.39, ["Fly"] = 36.59, ["Ride"] = 23.63, ["Fly|Ride"] = 54, ["Neon"] = 111.57, ["Neon|Ride"] = 59.06, ["Neon|Fly|Ride"] = 341.25, ["Mega"] = 741.57, ["Mega|Ride"] = 400.09, ["Mega|Fly|Ride"] = 380.63}},
    ["rbxassetid://71528203783155"] = {name = "Pupcake", prices = {["default"] = 56.39, ["Ride"] = 88.2, ["Fly|Ride"] = 211.76, ["Neon"] = 174.86, ["Neon|Ride"] = 215.6, ["Neon|Fly|Ride"] = 280.88, ["Mega"] = 545.99, ["Mega|Ride"] = 419.98, ["Mega|Fly|Ride"] = 577.5}},
    ["rbxassetid://4440867010"] = {name = "Drake", prices = {["default"] = 27.35, ["Fly"] = 91.88, ["Ride"] = 51.17, ["Fly|Ride"] = 139.13, ["Neon"] = 91.87, ["Neon|Fly"] = 290.07, ["Neon|Ride"] = 144.16, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 992.93, ["Mega|Ride"] = 628.25, ["Mega|Fly|Ride"] = 719.25}},
    ["rbxassetid://9708962205"] = {name = "Parakeet", prices = {["default"] = 2.1, ["Fly"] = 17.03, ["Ride"] = 14.44, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 29.06, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 54.88, ["Mega"] = 13.1, ["Mega|Fly"] = 72.09, ["Mega|Ride"] = 34.13, ["Mega|Fly|Ride"] = 110.25}},
    ["rbxassetid://4883302468"] = {name = "Shrew", prices = {["default"] = 194.24, ["Fly"] = 288.18, ["Ride"] = 200.81, ["Fly|Ride"] = 208.71, ["Neon"] = 636.69, ["Neon|Ride"] = 728.44, ["Neon|Fly|Ride"] = 695.63, ["Mega|Fly|Ride"] = 3579}},
    ["rbxassetid://11507151679"] = {name = "Irish Elk", prices = {["default"] = 15.75, ["Fly"] = 210, ["Ride"] = 36.75, ["Fly|Ride"] = 59.07, ["Neon"] = 78.67, ["Neon|Ride"] = 107.63, ["Neon|Fly|Ride"] = 79.62, ["Mega"] = 322.74, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 436.2}},
    ["rbxassetid://17163957321"] = {name = "Blue Jay", prices = {["default"] = 2.1, ["Ride"] = 15.75, ["Fly|Ride"] = 59.07, ["Neon"] = 3.89, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 144.16, ["Mega"] = 53.81, ["Mega|Fly"] = 111.57, ["Mega|Ride"] = 105.44, ["Mega|Fly|Ride"] = 149.63}},
    ["rbxassetid://8705079225"] = {name = "Abyssinian Cat", prices = {["default"] = 2.1, ["Ride"] = 16.01, ["Fly|Ride"] = 53.81, ["Neon"] = 2.1, ["Neon|Ride"] = 26.14, ["Neon|Fly|Ride"] = 64.56, ["Mega"] = 15.74, ["Mega|Fly"] = 121.57, ["Mega|Ride"] = 51.65, ["Mega|Fly|Ride"] = 105.44}},
    ["rbxassetid://17059483392"] = {name = "Velociraptor", prices = {["default"] = 2.1, ["Ride"] = 20.97, ["Fly|Ride"] = 141.91, ["Neon"] = 6.15, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 153.45, ["Mega"] = 170.63, ["Mega|Ride"] = 133.94, ["Mega|Fly|Ride"] = 215.16}},
    ["rbxassetid://16548686870"] = {name = "Hamster", prices = {["default"] = 9.34, ["Fly"] = 23.07, ["Ride"] = 26.25, ["Fly|Ride"] = 63, ["Neon"] = 46.13, ["Neon|Ride"] = 58.1, ["Neon|Fly|Ride"] = 124.69, ["Mega"] = 327.08, ["Mega|Ride"] = 295.32, ["Mega|Fly|Ride"] = 351.75}},
    ["rbxassetid://13883285383"] = {name = "Castle Hermit Crab", prices = {["default"] = 5.25, ["Neon"] = 20.45, ["Neon|Ride"] = 84, ["Mega"] = 183.98, ["Mega|Ride"] = 230.22, ["Mega|Fly|Ride"] = 280.08}},
    ["rbxassetid://82240382561696"] = {name = "Cocoadile", prices = {["default"] = 2.1, ["Ride"] = 65.63, ["Neon"] = 2.63, ["Neon|Ride"] = 36.75, ["Mega"] = 18.27, ["Mega|Fly"] = 102.38, ["Mega|Ride"] = 73.43, ["Mega|Fly|Ride"] = 159.65}},
    ["rbxassetid://74702714943302"] = {name = "Grave Owl", prices = {["default"] = 6.55, ["Ride"] = 20.67, ["Fly|Ride"] = 91.88, ["Neon"] = 31.21, ["Neon|Fly"] = 196.88, ["Neon|Ride"] = 56.44, ["Neon|Fly|Ride"] = 161.38, ["Mega"] = 106.32, ["Mega|Ride"] = 187.2, ["Mega|Fly|Ride"] = 446.44}},
    ["rbxassetid://97556530589327"] = {name = "Bison", prices = {["default"] = 2.1, ["Ride"] = 210, ["Neon"] = 3.94, ["Neon|Ride"] = 31.48, ["Mega"] = 30.64, ["Mega|Fly"] = 47.34, ["Mega|Ride"] = 69.93, ["Mega|Fly|Ride"] = 615.69}},
    ["rbxassetid://11694855214"] = {name = "Shetland Pony Dark Brown", prices = {["default"] = 2.1, ["Fly"] = 23.67, ["Ride"] = 17.07, ["Fly|Ride"] = 131.25, ["Neon"] = 3.93, ["Neon|Ride"] = 19.38, ["Neon|Fly|Ride"] = 60.26, ["Mega"] = 47.34, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://14398823196"] = {name = "Alpaca", prices = {["default"] = 1417.49, ["Fly"] = 1796.5, ["Ride"] = 1470, ["Fly|Ride"] = 1680, ["Neon|Ride"] = 7171.98, ["Neon|Fly|Ride"] = 5249.99, ["Mega|Fly|Ride"] = 16639.56}},
    ["rbxassetid://5721843716"] = {name = "Pterodactyl", prices = {["default"] = 2.1, ["Fly"] = 15.84, ["Ride"] = 16.15, ["Fly|Ride"] = 39.38, ["Neon"] = 16.93, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 32.28, ["Neon|Fly|Ride"] = 178.59, ["Mega"] = 144.16, ["Mega|Fly|Ride"] = 237.76}},
    ["rbxassetid://82057257613990"] = {name = "Unicorn Ducky", prices = {["default"] = 2.1, ["Ride"] = 62.08, ["Fly|Ride"] = 101.14, ["Neon"] = 6.56, ["Neon|Fly|Ride"] = 83.92, ["Mega"] = 64.56, ["Mega|Ride"] = 127.31, ["Mega|Fly|Ride"] = 287.24}},
    ["rbxassetid://4708551366"] = {name = "Frog", prices = {["default"] = 5.18, ["Fly"] = 26.88, ["Ride"] = 21.84, ["Fly|Ride"] = 49.88, ["Neon"] = 63.49, ["Neon|Ride"] = 45.93, ["Neon|Fly|Ride"] = 99.75, ["Mega"] = 287.24, ["Mega|Ride"] = 485.17, ["Mega|Fly|Ride"] = 430.32}},
    ["rbxassetid://4800189682"] = {name = "Starfish", prices = {["default"] = 2.1, ["Fly"] = 16.06, ["Ride"] = 12.93, ["Fly|Ride"] = 32.79, ["Neon"] = 6.47, ["Neon|Fly"] = 34.43, ["Neon|Ride"] = 17.05, ["Neon|Fly|Ride"] = 67.38, ["Mega"] = 61.67, ["Mega|Ride"] = 77.44, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://16736753854"] = {name = "Candy Cane Snail", prices = {["default"] = 106.05, ["Ride"] = 105, ["Fly|Ride"] = 428.16, ["Neon"] = 416.75, ["Neon|Ride"] = 474.42, ["Mega|Fly|Ride"] = 1258.64}},
    ["rbxassetid://10393730410"] = {name = "Orca", prices = {["default"] = 2.1, ["Fly"] = 94.5, ["Ride"] = 15.74, ["Fly|Ride"] = 129.1, ["Neon"] = 7.88, ["Neon|Ride"] = 54.87, ["Mega"] = 59.75, ["Mega|Ride"] = 127.19, ["Mega|Fly|Ride"] = 257.27}},
    ["rbxassetid://111642509798043"] = {name = "Toxic Kaijunior", prices = {["default"] = 2.1, ["Fly"] = 72.7, ["Ride"] = 24.93, ["Fly|Ride"] = 114.58, ["Neon"] = 10.49, ["Neon|Ride"] = 43.04, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 76.13, ["Mega|Ride"] = 129.1, ["Mega|Fly|Ride"] = 430.32}},
    ["rbxassetid://14146181621"] = {name = "Tawny Frogmouth", prices = {["default"] = 2.1, ["Fly"] = 29.06, ["Ride"] = 43.04, ["Fly|Ride"] = 65.63, ["Neon"] = 17.07, ["Neon|Fly"] = 62.27, ["Neon|Ride"] = 86.08, ["Mega"] = 129.1, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 181.13}},
    ["rbxassetid://9474010501"] = {name = "Ribbon Seal", prices = {["default"] = 2.1, ["Ride"] = 14.44, ["Fly|Ride"] = 43.32, ["Neon"] = 3.65, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 30.19, ["Mega|Fly"] = 410.82, ["Mega|Ride"] = 52.49, ["Mega|Fly|Ride"] = 154.88}},
    ["rbxassetid://6776872152"] = {name = "Red Squirrel", prices = {["default"] = 15.74, ["Fly"] = 50.58, ["Ride"] = 18.96, ["Fly|Ride"] = 43.15, ["Neon"] = 98.37, ["Neon|Fly"] = 144.16, ["Neon|Ride"] = 86.08, ["Neon|Fly|Ride"] = 118.13, ["Mega|Ride"] = 410.46, ["Mega|Fly|Ride"] = 405.57}},
    ["rbxassetid://84140820920420"] = {name = "Siamese Cat", prices = {["default"] = 1050, ["Ride"] = 1008, ["Fly|Ride"] = 1076.24, ["Neon"] = 2493.75, ["Neon|Ride"] = 2526.57, ["Neon|Fly|Ride"] = 3068.63, ["Mega"] = 7766.95, ["Mega|Fly|Ride"] = 5775}},
    ["rbxassetid://3181727773"] = {name = "Bunny", prices = {["default"] = 2.1, ["Ride"] = 13.13, ["Fly|Ride"] = 36.75, ["Neon"] = 2.1, ["Neon|Fly"] = 31.48, ["Neon|Ride"] = 23.07, ["Neon|Fly|Ride"] = 70.13, ["Mega"] = 43.31, ["Mega|Fly"] = 154.51, ["Mega|Ride"] = 111.55, ["Mega|Fly|Ride"] = 158.03}},
    ["rbxassetid://17120012859"] = {name = "Praying Mantis", prices = {["default"] = 5.2, ["Fly"] = 144.15, ["Ride"] = 26.25, ["Neon"] = 41.3, ["Neon|Ride"] = 288.75, ["Neon|Fly|Ride"] = 430.32, ["Mega"] = 402.33, ["Mega|Ride"] = 357, ["Mega|Fly|Ride"] = 545.42}},
    ["rbxassetid://4440866528"] = {name = "Turkey", prices = {["default"] = 43.73, ["Fly"] = 95.29, ["Ride"] = 74.6, ["Fly|Ride"] = 137.43, ["Neon"] = 373.3, ["Neon|Ride"] = 353.07, ["Neon|Fly|Ride"] = 468.57, ["Mega"] = 2921.59, ["Mega|Fly|Ride"] = 1517.88}},
    ["rbxassetid://9287841987"] = {name = "Black Springer Spaniel", prices = {["default"] = 49.83, ["Fly"] = 99.47, ["Ride"] = 63, ["Fly|Ride"] = 198.72, ["Neon"] = 144.16, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 572.31, ["Mega"] = 2009.49, ["Mega|Ride"] = 964.95, ["Mega|Fly|Ride"] = 825.78}},
    ["rbxassetid://87613898139280"] = {name = "Ranger Beaver", prices = {["default"] = 11.82, ["Ride"] = 154.48, ["Fly|Ride"] = 68.77, ["Neon"] = 68.8, ["Neon|Ride"] = 75, ["Neon|Fly|Ride"] = 144.16, ["Mega"] = 282.19, ["Mega|Ride"] = 429.24, ["Mega|Fly|Ride"] = 429.74}},
    ["rbxassetid://88389663444803"] = {name = "Mirai Moth", prices = {["default"] = 40.37, ["Ride"] = 650.16, ["Neon"] = 94.67, ["Neon|Ride"] = 353.94, ["Neon|Fly|Ride"] = 359.31, ["Mega"] = 282.68, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://128469688002747"] = {name = "Moonlight Moth", prices = {["default"] = 45.94, ["Neon"] = 262.5, ["Neon|Ride"] = 223.13, ["Neon|Fly|Ride"] = 716.62, ["Mega"] = 1050, ["Mega|Ride"] = 757.32, ["Mega|Fly|Ride"] = 643.13}},
    ["rbxassetid://13936753561"] = {name = "Dylan", prices = {["default"] = 6.56}},
    ["rbxassetid://10606175827"] = {name = "Koi Carp", prices = {["default"] = 5.38, ["Ride"] = 19.69, ["Neon"] = 31.63, ["Neon|Ride"] = 86.08, ["Neon|Fly|Ride"] = 276.14, ["Mega"] = 192.71, ["Mega|Ride"] = 190.32, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://84529929751558"] = {name = "Old King Coal", prices = {["default"] = 2.1, ["Ride"] = 25.83, ["Neon"] = 19.69, ["Mega"] = 144.16}},
    ["rbxassetid://11706110842"] = {name = "Snowball Pet", prices = {["default"] = 28.86, ["Fly"] = 70.93, ["Ride"] = 39.38, ["Fly|Ride"] = 78.75, ["Neon"] = 139.36, ["Neon|Ride"] = 138.73, ["Neon|Fly|Ride"] = 251.74, ["Mega"] = 574.47, ["Mega|Ride"] = 522.38, ["Mega|Fly|Ride"] = 577.5}},
    ["rbxassetid://6404812664"] = {name = "Ladybug", prices = {["default"] = 2.63, ["Fly"] = 17.04, ["Ride"] = 15.89, ["Fly|Ride"] = 40.69, ["Neon"] = 13.47, ["Neon|Fly"] = 34.13, ["Neon|Ride"] = 30.86, ["Neon|Fly|Ride"] = 77.26, ["Mega"] = 360.15, ["Mega|Ride"] = 169.41, ["Mega|Fly|Ride"] = 258.23}},
    ["rbxassetid://95046891836017"] = {name = "Clover Cow", prices = {["default"] = 3.91, ["Ride"] = 21.67, ["Fly|Ride"] = 61.31, ["Neon"] = 21, ["Neon|Fly"] = 129.1, ["Neon|Ride"] = 48.57, ["Neon|Fly|Ride"] = 141.86, ["Mega"] = 118.13, ["Mega|Ride"] = 148.65, ["Mega|Fly|Ride"] = 317.37}},
    ["rbxassetid://123759251940984"] = {name = "Oakee Knight", prices = {["default"] = 2.1, ["Neon"] = 3.94, ["Neon|Ride"] = 58.1, ["Mega"] = 32.82}},
    ["rbxassetid://9287842106"] = {name = "Brown Springer Spaniel", prices = {["default"] = 51.91, ["Ride"] = 99.15, ["Fly|Ride"] = 102.69, ["Neon"] = 193.65, ["Neon|Ride"] = 212.09, ["Neon|Fly|Ride"] = 275.63, ["Mega|Ride"] = 719.74, ["Mega|Fly|Ride"] = 800.37}},
    ["rbxassetid://83890934284839"] = {name = "Zeopod", prices = {["default"] = 2.1, ["Fly"] = 118.58, ["Ride"] = 18.9, ["Fly|Ride"] = 84.48, ["Neon"] = 12.5, ["Neon|Ride"] = 19.38, ["Mega"] = 66.71, ["Mega|Fly|Ride"] = 615.69}},
    ["rbxassetid://107096792267421"] = {name = "General Sheepdog", prices = {["default"] = 6.56, ["Ride"] = 131.25, ["Neon"] = 44.51, ["Neon|Ride"] = 132.57, ["Neon|Fly|Ride"] = 321.66, ["Mega"] = 267.23, ["Mega|Ride"] = 426.46, ["Mega|Fly|Ride"] = 387.28}},
    ["rbxassetid://5721844511"] = {name = "Woolly Mammoth", prices = {["default"] = 2.1, ["Ride"] = 14.63, ["Fly|Ride"] = 58.23, ["Neon"] = 17.05, ["Neon|Fly"] = 27.99, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 53.82, ["Mega"] = 92.53, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 191.49}},
    ["rbxassetid://8143039445"] = {name = "Summer Walrus", prices = {["default"] = 6.57, ["Fly"] = 43.82, ["Ride"] = 23.39, ["Fly|Ride"] = 65.63, ["Neon"] = 32.82, ["Neon|Ride"] = 423.94, ["Neon|Fly|Ride"] = 230.61, ["Mega"] = 157.5, ["Mega|Ride"] = 230.61, ["Mega|Fly|Ride"] = 359.31}},
    ["rbxassetid://136696735147963"] = {name = "Chilling Spider", prices = {["default"] = 2.1, ["Ride"] = 42, ["Neon"] = 13.13, ["Neon|Ride"] = 107.59, ["Neon|Fly|Ride"] = 451.5, ["Mega"] = 141.48, ["Mega|Ride"] = 123.38}},
    ["rbxassetid://133768672320906"] = {name = "Catte", prices = {["default"] = 23.61, ["Ride"] = 39.38, ["Fly|Ride"] = 273.26, ["Neon"] = 129.1, ["Neon|Ride"] = 307.82, ["Mega"] = 731.51, ["Mega|Ride"] = 754.04, ["Mega|Fly|Ride"] = 745.59}},
    ["rbxassetid://12139319231"] = {name = "Feesh", prices = {["default"] = 19.69, ["Fly"] = 76.13, ["Ride"] = 91.88, ["Neon"] = 106.96, ["Neon|Ride"] = 144.16, ["Mega"] = 1004.76, ["Mega|Ride"] = 430.32}},
    ["rbxassetid://13685039170"] = {name = "Lobster", prices = {["default"] = 6.45, ["Neon"] = 65.62, ["Neon|Ride"] = 187.2, ["Mega"] = 408.19, ["Mega|Ride"] = 1538.06, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://87668315398037"] = {name = "Mecha R4BBIT", prices = {["default"] = 22.29, ["Ride"] = 106.51, ["Fly|Ride"] = 131.24, ["Neon"] = 91.88, ["Neon|Ride"] = 860.61, ["Mega"] = 639.9, ["Mega|Ride"] = 748.13, ["Mega|Fly|Ride"] = 724.5}},
    ["rbxassetid://120262676323297"] = {name = "Kelp Hunter", prices = {["default"] = 3.76, ["Ride"] = 127.42, ["Neon"] = 24.76, ["Neon|Fly|Ride"] = 92.25, ["Mega"] = 525, ["Mega|Fly|Ride"] = 574.47}},
    ["rbxassetid://12403864254"] = {name = "Gorilla", prices = {["default"] = 2.1, ["Ride"] = 17.03, ["Fly|Ride"] = 42, ["Neon"] = 3.93, ["Neon|Ride"] = 22.94, ["Neon|Fly|Ride"] = 109.54, ["Mega"] = 40.68, ["Mega|Ride"] = 62.28, ["Mega|Fly|Ride"] = 197.95}},
    ["rbxassetid://124908510040897"] = {name = "Mistletroll", prices = {["default"] = 2.1, ["Fly"] = 46.2, ["Ride"] = 27.99, ["Fly|Ride"] = 65.54, ["Neon"] = 6.56, ["Neon|Ride"] = 26.24, ["Neon|Fly|Ride"] = 307.85, ["Mega"] = 91.87, ["Mega|Ride"] = 107.59, ["Mega|Fly|Ride"] = 202.12}},
    ["rbxassetid://11189235896"] = {name = "Persian Cat", prices = {["default"] = 2.1, ["Fly"] = 19.36, ["Ride"] = 21.32, ["Fly|Ride"] = 45.94, ["Neon"] = 3.93, ["Neon|Fly"] = 25.83, ["Neon|Ride"] = 25.83, ["Neon|Fly|Ride"] = 92.25, ["Mega"] = 38.06, ["Mega|Ride"] = 80.72, ["Mega|Fly|Ride"] = 136.49}},
    ["rbxassetid://14457148635"] = {name = "Magma Snail", prices = {["default"] = 2.1, ["Ride"] = 27.96, ["Fly|Ride"] = 118.13, ["Neon"] = 11.82, ["Neon|Ride"] = 43.31, ["Neon|Fly|Ride"] = 267.87, ["Mega"] = 242.82, ["Mega|Ride"] = 150.94, ["Mega|Fly|Ride"] = 295.51}},
    ["rbxassetid://11694853423"] = {name = "Shetland Pony White", prices = {["default"] = 2.1, ["Ride"] = 22.24, ["Fly|Ride"] = 57.75, ["Neon"] = 36.75, ["Neon|Fly"] = 86.08, ["Neon|Ride"] = 117.73, ["Neon|Fly|Ride"] = 144.16, ["Mega"] = 461.19, ["Mega|Ride"] = 430.32, ["Mega|Fly|Ride"] = 947.75}},
    ["rbxassetid://4621220568"] = {name = "Rat", prices = {["default"] = 3.29, ["Fly"] = 65.63, ["Ride"] = 19.38, ["Fly|Ride"] = 99.75, ["Neon"] = 17.07, ["Neon|Ride"] = 22.68, ["Neon|Fly|Ride"] = 85.32, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 289.68}},
    ["rbxassetid://8938702150"] = {name = "Pine Marten", prices = {["default"] = 2.1, ["Fly"] = 33.71, ["Ride"] = 18.46, ["Fly|Ride"] = 61.34, ["Neon"] = 7.88, ["Neon|Ride"] = 69.86, ["Neon|Fly|Ride"] = 161.43, ["Mega"] = 166.69, ["Mega|Ride"] = 187.2, ["Mega|Fly|Ride"] = 422}},
    ["rbxassetid://120359009390464"] = {name = "Turtle Doves", prices = {["default"] = 3.93, ["Ride"] = 43.04, ["Neon"] = 14.21, ["Neon|Fly"] = 36.91, ["Neon|Ride"] = 73.5, ["Mega"] = 101.07, ["Mega|Fly"] = 339.94, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://71032455578324"] = {name = "Chihuahua", prices = {["default"] = 4.32, ["Ride"] = 27.99, ["Fly|Ride"] = 525, ["Neon"] = 56.44, ["Neon|Ride"] = 138.36, ["Neon|Fly|Ride"] = 369.48, ["Mega"] = 261.19, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 556.9}},
    ["rbxassetid://11505487641"] = {name = "Ram", prices = {["default"] = 48.29, ["Fly"] = 107.59, ["Ride"] = 103.26, ["Fly|Ride"] = 131.25, ["Neon"] = 223.13, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 321.66, ["Mega"] = 1538.06, ["Mega|Ride"] = 905.63, ["Mega|Fly|Ride"] = 878.07}},
    ["rbxassetid://117821626163847"] = {name = "Chanekeh", prices = {["default"] = 2.1, ["Ride"] = 32.8, ["Fly|Ride"] = 107.59, ["Neon"] = 2.1, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 24.94, ["Mega|Fly"] = 81.77, ["Mega|Ride"] = 45.4, ["Mega|Fly|Ride"] = 139.13}},
    ["rbxassetid://14266737982"] = {name = "Cassowary", prices = {["default"] = 17.07, ["Mega"] = 640.5, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://13693650831"] = {name = "Leopard Shark", prices = {["default"] = 51.19, ["Ride"] = 71.48, ["Fly|Ride"] = 170.63, ["Neon"] = 252.27, ["Neon|Fly"] = 1479.19, ["Neon|Ride"] = 230.6, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 1206.99, ["Mega|Ride"] = 860.61, ["Mega|Fly|Ride"] = 1103.72}},
    ["rbxassetid://100909868233186"] = {name = "Kappakid", prices = {["default"] = 3.66, ["Fly"] = 190.32, ["Ride"] = 27.44, ["Fly|Ride"] = 144.16, ["Neon"] = 65.63, ["Neon|Ride"] = 64.32, ["Neon|Fly|Ride"] = 320.59, ["Mega"] = 170.65, ["Mega|Ride"] = 201.17, ["Mega|Fly|Ride"] = 249.59}},
    ["rbxassetid://127061844219486"] = {name = "Patchy Bear", prices = {["default"] = 2.1, ["Fly"] = 157.5, ["Ride"] = 16.44, ["Neon"] = 3.66, ["Neon|Ride"] = 24.34, ["Neon|Fly|Ride"] = 144.16, ["Mega"] = 20.98, ["Mega|Ride"] = 57.28, ["Mega|Fly|Ride"] = 138.36}},
    ["rbxassetid://6998402749"] = {name = "Merhorse", prices = {["default"] = 2.1, ["Fly"] = 2766.38, ["Ride"] = 21, ["Fly|Ride"] = 42, ["Neon"] = 9.19, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 87.94, ["Mega"] = 187.2, ["Mega|Fly"] = 191.49, ["Mega|Ride"] = 144.16, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://3181727196"] = {name = "Beaver", prices = {["default"] = 2.1, ["Fly"] = 17.3, ["Ride"] = 13.12, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 92.25, ["Neon|Ride"] = 19.38, ["Neon|Fly|Ride"] = 50.16, ["Mega"] = 22.73, ["Mega|Ride"] = 31.49}},
    ["rbxassetid://10377935981"] = {name = "Badger", prices = {["default"] = 2.1, ["Fly"] = 64.32, ["Ride"] = 22.71, ["Fly|Ride"] = 91.32, ["Neon"] = 3.51, ["Neon|Ride"] = 19.11, ["Neon|Fly|Ride"] = 129.1, ["Mega"] = 36.01, ["Mega|Fly"] = 115.12, ["Mega|Ride"] = 44.48, ["Mega|Fly|Ride"] = 128.63}},
    ["rbxassetid://118143096743818"] = {name = "Granny Wolf", prices = {["default"] = 2.1, ["Ride"] = 41.51, ["Neon"] = 2.1, ["Neon|Ride"] = 149.04, ["Mega"] = 15.74, ["Mega|Ride"] = 36.59, ["Mega|Fly|Ride"] = 169.99}},
    ["rbxassetid://18819382634"] = {name = "Singularity Beetle", prices = {["default"] = 6.81, ["Ride"] = 157.5, ["Neon"] = 26.25, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 645.45, ["Mega"] = 154.51, ["Mega|Ride"] = 144.16, ["Mega|Fly|Ride"] = 785.54}},
    ["rbxassetid://13664716167"] = {name = "Ostrich", prices = {["default"] = 9.21, ["Fly"] = 39.38, ["Ride"] = 29.99, ["Fly|Ride"] = 215.16, ["Neon"] = 76.13, ["Neon|Ride"] = 100.32, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 346.5, ["Mega|Ride"] = 387.28, ["Mega|Fly|Ride"] = 717.53}},
    ["rbxassetid://3710822879"] = {name = "Penguin", prices = {["default"] = 7.88, ["Fly"] = 18.41, ["Ride"] = 17.2, ["Fly|Ride"] = 48.64, ["Neon"] = 42, ["Neon|Ride"] = 32.81, ["Neon|Fly|Ride"] = 103.69, ["Mega"] = 541.9, ["Mega|Fly"] = 307.85, ["Mega|Ride"] = 461.19, ["Mega|Fly|Ride"] = 325.01}},
    ["rbxassetid://12778628745"] = {name = "Chef Gorilla", prices = {["default"] = 88.97, ["Ride"] = 141.86, ["Fly|Ride"] = 287.24, ["Neon"] = 456.75, ["Neon|Ride"] = 510.99, ["Mega"] = 1909.69, ["Mega|Ride"] = 2043.92, ["Mega|Fly|Ride"] = 1753.47}},
    ["rbxassetid://138841259551372"] = {name = "Vermilion Butterfly", prices = {["Ride"] = 131.25, ["Fly|Ride"] = 151.02, ["Neon"] = 393.75, ["Mega"] = 456.1, ["Mega|Fly"] = 660.53, ["Mega|Ride"] = 562.42}},
    ["rbxassetid://3181727125"] = {name = "Snow Puma", prices = {["default"] = 2.1, ["Fly"] = 16.72, ["Ride"] = 14.44, ["Fly|Ride"] = 39.38, ["Neon"] = 2.6, ["Neon|Fly"] = 20.99, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 53.82, ["Mega"] = 23.67, ["Mega|Ride"] = 94.5, ["Mega|Fly|Ride"] = 515.17}},
    ["rbxassetid://3181728160"] = {name = "Shiba Inu", prices = {["default"] = 2.1, ["Fly"] = 21.53, ["Ride"] = 14.18, ["Fly|Ride"] = 32.82, ["Neon"] = 2.6, ["Neon|Fly"] = 24.76, ["Neon|Ride"] = 17.03, ["Neon|Fly|Ride"] = 39.9, ["Mega"] = 34.43, ["Mega|Fly"] = 144.16, ["Mega|Ride"] = 39.37, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://3261465893"] = {name = "Blue Dog", prices = {["default"] = 409.5, ["Fly"] = 617.49, ["Ride"] = 447.57, ["Fly|Ride"] = 623.95, ["Neon|Fly|Ride"] = 2100, ["Mega|Fly|Ride"] = 7028.9}},
    ["rbxassetid://15504846154"] = {name = "Eggnog Hare", prices = {["default"] = 5.25, ["Ride"] = 77.44, ["Fly|Ride"] = 262.5, ["Neon"] = 30.19, ["Neon|Ride"] = 105, ["Mega"] = 274.33, ["Mega|Ride"] = 381.36, ["Mega|Fly|Ride"] = 1290.9}},
    ["rbxassetid://4708551244"] = {name = "Dingo", prices = {["default"] = 2.1, ["Ride"] = 15.57, ["Fly|Ride"] = 28.88, ["Neon"] = 3.41, ["Neon|Fly"] = 129.1, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 37.07, ["Mega"] = 32.28, ["Mega|Fly"] = 129.1, ["Mega|Ride"] = 74.82, ["Mega|Fly|Ride"] = 107.92}},
    ["rbxassetid://140434791311540"] = {name = "French Bulldog", prices = {["default"] = 68.23, ["Ride"] = 104.99, ["Fly|Ride"] = 239.91, ["Neon"] = 230.22, ["Neon|Ride"] = 330.73, ["Neon|Fly|Ride"] = 858.45, ["Mega"] = 824.35, ["Mega|Ride"] = 867.16, ["Mega|Fly|Ride"] = 972.48}},
    ["rbxassetid://5067924710"] = {name = "Monkey", prices = {["default"] = 2.1, ["Ride"] = 15.74, ["Fly|Ride"] = 45.94, ["Neon"] = 7.87, ["Neon|Fly"] = 70.86, ["Neon|Ride"] = 26.14, ["Neon|Fly|Ride"] = 79.62, ["Mega"] = 102.64, ["Mega|Ride"] = 144.16, ["Mega|Fly|Ride"] = 195.57}},
    ["rbxassetid://73677246948616"] = {name = "Black Tiger", prices = {["default"] = 2.1, ["Ride"] = 21.92, ["Fly|Ride"] = 153.57, ["Neon"] = 2.1, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 15.74, ["Mega|Fly"] = 85.32, ["Mega|Ride"] = 53.76, ["Mega|Fly|Ride"] = 144.24}},
    ["rbxassetid://17662893972"] = {name = "Pretty Pony", prices = {["default"] = 45.94, ["Ride"] = 75.43, ["Fly|Ride"] = 430.32, ["Neon"] = 154.5, ["Neon|Ride"] = 246.72, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 789.6, ["Mega|Ride"] = 627.38, ["Mega|Fly|Ride"] = 643.13}},
    ["rbxassetid://16722908853"] = {name = "Dotted Eggy", prices = {["default"] = 2.1, ["Ride"] = 49.5, ["Neon"] = 3.93, ["Neon|Ride"] = 144.16, ["Neon|Fly|Ride"] = 129.1, ["Mega"] = 48.38, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://3409443896"] = {name = "Wild Boar", prices = {["default"] = 39.37, ["Fly"] = 107.59, ["Ride"] = 65.63, ["Fly|Ride"] = 141.81, ["Neon"] = 228.38, ["Neon|Ride"] = 262.5}},
    ["rbxassetid://12432807176"] = {name = "Possum", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Neon"] = 29.3, ["Neon|Ride"] = 144.16, ["Mega"] = 192.11, ["Mega|Ride"] = 182.26, ["Mega|Fly|Ride"] = 369}},
    ["rbxassetid://94550121082603"] = {name = "Lionfish", prices = {["default"] = 2.1, ["Ride"] = 19.67, ["Neon"] = 10.47, ["Neon|Ride"] = 121.96, ["Neon|Fly|Ride"] = 406.88, ["Mega"] = 98.44, ["Mega|Ride"] = 210, ["Mega|Fly|Ride"] = 562.59}},
    ["rbxassetid://15096097714"] = {name = "Evil Rock", prices = {["default"] = 25.72, ["Ride"] = 154.48, ["Fly|Ride"] = 322.74, ["Neon|Ride"] = 107.59, ["Mega|Ride"] = 2521.32}},
    ["rbxassetid://117664495619345"] = {name = "Fire Foal", prices = {["default"] = 2.1, ["Fly"] = 100.25, ["Ride"] = 18.1, ["Fly|Ride"] = 141.88, ["Neon"] = 3.94, ["Neon|Ride"] = 30.7, ["Neon|Fly|Ride"] = 97.13, ["Mega"] = 32.82, ["Mega|Ride"] = 70.88, ["Mega|Fly|Ride"] = 215.16}},
    ["rbxassetid://8938701683"] = {name = "Red Cardinal", prices = {["default"] = 2.1, ["Fly"] = 19.38, ["Ride"] = 21.51, ["Fly|Ride"] = 76.44, ["Neon"] = 11.82, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 430.32, ["Mega"] = 304.4, ["Mega|Fly|Ride"] = 420.63}},
    ["rbxassetid://12489700965"] = {name = "Tarsier", prices = {["default"] = 7.83, ["Ride"] = 25.57, ["Fly|Ride"] = 123.36, ["Neon"] = 32.82, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 287.24, ["Mega"] = 280.02, ["Mega|Ride"] = 373.3, ["Mega|Fly|Ride"] = 318.94}},
    ["rbxassetid://11765322595"] = {name = "Gingerbread Reindeer", prices = {["default"] = 6.56, ["Fly"] = 58.1, ["Ride"] = 21.53, ["Fly|Ride"] = 61.45, ["Neon"] = 38.46, ["Neon|Fly"] = 86.63, ["Neon|Ride"] = 72.09, ["Neon|Fly|Ride"] = 72.19, ["Mega"] = 276.72, ["Mega|Ride"] = 308.76, ["Mega|Fly|Ride"] = 309.74}},
    ["rbxassetid://16382424275"] = {name = "Nautilus", prices = {["default"] = 32.73, ["Fly"] = 45.94, ["Ride"] = 35.44, ["Fly|Ride"] = 45.94, ["Neon"] = 71.91, ["Neon|Ride"] = 77.25, ["Neon|Fly|Ride"] = 73.5, ["Mega"] = 574.47, ["Mega|Ride"] = 359.31, ["Mega|Fly|Ride"] = 366.14}},
    ["rbxassetid://93997399823425"] = {name = "Chocolate Dutch Guinea Pig", prices = {["default"] = 49.88, ["Ride"] = 107.59, ["Fly|Ride"] = 145.69, ["Neon"] = 248.82, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 400.32, ["Mega"] = 1307.46, ["Mega|Ride"] = 1208.23, ["Mega|Fly|Ride"] = 1132.69}},
    ["rbxassetid://75866760046580"] = {name = "Skelebat", prices = {["default"] = 3.94, ["Ride"] = 41.74, ["Fly|Ride"] = 72.19, ["Neon"] = 10.77, ["Neon|Ride"] = 61.82, ["Neon|Fly|Ride"] = 305.54, ["Mega"] = 77.32, ["Mega|Ride"] = 154.51, ["Mega|Fly|Ride"] = 280.23}},
    ["rbxassetid://111661922676557"] = {name = "Momma Moose", prices = {["default"] = 3.89, ["Ride"] = 23.98, ["Fly|Ride"] = 65.62, ["Neon"] = 20.45, ["Neon|Ride"] = 62.27, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 122.21, ["Mega|Fly"] = 287.24, ["Mega|Ride"] = 214.09, ["Mega|Fly|Ride"] = 301.22}},
    ["rbxassetid://17059860310"] = {name = "Elasmosaurus", prices = {["default"] = 11.82, ["Fly"] = 71.34, ["Ride"] = 40.69, ["Fly|Ride"] = 1435.05, ["Neon"] = 52.5, ["Neon|Ride"] = 97.92, ["Neon|Fly|Ride"] = 633.66, ["Mega|Fly|Ride"] = 485.17}},
    ["rbxassetid://10306934599"] = {name = "Camel", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 13.99, ["Fly|Ride"] = 101.14, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 13.13, ["Neon|Fly|Ride"] = 41.22, ["Mega"] = 10.21, ["Mega|Fly"] = 65.63, ["Mega|Ride"] = 43.29, ["Mega|Fly|Ride"] = 101.48}},
    ["rbxassetid://13104107016"] = {name = "Puffer Fish", prices = {["default"] = 77.36, ["Ride"] = 138.34, ["Fly|Ride"] = 197.86, ["Neon"] = 229.78, ["Neon|Fly"] = 2438.71, ["Neon|Ride"] = 144.16, ["Neon|Fly|Ride"] = 488.41, ["Mega"] = 3227.23, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 893.95}},
    ["rbxassetid://17183022910"] = {name = "Mole", prices = {["default"] = 2.1, ["Fly|Ride"] = 108.94, ["Neon"] = 3.94, ["Neon|Ride"] = 50.82, ["Mega"] = 32.82, ["Mega|Ride"] = 142.01, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://5721844051"] = {name = "Stegosaurus", prices = {["default"] = 2.1, ["Ride"] = 17.05, ["Fly|Ride"] = 132.29, ["Neon"] = 14.27, ["Neon|Ride"] = 61.66, ["Neon|Fly|Ride"] = 123.59, ["Mega"] = 157.5, ["Mega|Ride"] = 418.52, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://114921997566126"] = {name = "S'mores Raccoon", prices = {["default"] = 64.31, ["Ride"] = 144.54, ["Fly|Ride"] = 212.62, ["Neon"] = 248.1, ["Neon|Ride"] = 234.94, ["Neon|Fly|Ride"] = 314.99, ["Mega"] = 1199.08, ["Mega|Ride"] = 1262.93, ["Mega|Fly|Ride"] = 1372.66}},
    ["rbxassetid://93038040448121"] = {name = "Nurse Shark", prices = {["default"] = 2.1, ["Ride"] = 36.75, ["Neon"] = 6.02, ["Neon|Ride"] = 24.76, ["Mega"] = 45.93, ["Mega|Ride"] = 154.51, ["Mega|Fly|Ride"] = 317.37}},
    ["rbxassetid://13936750528"] = {name = "River", prices = {["default"] = 6.12}},
    ["rbxassetid://103142927308458"] = {name = "Black-Footed Ferret", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 43.04, ["Fly|Ride"] = 276.71, ["Neon"] = 3.94, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 321.57, ["Mega"] = 50.51, ["Mega|Fly"] = 126.95, ["Mega|Ride"] = 103.69, ["Mega|Fly|Ride"] = 258.18}},
    ["rbxassetid://3199974219"] = {name = "Pet Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13803784751"] = {name = "Happy Clam", prices = {["default"] = 136.17, ["Ride"] = 144.16, ["Fly|Ride"] = 287.24, ["Neon"] = 523.69, ["Neon|Ride"] = 502.39, ["Neon|Fly|Ride"] = 723.19, ["Mega"] = 2392.46, ["Mega|Ride"] = 2581.79, ["Mega|Fly|Ride"] = 2195.81}},
    ["rbxassetid://13665210525"] = {name = "Warthog", prices = {["default"] = 2.63, ["Ride"] = 58.1, ["Neon"] = 111.14, ["Neon|Ride"] = 123.37, ["Mega"] = 131.25, ["Mega|Ride"] = 365.54, ["Mega|Fly|Ride"] = 385.1}},
    ["rbxassetid://18515939072"] = {name = "Black Marlin", prices = {["default"] = 2.1, ["Fly"] = 72.09, ["Ride"] = 19.69, ["Neon"] = 5.24, ["Neon|Ride"] = 27.96, ["Neon|Fly|Ride"] = 287.24, ["Mega"] = 45.42, ["Mega|Ride"] = 99.8, ["Mega|Fly|Ride"] = 187.2}},
    ["rbxassetid://16075008092"] = {name = "Fanghorn Tortoise", prices = {["default"] = 3.89, ["Ride"] = 24.44, ["Neon"] = 52.5, ["Neon|Ride"] = 97.92, ["Mega"] = 359.31, ["Mega|Ride"] = 689.48, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://8566684181"] = {name = "Giant Black Scarab", prices = {["default"] = 7.55, ["Fly"] = 103.49, ["Ride"] = 20.51, ["Neon"] = 93.13, ["Neon|Ride"] = 101.14, ["Neon|Fly|Ride"] = 129.1, ["Mega"] = 388.5, ["Mega|Ride"] = 290.07, ["Mega|Fly|Ride"] = 430.32}},
    ["rbxassetid://118691035196137"] = {name = "Shiver Wolf", prices = {["default"] = 13.13, ["Ride"] = 43.32, ["Fly|Ride"] = 287.24, ["Neon"] = 105, ["Neon|Ride"] = 169.32, ["Neon|Fly|Ride"] = 283.5, ["Mega"] = 339.94, ["Mega|Ride"] = 435.54, ["Mega|Fly|Ride"] = 474.42}},
    ["rbxassetid://3743735223"] = {name = "Brown Bear", prices = {["default"] = 131.14, ["Fly"] = 341.25, ["Ride"] = 177.17, ["Fly|Ride"] = 259.88, ["Neon"] = 575.87, ["Neon|Fly"] = 488.41, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 532.5, ["Mega|Fly|Ride"] = 1968.75}},
    ["rbxassetid://3934251801"] = {name = "Sloth", prices = {["default"] = 3.92, ["Fly"] = 15.75, ["Ride"] = 14.74, ["Fly|Ride"] = 30.3, ["Neon"] = 28.85, ["Neon|Fly"] = 98.44, ["Neon|Ride"] = 35.43, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 717.53, ["Mega|Ride"] = 304.44, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://12139338880"] = {name = "Frogspawn", prices = {["default"] = 2.63, ["Ride"] = 20.37, ["Fly|Ride"] = 144.16, ["Neon"] = 16.94, ["Neon|Ride"] = 41.52, ["Neon|Fly|Ride"] = 215.16, ["Mega"] = 256.3, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 353.38}},
    ["rbxassetid://8070926551"] = {name = "Snow Leopard", prices = {["default"] = 8.11, ["Fly"] = 230.55, ["Ride"] = 77.25, ["Neon"] = 78.75, ["Neon|Ride"] = 51.65, ["Mega"] = 277.55, ["Mega|Ride"] = 509.25, ["Mega|Fly|Ride"] = 739.05}},
    ["rbxassetid://76712147705770"] = {name = "Tuxedo Cat", prices = {["default"] = 38.78, ["Fly"] = 131.25, ["Ride"] = 59.07, ["Fly|Ride"] = 103.28, ["Neon"] = 215.83, ["Neon|Fly"] = 430.32, ["Neon|Ride"] = 360.02, ["Neon|Fly|Ride"] = 215.16, ["Mega"] = 932.68, ["Mega|Ride"] = 846.28, ["Mega|Fly|Ride"] = 825.57}},
    ["rbxassetid://15685468962"] = {name = "Tasmanian Devil", prices = {["default"] = 10.5, ["Neon"] = 138.76, ["Neon|Ride"] = 574.47, ["Mega"] = 1050, ["Mega|Ride"] = 1496.25, ["Mega|Fly|Ride"] = 612.29}},
    ["rbxassetid://123288277753363"] = {name = "Tri-horned Treehopper", prices = {["default"] = 280.88, ["Ride"] = 315, ["Fly|Ride"] = 262.5, ["Neon"] = 1181.25, ["Neon|Fly|Ride"] = 1359.75, ["Mega"] = 5450.79, ["Mega|Fly|Ride"] = 5375.78}},
    ["rbxassetid://6060987821"] = {name = "Yeti", prices = {["default"] = 26.25, ["Fly"] = 144.15, ["Ride"] = 31.14, ["Fly|Ride"] = 61.69, ["Neon"] = 107.59, ["Neon|Ride"] = 105.89, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 615.69, ["Mega|Ride"] = 574.47, ["Mega|Fly|Ride"] = 682.5}},
    ["rbxassetid://9549841158"] = {name = "Zebra", prices = {["default"] = 2.1, ["Fly"] = 27.03, ["Ride"] = 15.73, ["Fly|Ride"] = 35.11, ["Neon"] = 2.1, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 20.1, ["Neon|Fly|Ride"] = 50.58, ["Mega"] = 15.68, ["Mega|Ride"] = 42, ["Mega|Fly|Ride"] = 108.94}},
    ["rbxassetid://13883282884"] = {name = "Hermit Crab", prices = {["default"] = 5.25, ["Ride"] = 45.85, ["Neon"] = 18.38, ["Neon|Ride"] = 69.96, ["Mega"] = 237.76, ["Mega|Ride"] = 191.75, ["Mega|Fly|Ride"] = 366.85}},
    ["rbxassetid://92626539723202"] = {name = "Sea Angel", prices = {["default"] = 3.94, ["Fly"] = 49.5, ["Ride"] = 36.75, ["Fly|Ride"] = 116.82, ["Neon"] = 13.48, ["Neon|Ride"] = 68.25, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 97.13, ["Mega|Fly"] = 574.47, ["Mega|Ride"] = 129.1, ["Mega|Fly|Ride"] = 403.43}},
    ["rbxassetid://15848329383"] = {name = "Jellyfish", prices = {["default"] = 499.65, ["Ride"] = 559.39, ["Neon|Ride"] = 1979.38, ["Neon|Fly|Ride"] = 1837.5, ["Mega|Fly|Ride"] = 4812.64}},
    ["rbxassetid://5721843846"] = {name = "Sabertooth", prices = {["default"] = 2.1, ["Fly"] = 70.88, ["Ride"] = 15.74, ["Fly|Ride"] = 36.45, ["Neon"] = 15.63, ["Neon|Ride"] = 34.1, ["Neon|Fly|Ride"] = 70.88, ["Mega"] = 243.13, ["Mega|Fly|Ride"] = 317.37}},
    ["rbxassetid://9475753090"] = {name = "Albatross", prices = {["default"] = 3.92, ["Fly"] = 21.53, ["Ride"] = 21, ["Fly|Ride"] = 57.66, ["Neon"] = 43.04, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 122.66, ["Mega"] = 287.24, ["Mega|Fly"] = 291.38, ["Mega|Ride"] = 307.85, ["Mega|Fly|Ride"] = 764.87}},
    ["rbxassetid://96894173636082"] = {name = "Clementine Owl", prices = {["default"] = 3.26, ["Fly"] = 28.6, ["Ride"] = 30.19, ["Fly|Ride"] = 68.31, ["Neon"] = 15.1, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 34.43, ["Neon|Fly|Ride"] = 131.19, ["Mega"] = 113.28, ["Mega|Ride"] = 127.03, ["Mega|Fly|Ride"] = 307.85}},
    ["rbxassetid://10318105683"] = {name = "Orange Butterfly", prices = {["default"] = 38.32, ["Fly"] = 91.08, ["Ride"] = 59.07, ["Fly|Ride"] = 86.08, ["Neon"] = 215.16, ["Neon|Fly|Ride"] = 330.27, ["Mega|Ride"] = 845.25, ["Mega|Fly|Ride"] = 509.92}},
    ["rbxassetid://15937689999"] = {name = "Rattlesnake", prices = {["default"] = 2.1, ["Ride"] = 34.43, ["Fly|Ride"] = 57.75, ["Neon"] = 7.86, ["Neon|Ride"] = 58.1, ["Neon|Fly|Ride"] = 210, ["Mega"] = 86.08, ["Mega|Ride"] = 142.01, ["Mega|Fly|Ride"] = 615.69}},
    ["rbxassetid://10971808447"] = {name = "Evil Basilisk", prices = {["default"] = 3.56, ["Fly"] = 52.48, ["Ride"] = 20.74, ["Fly|Ride"] = 144.16, ["Neon"] = 33.78, ["Neon|Ride"] = 170.63, ["Mega"] = 717.53, ["Mega|Ride"] = 387.28, ["Mega|Fly|Ride"] = 574.47}},
    ["rbxassetid://99104623628550"] = {name = "Snorgle", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 22.31, ["Fly|Ride"] = 72.09, ["Neon"] = 3.15, ["Neon|Ride"] = 31.48, ["Neon|Fly|Ride"] = 99.75, ["Mega"] = 124.89, ["Mega|Ride"] = 82.74, ["Mega|Fly|Ride"] = 334.69}},
    ["rbxassetid://136705425555561"] = {name = "Emperor Shrimp", prices = {["default"] = 6.56, ["Neon"] = 42, ["Mega"] = 202.26, ["Mega|Ride"] = 244.21}},
    ["rbxassetid://14398819258"] = {name = "Longhorn Cow", prices = {["default"] = 8.81, ["Ride"] = 105.46, ["Neon"] = 244.21, ["Mega"] = 264.07, ["Mega|Ride"] = 317.37, ["Mega|Fly|Ride"] = 481.94}},
    ["rbxassetid://4708551284"] = {name = "Koala", prices = {["default"] = 11.42, ["Fly"] = 42.24, ["Ride"] = 22.23, ["Fly|Ride"] = 52.5, ["Neon"] = 55.91, ["Neon|Fly"] = 69.19, ["Neon|Ride"] = 45.45, ["Neon|Fly|Ride"] = 123.42, ["Mega"] = 615.69, ["Mega|Ride"] = 311.05, ["Mega|Fly|Ride"] = 561.49}},
    ["rbxassetid://4115249264"] = {name = "Zombie Buffalo", prices = {["default"] = 204.78, ["Fly"] = 287.2, ["Ride"] = 245.44, ["Fly|Ride"] = 249.38, ["Neon"] = 1246.88, ["Neon|Ride"] = 3570, ["Neon|Fly|Ride"] = 850.07, ["Mega|Fly|Ride"] = 4053.4}},
    ["rbxassetid://8939633862"] = {name = "Salamander", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 15.72, ["Fly|Ride"] = 55.26, ["Neon"] = 36.75, ["Neon|Ride"] = 34.1, ["Neon|Fly|Ride"] = 177.85, ["Mega"] = 154.51, ["Mega|Ride"] = 284.95, ["Mega|Fly|Ride"] = 185.07}},
    ["rbxassetid://7734902431"] = {name = "Halloween White Mummy Cat", prices = {["default"] = 2.1, ["Fly"] = 86.07, ["Fly|Ride"] = 144.16, ["Neon"] = 11.82, ["Neon|Ride"] = 38.59, ["Neon|Fly|Ride"] = 113.29, ["Mega"] = 131.25, ["Mega|Ride"] = 138.36, ["Mega|Fly|Ride"] = 410.82}},
    ["rbxassetid://115869632070663"] = {name = "Snowball Pug", prices = {["default"] = 19.48, ["Ride"] = 103.4, ["Fly|Ride"] = 202.13, ["Neon"] = 76.13, ["Neon|Ride"] = 148.03, ["Neon|Fly|Ride"] = 282.17, ["Mega"] = 330.75, ["Mega|Ride"] = 333.38, ["Mega|Fly|Ride"] = 465.93}},
    ["rbxassetid://8077189379"] = {name = "Husky", prices = {["default"] = 42.94, ["Fly"] = 26.25, ["Ride"] = 65.62, ["Fly|Ride"] = 91.39, ["Neon"] = 322.74, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 422.14, ["Mega|Ride"] = 1521.91, ["Mega|Fly|Ride"] = 945}},
    ["rbxassetid://98003529163435"] = {name = "Maine Coon", prices = {["default"] = 8.33, ["Fly"] = 64.3, ["Ride"] = 55.01, ["Fly|Ride"] = 132.33, ["Neon"] = 44.63, ["Neon|Ride"] = 67.87, ["Neon|Fly|Ride"] = 182.2, ["Mega"] = 246.75, ["Mega|Ride"] = 177.18, ["Mega|Fly|Ride"] = 351.75}},
    ["rbxassetid://12488273089"] = {name = "Yellow-lipped Sea Krait", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 15.59, ["Fly|Ride"] = 59.06, ["Neon"] = 15.74, ["Neon|Ride"] = 86.63, ["Mega"] = 273.26}},
    ["rbxassetid://96760582519875"] = {name = "Cozy Mistletroll", prices = {["default"] = 4.81, ["Ride"] = 38.1, ["Fly|Ride"] = 430.32, ["Neon"] = 17.03, ["Neon|Ride"] = 85.24, ["Neon|Fly|Ride"] = 136.49, ["Mega"] = 127.03, ["Mega|Fly"] = 286.16, ["Mega|Ride"] = 144.16, ["Mega|Fly|Ride"] = 259.88}},
    ["rbxassetid://85229142142232"] = {name = "Bunny Swirl", prices = {["default"] = 65.54, ["Fly"] = 107.59, ["Ride"] = 105, ["Fly|Ride"] = 216.57, ["Neon"] = 164.07, ["Neon|Ride"] = 186.38, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 650.37, ["Mega|Ride"] = 538.13, ["Mega|Fly|Ride"] = 555.19}},
    ["rbxassetid://121192022038625"] = {name = "Stygian Owl", prices = {["default"] = 2.1, ["Neon"] = 3.94, ["Neon|Fly"] = 107.59, ["Neon|Ride"] = 91.87, ["Neon|Fly|Ride"] = 150.94, ["Mega"] = 39.31, ["Mega|Ride"] = 103.72, ["Mega|Fly|Ride"] = 304.44}},
    ["rbxassetid://83732262844708"] = {name = "Pain au Chat", prices = {["default"] = 4.09, ["Ride"] = 214.09, ["Neon"] = 42, ["Neon|Ride"] = 717.53, ["Mega"] = 257.25, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://12792506715"] = {name = "Goose", prices = {["default"] = 1410.92, ["Fly"] = 1865.34, ["Ride"] = 1356.99, ["Fly|Ride"] = 1378.13, ["Neon"] = 4397.05, ["Neon|Ride"] = 3150, ["Neon|Fly|Ride"] = 3764.25, ["Mega|Fly|Ride"] = 12908.89}},
    ["rbxassetid://12779257292"] = {name = "Pudding Cat", prices = {["default"] = 8.45, ["Ride"] = 39.38, ["Fly|Ride"] = 89.31, ["Neon"] = 77.25, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 156.45, ["Mega"] = 271.04, ["Mega|Ride"] = 172.2, ["Mega|Fly|Ride"] = 483.03}},
    ["rbxassetid://83376259738301"] = {name = "Mrs. Whiskerpips", prices = {["default"] = 2.1, ["Ride"] = 23.63, ["Fly|Ride"] = 53.82, ["Neon"] = 13.63, ["Neon|Fly"] = 40.89, ["Neon|Ride"] = 34.73, ["Neon|Fly|Ride"] = 87.94, ["Mega"] = 72.3, ["Mega|Fly"] = 83.92, ["Mega|Ride"] = 85.33, ["Mega|Fly|Ride"] = 156.1}},
    ["rbxassetid://110894046614323"] = {name = "Partridge", prices = {["default"] = 5.24, ["Ride"] = 26.25, ["Neon"] = 123.37, ["Neon|Ride"] = 287.24, ["Mega"] = 271.1}},
    ["rbxassetid://114034119324343"] = {name = "Muskrat", prices = {["default"] = 2.1, ["Ride"] = 17.22, ["Fly|Ride"] = 430.32, ["Neon"] = 2.1, ["Neon|Ride"] = 37.67, ["Neon|Fly|Ride"] = 144.16, ["Mega"] = 11.65, ["Mega|Ride"] = 50.58, ["Mega|Fly|Ride"] = 99.75}},
    ["rbxassetid://15547904644"] = {name = "Harp Seal", prices = {["default"] = 73.5, ["Ride"] = 118.13, ["Fly|Ride"] = 369, ["Neon"] = 313.69, ["Neon|Ride"] = 346.82, ["Neon|Fly|Ride"] = 459.38, ["Mega"] = 1049.99, ["Mega|Ride"] = 994.34, ["Mega|Fly|Ride"] = 1048.69}},
    ["rbxassetid://14978702254"] = {name = "Scarecrow Cat", prices = {["default"] = 2.1, ["Ride"] = 21.18, ["Fly|Ride"] = 131.24, ["Neon"] = 22.98, ["Neon|Ride"] = 43.04, ["Neon|Fly|Ride"] = 129.1, ["Mega"] = 192.67, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 406.88}},
    ["rbxassetid://95871612352029"] = {name = "Cold Cube", prices = {["default"] = 2.1, ["Ride"] = 24.93, ["Neon"] = 9.19, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 112.88, ["Mega|Ride"] = 154.51, ["Mega|Fly|Ride"] = 563.73}},
    ["rbxassetid://114456035353449"] = {name = "Bauble Buddies", prices = {["default"] = 19.69, ["Fly"] = 58.1, ["Ride"] = 24.94, ["Fly|Ride"] = 138.36, ["Neon"] = 69.57, ["Neon|Fly"] = 215.16, ["Neon|Ride"] = 129.1, ["Neon|Fly|Ride"] = 187.2, ["Mega"] = 262.5, ["Mega|Ride"] = 320.52, ["Mega|Fly|Ride"] = 413.44}},
    ["rbxassetid://15383967605"] = {name = "Gingerbread Mouse", prices = {["default"] = 3.87, ["Fly"] = 169.31, ["Ride"] = 26.24, ["Fly|Ride"] = 90.8, ["Neon"] = 15.74, ["Neon|Ride"] = 75.32, ["Neon|Fly|Ride"] = 115.12, ["Mega"] = 187.2, ["Mega|Ride"] = 149.89, ["Mega|Fly|Ride"] = 291.54}},
    ["rbxassetid://11767069383"] = {name = "Woolly Rhino", prices = {["default"] = 30.18, ["Neon"] = 262.5, ["Neon|Ride"] = 287.24, ["Mega"] = 1076.87, ["Mega|Ride"] = 845.4, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://95133623103638"] = {name = "Samoyed", prices = {["default"] = 3.87, ["Ride"] = 57.75, ["Fly|Ride"] = 196.86, ["Neon"] = 17.07, ["Neon|Ride"] = 82.57, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 89.25, ["Mega|Ride"] = 127.16, ["Mega|Fly|Ride"] = 246.67}},
    ["rbxassetid://8071236757"] = {name = "St Bernard", prices = {["default"] = 3.93, ["Fly"] = 65.63, ["Ride"] = 18.38, ["Fly|Ride"] = 45.94, ["Neon"] = 49.49, ["Neon|Ride"] = 40.22, ["Neon|Fly|Ride"] = 111.89, ["Mega"] = 276.99, ["Mega|Ride"] = 351.78, ["Mega|Fly|Ride"] = 356.09}},
    ["rbxassetid://14276930615"] = {name = "Alley Cat", prices = {["default"] = 142.73, ["Fly"] = 273.26, ["Ride"] = 186.86, ["Fly|Ride"] = 288.75, ["Neon"] = 661.76, ["Neon|Ride"] = 789.6, ["Neon|Fly|Ride"] = 761.24, ["Mega|Ride"] = 2331.15, ["Mega|Fly|Ride"] = 2257.5}},
    ["rbxassetid://6498256417"] = {name = "Dolphin", prices = {["default"] = 2.1, ["Fly"] = 25.38, ["Ride"] = 14.96, ["Fly|Ride"] = 48.57, ["Neon"] = 6.56, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 26.99, ["Neon|Fly|Ride"] = 79.03, ["Mega"] = 96.36, ["Mega|Ride"] = 287.24, ["Mega|Fly|Ride"] = 332.53}},
    ["rbxassetid://7734900468"] = {name = "Halloween White Skeleton Dog", prices = {["default"] = 3.92, ["Fly"] = 24.9, ["Ride"] = 18.19, ["Fly|Ride"] = 53.04, ["Neon"] = 22.32, ["Neon|Ride"] = 30.81, ["Neon|Fly|Ride"] = 162.45, ["Mega"] = 244.21, ["Mega|Ride"] = 187.2, ["Mega|Fly|Ride"] = 278.25}},
    ["rbxassetid://9982202041"] = {name = "Poodle", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 13.13, ["Fly|Ride"] = 52.49, ["Neon"] = 2.1, ["Neon|Ride"] = 16.77, ["Neon|Fly|Ride"] = 43.31, ["Mega"] = 11.79, ["Mega|Ride"] = 26.25, ["Mega|Fly|Ride"] = 57.75}},
    ["rbxassetid://73671766703168"] = {name = "Pilot Gull", prices = {["default"] = 2.1, ["Fly"] = 38.56, ["Ride"] = 20.11, ["Neon"] = 2.1, ["Neon|Ride"] = 43.04, ["Neon|Fly|Ride"] = 77.26, ["Mega"] = 13.53, ["Mega|Ride"] = 38.75, ["Mega|Fly|Ride"] = 108.4}},
    ["rbxassetid://14146127209"] = {name = "Indian Leopard", prices = {["default"] = 2.1, ["Fly"] = 134.89, ["Ride"] = 27.99, ["Neon"] = 10.5, ["Neon|Ride"] = 37.67, ["Neon|Fly|Ride"] = 508.47, ["Mega"] = 209.78, ["Mega|Ride"] = 237.76}},
    ["rbxassetid://113558592714438"] = {name = "Seabed Creeper", prices = {["default"] = 76.13, ["Ride"] = 315, ["Neon"] = 408.19, ["Neon|Ride"] = 735, ["Neon|Fly|Ride"] = 630, ["Mega"] = 774.38, ["Mega|Ride"] = 577.5}},
    ["rbxassetid://4281674713"] = {name = "Bee", prices = {["default"] = 2.1, ["Fly"] = 15.06, ["Ride"] = 15.85, ["Fly|Ride"] = 36.74, ["Neon"] = 10.44, ["Neon|Fly"] = 27.54, ["Neon|Ride"] = 21.53, ["Neon|Fly|Ride"] = 48.38, ["Mega"] = 107.2, ["Mega|Fly"] = 215.16, ["Mega|Ride"] = 107.63, ["Mega|Fly|Ride"] = 171.29}},
    ["rbxassetid://5862774392"] = {name = "Bat", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 17.3, ["Fly|Ride"] = 43.32, ["Neon"] = 7.39, ["Neon|Ride"] = 26.12, ["Neon|Fly|Ride"] = 81.38, ["Mega"] = 108.94, ["Mega|Fly"] = 150.62, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 202.83}},
    ["rbxassetid://18223359092"] = {name = "Birthday Butterfly 2024", prices = {["default"] = 3.94, ["Fly"] = 129.94, ["Ride"] = 22.32, ["Fly|Ride"] = 78.75, ["Neon"] = 10.48, ["Neon|Ride"] = 43.04, ["Neon|Fly|Ride"] = 140.44, ["Mega"] = 78.33, ["Mega|Fly"] = 212.63, ["Mega|Ride"] = 93.32, ["Mega|Fly|Ride"] = 217.67}},
    ["rbxassetid://17822765706"] = {name = "Pink Betta Fish", prices = {["default"] = 7.87, ["Fly"] = 52.5, ["Ride"] = 24.35, ["Neon"] = 31.49, ["Neon|Ride"] = 92.08, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 280.23, ["Mega|Fly"] = 242.82, ["Mega|Ride"] = 238.14}},
    ["rbxassetid://14146174264"] = {name = "Rock Pigeon", prices = {["default"] = 6.48, ["Neon"] = 28.88, ["Mega"] = 761.25, ["Mega|Ride"] = 348.08, ["Mega|Fly|Ride"] = 1290.9}},
    ["rbxassetid://11758575946"] = {name = "Water Moon Bear", prices = {["default"] = 2.1, ["Fly"] = 62.27, ["Ride"] = 17, ["Fly|Ride"] = 61.68, ["Neon"] = 39.38, ["Neon|Fly"] = 196.65, ["Neon|Ride"] = 35.43, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 200.63, ["Mega|Ride"] = 156.18, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://6498256132"] = {name = "Seahorse", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 14.97, ["Fly|Ride"] = 52.5, ["Neon"] = 9.19, ["Neon|Fly"] = 64.56, ["Neon|Ride"] = 33.12, ["Neon|Fly|Ride"] = 105, ["Mega"] = 344.26, ["Mega|Ride"] = 158.81, ["Mega|Fly|Ride"] = 224.44}},
    ["rbxassetid://13664973582"] = {name = "Many Mackerel", prices = {["default"] = 212.63, ["Fly"] = 393.75, ["Ride"] = 249.36, ["Fly|Ride"] = 390.13, ["Neon|Ride"] = 1388.79, ["Neon|Fly|Ride"] = 1504.98, ["Mega|Fly|Ride"] = 3661.88}},
    ["rbxassetid://114806716799554"] = {name = "Ringmaster Gibbon", prices = {["default"] = 2.63, ["Fly|Ride"] = 107.59, ["Neon"] = 15.74, ["Neon|Ride"] = 58.1, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 85.32, ["Mega|Ride"] = 307.85, ["Mega|Fly|Ride"] = 359.31}},
    ["rbxassetid://14360917588"] = {name = "Magma Moose", prices = {["default"] = 2.1, ["Fly"] = 29.06, ["Ride"] = 17.14, ["Fly|Ride"] = 61.66, ["Neon"] = 17.22, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 282.38, ["Mega"] = 139.86, ["Mega|Ride"] = 159.23, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://18957942216"] = {name = "Starhopper", prices = {["default"] = 2.63, ["Fly|Ride"] = 144.16, ["Neon"] = 28.61, ["Neon|Fly|Ride"] = 620.43, ["Mega"] = 157.07, ["Mega|Fly"] = 183.75, ["Mega|Ride"] = 330.27, ["Mega|Fly|Ride"] = 849.85}},
    ["rbxassetid://3181727071"] = {name = "Puma", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 15.75, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 27.33, ["Neon|Ride"] = 15.61, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 20.45, ["Mega|Fly"] = 84, ["Mega|Ride"] = 27.57, ["Mega|Fly|Ride"] = 101.06}},
    ["rbxassetid://4841039508"] = {name = "Rock", prices = {["default"] = 2.1, ["Fly"] = 44.6, ["Ride"] = 17.3, ["Fly|Ride"] = 91.62, ["Neon"] = 8.99, ["Neon|Ride"] = 32.8, ["Neon|Fly|Ride"] = 94.95, ["Mega"] = 138.57, ["Mega|Ride"] = 139.42, ["Mega|Fly|Ride"] = 219.17}},
    ["rbxassetid://94235745630523"] = {name = "Rainbow Trout", prices = {["default"] = 5.25, ["Neon"] = 7.88, ["Neon|Ride"] = 287.24, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 60.72, ["Mega|Ride"] = 183.58, ["Mega|Fly|Ride"] = 1394.17}},
    ["rbxassetid://4440867249"] = {name = "Llama", prices = {["default"] = 64.31, ["Fly"] = 92.16, ["Ride"] = 92.24, ["Fly|Ride"] = 183.81, ["Neon"] = 330.75, ["Neon|Ride"] = 538.41, ["Neon|Fly|Ride"] = 597.77, ["Mega|Ride"] = 3587.61, ["Mega|Fly|Ride"] = 1706.25}},
    ["rbxassetid://11571113805"] = {name = "Bloodhound", prices = {["default"] = 3.65, ["Fly"] = 78.75, ["Ride"] = 31.14, ["Neon"] = 20.98, ["Neon|Ride"] = 61.61, ["Neon|Fly|Ride"] = 172.14, ["Mega"] = 124.92, ["Mega|Ride"] = 150.94, ["Mega|Fly|Ride"] = 456.75}},
    ["rbxassetid://78423968285099"] = {name = "Wren", prices = {["default"] = 2.1, ["Neon"] = 6.14, ["Neon|Fly|Ride"] = 517.69, ["Mega"] = 32.82, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 85.32, ["Mega|Fly|Ride"] = 381.94}},
    ["rbxassetid://110871792705214"] = {name = "Burger Bear", prices = {["default"] = 52.48, ["Fly"] = 144.15, ["Ride"] = 98.85, ["Fly|Ride"] = 219.47, ["Neon"] = 194.24, ["Neon|Ride"] = 258.2, ["Neon|Fly|Ride"] = 343.88, ["Mega"] = 734.2, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 745.76}},
    ["rbxassetid://3181727637"] = {name = "Fennec Fox", prices = {["default"] = 2.1, ["Fly"] = 19.19, ["Ride"] = 12.71, ["Fly|Ride"] = 55.31, ["Neon"] = 2.1, ["Neon|Fly"] = 23.04, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 43.04, ["Mega"] = 13.1, ["Mega|Ride"] = 32.28, ["Mega|Fly|Ride"] = 92.93}},
    ["rbxassetid://115530716039589"] = {name = "Milk Choccybunny", prices = {["default"] = 2.1, ["Ride"] = 43.04, ["Neon"] = 2.1, ["Neon|Ride"] = 38.9, ["Mega"] = 19.69, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 78.75}},
    ["rbxassetid://83001092186817"] = {name = "White Choccybunny", prices = {["default"] = 2.1, ["Ride"] = 41.82, ["Neon"] = 5.25, ["Neon|Ride"] = 72.09, ["Neon|Fly|Ride"] = 154.51, ["Mega"] = 52.45, ["Mega|Ride"] = 110.25, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://103795616446776"] = {name = "Waffle Wyrm", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 46.27, ["Fly|Ride"] = 84.71, ["Neon"] = 7.88, ["Neon|Fly"] = 62.42, ["Neon|Ride"] = 56.39, ["Neon|Fly|Ride"] = 149.62, ["Mega"] = 91.87, ["Mega|Fly"] = 154.88, ["Mega|Ride"] = 96.83, ["Mega|Fly|Ride"] = 229.32}},
    ["rbxassetid://9982358951"] = {name = "Orangutan", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 15.79, ["Fly|Ride"] = 32.07, ["Neon"] = 2.1, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 14.42, ["Mega|Ride"] = 30.19, ["Mega|Fly|Ride"] = 143.07}},
    ["rbxassetid://129021417712364"] = {name = "Kage Crow", prices = {["default"] = 13.13, ["Ride"] = 105, ["Fly|Ride"] = 328.13, ["Neon|Fly"] = 154.5, ["Neon|Ride"] = 110.76, ["Mega"] = 428.16, ["Mega|Ride"] = 461.19, ["Mega|Fly|Ride"] = 557.25}},
    ["rbxassetid://4849941238"] = {name = "Hedgehog", prices = {["default"] = 2415, ["Ride"] = 2493.75, ["Fly|Ride"] = 2493.75, ["Neon|Ride"] = 10757.41, ["Neon|Fly|Ride"] = 10750.97}},
    ["rbxassetid://4800190144"] = {name = "Ginger Cat", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 17.03, ["Fly|Ride"] = 32.82, ["Neon"] = 3.94, ["Neon|Fly"] = 19.69, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 64.32, ["Mega"] = 65.62, ["Mega|Fly"] = 115.12, ["Mega|Ride"] = 87.81, ["Mega|Fly|Ride"] = 144.16}},
    ["rbxassetid://18119333909"] = {name = "Rodeo Bull", prices = {["default"] = 2.1, ["Ride"] = 262.5, ["Neon"] = 13.12, ["Neon|Fly|Ride"] = 230.61, ["Mega"] = 81.77, ["Mega|Fly"] = 656.25, ["Mega|Ride"] = 322.88, ["Mega|Fly|Ride"] = 860.61}},
    ["rbxassetid://11837080223"] = {name = "Highland Cow", prices = {["default"] = 14.43, ["Fly"] = 64.55, ["Ride"] = 32.82, ["Fly|Ride"] = 77.47, ["Neon"] = 78.75, ["Neon|Ride"] = 156.45, ["Neon|Fly|Ride"] = 276.72, ["Mega"] = 368.06, ["Mega|Ride"] = 484.82, ["Mega|Fly|Ride"] = 832.64}},
    ["rbxassetid://14398816006"] = {name = "Rooster", prices = {["default"] = 49.88, ["Ride"] = 175.88, ["Neon"] = 138.74, ["Neon|Ride"] = 461.16, ["Neon|Fly|Ride"] = 860.61, ["Mega"] = 769.04, ["Mega|Ride"] = 543.38, ["Mega|Fly|Ride"] = 559.39}},
    ["rbxassetid://3409444089"] = {name = "Hyena", prices = {["default"] = 170.63, ["Fly"] = 276.67, ["Ride"] = 196.88, ["Fly|Ride"] = 275.63, ["Neon"] = 948.83, ["Neon|Ride"] = 955.27, ["Neon|Fly|Ride"] = 971.21, ["Mega"] = 6454.46, ["Mega|Fly|Ride"] = 2858.1}},
    ["rbxassetid://127067345833475"] = {name = "Hummingbird", prices = {["default"] = 7.28, ["Ride"] = 30.19, ["Fly|Ride"] = 88.93, ["Neon"] = 24.29, ["Neon|Ride"] = 97.53, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 138.36, ["Mega|Fly"] = 150.62, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://130497948875084"] = {name = "Marabou Stork", prices = {["default"] = 2.1, ["Fly|Ride"] = 131.25, ["Neon"] = 7.86, ["Neon|Ride"] = 50.58, ["Mega"] = 72.09, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://127017727552531"] = {name = "Angus Calf", prices = {["default"] = 2.1, ["Fly"] = 105, ["Ride"] = 24.93, ["Neon"] = 5.8, ["Neon|Ride"] = 21.53, ["Neon|Fly|Ride"] = 105.67, ["Mega"] = 63.21, ["Mega|Fly"] = 154.51, ["Mega|Ride"] = 105.99, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://12779130089"] = {name = "Sprout Snail", prices = {["default"] = 14.36, ["Ride"] = 27.99, ["Neon|Ride"] = 131.25, ["Mega"] = 443.22, ["Mega|Ride"] = 404.25, ["Mega|Fly|Ride"] = 437.73}},
    ["rbxassetid://117824155556510"] = {name = "Princess Mare", prices = {["default"] = 2.1, ["Ride"] = 52.5, ["Neon"] = 2.1, ["Neon|Ride"] = 37.67, ["Mega"] = 12.93, ["Mega|Fly"] = 86.08, ["Mega|Ride"] = 99.17}},
    ["rbxassetid://122766274014139"] = {name = "Gaelic Fae", prices = {["default"] = 110.66, ["Fly|Ride"] = 169.32, ["Neon"] = 452.82, ["Neon|Ride"] = 409.5, ["Neon|Fly|Ride"] = 613.19, ["Mega"] = 1665.26, ["Mega|Fly|Ride"] = 1443.75}},
    ["rbxassetid://17255807019"] = {name = "Weevil", prices = {["default"] = 2.1, ["Ride"] = 32.29, ["Neon"] = 3.93, ["Neon|Ride"] = 151.14, ["Neon|Fly|Ride"] = 287.24, ["Mega"] = 81.77, ["Mega|Ride"] = 122.07}},
    ["rbxassetid://3743720235"] = {name = "Capybara", prices = {["default"] = 49.76, ["Ride"] = 74.8, ["Fly|Ride"] = 282.61, ["Neon"] = 183.75, ["Neon|Ride"] = 380.46, ["Neon|Fly|Ride"] = 430.32, ["Mega"] = 1435.05, ["Mega|Ride"] = 1578.12, ["Mega|Fly|Ride"] = 1357.13}},
    ["rbxassetid://106815320234576"] = {name = "Ehecatl", prices = {["default"] = 2.1, ["Fly"] = 19.38, ["Ride"] = 16.35, ["Fly|Ride"] = 84.79, ["Neon"] = 2.63, ["Neon|Fly"] = 72.09, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 101.14, ["Mega"] = 31.15, ["Mega|Ride"] = 136.06, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://110449571836616"] = {name = "Irish Setter", prices = {["default"] = 2.63, ["Ride"] = 2869.01, ["Neon"] = 13.12, ["Mega"] = 89.25, ["Mega|Ride"] = 170.63, ["Mega|Fly|Ride"] = 645.45}},
    ["rbxassetid://93751644677101"] = {name = "Winter Doe", prices = {["default"] = 2.61, ["Fly"] = 86.07, ["Ride"] = 32.82, ["Fly|Ride"] = 131.25, ["Neon"] = 12.93, ["Neon|Ride"] = 93.6, ["Neon|Fly|Ride"] = 292.86, ["Mega"] = 101.07, ["Mega|Ride"] = 213.01, ["Mega|Fly|Ride"] = 274.33}},
    ["rbxassetid://90667836208550"] = {name = "Munchkin Cat", prices = {["default"] = 514.5, ["Ride"] = 543.37, ["Fly|Ride"] = 598.5, ["Neon"] = 1443.75, ["Neon|Ride"] = 1048.69, ["Neon|Fly|Ride"] = 1748.25, ["Mega"] = 6166.34, ["Mega|Ride"] = 3455.24, ["Mega|Fly|Ride"] = 3577.75}},
    ["rbxassetid://3743734696"] = {name = "Rhino", prices = {["default"] = 27.54, ["Ride"] = 46.12, ["Fly|Ride"] = 96.83, ["Neon"] = 153.86, ["Neon|Ride"] = 200.1, ["Neon|Fly|Ride"] = 261.74, ["Mega"] = 1090.82, ["Mega|Ride"] = 962.07, ["Mega|Fly|Ride"] = 907.38}},
    ["rbxassetid://7734928397"] = {name = "Halloween Blue Scorpion", prices = {["default"] = 2.1, ["Fly"] = 32.96, ["Ride"] = 16.1, ["Fly|Ride"] = 86.08, ["Neon"] = 3.93, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 90.38, ["Mega"] = 111.56, ["Mega|Ride"] = 70.88, ["Mega|Fly|Ride"] = 157.49}},
    ["rbxassetid://116859365721104"] = {name = "Shadow Dragon Ducky", prices = {["default"] = 7.33, ["Fly"] = 32.28, ["Ride"] = 32.82, ["Fly|Ride"] = 131.25, ["Neon"] = 35.44, ["Neon|Fly"] = 108.39, ["Neon|Ride"] = 81.38, ["Neon|Fly|Ride"] = 182.43, ["Mega"] = 199.32, ["Mega|Fly"] = 590.63, ["Mega|Ride"] = 281.87, ["Mega|Fly|Ride"] = 349.13}},
    ["rbxassetid://6060991084"] = {name = "Musk Ox", prices = {["default"] = 6.24, ["Ride"] = 28.6, ["Fly|Ride"] = 64.56, ["Neon"] = 105, ["Neon|Ride"] = 58.1, ["Neon|Fly|Ride"] = 144.16, ["Mega"] = 311.98, ["Mega|Ride"] = 321.66, ["Mega|Fly|Ride"] = 377.6}},
    ["rbxassetid://119284351481681"] = {name = "Violet Friend", prices = {["default"] = 3.94, ["Neon"] = 12.34, ["Mega"] = 40.69, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 511.88}},
    ["rbxassetid://10971808356"] = {name = "Basilisk", prices = {["default"] = 2.1, ["Fly"] = 145.69, ["Ride"] = 15.47, ["Fly|Ride"] = 55.13, ["Neon"] = 11.63, ["Neon|Ride"] = 59.07, ["Mega"] = 201.17, ["Mega|Ride"] = 138.36}},
    ["rbxassetid://3744706727"] = {name = "Platypus", prices = {["default"] = 102.27, ["Ride"] = 144.16, ["Fly|Ride"] = 150.94, ["Neon"] = 506.69, ["Neon|Ride"] = 528.65, ["Neon|Fly|Ride"] = 564.38, ["Mega"] = 4150.63, ["Mega|Fly|Ride"] = 3441.32}},
    ["rbxassetid://12480556316"] = {name = "Black Macaque", prices = {["default"] = 45.92, ["Ride"] = 210, ["Neon"] = 152.25, ["Mega|Fly|Ride"] = 1004.76}},
    ["rbxassetid://4849941000"] = {name = "Dalmatian", prices = {["default"] = 2231.25, ["Fly"] = 2766.38, ["Ride"] = 2198.44, ["Fly|Ride"] = 2086.88, ["Neon"] = 12908.89, ["Neon|Fly|Ride"] = 5250, ["Mega|Fly|Ride"] = 24937.5}},
    ["rbxassetid://139319822015938"] = {name = "Sea Skeleton Panda", prices = {["default"] = 2.1, ["Fly"] = 65625, ["Ride"] = 22.32, ["Fly|Ride"] = 45.94, ["Neon"] = 11.34, ["Neon|Fly"] = 67.78, ["Neon|Ride"] = 48.86, ["Neon|Fly|Ride"] = 188.27, ["Mega"] = 57.18, ["Mega|Fly"] = 287.24, ["Mega|Ride"] = 106.51, ["Mega|Fly|Ride"] = 287.24}},
    ["rbxassetid://104838807480936"] = {name = "Winter Fawn", prices = {["default"] = 2.1, ["Ride"] = 30.95, ["Neon"] = 6.57, ["Neon|Ride"] = 47.25, ["Neon|Fly|Ride"] = 115.12, ["Mega"] = 77.96, ["Mega|Ride"] = 86.08, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://100705885132301"] = {name = "Cabbit", prices = {["default"] = 1312.5, ["Fly"] = 1467.87, ["Ride"] = 1312.5, ["Fly|Ride"] = 1428, ["Neon"] = 5738.01, ["Neon|Ride"] = 4948.41, ["Neon|Fly|Ride"] = 4705.32, ["Mega|Ride"] = 16280.27, ["Mega|Fly|Ride"] = 12651.19}},
    ["rbxassetid://12480406935"] = {name = "Binturong", prices = {["default"] = 51.89, ["Ride"] = 115.5, ["Neon"] = 287.24, ["Neon|Ride"] = 184.48, ["Neon|Fly|Ride"] = 1076.87, ["Mega"] = 1075.76, ["Mega|Ride"] = 1147.83, ["Mega|Fly|Ride"] = 855.6}},
    ["rbxassetid://73245262062822"] = {name = "Prism Snake", prices = {["default"] = 3.68, ["Ride"] = 37.67, ["Fly|Ride"] = 71.01, ["Neon"] = 13.12, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 115.12, ["Mega"] = 129.1, ["Mega|Ride"] = 281.87, ["Mega|Fly|Ride"] = 364.23}},
    ["rbxassetid://113717425344888"] = {name = "Magpie", prices = {["default"] = 2.1, ["Neon"] = 3.93, ["Neon|Ride"] = 32.82, ["Mega"] = 18.69}},
    ["rbxassetid://10318105900"] = {name = "Purple Butterfly", prices = {["default"] = 83.92, ["Ride"] = 118.13, ["Neon"] = 616.8, ["Neon|Fly|Ride"] = 989.7, ["Mega"] = 8605.93, ["Mega|Fly|Ride"] = 5290.9}},
    ["rbxassetid://95049698731940"] = {name = "Throwback Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15503941919"] = {name = "Arctic Hare", prices = {["default"] = 2.1, ["Ride"] = 62.27, ["Neon"] = 9.18, ["Neon|Ride"] = 40.69, ["Neon|Fly|Ride"] = 80.07, ["Mega"] = 83.63, ["Mega|Ride"] = 123.73, ["Mega|Fly|Ride"] = 260.34}},
    ["rbxassetid://10274421272"] = {name = "Royal Corgi", prices = {["default"] = 85.32, ["Ride"] = 190.32, ["Neon|Ride"] = 428.16, ["Neon|Fly|Ride"] = 459.38, ["Mega"] = 3017.44, ["Mega|Ride"] = 2493.75}},
    ["rbxassetid://13978968837"] = {name = "Bird of Paradise", prices = {["default"] = 3.14, ["Fly"] = 98.44, ["Ride"] = 24.76, ["Neon"] = 18.38, ["Neon|Ride"] = 70.35, ["Neon|Fly|Ride"] = 223.69, ["Mega"] = 110.25, ["Mega|Ride"] = 108.4, ["Mega|Fly|Ride"] = 214.46}},
    ["rbxassetid://3261465850"] = {name = "Pink Cat", prices = {["default"] = 261.44, ["Ride"] = 337.32, ["Fly|Ride"] = 291.38, ["Neon|Ride"] = 1191.75, ["Neon|Fly|Ride"] = 983.33, ["Mega|Fly|Ride"] = 4227.88}},
    ["rbxassetid://8969010905"] = {name = "Red Fox", prices = {["default"] = 2.1, ["Fly"] = 91.88, ["Ride"] = 24.92, ["Fly|Ride"] = 92.25, ["Neon"] = 15.26, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 130.86, ["Mega"] = 200.63, ["Mega|Ride"] = 115.12, ["Mega|Fly|Ride"] = 299.25}},
    ["rbxassetid://3181728128"] = {name = "Red Panda", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 13.12, ["Fly|Ride"] = 31.14, ["Neon"] = 2.9, ["Neon|Fly"] = 21.53, ["Neon|Ride"] = 21.53, ["Neon|Fly|Ride"] = 53.76, ["Mega"] = 28.88, ["Mega|Fly"] = 49.81, ["Mega|Ride"] = 60.38, ["Mega|Fly|Ride"] = 122.07}},
    ["rbxassetid://13077769577"] = {name = "Pelican", prices = {["default"] = 966.99, ["Fly"] = 1720.99, ["Ride"] = 1050, ["Fly|Ride"] = 1108.03, ["Neon"] = 4611.48, ["Neon|Fly|Ride"] = 6149.85, ["Mega|Fly|Ride"] = 18646.89}},
    ["rbxassetid://115281603518501"] = {name = "DJ Snooze", prices = {["default"] = 3.61, ["Ride"] = 72.09, ["Neon"] = 17.31, ["Mega"] = 148.32, ["Mega|Ride"] = 192.71, ["Mega|Fly|Ride"] = 302.54}},
    ["rbxassetid://111847888001946"] = {name = "Choco Penguin", prices = {["default"] = 6.28, ["Ride"] = 36.59, ["Fly|Ride"] = 144.16, ["Neon"] = 20.43, ["Neon|Fly"] = 52.5, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 129.1, ["Mega"] = 131.93, ["Mega|Ride"] = 152.51, ["Mega|Fly|Ride"] = 270.31}},
    ["rbxassetid://4621220487"] = {name = "Panda", prices = {["default"] = 29.06, ["Fly"] = 42, ["Ride"] = 43.32, ["Fly|Ride"] = 79.62, ["Neon|Fly"] = 12600, ["Neon|Ride"] = 170.64, ["Neon|Fly|Ride"] = 215.62, ["Mega|Fly|Ride"] = 1018.75}},
    ["rbxassetid://12917347184"] = {name = "Flower Power Duckling", prices = {["default"] = 11.82, ["Fly"] = 65.63, ["Ride"] = 37.07, ["Fly|Ride"] = 98.43, ["Neon"] = 45.94, ["Neon|Ride"] = 62.27, ["Neon|Fly|Ride"] = 122.66, ["Mega"] = 430.32, ["Mega|Ride"] = 391.59, ["Mega|Fly|Ride"] = 396.98}},
    ["rbxassetid://93775555430694"] = {name = "Pumpkin Friend", prices = {["default"] = 29.38, ["Fly"] = 91.88, ["Ride"] = 77.95, ["Fly|Ride"] = 502.68, ["Neon"] = 91.25, ["Neon|Ride"] = 129.1, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 860.61, ["Mega|Ride"] = 817.59, ["Mega|Fly|Ride"] = 666.98}},
    ["rbxassetid://83317902236850"] = {name = "Kakapo", prices = {["default"] = 2.1, ["Ride"] = 186.76, ["Fly|Ride"] = 152.29, ["Neon"] = 2.63, ["Neon|Ride"] = 91.09, ["Mega"] = 12.93, ["Mega|Ride"] = 86.08, ["Mega|Fly|Ride"] = 144.16}},
    ["rbxassetid://5862774043"] = {name = "Ghost Bunny", prices = {["default"] = 31.49, ["Fly"] = 45.47, ["Ride"] = 46.12, ["Fly|Ride"] = 83.61, ["Neon"] = 322.74, ["Neon|Fly"] = 288.75, ["Neon|Ride"] = 250.69, ["Neon|Fly|Ride"] = 345.09, ["Mega"] = 3442.39, ["Mega|Ride"] = 2151.5, ["Mega|Fly|Ride"] = 812.2}},
    ["rbxassetid://10639131895"] = {name = "Spider Crab", prices = {["default"] = 2.1, ["Fly"] = 748.08, ["Ride"] = 18.51, ["Fly|Ride"] = 113.02, ["Neon"] = 39.22}},
    ["rbxassetid://10193736072"] = {name = "Red Crowned Crane", prices = {["default"] = 2.1, ["Fly"] = 48.57, ["Ride"] = 18.36, ["Fly|Ride"] = 39.38, ["Neon"] = 27.41, ["Neon|Ride"] = 39.22, ["Mega"] = 538.97, ["Mega|Fly|Ride"] = 154.51}},
    ["rbxassetid://13804047294"] = {name = "Arctic Tern", prices = {["default"] = 2.1, ["Ride"] = 32.81, ["Neon"] = 21, ["Neon|Fly|Ride"] = 557.25, ["Mega"] = 187.69}},
    ["rbxassetid://14883937353"] = {name = "Ghost Dog", prices = {["default"] = 17.3, ["Fly"] = 179.87, ["Ride"] = 37.99, ["Fly|Ride"] = 537.89, ["Neon"] = 83.65, ["Neon|Ride"] = 166.69, ["Neon|Fly|Ride"] = 330.27, ["Mega|Ride"] = 631.47, ["Mega|Fly|Ride"] = 528.94}},
    ["rbxassetid://103241919688695"] = {name = "2025 Birthday Butterfly", prices = {["default"] = 13.13, ["Neon"] = 26.25, ["Neon|Ride"] = 86.08, ["Mega"] = 136.33, ["Mega|Ride"] = 129.1, ["Mega|Fly|Ride"] = 215.16}},
    ["rbxassetid://86594144838863"] = {name = "Tree Frog", prices = {["default"] = 2.1, ["Ride"] = 27.99, ["Neon"] = 2.1, ["Neon|Ride"] = 20.45, ["Mega"] = 10.5, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 108.4}},
    ["rbxassetid://99048375832409"] = {name = "Shih Tzu", prices = {["default"] = 2.1, ["Fly"] = 34.13, ["Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Ride"] = 27.85, ["Neon|Fly|Ride"] = 135.29, ["Mega"] = 11.82, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 124.69}},
    ["rbxassetid://6998403122"] = {name = "Kirin", prices = {["default"] = 2.1, ["Fly"] = 1470.79, ["Ride"] = 14.43, ["Fly|Ride"] = 59.01, ["Neon"] = 7.23, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 86.08, ["Mega"] = 63, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 100.32}},
    ["rbxassetid://15930472964"] = {name = "Gila Monster", prices = {["default"] = 2.1, ["Ride"] = 28.88, ["Fly|Ride"] = 5187.91, ["Neon"] = 13.13, ["Mega"] = 266.8, ["Mega|Ride"] = 287.24, ["Mega|Fly|Ride"] = 307.85}},
    ["rbxassetid://5721843144"] = {name = "Dilophosaurus", prices = {["default"] = 2.1, ["Fly"] = 25.83, ["Ride"] = 14, ["Fly|Ride"] = 40.68, ["Neon"] = 12.93, ["Neon|Fly"] = 244.21, ["Neon|Ride"] = 42.87, ["Neon|Fly|Ride"] = 81.77, ["Mega"] = 230.35, ["Mega|Fly|Ride"] = 272.99}},
    ["rbxassetid://109520235810036"] = {name = "Mini Schnauzer", prices = {["default"] = 59.05, ["Ride"] = 94.5, ["Fly|Ride"] = 537.89, ["Neon"] = 324.02, ["Neon|Ride"] = 230.22, ["Neon|Fly|Ride"] = 492.19, ["Mega"] = 720.77, ["Mega|Ride"] = 1004.76, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://3181728229"] = {name = "Snow Cat", prices = {["default"] = 2.1, ["Fly"] = 16.85, ["Ride"] = 15.38, ["Fly|Ride"] = 57.74, ["Neon"] = 2.1, ["Neon|Fly"] = 20.11, ["Neon|Ride"] = 16.52, ["Neon|Fly|Ride"] = 48.57, ["Mega"] = 24.94, ["Mega|Ride"] = 46.27, ["Mega|Fly|Ride"] = 100.33}},
    ["rbxassetid://4506925747"] = {name = "Wolf", prices = {["default"] = 6.55, ["Fly"] = 57.86, ["Ride"] = 22.3, ["Fly|Ride"] = 67.7, ["Neon"] = 40.24, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 119.42, ["Mega"] = 304.4, ["Mega|Ride"] = 196.75, ["Mega|Fly|Ride"] = 312.18}},
    ["rbxassetid://5862774473"] = {name = "Albino Bat", prices = {["default"] = 7.8, ["Fly"] = 31.16, ["Ride"] = 17.89, ["Fly|Ride"] = 55.95, ["Neon"] = 58.46, ["Neon|Fly"] = 152.06, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 121.21, ["Mega"] = 404.25, ["Mega|Ride"] = 300.57, ["Mega|Fly|Ride"] = 359.31}},
    ["rbxassetid://14978701751"] = {name = "Scarecrow", prices = {["default"] = 2.1, ["Fly"] = 140.43, ["Ride"] = 39.38, ["Fly|Ride"] = 65.63, ["Neon"] = 10.48, ["Neon|Fly"] = 77.25, ["Neon|Ride"] = 53.81, ["Neon|Fly|Ride"] = 230.61, ["Mega"] = 177.19, ["Mega|Ride"] = 181.01, ["Mega|Fly|Ride"] = 424.93}},
    ["rbxassetid://10235589000"] = {name = "Corgi", prices = {["default"] = 2.1, ["Fly"] = 16.95, ["Ride"] = 15.57, ["Fly|Ride"] = 32.82, ["Neon"] = 3.93, ["Neon|Fly"] = 60.9, ["Neon|Ride"] = 18.19, ["Neon|Fly|Ride"] = 51, ["Mega"] = 36.3, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 46.49, ["Mega|Fly|Ride"] = 101.14}},
    ["rbxassetid://103710623311342"] = {name = "Ghost Chick", prices = {["default"] = 2.1, ["Ride"] = 26.84, ["Neon"] = 14.55, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 215.16, ["Mega"] = 91.88, ["Mega|Fly"] = 735, ["Mega|Ride"] = 133.41, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://4440866423"] = {name = "Cow", prices = {["default"] = 1165.5, ["Fly"] = 1181.25, ["Ride"] = 1165.5, ["Fly|Ride"] = 1194.38, ["Neon"] = 2611.88, ["Neon|Ride"] = 3535.86, ["Neon|Fly|Ride"] = 2625, ["Mega|Fly|Ride"] = 9101.13}},
    ["rbxassetid://15093139154"] = {name = "Slime", prices = {["default"] = 76.13, ["Ride"] = 120.26, ["Fly|Ride"] = 154.5, ["Neon"] = 255.94, ["Neon|Ride"] = 317.37, ["Neon|Fly|Ride"] = 459.38, ["Mega"] = 2305.91, ["Mega|Ride"] = 1142.45, ["Mega|Fly|Ride"] = 1161.82}},
    ["rbxassetid://82170828935980"] = {name = "Dracula Fish", prices = {["default"] = 2.1, ["Fly"] = 63.5, ["Ride"] = 131.25, ["Fly|Ride"] = 154.5, ["Neon"] = 3.93, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 315, ["Mega"] = 60.25, ["Mega|Fly"] = 196.88, ["Mega|Ride"] = 144.16, ["Mega|Fly|Ride"] = 430.32}},
    ["rbxassetid://11109302289"] = {name = "Zombie Wolf", prices = {["default"] = 28.88, ["Ride"] = 65.09, ["Fly|Ride"] = 162.45, ["Neon"] = 151.99, ["Neon|Ride"] = 174.55, ["Neon|Fly|Ride"] = 421.71, ["Mega"] = 2031.5, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 871.5}},
    ["rbxassetid://15369729071"] = {name = "Nutcracker Squirrel", prices = {["default"] = 3.94, ["Ride"] = 50.58, ["Neon"] = 20.88, ["Neon|Ride"] = 61.32, ["Neon|Fly|Ride"] = 144.16, ["Mega"] = 115.77, ["Mega|Ride"] = 150.62, ["Mega|Fly|Ride"] = 244.21}},
    ["rbxassetid://9800792849"] = {name = "Goat", prices = {["default"] = 275.63, ["Fly"] = 330.23, ["Ride"] = 316.77, ["Fly|Ride"] = 386.9, ["Neon|Ride"] = 1325.63, ["Neon|Fly|Ride"] = 1246.88, ["Mega|Fly|Ride"] = 4719.28}},
    ["rbxassetid://12509687499"] = {name = "Banded Palm Civet", prices = {["default"] = 2.1, ["Ride"] = 52.5, ["Fly|Ride"] = 184.48, ["Neon"] = 27.39, ["Neon|Ride"] = 94.67, ["Mega"] = 86.08, ["Mega|Fly"] = 287.24, ["Mega|Ride"] = 131.25}},
    ["rbxassetid://10381386150"] = {name = "Rhino Beetle", prices = {["default"] = 2.1, ["Ride"] = 31.5, ["Fly|Ride"] = 46.13, ["Neon"] = 17.05, ["Mega"] = 34.43}},
    ["rbxassetid://130734656883878"] = {name = "Merry Mistletroll", prices = {["default"] = 17.07, ["Ride"] = 51.44, ["Neon"] = 76.13, ["Neon|Ride"] = 136.64, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 574.23, ["Mega|Ride"] = 430.32, ["Mega|Fly|Ride"] = 295.26}},
    ["rbxassetid://15923337068"] = {name = "Oryx", prices = {["default"] = 2.1, ["Ride"] = 42.14, ["Fly|Ride"] = 101.14, ["Neon"] = 15.74, ["Mega"] = 174.28, ["Mega|Ride"] = 215.16}},
    ["rbxassetid://6245080365"] = {name = "Ox", prices = {["default"] = 2.1, ["Fly"] = 21.15, ["Ride"] = 12.7, ["Fly|Ride"] = 41.97, ["Neon"] = 2.1, ["Neon|Fly"] = 21, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 32.82, ["Mega|Fly"] = 38.75, ["Mega|Ride"] = 35.43, ["Mega|Fly|Ride"] = 53.82}},
    ["rbxassetid://13810870050"] = {name = "African Wild Dog", prices = {["default"] = 5572.17, ["Ride"] = 5118.75, ["Fly|Ride"] = 4996.69, ["Neon"] = 32272.21, ["Neon|Fly|Ride"] = 22136.66, ["Mega|Fly|Ride"] = 85916.15}},
    ["rbxassetid://12596400214"] = {name = "Goldfish", prices = {["default"] = 9.09, ["Ride"] = 46.12, ["Neon"] = 93.17, ["Neon|Ride"] = 91.88, ["Mega"] = 466.89, ["Mega|Ride"] = 364.22, ["Mega|Fly|Ride"] = 406.65}},
    ["rbxassetid://4736656915"] = {name = "Australian Kelpie", prices = {["default"] = 2.1, ["Fly"] = 23.67, ["Ride"] = 19.06, ["Fly|Ride"] = 51.8, ["Neon"] = 11.82, ["Neon|Ride"] = 28.04, ["Neon|Fly|Ride"] = 64.32, ["Mega"] = 144.16, ["Mega|Ride"] = 167.27, ["Mega|Fly|Ride"] = 219.93}},
    ["rbxassetid://3743711305"] = {name = "Crocodile", prices = {["default"] = 511.88, ["Fly"] = 840, ["Ride"] = 595.97, ["Fly|Ride"] = 538.13, ["Neon"] = 2921.38, ["Neon|Ride"] = 1207.5, ["Neon|Fly|Ride"] = 1578.12, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 4458.47}},
    ["rbxassetid://74373220330198"] = {name = "Officer Gibbon", prices = {["default"] = 2.63, ["Ride"] = 23.63, ["Neon"] = 17.07, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 105.99, ["Mega|Ride"] = 160.28, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://18508184138"] = {name = "Peregrine Falcon", prices = {["default"] = 2.45, ["Ride"] = 32.28, ["Fly|Ride"] = 101.14, ["Neon"] = 38.75, ["Neon|Ride"] = 287.24, ["Neon|Fly|Ride"] = 14343.94, ["Mega"] = 262.5, ["Mega|Ride"] = 359.52}},
    ["rbxassetid://92389214029179"] = {name = "Kaijunior", prices = {["default"] = 2.1, ["Ride"] = 20.35, ["Fly|Ride"] = 62.27, ["Neon"] = 3.93, ["Neon|Ride"] = 32.81, ["Neon|Fly|Ride"] = 110.82, ["Mega"] = 39.37, ["Mega|Ride"] = 86.72, ["Mega|Fly|Ride"] = 157.07}},
    ["rbxassetid://3409443986"] = {name = "Flamingo", prices = {["default"] = 689.07, ["Ride"] = 708.75, ["Fly|Ride"] = 734.99, ["Neon|Ride"] = 3228.04, ["Neon|Fly|Ride"] = 2296.88, ["Mega|Fly|Ride"] = 8751.75}},
    ["rbxassetid://126933432685319"] = {name = "Cattuccino", prices = {["default"] = 3.87, ["Fly"] = 72.09, ["Ride"] = 70.74, ["Neon"] = 17.07, ["Neon|Ride"] = 57.18, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 112.88, ["Mega|Ride"] = 127.99, ["Mega|Fly|Ride"] = 285.22}},
    ["rbxassetid://11631390464"] = {name = "Ermine", prices = {["default"] = 3.93, ["Fly"] = 72.09, ["Ride"] = 39.38, ["Neon"] = 17.3, ["Neon|Fly"] = 31.14, ["Neon|Ride"] = 45.62, ["Neon|Fly|Ride"] = 98.44, ["Mega"] = 150.94, ["Mega|Ride"] = 177.19, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://4708551221"] = {name = "Emu", prices = {["default"] = 2.1, ["Ride"] = 15.75, ["Fly|Ride"] = 46.12, ["Neon"] = 11.81, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 80.7, ["Mega"] = 122.07, ["Mega|Ride"] = 153.57, ["Mega|Fly|Ride"] = 228.01}},
    ["rbxassetid://16088266364"] = {name = "Burning Bunny", prices = {["default"] = 26.52, ["Ride"] = 61.69, ["Fly|Ride"] = 430.32, ["Neon"] = 307.82, ["Neon|Fly"] = 359.31, ["Neon|Ride"] = 144.16, ["Mega|Fly|Ride"] = 688.49}},
    ["rbxassetid://80832101513100"] = {name = "2026 Birthday Butterfly", prices = {["default"] = 2.1, ["Fly"] = 118.13, ["Ride"] = 43.04, ["Fly|Ride"] = 144.16, ["Neon"] = 3.91, ["Neon|Fly|Ride"] = 321.66, ["Mega"] = 28.61, ["Mega|Ride"] = 80.72, ["Mega|Fly|Ride"] = 253.88}},
    ["rbxassetid://14639007389"] = {name = "Caterpillar", prices = {["default"] = 502.69, ["Ride"] = 556.87, ["Fly|Ride"] = 656.25, ["Neon"] = 2966.25, ["Neon|Ride"] = 2305.74, ["Neon|Fly|Ride"] = 1975.66, ["Mega|Fly|Ride"] = 7350}},
    ["rbxassetid://82920146813845"] = {name = "Little Lamb", prices = {["default"] = 2.1, ["Ride"] = 32.94, ["Neon"] = 6.45, ["Neon|Ride"] = 31.14, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 77.26, ["Mega|Ride"] = 161.38, ["Mega|Fly|Ride"] = 795.38}},
    ["rbxassetid://96424154406922"] = {name = "Crimson Cape", prices = {["default"] = 2.1, ["Ride"] = 21, ["Neon"] = 2.1, ["Neon|Ride"] = 141.75, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 38.07, ["Mega|Ride"] = 65.63}},
    ["rbxassetid://109008428989602"] = {name = "Pangolin", prices = {["default"] = 2.1, ["Ride"] = 28.75, ["Neon"] = 2.1, ["Neon|Ride"] = 45.94, ["Mega"] = 36.59, ["Mega|Fly"] = 105.44, ["Mega|Ride"] = 68.86, ["Mega|Fly|Ride"] = 237.76}},
    ["rbxassetid://16722909218"] = {name = "Floral Eggy", prices = {["default"] = 2.1, ["Ride"] = 68.25, ["Fly|Ride"] = 107.59, ["Neon"] = 13.11, ["Neon|Ride"] = 43.04}},
    ["rbxassetid://76735046136809"] = {name = "Frostbite Cub", prices = {["default"] = 25.95, ["Ride"] = 45.94, ["Fly|Ride"] = 138.36, ["Neon"] = 91.87, ["Neon|Fly"] = 430.32, ["Neon|Ride"] = 117.08, ["Neon|Fly|Ride"] = 314.13, ["Mega"] = 351.75, ["Mega|Ride"] = 392.44, ["Mega|Fly|Ride"] = 510.57}},
    ["rbxassetid://15684947715"] = {name = "Quokka", prices = {["default"] = 14.12, ["Ride"] = 65.54, ["Fly|Ride"] = 207.5, ["Neon"] = 76.71, ["Neon|Ride"] = 170.64, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 425.87, ["Mega|Ride"] = 545.35, ["Mega|Fly|Ride"] = 574.47}},
    ["rbxassetid://5721843001"] = {name = "Deinonychus", prices = {["default"] = 2.1, ["Fly"] = 29.06, ["Ride"] = 15.75, ["Fly|Ride"] = 32.82, ["Neon"] = 18.04, ["Neon|Fly"] = 151.05, ["Neon|Ride"] = 21.53, ["Neon|Fly|Ride"] = 62.42, ["Mega"] = 439.04, ["Mega|Ride"] = 200.63, ["Mega|Fly|Ride"] = 490.88}},
    ["rbxassetid://16999461770"] = {name = "Inmate Capuchin Monkey", prices = {["default"] = 15.46, ["Ride"] = 30.86, ["Neon"] = 204.75, ["Mega"] = 287.24, ["Mega|Ride"] = 716.45, ["Mega|Fly|Ride"] = 508.47}},
    ["rbxassetid://119664699815373"] = {name = "Frozen Penguin", prices = {["default"] = 2.1, ["Fly"] = 262.5, ["Ride"] = 20.76, ["Fly|Ride"] = 262.5, ["Neon"] = 8.38, ["Neon|Ride"] = 86.08, ["Mega"] = 61.38, ["Mega|Ride"] = 111.34, ["Mega|Fly|Ride"] = 321.66}},
    ["rbxassetid://5067924307"] = {name = "Business Monkey", prices = {["default"] = 19.67, ["Fly"] = 144.16, ["Ride"] = 26.25, ["Fly|Ride"] = 64.97, ["Neon"] = 115.12, ["Neon|Ride"] = 131.24, ["Neon|Fly|Ride"] = 303.75, ["Mega"] = 1050, ["Mega|Ride"] = 574.47, ["Mega|Fly|Ride"] = 523.46}},
    ["rbxassetid://126192643157832"] = {name = "Manta Ray", prices = {["default"] = 52.39, ["Fly"] = 105, ["Fly|Ride"] = 187.2, ["Neon"] = 107.59, ["Mega"] = 410.74, ["Mega|Ride"] = 2007.34, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://4440866911"] = {name = "Silly Duck", prices = {["default"] = 45.87, ["Fly"] = 99.75, ["Ride"] = 99.52, ["Fly|Ride"] = 154.88, ["Neon"] = 309.99, ["Neon|Fly"] = 432.47, ["Neon|Ride"] = 304.44, ["Neon|Fly|Ride"] = 393.75, ["Mega|Ride"] = 1499.59, ["Mega|Fly|Ride"] = 1605.18}},
    ["rbxassetid://110544962124445"] = {name = "Cake Friend", prices = {["default"] = 70.88, ["Ride"] = 105.88, ["Fly|Ride"] = 287.24, ["Neon"] = 255.34, ["Neon|Ride"] = 385.88, ["Neon|Fly|Ride"] = 380.63, ["Mega"] = 805.49, ["Mega|Ride"] = 756.55, ["Mega|Fly|Ride"] = 1036.88}},
    ["rbxassetid://16127157068"] = {name = "Rice Cake Rabbit", prices = {["default"] = 16.88, ["Ride"] = 93.76, ["Neon"] = 101.14, ["Neon|Ride"] = 131.25, ["Mega"] = 1050, ["Mega|Ride"] = 409.53, ["Mega|Fly|Ride"] = 514.5}},
    ["rbxassetid://7734900613"] = {name = "Halloween Evil Dachshund", prices = {["default"] = 6.56, ["Fly"] = 43.04, ["Ride"] = 25.71, ["Fly|Ride"] = 104.99, ["Neon"] = 57.63, ["Neon|Fly"] = 420, ["Neon|Ride"] = 52.47, ["Mega"] = 490.55, ["Mega|Ride"] = 300.57, ["Mega|Fly|Ride"] = 537.65}},
    ["rbxassetid://9664282145"] = {name = "Robot", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 14.68, ["Fly|Ride"] = 45.94, ["Neon"] = 2.63, ["Neon|Ride"] = 29.06, ["Neon|Fly|Ride"] = 53.81, ["Mega"] = 41.99, ["Mega|Ride"] = 80.07, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://3261465791"] = {name = "Pink Egg", prices = {["default"] = 1567.13}},
    ["rbxassetid://126725051633301"] = {name = "Headless Horse", prices = {["default"] = 28.86, ["Ride"] = 174.57, ["Fly|Ride"] = 210, ["Neon"] = 76.43, ["Neon|Ride"] = 107.62, ["Neon|Fly|Ride"] = 321.68, ["Mega"] = 393.75, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 408.19}},
    ["rbxassetid://88554799028713"] = {name = "Sneak Weasel", prices = {["default"] = 2.1, ["Ride"] = 56.44, ["Neon"] = 2.63, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 398.04, ["Mega"] = 27.56, ["Mega|Ride"] = 72.63}},
    ["rbxassetid://14639008203"] = {name = "English Sheepdog", prices = {["default"] = 26.25, ["Ride"] = 70.59, ["Fly|Ride"] = 131.25, ["Neon"] = 133.86, ["Neon|Ride"] = 223.13, ["Neon|Fly|Ride"] = 544.69, ["Mega"] = 548.42, ["Mega|Ride"] = 603.75, ["Mega|Fly|Ride"] = 617.49}},
    ["rbxassetid://133131190079833"] = {name = "Oakee", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 16.15, ["Mega|Ride"] = 100.44}},
    ["rbxassetid://79856043024325"] = {name = "Chestnut Glyptodon", prices = {["default"] = 2.1, ["Neon"] = 3.93, ["Mega"] = 32.28, ["Mega|Ride"] = 129.1, ["Mega|Fly|Ride"] = 372.22}},
    ["rbxassetid://12720028898"] = {name = "Hare", prices = {["default"] = 120.75, ["Ride"] = 146.42, ["Fly|Ride"] = 287.24, ["Neon"] = 472.5, ["Neon|Ride"] = 420, ["Neon|Fly|Ride"] = 567.35, ["Mega"] = 1706.25, ["Mega|Ride"] = 2151.5, ["Mega|Fly|Ride"] = 1837.5}},
    ["rbxassetid://16897788024"] = {name = "Capuchin Monkey", prices = {["default"] = 2.1, ["Fly"] = 61.74, ["Ride"] = 23.07, ["Fly|Ride"] = 154.48, ["Neon"] = 6.55, ["Neon|Ride"] = 24.83, ["Mega"] = 69.86, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 287.24}},
    ["rbxassetid://121639546210522"] = {name = "Amber Butterfly", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Fly|Ride"] = 86.62, ["Neon"] = 3.93, ["Neon|Ride"] = 27.99, ["Neon|Fly|Ride"] = 107.58, ["Mega"] = 40.89, ["Mega|Fly"] = 77.47, ["Mega|Ride"] = 103.69, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://79005166120532"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 16.15, ["Neon"] = 3.94, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 21.53, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 33.15, ["Mega|Ride"] = 64.2, ["Mega|Fly|Ride"] = 275.58}},
    ["rbxassetid://138741319376538"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 144.38, ["Ride"] = 91.88, ["Neon"] = 3.86, ["Neon|Ride"] = 72.09, ["Mega"] = 37.67, ["Mega|Ride"] = 322.85, ["Mega|Fly|Ride"] = 717.53}},
    ["rbxassetid://133558151150234"] = {name = "Black Widow", prices = {["default"] = 24.93, ["Ride"] = 106.32, ["Fly|Ride"] = 307.82, ["Neon"] = 299.25, ["Neon|Ride"] = 301.22, ["Neon|Fly|Ride"] = 695.63, ["Mega"] = 615.69, ["Mega|Ride"] = 1065, ["Mega|Fly|Ride"] = 850.92}},
    ["rbxassetid://122945704087152"] = {name = "Chilling Spider", prices = {["default"] = 2.1, ["Ride"] = 42, ["Neon"] = 13.13, ["Neon|Ride"] = 107.59, ["Neon|Fly|Ride"] = 451.5, ["Mega"] = 141.48, ["Mega|Ride"] = 123.38}},
    ["rbxassetid://1373237029"] = {name = "Big Head Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://2657668946"] = {name = "Cure All Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://1373237971"] = {name = "Grow Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4315743582"] = {name = "Honey Badger", prices = {["default"] = 328.12, ["Ride"] = 341.25, ["Fly|Ride"] = 477.75, ["Neon"] = 1764.23, ["Neon|Ride"] = 1865.34, ["Neon|Fly|Ride"] = 3227.23, ["Mega|Fly|Ride"] = 3543.75}},
    ["rbxassetid://1373208271"] = {name = "Hyperspeed Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4047157976"] = {name = "Fly Potion", prices = {["default"] = 68.25}},
    ["rbxassetid://3342628435"] = {name = "Ride Potion", prices = {["default"] = 37.76}},
    ["rbxassetid://1509389697"] = {name = "Adopt Me Boy Scooter", prices = {["default"] = 21}},
    ["rbxassetid://1509384540"] = {name = "Adopt Me Girl Scooter", prices = {["default"] = 19.95}},
    ["rbxassetid://1256627798"] = {name = "Adopt Me Snowboard 1", prices = {["default"] = 72.19}},
    ["rbxassetid://1256627585"] = {name = "Adopt Me Snowboard 2", prices = {["default"] = 68.25}},
    ["rbxassetid://2782643682"] = {name = "Axel", prices = {["default"] = 8.49}},
    ["rbxassetid://3009779146"] = {name = "Banana Car", prices = {["default"] = 5.8}},
    ["rbxassetid://1306904296"] = {name = "Bathtub", prices = {["default"] = 213.94}},
    ["rbxassetid://1307341557"] = {name = "Bethink Skateboard", prices = {["default"] = 9.17}},
    ["rbxassetid://908269395"] = {name = "Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://1509319125"] = {name = "Black Scooter", prices = {["default"] = 43.32}},
    ["rbxassetid://1306898658"] = {name = "Black Skateboard", prices = {["default"] = 7.85}},
    ["rbxassetid://1256625297"] = {name = "Black Snowboard", prices = {["default"] = 7.77}},
    ["rbxassetid://1266478264"] = {name = "Blue Neon Snowboard", prices = {["default"] = 918.75}},
    ["rbxassetid://4800244517"] = {name = "Blue Rider", prices = {["default"] = 2.1}},
    ["rbxassetid://1509318734"] = {name = "Blue Scooter", prices = {["default"] = 7.87}},
    ["rbxassetid://1306898360"] = {name = "Blue Skateboard", prices = {["default"] = 10.17}},
    ["rbxassetid://1256625905"] = {name = "Blue Snowboard", prices = {["default"] = 9.19}},
    ["rbxassetid://7165481985"] = {name = "Bubble Car", prices = {["default"] = 3.93}},
    ["rbxassetid://12115176522"] = {name = "Toxic Barrel", prices = {["default"] = 12.86}},
    ["rbxassetid://2657667116"] = {name = "Bunny Carriage", prices = {["default"] = 1050}},
    ["rbxassetid://6475610034"] = {name = "Butterfly Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264167"] = {name = "Camper Van", prices = {["default"] = 2.1}},
    ["rbxassetid://2758237053"] = {name = "Car", prices = {["default"] = 2.1}},
    ["rbxassetid://14465252948"] = {name = "Super Jetpack", prices = {["default"] = 656.24}},
    ["rbxassetid://4754697599"] = {name = "Choo Choo Train", prices = {["default"] = 8.29}},
    ["rbxassetid://2408035766"] = {name = "Cloud", prices = {["default"] = 1224.57}},
    ["rbxassetid://5057099424"] = {name = "Clown Car", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099515"] = {name = "Clown Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2860616529"] = {name = "Convertible", prices = {["default"] = 57.75}},
    ["rbxassetid://4470750671"] = {name = "Cookie Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8203695278"] = {name = "Snowmobile", prices = {["default"] = 3.94}},
    ["rbxassetid://8243269978"] = {name = "Zamboni", prices = {["default"] = 2.1}},
    ["rbxassetid://1509385561"] = {name = "Cupcake Scooter", prices = {["default"] = 6.57}},
    ["rbxassetid://4822522305"] = {name = "Daisy Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8517689681"] = {name = "Landsailer", prices = {["default"] = 2.1}},
    ["rbxassetid://8566306089"] = {name = "Trireme", prices = {["default"] = 2.1}},
    ["rbxassetid://6504033614"] = {name = "Dino Truck", prices = {["default"] = 3.78}},
    ["rbxassetid://1512774745"] = {name = "Doge Scooter", prices = {["default"] = 23.62}},
    ["rbxassetid://1307341942"] = {name = "Doge Skateboard", prices = {["default"] = 39.25}},
    ["rbxassetid://3486906742"] = {name = "Dogmobile", prices = {["default"] = 304.5}},
    ["rbxassetid://2880427418"] = {name = "Donut Cycle", prices = {["default"] = 14.44}},
    ["rbxassetid://3486907843"] = {name = "Donut Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2782643731"] = {name = "Douglas", prices = {["default"] = 10.44}},
    ["rbxassetid://1509391407"] = {name = "Duck Scooter", prices = {["default"] = 31.49}},
    ["rbxassetid://9291032374"] = {name = "Egg Delivery Machine", prices = {["default"] = 5.25}},
    ["rbxassetid://1509377123"] = {name = "Emoji Scooter", prices = {["default"] = 13.11}},
    ["rbxassetid://9973767611"] = {name = "Harvest Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://9973768669"] = {name = "Tractor", prices = {["default"] = 2.1}},
    ["rbxassetid://1307341332"] = {name = "Fidget Skateboard", prices = {["default"] = 10.5}},
    ["rbxassetid://1306904101"] = {name = "Fissy Skateboard", prices = {["default"] = 28.59}},
    ["rbxassetid://4823285384"] = {name = "Flower Wagon", prices = {["default"] = 6.57}},
    ["rbxassetid://7475653998"] = {name = "Fossil Paw Helicopter", prices = {["default"] = 2.61}},
    ["rbxassetid://9406027381"] = {name = "Starter Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://6475609765"] = {name = "Futuristic Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291832"] = {name = "Ghost Vehicle", prices = {["default"] = 1500.5}},
    ["rbxassetid://10905638416"] = {name = "Ancient Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760422"] = {name = "Bat Face Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://10919870588"] = {name = "Dapper Friend Carrier", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760559"] = {name = "Dirt Bike Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10967588257"] = {name = "Hot Tub Muscle Car", prices = {["default"] = 77.44}},
    ["rbxassetid://10905207734"] = {name = "Soapy Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9037078630"] = {name = "Horse And Carriage", prices = {["default"] = 221.82}},
    ["rbxassetid://10913434990"] = {name = "Unstable Triangle Car", prices = {["default"] = 6.5}},
    ["rbxassetid://8979306571"] = {name = "Wizard Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1512770654"] = {name = "Glass Scooter", prices = {["default"] = 7.83}},
    ["rbxassetid://1306903971"] = {name = "Glass Skateboard", prices = {["default"] = 9.16}},
    ["rbxassetid://1256627375"] = {name = "Glass Snowboard", prices = {["default"] = 41.97}},
    ["rbxassetid://1064481531"] = {name = "GoKart", prices = {["default"] = 164.07}},
    ["rbxassetid://1509326491"] = {name = "Gold Scooter", prices = {["default"] = 7.88}},
    ["rbxassetid://1306902802"] = {name = "Gold Skateboard", prices = {["default"] = 9.27}},
    ["rbxassetid://1265129435"] = {name = "Gold Snowboard", prices = {["default"] = 430.25}},
    ["rbxassetid://12519249137"] = {name = "Bumper Car", prices = {["default"] = 2.1}},
    ["rbxassetid://12519249424"] = {name = "Circus Ball Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265134428"] = {name = "Green Neon Snowboard", prices = {["default"] = 11525.37}},
    ["rbxassetid://7839195952"] = {name = "Halloween Black Ponycycle", prices = {["default"] = 14.12}},
    ["rbxassetid://11119263404"] = {name = "Headless Horseman's Biplane", prices = {["default"] = 2.63}},
    ["rbxassetid://10920073281"] = {name = "Throwing Knife Target", prices = {["default"] = 2.1}},
    ["rbxassetid://10920073157"] = {name = "Shadow Rider", prices = {["default"] = 28.88}},
    ["rbxassetid://11125166616"] = {name = "Unicorn Zombie Ponycycle", prices = {["default"] = 8.06}},
    ["rbxassetid://2848331544"] = {name = "Heart Hoverboard", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670919"] = {name = "Horse Cycle", prices = {["default"] = 304.5}},
    ["rbxassetid://3163531592"] = {name = "Traveling House", prices = {["default"] = 22.32}},
    ["rbxassetid://4382798606"] = {name = "Hoverboard", prices = {["default"] = 5.6}},
    ["rbxassetid://6475613264"] = {name = "Hovercar", prices = {["default"] = 2.63}},
    ["rbxassetid://4797807001"] = {name = "Human Bubble", prices = {["default"] = 2.1}},
    ["rbxassetid://4588192578"] = {name = "Ice Cream Truck", prices = {["default"] = 15.73}},
    ["rbxassetid://4470749585"] = {name = "Ice Queen Sleigh", prices = {["default"] = 2.1}},
    ["rbxassetid://1509333762"] = {name = "Ice Scooter", prices = {["default"] = 4.62}},
    ["rbxassetid://1265129203"] = {name = "Ice Snowboard", prices = {["default"] = 328.13}},
    ["rbxassetid://6504033516"] = {name = "Imagination Box", prices = {["default"] = 2.1}},
    ["rbxassetid://10619155042"] = {name = "Street Racer", prices = {["default"] = 15.72}},
    ["rbxassetid://2749267159"] = {name = "Limo", prices = {["default"] = 2.1}},
    ["rbxassetid://8665606953"] = {name = "Dragon Train", prices = {["default"] = 87.94}},
    ["rbxassetid://11758583286"] = {name = "Crescent Moon Car", prices = {["default"] = 217.88}},
    ["rbxassetid://6276452323"] = {name = "Lunar Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://7165482478"] = {name = "Magical Girl Car", prices = {["default"] = 7.24}},
    ["rbxassetid://7368045552"] = {name = "Magical Princess Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1306902978"] = {name = "Melon Skateboard", prices = {["default"] = 23.14}},
    ["rbxassetid://3009779540"] = {name = "Monocycle", prices = {["default"] = 38.07}},
    ["rbxassetid://1512742703"] = {name = "Mono-Moped", prices = {["default"] = 65.62}},
    ["rbxassetid://2758236960"] = {name = "Moped", prices = {["default"] = 21}},
    ["rbxassetid://2758237011"] = {name = "Motorcycle", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264226"] = {name = "Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://1306911569"] = {name = "Neon Black Skateboard", prices = {["default"] = 1076.59}},
    ["rbxassetid://1509338320"] = {name = "Neon Blue Scooter", prices = {["default"] = 42}},
    ["rbxassetid://1306907175"] = {name = "Neon Blue Skateboard", prices = {["default"] = 81.38}},
    ["rbxassetid://1509342200"] = {name = "Neon Green Scooter", prices = {["default"] = 31.17}},
    ["rbxassetid://1306907671"] = {name = "Neon Green Skateboard", prices = {["default"] = 32.47}},
    ["rbxassetid://1509338451"] = {name = "Neon Orange Scooter", prices = {["default"] = 23.61}},
    ["rbxassetid://1306907450"] = {name = "Neon Orange Skateboard", prices = {["default"] = 24.94}},
    ["rbxassetid://1509339156"] = {name = "Neon Pink Scooter", prices = {["default"] = 137.69}},
    ["rbxassetid://1306911771"] = {name = "Neon Pink Skateboard", prices = {["default"] = 228.38}},
    ["rbxassetid://1509341495"] = {name = "Neon Red Scooter", prices = {["default"] = 28.27}},
    ["rbxassetid://1306907886"] = {name = "Neon Red Skateboard", prices = {["default"] = 26.25}},
    ["rbxassetid://1256625563"] = {name = "Orange Neon Snowboard", prices = {["default"] = 35.44}},
    ["rbxassetid://1509340494"] = {name = "Neon White Scooter", prices = {["default"] = 28.88}},
    ["rbxassetid://1309919907"] = {name = "Neon White Skateboard", prices = {["default"] = 64.32}},
    ["rbxassetid://2860616613"] = {name = "Offroader", prices = {["default"] = 2.1}},
    ["rbxassetid://1265130049"] = {name = "Pink Neon Snowboard", prices = {["default"] = 2151.23}},
    ["rbxassetid://1509329807"] = {name = "Pink Scooter", prices = {["default"] = 3.94}},
    ["rbxassetid://1306898507"] = {name = "Pink Skateboard", prices = {["default"] = 7.76}},
    ["rbxassetid://4361545125"] = {name = "Pizza Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://7368040075"] = {name = "Plant Powered Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9837424665"] = {name = "Rainbow Trail Magic Carpet", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601262"] = {name = "Prince Carriage", prices = {["default"] = 5.81}},
    ["rbxassetid://2854601314"] = {name = "Princess Carriage", prices = {["default"] = 23.63}},
    ["rbxassetid://4115248893"] = {name = "Pumpkin Carriage", prices = {["default"] = 82.58}},
    ["rbxassetid://7475654312"] = {name = "Racing Monoplane", prices = {["default"] = 2.1}},
    ["rbxassetid://10967874847"] = {name = "Galleon", prices = {["default"] = 2.1}},
    ["rbxassetid://10967808228"] = {name = "Old Sail Boat", prices = {["default"] = 2.41}},
    ["rbxassetid://8481992442"] = {name = "RGB Monster Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992324"] = {name = "RGB UFO", prices = {["default"] = 2.63}},
    ["rbxassetid://5882026006"] = {name = "Ribcage Carriage", prices = {["default"] = 3.93}},
    ["rbxassetid://1265128894"] = {name = "Roblox Snowboard", prices = {["default"] = 716.37}},
    ["rbxassetid://4797807111"] = {name = "Rocket Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://7368052482"] = {name = "Rocket Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://1257419042"] = {name = "Rocket Sled", prices = {["default"] = 1210.3}},
    ["rbxassetid://4564588042"] = {name = "Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601162"] = {name = "Royal Carriage", prices = {["default"] = 6.57}},
    ["rbxassetid://13741294258"] = {name = "Giant Cheetah Mount", prices = {["default"] = 472.5}},
    ["rbxassetid://4470749525"] = {name = "Santa's Sleigh", prices = {["default"] = 11.82}},
    ["rbxassetid://4470749209"] = {name = "Sled", prices = {["default"] = 2.1}},
    ["rbxassetid://9342853829"] = {name = "Snow Plow", prices = {["default"] = 2.1}},
    ["rbxassetid://9343367876"] = {name = "Tundra Exploration Machine", prices = {["default"] = 2.1}},
    ["rbxassetid://1265142495"] = {name = "Snow Snowboard", prices = {["default"] = 317.75}},
    ["rbxassetid://7165482648"] = {name = "Speedboat", prices = {["default"] = 2.1}},
    ["rbxassetid://12719600101"] = {name = "Daisymobile", prices = {["default"] = 35.44}},
    ["rbxassetid://12792507038"] = {name = "Flower Truck", prices = {["default"] = 157.05}},
    ["rbxassetid://12996592162"] = {name = "Lavender Teapot Carriage", prices = {["default"] = 46.71}},
    ["rbxassetid://12917527253"] = {name = "Rabbit Helicopter", prices = {["default"] = 32.82}},
    ["rbxassetid://12996592079"] = {name = "Rose Petal Carriage", prices = {["default"] = 95.81}},
    ["rbxassetid://12996592010"] = {name = "Royal Crown Carriage", prices = {["default"] = 14.44}},
    ["rbxassetid://6504033423"] = {name = "Squirrel Car", prices = {["default"] = 2.1}},
    ["rbxassetid://6798176757"] = {name = "Standard Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://6797010981"] = {name = "Standard Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10224002323"] = {name = "Emperor's Chariot", prices = {["default"] = 16.15}},
    ["rbxassetid://10202931873"] = {name = "Orchid Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://10202932215"] = {name = "Hovercraft", prices = {["default"] = 2.1}},
    ["rbxassetid://10224209770"] = {name = "Planetary Core Car", prices = {["default"] = 2.1}},
    ["rbxassetid://10203332627"] = {name = "Medieval Wagon", prices = {["default"] = 2.1}},
    ["rbxassetid://13607580379"] = {name = "Beach Buggy", prices = {["default"] = 2.63}},
    ["rbxassetid://13683679951"] = {name = "Crabby Cruiser", prices = {["default"] = 37.41}},
    ["rbxassetid://3579315827"] = {name = "Surfboard", prices = {["default"] = 2.1}},
    ["rbxassetid://3186425945"] = {name = "SUV", prices = {["default"] = 8.4}},
    ["rbxassetid://1614139188"] = {name = "Multi-Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8727492188"] = {name = "Black Cab", prices = {["default"] = 3.94}},
    ["rbxassetid://8727477150"] = {name = "Yellow Taxi Cab", prices = {["default"] = 5.23}},
    ["rbxassetid://2783002443"] = {name = "Tiffany", prices = {["default"] = 15.74}},
    ["rbxassetid://3206264796"] = {name = "Tiny Convertible", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671636"] = {name = "Unicorn Cycle", prices = {["default"] = 194.61}},
    ["rbxassetid://3142180107"] = {name = "Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231299"] = {name = "Bicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506670"] = {name = "Family Car", prices = {["default"] = 2.1}},
    ["rbxassetid://8925104785"] = {name = "Gyrocopter", prices = {["default"] = 72.09}},
    ["rbxassetid://8859231666"] = {name = "Classic Helicopter", prices = {["default"] = 2.1}},
    ["rbxassetid://8860682054"] = {name = "Classic Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231811"] = {name = "Motorbike", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506795"] = {name = "Off-Road Car", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506884"] = {name = "Open Top Speeder", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231943"] = {name = "Classic Airplane", prices = {["default"] = 2.1}},
    ["rbxassetid://9108507006"] = {name = "Sports Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8859232022"] = {name = "Tandem Bicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265135075"] = {name = "White Neon Snowboard", prices = {["default"] = 395.96}},
    ["rbxassetid://1509328859"] = {name = "White Scooter", prices = {["default"] = 49.35}},
    ["rbxassetid://1306898856"] = {name = "White Skateboard", prices = {["default"] = 7.86}},
    ["rbxassetid://1256624956"] = {name = "White Snowboard", prices = {["default"] = 7.16}},
    ["rbxassetid://7165482807"] = {name = "Wing Trunk Car", prices = {["default"] = 10.48}},
    ["rbxassetid://8080952782"] = {name = "Festive Deliveries Present Truck", prices = {["default"] = 11.53}},
    ["rbxassetid://8190703270"] = {name = "Festive Deliveries Sleigh", prices = {["default"] = 6.43}},
    ["rbxassetid://7975097837"] = {name = "Festive Ice Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://11697121962"] = {name = "Candy Snowmobile", prices = {["default"] = 13.13}},
    ["rbxassetid://11574949668"] = {name = "Giant Snowball", prices = {["default"] = 31.82}},
    ["rbxassetid://11764928443"] = {name = "Gingerbread Sleigh", prices = {["default"] = 26.25}},
    ["rbxassetid://11706055135"] = {name = "Husky Sled", prices = {["default"] = 14.15}},
    ["rbxassetid://11466900358"] = {name = "Icebreaker Ship", prices = {["default"] = 2.1}},
    ["rbxassetid://11768005537"] = {name = "Ice Plane", prices = {["default"] = 7.76}},
    ["rbxassetid://11706157454"] = {name = "Snowblower Toboggan", prices = {["default"] = 2.1}},
    ["rbxassetid://11582939967"] = {name = "Strawberry Shortcake Skates", prices = {["default"] = 3.93}},
    ["rbxassetid://11582928541"] = {name = "Strawberry Shortcake Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807321"] = {name = "Witch's Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1509321524"] = {name = "Wood Scooter", prices = {["default"] = 6.57}},
    ["rbxassetid://1306899055"] = {name = "Wood Skateboard", prices = {["default"] = 11.81}},
    ["rbxassetid://4361544852"] = {name = "Airplane Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4797806115"] = {name = "Angelic Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671618"] = {name = "Anna Rattle", prices = {["default"] = 15.69}},
    ["rbxassetid://4712355837"] = {name = "Astro Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4115251996"] = {name = "Axe Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://2657667102"] = {name = "Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779116"] = {name = "Balloons", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779170"] = {name = "Banana Plush", prices = {["default"] = 3.86}},
    ["rbxassetid://3009779233"] = {name = "Banana Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248143"] = {name = "Banjo", prices = {["default"] = 4.45}},
    ["rbxassetid://4470749845"] = {name = "Bauble Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468615"] = {name = "Briefcase Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907018"] = {name = "Bubblegum Machine Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046064"] = {name = "Bunny Plush", prices = {["default"] = 3.84}},
    ["rbxassetid://4470749083"] = {name = "Candle", prices = {["default"] = 2.1}},
    ["rbxassetid://6710107927"] = {name = "Candy Cannon", prices = {["default"] = 5906.25}},
    ["rbxassetid://3082046250"] = {name = "Carrot Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035756"] = {name = "Cat Plush", prices = {["default"] = 11.05}},
    ["rbxassetid://3009779289"] = {name = "Caticorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3082047003"] = {name = "Chick Plush", prices = {["default"] = 10.49}},
    ["rbxassetid://3082046215"] = {name = "Chocolate Bunny Balloon", prices = {["default"] = 5.13}},
    ["rbxassetid://1257271764"] = {name = "Christmas Cat Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://1257273388"] = {name = "Christmas Doge Rattle", prices = {["default"] = 12.47}},
    ["rbxassetid://4470749153"] = {name = "Cookie Dough Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://10979219546"] = {name = "Cotton Candy Stand", prices = {["default"] = 84.71}},
    ["rbxassetid://4115248463"] = {name = "Creepy Balloon", prices = {["default"] = 3.82}},
    ["rbxassetid://2408035767"] = {name = "Croc Plush", prices = {["default"] = 5.24}},
    ["rbxassetid://4115248599"] = {name = "Crossbow Grappling Hook", prices = {["default"] = 2.63}},
    ["rbxassetid://5061468734"] = {name = "Cymbal Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://4822522594"] = {name = "Dandelion Propeller", prices = {["default"] = 4.98}},
    ["rbxassetid://4797806584"] = {name = "Didgeridoo", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779323"] = {name = "Donut Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3454109877"] = {name = "Donut Throw Toy", prices = {["default"] = 717.45}},
    ["rbxassetid://3486907555"] = {name = "Dragon Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779349"] = {name = "Duck Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046102"] = {name = "Easter Bunny Plush", prices = {["default"] = 23.62}},
    ["rbxassetid://1555803323"] = {name = "Egg Rattle", prices = {["default"] = 3.94}},
    ["rbxassetid://2408051109"] = {name = "Elephant Plush", prices = {["default"] = 3.86}},
    ["rbxassetid://4470750254"] = {name = "Elf Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://2657668953"] = {name = "Elf Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://5882028408"] = {name = "Eyeball Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035763"] = {name = "Fancy Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052395"] = {name = "Fancy Umbrella", prices = {["default"] = 2.63}},
    ["rbxassetid://3009779377"] = {name = "Flower Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291815"] = {name = "Flying Broomstick", prices = {["default"] = 4403.57}},
    ["rbxassetid://3454109803"] = {name = "Football Throw Toy", prices = {["default"] = 52.49}},
    ["rbxassetid://7368042855"] = {name = "Galaxy Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749638"] = {name = "Gift Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://1310513344"] = {name = "Glider", prices = {["default"] = 36.75}},
    ["rbxassetid://6936627177"] = {name = "Golden Maned Unicorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3142180004"] = {name = "Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907282"] = {name = "Griffin Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://1419098937"] = {name = "Heart Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://1419099271"] = {name = "Heart Plushie", prices = {["default"] = 3.93}},
    ["rbxassetid://2848331436"] = {name = "Heart Rattle", prices = {["default"] = 104.85}},
    ["rbxassetid://2657670910"] = {name = "Horse Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://3818347838"] = {name = "Hotdog Stand", prices = {["default"] = 4.39}},
    ["rbxassetid://4470749277"] = {name = "Ice Club Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779419"] = {name = "Ice Cream Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://4361546643"] = {name = "Ice Cream Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749342"] = {name = "Ice Pick Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052390"] = {name = "Inflatable Sword", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051119"] = {name = "Jackhammer", prices = {["default"] = 3.26}},
    ["rbxassetid://3486908136"] = {name = "Kangaroo Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4822522509"] = {name = "Lavender Bundle", prices = {["default"] = 2.1}},
    ["rbxassetid://3523677453"] = {name = "Lemonade Stand", prices = {["default"] = 2.35}},
    ["rbxassetid://6475613071"] = {name = "Lime Slice Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051107"] = {name = "Llama Plush", prices = {["default"] = 7.82}},
    ["rbxassetid://4661940658"] = {name = "Magic House Door", prices = {["default"] = 14.97}},
    ["rbxassetid://3009779472"] = {name = "Marsh Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779496"] = {name = "Marsh Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://5057099190"] = {name = "Monkey Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099046"] = {name = "Monkey Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670913"] = {name = "Noob Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779607"] = {name = "Octopus Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749788"] = {name = "Ornament Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670921"] = {name = "Phoenix Plush", prices = {["default"] = 9.44}},
    ["rbxassetid://7368034465"] = {name = "Pink Cat Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544972"] = {name = "Plunger Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051114"] = {name = "Puppy Plush", prices = {["default"] = 31.5}},
    ["rbxassetid://3082046011"] = {name = "Rabbit Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055079"] = {name = "Rainbow Wand", prices = {["default"] = 8.61}},
    ["rbxassetid://4470749750"] = {name = "Reindeer Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779583"] = {name = "Rocket Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749474"] = {name = "Santa Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750189"] = {name = "Santa Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468835"] = {name = "Scroll Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://6475612857"] = {name = "Shuttle Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5882028350"] = {name = "Skull Drum", prices = {["default"] = 3.89}},
    ["rbxassetid://4470749413"] = {name = "Sleigh Bells Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://6059308940"] = {name = "Snowball Launcher", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671626"] = {name = "Snowman Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749691"] = {name = "Snowman Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750120"] = {name = "Sock Chew Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052387"] = {name = "Squid Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468930"] = {name = "Staff Ingredient", prices = {["default"] = 9.18}},
    ["rbxassetid://6768659222"] = {name = "Standard Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055085"] = {name = "Starpower Wand", prices = {["default"] = 65.63}},
    ["rbxassetid://3009779638"] = {name = "Telescope Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4710374217"] = {name = "Tennis Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4464390422"] = {name = "Turkey Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://3977264097"] = {name = "Unicorn Leash", prices = {["default"] = 8.61}},
    ["rbxassetid://3570154347"] = {name = "Unicorn Plush", prices = {["default"] = 169.32}},
    ["rbxassetid://2408055086"] = {name = "Wooden Pogo", prices = {["default"] = 6.57}},
    ["rbxassetid://4155284126"] = {name = "Zombie Buffalo Plush", prices = {["default"] = 17.99}},
    ["rbxassetid://4880426741"] = {name = "Adventurer's Hood", prices = {["default"] = 3.56}},
    ["rbxassetid://4880426585"] = {name = "Adventurer's Sword", prices = {["default"] = 11.82}},
    ["rbxassetid://5726048254"] = {name = "Amber Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973461"] = {name = "Angel Wings", prices = {["default"] = 1181.23}},
    ["rbxassetid://6380734633"] = {name = "Antenna", prices = {["default"] = 2.1}},
    ["rbxassetid://4849972567"] = {name = "Aviators", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973554"] = {name = "Bat Wings", prices = {["default"] = 11.65}},
    ["rbxassetid://6380843886"] = {name = "Bee Hive", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734557"] = {name = "Bee Wings", prices = {["default"] = 7.77}},
    ["rbxassetid://4849973352"] = {name = "Beret", prices = {["default"] = 2.1}},
    ["rbxassetid://5881347869"] = {name = "Bewitched Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://5415514537"] = {name = "Black 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415514707"] = {name = "Black Boots", prices = {["default"] = 26.24}},
    ["rbxassetid://5415514845"] = {name = "Black Cozy Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515017"] = {name = "Black Designer Backpack", prices = {["default"] = 12.69}},
    ["rbxassetid://4849975075"] = {name = "Black Fedora", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515284"] = {name = "Black Hightops", prices = {["default"] = 5.25}},
    ["rbxassetid://5415515507"] = {name = "Black Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426690"] = {name = "Black Scarf", prices = {["default"] = 166.69}},
    ["rbxassetid://5415515653"] = {name = "Black Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5444594385"] = {name = "Blue Butterfly Wings", prices = {["default"] = 22.32}},
    ["rbxassetid://4849980085"] = {name = "Blue Cat Ear Headphones", prices = {["default"] = 13.65}},
    ["rbxassetid://5415515800"] = {name = "Blue Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048365"] = {name = "Bone Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426624"] = {name = "Briefcase", prices = {["default"] = 2.1}},
    ["rbxassetid://6706595341"] = {name = "Bunny Ear Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975457"] = {name = "Buttoned Ushanka", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978837"] = {name = "Buzz Off! Skateboard", prices = {["default"] = 5.18}},
    ["rbxassetid://5415516304"] = {name = "Cassette", prices = {["default"] = 3.56}},
    ["rbxassetid://4849975557"] = {name = "Chef Hat", prices = {["default"] = 21}},
    ["rbxassetid://6380734302"] = {name = "Cherry Earrings", prices = {["default"] = 4.86}},
    ["rbxassetid://6706591422"] = {name = "Chick Backpack", prices = {["default"] = 2.63}},
    ["rbxassetid://6706592723"] = {name = "Chick Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975633"] = {name = "Chicken Hat", prices = {["default"] = 16.35}},
    ["rbxassetid://4849972658"] = {name = "Clout Goggles", prices = {["default"] = 3.67}},
    ["rbxassetid://4849975702"] = {name = "Conductor Hat", prices = {["default"] = 8.55}},
    ["rbxassetid://4936545219"] = {name = "Cutlass", prices = {["default"] = 3.87}},
    ["rbxassetid://4849972740"] = {name = "Cyborg Shades", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037745"] = {name = "Daisy Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7601648534"] = {name = "Eco Blue Reusable Bottle Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542826699"] = {name = "Eco Blue Solar Panel Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810947"] = {name = "Eco Brown Branch Headphones", prices = {["default"] = 4.6}},
    ["rbxassetid://7542815049"] = {name = "Eco Brown Hiking Backpack", prices = {["default"] = 69.57}},
    ["rbxassetid://7542816175"] = {name = "Eco Green Leaf Afro", prices = {["default"] = 2.1}},
    ["rbxassetid://7542816369"] = {name = "Eco Green Leaf Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810810"] = {name = "Eco Orange Leaf Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542820583"] = {name = "Eco Orange Maple Cape", prices = {["default"] = 5.97}},
    ["rbxassetid://7542810709"] = {name = "Eco Orange Maple Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542817978"] = {name = "Eco Orange Maple Leaf Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://7542823324"] = {name = "Eco Orange Pumpkin Eyepatch", prices = {["default"] = 4.08}},
    ["rbxassetid://7542824283"] = {name = "Eco Orange Pumpkin Pie Wings", prices = {["default"] = 61.69}},
    ["rbxassetid://7542813412"] = {name = "Eco Red Cranberry Branch Wings", prices = {["default"] = 19.25}},
    ["rbxassetid://7542821672"] = {name = "Eco Red Mushroom Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://6706593596"] = {name = "Egg Barrette", prices = {["default"] = 2.1}},
    ["rbxassetid://6706594347"] = {name = "Egg Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4850383048"] = {name = "Elf Hat", prices = {["default"] = 19.29}},
    ["rbxassetid://4849976006"] = {name = "Explorer Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://6060998776"] = {name = "Festive Tree Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278462"] = {name = "Firey Aura", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979365"] = {name = "First Aid Bag", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976218"] = {name = "Flamenco Hat", prices = {["default"] = 5.25}},
    ["rbxassetid://6437127230"] = {name = "Flower Collar", prices = {["default"] = 3.08}},
    ["rbxassetid://6380734218"] = {name = "Flower Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://5415517076"] = {name = "Flowery Hair Bow", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048455"] = {name = "Forgotten Flower", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734014"] = {name = "Froggy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://6060998635"] = {name = "Fur Boots", prices = {["default"] = 2.37}},
    ["rbxassetid://5415517473"] = {name = "Gold Chain", prices = {["default"] = 104.56}},
    ["rbxassetid://5415517604"] = {name = "Gold Circle Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://5415517745"] = {name = "Gold Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979471"] = {name = "Golden Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730894"] = {name = "Goth Shoes", prices = {["default"] = 117.58}},
    ["rbxassetid://4849976420"] = {name = "Green Lotus", prices = {["default"] = 8.76}},
    ["rbxassetid://7368039312"] = {name = "Growing Flower Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4489907389"] = {name = "Halo", prices = {["default"] = 2151.23}},
    ["rbxassetid://5444594659"] = {name = "Handheld", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976512"] = {name = "Head Chef", prices = {["default"] = 115.5}},
    ["rbxassetid://5067924536"] = {name = "Head Tie", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037642"] = {name = "Headband", prices = {["default"] = 6.57}},
    ["rbxassetid://4849979572"] = {name = "Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521592"] = {name = "Hoop Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991420"] = {name = "Ice Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991330"] = {name = "Ice Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991245"] = {name = "Ice Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973617"] = {name = "Jade Moth Wings", prices = {["default"] = 59.07}},
    ["rbxassetid://4849979214"] = {name = "Jeff's Nametag", prices = {["default"] = 72.17}},
    ["rbxassetid://5415517859"] = {name = "Jetpack", prices = {["default"] = 13.84}},
    ["rbxassetid://5067924626"] = {name = "Kitsune Mask", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973992"] = {name = "Lavender Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730364"] = {name = "Leaf Wings", prices = {["default"] = 3.92}},
    ["rbxassetid://6380730271"] = {name = "Leprechaun Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278902"] = {name = "Luggage", prices = {["default"] = 2.59}},
    ["rbxassetid://5067924890"] = {name = "Monkey King Crown", prices = {["default"] = 61.32}},
    ["rbxassetid://4849977086"] = {name = "Monocle", prices = {["default"] = 6.88}},
    ["rbxassetid://4849979887"] = {name = "Moon Tome", prices = {["default"] = 3.98}},
    ["rbxassetid://4849976759"] = {name = "Morion", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048545"] = {name = "Nautilus Shell Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976912"] = {name = "Ninja Headband", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037449"] = {name = "Orange Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727237"] = {name = "Orange Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977244"] = {name = "Party Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://5415523249"] = {name = "Pearl Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727177"] = {name = "Picnic Basket", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518324"] = {name = "Pink 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518474"] = {name = "Pink Boots", prices = {["default"] = 8.21}},
    ["rbxassetid://5444594884"] = {name = "Pink Butterfly Wings", prices = {["default"] = 6.47}},
    ["rbxassetid://4849979637"] = {name = "Pink Cat Ear Headphones", prices = {["default"] = 47.25}},
    ["rbxassetid://5415518613"] = {name = "Pink Designer Backpack", prices = {["default"] = 5.24}},
    ["rbxassetid://4849972826"] = {name = "Pink Heart Glasses", prices = {["default"] = 77.44}},
    ["rbxassetid://5457768184"] = {name = "Pink Hightops", prices = {["default"] = 2.55}},
    ["rbxassetid://5415518811"] = {name = "Pink Instant Camera", prices = {["default"] = 7.33}},
    ["rbxassetid://4849977427"] = {name = "Pink Lotus", prices = {["default"] = 2.1}},
    ["rbxassetid://5415520296"] = {name = "Pink Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977514"] = {name = "Pirate Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://5444711861"] = {name = "Platinum Tiara", prices = {["default"] = 14.44}},
    ["rbxassetid://4849977607"] = {name = "Propeller Hat", prices = {["default"] = 119.44}},
    ["rbxassetid://4849972928"] = {name = "Purple Heart Glasses", prices = {["default"] = 6.82}},
    ["rbxassetid://6380727007"] = {name = "Purple Masquerade Mask", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977695"] = {name = "Purple Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037362"] = {name = "Rain Boots", prices = {["default"] = 69.51}},
    ["rbxassetid://5415520831"] = {name = "Rain Hat", prices = {["default"] = 3.94}},
    ["rbxassetid://7498079214"] = {name = "RB Battles Trophy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977830"] = {name = "Red Beanie", prices = {["default"] = 2.1}},
    ["rbxassetid://6380847814"] = {name = "Red Masquerade Mask", prices = {["default"] = 3.93}},
    ["rbxassetid://5415520972"] = {name = "Red Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521183"] = {name = "Red Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973276"] = {name = "Reindeer Antlers", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495361"] = {name = "Respectful Mustache", prices = {["default"] = 78.75}},
    ["rbxassetid://8151013513"] = {name = "RGB Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978102"] = {name = "Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495425"] = {name = "Ruff", prices = {["default"] = 58.1}},
    ["rbxassetid://4850382817"] = {name = "Santa Hat", prices = {["default"] = 94.66}},
    ["rbxassetid://5881348094"] = {name = "Scythe", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278537"] = {name = "Shadow Aura", prices = {["default"] = 26.25}},
    ["rbxassetid://4849980009"] = {name = "Shadow Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973681"] = {name = "Shadow Wings", prices = {["default"] = 110.25}},
    ["rbxassetid://4849973100"] = {name = "Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521379"] = {name = "Silver Chain", prices = {["default"] = 2.1}},
    ["rbxassetid://4849974099"] = {name = "Skeleton Shell", prices = {["default"] = 2.1}},
    ["rbxassetid://4849974434"] = {name = "Spike Collar", prices = {["default"] = 19.46}},
    ["rbxassetid://6380723429"] = {name = "Strawberry Hat", prices = {["default"] = 60.64}},
    ["rbxassetid://4849975162"] = {name = "Sun Tome", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976090"] = {name = "Sushi Skateboard", prices = {["default"] = 62.99}},
    ["rbxassetid://4849976985"] = {name = "Turtle Shell", prices = {["default"] = 5.25}},
    ["rbxassetid://4849978035"] = {name = "Watermelon Backpack", prices = {["default"] = 5.12}},
    ["rbxassetid://5415522533"] = {name = "White Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979019"] = {name = "Windup Key", prices = {["default"] = 11.54}},
    ["rbxassetid://4849977314"] = {name = "Witch Hat", prices = {["default"] = 3.28}},
    ["rbxassetid://4849978608"] = {name = "Wizard Hat", prices = {["default"] = 3.23}},
    ["rbxassetid://5415522859"] = {name = "Yellow Designer Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://5415522973"] = {name = "Yellow Instant Camera", prices = {["default"] = 16.15}},
    ["rbxassetid://5415523115"] = {name = "Yellow Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277758"] = {name = "Airplane Stroller", prices = {["default"] = 30.06}},
    ["rbxassetid://2657667120"] = {name = "Baby Basket Stroller", prices = {["default"] = 39.38}},
    ["rbxassetid://2761277454"] = {name = "Balloon Stroller", prices = {["default"] = 3.93}},
    ["rbxassetid://3009779202"] = {name = "Banana Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046286"] = {name = "Bunny Stroller", prices = {["default"] = 28.33}},
    ["rbxassetid://3009779260"] = {name = "Cannon Stroller", prices = {["default"] = 7.87}},
    ["rbxassetid://3269748269"] = {name = "Car Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6475616233"] = {name = "Catapult Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248341"] = {name = "Cauldron Stroller", prices = {["default"] = 6.5}},
    ["rbxassetid://2408051111"] = {name = "Cradle Stroller", prices = {["default"] = 182.44}},
    ["rbxassetid://4361544460"] = {name = "Crate Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3486905775"] = {name = "Dog House Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1408016951"] = {name = "Double Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1406692267"] = {name = "Droplet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277656"] = {name = "Duck Stroller", prices = {["default"] = 52.5}},
    ["rbxassetid://3082046174"] = {name = "Easter Egg Stroller", prices = {["default"] = 72.19}},
    ["rbxassetid://2761277703"] = {name = "Egg Stroller", prices = {["default"] = 1844.69}},
    ["rbxassetid://4822522123"] = {name = "Flower Stroller", prices = {["default"] = 8.16}},
    ["rbxassetid://3009779395"] = {name = "French Fries Stroller", prices = {["default"] = 7.33}},
    ["rbxassetid://3082046130"] = {name = "Half Egg Stroller", prices = {["default"] = 39.25}},
    ["rbxassetid://3486906113"] = {name = "Hatched Egg Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2848462165"] = {name = "Heart Stroller", prices = {["default"] = 717.45}},
    ["rbxassetid://6475613319"] = {name = "High Heel Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6967530077"] = {name = "Hover Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670917"] = {name = "Ice Cream Stroller", prices = {["default"] = 31.37}},
    ["rbxassetid://3486906383"] = {name = "Kangaroo Stroller", prices = {["default"] = 6.3}},
    ["rbxassetid://7368046225"] = {name = "Lunar Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936630605"] = {name = "Magic Carpet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936629525"] = {name = "Magic Moon Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6309085791"] = {name = "Palanquin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936631399"] = {name = "Pelican Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670918"] = {name = "Pizza Stroller", prices = {["default"] = 8.81}},
    ["rbxassetid://3009779443"] = {name = "Popsicle Stroller", prices = {["default"] = 7.88}},
    ["rbxassetid://6936628317"] = {name = "Princess Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://5882036757"] = {name = "Pumpkin Stroller", prices = {["default"] = 3.92}},
    ["rbxassetid://2408052388"] = {name = "Quad Stroller", prices = {["default"] = 261.19}},
    ["rbxassetid://6710108407"] = {name = "Rainbow Stroller", prices = {["default"] = 120.75}},
    ["rbxassetid://4470748252"] = {name = "Reindeer Stroller", prices = {["default"] = 3.82}},
    ["rbxassetid://8526099597"] = {name = "RGB Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2981204560"] = {name = "Rocket Ship Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://13986982302"] = {name = "Shopping Cart Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936628967"] = {name = "Teacup Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2982964426"] = {name = "Throne Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671637"] = {name = "Trike Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544584"] = {name = "Triple Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277803"] = {name = "Unicorn Stroller", prices = {["default"] = 65.62}},
    ["rbxassetid://2466291803"] = {name = "Vampire Stroller", prices = {["default"] = 183.28}},
    ["rbxassetid://3066606234"] = {name = "Wheelbarrow Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://113061955717247"] = {name = "Admin Abuse Box", prices = {["default"] = 2.1}},
    ["rbxassetid://5888839551"] = {name = "Bat Box", prices = {["default"] = 59.06}},
    ["rbxassetid://4510471983"] = {name = "Golden Gift", prices = {["default"] = 1018.62}},
    ["rbxassetid://5057100696"] = {name = "Monkey Box", prices = {["default"] = 183.63}},
    ["rbxassetid://6240246974"] = {name = "Ox Box", prices = {["default"] = 8.7}},
    ["rbxassetid://5067925110"] = {name = "Premium Monkey Box", prices = {["default"] = 1376.65}},
    ["rbxassetid://4621220017"] = {name = "Rat Box", prices = {["default"] = 524.72}},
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