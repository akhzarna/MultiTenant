import os
import json
import shutil

def main():
    configs_dir = "configs"
    assets_input_dir = "assets_input"
    
    # 1. Clean existing configs directory
    if os.path.exists(configs_dir):
        for filename in os.listdir(configs_dir):
            if filename.endswith(".json"):
                os.remove(os.path.join(configs_dir, filename))
    else:
        os.makedirs(configs_dir, exist_ok=True)
        
    os.makedirs(assets_input_dir, exist_ok=True)

    print("Generating 2 Quran and 20 multi-domain highly detailed professional app configurations...")

    # Data definitions for templates
    # 1. Quran
    quran_arabic_data = {
        "surahs": [
            {
                "number": 1,
                "name": "Al-Fatihah",
                "arabic_name": "الفاتحة",
                "english_name": "The Opening",
                "revelation_type": "Meccan",
                "verses": [
                    {"number": 1, "arabic": "بِسۡمِ ٱللَّهِ ٱلرَّحۡمَٰنِ ٱلرَّحِيمِ", "text": "In the name of Allah, the Entirely Merciful, the Especially Merciful."},
                    {"number": 2, "arabic": "ٱلۡحَمۡدُ لِلَّهِ رَبِّ ٱلۡعَٰلَمِينَ", "text": "[All] praise is [due] to Allah, Lord of the worlds -"},
                    {"number": 3, "arabic": "ٱلرَّحۡمَٰنِ ٱلرَّحِيمِ", "text": "The Entirely Merciful, the Especially Merciful,"},
                    {"number": 4, "arabic": "مَٰلِكِ يَوۡمِ ٱلدِّينِ", "text": "Sovereign of the Day of Recompense."},
                    {"number": 5, "arabic": "إِيَّاكَ نَعۡبُدُ وَإِيَّاكَ نَسۡتَعِينُ", "text": "It is You we worship and You we ask for help."},
                    {"number": 6, "arabic": "ٱهۡدِنَا ٱلصِّرَٰطَ ٱلۡمُسۡتَقِيمَ", "text": "Guide us to the straight path -"},
                    {"number": 7, "arabic": "صِرَٰطَ ٱلَّذِينَ أَنۡعَمۡتَ عَلَيۡهِمۡ غَيۡرِ ٱلۡمَغۡضُوبِ عَلَيۡهِمۡ وَلَا ٱلضَّآلِّينَ", "text": "The path of those upon whom You have bestowed favor, not of those who have earned [Your] anger or of those who are astray."}
                ]
            },
            {
                "number": 112,
                "name": "Al-Ikhlas",
                "arabic_name": "الإخلاص",
                "english_name": "The Sincerity",
                "revelation_type": "Meccan",
                "verses": [
                    {"number": 1, "arabic": "قُلۡ هُوَ ٱللَّهُ أَحَدٌ", "text": "Say, \"He is Allah, [who is] One,"},
                    {"number": 2, "arabic": "ٱللَّهُ ٱلصَّمَدُ", "text": "Allah, the Eternal Refuge."},
                    {"number": 3, "arabic": "لَمۡ يَلِدۡ وَلَمۡ يُولَدۡ", "text": "He neither begets nor is born,"},
                    {"number": 4, "arabic": "وَمِلۡ يَكُن لَّهُۥ كُفُوًا أَحَدُۢ", "text": "Nor is there to Him any equivalent.\""}
                ]
            },
            {
                "number": 113,
                "name": "Al-Falaq",
                "arabic_name": "الفلق",
                "english_name": "The Daybreak",
                "revelation_type": "Meccan",
                "verses": [
                    {"number": 1, "arabic": "قُلۡ أَعُوذُ بِرَبِّ ٱلۡفَلَقِ", "text": "Say, \"I seek refuge in the Lord of daybreak"},
                    {"number": 2, "arabic": "مِن شَرِّ مَا خَلَقَ", "text": "From the evil of that which He created"},
                    {"number": 3, "arabic": "وَمِن شَرِّ غَاسِقٍ إِذَا وَقَبَ", "text": "And from the evil of darkness when it settles"},
                    {"number": 4, "arabic": "وَمِن شَرِّ ٱلنَّفَّٰثَٰتِ فِي ٱلۡعُقَدِ", "text": "And from the evil of the blowers in knots"},
                    {"number": 5, "arabic": "وَمِن شَرِّ حَاسِدٍ إِذَا حَسَدَ", "text": "And from the evil of an envier when he envies.\""}
                ]
            },
            {
                "number": 114,
                "name": "An-Nas",
                "arabic_name": "الناس",
                "english_name": "Mankind",
                "revelation_type": "Meccan",
                "verses": [
                    {"number": 1, "arabic": "قُلۡ أَعُوذُ بِرَبِّ ٱلنَّاسِ", "text": "Say, \"I seek refuge in the Lord of mankind,"},
                    {"number": 2, "arabic": "مَلِكِ ٱلنَّاسِ", "text": "The Sovereign of mankind,"},
                    {"number": 3, "arabic": "إِلَٰهِ ٱلنَّاسِ", "text": "The God of mankind,"},
                    {"number": 4, "arabic": "مِن شَرِّ ٱلۡوَسۡوَاسِ ٱلۡخَنَّاسِ", "text": "From the evil of the retreating whisperer -"},
                    {"number": 5, "arabic": "ٱلَّذِي يُوَسۡوِسُ فِي صُدُورِ ٱلنَّاسِ", "text": "Who whispers [evil] into the breasts of mankind -"},
                    {"number": 6, "arabic": "مِنَ ٱلۡجِنَّةِ وَٱلنَّاسِ", "text": "From among the jinn and mankind.\""}
                ]
            }
        ]
    }
    
    quran_english_data = {
        "surahs": [
            {
                "number": 1,
                "name": "Al-Fatihah",
                "arabic_name": "الفاتحة",
                "english_name": "The Opening",
                "revelation_type": "Meccan",
                "verses": [
                    {"number": 1, "arabic": "بِسۡمِ ٱللَّهِ ٱلرَّحۡمَٰنِ ٱلرَّحِيمِ", "text": "In the name of Allah, the Most Gracious, the Most Merciful."},
                    {"number": 2, "arabic": "ٱلۡحَمۡدُ لِلَّهِ رَبِّ ٱلۡعَٰلَمِينَ", "text": "All praise is due to Allah, the Lord of all the worlds."},
                    {"number": 3, "arabic": "ٱلرَّحۡمَٰنِ ٱلرَّحِيمِ", "text": "The Most Gracious, the Most Merciful."},
                    {"number": 4, "arabic": "مَٰلِكِ يَوۡمِ ٱلدِّينِ", "text": "Master of the Day of Judgment."},
                    {"number": 5, "arabic": "إِيَّاكَ نَعۡبُدُ وَإِيَّاكَ نَسۡتَعِينُ", "text": "You alone we worship, and You alone we ask for help."},
                    {"number": 6, "arabic": "ٱهۡدِنَا ٱلصِّرَٰطَ ٱلۡمُسۡتَقِيمَ", "text": "Guide us to the straight path."},
                    {"number": 7, "arabic": "صِرَٰطَ ٱلَّذِينَ أَنۡعَمۡتَ عَلَيۡهِمۡ غَيۡرِ ٱلۡمَغۡضُوبِ عَلَيۡهِمۡ وَلَا ٱلضَّآلِّينَ", "text": "The path of those upon whom You have bestowed Your favor, not of those who have earned Your anger, nor of those who are astray."}
                ]
            },
            {
                "number": 112,
                "name": "Al-Ikhlas",
                "arabic_name": "الإخلاص",
                "english_name": "The Sincerity",
                "revelation_type": "Meccan",
                "verses": [
                    {"number": 1, "arabic": "قُلۡ هُوَ ٱللَّهُ أَحَدٌ", "text": "Say: He is Allah, the One and Only;"},
                    {"number": 2, "arabic": "ٱللَّهُ ٱلصَّمَدُ", "text": "Allah, the Eternal, Absolute;"},
                    {"number": 3, "arabic": "لَمۡ يَلِدۡ وَلَمۡ يُولَدۡ", "text": "He begetteth not, nor is He begotten;"},
                    {"number": 4, "arabic": "وَلَمۡ يَكُن لَّهُۥ كُفُوًا أَحَدُۢ", "text": "And there is none like unto Him.\""}
                ]
            },
            {
                "number": 113,
                "name": "Al-Falaq",
                "arabic_name": "الفلق",
                "english_name": "The Daybreak",
                "revelation_type": "Meccan",
                "verses": [
                    {"number": 1, "arabic": "قُلۡ أَعُوذُ بِرَبِّ ٱلۡفَلَقِ", "text": "Say: I seek refuge with the Lord of the Dawn"},
                    {"number": 2, "arabic": "مِن شَرِّ مَا خَلَقَ", "text": "From the mischief of created things;"},
                    {"number": 3, "arabic": "وَمِن شَرِّ غَاسِقٍ إِذَا وَقَبَ", "text": "From the mischief of Darkness as it overspreads;"},
                    {"number": 4, "arabic": "وَمِن شَرِّ ٱلنَّفَّٰثَٰتِ فِي ٱلۡعُقَدِ", "text": "From the mischief of those who blow on knots;"},
                    {"number": 5, "arabic": "وَمِن شَرِّ حَاسِدٍ إِذَا حَسَدَ", "text": "And from the mischief of the envious one as he practices envy.\""}
                ]
            },
            {
                "number": 114,
                "name": "An-Nas",
                "arabic_name": "الناس",
                "english_name": "Mankind",
                "revelation_type": "Meccan",
                "verses": [
                    {"number": 1, "arabic": "قُلۡ أَعُوذُ بِرَبِّ ٱلنَّاسِ", "text": "Say: I seek refuge with the Lord and Cherisher of Mankind,"},
                    {"number": 2, "arabic": "مَلِكِ ٱلنَّاسِ", "text": "The King of Mankind,"},
                    {"number": 3, "arabic": "إِلَٰهِ ٱلنَّاسِ", "text": "The God of Mankind,"},
                    {"number": 4, "arabic": "مِن شَرِّ ٱلۡوَسۡوَاسِ ٱلۡخَنَّاسِ", "text": "From the mischief of the Whisperer who withdraws,"},
                    {"number": 5, "arabic": "ٱلَّذِي يُوَسۡوِسُ فِي صُدُورِ ٱلنَّاسِ", "text": "Who whispers into the hearts of Mankind,"},
                    {"number": 6, "arabic": "مِنَ ٱلۡجِنَّةِ وَٱلنَّاسِ", "text": "Among Jinns and among Men.\""}
                ]
            }
        ]
    }

    # Helper function to write config + data assets
    def write_app(app_id, app_name, template, primary, secondary, db_data):
        db_path = os.path.join(assets_input_dir, f"{app_id}.json")
        with open(db_path, "w", encoding="utf-8") as f:
            json.dump(db_data, f, ensure_ascii=False, indent=2)

        logo_path = os.path.join(assets_input_dir, f"{app_id}_logo.png")
        with open(logo_path, "w", encoding="utf-8") as f:
            f.write(f"PNG Logo Mock for {app_name}")
            
        splash_path = os.path.join(assets_input_dir, f"{app_id}_splash.png")
        with open(splash_path, "w", encoding="utf-8") as f:
            f.write(f"PNG Splash Mock for {app_name}")

        config_data = {
            "app_id": app_id,
            "app_name": app_name,
            "template": template,
            "theme": {
                "primary_color": primary,
                "secondary_color": secondary
            },
            "admob_banner_id": f"ca-app-pub-3940256099942544/{1000000000 + hash(app_id) % 100000000}",
            "database_file": os.path.abspath(db_path),
            "launcher_icon": os.path.abspath(logo_path),
            "splash_screen": os.path.abspath(splash_path)
        }
        
        config_path = os.path.join(configs_dir, f"{app_id}.json")
        with open(config_path, "w", encoding="utf-8") as f:
            json.dump(config_data, f, indent=4)

    # 1. Quran Apps (2 Apps)
    write_app("quran_arabic", "Quran Arabic Edition", "quran", "#047857", "#fbbf24", quran_arabic_data)
    write_app("quran_english", "Quran English Translation", "quran", "#1e3a8a", "#38bdf8", quran_english_data)

    # 2. Todo Apps (3 Apps)
    todo_data_1 = {
        "tasks": [
            {"title": "Setup repository hosting", "category": "Work", "completed": True},
            {"title": "Configure SQLite schema layers", "category": "Work", "completed": False},
            {"title": "Draft project outline document", "category": "Documentation", "completed": True},
            {"title": "Refactor state logic hooks", "category": "Work", "completed": False},
            {"title": "Schedule team sprint sync", "category": "Meetings", "completed": False},
            {"title": "Grocery checklist: Milk & Apples", "category": "Personal", "completed": False},
            {"title": "Replace study room lightbulb", "category": "Personal", "completed": True},
            {"title": "Review assignment specifications", "category": "Study", "completed": False}
        ]
    }
    write_app("todo_quick", "Quick Tasks Manager", "todo", "#6366f1", "#10b981", todo_data_1)

    todo_data_2 = {
        "tasks": [
            {"title": "Read PDC Lecture 6 materials", "category": "Study", "completed": True},
            {"title": "Write parallel executor test script", "category": "Study", "completed": False},
            {"title": "Optimize thread synchronization lock", "category": "Study", "completed": False},
            {"title": "Submit assignment 3 package files", "category": "Study", "completed": True},
            {"title": "Draft mid-term review summaries", "category": "Study", "completed": False},
            {"title": "Setup IDE environment workspace", "category": "Technical", "completed": True},
            {"title": "Water the living room houseplants", "category": "Chores", "completed": False}
        ]
    }
    write_app("todo_master", "Master Study Planner", "todo", "#06b6d4", "#f43f5e", todo_data_2)

    todo_data_3 = {
        "tasks": [
            {"title": "Clean kitchen countertops", "category": "Chores", "completed": True},
            {"title": "Mop living room floorboards", "category": "Chores", "completed": True},
            {"title": "Prepare lunch meal prep boxes", "category": "Cooking", "completed": False},
            {"title": "Water balcony plants", "category": "Chores", "completed": False},
            {"title": "Pay outstanding electricity bill", "category": "Finance", "completed": False},
            {"title": "Schedule dental cleanup appointment", "category": "Health", "completed": False},
            {"title": "Take trash bins to curb line", "category": "Chores", "completed": True},
            {"title": "Plan weekend hiking schedule", "category": "Leisure", "completed": False}
        ]
    }
    write_app("todo_daily", "Daily Helper", "todo", "#0f766e", "#f59e0b", todo_data_3)

    # 3. E-Commerce Apps (3 Apps)
    ecommerce_data_1 = {
        "products": [
            {"title": "AeroGlide Wireless Mouse", "price": 59.99, "rating": 4.6, "description": "Ergonomic 16000 DPI gaming mouse with dual-connectivity wireless modes, ultra-lightweight frame, and silent switches.", "image": "https://images.unsplash.com/photo-1615663245857-ac93bb7c39e7?w=500&auto=format&fit=crop"},
            {"title": "Vortex Mechanical Keyboard", "price": 119.50, "rating": 4.8, "description": "RGB backlit keyboard equipped with hot-swappable linear yellow switches, sound-dampening foam, and double-shot PBT keycaps.", "image": "https://images.unsplash.com/photo-1587829741301-dc798b83add3?w=500&auto=format&fit=crop"},
            {"title": "Horizon UltraWide Monitor", "price": 349.99, "rating": 4.7, "description": "34-inch curved gaming display featuring 144Hz refresh rate, HDR10 capabilities, and premium integrated speakers.", "image": "https://images.unsplash.com/photo-1527443224154-c4a3942d3acf?w=500&auto=format&fit=crop"},
            {"title": "SonicWave ANC Headphones", "price": 189.00, "rating": 4.5, "description": "Active noise cancelling wireless headphones with 40-hour battery life, quick charge features, and high-res audio drivers.", "image": "https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=500&auto=format&fit=crop"},
            {"title": "NovaCharge Powerbank 20k", "price": 39.99, "rating": 4.4, "description": "Compact 20000mAh external battery packs with 22.5W Power Delivery, dual USB-C out ports, and integrated LED display status.", "image": "https://images.unsplash.com/photo-1609091839311-d536851527ef?w=500&auto=format&fit=crop"},
            {"title": "Prism RGB Gaming Mousepad", "price": 24.99, "rating": 4.3, "description": "Micro-textured fabric mousepad with 12 custom RGB lighting zones, non-slip rubber base, and waterproof coating surfaces.", "image": "https://images.unsplash.com/photo-1595225476474-87563907a212?w=500&auto=format&fit=crop"}
        ]
    }
    write_app("ecommerce_shopswift", "ShopSwift Electronics", "ecommerce", "#be185d", "#10b981", ecommerce_data_1)

    ecommerce_data_2 = {
        "products": [
            {"title": "Vanguard Leather Wallet", "price": 34.99, "rating": 4.5, "description": "Handcrafted genuine leather bi-fold wallet containing RFID blocking tech, 8 card slots, and an easy-access ID window.", "image": "https://images.unsplash.com/photo-1627124718414-037f7736e6c2?w=500&auto=format&fit=crop"},
            {"title": "SwiftRun Athletic Shoes", "price": 89.99, "rating": 4.7, "description": "Breathable running shoes built with shock-absorbing foam midsoles, slip-resistant rubber outsoles, and recycled mesh upper bodies.", "image": "https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=500&auto=format&fit=crop"},
            {"title": "Apex Canvas Travel Backpack", "price": 55.00, "rating": 4.4, "description": "Water-resistant canvas backpack with dedicated 15.6-inch laptop compartment, padded shoulder straps, and modular compression belts.", "image": "https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=500&auto=format&fit=crop"},
            {"title": "Solstice Polarized Sunglasses", "price": 29.99, "rating": 4.2, "description": "Lightweight UV400 protective sunglasses featuring scratch-resistant polarized lenses and durable polycarbonate frames.", "image": "https://images.unsplash.com/photo-1572635196237-14b3f281503f?w=500&auto=format&fit=crop"},
            {"title": "Titanium Quartz Men's Watch", "price": 145.00, "rating": 4.6, "description": "Classic watch forged from aerospace titanium alloy, containing sapphire glass displays, water resistance up to 50 meters, and luminous dials.", "image": "https://images.unsplash.com/photo-1524805444758-089113d48a6d?w=500&auto=format&fit=crop"}
        ]
    }
    write_app("ecommerce_shopperstop", "ShopperStop Fashion", "ecommerce", "#4338ca", "#a855f7", ecommerce_data_2)

    ecommerce_data_3 = {
        "products": [
            {"title": "AeroFry 4L Air Fryer", "price": 79.99, "rating": 4.8, "description": "Rapid air-circulating electric fryer with touchscreen digital control board, 8 preset cooking settings, and non-stick basket.", "image": "https://images.unsplash.com/photo-1621972750749-0fbb1abb7736?w=500&auto=format&fit=crop"},
            {"title": "BrewMaster Espresso Machine", "price": 159.00, "rating": 4.6, "description": "15-bar Italian pump espresso maker with integrated steam wand for milk frothing, double shot steel baskets, and removable water tank.", "image": "https://images.unsplash.com/photo-1517256064527-09c53b2d0bc6?w=500&auto=format&fit=crop"},
            {"title": "ThermoMix Pro Blender Set", "price": 49.99, "rating": 4.4, "description": "High-powered 1000W personal smoothie blender consisting of portable travel mugs, stainless steel blades, and pulse-control modes.", "image": "https://images.unsplash.com/photo-1578643463396-0997cb5328c1?w=500&auto=format&fit=crop"},
            {"title": "PureDew Ultrasonic Humidifier", "price": 35.50, "rating": 4.5, "description": "Cool mist humidifier featuring 2.5L capacity tank, extremely quiet operation, warm nightlight functions, and auto-shutoff security.", "image": "https://images.unsplash.com/photo-1530124566582-ab0510492f27?w=500&auto=format&fit=crop"},
            {"title": "SmartGlow Bedside Lamp", "price": 27.99, "rating": 4.3, "description": "Touch-sensitive table lamp compatible with Alexa/Google home, yielding 16 million colors, scheduler timelines, and dimming features.", "image": "https://images.unsplash.com/photo-1507473885765-e6ed057f782c?w=500&auto=format&fit=crop"}
        ]
    }
    write_app("ecommerce_gadgetgrid", "GadgetGrid Home", "ecommerce", "#d97706", "#22c55e", ecommerce_data_3)

    # 4. Weather Apps (2 Apps)
    weather_data_1 = {
        "locations": [
            {"city": "London", "temp": 14, "condition": "Intermittent Showers", "humidity": 82, "wind": 24, "image": "https://images.unsplash.com/photo-1513635269975-59663e0ca1ad?w=500&auto=format&fit=crop", "forecast": [{"day": "Thu", "temp": 15, "condition": "Cloudy"}, {"day": "Fri", "temp": 13, "condition": "Rainy"}, {"day": "Sat", "temp": 14, "condition": "Partly Cloudy"}, {"day": "Sun", "temp": 16, "condition": "Sunny"}]},
            {"city": "Paris", "temp": 17, "condition": "Mostly Overcast", "humidity": 72, "wind": 14, "image": "https://images.unsplash.com/photo-1502602898657-3e91760cbb34?w=500&auto=format&fit=crop", "forecast": [{"day": "Thu", "temp": 18, "condition": "Overcast"}, {"day": "Fri", "temp": 16, "condition": "Rainy"}, {"day": "Sat", "temp": 19, "condition": "Clear Skies"}, {"day": "Sun", "temp": 21, "condition": "Sunny"}]},
            {"city": "Berlin", "temp": 15, "condition": "Cloudy & Windy", "humidity": 68, "wind": 19, "image": "https://images.unsplash.com/photo-1599586120429-909f6b97022d?w=500&auto=format&fit=crop", "forecast": [{"day": "Thu", "temp": 17, "condition": "Cloudy"}, {"day": "Fri", "temp": 18, "condition": "Sunny"}, {"day": "Sat", "temp": 16, "condition": "Partly Cloudy"}, {"day": "Sun", "temp": 15, "condition": "Rainy"}]},
            {"city": "Rome", "temp": 22, "condition": "Sunny & Clear", "humidity": 50, "wind": 10, "image": "https://images.unsplash.com/photo-1552832230-c0197dd311b5?w=500&auto=format&fit=crop", "forecast": [{"day": "Thu", "temp": 23, "condition": "Sunny"}, {"day": "Fri", "temp": 24, "condition": "Sunny"}, {"day": "Sat", "temp": 22, "condition": "Clear Skies"}, {"day": "Sun", "temp": 20, "condition": "Partly Cloudy"}]},
            {"city": "Madrid", "temp": 24, "condition": "Hot & Sunny", "humidity": 42, "wind": 8, "image": "https://images.unsplash.com/photo-1539650116574-8efeb43e2750?w=500&auto=format&fit=crop", "forecast": [{"day": "Thu", "temp": 26, "condition": "Hot"}, {"day": "Fri", "temp": 28, "condition": "Sunny"}, {"day": "Sat", "temp": 25, "condition": "Partly Cloudy"}, {"day": "Sun", "temp": 22, "condition": "Cloudy"}]}
        ]
    }
    write_app("weather_now", "WeatherNow Europe", "weather", "#0284c7", "#e0f2fe", weather_data_1)

    weather_data_2 = {
        "locations": [
            {"city": "New York", "temp": 20, "condition": "Sunny", "humidity": 48, "wind": 9, "image": "https://images.unsplash.com/photo-1496442226666-8d4d0e62e6e9?w=500&auto=format&fit=crop", "forecast": [{"day": "Thu", "temp": 22, "condition": "Sunny"}, {"day": "Fri", "temp": 25, "condition": "Sunny"}, {"day": "Sat", "temp": 23, "condition": "Cloudy"}, {"day": "Sun", "temp": 19, "condition": "Rainy"}]},
            {"city": "Tokyo", "temp": 18, "condition": "Partly Cloudy", "humidity": 62, "wind": 12, "image": "https://images.unsplash.com/photo-1493976040374-85c8e12f0c0e?w=500&auto=format&fit=crop", "forecast": [{"day": "Thu", "temp": 20, "condition": "Cloudy"}, {"day": "Fri", "temp": 17, "condition": "Showers"}, {"day": "Sat", "temp": 19, "condition": "Sunny"}, {"day": "Sun", "temp": 21, "condition": "Clear Skies"}]},
            {"city": "Sydney", "temp": 23, "condition": "Sunny & Breezy", "humidity": 55, "wind": 20, "image": "https://images.unsplash.com/photo-1506973035872-a4ec16b8e8d9?w=500&auto=format&fit=crop", "forecast": [{"day": "Thu", "temp": 24, "condition": "Sunny"}, {"day": "Fri", "temp": 22, "condition": "Clear Skies"}, {"day": "Sat", "temp": 21, "condition": "Windy"}, {"day": "Sun", "temp": 23, "condition": "Sunny"}]},
            {"city": "Toronto", "temp": 12, "condition": "Chilly & Foggy", "humidity": 85, "wind": 15, "image": "https://images.unsplash.com/photo-1507992781348-31024bc7948e?w=500&auto=format&fit=crop", "forecast": [{"day": "Thu", "temp": 14, "condition": "Foggy"}, {"day": "Fri", "temp": 11, "condition": "Rainy"}, {"day": "Sat", "temp": 13, "condition": "Partly Cloudy"}, {"day": "Sun", "temp": 15, "condition": "Sunny"}]},
            {"city": "Cairo", "temp": 32, "condition": "Dry & Sunny", "humidity": 28, "wind": 14, "image": "https://images.unsplash.com/photo-1539650116574-8efeb43e2750?w=500&auto=format&fit=crop", "forecast": [{"day": "Thu", "temp": 33, "condition": "Sunny"}, {"day": "Fri", "temp": 34, "condition": "Sunny"}, {"day": "Sat", "temp": 32, "condition": "Sunny"}, {"day": "Sun", "temp": 31, "condition": "Sunny"}]}
        ]
    }
    write_app("weather_climate", "ClimateCheck Global", "weather", "#0d9488", "#ccfbf1", weather_data_2)

    # 5. Recipe Apps (2 Apps)
    recipe_data_1 = {
        "recipes": [
            {
                "name": "Classic Spaghetti Carbonara",
                "time": "20 mins",
                "servings": 3,
                "ingredients": ["12 oz Spaghetti pasta", "4 oz diced Guanciale or Pancetta", "4 large Egg yolks", "1 cup grated Pecorino Romano cheese", "Freshly cracked black pepper", "Kosher salt for water"],
                "instructions": ["Boil spaghetti in salted water until al dente.", "Crisp guanciale in a dry pan over medium heat until golden.", "Whisk egg yolks, Pecorino cheese, and pepper in a medium bowl.", "Drain pasta, reserving 1 cup water.", "Toss pasta with meat, remove from heat, and mix in egg sauce quickly with reserved water."],
                "image": "https://images.unsplash.com/photo-1612874742237-6526221588e3?w=500&auto=format&fit=crop"
            },
            {
                "name": "Chicken Tikka Masala",
                "time": "45 mins",
                "servings": 4,
                "ingredients": ["1.5 lbs chicken breasts, cubed", "1 cup plain Greek yogurt", "2 tbsp Garam Masala", "1 large onion, minced", "3 cloves garlic, crushed", "1 can tomato puree", "1 cup heavy whipping cream"],
                "instructions": ["Marinate chicken in yogurt, lemon juice, and spices for 2 hours.", "Bake or grill chicken until slightly charred.", "Saute onions, garlic, and ginger in oil, adding dry spices.", "Pour in tomato puree and simmer.", "Stir in chicken and cream, cooking for an additional 10 minutes."],
                "image": "https://images.unsplash.com/photo-1565557623262-b51c2513a641?w=500&auto=format&fit=crop"
            },
            {
                "name": "Avocado Toast Deluxe",
                "time": "8 mins",
                "servings": 2,
                "ingredients": ["2 slices thick sourdough bread", "1 ripe Hass avocado", "1 tsp lemon juice", "Red pepper flakes", "Cherry tomatoes, halved", "Everything Bagel seasoning"],
                "instructions": ["Toast sourdough slices until crispy and golden.", "Mash avocado with lemon juice, salt, and pepper in a bowl.", "Spread avocado mash evenly over toasts.", "Top with cherry tomatoes, red pepper flakes, and bagel seasoning."],
                "image": "https://images.unsplash.com/photo-1541532713592-79a0317b6b77?w=500&auto=format&fit=crop"
            },
            {
                "name": "Chocolate Lava Cakes",
                "time": "25 mins",
                "servings": 2,
                "ingredients": ["4 oz high-quality dark chocolate", "4 tbsp unsalted butter", "1 large egg + 1 yolk", "2 tbsp granulated sugar", "1 tbsp all-purpose flour", "Pinch of salt"],
                "instructions": ["Preheat oven to 400°F (200°C) and grease 2 ramekins.", "Melt dark chocolate and butter together, stir until smooth.", "Whisk egg, yolk, sugar, and salt until pale and thickened.", "Fold chocolate mixture and flour into eggs.", "Divide into ramekins and bake for 12 minutes until edges are firm but centers are soft."],
                "image": "https://images.unsplash.com/photo-1606313564200-e75d5e30476c?w=500&auto=format&fit=crop"
            }
        ]
    }
    write_app("recipe_tasty", "TastyBites Recipes", "recipe", "#b91c1c", "#fef2f2", recipe_data_1)

    recipe_data_2 = {
        "recipes": [
            {
                "name": "French Onion Soup",
                "time": "60 mins",
                "servings": 6,
                "ingredients": ["3 lbs yellow onions, sliced", "4 tbsp unsalted butter", "2 cloves garlic, minced", "6 cups beef stock", "1 cup shredded Gruyere cheese", "French baguette slices"],
                "instructions": ["Caramelize onions in butter in a Dutch oven for 45 minutes until deep brown.", "Add minced garlic and cook for 2 minutes.", "Pour in beef stock and simmer for 20 minutes.", "Ladle soup into oven-safe bowls, top with baguette slices, cover with cheese, and broil until bubbly."],
                "image": "https://images.unsplash.com/photo-1547592165-e1d17fed6005?w=500&auto=format&fit=crop"
            },
            {
                "name": "Pan-Seared Filet Mignon",
                "time": "20 mins",
                "servings": 2,
                "ingredients": ["2 filet mignon steaks", "2 tbsp butter", "2 cloves garlic, smashed", "2 sprigs fresh rosemary", "Coarse sea salt & black pepper", "1 tbsp olive oil"],
                "instructions": ["Bring steaks to room temperature and pat dry with paper towels.", "Season generously with coarse salt and cracked pepper.", "Heat olive oil in a cast-iron skillet until smoking, sear steaks for 2 minutes per side.", "Add butter, garlic, and rosemary to pan and baste steaks continuously for 3 minutes.", "Rest steaks for 5 minutes before slicing."],
                "image": "https://images.unsplash.com/photo-1544025162-d76694265947?w=500&auto=format&fit=crop"
            },
            {
                "name": "Creamy Matcha Latte",
                "time": "5 mins",
                "servings": 1,
                "ingredients": ["1 tsp ceremonial grade Matcha powder", "2 oz hot water (175°F)", "6 oz oat milk", "1 tsp honey or maple syrup"],
                "instructions": ["Sift matcha powder into a wide mug.", "Add hot water and whisk vigorously in a W-pattern until frothy.", "Heat and froth oat milk to warm temp.", "Pour frothed milk into the matcha, sweeten with honey."],
                "image": "https://images.unsplash.com/photo-1536256263959-770b48d82b0a?w=500&auto=format&fit=crop"
            }
        ]
    }
    write_app("recipe_chef", "ChefSpecial Fine Dining", "recipe", "#7c2d12", "#ffedd5", recipe_data_2)

    # 6. Expense Apps (2 Apps)
    expense_data_1 = {
        "budget": 600.0,
        "transactions": [
            {"title": "Starbucks Coffee", "amount": -6.20, "category": "Food", "date": "May 20"},
            {"title": "Subway Gourmet Lunch", "amount": -14.50, "category": "Food", "date": "May 19"},
            {"title": "Freelance Design Invoice", "amount": 250.00, "category": "Income", "date": "May 18"},
            {"title": "Netflix Premium Plan", "amount": -15.99, "category": "Entertainment", "date": "May 17"},
            {"title": "Uber Cab Ride", "amount": -22.40, "category": "Transport", "date": "May 15"},
            {"title": "Gas Utility Bill", "amount": -45.00, "category": "Bills", "date": "May 12"},
            {"title": "Weekly Grocery Trip", "amount": -89.50, "category": "Groceries", "date": "May 10"},
            {"title": "Mobile App Store Purchase", "amount": -4.99, "category": "Entertainment", "date": "May 08"},
            {"title": "Gym Membership Fee", "amount": -30.00, "category": "Health", "date": "May 05"}
        ]
    }
    write_app("expense_wealthwise", "WealthWise Expenses", "expense", "#047857", "#d1fae5", expense_data_1)

    expense_data_2 = {
        "budget": 1500.0,
        "transactions": [
            {"title": "Mobil Fuel Station", "amount": -45.00, "category": "Transport", "date": "May 20"},
            {"title": "Whole Foods Market", "amount": -112.30, "category": "Groceries", "date": "May 19"},
            {"title": "Monthly Internet Line", "amount": -60.00, "category": "Bills", "date": "May 18"},
            {"title": "Client Retainer Contract", "amount": 600.00, "category": "Income", "date": "May 17"},
            {"title": "Spaghetti Dinner Outing", "amount": -55.00, "category": "Dining", "date": "May 15"},
            {"title": "Apple Music Subscription", "amount": -9.99, "category": "Entertainment", "date": "May 14"},
            {"title": "Electric Bill Statement", "amount": -85.50, "category": "Bills", "date": "May 10"},
            {"title": "Cozy Café Coffee", "amount": -5.20, "category": "Dining", "date": "May 08"},
            {"title": "Charity Donation", "amount": -25.00, "category": "Donations", "date": "May 05"}
        ]
    }
    write_app("expense_budgetbuddy", "BudgetBuddy Tracker", "expense", "#4f46e5", "#e0e7ff", expense_data_2)

    # 7. Fitness Apps (3 Apps)
    fitness_data_1 = {
        "workouts": [
            {
                "name": "Morning Cardio Blast",
                "duration": "25 mins",
                "calories": 300,
                "exercises": [
                    {"name": "Jumping Jacks", "sets": 3, "reps": 40},
                    {"name": "High Knees Sprint", "sets": 3, "reps": 45},
                    {"name": "Burpees Intensity", "sets": 3, "reps": 15},
                    {"name": "Mountain Climbers", "sets": 3, "reps": 30}
                ],
                "image": "https://images.unsplash.com/photo-1476480862126-209bfaa8edc8?w=500&auto=format&fit=crop"
            },
            {
                "name": "Ab Sculpt Core Routine",
                "duration": "15 mins",
                "calories": 140,
                "exercises": [
                    {"name": "Forearm Plank Hold", "sets": 3, "reps": 60},
                    {"name": "Lying Leg Raises", "sets": 3, "reps": 20},
                    {"name": "Bicycle Crunches", "sets": 3, "reps": 30},
                    {"name": "Russian Twists", "sets": 3, "reps": 40}
                ],
                "image": "https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=500&auto=format&fit=crop"
            },
            {
                "name": "Fat Burning HIIT Session",
                "duration": "30 mins",
                "calories": 380,
                "exercises": [
                    {"name": "Jump Squats", "sets": 4, "reps": 20},
                    {"name": "Pushups", "sets": 4, "reps": 15},
                    {"name": "Lunges Alternate", "sets": 4, "reps": 20},
                    {"name": "Plank Jacks", "sets": 4, "reps": 30}
                ],
                "image": "https://images.unsplash.com/photo-1517838277536-f5f99be501cd?w=500&auto=format&fit=crop"
            }
        ]
    }
    write_app("fitness_fitpulse", "FitPulse Cardio Tracker", "fitness", "#4d7c0f", "#ecfccb", fitness_data_1)

    fitness_data_2 = {
        "workouts": [
            {
                "name": "Hypertrophy Upper Body",
                "duration": "45 mins",
                "calories": 280,
                "exercises": [
                    {"name": "Dumbbell Bench Press", "sets": 4, "reps": 10},
                    {"name": "Lat Pulldown Wide-Grip", "sets": 4, "reps": 12},
                    {"name": "Overhead Shoulder Press", "sets": 3, "reps": 10},
                    {"name": "Seated Cable Rows", "sets": 3, "reps": 12},
                    {"name": "Bicep Dumbbell Curls", "sets": 3, "reps": 15}
                ],
                "image": "https://images.unsplash.com/photo-1581009146145-b5ef050c2e1e?w=500&auto=format&fit=crop"
            },
            {
                "name": "Heavy Legs Power Day",
                "duration": "50 mins",
                "calories": 350,
                "exercises": [
                    {"name": "Barbell Squats", "sets": 5, "reps": 5},
                    {"name": "Romanian Deadlifts", "sets": 4, "reps": 8},
                    {"name": "Leg Press Machine", "sets": 3, "reps": 12},
                    {"name": "Standing Calf Raises", "sets": 4, "reps": 15}
                ],
                "image": "https://images.unsplash.com/photo-1574680096145-d05b474e2155?w=500&auto=format&fit=crop"
            }
        ]
    }
    write_app("fitness_powerlift", "PowerLift Strength Log", "fitness", "#1e293b", "#f1f5f9", fitness_data_2)

    fitness_data_3 = {
        "workouts": [
            {
                "name": "Yoga Flex Flow",
                "duration": "40 mins",
                "calories": 110,
                "exercises": [
                    {"name": "Downward Facing Dog", "sets": 1, "reps": 120},
                    {"name": "Warrior II Pose", "sets": 3, "reps": 30},
                    {"name": "Cobra Stretch Pose", "sets": 3, "reps": 45},
                    {"name": "Child's Rest Pose", "sets": 1, "reps": 240}
                ],
                "image": "https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?w=500&auto=format&fit=crop"
            },
            {
                "name": "Mobility & Stretch Flow",
                "duration": "20 mins",
                "calories": 60,
                "exercises": [
                    {"name": "Cat-Cow Stretch Series", "sets": 1, "reps": 180},
                    {"name": "Hip Flexor Kneeling Stretch", "sets": 3, "reps": 45},
                    {"name": "Hamstring Reach Seated", "sets": 3, "reps": 60}
                ],
                "image": "https://images.unsplash.com/photo-1506126613408-eca07ce68773?w=500&auto=format&fit=crop"
            }
        ]
    }
    write_app("fitness_activelife", "ActiveLife Wellness", "fitness", "#0ea5e9", "#e0f2fe", fitness_data_3)

    # 8. Quiz Apps (2 Apps)
    quiz_data_1 = {
        "questions": [
            {"question": "Which programming language is Flutter primarily written in?", "options": ["Java", "Swift", "Dart", "C++"], "answer": "Dart"},
            {"question": "Who created the Git version control system in 2005?", "options": ["Bill Gates", "Linus Torvalds", "Steve Jobs", "Guido van Rossum"], "answer": "Linus Torvalds"},
            {"question": "Which protocol works on default TCP port 80?", "options": ["HTTPS", "HTTP", "FTP", "SSH"], "answer": "HTTP"},
            {"question": "What does CSS stand for in web styling technologies?", "options": ["Cascading Style Sheets", "Creative Style System", "Computer Sheets Styling", "Complex Style Sheets"], "answer": "Cascading Style Sheets"},
            {"question": "Which database engine is built-in inside mobile devices?", "options": ["MySQL", "MongoDB", "SQLite", "PostgreSQL"], "answer": "SQLite"},
            {"question": "Which data format is commonly used for network APIs?", "options": ["XML", "CSV", "JSON", "YAML"], "answer": "JSON"},
            {"question": "What is the primary function of an IP address?", "options": ["Store local files", "Identify a device network path", "Compile application code", "Encrypt browser requests"], "answer": "Identify a device network path"}
        ]
    }
    write_app("quiz_triviago", "TriviaGo IT Edition", "quiz", "#6d28d9", "#f3e8ff", quiz_data_1)

    quiz_data_2 = {
        "questions": [
            {"question": "What is commonly known as the powerhouse of the cell?", "options": ["Nucleus", "Ribosome", "Mitochondria", "Lysosome"], "answer": "Mitochondria"},
            {"question": "What is the atomic number of the element Oxygen?", "options": ["6", "7", "8", "9"], "answer": "8"},
            {"question": "Which planet is closest to the Sun in our Solar System?", "options": ["Venus", "Mars", "Mercury", "Earth"], "answer": "Mercury"},
            {"question": "What is the chemical formula for table salt?", "options": ["NaCl", "H2O", "CO2", "HCl"], "answer": "NaCl"},
            {"question": "How many bones are in an adult human body?", "options": ["206", "186", "256", "306"], "answer": "206"},
            {"question": "Which gas makes up the majority of Earth's atmosphere?", "options": ["Oxygen", "Carbon Dioxide", "Nitrogen", "Argon"], "answer": "Nitrogen"},
            {"question": "What is the freezing point of water in Celsius?", "options": ["-10°C", "0°C", "32°C", "100°C"], "answer": "0°C"}
        ]
    }
    write_app("quiz_brainteaser", "BrainTeaser Science Quiz", "quiz", "#0369a1", "#e0f2fe", quiz_data_2)

    # 9. Notes Apps (2 Apps)
    notes_data_1 = {
        "notes": [
            {"title": "Project Planning Checklist", "content": "- Create GitHub repository staging branch.\n- Set up worker subprocess threads.\n- Test Flutter compiler outputs on Android simulator environment.", "category": "Work", "date": "May 20"},
            {"title": "Grocery Checklist", "content": "1. Lactose-free milk\n2. Whole grain oats\n3. Raw organic honey\n4. Fuji apples\n5. Fresh spinach baby leaves", "category": "Personal", "date": "May 20"},
            {"title": "Gym Workout Log", "content": "- Squats: 5x5 @ 225lbs\n- Bench Press: 4x8 @ 185lbs\n- Shoulder Press: 3x10 @ 95lbs", "category": "Health", "date": "May 19"},
            {"title": "Lecture 6 Notes: PDC", "content": "Shared memory architectures require robust synchronization locks (Mutex, Semaphores) to prevent race conditions during thread executions.", "category": "Study", "date": "May 18"},
            {"title": "Gift Ideas", "content": "- Mom: Leather purse or silk scarf.\n- Dad: Bluetooth speaker or gardening tool set.", "category": "Personal", "date": "May 15"}
        ]
    }
    write_app("notes_scribble", "Scribble Notes", "notes", "#78350f", "#fef3c7", notes_data_1)

    notes_data_2 = {
        "notes": [
            {"title": "App Project Architecture", "content": "A multi-tenant build generation tool compiling custom Flutter templates dynamically inside isolation wrappers.", "category": "Ideas", "date": "May 20"},
            {"title": "Read List Books 2026", "content": "- Designing Data-Intensive Applications\n- Clean Architecture\n- The Pragmatic Programmer", "category": "Reading", "date": "May 19"},
            {"title": "Weekend To-do Items", "content": "- Wash bedsheets.\n- Clean keyboard switches.\n- Cook vegetable soup batch.", "category": "Personal", "date": "May 18"},
            {"title": "Car Maintenance Schedule", "content": "Need to schedule oil change and tire rotation before the road trip on the 28th.", "category": "Errands", "date": "May 14"}
        ]
    }
    write_app("notes_noteify", "Noteify Diary", "notes", "#0f172a", "#f8fafc", notes_data_2)

    # 10. News Apps (2 Apps)
    news_data_1 = {
        "articles": [
            {
                "title": "PDC Scaffolding Sandbox Launches",
                "description": "Department releases modular isolation testing suite.",
                "content": "Parallel and Distributed Computing department launches the multi-tenant scaffolding sandbox today. The system enables automated concurrent compilation of standalone tenant configurations safely using sandbox queues.",
                "category": "Education",
                "author": "Prof. Alan Smith",
                "date": "May 20",
                "image": "https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=500&auto=format&fit=crop"
            },
            {
                "title": "Edge Computing Trends 2026",
                "description": "Decentralized architecture dominates cloud setups.",
                "content": "Modern edge computing framework integrations demonstrate a massive shift away from raw centralized cloud databases towards high-performance localized device networks, yielding sub-millisecond response times.",
                "category": "Technology",
                "author": "Alice Lee",
                "date": "May 18",
                "image": "https://images.unsplash.com/photo-1558494949-ef010cbdcc31?w=500&auto=format&fit=crop"
            },
            {
                "title": "Quantum Computing Breakthrough",
                "description": "Researchers achieve stable logical qubits.",
                "content": "A combined team of quantum physics laboratories reports successful fault-tolerant logical qubits operation, reducing error rates by a factor of 100 and paving the way for commercial scale quantum applications.",
                "category": "Science",
                "author": "Dr. Ray Miller",
                "date": "May 15",
                "image": "https://images.unsplash.com/photo-1635070041078-e363dbe005cb?w=500&auto=format&fit=crop"
            }
        ]
    }
    write_app("news_daily", "DailyChronicle University", "news", "#1e1b4b", "#e0e7ff", news_data_1)

    news_data_2 = {
        "articles": [
            {
                "title": "Google Releases Flutter 4.0",
                "description": "Major enhancements for WebAssembly canvas compilation.",
                "content": "Google officially unveils Flutter 4.0 today, showcasing highly optimized WebAssembly compilation metrics, native platform integration improvements, and responsive screen layout render pipelines.",
                "category": "Tech News",
                "author": "Brad Stone",
                "date": "May 20",
                "image": "https://images.unsplash.com/photo-1551288049-bebda4e38f71?w=500&auto=format&fit=crop"
            },
            {
                "title": "Web Performance Optimization Tips",
                "description": "Essential habits for modern frontend developers.",
                "content": "Developers should prioritize bundle tree shaking, image lazy loading, proper CSS variable usage, and minimizing blocking script files in headers to boost search engine ranks.",
                "category": "Development",
                "author": "Chris Evans",
                "date": "May 19",
                "image": "https://images.unsplash.com/photo-1460925895917-afdab827c52f?w=500&auto=format&fit=crop"
            },
            {
                "title": "Cybersecurity Best Practices",
                "description": "Mitigating ransomware threat vulnerabilities.",
                "content": "Security advisors recommend enforcing strict multi-factor authentication, air-gapped backups, automated dependency security scanning, and principal of least privilege protocols.",
                "category": "Security",
                "author": "Sophia Thorne",
                "date": "May 16",
                "image": "https://images.unsplash.com/photo-1563986768609-322da13575f3?w=500&auto=format&fit=crop"
            }
        ]
    }
    write_app("news_tech", "TechPulse Daily", "news", "#0f172a", "#38bdf8", news_data_2)

    print("Successfully generated 22 clean configurations for 10 distinct domains.")

if __name__ == "__main__":
    main()
