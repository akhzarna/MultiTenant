import 'package:flutter/material.dart';
import 'dart:convert';
import '../config/app_config.dart';

class QuranHomeScreen extends StatefulWidget {
  const QuranHomeScreen({Key? key}) : super(key: key);

  @override
  State<QuranHomeScreen> createState() => _QuranHomeScreenState();
}

class _QuranHomeScreenState extends State<QuranHomeScreen> {
  bool _isLoading = true;
  dynamic _data;
  String _searchQuery = "";

  // Global State for Todo App
  List<dynamic> _todoTasks = [];

  // Global State for E-Commerce App
  List<dynamic> _cart = [];

  // Global State for Expense Tracker
  double _budget = 0.0;
  List<dynamic> _transactions = [];

  // Global State for Quiz App
  int _currentQuestionIndex = 0;
  int _quizScore = 0;
  bool _quizFinished = false;
  String? _quizSelectedOption;
  bool? _quizIsCorrect;

  // Global State for Notes App
  List<dynamic> _notes = [];

  // Settings state (Quran reader size)
  double _fontSize = 18.0;

  @override
  void initState() {
    super.initState();
    _loadAssetData();
  }

  Future<void> _loadAssetData() async {
    try {
      final String jsonString = await DefaultAssetBundle.of(context).loadString('assets/quran.json');
      final decoded = json.decode(jsonString);
      setState(() {
        _data = decoded;
        
        // Initialize template states
        if (AppConfig.template == "todo") {
          _todoTasks = decoded['tasks'] ?? [];
        } else if (AppConfig.template == "expense") {
          _budget = (decoded['budget'] ?? 1000.0).toDouble();
          _transactions = decoded['transactions'] ?? [];
        } else if (AppConfig.template == "notes") {
          _notes = decoded['notes'] ?? [];
        }
        
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      debugPrint("Error loading JSON data: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).primaryColor;
    final secondaryColor = Theme.of(context).colorScheme.secondary;

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppConfig.appName,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            Text(
              "Domain: ${AppConfig.template.toUpperCase()} | App ID: ${AppConfig.appId}",
              style: const TextStyle(fontSize: 10, color: Colors.white70),
            ),
          ],
        ),
        actions: _buildAppBarActions(),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                _buildAdMobBanner(),
                Expanded(
                  child: _buildTemplateBody(),
                ),
              ],
            ),
      floatingActionButton: _buildFloatingActionButton(),
    );
  }

  // --- App Bar Actions ---
  List<Widget> _buildAppBarActions() {
    if (AppConfig.template == "quran") {
      return [
        IconButton(
          icon: const Icon(Icons.settings),
          onPressed: _showQuranSettings,
        )
      ];
    } else if (AppConfig.template == "ecommerce") {
      return [
        Stack(
          alignment: Alignment.center,
          children: [
            IconButton(
              icon: const Icon(Icons.shopping_cart),
              onPressed: _showShoppingCart,
            ),
            if (_cart.isNotEmpty)
              Positioned(
                right: 4,
                top: 4,
                child: CircleAvatar(
                  radius: 8,
                  backgroundColor: Theme.of(context).colorScheme.secondary,
                  child: Text(
                    _cart.length.toString(),
                    style: const TextStyle(fontSize: 9, color: Colors.black, fontWeight: FontWeight.bold),
                  ),
                ),
              )
          ],
        )
      ];
    }
    return [
      IconButton(
        icon: const Icon(Icons.info_outline),
        onPressed: _showAboutDialog,
      )
    ];
  }

  // --- Floating Action Button ---
  Widget? _buildFloatingActionButton() {
    if (_isLoading) return null;

    if (AppConfig.template == "todo") {
      return FloatingActionButton(
        onPressed: _addNewTodoTask,
        child: const Icon(Icons.add),
      );
    } else if (AppConfig.template == "expense") {
      return FloatingActionButton(
        onPressed: _addNewTransaction,
        child: const Icon(Icons.add_card),
      );
    } else if (AppConfig.template == "notes") {
      return FloatingActionButton(
        onPressed: _addNewNote,
        child: const Icon(Icons.note_add),
      );
    }
    return null;
  }

  // --- AdMob Banner Simulation ---
  Widget _buildAdMobBanner() {
    return Container(
      width: double.infinity,
      color: Colors.grey.shade900,
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.amber,
                  borderRadius: BorderRadius.circular(3),
                ),
                child: const Text(
                  "Ad",
                  style: TextStyle(fontSize: 8, color: Colors.black, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(width: 8),
              const Text("ADAGDS Native Banner Integration", style: TextStyle(fontSize: 10, color: Colors.white70)),
            ],
          ),
          const Text("ca-app-pub-3940256099942544", style: TextStyle(fontSize: 8, color: Colors.white38)),
        ],
      ),
    );
  }

  // --- Dynamic Template UI Router ---
  Widget _buildTemplateBody() {
    if (_data == null) {
      return const Center(child: Text("No configuration data loaded."));
    }

    switch (AppConfig.template) {
      case "quran":
        return _buildQuranBody();
      case "todo":
        return _buildTodoBody();
      case "ecommerce":
        return _buildEcommerceBody();
      case "weather":
        return _buildWeatherBody();
      case "recipe":
        return _buildRecipeBody();
      case "expense":
        return _buildExpenseBody();
      case "fitness":
        return _buildFitnessBody();
      case "quiz":
        return _buildQuizBody();
      case "notes":
        return _buildNotesBody();
      case "news":
        return _buildNewsBody();
      case "plain":
        return PlainJsonViewer(data: _data);
      default:
        return Center(
          child: Text(
            "Unsupported Template: ${AppConfig.template}",
            style: const TextStyle(fontSize: 16, color: Colors.redAccent),
          ),
        );
    }
  }

  // ==========================================
  // 1. QURAN TEMPLATE UI
  // ==========================================
  Widget _buildQuranBody() {
    final surahs = _data['surahs'] ?? [];
    final filtered = surahs.where((s) {
      final name = s['name'].toString().toLowerCase();
      final engName = s['english_name'].toString().toLowerCase();
      return name.contains(_searchQuery.toLowerCase()) || engName.contains(_searchQuery.toLowerCase());
    }).toList();

    return Column(
      children: [
        _buildSearchBar("Search Surah..."),
        Expanded(
          child: ListView.builder(
            itemCount: filtered.length,
            itemBuilder: (context, index) {
              final surah = filtered[index];
              return ListTile(
                leading: CircleAvatar(
                  backgroundColor: Theme.of(context).primaryColor.withOpacity(0.2),
                  child: Text(
                    surah['number'].toString(),
                    style: TextStyle(color: Theme.of(context).primaryColor, fontWeight: FontWeight.bold),
                  ),
                ),
                title: Text(surah['name'] ?? "", style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text("${surah['english_name']} (${surah['revelation_type']})"),
                trailing: Text(
                  surah['arabic_name'] ?? "",
                  style: const TextStyle(fontSize: 18, fontFamily: 'Courier', fontWeight: FontWeight.bold),
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => QuranDetailPage(surah: surah, fontSize: _fontSize),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  void _showQuranSettings() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Reader Settings", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Font Size"),
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.remove_circle_outline),
                            onPressed: () {
                              setModalState(() {
                                if (_fontSize > 12) _fontSize -= 2;
                              });
                              setState(() {});
                            },
                          ),
                          Text(_fontSize.toInt().toString(), style: const TextStyle(fontSize: 16)),
                          IconButton(
                            icon: const Icon(Icons.add_circle_outline),
                            onPressed: () {
                              setModalState(() {
                                if (_fontSize < 36) _fontSize += 2;
                              });
                              setState(() {});
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  // ==========================================
  // 2. TODO TEMPLATE UI
  // ==========================================
  Widget _buildTodoBody() {
    final filtered = _todoTasks.where((t) {
      final title = t['title'].toString().toLowerCase();
      final category = t['category'].toString().toLowerCase();
      return title.contains(_searchQuery.toLowerCase()) || category.contains(_searchQuery.toLowerCase());
    }).toList();

    return Column(
      children: [
        _buildSearchBar("Search Tasks..."),
        Expanded(
          child: filtered.isEmpty
              ? const Center(child: Text("No tasks found. Click '+' to add one!"))
              : ListView.builder(
                  itemCount: filtered.length,
                  itemBuilder: (context, index) {
                    final task = filtered[index];
                    final bool completed = task['completed'] ?? false;
                    return Card(
                      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      child: ListTile(
                        leading: Checkbox(
                          value: completed,
                          onChanged: (val) {
                            setState(() {
                              task['completed'] = val ?? false;
                            });
                          },
                        ),
                        title: Text(
                          task['title'] ?? "",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            decoration: completed ? TextDecoration.lineThrough : null,
                            color: completed ? Colors.grey : null,
                          ),
                        ),
                        subtitle: Text(task['description'] ?? ""),
                        trailing: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Theme.of(context).primaryColor.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            task['category'] ?? "General",
                            style: TextStyle(fontSize: 10, color: Theme.of(context).primaryColor, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  void _addNewTodoTask() {
    final titleController = TextEditingController();
    final descController = TextEditingController();
    String category = "Work";

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Add New Task"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(labelText: "Task Title"),
              ),
              TextField(
                controller: descController,
                decoration: const InputDecoration(labelText: "Description"),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: category,
                items: ["Work", "Personal", "Study", "Health", "Chores"]
                    .map((cat) => DropdownMenuItem(value: cat, child: Text(cat)))
                    .toList(),
                onChanged: (val) {
                  category = val ?? "Work";
                },
                decoration: const InputDecoration(labelText: "Category"),
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
            ElevatedButton(
              onPressed: () {
                if (titleController.text.isNotEmpty) {
                  setState(() {
                    _todoTasks.add({
                      "id": _todoTasks.length + 1,
                      "title": titleController.text,
                      "description": descController.text,
                      "category": category,
                      "completed": false
                    });
                  });
                  Navigator.pop(context);
                }
              },
              child: const Text("Add"),
            ),
          ],
        );
      },
    );
  }

  // ==========================================
  // 3. E-COMMERCE TEMPLATE UI
  // ==========================================
  Widget _buildEcommerceBody() {
    final products = _data['products'] ?? [];
    final filtered = products.where((p) {
      return p['title'].toString().toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();

    return Column(
      children: [
        _buildSearchBar("Search Products..."),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.all(12),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.8,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: filtered.length,
            itemBuilder: (context, index) {
              final product = filtered[index];
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProductDetailPage(
                        product: product,
                        onAddToCart: (p) {
                          setState(() {
                            _cart.add(p);
                          });
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("${p['title']} added to cart!")),
                          );
                        },
                      ),
                    ),
                  );
                },
                child: Card(
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Container(
                          color: Theme.of(context).primaryColor.withOpacity(0.1),
                          width: double.infinity,
                          child: _buildItemImage(product['image'], Icons.shopping_bag_outlined),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              product['title'] ?? "",
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 2),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "\$${product['price']}",
                                  style: TextStyle(fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.secondary),
                                ),
                                Row(
                                  children: [
                                    const Icon(Icons.star, color: Colors.amber, size: 12),
                                    const SizedBox(width: 2),
                                    Text(
                                      product['rating']?.toString() ?? "4.5",
                                      style: const TextStyle(fontSize: 11),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  void _showShoppingCart() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            double total = _cart.fold(0, (sum, item) => sum + (item['price'] ?? 0.0));
            return Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Shopping Cart", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  Expanded(
                    child: _cart.isEmpty
                        ? const Center(child: Text("Your cart is empty."))
                        : ListView.builder(
                            itemCount: _cart.length,
                            itemBuilder: (context, index) {
                              final item = _cart[index];
                              return ListTile(
                                leading: const Icon(Icons.shopping_bag),
                                title: Text(item['title'] ?? ""),
                                subtitle: Text("\$${item['price']}"),
                                trailing: IconButton(
                                  icon: const Icon(Icons.remove_circle, color: Colors.red),
                                  onPressed: () {
                                    setModalState(() {
                                      _cart.removeAt(index);
                                    });
                                    setState(() {});
                                  },
                                ),
                              );
                            },
                          ),
                  ),
                  const Divider(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Total Price:", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      Text("\$${total.toStringAsFixed(2)}", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.amber)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _cart.isEmpty
                          ? null
                          : () {
                              setState(() {
                                _cart.clear();
                              });
                              Navigator.pop(context);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text("Purchase Successful! Checkout Complete.")),
                              );
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).primaryColor,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: const Text("Checkout Now"),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  // ==========================================
  // 4. WEATHER TEMPLATE UI
  // ==========================================
  Widget _buildWeatherBody() {
    final locations = _data['locations'] ?? [];
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: locations.length,
      itemBuilder: (context, index) {
        final loc = locations[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 16),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              Container(
                color: Theme.of(context).primaryColor.withOpacity(0.15),
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(loc['city'] ?? "", style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Text(loc['condition'] ?? "", style: const TextStyle(fontSize: 14, color: Colors.white70)),
                      ],
                    ),
                    Text(
                      "${loc['temp']}°C",
                      style: const TextStyle(fontSize: 44, fontWeight: FontWeight.w300),
                    )
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildWeatherStat(Icons.water_drop, "Humidity", "${loc['humidity']}%"),
                    _buildWeatherStat(Icons.air, "Wind", "${loc['wind']} km/h"),
                  ],
                ),
              ),
              const Divider(height: 1),
              Container(
                padding: const EdgeInsets.all(16),
                color: Colors.black12,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("2-Day Forecast", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: ((loc['forecast'] ?? []) as List).map<Widget>((f) {
                        return Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                f['condition'] == "Rainy" ? Icons.cloudy_snowing : Icons.wb_sunny,
                                size: 20,
                                color: Theme.of(context).colorScheme.secondary,
                              ),
                              const SizedBox(width: 8),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(f['day'] ?? "", style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                                  Text("${f['temp']}°C - ${f['condition']}", style: const TextStyle(fontSize: 10, color: Colors.white70)),
                                ],
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              )
            ],
          ),
        );
      },
    );
  }

  Widget _buildWeatherStat(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Colors.amber),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(fontSize: 11, color: Colors.white38)),
            Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
          ],
        )
      ],
    );
  }

  // ==========================================
  // 5. RECIPE TEMPLATE UI
  // ==========================================
  Widget _buildRecipeBody() {
    final recipes = _data['recipes'] ?? [];
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: recipes.length,
      itemBuilder: (context, index) {
        final rec = recipes[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: Container(
              width: 44,
              height: 44,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
              child: _buildItemImage(rec['image'], Icons.restaurant_menu),
            ),
            title: Text(rec['name'] ?? "", style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text("${rec['time']} | ${rec['servings']} Servings"),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => RecipeDetailPage(recipe: rec)),
              );
            },
          ),
        );
      },
    );
  }

  // ==========================================
  // 6. EXPENSE TEMPLATE UI
  // ==========================================
  Widget _buildExpenseBody() {
    double spent = 0.0;
    for (var tx in _transactions) {
      double amt = (tx['amount'] ?? 0.0).toDouble();
      if (amt < 0) spent += amt.abs();
    }
    double balance = _budget - spent;
    double progress = _budget > 0 ? (spent / _budget).clamp(0.0, 1.0) : 0.0;

    return Column(
      children: [
        Container(
          margin: const EdgeInsets.all(12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Theme.of(context).primaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Theme.of(context).primaryColor.withOpacity(0.3)),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Current Balance", style: TextStyle(fontSize: 12, color: Colors.white60)),
                      Text("\$${balance.toStringAsFixed(2)}", style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.amber)),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Text("Total Budget", style: TextStyle(fontSize: 12, color: Colors.white60)),
                      Text("\$${_budget.toStringAsFixed(2)}", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 12),
              LinearProgressIndicator(
                value: progress,
                backgroundColor: Colors.grey.shade800,
                color: progress > 0.9 ? Colors.red : Theme.of(context).primaryColor,
              ),
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Spent: \$${spent.toStringAsFixed(2)}", style: const TextStyle(fontSize: 11, color: Colors.white60)),
                  Text("${(progress * 100).toInt()}% of budget", style: const TextStyle(fontSize: 11, color: Colors.white60)),
                ],
              ),
            ],
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Align(alignment: Alignment.centerLeft, child: Text("Transactions History", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14))),
        ),
        Expanded(
          child: _transactions.isEmpty
              ? const Center(child: Text("No transactions recorded yet."))
              : ListView.builder(
                  itemCount: _transactions.length,
                  itemBuilder: (context, index) {
                    final tx = _transactions[index];
                    final double amount = (tx['amount'] ?? 0.0).toDouble();
                    final isExpense = amount < 0;
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: isExpense ? Colors.red.withOpacity(0.2) : Colors.green.withOpacity(0.2),
                        child: Icon(isExpense ? Icons.arrow_downward : Icons.arrow_upward, color: isExpense ? Colors.red : Colors.green),
                      ),
                      title: Text(tx['title'] ?? "", style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text(tx['date'] ?? ""),
                      trailing: Text(
                        "${isExpense ? '-' : '+'}\$${amount.abs().toStringAsFixed(2)}",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: isExpense ? Colors.redAccent : Colors.greenAccent,
                          fontSize: 15,
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  void _addNewTransaction() {
    final titleController = TextEditingController();
    final amountController = TextEditingController();
    bool isExpense = true;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return AlertDialog(
              title: const Text("Add Transaction"),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: titleController,
                    decoration: const InputDecoration(labelText: "Title"),
                  ),
                  TextField(
                    controller: amountController,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(labelText: "Amount (\$)"),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ChoiceChip(
                        label: const Text("Expense"),
                        selected: isExpense,
                        onSelected: (val) {
                          setModalState(() {
                            isExpense = true;
                          });
                        },
                      ),
                      const SizedBox(width: 12),
                      ChoiceChip(
                        label: const Text("Income"),
                        selected: !isExpense,
                        onSelected: (val) {
                          setModalState(() {
                            isExpense = false;
                          });
                        },
                      ),
                    ],
                  ),
                ],
              ),
              actions: [
                TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
                ElevatedButton(
                  onPressed: () {
                    final double? val = double.tryParse(amountController.text);
                    if (titleController.text.isNotEmpty && val != null) {
                      setState(() {
                        double signAmt = isExpense ? -val.abs() : val.abs();
                        _transactions.insert(0, {
                          "id": _transactions.length + 1,
                          "title": titleController.text,
                          "amount": signAmt,
                          "category": isExpense ? "Food" : "Income",
                          "date": "Today"
                        });
                      });
                      Navigator.pop(context);
                    }
                  },
                  child: const Text("Add"),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // ==========================================
  // 7. FITNESS TEMPLATE UI
  // ==========================================
  Widget _buildFitnessBody() {
    final workouts = _data['workouts'] ?? [];
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: workouts.length,
      itemBuilder: (context, index) {
        final wk = workouts[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: Container(
              width: 44,
              height: 44,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
              child: _buildItemImage(wk['image'], Icons.fitness_center),
            ),
            title: Text(wk['name'] ?? "", style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text("${wk['duration']} | ${wk['calories']} Calories"),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => WorkoutDetailPage(workout: wk)),
              );
            },
          ),
        );
      },
    );
  }

  // ==========================================
  // 8. QUIZ TEMPLATE UI
  // ==========================================
  Widget _buildQuizBody() {
    final questions = _data['questions'] ?? [];
    if (questions.isEmpty) return const Center(child: Text("No quiz questions loaded."));

    if (_quizFinished) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Card(
            elevation: 4,
            child: Padding(
              padding: const EdgeInsets.all(32.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.emoji_events, size: 80, color: Colors.amber),
                  const SizedBox(height: 16),
                  const Text("Quiz Completed!", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  Text(
                    "Your Score: $_quizScore / ${questions.length}",
                    style: TextStyle(fontSize: 20, color: Theme.of(context).primaryColor, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _currentQuestionIndex = 0;
                        _quizScore = 0;
                        _quizFinished = false;
                        _quizSelectedOption = null;
                        _quizIsCorrect = null;
                      });
                    },
                    style: ElevatedButton.styleFrom(backgroundColor: Theme.of(context).primaryColor, foregroundColor: Colors.white),
                    child: const Text("Retry Quiz"),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    final q = questions[_currentQuestionIndex];
    final List options = q['options'] ?? [];

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Question ${_currentQuestionIndex + 1} of ${questions.length}",
            style: const TextStyle(color: Colors.white60, fontSize: 13),
          ),
          const SizedBox(height: 8),
          Text(
            q['question'] ?? "",
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          Expanded(
            child: ListView.builder(
              itemCount: options.length,
              itemBuilder: (context, index) {
                final opt = options[index];
                Color? btnColor;
                if (_quizSelectedOption != null) {
                  if (opt == q['answer']) {
                    btnColor = Colors.green.shade800;
                  } else if (_quizSelectedOption == opt) {
                    btnColor = Colors.red.shade800;
                  }
                }

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: ElevatedButton(
                    onPressed: _quizSelectedOption != null
                        ? null
                        : () {
                            setState(() {
                              _quizSelectedOption = opt;
                              _quizIsCorrect = (opt == q['answer']);
                              if (_quizIsCorrect!) _quizScore++;
                            });
                          },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: btnColor ?? Colors.grey.shade900,
                      disabledBackgroundColor: btnColor ?? Colors.grey.shade900.withOpacity(0.5),
                      foregroundColor: Colors.white,
                      disabledForegroundColor: Colors.white70,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      alignment: Alignment.centerLeft,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(opt, style: const TextStyle(fontSize: 15)),
                    ),
                  ),
                );
              },
            ),
          ),
          if (_quizSelectedOption != null)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  setState(() {
                    if (_currentQuestionIndex < questions.length - 1) {
                      _currentQuestionIndex++;
                      _quizSelectedOption = null;
                      _quizIsCorrect = null;
                    } else {
                      _quizFinished = true;
                    }
                  });
                },
                style: ElevatedButton.styleFrom(backgroundColor: Theme.of(context).primaryColor, foregroundColor: Colors.white),
                child: Text(_currentQuestionIndex < questions.length - 1 ? "Next Question" : "Finish Quiz"),
              ),
            ),
        ],
      ),
    );
  }

  // ==========================================
  // 9. NOTES TEMPLATE UI
  // ==========================================
  Widget _buildNotesBody() {
    final filtered = _notes.where((n) {
      return n['title'].toString().toLowerCase().contains(_searchQuery.toLowerCase()) ||
          n['content'].toString().toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();

    return Column(
      children: [
        _buildSearchBar("Search Notes..."),
        Expanded(
          child: filtered.isEmpty
              ? const Center(child: Text("No notes. Click '+' to scribble something!"))
              : GridView.builder(
                  padding: const EdgeInsets.all(12),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 1.1,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                  ),
                  itemCount: filtered.length,
                  itemBuilder: (context, index) {
                    final note = filtered[index];
                    return Card(
                      color: Theme.of(context).primaryColor.withOpacity(0.08),
                      child: InkWell(
                        onTap: () => _editNote(note, index),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      note['title'] ?? "",
                                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        _notes.removeAt(index);
                                      });
                                    },
                                    child: const Icon(Icons.close, size: 16, color: Colors.grey),
                                  )
                                ],
                              ),
                              const SizedBox(height: 6),
                              Expanded(
                                child: Text(
                                  note['content'] ?? "",
                                  style: const TextStyle(fontSize: 12, color: Colors.white70),
                                  maxLines: 4,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  void _addNewNote() {
    final titleController = TextEditingController();
    final contentController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Create Note"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(labelText: "Title"),
              ),
              TextField(
                controller: contentController,
                maxLines: 4,
                decoration: const InputDecoration(labelText: "Scribble content..."),
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
            ElevatedButton(
              onPressed: () {
                if (titleController.text.isNotEmpty) {
                  setState(() {
                    _notes.add({
                      "id": _notes.length + 1,
                      "title": titleController.text,
                      "content": contentController.text,
                      "category": "General",
                      "date": "Today"
                    });
                  });
                  Navigator.pop(context);
                }
              },
              child: const Text("Save"),
            ),
          ],
        );
      },
    );
  }

  void _editNote(dynamic note, int index) {
    final titleController = TextEditingController(text: note['title']);
    final contentController = TextEditingController(text: note['content']);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Edit Note"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(labelText: "Title"),
              ),
              TextField(
                controller: contentController,
                maxLines: 4,
                decoration: const InputDecoration(labelText: "Content"),
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  note['title'] = titleController.text;
                  note['content'] = contentController.text;
                });
                Navigator.pop(context);
              },
              child: const Text("Save"),
            ),
          ],
        );
      },
    );
  }

  // ==========================================
  // 10. NEWS TEMPLATE UI
  // ==========================================
  Widget _buildNewsBody() {
    final articles = _data['articles'] ?? [];
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: articles.length,
      itemBuilder: (context, index) {
        final art = articles[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: Container(
              width: 44,
              height: 44,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
              child: _buildItemImage(art['image'], Icons.newspaper),
            ),
            title: Text(art['title'] ?? "", style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text("${art['author']} | ${art['date']}"),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => NewsDetailPage(article: art)),
              );
            },
          ),
        );
      },
    );
  }

  // --- Common Search Bar widget ---
  Widget _buildSearchBar(String hint) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: TextField(
        onChanged: (val) {
          setState(() {
            _searchQuery = val;
          });
        },
        decoration: InputDecoration(
          hintText: hint,
          prefixIcon: const Icon(Icons.search),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          contentPadding: const EdgeInsets.symmetric(vertical: 8),
        ),
      ),
    );
  }

  void _showAboutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(AppConfig.appName),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("App ID: ${AppConfig.appId}"),
            const SizedBox(height: 6),
            Text("Template: ${AppConfig.template}"),
            const SizedBox(height: 6),
            Text("AdMob Banner ID: ${AppConfig.admobBannerId}"),
            const SizedBox(height: 12),
            const Text(
              "This app was compiled dynamically by the ADAGDS Multi-Tenant Orchestrator system.",
              style: TextStyle(fontSize: 12, color: Colors.white70),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Dismiss"),
          )
        ],
      ),
    );
  }
}

