import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

// ธีมสีแดงและทอง
const Color primaryRed = Color(0xFF8E171D);
const Color darkRed = Color(0xFF651015);
const Color gold = Color(0xFFD4AF37);
const Color lightGold = Color(0xFFF1E4C8);
const Color cream = Color(0xFFFFF9EF);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    var colorScheme = ColorScheme.fromSeed(
      seedColor: primaryRed,
      primary: primaryRed,
      secondary: gold,
      surface: cream,
    );
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pet Counter',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: cream,
        colorScheme: colorScheme,
      ),
      home: const PetCounter(),
    );
  }
}

class PetCounter extends StatefulWidget {
  const PetCounter({super.key});

  @override
  State<PetCounter> createState() => _PetCounterState();
}

class _PetCounterState extends State<PetCounter> {
  int dogCount = 0;
  int catCount = 0;

  String selectedPet = 'dog';

  int get totalCount => dogCount + catCount;

  final List<String> dogImages = [
    'https://images.unsplash.com/photo-1552053831-71594a27632d?w=800',
    'https://images.unsplash.com/photo-1543466835-00a7907e9de1?w=800',
    'https://images.unsplash.com/photo-1583337130417-3346a1be7dee?w=800',
  ];

  final List<String> catImages = [
    'https://images.unsplash.com/photo-1514888286974-6c03e2ca1dba?w=800',
    'https://images.unsplash.com/photo-1573865526739-10659fec78a5?w=800',
    'https://images.unsplash.com/photo-1495360010541-f48722b34f7d?w=800',
  ];

  void selectPet(String pet) {
    setState(() {
      selectedPet = pet;
    });
  }

  void addPet() {
    setState(() {
      if (selectedPet == 'dog') {
        dogCount++;
      } else {
        catCount++;
      }
    });
  }

  void removePet() {
    setState(() {
      if (selectedPet == 'dog' && dogCount > 0) {
        dogCount--;
      } else if (selectedPet == 'cat' && catCount > 0) {
        catCount--;
      }
    });
  }

  void resetAll() {
    setState(() {
      dogCount = 0;
      catCount = 0;
      selectedPet = 'dog';
    });
  }

  Widget petImage(String url, {double height = 190}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Image.network(
        url,
        height: height,
        width: double.infinity,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;

          return Container(
            height: height,
            color: lightGold,
            child: const Center(
              child: CircularProgressIndicator(color: primaryRed),
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) {
          return Container(
            height: height,
            color: lightGold,
            child: const Icon(Icons.pets, size: 50, color: primaryRed),
          );
        },
      ),
    );
  }

  // ปุ่มเลือกสัตว์
  Widget petSelector(String pet, String label, String emoji) {
    bool selected = selectedPet == pet;

    return Expanded(
      child: GestureDetector(
        onTap: () => selectPet(pet),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 13),
          decoration: BoxDecoration(
            color: selected ? primaryRed : Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: selected ? gold : lightGold,
              width: selected ? 2 : 1,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(emoji, style: const TextStyle(fontSize: 19)),
              const SizedBox(width: 7),
              Text(
                label,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: selected ? gold : darkRed,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // การ์ดแสดงจำนวนสัตว์
  Widget summaryCard(String title, int count, String emoji) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: lightGold),
        ),
        child: Column(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 25)),
            const SizedBox(height: 5),
            Text(title, style: const TextStyle(color: darkRed)),
            const SizedBox(height: 5),
            Text(
              '$count ตัว',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: primaryRed,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    bool isDog = selectedPet == 'dog';

    List<String> images = isDog ? dogImages : catImages;
    int currentCount = isDog ? dogCount : catCount;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: cream,
        title: const Text(
          'Pet Counter 🐾',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 22,
            color: darkRed,
          ),
        ),
        centerTitle: false,
        iconTheme: const IconThemeData(color: primaryRed),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'สัตว์เลี้ยงของฉัน',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: darkRed,
              ),
            ),

            const SizedBox(height: 5),

            const Text(
              'จัดการจำนวนสัตว์เลี้ยงของคุณ',
              style: TextStyle(color: Colors.black54, fontSize: 14),
            ),

            const SizedBox(height: 22),

            // เลือกสัตว์
            Row(
              children: [
                petSelector('dog', 'สุนัข', '🐶'),
                const SizedBox(width: 12),
                petSelector('cat', 'แมว', '🐱'),
              ],
            ),

            const SizedBox(height: 22),

            // รูปภาพหลัก
            ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: Stack(
                children: [
                  petImage(images[0], height: 210),
                  Positioned(
                    left: 15,
                    bottom: 15,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: darkRed.withOpacity(0.9),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: gold),
                      ),
                      child: Text(
                        isDog ? '🐶 สุนัข' : '🐱 แมว',
                        style: const TextStyle(
                          color: gold,
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // รูปภาพเพิ่มเติม
            SizedBox(
              height: 90,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: images.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  return SizedBox(
                    width: 105,
                    child: petImage(images[index], height: 90),
                  );
                },
              ),
            ),

            const SizedBox(height: 25),

            // จำนวนปัจจุบัน
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 22),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: lightGold),
              ),
              child: Column(
                children: [
                  Text(
                    isDog ? 'จำนวนสุนัข' : 'จำนวนแมว',
                    style: const TextStyle(color: darkRed, fontSize: 16),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '$currentCount',
                    style: const TextStyle(
                      fontSize: 55,
                      fontWeight: FontWeight.bold,
                      color: primaryRed,
                    ),
                  ),
                  const Text('ตัว', style: TextStyle(color: Colors.black54)),
                ],
              ),
            ),

            const SizedBox(height: 15),

            // จำนวนแยก
            Row(
              children: [
                summaryCard('สุนัข', dogCount, '🐶'),
                const SizedBox(width: 12),
                summaryCard('แมว', catCount, '🐱'),
              ],
            ),

            const SizedBox(height: 15),

            // จำนวนรวม
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: darkRed,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: gold, width: 1.5),
              ),
              child: Column(
                children: [
                  const Text(
                    'สัตว์เลี้ยงทั้งหมด',
                    style: TextStyle(color: lightGold, fontSize: 15),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '$totalCount ตัว',
                    style: const TextStyle(
                      color: gold,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ปุ่มควบคุม
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: removePet,
                    icon: const Icon(Icons.remove),
                    label: const Text('ลด'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: primaryRed,
                      side: const BorderSide(color: gold, width: 1.5),
                      padding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  flex: 2,
                  child: ElevatedButton.icon(
                    onPressed: addPet,
                    icon: const Icon(Icons.add),
                    label: const Text('เพิ่มจำนวน'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryRed,
                      foregroundColor: gold,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                IconButton(
                  onPressed: resetAll,
                  icon: const Icon(Icons.refresh),
                  tooltip: 'Reset',
                  style: IconButton.styleFrom(
                    backgroundColor: lightGold,
                    foregroundColor: darkRed,
                    padding: const EdgeInsets.all(15),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
