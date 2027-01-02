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
    ["rbxassetid://137637490639925"] = {name = "Royal Mistletroll", prices = {["default"] = 315, ["Fly"] = 865.67, ["Ride"] = 378, ["Fly|Ride"] = 393.74, ["Neon"] = 9187.5, ["Neon|Ride"] = 3885, ["Neon|Fly|Ride"] = 1876.33, ["Mega|Fly|Ride"] = 9835.04}},
    ["rbxassetid://140355753768438"] = {name = "Moonbeam Peacock", prices = {["default"] = 498.75, ["Fly"] = 627.62, ["Ride"] = 430.07, ["Fly|Ride"] = 570.94, ["Neon|Ride"] = 3073.76, ["Neon|Fly|Ride"] = 2884.82}},
    ["rbxassetid://18117855573"] = {name = "Balloon Unicorn", prices = {["default"] = 6563.82, ["Ride"] = 5906.25, ["Fly|Ride"] = 5670, ["Neon|Fly|Ride"] = 27050.7, ["Mega|Fly|Ride"] = 76466.73}},
    ["rbxassetid://75782719698946"] = {name = "Red Dutch Guinea Pig", prices = {["default"] = 164.07, ["Ride"] = 202.36, ["Fly|Ride"] = 288.75, ["Neon"] = 787.5, ["Neon|Ride"] = 892.06, ["Neon|Fly|Ride"] = 630, ["Mega|Fly|Ride"] = 4764.5}},
    ["rbxassetid://5067924142"] = {name = "Albino Monkey", prices = {["default"] = 721.75, ["Ride"] = 655.6, ["Fly|Ride"] = 735, ["Neon|Ride"] = 1575, ["Neon|Fly|Ride"] = 1728.57, ["Mega|Fly|Ride"] = 6201.66}},
    ["rbxassetid://108312620331321"] = {name = "Villain Gibbon", prices = {["default"] = 7.87, ["Fly"] = 432.84, ["Ride"] = 32.82, ["Fly|Ride"] = 143.59, ["Neon"] = 33.1, ["Neon|Ride"] = 62.77, ["Neon|Fly|Ride"] = 104.9, ["Mega"] = 288.93, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 446.03}},
    ["rbxassetid://17255958862"] = {name = "Alicorn", prices = {["default"] = 2.63, ["Fly"] = 33.55, ["Ride"] = 23.06, ["Fly|Ride"] = 72.19, ["Neon"] = 16.25, ["Neon|Fly"] = 52.5, ["Neon|Ride"] = 50.67, ["Neon|Fly|Ride"] = 98.76, ["Mega"] = 111.57, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://90170598608675"] = {name = "Moonbeam Butterfly", prices = {["default"] = 126.79, ["Ride"] = 154.45, ["Fly|Ride"] = 294.34, ["Neon"] = 603.17, ["Neon|Ride"] = 1578.75, ["Neon|Fly|Ride"] = 649.26, ["Mega"] = 1876.33, ["Mega|Fly|Ride"] = 1253.05}},
    ["rbxassetid://7126722445"] = {name = "Goldhorn", prices = {["default"] = 29.23, ["Fly"] = 154.43, ["Ride"] = 37, ["Fly|Ride"] = 94.16, ["Neon"] = 288.93, ["Neon|Ride"] = 183.75, ["Neon|Fly|Ride"] = 231.51, ["Mega"] = 973.88, ["Mega|Ride"] = 707.44, ["Mega|Fly|Ride"] = 921.94}},
    ["rbxassetid://13186021971"] = {name = "Cuddly Candle", prices = {["default"] = 28.14, ["Fly"] = 38.98, ["Ride"] = 26.33, ["Fly|Ride"] = 65.62, ["Neon"] = 288.93, ["Neon|Ride"] = 87.94, ["Neon|Fly|Ride"] = 177.19, ["Mega|Ride"] = 584.34, ["Mega|Fly|Ride"] = 561.61}},
    ["rbxassetid://14146196672"] = {name = "Gargoyle", prices = {["default"] = 31.14, ["Fly"] = 404.72, ["Ride"] = 47.61, ["Fly|Ride"] = 101.73, ["Neon"] = 243.48, ["Neon|Fly"] = 345.77, ["Neon|Ride"] = 280.27, ["Neon|Fly|Ride"] = 307.74, ["Mega|Fly|Ride"] = 937.81}},
    ["rbxassetid://129762233626342"] = {name = "Royal Moon Egg", prices = {["default"] = 71.44}},
    ["rbxassetid://89693546199400"] = {name = "Cupid Dragon", prices = {["default"] = 376.32, ["Fly"] = 505.35, ["Ride"] = 446.25, ["Fly|Ride"] = 393.75, ["Neon|Fly|Ride"] = 1155, ["Mega|Ride"] = 5071.05, ["Mega|Fly|Ride"] = 4804.41}},
    ["rbxassetid://8665606875"] = {name = "Dancing Dragon", prices = {["default"] = 122.22, ["Fly"] = 157.5, ["Ride"] = 111.56, ["Fly|Ride"] = 144.38, ["Neon|Ride"] = 634.1, ["Neon|Fly|Ride"] = 593.14, ["Mega|Fly|Ride"] = 1947.74}},
    ["rbxassetid://110411427278536"] = {name = "Huntsman Robin", prices = {["default"] = 2.1, ["Ride"] = 69.57, ["Neon"] = 10.5, ["Neon|Ride"] = 58.45, ["Mega"] = 91.88, ["Mega|Fly|Ride"] = 381.51}},
    ["rbxassetid://10925517718"] = {name = "Lava Dragon", prices = {["default"] = 122.19, ["Fly"] = 150.43, ["Ride"] = 131.23, ["Fly|Ride"] = 150.94, ["Neon"] = 562.17, ["Neon|Fly|Ride"] = 439.69, ["Mega|Fly|Ride"] = 1771.87}},
    ["rbxassetid://4797806482"] = {name = "Diamond Griffin", prices = {["default"] = 2.1, ["Fly"] = 30.9, ["Ride"] = 20.56, ["Fly|Ride"] = 43.32, ["Neon"] = 17.04, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 62.26, ["Neon|Fly|Ride"] = 111.57, ["Mega"] = 1019.82, ["Mega|Ride"] = 283.5, ["Mega|Fly|Ride"] = 292.92}},
    ["rbxassetid://122648024705835"] = {name = "Scarebear", prices = {["default"] = 32.82, ["Ride"] = 53.76, ["Fly|Ride"] = 115.5, ["Neon"] = 158, ["Neon|Ride"] = 133.11, ["Neon|Fly|Ride"] = 285.68, ["Mega"] = 876.5, ["Mega|Ride"] = 1019.82, ["Mega|Fly|Ride"] = 721.88}},
    ["rbxassetid://13104102169"] = {name = "Danger Egg", prices = {["default"] = 50.92}},
    ["rbxassetid://133163961974577"] = {name = "2D Doggy", prices = {["default"] = 64.31, ["Ride"] = 131.25, ["Fly|Ride"] = 721.75, ["Neon"] = 249.38, ["Neon|Fly"] = 432.84, ["Neon|Ride"] = 404.72, ["Mega|Fly|Ride"] = 3073.76}},
    ["rbxassetid://126071806166898"] = {name = "Evil Chick", prices = {["default"] = 8.88, ["Ride"] = 28.88, ["Fly|Ride"] = 170.63, ["Neon"] = 52.5, ["Neon|Ride"] = 76.08, ["Neon|Fly|Ride"] = 276.63, ["Mega"] = 874.33, ["Mega|Ride"] = 472.88, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://5721843247"] = {name = "Dodo", prices = {["default"] = 30.98, ["Fly"] = 140.44, ["Ride"] = 64.99, ["Fly|Ride"] = 119.6, ["Neon"] = 505.35, ["Neon|Ride"] = 279.2, ["Neon|Fly|Ride"] = 310.56, ["Mega"] = 1647.69, ["Mega|Ride"] = 1844.04, ["Mega|Fly|Ride"] = 916.13}},
    ["rbxassetid://119640582603552"] = {name = "Violet Butterfly", prices = {["default"] = 47.64, ["Ride"] = 57.18, ["Fly|Ride"] = 188.29, ["Neon"] = 245.65, ["Neon|Fly"] = 1154.58, ["Neon|Ride"] = 273.97, ["Neon|Fly|Ride"] = 375.5, ["Mega"] = 953.32, ["Mega|Ride"] = 4328.29, ["Mega|Fly|Ride"] = 1147.01}},
    ["rbxassetid://16088264958"] = {name = "Volcanic Rhino", prices = {["default"] = 29.23, ["Ride"] = 30.19, ["Fly|Ride"] = 98.68, ["Neon"] = 140.39, ["Neon|Ride"] = 332.07, ["Neon|Fly|Ride"] = 288.93, ["Mega"] = 1207.92, ["Mega|Ride"] = 1082.08, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://75251818654427"] = {name = "Apple Owl", prices = {["default"] = 44.3, ["Fly"] = 72.52, ["Ride"] = 78.75, ["Neon"] = 144.12, ["Neon|Fly"] = 1154.58, ["Neon|Ride"] = 166.31, ["Neon|Fly|Ride"] = 288.93, ["Mega|Ride"] = 3174.82, ["Mega|Fly|Ride"] = 819.62}},
    ["rbxassetid://3181727433"] = {name = "Dragon", prices = {["default"] = 3.92, ["Fly"] = 21.48, ["Ride"] = 19.69, ["Fly|Ride"] = 45.47, ["Neon"] = 30.44, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 37.91, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 141.75, ["Mega|Fly"] = 236.25, ["Mega|Ride"] = 220.79, ["Mega|Fly|Ride"] = 225.75}},
    ["rbxassetid://121496682360324"] = {name = "Sugar Axolotl", prices = {["default"] = 288.91, ["Fly"] = 459.38, ["Ride"] = 305.82, ["Fly|Ride"] = 362.25, ["Neon"] = 1356.94, ["Neon|Ride"] = 1584.16, ["Neon|Fly|Ride"] = 1229.64, ["Mega"] = 10820.72, ["Mega|Fly|Ride"] = 5421.94}},
    ["rbxassetid://11694854226"] = {name = "Shetland Pony Light Brown", prices = {["default"] = 15.28, ["Ride"] = 26.24, ["Fly|Ride"] = 91.88, ["Neon"] = 156.19, ["Neon|Ride"] = 227.07}},
    ["rbxassetid://4797806957"] = {name = "Golden Unicorn", prices = {["default"] = 7.39, ["Fly"] = 36.75, ["Ride"] = 21.66, ["Fly|Ride"] = 60.87, ["Neon"] = 52.5, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 128.61, ["Mega"] = 288.93, ["Mega|Ride"] = 458.72, ["Mega|Fly|Ride"] = 485.87}},
    ["rbxassetid://110822620060051"] = {name = "Frost Phoenix", prices = {["default"] = 63, ["Fly"] = 85.32, ["Ride"] = 60.73, ["Fly|Ride"] = 128.78, ["Neon"] = 170.63, ["Neon|Ride"] = 243.23, ["Neon|Fly|Ride"] = 296.97, ["Mega|Ride"] = 1181.25, ["Mega|Fly|Ride"] = 1441.33}},
    ["rbxassetid://13894724323"] = {name = "Billy Goat", prices = {["default"] = 15.02, ["Fly"] = 32.48, ["Ride"] = 28.88, ["Fly|Ride"] = 92.25, ["Neon"] = 72.21, ["Neon|Ride"] = 85.31, ["Neon|Fly|Ride"] = 108.23, ["Mega"] = 1575}},
    ["rbxassetid://123037843357105"] = {name = "Glormy Leo", prices = {["default"] = 196.35, ["Fly"] = 262.5, ["Ride"] = 225.08, ["Fly|Ride"] = 287.84, ["Neon"] = 567, ["Neon|Ride"] = 609.2, ["Neon|Fly|Ride"] = 643.13, ["Mega"] = 6492.44, ["Mega|Fly|Ride"] = 2590.49}},
    ["rbxassetid://12479078933"] = {name = "Southeast Asia Egg", prices = {["default"] = 29.27}},
    ["rbxassetid://122739780018633"] = {name = "Quetzalcoatl", prices = {["default"] = 2.63, ["Fly"] = 24.36, ["Ride"] = 19.36, ["Fly|Ride"] = 53.82, ["Neon"] = 14.44, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 49.14, ["Neon|Fly|Ride"] = 145.68, ["Mega"] = 137.6, ["Mega|Fly"] = 141.75, ["Mega|Ride"] = 126, ["Mega|Fly|Ride"] = 284.82}},
    ["rbxassetid://70953296065239"] = {name = "Frostbite Bear", prices = {["default"] = 242.82, ["Fly"] = 432.84, ["Ride"] = 319.23, ["Fly|Ride"] = 361.96, ["Neon"] = 1383.03, ["Neon|Ride"] = 1246.88, ["Neon|Fly|Ride"] = 1566.85, ["Mega|Ride"] = 51862.93, ["Mega|Fly|Ride"] = 4473.3}},
    ["rbxassetid://14978701948"] = {name = "Scarecrow Crow", prices = {["default"] = 8.4, ["Fly"] = 57.64, ["Ride"] = 19.69, ["Fly|Ride"] = 79.62, ["Neon"] = 108.23, ["Neon|Fly"] = 72.52, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 145.02, ["Mega"] = 648.38, ["Mega|Fly"] = 1076.46, ["Mega|Ride"] = 577.85, ["Mega|Fly|Ride"] = 513.21}},
    ["rbxassetid://11191341630"] = {name = "Jousting Horse", prices = {["default"] = 184.59, ["Ride"] = 118.13, ["Fly|Ride"] = 160.16, ["Neon"] = 792.09, ["Neon|Ride"] = 467.25, ["Neon|Fly|Ride"] = 586.17, ["Mega|Ride"] = 6074.25, ["Mega|Fly|Ride"] = 2053.66}},
    ["rbxassetid://76801905892592"] = {name = "Royal Aztec Egg", prices = {["default"] = 43.3}},
    ["rbxassetid://98801943598121"] = {name = "Priceless Shrimp", prices = {["default"] = 15.75, ["Ride"] = 65.63, ["Fly|Ride"] = 262.5, ["Neon"] = 78.75, ["Neon|Ride"] = 209.93, ["Neon|Fly|Ride"] = 432.84, ["Mega"] = 704.26, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 768.74}},
    ["rbxassetid://95214789806437"] = {name = "Aztec Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://18515755354"] = {name = "Cheetah", prices = {["default"] = 319.23, ["Ride"] = 281.35, ["Fly|Ride"] = 288.93, ["Neon"] = 799.66, ["Neon|Ride"] = 1010.67, ["Neon|Fly|Ride"] = 1297.42, ["Mega|Fly|Ride"] = 4327.22}},
    ["rbxassetid://18117855114"] = {name = "Corn Doggo", prices = {["default"] = 157.5, ["Ride"] = 212.16, ["Fly|Ride"] = 278.25, ["Neon"] = 865.67, ["Neon|Ride"] = 465.64, ["Neon|Fly|Ride"] = 582.75, ["Mega"] = 1622.04, ["Mega|Ride"] = 1443.5, ["Mega|Fly|Ride"] = 1509.38}},
    ["rbxassetid://8972175010"] = {name = "Woodland Egg", prices = {["default"] = 66.12}},
    ["rbxassetid://3710823011"] = {name = "Golden Penguin", prices = {["default"] = 61.69, ["Fly"] = 92.22, ["Ride"] = 56.02, ["Fly|Ride"] = 81.84, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 391.13, ["Mega"] = 4328.29, ["Mega|Fly|Ride"] = 1447.69}},
    ["rbxassetid://136490701345923"] = {name = "Glormy Crab", prices = {["default"] = 4.92, ["Fly"] = 52.71, ["Ride"] = 31.14, ["Fly|Ride"] = 123.33, ["Neon"] = 19.46, ["Neon|Fly"] = 202.36, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 215.34, ["Mega"] = 115.71, ["Mega|Fly"] = 376.88, ["Mega|Fly|Ride"] = 698.25}},
    ["rbxassetid://14782580581"] = {name = "Vampire Dragon", prices = {["default"] = 313.69, ["Fly"] = 393.75, ["Ride"] = 337.38, ["Fly|Ride"] = 384.56, ["Neon|Ride"] = 1583.56, ["Neon|Fly|Ride"] = 1500.84, ["Mega|Fly|Ride"] = 4946.82}},
    ["rbxassetid://88405494856204"] = {name = "Solaris", prices = {["default"] = 51.86, ["Fly"] = 101.73, ["Ride"] = 77.44, ["Fly|Ride"] = 120.04, ["Neon"] = 432.84, ["Neon|Ride"] = 307.74, ["Neon|Fly|Ride"] = 315, ["Mega"] = 1618.8, ["Mega|Fly|Ride"] = 1842.79}},
    ["rbxassetid://84468510887759"] = {name = "Orchid Butterfly", prices = {["default"] = 2581.69, ["Ride"] = 2706.11, ["Fly|Ride"] = 2362.5, ["Neon"] = 15367.57, ["Neon|Fly|Ride"] = 11398.55}},
    ["rbxassetid://11109286837"] = {name = "Lava Wolf", prices = {["default"] = 31.92, ["Fly"] = 231.58, ["Ride"] = 45.94, ["Fly|Ride"] = 92.22, ["Neon"] = 247.68, ["Neon|Ride"] = 302.99, ["Neon|Fly|Ride"] = 319.23, ["Mega"] = 1947.74, ["Mega|Ride"] = 1298.5, ["Mega|Fly|Ride"] = 1271.43}},
    ["rbxassetid://12403863809"] = {name = "Albino Gorilla", prices = {["default"] = 99.45, ["Ride"] = 100.35, ["Fly|Ride"] = 137.44, ["Neon"] = 656.25, ["Neon|Ride"] = 461.02, ["Neon|Fly|Ride"] = 649.26, ["Mega"] = 6492.44, ["Mega|Fly|Ride"] = 1537.46}},
    ["rbxassetid://6060988121"] = {name = "Snow Owl", prices = {["default"] = 24.18, ["Fly"] = 39.38, ["Ride"] = 40.69, ["Fly|Ride"] = 101.73, ["Neon"] = 170.58, ["Neon|Ride"] = 127.32, ["Neon|Fly|Ride"] = 204.75, ["Mega"] = 846.57, ["Mega|Ride"] = 757.46, ["Mega|Fly|Ride"] = 553.88}},
    ["rbxassetid://112630556645658"] = {name = "Moon Egg", prices = {["default"] = 10.82}},
    ["rbxassetid://10357473556"] = {name = "Golden Chow-Chow", prices = {["default"] = 77.99, ["Ride"] = 85.32, ["Fly|Ride"] = 98.43, ["Neon"] = 383.07, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 431.76}},
    ["rbxassetid://5721843384"] = {name = "Fossil Egg", prices = {["default"] = 43.29}},
    ["rbxassetid://92775688228060"] = {name = "Papa Moose", prices = {["default"] = 189, ["Ride"] = 258.63, ["Fly|Ride"] = 276.63, ["Neon"] = 1010.67, ["Mega|Fly|Ride"] = 5762.56}},
    ["rbxassetid://12479991588"] = {name = "Frost Unicorn", prices = {["default"] = 581.53, ["Fly"] = 769.37, ["Ride"] = 528.94, ["Fly|Ride"] = 550.71, ["Neon|Fly|Ride"] = 1878.19, ["Mega|Fly|Ride"] = 5678.73}},
    ["rbxassetid://9661880325"] = {name = "Zodiac Minion Egg", prices = {["default"] = 6.56}},
    ["rbxassetid://7126719832"] = {name = "Phoenix", prices = {["default"] = 28.34, ["Fly"] = 42.3, ["Ride"] = 41.99, ["Fly|Ride"] = 66.45, ["Neon"] = 274.86, ["Neon|Fly"] = 288.93, ["Neon|Ride"] = 159, ["Neon|Fly|Ride"] = 179.27, ["Mega|Ride"] = 851.82, ["Mega|Fly|Ride"] = 865.67}},
    ["rbxassetid://119386690822810"] = {name = "Royal Fairytale Egg", prices = {["default"] = 10.18}},
    ["rbxassetid://4440866299"] = {name = "Crow", prices = {["default"] = 6150.38, ["Fly"] = 5578.13, ["Ride"] = 7214.19, ["Fly|Ride"] = 5540.07, ["Neon|Fly|Ride"] = 10500, ["Mega|Fly|Ride"] = 40473.57}},
    ["rbxassetid://4797806531"] = {name = "Diamond Unicorn", prices = {["default"] = 11.8, ["Ride"] = 26.25, ["Fly|Ride"] = 52.5, ["Neon"] = 108.42, ["Neon|Ride"] = 107.63, ["Neon|Fly|Ride"] = 239.38, ["Mega"] = 682.29, ["Mega|Ride"] = 1050, ["Mega|Fly|Ride"] = 578.39}},
    ["rbxassetid://88817325500927"] = {name = "Kraken", prices = {["default"] = 11.74, ["Fly"] = 81.17, ["Ride"] = 36.81, ["Fly|Ride"] = 105.6, ["Neon"] = 106.07, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 865.67, ["Mega|Ride"] = 418.79, ["Mega|Fly|Ride"] = 560.53}},
    ["rbxassetid://9490243442"] = {name = "Diamond King Penguin", prices = {["default"] = 144.37, ["Ride"] = 101.07, ["Fly|Ride"] = 186.14, ["Neon|Ride"] = 1154.58, ["Neon|Fly|Ride"] = 1537.46}},
    ["rbxassetid://107787284008278"] = {name = "Primal Kaijunior", prices = {["default"] = 10.6, ["Ride"] = 36.81, ["Fly|Ride"] = 129.87, ["Neon"] = 81.17, ["Neon|Ride"] = 123.33, ["Mega"] = 1154.58, ["Mega|Ride"] = 768.74, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://4506837037"] = {name = "Arctic Reindeer", prices = {["default"] = 1890, ["Fly"] = 2185.79, ["Ride"] = 2248.32, ["Fly|Ride"] = 1899.19, ["Neon|Fly|Ride"] = 4003.13, ["Mega|Fly|Ride"] = 10368.75}},
    ["rbxassetid://4184878149"] = {name = "Bat Dragon", prices = {["default"] = 35344.01, ["Fly"] = 33499.99, ["Ride"] = 30187.5, ["Fly|Ride"] = 23231.25, ["Neon|Ride"] = 65625, ["Neon|Fly|Ride"] = 56437.5, ["Mega"] = 210000, ["Mega|Fly|Ride"] = 208989.13}},
    ["rbxassetid://118641789458122"] = {name = "Gilded Snake", prices = {["default"] = 15.43, ["Ride"] = 37.89, ["Fly|Ride"] = 216.43, ["Neon"] = 142.73, ["Neon|Ride"] = 145.03, ["Neon|Fly|Ride"] = 295.32, ["Mega"] = 1468.69, ["Mega|Ride"] = 1115.63, ["Mega|Fly|Ride"] = 797.9}},
    ["rbxassetid://71844856693163"] = {name = "Purrowl", prices = {["default"] = 2.1, ["Fly"] = 58.45, ["Ride"] = 30.18, ["Fly|Ride"] = 106.33, ["Neon"] = 12.69, ["Neon|Ride"] = 43.3, ["Neon|Fly|Ride"] = 95.48, ["Mega"] = 91.88, ["Mega|Fly"] = 173.14, ["Mega|Ride"] = 179.49, ["Mega|Fly|Ride"] = 285.68}},
    ["rbxassetid://7195311687"] = {name = "Mythic Egg", prices = {["default"] = 21}},
    ["rbxassetid://102330087609546"] = {name = "Fire Mare", prices = {["default"] = 4.98, ["Fly"] = 30.19, ["Ride"] = 33.44, ["Fly|Ride"] = 92.22, ["Neon"] = 29.23, ["Neon|Ride"] = 56.43, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 255.02, ["Mega|Fly"] = 656.25, ["Mega|Ride"] = 326.8, ["Mega|Fly|Ride"] = 577.85}},
    ["rbxassetid://16659215347"] = {name = "Candyfloss Chick", prices = {["default"] = 1298.5, ["Ride"] = 1095.94, ["Fly|Ride"] = 1089.38, ["Neon|Fly|Ride"] = 3843.63, ["Mega"] = 12984.86, ["Mega|Fly|Ride"] = 12495.77}},
    ["rbxassetid://9281950769"] = {name = "Sugar Glider", prices = {["default"] = 1688.05, ["Ride"] = 1312.5, ["Fly|Ride"] = 1437.33, ["Neon|Fly|Ride"] = 4252.56, ["Mega|Fly|Ride"] = 15618.75}},
    ["rbxassetid://15485137935"] = {name = "Fleur De Ice", prices = {["default"] = 11.58, ["Fly"] = 402.71, ["Ride"] = 27.91, ["Fly|Ride"] = 72.56, ["Neon"] = 63.66, ["Neon|Ride"] = 71.47, ["Neon|Fly|Ride"] = 164.07, ["Mega"] = 460.37, ["Mega|Ride"] = 262.49, ["Mega|Fly|Ride"] = 577.85}},
    ["rbxassetid://6498256269"] = {name = "Ocean Egg", prices = {["default"] = 31.5}},
    ["rbxassetid://8704877940"] = {name = "Lavender Dragon", prices = {["default"] = 78.68, ["Fly"] = 101.06, ["Ride"] = 101.85, ["Fly|Ride"] = 130.4, ["Neon"] = 198.18, ["Neon|Ride"] = 346.27, ["Neon|Fly|Ride"] = 420, ["Mega|Fly|Ride"] = 2747.4}},
    ["rbxassetid://13685038182"] = {name = "Leviathan", prices = {["default"] = 76.23, ["Ride"] = 92.28, ["Fly|Ride"] = 154.45, ["Neon"] = 450.19, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 423.1, ["Mega|Fly|Ride"] = 1947.75}},
    ["rbxassetid://4797806358"] = {name = "Diamond Dragon", prices = {["default"] = 2.63, ["Fly"] = 31.5, ["Ride"] = 19.5, ["Fly|Ride"] = 41.73, ["Neon"] = 39.37, ["Neon|Ride"] = 76.79, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 577.85, ["Mega|Fly|Ride"] = 524.48}},
    ["rbxassetid://5862774327"] = {name = "Cerberus", prices = {["default"] = 59.01, ["Fly"] = 76.11, ["Ride"] = 78.05, ["Fly|Ride"] = 140.11, ["Neon|Ride"] = 230.52, ["Neon|Fly|Ride"] = 315, ["Mega|Fly|Ride"] = 984.38}},
    ["rbxassetid://74012786571707"] = {name = "Three Blind Mice", prices = {["default"] = 2.1, ["Ride"] = 34.12, ["Neon"] = 31.5, ["Neon|Ride"] = 142.93, ["Neon|Fly|Ride"] = 211.53, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 476.13}},
    ["rbxassetid://15931348363"] = {name = "Criosphinx", prices = {["default"] = 11.52, ["Fly"] = 65.63, ["Ride"] = 28.13, ["Fly|Ride"] = 95.82, ["Neon"] = 52.5, ["Neon|Ride"] = 103.58, ["Neon|Fly|Ride"] = 154.45, ["Mega"] = 1050, ["Mega|Fly|Ride"] = 409.5}},
    ["rbxassetid://118278167134251"] = {name = "Influencer Gibbon", prices = {["default"] = 18.38, ["Ride"] = 61.42, ["Neon"] = 101.73, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 628.87, ["Mega|Fly|Ride"] = 1179.3}},
    ["rbxassetid://17059982206"] = {name = "Dimorphodon", prices = {["default"] = 15.73, ["Fly"] = 86.63, ["Ride"] = 52.5, ["Fly|Ride"] = 59.01, ["Neon"] = 62.77, ["Neon|Ride"] = 112.98, ["Neon|Fly|Ride"] = 145.02, ["Mega|Fly|Ride"] = 968.47}},
    ["rbxassetid://119212313534429"] = {name = "Giant Panda", prices = {["default"] = 6724.01, ["Ride"] = 5570.25, ["Fly|Ride"] = 5813.07, ["Neon"] = 35429.63, ["Neon|Fly|Ride"] = 24527.32}},
    ["rbxassetid://6060998707"] = {name = "Frost Fury", prices = {["default"] = 225.75, ["Fly"] = 262.5, ["Ride"] = 263.82, ["Fly|Ride"] = 288.93, ["Neon"] = 656.25, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 573.57, ["Mega|Fly|Ride"] = 2298.33}},
    ["rbxassetid://88882779021298"] = {name = "Kitty Bat", prices = {["default"] = 15.73, ["Fly"] = 57.18, ["Ride"] = 43.29, ["Fly|Ride"] = 101.73, ["Neon"] = 65.62, ["Neon|Fly"] = 169.32, ["Neon|Ride"] = 101.82, ["Neon|Fly|Ride"] = 216.43, ["Mega"] = 341.25, ["Mega|Ride"] = 320.25, ["Mega|Fly|Ride"] = 409.5}},
    ["rbxassetid://16441372760"] = {name = "Diamond Mahi Mahi", prices = {["default"] = 2.1, ["Ride"] = 25.71, ["Fly|Ride"] = 52.47, ["Neon"] = 24.9, ["Neon|Ride"] = 58.45, ["Mega"] = 456.75, ["Mega|Ride"] = 461.02, ["Mega|Fly|Ride"] = 721.75}},
    ["rbxassetid://3199974169"] = {name = "Royal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://84714602656867"] = {name = "Slimingo", prices = {["default"] = 31.27, ["Fly"] = 104.99, ["Ride"] = 63, ["Fly|Ride"] = 141.26, ["Neon"] = 117.13, ["Neon|Fly"] = 307.74, ["Neon|Ride"] = 143.07, ["Neon|Fly|Ride"] = 307, ["Mega"] = 777.95, ["Mega|Ride"] = 418.69, ["Mega|Fly|Ride"] = 973.88}},
    ["rbxassetid://3409443710"] = {name = "Giraffe", prices = {["default"] = 15522.01, ["Ride"] = 15522.01, ["Fly|Ride"] = 11418.74, ["Neon|Fly|Ride"] = 23625, ["Mega|Fly|Ride"] = 86565.68}},
    ["rbxassetid://121215031043780"] = {name = "Velocirooster", prices = {["default"] = 77.55, ["Ride"] = 102.27, ["Fly|Ride"] = 182.44, ["Neon"] = 899.39, ["Neon|Ride"] = 508.44, ["Neon|Fly|Ride"] = 3753.75, ["Mega"] = 2309.16, ["Mega|Fly|Ride"] = 2004.01}},
    ["rbxassetid://5067925034"] = {name = "Ninja Monkey", prices = {["default"] = 56.02, ["Fly"] = 100.09, ["Ride"] = 84, ["Fly|Ride"] = 123.33, ["Neon|Fly"] = 461.02, ["Neon|Fly|Ride"] = 335.99, ["Mega|Fly|Ride"] = 1470}},
    ["rbxassetid://10618035564"] = {name = "Baku", prices = {["default"] = 12.89, ["Ride"] = 21.46, ["Fly|Ride"] = 64.99, ["Neon"] = 86.58, ["Neon|Ride"] = 89.25, ["Neon|Fly|Ride"] = 103.69, ["Mega"] = 432.84, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://13665641282"] = {name = "Shark Puppy", prices = {["default"] = 472.5, ["Fly"] = 590.63, ["Ride"] = 557.82, ["Fly|Ride"] = 656.25, ["Neon"] = 2300.5, ["Neon|Ride"] = 1774.61, ["Neon|Fly|Ride"] = 1859.52, ["Mega|Fly|Ride"] = 5937.75}},
    ["rbxassetid://119447343321908"] = {name = "Tealwood Monster", prices = {["default"] = 6.17, ["Ride"] = 46.11, ["Neon"] = 24.91, ["Neon|Ride"] = 101.98, ["Neon|Fly|Ride"] = 216.43, ["Mega"] = 144.37, ["Mega|Ride"] = 190.13, ["Mega|Fly|Ride"] = 343.88}},
    ["rbxassetid://85568505745239"] = {name = "Latte Kitsune", prices = {["default"] = 108.26, ["Fly"] = 131.25, ["Ride"] = 129.86, ["Fly|Ride"] = 199.5, ["Neon"] = 393.75, ["Neon|Fly"] = 1010.67, ["Neon|Ride"] = 438.98, ["Neon|Fly|Ride"] = 381.94, ["Mega|Fly|Ride"] = 1809.94}},
    ["rbxassetid://3181727727"] = {name = "Griffin", prices = {["default"] = 11.44, ["Fly"] = 18.32, ["Ride"] = 16.51, ["Fly|Ride"] = 43.3, ["Neon|Fly"] = 154.45, ["Neon|Fly|Ride"] = 111.57, ["Mega"] = 2596.98, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://4822753215"] = {name = "Golden Egg", prices = {["default"] = 22.32}},
    ["rbxassetid://116463571924920"] = {name = "Prismatic Butterfly", prices = {["default"] = 66.94, ["Fly"] = 170.58, ["Ride"] = 76.13, ["Fly|Ride"] = 131.25, ["Neon"] = 337.62, ["Neon|Fly"] = 1731.32, ["Neon|Ride"] = 361.43, ["Neon|Fly|Ride"] = 577.85, ["Mega"] = 1296.33, ["Mega|Ride"] = 1232.49, ["Mega|Fly|Ride"] = 1299.57}},
    ["rbxassetid://8596153183"] = {name = "Chameleon", prices = {["default"] = 13.11, ["Fly"] = 108.34, ["Ride"] = 33.55, ["Fly|Ride"] = 99.75, ["Neon"] = 85.32, ["Neon|Ride"] = 86.58, ["Neon|Fly|Ride"] = 184.54, ["Mega|Ride"] = 511.88, ["Mega|Fly|Ride"] = 747.73}},
    ["rbxassetid://110774856122162"] = {name = "Gemstone Egg", prices = {["default"] = 18.38}},
    ["rbxassetid://14892649590"] = {name = "Dire Stag", prices = {["default"] = 29.06, ["Fly"] = 209.99, ["Ride"] = 59.83, ["Fly|Ride"] = 278.25, ["Neon"] = 270.54, ["Neon|Ride"] = 216.43, ["Neon|Fly|Ride"] = 477.21, ["Mega"] = 1007.43, ["Mega|Fly|Ride"] = 1027.69}},
    ["rbxassetid://106744890070136"] = {name = "Oakee Wizard", prices = {["default"] = 2.61, ["Ride"] = 32.82, ["Neon"] = 14.17, ["Neon|Ride"] = 145.02, ["Neon|Fly|Ride"] = 321.57, ["Mega"] = 105, ["Mega|Ride"] = 145.02, ["Mega|Fly|Ride"] = 414.1}},
    ["rbxassetid://9938967576"] = {name = "Chocolate Chow-Chow", prices = {["default"] = 15.73, ["Ride"] = 24.91, ["Fly|Ride"] = 77.93, ["Neon"] = 106.73, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 128.78, ["Mega|Fly|Ride"] = 622.37}},
    ["rbxassetid://9174893483"] = {name = "Mechapup", prices = {["default"] = 367.5, ["Ride"] = 412.13, ["Fly|Ride"] = 419.99, ["Neon"] = 2021.33, ["Neon|Ride"] = 1405.63, ["Neon|Fly|Ride"] = 1380.72, ["Mega|Fly|Ride"] = 5951.4}},
    ["rbxassetid://15292843858"] = {name = "Mecha Meow", prices = {["default"] = 40.95, ["Fly"] = 108.23, ["Ride"] = 72.52, ["Fly|Ride"] = 101.73, ["Neon"] = 152.25, ["Neon|Ride"] = 152.25, ["Neon|Fly|Ride"] = 259.71, ["Mega"] = 762.19, ["Mega|Ride"] = 612, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://15931200262"] = {name = "Cactus Friend", prices = {["default"] = 53.47, ["Ride"] = 69.22, ["Neon"] = 865.67, ["Neon|Ride"] = 865.67, ["Neon|Fly|Ride"] = 404.72, ["Mega"] = 1383.03, ["Mega|Ride"] = 1229.74, ["Mega|Fly|Ride"] = 1161.57}},
    ["rbxassetid://127221459636244"] = {name = "Strawberry Shortcake Ducky", prices = {["default"] = 19.67, ["Fly"] = 72.51, ["Ride"] = 65.63, ["Fly|Ride"] = 115.24, ["Neon"] = 94.92, ["Neon|Ride"] = 125.54, ["Neon|Fly|Ride"] = 307.74, ["Mega"] = 262.49, ["Mega|Ride"] = 322.88, ["Mega|Fly|Ride"] = 503.99}},
    ["rbxassetid://4470748644"] = {name = "Frost Dragon", prices = {["default"] = 11274.38, ["Fly"] = 14437.5, ["Ride"] = 13125, ["Fly|Ride"] = 8911.87, ["Neon|Fly|Ride"] = 14437.5, ["Mega|Fly|Ride"] = 39373.69}},
    ["rbxassetid://15365667976"] = {name = "Chocolate Chip Bat Dragon", prices = {["default"] = 1443.75, ["Ride"] = 1689.27, ["Fly|Ride"] = 1552.69, ["Neon"] = 6915.07, ["Neon|Fly|Ride"] = 3878.44, ["Mega|Fly|Ride"] = 13387.5}},
    ["rbxassetid://16898343164"] = {name = "Pirate Ghost Capuchin Monkey", prices = {["default"] = 324.72, ["Fly"] = 367.92, ["Ride"] = 334.69, ["Fly|Ride"] = 420, ["Neon"] = 4304.64, ["Neon|Ride"] = 4328.29, ["Neon|Fly|Ride"] = 2293.49, ["Mega"] = 14437.5, ["Mega|Fly|Ride"] = 6492.44}},
    ["rbxassetid://6404812772"] = {name = "Golden Ladybug", prices = {["default"] = 12.57, ["Fly"] = 33.1, ["Ride"] = 23.63, ["Fly|Ride"] = 44.6, ["Neon"] = 52.5, ["Neon|Fly"] = 129.87, ["Neon|Ride"] = 84, ["Neon|Fly|Ride"] = 129.87, ["Mega|Fly|Ride"] = 577.85}},
    ["rbxassetid://95029455226760"] = {name = "Easter Bunny", prices = {["default"] = 3.73, ["Ride"] = 26.23, ["Neon"] = 19.5, ["Neon|Fly"] = 76.84, ["Neon|Ride"] = 52.5, ["Mega"] = 136.5, ["Mega|Fly|Ride"] = 564.38}},
    ["rbxassetid://5307473113"] = {name = "Kitsune", prices = {["default"] = 30.19, ["Fly"] = 45.45, ["Ride"] = 36.74, ["Fly|Ride"] = 91.88, ["Neon"] = 185.07, ["Neon|Ride"] = 153.57, ["Neon|Fly|Ride"] = 188.98, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://4797806780"] = {name = "Golden Dragon", prices = {["default"] = 2.1, ["Fly"] = 18.38, ["Ride"] = 16.26, ["Fly|Ride"] = 41.99, ["Neon"] = 21.66, ["Neon|Fly"] = 170.63, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 115.5, ["Mega"] = 288.93, ["Mega|Ride"] = 231.58, ["Mega|Fly|Ride"] = 287.86}},
    ["rbxassetid://135649428081307"] = {name = "Sakura Spirit", prices = {["default"] = 311.06, ["Fly"] = 317.62, ["Ride"] = 302.99, ["Fly|Ride"] = 328.13, ["Neon"] = 2305.03, ["Neon|Ride"] = 1284.44, ["Neon|Fly|Ride"] = 1218.42, ["Mega|Fly|Ride"] = 4353.6}},
    ["rbxassetid://11109110190"] = {name = "White Amazon", prices = {["default"] = 21.2, ["Fly"] = 38.91, ["Ride"] = 32.8, ["Fly|Ride"] = 85.5, ["Neon"] = 105.36, ["Neon|Ride"] = 137.44, ["Neon|Fly|Ride"] = 152.25, ["Mega|Ride"] = 614.25, ["Mega|Fly|Ride"] = 647.31}},
    ["rbxassetid://9475753542"] = {name = "Golden Albatross", prices = {["default"] = 9.18, ["Fly"] = 27.07, ["Ride"] = 20.97, ["Fly|Ride"] = 64.55, ["Neon"] = 33.55, ["Neon|Fly"] = 113.7, ["Neon|Ride"] = 71.44, ["Neon|Fly|Ride"] = 105, ["Mega"] = 505.35, ["Mega|Ride"] = 461.02, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://12778628831"] = {name = "Emperor Gorilla", prices = {["default"] = 380.63, ["Fly"] = 525, ["Ride"] = 372.25, ["Fly|Ride"] = 461.02, ["Mega|Fly|Ride"] = 6400.94}},
    ["rbxassetid://13672542902"] = {name = "Hot Doggo", prices = {["default"] = 1732.97, ["Fly"] = 1587.42, ["Ride"] = 1509.38, ["Fly|Ride"] = 1680, ["Neon"] = 6147.5, ["Neon|Ride"] = 4617.21, ["Neon|Fly|Ride"] = 4458.15, ["Mega|Fly|Ride"] = 19766.2}},
    ["rbxassetid://8070897995"] = {name = "Ice Golem", prices = {["default"] = 42, ["Fly"] = 57.88, ["Ride"] = 52.5, ["Fly|Ride"] = 72.44, ["Neon|Ride"] = 274.32, ["Neon|Fly|Ride"] = 255.39, ["Mega|Fly|Ride"] = 1048.69}},
    ["rbxassetid://128225904426926"] = {name = "Rose Dragon", prices = {["default"] = 210, ["Fly"] = 209.79, ["Ride"] = 237.9, ["Fly|Ride"] = 282.19, ["Neon"] = 922.02, ["Neon|Ride"] = 679.68, ["Neon|Fly|Ride"] = 769.22, ["Mega|Fly|Ride"] = 2775.69}},
    ["rbxassetid://13883274830"] = {name = "Pirate Hermit Crab", prices = {["default"] = 34.32, ["Ride"] = 44.77, ["Fly|Ride"] = 216.43, ["Neon"] = 209.93, ["Neon|Fly"] = 288.93, ["Neon|Ride"] = 216.43, ["Neon|Fly|Ride"] = 307.74, ["Mega"] = 721.88, ["Mega|Ride"] = 922.02, ["Mega|Fly|Ride"] = 1745.63}},
    ["rbxassetid://95213400890066"] = {name = "Diamond Hummingbird", prices = {["default"] = 120.12, ["Ride"] = 271.61, ["Fly|Ride"] = 253.22, ["Neon"] = 1587.42, ["Neon|Fly|Ride"] = 1731.32, ["Mega|Ride"] = 4041.55, ["Mega|Fly|Ride"] = 4037.22}},
    ["rbxassetid://10453528102"] = {name = "Diamond Butterfly", prices = {["default"] = 1311.19, ["Ride"] = 1509.38, ["Fly|Ride"] = 1443.75, ["Neon|Ride"] = 7850.43, ["Neon|Fly|Ride"] = 6483.79, ["Mega|Fly|Ride"] = 27306.07}},
    ["rbxassetid://12778628650"] = {name = "Astronaut Gorilla", prices = {["default"] = 43.3, ["Ride"] = 68.25, ["Neon"] = 305.13, ["Neon|Ride"] = 245.65, ["Neon|Fly|Ride"] = 405.79, ["Mega|Ride"] = 2380.58, ["Mega|Fly|Ride"] = 1537.46}},
    ["rbxassetid://4708551306"] = {name = "Kangaroo", prices = {["default"] = 875.44, ["Ride"] = 787.49, ["Fly|Ride"] = 787.5, ["Neon"] = 1844.04, ["Neon|Ride"] = 1967.22, ["Neon|Fly|Ride"] = 1298.5, ["Mega|Fly|Ride"] = 3608.07}},
    ["rbxassetid://9542440966"] = {name = "Capricorn", prices = {["default"] = 53.03, ["Fly"] = 45.94, ["Ride"] = 48.55, ["Fly|Ride"] = 93.95, ["Neon"] = 209.93, ["Neon|Ride"] = 225.08, ["Neon|Fly|Ride"] = 225.75, ["Mega|Fly|Ride"] = 963.06}},
    ["rbxassetid://9678195673"] = {name = "Ancient Dragon", prices = {["default"] = 2.1, ["Fly"] = 28.98, ["Ride"] = 16.95, ["Fly|Ride"] = 57.75, ["Neon"] = 23.62, ["Neon|Fly"] = 70.85, ["Neon|Ride"] = 44.55, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 104.99, ["Mega|Ride"] = 147.33, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://132388343771587"] = {name = "Kelp Captain", prices = {["default"] = 39.89, ["Ride"] = 63.87, ["Fly|Ride"] = 230.52, ["Neon"] = 721.75, ["Neon|Ride"] = 252.36, ["Mega"] = 1383.03, ["Mega|Ride"] = 1263.88, ["Mega|Fly|Ride"] = 1297.42}},
    ["rbxassetid://15148532648"] = {name = "Werewolf", prices = {["default"] = 354.38, ["Fly"] = 491.28, ["Ride"] = 367.5, ["Fly|Ride"] = 418.69, ["Neon|Ride"] = 1553.87, ["Neon|Fly|Ride"] = 1456.88, ["Mega|Fly|Ride"] = 5950.32}},
    ["rbxassetid://86323568215409"] = {name = "Tortoiseshell Guinea Pig", prices = {["default"] = 562.69, ["Ride"] = 681.19, ["Fly|Ride"] = 570.5}},
    ["rbxassetid://5973019152"] = {name = "Robo Dog", prices = {["default"] = 12.55, ["Fly"] = 26.25, ["Ride"] = 19.99, ["Fly|Ride"] = 53.03, ["Neon"] = 288.93, ["Neon|Ride"] = 85.3, ["Neon|Fly|Ride"] = 105, ["Mega|Fly|Ride"] = 476.84}},
    ["rbxassetid://7734928470"] = {name = "Halloween Golden Mummy Cat", prices = {["default"] = 6.15, ["Fly"] = 32.82, ["Ride"] = 19.69, ["Fly|Ride"] = 57.73, ["Neon"] = 52.5, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 145.02, ["Mega"] = 721.75, ["Mega|Ride"] = 504.26, ["Mega|Fly|Ride"] = 517.25}},
    ["rbxassetid://137429532189183"] = {name = "Fire Stallion", prices = {["default"] = 3.35, ["Ride"] = 32.82, ["Fly|Ride"] = 86.28, ["Neon"] = 13.83, ["Neon|Fly"] = 307.74, ["Neon|Ride"] = 58.45, ["Neon|Fly|Ride"] = 154.45, ["Mega"] = 103.69, ["Mega|Ride"] = 225.08, ["Mega|Fly|Ride"] = 334.69}},
    ["rbxassetid://7215324578"] = {name = "Axolotl", prices = {["default"] = 44.71, ["Fly"] = 88.75, ["Ride"] = 45.94, ["Fly|Ride"] = 98.43, ["Neon"] = 315, ["Neon|Ride"] = 285.68, ["Neon|Fly|Ride"] = 288.93, ["Mega|Fly|Ride"] = 719.25}},
    ["rbxassetid://111805565268081"] = {name = "Black Widow", prices = {["default"] = 24.19, ["Ride"] = 89.82, ["Fly|Ride"] = 307.74, ["Neon"] = 281.65, ["Neon|Ride"] = 319.49, ["Neon|Fly|Ride"] = 695.63, ["Mega"] = 1383.03, ["Mega|Ride"] = 1024.74, ["Mega|Fly|Ride"] = 865.67}},
    ["rbxassetid://103653773461193"] = {name = "Sunglider", prices = {["default"] = 10.48, ["Fly"] = 32.78, ["Ride"] = 26.53, ["Fly|Ride"] = 64.93, ["Neon"] = 63, ["Neon|Fly"] = 145.02, ["Neon|Ride"] = 94.95, ["Neon|Fly|Ride"] = 145.02, ["Mega"] = 477.21, ["Mega|Ride"] = 359.26, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://6498256069"] = {name = "Shark", prices = {["default"] = 31.82, ["Fly"] = 160.16, ["Ride"] = 40.68, ["Fly|Ride"] = 80.85, ["Neon|Ride"] = 216.43, ["Neon|Fly|Ride"] = 203.44, ["Mega"] = 2100, ["Mega|Ride"] = 922.02, ["Mega|Fly|Ride"] = 923.88}},
    ["rbxassetid://8663440945"] = {name = "Lunar Gold Tiger", prices = {["default"] = 3.89, ["Fly"] = 47.25, ["Ride"] = 15.75, ["Fly|Ride"] = 49.88, ["Neon"] = 20.98, ["Neon|Ride"] = 49.8, ["Neon|Fly|Ride"] = 98.43, ["Mega"] = 1731.32, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 290.07}},
    ["rbxassetid://94185217299816"] = {name = "Dracula Parrot", prices = {["default"] = 5.44, ["Ride"] = 26.24, ["Fly|Ride"] = 72.52, ["Neon"] = 25.98, ["Neon|Fly"] = 247.82, ["Neon|Ride"] = 43.31, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 259.71, ["Mega|Fly"] = 1154.58, ["Mega|Ride"] = 156.19, ["Mega|Fly|Ride"] = 505.98}},
    ["rbxassetid://4621220431"] = {name = "Golden Rat", prices = {["default"] = 25.09, ["Fly"] = 62.99, ["Ride"] = 49.39, ["Fly|Ride"] = 98.48, ["Neon"] = 319.23, ["Neon|Ride"] = 262.92, ["Neon|Fly|Ride"] = 283.76, ["Mega|Fly|Ride"] = 853.13}},
    ["rbxassetid://11506045996"] = {name = "Strawberry Shortcake Bat Dragon", prices = {["default"] = 1862.44, ["Fly"] = 2213.94, ["Ride"] = 1640.63, ["Fly|Ride"] = 1783.69, ["Neon|Ride"] = 4761.12, ["Neon|Fly|Ride"] = 3937.5, ["Mega|Fly|Ride"] = 11383.32}},
    ["rbxassetid://11758583912"] = {name = "Winged Tiger", prices = {["default"] = 524.18, ["Fly"] = 439.72, ["Ride"] = 426.57, ["Fly|Ride"] = 525, ["Neon|Fly|Ride"] = 1913.12, ["Mega"] = 11811.19, ["Mega|Fly|Ride"] = 7350}},
    ["rbxassetid://101160794933271"] = {name = "Matcha Cat", prices = {["default"] = 433.13, ["Ride"] = 288.93, ["Fly|Ride"] = 577.85, ["Neon"] = 1623.12, ["Neon|Ride"] = 1437, ["Neon|Fly|Ride"] = 1575, ["Mega|Fly|Ride"] = 5912.45}},
    ["rbxassetid://13892790514"] = {name = "Urban Egg", prices = {["default"] = 42}},
    ["rbxassetid://13104109574"] = {name = "Spinosaurus", prices = {["default"] = 34.64, ["Fly"] = 92.42, ["Ride"] = 39.04, ["Fly|Ride"] = 117.24, ["Neon"] = 189, ["Neon|Ride"] = 259.88, ["Mega|Fly|Ride"] = 1231.12}},
    ["rbxassetid://4115248712"] = {name = "Shadow Dragon", prices = {["default"] = 32462.14, ["Fly"] = 23805.57, ["Ride"] = 26123.94, ["Fly|Ride"] = 16668.75, ["Neon|Fly|Ride"] = 35437.5, ["Mega|Fly|Ride"] = 86565.68}},
    ["rbxassetid://71457697470071"] = {name = "Arctic Dusk Dragon", prices = {["default"] = 145.02, ["Fly"] = 145.02, ["Ride"] = 136.49, ["Fly|Ride"] = 248.07, ["Neon"] = 628.36, ["Neon|Fly"] = 1085.68, ["Neon|Ride"] = 513.99, ["Neon|Fly|Ride"] = 472.5, ["Mega"] = 1913.12, ["Mega|Ride"] = 6454.07, ["Mega|Fly|Ride"] = 1970.07}},
    ["rbxassetid://8566683457"] = {name = "Giant Gold Scarab", prices = {["default"] = 199.12, ["Ride"] = 286.08, ["Fly|Ride"] = 245.65, ["Neon|Ride"] = 1721.6, ["Neon|Fly|Ride"] = 1690.75, ["Mega|Fly|Ride"] = 4456.77}},
    ["rbxassetid://16116063171"] = {name = "Rainbow Dragon", prices = {["default"] = 111.45, ["Fly"] = 154.45, ["Ride"] = 115.8, ["Fly|Ride"] = 131.25, ["Neon"] = 2451.99, ["Neon|Ride"] = 589.31, ["Neon|Fly|Ride"] = 599.31, ["Mega"] = 14428.36, ["Mega|Fly|Ride"] = 5409.28}},
    ["rbxassetid://9938967130"] = {name = "Black Chow-Chow", prices = {["default"] = 19.43, ["Fly"] = 52.5, ["Ride"] = 28.33, ["Fly|Ride"] = 72.19, ["Neon"] = 108.23, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 274.86}},
    ["rbxassetid://116467943923352"] = {name = "Haetae", prices = {["default"] = 3932.25, ["Ride"] = 3937.5, ["Fly|Ride"] = 4068.75, ["Neon|Ride"] = 14283.34, ["Neon|Fly|Ride"] = 13703.36, ["Mega|Fly|Ride"] = 53015.44}},
    ["rbxassetid://6531232495"] = {name = "Peacock", prices = {["default"] = 30.56, ["Fly"] = 48.47, ["Ride"] = 32.82, ["Fly|Ride"] = 63.66, ["Neon|Ride"] = 189.38, ["Neon|Fly|Ride"] = 180.72, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://12557346746"] = {name = "Naga Dragon", prices = {["default"] = 31.14, ["Fly"] = 91.88, ["Ride"] = 39.38, ["Fly|Ride"] = 105, ["Neon"] = 230.52, ["Neon|Ride"] = 231.58, ["Neon|Fly|Ride"] = 243.97, ["Mega"] = 1383.03, ["Mega|Ride"] = 1189.21, ["Mega|Fly|Ride"] = 1229.74}},
    ["rbxassetid://127697654557674"] = {name = "Candicorn", prices = {["default"] = 774.45, ["Ride"] = 884.63, ["Fly|Ride"] = 918.75, ["Neon"] = 2055.95, ["Neon|Ride"] = 2149.01, ["Neon|Fly|Ride"] = 1903.13, ["Mega|Fly|Ride"] = 7875}},
    ["rbxassetid://4281674580"] = {name = "King Bee", prices = {["default"] = 14.44, ["Fly"] = 21.66, ["Ride"] = 21.66, ["Fly|Ride"] = 44.63, ["Neon|Ride"] = 103.69, ["Neon|Fly|Ride"] = 190.45, ["Mega|Fly|Ride"] = 674.15}},
    ["rbxassetid://17822543288"] = {name = "Blue Betta Fish", prices = {["default"] = 16.73, ["Ride"] = 29.23, ["Fly|Ride"] = 147.54, ["Neon"] = 101.06, ["Neon|Ride"] = 115.26, ["Neon|Fly|Ride"] = 721.75}},
    ["rbxassetid://102300026415493"] = {name = "Moose Calf", prices = {["default"] = 82.74, ["Fly"] = 288.93, ["Ride"] = 96.13, ["Fly|Ride"] = 307.74, ["Neon"] = 562.69, ["Neon|Ride"] = 548.63, ["Neon|Fly|Ride"] = 577.85, ["Mega"] = 2777.7, ["Mega|Ride"] = 4066.43, ["Mega|Fly|Ride"] = 2751.06}},
    ["rbxassetid://78419574214060"] = {name = "Christmas Spirit", prices = {["default"] = 13.23, ["Fly"] = 37.07, ["Ride"] = 30.56, ["Fly|Ride"] = 115.5, ["Neon"] = 28.01, ["Neon|Fly"] = 99.14, ["Neon|Ride"] = 64.32, ["Neon|Fly|Ride"] = 134.75, ["Mega"] = 161.44, ["Mega|Fly"] = 493.5, ["Mega|Ride"] = 183.74, ["Mega|Fly|Ride"] = 354.38}},
    ["rbxassetid://130642623661179"] = {name = "Cryptid", prices = {["default"] = 3937.5, ["Fly"] = 5378.79, ["Ride"] = 3913.48, ["Fly|Ride"] = 4127.82, ["Neon"] = 10820.72, ["Neon|Ride"] = 10188.78, ["Neon|Fly|Ride"] = 7410.38, ["Mega"] = 64924.27, ["Mega|Fly|Ride"] = 35344.01}},
    ["rbxassetid://101130894252942"] = {name = "Peach Owl", prices = {["default"] = 57.75, ["Fly"] = 210, ["Ride"] = 173.14, ["Fly|Ride"] = 137.44, ["Neon"] = 214.27, ["Neon|Ride"] = 499.57, ["Neon|Fly|Ride"] = 461.02, ["Mega|Ride"] = 1010.67, ["Mega|Fly|Ride"] = 714.18}},
    ["rbxassetid://4440866649"] = {name = "Owl", prices = {["default"] = 7218.75, ["Fly"] = 9594.75, ["Fly|Ride"] = 6890.63, ["Neon|Fly|Ride"] = 15739.5, ["Mega|Fly|Ride"] = 55979.88}},
    ["rbxassetid://6836687169"] = {name = "Golden Griffin", prices = {["default"] = 2.1, ["Fly"] = 18.88, ["Ride"] = 15.73, ["Fly|Ride"] = 36.75, ["Neon"] = 28.88, ["Neon|Fly"] = 62.26, ["Neon|Ride"] = 28.14, ["Neon|Fly|Ride"] = 86.63, ["Mega"] = 313.69, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 283.52}},
    ["rbxassetid://76198828333546"] = {name = "Hippogriff", prices = {["default"] = 21, ["Fly"] = 25.96, ["Ride"] = 27.57, ["Fly|Ride"] = 55.12, ["Neon"] = 29.23, ["Neon|Fly"] = 288.91, ["Neon|Ride"] = 150.43, ["Neon|Fly|Ride"] = 153.57, ["Mega|Ride"] = 1198.99, ["Mega|Fly|Ride"] = 874.13}},
    ["rbxassetid://112567270488274"] = {name = "Crystal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://10695038557"] = {name = "Maneki-Neko", prices = {["default"] = 11.85, ["Fly"] = 78.75, ["Ride"] = 30.82, ["Fly|Ride"] = 196.87, ["Neon"] = 123.38, ["Neon|Ride"] = 100.73, ["Neon|Fly|Ride"] = 432.84, ["Mega"] = 721.75, ["Mega|Ride"] = 610.32, ["Mega|Fly|Ride"] = 548.56}},
    ["rbxassetid://16911441596"] = {name = "Royal Capuchin Monkey", prices = {["default"] = 30.63, ["Fly"] = 112.27, ["Ride"] = 44.62, ["Fly|Ride"] = 105, ["Neon"] = 178.23, ["Neon|Ride"] = 173.25, ["Mega"] = 2047.5, ["Mega|Ride"] = 877.57, ["Mega|Fly|Ride"] = 1078.84}},
    ["rbxassetid://6963387165"] = {name = "Cobra", prices = {["default"] = 12.7, ["Fly"] = 22.32, ["Ride"] = 19.67, ["Fly|Ride"] = 41.97, ["Neon|Ride"] = 145.02, ["Neon|Fly|Ride"] = 154.45, ["Mega"] = 2596.98, ["Mega|Fly|Ride"] = 616.88}},
    ["rbxassetid://3409444171"] = {name = "Safari Egg", prices = {["default"] = 8888.24}},
    ["rbxassetid://3743740864"] = {name = "Jungle Egg", prices = {["default"] = 4042.17}},
    ["rbxassetid://10321884333"] = {name = "Japan Egg", prices = {["default"] = 20.11}},
    ["rbxassetid://11109117895"] = {name = "Diamond Amazon", prices = {["default"] = 210, ["Fly"] = 307.74, ["Ride"] = 344.11, ["Fly|Ride"] = 262.5, ["Neon|Fly|Ride"] = 1154.58, ["Mega|Fly|Ride"] = 7790.92}},
    ["rbxassetid://102144672439627"] = {name = "Berry Cool Cube", prices = {["default"] = 17.78, ["Fly"] = 97.4, ["Ride"] = 39.2, ["Fly|Ride"] = 141.86, ["Neon"] = 86.58, ["Neon|Ride"] = 123.33, ["Neon|Fly|Ride"] = 228.11, ["Mega"] = 379.32, ["Mega|Ride"] = 430.67, ["Mega|Fly|Ride"] = 432.84}},
    ["rbxassetid://17183502626"] = {name = "Garden Egg", prices = {["default"] = 10.84}},
    ["rbxassetid://16722909609"] = {name = "Striped Eggy", prices = {["default"] = 7.64, ["Ride"] = 23.84, ["Neon"] = 262.5, ["Neon|Ride"] = 249.38, ["Mega"] = 1050, ["Mega|Fly"] = 774.78}},
    ["rbxassetid://4440866155"] = {name = "Farm Egg", prices = {["default"] = 2997.75}},
    ["rbxassetid://88361277330582"] = {name = "Naughty Mistletroll", prices = {["default"] = 78.66, ["Ride"] = 123.38, ["Fly|Ride"] = 106.07, ["Neon"] = 216.43, ["Neon|Ride"] = 245.65, ["Neon|Fly|Ride"] = 380.9, ["Mega|Fly|Ride"] = 1165.91}},
    ["rbxassetid://12778919221"] = {name = "Yule Log Dog", prices = {["default"] = 44.51, ["Ride"] = 76.13, ["Fly|Ride"] = 108.23, ["Neon"] = 205.41, ["Neon|Ride"] = 214.27, ["Neon|Fly|Ride"] = 428.66, ["Mega|Ride"] = 2885.9, ["Mega|Fly|Ride"] = 863.5}},
    ["rbxassetid://13104112588"] = {name = "Owlbear", prices = {["default"] = 208.48, ["Ride"] = 189, ["Fly|Ride"] = 346.27, ["Neon"] = 1279.29, ["Neon|Ride"] = 911.87, ["Neon|Fly|Ride"] = 1168.67, ["Mega|Fly|Ride"] = 3332.8}},
    ["rbxassetid://11192035130"] = {name = "Undead Jousting Horse", prices = {["default"] = 814.8, ["Fly"] = 2596.98, ["Ride"] = 787.48, ["Fly|Ride"] = 826.88, ["Neon|Ride"] = 4761.12, ["Neon|Fly|Ride"] = 4593.75, ["Mega|Fly|Ride"] = 18610.55}},
    ["rbxassetid://106575933009346"] = {name = "Fairytale Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://96044273915258"] = {name = "Endangered Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://129993159377616"] = {name = "Peahen", prices = {["default"] = 13.55, ["Fly"] = 101.07, ["Ride"] = 32.82, ["Fly|Ride"] = 92.22, ["Neon"] = 99.17, ["Neon|Ride"] = 204.75, ["Neon|Fly|Ride"] = 208.68, ["Mega"] = 508.27, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://12732812236"] = {name = "Tio De Nadal", prices = {["default"] = 385.73, ["Ride"] = 494.82, ["Fly|Ride"] = 735.82, ["Neon|Ride"] = 2164.15, ["Neon|Fly|Ride"] = 2152.89}},
    ["rbxassetid://13936755787"] = {name = "Wrapped Doll", prices = {["default"] = 38.25}},
    ["rbxassetid://136441478335419"] = {name = "Emberlight", prices = {["default"] = 11.43, ["Ride"] = 40.69, ["Fly|Ride"] = 77.23, ["Neon"] = 67.56, ["Neon|Ride"] = 92.22, ["Neon|Fly|Ride"] = 154.45, ["Mega"] = 305.82, ["Mega|Ride"] = 458.07, ["Mega|Fly|Ride"] = 456.75}},
    ["rbxassetid://17120184484"] = {name = "Rosy Maple Moth", prices = {["default"] = 13.13, ["Fly"] = 340.92, ["Ride"] = 23.63, ["Fly|Ride"] = 93.08, ["Neon"] = 56.27, ["Neon|Ride"] = 77.65, ["Neon|Fly|Ride"] = 141.74, ["Mega"] = 432.84, ["Mega|Ride"] = 384.95, ["Mega|Fly|Ride"] = 542.73}},
    ["rbxassetid://15932251755"] = {name = "Royal Desert Egg", prices = {["default"] = 65.63}},
    ["rbxassetid://8143039289"] = {name = "Golden Walrus", prices = {["default"] = 23.84, ["Ride"] = 28.95, ["Fly|Ride"] = 64.94, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 254.63, ["Mega|Ride"] = 1224.92, ["Mega|Fly|Ride"] = 998.76}},
    ["rbxassetid://12187391973"] = {name = "Firefly", prices = {["default"] = 27.13, ["Fly"] = 42.24, ["Ride"] = 30.19, ["Fly|Ride"] = 72.63, ["Neon"] = 235.91, ["Neon|Ride"] = 203.45, ["Neon|Fly|Ride"] = 145.02}},
    ["rbxassetid://3743647944"] = {name = "Parrot", prices = {["default"] = 5773.69, ["Fly"] = 6562.5, ["Ride"] = 5250, ["Fly|Ride"] = 5446.88, ["Neon|Ride"] = 13417.69, ["Neon|Fly|Ride"] = 11156.24, ["Mega|Fly|Ride"] = 31500}},
    ["rbxassetid://128454622445076"] = {name = "Dimension Drifter", prices = {["default"] = 7.87, ["Fly"] = 40.65, ["Ride"] = 25.4, ["Fly|Ride"] = 77.27, ["Neon"] = 45.94, ["Neon|Fly"] = 136.01, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 307.74, ["Mega|Ride"] = 465.94, ["Mega|Fly|Ride"] = 430.5}},
    ["rbxassetid://15931761708"] = {name = "Desert Egg", prices = {["default"] = 22.76}},
    ["rbxassetid://17747001377"] = {name = "Majestic Pony", prices = {["default"] = 216.57, ["Ride"] = 210, ["Fly|Ride"] = 281.06, ["Neon"] = 615.46, ["Neon|Ride"] = 462, ["Neon|Fly|Ride"] = 603.75, ["Mega|Fly|Ride"] = 3964.65}},
    ["rbxassetid://94487786469241"] = {name = "Vanilla Penguin", prices = {["default"] = 61.08, ["Ride"] = 86.63, ["Fly|Ride"] = 319.23, ["Neon"] = 154.42, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 323.56, ["Mega"] = 1082.08, ["Mega|Ride"] = 1144.85, ["Mega|Fly|Ride"] = 1298.5}},
    ["rbxassetid://6498256211"] = {name = "Octopus", prices = {["default"] = 22.81, ["Fly"] = 70.88, ["Ride"] = 29.24, ["Fly|Ride"] = 61.04, ["Neon|Ride"] = 114.19, ["Neon|Fly|Ride"] = 189, ["Mega"] = 872.82, ["Mega|Fly|Ride"] = 669.82}},
    ["rbxassetid://110654583245787"] = {name = "Sea Turtle", prices = {["default"] = 3.94, ["Fly"] = 36.26, ["Ride"] = 22.31, ["Fly|Ride"] = 84.41, ["Neon"] = 20.76, ["Neon|Ride"] = 62.24, ["Neon|Fly|Ride"] = 115.39, ["Mega"] = 124.69, ["Mega|Fly"] = 572.18, ["Mega|Ride"] = 136.5, ["Mega|Fly|Ride"] = 274.3}},
    ["rbxassetid://8596147681"] = {name = "Squid", prices = {["default"] = 11.79, ["Ride"] = 29.23, ["Fly|Ride"] = 123.33, ["Neon"] = 68.25, ["Neon|Fly"] = 123.33, ["Neon|Ride"] = 82.62, ["Neon|Fly|Ride"] = 193.71, ["Mega"] = 491.28, ["Mega|Ride"] = 395.79, ["Mega|Fly|Ride"] = 561.75}},
    ["rbxassetid://9226723356"] = {name = "Winged Horse", prices = {["default"] = 15.52, ["Fly"] = 30, ["Ride"] = 25.45, ["Fly|Ride"] = 52.43, ["Neon"] = 105.72, ["Neon|Fly"] = 129.87, ["Neon|Ride"] = 173.14, ["Neon|Fly|Ride"] = 154.55, ["Mega|Ride"] = 649.26, ["Mega|Fly|Ride"] = 549.03}},
    ["rbxassetid://4733386633"] = {name = "Aussie Egg", prices = {["default"] = 259.88}},
    ["rbxassetid://121951206021245"] = {name = "Kiwi Kiwi", prices = {["default"] = 6.5, ["Ride"] = 118.13, ["Fly|Ride"] = 145.02, ["Neon"] = 116.82, ["Neon|Ride"] = 173.14, ["Mega"] = 721.75, ["Mega|Ride"] = 577.85, ["Mega|Fly|Ride"] = 894.89}},
    ["rbxassetid://9602676771"] = {name = "Diamond Albatross", prices = {["default"] = 194.79, ["Ride"] = 1443.5, ["Fly|Ride"] = 184.42, ["Neon|Fly|Ride"] = 1154.58, ["Mega|Fly|Ride"] = 6132.12}},
    ["rbxassetid://79965389436178"] = {name = "Sushi Penguin", prices = {["default"] = 52.38, ["Fly"] = 146.39, ["Ride"] = 95.38, ["Fly|Ride"] = 190.32, ["Neon"] = 278.25, ["Neon|Ride"] = 402.54, ["Neon|Fly|Ride"] = 432.84, ["Mega"] = 1050, ["Mega|Ride"] = 1190.3, ["Mega|Fly|Ride"] = 1147.01}},
    ["rbxassetid://126930507653265"] = {name = "Grim Dragon", prices = {["default"] = 570.94, ["Fly"] = 656.25, ["Ride"] = 630, ["Fly|Ride"] = 548.63, ["Neon|Ride"] = 2100, ["Neon|Fly|Ride"] = 2536.04, ["Mega|Fly|Ride"] = 5244.75}},
    ["rbxassetid://87328715505907"] = {name = "Silverback Gorilla", prices = {["default"] = 157.5, ["Ride"] = 288.75, ["Fly|Ride"] = 262.5, ["Neon"] = 918.75, ["Neon|Ride"] = 922.02, ["Neon|Fly|Ride"] = 735, ["Mega"] = 8512.67, ["Mega|Fly|Ride"] = 2700.09}},
    ["rbxassetid://12733311267"] = {name = "Fool Egg", prices = {["default"] = 65.63}},
    ["rbxassetid://139472202653768"] = {name = "Admin Abuse Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://8938702589"] = {name = "Hawk", prices = {["default"] = 6.57, ["Fly"] = 37.89, ["Ride"] = 23.72, ["Fly|Ride"] = 60.62, ["Neon"] = 99.75, ["Neon|Fly"] = 101.73, ["Neon|Ride"] = 89.82, ["Neon|Fly|Ride"] = 111.57, ["Mega"] = 541.06}},
    ["rbxassetid://8938703243"] = {name = "Fallow Deer", prices = {["default"] = 339.94, ["Ride"] = 367.5, ["Fly|Ride"] = 420, ["Neon|Ride"] = 1400.21, ["Neon|Fly|Ride"] = 1181.25}},
    ["rbxassetid://4822753124"] = {name = "Diamond Egg", prices = {["default"] = 18.27}},
    ["rbxassetid://114823420678686"] = {name = "Dragonfruit Fox", prices = {["default"] = 65.76, ["Fly"] = 177.19, ["Ride"] = 115.8, ["Fly|Ride"] = 157.5, ["Neon"] = 389.57, ["Neon|Fly"] = 577.85, ["Neon|Ride"] = 420, ["Neon|Fly|Ride"] = 431.76, ["Mega"] = 1700.45, ["Mega|Fly|Ride"] = 1487.07}},
    ["rbxassetid://102844319137806"] = {name = "Pineapple Owl", prices = {["default"] = 214.44, ["Ride"] = 229.41, ["Fly|Ride"] = 458.72, ["Neon|Ride"] = 1004.07, ["Neon|Fly|Ride"] = 972.8}},
    ["rbxassetid://82296650763619"] = {name = "Angus Bull", prices = {["default"] = 5.7, ["Fly"] = 36.81, ["Ride"] = 22.3, ["Fly|Ride"] = 58.45, ["Neon"] = 26.24, ["Neon|Ride"] = 47.62, ["Mega"] = 175.29, ["Mega|Ride"] = 211.58, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://12917347755"] = {name = "Sunrise Duckling", prices = {["default"] = 17.07, ["Fly"] = 43.3, ["Ride"] = 26.53, ["Fly|Ride"] = 64.94, ["Neon"] = 86.58, ["Neon|Fly"] = 145.02, ["Neon|Ride"] = 114.13, ["Neon|Fly|Ride"] = 162.49}},
    ["rbxassetid://139217275750567"] = {name = "Winter Buck", prices = {["default"] = 9.72, ["Fly"] = 39.38, ["Ride"] = 27.57, ["Fly|Ride"] = 85.09, ["Neon"] = 57.75, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 162.32, ["Mega|Ride"] = 325.5, ["Mega|Fly|Ride"] = 458.81}},
    ["rbxassetid://114331718573822"] = {name = "Mochi Meow", prices = {["default"] = 3.15, ["Fly"] = 58.43, ["Ride"] = 39, ["Fly|Ride"] = 257.25, ["Neon"] = 15.74, ["Neon|Ride"] = 46.11, ["Neon|Fly|Ride"] = 108.23, ["Mega"] = 118.11, ["Mega|Fly"] = 192.61, ["Mega|Ride"] = 192.01, ["Mega|Fly|Ride"] = 262.49}},
    ["rbxassetid://112560568221286"] = {name = "Strawberry Penguin", prices = {["default"] = 298.97, ["Fly"] = 431.76, ["Ride"] = 358.32, ["Fly|Ride"] = 430.67, ["Neon"] = 1601.49, ["Neon|Ride"] = 1587.42, ["Neon|Fly|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 4840.55}},
    ["rbxassetid://116818749091454"] = {name = "Dango Penguins", prices = {["default"] = 62.25, ["Fly"] = 129.87, ["Ride"] = 101.73, ["Fly|Ride"] = 230.52, ["Neon"] = 308.2, ["Neon|Ride"] = 406.39, ["Neon|Fly|Ride"] = 420, ["Mega|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 1246.88}},
    ["rbxassetid://12480100169"] = {name = "Tree Kangaroo", prices = {["default"] = 77.44, ["Ride"] = 104.99, ["Fly|Ride"] = 202.36, ["Neon"] = 648.17, ["Neon|Ride"] = 336, ["Neon|Fly|Ride"] = 432.84, ["Mega|Ride"] = 1735.8, ["Mega|Fly|Ride"] = 1475.78}},
    ["rbxassetid://75106733244906"] = {name = "Golden Hummingbird", prices = {["default"] = 16.25, ["Ride"] = 58.15, ["Fly|Ride"] = 205.62, ["Neon"] = 431.76, ["Neon|Ride"] = 585.5, ["Mega|Fly|Ride"] = 564.38}},
    ["rbxassetid://76354526914534"] = {name = "Frostclaw", prices = {["default"] = 18.35, ["Ride"] = 31.5, ["Fly|Ride"] = 209.9, ["Neon"] = 63, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 200.55, ["Mega"] = 309.75, ["Mega|Ride"] = 334.68, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://121712578077668"] = {name = "Blue Whale", prices = {["default"] = 2.1, ["Fly"] = 24.87, ["Ride"] = 17.99, ["Fly|Ride"] = 64.94, ["Neon"] = 13.11, ["Neon|Fly"] = 50.87, ["Neon|Ride"] = 31.82, ["Neon|Fly|Ride"] = 92.22, ["Mega"] = 85.26, ["Mega|Ride"] = 125.03, ["Mega|Fly|Ride"] = 216.57}},
    ["rbxassetid://76035105070441"] = {name = "Fairy Bat Dragon", prices = {["default"] = 846.57, ["Fly"] = 1011.94, ["Ride"] = 944.99, ["Fly|Ride"] = 918.75, ["Neon"] = 2777.7, ["Neon|Ride"] = 2525.57, ["Neon|Fly|Ride"] = 2189.7, ["Mega|Fly|Ride"] = 5511.19}},
    ["rbxassetid://105346917979221"] = {name = "Aurora Fox", prices = {["default"] = 212.63, ["Fly"] = 307.74, ["Ride"] = 183.88, ["Fly|Ride"] = 216.57, ["Neon"] = 621.12, ["Neon|Ride"] = 577.5, ["Neon|Fly|Ride"] = 675.93, ["Mega"] = 10820.72, ["Mega|Ride"] = 2813.4, ["Mega|Fly|Ride"] = 2631.27}},
    ["rbxassetid://120475294381736"] = {name = "Glormy Hound", prices = {["default"] = 84, ["Fly"] = 154.45, ["Ride"] = 78.75, ["Fly|Ride"] = 157.13, ["Neon|Ride"] = 316, ["Neon|Fly|Ride"] = 503.66, ["Mega|Ride"] = 1465.14, ["Mega|Fly|Ride"] = 1460.82}},
    ["rbxassetid://15570696642"] = {name = "Glacier Kitsune", prices = {["default"] = 147, ["Fly"] = 196.88, ["Ride"] = 167.73, ["Fly|Ride"] = 210, ["Neon"] = 638.44, ["Neon|Ride"] = 720.67, ["Neon|Fly|Ride"] = 726.89, ["Mega"] = 10820.72, ["Mega|Fly|Ride"] = 1968.75}},
    ["rbxassetid://16548792521"] = {name = "Golden Hamster", prices = {["default"] = 26.02, ["Fly"] = 131.25, ["Ride"] = 31.48, ["Fly|Ride"] = 59.07, ["Neon"] = 157.5, ["Neon|Ride"] = 114.48, ["Neon|Fly|Ride"] = 275.63, ["Mega|Ride"] = 721.75, ["Mega|Fly|Ride"] = 1042.05}},
    ["rbxassetid://12935498875"] = {name = "Field Mouse", prices = {["default"] = 269.07, ["Ride"] = 317.62, ["Fly|Ride"] = 864.6, ["Neon"] = 1584.98, ["Neon|Ride"] = 973.88, ["Neon|Fly|Ride"] = 933.84, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 3505.92}},
    ["rbxassetid://16548793509"] = {name = "Diamond Hamster", prices = {["default"] = 105.13, ["Ride"] = 118.13, ["Fly|Ride"] = 145.02, ["Mega|Fly|Ride"] = 2885.9}},
    ["rbxassetid://78823655016197"] = {name = "Jekyll Hydra", prices = {["default"] = 1115.63, ["Ride"] = 945, ["Fly|Ride"] = 1050, ["Neon"] = 13125, ["Neon|Ride"] = 3535.14, ["Neon|Fly|Ride"] = 4081.59, ["Mega"] = 51939.41, ["Mega|Fly|Ride"] = 15367.57}},
    ["rbxassetid://96735424372947"] = {name = "Glormy Dolphin", prices = {["default"] = 13.13, ["Fly"] = 60.37, ["Ride"] = 29.22, ["Neon"] = 52.5, ["Neon|Ride"] = 72.58, ["Neon|Fly|Ride"] = 246.75, ["Mega"] = 303.19, ["Mega|Ride"] = 292.69, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://16898331554"] = {name = "Princess Capuchin Monkey", prices = {["default"] = 47.7, ["Fly"] = 46.11, ["Ride"] = 67.35, ["Fly|Ride"] = 164.5, ["Neon"] = 163.41, ["Neon|Ride"] = 389.57, ["Neon|Fly|Ride"] = 393.75, ["Mega|Fly|Ride"] = 1286.25}},
    ["rbxassetid://4315743450"] = {name = "Queen Bee", prices = {["default"] = 73.38, ["Fly"] = 81.84, ["Ride"] = 76.11, ["Fly|Ride"] = 87.24, ["Neon|Ride"] = 413.36, ["Neon|Fly|Ride"] = 367.92, ["Mega|Fly|Ride"] = 1218.42}},
    ["rbxassetid://5067924789"] = {name = "Monkey King", prices = {["default"] = 2309.16, ["Ride"] = 1075.89, ["Fly|Ride"] = 1023.75, ["Neon|Ride"] = 3937.5, ["Neon|Fly|Ride"] = 5775, ["Mega|Fly|Ride"] = 15750}},
    ["rbxassetid://10284283561"] = {name = "Black-Chested Pheasant", prices = {["default"] = 399.93, ["Fly"] = 340.01, ["Ride"] = 414.92, ["Fly|Ride"] = 518.33, ["Neon|Fly|Ride"] = 1260}},
    ["rbxassetid://15504845135"] = {name = "Candy Hare", prices = {["default"] = 112.88, ["Ride"] = 123.33, ["Fly|Ride"] = 210, ["Neon"] = 548.63, ["Neon|Ride"] = 420, ["Neon|Fly|Ride"] = 525, ["Mega"] = 4328.29, ["Mega|Fly|Ride"] = 1746.93}},
    ["rbxassetid://11758575657"] = {name = "Lunar Moon Bear", prices = {["default"] = 7.85, ["Fly"] = 45.94, ["Ride"] = 20.98, ["Fly|Ride"] = 61.51, ["Neon"] = 84.41, ["Neon|Ride"] = 64.99, ["Neon|Fly|Ride"] = 148.1, ["Mega"] = 590.63, ["Mega|Ride"] = 606.4, ["Mega|Fly|Ride"] = 621.12}},
    ["rbxassetid://10318105392"] = {name = "Green Butterfly", prices = {["default"] = 38.98, ["Fly"] = 45.93, ["Ride"] = 45.7, ["Fly|Ride"] = 99.14, ["Neon"] = 215.25, ["Neon|Ride"] = 171.13, ["Neon|Fly|Ride"] = 140.44, ["Mega"] = 2077.69, ["Mega|Ride"] = 1298.5, ["Mega|Fly|Ride"] = 1049.99}},
    ["rbxassetid://84813815094145"] = {name = "Mermicorn", prices = {["default"] = 1298.5, ["Fly"] = 1613.53, ["Ride"] = 1099.08, ["Fly|Ride"] = 1365, ["Neon"] = 4761.12, ["Neon|Fly|Ride"] = 3936.19, ["Mega|Fly|Ride"] = 15581.83}},
    ["rbxassetid://4507163112"] = {name = "Christmas Egg", prices = {["default"] = 787.5}},
    ["rbxassetid://14689005829"] = {name = "Blazing Lion", prices = {["default"] = 4068.74, ["Ride"] = 4003.13, ["Fly|Ride"] = 4134.38, ["Neon|Ride"] = 31013.25, ["Neon|Fly|Ride"] = 14437.5, ["Mega|Fly|Ride"] = 92337.47}},
    ["rbxassetid://123647431892215"] = {name = "Hero Gibbon", prices = {["default"] = 138.07, ["Fly"] = 144.37, ["Ride"] = 146.09, ["Fly|Ride"] = 367.5, ["Neon"] = 1730.25, ["Neon|Ride"] = 649.26, ["Neon|Fly|Ride"] = 938.18, ["Mega"] = 6492.44, ["Mega|Ride"] = 3448.58, ["Mega|Fly|Ride"] = 3446.02}},
    ["rbxassetid://106457467498193"] = {name = "Scorching Kaijunior", prices = {["default"] = 76.13, ["Fly"] = 140.68, ["Ride"] = 104.99, ["Fly|Ride"] = 336, ["Neon"] = 1153.5, ["Neon|Ride"] = 430.67, ["Neon|Fly|Ride"] = 514.5, ["Mega|Ride"] = 1558.19, ["Mega|Fly|Ride"] = 1587.42}},
    ["rbxassetid://10926054030"] = {name = "Chimera", prices = {["default"] = 10.24, ["Fly"] = 131.25, ["Ride"] = 28.65, ["Fly|Ride"] = 77.93, ["Neon"] = 58.45, ["Neon|Fly"] = 95.23, ["Neon|Ride"] = 73.84, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 336, ["Mega|Ride"] = 449.08, ["Mega|Fly|Ride"] = 570.26}},
    ["rbxassetid://9490242683"] = {name = "Golden King Penguin", prices = {["default"] = 15.75, ["Fly"] = 32.08, ["Ride"] = 26.64, ["Fly|Ride"] = 52.5, ["Neon|Ride"] = 152.14, ["Neon|Fly|Ride"] = 275.63, ["Mega"] = 1312.5, ["Mega|Fly|Ride"] = 665.54}},
    ["rbxassetid://17119623510"] = {name = "Mushroom Friend", prices = {["default"] = 16.52, ["Fly"] = 145.02, ["Ride"] = 31.14, ["Fly|Ride"] = 103.74, ["Neon"] = 145.02, ["Neon|Ride"] = 84.71, ["Neon|Fly|Ride"] = 137.44, ["Mega"] = 908.19, ["Mega|Ride"] = 2535.53, ["Mega|Fly|Ride"] = 768.71}},
    ["rbxassetid://17174656536"] = {name = "Golden Tortoise Beetle", prices = {["default"] = 3.93, ["Fly"] = 39.38, ["Ride"] = 27.57, ["Fly|Ride"] = 57.75, ["Neon"] = 23.55, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 38.27, ["Neon|Fly|Ride"] = 128.78, ["Mega"] = 229.69, ["Mega|Ride"] = 387.4, ["Mega|Fly|Ride"] = 454.37}},
    ["rbxassetid://84310117840681"] = {name = "Super Saru", prices = {["default"] = 24.64, ["Ride"] = 51.96, ["Fly|Ride"] = 154.51, ["Neon"] = 142.85, ["Neon|Fly|Ride"] = 367.5, ["Mega"] = 577.5, ["Mega|Ride"] = 528.94, ["Mega|Fly|Ride"] = 721.75}},
    ["rbxassetid://77177643028234"] = {name = "Phantom Dragon", prices = {["default"] = 232, ["Fly"] = 196.88, ["Ride"] = 170.62, ["Fly|Ride"] = 307.74, ["Neon"] = 735.82, ["Neon|Ride"] = 656.23, ["Neon|Fly|Ride"] = 690.37, ["Mega"] = 6562.5, ["Mega|Ride"] = 3608.72, ["Mega|Fly|Ride"] = 2594.82}},
    ["rbxassetid://6245080265"] = {name = "Metal Ox", prices = {["default"] = 2.1, ["Fly"] = 20.57, ["Ride"] = 14.78, ["Fly|Ride"] = 44.62, ["Neon"] = 12.95, ["Neon|Fly"] = 94.16, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 59.07, ["Mega"] = 194.79, ["Mega|Ride"] = 176.39, ["Mega|Fly|Ride"] = 216.43}},
    ["rbxassetid://3181728194"] = {name = "Unicorn", prices = {["default"] = 39.38, ["Fly"] = 80.09, ["Ride"] = 72.19, ["Fly|Ride"] = 140.03, ["Neon"] = 170.46, ["Neon|Fly"] = 455.26, ["Neon|Ride"] = 197.33, ["Neon|Fly|Ride"] = 282.19, ["Mega"] = 577.49, ["Mega|Ride"] = 672.61, ["Mega|Fly|Ride"] = 606.38}},
    ["rbxassetid://4708551322"] = {name = "Turtle", prices = {["default"] = 971.25, ["Ride"] = 971.24, ["Fly|Ride"] = 891.19, ["Neon|Ride"] = 1837.5, ["Neon|Fly|Ride"] = 1863.75, ["Mega|Fly|Ride"] = 3934.88}},
    ["rbxassetid://5721844281"] = {name = "T-Rex", prices = {["default"] = 41.99, ["Fly"] = 107.62, ["Ride"] = 45.93, ["Fly|Ride"] = 90.56, ["Neon"] = 262.5, ["Neon|Ride"] = 223.74, ["Neon|Fly|Ride"] = 277.46, ["Mega"] = 1575, ["Mega|Fly|Ride"] = 1404.55}},
    ["rbxassetid://16127039676"] = {name = "Midnight Dragon", prices = {["default"] = 317.63, ["Ride"] = 322.47, ["Fly|Ride"] = 341.3, ["Neon|Ride"] = 1246.88, ["Neon|Fly|Ride"] = 994.88, ["Mega|Fly|Ride"] = 4204.83}},
    ["rbxassetid://7734925172"] = {name = "Halloween White Ghost Dragon", prices = {["default"] = 98.43, ["Fly"] = 115.59, ["Ride"] = 95.48, ["Fly|Ride"] = 139.37, ["Neon|Fly"] = 577.85, ["Neon|Ride"] = 616.88, ["Neon|Fly|Ride"] = 463.15, ["Mega|Fly|Ride"] = 1757.3}},
    ["rbxassetid://18508016126"] = {name = "Bush Elephant", prices = {["default"] = 525, ["Ride"] = 630, ["Fly|Ride"] = 682.5, ["Neon|Fly|Ride"] = 2130.23, ["Mega|Fly|Ride"] = 7297.48}},
    ["rbxassetid://78218981883168"] = {name = "Coconut Friend", prices = {["default"] = 17.04, ["Fly"] = 115.8, ["Ride"] = 39.38, ["Fly|Ride"] = 70.33, ["Neon"] = 69.17, ["Neon|Fly"] = 186.14, ["Neon|Ride"] = 93.08, ["Neon|Fly|Ride"] = 209.93, ["Mega"] = 432.84, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://4184878050"] = {name = "Evil Unicorn", prices = {["default"] = 3675, ["Ride"] = 4200, ["Fly|Ride"] = 3740.63, ["Neon"] = 13830.12, ["Neon|Fly|Ride"] = 6729.19, ["Mega|Fly|Ride"] = 23371.69}},
    ["rbxassetid://103896000727935"] = {name = "Aestus", prices = {["default"] = 65.58, ["Fly"] = 101.73, ["Ride"] = 84, ["Fly|Ride"] = 112.54, ["Neon"] = 307.74, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 416.76, ["Mega"] = 2164.15, ["Mega|Fly|Ride"] = 1266.57}},
    ["rbxassetid://9922229151"] = {name = "Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 17.07, ["Fly|Ride"] = 52.5, ["Neon"] = 8.66, ["Neon|Fly"] = 50.77, ["Neon|Ride"] = 42.21, ["Neon|Fly|Ride"] = 105, ["Mega"] = 97.11, ["Mega|Fly"] = 451.5, ["Mega|Ride"] = 129.87, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://82820245821381"] = {name = "Temple Friend", prices = {["default"] = 2.63, ["Ride"] = 21.66, ["Fly|Ride"] = 60.61, ["Neon"] = 14.44, ["Neon|Ride"] = 43.3, ["Neon|Fly|Ride"] = 129.94, ["Mega"] = 188.29, ["Mega|Ride"] = 154.88, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://6404812861"] = {name = "Diamond Ladybug", prices = {["default"] = 45.92, ["Fly"] = 63.87, ["Ride"] = 52.5, ["Fly|Ride"] = 72.19, ["Neon|Ride"] = 721.75, ["Neon|Fly|Ride"] = 393.75, ["Mega|Fly|Ride"] = 1406.71}},
    ["rbxassetid://107535752953647"] = {name = "Strawberry Tortle", prices = {["default"] = 636.3, ["Ride"] = 699.07, ["Fly|Ride"] = 881.95, ["Neon"] = 3605.47, ["Neon|Fly|Ride"] = 3412.5, ["Mega|Fly|Ride"] = 12746.82}},
    ["rbxassetid://95844539868957"] = {name = "Amethyst Penguin", prices = {["default"] = 3084.38, ["Ride"] = 3150, ["Fly|Ride"] = 3675}},
    ["rbxassetid://6240249282"] = {name = "Guardian Lion", prices = {["default"] = 28.17, ["Fly"] = 38.96, ["Ride"] = 31.5, ["Fly|Ride"] = 45.94, ["Neon|Ride"] = 129.87, ["Neon|Fly|Ride"] = 132.41, ["Mega"] = 2596.98, ["Mega|Ride"] = 2019.22, ["Mega|Fly|Ride"] = 649.26}},
    ["rbxassetid://11496077150"] = {name = "Ice Moth Dragon", prices = {["default"] = 11.92, ["Fly"] = 46.13, ["Ride"] = 24.92, ["Fly|Ride"] = 69.57, ["Neon"] = 60.38, ["Neon|Fly"] = 141.77, ["Neon|Ride"] = 71.51, ["Neon|Fly|Ride"] = 128.63, ["Mega"] = 456.79, ["Mega|Ride"] = 418.79, ["Mega|Fly|Ride"] = 406.65}},
    ["rbxassetid://5862774166"] = {name = "Skele-Rex", prices = {["default"] = 48.38, ["Fly"] = 260.01, ["Ride"] = 44.55, ["Fly|Ride"] = 78.75, ["Neon|Ride"] = 246.75, ["Neon|Fly|Ride"] = 301.88, ["Mega|Fly|Ride"] = 905.63}},
    ["rbxassetid://11773429123"] = {name = "Nessie", prices = {["default"] = 218.66, ["Fly"] = 229.69, ["Ride"] = 210, ["Fly|Ride"] = 228.38, ["Neon|Ride"] = 836.07, ["Neon|Fly|Ride"] = 1005.27, ["Mega"] = 10820.72, ["Mega|Fly|Ride"] = 2887.5}},
    ["rbxassetid://121782270350526"] = {name = "Dark Choccybunny", prices = {["default"] = 3.41, ["Ride"] = 58.45, ["Fly|Ride"] = 154.45, ["Neon"] = 12.33, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 45.93, ["Neon|Fly|Ride"] = 145.02, ["Mega"] = 112.86, ["Mega|Fly"] = 656.25, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://129591977577854"] = {name = "Ballet Swan", prices = {["default"] = 124.69, ["Fly"] = 567, ["Ride"] = 157.5, ["Fly|Ride"] = 231.58, ["Neon"] = 1047.38, ["Neon|Fly"] = 721.75, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 562.69, ["Mega|Ride"] = 2294, ["Mega|Fly|Ride"] = 1837.5}},
    ["rbxassetid://9669227320"] = {name = "Zodiac Minion Chick", prices = {["default"] = 2.1, ["Fly"] = 25.36, ["Ride"] = 18.34, ["Fly|Ride"] = 43.32, ["Neon"] = 19.5, ["Neon|Fly"] = 51.96, ["Neon|Ride"] = 43.3, ["Neon|Fly|Ride"] = 105, ["Mega"] = 249.38, ["Mega|Ride"] = 252, ["Mega|Fly|Ride"] = 374.07}},
    ["rbxassetid://13462536955"] = {name = "Caelum Cervi", prices = {["default"] = 249.38, ["Fly"] = 287.84, ["Ride"] = 183.75, ["Fly|Ride"] = 358.18, ["Neon"] = 1537.46, ["Neon|Ride"] = 2459.47, ["Neon|Fly|Ride"] = 1139.84, ["Mega"] = 10820.72, ["Mega|Fly|Ride"] = 4456.77}},
    ["rbxassetid://10137833794"] = {name = "Green-Chested Pheasant", prices = {["default"] = 11.82, ["Fly"] = 52.5, ["Ride"] = 26.24, ["Fly|Ride"] = 72.52, ["Neon"] = 72.52, ["Neon|Fly"] = 111.47, ["Neon|Ride"] = 145.02, ["Neon|Fly|Ride"] = 145, ["Mega|Ride"] = 605.97, ["Mega|Fly|Ride"] = 524.72}},
    ["rbxassetid://16994954002"] = {name = "Brachiosaurus", prices = {["default"] = 3.92, ["Ride"] = 23.62, ["Neon"] = 6.57, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 108.23, ["Mega"] = 91.88, ["Mega|Fly"] = 108.23, ["Mega|Ride"] = 119.31, ["Mega|Fly|Ride"] = 204.81}},
    ["rbxassetid://121938982134212"] = {name = "Gecko Ducky", prices = {["default"] = 2.1, ["Neon"] = 3.29, ["Mega"] = 20.87}},
    ["rbxassetid://17649624018"] = {name = "Kid Goat", prices = {["default"] = 2.1, ["Ride"] = 40.53, ["Neon"] = 11.91, ["Neon|Ride"] = 32.48, ["Neon|Fly|Ride"] = 214.31, ["Mega"] = 61.69, ["Mega|Fly"] = 116.82, ["Mega|Ride"] = 84.67, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://4440867127"] = {name = "Chicken", prices = {["default"] = 54.12, ["Fly"] = 525, ["Ride"] = 98.43, ["Fly|Ride"] = 262.5, ["Neon"] = 343.88, ["Neon|Ride"] = 389.82, ["Neon|Fly|Ride"] = 463.15, ["Mega|Fly|Ride"] = 1900.5}},
    ["rbxassetid://5721844165"] = {name = "Tasmanian Tiger", prices = {["default"] = 2.1, ["Fly"] = 26.23, ["Ride"] = 16.94, ["Fly|Ride"] = 131.25, ["Neon"] = 46.18, ["Neon|Ride"] = 26.22, ["Neon|Fly|Ride"] = 59.06, ["Mega"] = 141.06, ["Mega|Fly|Ride"] = 274.32}},
    ["rbxassetid://14146063876"] = {name = "Cockroach", prices = {["default"] = 7.86, ["Ride"] = 71.47, ["Neon"] = 76.11, ["Neon|Fly"] = 138.32, ["Neon|Ride"] = 278.6, ["Mega"] = 539.97, ["Mega|Ride"] = 402.29, ["Mega|Fly|Ride"] = 519.41}},
    ["rbxassetid://135555287601448"] = {name = "Rubber Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 28.88, ["Mega"] = 15.75, ["Mega|Ride"] = 42.3, ["Mega|Fly|Ride"] = 145.02}},
    ["rbxassetid://9664487060"] = {name = "Ant", prices = {["default"] = 2.1, ["Fly"] = 17.32, ["Ride"] = 10.84, ["Fly|Ride"] = 30.19, ["Neon"] = 2.1, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 15.43, ["Neon|Fly|Ride"] = 67.45, ["Mega"] = 9.12, ["Mega|Fly"] = 34.59, ["Mega|Ride"] = 17.05, ["Mega|Fly|Ride"] = 58.99}},
    ["rbxassetid://3293758505"] = {name = "Otter", prices = {["default"] = 2.1, ["Fly"] = 19.5, ["Ride"] = 17.07, ["Fly|Ride"] = 39.64, ["Neon"] = 2.1, ["Neon|Fly"] = 38.98, ["Neon|Ride"] = 15.74, ["Neon|Fly|Ride"] = 58.88, ["Mega"] = 17.3, ["Mega|Ride"] = 68.25, ["Mega|Fly|Ride"] = 103.69}},
    ["rbxassetid://79698905581979"] = {name = "Ms. Muffet", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 56.44, ["Neon|Fly|Ride"] = 97.4, ["Mega"] = 13.12, ["Mega|Ride"] = 81.84, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://13620861015"] = {name = "Flying Fish", prices = {["default"] = 2.1, ["Fly"] = 28.5, ["Ride"] = 31.24, ["Fly|Ride"] = 43.65, ["Neon"] = 3.92, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 23.06, ["Neon|Fly|Ride"] = 81.17, ["Mega"] = 26.25, ["Mega|Fly"] = 64.55, ["Mega|Ride"] = 50.87, ["Mega|Fly|Ride"] = 110.25}},
    ["rbxassetid://100439668574210"] = {name = "Jiggly Jerboa", prices = {["default"] = 2.1, ["Neon"] = 4.34, ["Mega"] = 13.13, ["Mega|Ride"] = 131.25}},
    ["rbxassetid://14815828879"] = {name = "Ghost", prices = {["default"] = 2.1, ["Fly"] = 29.25, ["Ride"] = 17.07, ["Fly|Ride"] = 73.6, ["Neon"] = 6.55, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 21.66, ["Neon|Fly|Ride"] = 89.91, ["Mega"] = 59.94, ["Mega|Fly"] = 170.63, ["Mega|Ride"] = 75.57, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://140565380261180"] = {name = "Galapagos Sea Lion", prices = {["default"] = 2.1, ["Ride"] = 26.53, ["Fly|Ride"] = 84.41, ["Neon"] = 2.1, ["Neon|Ride"] = 102.89, ["Neon|Fly|Ride"] = 318.3, ["Mega"] = 12.91, ["Mega|Ride"] = 48.75, ["Mega|Fly|Ride"] = 288.93}},
    ["rbxassetid://14146188240"] = {name = "Bluebottle Fly", prices = {["default"] = 2.1, ["Ride"] = 105, ["Fly|Ride"] = 139.22, ["Neon"] = 14.44, ["Mega"] = 105, ["Mega|Fly"] = 393.75, ["Mega|Fly|Ride"] = 516.48}},
    ["rbxassetid://15930540035"] = {name = "Sandfish", prices = {["default"] = 2.1, ["Ride"] = 56.41, ["Neon"] = 30.19, ["Neon|Ride"] = 46.11, ["Mega"] = 137.82}},
    ["rbxassetid://74774507671765"] = {name = "Island Tarsier", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Neon|Fly"] = 196.88, ["Neon|Ride"] = 32.8, ["Mega"] = 19.3, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 145}},
    ["rbxassetid://9678196095"] = {name = "Mouse", prices = {["default"] = 2.1, ["Fly"] = 29.23, ["Ride"] = 15.74, ["Fly|Ride"] = 78.75, ["Neon"] = 2.1, ["Neon|Fly"] = 25.23, ["Neon|Ride"] = 13.34, ["Neon|Fly|Ride"] = 37.32, ["Mega"] = 9.19, ["Mega|Ride"] = 19.06, ["Mega|Fly|Ride"] = 59.88}},
    ["rbxassetid://100695038890951"] = {name = "Basic Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13104111122"] = {name = "Piranha", prices = {["default"] = 3.94, ["Fly"] = 72.19, ["Ride"] = 217.88, ["Neon"] = 65.62}},
    ["rbxassetid://110856597065248"] = {name = "Bakeneko", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 39.38, ["Neon"] = 7.82, ["Neon|Ride"] = 37.89, ["Neon|Fly|Ride"] = 67.1, ["Mega"] = 26.25, ["Mega|Fly"] = 58.45, ["Mega|Ride"] = 41.97, ["Mega|Fly|Ride"] = 123.37}},
    ["rbxassetid://128979941112615"] = {name = "Dirty Ducky", prices = {["default"] = 2.63, ["Ride"] = 59.07, ["Neon"] = 15.72, ["Mega"] = 72.19, ["Mega|Ride"] = 231.58, ["Mega|Fly|Ride"] = 228.15}},
    ["rbxassetid://12479656052"] = {name = "Maleo Bird", prices = {["default"] = 2.83, ["Fly"] = 19.69, ["Ride"] = 20.22, ["Fly|Ride"] = 196.95, ["Neon"] = 22.98, ["Neon|Fly"] = 92.22, ["Neon|Ride"] = 90.57, ["Neon|Fly|Ride"] = 361.43, ["Mega"] = 162.32, ["Mega|Fly|Ride"] = 432.84}},
    ["rbxassetid://3200646599"] = {name = "Cat", prices = {["default"] = 2.1, ["Fly"] = 12.47, ["Ride"] = 24.81, ["Fly|Ride"] = 36.8, ["Neon"] = 2.1, ["Neon|Fly"] = 15.74, ["Neon|Ride"] = 13.13, ["Neon|Fly|Ride"] = 31.49, ["Mega"] = 10.47, ["Mega|Fly"] = 29.23, ["Mega|Ride"] = 21, ["Mega|Fly|Ride"] = 55.13}},
    ["rbxassetid://12479810452"] = {name = "Bali Starling", prices = {["default"] = 2.1, ["Fly"] = 21.66, ["Ride"] = 27.53, ["Fly|Ride"] = 50.06, ["Neon"] = 19.69, ["Neon|Ride"] = 90.57, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 154.45, ["Mega|Ride"] = 288.93, ["Mega|Fly|Ride"] = 332.07}},
    ["rbxassetid://9982819219"] = {name = "Dugong", prices = {["default"] = 9.19, ["Fly|Ride"] = 154.45, ["Neon"] = 64.31, ["Neon|Ride"] = 307.74, ["Neon|Fly|Ride"] = 262.5, ["Mega|Ride"] = 432.84, ["Mega|Fly|Ride"] = 575.68}},
    ["rbxassetid://3181727229"] = {name = "Buffalo", prices = {["default"] = 2.1, ["Fly"] = 16.25, ["Ride"] = 15.25, ["Neon"] = 2.1, ["Neon|Fly"] = 29.22, ["Neon|Ride"] = 15.36, ["Neon|Fly|Ride"] = 50.32, ["Mega"] = 19.69, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 107.59}},
    ["rbxassetid://99694153348188"] = {name = "Urchin", prices = {["default"] = 2.1, ["Neon"] = 7.86, ["Neon|Ride"] = 62.26, ["Mega"] = 29.23, ["Mega|Fly"] = 122.18, ["Mega|Ride"] = 98.44, ["Mega|Fly|Ride"] = 307.74}},
    ["rbxassetid://84089584046947"] = {name = "Blue Butterfly", prices = {["default"] = 2.1, ["Fly|Ride"] = 131.25, ["Neon"] = 6.57, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 310.37, ["Mega"] = 30.19, ["Mega|Ride"] = 94.5, ["Mega|Fly|Ride"] = 169.41}},
    ["rbxassetid://124485808787576"] = {name = "Tegu", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 2.1, ["Neon|Fly"] = 40.69, ["Neon|Ride"] = 31.14, ["Neon|Fly|Ride"] = 52.48, ["Mega"] = 11.63, ["Mega|Ride"] = 24.92, ["Mega|Fly|Ride"] = 69.17}},
    ["rbxassetid://8938703774"] = {name = "Bullfrog", prices = {["default"] = 2.1, ["Fly"] = 29.23, ["Ride"] = 15.75, ["Fly|Ride"] = 58.97, ["Neon"] = 11.81, ["Neon|Ride"] = 23.82, ["Neon|Fly|Ride"] = 170.58, ["Mega"] = 77.93, ["Mega|Ride"] = 78.75}},
    ["rbxassetid://102746202827395"] = {name = "Hopbop", prices = {["default"] = 2.1, ["Ride"] = 101.07, ["Neon"] = 3.93, ["Mega"] = 36.75, ["Mega|Ride"] = 95.32}},
    ["rbxassetid://6498255997"] = {name = "Stingray", prices = {["default"] = 2.1, ["Fly"] = 14.44, ["Ride"] = 16.79, ["Fly|Ride"] = 34.36, ["Neon"] = 5.39, ["Neon|Fly"] = 69.27, ["Neon|Ride"] = 18.45, ["Neon|Fly|Ride"] = 86.36, ["Mega"] = 114.19, ["Mega|Ride"] = 145.02, ["Mega|Fly|Ride"] = 231.69}},
    ["rbxassetid://13104106555"] = {name = "Mosquito", prices = {["default"] = 5.25, ["Ride"] = 26.25, ["Neon|Ride"] = 288.93, ["Mega"] = 195.57, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 1190.3}},
    ["rbxassetid://5721843483"] = {name = "Ground Sloth", prices = {["default"] = 2.1, ["Fly"] = 31.5, ["Ride"] = 16.99, ["Fly|Ride"] = 38.21, ["Neon"] = 108.34, ["Neon|Fly"] = 62.77, ["Neon|Ride"] = 22.3, ["Neon|Fly|Ride"] = 85.3, ["Mega"] = 162.32, ["Mega|Ride"] = 154.45, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://4506925908"] = {name = "Robin", prices = {["default"] = 2.1, ["Fly"] = 26.24, ["Ride"] = 18.34, ["Fly|Ride"] = 29.23, ["Neon"] = 11.81, ["Neon|Fly"] = 31.5, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 99.1, ["Mega"] = 136.5, ["Mega|Ride"] = 170.97, ["Mega|Fly|Ride"] = 160.13}},
    ["rbxassetid://10382786163"] = {name = "Sado Mole", prices = {["default"] = 2.1, ["Ride"] = 262499.99, ["Neon"] = 41.79, ["Mega"] = 215.34, ["Mega|Ride"] = 432.84}},
    ["rbxassetid://14471275373"] = {name = "Ash Zebra", prices = {["default"] = 10.5, ["Neon"] = 291.03, ["Neon|Ride"] = 288.93}},
    ["rbxassetid://15923574361"] = {name = "Armadillo", prices = {["default"] = 2.62, ["Neon"] = 72.19, ["Neon|Ride"] = 94.5, ["Mega"] = 283.5, ["Mega|Ride"] = 384.95}},
    ["rbxassetid://15921927876"] = {name = "Coyote", prices = {["default"] = 8.67, ["Ride"] = 32.81, ["Neon"] = 61.74, ["Neon|Ride"] = 72.19, ["Mega"] = 262.5, ["Mega|Ride"] = 368.58, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://74353184935672"] = {name = "Sheepdog Ducky", prices = {["default"] = 2.1, ["Neon"] = 3.92, ["Mega"] = 13.11, ["Mega|Ride"] = 63, ["Mega|Fly|Ride"] = 312.21}},
    ["rbxassetid://4748889845"] = {name = "Easter 2020 Egg", prices = {["default"] = 60.37}},
    ["rbxassetid://4752655872"] = {name = "Chick", prices = {["default"] = 3.15, ["Fly"] = 29.23, ["Ride"] = 24.91, ["Fly|Ride"] = 49.88, ["Neon"] = 40.69, ["Neon|Fly"] = 43.3, ["Neon|Ride"] = 37.91, ["Neon|Fly|Ride"] = 96.5, ["Mega"] = 236.25, ["Mega|Ride"] = 255.39, ["Mega|Fly|Ride"] = 257.25}},
    ["rbxassetid://17174085645"] = {name = "Garden Snake", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Fly|Ride"] = 61.37, ["Neon"] = 3.93, ["Neon|Ride"] = 20.35, ["Neon|Fly|Ride"] = 63, ["Mega"] = 34.13, ["Mega|Ride"] = 49.88, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://17661844380"] = {name = "Show Pony", prices = {["default"] = 2.1, ["Ride"] = 110.39, ["Fly|Ride"] = 108.23, ["Neon"] = 3.92, ["Neon|Ride"] = 26.24, ["Neon|Fly|Ride"] = 111.57, ["Mega"] = 38.06, ["Mega|Ride"] = 55.08, ["Mega|Fly|Ride"] = 322.47}},
    ["rbxassetid://8077196440"] = {name = "Walrus", prices = {["default"] = 2.1, ["Fly"] = 45.83, ["Ride"] = 27.4, ["Fly|Ride"] = 62.27, ["Neon"] = 8.28, ["Neon|Ride"] = 17.33, ["Neon|Fly|Ride"] = 129.94, ["Mega"] = 83.77, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://13104118499"] = {name = "Liger", prices = {["default"] = 4.72, ["Ride"] = 32.75, ["Neon"] = 40.69, ["Neon|Ride"] = 865.67, ["Mega"] = 233.63, ["Mega|Ride"] = 265.13, ["Mega|Fly|Ride"] = 664.41}},
    ["rbxassetid://120937667166493"] = {name = "Aye Aye", prices = {["default"] = 2.1, ["Ride"] = 30.81, ["Neon"] = 3.68, ["Mega"] = 12.7, ["Mega|Ride"] = 77.44, ["Mega|Fly|Ride"] = 118.13}},
    ["rbxassetid://3199974297"] = {name = "Cracked Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15348350458"] = {name = "Beluga Whale", prices = {["default"] = 2.1, ["Fly"] = 20.74, ["Ride"] = 16.25, ["Fly|Ride"] = 72.52, ["Neon"] = 3.82, ["Neon|Fly"] = 38.58, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 62.26, ["Mega"] = 30.19, ["Mega|Fly"] = 101.73, ["Mega|Ride"] = 42, ["Mega|Fly|Ride"] = 113.77}},
    ["rbxassetid://7126719464"] = {name = "Wolpertinger", prices = {["default"] = 2.1, ["Fly"] = 17.19, ["Ride"] = 16.25, ["Fly|Ride"] = 45.93, ["Neon"] = 5.24, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 18.23, ["Neon|Fly|Ride"] = 59.74, ["Mega"] = 61.69, ["Mega|Ride"] = 114.8, ["Mega|Fly|Ride"] = 106.85}},
    ["rbxassetid://125112456358906"] = {name = "Frankenfeline", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Fly|Ride"] = 74.82, ["Neon"] = 3.83, ["Neon|Ride"] = 65.3, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 21, ["Mega|Ride"] = 36.75, ["Mega|Fly|Ride"] = 115.34}},
    ["rbxassetid://80556114592490"] = {name = "Japanese Snow Fairy", prices = {["default"] = 2.1, ["Neon"] = 3.93, ["Neon|Fly"] = 118.13, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 13.13, ["Mega|Fly"] = 99.74, ["Mega|Ride"] = 52.38, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://124671555129102"] = {name = "Ratatoskr", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 24.43, ["Neon"] = 3.94, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 29.23, ["Neon|Fly|Ride"] = 374.06, ["Mega"] = 21.66, ["Mega|Fly"] = 84, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 97.12}},
    ["rbxassetid://116184296449988"] = {name = "Pinkypillar", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 52.5, ["Mega"] = 15.75, ["Mega|Ride"] = 112.88}},
    ["rbxassetid://74353532164157"] = {name = "Red Panda Ducky", prices = {["default"] = 2.1, ["Ride"] = 115.8, ["Neon"] = 3.84, ["Neon|Fly"] = 145.02, ["Neon|Ride"] = 93.19, ["Neon|Fly|Ride"] = 420, ["Mega"] = 19.26, ["Mega|Ride"] = 93.4}},
    ["rbxassetid://4708551264"] = {name = "Bandicoot", prices = {["default"] = 2.1, ["Fly"] = 17287.66, ["Ride"] = 16.16, ["Fly|Ride"] = 105, ["Neon"] = 3.86, ["Neon|Fly"] = 29.23, ["Neon|Ride"] = 19, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 36.71, ["Mega|Ride"] = 55.2, ["Mega|Fly|Ride"] = 65.63}},
    ["rbxassetid://12480314681"] = {name = "Malaysian Tapir", prices = {["default"] = 28.14, ["Ride"] = 53.03, ["Neon"] = 103.35, ["Mega"] = 570.26, ["Mega|Ride"] = 418.69, ["Mega|Fly|Ride"] = 561.1}},
    ["rbxassetid://17482380743"] = {name = "Classic Teapot", prices = {["default"] = 3.93, ["Ride"] = 30.19, ["Fly|Ride"] = 196.88, ["Neon"] = 57.75, ["Mega"] = 183.75}},
    ["rbxassetid://14146142724"] = {name = "Mongoose", prices = {["default"] = 2.37, ["Fly|Ride"] = 422.03, ["Neon"] = 24.93, ["Neon|Ride"] = 30.18, ["Mega"] = 150.94, ["Mega|Ride"] = 145.02, ["Mega|Fly|Ride"] = 182.2}},
    ["rbxassetid://3181727351"] = {name = "Dog", prices = {["default"] = 2.1, ["Fly"] = 12.34, ["Ride"] = 11.78, ["Neon"] = 2.1, ["Neon|Fly"] = 19.5, ["Neon|Ride"] = 10.5, ["Neon|Fly|Ride"] = 30.19, ["Mega"] = 10.47, ["Mega|Fly"] = 21.66, ["Mega|Ride"] = 23.06, ["Mega|Fly|Ride"] = 53.8}},
    ["rbxassetid://14267322852"] = {name = "Angelfish", prices = {["default"] = 3.94, ["Neon"] = 21.61, ["Neon|Fly"] = 145.02, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 91.88, ["Mega|Ride"] = 137.82, ["Mega|Fly|Ride"] = 216.43}},
    ["rbxassetid://110130591707207"] = {name = "California Condor", prices = {["default"] = 2.1, ["Ride"] = 28.88, ["Neon"] = 2.1, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 32.48, ["Neon|Fly|Ride"] = 78.61, ["Mega"] = 11.82, ["Mega|Fly"] = 39.38, ["Mega|Ride"] = 45.89, ["Mega|Fly|Ride"] = 214.6}},
    ["rbxassetid://123567499475377"] = {name = "Forest Sprite", prices = {["default"] = 2.1, ["Ride"] = 56.27, ["Neon"] = 2.1, ["Neon|Fly"] = 42, ["Mega"] = 10.5, ["Mega|Ride"] = 98.44}},
    ["rbxassetid://8663441035"] = {name = "Lunar White Tiger", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Fly|Ride"] = 49.32, ["Neon"] = 11.82, ["Neon|Ride"] = 23.13, ["Neon|Fly|Ride"] = 112.88, ["Mega"] = 97.29, ["Mega|Ride"] = 141.75, ["Mega|Fly|Ride"] = 250.84}},
    ["rbxassetid://16000498338"] = {name = "Groundhog", prices = {["default"] = 211.25, ["Ride"] = 245.65, ["Fly|Ride"] = 344.11, ["Neon"] = 1043.14, ["Neon|Ride"] = 1154.58, ["Neon|Fly|Ride"] = 1010.67, ["Mega"] = 8656.57, ["Mega|Fly|Ride"] = 6492.44}},
    ["rbxassetid://73268582142443"] = {name = "Kelp Raider", prices = {["default"] = 2.1, ["Fly|Ride"] = 154.45, ["Neon"] = 7.87, ["Neon|Ride"] = 47.25, ["Mega"] = 91.87, ["Mega|Fly|Ride"] = 393.37}},
    ["rbxassetid://16369178617"] = {name = "Ornate Horned Frog", prices = {["default"] = 3.93, ["Fly"] = 103.68, ["Ride"] = 42, ["Neon"] = 16.26, ["Neon|Ride"] = 77.93, ["Neon|Fly|Ride"] = 257.25, ["Mega"] = 229.41, ["Mega|Ride"] = 410.37, ["Mega|Fly|Ride"] = 414.92}},
    ["rbxassetid://6245080170"] = {name = "Lunar Ox", prices = {["default"] = 2.1, ["Fly"] = 22.32, ["Ride"] = 14.38, ["Fly|Ride"] = 42.81, ["Neon"] = 6.57, ["Neon|Fly"] = 43.32, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 61.69, ["Mega"] = 57.75, ["Mega|Ride"] = 67.1, ["Mega|Fly|Ride"] = 115.8}},
    ["rbxassetid://92652981666929"] = {name = "Starmite", prices = {["default"] = 2.1, ["Fly"] = 36.81, ["Ride"] = 22.32, ["Fly|Ride"] = 125.54, ["Neon"] = 8.49, ["Neon|Fly"] = 43.3, ["Neon|Ride"] = 91.88, ["Mega"] = 277.03, ["Mega|Ride"] = 288.93}},
    ["rbxassetid://9482496753"] = {name = "King Penguin", prices = {["default"] = 3.83, ["Fly"] = 26.24, ["Ride"] = 16.68, ["Fly|Ride"] = 48.57, ["Neon"] = 24.19, ["Neon|Ride"] = 64.94, ["Neon|Fly|Ride"] = 92.53, ["Mega"] = 144.38, ["Mega|Ride"] = 264.04, ["Mega|Fly|Ride"] = 272.7}},
    ["rbxassetid://10489161125"] = {name = "Tanuki", prices = {["default"] = 10.5, ["Ride"] = 43.34, ["Fly|Ride"] = 246.75, ["Neon"] = 47.62, ["Neon|Fly|Ride"] = 642.76, ["Mega"] = 189, ["Mega|Ride"] = 225.08, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://7126720060"] = {name = "Wyvern", prices = {["default"] = 2.1, ["Fly"] = 18.35, ["Ride"] = 17.07, ["Fly|Ride"] = 41.47, ["Neon"] = 36.75, ["Neon|Fly"] = 41.13, ["Neon|Ride"] = 32.47, ["Neon|Fly|Ride"] = 62.98, ["Mega"] = 233.63, ["Mega|Ride"] = 279.2, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://4506925800"] = {name = "Swan", prices = {["default"] = 63, ["Fly"] = 101.85, ["Ride"] = 91.8, ["Fly|Ride"] = 129.94, ["Neon"] = 359.26, ["Neon|Fly"] = 394.42, ["Neon|Ride"] = 357.89, ["Neon|Fly|Ride"] = 396.03, ["Mega|Ride"] = 1443.5, ["Mega|Fly|Ride"] = 1471.32}},
    ["rbxassetid://13621428133"] = {name = "Tortuga de la Isla", prices = {["default"] = 248.27, ["Fly"] = 384.95, ["Ride"] = 297.94, ["Fly|Ride"] = 361.43, ["Neon|Ride"] = 1089.65, ["Neon|Fly|Ride"] = 994.44, ["Mega"] = 10820.72, ["Mega|Fly|Ride"] = 4617.21}},
    ["rbxassetid://6684832189"] = {name = "Lamb", prices = {["default"] = 76.69, ["Fly"] = 84, ["Ride"] = 94.49, ["Fly|Ride"] = 140.67, ["Neon"] = 367.5, ["Neon|Ride"] = 411.2, ["Neon|Fly|Ride"] = 350.11, ["Mega|Fly|Ride"] = 1587.42}},
    ["rbxassetid://122365328950491"] = {name = "Blossom Snake", prices = {["default"] = 6.57, ["Ride"] = 23.05, ["Fly|Ride"] = 95.23, ["Neon"] = 19.99, ["Neon|Ride"] = 62.26, ["Neon|Fly|Ride"] = 307.74, ["Mega"] = 128.07, ["Mega|Ride"] = 151.5, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://14360919997"] = {name = "Toasty Red Panda", prices = {["default"] = 14.44, ["Ride"] = 23.97, ["Fly|Ride"] = 136.55, ["Neon"] = 42.88, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 288.93, ["Mega"] = 344.61, ["Mega|Ride"] = 311.19, ["Mega|Fly|Ride"] = 865.67}},
    ["rbxassetid://3181727278"] = {name = "Rabbit", prices = {["default"] = 2.1, ["Fly"] = 30.55, ["Ride"] = 14.43, ["Fly|Ride"] = 43.05, ["Neon"] = 3.93, ["Neon|Ride"] = 24.34, ["Neon|Fly|Ride"] = 76.9, ["Mega"] = 39.38, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 122.3}},
    ["rbxassetid://14782579567"] = {name = "Nightmare Owl", prices = {["default"] = 5.25, ["Fly"] = 42, ["Ride"] = 19.5, ["Fly|Ride"] = 65.63, ["Neon"] = 28.88, ["Neon|Ride"] = 89.18, ["Neon|Fly|Ride"] = 101.73, ["Mega"] = 239.15, ["Mega|Ride"] = 922.02, ["Mega|Fly|Ride"] = 864.94}},
    ["rbxassetid://6498256342"] = {name = "Narwhal", prices = {["default"] = 2.1, ["Fly"] = 26.84, ["Ride"] = 16.23, ["Fly|Ride"] = 45.94, ["Neon"] = 15.75, ["Neon|Fly"] = 67.1, ["Neon|Ride"] = 28.35, ["Neon|Fly|Ride"] = 91.49, ["Mega"] = 131.24, ["Mega|Ride"] = 129.83, ["Mega|Fly|Ride"] = 562.69}},
    ["rbxassetid://9227407648"] = {name = "Ibex", prices = {["default"] = 2.1, ["Ride"] = 23.82, ["Fly|Ride"] = 328.13, ["Neon"] = 31.14, ["Neon|Ride"] = 91.88, ["Mega"] = 262.56}},
    ["rbxassetid://16440727263"] = {name = "Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 29.23, ["Ride"] = 15.69, ["Neon"] = 2.1, ["Neon|Ride"] = 21.45, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 11.82, ["Mega|Ride"] = 31.14, ["Mega|Fly|Ride"] = 81.38}},
    ["rbxassetid://10318106327"] = {name = "Yellow Butterfly", prices = {["default"] = 3.1, ["Fly"] = 27.78, ["Ride"] = 26.25, ["Fly|Ride"] = 43.3, ["Neon"] = 13.13, ["Neon|Fly"] = 72.52, ["Neon|Ride"] = 30.64, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 103.69, ["Mega|Ride"] = 127.71, ["Mega|Fly|Ride"] = 173.14}},
    ["rbxassetid://13894169749"] = {name = "Black Kite", prices = {["default"] = 2.1, ["Fly"] = 28.61, ["Ride"] = 19.5, ["Fly|Ride"] = 91.88, ["Neon"] = 19.5, ["Neon|Ride"] = 58.45, ["Neon|Fly|Ride"] = 108.23, ["Mega"] = 108.23, ["Mega|Fly|Ride"] = 271.69}},
    ["rbxassetid://4506925595"] = {name = "Polar Bear", prices = {["default"] = 118.13, ["Ride"] = 148.95, ["Fly|Ride"] = 216.36, ["Neon"] = 668.47, ["Neon|Fly"] = 526.32, ["Neon|Ride"] = 535.64, ["Neon|Fly|Ride"] = 523.69, ["Mega|Fly|Ride"] = 1688.29}},
    ["rbxassetid://14639006189"] = {name = "Canada Goose", prices = {["default"] = 9.63, ["Neon"] = 49.88, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 908.96, ["Mega"] = 281.91, ["Mega|Ride"] = 444.94, ["Mega|Fly|Ride"] = 409.04}},
    ["rbxassetid://5721844402"] = {name = "Triceratops", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 16.94, ["Fly|Ride"] = 67.55, ["Neon"] = 10.5, ["Neon|Fly"] = 154.45, ["Neon|Ride"] = 30.51, ["Neon|Fly|Ride"] = 96.87, ["Mega"] = 244.39, ["Mega|Ride"] = 209.93, ["Mega|Fly|Ride"] = 145.02}},
    ["rbxassetid://83805820117149"] = {name = "Golden Jaguar", prices = {["default"] = 18.94, ["Ride"] = 105.13, ["Fly|Ride"] = 205.41, ["Neon"] = 80.36, ["Neon|Ride"] = 145.02, ["Neon|Fly|Ride"] = 288.93, ["Mega"] = 409.73, ["Mega|Ride"] = 426.57, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://13936754497"] = {name = "Pinocchio", prices = {["default"] = 2.1}},
    ["rbxassetid://17059776562"] = {name = "Ankylosaurus", prices = {["default"] = 2.1, ["Ride"] = 24.08, ["Neon"] = 59.05, ["Neon|Fly|Ride"] = 615.46, ["Mega"] = 521.73, ["Mega|Ride"] = 357.1, ["Mega|Fly|Ride"] = 749.53}},
    ["rbxassetid://3181727813"] = {name = "Horse", prices = {["default"] = 33.59, ["Fly"] = 42, ["Ride"] = 40.73, ["Fly|Ride"] = 58.45, ["Neon|Fly"] = 101818.18, ["Neon|Ride"] = 145.02, ["Neon|Fly|Ride"] = 184.42, ["Mega"] = 2164.15, ["Mega|Fly|Ride"] = 570.94}},
    ["rbxassetid://101098195340953"] = {name = "Mexican Wolf", prices = {["default"] = 2.1, ["Ride"] = 23.82, ["Neon"] = 2.61, ["Neon|Ride"] = 30.18, ["Neon|Fly|Ride"] = 112.07, ["Mega"] = 34.13, ["Mega|Fly"] = 246.72, ["Mega|Ride"] = 85.32, ["Mega|Fly|Ride"] = 198.84}},
    ["rbxassetid://13894408663"] = {name = "Seagull", prices = {["default"] = 2.57, ["Fly"] = 33.55, ["Ride"] = 30.8, ["Neon"] = 31.14, ["Neon|Fly|Ride"] = 170.58, ["Mega"] = 276.29, ["Mega|Fly"] = 384.95, ["Mega|Fly|Ride"] = 227.25}},
    ["rbxassetid://6998403532"] = {name = "Sasquatch", prices = {["default"] = 2.1, ["Fly"] = 28.6, ["Ride"] = 16.37, ["Fly|Ride"] = 50.9, ["Neon"] = 15.79, ["Neon|Ride"] = 24.56, ["Neon|Fly|Ride"] = 62.95, ["Mega"] = 129.89, ["Mega|Ride"] = 128.51, ["Mega|Fly|Ride"] = 251.98}},
    ["rbxassetid://108348392849720"] = {name = "Water Opossum", prices = {["default"] = 2.1, ["Ride"] = 65.63, ["Fly|Ride"] = 128.78, ["Neon"] = 3.29, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 86.58, ["Mega"] = 30.06, ["Mega|Ride"] = 56.39, ["Mega|Fly|Ride"] = 222.92}},
    ["rbxassetid://11758575705"] = {name = "Moon Rabbit", prices = {["default"] = 36.75, ["Ride"] = 72.5, ["Fly|Ride"] = 145.02, ["Neon"] = 160.32, ["Neon|Ride"] = 225.75, ["Neon|Fly|Ride"] = 519.41, ["Mega"] = 669.38, ["Mega|Ride"] = 729.74, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://15922874831"] = {name = "Roadrunner", prices = {["default"] = 3.67, ["Fly"] = 65.63, ["Ride"] = 21.66, ["Fly|Ride"] = 170.62, ["Neon"] = 84.41, ["Mega"] = 207.38, ["Mega|Ride"] = 198.02, ["Mega|Fly|Ride"] = 970.78}},
    ["rbxassetid://6060988175"] = {name = "Snowman", prices = {["default"] = 2.1, ["Fly"] = 32.81, ["Ride"] = 18.38, ["Fly|Ride"] = 43.34, ["Neon"] = 13.9, ["Neon|Fly"] = 101.73, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 82.26, ["Mega"] = 196.67, ["Mega|Ride"] = 101.73, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://12720029414"] = {name = "Wood Pigeon", prices = {["default"] = 89.82, ["Fly"] = 433.13, ["Ride"] = 142.85, ["Neon"] = 18316.2, ["Mega|Ride"] = 1753.5, ["Mega|Fly|Ride"] = 1742.48}},
    ["rbxassetid://136340738568203"] = {name = "Mr Whiskerpips", prices = {["default"] = 8.59, ["Ride"] = 28.67, ["Fly|Ride"] = 65.63, ["Neon"] = 64.32, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 145.02, ["Mega"] = 246.52, ["Mega|Ride"] = 286.12, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://127204329704553"] = {name = "German Shepherd", prices = {["default"] = 105, ["Ride"] = 86.58, ["Fly|Ride"] = 226.84, ["Neon"] = 223.12, ["Neon|Ride"] = 285.48, ["Neon|Fly|Ride"] = 397.46, ["Mega"] = 1038.8, ["Mega|Ride"] = 920.71, ["Mega|Fly|Ride"] = 1089.65}},
    ["rbxassetid://99868640713300"] = {name = "Puptune", prices = {["default"] = 28.88, ["Ride"] = 59.01, ["Fly|Ride"] = 118.13, ["Neon"] = 104.99, ["Neon|Ride"] = 145.02, ["Neon|Fly|Ride"] = 228.67, ["Mega"] = 421.8, ["Mega|Ride"] = 374.07, ["Mega|Fly|Ride"] = 523.69}},
    ["rbxassetid://9993276067"] = {name = "2022 Uplift Butterfly", prices = {["default"] = 12.5, ["Fly"] = 64.94, ["Ride"] = 31.14, ["Neon|Ride"] = 64.94, ["Neon|Fly|Ride"] = 211.8, ["Mega|Ride"] = 541.06, ["Mega|Fly|Ride"] = 472.03}},
    ["rbxassetid://136574776317301"] = {name = "Sweetheart Rat", prices = {["default"] = 14.02, ["Ride"] = 47.55, ["Fly|Ride"] = 288.93, ["Neon"] = 94.12, ["Neon|Ride"] = 117.38, ["Neon|Fly|Ride"] = 288.93, ["Mega"] = 315.98, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 531.57}},
    ["rbxassetid://17649489402"] = {name = "Cow Calf", prices = {["default"] = 9.61, ["Ride"] = 43.3, ["Neon"] = 60.38, ["Neon|Ride"] = 56.44, ["Neon|Fly|Ride"] = 288.93, ["Mega"] = 227.07, ["Mega|Ride"] = 292.76, ["Mega|Fly|Ride"] = 373.05}},
    ["rbxassetid://77869404304609"] = {name = "Budgie Witch", prices = {["default"] = 2.1, ["Fly"] = 55.13, ["Ride"] = 72.52, ["Neon"] = 2.1, ["Neon|Fly"] = 29.23, ["Neon|Ride"] = 39.37, ["Mega"] = 11.82, ["Mega|Fly|Ride"] = 721.75}},
    ["rbxassetid://111676861947081"] = {name = "The Black Dog", prices = {["default"] = 4.38, ["Ride"] = 209.98, ["Neon"] = 15.73, ["Neon|Ride"] = 72.52, ["Mega"] = 85.32, ["Mega|Ride"] = 194.79, ["Mega|Fly|Ride"] = 1082.08}},
    ["rbxassetid://13104122472"] = {name = "Borhyaena Gigantica", prices = {["default"] = 2.62, ["Neon"] = 20.97, ["Neon|Ride"] = 58.45, ["Mega"] = 336, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://105232492496005"] = {name = "Firefighter Gibbon", prices = {["default"] = 3.92, ["Ride"] = 58.45, ["Neon"] = 15.75, ["Neon|Ride"] = 78.73, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 91.88, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 498.1}},
    ["rbxassetid://3409443514"] = {name = "Elephant", prices = {["default"] = 623.44, ["Ride"] = 635.29, ["Fly|Ride"] = 784.88, ["Neon|Ride"] = 1577.68, ["Neon|Fly|Ride"] = 1575, ["Mega|Fly|Ride"] = 5878.95}},
    ["rbxassetid://10137833682"] = {name = "Brown-Chested Pheasant", prices = {["default"] = 9.19, ["Fly"] = 58.45, ["Ride"] = 28.14, ["Fly|Ride"] = 71.47, ["Neon"] = 58.45, ["Neon|Ride"] = 81.48, ["Neon|Fly|Ride"] = 108.23, ["Mega"] = 219.63, ["Mega|Ride"] = 274.86}},
    ["rbxassetid://12490691849"] = {name = "Gecko", prices = {["default"] = 10.35, ["Fly"] = 70.88, ["Ride"] = 22.97, ["Fly|Ride"] = 69.17, ["Neon"] = 40.66, ["Neon|Fly"] = 315, ["Neon|Ride"] = 79.36, ["Neon|Fly|Ride"] = 78.73, ["Mega"] = 270.38, ["Mega|Ride"] = 254.26, ["Mega|Fly|Ride"] = 336}},
    ["rbxassetid://9913459163"] = {name = "Trapdoor Snail", prices = {["default"] = 2.56, ["Ride"] = 37.89, ["Fly|Ride"] = 324.63, ["Neon"] = 22.32, ["Neon|Fly|Ride"] = 108.23, ["Mega"] = 302.54, ["Mega|Ride"] = 216.43, ["Mega|Fly|Ride"] = 457.42}},
    ["rbxassetid://124413732651376"] = {name = "Gumball Caterpillar", prices = {["default"] = 2.1, ["Fly"] = 32.48, ["Ride"] = 29.23, ["Fly|Ride"] = 108.34, ["Neon"] = 11.54, ["Neon|Ride"] = 27.56, ["Neon|Fly|Ride"] = 105, ["Mega"] = 59.07, ["Mega|Ride"] = 93.19, ["Mega|Fly|Ride"] = 191.63}},
    ["rbxassetid://96107383056013"] = {name = "Gummy Guana", prices = {["default"] = 2.1, ["Ride"] = 25.98, ["Neon"] = 3.94, ["Neon|Ride"] = 42, ["Mega"] = 19.67, ["Mega|Fly|Ride"] = 239.4}},
    ["rbxassetid://3261465951"] = {name = "Pet Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://11245006051"] = {name = "Therapy Dog", prices = {["default"] = 7.87, ["Ride"] = 37.89, ["Fly|Ride"] = 58.45, ["Neon"] = 71.44, ["Neon|Ride"] = 66.92, ["Neon|Fly|Ride"] = 214.37, ["Mega"] = 412.79, ["Mega|Ride"] = 332.21, ["Mega|Fly|Ride"] = 948.1}},
    ["rbxassetid://76323474173289"] = {name = "Kelp Crewmate", prices = {["default"] = 2.1, ["Neon"] = 6.46, ["Neon|Ride"] = 64.94, ["Mega"] = 40.69, ["Mega|Ride"] = 141.85, ["Mega|Fly|Ride"] = 356.35}},
    ["rbxassetid://14978701264"] = {name = "Scarecrow Horse", prices = {["default"] = 2.1, ["Fly"] = 42.31, ["Ride"] = 21.18, ["Fly|Ride"] = 262.5, ["Neon"] = 10.69, ["Neon|Fly"] = 42, ["Neon|Ride"] = 45.46, ["Neon|Fly|Ride"] = 194.99, ["Mega"] = 106.07, ["Mega|Ride"] = 122.3, ["Mega|Fly|Ride"] = 206.69}},
    ["rbxassetid://3409443801"] = {name = "Lion", prices = {["default"] = 561.75, ["Ride"] = 563.07, ["Fly|Ride"] = 840, ["Neon"] = 2420.29, ["Neon|Ride"] = 1571.06, ["Neon|Fly|Ride"] = 1968.75, ["Mega|Fly|Ride"] = 6781.36}},
    ["rbxassetid://13979014954"] = {name = "Fossa", prices = {["default"] = 7.87, ["Fly"] = 196.88, ["Ride"] = 65.63, ["Neon"] = 32.82, ["Neon|Ride"] = 129.87, ["Mega"] = 458.07, ["Mega|Fly|Ride"] = 432.84}},
    ["rbxassetid://137886461285917"] = {name = "Angus Cow", prices = {["default"] = 2.1, ["Neon"] = 3.82, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 102.82, ["Mega"] = 44.6, ["Mega|Fly"] = 124.69, ["Mega|Ride"] = 82.69, ["Mega|Fly|Ride"] = 186.38}},
    ["rbxassetid://128343324254978"] = {name = "Blue Cat", prices = {["default"] = 2.1, ["Ride"] = 216.57, ["Neon"] = 2.63, ["Neon|Ride"] = 65.49, ["Mega"] = 18.38, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 371.46}},
    ["rbxassetid://79274485636628"] = {name = "Indian Flying Fox", prices = {["default"] = 7.85, ["Fly"] = 60.38, ["Ride"] = 28.86, ["Fly|Ride"] = 72.19, ["Neon"] = 62.26, ["Neon|Ride"] = 70.33, ["Neon|Fly|Ride"] = 211.02, ["Mega"] = 276.54, ["Mega|Fly"] = 288.93, ["Mega|Ride"] = 245.42, ["Mega|Fly|Ride"] = 287.44}},
    ["rbxassetid://96039704958671"] = {name = "Singularity Pisces", prices = {["default"] = 9.91, ["Neon"] = 54.17, ["Neon|Fly|Ride"] = 855.74, ["Mega"] = 1298.5, ["Mega|Ride"] = 774.78, ["Mega|Fly|Ride"] = 954.85}},
    ["rbxassetid://12489494348"] = {name = "Komodo Dragon", prices = {["default"] = 10.5, ["Fly|Ride"] = 101.73, ["Neon"] = 131.25, ["Mega"] = 582.75, ["Mega|Fly|Ride"] = 922.02}},
    ["rbxassetid://14360919129"] = {name = "Flaming Zebra", prices = {["default"] = 20.57, ["Ride"] = 52.5, ["Fly|Ride"] = 65.63, ["Neon"] = 120.12, ["Neon|Ride"] = 125.94, ["Neon|Fly|Ride"] = 281.53, ["Mega"] = 506.63, ["Mega|Ride"] = 556.2, ["Mega|Fly|Ride"] = 578.92}},
    ["rbxassetid://108242367048842"] = {name = "Honey Badger", prices = {["default"] = 479.37, ["Ride"] = 603.75, ["Neon"] = 3029.81, ["Neon|Ride"] = 1406.71, ["Neon|Fly|Ride"] = 1514.91, ["Mega|Fly|Ride"] = 3543.75}},
    ["rbxassetid://11119262646"] = {name = "Evil Chickatrice", prices = {["default"] = 2.5, ["Fly"] = 39.35, ["Ride"] = 17.07, ["Fly|Ride"] = 101.73, ["Neon"] = 52.45, ["Neon|Ride"] = 43.3, ["Neon|Fly|Ride"] = 145.02, ["Mega|Ride"] = 252.04, ["Mega|Fly|Ride"] = 259.71}},
    ["rbxassetid://120631772928905"] = {name = "Subzero Scorpion", prices = {["default"] = 3.54, ["Ride"] = 22.32, ["Fly|Ride"] = 285.8, ["Neon"] = 46.1, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 94.16, ["Mega"] = 245.65, ["Mega|Fly|Ride"] = 1227.09}},
    ["rbxassetid://70394243440806"] = {name = "Ghostly Cat", prices = {["default"] = 6.55, ["Ride"] = 29.25, ["Fly|Ride"] = 145.02, ["Neon"] = 24.94, ["Neon|Ride"] = 90.56, ["Neon|Fly|Ride"] = 184.42, ["Mega"] = 196.88, ["Mega|Ride"] = 220.5, ["Mega|Fly|Ride"] = 402.54}},
    ["rbxassetid://108186720416551"] = {name = "Storm Condor", prices = {["default"] = 2.1, ["Ride"] = 20.76, ["Fly|Ride"] = 70.96, ["Neon"] = 5.94, ["Neon|Ride"] = 105, ["Mega"] = 45.94, ["Mega|Ride"] = 101.07, ["Mega|Fly|Ride"] = 194.79}},
    ["rbxassetid://11181152874"] = {name = "Mule", prices = {["default"] = 47.59, ["Ride"] = 105, ["Neon"] = 233.94, ["Neon|Ride"] = 296.5, ["Neon|Fly|Ride"] = 323.56, ["Mega"] = 2493.75, ["Mega|Ride"] = 1154.58, ["Mega|Fly|Ride"] = 948.04}},
    ["rbxassetid://94781392732758"] = {name = "Onza", prices = {["default"] = 2.1, ["Fly"] = 72.52, ["Ride"] = 22.25, ["Fly|Ride"] = 108.23, ["Neon"] = 8.66, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 32.78, ["Neon|Fly|Ride"] = 123.33, ["Mega"] = 114.06, ["Mega|Fly"] = 163.41, ["Mega|Ride"] = 89.25, ["Mega|Fly|Ride"] = 166.71}},
    ["rbxassetid://102763887893057"] = {name = "Cherub Chipmunk", prices = {["default"] = 2.1, ["Fly"] = 72.52, ["Ride"] = 21.66, ["Neon"] = 5.25, ["Neon|Fly"] = 25.02, ["Neon|Ride"] = 43.3, ["Neon|Fly|Ride"] = 101.73, ["Mega"] = 28.14, ["Mega|Fly"] = 86.58, ["Mega|Ride"] = 73.34, ["Mega|Fly|Ride"] = 215.54}},
    ["rbxassetid://104845330408668"] = {name = "Icy Porcupine", prices = {["default"] = 2.1, ["Ride"] = 21.66, ["Fly|Ride"] = 262.49, ["Neon"] = 9.22, ["Neon|Ride"] = 145.1, ["Neon|Fly|Ride"] = 471.19, ["Mega"] = 62.76, ["Mega|Ride"] = 84, ["Mega|Fly|Ride"] = 210.16}},
    ["rbxassetid://12597275903"] = {name = "White Sand Dollar", prices = {["default"] = 91.88, ["Fly"] = 145.02, ["Ride"] = 94.24, ["Fly|Ride"] = 154.45, ["Neon"] = 276.63, ["Neon|Fly"] = 432.84, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 563.73, ["Mega"] = 1111.3, ["Mega|Fly|Ride"] = 1383.03}},
    ["rbxassetid://9901393350"] = {name = "Irish Water Spaniel", prices = {["default"] = 332.2, ["Ride"] = 335.4, ["Fly|Ride"] = 1082.08, ["Neon|Ride"] = 2596.98, ["Neon|Fly|Ride"] = 1315.81, ["Mega"] = 12984.86, ["Mega|Fly|Ride"] = 5250}},
    ["rbxassetid://128640048014369"] = {name = "River Otter", prices = {["default"] = 6.25, ["Ride"] = 123.37, ["Neon"] = 17.05, ["Neon|Ride"] = 136.36, ["Mega"] = 79.92, ["Mega|Ride"] = 194.24, ["Mega|Fly|Ride"] = 412.88}},
    ["rbxassetid://138984599254588"] = {name = "Tree Sasquatch", prices = {["default"] = 2.1, ["Ride"] = 32.94, ["Neon"] = 10.85, ["Neon|Ride"] = 52.5, ["Mega"] = 64.98, ["Mega|Ride"] = 119.67, ["Mega|Fly|Ride"] = 222.85}},
    ["rbxassetid://15870220155"] = {name = "Vulture", prices = {["default"] = 3.75, ["Ride"] = 53.82, ["Neon"] = 29.23, ["Mega"] = 286.13, ["Mega|Fly|Ride"] = 324.63}},
    ["rbxassetid://7734902490"] = {name = "Halloween Black Mummy Cat", prices = {["default"] = 2.1, ["Ride"] = 18.24, ["Fly|Ride"] = 43.32, ["Neon"] = 5.25, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 98.44, ["Mega"] = 46.15, ["Mega|Ride"] = 69.17, ["Mega|Fly|Ride"] = 432.84}},
    ["rbxassetid://116677376014234"] = {name = "Sunflower Friend", prices = {["default"] = 2.1, ["Ride"] = 164.49, ["Neon"] = 9.18, ["Mega"] = 24.93}},
    ["rbxassetid://13186022212"] = {name = "Grinmoire", prices = {["default"] = 2.1, ["Fly"] = 57.31, ["Ride"] = 17.05, ["Fly|Ride"] = 76.84, ["Neon"] = 3.94, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 58.45, ["Mega"] = 44.63, ["Mega|Ride"] = 45.91, ["Mega|Fly|Ride"] = 139.28}},
    ["rbxassetid://11119263014"] = {name = "Chickatrice", prices = {["default"] = 2.1, ["Fly"] = 49.64, ["Ride"] = 15.7, ["Fly|Ride"] = 60.38, ["Neon"] = 10.48, ["Neon|Ride"] = 31.5, ["Neon|Fly|Ride"] = 86.58, ["Mega"] = 187.2, ["Mega|Ride"] = 111.45, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://13104110160"] = {name = "Blue Ringed Octopus", prices = {["default"] = 72.19, ["Fly"] = 65.63, ["Ride"] = 145.02, ["Fly|Ride"] = 145.02, ["Neon"] = 192.63, ["Neon|Ride"] = 216.43, ["Mega"] = 575.68, ["Mega|Ride"] = 472.5, ["Mega|Fly|Ride"] = 805.07}},
    ["rbxassetid://16088265753"] = {name = "Flaming Fox", prices = {["default"] = 86.56, ["Ride"] = 90.48, ["Fly|Ride"] = 208.69, ["Neon"] = 714.18, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 792.09, ["Mega|Ride"] = 3241.88, ["Mega|Fly|Ride"] = 1728.78}},
    ["rbxassetid://84105347355723"] = {name = "Gibbon", prices = {["default"] = 2.1, ["Fly|Ride"] = 131.25, ["Neon"] = 6.5, ["Neon|Ride"] = 36.27, ["Mega"] = 28.88, ["Mega|Ride"] = 74.6, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://9543194411"] = {name = "Swordfish", prices = {["default"] = 2.1, ["Fly"] = 16.74, ["Ride"] = 15.68, ["Fly|Ride"] = 49.8, ["Neon"] = 3.67, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 42, ["Mega"] = 35.43, ["Mega|Ride"] = 76.08, ["Mega|Fly|Ride"] = 186.14}},
    ["rbxassetid://11706157391"] = {name = "Steppe Lion", prices = {["default"] = 7.88, ["Ride"] = 28.14, ["Fly|Ride"] = 1312.5, ["Neon"] = 75.39, ["Neon|Ride"] = 432.84, ["Mega"] = 460.69, ["Mega|Ride"] = 417.37, ["Mega|Fly|Ride"] = 634.6}},
    ["rbxassetid://18119064023"] = {name = "Bald Eagle", prices = {["default"] = 472.5, ["Ride"] = 525, ["Fly|Ride"] = 433.13, ["Neon|Ride"] = 1154.58, ["Neon|Fly|Ride"] = 1496.53, ["Mega|Fly|Ride"] = 4041.55}},
    ["rbxassetid://6060991172"] = {name = "Lynx", prices = {["default"] = 22.91, ["Fly"] = 217.88, ["Ride"] = 69.98, ["Fly|Ride"] = 288.93, ["Neon"] = 206.69, ["Neon|Ride"] = 141.8, ["Neon|Fly|Ride"] = 288.93, ["Mega|Ride"] = 735, ["Mega|Fly|Ride"] = 1082.08}},
    ["rbxassetid://10614198346"] = {name = "Pomeranian", prices = {["default"] = 2.1, ["Ride"] = 20.57, ["Fly|Ride"] = 145.02, ["Neon"] = 10.5, ["Neon|Ride"] = 47.62, ["Mega"] = 74.92, ["Mega|Ride"] = 109.44, ["Mega|Fly|Ride"] = 324.63}},
    ["rbxassetid://13663102008"] = {name = "Angler Fish", prices = {["default"] = 2.1, ["Fly"] = 212.09, ["Ride"] = 115.8, ["Neon"] = 108.78, ["Mega"] = 283.81}},
    ["rbxassetid://5067925193"] = {name = "Toy Monkey", prices = {["default"] = 36.75, ["Fly"] = 264.04, ["Ride"] = 64.94, ["Fly|Ride"] = 141.75, ["Neon|Ride"] = 1008.5, ["Neon|Fly|Ride"] = 206.07, ["Mega"] = 2596.98, ["Mega|Ride"] = 978.21, ["Mega|Fly|Ride"] = 1298.5}},
    ["rbxassetid://15698960105"] = {name = "Kookaburra", prices = {["default"] = 101.73, ["Fly"] = 105, ["Ride"] = 124.69, ["Fly|Ride"] = 141.77, ["Neon"] = 519.75, ["Neon|Ride"] = 461.02, ["Neon|Fly|Ride"] = 433.13, ["Mega"] = 3174.82, ["Mega|Fly|Ride"] = 2100}},
    ["rbxassetid://14266900917"] = {name = "Ring-tailed Lemur", prices = {["default"] = 317.89, ["Fly"] = 375.5, ["Ride"] = 312.38, ["Fly|Ride"] = 662.82, ["Neon"] = 1050, ["Neon|Ride"] = 981.45, ["Neon|Fly|Ride"] = 1010.67, ["Mega"] = 5050.04, ["Mega|Fly|Ride"] = 3995.76}},
    ["rbxassetid://10467419131"] = {name = "Leopard Cat", prices = {["default"] = 21.66, ["Ride"] = 53.82, ["Neon"] = 107.33, ["Neon|Ride"] = 98.44, ["Mega"] = 577.85, ["Mega|Ride"] = 563.16, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://6498256485"] = {name = "Crab", prices = {["default"] = 2.1, ["Fly"] = 26.24, ["Ride"] = 15.75, ["Fly|Ride"] = 39.38, ["Neon"] = 7.83, ["Neon|Fly"] = 72.52, ["Neon|Ride"] = 23.84, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 82.25, ["Mega|Ride"] = 90.56, ["Mega|Fly|Ride"] = 239.15}},
    ["rbxassetid://5721843587"] = {name = "Glyptodon", prices = {["default"] = 4.34, ["Fly"] = 29.91, ["Ride"] = 18.38, ["Fly|Ride"] = 59.16, ["Neon"] = 14.43, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 142.93, ["Mega"] = 215.16, ["Mega|Ride"] = 292.76, ["Mega|Fly|Ride"] = 280.49}},
    ["rbxassetid://13979141397"] = {name = "Giant Anteater", prices = {["default"] = 346.5, ["Ride"] = 525, ["Fly|Ride"] = 432.84, ["Neon"] = 1181.25, ["Neon|Ride"] = 1400.44, ["Neon|Fly|Ride"] = 1531.15, ["Mega|Fly|Ride"] = 5915.69}},
    ["rbxassetid://109730629255705"] = {name = "Ruddy Duck", prices = {["default"] = 2.1, ["Ride"] = 43.3, ["Neon"] = 6.56, ["Neon|Fly|Ride"] = 118125, ["Mega"] = 32.8, ["Mega|Ride"] = 187.2}},
    ["rbxassetid://6498259006"] = {name = "Clownfish", prices = {["default"] = 2.1, ["Fly"] = 58.45, ["Ride"] = 20.57, ["Neon"] = 26.23, ["Neon|Ride"] = 36.72, ["Neon|Fly|Ride"] = 185.07, ["Mega"] = 124.45, ["Mega|Ride"] = 145.02, ["Mega|Fly|Ride"] = 288.93}},
    ["rbxassetid://11758569695"] = {name = "Amami Rabbit", prices = {["default"] = 16.94, ["Ride"] = 95.37, ["Fly|Ride"] = 211.32, ["Neon"] = 94.42, ["Neon|Ride"] = 114.8, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 649.26, ["Mega|Ride"] = 508.98, ["Mega|Fly|Ride"] = 539.97}},
    ["rbxassetid://11505509482"] = {name = "Ice Wolf", prices = {["default"] = 64.92, ["Fly"] = 101.73, ["Ride"] = 86.58, ["Fly|Ride"] = 89.93, ["Neon|Ride"] = 459.38, ["Neon|Fly|Ride"] = 416.32, ["Mega|Fly|Ride"] = 1261.72}},
    ["rbxassetid://9994480266"] = {name = "Royal Palace Spaniel", prices = {["default"] = 25.98, ["Fly"] = 42, ["Ride"] = 30.17, ["Fly|Ride"] = 58.45, ["Neon"] = 115.11, ["Neon|Ride"] = 108.23, ["Neon|Fly|Ride"] = 154.45, ["Mega"] = 716.35, ["Mega|Ride"] = 505.35, ["Mega|Fly|Ride"] = 517.25}},
    ["rbxassetid://100897154120273"] = {name = "Clumpty", prices = {["default"] = 2.1, ["Ride"] = 54.26, ["Neon"] = 2.1, ["Neon|Ride"] = 29.56, ["Mega"] = 19.69, ["Mega|Ride"] = 95.82}},
    ["rbxassetid://11108831285"] = {name = "Ocelot", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 19.57, ["Neon"] = 2.63, ["Neon|Ride"] = 26.52, ["Neon|Fly|Ride"] = 66.29, ["Mega"] = 24.94, ["Mega|Ride"] = 52.45, ["Mega|Fly|Ride"] = 116.81}},
    ["rbxassetid://99323773370664"] = {name = "Dire Wolf", prices = {["default"] = 6.57, ["Ride"] = 40.66, ["Fly|Ride"] = 115.8, ["Neon"] = 24.92, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 61.69, ["Neon|Fly|Ride"] = 144.38, ["Mega"] = 203.44, ["Mega|Fly"] = 307.74, ["Mega|Ride"] = 195.79, ["Mega|Fly|Ride"] = 274.86}},
    ["rbxassetid://17649307413"] = {name = "Mini Pig", prices = {["default"] = 2021.25, ["Ride"] = 2350.27, ["Fly|Ride"] = 2378.25, ["Neon"] = 5410.37, ["Neon|Ride"] = 5409.28, ["Neon|Fly|Ride"] = 4676.22, ["Mega|Fly|Ride"] = 12468.75}},
    ["rbxassetid://12720029753"] = {name = "Border Collie", prices = {["default"] = 689.07, ["Ride"] = 708.75, ["Fly|Ride"] = 792.74, ["Neon|Ride"] = 2395.73, ["Neon|Fly|Ride"] = 2657.7, ["Mega"] = 17313.14, ["Mega|Ride"] = 10500, ["Mega|Fly|Ride"] = 9232.25}},
    ["rbxassetid://4440866760"] = {name = "Pig", prices = {["default"] = 213.08, ["Fly"] = 535.64, ["Ride"] = 505.32, ["Fly|Ride"] = 563.07, ["Neon"] = 973.88, ["Neon|Fly"] = 1178.49, ["Neon|Ride"] = 929.25, ["Neon|Fly|Ride"] = 1048.69, ["Mega|Fly|Ride"] = 2493.73}},
    ["rbxassetid://4506925854"] = {name = "Arctic Fox", prices = {["default"] = 341.25, ["Ride"] = 432.84, ["Fly|Ride"] = 461.02, ["Neon"] = 753.38, ["Neon|Fly"] = 3073.76, ["Neon|Ride"] = 762.86, ["Neon|Fly|Ride"] = 825.57, ["Mega|Fly|Ride"] = 3224.59}},
    ["rbxassetid://11758575618"] = {name = "Black Moon Bear", prices = {["default"] = 2.1, ["Fly"] = 39.37, ["Ride"] = 15.22, ["Fly|Ride"] = 48.56, ["Neon"] = 3.7, ["Neon|Fly"] = 154.45, ["Neon|Ride"] = 25.98, ["Neon|Fly|Ride"] = 70.81, ["Mega"] = 71.44, ["Mega|Ride"] = 106.07, ["Mega|Fly|Ride"] = 137.69}},
    ["rbxassetid://15547272520"] = {name = "Christmas Pudding Pup", prices = {["default"] = 144.38, ["Fly"] = 255.39, ["Ride"] = 183.75, ["Fly|Ride"] = 315, ["Neon"] = 558.37, ["Neon|Ride"] = 581.64, ["Neon|Fly|Ride"] = 583.02, ["Mega"] = 3751.56, ["Mega|Ride"] = 6058.54, ["Mega|Fly|Ride"] = 2224.69}},
    ["rbxassetid://78519945248690"] = {name = "Zombie Chick", prices = {["default"] = 2.1, ["Fly"] = 183.75, ["Ride"] = 24.36, ["Neon"] = 5.8, ["Neon|Ride"] = 62.26, ["Neon|Fly|Ride"] = 94.5, ["Mega"] = 65.63, ["Mega|Ride"] = 120.12, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://10357178561"] = {name = "Ibis", prices = {["default"] = 2.1, ["Fly"] = 19.3, ["Ride"] = 18.38, ["Fly|Ride"] = 49.88, ["Neon"] = 13.84, ["Neon|Ride"] = 37.07, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 115.8, ["Mega|Ride"] = 127.71, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://96759122303055"] = {name = "Clubtail Dragonfly", prices = {["default"] = 2.1, ["Neon"] = 3.93, ["Neon|Ride"] = 77.23, ["Mega"] = 26.25, ["Mega|Ride"] = 129.87, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://12778628897"] = {name = "Karate Gorilla", prices = {["default"] = 56.27, ["Fly|Ride"] = 209.88, ["Neon"] = 273, ["Neon|Ride"] = 469.63, ["Mega"] = 2164.15, ["Mega|Ride"] = 639.52, ["Mega|Fly|Ride"] = 972.57}},
    ["rbxassetid://13104121371"] = {name = "Poison Dart Frog", prices = {["default"] = 2.63, ["Fly"] = 20.93, ["Ride"] = 19.28, ["Neon"] = 26.25, ["Mega"] = 84.67, ["Mega|Ride"] = 229.37}},
    ["rbxassetid://71881209536633"] = {name = "Humbug", prices = {["default"] = 2.1, ["Ride"] = 17.38, ["Neon"] = 2.61, ["Neon|Fly"] = 41.13, ["Neon|Ride"] = 27.35, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 15.73, ["Mega|Ride"] = 43.82, ["Mega|Fly|Ride"] = 307.74}},
    ["rbxassetid://11109314958"] = {name = "Ghost Wolf", prices = {["default"] = 2.1, ["Fly"] = 28.14, ["Ride"] = 17.04, ["Fly|Ride"] = 45.83, ["Neon"] = 10.5, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 29.23, ["Neon|Fly|Ride"] = 77.7, ["Mega"] = 56.44, ["Mega|Fly"] = 105, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 156.42}},
    ["rbxassetid://16088267136"] = {name = "Wildfire Hawk", prices = {["default"] = 3.93, ["Fly"] = 29.23, ["Ride"] = 17.33, ["Fly|Ride"] = 69.17, ["Neon"] = 26.25, ["Neon|Ride"] = 47.25, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 115.8, ["Mega|Ride"] = 414.45, ["Mega|Fly|Ride"] = 458.81}},
    ["rbxassetid://16898328648"] = {name = "Preppy Capuchin Monkey", prices = {["default"] = 14.95, ["Ride"] = 41.52, ["Fly|Ride"] = 108.34, ["Neon"] = 21.66, ["Mega"] = 300.83, ["Mega|Ride"] = 322.47}},
    ["rbxassetid://15921713413"] = {name = "Thorny Devil", prices = {["default"] = 2.1, ["Ride"] = 25.97, ["Neon"] = 145.02, ["Neon|Fly|Ride"] = 691.52, ["Mega"] = 389.57, ["Mega|Ride"] = 458.07}},
    ["rbxassetid://16441364976"] = {name = "Gold Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 25.72, ["Ride"] = 18.36, ["Fly|Ride"] = 72.52, ["Neon"] = 3.82, ["Neon|Ride"] = 29.23, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 39.38, ["Mega|Ride"] = 124.95, ["Mega|Fly|Ride"] = 198.24}},
    ["rbxassetid://8077189117"] = {name = "Puffin", prices = {["default"] = 148.32, ["Fly"] = 264.85, ["Ride"] = 170.63, ["Fly|Ride"] = 202.36, ["Neon"] = 705.53, ["Neon|Ride"] = 865.67, ["Neon|Fly|Ride"] = 745.69, ["Mega"] = 8656.57, ["Mega|Fly|Ride"] = 2355.07}},
    ["rbxassetid://8663441120"] = {name = "Lunar Tiger", prices = {["default"] = 2.1, ["Fly"] = 16.25, ["Ride"] = 16.25, ["Fly|Ride"] = 39.38, ["Neon"] = 3.89, ["Neon|Fly"] = 24.91, ["Neon|Ride"] = 29.23, ["Neon|Fly|Ride"] = 58.16, ["Mega"] = 26.22, ["Mega|Fly"] = 145.02, ["Mega|Ride"] = 47.4, ["Mega|Fly|Ride"] = 111.45}},
    ["rbxassetid://17174216294"] = {name = "Skunk", prices = {["default"] = 8.43, ["Fly"] = 62.26, ["Ride"] = 50.87, ["Neon"] = 52.5, ["Neon|Ride"] = 179.81, ["Mega"] = 615.46, ["Mega|Ride"] = 312.09, ["Mega|Fly|Ride"] = 575.68}},
    ["rbxassetid://13981141292"] = {name = "Kiwi", prices = {["default"] = 47.72, ["Ride"] = 82.69, ["Fly|Ride"] = 71.44, ["Neon"] = 251.06, ["Neon|Ride"] = 305.22, ["Mega"] = 692, ["Mega|Ride"] = 865.67, ["Mega|Fly|Ride"] = 643.13}},
    ["rbxassetid://3409443617"] = {name = "Meerkat", prices = {["default"] = 206.06, ["Ride"] = 262.49, ["Fly|Ride"] = 411.18, ["Neon"] = 898.97, ["Neon|Ride"] = 682.5, ["Neon|Fly|Ride"] = 955.87, ["Mega|Fly|Ride"] = 3428.01}},
    ["rbxassetid://99042906016947"] = {name = "Seafoam Butterfly", prices = {["default"] = 15.58, ["Neon"] = 68.25, ["Mega"] = 288.75, ["Mega|Ride"] = 341.25, ["Mega|Fly|Ride"] = 1293.09}},
    ["rbxassetid://15504847683"] = {name = "Gingerbread Hare", prices = {["default"] = 15.74, ["Fly"] = 47.25, ["Ride"] = 42, ["Fly|Ride"] = 123.33, ["Neon"] = 118.12, ["Neon|Ride"] = 111.57, ["Neon|Fly|Ride"] = 288.93, ["Mega"] = 575.68, ["Mega|Ride"] = 418.04, ["Mega|Fly|Ride"] = 512.92}},
    ["rbxassetid://15302316802"] = {name = "Peppermint Penguin", prices = {["default"] = 1266.04, ["Fly"] = 1439.82, ["Ride"] = 1010.63, ["Fly|Ride"] = 1330.88, ["Neon|Ride"] = 3675, ["Neon|Fly|Ride"] = 3504.5, ["Mega|Fly|Ride"] = 9056.25}},
    ["rbxassetid://10318106124"] = {name = "Scarlet Butterfly", prices = {["default"] = 7.28, ["Fly"] = 31.49, ["Ride"] = 17.26, ["Fly|Ride"] = 65.63, ["Neon"] = 34.64, ["Neon|Fly"] = 61.89, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 145.02, ["Mega"] = 264.48, ["Mega|Fly|Ride"] = 393.88}},
    ["rbxassetid://14145989411"] = {name = "Toy Poodle", prices = {["default"] = 5.44, ["Fly"] = 14283.34, ["Ride"] = 58.45, ["Neon"] = 49.8, ["Neon|Ride"] = 141.48, ["Mega"] = 340.6, ["Mega|Fly"] = 525, ["Mega|Ride"] = 288.93, ["Mega|Fly|Ride"] = 597.33}},
    ["rbxassetid://82833859118891"] = {name = "Snowy Mammoth", prices = {["default"] = 2.1, ["Ride"] = 18.47, ["Fly|Ride"] = 56.39, ["Neon"] = 12.59, ["Neon|Ride"] = 38.06, ["Neon|Fly|Ride"] = 211.76, ["Mega"] = 91.88, ["Mega|Ride"] = 119.06, ["Mega|Fly|Ride"] = 270.37}},
    ["rbxassetid://12917346501"] = {name = "Happy Duckling", prices = {["default"] = 23.82, ["Fly"] = 70.93, ["Ride"] = 35.32, ["Fly|Ride"] = 91.8, ["Neon"] = 84.67, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 108.92, ["Neon|Fly|Ride"] = 170.62, ["Mega"] = 431.82, ["Mega|Ride"] = 383.8, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://7064993901"] = {name = "2021 Uplift Butterfly", prices = {["default"] = 2.59, ["Fly"] = 19.67, ["Ride"] = 16.94, ["Fly|Ride"] = 47.85, ["Neon"] = 21.38, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 83.36, ["Mega"] = 218.55, ["Mega|Ride"] = 116.82, ["Mega|Fly|Ride"] = 178.5}},
    ["rbxassetid://10926054144"] = {name = "Slug", prices = {["default"] = 2.1, ["Ride"] = 27.72, ["Neon"] = 32.48, ["Neon|Fly"] = 13125, ["Neon|Ride"] = 42, ["Mega"] = 115.34, ["Mega|Ride"] = 118.81, ["Mega|Fly|Ride"] = 154.45}},
    ["rbxassetid://11571113906"] = {name = "Glacier Moth", prices = {["default"] = 124.45, ["Ride"] = 209.98, ["Fly|Ride"] = 288.93, ["Neon|Ride"] = 922.02, ["Neon|Fly|Ride"] = 787.5, ["Mega|Fly|Ride"] = 3311.16}},
    ["rbxassetid://73641371341710"] = {name = "Ice Cube", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 29.23, ["Neon"] = 7.09, ["Neon|Ride"] = 32.48, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 64.24, ["Mega|Ride"] = 81.38, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://13077767764"] = {name = "Eel", prices = {["default"] = 5.76, ["Fly"] = 43.3, ["Neon"] = 21.66, ["Neon|Ride"] = 288.93, ["Mega"] = 97.49, ["Mega|Ride"] = 269.71}},
    ["rbxassetid://134995672989153"] = {name = "Hammerhead Shark", prices = {["default"] = 3.94, ["Neon"] = 13.1, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 140.68, ["Mega"] = 99.75, ["Mega|Ride"] = 183.1, ["Mega|Fly|Ride"] = 310.43}},
    ["rbxassetid://15555939727"] = {name = "Snow Monkey", prices = {["default"] = 112.54, ["Fly"] = 196.77, ["Ride"] = 131.25, ["Fly|Ride"] = 245.65, ["Neon"] = 498.75, ["Neon|Fly"] = 865.67, ["Neon|Ride"] = 541.44, ["Neon|Fly|Ride"] = 865.67, ["Mega"] = 2164.15, ["Mega|Ride"] = 1682.68, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://11758575992"] = {name = "Water Rabbit", prices = {["default"] = 34.32, ["Ride"] = 41.99, ["Fly|Ride"] = 541.06, ["Neon"] = 133.04, ["Neon|Ride"] = 315.98, ["Neon|Fly|Ride"] = 512.92, ["Mega"] = 557.82, ["Mega|Ride"] = 619.31, ["Mega|Fly|Ride"] = 643.13}},
    ["rbxassetid://90987982535884"] = {name = "Great Pyrenees", prices = {["default"] = 34.13, ["Ride"] = 54.48, ["Fly|Ride"] = 94.16, ["Neon"] = 103.59, ["Neon|Ride"] = 97.13, ["Neon|Fly|Ride"] = 209.93, ["Mega"] = 615.46, ["Mega|Fly"] = 721.75, ["Mega|Ride"] = 444.94, ["Mega|Fly|Ride"] = 471.19}},
    ["rbxassetid://84560154336174"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 31.14, ["Neon"] = 3.93, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 30.87, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 30.19, ["Mega|Ride"] = 62.25, ["Mega|Fly|Ride"] = 272.62}},
    ["rbxassetid://4506847061"] = {name = "Reindeer", prices = {["default"] = 45.83, ["Fly"] = 65.61, ["Ride"] = 88.2, ["Fly|Ride"] = 150.23, ["Neon"] = 213.88, ["Neon|Fly"] = 250.41, ["Neon|Ride"] = 259.96, ["Neon|Fly|Ride"] = 288.75, ["Mega|Fly|Ride"] = 784.88}},
    ["rbxassetid://98687388677942"] = {name = "Moonpine", prices = {["default"] = 2.1, ["Ride"] = 21.66, ["Neon"] = 4.77, ["Neon|Fly|Ride"] = 588, ["Mega"] = 43.3, ["Mega|Ride"] = 101.73}},
    ["rbxassetid://11109032702"] = {name = "Green Amazon", prices = {["default"] = 14.44, ["Fly"] = 141.48, ["Ride"] = 35.55, ["Fly|Ride"] = 68.18, ["Neon"] = 81.84, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 108.34, ["Mega"] = 322.47, ["Mega|Ride"] = 588.41, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://3743730108"] = {name = "Black Panther", prices = {["default"] = 50.92, ["Ride"] = 94.7, ["Fly|Ride"] = 324.63, ["Neon|Ride"] = 469.63, ["Neon|Fly|Ride"] = 472.22, ["Mega|Fly|Ride"] = 1519.88}},
    ["rbxassetid://3181727398"] = {name = "Chocolate Labrador", prices = {["default"] = 2.1, ["Fly"] = 37.89, ["Ride"] = 15.15, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 22.44, ["Neon|Ride"] = 17.3, ["Neon|Fly|Ride"] = 33.59, ["Mega"] = 18.47, ["Mega|Fly"] = 101.73, ["Mega|Ride"] = 38.98, ["Mega|Fly|Ride"] = 91.76}},
    ["rbxassetid://134636987874448"] = {name = "Nebula Snake", prices = {["default"] = 3.8, ["Ride"] = 38.06, ["Fly|Ride"] = 480.56, ["Neon"] = 13.13, ["Neon|Fly"] = 58.45, ["Neon|Ride"] = 57.46, ["Neon|Fly|Ride"] = 432.84, ["Mega"] = 210, ["Mega|Ride"] = 313.82, ["Mega|Fly|Ride"] = 409.5}},
    ["rbxassetid://13104122150"] = {name = "Hippo", prices = {["default"] = 18.2, ["Ride"] = 58.59, ["Fly|Ride"] = 99.73, ["Neon"] = 118.13, ["Neon|Ride"] = 97.4, ["Neon|Fly|Ride"] = 282.65, ["Mega"] = 734.74, ["Mega|Ride"] = 548.61, ["Mega|Fly|Ride"] = 505.32}},
    ["rbxassetid://103821295208934"] = {name = "Black Rhino", prices = {["default"] = 2.1, ["Ride"] = 21, ["Fly|Ride"] = 216.43, ["Neon"] = 2.1, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 92.22, ["Mega"] = 11.82, ["Mega|Fly"] = 53.82, ["Mega|Ride"] = 55.26, ["Mega|Fly|Ride"] = 258.63}},
    ["rbxassetid://14782580070"] = {name = "Undead Elk", prices = {["default"] = 3.94, ["Fly"] = 210, ["Ride"] = 23.23, ["Fly|Ride"] = 145.03, ["Neon"] = 45.94, ["Neon|Ride"] = 29.23, ["Neon|Fly|Ride"] = 420, ["Mega"] = 246.39, ["Mega|Fly"] = 787.5, ["Mega|Ride"] = 298.52, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://8566683782"] = {name = "Giant Blue Scarab", prices = {["default"] = 13, ["Ride"] = 22.32, ["Fly|Ride"] = 107.63, ["Neon|Ride"] = 188.29, ["Neon|Fly|Ride"] = 288.75, ["Mega|Ride"] = 432.84, ["Mega|Fly|Ride"] = 427.43}},
    ["rbxassetid://14850232913"] = {name = "Cute-A-Cabra", prices = {["default"] = 3.94, ["Ride"] = 24.91, ["Fly|Ride"] = 46.1, ["Neon"] = 15.74, ["Neon|Ride"] = 59.07, ["Mega"] = 170.63, ["Mega|Ride"] = 219.85, ["Mega|Fly|Ride"] = 243.66}},
    ["rbxassetid://15508248825"] = {name = "Eggnog Dog", prices = {["default"] = 7.87, ["Fly"] = 2164.15, ["Ride"] = 61.68, ["Fly|Ride"] = 280.74, ["Neon"] = 39.38, ["Neon|Ride"] = 80.09, ["Neon|Fly|Ride"] = 383.07, ["Mega"] = 287.84, ["Mega|Fly|Ride"] = 485.87}},
    ["rbxassetid://17822797244"] = {name = "Orange Betta Fish", prices = {["default"] = 2.1, ["Ride"] = 29.23, ["Fly|Ride"] = 62.26, ["Neon"] = 6.57, ["Neon|Ride"] = 43.3, ["Neon|Fly|Ride"] = 92.22, ["Mega"] = 52.48, ["Mega|Fly"] = 173.14, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://9922274393"] = {name = "Retired Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://103431939950304"] = {name = "Pink Dog", prices = {["default"] = 2.1, ["Neon"] = 3.78, ["Neon|Fly|Ride"] = 721.75, ["Mega"] = 24.94, ["Mega|Fly|Ride"] = 432.84}},
    ["rbxassetid://15227882502"] = {name = "Christmas Future Egg", prices = {["default"] = 23.16}},
    ["rbxassetid://12597276740"] = {name = "Red Sand Dollar", prices = {["default"] = 58.45, ["Fly"] = 102.38, ["Ride"] = 114.71, ["Fly|Ride"] = 118.12, ["Neon"] = 222.33, ["Neon|Ride"] = 229.5, ["Neon|Fly|Ride"] = 1082.08, ["Mega|Ride"] = 794.26, ["Mega|Fly|Ride"] = 889.88}},
    ["rbxassetid://136447612467002"] = {name = "Glyptodon Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.35, ["Mega"] = 15.41, ["Mega|Ride"] = 114.48}},
    ["rbxassetid://101033810950061"] = {name = "Sea Slug", prices = {["default"] = 525, ["Fly"] = 768.28, ["Ride"] = 586.92, ["Fly|Ride"] = 718.51, ["Neon"] = 4328.29, ["Neon|Ride"] = 1851.44, ["Neon|Fly|Ride"] = 3172.64, ["Mega"] = 17313.14, ["Mega|Fly|Ride"] = 7863.43}},
    ["rbxassetid://14353536658"] = {name = "Birthday Butterfly 2023", prices = {["default"] = 13.99, ["Ride"] = 43.3, ["Fly|Ride"] = 58.45, ["Mega|Ride"] = 142.85, ["Mega|Fly|Ride"] = 561.1}},
    ["rbxassetid://9938967851"] = {name = "Tan Chow-Chow", prices = {["default"] = 2.1, ["Fly"] = 91.88, ["Ride"] = 18.38, ["Fly|Ride"] = 70.88, ["Neon"] = 16.25, ["Neon|Ride"] = 29.87, ["Neon|Fly|Ride"] = 85.32, ["Mega"] = 116.31, ["Mega|Ride"] = 129.89, ["Mega|Fly|Ride"] = 233.3}},
    ["rbxassetid://14448124117"] = {name = "Chipmunk", prices = {["default"] = 23.63, ["Ride"] = 51.96, ["Fly|Ride"] = 144.38, ["Neon"] = 105, ["Neon|Ride"] = 123.33, ["Neon|Fly|Ride"] = 150.94, ["Mega"] = 808.33, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 544.69}},
    ["rbxassetid://13104108894"] = {name = "Lammergeier", prices = {["default"] = 2.63, ["Fly"] = 36.02, ["Ride"] = 36.75, ["Fly|Ride"] = 131.25, ["Neon"] = 52.5, ["Neon|Fly|Ride"] = 261.19, ["Mega"] = 294, ["Mega|Ride"] = 216.43, ["Mega|Fly|Ride"] = 998.09}},
    ["rbxassetid://14446659851"] = {name = "Raccoon", prices = {["default"] = 10.6, ["Ride"] = 100.28, ["Fly|Ride"] = 131.25, ["Neon"] = 92.64, ["Neon|Fly"] = 28712.77, ["Neon|Ride"] = 177.19, ["Neon|Fly|Ride"] = 105, ["Mega"] = 381.94, ["Mega|Fly"] = 360.94, ["Mega|Ride"] = 363.57, ["Mega|Fly|Ride"] = 465.55}},
    ["rbxassetid://84477079324217"] = {name = "Peachick", prices = {["default"] = 3.93, ["Fly"] = 145.02, ["Ride"] = 22.46, ["Neon"] = 126, ["Neon|Fly"] = 288.93, ["Neon|Ride"] = 38.58, ["Neon|Fly|Ride"] = 129.87, ["Mega"] = 215.25, ["Mega|Ride"] = 261.64, ["Mega|Fly|Ride"] = 331.13}},
    ["rbxassetid://9718162456"] = {name = "Donkey", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 13.12, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 15.74, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 10.48, ["Mega|Fly"] = 66.41, ["Mega|Ride"] = 30.19, ["Mega|Fly|Ride"] = 111.07}},
    ["rbxassetid://93800993117604"] = {name = "Love Bird", prices = {["default"] = 16.25, ["Fly"] = 72.52, ["Ride"] = 29.25, ["Fly|Ride"] = 124.69, ["Neon"] = 52.45, ["Neon|Fly"] = 384.95, ["Neon|Ride"] = 154.45, ["Neon|Fly|Ride"] = 197.54, ["Mega"] = 148.32, ["Mega|Ride"] = 216.43, ["Mega|Fly|Ride"] = 307.74}},
    ["rbxassetid://13665143675"] = {name = "Lion Cub", prices = {["default"] = 393.75, ["Ride"] = 461.02, ["Fly|Ride"] = 432.84, ["Neon"] = 1383.03, ["Neon|Ride"] = 1384.69, ["Neon|Fly|Ride"] = 1587.42, ["Mega|Fly|Ride"] = 4423.97}},
    ["rbxassetid://13883284001"] = {name = "Ice Cream Hermit Crab", prices = {["default"] = 97.22, ["Ride"] = 158.59, ["Fly|Ride"] = 295.32, ["Neon"] = 649.26, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 759.63, ["Mega"] = 2129.86, ["Mega|Ride"] = 3360, ["Mega|Fly|Ride"] = 1920.7}},
    ["rbxassetid://8938701212"] = {name = "Woodpecker", prices = {["default"] = 2.1, ["Fly"] = 32.82, ["Ride"] = 15.8, ["Fly|Ride"] = 26.25, ["Neon"] = 4.6, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 153.57, ["Mega"] = 86.58, ["Mega|Fly"] = 215.34, ["Mega|Ride"] = 145.02, ["Mega|Fly|Ride"] = 156.71}},
    ["rbxassetid://4800190034"] = {name = "Toucan", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 15.2, ["Fly|Ride"] = 37.89, ["Neon"] = 7.85, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 44.62, ["Mega"] = 90.91, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 170.46}},
    ["rbxassetid://15886122789"] = {name = "Deathstalker Scorpion", prices = {["default"] = 2.9, ["Ride"] = 19.67, ["Fly|Ride"] = 98.44, ["Neon"] = 35.7, ["Mega"] = 115.8}},
    ["rbxassetid://12139402705"] = {name = "Sheeeeep", prices = {["default"] = 307.32, ["Ride"] = 319.23, ["Fly|Ride"] = 366.83, ["Neon"] = 1461.39, ["Neon|Ride"] = 1167.56, ["Neon|Fly|Ride"] = 1298.5, ["Mega|Fly|Ride"] = 3836.91}},
    ["rbxassetid://7126720389"] = {name = "Hydra", prices = {["default"] = 2.1, ["Fly"] = 20.97, ["Ride"] = 14.36, ["Fly|Ride"] = 43.3, ["Neon"] = 12.58, ["Neon|Fly"] = 59.06, ["Neon|Ride"] = 27.56, ["Neon|Fly|Ride"] = 68.18, ["Mega"] = 149.35, ["Mega|Ride"] = 143.01, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://17662289865"] = {name = "Punk Pony", prices = {["default"] = 3.7, ["Fly|Ride"] = 214.1, ["Neon"] = 15.74, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 32.82, ["Mega"] = 108.23, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 268.36}},
    ["rbxassetid://84009422958505"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Ride"] = 32.78, ["Neon"] = 3.81, ["Neon|Ride"] = 145.02, ["Mega"] = 36.74, ["Mega|Ride"] = 307.74, ["Mega|Fly|Ride"] = 721.75}},
    ["rbxassetid://9473352533"] = {name = "Space Whale", prices = {["default"] = 14.25, ["Fly"] = 46.11, ["Ride"] = 24.94, ["Fly|Ride"] = 53.82, ["Neon"] = 108.23, ["Neon|Ride"] = 86.63, ["Neon|Fly|Ride"] = 292.42, ["Mega"] = 741.57, ["Mega|Ride"] = 307.74, ["Mega|Fly|Ride"] = 383.25}},
    ["rbxassetid://71528203783155"] = {name = "Pupcake", prices = {["default"] = 63, ["Ride"] = 88.82, ["Neon"] = 174.87, ["Neon|Ride"] = 192.76, ["Neon|Fly|Ride"] = 485.63, ["Mega"] = 546, ["Mega|Ride"] = 564.38, ["Mega|Fly|Ride"] = 595.88}},
    ["rbxassetid://4440867010"] = {name = "Drake", prices = {["default"] = 26.45, ["Fly"] = 91.87, ["Ride"] = 39.38, ["Fly|Ride"] = 87.94, ["Neon"] = 145.39, ["Neon|Fly"] = 290.07, ["Neon|Ride"] = 178.5, ["Neon|Fly|Ride"] = 295.32, ["Mega"] = 998.76, ["Mega|Ride"] = 649.26, ["Mega|Fly|Ride"] = 719.25}},
    ["rbxassetid://9708962205"] = {name = "Parakeet", prices = {["default"] = 2.1, ["Fly"] = 16.79, ["Ride"] = 15.74, ["Fly|Ride"] = 37.02, ["Neon"] = 2.1, ["Neon|Fly"] = 24.91, ["Neon|Ride"] = 18.36, ["Neon|Fly|Ride"] = 55.13, ["Mega"] = 12.85, ["Mega|Fly"] = 54.12, ["Mega|Ride"] = 34.13, ["Mega|Fly|Ride"] = 110.25}},
    ["rbxassetid://4883302468"] = {name = "Shrew", prices = {["default"] = 157.5, ["Fly"] = 288.15, ["Ride"] = 229.41, ["Fly|Ride"] = 343.74, ["Neon"] = 718.51, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 1076.45, ["Mega|Fly|Ride"] = 3029.81}},
    ["rbxassetid://11507151679"] = {name = "Irish Elk", prices = {["default"] = 9.98, ["Fly"] = 210, ["Ride"] = 46.11, ["Fly|Ride"] = 104.35, ["Neon"] = 78.56, ["Neon|Ride"] = 99.6, ["Mega|Ride"] = 332.21, ["Mega|Fly|Ride"] = 436.2}},
    ["rbxassetid://17163957321"] = {name = "Blue Jay", prices = {["default"] = 2.1, ["Ride"] = 15.63, ["Fly|Ride"] = 59.07, ["Neon"] = 5.25, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 122.3, ["Mega"] = 49.8, ["Mega|Fly"] = 111.57, ["Mega|Ride"] = 101.73, ["Mega|Fly|Ride"] = 182.12}},
    ["rbxassetid://8705079225"] = {name = "Abyssinian Cat", prices = {["default"] = 2.1, ["Ride"] = 15.75, ["Fly|Ride"] = 54.12, ["Neon"] = 2.1, ["Neon|Ride"] = 19.5, ["Neon|Fly|Ride"] = 58.45, ["Mega"] = 19.5, ["Mega|Fly"] = 122.3, ["Mega|Ride"] = 43.32, ["Mega|Fly|Ride"] = 101.73}},
    ["rbxassetid://17059483392"] = {name = "Velociraptor", prices = {["default"] = 5.25, ["Ride"] = 20.98, ["Fly|Ride"] = 141.91, ["Neon"] = 6.54, ["Neon|Fly|Ride"] = 7214.19, ["Mega"] = 137.63, ["Mega|Ride"] = 133.94}},
    ["rbxassetid://16548686870"] = {name = "Hamster", prices = {["default"] = 9.18, ["Fly"] = 38.98, ["Ride"] = 24.55, ["Fly|Ride"] = 62.95, ["Neon"] = 58.45, ["Neon|Ride"] = 57.85, ["Neon|Fly|Ride"] = 124.68, ["Mega"] = 454.49, ["Mega|Ride"] = 295.32, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://13883285383"] = {name = "Castle Hermit Crab", prices = {["default"] = 13.84, ["Ride"] = 21.66, ["Neon"] = 70.88, ["Neon|Ride"] = 84, ["Mega"] = 350.44, ["Mega|Ride"] = 408.19, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://82240382561696"] = {name = "Cocoadile", prices = {["default"] = 2.1, ["Ride"] = 65.63, ["Neon"] = 3.93, ["Neon|Ride"] = 31.14, ["Neon|Fly|Ride"] = 432.84, ["Mega"] = 19.88, ["Mega|Fly"] = 102.38, ["Mega|Ride"] = 73.43, ["Mega|Fly|Ride"] = 159.65}},
    ["rbxassetid://74702714943302"] = {name = "Grave Owl", prices = {["default"] = 7.64, ["Ride"] = 24.83, ["Fly|Ride"] = 91.88, ["Neon"] = 22.3, ["Neon|Fly"] = 196.88, ["Neon|Ride"] = 56.99, ["Neon|Fly|Ride"] = 117.27, ["Mega"] = 106.32, ["Mega|Ride"] = 183.98, ["Mega|Fly|Ride"] = 442.32}},
    ["rbxassetid://97556530589327"] = {name = "Bison", prices = {["default"] = 2.1, ["Ride"] = 210, ["Neon"] = 4.51, ["Neon|Ride"] = 86.58, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 24.91, ["Mega|Ride"] = 69.55, ["Mega|Fly|Ride"] = 145.14}},
    ["rbxassetid://11694855214"] = {name = "Shetland Pony Dark Brown", prices = {["default"] = 2.1, ["Fly"] = 31.14, ["Ride"] = 23.82, ["Fly|Ride"] = 131.25, ["Neon"] = 3.87, ["Neon|Ride"] = 19.67, ["Neon|Fly|Ride"] = 108.39, ["Mega"] = 47.06, ["Mega|Ride"] = 79.49, ["Mega|Fly|Ride"] = 173.14}},
    ["rbxassetid://14398823196"] = {name = "Alpaca", prices = {["default"] = 1378.13, ["Fly"] = 1807.07, ["Ride"] = 1561.88, ["Fly|Ride"] = 1575, ["Neon"] = 5886.47, ["Neon|Ride"] = 7214.19, ["Neon|Fly|Ride"] = 5145, ["Mega|Fly|Ride"] = 16406.25}},
    ["rbxassetid://5721843716"] = {name = "Pterodactyl", prices = {["default"] = 2.1, ["Fly"] = 15.83, ["Ride"] = 16.25, ["Fly|Ride"] = 38.19, ["Neon"] = 12.01, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 24.94, ["Neon|Fly|Ride"] = 67.71, ["Mega"] = 129.87, ["Mega|Ride"] = 154.45, ["Mega|Fly|Ride"] = 280.88}},
    ["rbxassetid://82057257613990"] = {name = "Unicorn Ducky", prices = {["default"] = 2.1, ["Fly"] = 82.25, ["Ride"] = 26.25, ["Fly|Ride"] = 101.73, ["Neon"] = 11.79, ["Neon|Ride"] = 167.93, ["Mega"] = 99.28, ["Mega|Ride"] = 128.02, ["Mega|Fly|Ride"] = 297.29}},
    ["rbxassetid://4708551366"] = {name = "Frog", prices = {["default"] = 11.54, ["Ride"] = 24.3, ["Fly|Ride"] = 56.85, ["Neon"] = 58.2, ["Neon|Ride"] = 57.28, ["Neon|Fly|Ride"] = 129.94, ["Mega|Ride"] = 463.15, ["Mega|Fly|Ride"] = 470.9}},
    ["rbxassetid://4800189682"] = {name = "Starfish", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 15.47, ["Fly|Ride"] = 39.37, ["Neon"] = 7.87, ["Neon|Fly"] = 77.23, ["Neon|Ride"] = 24.91, ["Neon|Fly|Ride"] = 76.08, ["Mega"] = 52.45, ["Mega|Ride"] = 77.44, ["Mega|Fly|Ride"] = 164.06}},
    ["rbxassetid://16736753854"] = {name = "Candy Cane Snail", prices = {["default"] = 98.44, ["Fly"] = 138.32, ["Ride"] = 132.55, ["Fly|Ride"] = 430.67, ["Neon"] = 416.75, ["Neon|Ride"] = 577.5, ["Mega"] = 1514.91, ["Mega|Ride"] = 1630.71, ["Mega|Fly|Ride"] = 1760.54}},
    ["rbxassetid://10393730410"] = {name = "Orca", prices = {["default"] = 2.1, ["Fly"] = 94.5, ["Ride"] = 20.57, ["Fly|Ride"] = 129.87, ["Neon"] = 6.12, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 144.38, ["Mega"] = 64.01, ["Mega|Ride"] = 112.88, ["Mega|Fly|Ride"] = 307.74}},
    ["rbxassetid://111642509798043"] = {name = "Toxic Kaijunior", prices = {["default"] = 2.61, ["Fly"] = 52.5, ["Ride"] = 21.66, ["Fly|Ride"] = 61.05, ["Neon"] = 9.18, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 52.5, ["Mega|Ride"] = 129.87, ["Mega|Fly|Ride"] = 423.49}},
    ["rbxassetid://14146181621"] = {name = "Tawny Frogmouth", prices = {["default"] = 2.1, ["Fly"] = 29.23, ["Ride"] = 29.23, ["Fly|Ride"] = 65.63, ["Neon"] = 17.07, ["Neon|Fly"] = 62.26, ["Neon|Ride"] = 50.87, ["Mega"] = 105, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 181.13}},
    ["rbxassetid://9474010501"] = {name = "Ribbon Seal", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Fly|Ride"] = 43.32, ["Neon"] = 3.82, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 32.8, ["Mega|Fly"] = 410.82, ["Mega|Ride"] = 58.45, ["Mega|Fly|Ride"] = 274.98}},
    ["rbxassetid://6776872152"] = {name = "Red Squirrel", prices = {["default"] = 15.74, ["Fly"] = 22.32, ["Ride"] = 21.04, ["Fly|Ride"] = 41.14, ["Neon"] = 98.37, ["Neon|Fly"] = 145.02, ["Neon|Ride"] = 84.84, ["Neon|Fly|Ride"] = 101.73, ["Mega|Ride"] = 452.32, ["Mega|Fly|Ride"] = 405.57}},
    ["rbxassetid://84140820920420"] = {name = "Siamese Cat", prices = {["default"] = 1312.5, ["Ride"] = 1246.88, ["Fly|Ride"] = 1345.31, ["Neon"] = 2824.49, ["Neon|Ride"] = 2560.69, ["Neon|Fly|Ride"] = 2625, ["Mega"] = 10757.54, ["Mega|Fly|Ride"] = 8111.25}},
    ["rbxassetid://3181727773"] = {name = "Bunny", prices = {["default"] = 2.1, ["Fly"] = 15.84, ["Ride"] = 16.25, ["Fly|Ride"] = 45.4, ["Neon"] = 6.57, ["Neon|Fly"] = 249440.63, ["Neon|Ride"] = 21.67, ["Neon|Fly|Ride"] = 59.07, ["Mega"] = 32.82, ["Mega|Fly"] = 154.45, ["Mega|Ride"] = 69.17, ["Mega|Fly|Ride"] = 128.63}},
    ["rbxassetid://17120012859"] = {name = "Praying Mantis", prices = {["default"] = 5.2, ["Fly"] = 145.02, ["Fly|Ride"] = 43.3, ["Neon"] = 41.3, ["Neon|Ride"] = 301.88, ["Neon|Fly|Ride"] = 332.21, ["Mega"] = 397, ["Mega|Ride"] = 357, ["Mega|Fly|Ride"] = 432.84}},
    ["rbxassetid://4440866528"] = {name = "Turkey", prices = {["default"] = 51.19, ["Fly"] = 77.44, ["Ride"] = 77.37, ["Fly|Ride"] = 145.02, ["Neon"] = 367.5, ["Neon|Ride"] = 353.07, ["Neon|Fly|Ride"] = 408.19, ["Mega"] = 2920.46, ["Mega|Fly|Ride"] = 1324.46}},
    ["rbxassetid://9287841987"] = {name = "Black Springer Spaniel", prices = {["default"] = 57.28, ["Fly"] = 99.47, ["Ride"] = 52.49, ["Fly|Ride"] = 87.94, ["Neon"] = 145.02, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 432.84, ["Mega"] = 2021.33, ["Mega|Ride"] = 1155.68, ["Mega|Fly|Ride"] = 961.97}},
    ["rbxassetid://87613898139280"] = {name = "Ranger Beaver", prices = {["default"] = 17.3, ["Ride"] = 154.45, ["Fly|Ride"] = 72.52, ["Neon"] = 68.19, ["Neon|Ride"] = 75, ["Neon|Fly|Ride"] = 145.02, ["Mega"] = 350.6, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 428.38}},
    ["rbxassetid://88389663444803"] = {name = "Mirai Moth", prices = {["default"] = 41.99, ["Ride"] = 650.03, ["Neon"] = 88.75, ["Neon|Ride"] = 141.83, ["Mega"] = 377.35, ["Mega|Ride"] = 338.63, ["Mega|Fly|Ride"] = 361.43}},
    ["rbxassetid://128469688002747"] = {name = "Moonlight Moth", prices = {["default"] = 51.27, ["Ride"] = 548.63, ["Neon"] = 262.5, ["Neon|Ride"] = 361.43, ["Neon|Fly|Ride"] = 154.45, ["Mega"] = 721.75, ["Mega|Ride"] = 756.38, ["Mega|Fly|Ride"] = 643.13}},
    ["rbxassetid://13936753561"] = {name = "Dylan", prices = {["default"] = 39.19}},
    ["rbxassetid://10606175827"] = {name = "Koi Carp", prices = {["default"] = 3.94, ["Ride"] = 30.19, ["Neon"] = 23.63, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 279.2, ["Mega"] = 152.09, ["Mega|Ride"] = 196.75, ["Mega|Fly|Ride"] = 359.26}},
    ["rbxassetid://84529929751558"] = {name = "Old King Coal", prices = {["default"] = 2.1, ["Ride"] = 25.98, ["Neon"] = 28.13, ["Mega"] = 154.45}},
    ["rbxassetid://11706110842"] = {name = "Snowball Pet", prices = {["default"] = 34.12, ["Fly"] = 66.86, ["Ride"] = 36.83, ["Fly|Ride"] = 80.09, ["Neon"] = 139.36, ["Neon|Ride"] = 145.02, ["Neon|Fly|Ride"] = 240.19, ["Mega|Ride"] = 523.69, ["Mega|Fly|Ride"] = 577.5}},
    ["rbxassetid://6404812664"] = {name = "Ladybug", prices = {["default"] = 3.44, ["Fly"] = 17.04, ["Ride"] = 15.74, ["Fly|Ride"] = 30.16, ["Neon"] = 15.73, ["Neon|Fly"] = 38.19, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 118.12, ["Mega"] = 138.32, ["Mega|Ride"] = 131.14, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://95046891836017"] = {name = "Clover Cow", prices = {["default"] = 5.25, ["Ride"] = 23.63, ["Fly|Ride"] = 61.31, ["Neon"] = 34.13, ["Neon|Fly"] = 129.87, ["Neon|Ride"] = 48.55, ["Neon|Fly|Ride"] = 100.28, ["Mega"] = 118.01, ["Mega|Ride"] = 136.5, ["Mega|Fly|Ride"] = 314.04}},
    ["rbxassetid://123759251940984"] = {name = "Oakee Knight", prices = {["default"] = 2.1, ["Neon"] = 3.92, ["Neon|Ride"] = 58.45, ["Mega"] = 32.81, ["Mega|Ride"] = 721.75}},
    ["rbxassetid://9287842106"] = {name = "Brown Springer Spaniel", prices = {["default"] = 58.45, ["Ride"] = 63.66, ["Fly|Ride"] = 353.83, ["Neon"] = 209.93, ["Neon|Ride"] = 194.79, ["Neon|Fly|Ride"] = 275.63, ["Mega"] = 1137.27, ["Mega|Ride"] = 799.66, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://83890934284839"] = {name = "Zeopod", prices = {["default"] = 2.1, ["Fly"] = 116.21, ["Ride"] = 17.07, ["Fly|Ride"] = 84.37, ["Neon"] = 12.5, ["Neon|Fly"] = 145.69, ["Neon|Ride"] = 58.45, ["Mega"] = 72.19, ["Mega|Fly|Ride"] = 615.46}},
    ["rbxassetid://107096792267421"] = {name = "General Sheepdog", prices = {["default"] = 7.56, ["Ride"] = 101.75, ["Neon"] = 44.5, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 323.56, ["Mega"] = 267.23, ["Mega|Ride"] = 334.69}},
    ["rbxassetid://5721844511"] = {name = "Woolly Mammoth", prices = {["default"] = 2.1, ["Ride"] = 15.57, ["Fly|Ride"] = 53.08, ["Neon"] = 13.13, ["Neon|Fly"] = 36.81, ["Neon|Ride"] = 31.27, ["Neon|Fly|Ride"] = 288.93, ["Mega"] = 78.75, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 187.36}},
    ["rbxassetid://8143039445"] = {name = "Summer Walrus", prices = {["default"] = 3.42, ["Fly"] = 43.81, ["Ride"] = 21.66, ["Fly|Ride"] = 101.73, ["Neon"] = 49.87, ["Neon|Ride"] = 432.84, ["Neon|Fly|Ride"] = 230.52, ["Mega"] = 157.5, ["Mega|Ride"] = 288.93, ["Mega|Fly|Ride"] = 410.3}},
    ["rbxassetid://136696735147963"] = {name = "Chilling Spider", prices = {["default"] = 2.1, ["Ride"] = 42, ["Fly|Ride"] = 131.25, ["Neon"] = 16.25, ["Neon|Ride"] = 108.23, ["Neon|Fly|Ride"] = 451.5, ["Mega"] = 110.55, ["Mega|Ride"] = 129.87}},
    ["rbxassetid://133768672320906"] = {name = "Catte", prices = {["default"] = 24.13, ["Ride"] = 86.58, ["Fly|Ride"] = 274.86, ["Neon"] = 115.8, ["Neon|Ride"] = 367.35, ["Mega"] = 467.46, ["Mega|Ride"] = 722.64, ["Mega|Fly|Ride"] = 682.31}},
    ["rbxassetid://12139319231"] = {name = "Feesh", prices = {["default"] = 29.23, ["Fly"] = 76.13, ["Ride"] = 91.49, ["Neon"] = 128.78, ["Neon|Ride"] = 485.63, ["Mega"] = 1010.67, ["Mega|Ride"] = 357.52}},
    ["rbxassetid://13685039170"] = {name = "Lobster", prices = {["default"] = 6.45, ["Neon"] = 85.3, ["Mega"] = 393.1, ["Mega|Ride"] = 1537.46, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://87668315398037"] = {name = "Mecha R4BBIT", prices = {["default"] = 28.88, ["Ride"] = 107.14, ["Fly|Ride"] = 130.87, ["Neon"] = 131.92, ["Neon|Ride"] = 865.67, ["Mega"] = 635.19, ["Mega|Ride"] = 748.13, ["Mega|Fly|Ride"] = 691.52}},
    ["rbxassetid://120262676323297"] = {name = "Kelp Hunter", prices = {["default"] = 2.1, ["Neon"] = 24.91, ["Neon|Fly|Ride"] = 92.22, ["Mega"] = 196.88, ["Mega|Fly|Ride"] = 577.85}},
    ["rbxassetid://12403864254"] = {name = "Gorilla", prices = {["default"] = 2.1, ["Fly"] = 20.57, ["Ride"] = 16.73, ["Fly|Ride"] = 41.13, ["Neon"] = 7.87, ["Neon|Fly"] = 288.93, ["Neon|Ride"] = 23.82, ["Neon|Fly|Ride"] = 109.19, ["Mega"] = 57.79, ["Mega|Fly|Ride"] = 311.73}},
    ["rbxassetid://124908510040897"] = {name = "Mistletroll", prices = {["default"] = 3.93, ["Fly"] = 46.2, ["Ride"] = 27.56, ["Fly|Ride"] = 65.54, ["Neon"] = 8.44, ["Neon|Ride"] = 26.24, ["Neon|Fly|Ride"] = 288.93, ["Mega"] = 85.5, ["Mega|Ride"] = 106.13, ["Mega|Fly|Ride"] = 202.11}},
    ["rbxassetid://11189235896"] = {name = "Persian Cat", prices = {["default"] = 2.1, ["Fly"] = 19.29, ["Ride"] = 16.25, ["Fly|Ride"] = 43.32, ["Neon"] = 7.88, ["Neon|Ride"] = 23.61, ["Neon|Fly|Ride"] = 105, ["Mega"] = 38.04, ["Mega|Ride"] = 70.88, ["Mega|Fly|Ride"] = 136.49}},
    ["rbxassetid://14457148635"] = {name = "Magma Snail", prices = {["default"] = 2.1, ["Ride"] = 27.96, ["Fly|Ride"] = 118.13, ["Neon"] = 11.82, ["Neon|Ride"] = 43.31, ["Neon|Fly|Ride"] = 269.46, ["Mega"] = 118.13, ["Mega|Ride"] = 239.73, ["Mega|Fly|Ride"] = 307.32}},
    ["rbxassetid://11694853423"] = {name = "Shetland Pony White", prices = {["default"] = 2.55, ["Ride"] = 24.29, ["Fly|Ride"] = 105, ["Neon"] = 50.87, ["Neon|Fly"] = 80.09, ["Neon|Ride"] = 117.73, ["Mega"] = 461.02, ["Mega|Ride"] = 282.24, ["Mega|Fly|Ride"] = 953.32}},
    ["rbxassetid://4621220568"] = {name = "Rat", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 24.92, ["Fly|Ride"] = 154.98, ["Neon"] = 24.15, ["Neon|Ride"] = 44.91, ["Neon|Fly|Ride"] = 101.73, ["Mega|Ride"] = 375.5, ["Mega|Fly|Ride"] = 289.68}},
    ["rbxassetid://8938702150"] = {name = "Pine Marten", prices = {["default"] = 2.1, ["Fly"] = 33.71, ["Ride"] = 19.65, ["Fly|Ride"] = 58.45, ["Neon"] = 18.36, ["Neon|Ride"] = 43.3, ["Neon|Fly|Ride"] = 161.37, ["Mega"] = 166.69, ["Mega|Ride"] = 177.48, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://120359009390464"] = {name = "Turtle Doves", prices = {["default"] = 4.25, ["Ride"] = 43.3, ["Neon"] = 11.81, ["Neon|Fly"] = 408.19, ["Neon|Ride"] = 63, ["Mega"] = 128.47, ["Mega|Fly"] = 335.45, ["Mega|Ride"] = 141.77, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://71032455578324"] = {name = "Chihuahua", prices = {["default"] = 4.34, ["Ride"] = 84, ["Fly|Ride"] = 524.99, ["Neon"] = 60.03, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 370.13, ["Mega"] = 290.07, ["Mega|Ride"] = 417.72, ["Mega|Fly|Ride"] = 513.66}},
    ["rbxassetid://11505487641"] = {name = "Ram", prices = {["default"] = 63.66, ["Ride"] = 102.38, ["Fly|Ride"] = 131.25, ["Neon"] = 236.25, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 420, ["Mega"] = 1537.46, ["Mega|Ride"] = 1063.13, ["Mega|Fly|Ride"] = 1246.88}},
    ["rbxassetid://117821626163847"] = {name = "Chanekeh", prices = {["default"] = 2.1, ["Ride"] = 19.67, ["Fly|Ride"] = 108.23, ["Neon"] = 2.63, ["Neon|Ride"] = 31.14, ["Mega"] = 24.91, ["Mega|Fly"] = 72.52, ["Mega|Ride"] = 45.4, ["Mega|Fly|Ride"] = 393.1}},
    ["rbxassetid://14266737982"] = {name = "Cassowary", prices = {["default"] = 27.93, ["Mega"] = 640.5, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://13693650831"] = {name = "Leopard Shark", prices = {["default"] = 49.88, ["Ride"] = 76.62, ["Fly|Ride"] = 216.43, ["Neon"] = 375.5, ["Neon|Fly"] = 1479.19, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 323.56, ["Mega"] = 1302.35, ["Mega|Ride"] = 910.72, ["Mega|Fly|Ride"] = 1172.7}},
    ["rbxassetid://100909868233186"] = {name = "Kappakid", prices = {["default"] = 6.38, ["Fly"] = 190.32, ["Ride"] = 27.43, ["Fly|Ride"] = 145.02, ["Neon"] = 42.15, ["Neon|Ride"] = 115.26, ["Neon|Fly|Ride"] = 319.23, ["Mega"] = 184.15, ["Mega|Ride"] = 189.38, ["Mega|Fly|Ride"] = 406.23}},
    ["rbxassetid://127061844219486"] = {name = "Patchy Bear", prices = {["default"] = 2.1, ["Fly"] = 157.5, ["Ride"] = 21.66, ["Neon"] = 3.29, ["Neon|Ride"] = 24.34, ["Neon|Fly|Ride"] = 145.02, ["Mega"] = 29.23, ["Mega|Ride"] = 53.47, ["Mega|Fly|Ride"] = 140.4}},
    ["rbxassetid://6998402749"] = {name = "Merhorse", prices = {["default"] = 2.1, ["Fly"] = 23.45, ["Ride"] = 13.13, ["Fly|Ride"] = 84.41, ["Neon"] = 15.74, ["Neon|Fly"] = 35.74, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 87.94, ["Mega"] = 145.02, ["Mega|Fly"] = 177.48, ["Mega|Ride"] = 142.85, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://3181727196"] = {name = "Beaver", prices = {["default"] = 2.1, ["Fly"] = 17.3, ["Ride"] = 15.28, ["Fly|Ride"] = 38.19, ["Neon"] = 2.1, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 18.46, ["Neon|Fly|Ride"] = 53.47, ["Mega"] = 22.11, ["Mega|Ride"] = 58.45}},
    ["rbxassetid://10377935981"] = {name = "Badger", prices = {["default"] = 2.1, ["Fly"] = 64.32, ["Ride"] = 18.45, ["Fly|Ride"] = 91.32, ["Neon"] = 3.82, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 116.88, ["Mega"] = 31.5, ["Mega|Fly"] = 111.47, ["Mega|Ride"] = 51.19, ["Mega|Fly|Ride"] = 135.07}},
    ["rbxassetid://118143096743818"] = {name = "Granny Wolf", prices = {["default"] = 2.1, ["Ride"] = 41.51, ["Fly|Ride"] = 65.63, ["Neon"] = 2.1, ["Neon|Ride"] = 140.78, ["Mega"] = 13.13, ["Mega|Fly|Ride"] = 169.99}},
    ["rbxassetid://18819382634"] = {name = "Singularity Beetle", prices = {["default"] = 8.27, ["Ride"] = 157.5, ["Neon"] = 33.55, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 649.26, ["Mega"] = 153.57, ["Mega|Fly|Ride"] = 1154.58}},
    ["rbxassetid://13664716167"] = {name = "Ostrich", prices = {["default"] = 8.32, ["Fly"] = 39.38, ["Ride"] = 71.44, ["Fly|Ride"] = 60.61, ["Neon"] = 69.19, ["Neon|Ride"] = 200.55, ["Neon|Fly|Ride"] = 287.44, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 1298.5}},
    ["rbxassetid://3710822879"] = {name = "Penguin", prices = {["default"] = 6.34, ["Fly"] = 18.41, ["Ride"] = 19.67, ["Fly|Ride"] = 41.96, ["Neon"] = 37.06, ["Neon|Ride"] = 39.37, ["Neon|Fly|Ride"] = 105, ["Mega|Ride"] = 449.08, ["Mega|Fly|Ride"] = 505.35}},
    ["rbxassetid://12778628745"] = {name = "Chef Gorilla", prices = {["default"] = 87.94, ["Ride"] = 145.02, ["Fly|Ride"] = 288.93, ["Neon"] = 461.02, ["Neon|Ride"] = 513.99, ["Mega"] = 1909.69, ["Mega|Ride"] = 2055.95, ["Mega|Fly|Ride"] = 1630.71}},
    ["rbxassetid://138841259551372"] = {name = "Vermilion Butterfly", prices = {["default"] = 35.7, ["Ride"] = 131.25, ["Fly|Ride"] = 150.99, ["Neon"] = 126, ["Neon|Fly|Ride"] = 384.95, ["Mega"] = 456.1, ["Mega|Fly"] = 664.41, ["Mega|Ride"] = 561.75}},
    ["rbxassetid://3181727125"] = {name = "Snow Puma", prices = {["default"] = 2.1, ["Fly"] = 13.11, ["Ride"] = 15.75, ["Fly|Ride"] = 58.42, ["Neon"] = 2.1, ["Neon|Fly"] = 20.98, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 64.94, ["Mega"] = 31.39, ["Mega|Ride"] = 86.58, ["Mega|Fly|Ride"] = 411.2}},
    ["rbxassetid://3181728160"] = {name = "Shiba Inu", prices = {["default"] = 2.1, ["Fly"] = 17.28, ["Ride"] = 16.25, ["Fly|Ride"] = 34.13, ["Neon"] = 3.94, ["Neon|Fly"] = 23.82, ["Neon|Ride"] = 19.71, ["Neon|Fly|Ride"] = 41.97, ["Mega"] = 32.82, ["Mega|Fly"] = 145.02, ["Mega|Ride"] = 42, ["Mega|Fly|Ride"] = 91.87}},
    ["rbxassetid://3261465893"] = {name = "Blue Dog", prices = {["default"] = 409.49, ["Ride"] = 496.13, ["Fly|Ride"] = 607.53, ["Neon|Fly|Ride"] = 1901.82}},
    ["rbxassetid://15504846154"] = {name = "Eggnog Hare", prices = {["default"] = 5.24, ["Ride"] = 74.82, ["Fly|Ride"] = 262.5, ["Neon"] = 28.88, ["Neon|Ride"] = 105, ["Mega"] = 276.63, ["Mega|Ride"] = 381.36, ["Mega|Fly|Ride"] = 1010.66}},
    ["rbxassetid://4708551244"] = {name = "Dingo", prices = {["default"] = 2.1, ["Ride"] = 15.72, ["Fly|Ride"] = 26.25, ["Neon"] = 8.67, ["Neon|Fly"] = 43.3, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 55.1, ["Mega"] = 45.46, ["Mega|Fly"] = 129.87, ["Mega|Ride"] = 74.82, ["Mega|Fly|Ride"] = 131.24}},
    ["rbxassetid://140434791311540"] = {name = "French Bulldog", prices = {["default"] = 83, ["Ride"] = 118.1, ["Fly|Ride"] = 239.15, ["Neon"] = 273.67, ["Neon|Ride"] = 339.3, ["Neon|Fly|Ride"] = 523.73, ["Mega"] = 824.35, ["Mega|Ride"] = 1050, ["Mega|Fly|Ride"] = 1033.44}},
    ["rbxassetid://5067924710"] = {name = "Monkey", prices = {["default"] = 2.1, ["Ride"] = 19.5, ["Fly|Ride"] = 57.2, ["Neon"] = 9.19, ["Neon|Fly"] = 70.85, ["Neon|Ride"] = 22.28, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 103.69, ["Mega|Ride"] = 126.27, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://73677246948616"] = {name = "Black Tiger", prices = {["default"] = 2.1, ["Ride"] = 21.9, ["Fly|Ride"] = 153.57, ["Neon"] = 2.49, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 154.75, ["Mega"] = 15.23, ["Mega|Fly"] = 85.32, ["Mega|Ride"] = 51.38, ["Mega|Fly|Ride"] = 144.22}},
    ["rbxassetid://17662893972"] = {name = "Pretty Pony", prices = {["default"] = 39.38, ["Fly"] = 577.85, ["Ride"] = 111.47, ["Fly|Ride"] = 216.43, ["Neon"] = 157.5, ["Neon|Ride"] = 259.71, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 833.21, ["Mega|Ride"] = 590.63, ["Mega|Fly|Ride"] = 640.5}},
    ["rbxassetid://16722908853"] = {name = "Dotted Eggy", prices = {["default"] = 2.1, ["Ride"] = 49.8, ["Neon"] = 3.82, ["Neon|Ride"] = 56.27, ["Neon|Fly|Ride"] = 129.87, ["Mega"] = 44.63, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 118.13}},
    ["rbxassetid://3409443896"] = {name = "Wild Boar", prices = {["default"] = 30.19, ["Fly"] = 108.23, ["Ride"] = 64.94, ["Fly|Ride"] = 162.32, ["Neon"] = 214.27, ["Neon|Ride"] = 196.95, ["Neon|Fly|Ride"] = 552.57, ["Mega|Fly|Ride"] = 1081}},
    ["rbxassetid://12432807176"] = {name = "Possum", prices = {["default"] = 2.1, ["Neon"] = 29.9, ["Neon|Ride"] = 52.5, ["Mega"] = 78.75, ["Mega|Ride"] = 287.84, ["Mega|Fly|Ride"] = 370.09}},
    ["rbxassetid://94550121082603"] = {name = "Lionfish", prices = {["default"] = 2.63, ["Fly"] = 72.52, ["Ride"] = 19.69, ["Neon"] = 16.02, ["Neon|Ride"] = 121.96, ["Neon|Fly|Ride"] = 406.88, ["Mega"] = 98.44, ["Mega|Ride"] = 210, ["Mega|Fly|Ride"] = 575.68}},
    ["rbxassetid://15096097714"] = {name = "Evil Rock", prices = {["default"] = 47.25, ["Ride"] = 146.74, ["Fly|Ride"] = 321.49, ["Neon"] = 324.63, ["Mega|Ride"] = 2521.32}},
    ["rbxassetid://117664495619345"] = {name = "Fire Foal", prices = {["default"] = 2.1, ["Fly"] = 100.25, ["Ride"] = 26.53, ["Fly|Ride"] = 141.86, ["Neon"] = 4.55, ["Neon|Ride"] = 36.81, ["Neon|Fly|Ride"] = 97.13, ["Mega"] = 32.82, ["Mega|Ride"] = 70.88, ["Mega|Fly|Ride"] = 215.14}},
    ["rbxassetid://8938701683"] = {name = "Red Cardinal", prices = {["default"] = 2.1, ["Fly"] = 19.5, ["Ride"] = 21.66, ["Fly|Ride"] = 72.52, ["Neon"] = 11.8, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 72.52, ["Mega"] = 131.25, ["Mega|Fly|Ride"] = 418.79}},
    ["rbxassetid://12489700965"] = {name = "Tarsier", prices = {["default"] = 7.45, ["Fly"] = 33.55, ["Ride"] = 115.8, ["Fly|Ride"] = 123.33, ["Neon"] = 40.21, ["Neon|Ride"] = 65.62, ["Neon|Fly|Ride"] = 160.16, ["Mega"] = 280.02, ["Mega|Ride"] = 477.21, ["Mega|Fly|Ride"] = 428.52}},
    ["rbxassetid://11765322595"] = {name = "Gingerbread Reindeer", prices = {["default"] = 6.55, ["Fly"] = 57.05, ["Ride"] = 21.67, ["Fly|Ride"] = 80.7, ["Neon"] = 31.12, ["Neon|Fly"] = 86.63, ["Neon|Ride"] = 51.93, ["Neon|Fly|Ride"] = 85.32, ["Mega"] = 226.09, ["Mega|Ride"] = 224.86, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://16382424275"] = {name = "Nautilus", prices = {["default"] = 39.38, ["Fly"] = 45.94, ["Ride"] = 35.43, ["Fly|Ride"] = 60.61, ["Neon"] = 68.33, ["Neon|Ride"] = 77.23, ["Neon|Fly|Ride"] = 145.02, ["Mega"] = 577.85, ["Mega|Ride"] = 361.72, ["Mega|Fly|Ride"] = 380.25}},
    ["rbxassetid://93997399823425"] = {name = "Chocolate Dutch Guinea Pig", prices = {["default"] = 49.88, ["Ride"] = 115.8, ["Fly|Ride"] = 145.02, ["Neon"] = 248.82, ["Neon|Ride"] = 333.4, ["Neon|Fly|Ride"] = 498.16, ["Mega"] = 1145.55, ["Mega|Ride"] = 1195.68, ["Mega|Fly|Ride"] = 1048.95}},
    ["rbxassetid://75866760046580"] = {name = "Skelebat", prices = {["default"] = 3.54, ["Ride"] = 29.23, ["Fly|Ride"] = 262.5, ["Neon"] = 11.81, ["Neon|Ride"] = 43.3, ["Neon|Fly|Ride"] = 230.52, ["Mega"] = 77.32, ["Mega|Ride"] = 154.88, ["Mega|Fly|Ride"] = 280.22}},
    ["rbxassetid://111661922676557"] = {name = "Momma Moose", prices = {["default"] = 7.88, ["Ride"] = 29.23, ["Fly|Ride"] = 65.62, ["Neon"] = 17.04, ["Neon|Ride"] = 60.38, ["Neon|Fly|Ride"] = 129.87, ["Mega"] = 122.21, ["Mega|Fly"] = 288.93, ["Mega|Ride"] = 215.34, ["Mega|Fly|Ride"] = 319.23}},
    ["rbxassetid://17059860310"] = {name = "Elasmosaurus", prices = {["default"] = 8.77, ["Fly"] = 71.34, ["Ride"] = 34.13, ["Fly|Ride"] = 1443.5, ["Neon"] = 55.54, ["Neon|Fly|Ride"] = 145.02, ["Mega|Ride"] = 361.43, ["Mega|Fly|Ride"] = 430.67}},
    ["rbxassetid://10306934599"] = {name = "Camel", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 12.6, ["Fly|Ride"] = 101.73, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 16.25, ["Neon|Fly|Ride"] = 58.45, ["Mega"] = 10.48, ["Mega|Ride"] = 42.21, ["Mega|Fly|Ride"] = 115.8}},
    ["rbxassetid://13104107016"] = {name = "Puffer Fish", prices = {["default"] = 88.76, ["Ride"] = 154.45, ["Fly|Ride"] = 319.23, ["Neon"] = 252, ["Neon|Fly"] = 2453.07, ["Neon|Ride"] = 307.74, ["Neon|Fly|Ride"] = 643.13, ["Mega"] = 1082.08, ["Mega|Ride"] = 989.02, ["Mega|Fly|Ride"] = 980.44}},
    ["rbxassetid://17183022910"] = {name = "Mole", prices = {["default"] = 2.1, ["Fly|Ride"] = 108.94, ["Neon"] = 3.93, ["Neon|Ride"] = 51.96, ["Mega"] = 46.11, ["Mega|Ride"] = 115.8, ["Mega|Fly|Ride"] = 446.03}},
    ["rbxassetid://5721844051"] = {name = "Stegosaurus", prices = {["default"] = 2.1, ["Ride"] = 17.05, ["Fly|Ride"] = 132.29, ["Neon"] = 13.12, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 123.59, ["Mega"] = 157.5, ["Mega|Ride"] = 418.51, ["Mega|Fly|Ride"] = 280.23}},
    ["rbxassetid://114921997566126"] = {name = "S'mores Raccoon", prices = {["default"] = 78.73, ["Ride"] = 156.19, ["Neon"] = 327.48, ["Neon|Ride"] = 341.25, ["Neon|Fly|Ride"] = 578.37, ["Mega"] = 1246.88, ["Mega|Ride"] = 2885.9, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://93038040448121"] = {name = "Nurse Shark", prices = {["default"] = 2.1, ["Ride"] = 72.22, ["Neon"] = 4.75, ["Neon|Ride"] = 24.02, ["Neon|Fly|Ride"] = 154.45, ["Mega"] = 58.99, ["Mega|Ride"] = 114.19, ["Mega|Fly|Ride"] = 311.07}},
    ["rbxassetid://13936750528"] = {name = "River", prices = {["default"] = 5.24}},
    ["rbxassetid://103142927308458"] = {name = "Black-Footed Ferret", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 32.48, ["Fly|Ride"] = 276.63, ["Neon"] = 5.6, ["Neon|Fly|Ride"] = 105, ["Mega"] = 49.87, ["Mega|Fly"] = 127.71, ["Mega|Ride"] = 98.44, ["Mega|Fly|Ride"] = 258.92}},
    ["rbxassetid://3199974219"] = {name = "Pet Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13803784751"] = {name = "Happy Clam", prices = {["default"] = 160.16, ["Ride"] = 207.77, ["Fly|Ride"] = 288.93, ["Neon"] = 523.69, ["Neon|Ride"] = 648.17, ["Neon|Fly|Ride"] = 723.19, ["Mega"] = 2406.54, ["Mega|Fly|Ride"] = 2493.75}},
    ["rbxassetid://13665210525"] = {name = "Warthog", prices = {["default"] = 5.13, ["Ride"] = 58.45, ["Neon"] = 24.91, ["Neon|Ride"] = 91.72, ["Neon|Fly|Ride"] = 136.36, ["Mega"] = 111.57, ["Mega|Ride"] = 142.85, ["Mega|Fly|Ride"] = 302.99}},
    ["rbxassetid://18515939072"] = {name = "Black Marlin", prices = {["default"] = 2.1, ["Fly"] = 72.52, ["Ride"] = 19.69, ["Neon"] = 5.24, ["Neon|Ride"] = 27.76, ["Neon|Fly|Ride"] = 287.84, ["Mega"] = 45.42, ["Mega|Ride"] = 99.8, ["Mega|Fly|Ride"] = 188.29}},
    ["rbxassetid://16075008092"] = {name = "Fanghorn Tortoise", prices = {["default"] = 6.19, ["Ride"] = 24.44, ["Neon"] = 52.49, ["Neon|Ride"] = 97.4, ["Neon|Fly|Ride"] = 432.84, ["Mega"] = 361.43, ["Mega|Ride"] = 689.21, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://8566684181"] = {name = "Giant Black Scarab", prices = {["default"] = 13, ["Fly"] = 103.47, ["Ride"] = 17.05, ["Fly|Ride"] = 58.45, ["Neon"] = 94.16, ["Neon|Ride"] = 101.73, ["Neon|Fly|Ride"] = 127.03, ["Mega"] = 388.5, ["Mega|Ride"] = 383.25, ["Mega|Fly|Ride"] = 452.32}},
    ["rbxassetid://118691035196137"] = {name = "Shiver Wolf", prices = {["default"] = 24.15, ["Ride"] = 55.2, ["Fly|Ride"] = 288.93, ["Neon"] = 106.05, ["Neon|Ride"] = 164.07, ["Neon|Fly|Ride"] = 367.5, ["Mega"] = 336, ["Mega|Ride"] = 433.13, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://3743735223"] = {name = "Brown Bear", prices = {["default"] = 178.23, ["Fly"] = 341.25, ["Ride"] = 248.06, ["Fly|Ride"] = 257.81, ["Neon"] = 652.47, ["Neon|Ride"] = 649.26, ["Neon|Fly|Ride"] = 720.67, ["Mega|Fly|Ride"] = 1837.5}},
    ["rbxassetid://3934251801"] = {name = "Sloth", prices = {["default"] = 4.68, ["Fly"] = 18.45, ["Ride"] = 16, ["Fly|Ride"] = 39.38, ["Neon"] = 27.3, ["Neon|Fly"] = 98.44, ["Neon|Ride"] = 31.43, ["Neon|Fly|Ride"] = 77.96, ["Mega"] = 577.85, ["Mega|Ride"] = 411.2, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://12139338880"] = {name = "Frogspawn", prices = {["default"] = 3.29, ["Ride"] = 43.3, ["Fly|Ride"] = 145.02, ["Neon"] = 16.94, ["Neon|Ride"] = 41.51, ["Neon|Fly|Ride"] = 216.43, ["Mega"] = 185.07, ["Mega|Ride"] = 152.25}},
    ["rbxassetid://8070926551"] = {name = "Snow Leopard", prices = {["default"] = 6.56, ["Fly"] = 230.52, ["Ride"] = 145.02, ["Neon"] = 78.67, ["Neon|Ride"] = 154.45, ["Mega"] = 322.71, ["Mega|Ride"] = 319.23, ["Mega|Fly|Ride"] = 627.62}},
    ["rbxassetid://76712147705770"] = {name = "Tuxedo Cat", prices = {["default"] = 41.99, ["Fly"] = 85.3, ["Ride"] = 61.69, ["Fly|Ride"] = 80.09, ["Neon"] = 150.93, ["Neon|Fly"] = 432.84, ["Neon|Ride"] = 234.89, ["Neon|Fly|Ride"] = 288.93, ["Mega"] = 918.75, ["Mega|Ride"] = 744.33, ["Mega|Fly|Ride"] = 1082.08}},
    ["rbxassetid://15685468962"] = {name = "Tasmanian Devil", prices = {["default"] = 22.95, ["Neon"] = 262.5, ["Neon|Ride"] = 577.85, ["Mega"] = 616.8, ["Mega|Ride"] = 778.02, ["Mega|Fly|Ride"] = 612.29}},
    ["rbxassetid://123288277753363"] = {name = "Tri-horned Treehopper", prices = {["default"] = 354.93, ["Ride"] = 314.98, ["Fly|Ride"] = 459.38, ["Neon"] = 1181.25, ["Neon|Fly|Ride"] = 1351.88, ["Mega"] = 5482.87, ["Mega|Fly|Ride"] = 5375.78}},
    ["rbxassetid://6060987821"] = {name = "Yeti", prices = {["default"] = 27.27, ["Fly"] = 145.02, ["Ride"] = 32.73, ["Fly|Ride"] = 78.75, ["Neon"] = 149.84, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 173.14, ["Mega"] = 615.46, ["Mega|Ride"] = 607.38, ["Mega|Fly|Ride"] = 910.5}},
    ["rbxassetid://9549841158"] = {name = "Zebra", prices = {["default"] = 2.1, ["Fly"] = 16.25, ["Ride"] = 12.59, ["Fly|Ride"] = 35.11, ["Neon"] = 2.1, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 17.14, ["Neon|Fly|Ride"] = 49.88, ["Mega"] = 21.66, ["Mega|Ride"] = 45.46, ["Mega|Fly|Ride"] = 141.07}},
    ["rbxassetid://13883282884"] = {name = "Hermit Crab", prices = {["default"] = 6.04, ["Ride"] = 39.38, ["Neon"] = 17.33, ["Neon|Ride"] = 69.96, ["Neon|Fly|Ride"] = 230.52, ["Mega"] = 152.25, ["Mega|Ride"] = 332.21, ["Mega|Fly|Ride"] = 332.21}},
    ["rbxassetid://92626539723202"] = {name = "Sea Angel", prices = {["default"] = 4.99, ["Fly"] = 34.13, ["Ride"] = 36.75, ["Fly|Ride"] = 157.5, ["Neon"] = 13.7, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 68.25, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 93.87, ["Mega|Fly"] = 577.85, ["Mega|Ride"] = 276.94, ["Mega|Fly|Ride"] = 380.9}},
    ["rbxassetid://15848329383"] = {name = "Jellyfish", prices = {["default"] = 525, ["Ride"] = 604.9, ["Fly|Ride"] = 699.03, ["Neon"] = 1839.54, ["Neon|Ride"] = 1693.13, ["Neon|Fly|Ride"] = 1704.94, ["Mega|Fly|Ride"] = 4793.25}},
    ["rbxassetid://5721843846"] = {name = "Sabertooth", prices = {["default"] = 2.1, ["Fly"] = 70.86, ["Ride"] = 16.25, ["Fly|Ride"] = 63.13, ["Neon"] = 14.86, ["Neon|Ride"] = 61.69, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 244.56, ["Mega|Fly|Ride"] = 315.98}},
    ["rbxassetid://9475753090"] = {name = "Albatross", prices = {["default"] = 8.67, ["Fly"] = 21.66, ["Ride"] = 21, ["Fly|Ride"] = 56.44, ["Neon"] = 42.87, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 115.26, ["Mega"] = 285.68, ["Mega|Fly"] = 276.94, ["Mega|Ride"] = 307.74, ["Mega|Fly|Ride"] = 755.3}},
    ["rbxassetid://96894173636082"] = {name = "Clementine Owl", prices = {["default"] = 6.5, ["Fly"] = 28.04, ["Ride"] = 30.17, ["Fly|Ride"] = 68.31, ["Neon"] = 15.1, ["Neon|Fly"] = 78.73, ["Neon|Ride"] = 42.16, ["Neon|Fly|Ride"] = 131.19, ["Mega"] = 111.47, ["Mega|Ride"] = 137.82, ["Mega|Fly|Ride"] = 408.19}},
    ["rbxassetid://10318105683"] = {name = "Orange Butterfly", prices = {["default"] = 51.77, ["Fly"] = 91.07, ["Ride"] = 59.07, ["Fly|Ride"] = 86.58, ["Neon"] = 216.43, ["Neon|Fly|Ride"] = 332.21, ["Mega|Ride"] = 845.25, ["Mega|Fly|Ride"] = 598.5}},
    ["rbxassetid://15937689999"] = {name = "Rattlesnake", prices = {["default"] = 2.1, ["Ride"] = 34.13, ["Fly|Ride"] = 57.75, ["Neon"] = 7.82, ["Neon|Ride"] = 58.45, ["Neon|Fly|Ride"] = 210, ["Mega"] = 86.58, ["Mega|Ride"] = 194.79, ["Mega|Fly|Ride"] = 307.74}},
    ["rbxassetid://10971808447"] = {name = "Evil Basilisk", prices = {["default"] = 3.29, ["Fly"] = 52.5, ["Ride"] = 20.57, ["Fly|Ride"] = 62.26, ["Neon"] = 98.44, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 140.67, ["Mega"] = 721.75, ["Mega|Ride"] = 389.57, ["Mega|Fly|Ride"] = 577.85}},
    ["rbxassetid://99104623628550"] = {name = "Snorgle", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 22.44, ["Fly|Ride"] = 72.52, ["Neon"] = 3.93, ["Neon|Ride"] = 31.5, ["Neon|Fly|Ride"] = 99.75, ["Mega"] = 124.89, ["Mega|Ride"] = 103.89, ["Mega|Fly|Ride"] = 313.85}},
    ["rbxassetid://136705425555561"] = {name = "Emperor Shrimp", prices = {["default"] = 9.59, ["Neon"] = 26.25, ["Mega"] = 202.15, ["Mega|Ride"] = 245.65}},
    ["rbxassetid://14398819258"] = {name = "Longhorn Cow", prices = {["default"] = 21.66, ["Ride"] = 143.59, ["Neon"] = 245.65, ["Mega"] = 331.42, ["Mega|Ride"] = 615.46, ["Mega|Fly|Ride"] = 1082.08}},
    ["rbxassetid://4708551284"] = {name = "Koala", prices = {["default"] = 10.31, ["Fly"] = 33.55, ["Ride"] = 26.25, ["Fly|Ride"] = 61.69, ["Neon"] = 44.63, ["Neon|Ride"] = 64.94, ["Neon|Fly|Ride"] = 146.87, ["Mega"] = 383.07, ["Mega|Ride"] = 311.07, ["Mega|Fly|Ride"] = 430.67}},
    ["rbxassetid://4115249264"] = {name = "Zombie Buffalo", prices = {["default"] = 202, ["Fly"] = 270.54, ["Ride"] = 245.44, ["Fly|Ride"] = 242.82, ["Neon"] = 1234.41, ["Neon|Ride"] = 801.01, ["Neon|Fly|Ride"] = 852.87, ["Mega|Fly|Ride"] = 3924.68}},
    ["rbxassetid://8939633862"] = {name = "Salamander", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 16.57, ["Fly|Ride"] = 55.26, ["Neon"] = 36.75, ["Neon|Ride"] = 31.46, ["Neon|Fly|Ride"] = 186.73, ["Mega"] = 154.45, ["Mega|Ride"] = 284.95, ["Mega|Fly|Ride"] = 211.32}},
    ["rbxassetid://7734902431"] = {name = "Halloween White Mummy Cat", prices = {["default"] = 2.1, ["Ride"] = 25.98, ["Fly|Ride"] = 116.82, ["Neon"] = 13.13, ["Neon|Ride"] = 277.03, ["Neon|Fly|Ride"] = 113.29, ["Mega"] = 105, ["Mega|Fly"] = 361.43, ["Mega|Ride"] = 142.85, ["Mega|Fly|Ride"] = 410.82}},
    ["rbxassetid://115869632070663"] = {name = "Snowball Pug", prices = {["default"] = 23.63, ["Ride"] = 91.88, ["Fly|Ride"] = 258.57, ["Neon"] = 78.73, ["Neon|Ride"] = 154.88, ["Neon|Fly|Ride"] = 282.19, ["Mega"] = 330.75, ["Mega|Ride"] = 313.69, ["Mega|Fly|Ride"] = 512.54}},
    ["rbxassetid://8077189379"] = {name = "Husky", prices = {["default"] = 56.43, ["Ride"] = 70.93, ["Fly|Ride"] = 108.42, ["Neon"] = 261.64, ["Neon|Ride"] = 286.06, ["Neon|Fly|Ride"] = 445.47, ["Mega|Ride"] = 1460.24, ["Mega|Fly|Ride"] = 1072.79}},
    ["rbxassetid://98003529163435"] = {name = "Maine Coon", prices = {["default"] = 11.06, ["Fly"] = 64.32, ["Ride"] = 58.45, ["Fly|Ride"] = 145.24, ["Neon"] = 45.94, ["Neon|Ride"] = 94.53, ["Neon|Fly|Ride"] = 432.84, ["Mega"] = 162.96, ["Mega|Ride"] = 236.25, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://12488273089"] = {name = "Yellow-lipped Sea Krait", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 23.82, ["Fly|Ride"] = 59.06, ["Neon"] = 15.73, ["Neon|Ride"] = 86.63}},
    ["rbxassetid://96760582519875"] = {name = "Cozy Mistletroll", prices = {["default"] = 4.81, ["Ride"] = 38.04, ["Fly|Ride"] = 395.06, ["Neon"] = 16.92, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 136.49, ["Mega"] = 122.13, ["Mega|Fly"] = 259.71, ["Mega|Ride"] = 141.75, ["Mega|Fly|Ride"] = 297.94}},
    ["rbxassetid://85229142142232"] = {name = "Bunny Swirl", prices = {["default"] = 59.83, ["Fly"] = 78.75, ["Ride"] = 99.68, ["Neon"] = 154.45, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 344.78, ["Mega"] = 576.22, ["Mega|Ride"] = 483.79, ["Mega|Fly|Ride"] = 523.94}},
    ["rbxassetid://121192022038625"] = {name = "Stygian Owl", prices = {["default"] = 2.1, ["Ride"] = 39.38, ["Neon"] = 5.96, ["Neon|Fly"] = 107.16, ["Neon|Ride"] = 41.13, ["Neon|Fly|Ride"] = 145.02, ["Mega"] = 35.44, ["Mega|Fly"] = 94.16, ["Mega|Ride"] = 103.69, ["Mega|Fly|Ride"] = 188.29}},
    ["rbxassetid://83732262844708"] = {name = "Pain au Chat", prices = {["default"] = 4.09, ["Ride"] = 254.29, ["Neon"] = 52.49, ["Mega"] = 203.44, ["Mega|Ride"] = 370.09, ["Mega|Fly|Ride"] = 307.13}},
    ["rbxassetid://12792506715"] = {name = "Goose", prices = {["default"] = 1680, ["Ride"] = 1640.63, ["Fly|Ride"] = 1942.5, ["Neon|Fly|Ride"] = 4476.68, ["Mega|Fly|Ride"] = 15118.69}},
    ["rbxassetid://12779257292"] = {name = "Pudding Cat", prices = {["default"] = 15.28, ["Ride"] = 28.46, ["Fly|Ride"] = 93.08, ["Neon"] = 61.69, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 156.45, ["Mega"] = 251.06, ["Mega|Ride"] = 288.75, ["Mega|Fly|Ride"] = 453.58}},
    ["rbxassetid://83376259738301"] = {name = "Mrs. Whiskerpips", prices = {["default"] = 2.1, ["Fly"] = 77.23, ["Ride"] = 21.27, ["Fly|Ride"] = 92.22, ["Neon"] = 10.49, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 33.07, ["Neon|Fly|Ride"] = 97.07, ["Mega"] = 73.48, ["Mega|Ride"] = 86.63, ["Mega|Fly|Ride"] = 207.67}},
    ["rbxassetid://110894046614323"] = {name = "Partridge", prices = {["default"] = 9.19, ["Ride"] = 106.05, ["Neon"] = 281.35, ["Neon|Ride"] = 288.93, ["Mega"] = 272.7, ["Mega|Fly|Ride"] = 418.79}},
    ["rbxassetid://114034119324343"] = {name = "Muskrat", prices = {["default"] = 2.1, ["Fly|Ride"] = 432.84, ["Neon"] = 2.1, ["Neon|Ride"] = 23.63, ["Mega"] = 11.78, ["Mega|Ride"] = 47.62, ["Mega|Fly|Ride"] = 145.02}},
    ["rbxassetid://15547904644"] = {name = "Harp Seal", prices = {["default"] = 78.44, ["Ride"] = 131.25, ["Fly|Ride"] = 380.35, ["Neon"] = 309.75, ["Neon|Ride"] = 392.18, ["Neon|Fly|Ride"] = 510.56, ["Mega"] = 1050, ["Mega|Ride"] = 1081.5, ["Mega|Fly|Ride"] = 1128.75}},
    ["rbxassetid://14978702254"] = {name = "Scarecrow Cat", prices = {["default"] = 3.39, ["Ride"] = 21.18, ["Fly|Ride"] = 131.24, ["Neon"] = 20.73, ["Neon|Ride"] = 72.52, ["Neon|Fly|Ride"] = 129.87, ["Mega"] = 192.67, ["Mega|Ride"] = 229.31, ["Mega|Fly|Ride"] = 406.88}},
    ["rbxassetid://95871612352029"] = {name = "Cold Cube", prices = {["default"] = 2.1, ["Ride"] = 24.93, ["Neon"] = 9.19, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 145.02, ["Mega"] = 112.88, ["Mega|Ride"] = 346.27, ["Mega|Fly|Ride"] = 288.93}},
    ["rbxassetid://114456035353449"] = {name = "Bauble Buddies", prices = {["default"] = 29.49, ["Fly"] = 59.38, ["Ride"] = 36.75, ["Fly|Ride"] = 108.21, ["Neon"] = 70.88, ["Neon|Fly"] = 216.43, ["Neon|Ride"] = 120.74, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 242.82, ["Mega|Ride"] = 321.57, ["Mega|Fly|Ride"] = 378}},
    ["rbxassetid://15383967605"] = {name = "Gingerbread Mouse", prices = {["default"] = 3.92, ["Fly"] = 157.5, ["Ride"] = 26.24, ["Fly|Ride"] = 90.8, ["Neon"] = 15.28, ["Neon|Ride"] = 44.63, ["Neon|Fly|Ride"] = 115.8, ["Mega"] = 170.63, ["Mega|Ride"] = 150.94, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://11767069383"] = {name = "Woolly Rhino", prices = {["default"] = 39.38, ["Ride"] = 108.34, ["Neon"] = 288.93, ["Neon|Ride"] = 523.69, ["Mega"] = 1069.69, ["Mega|Ride"] = 828.47, ["Mega|Fly|Ride"] = 1267.88}},
    ["rbxassetid://95133623103638"] = {name = "Samoyed", prices = {["default"] = 3.89, ["Ride"] = 73.5, ["Fly|Ride"] = 157.49, ["Neon"] = 19.67, ["Neon|Ride"] = 82.49, ["Neon|Fly|Ride"] = 131.15, ["Mega"] = 89.1, ["Mega|Ride"] = 128.51, ["Mega|Fly|Ride"] = 241.5}},
    ["rbxassetid://8071236757"] = {name = "St Bernard", prices = {["default"] = 8.39, ["Fly"] = 65.63, ["Ride"] = 20.57, ["Fly|Ride"] = 53.82, ["Neon"] = 42.84, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 108.23, ["Mega"] = 277.94, ["Mega|Ride"] = 273, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://14276930615"] = {name = "Alley Cat", prices = {["default"] = 144.38, ["Fly"] = 274.86, ["Ride"] = 164.06, ["Fly|Ride"] = 288.75, ["Neon"] = 678.57, ["Neon|Ride"] = 577.85, ["Neon|Fly|Ride"] = 735.82, ["Mega|Fly|Ride"] = 2145.94}},
    ["rbxassetid://6498256417"] = {name = "Dolphin", prices = {["default"] = 2.1, ["Fly"] = 25.36, ["Ride"] = 17.07, ["Fly|Ride"] = 45.67, ["Neon"] = 13.13, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 24.94, ["Neon|Fly|Ride"] = 82.6, ["Mega|Ride"] = 288.93}},
    ["rbxassetid://7734900468"] = {name = "Halloween White Skeleton Dog", prices = {["default"] = 3.93, ["Fly"] = 24.9, ["Ride"] = 18.87, ["Fly|Ride"] = 58.47, ["Neon"] = 22.32, ["Neon|Ride"] = 30.81, ["Neon|Fly|Ride"] = 145.02, ["Mega"] = 157.5, ["Mega|Ride"] = 186.38, ["Mega|Fly|Ride"] = 231}},
    ["rbxassetid://9982202041"] = {name = "Poodle", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 15.81, ["Fly|Ride"] = 52.5, ["Neon"] = 2.1, ["Neon|Fly"] = 19.51, ["Neon|Ride"] = 13.13, ["Neon|Fly|Ride"] = 43.19, ["Mega"] = 11.8, ["Mega|Ride"] = 27.56, ["Mega|Fly|Ride"] = 76.13}},
    ["rbxassetid://73671766703168"] = {name = "Pilot Gull", prices = {["default"] = 2.1, ["Fly"] = 38.56, ["Ride"] = 20.11, ["Neon"] = 2.1, ["Neon|Ride"] = 43.3, ["Neon|Fly|Ride"] = 77.23, ["Mega"] = 14.41, ["Mega|Ride"] = 38.75, ["Mega|Fly|Ride"] = 117.74}},
    ["rbxassetid://14146127209"] = {name = "Indian Leopard", prices = {["default"] = 2.1, ["Fly"] = 135.7, ["Ride"] = 19.69, ["Neon"] = 20.57, ["Neon|Ride"] = 104.35, ["Neon|Fly|Ride"] = 508.27, ["Mega"] = 145.02, ["Mega|Ride"] = 239.15}},
    ["rbxassetid://113558592714438"] = {name = "Seabed Creeper", prices = {["default"] = 72.19, ["Ride"] = 135.55, ["Neon"] = 408.19, ["Neon|Ride"] = 597.19, ["Neon|Fly|Ride"] = 630, ["Mega"] = 774.38}},
    ["rbxassetid://4281674713"] = {name = "Bee", prices = {["default"] = 2.1, ["Fly"] = 17.05, ["Ride"] = 17.07, ["Fly|Ride"] = 34.13, ["Neon"] = 10.5, ["Neon|Fly"] = 24.94, ["Neon|Ride"] = 22.25, ["Neon|Fly|Ride"] = 64.94, ["Mega"] = 131.4, ["Mega|Fly"] = 214.31, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 171.77}},
    ["rbxassetid://5862774392"] = {name = "Bat", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 19.09, ["Fly|Ride"] = 72.21, ["Neon"] = 12.81, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 89.82, ["Mega"] = 140.9, ["Mega|Fly"] = 145.02, ["Mega|Ride"] = 98.43, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://18223359092"] = {name = "Birthday Butterfly 2024", prices = {["default"] = 4.78, ["Fly"] = 129.94, ["Ride"] = 26.25, ["Fly|Ride"] = 115.71, ["Neon"] = 9.19, ["Neon|Ride"] = 35.74, ["Neon|Fly|Ride"] = 140.44, ["Mega"] = 78.37, ["Mega|Fly"] = 212.63, ["Mega|Ride"] = 93.32, ["Mega|Fly|Ride"] = 154.33}},
    ["rbxassetid://17822765706"] = {name = "Pink Betta Fish", prices = {["default"] = 15.74, ["Ride"] = 57.75, ["Neon"] = 41.13, ["Neon|Ride"] = 92.08, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 288.93, ["Mega|Fly"] = 461.02, ["Mega|Ride"] = 240.19, ["Mega|Fly|Ride"] = 1069.1}},
    ["rbxassetid://14146174264"] = {name = "Rock Pigeon", prices = {["default"] = 5.25, ["Neon"] = 78.75, ["Mega"] = 354.93}},
    ["rbxassetid://11758575946"] = {name = "Water Moon Bear", prices = {["default"] = 3.4, ["Fly"] = 61.9, ["Ride"] = 17.05, ["Fly|Ride"] = 61.68, ["Neon"] = 18.83, ["Neon|Fly"] = 196.65, ["Neon|Ride"] = 35.43, ["Neon|Fly|Ride"] = 115.26, ["Mega"] = 274.86, ["Mega|Ride"] = 156.19, ["Mega|Fly|Ride"] = 309.75}},
    ["rbxassetid://6498256132"] = {name = "Seahorse", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 16.05, ["Fly|Ride"] = 52.5, ["Neon"] = 10.32, ["Neon|Fly"] = 46.11, ["Neon|Ride"] = 33.12, ["Neon|Fly|Ride"] = 105, ["Mega"] = 220.76, ["Mega|Ride"] = 158.65, ["Mega|Fly|Ride"] = 224.44}},
    ["rbxassetid://13664973582"] = {name = "Many Mackerel", prices = {["default"] = 257.25, ["Fly"] = 393.75, ["Ride"] = 249.37, ["Fly|Ride"] = 389.55, ["Neon"] = 1393.72, ["Neon|Ride"] = 1383.03, ["Neon|Fly|Ride"] = 1527.89, ["Mega|Fly|Ride"] = 3661.88}},
    ["rbxassetid://114806716799554"] = {name = "Ringmaster Gibbon", prices = {["default"] = 3.91, ["Fly|Ride"] = 108.23, ["Neon"] = 15.7, ["Neon|Ride"] = 58.45, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 84, ["Mega|Ride"] = 304.56, ["Mega|Fly|Ride"] = 361.43}},
    ["rbxassetid://14360917588"] = {name = "Magma Moose", prices = {["default"] = 2.1, ["Ride"] = 18.26, ["Fly|Ride"] = 61.66, ["Neon"] = 16.21, ["Neon|Ride"] = 34.97, ["Neon|Fly|Ride"] = 145.02, ["Mega"] = 141.75, ["Mega|Ride"] = 160.16, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://18957942216"] = {name = "Starhopper", prices = {["default"] = 6.57, ["Neon"] = 28.61, ["Neon|Fly|Ride"] = 620.43, ["Mega"] = 155.84, ["Mega|Ride"] = 332.21, ["Mega|Fly|Ride"] = 849.85}},
    ["rbxassetid://3181727071"] = {name = "Puma", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 16.17, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 27.33, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 38.19, ["Mega"] = 19.42, ["Mega|Fly"] = 84, ["Mega|Ride"] = 28.14, ["Mega|Fly|Ride"] = 101.06}},
    ["rbxassetid://4841039508"] = {name = "Rock", prices = {["default"] = 2.1, ["Fly"] = 36.45, ["Ride"] = 16.53, ["Fly|Ride"] = 91.53, ["Neon"] = 13.42, ["Neon|Ride"] = 31.5, ["Neon|Fly|Ride"] = 78.73, ["Mega"] = 125.95, ["Mega|Ride"] = 110.5, ["Mega|Fly|Ride"] = 218.96}},
    ["rbxassetid://94235745630523"] = {name = "Rainbow Trout", prices = {["default"] = 8.67, ["Neon"] = 10.6, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 64.93, ["Mega|Ride"] = 178.38, ["Mega|Fly|Ride"] = 285.68}},
    ["rbxassetid://4440867249"] = {name = "Llama", prices = {["default"] = 84, ["Fly"] = 145.02, ["Ride"] = 118.13, ["Fly|Ride"] = 164.49, ["Neon|Ride"] = 455.26, ["Neon|Fly|Ride"] = 471.19, ["Mega|Ride"] = 3608.72, ["Mega|Fly|Ride"] = 1706.25}},
    ["rbxassetid://11571113805"] = {name = "Bloodhound", prices = {["default"] = 3.89, ["Fly"] = 78.75, ["Ride"] = 31.14, ["Neon"] = 20.98, ["Neon|Ride"] = 61.61, ["Neon|Fly|Ride"] = 145.02, ["Mega"] = 124.69, ["Mega|Ride"] = 150.81, ["Mega|Fly|Ride"] = 361.91}},
    ["rbxassetid://78423968285099"] = {name = "Wren", prices = {["default"] = 2.1, ["Neon"] = 6.14, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 517.5, ["Mega"] = 45.94, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 214.27}},
    ["rbxassetid://110871792705214"] = {name = "Burger Bear", prices = {["default"] = 63, ["Ride"] = 131.25, ["Fly|Ride"] = 411.2, ["Neon"] = 211.02, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 285.18, ["Mega"] = 504, ["Mega|Ride"] = 557.75, ["Mega|Fly|Ride"] = 708.14}},
    ["rbxassetid://3181727637"] = {name = "Fennec Fox", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 12.71, ["Fly|Ride"] = 55.31, ["Neon"] = 2.1, ["Neon|Fly"] = 19.5, ["Neon|Ride"] = 15.73, ["Neon|Fly|Ride"] = 38.07, ["Mega"] = 17.46, ["Mega|Fly"] = 77.23, ["Mega|Ride"] = 30.18, ["Mega|Fly|Ride"] = 102.27}},
    ["rbxassetid://115530716039589"] = {name = "Milk Choccybunny", prices = {["default"] = 2.1, ["Ride"] = 72.52, ["Neon"] = 2.1, ["Neon|Ride"] = 43.32, ["Mega"] = 26.25, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 73.87, ["Mega|Fly|Ride"] = 293.63}},
    ["rbxassetid://83001092186817"] = {name = "White Choccybunny", prices = {["default"] = 2.1, ["Ride"] = 40.65, ["Fly|Ride"] = 131.25, ["Neon"] = 9.19, ["Neon|Fly|Ride"] = 154.45, ["Mega"] = 52.5, ["Mega|Ride"] = 111.45}},
    ["rbxassetid://103795616446776"] = {name = "Waffle Wyrm", prices = {["default"] = 8.67, ["Fly"] = 38.04, ["Ride"] = 28.88, ["Fly|Ride"] = 108.34, ["Neon"] = 15.7, ["Neon|Fly"] = 112.87, ["Neon|Ride"] = 43.29, ["Neon|Fly|Ride"] = 171.93, ["Mega"] = 81.48, ["Mega|Fly"] = 154.88, ["Mega|Ride"] = 92.93, ["Mega|Fly|Ride"] = 212.63}},
    ["rbxassetid://9982358951"] = {name = "Orangutan", prices = {["default"] = 2.1, ["Fly"] = 16.25, ["Ride"] = 12.99, ["Fly|Ride"] = 31.08, ["Neon"] = 2.1, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 65.62, ["Mega"] = 14.42, ["Mega|Ride"] = 28.53, ["Mega|Fly|Ride"] = 142.42}},
    ["rbxassetid://129021417712364"] = {name = "Kage Crow", prices = {["default"] = 11.46, ["Ride"] = 105, ["Fly|Ride"] = 328.13, ["Neon"] = 63.87, ["Neon|Fly"] = 154.45, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 430.67, ["Mega|Ride"] = 343.46, ["Mega|Fly|Ride"] = 423.1}},
    ["rbxassetid://4849941238"] = {name = "Hedgehog", prices = {["default"] = 2743.12, ["Ride"] = 3062.07, ["Fly|Ride"] = 2625, ["Neon|Ride"] = 6562.5, ["Neon|Fly|Ride"] = 10532.9, ["Mega|Fly|Ride"] = 36069.77}},
    ["rbxassetid://4800190144"] = {name = "Ginger Cat", prices = {["default"] = 2.1, ["Fly"] = 37.89, ["Ride"] = 15.73, ["Fly|Ride"] = 42.03, ["Neon"] = 6.54, ["Neon|Fly"] = 59.06, ["Neon|Ride"] = 20.45, ["Neon|Fly|Ride"] = 64.97, ["Mega"] = 72.52, ["Mega|Fly"] = 108.23, ["Mega|Ride"] = 97.05, ["Mega|Fly|Ride"] = 209.56}},
    ["rbxassetid://18119333909"] = {name = "Rodeo Bull", prices = {["default"] = 2.1, ["Neon"] = 13.12, ["Neon|Fly|Ride"] = 230.52, ["Mega"] = 52.5, ["Mega|Fly"] = 656.25, ["Mega|Ride"] = 322.88, ["Mega|Fly|Ride"] = 865.67}},
    ["rbxassetid://11837080223"] = {name = "Highland Cow", prices = {["default"] = 19.03, ["Ride"] = 39.38, ["Fly|Ride"] = 77.44, ["Neon"] = 129.93, ["Neon|Ride"] = 141.75, ["Neon|Fly|Ride"] = 368.82, ["Mega"] = 1082.08, ["Mega|Ride"] = 354.17, ["Mega|Fly|Ride"] = 767.82}},
    ["rbxassetid://14398816006"] = {name = "Rooster", prices = {["default"] = 65.63, ["Ride"] = 175.88, ["Neon"] = 160.13, ["Neon|Fly|Ride"] = 865.67, ["Mega"] = 735, ["Mega|Ride"] = 648.17, ["Mega|Fly|Ride"] = 512.92}},
    ["rbxassetid://3409444089"] = {name = "Hyena", prices = {["default"] = 182.44, ["Fly"] = 276.63, ["Ride"] = 210.41, ["Fly|Ride"] = 275.63, ["Neon"] = 1151.37, ["Neon|Ride"] = 794.26, ["Neon|Fly|Ride"] = 827.39, ["Mega"] = 6492.44, ["Mega|Fly|Ride"] = 2858.1}},
    ["rbxassetid://127067345833475"] = {name = "Hummingbird", prices = {["default"] = 6.6, ["Ride"] = 26.25, ["Fly|Ride"] = 88.93, ["Neon"] = 15.75, ["Neon|Ride"] = 99.79, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 145.02, ["Mega|Fly"] = 13125, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://130497948875084"] = {name = "Marabou Stork", prices = {["default"] = 2.1, ["Fly|Ride"] = 131.25, ["Neon"] = 7.86, ["Neon|Ride"] = 29.23, ["Mega"] = 72.52, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://127017727552531"] = {name = "Angus Calf", prices = {["default"] = 2.1, ["Fly"] = 105, ["Ride"] = 23.3, ["Neon"] = 6.54, ["Neon|Ride"] = 26.54, ["Neon|Fly|Ride"] = 105.67, ["Mega"] = 64.32, ["Mega|Fly"] = 154.45, ["Mega|Ride"] = 111.47, ["Mega|Fly|Ride"] = 187.69}},
    ["rbxassetid://12779130089"] = {name = "Sprout Snail", prices = {["default"] = 15.74, ["Ride"] = 19.69, ["Neon"] = 216.43, ["Neon|Ride"] = 1587.42, ["Mega"] = 293.25, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 437.73}},
    ["rbxassetid://117824155556510"] = {name = "Princess Mare", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Neon"] = 2.1, ["Neon|Ride"] = 37.89, ["Mega"] = 11.82, ["Mega|Fly"] = 86.58, ["Mega|Ride"] = 98.12}},
    ["rbxassetid://122766274014139"] = {name = "Gaelic Fae", prices = {["default"] = 101.7, ["Fly|Ride"] = 189, ["Neon"] = 439.2, ["Neon|Ride"] = 409.04, ["Neon|Fly|Ride"] = 720.67, ["Mega"] = 1417.5, ["Mega|Fly|Ride"] = 1539.54}},
    ["rbxassetid://17255807019"] = {name = "Weevil", prices = {["default"] = 2.1, ["Ride"] = 32.29, ["Neon"] = 6.96, ["Neon|Ride"] = 128.62, ["Neon|Fly|Ride"] = 288.93, ["Mega"] = 82.25}},
    ["rbxassetid://3743720235"] = {name = "Capybara", prices = {["default"] = 47.81, ["Ride"] = 91.88, ["Fly|Ride"] = 196.88, ["Neon"] = 288.93, ["Neon|Ride"] = 414.11, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 2625, ["Mega|Ride"] = 1437, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://106815320234576"] = {name = "Ehecatl", prices = {["default"] = 2.1, ["Fly"] = 19.5, ["Ride"] = 16.35, ["Fly|Ride"] = 86.58, ["Neon"] = 3.63, ["Neon|Fly"] = 72.52, ["Neon|Ride"] = 31.39, ["Neon|Fly|Ride"] = 101.73, ["Mega"] = 29.23, ["Mega|Ride"] = 72.19, ["Mega|Fly|Ride"] = 156.76}},
    ["rbxassetid://110449571836616"] = {name = "Irish Setter", prices = {["default"] = 2.1, ["Ride"] = 2885.9, ["Neon"] = 13.13, ["Mega"] = 96.83, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 649.26}},
    ["rbxassetid://93751644677101"] = {name = "Winter Doe", prices = {["default"] = 3.21, ["Fly"] = 86.58, ["Ride"] = 32.82, ["Fly|Ride"] = 131.25, ["Neon"] = 15.75, ["Neon|Ride"] = 94.16, ["Neon|Fly|Ride"] = 292.76, ["Mega"] = 112.44, ["Mega|Ride"] = 202.36, ["Mega|Fly|Ride"] = 274.86}},
    ["rbxassetid://90667836208550"] = {name = "Munchkin Cat", prices = {["default"] = 676.54, ["Ride"] = 707.76, ["Fly|Ride"] = 830.82, ["Neon"] = 1378.13, ["Neon|Ride"] = 1377.95, ["Neon|Fly|Ride"] = 1587.42, ["Mega"] = 5771.79, ["Mega|Ride"] = 4530.65, ["Mega|Fly|Ride"] = 3577.75}},
    ["rbxassetid://3743734696"] = {name = "Rhino", prices = {["default"] = 36.75, ["Fly"] = 865.67, ["Ride"] = 47.25, ["Fly|Ride"] = 104.9, ["Neon"] = 207.84, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 241.14, ["Mega"] = 1097.24, ["Mega|Ride"] = 962.07, ["Mega|Fly|Ride"] = 1995}},
    ["rbxassetid://7734928397"] = {name = "Halloween Blue Scorpion", prices = {["default"] = 2.1, ["Ride"] = 15.74, ["Fly|Ride"] = 65.63, ["Neon"] = 4.72, ["Neon|Ride"] = 21.67, ["Neon|Fly|Ride"] = 86.57, ["Mega"] = 52.5, ["Mega|Ride"] = 70.88, ["Mega|Fly|Ride"] = 157.49}},
    ["rbxassetid://116859365721104"] = {name = "Shadow Dragon Ducky", prices = {["default"] = 11.19, ["Fly"] = 111.57, ["Ride"] = 32.82, ["Fly|Ride"] = 141.75, ["Neon"] = 35.47, ["Neon|Fly"] = 108.34, ["Neon|Ride"] = 81.38, ["Neon|Fly|Ride"] = 182.43, ["Mega"] = 230.77, ["Mega|Fly"] = 590.63, ["Mega|Ride"] = 281.87, ["Mega|Fly|Ride"] = 367.22}},
    ["rbxassetid://6060991084"] = {name = "Musk Ox", prices = {["default"] = 5.6, ["Ride"] = 21.66, ["Fly|Ride"] = 101.73, ["Neon"] = 67.1, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 153.57, ["Mega"] = 361.43, ["Mega|Ride"] = 361.43, ["Mega|Fly|Ride"] = 376.58}},
    ["rbxassetid://119284351481681"] = {name = "Violet Friend", prices = {["default"] = 3.93, ["Neon"] = 15.2, ["Neon|Ride"] = 288.93, ["Mega"] = 40.65, ["Mega|Ride"] = 137.17, ["Mega|Fly|Ride"] = 145.02}},
    ["rbxassetid://10971808356"] = {name = "Basilisk", prices = {["default"] = 2.1, ["Fly"] = 145.68, ["Ride"] = 15.58, ["Fly|Ride"] = 55.12, ["Neon"] = 11.82, ["Neon|Ride"] = 59.07, ["Mega"] = 202.36, ["Mega|Ride"] = 129.87, ["Mega|Fly|Ride"] = 432.84}},
    ["rbxassetid://3744706727"] = {name = "Platypus", prices = {["default"] = 84, ["Ride"] = 105, ["Fly|Ride"] = 212.63, ["Neon|Ride"] = 459.38, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 4149.05, ["Mega|Fly|Ride"] = 2538.55}},
    ["rbxassetid://12480556316"] = {name = "Black Macaque", prices = {["default"] = 59.95, ["Ride"] = 91.07, ["Neon"] = 207.47}},
    ["rbxassetid://4849941000"] = {name = "Dalmatian", prices = {["default"] = 2705.19, ["Ride"] = 2205, ["Fly|Ride"] = 2100, ["Neon"] = 12984.86, ["Neon|Fly|Ride"] = 7991.51, ["Mega|Fly|Ride"] = 19950}},
    ["rbxassetid://139319822015938"] = {name = "Sea Skeleton Panda", prices = {["default"] = 2.1, ["Fly"] = 65625, ["Ride"] = 22.32, ["Fly|Ride"] = 154.39, ["Neon"] = 10.63, ["Neon|Fly"] = 68.18, ["Neon|Ride"] = 48.86, ["Neon|Fly|Ride"] = 188.27, ["Mega"] = 108.31, ["Mega|Ride"] = 145.02, ["Mega|Fly|Ride"] = 287.84}},
    ["rbxassetid://104838807480936"] = {name = "Winter Fawn", prices = {["default"] = 2.41, ["Ride"] = 21.63, ["Neon"] = 9.18, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 111.47, ["Mega"] = 77.42, ["Mega|Ride"] = 95.96, ["Mega|Fly|Ride"] = 272.35}},
    ["rbxassetid://100705885132301"] = {name = "Cabbit", prices = {["default"] = 1443.75, ["Ride"] = 1585.5, ["Fly|Ride"] = 1800.59, ["Neon"] = 4906.13, ["Neon|Fly|Ride"] = 4232.68, ["Mega"] = 17313.14, ["Mega|Ride"] = 16376.08, ["Mega|Fly|Ride"] = 12606.57}},
    ["rbxassetid://12480406935"] = {name = "Binturong", prices = {["default"] = 66.94, ["Neon"] = 376.79, ["Neon|Ride"] = 463.15, ["Neon|Fly|Ride"] = 1076.46, ["Mega"] = 1069.1, ["Mega|Ride"] = 840, ["Mega|Fly|Ride"] = 1731.32}},
    ["rbxassetid://73245262062822"] = {name = "Prism Snake", prices = {["default"] = 3.82, ["Ride"] = 38.98, ["Fly|Ride"] = 52.5, ["Neon"] = 10.59, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 115.8, ["Mega"] = 129.87, ["Mega|Ride"] = 283.52, ["Mega|Fly|Ride"] = 364.23}},
    ["rbxassetid://113717425344888"] = {name = "Magpie", prices = {["default"] = 2.1, ["Neon"] = 3.39, ["Neon|Fly"] = 36.75, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 111.47, ["Mega"] = 18.38, ["Mega|Fly"] = 656.25}},
    ["rbxassetid://10318105900"] = {name = "Purple Butterfly", prices = {["default"] = 108.23, ["Ride"] = 118.13, ["Neon"] = 505.35, ["Neon|Fly|Ride"] = 995.52, ["Mega"] = 8656.57, ["Mega|Fly|Ride"] = 5571.08}},
    ["rbxassetid://95049698731940"] = {name = "Throwback Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15503941919"] = {name = "Arctic Hare", prices = {["default"] = 3.18, ["Ride"] = 62.26, ["Neon"] = 7.85, ["Neon|Ride"] = 39.37, ["Neon|Fly|Ride"] = 127.71, ["Mega"] = 70.86, ["Mega|Ride"] = 122.07, ["Mega|Fly|Ride"] = 288.93}},
    ["rbxassetid://10274421272"] = {name = "Royal Corgi", prices = {["default"] = 135.19, ["Ride"] = 158.13, ["Neon|Ride"] = 705.34, ["Neon|Fly|Ride"] = 446.25, ["Mega"] = 3017.44, ["Mega|Ride"] = 2493.75}},
    ["rbxassetid://13978968837"] = {name = "Bird of Paradise", prices = {["default"] = 7.88, ["Fly"] = 98.44, ["Neon"] = 72.52, ["Neon|Ride"] = 58.45, ["Neon|Fly|Ride"] = 223.6, ["Mega"] = 110.25, ["Mega|Ride"] = 194.79, ["Mega|Fly|Ride"] = 214.37}},
    ["rbxassetid://3261465850"] = {name = "Pink Cat", prices = {["default"] = 298.15, ["Ride"] = 393.88, ["Fly|Ride"] = 393.75, ["Neon|Ride"] = 1191.75, ["Neon|Fly|Ride"] = 1414.28, ["Mega|Fly|Ride"] = 4074.14}},
    ["rbxassetid://8969010905"] = {name = "Red Fox", prices = {["default"] = 3.21, ["Fly"] = 91.8, ["Ride"] = 24.91, ["Fly|Ride"] = 69.17, ["Neon"] = 39.2, ["Neon|Ride"] = 46.11, ["Neon|Fly|Ride"] = 131.67, ["Mega"] = 196.27, ["Mega|Ride"] = 136.32, ["Mega|Fly|Ride"] = 299.25}},
    ["rbxassetid://3181728128"] = {name = "Red Panda", prices = {["default"] = 2.1, ["Fly"] = 19.5, ["Ride"] = 14.05, ["Fly|Ride"] = 35.47, ["Neon"] = 3.93, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 64.94, ["Mega"] = 36.75, ["Mega|Ride"] = 59.95, ["Mega|Fly|Ride"] = 121.01}},
    ["rbxassetid://13077769577"] = {name = "Pelican", prices = {["default"] = 985.9, ["Fly"] = 1154.58, ["Ride"] = 1050, ["Fly|Ride"] = 1081, ["Neon|Fly|Ride"] = 6147.5, ["Mega|Fly|Ride"] = 18756.64}},
    ["rbxassetid://115281603518501"] = {name = "DJ Snooze", prices = {["default"] = 5.92, ["Fly"] = 39.38, ["Ride"] = 60.88, ["Neon"] = 38.06, ["Mega"] = 113.91, ["Mega|Ride"] = 192.71, ["Mega|Fly|Ride"] = 425.92}},
    ["rbxassetid://111847888001946"] = {name = "Choco Penguin", prices = {["default"] = 8.23, ["Ride"] = 32.48, ["Fly|Ride"] = 127.71, ["Neon"] = 21, ["Neon|Fly"] = 72.52, ["Neon|Ride"] = 58.12, ["Neon|Fly|Ride"] = 117.86, ["Mega"] = 232.56, ["Mega|Ride"] = 232.32, ["Mega|Fly|Ride"] = 304.34}},
    ["rbxassetid://4621220487"] = {name = "Panda", prices = {["default"] = 36.74, ["Fly"] = 61.69, ["Ride"] = 27.26, ["Fly|Ride"] = 84, ["Neon|Fly"] = 12600, ["Neon|Ride"] = 216.57, ["Neon|Fly|Ride"] = 213.51, ["Mega|Ride"] = 920.88, ["Mega|Fly|Ride"] = 969.94}},
    ["rbxassetid://12917347184"] = {name = "Flower Power Duckling", prices = {["default"] = 15.86, ["Fly"] = 65.62, ["Ride"] = 28.88, ["Fly|Ride"] = 98.44, ["Neon"] = 65.61, ["Neon|Ride"] = 56.32, ["Neon|Fly|Ride"] = 119.88, ["Mega|Ride"] = 336, ["Mega|Fly|Ride"] = 407.76}},
    ["rbxassetid://93775555430694"] = {name = "Pumpkin Friend", prices = {["default"] = 65.63, ["Fly"] = 91.88, ["Ride"] = 105.77, ["Fly|Ride"] = 393.74, ["Neon"] = 91.25, ["Neon|Fly"] = 115.8, ["Neon|Ride"] = 128.78, ["Neon|Fly|Ride"] = 656.25, ["Mega|Ride"] = 603.15, ["Mega|Fly|Ride"] = 757.46}},
    ["rbxassetid://83317902236850"] = {name = "Kakapo", prices = {["default"] = 2.1, ["Ride"] = 186.87, ["Fly|Ride"] = 152.29, ["Neon"] = 2.1, ["Neon|Ride"] = 91.07, ["Mega"] = 15.74, ["Mega|Ride"] = 82.25, ["Mega|Fly|Ride"] = 145.02}},
    ["rbxassetid://5862774043"] = {name = "Ghost Bunny", prices = {["default"] = 43.22, ["Fly"] = 52.5, ["Ride"] = 54.99, ["Fly|Ride"] = 104.9, ["Neon"] = 196.88, ["Neon|Ride"] = 245.42, ["Neon|Fly|Ride"] = 354.38, ["Mega"] = 3462.63, ["Mega|Ride"] = 2164.15, ["Mega|Fly|Ride"] = 863.63}},
    ["rbxassetid://10639131895"] = {name = "Spider Crab", prices = {["default"] = 2.1, ["Fly"] = 747.99, ["Ride"] = 18.51, ["Fly|Ride"] = 113.02, ["Neon|Ride"] = 47.62, ["Neon|Fly|Ride"] = 432.84, ["Mega"] = 525}},
    ["rbxassetid://10193736072"] = {name = "Red Crowned Crane", prices = {["default"] = 2.1, ["Fly"] = 53.03, ["Ride"] = 29.23, ["Fly|Ride"] = 39.38, ["Neon"] = 27.41, ["Neon|Fly"] = 144.38, ["Neon|Ride"] = 41.13, ["Mega"] = 538.97}},
    ["rbxassetid://13804047294"] = {name = "Arctic Tern", prices = {["default"] = 2.63, ["Ride"] = 42.87, ["Neon"] = 14.44, ["Neon|Fly|Ride"] = 560.53, ["Mega"] = 187.69, ["Mega|Ride"] = 131.25}},
    ["rbxassetid://14883937353"] = {name = "Ghost Dog", prices = {["default"] = 37.79, ["Fly"] = 179.86, ["Ride"] = 51.96, ["Fly|Ride"] = 541.06, ["Neon"] = 105, ["Neon|Ride"] = 166.68, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 636.27, ["Mega|Ride"] = 656.95, ["Mega|Fly|Ride"] = 528.94}},
    ["rbxassetid://103241919688695"] = {name = "2025 Birthday Butterfly", prices = {["default"] = 3.93, ["Neon"] = 26.23, ["Neon|Ride"] = 72.52, ["Mega"] = 101.73, ["Mega|Ride"] = 145.02}},
    ["rbxassetid://86594144838863"] = {name = "Tree Frog", prices = {["default"] = 2.1, ["Ride"] = 28.14, ["Neon"] = 2.1, ["Neon|Ride"] = 19.69, ["Mega"] = 13.12, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://99048375832409"] = {name = "Shih Tzu", prices = {["default"] = 2.1, ["Fly"] = 34.13, ["Ride"] = 39.37, ["Neon"] = 2.1, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 108.23, ["Mega"] = 11.8, ["Mega|Ride"] = 39.34, ["Mega|Fly|Ride"] = 124.68}},
    ["rbxassetid://6998403122"] = {name = "Kirin", prices = {["default"] = 2.1, ["Fly"] = 1470.61, ["Ride"] = 14.43, ["Fly|Ride"] = 52.49, ["Neon"] = 5.25, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 20.11, ["Neon|Fly|Ride"] = 82.26, ["Mega"] = 53.82, ["Mega|Ride"] = 78.39, ["Mega|Fly|Ride"] = 111.57}},
    ["rbxassetid://15930472964"] = {name = "Gila Monster", prices = {["default"] = 2.1, ["Ride"] = 28.88, ["Fly|Ride"] = 5186.31, ["Neon"] = 15.75, ["Mega"] = 245.65, ["Mega|Ride"] = 288.93}},
    ["rbxassetid://5721843144"] = {name = "Dilophosaurus", prices = {["default"] = 2.1, ["Fly"] = 25.41, ["Ride"] = 14.95, ["Fly|Ride"] = 40.68, ["Neon"] = 23.82, ["Neon|Fly"] = 245.65, ["Neon|Ride"] = 36.75, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 416.73, ["Mega|Fly|Ride"] = 272.94}},
    ["rbxassetid://109520235810036"] = {name = "Mini Schnauzer", prices = {["default"] = 57.7, ["Ride"] = 163.41, ["Fly|Ride"] = 535.64, ["Neon"] = 245.65, ["Neon|Ride"] = 305.13, ["Neon|Fly|Ride"] = 492.19, ["Mega"] = 1229.74, ["Mega|Ride"] = 960.3, ["Mega|Fly|Ride"] = 1154.58}},
    ["rbxassetid://3181728229"] = {name = "Snow Cat", prices = {["default"] = 2.1, ["Fly"] = 16.85, ["Ride"] = 17.07, ["Fly|Ride"] = 48.96, ["Neon"] = 2.1, ["Neon|Fly"] = 20.69, ["Neon|Ride"] = 20.6, ["Neon|Fly|Ride"] = 55.82, ["Mega"] = 27.55, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 99.75}},
    ["rbxassetid://4506925747"] = {name = "Wolf", prices = {["default"] = 5.08, ["Fly"] = 57.85, ["Ride"] = 24.92, ["Fly|Ride"] = 80.09, ["Neon"] = 32.48, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 55.2, ["Neon|Fly|Ride"] = 112.54, ["Mega"] = 236.25, ["Mega|Ride"] = 328.13, ["Mega|Fly|Ride"] = 402.54}},
    ["rbxassetid://5862774473"] = {name = "Albino Bat", prices = {["default"] = 11.68, ["Fly"] = 23.63, ["Ride"] = 21.08, ["Fly|Ride"] = 68.25, ["Neon"] = 101.73, ["Neon|Fly"] = 153.57, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 93.08, ["Mega"] = 328.13, ["Mega|Ride"] = 300.57, ["Mega|Fly|Ride"] = 394.33}},
    ["rbxassetid://14978701751"] = {name = "Scarecrow", prices = {["default"] = 2.1, ["Fly"] = 140.44, ["Ride"] = 39.38, ["Fly|Ride"] = 65.63, ["Neon"] = 10.48, ["Neon|Fly"] = 77.23, ["Neon|Ride"] = 55.2, ["Neon|Fly|Ride"] = 230.52, ["Mega"] = 177.19, ["Mega|Ride"] = 175.88, ["Mega|Fly|Ride"] = 427.43}},
    ["rbxassetid://10235589000"] = {name = "Corgi", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 15.74, ["Fly|Ride"] = 45.46, ["Neon"] = 3.91, ["Neon|Fly"] = 27.67, ["Neon|Ride"] = 20.76, ["Neon|Fly|Ride"] = 51, ["Mega"] = 27.57, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 51.96, ["Mega|Fly|Ride"] = 107.52}},
    ["rbxassetid://103710623311342"] = {name = "Ghost Chick", prices = {["default"] = 2.63, ["Ride"] = 26.84, ["Neon"] = 17.22, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 216.43, ["Mega"] = 127.95, ["Mega|Fly"] = 735, ["Mega|Ride"] = 132.57, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://4440866423"] = {name = "Cow", prices = {["default"] = 1312.5, ["Ride"] = 1181.25, ["Fly|Ride"] = 1233.75, ["Neon"] = 3843.63, ["Neon|Ride"] = 3527.56, ["Neon|Fly|Ride"] = 2782.5, ["Mega|Fly|Ride"] = 7350}},
    ["rbxassetid://15093139154"] = {name = "Slime", prices = {["default"] = 78.75, ["Ride"] = 115.8, ["Neon"] = 255.7, ["Neon|Ride"] = 288.93, ["Neon|Fly|Ride"] = 459.38, ["Mega"] = 3147.38, ["Mega|Fly|Ride"] = 1468.69}},
    ["rbxassetid://82170828935980"] = {name = "Dracula Fish", prices = {["default"] = 2.1, ["Fly"] = 63.5, ["Ride"] = 131.25, ["Fly|Ride"] = 154.88, ["Neon"] = 4.08, ["Neon|Fly"] = 95.23, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 315, ["Mega"] = 52.5, ["Mega|Fly"] = 196.88, ["Mega|Fly|Ride"] = 432.84}},
    ["rbxassetid://11109302289"] = {name = "Zombie Wolf", prices = {["default"] = 39.38, ["Ride"] = 87.94, ["Fly|Ride"] = 163.41, ["Neon"] = 170.63, ["Neon|Ride"] = 173.24, ["Neon|Fly|Ride"] = 281.35, ["Mega"] = 2030.74, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 1069.69}},
    ["rbxassetid://15369729071"] = {name = "Nutcracker Squirrel", prices = {["default"] = 3.94, ["Fly"] = 72.19, ["Ride"] = 43.3, ["Neon"] = 14.44, ["Neon|Ride"] = 61.31, ["Neon|Fly|Ride"] = 145.02, ["Mega"] = 116.82, ["Mega|Ride"] = 231.58, ["Mega|Fly|Ride"] = 216.43}},
    ["rbxassetid://9800792849"] = {name = "Goat", prices = {["default"] = 345.05, ["Fly"] = 922.02, ["Ride"] = 341.25, ["Fly|Ride"] = 384.07, ["Neon|Ride"] = 1294.17, ["Neon|Fly|Ride"] = 1246.88, ["Mega|Fly|Ride"] = 4733}},
    ["rbxassetid://12509687499"] = {name = "Banded Palm Civet", prices = {["default"] = 2.1, ["Ride"] = 52.5, ["Fly|Ride"] = 184.42, ["Neon"] = 10.5, ["Neon|Ride"] = 95.23, ["Neon|Fly|Ride"] = 145.02, ["Mega"] = 94.16, ["Mega|Fly"] = 288.93, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 432.84}},
    ["rbxassetid://10381386150"] = {name = "Rhino Beetle", prices = {["default"] = 2.1, ["Ride"] = 31.5, ["Neon"] = 17.05}},
    ["rbxassetid://130734656883878"] = {name = "Merry Mistletroll", prices = {["default"] = 17.05, ["Ride"] = 51.44, ["Neon"] = 44.6, ["Neon|Ride"] = 145.02, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 574.23, ["Mega|Ride"] = 302.99, ["Mega|Fly|Ride"] = 397.14}},
    ["rbxassetid://15923337068"] = {name = "Oryx", prices = {["default"] = 2.3, ["Ride"] = 42.09, ["Fly|Ride"] = 101.73, ["Neon"] = 38.07, ["Mega"] = 175.31, ["Mega|Ride"] = 216.43}},
    ["rbxassetid://6245080365"] = {name = "Ox", prices = {["default"] = 2.1, ["Fly"] = 21.66, ["Ride"] = 15.26, ["Fly|Ride"] = 36.81, ["Neon"] = 2.63, ["Neon|Fly"] = 29.58, ["Neon|Ride"] = 19.5, ["Neon|Fly|Ride"] = 108.23, ["Mega"] = 32.82, ["Mega|Ride"] = 35.43, ["Mega|Fly|Ride"] = 111.47}},
    ["rbxassetid://13810870050"] = {name = "African Wild Dog", prices = {["default"] = 4725, ["Ride"] = 5446.88, ["Fly|Ride"] = 5250, ["Neon"] = 32462.14, ["Neon|Ride"] = 19477.28, ["Neon|Fly|Ride"] = 19475.12, ["Mega|Fly|Ride"] = 83680.9}},
    ["rbxassetid://12596400214"] = {name = "Goldfish", prices = {["default"] = 18.04, ["Ride"] = 145.02, ["Neon"] = 93.18, ["Mega"] = 483.67, ["Mega|Ride"] = 323.71, ["Mega|Fly|Ride"] = 296.83}},
    ["rbxassetid://4736656915"] = {name = "Australian Kelpie", prices = {["default"] = 2.1, ["Fly"] = 23.83, ["Ride"] = 17.41, ["Fly|Ride"] = 51.8, ["Neon"] = 11.82, ["Neon|Ride"] = 24.94, ["Neon|Fly|Ride"] = 64.32, ["Mega"] = 145.02, ["Mega|Ride"] = 138.32, ["Mega|Fly|Ride"] = 235.38}},
    ["rbxassetid://3743711305"] = {name = "Crocodile", prices = {["default"] = 590.63, ["Fly"] = 840, ["Ride"] = 615.56, ["Fly|Ride"] = 720.67, ["Neon"] = 1653.42, ["Neon|Ride"] = 1575, ["Neon|Fly|Ride"] = 1567.43, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 10820.72}},
    ["rbxassetid://74373220330198"] = {name = "Officer Gibbon", prices = {["default"] = 2.63, ["Neon"] = 16.21, ["Neon|Ride"] = 145.69, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 103.71, ["Mega|Ride"] = 171.47, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://18508184138"] = {name = "Peregrine Falcon", prices = {["default"] = 9.19, ["Ride"] = 145.02, ["Neon"] = 43.3, ["Neon|Ride"] = 288.93, ["Neon|Fly|Ride"] = 14428.36, ["Mega"] = 262.5, ["Mega|Ride"] = 360.93, ["Mega|Fly|Ride"] = 643.84}},
    ["rbxassetid://92389214029179"] = {name = "Kaijunior", prices = {["default"] = 2.1, ["Ride"] = 20.35, ["Fly|Ride"] = 62.26, ["Neon"] = 6.57, ["Neon|Ride"] = 30.43, ["Neon|Fly|Ride"] = 111.47, ["Mega"] = 39.37, ["Mega|Ride"] = 87.24, ["Mega|Fly|Ride"] = 147.18}},
    ["rbxassetid://3409443986"] = {name = "Flamingo", prices = {["default"] = 760.73, ["Ride"] = 708.75, ["Fly|Ride"] = 858.38, ["Neon|Ride"] = 3227.04, ["Neon|Fly|Ride"] = 2296.87, ["Mega|Fly|Ride"] = 8751.75}},
    ["rbxassetid://126933432685319"] = {name = "Cattuccino", prices = {["default"] = 5.25, ["Ride"] = 38.98, ["Fly|Ride"] = 577.85, ["Neon"] = 18.43, ["Neon|Ride"] = 85.5, ["Neon|Fly|Ride"] = 144.22, ["Mega"] = 101.73, ["Mega|Ride"] = 123.1, ["Mega|Fly|Ride"] = 282.85}},
    ["rbxassetid://11631390464"] = {name = "Ermine", prices = {["default"] = 3.47, ["Fly"] = 72.58, ["Ride"] = 39.38, ["Neon"] = 17.04, ["Neon|Ride"] = 43.29, ["Neon|Fly|Ride"] = 123.88, ["Mega"] = 150.76, ["Mega|Ride"] = 174.39, ["Mega|Fly|Ride"] = 269.07}},
    ["rbxassetid://4708551221"] = {name = "Emu", prices = {["default"] = 2.1, ["Ride"] = 17.53, ["Fly|Ride"] = 49.88, ["Neon"] = 56.27, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 83.93, ["Mega"] = 163.88, ["Mega|Ride"] = 145, ["Mega|Fly|Ride"] = 315.98}},
    ["rbxassetid://16088266364"] = {name = "Burning Bunny", prices = {["default"] = 25.13, ["Ride"] = 59.83, ["Fly|Ride"] = 432.84, ["Neon"] = 108.34, ["Neon|Fly"] = 361.43, ["Neon|Ride"] = 115.8, ["Mega|Fly|Ride"] = 714.18}},
    ["rbxassetid://80832101513100"] = {name = "2026 Birthday Butterfly", prices = {["default"] = 2.1, ["Fly|Ride"] = 128.57, ["Neon"] = 3.81, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 129.87, ["Neon|Fly|Ride"] = 323.56, ["Mega"] = 26.23, ["Mega|Ride"] = 87.94, ["Mega|Fly|Ride"] = 373.43}},
    ["rbxassetid://14639007389"] = {name = "Caterpillar", prices = {["default"] = 545.04, ["Ride"] = 640.81, ["Fly|Ride"] = 648.17, ["Neon"] = 2966.25, ["Neon|Ride"] = 2731.16, ["Neon|Fly|Ride"] = 2042.03, ["Mega|Fly|Ride"] = 7350}},
    ["rbxassetid://82920146813845"] = {name = "Little Lamb", prices = {["default"] = 2.1, ["Ride"] = 52.5, ["Neon"] = 7.86, ["Neon|Ride"] = 58.45, ["Neon|Fly|Ride"] = 262.49, ["Mega"] = 59.07, ["Mega|Ride"] = 142.85, ["Mega|Fly|Ride"] = 795.38}},
    ["rbxassetid://96424154406922"] = {name = "Crimson Cape", prices = {["default"] = 2.1, ["Ride"] = 19.95, ["Neon"] = 3.82, ["Neon|Ride"] = 141.75, ["Mega"] = 31.5, ["Mega|Ride"] = 88.75, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://109008428989602"] = {name = "Pangolin", prices = {["default"] = 2.1, ["Ride"] = 28.75, ["Neon"] = 2.63, ["Neon|Ride"] = 45.94, ["Mega"] = 36.74, ["Mega|Fly"] = 106.07, ["Mega|Ride"] = 60.61, ["Mega|Fly|Ride"] = 129.87}},
    ["rbxassetid://16722909218"] = {name = "Floral Eggy", prices = {["default"] = 4.34, ["Ride"] = 68.25, ["Fly|Ride"] = 108.23, ["Neon"] = 13.12, ["Neon|Ride"] = 43.3}},
    ["rbxassetid://76735046136809"] = {name = "Frostbite Cub", prices = {["default"] = 29.65, ["Fly"] = 154.45, ["Ride"] = 38.07, ["Fly|Ride"] = 137.44, ["Neon"] = 91.88, ["Neon|Fly"] = 432.84, ["Neon|Ride"] = 117.08, ["Neon|Fly|Ride"] = 307.79, ["Mega"] = 350.44, ["Mega|Ride"] = 392.44, ["Mega|Fly|Ride"] = 464.63}},
    ["rbxassetid://15684947715"] = {name = "Quokka", prices = {["default"] = 17.07, ["Ride"] = 76.39, ["Fly|Ride"] = 207.5, ["Neon"] = 87.94, ["Neon|Ride"] = 177.01, ["Neon|Fly|Ride"] = 288.93, ["Mega"] = 418.68, ["Mega|Ride"] = 545.35, ["Mega|Fly|Ride"] = 577.85}},
    ["rbxassetid://5721843001"] = {name = "Deinonychus", prices = {["default"] = 2.1, ["Fly"] = 29.23, ["Ride"] = 14.33, ["Fly|Ride"] = 42, ["Neon"] = 19.29, ["Neon|Fly"] = 138.32, ["Neon|Ride"] = 24.62, ["Neon|Fly|Ride"] = 81.38, ["Mega"] = 439.04, ["Mega|Ride"] = 275.94, ["Mega|Fly|Ride"] = 490.88}},
    ["rbxassetid://16999461770"] = {name = "Inmate Capuchin Monkey", prices = {["default"] = 11.82, ["Fly"] = 6562.5, ["Ride"] = 27.15, ["Neon"] = 204.57, ["Mega"] = 307.74, ["Mega|Ride"] = 720.67, ["Mega|Fly|Ride"] = 508.27}},
    ["rbxassetid://119664699815373"] = {name = "Frozen Penguin", prices = {["default"] = 2.1, ["Fly"] = 262.5, ["Ride"] = 20.76, ["Fly|Ride"] = 262.23, ["Neon"] = 9.19, ["Neon|Ride"] = 72.52, ["Mega"] = 49.88, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 211.02}},
    ["rbxassetid://5067924307"] = {name = "Business Monkey", prices = {["default"] = 34.64, ["Fly"] = 145.02, ["Ride"] = 52.5, ["Fly|Ride"] = 61.89, ["Neon"] = 101.73, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 288.93, ["Mega"] = 1050, ["Mega|Ride"] = 591.91, ["Mega|Fly|Ride"] = 511.88}},
    ["rbxassetid://126192643157832"] = {name = "Manta Ray", prices = {["default"] = 52.39, ["Fly|Ride"] = 188.29, ["Neon"] = 134.24, ["Neon|Ride"] = 160.16, ["Neon|Fly|Ride"] = 252, ["Mega"] = 417.86, ["Mega|Ride"] = 660.08, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://4440866911"] = {name = "Silly Duck", prices = {["default"] = 58.56, ["Fly"] = 102.82, ["Ride"] = 97.13, ["Fly|Ride"] = 261.64, ["Neon"] = 309.99, ["Neon|Ride"] = 488.5, ["Neon|Fly|Ride"] = 498.75, ["Mega|Fly|Ride"] = 1341.78}},
    ["rbxassetid://110544962124445"] = {name = "Cake Friend", prices = {["default"] = 72.8, ["Ride"] = 170.62, ["Neon"] = 216.43, ["Neon|Ride"] = 288.93, ["Neon|Fly|Ride"] = 505.35, ["Mega"] = 656.25, ["Mega|Ride"] = 755.3, ["Mega|Fly|Ride"] = 1036.88}},
    ["rbxassetid://16127157068"] = {name = "Rice Cake Rabbit", prices = {["default"] = 16.99, ["Ride"] = 93.66, ["Neon"] = 111.3, ["Neon|Ride"] = 131.25, ["Mega"] = 1050, ["Mega|Ride"] = 574.6, ["Mega|Fly|Ride"] = 690.38}},
    ["rbxassetid://7734900613"] = {name = "Halloween Evil Dachshund", prices = {["default"] = 6.57, ["Fly"] = 43.3, ["Ride"] = 25.7, ["Fly|Ride"] = 101.36, ["Neon"] = 57.62, ["Neon|Fly"] = 420, ["Neon|Ride"] = 98.44, ["Neon|Fly|Ride"] = 216.43, ["Mega"] = 488.03, ["Mega|Ride"] = 300.57, ["Mega|Fly|Ride"] = 748.17}},
    ["rbxassetid://9664282145"] = {name = "Robot", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 15.63, ["Fly|Ride"] = 39.38, ["Neon"] = 3.29, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 45.93, ["Mega"] = 41.13, ["Mega|Ride"] = 80.07, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://3261465791"] = {name = "Pink Egg", prices = {["default"] = 1535.79}},
    ["rbxassetid://126725051633301"] = {name = "Headless Horse", prices = {["default"] = 28.67, ["Ride"] = 92.22, ["Fly|Ride"] = 210, ["Neon"] = 119.44, ["Neon|Ride"] = 107.2, ["Neon|Fly|Ride"] = 307.74, ["Mega"] = 393.75, ["Mega|Ride"] = 423.1, ["Mega|Fly|Ride"] = 565.04}},
    ["rbxassetid://88554799028713"] = {name = "Sneak Weasel", prices = {["default"] = 2.1, ["Fly"] = 21.66, ["Ride"] = 56.44, ["Neon"] = 3.68, ["Neon|Ride"] = 42.37, ["Neon|Fly|Ride"] = 95.23, ["Mega"] = 31.5, ["Mega|Ride"] = 69.19, ["Mega|Fly|Ride"] = 202.36}},
    ["rbxassetid://14639008203"] = {name = "English Sheepdog", prices = {["default"] = 26.73, ["Ride"] = 70.59, ["Fly|Ride"] = 131.25, ["Neon"] = 138.32, ["Neon|Ride"] = 223.13, ["Neon|Fly|Ride"] = 544.69, ["Mega"] = 711.38, ["Mega|Ride"] = 603.75, ["Mega|Fly|Ride"] = 647.1}},
    ["rbxassetid://133131190079833"] = {name = "Oakee", prices = {["default"] = 2.1, ["Neon"] = 3.93, ["Mega"] = 16.25, ["Mega|Ride"] = 100.44}},
    ["rbxassetid://79856043024325"] = {name = "Chestnut Glyptodon", prices = {["default"] = 2.1, ["Neon"] = 3.94, ["Mega"] = 28.14, ["Mega|Ride"] = 129.87, ["Mega|Fly|Ride"] = 375.5}},
    ["rbxassetid://12720028898"] = {name = "Hare", prices = {["default"] = 154.58, ["Fly"] = 225.08, ["Ride"] = 288.93, ["Fly|Ride"] = 287.84, ["Neon"] = 574.6, ["Neon|Ride"] = 590.63, ["Neon|Fly|Ride"] = 646.45, ["Mega|Ride"] = 6338.81, ["Mega|Fly|Ride"] = 1837.5}},
    ["rbxassetid://16897788024"] = {name = "Capuchin Monkey", prices = {["default"] = 2.1, ["Fly"] = 61.74, ["Ride"] = 23.82, ["Fly|Ride"] = 152.14, ["Neon"] = 7.64, ["Neon|Ride"] = 24.82, ["Neon|Fly|Ride"] = 170.58, ["Mega"] = 53.82, ["Mega|Ride"] = 131.24, ["Mega|Fly|Ride"] = 207.77}},
    ["rbxassetid://121639546210522"] = {name = "Amber Butterfly", prices = {["default"] = 2.1, ["Ride"] = 29.23, ["Fly|Ride"] = 86.62, ["Neon"] = 3.87, ["Neon|Ride"] = 28.14, ["Neon|Fly|Ride"] = 107.14, ["Mega"] = 35.44, ["Mega|Fly"] = 72.52, ["Mega|Ride"] = 101.73, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://79005166120532"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 31.14, ["Neon"] = 3.93, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 30.87, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 30.19, ["Mega|Ride"] = 62.25, ["Mega|Fly|Ride"] = 272.62}},
    ["rbxassetid://138741319376538"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Ride"] = 32.78, ["Neon"] = 3.81, ["Neon|Ride"] = 145.02, ["Mega"] = 36.74, ["Mega|Ride"] = 307.74, ["Mega|Fly|Ride"] = 721.75}},
    ["rbxassetid://133558151150234"] = {name = "Black Widow", prices = {["default"] = 24.19, ["Ride"] = 89.82, ["Fly|Ride"] = 307.74, ["Neon"] = 281.65, ["Neon|Ride"] = 319.49, ["Neon|Fly|Ride"] = 695.63, ["Mega"] = 1383.03, ["Mega|Ride"] = 1024.74, ["Mega|Fly|Ride"] = 865.67}},
    ["rbxassetid://122945704087152"] = {name = "Chilling Spider", prices = {["default"] = 2.1, ["Ride"] = 42, ["Fly|Ride"] = 131.25, ["Neon"] = 16.25, ["Neon|Ride"] = 108.23, ["Neon|Fly|Ride"] = 451.5, ["Mega"] = 110.55, ["Mega|Ride"] = 129.87}},
    ["rbxassetid://1373237029"] = {name = "Big Head Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://2657668946"] = {name = "Cure All Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://1373237971"] = {name = "Grow Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4315743582"] = {name = "Honey Badger", prices = {["default"] = 479.37, ["Ride"] = 603.75, ["Neon"] = 3029.81, ["Neon|Ride"] = 1406.71, ["Neon|Fly|Ride"] = 1514.91, ["Mega|Fly|Ride"] = 3543.75}},
    ["rbxassetid://1373208271"] = {name = "Hyperspeed Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4047157976"] = {name = "Fly Potion", prices = {["default"] = 66.94}},
    ["rbxassetid://3342628435"] = {name = "Ride Potion", prices = {["default"] = 40.69}},
    ["rbxassetid://1509389697"] = {name = "Adopt Me Boy Scooter", prices = {["default"] = 19.09}},
    ["rbxassetid://1509384540"] = {name = "Adopt Me Girl Scooter", prices = {["default"] = 22.98}},
    ["rbxassetid://1256627798"] = {name = "Adopt Me Snowboard 1", prices = {["default"] = 49.83}},
    ["rbxassetid://1256627585"] = {name = "Adopt Me Snowboard 2", prices = {["default"] = 91.87}},
    ["rbxassetid://2782643682"] = {name = "Axel", prices = {["default"] = 10.48}},
    ["rbxassetid://3009779146"] = {name = "Banana Car", prices = {["default"] = 6.34}},
    ["rbxassetid://1306904296"] = {name = "Bathtub", prices = {["default"] = 210}},
    ["rbxassetid://1307341557"] = {name = "Bethink Skateboard", prices = {["default"] = 21}},
    ["rbxassetid://908269395"] = {name = "Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://1509319125"] = {name = "Black Scooter", prices = {["default"] = 39.38}},
    ["rbxassetid://1306898658"] = {name = "Black Skateboard", prices = {["default"] = 8.28}},
    ["rbxassetid://1256625297"] = {name = "Black Snowboard", prices = {["default"] = 7.64}},
    ["rbxassetid://1266478264"] = {name = "Blue Neon Snowboard", prices = {["default"] = 157.35}},
    ["rbxassetid://4800244517"] = {name = "Blue Rider", prices = {["default"] = 2.1}},
    ["rbxassetid://1509318734"] = {name = "Blue Scooter", prices = {["default"] = 5.24}},
    ["rbxassetid://1306898360"] = {name = "Blue Skateboard", prices = {["default"] = 8.86}},
    ["rbxassetid://1256625905"] = {name = "Blue Snowboard", prices = {["default"] = 8.34}},
    ["rbxassetid://7165481985"] = {name = "Bubble Car", prices = {["default"] = 5.25}},
    ["rbxassetid://12115176522"] = {name = "Toxic Barrel", prices = {["default"] = 12.11}},
    ["rbxassetid://2657667116"] = {name = "Bunny Carriage", prices = {["default"] = 721.87}},
    ["rbxassetid://6475610034"] = {name = "Butterfly Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264167"] = {name = "Camper Van", prices = {["default"] = 2.1}},
    ["rbxassetid://2758237053"] = {name = "Car", prices = {["default"] = 2.1}},
    ["rbxassetid://14465252948"] = {name = "Super Jetpack", prices = {["default"] = 656.25}},
    ["rbxassetid://4754697599"] = {name = "Choo Choo Train", prices = {["default"] = 10.5}},
    ["rbxassetid://2408035766"] = {name = "Cloud", prices = {["default"] = 1312.5}},
    ["rbxassetid://5057099424"] = {name = "Clown Car", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099515"] = {name = "Clown Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2860616529"] = {name = "Convertible", prices = {["default"] = 338.79}},
    ["rbxassetid://4470750671"] = {name = "Cookie Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8203695278"] = {name = "Snowmobile", prices = {["default"] = 9.85}},
    ["rbxassetid://8243269978"] = {name = "Zamboni", prices = {["default"] = 2.1}},
    ["rbxassetid://1509385561"] = {name = "Cupcake Scooter", prices = {["default"] = 11.82}},
    ["rbxassetid://4822522305"] = {name = "Daisy Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8517689681"] = {name = "Landsailer", prices = {["default"] = 2.1}},
    ["rbxassetid://8566306089"] = {name = "Trireme", prices = {["default"] = 2.1}},
    ["rbxassetid://6504033614"] = {name = "Dino Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://1512774745"] = {name = "Doge Scooter", prices = {["default"] = 288552.63}},
    ["rbxassetid://1307341942"] = {name = "Doge Skateboard", prices = {["default"] = 39.04}},
    ["rbxassetid://3486906742"] = {name = "Dogmobile", prices = {["default"] = 66.89}},
    ["rbxassetid://2880427418"] = {name = "Donut Cycle", prices = {["default"] = 23.6}},
    ["rbxassetid://3486907843"] = {name = "Donut Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2782643731"] = {name = "Douglas", prices = {["default"] = 11.54}},
    ["rbxassetid://1509391407"] = {name = "Duck Scooter", prices = {["default"] = 31.42}},
    ["rbxassetid://9291032374"] = {name = "Egg Delivery Machine", prices = {["default"] = 8.14}},
    ["rbxassetid://1509377123"] = {name = "Emoji Scooter", prices = {["default"] = 18.36}},
    ["rbxassetid://9973767611"] = {name = "Harvest Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://9973768669"] = {name = "Tractor", prices = {["default"] = 2.1}},
    ["rbxassetid://1307341332"] = {name = "Fidget Skateboard", prices = {["default"] = 10.48}},
    ["rbxassetid://1306904101"] = {name = "Fissy Skateboard", prices = {["default"] = 28.58}},
    ["rbxassetid://4823285384"] = {name = "Flower Wagon", prices = {["default"] = 5.25}},
    ["rbxassetid://7475653998"] = {name = "Fossil Paw Helicopter", prices = {["default"] = 2.1}},
    ["rbxassetid://9406027381"] = {name = "Starter Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://6475609765"] = {name = "Futuristic Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291832"] = {name = "Ghost Vehicle", prices = {["default"] = 984.38}},
    ["rbxassetid://10905638416"] = {name = "Ancient Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760422"] = {name = "Bat Face Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://10919870588"] = {name = "Dapper Friend Carrier", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760559"] = {name = "Dirt Bike Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10967588257"] = {name = "Hot Tub Muscle Car", prices = {["default"] = 77.44}},
    ["rbxassetid://10905207734"] = {name = "Soapy Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9037078630"] = {name = "Horse And Carriage", prices = {["default"] = 275.63}},
    ["rbxassetid://10913434990"] = {name = "Unstable Triangle Car", prices = {["default"] = 6.56}},
    ["rbxassetid://8979306571"] = {name = "Wizard Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1512770654"] = {name = "Glass Scooter", prices = {["default"] = 8.87}},
    ["rbxassetid://1306903971"] = {name = "Glass Skateboard", prices = {["default"] = 8.93}},
    ["rbxassetid://1256627375"] = {name = "Glass Snowboard", prices = {["default"] = 32.81}},
    ["rbxassetid://1064481531"] = {name = "GoKart", prices = {["default"] = 170.72}},
    ["rbxassetid://1509326491"] = {name = "Gold Scooter", prices = {["default"] = 7.88}},
    ["rbxassetid://1306902802"] = {name = "Gold Skateboard", prices = {["default"] = 9.21}},
    ["rbxassetid://1265129435"] = {name = "Gold Snowboard", prices = {["default"] = 404.72}},
    ["rbxassetid://12519249137"] = {name = "Bumper Car", prices = {["default"] = 2.63}},
    ["rbxassetid://12519249424"] = {name = "Circus Ball Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265134428"] = {name = "Green Neon Snowboard", prices = {["default"] = 11519.95}},
    ["rbxassetid://7839195952"] = {name = "Halloween Black Ponycycle", prices = {["default"] = 17.07}},
    ["rbxassetid://11119263404"] = {name = "Headless Horseman's Biplane", prices = {["default"] = 8.39}},
    ["rbxassetid://10920073281"] = {name = "Throwing Knife Target", prices = {["default"] = 2.1}},
    ["rbxassetid://10920073157"] = {name = "Shadow Rider", prices = {["default"] = 33.59}},
    ["rbxassetid://11125166616"] = {name = "Unicorn Zombie Ponycycle", prices = {["default"] = 8.54}},
    ["rbxassetid://2848331544"] = {name = "Heart Hoverboard", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670919"] = {name = "Horse Cycle", prices = {["default"] = 193.24}},
    ["rbxassetid://3163531592"] = {name = "Traveling House", prices = {["default"] = 19.09}},
    ["rbxassetid://4382798606"] = {name = "Hoverboard", prices = {["default"] = 5.6}},
    ["rbxassetid://6475613264"] = {name = "Hovercar", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807001"] = {name = "Human Bubble", prices = {["default"] = 2.1}},
    ["rbxassetid://4588192578"] = {name = "Ice Cream Truck", prices = {["default"] = 16.54}},
    ["rbxassetid://4470749585"] = {name = "Ice Queen Sleigh", prices = {["default"] = 2.1}},
    ["rbxassetid://1509333762"] = {name = "Ice Scooter", prices = {["default"] = 8.93}},
    ["rbxassetid://1265129203"] = {name = "Ice Snowboard", prices = {["default"] = 346.27}},
    ["rbxassetid://6504033516"] = {name = "Imagination Box", prices = {["default"] = 2.1}},
    ["rbxassetid://10619155042"] = {name = "Street Racer", prices = {["default"] = 15.49}},
    ["rbxassetid://2749267159"] = {name = "Limo", prices = {["default"] = 2.1}},
    ["rbxassetid://8665606953"] = {name = "Dragon Train", prices = {["default"] = 87.94}},
    ["rbxassetid://11758583286"] = {name = "Crescent Moon Car", prices = {["default"] = 145.02}},
    ["rbxassetid://6276452323"] = {name = "Lunar Muscle Car", prices = {["default"] = 8.67}},
    ["rbxassetid://7165482478"] = {name = "Magical Girl Car", prices = {["default"] = 10.5}},
    ["rbxassetid://7368045552"] = {name = "Magical Princess Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1306902978"] = {name = "Melon Skateboard", prices = {["default"] = 19.67}},
    ["rbxassetid://3009779540"] = {name = "Monocycle", prices = {["default"] = 30.19}},
    ["rbxassetid://1512742703"] = {name = "Mono-Moped", prices = {["default"] = 39.34}},
    ["rbxassetid://2758236960"] = {name = "Moped", prices = {["default"] = 99.57}},
    ["rbxassetid://2758237011"] = {name = "Motorcycle", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264226"] = {name = "Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://1306911569"] = {name = "Neon Black Skateboard", prices = {["default"] = 904.05}},
    ["rbxassetid://1509338320"] = {name = "Neon Blue Scooter", prices = {["default"] = 37.89}},
    ["rbxassetid://1306907175"] = {name = "Neon Blue Skateboard", prices = {["default"] = 45.02}},
    ["rbxassetid://1509342200"] = {name = "Neon Green Scooter", prices = {["default"] = 31.14}},
    ["rbxassetid://1306907671"] = {name = "Neon Green Skateboard", prices = {["default"] = 33.43}},
    ["rbxassetid://1509338451"] = {name = "Neon Orange Scooter", prices = {["default"] = 22.29}},
    ["rbxassetid://1306907450"] = {name = "Neon Orange Skateboard", prices = {["default"] = 23.28}},
    ["rbxassetid://1509339156"] = {name = "Neon Pink Scooter", prices = {["default"] = 113.07}},
    ["rbxassetid://1306911771"] = {name = "Neon Pink Skateboard", prices = {["default"] = 196.18}},
    ["rbxassetid://1509341495"] = {name = "Neon Red Scooter", prices = {["default"] = 33.44}},
    ["rbxassetid://1306907886"] = {name = "Neon Red Skateboard", prices = {["default"] = 32.21}},
    ["rbxassetid://1256625563"] = {name = "Orange Neon Snowboard", prices = {["default"] = 34.97}},
    ["rbxassetid://1509340494"] = {name = "Neon White Scooter", prices = {["default"] = 43.32}},
    ["rbxassetid://1309919907"] = {name = "Neon White Skateboard", prices = {["default"] = 46.57}},
    ["rbxassetid://2860616613"] = {name = "Offroader", prices = {["default"] = 2.1}},
    ["rbxassetid://1265130049"] = {name = "Pink Neon Snowboard", prices = {["default"] = 5197.5}},
    ["rbxassetid://1509329807"] = {name = "Pink Scooter", prices = {["default"] = 7.86}},
    ["rbxassetid://1306898507"] = {name = "Pink Skateboard", prices = {["default"] = 8.59}},
    ["rbxassetid://4361545125"] = {name = "Pizza Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://7368040075"] = {name = "Plant Powered Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9837424665"] = {name = "Rainbow Trail Magic Carpet", prices = {["default"] = 3.93}},
    ["rbxassetid://2854601262"] = {name = "Prince Carriage", prices = {["default"] = 13}},
    ["rbxassetid://2854601314"] = {name = "Princess Carriage", prices = {["default"] = 28.86}},
    ["rbxassetid://4115248893"] = {name = "Pumpkin Carriage", prices = {["default"] = 38.21}},
    ["rbxassetid://7475654312"] = {name = "Racing Monoplane", prices = {["default"] = 2.1}},
    ["rbxassetid://10967874847"] = {name = "Galleon", prices = {["default"] = 9.18}},
    ["rbxassetid://10967808228"] = {name = "Old Sail Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992442"] = {name = "RGB Monster Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992324"] = {name = "RGB UFO", prices = {["default"] = 2.1}},
    ["rbxassetid://5882026006"] = {name = "Ribcage Carriage", prices = {["default"] = 15.54}},
    ["rbxassetid://1265128894"] = {name = "Roblox Snowboard", prices = {["default"] = 705.1}},
    ["rbxassetid://4797807111"] = {name = "Rocket Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://7368052482"] = {name = "Rocket Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://1257419042"] = {name = "Rocket Sled", prices = {["default"] = 1134.03}},
    ["rbxassetid://4564588042"] = {name = "Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601162"] = {name = "Royal Carriage", prices = {["default"] = 108.34}},
    ["rbxassetid://13741294258"] = {name = "Giant Cheetah Mount", prices = {["default"] = 446.25}},
    ["rbxassetid://4470749525"] = {name = "Santa's Sleigh", prices = {["default"] = 6.36}},
    ["rbxassetid://4470749209"] = {name = "Sled", prices = {["default"] = 2.1}},
    ["rbxassetid://9342853829"] = {name = "Snow Plow", prices = {["default"] = 2.1}},
    ["rbxassetid://9343367876"] = {name = "Tundra Exploration Machine", prices = {["default"] = 2.1}},
    ["rbxassetid://7165482648"] = {name = "Speedboat", prices = {["default"] = 2.1}},
    ["rbxassetid://12719600101"] = {name = "Daisymobile", prices = {["default"] = 32.05}},
    ["rbxassetid://12792507038"] = {name = "Flower Truck", prices = {["default"] = 78.75}},
    ["rbxassetid://12996592162"] = {name = "Lavender Teapot Carriage", prices = {["default"] = 46.68}},
    ["rbxassetid://12996592079"] = {name = "Rose Petal Carriage", prices = {["default"] = 91.66}},
    ["rbxassetid://12996592010"] = {name = "Royal Crown Carriage", prices = {["default"] = 14.42}},
    ["rbxassetid://6504033423"] = {name = "Squirrel Car", prices = {["default"] = 2.1}},
    ["rbxassetid://6798176757"] = {name = "Standard Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://6797010981"] = {name = "Standard Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10224002323"] = {name = "Emperor's Chariot", prices = {["default"] = 9.87}},
    ["rbxassetid://10202931873"] = {name = "Orchid Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://10202932215"] = {name = "Hovercraft", prices = {["default"] = 2.1}},
    ["rbxassetid://10224209770"] = {name = "Planetary Core Car", prices = {["default"] = 2.1}},
    ["rbxassetid://10203332627"] = {name = "Medieval Wagon", prices = {["default"] = 2.1}},
    ["rbxassetid://13607580379"] = {name = "Beach Buggy", prices = {["default"] = 3.34}},
    ["rbxassetid://13683679951"] = {name = "Crabby Cruiser", prices = {["default"] = 29.23}},
    ["rbxassetid://3579315827"] = {name = "Surfboard", prices = {["default"] = 2.1}},
    ["rbxassetid://3186425945"] = {name = "SUV", prices = {["default"] = 3.94}},
    ["rbxassetid://1614139188"] = {name = "Multi-Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8727492188"] = {name = "Black Cab", prices = {["default"] = 3.59}},
    ["rbxassetid://8727477150"] = {name = "Yellow Taxi Cab", prices = {["default"] = 5.25}},
    ["rbxassetid://2783002443"] = {name = "Tiffany", prices = {["default"] = 26.67}},
    ["rbxassetid://3206264796"] = {name = "Tiny Convertible", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671636"] = {name = "Unicorn Cycle", prices = {["default"] = 262.5}},
    ["rbxassetid://3142180107"] = {name = "Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231299"] = {name = "Bicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506670"] = {name = "Family Car", prices = {["default"] = 2.1}},
    ["rbxassetid://8925104785"] = {name = "Gyrocopter", prices = {["default"] = 44.6}},
    ["rbxassetid://8859231666"] = {name = "Classic Helicopter", prices = {["default"] = 2.1}},
    ["rbxassetid://8860682054"] = {name = "Classic Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231811"] = {name = "Motorbike", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506795"] = {name = "Off-Road Car", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506884"] = {name = "Open Top Speeder", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231943"] = {name = "Classic Airplane", prices = {["default"] = 2.1}},
    ["rbxassetid://9108507006"] = {name = "Sports Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8859232022"] = {name = "Tandem Bicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265135075"] = {name = "White Neon Snowboard", prices = {["default"] = 2625}},
    ["rbxassetid://1509328859"] = {name = "White Scooter", prices = {["default"] = 12.5}},
    ["rbxassetid://1306898856"] = {name = "White Skateboard", prices = {["default"] = 8.4}},
    ["rbxassetid://1256624956"] = {name = "White Snowboard", prices = {["default"] = 7.86}},
    ["rbxassetid://7165482807"] = {name = "Wing Trunk Car", prices = {["default"] = 21}},
    ["rbxassetid://8080952782"] = {name = "Festive Deliveries Present Truck", prices = {["default"] = 8.17}},
    ["rbxassetid://8190703270"] = {name = "Festive Deliveries Sleigh", prices = {["default"] = 5.25}},
    ["rbxassetid://7975097837"] = {name = "Festive Ice Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://8190703329"] = {name = "Toy Rescue Helicopter", prices = {["default"] = 7.87}},
    ["rbxassetid://11697121962"] = {name = "Candy Snowmobile", prices = {["default"] = 6.08}},
    ["rbxassetid://11574949668"] = {name = "Giant Snowball", prices = {["default"] = 30.55}},
    ["rbxassetid://11764928443"] = {name = "Gingerbread Sleigh", prices = {["default"] = 27.55}},
    ["rbxassetid://11706055135"] = {name = "Husky Sled", prices = {["default"] = 21.63}},
    ["rbxassetid://11466900358"] = {name = "Icebreaker Ship", prices = {["default"] = 2.1}},
    ["rbxassetid://11768005537"] = {name = "Ice Plane", prices = {["default"] = 9.06}},
    ["rbxassetid://11706157454"] = {name = "Snowblower Toboggan", prices = {["default"] = 2.1}},
    ["rbxassetid://11582939967"] = {name = "Strawberry Shortcake Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://11582928541"] = {name = "Strawberry Shortcake Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807321"] = {name = "Witch's Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1509321524"] = {name = "Wood Scooter", prices = {["default"] = 8.67}},
    ["rbxassetid://1306899055"] = {name = "Wood Skateboard", prices = {["default"] = 8.54}},
    ["rbxassetid://4361544852"] = {name = "Airplane Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4797806115"] = {name = "Angelic Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671618"] = {name = "Anna Rattle", prices = {["default"] = 30.19}},
    ["rbxassetid://4712355837"] = {name = "Astro Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4115251996"] = {name = "Axe Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://2657667102"] = {name = "Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779116"] = {name = "Balloons", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779170"] = {name = "Banana Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779233"] = {name = "Banana Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248143"] = {name = "Banjo", prices = {["default"] = 4.23}},
    ["rbxassetid://4470749845"] = {name = "Bauble Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468615"] = {name = "Briefcase Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907018"] = {name = "Bubblegum Machine Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046064"] = {name = "Bunny Plush", prices = {["default"] = 3.87}},
    ["rbxassetid://4470749083"] = {name = "Candle", prices = {["default"] = 2.1}},
    ["rbxassetid://6710107927"] = {name = "Candy Cannon", prices = {["default"] = 6693.75}},
    ["rbxassetid://3082046250"] = {name = "Carrot Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://2408035756"] = {name = "Cat Plush", prices = {["default"] = 14.05}},
    ["rbxassetid://3009779289"] = {name = "Caticorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3082047003"] = {name = "Chick Plush", prices = {["default"] = 10.17}},
    ["rbxassetid://3082046215"] = {name = "Chocolate Bunny Balloon", prices = {["default"] = 112.54}},
    ["rbxassetid://1257271764"] = {name = "Christmas Cat Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://1257273388"] = {name = "Christmas Doge Rattle", prices = {["default"] = 12.47}},
    ["rbxassetid://4470749153"] = {name = "Cookie Dough Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://10979219546"] = {name = "Cotton Candy Stand", prices = {["default"] = 7.87}},
    ["rbxassetid://4115248463"] = {name = "Creepy Balloon", prices = {["default"] = 145.16}},
    ["rbxassetid://2408035767"] = {name = "Croc Plush", prices = {["default"] = 5.02}},
    ["rbxassetid://4115248599"] = {name = "Crossbow Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468734"] = {name = "Cymbal Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://4822522594"] = {name = "Dandelion Propeller", prices = {["default"] = 4.9}},
    ["rbxassetid://4797806584"] = {name = "Didgeridoo", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779323"] = {name = "Donut Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3454109877"] = {name = "Donut Throw Toy", prices = {["default"] = 60.63}},
    ["rbxassetid://3486907555"] = {name = "Dragon Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779349"] = {name = "Duck Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046102"] = {name = "Easter Bunny Plush", prices = {["default"] = 20.98}},
    ["rbxassetid://1555803323"] = {name = "Egg Rattle", prices = {["default"] = 3.94}},
    ["rbxassetid://2408051109"] = {name = "Elephant Plush", prices = {["default"] = 3.68}},
    ["rbxassetid://4470750254"] = {name = "Elf Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://2657668953"] = {name = "Elf Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://5882028408"] = {name = "Eyeball Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035763"] = {name = "Fancy Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052395"] = {name = "Fancy Umbrella", prices = {["default"] = 2.63}},
    ["rbxassetid://3009779377"] = {name = "Flower Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291815"] = {name = "Flying Broomstick", prices = {["default"] = 3941.33}},
    ["rbxassetid://3454109803"] = {name = "Football Throw Toy", prices = {["default"] = 43.3}},
    ["rbxassetid://7368042855"] = {name = "Galaxy Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749638"] = {name = "Gift Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://1310513344"] = {name = "Glider", prices = {["default"] = 62.77}},
    ["rbxassetid://6936627177"] = {name = "Golden Maned Unicorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3142180004"] = {name = "Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907282"] = {name = "Griffin Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://1419098937"] = {name = "Heart Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://1419099271"] = {name = "Heart Plushie", prices = {["default"] = 3.87}},
    ["rbxassetid://2848331436"] = {name = "Heart Rattle", prices = {["default"] = 147.27}},
    ["rbxassetid://2657670910"] = {name = "Horse Plush", prices = {["default"] = 17.07}},
    ["rbxassetid://3818347838"] = {name = "Hotdog Stand", prices = {["default"] = 3.03}},
    ["rbxassetid://4470749277"] = {name = "Ice Club Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779419"] = {name = "Ice Cream Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4361546643"] = {name = "Ice Cream Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749342"] = {name = "Ice Pick Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052390"] = {name = "Inflatable Sword", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051119"] = {name = "Jackhammer", prices = {["default"] = 10.5}},
    ["rbxassetid://3486908136"] = {name = "Kangaroo Pogo", prices = {["default"] = 4.44}},
    ["rbxassetid://4822522509"] = {name = "Lavender Bundle", prices = {["default"] = 3.94}},
    ["rbxassetid://3523677453"] = {name = "Lemonade Stand", prices = {["default"] = 2.1}},
    ["rbxassetid://6475613071"] = {name = "Lime Slice Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051107"] = {name = "Llama Plush", prices = {["default"] = 13.13}},
    ["rbxassetid://4661940658"] = {name = "Magic House Door", prices = {["default"] = 19.69}},
    ["rbxassetid://3009779472"] = {name = "Marsh Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779496"] = {name = "Marsh Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099190"] = {name = "Monkey Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099046"] = {name = "Monkey Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670913"] = {name = "Noob Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779607"] = {name = "Octopus Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749788"] = {name = "Ornament Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670921"] = {name = "Phoenix Plush", prices = {["default"] = 10.48}},
    ["rbxassetid://7368034465"] = {name = "Pink Cat Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544972"] = {name = "Plunger Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051114"] = {name = "Puppy Plush", prices = {["default"] = 5.23}},
    ["rbxassetid://3082046011"] = {name = "Rabbit Rattle", prices = {["default"] = 3.29}},
    ["rbxassetid://2408055079"] = {name = "Rainbow Wand", prices = {["default"] = 5.54}},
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
    ["rbxassetid://2408052387"] = {name = "Squid Plush", prices = {["default"] = 2.5}},
    ["rbxassetid://5061468930"] = {name = "Staff Ingredient", prices = {["default"] = 11.46}},
    ["rbxassetid://6768659222"] = {name = "Standard Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055085"] = {name = "Starpower Wand", prices = {["default"] = 7.88}},
    ["rbxassetid://3009779638"] = {name = "Telescope Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4710374217"] = {name = "Tennis Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4464390422"] = {name = "Turkey Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://3570154347"] = {name = "Unicorn Plush", prices = {["default"] = 187.03}},
    ["rbxassetid://2408055086"] = {name = "Wooden Pogo", prices = {["default"] = 5.25}},
    ["rbxassetid://4155284126"] = {name = "Zombie Buffalo Plush", prices = {["default"] = 17.07}},
    ["rbxassetid://4880426741"] = {name = "Adventurer's Hood", prices = {["default"] = 3.52}},
    ["rbxassetid://4880426585"] = {name = "Adventurer's Sword", prices = {["default"] = 5.23}},
    ["rbxassetid://5726048254"] = {name = "Amber Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973461"] = {name = "Angel Wings", prices = {["default"] = 1157.61}},
    ["rbxassetid://6380734633"] = {name = "Antenna", prices = {["default"] = 2.1}},
    ["rbxassetid://4849972567"] = {name = "Aviators", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973554"] = {name = "Bat Wings", prices = {["default"] = 16.92}},
    ["rbxassetid://6380843886"] = {name = "Bee Hive", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973352"] = {name = "Beret", prices = {["default"] = 2.1}},
    ["rbxassetid://5881347869"] = {name = "Bewitched Hat", prices = {["default"] = 3.34}},
    ["rbxassetid://5415514537"] = {name = "Black 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415514707"] = {name = "Black Boots", prices = {["default"] = 27.57}},
    ["rbxassetid://5415514845"] = {name = "Black Cozy Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515017"] = {name = "Black Designer Backpack", prices = {["default"] = 12.69}},
    ["rbxassetid://4849975075"] = {name = "Black Fedora", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515284"] = {name = "Black Hightops", prices = {["default"] = 11.21}},
    ["rbxassetid://5415515507"] = {name = "Black Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426690"] = {name = "Black Scarf", prices = {["default"] = 170.98}},
    ["rbxassetid://5415515653"] = {name = "Black Sneakers", prices = {["default"] = 21.66}},
    ["rbxassetid://5444594385"] = {name = "Blue Butterfly Wings", prices = {["default"] = 19.5}},
    ["rbxassetid://4849980085"] = {name = "Blue Cat Ear Headphones", prices = {["default"] = 17.07}},
    ["rbxassetid://5415515800"] = {name = "Blue Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048365"] = {name = "Bone Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426624"] = {name = "Briefcase", prices = {["default"] = 2.1}},
    ["rbxassetid://6706595341"] = {name = "Bunny Ear Tiara", prices = {["default"] = 3.15}},
    ["rbxassetid://4849975457"] = {name = "Buttoned Ushanka", prices = {["default"] = 2.28}},
    ["rbxassetid://4849978837"] = {name = "Buzz Off! Skateboard", prices = {["default"] = 4.99}},
    ["rbxassetid://5415516304"] = {name = "Cassette", prices = {["default"] = 6.92}},
    ["rbxassetid://4849975557"] = {name = "Chef Hat", prices = {["default"] = 22.98}},
    ["rbxassetid://6380734302"] = {name = "Cherry Earrings", prices = {["default"] = 131.25}},
    ["rbxassetid://6706591422"] = {name = "Chick Backpack", prices = {["default"] = 2.63}},
    ["rbxassetid://6706592723"] = {name = "Chick Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975633"] = {name = "Chicken Hat", prices = {["default"] = 17.07}},
    ["rbxassetid://4849972658"] = {name = "Clout Goggles", prices = {["default"] = 6.56}},
    ["rbxassetid://4849975702"] = {name = "Conductor Hat", prices = {["default"] = 5.24}},
    ["rbxassetid://4936545219"] = {name = "Cutlass", prices = {["default"] = 3.87}},
    ["rbxassetid://4849972740"] = {name = "Cyborg Shades", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037745"] = {name = "Daisy Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7601648534"] = {name = "Eco Blue Reusable Bottle Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542826699"] = {name = "Eco Blue Solar Panel Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810947"] = {name = "Eco Brown Branch Headphones", prices = {["default"] = 9.23}},
    ["rbxassetid://7542815049"] = {name = "Eco Brown Hiking Backpack", prices = {["default"] = 69.51}},
    ["rbxassetid://7542816175"] = {name = "Eco Green Leaf Afro", prices = {["default"] = 2.1}},
    ["rbxassetid://7542816369"] = {name = "Eco Green Leaf Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810810"] = {name = "Eco Orange Leaf Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542820583"] = {name = "Eco Orange Maple Cape", prices = {["default"] = 5.87}},
    ["rbxassetid://7542810709"] = {name = "Eco Orange Maple Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542817978"] = {name = "Eco Orange Maple Leaf Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://7542823324"] = {name = "Eco Orange Pumpkin Eyepatch", prices = {["default"] = 4.08}},
    ["rbxassetid://7542824283"] = {name = "Eco Orange Pumpkin Pie Wings", prices = {["default"] = 61.69}},
    ["rbxassetid://7542813412"] = {name = "Eco Red Cranberry Branch Wings", prices = {["default"] = 17.05}},
    ["rbxassetid://7542821672"] = {name = "Eco Red Mushroom Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://6706593596"] = {name = "Egg Barrette", prices = {["default"] = 2.1}},
    ["rbxassetid://6706594347"] = {name = "Egg Glasses", prices = {["default"] = 6.83}},
    ["rbxassetid://4850383048"] = {name = "Elf Hat", prices = {["default"] = 17.05}},
    ["rbxassetid://4849976006"] = {name = "Explorer Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495463"] = {name = "Eyepatch", prices = {["default"] = 9.51}},
    ["rbxassetid://6060998776"] = {name = "Festive Tree Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278462"] = {name = "Firey Aura", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979365"] = {name = "First Aid Bag", prices = {["default"] = 2.1}},
    ["rbxassetid://6437127230"] = {name = "Flower Collar", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734218"] = {name = "Flower Crown", prices = {["default"] = 2.61}},
    ["rbxassetid://5415517076"] = {name = "Flowery Hair Bow", prices = {["default"] = 5.25}},
    ["rbxassetid://5726048455"] = {name = "Forgotten Flower", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734014"] = {name = "Froggy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://6060998635"] = {name = "Fur Boots", prices = {["default"] = 13.13}},
    ["rbxassetid://5415517473"] = {name = "Gold Chain", prices = {["default"] = 84.41}},
    ["rbxassetid://5415517604"] = {name = "Gold Circle Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://5415517745"] = {name = "Gold Tiara", prices = {["default"] = 2.63}},
    ["rbxassetid://4849979471"] = {name = "Golden Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730894"] = {name = "Goth Shoes", prices = {["default"] = 101.72}},
    ["rbxassetid://4849976420"] = {name = "Green Lotus", prices = {["default"] = 8.59}},
    ["rbxassetid://7368039312"] = {name = "Growing Flower Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4489907389"] = {name = "Halo", prices = {["default"] = 1629.21}},
    ["rbxassetid://5444594659"] = {name = "Handheld", prices = {["default"] = 4.62}},
    ["rbxassetid://4849976512"] = {name = "Head Chef", prices = {["default"] = 259.71}},
    ["rbxassetid://6404037642"] = {name = "Headband", prices = {["default"] = 2.63}},
    ["rbxassetid://4849979572"] = {name = "Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521592"] = {name = "Hoop Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991420"] = {name = "Ice Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991330"] = {name = "Ice Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991245"] = {name = "Ice Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973617"] = {name = "Jade Moth Wings", prices = {["default"] = 27.56}},
    ["rbxassetid://4849979214"] = {name = "Jeff's Nametag", prices = {["default"] = 76.13}},
    ["rbxassetid://5415517859"] = {name = "Jetpack", prices = {["default"] = 13.8}},
    ["rbxassetid://5067924626"] = {name = "Kitsune Mask", prices = {["default"] = 3.33}},
    ["rbxassetid://4849973992"] = {name = "Lavender Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730364"] = {name = "Leaf Wings", prices = {["default"] = 3.92}},
    ["rbxassetid://6380730271"] = {name = "Leprechaun Hat", prices = {["default"] = 4.34}},
    ["rbxassetid://4853278902"] = {name = "Luggage", prices = {["default"] = 2.1}},
    ["rbxassetid://5067924890"] = {name = "Monkey King Crown", prices = {["default"] = 58.45}},
    ["rbxassetid://4849977086"] = {name = "Monocle", prices = {["default"] = 6.57}},
    ["rbxassetid://4849979887"] = {name = "Moon Tome", prices = {["default"] = 3.84}},
    ["rbxassetid://4849976759"] = {name = "Morion", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048545"] = {name = "Nautilus Shell Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976912"] = {name = "Ninja Headband", prices = {["default"] = 2.6}},
    ["rbxassetid://6404037449"] = {name = "Orange Backpack", prices = {["default"] = 3.42}},
    ["rbxassetid://6380727237"] = {name = "Orange Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977244"] = {name = "Party Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://5415523249"] = {name = "Pearl Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727177"] = {name = "Picnic Basket", prices = {["default"] = 3.93}},
    ["rbxassetid://5415518324"] = {name = "Pink 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518474"] = {name = "Pink Boots", prices = {["default"] = 43.51}},
    ["rbxassetid://5444594884"] = {name = "Pink Butterfly Wings", prices = {["default"] = 4.31}},
    ["rbxassetid://4849979637"] = {name = "Pink Cat Ear Headphones", prices = {["default"] = 85.32}},
    ["rbxassetid://5415518613"] = {name = "Pink Designer Backpack", prices = {["default"] = 11.49}},
    ["rbxassetid://4849972826"] = {name = "Pink Heart Glasses", prices = {["default"] = 114.71}},
    ["rbxassetid://5457768184"] = {name = "Pink Hightops", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518811"] = {name = "Pink Instant Camera", prices = {["default"] = 9.19}},
    ["rbxassetid://4849977427"] = {name = "Pink Lotus", prices = {["default"] = 2.1}},
    ["rbxassetid://5415520296"] = {name = "Pink Sneakers", prices = {["default"] = 2.63}},
    ["rbxassetid://4849977514"] = {name = "Pirate Hat", prices = {["default"] = 3.78}},
    ["rbxassetid://4849977607"] = {name = "Propeller Hat", prices = {["default"] = 111.57}},
    ["rbxassetid://4849972928"] = {name = "Purple Heart Glasses", prices = {["default"] = 3.94}},
    ["rbxassetid://6380727007"] = {name = "Purple Masquerade Mask", prices = {["default"] = 2.63}},
    ["rbxassetid://4849977695"] = {name = "Purple Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037362"] = {name = "Rain Boots", prices = {["default"] = 68.19}},
    ["rbxassetid://5415520831"] = {name = "Rain Hat", prices = {["default"] = 3.93}},
    ["rbxassetid://7498079214"] = {name = "RB Battles Trophy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977830"] = {name = "Red Beanie", prices = {["default"] = 2.1}},
    ["rbxassetid://5415520972"] = {name = "Red Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521183"] = {name = "Red Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973276"] = {name = "Reindeer Antlers", prices = {["default"] = 2.63}},
    ["rbxassetid://4933495361"] = {name = "Respectful Mustache", prices = {["default"] = 76.33}},
    ["rbxassetid://8151013513"] = {name = "RGB Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978102"] = {name = "Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495425"] = {name = "Ruff", prices = {["default"] = 32.8}},
    ["rbxassetid://4849978200"] = {name = "Sailor Cap", prices = {["default"] = 129.87}},
    ["rbxassetid://4850382817"] = {name = "Santa Hat", prices = {["default"] = 98.48}},
    ["rbxassetid://5881348094"] = {name = "Scythe", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278537"] = {name = "Shadow Aura", prices = {["default"] = 37.89}},
    ["rbxassetid://4849980009"] = {name = "Shadow Shuriken", prices = {["default"] = 3.93}},
    ["rbxassetid://4849973681"] = {name = "Shadow Wings", prices = {["default"] = 110.25}},
    ["rbxassetid://4849972466"] = {name = "Shark Fin", prices = {["default"] = 3.4}},
    ["rbxassetid://4849973100"] = {name = "Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521379"] = {name = "Silver Chain", prices = {["default"] = 2.1}},
    ["rbxassetid://4849974099"] = {name = "Skeleton Shell", prices = {["default"] = 2.63}},
    ["rbxassetid://4849974434"] = {name = "Spike Collar", prices = {["default"] = 39.37}},
    ["rbxassetid://6380723429"] = {name = "Strawberry Hat", prices = {["default"] = 74.73}},
    ["rbxassetid://4849975162"] = {name = "Sun Tome", prices = {["default"] = 5.18}},
    ["rbxassetid://4849976090"] = {name = "Sushi Skateboard", prices = {["default"] = 62.99}},
    ["rbxassetid://4849976985"] = {name = "Turtle Shell", prices = {["default"] = 5.25}},
    ["rbxassetid://5415522308"] = {name = "White Designer Backpack", prices = {["default"] = 10.5}},
    ["rbxassetid://5415522533"] = {name = "White Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977314"] = {name = "Witch Hat", prices = {["default"] = 3.28}},
    ["rbxassetid://4849978608"] = {name = "Wizard Hat", prices = {["default"] = 2.63}},
    ["rbxassetid://5415522859"] = {name = "Yellow Designer Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://5415522973"] = {name = "Yellow Instant Camera", prices = {["default"] = 15.73}},
    ["rbxassetid://5415523115"] = {name = "Yellow Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277758"] = {name = "Airplane Stroller", prices = {["default"] = 151.39}},
    ["rbxassetid://2657667120"] = {name = "Baby Basket Stroller", prices = {["default"] = 36.8}},
    ["rbxassetid://2761277454"] = {name = "Balloon Stroller", prices = {["default"] = 4.96}},
    ["rbxassetid://3009779202"] = {name = "Banana Stroller", prices = {["default"] = 6.48}},
    ["rbxassetid://3082046286"] = {name = "Bunny Stroller", prices = {["default"] = 29.23}},
    ["rbxassetid://3009779260"] = {name = "Cannon Stroller", prices = {["default"] = 6.3}},
    ["rbxassetid://3269748269"] = {name = "Car Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6475616233"] = {name = "Catapult Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248341"] = {name = "Cauldron Stroller", prices = {["default"] = 10.49}},
    ["rbxassetid://2408051111"] = {name = "Cradle Stroller", prices = {["default"] = 163.41}},
    ["rbxassetid://4361544460"] = {name = "Crate Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3486905775"] = {name = "Dog House Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1408016951"] = {name = "Double Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1406692267"] = {name = "Droplet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277656"] = {name = "Duck Stroller", prices = {["default"] = 45.93}},
    ["rbxassetid://3082046174"] = {name = "Easter Egg Stroller", prices = {["default"] = 45.94}},
    ["rbxassetid://2761277703"] = {name = "Egg Stroller", prices = {["default"] = 1765.32}},
    ["rbxassetid://4822522123"] = {name = "Flower Stroller", prices = {["default"] = 16.25}},
    ["rbxassetid://3009779395"] = {name = "French Fries Stroller", prices = {["default"] = 7.87}},
    ["rbxassetid://3082046130"] = {name = "Half Egg Stroller", prices = {["default"] = 94.23}},
    ["rbxassetid://3486906113"] = {name = "Hatched Egg Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2848462165"] = {name = "Heart Stroller", prices = {["default"] = 786.69}},
    ["rbxassetid://6475613319"] = {name = "High Heel Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6967530077"] = {name = "Hover Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670917"] = {name = "Ice Cream Stroller", prices = {["default"] = 28.34}},
    ["rbxassetid://3486906383"] = {name = "Kangaroo Stroller", prices = {["default"] = 15.74}},
    ["rbxassetid://7368046225"] = {name = "Lunar Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936630605"] = {name = "Magic Carpet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936629525"] = {name = "Magic Moon Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6309085791"] = {name = "Palanquin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936631399"] = {name = "Pelican Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670918"] = {name = "Pizza Stroller", prices = {["default"] = 23.15}},
    ["rbxassetid://3009779443"] = {name = "Popsicle Stroller", prices = {["default"] = 7.87}},
    ["rbxassetid://6936628317"] = {name = "Princess Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://5882036757"] = {name = "Pumpkin Stroller", prices = {["default"] = 4.11}},
    ["rbxassetid://2408052388"] = {name = "Quad Stroller", prices = {["default"] = 224.44}},
    ["rbxassetid://2408035750"] = {name = "Race Car Stroller", prices = {["default"] = 101.73}},
    ["rbxassetid://6710108407"] = {name = "Rainbow Stroller", prices = {["default"] = 118.13}},
    ["rbxassetid://4470748252"] = {name = "Reindeer Stroller", prices = {["default"] = 4.64}},
    ["rbxassetid://8526099597"] = {name = "RGB Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2981204560"] = {name = "Rocket Ship Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://13986982302"] = {name = "Shopping Cart Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936628967"] = {name = "Teacup Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2982964426"] = {name = "Throne Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671637"] = {name = "Trike Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544584"] = {name = "Triple Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277803"] = {name = "Unicorn Stroller", prices = {["default"] = 94.77}},
    ["rbxassetid://2466291803"] = {name = "Vampire Stroller", prices = {["default"] = 120.75}},
    ["rbxassetid://3066606234"] = {name = "Wheelbarrow Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://113061955717247"] = {name = "Admin Abuse Box", prices = {["default"] = 2.1}},
    ["rbxassetid://5888839551"] = {name = "Bat Box", prices = {["default"] = 59.07}},
    ["rbxassetid://4510471983"] = {name = "Golden Gift", prices = {["default"] = 1019.58}},
    ["rbxassetid://5057100696"] = {name = "Monkey Box", prices = {["default"] = 157.5}},
    ["rbxassetid://6240246974"] = {name = "Ox Box", prices = {["default"] = 8.38}},
    ["rbxassetid://5067925110"] = {name = "Premium Monkey Box", prices = {["default"] = 1531.15}},
    ["rbxassetid://4621220017"] = {name = "Rat Box", prices = {["default"] = 361.43}},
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