// ==========================================
// DETAIL PAGES & SUB-SCREENS
// ==========================================

// --- Quran Surah Detail page ---
class QuranDetailPage extends StatelessWidget {
  final dynamic surah;
  final double fontSize;

  const QuranDetailPage({Key? key, required this.surah, required this.fontSize}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List verses = surah['verses'] ?? [];

    return Scaffold(
      appBar: AppBar(
        title: Text(surah['name'] ?? ""),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: verses.length,
        itemBuilder: (context, index) {
          final verse = verses[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 20),
            padding: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: Colors.grey.shade900)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CircleAvatar(
                      radius: 12,
                      backgroundColor: Theme.of(context).primaryColor.withOpacity(0.15),
                      child: Text(
                        verse['number']?.toString() ?? "",
                        style: TextStyle(fontSize: 10, color: Theme.of(context).primaryColor, fontWeight: FontWeight.bold),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        verse['arabic'] ?? "",
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          fontSize: fontSize + 4,
                          fontFamily: 'Courier',
                          fontWeight: FontWeight.bold,
                          color: Colors.amber.shade200,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  verse['text'] ?? "",
                  style: TextStyle(fontSize: fontSize - 2, color: Colors.white70),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// --- E-Commerce Product Detail page ---
class ProductDetailPage extends StatelessWidget {
  final dynamic product;
  final Function(dynamic) onAddToCart;

  const ProductDetailPage({Key? key, required this.product, required this.onAddToCart}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product['title'] ?? "")),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 250,
              width: double.infinity,
              color: Theme.of(context).primaryColor.withOpacity(0.1),
              child: _buildItemImage(product['image'], Icons.shopping_bag_outlined),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "\$${product['price']}",
                        style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.amber),
                      ),
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 20),
                          const SizedBox(width: 4),
                          Text(product['rating']?.toString() ?? "4.5", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        ],
                      )
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: Colors.grey.shade900, borderRadius: BorderRadius.circular(12)),
                    child: Text(product['category'] ?? "Item", style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(height: 16),
                  const Text("Description", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(
                    product['description'] ?? "No description available.",
                    style: const TextStyle(fontSize: 14, color: Colors.white70, height: 1.5),
                  ),
                  const SizedBox(height: 40),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        onAddToCart(product);
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).primaryColor,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text("Add to Shopping Cart", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

// --- Recipe Detail page ---
class RecipeDetailPage extends StatelessWidget {
  final dynamic recipe;

  const RecipeDetailPage({Key? key, required this.recipe}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List ingredients = recipe['ingredients'] ?? [];
    final List instructions = recipe['instructions'] ?? [];

    return Scaffold(
      appBar: AppBar(title: Text(recipe['name'] ?? "")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (recipe['image'] != null && recipe['image'].toString().isNotEmpty)
              Container(
                height: 180,
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 20),
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
                child: _buildItemImage(recipe['image'], Icons.restaurant_menu),
              ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildRecipeMeta(Icons.timer, recipe['time'] ?? ""),
                _buildRecipeMeta(Icons.people, "${recipe['servings']} Servings"),
              ],
            ),
            const Divider(height: 40),
            const Text("Ingredients", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            ...ingredients.map((ing) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Row(
                    children: [
                      const Icon(Icons.check_circle_outline, color: Colors.amber, size: 20),
                      const SizedBox(width: 12),
                      Expanded(child: Text(ing.toString(), style: const TextStyle(fontSize: 14))),
                    ],
                  ),
                )),
            const Divider(height: 40),
            const Text("Instructions", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            ...instructions.asMap().entries.map((entry) {
              int idx = entry.key;
              String inst = entry.value;
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 12,
                      backgroundColor: Theme.of(context).primaryColor,
                      child: Text((idx + 1).toString(), style: const TextStyle(fontSize: 11, color: Colors.white, fontWeight: FontWeight.bold)),
                    ),
                    const SizedBox(width: 16),
                    Expanded(child: Text(inst, style: const TextStyle(fontSize: 14, height: 1.4))),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildRecipeMeta(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: Colors.amber),
        const SizedBox(width: 8),
        Text(text, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }
}

// --- Fitness Workout Detail page ---
class WorkoutDetailPage extends StatelessWidget {
  final dynamic workout;

  const WorkoutDetailPage({Key? key, required this.workout}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List exercises = workout['exercises'] ?? [];

    return Scaffold(
      appBar: AppBar(title: Text(workout['name'] ?? "")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (workout['image'] != null && workout['image'].toString().isNotEmpty)
              Container(
                height: 180,
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 20),
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
                child: _buildItemImage(workout['image'], Icons.fitness_center),
              ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildFitnessMeta(Icons.timer_outlined, workout['duration'] ?? ""),
                _buildFitnessMeta(Icons.local_fire_department_outlined, "${workout['calories']} Cal"),
              ],
            ),
            const Divider(height: 40),
            const Text("Exercises Routine", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            ...exercises.map((ex) => Card(
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  child: ListTile(
                    leading: const CircleAvatar(child: Icon(Icons.play_arrow)),
                    title: Text(ex['name'] ?? "", style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text("${ex['sets']} Sets x ${ex['reps']} Reps"),
                    trailing: Checkbox(value: false, onChanged: (v) {}),
                  ),
                )),
          ],
        ),
      ),
    );
  }

  Widget _buildFitnessMeta(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: Colors.greenAccent),
        const SizedBox(width: 8),
        Text(text, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      ],
    );
  }
}

// --- News Detail page ---
class NewsDetailPage extends StatelessWidget {
  final dynamic article;

  const NewsDetailPage({Key? key, required this.article}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Article Details")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (article['image'] != null && article['image'].toString().isNotEmpty)
              Container(
                height: 200,
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 20),
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
                child: _buildItemImage(article['image'], Icons.newspaper),
              ),
            Text(
              article['title'] ?? "",
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, height: 1.3),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.person_outline, size: 16, color: Colors.grey),
                const SizedBox(width: 6),
                Text(article['author'] ?? "Unknown Author", style: const TextStyle(color: Colors.white70)),
                const SizedBox(width: 20),
                const Icon(Icons.calendar_today_outlined, size: 14, color: Colors.grey),
                const SizedBox(width: 6),
                Text(article['date'] ?? "", style: const TextStyle(color: Colors.white70)),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: Colors.grey.shade900, borderRadius: BorderRadius.circular(12)),
              child: Text(article['category'] ?? "General", style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
            ),
            const Divider(height: 40),
            Text(
              article['content'] ?? "",
              style: const TextStyle(fontSize: 15, height: 1.6, color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _buildItemImage(String? imageUrl, IconData fallbackIcon) {
  if (imageUrl == null || imageUrl.isEmpty) {
    return Builder(
      builder: (context) => Center(
        child: Icon(fallbackIcon, size: 48, color: Theme.of(context).primaryColor),
      ),
    );
  }
  return Image.network(
    imageUrl,
    fit: BoxFit.cover,
    width: double.infinity,
    height: double.infinity,
    errorBuilder: (context, error, stackTrace) {
      return Builder(
        builder: (context) => Center(
          child: Icon(fallbackIcon, size: 48, color: Theme.of(context).primaryColor),
        ),
      );
    },
    loadingBuilder: (context, child, loadingProgress) {
      if (loadingProgress == null) return child;
      return const Center(
        child: SizedBox(
          width: 24,
          height: 24,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      );
    },
  );
}

// ==========================================
// 11. PLAIN JSON TEMPLATE UI
// ==========================================
class PlainJsonViewer extends StatefulWidget {
  final dynamic data;
  const PlainJsonViewer({Key? key, required this.data}) : super(key: key);

  @override
  State<PlainJsonViewer> createState() => _PlainJsonViewerState();
}

class _PlainJsonViewerState extends State<PlainJsonViewer> {
  List<Map<String, dynamic>> _navStack = [];
  String _searchQuery = "";

  @override
  void initState() {
    super.initState();
    final rootData = (widget.data is List) ? widget.data : (widget.data is Map && widget.data['items'] != null ? widget.data['items'] : (widget.data is Map && widget.data['data'] != null ? widget.data['data'] : widget.data));
    _navStack.add({"path": "Data Viewer", "data": rootData});
  }

  void _pushNode(String key, dynamic data) {
    setState(() {
      _navStack.add({"path": key, "data": data});
      _searchQuery = "";
    });
  }

  void _popNode() {
    if (_navStack.length > 1) {
      setState(() {
        _navStack.removeLast();
        _searchQuery = "";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final current = _navStack.last;
    final currentData = current['data'];
    final bool isRoot = _navStack.length == 1;

    return Column(
      children: [
        // Navigation Header
        Container(
          color: Theme.of(context).primaryColor.withOpacity(0.1),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              if (!isRoot)
                IconButton(
                  icon: const Icon(Icons.arrow_back, size: 20),
                  onPressed: _popNode,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  splashRadius: 20,
                ),
              if (!isRoot) const SizedBox(width: 12),
              Expanded(
                child: Text(
                  current['path'],
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
        
        // Search Bar for Lists
        if (currentData is List)
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search ${currentData.length} items...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
              ),
              onChanged: (val) {
                setState(() { _searchQuery = val.toLowerCase(); });
              },
            ),
          ),
          
        Expanded(
          child: _buildNodeContent(currentData),
        ),
      ],
    );
  }

  Widget _buildNodeContent(dynamic data) {
    if (data is List) {
      final filtered = data.where((item) {
        if (_searchQuery.isEmpty) return true;
        return jsonEncode(item).toLowerCase().contains(_searchQuery);
      }).toList();

      return ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: filtered.length,
        itemBuilder: (context, index) {
          final item = filtered[index];
          String title = "Item ${index + 1}";
          String subtitle = "";
          
          if (item is Map) {
            final keys = item.keys.toList();
            title = item['id']?.toString() ?? item['title']?.toString() ?? item['name']?.toString() ?? item['label']?.toString() ?? (keys.isNotEmpty ? item[keys.first]?.toString() ?? title : title);
            final subKeys = keys.where((k) => k != 'id' && k != 'title' && k != 'name' && k != 'label' && item[k] is! Map && item[k] is! List).toList();
            if (subKeys.isNotEmpty) subtitle = item[subKeys[0]]?.toString() ?? "";
            if (subKeys.length > 1) subtitle += " · ${item[subKeys[1]]?.toString() ?? ''}";
          } else {
            title = item.toString();
          }

          return Card(
            elevation: 0,
            margin: const EdgeInsets.only(bottom: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(color: Theme.of(context).dividerColor.withOpacity(0.1)),
            ),
            child: ListTile(
              leading: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(
                    "${index + 1}",
                    style: TextStyle(fontWeight: FontWeight.bold, color: Theme.of(context).primaryColor),
                  ),
                ),
              ),
              title: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              subtitle: subtitle.isNotEmpty ? Text(subtitle, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12)) : null,
              trailing: const Icon(Icons.chevron_right, size: 20),
              onTap: () => _pushNode("Item ${index + 1}", item),
            ),
          );
        },
      );
    } else if (data is Map) {
      final entries = data.entries.toList();
      return ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: entries.length,
        itemBuilder: (context, index) {
          final k = entries[index].key;
          final v = entries[index].value;

          if (v is Map || v is List) {
            final count = (v is List) ? "${v.length} items" : "${(v as Map).length} properties";
            return Card(
              elevation: 0,
              margin: const EdgeInsets.only(bottom: 12),
              color: Theme.of(context).primaryColor.withOpacity(0.05),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: Theme.of(context).primaryColor.withOpacity(0.2)),
              ),
              child: ListTile(
                leading: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: Theme.of(context).primaryColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Center(
                    child: Icon(Icons.folder, color: Colors.white, size: 20),
                  ),
                ),
                title: Text(k.toString(), style: TextStyle(fontWeight: FontWeight.bold, color: Theme.of(context).primaryColor)),
                subtitle: Text(count, style: const TextStyle(fontSize: 12)),
                trailing: Icon(Icons.chevron_right, color: Theme.of(context).primaryColor),
                onTap: () => _pushNode(k.toString(), v),
              ),
            );
          } else {
            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    k.toString().toUpperCase(),
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).primaryColor,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surfaceContainerHighest.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Theme.of(context).dividerColor.withOpacity(0.1)),
                    ),
                    child: Text(
                      v?.toString() ?? "null",
                      style: TextStyle(
                        fontSize: 14,
                        color: v == null ? Colors.white38 : Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }
        },
      );
    } else {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Text(
            data?.toString() ?? "null",
            style: const TextStyle(fontSize: 16),
            textAlign: TextAlign.center,
          ),
        ),
      );
    }
  }
}
