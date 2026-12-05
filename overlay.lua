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
    ["rbxassetid://137637490639925"] = {name = "Royal Mistletroll", prices = {["default"] = 654.94, ["Fly"] = 1137.1, ["Ride"] = 777.41, ["Fly|Ride"] = 827.95, ["Neon"] = 5250, ["Neon|Ride"] = 2842.89, ["Neon|Fly|Ride"] = 2797.05, ["Mega|Fly|Ride"] = 15492.43}},
    ["rbxassetid://140355753768438"] = {name = "Moonbeam Peacock", prices = {["default"] = 275.63, ["Fly"] = 505.84, ["Ride"] = 423.36, ["Fly|Ride"] = 405.07, ["Neon|Ride"] = 2231.25, ["Neon|Fly|Ride"] = 2361.19}},
    ["rbxassetid://18117855573"] = {name = "Balloon Unicorn", prices = {["default"] = 5697.57, ["Ride"] = 5865.57, ["Fly|Ride"] = 5512.5, ["Neon"] = 26293.61, ["Neon|Fly|Ride"] = 22645.25, ["Mega|Fly|Ride"] = 63956.55}},
    ["rbxassetid://75782719698946"] = {name = "Red Dutch Guinea Pig", prices = {["default"] = 122.7, ["Ride"] = 131.25, ["Fly|Ride"] = 262.5, ["Neon"] = 796.27, ["Neon|Ride"] = 916.73, ["Neon|Fly|Ride"] = 1137.38, ["Mega|Fly|Ride"] = 6218.36}},
    ["rbxassetid://5067924142"] = {name = "Albino Monkey", prices = {["default"] = 426.56, ["Ride"] = 449.23, ["Fly|Ride"] = 498.75, ["Neon|Ride"] = 2136.17, ["Neon|Fly|Ride"] = 1404.38, ["Mega|Fly|Ride"] = 4725}},
    ["rbxassetid://108312620331321"] = {name = "Villain Gibbon", prices = {["default"] = 7.16, ["Ride"] = 42.63, ["Fly|Ride"] = 103.69, ["Neon"] = 31.63, ["Neon|Ride"] = 139.9, ["Neon|Fly|Ride"] = 284.62, ["Mega"] = 223.13, ["Mega|Ride"] = 199.35, ["Mega|Fly|Ride"] = 380.63}},
    ["rbxassetid://17255958862"] = {name = "Alicorn", prices = {["default"] = 3.15, ["Fly"] = 36.25, ["Ride"] = 17.05, ["Fly|Ride"] = 74.63, ["Neon"] = 13.13, ["Neon|Fly"] = 49.98, ["Neon|Ride"] = 40.62, ["Neon|Fly|Ride"] = 90.57, ["Mega"] = 124.69, ["Mega|Fly"] = 181.23, ["Mega|Ride"] = 135.75, ["Mega|Fly|Ride"] = 229.69}},
    ["rbxassetid://90170598608675"] = {name = "Moonbeam Butterfly", prices = {["default"] = 102.21, ["Fly"] = 93.8, ["Ride"] = 124.72, ["Fly|Ride"] = 165.23, ["Neon"] = 426.57, ["Neon|Ride"] = 511.88, ["Neon|Fly|Ride"] = 498.75, ["Mega|Ride"] = 1918.71, ["Mega|Fly|Ride"] = 1421.99}},
    ["rbxassetid://7126722445"] = {name = "Goldhorn", prices = {["default"] = 22.92, ["Fly"] = 106.58, ["Ride"] = 41.97, ["Fly|Ride"] = 64.32, ["Neon"] = 278.25, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 233.18, ["Mega"] = 2100, ["Mega|Ride"] = 2730, ["Mega|Fly|Ride"] = 675.74}},
    ["rbxassetid://13186021971"] = {name = "Cuddly Candle", prices = {["default"] = 14.43, ["Fly"] = 40.51, ["Ride"] = 26.85, ["Fly|Ride"] = 55.79, ["Neon"] = 132.92, ["Neon|Ride"] = 127.39, ["Neon|Fly|Ride"] = 155.65, ["Mega|Ride"] = 709.93, ["Mega|Fly|Ride"] = 426.44}},
    ["rbxassetid://14146196672"] = {name = "Gargoyle", prices = {["default"] = 23.33, ["Fly"] = 58.95, ["Ride"] = 39.64, ["Fly|Ride"] = 78.75, ["Neon"] = 184.22, ["Neon|Ride"] = 217.47, ["Neon|Fly|Ride"] = 300.76, ["Mega|Ride"] = 989.21, ["Mega|Fly|Ride"] = 912.19}},
    ["rbxassetid://129762233626342"] = {name = "Royal Moon Egg", prices = {["default"] = 60.29}},
    ["rbxassetid://89693546199400"] = {name = "Cupid Dragon", prices = {["default"] = 284.61, ["Fly"] = 412.61, ["Ride"] = 297.94, ["Fly|Ride"] = 363.38, ["Neon|Ride"] = 931.76, ["Neon|Fly|Ride"] = 938.44, ["Mega|Fly|Ride"] = 4009.69}},
    ["rbxassetid://8665606875"] = {name = "Dancing Dragon", prices = {["default"] = 104.99, ["Fly"] = 91.88, ["Ride"] = 78.69, ["Fly|Ride"] = 136.49, ["Neon"] = 1421.99, ["Neon|Ride"] = 639.59, ["Neon|Fly|Ride"] = 505.28, ["Mega|Fly|Ride"] = 2099.98}},
    ["rbxassetid://110411427278536"] = {name = "Huntsman Robin", prices = {["default"] = 2.1, ["Ride"] = 57.58, ["Fly|Ride"] = 92.76, ["Neon"] = 17.28, ["Neon|Ride"] = 57.58, ["Neon|Fly|Ride"] = 81.03, ["Mega"] = 140.05, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 426.39}},
    ["rbxassetid://10925517718"] = {name = "Lava Dragon", prices = {["default"] = 123.38, ["Fly"] = 124.69, ["Ride"] = 105, ["Fly|Ride"] = 170.57, ["Neon"] = 625.72, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 472.5, ["Mega|Fly|Ride"] = 1967.44}},
    ["rbxassetid://4797806482"] = {name = "Diamond Griffin", prices = {["default"] = 2.1, ["Fly"] = 21.76, ["Ride"] = 16, ["Fly|Ride"] = 36.75, ["Neon"] = 24.07, ["Neon|Fly"] = 106.61, ["Neon|Ride"] = 37.32, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 169.51, ["Mega|Ride"] = 326.82, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://122648024705835"] = {name = "Scarebear", prices = {["default"] = 31.39, ["Fly"] = 140.44, ["Ride"] = 57.58, ["Fly|Ride"] = 93.32, ["Neon"] = 124.66, ["Neon|Ride"] = 183.75, ["Neon|Fly|Ride"] = 202.86, ["Mega"] = 652.95, ["Mega|Ride"] = 511.38, ["Mega|Fly|Ride"] = 721.88}},
    ["rbxassetid://13104102169"] = {name = "Danger Egg", prices = {["default"] = 36.6}},
    ["rbxassetid://133163961974577"] = {name = "2D Doggy", prices = {["default"] = 40.66, ["Ride"] = 105, ["Fly|Ride"] = 291.38, ["Neon"] = 399.89, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 1991.2, ["Mega|Fly|Ride"] = 3109.19}},
    ["rbxassetid://126071806166898"] = {name = "Evil Chick", prices = {["default"] = 7.19, ["Fly"] = 42.65, ["Ride"] = 23.15, ["Fly|Ride"] = 142.86, ["Neon"] = 62.99, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 86.28, ["Neon|Fly|Ride"] = 127.37, ["Mega"] = 2681.34, ["Mega|Ride"] = 470.1, ["Mega|Fly|Ride"] = 622.55}},
    ["rbxassetid://5721843247"] = {name = "Dodo", prices = {["default"] = 30.17, ["Fly"] = 99.75, ["Ride"] = 46.64, ["Fly|Ride"] = 90.45, ["Neon"] = 212.1, ["Neon|Ride"] = 195.19, ["Neon|Fly|Ride"] = 234.94, ["Mega"] = 1681.32, ["Mega|Fly|Ride"] = 798}},
    ["rbxassetid://119640582603552"] = {name = "Violet Butterfly", prices = {["default"] = 40.5, ["Ride"] = 65.54, ["Fly|Ride"] = 124.2, ["Neon"] = 210, ["Neon|Ride"] = 426.39, ["Neon|Fly|Ride"] = 292.38, ["Mega"] = 1671.94, ["Mega|Ride"] = 1060.63, ["Mega|Fly|Ride"] = 1257.83}},
    ["rbxassetid://16088264958"] = {name = "Volcanic Rhino", prices = {["default"] = 26.25, ["Ride"] = 23.14, ["Fly|Ride"] = 61.85, ["Neon"] = 171.4, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 284.69, ["Mega"] = 711, ["Mega|Ride"] = 752.48, ["Mega|Fly|Ride"] = 569.22}},
    ["rbxassetid://75251818654427"] = {name = "Apple Owl", prices = {["default"] = 29.24, ["Ride"] = 85.94, ["Fly|Ride"] = 75.12, ["Neon"] = 317.63, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 492.19, ["Mega"] = 1137.38, ["Mega|Ride"] = 3197.84, ["Mega|Fly|Ride"] = 1305.7}},
    ["rbxassetid://3181727433"] = {name = "Dragon", prices = {["default"] = 3.82, ["Fly"] = 16.92, ["Ride"] = 15.99, ["Fly|Ride"] = 34.74, ["Neon"] = 27.48, ["Neon|Fly"] = 46.61, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 73.31, ["Mega"] = 117.13, ["Mega|Fly"] = 424.39, ["Mega|Ride"] = 140.44, ["Mega|Fly|Ride"] = 216.57}},
    ["rbxassetid://121496682360324"] = {name = "Sugar Axolotl", prices = {["default"] = 262.48, ["Ride"] = 293.08, ["Fly|Ride"] = 367.19, ["Neon|Ride"] = 2984.66, ["Neon|Fly|Ride"] = 1416.19, ["Mega"] = 10517.68, ["Mega|Fly|Ride"] = 5421.94}},
    ["rbxassetid://11694854226"] = {name = "Shetland Pony Light Brown", prices = {["default"] = 11.82, ["Ride"] = 28.71, ["Fly|Ride"] = 135.87, ["Neon"] = 241.98, ["Neon|Ride"] = 142.86, ["Mega"] = 711, ["Mega|Fly|Ride"] = 639.59}},
    ["rbxassetid://4797806957"] = {name = "Golden Unicorn", prices = {["default"] = 4.25, ["Fly"] = 31.48, ["Ride"] = 17.05, ["Fly|Ride"] = 39.38, ["Neon"] = 42.66, ["Neon|Fly"] = 89.25, ["Neon|Ride"] = 59.01, ["Neon|Fly|Ride"] = 91.32, ["Mega"] = 334.71, ["Mega|Fly"] = 349.75, ["Mega|Ride"] = 228.13, ["Mega|Fly|Ride"] = 334.69}},
    ["rbxassetid://110822620060051"] = {name = "Frost Phoenix", prices = {["default"] = 78.68, ["Fly"] = 84, ["Ride"] = 85.31, ["Fly|Ride"] = 118.13, ["Neon"] = 249.38, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 262.39, ["Mega"] = 1379.35, ["Mega|Ride"] = 3109.82, ["Mega|Fly|Ride"] = 1236.52}},
    ["rbxassetid://13894724323"] = {name = "Billy Goat", prices = {["default"] = 6.56, ["Ride"] = 27.56, ["Fly|Ride"] = 115.5, ["Neon"] = 70.6, ["Neon|Ride"] = 92.69, ["Neon|Fly|Ride"] = 207.38, ["Mega"] = 656.25, ["Mega|Fly|Ride"] = 536.19}},
    ["rbxassetid://123037843357105"] = {name = "Glormy Leo", prices = {["default"] = 186.51, ["Fly"] = 245.44, ["Ride"] = 226.04, ["Fly|Ride"] = 252, ["Neon"] = 777.6, ["Neon|Ride"] = 639.59, ["Neon|Fly|Ride"] = 707.8, ["Mega"] = 6395.67, ["Mega|Fly|Ride"] = 2625}},
    ["rbxassetid://12479078933"] = {name = "Southeast Asia Egg", prices = {["default"] = 23.57}},
    ["rbxassetid://122739780018633"] = {name = "Quetzalcoatl", prices = {["default"] = 2.9, ["Fly"] = 31.39, ["Ride"] = 27.72, ["Fly|Ride"] = 45.94, ["Neon"] = 20.72, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 25.4, ["Neon|Fly|Ride"] = 213.21, ["Mega"] = 157.4, ["Mega|Fly"] = 224.34, ["Mega|Ride"] = 170.63, ["Mega|Fly|Ride"] = 311.28}},
    ["rbxassetid://70953296065239"] = {name = "Frostbite Bear", prices = {["default"] = 426.35, ["Ride"] = 462, ["Fly|Ride"] = 538.13, ["Neon"] = 2416.51, ["Neon|Ride"] = 1918.71, ["Neon|Fly|Ride"] = 1968.75, ["Mega"] = 12364.94, ["Mega|Ride"] = 52460.69, ["Mega|Fly|Ride"] = 9451.1}},
    ["rbxassetid://14978701948"] = {name = "Scarecrow Crow", prices = {["default"] = 7.87, ["Ride"] = 17.89, ["Fly|Ride"] = 70.88, ["Neon"] = 76.76, ["Neon|Fly"] = 142.86, ["Neon|Ride"] = 51.17, ["Neon|Fly|Ride"] = 210, ["Mega"] = 526.32, ["Mega|Fly"] = 1088.87, ["Mega|Ride"] = 531.92, ["Mega|Fly|Ride"] = 668.36}},
    ["rbxassetid://11191341630"] = {name = "Jousting Horse", prices = {["default"] = 95.19, ["Ride"] = 102.36, ["Fly|Ride"] = 168.95, ["Neon"] = 697.15, ["Neon|Ride"] = 459.38, ["Neon|Fly|Ride"] = 656.25, ["Mega|Ride"] = 6074.25, ["Mega|Fly|Ride"] = 1974.37}},
    ["rbxassetid://76801905892592"] = {name = "Royal Aztec Egg", prices = {["default"] = 32.12}},
    ["rbxassetid://98801943598121"] = {name = "Priceless Shrimp", prices = {["default"] = 17.05, ["Ride"] = 40.69, ["Fly|Ride"] = 105, ["Neon"] = 155.35, ["Neon|Ride"] = 249.44, ["Neon|Fly|Ride"] = 472.5, ["Mega"] = 554.3, ["Mega|Ride"] = 622.55, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://95214789806437"] = {name = "Aztec Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://18515755354"] = {name = "Cheetah", prices = {["default"] = 114.28, ["Ride"] = 141.31, ["Fly|Ride"] = 284.62, ["Neon"] = 567.1, ["Neon|Ride"] = 275.63, ["Neon|Fly|Ride"] = 575.63, ["Mega|Ride"] = 1918.71, ["Mega|Fly|Ride"] = 1837.5}},
    ["rbxassetid://18117855114"] = {name = "Corn Doggo", prices = {["default"] = 99.65, ["Fly"] = 185.45, ["Ride"] = 131.66, ["Fly|Ride"] = 208.94, ["Neon"] = 385.87, ["Neon|Ride"] = 308.44, ["Neon|Fly|Ride"] = 361.59, ["Mega"] = 1705.52, ["Mega|Ride"] = 1477.07, ["Mega|Fly|Ride"] = 1468.69}},
    ["rbxassetid://8972175010"] = {name = "Woodland Egg", prices = {["default"] = 40.47}},
    ["rbxassetid://3710823011"] = {name = "Golden Penguin", prices = {["default"] = 52.91, ["Fly"] = 56.39, ["Ride"] = 45.66, ["Fly|Ride"] = 72.58, ["Neon"] = 383.75, ["Neon|Ride"] = 480.32, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 4263.79, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://136490701345923"] = {name = "Glormy Crab", prices = {["default"] = 3.93, ["Fly"] = 100.2, ["Ride"] = 44.16, ["Fly|Ride"] = 131.25, ["Neon"] = 22.28, ["Neon|Ride"] = 81.38, ["Neon|Fly|Ride"] = 228.13, ["Mega"] = 143.92, ["Mega|Fly"] = 381.23, ["Mega|Fly|Ride"] = 282.92}},
    ["rbxassetid://14782580581"] = {name = "Vampire Dragon", prices = {["default"] = 275.62, ["Fly"] = 288.74, ["Ride"] = 297.93, ["Fly|Ride"] = 308.44, ["Neon|Fly|Ride"] = 838.69, ["Mega|Fly|Ride"] = 4198.69}},
    ["rbxassetid://88405494856204"] = {name = "Solaris", prices = {["default"] = 43.3, ["Fly"] = 78.48, ["Ride"] = 51.19, ["Fly|Ride"] = 112.88, ["Neon"] = 229.69, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 296.15, ["Neon|Fly|Ride"] = 262.5, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://84468510887759"] = {name = "Orchid Butterfly", prices = {["default"] = 2982.88, ["Ride"] = 2756.25, ["Fly|Ride"] = 3084.38, ["Neon"] = 15544.7, ["Neon|Fly|Ride"] = 13323.22}},
    ["rbxassetid://11109286837"] = {name = "Lava Wolf", prices = {["default"] = 23.89, ["Fly"] = 228.08, ["Ride"] = 47.6, ["Fly|Ride"] = 56.44, ["Neon"] = 216.61, ["Neon|Ride"] = 223.13, ["Neon|Fly|Ride"] = 283.56, ["Mega"] = 1918.71, ["Mega|Ride"] = 1038.24, ["Mega|Fly|Ride"] = 966.83}},
    ["rbxassetid://12403863809"] = {name = "Albino Gorilla", prices = {["default"] = 59.07, ["Ride"] = 90.57, ["Fly|Ride"] = 87.72, ["Neon"] = 311.28, ["Neon|Ride"] = 341.12, ["Neon|Fly|Ride"] = 529.28, ["Mega"] = 6395.67, ["Mega|Ride"] = 1865.29, ["Mega|Fly|Ride"] = 1421.99}},
    ["rbxassetid://6060988121"] = {name = "Snow Owl", prices = {["default"] = 25.45, ["Fly"] = 48.07, ["Ride"] = 44.62, ["Fly|Ride"] = 87.24, ["Neon"] = 140.44, ["Neon|Ride"] = 106.32, ["Neon|Fly|Ride"] = 178.5, ["Mega"] = 2598.75, ["Mega|Fly|Ride"] = 589.45}},
    ["rbxassetid://112630556645658"] = {name = "Moon Egg", prices = {["default"] = 8.65}},
    ["rbxassetid://10357473556"] = {name = "Golden Chow-Chow", prices = {["default"] = 41.58, ["Ride"] = 42, ["Fly|Ride"] = 105, ["Neon"] = 196.88, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 279.57, ["Mega|Fly|Ride"] = 1635.17}},
    ["rbxassetid://5721843384"] = {name = "Fossil Egg", prices = {["default"] = 31.47}},
    ["rbxassetid://92775688228060"] = {name = "Papa Moose", prices = {["default"] = 225.75, ["Ride"] = 311.2, ["Fly|Ride"] = 341.25, ["Mega|Fly|Ride"] = 5685.75}},
    ["rbxassetid://12479991588"] = {name = "Frost Unicorn", prices = {["default"] = 656.25, ["Ride"] = 523.69, ["Fly|Ride"] = 584.07, ["Neon|Ride"] = 2842.89, ["Neon|Fly|Ride"] = 2398.38, ["Mega|Fly|Ride"] = 7533.03}},
    ["rbxassetid://9661880325"] = {name = "Zodiac Minion Egg", prices = {["default"] = 5.66}},
    ["rbxassetid://7126719832"] = {name = "Phoenix", prices = {["default"] = 21, ["Fly"] = 39.32, ["Ride"] = 38.07, ["Fly|Ride"] = 62.25, ["Neon"] = 194.31, ["Neon|Fly"] = 311.28, ["Neon|Ride"] = 144.37, ["Neon|Fly|Ride"] = 173.24, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 695.63}},
    ["rbxassetid://119386690822810"] = {name = "Royal Fairytale Egg", prices = {["default"] = 9.18}},
    ["rbxassetid://4440866299"] = {name = "Crow", prices = {["default"] = 4593.75, ["Fly"] = 6394.14, ["Ride"] = 5389.13, ["Fly|Ride"] = 4173.75, ["Neon|Fly|Ride"] = 9961.84, ["Mega|Fly|Ride"] = 31978.28}},
    ["rbxassetid://4797806531"] = {name = "Diamond Unicorn", prices = {["default"] = 7.04, ["Fly"] = 25.92, ["Ride"] = 22.31, ["Fly|Ride"] = 59.07, ["Neon"] = 58.97, ["Neon|Ride"] = 68.25, ["Neon|Fly|Ride"] = 154.88, ["Mega"] = 284.62, ["Mega|Ride"] = 1514.52, ["Mega|Fly|Ride"] = 405.57}},
    ["rbxassetid://88817325500927"] = {name = "Kraken", prices = {["default"] = 9.19, ["Fly"] = 79.94, ["Ride"] = 23.63, ["Fly|Ride"] = 77.8, ["Neon"] = 57.75, ["Neon|Ride"] = 69.69, ["Neon|Fly|Ride"] = 178.03, ["Mega"] = 711, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 1458.19}},
    ["rbxassetid://9490243442"] = {name = "Diamond King Penguin", prices = {["default"] = 185.07, ["Fly"] = 131.25, ["Ride"] = 128.62, ["Fly|Ride"] = 182.3, ["Neon|Fly|Ride"] = 580.13}},
    ["rbxassetid://107787284008278"] = {name = "Primal Kaijunior", prices = {["default"] = 9.18, ["Ride"] = 24.94, ["Fly|Ride"] = 142.86, ["Neon"] = 106.61, ["Neon|Ride"] = 166.51, ["Neon|Fly|Ride"] = 380.06, ["Mega"] = 380.63, ["Mega|Ride"] = 532.98, ["Mega|Fly|Ride"] = 721.88}},
    ["rbxassetid://4506837037"] = {name = "Arctic Reindeer", prices = {["default"] = 1717.91, ["Fly"] = 2021.01, ["Ride"] = 1705.52, ["Fly|Ride"] = 1376.75, ["Neon|Ride"] = 5401.14, ["Neon|Fly|Ride"] = 3346.88, ["Mega|Fly|Ride"] = 10500}},
    ["rbxassetid://4184878149"] = {name = "Bat Dragon", prices = {["default"] = 27680.63, ["Ride"] = 24806.25, ["Fly|Ride"] = 21651, ["Neon|Ride"] = 65625, ["Neon|Fly|Ride"] = 76781.25, ["Mega"] = 210000, ["Mega|Fly|Ride"] = 198976.28}},
    ["rbxassetid://118641789458122"] = {name = "Gilded Snake", prices = {["default"] = 13, ["Fly"] = 393.75, ["Ride"] = 41.58, ["Fly|Ride"] = 100.22, ["Neon"] = 113.25, ["Neon|Ride"] = 106.63, ["Neon|Fly|Ride"] = 229.69, ["Mega"] = 569.22, ["Mega|Ride"] = 745.11, ["Mega|Fly|Ride"] = 1034.25}},
    ["rbxassetid://71844856693163"] = {name = "Purrowl", prices = {["default"] = 2.1, ["Fly"] = 68.22, ["Ride"] = 30.08, ["Fly|Ride"] = 124.76, ["Neon"] = 11.58, ["Neon|Fly"] = 56.43, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 112.04, ["Mega"] = 103.64, ["Mega|Ride"] = 164.75, ["Mega|Fly|Ride"] = 240.18}},
    ["rbxassetid://7195311687"] = {name = "Mythic Egg", prices = {["default"] = 19.67}},
    ["rbxassetid://102330087609546"] = {name = "Fire Mare", prices = {["default"] = 3.7, ["Fly"] = 52.5, ["Ride"] = 20.82, ["Fly|Ride"] = 63, ["Neon"] = 40.68, ["Neon|Ride"] = 117.7, ["Neon|Fly|Ride"] = 498.98, ["Mega"] = 246.24, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 389.4}},
    ["rbxassetid://16659215347"] = {name = "Candyfloss Chick", prices = {["default"] = 708.75, ["Ride"] = 686.46, ["Fly|Ride"] = 685.5, ["Neon|Fly|Ride"] = 2349.38, ["Mega"] = 11370.42, ["Mega|Fly|Ride"] = 9792.68}},
    ["rbxassetid://9281950769"] = {name = "Sugar Glider", prices = {["default"] = 872.82, ["Fly"] = 1137.1, ["Ride"] = 887.25, ["Fly|Ride"] = 1022.44, ["Neon|Fly|Ride"] = 3295.32, ["Mega|Fly|Ride"] = 13501.24}},
    ["rbxassetid://15485137935"] = {name = "Fleur De Ice", prices = {["default"] = 19.46, ["Fly"] = 78.11, ["Ride"] = 31.48, ["Fly|Ride"] = 78.74, ["Neon"] = 94.42, ["Neon|Ride"] = 114.27, ["Neon|Fly|Ride"] = 210, ["Mega|Ride"] = 462, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://6498256269"] = {name = "Ocean Egg", prices = {["default"] = 28.84}},
    ["rbxassetid://8704877940"] = {name = "Lavender Dragon", prices = {["default"] = 59.07, ["Fly"] = 99.75, ["Ride"] = 64.18, ["Fly|Ride"] = 120.59, ["Neon"] = 481.83, ["Neon|Ride"] = 249.38, ["Neon|Fly|Ride"] = 356.04, ["Mega|Fly|Ride"] = 1260}},
    ["rbxassetid://13685038182"] = {name = "Leviathan", prices = {["default"] = 63.7, ["Fly"] = 213.15, ["Ride"] = 53.82, ["Fly|Ride"] = 169.15, ["Neon"] = 336, ["Neon|Ride"] = 569.22, ["Neon|Fly|Ride"] = 777.6, ["Mega"] = 2148.12, ["Mega|Ride"] = 1705.52, ["Mega|Fly|Ride"] = 1080.87}},
    ["rbxassetid://4797806358"] = {name = "Diamond Dragon", prices = {["default"] = 3.93, ["Fly"] = 24.04, ["Ride"] = 16.58, ["Fly|Ride"] = 38.03, ["Neon"] = 39.38, ["Neon|Ride"] = 56.44, ["Neon|Fly|Ride"] = 94.5, ["Mega"] = 284.62, ["Mega|Ride"] = 357.91, ["Mega|Fly|Ride"] = 374.07}},
    ["rbxassetid://5862774327"] = {name = "Cerberus", prices = {["default"] = 55.82, ["Fly"] = 78.11, ["Ride"] = 62.72, ["Fly|Ride"] = 114.18, ["Neon"] = 1137.38, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 257.25, ["Mega|Fly|Ride"] = 964.69}},
    ["rbxassetid://74012786571707"] = {name = "Three Blind Mice", prices = {["default"] = 3.52, ["Ride"] = 28.65, ["Fly|Ride"] = 92.74, ["Neon"] = 21.32, ["Neon|Ride"] = 74.82, ["Neon|Fly|Ride"] = 566.76, ["Mega"] = 118.71, ["Mega|Fly"] = 1137.38, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 833.26}},
    ["rbxassetid://15931348363"] = {name = "Criosphinx", prices = {["default"] = 11.46, ["Fly"] = 31.49, ["Ride"] = 27.93, ["Fly|Ride"] = 81.03, ["Neon"] = 157.5, ["Neon|Ride"] = 111.57, ["Neon|Fly|Ride"] = 210, ["Mega"] = 1050, ["Mega|Fly|Ride"] = 631.04}},
    ["rbxassetid://118278167134251"] = {name = "Influencer Gibbon", prices = {["default"] = 24.66, ["Ride"] = 57.58, ["Fly|Ride"] = 115.14, ["Neon"] = 156.23, ["Neon|Ride"] = 284.61, ["Neon|Fly|Ride"] = 567.03, ["Mega|Fly|Ride"] = 708.01}},
    ["rbxassetid://17059982206"] = {name = "Dimorphodon", prices = {["default"] = 12.29, ["Fly"] = 31.71, ["Ride"] = 37.34, ["Fly|Ride"] = 57.47, ["Neon"] = 103.69, ["Neon|Ride"] = 85.3, ["Neon|Fly|Ride"] = 164.07, ["Mega"] = 1065.95, ["Mega|Ride"] = 466.9, ["Mega|Fly|Ride"] = 456.24}},
    ["rbxassetid://119212313534429"] = {name = "Giant Panda", prices = {["default"] = 4593.75, ["Ride"] = 4593.75, ["Fly|Ride"] = 4555.08, ["Neon"] = 35429.63, ["Neon|Fly|Ride"] = 19687.5}},
    ["rbxassetid://6060998707"] = {name = "Frost Fury", prices = {["default"] = 193.29, ["Fly"] = 235.53, ["Ride"] = 193.74, ["Fly|Ride"] = 234.19, ["Neon"] = 525, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 563.07, ["Mega|Fly|Ride"] = 1832.34}},
    ["rbxassetid://88882779021298"] = {name = "Kitty Bat", prices = {["default"] = 19.09, ["Fly"] = 52.48, ["Ride"] = 43.2, ["Fly|Ride"] = 89.65, ["Neon"] = 65.63, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 140.44, ["Mega"] = 236.25, ["Mega|Ride"] = 234.26, ["Mega|Fly|Ride"] = 354.38}},
    ["rbxassetid://16441372760"] = {name = "Diamond Mahi Mahi", prices = {["default"] = 2.1, ["Ride"] = 13.13, ["Fly|Ride"] = 85.3, ["Neon"] = 18.38, ["Neon|Ride"] = 109.6, ["Mega"] = 142.86}},
    ["rbxassetid://3199974169"] = {name = "Royal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://84714602656867"] = {name = "Slimingo", prices = {["default"] = 28.75, ["Fly"] = 124.72, ["Ride"] = 57.07, ["Fly|Ride"] = 116.6, ["Neon"] = 114.19, ["Neon|Fly"] = 334.6, ["Neon|Ride"] = 124.41, ["Neon|Fly|Ride"] = 261.13, ["Mega"] = 320.77, ["Mega|Ride"] = 423.94, ["Mega|Fly|Ride"] = 443.63}},
    ["rbxassetid://3409443710"] = {name = "Giraffe", prices = {["default"] = 18571.88, ["Ride"] = 14213.29, ["Fly|Ride"] = 10893.75, ["Neon|Fly|Ride"] = 23625, ["Mega|Fly|Ride"] = 131250}},
    ["rbxassetid://121215031043780"] = {name = "Velocirooster", prices = {["default"] = 126, ["Ride"] = 131.24, ["Fly|Ride"] = 229.69, ["Neon"] = 1398.97, ["Neon|Ride"] = 1050, ["Neon|Fly|Ride"] = 1080.87, ["Mega"] = 2984.66, ["Mega|Fly|Ride"] = 4663.18}},
    ["rbxassetid://5067925034"] = {name = "Ninja Monkey", prices = {["default"] = 45.93, ["Fly"] = 459.38, ["Ride"] = 57.54, ["Fly|Ride"] = 65.63, ["Neon|Fly"] = 466.33, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 328.13, ["Mega|Fly|Ride"] = 1848}},
    ["rbxassetid://10618035564"] = {name = "Baku", prices = {["default"] = 7.65, ["Ride"] = 21.32, ["Fly|Ride"] = 71.02, ["Neon"] = 63.97, ["Neon|Ride"] = 82.67, ["Neon|Fly|Ride"] = 116.55, ["Mega"] = 369.9, ["Mega|Ride"] = 283.4, ["Mega|Fly|Ride"] = 380.63}},
    ["rbxassetid://13665641282"] = {name = "Shark Puppy", prices = {["default"] = 325.5, ["Fly"] = 848.88, ["Ride"] = 328.13, ["Fly|Ride"] = 459.38, ["Neon"] = 1312.5, ["Neon|Ride"] = 1050, ["Neon|Fly|Ride"] = 1323.56, ["Mega|Fly|Ride"] = 5123.62}},
    ["rbxassetid://119447343321908"] = {name = "Tealwood Monster", prices = {["default"] = 5.25, ["Fly"] = 57.75, ["Ride"] = 34.5, ["Fly|Ride"] = 78.75, ["Neon"] = 32.74, ["Neon|Ride"] = 127.94, ["Mega"] = 114.07, ["Mega|Fly"] = 278.37, ["Mega|Ride"] = 186.18, ["Mega|Fly|Ride"] = 277.15}},
    ["rbxassetid://85568505745239"] = {name = "Latte Kitsune", prices = {["default"] = 95.49, ["Fly"] = 149.21, ["Ride"] = 105.94, ["Fly|Ride"] = 183.75, ["Neon"] = 451.18, ["Neon|Ride"] = 356.99, ["Neon|Fly|Ride"] = 360.94, ["Mega"] = 2177.72, ["Mega|Fly|Ride"] = 1575}},
    ["rbxassetid://3181727727"] = {name = "Griffin", prices = {["default"] = 8.14, ["Fly"] = 15.68, ["Ride"] = 15.42, ["Fly|Ride"] = 28, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 77.12, ["Mega"] = 2558.28, ["Mega|Fly|Ride"] = 351.75}},
    ["rbxassetid://4822753215"] = {name = "Golden Egg", prices = {["default"] = 7.86}},
    ["rbxassetid://116463571924920"] = {name = "Prismatic Butterfly", prices = {["default"] = 73.27, ["Ride"] = 97.02, ["Fly|Ride"] = 525, ["Neon"] = 426.44, ["Neon|Fly"] = 1705.52, ["Neon|Ride"] = 311.28, ["Neon|Fly|Ride"] = 569.22, ["Mega|Ride"] = 2231.25, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://8596153183"] = {name = "Chameleon", prices = {["default"] = 10.01, ["Ride"] = 24.94, ["Fly|Ride"] = 81.03, ["Neon"] = 85.3, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 217.47, ["Mega"] = 405.07, ["Mega|Ride"] = 511.88, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://110774856122162"] = {name = "Gemstone Egg", prices = {["default"] = 24.9}},
    ["rbxassetid://14892649590"] = {name = "Dire Stag", prices = {["default"] = 19.69, ["Fly"] = 210, ["Ride"] = 30.56, ["Fly|Ride"] = 139.13, ["Neon"] = 202.86, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 156.23, ["Mega"] = 1543.5, ["Mega|Ride"] = 852.77, ["Mega|Fly|Ride"] = 597.18}},
    ["rbxassetid://106744890070136"] = {name = "Oakee Wizard", prices = {["default"] = 3.92, ["Ride"] = 31.49, ["Neon"] = 19.69, ["Neon|Ride"] = 142.86, ["Neon|Fly|Ride"] = 213.21, ["Mega"] = 108.94, ["Mega|Ride"] = 254.78, ["Mega|Fly|Ride"] = 396.38}},
    ["rbxassetid://9938967576"] = {name = "Chocolate Chow-Chow", prices = {["default"] = 9.19, ["Ride"] = 27.08, ["Fly|Ride"] = 76.39, ["Neon"] = 212.1, ["Neon|Ride"] = 154.88, ["Neon|Fly|Ride"] = 311.28, ["Mega"] = 701.42, ["Mega|Ride"] = 622.55, ["Mega|Fly|Ride"] = 468.57}},
    ["rbxassetid://9174893483"] = {name = "Mechapup", prices = {["default"] = 246.75, ["Ride"] = 288.75, ["Fly|Ride"] = 321.5, ["Neon|Fly|Ride"] = 1385.73, ["Mega"] = 6395.67, ["Mega|Fly|Ride"] = 8953.93}},
    ["rbxassetid://15292843858"] = {name = "Mecha Meow", prices = {["default"] = 31.27, ["Ride"] = 41.96, ["Fly|Ride"] = 129.51, ["Neon"] = 253.32, ["Neon|Ride"] = 183.73, ["Mega"] = 851.71, ["Mega|Ride"] = 590.63}},
    ["rbxassetid://15931200262"] = {name = "Cactus Friend", prices = {["default"] = 43.72, ["Ride"] = 60.38, ["Fly|Ride"] = 94.5, ["Neon"] = 142.85, ["Neon|Fly"] = 199.35, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 189, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://127221459636244"] = {name = "Strawberry Shortcake Ducky", prices = {["default"] = 16.33, ["Ride"] = 49.88, ["Fly|Ride"] = 89.25, ["Neon"] = 81.2, ["Neon|Ride"] = 156.26, ["Neon|Fly|Ride"] = 233.18, ["Mega"] = 367.29, ["Mega|Ride"] = 336, ["Mega|Fly|Ride"] = 465.94}},
    ["rbxassetid://4470748644"] = {name = "Frost Dragon", prices = {["default"] = 11287.5, ["Fly"] = 10878.91, ["Ride"] = 11089.32, ["Fly|Ride"] = 6982.5, ["Neon|Fly|Ride"] = 13440, ["Mega|Fly|Ride"] = 47250}},
    ["rbxassetid://15365667976"] = {name = "Chocolate Chip Bat Dragon", prices = {["default"] = 1557.34, ["Fly"] = 1279.69, ["Ride"] = 1443.75, ["Fly|Ride"] = 1281.04, ["Neon"] = 7772.36, ["Neon|Fly|Ride"] = 3279.84, ["Mega|Fly|Ride"] = 14922.16}},
    ["rbxassetid://16898343164"] = {name = "Pirate Ghost Capuchin Monkey", prices = {["default"] = 334.69, ["Ride"] = 404.55, ["Fly|Ride"] = 505.32, ["Neon"] = 1414.25, ["Neon|Ride"] = 1151.22, ["Neon|Fly|Ride"] = 1362.29, ["Mega"] = 14437.5, ["Mega|Fly|Ride"] = 6112.13}},
    ["rbxassetid://6404812772"] = {name = "Golden Ladybug", prices = {["default"] = 7.87, ["Fly"] = 22.14, ["Ride"] = 18.38, ["Fly|Ride"] = 31.98, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 197.4, ["Mega|Fly|Ride"] = 547.92}},
    ["rbxassetid://95029455226760"] = {name = "Easter Bunny", prices = {["default"] = 4.61, ["Fly"] = 17.85, ["Ride"] = 26.19, ["Fly|Ride"] = 147.12, ["Neon"] = 19.62, ["Neon|Ride"] = 55.92, ["Neon|Fly|Ride"] = 199.35, ["Mega"] = 130.33, ["Mega|Ride"] = 131.24, ["Mega|Fly|Ride"] = 215.25}},
    ["rbxassetid://5307473113"] = {name = "Kitsune", prices = {["default"] = 21.74, ["Fly"] = 36.74, ["Ride"] = 35.44, ["Fly|Ride"] = 74.74, ["Neon"] = 160.97, ["Neon|Fly"] = 142.86, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 131.25, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://4797806780"] = {name = "Golden Dragon", prices = {["default"] = 2.1, ["Fly"] = 15.02, ["Ride"] = 14.94, ["Fly|Ride"] = 33.07, ["Neon"] = 19.56, ["Neon|Fly"] = 36.26, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 63, ["Mega"] = 157.77, ["Mega|Ride"] = 233.18, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://135649428081307"] = {name = "Sakura Spirit", prices = {["default"] = 243.51, ["Fly"] = 277.13, ["Ride"] = 254.63, ["Fly|Ride"] = 279.28, ["Neon|Ride"] = 1010.54, ["Neon|Fly|Ride"] = 905.63, ["Mega|Fly|Ride"] = 3981.29}},
    ["rbxassetid://11109110190"] = {name = "White Amazon", prices = {["default"] = 11.82, ["Fly"] = 42, ["Ride"] = 29.07, ["Fly|Ride"] = 66.94, ["Neon"] = 166.3, ["Neon|Ride"] = 82.55, ["Neon|Fly|Ride"] = 125.99, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 436.41}},
    ["rbxassetid://9475753542"] = {name = "Golden Albatross", prices = {["default"] = 6.57, ["Fly"] = 23.34, ["Ride"] = 13.12, ["Fly|Ride"] = 32.66, ["Neon|Fly"] = 113.25, ["Neon|Ride"] = 100.22, ["Neon|Fly|Ride"] = 127.94, ["Mega"] = 1575, ["Mega|Ride"] = 540.45, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://12778628831"] = {name = "Emperor Gorilla", prices = {["default"] = 380.63, ["Fly"] = 656.25, ["Ride"] = 484.32, ["Fly|Ride"] = 531.92, ["Mega|Ride"] = 17566.19, ["Mega|Fly|Ride"] = 7449.75}},
    ["rbxassetid://13672542902"] = {name = "Hot Doggo", prices = {["default"] = 1023.75, ["Ride"] = 1290.19, ["Fly|Ride"] = 1370.25, ["Neon"] = 4988.63, ["Neon|Fly|Ride"] = 3570, ["Mega|Fly|Ride"] = 12698.44}},
    ["rbxassetid://8070897995"] = {name = "Ice Golem", prices = {["default"] = 32.82, ["Fly"] = 71.43, ["Ride"] = 60.77, ["Fly|Ride"] = 65.63, ["Neon"] = 412.54, ["Neon|Ride"] = 414.75, ["Neon|Fly|Ride"] = 284.62, ["Mega|Fly|Ride"] = 995.6}},
    ["rbxassetid://128225904426926"] = {name = "Rose Dragon", prices = {["default"] = 155.73, ["Fly"] = 185.27, ["Ride"] = 164.07, ["Fly|Ride"] = 208.58, ["Neon"] = 639.72, ["Neon|Fly"] = 746.12, ["Neon|Ride"] = 684.33, ["Neon|Fly|Ride"] = 615.34, ["Mega|Fly|Ride"] = 3409.96}},
    ["rbxassetid://13883274830"] = {name = "Pirate Hermit Crab", prices = {["default"] = 26.25, ["Ride"] = 50.61, ["Fly|Ride"] = 71.44, ["Neon"] = 263.48, ["Neon|Ride"] = 251.58, ["Mega|Ride"] = 932.65, ["Mega|Fly|Ride"] = 995.6}},
    ["rbxassetid://95213400890066"] = {name = "Diamond Hummingbird", prices = {["default"] = 141.75, ["Ride"] = 569.22, ["Fly|Ride"] = 597.19, ["Neon"] = 1038.24, ["Neon|Fly|Ride"] = 1038.24, ["Mega|Fly|Ride"] = 4263.79}},
    ["rbxassetid://10453528102"] = {name = "Diamond Butterfly", prices = {["default"] = 1443.75, ["Fly"] = 2103.42, ["Ride"] = 1311.17, ["Fly|Ride"] = 1601.25, ["Mega|Fly|Ride"] = 31400.65}},
    ["rbxassetid://12778628650"] = {name = "Astronaut Gorilla", prices = {["default"] = 54.38, ["Ride"] = 54.38, ["Fly|Ride"] = 270.77, ["Neon"] = 284.81, ["Neon|Ride"] = 356.04, ["Mega"] = 1991.2, ["Mega|Ride"] = 2345.09, ["Mega|Fly|Ride"] = 1882.47}},
    ["rbxassetid://4708551306"] = {name = "Kangaroo", prices = {["default"] = 620.82, ["Fly"] = 675.93, ["Ride"] = 551.25, ["Fly|Ride"] = 537.59, ["Neon|Ride"] = 1555.18, ["Neon|Fly|Ride"] = 1109.07, ["Mega|Fly|Ride"] = 2623.69}},
    ["rbxassetid://9542440966"] = {name = "Capricorn", prices = {["default"] = 34.12, ["Fly"] = 50.11, ["Ride"] = 37.25, ["Fly|Ride"] = 87.75, ["Neon"] = 213.21, ["Neon|Ride"] = 513.45, ["Neon|Fly|Ride"] = 212.15, ["Mega|Fly|Ride"] = 911.39}},
    ["rbxassetid://9678195673"] = {name = "Ancient Dragon", prices = {["default"] = 2.1, ["Fly"] = 24.94, ["Ride"] = 16.74, ["Fly|Ride"] = 34.13, ["Neon"] = 15.63, ["Neon|Fly"] = 54.38, ["Neon|Ride"] = 36.26, ["Neon|Fly|Ride"] = 77.41, ["Mega"] = 141.1, ["Mega|Ride"] = 163.27, ["Mega|Fly|Ride"] = 212.42}},
    ["rbxassetid://132388343771587"] = {name = "Kelp Captain", prices = {["default"] = 52.5, ["Ride"] = 66.94, ["Fly|Ride"] = 252, ["Neon"] = 598.5, ["Neon|Ride"] = 525, ["Mega"] = 1398.97, ["Mega|Fly|Ride"] = 1384.67}},
    ["rbxassetid://15148532648"] = {name = "Werewolf", prices = {["default"] = 501.01, ["Fly"] = 899.07, ["Ride"] = 459.38, ["Fly|Ride"] = 488.57, ["Neon|Ride"] = 1606.4, ["Neon|Fly|Ride"] = 1378.13, ["Mega|Fly|Ride"] = 6253.89}},
    ["rbxassetid://86323568215409"] = {name = "Tortoiseshell Guinea Pig", prices = {["default"] = 483.36, ["Ride"] = 538.13, ["Fly|Ride"] = 747.75, ["Neon"] = 3554.94, ["Neon|Fly|Ride"] = 2842.89, ["Mega|Fly|Ride"] = 10785.22}},
    ["rbxassetid://5973019152"] = {name = "Robo Dog", prices = {["default"] = 7.88, ["Fly"] = 15.73, ["Ride"] = 19.2, ["Fly|Ride"] = 34.13, ["Neon"] = 144.98, ["Neon|Ride"] = 105.54, ["Neon|Fly|Ride"] = 127.93, ["Mega|Fly|Ride"] = 392.44}},
    ["rbxassetid://7734928470"] = {name = "Halloween Golden Mummy Cat", prices = {["default"] = 8.34, ["Ride"] = 22.65, ["Fly|Ride"] = 42.66, ["Neon"] = 100.27, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 426.39, ["Mega"] = 711, ["Mega|Ride"] = 456.24, ["Mega|Fly|Ride"] = 477.75}},
    ["rbxassetid://137429532189183"] = {name = "Fire Stallion", prices = {["default"] = 3.12, ["Ride"] = 17.16, ["Fly|Ride"] = 50.58, ["Neon"] = 17.04, ["Neon|Fly"] = 71.06, ["Neon|Ride"] = 36.26, ["Neon|Fly|Ride"] = 188.99, ["Mega"] = 109.89, ["Mega|Ride"] = 129.84, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://7215324578"] = {name = "Axolotl", prices = {["default"] = 31.5, ["Fly"] = 50.51, ["Ride"] = 35.43, ["Fly|Ride"] = 70.93, ["Neon"] = 311.28, ["Neon|Ride"] = 191.88, ["Neon|Fly|Ride"] = 203.34, ["Mega|Fly|Ride"] = 786.72}},
    ["rbxassetid://111805565268081"] = {name = "Black Widow", prices = {["default"] = 19.66, ["Ride"] = 28.35, ["Fly|Ride"] = 525, ["Neon"] = 258.23, ["Neon|Ride"] = 406.88, ["Neon|Fly|Ride"] = 695.63, ["Mega"] = 1398.97, ["Mega|Ride"] = 992.4, ["Mega|Fly|Ride"] = 1443.75}},
    ["rbxassetid://103653773461193"] = {name = "Sunglider", prices = {["default"] = 8.21, ["Fly"] = 52.5, ["Ride"] = 27.41, ["Fly|Ride"] = 84, ["Neon"] = 70.88, ["Neon|Fly"] = 97.94, ["Neon|Ride"] = 62.92, ["Neon|Fly|Ride"] = 171.39, ["Mega"] = 569.22, ["Mega|Ride"] = 190.32, ["Mega|Fly|Ride"] = 442.05}},
    ["rbxassetid://6498256069"] = {name = "Shark", prices = {["default"] = 26.21, ["Fly"] = 71.12, ["Ride"] = 34.01, ["Fly|Ride"] = 84, ["Neon"] = 185.07, ["Neon|Ride"] = 216.43, ["Neon|Fly|Ride"] = 216.57, ["Mega"] = 2100, ["Mega|Ride"] = 1212.44, ["Mega|Fly|Ride"] = 774.99}},
    ["rbxassetid://8663440945"] = {name = "Lunar Gold Tiger", prices = {["default"] = 2.61, ["Fly"] = 21.33, ["Ride"] = 15.15, ["Fly|Ride"] = 40.68, ["Neon"] = 17, ["Neon|Ride"] = 30.32, ["Neon|Fly|Ride"] = 87.94, ["Mega"] = 249.44, ["Mega|Ride"] = 466.33, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://94185217299816"] = {name = "Dracula Parrot", prices = {["default"] = 3.82, ["Fly"] = 18.38, ["Ride"] = 22.93, ["Fly|Ride"] = 46.64, ["Neon"] = 18.98, ["Neon|Fly"] = 156.23, ["Neon|Ride"] = 41.97, ["Neon|Fly|Ride"] = 144.38, ["Mega"] = 232.32, ["Mega|Fly"] = 1137.38, ["Mega|Ride"] = 172.97, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://4621220431"] = {name = "Golden Rat", prices = {["default"] = 25.44, ["Fly"] = 51.17, ["Ride"] = 41.22, ["Fly|Ride"] = 78.75, ["Neon"] = 360.94, ["Neon|Ride"] = 181.38, ["Neon|Fly|Ride"] = 203.44, ["Mega|Fly|Ride"] = 1076.25}},
    ["rbxassetid://11506045996"] = {name = "Strawberry Shortcake Bat Dragon", prices = {["default"] = 1666.88, ["Fly"] = 1575, ["Ride"] = 1461.81, ["Fly|Ride"] = 1236.38, ["Neon"] = 4819.41, ["Neon|Fly|Ride"] = 3089.64, ["Mega|Ride"] = 20694.01, ["Mega|Fly|Ride"] = 12792.86}},
    ["rbxassetid://11758583912"] = {name = "Winged Tiger", prices = {["default"] = 405.57, ["Fly"] = 537.21, ["Ride"] = 443.2, ["Fly|Ride"] = 406.48, ["Neon"] = 3109.19, ["Neon|Ride"] = 1706.25, ["Neon|Fly|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 7338.97}},
    ["rbxassetid://101160794933271"] = {name = "Matcha Cat", prices = {["default"] = 206.07, ["Ride"] = 262.49, ["Fly|Ride"] = 389.4, ["Neon"] = 838.91, ["Neon|Ride"] = 1137.38, ["Neon|Fly|Ride"] = 918.75, ["Mega|Fly|Ride"] = 4593.75}},
    ["rbxassetid://13892790514"] = {name = "Urban Egg", prices = {["default"] = 37.26}},
    ["rbxassetid://13104109574"] = {name = "Spinosaurus", prices = {["default"] = 22.16, ["Fly"] = 65.63, ["Ride"] = 31.22, ["Fly|Ride"] = 76.11, ["Neon|Ride"] = 426.39, ["Neon|Fly|Ride"] = 418.98, ["Mega"] = 1296.2, ["Mega|Fly|Ride"] = 1231.12}},
    ["rbxassetid://4115248712"] = {name = "Shadow Dragon", prices = {["default"] = 29846.4, ["Fly"] = 20998.69, ["Ride"] = 34781.25, ["Fly|Ride"] = 13781.25, ["Neon|Fly|Ride"] = 36748.69, ["Mega|Fly|Ride"] = 89250}},
    ["rbxassetid://71457697470071"] = {name = "Arctic Dusk Dragon", prices = {["default"] = 164.07, ["Fly"] = 284.55, ["Ride"] = 196.88, ["Fly|Ride"] = 263.82, ["Neon"] = 719.53, ["Neon|Fly"] = 1098.2, ["Neon|Ride"] = 593.25, ["Neon|Fly|Ride"] = 563.06, ["Mega"] = 3908.83, ["Mega|Ride"] = 3554.94, ["Mega|Fly|Ride"] = 2021.25}},
    ["rbxassetid://8566683457"] = {name = "Giant Gold Scarab", prices = {["default"] = 262.5, ["Ride"] = 355.95, ["Fly|Ride"] = 262.5, ["Neon|Fly|Ride"] = 1710.22}},
    ["rbxassetid://16116063171"] = {name = "Rainbow Dragon", prices = {["default"] = 99.65, ["Fly"] = 426.29, ["Ride"] = 123.46, ["Fly|Ride"] = 199.01, ["Neon"] = 483.95, ["Neon|Ride"] = 312.37, ["Neon|Fly|Ride"] = 532.98, ["Mega"] = 1961.35, ["Mega|Fly|Ride"] = 2104.71}},
    ["rbxassetid://9938967130"] = {name = "Black Chow-Chow", prices = {["default"] = 10.5, ["Fly"] = 57.56, ["Ride"] = 27.57, ["Fly|Ride"] = 84.23, ["Neon"] = 100.17, ["Neon|Ride"] = 113.92, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 622.13, ["Mega|Fly|Ride"] = 501.38}},
    ["rbxassetid://116467943923352"] = {name = "Haetae", prices = {["default"] = 3929.51, ["Ride"] = 3281.25, ["Fly|Ride"] = 3675, ["Neon|Ride"] = 13217.7, ["Neon|Fly|Ride"] = 9843.75}},
    ["rbxassetid://6531232495"] = {name = "Peacock", prices = {["default"] = 18.93, ["Fly"] = 56.44, ["Ride"] = 26.1, ["Fly|Ride"] = 44.86, ["Neon"] = 439.19, ["Neon|Ride"] = 114.07, ["Neon|Fly|Ride"] = 150.94, ["Mega|Fly|Ride"] = 564.38}},
    ["rbxassetid://12557346746"] = {name = "Naga Dragon", prices = {["default"] = 18.69, ["Fly"] = 53.64, ["Ride"] = 38.38, ["Fly|Ride"] = 94.5, ["Neon|Ride"] = 202.86, ["Neon|Fly|Ride"] = 254.92, ["Mega|Fly|Ride"] = 1398.97}},
    ["rbxassetid://127697654557674"] = {name = "Candicorn", prices = {["default"] = 459.38, ["Ride"] = 520.49, ["Fly|Ride"] = 616.88, ["Neon"] = 1469.48, ["Neon|Ride"] = 1375.39, ["Neon|Fly|Ride"] = 1312.5, ["Mega|Ride"] = 5823.26, ["Mega|Fly|Ride"] = 3858.75}},
    ["rbxassetid://4281674580"] = {name = "King Bee", prices = {["default"] = 9.01, ["Fly"] = 23.12, ["Ride"] = 21.04, ["Fly|Ride"] = 35.44, ["Neon"] = 102.35, ["Neon|Ride"] = 101.29, ["Neon|Fly|Ride"] = 104.87, ["Mega"] = 477.57, ["Mega|Fly|Ride"] = 464.01}},
    ["rbxassetid://17822543288"] = {name = "Blue Betta Fish", prices = {["default"] = 6.56, ["Ride"] = 49.05, ["Fly|Ride"] = 49.05, ["Neon"] = 79.96, ["Neon|Ride"] = 111.57, ["Mega|Fly|Ride"] = 840}},
    ["rbxassetid://102300026415493"] = {name = "Moose Calf", prices = {["default"] = 91.77, ["Ride"] = 124.68, ["Fly|Ride"] = 165.38, ["Neon"] = 652.85, ["Neon|Ride"] = 711, ["Neon|Fly|Ride"] = 577.5, ["Mega|Fly|Ride"] = 1989.06}},
    ["rbxassetid://78419574214060"] = {name = "Christmas Spirit", prices = {["default"] = 18.36, ["Fly"] = 85.28, ["Ride"] = 71.99, ["Fly|Ride"] = 142.73, ["Neon"] = 85.61, ["Neon|Ride"] = 93.35, ["Neon|Fly|Ride"] = 156.23, ["Mega"] = 242.02, ["Mega|Fly"] = 523.69, ["Mega|Ride"] = 216.57, ["Mega|Fly|Ride"] = 347.82}},
    ["rbxassetid://130642623661179"] = {name = "Cryptid", prices = {["default"] = 3875.42, ["Ride"] = 3648.75, ["Fly|Ride"] = 3209.07, ["Neon"] = 10659.44, ["Neon|Ride"] = 11512.19, ["Neon|Fly|Ride"] = 8203.13, ["Mega"] = 63956.55, ["Mega|Fly|Ride"] = 37306.92}},
    ["rbxassetid://101130894252942"] = {name = "Peach Owl", prices = {["default"] = 39.34, ["Fly"] = 209.79, ["Ride"] = 44.63, ["Fly|Ride"] = 83.15, ["Neon"] = 154.54, ["Neon|Ride"] = 223.13, ["Neon|Fly|Ride"] = 313.95, ["Mega|Fly|Ride"] = 852.77}},
    ["rbxassetid://4440866649"] = {name = "Owl", prices = {["default"] = 5642.44, ["Fly"] = 6562.5, ["Ride"] = 7817.64, ["Fly|Ride"] = 6125.44, ["Neon|Fly|Ride"] = 14030.63, ["Mega|Fly|Ride"] = 61541.12}},
    ["rbxassetid://6836687169"] = {name = "Golden Griffin", prices = {["default"] = 2.1, ["Fly"] = 16.84, ["Ride"] = 13, ["Fly|Ride"] = 31.79, ["Neon"] = 20.37, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 28.77, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 153.5, ["Mega|Ride"] = 164.17, ["Mega|Fly|Ride"] = 242.82}},
    ["rbxassetid://76198828333546"] = {name = "Hippogriff", prices = {["default"] = 17.07, ["Fly"] = 19.69, ["Ride"] = 21.19, ["Fly|Ride"] = 48.57, ["Neon|Fly"] = 421.07, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 177.09, ["Mega|Ride"] = 1296.11, ["Mega|Fly|Ride"] = 911.39}},
    ["rbxassetid://112567270488274"] = {name = "Crystal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://10695038557"] = {name = "Maneki-Neko", prices = {["default"] = 7.87, ["Ride"] = 27.72, ["Fly|Ride"] = 91.88, ["Neon"] = 99.3, ["Neon|Ride"] = 192.94, ["Neon|Fly|Ride"] = 194.2, ["Mega|Ride"] = 745.11, ["Mega|Fly|Ride"] = 748.13}},
    ["rbxassetid://16911441596"] = {name = "Royal Capuchin Monkey", prices = {["default"] = 31.76, ["Fly"] = 112.98, ["Ride"] = 40.69, ["Fly|Ride"] = 61.69, ["Neon"] = 105, ["Neon|Ride"] = 163.23, ["Neon|Fly|Ride"] = 129.94, ["Mega"] = 735, ["Mega|Ride"] = 1705.52, ["Mega|Fly|Ride"] = 584.07}},
    ["rbxassetid://6963387165"] = {name = "Cobra", prices = {["default"] = 10.49, ["Fly"] = 18.14, ["Ride"] = 17.57, ["Fly|Ride"] = 32.82, ["Neon"] = 115.82, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 118.12, ["Mega"] = 1138.44, ["Mega|Fly|Ride"] = 622.55}},
    ["rbxassetid://3409444171"] = {name = "Safari Egg", prices = {["default"] = 7875}},
    ["rbxassetid://3743740864"] = {name = "Jungle Egg", prices = {["default"] = 2623.69}},
    ["rbxassetid://10321884333"] = {name = "Japan Egg", prices = {["default"] = 19.67}},
    ["rbxassetid://11109117895"] = {name = "Diamond Amazon", prices = {["default"] = 151.59, ["Fly"] = 327.18, ["Ride"] = 199.29, ["Fly|Ride"] = 211.32, ["Neon|Ride"] = 1778, ["Neon|Fly|Ride"] = 2623.69}},
    ["rbxassetid://102144672439627"] = {name = "Berry Cool Cube", prices = {["default"] = 15.72, ["Fly"] = 132.16, ["Ride"] = 42, ["Fly|Ride"] = 98.44, ["Neon"] = 118.37, ["Neon|Ride"] = 170.57, ["Neon|Fly|Ride"] = 207.38, ["Mega"] = 520.2, ["Mega|Ride"] = 472.5, ["Mega|Fly|Ride"] = 485.63}},
    ["rbxassetid://17183502626"] = {name = "Garden Egg", prices = {["default"] = 10.39}},
    ["rbxassetid://16722909609"] = {name = "Striped Eggy", prices = {["default"] = 4.23, ["Ride"] = 26.25, ["Neon"] = 262.5, ["Neon|Ride"] = 249.38, ["Mega"] = 1050, ["Mega|Fly|Ride"] = 852.77}},
    ["rbxassetid://4440866155"] = {name = "Farm Egg", prices = {["default"] = 2336.25}},
    ["rbxassetid://88361277330582"] = {name = "Naughty Mistletroll", prices = {["default"] = 112.87, ["Ride"] = 142.91, ["Fly|Ride"] = 257.25, ["Neon"] = 706.13, ["Neon|Ride"] = 656.13, ["Neon|Fly|Ride"] = 735.51, ["Mega|Fly|Ride"] = 1444.37}},
    ["rbxassetid://12778919221"] = {name = "Yule Log Dog", prices = {["default"] = 74.82, ["Ride"] = 108.94, ["Fly|Ride"] = 353.91, ["Neon"] = 392.44, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 590.63, ["Mega|Ride"] = 1137.38, ["Mega|Fly|Ride"] = 1108.59}},
    ["rbxassetid://13104112588"] = {name = "Owlbear", prices = {["default"] = 131.25, ["Ride"] = 186.55, ["Fly|Ride"] = 250.51, ["Neon"] = 820.32, ["Neon|Ride"] = 954.03, ["Neon|Fly|Ride"] = 782.25, ["Mega|Fly|Ride"] = 2821.88}},
    ["rbxassetid://11192035130"] = {name = "Undead Jousting Horse", prices = {["default"] = 918.75, ["Fly"] = 2557.67, ["Ride"] = 1036.88, ["Fly|Ride"] = 1050, ["Neon"] = 5401.14, ["Neon|Fly|Ride"] = 3412.5, ["Mega|Fly|Ride"] = 21317.8}},
    ["rbxassetid://106575933009346"] = {name = "Fairytale Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://96044273915258"] = {name = "Endangered Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://129993159377616"] = {name = "Peahen", prices = {["default"] = 14.3, ["Fly"] = 101.41, ["Ride"] = 32.82, ["Fly|Ride"] = 86.63, ["Neon"] = 72.19, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 156.27, ["Mega"] = 932.65, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 596.95}},
    ["rbxassetid://12732812236"] = {name = "Tio De Nadal", prices = {["default"] = 391.13, ["Fly"] = 2100, ["Ride"] = 341.25, ["Fly|Ride"] = 623.44, ["Neon"] = 2515.65, ["Neon|Ride"] = 1706.25, ["Neon|Fly|Ride"] = 4041.81, ["Mega|Fly|Ride"] = 9949.52}},
    ["rbxassetid://13936755787"] = {name = "Wrapped Doll", prices = {["default"] = 43.3}},
    ["rbxassetid://136441478335419"] = {name = "Emberlight", prices = {["default"] = 9.75, ["Fly"] = 144.38, ["Ride"] = 33.81, ["Fly|Ride"] = 139.91, ["Neon"] = 49.53, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 497.81, ["Mega"] = 369.9, ["Mega|Ride"] = 418.69, ["Mega|Fly|Ride"] = 458.07}},
    ["rbxassetid://17120184484"] = {name = "Rosy Maple Moth", prices = {["default"] = 8.23, ["Fly"] = 349.67, ["Ride"] = 23.33, ["Fly|Ride"] = 71.44, ["Neon"] = 49.05, ["Neon|Ride"] = 42.66, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 269.07, ["Mega|Ride"] = 383.75, ["Mega|Fly|Ride"] = 616.88}},
    ["rbxassetid://15932251755"] = {name = "Royal Desert Egg", prices = {["default"] = 66.07}},
    ["rbxassetid://8143039289"] = {name = "Golden Walrus", prices = {["default"] = 30.19, ["Ride"] = 20.57, ["Fly|Ride"] = 45.94, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 223.84, ["Mega"] = 826.12, ["Mega|Ride"] = 1208.79, ["Mega|Fly|Ride"] = 1170.42}},
    ["rbxassetid://12187391973"] = {name = "Firefly", prices = {["default"] = 26.25, ["Fly"] = 26.23, ["Ride"] = 37.37, ["Fly|Ride"] = 40.36, ["Neon|Fly"] = 242.5, ["Neon|Ride"] = 252, ["Neon|Fly|Ride"] = 229.69, ["Mega"] = 1393.2, ["Mega|Ride"] = 971.1, ["Mega|Fly|Ride"] = 721.88}},
    ["rbxassetid://3743647944"] = {name = "Parrot", prices = {["default"] = 5196.45, ["Fly"] = 12993.75, ["Ride"] = 5626.05, ["Fly|Ride"] = 4961.15, ["Neon|Fly|Ride"] = 9624.57, ["Mega|Fly|Ride"] = 35437.5}},
    ["rbxassetid://128454622445076"] = {name = "Dimension Drifter", prices = {["default"] = 7.65, ["Fly"] = 42.47, ["Ride"] = 26.25, ["Fly|Ride"] = 73.43, ["Neon"] = 46.64, ["Neon|Fly"] = 137.58, ["Neon|Ride"] = 67.17, ["Neon|Fly|Ride"] = 142.86, ["Mega"] = 281.43, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 382.65}},
    ["rbxassetid://15931761708"] = {name = "Desert Egg", prices = {["default"] = 22.05}},
    ["rbxassetid://17747001377"] = {name = "Majestic Pony", prices = {["default"] = 94.5, ["Fly"] = 377.27, ["Ride"] = 140.43, ["Fly|Ride"] = 270.77, ["Neon"] = 417.38, ["Neon|Ride"] = 343.79, ["Neon|Fly|Ride"] = 569.22, ["Mega|Fly|Ride"] = 1299.38}},
    ["rbxassetid://94487786469241"] = {name = "Vanilla Penguin", prices = {["default"] = 52.36, ["Fly"] = 183.75, ["Ride"] = 75.15, ["Fly|Ride"] = 190.82, ["Neon"] = 253.71, ["Neon|Fly"] = 270.77, ["Neon|Ride"] = 295.32, ["Neon|Fly|Ride"] = 318.73, ["Mega"] = 1123.52, ["Mega|Ride"] = 1136.31, ["Mega|Fly|Ride"] = 1023.75}},
    ["rbxassetid://6498256211"] = {name = "Octopus", prices = {["default"] = 16.94, ["Fly"] = 63.39, ["Ride"] = 24.44, ["Fly|Ride"] = 71.43, ["Neon"] = 142.86, ["Neon|Ride"] = 84.62, ["Neon|Fly|Ride"] = 169.51, ["Mega|Fly|Ride"] = 484.32}},
    ["rbxassetid://110654583245787"] = {name = "Sea Turtle", prices = {["default"] = 4.61, ["Fly"] = 31.44, ["Ride"] = 19.45, ["Fly|Ride"] = 64.11, ["Neon"] = 18.35, ["Neon|Ride"] = 37.38, ["Neon|Fly|Ride"] = 105.51, ["Mega"] = 110.94, ["Mega|Fly"] = 918.75, ["Mega|Ride"] = 173.78, ["Mega|Fly|Ride"] = 216.57}},
    ["rbxassetid://8596147681"] = {name = "Squid", prices = {["default"] = 7.8, ["Fly"] = 127.89, ["Ride"] = 24.2, ["Fly|Ride"] = 68.69, ["Neon"] = 68.25, ["Neon|Ride"] = 63.88, ["Neon|Fly|Ride"] = 129.84, ["Mega"] = 315, ["Mega|Ride"] = 395.79, ["Mega|Fly|Ride"] = 502.2}},
    ["rbxassetid://9226723356"] = {name = "Winged Horse", prices = {["default"] = 14.12, ["Fly"] = 21.63, ["Ride"] = 18.38, ["Fly|Ride"] = 39.37, ["Neon"] = 155.74, ["Neon|Fly"] = 170.57, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 112.69, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://4733386633"] = {name = "Aussie Egg", prices = {["default"] = 212.42}},
    ["rbxassetid://121951206021245"] = {name = "Kiwi Kiwi", prices = {["default"] = 11.74, ["Ride"] = 91.49, ["Neon"] = 87.94, ["Mega"] = 654.5, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://9602676771"] = {name = "Diamond Albatross", prices = {["default"] = 115.77, ["Ride"] = 133.33, ["Fly|Ride"] = 361.67}},
    ["rbxassetid://79965389436178"] = {name = "Sushi Penguin", prices = {["default"] = 40.09, ["Fly"] = 81.21, ["Ride"] = 72.95, ["Fly|Ride"] = 131.25, ["Neon"] = 151.44, ["Neon|Ride"] = 311.28, ["Neon|Fly|Ride"] = 391.91, ["Mega"] = 981.37, ["Mega|Ride"] = 1134.18, ["Mega|Fly|Ride"] = 838.26}},
    ["rbxassetid://126930507653265"] = {name = "Grim Dragon", prices = {["default"] = 616.88, ["Fly"] = 731.07, ["Ride"] = 651.05, ["Fly|Ride"] = 675.94, ["Neon"] = 2025.3, ["Neon|Ride"] = 2100, ["Neon|Fly|Ride"] = 1771.88, ["Mega|Fly|Ride"] = 7259.15}},
    ["rbxassetid://87328715505907"] = {name = "Silverback Gorilla", prices = {["default"] = 177.18, ["Ride"] = 196.88, ["Fly|Ride"] = 251.99, ["Neon"] = 697.15, ["Neon|Fly"] = 1383.82, ["Neon|Ride"] = 1017.06, ["Neon|Fly|Ride"] = 1251.43, ["Mega"] = 3554.94, ["Mega|Fly|Ride"] = 4833.01}},
    ["rbxassetid://12733311267"] = {name = "Fool Egg", prices = {["default"] = 79.2}},
    ["rbxassetid://139472202653768"] = {name = "Admin Abuse Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://8938702589"] = {name = "Hawk", prices = {["default"] = 8.9, ["Fly"] = 22.97, ["Ride"] = 21.33, ["Fly|Ride"] = 32.82, ["Neon"] = 79.96, ["Neon|Ride"] = 105.54, ["Neon|Fly|Ride"] = 124.69, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 379.32}},
    ["rbxassetid://8938703243"] = {name = "Fallow Deer", prices = {["default"] = 314.69, ["Fly"] = 629.37, ["Ride"] = 322.88, ["Fly|Ride"] = 404.25, ["Neon"] = 1176.81, ["Neon|Ride"] = 1048.95, ["Neon|Fly|Ride"] = 985.99, ["Mega|Fly|Ride"] = 4081.88}},
    ["rbxassetid://4822753124"] = {name = "Diamond Egg", prices = {["default"] = 10.48}},
    ["rbxassetid://114823420678686"] = {name = "Dragonfruit Fox", prices = {["default"] = 62.85, ["Fly"] = 142.83, ["Ride"] = 105, ["Fly|Ride"] = 183.74, ["Neon"] = 410.8, ["Neon|Ride"] = 390.74, ["Neon|Fly|Ride"] = 519.75, ["Mega"] = 1807.85, ["Mega|Fly|Ride"] = 1582.92}},
    ["rbxassetid://102844319137806"] = {name = "Pineapple Owl", prices = {["default"] = 104.83, ["Ride"] = 112.88, ["Fly|Ride"] = 281.43, ["Neon|Ride"] = 997.5, ["Neon|Fly|Ride"] = 1137.38}},
    ["rbxassetid://82296650763619"] = {name = "Angus Bull", prices = {["default"] = 5.65, ["Ride"] = 33.06, ["Fly|Ride"] = 70.22, ["Neon"] = 36.86, ["Neon|Ride"] = 44.31, ["Neon|Fly|Ride"] = 170.57, ["Mega"] = 240.19, ["Mega|Ride"] = 422, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://12917347755"] = {name = "Sunrise Duckling", prices = {["default"] = 11.82, ["Fly"] = 23.63, ["Ride"] = 23.33, ["Fly|Ride"] = 93.28, ["Neon"] = 142.86, ["Neon|Ride"] = 141.39, ["Neon|Fly|Ride"] = 190.32, ["Mega"] = 412.54, ["Mega|Ride"] = 569.22, ["Mega|Fly|Ride"] = 619.04}},
    ["rbxassetid://139217275750567"] = {name = "Winter Buck", prices = {["default"] = 10.5, ["Ride"] = 51.57, ["Fly|Ride"] = 144.38, ["Neon"] = 105, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 328.13, ["Mega|Ride"] = 364.53, ["Mega|Fly|Ride"] = 537.25}},
    ["rbxassetid://114331718573822"] = {name = "Mochi Meow", prices = {["default"] = 3.92, ["Fly"] = 71.11, ["Ride"] = 28.6, ["Fly|Ride"] = 104.92, ["Neon"] = 17.04, ["Neon|Fly"] = 100.22, ["Neon|Ride"] = 41.97, ["Neon|Fly|Ride"] = 119.11, ["Mega"] = 104.21, ["Mega|Fly"] = 189, ["Mega|Ride"] = 141.18, ["Mega|Fly|Ride"] = 255.85}},
    ["rbxassetid://112560568221286"] = {name = "Strawberry Penguin", prices = {["default"] = 275.52, ["Fly"] = 426.29, ["Ride"] = 262.5, ["Fly|Ride"] = 357, ["Neon"] = 1718.32, ["Neon|Ride"] = 1705.52, ["Neon|Fly|Ride"] = 1836.19, ["Mega|Fly|Ride"] = 5969.3}},
    ["rbxassetid://116818749091454"] = {name = "Dango Penguins", prices = {["default"] = 59.07, ["Fly"] = 1050, ["Ride"] = 97.13, ["Fly|Ride"] = 183.58, ["Neon"] = 341.25, ["Neon|Ride"] = 393.74, ["Neon|Fly|Ride"] = 616.88, ["Mega"] = 1592.53, ["Mega|Ride"] = 1635.17, ["Mega|Fly|Ride"] = 1400.83}},
    ["rbxassetid://12480100169"] = {name = "Tree Kangaroo", prices = {["default"] = 65.58, ["Ride"] = 57.75, ["Fly|Ride"] = 131.12, ["Neon"] = 540.45, ["Neon|Ride"] = 362.44, ["Neon|Fly|Ride"] = 388.5, ["Mega|Ride"] = 1659, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://75106733244906"] = {name = "Golden Hummingbird", prices = {["default"] = 19.26, ["Fly"] = 52.5, ["Ride"] = 50.96, ["Fly|Ride"] = 114.07, ["Neon|Ride"] = 592.24, ["Neon|Fly|Ride"] = 481.83, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://76354526914534"] = {name = "Frostclaw", prices = {["default"] = 20.93, ["Ride"] = 44.31, ["Fly|Ride"] = 84.92, ["Neon"] = 95.28, ["Neon|Ride"] = 87.94, ["Neon|Fly|Ride"] = 232.32, ["Mega"] = 353.06, ["Mega|Fly"] = 525, ["Mega|Ride"] = 381.9, ["Mega|Fly|Ride"] = 489.98}},
    ["rbxassetid://121712578077668"] = {name = "Blue Whale", prices = {["default"] = 2.37, ["Fly"] = 54.37, ["Ride"] = 19.66, ["Fly|Ride"] = 43.56, ["Neon"] = 15.68, ["Neon|Ride"] = 37.32, ["Neon|Fly|Ride"] = 124.68, ["Mega"] = 107.63, ["Mega|Ride"] = 142.57, ["Mega|Fly|Ride"] = 215.25}},
    ["rbxassetid://76035105070441"] = {name = "Fairy Bat Dragon", prices = {["default"] = 708.75, ["Fly"] = 748.13, ["Ride"] = 721.88, ["Fly|Ride"] = 761.25, ["Neon"] = 3031.07, ["Neon|Ride"] = 2274.72, ["Neon|Fly|Ride"] = 2086.88, ["Mega|Fly|Ride"] = 6562.5}},
    ["rbxassetid://105346917979221"] = {name = "Aurora Fox", prices = {["default"] = 195.57, ["Fly"] = 498.85, ["Ride"] = 187.69, ["Fly|Ride"] = 196.88, ["Neon"] = 826.88, ["Neon|Ride"] = 895.4, ["Neon|Fly|Ride"] = 813.75, ["Mega"] = 10659.44, ["Mega|Ride"] = 5907.08, ["Mega|Fly|Ride"] = 2100}},
    ["rbxassetid://120475294381736"] = {name = "Glormy Hound", prices = {["default"] = 78.73, ["Fly"] = 127.89, ["Ride"] = 118.13, ["Fly|Ride"] = 168.44, ["Neon"] = 307.79, ["Neon|Ride"] = 275.63, ["Neon|Fly|Ride"] = 356.04, ["Mega"] = 1640.63, ["Mega|Ride"] = 1563.76, ["Mega|Fly|Ride"] = 1530.71}},
    ["rbxassetid://15570696642"] = {name = "Glacier Kitsune", prices = {["default"] = 159.58, ["Fly"] = 227.07, ["Ride"] = 157.5, ["Fly|Ride"] = 199.35, ["Neon"] = 782.42, ["Neon|Ride"] = 699.41, ["Neon|Fly|Ride"] = 570.94, ["Mega"] = 10659.44, ["Mega|Fly|Ride"] = 2483.65}},
    ["rbxassetid://16548792521"] = {name = "Golden Hamster", prices = {["default"] = 15.65, ["Ride"] = 23.62, ["Fly|Ride"] = 52.5, ["Neon"] = 157.5, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 213.21, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 774.38}},
    ["rbxassetid://12935498875"] = {name = "Field Mouse", prices = {["default"] = 196.87, ["Ride"] = 236.25, ["Fly|Ride"] = 426.39, ["Neon"] = 1222.66, ["Neon|Ride"] = 1171.49, ["Neon|Fly|Ride"] = 1050, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 3150}},
    ["rbxassetid://16548793509"] = {name = "Diamond Hamster", prices = {["default"] = 70.73, ["Ride"] = 95.19, ["Fly|Ride"] = 157.49, ["Neon|Ride"] = 483.82, ["Neon|Fly|Ride"] = 497.81}},
    ["rbxassetid://78823655016197"] = {name = "Jekyll Hydra", prices = {["default"] = 1260, ["Ride"] = 1286.31, ["Fly|Ride"] = 1023.75, ["Neon"] = 13125, ["Neon|Ride"] = 3837.41, ["Neon|Fly|Ride"] = 4406.62, ["Mega"] = 51165.26, ["Mega|Fly|Ride"] = 19897.97}},
    ["rbxassetid://96735424372947"] = {name = "Glormy Dolphin", prices = {["default"] = 7.85, ["Fly"] = 26.25, ["Ride"] = 26.1, ["Fly|Ride"] = 78.64, ["Neon"] = 34.12, ["Neon|Fly"] = 106.61, ["Neon|Ride"] = 51.19, ["Neon|Fly|Ride"] = 149.26, ["Mega"] = 231.15, ["Mega|Ride"] = 261.19, ["Mega|Fly|Ride"] = 357}},
    ["rbxassetid://16898331554"] = {name = "Princess Capuchin Monkey", prices = {["default"] = 37.36, ["Ride"] = 53.08, ["Fly|Ride"] = 284.62, ["Neon"] = 315, ["Neon|Ride"] = 196.75, ["Neon|Fly|Ride"] = 334.69, ["Mega"] = 954.03, ["Mega|Ride"] = 936.98, ["Mega|Fly|Ride"] = 959.37}},
    ["rbxassetid://4315743450"] = {name = "Queen Bee", prices = {["default"] = 62.43, ["Fly"] = 76.13, ["Ride"] = 51.19, ["Fly|Ride"] = 65.73, ["Neon|Ride"] = 383.75, ["Neon|Fly|Ride"] = 328.13, ["Mega|Fly|Ride"] = 1401.62}},
    ["rbxassetid://5067924789"] = {name = "Monkey King", prices = {["default"] = 2706.98, ["Ride"] = 734.99, ["Fly|Ride"] = 782.25, ["Neon|Fly|Ride"] = 3730.56, ["Mega|Fly|Ride"] = 15750}},
    ["rbxassetid://10284283561"] = {name = "Black-Chested Pheasant", prices = {["default"] = 364.88, ["Fly"] = 426.29, ["Ride"] = 451.98, ["Fly|Ride"] = 284.61, ["Neon|Ride"] = 1705.52, ["Neon|Fly|Ride"] = 1260, ["Mega|Fly|Ride"] = 8549.94}},
    ["rbxassetid://15504845135"] = {name = "Candy Hare", prices = {["default"] = 86.63, ["Fly"] = 209.84, ["Ride"] = 124.76, ["Fly|Ride"] = 198.18, ["Neon"] = 426.39, ["Neon|Ride"] = 421.32, ["Neon|Fly|Ride"] = 471.19, ["Mega"] = 2022.78, ["Mega|Ride"] = 4262.71, ["Mega|Fly|Ride"] = 1998.89}},
    ["rbxassetid://11758575657"] = {name = "Lunar Moon Bear", prices = {["default"] = 7.01, ["Fly"] = 71.43, ["Ride"] = 18.47, ["Fly|Ride"] = 65.63, ["Neon"] = 90.95, ["Neon|Ride"] = 92.69, ["Neon|Fly|Ride"] = 142.74, ["Mega"] = 695.63, ["Mega|Ride"] = 508.59, ["Mega|Fly|Ride"] = 782.42}},
    ["rbxassetid://10318105392"] = {name = "Green Butterfly", prices = {["default"] = 31.17, ["Fly"] = 57.11, ["Ride"] = 41.97, ["Fly|Ride"] = 68.25, ["Neon"] = 210, ["Neon|Fly"] = 284.62, ["Neon|Ride"] = 175.77, ["Neon|Fly|Ride"] = 217.47, ["Mega"] = 763.24, ["Mega|Ride"] = 1215.19, ["Mega|Fly|Ride"] = 852.77}},
    ["rbxassetid://84813815094145"] = {name = "Mermicorn", prices = {["default"] = 728.44, ["Ride"] = 695.63, ["Fly|Ride"] = 852.92, ["Neon|Ride"] = 2940, ["Neon|Fly|Ride"] = 2821.7, ["Mega|Fly|Ride"] = 12791.33}},
    ["rbxassetid://4507163112"] = {name = "Christmas Egg", prices = {["default"] = 716.63}},
    ["rbxassetid://14689005829"] = {name = "Blazing Lion", prices = {["default"] = 3018.75, ["Ride"] = 3018.75, ["Fly|Ride"] = 3018.74, ["Neon|Ride"] = 30550.99, ["Neon|Fly|Ride"] = 14213.29, ["Mega|Fly|Ride"] = 90961.14}},
    ["rbxassetid://123647431892215"] = {name = "Hero Gibbon", prices = {["default"] = 149.52, ["Fly"] = 142.28, ["Ride"] = 426.39, ["Fly|Ride"] = 380.63, ["Neon"] = 851.82, ["Neon|Ride"] = 1137.38, ["Neon|Fly|Ride"] = 840, ["Mega"] = 5969.3, ["Mega|Fly|Ride"] = 3404.64}},
    ["rbxassetid://106457467498193"] = {name = "Scorching Kaijunior", prices = {["default"] = 45.94, ["Ride"] = 122.07, ["Fly|Ride"] = 157.5, ["Neon"] = 995.6, ["Neon|Ride"] = 466.33, ["Neon|Fly|Ride"] = 393.75, ["Mega|Ride"] = 2129.77, ["Mega|Fly|Ride"] = 3269.25}},
    ["rbxassetid://10926054030"] = {name = "Chimera", prices = {["default"] = 9.7, ["Fly"] = 131.25, ["Ride"] = 26.24, ["Fly|Ride"] = 45.94, ["Neon"] = 68.23, ["Neon|Fly"] = 328.13, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 142.77, ["Mega"] = 569.22, ["Mega|Ride"] = 622.55, ["Mega|Fly|Ride"] = 622.13}},
    ["rbxassetid://9490242683"] = {name = "Golden King Penguin", prices = {["default"] = 15.91, ["Fly"] = 39.38, ["Ride"] = 23.63, ["Fly|Ride"] = 39.38, ["Neon"] = 426.39, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 284.62, ["Mega"] = 1312.5, ["Mega|Ride"] = 682.22, ["Mega|Fly|Ride"] = 724.86}},
    ["rbxassetid://17119623510"] = {name = "Mushroom Friend", prices = {["default"] = 14.44, ["Fly"] = 28.79, ["Ride"] = 31.5, ["Fly|Ride"] = 104.9, ["Neon"] = 126.86, ["Neon|Ride"] = 120.47, ["Neon|Fly|Ride"] = 137.62, ["Mega|Ride"] = 379.32, ["Mega|Fly|Ride"] = 615.69}},
    ["rbxassetid://17174656536"] = {name = "Golden Tortoise Beetle", prices = {["default"] = 3.94, ["Ride"] = 27.74, ["Fly|Ride"] = 71.44, ["Neon"] = 32.82, ["Neon|Ride"] = 42.42, ["Neon|Fly|Ride"] = 155.97, ["Mega"] = 210, ["Mega|Fly|Ride"] = 311.28}},
    ["rbxassetid://84310117840681"] = {name = "Super Saru", prices = {["default"] = 16.79, ["Ride"] = 32.12, ["Fly|Ride"] = 72.19, ["Neon"] = 202.86, ["Neon|Ride"] = 139.12, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 656.25, ["Mega|Ride"] = 715.83, ["Mega|Fly|Ride"] = 746.18}},
    ["rbxassetid://77177643028234"] = {name = "Phantom Dragon", prices = {["default"] = 195.38, ["Fly"] = 269.07, ["Ride"] = 200.84, ["Fly|Ride"] = 262.4, ["Neon"] = 796.27, ["Neon|Ride"] = 681.19, ["Neon|Fly|Ride"] = 721.88, ["Mega"] = 5685.75, ["Mega|Ride"] = 4263.79, ["Mega|Fly|Ride"] = 3325.75}},
    ["rbxassetid://6245080265"] = {name = "Metal Ox", prices = {["default"] = 2.37, ["Fly"] = 14.96, ["Ride"] = 11.67, ["Fly|Ride"] = 23.63, ["Neon"] = 20.43, ["Neon|Fly"] = 85.3, ["Neon|Ride"] = 28.81, ["Neon|Fly|Ride"] = 69.24, ["Mega"] = 200.42, ["Mega|Ride"] = 197.03, ["Mega|Fly|Ride"] = 170.57}},
    ["rbxassetid://3181728194"] = {name = "Unicorn", prices = {["default"] = 26.17, ["Fly"] = 107.26, ["Ride"] = 49.85, ["Fly|Ride"] = 97.19, ["Neon"] = 168.25, ["Neon|Ride"] = 133.88, ["Neon|Fly|Ride"] = 216.57, ["Mega"] = 499.07, ["Mega|Ride"] = 543.11, ["Mega|Fly|Ride"] = 492.19}},
    ["rbxassetid://4708551322"] = {name = "Turtle", prices = {["default"] = 656.23, ["Ride"] = 680.51, ["Fly|Ride"] = 701.49, ["Neon|Ride"] = 1786.32, ["Neon|Fly|Ride"] = 1433.83, ["Mega|Fly|Ride"] = 3543.75}},
    ["rbxassetid://5721844281"] = {name = "T-Rex", prices = {["default"] = 26.23, ["Fly"] = 74.01, ["Ride"] = 28.55, ["Fly|Ride"] = 66.94, ["Neon"] = 213.21, ["Neon|Fly"] = 466.33, ["Neon|Ride"] = 144.38, ["Neon|Fly|Ride"] = 191.63, ["Mega"] = 1575, ["Mega|Fly|Ride"] = 643}},
    ["rbxassetid://16127039676"] = {name = "Midnight Dragon", prices = {["default"] = 210, ["Fly"] = 299.2, ["Ride"] = 223, ["Fly|Ride"] = 249.38, ["Neon"] = 1421.99, ["Neon|Fly|Ride"] = 1048.69, ["Mega|Fly|Ride"] = 4221.15}},
    ["rbxassetid://7734925172"] = {name = "Halloween White Ghost Dragon", prices = {["default"] = 100.22, ["Fly"] = 91.88, ["Ride"] = 85.32, ["Fly|Ride"] = 144.89, ["Neon"] = 639.59, ["Neon|Fly"] = 648.11, ["Neon|Ride"] = 527.66, ["Neon|Fly|Ride"] = 464.21, ["Mega|Fly|Ride"] = 2086.88}},
    ["rbxassetid://18508016126"] = {name = "Bush Elephant", prices = {["default"] = 570.39, ["Ride"] = 590.57, ["Fly|Ride"] = 577.5, ["Neon|Fly|Ride"] = 2274.74, ["Mega|Fly|Ride"] = 9237.47}},
    ["rbxassetid://78218981883168"] = {name = "Coconut Friend", prices = {["default"] = 14.44, ["Ride"] = 31.49, ["Fly|Ride"] = 78.75, ["Neon"] = 66.71, ["Neon|Fly"] = 185.5, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 332.59, ["Mega|Ride"] = 287.82, ["Mega|Fly|Ride"] = 381.9}},
    ["rbxassetid://4184878050"] = {name = "Evil Unicorn", prices = {["default"] = 2887.5, ["Fly"] = 3939.31, ["Ride"] = 3730.56, ["Fly|Ride"] = 2880.94, ["Neon"] = 14767.12, ["Neon|Ride"] = 6839.73, ["Neon|Fly|Ride"] = 5248.69, ["Mega|Fly|Ride"] = 25582.64}},
    ["rbxassetid://103896000727935"] = {name = "Aestus", prices = {["default"] = 47.25, ["Fly"] = 102.16, ["Ride"] = 74.82, ["Fly|Ride"] = 118.13, ["Neon"] = 244.81, ["Neon|Fly"] = 419.7, ["Neon|Ride"] = 327.26, ["Neon|Fly|Ride"] = 370.85, ["Mega|Fly|Ride"] = 1378.13}},
    ["rbxassetid://9922229151"] = {name = "Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 15.79, ["Ride"] = 16.79, ["Fly|Ride"] = 59.71, ["Neon"] = 19.66, ["Neon|Fly"] = 42.66, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 119.25, ["Mega|Fly"] = 452.82, ["Mega|Ride"] = 157.8, ["Mega|Fly|Ride"] = 197.03}},
    ["rbxassetid://82820245821381"] = {name = "Temple Friend", prices = {["default"] = 2.63, ["Ride"] = 18.35, ["Fly|Ride"] = 156.23, ["Neon"] = 15.99, ["Neon|Ride"] = 62.97, ["Neon|Fly|Ride"] = 293.64, ["Mega"] = 136.45, ["Mega|Ride"] = 180.43, ["Mega|Fly|Ride"] = 426.39}},
    ["rbxassetid://6404812861"] = {name = "Diamond Ladybug", prices = {["default"] = 28.86, ["Fly"] = 40.32, ["Ride"] = 31.49, ["Fly|Ride"] = 42.66, ["Neon|Fly|Ride"] = 210, ["Mega|Fly|Ride"] = 1260}},
    ["rbxassetid://107535752953647"] = {name = "Strawberry Tortle", prices = {["default"] = 505.32, ["Ride"] = 602.43, ["Fly|Ride"] = 850.63, ["Neon|Ride"] = 4974.77, ["Neon|Fly|Ride"] = 4176.38, ["Mega"] = 19186.98, ["Mega|Fly|Ride"] = 14175}},
    ["rbxassetid://95844539868957"] = {name = "Amethyst Penguin", prices = {["default"] = 4229.93, ["Ride"] = 4663.18, ["Fly|Ride"] = 4200}},
    ["rbxassetid://6240249282"] = {name = "Guardian Lion", prices = {["default"] = 18.61, ["Fly"] = 21.33, ["Ride"] = 21.32, ["Fly|Ride"] = 41.32, ["Neon"] = 42.66, ["Neon|Ride"] = 50.12, ["Neon|Fly|Ride"] = 114.23, ["Mega"] = 2558.28, ["Mega|Ride"] = 2042.49, ["Mega|Fly|Ride"] = 419.58}},
    ["rbxassetid://11496077150"] = {name = "Ice Moth Dragon", prices = {["default"] = 14.39, ["Fly"] = 31.55, ["Ride"] = 23.14, ["Fly|Ride"] = 72.19, ["Neon"] = 52.5, ["Neon|Fly"] = 213.21, ["Neon|Ride"] = 86.9, ["Neon|Fly|Ride"] = 116.82, ["Mega"] = 420.76, ["Mega|Ride"] = 422.13, ["Mega|Fly|Ride"] = 424.71}},
    ["rbxassetid://5862774166"] = {name = "Skele-Rex", prices = {["default"] = 33.9, ["Fly"] = 41.77, ["Ride"] = 34.13, ["Fly|Ride"] = 64.98, ["Neon"] = 294.02, ["Neon|Ride"] = 231, ["Neon|Fly|Ride"] = 237.69, ["Mega|Fly|Ride"] = 788.22}},
    ["rbxassetid://11773429123"] = {name = "Nessie", prices = {["default"] = 191.63, ["Ride"] = 210, ["Fly|Ride"] = 288.75, ["Neon"] = 825.06, ["Neon|Ride"] = 998.82, ["Neon|Fly|Ride"] = 807.19, ["Mega"] = 10659.44, ["Mega|Fly|Ride"] = 3150}},
    ["rbxassetid://121782270350526"] = {name = "Dark Choccybunny", prices = {["default"] = 3.56, ["Ride"] = 32.82, ["Fly|Ride"] = 105, ["Neon"] = 19.24, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 104.71, ["Neon|Fly|Ride"] = 156.23, ["Mega"] = 112.25, ["Mega|Ride"] = 132.43, ["Mega|Fly|Ride"] = 523.04}},
    ["rbxassetid://129591977577854"] = {name = "Ballet Swan", prices = {["default"] = 131.25, ["Fly"] = 240.85, ["Ride"] = 118.13, ["Fly|Ride"] = 200.82, ["Neon|Fly"] = 767.49, ["Neon|Ride"] = 711.16, ["Neon|Fly|Ride"] = 524.99, ["Mega"] = 3509.1, ["Mega|Ride"] = 3269.25, ["Mega|Fly|Ride"] = 2624.99}},
    ["rbxassetid://9669227320"] = {name = "Zodiac Minion Chick", prices = {["default"] = 2.63, ["Fly"] = 20.26, ["Ride"] = 13.11, ["Fly|Ride"] = 33.48, ["Neon"] = 18.25, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 82.19, ["Mega"] = 228.13, ["Mega|Ride"] = 298.48, ["Mega|Fly|Ride"] = 314.99}},
    ["rbxassetid://13462536955"] = {name = "Caelum Cervi", prices = {["default"] = 199.47, ["Fly"] = 322.22, ["Ride"] = 203.44, ["Fly|Ride"] = 220.5, ["Neon"] = 1555.18, ["Neon|Fly|Ride"] = 1358.02, ["Mega"] = 10659.44, ["Mega|Fly|Ride"] = 3604.44}},
    ["rbxassetid://10137833794"] = {name = "Green-Chested Pheasant", prices = {["default"] = 10.5, ["Fly"] = 71.43, ["Ride"] = 24.05, ["Fly|Ride"] = 83.13, ["Neon"] = 92.76, ["Neon|Fly"] = 296.13, ["Neon|Ride"] = 142.86, ["Neon|Fly|Ride"] = 157.77, ["Mega|Ride"] = 596.95, ["Mega|Fly|Ride"] = 509.48}},
    ["rbxassetid://16994954002"] = {name = "Brachiosaurus", prices = {["default"] = 2.1, ["Ride"] = 17.82, ["Fly|Ride"] = 52.5, ["Neon"] = 9.14, ["Neon|Fly"] = 170.63, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 65.5, ["Mega"] = 84.04, ["Mega|Fly"] = 426.39, ["Mega|Ride"] = 101.07, ["Mega|Fly|Ride"] = 236.22}},
    ["rbxassetid://121938982134212"] = {name = "Gecko Ducky", prices = {["default"] = 2.1, ["Ride"] = 42.66, ["Neon"] = 3.62, ["Mega"] = 15.75, ["Mega|Fly|Ride"] = 138.58}},
    ["rbxassetid://17649624018"] = {name = "Kid Goat", prices = {["default"] = 3.21, ["Ride"] = 23.13, ["Fly|Ride"] = 141.12, ["Neon"] = 7.28, ["Neon|Ride"] = 44.54, ["Neon|Fly|Ride"] = 70.88, ["Mega"] = 65.63, ["Mega|Fly"] = 106.61, ["Mega|Ride"] = 89.25, ["Mega|Fly|Ride"] = 178.4}},
    ["rbxassetid://4440867127"] = {name = "Chicken", prices = {["default"] = 62.89, ["Fly"] = 525, ["Ride"] = 73.43, ["Fly|Ride"] = 156.27, ["Neon"] = 249.38, ["Neon|Ride"] = 275.47, ["Neon|Fly|Ride"] = 203.44, ["Mega|Ride"] = 1246.88, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://5721844165"] = {name = "Tasmanian Tiger", prices = {["default"] = 2.1, ["Fly"] = 45.82, ["Ride"] = 18.38, ["Fly|Ride"] = 28.67, ["Neon"] = 4.25, ["Neon|Ride"] = 34.2, ["Neon|Fly|Ride"] = 127.26, ["Mega"] = 129.94, ["Mega|Ride"] = 103.69, ["Mega|Fly|Ride"] = 257.25}},
    ["rbxassetid://14146063876"] = {name = "Cockroach", prices = {["default"] = 7.72, ["Ride"] = 49.85, ["Neon"] = 68.41, ["Neon|Ride"] = 98.44, ["Mega"] = 383.75, ["Mega|Ride"] = 497.81, ["Mega|Fly|Ride"] = 637.45}},
    ["rbxassetid://135555287601448"] = {name = "Rubber Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 30.94, ["Neon|Fly|Ride"] = 241.98, ["Mega"] = 15.73, ["Mega|Ride"] = 46.34, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://9664487060"] = {name = "Ant", prices = {["default"] = 2.1, ["Fly"] = 15.64, ["Ride"] = 15.85, ["Fly|Ride"] = 36.26, ["Neon"] = 2.1, ["Neon|Fly"] = 17.07, ["Neon|Ride"] = 11.47, ["Neon|Fly|Ride"] = 65.61, ["Mega"] = 14.44, ["Mega|Fly"] = 41.58, ["Mega|Ride"] = 21.25, ["Mega|Fly|Ride"] = 52.5}},
    ["rbxassetid://3293758505"] = {name = "Otter", prices = {["default"] = 2.1, ["Fly"] = 21.33, ["Ride"] = 11.37, ["Fly|Ride"] = 32.82, ["Neon"] = 2.1, ["Neon|Fly"] = 39.35, ["Neon|Ride"] = 14.95, ["Neon|Fly|Ride"] = 41.41, ["Mega"] = 17.07, ["Mega|Ride"] = 38.49, ["Mega|Fly|Ride"] = 94.32}},
    ["rbxassetid://79698905581979"] = {name = "Ms. Muffet", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 14.44, ["Mega|Fly"] = 91.68, ["Mega|Ride"] = 85.3, ["Mega|Fly|Ride"] = 213.21}},
    ["rbxassetid://13620861015"] = {name = "Flying Fish", prices = {["default"] = 2.1, ["Fly"] = 31.99, ["Ride"] = 14, ["Fly|Ride"] = 107.63, ["Neon"] = 3.94, ["Neon|Ride"] = 48.57, ["Neon|Fly|Ride"] = 73.43, ["Mega"] = 31.77, ["Mega|Fly"] = 54.38, ["Mega|Ride"] = 39.94, ["Mega|Fly|Ride"] = 96.22}},
    ["rbxassetid://100439668574210"] = {name = "Jiggly Jerboa", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Neon|Fly|Ride"] = 140.63, ["Mega"] = 12.73, ["Mega|Ride"] = 86.61, ["Mega|Fly|Ride"] = 213.21}},
    ["rbxassetid://14815828879"] = {name = "Ghost", prices = {["default"] = 2.1, ["Fly"] = 23.63, ["Ride"] = 14.74, ["Fly|Ride"] = 45.09, ["Neon"] = 5.25, ["Neon|Fly"] = 37.96, ["Neon|Ride"] = 20.89, ["Neon|Fly|Ride"] = 66.85, ["Mega"] = 40.52, ["Mega|Fly"] = 87.46, ["Mega|Ride"] = 58.84, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://140565380261180"] = {name = "Galapagos Sea Lion", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Fly"] = 19.69, ["Neon|Ride"] = 16.25, ["Mega"] = 10.77, ["Mega|Ride"] = 36.91, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://14146188240"] = {name = "Bluebottle Fly", prices = {["default"] = 2.1, ["Fly|Ride"] = 283.56, ["Neon"] = 18.24, ["Mega"] = 140.44, ["Mega|Ride"] = 170.57, ["Mega|Fly|Ride"] = 199.35}},
    ["rbxassetid://15930540035"] = {name = "Sandfish", prices = {["default"] = 2.1, ["Ride"] = 56.37, ["Neon"] = 15.44, ["Mega"] = 319.8}},
    ["rbxassetid://74774507671765"] = {name = "Island Tarsier", prices = {["default"] = 2.1, ["Ride"] = 28.8, ["Neon"] = 3.94, ["Neon|Ride"] = 34.13, ["Mega"] = 28.8, ["Mega|Ride"] = 104.47, ["Mega|Fly|Ride"] = 280.35}},
    ["rbxassetid://9678196095"] = {name = "Mouse", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 10.67, ["Neon"] = 2.1, ["Neon|Fly"] = 33.17, ["Neon|Ride"] = 12.96, ["Neon|Fly|Ride"] = 26.25, ["Mega"] = 14.44, ["Mega|Ride"] = 21, ["Mega|Fly|Ride"] = 46.19}},
    ["rbxassetid://100695038890951"] = {name = "Basic Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13104111122"] = {name = "Piranha", prices = {["default"] = 2.1, ["Fly"] = 72.19, ["Ride"] = 218.19, ["Fly|Ride"] = 105, ["Neon"] = 78.12, ["Mega"] = 78.12, ["Mega|Fly"] = 284.62, ["Mega|Ride"] = 489.65}},
    ["rbxassetid://110856597065248"] = {name = "Bakeneko", prices = {["default"] = 2.1, ["Ride"] = 20.27, ["Fly|Ride"] = 39.38, ["Neon"] = 4.27, ["Neon|Fly"] = 57.58, ["Neon|Ride"] = 30.93, ["Mega"] = 18.38, ["Mega|Ride"] = 37.31, ["Mega|Fly|Ride"] = 156.23}},
    ["rbxassetid://128979941112615"] = {name = "Dirty Ducky", prices = {["default"] = 2.1, ["Ride"] = 70.88, ["Neon"] = 9.19, ["Neon|Fly|Ride"] = 142.86, ["Mega"] = 64.94, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 370.74}},
    ["rbxassetid://12479656052"] = {name = "Maleo Bird", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 22.11, ["Fly|Ride"] = 194.02, ["Neon"] = 10.5, ["Neon|Fly"] = 92.12, ["Neon|Ride"] = 42.66, ["Neon|Fly|Ride"] = 275.03, ["Mega"] = 42.66, ["Mega|Ride"] = 106.61, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://3200646599"] = {name = "Cat", prices = {["default"] = 2.1, ["Fly"] = 12.38, ["Ride"] = 15.99, ["Neon"] = 2.1, ["Neon|Fly"] = 13.02, ["Neon|Ride"] = 11.6, ["Neon|Fly|Ride"] = 28.55, ["Mega"] = 12.9, ["Mega|Ride"] = 19.65, ["Mega|Fly|Ride"] = 44.63}},
    ["rbxassetid://12479810452"] = {name = "Bali Starling", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 27.57, ["Fly|Ride"] = 40.69, ["Neon"] = 13.95, ["Neon|Ride"] = 106.58, ["Neon|Fly|Ride"] = 63.97, ["Mega"] = 154.88, ["Mega|Ride"] = 70.93, ["Mega|Fly|Ride"] = 142.86}},
    ["rbxassetid://9982819219"] = {name = "Dugong", prices = {["default"] = 2.1, ["Fly"] = 48.76, ["Neon"] = 59.47, ["Neon|Ride"] = 91.68, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 233.03, ["Mega|Fly"] = 318.73, ["Mega|Ride"] = 295.71, ["Mega|Fly|Ride"] = 521.73}},
    ["rbxassetid://3181727229"] = {name = "Buffalo", prices = {["default"] = 2.1, ["Fly"] = 10.08, ["Ride"] = 11.42, ["Fly|Ride"] = 72.5, ["Neon"] = 2.1, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 11.46, ["Neon|Fly|Ride"] = 26.25, ["Mega"] = 17.07, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 28.58, ["Mega|Fly|Ride"] = 72.92}},
    ["rbxassetid://99694153348188"] = {name = "Urchin", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Neon"] = 7.87, ["Neon|Fly"] = 78.89, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 105, ["Mega"] = 36.63, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 311.28}},
    ["rbxassetid://84089584046947"] = {name = "Blue Butterfly", prices = {["default"] = 2.1, ["Ride"] = 28.88, ["Fly|Ride"] = 131.25, ["Neon"] = 3.94, ["Neon|Fly"] = 157.77, ["Neon|Ride"] = 81.38, ["Neon|Fly|Ride"] = 311.28, ["Mega"] = 27.57, ["Mega|Ride"] = 73.5, ["Mega|Fly|Ride"] = 162.75}},
    ["rbxassetid://124485808787576"] = {name = "Tegu", prices = {["default"] = 2.1, ["Fly"] = 121.51, ["Ride"] = 17, ["Fly|Ride"] = 33.96, ["Neon"] = 2.1, ["Neon|Fly"] = 40.69, ["Neon|Ride"] = 25.44, ["Neon|Fly|Ride"] = 45.48, ["Mega"] = 11.52, ["Mega|Ride"] = 36.6, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://8938703774"] = {name = "Bullfrog", prices = {["default"] = 2.1, ["Fly"] = 16, ["Ride"] = 15.69, ["Fly|Ride"] = 77.44, ["Neon"] = 7.3, ["Neon|Fly"] = 42.66, ["Neon|Ride"] = 28.8, ["Neon|Fly|Ride"] = 113.01, ["Mega"] = 127.94, ["Mega|Fly"] = 75.7, ["Mega|Ride"] = 69.96, ["Mega|Fly|Ride"] = 498.98}},
    ["rbxassetid://102746202827395"] = {name = "Hopbop", prices = {["default"] = 2.1, ["Ride"] = 19.66, ["Neon"] = 4.87, ["Neon|Ride"] = 36.26, ["Mega"] = 50.81, ["Mega|Ride"] = 96.79, ["Mega|Fly|Ride"] = 186.55}},
    ["rbxassetid://6498255997"] = {name = "Stingray", prices = {["default"] = 2.1, ["Fly"] = 18.98, ["Ride"] = 12.16, ["Fly|Ride"] = 31.49, ["Neon"] = 5.67, ["Neon|Fly"] = 71.44, ["Neon|Ride"] = 12.9, ["Neon|Fly|Ride"] = 63.97, ["Mega"] = 97.02, ["Mega|Fly"] = 114.07, ["Mega|Ride"] = 97.02, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://13104106555"] = {name = "Mosquito", prices = {["default"] = 2.1, ["Ride"] = 111.43, ["Neon"] = 9.34, ["Mega"] = 296.63, ["Mega|Ride"] = 688.62, ["Mega|Fly|Ride"] = 1172.55}},
    ["rbxassetid://5721843483"] = {name = "Ground Sloth", prices = {["default"] = 2.1, ["Fly"] = 16, ["Ride"] = 13.12, ["Fly|Ride"] = 56.44, ["Neon"] = 6.99, ["Neon|Fly"] = 81.52, ["Neon|Ride"] = 19.09, ["Neon|Fly|Ride"] = 139.72, ["Mega"] = 141.75, ["Mega|Ride"] = 191.84, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://4506925908"] = {name = "Robin", prices = {["default"] = 2.1, ["Fly"] = 17.05, ["Ride"] = 28.8, ["Fly|Ride"] = 262.5, ["Neon"] = 13.13, ["Neon|Fly"] = 19.69, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 108.21, ["Mega"] = 161.44, ["Mega|Ride"] = 125.79, ["Mega|Fly|Ride"] = 194.24}},
    ["rbxassetid://10382786163"] = {name = "Sado Mole", prices = {["default"] = 2.1, ["Fly"] = 79.47, ["Neon"] = 40.66, ["Neon|Fly"] = 185.5, ["Mega"] = 284.62}},
    ["rbxassetid://14471275373"] = {name = "Ash Zebra", prices = {["default"] = 144.38, ["Ride"] = 18.38, ["Neon"] = 156.23, ["Mega"] = 643.84, ["Mega|Fly|Ride"] = 532.98}},
    ["rbxassetid://15923574361"] = {name = "Armadillo", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 23.33, ["Neon"] = 26.25, ["Neon|Ride"] = 105, ["Mega"] = 243.13, ["Mega|Ride"] = 451.18}},
    ["rbxassetid://15921927876"] = {name = "Coyote", prices = {["default"] = 7.87, ["Ride"] = 30.17, ["Fly|Ride"] = 118.13, ["Neon|Ride"] = 165.56, ["Mega"] = 198.28, ["Mega|Ride"] = 229.69, ["Mega|Fly|Ride"] = 416.73}},
    ["rbxassetid://74353184935672"] = {name = "Sheepdog Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 34.38, ["Mega"] = 15.26, ["Mega|Fly"] = 142.86, ["Mega|Ride"] = 85.3, ["Mega|Fly|Ride"] = 728.44}},
    ["rbxassetid://4748889845"] = {name = "Easter 2020 Egg", prices = {["default"] = 54.51}},
    ["rbxassetid://4752655872"] = {name = "Chick", prices = {["default"] = 3.94, ["Fly"] = 18.52, ["Ride"] = 16.01, ["Fly|Ride"] = 48.57, ["Neon"] = 36.75, ["Neon|Fly"] = 223.13, ["Neon|Ride"] = 32.45, ["Neon|Fly|Ride"] = 66.11, ["Mega|Ride"] = 239.86, ["Mega|Fly|Ride"] = 282.97}},
    ["rbxassetid://17174085645"] = {name = "Garden Snake", prices = {["default"] = 2.1, ["Fly"] = 19.2, ["Ride"] = 16, ["Fly|Ride"] = 32.82, ["Neon"] = 2.63, ["Neon|Ride"] = 39.26, ["Neon|Fly|Ride"] = 109.6, ["Mega"] = 23.33, ["Mega|Ride"] = 68.25, ["Mega|Fly|Ride"] = 139.91}},
    ["rbxassetid://17661844380"] = {name = "Show Pony", prices = {["default"] = 2.1, ["Ride"] = 157.5, ["Fly|Ride"] = 389.4, ["Neon"] = 5.25, ["Neon|Ride"] = 19.67, ["Mega"] = 40.52, ["Mega|Ride"] = 59.01, ["Mega|Fly|Ride"] = 112.88}},
    ["rbxassetid://8077196440"] = {name = "Walrus", prices = {["default"] = 2.1, ["Fly"] = 45.94, ["Ride"] = 13.11, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 50.12, ["Mega"] = 140.37, ["Mega|Ride"] = 165.23, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://13104118499"] = {name = "Liger", prices = {["default"] = 5.25, ["Ride"] = 19.69, ["Neon"] = 22.5, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 172.6, ["Mega"] = 261.85}},
    ["rbxassetid://120937667166493"] = {name = "Aye Aye", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Neon|Ride"] = 35.44, ["Mega"] = 14.44, ["Mega|Fly"] = 118.13, ["Mega|Ride"] = 43.09, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://3199974297"] = {name = "Cracked Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15348350458"] = {name = "Beluga Whale", prices = {["default"] = 2.1, ["Ride"] = 18.38, ["Fly|Ride"] = 57.58, ["Neon"] = 3.66, ["Neon|Fly"] = 29.29, ["Neon|Ride"] = 14.58, ["Neon|Fly|Ride"] = 66.94, ["Mega"] = 19.62, ["Mega|Fly"] = 156.23, ["Mega|Ride"] = 47.2, ["Mega|Fly|Ride"] = 110.25}},
    ["rbxassetid://7126719464"] = {name = "Wolpertinger", prices = {["default"] = 2.1, ["Ride"] = 15.89, ["Fly|Ride"] = 44.63, ["Neon"] = 3.86, ["Neon|Fly"] = 71.44, ["Neon|Ride"] = 23.46, ["Neon|Fly|Ride"] = 46.65, ["Mega|Ride"] = 75.7, ["Mega|Fly|Ride"] = 133.44}},
    ["rbxassetid://125112456358906"] = {name = "Frankenfeline", prices = {["default"] = 2.1, ["Fly"] = 95.82, ["Ride"] = 105.87, ["Neon"] = 3.93, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 71.44, ["Mega"] = 18.09, ["Mega|Fly"] = 28.8, ["Mega|Ride"] = 33.97, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://80556114592490"] = {name = "Japanese Snow Fairy", prices = {["default"] = 2.1, ["Neon"] = 3.75, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 127.94, ["Mega"] = 19.08, ["Mega|Fly"] = 105, ["Mega|Ride"] = 63, ["Mega|Fly|Ride"] = 156.03}},
    ["rbxassetid://124671555129102"] = {name = "Ratatoskr", prices = {["default"] = 2.1, ["Fly"] = 60.33, ["Ride"] = 17.07, ["Fly|Ride"] = 52.49, ["Neon"] = 3.94, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 23.3, ["Neon|Fly|Ride"] = 51.19, ["Mega"] = 21.33, ["Mega|Ride"] = 42.95, ["Mega|Fly|Ride"] = 65.63}},
    ["rbxassetid://116184296449988"] = {name = "Pinkypillar", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Neon"] = 2.1, ["Mega"] = 20.25, ["Mega|Ride"] = 255.85}},
    ["rbxassetid://74353532164157"] = {name = "Red Panda Ducky", prices = {["default"] = 2.1, ["Neon"] = 3.29, ["Neon|Fly"] = 63.97, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 420, ["Mega"] = 19.67, ["Mega|Ride"] = 262.5}},
    ["rbxassetid://4708551264"] = {name = "Bandicoot", prices = {["default"] = 2.1, ["Fly"] = 24.04, ["Ride"] = 13.75, ["Fly|Ride"] = 105, ["Neon"] = 5.92, ["Neon|Ride"] = 21.33, ["Neon|Fly|Ride"] = 74.67, ["Mega"] = 38.11, ["Mega|Ride"] = 39.48, ["Mega|Fly|Ride"] = 93.51}},
    ["rbxassetid://12480314681"] = {name = "Malaysian Tapir", prices = {["default"] = 9.18, ["Ride"] = 59.07, ["Neon"] = 78.11, ["Mega"] = 395.73, ["Mega|Ride"] = 426.35, ["Mega|Fly|Ride"] = 618.27}},
    ["rbxassetid://17482380743"] = {name = "Classic Teapot", prices = {["default"] = 2.1, ["Ride"] = 54.37, ["Fly|Ride"] = 157.5, ["Neon"] = 94.5, ["Mega"] = 426.39, ["Mega|Ride"] = 343.23, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://14146142724"] = {name = "Mongoose", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Fly|Ride"] = 274.99, ["Neon|Ride"] = 65.63, ["Mega"] = 284.29, ["Mega|Ride"] = 156.23, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://3181727351"] = {name = "Dog", prices = {["default"] = 2.1, ["Fly"] = 10.5, ["Ride"] = 9.19, ["Fly|Ride"] = 20.98, ["Neon"] = 2.1, ["Neon|Fly"] = 11.71, ["Neon|Ride"] = 13.21, ["Neon|Fly|Ride"] = 30.16, ["Mega"] = 17.26, ["Mega|Fly"] = 24.71, ["Mega|Ride"] = 21, ["Mega|Fly|Ride"] = 48.9}},
    ["rbxassetid://14267322852"] = {name = "Angelfish", prices = {["default"] = 2.63, ["Ride"] = 55.13, ["Neon"] = 5.1, ["Neon|Fly"] = 142.86, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 68.2, ["Mega|Ride"] = 68.25}},
    ["rbxassetid://110130591707207"] = {name = "California Condor", prices = {["default"] = 2.1, ["Fly"] = 19.2, ["Ride"] = 31.5, ["Neon"] = 2.1, ["Neon|Fly"] = 19.2, ["Neon|Ride"] = 32, ["Neon|Fly|Ride"] = 79.03, ["Mega"] = 11.46, ["Mega|Ride"] = 35.43, ["Mega|Fly|Ride"] = 205.21}},
    ["rbxassetid://123567499475377"] = {name = "Forest Sprite", prices = {["default"] = 2.1, ["Neon"] = 3.94, ["Neon|Fly"] = 60.9, ["Mega"] = 13.78, ["Mega|Fly"] = 49.05, ["Mega|Ride"] = 137.69, ["Mega|Fly|Ride"] = 212.15}},
    ["rbxassetid://8663441035"] = {name = "Lunar White Tiger", prices = {["default"] = 2.1, ["Fly"] = 20.61, ["Ride"] = 15.89, ["Fly|Ride"] = 46.65, ["Neon"] = 9.12, ["Neon|Fly"] = 42.66, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 45.93, ["Mega"] = 111.57, ["Mega|Ride"] = 170.57, ["Mega|Fly|Ride"] = 191.45}},
    ["rbxassetid://16000498338"] = {name = "Groundhog", prices = {["default"] = 157.49, ["Ride"] = 221.82, ["Fly|Ride"] = 262.5, ["Neon"] = 1065.95, ["Neon|Ride"] = 1050, ["Neon|Fly|Ride"] = 787.5, ["Mega"] = 8527.56, ["Mega|Fly|Ride"] = 3244.5}},
    ["rbxassetid://73268582142443"] = {name = "Kelp Raider", prices = {["default"] = 2.1, ["Neon"] = 11.82, ["Neon|Ride"] = 49.05, ["Mega"] = 72.29, ["Mega|Ride"] = 126.86, ["Mega|Fly|Ride"] = 405.46}},
    ["rbxassetid://16369178617"] = {name = "Ornate Horned Frog", prices = {["default"] = 3.82, ["Fly"] = 103.68, ["Ride"] = 24.08, ["Fly|Ride"] = 140.2, ["Neon"] = 55.23, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 522.38, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 1066.09}},
    ["rbxassetid://6245080170"] = {name = "Lunar Ox", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 11.69, ["Fly|Ride"] = 48.97, ["Neon"] = 3.94, ["Neon|Fly"] = 28.02, ["Neon|Ride"] = 38.07, ["Neon|Fly|Ride"] = 43.32, ["Mega"] = 33.78, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 135.19}},
    ["rbxassetid://92652981666929"] = {name = "Starmite", prices = {["default"] = 2.1, ["Ride"] = 23.42, ["Fly|Ride"] = 123.67, ["Neon"] = 9.34, ["Neon|Fly"] = 42.66, ["Neon|Ride"] = 103.52, ["Neon|Fly|Ride"] = 63.97, ["Mega"] = 90.57, ["Mega|Ride"] = 138.58}},
    ["rbxassetid://9482496753"] = {name = "King Penguin", prices = {["default"] = 3.42, ["Fly"] = 22.89, ["Ride"] = 12.48, ["Fly|Ride"] = 39.38, ["Neon"] = 19.65, ["Neon|Ride"] = 34.99, ["Neon|Fly|Ride"] = 85.3, ["Mega"] = 160.13, ["Mega|Ride"] = 279.81, ["Mega|Fly|Ride"] = 219.19}},
    ["rbxassetid://10489161125"] = {name = "Tanuki", prices = {["default"] = 6.51, ["Ride"] = 26.25, ["Fly|Ride"] = 45.85, ["Neon"] = 51.22, ["Neon|Ride"] = 137.45, ["Neon|Fly|Ride"] = 633.19, ["Mega"] = 273.67, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://7126720060"] = {name = "Wyvern", prices = {["default"] = 2.1, ["Fly"] = 13.68, ["Ride"] = 13.11, ["Fly|Ride"] = 29.86, ["Neon"] = 25.18, ["Neon|Fly"] = 31.38, ["Neon|Ride"] = 30.18, ["Neon|Fly|Ride"] = 64.31, ["Mega"] = 196.88, ["Mega|Fly"] = 384.57, ["Mega|Ride"] = 398.63, ["Mega|Fly|Ride"] = 187.22}},
    ["rbxassetid://4506925800"] = {name = "Swan", prices = {["default"] = 50.8, ["Fly"] = 115.5, ["Ride"] = 82.69, ["Fly|Ride"] = 148.96, ["Neon"] = 271.9, ["Neon|Fly"] = 394.42, ["Neon|Ride"] = 275.63, ["Neon|Fly|Ride"] = 319.8, ["Mega|Ride"] = 1563.76, ["Mega|Fly|Ride"] = 1354.5}},
    ["rbxassetid://13621428133"] = {name = "Tortuga de la Isla", prices = {["default"] = 196.88, ["Fly"] = 248.07, ["Ride"] = 220.5, ["Fly|Ride"] = 266.44, ["Neon|Ride"] = 1181.25, ["Neon|Fly|Ride"] = 772.3, ["Mega"] = 10659.44, ["Mega|Fly|Ride"] = 3084.38}},
    ["rbxassetid://6684832189"] = {name = "Lamb", prices = {["default"] = 51.4, ["Fly"] = 91.76, ["Ride"] = 65.18, ["Fly|Ride"] = 115.28, ["Neon"] = 288.75, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 306.85, ["Mega|Ride"] = 1149.1, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://122365328950491"] = {name = "Blossom Snake", prices = {["default"] = 3.82, ["Ride"] = 15.75, ["Neon"] = 16.92, ["Neon|Ride"] = 38.07, ["Neon|Fly|Ride"] = 150.29, ["Mega"] = 210, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 277.15}},
    ["rbxassetid://14360919997"] = {name = "Toasty Red Panda", prices = {["default"] = 6.38, ["Ride"] = 23.3, ["Fly|Ride"] = 81.38, ["Neon"] = 64.98, ["Neon|Ride"] = 81.36, ["Neon|Fly|Ride"] = 199.35, ["Mega"] = 275.63, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://3181727278"] = {name = "Rabbit", prices = {["default"] = 2.1, ["Fly"] = 31.5, ["Ride"] = 14.44, ["Fly|Ride"] = 43.72, ["Neon"] = 2.63, ["Neon|Fly"] = 31.5, ["Neon|Ride"] = 16.54, ["Neon|Fly|Ride"] = 95.94, ["Mega"] = 11.82, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 44.31, ["Mega|Fly|Ride"] = 141.94}},
    ["rbxassetid://14782579567"] = {name = "Nightmare Owl", prices = {["default"] = 3.81, ["Fly"] = 19.3, ["Ride"] = 25.13, ["Fly|Ride"] = 103.69, ["Neon"] = 34.99, ["Neon|Ride"] = 147.12, ["Neon|Fly|Ride"] = 113.01, ["Mega"] = 357.91, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 272.89}},
    ["rbxassetid://6498256342"] = {name = "Narwhal", prices = {["default"] = 2.1, ["Fly"] = 28.8, ["Ride"] = 13.44, ["Fly|Ride"] = 39.38, ["Neon"] = 11.46, ["Neon|Fly"] = 145.69, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 59.07, ["Mega"] = 131.24, ["Mega|Ride"] = 140.44, ["Mega|Fly|Ride"] = 188.43}},
    ["rbxassetid://9227407648"] = {name = "Ibex", prices = {["default"] = 3.94, ["Ride"] = 17.31, ["Fly|Ride"] = 328.13, ["Neon"] = 13.11, ["Neon|Ride"] = 57.58, ["Neon|Fly|Ride"] = 426.39, ["Mega"] = 179.81, ["Mega|Ride"] = 196.6, ["Mega|Fly|Ride"] = 154.92}},
    ["rbxassetid://16440727263"] = {name = "Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 28.79, ["Ride"] = 15.91, ["Neon"] = 2.1, ["Neon|Ride"] = 16.96, ["Neon|Fly|Ride"] = 71.44, ["Mega"] = 11.46, ["Mega|Ride"] = 28.8, ["Mega|Fly|Ride"] = 131.29}},
    ["rbxassetid://10318106327"] = {name = "Yellow Butterfly", prices = {["default"] = 2.1, ["Fly"] = 56.44, ["Ride"] = 14.44, ["Fly|Ride"] = 57.58, ["Neon"] = 5.25, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 73.7, ["Mega"] = 154.88, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://13894169749"] = {name = "Black Kite", prices = {["default"] = 2.1, ["Fly"] = 31.99, ["Ride"] = 20.11, ["Fly|Ride"] = 35.44, ["Neon"] = 32.68, ["Neon|Ride"] = 57.58, ["Neon|Fly|Ride"] = 71.44, ["Mega"] = 121.53, ["Mega|Fly|Ride"] = 186.33}},
    ["rbxassetid://4506925595"] = {name = "Polar Bear", prices = {["default"] = 104.99, ["Fly"] = 144.98, ["Ride"] = 129.83, ["Fly|Ride"] = 191.82, ["Neon"] = 393.75, ["Neon|Ride"] = 395.07, ["Neon|Fly|Ride"] = 464.68, ["Mega|Fly|Ride"] = 1837.5}},
    ["rbxassetid://14639006189"] = {name = "Canada Goose", prices = {["default"] = 6.57, ["Ride"] = 57.58, ["Fly|Ride"] = 206.07, ["Neon"] = 62.31, ["Neon|Ride"] = 106.61, ["Neon|Fly|Ride"] = 199.35, ["Mega"] = 288.74, ["Mega|Ride"] = 412.54, ["Mega|Fly|Ride"] = 418.57}},
    ["rbxassetid://5721844402"] = {name = "Triceratops", prices = {["default"] = 2.1, ["Fly"] = 17.77, ["Ride"] = 16.21, ["Fly|Ride"] = 63.97, ["Neon"] = 25.59, ["Neon|Ride"] = 40.52, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 249.9, ["Mega|Fly|Ride"] = 196.77}},
    ["rbxassetid://83805820117149"] = {name = "Golden Jaguar", prices = {["default"] = 16.47, ["Ride"] = 42.39, ["Fly|Ride"] = 156.19, ["Neon"] = 67.86, ["Neon|Ride"] = 115.77, ["Neon|Fly|Ride"] = 203.44, ["Mega"] = 537.24, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 594.21}},
    ["rbxassetid://13936754497"] = {name = "Pinocchio", prices = {["default"] = 3.59}},
    ["rbxassetid://17059776562"] = {name = "Ankylosaurus", prices = {["default"] = 2.1, ["Ride"] = 16.01, ["Neon"] = 13.13, ["Neon|Fly|Ride"] = 569.22, ["Mega"] = 280.88, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 199.35}},
    ["rbxassetid://3181727813"] = {name = "Horse", prices = {["default"] = 22.23, ["Fly"] = 32.82, ["Ride"] = 26.14, ["Fly|Ride"] = 49.04, ["Neon|Fly"] = 101818.18, ["Neon|Ride"] = 121.53, ["Neon|Fly|Ride"] = 126.36, ["Mega"] = 2131.9, ["Mega|Ride"] = 697.15, ["Mega|Fly|Ride"] = 464.63}},
    ["rbxassetid://101098195340953"] = {name = "Mexican Wolf", prices = {["default"] = 2.1, ["Ride"] = 63.96, ["Neon"] = 2.63, ["Neon|Ride"] = 19.67, ["Neon|Fly|Ride"] = 106.79, ["Mega"] = 19.69, ["Mega|Ride"] = 45.85, ["Mega|Fly|Ride"] = 151.54}},
    ["rbxassetid://13894408663"] = {name = "Seagull", prices = {["default"] = 6.57, ["Fly"] = 23.46, ["Ride"] = 28.64, ["Neon"] = 15.74, ["Neon|Ride"] = 233.18, ["Neon|Fly|Ride"] = 233.18, ["Mega"] = 228.13, ["Mega|Fly"] = 389.4, ["Mega|Ride"] = 203.44, ["Mega|Fly|Ride"] = 426.39}},
    ["rbxassetid://6998403532"] = {name = "Sasquatch", prices = {["default"] = 2.1, ["Fly"] = 42.65, ["Ride"] = 15.74, ["Fly|Ride"] = 39.38, ["Neon"] = 10.39, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 104.77, ["Mega|Ride"] = 103.43, ["Mega|Fly|Ride"] = 168}},
    ["rbxassetid://108348392849720"] = {name = "Water Opossum", prices = {["default"] = 2.1, ["Ride"] = 15.65, ["Neon"] = 3.52, ["Neon|Ride"] = 26.33, ["Neon|Fly|Ride"] = 71.44, ["Mega"] = 28.48, ["Mega|Ride"] = 60.22, ["Mega|Fly|Ride"] = 156.23}},
    ["rbxassetid://11758575705"] = {name = "Moon Rabbit", prices = {["default"] = 24.75, ["Fly"] = 156.2, ["Ride"] = 64.22, ["Neon"] = 183.31, ["Neon|Ride"] = 194.77, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 729.12, ["Mega|Ride"] = 672, ["Mega|Fly|Ride"] = 585.38}},
    ["rbxassetid://15922874831"] = {name = "Roadrunner", prices = {["default"] = 2.1, ["Ride"] = 59.07, ["Fly|Ride"] = 209.98, ["Neon"] = 47.14, ["Neon|Ride"] = 79.96, ["Mega"] = 192.47, ["Mega|Ride"] = 311.28, ["Mega|Fly|Ride"] = 995.6}},
    ["rbxassetid://6060988175"] = {name = "Snowman", prices = {["default"] = 3.93, ["Fly"] = 29.55, ["Ride"] = 31.5, ["Fly|Ride"] = 52.5, ["Neon"] = 26.25, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 44.63, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 328.13, ["Mega|Ride"] = 240.03, ["Mega|Fly|Ride"] = 397.15}},
    ["rbxassetid://12720029414"] = {name = "Wood Pigeon", prices = {["default"] = 55.99, ["Fly"] = 211.02, ["Ride"] = 84, ["Fly|Ride"] = 356.04, ["Neon"] = 419.7, ["Neon|Ride"] = 433.85, ["Neon|Fly|Ride"] = 426.39, ["Mega|Fly|Ride"] = 1704.46}},
    ["rbxassetid://136340738568203"] = {name = "Mr Whiskerpips", prices = {["default"] = 15.75, ["Fly"] = 91.88, ["Ride"] = 40.74, ["Fly|Ride"] = 98.78, ["Neon"] = 65.58, ["Neon|Ride"] = 103.69, ["Neon|Fly|Ride"] = 155.56, ["Mega"] = 311.01, ["Mega|Ride"] = 299.79, ["Mega|Fly|Ride"] = 295.32}},
    ["rbxassetid://127204329704553"] = {name = "German Shepherd", prices = {["default"] = 72.12, ["Ride"] = 85.3, ["Fly|Ride"] = 120.36, ["Neon"] = 183.47, ["Neon|Ride"] = 144.38, ["Neon|Fly|Ride"] = 159.13, ["Mega"] = 881.54, ["Mega|Ride"] = 755.95, ["Mega|Fly|Ride"] = 740.25}},
    ["rbxassetid://99868640713300"] = {name = "Puptune", prices = {["default"] = 18.36, ["Ride"] = 52.49, ["Fly|Ride"] = 109.1, ["Neon"] = 65.42, ["Neon|Fly"] = 249.38, ["Neon|Ride"] = 127.94, ["Neon|Fly|Ride"] = 210, ["Mega"] = 229.69, ["Mega|Ride"] = 318.28, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://9993276067"] = {name = "2022 Uplift Butterfly", prices = {["default"] = 2.1, ["Fly"] = 28.39, ["Ride"] = 23, ["Fly|Ride"] = 105, ["Neon"] = 20.03, ["Neon|Ride"] = 85.3, ["Neon|Fly|Ride"] = 559.6, ["Mega"] = 628.38, ["Mega|Fly"] = 157.77, ["Mega|Ride"] = 1065.95, ["Mega|Fly|Ride"] = 396.38}},
    ["rbxassetid://136574776317301"] = {name = "Sweetheart Rat", prices = {["default"] = 10.5, ["Fly"] = 77.7, ["Ride"] = 61.85, ["Fly|Ride"] = 131.25, ["Neon"] = 45.94, ["Neon|Ride"] = 141.75, ["Neon|Fly|Ride"] = 569.16, ["Mega"] = 273.39, ["Mega|Ride"] = 328.44, ["Mega|Fly|Ride"] = 339.93}},
    ["rbxassetid://17649489402"] = {name = "Cow Calf", prices = {["default"] = 7.39, ["Ride"] = 32.8, ["Fly|Ride"] = 78.75, ["Neon"] = 44.79, ["Neon|Ride"] = 57.01, ["Mega"] = 223.13, ["Mega|Fly"] = 711, ["Mega|Ride"] = 301.43, ["Mega|Fly|Ride"] = 355}},
    ["rbxassetid://77869404304609"] = {name = "Budgie Witch", prices = {["default"] = 2.1, ["Fly"] = 5399.85, ["Neon"] = 2.1, ["Neon|Ride"] = 32.8, ["Mega"] = 15.75, ["Mega|Fly"] = 142.86, ["Mega|Ride"] = 65.62, ["Mega|Fly|Ride"] = 163.66}},
    ["rbxassetid://111676861947081"] = {name = "The Black Dog", prices = {["default"] = 2.1, ["Ride"] = 210, ["Neon"] = 6.43, ["Neon|Fly"] = 106.61, ["Neon|Ride"] = 78.89, ["Neon|Fly|Ride"] = 104.99, ["Mega"] = 112.29, ["Mega|Ride"] = 124.69, ["Mega|Fly|Ride"] = 277.15}},
    ["rbxassetid://13104122472"] = {name = "Borhyaena Gigantica", prices = {["default"] = 2.1, ["Ride"] = 63.96, ["Neon"] = 26.25, ["Neon|Ride"] = 70.91, ["Mega"] = 216.85, ["Mega|Ride"] = 191.88}},
    ["rbxassetid://105232492496005"] = {name = "Firefighter Gibbon", prices = {["default"] = 2.1, ["Ride"] = 31.49, ["Neon"] = 17.89, ["Neon|Ride"] = 85.3, ["Neon|Fly|Ride"] = 283.56, ["Mega"] = 97.13, ["Mega|Ride"] = 111.57, ["Mega|Fly|Ride"] = 249.2}},
    ["rbxassetid://3409443514"] = {name = "Elephant", prices = {["default"] = 476.44, ["Ride"] = 483, ["Fly|Ride"] = 562.89, ["Neon|Ride"] = 1575, ["Neon|Fly|Ride"] = 1429.98, ["Mega|Fly|Ride"] = 5249.99}},
    ["rbxassetid://10137833682"] = {name = "Brown-Chested Pheasant", prices = {["default"] = 3.94, ["Fly"] = 56.26, ["Ride"] = 21.33, ["Fly|Ride"] = 62.53, ["Neon"] = 32.43, ["Neon|Ride"] = 51.1, ["Mega"] = 140.72, ["Mega|Ride"] = 284.62, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://12490691849"] = {name = "Gecko", prices = {["default"] = 6.36, ["Fly"] = 70.88, ["Ride"] = 28.35, ["Fly|Ride"] = 85.3, ["Neon"] = 76.76, ["Neon|Fly"] = 315, ["Neon|Ride"] = 419.7, ["Neon|Fly|Ride"] = 108.84, ["Mega"] = 305.94, ["Mega|Ride"] = 242.82, ["Mega|Fly|Ride"] = 341.25}},
    ["rbxassetid://9913459163"] = {name = "Trapdoor Snail", prices = {["default"] = 4.59, ["Ride"] = 23.21, ["Fly|Ride"] = 319.8, ["Neon"] = 77.44, ["Neon|Ride"] = 156.23, ["Mega|Ride"] = 354.38, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://124413732651376"] = {name = "Gumball Caterpillar", prices = {["default"] = 2.1, ["Fly"] = 101.06, ["Ride"] = 20.35, ["Fly|Ride"] = 142.86, ["Neon"] = 3.94, ["Neon|Fly"] = 42.49, ["Neon|Ride"] = 26.18, ["Neon|Fly|Ride"] = 57.58, ["Mega"] = 39.38, ["Mega|Fly"] = 223.86, ["Mega|Ride"] = 87.85, ["Mega|Fly|Ride"] = 152.25}},
    ["rbxassetid://96107383056013"] = {name = "Gummy Guana", prices = {["default"] = 2.1, ["Ride"] = 14.44, ["Neon"] = 2.1, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 116.6, ["Mega"] = 17.8, ["Mega|Ride"] = 43, ["Mega|Fly|Ride"] = 185.36}},
    ["rbxassetid://3261465951"] = {name = "Blue Egg", prices = {["default"] = 1363.69}},
    ["rbxassetid://11245006051"] = {name = "Therapy Dog", prices = {["default"] = 5.04, ["Ride"] = 31.5, ["Fly|Ride"] = 323.64, ["Neon"] = 35.6, ["Neon|Fly"] = 142.86, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 170.57, ["Mega"] = 527.66, ["Mega|Ride"] = 383.35, ["Mega|Fly|Ride"] = 311.28}},
    ["rbxassetid://76323474173289"] = {name = "Kelp Crewmate", prices = {["default"] = 2.1, ["Neon"] = 5.94, ["Neon|Ride"] = 71.44, ["Neon|Fly|Ride"] = 124.76, ["Mega"] = 32.82, ["Mega|Ride"] = 308.44, ["Mega|Fly|Ride"] = 165.23}},
    ["rbxassetid://14978701264"] = {name = "Scarecrow Horse", prices = {["default"] = 2.1, ["Fly"] = 42.65, ["Ride"] = 20.9, ["Fly|Ride"] = 32.82, ["Neon"] = 7.18, ["Neon|Ride"] = 46.65, ["Neon|Fly|Ride"] = 71.44, ["Mega"] = 52.5, ["Mega|Ride"] = 139.86, ["Mega|Fly|Ride"] = 230.22}},
    ["rbxassetid://3409443801"] = {name = "Lion", prices = {["default"] = 381.54, ["Ride"] = 412.13, ["Fly|Ride"] = 464.96, ["Neon|Ride"] = 1563.76, ["Neon|Fly|Ride"] = 1081.5, ["Mega|Fly|Ride"] = 7722.75}},
    ["rbxassetid://13979014954"] = {name = "Fossa", prices = {["default"] = 5.34, ["Fly"] = 196.88, ["Ride"] = 57.58, ["Fly|Ride"] = 142.86, ["Neon"] = 21.66, ["Neon|Ride"] = 131.25, ["Mega"] = 426.39}},
    ["rbxassetid://137886461285917"] = {name = "Angus Cow", prices = {["default"] = 2.1, ["Ride"] = 20.88, ["Neon"] = 3.73, ["Neon|Fly"] = 28.8, ["Neon|Ride"] = 23.33, ["Mega"] = 24.67, ["Mega|Fly"] = 57.58, ["Mega|Ride"] = 67.8, ["Mega|Fly|Ride"] = 142.86}},
    ["rbxassetid://128343324254978"] = {name = "Blue Cat", prices = {["default"] = 2.1, ["Ride"] = 852.56, ["Fly|Ride"] = 241.98, ["Neon"] = 2.1, ["Neon|Ride"] = 52.5, ["Mega"] = 19.66, ["Mega|Ride"] = 123.79, ["Mega|Fly|Ride"] = 233.18}},
    ["rbxassetid://79274485636628"] = {name = "Indian Flying Fox", prices = {["default"] = 6.97, ["Fly"] = 74.82, ["Ride"] = 36.26, ["Fly|Ride"] = 142.86, ["Neon"] = 38.48, ["Neon|Ride"] = 59.48, ["Neon|Fly|Ride"] = 122.59, ["Mega"] = 211.32, ["Mega|Ride"] = 314.47, ["Mega|Fly|Ride"] = 260.1}},
    ["rbxassetid://96039704958671"] = {name = "Singularity Pisces", prices = {["default"] = 6.06, ["Neon"] = 97.36, ["Neon|Fly|Ride"] = 787.5, ["Mega"] = 389.4, ["Mega|Ride"] = 569.22, ["Mega|Fly|Ride"] = 1024.42}},
    ["rbxassetid://12489494348"] = {name = "Komodo Dragon", prices = {["default"] = 6.41, ["Ride"] = 28.67, ["Neon"] = 106.61, ["Mega"] = 579.89, ["Mega|Ride"] = 359.5, ["Mega|Fly|Ride"] = 479.07}},
    ["rbxassetid://14360919129"] = {name = "Flaming Zebra", prices = {["default"] = 9.19, ["Ride"] = 36.26, ["Fly|Ride"] = 233.05, ["Neon|Ride"] = 109.6, ["Neon|Fly|Ride"] = 569.22, ["Mega"] = 567.1, ["Mega|Ride"] = 527.66, ["Mega|Fly|Ride"] = 625.72}},
    ["rbxassetid://108242367048842"] = {name = "Honey Badger", prices = {["default"] = 334.69, ["Ride"] = 360.94, ["Fly|Ride"] = 699.49, ["Neon"] = 1312.5, ["Neon|Ride"] = 2131.9, ["Neon|Fly|Ride"] = 1329.02, ["Mega|Fly|Ride"] = 3148.69}},
    ["rbxassetid://11119262646"] = {name = "Evil Chickatrice", prices = {["default"] = 2.1, ["Ride"] = 26.23, ["Fly|Ride"] = 45.94, ["Neon"] = 43.31, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 211.74, ["Mega"] = 529.77, ["Mega|Ride"] = 277.15, ["Mega|Fly|Ride"] = 283.56}},
    ["rbxassetid://120631772928905"] = {name = "Subzero Scorpion", prices = {["default"] = 6.55, ["Ride"] = 52.33, ["Fly|Ride"] = 100.22, ["Neon"] = 28.67, ["Mega"] = 1277.01, ["Mega|Fly|Ride"] = 971.25}},
    ["rbxassetid://70394243440806"] = {name = "Ghostly Cat", prices = {["default"] = 6.43, ["Ride"] = 31.47, ["Fly|Ride"] = 157.5, ["Neon"] = 27.96, ["Neon|Ride"] = 53.65, ["Neon|Fly|Ride"] = 71.13, ["Mega"] = 120.95, ["Mega|Ride"] = 155.64, ["Mega|Fly|Ride"] = 206.07}},
    ["rbxassetid://108186720416551"] = {name = "Storm Condor", prices = {["default"] = 2.1, ["Ride"] = 31.49, ["Fly|Ride"] = 100.22, ["Neon"] = 10.39, ["Neon|Fly"] = 140.72, ["Neon|Ride"] = 61.74, ["Mega"] = 34.12, ["Mega|Fly"] = 125.79, ["Mega|Ride"] = 101.07, ["Mega|Fly|Ride"] = 136.45}},
    ["rbxassetid://11181152874"] = {name = "Mule", prices = {["default"] = 32.22, ["Ride"] = 46.26, ["Neon"] = 182.44, ["Neon|Ride"] = 196.75, ["Neon|Fly|Ride"] = 274.32, ["Mega"] = 2493.75, ["Mega|Ride"] = 932.65, ["Mega|Fly|Ride"] = 917.84}},
    ["rbxassetid://94781392732758"] = {name = "Onza", prices = {["default"] = 2.1, ["Fly"] = 582.78, ["Ride"] = 17.04, ["Fly|Ride"] = 72.1, ["Neon"] = 7.87, ["Neon|Fly"] = 42.67, ["Neon|Ride"] = 33.06, ["Neon|Fly|Ride"] = 103.62, ["Mega"] = 55.13, ["Mega|Ride"] = 61.14, ["Mega|Fly|Ride"] = 127.94}},
    ["rbxassetid://102763887893057"] = {name = "Cherub Chipmunk", prices = {["default"] = 2.1, ["Ride"] = 19.09, ["Neon"] = 3.68, ["Neon|Fly"] = 137.82, ["Neon|Ride"] = 33.03, ["Neon|Fly|Ride"] = 155.76, ["Mega"] = 24.94, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 141.58}},
    ["rbxassetid://104845330408668"] = {name = "Icy Porcupine", prices = {["default"] = 2.1, ["Fly"] = 90.57, ["Ride"] = 27.62, ["Fly|Ride"] = 262.5, ["Neon"] = 15.75, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 295.32, ["Mega"] = 74.63, ["Mega|Ride"] = 170.52, ["Mega|Fly|Ride"] = 213.21}},
    ["rbxassetid://12597275903"] = {name = "White Sand Dollar", prices = {["default"] = 55.94, ["Fly"] = 51.19, ["Ride"] = 76.76, ["Fly|Ride"] = 110.14, ["Neon"] = 284.59, ["Neon|Ride"] = 382.69, ["Neon|Fly|Ride"] = 718.6, ["Mega|Fly|Ride"] = 859.69}},
    ["rbxassetid://9901393350"] = {name = "Irish Water Spaniel", prices = {["default"] = 261.19, ["Ride"] = 282.63, ["Fly|Ride"] = 356.04, ["Neon"] = 1144.84, ["Neon|Ride"] = 1050, ["Neon|Fly|Ride"] = 1018.5, ["Mega"] = 12791.33, ["Mega|Fly|Ride"] = 7218.75}},
    ["rbxassetid://128640048014369"] = {name = "River Otter", prices = {["default"] = 3.83, ["Neon"] = 19.2, ["Neon|Ride"] = 93.28, ["Mega"] = 64.32, ["Mega|Ride"] = 155.19, ["Mega|Fly|Ride"] = 396.38}},
    ["rbxassetid://138984599254588"] = {name = "Tree Sasquatch", prices = {["default"] = 3.92, ["Ride"] = 126, ["Neon"] = 18.36, ["Neon|Fly|Ride"] = 1746.83, ["Mega"] = 105, ["Mega|Ride"] = 201.12, ["Mega|Fly|Ride"] = 426.39}},
    ["rbxassetid://15870220155"] = {name = "Vulture", prices = {["default"] = 2.1, ["Fly"] = 155.19, ["Ride"] = 55.13, ["Neon"] = 28.77, ["Mega"] = 475.79, ["Mega|Ride"] = 341.25}},
    ["rbxassetid://7734902490"] = {name = "Halloween Black Mummy Cat", prices = {["default"] = 2.1, ["Ride"] = 19.2, ["Fly|Ride"] = 52.5, ["Neon"] = 4.19, ["Neon|Ride"] = 20.88, ["Neon|Fly|Ride"] = 85.3, ["Mega"] = 41.97, ["Mega|Ride"] = 61.73, ["Mega|Fly|Ride"] = 118.52}},
    ["rbxassetid://116677376014234"] = {name = "Sunflower Friend", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 6.55, ["Mega"] = 45.85, ["Mega|Fly"] = 127.94}},
    ["rbxassetid://13186022212"] = {name = "Grinmoire", prices = {["default"] = 2.1, ["Fly"] = 59.07, ["Ride"] = 18.94, ["Fly|Ride"] = 45.4, ["Neon"] = 3.71, ["Neon|Ride"] = 44.31, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 30.8, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 283.4}},
    ["rbxassetid://11119263014"] = {name = "Chickatrice", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 13.12, ["Fly|Ride"] = 56.02, ["Neon"] = 8.76, ["Neon|Fly"] = 31.49, ["Neon|Ride"] = 23.68, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 127.95, ["Mega|Ride"] = 164.07, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://13104110160"] = {name = "Blue Ringed Octopus", prices = {["default"] = 31.86, ["Ride"] = 30.19, ["Fly|Ride"] = 84.27, ["Neon"] = 96.66, ["Mega"] = 360.93, ["Mega|Fly"] = 393.75, ["Mega|Ride"] = 341.25, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://16088265753"] = {name = "Flaming Fox", prices = {["default"] = 65.62, ["Fly"] = 582.75, ["Ride"] = 75.87, ["Fly|Ride"] = 118.13, ["Neon"] = 370.63, ["Neon|Ride"] = 295.32, ["Neon|Fly|Ride"] = 354.38, ["Mega"] = 3109.19, ["Mega|Ride"] = 1552.03, ["Mega|Fly|Ride"] = 1365}},
    ["rbxassetid://84105347355723"] = {name = "Gibbon", prices = {["default"] = 2.1, ["Ride"] = 21.33, ["Fly|Ride"] = 48.82, ["Neon"] = 3.82, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 262.82, ["Mega"] = 44.31, ["Mega|Ride"] = 91.35}},
    ["rbxassetid://9543194411"] = {name = "Swordfish", prices = {["default"] = 2.1, ["Fly"] = 22.11, ["Ride"] = 11.82, ["Fly|Ride"] = 39.3, ["Neon"] = 3.89, ["Neon|Ride"] = 15.81, ["Neon|Fly|Ride"] = 39.29, ["Mega"] = 28.8, ["Mega|Fly"] = 157.5, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 124.69}},
    ["rbxassetid://11706157391"] = {name = "Steppe Lion", prices = {["default"] = 2.1, ["Ride"] = 42.66, ["Neon"] = 26.25, ["Neon|Ride"] = 151.38, ["Mega"] = 581.44, ["Mega|Ride"] = 622.55, ["Mega|Fly|Ride"] = 490.23}},
    ["rbxassetid://18119064023"] = {name = "Bald Eagle", prices = {["default"] = 217.64, ["Fly"] = 312.38, ["Ride"] = 282.09, ["Fly|Ride"] = 328.12, ["Neon|Ride"] = 1492.34, ["Mega"] = 5685.75, ["Mega|Fly|Ride"] = 6822.04}},
    ["rbxassetid://6060991172"] = {name = "Lynx", prices = {["default"] = 19.69, ["Fly"] = 209.89, ["Ride"] = 60.87, ["Fly|Ride"] = 156.23, ["Neon"] = 280.35, ["Neon|Ride"] = 327.26, ["Neon|Fly|Ride"] = 318.73, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 723.69}},
    ["rbxassetid://10614198346"] = {name = "Pomeranian", prices = {["default"] = 2.1, ["Fly"] = 23.33, ["Ride"] = 26.25, ["Neon"] = 6.55, ["Neon|Ride"] = 39.34, ["Mega"] = 81.03, ["Mega|Ride"] = 111.23, ["Mega|Fly|Ride"] = 196.14}},
    ["rbxassetid://13663102008"] = {name = "Angler Fish", prices = {["default"] = 2.1, ["Fly"] = 212.02, ["Ride"] = 13.17, ["Fly|Ride"] = 291.1, ["Neon"] = 15.74, ["Neon|Ride"] = 85.29, ["Mega"] = 211.32, ["Mega|Ride"] = 436.03}},
    ["rbxassetid://5067925193"] = {name = "Toy Monkey", prices = {["default"] = 24.65, ["Fly"] = 260.05, ["Ride"] = 26.25, ["Fly|Ride"] = 59.07, ["Neon|Ride"] = 275.63, ["Neon|Fly|Ride"] = 295.71, ["Mega"] = 2558.28, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://15698960105"] = {name = "Kookaburra", prices = {["default"] = 77.44, ["Ride"] = 66.94, ["Fly|Ride"] = 131.25, ["Neon"] = 531.91, ["Neon|Ride"] = 466.33, ["Neon|Fly|Ride"] = 433.13, ["Mega"] = 1398.97, ["Mega|Fly|Ride"] = 2100}},
    ["rbxassetid://14266900917"] = {name = "Ring-tailed Lemur", prices = {["default"] = 202.13, ["Fly"] = 507.28, ["Ride"] = 236.24, ["Fly|Ride"] = 262.5, ["Neon"] = 979.28, ["Neon|Fly|Ride"] = 1043.57, ["Mega|Fly|Ride"] = 3053.19}},
    ["rbxassetid://10467419131"] = {name = "Leopard Cat", prices = {["default"] = 10.12, ["Ride"] = 49.6, ["Fly|Ride"] = 199.35, ["Neon"] = 68.25, ["Neon|Ride"] = 133.74, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 350.44, ["Mega|Ride"] = 374.27, ["Mega|Fly|Ride"] = 441.09}},
    ["rbxassetid://6498256485"] = {name = "Crab", prices = {["default"] = 2.1, ["Fly"] = 24.92, ["Ride"] = 11.81, ["Fly|Ride"] = 40.25, ["Neon"] = 7.82, ["Neon|Fly"] = 71.44, ["Neon|Ride"] = 19.88, ["Neon|Fly|Ride"] = 76.39, ["Mega"] = 69.01, ["Mega|Ride"] = 99.75, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://5721843587"] = {name = "Glyptodon", prices = {["default"] = 3.29, ["Fly"] = 33.48, ["Ride"] = 16.8, ["Fly|Ride"] = 46.65, ["Neon"] = 30.18, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 170.46, ["Mega|Ride"] = 183.58, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://13979141397"] = {name = "Giant Anteater", prices = {["default"] = 341.25, ["Ride"] = 286.13, ["Fly|Ride"] = 426.39, ["Neon"] = 1611.72, ["Neon|Ride"] = 1551.38, ["Neon|Fly|Ride"] = 918.75, ["Mega|Fly|Ride"] = 5969.3}},
    ["rbxassetid://109730629255705"] = {name = "Ruddy Duck", prices = {["default"] = 2.1, ["Ride"] = 46.92, ["Neon"] = 3.94, ["Neon|Ride"] = 209.86, ["Neon|Fly|Ride"] = 118125, ["Mega"] = 18.35, ["Mega|Ride"] = 118.12, ["Mega|Fly|Ride"] = 250.51}},
    ["rbxassetid://6498259006"] = {name = "Clownfish", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 13, ["Fly|Ride"] = 78.75, ["Neon"] = 16.7, ["Neon|Ride"] = 24.92, ["Neon|Fly|Ride"] = 78.68, ["Mega"] = 213.21, ["Mega|Ride"] = 138.84, ["Mega|Fly|Ride"] = 232.97}},
    ["rbxassetid://11758569695"] = {name = "Amami Rabbit", prices = {["default"] = 15.18, ["Ride"] = 141.64, ["Neon"] = 113.75, ["Neon|Ride"] = 99.65, ["Neon|Fly|Ride"] = 509.25, ["Mega"] = 367.49, ["Mega|Ride"] = 486.65, ["Mega|Fly|Ride"] = 562.58}},
    ["rbxassetid://11505509482"] = {name = "Ice Wolf", prices = {["default"] = 61.68, ["Fly"] = 283.48, ["Ride"] = 65.63, ["Fly|Ride"] = 114.07, ["Neon|Ride"] = 426.39, ["Neon|Fly|Ride"] = 426.57, ["Mega|Fly|Ride"] = 1243.92}},
    ["rbxassetid://9994480266"] = {name = "Royal Palace Spaniel", prices = {["default"] = 15.54, ["Fly"] = 25.45, ["Ride"] = 19.69, ["Fly|Ride"] = 46.65, ["Neon"] = 65.63, ["Neon|Ride"] = 54.38, ["Neon|Fly|Ride"] = 91.8, ["Mega"] = 711, ["Mega|Ride"] = 733.69, ["Mega|Fly|Ride"] = 381.9}},
    ["rbxassetid://100897154120273"] = {name = "Clumpty", prices = {["default"] = 2.1, ["Ride"] = 42.63, ["Neon"] = 2.1, ["Neon|Ride"] = 41.58, ["Neon|Fly|Ride"] = 181.23, ["Mega"] = 18.38, ["Mega|Fly|Ride"] = 426.39}},
    ["rbxassetid://11108831285"] = {name = "Ocelot", prices = {["default"] = 2.1, ["Fly"] = 39.16, ["Ride"] = 22.32, ["Fly|Ride"] = 39.38, ["Neon"] = 2.6, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 19.06, ["Neon|Fly|Ride"] = 68.11, ["Mega"] = 16.28, ["Mega|Fly"] = 46.33, ["Mega|Ride"] = 35.44, ["Mega|Fly|Ride"] = 90.46}},
    ["rbxassetid://99323773370664"] = {name = "Dire Wolf", prices = {["default"] = 5.93, ["Ride"] = 46.65, ["Fly|Ride"] = 131.14, ["Neon"] = 25.81, ["Neon|Fly"] = 116.13, ["Neon|Ride"] = 49.22, ["Neon|Fly|Ride"] = 142.85, ["Mega"] = 103.01, ["Mega|Ride"] = 127.94, ["Mega|Fly|Ride"] = 225.75}},
    ["rbxassetid://17649307413"] = {name = "Mini Pig", prices = {["default"] = 1244.25, ["Ride"] = 1181.25, ["Fly|Ride"] = 1466.07, ["Neon"] = 3959.79, ["Neon|Ride"] = 5542.91, ["Neon|Fly|Ride"] = 3412.49, ["Mega"] = 18334.22, ["Mega|Fly|Ride"] = 13636.88}},
    ["rbxassetid://12720029753"] = {name = "Border Collie", prices = {["default"] = 420, ["Ride"] = 452.82, ["Fly|Ride"] = 507.92, ["Neon|Ride"] = 1833.44, ["Neon|Fly|Ride"] = 1705.52, ["Mega"] = 13989.52, ["Mega|Fly|Ride"] = 6211.69}},
    ["rbxassetid://4440866760"] = {name = "Pig", prices = {["default"] = 259.62, ["Fly"] = 427.75, ["Ride"] = 279.76, ["Fly|Ride"] = 367.5, ["Neon"] = 612, ["Neon|Fly"] = 761.1, ["Neon|Ride"] = 767.49, ["Neon|Fly|Ride"] = 629.99, ["Mega|Fly|Ride"] = 2362.5}},
    ["rbxassetid://4506925854"] = {name = "Arctic Fox", prices = {["default"] = 261.19, ["Fly"] = 393.95, ["Ride"] = 299.79, ["Fly|Ride"] = 380.63, ["Neon"] = 753.63, ["Neon|Fly"] = 3109.19, ["Neon|Ride"] = 673.32, ["Neon|Fly|Ride"] = 721.88, ["Mega"] = 5685.75, ["Mega|Fly|Ride"] = 2962.28}},
    ["rbxassetid://11758575618"] = {name = "Black Moon Bear", prices = {["default"] = 2.1, ["Fly"] = 24.52, ["Ride"] = 16.01, ["Fly|Ride"] = 32.82, ["Neon"] = 4.55, ["Neon|Fly"] = 156.23, ["Neon|Ride"] = 31.16, ["Neon|Fly|Ride"] = 54.64, ["Mega"] = 51.85, ["Mega|Ride"] = 78.73, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://15547272520"] = {name = "Christmas Pudding Pup", prices = {["default"] = 223.13, ["Ride"] = 236.25, ["Fly|Ride"] = 354.38, ["Neon"] = 1097.94, ["Neon|Ride"] = 892.5, ["Neon|Fly|Ride"] = 905.63, ["Mega"] = 3695.64, ["Mega|Ride"] = 4688.03, ["Mega|Fly|Ride"] = 2814.1}},
    ["rbxassetid://78519945248690"] = {name = "Zombie Chick", prices = {["default"] = 2.1, ["Fly"] = 78.66, ["Ride"] = 17.07, ["Fly|Ride"] = 156.23, ["Neon"] = 7.2, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 62.91, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 231.67}},
    ["rbxassetid://10357178561"] = {name = "Ibis", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 13.12, ["Fly|Ride"] = 49.88, ["Neon"] = 4.56, ["Neon|Ride"] = 52.98, ["Neon|Fly|Ride"] = 63.97, ["Mega"] = 125.79, ["Mega|Ride"] = 132.57, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://96759122303055"] = {name = "Clubtail Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Neon"] = 3.94, ["Neon|Ride"] = 28.88, ["Mega"] = 31.49, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://12778628897"] = {name = "Karate Gorilla", prices = {["default"] = 41.97, ["Ride"] = 66.94, ["Fly|Ride"] = 459.38, ["Neon"] = 273, ["Neon|Ride"] = 420, ["Mega"] = 1165.8, ["Mega|Ride"] = 777.6, ["Mega|Fly|Ride"] = 992.4}},
    ["rbxassetid://13104121371"] = {name = "Poison Dart Frog", prices = {["default"] = 2.1, ["Fly"] = 65.6, ["Ride"] = 14.44, ["Neon"] = 157.5, ["Neon|Fly|Ride"] = 284.62, ["Mega"] = 142.86, ["Mega|Ride"] = 327.26}},
    ["rbxassetid://71881209536633"] = {name = "Humbug", prices = {["default"] = 2.1, ["Ride"] = 32.82, ["Neon"] = 2.1, ["Neon|Fly"] = 45.85, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 98.44, ["Mega"] = 21.15, ["Mega|Fly"] = 107.63, ["Mega|Ride"] = 66.68, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://11109314958"] = {name = "Ghost Wolf", prices = {["default"] = 2.1, ["Ride"] = 18.38, ["Fly|Ride"] = 32.82, ["Neon"] = 6.86, ["Neon|Fly"] = 86.44, ["Neon|Ride"] = 23.33, ["Neon|Fly|Ride"] = 61.51, ["Mega"] = 39.25, ["Mega|Fly"] = 167.81, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 102.35}},
    ["rbxassetid://16088267136"] = {name = "Wildfire Hawk", prices = {["default"] = 3.03, ["Fly"] = 57.56, ["Ride"] = 30.49, ["Fly|Ride"] = 52.5, ["Neon"] = 28.35, ["Neon|Ride"] = 52.49, ["Neon|Fly|Ride"] = 242.82, ["Mega"] = 237.57, ["Mega|Fly|Ride"] = 426.39}},
    ["rbxassetid://16898328648"] = {name = "Preppy Capuchin Monkey", prices = {["default"] = 9.91, ["Ride"] = 23.89, ["Neon"] = 131.25, ["Neon|Ride"] = 142.86, ["Neon|Fly|Ride"] = 139.91, ["Mega"] = 288.75, ["Mega|Ride"] = 341.12, ["Mega|Fly|Ride"] = 314.47}},
    ["rbxassetid://15921713413"] = {name = "Thorny Devil", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 19.69, ["Fly|Ride"] = 52.5, ["Neon"] = 24.9, ["Neon|Ride"] = 79.97, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 309.75, ["Mega|Ride"] = 426.39, ["Mega|Fly|Ride"] = 426.39}},
    ["rbxassetid://16441364976"] = {name = "Gold Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 26.23, ["Ride"] = 17.31, ["Fly|Ride"] = 84, ["Neon"] = 3.82, ["Neon|Ride"] = 25.59, ["Neon|Fly|Ride"] = 170.57, ["Mega"] = 44.63, ["Mega|Ride"] = 124.95, ["Mega|Fly|Ride"] = 185.5}},
    ["rbxassetid://8077189117"] = {name = "Puffin", prices = {["default"] = 144.38, ["Fly"] = 183.75, ["Ride"] = 168, ["Fly|Ride"] = 249.38, ["Neon"] = 1231.17, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 782.42, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 4974.77, ["Mega|Fly|Ride"] = 3251.14}},
    ["rbxassetid://8663441120"] = {name = "Lunar Tiger", prices = {["default"] = 2.1, ["Fly"] = 18.32, ["Ride"] = 13.13, ["Fly|Ride"] = 48.69, ["Neon"] = 3.86, ["Neon|Ride"] = 16.4, ["Neon|Fly|Ride"] = 60.43, ["Mega"] = 28.8, ["Mega|Ride"] = 37.34, ["Mega|Fly|Ride"] = 93.82}},
    ["rbxassetid://17174216294"] = {name = "Skunk", prices = {["default"] = 7.12, ["Fly"] = 93.26, ["Ride"] = 69.57, ["Fly|Ride"] = 94.5, ["Neon"] = 31.4, ["Neon|Ride"] = 115.14, ["Neon|Fly|Ride"] = 297.29, ["Mega"] = 311.28, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 425.33}},
    ["rbxassetid://13981141292"] = {name = "Kiwi", prices = {["default"] = 17.07, ["Ride"] = 69.25, ["Fly|Ride"] = 170.63, ["Neon"] = 253.46, ["Neon|Ride"] = 354.38, ["Neon|Fly|Ride"] = 430.65, ["Mega"] = 696.94, ["Mega|Ride"] = 668.36, ["Mega|Fly|Ride"] = 816.54}},
    ["rbxassetid://3409443617"] = {name = "Meerkat", prices = {["default"] = 156.65, ["Fly"] = 206.07, ["Ride"] = 196.74, ["Fly|Ride"] = 284.62, ["Neon"] = 716.63, ["Neon|Ride"] = 652.57, ["Neon|Fly|Ride"] = 839.99, ["Mega|Ride"] = 2939.89, ["Mega|Fly|Ride"] = 2983.59}},
    ["rbxassetid://99042906016947"] = {name = "Seafoam Butterfly", prices = {["default"] = 12.48, ["Neon"] = 50.12, ["Neon|Ride"] = 100.22, ["Mega"] = 326.17, ["Mega|Ride"] = 347.51, ["Mega|Fly|Ride"] = 711}},
    ["rbxassetid://15504847683"] = {name = "Gingerbread Hare", prices = {["default"] = 14.97, ["Ride"] = 70.91, ["Fly|Ride"] = 170.57, ["Neon"] = 166.52, ["Neon|Ride"] = 338.58, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 619.5, ["Mega|Ride"] = 898.84, ["Mega|Fly|Ride"] = 852.77}},
    ["rbxassetid://15302316802"] = {name = "Peppermint Penguin", prices = {["default"] = 997.5, ["Fly"] = 1256.47, ["Ride"] = 927.65, ["Fly|Ride"] = 1089.38, ["Neon|Ride"] = 6395.67, ["Neon|Fly|Ride"] = 3837.75, ["Mega"] = 18641.21, ["Mega|Fly|Ride"] = 15748.69}},
    ["rbxassetid://10318106124"] = {name = "Scarlet Butterfly", prices = {["default"] = 7.93, ["Fly"] = 15.73, ["Ride"] = 27.5, ["Fly|Ride"] = 59.07, ["Neon"] = 26.84, ["Neon|Fly"] = 111.57, ["Neon|Ride"] = 77.67, ["Neon|Fly|Ride"] = 200.82, ["Mega"] = 213.21, ["Mega|Fly"] = 569.22, ["Mega|Ride"] = 176.96, ["Mega|Fly|Ride"] = 532.35}},
    ["rbxassetid://14145989411"] = {name = "Toy Poodle", prices = {["default"] = 3.93, ["Fly"] = 14067.08, ["Ride"] = 35.55, ["Neon"] = 13.13, ["Neon|Ride"] = 63.95, ["Neon|Fly|Ride"] = 144.74, ["Mega"] = 270.77, ["Mega|Ride"] = 314.47, ["Mega|Fly|Ride"] = 426.39}},
    ["rbxassetid://82833859118891"] = {name = "Snowy Mammoth", prices = {["default"] = 2.1, ["Fly"] = 93.26, ["Ride"] = 22.31, ["Fly|Ride"] = 942.38, ["Neon"] = 6.56, ["Neon|Ride"] = 34.12, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 72.1, ["Mega|Ride"] = 135.71, ["Mega|Fly|Ride"] = 362.25}},
    ["rbxassetid://12917346501"] = {name = "Happy Duckling", prices = {["default"] = 12.59, ["Fly"] = 39.38, ["Ride"] = 32.82, ["Fly|Ride"] = 127.94, ["Neon"] = 69.34, ["Neon|Ride"] = 65.58, ["Neon|Fly|Ride"] = 186.96, ["Mega"] = 327.26, ["Mega|Ride"] = 288.74, ["Mega|Fly|Ride"] = 364.88}},
    ["rbxassetid://7064993901"] = {name = "2021 Uplift Butterfly", prices = {["default"] = 2.1, ["Fly"] = 12.8, ["Ride"] = 15.75, ["Fly|Ride"] = 38.99, ["Neon"] = 11.24, ["Neon|Fly"] = 42.66, ["Neon|Ride"] = 19.57, ["Neon|Fly|Ride"] = 78.3, ["Mega"] = 198.12, ["Mega|Fly|Ride"] = 219.08}},
    ["rbxassetid://10926054144"] = {name = "Slug", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Neon"] = 6.57, ["Neon|Fly"] = 13125, ["Neon|Ride"] = 26.23, ["Neon|Fly|Ride"] = 77.6, ["Mega"] = 68.03, ["Mega|Ride"] = 88.49, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://11571113906"] = {name = "Glacier Moth", prices = {["default"] = 87.94, ["Ride"] = 213.15, ["Fly|Ride"] = 264.36, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 782.42, ["Mega|Fly|Ride"] = 3097.64}},
    ["rbxassetid://73641371341710"] = {name = "Ice Cube", prices = {["default"] = 2.1, ["Ride"] = 26.23, ["Neon"] = 7.64, ["Neon|Fly"] = 78.12, ["Neon|Ride"] = 26.31, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 65.63, ["Mega|Fly"] = 142.86, ["Mega|Ride"] = 85.3, ["Mega|Fly|Ride"] = 177.19}},
    ["rbxassetid://13077767764"] = {name = "Eel", prices = {["default"] = 2.1, ["Fly"] = 408.19, ["Ride"] = 42.65, ["Neon"] = 26.25, ["Neon|Ride"] = 313.38, ["Neon|Fly|Ride"] = 108.94, ["Mega"] = 177.19, ["Mega|Ride"] = 196.01, ["Mega|Fly|Ride"] = 330.75}},
    ["rbxassetid://134995672989153"] = {name = "Hammerhead Shark", prices = {["default"] = 2.1, ["Fly"] = 60.03, ["Ride"] = 20.98, ["Neon"] = 11.33, ["Neon|Ride"] = 49.05, ["Neon|Fly|Ride"] = 203.03, ["Mega"] = 78.66, ["Mega|Ride"] = 98.44, ["Mega|Fly|Ride"] = 325.18}},
    ["rbxassetid://15555939727"] = {name = "Snow Monkey", prices = {["default"] = 91.8, ["Fly"] = 262.5, ["Ride"] = 163.77, ["Fly|Ride"] = 331.1, ["Neon"] = 388.5, ["Neon|Ride"] = 518.7, ["Neon|Fly|Ride"] = 546, ["Mega"] = 1368.66, ["Mega|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 1449.7}},
    ["rbxassetid://11758575992"] = {name = "Water Rabbit", prices = {["default"] = 24.49, ["Ride"] = 98.09, ["Fly|Ride"] = 530.25, ["Neon"] = 97.11, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 367.5, ["Mega"] = 572.25, ["Mega|Ride"] = 446.25, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://90987982535884"] = {name = "Great Pyrenees", prices = {["default"] = 19.69, ["Fly"] = 71.43, ["Ride"] = 31.27, ["Neon"] = 74.76, ["Neon|Ride"] = 136.27, ["Neon|Fly|Ride"] = 179.55, ["Mega"] = 383.75, ["Mega|Ride"] = 413.44, ["Mega|Fly|Ride"] = 425.25}},
    ["rbxassetid://84560154336174"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 31.4, ["Neon"] = 2.1, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 33.33, ["Mega"] = 22.15, ["Mega|Ride"] = 74.67, ["Mega|Fly|Ride"] = 191.88}},
    ["rbxassetid://4506847061"] = {name = "Reindeer", prices = {["default"] = 65.58, ["Fly"] = 86.63, ["Ride"] = 87.93, ["Fly|Ride"] = 194.22, ["Neon"] = 249.38, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 339.63, ["Neon|Fly|Ride"] = 262.24, ["Mega|Fly|Ride"] = 1179.94}},
    ["rbxassetid://98687388677942"] = {name = "Moonpine", prices = {["default"] = 2.1, ["Ride"] = 19.28, ["Neon"] = 6.38, ["Neon|Fly|Ride"] = 588, ["Mega"] = 57.58}},
    ["rbxassetid://11109032702"] = {name = "Green Amazon", prices = {["default"] = 17.51, ["Fly"] = 26.25, ["Ride"] = 20.98, ["Fly|Ride"] = 71.08, ["Neon"] = 44.82, ["Neon|Ride"] = 54.38, ["Neon|Fly|Ride"] = 249.44, ["Mega"] = 296.63, ["Mega|Ride"] = 281.43, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://3743730108"] = {name = "Black Panther", prices = {["default"] = 39.8, ["Ride"] = 61.69, ["Fly|Ride"] = 138.59, ["Neon"] = 211.77, ["Neon|Ride"] = 188.99, ["Neon|Fly|Ride"] = 232.51, ["Mega"] = 840, ["Mega|Fly|Ride"] = 1053.17}},
    ["rbxassetid://3181727398"] = {name = "Chocolate Labrador", prices = {["default"] = 2.1, ["Fly"] = 10.06, ["Ride"] = 11.44, ["Fly|Ride"] = 26.24, ["Neon"] = 2.1, ["Neon|Fly"] = 16, ["Neon|Ride"] = 12.77, ["Neon|Fly|Ride"] = 36.46, ["Mega"] = 21, ["Mega|Fly"] = 36.04, ["Mega|Ride"] = 28.67, ["Mega|Fly|Ride"] = 57.7}},
    ["rbxassetid://134636987874448"] = {name = "Nebula Snake", prices = {["default"] = 2.1, ["Ride"] = 24.94, ["Fly|Ride"] = 98.65, ["Neon"] = 8.97, ["Neon|Ride"] = 21.06, ["Neon|Fly|Ride"] = 96.93, ["Mega"] = 98.44, ["Mega|Fly|Ride"] = 410.06}},
    ["rbxassetid://13104122150"] = {name = "Hippo", prices = {["default"] = 12.47, ["Ride"] = 33.44, ["Fly|Ride"] = 142.86, ["Neon"] = 111.57, ["Neon|Ride"] = 311.28, ["Neon|Fly|Ride"] = 621, ["Mega"] = 505.8, ["Mega|Ride"] = 509.24, ["Mega|Fly|Ride"] = 590.55}},
    ["rbxassetid://103821295208934"] = {name = "Black Rhino", prices = {["default"] = 2.1, ["Ride"] = 15.89, ["Fly|Ride"] = 213.21, ["Neon"] = 2.1, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 18.27, ["Mega|Ride"] = 38.28, ["Mega|Fly|Ride"] = 332.73}},
    ["rbxassetid://14782580070"] = {name = "Undead Elk", prices = {["default"] = 2.63, ["Fly"] = 210, ["Ride"] = 27.35, ["Fly|Ride"] = 59.07, ["Neon"] = 17, ["Neon|Ride"] = 68.25, ["Neon|Fly|Ride"] = 199.35, ["Mega"] = 383.75, ["Mega|Fly"] = 787.5, ["Mega|Ride"] = 282.19, ["Mega|Fly|Ride"] = 422}},
    ["rbxassetid://8566683782"] = {name = "Giant Blue Scarab", prices = {["default"] = 9.65, ["Fly"] = 42.37, ["Ride"] = 17.43, ["Fly|Ride"] = 36.26, ["Neon"] = 71.8, ["Neon|Ride"] = 76.92, ["Neon|Fly|Ride"] = 114.07, ["Mega|Fly|Ride"] = 383.75}},
    ["rbxassetid://14850232913"] = {name = "Cute-A-Cabra", prices = {["default"] = 3.47, ["Ride"] = 27.72, ["Fly|Ride"] = 78.89, ["Neon"] = 15.58, ["Neon|Fly"] = 699.57, ["Neon|Ride"] = 39.22, ["Mega"] = 168, ["Mega|Ride"] = 216.57, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://15508248825"] = {name = "Eggnog Dog", prices = {["default"] = 13.13, ["Fly"] = 2131.39, ["Ride"] = 31.38, ["Neon"] = 52.5, ["Neon|Ride"] = 194.71, ["Neon|Fly|Ride"] = 6217.18, ["Mega"] = 233.29, ["Mega|Ride"] = 288.75, ["Mega|Fly|Ride"] = 330.85}},
    ["rbxassetid://17822797244"] = {name = "Orange Betta Fish", prices = {["default"] = 2.1, ["Fly"] = 32.82, ["Ride"] = 17.71, ["Fly|Ride"] = 126.3, ["Neon"] = 5.02, ["Neon|Ride"] = 39.38, ["Mega"] = 77.78, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 270.69}},
    ["rbxassetid://9922274393"] = {name = "Retired Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://103431939950304"] = {name = "Pink Dog", prices = {["default"] = 2.1, ["Ride"] = 39.38, ["Neon"] = 2.63, ["Mega"] = 20.99, ["Mega|Ride"] = 124.68}},
    ["rbxassetid://15227882502"] = {name = "Christmas Future Egg", prices = {["default"] = 31.49}},
    ["rbxassetid://12597276740"] = {name = "Red Sand Dollar", prices = {["default"] = 39.38, ["Fly"] = 91.88, ["Ride"] = 67.16, ["Fly|Ride"] = 110.67, ["Neon"] = 210, ["Neon|Ride"] = 255.85, ["Neon|Fly|Ride"] = 1065.95, ["Mega|Ride"] = 702.48, ["Mega|Fly|Ride"] = 750.75}},
    ["rbxassetid://136447612467002"] = {name = "Glyptodon Ducky", prices = {["default"] = 2.1, ["Fly|Ride"] = 140.59, ["Neon"] = 2.1, ["Mega"] = 20.98, ["Mega|Ride"] = 85.3, ["Mega|Fly|Ride"] = 168}},
    ["rbxassetid://101033810950061"] = {name = "Sea Slug", prices = {["default"] = 498.21, ["Fly"] = 466.23, ["Ride"] = 511.88, ["Fly|Ride"] = 654.94, ["Neon"] = 1606.4, ["Neon|Ride"] = 2345.09, ["Neon|Fly|Ride"] = 1312.5, ["Mega"] = 17055.09, ["Mega|Fly|Ride"] = 5678.29}},
    ["rbxassetid://14353536658"] = {name = "Birthday Butterfly 2023", prices = {["default"] = 65.63, ["Fly"] = 26.24, ["Ride"] = 38.96, ["Fly|Ride"] = 78.89, ["Neon"] = 22.97, ["Neon|Ride"] = 98.22, ["Neon|Fly|Ride"] = 233.18, ["Mega|Fly|Ride"] = 507.35}},
    ["rbxassetid://9938967851"] = {name = "Tan Chow-Chow", prices = {["default"] = 2.1, ["Fly"] = 91.88, ["Ride"] = 15.65, ["Fly|Ride"] = 52.5, ["Neon"] = 23.26, ["Neon|Ride"] = 35.47, ["Neon|Fly|Ride"] = 61.69, ["Mega"] = 279.46, ["Mega|Ride"] = 151.82, ["Mega|Fly|Ride"] = 229.69}},
    ["rbxassetid://14448124117"] = {name = "Chipmunk", prices = {["default"] = 9.19, ["Ride"] = 59.07, ["Fly|Ride"] = 85.32, ["Neon"] = 88.49, ["Neon|Ride"] = 84.96, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 796.27, ["Mega|Ride"] = 446.25, ["Mega|Fly|Ride"] = 538.13}},
    ["rbxassetid://13104108894"] = {name = "Lammergeier", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 31.49, ["Fly|Ride"] = 393.75, ["Neon"] = 32.81, ["Neon|Ride"] = 71.44, ["Mega"] = 229.69, ["Mega|Ride"] = 144.98, ["Mega|Fly|Ride"] = 708.75}},
    ["rbxassetid://14446659851"] = {name = "Raccoon", prices = {["default"] = 6.57, ["Ride"] = 50.11, ["Fly|Ride"] = 156.23, ["Neon"] = 39.35, ["Neon|Ride"] = 156.23, ["Neon|Fly|Ride"] = 547.92, ["Mega"] = 483.95, ["Mega|Ride"] = 311.28, ["Mega|Fly|Ride"] = 488.92}},
    ["rbxassetid://84477079324217"] = {name = "Peachick", prices = {["default"] = 3.15, ["Fly"] = 105, ["Ride"] = 25.03, ["Fly|Ride"] = 131.25, ["Neon"] = 14.95, ["Neon|Ride"] = 46.65, ["Neon|Fly|Ride"] = 186.55, ["Mega"] = 157.5, ["Mega|Fly"] = 492.48, ["Mega|Ride"] = 276.09, ["Mega|Fly|Ride"] = 369.65}},
    ["rbxassetid://9718162456"] = {name = "Donkey", prices = {["default"] = 2.1, ["Fly"] = 28.79, ["Ride"] = 10.28, ["Fly|Ride"] = 76.76, ["Neon"] = 2.1, ["Neon|Fly"] = 41.99, ["Neon|Ride"] = 11.68, ["Neon|Fly|Ride"] = 59.76, ["Mega"] = 13.02, ["Mega|Fly"] = 37.32, ["Mega|Ride"] = 28.77, ["Mega|Fly|Ride"] = 84}},
    ["rbxassetid://93800993117604"] = {name = "Love Bird", prices = {["default"] = 4.65, ["Ride"] = 39.3, ["Fly|Ride"] = 157.94, ["Neon"] = 21.33, ["Neon|Fly"] = 389.4, ["Neon|Ride"] = 85.3, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 125.93, ["Mega|Ride"] = 223.86, ["Mega|Fly|Ride"] = 366.19}},
    ["rbxassetid://13665143675"] = {name = "Lion Cub", prices = {["default"] = 247.58, ["Ride"] = 276.94, ["Fly|Ride"] = 359.63, ["Neon"] = 1480.5, ["Neon|Ride"] = 954.03, ["Neon|Fly|Ride"] = 995.6, ["Mega|Fly|Ride"] = 3281.25}},
    ["rbxassetid://13883284001"] = {name = "Ice Cream Hermit Crab", prices = {["default"] = 65.63, ["Ride"] = 99.86, ["Fly|Ride"] = 7816.57, ["Neon"] = 394.05, ["Neon|Ride"] = 405.07, ["Neon|Fly|Ride"] = 511.66, ["Mega"] = 4263.79, ["Mega|Ride"] = 1705.52, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://8938701212"] = {name = "Woodpecker", prices = {["default"] = 2.1, ["Fly"] = 40.81, ["Ride"] = 12.38, ["Fly|Ride"] = 35.63, ["Neon"] = 2.63, ["Neon|Ride"] = 17.38, ["Neon|Fly|Ride"] = 49.01, ["Mega|Fly"] = 212.15, ["Mega|Ride"] = 92.35, ["Mega|Fly|Ride"] = 157.77}},
    ["rbxassetid://4800190034"] = {name = "Toucan", prices = {["default"] = 2.1, ["Fly"] = 17, ["Ride"] = 12.17, ["Fly|Ride"] = 31.49, ["Neon"] = 4.5, ["Neon|Fly"] = 28.59, ["Neon|Ride"] = 19.02, ["Neon|Fly|Ride"] = 53.23, ["Mega"] = 62.97, ["Mega|Fly"] = 142.86, ["Mega|Ride"] = 93.19, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://15886122789"] = {name = "Deathstalker Scorpion", prices = {["default"] = 2.1, ["Ride"] = 18.34, ["Fly|Ride"] = 98.44, ["Neon"] = 12.42, ["Neon|Fly|Ride"] = 213.21, ["Mega"] = 131.25}},
    ["rbxassetid://12139402705"] = {name = "Sheeeeep", prices = {["default"] = 222.53, ["Ride"] = 204.75, ["Fly|Ride"] = 264.36, ["Neon"] = 2177.72, ["Neon|Ride"] = 1108.59, ["Neon|Fly|Ride"] = 984.38, ["Mega|Fly|Ride"] = 4380.68}},
    ["rbxassetid://7126720389"] = {name = "Hydra", prices = {["default"] = 2.1, ["Fly"] = 16.65, ["Ride"] = 17.07, ["Fly|Ride"] = 34.13, ["Neon"] = 15.58, ["Neon|Fly"] = 156.23, ["Neon|Ride"] = 21.32, ["Neon|Fly|Ride"] = 75.13, ["Mega"] = 264.65, ["Mega|Ride"] = 170.57, ["Mega|Fly|Ride"] = 301.88}},
    ["rbxassetid://17662289865"] = {name = "Punk Pony", prices = {["default"] = 3.93, ["Fly|Ride"] = 213.21, ["Neon"] = 11.82, ["Neon|Ride"] = 75.7, ["Mega"] = 142.86, ["Mega|Ride"] = 154.92, ["Mega|Fly|Ride"] = 289.13}},
    ["rbxassetid://84009422958505"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Ride"] = 19.2, ["Neon"] = 6.99, ["Neon|Ride"] = 20.97, ["Neon|Fly|Ride"] = 84.91, ["Mega"] = 26.25, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 380.63}},
    ["rbxassetid://9473352533"] = {name = "Space Whale", prices = {["default"] = 10.39, ["Fly"] = 54.6, ["Ride"] = 19.69, ["Fly|Ride"] = 52.5, ["Neon"] = 40.69, ["Neon|Ride"] = 70.14, ["Neon|Fly|Ride"] = 328.12, ["Mega"] = 572.44, ["Mega|Ride"] = 412.54, ["Mega|Fly|Ride"] = 436.41}},
    ["rbxassetid://71528203783155"] = {name = "Pupcake", prices = {["default"] = 40.66, ["Ride"] = 64.46, ["Fly|Ride"] = 169.15, ["Neon"] = 78.68, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 235.8, ["Mega"] = 322.88, ["Mega|Fly"] = 2238.5, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://4440867010"] = {name = "Drake", prices = {["default"] = 22.3, ["Fly"] = 156.2, ["Ride"] = 32.82, ["Fly|Ride"] = 62.95, ["Neon"] = 72.19, ["Neon|Ride"] = 179.09, ["Neon|Fly|Ride"] = 208.59, ["Mega|Ride"] = 783.12, ["Mega|Fly|Ride"] = 732.33}},
    ["rbxassetid://9708962205"] = {name = "Parakeet", prices = {["default"] = 2.1, ["Fly"] = 8.59, ["Ride"] = 10.53, ["Fly|Ride"] = 29.98, ["Neon"] = 2.1, ["Neon|Fly"] = 22.91, ["Neon|Ride"] = 15.39, ["Neon|Fly|Ride"] = 46.34, ["Mega"] = 17.07, ["Mega|Ride"] = 30.19, ["Mega|Fly|Ride"] = 70.35}},
    ["rbxassetid://4883302468"] = {name = "Shrew", prices = {["default"] = 182.44, ["Ride"] = 199.32, ["Fly|Ride"] = 242.82, ["Neon"] = 918.49, ["Neon|Ride"] = 668.36, ["Neon|Fly|Ride"] = 923.12, ["Mega|Fly|Ride"] = 2972.82}},
    ["rbxassetid://11507151679"] = {name = "Irish Elk", prices = {["default"] = 7.65, ["Fly"] = 65.63, ["Ride"] = 36.01, ["Fly|Ride"] = 106.61, ["Neon"] = 96.5, ["Neon|Ride"] = 114.07, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 307, ["Mega|Ride"] = 305.97, ["Mega|Fly|Ride"] = 387.19}},
    ["rbxassetid://17163957321"] = {name = "Blue Jay", prices = {["default"] = 2.1, ["Fly"] = 21.23, ["Ride"] = 19.69, ["Fly|Ride"] = 59.07, ["Neon"] = 7.01, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 70.9, ["Mega"] = 58.59, ["Mega|Fly"] = 111.57, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 153.92}},
    ["rbxassetid://8705079225"] = {name = "Abyssinian Cat", prices = {["default"] = 2.1, ["Fly"] = 28.79, ["Ride"] = 15.88, ["Fly|Ride"] = 42.66, ["Neon"] = 2.1, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 20.11, ["Neon|Fly|Ride"] = 96.42, ["Mega"] = 19.68, ["Mega|Fly"] = 127.94, ["Mega|Ride"] = 39.65, ["Mega|Fly|Ride"] = 99.8}},
    ["rbxassetid://17059483392"] = {name = "Velociraptor", prices = {["default"] = 2.1, ["Ride"] = 21, ["Fly|Ride"] = 142.86, ["Neon"] = 16.69, ["Neon|Ride"] = 51.18, ["Neon|Fly|Ride"] = 114.07, ["Mega"] = 114.19, ["Mega|Fly|Ride"] = 443.63}},
    ["rbxassetid://16548686870"] = {name = "Hamster", prices = {["default"] = 9.17, ["Fly"] = 18.67, ["Ride"] = 21, ["Fly|Ride"] = 41.29, ["Neon"] = 31.84, ["Neon|Ride"] = 57.58, ["Neon|Fly|Ride"] = 105.77, ["Mega"] = 314.47, ["Mega|Ride"] = 249.38, ["Mega|Fly|Ride"] = 273.73}},
    ["rbxassetid://13883285383"] = {name = "Castle Hermit Crab", prices = {["default"] = 6.41, ["Ride"] = 39.38, ["Neon"] = 53.24, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 275.63, ["Mega|Ride"] = 181.64, ["Mega|Fly|Ride"] = 311.28}},
    ["rbxassetid://82240382561696"] = {name = "Cocoadile", prices = {["default"] = 2.1, ["Ride"] = 28, ["Neon"] = 3.92, ["Neon|Fly"] = 71.44, ["Neon|Ride"] = 20.9, ["Mega"] = 20.97, ["Mega|Ride"] = 56.99, ["Mega|Fly|Ride"] = 153.45}},
    ["rbxassetid://74702714943302"] = {name = "Grave Owl", prices = {["default"] = 6.57, ["Ride"] = 24.75, ["Fly|Ride"] = 95.94, ["Neon"] = 28.8, ["Neon|Fly"] = 102.38, ["Neon|Ride"] = 28.8, ["Neon|Fly|Ride"] = 100.22, ["Mega"] = 118.13, ["Mega|Ride"] = 135.39, ["Mega|Fly|Ride"] = 255.85}},
    ["rbxassetid://97556530589327"] = {name = "Bison", prices = {["default"] = 2.1, ["Ride"] = 31.49, ["Neon"] = 3.89, ["Neon|Ride"] = 70.46, ["Mega"] = 18.23, ["Mega|Ride"] = 56.66, ["Mega|Fly|Ride"] = 155.7}},
    ["rbxassetid://11694855214"] = {name = "Shetland Pony Dark Brown", prices = {["default"] = 2.1, ["Fly"] = 40.01, ["Ride"] = 13.55, ["Fly|Ride"] = 44.58, ["Neon"] = 5.25, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 56.33, ["Mega|Ride"] = 64.11, ["Mega|Fly|Ride"] = 195.57}},
    ["rbxassetid://14398823196"] = {name = "Alpaca", prices = {["default"] = 918.75, ["Ride"] = 1042.13, ["Fly|Ride"] = 1307.72, ["Neon"] = 4903.36, ["Neon|Fly|Ride"] = 3937.5, ["Mega|Fly|Ride"] = 20251.85}},
    ["rbxassetid://5721843716"] = {name = "Pterodactyl", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 13, ["Fly|Ride"] = 26.23, ["Neon"] = 12.22, ["Neon|Ride"] = 28.38, ["Neon|Fly|Ride"] = 70.88, ["Mega|Ride"] = 213.21, ["Mega|Fly|Ride"] = 149.63}},
    ["rbxassetid://82057257613990"] = {name = "Unicorn Ducky", prices = {["default"] = 2.1, ["Ride"] = 22.92, ["Neon"] = 6.57, ["Neon|Ride"] = 39.37, ["Mega"] = 40.48, ["Mega|Fly"] = 315, ["Mega|Ride"] = 89.25, ["Mega|Fly|Ride"] = 213.04}},
    ["rbxassetid://4708551366"] = {name = "Frog", prices = {["default"] = 7.4, ["Ride"] = 21.33, ["Fly|Ride"] = 39.29, ["Neon"] = 25.47, ["Neon|Ride"] = 39.15, ["Neon|Fly|Ride"] = 87.28, ["Mega"] = 382.69, ["Mega|Ride"] = 228.13, ["Mega|Fly|Ride"] = 280.09}},
    ["rbxassetid://4800189682"] = {name = "Starfish", prices = {["default"] = 2.1, ["Fly"] = 36.25, ["Ride"] = 11.79, ["Fly|Ride"] = 38.07, ["Neon"] = 5.09, ["Neon|Fly"] = 35.12, ["Neon|Ride"] = 17.04, ["Neon|Fly|Ride"] = 56.39, ["Mega"] = 61.69, ["Mega|Ride"] = 99.65, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://16736753854"] = {name = "Candy Cane Snail", prices = {["default"] = 42.09, ["Ride"] = 82.69, ["Fly|Ride"] = 373.07, ["Neon"] = 169.8, ["Neon|Ride"] = 341.25, ["Mega"] = 1060.63, ["Mega|Ride"] = 774.38, ["Mega|Fly|Ride"] = 987.08}},
    ["rbxassetid://10393730410"] = {name = "Orca", prices = {["default"] = 2.1, ["Fly"] = 28.79, ["Ride"] = 14.43, ["Fly|Ride"] = 62.35, ["Neon"] = 3.94, ["Neon|Ride"] = 21.17, ["Neon|Fly|Ride"] = 105, ["Mega"] = 55.9, ["Mega|Ride"] = 125.78, ["Mega|Fly|Ride"] = 264.65}},
    ["rbxassetid://111642509798043"] = {name = "Toxic Kaijunior", prices = {["default"] = 2.1, ["Fly"] = 73.41, ["Ride"] = 16.49, ["Fly|Ride"] = 131.25, ["Neon"] = 25.41, ["Neon|Fly"] = 46.65, ["Neon|Ride"] = 46.52, ["Neon|Fly|Ride"] = 122.16, ["Mega"] = 105, ["Mega|Ride"] = 156.66, ["Mega|Fly|Ride"] = 137.82}},
    ["rbxassetid://14146181621"] = {name = "Tawny Frogmouth", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 131.24, ["Fly|Ride"] = 65.63, ["Neon"] = 16.96, ["Neon|Fly"] = 62.97, ["Mega"] = 106.61}},
    ["rbxassetid://9474010501"] = {name = "Ribbon Seal", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 13.13, ["Neon"] = 3.83, ["Neon|Ride"] = 19.57, ["Neon|Fly|Ride"] = 90.46, ["Mega"] = 27.43, ["Mega|Fly"] = 108.94, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 171.94}},
    ["rbxassetid://6776872152"] = {name = "Red Squirrel", prices = {["default"] = 14.42, ["Fly"] = 19.59, ["Ride"] = 19.56, ["Fly|Ride"] = 32.82, ["Neon|Ride"] = 121.26, ["Neon|Fly|Ride"] = 131.78, ["Mega|Ride"] = 527.66, ["Mega|Fly|Ride"] = 398.68}},
    ["rbxassetid://84140820920420"] = {name = "Siamese Cat", prices = {["default"] = 682.5, ["Ride"] = 729.75, ["Fly|Ride"] = 846.57, ["Neon"] = 1904.44, ["Neon|Ride"] = 1821.75, ["Neon|Fly|Ride"] = 1903.13, ["Mega"] = 7817.64, ["Mega|Fly|Ride"] = 4725}},
    ["rbxassetid://3181727773"] = {name = "Bunny", prices = {["default"] = 2.1, ["Fly"] = 21.17, ["Ride"] = 11.68, ["Fly|Ride"] = 40.95, ["Neon"] = 3.72, ["Neon|Fly"] = 28.23, ["Neon|Ride"] = 14.46, ["Neon|Fly|Ride"] = 43.53, ["Mega"] = 31.38, ["Mega|Ride"] = 43.6, ["Mega|Fly|Ride"] = 105.56}},
    ["rbxassetid://17120012859"] = {name = "Praying Mantis", prices = {["default"] = 5.92, ["Fly"] = 19.69, ["Ride"] = 17.04, ["Fly|Ride"] = 116.82, ["Neon"] = 32.8, ["Neon|Ride"] = 125.99, ["Neon|Fly|Ride"] = 169.51, ["Mega"] = 144.38, ["Mega|Ride"] = 205.73, ["Mega|Fly|Ride"] = 381.63}},
    ["rbxassetid://4440866528"] = {name = "Turkey", prices = {["default"] = 49.69, ["Fly"] = 127.39, ["Ride"] = 74.23, ["Fly|Ride"] = 155.07, ["Neon"] = 497.81, ["Neon|Ride"] = 307.13, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 2954.14, ["Mega|Fly|Ride"] = 1396.4}},
    ["rbxassetid://9287841987"] = {name = "Black Springer Spaniel", prices = {["default"] = 39.37, ["Ride"] = 44.61, ["Fly|Ride"] = 110.76, ["Neon"] = 142.86, ["Neon|Ride"] = 88.02, ["Neon|Fly|Ride"] = 711, ["Mega"] = 1991.2, ["Mega|Ride"] = 699.49, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://87613898139280"] = {name = "Ranger Beaver", prices = {["default"] = 9.54, ["Ride"] = 32.17, ["Fly|Ride"] = 212.19, ["Neon"] = 71.4, ["Neon|Ride"] = 127.94, ["Neon|Fly|Ride"] = 142.25, ["Mega"] = 426.39, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://88389663444803"] = {name = "Mirai Moth", prices = {["default"] = 34.38, ["Fly"] = 113.56, ["Ride"] = 91.68, ["Neon"] = 65.63, ["Neon|Ride"] = 357.91, ["Neon|Fly|Ride"] = 463.32, ["Mega"] = 306.48, ["Mega|Ride"] = 355.56, ["Mega|Fly|Ride"] = 532.23}},
    ["rbxassetid://128469688002747"] = {name = "Moonlight Moth", prices = {["default"] = 38.38, ["Ride"] = 85.28, ["Neon"] = 262.5, ["Neon|Ride"] = 284.45, ["Neon|Fly|Ride"] = 525, ["Mega"] = 652.98, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 733.62}},
    ["rbxassetid://13936753561"] = {name = "Dylan", prices = {["default"] = 5.01}},
    ["rbxassetid://10606175827"] = {name = "Koi Carp", prices = {["default"] = 4.76, ["Ride"] = 18.19, ["Neon"] = 40.42, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 42.66, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 210, ["Mega|Ride"] = 157.77, ["Mega|Fly|Ride"] = 236.88}},
    ["rbxassetid://84529929751558"] = {name = "Old King Coal", prices = {["default"] = 2.1, ["Neon"] = 10.47, ["Mega"] = 424.26}},
    ["rbxassetid://11706110842"] = {name = "Snowball Pet", prices = {["default"] = 56.52, ["Fly"] = 106.16, ["Ride"] = 52.43, ["Fly|Ride"] = 111.46, ["Neon"] = 229.69, ["Neon|Ride"] = 196.87, ["Neon|Fly|Ride"] = 262.5, ["Mega|Ride"] = 582.75, ["Mega|Fly|Ride"] = 603.17}},
    ["rbxassetid://6404812664"] = {name = "Ladybug", prices = {["default"] = 2.63, ["Fly"] = 10.49, ["Ride"] = 14.2, ["Fly|Ride"] = 36.75, ["Neon"] = 14.99, ["Neon|Fly"] = 39.72, ["Neon|Ride"] = 24.86, ["Neon|Fly|Ride"] = 48.76, ["Mega"] = 199.35, ["Mega|Ride"] = 186.55, ["Mega|Fly|Ride"] = 223.02}},
    ["rbxassetid://95046891836017"] = {name = "Clover Cow", prices = {["default"] = 5.91, ["Ride"] = 23.62, ["Fly|Ride"] = 83.94, ["Neon"] = 16.01, ["Neon|Fly"] = 2331.59, ["Neon|Ride"] = 32.54, ["Neon|Fly|Ride"] = 99.21, ["Mega"] = 121.53, ["Mega|Ride"] = 141.75, ["Mega|Fly|Ride"] = 243.64}},
    ["rbxassetid://123759251940984"] = {name = "Oakee Knight", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Neon|Ride"] = 42.66, ["Mega"] = 31.48, ["Mega|Ride"] = 156.23}},
    ["rbxassetid://9287842106"] = {name = "Brown Springer Spaniel", prices = {["default"] = 38.04, ["Fly"] = 148.32, ["Ride"] = 40.66, ["Fly|Ride"] = 85.3, ["Neon"] = 105, ["Neon|Ride"] = 159.91, ["Neon|Fly|Ride"] = 216.85, ["Mega|Ride"] = 617.19, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://83890934284839"] = {name = "Zeopod", prices = {["default"] = 2.1, ["Ride"] = 28.87, ["Fly|Ride"] = 71.44, ["Neon"] = 5.25, ["Neon|Fly"] = 145.69, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 223.13, ["Mega"] = 84}},
    ["rbxassetid://107096792267421"] = {name = "General Sheepdog", prices = {["default"] = 5.09, ["Ride"] = 262.5, ["Neon"] = 62.99, ["Neon|Ride"] = 144.38, ["Neon|Fly|Ride"] = 298.48, ["Mega"] = 307, ["Mega|Ride"] = 248.07, ["Mega|Fly|Ride"] = 954.03}},
    ["rbxassetid://5721844511"] = {name = "Woolly Mammoth", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 13.08, ["Fly|Ride"] = 59.07, ["Neon"] = 5.25, ["Neon|Ride"] = 33.06, ["Neon|Fly|Ride"] = 59.07, ["Mega|Ride"] = 164.73, ["Mega|Fly|Ride"] = 199.5}},
    ["rbxassetid://8143039445"] = {name = "Summer Walrus", prices = {["default"] = 5.25, ["Fly"] = 52.5, ["Ride"] = 21.33, ["Neon"] = 91.88, ["Neon|Ride"] = 127.94, ["Mega"] = 170.57, ["Mega|Ride"] = 327.26, ["Mega|Fly|Ride"] = 421.98}},
    ["rbxassetid://136696735147963"] = {name = "Chilling Spider", prices = {["default"] = 3.02, ["Ride"] = 36.11, ["Neon"] = 18.35, ["Neon|Ride"] = 109.6, ["Neon|Fly|Ride"] = 213.21, ["Mega"] = 196.88, ["Mega|Ride"] = 261.19, ["Mega|Fly|Ride"] = 314.47}},
    ["rbxassetid://133768672320906"] = {name = "Catte", prices = {["default"] = 31.46, ["Ride"] = 54.8, ["Neon"] = 161.43, ["Neon|Ride"] = 213.21, ["Mega"] = 1063.83, ["Mega|Ride"] = 995.6, ["Mega|Fly|Ride"] = 780.28}},
    ["rbxassetid://12139319231"] = {name = "Feesh", prices = {["default"] = 13.71, ["Ride"] = 38.9, ["Neon"] = 78.72, ["Neon|Ride"] = 590.63, ["Mega"] = 301.82, ["Mega|Ride"] = 274.31, ["Mega|Fly|Ride"] = 425.33}},
    ["rbxassetid://13685039170"] = {name = "Lobster", prices = {["default"] = 3.93, ["Ride"] = 105, ["Neon"] = 22.3, ["Neon|Ride"] = 393.75, ["Mega"] = 431.82, ["Mega|Ride"] = 424.27, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://87668315398037"] = {name = "Mecha R4BBIT", prices = {["default"] = 13.5, ["Ride"] = 105, ["Fly|Ride"] = 262.5, ["Neon"] = 44.63, ["Neon|Ride"] = 852.77, ["Mega"] = 426.39, ["Mega|Ride"] = 527.66, ["Mega|Fly|Ride"] = 596.95}},
    ["rbxassetid://120262676323297"] = {name = "Kelp Hunter", prices = {["default"] = 3.94, ["Ride"] = 127.94, ["Neon"] = 55.13, ["Mega"] = 711, ["Mega|Fly|Ride"] = 569.22}},
    ["rbxassetid://12403864254"] = {name = "Gorilla", prices = {["default"] = 2.1, ["Fly"] = 22.97, ["Ride"] = 13.12, ["Fly|Ride"] = 58.17, ["Neon"] = 3.71, ["Neon|Fly"] = 52.5, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 59.06, ["Mega"] = 40.82, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 151.38}},
    ["rbxassetid://124908510040897"] = {name = "Mistletroll", prices = {["default"] = 2.1, ["Ride"] = 31.35, ["Neon"] = 12.75, ["Neon|Fly"] = 466.33, ["Neon|Ride"] = 110.15, ["Neon|Fly|Ride"] = 205.09, ["Mega"] = 118.13, ["Mega|Ride"] = 228.13, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://11189235896"] = {name = "Persian Cat", prices = {["default"] = 2.1, ["Fly"] = 27.57, ["Ride"] = 17.05, ["Fly|Ride"] = 44.56, ["Neon"] = 3.52, ["Neon|Fly"] = 33.06, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 68.23, ["Mega"] = 34.44, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 142.87}},
    ["rbxassetid://14457148635"] = {name = "Magma Snail", prices = {["default"] = 2.1, ["Fly"] = 59.07, ["Ride"] = 23.04, ["Fly|Ride"] = 118.13, ["Neon"] = 12.85, ["Neon|Ride"] = 121.53, ["Neon|Fly|Ride"] = 142.86, ["Mega"] = 359.92, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://11694853423"] = {name = "Shetland Pony White", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Fly|Ride"] = 142.86, ["Neon"] = 26.25, ["Neon|Ride"] = 135.39, ["Mega"] = 426.39, ["Mega|Fly|Ride"] = 932.65}},
    ["rbxassetid://4621220568"] = {name = "Rat", prices = {["default"] = 6.56, ["Fly"] = 28.01, ["Ride"] = 22.3, ["Fly|Ride"] = 45.93, ["Neon"] = 16.52, ["Neon|Fly"] = 105.69, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 62.53, ["Mega"] = 185.07, ["Mega|Ride"] = 218.59, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://8938702150"] = {name = "Pine Marten", prices = {["default"] = 2.1, ["Fly"] = 33.71, ["Ride"] = 18.26, ["Fly|Ride"] = 59.36, ["Neon"] = 9.19, ["Neon|Ride"] = 79.96, ["Mega"] = 139.55, ["Mega|Fly|Ride"] = 497.81}},
    ["rbxassetid://120359009390464"] = {name = "Turtle Doves", prices = {["default"] = 2.63, ["Fly"] = 131.24, ["Ride"] = 25.76, ["Neon"] = 12.91, ["Neon|Fly"] = 41.99, ["Neon|Ride"] = 63, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 97.96, ["Mega|Ride"] = 216.18, ["Mega|Fly|Ride"] = 294}},
    ["rbxassetid://71032455578324"] = {name = "Chihuahua", prices = {["default"] = 6.14, ["Ride"] = 52.5, ["Fly|Ride"] = 283.56, ["Neon"] = 52.47, ["Neon|Ride"] = 182.3, ["Neon|Fly|Ride"] = 418.68, ["Mega"] = 273, ["Mega|Ride"] = 369.49, ["Mega|Fly|Ride"] = 483.6}},
    ["rbxassetid://11505487641"] = {name = "Ram", prices = {["default"] = 46.25, ["Fly"] = 100.2, ["Ride"] = 80.07, ["Fly|Ride"] = 155.44, ["Neon"] = 185.07, ["Neon|Ride"] = 217.88, ["Neon|Fly|Ride"] = 420, ["Mega"] = 959.6, ["Mega|Ride"] = 939.1, ["Mega|Fly|Ride"] = 899.07}},
    ["rbxassetid://117821626163847"] = {name = "Chanekeh", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Fly|Ride"] = 65.63, ["Neon"] = 2.1, ["Neon|Ride"] = 28.8, ["Mega"] = 25.67, ["Mega|Fly"] = 85.3, ["Mega|Ride"] = 26.25, ["Mega|Fly|Ride"] = 99.75}},
    ["rbxassetid://14266737982"] = {name = "Cassowary", prices = {["default"] = 15.36, ["Ride"] = 131.25, ["Neon"] = 63.95, ["Mega"] = 312.38, ["Mega|Ride"] = 466.33, ["Mega|Fly|Ride"] = 852.77}},
    ["rbxassetid://13693650831"] = {name = "Leopard Shark", prices = {["default"] = 39.2, ["Ride"] = 53.65, ["Neon"] = 245.18, ["Neon|Ride"] = 279.81, ["Neon|Fly|Ride"] = 426.39, ["Mega|Ride"] = 1259.9, ["Mega|Fly|Ride"] = 1208.79}},
    ["rbxassetid://100909868233186"] = {name = "Kappakid", prices = {["default"] = 3.94, ["Fly"] = 190.32, ["Ride"] = 31.26, ["Fly|Ride"] = 93.28, ["Neon"] = 16.68, ["Neon|Ride"] = 55.39, ["Neon|Fly|Ride"] = 142.85, ["Mega"] = 142.04, ["Mega|Ride"] = 236.91, ["Mega|Fly|Ride"] = 284.62}},
    ["rbxassetid://127061844219486"] = {name = "Patchy Bear", prices = {["default"] = 2.1, ["Fly"] = 157.5, ["Ride"] = 18.38, ["Fly|Ride"] = 79.19, ["Neon"] = 2.63, ["Neon|Ride"] = 25.59, ["Mega"] = 18.02, ["Mega|Ride"] = 41.88, ["Mega|Fly|Ride"] = 122.07}},
    ["rbxassetid://6998402749"] = {name = "Merhorse", prices = {["default"] = 2.1, ["Fly"] = 19.66, ["Ride"] = 14.15, ["Fly|Ride"] = 37, ["Neon"] = 8.54, ["Neon|Fly"] = 28.8, ["Neon|Ride"] = 23.3, ["Neon|Fly|Ride"] = 30.19, ["Mega"] = 71.02, ["Mega|Fly"] = 213.21, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 211.03}},
    ["rbxassetid://3181727196"] = {name = "Beaver", prices = {["default"] = 2.1, ["Fly"] = 16.8, ["Ride"] = 16.9, ["Fly|Ride"] = 51.19, ["Neon"] = 2.1, ["Neon|Fly"] = 78.12, ["Neon|Ride"] = 21.33, ["Neon|Fly|Ride"] = 86.62, ["Mega"] = 17, ["Mega|Ride"] = 69.55, ["Mega|Fly|Ride"] = 109.57}},
    ["rbxassetid://10377935981"] = {name = "Badger", prices = {["default"] = 2.1, ["Ride"] = 12.71, ["Fly|Ride"] = 92.76, ["Neon"] = 3.82, ["Neon|Fly"] = 56.9, ["Neon|Ride"] = 13.13, ["Neon|Fly|Ride"] = 105.54, ["Mega"] = 26.22, ["Mega|Fly"] = 168, ["Mega|Ride"] = 49.79, ["Mega|Fly|Ride"] = 161.86}},
    ["rbxassetid://118143096743818"] = {name = "Granny Wolf", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 2.1, ["Neon|Ride"] = 42.66, ["Mega"] = 20.99, ["Mega|Fly|Ride"] = 309.75}},
    ["rbxassetid://18819382634"] = {name = "Singularity Beetle", prices = {["default"] = 5.28, ["Ride"] = 157.5, ["Fly|Ride"] = 362.44, ["Neon"] = 31.49, ["Neon|Fly"] = 142.86, ["Neon|Ride"] = 40.43, ["Neon|Fly|Ride"] = 639.59, ["Mega"] = 210, ["Mega|Ride"] = 213.05, ["Mega|Fly|Ride"] = 915.48}},
    ["rbxassetid://13664716167"] = {name = "Ostrich", prices = {["default"] = 7.65, ["Ride"] = 37.31, ["Fly|Ride"] = 157.4, ["Neon"] = 56.94, ["Neon|Fly"] = 85.3, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 212.15, ["Mega"] = 466.33, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 364.88}},
    ["rbxassetid://3710822879"] = {name = "Penguin", prices = {["default"] = 3.71, ["Fly"] = 17.07, ["Ride"] = 17.07, ["Fly|Ride"] = 39.37, ["Neon"] = 39.38, ["Neon|Fly"] = 105.77, ["Neon|Ride"] = 33.06, ["Neon|Fly|Ride"] = 65.51, ["Mega|Ride"] = 369.22, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://12778628745"] = {name = "Chef Gorilla", prices = {["default"] = 65.63, ["Ride"] = 98.9, ["Fly|Ride"] = 196.87, ["Neon"] = 213.21, ["Neon|Ride"] = 532.98, ["Mega"] = 1336.71, ["Mega|Ride"] = 1507.26, ["Mega|Fly|Ride"] = 1464.62}},
    ["rbxassetid://138841259551372"] = {name = "Vermilion Butterfly", prices = {["default"] = 11.79, ["Ride"] = 41.99, ["Fly|Ride"] = 100.22, ["Neon"] = 49.88, ["Neon|Fly"] = 127.94, ["Mega"] = 571.7, ["Mega|Fly"] = 654.5, ["Mega|Ride"] = 572.92}},
    ["rbxassetid://3181727125"] = {name = "Snow Puma", prices = {["default"] = 2.1, ["Fly"] = 18.19, ["Ride"] = 12.92, ["Fly|Ride"] = 46.92, ["Neon"] = 2.1, ["Neon|Fly"] = 42.61, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 45.68, ["Mega"] = 28.8, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://3181728160"] = {name = "Shiba Inu", prices = {["default"] = 2.1, ["Fly"] = 11.82, ["Ride"] = 10.5, ["Fly|Ride"] = 22.79, ["Neon"] = 3.94, ["Neon|Fly"] = 21.23, ["Neon|Ride"] = 14.6, ["Neon|Fly|Ride"] = 33.06, ["Mega"] = 36.26, ["Mega|Ride"] = 54.51, ["Mega|Fly|Ride"] = 71.06}},
    ["rbxassetid://3261465893"] = {name = "Blue Dog", prices = {["default"] = 366.19, ["Ride"] = 484.05, ["Fly|Ride"] = 420, ["Neon|Fly|Ride"] = 1760.96, ["Mega|Fly|Ride"] = 7183.32}},
    ["rbxassetid://15504846154"] = {name = "Eggnog Hare", prices = {["default"] = 6.57, ["Ride"] = 87.94, ["Fly|Ride"] = 131.25, ["Neon"] = 31.59, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 210, ["Mega"] = 504.52, ["Mega|Ride"] = 308.62, ["Mega|Fly|Ride"] = 852.77}},
    ["rbxassetid://4708551244"] = {name = "Dingo", prices = {["default"] = 2.1, ["Fly"] = 15.89, ["Ride"] = 15.74, ["Fly|Ride"] = 47.16, ["Neon"] = 4.39, ["Neon|Ride"] = 15.65, ["Neon|Fly|Ride"] = 37.49, ["Mega"] = 26.87, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 92.82}},
    ["rbxassetid://140434791311540"] = {name = "French Bulldog", prices = {["default"] = 65.63, ["Ride"] = 117.73, ["Fly|Ride"] = 185.28, ["Neon"] = 198.35, ["Neon|Ride"] = 259.91, ["Neon|Fly|Ride"] = 383.75, ["Mega"] = 851.04, ["Mega|Ride"] = 653.63, ["Mega|Fly|Ride"] = 854.48}},
    ["rbxassetid://5067924710"] = {name = "Monkey", prices = {["default"] = 2.1, ["Fly"] = 17.73, ["Ride"] = 15.61, ["Fly|Ride"] = 44.62, ["Neon"] = 5.08, ["Neon|Fly"] = 69.57, ["Neon|Ride"] = 19.85, ["Neon|Fly|Ride"] = 71.91, ["Mega"] = 66.12, ["Mega|Fly"] = 142.85, ["Mega|Ride"] = 106.52, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://73677246948616"] = {name = "Black Tiger", prices = {["default"] = 2.1, ["Fly"] = 42.65, ["Ride"] = 35.44, ["Fly|Ride"] = 156.23, ["Neon"] = 2.1, ["Neon|Ride"] = 17, ["Neon|Fly|Ride"] = 283.5, ["Mega"] = 13, ["Mega|Ride"] = 35.44, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://17662893972"] = {name = "Pretty Pony", prices = {["default"] = 43.32, ["Fly"] = 144.38, ["Ride"] = 73.84, ["Neon"] = 131.65, ["Neon|Fly"] = 459.44, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 637.45, ["Mega|Ride"] = 631.04, ["Mega|Fly|Ride"] = 701.73}},
    ["rbxassetid://16722908853"] = {name = "Dotted Eggy", prices = {["default"] = 2.1, ["Ride"] = 42.45, ["Neon"] = 6.02, ["Neon|Ride"] = 55.44, ["Mega"] = 56.58, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://3409443896"] = {name = "Wild Boar", prices = {["default"] = 33.03, ["Fly"] = 106.58, ["Ride"] = 52.5, ["Fly|Ride"] = 208.57, ["Neon"] = 142.86, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 284.62, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://12432807176"] = {name = "Possum", prices = {["default"] = 2.1, ["Ride"] = 52.41, ["Neon"] = 26.25, ["Neon|Ride"] = 32.82, ["Mega"] = 194.81, ["Mega|Ride"] = 380.63, ["Mega|Fly|Ride"] = 393.1}},
    ["rbxassetid://94550121082603"] = {name = "Lionfish", prices = {["default"] = 2.1, ["Fly"] = 71.43, ["Ride"] = 18.94, ["Neon"] = 6.72, ["Neon|Ride"] = 39.37, ["Neon|Fly|Ride"] = 406.88, ["Mega"] = 109.6, ["Mega|Ride"] = 569.63, ["Mega|Fly|Ride"] = 519.75}},
    ["rbxassetid://15096097714"] = {name = "Evil Rock", prices = {["default"] = 11.81, ["Ride"] = 141.99, ["Fly|Ride"] = 211.4, ["Neon"] = 399.11, ["Mega"] = 2090.32, ["Mega|Ride"] = 2607.94, ["Mega|Fly|Ride"] = 1279.15}},
    ["rbxassetid://117664495619345"] = {name = "Fire Foal", prices = {["default"] = 2.1, ["Fly"] = 99.01, ["Ride"] = 19.69, ["Fly|Ride"] = 242.5, ["Neon"] = 3.81, ["Neon|Ride"] = 23.62, ["Neon|Fly|Ride"] = 98.43, ["Mega"] = 31.81, ["Mega|Ride"] = 71.44, ["Mega|Fly|Ride"] = 304.5}},
    ["rbxassetid://8938701683"] = {name = "Red Cardinal", prices = {["default"] = 2.1, ["Fly"] = 17.5, ["Ride"] = 15.81, ["Fly|Ride"] = 39.38, ["Neon"] = 3.94, ["Neon|Ride"] = 18.23, ["Neon|Fly|Ride"] = 65.62, ["Mega"] = 66.11, ["Mega|Ride"] = 213.21}},
    ["rbxassetid://12489700965"] = {name = "Tarsier", prices = {["default"] = 7.88, ["Ride"] = 141.74, ["Neon"] = 32.82, ["Neon|Ride"] = 78.89, ["Neon|Fly|Ride"] = 111.57, ["Mega"] = 324.64, ["Mega|Ride"] = 262.14, ["Mega|Fly|Ride"] = 442.38}},
    ["rbxassetid://11765322595"] = {name = "Gingerbread Reindeer", prices = {["default"] = 24.36, ["Fly"] = 93.26, ["Ride"] = 59.06, ["Fly|Ride"] = 116.6, ["Neon"] = 131.12, ["Neon|Ride"] = 167.89, ["Neon|Fly|Ride"] = 229.17, ["Mega"] = 497.36, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://16382424275"] = {name = "Nautilus", prices = {["default"] = 26.8, ["Fly"] = 52.5, ["Ride"] = 24.53, ["Fly|Ride"] = 53.31, ["Neon"] = 30.33, ["Neon|Ride"] = 100.17, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 390.15, ["Mega|Ride"] = 254.78, ["Mega|Fly|Ride"] = 310.1}},
    ["rbxassetid://93997399823425"] = {name = "Chocolate Dutch Guinea Pig", prices = {["default"] = 49.88, ["Fly"] = 118.13, ["Ride"] = 91.87, ["Fly|Ride"] = 183.75, ["Neon"] = 309.08, ["Neon|Fly"] = 410.3, ["Neon|Ride"] = 333.35, ["Neon|Fly|Ride"] = 367.5, ["Mega"] = 1023.75, ["Mega|Ride"] = 1126.28, ["Mega|Fly|Ride"] = 1071}},
    ["rbxassetid://75866760046580"] = {name = "Skelebat", prices = {["default"] = 6.41, ["Ride"] = 17.05, ["Fly|Ride"] = 262.5, ["Neon"] = 26.83, ["Neon|Ride"] = 63.71, ["Neon|Fly|Ride"] = 316.05, ["Mega"] = 93.19, ["Mega|Ride"] = 154.35, ["Mega|Fly|Ride"] = 277.15}},
    ["rbxassetid://111661922676557"] = {name = "Momma Moose", prices = {["default"] = 3.82, ["Ride"] = 27.57, ["Fly|Ride"] = 118.13, ["Neon"] = 15.88, ["Neon|Ride"] = 54.38, ["Neon|Fly|Ride"] = 142.86, ["Mega"] = 118.12, ["Mega|Fly"] = 284.62, ["Mega|Ride"] = 157.5}},
    ["rbxassetid://17059860310"] = {name = "Elasmosaurus", prices = {["default"] = 7.87, ["Fly"] = 65.63, ["Ride"] = 28.82, ["Fly|Ride"] = 157.5, ["Neon"] = 124.8, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 305.94, ["Mega|Ride"] = 398.71, ["Mega|Fly|Ride"] = 386.8}},
    ["rbxassetid://10306934599"] = {name = "Camel", prices = {["default"] = 2.1, ["Fly"] = 15.73, ["Ride"] = 12.48, ["Fly|Ride"] = 34.99, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 10.6, ["Neon|Fly|Ride"] = 40.25, ["Mega"] = 10.58, ["Mega|Fly"] = 27.74, ["Mega|Ride"] = 21.31, ["Mega|Fly|Ride"] = 110.86}},
    ["rbxassetid://13104107016"] = {name = "Puffer Fish", prices = {["default"] = 61.53, ["Fly"] = 142.83, ["Ride"] = 106.61, ["Fly|Ride"] = 267.75, ["Neon"] = 247.75, ["Neon|Fly"] = 2416.51, ["Neon|Ride"] = 292.69, ["Neon|Fly|Ride"] = 525, ["Mega"] = 846.37, ["Mega|Ride"] = 787.4, ["Mega|Fly|Ride"] = 885.94}},
    ["rbxassetid://17183022910"] = {name = "Mole", prices = {["default"] = 2.1, ["Fly"] = 21.33, ["Ride"] = 15.75, ["Fly|Ride"] = 89.25, ["Neon"] = 3.42, ["Neon|Ride"] = 43.32, ["Mega"] = 62.43, ["Mega|Fly"] = 114.07, ["Mega|Ride"] = 61.79, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://5721844051"] = {name = "Stegosaurus", prices = {["default"] = 2.1, ["Fly"] = 28.23, ["Ride"] = 15.21, ["Fly|Ride"] = 132.3, ["Neon"] = 9.7, ["Neon|Ride"] = 68.23, ["Neon|Fly|Ride"] = 142.84, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://114921997566126"] = {name = "S'mores Raccoon", prices = {["default"] = 66.91, ["Ride"] = 130.04, ["Fly|Ride"] = 154.69, ["Neon"] = 209.47, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 591.07, ["Mega"] = 840, ["Mega|Ride"] = 753.38, ["Mega|Fly|Ride"] = 1063.53}},
    ["rbxassetid://93038040448121"] = {name = "Nurse Shark", prices = {["default"] = 2.1, ["Ride"] = 27.41, ["Neon"] = 4.19, ["Neon|Ride"] = 41.99, ["Mega"] = 26.04, ["Mega|Ride"] = 54.17, ["Mega|Fly|Ride"] = 238.08}},
    ["rbxassetid://13936750528"] = {name = "River", prices = {["default"] = 6.35}},
    ["rbxassetid://103142927308458"] = {name = "Black-Footed Ferret", prices = {["default"] = 2.1, ["Ride"] = 28.87, ["Fly|Ride"] = 211.93, ["Neon"] = 3.93, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 142.86, ["Mega"] = 37.25, ["Mega|Ride"] = 100.64, ["Mega|Fly|Ride"] = 186.38}},
    ["rbxassetid://3199974219"] = {name = "Pet Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13803784751"] = {name = "Happy Clam", prices = {["default"] = 123.8, ["Ride"] = 118.13, ["Fly|Ride"] = 216.57, ["Neon"] = 504, ["Neon|Ride"] = 548.98, ["Neon|Fly|Ride"] = 735, ["Mega|Ride"] = 2165.63, ["Mega|Fly|Ride"] = 2290.38}},
    ["rbxassetid://13665210525"] = {name = "Warthog", prices = {["default"] = 2.63, ["Ride"] = 42, ["Neon"] = 20.88, ["Neon|Ride"] = 61.69, ["Mega"] = 114.59, ["Mega|Ride"] = 100.22, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://18515939072"] = {name = "Black Marlin", prices = {["default"] = 2.1, ["Neon"] = 3.92, ["Neon|Fly"] = 21, ["Neon|Ride"] = 25.59, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 32.51, ["Mega|Ride"] = 77.42, ["Mega|Fly|Ride"] = 255.85}},
    ["rbxassetid://16075008092"] = {name = "Fanghorn Tortoise", prices = {["default"] = 3.68, ["Fly"] = 131.24, ["Ride"] = 35.43, ["Neon"] = 55.44, ["Neon|Ride"] = 57.58, ["Neon|Fly|Ride"] = 110.25, ["Mega"] = 353.91, ["Mega|Ride"] = 253.71, ["Mega|Fly|Ride"] = 578.54}},
    ["rbxassetid://8566684181"] = {name = "Giant Black Scarab", prices = {["default"] = 9.12, ["Fly"] = 74.21, ["Ride"] = 24.67, ["Fly|Ride"] = 39.38, ["Neon"] = 85.3, ["Neon|Ride"] = 852.77, ["Neon|Fly|Ride"] = 253.71, ["Mega"] = 455.44, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 382.69}},
    ["rbxassetid://118691035196137"] = {name = "Shiver Wolf", prices = {["default"] = 15.73, ["Ride"] = 64.97, ["Fly|Ride"] = 104.96, ["Neon"] = 46.14, ["Neon|Ride"] = 154.42, ["Neon|Fly|Ride"] = 343.88, ["Mega"] = 434.91, ["Mega|Ride"] = 314.35, ["Mega|Fly|Ride"] = 496.74}},
    ["rbxassetid://3743735223"] = {name = "Brown Bear", prices = {["default"] = 119.44, ["Fly"] = 207.79, ["Ride"] = 155.73, ["Fly|Ride"] = 142.86, ["Neon"] = 434.86, ["Neon|Ride"] = 552.28, ["Neon|Fly|Ride"] = 518.41, ["Mega|Fly|Ride"] = 2331.59}},
    ["rbxassetid://3934251801"] = {name = "Sloth", prices = {["default"] = 6.02, ["Fly"] = 14.31, ["Ride"] = 15.01, ["Fly|Ride"] = 32.81, ["Neon"] = 31.49, ["Neon|Ride"] = 23.55, ["Neon|Fly|Ride"] = 55.11, ["Mega|Ride"] = 384.3, ["Mega|Fly|Ride"] = 250.98}},
    ["rbxassetid://12139338880"] = {name = "Frogspawn", prices = {["default"] = 2.1, ["Ride"] = 21.18, ["Neon"] = 11.43, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 192.95, ["Mega"] = 147, ["Mega|Ride"] = 65.49, ["Mega|Fly|Ride"] = 234.45}},
    ["rbxassetid://8070926551"] = {name = "Snow Leopard", prices = {["default"] = 8.7, ["Fly"] = 53.64, ["Ride"] = 51.18, ["Fly|Ride"] = 269.14, ["Neon"] = 78.66, ["Mega"] = 525, ["Mega|Ride"] = 446.25, ["Mega|Fly|Ride"] = 746.18}},
    ["rbxassetid://76712147705770"] = {name = "Tuxedo Cat", prices = {["default"] = 28.79, ["Fly"] = 106.58, ["Ride"] = 60.38, ["Fly|Ride"] = 118.13, ["Neon"] = 137.82, ["Neon|Ride"] = 135.75, ["Neon|Fly|Ride"] = 293.15, ["Mega"] = 936.98, ["Mega|Ride"] = 742.88, ["Mega|Fly|Ride"] = 813.75}},
    ["rbxassetid://15685468962"] = {name = "Tasmanian Devil", prices = {["default"] = 13.02, ["Fly"] = 65.63, ["Ride"] = 73.84, ["Neon"] = 65.63, ["Neon|Ride"] = 208.94, ["Mega"] = 420, ["Mega|Ride"] = 431.39, ["Mega|Fly|Ride"] = 466.33}},
    ["rbxassetid://123288277753363"] = {name = "Tri-horned Treehopper", prices = {["default"] = 194.25, ["Ride"] = 255.78, ["Fly|Ride"] = 459.38, ["Neon"] = 1421.99, ["Neon|Ride"] = 1181.25, ["Neon|Fly|Ride"] = 1279.15, ["Mega|Fly|Ride"] = 5685.75}},
    ["rbxassetid://6060987821"] = {name = "Yeti", prices = {["default"] = 24.2, ["Fly"] = 139.88, ["Ride"] = 26.22, ["Fly|Ride"] = 57.78, ["Neon"] = 156.23, ["Neon|Ride"] = 153.5, ["Neon|Fly|Ride"] = 184.66, ["Mega"] = 1195.69, ["Mega|Ride"] = 639.59, ["Mega|Fly|Ride"] = 695.63}},
    ["rbxassetid://9549841158"] = {name = "Zebra", prices = {["default"] = 2.1, ["Fly"] = 16.15, ["Ride"] = 12.47, ["Fly|Ride"] = 33.92, ["Neon"] = 2.1, ["Neon|Ride"] = 14.65, ["Neon|Fly|Ride"] = 41.98, ["Mega"] = 12.69, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 98.44}},
    ["rbxassetid://13883282884"] = {name = "Hermit Crab", prices = {["default"] = 2.1, ["Ride"] = 52.41, ["Neon"] = 16.01, ["Neon|Ride"] = 26.66, ["Neon|Fly|Ride"] = 213.21, ["Mega"] = 91.86, ["Mega|Ride"] = 327.26, ["Mega|Fly|Ride"] = 456.1}},
    ["rbxassetid://92626539723202"] = {name = "Sea Angel", prices = {["default"] = 3.15, ["Ride"] = 65.62, ["Neon"] = 15.1, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 711, ["Mega"] = 83.98, ["Mega|Fly"] = 554.3, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 342.57}},
    ["rbxassetid://15848329383"] = {name = "Jellyfish", prices = {["default"] = 347.82, ["Fly"] = 393.75, ["Ride"] = 328.13, ["Fly|Ride"] = 506.34, ["Neon"] = 1726.85, ["Neon|Ride"] = 1626.64, ["Neon|Fly|Ride"] = 1696.25, ["Mega|Ride"] = 6395.67, ["Mega|Fly|Ride"] = 5034.75}},
    ["rbxassetid://5721843846"] = {name = "Sabertooth", prices = {["default"] = 2.1, ["Fly"] = 41.2, ["Ride"] = 15.65, ["Fly|Ride"] = 33.96, ["Neon"] = 32.81, ["Neon|Ride"] = 31.22, ["Neon|Fly|Ride"] = 52.49, ["Mega"] = 208.69, ["Mega|Ride"] = 229.69, ["Mega|Fly|Ride"] = 419.7}},
    ["rbxassetid://9475753090"] = {name = "Albatross", prices = {["default"] = 3.4, ["Fly"] = 19.19, ["Ride"] = 12.89, ["Fly|Ride"] = 42.15, ["Neon"] = 19.67, ["Neon|Fly"] = 39.65, ["Neon|Ride"] = 57.58, ["Neon|Fly|Ride"] = 105, ["Mega"] = 307, ["Mega|Fly"] = 320.25, ["Mega|Ride"] = 711, ["Mega|Fly|Ride"] = 309.15}},
    ["rbxassetid://96894173636082"] = {name = "Clementine Owl", prices = {["default"] = 2.63, ["Fly"] = 71.43, ["Ride"] = 21.25, ["Fly|Ride"] = 104.11, ["Neon"] = 11.82, ["Neon|Fly"] = 71.44, ["Neon|Ride"] = 28.58, ["Neon|Fly|Ride"] = 96.1, ["Mega"] = 125.1, ["Mega|Fly"] = 160.9, ["Mega|Ride"] = 97.13, ["Mega|Fly|Ride"] = 163.9}},
    ["rbxassetid://10318105683"] = {name = "Orange Butterfly", prices = {["default"] = 31.16, ["Fly"] = 210, ["Ride"] = 52.5, ["Fly|Ride"] = 71.44, ["Neon"] = 77.44, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 622.55, ["Mega|Ride"] = 845.25, ["Mega|Fly|Ride"] = 501.27}},
    ["rbxassetid://15937689999"] = {name = "Rattlesnake", prices = {["default"] = 2.1, ["Ride"] = 17.99, ["Fly|Ride"] = 42, ["Neon"] = 5.52, ["Neon|Ride"] = 114.19, ["Neon|Fly|Ride"] = 210, ["Mega"] = 123.67, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 157.77, ["Mega|Fly|Ride"] = 919.42}},
    ["rbxassetid://10971808447"] = {name = "Evil Basilisk", prices = {["default"] = 3.94, ["Fly"] = 22.99, ["Ride"] = 21.33, ["Fly|Ride"] = 91.88, ["Neon"] = 232.63, ["Mega"] = 711, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 780.94}},
    ["rbxassetid://99104623628550"] = {name = "Snorgle", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 16.01, ["Neon"] = 3.87, ["Neon|Ride"] = 42.98, ["Neon|Fly|Ride"] = 157.47, ["Mega"] = 30.9, ["Mega|Ride"] = 84.76, ["Mega|Fly|Ride"] = 225.44}},
    ["rbxassetid://136705425555561"] = {name = "Emperor Shrimp", prices = {["default"] = 6.56, ["Neon"] = 57.58, ["Mega"] = 164.07, ["Mega|Fly|Ride"] = 639.59}},
    ["rbxassetid://14398819258"] = {name = "Longhorn Cow", prices = {["default"] = 12.74, ["Fly|Ride"] = 142.86, ["Neon"] = 140.12, ["Neon|Ride"] = 59.07, ["Mega"] = 341.35, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://4708551284"] = {name = "Koala", prices = {["default"] = 10.42, ["Fly"] = 22.88, ["Ride"] = 21.93, ["Fly|Ride"] = 45.94, ["Neon"] = 38.51, ["Neon|Ride"] = 39.98, ["Neon|Fly|Ride"] = 105, ["Mega"] = 591.94, ["Mega|Ride"] = 311.05, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://4115249264"] = {name = "Zombie Buffalo", prices = {["default"] = 177.01, ["Fly"] = 216.57, ["Ride"] = 182.44, ["Fly|Ride"] = 250.52, ["Neon"] = 782.42, ["Neon|Fly"] = 894.17, ["Neon|Ride"] = 932.65, ["Neon|Fly|Ride"] = 794.07, ["Mega|Fly|Ride"] = 3124.29}},
    ["rbxassetid://8939633862"] = {name = "Salamander", prices = {["default"] = 2.1, ["Fly"] = 33.05, ["Ride"] = 14.25, ["Fly|Ride"] = 62.51, ["Neon"] = 16.93, ["Neon|Ride"] = 40.69, ["Neon|Fly|Ride"] = 136.76, ["Mega"] = 220.5, ["Mega|Ride"] = 345.14, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://7734902431"] = {name = "Halloween White Mummy Cat", prices = {["default"] = 3.92, ["Fly"] = 45.94, ["Ride"] = 22.32, ["Fly|Ride"] = 106.61, ["Neon"] = 11.5, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 190.32, ["Mega"] = 191.88, ["Mega|Fly"] = 341.12, ["Mega|Ride"] = 233.18, ["Mega|Fly|Ride"] = 531.92}},
    ["rbxassetid://115869632070663"] = {name = "Snowball Pug", prices = {["default"] = 31.47, ["Ride"] = 116.23, ["Fly|Ride"] = 527.61, ["Neon"] = 98.44, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 448.88, ["Mega"] = 309.75, ["Mega|Ride"] = 334.69, ["Mega|Fly|Ride"] = 363.57}},
    ["rbxassetid://8077189379"] = {name = "Husky", prices = {["default"] = 39.38, ["Fly"] = 142.83, ["Ride"] = 65.62, ["Fly|Ride"] = 173.78, ["Neon"] = 328.02, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 426.39, ["Mega|Ride"] = 1132.69, ["Mega|Fly|Ride"] = 1160.25}},
    ["rbxassetid://98003529163435"] = {name = "Maine Coon", prices = {["default"] = 18.35, ["Fly"] = 77.44, ["Ride"] = 54.92, ["Fly|Ride"] = 142.86, ["Neon"] = 49.54, ["Neon|Ride"] = 98.44, ["Neon|Fly|Ride"] = 611.86, ["Mega"] = 202.13, ["Mega|Fly"] = 474.36, ["Mega|Ride"] = 219.19, ["Mega|Fly|Ride"] = 305.82}},
    ["rbxassetid://12488273089"] = {name = "Yellow-lipped Sea Krait", prices = {["default"] = 2.1, ["Fly"] = 26.23, ["Ride"] = 14.94, ["Fly|Ride"] = 33.55, ["Neon"] = 10.19, ["Neon|Ride"] = 21, ["Mega"] = 126, ["Mega|Fly|Ride"] = 251.99}},
    ["rbxassetid://96760582519875"] = {name = "Cozy Mistletroll", prices = {["default"] = 12.63, ["Ride"] = 44.3, ["Fly|Ride"] = 65.58, ["Neon"] = 27.57, ["Neon|Ride"] = 90.57, ["Neon|Fly|Ride"] = 420, ["Mega"] = 200.5, ["Mega|Fly"] = 525, ["Mega|Ride"] = 254.63, ["Mega|Fly|Ride"] = 389.68}},
    ["rbxassetid://85229142142232"] = {name = "Bunny Swirl", prices = {["default"] = 60.33, ["Fly"] = 131.25, ["Ride"] = 98.44, ["Fly|Ride"] = 236.25, ["Neon"] = 131.02, ["Neon|Ride"] = 186.92, ["Neon|Fly|Ride"] = 284.62, ["Mega"] = 412.46, ["Mega|Ride"] = 392.05, ["Mega|Fly|Ride"] = 530.98}},
    ["rbxassetid://121192022038625"] = {name = "Stygian Owl", prices = {["default"] = 2.1, ["Fly"] = 85.28, ["Ride"] = 18.38, ["Neon"] = 3.94, ["Neon|Fly"] = 198.19, ["Neon|Ride"] = 32.81, ["Neon|Fly|Ride"] = 236.25, ["Mega"] = 33.05, ["Mega|Ride"] = 120.52, ["Mega|Fly|Ride"] = 325.49}},
    ["rbxassetid://83732262844708"] = {name = "Pain au Chat", prices = {["default"] = 3.93, ["Ride"] = 70.88, ["Fly|Ride"] = 71.44, ["Neon"] = 32.82, ["Neon|Ride"] = 91.88, ["Mega"] = 246.74, ["Mega|Fly|Ride"] = 476.42}},
    ["rbxassetid://12792506715"] = {name = "Goose", prices = {["default"] = 956.71, ["Fly"] = 2131.39, ["Ride"] = 1002.75, ["Fly|Ride"] = 1050, ["Neon|Ride"] = 3079.92, ["Neon|Fly|Ride"] = 5095.02, ["Mega|Fly|Ride"] = 12357.42}},
    ["rbxassetid://12779257292"] = {name = "Pudding Cat", prices = {["default"] = 23.34, ["Ride"] = 68.03, ["Fly|Ride"] = 210, ["Neon"] = 164.17, ["Neon|Ride"] = 162.29, ["Neon|Fly|Ride"] = 394.42, ["Mega"] = 364.56, ["Mega|Ride"] = 362.25, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://83376259738301"] = {name = "Mrs. Whiskerpips", prices = {["default"] = 4.7, ["Fly"] = 45.42, ["Ride"] = 19.66, ["Fly|Ride"] = 65.63, ["Neon"] = 11.7, ["Neon|Ride"] = 41.97, ["Neon|Fly|Ride"] = 106.61, ["Mega"] = 72.12, ["Mega|Ride"] = 103.69, ["Mega|Fly|Ride"] = 203.44}},
    ["rbxassetid://110894046614323"] = {name = "Partridge", prices = {["default"] = 10.5, ["Ride"] = 131.22, ["Neon"] = 72.19, ["Mega|Fly|Ride"] = 569.22}},
    ["rbxassetid://114034119324343"] = {name = "Muskrat", prices = {["default"] = 2.1, ["Ride"] = 27.4, ["Fly|Ride"] = 394.42, ["Neon"] = 2.1, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 62.97, ["Mega"] = 11.71, ["Mega|Ride"] = 34.13, ["Mega|Fly|Ride"] = 91.88}},
    ["rbxassetid://15547904644"] = {name = "Harp Seal", prices = {["default"] = 82.1, ["Ride"] = 143.07, ["Fly|Ride"] = 275.57, ["Neon"] = 257.25, ["Neon|Ride"] = 288.75, ["Neon|Fly|Ride"] = 492.64, ["Mega"] = 1207.5, ["Mega|Ride"] = 892.49, ["Mega|Fly|Ride"] = 1022.44}},
    ["rbxassetid://14978702254"] = {name = "Scarecrow Cat", prices = {["default"] = 3.56, ["Fly"] = 98.44, ["Ride"] = 17.31, ["Fly|Ride"] = 816.08, ["Neon"] = 31.49, ["Neon|Ride"] = 84, ["Mega"] = 353.91, ["Mega|Ride"] = 228.38, ["Mega|Fly|Ride"] = 426.39}},
    ["rbxassetid://95871612352029"] = {name = "Cold Cube", prices = {["default"] = 2.1, ["Ride"] = 25.49, ["Neon"] = 9.18, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 78.68, ["Mega|Fly|Ride"] = 284.62}},
    ["rbxassetid://114456035353449"] = {name = "Bauble Buddies", prices = {["default"] = 39.38, ["Fly"] = 142.83, ["Ride"] = 51.19, ["Fly|Ride"] = 109.6, ["Neon"] = 169.58, ["Neon|Ride"] = 206.8, ["Neon|Fly|Ride"] = 343.93, ["Mega"] = 409.48, ["Mega|Ride"] = 436.96, ["Mega|Fly|Ride"] = 497.44}},
    ["rbxassetid://15383967605"] = {name = "Gingerbread Mouse", prices = {["default"] = 8.66, ["Fly"] = 170.63, ["Ride"] = 45.94, ["Neon"] = 62.92, ["Neon|Fly"] = 179.82, ["Neon|Ride"] = 93.28, ["Neon|Fly|Ride"] = 140.72, ["Mega"] = 381.94, ["Mega|Ride"] = 370.13, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://11767069383"] = {name = "Woolly Rhino", prices = {["default"] = 41, ["Ride"] = 284.55, ["Neon"] = 165.38, ["Neon|Ride"] = 569.22, ["Neon|Fly|Ride"] = 906.29, ["Mega"] = 958.3, ["Mega|Ride"] = 1464.62, ["Mega|Fly|Ride"] = 1137.38}},
    ["rbxassetid://95133623103638"] = {name = "Samoyed", prices = {["default"] = 5.75, ["Ride"] = 28.75, ["Neon"] = 18.98, ["Neon|Ride"] = 78.67, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 85.22, ["Mega|Ride"] = 135.59, ["Mega|Fly|Ride"] = 236.78}},
    ["rbxassetid://8071236757"] = {name = "St Bernard", prices = {["default"] = 6.57, ["Fly"] = 28.88, ["Ride"] = 20.94, ["Fly|Ride"] = 106.61, ["Neon"] = 67.81, ["Neon|Ride"] = 63.66, ["Neon|Fly|Ride"] = 101.07, ["Mega"] = 354.37, ["Mega|Ride"] = 380.63, ["Mega|Fly|Ride"] = 466.33}},
    ["rbxassetid://14276930615"] = {name = "Alley Cat", prices = {["default"] = 107.51, ["Fly"] = 198.19, ["Ride"] = 133.77, ["Fly|Ride"] = 208.69, ["Neon"] = 459.38, ["Neon|Ride"] = 577.5, ["Neon|Fly|Ride"] = 538.13, ["Mega"] = 2098.69, ["Mega|Ride"] = 2198.44, ["Mega|Fly|Ride"] = 1968.75}},
    ["rbxassetid://6498256417"] = {name = "Dolphin", prices = {["default"] = 2.1, ["Fly"] = 18.04, ["Ride"] = 15.86, ["Fly|Ride"] = 34.28, ["Neon"] = 15.89, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 18.27, ["Neon|Fly|Ride"] = 49.88, ["Mega"] = 78.46, ["Mega|Ride"] = 103.42, ["Mega|Fly|Ride"] = 190.99}},
    ["rbxassetid://7734900468"] = {name = "Halloween White Skeleton Dog", prices = {["default"] = 3.92, ["Fly"] = 54.79, ["Ride"] = 19.09, ["Fly|Ride"] = 50.53, ["Neon"] = 18.38, ["Neon|Ride"] = 31.38, ["Neon|Fly|Ride"] = 84, ["Mega"] = 142.85, ["Mega|Fly"] = 328.76, ["Mega|Ride"] = 188.76, ["Mega|Fly|Ride"] = 341.25}},
    ["rbxassetid://9982202041"] = {name = "Poodle", prices = {["default"] = 2.1, ["Fly"] = 31.84, ["Ride"] = 11.7, ["Fly|Ride"] = 30.71, ["Neon"] = 2.1, ["Neon|Fly"] = 19.48, ["Neon|Ride"] = 12.5, ["Neon|Fly|Ride"] = 27.74, ["Mega"] = 11.67, ["Mega|Ride"] = 23.63, ["Mega|Fly|Ride"] = 72.12}},
    ["rbxassetid://73671766703168"] = {name = "Pilot Gull", prices = {["default"] = 2.1, ["Ride"] = 26.24, ["Neon"] = 3.47, ["Neon|Ride"] = 42.66, ["Neon|Fly|Ride"] = 78.12, ["Mega"] = 14.7, ["Mega|Fly"] = 85.29, ["Mega|Ride"] = 61.69, ["Mega|Fly|Ride"] = 78.75}},
    ["rbxassetid://14146127209"] = {name = "Indian Leopard", prices = {["default"] = 2.1, ["Fly"] = 133.64, ["Ride"] = 19.69, ["Neon"] = 22.23, ["Neon|Ride"] = 66.29, ["Mega"] = 255.94, ["Mega|Ride"] = 142.11}},
    ["rbxassetid://113558592714438"] = {name = "Seabed Creeper", prices = {["default"] = 31.01, ["Ride"] = 124.72, ["Fly|Ride"] = 213.21, ["Neon"] = 147, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 630, ["Mega"] = 466.33, ["Mega|Fly|Ride"] = 465.94}},
    ["rbxassetid://4281674713"] = {name = "Bee", prices = {["default"] = 2.1, ["Fly"] = 12.46, ["Ride"] = 13.12, ["Fly|Ride"] = 36.05, ["Neon"] = 8.5, ["Neon|Fly"] = 28, ["Neon|Ride"] = 20.97, ["Neon|Fly|Ride"] = 55.13, ["Mega"] = 105, ["Mega|Fly"] = 208.69, ["Mega|Ride"] = 115.5, ["Mega|Fly|Ride"] = 120.75}},
    ["rbxassetid://5862774392"] = {name = "Bat", prices = {["default"] = 2.1, ["Fly"] = 22.32, ["Ride"] = 17.05, ["Fly|Ride"] = 45.89, ["Neon"] = 6.55, ["Neon|Fly"] = 41.99, ["Neon|Ride"] = 19.67, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 106.61, ["Mega|Fly"] = 190.82, ["Mega|Ride"] = 109.62, ["Mega|Fly|Ride"] = 149.23}},
    ["rbxassetid://18223359092"] = {name = "Birthday Butterfly 2024", prices = {["default"] = 2.1, ["Fly"] = 25.59, ["Ride"] = 24.93, ["Fly|Ride"] = 65.63, ["Neon"] = 10.48, ["Neon|Fly"] = 95.49, ["Neon|Ride"] = 31.28, ["Neon|Fly|Ride"] = 57.21, ["Mega"] = 91.88, ["Mega|Fly"] = 284.62, ["Mega|Ride"] = 83.01, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://17822765706"] = {name = "Pink Betta Fish", prices = {["default"] = 10.77, ["Fly"] = 43.32, ["Ride"] = 131.14, ["Neon"] = 26.25, ["Neon|Ride"] = 106.61, ["Neon|Fly|Ride"] = 141.86, ["Mega"] = 241.98, ["Mega|Ride"] = 292.08, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://14146174264"] = {name = "Rock Pigeon", prices = {["default"] = 3.5, ["Fly"] = 160.63, ["Neon"] = 72.16, ["Neon|Ride"] = 42.66, ["Neon|Fly|Ride"] = 291.38, ["Mega"] = 169.32, ["Mega|Ride"] = 283.29, ["Mega|Fly|Ride"] = 763.24}},
    ["rbxassetid://11758575946"] = {name = "Water Moon Bear", prices = {["default"] = 2.63, ["Fly"] = 62.4, ["Ride"] = 16.65, ["Fly|Ride"] = 57.26, ["Neon"] = 15.7, ["Neon|Fly"] = 196.65, ["Neon|Ride"] = 33.81, ["Neon|Fly|Ride"] = 66.94, ["Mega"] = 183.75, ["Mega|Ride"] = 170.63, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://6498256132"] = {name = "Seahorse", prices = {["default"] = 2.1, ["Fly"] = 20.22, ["Ride"] = 15.74, ["Fly|Ride"] = 52.5, ["Neon"] = 32.82, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 45.85, ["Neon|Fly|Ride"] = 108.94, ["Mega"] = 425.33, ["Mega|Ride"] = 154.74, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://13664973582"] = {name = "Many Mackerel", prices = {["default"] = 144.38, ["Fly"] = 393.75, ["Ride"] = 275.63, ["Fly|Ride"] = 280.88, ["Neon"] = 803.6, ["Neon|Ride"] = 1113, ["Neon|Fly|Ride"] = 897.75, ["Mega|Fly|Ride"] = 3661.88}},
    ["rbxassetid://114806716799554"] = {name = "Ringmaster Gibbon", prices = {["default"] = 3.83, ["Ride"] = 26.25, ["Neon"] = 28.67, ["Neon|Fly|Ride"] = 139.91, ["Mega"] = 309.28, ["Mega|Ride"] = 155.54, ["Mega|Fly|Ride"] = 426.39}},
    ["rbxassetid://14360917588"] = {name = "Magma Moose", prices = {["default"] = 3.82, ["Ride"] = 20.99, ["Fly|Ride"] = 101.85, ["Neon"] = 15.65, ["Neon|Fly"] = 47.25, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 124.92, ["Mega"] = 164.07, ["Mega|Fly"] = 370.97, ["Mega|Ride"] = 236.25, ["Mega|Fly|Ride"] = 369.9}},
    ["rbxassetid://18957942216"] = {name = "Starhopper", prices = {["default"] = 5.07, ["Ride"] = 53.65, ["Fly|Ride"] = 156.23, ["Neon"] = 40.69, ["Neon|Fly|Ride"] = 451.18, ["Mega"] = 419.7, ["Mega|Fly"] = 210, ["Mega|Ride"] = 284.62, ["Mega|Fly|Ride"] = 981.1}},
    ["rbxassetid://3181727071"] = {name = "Puma", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 11.82, ["Fly|Ride"] = 35.66, ["Neon"] = 2.1, ["Neon|Fly"] = 27.33, ["Neon|Ride"] = 14.43, ["Neon|Fly|Ride"] = 39.25, ["Mega"] = 14.44, ["Mega|Fly"] = 85.3, ["Mega|Ride"] = 39.65, ["Mega|Fly|Ride"] = 52.5}},
    ["rbxassetid://4841039508"] = {name = "Rock", prices = {["default"] = 2.1, ["Fly"] = 51.07, ["Ride"] = 19.95, ["Fly|Ride"] = 76.16, ["Neon"] = 14.3, ["Neon|Ride"] = 22.29, ["Neon|Fly|Ride"] = 86.19, ["Mega"] = 122.07, ["Mega|Ride"] = 98.44, ["Mega|Fly|Ride"] = 232.32}},
    ["rbxassetid://94235745630523"] = {name = "Rainbow Trout", prices = {["default"] = 2.1, ["Ride"] = 57.58, ["Neon"] = 9.21, ["Neon|Ride"] = 78.12, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 70, ["Mega|Ride"] = 137.82, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://4440867249"] = {name = "Llama", prices = {["default"] = 61.69, ["Fly"] = 142.83, ["Ride"] = 70.03, ["Fly|Ride"] = 150.94, ["Neon"] = 338.99, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 337.31, ["Mega|Ride"] = 1413.46, ["Mega|Fly|Ride"] = 1449.7}},
    ["rbxassetid://11571113805"] = {name = "Bloodhound", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 23.63, ["Fly|Ride"] = 62.34, ["Neon"] = 19.05, ["Neon|Ride"] = 56.43, ["Neon|Fly|Ride"] = 142.85, ["Mega"] = 122.59, ["Mega|Ride"] = 141.75, ["Mega|Fly|Ride"] = 241.98}},
    ["rbxassetid://78423968285099"] = {name = "Wren", prices = {["default"] = 2.1, ["Ride"] = 57.56, ["Fly|Ride"] = 142.86, ["Neon"] = 4.24, ["Neon|Ride"] = 177.07, ["Neon|Fly|Ride"] = 523.46, ["Mega"] = 88.49, ["Mega|Fly"] = 415.73, ["Mega|Ride"] = 126, ["Mega|Fly|Ride"] = 383.75}},
    ["rbxassetid://110871792705214"] = {name = "Burger Bear", prices = {["default"] = 43.6, ["Fly"] = 132.92, ["Ride"] = 72.12, ["Fly|Ride"] = 240.19, ["Neon"] = 141.75, ["Neon|Ride"] = 154.88, ["Neon|Fly|Ride"] = 317.5, ["Mega"] = 459.38, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://3181727637"] = {name = "Fennec Fox", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 14.42, ["Fly|Ride"] = 28.88, ["Neon"] = 2.1, ["Neon|Fly"] = 16.01, ["Neon|Ride"] = 13.42, ["Neon|Fly|Ride"] = 35.26, ["Mega"] = 17.05, ["Mega|Ride"] = 32, ["Mega|Fly|Ride"] = 78.59}},
    ["rbxassetid://115530716039589"] = {name = "Milk Choccybunny", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Neon"] = 3.93, ["Neon|Ride"] = 55.13, ["Neon|Fly|Ride"] = 168.34, ["Mega"] = 17.82, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 56.23, ["Mega|Fly|Ride"] = 115.27}},
    ["rbxassetid://83001092186817"] = {name = "White Choccybunny", prices = {["default"] = 2.1, ["Ride"] = 99.42, ["Neon"] = 6.56, ["Neon|Ride"] = 69.28, ["Mega"] = 40.69, ["Mega|Ride"] = 74.82, ["Mega|Fly|Ride"] = 324.07}},
    ["rbxassetid://103795616446776"] = {name = "Waffle Wyrm", prices = {["default"] = 5.24, ["Fly"] = 42.47, ["Ride"] = 32.45, ["Fly|Ride"] = 94.68, ["Neon"] = 12.47, ["Neon|Fly"] = 64.78, ["Neon|Ride"] = 52.41, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 75.37, ["Mega|Fly"] = 141.75, ["Mega|Ride"] = 120.75, ["Mega|Fly|Ride"] = 217.23}},
    ["rbxassetid://9982358951"] = {name = "Orangutan", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 10.37, ["Fly|Ride"] = 36.15, ["Neon"] = 2.1, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 42.66, ["Mega"] = 15.73, ["Mega|Fly"] = 30.19, ["Mega|Ride"] = 34.95, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://129021417712364"] = {name = "Kage Crow", prices = {["default"] = 9.17, ["Ride"] = 43.31, ["Fly|Ride"] = 65.63, ["Neon"] = 45.94, ["Neon|Ride"] = 183.74, ["Neon|Fly|Ride"] = 200.17, ["Mega|Ride"] = 426.39, ["Mega|Fly|Ride"] = 412.54}},
    ["rbxassetid://4849941238"] = {name = "Hedgehog", prices = {["default"] = 2302.13, ["Ride"] = 2034.38, ["Fly|Ride"] = 2229.03, ["Neon|Fly|Ride"] = 9238.55, ["Mega|Fly|Ride"] = 23315.86}},
    ["rbxassetid://4800190144"] = {name = "Ginger Cat", prices = {["default"] = 2.1, ["Fly"] = 28.17, ["Ride"] = 15.25, ["Fly|Ride"] = 39.64, ["Neon"] = 7.4, ["Neon|Fly"] = 41.85, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 44.63, ["Mega"] = 49.87, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 145.89}},
    ["rbxassetid://18119333909"] = {name = "Rodeo Bull", prices = {["default"] = 2.1, ["Ride"] = 34.99, ["Neon"] = 2.63, ["Neon|Ride"] = 71.44, ["Neon|Fly|Ride"] = 71.44, ["Mega"] = 49.05, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 255.85}},
    ["rbxassetid://11837080223"] = {name = "Highland Cow", prices = {["default"] = 28.64, ["Ride"] = 29.89, ["Fly|Ride"] = 131.24, ["Neon"] = 57.18, ["Neon|Ride"] = 75.06, ["Neon|Fly|Ride"] = 169.32, ["Mega"] = 422.13, ["Mega|Ride"] = 417.86, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://14398816006"] = {name = "Rooster", prices = {["default"] = 33.16, ["Ride"] = 109.58, ["Fly|Ride"] = 85.32, ["Neon"] = 125, ["Neon|Ride"] = 127.94, ["Neon|Fly|Ride"] = 424.99, ["Mega"] = 426.39, ["Mega|Ride"] = 557.82, ["Mega|Fly|Ride"] = 1458.19}},
    ["rbxassetid://3409444089"] = {name = "Hyena", prices = {["default"] = 131.14, ["Fly"] = 282.86, ["Ride"] = 164.07, ["Fly|Ride"] = 219.19, ["Neon"] = 851.71, ["Neon|Ride"] = 551.25, ["Neon|Fly|Ride"] = 776.86, ["Mega"] = 6395.67, ["Mega|Ride"] = 3325.75, ["Mega|Fly|Ride"] = 2972.1}},
    ["rbxassetid://127067345833475"] = {name = "Hummingbird", prices = {["default"] = 4.66, ["Fly"] = 127.89, ["Ride"] = 21.23, ["Fly|Ride"] = 109.8, ["Neon"] = 16, ["Neon|Fly"] = 85.3, ["Neon|Ride"] = 44.63, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 816.08, ["Mega|Ride"] = 141.75, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://130497948875084"] = {name = "Marabou Stork", prices = {["default"] = 2.1, ["Ride"] = 21.33, ["Neon"] = 6.35, ["Neon|Fly"] = 92.76, ["Neon|Ride"] = 34.13, ["Mega"] = 100.22, ["Mega|Ride"] = 249.38, ["Mega|Fly|Ride"] = 347.82}},
    ["rbxassetid://127017727552531"] = {name = "Angus Calf", prices = {["default"] = 2.1, ["Fly"] = 101.99, ["Ride"] = 32.81, ["Neon"] = 7.35, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 26.22, ["Mega"] = 85.76, ["Mega|Ride"] = 106.63, ["Mega|Fly|Ride"] = 269.07}},
    ["rbxassetid://12779130089"] = {name = "Sprout Snail", prices = {["default"] = 12.84, ["Ride"] = 116.57, ["Neon"] = 322.88, ["Neon|Ride"] = 132.3, ["Neon|Fly|Ride"] = 298.48, ["Mega"] = 367.5, ["Mega|Ride"] = 466.33, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://117824155556510"] = {name = "Princess Mare", prices = {["default"] = 2.1, ["Ride"] = 70.55, ["Neon"] = 2.1, ["Neon|Ride"] = 26.25, ["Mega"] = 13.01, ["Mega|Ride"] = 124.78, ["Mega|Fly|Ride"] = 255.85}},
    ["rbxassetid://122766274014139"] = {name = "Gaelic Fae", prices = {["default"] = 76.39, ["Fly"] = 172.51, ["Ride"] = 92.89, ["Fly|Ride"] = 188.9, ["Neon"] = 338.63, ["Neon|Fly"] = 540.45, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 426.39, ["Mega"] = 1563.76, ["Mega|Ride"] = 1115.63, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://17255807019"] = {name = "Weevil", prices = {["default"] = 2.1, ["Ride"] = 32.29, ["Neon"] = 11.65, ["Neon|Fly|Ride"] = 284.62, ["Mega"] = 77.44, ["Mega|Ride"] = 122.07}},
    ["rbxassetid://3743720235"] = {name = "Capybara", prices = {["default"] = 28.86, ["Fly"] = 156.2, ["Ride"] = 52.34, ["Fly|Ride"] = 137.82, ["Neon"] = 157.5, ["Neon|Ride"] = 356.04, ["Neon|Fly|Ride"] = 319.8, ["Mega"] = 1575, ["Mega|Ride"] = 1756.86, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://106815320234576"] = {name = "Ehecatl", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 39.64, ["Fly|Ride"] = 71.02, ["Neon"] = 3.84, ["Neon|Ride"] = 28.8, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 45.91, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 264.65}},
    ["rbxassetid://110449571836616"] = {name = "Irish Setter", prices = {["default"] = 2.1, ["Ride"] = 2842.89, ["Neon"] = 10.66, ["Neon|Ride"] = 36.75, ["Neon|Fly|Ride"] = 426.39, ["Mega"] = 59.59, ["Mega|Ride"] = 108.74, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://93751644677101"] = {name = "Winter Doe", prices = {["default"] = 7.03, ["Ride"] = 142.86, ["Fly|Ride"] = 142.86, ["Neon"] = 39.58, ["Neon|Fly"] = 291.38, ["Neon|Ride"] = 44.31, ["Neon|Fly|Ride"] = 410.28, ["Mega"] = 138.59, ["Mega|Ride"] = 288.75, ["Mega|Fly|Ride"] = 356.04}},
    ["rbxassetid://90667836208550"] = {name = "Munchkin Cat", prices = {["default"] = 323.87, ["Ride"] = 354.38, ["Fly|Ride"] = 453.5, ["Neon"] = 826.87, ["Neon|Ride"] = 903.94, ["Neon|Fly|Ride"] = 918.75, ["Mega"] = 3981.31, ["Mega|Ride"] = 2229.94, ["Mega|Fly|Ride"] = 2812.93}},
    ["rbxassetid://3743734696"] = {name = "Rhino", prices = {["default"] = 25.47, ["Fly"] = 42.63, ["Ride"] = 40.69, ["Fly|Ride"] = 95.4, ["Neon"] = 131.25, ["Neon|Ride"] = 155.79, ["Neon|Fly|Ride"] = 209.9, ["Mega|Ride"] = 776.02, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://7734928397"] = {name = "Halloween Blue Scorpion", prices = {["default"] = 2.1, ["Fly"] = 39.37, ["Ride"] = 16.79, ["Fly|Ride"] = 51.48, ["Neon"] = 4.29, ["Neon|Fly"] = 138.58, ["Neon|Ride"] = 20.19, ["Neon|Fly|Ride"] = 36.04, ["Mega"] = 34.01, ["Mega|Ride"] = 42.47, ["Mega|Fly|Ride"] = 266.6}},
    ["rbxassetid://116859365721104"] = {name = "Shadow Dragon Ducky", prices = {["default"] = 5.72, ["Fly"] = 89.98, ["Ride"] = 33.5, ["Fly|Ride"] = 76.39, ["Neon"] = 30.39, ["Neon|Ride"] = 42.66, ["Neon|Fly|Ride"] = 105, ["Mega"] = 204.02, ["Mega|Fly"] = 959.46, ["Mega|Ride"] = 198.28, ["Mega|Fly|Ride"] = 309.75}},
    ["rbxassetid://6060991084"] = {name = "Musk Ox", prices = {["default"] = 6.13, ["Ride"] = 23.63, ["Fly|Ride"] = 49.66, ["Neon"] = 53.65, ["Neon|Ride"] = 71.44, ["Neon|Fly|Ride"] = 156.19, ["Mega"] = 314.47, ["Mega|Ride"] = 251.58, ["Mega|Fly|Ride"] = 390.15}},
    ["rbxassetid://119284351481681"] = {name = "Violet Friend", prices = {["default"] = 3.94, ["Ride"] = 42.66, ["Neon"] = 11.69, ["Neon|Ride"] = 59.07, ["Mega"] = 42.92, ["Mega|Ride"] = 121.13, ["Mega|Fly|Ride"] = 584.15}},
    ["rbxassetid://10971808356"] = {name = "Basilisk", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 14.42, ["Fly|Ride"] = 26.25, ["Neon"] = 12.79, ["Neon|Ride"] = 28.8, ["Neon|Fly|Ride"] = 284.62, ["Mega"] = 223.13, ["Mega|Ride"] = 344.5, ["Mega|Fly|Ride"] = 389.4}},
    ["rbxassetid://3744706727"] = {name = "Platypus", prices = {["default"] = 85.29, ["Ride"] = 89.59, ["Fly|Ride"] = 183.74, ["Neon|Ride"] = 616.88, ["Neon|Fly|Ride"] = 530.2, ["Mega|Ride"] = 2487.82, ["Mega|Fly|Ride"] = 2097.38}},
    ["rbxassetid://12480556316"] = {name = "Black Macaque", prices = {["default"] = 36.33, ["Ride"] = 85.24, ["Neon"] = 192.94, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 207.53, ["Mega"] = 616.88, ["Mega|Ride"] = 616.88, ["Mega|Fly|Ride"] = 693}},
    ["rbxassetid://4849941000"] = {name = "Dalmatian", prices = {["default"] = 1900.4, ["Fly"] = 3410.21, ["Ride"] = 1706.25, ["Fly|Ride"] = 1701.32, ["Neon"] = 12791.33, ["Neon|Fly|Ride"] = 4994.07, ["Mega|Fly|Ride"] = 20207.87}},
    ["rbxassetid://139319822015938"] = {name = "Sea Skeleton Panda", prices = {["default"] = 2.1, ["Fly"] = 65625, ["Ride"] = 22.32, ["Fly|Ride"] = 157.5, ["Neon"] = 5.18, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 219.6, ["Mega"] = 70.88, ["Mega|Fly"] = 786.19, ["Mega|Ride"] = 126.34, ["Mega|Fly|Ride"] = 425.33}},
    ["rbxassetid://104838807480936"] = {name = "Winter Fawn", prices = {["default"] = 7.49, ["Ride"] = 42.77, ["Fly|Ride"] = 284.62, ["Neon"] = 31.08, ["Neon|Ride"] = 116.82, ["Neon|Fly|Ride"] = 305.26, ["Mega"] = 114.87, ["Mega|Ride"] = 229.69, ["Mega|Fly|Ride"] = 274.32}},
    ["rbxassetid://100705885132301"] = {name = "Cabbit", prices = {["default"] = 860.14, ["Fly"] = 1229.82, ["Ride"] = 905.63, ["Fly|Ride"] = 970.29, ["Neon"] = 3290.15, ["Neon|Ride"] = 3411.02, ["Neon|Fly|Ride"] = 2677.5, ["Mega"] = 15544.7, ["Mega|Ride"] = 16141.58, ["Mega|Fly|Ride"] = 7861.88}},
    ["rbxassetid://12480406935"] = {name = "Binturong", prices = {["default"] = 34.12, ["Ride"] = 51.19, ["Neon"] = 374.69, ["Neon|Ride"] = 213.21, ["Neon|Fly|Ride"] = 787.5, ["Mega"] = 763.88, ["Mega|Ride"] = 669.38, ["Mega|Fly|Ride"] = 852.77}},
    ["rbxassetid://73245262062822"] = {name = "Prism Snake", prices = {["default"] = 2.1, ["Ride"] = 18.31, ["Neon"] = 9.18, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 179.45, ["Mega"] = 248.97, ["Mega|Ride"] = 270.77, ["Mega|Fly|Ride"] = 274.98}},
    ["rbxassetid://113717425344888"] = {name = "Magpie", prices = {["default"] = 2.1, ["Fly"] = 19.67, ["Neon"] = 3.63, ["Mega"] = 14.43, ["Mega|Ride"] = 57.58}},
    ["rbxassetid://10318105900"] = {name = "Purple Butterfly", prices = {["default"] = 69.57, ["Ride"] = 156.19, ["Fly|Ride"] = 656.25, ["Neon"] = 462.63, ["Neon|Ride"] = 561.77, ["Neon|Fly|Ride"] = 918.75, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 2459.15}},
    ["rbxassetid://95049698731940"] = {name = "Throwback Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15503941919"] = {name = "Arctic Hare", prices = {["default"] = 4.78, ["Ride"] = 157.5, ["Neon"] = 20.98, ["Neon|Ride"] = 90.57, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 113.27, ["Mega|Ride"] = 146.99, ["Mega|Fly|Ride"] = 263.82}},
    ["rbxassetid://10274421272"] = {name = "Royal Corgi", prices = {["default"] = 124.13, ["Neon"] = 590.63, ["Mega"] = 3017.44, ["Mega|Fly|Ride"] = 2302.44}},
    ["rbxassetid://13978968837"] = {name = "Bird of Paradise", prices = {["default"] = 2.57, ["Fly"] = 105, ["Fly|Ride"] = 114.07, ["Neon"] = 49.83, ["Neon|Ride"] = 262.26, ["Mega"] = 210, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 404.55}},
    ["rbxassetid://3261465850"] = {name = "Pink Cat", prices = {["default"] = 215.04, ["Ride"] = 280.87, ["Fly|Ride"] = 305.82, ["Neon"] = 995.6, ["Neon|Ride"] = 1165.8, ["Neon|Fly|Ride"] = 720.57, ["Mega|Fly|Ride"] = 3134.25}},
    ["rbxassetid://8969010905"] = {name = "Red Fox", prices = {["default"] = 2.63, ["Fly"] = 28.8, ["Ride"] = 19.66, ["Fly|Ride"] = 66.47, ["Neon"] = 34.99, ["Neon|Ride"] = 31.23, ["Neon|Fly|Ride"] = 233.18, ["Mega"] = 280.87, ["Mega|Ride"] = 249.27, ["Mega|Fly|Ride"] = 348.81}},
    ["rbxassetid://3181728128"] = {name = "Red Panda", prices = {["default"] = 2.1, ["Fly"] = 24.43, ["Ride"] = 13.77, ["Fly|Ride"] = 34.16, ["Neon"] = 3.87, ["Neon|Fly"] = 28.54, ["Neon|Ride"] = 13.13, ["Neon|Fly|Ride"] = 48.57, ["Mega"] = 28.8, ["Mega|Fly"] = 426.39, ["Mega|Ride"] = 62.89, ["Mega|Fly|Ride"] = 113.01}},
    ["rbxassetid://13077769577"] = {name = "Pelican", prices = {["default"] = 1215.19, ["Ride"] = 1050, ["Fly|Ride"] = 905.63, ["Neon|Fly|Ride"] = 7574.44, ["Mega"] = 27714.51, ["Mega|Fly|Ride"] = 28425.5}},
    ["rbxassetid://115281603518501"] = {name = "DJ Snooze", prices = {["default"] = 6.56, ["Fly"] = 980.19, ["Ride"] = 36.67, ["Neon"] = 25.07, ["Neon|Ride"] = 91.88, ["Mega"] = 150.94, ["Mega|Ride"] = 201.7, ["Mega|Fly|Ride"] = 419.35}},
    ["rbxassetid://111847888001946"] = {name = "Choco Penguin", prices = {["default"] = 5.23, ["Fly"] = 54.37, ["Ride"] = 27.72, ["Fly|Ride"] = 65.63, ["Neon"] = 20.14, ["Neon|Fly"] = 127.94, ["Neon|Ride"] = 39.48, ["Neon|Fly|Ride"] = 118.33, ["Mega"] = 116.28, ["Mega|Fly"] = 221.73, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 219.09}},
    ["rbxassetid://4621220487"] = {name = "Panda", prices = {["default"] = 29.91, ["Fly"] = 28.55, ["Ride"] = 31.77, ["Fly|Ride"] = 65.58, ["Neon"] = 136.45, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 1137.38, ["Mega|Fly|Ride"] = 560.44}},
    ["rbxassetid://12917347184"] = {name = "Flower Power Duckling", prices = {["default"] = 12.73, ["Fly"] = 44.79, ["Ride"] = 30.96, ["Fly|Ride"] = 71.44, ["Neon"] = 61.69, ["Neon|Fly"] = 71.44, ["Neon|Ride"] = 40.82, ["Neon|Fly|Ride"] = 114.07, ["Mega"] = 259.88, ["Mega|Ride"] = 353.91, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://93775555430694"] = {name = "Pumpkin Friend", prices = {["default"] = 18.5, ["Ride"] = 28.79, ["Fly|Ride"] = 636.57, ["Neon"] = 62.99, ["Neon|Ride"] = 81.03, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 364.49, ["Mega|Ride"] = 361.36, ["Mega|Fly|Ride"] = 456.24}},
    ["rbxassetid://83317902236850"] = {name = "Kakapo", prices = {["default"] = 2.1, ["Ride"] = 98.44, ["Fly|Ride"] = 150.55, ["Neon"] = 2.1, ["Neon|Ride"] = 85.3, ["Mega"] = 17.05, ["Mega|Fly"] = 127.94, ["Mega|Ride"] = 110.25, ["Mega|Fly|Ride"] = 291.38}},
    ["rbxassetid://5862774043"] = {name = "Ghost Bunny", prices = {["default"] = 25.98, ["Fly"] = 28.8, ["Ride"] = 38.41, ["Fly|Ride"] = 84, ["Neon"] = 159.59, ["Neon|Fly"] = 310.21, ["Neon|Ride"] = 153.46, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 3411.02, ["Mega|Fly|Ride"] = 808.5}},
    ["rbxassetid://10639131895"] = {name = "Spider Crab", prices = {["default"] = 2.1, ["Fly"] = 756.44, ["Ride"] = 25.7, ["Fly|Ride"] = 99.6, ["Neon"] = 39.37, ["Neon|Ride"] = 92.76, ["Neon|Fly|Ride"] = 127.94, ["Mega"] = 218.03, ["Mega|Ride"] = 711}},
    ["rbxassetid://10193736072"] = {name = "Red Crowned Crane", prices = {["default"] = 2.1, ["Fly"] = 31.48, ["Ride"] = 18.38, ["Fly|Ride"] = 68.25, ["Neon"] = 62.91, ["Neon|Fly"] = 63.97, ["Neon|Ride"] = 64.32, ["Mega"] = 852.77, ["Mega|Ride"] = 210.66, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://13804047294"] = {name = "Arctic Tern", prices = {["default"] = 9.34, ["Ride"] = 61.69, ["Neon"] = 38.38, ["Mega"] = 105, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://14883937353"] = {name = "Ghost Dog", prices = {["default"] = 13.13, ["Fly"] = 262.49, ["Ride"] = 39.38, ["Fly|Ride"] = 137.82, ["Neon"] = 96.08, ["Neon|Ride"] = 142.86, ["Neon|Fly|Ride"] = 178.1, ["Mega"] = 1421.99, ["Mega|Ride"] = 1412.09, ["Mega|Fly|Ride"] = 530.25}},
    ["rbxassetid://103241919688695"] = {name = "2025 Birthday Butterfly", prices = {["default"] = 3.93, ["Neon"] = 9.17, ["Neon|Ride"] = 78.75, ["Mega"] = 69.27, ["Mega|Fly|Ride"] = 311.28}},
    ["rbxassetid://86594144838863"] = {name = "Tree Frog", prices = {["default"] = 2.1, ["Ride"] = 27.15, ["Neon"] = 2.1, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 206.8, ["Mega"] = 11.17, ["Mega|Fly|Ride"] = 186.74}},
    ["rbxassetid://99048375832409"] = {name = "Shih Tzu", prices = {["default"] = 2.1, ["Ride"] = 21.21, ["Neon"] = 2.1, ["Neon|Fly"] = 21.33, ["Neon|Ride"] = 22.01, ["Neon|Fly|Ride"] = 71.44, ["Mega"] = 17.05, ["Mega|Ride"] = 41.98, ["Mega|Fly|Ride"] = 85.32}},
    ["rbxassetid://6998403122"] = {name = "Kirin", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 18.35, ["Fly|Ride"] = 23.63, ["Neon"] = 3.93, ["Neon|Fly"] = 142.86, ["Neon|Ride"] = 37.32, ["Neon|Fly|Ride"] = 105, ["Mega"] = 73.24, ["Mega|Fly"] = 156.23, ["Mega|Ride"] = 91.4, ["Mega|Fly|Ride"] = 168}},
    ["rbxassetid://15930472964"] = {name = "Gila Monster", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Fly|Ride"] = 5209.89, ["Neon"] = 15.74, ["Neon|Ride"] = 291.38, ["Mega"] = 140.44, ["Mega|Ride"] = 437.07}},
    ["rbxassetid://5721843144"] = {name = "Dilophosaurus", prices = {["default"] = 2.1, ["Fly"] = 13.11, ["Ride"] = 12.95, ["Fly|Ride"] = 72.19, ["Neon"] = 19.05, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 84.62, ["Mega"] = 208.69, ["Mega|Ride"] = 185.5, ["Mega|Fly|Ride"] = 212.15}},
    ["rbxassetid://109520235810036"] = {name = "Mini Schnauzer", prices = {["default"] = 66.94, ["Fly|Ride"] = 398.68, ["Neon"] = 183.62, ["Neon|Fly"] = 284.62, ["Neon|Ride"] = 356.04, ["Neon|Fly|Ride"] = 313.69, ["Mega"] = 616.88, ["Mega|Ride"] = 681.15, ["Mega|Fly|Ride"] = 848.51}},
    ["rbxassetid://3181728229"] = {name = "Snow Cat", prices = {["default"] = 2.1, ["Fly"] = 25.78, ["Ride"] = 12.66, ["Fly|Ride"] = 31.49, ["Neon"] = 2.1, ["Neon|Fly"] = 14.44, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 38.66, ["Mega"] = 17.07, ["Mega|Fly"] = 26.25, ["Mega|Ride"] = 32.8, ["Mega|Fly|Ride"] = 87.42}},
    ["rbxassetid://4506925747"] = {name = "Wolf", prices = {["default"] = 5.25, ["Fly"] = 36.15, ["Ride"] = 23.46, ["Fly|Ride"] = 77.88, ["Neon"] = 37.79, ["Neon|Fly"] = 70.38, ["Neon|Ride"] = 35.6, ["Neon|Fly|Ride"] = 96.69, ["Mega"] = 262.5, ["Mega|Ride"] = 277.57, ["Mega|Fly|Ride"] = 268.63}},
    ["rbxassetid://5862774473"] = {name = "Albino Bat", prices = {["default"] = 10.47, ["Fly"] = 22.02, ["Ride"] = 18.38, ["Fly|Ride"] = 53.76, ["Neon"] = 82.79, ["Neon|Ride"] = 57.3, ["Neon|Fly|Ride"] = 77.44, ["Mega"] = 853.13, ["Mega|Ride"] = 456.24, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://14978701751"] = {name = "Scarecrow", prices = {["default"] = 2.1, ["Fly"] = 140.38, ["Neon"] = 12.42, ["Neon|Ride"] = 67.17, ["Mega"] = 199.35, ["Mega|Ride"] = 197.95}},
    ["rbxassetid://10235589000"] = {name = "Corgi", prices = {["default"] = 2.1, ["Fly"] = 28.79, ["Ride"] = 13.81, ["Fly|Ride"] = 35.28, ["Neon"] = 3.94, ["Neon|Fly"] = 60.9, ["Neon|Ride"] = 16.01, ["Neon|Fly|Ride"] = 41.34, ["Mega"] = 26.22, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 55.13, ["Mega|Fly|Ride"] = 125.9}},
    ["rbxassetid://103710623311342"] = {name = "Ghost Chick", prices = {["default"] = 2.1, ["Ride"] = 27.57, ["Fly|Ride"] = 93.4, ["Neon"] = 11.64, ["Neon|Ride"] = 46.92, ["Neon|Fly|Ride"] = 213.21, ["Mega"] = 109.6, ["Mega|Fly"] = 735, ["Mega|Ride"] = 118.33, ["Mega|Fly|Ride"] = 271.24}},
    ["rbxassetid://4440866423"] = {name = "Cow", prices = {["default"] = 984.25, ["Ride"] = 984.38, ["Fly|Ride"] = 1067.33, ["Neon|Ride"] = 2229.94, ["Neon|Fly|Ride"] = 2273.25, ["Mega|Fly|Ride"] = 7153.13}},
    ["rbxassetid://15093139154"] = {name = "Slime", prices = {["default"] = 51.14, ["Ride"] = 85.32, ["Fly|Ride"] = 199.35, ["Neon"] = 249.44, ["Neon|Ride"] = 250.68, ["Neon|Fly|Ride"] = 383.75, ["Mega"] = 1050, ["Mega|Ride"] = 1384.67, ["Mega|Fly|Ride"] = 1153.69}},
    ["rbxassetid://82170828935980"] = {name = "Dracula Fish", prices = {["default"] = 2.1, ["Fly"] = 63.49, ["Ride"] = 71.18, ["Neon"] = 6.57, ["Neon|Ride"] = 43.32, ["Neon|Fly|Ride"] = 315, ["Mega"] = 39.38, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 852.77}},
    ["rbxassetid://11109302289"] = {name = "Zombie Wolf", prices = {["default"] = 30.07, ["Ride"] = 52.41, ["Fly|Ride"] = 262.5, ["Neon"] = 139.91, ["Neon|Ride"] = 168, ["Neon|Fly|Ride"] = 292.08, ["Mega"] = 656.24, ["Mega|Ride"] = 805.87, ["Mega|Fly|Ride"] = 895.9}},
    ["rbxassetid://15369729071"] = {name = "Nutcracker Squirrel", prices = {["default"] = 5.25, ["Ride"] = 23.62, ["Neon"] = 30.19, ["Neon|Ride"] = 70.5, ["Neon|Fly|Ride"] = 233.18, ["Mega"] = 226.93, ["Mega|Fly|Ride"] = 1065.95}},
    ["rbxassetid://9800792849"] = {name = "Goat", prices = {["default"] = 273.82, ["Fly"] = 932.43, ["Ride"] = 236.25, ["Fly|Ride"] = 339.75, ["Neon"] = 1236.52, ["Neon|Ride"] = 951.57, ["Neon|Fly|Ride"] = 1182.57, ["Mega|Fly|Ride"] = 4091.07}},
    ["rbxassetid://12509687499"] = {name = "Banded Palm Civet", prices = {["default"] = 2.1, ["Fly"] = 102.38, ["Ride"] = 22.32, ["Neon"] = 9.09, ["Neon|Ride"] = 73.5, ["Mega"] = 127.94, ["Mega|Fly"] = 284.62}},
    ["rbxassetid://10381386150"] = {name = "Rhino Beetle", prices = {["default"] = 2.1, ["Neon"] = 18.36, ["Neon|Ride"] = 53.31, ["Mega"] = 318.73, ["Mega|Ride"] = 333.38}},
    ["rbxassetid://130734656883878"] = {name = "Merry Mistletroll", prices = {["default"] = 26.25, ["Ride"] = 103.69, ["Fly|Ride"] = 156.63, ["Neon"] = 126.05, ["Neon|Ride"] = 199.5, ["Mega"] = 699.49, ["Mega|Ride"] = 392.44, ["Mega|Fly|Ride"] = 752.57}},
    ["rbxassetid://15923337068"] = {name = "Oryx", prices = {["default"] = 2.1, ["Ride"] = 17.84, ["Fly|Ride"] = 140.72, ["Neon"] = 65.63, ["Neon|Ride"] = 93.28, ["Mega"] = 228.13, ["Mega|Ride"] = 127.94, ["Mega|Fly|Ride"] = 426.39}},
    ["rbxassetid://6245080365"] = {name = "Ox", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 12.64, ["Fly|Ride"] = 26.25, ["Neon"] = 2.1, ["Neon|Fly"] = 31.2, ["Neon|Ride"] = 11.67, ["Neon|Fly|Ride"] = 26.25, ["Mega"] = 23.17, ["Mega|Fly"] = 55.13, ["Mega|Ride"] = 35.44, ["Mega|Fly|Ride"] = 68.92}},
    ["rbxassetid://13810870050"] = {name = "African Wild Dog", prices = {["default"] = 5381.25, ["Ride"] = 5132.56, ["Fly|Ride"] = 5490.02, ["Neon"] = 25582.64, ["Neon|Fly|Ride"] = 17718.75, ["Mega|Fly|Ride"] = 79589.67}},
    ["rbxassetid://12596400214"] = {name = "Goldfish", prices = {["default"] = 9.79, ["Ride"] = 52.5, ["Neon"] = 131.13, ["Neon|Ride"] = 85.32, ["Mega"] = 228.38, ["Mega|Ride"] = 309.75, ["Mega|Fly|Ride"] = 341.12}},
    ["rbxassetid://4736656915"] = {name = "Australian Kelpie", prices = {["default"] = 2.1, ["Fly"] = 31.5, ["Ride"] = 17.06, ["Fly|Ride"] = 28.8, ["Neon"] = 15.75, ["Neon|Fly"] = 46.65, ["Neon|Ride"] = 20.24, ["Neon|Fly|Ride"] = 52.49, ["Mega"] = 168.44, ["Mega|Ride"] = 170.57, ["Mega|Fly|Ride"] = 186.82}},
    ["rbxassetid://3743711305"] = {name = "Crocodile", prices = {["default"] = 395.26, ["Fly"] = 420, ["Ride"] = 393.37, ["Fly|Ride"] = 419.58, ["Neon"] = 1279.15, ["Neon|Ride"] = 1398.97, ["Neon|Fly|Ride"] = 1181.25, ["Mega|Fly|Ride"] = 3936.19}},
    ["rbxassetid://74373220330198"] = {name = "Officer Gibbon", prices = {["default"] = 7.88, ["Ride"] = 30.19, ["Neon"] = 21, ["Neon|Ride"] = 291.38, ["Neon|Fly|Ride"] = 284.62, ["Mega"] = 128.63, ["Mega|Ride"] = 569.22, ["Mega|Fly|Ride"] = 582.75}},
    ["rbxassetid://18508184138"] = {name = "Peregrine Falcon", prices = {["default"] = 3.94, ["Fly"] = 110.25, ["Ride"] = 77.42, ["Neon"] = 25.47, ["Neon|Ride"] = 283.56, ["Neon|Fly|Ride"] = 279.81, ["Mega"] = 311.28, ["Mega|Ride"] = 360.94, ["Mega|Fly|Ride"] = 1555.18}},
    ["rbxassetid://92389214029179"] = {name = "Kaijunior", prices = {["default"] = 3.15, ["Ride"] = 37.43, ["Neon"] = 3.94, ["Neon|Ride"] = 29.75, ["Neon|Fly|Ride"] = 75.13, ["Mega"] = 35.83, ["Mega|Ride"] = 83.3, ["Mega|Fly|Ride"] = 191.02}},
    ["rbxassetid://3409443986"] = {name = "Flamingo", prices = {["default"] = 586.79, ["Ride"] = 590.63, ["Fly|Ride"] = 682.5, ["Neon|Fly|Ride"] = 2165.63, ["Mega|Fly|Ride"] = 8751.75}},
    ["rbxassetid://126933432685319"] = {name = "Cattuccino", prices = {["default"] = 2.63, ["Ride"] = 47.25, ["Neon"] = 12.74, ["Neon|Ride"] = 90.57, ["Neon|Fly|Ride"] = 303.81, ["Mega"] = 85.3, ["Mega|Ride"] = 186.43, ["Mega|Fly|Ride"] = 284.12}},
    ["rbxassetid://11631390464"] = {name = "Ermine", prices = {["default"] = 6.45, ["Fly"] = 236.25, ["Ride"] = 56.44, ["Neon"] = 36.11, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 119.73, ["Mega"] = 222.92, ["Mega|Fly"] = 369.9, ["Mega|Ride"] = 189, ["Mega|Fly|Ride"] = 322.88}},
    ["rbxassetid://4708551221"] = {name = "Emu", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 13.12, ["Fly|Ride"] = 34.13, ["Neon"] = 11.46, ["Neon|Fly"] = 42.66, ["Neon|Ride"] = 28.02, ["Neon|Fly|Ride"] = 57.75, ["Mega"] = 115.33, ["Mega|Fly"] = 228.13, ["Mega|Ride"] = 213.21, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://16088266364"] = {name = "Burning Bunny", prices = {["default"] = 22.3, ["Fly"] = 100.2, ["Ride"] = 53.74, ["Fly|Ride"] = 118.96, ["Neon"] = 104.92, ["Neon|Fly|Ride"] = 311.28, ["Mega"] = 391.13, ["Mega|Ride"] = 412.54, ["Mega|Fly|Ride"] = 707.8}},
    ["rbxassetid://80832101513100"] = {name = "2026 Birthday Butterfly", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Neon|Fly|Ride"] = 2040.15, ["Mega"] = 20.89, ["Mega|Fly"] = 89.16, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 207.24}},
    ["rbxassetid://14639007389"] = {name = "Caterpillar", prices = {["default"] = 353.41, ["Ride"] = 396.51, ["Fly|Ride"] = 525, ["Neon"] = 2966.25, ["Neon|Ride"] = 1662.88, ["Neon|Fly|Ride"] = 2352.55, ["Mega|Ride"] = 9093.19, ["Mega|Fly|Ride"] = 4953.85}},
    ["rbxassetid://82920146813845"] = {name = "Little Lamb", prices = {["default"] = 2.1, ["Ride"] = 62.97, ["Neon"] = 6.57, ["Neon|Ride"] = 59.07, ["Mega"] = 61.85, ["Mega|Ride"] = 127.2, ["Mega|Fly|Ride"] = 261.09}},
    ["rbxassetid://96424154406922"] = {name = "Crimson Cape", prices = {["default"] = 2.1, ["Ride"] = 27.72, ["Neon"] = 3.82, ["Neon|Fly"] = 114.07, ["Neon|Ride"] = 50.87, ["Mega"] = 32.82, ["Mega|Ride"] = 155.19, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://109008428989602"] = {name = "Pangolin", prices = {["default"] = 2.1, ["Ride"] = 39.37, ["Neon"] = 3.46, ["Neon|Ride"] = 62.7, ["Mega"] = 50.92, ["Mega|Fly"] = 100.22, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 225.81}},
    ["rbxassetid://16722909218"] = {name = "Floral Eggy", prices = {["default"] = 2.1, ["Ride"] = 26.24, ["Fly|Ride"] = 106.61, ["Neon"] = 7.65, ["Mega"] = 127.94, ["Mega|Ride"] = 125.79}},
    ["rbxassetid://76735046136809"] = {name = "Frostbite Cub", prices = {["default"] = 32.93, ["Ride"] = 62.97, ["Fly|Ride"] = 105, ["Neon"] = 152.77, ["Neon|Ride"] = 211.98, ["Neon|Fly|Ride"] = 360.3, ["Mega"] = 577.5, ["Mega|Ride"] = 521.07, ["Mega|Fly|Ride"] = 536.82}},
    ["rbxassetid://15684947715"] = {name = "Quokka", prices = {["default"] = 12.36, ["Ride"] = 71.44, ["Fly|Ride"] = 68.08, ["Neon"] = 59.07, ["Neon|Ride"] = 104.89, ["Neon|Fly|Ride"] = 213.21, ["Mega"] = 447.71, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 488.2}},
    ["rbxassetid://5721843001"] = {name = "Deinonychus", prices = {["default"] = 2.1, ["Fly"] = 32.81, ["Ride"] = 14.12, ["Fly|Ride"] = 31.49, ["Neon"] = 19.66, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 19.79, ["Neon|Fly|Ride"] = 55.13, ["Mega"] = 142.86, ["Mega|Ride"] = 212.15, ["Mega|Fly|Ride"] = 185.07}},
    ["rbxassetid://16999461770"] = {name = "Inmate Capuchin Monkey", prices = {["default"] = 7.45, ["Ride"] = 45.2, ["Neon"] = 282.39, ["Neon|Fly|Ride"] = 367.5, ["Mega"] = 283.56, ["Mega|Ride"] = 369.9, ["Mega|Fly|Ride"] = 466.33}},
    ["rbxassetid://119664699815373"] = {name = "Frozen Penguin", prices = {["default"] = 2.1, ["Fly"] = 196.88, ["Ride"] = 19.69, ["Fly|Ride"] = 362.25, ["Neon"] = 7.69, ["Neon|Ride"] = 83.87, ["Neon|Fly|Ride"] = 142.86, ["Mega"] = 65.63, ["Mega|Ride"] = 78.89, ["Mega|Fly|Ride"] = 141.75}},
    ["rbxassetid://5067924307"] = {name = "Business Monkey", prices = {["default"] = 18.35, ["Fly"] = 65.63, ["Ride"] = 25.49, ["Fly|Ride"] = 52.45, ["Neon"] = 163.23, ["Neon|Ride"] = 426.39, ["Neon|Fly|Ride"] = 210, ["Mega"] = 958.3, ["Mega|Ride"] = 932.65, ["Mega|Fly|Ride"] = 569.22}},
    ["rbxassetid://126192643157832"] = {name = "Manta Ray", prices = {["default"] = 32.75, ["Fly"] = 874.13, ["Ride"] = 66.94, ["Neon"] = 118.01, ["Mega"] = 402.94, ["Mega|Ride"] = 425.33, ["Mega|Fly|Ride"] = 767.67}},
    ["rbxassetid://4440866911"] = {name = "Silly Duck", prices = {["default"] = 38.06, ["Fly"] = 118.13, ["Ride"] = 57.75, ["Fly|Ride"] = 129.94, ["Neon"] = 297.88, ["Neon|Fly"] = 356.04, ["Neon|Ride"] = 269.09, ["Neon|Fly|Ride"] = 396.38, ["Mega|Ride"] = 1299.38, ["Mega|Fly|Ride"] = 879.38}},
    ["rbxassetid://110544962124445"] = {name = "Cake Friend", prices = {["default"] = 49.97, ["Fly"] = 142.83, ["Ride"] = 78.66, ["Fly|Ride"] = 176.03, ["Neon"] = 170.14, ["Neon|Ride"] = 181.25, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 515.57, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 598.49}},
    ["rbxassetid://16127157068"] = {name = "Rice Cake Rabbit", prices = {["default"] = 14.74, ["Ride"] = 77.8, ["Neon"] = 99.75, ["Neon|Ride"] = 141.96, ["Neon|Fly|Ride"] = 485.63, ["Mega"] = 1050, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 622.53}},
    ["rbxassetid://7734900613"] = {name = "Halloween Evil Dachshund", prices = {["default"] = 6.38, ["Fly"] = 60.79, ["Ride"] = 23.33, ["Fly|Ride"] = 43.26, ["Neon"] = 42.34, ["Neon|Fly"] = 420, ["Neon|Ride"] = 49.88, ["Neon|Fly|Ride"] = 122.85, ["Mega"] = 425.33, ["Mega|Ride"] = 339.92, ["Mega|Fly|Ride"] = 387.63}},
    ["rbxassetid://9664282145"] = {name = "Robot", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 13, ["Fly|Ride"] = 31.98, ["Neon"] = 3.88, ["Neon|Ride"] = 41.97, ["Neon|Fly|Ride"] = 85.32, ["Mega"] = 30.94, ["Mega|Fly"] = 142.86, ["Mega|Ride"] = 83.01, ["Mega|Fly|Ride"] = 142.86}},
    ["rbxassetid://3261465791"] = {name = "Pink Egg", prices = {["default"] = 951.57}},
    ["rbxassetid://126725051633301"] = {name = "Headless Horse", prices = {["default"] = 21.82, ["Ride"] = 59.07, ["Fly|Ride"] = 100.22, ["Neon"] = 124.76, ["Neon|Ride"] = 140.44, ["Neon|Fly|Ride"] = 136.5, ["Mega"] = 498.98, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 426.39}},
    ["rbxassetid://88554799028713"] = {name = "Sneak Weasel", prices = {["default"] = 2.1, ["Ride"] = 55.76, ["Neon"] = 2.1, ["Neon|Ride"] = 59.7, ["Neon|Fly|Ride"] = 292.59, ["Mega"] = 24.64, ["Mega|Ride"] = 55.11, ["Mega|Fly|Ride"] = 109.8}},
    ["rbxassetid://14639008203"] = {name = "English Sheepdog", prices = {["default"] = 18.24, ["Ride"] = 62.4, ["Fly|Ride"] = 118.02, ["Neon"] = 105, ["Neon|Fly"] = 170.63, ["Neon|Ride"] = 140.72, ["Neon|Fly|Ride"] = 454.1, ["Mega"] = 711.38, ["Mega|Ride"] = 539.43, ["Mega|Fly|Ride"] = 724.65}},
    ["rbxassetid://133131190079833"] = {name = "Oakee", prices = {["default"] = 2.1, ["Ride"] = 45.94, ["Neon"] = 2.63, ["Mega"] = 23.47}},
    ["rbxassetid://79856043024325"] = {name = "Chestnut Glyptodon", prices = {["default"] = 2.1, ["Neon"] = 4.39, ["Mega"] = 27.57, ["Mega|Ride"] = 105.47, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://12720028898"] = {name = "Hare", prices = {["default"] = 91.8, ["Ride"] = 126, ["Fly|Ride"] = 189.76, ["Neon"] = 525, ["Neon|Ride"] = 420, ["Neon|Fly|Ride"] = 635.08, ["Mega|Ride"] = 2317.38, ["Mega|Fly|Ride"] = 1968.74}},
    ["rbxassetid://16897788024"] = {name = "Capuchin Monkey", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 15.54, ["Fly|Ride"] = 156.23, ["Neon"] = 7.86, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 85.3, ["Mega"] = 60.3, ["Mega|Ride"] = 87.94, ["Mega|Fly|Ride"] = 213.21}},
    ["rbxassetid://121639546210522"] = {name = "Amber Butterfly", prices = {["default"] = 2.1, ["Fly"] = 21.2, ["Fly|Ride"] = 86.63, ["Neon"] = 3.94, ["Neon|Fly"] = 31.49, ["Neon|Ride"] = 28.35, ["Neon|Fly|Ride"] = 106.61, ["Mega"] = 29.54, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 142.86}},
    ["rbxassetid://79005166120532"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 31.4, ["Neon"] = 2.1, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 33.33, ["Mega"] = 22.15, ["Mega|Ride"] = 74.67, ["Mega|Fly|Ride"] = 191.88}},
    ["rbxassetid://138741319376538"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Ride"] = 19.2, ["Neon"] = 6.99, ["Neon|Ride"] = 20.97, ["Neon|Fly|Ride"] = 84.91, ["Mega"] = 26.25, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 380.63}},
    ["rbxassetid://133558151150234"] = {name = "Black Widow", prices = {["default"] = 19.66, ["Ride"] = 28.35, ["Fly|Ride"] = 525, ["Neon"] = 258.23, ["Neon|Ride"] = 406.88, ["Neon|Fly|Ride"] = 695.63, ["Mega"] = 1398.97, ["Mega|Ride"] = 992.4, ["Mega|Fly|Ride"] = 1443.75}},
    ["rbxassetid://122945704087152"] = {name = "Chilling Spider", prices = {["default"] = 3.02, ["Ride"] = 36.11, ["Neon"] = 18.35, ["Neon|Ride"] = 109.6, ["Neon|Fly|Ride"] = 213.21, ["Mega"] = 196.88, ["Mega|Ride"] = 261.19, ["Mega|Fly|Ride"] = 314.47}},
    ["rbxassetid://1373237029"] = {name = "Big Head Potion", prices = {["default"] = 1.74}},
    ["rbxassetid://2657668946"] = {name = "Cure All Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://1373237971"] = {name = "Grow Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4315743582"] = {name = "Honey Badger", prices = {["default"] = 334.69, ["Ride"] = 360.94, ["Fly|Ride"] = 699.49, ["Neon"] = 1312.5, ["Neon|Ride"] = 2131.9, ["Neon|Fly|Ride"] = 1329.02, ["Mega|Fly|Ride"] = 3148.69}},
    ["rbxassetid://1373208271"] = {name = "Hyperspeed Potion", prices = {["default"] = 1.74}},
    ["rbxassetid://4047157976"] = {name = "Fly Potion", prices = {["default"] = 56.43}},
    ["rbxassetid://3342628435"] = {name = "Ride Potion", prices = {["default"] = 32.8}},
    ["rbxassetid://1509389697"] = {name = "Adopt Me Boy Scooter", prices = {["default"] = 17.51}},
    ["rbxassetid://1509384540"] = {name = "Adopt Me Girl Scooter", prices = {["default"] = 19.69}},
    ["rbxassetid://1256627798"] = {name = "Adopt Me Snowboard 1", prices = {["default"] = 44.63}},
    ["rbxassetid://1256627585"] = {name = "Adopt Me Snowboard 2", prices = {["default"] = 131.25}},
    ["rbxassetid://2782643682"] = {name = "Axel", prices = {["default"] = 9.54}},
    ["rbxassetid://3009779146"] = {name = "Banana Car", prices = {["default"] = 5.51}},
    ["rbxassetid://1306904296"] = {name = "Bathtub", prices = {["default"] = 216.57}},
    ["rbxassetid://1307341557"] = {name = "Bethink Skateboard", prices = {["default"] = 17.49}},
    ["rbxassetid://908269395"] = {name = "Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://1509319125"] = {name = "Black Scooter", prices = {["default"] = 52.5}},
    ["rbxassetid://1306898658"] = {name = "Black Skateboard", prices = {["default"] = 6.35}},
    ["rbxassetid://1256625297"] = {name = "Black Snowboard", prices = {["default"] = 7.65}},
    ["rbxassetid://1266478264"] = {name = "Blue Neon Snowboard", prices = {["default"] = 234.94}},
    ["rbxassetid://4800244517"] = {name = "Blue Rider", prices = {["default"] = 2.1}},
    ["rbxassetid://1509318734"] = {name = "Blue Scooter", prices = {["default"] = 4.91}},
    ["rbxassetid://1306898360"] = {name = "Blue Skateboard", prices = {["default"] = 8.97}},
    ["rbxassetid://1256625905"] = {name = "Blue Snowboard", prices = {["default"] = 8.5}},
    ["rbxassetid://7165481985"] = {name = "Bubble Car", prices = {["default"] = 5.03}},
    ["rbxassetid://12115176522"] = {name = "Toxic Barrel", prices = {["default"] = 12.99}},
    ["rbxassetid://2657667116"] = {name = "Bunny Carriage", prices = {["default"] = 542.97}},
    ["rbxassetid://6475610034"] = {name = "Butterfly Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264167"] = {name = "Camper Van", prices = {["default"] = 2.1}},
    ["rbxassetid://2758237053"] = {name = "Car", prices = {["default"] = 2.1}},
    ["rbxassetid://14465252948"] = {name = "Super Jetpack", prices = {["default"] = 711.09}},
    ["rbxassetid://4754697599"] = {name = "Choo Choo Train", prices = {["default"] = 14.16}},
    ["rbxassetid://2408035766"] = {name = "Cloud", prices = {["default"] = 1160.17}},
    ["rbxassetid://5057099424"] = {name = "Clown Car", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099515"] = {name = "Clown Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2860616529"] = {name = "Convertible", prices = {["default"] = 104.98}},
    ["rbxassetid://4470750671"] = {name = "Cookie Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8203695278"] = {name = "Snowmobile", prices = {["default"] = 8.08}},
    ["rbxassetid://8243269978"] = {name = "Zamboni", prices = {["default"] = 2.1}},
    ["rbxassetid://1509385561"] = {name = "Cupcake Scooter", prices = {["default"] = 11.71}},
    ["rbxassetid://4822522305"] = {name = "Daisy Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8517689681"] = {name = "Landsailer", prices = {["default"] = 2.1}},
    ["rbxassetid://8566306089"] = {name = "Trireme", prices = {["default"] = 2.1}},
    ["rbxassetid://6504033614"] = {name = "Dino Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://1512774745"] = {name = "Doge Scooter", prices = {["default"] = 13.06}},
    ["rbxassetid://1307341942"] = {name = "Doge Skateboard", prices = {["default"] = 40.52}},
    ["rbxassetid://3486906742"] = {name = "Dogmobile", prices = {["default"] = 48.12}},
    ["rbxassetid://2880427418"] = {name = "Donut Cycle", prices = {["default"] = 14.44}},
    ["rbxassetid://3486907843"] = {name = "Donut Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2782643731"] = {name = "Douglas", prices = {["default"] = 9.18}},
    ["rbxassetid://1509391407"] = {name = "Duck Scooter", prices = {["default"] = 14.31}},
    ["rbxassetid://9291032374"] = {name = "Egg Delivery Machine", prices = {["default"] = 3.78}},
    ["rbxassetid://1509377123"] = {name = "Emoji Scooter", prices = {["default"] = 16.64}},
    ["rbxassetid://9973767611"] = {name = "Harvest Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://9973768669"] = {name = "Tractor", prices = {["default"] = 2.1}},
    ["rbxassetid://1307341332"] = {name = "Fidget Skateboard", prices = {["default"] = 61.69}},
    ["rbxassetid://1306904101"] = {name = "Fissy Skateboard", prices = {["default"] = 20.93}},
    ["rbxassetid://4823285384"] = {name = "Flower Wagon", prices = {["default"] = 4.97}},
    ["rbxassetid://7475653998"] = {name = "Fossil Paw Helicopter", prices = {["default"] = 2.1}},
    ["rbxassetid://9406027381"] = {name = "Starter Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://6475609765"] = {name = "Futuristic Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291832"] = {name = "Ghost Vehicle", prices = {["default"] = 1890}},
    ["rbxassetid://10905638416"] = {name = "Ancient Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760422"] = {name = "Bat Face Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://10919870588"] = {name = "Dapper Friend Carrier", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760559"] = {name = "Dirt Bike Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10967588257"] = {name = "Hot Tub Muscle Car", prices = {["default"] = 36.74}},
    ["rbxassetid://10905207734"] = {name = "Soapy Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9037078630"] = {name = "Horse And Carriage", prices = {["default"] = 299.62}},
    ["rbxassetid://10913434990"] = {name = "Unstable Triangle Car", prices = {["default"] = 3.91}},
    ["rbxassetid://8979306571"] = {name = "Wizard Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1512770654"] = {name = "Glass Scooter", prices = {["default"] = 7.87}},
    ["rbxassetid://1306903971"] = {name = "Glass Skateboard", prices = {["default"] = 6.56}},
    ["rbxassetid://1256627375"] = {name = "Glass Snowboard", prices = {["default"] = 138.48}},
    ["rbxassetid://1064481531"] = {name = "GoKart", prices = {["default"] = 194.25}},
    ["rbxassetid://1509326491"] = {name = "Gold Scooter", prices = {["default"] = 10.02}},
    ["rbxassetid://1306902802"] = {name = "Gold Skateboard", prices = {["default"] = 11.82}},
    ["rbxassetid://1265129435"] = {name = "Gold Snowboard", prices = {["default"] = 709.93}},
    ["rbxassetid://12519249137"] = {name = "Bumper Car", prices = {["default"] = 2.1}},
    ["rbxassetid://12519249424"] = {name = "Circus Ball Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265134428"] = {name = "Green Neon Snowboard", prices = {["default"] = 2131.9}},
    ["rbxassetid://7839195952"] = {name = "Halloween Black Ponycycle", prices = {["default"] = 13.11}},
    ["rbxassetid://11119263404"] = {name = "Headless Horseman's Biplane", prices = {["default"] = 4.65}},
    ["rbxassetid://10920073281"] = {name = "Throwing Knife Target", prices = {["default"] = 2.1}},
    ["rbxassetid://10920073157"] = {name = "Shadow Rider", prices = {["default"] = 7.87}},
    ["rbxassetid://11125166616"] = {name = "Unicorn Zombie Ponycycle", prices = {["default"] = 3.94}},
    ["rbxassetid://2848331544"] = {name = "Heart Hoverboard", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670919"] = {name = "Horse Cycle", prices = {["default"] = 118.13}},
    ["rbxassetid://3163531592"] = {name = "Traveling House", prices = {["default"] = 15.74}},
    ["rbxassetid://4382798606"] = {name = "Hoverboard", prices = {["default"] = 7.85}},
    ["rbxassetid://6475613264"] = {name = "Hovercar", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807001"] = {name = "Human Bubble", prices = {["default"] = 1.74}},
    ["rbxassetid://4588192578"] = {name = "Ice Cream Truck", prices = {["default"] = 23.92}},
    ["rbxassetid://4470749585"] = {name = "Ice Queen Sleigh", prices = {["default"] = 2.1}},
    ["rbxassetid://1509333762"] = {name = "Ice Scooter", prices = {["default"] = 8.49}},
    ["rbxassetid://1265129203"] = {name = "Ice Snowboard", prices = {["default"] = 656.25}},
    ["rbxassetid://6504033516"] = {name = "Imagination Box", prices = {["default"] = 2.1}},
    ["rbxassetid://10619155042"] = {name = "Street Racer", prices = {["default"] = 10.22}},
    ["rbxassetid://2749267159"] = {name = "Limo", prices = {["default"] = 2.1}},
    ["rbxassetid://8665606953"] = {name = "Dragon Train", prices = {["default"] = 133.54}},
    ["rbxassetid://11758583286"] = {name = "Crescent Moon Car", prices = {["default"] = 106.55}},
    ["rbxassetid://6276452323"] = {name = "Lunar Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://7165482478"] = {name = "Magical Girl Car", prices = {["default"] = 7.97}},
    ["rbxassetid://7368045552"] = {name = "Magical Princess Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1306902978"] = {name = "Melon Skateboard", prices = {["default"] = 11.38}},
    ["rbxassetid://3009779540"] = {name = "Monocycle", prices = {["default"] = 23.16}},
    ["rbxassetid://1512742703"] = {name = "Mono-Moped", prices = {["default"] = 52.5}},
    ["rbxassetid://2758236960"] = {name = "Moped", prices = {["default"] = 14.44}},
    ["rbxassetid://2758237011"] = {name = "Motorcycle", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264226"] = {name = "Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://1509342852"] = {name = "Neon Black Scooter", prices = {["default"] = 22150.08}},
    ["rbxassetid://1306911569"] = {name = "Neon Black Skateboard", prices = {["default"] = 85.2}},
    ["rbxassetid://1509338320"] = {name = "Neon Blue Scooter", prices = {["default"] = 63.53}},
    ["rbxassetid://1306907175"] = {name = "Neon Blue Skateboard", prices = {["default"] = 26.25}},
    ["rbxassetid://1509342200"] = {name = "Neon Green Scooter", prices = {["default"] = 26.25}},
    ["rbxassetid://1306907671"] = {name = "Neon Green Skateboard", prices = {["default"] = 19.69}},
    ["rbxassetid://1509338451"] = {name = "Neon Orange Scooter", prices = {["default"] = 18.36}},
    ["rbxassetid://1306907450"] = {name = "Neon Orange Skateboard", prices = {["default"] = 24.55}},
    ["rbxassetid://1509339156"] = {name = "Neon Pink Scooter", prices = {["default"] = 64.32}},
    ["rbxassetid://1306911771"] = {name = "Neon Pink Skateboard", prices = {["default"] = 91.8}},
    ["rbxassetid://1509341495"] = {name = "Neon Red Scooter", prices = {["default"] = 22.39}},
    ["rbxassetid://1306907886"] = {name = "Neon Red Skateboard", prices = {["default"] = 52.5}},
    ["rbxassetid://1256625563"] = {name = "Orange Neon Snowboard", prices = {["default"] = 64.32}},
    ["rbxassetid://1509340494"] = {name = "Neon White Scooter", prices = {["default"] = 23.5}},
    ["rbxassetid://1309919907"] = {name = "Neon White Skateboard", prices = {["default"] = 26.25}},
    ["rbxassetid://2860616613"] = {name = "Offroader", prices = {["default"] = 2.1}},
    ["rbxassetid://1265130049"] = {name = "Pink Neon Snowboard", prices = {["default"] = 216.57}},
    ["rbxassetid://1509329807"] = {name = "Pink Scooter", prices = {["default"] = 4.87}},
    ["rbxassetid://1306898507"] = {name = "Pink Skateboard", prices = {["default"] = 6.93}},
    ["rbxassetid://4361545125"] = {name = "Pizza Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://7368040075"] = {name = "Plant Powered Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9837424665"] = {name = "Rainbow Trail Magic Carpet", prices = {["default"] = 3.94}},
    ["rbxassetid://2854601262"] = {name = "Prince Carriage", prices = {["default"] = 3.94}},
    ["rbxassetid://2854601314"] = {name = "Princess Carriage", prices = {["default"] = 20.03}},
    ["rbxassetid://4115248893"] = {name = "Pumpkin Carriage", prices = {["default"] = 26.19}},
    ["rbxassetid://7475654312"] = {name = "Racing Monoplane", prices = {["default"] = 2.1}},
    ["rbxassetid://10967874847"] = {name = "Galleon", prices = {["default"] = 2.1}},
    ["rbxassetid://10967808228"] = {name = "Old Sail Boat", prices = {["default"] = 2.42}},
    ["rbxassetid://8481992442"] = {name = "RGB Monster Truck", prices = {["default"] = 2.63}},
    ["rbxassetid://8481992324"] = {name = "RGB UFO", prices = {["default"] = 10.5}},
    ["rbxassetid://5882026006"] = {name = "Ribcage Carriage", prices = {["default"] = 10.5}},
    ["rbxassetid://1265128894"] = {name = "Roblox Snowboard", prices = {["default"] = 706.13}},
    ["rbxassetid://4797807111"] = {name = "Rocket Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://7368052482"] = {name = "Rocket Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://1257419042"] = {name = "Rocket Sled", prices = {["default"] = 1395.09}},
    ["rbxassetid://4564588042"] = {name = "Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601162"] = {name = "Royal Carriage", prices = {["default"] = 9.18}},
    ["rbxassetid://13741294258"] = {name = "Giant Cheetah Mount", prices = {["default"] = 534.81}},
    ["rbxassetid://4470749525"] = {name = "Santa's Sleigh", prices = {["default"] = 27.29}},
    ["rbxassetid://4470749209"] = {name = "Sled", prices = {["default"] = 2.1}},
    ["rbxassetid://9342853829"] = {name = "Snow Plow", prices = {["default"] = 2.1}},
    ["rbxassetid://9343367876"] = {name = "Tundra Exploration Machine", prices = {["default"] = 2.1}},
    ["rbxassetid://1265142495"] = {name = "Snow Snowboard", prices = {["default"] = 236.25}},
    ["rbxassetid://7165482648"] = {name = "Speedboat", prices = {["default"] = 2.1}},
    ["rbxassetid://12719600101"] = {name = "Daisymobile", prices = {["default"] = 19.56}},
    ["rbxassetid://12996592162"] = {name = "Lavender Teapot Carriage", prices = {["default"] = 19.25}},
    ["rbxassetid://12917527253"] = {name = "Rabbit Helicopter", prices = {["default"] = 31.14}},
    ["rbxassetid://12996592079"] = {name = "Rose Petal Carriage", prices = {["default"] = 57.47}},
    ["rbxassetid://12996592010"] = {name = "Royal Crown Carriage", prices = {["default"] = 20.69}},
    ["rbxassetid://6504033423"] = {name = "Squirrel Car", prices = {["default"] = 2.63}},
    ["rbxassetid://6798176757"] = {name = "Standard Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://6797010981"] = {name = "Standard Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10224002323"] = {name = "Emperor's Chariot", prices = {["default"] = 10.55}},
    ["rbxassetid://10202931873"] = {name = "Orchid Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://10202932215"] = {name = "Hovercraft", prices = {["default"] = 2.1}},
    ["rbxassetid://10224209770"] = {name = "Planetary Core Car", prices = {["default"] = 2.1}},
    ["rbxassetid://10203332627"] = {name = "Medieval Wagon", prices = {["default"] = 2.1}},
    ["rbxassetid://13607580379"] = {name = "Beach Buggy", prices = {["default"] = 4.87}},
    ["rbxassetid://13683681091"] = {name = "Beachgoer", prices = {["default"] = 2.1}},
    ["rbxassetid://3579315827"] = {name = "Surfboard", prices = {["default"] = 2.1}},
    ["rbxassetid://3186425945"] = {name = "SUV", prices = {["default"] = 2.1}},
    ["rbxassetid://1614139188"] = {name = "Multi-Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8727492188"] = {name = "Black Cab", prices = {["default"] = 2.1}},
    ["rbxassetid://8727477150"] = {name = "Yellow Taxi Cab", prices = {["default"] = 2.1}},
    ["rbxassetid://2783002443"] = {name = "Tiffany", prices = {["default"] = 16.4}},
    ["rbxassetid://3206264796"] = {name = "Tiny Convertible", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671636"] = {name = "Unicorn Cycle", prices = {["default"] = 852.87}},
    ["rbxassetid://3142180107"] = {name = "Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231299"] = {name = "Bicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506670"] = {name = "Family Car", prices = {["default"] = 2.1}},
    ["rbxassetid://8925104785"] = {name = "Gyrocopter", prices = {["default"] = 23.67}},
    ["rbxassetid://8859231666"] = {name = "Classic Helicopter", prices = {["default"] = 2.1}},
    ["rbxassetid://8860682054"] = {name = "Classic Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231811"] = {name = "Motorbike", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506795"] = {name = "Off-Road Car", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506884"] = {name = "Open Top Speeder", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231943"] = {name = "Classic Airplane", prices = {["default"] = 2.1}},
    ["rbxassetid://9108507006"] = {name = "Sports Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8859232022"] = {name = "Tandem Bicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265135075"] = {name = "White Neon Snowboard", prices = {["default"] = 1048.69}},
    ["rbxassetid://1509328859"] = {name = "White Scooter", prices = {["default"] = 3.93}},
    ["rbxassetid://1306898856"] = {name = "White Skateboard", prices = {["default"] = 7.23}},
    ["rbxassetid://1256624956"] = {name = "White Snowboard", prices = {["default"] = 13.54}},
    ["rbxassetid://7165482807"] = {name = "Wing Trunk Car", prices = {["default"] = 9.3}},
    ["rbxassetid://8080952782"] = {name = "Festive Deliveries Present Truck", prices = {["default"] = 73.95}},
    ["rbxassetid://8190703270"] = {name = "Festive Deliveries Sleigh", prices = {["default"] = 11.1}},
    ["rbxassetid://7975097837"] = {name = "Festive Ice Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://8190703329"] = {name = "Toy Rescue Helicopter", prices = {["default"] = 7.85}},
    ["rbxassetid://11697121962"] = {name = "Candy Snowmobile", prices = {["default"] = 13}},
    ["rbxassetid://11574949668"] = {name = "Giant Snowball", prices = {["default"] = 46.09}},
    ["rbxassetid://11764928443"] = {name = "Gingerbread Sleigh", prices = {["default"] = 91.88}},
    ["rbxassetid://11706055135"] = {name = "Husky Sled", prices = {["default"] = 32.53}},
    ["rbxassetid://11466900358"] = {name = "Icebreaker Ship", prices = {["default"] = 2.1}},
    ["rbxassetid://11768005537"] = {name = "Ice Plane", prices = {["default"] = 10.47}},
    ["rbxassetid://11706157454"] = {name = "Snowblower Toboggan", prices = {["default"] = 5.91}},
    ["rbxassetid://11582939967"] = {name = "Strawberry Shortcake Skates", prices = {["default"] = 3.77}},
    ["rbxassetid://11582928541"] = {name = "Strawberry Shortcake Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807321"] = {name = "Witch's Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1509321524"] = {name = "Wood Scooter", prices = {["default"] = 5.33}},
    ["rbxassetid://1306899055"] = {name = "Wood Skateboard", prices = {["default"] = 5.25}},
    ["rbxassetid://4361544852"] = {name = "Airplane Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4797806115"] = {name = "Angelic Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671618"] = {name = "Anna Rattle", prices = {["default"] = 3.31}},
    ["rbxassetid://4712355837"] = {name = "Astro Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4115251996"] = {name = "Axe Rattle", prices = {["default"] = 6.51}},
    ["rbxassetid://2657667102"] = {name = "Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779116"] = {name = "Balloons", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779170"] = {name = "Banana Plush", prices = {["default"] = 3.93}},
    ["rbxassetid://3009779233"] = {name = "Banana Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248143"] = {name = "Banjo", prices = {["default"] = 2.63}},
    ["rbxassetid://4470749845"] = {name = "Bauble Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468615"] = {name = "Briefcase Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907018"] = {name = "Bubblegum Machine Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046064"] = {name = "Bunny Plush", prices = {["default"] = 3.94}},
    ["rbxassetid://4470749083"] = {name = "Candle", prices = {["default"] = 2.1}},
    ["rbxassetid://6710107927"] = {name = "Candy Cannon", prices = {["default"] = 4987.5}},
    ["rbxassetid://3082046250"] = {name = "Carrot Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035756"] = {name = "Cat Plush", prices = {["default"] = 18.79}},
    ["rbxassetid://3009779289"] = {name = "Caticorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3082047003"] = {name = "Chick Plush", prices = {["default"] = 3.93}},
    ["rbxassetid://3082046215"] = {name = "Chocolate Bunny Balloon", prices = {["default"] = 7.88}},
    ["rbxassetid://1257271764"] = {name = "Christmas Cat Rattle", prices = {["default"] = 2.33}},
    ["rbxassetid://1257273388"] = {name = "Christmas Doge Rattle", prices = {["default"] = 31.49}},
    ["rbxassetid://4470749153"] = {name = "Cookie Dough Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://10979219546"] = {name = "Cotton Candy Stand", prices = {["default"] = 6.56}},
    ["rbxassetid://4115248463"] = {name = "Creepy Balloon", prices = {["default"] = 3.14}},
    ["rbxassetid://2408035767"] = {name = "Croc Plush", prices = {["default"] = 3.12}},
    ["rbxassetid://4115248599"] = {name = "Crossbow Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468734"] = {name = "Cymbal Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://4822522594"] = {name = "Dandelion Propeller", prices = {["default"] = 2.45}},
    ["rbxassetid://4797806584"] = {name = "Didgeridoo", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779323"] = {name = "Donut Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3454109877"] = {name = "Donut Throw Toy", prices = {["default"] = 52.21}},
    ["rbxassetid://3486907555"] = {name = "Dragon Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779349"] = {name = "Duck Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046102"] = {name = "Easter Bunny Plush", prices = {["default"] = 7.87}},
    ["rbxassetid://1555803323"] = {name = "Egg Rattle", prices = {["default"] = 3.93}},
    ["rbxassetid://2408051109"] = {name = "Elephant Plush", prices = {["default"] = 4.41}},
    ["rbxassetid://4470750254"] = {name = "Elf Plush", prices = {["default"] = 3.82}},
    ["rbxassetid://2657668953"] = {name = "Elf Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://5882028408"] = {name = "Eyeball Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035763"] = {name = "Fancy Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052395"] = {name = "Fancy Umbrella", prices = {["default"] = 3.44}},
    ["rbxassetid://3009779377"] = {name = "Flower Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291815"] = {name = "Flying Broomstick", prices = {["default"] = 4507.05}},
    ["rbxassetid://3454109803"] = {name = "Football Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://7368042855"] = {name = "Galaxy Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749638"] = {name = "Gift Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://1310513344"] = {name = "Glider", prices = {["default"] = 32.38}},
    ["rbxassetid://6936627177"] = {name = "Golden Maned Unicorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3142180004"] = {name = "Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907282"] = {name = "Griffin Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://1419098937"] = {name = "Heart Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://1419099271"] = {name = "Heart Plushie", prices = {["default"] = 8.47}},
    ["rbxassetid://2848331436"] = {name = "Heart Rattle", prices = {["default"] = 42.71}},
    ["rbxassetid://2657670910"] = {name = "Horse Plush", prices = {["default"] = 3.39}},
    ["rbxassetid://3818347838"] = {name = "Hotdog Stand", prices = {["default"] = 4.47}},
    ["rbxassetid://1555807694"] = {name = "Hugging Egg", prices = {["default"] = 91.87}},
    ["rbxassetid://4470749277"] = {name = "Ice Club Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779419"] = {name = "Ice Cream Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4361546643"] = {name = "Ice Cream Rattle", prices = {["default"] = 1.74}},
    ["rbxassetid://4470749342"] = {name = "Ice Pick Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052390"] = {name = "Inflatable Sword", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051119"] = {name = "Jackhammer", prices = {["default"] = 2.1}},
    ["rbxassetid://3486908136"] = {name = "Kangaroo Pogo", prices = {["default"] = 2.63}},
    ["rbxassetid://4822522509"] = {name = "Lavender Bundle", prices = {["default"] = 2.1}},
    ["rbxassetid://3523677453"] = {name = "Lemonade Stand", prices = {["default"] = 3.87}},
    ["rbxassetid://6475613071"] = {name = "Lime Slice Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051107"] = {name = "Llama Plush", prices = {["default"] = 6.57}},
    ["rbxassetid://4661940658"] = {name = "Magic House Door", prices = {["default"] = 19.67}},
    ["rbxassetid://3009779472"] = {name = "Marsh Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779496"] = {name = "Marsh Plush", prices = {["default"] = 2.41}},
    ["rbxassetid://5057099190"] = {name = "Monkey Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099046"] = {name = "Monkey Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670913"] = {name = "Noob Balloon", prices = {["default"] = 2.84}},
    ["rbxassetid://3009779607"] = {name = "Octopus Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749788"] = {name = "Ornament Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670921"] = {name = "Phoenix Plush", prices = {["default"] = 5.25}},
    ["rbxassetid://7368034465"] = {name = "Pink Cat Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544972"] = {name = "Plunger Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051114"] = {name = "Puppy Plush", prices = {["default"] = 4.76}},
    ["rbxassetid://3082046011"] = {name = "Rabbit Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055079"] = {name = "Rainbow Wand", prices = {["default"] = 3.93}},
    ["rbxassetid://4470749750"] = {name = "Reindeer Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779583"] = {name = "Rocket Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749474"] = {name = "Santa Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750189"] = {name = "Santa Rattle", prices = {["default"] = 3.84}},
    ["rbxassetid://5061468835"] = {name = "Scroll Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://6475612857"] = {name = "Shuttle Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749413"] = {name = "Sleigh Bells Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://6059308940"] = {name = "Snowball Launcher", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671626"] = {name = "Snowman Plush", prices = {["default"] = 3.68}},
    ["rbxassetid://4470749691"] = {name = "Snowman Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750120"] = {name = "Sock Chew Toy", prices = {["default"] = 3.92}},
    ["rbxassetid://2408052387"] = {name = "Squid Plush", prices = {["default"] = 2.37}},
    ["rbxassetid://5061468930"] = {name = "Staff Ingredient", prices = {["default"] = 24.5}},
    ["rbxassetid://6768659222"] = {name = "Standard Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055085"] = {name = "Starpower Wand", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779638"] = {name = "Telescope Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4710374217"] = {name = "Tennis Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4464390422"] = {name = "Turkey Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://3977264097"] = {name = "Unicorn Leash", prices = {["default"] = 7.87}},
    ["rbxassetid://3570154347"] = {name = "Unicorn Plush", prices = {["default"] = 91.7}},
    ["rbxassetid://2408055086"] = {name = "Wooden Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4155284126"] = {name = "Zombie Buffalo Plush", prices = {["default"] = 15.74}},
    ["rbxassetid://4880426741"] = {name = "Adventurer's Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426585"] = {name = "Adventurer's Sword", prices = {["default"] = 2.63}},
    ["rbxassetid://5726048254"] = {name = "Amber Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973461"] = {name = "Angel Wings", prices = {["default"] = 918.75}},
    ["rbxassetid://6380734633"] = {name = "Antenna", prices = {["default"] = 2.1}},
    ["rbxassetid://4849972567"] = {name = "Aviators", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973554"] = {name = "Bat Wings", prices = {["default"] = 11.74}},
    ["rbxassetid://6380843886"] = {name = "Bee Hive", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734557"] = {name = "Bee Wings", prices = {["default"] = 3.91}},
    ["rbxassetid://4849973352"] = {name = "Beret", prices = {["default"] = 2.1}},
    ["rbxassetid://5881347869"] = {name = "Bewitched Hat", prices = {["default"] = 7.88}},
    ["rbxassetid://5415514537"] = {name = "Black 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415514707"] = {name = "Black Boots", prices = {["default"] = 17.04}},
    ["rbxassetid://5415514845"] = {name = "Black Cozy Hood", prices = {["default"] = 2.57}},
    ["rbxassetid://5415515017"] = {name = "Black Designer Backpack", prices = {["default"] = 4.5}},
    ["rbxassetid://4849975075"] = {name = "Black Fedora", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515284"] = {name = "Black Hightops", prices = {["default"] = 5.13}},
    ["rbxassetid://5415515507"] = {name = "Black Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426690"] = {name = "Black Scarf", prices = {["default"] = 9.24}},
    ["rbxassetid://5415515653"] = {name = "Black Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5444594385"] = {name = "Blue Butterfly Wings", prices = {["default"] = 31.5}},
    ["rbxassetid://4849980085"] = {name = "Blue Cat Ear Headphones", prices = {["default"] = 12.77}},
    ["rbxassetid://5415515800"] = {name = "Blue Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048365"] = {name = "Bone Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426624"] = {name = "Briefcase", prices = {["default"] = 2.1}},
    ["rbxassetid://6706595341"] = {name = "Bunny Ear Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975457"] = {name = "Buttoned Ushanka", prices = {["default"] = 5.7}},
    ["rbxassetid://4849978837"] = {name = "Buzz Off! Skateboard", prices = {["default"] = 2.37}},
    ["rbxassetid://5415516304"] = {name = "Cassette", prices = {["default"] = 15.61}},
    ["rbxassetid://4849975557"] = {name = "Chef Hat", prices = {["default"] = 15.26}},
    ["rbxassetid://6380734302"] = {name = "Cherry Earrings", prices = {["default"] = 6.41}},
    ["rbxassetid://6706591422"] = {name = "Chick Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://6706592723"] = {name = "Chick Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975633"] = {name = "Chicken Hat", prices = {["default"] = 7.88}},
    ["rbxassetid://4849972658"] = {name = "Clout Goggles", prices = {["default"] = 12.8}},
    ["rbxassetid://4849975702"] = {name = "Conductor Hat", prices = {["default"] = 4.87}},
    ["rbxassetid://4936545219"] = {name = "Cutlass", prices = {["default"] = 5.23}},
    ["rbxassetid://4849972740"] = {name = "Cyborg Shades", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037745"] = {name = "Daisy Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7601648534"] = {name = "Eco Blue Reusable Bottle Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542826699"] = {name = "Eco Blue Solar Panel Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810947"] = {name = "Eco Brown Branch Headphones", prices = {["default"] = 6.56}},
    ["rbxassetid://7542815049"] = {name = "Eco Brown Hiking Backpack", prices = {["default"] = 116.55}},
    ["rbxassetid://7542816175"] = {name = "Eco Green Leaf Afro", prices = {["default"] = 2.1}},
    ["rbxassetid://7542816369"] = {name = "Eco Green Leaf Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810810"] = {name = "Eco Orange Leaf Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542820583"] = {name = "Eco Orange Maple Cape", prices = {["default"] = 4.46}},
    ["rbxassetid://7542810709"] = {name = "Eco Orange Maple Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542817978"] = {name = "Eco Orange Maple Leaf Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://7542823324"] = {name = "Eco Orange Pumpkin Eyepatch", prices = {["default"] = 14.32}},
    ["rbxassetid://7542824283"] = {name = "Eco Orange Pumpkin Pie Wings", prices = {["default"] = 37.32}},
    ["rbxassetid://7542813412"] = {name = "Eco Red Cranberry Branch Wings", prices = {["default"] = 33.06}},
    ["rbxassetid://7542821672"] = {name = "Eco Red Mushroom Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://6706593596"] = {name = "Egg Barrette", prices = {["default"] = 2.1}},
    ["rbxassetid://6706594347"] = {name = "Egg Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4850383048"] = {name = "Elf Hat", prices = {["default"] = 73.5}},
    ["rbxassetid://4849976006"] = {name = "Explorer Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495463"] = {name = "Eyepatch", prices = {["default"] = 3.94}},
    ["rbxassetid://6060998776"] = {name = "Festive Tree Hat", prices = {["default"] = 3.13}},
    ["rbxassetid://4853278462"] = {name = "Firey Aura", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979365"] = {name = "First Aid Bag", prices = {["default"] = 2.77}},
    ["rbxassetid://4849976218"] = {name = "Flamenco Hat", prices = {["default"] = 3.62}},
    ["rbxassetid://6437127230"] = {name = "Flower Collar", prices = {["default"] = 3.68}},
    ["rbxassetid://6380734218"] = {name = "Flower Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://5415517076"] = {name = "Flowery Hair Bow", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048455"] = {name = "Forgotten Flower", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734014"] = {name = "Froggy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://6060998635"] = {name = "Fur Boots", prices = {["default"] = 11.81}},
    ["rbxassetid://5415517473"] = {name = "Gold Chain", prices = {["default"] = 86.49}},
    ["rbxassetid://5415517604"] = {name = "Gold Circle Glasses", prices = {["default"] = 2.63}},
    ["rbxassetid://5415517745"] = {name = "Gold Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979471"] = {name = "Golden Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730894"] = {name = "Goth Shoes", prices = {["default"] = 100.36}},
    ["rbxassetid://4849976420"] = {name = "Green Lotus", prices = {["default"] = 2.1}},
    ["rbxassetid://7368039312"] = {name = "Growing Flower Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4489907389"] = {name = "Halo", prices = {["default"] = 1109.07}},
    ["rbxassetid://5444594659"] = {name = "Handheld", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976512"] = {name = "Head Chef", prices = {["default"] = 181.13}},
    ["rbxassetid://5067924536"] = {name = "Head Tie", prices = {["default"] = 3.29}},
    ["rbxassetid://6404037642"] = {name = "Headband", prices = {["default"] = 4.69}},
    ["rbxassetid://4849979572"] = {name = "Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521592"] = {name = "Hoop Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991420"] = {name = "Ice Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991330"] = {name = "Ice Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991245"] = {name = "Ice Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973617"] = {name = "Jade Moth Wings", prices = {["default"] = 19.69}},
    ["rbxassetid://4849979214"] = {name = "Jeff's Nametag", prices = {["default"] = 34.21}},
    ["rbxassetid://5415517859"] = {name = "Jetpack", prices = {["default"] = 3.93}},
    ["rbxassetid://5067924626"] = {name = "Kitsune Mask", prices = {["default"] = 2.63}},
    ["rbxassetid://4849973992"] = {name = "Lavender Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730271"] = {name = "Leprechaun Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278902"] = {name = "Luggage", prices = {["default"] = 2.1}},
    ["rbxassetid://5067924890"] = {name = "Monkey King Crown", prices = {["default"] = 21.29}},
    ["rbxassetid://4849977086"] = {name = "Monocle", prices = {["default"] = 5.39}},
    ["rbxassetid://4849979887"] = {name = "Moon Tome", prices = {["default"] = 3.87}},
    ["rbxassetid://4849976759"] = {name = "Morion", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048545"] = {name = "Nautilus Shell Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976912"] = {name = "Ninja Headband", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037449"] = {name = "Orange Backpack", prices = {["default"] = 3.94}},
    ["rbxassetid://6380727237"] = {name = "Orange Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977244"] = {name = "Party Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://5415523249"] = {name = "Pearl Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727177"] = {name = "Picnic Basket", prices = {["default"] = 3.93}},
    ["rbxassetid://5415518324"] = {name = "Pink 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518474"] = {name = "Pink Boots", prices = {["default"] = 5.86}},
    ["rbxassetid://5444594884"] = {name = "Pink Butterfly Wings", prices = {["default"] = 2.63}},
    ["rbxassetid://4849979637"] = {name = "Pink Cat Ear Headphones", prices = {["default"] = 45.91}},
    ["rbxassetid://5415518613"] = {name = "Pink Designer Backpack", prices = {["default"] = 5.9}},
    ["rbxassetid://4849972826"] = {name = "Pink Heart Glasses", prices = {["default"] = 39.38}},
    ["rbxassetid://5457768184"] = {name = "Pink Hightops", prices = {["default"] = 3.92}},
    ["rbxassetid://5415518811"] = {name = "Pink Instant Camera", prices = {["default"] = 4.73}},
    ["rbxassetid://4849977427"] = {name = "Pink Lotus", prices = {["default"] = 2.1}},
    ["rbxassetid://5415520296"] = {name = "Pink Sneakers", prices = {["default"] = 2.19}},
    ["rbxassetid://4849977514"] = {name = "Pirate Hat", prices = {["default"] = 6.56}},
    ["rbxassetid://5444711861"] = {name = "Platinum Tiara", prices = {["default"] = 16.01}},
    ["rbxassetid://4849977607"] = {name = "Propeller Hat", prices = {["default"] = 94.49}},
    ["rbxassetid://4849972928"] = {name = "Purple Heart Glasses", prices = {["default"] = 6.57}},
    ["rbxassetid://6380727007"] = {name = "Purple Masquerade Mask", prices = {["default"] = 3.94}},
    ["rbxassetid://4849977695"] = {name = "Purple Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037362"] = {name = "Rain Boots", prices = {["default"] = 52.41}},
    ["rbxassetid://5415520831"] = {name = "Rain Hat", prices = {["default"] = 2.37}},
    ["rbxassetid://7498079214"] = {name = "RB Battles Trophy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977830"] = {name = "Red Beanie", prices = {["default"] = 2.1}},
    ["rbxassetid://6380847814"] = {name = "Red Masquerade Mask", prices = {["default"] = 4.08}},
    ["rbxassetid://5415520972"] = {name = "Red Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521183"] = {name = "Red Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973276"] = {name = "Reindeer Antlers", prices = {["default"] = 13.13}},
    ["rbxassetid://4933495361"] = {name = "Respectful Mustache", prices = {["default"] = 44.99}},
    ["rbxassetid://8151013513"] = {name = "RGB Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978102"] = {name = "Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495425"] = {name = "Ruff", prices = {["default"] = 12.91}},
    ["rbxassetid://4849978200"] = {name = "Sailor Cap", prices = {["default"] = 51.14}},
    ["rbxassetid://4850382817"] = {name = "Santa Hat", prices = {["default"] = 314.69}},
    ["rbxassetid://5881348094"] = {name = "Scythe", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278537"] = {name = "Shadow Aura", prices = {["default"] = 31.4}},
    ["rbxassetid://4849980009"] = {name = "Shadow Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973681"] = {name = "Shadow Wings", prices = {["default"] = 125.79}},
    ["rbxassetid://4849972466"] = {name = "Shark Fin", prices = {["default"] = 3.87}},
    ["rbxassetid://4849973100"] = {name = "Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521379"] = {name = "Silver Chain", prices = {["default"] = 2.1}},
    ["rbxassetid://4849974099"] = {name = "Skeleton Shell", prices = {["default"] = 2.63}},
    ["rbxassetid://4849974434"] = {name = "Spike Collar", prices = {["default"] = 11.53}},
    ["rbxassetid://6380723429"] = {name = "Strawberry Hat", prices = {["default"] = 83.74}},
    ["rbxassetid://4849975162"] = {name = "Sun Tome", prices = {["default"] = 9.97}},
    ["rbxassetid://4849976090"] = {name = "Sushi Skateboard", prices = {["default"] = 21.15}},
    ["rbxassetid://4849976985"] = {name = "Turtle Shell", prices = {["default"] = 2.63}},
    ["rbxassetid://4849978035"] = {name = "Watermelon Backpack", prices = {["default"] = 6.12}},
    ["rbxassetid://5415522308"] = {name = "White Designer Backpack", prices = {["default"] = 7.6}},
    ["rbxassetid://5415522533"] = {name = "White Purse", prices = {["default"] = 2.37}},
    ["rbxassetid://4849979019"] = {name = "Windup Key", prices = {["default"] = 11.73}},
    ["rbxassetid://4849977314"] = {name = "Witch Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978608"] = {name = "Wizard Hat", prices = {["default"] = 5.34}},
    ["rbxassetid://5415522859"] = {name = "Yellow Designer Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://5415522973"] = {name = "Yellow Instant Camera", prices = {["default"] = 5.23}},
    ["rbxassetid://5415523115"] = {name = "Yellow Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277758"] = {name = "Airplane Stroller", prices = {["default"] = 16.79}},
    ["rbxassetid://2657667120"] = {name = "Baby Basket Stroller", prices = {["default"] = 49.88}},
    ["rbxassetid://2761277454"] = {name = "Balloon Stroller", prices = {["default"] = 4.64}},
    ["rbxassetid://3009779202"] = {name = "Banana Stroller", prices = {["default"] = 3.93}},
    ["rbxassetid://3082046286"] = {name = "Bunny Stroller", prices = {["default"] = 38.04}},
    ["rbxassetid://3009779260"] = {name = "Cannon Stroller", prices = {["default"] = 3.78}},
    ["rbxassetid://3269748269"] = {name = "Car Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6475616233"] = {name = "Catapult Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248341"] = {name = "Cauldron Stroller", prices = {["default"] = 4.92}},
    ["rbxassetid://2408051111"] = {name = "Cradle Stroller", prices = {["default"] = 57.84}},
    ["rbxassetid://4361544460"] = {name = "Crate Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3486905775"] = {name = "Dog House Stroller", prices = {["default"] = 2.63}},
    ["rbxassetid://1408016951"] = {name = "Double Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1406692267"] = {name = "Droplet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277656"] = {name = "Duck Stroller", prices = {["default"] = 31.5}},
    ["rbxassetid://3082046174"] = {name = "Easter Egg Stroller", prices = {["default"] = 21.33}},
    ["rbxassetid://2761277703"] = {name = "Egg Stroller", prices = {["default"] = 2100}},
    ["rbxassetid://4822522123"] = {name = "Flower Stroller", prices = {["default"] = 10.67}},
    ["rbxassetid://3009779395"] = {name = "French Fries Stroller", prices = {["default"] = 7.87}},
    ["rbxassetid://3082046130"] = {name = "Half Egg Stroller", prices = {["default"] = 27.46}},
    ["rbxassetid://3486906113"] = {name = "Hatched Egg Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2848462165"] = {name = "Heart Stroller", prices = {["default"] = 288.75}},
    ["rbxassetid://6475613319"] = {name = "High Heel Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6967530077"] = {name = "Hover Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670917"] = {name = "Ice Cream Stroller", prices = {["default"] = 15.64}},
    ["rbxassetid://3486906383"] = {name = "Kangaroo Stroller", prices = {["default"] = 8.11}},
    ["rbxassetid://7368046225"] = {name = "Lunar Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936630605"] = {name = "Magic Carpet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936629525"] = {name = "Magic Moon Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6309085791"] = {name = "Palanquin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936631399"] = {name = "Pelican Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670918"] = {name = "Pizza Stroller", prices = {["default"] = 11.81}},
    ["rbxassetid://3009779443"] = {name = "Popsicle Stroller", prices = {["default"] = 6.56}},
    ["rbxassetid://6936628317"] = {name = "Princess Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://5882036757"] = {name = "Pumpkin Stroller", prices = {["default"] = 4.19}},
    ["rbxassetid://2408052388"] = {name = "Quad Stroller", prices = {["default"] = 279.85}},
    ["rbxassetid://2408035750"] = {name = "Race Car Stroller", prices = {["default"] = 72.19}},
    ["rbxassetid://6710108407"] = {name = "Rainbow Stroller", prices = {["default"] = 57.68}},
    ["rbxassetid://4470748252"] = {name = "Reindeer Stroller", prices = {["default"] = 6.08}},
    ["rbxassetid://8526099597"] = {name = "RGB Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2981204560"] = {name = "Rocket Ship Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://13986982302"] = {name = "Shopping Cart Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936628967"] = {name = "Teacup Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2982964426"] = {name = "Throne Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671637"] = {name = "Trike Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544584"] = {name = "Triple Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277803"] = {name = "Unicorn Stroller", prices = {["default"] = 66.89}},
    ["rbxassetid://2466291803"] = {name = "Vampire Stroller", prices = {["default"] = 106.32}},
    ["rbxassetid://3066606234"] = {name = "Wheelbarrow Stroller", prices = {["default"] = 2.63}},
    ["rbxassetid://113061955717247"] = {name = "Admin Abuse Box", prices = {["default"] = 2.1}},
    ["rbxassetid://5888839551"] = {name = "Bat Box", prices = {["default"] = 52.5}},
    ["rbxassetid://4510471983"] = {name = "Golden Gift", prices = {["default"] = 1704.94}},
    ["rbxassetid://5057100696"] = {name = "Monkey Box", prices = {["default"] = 168}},
    ["rbxassetid://6240246974"] = {name = "Ox Box", prices = {["default"] = 7.18}},
    ["rbxassetid://5067925110"] = {name = "Premium Monkey Box", prices = {["default"] = 1398.97}},
    ["rbxassetid://4621220017"] = {name = "Rat Box", prices = {["default"] = 556.49}},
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