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
    ["rbxassetid://137637490639925"] = {name = "Royal Mistletroll", prices = {["default"] = 374.22, ["Ride"] = 328.13, ["Fly|Ride"] = 551.25, ["Neon"] = 9187.5, ["Neon|Ride"] = 3885, ["Neon|Fly|Ride"] = 1977.4, ["Mega|Fly|Ride"] = 6774.77}},
    ["rbxassetid://140355753768438"] = {name = "Moonbeam Peacock", prices = {["default"] = 389.06, ["Ride"] = 408.33, ["Fly|Ride"] = 565.22, ["Neon|Ride"] = 2047.5, ["Neon|Fly|Ride"] = 2822.13}},
    ["rbxassetid://18117855573"] = {name = "Balloon Unicorn", prices = {["default"] = 6563.82, ["Fly"] = 6633.18, ["Ride"] = 5906.25, ["Fly|Ride"] = 5249.99, ["Neon|Fly|Ride"] = 21434.12, ["Mega|Fly|Ride"] = 71447.41}},
    ["rbxassetid://75782719698946"] = {name = "Red Dutch Guinea Pig", prices = {["default"] = 98.44, ["Ride"] = 188.67, ["Fly|Ride"] = 277.7, ["Neon"] = 787.5, ["Neon|Ride"] = 780.94, ["Neon|Fly|Ride"] = 738.89, ["Mega|Fly|Ride"] = 4600.5}},
    ["rbxassetid://5067924142"] = {name = "Albino Monkey", prices = {["default"] = 684.46, ["Ride"] = 743.07, ["Fly|Ride"] = 615.57, ["Neon|Fly|Ride"] = 1775.82, ["Mega|Fly|Ride"] = 4987.5}},
    ["rbxassetid://108312620331321"] = {name = "Villain Gibbon", prices = {["default"] = 7.87, ["Ride"] = 33.45, ["Fly|Ride"] = 82.74, ["Neon"] = 34.13, ["Neon|Ride"] = 59.3, ["Neon|Fly|Ride"] = 457.58, ["Mega"] = 389.93, ["Mega|Ride"] = 456.06, ["Mega|Fly|Ride"] = 423.45}},
    ["rbxassetid://17255958862"] = {name = "Alicorn", prices = {["default"] = 2.1, ["Fly"] = 19.46, ["Ride"] = 14.44, ["Fly|Ride"] = 58.31, ["Neon"] = 16.95, ["Neon|Fly"] = 106.32, ["Neon|Ride"] = 40.69, ["Neon|Fly|Ride"] = 108.94, ["Mega"] = 129.17, ["Mega|Ride"] = 203.44, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://90170598608675"] = {name = "Moonbeam Butterfly", prices = {["default"] = 112.88, ["Ride"] = 156.65, ["Neon"] = 656.25, ["Neon|Fly"] = 846.86, ["Neon|Ride"] = 833.1, ["Neon|Fly|Ride"] = 1679.94, ["Mega"] = 1835.55, ["Mega|Ride"] = 1903.3, ["Mega|Fly|Ride"] = 1520.93}},
    ["rbxassetid://7126722445"] = {name = "Goldhorn", prices = {["default"] = 22.41, ["Ride"] = 42.11, ["Fly|Ride"] = 88.73, ["Neon|Ride"] = 164.07, ["Neon|Fly|Ride"] = 211.74, ["Mega"] = 2100, ["Mega|Ride"] = 2730, ["Mega|Fly|Ride"] = 731.75}},
    ["rbxassetid://13186021971"] = {name = "Cuddly Candle", prices = {["default"] = 19.19, ["Fly"] = 30.8, ["Ride"] = 22.32, ["Fly|Ride"] = 49.33, ["Neon"] = 184.17, ["Neon|Ride"] = 125.95, ["Neon|Fly|Ride"] = 210, ["Mega|Fly|Ride"] = 869.92}},
    ["rbxassetid://14146196672"] = {name = "Gargoyle", prices = {["default"] = 27.57, ["Fly"] = 136.84, ["Ride"] = 38.75, ["Fly|Ride"] = 78.75, ["Neon"] = 274.32, ["Neon|Fly"] = 342.03, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 303.4, ["Mega|Fly|Ride"] = 760.47}},
    ["rbxassetid://129762233626342"] = {name = "Royal Moon Egg", prices = {["default"] = 63}},
    ["rbxassetid://89693546199400"] = {name = "Cupid Dragon", prices = {["default"] = 377.16, ["Fly"] = 393.75, ["Ride"] = 410.69, ["Fly|Ride"] = 406.48, ["Neon|Fly|Ride"] = 1378.13, ["Mega|Ride"] = 5016.51, ["Mega|Fly|Ride"] = 4700.01}},
    ["rbxassetid://8665606875"] = {name = "Dancing Dragon", prices = {["default"] = 105, ["Fly"] = 129.94, ["Ride"] = 111.45, ["Fly|Ride"] = 126, ["Neon|Ride"] = 565.29, ["Neon|Fly|Ride"] = 590.63, ["Mega|Fly|Ride"] = 2034.38}},
    ["rbxassetid://110411427278536"] = {name = "Huntsman Robin", prices = {["default"] = 2.1, ["Ride"] = 25.41, ["Neon"] = 13.64, ["Neon|Ride"] = 61.41, ["Mega"] = 91.88, ["Mega|Ride"] = 319.7, ["Mega|Fly|Ride"] = 197.96}},
    ["rbxassetid://10925517718"] = {name = "Lava Dragon", prices = {["default"] = 114.19, ["Fly"] = 131.24, ["Ride"] = 127.32, ["Fly|Ride"] = 148.45, ["Neon"] = 500.07, ["Neon|Ride"] = 565.29, ["Neon|Fly|Ride"] = 393.75, ["Mega|Fly|Ride"] = 1811.24}},
    ["rbxassetid://4797806482"] = {name = "Diamond Griffin", prices = {["default"] = 2.1, ["Fly"] = 31.77, ["Ride"] = 17, ["Fly|Ride"] = 37, ["Neon"] = 15.25, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 56.44, ["Neon|Fly|Ride"] = 111.57, ["Mega"] = 1019.82, ["Mega|Ride"] = 283.5, ["Mega|Fly|Ride"] = 409.63}},
    ["rbxassetid://122648024705835"] = {name = "Scarebear", prices = {["default"] = 32.47, ["Ride"] = 39.38, ["Fly|Ride"] = 102.38, ["Neon"] = 128.62, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 236.25, ["Mega"] = 1100.91, ["Mega|Ride"] = 659.5, ["Mega|Fly|Ride"] = 1129.49}},
    ["rbxassetid://13104102169"] = {name = "Danger Egg", prices = {["default"] = 42}},
    ["rbxassetid://133163961974577"] = {name = "2D Doggy", prices = {["default"] = 57.75, ["Ride"] = 131.25, ["Fly|Ride"] = 393.75, ["Neon"] = 282.61, ["Neon|Fly"] = 423.45, ["Neon|Ride"] = 395.92, ["Neon|Fly|Ride"] = 456.06, ["Mega"] = 2117.13, ["Mega|Ride"] = 1587.85, ["Mega|Fly|Ride"] = 1785}},
    ["rbxassetid://126071806166898"] = {name = "Evil Chick", prices = {["default"] = 6.57, ["Ride"] = 28.88, ["Fly|Ride"] = 140.89, ["Neon"] = 52.5, ["Neon|Ride"] = 99.49, ["Neon|Fly|Ride"] = 273.65, ["Mega"] = 1755.78, ["Mega|Ride"] = 463.66, ["Mega|Fly|Ride"] = 412.13}},
    ["rbxassetid://5721843247"] = {name = "Dodo", prices = {["default"] = 52.5, ["Fly"] = 139.73, ["Ride"] = 55.1, ["Fly|Ride"] = 118.13, ["Neon"] = 853.08, ["Neon|Ride"] = 211.74, ["Neon|Fly|Ride"] = 338.75, ["Mega"] = 1575, ["Mega|Fly|Ride"] = 931.88}},
    ["rbxassetid://119640582603552"] = {name = "Violet Butterfly", prices = {["default"] = 49.33, ["Ride"] = 70.92, ["Neon"] = 210, ["Neon|Fly"] = 1129.49, ["Neon|Ride"] = 282.65, ["Neon|Fly|Ride"] = 367.33, ["Mega"] = 937.9, ["Mega|Ride"] = 4234.25, ["Mega|Fly|Ride"] = 1277.69}},
    ["rbxassetid://16088264958"] = {name = "Volcanic Rhino", prices = {["default"] = 30.72, ["Ride"] = 34.12, ["Fly|Ride"] = 103.74, ["Neon"] = 140.39, ["Neon|Ride"] = 338.58, ["Neon|Fly|Ride"] = 334.52, ["Mega"] = 1207.92, ["Mega|Ride"] = 1422.75, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://75251818654427"] = {name = "Apple Owl", prices = {["default"] = 48.23, ["Fly"] = 152.43, ["Ride"] = 82.58, ["Fly|Ride"] = 169.36, ["Neon"] = 157.47, ["Neon|Fly"] = 1129.49, ["Neon|Ride"] = 168, ["Neon|Fly|Ride"] = 423.45, ["Mega|Ride"] = 3175.69, ["Mega|Fly|Ride"] = 845.8}},
    ["rbxassetid://3181727433"] = {name = "Dragon", prices = {["default"] = 3.93, ["Fly"] = 14.42, ["Ride"] = 16.88, ["Fly|Ride"] = 37.05, ["Neon"] = 28.6, ["Neon|Fly"] = 59.07, ["Neon|Ride"] = 44.18, ["Neon|Fly|Ride"] = 99.94, ["Mega"] = 154.23, ["Mega|Fly"] = 27362.7, ["Mega|Ride"] = 239.25, ["Mega|Fly|Ride"] = 314.68}},
    ["rbxassetid://121496682360324"] = {name = "Sugar Axolotl", prices = {["default"] = 312.57, ["Ride"] = 338.71, ["Fly|Ride"] = 354.77, ["Neon"] = 853.13, ["Neon|Ride"] = 1691.59, ["Neon|Fly|Ride"] = 1262.78, ["Mega"] = 10585.57, ["Mega|Fly|Ride"] = 5421.94}},
    ["rbxassetid://11694854226"] = {name = "Shetland Pony Light Brown", prices = {["default"] = 15.75, ["Ride"] = 26.25, ["Fly|Ride"] = 141.84, ["Neon"] = 565.22, ["Neon|Ride"] = 98.44, ["Neon|Fly|Ride"] = 189.5}},
    ["rbxassetid://4797806957"] = {name = "Golden Unicorn", prices = {["default"] = 3.93, ["Fly"] = 32.82, ["Ride"] = 15.57, ["Fly|Ride"] = 44.6, ["Neon"] = 61.84, ["Neon|Ride"] = 69.86, ["Neon|Fly|Ride"] = 126.98, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 565.29}},
    ["rbxassetid://110822620060051"] = {name = "Frost Phoenix", prices = {["default"] = 54.77, ["Fly"] = 85.32, ["Ride"] = 69.49, ["Fly|Ride"] = 109.48, ["Neon"] = 227.07, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 290.07, ["Mega|Ride"] = 1181.25, ["Mega|Fly|Ride"] = 960.12}},
    ["rbxassetid://13894724323"] = {name = "Billy Goat", prices = {["default"] = 11.64, ["Ride"] = 28.6, ["Fly|Ride"] = 115.5, ["Neon"] = 70.75, ["Neon|Ride"] = 91.05, ["Neon|Fly|Ride"] = 211.68, ["Mega"] = 1575, ["Mega|Ride"] = 456.06, ["Mega|Fly|Ride"] = 453.08}},
    ["rbxassetid://123037843357105"] = {name = "Glormy Leo", prices = {["default"] = 162.49, ["Ride"] = 219.18, ["Fly|Ride"] = 263.95, ["Neon"] = 657.57, ["Neon|Ride"] = 609.2, ["Neon|Fly|Ride"] = 715.32, ["Mega"] = 6351.35, ["Mega|Fly|Ride"] = 2231.25}},
    ["rbxassetid://12479078933"] = {name = "Southeast Asia Egg", prices = {["default"] = 31.5}},
    ["rbxassetid://122739780018633"] = {name = "Quetzalcoatl", prices = {["default"] = 3.29, ["Fly"] = 23, ["Ride"] = 21, ["Fly|Ride"] = 61.4, ["Neon"] = 14.44, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 63.03, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 137.6, ["Mega|Fly"] = 224.1, ["Mega|Ride"] = 126, ["Mega|Fly|Ride"] = 233.63}},
    ["rbxassetid://70953296065239"] = {name = "Frostbite Bear", prices = {["default"] = 282.65, ["Fly"] = 423.39, ["Ride"] = 309.75, ["Fly|Ride"] = 321.56, ["Neon"] = 1672.5, ["Neon|Ride"] = 1378.13, ["Neon|Fly|Ride"] = 1521.19, ["Mega|Ride"] = 51305.04, ["Mega|Fly|Ride"] = 5816.77}},
    ["rbxassetid://14978701948"] = {name = "Scarecrow Crow", prices = {["default"] = 7.23, ["Fly"] = 28.6, ["Ride"] = 27.57, ["Fly|Ride"] = 79.37, ["Neon"] = 80.46, ["Neon|Fly"] = 141.87, ["Neon|Ride"] = 84.76, ["Neon|Fly|Ride"] = 113.29, ["Mega"] = 648.38, ["Mega|Fly"] = 1064.88, ["Mega|Ride"] = 515.52, ["Mega|Fly|Ride"] = 523.69}},
    ["rbxassetid://11191341630"] = {name = "Jousting Horse", prices = {["default"] = 89.12, ["Ride"] = 108.94, ["Fly|Ride"] = 195, ["Neon"] = 774.79, ["Neon|Ride"] = 472.5, ["Neon|Fly|Ride"] = 539.44, ["Mega|Ride"] = 2242.04, ["Mega|Fly|Ride"] = 2020.41}},
    ["rbxassetid://76801905892592"] = {name = "Royal Aztec Egg", prices = {["default"] = 39.37}},
    ["rbxassetid://98801943598121"] = {name = "Priceless Shrimp", prices = {["default"] = 16.94, ["Ride"] = 70.92, ["Fly|Ride"] = 262.5, ["Neon"] = 141.84, ["Neon|Ride"] = 205.38, ["Neon|Fly|Ride"] = 592.87, ["Mega"] = 704.26, ["Mega|Ride"] = 723.19, ["Mega|Fly|Ride"] = 706.07}},
    ["rbxassetid://95214789806437"] = {name = "Aztec Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://18515755354"] = {name = "Cheetah", prices = {["default"] = 174.61, ["Ride"] = 186.47, ["Neon"] = 738.8, ["Neon|Ride"] = 711.38, ["Neon|Fly|Ride"] = 907.6, ["Mega|Fly|Ride"] = 2352}},
    ["rbxassetid://18117855114"] = {name = "Corn Doggo", prices = {["default"] = 144.38, ["Ride"] = 149.86, ["Fly|Ride"] = 287.38, ["Neon"] = 547.24, ["Neon|Ride"] = 498.75, ["Neon|Fly|Ride"] = 774.38, ["Mega"] = 1750.88, ["Mega|Fly|Ride"] = 1520.93}},
    ["rbxassetid://8972175010"] = {name = "Woodland Egg", prices = {["default"] = 48.13}},
    ["rbxassetid://3710823011"] = {name = "Golden Penguin", prices = {["default"] = 53.82, ["Fly"] = 91.24, ["Ride"] = 45.91, ["Fly|Ride"] = 68.25, ["Neon"] = 456.05, ["Neon|Ride"] = 409.68, ["Neon|Fly|Ride"] = 391.13, ["Mega"] = 4234.25, ["Mega|Fly|Ride"] = 1447.69}},
    ["rbxassetid://136490701345923"] = {name = "Glormy Crab", prices = {["default"] = 4.59, ["Fly"] = 52.58, ["Ride"] = 22.24, ["Fly|Ride"] = 141.84, ["Neon"] = 28.35, ["Neon|Fly"] = 197.97, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 211.74, ["Mega"] = 159.86, ["Mega|Fly"] = 372.84, ["Mega|Ride"] = 164.07, ["Mega|Fly|Ride"] = 319.25}},
    ["rbxassetid://14782580581"] = {name = "Vampire Dragon", prices = {["default"] = 313.69, ["Fly"] = 275.63, ["Ride"] = 301.88, ["Fly|Ride"] = 367.5, ["Neon|Ride"] = 1750.87, ["Neon|Fly|Ride"] = 1450.36, ["Mega|Fly"] = 4966.76, ["Mega|Fly|Ride"] = 4956}},
    ["rbxassetid://88405494856204"] = {name = "Solaris", prices = {["default"] = 66.76, ["Fly"] = 108.94, ["Ride"] = 65.63, ["Fly|Ride"] = 103.59, ["Neon"] = 280.87, ["Neon|Fly"] = 304.42, ["Neon|Ride"] = 264.68, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 2117.13, ["Mega|Fly|Ride"] = 2682.4}},
    ["rbxassetid://84468510887759"] = {name = "Orchid Butterfly", prices = {["default"] = 2589.24, ["Ride"] = 3098.91, ["Fly|Ride"] = 2454.38, ["Neon"] = 15203.71, ["Neon|Fly|Ride"] = 14819.8}},
    ["rbxassetid://11109286837"] = {name = "Lava Wolf", prices = {["default"] = 28.6, ["Fly"] = 141.84, ["Ride"] = 47.25, ["Fly|Ride"] = 105, ["Neon"] = 247.69, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 323.93, ["Mega"] = 1905.42, ["Mega|Ride"] = 1890.59, ["Mega|Fly|Ride"] = 1242.28}},
    ["rbxassetid://12403863809"] = {name = "Albino Gorilla", prices = {["default"] = 99.45, ["Ride"] = 153.03, ["Fly|Ride"] = 148.19, ["Neon"] = 656.25, ["Neon|Ride"] = 466.85, ["Neon|Fly|Ride"] = 590.6, ["Mega"] = 6351.35, ["Mega|Fly|Ride"] = 2677}},
    ["rbxassetid://6060988121"] = {name = "Snow Owl", prices = {["default"] = 26.25, ["Fly"] = 36.74, ["Ride"] = 32.78, ["Fly|Ride"] = 91.88, ["Neon"] = 170.63, ["Neon|Fly"] = 173.31, ["Neon|Ride"] = 126, ["Neon|Fly|Ride"] = 143.07, ["Mega"] = 846.86, ["Mega|Ride"] = 723.99, ["Mega|Fly|Ride"] = 704.82}},
    ["rbxassetid://112630556645658"] = {name = "Moon Egg", prices = {["default"] = 9.19}},
    ["rbxassetid://10357473556"] = {name = "Golden Chow-Chow", prices = {["default"] = 57.15, ["Ride"] = 86.63, ["Fly|Ride"] = 129.93, ["Neon|Ride"] = 525, ["Mega|Fly|Ride"] = 1302.7}},
    ["rbxassetid://5721843384"] = {name = "Fossil Egg", prices = {["default"] = 44.63}},
    ["rbxassetid://92775688228060"] = {name = "Papa Moose", prices = {["default"] = 208.69, ["Ride"] = 211.63, ["Fly|Ride"] = 303.78, ["Neon"] = 1362.37, ["Neon|Ride"] = 1256.52, ["Mega|Fly|Ride"] = 5775}},
    ["rbxassetid://12479991588"] = {name = "Frost Unicorn", prices = {["default"] = 632.71, ["Ride"] = 519.06, ["Fly|Ride"] = 570.18, ["Neon|Ride"] = 2129.75, ["Neon|Fly|Ride"] = 2103.94, ["Mega|Fly|Ride"] = 5587.08}},
    ["rbxassetid://9661880325"] = {name = "Zodiac Minion Egg", prices = {["default"] = 6.45}},
    ["rbxassetid://7126719832"] = {name = "Phoenix", prices = {["default"] = 21, ["Fly"] = 42.3, ["Ride"] = 41.99, ["Fly|Ride"] = 65.23, ["Neon"] = 211.74, ["Neon|Fly"] = 304.42, ["Neon|Ride"] = 159, ["Neon|Fly|Ride"] = 181.13, ["Mega|Ride"] = 853.13, ["Mega|Fly|Ride"] = 801.75}},
    ["rbxassetid://119386690822810"] = {name = "Royal Fairytale Egg", prices = {["default"] = 9.19}},
    ["rbxassetid://4440866299"] = {name = "Crow", prices = {["default"] = 5249.99, ["Fly"] = 5250, ["Fly|Ride"] = 5236.88, ["Neon|Fly"] = 15201.73, ["Neon|Fly|Ride"] = 10500, ["Mega|Fly|Ride"] = 40473.57}},
    ["rbxassetid://4797806531"] = {name = "Diamond Unicorn", prices = {["default"] = 10.5, ["Fly"] = 52.94, ["Ride"] = 26.25, ["Fly|Ride"] = 40.65, ["Neon"] = 75.63, ["Neon|Ride"] = 139.74, ["Neon|Fly|Ride"] = 230.35, ["Mega"] = 1270.28, ["Mega|Ride"] = 1514.63, ["Mega|Fly|Ride"] = 844.74}},
    ["rbxassetid://88817325500927"] = {name = "Kraken", prices = {["default"] = 11.82, ["Fly"] = 79.41, ["Ride"] = 27.57, ["Fly|Ride"] = 105.6, ["Neon"] = 107.98, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 846.86, ["Mega|Ride"] = 422.38, ["Mega|Fly|Ride"] = 456.06}},
    ["rbxassetid://9490243442"] = {name = "Diamond King Penguin", prices = {["default"] = 133.39, ["Fly"] = 131.25, ["Ride"] = 105.86, ["Fly|Ride"] = 233.92, ["Neon|Ride"] = 519.77, ["Neon|Fly|Ride"] = 577.55}},
    ["rbxassetid://107787284008278"] = {name = "Primal Kaijunior", prices = {["default"] = 10.49, ["Ride"] = 24.94, ["Fly|Ride"] = 141.84, ["Neon"] = 105.86, ["Neon|Ride"] = 113.29, ["Neon|Fly|Ride"] = 266.81, ["Mega"] = 1129.49, ["Mega|Ride"] = 542.07, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://4506837037"] = {name = "Arctic Reindeer", prices = {["default"] = 1903.08, ["Fly"] = 2471.44, ["Ride"] = 1754.16, ["Fly|Ride"] = 1790.25, ["Neon|Fly|Ride"] = 3936.19, ["Mega|Fly|Ride"] = 10500}},
    ["rbxassetid://4184878149"] = {name = "Bat Dragon", prices = {["default"] = 34982.89, ["Fly"] = 56450.15, ["Ride"] = 30187.5, ["Fly|Ride"] = 24937.5, ["Neon|Fly"] = 76005.12, ["Neon|Ride"] = 65625, ["Neon|Fly|Ride"] = 62998.95, ["Mega"] = 210000, ["Mega|Fly|Ride"] = 191552.08}},
    ["rbxassetid://118641789458122"] = {name = "Gilded Snake", prices = {["default"] = 17.07, ["Ride"] = 33.08, ["Fly|Ride"] = 211.7, ["Neon"] = 189.46, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 295.32, ["Mega"] = 1412.13, ["Mega|Ride"] = 866.5, ["Mega|Fly|Ride"] = 954.84}},
    ["rbxassetid://71844856693163"] = {name = "Purrowl", prices = {["default"] = 2.1, ["Ride"] = 25.97, ["Fly|Ride"] = 79.41, ["Neon"] = 14.44, ["Neon|Fly"] = 57.18, ["Neon|Ride"] = 51.11, ["Neon|Fly|Ride"] = 98.44, ["Mega"] = 104.99, ["Mega|Ride"] = 169.39, ["Mega|Fly|Ride"] = 311.07}},
    ["rbxassetid://7195311687"] = {name = "Mythic Egg", prices = {["default"] = 23.3}},
    ["rbxassetid://102330087609546"] = {name = "Fire Mare", prices = {["default"] = 3.86, ["Ride"] = 32.74, ["Fly|Ride"] = 99.5, ["Neon"] = 45.63, ["Neon|Ride"] = 52.36, ["Neon|Fly|Ride"] = 177.17, ["Mega"] = 260.11, ["Mega|Fly"] = 656.25, ["Mega|Ride"] = 327.37, ["Mega|Fly|Ride"] = 537.01}},
    ["rbxassetid://16659215347"] = {name = "Candyfloss Chick", prices = {["default"] = 960.75, ["Ride"] = 945, ["Fly|Ride"] = 918.75, ["Neon|Fly|Ride"] = 2754.94, ["Mega|Fly|Ride"] = 12275.03}},
    ["rbxassetid://9281950769"] = {name = "Sugar Glider", prices = {["default"] = 1115.63, ["Ride"] = 1050, ["Fly|Ride"] = 1115.63, ["Neon|Fly|Ride"] = 4156.97, ["Mega|Fly|Ride"] = 15225}},
    ["rbxassetid://15485137935"] = {name = "Fleur De Ice", prices = {["default"] = 11.58, ["Fly"] = 52.46, ["Ride"] = 31.49, ["Fly|Ride"] = 72.19, ["Neon"] = 72.19, ["Neon|Ride"] = 90.08, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 456.06, ["Mega|Ride"] = 459.37, ["Mega|Fly|Ride"] = 719.42}},
    ["rbxassetid://6498256269"] = {name = "Ocean Egg", prices = {["default"] = 26.25}},
    ["rbxassetid://8704877940"] = {name = "Lavender Dragon", prices = {["default"] = 59.01, ["Fly"] = 91.6, ["Ride"] = 76.13, ["Fly|Ride"] = 130.19, ["Neon"] = 419.62, ["Neon|Ride"] = 403.61, ["Neon|Fly|Ride"] = 364.16, ["Mega|Fly|Ride"] = 10033}},
    ["rbxassetid://13685038182"] = {name = "Leviathan", prices = {["default"] = 44.6, ["Ride"] = 136.87, ["Fly|Ride"] = 160.9, ["Neon"] = 450.19, ["Neon|Ride"] = 517.6, ["Neon|Fly|Ride"] = 520.83, ["Mega|Fly|Ride"] = 1947.75}},
    ["rbxassetid://4797806358"] = {name = "Diamond Dragon", prices = {["default"] = 3.28, ["Ride"] = 18.77, ["Fly|Ride"] = 44.5, ["Neon"] = 39.38, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 226.55, ["Mega"] = 565.29, ["Mega|Fly|Ride"] = 608.83}},
    ["rbxassetid://5862774327"] = {name = "Cerberus", prices = {["default"] = 66.89, ["Fly"] = 70.7, ["Ride"] = 65.5, ["Fly|Ride"] = 110.25, ["Neon|Ride"] = 315.51, ["Neon|Fly|Ride"] = 328.13, ["Mega|Fly|Ride"] = 1052.63}},
    ["rbxassetid://74012786571707"] = {name = "Three Blind Mice", prices = {["default"] = 2.1, ["Ride"] = 31.05, ["Fly|Ride"] = 92.09, ["Neon"] = 27.54, ["Neon|Ride"] = 152.79, ["Neon|Fly|Ride"] = 565.29, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 617.96}},
    ["rbxassetid://15931348363"] = {name = "Criosphinx", prices = {["default"] = 11.12, ["Fly"] = 22.82, ["Ride"] = 29.5, ["Fly|Ride"] = 90.08, ["Neon"] = 52.5, ["Neon|Ride"] = 103.59, ["Neon|Fly|Ride"] = 173.24, ["Mega"] = 1050, ["Mega|Fly|Ride"] = 409.5}},
    ["rbxassetid://118278167134251"] = {name = "Influencer Gibbon", prices = {["default"] = 21, ["Ride"] = 42.36, ["Neon"] = 131.25, ["Neon|Ride"] = 157.5, ["Mega"] = 628.87, ["Mega|Ride"] = 557.87, ["Mega|Fly|Ride"] = 635.15}},
    ["rbxassetid://17059982206"] = {name = "Dimorphodon", prices = {["default"] = 14.21, ["Fly"] = 84.69, ["Ride"] = 25.41, ["Fly|Ride"] = 59.01, ["Neon"] = 44.63, ["Neon|Ride"] = 112.98, ["Neon|Fly|Ride"] = 169.39, ["Mega|Fly|Ride"] = 529.29}},
    ["rbxassetid://119212313534429"] = {name = "Giant Panda", prices = {["default"] = 7072.56, ["Ride"] = 5570.25, ["Fly|Ride"] = 5643.75, ["Neon"] = 35285.93, ["Neon|Fly|Ride"] = 23991.13}},
    ["rbxassetid://6060998707"] = {name = "Frost Fury", prices = {["default"] = 237.62, ["Fly"] = 288.75, ["Ride"] = 222.06, ["Fly|Ride"] = 249.38, ["Neon"] = 656.25, ["Neon|Fly|Ride"] = 614.25, ["Mega|Fly|Ride"] = 1686.57}},
    ["rbxassetid://88882779021298"] = {name = "Kitty Bat", prices = {["default"] = 15.75, ["Fly"] = 53.67, ["Ride"] = 49.86, ["Fly|Ride"] = 99.5, ["Neon"] = 68.25, ["Neon|Ride"] = 86.63, ["Neon|Fly|Ride"] = 229.69, ["Mega"] = 309.91, ["Mega|Fly"] = 455.44, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://16441372760"] = {name = "Diamond Mahi Mahi", prices = {["default"] = 2.1, ["Ride"] = 17.14, ["Fly|Ride"] = 52.47, ["Neon"] = 26.25, ["Neon|Fly"] = 152.78, ["Neon|Ride"] = 56.95, ["Mega"] = 456.75}},
    ["rbxassetid://3199974169"] = {name = "Royal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://84714602656867"] = {name = "Slimingo", prices = {["default"] = 24.9, ["Fly"] = 120.73, ["Ride"] = 64.32, ["Fly|Ride"] = 114.03, ["Neon"] = 120.75, ["Neon|Fly"] = 304.42, ["Neon|Ride"] = 112.22, ["Neon|Fly|Ride"] = 318.14, ["Mega"] = 353.07, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 451.5}},
    ["rbxassetid://3409443710"] = {name = "Giraffe", prices = {["default"] = 15363.42, ["Ride"] = 14446.09, ["Fly|Ride"] = 12600, ["Neon|Fly|Ride"] = 23625, ["Mega|Fly|Ride"] = 131250}},
    ["rbxassetid://121215031043780"] = {name = "Velocirooster", prices = {["default"] = 64.4, ["Ride"] = 97.13, ["Fly|Ride"] = 182.44, ["Neon"] = 328.13, ["Neon|Ride"] = 381.09, ["Neon|Fly|Ride"] = 409.68, ["Mega"] = 2258.97, ["Mega|Fly|Ride"] = 2076.89}},
    ["rbxassetid://5067925034"] = {name = "Ninja Monkey", prices = {["default"] = 52.45, ["Fly"] = 100.09, ["Ride"] = 55.34, ["Fly|Ride"] = 94.49, ["Neon|Fly"] = 456.05, ["Neon|Ride"] = 338.75, ["Neon|Fly|Ride"] = 335.98, ["Mega|Fly|Ride"] = 1470}},
    ["rbxassetid://10618035564"] = {name = "Baku", prices = {["default"] = 7.27, ["Ride"] = 22.82, ["Fly|Ride"] = 59.07, ["Neon"] = 72.17, ["Neon|Ride"] = 91.23, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 409.68, ["Mega|Ride"] = 478.87, ["Mega|Fly|Ride"] = 390.96}},
    ["rbxassetid://13665641282"] = {name = "Shark Puppy", prices = {["default"] = 485.63, ["Ride"] = 497.44, ["Fly|Ride"] = 694.32, ["Neon|Ride"] = 1640.63, ["Neon|Fly|Ride"] = 1666.03, ["Mega|Ride"] = 6668.92, ["Mega|Fly|Ride"] = 6107.07}},
    ["rbxassetid://119447343321908"] = {name = "Tealwood Monster", prices = {["default"] = 5.24, ["Ride"] = 76.41, ["Fly|Ride"] = 99.5, ["Neon"] = 25.4, ["Neon|Ride"] = 102.87, ["Neon|Fly|Ride"] = 240.19, ["Mega"] = 131.02, ["Mega|Ride"] = 185.2, ["Mega|Fly|Ride"] = 372.6}},
    ["rbxassetid://85568505745239"] = {name = "Latte Kitsune", prices = {["default"] = 86.51, ["Fly"] = 131.25, ["Ride"] = 118.13, ["Fly|Ride"] = 201.12, ["Neon"] = 439.32, ["Neon|Ride"] = 438.98, ["Neon|Fly|Ride"] = 381.94, ["Mega|Ride"] = 1750.87, ["Mega|Fly|Ride"] = 1668.19}},
    ["rbxassetid://3181727727"] = {name = "Griffin", prices = {["default"] = 11.32, ["Fly"] = 18.23, ["Ride"] = 15.74, ["Fly|Ride"] = 32.81, ["Neon"] = 42.36, ["Neon|Fly"] = 152.78, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 2540.55, ["Mega|Fly|Ride"] = 530.28}},
    ["rbxassetid://4822753215"] = {name = "Golden Egg", prices = {["default"] = 8.5}},
    ["rbxassetid://116463571924920"] = {name = "Prismatic Butterfly", prices = {["default"] = 45.64, ["Ride"] = 65.63, ["Fly|Ride"] = 131.25, ["Neon"] = 493.29, ["Neon|Fly"] = 1693.71, ["Neon|Ride"] = 248.78, ["Neon|Fly|Ride"] = 353.07, ["Mega"] = 1270.28, ["Mega|Ride"] = 1321.1, ["Mega|Fly|Ride"] = 1253.31}},
    ["rbxassetid://8596153183"] = {name = "Chameleon", prices = {["default"] = 11.64, ["Fly"] = 107.23, ["Ride"] = 30.19, ["Fly|Ride"] = 90.8, ["Neon"] = 99.22, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 101.36, ["Neon|Fly|Ride"] = 211.81, ["Mega"] = 592.8, ["Mega|Ride"] = 511.88}},
    ["rbxassetid://110774856122162"] = {name = "Gemstone Egg", prices = {["default"] = 12.95}},
    ["rbxassetid://14892649590"] = {name = "Dire Stag", prices = {["default"] = 27.56, ["Fly"] = 209.99, ["Ride"] = 49.38, ["Fly|Ride"] = 304.45, ["Neon"] = 282.61, ["Neon|Ride"] = 288.75, ["Neon|Fly|Ride"] = 617.15, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://106744890070136"] = {name = "Oakee Wizard", prices = {["default"] = 3.41, ["Neon"] = 14.3, ["Neon|Ride"] = 141.87, ["Neon|Fly|Ride"] = 321.57, ["Mega"] = 107.63, ["Mega|Ride"] = 221.2, ["Mega|Fly|Ride"] = 257.67}},
    ["rbxassetid://9938967576"] = {name = "Chocolate Chow-Chow", prices = {["default"] = 12.99, ["Ride"] = 28.88, ["Fly|Ride"] = 83.63, ["Neon"] = 106.74, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 268.2, ["Mega"] = 592.8, ["Mega|Ride"] = 607.62, ["Mega|Fly|Ride"] = 608.83}},
    ["rbxassetid://9174893483"] = {name = "Mechapup", prices = {["default"] = 457.31, ["Ride"] = 413.44, ["Fly|Ride"] = 419.99, ["Neon"] = 2090.66, ["Neon|Fly|Ride"] = 1341.2, ["Mega|Fly|Ride"] = 5822.08}},
    ["rbxassetid://15292843858"] = {name = "Mecha Meow", prices = {["default"] = 35.26, ["Fly"] = 57.18, ["Ride"] = 58.38, ["Fly|Ride"] = 127.02, ["Neon"] = 153.46, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 262.54, ["Mega"] = 762.19, ["Mega|Ride"] = 554.7, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://15931200262"] = {name = "Cactus Friend", prices = {["default"] = 39.26, ["Fly"] = 91.88, ["Ride"] = 42.36, ["Fly|Ride"] = 131.25, ["Neon"] = 846.76, ["Neon|Ride"] = 249.38, ["Neon|Fly|Ride"] = 273.87, ["Mega"] = 1368.15, ["Mega|Ride"] = 674.97, ["Mega|Fly|Ride"] = 804.51}},
    ["rbxassetid://127221459636244"] = {name = "Strawberry Shortcake Ducky", prices = {["default"] = 17.04, ["Fly"] = 105.86, ["Ride"] = 55.13, ["Fly|Ride"] = 85.32, ["Neon"] = 78.68, ["Neon|Fly"] = 265.71, ["Neon|Ride"] = 180.15, ["Neon|Fly|Ride"] = 293.08, ["Mega"] = 366.18, ["Mega|Ride"] = 325.5, ["Mega|Fly|Ride"] = 453.08}},
    ["rbxassetid://4470748644"] = {name = "Frost Dragon", prices = {["default"] = 11287.5, ["Fly"] = 11783.06, ["Ride"] = 13125, ["Fly|Ride"] = 8306.82, ["Neon|Fly|Ride"] = 16274.99, ["Mega|Fly|Ride"] = 41796.57}},
    ["rbxassetid://15365667976"] = {name = "Chocolate Chip Bat Dragon", prices = {["default"] = 1443.74, ["Fly"] = 1759.12, ["Ride"] = 1496.25, ["Fly|Ride"] = 1246.88, ["Neon"] = 6840.44, ["Neon|Ride"] = 4583.56, ["Neon|Fly|Ride"] = 4038.45, ["Mega|Fly|Ride"] = 12075}},
    ["rbxassetid://16898343164"] = {name = "Pirate Ghost Capuchin Monkey", prices = {["default"] = 353.58, ["Fly"] = 359.88, ["Ride"] = 341.25, ["Fly|Ride"] = 419.9, ["Neon"] = 4258.74, ["Neon|Ride"] = 4234.25, ["Neon|Fly|Ride"] = 2256.85, ["Mega"] = 14437.5, ["Mega|Fly|Ride"] = 6351.35}},
    ["rbxassetid://6404812772"] = {name = "Golden Ladybug", prices = {["default"] = 13.12, ["Fly"] = 34.13, ["Ride"] = 18.72, ["Fly|Ride"] = 45.94, ["Neon"] = 122.79, ["Neon|Ride"] = 84, ["Neon|Fly|Ride"] = 99.75, ["Mega|Fly|Ride"] = 433.9}},
    ["rbxassetid://95029455226760"] = {name = "Easter Bunny", prices = {["default"] = 3.66, ["Ride"] = 39.79, ["Neon"] = 20.1, ["Neon|Ride"] = 55.53, ["Neon|Fly|Ride"] = 107.19, ["Mega"] = 140.44, ["Mega|Ride"] = 189.5, ["Mega|Fly|Ride"] = 278.87}},
    ["rbxassetid://5307473113"] = {name = "Kitsune", prices = {["default"] = 20.79, ["Fly"] = 42.03, ["Ride"] = 28.58, ["Fly|Ride"] = 84.24, ["Neon"] = 175.6, ["Neon|Ride"] = 129.98, ["Neon|Fly|Ride"] = 196.88, ["Mega|Fly|Ride"] = 769.58}},
    ["rbxassetid://4797806780"] = {name = "Golden Dragon", prices = {["default"] = 2.1, ["Fly"] = 18.83, ["Ride"] = 15.69, ["Fly|Ride"] = 30.19, ["Neon"] = 21.19, ["Neon|Fly"] = 169.39, ["Neon|Ride"] = 31.5, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 472.5, ["Mega|Ride"] = 240.3, ["Mega|Fly|Ride"] = 499.47}},
    ["rbxassetid://135649428081307"] = {name = "Sakura Spirit", prices = {["default"] = 311.07, ["Fly"] = 317.62, ["Ride"] = 276.92, ["Fly|Ride"] = 367.5, ["Neon"] = 2280.46, ["Neon|Ride"] = 1194.08, ["Neon|Fly|Ride"] = 984.38, ["Mega|Fly|Ride"] = 3806.58}},
    ["rbxassetid://11109110190"] = {name = "White Amazon", prices = {["default"] = 20.86, ["Fly"] = 45.62, ["Ride"] = 34.13, ["Fly|Ride"] = 78.75, ["Neon"] = 97.13, ["Neon|Ride"] = 129.17, ["Neon|Fly|Ride"] = 157.5, ["Mega|Ride"] = 614.25, ["Mega|Fly|Ride"] = 647.96}},
    ["rbxassetid://9475753542"] = {name = "Golden Albatross", prices = {["default"] = 6.55, ["Fly"] = 27.07, ["Ride"] = 18.25, ["Fly|Ride"] = 59.07, ["Neon"] = 70.88, ["Neon|Fly"] = 113.7, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 127.03, ["Mega"] = 494.36, ["Mega|Ride"] = 423.45, ["Mega|Fly|Ride"] = 423.45}},
    ["rbxassetid://12778628831"] = {name = "Emperor Gorilla", prices = {["default"] = 380.63, ["Fly"] = 525, ["Ride"] = 312.25, ["Fly|Ride"] = 456.1, ["Mega|Fly|Ride"] = 6400.94}},
    ["rbxassetid://13672542902"] = {name = "Hot Doggo", prices = {["default"] = 1581.49, ["Ride"] = 1682.91, ["Fly|Ride"] = 1526.44, ["Neon"] = 6081.96, ["Neon|Fly|Ride"] = 4499.94, ["Mega|Fly|Ride"] = 15808.49}},
    ["rbxassetid://8070897995"] = {name = "Ice Golem", prices = {["default"] = 40.68, ["Fly"] = 66.47, ["Ride"] = 53.76, ["Fly|Ride"] = 65.63, ["Neon|Ride"] = 271.36, ["Neon|Fly|Ride"] = 260.42, ["Mega|Fly|Ride"] = 1190.44}},
    ["rbxassetid://128225904426926"] = {name = "Rose Dragon", prices = {["default"] = 178.5, ["Fly"] = 223.13, ["Ride"] = 196.88, ["Fly|Ride"] = 244.11, ["Neon"] = 525, ["Neon|Fly"] = 706.07, ["Neon|Ride"] = 679.61, ["Neon|Fly|Ride"] = 565.29, ["Mega|Fly|Ride"] = 2630.25}},
    ["rbxassetid://13883274830"] = {name = "Pirate Hermit Crab", prices = {["default"] = 28.6, ["Fly"] = 91.24, ["Ride"] = 42.34, ["Fly|Ride"] = 105, ["Neon"] = 198.86, ["Neon|Fly"] = 423.45, ["Neon|Ride"] = 256.18, ["Neon|Fly|Ride"] = 238.19, ["Mega"] = 721.88, ["Mega|Ride"] = 912.11, ["Mega|Fly|Ride"] = 1026.12}},
    ["rbxassetid://95213400890066"] = {name = "Diamond Hummingbird", prices = {["default"] = 228.17, ["Fly|Ride"] = 289.63, ["Neon"] = 1552.73, ["Neon|Fly|Ride"] = 1693.71, ["Mega|Ride"] = 4376.09, ["Mega|Fly|Ride"] = 4092.4}},
    ["rbxassetid://10453528102"] = {name = "Diamond Butterfly", prices = {["default"] = 1443.75, ["Ride"] = 1599.29, ["Fly|Ride"] = 1181.24, ["Neon|Ride"] = 7679.84, ["Neon|Fly|Ride"] = 7026.71, ["Mega|Fly|Ride"] = 28930.36}},
    ["rbxassetid://12778628650"] = {name = "Astronaut Gorilla", prices = {["default"] = 36.01, ["Ride"] = 48.91, ["Fly|Ride"] = 275.21, ["Neon"] = 304.45, ["Mega|Ride"] = 2328.84, ["Mega|Fly|Ride"] = 1113.61}},
    ["rbxassetid://4708551306"] = {name = "Kangaroo", prices = {["default"] = 706.07, ["Ride"] = 682.5, ["Fly|Ride"] = 708.75, ["Neon|Fly|Ride"] = 1404.38, ["Mega|Fly|Ride"] = 3150}},
    ["rbxassetid://9542440966"] = {name = "Capricorn", prices = {["default"] = 35.97, ["Fly"] = 52.5, ["Ride"] = 45.51, ["Fly|Ride"] = 83.44, ["Neon"] = 205.38, ["Neon|Ride"] = 513.45, ["Neon|Fly|Ride"] = 184.21, ["Mega|Fly|Ride"] = 823.78}},
    ["rbxassetid://9678195673"] = {name = "Ancient Dragon", prices = {["default"] = 2.1, ["Fly"] = 24.81, ["Ride"] = 16.95, ["Fly|Ride"] = 45.63, ["Neon"] = 14.3, ["Neon|Fly"] = 35.37, ["Neon|Ride"] = 35.37, ["Neon|Fly|Ride"] = 91.76, ["Mega"] = 149.82, ["Mega|Ride"] = 145.69, ["Mega|Fly|Ride"] = 241.27}},
    ["rbxassetid://132388343771587"] = {name = "Kelp Captain", prices = {["default"] = 30.19, ["Ride"] = 76.23, ["Fly|Ride"] = 228.05, ["Neon"] = 226.52, ["Neon|Ride"] = 252.36, ["Neon|Fly|Ride"] = 893.86, ["Mega"] = 1368.15, ["Mega|Fly|Ride"] = 1259.7}},
    ["rbxassetid://15148532648"] = {name = "Werewolf", prices = {["default"] = 336, ["Fly"] = 314.99, ["Ride"] = 389.73, ["Fly|Ride"] = 388.5, ["Neon|Ride"] = 1640.63, ["Neon|Fly|Ride"] = 1468.55, ["Mega|Fly|Ride"] = 5320.92}},
    ["rbxassetid://86323568215409"] = {name = "Tortoiseshell Guinea Pig", prices = {["default"] = 432.7, ["Ride"] = 474.01, ["Fly|Ride"] = 853.13, ["Neon"] = 2117.13, ["Neon|Fly|Ride"] = 2328.84}},
    ["rbxassetid://5973019152"] = {name = "Robo Dog", prices = {["default"] = 15.23, ["Fly"] = 28.6, ["Ride"] = 21.05, ["Fly|Ride"] = 38.96, ["Neon|Ride"] = 86.63, ["Neon|Fly|Ride"] = 125.99, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://7734928470"] = {name = "Halloween Golden Mummy Cat", prices = {["default"] = 5.25, ["Ride"] = 22.08, ["Fly|Ride"] = 57.75, ["Neon"] = 98.44, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 135.52, ["Mega"] = 677.49, ["Mega|Ride"] = 3304.88, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://137429532189183"] = {name = "Fire Stallion", prices = {["default"] = 2.6, ["Ride"] = 27.57, ["Fly|Ride"] = 196.88, ["Neon"] = 15.61, ["Neon|Fly"] = 304.42, ["Neon|Ride"] = 57.18, ["Neon|Fly|Ride"] = 126, ["Mega"] = 105, ["Mega|Ride"] = 179.82, ["Mega|Fly|Ride"] = 334.69}},
    ["rbxassetid://7215324578"] = {name = "Axolotl", prices = {["default"] = 36.17, ["Fly"] = 43.29, ["Ride"] = 39.38, ["Fly|Ride"] = 94.5, ["Neon"] = 315, ["Neon|Ride"] = 141.87, ["Neon|Fly|Ride"] = 208.69, ["Mega|Fly|Ride"] = 721.88}},
    ["rbxassetid://111805565268081"] = {name = "Black Widow", prices = {["default"] = 25.45, ["Ride"] = 86.81, ["Fly|Ride"] = 304.45, ["Neon"] = 281.65, ["Neon|Ride"] = 312.3, ["Neon|Fly|Ride"] = 695.63, ["Mega"] = 760.47, ["Mega|Ride"] = 1053.28, ["Mega|Fly|Ride"] = 837.34}},
    ["rbxassetid://103653773461193"] = {name = "Sunglider", prices = {["default"] = 8.49, ["Fly"] = 32.78, ["Ride"] = 30.8, ["Fly|Ride"] = 69.55, ["Neon"] = 52.5, ["Neon|Ride"] = 75.8, ["Neon|Fly|Ride"] = 137.82, ["Mega"] = 466.85, ["Mega|Ride"] = 275.62, ["Mega|Fly|Ride"] = 397.16}},
    ["rbxassetid://6498256069"] = {name = "Shark", prices = {["default"] = 32.79, ["Fly"] = 84.67, ["Ride"] = 28.6, ["Fly|Ride"] = 86, ["Neon"] = 234.94, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 282.65, ["Mega"] = 2100, ["Mega|Fly|Ride"] = 932.72}},
    ["rbxassetid://8663440945"] = {name = "Lunar Gold Tiger", prices = {["default"] = 2.63, ["Fly"] = 47.25, ["Ride"] = 15.51, ["Fly|Ride"] = 45.94, ["Neon"] = 21, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 100.43, ["Mega"] = 1693.71, ["Mega|Ride"] = 280.49, ["Mega|Fly|Ride"] = 290.07}},
    ["rbxassetid://94185217299816"] = {name = "Dracula Parrot", prices = {["default"] = 3.83, ["Fly"] = 26.25, ["Ride"] = 28.61, ["Fly|Ride"] = 66.15, ["Neon"] = 21, ["Neon|Fly"] = 241.8, ["Neon|Ride"] = 68.25, ["Neon|Fly|Ride"] = 114.02, ["Mega"] = 416.07, ["Mega|Fly"] = 932.59, ["Mega|Ride"] = 170.63, ["Mega|Fly|Ride"] = 509.92}},
    ["rbxassetid://4621220431"] = {name = "Golden Rat", prices = {["default"] = 36.75, ["Fly"] = 52.5, ["Ride"] = 52.5, ["Fly|Ride"] = 78.75, ["Neon"] = 583.21, ["Neon|Fly"] = 364.85, ["Neon|Ride"] = 224.62, ["Neon|Fly|Ride"] = 348.89, ["Mega|Fly|Ride"] = 983.25}},
    ["rbxassetid://11506045996"] = {name = "Strawberry Shortcake Bat Dragon", prices = {["default"] = 1417.44, ["Fly"] = 1941.17, ["Ride"] = 1443.75, ["Fly|Ride"] = 1443.75, ["Neon|Ride"] = 4408.83, ["Neon|Fly|Ride"] = 3934.88, ["Mega|Fly|Ride"] = 11383.32}},
    ["rbxassetid://11758583912"] = {name = "Winged Tiger", prices = {["default"] = 392.42, ["Fly"] = 459.38, ["Ride"] = 379.32, ["Fly|Ride"] = 551.24, ["Neon|Fly|Ride"] = 2470.69, ["Mega|Fly|Ride"] = 7481.25}},
    ["rbxassetid://101160794933271"] = {name = "Matcha Cat", prices = {["default"] = 240.3, ["Ride"] = 296.38, ["Fly|Ride"] = 408.18, ["Neon"] = 1200.28, ["Neon|Ride"] = 1200.42, ["Neon|Fly|Ride"] = 1102.5, ["Mega|Fly|Ride"] = 4735.77}},
    ["rbxassetid://13892790514"] = {name = "Urban Egg", prices = {["default"] = 40.24}},
    ["rbxassetid://13104109574"] = {name = "Spinosaurus", prices = {["default"] = 25.15, ["Ride"] = 49.04, ["Fly|Ride"] = 124.69, ["Neon"] = 375.76, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 286.89, ["Mega"] = 988.71, ["Mega|Fly|Ride"] = 1231.12}},
    ["rbxassetid://4115248712"] = {name = "Shadow Dragon", prices = {["default"] = 31756.69, ["Fly"] = 22804.42, ["Ride"] = 25845.4, ["Fly|Ride"] = 17325, ["Neon|Fly|Ride"] = 36748.69, ["Mega|Fly|Ride"] = 108055.5}},
    ["rbxassetid://71457697470071"] = {name = "Arctic Dusk Dragon", prices = {["default"] = 133.88, ["Fly"] = 168.77, ["Ride"] = 144.82, ["Fly|Ride"] = 210.94, ["Neon"] = 627.68, ["Neon|Fly"] = 1073.96, ["Neon|Ride"] = 560.35, ["Neon|Fly|Ride"] = 472.5, ["Mega"] = 6351.35, ["Mega|Ride"] = 6384.65, ["Mega|Fly|Ride"] = 1627.5}},
    ["rbxassetid://8566683457"] = {name = "Giant Gold Scarab", prices = {["default"] = 194.79, ["Ride"] = 282.61, ["Neon|Ride"] = 1684.18, ["Neon|Fly|Ride"] = 1672.55, ["Mega|Fly|Ride"] = 4408.83}},
    ["rbxassetid://16116063171"] = {name = "Rainbow Dragon", prices = {["default"] = 104.89, ["Fly"] = 272.53, ["Ride"] = 112.88, ["Fly|Ride"] = 228.05, ["Neon"] = 2680.29, ["Neon|Ride"] = 603.4, ["Neon|Fly|Ride"] = 565.69, ["Mega"] = 14085.51, ["Mega|Fly|Ride"] = 2114.75}},
    ["rbxassetid://9938967130"] = {name = "Black Chow-Chow", prices = {["default"] = 15.15, ["Fly"] = 52.5, ["Ride"] = 26.25, ["Fly|Ride"] = 90.57, ["Neon"] = 141.87, ["Neon|Fly"] = 85.32, ["Neon|Ride"] = 112.22, ["Neon|Fly|Ride"] = 150.94, ["Mega"] = 423.45, ["Mega|Fly|Ride"] = 453.08}},
    ["rbxassetid://116467943923352"] = {name = "Haetae", prices = {["default"] = 3937.39, ["Ride"] = 4089.78, ["Fly|Ride"] = 3877.13, ["Neon|Ride"] = 13972.95, ["Neon|Fly|Ride"] = 13537.71, ["Mega|Fly|Ride"] = 52445.16}},
    ["rbxassetid://6531232495"] = {name = "Peacock", prices = {["default"] = 27.98, ["Fly"] = 40.23, ["Ride"] = 26.25, ["Fly|Ride"] = 53.72, ["Neon"] = 196.88, ["Neon|Ride"] = 182.44, ["Neon|Fly|Ride"] = 169.39, ["Mega|Ride"] = 684.08, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://12557346746"] = {name = "Naga Dragon", prices = {["default"] = 23.61, ["Fly"] = 91.88, ["Ride"] = 36.75, ["Fly|Ride"] = 86.28, ["Neon"] = 118.13, ["Neon|Fly|Ride"] = 243.48, ["Mega"] = 1368.15, ["Mega|Fly|Ride"] = 1033.7}},
    ["rbxassetid://127697654557674"] = {name = "Candicorn", prices = {["default"] = 650.34, ["Ride"] = 656.25, ["Fly|Ride"] = 784.88, ["Neon"] = 2116.87, ["Neon|Ride"] = 1724.6, ["Neon|Fly|Ride"] = 1764, ["Mega|Ride"] = 7601.13, ["Mega|Fly|Ride"] = 6089.84}},
    ["rbxassetid://4281674580"] = {name = "King Bee", prices = {["default"] = 9.08, ["Fly"] = 21.19, ["Ride"] = 21, ["Fly|Ride"] = 44.18, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 97.19, ["Neon|Fly|Ride"] = 128.97, ["Mega|Fly|Ride"] = 479.07}},
    ["rbxassetid://17822543288"] = {name = "Blue Betta Fish", prices = {["default"] = 11.53, ["Ride"] = 42.36, ["Fly|Ride"] = 137.62, ["Neon"] = 101.06, ["Neon|Ride"] = 111.57, ["Neon|Fly|Ride"] = 706.07, ["Mega|Ride"] = 846.86, ["Mega|Fly|Ride"] = 706.07}},
    ["rbxassetid://102300026415493"] = {name = "Moose Calf", prices = {["default"] = 65.63, ["Ride"] = 96.13, ["Fly|Ride"] = 249.38, ["Neon"] = 616.88, ["Neon|Ride"] = 420, ["Neon|Fly|Ride"] = 494.36, ["Mega|Ride"] = 3802.3, ["Mega|Fly|Ride"] = 2090.66}},
    ["rbxassetid://78419574214060"] = {name = "Christmas Spirit", prices = {["default"] = 7.69, ["Fly"] = 37.07, ["Ride"] = 32.82, ["Fly|Ride"] = 85.32, ["Neon"] = 36.75, ["Neon|Fly"] = 71.08, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 168, ["Mega"] = 173.25, ["Mega|Fly"] = 493.5, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 322.88}},
    ["rbxassetid://130642623661179"] = {name = "Cryptid", prices = {["default"] = 3953.73, ["Fly"] = 6841.34, ["Ride"] = 3658.23, ["Fly|Ride"] = 3268.13, ["Neon"] = 10185.4, ["Neon|Ride"] = 10185.78, ["Neon|Fly|Ride"] = 7410.38, ["Mega"] = 63513.37, ["Mega|Fly|Ride"] = 21000}},
    ["rbxassetid://101130894252942"] = {name = "Peach Owl", prices = {["default"] = 42.36, ["Fly"] = 210, ["Ride"] = 57.75, ["Fly|Ride"] = 127.02, ["Neon"] = 196.13, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 336.35, ["Mega|Fly|Ride"] = 1368.15}},
    ["rbxassetid://4440866649"] = {name = "Owl", prices = {["default"] = 7087.49, ["Ride"] = 6300, ["Fly|Ride"] = 6188.44, ["Neon|Fly|Ride"] = 14174.99, ["Mega|Fly|Ride"] = 53966.07}},
    ["rbxassetid://6836687169"] = {name = "Golden Griffin", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 15.58, ["Fly|Ride"] = 35.97, ["Neon"] = 21.19, ["Neon|Fly"] = 114.19, ["Neon|Ride"] = 41.29, ["Neon|Fly|Ride"] = 97.4, ["Mega"] = 441.25, ["Mega|Ride"] = 184.21, ["Mega|Fly|Ride"] = 350.4}},
    ["rbxassetid://76198828333546"] = {name = "Hippogriff", prices = {["default"] = 14.25, ["Fly"] = 26.17, ["Ride"] = 27.18, ["Fly|Ride"] = 51.14, ["Neon|Fly"] = 283.13, ["Neon|Ride"] = 565.29, ["Neon|Fly|Ride"] = 131.25, ["Mega|Ride"] = 1198.99, ["Mega|Fly|Ride"] = 624.75}},
    ["rbxassetid://112567270488274"] = {name = "Crystal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://10695038557"] = {name = "Maneki-Neko", prices = {["default"] = 10.37, ["Ride"] = 26.25, ["Fly|Ride"] = 83.69, ["Neon"] = 75.16, ["Neon|Ride"] = 83.45, ["Neon|Fly|Ride"] = 294, ["Mega"] = 671.13, ["Mega|Ride"] = 610.32, ["Mega|Fly|Ride"] = 692.3}},
    ["rbxassetid://16911441596"] = {name = "Royal Capuchin Monkey", prices = {["default"] = 35.41, ["Fly"] = 112.27, ["Ride"] = 44.63, ["Fly|Ride"] = 105, ["Neon"] = 183.75, ["Neon|Ride"] = 210, ["Mega"] = 2047.5, ["Mega|Ride"] = 1075.51, ["Mega|Fly|Ride"] = 1078.68}},
    ["rbxassetid://6963387165"] = {name = "Cobra", prices = {["default"] = 12.8, ["Fly"] = 27.17, ["Ride"] = 18.9, ["Fly|Ride"] = 38.33, ["Neon|Ride"] = 70.94, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 2540.55, ["Mega|Fly|Ride"] = 633.03}},
    ["rbxassetid://3409444171"] = {name = "Safari Egg", prices = {["default"] = 8888.24}},
    ["rbxassetid://3743740864"] = {name = "Jungle Egg", prices = {["default"] = 4165.44}},
    ["rbxassetid://10321884333"] = {name = "Japan Egg", prices = {["default"] = 20.77}},
    ["rbxassetid://11109117895"] = {name = "Diamond Amazon", prices = {["default"] = 140.32, ["Fly"] = 304.45, ["Ride"] = 262.5, ["Fly|Ride"] = 309.08, ["Neon|Fly|Ride"] = 1058.57, ["Mega|Fly|Ride"] = 7833.33}},
    ["rbxassetid://102144672439627"] = {name = "Berry Cool Cube", prices = {["default"] = 12.96, ["Fly"] = 97.39, ["Ride"] = 36.01, ["Fly|Ride"] = 304.45, ["Neon"] = 103.69, ["Neon|Ride"] = 140.44, ["Neon|Fly|Ride"] = 228.11, ["Mega"] = 393.75, ["Mega|Ride"] = 480.59, ["Mega|Fly|Ride"] = 607.62}},
    ["rbxassetid://17183502626"] = {name = "Garden Egg", prices = {["default"] = 5.92}},
    ["rbxassetid://16722909609"] = {name = "Striped Eggy", prices = {["default"] = 7.88, ["Ride"] = 19.69, ["Neon"] = 93.16, ["Neon|Ride"] = 249.38, ["Mega"] = 1050, ["Mega|Fly"] = 836.28, ["Mega|Ride"] = 762.17, ["Mega|Fly|Ride"] = 777}},
    ["rbxassetid://4440866155"] = {name = "Farm Egg", prices = {["default"] = 3287.89}},
    ["rbxassetid://88361277330582"] = {name = "Naughty Mistletroll", prices = {["default"] = 63, ["Ride"] = 123.38, ["Fly|Ride"] = 112.21, ["Neon"] = 262.5, ["Neon|Ride"] = 317.58, ["Neon|Fly|Ride"] = 705.01, ["Mega|Ride"] = 1270.28, ["Mega|Fly|Ride"] = 1064.88}},
    ["rbxassetid://12778919221"] = {name = "Yule Log Dog", prices = {["default"] = 38.06, ["Ride"] = 65.63, ["Fly|Ride"] = 156.79, ["Neon"] = 211.7, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 424.47, ["Mega"] = 913.55, ["Mega|Ride"] = 2823.18, ["Mega|Fly|Ride"] = 889.2}},
    ["rbxassetid://13104112588"] = {name = "Owlbear", prices = {["default"] = 182.23, ["Fly"] = 260.38, ["Ride"] = 185.07, ["Fly|Ride"] = 294.26, ["Neon"] = 952.71, ["Neon|Ride"] = 787.5, ["Neon|Fly|Ride"] = 960.12, ["Mega|Fly|Ride"] = 3656.27}},
    ["rbxassetid://11192035130"] = {name = "Undead Jousting Horse", prices = {["default"] = 866.25, ["Fly"] = 2540.24, ["Ride"] = 787.48, ["Fly|Ride"] = 853.13, ["Neon|Ride"] = 4799.51, ["Neon|Fly|Ride"] = 4593.75, ["Mega|Fly|Ride"] = 18349.03}},
    ["rbxassetid://106575933009346"] = {name = "Fairytale Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://96044273915258"] = {name = "Endangered Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://129993159377616"] = {name = "Peahen", prices = {["default"] = 13.13, ["Fly"] = 101.07, ["Ride"] = 32.81, ["Fly|Ride"] = 86.63, ["Neon"] = 99.17, ["Neon|Ride"] = 204.75, ["Neon|Fly|Ride"] = 211.26, ["Mega"] = 582.22, ["Mega|Ride"] = 433.13, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://12732812236"] = {name = "Tio De Nadal", prices = {["default"] = 282.65, ["Ride"] = 418.09, ["Fly|Ride"] = 423.39, ["Neon|Ride"] = 2498.21, ["Neon|Fly|Ride"] = 2117.13}},
    ["rbxassetid://13936755787"] = {name = "Wrapped Doll", prices = {["default"] = 32.81}},
    ["rbxassetid://136441478335419"] = {name = "Emberlight", prices = {["default"] = 12.48, ["Ride"] = 28.88, ["Fly|Ride"] = 100.37, ["Neon"] = 67.56, ["Neon|Ride"] = 107.19, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 304.42, ["Mega|Ride"] = 362.25, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://17120184484"] = {name = "Rosy Maple Moth", prices = {["default"] = 7.23, ["Fly"] = 69.87, ["Ride"] = 27.57, ["Fly|Ride"] = 91.24, ["Neon"] = 70.92, ["Neon|Ride"] = 80.07, ["Neon|Fly|Ride"] = 141.75, ["Mega|Ride"] = 721.88, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://15932251755"] = {name = "Royal Desert Egg", prices = {["default"] = 52.45}},
    ["rbxassetid://8143039289"] = {name = "Golden Walrus", prices = {["default"] = 19.06, ["Ride"] = 31.48, ["Fly|Ride"] = 45.94, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 254.63, ["Mega|Ride"] = 1198.3, ["Mega|Fly|Ride"] = 1058.57}},
    ["rbxassetid://12187391973"] = {name = "Firefly", prices = {["default"] = 22.74, ["Fly"] = 42.24, ["Ride"] = 35.85, ["Fly|Ride"] = 56.44, ["Neon"] = 236.04, ["Neon|Fly"] = 237.15, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 195.57, ["Mega|Fly|Ride"] = 741}},
    ["rbxassetid://3743647944"] = {name = "Parrot", prices = {["default"] = 6300, ["Fly"] = 6900.96, ["Ride"] = 5511.19, ["Fly|Ride"] = 5250, ["Neon|Ride"] = 13972.95, ["Neon|Fly|Ride"] = 12600, ["Mega|Fly|Ride"] = 31500}},
    ["rbxassetid://128454622445076"] = {name = "Dimension Drifter", prices = {["default"] = 7.87, ["Fly"] = 42.15, ["Ride"] = 25.4, ["Fly|Ride"] = 86.67, ["Neon"] = 49.7, ["Neon|Fly"] = 134.55, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 376.69, ["Mega"] = 304.42, ["Mega|Ride"] = 465.94, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://15931761708"] = {name = "Desert Egg", prices = {["default"] = 19.69}},
    ["rbxassetid://17747001377"] = {name = "Majestic Pony", prices = {["default"] = 72.19, ["Ride"] = 144.38, ["Fly|Ride"] = 281.07, ["Neon"] = 840, ["Neon|Ride"] = 469.88, ["Neon|Fly|Ride"] = 547.32, ["Mega"] = 2188.05, ["Mega|Ride"] = 2423.9, ["Mega|Fly|Ride"] = 2157.36}},
    ["rbxassetid://94487786469241"] = {name = "Vanilla Penguin", prices = {["default"] = 52.41, ["Ride"] = 76.41, ["Fly|Ride"] = 174.8, ["Neon"] = 211.74, ["Neon|Ride"] = 230.73, ["Neon|Fly|Ride"] = 525, ["Mega"] = 1073.39, ["Mega|Ride"] = 1056.9, ["Mega|Fly|Ride"] = 1242.75}},
    ["rbxassetid://6498256211"] = {name = "Octopus", prices = {["default"] = 22.81, ["Fly"] = 57.18, ["Ride"] = 28.6, ["Fly|Ride"] = 64.13, ["Neon"] = 152.78, ["Neon|Ride"] = 115.5, ["Neon|Fly|Ride"] = 184.59, ["Mega"] = 872.82, ["Mega|Ride"] = 633.03, ["Mega|Fly|Ride"] = 613.36}},
    ["rbxassetid://110654583245787"] = {name = "Sea Turtle", prices = {["default"] = 2.1, ["Fly"] = 58.22, ["Ride"] = 19.69, ["Fly|Ride"] = 70.91, ["Neon"] = 19.56, ["Neon|Ride"] = 47.25, ["Neon|Fly|Ride"] = 114.19, ["Mega"] = 168, ["Mega|Fly"] = 918.75, ["Mega|Ride"] = 240.29, ["Mega|Fly|Ride"] = 274.31}},
    ["rbxassetid://8596147681"] = {name = "Squid", prices = {["default"] = 10.5, ["Ride"] = 19.69, ["Fly|Ride"] = 68.25, ["Neon"] = 70.88, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 146.99, ["Mega"] = 402.26, ["Mega|Ride"] = 395.79, ["Mega|Fly|Ride"] = 441.82}},
    ["rbxassetid://9226723356"] = {name = "Winged Horse", prices = {["default"] = 23.63, ["Fly"] = 28.03, ["Ride"] = 27.55, ["Fly|Ride"] = 38.96, ["Neon"] = 141.84, ["Neon|Fly"] = 212.63, ["Neon|Ride"] = 184.21, ["Neon|Fly|Ride"] = 113.29, ["Mega|Fly|Ride"] = 719.83}},
    ["rbxassetid://4733386633"] = {name = "Aussie Egg", prices = {["default"] = 228.38}},
    ["rbxassetid://121951206021245"] = {name = "Kiwi Kiwi", prices = {["default"] = 10.6, ["Ride"] = 119.44, ["Neon"] = 118.13, ["Neon|Ride"] = 131.25, ["Mega"] = 734.65, ["Mega|Ride"] = 571.64, ["Mega|Fly|Ride"] = 1057.51}},
    ["rbxassetid://9602676771"] = {name = "Diamond Albatross", prices = {["default"] = 154.74, ["Ride"] = 84.69, ["Fly|Ride"] = 182.45, ["Mega|Fly|Ride"] = 6210.57}},
    ["rbxassetid://79965389436178"] = {name = "Sushi Penguin", prices = {["default"] = 40.88, ["Fly"] = 144.82, ["Ride"] = 100.38, ["Fly|Ride"] = 231.29, ["Neon"] = 363.57, ["Neon|Ride"] = 391.69, ["Neon|Fly|Ride"] = 2963.98, ["Mega"] = 858.99, ["Mega|Ride"] = 974.81, ["Mega|Fly|Ride"] = 1494.7}},
    ["rbxassetid://126930507653265"] = {name = "Grim Dragon", prices = {["default"] = 564.38, ["Fly"] = 584.07, ["Ride"] = 521.07, ["Fly|Ride"] = 522.38, ["Neon|Ride"] = 2100, ["Neon|Fly|Ride"] = 2777.67, ["Mega|Fly|Ride"] = 5250}},
    ["rbxassetid://87328715505907"] = {name = "Silverback Gorilla", prices = {["default"] = 196.69, ["Ride"] = 210, ["Fly|Ride"] = 244.52, ["Neon"] = 845.7, ["Neon|Ride"] = 777, ["Neon|Fly|Ride"] = 833.1, ["Mega"] = 2823.18, ["Mega|Fly|Ride"] = 2283.75}},
    ["rbxassetid://12733311267"] = {name = "Fool Egg", prices = {["default"] = 65.03}},
    ["rbxassetid://139472202653768"] = {name = "Admin Abuse Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://8938702589"] = {name = "Hawk", prices = {["default"] = 8.56, ["Fly"] = 26.23, ["Ride"] = 20.14, ["Fly|Ride"] = 79.41, ["Neon"] = 99.74, ["Neon|Ride"] = 99.21, ["Neon|Fly|Ride"] = 119.44, ["Mega|Ride"] = 423.45}},
    ["rbxassetid://8938703243"] = {name = "Fallow Deer", prices = {["default"] = 383.25, ["Ride"] = 393.75, ["Fly|Ride"] = 538, ["Neon"] = 1270.13, ["Neon|Ride"] = 1930.83, ["Neon|Fly|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 4242.71}},
    ["rbxassetid://4822753124"] = {name = "Diamond Egg", prices = {["default"] = 14.15}},
    ["rbxassetid://114823420678686"] = {name = "Dragonfruit Fox", prices = {["default"] = 57.18, ["Fly"] = 206.33, ["Ride"] = 97.13, ["Fly|Ride"] = 185.82, ["Neon"] = 358.32, ["Neon|Fly"] = 988.71, ["Neon|Ride"] = 453.76, ["Neon|Fly|Ride"] = 408.18, ["Mega"] = 1713.11, ["Mega|Fly|Ride"] = 1547.44}},
    ["rbxassetid://102844319137806"] = {name = "Pineapple Owl", prices = {["default"] = 233.96, ["Fly"] = 342.08, ["Ride"] = 165.37, ["Fly|Ride"] = 408.19, ["Neon"] = 897.68, ["Neon|Ride"] = 941.08, ["Neon|Fly|Ride"] = 1125.87}},
    ["rbxassetid://82296650763619"] = {name = "Angus Bull", prices = {["default"] = 3.15, ["Fly"] = 84.69, ["Ride"] = 24.66, ["Fly|Ride"] = 78.75, ["Neon"] = 32.82, ["Neon|Ride"] = 67.76, ["Mega"] = 175.29, ["Mega|Ride"] = 211.58, ["Mega|Fly|Ride"] = 1035.57}},
    ["rbxassetid://12917347755"] = {name = "Sunrise Duckling", prices = {["default"] = 16.95, ["Fly"] = 42.36, ["Ride"] = 28.62, ["Fly|Ride"] = 61.59, ["Neon"] = 86.63, ["Neon|Ride"] = 114.12, ["Neon|Fly|Ride"] = 123.38}},
    ["rbxassetid://139217275750567"] = {name = "Winter Buck", prices = {["default"] = 9.08, ["Fly"] = 39.38, ["Ride"] = 30.8, ["Fly|Ride"] = 85.38, ["Neon"] = 59.07, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 254.06, ["Mega|Ride"] = 325.5, ["Mega|Fly|Ride"] = 516.59}},
    ["rbxassetid://114331718573822"] = {name = "Mochi Meow", prices = {["default"] = 2.61, ["Fly"] = 336.6, ["Ride"] = 31.29, ["Fly|Ride"] = 117.33, ["Neon"] = 15.1, ["Neon|Ride"] = 43.04, ["Neon|Fly|Ride"] = 142.7, ["Mega"] = 118.11, ["Mega|Fly"] = 274.93, ["Mega|Ride"] = 153.57, ["Mega|Fly|Ride"] = 259.88}},
    ["rbxassetid://112560568221286"] = {name = "Strawberry Penguin", prices = {["default"] = 221.82, ["Fly"] = 423.39, ["Ride"] = 315, ["Fly|Ride"] = 410.5, ["Neon"] = 1270.28, ["Neon|Ride"] = 1589.44, ["Neon|Fly|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 5101.2}},
    ["rbxassetid://116818749091454"] = {name = "Dango Penguins", prices = {["default"] = 42.36, ["Fly"] = 148.32, ["Ride"] = 99.5, ["Fly|Ride"] = 179.63, ["Neon"] = 315, ["Neon|Fly"] = 486.94, ["Neon|Ride"] = 421.94, ["Neon|Fly|Ride"] = 420, ["Mega"] = 1382.49, ["Mega|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 1141.88}},
    ["rbxassetid://12480100169"] = {name = "Tree Kangaroo", prices = {["default"] = 65.46, ["Fly"] = 113.27, ["Ride"] = 75.34, ["Fly|Ride"] = 182.45, ["Neon|Ride"] = 340.71, ["Neon|Fly|Ride"] = 367.33, ["Mega|Ride"] = 2117.13, ["Mega|Fly|Ride"] = 1549.74}},
    ["rbxassetid://75106733244906"] = {name = "Golden Hummingbird", prices = {["default"] = 16.95, ["Ride"] = 58.15, ["Fly|Ride"] = 205.34, ["Neon"] = 507.06, ["Neon|Ride"] = 197.97, ["Mega|Fly|Ride"] = 608.83}},
    ["rbxassetid://76354526914534"] = {name = "Frostclaw", prices = {["default"] = 18.06, ["Ride"] = 31.84, ["Fly|Ride"] = 91.88, ["Neon"] = 76.63, ["Neon|Ride"] = 91.34, ["Neon|Fly|Ride"] = 169.39, ["Mega"] = 364.08, ["Mega|Ride"] = 341.25, ["Mega|Fly|Ride"] = 419.58}},
    ["rbxassetid://121712578077668"] = {name = "Blue Whale", prices = {["default"] = 2.1, ["Fly"] = 24.34, ["Ride"] = 18.38, ["Fly|Ride"] = 106.32, ["Neon"] = 15.73, ["Neon|Ride"] = 30.8, ["Neon|Fly|Ride"] = 74.82, ["Mega"] = 103.67, ["Mega|Ride"] = 125.14, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://76035105070441"] = {name = "Fairy Bat Dragon", prices = {["default"] = 797.09, ["Fly"] = 1032.42, ["Ride"] = 669.38, ["Fly|Ride"] = 735, ["Neon"] = 2540.55, ["Neon|Ride"] = 2508.17, ["Neon|Fly|Ride"] = 2231.25, ["Mega|Fly|Ride"] = 6037.5}},
    ["rbxassetid://105346917979221"] = {name = "Aurora Fox", prices = {["default"] = 150.6, ["Fly"] = 304.45, ["Ride"] = 174.56, ["Fly|Ride"] = 222.36, ["Neon"] = 692.22, ["Neon|Ride"] = 912.11, ["Neon|Fly|Ride"] = 730.42, ["Mega"] = 10585.57, ["Mega|Ride"] = 2645.07, ["Mega|Fly|Ride"] = 2386}},
    ["rbxassetid://120475294381736"] = {name = "Glormy Hound", prices = {["default"] = 78.75, ["Fly"] = 97.39, ["Ride"] = 86.67, ["Fly|Ride"] = 122.07, ["Neon"] = 324.95, ["Neon|Ride"] = 312.4, ["Neon|Fly|Ride"] = 378, ["Mega|Ride"] = 1433.3, ["Mega|Fly|Ride"] = 1226.86}},
    ["rbxassetid://15570696642"] = {name = "Glacier Kitsune", prices = {["default"] = 101.63, ["Fly"] = 196.88, ["Ride"] = 131.25, ["Fly|Ride"] = 201.12, ["Neon"] = 706.07, ["Neon|Ride"] = 760.47, ["Neon|Fly|Ride"] = 711.09, ["Mega"] = 10585.57, ["Mega|Fly|Ride"] = 2667.58}},
    ["rbxassetid://16548792521"] = {name = "Golden Hamster", prices = {["default"] = 22.32, ["Fly"] = 131.25, ["Ride"] = 27.28, ["Fly|Ride"] = 65.62, ["Neon"] = 105.86, ["Neon|Ride"] = 116.82, ["Neon|Fly|Ride"] = 169.39, ["Mega|Ride"] = 638.48, ["Mega|Fly|Ride"] = 774.38}},
    ["rbxassetid://12935498875"] = {name = "Field Mouse", prices = {["default"] = 252, ["Ride"] = 304.45, ["Fly|Ride"] = 564.42, ["Neon"] = 988.59, ["Neon|Ride"] = 1020.38, ["Neon|Fly|Ride"] = 1104.09, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 4033.12}},
    ["rbxassetid://16548793509"] = {name = "Diamond Hamster", prices = {["default"] = 102.41, ["Ride"] = 65.63, ["Fly|Ride"] = 141.84, ["Neon|Ride"] = 422.38, ["Mega|Fly|Ride"] = 3324.59}},
    ["rbxassetid://78823655016197"] = {name = "Jekyll Hydra", prices = {["default"] = 1115.63, ["Ride"] = 984.38, ["Fly|Ride"] = 1049.98, ["Neon"] = 13125, ["Neon|Ride"] = 3937.5, ["Neon|Fly|Ride"] = 4258.33, ["Mega"] = 50810.7, ["Mega|Fly|Ride"] = 14437.5}},
    ["rbxassetid://96735424372947"] = {name = "Glormy Dolphin", prices = {["default"] = 10.07, ["Fly"] = 60.37, ["Ride"] = 30.43, ["Fly|Ride"] = 65.61, ["Neon"] = 49.33, ["Neon|Ride"] = 94.5, ["Neon|Fly|Ride"] = 169.39, ["Mega"] = 303.19, ["Mega|Ride"] = 291.38, ["Mega|Fly|Ride"] = 466.85}},
    ["rbxassetid://16898331554"] = {name = "Princess Capuchin Monkey", prices = {["default"] = 31.48, ["Fly"] = 141.84, ["Ride"] = 45.94, ["Fly|Ride"] = 251.92, ["Neon"] = 211.7, ["Neon|Ride"] = 423.45, ["Neon|Fly|Ride"] = 475.13, ["Mega|Fly|Ride"] = 1326.93}},
    ["rbxassetid://4315743450"] = {name = "Queen Bee", prices = {["default"] = 76.59, ["Fly"] = 78.75, ["Ride"] = 76.13, ["Fly|Ride"] = 88.87, ["Neon|Ride"] = 395.91, ["Neon|Fly|Ride"] = 371.86, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://5067924789"] = {name = "Monkey King", prices = {["default"] = 1575, ["Ride"] = 1216.63, ["Fly|Ride"] = 1047.37, ["Neon|Fly|Ride"] = 6069.77, ["Mega|Fly|Ride"] = 15750}},
    ["rbxassetid://10284283561"] = {name = "Black-Chested Pheasant", prices = {["default"] = 408.19, ["Ride"] = 562.04, ["Fly|Ride"] = 527.63, ["Neon|Ride"] = 1397.3, ["Neon|Fly|Ride"] = 1260}},
    ["rbxassetid://15504845135"] = {name = "Candy Hare", prices = {["default"] = 85.32, ["Ride"] = 131.25, ["Fly|Ride"] = 246.67, ["Neon"] = 399, ["Neon|Ride"] = 446.25, ["Neon|Fly|Ride"] = 472.5, ["Mega"] = 4234.25, ["Mega|Ride"] = 4234.25, ["Mega|Fly|Ride"] = 1748.95}},
    ["rbxassetid://11758575657"] = {name = "Lunar Moon Bear", prices = {["default"] = 5.25, ["Fly"] = 45.94, ["Ride"] = 18.69, ["Fly|Ride"] = 61.4, ["Neon"] = 68.2, ["Neon|Ride"] = 76.11, ["Neon|Fly|Ride"] = 141.39, ["Mega"] = 590.63, ["Mega|Fly|Ride"] = 621.38}},
    ["rbxassetid://10318105392"] = {name = "Green Butterfly", prices = {["default"] = 24.94, ["Fly"] = 48.59, ["Ride"] = 45.76, ["Fly|Ride"] = 77.55, ["Neon"] = 215.25, ["Neon|Fly"] = 224.43, ["Neon|Ride"] = 203.86, ["Neon|Fly|Ride"] = 190.32, ["Mega"] = 988.71, ["Mega|Ride"] = 1270.28, ["Mega|Fly|Ride"] = 879.67}},
    ["rbxassetid://84813815094145"] = {name = "Mermicorn", prices = {["default"] = 1082.82, ["Ride"] = 1066.1, ["Fly|Ride"] = 1115.63, ["Neon"] = 4940.31, ["Neon|Fly|Ride"] = 3937.5, ["Mega|Fly|Ride"] = 15202.26}},
    ["rbxassetid://4507163112"] = {name = "Christmas Egg", prices = {["default"] = 754.68}},
    ["rbxassetid://14689005829"] = {name = "Blazing Lion", prices = {["default"] = 3937.5, ["Ride"] = 11156.25, ["Fly|Ride"] = 3909.93, ["Neon|Ride"] = 30339.29, ["Neon|Fly|Ride"] = 14437.5, ["Mega|Fly|Ride"] = 90330.84}},
    ["rbxassetid://123647431892215"] = {name = "Hero Gibbon", prices = {["default"] = 138.07, ["Fly"] = 210.49, ["Ride"] = 456.1, ["Fly|Ride"] = 282.19, ["Neon"] = 1692.44, ["Neon|Ride"] = 635.15, ["Neon|Fly|Ride"] = 917.78, ["Mega"] = 6351.35, ["Mega|Ride"] = 3373.63, ["Mega|Fly|Ride"] = 3413.51}},
    ["rbxassetid://106457467498193"] = {name = "Scorching Kaijunior", prices = {["default"] = 44.63, ["Fly"] = 141.84, ["Ride"] = 105, ["Fly|Ride"] = 336, ["Neon"] = 511.24, ["Neon|Ride"] = 421.32, ["Neon|Fly|Ride"] = 514.5, ["Mega|Ride"] = 1575.14, ["Mega|Fly|Ride"] = 1587.85}},
    ["rbxassetid://10926054030"] = {name = "Chimera", prices = {["default"] = 12.42, ["Fly"] = 38.07, ["Ride"] = 24.36, ["Fly|Ride"] = 52.5, ["Neon"] = 69.87, ["Neon|Fly"] = 97.4, ["Neon|Ride"] = 84.65, ["Neon|Fly|Ride"] = 141.87, ["Mega"] = 377.99, ["Mega|Ride"] = 439.32, ["Mega|Fly|Ride"] = 570.57}},
    ["rbxassetid://9490242683"] = {name = "Golden King Penguin", prices = {["default"] = 11.33, ["Fly"] = 32.83, ["Ride"] = 25.39, ["Fly|Ride"] = 57.18, ["Neon|Ride"] = 127.03, ["Neon|Fly|Ride"] = 275.63, ["Mega"] = 1312.5, ["Mega|Ride"] = 592.87, ["Mega|Fly|Ride"] = 773.82}},
    ["rbxassetid://17119623510"] = {name = "Mushroom Friend", prices = {["default"] = 15, ["Fly"] = 141.84, ["Ride"] = 30.8, ["Fly|Ride"] = 70.9, ["Neon"] = 99.48, ["Neon|Ride"] = 70.94, ["Neon|Fly|Ride"] = 137.82, ["Mega"] = 898.43, ["Mega|Ride"] = 2508.27, ["Mega|Fly|Ride"] = 958.13}},
    ["rbxassetid://17174656536"] = {name = "Golden Tortoise Beetle", prices = {["default"] = 3.76, ["Fly"] = 39.38, ["Ride"] = 27.57, ["Fly|Ride"] = 58.99, ["Neon"] = 23.41, ["Neon|Fly"] = 152.78, ["Neon|Ride"] = 38.29, ["Neon|Fly|Ride"] = 125.98, ["Mega"] = 304.88, ["Mega|Fly"] = 282.65, ["Mega|Ride"] = 235.02, ["Mega|Fly|Ride"] = 456.15}},
    ["rbxassetid://84310117840681"] = {name = "Super Saru", prices = {["default"] = 27.24, ["Ride"] = 49.88, ["Fly|Ride"] = 152.81, ["Neon"] = 113.24, ["Neon|Ride"] = 127.05, ["Neon|Fly|Ride"] = 367.5, ["Mega"] = 525, ["Mega|Ride"] = 529.29, ["Mega|Fly|Ride"] = 673.32}},
    ["rbxassetid://77177643028234"] = {name = "Phantom Dragon", prices = {["default"] = 194.23, ["Fly"] = 233.63, ["Ride"] = 196.88, ["Fly|Ride"] = 315.88, ["Neon"] = 802.31, ["Neon|Fly"] = 1064.84, ["Neon|Ride"] = 656.24, ["Neon|Fly|Ride"] = 691.69, ["Mega"] = 6562.5, ["Mega|Ride"] = 3530.3, ["Mega|Fly|Ride"] = 2665.46}},
    ["rbxassetid://6245080265"] = {name = "Metal Ox", prices = {["default"] = 2.1, ["Fly"] = 18.38, ["Ride"] = 13.8, ["Fly|Ride"] = 35.44, ["Neon"] = 12.99, ["Neon|Fly"] = 63.52, ["Neon|Ride"] = 28.5, ["Neon|Fly|Ride"] = 57.18, ["Mega"] = 197.97, ["Mega|Ride"] = 220.2, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://3181728194"] = {name = "Unicorn", prices = {["default"] = 31.5, ["Fly"] = 82.69, ["Ride"] = 59.07, ["Fly|Ride"] = 128.62, ["Neon"] = 160.13, ["Neon|Ride"] = 210.3, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 671.27, ["Mega|Ride"] = 630, ["Mega|Fly|Ride"] = 597.19}},
    ["rbxassetid://4708551322"] = {name = "Turtle", prices = {["default"] = 905.63, ["Ride"] = 787.5, ["Fly|Ride"] = 913.38, ["Neon|Ride"] = 2246.27, ["Neon|Fly|Ride"] = 1627.5, ["Mega|Fly|Ride"] = 4068.75}},
    ["rbxassetid://5721844281"] = {name = "T-Rex", prices = {["default"] = 23.36, ["Fly"] = 61.6, ["Ride"] = 37.65, ["Fly|Ride"] = 85.32, ["Neon"] = 241.34, ["Neon|Fly"] = 456.05, ["Neon|Ride"] = 188.89, ["Neon|Fly|Ride"] = 251.98, ["Mega"] = 1575, ["Mega|Ride"] = 960.75, ["Mega|Fly|Ride"] = 1190.43}},
    ["rbxassetid://16127039676"] = {name = "Midnight Dragon", prices = {["default"] = 295.24, ["Ride"] = 249.38, ["Fly|Ride"] = 269.07, ["Neon|Ride"] = 918.75, ["Neon|Fly|Ride"] = 990.86, ["Mega|Fly|Ride"] = 4196.13}},
    ["rbxassetid://7734925172"] = {name = "Halloween White Ghost Dragon", prices = {["default"] = 91.8, ["Fly"] = 128.63, ["Ride"] = 98.44, ["Fly|Ride"] = 128.39, ["Neon|Fly"] = 565.15, ["Neon|Ride"] = 453.08, ["Neon|Fly|Ride"] = 466.68, ["Mega|Fly|Ride"] = 1891.65}},
    ["rbxassetid://18508016126"] = {name = "Bush Elephant", prices = {["default"] = 603.75, ["Ride"] = 565.22, ["Fly|Ride"] = 643.12, ["Neon|Ride"] = 2273.79, ["Neon|Fly|Ride"] = 1679.99, ["Mega|Fly|Ride"] = 7349.98}},
    ["rbxassetid://78218981883168"] = {name = "Coconut Friend", prices = {["default"] = 18.84, ["Ride"] = 40.66, ["Fly|Ride"] = 141.84, ["Neon"] = 52.5, ["Neon|Fly"] = 184.21, ["Neon|Ride"] = 76.13, ["Neon|Fly|Ride"] = 205.38, ["Mega"] = 525, ["Mega|Ride"] = 643.13, ["Mega|Fly|Ride"] = 633.94}},
    ["rbxassetid://4184878050"] = {name = "Evil Unicorn", prices = {["default"] = 3675, ["Fly"] = 3939.31, ["Ride"] = 4200, ["Fly|Ride"] = 3542.44, ["Neon"] = 13682.66, ["Neon|Fly|Ride"] = 5904.94, ["Mega|Fly|Ride"] = 23371.69}},
    ["rbxassetid://103896000727935"] = {name = "Aestus", prices = {["default"] = 56.44, ["Fly"] = 127.32, ["Ride"] = 72.19, ["Fly|Ride"] = 91.87, ["Neon"] = 263.53, ["Neon|Fly"] = 364.85, ["Neon|Ride"] = 229.17, ["Neon|Fly|Ride"] = 364.86, ["Mega"] = 2117.13, ["Mega|Fly|Ride"] = 1266.57}},
    ["rbxassetid://9922229151"] = {name = "Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 20.96, ["Ride"] = 15.73, ["Fly|Ride"] = 52.94, ["Neon"] = 11.8, ["Neon|Fly"] = 50.82, ["Neon|Ride"] = 38.12, ["Neon|Fly|Ride"] = 78.68, ["Mega"] = 133.32, ["Mega|Fly"] = 451.5, ["Mega|Ride"] = 141.87, ["Mega|Fly|Ride"] = 169.67}},
    ["rbxassetid://82820245821381"] = {name = "Temple Friend", prices = {["default"] = 2.1, ["Ride"] = 18.25, ["Fly|Ride"] = 65.63, ["Neon"] = 19.08, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 141.75, ["Mega|Ride"] = 148.31, ["Mega|Fly|Ride"] = 220.5}},
    ["rbxassetid://6404812861"] = {name = "Diamond Ladybug", prices = {["default"] = 58.15, ["Fly"] = 66.66, ["Ride"] = 53.61, ["Fly|Ride"] = 63, ["Neon|Fly|Ride"] = 278.91, ["Mega|Fly|Ride"] = 1499.27}},
    ["rbxassetid://107535752953647"] = {name = "Strawberry Tortle", prices = {["default"] = 639.19, ["Ride"] = 706.13, ["Fly|Ride"] = 656.25, ["Neon"] = 3105.44, ["Neon|Ride"] = 4399.38, ["Neon|Fly|Ride"] = 3412.5, ["Mega"] = 12421.12, ["Mega|Fly|Ride"] = 12468.75}},
    ["rbxassetid://95844539868957"] = {name = "Amethyst Penguin", prices = {["default"] = 3175.69, ["Ride"] = 3150, ["Fly|Ride"] = 3386.99}},
    ["rbxassetid://6240249282"] = {name = "Guardian Lion", prices = {["default"] = 23.63, ["Fly"] = 38.96, ["Ride"] = 23.63, ["Fly|Ride"] = 38.96, ["Neon|Ride"] = 107.19, ["Neon|Fly|Ride"] = 136.85, ["Mega"] = 2540.55, ["Mega|Ride"] = 1997.49, ["Mega|Fly|Ride"] = 705.01}},
    ["rbxassetid://11496077150"] = {name = "Ice Moth Dragon", prices = {["default"] = 10.34, ["Fly"] = 31.77, ["Ride"] = 24.92, ["Fly|Ride"] = 61.59, ["Neon"] = 76.39, ["Neon|Fly"] = 138.69, ["Neon|Ride"] = 76.41, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 456.79, ["Mega|Ride"] = 409.68, ["Mega|Fly|Ride"] = 406.65}},
    ["rbxassetid://5862774166"] = {name = "Skele-Rex", prices = {["default"] = 49.88, ["Fly"] = 260.01, ["Ride"] = 40.68, ["Fly|Ride"] = 95.27, ["Neon|Ride"] = 239.98, ["Neon|Fly|Ride"] = 253.32, ["Mega|Fly|Ride"] = 984.38}},
    ["rbxassetid://11773429123"] = {name = "Nessie", prices = {["default"] = 202.13, ["Fly"] = 229.69, ["Ride"] = 215.25, ["Fly|Ride"] = 272.08, ["Neon"] = 932.49, ["Neon|Ride"] = 836.07, ["Neon|Fly|Ride"] = 844.74, ["Mega"] = 10585.57, ["Mega|Fly|Ride"] = 3045}},
    ["rbxassetid://121782270350526"] = {name = "Dark Choccybunny", prices = {["default"] = 3.84, ["Fly|Ride"] = 152.81, ["Neon"] = 15.74, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 52.49, ["Mega"] = 112.86, ["Mega|Fly"] = 656.25, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 267.22}},
    ["rbxassetid://129591977577854"] = {name = "Ballet Swan", prices = {["default"] = 127.26, ["Fly"] = 567, ["Ride"] = 131.25, ["Fly|Ride"] = 223.13, ["Neon"] = 400.31, ["Neon|Fly"] = 958.13, ["Neon|Ride"] = 591.94, ["Neon|Fly|Ride"] = 525, ["Mega|Ride"] = 2032.44, ["Mega|Fly|Ride"] = 1706.59}},
    ["rbxassetid://9669227320"] = {name = "Zodiac Minion Chick", prices = {["default"] = 2.1, ["Fly"] = 22.82, ["Ride"] = 14.26, ["Fly|Ride"] = 57.18, ["Neon"] = 13.11, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 107.52, ["Mega"] = 275.63, ["Mega|Ride"] = 252.98, ["Mega|Fly|Ride"] = 274.32}},
    ["rbxassetid://13462536955"] = {name = "Caelum Cervi", prices = {["default"] = 249.38, ["Fly"] = 270.43, ["Ride"] = 230.82, ["Fly|Ride"] = 238.88, ["Neon"] = 1521.08, ["Neon|Ride"] = 918.75, ["Neon|Fly|Ride"] = 1050, ["Mega"] = 10585.57, ["Mega|Fly|Ride"] = 4560.46}},
    ["rbxassetid://10137833794"] = {name = "Green-Chested Pheasant", prices = {["default"] = 11.82, ["Fly"] = 52.5, ["Ride"] = 26.25, ["Fly|Ride"] = 70.92, ["Neon"] = 84.69, ["Neon|Fly"] = 141.87, ["Neon|Ride"] = 141.87, ["Neon|Fly|Ride"] = 141.87, ["Mega"] = 423.45, ["Mega|Ride"] = 592.8, ["Mega|Fly|Ride"] = 524.72}},
    ["rbxassetid://16994954002"] = {name = "Brachiosaurus", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 36.01, ["Neon"] = 9.97, ["Neon|Ride"] = 42.35, ["Mega"] = 84.71, ["Mega|Fly"] = 423.45, ["Mega|Ride"] = 119.33, ["Mega|Fly|Ride"] = 204.89}},
    ["rbxassetid://121938982134212"] = {name = "Gecko Ducky", prices = {["default"] = 2.1, ["Neon"] = 3.84, ["Mega"] = 11.8}},
    ["rbxassetid://17649624018"] = {name = "Kid Goat", prices = {["default"] = 2.1, ["Fly"] = 64.32, ["Ride"] = 45.34, ["Fly|Ride"] = 103.69, ["Neon"] = 7.2, ["Neon|Ride"] = 29.66, ["Neon|Fly|Ride"] = 215.96, ["Mega"] = 53.76, ["Mega|Fly"] = 201265.4, ["Mega|Ride"] = 84.76, ["Mega|Fly|Ride"] = 153.41}},
    ["rbxassetid://4440867127"] = {name = "Chicken", prices = {["default"] = 60.38, ["Fly"] = 156.65, ["Ride"] = 97.26, ["Fly|Ride"] = 169.04, ["Neon"] = 299.85, ["Neon|Ride"] = 389.82, ["Neon|Fly|Ride"] = 393.75, ["Mega|Fly|Ride"] = 1046.07}},
    ["rbxassetid://5721844165"] = {name = "Tasmanian Tiger", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 16.94, ["Fly|Ride"] = 141.74, ["Neon"] = 45.63, ["Neon|Ride"] = 17.3, ["Neon|Fly|Ride"] = 76.13, ["Mega"] = 141.06, ["Mega|Fly|Ride"] = 261.45}},
    ["rbxassetid://14146063876"] = {name = "Cockroach", prices = {["default"] = 5.66, ["Neon"] = 75.86, ["Mega"] = 418.15, ["Mega|Ride"] = 404.43, ["Mega|Fly|Ride"] = 444.61}},
    ["rbxassetid://135555287601448"] = {name = "Rubber Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 28.72, ["Mega"] = 13.13, ["Mega|Fly"] = 114.19, ["Mega|Ride"] = 42.3, ["Mega|Fly|Ride"] = 274.32}},
    ["rbxassetid://9664487060"] = {name = "Ant", prices = {["default"] = 2.1, ["Fly"] = 16.05, ["Ride"] = 13.13, ["Fly|Ride"] = 30.8, ["Neon"] = 2.1, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 15.43, ["Neon|Fly|Ride"] = 84.51, ["Mega"] = 7.86, ["Mega|Fly"] = 42.36, ["Mega|Ride"] = 19.69, ["Mega|Fly|Ride"] = 61.69}},
    ["rbxassetid://3293758505"] = {name = "Otter", prices = {["default"] = 2.1, ["Fly"] = 14.78, ["Ride"] = 16.42, ["Fly|Ride"] = 39.64, ["Neon"] = 2.1, ["Neon|Fly"] = 38.12, ["Neon|Ride"] = 16.54, ["Neon|Fly|Ride"] = 62.03, ["Mega|Fly"] = 70.79, ["Mega|Ride"] = 68.25, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://79698905581979"] = {name = "Ms. Muffet", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 57.15, ["Mega"] = 13.13, ["Mega|Ride"] = 80.96, ["Mega|Fly|Ride"] = 213.22}},
    ["rbxassetid://13620861015"] = {name = "Flying Fish", prices = {["default"] = 2.1, ["Fly"] = 28.6, ["Ride"] = 31.25, ["Fly|Ride"] = 107.63, ["Neon"] = 5.25, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 30.09, ["Neon|Fly|Ride"] = 54.22, ["Mega"] = 28.6, ["Mega|Fly"] = 150.53, ["Mega|Ride"] = 50.87, ["Mega|Fly|Ride"] = 103.69}},
    ["rbxassetid://100439668574210"] = {name = "Jiggly Jerboa", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 12.36, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 190.42}},
    ["rbxassetid://14815828879"] = {name = "Ghost", prices = {["default"] = 2.1, ["Fly"] = 45.94, ["Ride"] = 18.38, ["Fly|Ride"] = 41.2, ["Neon"] = 6.29, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 76.41, ["Mega"] = 52.5, ["Mega|Fly"] = 171.03, ["Mega|Ride"] = 75.57, ["Mega|Fly|Ride"] = 127.03}},
    ["rbxassetid://140565380261180"] = {name = "Galapagos Sea Lion", prices = {["default"] = 2.1, ["Ride"] = 29.67, ["Fly|Ride"] = 82.58, ["Neon"] = 2.1, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 318.33, ["Mega"] = 11.63, ["Mega|Ride"] = 48.75, ["Mega|Fly|Ride"] = 86.63}},
    ["rbxassetid://14146188240"] = {name = "Bluebottle Fly", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Fly|Ride"] = 139.22, ["Neon"] = 14.44, ["Mega"] = 161.44, ["Mega|Fly"] = 393.75, ["Mega|Fly|Ride"] = 517.79}},
    ["rbxassetid://15930540035"] = {name = "Sandfish", prices = {["default"] = 3.94, ["Ride"] = 32.82, ["Neon"] = 27.57, ["Mega"] = 160.27}},
    ["rbxassetid://74774507671765"] = {name = "Island Tarsier", prices = {["default"] = 2.1, ["Ride"] = 21.19, ["Neon"] = 3.66, ["Neon|Ride"] = 32.8, ["Mega"] = 20.12, ["Mega|Ride"] = 62.27, ["Mega|Fly|Ride"] = 148.22}},
    ["rbxassetid://9678196095"] = {name = "Mouse", prices = {["default"] = 2.1, ["Fly"] = 25.47, ["Ride"] = 13.13, ["Fly|Ride"] = 78.75, ["Neon"] = 2.1, ["Neon|Fly"] = 25.24, ["Neon|Ride"] = 13.13, ["Neon|Fly|Ride"] = 33.71, ["Mega"] = 8.49, ["Mega|Ride"] = 19.69, ["Mega|Fly|Ride"] = 59.89}},
    ["rbxassetid://100695038890951"] = {name = "Basic Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13104111122"] = {name = "Piranha", prices = {["default"] = 3.94, ["Fly"] = 72.19, ["Ride"] = 217.88, ["Neon"] = 77.46}},
    ["rbxassetid://110856597065248"] = {name = "Bakeneko", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 48.85, ["Fly|Ride"] = 78.75, ["Neon"] = 3.93, ["Neon|Ride"] = 42.21, ["Neon|Fly|Ride"] = 70.94, ["Mega"] = 19.59, ["Mega|Ride"] = 45.61}},
    ["rbxassetid://128979941112615"] = {name = "Dirty Ducky", prices = {["default"] = 2.63, ["Ride"] = 59.07, ["Neon"] = 11.6, ["Mega"] = 66.14, ["Mega|Ride"] = 211.74, ["Mega|Fly|Ride"] = 228.15}},
    ["rbxassetid://12479656052"] = {name = "Maleo Bird", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 20.15, ["Fly|Ride"] = 192.66, ["Neon"] = 35.36, ["Neon|Ride"] = 84.71, ["Neon|Fly|Ride"] = 107.84, ["Mega"] = 184.21, ["Mega|Ride"] = 127.03, ["Mega|Fly|Ride"] = 423.45}},
    ["rbxassetid://3200646599"] = {name = "Cat", prices = {["default"] = 2.1, ["Fly"] = 10.6, ["Ride"] = 25.46, ["Fly|Ride"] = 26.18, ["Neon"] = 2.1, ["Neon|Fly"] = 15.63, ["Neon|Ride"] = 15.89, ["Neon|Fly|Ride"] = 33.87, ["Mega"] = 11.65, ["Mega|Fly"] = 28.6, ["Mega|Ride"] = 20.57, ["Mega|Fly|Ride"] = 49.88}},
    ["rbxassetid://12479810452"] = {name = "Bali Starling", prices = {["default"] = 2.1, ["Fly"] = 21.17, ["Ride"] = 27.54, ["Fly|Ride"] = 49.64, ["Neon"] = 23.63, ["Neon|Ride"] = 90.57, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 141.48, ["Mega|Ride"] = 282.65, ["Mega|Fly|Ride"] = 332.07}},
    ["rbxassetid://9982819219"] = {name = "Dugong", prices = {["default"] = 12.71, ["Fly|Ride"] = 152.84, ["Neon"] = 76.48, ["Neon|Ride"] = 304.42, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 274.32, ["Mega|Ride"] = 298.7, ["Mega|Fly|Ride"] = 702.85}},
    ["rbxassetid://3181727229"] = {name = "Buffalo", prices = {["default"] = 2.1, ["Fly"] = 15.89, ["Ride"] = 12.7, ["Neon"] = 2.1, ["Neon|Fly"] = 28.6, ["Neon|Ride"] = 13.71, ["Neon|Fly|Ride"] = 56.46, ["Mega"] = 32.83, ["Mega|Ride"] = 39.35, ["Mega|Fly|Ride"] = 92.02}},
    ["rbxassetid://99694153348188"] = {name = "Urchin", prices = {["default"] = 2.1, ["Ride"] = 18.38, ["Neon"] = 5.25, ["Neon|Ride"] = 26.25, ["Mega"] = 38.1, ["Mega|Fly"] = 120.87, ["Mega|Ride"] = 115.5, ["Mega|Fly|Ride"] = 304.42}},
    ["rbxassetid://84089584046947"] = {name = "Blue Butterfly", prices = {["default"] = 2.1, ["Fly|Ride"] = 131.25, ["Neon"] = 6.57, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 310.37, ["Mega"] = 24.94, ["Mega|Fly|Ride"] = 176.8}},
    ["rbxassetid://124485808787576"] = {name = "Tegu", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 2.1, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 3150, ["Mega"] = 11.63, ["Mega|Ride"] = 22.18, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://8938703774"] = {name = "Bullfrog", prices = {["default"] = 2.1, ["Ride"] = 15.43, ["Fly|Ride"] = 59.04, ["Neon"] = 6.57, ["Neon|Ride"] = 17.41, ["Neon|Fly|Ride"] = 168.76, ["Mega"] = 99.67, ["Mega|Ride"] = 67.76}},
    ["rbxassetid://102746202827395"] = {name = "Hopbop", prices = {["default"] = 2.1, ["Ride"] = 24.91, ["Neon"] = 3.93, ["Neon|Ride"] = 39.38, ["Mega"] = 38.19, ["Mega|Ride"] = 95.32, ["Mega|Fly|Ride"] = 179.21}},
    ["rbxassetid://6498255997"] = {name = "Stingray", prices = {["default"] = 2.1, ["Fly"] = 26.17, ["Ride"] = 15.36, ["Fly|Ride"] = 41.21, ["Neon"] = 5.4, ["Neon|Fly"] = 70.75, ["Neon|Ride"] = 22.83, ["Neon|Fly|Ride"] = 70.94, ["Mega"] = 121.67, ["Mega|Ride"] = 106.05, ["Mega|Fly|Ride"] = 246.27}},
    ["rbxassetid://13104106555"] = {name = "Mosquito", prices = {["default"] = 52.5, ["Ride"] = 48.51, ["Neon"] = 80.07, ["Mega"] = 262.54, ["Mega|Fly|Ride"] = 1164.42}},
    ["rbxassetid://5721843483"] = {name = "Ground Sloth", prices = {["default"] = 2.1, ["Ride"] = 18.25, ["Fly|Ride"] = 35.07, ["Neon"] = 10.6, ["Neon|Fly"] = 43.32, ["Neon|Ride"] = 22.81, ["Neon|Fly|Ride"] = 61.69, ["Mega"] = 315, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 199.66}},
    ["rbxassetid://4506925908"] = {name = "Robin", prices = {["default"] = 2.1, ["Fly"] = 28.12, ["Ride"] = 19.04, ["Neon"] = 14.44, ["Neon|Fly"] = 31.48, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 57.75, ["Mega"] = 136.5, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 177.19}},
    ["rbxassetid://10382786163"] = {name = "Sado Mole", prices = {["default"] = 2.1, ["Ride"] = 113.24, ["Neon"] = 28.87}},
    ["rbxassetid://14471275373"] = {name = "Ash Zebra", prices = {["default"] = 6.56, ["Neon"] = 282.61}},
    ["rbxassetid://15923574361"] = {name = "Armadillo", prices = {["default"] = 2.1, ["Neon"] = 45.47, ["Neon|Ride"] = 28.53, ["Mega"] = 284.81, ["Mega|Ride"] = 283.71}},
    ["rbxassetid://15921927876"] = {name = "Coyote", prices = {["default"] = 3.94, ["Ride"] = 39.37, ["Neon"] = 63.56, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 110.11, ["Mega"] = 393.75, ["Mega|Ride"] = 456.75, ["Mega|Fly|Ride"] = 450.96}},
    ["rbxassetid://74353184935672"] = {name = "Sheepdog Ducky", prices = {["default"] = 2.1, ["Neon"] = 3.15, ["Mega"] = 15.89, ["Mega|Ride"] = 63.52, ["Mega|Fly|Ride"] = 312.23}},
    ["rbxassetid://4748889845"] = {name = "Easter 2020 Egg", prices = {["default"] = 51.05}},
    ["rbxassetid://4752655872"] = {name = "Chick", prices = {["default"] = 3.83, ["Fly"] = 20.56, ["Ride"] = 23.28, ["Fly|Ride"] = 48.56, ["Neon"] = 39.38, ["Neon|Fly"] = 42.36, ["Neon|Ride"] = 27.92, ["Neon|Fly|Ride"] = 96.5, ["Mega"] = 264.66, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 257.25}},
    ["rbxassetid://17174085645"] = {name = "Garden Snake", prices = {["default"] = 2.1, ["Ride"] = 13.69, ["Fly|Ride"] = 45.7, ["Neon"] = 3.94, ["Neon|Ride"] = 21.17, ["Neon|Fly|Ride"] = 63, ["Mega"] = 39.38, ["Mega|Ride"] = 49.81, ["Mega|Fly|Ride"] = 484.83}},
    ["rbxassetid://17661844380"] = {name = "Show Pony", prices = {["default"] = 2.1, ["Ride"] = 107.98, ["Neon"] = 3.81, ["Neon|Ride"] = 24.94, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 31.17, ["Mega|Ride"] = 55.08, ["Mega|Fly|Ride"] = 111.07}},
    ["rbxassetid://8077196440"] = {name = "Walrus", prices = {["default"] = 2.1, ["Fly"] = 45.85, ["Ride"] = 27.44, ["Neon"] = 8.49, ["Neon|Ride"] = 27.09, ["Mega"] = 83.77, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://13104118499"] = {name = "Liger", prices = {["default"] = 13.13, ["Ride"] = 26.25, ["Neon"] = 150.94, ["Neon|Ride"] = 70.94, ["Mega"] = 233.63, ["Mega|Ride"] = 265.13, ["Mega|Fly|Ride"] = 663.74}},
    ["rbxassetid://120937667166493"] = {name = "Aye Aye", prices = {["default"] = 2.1, ["Ride"] = 30.8, ["Neon"] = 2.1, ["Mega"] = 13.11, ["Mega|Ride"] = 32.34, ["Mega|Fly|Ride"] = 184.21}},
    ["rbxassetid://3199974297"] = {name = "Cracked Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15348350458"] = {name = "Beluga Whale", prices = {["default"] = 2.1, ["Fly"] = 20.53, ["Ride"] = 18.93, ["Fly|Ride"] = 5250, ["Neon"] = 3.82, ["Neon|Fly"] = 38.12, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 70.94, ["Mega"] = 33.29, ["Mega|Fly"] = 103.76, ["Mega|Ride"] = 45.92, ["Mega|Fly|Ride"] = 113.66}},
    ["rbxassetid://7126719464"] = {name = "Wolpertinger", prices = {["default"] = 2.1, ["Fly"] = 17.12, ["Ride"] = 21.15, ["Fly|Ride"] = 53.55, ["Neon"] = 5.25, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 17.16, ["Neon|Fly|Ride"] = 61.62, ["Mega"] = 104.81, ["Mega|Ride"] = 67.28, ["Mega|Fly|Ride"] = 107.19}},
    ["rbxassetid://125112456358906"] = {name = "Frankenfeline", prices = {["default"] = 2.1, ["Ride"] = 69.37, ["Fly|Ride"] = 84.69, ["Neon"] = 3.94, ["Neon|Ride"] = 70.88, ["Neon|Fly|Ride"] = 82.58, ["Mega"] = 19.69, ["Mega|Ride"] = 36.75, ["Mega|Fly|Ride"] = 112.84}},
    ["rbxassetid://80556114592490"] = {name = "Japanese Snow Fairy", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Neon|Fly"] = 78.75, ["Neon|Fly|Ride"] = 158501.86, ["Mega"] = 15.75, ["Mega|Fly"] = 99.75, ["Mega|Ride"] = 52.41, ["Mega|Fly|Ride"] = 139.79}},
    ["rbxassetid://124671555129102"] = {name = "Ratatoskr", prices = {["default"] = 2.1, ["Fly"] = 26.24, ["Ride"] = 24.43, ["Neon"] = 3.94, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 30.8, ["Neon|Fly|Ride"] = 42, ["Mega"] = 23.3, ["Mega|Fly"] = 84, ["Mega|Ride"] = 32.81, ["Mega|Fly|Ride"] = 97.13}},
    ["rbxassetid://116184296449988"] = {name = "Pinkypillar", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 14.43, ["Mega|Ride"] = 116.81, ["Mega|Fly|Ride"] = 141.87}},
    ["rbxassetid://74353532164157"] = {name = "Red Panda Ducky", prices = {["default"] = 2.1, ["Ride"] = 44.63, ["Neon"] = 3.68, ["Neon|Fly"] = 141.87, ["Neon|Ride"] = 92.11, ["Neon|Fly|Ride"] = 420, ["Mega"] = 14.44, ["Mega|Ride"] = 93.14}},
    ["rbxassetid://4708551264"] = {name = "Bandicoot", prices = {["default"] = 2.1, ["Fly"] = 17103.32, ["Ride"] = 25.41, ["Fly|Ride"] = 39.38, ["Neon"] = 6.57, ["Neon|Fly"] = 21.19, ["Neon|Ride"] = 20.9, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 36.71, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 103.69}},
    ["rbxassetid://12480314681"] = {name = "Malaysian Tapir", prices = {["default"] = 38.8, ["Ride"] = 39.38, ["Neon"] = 104.42, ["Neon|Ride"] = 259.88, ["Mega"] = 578.05, ["Mega|Ride"] = 418.69, ["Mega|Fly|Ride"] = 565.29}},
    ["rbxassetid://17482380743"] = {name = "Classic Teapot", prices = {["default"] = 3.94, ["Fly"] = 32.82, ["Ride"] = 30.19, ["Fly|Ride"] = 196.88, ["Neon"] = 41.15, ["Mega"] = 262.5}},
    ["rbxassetid://14146142724"] = {name = "Mongoose", prices = {["default"] = 3.94, ["Ride"] = 31.5, ["Fly|Ride"] = 422.03, ["Neon"] = 26.8, ["Neon|Ride"] = 55.13, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 138.87, ["Mega|Ride"] = 245.6, ["Mega|Fly|Ride"] = 182.26}},
    ["rbxassetid://3181727351"] = {name = "Dog", prices = {["default"] = 2.1, ["Fly"] = 10.77, ["Ride"] = 11.68, ["Neon"] = 2.1, ["Neon|Fly"] = 13.11, ["Neon|Ride"] = 15.89, ["Neon|Fly|Ride"] = 24.93, ["Mega"] = 11.8, ["Mega|Fly"] = 17.07, ["Mega|Ride"] = 17.32, ["Mega|Fly|Ride"] = 53.74}},
    ["rbxassetid://14267322852"] = {name = "Angelfish", prices = {["default"] = 2.1, ["Neon"] = 15.06, ["Neon|Fly"] = 141.87, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 65.63, ["Mega|Ride"] = 137.82}},
    ["rbxassetid://110130591707207"] = {name = "California Condor", prices = {["default"] = 2.1, ["Ride"] = 31.5, ["Neon"] = 2.1, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 31.77, ["Neon|Fly|Ride"] = 78.68, ["Mega"] = 8.47, ["Mega|Ride"] = 45.89, ["Mega|Fly|Ride"] = 79.26}},
    ["rbxassetid://123567499475377"] = {name = "Forest Sprite", prices = {["default"] = 2.1, ["Ride"] = 55.06, ["Neon"] = 2.1, ["Neon|Fly"] = 42, ["Mega"] = 14.44, ["Mega|Ride"] = 113.29, ["Mega|Fly|Ride"] = 212.63}},
    ["rbxassetid://8663441035"] = {name = "Lunar White Tiger", prices = {["default"] = 3.94, ["Ride"] = 15.73, ["Fly|Ride"] = 61.59, ["Neon"] = 8.65, ["Neon|Fly"] = 76.9, ["Neon|Ride"] = 26.23, ["Neon|Fly|Ride"] = 109.47, ["Mega"] = 113.24, ["Mega|Ride"] = 141.75, ["Mega|Fly|Ride"] = 262.54}},
    ["rbxassetid://16000498338"] = {name = "Groundhog", prices = {["default"] = 157.5, ["Ride"] = 183.75, ["Fly|Ride"] = 393.75, ["Neon"] = 912.19, ["Neon|Ride"] = 845.8, ["Neon|Fly|Ride"] = 846.86, ["Mega"] = 8468.46, ["Mega|Fly|Ride"] = 3192.33}},
    ["rbxassetid://73268582142443"] = {name = "Kelp Raider", prices = {["default"] = 2.1, ["Fly|Ride"] = 131.25, ["Neon"] = 9.18, ["Neon|Ride"] = 47.25, ["Mega"] = 91.88, ["Mega|Fly|Ride"] = 393.37}},
    ["rbxassetid://16369178617"] = {name = "Ornate Horned Frog", prices = {["default"] = 2.1, ["Fly"] = 103.68, ["Ride"] = 38.07, ["Neon"] = 15.89, ["Neon|Ride"] = 144.38, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 231.83, ["Mega|Ride"] = 406.5, ["Mega|Fly|Ride"] = 410.45}},
    ["rbxassetid://6245080170"] = {name = "Lunar Ox", prices = {["default"] = 2.1, ["Fly"] = 22.32, ["Ride"] = 13.13, ["Fly|Ride"] = 42.34, ["Neon"] = 3.76, ["Neon|Fly"] = 43.32, ["Neon|Ride"] = 18.19, ["Neon|Fly|Ride"] = 61.69, ["Mega"] = 48.69, ["Mega|Ride"] = 57.18, ["Mega|Fly|Ride"] = 99.52}},
    ["rbxassetid://92652981666929"] = {name = "Starmite", prices = {["default"] = 2.1, ["Fly"] = 36.01, ["Ride"] = 22.32, ["Fly|Ride"] = 122.79, ["Neon"] = 7.77, ["Neon|Fly"] = 42.36, ["Neon|Ride"] = 103.52, ["Mega"] = 273.12}},
    ["rbxassetid://9482496753"] = {name = "King Penguin", prices = {["default"] = 2.63, ["Fly"] = 26.24, ["Ride"] = 15.59, ["Fly|Ride"] = 35.94, ["Neon"] = 26.25, ["Neon|Fly"] = 57.18, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 141.48, ["Mega"] = 144.38, ["Mega|Ride"] = 265.53, ["Mega|Fly|Ride"] = 277.36}},
    ["rbxassetid://10489161125"] = {name = "Tanuki", prices = {["default"] = 2.1, ["Ride"] = 27.36, ["Fly|Ride"] = 246.75, ["Neon"] = 20.11, ["Neon|Fly|Ride"] = 628.81, ["Mega"] = 264.66, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 282.85}},
    ["rbxassetid://7126720060"] = {name = "Wyvern", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 16.95, ["Fly|Ride"] = 32.82, ["Neon"] = 37.06, ["Neon|Fly"] = 57.17, ["Neon|Ride"] = 35.28, ["Neon|Fly|Ride"] = 77.76, ["Mega"] = 233.63, ["Mega|Ride"] = 124.73, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://4506925800"] = {name = "Swan", prices = {["default"] = 57.73, ["Fly"] = 141.84, ["Ride"] = 103.69, ["Fly|Ride"] = 110.24, ["Neon"] = 262.49, ["Neon|Fly"] = 301.87, ["Neon|Ride"] = 328.12, ["Neon|Fly|Ride"] = 423.45, ["Mega|Ride"] = 1397.82, ["Mega|Fly|Ride"] = 1354.97}},
    ["rbxassetid://13621428133"] = {name = "Tortuga de la Isla", prices = {["default"] = 251.05, ["Fly"] = 380.85, ["Ride"] = 265.13, ["Fly|Ride"] = 317, ["Neon|Ride"] = 1055.4, ["Neon|Fly|Ride"] = 959.49, ["Mega"] = 10585.57, ["Mega|Fly|Ride"] = 3725.08}},
    ["rbxassetid://6684832189"] = {name = "Lamb", prices = {["default"] = 67.76, ["Fly"] = 84, ["Ride"] = 68.99, ["Fly|Ride"] = 121.36, ["Neon"] = 367.5, ["Neon|Ride"] = 350.01, ["Neon|Fly|Ride"] = 367.5, ["Mega|Fly|Ride"] = 1043.75}},
    ["rbxassetid://122365328950491"] = {name = "Blossom Snake", prices = {["default"] = 3.33, ["Ride"] = 22.82, ["Fly|Ride"] = 99.5, ["Neon"] = 19.69, ["Neon|Ride"] = 52.49, ["Mega"] = 128.07, ["Mega|Ride"] = 122.07, ["Mega|Fly|Ride"] = 410.45}},
    ["rbxassetid://14360919997"] = {name = "Toasty Red Panda", prices = {["default"] = 15.75, ["Ride"] = 26.25, ["Fly|Ride"] = 135.7, ["Neon"] = 48.57, ["Neon|Ride"] = 99.45, ["Neon|Fly|Ride"] = 184.21, ["Mega"] = 372.84, ["Mega|Ride"] = 314.62, ["Mega|Fly|Ride"] = 387.44}},
    ["rbxassetid://3181727278"] = {name = "Rabbit", prices = {["default"] = 2.1, ["Fly"] = 30.55, ["Ride"] = 14.42, ["Fly|Ride"] = 39.38, ["Neon"] = 3.92, ["Neon|Ride"] = 24.43, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 55.06, ["Mega|Fly"] = 111.76, ["Mega|Ride"] = 99.53, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://14782579567"] = {name = "Nightmare Owl", prices = {["default"] = 3.76, ["Fly"] = 42, ["Ride"] = 21.19, ["Fly|Ride"] = 104.99, ["Neon"] = 59.07, ["Neon|Ride"] = 89.18, ["Neon|Fly|Ride"] = 136.83, ["Mega"] = 317.58, ["Mega|Ride"] = 1181.17, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://6498256342"] = {name = "Narwhal", prices = {["default"] = 2.1, ["Fly"] = 26.84, ["Ride"] = 17, ["Fly|Ride"] = 45.94, ["Neon"] = 10.5, ["Neon|Ride"] = 25.23, ["Neon|Fly|Ride"] = 92.54, ["Mega"] = 131.25, ["Mega|Ride"] = 129.94, ["Mega|Fly|Ride"] = 399}},
    ["rbxassetid://9227407648"] = {name = "Ibex", prices = {["default"] = 2.6, ["Ride"] = 24.36, ["Fly|Ride"] = 328.13, ["Neon"] = 34.12, ["Neon|Ride"] = 34.21, ["Neon|Fly|Ride"] = 57.75, ["Mega"] = 268.89, ["Mega|Ride"] = 141.87}},
    ["rbxassetid://16440727263"] = {name = "Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 28.6, ["Ride"] = 15.75, ["Neon"] = 2.1, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 71.35, ["Mega"] = 11.82, ["Mega|Ride"] = 24.94, ["Mega|Fly|Ride"] = 81.03}},
    ["rbxassetid://10318106327"] = {name = "Yellow Butterfly", prices = {["default"] = 2.1, ["Fly"] = 55.31, ["Ride"] = 15.8, ["Fly|Ride"] = 50.82, ["Neon"] = 7.88, ["Neon|Fly"] = 70.94, ["Neon|Ride"] = 31.6, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 103.69, ["Mega|Ride"] = 111.57, ["Mega|Fly|Ride"] = 181.02}},
    ["rbxassetid://13894169749"] = {name = "Black Kite", prices = {["default"] = 2.1, ["Fly"] = 36.99, ["Ride"] = 18.38, ["Fly|Ride"] = 91.88, ["Neon"] = 19.06, ["Neon|Ride"] = 152.79, ["Neon|Fly|Ride"] = 124.92, ["Mega"] = 137.63, ["Mega|Fly|Ride"] = 270.38}},
    ["rbxassetid://4506925595"] = {name = "Polar Bear", prices = {["default"] = 111.57, ["Fly"] = 182.45, ["Ride"] = 140.44, ["Fly|Ride"] = 196.88, ["Neon"] = 578.11, ["Neon|Fly"] = 526.32, ["Neon|Ride"] = 529.29, ["Neon|Fly|Ride"] = 538.11, ["Mega|Fly|Ride"] = 1639.97}},
    ["rbxassetid://14639006189"] = {name = "Canada Goose", prices = {["default"] = 6.57, ["Fly|Ride"] = 304.45, ["Neon"] = 48.7, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 892.38, ["Mega"] = 281.91, ["Mega|Ride"] = 346.5, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://5721844402"] = {name = "Triceratops", prices = {["default"] = 2.1, ["Fly"] = 19.67, ["Ride"] = 19.41, ["Fly|Ride"] = 70.29, ["Neon"] = 38.78, ["Neon|Fly"] = 152.78, ["Neon|Ride"] = 30.85, ["Neon|Fly|Ride"] = 106.32, ["Mega"] = 249.38, ["Mega|Ride"] = 197.97, ["Mega|Fly|Ride"] = 141.87}},
    ["rbxassetid://83805820117149"] = {name = "Golden Jaguar", prices = {["default"] = 18.95, ["Ride"] = 81.48, ["Fly|Ride"] = 420.76, ["Neon"] = 78.56, ["Neon|Ride"] = 101.63, ["Neon|Fly|Ride"] = 184.21, ["Mega"] = 409.68, ["Mega|Ride"] = 426.57, ["Mega|Fly|Ride"] = 381.94}},
    ["rbxassetid://13936754497"] = {name = "Pinocchio", prices = {["default"] = 2.1}},
    ["rbxassetid://17059776562"] = {name = "Ankylosaurus", prices = {["default"] = 2.1, ["Ride"] = 28.88, ["Neon"] = 43.47, ["Neon|Fly|Ride"] = 608.83, ["Mega"] = 275.63, ["Mega|Ride"] = 349.34, ["Mega|Fly|Ride"] = 524.9}},
    ["rbxassetid://3181727813"] = {name = "Horse", prices = {["default"] = 28.59, ["Fly"] = 31.46, ["Ride"] = 32.82, ["Fly|Ride"] = 50.5, ["Neon|Fly"] = 101818.18, ["Neon|Fly|Ride"] = 141.87, ["Mega"] = 2117.13, ["Mega|Fly|Ride"] = 988.71}},
    ["rbxassetid://101098195340953"] = {name = "Mexican Wolf", prices = {["default"] = 2.1, ["Ride"] = 16.95, ["Neon"] = 2.1, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 112.07, ["Mega"] = 19.69, ["Mega|Fly"] = 241.37, ["Mega|Ride"] = 85.31, ["Mega|Fly|Ride"] = 198.85}},
    ["rbxassetid://13894408663"] = {name = "Seagull", prices = {["default"] = 2.63, ["Ride"] = 30.8, ["Neon"] = 30.8, ["Neon|Fly|Ride"] = 214.35, ["Mega"] = 91.88, ["Mega|Fly"] = 380.82, ["Mega|Fly|Ride"] = 253}},
    ["rbxassetid://6998403532"] = {name = "Sasquatch", prices = {["default"] = 2.1, ["Fly"] = 28.6, ["Ride"] = 14.95, ["Fly|Ride"] = 50.18, ["Neon"] = 12.69, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 20.98, ["Neon|Fly|Ride"] = 62.76, ["Mega"] = 141.87, ["Mega|Ride"] = 116.8, ["Mega|Fly|Ride"] = 228.75}},
    ["rbxassetid://108348392849720"] = {name = "Water Opossum", prices = {["default"] = 2.1, ["Ride"] = 65.63, ["Neon"] = 3.28, ["Neon|Ride"] = 26.64, ["Mega"] = 27.54, ["Mega|Ride"] = 69.45, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://11758575705"] = {name = "Moon Rabbit", prices = {["default"] = 38.78, ["Ride"] = 76.5, ["Neon"] = 157.5, ["Neon|Fly"] = 423.45, ["Neon|Ride"] = 225.75, ["Mega"] = 714, ["Mega|Ride"] = 761.24, ["Mega|Fly|Ride"] = 882.7}},
    ["rbxassetid://15922874831"] = {name = "Roadrunner", prices = {["default"] = 3.78, ["Fly"] = 78.75, ["Ride"] = 21.19, ["Fly|Ride"] = 170.62, ["Neon"] = 124.59, ["Mega"] = 207.38, ["Mega|Ride"] = 198.02, ["Mega|Fly|Ride"] = 964.36}},
    ["rbxassetid://6060988175"] = {name = "Snowman", prices = {["default"] = 2.1, ["Fly"] = 32.81, ["Ride"] = 22.23, ["Fly|Ride"] = 55.13, ["Neon"] = 10.48, ["Neon|Fly"] = 99.48, ["Neon|Ride"] = 40.61, ["Neon|Fly|Ride"] = 82.35, ["Mega"] = 196.67, ["Mega|Ride"] = 152.78, ["Mega|Fly|Ride"] = 194.08}},
    ["rbxassetid://12720029414"] = {name = "Wood Pigeon", prices = {["default"] = 261.45, ["Fly"] = 433.13, ["Ride"] = 350.06, ["Neon"] = 18316.2, ["Mega|Ride"] = 1753.5, ["Mega|Fly|Ride"] = 1748.95}},
    ["rbxassetid://136340738568203"] = {name = "Mr Whiskerpips", prices = {["default"] = 9.08, ["Ride"] = 30.19, ["Fly|Ride"] = 72.19, ["Neon"] = 64.97, ["Neon|Ride"] = 70.94, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 289.75, ["Mega|Ride"] = 262.49, ["Mega|Fly|Ride"] = 383.04}},
    ["rbxassetid://127204329704553"] = {name = "German Shepherd", prices = {["default"] = 62.25, ["Fly"] = 118.12, ["Ride"] = 91.2, ["Fly|Ride"] = 190.47, ["Neon"] = 266.59, ["Neon|Ride"] = 225.75, ["Neon|Fly|Ride"] = 377.35, ["Mega"] = 981.29, ["Mega|Ride"] = 1325.33, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://99868640713300"] = {name = "Puptune", prices = {["default"] = 17.78, ["Ride"] = 53.82, ["Fly|Ride"] = 169.36, ["Neon"] = 78.68, ["Neon|Ride"] = 124.68, ["Neon|Fly|Ride"] = 259.8, ["Mega"] = 339.94, ["Mega|Ride"] = 336, ["Mega|Fly|Ride"] = 570.07}},
    ["rbxassetid://9993276067"] = {name = "2022 Uplift Butterfly", prices = {["default"] = 8.49, ["Ride"] = 30.8, ["Fly|Ride"] = 91.04, ["Neon|Ride"] = 141.83, ["Neon|Fly|Ride"] = 211.8, ["Mega|Ride"] = 529.29, ["Mega|Fly|Ride"] = 471.09}},
    ["rbxassetid://136574776317301"] = {name = "Sweetheart Rat", prices = {["default"] = 19.69, ["Ride"] = 48.69, ["Neon"] = 72.07, ["Neon|Ride"] = 91.8, ["Neon|Fly|Ride"] = 268.89, ["Mega"] = 236.25, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 440.37}},
    ["rbxassetid://17649489402"] = {name = "Cow Calf", prices = {["default"] = 13.71, ["Ride"] = 38.89, ["Fly|Ride"] = 51.38, ["Neon"] = 69.81, ["Neon|Fly"] = 113.29, ["Neon|Ride"] = 56.05, ["Neon|Fly|Ride"] = 282.65, ["Mega"] = 227.07, ["Mega|Ride"] = 334.68, ["Mega|Fly|Ride"] = 423.45}},
    ["rbxassetid://77869404304609"] = {name = "Budgie Witch", prices = {["default"] = 2.1, ["Ride"] = 33.88, ["Fly|Ride"] = 65.63, ["Neon"] = 2.1, ["Neon|Fly"] = 28.6, ["Neon|Ride"] = 45.71, ["Mega"] = 12.42, ["Mega|Fly|Ride"] = 706.07}},
    ["rbxassetid://111676861947081"] = {name = "The Black Dog", prices = {["default"] = 3.82, ["Ride"] = 24.36, ["Neon"] = 6.57, ["Neon|Fly"] = 105.88, ["Neon|Ride"] = 49.76, ["Mega"] = 91.82, ["Mega|Ride"] = 226.55, ["Mega|Fly|Ride"] = 1058.57}},
    ["rbxassetid://13104122472"] = {name = "Borhyaena Gigantica", prices = {["default"] = 2.63, ["Neon"] = 18.36, ["Neon|Ride"] = 295.32, ["Mega"] = 336, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://105232492496005"] = {name = "Firefighter Gibbon", prices = {["default"] = 3.92, ["Ride"] = 76.41, ["Neon"] = 16.57, ["Neon|Ride"] = 78.72, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 91.88, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 282.65}},
    ["rbxassetid://3409443514"] = {name = "Elephant", prices = {["default"] = 630, ["Fly"] = 875.34, ["Ride"] = 565.22, ["Fly|Ride"] = 787.5, ["Neon|Ride"] = 2026.1, ["Neon|Fly|Ride"] = 1908.6, ["Mega|Fly|Ride"] = 5878.95}},
    ["rbxassetid://10137833682"] = {name = "Brown-Chested Pheasant", prices = {["default"] = 3.93, ["Fly"] = 57.18, ["Ride"] = 19.9, ["Fly|Ride"] = 70.71, ["Neon"] = 20.29, ["Neon|Ride"] = 84.48, ["Mega"] = 219.63, ["Mega|Ride"] = 278.2, ["Mega|Fly|Ride"] = 281.58}},
    ["rbxassetid://12490691849"] = {name = "Gecko", prices = {["default"] = 36.75, ["Fly"] = 70.88, ["Ride"] = 23.45, ["Fly|Ride"] = 70.76, ["Neon"] = 42.24, ["Neon|Fly"] = 315, ["Neon|Ride"] = 79.36, ["Neon|Fly|Ride"] = 190.42, ["Mega"] = 271.71, ["Mega|Ride"] = 221.03, ["Mega|Fly|Ride"] = 336}},
    ["rbxassetid://9913459163"] = {name = "Trapdoor Snail", prices = {["default"] = 2.1, ["Fly"] = 27.54, ["Ride"] = 22.14, ["Fly|Ride"] = 317.55, ["Neon"] = 59.29, ["Mega"] = 304.42, ["Mega|Ride"] = 317.58, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://124413732651376"] = {name = "Gumball Caterpillar", prices = {["default"] = 2.1, ["Fly"] = 27.54, ["Ride"] = 31.77, ["Fly|Ride"] = 63.66, ["Neon"] = 9.19, ["Neon|Ride"] = 33.89, ["Neon|Fly|Ride"] = 105, ["Mega"] = 56.39, ["Mega|Ride"] = 93.51, ["Mega|Fly|Ride"] = 191.63}},
    ["rbxassetid://96107383056013"] = {name = "Gummy Guana", prices = {["default"] = 2.1, ["Ride"] = 19.05, ["Neon"] = 2.1, ["Neon|Ride"] = 40.15, ["Mega"] = 14.95, ["Mega|Fly"] = 91.05, ["Mega|Fly|Ride"] = 258.83}},
    ["rbxassetid://3261465951"] = {name = "Pet Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://11245006051"] = {name = "Therapy Dog", prices = {["default"] = 3.94, ["Neon"] = 87.94, ["Neon|Ride"] = 105.88, ["Mega"] = 385.33, ["Mega|Ride"] = 288.75, ["Mega|Fly|Ride"] = 948.1}},
    ["rbxassetid://76323474173289"] = {name = "Kelp Crewmate", prices = {["default"] = 2.1, ["Neon"] = 3.94, ["Neon|Ride"] = 45.94, ["Mega"] = 40.69, ["Mega|Ride"] = 63, ["Mega|Fly|Ride"] = 358.86}},
    ["rbxassetid://14978701264"] = {name = "Scarecrow Horse", prices = {["default"] = 2.1, ["Fly"] = 42, ["Ride"] = 24.62, ["Fly|Ride"] = 328.11, ["Neon"] = 13.11, ["Neon|Fly"] = 42, ["Neon|Ride"] = 31.12, ["Neon|Fly|Ride"] = 194.99, ["Mega"] = 136.5, ["Mega|Ride"] = 120.69, ["Mega|Fly|Ride"] = 202.2}},
    ["rbxassetid://3409443801"] = {name = "Lion", prices = {["default"] = 579.04, ["Fly"] = 755.73, ["Ride"] = 538.13, ["Fly|Ride"] = 498.75, ["Neon|Ride"] = 1378.12, ["Neon|Fly|Ride"] = 1384.24, ["Mega|Fly|Ride"] = 6633.99}},
    ["rbxassetid://13979014954"] = {name = "Fossa", prices = {["default"] = 6.25, ["Fly"] = 196.88, ["Ride"] = 70.92, ["Neon"] = 30.82, ["Neon|Ride"] = 127.03, ["Mega"] = 211.32, ["Mega|Ride"] = 213.22, ["Mega|Fly|Ride"] = 421.32}},
    ["rbxassetid://137886461285917"] = {name = "Angus Cow", prices = {["default"] = 2.1, ["Ride"] = 24.25, ["Neon"] = 3.94, ["Neon|Fly"] = 30.82, ["Neon|Ride"] = 63.52, ["Neon|Fly|Ride"] = 107.99, ["Mega"] = 31.48, ["Mega|Fly"] = 124.69, ["Mega|Ride"] = 82.67, ["Mega|Fly|Ride"] = 212.63}},
    ["rbxassetid://128343324254978"] = {name = "Blue Cat", prices = {["default"] = 2.1, ["Ride"] = 26.24, ["Neon"] = 2.1, ["Neon|Ride"] = 65.49, ["Mega"] = 19.69, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://79274485636628"] = {name = "Indian Flying Fox", prices = {["default"] = 8.33, ["Fly"] = 60.38, ["Ride"] = 39.37, ["Fly|Ride"] = 110.1, ["Neon"] = 36.51, ["Neon|Ride"] = 48.57, ["Neon|Fly|Ride"] = 105.83, ["Mega"] = 265.71, ["Mega|Fly"] = 282.65, ["Mega|Ride"] = 235.23, ["Mega|Fly|Ride"] = 288.47}},
    ["rbxassetid://96039704958671"] = {name = "Singularity Pisces", prices = {["default"] = 8.33, ["Neon"] = 67.29, ["Neon|Fly|Ride"] = 845.78, ["Mega"] = 312.3, ["Mega|Ride"] = 815.11, ["Mega|Fly|Ride"] = 954.85}},
    ["rbxassetid://12489494348"] = {name = "Komodo Dragon", prices = {["default"] = 15.89, ["Neon"] = 114.03, ["Mega"] = 456.06, ["Mega|Fly|Ride"] = 912.11}},
    ["rbxassetid://14360919129"] = {name = "Flaming Zebra", prices = {["default"] = 12.8, ["Ride"] = 52.5, ["Fly|Ride"] = 65.63, ["Neon"] = 63, ["Neon|Ride"] = 125.94, ["Neon|Fly|Ride"] = 281.53, ["Mega"] = 508.12, ["Mega|Ride"] = 360.94, ["Mega|Fly|Ride"] = 565.29}},
    ["rbxassetid://108242367048842"] = {name = "Honey Badger", prices = {["default"] = 301.87, ["Ride"] = 341.25, ["Fly|Ride"] = 473.21, ["Neon"] = 1849.31, ["Neon|Ride"] = 1905.42, ["Neon|Fly|Ride"] = 3175.69, ["Mega|Fly|Ride"] = 3543.75}},
    ["rbxassetid://11119262646"] = {name = "Evil Chickatrice", prices = {["default"] = 2.5, ["Ride"] = 17.88, ["Fly|Ride"] = 274.32, ["Neon"] = 52.45, ["Neon|Ride"] = 70.94, ["Neon|Fly|Ride"] = 141.87, ["Mega|Ride"] = 230.77, ["Mega|Fly|Ride"] = 256.18}},
    ["rbxassetid://120631772928905"] = {name = "Subzero Scorpion", prices = {["default"] = 5.24, ["Ride"] = 22.32, ["Fly|Ride"] = 278.54, ["Neon"] = 112.22, ["Neon|Ride"] = 367.33, ["Mega"] = 176.8, ["Mega|Fly|Ride"] = 1200.42}},
    ["rbxassetid://70394243440806"] = {name = "Ghostly Cat", prices = {["default"] = 7.38, ["Ride"] = 26.24, ["Fly|Ride"] = 184.17, ["Neon"] = 21.51, ["Neon|Ride"] = 90.56, ["Neon|Fly|Ride"] = 313.22, ["Mega"] = 232.32, ["Mega|Ride"] = 236.25, ["Mega|Fly|Ride"] = 314.98}},
    ["rbxassetid://108186720416551"] = {name = "Storm Condor", prices = {["default"] = 2.1, ["Ride"] = 28.6, ["Fly|Ride"] = 57.23, ["Neon"] = 6.13, ["Neon|Fly"] = 65.65, ["Neon|Ride"] = 105, ["Mega"] = 36.75, ["Mega|Fly"] = 99.52, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 190.55}},
    ["rbxassetid://11181152874"] = {name = "Mule", prices = {["default"] = 31.49, ["Ride"] = 57.18, ["Fly|Ride"] = 133.38, ["Neon"] = 233.92, ["Neon|Ride"] = 230.77, ["Neon|Fly|Ride"] = 456.06, ["Mega"] = 988.71, ["Mega|Ride"] = 988.71, ["Mega|Fly|Ride"] = 948.04}},
    ["rbxassetid://94781392732758"] = {name = "Onza", prices = {["default"] = 2.1, ["Fly"] = 70.88, ["Ride"] = 23.76, ["Fly|Ride"] = 107.2, ["Neon"] = 7.86, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 36.53, ["Neon|Fly|Ride"] = 115.5, ["Mega"] = 69.57, ["Mega|Fly"] = 159.86, ["Mega|Ride"] = 89.25, ["Mega|Fly|Ride"] = 213.22}},
    ["rbxassetid://102763887893057"] = {name = "Cherub Chipmunk", prices = {["default"] = 2.1, ["Fly"] = 70.92, ["Ride"] = 28.49, ["Fly|Ride"] = 105.86, ["Neon"] = 3.94, ["Neon|Fly"] = 26.23, ["Neon|Ride"] = 35.93, ["Neon|Fly|Ride"] = 143.01, ["Mega"] = 31.5, ["Mega|Ride"] = 73.43, ["Mega|Fly|Ride"] = 182.44}},
    ["rbxassetid://104845330408668"] = {name = "Icy Porcupine", prices = {["default"] = 2.1, ["Ride"] = 21.19, ["Fly|Ride"] = 262.5, ["Neon"] = 6.56, ["Neon|Ride"] = 31.77, ["Neon|Fly|Ride"] = 472.49, ["Mega"] = 62.95, ["Mega|Ride"] = 103.76, ["Mega|Fly|Ride"] = 210.16}},
    ["rbxassetid://12597275903"] = {name = "White Sand Dollar", prices = {["default"] = 75.95, ["Fly"] = 141.84, ["Ride"] = 96.94, ["Fly|Ride"] = 152.43, ["Neon"] = 364.88, ["Neon|Fly"] = 423.45, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 652.98, ["Mega|Fly|Ride"] = 819}},
    ["rbxassetid://9901393350"] = {name = "Irish Water Spaniel", prices = {["default"] = 282.65, ["Ride"] = 312.25, ["Fly|Ride"] = 453.83, ["Neon|Ride"] = 1365, ["Neon|Fly|Ride"] = 1509.38, ["Mega"] = 12702.69, ["Mega|Fly|Ride"] = 5169.28}},
    ["rbxassetid://128640048014369"] = {name = "River Otter", prices = {["default"] = 3.6, ["Neon"] = 15.52, ["Mega"] = 71.69, ["Mega|Fly"] = 423.45, ["Mega|Ride"] = 191.54, ["Mega|Fly|Ride"] = 328.27}},
    ["rbxassetid://138984599254588"] = {name = "Tree Sasquatch", prices = {["default"] = 2.1, ["Ride"] = 32.94, ["Neon"] = 10.28, ["Neon|Ride"] = 52.5, ["Mega"] = 38.12, ["Mega|Ride"] = 131.07, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://15870220155"] = {name = "Vulture", prices = {["default"] = 2.55, ["Fly"] = 28.6, ["Ride"] = 53.82, ["Fly|Ride"] = 52.5, ["Neon"] = 42.36, ["Neon|Fly|Ride"] = 117.45, ["Mega"] = 286.13}},
    ["rbxassetid://7734902490"] = {name = "Halloween Black Mummy Cat", prices = {["default"] = 2.1, ["Ride"] = 18.24, ["Fly|Ride"] = 43.32, ["Neon"] = 6.57, ["Neon|Ride"] = 24.94, ["Neon|Fly|Ride"] = 66.39, ["Mega"] = 50.35, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 142.23}},
    ["rbxassetid://116677376014234"] = {name = "Sunflower Friend", prices = {["default"] = 2.1, ["Ride"] = 160.76, ["Neon"] = 7.23, ["Mega"] = 26.24, ["Mega|Fly|Ride"] = 989.63}},
    ["rbxassetid://13186022212"] = {name = "Grinmoire", prices = {["default"] = 2.1, ["Fly"] = 57.22, ["Ride"] = 17.48, ["Fly|Ride"] = 45.94, ["Neon"] = 3.15, ["Neon|Ride"] = 28.58, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 35.26, ["Mega|Ride"] = 49.9, ["Mega|Fly|Ride"] = 139.28}},
    ["rbxassetid://11119263014"] = {name = "Chickatrice", prices = {["default"] = 2.1, ["Fly"] = 49.64, ["Ride"] = 17.07, ["Fly|Ride"] = 49.88, ["Neon"] = 10.5, ["Neon|Ride"] = 38.78, ["Neon|Fly|Ride"] = 60.19, ["Mega"] = 184.21, ["Mega|Ride"] = 111.22, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://13104110160"] = {name = "Blue Ringed Octopus", prices = {["default"] = 53.48, ["Fly"] = 95.27, ["Ride"] = 70.88, ["Fly|Ride"] = 105, ["Neon"] = 203.23, ["Neon|Ride"] = 131.25, ["Mega"] = 417.38, ["Mega|Ride"] = 472.5, ["Mega|Fly|Ride"] = 592.8}},
    ["rbxassetid://16088265753"] = {name = "Flaming Fox", prices = {["default"] = 70.56, ["Fly"] = 120.67, ["Ride"] = 89.25, ["Fly|Ride"] = 214.37, ["Neon"] = 354.59, ["Neon|Fly"] = 444.61, ["Neon|Ride"] = 380.82, ["Neon|Fly|Ride"] = 517.63, ["Mega"] = 1690.28, ["Mega|Ride"] = 1368.15, ["Mega|Fly|Ride"] = 1369.78}},
    ["rbxassetid://84105347355723"] = {name = "Gibbon", prices = {["default"] = 2.1, ["Ride"] = 19.28, ["Fly|Ride"] = 105, ["Neon"] = 3.94, ["Neon|Ride"] = 36.01, ["Neon|Fly|Ride"] = 228.38, ["Mega"] = 28.88, ["Mega|Ride"] = 76.13, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://9543194411"] = {name = "Swordfish", prices = {["default"] = 2.1, ["Fly"] = 16.74, ["Ride"] = 15.73, ["Fly|Ride"] = 34, ["Neon"] = 2.63, ["Neon|Ride"] = 17.82, ["Neon|Fly|Ride"] = 42, ["Mega"] = 36.07, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 197.97}},
    ["rbxassetid://11706157391"] = {name = "Steppe Lion", prices = {["default"] = 5.39, ["Ride"] = 57.18, ["Fly|Ride"] = 1312.5, ["Neon"] = 59.01, ["Neon|Ride"] = 31.82, ["Mega"] = 460.69, ["Mega|Ride"] = 417.37, ["Mega|Fly|Ride"] = 635.92}},
    ["rbxassetid://18119064023"] = {name = "Bald Eagle", prices = {["default"] = 391.69, ["Ride"] = 400.14, ["Fly|Ride"] = 431.82, ["Neon|Ride"] = 1129.49, ["Neon|Fly|Ride"] = 1129.49, ["Mega|Fly|Ride"] = 5081.08}},
    ["rbxassetid://6060991172"] = {name = "Lynx", prices = {["default"] = 20.97, ["Fly"] = 217.88, ["Ride"] = 45.63, ["Fly|Ride"] = 211.7, ["Neon"] = 118.13, ["Neon|Ride"] = 113.29, ["Neon|Fly|Ride"] = 222.31, ["Mega|Ride"] = 721.88, ["Mega|Fly|Ride"] = 790.38}},
    ["rbxassetid://10614198346"] = {name = "Pomeranian", prices = {["default"] = 2.1, ["Ride"] = 20.12, ["Neon"] = 7.88, ["Neon|Ride"] = 36.03, ["Mega"] = 68.25, ["Mega|Ride"] = 126.77, ["Mega|Fly|Ride"] = 211.74}},
    ["rbxassetid://13663102008"] = {name = "Angler Fish", prices = {["default"] = 2.1, ["Fly"] = 211.76, ["Ride"] = 65.63, ["Neon"] = 108.83, ["Mega"] = 283.81}},
    ["rbxassetid://5067925193"] = {name = "Toy Monkey", prices = {["default"] = 40.22, ["Ride"] = 39.37, ["Fly|Ride"] = 65.64, ["Neon"] = 282.61, ["Neon|Ride"] = 141.75, ["Neon|Fly|Ride"] = 206.07, ["Mega"] = 2540.55, ["Mega|Ride"] = 1835.55, ["Mega|Fly|Ride"] = 684.08}},
    ["rbxassetid://15698960105"] = {name = "Kookaburra", prices = {["default"] = 74.59, ["Fly"] = 107.2, ["Ride"] = 124.69, ["Fly|Ride"] = 117.15, ["Neon"] = 317.55, ["Neon|Ride"] = 469.87, ["Neon|Fly|Ride"] = 433.13, ["Mega"] = 3105.82, ["Mega|Fly|Ride"] = 2090.66}},
    ["rbxassetid://14266900917"] = {name = "Ring-tailed Lemur", prices = {["default"] = 262.49, ["Fly"] = 503.83, ["Ride"] = 337.5, ["Fly|Ride"] = 341.25, ["Neon"] = 1151.06, ["Neon|Ride"] = 1181.25, ["Neon|Fly|Ride"] = 1200.42, ["Mega"] = 4940.31, ["Mega|Fly|Ride"] = 3670.03}},
    ["rbxassetid://10467419131"] = {name = "Leopard Cat", prices = {["default"] = 9.92, ["Ride"] = 53.81, ["Fly|Ride"] = 78.35, ["Neon"] = 89.56, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 98.43, ["Neon|Fly|Ride"] = 193.06, ["Mega"] = 379.32, ["Mega|Ride"] = 406.43, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://6498256485"] = {name = "Crab", prices = {["default"] = 2.1, ["Fly"] = 26.24, ["Ride"] = 15.73, ["Fly|Ride"] = 57.23, ["Neon"] = 28.6, ["Neon|Fly"] = 70.94, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 93.17, ["Mega|Ride"] = 90.46, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://5721843587"] = {name = "Glyptodon", prices = {["default"] = 2.1, ["Fly"] = 29.91, ["Ride"] = 17.07, ["Fly|Ride"] = 62.97, ["Neon"] = 82.58, ["Neon|Ride"] = 39.9, ["Neon|Fly|Ride"] = 141.87, ["Mega|Ride"] = 160.92, ["Mega|Fly|Ride"] = 224.43}},
    ["rbxassetid://13979141397"] = {name = "Giant Anteater", prices = {["default"] = 269.94, ["Ride"] = 342.96, ["Fly|Ride"] = 365.98, ["Neon"] = 1312.5, ["Neon|Ride"] = 1400.44, ["Neon|Fly|Ride"] = 1526.46, ["Mega"] = 6081.37, ["Mega|Fly|Ride"] = 5864.41}},
    ["rbxassetid://109730629255705"] = {name = "Ruddy Duck", prices = {["default"] = 2.1, ["Neon"] = 6.56, ["Neon|Fly|Ride"] = 118125, ["Mega"] = 35.44, ["Mega|Ride"] = 268.89}},
    ["rbxassetid://6498259006"] = {name = "Clownfish", prices = {["default"] = 6.04, ["Fly"] = 96.33, ["Ride"] = 16.21, ["Neon"] = 34.99, ["Neon|Ride"] = 34.32, ["Neon|Fly|Ride"] = 97.05, ["Mega"] = 182.44, ["Mega|Ride"] = 117.51, ["Mega|Fly|Ride"] = 239.98}},
    ["rbxassetid://11758569695"] = {name = "Amami Rabbit", prices = {["default"] = 19.67, ["Ride"] = 91.24, ["Fly|Ride"] = 211.7, ["Neon"] = 91.88, ["Neon|Ride"] = 156.61, ["Neon|Fly|Ride"] = 473.16, ["Mega"] = 491.88, ["Mega|Ride"] = 532.45, ["Mega|Fly|Ride"] = 550.46}},
    ["rbxassetid://11505509482"] = {name = "Ice Wolf", prices = {["default"] = 63, ["Fly"] = 99.5, ["Ride"] = 68.8, ["Fly|Ride"] = 77.37, ["Neon|Ride"] = 459.38, ["Neon|Fly|Ride"] = 378, ["Mega|Fly|Ride"] = 1479.87}},
    ["rbxassetid://9994480266"] = {name = "Royal Palace Spaniel", prices = {["default"] = 26.25, ["Fly"] = 42, ["Ride"] = 26.25, ["Fly|Ride"] = 39.38, ["Neon"] = 120.67, ["Neon|Ride"] = 99.75, ["Neon|Fly|Ride"] = 142.92, ["Mega"] = 706.07, ["Mega|Ride"] = 423.45, ["Mega|Fly|Ride"] = 647.85}},
    ["rbxassetid://100897154120273"] = {name = "Clumpty", prices = {["default"] = 2.1, ["Ride"] = 54.26, ["Neon"] = 2.1, ["Neon|Ride"] = 30.19, ["Mega"] = 15.27, ["Mega|Fly|Ride"] = 427.56}},
    ["rbxassetid://11108831285"] = {name = "Ocelot", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 19.69, ["Neon"] = 2.1, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 66.35, ["Mega"] = 14.95, ["Mega|Ride"] = 52.95, ["Mega|Fly|Ride"] = 110.11}},
    ["rbxassetid://99323773370664"] = {name = "Dire Wolf", prices = {["default"] = 6.57, ["Fly"] = 38.12, ["Ride"] = 39.38, ["Fly|Ride"] = 119.94, ["Neon"] = 18.36, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 56.41, ["Neon|Fly|Ride"] = 141.87, ["Mega"] = 128.63, ["Mega|Fly"] = 304.42, ["Mega|Ride"] = 164.07, ["Mega|Fly|Ride"] = 216.57}},
    ["rbxassetid://17649307413"] = {name = "Mini Pig", prices = {["default"] = 1769.25, ["Fly"] = 2060.63, ["Ride"] = 1837.5, ["Fly|Ride"] = 1924.13, ["Neon"] = 6773.95, ["Neon|Ride"] = 5181.65, ["Neon|Fly|Ride"] = 4907.37, ["Mega|Fly|Ride"] = 12757.5}},
    ["rbxassetid://12720029753"] = {name = "Border Collie", prices = {["default"] = 628.95, ["Fly"] = 682.5, ["Ride"] = 640.5, ["Fly|Ride"] = 794.07, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 1895.71, ["Mega"] = 13681.36, ["Mega|Fly|Ride"] = 6678.3}},
    ["rbxassetid://4440866760"] = {name = "Pig", prices = {["default"] = 347.12, ["Fly"] = 420, ["Ride"] = 393.75, ["Fly|Ride"] = 462, ["Neon"] = 912.07, ["Neon|Fly"] = 912.07, ["Neon|Ride"] = 748.13, ["Neon|Fly|Ride"] = 787.5, ["Mega|Fly|Ride"] = 2493.75}},
    ["rbxassetid://4506925854"] = {name = "Arctic Fox", prices = {["default"] = 282.72, ["Fly"] = 418.48, ["Ride"] = 262.5, ["Fly|Ride"] = 379.32, ["Neon"] = 909.56, ["Neon|Fly"] = 3040.58, ["Neon|Ride"] = 787.5, ["Neon|Fly|Ride"] = 918.75, ["Mega|Fly|Ride"] = 4304.11}},
    ["rbxassetid://11758575618"] = {name = "Black Moon Bear", prices = {["default"] = 2.1, ["Ride"] = 18.38, ["Fly|Ride"] = 63.58, ["Neon"] = 6.48, ["Neon|Fly"] = 152.78, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 70.88, ["Mega"] = 52.45, ["Mega|Ride"] = 211.74, ["Mega|Fly|Ride"] = 131.28}},
    ["rbxassetid://15547272520"] = {name = "Christmas Pudding Pup", prices = {["default"] = 103.69, ["Fly"] = 211.7, ["Ride"] = 169.36, ["Fly|Ride"] = 196.88, ["Neon"] = 715.99, ["Neon|Ride"] = 590.63, ["Neon|Fly|Ride"] = 583.01, ["Mega"] = 3810.82, ["Mega|Ride"] = 9174.53, ["Mega|Fly|Ride"] = 2223.9}},
    ["rbxassetid://78519945248690"] = {name = "Zombie Chick", prices = {["default"] = 2.1, ["Fly"] = 183.75, ["Ride"] = 24.36, ["Neon"] = 3.91, ["Neon|Ride"] = 63.87, ["Mega"] = 68.42, ["Mega|Ride"] = 87.94, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://10357178561"] = {name = "Ibis", prices = {["default"] = 2.1, ["Fly"] = 19.06, ["Ride"] = 16.79, ["Fly|Ride"] = 48.7, ["Neon"] = 12.75, ["Neon|Ride"] = 37.07, ["Neon|Fly|Ride"] = 141.87, ["Mega"] = 156.69, ["Mega|Fly"] = 121.75, ["Mega|Ride"] = 124.88, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://96759122303055"] = {name = "Clubtail Dragonfly", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 76.41, ["Neon|Fly|Ride"] = 112.96, ["Mega"] = 23.07}},
    ["rbxassetid://12778628897"] = {name = "Karate Gorilla", prices = {["default"] = 48.49, ["Fly|Ride"] = 209.89, ["Neon"] = 273, ["Neon|Ride"] = 420, ["Mega"] = 2117.13, ["Mega|Ride"] = 721.95, ["Mega|Fly|Ride"] = 972.57}},
    ["rbxassetid://13104121371"] = {name = "Poison Dart Frog", prices = {["default"] = 2.1, ["Fly"] = 21.08, ["Ride"] = 19.28, ["Neon"] = 26.25, ["Neon|Ride"] = 36.01, ["Mega"] = 80.47, ["Mega|Ride"] = 211.74}},
    ["rbxassetid://71881209536633"] = {name = "Humbug", prices = {["default"] = 2.1, ["Ride"] = 17.95, ["Neon"] = 2.1, ["Neon|Fly"] = 40.24, ["Neon|Ride"] = 27.35, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 17.07, ["Mega|Ride"] = 42.36, ["Mega|Fly|Ride"] = 107.19}},
    ["rbxassetid://11109314958"] = {name = "Ghost Wolf", prices = {["default"] = 2.1, ["Fly"] = 32.82, ["Ride"] = 18.38, ["Fly|Ride"] = 45.67, ["Neon"] = 7.01, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 25.12, ["Neon|Fly|Ride"] = 83.93, ["Mega"] = 56.42, ["Mega|Fly"] = 105, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 195.57}},
    ["rbxassetid://16088267136"] = {name = "Wildfire Hawk", prices = {["default"] = 6.36, ["Fly"] = 28.6, ["Ride"] = 25.4, ["Fly|Ride"] = 68.42, ["Neon"] = 35.76, ["Neon|Ride"] = 49.88, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 210, ["Mega|Ride"] = 405.44, ["Mega|Fly|Ride"] = 1004.07}},
    ["rbxassetid://16898328648"] = {name = "Preppy Capuchin Monkey", prices = {["default"] = 21.68, ["Ride"] = 46.23, ["Fly|Ride"] = 107.2, ["Neon"] = 110.92, ["Mega"] = 456.06, ["Mega|Ride"] = 550.46}},
    ["rbxassetid://15921713413"] = {name = "Thorny Devil", prices = {["default"] = 2.1, ["Ride"] = 23.12, ["Fly|Ride"] = 141.84, ["Neon"] = 141.75, ["Neon|Fly|Ride"] = 684.08, ["Mega"] = 471.07, ["Mega|Ride"] = 458.07}},
    ["rbxassetid://16441364976"] = {name = "Gold Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 25.72, ["Ride"] = 20.08, ["Fly|Ride"] = 70.92, ["Neon"] = 3.92, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 131.24, ["Mega"] = 39.38, ["Mega|Fly"] = 84.71, ["Mega|Ride"] = 124.95, ["Mega|Fly|Ride"] = 196.12}},
    ["rbxassetid://8077189117"] = {name = "Puffin", prices = {["default"] = 106.3, ["Fly"] = 264.85, ["Ride"] = 169.36, ["Fly|Ride"] = 217.88, ["Neon"] = 1270.13, ["Neon|Ride"] = 846.86, ["Neon|Fly|Ride"] = 762.57, ["Mega"] = 8468.46, ["Mega|Ride"] = 2820, ["Mega|Fly|Ride"] = 2301.99}},
    ["rbxassetid://8663441120"] = {name = "Lunar Tiger", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 14.89, ["Fly|Ride"] = 32.81, ["Neon"] = 3.49, ["Neon|Fly"] = 36.01, ["Neon|Ride"] = 15.46, ["Neon|Fly|Ride"] = 58.8, ["Mega"] = 26.22, ["Mega|Fly"] = 141.87, ["Mega|Ride"] = 47.4, ["Mega|Fly|Ride"] = 118.13}},
    ["rbxassetid://17174216294"] = {name = "Skunk", prices = {["default"] = 7.88, ["Ride"] = 45.63, ["Neon"] = 68.29, ["Neon|Ride"] = 141.83, ["Mega"] = 275.72, ["Mega|Ride"] = 367.33, ["Mega|Fly|Ride"] = 1056.57}},
    ["rbxassetid://13981141292"] = {name = "Kiwi", prices = {["default"] = 27.22, ["Ride"] = 91.24, ["Neon"] = 170.63, ["Neon|Ride"] = 413.89, ["Mega"] = 921.63, ["Mega|Ride"] = 920.14, ["Mega|Fly|Ride"] = 826.88}},
    ["rbxassetid://3409443617"] = {name = "Meerkat", prices = {["default"] = 201.14, ["Ride"] = 262.5, ["Fly|Ride"] = 320.25, ["Neon"] = 932.49, ["Neon|Ride"] = 699.57, ["Neon|Fly|Ride"] = 930.48, ["Mega|Fly|Ride"] = 3885.97}},
    ["rbxassetid://99042906016947"] = {name = "Seafoam Butterfly", prices = {["default"] = 15.26, ["Neon"] = 68.25, ["Mega"] = 287.44, ["Mega|Ride"] = 341.25, ["Mega|Fly|Ride"] = 1264.98}},
    ["rbxassetid://15504847683"] = {name = "Gingerbread Hare", prices = {["default"] = 7.51, ["Fly"] = 47.25, ["Ride"] = 49.87, ["Fly|Ride"] = 240.28, ["Neon"] = 122.79, ["Neon|Ride"] = 423.45, ["Neon|Fly|Ride"] = 282.65, ["Mega"] = 659.5, ["Mega|Ride"] = 471.85, ["Mega|Fly|Ride"] = 431.82}},
    ["rbxassetid://15302316802"] = {name = "Peppermint Penguin", prices = {["default"] = 1009.61, ["Fly"] = 1439.82, ["Ride"] = 1036.87, ["Fly|Ride"] = 1061.82, ["Neon|Ride"] = 3675, ["Neon|Fly|Ride"] = 3213, ["Mega|Fly|Ride"] = 9187.5}},
    ["rbxassetid://10318106124"] = {name = "Scarlet Butterfly", prices = {["default"] = 7.88, ["Fly"] = 21, ["Ride"] = 21, ["Fly|Ride"] = 68.42, ["Neon"] = 27.44, ["Neon|Fly"] = 61.58, ["Neon|Ride"] = 46.59, ["Neon|Fly|Ride"] = 105.84, ["Mega"] = 264.48, ["Mega|Ride"] = 182.44, ["Mega|Fly|Ride"] = 435.1}},
    ["rbxassetid://14145989411"] = {name = "Toy Poodle", prices = {["default"] = 3.76, ["Fly"] = 13971.25, ["Ride"] = 45.94, ["Neon"] = 28.88, ["Neon|Ride"] = 144.38, ["Mega"] = 345.19, ["Mega|Fly"] = 525, ["Mega|Ride"] = 165.15, ["Mega|Fly|Ride"] = 464.98}},
    ["rbxassetid://82833859118891"] = {name = "Snowy Mammoth", prices = {["default"] = 2.1, ["Ride"] = 21, ["Fly|Ride"] = 56.39, ["Neon"] = 10.5, ["Neon|Ride"] = 38.12, ["Neon|Fly|Ride"] = 211.74, ["Mega"] = 91.88, ["Mega|Ride"] = 119.06, ["Mega|Fly|Ride"] = 197.97}},
    ["rbxassetid://12917346501"] = {name = "Happy Duckling", prices = {["default"] = 13.13, ["Fly"] = 71.11, ["Ride"] = 32.82, ["Fly|Ride"] = 93.75, ["Neon"] = 65.62, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 69.87, ["Neon|Fly|Ride"] = 170.62, ["Mega"] = 456.06, ["Mega|Ride"] = 369.77, ["Mega|Fly|Ride"] = 444.61}},
    ["rbxassetid://7064993901"] = {name = "2021 Uplift Butterfly", prices = {["default"] = 2.63, ["Fly"] = 28.39, ["Ride"] = 16.94, ["Fly|Ride"] = 39.46, ["Neon"] = 24.94, ["Neon|Ride"] = 42.36, ["Neon|Fly|Ride"] = 72.12, ["Mega"] = 220.19, ["Mega|Fly"] = 152.79, ["Mega|Ride"] = 118.01, ["Mega|Fly|Ride"] = 179.61}},
    ["rbxassetid://10926054144"] = {name = "Slug", prices = {["default"] = 2.1, ["Ride"] = 27.71, ["Neon|Fly"] = 13125, ["Neon|Ride"] = 42, ["Mega"] = 93.19, ["Mega|Ride"] = 111.78, ["Mega|Fly|Ride"] = 303.29}},
    ["rbxassetid://11571113906"] = {name = "Glacier Moth", prices = {["default"] = 118.13, ["Ride"] = 183.38, ["Fly|Ride"] = 304.5, ["Neon"] = 846.86, ["Neon|Fly"] = 760.45, ["Neon|Ride"] = 912.11, ["Neon|Fly|Ride"] = 787.5, ["Mega|Fly|Ride"] = 3302.72}},
    ["rbxassetid://73641371341710"] = {name = "Ice Cube", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 15.89, ["Neon"] = 3.94, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 157.49, ["Mega"] = 64.31, ["Mega|Ride"] = 91.27, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://13077767764"] = {name = "Eel", prices = {["default"] = 5.24, ["Fly"] = 42.36, ["Ride"] = 39.38, ["Neon"] = 21.31, ["Neon|Ride"] = 282.65, ["Mega"] = 103.72, ["Mega|Ride"] = 247.72}},
    ["rbxassetid://134995672989153"] = {name = "Hammerhead Shark", prices = {["default"] = 4.87, ["Neon"] = 19.06, ["Neon|Ride"] = 39.38, ["Mega"] = 99.75, ["Mega|Ride"] = 134.46, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://15555939727"] = {name = "Snow Monkey", prices = {["default"] = 103.58, ["Fly"] = 210, ["Ride"] = 131.27, ["Fly|Ride"] = 271.69, ["Neon"] = 608.94, ["Neon|Ride"] = 1002.09, ["Neon|Fly|Ride"] = 627.83, ["Mega"] = 2117.13, ["Mega|Ride"] = 1672.55, ["Mega|Fly|Ride"] = 1509.38}},
    ["rbxassetid://11758575992"] = {name = "Water Rabbit", prices = {["default"] = 39.37, ["Ride"] = 49.88, ["Fly|Ride"] = 529.24, ["Neon"] = 147.11, ["Neon|Ride"] = 228.03, ["Neon|Fly|Ride"] = 367.5, ["Mega"] = 577.5, ["Mega|Ride"] = 676.43, ["Mega|Fly|Ride"] = 777}},
    ["rbxassetid://90987982535884"] = {name = "Great Pyrenees", prices = {["default"] = 20.97, ["Ride"] = 45.63, ["Neon"] = 65.62, ["Neon|Ride"] = 120.75, ["Neon|Fly|Ride"] = 247.72, ["Mega"] = 299.25, ["Mega|Ride"] = 328.12, ["Mega|Fly|Ride"] = 471.19}},
    ["rbxassetid://84560154336174"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Neon"] = 4.57, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 30.87, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 26.25, ["Mega|Ride"] = 70.38, ["Mega|Fly|Ride"] = 272.62}},
    ["rbxassetid://4506847061"] = {name = "Reindeer", prices = {["default"] = 32.8, ["Fly"] = 57.75, ["Ride"] = 91.88, ["Fly|Ride"] = 131.23, ["Neon"] = 220.49, ["Neon|Fly"] = 250.42, ["Neon|Ride"] = 262.48, ["Neon|Fly|Ride"] = 282.65, ["Mega|Fly|Ride"] = 784.88}},
    ["rbxassetid://98687388677942"] = {name = "Moonpine", prices = {["default"] = 2.1, ["Fly"] = 19.06, ["Ride"] = 21.19, ["Neon"] = 6.56, ["Neon|Fly|Ride"] = 588, ["Mega"] = 35.96, ["Mega|Ride"] = 131.28}},
    ["rbxassetid://11109032702"] = {name = "Green Amazon", prices = {["default"] = 17.07, ["Fly"] = 53.61, ["Ride"] = 30.49, ["Fly|Ride"] = 84.15, ["Neon"] = 83.63, ["Neon|Ride"] = 41.55, ["Neon|Fly|Ride"] = 99.52, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://3743730108"] = {name = "Black Panther", prices = {["default"] = 60.24, ["Ride"] = 79.41, ["Fly|Ride"] = 105.86, ["Neon"] = 286.85, ["Neon|Ride"] = 304.48, ["Neon|Fly|Ride"] = 592.87, ["Mega"] = 1587.85, ["Mega|Ride"] = 1806.97, ["Mega|Fly|Ride"] = 1539.16}},
    ["rbxassetid://3181727398"] = {name = "Chocolate Labrador", prices = {["default"] = 2.1, ["Fly"] = 41.21, ["Ride"] = 15.15, ["Fly|Ride"] = 54, ["Neon"] = 2.1, ["Neon|Fly"] = 22.91, ["Neon|Ride"] = 19.05, ["Neon|Fly|Ride"] = 57.16, ["Mega"] = 19.69, ["Mega|Fly"] = 99.52, ["Mega|Ride"] = 41.29, ["Mega|Fly|Ride"] = 91.81}},
    ["rbxassetid://134636987874448"] = {name = "Nebula Snake", prices = {["default"] = 3.56, ["Ride"] = 39.38, ["Fly|Ride"] = 495.92, ["Neon"] = 13.11, ["Neon|Ride"] = 57.18, ["Neon|Fly|Ride"] = 141.87, ["Mega"] = 204.84, ["Mega|Ride"] = 211.74, ["Mega|Fly|Ride"] = 293.98}},
    ["rbxassetid://13104122150"] = {name = "Hippo", prices = {["default"] = 70.94, ["Ride"] = 61.4, ["Fly|Ride"] = 99.73, ["Neon"] = 95.9, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 282.65, ["Mega"] = 459.32, ["Mega|Ride"] = 609.81, ["Mega|Fly|Ride"] = 605.41}},
    ["rbxassetid://103821295208934"] = {name = "Black Rhino", prices = {["default"] = 2.1, ["Ride"] = 21, ["Fly|Ride"] = 211.7, ["Neon"] = 2.1, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 77.84, ["Mega"] = 15.42, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 282.65}},
    ["rbxassetid://14782580070"] = {name = "Undead Elk", prices = {["default"] = 2.1, ["Fly"] = 210, ["Ride"] = 19.67, ["Fly|Ride"] = 124.69, ["Neon"] = 71.99, ["Neon|Ride"] = 108.94, ["Neon|Fly|Ride"] = 420, ["Mega"] = 246.39, ["Mega|Fly"] = 787.5, ["Mega|Ride"] = 304.42, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://8566683782"] = {name = "Giant Blue Scarab", prices = {["default"] = 12.55, ["Ride"] = 32.58, ["Fly|Ride"] = 107.63, ["Neon|Ride"] = 303878.59, ["Neon|Fly|Ride"] = 288.75, ["Mega|Ride"] = 355.69, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://14850232913"] = {name = "Cute-A-Cabra", prices = {["default"] = 3.94, ["Ride"] = 42.36, ["Fly|Ride"] = 61.58, ["Neon"] = 19.66, ["Neon|Ride"] = 77.44, ["Mega"] = 211.08, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 278.02}},
    ["rbxassetid://15508248825"] = {name = "Eggnog Dog", prices = {["default"] = 7.86, ["Fly"] = 2116.87, ["Ride"] = 19.06, ["Fly|Ride"] = 236.04, ["Neon"] = 57.75, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 282.6, ["Mega"] = 312.3, ["Mega|Ride"] = 450.36, ["Mega|Fly|Ride"] = 529.13}},
    ["rbxassetid://17822797244"] = {name = "Orange Betta Fish", prices = {["default"] = 2.1, ["Ride"] = 70.7, ["Fly|Ride"] = 141.84, ["Neon"] = 6.36, ["Neon|Fly|Ride"] = 91.23, ["Mega"] = 67.29, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 175.38}},
    ["rbxassetid://9922274393"] = {name = "Retired Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://103431939950304"] = {name = "Pink Dog", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 42.33, ["Neon|Fly|Ride"] = 282.65, ["Mega"] = 28.6, ["Mega|Ride"] = 168.76, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://15227882502"] = {name = "Christmas Future Egg", prices = {["default"] = 15.73}},
    ["rbxassetid://12597276740"] = {name = "Red Sand Dollar", prices = {["default"] = 43.32, ["Fly"] = 102.38, ["Ride"] = 97.37, ["Fly|Ride"] = 118.13, ["Neon"] = 222.29, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 532.45, ["Mega|Ride"] = 777, ["Mega|Fly|Ride"] = 762.17}},
    ["rbxassetid://136447612467002"] = {name = "Glyptodon Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 19.06, ["Mega"] = 15.74, ["Mega|Ride"] = 116.82}},
    ["rbxassetid://101033810950061"] = {name = "Sea Slug", prices = {["default"] = 519.75, ["Fly"] = 751.5, ["Ride"] = 586.92, ["Fly|Ride"] = 738.8, ["Neon"] = 4233.72, ["Neon|Ride"] = 2953.38, ["Neon|Fly|Ride"] = 3105.82, ["Mega"] = 16936.91, ["Mega|Fly|Ride"] = 7862.97}},
    ["rbxassetid://14353536658"] = {name = "Birthday Butterfly 2023", prices = {["default"] = 5.24, ["Ride"] = 42.36, ["Fly|Ride"] = 78.35, ["Neon|Ride"] = 39.38, ["Mega"] = 84.71, ["Mega|Ride"] = 141.87, ["Mega|Fly|Ride"] = 562.42}},
    ["rbxassetid://9938967851"] = {name = "Tan Chow-Chow", prices = {["default"] = 2.1, ["Fly"] = 89.12, ["Ride"] = 16.95, ["Fly|Ride"] = 52.94, ["Neon"] = 17.12, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 84.71, ["Mega"] = 91.88, ["Mega|Ride"] = 107.19, ["Mega|Fly|Ride"] = 226.61}},
    ["rbxassetid://14448124117"] = {name = "Chipmunk", prices = {["default"] = 15.72, ["Ride"] = 39.38, ["Fly|Ride"] = 106.32, ["Neon"] = 59.07, ["Neon|Ride"] = 122, ["Neon|Fly|Ride"] = 295.32, ["Mega"] = 436.14, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 452.81}},
    ["rbxassetid://13104108894"] = {name = "Lammergeier", prices = {["default"] = 2.1, ["Fly"] = 53.38, ["Ride"] = 28.95, ["Fly|Ride"] = 131.25, ["Neon"] = 113.29, ["Mega"] = 294, ["Mega|Fly|Ride"] = 988.5}},
    ["rbxassetid://14446659851"] = {name = "Raccoon", prices = {["default"] = 10.5, ["Fly"] = 28.6, ["Ride"] = 99.22, ["Fly|Ride"] = 177.19, ["Neon"] = 78.73, ["Neon|Fly"] = 28088.81, ["Neon|Ride"] = 176.36, ["Neon|Fly|Ride"] = 551.25, ["Mega"] = 381.94, ["Mega|Ride"] = 372.63, ["Mega|Fly|Ride"] = 468.96}},
    ["rbxassetid://84477079324217"] = {name = "Peachick", prices = {["default"] = 4.27, ["Fly"] = 105, ["Ride"] = 22.09, ["Neon"] = 18.94, ["Neon|Fly"] = 282.65, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 141.87, ["Mega"] = 215.25, ["Mega|Ride"] = 261.19, ["Mega|Fly|Ride"] = 325}},
    ["rbxassetid://9718162456"] = {name = "Donkey", prices = {["default"] = 2.1, ["Fly"] = 24.94, ["Ride"] = 19.05, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 19.06, ["Neon|Fly|Ride"] = 60.1, ["Mega"] = 10.42, ["Mega|Fly"] = 66.41, ["Mega|Ride"] = 42.36}},
    ["rbxassetid://93800993117604"] = {name = "Love Bird", prices = {["default"] = 9.13, ["Fly"] = 70.92, ["Ride"] = 25.04, ["Fly|Ride"] = 124.69, ["Neon"] = 45.94, ["Neon|Fly"] = 380.8, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 84.71, ["Mega"] = 148.21, ["Mega|Ride"] = 328.13, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://13665143675"] = {name = "Lion Cub", prices = {["default"] = 317.63, ["Ride"] = 282.61, ["Fly|Ride"] = 423.39, ["Neon"] = 1480.5, ["Neon|Fly|Ride"] = 1162.39, ["Mega|Ride"] = 5823.71, ["Mega|Fly|Ride"] = 5078.97}},
    ["rbxassetid://13883284001"] = {name = "Ice Cream Hermit Crab", prices = {["default"] = 94.5, ["Ride"] = 163.01, ["Fly|Ride"] = 295.32, ["Neon"] = 480.64, ["Neon|Ride"] = 413.91, ["Neon|Fly|Ride"] = 777, ["Mega"] = 1824.19, ["Mega|Ride"] = 2011.27, ["Mega|Fly|Ride"] = 1928.7}},
    ["rbxassetid://8938701212"] = {name = "Woodpecker", prices = {["default"] = 2.1, ["Fly"] = 39.99, ["Ride"] = 15.8, ["Fly|Ride"] = 39.37, ["Neon"] = 6.57, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 99.52, ["Mega|Fly"] = 210.67, ["Mega|Ride"] = 141.87, ["Mega|Fly|Ride"] = 156.69}},
    ["rbxassetid://4800190034"] = {name = "Toucan", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 14.43, ["Fly|Ride"] = 40.4, ["Neon"] = 7.86, ["Neon|Fly"] = 37.02, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 61.04, ["Mega"] = 91.23, ["Mega|Ride"] = 90.56, ["Mega|Fly|Ride"] = 194.79}},
    ["rbxassetid://15886122789"] = {name = "Deathstalker Scorpion", prices = {["default"] = 2.1, ["Ride"] = 21, ["Fly|Ride"] = 98.44, ["Neon"] = 39.38, ["Mega"] = 141.87}},
    ["rbxassetid://12139402705"] = {name = "Sheeeeep", prices = {["default"] = 254.63, ["Ride"] = 275.63, ["Fly|Ride"] = 315, ["Neon"] = 1449.05, ["Neon|Ride"] = 1404.72, ["Neon|Fly|Ride"] = 1410.01, ["Mega|Fly|Ride"] = 3752.59}},
    ["rbxassetid://7126720389"] = {name = "Hydra", prices = {["default"] = 2.1, ["Fly"] = 22.14, ["Ride"] = 15.11, ["Fly|Ride"] = 32.48, ["Neon"] = 12.58, ["Neon|Fly"] = 152.78, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 75.17, ["Mega"] = 141.87, ["Mega|Ride"] = 143.01, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://17662289865"] = {name = "Punk Pony", prices = {["default"] = 3.81, ["Ride"] = 70.92, ["Fly|Ride"] = 211, ["Neon"] = 22.29, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 477.42, ["Mega"] = 108.94, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 409.58}},
    ["rbxassetid://84009422958505"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 144.38, ["Ride"] = 91.87, ["Neon"] = 4.02, ["Neon|Ride"] = 70.94, ["Mega"] = 37.07, ["Mega|Ride"] = 262.5}},
    ["rbxassetid://9473352533"] = {name = "Space Whale", prices = {["default"] = 13.11, ["Fly"] = 45.63, ["Ride"] = 21, ["Fly|Ride"] = 55.06, ["Neon"] = 111.57, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 341.25, ["Mega"] = 525, ["Mega|Ride"] = 501.38, ["Mega|Fly|Ride"] = 421.32}},
    ["rbxassetid://71528203783155"] = {name = "Pupcake", prices = {["default"] = 55.08, ["Ride"] = 72.19, ["Fly|Ride"] = 211.7, ["Neon"] = 175.93, ["Neon|Ride"] = 184.21, ["Neon|Fly|Ride"] = 372.75, ["Mega"] = 546, ["Mega|Ride"] = 498.74, ["Mega|Fly|Ride"] = 626.07}},
    ["rbxassetid://4440867010"] = {name = "Drake", prices = {["default"] = 24.94, ["Fly"] = 91.86, ["Ride"] = 48.7, ["Fly|Ride"] = 139.73, ["Neon"] = 91.88, ["Neon|Fly"] = 290.07, ["Neon|Ride"] = 139.74, ["Neon|Fly|Ride"] = 351.18, ["Mega"] = 565.29, ["Mega|Ride"] = 635.15, ["Mega|Fly|Ride"] = 719.25}},
    ["rbxassetid://9708962205"] = {name = "Parakeet", prices = {["default"] = 2.1, ["Fly"] = 17.05, ["Ride"] = 11.95, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 13.13, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 36.75, ["Mega"] = 14.36, ["Mega|Fly"] = 68.61, ["Mega|Ride"] = 34.13, ["Mega|Fly|Ride"] = 122.07}},
    ["rbxassetid://4883302468"] = {name = "Shrew", prices = {["default"] = 193.73, ["Fly"] = 226.52, ["Ride"] = 182.44, ["Fly|Ride"] = 244.02, ["Neon"] = 636.69, ["Neon|Ride"] = 728.44, ["Neon|Fly|Ride"] = 763.83, ["Mega|Fly|Ride"] = 3521.83}},
    ["rbxassetid://11507151679"] = {name = "Irish Elk", prices = {["default"] = 10.5, ["Fly"] = 210, ["Ride"] = 28.6, ["Fly|Ride"] = 72.19, ["Neon"] = 78.68, ["Neon|Ride"] = 101.74, ["Mega|Ride"] = 402.26, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://17163957321"] = {name = "Blue Jay", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Fly|Ride"] = 59.07, ["Neon"] = 3.91, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 141.87, ["Mega"] = 53.82, ["Mega|Fly"] = 111.57, ["Mega|Ride"] = 117.51, ["Mega|Fly|Ride"] = 149.63}},
    ["rbxassetid://8705079225"] = {name = "Abyssinian Cat", prices = {["default"] = 2.1, ["Ride"] = 16.01, ["Neon"] = 2.1, ["Neon|Ride"] = 22.82, ["Neon|Fly|Ride"] = 63.57, ["Mega"] = 17.07, ["Mega|Fly"] = 119.64, ["Mega|Ride"] = 53.82, ["Mega|Fly|Ride"] = 124.69}},
    ["rbxassetid://17059483392"] = {name = "Velociraptor", prices = {["default"] = 2.1, ["Ride"] = 20.9, ["Fly|Ride"] = 84.69, ["Neon"] = 5.25, ["Neon|Ride"] = 42.36, ["Neon|Fly|Ride"] = 152.79, ["Mega"] = 170.63, ["Mega|Ride"] = 133.94, ["Mega|Fly|Ride"] = 160.12}},
    ["rbxassetid://16548686870"] = {name = "Hamster", prices = {["default"] = 9.96, ["Fly"] = 45.56, ["Ride"] = 23.29, ["Fly|Ride"] = 62.3, ["Neon"] = 47.41, ["Neon|Ride"] = 41.29, ["Neon|Fly|Ride"] = 105, ["Mega"] = 327.08, ["Mega|Ride"] = 295.32, ["Mega|Fly|Ride"] = 322.88}},
    ["rbxassetid://13883285383"] = {name = "Castle Hermit Crab", prices = {["default"] = 11.81, ["Neon"] = 27.57, ["Neon|Ride"] = 57.16, ["Mega"] = 169.39, ["Mega|Ride"] = 254.06, ["Mega|Fly|Ride"] = 265.54}},
    ["rbxassetid://82240382561696"] = {name = "Cocoadile", prices = {["default"] = 2.1, ["Neon"] = 3.94, ["Neon|Ride"] = 145.69, ["Mega"] = 18.31, ["Mega|Fly"] = 102.38, ["Mega|Ride"] = 73.42, ["Mega|Fly|Ride"] = 202.79}},
    ["rbxassetid://74702714943302"] = {name = "Grave Owl", prices = {["default"] = 7.87, ["Ride"] = 20.29, ["Fly|Ride"] = 91.86, ["Neon"] = 22.83, ["Neon|Fly"] = 196.88, ["Neon|Ride"] = 49.87, ["Neon|Fly|Ride"] = 117.26, ["Mega"] = 106.32, ["Mega|Ride"] = 168, ["Mega|Fly|Ride"] = 439.32}},
    ["rbxassetid://97556530589327"] = {name = "Bison", prices = {["default"] = 2.1, ["Fly"] = 45.63, ["Ride"] = 210, ["Neon"] = 6.34, ["Neon|Ride"] = 31.5, ["Mega"] = 23.62, ["Mega|Ride"] = 69.93, ["Mega|Fly|Ride"] = 608.94}},
    ["rbxassetid://11694855214"] = {name = "Shetland Pony Dark Brown", prices = {["default"] = 2.1, ["Fly"] = 23.3, ["Ride"] = 18.38, ["Fly|Ride"] = 131.25, ["Neon"] = 3.91, ["Neon|Ride"] = 22.82, ["Neon|Fly|Ride"] = 60.35, ["Mega"] = 49.76, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 193.6}},
    ["rbxassetid://14398823196"] = {name = "Alpaca", prices = {["default"] = 1442.42, ["Ride"] = 1470, ["Fly|Ride"] = 1575, ["Neon|Ride"] = 6916.62, ["Neon|Fly|Ride"] = 5512.5, ["Mega|Fly|Ride"] = 16797.18}},
    ["rbxassetid://5721843716"] = {name = "Pterodactyl", prices = {["default"] = 2.1, ["Fly"] = 15.83, ["Ride"] = 15.89, ["Fly|Ride"] = 42, ["Neon"] = 16.93, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 24.94, ["Neon|Fly|Ride"] = 100.34, ["Mega"] = 141.87, ["Mega|Fly|Ride"] = 233.96}},
    ["rbxassetid://82057257613990"] = {name = "Unicorn Ducky", prices = {["default"] = 2.1, ["Ride"] = 62.08, ["Fly|Ride"] = 114.03, ["Neon"] = 10.92, ["Neon|Fly"] = 42.36, ["Mega"] = 57.18, ["Mega|Ride"] = 128.63, ["Mega|Fly|Ride"] = 299.25}},
    ["rbxassetid://4708551366"] = {name = "Frog", prices = {["default"] = 5.25, ["Fly"] = 26.88, ["Ride"] = 21, ["Fly|Ride"] = 52.47, ["Neon"] = 62.46, ["Neon|Ride"] = 57.17, ["Neon|Fly|Ride"] = 99.52, ["Mega|Ride"] = 477.42, ["Mega|Fly|Ride"] = 470.9}},
    ["rbxassetid://4800189682"] = {name = "Starfish", prices = {["default"] = 2.1, ["Fly"] = 21.19, ["Ride"] = 14.31, ["Fly|Ride"] = 36.75, ["Neon"] = 3.93, ["Neon|Fly"] = 36.01, ["Neon|Ride"] = 23.3, ["Neon|Fly|Ride"] = 52.49, ["Mega"] = 61.41, ["Mega|Ride"] = 77.44, ["Mega|Fly|Ride"] = 164.06}},
    ["rbxassetid://16736753854"] = {name = "Candy Cane Snail", prices = {["default"] = 94.77, ["Ride"] = 105, ["Neon"] = 425.25, ["Neon|Ride"] = 399, ["Mega"] = 1412.13, ["Mega|Ride"] = 1693.71, ["Mega|Fly|Ride"] = 1352.95}},
    ["rbxassetid://10393730410"] = {name = "Orca", prices = {["default"] = 2.1, ["Fly"] = 94.5, ["Ride"] = 17.07, ["Fly|Ride"] = 127.02, ["Neon"] = 6.56, ["Neon|Ride"] = 59.07, ["Mega"] = 67.41, ["Mega|Ride"] = 99.52, ["Mega|Fly|Ride"] = 354.38}},
    ["rbxassetid://111642509798043"] = {name = "Toxic Kaijunior", prices = {["default"] = 2.47, ["Fly"] = 72.7, ["Ride"] = 38.12, ["Fly|Ride"] = 114.58, ["Neon"] = 15.75, ["Neon|Ride"] = 42.36, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 76.13, ["Mega|Ride"] = 127.03, ["Mega|Fly|Ride"] = 423.49}},
    ["rbxassetid://14146181621"] = {name = "Tawny Frogmouth", prices = {["default"] = 2.1, ["Ride"] = 84.47, ["Fly|Ride"] = 39.35, ["Neon"] = 17.07, ["Neon|Fly"] = 61.58, ["Neon|Ride"] = 84.71, ["Neon|Fly|Ride"] = 104.81, ["Mega"] = 137.17, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 181.13}},
    ["rbxassetid://9474010501"] = {name = "Ribbon Seal", prices = {["default"] = 2.1, ["Ride"] = 17.12, ["Fly|Ride"] = 43.32, ["Neon"] = 3.94, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 31.48, ["Mega|Fly"] = 408.18, ["Mega|Ride"] = 56.85, ["Mega|Fly|Ride"] = 154.88}},
    ["rbxassetid://6776872152"] = {name = "Red Squirrel", prices = {["default"] = 13.13, ["Fly"] = 42.34, ["Ride"] = 18.95, ["Fly|Ride"] = 39.38, ["Neon"] = 282.19, ["Neon|Fly"] = 141.87, ["Neon|Ride"] = 76.41, ["Neon|Fly|Ride"] = 93.19, ["Mega|Ride"] = 405.9, ["Mega|Fly|Ride"] = 405.57}},
    ["rbxassetid://84140820920420"] = {name = "Siamese Cat", prices = {["default"] = 1072.32, ["Ride"] = 1151.07, ["Fly|Ride"] = 1312.48, ["Neon"] = 2824.5, ["Neon|Ride"] = 2560.69, ["Neon|Fly|Ride"] = 3215.63, ["Mega"] = 7766.95, ["Mega|Ride"] = 7904.26, ["Mega|Fly|Ride"] = 5840.63}},
    ["rbxassetid://3181727773"] = {name = "Bunny", prices = {["default"] = 2.1, ["Ride"] = 14.3, ["Fly|Ride"] = 36.75, ["Neon"] = 3.93, ["Neon|Fly"] = 28.6, ["Neon|Ride"] = 19.06, ["Neon|Fly|Ride"] = 70.14, ["Mega"] = 47.25, ["Mega|Ride"] = 62.43, ["Mega|Fly|Ride"] = 275.23}},
    ["rbxassetid://17120012859"] = {name = "Praying Mantis", prices = {["default"] = 16.02, ["Fly"] = 141.84, ["Ride"] = 46.58, ["Neon"] = 57.18, ["Neon|Ride"] = 288.75, ["Neon|Fly|Ride"] = 423.45, ["Mega"] = 466.85, ["Mega|Ride"] = 357, ["Mega|Fly|Ride"] = 706.07}},
    ["rbxassetid://4440866528"] = {name = "Turkey", prices = {["default"] = 39.38, ["Fly"] = 95.29, ["Ride"] = 77.37, ["Fly|Ride"] = 131.25, ["Neon"] = 367.29, ["Neon|Fly"] = 565.29, ["Neon|Ride"] = 367.33, ["Neon|Fly|Ride"] = 468.57, ["Mega"] = 2117.13, ["Mega|Fly|Ride"] = 1575}},
    ["rbxassetid://9287841987"] = {name = "Black Springer Spaniel", prices = {["default"] = 49.83, ["Fly"] = 99.47, ["Ride"] = 64.32, ["Fly|Ride"] = 198.72, ["Neon"] = 189.3, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 563.16, ["Mega"] = 836.85, ["Mega|Ride"] = 846.86, ["Mega|Fly|Ride"] = 608.83}},
    ["rbxassetid://87613898139280"] = {name = "Ranger Beaver", prices = {["default"] = 10.49, ["Ride"] = 152.81, ["Fly|Ride"] = 68.77, ["Neon"] = 52.5, ["Neon|Ride"] = 75, ["Neon|Fly|Ride"] = 141.87, ["Mega"] = 262.5, ["Mega|Ride"] = 422.38, ["Mega|Fly|Ride"] = 367.45}},
    ["rbxassetid://88389663444803"] = {name = "Mirai Moth", prices = {["default"] = 44.47, ["Ride"] = 643.1, ["Neon"] = 99.48, ["Neon|Ride"] = 141.83, ["Neon|Fly|Ride"] = 423.45, ["Mega"] = 282.65, ["Mega|Ride"] = 312.66, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://128469688002747"] = {name = "Moonlight Moth", prices = {["default"] = 28.88, ["Neon"] = 262.5, ["Neon|Ride"] = 223.13, ["Neon|Fly|Ride"] = 319.25, ["Mega"] = 775.61, ["Mega|Ride"] = 565.29, ["Mega|Fly|Ride"] = 651}},
    ["rbxassetid://13936753561"] = {name = "Dylan", prices = {["default"] = 9.18}},
    ["rbxassetid://10606175827"] = {name = "Koi Carp", prices = {["default"] = 5.25, ["Ride"] = 19.69, ["Neon"] = 32.7, ["Neon|Ride"] = 84.71, ["Neon|Fly|Ride"] = 273.08, ["Mega"] = 141.87, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://84529929751558"] = {name = "Old King Coal", prices = {["default"] = 2.1, ["Ride"] = 25.41, ["Neon"] = 30.84, ["Mega"] = 158.8}},
    ["rbxassetid://11706110842"] = {name = "Snowball Pet", prices = {["default"] = 28.88, ["Fly"] = 68.42, ["Ride"] = 33.88, ["Fly|Ride"] = 82.69, ["Neon"] = 139.36, ["Neon|Ride"] = 99.52, ["Neon|Fly|Ride"] = 240.3, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 498.71}},
    ["rbxassetid://6404812664"] = {name = "Ladybug", prices = {["default"] = 3.42, ["Fly"] = 19.67, ["Ride"] = 15.89, ["Fly|Ride"] = 36.75, ["Neon"] = 13.54, ["Neon|Fly"] = 31.65, ["Neon|Ride"] = 30.95, ["Neon|Fly|Ride"] = 112.89, ["Mega"] = 367.5, ["Mega|Fly"] = 228.03, ["Mega|Ride"] = 169.41, ["Mega|Fly|Ride"] = 282.84}},
    ["rbxassetid://95046891836017"] = {name = "Clover Cow", prices = {["default"] = 3.91, ["Ride"] = 22.3, ["Fly|Ride"] = 61.37, ["Neon"] = 19.65, ["Neon|Fly"] = 127.03, ["Neon|Ride"] = 49.76, ["Neon|Fly|Ride"] = 141.87, ["Mega"] = 111.57, ["Mega|Ride"] = 148.65, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://123759251940984"] = {name = "Oakee Knight", prices = {["default"] = 2.1, ["Neon"] = 3.93, ["Neon|Ride"] = 57.18, ["Mega"] = 30.72}},
    ["rbxassetid://9287842106"] = {name = "Brown Springer Spaniel", prices = {["default"] = 51.86, ["Ride"] = 70.92, ["Fly|Ride"] = 119.65, ["Neon"] = 148.19, ["Neon|Ride"] = 70.94, ["Neon|Fly|Ride"] = 275.63, ["Mega|Ride"] = 1058.57, ["Mega|Fly|Ride"] = 711.09}},
    ["rbxassetid://83890934284839"] = {name = "Zeopod", prices = {["default"] = 2.1, ["Fly"] = 121.01, ["Ride"] = 18.9, ["Fly|Ride"] = 84.48, ["Neon"] = 12.55, ["Neon|Fly"] = 145.69, ["Neon|Ride"] = 57.18, ["Mega"] = 67.76, ["Mega|Fly|Ride"] = 608.83}},
    ["rbxassetid://107096792267421"] = {name = "General Sheepdog", prices = {["default"] = 5.25, ["Ride"] = 276.94, ["Neon"] = 49.75, ["Neon|Ride"] = 269.07, ["Neon|Fly|Ride"] = 316.52, ["Mega"] = 267.23, ["Mega|Ride"] = 426.46, ["Mega|Fly|Ride"] = 385.33}},
    ["rbxassetid://5721844511"] = {name = "Woolly Mammoth", prices = {["default"] = 2.1, ["Ride"] = 15.58, ["Fly|Ride"] = 58.23, ["Neon"] = 17.12, ["Neon|Fly"] = 25.41, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 70.76, ["Mega"] = 105.88, ["Mega|Ride"] = 127.03, ["Mega|Fly|Ride"] = 203.44}},
    ["rbxassetid://8143039445"] = {name = "Summer Walrus", prices = {["default"] = 6.36, ["Fly"] = 52.5, ["Ride"] = 23.63, ["Neon"] = 32.82, ["Neon|Ride"] = 423.33, ["Neon|Fly|Ride"] = 228.03, ["Mega"] = 157.5, ["Mega|Ride"] = 304.42, ["Mega|Fly|Ride"] = 366.28}},
    ["rbxassetid://136696735147963"] = {name = "Chilling Spider", prices = {["default"] = 2.1, ["Ride"] = 42, ["Neon"] = 13.13, ["Neon|Ride"] = 76.41, ["Neon|Fly|Ride"] = 451.5, ["Mega"] = 119.17, ["Mega|Ride"] = 122}},
    ["rbxassetid://133768672320906"] = {name = "Catte", prices = {["default"] = 29.89, ["Ride"] = 52.5, ["Fly|Ride"] = 268.86, ["Neon"] = 170.57, ["Neon|Ride"] = 247.72, ["Mega"] = 628.69, ["Mega|Ride"] = 745.65, ["Mega|Fly|Ride"] = 684.9}},
    ["rbxassetid://12139319231"] = {name = "Feesh", prices = {["default"] = 27.39, ["Fly"] = 76.13, ["Ride"] = 113.27, ["Neon"] = 105.2, ["Neon|Ride"] = 141.87, ["Mega"] = 353.48, ["Mega|Ride"] = 472.5, ["Mega|Fly|Ride"] = 608.83}},
    ["rbxassetid://13685039170"] = {name = "Lobster", prices = {["default"] = 8.67, ["Ride"] = 99.5, ["Neon"] = 122.07, ["Neon|Ride"] = 184.21, ["Mega"] = 408.19, ["Mega|Ride"] = 632.78, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://87668315398037"] = {name = "Mecha R4BBIT", prices = {["default"] = 22.3, ["Ride"] = 104.79, ["Fly|Ride"] = 129.99, ["Neon"] = 97.13, ["Neon|Ride"] = 846.86, ["Mega"] = 634.12, ["Mega|Ride"] = 846.86, ["Mega|Fly|Ride"] = 685.79}},
    ["rbxassetid://120262676323297"] = {name = "Kelp Hunter", prices = {["default"] = 3.82, ["Ride"] = 127.42, ["Neon"] = 14.96, ["Mega"] = 525, ["Mega|Fly|Ride"] = 173.25}},
    ["rbxassetid://12403864254"] = {name = "Gorilla", prices = {["default"] = 2.1, ["Ride"] = 17.05, ["Fly|Ride"] = 42.36, ["Neon"] = 4.57, ["Neon|Ride"] = 31.47, ["Neon|Fly|Ride"] = 111.76, ["Mega"] = 40.68, ["Mega|Fly|Ride"] = 141.75}},
    ["rbxassetid://124908510040897"] = {name = "Mistletroll", prices = {["default"] = 2.63, ["Fly"] = 46.2, ["Ride"] = 19.06, ["Fly|Ride"] = 65.54, ["Neon"] = 6.55, ["Neon|Ride"] = 28.53, ["Neon|Fly|Ride"] = 304.42, ["Mega"] = 91.87, ["Mega|Ride"] = 96.34, ["Mega|Fly|Ride"] = 202.12}},
    ["rbxassetid://11189235896"] = {name = "Persian Cat", prices = {["default"] = 2.1, ["Fly"] = 19.06, ["Ride"] = 21.19, ["Fly|Ride"] = 52.41, ["Neon"] = 4.39, ["Neon|Ride"] = 25.1, ["Neon|Fly|Ride"] = 70.94, ["Mega"] = 36.75, ["Mega|Ride"] = 68.25, ["Mega|Fly|Ride"] = 136.49}},
    ["rbxassetid://14457148635"] = {name = "Magma Snail", prices = {["default"] = 2.1, ["Ride"] = 27.96, ["Fly|Ride"] = 118.13, ["Neon"] = 11.82, ["Neon|Ride"] = 43.32, ["Neon|Fly|Ride"] = 263.6, ["Mega"] = 118.13, ["Mega|Ride"] = 150.94, ["Mega|Fly|Ride"] = 296.44}},
    ["rbxassetid://11694853423"] = {name = "Shetland Pony White", prices = {["default"] = 2.59, ["Ride"] = 22.24, ["Fly|Ride"] = 57.75, ["Neon"] = 65.63, ["Neon|Fly"] = 84.71, ["Neon|Ride"] = 59.07, ["Mega"] = 456.06, ["Mega|Ride"] = 282.24, ["Mega|Fly|Ride"] = 932.59}},
    ["rbxassetid://4621220568"] = {name = "Rat", prices = {["default"] = 136.9, ["Ride"] = 19.05, ["Fly|Ride"] = 99.28, ["Neon"] = 70.92, ["Neon|Fly"] = 52.42, ["Neon|Ride"] = 44.91, ["Neon|Fly|Ride"] = 82.77, ["Mega|Fly"] = 325, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 304.42}},
    ["rbxassetid://8938702150"] = {name = "Pine Marten", prices = {["default"] = 2.1, ["Fly"] = 33.71, ["Ride"] = 20.11, ["Fly|Ride"] = 60.35, ["Neon"] = 18.38, ["Neon|Ride"] = 31.77, ["Neon|Fly|Ride"] = 159.63, ["Mega"] = 131.25, ["Mega|Ride"] = 186.33, ["Mega|Fly|Ride"] = 417.3}},
    ["rbxassetid://120359009390464"] = {name = "Turtle Doves", prices = {["default"] = 5.25, ["Ride"] = 55.84, ["Neon"] = 20.12, ["Neon|Fly"] = 408.19, ["Neon|Ride"] = 68.5, ["Neon|Fly|Ride"] = 211.74, ["Mega"] = 97.4, ["Mega|Fly"] = 336.63, ["Mega|Ride"] = 124.92, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://71032455578324"] = {name = "Chihuahua", prices = {["default"] = 5.71, ["Ride"] = 78.73, ["Fly|Ride"] = 156.65, ["Neon"] = 59.07, ["Neon|Ride"] = 148.23, ["Neon|Fly|Ride"] = 369.48, ["Mega"] = 262.5, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://11505487641"] = {name = "Ram", prices = {["default"] = 49.88, ["Fly"] = 105.86, ["Ride"] = 98.44, ["Fly|Ride"] = 131.25, ["Neon"] = 226.52, ["Neon|Ride"] = 231, ["Neon|Fly|Ride"] = 316.52, ["Mega"] = 2540.55, ["Mega|Ride"] = 905.63, ["Mega|Fly|Ride"] = 878.06}},
    ["rbxassetid://117821626163847"] = {name = "Chanekeh", prices = {["default"] = 2.1, ["Ride"] = 32.82, ["Fly|Ride"] = 105.86, ["Neon"] = 2.1, ["Neon|Ride"] = 31.5, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 21, ["Mega|Fly"] = 80.47, ["Mega|Ride"] = 45.4, ["Mega|Fly|Ride"] = 139.13}},
    ["rbxassetid://14266737982"] = {name = "Cassowary", prices = {["default"] = 17.82, ["Neon"] = 70.46, ["Mega"] = 640.5, ["Mega|Fly|Ride"] = 1270.28}},
    ["rbxassetid://13693650831"] = {name = "Leopard Shark", prices = {["default"] = 54, ["Ride"] = 93.19, ["Fly|Ride"] = 281.86, ["Neon"] = 181, ["Neon|Fly"] = 1479.19, ["Neon|Ride"] = 271.69, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 1187.72, ["Mega|Ride"] = 952.71, ["Mega|Fly|Ride"] = 1075.51}},
    ["rbxassetid://100909868233186"] = {name = "Kappakid", prices = {["default"] = 4.19, ["Fly"] = 190.32, ["Ride"] = 27.53, ["Fly|Ride"] = 141.84, ["Neon"] = 73.85, ["Neon|Ride"] = 114.02, ["Neon|Fly|Ride"] = 315.47, ["Mega"] = 180.08, ["Mega|Ride"] = 249.38, ["Mega|Fly|Ride"] = 243.48}},
    ["rbxassetid://127061844219486"] = {name = "Patchy Bear", prices = {["default"] = 2.1, ["Fly"] = 20.12, ["Ride"] = 16.95, ["Neon"] = 3.66, ["Neon|Ride"] = 24.34, ["Neon|Fly|Ride"] = 141.87, ["Mega"] = 21, ["Mega|Ride"] = 59.06, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://6998402749"] = {name = "Merhorse", prices = {["default"] = 2.1, ["Fly"] = 45.63, ["Ride"] = 18.06, ["Fly|Ride"] = 42, ["Neon"] = 10.01, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 73.5, ["Mega"] = 189.52, ["Mega|Fly"] = 188.44, ["Mega|Ride"] = 141.87, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://3181727196"] = {name = "Beaver", prices = {["default"] = 2.1, ["Fly"] = 21.19, ["Ride"] = 14.32, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 91.23, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 49.14, ["Mega"] = 23.3, ["Mega|Ride"] = 48.57}},
    ["rbxassetid://10377935981"] = {name = "Badger", prices = {["default"] = 2.1, ["Fly"] = 64.32, ["Ride"] = 22.83, ["Fly|Ride"] = 93.19, ["Neon"] = 3.51, ["Neon|Ride"] = 18.25, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 42.36, ["Mega|Fly"] = 168, ["Mega|Ride"] = 52.45, ["Mega|Fly|Ride"] = 135.19}},
    ["rbxassetid://118143096743818"] = {name = "Granny Wolf", prices = {["default"] = 2.1, ["Ride"] = 42.36, ["Neon"] = 2.1, ["Neon|Ride"] = 148.65, ["Mega"] = 15.73, ["Mega|Fly|Ride"] = 169.99}},
    ["rbxassetid://18819382634"] = {name = "Singularity Beetle", prices = {["default"] = 8.49, ["Ride"] = 157.5, ["Neon"] = 26.25, ["Neon|Ride"] = 42.36, ["Neon|Fly|Ride"] = 635.15, ["Mega"] = 153.57, ["Mega|Ride"] = 99.52, ["Mega|Fly|Ride"] = 823.6}},
    ["rbxassetid://13664716167"] = {name = "Ostrich", prices = {["default"] = 10.49, ["Fly"] = 39.38, ["Ride"] = 69.87, ["Fly|Ride"] = 211.7, ["Neon"] = 68.43, ["Neon|Ride"] = 70.88, ["Neon|Fly|Ride"] = 288.74, ["Mega"] = 346.5, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 728.44}},
    ["rbxassetid://3710822879"] = {name = "Penguin", prices = {["default"] = 9.14, ["Fly"] = 19.62, ["Ride"] = 19.69, ["Fly|Ride"] = 38.07, ["Neon"] = 43.29, ["Neon|Fly"] = 105.88, ["Neon|Ride"] = 38.94, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 535.87, ["Mega|Fly"] = 380.82, ["Mega|Ride"] = 456.06, ["Mega|Fly|Ride"] = 359.93}},
    ["rbxassetid://12778628745"] = {name = "Chef Gorilla", prices = {["default"] = 88.97, ["Ride"] = 159.95, ["Fly|Ride"] = 282.51, ["Neon"] = 380.85, ["Neon|Ride"] = 515.52, ["Mega"] = 1909.69, ["Mega|Ride"] = 2011.27, ["Mega|Fly|Ride"] = 1792.16}},
    ["rbxassetid://138841259551372"] = {name = "Vermilion Butterfly", prices = {["Ride"] = 131.25, ["Fly|Ride"] = 149.39, ["Neon"] = 393.75, ["Neon|Ride"] = 152.79, ["Mega"] = 456.1, ["Mega|Fly"] = 649.98, ["Mega|Ride"] = 564.38}},
    ["rbxassetid://3181727125"] = {name = "Snow Puma", prices = {["default"] = 2.1, ["Fly"] = 16.72, ["Ride"] = 12.64, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 20.99, ["Neon|Ride"] = 16.89, ["Neon|Fly|Ride"] = 53.82, ["Mega"] = 21.68, ["Mega|Ride"] = 94.5, ["Mega|Fly|Ride"] = 515.17}},
    ["rbxassetid://3181728160"] = {name = "Shiba Inu", prices = {["default"] = 2.1, ["Fly"] = 21.18, ["Ride"] = 14.38, ["Fly|Ride"] = 40.69, ["Neon"] = 2.1, ["Neon|Fly"] = 24.36, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 33.89, ["Mega|Fly"] = 141.87, ["Mega|Ride"] = 39.37, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://3261465893"] = {name = "Blue Dog", prices = {["default"] = 409.89, ["Fly"] = 607.56, ["Ride"] = 421.04, ["Fly|Ride"] = 585.87, ["Neon|Fly|Ride"] = 2100, ["Mega|Fly|Ride"] = 6916.62}},
    ["rbxassetid://15504846154"] = {name = "Eggnog Hare", prices = {["default"] = 3.14, ["Ride"] = 28.6, ["Fly|Ride"] = 262.5, ["Neon"] = 31.48, ["Neon|Ride"] = 105, ["Mega"] = 269.95, ["Mega|Ride"] = 380.82, ["Mega|Fly|Ride"] = 1270.28}},
    ["rbxassetid://4708551244"] = {name = "Dingo", prices = {["default"] = 2.1, ["Ride"] = 15.72, ["Fly|Ride"] = 28.87, ["Neon"] = 3.93, ["Neon|Fly"] = 127.03, ["Neon|Ride"] = 15.94, ["Neon|Fly|Ride"] = 57.18, ["Mega"] = 62.47, ["Mega|Fly"] = 127.03, ["Mega|Ride"] = 74.82, ["Mega|Fly|Ride"] = 99.31}},
    ["rbxassetid://140434791311540"] = {name = "French Bulldog", prices = {["default"] = 61.69, ["Ride"] = 117.29, ["Fly|Ride"] = 528.94, ["Neon"] = 225.75, ["Neon|Ride"] = 339.93, ["Neon|Fly|Ride"] = 846.86, ["Mega"] = 824.35, ["Mega|Ride"] = 952.71, ["Mega|Fly|Ride"] = 1033.44}},
    ["rbxassetid://5067924710"] = {name = "Monkey", prices = {["default"] = 2.1, ["Fly"] = 16.95, ["Ride"] = 15.58, ["Fly|Ride"] = 44.56, ["Neon"] = 10.5, ["Neon|Fly"] = 70.88, ["Neon|Ride"] = 27.54, ["Neon|Fly|Ride"] = 91.87, ["Mega"] = 103.69, ["Mega|Ride"] = 149.19, ["Mega|Fly|Ride"] = 195.57}},
    ["rbxassetid://73677246948616"] = {name = "Black Tiger", prices = {["default"] = 2.1, ["Ride"] = 21.69, ["Fly|Ride"] = 153.57, ["Neon"] = 2.1, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 154.75, ["Mega"] = 13.13, ["Mega|Fly"] = 85.32, ["Mega|Ride"] = 53.82, ["Mega|Fly|Ride"] = 144.24}},
    ["rbxassetid://17662893972"] = {name = "Pretty Pony", prices = {["default"] = 50.67, ["Ride"] = 73.95, ["Fly|Ride"] = 197.94, ["Neon"] = 152.81, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 828.86, ["Mega|Ride"] = 627.38, ["Mega|Fly|Ride"] = 700.88}},
    ["rbxassetid://16722908853"] = {name = "Dotted Eggy", prices = {["default"] = 2.1, ["Ride"] = 48.7, ["Neon"] = 3.93, ["Neon|Ride"] = 141.89, ["Mega"] = 48.38, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://3409443896"] = {name = "Wild Boar", prices = {["default"] = 36.75, ["Fly"] = 105.86, ["Ride"] = 50.93, ["Fly|Ride"] = 140.26, ["Neon"] = 355.62, ["Neon|Ride"] = 563.16}},
    ["rbxassetid://12432807176"] = {name = "Possum", prices = {["default"] = 3.93, ["Fly"] = 52.5, ["Ride"] = 52.94, ["Neon"] = 29.3, ["Neon|Ride"] = 49.77, ["Mega"] = 192.11, ["Mega|Ride"] = 182.26, ["Mega|Fly|Ride"] = 363.11}},
    ["rbxassetid://94550121082603"] = {name = "Lionfish", prices = {["default"] = 3.93, ["Ride"] = 20.12, ["Neon"] = 10.49, ["Neon|Ride"] = 124.47, ["Neon|Fly|Ride"] = 406.88, ["Mega"] = 98.44, ["Mega|Ride"] = 210, ["Mega|Fly|Ride"] = 563.16}},
    ["rbxassetid://15096097714"] = {name = "Evil Rock", prices = {["default"] = 45.94, ["Ride"] = 154.88, ["Fly|Ride"] = 317.55, ["Neon"] = 86.63, ["Mega|Ride"] = 2521.32}},
    ["rbxassetid://117664495619345"] = {name = "Fire Foal", prices = {["default"] = 2.1, ["Fly"] = 100.25, ["Ride"] = 18.1, ["Fly|Ride"] = 141.79, ["Neon"] = 3.71, ["Neon|Ride"] = 30.8, ["Neon|Fly|Ride"] = 168, ["Mega"] = 32.83, ["Mega|Ride"] = 69.86, ["Mega|Fly|Ride"] = 222.26}},
    ["rbxassetid://8938701683"] = {name = "Red Cardinal", prices = {["default"] = 2.1, ["Fly"] = 19.05, ["Ride"] = 21, ["Fly|Ride"] = 76.41, ["Neon"] = 11.82, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 423.45, ["Mega"] = 301.01}},
    ["rbxassetid://12489700965"] = {name = "Tarsier", prices = {["default"] = 7.88, ["Fly"] = 63.52, ["Ride"] = 25.41, ["Fly|Ride"] = 122.01, ["Neon"] = 32.82, ["Neon|Ride"] = 65.62, ["Neon|Fly|Ride"] = 283.4, ["Mega"] = 280.02, ["Mega|Ride"] = 367.33, ["Mega|Fly|Ride"] = 320.76}},
    ["rbxassetid://11765322595"] = {name = "Gingerbread Reindeer", prices = {["default"] = 8.75, ["Fly"] = 106.03, ["Ride"] = 22.09, ["Fly|Ride"] = 61.59, ["Neon"] = 38.82, ["Neon|Fly"] = 86.63, ["Neon|Ride"] = 70.94, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 282.17, ["Mega|Ride"] = 306.99, ["Mega|Fly|Ride"] = 309.75}},
    ["rbxassetid://16382424275"] = {name = "Nautilus", prices = {["default"] = 32.75, ["Fly"] = 43.63, ["Ride"] = 26.25, ["Fly|Ride"] = 45.93, ["Neon"] = 42.36, ["Neon|Ride"] = 76.22, ["Neon|Fly|Ride"] = 103.76, ["Mega"] = 565.29, ["Mega|Ride"] = 423.28, ["Mega|Fly|Ride"] = 408.42}},
    ["rbxassetid://93997399823425"] = {name = "Chocolate Dutch Guinea Pig", prices = {["default"] = 73.5, ["Fly"] = 114.33, ["Ride"] = 91.88, ["Fly|Ride"] = 183.75, ["Neon"] = 254.04, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 505.32, ["Mega"] = 1137.73, ["Mega|Ride"] = 1249.61, ["Mega|Fly|Ride"] = 1129.49}},
    ["rbxassetid://75866760046580"] = {name = "Skelebat", prices = {["default"] = 2.63, ["Ride"] = 41.41, ["Fly|Ride"] = 72.19, ["Neon"] = 17.05, ["Neon|Fly"] = 57.18, ["Neon|Ride"] = 42.36, ["Neon|Fly|Ride"] = 305.54, ["Mega"] = 77.32, ["Mega|Ride"] = 154.88, ["Mega|Fly|Ride"] = 272.35}},
    ["rbxassetid://111661922676557"] = {name = "Momma Moose", prices = {["default"] = 8.49, ["Ride"] = 36.5, ["Fly|Ride"] = 65.62, ["Neon"] = 20.12, ["Neon|Ride"] = 42.36, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 122.21, ["Mega|Fly"] = 282.65, ["Mega|Ride"] = 304.42, ["Mega|Fly|Ride"] = 366.28}},
    ["rbxassetid://17059860310"] = {name = "Elasmosaurus", prices = {["default"] = 7.76, ["Fly"] = 71.32, ["Ride"] = 40.69, ["Fly|Ride"] = 1411.95, ["Neon"] = 48.7, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 633.66, ["Mega|Fly|Ride"] = 892.5}},
    ["rbxassetid://10306934599"] = {name = "Camel", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 15.27, ["Fly|Ride"] = 99.5, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 13.13, ["Neon|Fly|Ride"] = 41.21, ["Mega"] = 10.42, ["Mega|Fly"] = 76.13, ["Mega|Ride"] = 57.18, ["Mega|Fly|Ride"] = 76.42}},
    ["rbxassetid://13104107016"] = {name = "Puffer Fish", prices = {["default"] = 82.69, ["Ride"] = 198.58, ["Fly|Ride"] = 197.86, ["Neon"] = 183.75, ["Neon|Fly"] = 2399.76, ["Neon|Ride"] = 304.42, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 1129.49, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 836.85}},
    ["rbxassetid://17183022910"] = {name = "Mole", prices = {["default"] = 2.1, ["Fly|Ride"] = 108.94, ["Neon"] = 5.55, ["Neon|Ride"] = 50.82, ["Mega"] = 32.82, ["Mega|Ride"] = 139.74, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://5721844051"] = {name = "Stegosaurus", prices = {["default"] = 2.1, ["Ride"] = 15.88, ["Fly|Ride"] = 132.3, ["Neon"] = 14.42, ["Neon|Ride"] = 37.05, ["Neon|Fly|Ride"] = 123.59, ["Mega"] = 157.5, ["Mega|Ride"] = 418.52, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://114921997566126"] = {name = "S'mores Raccoon", prices = {["default"] = 72.12, ["Ride"] = 105, ["Fly|Ride"] = 393.75, ["Neon"] = 257.25, ["Neon|Ride"] = 252, ["Neon|Fly|Ride"] = 529.09, ["Mega"] = 1107.26, ["Mega|Ride"] = 1115.73, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://93038040448121"] = {name = "Nurse Shark", prices = {["default"] = 2.1, ["Ride"] = 25.4, ["Neon"] = 6.03, ["Neon|Ride"] = 55.44, ["Mega"] = 52.37, ["Mega|Ride"] = 152.79, ["Mega|Fly|Ride"] = 312.3}},
    ["rbxassetid://13936750528"] = {name = "River", prices = {["default"] = 5.77}},
    ["rbxassetid://103142927308458"] = {name = "Black-Footed Ferret", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 45.93, ["Fly|Ride"] = 262.47, ["Neon"] = 3.82, ["Neon|Fly|Ride"] = 321.56, ["Mega"] = 65.62, ["Mega|Ride"] = 103.76, ["Mega|Fly|Ride"] = 263.59}},
    ["rbxassetid://3199974219"] = {name = "Pet Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13803784751"] = {name = "Happy Clam", prices = {["default"] = 141.79, ["Ride"] = 197.94, ["Fly|Ride"] = 456.1, ["Neon"] = 444.71, ["Neon|Ride"] = 553.76, ["Neon|Fly|Ride"] = 723.19, ["Mega"] = 2379.65, ["Mega|Fly|Ride"] = 2296.88}},
    ["rbxassetid://13665210525"] = {name = "Warthog", prices = {["default"] = 2.1, ["Ride"] = 196.88, ["Neon"] = 21.25, ["Neon|Ride"] = 42.36, ["Mega"] = 131.25, ["Mega|Ride"] = 176.8, ["Mega|Fly|Ride"] = 380.82}},
    ["rbxassetid://18515939072"] = {name = "Black Marlin", prices = {["default"] = 2.1, ["Fly"] = 70.92, ["Ride"] = 19.69, ["Neon"] = 5.16, ["Neon|Ride"] = 42.36, ["Neon|Fly|Ride"] = 281.58, ["Mega"] = 32.81, ["Mega|Ride"] = 99.8, ["Mega|Fly|Ride"] = 190.55}},
    ["rbxassetid://16075008092"] = {name = "Fanghorn Tortoise", prices = {["default"] = 3.28, ["Ride"] = 24.94, ["Neon"] = 33.21, ["Neon|Ride"] = 96.34, ["Mega"] = 319.25, ["Mega|Ride"] = 635.15, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://8566684181"] = {name = "Giant Black Scarab", prices = {["default"] = 15.89, ["Fly"] = 103.47, ["Ride"] = 20.52, ["Neon"] = 92.09, ["Neon|Ride"] = 99.52, ["Neon|Fly|Ride"] = 127.03, ["Mega"] = 391.13, ["Mega|Ride"] = 329.44, ["Mega|Fly|Ride"] = 325.49}},
    ["rbxassetid://118691035196137"] = {name = "Shiver Wolf", prices = {["default"] = 25.45, ["Ride"] = 43.32, ["Fly|Ride"] = 282.61, ["Neon"] = 118.13, ["Neon|Ride"] = 168.76, ["Neon|Fly|Ride"] = 283.5, ["Mega"] = 392.44, ["Mega|Ride"] = 453.08, ["Mega|Fly|Ride"] = 507.93}},
    ["rbxassetid://3743735223"] = {name = "Brown Bear", prices = {["default"] = 129.94, ["Fly"] = 213.73, ["Ride"] = 196.88, ["Fly|Ride"] = 189.48, ["Neon"] = 652.47, ["Neon|Fly"] = 1064.84, ["Neon|Ride"] = 649.69, ["Neon|Fly|Ride"] = 564.38, ["Mega|Fly|Ride"] = 1968.75}},
    ["rbxassetid://3934251801"] = {name = "Sloth", prices = {["default"] = 4.77, ["Fly"] = 17.07, ["Ride"] = 13.13, ["Fly|Ride"] = 37.59, ["Neon"] = 28.86, ["Neon|Fly"] = 98.44, ["Neon|Ride"] = 36.05, ["Neon|Fly|Ride"] = 77.37, ["Mega"] = 706.07, ["Mega|Ride"] = 299.59, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://12139338880"] = {name = "Frogspawn", prices = {["default"] = 3.91, ["Ride"] = 23.63, ["Fly|Ride"] = 141.72, ["Neon"] = 26.25, ["Neon|Ride"] = 304.42, ["Neon|Fly|Ride"] = 211.74, ["Mega"] = 103.69, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 353.38}},
    ["rbxassetid://8070926551"] = {name = "Snow Leopard", prices = {["default"] = 3.94, ["Fly"] = 228.05, ["Ride"] = 42.36, ["Neon"] = 78.75, ["Neon|Ride"] = 231, ["Mega"] = 360.15, ["Mega|Ride"] = 513.19, ["Mega|Fly|Ride"] = 769.58}},
    ["rbxassetid://76712147705770"] = {name = "Tuxedo Cat", prices = {["default"] = 43.42, ["Ride"] = 52.49, ["Fly|Ride"] = 131.25, ["Neon"] = 160.92, ["Neon|Fly"] = 423.45, ["Neon|Ride"] = 254.1, ["Neon|Fly|Ride"] = 343.88, ["Mega|Ride"] = 861.79, ["Mega|Fly|Ride"] = 823.57}},
    ["rbxassetid://15685468962"] = {name = "Tasmanian Devil", prices = {["default"] = 15.73, ["Ride"] = 84.69, ["Neon"] = 131.14, ["Neon|Ride"] = 157.5, ["Mega"] = 1050, ["Mega|Ride"] = 1496.25, ["Mega|Fly|Ride"] = 612.29}},
    ["rbxassetid://123288277753363"] = {name = "Tri-horned Treehopper", prices = {["default"] = 280.88, ["Ride"] = 351.42, ["Fly|Ride"] = 328.13, ["Neon"] = 1181.25, ["Mega"] = 5363.72, ["Mega|Fly|Ride"] = 5375.78}},
    ["rbxassetid://6060987821"] = {name = "Yeti", prices = {["default"] = 22.3, ["Fly"] = 141.84, ["Ride"] = 28.67, ["Fly|Ride"] = 61.69, ["Neon"] = 105.88, ["Neon|Ride"] = 127.03, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 1010.63, ["Mega|Ride"] = 607.62, ["Mega|Fly|Ride"] = 599.16}},
    ["rbxassetid://9549841158"] = {name = "Zebra", prices = {["default"] = 2.1, ["Fly"] = 27.02, ["Ride"] = 13.13, ["Fly|Ride"] = 35.11, ["Neon"] = 2.1, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 16.46, ["Neon|Fly|Ride"] = 49.77, ["Mega"] = 14.2, ["Mega|Ride"] = 42, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://13883282884"] = {name = "Hermit Crab", prices = {["default"] = 2.1, ["Ride"] = 45.85, ["Neon"] = 182.7, ["Neon|Ride"] = 69.96, ["Neon|Fly|Ride"] = 200.03, ["Mega"] = 233.96, ["Mega|Ride"] = 325, ["Mega|Fly|Ride"] = 286.89}},
    ["rbxassetid://92626539723202"] = {name = "Sea Angel", prices = {["default"] = 3.94, ["Ride"] = 36.75, ["Fly|Ride"] = 116.82, ["Neon"] = 13.48, ["Neon|Ride"] = 69.35, ["Neon|Fly|Ride"] = 100.34, ["Mega"] = 98.41, ["Mega|Fly"] = 565.29, ["Mega|Ride"] = 177.85, ["Mega|Fly|Ride"] = 396.98}},
    ["rbxassetid://15848329383"] = {name = "Jellyfish", prices = {["default"] = 525, ["Ride"] = 495.95, ["Fly|Ride"] = 677.4, ["Neon|Ride"] = 2493.75, ["Neon|Fly|Ride"] = 2092.78, ["Mega|Fly|Ride"] = 5034.75}},
    ["rbxassetid://5721843846"] = {name = "Sabertooth", prices = {["default"] = 2.1, ["Fly"] = 70.88, ["Ride"] = 15.89, ["Fly|Ride"] = 66.76, ["Neon"] = 13.13, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 70.88, ["Mega"] = 240.3, ["Mega|Fly|Ride"] = 311.73}},
    ["rbxassetid://9475753090"] = {name = "Albatross", prices = {["default"] = 3.93, ["Fly"] = 19.06, ["Ride"] = 21, ["Fly|Ride"] = 57.03, ["Neon"] = 18.25, ["Neon|Ride"] = 42.36, ["Neon|Fly|Ride"] = 114.02, ["Mega"] = 290.07, ["Mega|Fly"] = 291.38, ["Mega|Ride"] = 304.42, ["Mega|Fly|Ride"] = 761.12}},
    ["rbxassetid://96894173636082"] = {name = "Clementine Owl", prices = {["default"] = 3.73, ["Fly"] = 27.54, ["Ride"] = 30.19, ["Fly|Ride"] = 69.87, ["Neon"] = 15.26, ["Neon|Fly"] = 78.73, ["Neon|Ride"] = 70.94, ["Neon|Fly|Ride"] = 131.19, ["Mega"] = 113.24, ["Mega|Ride"] = 127.03, ["Mega|Fly|Ride"] = 207.5}},
    ["rbxassetid://10318105683"] = {name = "Orange Butterfly", prices = {["default"] = 28.6, ["Fly"] = 91.24, ["Ride"] = 141.84, ["Fly|Ride"] = 65.63, ["Neon"] = 113.27, ["Neon|Ride"] = 169.39, ["Neon|Fly|Ride"] = 325, ["Mega"] = 1312.5, ["Mega|Ride"] = 845.25, ["Mega|Fly|Ride"] = 491.18}},
    ["rbxassetid://15937689999"] = {name = "Rattlesnake", prices = {["default"] = 2.1, ["Ride"] = 28.02, ["Fly|Ride"] = 57.75, ["Neon"] = 7.87, ["Neon|Ride"] = 57.18, ["Neon|Fly|Ride"] = 210, ["Mega"] = 84.83, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 139.74, ["Mega|Fly|Ride"] = 652.98}},
    ["rbxassetid://10971808447"] = {name = "Evil Basilisk", prices = {["default"] = 3.51, ["Fly"] = 52.5, ["Ride"] = 18.38, ["Fly|Ride"] = 76.41, ["Neon"] = 31.48, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 99.52, ["Mega"] = 706.07, ["Mega|Ride"] = 371.57, ["Mega|Fly|Ride"] = 565.29}},
    ["rbxassetid://99104623628550"] = {name = "Snorgle", prices = {["default"] = 2.1, ["Fly"] = 34.31, ["Ride"] = 22.44, ["Fly|Ride"] = 70.92, ["Neon"] = 3.94, ["Neon|Ride"] = 31.42, ["Neon|Fly|Ride"] = 99.75, ["Mega"] = 91.07, ["Mega|Ride"] = 82.74, ["Mega|Fly|Ride"] = 370.13}},
    ["rbxassetid://136705425555561"] = {name = "Emperor Shrimp", prices = {["default"] = 15.85, ["Neon"] = 57.18, ["Mega"] = 203.25, ["Mega|Ride"] = 240.24}},
    ["rbxassetid://14398819258"] = {name = "Longhorn Cow", prices = {["default"] = 8.54, ["Ride"] = 22.32, ["Neon"] = 26.25, ["Neon|Ride"] = 136.83, ["Mega"] = 264.07, ["Mega|Ride"] = 608.83, ["Mega|Fly|Ride"] = 456.06}},
    ["rbxassetid://4708551284"] = {name = "Koala", prices = {["default"] = 7.88, ["Fly"] = 28.6, ["Ride"] = 22.23, ["Fly|Ride"] = 56.43, ["Neon"] = 39.37, ["Neon|Fly"] = 76.39, ["Neon|Ride"] = 48.51, ["Neon|Fly|Ride"] = 128.1, ["Mega"] = 608.83, ["Mega|Ride"] = 311.05, ["Mega|Fly|Ride"] = 301.88}},
    ["rbxassetid://4115249264"] = {name = "Zombie Buffalo", prices = {["default"] = 223.13, ["Fly"] = 213.24, ["Ride"] = 205.34, ["Fly|Ride"] = 249.38, ["Neon"] = 1246.88, ["Neon|Ride"] = 3570, ["Neon|Fly|Ride"] = 656.25, ["Mega|Fly|Ride"] = 4011}},
    ["rbxassetid://8939633862"] = {name = "Salamander", prices = {["default"] = 2.1, ["Fly"] = 23.63, ["Ride"] = 15.89, ["Fly|Ride"] = 55.26, ["Neon"] = 36.75, ["Neon|Ride"] = 17.12, ["Neon|Fly|Ride"] = 84.71, ["Mega"] = 175.88, ["Mega|Ride"] = 284.95, ["Mega|Fly|Ride"] = 185.07}},
    ["rbxassetid://7734902431"] = {name = "Halloween White Mummy Cat", prices = {["default"] = 2.37, ["Fly"] = 84.69, ["Ride"] = 27.39, ["Fly|Ride"] = 141.84, ["Neon"] = 13.13, ["Neon|Ride"] = 44.63, ["Neon|Fly|Ride"] = 113.29, ["Mega"] = 137.82, ["Mega|Ride"] = 136.83, ["Mega|Fly|Ride"] = 395.92}},
    ["rbxassetid://115869632070663"] = {name = "Snowball Pug", prices = {["default"] = 24.94, ["Ride"] = 103.69, ["Fly|Ride"] = 202.13, ["Neon"] = 89.18, ["Neon|Ride"] = 147.15, ["Neon|Fly|Ride"] = 282.18, ["Mega"] = 334.69, ["Mega|Ride"] = 334.68, ["Mega|Fly|Ride"] = 468.57}},
    ["rbxassetid://8077189379"] = {name = "Husky", prices = {["default"] = 39.35, ["Ride"] = 65.63, ["Fly|Ride"] = 91.39, ["Neon"] = 236.04, ["Neon|Ride"] = 288.74, ["Neon|Fly|Ride"] = 1354.97, ["Mega|Ride"] = 999.29, ["Mega|Fly|Ride"] = 947.43}},
    ["rbxassetid://98003529163435"] = {name = "Maine Coon", prices = {["default"] = 15.75, ["Fly"] = 64.3, ["Ride"] = 43.32, ["Fly|Ride"] = 141.41, ["Neon"] = 37.79, ["Neon|Fly"] = 70.88, ["Neon|Ride"] = 78.68, ["Neon|Fly|Ride"] = 181.39, ["Mega"] = 246.75, ["Mega|Ride"] = 188.83, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://12488273089"] = {name = "Yellow-lipped Sea Krait", prices = {["default"] = 2.1, ["Ride"] = 15.59, ["Fly|Ride"] = 58.86, ["Neon"] = 10.48, ["Neon|Ride"] = 86.63, ["Mega"] = 282.65, ["Mega|Fly|Ride"] = 252}},
    ["rbxassetid://96760582519875"] = {name = "Cozy Mistletroll", prices = {["default"] = 4.81, ["Ride"] = 38.1, ["Fly|Ride"] = 229.68, ["Neon"] = 17.05, ["Neon|Ride"] = 85.24, ["Neon|Fly|Ride"] = 139.69, ["Mega"] = 129.92, ["Mega|Fly"] = 281.58, ["Mega|Ride"] = 163.04, ["Mega|Fly|Ride"] = 259.88}},
    ["rbxassetid://85229142142232"] = {name = "Bunny Swirl", prices = {["default"] = 57.75, ["Fly"] = 65.63, ["Ride"] = 65.63, ["Neon"] = 177.18, ["Neon|Ride"] = 207.37, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 523.69, ["Mega|Ride"] = 552.02, ["Mega|Fly|Ride"] = 616.88}},
    ["rbxassetid://121192022038625"] = {name = "Stygian Owl", prices = {["default"] = 3.81, ["Ride"] = 42.36, ["Neon"] = 5.25, ["Neon|Fly"] = 105.88, ["Neon|Ride"] = 91.87, ["Neon|Fly|Ride"] = 150.94, ["Mega"] = 40.69, ["Mega|Ride"] = 103.72, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://83732262844708"] = {name = "Pain au Chat", prices = {["default"] = 3.94, ["Ride"] = 210.65, ["Neon"] = 36.75, ["Neon|Ride"] = 706.07, ["Neon|Fly|Ride"] = 423.45, ["Mega"] = 262.24, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 353.07}},
    ["rbxassetid://12792506715"] = {name = "Goose", prices = {["default"] = 1417.5, ["Ride"] = 1384.69, ["Fly|Ride"] = 1437.19, ["Neon"] = 5645.67, ["Neon|Ride"] = 3150, ["Neon|Fly|Ride"] = 3764.25, ["Mega|Fly|Ride"] = 15118.69}},
    ["rbxassetid://12779257292"] = {name = "Pudding Cat", prices = {["default"] = 8.44, ["Ride"] = 45.53, ["Fly|Ride"] = 87.86, ["Neon"] = 46.47, ["Neon|Ride"] = 91.23, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 236.24, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 426.66}},
    ["rbxassetid://83376259738301"] = {name = "Mrs. Whiskerpips", prices = {["default"] = 3.36, ["Ride"] = 22.32, ["Fly|Ride"] = 57.02, ["Neon"] = 7.77, ["Neon|Fly"] = 40.24, ["Neon|Ride"] = 35.43, ["Neon|Fly|Ride"] = 99.52, ["Mega"] = 69.6, ["Mega|Fly"] = 103.76, ["Mega|Ride"] = 74.8, ["Mega|Fly|Ride"] = 172.5}},
    ["rbxassetid://110894046614323"] = {name = "Partridge", prices = {["default"] = 12.16, ["Ride"] = 26.25, ["Neon"] = 95.27, ["Mega"] = 266.77}},
    ["rbxassetid://114034119324343"] = {name = "Muskrat", prices = {["default"] = 2.1, ["Ride"] = 16.95, ["Fly|Ride"] = 423.39, ["Neon"] = 2.1, ["Neon|Ride"] = 21.18, ["Neon|Fly|Ride"] = 141.87, ["Mega"] = 11.8, ["Mega|Ride"] = 49.87, ["Mega|Fly|Ride"] = 99.75}},
    ["rbxassetid://15547904644"] = {name = "Harp Seal", prices = {["default"] = 78.75, ["Ride"] = 157.5, ["Fly|Ride"] = 363.05, ["Neon"] = 334.69, ["Neon|Ride"] = 367.5, ["Neon|Fly|Ride"] = 510.57, ["Mega"] = 1010.62, ["Mega|Ride"] = 1104.09, ["Mega|Fly|Ride"] = 1119.97}},
    ["rbxassetid://14978702254"] = {name = "Scarecrow Cat", prices = {["default"] = 2.63, ["Ride"] = 21.18, ["Fly|Ride"] = 131.25, ["Neon"] = 34.21, ["Neon|Ride"] = 70.94, ["Neon|Fly|Ride"] = 127.03, ["Mega"] = 192.68, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 388.52}},
    ["rbxassetid://95871612352029"] = {name = "Cold Cube", prices = {["default"] = 2.1, ["Ride"] = 15.89, ["Neon"] = 9.17, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 122, ["Mega|Ride"] = 152.79, ["Mega|Fly|Ride"] = 415.42}},
    ["rbxassetid://114456035353449"] = {name = "Bauble Buddies", prices = {["default"] = 19.69, ["Fly"] = 57.18, ["Ride"] = 30.19, ["Fly|Ride"] = 140.28, ["Neon"] = 71.44, ["Neon|Fly"] = 211.74, ["Neon|Ride"] = 141.87, ["Neon|Fly|Ride"] = 249.38, ["Mega"] = 262.5, ["Mega|Ride"] = 321.57, ["Mega|Fly|Ride"] = 413.44}},
    ["rbxassetid://15383967605"] = {name = "Gingerbread Mouse", prices = {["default"] = 3.92, ["Fly"] = 169.31, ["Ride"] = 26.24, ["Fly|Ride"] = 90.8, ["Neon"] = 15.75, ["Neon|Ride"] = 75.17, ["Neon|Fly|Ride"] = 96.34, ["Mega"] = 209.61, ["Mega|Ride"] = 150.94, ["Mega|Fly|Ride"] = 294.29}},
    ["rbxassetid://11767069383"] = {name = "Woolly Rhino", prices = {["default"] = 41.29, ["Ride"] = 152.81, ["Neon"] = 317.57, ["Neon|Ride"] = 565.29, ["Mega"] = 1064.88, ["Mega|Ride"] = 862.66, ["Mega|Fly|Ride"] = 1368.15}},
    ["rbxassetid://95133623103638"] = {name = "Samoyed", prices = {["default"] = 4.61, ["Ride"] = 78.35, ["Fly|Ride"] = 196.87, ["Neon"] = 15.75, ["Neon|Ride"] = 82.61, ["Neon|Fly|Ride"] = 84.71, ["Mega"] = 85.32, ["Mega|Ride"] = 129.17, ["Mega|Fly|Ride"] = 295.32}},
    ["rbxassetid://8071236757"] = {name = "St Bernard", prices = {["default"] = 3.93, ["Fly"] = 65.63, ["Ride"] = 17.03, ["Fly|Ride"] = 52.5, ["Neon"] = 39.35, ["Neon|Ride"] = 63.51, ["Neon|Fly|Ride"] = 81.38, ["Mega"] = 282.65, ["Mega|Ride"] = 460.69, ["Mega|Fly|Ride"] = 303.81}},
    ["rbxassetid://14276930615"] = {name = "Alley Cat", prices = {["default"] = 142.92, ["Ride"] = 170.62, ["Fly|Ride"] = 304.45, ["Neon"] = 609, ["Neon|Ride"] = 635.15, ["Neon|Fly|Ride"] = 700.87, ["Mega|Ride"] = 2483.08, ["Mega|Fly|Ride"] = 1913.63}},
    ["rbxassetid://6498256417"] = {name = "Dolphin", prices = {["default"] = 2.1, ["Fly"] = 28.49, ["Ride"] = 15.44, ["Fly|Ride"] = 49.75, ["Neon"] = 15.59, ["Neon|Fly"] = 19.69, ["Neon|Ride"] = 21.21, ["Neon|Fly|Ride"] = 141.87, ["Mega"] = 104.81, ["Mega|Ride"] = 152.79, ["Mega|Fly|Ride"] = 180.03}},
    ["rbxassetid://7734900468"] = {name = "Halloween White Skeleton Dog", prices = {["default"] = 6.02, ["Fly"] = 24.9, ["Ride"] = 19.38, ["Fly|Ride"] = 55.75, ["Neon"] = 22.08, ["Neon|Ride"] = 38.78, ["Neon|Fly|Ride"] = 141.87, ["Mega"] = 254.06, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 278.25}},
    ["rbxassetid://9982202041"] = {name = "Poodle", prices = {["default"] = 2.1, ["Fly"] = 18.36, ["Ride"] = 13.13, ["Fly|Ride"] = 52.5, ["Neon"] = 2.1, ["Neon|Fly"] = 22.97, ["Neon|Ride"] = 14.43, ["Neon|Fly|Ride"] = 45.93, ["Mega"] = 11.8, ["Mega|Ride"] = 27.57, ["Mega|Fly|Ride"] = 76.13}},
    ["rbxassetid://73671766703168"] = {name = "Pilot Gull", prices = {["default"] = 2.1, ["Fly"] = 38.56, ["Ride"] = 20.08, ["Neon"] = 2.1, ["Neon|Ride"] = 42.36, ["Neon|Fly|Ride"] = 76.41, ["Mega"] = 13.54, ["Mega|Ride"] = 64.32, ["Mega|Fly|Ride"] = 152.79}},
    ["rbxassetid://14146127209"] = {name = "Indian Leopard", prices = {["default"] = 3.94, ["Fly"] = 132.74, ["Ride"] = 35.79, ["Neon"] = 11.33, ["Neon|Ride"] = 104.35, ["Mega"] = 210, ["Mega|Ride"] = 189, ["Mega|Fly|Ride"] = 418.15}},
    ["rbxassetid://113558592714438"] = {name = "Seabed Creeper", prices = {["default"] = 50.38, ["Ride"] = 315, ["Neon"] = 408.19, ["Neon|Ride"] = 685.13, ["Neon|Fly|Ride"] = 630, ["Mega"] = 450.36, ["Mega|Ride"] = 796.05}},
    ["rbxassetid://4281674713"] = {name = "Bee", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 13.95, ["Fly|Ride"] = 36.74, ["Neon"] = 10.47, ["Neon|Fly"] = 27.9, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 57.75, ["Mega"] = 110, ["Mega|Fly"] = 212.15, ["Mega|Ride"] = 107.44, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://5862774392"] = {name = "Bat", prices = {["default"] = 2.1, ["Fly"] = 37.8, ["Ride"] = 19.06, ["Fly|Ride"] = 63, ["Neon"] = 15.89, ["Neon|Fly"] = 31.16, ["Neon|Ride"] = 27.53, ["Neon|Fly|Ride"] = 84.66, ["Mega"] = 108.93, ["Mega|Fly"] = 182.09, ["Mega|Ride"] = 91.25, ["Mega|Fly|Ride"] = 192.94}},
    ["rbxassetid://18223359092"] = {name = "Birthday Butterfly 2024", prices = {["default"] = 3.94, ["Fly"] = 129.94, ["Ride"] = 22.3, ["Fly|Ride"] = 115.71, ["Neon"] = 15.75, ["Neon|Ride"] = 36.01, ["Mega"] = 78.36, ["Mega|Fly"] = 212.63, ["Mega|Ride"] = 117.8, ["Mega|Fly|Ride"] = 296.16}},
    ["rbxassetid://17822765706"] = {name = "Pink Betta Fish", prices = {["default"] = 22.83, ["Fly"] = 65.63, ["Ride"] = 99.5, ["Neon"] = 66.14, ["Neon|Ride"] = 91.33, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 280.23, ["Mega|Fly"] = 456.06, ["Mega|Ride"] = 243.01, ["Mega|Fly|Ride"] = 457.31}},
    ["rbxassetid://14146174264"] = {name = "Rock Pigeon", prices = {["default"] = 8.49, ["Neon"] = 82.58, ["Mega"] = 761.25, ["Mega|Ride"] = 348.08, ["Mega|Fly|Ride"] = 1270.28}},
    ["rbxassetid://11758575946"] = {name = "Water Moon Bear", prices = {["default"] = 2.1, ["Fly"] = 61.59, ["Ride"] = 17, ["Fly|Ride"] = 61.69, ["Neon"] = 18.1, ["Neon|Fly"] = 196.65, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 176.8, ["Mega|Ride"] = 156.19, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://6498256132"] = {name = "Seahorse", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 15.75, ["Fly|Ride"] = 52.5, ["Neon"] = 12.22, ["Neon|Fly"] = 63.52, ["Neon|Ride"] = 30.8, ["Neon|Fly|Ride"] = 105, ["Mega"] = 358.86, ["Mega|Ride"] = 158.81, ["Mega|Fly|Ride"] = 223.91}},
    ["rbxassetid://13664973582"] = {name = "Many Mackerel", prices = {["default"] = 189, ["Fly"] = 393.75, ["Ride"] = 249.38, ["Fly|Ride"] = 410.68, ["Neon"] = 1029.63, ["Neon|Ride"] = 1366.61, ["Neon|Fly|Ride"] = 1480.94, ["Mega|Fly|Ride"] = 3040.7}},
    ["rbxassetid://114806716799554"] = {name = "Ringmaster Gibbon", prices = {["default"] = 4.86, ["Fly|Ride"] = 105.86, ["Neon"] = 15.7, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 85.32, ["Mega|Ride"] = 304.56, ["Mega|Fly|Ride"] = 224.43}},
    ["rbxassetid://14360917588"] = {name = "Magma Moose", prices = {["default"] = 2.63, ["Fly"] = 28.6, ["Ride"] = 17.12, ["Fly|Ride"] = 61.66, ["Neon"] = 18.32, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 282.7, ["Mega"] = 134.46, ["Mega|Fly"] = 282.65, ["Mega|Ride"] = 156.61, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://18957942216"] = {name = "Starhopper", prices = {["default"] = 3.87, ["Fly|Ride"] = 141.84, ["Neon"] = 17.12, ["Neon|Ride"] = 48.7, ["Neon|Fly|Ride"] = 620.44, ["Mega"] = 164.1, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 935.17}},
    ["rbxassetid://3181727071"] = {name = "Puma", prices = {["default"] = 2.1, ["Fly"] = 15.47, ["Ride"] = 15.75, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 27.33, ["Neon|Ride"] = 15.62, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 20.12, ["Mega|Fly"] = 84, ["Mega|Ride"] = 57.18, ["Mega|Fly|Ride"] = 96.34}},
    ["rbxassetid://4841039508"] = {name = "Rock", prices = {["default"] = 2.1, ["Ride"] = 18.38, ["Fly|Ride"] = 91.59, ["Neon"] = 9, ["Neon|Fly"] = 184.21, ["Neon|Ride"] = 32.8, ["Neon|Fly|Ride"] = 94.95, ["Mega"] = 138.59, ["Mega|Ride"] = 106.31, ["Mega|Fly|Ride"] = 219.19}},
    ["rbxassetid://94235745630523"] = {name = "Rainbow Trout", prices = {["default"] = 3.94, ["Ride"] = 65.63, ["Neon"] = 8.48, ["Neon|Ride"] = 281.58, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 55.06, ["Mega|Ride"] = 183.58, ["Mega|Fly|Ride"] = 1004.07}},
    ["rbxassetid://4440867249"] = {name = "Llama", prices = {["default"] = 62.99, ["Fly"] = 113.27, ["Ride"] = 95.27, ["Fly|Ride"] = 131.25, ["Neon"] = 300.57, ["Neon|Ride"] = 532.45, ["Neon|Fly|Ride"] = 443.63, ["Mega|Ride"] = 3530.3, ["Mega|Fly|Ride"] = 1706.25}},
    ["rbxassetid://11571113805"] = {name = "Bloodhound", prices = {["default"] = 3.94, ["Fly"] = 78.75, ["Ride"] = 24.36, ["Neon"] = 19.08, ["Neon|Ride"] = 61.58, ["Neon|Fly|Ride"] = 113.29, ["Mega"] = 124.92, ["Mega|Ride"] = 150.94, ["Mega|Fly|Ride"] = 456.75}},
    ["rbxassetid://78423968285099"] = {name = "Wren", prices = {["default"] = 2.1, ["Ride"] = 70.92, ["Neon"] = 6.13, ["Neon|Fly|Ride"] = 511.93, ["Mega"] = 55.13, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 85.31, ["Mega|Fly|Ride"] = 381.94}},
    ["rbxassetid://110871792705214"] = {name = "Burger Bear", prices = {["default"] = 57.75, ["Fly"] = 99.75, ["Ride"] = 125.26, ["Fly|Ride"] = 282.61, ["Neon"] = 219.19, ["Neon|Ride"] = 270.56, ["Neon|Fly|Ride"] = 343.88, ["Mega"] = 672.69, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://3181727637"] = {name = "Fennec Fox", prices = {["default"] = 2.1, ["Fly"] = 14.42, ["Ride"] = 13.13, ["Fly|Ride"] = 56.44, ["Neon"] = 2.1, ["Neon|Fly"] = 15.75, ["Neon|Ride"] = 15.43, ["Neon|Fly|Ride"] = 44.48, ["Mega"] = 15.67, ["Mega|Ride"] = 32.64, ["Mega|Fly|Ride"] = 107.19}},
    ["rbxassetid://115530716039589"] = {name = "Milk Choccybunny", prices = {["default"] = 2.1, ["Neon"] = 3.56, ["Neon|Ride"] = 15.89, ["Mega"] = 21.19, ["Mega|Fly"] = 118.13, ["Mega|Ride"] = 79.52, ["Mega|Fly|Ride"] = 177.19}},
    ["rbxassetid://83001092186817"] = {name = "White Choccybunny", prices = {["default"] = 2.1, ["Fly"] = 63.52, ["Ride"] = 41.93, ["Fly|Ride"] = 105.86, ["Neon"] = 7.88, ["Neon|Ride"] = 66.87, ["Mega"] = 54.99, ["Mega|Ride"] = 111.45, ["Mega|Fly|Ride"] = 227.07}},
    ["rbxassetid://103795616446776"] = {name = "Waffle Wyrm", prices = {["default"] = 3.07, ["Fly"] = 36.07, ["Ride"] = 32.75, ["Fly|Ride"] = 91.18, ["Neon"] = 15.74, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 88.93, ["Mega|Fly"] = 154.88, ["Mega|Ride"] = 110.25, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://9982358951"] = {name = "Orangutan", prices = {["default"] = 2.1, ["Ride"] = 13.17, ["Fly|Ride"] = 34.13, ["Neon"] = 2.1, ["Neon|Ride"] = 25.49, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 14.42, ["Mega|Ride"] = 35.43, ["Mega|Fly|Ride"] = 147}},
    ["rbxassetid://129021417712364"] = {name = "Kage Crow", prices = {["default"] = 10.44, ["Ride"] = 105, ["Fly|Ride"] = 328.13, ["Neon"] = 59.29, ["Neon|Fly"] = 152.78, ["Neon|Ride"] = 110.12, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 419.21, ["Mega|Ride"] = 456.06, ["Mega|Fly|Ride"] = 550.46}},
    ["rbxassetid://4849941238"] = {name = "Hedgehog", prices = {["default"] = 2415, ["Ride"] = 2493.75, ["Fly|Ride"] = 2611.88, ["Neon|Ride"] = 10585.57, ["Neon|Fly|Ride"] = 10641.82}},
    ["rbxassetid://4800190144"] = {name = "Ginger Cat", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 15.26, ["Fly|Ride"] = 47.25, ["Neon"] = 6.57, ["Neon|Fly"] = 45.62, ["Neon|Ride"] = 16.89, ["Neon|Fly|Ride"] = 64.32, ["Mega"] = 89.24, ["Mega|Ride"] = 96.72, ["Mega|Fly|Ride"] = 137.63}},
    ["rbxassetid://18119333909"] = {name = "Rodeo Bull", prices = {["default"] = 2.1, ["Neon"] = 13.57, ["Neon|Fly|Ride"] = 228.03, ["Mega"] = 88.93, ["Mega|Fly"] = 656.25, ["Mega|Ride"] = 322.88, ["Mega|Fly|Ride"] = 846.86}},
    ["rbxassetid://11837080223"] = {name = "Highland Cow", prices = {["default"] = 16.99, ["Fly"] = 63.52, ["Ride"] = 32.82, ["Fly|Ride"] = 61.69, ["Neon"] = 98.07, ["Neon|Ride"] = 141.75, ["Neon|Fly|Ride"] = 262.54, ["Mega"] = 367.69, ["Mega|Ride"] = 583.28, ["Mega|Fly|Ride"] = 817.22}},
    ["rbxassetid://14398816006"] = {name = "Rooster", prices = {["default"] = 56.41, ["Ride"] = 133.48, ["Neon"] = 144.38, ["Neon|Ride"] = 456.06, ["Neon|Fly|Ride"] = 846.86, ["Mega"] = 735, ["Mega|Ride"] = 543.38, ["Mega|Fly|Ride"] = 599.16}},
    ["rbxassetid://3409444089"] = {name = "Hyena", prices = {["default"] = 151.25, ["Fly"] = 282.61, ["Ride"] = 223.13, ["Fly|Ride"] = 299.9, ["Neon"] = 1139.1, ["Neon|Ride"] = 853.13, ["Neon|Fly|Ride"] = 875.62, ["Mega"] = 6351.35, ["Mega|Fly|Ride"] = 2885.65}},
    ["rbxassetid://127067345833475"] = {name = "Hummingbird", prices = {["default"] = 5.84, ["Ride"] = 30.19, ["Fly|Ride"] = 88.92, ["Neon"] = 24.29, ["Neon|Ride"] = 99.52, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 136.83, ["Mega|Fly"] = 148.22, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 435.1}},
    ["rbxassetid://130497948875084"] = {name = "Marabou Stork", prices = {["default"] = 2.1, ["Ride"] = 63.52, ["Fly|Ride"] = 131.25, ["Neon"] = 7.86, ["Mega"] = 70.94, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://127017727552531"] = {name = "Angus Calf", prices = {["default"] = 2.1, ["Fly"] = 105, ["Ride"] = 28.6, ["Fly|Ride"] = 99.28, ["Neon"] = 5.86, ["Neon|Ride"] = 34.09, ["Neon|Fly|Ride"] = 105.67, ["Mega"] = 64.24, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 108.61, ["Mega|Fly|Ride"] = 147}},
    ["rbxassetid://12779130089"] = {name = "Sprout Snail", prices = {["default"] = 16.42, ["Neon"] = 70.92, ["Neon|Ride"] = 131.25, ["Mega"] = 436.14, ["Mega|Ride"] = 430.5, ["Mega|Fly|Ride"] = 437.73}},
    ["rbxassetid://117824155556510"] = {name = "Princess Mare", prices = {["default"] = 2.1, ["Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Ride"] = 37.07, ["Mega"] = 13.13, ["Mega|Fly"] = 84.71, ["Mega|Ride"] = 98.12}},
    ["rbxassetid://122766274014139"] = {name = "Gaelic Fae", prices = {["default"] = 105, ["Fly|Ride"] = 169.32, ["Neon"] = 452.82, ["Neon|Ride"] = 379.32, ["Neon|Fly|Ride"] = 603.22, ["Mega"] = 1417.5, ["Mega|Fly|Ride"] = 1443.75}},
    ["rbxassetid://17255807019"] = {name = "Weevil", prices = {["default"] = 2.1, ["Ride"] = 32.29, ["Neon"] = 3.94, ["Neon|Ride"] = 152.79, ["Neon|Fly|Ride"] = 282.65, ["Mega"] = 80.47, ["Mega|Ride"] = 122.07}},
    ["rbxassetid://3743720235"] = {name = "Capybara", prices = {["default"] = 44.63, ["Ride"] = 112.21, ["Fly|Ride"] = 338.63, ["Neon"] = 299.56, ["Neon|Ride"] = 353.48, ["Neon|Fly|Ride"] = 590.69, ["Mega"] = 1835.55, ["Mega|Ride"] = 1552.91}},
    ["rbxassetid://106815320234576"] = {name = "Ehecatl", prices = {["default"] = 2.1, ["Fly"] = 19.06, ["Ride"] = 17.07, ["Fly|Ride"] = 84.69, ["Neon"] = 3.62, ["Neon|Fly"] = 70.94, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 127.03, ["Mega"] = 34.13, ["Mega|Ride"] = 134.55, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://110449571836616"] = {name = "Irish Setter", prices = {["default"] = 2.1, ["Ride"] = 2822.85, ["Neon"] = 9.18, ["Mega"] = 71.93, ["Mega|Ride"] = 181.68, ["Mega|Fly|Ride"] = 357}},
    ["rbxassetid://93751644677101"] = {name = "Winter Doe", prices = {["default"] = 3.15, ["Fly"] = 84.69, ["Ride"] = 38.06, ["Fly|Ride"] = 211.7, ["Neon"] = 15.73, ["Neon|Ride"] = 99.52, ["Neon|Fly|Ride"] = 289.61, ["Mega"] = 91.88, ["Mega|Fly|Ride"] = 269.95}},
    ["rbxassetid://90667836208550"] = {name = "Munchkin Cat", prices = {["default"] = 511.88, ["Ride"] = 559.13, ["Fly|Ride"] = 583.33, ["Neon"] = 1538.97, ["Neon|Ride"] = 1312.49, ["Neon|Fly|Ride"] = 1363.64, ["Mega"] = 3948.42, ["Mega|Ride"] = 3525.38, ["Mega|Fly|Ride"] = 3576.57}},
    ["rbxassetid://3743734696"] = {name = "Rhino", prices = {["default"] = 27.57, ["Ride"] = 44.61, ["Fly|Ride"] = 95.27, ["Neon"] = 153.86, ["Neon|Ride"] = 205.24, ["Neon|Fly|Ride"] = 409.68, ["Mega"] = 1073.39, ["Mega|Ride"] = 962.07, ["Mega|Fly|Ride"] = 897.28}},
    ["rbxassetid://7734928397"] = {name = "Halloween Blue Scorpion", prices = {["default"] = 2.1, ["Fly"] = 32.96, ["Ride"] = 16.1, ["Fly|Ride"] = 84.69, ["Neon"] = 3.93, ["Neon|Ride"] = 22.82, ["Neon|Fly|Ride"] = 91.05, ["Mega"] = 111.57, ["Mega|Fly"] = 105, ["Mega|Ride"] = 70.88, ["Mega|Fly|Ride"] = 141.74}},
    ["rbxassetid://116859365721104"] = {name = "Shadow Dragon Ducky", prices = {["default"] = 7.6, ["Fly"] = 99.5, ["Ride"] = 34.29, ["Fly|Ride"] = 96.33, ["Neon"] = 38, ["Neon|Fly"] = 122.04, ["Neon|Ride"] = 70.94, ["Neon|Fly|Ride"] = 187.68, ["Mega"] = 199.5, ["Mega|Fly"] = 887.71, ["Mega|Ride"] = 303.81, ["Mega|Fly|Ride"] = 331.85}},
    ["rbxassetid://6060991084"] = {name = "Musk Ox", prices = {["default"] = 6.34, ["Ride"] = 19.69, ["Fly|Ride"] = 63.36, ["Neon"] = 45.82, ["Neon|Ride"] = 74.11, ["Neon|Fly|Ride"] = 141.87, ["Mega"] = 330.28, ["Mega|Ride"] = 341.93, ["Mega|Fly|Ride"] = 353.58}},
    ["rbxassetid://119284351481681"] = {name = "Violet Friend", prices = {["default"] = 3.29, ["Neon"] = 11.42, ["Mega"] = 41.56, ["Mega|Ride"] = 110.25, ["Mega|Fly|Ride"] = 511.88}},
    ["rbxassetid://10971808356"] = {name = "Basilisk", prices = {["default"] = 2.1, ["Fly"] = 51.19, ["Ride"] = 15.81, ["Fly|Ride"] = 55.13, ["Neon"] = 13.71, ["Neon|Ride"] = 26.25, ["Mega"] = 197.97, ["Mega|Ride"] = 136.83}},
    ["rbxassetid://3744706727"] = {name = "Platypus", prices = {["default"] = 107.52, ["Ride"] = 122.06, ["Fly|Ride"] = 212.63, ["Neon"] = 498.6, ["Neon|Ride"] = 539.44, ["Neon|Fly|Ride"] = 454.93, ["Mega"] = 4104.42, ["Mega|Fly|Ride"] = 3386.34}},
    ["rbxassetid://12480556316"] = {name = "Black Macaque", prices = {["default"] = 45.53, ["Ride"] = 210, ["Neon"] = 141.87, ["Mega|Ride"] = 563.16, ["Mega|Fly|Ride"] = 952.71}},
    ["rbxassetid://4849941000"] = {name = "Dalmatian", prices = {["default"] = 2399.76, ["Fly"] = 2530.17, ["Ride"] = 1995, ["Fly|Ride"] = 2046.19, ["Neon"] = 12702.69, ["Neon|Fly|Ride"] = 5646.35, ["Mega|Fly|Ride"] = 19772.03}},
    ["rbxassetid://139319822015938"] = {name = "Sea Skeleton Panda", prices = {["default"] = 2.1, ["Fly"] = 65625, ["Ride"] = 22.32, ["Fly|Ride"] = 65.63, ["Neon"] = 10.49, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 48.86, ["Neon|Fly|Ride"] = 185.27, ["Mega"] = 60.35, ["Mega|Fly"] = 282.65, ["Mega|Ride"] = 105.88, ["Mega|Fly|Ride"] = 282.65}},
    ["rbxassetid://104838807480936"] = {name = "Winter Fawn", prices = {["default"] = 3.94, ["Ride"] = 31.75, ["Neon"] = 10.49, ["Neon|Ride"] = 31.5, ["Neon|Fly|Ride"] = 88.94, ["Mega"] = 81.38, ["Mega|Ride"] = 117.51, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://100705885132301"] = {name = "Cabbit", prices = {["default"] = 1311.18, ["Fly"] = 1467.87, ["Ride"] = 1312.5, ["Fly|Ride"] = 1443.74, ["Neon"] = 5645.67, ["Neon|Ride"] = 4713.07, ["Neon|Fly|Ride"] = 4896.8, ["Mega|Ride"] = 16020.2, ["Mega|Fly|Ride"] = 12651.19}},
    ["rbxassetid://12480406935"] = {name = "Binturong", prices = {["default"] = 52.45, ["Ride"] = 74.82, ["Fly|Ride"] = 296.47, ["Neon"] = 450.4, ["Neon|Ride"] = 846.86, ["Neon|Fly|Ride"] = 1064.88, ["Mega"] = 1058.57, ["Mega|Ride"] = 1129.49, ["Mega|Fly|Ride"] = 683.82}},
    ["rbxassetid://73245262062822"] = {name = "Prism Snake", prices = {["default"] = 2.1, ["Ride"] = 38.12, ["Fly|Ride"] = 141.84, ["Neon"] = 9, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 113.29, ["Mega"] = 135.52, ["Mega|Ride"] = 277.36, ["Mega|Fly|Ride"] = 364.23}},
    ["rbxassetid://113717425344888"] = {name = "Magpie", prices = {["default"] = 2.1, ["Neon"] = 3.59, ["Neon|Fly"] = 59.3, ["Neon|Ride"] = 32.82, ["Mega"] = 19.29}},
    ["rbxassetid://10318105900"] = {name = "Purple Butterfly", prices = {["default"] = 64.86, ["Ride"] = 137.62, ["Neon"] = 610.03, ["Neon|Fly|Ride"] = 973.88, ["Mega"] = 8468.46, ["Mega|Fly|Ride"] = 2682.4}},
    ["rbxassetid://95049698731940"] = {name = "Throwback Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15503941919"] = {name = "Arctic Hare", prices = {["default"] = 2.1, ["Ride"] = 70.92, ["Neon"] = 9.19, ["Neon|Ride"] = 41.29, ["Neon|Fly|Ride"] = 84.71, ["Mega"] = 84.68, ["Mega|Ride"] = 99.52, ["Mega|Fly|Ride"] = 380.82}},
    ["rbxassetid://10274421272"] = {name = "Royal Corgi", prices = {["default"] = 111.57, ["Ride"] = 190.32, ["Fly|Ride"] = 190.53, ["Neon"] = 525.06, ["Neon|Ride"] = 421.32, ["Neon|Fly|Ride"] = 459.38, ["Mega"] = 3017.44, ["Mega|Ride"] = 2493.75}},
    ["rbxassetid://13978968837"] = {name = "Bird of Paradise", prices = {["default"] = 7.23, ["Fly"] = 98.44, ["Ride"] = 24.36, ["Neon"] = 18.38, ["Neon|Ride"] = 70.35, ["Mega"] = 110.25, ["Mega|Ride"] = 152.79, ["Mega|Fly|Ride"] = 210.67}},
    ["rbxassetid://3261465850"] = {name = "Pink Cat", prices = {["default"] = 262.5, ["Ride"] = 288.75, ["Fly|Ride"] = 378, ["Neon|Ride"] = 1026.82, ["Neon|Fly|Ride"] = 1036.88, ["Mega|Fly|Ride"] = 4180.81}},
    ["rbxassetid://8969010905"] = {name = "Red Fox", prices = {["default"] = 3.82, ["Fly"] = 32.8, ["Ride"] = 24.91, ["Fly|Ride"] = 44.47, ["Neon"] = 15.73, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 130.22, ["Mega"] = 168.32, ["Mega|Ride"] = 136.83, ["Mega|Fly|Ride"] = 301.01}},
    ["rbxassetid://3181728128"] = {name = "Red Panda", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 14.43, ["Fly|Ride"] = 37.99, ["Neon"] = 2.93, ["Neon|Fly"] = 38.07, ["Neon|Ride"] = 21.19, ["Neon|Fly|Ride"] = 53.76, ["Mega"] = 36.74, ["Mega|Fly"] = 49.81, ["Mega|Ride"] = 61.69, ["Mega|Fly|Ride"] = 122.06}},
    ["rbxassetid://13077769577"] = {name = "Pelican", prices = {["default"] = 984.38, ["Ride"] = 988.59, ["Fly|Ride"] = 1170.63, ["Neon"] = 4408.66, ["Neon|Fly|Ride"] = 6081.37, ["Mega|Fly|Ride"] = 17190.97}},
    ["rbxassetid://115281603518501"] = {name = "DJ Snooze", prices = {["default"] = 3.61, ["Ride"] = 70.92, ["Neon"] = 31.03, ["Mega"] = 152.79, ["Mega|Ride"] = 192.71, ["Mega|Fly|Ride"] = 302.54}},
    ["rbxassetid://111847888001946"] = {name = "Choco Penguin", prices = {["default"] = 5.25, ["Fly"] = 33.88, ["Ride"] = 30.79, ["Fly|Ride"] = 105, ["Neon"] = 24.94, ["Neon|Fly"] = 52.5, ["Neon|Ride"] = 49.88, ["Neon|Fly|Ride"] = 104.98, ["Mega"] = 206.07, ["Mega|Ride"] = 152.25, ["Mega|Fly|Ride"] = 270.31}},
    ["rbxassetid://4621220487"] = {name = "Panda", prices = {["default"] = 34.13, ["Fly"] = 42, ["Ride"] = 36.71, ["Fly|Ride"] = 80.16, ["Neon"] = 203.23, ["Neon|Fly"] = 12600, ["Neon|Ride"] = 204.75, ["Neon|Fly|Ride"] = 216.82, ["Mega|Fly|Ride"] = 1666.18}},
    ["rbxassetid://12917347184"] = {name = "Flower Power Duckling", prices = {["default"] = 13.09, ["Fly"] = 65.63, ["Ride"] = 27.39, ["Fly|Ride"] = 70.92, ["Neon"] = 52.48, ["Neon|Ride"] = 74.87, ["Neon|Fly|Ride"] = 120.68, ["Mega"] = 423.45, ["Mega|Ride"] = 385.33, ["Mega|Fly|Ride"] = 403.36}},
    ["rbxassetid://93775555430694"] = {name = "Pumpkin Friend", prices = {["default"] = 31.5, ["Fly"] = 91.88, ["Ride"] = 105.88, ["Fly|Ride"] = 502.69, ["Neon"] = 91.25, ["Neon|Fly"] = 127.03, ["Neon|Ride"] = 124.92, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 1050, ["Mega|Ride"] = 603.75, ["Mega|Fly|Ride"] = 777}},
    ["rbxassetid://83317902236850"] = {name = "Kakapo", prices = {["default"] = 2.1, ["Ride"] = 42.36, ["Fly|Ride"] = 152.81, ["Neon"] = 2.1, ["Neon|Ride"] = 90.08, ["Mega"] = 15.75, ["Mega|Ride"] = 108.94, ["Mega|Fly|Ride"] = 141.87}},
    ["rbxassetid://5862774043"] = {name = "Ghost Bunny", prices = {["default"] = 44.47, ["Fly"] = 45.62, ["Ride"] = 39.38, ["Fly|Ride"] = 84.69, ["Neon"] = 350.06, ["Neon|Fly"] = 288.75, ["Neon|Ride"] = 250.69, ["Neon|Fly|Ride"] = 254.06, ["Mega"] = 3387.4, ["Mega|Ride"] = 2117.13, ["Mega|Fly|Ride"] = 760.47}},
    ["rbxassetid://10639131895"] = {name = "Spider Crab", prices = {["default"] = 2.1, ["Fly"] = 740.01, ["Ride"] = 18.51, ["Fly|Ride"] = 105, ["Neon"] = 19.69}},
    ["rbxassetid://10193736072"] = {name = "Red Crowned Crane", prices = {["default"] = 2.1, ["Fly"] = 48.57, ["Ride"] = 15.84, ["Fly|Ride"] = 39.38, ["Neon"] = 27.39, ["Neon|Fly"] = 196.88, ["Neon|Ride"] = 38.78, ["Mega"] = 538.97}},
    ["rbxassetid://13804047294"] = {name = "Arctic Tern", prices = {["default"] = 2.1, ["Ride"] = 32.82, ["Neon"] = 21, ["Neon|Fly|Ride"] = 550.46, ["Mega"] = 210}},
    ["rbxassetid://14883937353"] = {name = "Ghost Dog", prices = {["default"] = 18.53, ["Fly"] = 179.87, ["Ride"] = 38.78, ["Fly|Ride"] = 529.24, ["Neon"] = 92.11, ["Neon|Ride"] = 168, ["Neon|Fly|Ride"] = 325, ["Mega"] = 612.92, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 528.94}},
    ["rbxassetid://103241919688695"] = {name = "2025 Birthday Butterfly", prices = {["default"] = 7.87, ["Neon"] = 26.25, ["Neon|Ride"] = 84.71, ["Mega"] = 136.32, ["Mega|Ride"] = 127.03, ["Mega|Fly|Ride"] = 211.74}},
    ["rbxassetid://86594144838863"] = {name = "Tree Frog", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 2.1, ["Neon|Ride"] = 23.63, ["Mega"] = 11.74, ["Mega|Fly|Ride"] = 124.92}},
    ["rbxassetid://99048375832409"] = {name = "Shih Tzu", prices = {["default"] = 2.1, ["Fly"] = 34.13, ["Ride"] = 20.12, ["Neon"] = 2.1, ["Neon|Ride"] = 30.18, ["Neon|Fly|Ride"] = 133.34, ["Mega"] = 11.75, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 125.98}},
    ["rbxassetid://6998403122"] = {name = "Kirin", prices = {["default"] = 2.1, ["Fly"] = 31.17, ["Ride"] = 15.63, ["Fly|Ride"] = 58.99, ["Neon"] = 9.18, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 72.19, ["Mega"] = 39.25, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 111.57}},
    ["rbxassetid://15930472964"] = {name = "Gila Monster", prices = {["default"] = 2.1, ["Ride"] = 28.88, ["Fly|Ride"] = 5131.01, ["Neon"] = 13.13, ["Mega"] = 262.54, ["Mega|Ride"] = 282.65, ["Mega|Fly|Ride"] = 304.42}},
    ["rbxassetid://5721843144"] = {name = "Dilophosaurus", prices = {["default"] = 2.1, ["Fly"] = 25.41, ["Ride"] = 15.75, ["Fly|Ride"] = 40.68, ["Neon"] = 11.19, ["Neon|Fly"] = 240.3, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 57.15, ["Mega"] = 230.35, ["Mega|Fly|Ride"] = 275.57}},
    ["rbxassetid://109520235810036"] = {name = "Mini Schnauzer", prices = {["default"] = 59.06, ["Fly|Ride"] = 529.24, ["Neon"] = 196.87, ["Neon|Ride"] = 259.88, ["Neon|Fly|Ride"] = 492.19, ["Mega"] = 1412.13, ["Mega|Ride"] = 1050, ["Mega|Fly|Ride"] = 1077.63}},
    ["rbxassetid://3181728229"] = {name = "Snow Cat", prices = {["default"] = 2.1, ["Fly"] = 16.85, ["Ride"] = 15.37, ["Fly|Ride"] = 42, ["Neon"] = 2.1, ["Neon|Fly"] = 20.12, ["Neon|Ride"] = 16.51, ["Neon|Fly|Ride"] = 48.57, ["Mega"] = 26.25, ["Mega|Ride"] = 48.57, ["Mega|Fly|Ride"] = 102.38}},
    ["rbxassetid://4506925747"] = {name = "Wolf", prices = {["default"] = 6.57, ["Fly"] = 57.86, ["Ride"] = 22.82, ["Fly|Ride"] = 68.76, ["Neon"] = 23.3, ["Neon|Fly"] = 84.38, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 301.01, ["Mega|Ride"] = 196.75, ["Mega|Fly|Ride"] = 423.94}},
    ["rbxassetid://5862774473"] = {name = "Albino Bat", prices = {["default"] = 11.82, ["Fly"] = 27.46, ["Ride"] = 17.07, ["Fly|Ride"] = 68.25, ["Neon"] = 57.1, ["Neon|Fly"] = 152.78, ["Neon|Ride"] = 52.45, ["Neon|Fly|Ride"] = 137.63, ["Mega"] = 1270.28, ["Mega|Ride"] = 300.57, ["Mega|Fly|Ride"] = 490.12}},
    ["rbxassetid://14978701751"] = {name = "Scarecrow", prices = {["default"] = 2.1, ["Fly"] = 140.43, ["Ride"] = 39.38, ["Fly|Ride"] = 65.63, ["Neon"] = 10.48, ["Neon|Fly"] = 76.39, ["Neon|Ride"] = 52.95, ["Neon|Fly|Ride"] = 228.03, ["Mega"] = 177.19, ["Mega|Ride"] = 175.88, ["Mega|Fly|Ride"] = 421.32}},
    ["rbxassetid://10235589000"] = {name = "Corgi", prices = {["default"] = 2.1, ["Fly"] = 16.94, ["Ride"] = 15.57, ["Fly|Ride"] = 70.88, ["Neon"] = 2.63, ["Neon|Fly"] = 60.9, ["Neon|Ride"] = 15.89, ["Neon|Fly|Ride"] = 50.96, ["Mega"] = 38.06, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 61.71, ["Mega|Fly|Ride"] = 113.29}},
    ["rbxassetid://103710623311342"] = {name = "Ghost Chick", prices = {["default"] = 2.1, ["Ride"] = 27.67, ["Neon"] = 14.63, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 211.74, ["Mega"] = 91.88, ["Mega|Fly"] = 735, ["Mega|Ride"] = 131.28, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://4440866423"] = {name = "Cow", prices = {["default"] = 1166.96, ["Fly"] = 1168.13, ["Ride"] = 1171.27, ["Fly|Ride"] = 1181.25, ["Neon|Fly"] = 3306.21, ["Neon|Ride"] = 3496.74, ["Neon|Fly|Ride"] = 2823.19, ["Mega|Fly|Ride"] = 8963.33}},
    ["rbxassetid://15093139154"] = {name = "Slime", prices = {["default"] = 67.76, ["Ride"] = 109.04, ["Neon"] = 257.25, ["Neon|Ride"] = 319.25, ["Neon|Fly|Ride"] = 459.38, ["Mega"] = 3147.38, ["Mega|Ride"] = 1316.86, ["Mega|Fly|Ride"] = 1327.45}},
    ["rbxassetid://82170828935980"] = {name = "Dracula Fish", prices = {["default"] = 2.1, ["Fly"] = 63.5, ["Ride"] = 70.92, ["Fly|Ride"] = 152.81, ["Neon"] = 3.92, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 315, ["Mega"] = 59.3, ["Mega|Fly"] = 196.88, ["Mega|Ride"] = 141.87, ["Mega|Fly|Ride"] = 423.45}},
    ["rbxassetid://11109302289"] = {name = "Zombie Wolf", prices = {["default"] = 35.44, ["Ride"] = 56.44, ["Fly|Ride"] = 141.89, ["Neon"] = 182.44, ["Neon|Fly"] = 196.88, ["Neon|Ride"] = 174.56, ["Neon|Fly|Ride"] = 395.92, ["Mega"] = 2008.9, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 871.5}},
    ["rbxassetid://15369729071"] = {name = "Nutcracker Squirrel", prices = {["default"] = 2.24, ["Ride"] = 24.36, ["Neon"] = 20.98, ["Neon|Ride"] = 76.63, ["Neon|Fly|Ride"] = 141.87, ["Mega"] = 116.82, ["Mega|Ride"] = 148.22, ["Mega|Fly|Ride"] = 312.3}},
    ["rbxassetid://9800792849"] = {name = "Goat", prices = {["default"] = 300.02, ["Fly"] = 324.95, ["Ride"] = 316.32, ["Fly|Ride"] = 406.87, ["Neon|Ride"] = 1326.94, ["Neon|Fly|Ride"] = 1164.42, ["Mega|Fly|Ride"] = 4643.9}},
    ["rbxassetid://12509687499"] = {name = "Banded Palm Civet", prices = {["default"] = 2.1, ["Ride"] = 52.5, ["Fly|Ride"] = 182.45, ["Neon"] = 27.39, ["Neon|Ride"] = 93.17, ["Neon|Fly|Ride"] = 141.87, ["Mega"] = 84.71, ["Mega|Fly"] = 282.65, ["Mega|Ride"] = 131.25}},
    ["rbxassetid://10381386150"] = {name = "Rhino Beetle", prices = {["default"] = 2.1, ["Ride"] = 31.5, ["Fly|Ride"] = 45.63, ["Neon"] = 17.07}},
    ["rbxassetid://130734656883878"] = {name = "Merry Mistletroll", prices = {["default"] = 14.44, ["Ride"] = 24.43, ["Neon"] = 76.41, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 236.25, ["Mega|Ride"] = 354.42, ["Mega|Fly|Ride"] = 296.42}},
    ["rbxassetid://15923337068"] = {name = "Oryx", prices = {["default"] = 2.1, ["Ride"] = 42.15, ["Fly|Ride"] = 99.5, ["Neon"] = 15.74, ["Mega"] = 171.5, ["Mega|Ride"] = 211.74}},
    ["rbxassetid://6245080365"] = {name = "Ox", prices = {["default"] = 2.1, ["Fly"] = 15.78, ["Ride"] = 13.11, ["Fly|Ride"] = 42.36, ["Neon"] = 3.83, ["Neon|Fly"] = 29.58, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 138.53, ["Mega"] = 23.63, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 122.81}},
    ["rbxassetid://13810870050"] = {name = "African Wild Dog", prices = {["Ride"] = 5446.88, ["Fly|Ride"] = 4996.69, ["Neon"] = 31752.81, ["Neon|Fly|Ride"] = 20999.99, ["Mega|Fly|Ride"] = 84543.72}},
    ["rbxassetid://12596400214"] = {name = "Goldfish", prices = {["default"] = 16.42, ["Ride"] = 304.56, ["Neon"] = 93.18, ["Neon|Ride"] = 75.17, ["Mega"] = 418.04, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 620.32}},
    ["rbxassetid://4736656915"] = {name = "Australian Kelpie", prices = {["default"] = 2.1, ["Fly"] = 66.14, ["Ride"] = 17.62, ["Fly|Ride"] = 49.73, ["Neon"] = 16.63, ["Neon|Ride"] = 25.41, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 129.98, ["Mega|Ride"] = 127, ["Mega|Fly|Ride"] = 215.96}},
    ["rbxassetid://3743711305"] = {name = "Crocodile", prices = {["default"] = 515.78, ["Fly"] = 840, ["Ride"] = 533.79, ["Fly|Ride"] = 572.6, ["Neon"] = 3281.25, ["Neon|Ride"] = 1378.13, ["Neon|Fly|Ride"] = 1680, ["Mega|Fly|Ride"] = 4713.23}},
    ["rbxassetid://74373220330198"] = {name = "Officer Gibbon", prices = {["default"] = 4.6, ["Ride"] = 17.05, ["Neon"] = 17.07, ["Neon|Ride"] = 291.38, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 103.76, ["Mega|Ride"] = 160.28, ["Mega|Fly|Ride"] = 568.32}},
    ["rbxassetid://18508184138"] = {name = "Peregrine Falcon", prices = {["default"] = 2.45, ["Fly"] = 131.25, ["Ride"] = 141.84, ["Neon"] = 38.12, ["Neon|Ride"] = 184.21, ["Neon|Fly|Ride"] = 14114.81, ["Mega"] = 282.19, ["Mega|Ride"] = 359.52, ["Mega|Fly|Ride"] = 634.09}},
    ["rbxassetid://92389214029179"] = {name = "Kaijunior", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Fly|Ride"] = 76.62, ["Neon"] = 5.25, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 32.87, ["Neon|Fly|Ride"] = 109.05, ["Mega"] = 32.83, ["Mega|Ride"] = 79.37, ["Mega|Fly|Ride"] = 156.02}},
    ["rbxassetid://3409443986"] = {name = "Flamingo", prices = {["default"] = 760.73, ["Ride"] = 694.32, ["Fly|Ride"] = 866.25, ["Neon|Ride"] = 3192.33, ["Neon|Fly|Ride"] = 2296.87, ["Mega|Fly|Ride"] = 8664.86}},
    ["rbxassetid://126933432685319"] = {name = "Cattuccino", prices = {["default"] = 2.1, ["Fly"] = 69.87, ["Ride"] = 57.18, ["Fly|Ride"] = 59.06, ["Neon"] = 16.93, ["Neon|Ride"] = 57.18, ["Neon|Fly|Ride"] = 181.02, ["Mega"] = 90.57, ["Mega|Ride"] = 122.78, ["Mega|Fly|Ride"] = 262.47}},
    ["rbxassetid://11631390464"] = {name = "Ermine", prices = {["default"] = 4.98, ["Fly"] = 70.92, ["Ride"] = 42.34, ["Neon"] = 26.23, ["Neon|Ride"] = 45.61, ["Neon|Fly|Ride"] = 119.64, ["Mega"] = 150.71, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://4708551221"] = {name = "Emu", prices = {["default"] = 2.1, ["Ride"] = 21.69, ["Fly|Ride"] = 45.63, ["Neon"] = 13.13, ["Neon|Ride"] = 25.41, ["Neon|Fly|Ride"] = 82.62, ["Mega"] = 282.76, ["Mega|Ride"] = 150.33, ["Mega|Fly|Ride"] = 228.75}},
    ["rbxassetid://16088266364"] = {name = "Burning Bunny", prices = {["default"] = 27.07, ["Ride"] = 61.69, ["Fly|Ride"] = 423.39, ["Neon"] = 304.45, ["Neon|Fly"] = 353.58, ["Neon|Ride"] = 141.87, ["Mega|Fly|Ride"] = 676.43}},
    ["rbxassetid://80832101513100"] = {name = "2026 Birthday Butterfly", prices = {["default"] = 2.1, ["Fly"] = 118.13, ["Ride"] = 42.36, ["Fly|Ride"] = 282.61, ["Neon"] = 3.82, ["Neon|Fly|Ride"] = 316.52, ["Mega"] = 26.23, ["Mega|Ride"] = 87.76, ["Mega|Fly|Ride"] = 237.04}},
    ["rbxassetid://14639007389"] = {name = "Caterpillar", prices = {["default"] = 483.83, ["Ride"] = 423.39, ["Fly|Ride"] = 578.11, ["Neon"] = 2966.25, ["Neon|Ride"] = 2280.24, ["Neon|Fly|Ride"] = 1975.66, ["Mega|Ride"] = 8892.89, ["Mega|Fly|Ride"] = 7350}},
    ["rbxassetid://82920146813845"] = {name = "Little Lamb", prices = {["default"] = 2.1, ["Ride"] = 45.63, ["Neon"] = 6.45, ["Neon|Ride"] = 107.19, ["Mega"] = 87.83, ["Mega|Ride"] = 169.32, ["Mega|Fly|Ride"] = 795.38}},
    ["rbxassetid://96424154406922"] = {name = "Crimson Cape", prices = {["default"] = 2.1, ["Ride"] = 25.07, ["Neon"] = 2.63, ["Neon|Ride"] = 139.74, ["Neon|Fly|Ride"] = 105.88, ["Mega"] = 38.07, ["Mega|Ride"] = 103.68, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://109008428989602"] = {name = "Pangolin", prices = {["default"] = 2.1, ["Ride"] = 29.33, ["Neon"] = 2.35, ["Neon|Ride"] = 42.36, ["Mega"] = 38.12, ["Mega|Fly"] = 103.76, ["Mega|Ride"] = 74.82, ["Mega|Fly|Ride"] = 230.77}},
    ["rbxassetid://16722909218"] = {name = "Floral Eggy", prices = {["default"] = 2.1, ["Ride"] = 68.25, ["Fly|Ride"] = 105.86, ["Neon"] = 13.11, ["Neon|Ride"] = 42.36}},
    ["rbxassetid://76735046136809"] = {name = "Frostbite Cub", prices = {["default"] = 25.99, ["Fly"] = 152.81, ["Ride"] = 45.93, ["Fly|Ride"] = 137.69, ["Neon"] = 91.86, ["Neon|Fly"] = 423.45, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 309.11, ["Mega"] = 423.23, ["Mega|Ride"] = 392.44, ["Mega|Fly|Ride"] = 524.99}},
    ["rbxassetid://15684947715"] = {name = "Quokka", prices = {["default"] = 14.13, ["Ride"] = 61.64, ["Fly|Ride"] = 211.7, ["Neon"] = 78.68, ["Neon|Ride"] = 152.79, ["Neon|Fly|Ride"] = 269.08, ["Mega"] = 456.22, ["Mega|Ride"] = 480.38, ["Mega|Fly|Ride"] = 456.25}},
    ["rbxassetid://5721843001"] = {name = "Deinonychus", prices = {["default"] = 2.1, ["Fly"] = 28.6, ["Ride"] = 14.33, ["Fly|Ride"] = 34.13, ["Neon"] = 15.89, ["Neon|Fly"] = 149.37, ["Neon|Ride"] = 27.54, ["Neon|Fly|Ride"] = 57.75, ["Mega"] = 306.48, ["Mega|Ride"] = 200.63, ["Mega|Fly|Ride"] = 490.88}},
    ["rbxassetid://16999461770"] = {name = "Inmate Capuchin Monkey", prices = {["default"] = 12.55, ["Ride"] = 30.86, ["Neon"] = 205.34, ["Mega"] = 282.65, ["Mega|Ride"] = 706.07, ["Mega|Fly|Ride"] = 502.8}},
    ["rbxassetid://119664699815373"] = {name = "Frozen Penguin", prices = {["default"] = 2.1, ["Fly"] = 262.5, ["Ride"] = 21, ["Fly|Ride"] = 262.24, ["Neon"] = 7.12, ["Neon|Ride"] = 26.23, ["Mega"] = 53.6, ["Mega|Ride"] = 107.99, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://5067924307"] = {name = "Business Monkey", prices = {["default"] = 23.61, ["Fly"] = 141.84, ["Ride"] = 26.22, ["Fly|Ride"] = 64.97, ["Neon"] = 117.5, ["Neon|Ride"] = 131.24, ["Neon|Fly|Ride"] = 303.75, ["Mega"] = 1050, ["Mega|Ride"] = 565.29, ["Mega|Fly|Ride"] = 517.63}},
    ["rbxassetid://126192643157832"] = {name = "Manta Ray", prices = {["default"] = 56.81, ["Neon"] = 134.24, ["Neon|Ride"] = 141.87, ["Mega"] = 410.74, ["Mega|Ride"] = 1975.29, ["Mega|Fly|Ride"] = 635.15}},
    ["rbxassetid://4440866911"] = {name = "Silly Duck", prices = {["default"] = 45.92, ["Fly"] = 65.63, ["Ride"] = 89.06, ["Fly|Ride"] = 154.54, ["Neon"] = 309.99, ["Neon|Fly"] = 425.56, ["Neon|Ride"] = 330.28, ["Neon|Fly|Ride"] = 565.29, ["Mega"] = 1269.22, ["Mega|Ride"] = 1493.64, ["Mega|Fly|Ride"] = 1259.7}},
    ["rbxassetid://110544962124445"] = {name = "Cake Friend", prices = {["default"] = 78.75, ["Ride"] = 117.5, ["Neon"] = 240.3, ["Neon|Ride"] = 304.42, ["Neon|Fly|Ride"] = 423.45, ["Mega"] = 627.66, ["Mega|Ride"] = 695.92, ["Mega|Fly|Ride"] = 706.07}},
    ["rbxassetid://16127157068"] = {name = "Rice Cake Rabbit", prices = {["default"] = 17.04, ["Ride"] = 93.76, ["Neon"] = 82.69, ["Neon|Ride"] = 131.25, ["Mega"] = 1050, ["Mega|Ride"] = 409.68, ["Mega|Fly|Ride"] = 565.29}},
    ["rbxassetid://7734900613"] = {name = "Halloween Evil Dachshund", prices = {["default"] = 7.87, ["Fly"] = 55.12, ["Ride"] = 18.69, ["Fly|Ride"] = 104.99, ["Neon"] = 63.35, ["Neon|Fly"] = 420, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 211.74, ["Mega"] = 480.59, ["Mega|Ride"] = 380.63, ["Mega|Fly|Ride"] = 439.32}},
    ["rbxassetid://9664282145"] = {name = "Robot", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 15.63, ["Fly|Ride"] = 45.94, ["Neon"] = 2.63, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 68.45, ["Mega"] = 42.36, ["Mega|Ride"] = 80.07, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://3261465791"] = {name = "Pink Egg", prices = {["default"] = 1050}},
    ["rbxassetid://126725051633301"] = {name = "Headless Horse", prices = {["default"] = 31.13, ["Ride"] = 68.42, ["Fly|Ride"] = 210, ["Neon"] = 76.43, ["Neon|Ride"] = 107.23, ["Neon|Fly|Ride"] = 318.1, ["Mega"] = 393.75, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 460.69}},
    ["rbxassetid://88554799028713"] = {name = "Sneak Weasel", prices = {["default"] = 2.1, ["Ride"] = 56.44, ["Neon"] = 2.63, ["Neon|Ride"] = 30.91, ["Neon|Fly|Ride"] = 391.69, ["Mega"] = 27.49, ["Mega|Ride"] = 72.62}},
    ["rbxassetid://14639008203"] = {name = "English Sheepdog", prices = {["default"] = 31.48, ["Ride"] = 70.52, ["Fly|Ride"] = 196.88, ["Neon"] = 133.88, ["Neon|Ride"] = 228.03, ["Neon|Fly|Ride"] = 544.69, ["Mega"] = 548.35, ["Mega|Ride"] = 565.29, ["Mega|Fly|Ride"] = 663.74}},
    ["rbxassetid://133131190079833"] = {name = "Oakee", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 20.11, ["Mega|Ride"] = 100.44}},
    ["rbxassetid://79856043024325"] = {name = "Chestnut Glyptodon", prices = {["default"] = 2.1, ["Neon"] = 3.94, ["Mega"] = 31.77, ["Mega|Ride"] = 127.03, ["Mega|Fly|Ride"] = 367.33}},
    ["rbxassetid://12720028898"] = {name = "Hare", prices = {["default"] = 133.39, ["Fly"] = 152.81, ["Ride"] = 162, ["Fly|Ride"] = 262.5, ["Neon"] = 408.19, ["Neon|Ride"] = 538.58, ["Neon|Fly|Ride"] = 568.4, ["Mega"] = 2119.24, ["Mega|Ride"] = 2062.08, ["Mega|Fly|Ride"] = 1837.5}},
    ["rbxassetid://16897788024"] = {name = "Capuchin Monkey", prices = {["default"] = 2.1, ["Fly"] = 103.69, ["Ride"] = 28.53, ["Fly|Ride"] = 152.81, ["Neon"] = 6.57, ["Neon|Ride"] = 32.81, ["Neon|Fly|Ride"] = 141.87, ["Mega"] = 91.05, ["Mega|Ride"] = 163.04, ["Mega|Fly|Ride"] = 282.65}},
    ["rbxassetid://121639546210522"] = {name = "Amber Butterfly", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Fly|Ride"] = 86.62, ["Neon"] = 3.93, ["Neon|Ride"] = 27.54, ["Neon|Fly|Ride"] = 105.88, ["Mega"] = 35.44, ["Mega|Fly"] = 76.22, ["Mega|Ride"] = 102.64, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://79005166120532"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Neon"] = 4.57, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 30.87, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 26.25, ["Mega|Ride"] = 70.38, ["Mega|Fly|Ride"] = 272.62}},
    ["rbxassetid://138741319376538"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 144.38, ["Ride"] = 91.87, ["Neon"] = 4.02, ["Neon|Ride"] = 70.94, ["Mega"] = 37.07, ["Mega|Ride"] = 262.5}},
    ["rbxassetid://133558151150234"] = {name = "Black Widow", prices = {["default"] = 25.45, ["Ride"] = 86.81, ["Fly|Ride"] = 304.45, ["Neon"] = 281.65, ["Neon|Ride"] = 312.3, ["Neon|Fly|Ride"] = 695.63, ["Mega"] = 760.47, ["Mega|Ride"] = 1053.28, ["Mega|Fly|Ride"] = 837.34}},
    ["rbxassetid://122945704087152"] = {name = "Chilling Spider", prices = {["default"] = 2.1, ["Ride"] = 42, ["Neon"] = 13.13, ["Neon|Ride"] = 76.41, ["Neon|Fly|Ride"] = 451.5, ["Mega"] = 119.17, ["Mega|Ride"] = 122}},
    ["rbxassetid://1373237029"] = {name = "Big Head Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://2657668946"] = {name = "Cure All Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://1373237971"] = {name = "Grow Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4315743582"] = {name = "Honey Badger", prices = {["default"] = 301.87, ["Ride"] = 341.25, ["Fly|Ride"] = 473.21, ["Neon"] = 1849.31, ["Neon|Ride"] = 1905.42, ["Neon|Fly|Ride"] = 3175.69, ["Mega|Fly|Ride"] = 3543.75}},
    ["rbxassetid://1373208271"] = {name = "Hyperspeed Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4047157976"] = {name = "Fly Potion", prices = {["default"] = 68.25}},
    ["rbxassetid://3342628435"] = {name = "Ride Potion", prices = {["default"] = 37.94}},
    ["rbxassetid://1509389697"] = {name = "Adopt Me Boy Scooter", prices = {["default"] = 22.31}},
    ["rbxassetid://1509384540"] = {name = "Adopt Me Girl Scooter", prices = {["default"] = 20.37}},
    ["rbxassetid://1256627798"] = {name = "Adopt Me Snowboard 1", prices = {["default"] = 72.19}},
    ["rbxassetid://1256627585"] = {name = "Adopt Me Snowboard 2", prices = {["default"] = 59.07}},
    ["rbxassetid://2782643682"] = {name = "Axel", prices = {["default"] = 5.25}},
    ["rbxassetid://3009779146"] = {name = "Banana Car", prices = {["default"] = 7.23}},
    ["rbxassetid://1306904296"] = {name = "Bathtub", prices = {["default"] = 214.39}},
    ["rbxassetid://1307341557"] = {name = "Bethink Skateboard", prices = {["default"] = 11.02}},
    ["rbxassetid://908269395"] = {name = "Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://1509319125"] = {name = "Black Scooter", prices = {["default"] = 45.64}},
    ["rbxassetid://1306898658"] = {name = "Black Skateboard", prices = {["default"] = 8.39}},
    ["rbxassetid://1256625297"] = {name = "Black Snowboard", prices = {["default"] = 7.88}},
    ["rbxassetid://1266478264"] = {name = "Blue Neon Snowboard", prices = {["default"] = 918.75}},
    ["rbxassetid://4800244517"] = {name = "Blue Rider", prices = {["default"] = 2.1}},
    ["rbxassetid://1509318734"] = {name = "Blue Scooter", prices = {["default"] = 7.88}},
    ["rbxassetid://1306898360"] = {name = "Blue Skateboard", prices = {["default"] = 6.46}},
    ["rbxassetid://1256625905"] = {name = "Blue Snowboard", prices = {["default"] = 10.19}},
    ["rbxassetid://7165481985"] = {name = "Bubble Car", prices = {["default"] = 4.66}},
    ["rbxassetid://12115176522"] = {name = "Toxic Barrel", prices = {["default"] = 13.01}},
    ["rbxassetid://2657667116"] = {name = "Bunny Carriage", prices = {["default"] = 989.04}},
    ["rbxassetid://6475610034"] = {name = "Butterfly Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264167"] = {name = "Camper Van", prices = {["default"] = 2.1}},
    ["rbxassetid://2758237053"] = {name = "Car", prices = {["default"] = 2.1}},
    ["rbxassetid://14465252948"] = {name = "Super Jetpack", prices = {["default"] = 656.24}},
    ["rbxassetid://4754697599"] = {name = "Choo Choo Train", prices = {["default"] = 13.12}},
    ["rbxassetid://2408035766"] = {name = "Cloud", prices = {["default"] = 1370.03}},
    ["rbxassetid://5057099424"] = {name = "Clown Car", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099515"] = {name = "Clown Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2860616529"] = {name = "Convertible", prices = {["default"] = 57.75}},
    ["rbxassetid://4470750671"] = {name = "Cookie Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8203695278"] = {name = "Snowmobile", prices = {["default"] = 2.63}},
    ["rbxassetid://8243269978"] = {name = "Zamboni", prices = {["default"] = 2.1}},
    ["rbxassetid://1509385561"] = {name = "Cupcake Scooter", prices = {["default"] = 14.44}},
    ["rbxassetid://4822522305"] = {name = "Daisy Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8517689681"] = {name = "Landsailer", prices = {["default"] = 2.1}},
    ["rbxassetid://8566306089"] = {name = "Trireme", prices = {["default"] = 2.1}},
    ["rbxassetid://6504033614"] = {name = "Dino Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://1512774745"] = {name = "Doge Scooter", prices = {["default"] = 23.63}},
    ["rbxassetid://1307341942"] = {name = "Doge Skateboard", prices = {["default"] = 39.34}},
    ["rbxassetid://3486906742"] = {name = "Dogmobile", prices = {["default"] = 44.63}},
    ["rbxassetid://2880427418"] = {name = "Donut Cycle", prices = {["default"] = 24.75}},
    ["rbxassetid://3486907843"] = {name = "Donut Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2782643731"] = {name = "Douglas", prices = {["default"] = 5.25}},
    ["rbxassetid://1509391407"] = {name = "Duck Scooter", prices = {["default"] = 34.99}},
    ["rbxassetid://9291032374"] = {name = "Egg Delivery Machine", prices = {["default"] = 6.07}},
    ["rbxassetid://1509377123"] = {name = "Emoji Scooter", prices = {["default"] = 18.34}},
    ["rbxassetid://9973767611"] = {name = "Harvest Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://9973768669"] = {name = "Tractor", prices = {["default"] = 2.1}},
    ["rbxassetid://1307341332"] = {name = "Fidget Skateboard", prices = {["default"] = 15.72}},
    ["rbxassetid://1306904101"] = {name = "Fissy Skateboard", prices = {["default"] = 28.29}},
    ["rbxassetid://4823285384"] = {name = "Flower Wagon", prices = {["default"] = 6.57}},
    ["rbxassetid://7475653998"] = {name = "Fossil Paw Helicopter", prices = {["default"] = 2.61}},
    ["rbxassetid://9406027381"] = {name = "Starter Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://6475609765"] = {name = "Futuristic Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291832"] = {name = "Ghost Vehicle", prices = {["default"] = 1482}},
    ["rbxassetid://10905638416"] = {name = "Ancient Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760422"] = {name = "Bat Face Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://10919870588"] = {name = "Dapper Friend Carrier", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760559"] = {name = "Dirt Bike Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10967588257"] = {name = "Hot Tub Muscle Car", prices = {["default"] = 77.44}},
    ["rbxassetid://10905207734"] = {name = "Soapy Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9037078630"] = {name = "Horse And Carriage", prices = {["default"] = 221.82}},
    ["rbxassetid://10913434990"] = {name = "Unstable Triangle Car", prices = {["default"] = 6.5}},
    ["rbxassetid://8979306571"] = {name = "Wizard Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1512770654"] = {name = "Glass Scooter", prices = {["default"] = 9.19}},
    ["rbxassetid://1306903971"] = {name = "Glass Skateboard", prices = {["default"] = 9.17}},
    ["rbxassetid://1256627375"] = {name = "Glass Snowboard", prices = {["default"] = 41.99}},
    ["rbxassetid://1064481531"] = {name = "GoKart", prices = {["default"] = 164.07}},
    ["rbxassetid://1509326491"] = {name = "Gold Scooter", prices = {["default"] = 10.4}},
    ["rbxassetid://1306902802"] = {name = "Gold Skateboard", prices = {["default"] = 10.01}},
    ["rbxassetid://1265129435"] = {name = "Gold Snowboard", prices = {["default"] = 565.29}},
    ["rbxassetid://12519249137"] = {name = "Bumper Car", prices = {["default"] = 2.1}},
    ["rbxassetid://12519249424"] = {name = "Circus Ball Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265134428"] = {name = "Green Neon Snowboard", prices = {["default"] = 11406.21}},
    ["rbxassetid://7839195952"] = {name = "Halloween Black Ponycycle", prices = {["default"] = 14.42}},
    ["rbxassetid://11119263404"] = {name = "Headless Horseman's Biplane", prices = {["default"] = 3.93}},
    ["rbxassetid://10920073281"] = {name = "Throwing Knife Target", prices = {["default"] = 2.1}},
    ["rbxassetid://10920073157"] = {name = "Shadow Rider", prices = {["default"] = 14.44}},
    ["rbxassetid://11125166616"] = {name = "Unicorn Zombie Ponycycle", prices = {["default"] = 6.56}},
    ["rbxassetid://2848331544"] = {name = "Heart Hoverboard", prices = {["default"] = 3.29}},
    ["rbxassetid://2657670919"] = {name = "Horse Cycle", prices = {["default"] = 282.65}},
    ["rbxassetid://3163531592"] = {name = "Traveling House", prices = {["default"] = 113.29}},
    ["rbxassetid://4382798606"] = {name = "Hoverboard", prices = {["default"] = 9.17}},
    ["rbxassetid://6475613264"] = {name = "Hovercar", prices = {["default"] = 3.94}},
    ["rbxassetid://4797807001"] = {name = "Human Bubble", prices = {["default"] = 2.1}},
    ["rbxassetid://4588192578"] = {name = "Ice Cream Truck", prices = {["default"] = 16.56}},
    ["rbxassetid://4470749585"] = {name = "Ice Queen Sleigh", prices = {["default"] = 2.1}},
    ["rbxassetid://1509333762"] = {name = "Ice Scooter", prices = {["default"] = 8.86}},
    ["rbxassetid://1265129203"] = {name = "Ice Snowboard", prices = {["default"] = 700.79}},
    ["rbxassetid://6504033516"] = {name = "Imagination Box", prices = {["default"] = 3.56}},
    ["rbxassetid://10619155042"] = {name = "Street Racer", prices = {["default"] = 15.73}},
    ["rbxassetid://2749267159"] = {name = "Limo", prices = {["default"] = 2.1}},
    ["rbxassetid://8665606953"] = {name = "Dragon Train", prices = {["default"] = 91.87}},
    ["rbxassetid://11758583286"] = {name = "Crescent Moon Car", prices = {["default"] = 216.07}},
    ["rbxassetid://6276452323"] = {name = "Lunar Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://7165482478"] = {name = "Magical Girl Car", prices = {["default"] = 7.23}},
    ["rbxassetid://7368045552"] = {name = "Magical Princess Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1306902978"] = {name = "Melon Skateboard", prices = {["default"] = 23.23}},
    ["rbxassetid://3009779540"] = {name = "Monocycle", prices = {["default"] = 38.8}},
    ["rbxassetid://1512742703"] = {name = "Mono-Moped", prices = {["default"] = 65.62}},
    ["rbxassetid://2758236960"] = {name = "Moped", prices = {["default"] = 21}},
    ["rbxassetid://2758237011"] = {name = "Motorcycle", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264226"] = {name = "Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://1306911569"] = {name = "Neon Black Skateboard", prices = {["default"] = 1065.46}},
    ["rbxassetid://1509338320"] = {name = "Neon Blue Scooter", prices = {["default"] = 42}},
    ["rbxassetid://1306907175"] = {name = "Neon Blue Skateboard", prices = {["default"] = 81.38}},
    ["rbxassetid://1509342200"] = {name = "Neon Green Scooter", prices = {["default"] = 31.5}},
    ["rbxassetid://1306907671"] = {name = "Neon Green Skateboard", prices = {["default"] = 32.8}},
    ["rbxassetid://1509338451"] = {name = "Neon Orange Scooter", prices = {["default"] = 23.63}},
    ["rbxassetid://1306907450"] = {name = "Neon Orange Skateboard", prices = {["default"] = 24.68}},
    ["rbxassetid://1509339156"] = {name = "Neon Pink Scooter", prices = {["default"] = 103.69}},
    ["rbxassetid://1306911771"] = {name = "Neon Pink Skateboard", prices = {["default"] = 229.69}},
    ["rbxassetid://1509341495"] = {name = "Neon Red Scooter", prices = {["default"] = 28.85}},
    ["rbxassetid://1306907886"] = {name = "Neon Red Skateboard", prices = {["default"] = 42}},
    ["rbxassetid://1256625563"] = {name = "Orange Neon Snowboard", prices = {["default"] = 35.44}},
    ["rbxassetid://1509340494"] = {name = "Neon White Scooter", prices = {["default"] = 43.32}},
    ["rbxassetid://1309919907"] = {name = "Neon White Skateboard", prices = {["default"] = 56.59}},
    ["rbxassetid://2860616613"] = {name = "Offroader", prices = {["default"] = 2.1}},
    ["rbxassetid://1265130049"] = {name = "Pink Neon Snowboard", prices = {["default"] = 5197.5}},
    ["rbxassetid://1509329807"] = {name = "Pink Scooter", prices = {["default"] = 7.66}},
    ["rbxassetid://1306898507"] = {name = "Pink Skateboard", prices = {["default"] = 7.74}},
    ["rbxassetid://4361545125"] = {name = "Pizza Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://7368040075"] = {name = "Plant Powered Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9837424665"] = {name = "Rainbow Trail Magic Carpet", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601262"] = {name = "Prince Carriage", prices = {["default"] = 5.25}},
    ["rbxassetid://2854601314"] = {name = "Princess Carriage", prices = {["default"] = 35.44}},
    ["rbxassetid://4115248893"] = {name = "Pumpkin Carriage", prices = {["default"] = 43.32}},
    ["rbxassetid://7475654312"] = {name = "Racing Monoplane", prices = {["default"] = 2.1}},
    ["rbxassetid://10967874847"] = {name = "Galleon", prices = {["default"] = 11.42}},
    ["rbxassetid://10967808228"] = {name = "Old Sail Boat", prices = {["default"] = 2.63}},
    ["rbxassetid://8481992442"] = {name = "RGB Monster Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992324"] = {name = "RGB UFO", prices = {["default"] = 2.63}},
    ["rbxassetid://5882026006"] = {name = "Ribcage Carriage", prices = {["default"] = 5.8}},
    ["rbxassetid://1265128894"] = {name = "Roblox Snowboard", prices = {["default"] = 590.61}},
    ["rbxassetid://4797807111"] = {name = "Rocket Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://7368052482"] = {name = "Rocket Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://1257419042"] = {name = "Rocket Sled", prices = {["default"] = 1128.16}},
    ["rbxassetid://4564588042"] = {name = "Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601162"] = {name = "Royal Carriage", prices = {["default"] = 11.82}},
    ["rbxassetid://13741294258"] = {name = "Giant Cheetah Mount", prices = {["default"] = 522.38}},
    ["rbxassetid://4470749525"] = {name = "Santa's Sleigh", prices = {["default"] = 6.57}},
    ["rbxassetid://4470749209"] = {name = "Sled", prices = {["default"] = 2.1}},
    ["rbxassetid://9342853829"] = {name = "Snow Plow", prices = {["default"] = 2.1}},
    ["rbxassetid://9343367876"] = {name = "Tundra Exploration Machine", prices = {["default"] = 2.63}},
    ["rbxassetid://1265142495"] = {name = "Snow Snowboard", prices = {["default"] = 325}},
    ["rbxassetid://7165482648"] = {name = "Speedboat", prices = {["default"] = 2.1}},
    ["rbxassetid://12719600101"] = {name = "Daisymobile", prices = {["default"] = 30.76}},
    ["rbxassetid://12792507038"] = {name = "Flower Truck", prices = {["default"] = 156.69}},
    ["rbxassetid://12996592162"] = {name = "Lavender Teapot Carriage", prices = {["default"] = 46.71}},
    ["rbxassetid://12917527253"] = {name = "Rabbit Helicopter", prices = {["default"] = 33.78}},
    ["rbxassetid://12996592079"] = {name = "Rose Petal Carriage", prices = {["default"] = 102.57}},
    ["rbxassetid://12996592010"] = {name = "Royal Crown Carriage", prices = {["default"] = 15.89}},
    ["rbxassetid://6504033423"] = {name = "Squirrel Car", prices = {["default"] = 2.1}},
    ["rbxassetid://6798176757"] = {name = "Standard Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://6797010981"] = {name = "Standard Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10224002323"] = {name = "Emperor's Chariot", prices = {["default"] = 10.49}},
    ["rbxassetid://10202931873"] = {name = "Orchid Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://10202932215"] = {name = "Hovercraft", prices = {["default"] = 2.1}},
    ["rbxassetid://10224209770"] = {name = "Planetary Core Car", prices = {["default"] = 2.1}},
    ["rbxassetid://10203332627"] = {name = "Medieval Wagon", prices = {["default"] = 2.1}},
    ["rbxassetid://13607580379"] = {name = "Beach Buggy", prices = {["default"] = 3.56}},
    ["rbxassetid://13683679951"] = {name = "Crabby Cruiser", prices = {["default"] = 18.36}},
    ["rbxassetid://3579315827"] = {name = "Surfboard", prices = {["default"] = 2.1}},
    ["rbxassetid://3186425945"] = {name = "SUV", prices = {["default"] = 2.63}},
    ["rbxassetid://1614139188"] = {name = "Multi-Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8727492188"] = {name = "Black Cab", prices = {["default"] = 2.1}},
    ["rbxassetid://8727477150"] = {name = "Yellow Taxi Cab", prices = {["default"] = 2.63}},
    ["rbxassetid://2783002443"] = {name = "Tiffany", prices = {["default"] = 23.63}},
    ["rbxassetid://3206264796"] = {name = "Tiny Convertible", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671636"] = {name = "Unicorn Cycle", prices = {["default"] = 203.12}},
    ["rbxassetid://3142180107"] = {name = "Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231299"] = {name = "Bicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506670"] = {name = "Family Car", prices = {["default"] = 2.1}},
    ["rbxassetid://8925104785"] = {name = "Gyrocopter", prices = {["default"] = 52.5}},
    ["rbxassetid://8859231666"] = {name = "Classic Helicopter", prices = {["default"] = 2.1}},
    ["rbxassetid://8860682054"] = {name = "Classic Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231811"] = {name = "Motorbike", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506795"] = {name = "Off-Road Car", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506884"] = {name = "Open Top Speeder", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231943"] = {name = "Classic Airplane", prices = {["default"] = 2.1}},
    ["rbxassetid://9108507006"] = {name = "Sports Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8859232022"] = {name = "Tandem Bicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265135075"] = {name = "White Neon Snowboard", prices = {["default"] = 395.92}},
    ["rbxassetid://1509328859"] = {name = "White Scooter", prices = {["default"] = 10.6}},
    ["rbxassetid://1306898856"] = {name = "White Skateboard", prices = {["default"] = 6.55}},
    ["rbxassetid://1256624956"] = {name = "White Snowboard", prices = {["default"] = 7.65}},
    ["rbxassetid://7165482807"] = {name = "Wing Trunk Car", prices = {["default"] = 13.13}},
    ["rbxassetid://8080952782"] = {name = "Festive Deliveries Present Truck", prices = {["default"] = 10.5}},
    ["rbxassetid://8190703270"] = {name = "Festive Deliveries Sleigh", prices = {["default"] = 3.93}},
    ["rbxassetid://7975097837"] = {name = "Festive Ice Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://11697121962"] = {name = "Candy Snowmobile", prices = {["default"] = 3.63}},
    ["rbxassetid://11574949668"] = {name = "Giant Snowball", prices = {["default"] = 36.38}},
    ["rbxassetid://11764928443"] = {name = "Gingerbread Sleigh", prices = {["default"] = 28.88}},
    ["rbxassetid://11706055135"] = {name = "Husky Sled", prices = {["default"] = 15.73}},
    ["rbxassetid://11466900358"] = {name = "Icebreaker Ship", prices = {["default"] = 2.1}},
    ["rbxassetid://11768005537"] = {name = "Ice Plane", prices = {["default"] = 7.76}},
    ["rbxassetid://11706157454"] = {name = "Snowblower Toboggan", prices = {["default"] = 2.63}},
    ["rbxassetid://11582939967"] = {name = "Strawberry Shortcake Skates", prices = {["default"] = 3.94}},
    ["rbxassetid://11582928541"] = {name = "Strawberry Shortcake Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807321"] = {name = "Witch's Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1509321524"] = {name = "Wood Scooter", prices = {["default"] = 10.5}},
    ["rbxassetid://1306899055"] = {name = "Wood Skateboard", prices = {["default"] = 5.09}},
    ["rbxassetid://4361544852"] = {name = "Airplane Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4797806115"] = {name = "Angelic Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671618"] = {name = "Anna Rattle", prices = {["default"] = 61.62}},
    ["rbxassetid://4712355837"] = {name = "Astro Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4115251996"] = {name = "Axe Rattle", prices = {["default"] = 3.82}},
    ["rbxassetid://2657667102"] = {name = "Balloon", prices = {["default"] = 60.47}},
    ["rbxassetid://3009779116"] = {name = "Balloons", prices = {["default"] = 2.63}},
    ["rbxassetid://3009779170"] = {name = "Banana Plush", prices = {["default"] = 3.94}},
    ["rbxassetid://3009779233"] = {name = "Banana Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248143"] = {name = "Banjo", prices = {["default"] = 4.59}},
    ["rbxassetid://4470749845"] = {name = "Bauble Balloon", prices = {["default"] = 2.63}},
    ["rbxassetid://5061468615"] = {name = "Briefcase Ingredient", prices = {["default"] = 2.63}},
    ["rbxassetid://3486907018"] = {name = "Bubblegum Machine Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://3082046064"] = {name = "Bunny Plush", prices = {["default"] = 3.87}},
    ["rbxassetid://4470749083"] = {name = "Candle", prices = {["default"] = 2.1}},
    ["rbxassetid://6710107927"] = {name = "Candy Cannon", prices = {["default"] = 7272.57}},
    ["rbxassetid://3082046250"] = {name = "Carrot Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://2408035756"] = {name = "Cat Plush", prices = {["default"] = 15.75}},
    ["rbxassetid://3009779289"] = {name = "Caticorn Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://3082047003"] = {name = "Chick Plush", prices = {["default"] = 11.8}},
    ["rbxassetid://3082046215"] = {name = "Chocolate Bunny Balloon", prices = {["default"] = 4.55}},
    ["rbxassetid://1257271764"] = {name = "Christmas Cat Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://1257273388"] = {name = "Christmas Doge Rattle", prices = {["default"] = 14.43}},
    ["rbxassetid://4470749153"] = {name = "Cookie Dough Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://10979219546"] = {name = "Cotton Candy Stand", prices = {["default"] = 3.89}},
    ["rbxassetid://4115248463"] = {name = "Creepy Balloon", prices = {["default"] = 3.93}},
    ["rbxassetid://2408035767"] = {name = "Croc Plush", prices = {["default"] = 5.25}},
    ["rbxassetid://4115248599"] = {name = "Crossbow Grappling Hook", prices = {["default"] = 3.94}},
    ["rbxassetid://5061468734"] = {name = "Cymbal Ingredient", prices = {["default"] = 2.63}},
    ["rbxassetid://4822522594"] = {name = "Dandelion Propeller", prices = {["default"] = 5.02}},
    ["rbxassetid://4797806584"] = {name = "Didgeridoo", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779323"] = {name = "Donut Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3454109877"] = {name = "Donut Throw Toy", prices = {["default"] = 118.13}},
    ["rbxassetid://3486907555"] = {name = "Dragon Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779349"] = {name = "Duck Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046102"] = {name = "Easter Bunny Plush", prices = {["default"] = 23.63}},
    ["rbxassetid://1555803323"] = {name = "Egg Rattle", prices = {["default"] = 3.51}},
    ["rbxassetid://2408051109"] = {name = "Elephant Plush", prices = {["default"] = 3.82}},
    ["rbxassetid://4470750254"] = {name = "Elf Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://2657668953"] = {name = "Elf Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://5882028408"] = {name = "Eyeball Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035763"] = {name = "Fancy Balloon", prices = {["default"] = 3.94}},
    ["rbxassetid://2408052395"] = {name = "Fancy Umbrella", prices = {["default"] = 3.94}},
    ["rbxassetid://3009779377"] = {name = "Flower Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://2466291815"] = {name = "Flying Broomstick", prices = {["default"] = 4333.74}},
    ["rbxassetid://3454109803"] = {name = "Football Throw Toy", prices = {["default"] = 57.73}},
    ["rbxassetid://7368042855"] = {name = "Galaxy Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749638"] = {name = "Gift Throw Toy", prices = {["default"] = 2.63}},
    ["rbxassetid://1310513344"] = {name = "Glider", prices = {["default"] = 36.75}},
    ["rbxassetid://6936627177"] = {name = "Golden Maned Unicorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3142180004"] = {name = "Grappling Hook", prices = {["default"] = 2.63}},
    ["rbxassetid://3486907282"] = {name = "Griffin Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://1419098937"] = {name = "Heart Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://1419099271"] = {name = "Heart Plushie", prices = {["default"] = 3.89}},
    ["rbxassetid://2848331436"] = {name = "Heart Rattle", prices = {["default"] = 104.87}},
    ["rbxassetid://2657670910"] = {name = "Horse Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://3818347838"] = {name = "Hotdog Stand", prices = {["default"] = 2.1}},
    ["rbxassetid://1555807694"] = {name = "Hugging Egg", prices = {["default"] = 77.35}},
    ["rbxassetid://4470749277"] = {name = "Ice Club Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779419"] = {name = "Ice Cream Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4361546643"] = {name = "Ice Cream Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749342"] = {name = "Ice Pick Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052390"] = {name = "Inflatable Sword", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051119"] = {name = "Jackhammer", prices = {["default"] = 3.09}},
    ["rbxassetid://3486908136"] = {name = "Kangaroo Pogo", prices = {["default"] = 2.61}},
    ["rbxassetid://4822522509"] = {name = "Lavender Bundle", prices = {["default"] = 3.94}},
    ["rbxassetid://3523677453"] = {name = "Lemonade Stand", prices = {["default"] = 2.63}},
    ["rbxassetid://6475613071"] = {name = "Lime Slice Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051107"] = {name = "Llama Plush", prices = {["default"] = 7.82}},
    ["rbxassetid://4661940658"] = {name = "Magic House Door", prices = {["default"] = 15.74}},
    ["rbxassetid://3009779472"] = {name = "Marsh Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779496"] = {name = "Marsh Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://5057099190"] = {name = "Monkey Pogo", prices = {["default"] = 2.5}},
    ["rbxassetid://5057099046"] = {name = "Monkey Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670913"] = {name = "Noob Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779607"] = {name = "Octopus Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://4470749788"] = {name = "Ornament Throw Toy", prices = {["default"] = 2.63}},
    ["rbxassetid://2657670921"] = {name = "Phoenix Plush", prices = {["default"] = 14.44}},
    ["rbxassetid://7368034465"] = {name = "Pink Cat Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544972"] = {name = "Plunger Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051114"] = {name = "Puppy Plush", prices = {["default"] = 4.82}},
    ["rbxassetid://3082046011"] = {name = "Rabbit Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055079"] = {name = "Rainbow Wand", prices = {["default"] = 5.25}},
    ["rbxassetid://4470749750"] = {name = "Reindeer Leash", prices = {["default"] = 2.63}},
    ["rbxassetid://3009779583"] = {name = "Rocket Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749474"] = {name = "Santa Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750189"] = {name = "Santa Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://5061468835"] = {name = "Scroll Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://6475612857"] = {name = "Shuttle Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5882028350"] = {name = "Skull Drum", prices = {["default"] = 3.89}},
    ["rbxassetid://4470749413"] = {name = "Sleigh Bells Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://6059308940"] = {name = "Snowball Launcher", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671626"] = {name = "Snowman Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749691"] = {name = "Snowman Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://4470750120"] = {name = "Sock Chew Toy", prices = {["default"] = 2.63}},
    ["rbxassetid://2408052387"] = {name = "Squid Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468930"] = {name = "Staff Ingredient", prices = {["default"] = 11.82}},
    ["rbxassetid://6768659222"] = {name = "Standard Grappling Hook", prices = {["default"] = 2.63}},
    ["rbxassetid://2408055085"] = {name = "Starpower Wand", prices = {["default"] = 15.75}},
    ["rbxassetid://3009779638"] = {name = "Telescope Pogo", prices = {["default"] = 2.63}},
    ["rbxassetid://4710374217"] = {name = "Tennis Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4464390422"] = {name = "Turkey Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://3570154347"] = {name = "Unicorn Plush", prices = {["default"] = 169.32}},
    ["rbxassetid://2408055086"] = {name = "Wooden Pogo", prices = {["default"] = 6.57}},
    ["rbxassetid://4155284126"] = {name = "Zombie Buffalo Plush", prices = {["default"] = 18.69}},
    ["rbxassetid://4880426741"] = {name = "Adventurer's Hood", prices = {["default"] = 3.65}},
    ["rbxassetid://4880426585"] = {name = "Adventurer's Sword", prices = {["default"] = 11.82}},
    ["rbxassetid://5726048254"] = {name = "Amber Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973461"] = {name = "Angel Wings", prices = {["default"] = 1181.23}},
    ["rbxassetid://6380734633"] = {name = "Antenna", prices = {["default"] = 2.1}},
    ["rbxassetid://4849972567"] = {name = "Aviators", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973554"] = {name = "Bat Wings", prices = {["default"] = 5.25}},
    ["rbxassetid://6380843886"] = {name = "Bee Hive", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734557"] = {name = "Bee Wings", prices = {["default"] = 4.25}},
    ["rbxassetid://4849973352"] = {name = "Beret", prices = {["default"] = 2.1}},
    ["rbxassetid://5881347869"] = {name = "Bewitched Hat", prices = {["default"] = 3.61}},
    ["rbxassetid://5415514537"] = {name = "Black 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415514707"] = {name = "Black Boots", prices = {["default"] = 27.12}},
    ["rbxassetid://5415514845"] = {name = "Black Cozy Hood", prices = {["default"] = 2.63}},
    ["rbxassetid://5415515017"] = {name = "Black Designer Backpack", prices = {["default"] = 12.69}},
    ["rbxassetid://4849975075"] = {name = "Black Fedora", prices = {["default"] = 2.56}},
    ["rbxassetid://5415515284"] = {name = "Black Hightops", prices = {["default"] = 5.25}},
    ["rbxassetid://5415515507"] = {name = "Black Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515653"] = {name = "Black Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5444594385"] = {name = "Blue Butterfly Wings", prices = {["default"] = 23.37}},
    ["rbxassetid://4849980085"] = {name = "Blue Cat Ear Headphones", prices = {["default"] = 14.44}},
    ["rbxassetid://5415515800"] = {name = "Blue Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048365"] = {name = "Bone Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426624"] = {name = "Briefcase", prices = {["default"] = 2.1}},
    ["rbxassetid://6706595341"] = {name = "Bunny Ear Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975457"] = {name = "Buttoned Ushanka", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978837"] = {name = "Buzz Off! Skateboard", prices = {["default"] = 5.23}},
    ["rbxassetid://5415516304"] = {name = "Cassette", prices = {["default"] = 3}},
    ["rbxassetid://4849975557"] = {name = "Chef Hat", prices = {["default"] = 26.25}},
    ["rbxassetid://6380734302"] = {name = "Cherry Earrings", prices = {["default"] = 7.45}},
    ["rbxassetid://6706591422"] = {name = "Chick Backpack", prices = {["default"] = 2.63}},
    ["rbxassetid://6706592723"] = {name = "Chick Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975633"] = {name = "Chicken Hat", prices = {["default"] = 16.51}},
    ["rbxassetid://4849972658"] = {name = "Clout Goggles", prices = {["default"] = 15.75}},
    ["rbxassetid://4849975702"] = {name = "Conductor Hat", prices = {["default"] = 12.57}},
    ["rbxassetid://4936545219"] = {name = "Cutlass", prices = {["default"] = 3.94}},
    ["rbxassetid://4849972740"] = {name = "Cyborg Shades", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037745"] = {name = "Daisy Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7601648534"] = {name = "Eco Blue Reusable Bottle Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542826699"] = {name = "Eco Blue Solar Panel Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810947"] = {name = "Eco Brown Branch Headphones", prices = {["default"] = 5.13}},
    ["rbxassetid://7542815049"] = {name = "Eco Brown Hiking Backpack", prices = {["default"] = 69.57}},
    ["rbxassetid://7542816175"] = {name = "Eco Green Leaf Afro", prices = {["default"] = 2.1}},
    ["rbxassetid://7542816369"] = {name = "Eco Green Leaf Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810810"] = {name = "Eco Orange Leaf Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542820583"] = {name = "Eco Orange Maple Cape", prices = {["default"] = 5.97}},
    ["rbxassetid://7542810709"] = {name = "Eco Orange Maple Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542817978"] = {name = "Eco Orange Maple Leaf Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://7542823324"] = {name = "Eco Orange Pumpkin Eyepatch", prices = {["default"] = 4.17}},
    ["rbxassetid://7542824283"] = {name = "Eco Orange Pumpkin Pie Wings", prices = {["default"] = 31.01}},
    ["rbxassetid://7542813412"] = {name = "Eco Red Cranberry Branch Wings", prices = {["default"] = 19.67}},
    ["rbxassetid://7542821672"] = {name = "Eco Red Mushroom Hood", prices = {["default"] = 3.65}},
    ["rbxassetid://6706593596"] = {name = "Egg Barrette", prices = {["default"] = 2.1}},
    ["rbxassetid://6706594347"] = {name = "Egg Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4850383048"] = {name = "Elf Hat", prices = {["default"] = 23.3}},
    ["rbxassetid://4849976006"] = {name = "Explorer Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://6060998776"] = {name = "Festive Tree Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278462"] = {name = "Firey Aura", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979365"] = {name = "First Aid Bag", prices = {["default"] = 2.1}},
    ["rbxassetid://6437127230"] = {name = "Flower Collar", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734218"] = {name = "Flower Crown", prices = {["default"] = 2.63}},
    ["rbxassetid://5415517076"] = {name = "Flowery Hair Bow", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048455"] = {name = "Forgotten Flower", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734014"] = {name = "Froggy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://6060998635"] = {name = "Fur Boots", prices = {["default"] = 2.5}},
    ["rbxassetid://5415517473"] = {name = "Gold Chain", prices = {["default"] = 104.56}},
    ["rbxassetid://5415517604"] = {name = "Gold Circle Glasses", prices = {["default"] = 6.57}},
    ["rbxassetid://5415517745"] = {name = "Gold Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979471"] = {name = "Golden Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730894"] = {name = "Goth Shoes", prices = {["default"] = 107.63}},
    ["rbxassetid://4849976420"] = {name = "Green Lotus", prices = {["default"] = 8.8}},
    ["rbxassetid://7368039312"] = {name = "Growing Flower Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4489907389"] = {name = "Halo", prices = {["default"] = 1496.81}},
    ["rbxassetid://5444594659"] = {name = "Handheld", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976512"] = {name = "Head Chef", prices = {["default"] = 235.02}},
    ["rbxassetid://5067924536"] = {name = "Head Tie", prices = {["default"] = 3.41}},
    ["rbxassetid://6404037642"] = {name = "Headband", prices = {["default"] = 2.63}},
    ["rbxassetid://4849979572"] = {name = "Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521592"] = {name = "Hoop Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991420"] = {name = "Ice Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991330"] = {name = "Ice Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991245"] = {name = "Ice Wings", prices = {["default"] = 2.63}},
    ["rbxassetid://4849973617"] = {name = "Jade Moth Wings", prices = {["default"] = 127.03}},
    ["rbxassetid://4849979214"] = {name = "Jeff's Nametag", prices = {["default"] = 76.13}},
    ["rbxassetid://5415517859"] = {name = "Jetpack", prices = {["default"] = 2.1}},
    ["rbxassetid://5067924626"] = {name = "Kitsune Mask", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973992"] = {name = "Lavender Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730364"] = {name = "Leaf Wings", prices = {["default"] = 3.92}},
    ["rbxassetid://6380730271"] = {name = "Leprechaun Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278902"] = {name = "Luggage", prices = {["default"] = 2.1}},
    ["rbxassetid://5067924890"] = {name = "Monkey King Crown", prices = {["default"] = 58.2}},
    ["rbxassetid://4849977086"] = {name = "Monocle", prices = {["default"] = 22.32}},
    ["rbxassetid://4849979887"] = {name = "Moon Tome", prices = {["default"] = 4.14}},
    ["rbxassetid://4849976759"] = {name = "Morion", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048545"] = {name = "Nautilus Shell Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976912"] = {name = "Ninja Headband", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037449"] = {name = "Orange Backpack", prices = {["default"] = 5.65}},
    ["rbxassetid://6380727237"] = {name = "Orange Glasses", prices = {["default"] = 2.63}},
    ["rbxassetid://4849977244"] = {name = "Party Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://5415523249"] = {name = "Pearl Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727177"] = {name = "Picnic Basket", prices = {["default"] = 6.57}},
    ["rbxassetid://5415518324"] = {name = "Pink 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518474"] = {name = "Pink Boots", prices = {["default"] = 8.97}},
    ["rbxassetid://5444594884"] = {name = "Pink Butterfly Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979637"] = {name = "Pink Cat Ear Headphones", prices = {["default"] = 51.19}},
    ["rbxassetid://5415518613"] = {name = "Pink Designer Backpack", prices = {["default"] = 5.24}},
    ["rbxassetid://4849972826"] = {name = "Pink Heart Glasses", prices = {["default"] = 71.45}},
    ["rbxassetid://5457768184"] = {name = "Pink Hightops", prices = {["default"] = 2.63}},
    ["rbxassetid://5415518811"] = {name = "Pink Instant Camera", prices = {["default"] = 39.38}},
    ["rbxassetid://4849977427"] = {name = "Pink Lotus", prices = {["default"] = 2.1}},
    ["rbxassetid://5415520296"] = {name = "Pink Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977514"] = {name = "Pirate Hat", prices = {["default"] = 6.39}},
    ["rbxassetid://5444711861"] = {name = "Platinum Tiara", prices = {["default"] = 14.44}},
    ["rbxassetid://4849977607"] = {name = "Propeller Hat", prices = {["default"] = 118.13}},
    ["rbxassetid://4849972928"] = {name = "Purple Heart Glasses", prices = {["default"] = 2.63}},
    ["rbxassetid://6380727007"] = {name = "Purple Masquerade Mask", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977695"] = {name = "Purple Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037362"] = {name = "Rain Boots", prices = {["default"] = 73.5}},
    ["rbxassetid://5415520831"] = {name = "Rain Hat", prices = {["default"] = 3.92}},
    ["rbxassetid://7498079214"] = {name = "RB Battles Trophy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977830"] = {name = "Red Beanie", prices = {["default"] = 2.1}},
    ["rbxassetid://6380847814"] = {name = "Red Masquerade Mask", prices = {["default"] = 3.61}},
    ["rbxassetid://5415520972"] = {name = "Red Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521183"] = {name = "Red Sneakers", prices = {["default"] = 2.63}},
    ["rbxassetid://4849973276"] = {name = "Reindeer Antlers", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495361"] = {name = "Respectful Mustache", prices = {["default"] = 84.41}},
    ["rbxassetid://8151013513"] = {name = "RGB Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978102"] = {name = "Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495425"] = {name = "Ruff", prices = {["default"] = 16.63}},
    ["rbxassetid://4850382817"] = {name = "Santa Hat", prices = {["default"] = 110.25}},
    ["rbxassetid://5881348094"] = {name = "Scythe", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278537"] = {name = "Shadow Aura", prices = {["default"] = 26.25}},
    ["rbxassetid://4849980009"] = {name = "Shadow Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973681"] = {name = "Shadow Wings", prices = {["default"] = 110.25}},
    ["rbxassetid://4849973100"] = {name = "Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521379"] = {name = "Silver Chain", prices = {["default"] = 6.57}},
    ["rbxassetid://4849974099"] = {name = "Skeleton Shell", prices = {["default"] = 2.1}},
    ["rbxassetid://4849974434"] = {name = "Spike Collar", prices = {["default"] = 127.03}},
    ["rbxassetid://6380723429"] = {name = "Strawberry Hat", prices = {["default"] = 61.69}},
    ["rbxassetid://4849975162"] = {name = "Sun Tome", prices = {["default"] = 2.63}},
    ["rbxassetid://4849976090"] = {name = "Sushi Skateboard", prices = {["default"] = 52.5}},
    ["rbxassetid://4849976985"] = {name = "Turtle Shell", prices = {["default"] = 7.88}},
    ["rbxassetid://4849978035"] = {name = "Watermelon Backpack", prices = {["default"] = 5.43}},
    ["rbxassetid://5415522308"] = {name = "White Designer Backpack", prices = {["default"] = 11.82}},
    ["rbxassetid://5415522533"] = {name = "White Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979019"] = {name = "Windup Key", prices = {["default"] = 6.34}},
    ["rbxassetid://4849977314"] = {name = "Witch Hat", prices = {["default"] = 3.33}},
    ["rbxassetid://4849978608"] = {name = "Wizard Hat", prices = {["default"] = 3.23}},
    ["rbxassetid://5415522859"] = {name = "Yellow Designer Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://5415522973"] = {name = "Yellow Instant Camera", prices = {["default"] = 2.1}},
    ["rbxassetid://5415523115"] = {name = "Yellow Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277758"] = {name = "Airplane Stroller", prices = {["default"] = 30.07}},
    ["rbxassetid://2657667120"] = {name = "Baby Basket Stroller", prices = {["default"] = 39.38}},
    ["rbxassetid://2761277454"] = {name = "Balloon Stroller", prices = {["default"] = 3.94}},
    ["rbxassetid://3009779202"] = {name = "Banana Stroller", prices = {["default"] = 3.29}},
    ["rbxassetid://3082046286"] = {name = "Bunny Stroller", prices = {["default"] = 26.25}},
    ["rbxassetid://3009779260"] = {name = "Cannon Stroller", prices = {["default"] = 4.87}},
    ["rbxassetid://3269748269"] = {name = "Car Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6475616233"] = {name = "Catapult Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248341"] = {name = "Cauldron Stroller", prices = {["default"] = 4.68}},
    ["rbxassetid://2408051111"] = {name = "Cradle Stroller", prices = {["default"] = 44.6}},
    ["rbxassetid://4361544460"] = {name = "Crate Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3486905775"] = {name = "Dog House Stroller", prices = {["default"] = 4.25}},
    ["rbxassetid://1408016951"] = {name = "Double Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1406692267"] = {name = "Droplet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277656"] = {name = "Duck Stroller", prices = {["default"] = 36.75}},
    ["rbxassetid://3082046174"] = {name = "Easter Egg Stroller", prices = {["default"] = 52.5}},
    ["rbxassetid://2761277703"] = {name = "Egg Stroller", prices = {["default"] = 1815.43}},
    ["rbxassetid://4822522123"] = {name = "Flower Stroller", prices = {["default"] = 8.16}},
    ["rbxassetid://3009779395"] = {name = "French Fries Stroller", prices = {["default"] = 8.52}},
    ["rbxassetid://3082046130"] = {name = "Half Egg Stroller", prices = {["default"] = 39.38}},
    ["rbxassetid://3486906113"] = {name = "Hatched Egg Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2848462165"] = {name = "Heart Stroller", prices = {["default"] = 318.23}},
    ["rbxassetid://6475613319"] = {name = "High Heel Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6967530077"] = {name = "Hover Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670917"] = {name = "Ice Cream Stroller", prices = {["default"] = 42.45}},
    ["rbxassetid://3486906383"] = {name = "Kangaroo Stroller", prices = {["default"] = 5.92}},
    ["rbxassetid://7368046225"] = {name = "Lunar Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936630605"] = {name = "Magic Carpet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936629525"] = {name = "Magic Moon Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6309085791"] = {name = "Palanquin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936631399"] = {name = "Pelican Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670918"] = {name = "Pizza Stroller", prices = {["default"] = 7.88}},
    ["rbxassetid://3009779443"] = {name = "Popsicle Stroller", prices = {["default"] = 7.23}},
    ["rbxassetid://6936628317"] = {name = "Princess Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://5882036757"] = {name = "Pumpkin Stroller", prices = {["default"] = 9.19}},
    ["rbxassetid://2408052388"] = {name = "Quad Stroller", prices = {["default"] = 248.07}},
    ["rbxassetid://2408035750"] = {name = "Race Car Stroller", prices = {["default"] = 55.2}},
    ["rbxassetid://6710108407"] = {name = "Rainbow Stroller", prices = {["default"] = 39.38}},
    ["rbxassetid://4470748252"] = {name = "Reindeer Stroller", prices = {["default"] = 3.78}},
    ["rbxassetid://8526099597"] = {name = "RGB Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2981204560"] = {name = "Rocket Ship Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://13986982302"] = {name = "Shopping Cart Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936628967"] = {name = "Teacup Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2982964426"] = {name = "Throne Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671637"] = {name = "Trike Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544584"] = {name = "Triple Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277803"] = {name = "Unicorn Stroller", prices = {["default"] = 65.63}},
    ["rbxassetid://2466291803"] = {name = "Vampire Stroller", prices = {["default"] = 101.73}},
    ["rbxassetid://3066606234"] = {name = "Wheelbarrow Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://113061955717247"] = {name = "Admin Abuse Box", prices = {["default"] = 2.1}},
    ["rbxassetid://5888839551"] = {name = "Bat Box", prices = {["default"] = 59.07}},
    ["rbxassetid://4510471983"] = {name = "Golden Gift", prices = {["default"] = 1036.34}},
    ["rbxassetid://5057100696"] = {name = "Monkey Box", prices = {["default"] = 183.65}},
    ["rbxassetid://6240246974"] = {name = "Ox Box", prices = {["default"] = 3.94}},
    ["rbxassetid://5067925110"] = {name = "Premium Monkey Box", prices = {["default"] = 1386.73}},
    ["rbxassetid://4621220017"] = {name = "Rat Box", prices = {["default"] = 524.95}},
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