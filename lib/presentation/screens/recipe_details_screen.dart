import 'package:flutter/material.dart';
import 'package:recipe_book/domain/entities/recipe.dart';

class RecipeDetailsScreen extends StatefulWidget {
  const RecipeDetailsScreen({super.key, required this.recipe});
  final Recipe recipe;

  @override
  State<RecipeDetailsScreen> createState() => _RecipeDetailsScreenState();
}

class _RecipeDetailsScreenState extends State<RecipeDetailsScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Stack(
          children: [
            // 🔹 Top Image
            SizedBox(
              height: 420,
              width: double.infinity,
              child: Image.network(
                widget.recipe.image,
                fit: BoxFit.cover,
              ),
            ),
        
            // 🔹 Top Bar
            Positioned(
              top: 40,
              left: 16,
              right: 16,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _circleButton(Icons.arrow_back),
                  Text(
                    "Recipe Details",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  _circleButton(Icons.bookmark_border),
                ],
              ),
            ),
        
            // 🔹 Bottom Content
            Positioned(
              top: 280,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(25),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title + Rating
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                         Text(
                          widget.recipe.title,
                           maxLines: 2,
                           overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: Colors.orange.shade100,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            children: const [
                              Icon(Icons.star, color: Colors.orange, size: 16),
                              SizedBox(width: 4),
                              Text("5.0"),
                            ],
                          ),
                        ),
                      ],
                    ),
        
                    const SizedBox(height: 12),
        
                    // Info Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        _infoItem(Icons.timer, "20 mins"),
                        _infoItem(Icons.bar_chart, "Medium"),
                        _infoItem(Icons.local_fire_department, "100 Cal"),
                      ],
                    ),
        
                    const SizedBox(height: 12),
        
                    // Author
                    Row(
                      children: const [
                        Icon(Icons.person, size: 18, color: Colors.grey),
                        SizedBox(width: 6),
                        Text(
                          "Kadin Curtis",
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
        
                    const SizedBox(height: 20),
        
                    // Ingredients
                    Text(
                      "Ingredients",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
        
                    const SizedBox(height: 12),
        
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        _ingredientItem("🍚", "White rice", "1 Pet"),
                        _ingredientItem("🍤", "Shrimp", "5 Seeds"),
                        _ingredientItem("🦑", "Squid", "3 Seeds"),
                        _ingredientItem("🍶", "Soy Sauce", "Enough"),
                      ],
                    ),
        
                    const SizedBox(height: 20),
        
                    // Description
                    Text(
                      "Description",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
        
                    const SizedBox(height: 8),
        
                    Text(
                      "Enjoy the tantalizing flavors of our Seafood Fried Rice — a savory blend of fragrant rice, succulent shrimp, tender squid, and delectable clams...",
                      style: TextStyle(color: Colors.grey),
                    ),
        
                    const SizedBox(height: 25),
        
                    // Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.play_circle_fill),
                        label: const Text("Watch Videos"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepOrange,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 Reusable Widgets
  Widget _circleButton(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      child: Icon(icon),
    );
  }
}

class _infoItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const _infoItem(this.icon, this.text);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.grey),
        const SizedBox(width: 4),
        Text(text, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }
}

class _ingredientItem extends StatelessWidget {
  final String emoji;
  final String title;
  final String subtitle;

  const _ingredientItem(this.emoji, this.title, this.subtitle);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 25,
          backgroundColor: Colors.grey.shade200,
          child: Text(emoji, style: const TextStyle(fontSize: 20)),
        ),
        const SizedBox(height: 6),
        Text(title, style: const TextStyle(fontSize: 12)),
        Text(
          subtitle,
          style: const TextStyle(fontSize: 10, color: Colors.grey),
        ),
      ],
    );
  }
}