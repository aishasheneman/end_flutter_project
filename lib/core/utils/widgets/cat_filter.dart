import 'package:flutter/material.dart';

class CategorySelector extends StatefulWidget {
  // هذه الدالة ستستقبل الفئة المختارة وتمررها للصفحة الرئيسية
  final Function(String) onCategorySelected;

  const CategorySelector({Key? key, required this.onCategorySelected}) : super(key: key);

  @override
  _CategorySelectorState createState() => _CategorySelectorState();
}

class _CategorySelectorState extends State<CategorySelector> {
  int selectedIndex = 0;
  final List<String> categories = ["الكل", "بشرة", "شعر","الوجه"];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          bool isSelected = selectedIndex == index;
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = index;
              });
              // هنا نرسل الفئة المختارة للخارج
              widget.onCategorySelected(categories[index]);
            },
            child: _buildCategoryItem(categories[index], isSelected),
          );
        },
      ),
    );
  }

  Widget _buildCategoryItem(String title, bool isSelected) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 5),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFFE67D5E) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Center(
        child: Text(title, style: TextStyle(color: isSelected ? Colors.white : Colors.grey)),
      ),
    );
  }
}