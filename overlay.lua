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
    ["rbxassetid://137637490639925"] = {name = "Royal Mistletroll", prices = {["default"] = 374.22, ["Fly"] = 857.3, ["Ride"] = 288.75, ["Fly|Ride"] = 459.38, ["Neon"] = 9187.5, ["Neon|Ride"] = 1787.24, ["Neon|Fly|Ride"] = 1857.96, ["Mega|Fly|Ride"] = 8287.82}},
    ["rbxassetid://140355753768438"] = {name = "Moonbeam Peacock", prices = {["default"] = 406.08, ["Ride"] = 406.88, ["Fly|Ride"] = 535.5, ["Neon|Ride"] = 3058.65, ["Neon|Fly|Ride"] = 2856.57}},
    ["rbxassetid://18117855573"] = {name = "Balloon Unicorn", prices = {["default"] = 5840.63, ["Ride"] = 5906.25, ["Fly|Ride"] = 5642.44, ["Neon|Fly|Ride"] = 20208.75, ["Mega|Fly|Ride"] = 71870.48}},
    ["rbxassetid://75782719698946"] = {name = "Red Dutch Guinea Pig", prices = {["default"] = 125.89, ["Ride"] = 203.59, ["Fly|Ride"] = 277.7, ["Neon"] = 598.5, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 682.5, ["Mega|Fly|Ride"] = 4541.48}},
    ["rbxassetid://5067924142"] = {name = "Albino Monkey", prices = {["default"] = 656.25, ["Ride"] = 737.28, ["Fly|Ride"] = 590.05, ["Neon|Ride"] = 1640.63, ["Neon|Fly|Ride"] = 1775.82, ["Mega|Fly|Ride"] = 6141.69}},
    ["rbxassetid://108312620331321"] = {name = "Villain Gibbon", prices = {["default"] = 6.89, ["Ride"] = 32.82, ["Fly|Ride"] = 82.58, ["Neon"] = 34.13, ["Neon|Ride"] = 59.64, ["Neon|Fly|Ride"] = 116.82, ["Mega"] = 306.23, ["Mega|Ride"] = 458.76, ["Mega|Fly|Ride"] = 443.85}},
    ["rbxassetid://17255958862"] = {name = "Alicorn", prices = {["default"] = 2.59, ["Fly"] = 33.24, ["Ride"] = 24.93, ["Fly|Ride"] = 56.54, ["Neon"] = 16.09, ["Neon|Ride"] = 51.19, ["Neon|Fly|Ride"] = 116.82, ["Mega"] = 118.12, ["Mega|Ride"] = 175.64, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://90170598608675"] = {name = "Moonbeam Butterfly", prices = {["default"] = 128.61, ["Ride"] = 146.81, ["Neon"] = 629.37, ["Neon|Ride"] = 843.27, ["Neon|Fly|Ride"] = 929.1, ["Mega"] = 1858.18, ["Mega|Ride"] = 1371.67, ["Mega|Fly|Ride"] = 1366.32}},
    ["rbxassetid://7126722445"] = {name = "Goldhorn", prices = {["default"] = 39.38, ["Fly"] = 49.88, ["Ride"] = 42.34, ["Fly|Ride"] = 82.58, ["Neon"] = 306.21, ["Neon|Ride"] = 174.57, ["Neon|Fly|Ride"] = 231.51, ["Mega"] = 2100, ["Mega|Ride"] = 721.88, ["Mega|Fly|Ride"] = 984.76}},
    ["rbxassetid://13186021971"] = {name = "Cuddly Candle", prices = {["default"] = 21, ["Fly"] = 42.87, ["Ride"] = 27.35, ["Fly|Ride"] = 51.96, ["Neon"] = 200.39, ["Neon|Ride"] = 114.66, ["Neon|Fly|Ride"] = 143.58, ["Mega|Fly|Ride"] = 630.12}},
    ["rbxassetid://14146196672"] = {name = "Gargoyle", prices = {["default"] = 52.5, ["Fly"] = 137.66, ["Ride"] = 45.39, ["Fly|Ride"] = 110.37, ["Neon"] = 274.32, ["Neon|Fly"] = 344.05, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 241.5, ["Mega|Ride"] = 929.1, ["Mega|Fly|Ride"] = 937.81}},
    ["rbxassetid://129762233626342"] = {name = "Royal Moon Egg", prices = {["default"] = 60.75}},
    ["rbxassetid://89693546199400"] = {name = "Cupid Dragon", prices = {["default"] = 374.93, ["Fly"] = 367.5, ["Ride"] = 395.89, ["Fly|Ride"] = 404.7, ["Neon|Fly|Ride"] = 1378.13, ["Mega|Ride"] = 5046.21, ["Mega|Fly|Ride"] = 4753.66}},
    ["rbxassetid://8665606875"] = {name = "Dancing Dragon", prices = {["default"] = 104.98, ["Fly"] = 129.94, ["Ride"] = 111.43, ["Fly|Ride"] = 157.5, ["Neon"] = 642.91, ["Neon|Ride"] = 587.19, ["Neon|Fly|Ride"] = 590.63, ["Mega|Fly|Ride"] = 2308.25}},
    ["rbxassetid://110411427278536"] = {name = "Huntsman Robin", prices = {["default"] = 2.1, ["Ride"] = 74.82, ["Neon"] = 13.12, ["Neon|Ride"] = 62.16, ["Mega"] = 91.88, ["Mega|Fly|Ride"] = 197.96}},
    ["rbxassetid://10925517718"] = {name = "Lava Dragon", prices = {["default"] = 122.07, ["Ride"] = 128.63, ["Fly|Ride"] = 166.99, ["Neon"] = 562.17, ["Neon|Fly|Ride"] = 357.89, ["Mega|Fly|Ride"] = 1771.87}},
    ["rbxassetid://4797806482"] = {name = "Diamond Griffin", prices = {["default"] = 2.1, ["Fly"] = 23.59, ["Ride"] = 15.69, ["Fly|Ride"] = 39.38, ["Neon"] = 17.95, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 61.94, ["Neon|Fly|Ride"] = 111.57, ["Mega"] = 1019.82, ["Mega|Ride"] = 326.82, ["Mega|Fly|Ride"] = 239.35}},
    ["rbxassetid://122648024705835"] = {name = "Scarebear", prices = {["default"] = 32.82, ["Ride"] = 39.38, ["Fly|Ride"] = 102.38, ["Neon"] = 128.62, ["Neon|Ride"] = 154.65, ["Neon|Fly|Ride"] = 273, ["Mega"] = 525, ["Mega|Ride"] = 659.05, ["Mega|Fly|Ride"] = 798}},
    ["rbxassetid://13104102169"] = {name = "Danger Egg", prices = {["default"] = 42}},
    ["rbxassetid://133163961974577"] = {name = "2D Doggy", prices = {["default"] = 64.3, ["Ride"] = 105, ["Fly|Ride"] = 714.7, ["Neon"] = 249.38, ["Neon|Ride"] = 393.75, ["Mega|Ride"] = 1607.42, ["Mega|Fly|Ride"] = 1785}},
    ["rbxassetid://126071806166898"] = {name = "Evil Chick", prices = {["default"] = 9.18, ["Ride"] = 28.88, ["Fly|Ride"] = 140.89, ["Neon"] = 52.5, ["Neon|Ride"] = 100.74, ["Neon|Fly|Ride"] = 275.26, ["Mega"] = 393.29, ["Mega|Ride"] = 469.38, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://5721843247"] = {name = "Dodo", prices = {["default"] = 47.25, ["Fly"] = 122.75, ["Ride"] = 55.16, ["Fly|Ride"] = 123.78, ["Neon"] = 500.39, ["Neon|Ride"] = 234.12, ["Neon|Fly|Ride"] = 428.66, ["Mega"] = 1286.25, ["Mega|Ride"] = 1835, ["Mega|Fly|Ride"] = 916.13}},
    ["rbxassetid://119640582603552"] = {name = "Violet Butterfly", prices = {["default"] = 49.2, ["Ride"] = 57.18, ["Fly|Ride"] = 186.44, ["Neon"] = 210, ["Neon|Fly"] = 1143.29, ["Neon|Ride"] = 279.57, ["Neon|Fly|Ride"] = 357.89, ["Mega"] = 944.1, ["Mega|Ride"] = 4286.44, ["Mega|Fly|Ride"] = 1207.71}},
    ["rbxassetid://16088264958"] = {name = "Volcanic Rhino", prices = {["default"] = 37.53, ["Ride"] = 45.02, ["Fly|Ride"] = 105.03, ["Neon"] = 140.39, ["Neon|Ride"] = 332.07, ["Neon|Fly|Ride"] = 307.13, ["Mega"] = 1207.92, ["Mega|Ride"] = 1422.75, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://75251818654427"] = {name = "Apple Owl", prices = {["default"] = 45.7, ["Fly"] = 90.57, ["Ride"] = 83.5, ["Neon"] = 143.58, ["Neon|Fly"] = 1143.29, ["Neon|Ride"] = 166.31, ["Neon|Fly|Ride"] = 385.74, ["Mega|Ride"] = 3144.11, ["Mega|Fly|Ride"] = 757.64}},
    ["rbxassetid://3181727433"] = {name = "Dragon", prices = {["default"] = 3.67, ["Fly"] = 20.04, ["Ride"] = 17.89, ["Fly|Ride"] = 40.69, ["Neon"] = 28.88, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 44.16, ["Neon|Fly|Ride"] = 91.8, ["Mega"] = 124.68, ["Mega|Fly"] = 236.25, ["Mega|Ride"] = 226.93, ["Mega|Fly|Ride"] = 232.31}},
    ["rbxassetid://121496682360324"] = {name = "Sugar Axolotl", prices = {["default"] = 308.44, ["Fly"] = 459.38, ["Ride"] = 311.28, ["Fly|Ride"] = 367.49, ["Neon"] = 1376.13, ["Neon|Ride"] = 1712.23, ["Neon|Fly|Ride"] = 1229.64, ["Mega"] = 10716.06, ["Mega|Fly|Ride"] = 5421.94}},
    ["rbxassetid://11694854226"] = {name = "Shetland Pony Light Brown", prices = {["default"] = 11.74, ["Ride"] = 26.25, ["Fly|Ride"] = 143.59, ["Neon"] = 156.19, ["Neon|Ride"] = 225.03}},
    ["rbxassetid://4797806957"] = {name = "Golden Unicorn", prices = {["default"] = 3.93, ["Fly"] = 45.89, ["Ride"] = 19.21, ["Fly|Ride"] = 44.63, ["Neon"] = 52.5, ["Neon|Ride"] = 75.02, ["Neon|Fly|Ride"] = 124.69, ["Mega"] = 428.66, ["Mega|Ride"] = 428.66, ["Mega|Fly|Ride"] = 531.74}},
    ["rbxassetid://110822620060051"] = {name = "Frost Phoenix", prices = {["default"] = 54.66, ["Fly"] = 85.32, ["Ride"] = 59.68, ["Fly|Ride"] = 126, ["Neon"] = 175.77, ["Neon|Ride"] = 242.18, ["Neon|Fly|Ride"] = 274.58, ["Mega"] = 1285.94, ["Mega|Ride"] = 857.3, ["Mega|Fly|Ride"] = 910.88}},
    ["rbxassetid://13894724323"] = {name = "Billy Goat", prices = {["default"] = 15.02, ["Ride"] = 32.8, ["Fly|Ride"] = 118.13, ["Neon"] = 72.21, ["Neon|Ride"] = 84.89, ["Neon|Fly|Ride"] = 169.4, ["Mega"] = 539.03}},
    ["rbxassetid://123037843357105"] = {name = "Glormy Leo", prices = {["default"] = 157.5, ["Fly"] = 262.5, ["Ride"] = 193.2, ["Fly|Ride"] = 263.64, ["Neon"] = 603.75, ["Neon|Ride"] = 598.5, ["Neon|Fly|Ride"] = 603.75, ["Mega"] = 6429.65, ["Mega|Fly|Ride"] = 2231.25}},
    ["rbxassetid://12479078933"] = {name = "Southeast Asia Egg", prices = {["default"] = 27.57}},
    ["rbxassetid://122739780018633"] = {name = "Quetzalcoatl", prices = {["default"] = 3.56, ["Fly"] = 23.57, ["Ride"] = 19.31, ["Fly|Ride"] = 54.01, ["Neon"] = 13.13, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 63.03, ["Neon|Fly|Ride"] = 174.56, ["Mega"] = 137.6, ["Mega|Fly"] = 141.75, ["Mega|Ride"] = 124.69, ["Mega|Fly|Ride"] = 388.5}},
    ["rbxassetid://70953296065239"] = {name = "Frostbite Bear", prices = {["default"] = 274.58, ["Fly"] = 415.8, ["Ride"] = 300.02, ["Fly|Ride"] = 341.25, ["Neon"] = 1407.1, ["Neon|Ride"] = 1246.88, ["Neon|Fly|Ride"] = 1521.18, ["Mega|Ride"] = 51608.85, ["Mega|Fly|Ride"] = 5708.46}},
    ["rbxassetid://14978701948"] = {name = "Scarecrow Crow", prices = {["default"] = 5.24, ["Fly"] = 57.37, ["Ride"] = 27.57, ["Fly|Ride"] = 79.37, ["Neon"] = 79.62, ["Neon|Fly"] = 143.59, ["Neon|Ride"] = 84.76, ["Neon|Fly|Ride"] = 143.58, ["Mega"] = 648.38, ["Mega|Fly"] = 1071.18, ["Mega|Ride"] = 521.89, ["Mega|Fly|Ride"] = 513.21}},
    ["rbxassetid://11191341630"] = {name = "Jousting Horse", prices = {["default"] = 103.68, ["Ride"] = 103.95, ["Fly|Ride"] = 270.64, ["Neon"] = 612.4, ["Neon|Ride"] = 467.25, ["Neon|Fly|Ride"] = 539.44, ["Mega|Ride"] = 6074.25, ["Mega|Fly|Ride"] = 1990.61}},
    ["rbxassetid://76801905892592"] = {name = "Royal Aztec Egg", prices = {["default"] = 51.44}},
    ["rbxassetid://98801943598121"] = {name = "Priceless Shrimp", prices = {["default"] = 15.88, ["Ride"] = 71.8, ["Fly|Ride"] = 262.5, ["Neon"] = 138.54, ["Neon|Ride"] = 207.88, ["Neon|Fly|Ride"] = 428.61, ["Mega"] = 704.26, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 764.97}},
    ["rbxassetid://95214789806437"] = {name = "Aztec Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://18515755354"] = {name = "Cheetah", prices = {["default"] = 262.5, ["Ride"] = 396.45, ["Neon|Ride"] = 710.34, ["Mega|Fly|Ride"] = 2352}},
    ["rbxassetid://18117855114"] = {name = "Corn Doggo", prices = {["default"] = 160.75, ["Ride"] = 212.16, ["Fly|Ride"] = 288.47, ["Neon"] = 618.29, ["Neon|Ride"] = 655.75, ["Neon|Fly|Ride"] = 630, ["Mega"] = 1750.88, ["Mega|Fly|Ride"] = 1509.38}},
    ["rbxassetid://8972175010"] = {name = "Woodland Egg", prices = {["default"] = 51.19}},
    ["rbxassetid://3710823011"] = {name = "Golden Penguin", prices = {["default"] = 61.69, ["Fly"] = 91.25, ["Ride"] = 45.91, ["Fly|Ride"] = 82.69, ["Neon|Ride"] = 428.61, ["Neon|Fly|Ride"] = 390.08, ["Mega"] = 4286.44, ["Mega|Fly|Ride"] = 1447.69}},
    ["rbxassetid://136490701345923"] = {name = "Glormy Crab", prices = {["default"] = 5.18, ["Fly"] = 52.28, ["Ride"] = 23.66, ["Fly|Ride"] = 137.63, ["Neon"] = 24.66, ["Neon|Fly"] = 200.39, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 214.32, ["Mega"] = 147.82, ["Mega|Fly"] = 375.03, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://14782580581"] = {name = "Vampire Dragon", prices = {["default"] = 313.69, ["Fly"] = 393.75, ["Ride"] = 328.13, ["Fly|Ride"] = 362.25, ["Neon|Ride"] = 3857.34, ["Neon|Fly|Ride"] = 1601.86, ["Mega|Fly|Ride"] = 4946.82}},
    ["rbxassetid://88405494856204"] = {name = "Solaris", prices = {["default"] = 61.64, ["Fly"] = 100.75, ["Ride"] = 77.44, ["Fly|Ride"] = 116.49, ["Neon"] = 249.54, ["Neon|Fly"] = 286.1, ["Neon|Ride"] = 260.46, ["Neon|Fly|Ride"] = 313.83, ["Mega"] = 1603.13, ["Mega|Fly|Ride"] = 1829.25}},
    ["rbxassetid://84468510887759"] = {name = "Orchid Butterfly", prices = {["default"] = 2483.99, ["Ride"] = 3098.91, ["Fly|Ride"] = 2454.38, ["Neon"] = 15290.97, ["Neon|Fly|Ride"] = 14143.5}},
    ["rbxassetid://11109286837"] = {name = "Lava Wolf", prices = {["default"] = 24.29, ["Fly"] = 229.34, ["Ride"] = 37.49, ["Fly|Ride"] = 105, ["Neon"] = 247.68, ["Neon|Ride"] = 232.36, ["Neon|Fly|Ride"] = 316.1, ["Mega"] = 1928.91, ["Mega|Ride"] = 1913.89, ["Mega|Fly|Ride"] = 1284.5}},
    ["rbxassetid://12403863809"] = {name = "Albino Gorilla", prices = {["default"] = 99.42, ["Ride"] = 153.03, ["Fly|Ride"] = 137.63, ["Neon"] = 656.25, ["Neon|Ride"] = 458.75, ["Neon|Fly|Ride"] = 594.08, ["Mega"] = 6429.65, ["Mega|Fly|Ride"] = 1988.67}},
    ["rbxassetid://6060988121"] = {name = "Snow Owl", prices = {["default"] = 24.66, ["Fly"] = 48.19, ["Ride"] = 35.28, ["Fly|Ride"] = 89.25, ["Neon"] = 170.63, ["Neon|Fly"] = 143.59, ["Neon|Ride"] = 127.32, ["Neon|Fly|Ride"] = 195.57, ["Mega"] = 846.97, ["Mega|Fly|Ride"] = 615.83}},
    ["rbxassetid://112630556645658"] = {name = "Moon Egg", prices = {["default"] = 11.81}},
    ["rbxassetid://10357473556"] = {name = "Golden Chow-Chow", prices = {["default"] = 67.67, ["Ride"] = 49.5, ["Fly|Ride"] = 98.43, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 315, ["Mega|Fly|Ride"] = 1318.76}},
    ["rbxassetid://5721843384"] = {name = "Fossil Egg", prices = {["default"] = 39.38}},
    ["rbxassetid://92775688228060"] = {name = "Papa Moose", prices = {["default"] = 198.19, ["Ride"] = 286.1, ["Fly|Ride"] = 265.75, ["Neon"] = 1379.01, ["Mega|Fly|Ride"] = 5775}},
    ["rbxassetid://12479991588"] = {name = "Frost Unicorn", prices = {["default"] = 572.25, ["Fly"] = 612.56, ["Ride"] = 498.75, ["Fly|Ride"] = 556.5, ["Neon|Fly|Ride"] = 1875.11, ["Mega|Fly|Ride"] = 5429.84}},
    ["rbxassetid://9661880325"] = {name = "Zodiac Minion Egg", prices = {["default"] = 3.93}},
    ["rbxassetid://7126719832"] = {name = "Phoenix", prices = {["default"] = 30.98, ["Fly"] = 42.3, ["Ride"] = 42, ["Fly|Ride"] = 63, ["Neon"] = 272.16, ["Neon|Fly"] = 286.1, ["Neon|Ride"] = 159, ["Neon|Fly|Ride"] = 179.28, ["Mega|Ride"] = 814.44, ["Mega|Fly|Ride"] = 1045.9}},
    ["rbxassetid://119386690822810"] = {name = "Royal Fairytale Egg", prices = {["default"] = 10.48}},
    ["rbxassetid://4440866299"] = {name = "Crow", prices = {["default"] = 5118.75, ["Fly|Ride"] = 4825.19, ["Neon|Fly|Ride"] = 10500, ["Mega|Fly|Ride"] = 40473.57}},
    ["rbxassetid://4797806531"] = {name = "Diamond Unicorn", prices = {["default"] = 9.17, ["Ride"] = 21.27, ["Fly|Ride"] = 56.34, ["Neon"] = 108.94, ["Neon|Ride"] = 107.63, ["Neon|Fly|Ride"] = 272.16, ["Mega"] = 714.78, ["Mega|Ride"] = 1514.63, ["Mega|Fly|Ride"] = 761.25}},
    ["rbxassetid://88817325500927"] = {name = "Kraken", prices = {["default"] = 11.74, ["Fly"] = 80.38, ["Ride"] = 26.25, ["Fly|Ride"] = 105.6, ["Neon"] = 106.09, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 857.3, ["Mega|Ride"] = 422.57, ["Mega|Fly|Ride"] = 458.76}},
    ["rbxassetid://9490243442"] = {name = "Diamond King Penguin", prices = {["default"] = 138.23, ["Ride"] = 128.61, ["Fly|Ride"] = 135.79, ["Neon|Ride"] = 1143.29, ["Neon|Fly|Ride"] = 1529.91}},
    ["rbxassetid://107787284008278"] = {name = "Primal Kaijunior", prices = {["default"] = 10.55, ["Ride"] = 24.94, ["Fly|Ride"] = 128.6, ["Neon"] = 57.75, ["Neon|Ride"] = 112.25, ["Neon|Fly|Ride"] = 306.22, ["Mega"] = 1143.41, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://4506837037"] = {name = "Arctic Reindeer", prices = {["default"] = 1903.13, ["Fly"] = 2250.4, ["Ride"] = 1706.25, ["Fly|Ride"] = 1653.75, ["Neon|Fly|Ride"] = 4142.34, ["Mega|Fly|Ride"] = 10500}},
    ["rbxassetid://4184878149"] = {name = "Bat Dragon", prices = {["default"] = 35178.42, ["Fly"] = 57153.03, ["Ride"] = 30187.5, ["Fly|Ride"] = 24806.25, ["Neon|Ride"] = 65625, ["Neon|Fly|Ride"] = 61687.5, ["Mega"] = 210000, ["Mega|Fly|Ride"] = 193913.46}},
    ["rbxassetid://118641789458122"] = {name = "Gilded Snake", prices = {["default"] = 12.84, ["Ride"] = 32.05, ["Fly|Ride"] = 214.32, ["Neon"] = 148.78, ["Neon|Ride"] = 143.43, ["Neon|Fly|Ride"] = 295.32, ["Mega"] = 1468.69, ["Mega|Ride"] = 1115.63, ["Mega|Fly|Ride"] = 954.84}},
    ["rbxassetid://71844856693163"] = {name = "Purrowl", prices = {["default"] = 2.1, ["Fly"] = 31.1, ["Ride"] = 27.54, ["Fly|Ride"] = 121.8, ["Neon"] = 11.81, ["Neon|Fly"] = 61.08, ["Neon|Ride"] = 52.75, ["Neon|Fly|Ride"] = 103.69, ["Mega"] = 91.88, ["Mega|Ride"] = 170.4, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://7195311687"] = {name = "Mythic Egg", prices = {["default"] = 23.63}},
    ["rbxassetid://102330087609546"] = {name = "Fire Mare", prices = {["default"] = 4.98, ["Fly"] = 36.75, ["Ride"] = 33.23, ["Fly|Ride"] = 105.52, ["Neon"] = 28.94, ["Neon|Ride"] = 56.43, ["Neon|Fly|Ride"] = 143.59, ["Mega"] = 255.06, ["Mega|Fly"] = 656.25, ["Mega|Ride"] = 306.23}},
    ["rbxassetid://16659215347"] = {name = "Candyfloss Chick", prices = {["default"] = 959.7, ["Ride"] = 892.5, ["Fly|Ride"] = 945.99, ["Neon|Fly|Ride"] = 2756.25, ["Mega|Fly|Ride"] = 12402.77}},
    ["rbxassetid://9281950769"] = {name = "Sugar Glider", prices = {["default"] = 1304.6, ["Ride"] = 1286.24, ["Fly|Ride"] = 1229.81, ["Neon|Fly|Ride"] = 4100.56, ["Mega|Fly|Ride"] = 14686.88}},
    ["rbxassetid://15485137935"] = {name = "Fleur De Ice", prices = {["default"] = 11.58, ["Fly"] = 402.71, ["Ride"] = 26.24, ["Fly|Ride"] = 97.58, ["Neon"] = 65.63, ["Neon|Ride"] = 87.93, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 458.76, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 658.31}},
    ["rbxassetid://6498256269"] = {name = "Ocean Egg", prices = {["default"] = 41.82}},
    ["rbxassetid://8704877940"] = {name = "Lavender Dragon", prices = {["default"] = 81.36, ["Fly"] = 93.22, ["Ride"] = 74.64, ["Fly|Ride"] = 130.39, ["Neon|Ride"] = 400.75, ["Neon|Fly|Ride"] = 420, ["Mega|Fly|Ride"] = 1815.32}},
    ["rbxassetid://13685038182"] = {name = "Leviathan", prices = {["default"] = 76.31, ["Ride"] = 136.87, ["Fly|Ride"] = 162.88, ["Neon"] = 450.19, ["Neon|Ride"] = 420, ["Neon|Fly|Ride"] = 514.32, ["Mega|Fly|Ride"] = 1947.75}},
    ["rbxassetid://4797806358"] = {name = "Diamond Dragon", prices = {["default"] = 3.26, ["Fly"] = 36.45, ["Ride"] = 15.73, ["Fly|Ride"] = 43.09, ["Neon"] = 38.74, ["Neon|Ride"] = 71.8, ["Neon|Fly|Ride"] = 158.59, ["Mega"] = 612.44, ["Mega|Fly|Ride"] = 600.11}},
    ["rbxassetid://5862774327"] = {name = "Cerberus", prices = {["default"] = 59.82, ["Fly"] = 70.66, ["Ride"] = 64.3, ["Fly|Ride"] = 146.88, ["Neon|Ride"] = 342.89, ["Neon|Fly|Ride"] = 328.13, ["Mega|Fly|Ride"] = 1114.49}},
    ["rbxassetid://74012786571707"] = {name = "Three Blind Mice", prices = {["default"] = 3.26, ["Ride"] = 22.32, ["Fly|Ride"] = 160.74, ["Neon"] = 21, ["Neon|Ride"] = 143.59, ["Neon|Fly|Ride"] = 428.66, ["Mega"] = 143.07, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 534.75}},
    ["rbxassetid://15931348363"] = {name = "Criosphinx", prices = {["default"] = 10.47, ["Fly"] = 37.53, ["Ride"] = 26.25, ["Fly|Ride"] = 65.63, ["Neon"] = 57.87, ["Neon|Ride"] = 103.58, ["Neon|Fly|Ride"] = 140.94, ["Mega"] = 1050, ["Mega|Fly|Ride"] = 409.5}},
    ["rbxassetid://118278167134251"] = {name = "Influencer Gibbon", prices = {["default"] = 18.38, ["Ride"] = 61.42, ["Neon"] = 131.25, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 628.87, ["Mega|Ride"] = 564.76, ["Mega|Fly|Ride"] = 1179.3}},
    ["rbxassetid://17059982206"] = {name = "Dimorphodon", prices = {["default"] = 10.49, ["Fly"] = 85.72, ["Ride"] = 30.9, ["Fly|Ride"] = 59.01, ["Neon"] = 143.59, ["Neon|Ride"] = 112.98, ["Neon|Fly|Ride"] = 105, ["Mega|Fly|Ride"] = 526.18}},
    ["rbxassetid://119212313534429"] = {name = "Giant Panda", prices = {["default"] = 6386.78, ["Ride"] = 5570.25, ["Fly|Ride"] = 5643.75, ["Neon"] = 35429.63, ["Neon|Fly|Ride"] = 24287.17}},
    ["rbxassetid://6060998707"] = {name = "Frost Fury", prices = {["default"] = 236.49, ["Fly"] = 287.44, ["Ride"] = 219.19, ["Fly|Ride"] = 262.5, ["Neon"] = 656.25, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 555.96, ["Mega|Fly|Ride"] = 1666.88}},
    ["rbxassetid://88882779021298"] = {name = "Kitty Bat", prices = {["default"] = 18.38, ["Fly"] = 50.37, ["Ride"] = 49.29, ["Fly|Ride"] = 101.07, ["Neon"] = 68.16, ["Neon|Fly"] = 169.32, ["Neon|Ride"] = 86.63, ["Neon|Fly|Ride"] = 171.47, ["Mega"] = 345.19, ["Mega|Ride"] = 329.44, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://16441372760"] = {name = "Diamond Mahi Mahi", prices = {["default"] = 2.1, ["Ride"] = 15.74, ["Fly|Ride"] = 52.47, ["Neon"] = 26.25, ["Neon|Ride"] = 76.79, ["Mega"] = 456.75, ["Mega|Fly|Ride"] = 1529.94}},
    ["rbxassetid://3199974169"] = {name = "Royal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://84714602656867"] = {name = "Slimingo", prices = {["default"] = 28.88, ["Fly"] = 110.23, ["Ride"] = 64.3, ["Fly|Ride"] = 133.88, ["Neon"] = 120.75, ["Neon|Fly"] = 306.21, ["Neon|Ride"] = 143.59, ["Neon|Fly|Ride"] = 286.14, ["Mega"] = 353.07, ["Mega|Ride"] = 418.69, ["Mega|Fly|Ride"] = 714.78}},
    ["rbxassetid://3409443710"] = {name = "Giraffe", prices = {["default"] = 15449.04, ["Ride"] = 15444.63, ["Fly|Ride"] = 11812.5, ["Neon|Fly|Ride"] = 22312.5, ["Mega|Fly|Ride"] = 131250}},
    ["rbxassetid://121215031043780"] = {name = "Velocirooster", prices = {["default"] = 80.07, ["Ride"] = 102.27, ["Fly|Ride"] = 182.44, ["Neon"] = 328.13, ["Neon|Ride"] = 373.47, ["Neon|Fly|Ride"] = 384.67, ["Mega"] = 2286.82, ["Mega|Fly|Ride"] = 1833.54}},
    ["rbxassetid://5067925034"] = {name = "Ninja Monkey", prices = {["default"] = 52.43, ["Fly"] = 100.09, ["Ride"] = 84, ["Fly|Ride"] = 124.78, ["Neon|Fly"] = 458.73, ["Neon|Ride"] = 338.34, ["Neon|Fly|Ride"] = 335.98, ["Mega|Fly|Ride"] = 1470}},
    ["rbxassetid://10618035564"] = {name = "Baku", prices = {["default"] = 7.87, ["Ride"] = 21.45, ["Fly|Ride"] = 51.19, ["Neon"] = 152.78, ["Neon|Ride"] = 91.76, ["Neon|Fly|Ride"] = 137.11, ["Mega"] = 385.8, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 390.96}},
    ["rbxassetid://13665641282"] = {name = "Shark Puppy", prices = {["default"] = 485.63, ["Fly"] = 590.63, ["Ride"] = 498.75, ["Fly|Ride"] = 590.63, ["Neon"] = 2277.97, ["Neon|Ride"] = 1470, ["Neon|Fly|Ride"] = 1653.52, ["Mega|Ride"] = 6287.12, ["Mega|Fly|Ride"] = 6059.82}},
    ["rbxassetid://119447343321908"] = {name = "Tealwood Monster", prices = {["default"] = 4.6, ["Ride"] = 94.5, ["Neon"] = 20.87, ["Neon|Ride"] = 101.98, ["Neon|Fly|Ride"] = 214.34, ["Mega"] = 131.1, ["Mega|Ride"] = 190.14, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://85568505745239"] = {name = "Latte Kitsune", prices = {["default"] = 90.57, ["Fly"] = 131.25, ["Ride"] = 114.08, ["Fly|Ride"] = 169.32, ["Neon"] = 404.25, ["Neon|Fly"] = 1000.77, ["Neon|Ride"] = 438.98, ["Neon|Fly|Ride"] = 459.38, ["Mega"] = 1928.91, ["Mega|Fly|Ride"] = 1564.5}},
    ["rbxassetid://3181727727"] = {name = "Griffin", prices = {["default"] = 10.59, ["Fly"] = 18.31, ["Ride"] = 19.04, ["Fly|Ride"] = 38.06, ["Neon"] = 42.88, ["Neon|Fly"] = 153.67, ["Neon|Fly|Ride"] = 93.19, ["Mega"] = 2571.86, ["Mega|Fly|Ride"] = 557.25}},
    ["rbxassetid://4822753215"] = {name = "Golden Egg", prices = {["default"] = 14.44}},
    ["rbxassetid://116463571924920"] = {name = "Prismatic Butterfly", prices = {["default"] = 65.63, ["Fly"] = 169.78, ["Ride"] = 76.13, ["Fly|Ride"] = 131.25, ["Neon"] = 319.32, ["Neon|Fly"] = 1714.38, ["Neon|Ride"] = 357.89, ["Neon|Fly|Ride"] = 572.25, ["Mega"] = 1283.8, ["Mega|Ride"] = 1337.38, ["Mega|Fly|Ride"] = 1253.27}},
    ["rbxassetid://8596153183"] = {name = "Chameleon", prices = {["default"] = 11.46, ["Fly"] = 106.32, ["Ride"] = 28.94, ["Fly|Ride"] = 107.16, ["Neon"] = 95.82, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 91.8, ["Neon|Fly|Ride"] = 223.13, ["Mega|Ride"] = 511.88, ["Mega|Fly|Ride"] = 715.82}},
    ["rbxassetid://110774856122162"] = {name = "Gemstone Egg", prices = {["default"] = 13.81}},
    ["rbxassetid://14892649590"] = {name = "Dire Stag", prices = {["default"] = 27.56, ["Fly"] = 209.99, ["Ride"] = 48.35, ["Fly|Ride"] = 306.21, ["Neon"] = 285.03, ["Neon|Ride"] = 214.32, ["Neon|Fly|Ride"] = 472.54, ["Mega"] = 1052.34, ["Mega|Fly|Ride"] = 1027.69}},
    ["rbxassetid://106744890070136"] = {name = "Oakee Wizard", prices = {["default"] = 2.1, ["Neon"] = 14.22, ["Neon|Ride"] = 143.59, ["Neon|Fly|Ride"] = 321.57, ["Mega"] = 105, ["Mega|Ride"] = 143.6, ["Mega|Fly|Ride"] = 414.1}},
    ["rbxassetid://9938967576"] = {name = "Chocolate Chow-Chow", prices = {["default"] = 15.75, ["Ride"] = 28.87, ["Fly|Ride"] = 65.62, ["Neon"] = 106.74, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 268.2, ["Mega"] = 600.11, ["Mega|Ride"] = 615.13, ["Mega|Fly|Ride"] = 615.13}},
    ["rbxassetid://9174893483"] = {name = "Mechapup", prices = {["default"] = 351.5, ["Fly"] = 428.66, ["Ride"] = 262.5, ["Fly|Ride"] = 418.69, ["Neon"] = 2001.54, ["Neon|Ride"] = 1391.86, ["Neon|Fly|Ride"] = 1328.8, ["Mega|Fly|Ride"] = 5893.84}},
    ["rbxassetid://15292843858"] = {name = "Mecha Meow", prices = {["default"] = 32.82, ["Fly"] = 107.18, ["Ride"] = 57.72, ["Fly|Ride"] = 118.13, ["Neon"] = 153.46, ["Neon|Ride"] = 236.25, ["Mega"] = 762.19, ["Mega|Ride"] = 572.25, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://15931200262"] = {name = "Cactus Friend", prices = {["default"] = 44.62, ["Ride"] = 63, ["Fly|Ride"] = 140.44, ["Neon"] = 856.12, ["Neon|Ride"] = 243.24, ["Neon|Fly|Ride"] = 277.46, ["Mega"] = 1376.25, ["Mega|Fly|Ride"] = 1161.57}},
    ["rbxassetid://127221459636244"] = {name = "Strawberry Shortcake Ducky", prices = {["default"] = 19.3, ["Fly"] = 100.75, ["Ride"] = 52.49, ["Fly|Ride"] = 147.8, ["Neon"] = 94.95, ["Neon|Ride"] = 135.02, ["Neon|Fly|Ride"] = 286.1, ["Mega"] = 262.49, ["Mega|Ride"] = 325.5, ["Mega|Fly|Ride"] = 503.99}},
    ["rbxassetid://4470748644"] = {name = "Frost Dragon", prices = {["default"] = 11287.5, ["Fly"] = 11796.79, ["Ride"] = 13125, ["Fly|Ride"] = 8333.06, ["Neon|Fly|Ride"] = 15750, ["Mega|Fly|Ride"] = 41671.88}},
    ["rbxassetid://15365667976"] = {name = "Chocolate Chip Bat Dragon", prices = {["default"] = 1417.49, ["Fly"] = 1781.03, ["Ride"] = 1311.19, ["Fly|Ride"] = 1433.24, ["Neon"] = 6880.6, ["Neon|Fly|Ride"] = 4038.45, ["Mega|Fly|Ride"] = 13597.5}},
    ["rbxassetid://16898343164"] = {name = "Pirate Ghost Capuchin Monkey", prices = {["default"] = 341.85, ["Fly"] = 364.37, ["Ride"] = 308.1, ["Fly|Ride"] = 328.13, ["Neon"] = 4283.19, ["Neon|Ride"] = 1968.75, ["Neon|Fly|Ride"] = 2284.69, ["Mega"] = 14437.5, ["Mega|Fly|Ride"] = 6429.65}},
    ["rbxassetid://6404812772"] = {name = "Golden Ladybug", prices = {["default"] = 12.57, ["Fly"] = 34.13, ["Ride"] = 22.32, ["Fly|Ride"] = 32.82, ["Neon"] = 124.31, ["Neon|Fly"] = 128.6, ["Neon|Ride"] = 84, ["Neon|Fly|Ride"] = 101.07, ["Mega|Ride"] = 482.24, ["Mega|Fly|Ride"] = 433.9}},
    ["rbxassetid://95029455226760"] = {name = "Easter Bunny", prices = {["default"] = 3.93, ["Ride"] = 34.12, ["Neon"] = 18.24, ["Neon|Fly"] = 79.31, ["Neon|Ride"] = 55.54, ["Neon|Fly|Ride"] = 111.46, ["Mega"] = 136.5, ["Mega|Fly|Ride"] = 564.38}},
    ["rbxassetid://5307473113"] = {name = "Kitsune", prices = {["default"] = 32.82, ["Fly"] = 44.48, ["Ride"] = 34.3, ["Fly|Ride"] = 91.65, ["Neon"] = 185.07, ["Neon|Ride"] = 135.19, ["Neon|Fly|Ride"] = 143.6, ["Mega|Fly|Ride"] = 668.7}},
    ["rbxassetid://4797806780"] = {name = "Golden Dragon", prices = {["default"] = 2.1, ["Fly"] = 18.8, ["Ride"] = 13.77, ["Fly|Ride"] = 39.25, ["Neon"] = 23.63, ["Neon|Fly"] = 170.63, ["Neon|Ride"] = 38.74, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 200.41, ["Mega|Ride"] = 229.34}},
    ["rbxassetid://135649428081307"] = {name = "Sakura Spirit", prices = {["default"] = 311.06, ["Fly"] = 317.62, ["Ride"] = 332.17, ["Fly|Ride"] = 315, ["Neon"] = 2293.55, ["Neon|Ride"] = 1271.86, ["Neon|Fly|Ride"] = 1223.71, ["Mega|Fly|Ride"] = 4539.97}},
    ["rbxassetid://11109110190"] = {name = "White Amazon", prices = {["default"] = 22.32, ["Fly"] = 41.29, ["Ride"] = 31.77, ["Fly|Ride"] = 78.75, ["Neon"] = 97.05, ["Neon|Ride"] = 122.73, ["Neon|Fly|Ride"] = 236.25, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 635.39}},
    ["rbxassetid://9475753542"] = {name = "Golden Albatross", prices = {["default"] = 6.15, ["Fly"] = 27.07, ["Ride"] = 20.36, ["Fly|Ride"] = 80.07, ["Neon"] = 70.88, ["Neon|Fly"] = 113.7, ["Neon|Ride"] = 84.89, ["Neon|Fly|Ride"] = 105, ["Mega"] = 500.46, ["Mega|Ride"] = 458.76, ["Mega|Fly|Ride"] = 714.78}},
    ["rbxassetid://12778628831"] = {name = "Emperor Gorilla", prices = {["default"] = 380.63, ["Fly"] = 525, ["Ride"] = 288.75, ["Fly|Ride"] = 458.73, ["Mega|Fly|Ride"] = 8858.98}},
    ["rbxassetid://13672542902"] = {name = "Hot Doggo", prices = {["default"] = 1542.93, ["Ride"] = 1581.09, ["Fly|Ride"] = 1526.44, ["Neon"] = 6116.85, ["Neon|Ride"] = 4572, ["Neon|Fly|Ride"] = 4400.58, ["Mega|Fly|Ride"] = 19575.03}},
    ["rbxassetid://8070897995"] = {name = "Ice Golem", prices = {["default"] = 40.68, ["Fly"] = 57.88, ["Ride"] = 51.19, ["Fly|Ride"] = 76.39, ["Neon|Ride"] = 186.44, ["Neon|Fly|Ride"] = 256.93, ["Mega|Fly|Ride"] = 1048.69}},
    ["rbxassetid://128225904426926"] = {name = "Rose Dragon", prices = {["default"] = 202.13, ["Fly"] = 223.13, ["Ride"] = 196.88, ["Fly|Ride"] = 252.68, ["Neon"] = 552.23, ["Neon|Fly"] = 714.7, ["Neon|Ride"] = 679.68, ["Neon|Fly|Ride"] = 564.58, ["Mega|Fly|Ride"] = 2630.25}},
    ["rbxassetid://13883274830"] = {name = "Pirate Hermit Crab", prices = {["default"] = 28.61, ["Fly"] = 91.77, ["Ride"] = 28.88, ["Fly|Ride"] = 105, ["Neon"] = 207.88, ["Neon|Fly"] = 428.61, ["Neon|Ride"] = 204.67, ["Neon|Fly|Ride"] = 294.68, ["Mega"] = 721.88, ["Mega|Ride"] = 917.51, ["Mega|Fly|Ride"] = 1745.63}},
    ["rbxassetid://95213400890066"] = {name = "Diamond Hummingbird", prices = {["default"] = 186.47, ["Ride"] = 268.95, ["Fly|Ride"] = 291.3, ["Neon"] = 1571.88, ["Neon|Fly|Ride"] = 1714.38, ["Mega|Ride"] = 4002.46, ["Mega|Fly|Ride"] = 3999.24}},
    ["rbxassetid://10453528102"] = {name = "Diamond Butterfly", prices = {["default"] = 1311.19, ["Ride"] = 1619.21, ["Fly|Ride"] = 1181.24, ["Neon|Ride"] = 7773.59, ["Neon|Fly|Ride"] = 6713.89, ["Mega|Fly|Ride"] = 28462.93}},
    ["rbxassetid://12778628650"] = {name = "Astronaut Gorilla", prices = {["default"] = 78.75, ["Ride"] = 48.97, ["Neon"] = 305.13, ["Neon|Ride"] = 243.24, ["Neon|Fly|Ride"] = 400.79, ["Mega|Ride"] = 2357.55, ["Mega|Fly|Ride"] = 1058.76}},
    ["rbxassetid://4708551306"] = {name = "Kangaroo", prices = {["default"] = 720.44, ["Ride"] = 662.82, ["Fly|Ride"] = 656.25, ["Neon|Ride"] = 1947.96, ["Neon|Fly|Ride"] = 1311.19, ["Mega|Fly|Ride"] = 3018.75}},
    ["rbxassetid://9542440966"] = {name = "Capricorn", prices = {["default"] = 28.93, ["Fly"] = 57.18, ["Ride"] = 45.51, ["Fly|Ride"] = 84, ["Neon"] = 207.88, ["Neon|Ride"] = 513.45, ["Neon|Fly|Ride"] = 247.74, ["Mega|Fly|Ride"] = 823.78}},
    ["rbxassetid://9678195673"] = {name = "Ancient Dragon", prices = {["default"] = 2.1, ["Fly"] = 24.82, ["Ride"] = 16.09, ["Fly|Ride"] = 45.62, ["Neon"] = 16.07, ["Neon|Fly"] = 70.88, ["Neon|Ride"] = 32.8, ["Neon|Fly|Ride"] = 93.19, ["Mega"] = 104.98, ["Mega|Ride"] = 143.6, ["Mega|Fly|Ride"] = 238.65}},
    ["rbxassetid://132388343771587"] = {name = "Kelp Captain", prices = {["default"] = 42, ["Ride"] = 66.54, ["Fly|Ride"] = 229.38, ["Neon"] = 229.31, ["Neon|Ride"] = 252.36, ["Mega"] = 1376.25}},
    ["rbxassetid://15148532648"] = {name = "Werewolf", prices = {["default"] = 380.49, ["Fly"] = 486.52, ["Ride"] = 355.08, ["Fly|Ride"] = 371.46, ["Neon|Ride"] = 1640.63, ["Neon|Fly|Ride"] = 1456.88, ["Mega|Fly|Ride"] = 6117.39}},
    ["rbxassetid://86323568215409"] = {name = "Tortoiseshell Guinea Pig", prices = {["default"] = 425.52, ["Ride"] = 392.44, ["Fly|Ride"] = 853.13, ["Neon"] = 2142.97}},
    ["rbxassetid://5973019152"] = {name = "Robo Dog", prices = {["default"] = 15.74, ["Fly"] = 20.14, ["Ride"] = 19.3, ["Fly|Ride"] = 38.96, ["Neon"] = 286.1, ["Neon|Ride"] = 100.74, ["Neon|Fly|Ride"] = 124.69, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://7734928470"] = {name = "Halloween Golden Mummy Cat", prices = {["default"] = 6.56, ["Fly"] = 32.82, ["Ride"] = 19.69, ["Fly|Ride"] = 57.74, ["Neon"] = 52.5, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 134.44, ["Mega"] = 685.84, ["Mega|Ride"] = 3304.88, ["Mega|Fly|Ride"] = 606.38}},
    ["rbxassetid://137429532189183"] = {name = "Fire Stallion", prices = {["default"] = 2.6, ["Ride"] = 32.82, ["Fly|Ride"] = 91.74, ["Neon"] = 15.61, ["Neon|Fly"] = 306.21, ["Neon|Ride"] = 57.87, ["Neon|Fly|Ride"] = 169.75, ["Mega"] = 103.69, ["Mega|Ride"] = 182.13, ["Mega|Fly|Ride"] = 277.39}},
    ["rbxassetid://7215324578"] = {name = "Axolotl", prices = {["default"] = 36.15, ["Fly"] = 43.29, ["Ride"] = 44.54, ["Fly|Ride"] = 100.38, ["Neon"] = 315, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 211.32, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://111805565268081"] = {name = "Black Widow", prices = {["default"] = 24.93, ["Ride"] = 106.32, ["Fly|Ride"] = 306.21, ["Neon"] = 281.65, ["Neon|Ride"] = 300.02, ["Neon|Fly|Ride"] = 695.63, ["Mega"] = 589.5, ["Mega|Ride"] = 1031.98, ["Mega|Fly|Ride"] = 847.65}},
    ["rbxassetid://103653773461193"] = {name = "Sunglider", prices = {["default"] = 9.18, ["Fly"] = 32.78, ["Ride"] = 27.77, ["Fly|Ride"] = 45.94, ["Neon"] = 91.75, ["Neon|Ride"] = 73.98, ["Neon|Fly|Ride"] = 178.52, ["Mega"] = 472.59, ["Mega|Ride"] = 261.19, ["Mega|Fly|Ride"] = 396.77}},
    ["rbxassetid://6498256069"] = {name = "Shark", prices = {["default"] = 29.59, ["Fly"] = 71.8, ["Ride"] = 42.19, ["Fly|Ride"] = 81.38, ["Neon|Ride"] = 253.32, ["Neon|Fly|Ride"] = 280.77, ["Mega"] = 2100, ["Mega|Fly|Ride"] = 874.13}},
    ["rbxassetid://8663440945"] = {name = "Lunar Gold Tiger", prices = {["default"] = 2.1, ["Fly"] = 47.25, ["Ride"] = 15.51, ["Fly|Ride"] = 40.68, ["Neon"] = 20.36, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 101.06, ["Mega"] = 1714.59, ["Mega|Ride"] = 283.42, ["Mega|Fly|Ride"] = 290.07}},
    ["rbxassetid://94185217299816"] = {name = "Dracula Parrot", prices = {["default"] = 3.93, ["Fly"] = 26.25, ["Ride"] = 28.6, ["Fly|Ride"] = 66.15, ["Neon"] = 21, ["Neon|Fly"] = 242.43, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 141.74, ["Mega"] = 257.19, ["Mega|Fly"] = 214.34, ["Mega|Ride"] = 170.14, ["Mega|Fly|Ride"] = 428.66}},
    ["rbxassetid://4621220431"] = {name = "Golden Rat", prices = {["default"] = 45.94, ["Fly"] = 153.72, ["Ride"] = 50.87, ["Fly|Ride"] = 76.84, ["Neon"] = 316.1, ["Neon|Ride"] = 260.34, ["Neon|Fly|Ride"] = 294, ["Mega|Fly|Ride"] = 983.25}},
    ["rbxassetid://11506045996"] = {name = "Strawberry Shortcake Bat Dragon", prices = {["default"] = 1752.18, ["Fly"] = 1950.34, ["Ride"] = 1618.32, ["Fly|Ride"] = 1706.25, ["Neon|Ride"] = 4821.66, ["Neon|Fly|Ride"] = 4012.24, ["Mega|Fly|Ride"] = 11383.32}},
    ["rbxassetid://11758583912"] = {name = "Winged Tiger", prices = {["default"] = 585.38, ["Fly"] = 439.72, ["Ride"] = 379.32, ["Fly|Ride"] = 523.68, ["Neon"] = 2142.97, ["Neon|Fly|Ride"] = 2396.13, ["Mega|Fly|Ride"] = 7612.5}},
    ["rbxassetid://101160794933271"] = {name = "Matcha Cat", prices = {["default"] = 306.22, ["Ride"] = 342.57, ["Fly|Ride"] = 366.19, ["Neon"] = 1407.93, ["Neon|Ride"] = 1496.25, ["Mega|Fly|Ride"] = 5853.12}},
    ["rbxassetid://13892790514"] = {name = "Urban Egg", prices = {["default"] = 39.38}},
    ["rbxassetid://13104109574"] = {name = "Spinosaurus", prices = {["default"] = 28.61, ["Fly"] = 93.24, ["Ride"] = 41.32, ["Fly|Ride"] = 120.91, ["Neon"] = 210, ["Neon|Ride"] = 259.88, ["Neon|Fly|Ride"] = 418.98, ["Mega|Fly|Ride"] = 1231.12}},
    ["rbxassetid://4115248712"] = {name = "Shadow Dragon", prices = {["default"] = 32148.18, ["Fly"] = 23575.34, ["Ride"] = 25993.72, ["Fly|Ride"] = 17062.5, ["Neon|Fly|Ride"] = 35437.5, ["Mega|Fly|Ride"] = 108055.5}},
    ["rbxassetid://71457697470071"] = {name = "Arctic Dusk Dragon", prices = {["default"] = 129.94, ["Fly"] = 169.78, ["Ride"] = 156.18, ["Fly|Ride"] = 228.38, ["Neon"] = 542.64, ["Neon|Fly"] = 1080.27, ["Neon|Ride"] = 533.7, ["Neon|Fly|Ride"] = 473.94, ["Mega"] = 1894.61, ["Mega|Ride"] = 6422.45, ["Mega|Fly|Ride"] = 1564.5}},
    ["rbxassetid://8566683457"] = {name = "Giant Gold Scarab", prices = {["default"] = 224.84, ["Ride"] = 282.68, ["Fly|Ride"] = 286.1, ["Neon|Ride"] = 1704.73, ["Neon|Fly|Ride"] = 1682.47, ["Mega|Fly|Ride"] = 4286.44}},
    ["rbxassetid://16116063171"] = {name = "Rainbow Dragon", prices = {["default"] = 111.45, ["Fly"] = 153.72, ["Ride"] = 124.31, ["Fly|Ride"] = 183.75, ["Neon"] = 2571.56, ["Neon|Ride"] = 459.38, ["Neon|Fly|Ride"] = 612.43, ["Mega"] = 14288.8, ["Mega|Fly|Ride"] = 2141.09}},
    ["rbxassetid://9938967130"] = {name = "Black Chow-Chow", prices = {["default"] = 15.09, ["Fly"] = 52.5, ["Ride"] = 30.19, ["Fly|Ride"] = 87.47, ["Neon"] = 141.86, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 272.21, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://116467943923352"] = {name = "Haetae", prices = {["default"] = 3937.39, ["Ride"] = 4143.92, ["Fly|Ride"] = 4216.27, ["Neon|Ride"] = 14143.5, ["Neon|Fly|Ride"] = 14299.93, ["Mega|Fly|Ride"] = 52325.44}},
    ["rbxassetid://6531232495"] = {name = "Peacock", prices = {["default"] = 20.08, ["Fly"] = 48.55, ["Ride"] = 31.1, ["Fly|Ride"] = 52.43, ["Neon|Ride"] = 201.46, ["Neon|Fly|Ride"] = 164.06, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://12557346746"] = {name = "Naga Dragon", prices = {["default"] = 23.61, ["Fly"] = 91.88, ["Ride"] = 37.79, ["Fly|Ride"] = 88.3, ["Neon|Ride"] = 158.59, ["Neon|Fly|Ride"] = 243.5, ["Mega"] = 1376.25, ["Mega|Fly|Ride"] = 1058.61}},
    ["rbxassetid://127697654557674"] = {name = "Candicorn", prices = {["default"] = 761.25, ["Fly"] = 1000.9, ["Ride"] = 766.5, ["Fly|Ride"] = 913.5, ["Neon"] = 2035.82, ["Neon|Ride"] = 1896.33, ["Neon|Fly|Ride"] = 1764, ["Mega|Ride"] = 6325.71, ["Mega|Fly|Ride"] = 5435.58}},
    ["rbxassetid://4281674580"] = {name = "King Bee", prices = {["default"] = 14.44, ["Fly"] = 25.19, ["Ride"] = 20.98, ["Fly|Ride"] = 44.09, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 107.63, ["Neon|Fly|Ride"] = 131.25, ["Mega|Fly|Ride"] = 879.38}},
    ["rbxassetid://17822543288"] = {name = "Blue Betta Fish", prices = {["default"] = 14.43, ["Ride"] = 35.57, ["Fly|Ride"] = 146.81, ["Neon"] = 100.74, ["Neon|Ride"] = 114.7, ["Neon|Fly|Ride"] = 714.78, ["Mega|Fly|Ride"] = 428.66}},
    ["rbxassetid://102300026415493"] = {name = "Moose Calf", prices = {["default"] = 85.31, ["Fly"] = 286.14, ["Ride"] = 95.82, ["Fly|Ride"] = 249.38, ["Neon"] = 570.05, ["Neon|Ride"] = 420, ["Neon|Fly|Ride"] = 534.75, ["Mega|Ride"] = 4027.11, ["Mega|Fly|Ride"] = 2562.65}},
    ["rbxassetid://78419574214060"] = {name = "Christmas Spirit", prices = {["default"] = 15.75, ["Fly"] = 37.06, ["Ride"] = 31.49, ["Fly|Ride"] = 78.75, ["Neon"] = 36.72, ["Neon|Fly"] = 158.59, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 143.6, ["Mega"] = 173.25, ["Mega|Fly"] = 493.5, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 347.82}},
    ["rbxassetid://130642623661179"] = {name = "Cryptid", prices = {["default"] = 4200, ["Fly"] = 5353.48, ["Ride"] = 3540.22, ["Fly|Ride"] = 3884.88, ["Neon"] = 9327.8, ["Neon|Ride"] = 9328.47, ["Neon|Fly|Ride"] = 7350, ["Mega"] = 64296.35, ["Mega|Fly|Ride"] = 34291.39}},
    ["rbxassetid://101130894252942"] = {name = "Peach Owl", prices = {["default"] = 61.95, ["Fly"] = 128.61, ["Ride"] = 57.75, ["Fly|Ride"] = 173.18, ["Neon"] = 200.39, ["Neon|Ride"] = 352.09, ["Neon|Fly|Ride"] = 359, ["Mega|Ride"] = 1858.18, ["Mega|Fly|Ride"] = 1789.13}},
    ["rbxassetid://4440866649"] = {name = "Owl", prices = {["default"] = 6825, ["Ride"] = 7815.36, ["Fly|Ride"] = 6496.88, ["Neon|Fly|Ride"] = 13781.25, ["Mega|Fly|Ride"] = 55709.57}},
    ["rbxassetid://6836687169"] = {name = "Golden Griffin", prices = {["default"] = 2.1, ["Fly"] = 18.88, ["Ride"] = 14.44, ["Fly|Ride"] = 34.13, ["Neon"] = 21.45, ["Neon|Fly"] = 77.44, ["Neon|Ride"] = 37.51, ["Neon|Fly|Ride"] = 120.75, ["Mega"] = 443.85, ["Mega|Ride"] = 158.62, ["Mega|Fly|Ride"] = 281.86}},
    ["rbxassetid://76198828333546"] = {name = "Hippogriff", prices = {["default"] = 15.75, ["Fly"] = 34.13, ["Ride"] = 27.57, ["Fly|Ride"] = 45.88, ["Neon|Fly"] = 285.86, ["Neon|Ride"] = 572.18, ["Neon|Fly|Ride"] = 153.57, ["Mega|Ride"] = 1198.99, ["Mega|Fly|Ride"] = 624.75}},
    ["rbxassetid://112567270488274"] = {name = "Crystal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://10695038557"] = {name = "Maneki-Neko", prices = {["default"] = 11.81, ["Ride"] = 32.78, ["Fly|Ride"] = 77.16, ["Neon"] = 76.1, ["Neon|Ride"] = 84, ["Neon|Fly|Ride"] = 428.61, ["Mega"] = 1050, ["Mega|Ride"] = 610.32, ["Mega|Fly|Ride"] = 534.75}},
    ["rbxassetid://16911441596"] = {name = "Royal Capuchin Monkey", prices = {["default"] = 30.64, ["Fly"] = 112.27, ["Ride"] = 44.62, ["Fly|Ride"] = 105, ["Neon"] = 178.23, ["Neon|Ride"] = 173.25, ["Mega"] = 2047.5, ["Mega|Ride"] = 1049.12, ["Mega|Fly|Ride"] = 1082.34}},
    ["rbxassetid://6963387165"] = {name = "Cobra", prices = {["default"] = 12.7, ["Fly"] = 26.25, ["Ride"] = 19.69, ["Fly|Ride"] = 42, ["Neon|Ride"] = 143.59, ["Neon|Fly|Ride"] = 123.87, ["Mega"] = 2571.86, ["Mega|Fly|Ride"] = 458.67}},
    ["rbxassetid://3409444171"] = {name = "Safari Egg", prices = {["default"] = 8888.24}},
    ["rbxassetid://3743740864"] = {name = "Jungle Egg", prices = {["default"] = 4118.63}},
    ["rbxassetid://10321884333"] = {name = "Japan Egg", prices = {["default"] = 20.34}},
    ["rbxassetid://11109117895"] = {name = "Diamond Amazon", prices = {["default"] = 221.82, ["Fly"] = 306.29, ["Ride"] = 262.5, ["Fly|Ride"] = 432.89, ["Neon|Fly|Ride"] = 1714.38, ["Mega|Fly|Ride"] = 7859.17}},
    ["rbxassetid://102144672439627"] = {name = "Berry Cool Cube", prices = {["default"] = 13.12, ["Fly"] = 96.47, ["Ride"] = 39, ["Fly|Ride"] = 141.86, ["Neon"] = 72.19, ["Neon|Ride"] = 140.44, ["Neon|Fly|Ride"] = 228.11, ["Mega"] = 380.63, ["Mega|Ride"] = 480.64, ["Mega|Fly|Ride"] = 535.6}},
    ["rbxassetid://17183502626"] = {name = "Garden Egg", prices = {["default"] = 8.58}},
    ["rbxassetid://16722909609"] = {name = "Striped Eggy", prices = {["default"] = 7.87, ["Ride"] = 19.67, ["Neon"] = 54.66, ["Neon|Ride"] = 249.38, ["Mega"] = 1050, ["Mega|Fly"] = 767.28, ["Mega|Ride"] = 771.57, ["Mega|Fly|Ride"] = 786.57}},
    ["rbxassetid://4440866155"] = {name = "Farm Egg", prices = {["default"] = 2362.5}},
    ["rbxassetid://88361277330582"] = {name = "Naughty Mistletroll", prices = {["default"] = 78.68, ["Ride"] = 123.38, ["Fly|Ride"] = 113.58, ["Neon"] = 262.49, ["Neon|Ride"] = 711.48, ["Neon|Fly|Ride"] = 557.19, ["Mega|Fly|Ride"] = 1283.8}},
    ["rbxassetid://12778919221"] = {name = "Yule Log Dog", prices = {["default"] = 31.5, ["Ride"] = 79.37, ["Fly|Ride"] = 158.59, ["Neon"] = 205.41, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 424.47, ["Mega"] = 916.23, ["Mega|Ride"] = 2857.99, ["Mega|Fly|Ride"] = 813.75}},
    ["rbxassetid://13104112588"] = {name = "Owlbear", prices = {["default"] = 198.18, ["Fly"] = 286.14, ["Ride"] = 185.07, ["Fly|Ride"] = 213.94, ["Neon"] = 910.76, ["Neon|Ride"] = 1305.22, ["Neon|Fly|Ride"] = 931.67, ["Mega|Fly|Ride"] = 3483.8}},
    ["rbxassetid://11192035130"] = {name = "Undead Jousting Horse", prices = {["default"] = 840.26, ["Fly"] = 2571.86, ["Ride"] = 787.48, ["Fly|Ride"] = 853.13, ["Neon"] = 4820.59, ["Neon|Ride"] = 4714.52, ["Neon|Fly|Ride"] = 4270.92, ["Mega|Fly|Ride"] = 18430.56}},
    ["rbxassetid://106575933009346"] = {name = "Fairytale Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://96044273915258"] = {name = "Endangered Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://129993159377616"] = {name = "Peahen", prices = {["default"] = 12.95, ["Fly"] = 101.07, ["Ride"] = 32.82, ["Fly|Ride"] = 107.82, ["Neon"] = 99.17, ["Neon|Ride"] = 204.75, ["Neon|Fly|Ride"] = 208.68, ["Mega"] = 560.47, ["Mega|Ride"] = 572.25, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://12732812236"] = {name = "Tio De Nadal", prices = {["default"] = 344.27, ["Ride"] = 423.3, ["Fly|Ride"] = 428.61, ["Neon|Ride"] = 2528.7, ["Neon|Fly|Ride"] = 2142.35}},
    ["rbxassetid://13936755787"] = {name = "Wrapped Doll", prices = {["default"] = 32.81}},
    ["rbxassetid://136441478335419"] = {name = "Emberlight", prices = {["default"] = 11.06, ["Ride"] = 40.69, ["Fly|Ride"] = 76.84, ["Neon"] = 57.59, ["Neon|Ride"] = 91.76, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 305.82, ["Mega|Ride"] = 458.07, ["Mega|Fly|Ride"] = 456.75}},
    ["rbxassetid://17120184484"] = {name = "Rosy Maple Moth", prices = {["default"] = 9.19, ["Fly"] = 340.92, ["Ride"] = 23.63, ["Fly|Ride"] = 94.5, ["Neon"] = 74.53, ["Neon|Ride"] = 76.85, ["Neon|Fly|Ride"] = 141.74, ["Mega"] = 428.66, ["Mega|Ride"] = 472.59, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://15932251755"] = {name = "Royal Desert Egg", prices = {["default"] = 42.87}},
    ["rbxassetid://8143039289"] = {name = "Golden Walrus", prices = {["default"] = 19.66, ["Ride"] = 28.93, ["Fly|Ride"] = 57.86, ["Neon"] = 156.45, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 254.63, ["Mega|Ride"] = 1213.08, ["Mega|Fly|Ride"] = 1049.12}},
    ["rbxassetid://12187391973"] = {name = "Firefly", prices = {["default"] = 23.44, ["Fly"] = 42.24, ["Ride"] = 30.17, ["Fly|Ride"] = 57.86, ["Neon"] = 233.6, ["Neon|Ride"] = 233.6, ["Neon|Fly|Ride"] = 171.13, ["Mega"] = 929.1, ["Mega|Fly|Ride"] = 700.84}},
    ["rbxassetid://3743647944"] = {name = "Parrot", prices = {["default"] = 5906.25, ["Fly"] = 7647.68, ["Ride"] = 5435.07, ["Fly|Ride"] = 5893.13, ["Neon|Ride"] = 13286.33, ["Neon|Fly|Ride"] = 10368.75, ["Mega|Fly|Ride"] = 31500}},
    ["rbxassetid://128454622445076"] = {name = "Dimension Drifter", prices = {["default"] = 6.55, ["Fly"] = 42.15, ["Ride"] = 24.94, ["Fly|Ride"] = 76.83, ["Neon"] = 45.94, ["Neon|Fly"] = 135.34, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 321.14, ["Mega|Ride"] = 465.94, ["Mega|Fly|Ride"] = 430.5}},
    ["rbxassetid://15931761708"] = {name = "Desert Egg", prices = {["default"] = 21}},
    ["rbxassetid://17747001377"] = {name = "Majestic Pony", prices = {["default"] = 148.98, ["Ride"] = 148.32, ["Fly|Ride"] = 281.06, ["Neon"] = 840, ["Neon|Ride"] = 571.13, ["Neon|Fly|Ride"] = 603.75, ["Mega"] = 2215.02, ["Mega|Ride"] = 2385.49, ["Mega|Fly|Ride"] = 1843.17}},
    ["rbxassetid://94487786469241"] = {name = "Vanilla Penguin", prices = {["default"] = 57.75, ["Ride"] = 82.69, ["Fly|Ride"] = 328.13, ["Neon"] = 202.34, ["Neon|Ride"] = 252, ["Neon|Fly|Ride"] = 514.32, ["Mega"] = 1086.63, ["Mega|Ride"] = 1134.84, ["Mega|Fly|Ride"] = 1086.63}},
    ["rbxassetid://6498256211"] = {name = "Octopus", prices = {["default"] = 21.17, ["Fly"] = 70.88, ["Ride"] = 28.93, ["Fly|Ride"] = 61.19, ["Neon|Ride"] = 115.49, ["Neon|Fly|Ride"] = 191.63, ["Mega"] = 872.82, ["Mega|Ride"] = 600.11, ["Mega|Fly|Ride"] = 733.01}},
    ["rbxassetid://110654583245787"] = {name = "Sea Turtle", prices = {["default"] = 2.63, ["Fly"] = 36.22, ["Ride"] = 23.3, ["Fly|Ride"] = 85.73, ["Neon"] = 18.96, ["Neon|Ride"] = 51.4, ["Neon|Fly|Ride"] = 115.49, ["Mega"] = 141.47, ["Mega|Fly"] = 572.25, ["Mega|Ride"] = 190.76, ["Mega|Fly|Ride"] = 274.31}},
    ["rbxassetid://8596147681"] = {name = "Squid", prices = {["default"] = 11.81, ["Ride"] = 27.88, ["Fly|Ride"] = 68.25, ["Neon"] = 64.32, ["Neon|Fly"] = 122.72, ["Neon|Ride"] = 83.93, ["Neon|Fly|Ride"] = 145.94, ["Mega"] = 428.66, ["Mega|Ride"] = 395.79, ["Mega|Fly|Ride"] = 543.33}},
    ["rbxassetid://9226723356"] = {name = "Winged Horse", prices = {["default"] = 19.41, ["Fly"] = 26.6, ["Ride"] = 26.24, ["Fly|Ride"] = 39.38, ["Neon"] = 105.72, ["Neon|Fly"] = 212.63, ["Neon|Ride"] = 186.44, ["Neon|Fly|Ride"] = 131.62, ["Mega|Ride"] = 642.98, ["Mega|Fly|Ride"] = 572.25}},
    ["rbxassetid://4733386633"] = {name = "Aussie Egg", prices = {["default"] = 229.69}},
    ["rbxassetid://121951206021245"] = {name = "Kiwi Kiwi", prices = {["default"] = 12.95, ["Ride"] = 119.44, ["Neon"] = 79.31, ["Mega"] = 371.86, ["Mega|Ride"] = 714.78, ["Mega|Fly|Ride"] = 997.68}},
    ["rbxassetid://9602676771"] = {name = "Diamond Albatross", prices = {["default"] = 192.91, ["Ride"] = 1429.36, ["Fly|Ride"] = 183.5, ["Neon|Fly|Ride"] = 1143.29, ["Mega|Fly|Ride"] = 6144.6}},
    ["rbxassetid://79965389436178"] = {name = "Sushi Penguin", prices = {["default"] = 42, ["Fly"] = 145.69, ["Ride"] = 90.96, ["Fly|Ride"] = 192.88, ["Neon"] = 299.52, ["Neon|Ride"] = 427.53, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 1071.61, ["Mega|Ride"] = 971.96, ["Mega|Fly|Ride"] = 1135.92}},
    ["rbxassetid://126930507653265"] = {name = "Grim Dragon", prices = {["default"] = 564.38, ["Fly"] = 656.25, ["Ride"] = 630, ["Fly|Ride"] = 577.5, ["Neon|Ride"] = 2100, ["Neon|Fly|Ride"] = 2036.91, ["Mega|Fly|Ride"] = 5244.75}},
    ["rbxassetid://87328715505907"] = {name = "Silverback Gorilla", prices = {["default"] = 164.07, ["Ride"] = 216.9, ["Fly|Ride"] = 210, ["Neon"] = 813.26, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 577.5, ["Mega"] = 2857.99, ["Mega|Fly|Ride"] = 2775.94}},
    ["rbxassetid://12733311267"] = {name = "Fool Egg", prices = {["default"] = 66.94}},
    ["rbxassetid://139472202653768"] = {name = "Admin Abuse Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://8938702589"] = {name = "Hawk", prices = {["default"] = 8.52, ["Fly"] = 24.5, ["Ride"] = 20.83, ["Fly|Ride"] = 69.6, ["Neon"] = 99.75, ["Neon|Fly"] = 103.77, ["Neon|Ride"] = 100.74, ["Neon|Fly|Ride"] = 105, ["Mega|Fly|Ride"] = 428.66}},
    ["rbxassetid://8938703243"] = {name = "Fallow Deer", prices = {["default"] = 339.94, ["Ride"] = 363.57, ["Fly|Ride"] = 433.13, ["Neon"] = 1155, ["Neon|Ride"] = 1386.51, ["Neon|Fly|Ride"] = 1155}},
    ["rbxassetid://4822753124"] = {name = "Diamond Egg", prices = {["default"] = 14.15}},
    ["rbxassetid://114823420678686"] = {name = "Dragonfruit Fox", prices = {["default"] = 66.94, ["Fly"] = 131.25, ["Ride"] = 102.9, ["Fly|Ride"] = 211.59, ["Neon"] = 375.37, ["Neon|Fly"] = 572.18, ["Neon|Ride"] = 392.44, ["Neon|Fly|Ride"] = 492.19, ["Mega"] = 1686.71, ["Mega|Fly|Ride"] = 1480.97}},
    ["rbxassetid://102844319137806"] = {name = "Pineapple Owl", prices = {["default"] = 227.2, ["Ride"] = 216.57, ["Fly|Ride"] = 291.38, ["Neon"] = 920.41, ["Neon|Ride"] = 1004.07, ["Neon|Fly|Ride"] = 1125.87}},
    ["rbxassetid://82296650763619"] = {name = "Angus Bull", prices = {["default"] = 2.63, ["Fly"] = 42.88, ["Ride"] = 24.65, ["Fly|Ride"] = 57.87, ["Neon"] = 42.88, ["Neon|Ride"] = 70.88, ["Mega"] = 175.29, ["Mega|Ride"] = 211.58, ["Mega|Fly|Ride"] = 433.48}},
    ["rbxassetid://12917347755"] = {name = "Sunrise Duckling", prices = {["default"] = 12.16, ["Fly"] = 42.88, ["Ride"] = 28.27, ["Fly|Ride"] = 64.31, ["Neon"] = 141.75, ["Neon|Fly"] = 143.59, ["Neon|Ride"] = 114.12, ["Neon|Fly|Ride"] = 118.13}},
    ["rbxassetid://139217275750567"] = {name = "Winter Buck", prices = {["default"] = 9.06, ["Fly"] = 39.38, ["Ride"] = 34.3, ["Fly|Ride"] = 85.38, ["Neon"] = 45.88, ["Neon|Ride"] = 90.04, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 196.88, ["Mega|Ride"] = 325.5, ["Mega|Fly|Ride"] = 516.65}},
    ["rbxassetid://114331718573822"] = {name = "Mochi Meow", prices = {["default"] = 3.93, ["Fly"] = 332.98, ["Ride"] = 38.05, ["Fly|Ride"] = 262.5, ["Neon"] = 14.43, ["Neon|Ride"] = 44.08, ["Neon|Fly|Ride"] = 168.27, ["Mega"] = 97.05, ["Mega|Fly"] = 274.93, ["Mega|Ride"] = 177.19, ["Mega|Fly|Ride"] = 363.57}},
    ["rbxassetid://112560568221286"] = {name = "Strawberry Penguin", prices = {["default"] = 273, ["Fly"] = 427.59, ["Ride"] = 357.94, ["Fly|Ride"] = 458.73, ["Neon"] = 1576.16, ["Neon|Ride"] = 1571.88, ["Neon|Fly|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 4587.48}},
    ["rbxassetid://116818749091454"] = {name = "Dango Penguins", prices = {["default"] = 41.22, ["Fly"] = 1050, ["Ride"] = 110.25, ["Fly|Ride"] = 179.82, ["Neon"] = 313.69, ["Neon|Ride"] = 420.48, ["Neon|Fly|Ride"] = 418.69, ["Mega"] = 1390.96, ["Mega|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 1141.88}},
    ["rbxassetid://12480100169"] = {name = "Tree Kangaroo", prices = {["default"] = 65.62, ["Ride"] = 73.5, ["Fly|Ride"] = 160.74, ["Neon"] = 641.83, ["Neon|Ride"] = 336, ["Neon|Fly|Ride"] = 382.93, ["Mega|Ride"] = 1686.71, ["Mega|Fly|Ride"] = 1475.78}},
    ["rbxassetid://75106733244906"] = {name = "Golden Hummingbird", prices = {["default"] = 18.35, ["Ride"] = 58.15, ["Fly|Ride"] = 203.59, ["Neon"] = 472.54, ["Neon|Ride"] = 143.59, ["Neon|Fly|Ride"] = 171.47, ["Mega|Fly|Ride"] = 564.38}},
    ["rbxassetid://76354526914534"] = {name = "Frostclaw", prices = {["default"] = 17.99, ["Ride"] = 32.17, ["Fly|Ride"] = 286.1, ["Neon"] = 76.11, ["Neon|Ride"] = 91.33, ["Neon|Fly|Ride"] = 201.87, ["Mega"] = 311.06, ["Mega|Ride"] = 334.36, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://121712578077668"] = {name = "Blue Whale", prices = {["default"] = 2.1, ["Fly"] = 24.91, ["Ride"] = 18.12, ["Fly|Ride"] = 61.69, ["Neon"] = 15.53, ["Neon|Fly"] = 57.87, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 74.84, ["Mega"] = 85.31, ["Mega|Ride"] = 125.14, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://76035105070441"] = {name = "Fairy Bat Dragon", prices = {["default"] = 870.64, ["Fly"] = 1014.83, ["Ride"] = 945, ["Fly|Ride"] = 787.49, ["Neon"] = 2500.84, ["Neon|Ride"] = 2570.49, ["Neon|Fly|Ride"] = 2218.13, ["Mega|Fly|Ride"] = 5906.25}},
    ["rbxassetid://105346917979221"] = {name = "Aurora Fox", prices = {["default"] = 150.94, ["Fly"] = 306.29, ["Ride"] = 156.45, ["Fly|Ride"] = 183.75, ["Neon"] = 642.91, ["Neon|Ride"] = 623.44, ["Neon|Fly|Ride"] = 676.44, ["Mega"] = 10716.06, ["Mega|Ride"] = 2660.74, ["Mega|Fly|Ride"] = 2588.54}},
    ["rbxassetid://120475294381736"] = {name = "Glormy Hound", prices = {["default"] = 72.12, ["Fly"] = 153.72, ["Ride"] = 95.82, ["Fly|Ride"] = 140.13, ["Neon|Ride"] = 316.1, ["Neon|Fly|Ride"] = 400.79, ["Mega|Ride"] = 1450.97, ["Mega|Fly|Ride"] = 1227}},
    ["rbxassetid://15570696642"] = {name = "Glacier Kitsune", prices = {["default"] = 143.6, ["Fly"] = 196.88, ["Ride"] = 142.54, ["Fly|Ride"] = 282.9, ["Neon"] = 771.48, ["Neon|Ride"] = 740.4, ["Neon|Fly|Ride"] = 719.77, ["Mega"] = 10716.06, ["Mega|Fly|Ride"] = 2404.69}},
    ["rbxassetid://16548792521"] = {name = "Golden Hamster", prices = {["default"] = 23.63, ["Fly"] = 131.25, ["Ride"] = 31.48, ["Fly|Ride"] = 76.39, ["Neon"] = 106.09, ["Neon|Ride"] = 131.81, ["Neon|Fly|Ride"] = 169.32, ["Mega|Ride"] = 612.44, ["Mega|Fly|Ride"] = 774.38}},
    ["rbxassetid://12935498875"] = {name = "Field Mouse", prices = {["default"] = 283.12, ["Ride"] = 315, ["Fly|Ride"] = 567.67, ["Neon"] = 928.99, ["Neon|Ride"] = 1014.7, ["Neon|Fly|Ride"] = 1110.06, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 3985.31}},
    ["rbxassetid://16548793509"] = {name = "Diamond Hamster", prices = {["default"] = 128.61, ["Ride"] = 114.19, ["Neon|Ride"] = 427.53, ["Mega|Fly|Ride"] = 3344.27}},
    ["rbxassetid://78823655016197"] = {name = "Jekyll Hydra", prices = {["default"] = 1115.63, ["Ride"] = 958.13, ["Fly|Ride"] = 984.37, ["Neon"] = 13125, ["Neon|Ride"] = 3937.5, ["Neon|Fly|Ride"] = 4041.62, ["Mega"] = 51437.08, ["Mega|Fly|Ride"] = 16860.66}},
    ["rbxassetid://96735424372947"] = {name = "Glormy Dolphin", prices = {["default"] = 10.49, ["Fly"] = 60.37, ["Ride"] = 31.42, ["Fly|Ride"] = 108.96, ["Neon"] = 53.68, ["Neon|Ride"] = 79.31, ["Neon|Fly|Ride"] = 248.33, ["Mega"] = 291.79, ["Mega|Ride"] = 290.07, ["Mega|Fly|Ride"] = 385.85}},
    ["rbxassetid://16898331554"] = {name = "Princess Capuchin Monkey", prices = {["default"] = 42.88, ["Fly"] = 143.6, ["Ride"] = 67.35, ["Fly|Ride"] = 162.88, ["Neon"] = 183.75, ["Neon|Ride"] = 385.74, ["Neon|Fly|Ride"] = 536.74, ["Mega|Fly|Ride"] = 1286.24}},
    ["rbxassetid://4315743450"] = {name = "Queen Bee", prices = {["default"] = 85.74, ["Fly"] = 91.88, ["Ride"] = 71.97, ["Fly|Ride"] = 86.19, ["Neon|Ride"] = 410.82, ["Neon|Fly|Ride"] = 456.75, ["Mega|Fly|Ride"] = 1186.28}},
    ["rbxassetid://5067924789"] = {name = "Monkey King", prices = {["default"] = 1575, ["Ride"] = 1095.47, ["Fly|Ride"] = 958.13, ["Neon|Ride"] = 5143.1, ["Neon|Fly|Ride"] = 6144.6, ["Mega|Fly|Ride"] = 15750}},
    ["rbxassetid://10284283561"] = {name = "Black-Chested Pheasant", prices = {["default"] = 408.19, ["Fly"] = 530.46, ["Ride"] = 568.97, ["Fly|Ride"] = 513.26, ["Neon|Ride"] = 1426.16, ["Neon|Fly|Ride"] = 1260}},
    ["rbxassetid://15504845135"] = {name = "Candy Hare", prices = {["default"] = 102.38, ["Ride"] = 140.43, ["Fly|Ride"] = 244.13, ["Neon"] = 543.25, ["Neon|Ride"] = 420, ["Neon|Fly|Ride"] = 446.25, ["Mega"] = 4286.44, ["Mega|Fly|Ride"] = 1746.93}},
    ["rbxassetid://11758575657"] = {name = "Lunar Moon Bear", prices = {["default"] = 5.25, ["Fly"] = 45.94, ["Ride"] = 18.69, ["Fly|Ride"] = 60.38, ["Neon"] = 76.15, ["Neon|Ride"] = 70.73, ["Neon|Fly|Ride"] = 99.75, ["Mega"] = 590.63, ["Mega|Ride"] = 458.07, ["Mega|Fly|Ride"] = 629.05}},
    ["rbxassetid://10318105392"] = {name = "Green Butterfly", prices = {["default"] = 31.48, ["Fly"] = 78.75, ["Ride"] = 45.75, ["Fly|Ride"] = 71.8, ["Neon"] = 170.38, ["Neon|Fly"] = 227.16, ["Neon|Ride"] = 203.86, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 2077.69, ["Mega|Ride"] = 1285.94, ["Mega|Fly|Ride"] = 842.3}},
    ["rbxassetid://84813815094145"] = {name = "Mermicorn", prices = {["default"] = 1082.82, ["Ride"] = 1099.07, ["Fly|Ride"] = 1115.63, ["Neon|Fly|Ride"] = 3936.19, ["Mega|Fly|Ride"] = 15658.32}},
    ["rbxassetid://4507163112"] = {name = "Christmas Egg", prices = {["default"] = 748.13}},
    ["rbxassetid://14689005829"] = {name = "Blazing Lion", prices = {["default"] = 4724.99, ["Ride"] = 4714.52, ["Fly|Ride"] = 3909.67, ["Neon|Ride"] = 30709.6, ["Neon|Fly|Ride"] = 14437.5, ["Mega|Fly|Ride"] = 91444.41}},
    ["rbxassetid://123647431892215"] = {name = "Hero Gibbon", prices = {["default"] = 138.07, ["Fly"] = 144.37, ["Ride"] = 428.61, ["Fly|Ride"] = 282.19, ["Neon"] = 1713.31, ["Neon|Ride"] = 642.91, ["Neon|Fly|Ride"] = 928.99, ["Mega"] = 6429.65, ["Mega|Ride"] = 3415.21, ["Mega|Fly|Ride"] = 3429.14}},
    ["rbxassetid://106457467498193"] = {name = "Scorching Kaijunior", prices = {["default"] = 76.13, ["Fly"] = 143.6, ["Ride"] = 77.99, ["Fly|Ride"] = 336, ["Neon"] = 1142.21, ["Neon|Ride"] = 426.46, ["Neon|Fly|Ride"] = 514.5, ["Mega|Ride"] = 1543.13, ["Mega|Fly|Ride"] = 1555.98}},
    ["rbxassetid://10926054030"] = {name = "Chimera", prices = {["default"] = 8.52, ["Fly"] = 26.25, ["Ride"] = 28.66, ["Fly|Ride"] = 57.88, ["Neon"] = 57.87, ["Neon|Fly"] = 94.31, ["Neon|Ride"] = 76.13, ["Neon|Fly|Ride"] = 141.74, ["Mega"] = 335.99, ["Mega|Ride"] = 444.73, ["Mega|Fly|Ride"] = 570.94}},
    ["rbxassetid://9490242683"] = {name = "Golden King Penguin", prices = {["default"] = 17.07, ["Fly"] = 32.08, ["Ride"] = 26.64, ["Fly|Ride"] = 55.74, ["Neon|Ride"] = 57.46, ["Neon|Fly|Ride"] = 275.63, ["Mega"] = 1312.5, ["Mega|Ride"] = 596.38, ["Mega|Fly|Ride"] = 668.7}},
    ["rbxassetid://17119623510"] = {name = "Mushroom Friend", prices = {["default"] = 13.07, ["Fly"] = 143.6, ["Ride"] = 31.5, ["Fly|Ride"] = 68.23, ["Neon"] = 93.19, ["Neon|Ride"] = 84.71, ["Neon|Fly|Ride"] = 137.82, ["Mega"] = 903.74, ["Mega|Ride"] = 2523.11, ["Mega|Fly|Ride"] = 739.43}},
    ["rbxassetid://17174656536"] = {name = "Golden Tortoise Beetle", prices = {["default"] = 3.54, ["Fly"] = 39.38, ["Ride"] = 18.38, ["Fly|Ride"] = 58.99, ["Neon"] = 23.19, ["Neon|Ride"] = 38.26, ["Neon|Fly|Ride"] = 127.54, ["Mega"] = 301.88, ["Mega|Ride"] = 396.51, ["Mega|Fly|Ride"] = 454.37}},
    ["rbxassetid://84310117840681"] = {name = "Super Saru", prices = {["default"] = 24.68, ["Ride"] = 49.88, ["Fly|Ride"] = 154.51, ["Neon"] = 177.19, ["Neon|Ride"] = 127.32, ["Neon|Fly|Ride"] = 367.5, ["Mega"] = 577.5, ["Mega|Ride"] = 528.94}},
    ["rbxassetid://77177643028234"] = {name = "Phantom Dragon", prices = {["default"] = 183.75, ["Fly"] = 233.63, ["Ride"] = 220.84, ["Fly|Ride"] = 290.33, ["Neon"] = 810.05, ["Neon|Ride"] = 656.23, ["Neon|Fly|Ride"] = 691.68, ["Mega"] = 3214.83, ["Mega|Ride"] = 3573.83, ["Mega|Fly|Ride"] = 2591.16}},
    ["rbxassetid://6245080265"] = {name = "Metal Ox", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 14.43, ["Fly|Ride"] = 45.02, ["Neon"] = 11.82, ["Neon|Fly"] = 93.22, ["Neon|Ride"] = 24.92, ["Neon|Fly|Ride"] = 59.07, ["Mega"] = 200.41, ["Mega|Ride"] = 222.87, ["Mega|Fly|Ride"] = 195.82}},
    ["rbxassetid://3181728194"] = {name = "Unicorn", prices = {["default"] = 45.94, ["Fly"] = 105, ["Ride"] = 60.33, ["Fly|Ride"] = 128.6, ["Neon"] = 165.38, ["Neon|Fly"] = 306.21, ["Neon|Ride"] = 210.3, ["Neon|Fly|Ride"] = 261.17, ["Mega"] = 589.3, ["Mega|Ride"] = 685.3, ["Mega|Fly|Ride"] = 597.19}},
    ["rbxassetid://4708551322"] = {name = "Turtle", prices = {["default"] = 853.13, ["Ride"] = 872.82, ["Fly|Ride"] = 874.13, ["Neon|Ride"] = 2100, ["Neon|Fly|Ride"] = 1662.94, ["Mega|Fly|Ride"] = 3806.25}},
    ["rbxassetid://5721844281"] = {name = "T-Rex", prices = {["default"] = 36.72, ["Fly"] = 107.62, ["Ride"] = 45.71, ["Fly|Ride"] = 90.56, ["Neon|Ride"] = 306.22, ["Neon|Fly|Ride"] = 252, ["Mega"] = 1575, ["Mega|Fly|Ride"] = 1086.63}},
    ["rbxassetid://16127039676"] = {name = "Midnight Dragon", prices = {["default"] = 275.63, ["Ride"] = 262.5, ["Fly|Ride"] = 315, ["Neon|Ride"] = 1246.88, ["Neon|Fly|Ride"] = 988.31, ["Mega|Fly|Ride"] = 4204.83}},
    ["rbxassetid://7734925172"] = {name = "Halloween White Ghost Dragon", prices = {["default"] = 95.39, ["Fly"] = 128.62, ["Ride"] = 98.44, ["Fly|Ride"] = 131.25, ["Neon|Fly"] = 565.29, ["Neon|Ride"] = 458.6, ["Neon|Fly|Ride"] = 459.38, ["Mega|Fly|Ride"] = 1686.71}},
    ["rbxassetid://18508016126"] = {name = "Bush Elephant", prices = {["default"] = 600.11, ["Ride"] = 609.71, ["Fly|Ride"] = 655.75, ["Neon|Fly|Ride"] = 1706.24, ["Mega|Fly|Ride"] = 7297.49}},
    ["rbxassetid://78218981883168"] = {name = "Coconut Friend", prices = {["default"] = 17.04, ["Fly"] = 114.68, ["Ride"] = 39.38, ["Fly|Ride"] = 138.18, ["Neon"] = 73.5, ["Neon|Fly"] = 184.31, ["Neon|Ride"] = 107.1, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 525, ["Mega|Ride"] = 623.63, ["Mega|Fly|Ride"] = 535.81}},
    ["rbxassetid://4184878050"] = {name = "Evil Unicorn", prices = {["default"] = 3675, ["Ride"] = 4200, ["Fly|Ride"] = 3255, ["Neon"] = 13761.19, ["Neon|Ride"] = 6562.5, ["Neon|Fly|Ride"] = 6729.19, ["Mega|Fly|Ride"] = 23371.69}},
    ["rbxassetid://103896000727935"] = {name = "Aestus", prices = {["default"] = 63, ["Fly"] = 128.61, ["Ride"] = 70.74, ["Fly|Ride"] = 107.17, ["Neon"] = 263.53, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 406.91, ["Mega"] = 2143.22, ["Mega|Fly|Ride"] = 1266.57}},
    ["rbxassetid://9922229151"] = {name = "Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 15.73, ["Ride"] = 15.73, ["Fly|Ride"] = 42.45, ["Neon"] = 11.79, ["Neon|Fly"] = 57.86, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 105, ["Mega"] = 97.11, ["Mega|Fly"] = 451.5, ["Mega|Ride"] = 128.61, ["Mega|Fly|Ride"] = 169.67}},
    ["rbxassetid://82820245821381"] = {name = "Temple Friend", prices = {["default"] = 2.63, ["Ride"] = 18.26, ["Fly|Ride"] = 60.02, ["Neon"] = 14.43, ["Neon|Ride"] = 42.88, ["Neon|Fly|Ride"] = 110.37, ["Mega"] = 186.47, ["Mega|Ride"] = 145.68, ["Mega|Fly|Ride"] = 426.57}},
    ["rbxassetid://6404812861"] = {name = "Diamond Ladybug", prices = {["default"] = 45.92, ["Fly"] = 64.31, ["Ride"] = 39.38, ["Fly|Ride"] = 65.63, ["Neon|Fly|Ride"] = 393.39, ["Mega|Fly|Ride"] = 1215.21}},
    ["rbxassetid://107535752953647"] = {name = "Strawberry Tortle", prices = {["default"] = 636.56, ["Ride"] = 699.07, ["Fly|Ride"] = 847.86, ["Neon"] = 3286.23, ["Neon|Ride"] = 4453.08, ["Neon|Fly|Ride"] = 3412.5, ["Mega"] = 12574.24, ["Mega|Fly|Ride"] = 11550}},
    ["rbxassetid://95844539868957"] = {name = "Amethyst Penguin", prices = {["default"] = 3084.38, ["Ride"] = 3150, ["Fly|Ride"] = 3648.75}},
    ["rbxassetid://6240249282"] = {name = "Guardian Lion", prices = {["default"] = 15.73, ["Fly"] = 34.42, ["Ride"] = 21.6, ["Fly|Ride"] = 39.38, ["Neon|Ride"] = 136.5, ["Neon|Fly|Ride"] = 131.71, ["Mega"] = 2571.86, ["Mega|Ride"] = 2009.32, ["Mega|Fly|Ride"] = 636.56}},
    ["rbxassetid://11496077150"] = {name = "Ice Moth Dragon", prices = {["default"] = 10.03, ["Fly"] = 22.95, ["Ride"] = 23.63, ["Fly|Ride"] = 45.88, ["Neon"] = 67.12, ["Neon|Fly"] = 140.38, ["Neon|Ride"] = 71.51, ["Neon|Fly|Ride"] = 128.63, ["Mega"] = 456.54, ["Mega|Ride"] = 414.72, ["Mega|Fly|Ride"] = 406.65}},
    ["rbxassetid://5862774166"] = {name = "Skele-Rex", prices = {["default"] = 43.03, ["Fly"] = 260.01, ["Ride"] = 45.94, ["Fly|Ride"] = 77.69, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 327.8, ["Mega|Fly|Ride"] = 945}},
    ["rbxassetid://11773429123"] = {name = "Nessie", prices = {["default"] = 202.13, ["Fly"] = 229.69, ["Ride"] = 210, ["Fly|Ride"] = 276.94, ["Neon|Ride"] = 836.07, ["Neon|Fly|Ride"] = 1005.27, ["Mega"] = 10716.06, ["Mega|Fly|Ride"] = 2887.5}},
    ["rbxassetid://121782270350526"] = {name = "Dark Choccybunny", prices = {["default"] = 3.83, ["Ride"] = 30.19, ["Fly|Ride"] = 153.67, ["Neon"] = 14.17, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 52.47, ["Neon|Fly|Ride"] = 153.27, ["Mega"] = 112.86, ["Mega|Fly"] = 656.25, ["Mega|Ride"] = 136.35, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://129591977577854"] = {name = "Ballet Swan", prices = {["default"] = 122.04, ["Fly"] = 567, ["Ride"] = 149.63, ["Fly|Ride"] = 242.18, ["Neon"] = 400.31, ["Neon|Fly"] = 714.7, ["Neon|Ride"] = 557.82, ["Neon|Fly|Ride"] = 713.62, ["Mega|Fly|Ride"] = 1837.5}},
    ["rbxassetid://9669227320"] = {name = "Zodiac Minion Chick", prices = {["default"] = 2.1, ["Fly"] = 14.43, ["Ride"] = 13.69, ["Fly|Ride"] = 55.33, ["Neon"] = 10.49, ["Neon|Fly"] = 55.74, ["Neon|Ride"] = 40.16, ["Neon|Fly|Ride"] = 105, ["Mega"] = 249.38, ["Mega|Ride"] = 252, ["Mega|Fly|Ride"] = 385.8}},
    ["rbxassetid://13462536955"] = {name = "Caelum Cervi", prices = {["default"] = 249.38, ["Fly"] = 285.07, ["Ride"] = 240.9, ["Fly|Ride"] = 221.82, ["Neon"] = 1529.8, ["Neon|Ride"] = 1050, ["Neon|Fly|Ride"] = 1050, ["Mega"] = 10716.06, ["Mega|Fly|Ride"] = 4434.94}},
    ["rbxassetid://10137833794"] = {name = "Green-Chested Pheasant", prices = {["default"] = 11.65, ["Fly"] = 52.5, ["Ride"] = 26.25, ["Fly|Ride"] = 76.84, ["Neon"] = 85.73, ["Neon|Fly"] = 114.66, ["Neon|Ride"] = 107.17, ["Neon|Fly|Ride"] = 114.66, ["Mega"] = 428.66, ["Mega|Ride"] = 600.11, ["Mega|Fly|Ride"] = 524.72}},
    ["rbxassetid://16994954002"] = {name = "Brachiosaurus", prices = {["default"] = 2.1, ["Ride"] = 23.61, ["Neon"] = 13.12, ["Neon|Ride"] = 42.35, ["Neon|Fly|Ride"] = 107.18, ["Mega"] = 87.94, ["Mega|Fly"] = 428.66, ["Mega|Ride"] = 119.33, ["Mega|Fly|Ride"] = 204.84}},
    ["rbxassetid://121938982134212"] = {name = "Gecko Ducky", prices = {["default"] = 2.1, ["Neon"] = 3.19, ["Mega"] = 20.97}},
    ["rbxassetid://17649624018"] = {name = "Kid Goat", prices = {["default"] = 2.1, ["Fly"] = 64.32, ["Ride"] = 40.53, ["Fly|Ride"] = 103.69, ["Neon"] = 6.54, ["Neon|Ride"] = 53.59, ["Neon|Fly|Ride"] = 214.32, ["Mega"] = 55.12, ["Mega|Fly"] = 116.82, ["Mega|Ride"] = 84.74, ["Mega|Fly|Ride"] = 168}},
    ["rbxassetid://4440867127"] = {name = "Chicken", prices = {["default"] = 68.92, ["Fly"] = 525, ["Ride"] = 111.39, ["Fly|Ride"] = 203.44, ["Neon"] = 343.88, ["Neon|Ride"] = 350.39, ["Neon|Fly|Ride"] = 357, ["Mega|Ride"] = 1328.8, ["Mega|Fly|Ride"] = 1045.02}},
    ["rbxassetid://5721844165"] = {name = "Tasmanian Tiger", prices = {["default"] = 2.1, ["Fly"] = 26.23, ["Ride"] = 16.94, ["Fly|Ride"] = 141.88, ["Neon"] = 10.5, ["Neon|Ride"] = 26.23, ["Neon|Fly|Ride"] = 72.17, ["Mega"] = 141.06, ["Mega|Fly|Ride"] = 274.34}},
    ["rbxassetid://14146063876"] = {name = "Cockroach", prices = {["default"] = 8.23, ["Neon"] = 76.13, ["Neon|Fly"] = 137.63, ["Neon|Ride"] = 278.6, ["Mega"] = 534.75, ["Mega|Ride"] = 404.43, ["Mega|Fly|Ride"] = 474.15}},
    ["rbxassetid://135555287601448"] = {name = "Rubber Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 28.61, ["Mega"] = 13.11, ["Mega|Fly"] = 143.6, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 274.32}},
    ["rbxassetid://9664487060"] = {name = "Ant", prices = {["default"] = 2.1, ["Fly"] = 18.69, ["Ride"] = 11.8, ["Neon"] = 2.1, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 11.82, ["Neon|Fly|Ride"] = 50.47, ["Mega"] = 9.17, ["Mega|Fly"] = 43.6, ["Mega|Ride"] = 19.67, ["Mega|Fly|Ride"] = 59.06}},
    ["rbxassetid://3293758505"] = {name = "Otter", prices = {["default"] = 2.1, ["Fly"] = 15.89, ["Ride"] = 13.64, ["Fly|Ride"] = 39.64, ["Neon"] = 2.1, ["Neon|Fly"] = 38.59, ["Neon|Ride"] = 16.54, ["Neon|Fly|Ride"] = 58.97, ["Mega"] = 19.67, ["Mega|Ride"] = 60.47, ["Mega|Fly|Ride"] = 104.99}},
    ["rbxassetid://79698905581979"] = {name = "Ms. Muffet", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 56.44, ["Mega"] = 13.12, ["Mega|Ride"] = 76.82}},
    ["rbxassetid://13620861015"] = {name = "Flying Fish", prices = {["default"] = 2.1, ["Fly"] = 28.55, ["Ride"] = 31.24, ["Fly|Ride"] = 43.65, ["Neon"] = 3.93, ["Neon|Fly"] = 32.81, ["Neon|Ride"] = 30.98, ["Neon|Fly|Ride"] = 76.85, ["Mega"] = 33.24, ["Mega|Fly"] = 151.4, ["Mega|Ride"] = 53.82, ["Mega|Fly|Ride"] = 103.69}},
    ["rbxassetid://100439668574210"] = {name = "Jiggly Jerboa", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 12.57, ["Mega|Ride"] = 131.25}},
    ["rbxassetid://14815828879"] = {name = "Ghost", prices = {["default"] = 2.1, ["Fly"] = 28.93, ["Ride"] = 18.34, ["Fly|Ride"] = 72.87, ["Neon"] = 5.25, ["Neon|Fly"] = 35.44, ["Neon|Ride"] = 26.24, ["Neon|Fly|Ride"] = 90.23, ["Mega"] = 59.95, ["Mega|Fly"] = 114.68, ["Mega|Ride"] = 74.72, ["Mega|Fly|Ride"] = 182.86}},
    ["rbxassetid://140565380261180"] = {name = "Galapagos Sea Lion", prices = {["default"] = 2.1, ["Ride"] = 26.39, ["Fly|Ride"] = 83.6, ["Neon"] = 2.1, ["Neon|Ride"] = 102.89, ["Neon|Fly|Ride"] = 318.33, ["Mega"] = 7.86, ["Mega|Ride"] = 48.56}},
    ["rbxassetid://14146188240"] = {name = "Bluebottle Fly", prices = {["default"] = 2.1, ["Ride"] = 140.44, ["Fly|Ride"] = 139.22, ["Mega"] = 262.5, ["Mega|Fly"] = 393.75, ["Mega|Fly|Ride"] = 517.79}},
    ["rbxassetid://15930540035"] = {name = "Sandfish", prices = {["default"] = 2.1, ["Ride"] = 32.82, ["Neon"] = 30.19, ["Mega"] = 160.13}},
    ["rbxassetid://74774507671765"] = {name = "Island Tarsier", prices = {["default"] = 2.1, ["Ride"] = 21.45, ["Neon"] = 3.61, ["Neon|Ride"] = 32.8, ["Mega"] = 21.45, ["Mega|Ride"] = 89.25, ["Mega|Fly|Ride"] = 150.04}},
    ["rbxassetid://9678196095"] = {name = "Mouse", prices = {["default"] = 2.1, ["Fly"] = 28.95, ["Ride"] = 13.11, ["Fly|Ride"] = 78.75, ["Neon"] = 2.1, ["Neon|Fly"] = 25.24, ["Neon|Ride"] = 12.91, ["Neon|Fly|Ride"] = 33.01, ["Mega"] = 8.48, ["Mega|Ride"] = 19.69, ["Mega|Fly|Ride"] = 59.89}},
    ["rbxassetid://100695038890951"] = {name = "Basic Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13104111122"] = {name = "Piranha", prices = {["default"] = 2.1, ["Fly"] = 72.19, ["Ride"] = 217.88, ["Neon"] = 65.62, ["Neon|Ride"] = 36.44}},
    ["rbxassetid://110856597065248"] = {name = "Bakeneko", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 45.88, ["Neon"] = 3.36, ["Neon|Ride"] = 42.24, ["Neon|Fly|Ride"] = 71.8, ["Mega"] = 19.69, ["Mega|Ride"] = 32.81, ["Mega|Fly|Ride"] = 186.47}},
    ["rbxassetid://128979941112615"] = {name = "Dirty Ducky", prices = {["default"] = 2.63, ["Ride"] = 59.07, ["Neon"] = 15.75, ["Mega"] = 74.8, ["Mega|Ride"] = 158.62, ["Mega|Fly|Ride"] = 228.15}},
    ["rbxassetid://12479656052"] = {name = "Maleo Bird", prices = {["default"] = 2.1, ["Fly"] = 19.67, ["Ride"] = 20.11, ["Fly|Ride"] = 195.02, ["Neon"] = 17.07, ["Neon|Ride"] = 85.73, ["Neon|Fly|Ride"] = 107.84, ["Mega"] = 169.33, ["Mega|Ride"] = 127.54, ["Mega|Fly|Ride"] = 428.66}},
    ["rbxassetid://3200646599"] = {name = "Cat", prices = {["default"] = 2.1, ["Fly"] = 12.87, ["Ride"] = 24.87, ["Fly|Ride"] = 50.37, ["Neon"] = 2.1, ["Neon|Fly"] = 16.09, ["Neon|Ride"] = 12.84, ["Neon|Fly|Ride"] = 26.24, ["Mega"] = 9.19, ["Mega|Fly"] = 22.73, ["Mega|Ride"] = 20.98, ["Mega|Fly|Ride"] = 51.19}},
    ["rbxassetid://12479810452"] = {name = "Bali Starling", prices = {["default"] = 2.1, ["Fly"] = 21.19, ["Ride"] = 27.53, ["Fly|Ride"] = 50.06, ["Neon"] = 23.63, ["Neon|Ride"] = 90.57, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 152.24, ["Mega|Ride"] = 286.14, ["Mega|Fly|Ride"] = 332.07}},
    ["rbxassetid://9982819219"] = {name = "Dugong", prices = {["default"] = 7.34, ["Ride"] = 26.25, ["Fly|Ride"] = 64.31, ["Neon"] = 75.49, ["Neon|Ride"] = 306.22, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 304.49, ["Mega|Ride"] = 298.7, ["Mega|Fly|Ride"] = 698.92}},
    ["rbxassetid://3181727229"] = {name = "Buffalo", prices = {["default"] = 2.1, ["Fly"] = 16.09, ["Ride"] = 15.25, ["Neon"] = 2.1, ["Neon|Fly"] = 28.59, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 49.29, ["Mega"] = 21.45, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 142.23}},
    ["rbxassetid://99694153348188"] = {name = "Urchin", prices = {["default"] = 2.1, ["Neon"] = 4.87, ["Neon|Ride"] = 37.53, ["Mega"] = 36.43, ["Mega|Fly"] = 121.58, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 306.23}},
    ["rbxassetid://84089584046947"] = {name = "Blue Butterfly", prices = {["default"] = 2.1, ["Ride"] = 22.82, ["Fly|Ride"] = 131.25, ["Neon"] = 5.25, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 310.37, ["Mega"] = 28.95, ["Mega|Fly|Ride"] = 176.8}},
    ["rbxassetid://124485808787576"] = {name = "Tegu", prices = {["default"] = 2.1, ["Ride"] = 19.67, ["Neon"] = 2.1, ["Neon|Fly"] = 40.69, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 52.48, ["Mega"] = 11.82, ["Mega|Ride"] = 24.94, ["Mega|Fly|Ride"] = 100.75}},
    ["rbxassetid://8938703774"] = {name = "Bullfrog", prices = {["default"] = 2.1, ["Fly"] = 28.95, ["Ride"] = 15.43, ["Fly|Ride"] = 58.97, ["Neon"] = 6.57, ["Neon|Ride"] = 46.09, ["Neon|Fly|Ride"] = 87.94, ["Mega"] = 92.14, ["Mega|Ride"] = 75.71}},
    ["rbxassetid://102746202827395"] = {name = "Hopbop", prices = {["default"] = 2.1, ["Ride"] = 24.5, ["Neon"] = 4.87, ["Neon|Ride"] = 39.38, ["Mega"] = 35.64, ["Mega|Ride"] = 91.87}},
    ["rbxassetid://6498255997"] = {name = "Stingray", prices = {["default"] = 2.1, ["Fly"] = 24.67, ["Ride"] = 17.21, ["Fly|Ride"] = 39.46, ["Neon"] = 5.41, ["Neon|Fly"] = 70.74, ["Neon|Ride"] = 24.46, ["Neon|Fly|Ride"] = 89.03, ["Mega"] = 115.48, ["Mega|Ride"] = 121.09, ["Mega|Fly|Ride"] = 246.26}},
    ["rbxassetid://13104106555"] = {name = "Mosquito", prices = {["default"] = 2.63, ["Ride"] = 48.51, ["Fly|Ride"] = 45.94, ["Neon|Ride"] = 286.1, ["Mega"] = 262.5, ["Mega|Fly|Ride"] = 1178.79}},
    ["rbxassetid://5721843483"] = {name = "Ground Sloth", prices = {["default"] = 2.1, ["Fly"] = 30.85, ["Ride"] = 17.03, ["Fly|Ride"] = 39, ["Neon"] = 7.85, ["Neon|Fly"] = 62.16, ["Neon|Ride"] = 22.28, ["Mega"] = 315, ["Mega|Ride"] = 154.3, ["Mega|Fly|Ride"] = 199.66}},
    ["rbxassetid://4506925908"] = {name = "Robin", prices = {["default"] = 2.1, ["Fly"] = 27.55, ["Ride"] = 18.35, ["Neon"] = 13.1, ["Neon|Fly"] = 31.49, ["Neon|Ride"] = 27.88, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 136.5, ["Mega|Ride"] = 183.51, ["Mega|Fly|Ride"] = 173.25}},
    ["rbxassetid://10382786163"] = {name = "Sado Mole", prices = {["default"] = 2.1, ["Ride"] = 262499.99, ["Neon"] = 41.82, ["Neon|Ride"] = 153.69, ["Mega"] = 213.27, ["Mega|Ride"] = 428.66}},
    ["rbxassetid://14471275373"] = {name = "Ash Zebra", prices = {["default"] = 11.8}},
    ["rbxassetid://15923574361"] = {name = "Armadillo", prices = {["default"] = 2.1, ["Neon"] = 27.71, ["Neon|Ride"] = 94.5, ["Mega"] = 283.5, ["Mega|Ride"] = 283.7}},
    ["rbxassetid://15921927876"] = {name = "Coyote", prices = {["default"] = 3.92, ["Ride"] = 32.82, ["Neon"] = 63.66, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 291.38, ["Mega|Ride"] = 368.6, ["Mega|Fly|Ride"] = 409.5}},
    ["rbxassetid://74353184935672"] = {name = "Sheepdog Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 15.72, ["Mega|Ride"] = 64.31, ["Mega|Fly|Ride"] = 312.22}},
    ["rbxassetid://4748889845"] = {name = "Easter 2020 Egg", prices = {["default"] = 48.48}},
    ["rbxassetid://4752655872"] = {name = "Chick", prices = {["default"] = 2.1, ["Fly"] = 28.95, ["Ride"] = 19.63, ["Fly|Ride"] = 48.51, ["Neon"] = 40.69, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 96.5, ["Mega"] = 242.82, ["Mega|Ride"] = 275.63, ["Mega|Fly|Ride"] = 257.25}},
    ["rbxassetid://17174085645"] = {name = "Garden Snake", prices = {["default"] = 2.1, ["Ride"] = 13.69, ["Fly|Ride"] = 61.37, ["Neon"] = 2.1, ["Neon|Ride"] = 16.09, ["Neon|Fly|Ride"] = 63, ["Mega"] = 34.13, ["Mega|Ride"] = 49.88, ["Mega|Fly|Ride"] = 490.81}},
    ["rbxassetid://17661844380"] = {name = "Show Pony", prices = {["default"] = 2.1, ["Ride"] = 109.32, ["Fly|Ride"] = 107.17, ["Neon"] = 6.57, ["Neon|Ride"] = 28.76, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 30.82, ["Mega|Ride"] = 55.06, ["Mega|Fly|Ride"] = 141.78}},
    ["rbxassetid://8077196440"] = {name = "Walrus", prices = {["default"] = 2.1, ["Fly"] = 45.83, ["Ride"] = 27.43, ["Fly|Ride"] = 61.94, ["Neon"] = 8.58, ["Neon|Ride"] = 28.67, ["Mega"] = 83.77, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://13104118499"] = {name = "Liger", prices = {["default"] = 3.94, ["Ride"] = 32.75, ["Neon"] = 40.69, ["Mega"] = 207.9, ["Mega|Ride"] = 265.13, ["Mega|Fly|Ride"] = 667.63}},
    ["rbxassetid://120937667166493"] = {name = "Aye Aye", prices = {["default"] = 2.1, ["Ride"] = 30.81, ["Neon"] = 2.1, ["Neon|Ride"] = 39.38, ["Mega"] = 14.43, ["Mega|Ride"] = 42.88, ["Mega|Fly|Ride"] = 129.89}},
    ["rbxassetid://3199974297"] = {name = "Cracked Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15348350458"] = {name = "Beluga Whale", prices = {["default"] = 2.1, ["Fly"] = 20.65, ["Ride"] = 16.84, ["Fly|Ride"] = 70.88, ["Neon"] = 2.1, ["Neon|Fly"] = 38.59, ["Neon|Ride"] = 19.67, ["Neon|Fly|Ride"] = 73.5, ["Mega"] = 30.17, ["Mega|Fly"] = 100.75, ["Mega|Ride"] = 45.92, ["Mega|Fly|Ride"] = 113.66}},
    ["rbxassetid://7126719464"] = {name = "Wolpertinger", prices = {["default"] = 2.1, ["Fly"] = 17.19, ["Ride"] = 21.1, ["Fly|Ride"] = 45.91, ["Neon"] = 5.23, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 18.35, ["Neon|Fly|Ride"] = 61.61, ["Mega"] = 65.63, ["Mega|Ride"] = 113.46, ["Mega|Fly|Ride"] = 101.81}},
    ["rbxassetid://125112456358906"] = {name = "Frankenfeline", prices = {["default"] = 2.1, ["Ride"] = 66.92, ["Neon"] = 2.63, ["Neon|Ride"] = 65.3, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 21, ["Mega|Ride"] = 36.75, ["Mega|Fly|Ride"] = 114.22}},
    ["rbxassetid://80556114592490"] = {name = "Japanese Snow Fairy", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Fly"] = 118.13, ["Neon|Fly|Ride"] = 160455.8, ["Mega"] = 15.75, ["Mega|Fly"] = 99.75, ["Mega|Ride"] = 52.39, ["Mega|Fly|Ride"] = 117.29}},
    ["rbxassetid://124671555129102"] = {name = "Ratatoskr", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 24.43, ["Fly|Ride"] = 42.88, ["Neon"] = 2.1, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 28.94, ["Neon|Fly|Ride"] = 374.06, ["Mega"] = 19.67, ["Mega|Fly"] = 84, ["Mega|Ride"] = 32.79, ["Mega|Fly|Ride"] = 97.13}},
    ["rbxassetid://116184296449988"] = {name = "Pinkypillar", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 14.44, ["Mega|Ride"] = 116.82}},
    ["rbxassetid://74353532164157"] = {name = "Red Panda Ducky", prices = {["default"] = 2.1, ["Ride"] = 114.66, ["Neon"] = 3.84, ["Neon|Fly"] = 143.59, ["Neon|Ride"] = 93.22, ["Neon|Fly|Ride"] = 420, ["Mega"] = 19.29, ["Mega|Ride"] = 93.4}},
    ["rbxassetid://4708551264"] = {name = "Bandicoot", prices = {["default"] = 2.1, ["Fly"] = 17206.38, ["Ride"] = 16.09, ["Fly|Ride"] = 39.35, ["Neon"] = 3.15, ["Neon|Fly"] = 28.94, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 53.76, ["Mega"] = 36.71, ["Mega|Ride"] = 62.18, ["Mega|Fly|Ride"] = 99.49}},
    ["rbxassetid://12480314681"] = {name = "Malaysian Tapir", prices = {["default"] = 4.87, ["Ride"] = 52.76, ["Neon"] = 103.35, ["Mega"] = 786.57, ["Mega|Ride"] = 416.07, ["Mega|Fly|Ride"] = 557.25}},
    ["rbxassetid://17482380743"] = {name = "Classic Teapot", prices = {["default"] = 2.1, ["Ride"] = 30.19, ["Fly|Ride"] = 196.88, ["Neon"] = 57.75, ["Mega"] = 196.88}},
    ["rbxassetid://14146142724"] = {name = "Mongoose", prices = {["default"] = 2.63, ["Ride"] = 39.38, ["Fly|Ride"] = 422.03, ["Neon"] = 13.13, ["Neon|Ride"] = 44.62, ["Mega"] = 150.94, ["Mega|Ride"] = 182.19, ["Mega|Fly|Ride"] = 182.2}},
    ["rbxassetid://3181727351"] = {name = "Dog", prices = {["default"] = 2.1, ["Fly"] = 10.5, ["Ride"] = 11.8, ["Neon"] = 2.1, ["Neon|Fly"] = 13.11, ["Neon|Ride"] = 14.36, ["Neon|Fly|Ride"] = 32.82, ["Mega"] = 10.49, ["Mega|Fly"] = 22.31, ["Mega|Ride"] = 21, ["Mega|Fly|Ride"] = 53.82}},
    ["rbxassetid://14267322852"] = {name = "Angelfish", prices = {["default"] = 2.1, ["Neon"] = 6.57, ["Neon|Fly"] = 143.59, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 65.63, ["Mega|Ride"] = 137.82, ["Mega|Fly|Ride"] = 214.34}},
    ["rbxassetid://110130591707207"] = {name = "California Condor", prices = {["default"] = 2.1, ["Ride"] = 31.49, ["Neon"] = 2.1, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 32.17, ["Neon|Fly|Ride"] = 78.61, ["Mega"] = 9.16, ["Mega|Ride"] = 45.89, ["Mega|Fly|Ride"] = 198.85}},
    ["rbxassetid://123567499475377"] = {name = "Forest Sprite", prices = {["default"] = 2.1, ["Ride"] = 55.74, ["Neon"] = 2.63, ["Neon|Fly"] = 42, ["Mega"] = 13.07, ["Mega|Ride"] = 112.88}},
    ["rbxassetid://8663441035"] = {name = "Lunar White Tiger", prices = {["default"] = 2.1, ["Ride"] = 13.13, ["Fly|Ride"] = 32.82, ["Neon"] = 7.8, ["Neon|Fly"] = 76.9, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 106.81, ["Mega"] = 95.82, ["Mega|Ride"] = 100.75, ["Mega|Fly|Ride"] = 258.3}},
    ["rbxassetid://16000498338"] = {name = "Groundhog", prices = {["default"] = 166.69, ["Ride"] = 180.08, ["Fly|Ride"] = 393.75, ["Neon"] = 1143.29, ["Neon|Ride"] = 1143.29, ["Neon|Fly|Ride"] = 1000.77, ["Mega"] = 8572.87, ["Mega|Fly|Ride"] = 2996.46}},
    ["rbxassetid://73268582142443"] = {name = "Kelp Raider", prices = {["default"] = 2.1, ["Fly|Ride"] = 153.67, ["Neon"] = 9.17, ["Neon|Ride"] = 47.25, ["Mega"] = 91.87, ["Mega|Fly|Ride"] = 393.37}},
    ["rbxassetid://16369178617"] = {name = "Ornate Horned Frog", prices = {["default"] = 6.45, ["Fly"] = 103.68, ["Ride"] = 36.75, ["Neon"] = 15.89, ["Neon|Ride"] = 143.07, ["Neon|Fly|Ride"] = 257.25, ["Mega"] = 227.2, ["Mega|Ride"] = 410.37, ["Mega|Fly|Ride"] = 412.89}},
    ["rbxassetid://6245080170"] = {name = "Lunar Ox", prices = {["default"] = 2.1, ["Fly"] = 22.32, ["Ride"] = 14.23, ["Fly|Ride"] = 42.82, ["Neon"] = 4.3, ["Neon|Fly"] = 43.32, ["Neon|Ride"] = 21.45, ["Neon|Fly|Ride"] = 61.69, ["Mega"] = 50.38, ["Mega|Ride"] = 61.93, ["Mega|Fly|Ride"] = 124.32}},
    ["rbxassetid://92652981666929"] = {name = "Starmite", prices = {["default"] = 2.1, ["Fly"] = 36.45, ["Ride"] = 22.32, ["Fly|Ride"] = 124.31, ["Neon"] = 8.55, ["Neon|Fly"] = 42.88, ["Neon|Ride"] = 103.52, ["Mega"] = 286.14, ["Mega|Ride"] = 286.14}},
    ["rbxassetid://9482496753"] = {name = "King Penguin", prices = {["default"] = 3.89, ["Fly"] = 26.24, ["Ride"] = 14.44, ["Fly|Ride"] = 32.82, ["Neon"] = 26.25, ["Neon|Ride"] = 81.44, ["Neon|Fly|Ride"] = 92.17, ["Mega"] = 144.38, ["Mega|Ride"] = 265.53, ["Mega|Fly|Ride"] = 280.77}},
    ["rbxassetid://10489161125"] = {name = "Tanuki", prices = {["default"] = 2.1, ["Ride"] = 30.19, ["Fly|Ride"] = 246.75, ["Neon"] = 52.5, ["Neon|Ride"] = 28.94, ["Neon|Fly|Ride"] = 636.47, ["Mega"] = 196.88, ["Mega|Ride"] = 126, ["Mega|Fly|Ride"] = 366.45}},
    ["rbxassetid://7126720060"] = {name = "Wyvern", prices = {["default"] = 2.1, ["Fly"] = 18.38, ["Ride"] = 14.44, ["Fly|Ride"] = 39.73, ["Neon"] = 36.74, ["Neon|Fly"] = 57.85, ["Neon|Ride"] = 22.93, ["Neon|Fly|Ride"] = 62.98, ["Mega"] = 233.63, ["Mega|Ride"] = 285.07, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://4506925800"] = {name = "Swan", prices = {["default"] = 65.63, ["Fly"] = 143.6, ["Ride"] = 80.07, ["Fly|Ride"] = 129.03, ["Neon"] = 368.82, ["Neon|Fly"] = 394.42, ["Neon|Ride"] = 304.77, ["Neon|Fly|Ride"] = 315, ["Mega|Ride"] = 1429.54, ["Mega|Fly|Ride"] = 1371.67}},
    ["rbxassetid://13621428133"] = {name = "Tortuga de la Isla", prices = {["default"] = 248.52, ["Fly"] = 383.15, ["Ride"] = 283.5, ["Fly|Ride"] = 346.34, ["Neon"] = 1071.5, ["Neon|Ride"] = 964.35, ["Neon|Fly|Ride"] = 999.98, ["Mega"] = 10716.06, ["Mega|Fly|Ride"] = 4143.92}},
    ["rbxassetid://6684832189"] = {name = "Lamb", prices = {["default"] = 74.69, ["Fly"] = 84, ["Ride"] = 82.61, ["Fly|Ride"] = 105, ["Neon"] = 367.5, ["Neon|Ride"] = 410.39, ["Neon|Fly|Ride"] = 393.75, ["Mega|Fly|Ride"] = 1678.69}},
    ["rbxassetid://122365328950491"] = {name = "Blossom Snake", prices = {["default"] = 3.94, ["Ride"] = 26.23, ["Fly|Ride"] = 99.75, ["Neon"] = 19.63, ["Neon|Ride"] = 57.87, ["Neon|Fly|Ride"] = 306.22, ["Mega"] = 128.07, ["Mega|Ride"] = 119.44, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://14360919997"] = {name = "Toasty Red Panda", prices = {["default"] = 10.64, ["Ride"] = 25.13, ["Fly|Ride"] = 136.48, ["Neon"] = 45.94, ["Neon|Ride"] = 97.52, ["Neon|Fly|Ride"] = 129.08, ["Mega"] = 316.15, ["Mega|Ride"] = 311.19, ["Mega|Fly|Ride"] = 450.1}},
    ["rbxassetid://3181727278"] = {name = "Rabbit", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 14.44, ["Fly|Ride"] = 43.32, ["Neon"] = 2.1, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 70.93, ["Mega"] = 39.01, ["Mega|Fly"] = 91.88, ["Mega|Fly|Ride"] = 152.01}},
    ["rbxassetid://14782579567"] = {name = "Nightmare Owl", prices = {["default"] = 3.76, ["Fly"] = 42, ["Ride"] = 26.25, ["Fly|Ride"] = 145.72, ["Neon"] = 59.06, ["Neon|Ride"] = 89.18, ["Neon|Fly|Ride"] = 100.75, ["Mega"] = 340.79, ["Mega|Ride"] = 300.06, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://6498256342"] = {name = "Narwhal", prices = {["default"] = 2.1, ["Fly"] = 21.45, ["Ride"] = 17.04, ["Fly|Ride"] = 42, ["Neon"] = 7.88, ["Neon|Fly"] = 66.45, ["Neon|Ride"] = 25.23, ["Neon|Fly|Ride"] = 91.49, ["Mega"] = 131.25, ["Mega|Ride"] = 129.94, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://9227407648"] = {name = "Ibex", prices = {["default"] = 2.1, ["Ride"] = 23.59, ["Fly|Ride"] = 328.13, ["Neon"] = 30.98, ["Neon|Ride"] = 84.66, ["Mega"] = 262.56, ["Mega|Ride"] = 160.75, ["Mega|Fly|Ride"] = 321.49}},
    ["rbxassetid://16440727263"] = {name = "Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 28.95, ["Ride"] = 15.74, ["Neon"] = 2.1, ["Neon|Ride"] = 21.45, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 11.68, ["Mega|Ride"] = 25.25, ["Mega|Fly|Ride"] = 81.38}},
    ["rbxassetid://10318106327"] = {name = "Yellow Butterfly", prices = {["default"] = 3.94, ["Fly"] = 42.88, ["Ride"] = 15.79, ["Fly|Ride"] = 51.44, ["Neon"] = 12.63, ["Neon|Fly"] = 71.8, ["Neon|Ride"] = 31.6, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 103.69, ["Mega|Ride"] = 141.47, ["Mega|Fly|Ride"] = 181.05}},
    ["rbxassetid://13894169749"] = {name = "Black Kite", prices = {["default"] = 2.1, ["Fly"] = 28.95, ["Ride"] = 17.14, ["Fly|Ride"] = 91.88, ["Neon"] = 19.3, ["Neon|Ride"] = 57.87, ["Neon|Fly|Ride"] = 114.66, ["Mega"] = 128.61, ["Mega|Fly|Ride"] = 271.69}},
    ["rbxassetid://4506925595"] = {name = "Polar Bear", prices = {["default"] = 99.75, ["Ride"] = 148.32, ["Fly|Ride"] = 210, ["Neon"] = 472.5, ["Neon|Fly"] = 526.32, ["Neon|Ride"] = 472.5, ["Neon|Fly|Ride"] = 525, ["Mega|Fly|Ride"] = 1639.97}},
    ["rbxassetid://14639006189"] = {name = "Canada Goose", prices = {["default"] = 13.13, ["Ride"] = 85.73, ["Neon"] = 47.65, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 900.05, ["Mega"] = 281.91, ["Mega|Ride"] = 444.94, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://5721844402"] = {name = "Triceratops", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 16.94, ["Fly|Ride"] = 70.29, ["Neon"] = 65.63, ["Neon|Fly"] = 153.69, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 106.31, ["Mega"] = 244.39, ["Mega|Fly|Ride"] = 167.21}},
    ["rbxassetid://83805820117149"] = {name = "Golden Jaguar", prices = {["default"] = 18.94, ["Ride"] = 81.48, ["Fly|Ride"] = 207.88, ["Neon"] = 77.16, ["Neon|Ride"] = 84.67, ["Neon|Fly|Ride"] = 286.1, ["Mega"] = 407.23, ["Mega|Ride"] = 426.57, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://13936754497"] = {name = "Pinocchio", prices = {["default"] = 2.63}},
    ["rbxassetid://17059776562"] = {name = "Ankylosaurus", prices = {["default"] = 2.1, ["Ride"] = 28.88, ["Neon"] = 43.45, ["Neon|Fly|Ride"] = 612.43, ["Mega"] = 275.63, ["Mega|Ride"] = 857.3, ["Mega|Fly|Ride"] = 745.47}},
    ["rbxassetid://3181727813"] = {name = "Horse", prices = {["default"] = 26.25, ["Fly"] = 42.88, ["Ride"] = 32.29, ["Fly|Ride"] = 47.25, ["Neon|Fly"] = 101818.18, ["Neon|Ride"] = 197.17, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 2143.22, ["Mega|Fly|Ride"] = 581.44}},
    ["rbxassetid://101098195340953"] = {name = "Mexican Wolf", prices = {["default"] = 2.1, ["Ride"] = 17.15, ["Neon"] = 2.1, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 112.07, ["Mega"] = 20.98, ["Mega|Fly"] = 244.35, ["Mega|Ride"] = 72.19, ["Mega|Fly|Ride"] = 153.67}},
    ["rbxassetid://13894408663"] = {name = "Seagull", prices = {["default"] = 4.08, ["Fly"] = 33.24, ["Ride"] = 39.38, ["Neon"] = 30.98, ["Neon|Fly|Ride"] = 215.62, ["Mega"] = 91.88, ["Mega|Fly"] = 383.07, ["Mega|Fly|Ride"] = 286.14}},
    ["rbxassetid://6998403532"] = {name = "Sasquatch", prices = {["default"] = 2.1, ["Fly"] = 28.6, ["Ride"] = 16.57, ["Fly|Ride"] = 50.37, ["Neon"] = 19.63, ["Neon|Ride"] = 26.23, ["Neon|Fly|Ride"] = 62.76, ["Mega"] = 113.61, ["Mega|Ride"] = 116.81, ["Mega|Fly|Ride"] = 238.04}},
    ["rbxassetid://108348392849720"] = {name = "Water Opossum", prices = {["default"] = 2.1, ["Ride"] = 65.63, ["Fly|Ride"] = 127.52, ["Neon"] = 3.87, ["Neon|Ride"] = 26.64, ["Neon|Fly|Ride"] = 85.74, ["Mega"] = 27.56, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://11758575705"] = {name = "Moon Rabbit", prices = {["default"] = 30.16, ["Ride"] = 76.44, ["Neon"] = 172.2, ["Neon|Fly"] = 286.1, ["Neon|Ride"] = 225.75, ["Mega"] = 682.5, ["Mega|Ride"] = 734.99, ["Mega|Fly|Ride"] = 825.84}},
    ["rbxassetid://15922874831"] = {name = "Roadrunner", prices = {["default"] = 3.61, ["Fly"] = 65.63, ["Ride"] = 30.87, ["Fly|Ride"] = 170.62, ["Neon"] = 124.59, ["Mega"] = 207.38, ["Mega|Ride"] = 198.02, ["Mega|Fly|Ride"] = 964.47}},
    ["rbxassetid://6060988175"] = {name = "Snowman", prices = {["default"] = 2.1, ["Fly"] = 32.8, ["Ride"] = 21.99, ["Fly|Ride"] = 49.3, ["Neon"] = 14.43, ["Neon|Fly"] = 100.74, ["Neon|Ride"] = 40.62, ["Neon|Fly|Ride"] = 82.26, ["Mega"] = 196.67, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://12720029414"] = {name = "Wood Pigeon", prices = {["default"] = 66.94, ["Fly"] = 433.13, ["Ride"] = 143.59, ["Neon"] = 18316.2, ["Mega|Ride"] = 1753.5, ["Mega|Fly|Ride"] = 1742.48}},
    ["rbxassetid://136340738568203"] = {name = "Mr Whiskerpips", prices = {["default"] = 7.86, ["Ride"] = 30.19, ["Fly|Ride"] = 72.19, ["Neon"] = 39.35, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 131.14, ["Mega"] = 289.75, ["Mega|Ride"] = 288.74, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://127204329704553"] = {name = "German Shepherd", prices = {["default"] = 80.14, ["Ride"] = 105, ["Fly|Ride"] = 190.4, ["Neon"] = 210, ["Neon|Ride"] = 282.19, ["Neon|Fly|Ride"] = 397.46, ["Mega"] = 1178.79, ["Mega|Ride"] = 915.47, ["Mega|Fly|Ride"] = 938.68}},
    ["rbxassetid://99868640713300"] = {name = "Puptune", prices = {["default"] = 20.14, ["Ride"] = 53.82, ["Fly|Ride"] = 6964.61, ["Neon"] = 83.25, ["Neon|Ride"] = 151.39, ["Neon|Fly|Ride"] = 227.25, ["Mega"] = 782.29, ["Mega|Ride"] = 320.25, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://9993276067"] = {name = "2022 Uplift Butterfly", prices = {["default"] = 97.13, ["Fly"] = 64.31, ["Ride"] = 105, ["Neon|Ride"] = 137.17, ["Neon|Fly|Ride"] = 211.8, ["Mega|Ride"] = 535.81, ["Mega|Fly|Ride"] = 471.09}},
    ["rbxassetid://136574776317301"] = {name = "Sweetheart Rat", prices = {["default"] = 13.65, ["Ride"] = 57, ["Fly|Ride"] = 139.13, ["Neon"] = 70.88, ["Neon|Ride"] = 91.7, ["Neon|Fly|Ride"] = 272.16, ["Mega"] = 428.66, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 534.85}},
    ["rbxassetid://17649489402"] = {name = "Cow Calf", prices = {["default"] = 8.61, ["Ride"] = 18.38, ["Fly|Ride"] = 51.38, ["Neon"] = 62.16, ["Neon|Fly"] = 114.66, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 77.44, ["Mega"] = 227.07, ["Mega|Ride"] = 339.49, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://77869404304609"] = {name = "Budgie Witch", prices = {["default"] = 2.1, ["Fly"] = 55.13, ["Ride"] = 33.89, ["Neon"] = 2.1, ["Neon|Fly"] = 28.94, ["Neon|Ride"] = 45.71, ["Mega"] = 11.82, ["Mega|Fly|Ride"] = 714.78}},
    ["rbxassetid://111676861947081"] = {name = "The Black Dog", prices = {["default"] = 2.1, ["Ride"] = 209.99, ["Neon"] = 15.75, ["Neon|Ride"] = 55.13, ["Mega"] = 91.82, ["Mega|Ride"] = 199.34, ["Mega|Fly|Ride"] = 1071.61}},
    ["rbxassetid://13104122472"] = {name = "Borhyaena Gigantica", prices = {["default"] = 2.1, ["Neon"] = 26.23, ["Neon|Ride"] = 295.32, ["Mega"] = 336, ["Mega|Fly|Ride"] = 392.7}},
    ["rbxassetid://105232492496005"] = {name = "Firefighter Gibbon", prices = {["default"] = 3.92, ["Ride"] = 57.87, ["Neon"] = 16.93, ["Neon|Ride"] = 78.73, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 90.83, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 500.73}},
    ["rbxassetid://3409443514"] = {name = "Elephant", prices = {["default"] = 590.05, ["Fly"] = 771.57, ["Ride"] = 577.5, ["Fly|Ride"] = 639.86, ["Neon"] = 1833.3, ["Neon|Ride"] = 1435.04, ["Neon|Fly|Ride"] = 1829.02, ["Mega|Fly|Ride"] = 5878.95}},
    ["rbxassetid://10137833682"] = {name = "Brown-Chested Pheasant", prices = {["default"] = 3.93, ["Fly"] = 57.22, ["Ride"] = 20.98, ["Fly|Ride"] = 71.12, ["Neon"] = 26.14, ["Neon|Ride"] = 81.48, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 219.63, ["Mega|Ride"] = 272.21, ["Mega|Fly|Ride"] = 285.07}},
    ["rbxassetid://12490691849"] = {name = "Gecko", prices = {["default"] = 10.58, ["Fly"] = 70.88, ["Ride"] = 21.83, ["Fly|Ride"] = 70.76, ["Neon"] = 40.66, ["Neon|Fly"] = 315, ["Neon|Ride"] = 79.36, ["Neon|Fly|Ride"] = 78.73, ["Mega"] = 265.22, ["Mega|Ride"] = 254.26, ["Mega|Fly|Ride"] = 336}},
    ["rbxassetid://9913459163"] = {name = "Trapdoor Snail", prices = {["default"] = 2.63, ["Ride"] = 16.58, ["Fly|Ride"] = 321.46, ["Neon"] = 23.59, ["Mega"] = 300.06, ["Mega|Ride"] = 316.15, ["Mega|Fly|Ride"] = 457.42}},
    ["rbxassetid://124413732651376"] = {name = "Gumball Caterpillar", prices = {["default"] = 2.1, ["Fly"] = 28.95, ["Ride"] = 28.94, ["Fly|Ride"] = 65.63, ["Neon"] = 7.74, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 105, ["Mega"] = 55.08, ["Mega|Fly"] = 169.32, ["Mega|Ride"] = 93.45, ["Mega|Fly|Ride"] = 191.63}},
    ["rbxassetid://96107383056013"] = {name = "Gummy Guana", prices = {["default"] = 2.1, ["Ride"] = 19.15, ["Neon"] = 2.1, ["Neon|Ride"] = 24.66, ["Mega"] = 17.04, ["Mega|Fly"] = 64.31, ["Mega|Ride"] = 80.38, ["Mega|Fly|Ride"] = 237.08}},
    ["rbxassetid://3261465951"] = {name = "Pet Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://11245006051"] = {name = "Therapy Dog", prices = {["default"] = 7.87, ["Ride"] = 40.22, ["Fly|Ride"] = 57.87, ["Neon"] = 65.62, ["Neon|Ride"] = 78.69, ["Neon|Fly|Ride"] = 213.32, ["Mega"] = 276.49, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 948.1}},
    ["rbxassetid://76323474173289"] = {name = "Kelp Crewmate", prices = {["default"] = 2.1, ["Neon"] = 6.5, ["Neon|Ride"] = 64.31, ["Mega"] = 40.69, ["Mega|Ride"] = 141.85, ["Mega|Fly|Ride"] = 356.35}},
    ["rbxassetid://14978701264"] = {name = "Scarecrow Horse", prices = {["default"] = 2.1, ["Fly"] = 41.99, ["Ride"] = 17.21, ["Fly|Ride"] = 328.11, ["Neon"] = 11.81, ["Neon|Fly"] = 42, ["Neon|Ride"] = 45.02, ["Neon|Fly|Ride"] = 194.99, ["Mega"] = 78.73, ["Mega|Ride"] = 122.18, ["Mega|Fly|Ride"] = 203.62}},
    ["rbxassetid://3409443801"] = {name = "Lion", prices = {["default"] = 433.13, ["Ride"] = 525, ["Fly|Ride"] = 551.25, ["Neon|Ride"] = 1207.49, ["Neon|Fly|Ride"] = 1714.38, ["Mega|Fly|Ride"] = 6715.76}},
    ["rbxassetid://13979014954"] = {name = "Fossa", prices = {["default"] = 6.5, ["Fly"] = 196.88, ["Ride"] = 71.8, ["Neon"] = 51.77, ["Neon|Ride"] = 128.6, ["Mega"] = 211.31, ["Mega|Ride"] = 227.07, ["Mega|Fly|Ride"] = 428.66}},
    ["rbxassetid://137886461285917"] = {name = "Angus Cow", prices = {["default"] = 2.1, ["Ride"] = 24.7, ["Neon"] = 3.68, ["Neon|Fly"] = 128.6, ["Neon|Ride"] = 31.16, ["Neon|Fly|Ride"] = 127.32, ["Mega"] = 30.03, ["Mega|Fly"] = 124.69, ["Mega|Ride"] = 78.68, ["Mega|Fly|Ride"] = 212.63}},
    ["rbxassetid://128343324254978"] = {name = "Blue Cat", prices = {["default"] = 2.1, ["Ride"] = 26.24, ["Neon"] = 2.63, ["Neon|Ride"] = 52.5, ["Mega"] = 19.67, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 313.67}},
    ["rbxassetid://79274485636628"] = {name = "Indian Flying Fox", prices = {["default"] = 7.86, ["Fly"] = 60.38, ["Ride"] = 30.64, ["Fly|Ride"] = 111.45, ["Neon"] = 61.94, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 48.72, ["Neon|Fly|Ride"] = 153.57, ["Mega"] = 276.54, ["Mega|Fly"] = 286.14, ["Mega|Ride"] = 232.47, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://96039704958671"] = {name = "Singularity Pisces", prices = {["default"] = 8.33, ["Neon"] = 83.6, ["Neon|Fly|Ride"] = 855.74, ["Mega"] = 572.25, ["Mega|Ride"] = 825.16, ["Mega|Fly|Ride"] = 954.85}},
    ["rbxassetid://12489494348"] = {name = "Komodo Dragon", prices = {["default"] = 10.5, ["Fly|Ride"] = 100.74, ["Neon"] = 131.25, ["Neon|Ride"] = 57.87, ["Mega"] = 306.36, ["Mega|Fly|Ride"] = 917.51}},
    ["rbxassetid://14360919129"] = {name = "Flaming Zebra", prices = {["default"] = 12.84, ["Ride"] = 52.5, ["Fly|Ride"] = 65.63, ["Neon"] = 110.25, ["Neon|Ride"] = 125.94, ["Neon|Fly|Ride"] = 281.53, ["Mega"] = 506.63, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 626.07}},
    ["rbxassetid://108242367048842"] = {name = "Honey Badger", prices = {["default"] = 313.68, ["Ride"] = 402.29, ["Fly|Ride"] = 477.75, ["Neon"] = 3000.15, ["Neon|Ride"] = 1857.96, ["Neon|Fly|Ride"] = 3214.44, ["Mega|Fly|Ride"] = 3543.75}},
    ["rbxassetid://11119262646"] = {name = "Evil Chickatrice", prices = {["default"] = 2.5, ["Ride"] = 17.07, ["Fly|Ride"] = 100.74, ["Neon"] = 52.45, ["Neon|Ride"] = 64.3, ["Neon|Fly|Ride"] = 143.59, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 259.34}},
    ["rbxassetid://120631772928905"] = {name = "Subzero Scorpion", prices = {["default"] = 3.56, ["Ride"] = 22.32, ["Fly|Ride"] = 278.54, ["Neon"] = 45.88, ["Neon|Fly"] = 160.13, ["Neon|Ride"] = 93.22, ["Mega"] = 171.47, ["Mega|Fly|Ride"] = 1215.21}},
    ["rbxassetid://70394243440806"] = {name = "Ghostly Cat", prices = {["default"] = 6.92, ["Ride"] = 32.17, ["Fly|Ride"] = 214.32, ["Neon"] = 21.51, ["Neon|Ride"] = 90.56, ["Neon|Fly|Ride"] = 183.51, ["Mega"] = 212.63, ["Mega|Ride"] = 211.11, ["Mega|Fly|Ride"] = 428.66}},
    ["rbxassetid://108186720416551"] = {name = "Storm Condor", prices = {["default"] = 2.1, ["Ride"] = 28.94, ["Fly|Ride"] = 70.96, ["Neon"] = 6.03, ["Neon|Ride"] = 105, ["Mega"] = 38.21, ["Mega|Fly"] = 100.75, ["Mega|Ride"] = 101.07, ["Mega|Fly|Ride"] = 192.91}},
    ["rbxassetid://11181152874"] = {name = "Mule", prices = {["default"] = 42, ["Ride"] = 105, ["Fly|Ride"] = 135.02, ["Neon"] = 233.94, ["Neon|Ride"] = 230.69, ["Neon|Fly|Ride"] = 458.75, ["Mega"] = 1000.9, ["Mega|Ride"] = 896.45, ["Mega|Fly|Ride"] = 948.04}},
    ["rbxassetid://94781392732758"] = {name = "Onza", prices = {["default"] = 2.1, ["Fly"] = 71.8, ["Ride"] = 19.09, ["Fly|Ride"] = 143.59, ["Neon"] = 7.86, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 21.45, ["Neon|Fly|Ride"] = 122.73, ["Mega"] = 66.93, ["Mega|Fly"] = 161.83, ["Mega|Ride"] = 84, ["Mega|Fly|Ride"] = 199.28}},
    ["rbxassetid://102763887893057"] = {name = "Cherub Chipmunk", prices = {["default"] = 2.1, ["Fly"] = 71.8, ["Ride"] = 28.49, ["Neon"] = 4.3, ["Neon|Fly"] = 26.23, ["Neon|Ride"] = 42.88, ["Neon|Fly|Ride"] = 126.45, ["Mega"] = 30.71, ["Mega|Ride"] = 73.36, ["Mega|Fly|Ride"] = 207.9}},
    ["rbxassetid://104845330408668"] = {name = "Icy Porcupine", prices = {["default"] = 2.1, ["Ride"] = 21.45, ["Fly|Ride"] = 262.49, ["Neon"] = 8.58, ["Neon|Ride"] = 300.02, ["Neon|Fly|Ride"] = 471.19, ["Mega"] = 62.92, ["Mega|Ride"] = 72.89, ["Mega|Fly|Ride"] = 210.16}},
    ["rbxassetid://12597275903"] = {name = "White Sand Dollar", prices = {["default"] = 69.81, ["Fly"] = 143.6, ["Ride"] = 93.02, ["Fly|Ride"] = 153.67, ["Neon"] = 364.49, ["Neon|Fly"] = 428.61, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 563.73, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://9901393350"] = {name = "Irish Water Spaniel", prices = {["default"] = 285.07, ["Ride"] = 311.01, ["Fly|Ride"] = 347.82, ["Neon|Ride"] = 1365, ["Neon|Fly|Ride"] = 1500.09, ["Mega"] = 12859.28, ["Mega|Fly|Ride"] = 5888.01}},
    ["rbxassetid://128640048014369"] = {name = "River Otter", prices = {["default"] = 2.1, ["Ride"] = 123.23, ["Neon"] = 15.42, ["Neon|Ride"] = 104.83, ["Neon|Fly|Ride"] = 158.59, ["Mega"] = 78.75, ["Mega|Ride"] = 265.77, ["Mega|Fly|Ride"] = 428.94}},
    ["rbxassetid://138984599254588"] = {name = "Tree Sasquatch", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 12.87, ["Neon|Ride"] = 50.93, ["Mega"] = 70.88, ["Mega|Ride"] = 123.38, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://15870220155"] = {name = "Vulture", prices = {["default"] = 2.55, ["Ride"] = 53.82, ["Neon"] = 44.73, ["Mega"] = 286.13}},
    ["rbxassetid://7734902490"] = {name = "Halloween Black Mummy Cat", prices = {["default"] = 2.1, ["Ride"] = 18.24, ["Fly|Ride"] = 43.32, ["Neon"] = 3.93, ["Neon|Ride"] = 28.94, ["Neon|Fly|Ride"] = 97.53, ["Mega"] = 50.45, ["Mega|Ride"] = 62.18, ["Mega|Fly|Ride"] = 126}},
    ["rbxassetid://116677376014234"] = {name = "Sunflower Friend", prices = {["default"] = 2.1, ["Ride"] = 162.72, ["Neon"] = 7.23, ["Mega"] = 24.93, ["Mega|Fly|Ride"] = 989.63}},
    ["rbxassetid://13186022212"] = {name = "Grinmoire", prices = {["default"] = 2.1, ["Fly"] = 57.31, ["Ride"] = 17.05, ["Fly|Ride"] = 76.1, ["Neon"] = 3.14, ["Neon|Ride"] = 15.88, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 65.63, ["Mega|Ride"] = 49.88, ["Mega|Fly|Ride"] = 139.28}},
    ["rbxassetid://11119263014"] = {name = "Chickatrice", prices = {["default"] = 2.1, ["Fly"] = 49.64, ["Ride"] = 17, ["Fly|Ride"] = 49.88, ["Neon"] = 9.18, ["Neon|Ride"] = 39.01, ["Neon|Fly|Ride"] = 94.49, ["Mega"] = 186.47, ["Mega|Ride"] = 111.22, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://13104110160"] = {name = "Blue Ringed Octopus", prices = {["default"] = 63.93, ["Fly"] = 95.82, ["Ride"] = 55.01, ["Fly|Ride"] = 105, ["Neon|Ride"] = 130.2, ["Mega"] = 417.38, ["Mega|Ride"] = 472.5, ["Mega|Fly|Ride"] = 594.57}},
    ["rbxassetid://16088265753"] = {name = "Flaming Fox", prices = {["default"] = 70.88, ["Fly"] = 121.11, ["Ride"] = 78.68, ["Fly|Ride"] = 286.1, ["Neon"] = 342.89, ["Neon|Ride"] = 342.89, ["Mega"] = 3058.71, ["Mega|Ride"] = 1500.27, ["Mega|Fly|Ride"] = 2752.49}},
    ["rbxassetid://84105347355723"] = {name = "Gibbon", prices = {["default"] = 2.1, ["Ride"] = 19.28, ["Fly|Ride"] = 131.25, ["Neon"] = 3.65, ["Neon|Ride"] = 36.39, ["Neon|Fly|Ride"] = 228.38, ["Mega"] = 27.57, ["Mega|Ride"] = 74.6, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://9543194411"] = {name = "Swordfish", prices = {["default"] = 2.1, ["Fly"] = 16.74, ["Ride"] = 15.72, ["Fly|Ride"] = 34, ["Neon"] = 2.1, ["Neon|Ride"] = 17.82, ["Neon|Fly|Ride"] = 90.57, ["Mega"] = 36.07, ["Mega|Ride"] = 75.71, ["Mega|Fly|Ride"] = 186.47}},
    ["rbxassetid://11706157391"] = {name = "Steppe Lion", prices = {["default"] = 5.92, ["Ride"] = 39.38, ["Fly|Ride"] = 1312.5, ["Neon"] = 65.26, ["Neon|Ride"] = 428.61, ["Mega"] = 460.69, ["Mega|Ride"] = 417.37, ["Mega|Fly|Ride"] = 634.6}},
    ["rbxassetid://18119064023"] = {name = "Bald Eagle", prices = {["default"] = 390.08, ["Ride"] = 406.1, ["Fly|Ride"] = 431.82, ["Neon|Ride"] = 1143.29, ["Neon|Fly|Ride"] = 1489.37, ["Mega|Fly|Ride"] = 5001.2}},
    ["rbxassetid://6060991172"] = {name = "Lynx", prices = {["default"] = 23.62, ["Fly"] = 217.88, ["Ride"] = 49.87, ["Fly|Ride"] = 115.5, ["Neon"] = 148.32, ["Neon|Ride"] = 140.74, ["Neon|Fly|Ride"] = 223.13, ["Mega|Ride"] = 765.33, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://10614198346"] = {name = "Pomeranian", prices = {["default"] = 2.1, ["Ride"] = 20.36, ["Fly|Ride"] = 143.59, ["Neon"] = 9.19, ["Neon|Ride"] = 49.29, ["Mega"] = 63, ["Mega|Ride"] = 107.82, ["Mega|Fly|Ride"] = 277.6}},
    ["rbxassetid://13663102008"] = {name = "Angler Fish", prices = {["default"] = 2.1, ["Fly"] = 212.09, ["Ride"] = 65.63, ["Neon"] = 100.74, ["Mega"] = 283.81, ["Mega|Ride"] = 71.8}},
    ["rbxassetid://5067925193"] = {name = "Toy Monkey", prices = {["default"] = 40.21, ["Fly"] = 261.49, ["Ride"] = 39.32, ["Fly|Ride"] = 60.02, ["Neon"] = 186.44, ["Neon|Ride"] = 138.91, ["Neon|Fly|Ride"] = 206.07, ["Mega"] = 2571.86, ["Mega|Ride"] = 1858.18, ["Mega|Fly|Ride"] = 1223.72}},
    ["rbxassetid://15698960105"] = {name = "Kookaburra", prices = {["default"] = 78.9, ["Fly"] = 105, ["Ride"] = 124.69, ["Fly|Ride"] = 117.15, ["Neon"] = 400.75, ["Neon|Ride"] = 458.75, ["Neon|Fly|Ride"] = 433.13, ["Mega"] = 3144.11, ["Mega|Fly|Ride"] = 2100}},
    ["rbxassetid://14266900917"] = {name = "Ring-tailed Lemur", prices = {["default"] = 285.64, ["Fly"] = 510.11, ["Ride"] = 318.7, ["Fly|Ride"] = 662.82, ["Neon"] = 1050, ["Neon|Ride"] = 1100.65, ["Neon|Fly|Ride"] = 1215.06, ["Mega"] = 5001.2, ["Mega|Fly|Ride"] = 3512.83}},
    ["rbxassetid://10467419131"] = {name = "Leopard Cat", prices = {["default"] = 11.64, ["Ride"] = 45.47, ["Fly|Ride"] = 100.74, ["Neon"] = 82.57, ["Neon|Ride"] = 98.43, ["Neon|Fly|Ride"] = 193.06, ["Mega"] = 572.25, ["Mega|Ride"] = 369.39, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://6498256485"] = {name = "Crab", prices = {["default"] = 2.1, ["Fly"] = 26.24, ["Ride"] = 17.07, ["Fly|Ride"] = 57.86, ["Neon"] = 7.87, ["Neon|Fly"] = 71.8, ["Neon|Ride"] = 26.13, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 85.74, ["Mega|Ride"] = 90.56, ["Mega|Fly|Ride"] = 234.7}},
    ["rbxassetid://5721843587"] = {name = "Glyptodon", prices = {["default"] = 2.1, ["Fly"] = 29.91, ["Ride"] = 16.47, ["Fly|Ride"] = 62.95, ["Neon"] = 22.31, ["Neon|Ride"] = 39.51, ["Neon|Fly|Ride"] = 105, ["Mega"] = 213.09, ["Mega|Ride"] = 218.8, ["Mega|Fly|Ride"] = 280.49}},
    ["rbxassetid://13979141397"] = {name = "Giant Anteater", prices = {["default"] = 269.94, ["Ride"] = 328.13, ["Fly|Ride"] = 365.98, ["Neon"] = 1223.62, ["Neon|Ride"] = 1198.39, ["Neon|Fly|Ride"] = 1455.08}},
    ["rbxassetid://109730629255705"] = {name = "Ruddy Duck", prices = {["default"] = 2.1, ["Neon"] = 6.56, ["Neon|Fly|Ride"] = 118125, ["Mega"] = 35.44, ["Mega|Ride"] = 187.2}},
    ["rbxassetid://6498259006"] = {name = "Clownfish", prices = {["default"] = 3.87, ["Fly"] = 97.53, ["Ride"] = 16.21, ["Neon"] = 36.52, ["Neon|Ride"] = 36.44, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 153.7, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 240.37}},
    ["rbxassetid://11758569695"] = {name = "Amami Rabbit", prices = {["default"] = 17.77, ["Ride"] = 85.73, ["Fly|Ride"] = 211.32, ["Neon"] = 91.86, ["Neon|Ride"] = 137.64, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 432.18, ["Mega|Ride"] = 513.32, ["Mega|Fly|Ride"] = 640.83}},
    ["rbxassetid://11505509482"] = {name = "Ice Wolf", prices = {["default"] = 62.99, ["Fly"] = 100.63, ["Ride"] = 90.57, ["Fly|Ride"] = 89.93, ["Neon|Ride"] = 458.75, ["Neon|Fly|Ride"] = 416.32, ["Mega|Fly|Ride"] = 1425.24}},
    ["rbxassetid://9994480266"] = {name = "Royal Palace Spaniel", prices = {["default"] = 22.08, ["Fly"] = 42, ["Ride"] = 34.18, ["Fly|Ride"] = 61.94, ["Neon"] = 100.74, ["Neon|Ride"] = 111.57, ["Neon|Fly|Ride"] = 153.69, ["Mega"] = 612.97, ["Mega|Ride"] = 492.96, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://100897154120273"] = {name = "Clumpty", prices = {["default"] = 2.1, ["Ride"] = 54.26, ["Neon"] = 2.1, ["Neon|Ride"] = 29.56, ["Mega"] = 18.36, ["Mega|Fly|Ride"] = 367.02}},
    ["rbxassetid://11108831285"] = {name = "Ocelot", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 19.69, ["Neon"] = 2.1, ["Neon|Ride"] = 39.37, ["Neon|Fly|Ride"] = 66.35, ["Mega"] = 19.69, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 99.82}},
    ["rbxassetid://99323773370664"] = {name = "Dire Wolf", prices = {["default"] = 6.48, ["Ride"] = 26.23, ["Fly|Ride"] = 127.31, ["Neon"] = 18.36, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 56.37, ["Neon|Fly|Ride"] = 114.68, ["Mega"] = 145.9, ["Mega|Fly"] = 214.34, ["Mega|Ride"] = 173.23, ["Mega|Fly|Ride"] = 427.59}},
    ["rbxassetid://17649307413"] = {name = "Mini Pig", prices = {["default"] = 1868.72, ["Fly"] = 1758.75, ["Ride"] = 1830.94, ["Fly|Ride"] = 1771.87, ["Neon"] = 6857.46, ["Neon|Ride"] = 5658.56, ["Neon|Fly|Ride"] = 4676.22, ["Mega|Fly|Ride"] = 12600}},
    ["rbxassetid://12720029753"] = {name = "Border Collie", prices = {["default"] = 628.34, ["Ride"] = 641.83, ["Fly|Ride"] = 720.74, ["Neon|Fly|Ride"] = 1949.07, ["Mega"] = 17145.7, ["Mega|Fly|Ride"] = 9286.55}},
    ["rbxassetid://4440866760"] = {name = "Pig", prices = {["default"] = 347.82, ["Fly"] = 480.64, ["Ride"] = 395.59, ["Fly|Ride"] = 406.88, ["Neon"] = 745.5, ["Neon|Fly"] = 1178.64, ["Neon|Ride"] = 928.99, ["Neon|Fly|Ride"] = 871.5, ["Mega|Fly|Ride"] = 2493.74}},
    ["rbxassetid://4506925854"] = {name = "Arctic Fox", prices = {["default"] = 315, ["Fly"] = 398.06, ["Ride"] = 374.69, ["Fly|Ride"] = 393.75, ["Neon"] = 764.91, ["Neon|Fly"] = 3058.43, ["Neon|Ride"] = 786.47, ["Neon|Fly|Ride"] = 833.44, ["Mega|Fly|Ride"] = 3676.7}},
    ["rbxassetid://11758575618"] = {name = "Black Moon Bear", prices = {["default"] = 2.1, ["Ride"] = 14.42, ["Fly|Ride"] = 52.49, ["Neon"] = 3.94, ["Neon|Fly"] = 153.67, ["Neon|Ride"] = 20.78, ["Neon|Fly|Ride"] = 76.85, ["Mega"] = 145.92, ["Mega|Ride"] = 160.75, ["Mega|Fly|Ride"] = 137.64}},
    ["rbxassetid://15547272520"] = {name = "Christmas Pudding Pup", prices = {["default"] = 131.25, ["Ride"] = 190.32, ["Fly|Ride"] = 210, ["Neon"] = 685.29, ["Neon|Ride"] = 581.67, ["Neon|Fly|Ride"] = 582.73, ["Mega"] = 3843.87, ["Mega|Ride"] = 7545.19, ["Mega|Fly|Ride"] = 1903.12}},
    ["rbxassetid://78519945248690"] = {name = "Zombie Chick", prices = {["default"] = 2.1, ["Fly"] = 183.75, ["Ride"] = 24.66, ["Neon"] = 3.93, ["Neon|Ride"] = 28.93, ["Neon|Fly|Ride"] = 112.88, ["Mega"] = 59.07, ["Mega|Ride"] = 52.48, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://10357178561"] = {name = "Ibis", prices = {["default"] = 2.1, ["Fly"] = 19.3, ["Ride"] = 16.79, ["Fly|Ride"] = 49.88, ["Neon"] = 13.77, ["Neon|Ride"] = 37.07, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 114.68, ["Mega|Ride"] = 126.47, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://96759122303055"] = {name = "Clubtail Dragonfly", prices = {["default"] = 2.1, ["Neon"] = 3.93, ["Neon|Ride"] = 76.85, ["Neon|Fly|Ride"] = 112.96, ["Mega"] = 26.25, ["Mega|Ride"] = 128.63}},
    ["rbxassetid://12778628897"] = {name = "Karate Gorilla", prices = {["default"] = 45.25, ["Fly|Ride"] = 209.88, ["Neon"] = 273, ["Neon|Ride"] = 420, ["Mega"] = 2143.22, ["Mega|Ride"] = 730.85, ["Mega|Fly|Ride"] = 856.23}},
    ["rbxassetid://13104121371"] = {name = "Poison Dart Frog", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 19.28, ["Neon"] = 26.25, ["Mega"] = 143.6, ["Mega|Ride"] = 228.24}},
    ["rbxassetid://71881209536633"] = {name = "Humbug", prices = {["default"] = 2.1, ["Ride"] = 17.94, ["Neon"] = 2.1, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 27.35, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 17.03, ["Mega|Ride"] = 42.88, ["Mega|Fly|Ride"] = 107.82}},
    ["rbxassetid://11109314958"] = {name = "Ghost Wolf", prices = {["default"] = 2.1, ["Fly"] = 32.82, ["Ride"] = 15.09, ["Fly|Ride"] = 44.73, ["Neon"] = 5.24, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 24.66, ["Neon|Fly|Ride"] = 84, ["Mega"] = 44.58, ["Mega|Fly"] = 105, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 156.42}},
    ["rbxassetid://16088267136"] = {name = "Wildfire Hawk", prices = {["default"] = 4.72, ["Fly"] = 28.95, ["Ride"] = 21.45, ["Fly|Ride"] = 68.82, ["Neon"] = 35.76, ["Neon|Ride"] = 47.25, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 196.88, ["Mega|Ride"] = 410.44, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://16898328648"] = {name = "Preppy Capuchin Monkey", prices = {["default"] = 8.06, ["Ride"] = 44.18, ["Fly|Ride"] = 107.82, ["Neon"] = 21.45, ["Mega"] = 300.06, ["Mega|Ride"] = 383.07}},
    ["rbxassetid://15921713413"] = {name = "Thorny Devil", prices = {["default"] = 2.1, ["Ride"] = 22.29, ["Fly|Ride"] = 143.59, ["Neon"] = 185.8, ["Neon|Fly|Ride"] = 688.13, ["Mega"] = 385.8, ["Mega|Ride"] = 458.07}},
    ["rbxassetid://16441364976"] = {name = "Gold Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 25.72, ["Ride"] = 19.29, ["Fly|Ride"] = 70.93, ["Neon"] = 2.63, ["Neon|Ride"] = 28.94, ["Neon|Fly|Ride"] = 52.49, ["Mega"] = 39.38, ["Mega|Ride"] = 124.95, ["Mega|Fly|Ride"] = 197.28}},
    ["rbxassetid://8077189117"] = {name = "Puffin", prices = {["default"] = 124.69, ["Fly"] = 264.85, ["Ride"] = 128.6, ["Fly|Ride"] = 217.88, ["Neon"] = 779.81, ["Neon|Ride"] = 840.06, ["Neon|Fly|Ride"] = 795.93, ["Mega"] = 8572.87, ["Mega|Fly|Ride"] = 2330.37}},
    ["rbxassetid://8663441120"] = {name = "Lunar Tiger", prices = {["default"] = 2.1, ["Fly"] = 16.09, ["Ride"] = 13.71, ["Fly|Ride"] = 32.8, ["Neon"] = 2.1, ["Neon|Fly"] = 25.73, ["Neon|Ride"] = 18, ["Neon|Fly|Ride"] = 58.79, ["Mega"] = 26.14, ["Mega|Fly"] = 143.6, ["Mega|Ride"] = 47.39, ["Mega|Fly|Ride"] = 118.13}},
    ["rbxassetid://17174216294"] = {name = "Skunk", prices = {["default"] = 5.25, ["Ride"] = 50.37, ["Neon"] = 56.44, ["Neon|Ride"] = 143.58, ["Neon|Fly|Ride"] = 143.6, ["Mega"] = 277.36, ["Mega|Ride"] = 313.53, ["Mega|Fly|Ride"] = 617.26}},
    ["rbxassetid://13981141292"] = {name = "Kiwi", prices = {["default"] = 47.73, ["Ride"] = 89.25, ["Fly|Ride"] = 171.45, ["Neon"] = 170.63, ["Neon|Ride"] = 305.22, ["Neon|Fly|Ride"] = 421.32, ["Mega"] = 959.11, ["Mega|Ride"] = 929.1, ["Mega|Fly|Ride"] = 681.82}},
    ["rbxassetid://3409443617"] = {name = "Meerkat", prices = {["default"] = 188.99, ["Ride"] = 242.81, ["Fly|Ride"] = 328.13, ["Neon"] = 928.99, ["Neon|Ride"] = 699.57, ["Neon|Fly|Ride"] = 885.94, ["Mega|Fly|Ride"] = 2957.64}},
    ["rbxassetid://99042906016947"] = {name = "Seafoam Butterfly", prices = {["default"] = 14.43, ["Neon"] = 68.25, ["Mega"] = 288.75, ["Mega|Ride"] = 341.25, ["Mega|Fly|Ride"] = 1280.58}},
    ["rbxassetid://15504847683"] = {name = "Gingerbread Hare", prices = {["default"] = 9.19, ["Fly"] = 47.25, ["Ride"] = 51.19, ["Fly|Ride"] = 122.72, ["Neon"] = 123.38, ["Neon|Ride"] = 428.61, ["Neon|Fly|Ride"] = 286.1, ["Mega"] = 667.63, ["Mega|Ride"] = 471.85, ["Mega|Fly|Ride"] = 507.95}},
    ["rbxassetid://15302316802"] = {name = "Peppermint Penguin", prices = {["default"] = 945, ["Fly"] = 1439.82, ["Ride"] = 958.12, ["Fly|Ride"] = 1061.81, ["Neon|Ride"] = 3675, ["Neon|Fly|Ride"] = 3738, ["Mega|Fly|Ride"] = 8531.25}},
    ["rbxassetid://10318106124"] = {name = "Scarlet Butterfly", prices = {["default"] = 7.87, ["Fly"] = 31.48, ["Ride"] = 20.03, ["Fly|Ride"] = 68.18, ["Neon"] = 35.43, ["Neon|Fly"] = 61.94, ["Neon|Ride"] = 45.89, ["Neon|Fly|Ride"] = 105.84, ["Mega"] = 264.48, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://14145989411"] = {name = "Toy Poodle", prices = {["default"] = 8.55, ["Fly"] = 14145.21, ["Ride"] = 57.87, ["Neon"] = 62.16, ["Neon|Ride"] = 143.59, ["Mega"] = 340.6, ["Mega|Fly"] = 525, ["Mega|Fly|Ride"] = 464.98}},
    ["rbxassetid://82833859118891"] = {name = "Snowy Mammoth", prices = {["default"] = 2.1, ["Ride"] = 22.73, ["Fly|Ride"] = 56.39, ["Neon"] = 12.59, ["Neon|Ride"] = 38.1, ["Neon|Fly|Ride"] = 211.76, ["Mega"] = 79.32, ["Mega|Ride"] = 114.7, ["Mega|Fly|Ride"] = 270.37}},
    ["rbxassetid://12917346501"] = {name = "Happy Duckling", prices = {["default"] = 18.38, ["Fly"] = 70.93, ["Ride"] = 34.85, ["Fly|Ride"] = 93.77, ["Neon"] = 72.45, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 170.61, ["Mega"] = 458.67, ["Mega|Ride"] = 366.65, ["Mega|Fly|Ride"] = 425.41}},
    ["rbxassetid://7064993901"] = {name = "2021 Uplift Butterfly", prices = {["default"] = 3.92, ["Fly"] = 26.22, ["Ride"] = 15.74, ["Fly|Ride"] = 50.58, ["Neon"] = 22.95, ["Neon|Ride"] = 39.01, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 218.63, ["Mega|Ride"] = 116.82, ["Mega|Fly|Ride"] = 178.5}},
    ["rbxassetid://10926054144"] = {name = "Slug", prices = {["default"] = 2.1, ["Ride"] = 13.13, ["Neon|Fly"] = 13125, ["Neon|Ride"] = 42, ["Mega"] = 93.11, ["Mega|Ride"] = 118.81, ["Mega|Fly|Ride"] = 523.04}},
    ["rbxassetid://11571113906"] = {name = "Glacier Moth", prices = {["default"] = 137.18, ["Ride"] = 183.38, ["Fly|Ride"] = 286.1, ["Neon"] = 857.2, ["Neon|Ride"] = 917.49, ["Neon|Fly|Ride"] = 787.5, ["Mega|Fly|Ride"] = 3286.63}},
    ["rbxassetid://73641371341710"] = {name = "Ice Cube", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 28.94, ["Neon"] = 4.2, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 64.32, ["Mega|Ride"] = 84, ["Mega|Fly|Ride"] = 156.45}},
    ["rbxassetid://13077767764"] = {name = "Eel", prices = {["default"] = 4.19, ["Fly"] = 42.87, ["Ride"] = 39.38, ["Neon"] = 21.45, ["Neon|Ride"] = 286.1, ["Mega"] = 107.18, ["Mega|Ride"] = 268.37}},
    ["rbxassetid://134995672989153"] = {name = "Hammerhead Shark", prices = {["default"] = 6.57, ["Ride"] = 42.88, ["Neon"] = 18.38, ["Neon|Ride"] = 52.49, ["Mega"] = 98.7, ["Mega|Ride"] = 183.1, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://15555939727"] = {name = "Snow Monkey", prices = {["default"] = 102.27, ["Fly"] = 196.77, ["Ride"] = 148.32, ["Fly|Ride"] = 281.27, ["Neon"] = 428.12, ["Neon|Ride"] = 671.79, ["Neon|Fly|Ride"] = 627.83, ["Mega"] = 2143.22, ["Mega|Ride"] = 1674.44, ["Mega|Fly|Ride"] = 1443.75}},
    ["rbxassetid://11758575992"] = {name = "Water Rabbit", prices = {["default"] = 38.04, ["Ride"] = 49.88, ["Fly|Ride"] = 535.76, ["Neon"] = 137.64, ["Neon|Ride"] = 176.64, ["Neon|Fly|Ride"] = 507.95, ["Mega"] = 630.12, ["Mega|Ride"] = 613.32, ["Mega|Fly|Ride"] = 636.56}},
    ["rbxassetid://90987982535884"] = {name = "Great Pyrenees", prices = {["default"] = 19.67, ["Fly"] = 39.38, ["Ride"] = 47.25, ["Fly|Ride"] = 214.32, ["Neon"] = 65.44, ["Neon|Ride"] = 91.03, ["Neon|Fly|Ride"] = 250.74, ["Mega"] = 426.51, ["Mega|Fly"] = 714.78, ["Mega|Ride"] = 444.94, ["Mega|Fly|Ride"] = 471.19}},
    ["rbxassetid://84560154336174"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 16.09, ["Neon"] = 3.94, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 21.45, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 33.15, ["Mega|Ride"] = 62.25, ["Mega|Fly|Ride"] = 272.62}},
    ["rbxassetid://4506847061"] = {name = "Reindeer", prices = {["default"] = 35.43, ["Fly"] = 82.71, ["Ride"] = 73.5, ["Fly|Ride"] = 150.94, ["Neon"] = 220.49, ["Neon|Fly"] = 250.41, ["Neon|Ride"] = 262.48, ["Neon|Fly|Ride"] = 283.39, ["Mega|Ride"] = 760.86, ["Mega|Fly|Ride"] = 784.88}},
    ["rbxassetid://98687388677942"] = {name = "Moonpine", prices = {["default"] = 2.1, ["Fly"] = 17.15, ["Ride"] = 21.45, ["Neon"] = 4.85, ["Neon|Fly|Ride"] = 588, ["Mega"] = 37.06, ["Mega|Ride"] = 100.75}},
    ["rbxassetid://11109032702"] = {name = "Green Amazon", prices = {["default"] = 15.75, ["Fly"] = 53.92, ["Ride"] = 30.66, ["Fly|Ride"] = 83.6, ["Neon"] = 84.67, ["Neon|Ride"] = 57.87, ["Neon|Fly|Ride"] = 128.61, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://3743730108"] = {name = "Black Panther", prices = {["default"] = 51.19, ["Ride"] = 70.74, ["Fly|Ride"] = 163.15, ["Neon"] = 286.1, ["Neon|Ride"] = 371.82, ["Neon|Fly|Ride"] = 517.25, ["Mega"] = 1543.13, ["Mega|Fly|Ride"] = 1518.83}},
    ["rbxassetid://3181727398"] = {name = "Chocolate Labrador", prices = {["default"] = 2.1, ["Fly"] = 37.53, ["Ride"] = 15.74, ["Fly|Ride"] = 53.59, ["Neon"] = 2.1, ["Neon|Fly"] = 22.44, ["Neon|Ride"] = 19.05, ["Neon|Fly|Ride"] = 50.37, ["Mega"] = 21.19, ["Mega|Fly"] = 100.75, ["Mega|Ride"] = 41.83, ["Mega|Fly|Ride"] = 91.81}},
    ["rbxassetid://134636987874448"] = {name = "Nebula Snake", prices = {["default"] = 2.63, ["Ride"] = 38.07, ["Fly|Ride"] = 480.56, ["Neon"] = 12.87, ["Neon|Ride"] = 57.46, ["Neon|Fly|Ride"] = 143.59, ["Mega"] = 183.51, ["Mega|Fly|Ride"] = 357.67}},
    ["rbxassetid://13104122150"] = {name = "Hippo", prices = {["default"] = 18.38, ["Ride"] = 36.75, ["Fly|Ride"] = 93.81, ["Neon"] = 90.55, ["Neon|Ride"] = 200.39, ["Neon|Fly|Ride"] = 282.65, ["Mega"] = 459.38, ["Mega|Ride"] = 609.81, ["Mega|Fly|Ride"] = 702.99}},
    ["rbxassetid://103821295208934"] = {name = "Black Rhino", prices = {["default"] = 2.1, ["Ride"] = 21, ["Fly|Ride"] = 214.32, ["Neon"] = 2.1, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 102.88, ["Mega"] = 14.68, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 304.35}},
    ["rbxassetid://14782580070"] = {name = "Undead Elk", prices = {["default"] = 2.63, ["Fly"] = 210, ["Ride"] = 24.94, ["Fly|Ride"] = 143.59, ["Neon"] = 26.21, ["Neon|Ride"] = 61.94, ["Neon|Fly|Ride"] = 420, ["Mega"] = 246.39, ["Mega|Fly"] = 787.5, ["Mega|Ride"] = 290.42, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://8566683782"] = {name = "Giant Blue Scarab", prices = {["default"] = 12.53, ["Ride"] = 16.96, ["Fly|Ride"] = 107.63, ["Neon"] = 328.13, ["Neon|Ride"] = 305673.5, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 342.92, ["Mega|Fly|Ride"] = 530.46}},
    ["rbxassetid://14850232913"] = {name = "Cute-A-Cabra", prices = {["default"] = 2.1, ["Ride"] = 42.35, ["Fly|Ride"] = 45.86, ["Neon"] = 15.74, ["Neon|Ride"] = 72.19, ["Mega"] = 181.21, ["Mega|Ride"] = 220.21, ["Mega|Fly|Ride"] = 278.01}},
    ["rbxassetid://15508248825"] = {name = "Eggnog Dog", prices = {["default"] = 9.19, ["Fly"] = 2143.22, ["Ride"] = 59.84, ["Fly|Ride"] = 280.74, ["Neon"] = 61.68, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 394.36, ["Mega"] = 276.49, ["Mega|Ride"] = 450.85, ["Mega|Fly|Ride"] = 514.38}},
    ["rbxassetid://17822797244"] = {name = "Orange Betta Fish", prices = {["default"] = 2.1, ["Ride"] = 28.94, ["Fly|Ride"] = 114.7, ["Neon"] = 6.57, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 91.76, ["Mega"] = 63.24, ["Mega|Fly"] = 171.47, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 220.77}},
    ["rbxassetid://9922274393"] = {name = "Retired Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://103431939950304"] = {name = "Pink Dog", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 30.98, ["Neon|Fly|Ride"] = 822.08, ["Mega"] = 31.5, ["Mega|Ride"] = 122.73, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://15227882502"] = {name = "Christmas Future Egg", prices = {["default"] = 15.7}},
    ["rbxassetid://12597276740"] = {name = "Red Sand Dollar", prices = {["default"] = 73.7, ["Fly"] = 99.81, ["Ride"] = 81.38, ["Fly|Ride"] = 118.12, ["Neon"] = 222.33, ["Neon|Ride"] = 228.37, ["Neon|Fly|Ride"] = 529.67, ["Mega|Ride"] = 786.57, ["Mega|Fly|Ride"] = 750.15}},
    ["rbxassetid://136447612467002"] = {name = "Glyptodon Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 15.42, ["Mega|Ride"] = 114.48}},
    ["rbxassetid://101033810950061"] = {name = "Sea Slug", prices = {["default"] = 522.38, ["Fly"] = 760.86, ["Ride"] = 657.9, ["Fly|Ride"] = 714.7, ["Neon"] = 4285.93, ["Neon|Ride"] = 2571.56, ["Neon|Fly|Ride"] = 3135.15, ["Mega"] = 17145.7, ["Mega|Fly|Ride"] = 7844.17}},
    ["rbxassetid://14353536658"] = {name = "Birthday Butterfly 2023", prices = {["default"] = 26.25, ["Ride"] = 42.88, ["Fly|Ride"] = 79.3, ["Mega|Ride"] = 141.47, ["Mega|Fly|Ride"] = 562.42}},
    ["rbxassetid://9938967851"] = {name = "Tan Chow-Chow", prices = {["default"] = 3.94, ["Fly"] = 91.88, ["Ride"] = 16.69, ["Fly|Ride"] = 62.97, ["Neon"] = 17.05, ["Neon|Ride"] = 30.98, ["Neon|Fly|Ride"] = 85.32, ["Mega"] = 115.19, ["Mega|Ride"] = 100.75, ["Mega|Fly|Ride"] = 214.34}},
    ["rbxassetid://14448124117"] = {name = "Chipmunk", prices = {["default"] = 15.26, ["Ride"] = 59.32, ["Fly|Ride"] = 106.32, ["Neon"] = 98.59, ["Neon|Ride"] = 276.94, ["Neon|Fly|Ride"] = 351.46, ["Mega"] = 794.54, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 452.81}},
    ["rbxassetid://13104108894"] = {name = "Lammergeier", prices = {["default"] = 2.1, ["Fly"] = 36.02, ["Ride"] = 39.38, ["Fly|Ride"] = 131.25, ["Neon"] = 114.66, ["Mega"] = 294, ["Mega|Fly|Ride"] = 993.2}},
    ["rbxassetid://14446659851"] = {name = "Raccoon", prices = {["default"] = 9.93, ["Ride"] = 99.79, ["Fly|Ride"] = 214.32, ["Neon"] = 65.62, ["Neon|Fly"] = 28431.63, ["Neon|Ride"] = 177.19, ["Neon|Fly|Ride"] = 551.25, ["Mega"] = 381.94, ["Mega|Ride"] = 363.57, ["Mega|Fly|Ride"] = 458.76}},
    ["rbxassetid://84477079324217"] = {name = "Peachick", prices = {["default"] = 8.58, ["Fly"] = 143.6, ["Ride"] = 22.03, ["Neon"] = 18.94, ["Neon|Fly"] = 57.87, ["Neon|Ride"] = 38.59, ["Neon|Fly|Ride"] = 128.6, ["Mega"] = 215.25, ["Mega|Ride"] = 286.14, ["Mega|Fly|Ride"] = 321.54}},
    ["rbxassetid://9718162456"] = {name = "Donkey", prices = {["default"] = 2.1, ["Fly"] = 24.94, ["Ride"] = 15.73, ["Fly|Ride"] = 38.06, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 16.09, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 10.35, ["Mega|Fly"] = 66.41, ["Mega|Ride"] = 30.98, ["Mega|Fly|Ride"] = 110.51}},
    ["rbxassetid://93800993117604"] = {name = "Love Bird", prices = {["default"] = 7.86, ["Fly"] = 71.8, ["Ride"] = 31.08, ["Fly|Ride"] = 124.69, ["Neon"] = 45.91, ["Neon|Fly"] = 383.04, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 208.04, ["Mega"] = 208.69, ["Mega|Ride"] = 308.44, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://13665143675"] = {name = "Lion Cub", prices = {["default"] = 333.99, ["Ride"] = 325.5, ["Fly|Ride"] = 428.61, ["Neon"] = 1480.5, ["Neon|Ride"] = 1050, ["Neon|Fly|Ride"] = 1259.33, ["Mega|Fly|Ride"] = 4223.07}},
    ["rbxassetid://13883284001"] = {name = "Ice Cream Hermit Crab", prices = {["default"] = 97.22, ["Ride"] = 158.59, ["Fly|Ride"] = 7857.15, ["Neon"] = 612.4, ["Neon|Ride"] = 757.55, ["Neon|Fly|Ride"] = 769.33, ["Mega"] = 2119.41, ["Mega|Ride"] = 3360, ["Mega|Fly|Ride"] = 1595.18}},
    ["rbxassetid://8938701212"] = {name = "Woodpecker", prices = {["default"] = 2.1, ["Fly"] = 32.82, ["Ride"] = 15.3, ["Fly|Ride"] = 39.37, ["Neon"] = 3.94, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 153.57, ["Mega"] = 85.74, ["Mega|Fly"] = 213.27, ["Mega|Ride"] = 153.7, ["Mega|Fly|Ride"] = 156.71}},
    ["rbxassetid://4800190034"] = {name = "Toucan", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 13.55, ["Fly|Ride"] = 32.82, ["Neon"] = 8.32, ["Neon|Fly"] = 16643.26, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 59.07, ["Mega"] = 94.32, ["Mega|Ride"] = 91.87, ["Mega|Fly|Ride"] = 192.4}},
    ["rbxassetid://15886122789"] = {name = "Deathstalker Scorpion", prices = {["default"] = 2.1, ["Ride"] = 20.98, ["Fly|Ride"] = 98.44, ["Neon"] = 36.44, ["Mega"] = 175.76}},
    ["rbxassetid://12139402705"] = {name = "Sheeeeep", prices = {["default"] = 251.99, ["Ride"] = 309.03, ["Fly|Ride"] = 364.37, ["Neon"] = 1371.5, ["Neon|Ride"] = 1312.5, ["Neon|Fly|Ride"] = 1383.3, ["Mega|Fly|Ride"] = 3856.73}},
    ["rbxassetid://7126720389"] = {name = "Hydra", prices = {["default"] = 2.1, ["Fly"] = 17.21, ["Ride"] = 14.36, ["Fly|Ride"] = 34.73, ["Neon"] = 12.58, ["Neon|Fly"] = 59.07, ["Neon|Ride"] = 27.56, ["Neon|Fly|Ride"] = 64.23, ["Mega"] = 147.9, ["Mega|Ride"] = 143.01, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://17662289865"] = {name = "Punk Pony", prices = {["default"] = 3.71, ["Fly|Ride"] = 211, ["Neon"] = 16.75, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 458.75, ["Mega"] = 108.94, ["Mega|Ride"] = 118.13}},
    ["rbxassetid://84009422958505"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 144.38, ["Ride"] = 91.87, ["Neon"] = 3.86, ["Neon|Ride"] = 71.8, ["Mega"] = 37.53, ["Mega|Ride"] = 321.14, ["Mega|Fly|Ride"] = 714.78}},
    ["rbxassetid://9473352533"] = {name = "Space Whale", prices = {["default"] = 12.96, ["Fly"] = 36.45, ["Ride"] = 18.36, ["Fly|Ride"] = 54, ["Neon"] = 111.57, ["Neon|Ride"] = 59.06, ["Neon|Fly|Ride"] = 341.25, ["Mega"] = 741.57, ["Mega|Ride"] = 397.98, ["Mega|Fly|Ride"] = 383.25}},
    ["rbxassetid://71528203783155"] = {name = "Pupcake", prices = {["default"] = 56.35, ["Ride"] = 85.32, ["Fly|Ride"] = 211.76, ["Neon"] = 169.15, ["Neon|Ride"] = 245.16, ["Neon|Fly|Ride"] = 315, ["Mega"] = 498.75, ["Mega|Ride"] = 577.5, ["Mega|Fly|Ride"] = 622.13}},
    ["rbxassetid://4440867010"] = {name = "Drake", prices = {["default"] = 27.33, ["Fly"] = 91.88, ["Ride"] = 51.17, ["Neon"] = 65.63, ["Neon|Fly"] = 290.07, ["Neon|Ride"] = 143.59, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 989.1, ["Mega|Ride"] = 625.84, ["Mega|Fly|Ride"] = 719.25}},
    ["rbxassetid://9708962205"] = {name = "Parakeet", prices = {["default"] = 2.1, ["Fly"] = 16.96, ["Ride"] = 12.34, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 28.94, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 54.66, ["Mega"] = 13.1, ["Mega|Fly"] = 71.79, ["Mega|Ride"] = 30.19, ["Mega|Fly|Ride"] = 110.25}},
    ["rbxassetid://4883302468"] = {name = "Shrew", prices = {["default"] = 178.54, ["Fly"] = 286.79, ["Ride"] = 173.25, ["Fly|Ride"] = 221.82, ["Neon"] = 612.4, ["Neon|Ride"] = 728.44, ["Neon|Fly|Ride"] = 916.23, ["Mega|Fly|Ride"] = 3081.94}},
    ["rbxassetid://11507151679"] = {name = "Irish Elk", prices = {["default"] = 10.74, ["Fly"] = 210, ["Ride"] = 32.82, ["Fly|Ride"] = 59.07, ["Neon"] = 78.67, ["Neon|Ride"] = 141.46, ["Mega"] = 321.49, ["Mega|Ride"] = 385.8, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://17163957321"] = {name = "Blue Jay", prices = {["default"] = 2.1, ["Ride"] = 15.75, ["Fly|Ride"] = 32.82, ["Neon"] = 3.87, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 128.61, ["Mega"] = 50.38, ["Mega|Fly"] = 111.57, ["Mega|Ride"] = 105.04}},
    ["rbxassetid://8705079225"] = {name = "Abyssinian Cat", prices = {["default"] = 2.1, ["Ride"] = 15.75, ["Fly|Ride"] = 53.52, ["Neon"] = 2.1, ["Neon|Ride"] = 21.45, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 15.73, ["Mega|Fly"] = 121.11, ["Mega|Ride"] = 43.32, ["Mega|Fly|Ride"] = 100.75}},
    ["rbxassetid://17059483392"] = {name = "Velociraptor", prices = {["default"] = 4.3, ["Ride"] = 20.98, ["Fly|Ride"] = 141.91, ["Neon"] = 5.24, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 7144.41, ["Mega"] = 170.63, ["Mega|Ride"] = 133.94, ["Mega|Fly|Ride"] = 214.34}},
    ["rbxassetid://16548686870"] = {name = "Hamster", prices = {["default"] = 9.34, ["Fly"] = 23.07, ["Ride"] = 25.73, ["Fly|Ride"] = 63, ["Neon"] = 49.88, ["Neon|Ride"] = 57.85, ["Neon|Fly|Ride"] = 124.69, ["Mega"] = 450.1, ["Mega|Ride"] = 294, ["Mega|Fly|Ride"] = 431.17}},
    ["rbxassetid://13883285383"] = {name = "Castle Hermit Crab", prices = {["default"] = 6.55, ["Ride"] = 21.45, ["Neon"] = 70.88, ["Neon|Ride"] = 84, ["Mega"] = 191.83, ["Mega|Ride"] = 213.03, ["Mega|Fly|Ride"] = 280.08}},
    ["rbxassetid://82240382561696"] = {name = "Cocoadile", prices = {["default"] = 2.1, ["Ride"] = 65.63, ["Neon"] = 2.63, ["Neon|Ride"] = 36.75, ["Mega"] = 18.38, ["Mega|Fly"] = 102.38, ["Mega|Ride"] = 73.42, ["Mega|Fly|Ride"] = 159.65}},
    ["rbxassetid://74702714943302"] = {name = "Grave Owl", prices = {["default"] = 6.56, ["Ride"] = 20.65, ["Fly|Ride"] = 91.87, ["Neon"] = 22.32, ["Neon|Fly"] = 196.88, ["Neon|Ride"] = 56.41, ["Neon|Fly|Ride"] = 117.27, ["Mega"] = 106.32, ["Mega|Ride"] = 184.33, ["Mega|Fly|Ride"] = 442.32}},
    ["rbxassetid://97556530589327"] = {name = "Bison", prices = {["default"] = 2.1, ["Ride"] = 210, ["Neon"] = 3.94, ["Neon|Ride"] = 31.48, ["Mega"] = 30.64, ["Mega|Ride"] = 69.55, ["Mega|Fly|Ride"] = 612.4}},
    ["rbxassetid://11694855214"] = {name = "Shetland Pony Dark Brown", prices = {["default"] = 2.1, ["Fly"] = 23.59, ["Ride"] = 17.07, ["Fly|Ride"] = 131.25, ["Neon"] = 3.93, ["Neon|Ride"] = 25.25, ["Neon|Fly|Ride"] = 107.16, ["Mega"] = 47.12, ["Mega|Ride"] = 92.17, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://14398823196"] = {name = "Alpaca", prices = {["default"] = 1378.11, ["Fly"] = 1789.59, ["Ride"] = 1561.87, ["Fly|Ride"] = 1443.75, ["Neon"] = 5839.57, ["Neon|Ride"] = 6428.87, ["Neon|Fly|Ride"] = 5118.75, ["Mega|Fly|Ride"] = 16549.89}},
    ["rbxassetid://5721843716"] = {name = "Pterodactyl", prices = {["default"] = 2.1, ["Fly"] = 15.81, ["Ride"] = 15.9, ["Fly|Ride"] = 40.74, ["Neon"] = 5.25, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 32.17, ["Neon|Fly|Ride"] = 177.89, ["Mega"] = 143.6, ["Mega|Fly|Ride"] = 243.27}},
    ["rbxassetid://82057257613990"] = {name = "Unicorn Ducky", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Fly|Ride"] = 100.74, ["Neon"] = 6.57, ["Neon|Fly"] = 28.94, ["Neon|Ride"] = 171.45, ["Mega"] = 72.89, ["Mega|Ride"] = 129.94, ["Mega|Fly|Ride"] = 299.24}},
    ["rbxassetid://4708551366"] = {name = "Frog", prices = {["default"] = 8.45, ["Ride"] = 23.07, ["Fly|Ride"] = 49.88, ["Neon"] = 26.25, ["Neon|Ride"] = 52.49, ["Neon|Fly|Ride"] = 129.94, ["Mega|Ride"] = 483.31, ["Mega|Fly|Ride"] = 470.9}},
    ["rbxassetid://4800189682"] = {name = "Starfish", prices = {["default"] = 2.1, ["Fly"] = 16.07, ["Ride"] = 14.44, ["Fly|Ride"] = 32.81, ["Neon"] = 4.76, ["Neon|Fly"] = 76.84, ["Neon|Ride"] = 17.04, ["Neon|Fly|Ride"] = 66.93, ["Mega"] = 52.49, ["Mega|Ride"] = 77.44, ["Mega|Fly|Ride"] = 164.06}},
    ["rbxassetid://16736753854"] = {name = "Candy Cane Snail", prices = {["default"] = 106.04, ["Fly"] = 137.66, ["Ride"] = 102.78, ["Fly|Ride"] = 426.46, ["Neon"] = 416.75, ["Neon|Fly|Ride"] = 543.33, ["Mega"] = 1429.54, ["Mega|Fly|Ride"] = 1713.51}},
    ["rbxassetid://10393730410"] = {name = "Orca", prices = {["default"] = 2.1, ["Fly"] = 94.5, ["Ride"] = 19.11, ["Fly|Ride"] = 128.6, ["Neon"] = 6.98, ["Neon|Ride"] = 54.66, ["Mega"] = 59.06, ["Mega|Ride"] = 124.79, ["Mega|Fly|Ride"] = 354.38}},
    ["rbxassetid://111642509798043"] = {name = "Toxic Kaijunior", prices = {["default"] = 2.1, ["Fly"] = 72.7, ["Ride"] = 24.9, ["Fly|Ride"] = 110.76, ["Neon"] = 10.49, ["Neon|Ride"] = 42.88, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 76.13, ["Mega|Ride"] = 128.61, ["Mega|Fly|Ride"] = 423.49}},
    ["rbxassetid://14146181621"] = {name = "Tawny Frogmouth", prices = {["default"] = 2.1, ["Ride"] = 18.38, ["Fly|Ride"] = 39.35, ["Neon"] = 17.07, ["Neon|Fly"] = 61.94, ["Neon|Ride"] = 50.37, ["Mega"] = 128.61, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 181.13}},
    ["rbxassetid://9474010501"] = {name = "Ribbon Seal", prices = {["default"] = 2.1, ["Ride"] = 15.73, ["Fly|Ride"] = 43.32, ["Neon"] = 3.56, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 89.25, ["Mega|Fly"] = 410.82, ["Mega|Ride"] = 52.45, ["Mega|Fly|Ride"] = 274.98}},
    ["rbxassetid://6776872152"] = {name = "Red Squirrel", prices = {["default"] = 24.94, ["Fly"] = 42.88, ["Ride"] = 21.78, ["Fly|Ride"] = 39.88, ["Neon"] = 98.37, ["Neon|Ride"] = 70.73, ["Neon|Fly|Ride"] = 118.13, ["Mega|Ride"] = 408.3, ["Mega|Fly|Ride"] = 405.17}},
    ["rbxassetid://84140820920420"] = {name = "Siamese Cat", prices = {["default"] = 1050, ["Ride"] = 1093.3, ["Fly|Ride"] = 1076.25, ["Neon"] = 2824.5, ["Neon|Ride"] = 2493.75, ["Neon|Fly|Ride"] = 2625, ["Mega"] = 10704.84, ["Mega|Ride"] = 7483.49, ["Mega|Fly|Ride"] = 5775}},
    ["rbxassetid://3181727773"] = {name = "Bunny", prices = {["default"] = 2.1, ["Fly"] = 15.72, ["Ride"] = 15.1, ["Fly|Ride"] = 45.4, ["Neon"] = 3.94, ["Neon|Fly"] = 36.16, ["Neon|Ride"] = 19.65, ["Neon|Fly|Ride"] = 36.74, ["Mega"] = 41.96, ["Mega|Fly"] = 153.7, ["Mega|Ride"] = 90.62, ["Mega|Fly|Ride"] = 156.19}},
    ["rbxassetid://17120012859"] = {name = "Praying Mantis", prices = {["default"] = 5.25, ["Fly"] = 143.6, ["Ride"] = 39.38, ["Neon"] = 41.3, ["Neon|Fly|Ride"] = 342.89, ["Mega"] = 400.79, ["Mega|Ride"] = 357, ["Mega|Fly|Ride"] = 543.33}},
    ["rbxassetid://4440866528"] = {name = "Turkey", prices = {["default"] = 57.75, ["Fly"] = 95.29, ["Ride"] = 74.6, ["Fly|Ride"] = 104.99, ["Neon"] = 367.5, ["Neon|Ride"] = 353.07, ["Neon|Fly|Ride"] = 485.63, ["Mega"] = 2906.17, ["Mega|Fly|Ride"] = 1404.88}},
    ["rbxassetid://9287841987"] = {name = "Black Springer Spaniel", prices = {["default"] = 48.55, ["Fly"] = 99.47, ["Ride"] = 81.43, ["Fly|Ride"] = 198.72, ["Neon"] = 143.59, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 428.66, ["Mega"] = 2001.78, ["Mega|Ride"] = 961.24}},
    ["rbxassetid://87613898139280"] = {name = "Ranger Beaver", prices = {["default"] = 11.82, ["Ride"] = 153.67, ["Fly|Ride"] = 71.8, ["Neon"] = 67.51, ["Neon|Ride"] = 71.8, ["Neon|Fly|Ride"] = 143.59, ["Mega"] = 286.14, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 367.45}},
    ["rbxassetid://88389663444803"] = {name = "Mirai Moth", prices = {["default"] = 40.16, ["Ride"] = 646.79, ["Neon"] = 94.31, ["Neon|Ride"] = 141.83, ["Mega"] = 210, ["Mega|Ride"] = 338.63, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://128469688002747"] = {name = "Moonlight Moth", prices = {["default"] = 72.19, ["Ride"] = 543.25, ["Neon"] = 262.5, ["Neon|Ride"] = 223.13, ["Neon|Fly|Ride"] = 716.62, ["Mega"] = 1050, ["Mega|Ride"] = 757.32, ["Mega|Fly|Ride"] = 643.13}},
    ["rbxassetid://13936753561"] = {name = "Dylan", prices = {["default"] = 6.56}},
    ["rbxassetid://10606175827"] = {name = "Koi Carp", prices = {["default"] = 5.07, ["Ride"] = 19.69, ["Neon"] = 31.6, ["Neon|Ride"] = 85.73, ["Neon|Fly|Ride"] = 276.46, ["Mega"] = 193.89, ["Mega|Ride"] = 190.32, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://84529929751558"] = {name = "Old King Coal", prices = {["default"] = 2.1, ["Ride"] = 25.73, ["Neon"] = 19.69, ["Mega"] = 153.7}},
    ["rbxassetid://11706110842"] = {name = "Snowball Pet", prices = {["default"] = 31.5, ["Fly"] = 70.91, ["Ride"] = 38.07, ["Fly|Ride"] = 65.62, ["Neon"] = 139.36, ["Neon|Ride"] = 138.73, ["Neon|Fly|Ride"] = 249.54, ["Mega|Ride"] = 522.38, ["Mega|Fly|Ride"] = 576.45}},
    ["rbxassetid://6404812664"] = {name = "Ladybug", prices = {["default"] = 3.19, ["Fly"] = 16.95, ["Ride"] = 14.97, ["Fly|Ride"] = 40.66, ["Neon"] = 13.13, ["Neon|Fly"] = 34.13, ["Neon|Ride"] = 30.86, ["Neon|Fly|Ride"] = 81.17, ["Mega"] = 360.15, ["Mega|Ride"] = 157.12, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://95046891836017"] = {name = "Clover Cow", prices = {["default"] = 3.87, ["Ride"] = 23.3, ["Fly|Ride"] = 61.14, ["Neon"] = 20.98, ["Neon|Fly"] = 128.6, ["Neon|Ride"] = 48.55, ["Neon|Fly|Ride"] = 141.86, ["Mega"] = 111.45, ["Mega|Ride"] = 140.69, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://123759251940984"] = {name = "Oakee Knight", prices = {["default"] = 2.1, ["Neon"] = 3.94, ["Neon|Ride"] = 57.87, ["Mega"] = 32.81}},
    ["rbxassetid://9287842106"] = {name = "Brown Springer Spaniel", prices = {["default"] = 54.28, ["Ride"] = 82.79, ["Fly|Ride"] = 137.17, ["Neon"] = 150.94, ["Neon|Ride"] = 87.94, ["Neon|Fly|Ride"] = 275.63, ["Mega|Ride"] = 1071.61, ["Mega|Fly|Ride"] = 710.82}},
    ["rbxassetid://83890934284839"] = {name = "Zeopod", prices = {["default"] = 2.1, ["Fly"] = 118.58, ["Ride"] = 15.74, ["Fly|Ride"] = 84.39, ["Neon"] = 12.5, ["Neon|Ride"] = 57.87, ["Mega"] = 72.19, ["Mega|Fly|Ride"] = 612.44}},
    ["rbxassetid://107096792267421"] = {name = "General Sheepdog", prices = {["default"] = 8.49, ["Ride"] = 101.75, ["Neon"] = 43.32, ["Neon|Ride"] = 132.57, ["Neon|Fly|Ride"] = 320.38, ["Mega"] = 267.23, ["Mega|Ride"] = 426.44, ["Mega|Fly|Ride"] = 374.07}},
    ["rbxassetid://5721844511"] = {name = "Woolly Mammoth", prices = {["default"] = 2.1, ["Ride"] = 14.16, ["Fly|Ride"] = 56.47, ["Neon"] = 16.09, ["Neon|Fly"] = 27.88, ["Neon|Ride"] = 31.1, ["Neon|Fly|Ride"] = 70.76, ["Mega"] = 85.74, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 190.76}},
    ["rbxassetid://8143039445"] = {name = "Summer Walrus", prices = {["default"] = 4.2, ["Fly"] = 43.6, ["Fly|Ride"] = 36.75, ["Neon"] = 57.75, ["Neon|Ride"] = 428.61, ["Neon|Fly|Ride"] = 229.39, ["Mega"] = 157.5, ["Mega|Ride"] = 229.39, ["Mega|Fly|Ride"] = 357.94}},
    ["rbxassetid://136696735147963"] = {name = "Chilling Spider", prices = {["default"] = 2.1, ["Ride"] = 42, ["Neon"] = 19.3, ["Neon|Ride"] = 107.17, ["Neon|Fly|Ride"] = 451.5, ["Mega"] = 128.91, ["Mega|Ride"] = 122.73}},
    ["rbxassetid://133768672320906"] = {name = "Catte", prices = {["default"] = 29.08, ["Ride"] = 55.74, ["Fly|Ride"] = 118.13, ["Neon"] = 162.3, ["Neon|Ride"] = 367.35, ["Mega"] = 537.42, ["Mega|Ride"] = 750.06, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://12139319231"] = {name = "Feesh", prices = {["default"] = 19.65, ["Fly"] = 76.13, ["Ride"] = 91.88, ["Neon"] = 105.25, ["Neon|Ride"] = 143.59, ["Mega"] = 357.94, ["Mega|Ride"] = 472.5, ["Mega|Fly|Ride"] = 581.47}},
    ["rbxassetid://13685039170"] = {name = "Lobster", prices = {["default"] = 8.04, ["Neon"] = 122.06, ["Mega"] = 408.19, ["Mega|Ride"] = 1529.94, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://87668315398037"] = {name = "Mecha R4BBIT", prices = {["default"] = 20.98, ["Ride"] = 106.1, ["Fly|Ride"] = 130.75, ["Neon"] = 91.88, ["Neon|Ride"] = 857.2, ["Mega"] = 612.44, ["Mega|Ride"] = 748.13, ["Mega|Fly|Ride"] = 724.5}},
    ["rbxassetid://120262676323297"] = {name = "Kelp Hunter", prices = {["default"] = 2.1, ["Ride"] = 127.42, ["Neon"] = 24.66, ["Neon|Fly|Ride"] = 91.76, ["Mega"] = 459.38, ["Mega|Fly|Ride"] = 572.25}},
    ["rbxassetid://12403864254"] = {name = "Gorilla", prices = {["default"] = 2.1, ["Fly"] = 43.32, ["Ride"] = 16.96, ["Fly|Ride"] = 42.35, ["Neon"] = 3.94, ["Neon|Ride"] = 23.57, ["Neon|Fly|Ride"] = 108.96, ["Mega"] = 72.89, ["Mega|Ride"] = 72.89, ["Mega|Fly|Ride"] = 311.73}},
    ["rbxassetid://124908510040897"] = {name = "Mistletroll", prices = {["default"] = 2.1, ["Fly"] = 46.2, ["Ride"] = 27.57, ["Fly|Ride"] = 65.54, ["Neon"] = 6.54, ["Neon|Ride"] = 26.24, ["Neon|Fly|Ride"] = 306.22, ["Mega"] = 91.87, ["Mega|Ride"] = 106.13, ["Mega|Fly|Ride"] = 202.12}},
    ["rbxassetid://11189235896"] = {name = "Persian Cat", prices = {["default"] = 2.1, ["Fly"] = 19.29, ["Ride"] = 21.45, ["Fly|Ride"] = 42.87, ["Neon"] = 3.94, ["Neon|Ride"] = 24.99, ["Neon|Fly|Ride"] = 105, ["Mega"] = 37.57, ["Mega|Ride"] = 76.79, ["Mega|Fly|Ride"] = 136.44}},
    ["rbxassetid://14457148635"] = {name = "Magma Snail", prices = {["default"] = 2.1, ["Ride"] = 27.96, ["Fly|Ride"] = 65.63, ["Neon"] = 13.13, ["Neon|Ride"] = 43.31, ["Neon|Fly|Ride"] = 266.84, ["Mega"] = 242.82, ["Mega|Ride"] = 150.94, ["Mega|Fly|Ride"] = 295.51}},
    ["rbxassetid://11694853423"] = {name = "Shetland Pony White", prices = {["default"] = 2.63, ["Ride"] = 22.24, ["Fly|Ride"] = 105, ["Neon"] = 47.16, ["Neon|Fly"] = 79.31, ["Neon|Ride"] = 117.73, ["Neon|Fly|Ride"] = 143.59, ["Mega"] = 458.76, ["Mega|Ride"] = 282.24, ["Mega|Fly|Ride"] = 944.1}},
    ["rbxassetid://4621220568"] = {name = "Rat", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Fly|Ride"] = 99.72, ["Neon"] = 24.66, ["Neon|Ride"] = 44.91, ["Neon|Fly|Ride"] = 85.32, ["Mega|Fly"] = 328.99, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 289.68}},
    ["rbxassetid://8938702150"] = {name = "Pine Marten", prices = {["default"] = 2.1, ["Fly"] = 33.71, ["Ride"] = 19.65, ["Fly|Ride"] = 60.36, ["Neon"] = 7.86, ["Neon|Ride"] = 30.71, ["Neon|Fly|Ride"] = 160.57, ["Mega"] = 166.69, ["Mega|Ride"] = 195.04, ["Mega|Fly|Ride"] = 419.77}},
    ["rbxassetid://120359009390464"] = {name = "Turtle Doves", prices = {["default"] = 4.72, ["Ride"] = 55.83, ["Neon"] = 15.75, ["Neon|Fly"] = 143.59, ["Neon|Ride"] = 71.8, ["Mega"] = 118.14, ["Mega|Fly"] = 336.51, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://71032455578324"] = {name = "Chihuahua", prices = {["default"] = 5.25, ["Ride"] = 81.85, ["Fly|Ride"] = 525, ["Neon"] = 56.44, ["Neon|Ride"] = 136.5, ["Neon|Fly|Ride"] = 369.48, ["Mega"] = 249.38, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 547.1}},
    ["rbxassetid://11505487641"] = {name = "Ram", prices = {["default"] = 48.29, ["Fly"] = 107.18, ["Ride"] = 102.79, ["Fly|Ride"] = 131.25, ["Neon"] = 216.57, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 1529.94, ["Mega|Ride"] = 905.63, ["Mega|Fly|Ride"] = 878.06}},
    ["rbxassetid://117821626163847"] = {name = "Chanekeh", prices = {["default"] = 2.1, ["Ride"] = 32.8, ["Fly|Ride"] = 107.17, ["Neon"] = 2.1, ["Neon|Ride"] = 30.98, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 23.07, ["Mega|Fly"] = 81.45, ["Mega|Ride"] = 45.4, ["Mega|Fly|Ride"] = 302.54}},
    ["rbxassetid://14266737982"] = {name = "Cassowary", prices = {["default"] = 17.07, ["Mega"] = 640.5, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://13693650831"] = {name = "Leopard Shark", prices = {["default"] = 49.8, ["Ride"] = 90.02, ["Fly|Ride"] = 169.57, ["Neon"] = 253.32, ["Neon|Fly"] = 1479.19, ["Neon|Ride"] = 100.74, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 1202.35, ["Mega|Ride"] = 910.72, ["Mega|Fly|Ride"] = 1099.49}},
    ["rbxassetid://100909868233186"] = {name = "Kappakid", prices = {["default"] = 3.66, ["Fly"] = 190.32, ["Ride"] = 27.44, ["Fly|Ride"] = 143.59, ["Neon"] = 52.5, ["Neon|Ride"] = 114.7, ["Neon|Fly|Ride"] = 321.46, ["Mega"] = 176.64, ["Mega|Ride"] = 131.24, ["Mega|Fly|Ride"] = 272.21}},
    ["rbxassetid://127061844219486"] = {name = "Patchy Bear", prices = {["default"] = 2.1, ["Fly"] = 17.21, ["Ride"] = 16.42, ["Neon"] = 3.65, ["Neon|Ride"] = 24.34, ["Neon|Fly|Ride"] = 143.6, ["Mega"] = 20.97, ["Mega|Ride"] = 57.28, ["Mega|Fly|Ride"] = 136.5}},
    ["rbxassetid://6998402749"] = {name = "Merhorse", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 19.3, ["Fly|Ride"] = 42, ["Neon"] = 8.99, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 87.94, ["Mega"] = 186.47, ["Mega|Fly"] = 190.76, ["Mega|Ride"] = 143.6, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://3181727196"] = {name = "Beaver", prices = {["default"] = 2.1, ["Fly"] = 17.21, ["Ride"] = 15.27, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 91.75, ["Neon|Ride"] = 19.3, ["Neon|Fly|Ride"] = 61.61, ["Mega"] = 22.73, ["Mega|Ride"] = 31.5, ["Mega|Fly|Ride"] = 131.4}},
    ["rbxassetid://10377935981"] = {name = "Badger", prices = {["default"] = 2.1, ["Fly"] = 64.32, ["Ride"] = 20.65, ["Fly|Ride"] = 91.32, ["Neon"] = 2.88, ["Neon|Ride"] = 19.11, ["Neon|Fly|Ride"] = 127.05, ["Mega"] = 36.01, ["Mega|Fly"] = 114.68, ["Mega|Ride"] = 52.45, ["Mega|Fly|Ride"] = 135.07}},
    ["rbxassetid://118143096743818"] = {name = "Granny Wolf", prices = {["default"] = 2.1, ["Ride"] = 41.51, ["Fly|Ride"] = 65.63, ["Neon"] = 2.1, ["Neon|Ride"] = 139.28, ["Mega"] = 15.74, ["Mega|Fly|Ride"] = 169.99}},
    ["rbxassetid://18819382634"] = {name = "Singularity Beetle", prices = {["default"] = 6.24, ["Ride"] = 157.5, ["Neon"] = 26.25, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 642.91, ["Mega"] = 153.57, ["Mega|Fly|Ride"] = 785.54}},
    ["rbxassetid://13664716167"] = {name = "Ostrich", prices = {["default"] = 8.58, ["Fly"] = 39.38, ["Ride"] = 27.88, ["Fly|Ride"] = 214.32, ["Neon"] = 76.13, ["Neon|Ride"] = 91.76, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 346.5, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 728.44}},
    ["rbxassetid://3710822879"] = {name = "Penguin", prices = {["default"] = 3.91, ["Fly"] = 18.41, ["Ride"] = 17.2, ["Fly|Ride"] = 48.6, ["Neon"] = 42, ["Neon|Ride"] = 51.44, ["Neon|Fly|Ride"] = 106.3, ["Mega"] = 539.03, ["Mega|Ride"] = 458.76, ["Mega|Fly|Ride"] = 326.05}},
    ["rbxassetid://12778628745"] = {name = "Chef Gorilla", prices = {["default"] = 88.97, ["Ride"] = 141.72, ["Fly|Ride"] = 286.13, ["Neon"] = 456.75, ["Neon|Ride"] = 508.97, ["Mega"] = 1909.69, ["Mega|Ride"] = 2036.07, ["Mega|Fly|Ride"] = 1727.44}},
    ["rbxassetid://138841259551372"] = {name = "Vermilion Butterfly", prices = {["Ride"] = 131.25, ["Fly|Ride"] = 150.25, ["Neon"] = 393.75, ["Mega"] = 456.1, ["Mega|Fly"] = 657.98, ["Mega|Ride"] = 561.75}},
    ["rbxassetid://3181727125"] = {name = "Snow Puma", prices = {["default"] = 2.1, ["Fly"] = 16.72, ["Ride"] = 12.64, ["Fly|Ride"] = 57.87, ["Neon"] = 2.6, ["Neon|Fly"] = 20.98, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 53.82, ["Mega"] = 23.59, ["Mega|Ride"] = 94.5, ["Mega|Fly|Ride"] = 515.17}},
    ["rbxassetid://3181728160"] = {name = "Shiba Inu", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 14.16, ["Fly|Ride"] = 34.13, ["Neon"] = 2.6, ["Neon|Fly"] = 24.66, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 44.63, ["Mega"] = 49.31, ["Mega|Fly"] = 143.6, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://3261465893"] = {name = "Blue Dog", prices = {["default"] = 408.19, ["Fly"] = 615.13, ["Ride"] = 483, ["Fly|Ride"] = 607.53, ["Neon|Ride"] = 1804.78, ["Neon|Fly|Ride"] = 1909.38, ["Mega|Fly|Ride"] = 7001.89}},
    ["rbxassetid://15504846154"] = {name = "Eggnog Hare", prices = {["default"] = 5.24, ["Ride"] = 77.44, ["Fly|Ride"] = 262.5, ["Neon"] = 30.16, ["Neon|Ride"] = 105, ["Mega"] = 275.26, ["Mega|Ride"] = 381.36, ["Mega|Fly|Ride"] = 1285.94}},
    ["rbxassetid://4708551244"] = {name = "Dingo", prices = {["default"] = 2.1, ["Ride"] = 15.72, ["Fly|Ride"] = 28.88, ["Neon"] = 3.41, ["Neon|Fly"] = 42.88, ["Neon|Ride"] = 17.05, ["Neon|Fly|Ride"] = 37.07, ["Mega"] = 49.92, ["Mega|Fly"] = 100.75, ["Mega|Ride"] = 74.82, ["Mega|Fly|Ride"] = 99.31}},
    ["rbxassetid://140434791311540"] = {name = "French Bulldog", prices = {["default"] = 68.19, ["Ride"] = 104.98, ["Fly|Ride"] = 238.88, ["Neon"] = 261.19, ["Neon|Ride"] = 330.68, ["Neon|Fly|Ride"] = 841.81, ["Mega"] = 824.35, ["Mega|Ride"] = 840, ["Mega|Fly|Ride"] = 1033.44}},
    ["rbxassetid://5067924710"] = {name = "Monkey", prices = {["default"] = 2.1, ["Fly"] = 23.63, ["Ride"] = 15.75, ["Fly|Ride"] = 52.5, ["Neon"] = 5.8, ["Neon|Fly"] = 70.86, ["Neon|Ride"] = 26.13, ["Neon|Fly|Ride"] = 84.67, ["Mega"] = 102.64, ["Mega|Ride"] = 126, ["Mega|Fly|Ride"] = 195.57}},
    ["rbxassetid://73677246948616"] = {name = "Black Tiger", prices = {["default"] = 2.1, ["Ride"] = 21.8, ["Fly|Ride"] = 153.57, ["Neon"] = 2.1, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 154.75, ["Mega"] = 15.73, ["Mega|Fly"] = 85.32, ["Mega|Ride"] = 53.76, ["Mega|Fly|Ride"] = 144.22}},
    ["rbxassetid://17662893972"] = {name = "Pretty Pony", prices = {["default"] = 50.6, ["Fly"] = 572.25, ["Ride"] = 74.82, ["Fly|Ride"] = 286.1, ["Neon"] = 153.5, ["Neon|Ride"] = 260.34, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 784.43, ["Mega|Ride"] = 627.38, ["Mega|Fly|Ride"] = 643.1}},
    ["rbxassetid://16722908853"] = {name = "Dotted Eggy", prices = {["default"] = 2.1, ["Ride"] = 49.31, ["Neon"] = 3.92, ["Neon|Ride"] = 55.74, ["Neon|Fly|Ride"] = 128.6, ["Mega"] = 48.38, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 118.13}},
    ["rbxassetid://3409443896"] = {name = "Wild Boar", prices = {["default"] = 44.16, ["Fly"] = 107.18, ["Ride"] = 57.87, ["Fly|Ride"] = 140.58, ["Neon"] = 228.38, ["Neon|Ride"] = 210}},
    ["rbxassetid://12432807176"] = {name = "Possum", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Neon"] = 29.3, ["Neon|Ride"] = 143.59, ["Mega"] = 192.11, ["Mega|Ride"] = 257.19, ["Mega|Fly|Ride"] = 367.57}},
    ["rbxassetid://94550121082603"] = {name = "Lionfish", prices = {["default"] = 2.63, ["Fly"] = 71.8, ["Ride"] = 19.67, ["Neon"] = 15.75, ["Neon|Ride"] = 121.96, ["Neon|Fly|Ride"] = 406.88, ["Mega"] = 98.44, ["Mega|Ride"] = 210, ["Mega|Fly|Ride"] = 569.41}},
    ["rbxassetid://15096097714"] = {name = "Evil Rock", prices = {["default"] = 25.68, ["Ride"] = 85.73, ["Fly|Ride"] = 321.46, ["Mega|Ride"] = 2521.32}},
    ["rbxassetid://117664495619345"] = {name = "Fire Foal", prices = {["default"] = 2.1, ["Fly"] = 100.25, ["Ride"] = 26.39, ["Fly|Ride"] = 141.86, ["Neon"] = 3.87, ["Neon|Ride"] = 30.7, ["Neon|Fly|Ride"] = 97.13, ["Mega"] = 32.82, ["Mega|Ride"] = 70.88, ["Mega|Fly|Ride"] = 213.27}},
    ["rbxassetid://8938701683"] = {name = "Red Cardinal", prices = {["default"] = 2.1, ["Fly"] = 19.29, ["Ride"] = 21.45, ["Fly|Ride"] = 76.44, ["Neon"] = 11.82, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 428.61, ["Mega"] = 302.79, ["Mega|Fly|Ride"] = 419.01}},
    ["rbxassetid://12489700965"] = {name = "Tarsier", prices = {["default"] = 6.28, ["Fly"] = 33.24, ["Ride"] = 27.99, ["Fly|Ride"] = 122.72, ["Neon"] = 41.31, ["Neon|Ride"] = 65.62, ["Neon|Fly|Ride"] = 286.1, ["Mega"] = 280.02, ["Mega|Ride"] = 371.86, ["Mega|Fly|Ride"] = 427.59}},
    ["rbxassetid://11765322595"] = {name = "Gingerbread Reindeer", prices = {["default"] = 6.55, ["Fly"] = 57.11, ["Ride"] = 20.36, ["Fly|Ride"] = 61.45, ["Neon"] = 35.53, ["Neon|Fly"] = 86.63, ["Neon|Ride"] = 42.77, ["Neon|Fly|Ride"] = 85.31, ["Mega"] = 273.88, ["Mega|Ride"] = 300.06, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://16382424275"] = {name = "Nautilus", prices = {["default"] = 32.82, ["Fly"] = 45.94, ["Ride"] = 35.43, ["Fly|Ride"] = 45.92, ["Neon"] = 71.91, ["Neon|Ride"] = 76.85, ["Neon|Fly|Ride"] = 73.5, ["Mega"] = 572.25, ["Mega|Ride"] = 357.94, ["Mega|Fly|Ride"] = 362.36}},
    ["rbxassetid://93997399823425"] = {name = "Chocolate Dutch Guinea Pig", prices = {["default"] = 49.87, ["Ride"] = 116.22, ["Fly|Ride"] = 261.37, ["Neon"] = 241.5, ["Neon|Ride"] = 273, ["Neon|Fly|Ride"] = 492.9, ["Mega"] = 1215.21, ["Mega|Ride"] = 1000.22, ["Mega|Fly|Ride"] = 1131.57}},
    ["rbxassetid://75866760046580"] = {name = "Skelebat", prices = {["default"] = 3.94, ["Ride"] = 28.94, ["Fly|Ride"] = 72.19, ["Neon"] = 10.71, ["Neon|Ride"] = 61.82, ["Neon|Fly|Ride"] = 305.49, ["Mega"] = 77.32, ["Mega|Ride"] = 153.7, ["Mega|Fly|Ride"] = 280.22}},
    ["rbxassetid://111661922676557"] = {name = "Momma Moose", prices = {["default"] = 3.93, ["Ride"] = 41.3, ["Fly|Ride"] = 65.62, ["Neon"] = 17.05, ["Neon|Ride"] = 61.94, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 122.21, ["Mega|Fly"] = 286.14, ["Mega|Ride"] = 207.9, ["Mega|Fly|Ride"] = 370.8}},
    ["rbxassetid://17059860310"] = {name = "Elasmosaurus", prices = {["default"] = 11.81, ["Fly"] = 71.34, ["Ride"] = 40.68, ["Fly|Ride"] = 1429.36, ["Neon"] = 52.49, ["Neon|Fly|Ride"] = 633.66, ["Mega|Ride"] = 572.25, ["Mega|Fly|Ride"] = 458.67}},
    ["rbxassetid://10306934599"] = {name = "Camel", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 13.97, ["Fly|Ride"] = 100.74, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 12.64, ["Neon|Fly|Ride"] = 41.21, ["Mega"] = 10.13, ["Mega|Fly"] = 65.63, ["Mega|Ride"] = 43.29, ["Mega|Fly|Ride"] = 100.73}},
    ["rbxassetid://13104107016"] = {name = "Puffer Fish", prices = {["default"] = 78.75, ["Ride"] = 137.63, ["Fly|Ride"] = 265.75, ["Neon"] = 228.73, ["Neon|Fly"] = 2429.05, ["Neon|Ride"] = 306.22, ["Neon|Fly|Ride"] = 486.46, ["Mega"] = 2293.74, ["Mega|Ride"] = 966.53, ["Mega|Fly|Ride"] = 872.82}},
    ["rbxassetid://17183022910"] = {name = "Mole", prices = {["default"] = 2.1, ["Fly|Ride"] = 108.94, ["Neon"] = 3.94, ["Neon|Ride"] = 51.44, ["Mega"] = 45.89, ["Mega|Ride"] = 141.47, ["Mega|Fly|Ride"] = 443.85}},
    ["rbxassetid://5721844051"] = {name = "Stegosaurus", prices = {["default"] = 2.1, ["Ride"] = 17.05, ["Fly|Ride"] = 132.29, ["Neon"] = 14.27, ["Neon|Ride"] = 36.75, ["Neon|Fly|Ride"] = 123.59, ["Mega"] = 157.5, ["Mega|Ride"] = 418.51, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://114921997566126"] = {name = "S'mores Raccoon", prices = {["default"] = 65.63, ["Ride"] = 145.88, ["Fly|Ride"] = 186.44, ["Neon"] = 246.57, ["Neon|Ride"] = 262.5, ["Mega"] = 1176.63, ["Mega|Ride"] = 1285.94, ["Mega|Fly|Ride"] = 1207.5}},
    ["rbxassetid://93038040448121"] = {name = "Nurse Shark", prices = {["default"] = 2.1, ["Ride"] = 71.8, ["Neon"] = 5.98, ["Neon|Ride"] = 54.39, ["Mega"] = 45.92, ["Mega|Ride"] = 128.61, ["Mega|Fly|Ride"] = 312.38}},
    ["rbxassetid://13936750528"] = {name = "River", prices = {["default"] = 10.5}},
    ["rbxassetid://103142927308458"] = {name = "Black-Footed Ferret", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 65.63, ["Fly|Ride"] = 272.32, ["Neon"] = 5.46, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 306.22, ["Mega"] = 52.5, ["Mega|Fly"] = 124.32, ["Mega|Ride"] = 99.74, ["Mega|Fly|Ride"] = 257.23}},
    ["rbxassetid://3199974219"] = {name = "Pet Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13803784751"] = {name = "Happy Clam", prices = {["default"] = 136.04, ["Ride"] = 143.59, ["Fly|Ride"] = 286.1, ["Neon"] = 523.69, ["Neon|Ride"] = 495.04, ["Neon|Fly|Ride"] = 723.19, ["Mega"] = 2383.26, ["Mega|Ride"] = 2447.42, ["Mega|Fly|Ride"] = 2160.5}},
    ["rbxassetid://13665210525"] = {name = "Warthog", prices = {["default"] = 3.68, ["Ride"] = 57.88, ["Neon"] = 28.94, ["Neon|Ride"] = 120.73, ["Mega"] = 131.25, ["Mega|Ride"] = 365.54, ["Mega|Fly|Ride"] = 383.07}},
    ["rbxassetid://18515939072"] = {name = "Black Marlin", prices = {["default"] = 2.1, ["Fly"] = 71.8, ["Ride"] = 19.69, ["Neon"] = 5.24, ["Neon|Ride"] = 27.86, ["Neon|Fly|Ride"] = 286.1, ["Mega"] = 45.42, ["Mega|Ride"] = 99.8, ["Mega|Fly|Ride"] = 186.47}},
    ["rbxassetid://16075008092"] = {name = "Fanghorn Tortoise", prices = {["default"] = 3.89, ["Ride"] = 24.44, ["Neon"] = 52.5, ["Neon|Ride"] = 96.46, ["Mega"] = 357.94, ["Mega|Ride"] = 685.84, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://8566684181"] = {name = "Giant Black Scarab", prices = {["default"] = 7.88, ["Fly"] = 105.04, ["Ride"] = 16.07, ["Neon"] = 93.22, ["Neon|Ride"] = 100.74, ["Neon|Fly|Ride"] = 127.03, ["Mega"] = 388.5, ["Mega|Ride"] = 400.79, ["Mega|Fly|Ride"] = 447.95}},
    ["rbxassetid://118691035196137"] = {name = "Shiver Wolf", prices = {["default"] = 21, ["Ride"] = 59.07, ["Fly|Ride"] = 286.1, ["Neon"] = 114.19, ["Neon|Ride"] = 169.32, ["Neon|Fly|Ride"] = 283.5, ["Mega"] = 336, ["Mega|Ride"] = 435.54, ["Mega|Fly|Ride"] = 676.14}},
    ["rbxassetid://3743735223"] = {name = "Brown Bear", prices = {["default"] = 122.07, ["Fly"] = 341.25, ["Ride"] = 196.87, ["Fly|Ride"] = 259.62, ["Neon"] = 567.67, ["Neon|Ride"] = 642.91, ["Neon|Fly|Ride"] = 597.83, ["Mega|Fly|Ride"] = 1968.75}},
    ["rbxassetid://3934251801"] = {name = "Sloth", prices = {["default"] = 4.82, ["Fly"] = 15.75, ["Ride"] = 16.05, ["Fly|Ride"] = 33.43, ["Neon"] = 27.34, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 34.58, ["Neon|Fly|Ride"] = 77.97, ["Mega"] = 714.78, ["Mega|Ride"] = 407.23, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://12139338880"] = {name = "Frogspawn", prices = {["default"] = 2.63, ["Ride"] = 23.61, ["Fly|Ride"] = 141.74, ["Neon"] = 16.94, ["Neon|Ride"] = 57.86, ["Neon|Fly|Ride"] = 214.32, ["Mega"] = 255.32, ["Mega|Ride"] = 143.6, ["Mega|Fly|Ride"] = 286.14}},
    ["rbxassetid://8070926551"] = {name = "Snow Leopard", prices = {["default"] = 6.57, ["Fly"] = 229.43, ["Ride"] = 23.61, ["Neon"] = 78.75, ["Neon|Ride"] = 231, ["Mega"] = 340.79, ["Mega|Ride"] = 400.79, ["Mega|Fly|Ride"] = 642.98}},
    ["rbxassetid://76712147705770"] = {name = "Tuxedo Cat", prices = {["default"] = 42, ["Fly"] = 85.74, ["Ride"] = 60.38, ["Fly|Ride"] = 85.73, ["Neon"] = 203.43, ["Neon|Fly"] = 428.61, ["Neon|Ride"] = 234.89, ["Neon|Fly|Ride"] = 242.18, ["Mega"] = 928.03, ["Mega|Ride"] = 861.79, ["Mega|Fly|Ride"] = 1112.34}},
    ["rbxassetid://15685468962"] = {name = "Tasmanian Devil", prices = {["default"] = 15.73, ["Neon"] = 138.76, ["Neon|Ride"] = 572.18, ["Mega"] = 840.15, ["Mega|Ride"] = 526.18, ["Mega|Fly|Ride"] = 612.29}},
    ["rbxassetid://123288277753363"] = {name = "Tri-horned Treehopper", prices = {["default"] = 280.88, ["Ride"] = 314.99, ["Fly|Ride"] = 459.38, ["Neon"] = 1181.25, ["Neon|Fly|Ride"] = 1359.75, ["Mega"] = 5429.84, ["Mega|Fly|Ride"] = 5375.78}},
    ["rbxassetid://6060987821"] = {name = "Yeti", prices = {["default"] = 26.24, ["Fly"] = 143.6, ["Ride"] = 32.8, ["Fly|Ride"] = 61.69, ["Neon"] = 143.59, ["Neon|Ride"] = 105.89, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 612.44, ["Mega|Ride"] = 604.42, ["Mega|Fly|Ride"] = 682.5}},
    ["rbxassetid://9549841158"] = {name = "Zebra", prices = {["default"] = 2.1, ["Fly"] = 16.09, ["Ride"] = 15.9, ["Fly|Ride"] = 35.11, ["Neon"] = 2.1, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 16.02, ["Neon|Fly|Ride"] = 49.88, ["Mega"] = 14.2, ["Mega|Ride"] = 44.17, ["Mega|Fly|Ride"] = 98.43}},
    ["rbxassetid://13883282884"] = {name = "Hermit Crab", prices = {["default"] = 6.04, ["Ride"] = 39.38, ["Neon"] = 17.15, ["Neon|Ride"] = 69.96, ["Neon|Fly|Ride"] = 228.24, ["Mega"] = 236.83, ["Mega|Ride"] = 328.99, ["Mega|Fly|Ride"] = 366.85}},
    ["rbxassetid://92626539723202"] = {name = "Sea Angel", prices = {["default"] = 3.94, ["Ride"] = 36.75, ["Fly|Ride"] = 116.82, ["Neon"] = 13.48, ["Neon|Ride"] = 68.25, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 91.88, ["Mega|Fly"] = 572.25, ["Mega|Ride"] = 128.61, ["Mega|Fly|Ride"] = 401.86}},
    ["rbxassetid://15848329383"] = {name = "Jellyfish", prices = {["default"] = 500.07, ["Ride"] = 572.17, ["Fly|Ride"] = 684.69, ["Neon|Ride"] = 1969.4, ["Neon|Fly|Ride"] = 1837.5, ["Mega|Fly|Ride"] = 4793.25}},
    ["rbxassetid://5721843846"] = {name = "Sabertooth", prices = {["default"] = 2.1, ["Fly"] = 70.88, ["Ride"] = 15.73, ["Fly|Ride"] = 63.24, ["Neon"] = 15.58, ["Neon|Ride"] = 34.1, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 242.2, ["Mega|Fly|Ride"] = 316.15}},
    ["rbxassetid://9475753090"] = {name = "Albatross", prices = {["default"] = 3.92, ["Fly"] = 21.45, ["Ride"] = 21, ["Fly|Ride"] = 56.44, ["Neon"] = 42.37, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 114.7, ["Mega"] = 286.14, ["Mega|Fly"] = 291.38, ["Mega|Ride"] = 306.23, ["Mega|Fly|Ride"] = 752.28}},
    ["rbxassetid://96894173636082"] = {name = "Clementine Owl", prices = {["default"] = 5.45, ["Fly"] = 28.95, ["Ride"] = 30.19, ["Fly|Ride"] = 68.31, ["Neon"] = 13.12, ["Neon|Fly"] = 78.73, ["Neon|Ride"] = 34.3, ["Neon|Fly|Ride"] = 105, ["Mega"] = 100.75, ["Mega|Ride"] = 125.98, ["Mega|Fly|Ride"] = 300.06}},
    ["rbxassetid://10318105683"] = {name = "Orange Butterfly", prices = {["default"] = 39.38, ["Fly"] = 90.63, ["Ride"] = 59.07, ["Fly|Ride"] = 84.67, ["Neon"] = 211.74, ["Neon|Fly|Ride"] = 328.99, ["Mega|Ride"] = 845.25, ["Mega|Fly|Ride"] = 505.82}},
    ["rbxassetid://15937689999"] = {name = "Rattlesnake", prices = {["default"] = 2.1, ["Ride"] = 27.57, ["Fly|Ride"] = 57.75, ["Neon"] = 7.87, ["Neon|Ride"] = 57.87, ["Neon|Fly|Ride"] = 210, ["Mega"] = 85.72, ["Mega|Ride"] = 141.47, ["Mega|Fly|Ride"] = 306.23}},
    ["rbxassetid://10971808447"] = {name = "Evil Basilisk", prices = {["default"] = 3.29, ["Fly"] = 52.49, ["Ride"] = 20.66, ["Fly|Ride"] = 61.94, ["Neon"] = 128.6, ["Neon|Ride"] = 170.63, ["Mega"] = 714.78, ["Mega|Ride"] = 385.8, ["Mega|Fly|Ride"] = 572.25}},
    ["rbxassetid://99104623628550"] = {name = "Snorgle", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 22.31, ["Fly|Ride"] = 71.8, ["Neon"] = 3.94, ["Neon|Ride"] = 31.42, ["Neon|Fly|Ride"] = 99.75, ["Mega"] = 124.89, ["Mega|Ride"] = 101.81, ["Mega|Fly|Ride"] = 334.69}},
    ["rbxassetid://136705425555561"] = {name = "Emperor Shrimp", prices = {["default"] = 6.43, ["Neon"] = 42, ["Mega"] = 202.22, ["Mega|Ride"] = 243.27}},
    ["rbxassetid://14398819258"] = {name = "Longhorn Cow", prices = {["default"] = 23.59, ["Ride"] = 143.59, ["Neon"] = 243.24, ["Mega"] = 264.07, ["Mega|Ride"] = 316.15, ["Mega|Fly|Ride"] = 480.1}},
    ["rbxassetid://4708551284"] = {name = "Koala", prices = {["default"] = 6.56, ["Fly"] = 33.24, ["Ride"] = 21.17, ["Fly|Ride"] = 52.5, ["Neon"] = 44.63, ["Neon|Fly"] = 68.82, ["Neon|Ride"] = 48.51, ["Neon|Fly|Ride"] = 133.49, ["Mega"] = 612.44, ["Mega|Ride"] = 311.05, ["Mega|Fly|Ride"] = 574.88}},
    ["rbxassetid://4115249264"] = {name = "Zombie Buffalo", prices = {["default"] = 196.88, ["Fly"] = 267.92, ["Ride"] = 208.69, ["Fly|Ride"] = 242.82, ["Neon"] = 1246.88, ["Neon|Ride"] = 3570, ["Neon|Fly|Ride"] = 850.07, ["Mega|Fly|Ride"] = 3993.89}},
    ["rbxassetid://8939633862"] = {name = "Salamander", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 15.72, ["Fly|Ride"] = 55.26, ["Neon"] = 36.75, ["Neon|Ride"] = 31.48, ["Neon|Fly|Ride"] = 185.81, ["Mega"] = 153.7, ["Mega|Ride"] = 284.95, ["Mega|Fly|Ride"] = 261.51}},
    ["rbxassetid://7734902431"] = {name = "Halloween White Mummy Cat", prices = {["default"] = 2.1, ["Fly"] = 85.74, ["Fly|Ride"] = 143.59, ["Neon"] = 11.81, ["Neon|Ride"] = 38.56, ["Neon|Fly|Ride"] = 113.29, ["Mega"] = 129.94, ["Mega|Fly"] = 357.94, ["Mega|Ride"] = 143.6, ["Mega|Fly|Ride"] = 410.82}},
    ["rbxassetid://115869632070663"] = {name = "Snowball Pug", prices = {["default"] = 19.41, ["Ride"] = 103.4, ["Fly|Ride"] = 202.13, ["Neon"] = 76.06, ["Neon|Ride"] = 143.59, ["Neon|Fly|Ride"] = 282.14, ["Mega"] = 324.42, ["Mega|Ride"] = 330.75, ["Mega|Fly|Ride"] = 465.93}},
    ["rbxassetid://8077189379"] = {name = "Husky", prices = {["default"] = 42.34, ["Ride"] = 70.93, ["Fly|Ride"] = 91.39, ["Neon"] = 300.02, ["Neon|Ride"] = 196.86, ["Neon|Fly|Ride"] = 539.03, ["Mega|Ride"] = 1050, ["Mega|Fly|Ride"] = 934.5}},
    ["rbxassetid://98003529163435"] = {name = "Maine Coon", prices = {["default"] = 10.49, ["Fly"] = 50.38, ["Ride"] = 43.32, ["Fly|Ride"] = 107.17, ["Neon"] = 44.63, ["Neon|Ride"] = 68.18, ["Neon|Fly|Ride"] = 182.2, ["Mega"] = 228.44, ["Mega|Ride"] = 249.37, ["Mega|Fly|Ride"] = 350.44}},
    ["rbxassetid://12488273089"] = {name = "Yellow-lipped Sea Krait", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 15.59, ["Fly|Ride"] = 59.06, ["Neon"] = 15.74, ["Neon|Ride"] = 86.63, ["Mega"] = 272.21}},
    ["rbxassetid://96760582519875"] = {name = "Cozy Mistletroll", prices = {["default"] = 4.81, ["Ride"] = 38.06, ["Fly|Ride"] = 428.65, ["Neon"] = 16.99, ["Neon|Ride"] = 57.87, ["Neon|Fly|Ride"] = 136.49, ["Mega"] = 126.98, ["Mega|Fly"] = 257.19, ["Mega|Ride"] = 140.39, ["Mega|Fly|Ride"] = 259.88}},
    ["rbxassetid://85229142142232"] = {name = "Bunny Swirl", prices = {["default"] = 65.35, ["Fly"] = 107.18, ["Ride"] = 103.05, ["Fly|Ride"] = 250.74, ["Neon"] = 156.18, ["Neon|Ride"] = 196.87, ["Neon|Fly|Ride"] = 282.19, ["Mega"] = 547.1, ["Mega|Ride"] = 538.13, ["Mega|Fly|Ride"] = 510.57}},
    ["rbxassetid://121192022038625"] = {name = "Stygian Owl", prices = {["default"] = 2.1, ["Neon"] = 5.25, ["Neon|Fly"] = 107.17, ["Neon|Ride"] = 91.87, ["Neon|Fly|Ride"] = 150.94, ["Mega"] = 39.25, ["Mega|Ride"] = 103.72, ["Mega|Fly|Ride"] = 302.22}},
    ["rbxassetid://83732262844708"] = {name = "Pain au Chat", prices = {["default"] = 3.94, ["Ride"] = 212.63, ["Neon"] = 41.81, ["Neon|Ride"] = 714.7, ["Mega"] = 257.25, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 396.38}},
    ["rbxassetid://12792506715"] = {name = "Goose", prices = {["default"] = 1312.47, ["Fly"] = 1858.18, ["Ride"] = 1311.19, ["Fly|Ride"] = 1431.94, ["Neon"] = 4178.77, ["Neon|Ride"] = 4207.7, ["Neon|Fly|Ride"] = 3764.25, ["Mega|Fly|Ride"] = 14286.66}},
    ["rbxassetid://12779257292"] = {name = "Pudding Cat", prices = {["default"] = 13.13, ["Ride"] = 39.37, ["Fly|Ride"] = 88.95, ["Neon"] = 78.75, ["Neon|Ride"] = 145.69, ["Neon|Fly|Ride"] = 156.45, ["Mega"] = 271.04, ["Mega|Ride"] = 249.38, ["Mega|Fly|Ride"] = 468.3}},
    ["rbxassetid://83376259738301"] = {name = "Mrs. Whiskerpips", prices = {["default"] = 2.1, ["Ride"] = 21.27, ["Fly|Ride"] = 53.82, ["Neon"] = 9.08, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 68.25, ["Mega|Fly"] = 83.61, ["Mega|Ride"] = 84, ["Mega|Fly|Ride"] = 172.5}},
    ["rbxassetid://110894046614323"] = {name = "Partridge", prices = {["default"] = 8.56, ["Ride"] = 26.25, ["Neon"] = 122.72, ["Neon|Ride"] = 286.1, ["Mega"] = 270.05}},
    ["rbxassetid://114034119324343"] = {name = "Muskrat", prices = {["default"] = 2.1, ["Ride"] = 16.09, ["Fly|Ride"] = 428.61, ["Neon"] = 2.1, ["Neon|Ride"] = 24.94, ["Neon|Fly|Ride"] = 143.59, ["Mega"] = 12.32, ["Mega|Ride"] = 49.85, ["Mega|Fly|Ride"] = 99.75}},
    ["rbxassetid://15547904644"] = {name = "Harp Seal", prices = {["default"] = 72.19, ["Ride"] = 157.5, ["Fly|Ride"] = 367.54, ["Neon"] = 288.75, ["Neon|Ride"] = 352.21, ["Neon|Fly|Ride"] = 446.25, ["Mega"] = 1049.99, ["Mega|Ride"] = 1110.38, ["Mega|Fly|Ride"] = 1048.69}},
    ["rbxassetid://14978702254"] = {name = "Scarecrow Cat", prices = {["default"] = 2.1, ["Ride"] = 21.18, ["Fly|Ride"] = 131.24, ["Neon"] = 22.98, ["Neon|Ride"] = 42.88, ["Neon|Fly|Ride"] = 128.6, ["Mega"] = 192.67, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 406.88}},
    ["rbxassetid://95871612352029"] = {name = "Cold Cube", prices = {["default"] = 2.1, ["Ride"] = 24.93, ["Neon"] = 9.19, ["Neon|Ride"] = 71.14, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 112.88, ["Mega|Fly|Ride"] = 563.73}},
    ["rbxassetid://114456035353449"] = {name = "Bauble Buddies", prices = {["default"] = 23.61, ["Fly"] = 57.81, ["Ride"] = 43.72, ["Fly|Ride"] = 135.22, ["Neon"] = 70.88, ["Neon|Fly"] = 214.32, ["Neon|Ride"] = 127.32, ["Neon|Fly|Ride"] = 141.47, ["Mega"] = 249.38, ["Mega|Ride"] = 320.52, ["Mega|Fly|Ride"] = 413.44}},
    ["rbxassetid://15383967605"] = {name = "Gingerbread Mouse", prices = {["default"] = 2.5, ["Fly"] = 32.17, ["Ride"] = 26.24, ["Fly|Ride"] = 90.8, ["Neon"] = 19.69, ["Neon|Ride"] = 75.02, ["Neon|Fly|Ride"] = 114.66, ["Mega"] = 186.47, ["Mega|Ride"] = 149.89, ["Mega|Fly|Ride"] = 290.42}},
    ["rbxassetid://11767069383"] = {name = "Woolly Rhino", prices = {["default"] = 30.18, ["Neon"] = 262.49, ["Neon|Ride"] = 551.25, ["Mega"] = 1071.18, ["Mega|Ride"] = 845.39, ["Mega|Fly|Ride"] = 1267.88}},
    ["rbxassetid://95133623103638"] = {name = "Samoyed", prices = {["default"] = 3.87, ["Ride"] = 78.75, ["Fly|Ride"] = 196.86, ["Neon"] = 17.21, ["Neon|Ride"] = 82.55, ["Neon|Fly|Ride"] = 196.86, ["Mega"] = 91.86, ["Mega|Ride"] = 127.15, ["Mega|Fly|Ride"] = 243.27}},
    ["rbxassetid://8071236757"] = {name = "St Bernard", prices = {["default"] = 6.56, ["Fly"] = 65.63, ["Ride"] = 20.37, ["Fly|Ride"] = 52.5, ["Neon"] = 49.29, ["Neon|Ride"] = 40.21, ["Neon|Fly|Ride"] = 149.63, ["Mega"] = 276.99, ["Mega|Ride"] = 288.75, ["Mega|Fly|Ride"] = 353.66}},
    ["rbxassetid://14276930615"] = {name = "Alley Cat", prices = {["default"] = 143.07, ["Fly"] = 272.21, ["Ride"] = 187.2, ["Fly|Ride"] = 288.75, ["Neon"] = 793.66, ["Neon|Ride"] = 563.33, ["Neon|Fly|Ride"] = 681.81, ["Mega|Ride"] = 2513.69, ["Mega|Fly|Ride"] = 2231.25}},
    ["rbxassetid://6498256417"] = {name = "Dolphin", prices = {["default"] = 2.1, ["Ride"] = 14.96, ["Fly|Ride"] = 48.54, ["Neon"] = 6.56, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 25.95, ["Neon|Fly|Ride"] = 82.19, ["Mega"] = 96, ["Mega|Ride"] = 178.98, ["Mega|Fly|Ride"] = 357.94}},
    ["rbxassetid://7734900468"] = {name = "Halloween White Skeleton Dog", prices = {["default"] = 3.82, ["Fly"] = 24.93, ["Ride"] = 19.38, ["Fly|Ride"] = 52.76, ["Neon"] = 22.08, ["Neon|Ride"] = 25.72, ["Neon|Fly|Ride"] = 105, ["Mega"] = 243.27, ["Mega|Ride"] = 182.37, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://9982202041"] = {name = "Poodle", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 13.13, ["Fly|Ride"] = 36.43, ["Neon"] = 2.1, ["Neon|Fly"] = 22.32, ["Neon|Ride"] = 15.68, ["Neon|Fly|Ride"] = 43.26, ["Mega"] = 11.75, ["Mega|Ride"] = 23.59, ["Mega|Fly|Ride"] = 76.13}},
    ["rbxassetid://73671766703168"] = {name = "Pilot Gull", prices = {["default"] = 2.1, ["Fly"] = 38.56, ["Ride"] = 20.11, ["Neon"] = 3.4, ["Neon|Ride"] = 42.88, ["Neon|Fly|Ride"] = 76.85, ["Mega"] = 13.53, ["Mega|Ride"] = 38.59, ["Mega|Fly|Ride"] = 107.82}},
    ["rbxassetid://14146127209"] = {name = "Indian Leopard", prices = {["default"] = 2.1, ["Fly"] = 134.38, ["Ride"] = 27.88, ["Neon"] = 10.5, ["Neon|Ride"] = 37.51, ["Neon|Fly|Ride"] = 505.78, ["Mega"] = 208.98, ["Mega|Ride"] = 236.83}},
    ["rbxassetid://113558592714438"] = {name = "Seabed Creeper", prices = {["default"] = 76.13, ["Ride"] = 315, ["Neon"] = 408.19, ["Neon|Ride"] = 597.19, ["Neon|Fly|Ride"] = 630, ["Mega"] = 774.38, ["Mega|Ride"] = 577.5}},
    ["rbxassetid://4281674713"] = {name = "Bee", prices = {["default"] = 2.1, ["Fly"] = 15.02, ["Ride"] = 15.84, ["Fly|Ride"] = 32.82, ["Neon"] = 10.49, ["Neon|Fly"] = 27.54, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 107.2, ["Mega|Fly"] = 211.76, ["Mega|Ride"] = 107.44, ["Mega|Fly|Ride"] = 166.69}},
    ["rbxassetid://5862774392"] = {name = "Bat", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 19.06, ["Fly|Ride"] = 76.1, ["Neon"] = 11.46, ["Neon|Ride"] = 26.24, ["Neon|Fly|Ride"] = 85.32, ["Mega"] = 108.94, ["Mega|Fly"] = 128.61, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 198.7}},
    ["rbxassetid://18223359092"] = {name = "Birthday Butterfly 2024", prices = {["default"] = 10.5, ["Fly"] = 129.94, ["Ride"] = 22.31, ["Fly|Ride"] = 78.75, ["Neon"] = 11.82, ["Neon|Ride"] = 42.88, ["Neon|Fly|Ride"] = 140.44, ["Mega"] = 78.33, ["Mega|Fly"] = 212.63, ["Mega|Ride"] = 72.19, ["Mega|Fly|Ride"] = 207.83}},
    ["rbxassetid://17822765706"] = {name = "Pink Betta Fish", prices = {["default"] = 7.85, ["Fly"] = 52.5, ["Ride"] = 24.35, ["Neon"] = 40.73, ["Neon|Ride"] = 91.96, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 370.8, ["Mega|Fly"] = 242.82, ["Mega|Ride"] = 582.75}},
    ["rbxassetid://14146174264"] = {name = "Rock Pigeon", prices = {["default"] = 6.48, ["Neon"] = 89.24, ["Mega"] = 761.25, ["Mega|Ride"] = 348.08, ["Mega|Fly|Ride"] = 1285.94}},
    ["rbxassetid://11758575946"] = {name = "Water Moon Bear", prices = {["default"] = 3.24, ["Fly"] = 61.95, ["Ride"] = 16.78, ["Fly|Ride"] = 61.68, ["Neon"] = 19.69, ["Neon|Fly"] = 196.65, ["Neon|Ride"] = 35.43, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 201.87, ["Mega|Ride"] = 156.18, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://6498256132"] = {name = "Seahorse", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 14.96, ["Fly|Ride"] = 52.5, ["Neon"] = 10.33, ["Neon|Fly"] = 64.31, ["Neon|Ride"] = 32.43, ["Neon|Fly|Ride"] = 105, ["Mega"] = 342.92, ["Mega|Ride"] = 158.81, ["Mega|Fly|Ride"] = 224.44}},
    ["rbxassetid://13664973582"] = {name = "Many Mackerel", prices = {["default"] = 212.63, ["Fly"] = 393.75, ["Ride"] = 249.36, ["Fly|Ride"] = 315, ["Neon"] = 1380.07, ["Neon|Ride"] = 1376.23, ["Neon|Fly|Ride"] = 1443.3, ["Mega|Fly|Ride"] = 3661.88}},
    ["rbxassetid://114806716799554"] = {name = "Ringmaster Gibbon", prices = {["default"] = 2.63, ["Fly|Ride"] = 107.17, ["Neon"] = 15.72, ["Neon|Ride"] = 57.87, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 85.32, ["Mega|Ride"] = 304.56, ["Mega|Fly|Ride"] = 357.94}},
    ["rbxassetid://14360917588"] = {name = "Magma Moose", prices = {["default"] = 2.1, ["Fly"] = 28.95, ["Ride"] = 17.12, ["Fly|Ride"] = 61.66, ["Neon"] = 17.15, ["Neon|Ride"] = 143.59, ["Neon|Fly|Ride"] = 285.86, ["Mega"] = 139.32, ["Mega|Ride"] = 143.6, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://18957942216"] = {name = "Starhopper", prices = {["default"] = 3.84, ["Fly|Ride"] = 143.59, ["Neon"] = 28.61, ["Neon|Fly|Ride"] = 620.43, ["Mega"] = 154.32, ["Mega|Fly"] = 183.75, ["Mega|Ride"] = 328.99, ["Mega|Fly|Ride"] = 849.85}},
    ["rbxassetid://3181727071"] = {name = "Puma", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 15.75, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 27.33, ["Neon|Ride"] = 17.04, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 19.3, ["Mega|Fly"] = 84, ["Mega|Ride"] = 27.57, ["Mega|Fly|Ride"] = 101.06}},
    ["rbxassetid://4841039508"] = {name = "Rock", prices = {["default"] = 2.1, ["Fly"] = 36.45, ["Ride"] = 17.21, ["Fly|Ride"] = 91.59, ["Neon"] = 9.17, ["Neon|Ride"] = 32.79, ["Neon|Fly|Ride"] = 94.92, ["Mega"] = 137.17, ["Mega|Ride"] = 110.5, ["Mega|Fly|Ride"] = 219.17}},
    ["rbxassetid://94235745630523"] = {name = "Rainbow Trout", prices = {["default"] = 5.25, ["Neon"] = 7.88, ["Neon|Ride"] = 286.1, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 64.31, ["Mega|Ride"] = 183.58, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://4440867249"] = {name = "Llama", prices = {["default"] = 73.5, ["Fly"] = 114.68, ["Ride"] = 96.56, ["Fly|Ride"] = 145.95, ["Neon"] = 548.17, ["Neon|Ride"] = 713.89, ["Neon|Fly|Ride"] = 523.69, ["Mega|Ride"] = 3573.83, ["Mega|Fly|Ride"] = 1704.94}},
    ["rbxassetid://11571113805"] = {name = "Bloodhound", prices = {["default"] = 3.94, ["Fly"] = 78.75, ["Ride"] = 24.66, ["Neon"] = 18.36, ["Neon|Ride"] = 61.61, ["Neon|Fly|Ride"] = 143.6, ["Mega"] = 124.92, ["Mega|Ride"] = 150.94}},
    ["rbxassetid://78423968285099"] = {name = "Wren", prices = {["default"] = 2.1, ["Neon"] = 10.74, ["Neon|Fly|Ride"] = 514.96, ["Mega"] = 45.94, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 85.31, ["Mega|Fly|Ride"] = 248.63}},
    ["rbxassetid://110871792705214"] = {name = "Burger Bear", prices = {["default"] = 64.84, ["Fly"] = 143.6, ["Ride"] = 123.38, ["Fly|Ride"] = 213.24, ["Neon"] = 189, ["Neon|Ride"] = 210.27, ["Neon|Fly|Ride"] = 343.88, ["Mega"] = 628.67, ["Mega|Ride"] = 538.13, ["Mega|Fly|Ride"] = 577.5}},
    ["rbxassetid://3181727637"] = {name = "Fennec Fox", prices = {["default"] = 2.1, ["Fly"] = 17.21, ["Ride"] = 12.71, ["Fly|Ride"] = 55.31, ["Neon"] = 2.1, ["Neon|Fly"] = 38.06, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 45.41, ["Mega"] = 13.1, ["Mega|Ride"] = 32.16, ["Mega|Fly|Ride"] = 92.93}},
    ["rbxassetid://115530716039589"] = {name = "Milk Choccybunny", prices = {["default"] = 2.1, ["Ride"] = 71.8, ["Neon"] = 2.1, ["Neon|Ride"] = 38.9, ["Mega"] = 19.69, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 293.63}},
    ["rbxassetid://83001092186817"] = {name = "White Choccybunny", prices = {["default"] = 2.1, ["Fly"] = 71.8, ["Ride"] = 41.77, ["Neon"] = 6.8, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 153.7, ["Mega"] = 52.37, ["Mega|Ride"] = 110.25, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://103795616446776"] = {name = "Waffle Wyrm", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 37.56, ["Fly|Ride"] = 42.88, ["Neon"] = 7.88, ["Neon|Fly"] = 28.87, ["Neon|Ride"] = 56.39, ["Neon|Fly|Ride"] = 149.62, ["Mega"] = 85.24, ["Mega|Fly"] = 154.88, ["Mega|Ride"] = 95.82, ["Mega|Fly|Ride"] = 214.48}},
    ["rbxassetid://9982358951"] = {name = "Orangutan", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 13.58, ["Fly|Ride"] = 32.03, ["Neon"] = 2.1, ["Neon|Ride"] = 23.59, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 14.42, ["Mega|Ride"] = 30.19, ["Mega|Fly|Ride"] = 143.07}},
    ["rbxassetid://129021417712364"] = {name = "Kage Crow", prices = {["default"] = 13.13, ["Ride"] = 105, ["Fly|Ride"] = 328.13, ["Neon|Fly"] = 153.67, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 426.51, ["Mega|Ride"] = 458.76, ["Mega|Fly|Ride"] = 534.75}},
    ["rbxassetid://4849941238"] = {name = "Hedgehog", prices = {["default"] = 2415, ["Ride"] = 2493.75, ["Fly|Ride"] = 2492.44, ["Neon|Ride"] = 10500, ["Neon|Fly|Ride"] = 10564.78, ["Mega|Fly|Ride"] = 35720.91}},
    ["rbxassetid://4800190144"] = {name = "Ginger Cat", prices = {["default"] = 2.1, ["Fly"] = 37.53, ["Ride"] = 15.21, ["Fly|Ride"] = 32.82, ["Neon"] = 6.56, ["Neon|Fly"] = 59.06, ["Neon|Ride"] = 17.14, ["Neon|Fly|Ride"] = 64.32, ["Mega"] = 65.62, ["Mega|Fly"] = 113.61, ["Mega|Ride"] = 88.59, ["Mega|Fly|Ride"] = 180.07}},
    ["rbxassetid://18119333909"] = {name = "Rodeo Bull", prices = {["default"] = 2.1, ["Ride"] = 13.13, ["Neon"] = 13.12, ["Neon|Fly|Ride"] = 229.39, ["Mega"] = 81.45, ["Mega|Fly"] = 656.25, ["Mega|Ride"] = 322.88, ["Mega|Fly|Ride"] = 857.3}},
    ["rbxassetid://11837080223"] = {name = "Highland Cow", prices = {["default"] = 13.12, ["Ride"] = 32.81, ["Fly|Ride"] = 77.44, ["Neon"] = 131.25, ["Neon|Ride"] = 156.44, ["Mega"] = 442.23, ["Mega|Ride"] = 484.82, ["Mega|Fly|Ride"] = 853.01}},
    ["rbxassetid://14398816006"] = {name = "Rooster", prices = {["default"] = 49.86, ["Ride"] = 175.87, ["Neon"] = 189, ["Neon|Ride"] = 458.75, ["Neon|Fly|Ride"] = 857.2, ["Mega"] = 764.97, ["Mega|Ride"] = 636.56, ["Mega|Fly|Ride"] = 500.46}},
    ["rbxassetid://3409444089"] = {name = "Hyena", prices = {["default"] = 151.25, ["Fly"] = 275.31, ["Ride"] = 170.63, ["Fly|Ride"] = 274.03, ["Neon"] = 1145.64, ["Neon|Ride"] = 892.49, ["Neon|Fly|Ride"] = 919.45, ["Mega"] = 6429.65, ["Mega|Fly|Ride"] = 2858.1}},
    ["rbxassetid://127067345833475"] = {name = "Hummingbird", prices = {["default"] = 5.24, ["Ride"] = 30.19, ["Fly|Ride"] = 88.93, ["Neon"] = 24.29, ["Neon|Ride"] = 97.53, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 137.64, ["Mega|Fly"] = 150.04, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://130497948875084"] = {name = "Marabou Stork", prices = {["default"] = 2.1, ["Fly|Ride"] = 131.25, ["Neon"] = 7.86, ["Neon|Ride"] = 50.37, ["Mega"] = 71.8, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://127017727552531"] = {name = "Angus Calf", prices = {["default"] = 2.1, ["Fly"] = 105, ["Ride"] = 15.74, ["Neon"] = 5.24, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 105.67, ["Mega"] = 62.95, ["Mega|Fly"] = 153.7, ["Mega|Ride"] = 106.31, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://12779130089"] = {name = "Sprout Snail", prices = {["default"] = 14.41, ["Neon|Ride"] = 131.25, ["Mega"] = 441.52, ["Mega|Ride"] = 447.95, ["Mega|Fly|Ride"] = 437.73}},
    ["rbxassetid://117824155556510"] = {name = "Princess Mare", prices = {["default"] = 2.1, ["Ride"] = 52.5, ["Neon"] = 2.1, ["Neon|Ride"] = 37.51, ["Mega"] = 15.06, ["Mega|Fly"] = 85.74, ["Mega|Ride"] = 98.12}},
    ["rbxassetid://122766274014139"] = {name = "Gaelic Fae", prices = {["default"] = 132.57, ["Fly|Ride"] = 169.32, ["Neon"] = 407.17, ["Neon|Ride"] = 409.5, ["Neon|Fly|Ride"] = 610.82, ["Mega"] = 1658.86, ["Mega|Fly|Ride"] = 1443.75}},
    ["rbxassetid://17255807019"] = {name = "Weevil", prices = {["default"] = 2.1, ["Ride"] = 32.29, ["Neon"] = 6.82, ["Neon|Ride"] = 151.13, ["Neon|Fly|Ride"] = 286.14, ["Mega"] = 81.45, ["Mega|Ride"] = 122.07}},
    ["rbxassetid://3743720235"] = {name = "Capybara", prices = {["default"] = 49.74, ["Ride"] = 74.82, ["Fly|Ride"] = 286.02, ["Neon"] = 314.23, ["Neon|Ride"] = 380.46, ["Neon|Fly|Ride"] = 427.59, ["Mega"] = 1429.54, ["Mega|Ride"] = 1572.06, ["Mega|Fly|Ride"] = 1357.13}},
    ["rbxassetid://106815320234576"] = {name = "Ehecatl", prices = {["default"] = 2.1, ["Fly"] = 19.3, ["Ride"] = 16.33, ["Fly|Ride"] = 85.72, ["Neon"] = 2.63, ["Neon|Fly"] = 71.8, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 100.74, ["Mega"] = 34.13, ["Mega|Ride"] = 135.35, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://110449571836616"] = {name = "Irish Setter", prices = {["default"] = 2.1, ["Ride"] = 2857.64, ["Neon"] = 13.11, ["Mega"] = 72.19, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 642.98}},
    ["rbxassetid://93751644677101"] = {name = "Winter Doe", prices = {["default"] = 3.21, ["Fly"] = 85.74, ["Ride"] = 32.82, ["Fly|Ride"] = 131.25, ["Neon"] = 16.09, ["Neon|Ride"] = 93.22, ["Neon|Fly|Ride"] = 291.32, ["Mega"] = 101.07, ["Mega|Ride"] = 204.69, ["Mega|Fly|Ride"] = 272.21}},
    ["rbxassetid://90667836208550"] = {name = "Munchkin Cat", prices = {["default"] = 511.88, ["Ride"] = 538.13, ["Fly|Ride"] = 602.7, ["Neon"] = 1375.5, ["Neon|Ride"] = 1377.95, ["Neon|Fly|Ride"] = 1688.67, ["Mega"] = 5715.96, ["Mega|Ride"] = 3525.38, ["Mega|Fly|Ride"] = 3574.18}},
    ["rbxassetid://3743734696"] = {name = "Rhino", prices = {["default"] = 27.53, ["Ride"] = 45.88, ["Fly|Ride"] = 96.46, ["Neon"] = 153.86, ["Neon|Ride"] = 183.75, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 1086.63, ["Mega|Ride"] = 962.07, ["Mega|Fly|Ride"] = 899.15}},
    ["rbxassetid://7734928397"] = {name = "Halloween Blue Scorpion", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 16.1, ["Fly|Ride"] = 65.63, ["Neon"] = 3.92, ["Neon|Ride"] = 23.21, ["Neon|Fly|Ride"] = 90.02, ["Mega"] = 111.56, ["Mega|Ride"] = 70.88, ["Mega|Fly|Ride"] = 157.49}},
    ["rbxassetid://116859365721104"] = {name = "Shadow Dragon Ducky", prices = {["default"] = 7.33, ["Fly"] = 100.75, ["Ride"] = 32.82, ["Fly|Ride"] = 141.88, ["Neon"] = 33.1, ["Neon|Fly"] = 107.82, ["Neon|Ride"] = 81.38, ["Neon|Fly|Ride"] = 182.43, ["Mega"] = 203.25, ["Mega|Fly"] = 590.63, ["Mega|Ride"] = 281.87, ["Mega|Fly|Ride"] = 349.13}},
    ["rbxassetid://6060991084"] = {name = "Musk Ox", prices = {["default"] = 6.2, ["Ride"] = 25.73, ["Fly|Ride"] = 67.68, ["Neon"] = 99.79, ["Neon|Ride"] = 75.02, ["Neon|Fly|Ride"] = 153.57, ["Mega"] = 268.99, ["Mega|Ride"] = 278.63, ["Mega|Fly|Ride"] = 375.09}},
    ["rbxassetid://119284351481681"] = {name = "Violet Friend", prices = {["default"] = 2.1, ["Neon"] = 14.04, ["Mega"] = 42, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 511.88}},
    ["rbxassetid://10971808356"] = {name = "Basilisk", prices = {["default"] = 2.1, ["Fly"] = 145.68, ["Ride"] = 15.47, ["Fly|Ride"] = 55.12, ["Neon"] = 12.87, ["Neon|Ride"] = 59.07, ["Mega"] = 200.41, ["Mega|Ride"] = 137.64}},
    ["rbxassetid://3744706727"] = {name = "Platypus", prices = {["default"] = 118.13, ["Ride"] = 162.3, ["Fly|Ride"] = 150.94, ["Neon|Ride"] = 528.65, ["Neon|Fly|Ride"] = 564.38, ["Mega"] = 4128.72, ["Mega|Fly|Ride"] = 3141.96}},
    ["rbxassetid://12480556316"] = {name = "Black Macaque", prices = {["default"] = 47.25, ["Ride"] = 210, ["Neon"] = 152.25, ["Mega|Fly|Ride"] = 1178.79}},
    ["rbxassetid://4849941000"] = {name = "Dalmatian", prices = {["default"] = 2097.38, ["Fly"] = 2753.04, ["Ride"] = 2198.44, ["Fly|Ride"] = 2478, ["Neon"] = 12857.74, ["Neon|Fly|Ride"] = 4725, ["Mega|Fly|Ride"] = 20606.25}},
    ["rbxassetid://139319822015938"] = {name = "Sea Skeleton Panda", prices = {["default"] = 2.1, ["Fly"] = 65625, ["Ride"] = 22.32, ["Fly|Ride"] = 154.39, ["Neon"] = 11.02, ["Neon|Fly"] = 67.52, ["Neon|Ride"] = 48.86, ["Neon|Fly|Ride"] = 187.55, ["Mega"] = 57.18, ["Mega|Ride"] = 107.18, ["Mega|Fly|Ride"] = 286.14}},
    ["rbxassetid://104838807480936"] = {name = "Winter Fawn", prices = {["default"] = 2.1, ["Ride"] = 27.88, ["Neon"] = 11.69, ["Neon|Ride"] = 47.25, ["Neon|Fly|Ride"] = 111.45, ["Mega"] = 79.01, ["Mega|Ride"] = 118.96, ["Mega|Fly|Ride"] = 156.45}},
    ["rbxassetid://100705885132301"] = {name = "Cabbit", prices = {["default"] = 1312.5, ["Fly"] = 1367.42, ["Ride"] = 1371.57, ["Fly|Ride"] = 1430.63, ["Neon"] = 4855.95, ["Neon|Ride"] = 4928.81, ["Neon|Fly|Ride"] = 3937.5, ["Mega"] = 17145.7, ["Mega|Ride"] = 16217.69, ["Mega|Fly|Ride"] = 12638.54}},
    ["rbxassetid://12480406935"] = {name = "Binturong", prices = {["default"] = 51.89, ["Neon"] = 283.7, ["Neon|Ride"] = 857.2, ["Neon|Fly|Ride"] = 1071.17, ["Mega"] = 1071.61, ["Mega|Ride"] = 1143.41, ["Mega|Fly|Ride"] = 941.96}},
    ["rbxassetid://73245262062822"] = {name = "Prism Snake", prices = {["default"] = 2.1, ["Ride"] = 38.59, ["Fly|Ride"] = 70.73, ["Neon"] = 12.44, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 114.66, ["Mega"] = 128.61, ["Mega|Ride"] = 280.77, ["Mega|Fly|Ride"] = 364.23}},
    ["rbxassetid://113717425344888"] = {name = "Magpie", prices = {["default"] = 2.1, ["Neon"] = 3.93, ["Neon|Ride"] = 32.82, ["Mega"] = 18.69}},
    ["rbxassetid://10318105900"] = {name = "Purple Butterfly", prices = {["default"] = 83.61, ["Ride"] = 118.13, ["Neon"] = 572.18, ["Neon|Ride"] = 694.34, ["Neon|Fly|Ride"] = 985.78, ["Mega"] = 8572.87, ["Mega|Fly|Ride"] = 5262.97}},
    ["rbxassetid://95049698731940"] = {name = "Throwback Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15503941919"] = {name = "Arctic Hare", prices = {["default"] = 2.1, ["Ride"] = 61.95, ["Neon"] = 9.17, ["Neon|Ride"] = 40.68, ["Neon|Fly|Ride"] = 80.07, ["Mega"] = 83.62, ["Mega|Ride"] = 123.24, ["Mega|Fly|Ride"] = 303.29}},
    ["rbxassetid://10274421272"] = {name = "Royal Corgi", prices = {["default"] = 97.39, ["Ride"] = 190.32, ["Neon"] = 372.88, ["Neon|Ride"] = 424.32, ["Neon|Fly|Ride"] = 459.38, ["Mega"] = 3017.44, ["Mega|Ride"] = 2493.75, ["Mega|Fly|Ride"] = 1714.59}},
    ["rbxassetid://13978968837"] = {name = "Bird of Paradise", prices = {["default"] = 4.19, ["Fly"] = 98.44, ["Ride"] = 24.66, ["Neon"] = 18.38, ["Neon|Ride"] = 70.35, ["Neon|Fly|Ride"] = 222.5, ["Mega"] = 110.25, ["Mega|Ride"] = 127.54, ["Mega|Fly|Ride"] = 213.32}},
    ["rbxassetid://3261465850"] = {name = "Pink Cat", prices = {["default"] = 261.42, ["Fly"] = 393.29, ["Ride"] = 336.27, ["Fly|Ride"] = 315, ["Neon|Ride"] = 1191.75, ["Neon|Fly|Ride"] = 1371.5, ["Mega|Fly|Ride"] = 4174.61}},
    ["rbxassetid://8969010905"] = {name = "Red Fox", prices = {["default"] = 2.1, ["Fly"] = 32.8, ["Ride"] = 24.9, ["Fly|Ride"] = 91.75, ["Neon"] = 15.23, ["Neon|Ride"] = 39.37, ["Neon|Fly|Ride"] = 130.76, ["Mega"] = 199.58, ["Mega|Ride"] = 114.63, ["Mega|Fly|Ride"] = 299.25}},
    ["rbxassetid://3181728128"] = {name = "Red Panda", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 16.09, ["Fly|Ride"] = 36.75, ["Neon"] = 3.92, ["Neon|Fly"] = 21.45, ["Neon|Ride"] = 21.45, ["Neon|Fly|Ride"] = 53.76, ["Mega"] = 36.75, ["Mega|Fly"] = 49.81, ["Mega|Ride"] = 60.38, ["Mega|Fly|Ride"] = 121.02}},
    ["rbxassetid://13077769577"] = {name = "Pelican", prices = {["default"] = 959.11, ["Fly"] = 1143.41, ["Ride"] = 1017.92, ["Fly|Ride"] = 1100.42, ["Neon"] = 4577.9, ["Neon|Fly|Ride"] = 6117.29, ["Mega|Fly|Ride"] = 18575.22}},
    ["rbxassetid://115281603518501"] = {name = "DJ Snooze", prices = {["default"] = 3.5, ["Ride"] = 60.88, ["Neon"] = 12.55, ["Mega"] = 144.98, ["Mega|Ride"] = 192.71, ["Mega|Fly|Ride"] = 302.54}},
    ["rbxassetid://111847888001946"] = {name = "Choco Penguin", prices = {["default"] = 6.28, ["Ride"] = 36.43, ["Fly|Ride"] = 143.59, ["Neon"] = 26.25, ["Neon|Fly"] = 52.5, ["Neon|Ride"] = 52.48, ["Neon|Fly|Ride"] = 115.5, ["Mega"] = 172.05, ["Mega|Ride"] = 142.54, ["Mega|Fly|Ride"] = 286.14}},
    ["rbxassetid://4621220487"] = {name = "Panda", prices = {["default"] = 52.5, ["Fly"] = 45.94, ["Ride"] = 47.25, ["Fly|Ride"] = 64.32, ["Neon|Fly"] = 12600, ["Neon|Ride"] = 228.38, ["Neon|Fly|Ride"] = 213.3, ["Mega|Fly|Ride"] = 1000.9}},
    ["rbxassetid://12917347184"] = {name = "Flower Power Duckling", prices = {["default"] = 9.19, ["Fly"] = 65.63, ["Ride"] = 37.07, ["Fly|Ride"] = 98.43, ["Neon"] = 65.62, ["Neon|Ride"] = 61.62, ["Neon|Fly|Ride"] = 120.75, ["Mega"] = 428.66, ["Mega|Ride"] = 426.51, ["Mega|Fly|Ride"] = 395.45}},
    ["rbxassetid://93775555430694"] = {name = "Pumpkin Friend", prices = {["default"] = 27.3, ["Fly"] = 91.88, ["Ride"] = 105.78, ["Fly|Ride"] = 502.68, ["Neon"] = 91.25, ["Neon|Ride"] = 128.6, ["Neon|Fly|Ride"] = 656.25, ["Mega|Ride"] = 603.75, ["Mega|Fly|Ride"] = 642.98}},
    ["rbxassetid://83317902236850"] = {name = "Kakapo", prices = {["default"] = 2.1, ["Ride"] = 185.79, ["Fly|Ride"] = 152.29, ["Neon"] = 2.1, ["Neon|Ride"] = 90.62, ["Mega"] = 12.9, ["Mega|Ride"] = 85.72, ["Mega|Fly|Ride"] = 143.6}},
    ["rbxassetid://5862774043"] = {name = "Ghost Bunny", prices = {["default"] = 43.32, ["Fly"] = 67.69, ["Ride"] = 44.62, ["Fly|Ride"] = 83.61, ["Neon"] = 321.46, ["Neon|Fly"] = 288.75, ["Neon|Ride"] = 250.69, ["Neon|Fly|Ride"] = 318.63, ["Mega"] = 3429.16, ["Mega|Ride"] = 2143.22, ["Mega|Fly|Ride"] = 863.73}},
    ["rbxassetid://10639131895"] = {name = "Spider Crab", prices = {["default"] = 2.1, ["Fly"] = 744.49, ["Ride"] = 18.51, ["Fly|Ride"] = 113.02, ["Neon"] = 39}},
    ["rbxassetid://10193736072"] = {name = "Red Crowned Crane", prices = {["default"] = 2.1, ["Fly"] = 48.57, ["Ride"] = 18.36, ["Fly|Ride"] = 39.38, ["Neon"] = 27.41, ["Neon|Fly"] = 144.38, ["Neon|Ride"] = 39.01, ["Mega"] = 538.97}},
    ["rbxassetid://13804047294"] = {name = "Arctic Tern", prices = {["default"] = 2.1, ["Ride"] = 42.87, ["Neon"] = 14.44, ["Neon|Fly|Ride"] = 555.03, ["Mega"] = 187.69}},
    ["rbxassetid://14883937353"] = {name = "Ghost Dog", prices = {["default"] = 14.44, ["Fly"] = 179.86, ["Ride"] = 38.06, ["Fly|Ride"] = 535.76, ["Neon"] = 83.65, ["Neon|Ride"] = 166.69, ["Neon|Fly|Ride"] = 328.99, ["Mega|Ride"] = 629.05, ["Mega|Fly|Ride"] = 528.94}},
    ["rbxassetid://103241919688695"] = {name = "2025 Birthday Butterfly", prices = {["default"] = 18.38, ["Neon"] = 21.45, ["Neon|Ride"] = 85.73, ["Mega"] = 136.32, ["Mega|Ride"] = 128.61}},
    ["rbxassetid://86594144838863"] = {name = "Tree Frog", prices = {["default"] = 2.1, ["Ride"] = 27.99, ["Neon"] = 2.1, ["Neon|Ride"] = 23.63, ["Mega"] = 11.82, ["Mega|Ride"] = 76.33, ["Mega|Fly|Ride"] = 128.61}},
    ["rbxassetid://99048375832409"] = {name = "Shih Tzu", prices = {["default"] = 2.1, ["Fly"] = 34.13, ["Ride"] = 39.37, ["Neon"] = 2.1, ["Neon|Ride"] = 27.85, ["Neon|Fly|Ride"] = 135.29, ["Mega"] = 12.74, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 124.69}},
    ["rbxassetid://6998403122"] = {name = "Kirin", prices = {["default"] = 2.1, ["Fly"] = 1463.7, ["Ride"] = 12.63, ["Fly|Ride"] = 58.99, ["Neon"] = 4.87, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 19.67, ["Neon|Fly|Ride"] = 85.74, ["Mega"] = 63, ["Mega|Ride"] = 73.5, ["Mega|Fly|Ride"] = 99.84}},
    ["rbxassetid://15930472964"] = {name = "Gila Monster", prices = {["default"] = 2.1, ["Ride"] = 28.88, ["Fly|Ride"] = 5160.45, ["Neon"] = 25.25, ["Mega"] = 257.19}},
    ["rbxassetid://5721843144"] = {name = "Dilophosaurus", prices = {["default"] = 2.1, ["Fly"] = 25.41, ["Ride"] = 14.96, ["Fly|Ride"] = 40.68, ["Neon"] = 10.96, ["Neon|Fly"] = 243.24, ["Neon|Ride"] = 40.68, ["Neon|Fly|Ride"] = 33.23, ["Mega"] = 230.35, ["Mega|Fly|Ride"] = 272.98}},
    ["rbxassetid://109520235810036"] = {name = "Mini Schnauzer", prices = {["default"] = 59.05, ["Fly|Ride"] = 535.76, ["Neon"] = 257.17, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 492.19, ["Mega"] = 717.98, ["Mega|Ride"] = 953.74, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://3181728229"] = {name = "Snow Cat", prices = {["default"] = 2.1, ["Fly"] = 16.85, ["Ride"] = 15.38, ["Fly|Ride"] = 57.7, ["Neon"] = 2.1, ["Neon|Fly"] = 20.11, ["Neon|Ride"] = 16.52, ["Neon|Fly|Ride"] = 48.57, ["Mega"] = 27.93, ["Mega|Ride"] = 42.88, ["Mega|Fly|Ride"] = 100.33}},
    ["rbxassetid://4506925747"] = {name = "Wolf", prices = {["default"] = 7.87, ["Fly"] = 57.85, ["Ride"] = 21.45, ["Fly|Ride"] = 67.7, ["Neon"] = 33.52, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 84, ["Mega"] = 262.5, ["Mega|Ride"] = 196.77, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://5862774473"] = {name = "Albino Bat", prices = {["default"] = 11.82, ["Fly"] = 31.16, ["Ride"] = 25.72, ["Fly|Ride"] = 56.11, ["Neon"] = 71.35, ["Neon|Fly"] = 153.57, ["Neon|Ride"] = 52.45, ["Neon|Fly|Ride"] = 122.15, ["Mega"] = 371.86, ["Mega|Ride"] = 300.57, ["Mega|Fly|Ride"] = 359.3}},
    ["rbxassetid://14978701751"] = {name = "Scarecrow", prices = {["default"] = 2.1, ["Fly"] = 140.44, ["Ride"] = 39.38, ["Fly|Ride"] = 65.63, ["Neon"] = 10.48, ["Neon|Fly"] = 76.84, ["Neon|Ride"] = 53.59, ["Neon|Fly|Ride"] = 229.39, ["Mega"] = 177.19, ["Mega|Ride"] = 181.01, ["Mega|Fly|Ride"] = 423.3}},
    ["rbxassetid://10235589000"] = {name = "Corgi", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 15.57, ["Fly|Ride"] = 32.82, ["Neon"] = 2.63, ["Neon|Fly"] = 60.9, ["Neon|Ride"] = 18.19, ["Neon|Fly|Ride"] = 43.31, ["Mega"] = 34.94, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 53.53, ["Mega|Fly|Ride"] = 112.39}},
    ["rbxassetid://103710623311342"] = {name = "Ghost Chick", prices = {["default"] = 2.1, ["Ride"] = 26.84, ["Neon"] = 14.67, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 214.34, ["Mega"] = 94.5, ["Mega|Fly"] = 735, ["Mega|Ride"] = 132.57, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://4440866423"] = {name = "Cow", prices = {["default"] = 1154.99, ["Ride"] = 1115.63, ["Fly|Ride"] = 1198.43, ["Neon"] = 3573.39, ["Neon|Fly|Ride"] = 2638.13, ["Mega|Fly|Ride"] = 9048.38}},
    ["rbxassetid://15093139154"] = {name = "Slime", prices = {["default"] = 76.05, ["Ride"] = 91.83, ["Neon"] = 255.7, ["Neon|Ride"] = 315.06, ["Neon|Fly|Ride"] = 459.38, ["Mega"] = 3147.38, ["Mega|Ride"] = 1138.07, ["Mega|Fly|Ride"] = 1215.21}},
    ["rbxassetid://82170828935980"] = {name = "Dracula Fish", prices = {["default"] = 2.1, ["Fly"] = 63.47, ["Ride"] = 131.25, ["Fly|Ride"] = 153.67, ["Neon"] = 3.94, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 315, ["Mega"] = 59.07, ["Mega|Fly"] = 196.88, ["Mega|Fly|Ride"] = 428.66}},
    ["rbxassetid://11109302289"] = {name = "Zombie Wolf", prices = {["default"] = 45.94, ["Ride"] = 68.82, ["Fly|Ride"] = 161.81, ["Neon"] = 152.25, ["Neon|Ride"] = 174.55, ["Neon|Fly|Ride"] = 210, ["Mega"] = 2020.78, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 946.37}},
    ["rbxassetid://15369729071"] = {name = "Nutcracker Squirrel", prices = {["default"] = 2.1, ["Ride"] = 24.36, ["Neon"] = 19.29, ["Neon|Ride"] = 61.32, ["Neon|Fly|Ride"] = 143.6, ["Mega"] = 115.77, ["Mega|Ride"] = 229.34, ["Mega|Fly|Ride"] = 229.34}},
    ["rbxassetid://9800792849"] = {name = "Goat", prices = {["default"] = 252, ["Fly"] = 917.68, ["Ride"] = 316.77, ["Fly|Ride"] = 384.66, ["Neon|Ride"] = 1325.63, ["Neon|Fly|Ride"] = 1246.88, ["Mega|Fly|Ride"] = 4701.15}},
    ["rbxassetid://12509687499"] = {name = "Banded Palm Civet", prices = {["default"] = 2.1, ["Ride"] = 52.5, ["Fly|Ride"] = 183.5, ["Neon"] = 27.33, ["Neon|Ride"] = 94.31, ["Neon|Fly|Ride"] = 143.6, ["Mega"] = 85.74, ["Mega|Fly"] = 286.14, ["Mega|Ride"] = 131.25}},
    ["rbxassetid://10381386150"] = {name = "Rhino Beetle", prices = {["default"] = 2.1, ["Ride"] = 31.5, ["Fly|Ride"] = 30.98, ["Neon"] = 17.05}},
    ["rbxassetid://130734656883878"] = {name = "Merry Mistletroll", prices = {["default"] = 17.05, ["Ride"] = 24.66, ["Neon"] = 76.13, ["Neon|Ride"] = 136.1, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 574.23, ["Mega|Ride"] = 427.59, ["Mega|Fly|Ride"] = 383.07}},
    ["rbxassetid://15923337068"] = {name = "Oryx", prices = {["default"] = 2.1, ["Ride"] = 42.11, ["Fly|Ride"] = 100.74, ["Neon"] = 15.74, ["Mega"] = 173.61}},
    ["rbxassetid://6245080365"] = {name = "Ox", prices = {["default"] = 2.1, ["Fly"] = 21.15, ["Ride"] = 12.7, ["Fly|Ride"] = 42.88, ["Neon"] = 2.1, ["Neon|Fly"] = 14.44, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 138.53, ["Mega"] = 32.82, ["Mega|Ride"] = 35.43, ["Mega|Fly|Ride"] = 110.39}},
    ["rbxassetid://13810870050"] = {name = "African Wild Dog", prices = {["default"] = 5551.42, ["Ride"] = 5446.88, ["Fly|Ride"] = 5223.75, ["Neon"] = 32144.3, ["Neon|Fly|Ride"] = 22019.46, ["Mega|Fly|Ride"] = 85585.94}},
    ["rbxassetid://12596400214"] = {name = "Goldfish", prices = {["default"] = 12.5, ["Ride"] = 45.88, ["Neon"] = 93.17, ["Mega"] = 465.09, ["Mega|Ride"] = 298.93, ["Mega|Fly|Ride"] = 293.72}},
    ["rbxassetid://4736656915"] = {name = "Australian Kelpie", prices = {["default"] = 2.1, ["Fly"] = 23.57, ["Ride"] = 17.62, ["Fly|Ride"] = 51.19, ["Neon"] = 11.82, ["Neon|Ride"] = 28.01, ["Neon|Fly|Ride"] = 64.32, ["Mega"] = 143.6, ["Mega|Ride"] = 167.27, ["Mega|Fly|Ride"] = 219.93}},
    ["rbxassetid://3743711305"] = {name = "Crocodile", prices = {["default"] = 512.54, ["Fly"] = 840, ["Ride"] = 590.63, ["Fly|Ride"] = 626.07, ["Neon"] = 2752.25, ["Neon|Ride"] = 1207.5, ["Neon|Fly|Ride"] = 1680, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 10716.06}},
    ["rbxassetid://74373220330198"] = {name = "Officer Gibbon", prices = {["default"] = 2.61, ["Neon"] = 17.07, ["Neon|Ride"] = 145.69, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 102.71, ["Mega|Ride"] = 160.28, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://18508184138"] = {name = "Peregrine Falcon", prices = {["default"] = 2.45, ["Ride"] = 85.73, ["Fly|Ride"] = 100.74, ["Neon"] = 71.8, ["Neon|Ride"] = 286.1, ["Neon|Fly|Ride"] = 14287.08, ["Mega"] = 262.5, ["Mega|Ride"] = 359.62}},
    ["rbxassetid://92389214029179"] = {name = "Kaijunior", prices = {["default"] = 2.1, ["Ride"] = 20.35, ["Fly|Ride"] = 61.94, ["Neon"] = 3.94, ["Neon|Ride"] = 30.43, ["Neon|Fly|Ride"] = 110.39, ["Mega"] = 36.72, ["Mega|Ride"] = 84.48, ["Mega|Fly|Ride"] = 154.29}},
    ["rbxassetid://3409443986"] = {name = "Flamingo", prices = {["default"] = 682.5, ["Ride"] = 784.09, ["Fly|Ride"] = 735, ["Neon|Ride"] = 3211.19, ["Neon|Fly|Ride"] = 2204.99, ["Mega|Fly|Ride"] = 8751.75}},
    ["rbxassetid://126933432685319"] = {name = "Cattuccino", prices = {["default"] = 4.54, ["Fly"] = 71.8, ["Ride"] = 69.11, ["Neon"] = 19.67, ["Neon|Ride"] = 84.67, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 91.87, ["Mega|Ride"] = 100.75, ["Mega|Fly|Ride"] = 284.11}},
    ["rbxassetid://11631390464"] = {name = "Ermine", prices = {["default"] = 2.1, ["Fly"] = 71.8, ["Ride"] = 34.3, ["Neon"] = 17.3, ["Neon|Ride"] = 45.89, ["Neon|Fly|Ride"] = 127.52, ["Mega"] = 150.94, ["Mega|Ride"] = 174.91, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://4708551221"] = {name = "Emu", prices = {["default"] = 2.1, ["Ride"] = 16.47, ["Fly|Ride"] = 49.3, ["Neon"] = 11.65, ["Neon|Ride"] = 23.25, ["Neon|Fly|Ride"] = 80.7, ["Mega"] = 122.07, ["Mega|Ride"] = 152.52, ["Mega|Fly|Ride"] = 228.01}},
    ["rbxassetid://16088266364"] = {name = "Burning Bunny", prices = {["default"] = 26.78, ["Ride"] = 61.69, ["Fly|Ride"] = 428.61, ["Neon"] = 306.21, ["Neon|Fly"] = 357.89, ["Neon|Ride"] = 114.66, ["Mega|Fly|Ride"] = 685.84}},
    ["rbxassetid://80832101513100"] = {name = "2026 Birthday Butterfly", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Fly|Ride"] = 128.6, ["Neon"] = 3.91, ["Neon|Fly"] = 91.88, ["Neon|Fly|Ride"] = 320.42, ["Mega"] = 32.82, ["Mega|Ride"] = 87.93, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://14639007389"] = {name = "Caterpillar", prices = {["default"] = 483.83, ["Ride"] = 530.39, ["Fly|Ride"] = 656.25, ["Neon"] = 2966.25, ["Neon|Ride"] = 2293.71, ["Neon|Fly|Ride"] = 2042.03, ["Mega|Fly|Ride"] = 7350}},
    ["rbxassetid://82920146813845"] = {name = "Little Lamb", prices = {["default"] = 2.1, ["Ride"] = 32.94, ["Neon"] = 9.18, ["Neon|Ride"] = 30.98, ["Neon|Fly|Ride"] = 262.49, ["Mega"] = 65.63, ["Mega|Ride"] = 169.32, ["Mega|Fly|Ride"] = 795.38}},
    ["rbxassetid://96424154406922"] = {name = "Crimson Cape", prices = {["default"] = 2.1, ["Ride"] = 20.36, ["Neon"] = 2.63, ["Neon|Ride"] = 141.46, ["Mega"] = 32.82, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://109008428989602"] = {name = "Pangolin", prices = {["default"] = 2.1, ["Ride"] = 28.75, ["Neon"] = 2.63, ["Neon|Ride"] = 45.89, ["Mega"] = 36.45, ["Mega|Fly"] = 105.04, ["Mega|Ride"] = 68.59, ["Mega|Fly|Ride"] = 128.61}},
    ["rbxassetid://16722909218"] = {name = "Floral Eggy", prices = {["default"] = 2.1, ["Ride"] = 68.25, ["Fly|Ride"] = 107.17, ["Neon"] = 13.11, ["Neon|Ride"] = 42.88}},
    ["rbxassetid://76735046136809"] = {name = "Frostbite Cub", prices = {["default"] = 31.63, ["Fly"] = 245.49, ["Ride"] = 45.94, ["Fly|Ride"] = 118.7, ["Neon"] = 91.88, ["Neon|Fly"] = 428.61, ["Neon|Ride"] = 117.08, ["Neon|Fly|Ride"] = 309.11, ["Mega"] = 353.22, ["Mega|Ride"] = 392.44, ["Mega|Fly|Ride"] = 489.56}},
    ["rbxassetid://15684947715"] = {name = "Quokka", prices = {["default"] = 14.11, ["Ride"] = 72.19, ["Fly|Ride"] = 207.47, ["Neon"] = 100.68, ["Neon|Ride"] = 129.94, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 419.41, ["Mega|Ride"] = 545.35, ["Mega|Fly|Ride"] = 1000.9}},
    ["rbxassetid://5721843001"] = {name = "Deinonychus", prices = {["default"] = 2.1, ["Fly"] = 28.93, ["Ride"] = 14.32, ["Fly|Ride"] = 32.79, ["Neon"] = 18.04, ["Neon|Fly"] = 150.25, ["Neon|Ride"] = 25.41, ["Neon|Fly|Ride"] = 81.38, ["Mega"] = 439.04, ["Mega|Ride"] = 200.63, ["Mega|Fly|Ride"] = 490.88}},
    ["rbxassetid://16999461770"] = {name = "Inmate Capuchin Monkey", prices = {["default"] = 14.63, ["Ride"] = 30.86, ["Neon"] = 203.25, ["Mega"] = 286.14, ["Mega|Ride"] = 713.7, ["Mega|Fly|Ride"] = 505.78}},
    ["rbxassetid://119664699815373"] = {name = "Frozen Penguin", prices = {["default"] = 2.1, ["Fly"] = 262.5, ["Ride"] = 20.66, ["Fly|Ride"] = 262.24, ["Neon"] = 7.87, ["Neon|Ride"] = 21.8, ["Neon|Fly|Ride"] = 107.18, ["Mega"] = 57.88, ["Mega|Ride"] = 111.34, ["Mega|Fly|Ride"] = 286.14}},
    ["rbxassetid://5067924307"] = {name = "Business Monkey", prices = {["default"] = 21, ["Fly"] = 143.6, ["Ride"] = 35.44, ["Fly|Ride"] = 64.97, ["Neon"] = 110.37, ["Neon|Ride"] = 131.24, ["Neon|Fly|Ride"] = 303.75, ["Mega"] = 1050, ["Mega|Ride"] = 514.38, ["Mega|Fly|Ride"] = 520.7}},
    ["rbxassetid://126192643157832"] = {name = "Manta Ray", prices = {["default"] = 52.39, ["Fly"] = 105, ["Fly|Ride"] = 186.44, ["Neon"] = 134.24, ["Neon|Ride"] = 114.7, ["Mega"] = 410.74, ["Mega|Ride"] = 653.69, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://4440866911"] = {name = "Silly Duck", prices = {["default"] = 51.48, ["Fly"] = 99.75, ["Ride"] = 97.54, ["Fly|Ride"] = 272.16, ["Neon"] = 309.99, ["Neon|Fly"] = 430.75, ["Neon|Ride"] = 290.79, ["Neon|Fly|Ride"] = 393.75, ["Mega|Ride"] = 1512.06, ["Mega|Fly|Ride"] = 1341.8}},
    ["rbxassetid://110544962124445"] = {name = "Cake Friend", prices = {["default"] = 65.62, ["Fly"] = 114.68, ["Ride"] = 119.44, ["Fly|Ride"] = 286.1, ["Neon"] = 255.34, ["Neon|Ride"] = 428.61, ["Neon|Fly|Ride"] = 380.24, ["Mega"] = 719.1, ["Mega|Ride"] = 656.25, ["Mega|Fly|Ride"] = 1014.83}},
    ["rbxassetid://16127157068"] = {name = "Rice Cake Rabbit", prices = {["default"] = 16.86, ["Ride"] = 93.76, ["Neon"] = 78.75, ["Neon|Ride"] = 131.25, ["Mega"] = 1050, ["Mega|Ride"] = 409.53, ["Mega|Fly|Ride"] = 690.38}},
    ["rbxassetid://7734900613"] = {name = "Halloween Evil Dachshund", prices = {["default"] = 3.94, ["Fly"] = 42.88, ["Ride"] = 25.7, ["Fly|Ride"] = 101.52, ["Neon"] = 57.63, ["Neon|Fly"] = 420, ["Neon|Ride"] = 80.05, ["Mega"] = 488.67, ["Mega|Ride"] = 300.57, ["Mega|Fly|Ride"] = 593.69}},
    ["rbxassetid://9664282145"] = {name = "Robot", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 14.67, ["Fly|Ride"] = 45.94, ["Neon"] = 2.1, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 53.81, ["Mega"] = 41.99, ["Mega|Ride"] = 80.07, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://3261465791"] = {name = "Pink Egg", prices = {["default"] = 1567.13}},
    ["rbxassetid://126725051633301"] = {name = "Headless Horse", prices = {["default"] = 26.22, ["Ride"] = 174.57, ["Fly|Ride"] = 210, ["Neon"] = 119.44, ["Neon|Ride"] = 107.2, ["Neon|Fly|Ride"] = 319.98, ["Mega"] = 393.75, ["Mega|Ride"] = 392.44, ["Mega|Fly|Ride"] = 535.81}},
    ["rbxassetid://88554799028713"] = {name = "Sneak Weasel", prices = {["default"] = 2.1, ["Fly"] = 21.45, ["Ride"] = 56.44, ["Neon"] = 3.13, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 396.51, ["Mega"] = 27.44, ["Mega|Ride"] = 68.82}},
    ["rbxassetid://14639008203"] = {name = "English Sheepdog", prices = {["default"] = 26.12, ["Ride"] = 70.52, ["Fly|Ride"] = 131.25, ["Neon"] = 152.65, ["Neon|Ride"] = 223.13, ["Neon|Fly|Ride"] = 544.69, ["Mega"] = 548.42, ["Mega|Ride"] = 625.84, ["Mega|Fly|Ride"] = 600.11}},
    ["rbxassetid://133131190079833"] = {name = "Oakee", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 66.45, ["Mega"] = 15.73, ["Mega|Ride"] = 100.44}},
    ["rbxassetid://79856043024325"] = {name = "Chestnut Glyptodon", prices = {["default"] = 2.1, ["Neon"] = 3.94, ["Mega"] = 31.08, ["Mega|Ride"] = 128.61, ["Mega|Fly|Ride"] = 371.86}},
    ["rbxassetid://12720028898"] = {name = "Hare", prices = {["default"] = 118.13, ["Ride"] = 156.19, ["Fly|Ride"] = 285.03, ["Neon"] = 472.5, ["Neon|Ride"] = 420, ["Neon|Fly|Ride"] = 567.35, ["Mega"] = 1706.25, ["Mega|Ride"] = 6307.76, ["Mega|Fly|Ride"] = 1837.5}},
    ["rbxassetid://16897788024"] = {name = "Capuchin Monkey", prices = {["default"] = 2.1, ["Fly"] = 61.74, ["Ride"] = 22.95, ["Fly|Ride"] = 153.67, ["Neon"] = 6.55, ["Neon|Ride"] = 24.82, ["Mega"] = 66.46, ["Mega|Ride"] = 144.37, ["Mega|Fly|Ride"] = 285.07}},
    ["rbxassetid://121639546210522"] = {name = "Amber Butterfly", prices = {["default"] = 2.1, ["Ride"] = 17.05, ["Fly|Ride"] = 86.62, ["Neon"] = 3.89, ["Neon|Ride"] = 27.88, ["Neon|Fly|Ride"] = 107.16, ["Mega"] = 35.44, ["Mega|Fly"] = 77.17, ["Mega|Ride"] = 103.69, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://79005166120532"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 16.09, ["Neon"] = 3.94, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 21.45, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 33.15, ["Mega|Ride"] = 62.25, ["Mega|Fly|Ride"] = 272.62}},
    ["rbxassetid://138741319376538"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 144.38, ["Ride"] = 91.87, ["Neon"] = 3.86, ["Neon|Ride"] = 71.8, ["Mega"] = 37.53, ["Mega|Ride"] = 321.14, ["Mega|Fly|Ride"] = 714.78}},
    ["rbxassetid://133558151150234"] = {name = "Black Widow", prices = {["default"] = 24.93, ["Ride"] = 106.32, ["Fly|Ride"] = 306.21, ["Neon"] = 281.65, ["Neon|Ride"] = 300.02, ["Neon|Fly|Ride"] = 695.63, ["Mega"] = 589.5, ["Mega|Ride"] = 1031.98, ["Mega|Fly|Ride"] = 847.65}},
    ["rbxassetid://122945704087152"] = {name = "Chilling Spider", prices = {["default"] = 2.1, ["Ride"] = 42, ["Neon"] = 19.3, ["Neon|Ride"] = 107.17, ["Neon|Fly|Ride"] = 451.5, ["Mega"] = 128.91, ["Mega|Ride"] = 122.73}},
    ["rbxassetid://1373237029"] = {name = "Big Head Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://2657668946"] = {name = "Cure All Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://1373237971"] = {name = "Grow Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4315743582"] = {name = "Honey Badger", prices = {["default"] = 313.68, ["Ride"] = 402.29, ["Fly|Ride"] = 477.75, ["Neon"] = 3000.15, ["Neon|Ride"] = 1857.96, ["Neon|Fly|Ride"] = 3214.44, ["Mega|Fly|Ride"] = 3543.75}},
    ["rbxassetid://1373208271"] = {name = "Hyperspeed Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4047157976"] = {name = "Fly Potion", prices = {["default"] = 67.99}},
    ["rbxassetid://3342628435"] = {name = "Ride Potion", prices = {["default"] = 36.49}},
    ["rbxassetid://1509389697"] = {name = "Adopt Me Boy Scooter", prices = {["default"] = 20.97}},
    ["rbxassetid://1509384540"] = {name = "Adopt Me Girl Scooter", prices = {["default"] = 27.88}},
    ["rbxassetid://1256627798"] = {name = "Adopt Me Snowboard 1", prices = {["default"] = 56.44}},
    ["rbxassetid://1256627585"] = {name = "Adopt Me Snowboard 2", prices = {["default"] = 68.25}},
    ["rbxassetid://2782643682"] = {name = "Axel", prices = {["default"] = 13.52}},
    ["rbxassetid://3009779146"] = {name = "Banana Car", prices = {["default"] = 6.28}},
    ["rbxassetid://1306904296"] = {name = "Bathtub", prices = {["default"] = 213.94}},
    ["rbxassetid://1307341557"] = {name = "Bethink Skateboard", prices = {["default"] = 7.74}},
    ["rbxassetid://908269395"] = {name = "Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://1509319125"] = {name = "Black Scooter", prices = {["default"] = 65.63}},
    ["rbxassetid://1306898658"] = {name = "Black Skateboard", prices = {["default"] = 7.76}},
    ["rbxassetid://1256625297"] = {name = "Black Snowboard", prices = {["default"] = 7.76}},
    ["rbxassetid://1266478264"] = {name = "Blue Neon Snowboard", prices = {["default"] = 918.75}},
    ["rbxassetid://4800244517"] = {name = "Blue Rider", prices = {["default"] = 2.1}},
    ["rbxassetid://1509318734"] = {name = "Blue Scooter", prices = {["default"] = 5.24}},
    ["rbxassetid://1306898360"] = {name = "Blue Skateboard", prices = {["default"] = 10.17}},
    ["rbxassetid://1256625905"] = {name = "Blue Snowboard", prices = {["default"] = 8.91}},
    ["rbxassetid://7165481985"] = {name = "Bubble Car", prices = {["default"] = 4.65}},
    ["rbxassetid://12115176522"] = {name = "Toxic Barrel", prices = {["default"] = 12.12}},
    ["rbxassetid://2657667116"] = {name = "Bunny Carriage", prices = {["default"] = 1050}},
    ["rbxassetid://6475610034"] = {name = "Butterfly Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264167"] = {name = "Camper Van", prices = {["default"] = 2.1}},
    ["rbxassetid://2758237053"] = {name = "Car", prices = {["default"] = 2.1}},
    ["rbxassetid://14465252948"] = {name = "Super Jetpack", prices = {["default"] = 651.71}},
    ["rbxassetid://4754697599"] = {name = "Choo Choo Train", prices = {["default"] = 10.28}},
    ["rbxassetid://2408035766"] = {name = "Cloud", prices = {["default"] = 1858.18}},
    ["rbxassetid://5057099424"] = {name = "Clown Car", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099515"] = {name = "Clown Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2860616529"] = {name = "Convertible", prices = {["default"] = 72.5}},
    ["rbxassetid://4470750671"] = {name = "Cookie Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8203695278"] = {name = "Snowmobile", prices = {["default"] = 6.23}},
    ["rbxassetid://8243269978"] = {name = "Zamboni", prices = {["default"] = 2.1}},
    ["rbxassetid://1509385561"] = {name = "Cupcake Scooter", prices = {["default"] = 13.11}},
    ["rbxassetid://4822522305"] = {name = "Daisy Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8517689681"] = {name = "Landsailer", prices = {["default"] = 2.1}},
    ["rbxassetid://8566306089"] = {name = "Trireme", prices = {["default"] = 2.1}},
    ["rbxassetid://6504033614"] = {name = "Dino Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://1512774745"] = {name = "Doge Scooter", prices = {["default"] = 21}},
    ["rbxassetid://1307341942"] = {name = "Doge Skateboard", prices = {["default"] = 39.2}},
    ["rbxassetid://3486906742"] = {name = "Dogmobile", prices = {["default"] = 304.5}},
    ["rbxassetid://2880427418"] = {name = "Donut Cycle", prices = {["default"] = 24.75}},
    ["rbxassetid://3486907843"] = {name = "Donut Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2782643731"] = {name = "Douglas", prices = {["default"] = 10.49}},
    ["rbxassetid://1509391407"] = {name = "Duck Scooter", prices = {["default"] = 31.48}},
    ["rbxassetid://9291032374"] = {name = "Egg Delivery Machine", prices = {["default"] = 5.82}},
    ["rbxassetid://1509377123"] = {name = "Emoji Scooter", prices = {["default"] = 13.01}},
    ["rbxassetid://9973767611"] = {name = "Harvest Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://9973768669"] = {name = "Tractor", prices = {["default"] = 2.1}},
    ["rbxassetid://1307341332"] = {name = "Fidget Skateboard", prices = {["default"] = 10.48}},
    ["rbxassetid://1306904101"] = {name = "Fissy Skateboard", prices = {["default"] = 28.59}},
    ["rbxassetid://4823285384"] = {name = "Flower Wagon", prices = {["default"] = 6.57}},
    ["rbxassetid://7475653998"] = {name = "Fossil Paw Helicopter", prices = {["default"] = 2.1}},
    ["rbxassetid://9406027381"] = {name = "Starter Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://6475609765"] = {name = "Futuristic Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291832"] = {name = "Ghost Vehicle", prices = {["default"] = 1494.91}},
    ["rbxassetid://10905638416"] = {name = "Ancient Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760422"] = {name = "Bat Face Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://10919870588"] = {name = "Dapper Friend Carrier", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760559"] = {name = "Dirt Bike Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10967588257"] = {name = "Hot Tub Muscle Car", prices = {["default"] = 77.44}},
    ["rbxassetid://10905207734"] = {name = "Soapy Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9037078630"] = {name = "Horse And Carriage", prices = {["default"] = 221.82}},
    ["rbxassetid://10913434990"] = {name = "Unstable Triangle Car", prices = {["default"] = 6.45}},
    ["rbxassetid://8979306571"] = {name = "Wizard Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1512770654"] = {name = "Glass Scooter", prices = {["default"] = 9.18}},
    ["rbxassetid://1306903971"] = {name = "Glass Skateboard", prices = {["default"] = 8.99}},
    ["rbxassetid://1256627375"] = {name = "Glass Snowboard", prices = {["default"] = 41.93}},
    ["rbxassetid://1064481531"] = {name = "GoKart", prices = {["default"] = 164.06}},
    ["rbxassetid://1509326491"] = {name = "Gold Scooter", prices = {["default"] = 7.83}},
    ["rbxassetid://1306902802"] = {name = "Gold Skateboard", prices = {["default"] = 9.26}},
    ["rbxassetid://1265129435"] = {name = "Gold Snowboard", prices = {["default"] = 428.66}},
    ["rbxassetid://12519249137"] = {name = "Bumper Car", prices = {["default"] = 2.1}},
    ["rbxassetid://12519249424"] = {name = "Circus Ball Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265134428"] = {name = "Green Neon Snowboard", prices = {["default"] = 11469.96}},
    ["rbxassetid://7839195952"] = {name = "Halloween Black Ponycycle", prices = {["default"] = 14.11}},
    ["rbxassetid://11119263404"] = {name = "Headless Horseman's Biplane", prices = {["default"] = 3.93}},
    ["rbxassetid://10920073281"] = {name = "Throwing Knife Target", prices = {["default"] = 2.1}},
    ["rbxassetid://10920073157"] = {name = "Shadow Rider", prices = {["default"] = 22.58}},
    ["rbxassetid://11125166616"] = {name = "Unicorn Zombie Ponycycle", prices = {["default"] = 7.87}},
    ["rbxassetid://2848331544"] = {name = "Heart Hoverboard", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670919"] = {name = "Horse Cycle", prices = {["default"] = 304.5}},
    ["rbxassetid://3163531592"] = {name = "Traveling House", prices = {["default"] = 26.3}},
    ["rbxassetid://4382798606"] = {name = "Hoverboard", prices = {["default"] = 9.17}},
    ["rbxassetid://6475613264"] = {name = "Hovercar", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807001"] = {name = "Human Bubble", prices = {["default"] = 2.1}},
    ["rbxassetid://4588192578"] = {name = "Ice Cream Truck", prices = {["default"] = 17.07}},
    ["rbxassetid://4470749585"] = {name = "Ice Queen Sleigh", prices = {["default"] = 2.1}},
    ["rbxassetid://1509333762"] = {name = "Ice Scooter", prices = {["default"] = 9.08}},
    ["rbxassetid://1265129203"] = {name = "Ice Snowboard", prices = {["default"] = 328.13}},
    ["rbxassetid://6504033516"] = {name = "Imagination Box", prices = {["default"] = 3.91}},
    ["rbxassetid://10619155042"] = {name = "Street Racer", prices = {["default"] = 15.68}},
    ["rbxassetid://2749267159"] = {name = "Limo", prices = {["default"] = 2.1}},
    ["rbxassetid://8665606953"] = {name = "Dragon Train", prices = {["default"] = 86.63}},
    ["rbxassetid://11758583286"] = {name = "Crescent Moon Car", prices = {["default"] = 229.41}},
    ["rbxassetid://6276452323"] = {name = "Lunar Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://7165482478"] = {name = "Magical Girl Car", prices = {["default"] = 7.22}},
    ["rbxassetid://7368045552"] = {name = "Magical Princess Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1306902978"] = {name = "Melon Skateboard", prices = {["default"] = 23.03}},
    ["rbxassetid://3009779540"] = {name = "Monocycle", prices = {["default"] = 32.82}},
    ["rbxassetid://1512742703"] = {name = "Mono-Moped", prices = {["default"] = 64.3}},
    ["rbxassetid://2758236960"] = {name = "Moped", prices = {["default"] = 98.6}},
    ["rbxassetid://2758237011"] = {name = "Motorcycle", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264226"] = {name = "Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://1306911569"] = {name = "Neon Black Skateboard", prices = {["default"] = 143.6}},
    ["rbxassetid://1509338320"] = {name = "Neon Blue Scooter", prices = {["default"] = 42}},
    ["rbxassetid://1306907175"] = {name = "Neon Blue Skateboard", prices = {["default"] = 81.36}},
    ["rbxassetid://1509342200"] = {name = "Neon Green Scooter", prices = {["default"] = 31.16}},
    ["rbxassetid://1306907671"] = {name = "Neon Green Skateboard", prices = {["default"] = 32.47}},
    ["rbxassetid://1509338451"] = {name = "Neon Orange Scooter", prices = {["default"] = 23.59}},
    ["rbxassetid://1306907450"] = {name = "Neon Orange Skateboard", prices = {["default"] = 24.94}},
    ["rbxassetid://1509339156"] = {name = "Neon Pink Scooter", prices = {["default"] = 123.12}},
    ["rbxassetid://1306911771"] = {name = "Neon Pink Skateboard", prices = {["default"] = 227.06}},
    ["rbxassetid://1509341495"] = {name = "Neon Red Scooter", prices = {["default"] = 28.85}},
    ["rbxassetid://1306907886"] = {name = "Neon Red Skateboard", prices = {["default"] = 26.25}},
    ["rbxassetid://1256625563"] = {name = "Orange Neon Snowboard", prices = {["default"] = 35.44}},
    ["rbxassetid://1509340494"] = {name = "Neon White Scooter", prices = {["default"] = 42}},
    ["rbxassetid://1309919907"] = {name = "Neon White Skateboard", prices = {["default"] = 64.32}},
    ["rbxassetid://2860616613"] = {name = "Offroader", prices = {["default"] = 2.1}},
    ["rbxassetid://1265130049"] = {name = "Pink Neon Snowboard", prices = {["default"] = 5197.5}},
    ["rbxassetid://1509329807"] = {name = "Pink Scooter", prices = {["default"] = 9.18}},
    ["rbxassetid://1306898507"] = {name = "Pink Skateboard", prices = {["default"] = 7.76}},
    ["rbxassetid://4361545125"] = {name = "Pizza Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://7368040075"] = {name = "Plant Powered Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9837424665"] = {name = "Rainbow Trail Magic Carpet", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601262"] = {name = "Prince Carriage", prices = {["default"] = 27.29}},
    ["rbxassetid://2854601314"] = {name = "Princess Carriage", prices = {["default"] = 30.18}},
    ["rbxassetid://4115248893"] = {name = "Pumpkin Carriage", prices = {["default"] = 65.63}},
    ["rbxassetid://7475654312"] = {name = "Racing Monoplane", prices = {["default"] = 2.1}},
    ["rbxassetid://10967874847"] = {name = "Galleon", prices = {["default"] = 6.36}},
    ["rbxassetid://10967808228"] = {name = "Old Sail Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992442"] = {name = "RGB Monster Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992324"] = {name = "RGB UFO", prices = {["default"] = 2.1}},
    ["rbxassetid://5882026006"] = {name = "Ribcage Carriage", prices = {["default"] = 4.5}},
    ["rbxassetid://1265128894"] = {name = "Roblox Snowboard", prices = {["default"] = 705.1}},
    ["rbxassetid://4797807111"] = {name = "Rocket Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://7368052482"] = {name = "Rocket Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://1257419042"] = {name = "Rocket Sled", prices = {["default"] = 1120.92}},
    ["rbxassetid://4564588042"] = {name = "Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601162"] = {name = "Royal Carriage", prices = {["default"] = 13}},
    ["rbxassetid://13741294258"] = {name = "Giant Cheetah Mount", prices = {["default"] = 459.38}},
    ["rbxassetid://4470749525"] = {name = "Santa's Sleigh", prices = {["default"] = 13.13}},
    ["rbxassetid://4470749209"] = {name = "Sled", prices = {["default"] = 2.1}},
    ["rbxassetid://9342853829"] = {name = "Snow Plow", prices = {["default"] = 2.1}},
    ["rbxassetid://9343367876"] = {name = "Tundra Exploration Machine", prices = {["default"] = 2.1}},
    ["rbxassetid://1265142495"] = {name = "Snow Snowboard", prices = {["default"] = 317.75}},
    ["rbxassetid://7165482648"] = {name = "Speedboat", prices = {["default"] = 2.1}},
    ["rbxassetid://12719600101"] = {name = "Daisymobile", prices = {["default"] = 31.39}},
    ["rbxassetid://12792507038"] = {name = "Flower Truck", prices = {["default"] = 105}},
    ["rbxassetid://12996592162"] = {name = "Lavender Teapot Carriage", prices = {["default"] = 46.7}},
    ["rbxassetid://12917527253"] = {name = "Rabbit Helicopter", prices = {["default"] = 33.78}},
    ["rbxassetid://12996592079"] = {name = "Rose Petal Carriage", prices = {["default"] = 91.76}},
    ["rbxassetid://12996592010"] = {name = "Royal Crown Carriage", prices = {["default"] = 13.12}},
    ["rbxassetid://6504033423"] = {name = "Squirrel Car", prices = {["default"] = 2.1}},
    ["rbxassetid://6798176757"] = {name = "Standard Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://6797010981"] = {name = "Standard Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10224002323"] = {name = "Emperor's Chariot", prices = {["default"] = 14.43}},
    ["rbxassetid://10202931873"] = {name = "Orchid Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://10202932215"] = {name = "Hovercraft", prices = {["default"] = 2.1}},
    ["rbxassetid://10224209770"] = {name = "Planetary Core Car", prices = {["default"] = 2.1}},
    ["rbxassetid://10203332627"] = {name = "Medieval Wagon", prices = {["default"] = 2.1}},
    ["rbxassetid://13607580379"] = {name = "Beach Buggy", prices = {["default"] = 3.15}},
    ["rbxassetid://13683679951"] = {name = "Crabby Cruiser", prices = {["default"] = 37.41}},
    ["rbxassetid://3579315827"] = {name = "Surfboard", prices = {["default"] = 2.1}},
    ["rbxassetid://3186425945"] = {name = "SUV", prices = {["default"] = 2.1}},
    ["rbxassetid://1614139188"] = {name = "Multi-Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8727492188"] = {name = "Black Cab", prices = {["default"] = 4.57}},
    ["rbxassetid://8727477150"] = {name = "Yellow Taxi Cab", prices = {["default"] = 3.93}},
    ["rbxassetid://2783002443"] = {name = "Tiffany", prices = {["default"] = 141.75}},
    ["rbxassetid://3206264796"] = {name = "Tiny Convertible", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671636"] = {name = "Unicorn Cycle", prices = {["default"] = 234.7}},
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
    ["rbxassetid://1265135075"] = {name = "White Neon Snowboard", prices = {["default"] = 395.96}},
    ["rbxassetid://1509328859"] = {name = "White Scooter", prices = {["default"] = 47.22}},
    ["rbxassetid://1306898856"] = {name = "White Skateboard", prices = {["default"] = 7.86}},
    ["rbxassetid://1256624956"] = {name = "White Snowboard", prices = {["default"] = 7.07}},
    ["rbxassetid://7165482807"] = {name = "Wing Trunk Car", prices = {["default"] = 10.37}},
    ["rbxassetid://8080952782"] = {name = "Festive Deliveries Present Truck", prices = {["default"] = 11.53}},
    ["rbxassetid://8190703270"] = {name = "Festive Deliveries Sleigh", prices = {["default"] = 6.43}},
    ["rbxassetid://7975097837"] = {name = "Festive Ice Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://11697121962"] = {name = "Candy Snowmobile", prices = {["default"] = 5.15}},
    ["rbxassetid://11574949668"] = {name = "Giant Snowball", prices = {["default"] = 26.25}},
    ["rbxassetid://11764928443"] = {name = "Gingerbread Sleigh", prices = {["default"] = 27.57}},
    ["rbxassetid://11706055135"] = {name = "Husky Sled", prices = {["default"] = 13.13}},
    ["rbxassetid://11466900358"] = {name = "Icebreaker Ship", prices = {["default"] = 2.1}},
    ["rbxassetid://11768005537"] = {name = "Ice Plane", prices = {["default"] = 6.43}},
    ["rbxassetid://11706157454"] = {name = "Snowblower Toboggan", prices = {["default"] = 2.1}},
    ["rbxassetid://11582939967"] = {name = "Strawberry Shortcake Skates", prices = {["default"] = 5.25}},
    ["rbxassetid://11582928541"] = {name = "Strawberry Shortcake Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807321"] = {name = "Witch's Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1509321524"] = {name = "Wood Scooter", prices = {["default"] = 10.48}},
    ["rbxassetid://1306899055"] = {name = "Wood Skateboard", prices = {["default"] = 13.12}},
    ["rbxassetid://4361544852"] = {name = "Airplane Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4797806115"] = {name = "Angelic Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4712355837"] = {name = "Astro Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4115251996"] = {name = "Axe Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://2657667102"] = {name = "Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779116"] = {name = "Balloons", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779170"] = {name = "Banana Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779233"] = {name = "Banana Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248143"] = {name = "Banjo", prices = {["default"] = 4.34}},
    ["rbxassetid://4470749845"] = {name = "Bauble Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468615"] = {name = "Briefcase Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907018"] = {name = "Bubblegum Machine Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046064"] = {name = "Bunny Plush", prices = {["default"] = 3.86}},
    ["rbxassetid://4470749083"] = {name = "Candle", prices = {["default"] = 2.1}},
    ["rbxassetid://6710107927"] = {name = "Candy Cannon", prices = {["default"] = 5906.25}},
    ["rbxassetid://3082046250"] = {name = "Carrot Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://2408035756"] = {name = "Cat Plush", prices = {["default"] = 11.05}},
    ["rbxassetid://3009779289"] = {name = "Caticorn Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://3082047003"] = {name = "Chick Plush", prices = {["default"] = 11.8}},
    ["rbxassetid://3082046215"] = {name = "Chocolate Bunny Balloon", prices = {["default"] = 78.75}},
    ["rbxassetid://1257271764"] = {name = "Christmas Cat Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://1257273388"] = {name = "Christmas Doge Rattle", prices = {["default"] = 12.47}},
    ["rbxassetid://4470749153"] = {name = "Cookie Dough Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://10979219546"] = {name = "Cotton Candy Stand", prices = {["default"] = 6.39}},
    ["rbxassetid://4115248463"] = {name = "Creepy Balloon", prices = {["default"] = 143.6}},
    ["rbxassetid://2408035767"] = {name = "Croc Plush", prices = {["default"] = 5.23}},
    ["rbxassetid://4115248599"] = {name = "Crossbow Grappling Hook", prices = {["default"] = 2.63}},
    ["rbxassetid://5061468734"] = {name = "Cymbal Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://4822522594"] = {name = "Dandelion Propeller", prices = {["default"] = 4.96}},
    ["rbxassetid://4797806584"] = {name = "Didgeridoo", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779323"] = {name = "Donut Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3454109877"] = {name = "Donut Throw Toy", prices = {["default"] = 714.78}},
    ["rbxassetid://3486907555"] = {name = "Dragon Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779349"] = {name = "Duck Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046102"] = {name = "Easter Bunny Plush", prices = {["default"] = 23.62}},
    ["rbxassetid://1555803323"] = {name = "Egg Rattle", prices = {["default"] = 3.66}},
    ["rbxassetid://2408051109"] = {name = "Elephant Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://4470750254"] = {name = "Elf Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://2657668953"] = {name = "Elf Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://5882028408"] = {name = "Eyeball Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035763"] = {name = "Fancy Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052395"] = {name = "Fancy Umbrella", prices = {["default"] = 2.63}},
    ["rbxassetid://3009779377"] = {name = "Flower Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291815"] = {name = "Flying Broomstick", prices = {["default"] = 3941.33}},
    ["rbxassetid://3454109803"] = {name = "Football Throw Toy", prices = {["default"] = 52.43}},
    ["rbxassetid://7368042855"] = {name = "Galaxy Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749638"] = {name = "Gift Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://1310513344"] = {name = "Glider", prices = {["default"] = 36.75}},
    ["rbxassetid://6936627177"] = {name = "Golden Maned Unicorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3142180004"] = {name = "Grappling Hook", prices = {["default"] = 2.63}},
    ["rbxassetid://3486907282"] = {name = "Griffin Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://1419098937"] = {name = "Heart Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://1419099271"] = {name = "Heart Plushie", prices = {["default"] = 3.92}},
    ["rbxassetid://2848331436"] = {name = "Heart Rattle", prices = {["default"] = 104.83}},
    ["rbxassetid://2657670910"] = {name = "Horse Plush", prices = {["default"] = 2.71}},
    ["rbxassetid://3818347838"] = {name = "Hotdog Stand", prices = {["default"] = 7.88}},
    ["rbxassetid://4470749277"] = {name = "Ice Club Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779419"] = {name = "Ice Cream Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4361546643"] = {name = "Ice Cream Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749342"] = {name = "Ice Pick Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052390"] = {name = "Inflatable Sword", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051119"] = {name = "Jackhammer", prices = {["default"] = 2.63}},
    ["rbxassetid://3486908136"] = {name = "Kangaroo Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4822522509"] = {name = "Lavender Bundle", prices = {["default"] = 2.1}},
    ["rbxassetid://3523677453"] = {name = "Lemonade Stand", prices = {["default"] = 2.9}},
    ["rbxassetid://6475613071"] = {name = "Lime Slice Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051107"] = {name = "Llama Plush", prices = {["default"] = 14.44}},
    ["rbxassetid://4661940658"] = {name = "Magic House Door", prices = {["default"] = 14.42}},
    ["rbxassetid://3009779472"] = {name = "Marsh Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779496"] = {name = "Marsh Plush", prices = {["default"] = 2.6}},
    ["rbxassetid://5057099190"] = {name = "Monkey Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099046"] = {name = "Monkey Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670913"] = {name = "Noob Balloon", prices = {["default"] = 2.41}},
    ["rbxassetid://3009779607"] = {name = "Octopus Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749788"] = {name = "Ornament Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://7368034465"] = {name = "Pink Cat Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544972"] = {name = "Plunger Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051114"] = {name = "Puppy Plush", prices = {["default"] = 26.25}},
    ["rbxassetid://3082046011"] = {name = "Rabbit Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://2408055079"] = {name = "Rainbow Wand", prices = {["default"] = 5.24}},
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
    ["rbxassetid://2408052387"] = {name = "Squid Plush", prices = {["default"] = 3.94}},
    ["rbxassetid://5061468930"] = {name = "Staff Ingredient", prices = {["default"] = 9.18}},
    ["rbxassetid://6768659222"] = {name = "Standard Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055085"] = {name = "Starpower Wand", prices = {["default"] = 15.94}},
    ["rbxassetid://3009779638"] = {name = "Telescope Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4710374217"] = {name = "Tennis Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4464390422"] = {name = "Turkey Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://3977264097"] = {name = "Unicorn Leash", prices = {["default"] = 5.25}},
    ["rbxassetid://3570154347"] = {name = "Unicorn Plush", prices = {["default"] = 210}},
    ["rbxassetid://2408055086"] = {name = "Wooden Pogo", prices = {["default"] = 6.57}},
    ["rbxassetid://4155284126"] = {name = "Zombie Buffalo Plush", prices = {["default"] = 18.35}},
    ["rbxassetid://4880426741"] = {name = "Adventurer's Hood", prices = {["default"] = 3.54}},
    ["rbxassetid://4880426585"] = {name = "Adventurer's Sword", prices = {["default"] = 11.81}},
    ["rbxassetid://5726048254"] = {name = "Amber Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973461"] = {name = "Angel Wings", prices = {["default"] = 1181.23}},
    ["rbxassetid://6380734633"] = {name = "Antenna", prices = {["default"] = 2.1}},
    ["rbxassetid://4849972567"] = {name = "Aviators", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973554"] = {name = "Bat Wings", prices = {["default"] = 30.83}},
    ["rbxassetid://6380843886"] = {name = "Bee Hive", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734557"] = {name = "Bee Wings", prices = {["default"] = 7.77}},
    ["rbxassetid://4849973352"] = {name = "Beret", prices = {["default"] = 2.1}},
    ["rbxassetid://5881347869"] = {name = "Bewitched Hat", prices = {["default"] = 3.61}},
    ["rbxassetid://5415514537"] = {name = "Black 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415514707"] = {name = "Black Boots", prices = {["default"] = 21.66}},
    ["rbxassetid://5415514845"] = {name = "Black Cozy Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515017"] = {name = "Black Designer Backpack", prices = {["default"] = 12.69}},
    ["rbxassetid://4849975075"] = {name = "Black Fedora", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515284"] = {name = "Black Hightops", prices = {["default"] = 8.58}},
    ["rbxassetid://5415515507"] = {name = "Black Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426690"] = {name = "Black Scarf", prices = {["default"] = 12.48}},
    ["rbxassetid://5415515653"] = {name = "Black Sneakers", prices = {["default"] = 3.94}},
    ["rbxassetid://5444594385"] = {name = "Blue Butterfly Wings", prices = {["default"] = 23.37}},
    ["rbxassetid://4849980085"] = {name = "Blue Cat Ear Headphones", prices = {["default"] = 13.64}},
    ["rbxassetid://5415515800"] = {name = "Blue Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048365"] = {name = "Bone Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426624"] = {name = "Briefcase", prices = {["default"] = 2.1}},
    ["rbxassetid://6706595341"] = {name = "Bunny Ear Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975457"] = {name = "Buttoned Ushanka", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978837"] = {name = "Buzz Off! Skateboard", prices = {["default"] = 5.16}},
    ["rbxassetid://5415516304"] = {name = "Cassette", prices = {["default"] = 3.59}},
    ["rbxassetid://4849975557"] = {name = "Chef Hat", prices = {["default"] = 20.96}},
    ["rbxassetid://6380734302"] = {name = "Cherry Earrings", prices = {["default"] = 4.87}},
    ["rbxassetid://6706591422"] = {name = "Chick Backpack", prices = {["default"] = 2.63}},
    ["rbxassetid://6706592723"] = {name = "Chick Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975633"] = {name = "Chicken Hat", prices = {["default"] = 17.05}},
    ["rbxassetid://4849972658"] = {name = "Clout Goggles", prices = {["default"] = 3.92}},
    ["rbxassetid://4849975702"] = {name = "Conductor Hat", prices = {["default"] = 7.83}},
    ["rbxassetid://4936545219"] = {name = "Cutlass", prices = {["default"] = 3.87}},
    ["rbxassetid://4849972740"] = {name = "Cyborg Shades", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037745"] = {name = "Daisy Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7601648534"] = {name = "Eco Blue Reusable Bottle Backpack", prices = {["default"] = 2.63}},
    ["rbxassetid://7542826699"] = {name = "Eco Blue Solar Panel Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810947"] = {name = "Eco Brown Branch Headphones", prices = {["default"] = 5.13}},
    ["rbxassetid://7542815049"] = {name = "Eco Brown Hiking Backpack", prices = {["default"] = 69.55}},
    ["rbxassetid://7542816175"] = {name = "Eco Green Leaf Afro", prices = {["default"] = 2.1}},
    ["rbxassetid://7542816369"] = {name = "Eco Green Leaf Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810810"] = {name = "Eco Orange Leaf Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542820583"] = {name = "Eco Orange Maple Cape", prices = {["default"] = 5.96}},
    ["rbxassetid://7542810709"] = {name = "Eco Orange Maple Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542817978"] = {name = "Eco Orange Maple Leaf Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://7542823324"] = {name = "Eco Orange Pumpkin Eyepatch", prices = {["default"] = 4.08}},
    ["rbxassetid://7542824283"] = {name = "Eco Orange Pumpkin Pie Wings", prices = {["default"] = 61.69}},
    ["rbxassetid://7542813412"] = {name = "Eco Red Cranberry Branch Wings", prices = {["default"] = 17.05}},
    ["rbxassetid://7542821672"] = {name = "Eco Red Mushroom Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://6706593596"] = {name = "Egg Barrette", prices = {["default"] = 2.1}},
    ["rbxassetid://6706594347"] = {name = "Egg Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4850383048"] = {name = "Elf Hat", prices = {["default"] = 19.28}},
    ["rbxassetid://4849976006"] = {name = "Explorer Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://6060998776"] = {name = "Festive Tree Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278462"] = {name = "Firey Aura", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979365"] = {name = "First Aid Bag", prices = {["default"] = 2.1}},
    ["rbxassetid://6437127230"] = {name = "Flower Collar", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734218"] = {name = "Flower Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://5415517076"] = {name = "Flowery Hair Bow", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048455"] = {name = "Forgotten Flower", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734014"] = {name = "Froggy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://6060998635"] = {name = "Fur Boots", prices = {["default"] = 2.37}},
    ["rbxassetid://5415517473"] = {name = "Gold Chain", prices = {["default"] = 104.56}},
    ["rbxassetid://5415517604"] = {name = "Gold Circle Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://5415517745"] = {name = "Gold Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979471"] = {name = "Golden Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730894"] = {name = "Goth Shoes", prices = {["default"] = 106.31}},
    ["rbxassetid://4849976420"] = {name = "Green Lotus", prices = {["default"] = 8.74}},
    ["rbxassetid://7368039312"] = {name = "Growing Flower Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4489907389"] = {name = "Halo", prices = {["default"] = 1684.58}},
    ["rbxassetid://5444594659"] = {name = "Handheld", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976512"] = {name = "Head Chef", prices = {["default"] = 115.5}},
    ["rbxassetid://5067924536"] = {name = "Head Tie", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037642"] = {name = "Headband", prices = {["default"] = 6.57}},
    ["rbxassetid://4849979572"] = {name = "Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521592"] = {name = "Hoop Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991420"] = {name = "Ice Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991330"] = {name = "Ice Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991245"] = {name = "Ice Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973617"] = {name = "Jade Moth Wings", prices = {["default"] = 27.57}},
    ["rbxassetid://4849979214"] = {name = "Jeff's Nametag", prices = {["default"] = 72.17}},
    ["rbxassetid://5415517859"] = {name = "Jetpack", prices = {["default"] = 2.5}},
    ["rbxassetid://5067924626"] = {name = "Kitsune Mask", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973992"] = {name = "Lavender Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730364"] = {name = "Leaf Wings", prices = {["default"] = 3.91}},
    ["rbxassetid://6380730271"] = {name = "Leprechaun Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278902"] = {name = "Luggage", prices = {["default"] = 2.1}},
    ["rbxassetid://5067924890"] = {name = "Monkey King Crown", prices = {["default"] = 60.02}},
    ["rbxassetid://4849977086"] = {name = "Monocle", prices = {["default"] = 6.88}},
    ["rbxassetid://4849979887"] = {name = "Moon Tome", prices = {["default"] = 3.91}},
    ["rbxassetid://4849976759"] = {name = "Morion", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048545"] = {name = "Nautilus Shell Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976912"] = {name = "Ninja Headband", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037449"] = {name = "Orange Backpack", prices = {["default"] = 15.59}},
    ["rbxassetid://6380727237"] = {name = "Orange Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977244"] = {name = "Party Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://5415523249"] = {name = "Pearl Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727177"] = {name = "Picnic Basket", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518324"] = {name = "Pink 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518474"] = {name = "Pink Boots", prices = {["default"] = 5.92}},
    ["rbxassetid://5444594884"] = {name = "Pink Butterfly Wings", prices = {["default"] = 3.86}},
    ["rbxassetid://4849979637"] = {name = "Pink Cat Ear Headphones", prices = {["default"] = 44.63}},
    ["rbxassetid://5415518613"] = {name = "Pink Designer Backpack", prices = {["default"] = 5.12}},
    ["rbxassetid://4849972826"] = {name = "Pink Heart Glasses", prices = {["default"] = 74.21}},
    ["rbxassetid://5457768184"] = {name = "Pink Hightops", prices = {["default"] = 4.59}},
    ["rbxassetid://5415518811"] = {name = "Pink Instant Camera", prices = {["default"] = 7.33}},
    ["rbxassetid://4849977427"] = {name = "Pink Lotus", prices = {["default"] = 2.1}},
    ["rbxassetid://5415520296"] = {name = "Pink Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977514"] = {name = "Pirate Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://5444711861"] = {name = "Platinum Tiara", prices = {["default"] = 14.43}},
    ["rbxassetid://4849977607"] = {name = "Propeller Hat", prices = {["default"] = 118.12}},
    ["rbxassetid://4849972928"] = {name = "Purple Heart Glasses", prices = {["default"] = 7.8}},
    ["rbxassetid://6380727007"] = {name = "Purple Masquerade Mask", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977695"] = {name = "Purple Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037362"] = {name = "Rain Boots", prices = {["default"] = 69.51}},
    ["rbxassetid://5415520831"] = {name = "Rain Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://7498079214"] = {name = "RB Battles Trophy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977830"] = {name = "Red Beanie", prices = {["default"] = 2.1}},
    ["rbxassetid://6380847814"] = {name = "Red Masquerade Mask", prices = {["default"] = 3.61}},
    ["rbxassetid://5415520972"] = {name = "Red Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521183"] = {name = "Red Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973276"] = {name = "Reindeer Antlers", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495361"] = {name = "Respectful Mustache", prices = {["default"] = 78.69}},
    ["rbxassetid://8151013513"] = {name = "RGB Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978102"] = {name = "Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://4850382817"] = {name = "Santa Hat", prices = {["default"] = 92.17}},
    ["rbxassetid://5881348094"] = {name = "Scythe", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278537"] = {name = "Shadow Aura", prices = {["default"] = 26.25}},
    ["rbxassetid://4849980009"] = {name = "Shadow Shuriken", prices = {["default"] = 39.38}},
    ["rbxassetid://4849973681"] = {name = "Shadow Wings", prices = {["default"] = 110.25}},
    ["rbxassetid://4849973100"] = {name = "Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521379"] = {name = "Silver Chain", prices = {["default"] = 2.1}},
    ["rbxassetid://4849974099"] = {name = "Skeleton Shell", prices = {["default"] = 2.63}},
    ["rbxassetid://4849974434"] = {name = "Spike Collar", prices = {["default"] = 23.61}},
    ["rbxassetid://6380723429"] = {name = "Strawberry Hat", prices = {["default"] = 61.69}},
    ["rbxassetid://4849975162"] = {name = "Sun Tome", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976090"] = {name = "Sushi Skateboard", prices = {["default"] = 62.99}},
    ["rbxassetid://4849976985"] = {name = "Turtle Shell", prices = {["default"] = 5.25}},
    ["rbxassetid://4849978035"] = {name = "Watermelon Backpack", prices = {["default"] = 4.45}},
    ["rbxassetid://5415522533"] = {name = "White Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979019"] = {name = "Windup Key", prices = {["default"] = 8.16}},
    ["rbxassetid://4849977314"] = {name = "Witch Hat", prices = {["default"] = 3.28}},
    ["rbxassetid://4849978608"] = {name = "Wizard Hat", prices = {["default"] = 2.63}},
    ["rbxassetid://5415522859"] = {name = "Yellow Designer Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://5415522973"] = {name = "Yellow Instant Camera", prices = {["default"] = 15.75}},
    ["rbxassetid://5415523115"] = {name = "Yellow Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277758"] = {name = "Airplane Stroller", prices = {["default"] = 30.01}},
    ["rbxassetid://2657667120"] = {name = "Baby Basket Stroller", prices = {["default"] = 39.38}},
    ["rbxassetid://2761277454"] = {name = "Balloon Stroller", prices = {["default"] = 3.93}},
    ["rbxassetid://3009779202"] = {name = "Banana Stroller", prices = {["default"] = 3.92}},
    ["rbxassetid://3082046286"] = {name = "Bunny Stroller", prices = {["default"] = 28.34}},
    ["rbxassetid://3009779260"] = {name = "Cannon Stroller", prices = {["default"] = 7.86}},
    ["rbxassetid://3269748269"] = {name = "Car Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6475616233"] = {name = "Catapult Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248341"] = {name = "Cauldron Stroller", prices = {["default"] = 10.48}},
    ["rbxassetid://2408051111"] = {name = "Cradle Stroller", prices = {["default"] = 183.73}},
    ["rbxassetid://4361544460"] = {name = "Crate Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3486905775"] = {name = "Dog House Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1408016951"] = {name = "Double Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1406692267"] = {name = "Droplet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277656"] = {name = "Duck Stroller", prices = {["default"] = 52.5}},
    ["rbxassetid://3082046174"] = {name = "Easter Egg Stroller", prices = {["default"] = 72.17}},
    ["rbxassetid://2761277703"] = {name = "Egg Stroller", prices = {["default"] = 1812.7}},
    ["rbxassetid://4822522123"] = {name = "Flower Stroller", prices = {["default"] = 16.09}},
    ["rbxassetid://3009779395"] = {name = "French Fries Stroller", prices = {["default"] = 6.55}},
    ["rbxassetid://3082046130"] = {name = "Half Egg Stroller", prices = {["default"] = 39.25}},
    ["rbxassetid://3486906113"] = {name = "Hatched Egg Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2848462165"] = {name = "Heart Stroller", prices = {["default"] = 332.68}},
    ["rbxassetid://6475613319"] = {name = "High Heel Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6967530077"] = {name = "Hover Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670917"] = {name = "Ice Cream Stroller", prices = {["default"] = 28.75}},
    ["rbxassetid://3486906383"] = {name = "Kangaroo Stroller", prices = {["default"] = 6.38}},
    ["rbxassetid://7368046225"] = {name = "Lunar Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936630605"] = {name = "Magic Carpet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936629525"] = {name = "Magic Moon Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6309085791"] = {name = "Palanquin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936631399"] = {name = "Pelican Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670918"] = {name = "Pizza Stroller", prices = {["default"] = 23.63}},
    ["rbxassetid://3009779443"] = {name = "Popsicle Stroller", prices = {["default"] = 7.87}},
    ["rbxassetid://6936628317"] = {name = "Princess Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://5882036757"] = {name = "Pumpkin Stroller", prices = {["default"] = 3.51}},
    ["rbxassetid://2408052388"] = {name = "Quad Stroller", prices = {["default"] = 269.07}},
    ["rbxassetid://6710108407"] = {name = "Rainbow Stroller", prices = {["default"] = 117.08}},
    ["rbxassetid://4470748252"] = {name = "Reindeer Stroller", prices = {["default"] = 3.82}},
    ["rbxassetid://8526099597"] = {name = "RGB Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2981204560"] = {name = "Rocket Ship Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://13986982302"] = {name = "Shopping Cart Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936628967"] = {name = "Teacup Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2982964426"] = {name = "Throne Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671637"] = {name = "Trike Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544584"] = {name = "Triple Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277803"] = {name = "Unicorn Stroller", prices = {["default"] = 69.57}},
    ["rbxassetid://2466291803"] = {name = "Vampire Stroller", prices = {["default"] = 300.06}},
    ["rbxassetid://3066606234"] = {name = "Wheelbarrow Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://113061955717247"] = {name = "Admin Abuse Box", prices = {["default"] = 2.1}},
    ["rbxassetid://5888839551"] = {name = "Bat Box", prices = {["default"] = 61.69}},
    ["rbxassetid://4510471983"] = {name = "Golden Gift", prices = {["default"] = 998.75}},
    ["rbxassetid://5057100696"] = {name = "Monkey Box", prices = {["default"] = 157.49}},
    ["rbxassetid://6240246974"] = {name = "Ox Box", prices = {["default"] = 16.94}},
    ["rbxassetid://5067925110"] = {name = "Premium Monkey Box", prices = {["default"] = 1516.16}},
    ["rbxassetid://4621220017"] = {name = "Rat Box", prices = {["default"] = 514.38}},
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