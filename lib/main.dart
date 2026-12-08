//import 'dart:ffi';

import 'package:material_ui/material_ui.dart';

void main() {
  runApp(MaterialApp(debugShowCheckedModeBanner: false, home: Seokbinggo()));
}

class Seokbinggo extends StatefulWidget {
  const Seokbinggo({super.key});

  @override
  State<Seokbinggo> createState() {
    return SeokbinggoState();
  }
}

class Food {
  String name;
  String emoji;
  int quantity;

  Food(this.name, this.emoji, this.quantity);
}

class SeokbinggoState extends State<Seokbinggo> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emojiController = TextEditingController();
  TextEditingController quantityController = TextEditingController();

  List<List<Food>> drawers = [
    [Food('목전지', '🥩', 10), Food('브로콜리', '🥦', 5), Food('베이비콘', '🌽', 6)],
    [Food('피타브레드', '🫓', 3), Food('버터', '🧈', 2), Food('만두', '🥟', 8)],
  ];

  Container makeDrawer(String drawerName, List<Food> foods) {
    return Container(
      alignment: Alignment.topCenter,
      decoration: BoxDecoration(
        color: Colors.lightBlue.shade200,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black38, width: 1),
      ),
      width: 300,
      constraints: BoxConstraints(minHeight: 103),

      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Text(
            drawerName,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w900,
              fontFamily: 'Gungsuh',
            ),
          ),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 15,
            runSpacing: 15,
            children: [
              for (Food food in foods)
                GestureDetector(
                  onTap: () {
                    setState(() {
                      if (food.quantity > 0) {
                        food.quantity--;
                      }

                      if (food.quantity == 0) {
                        foods.remove(food);
                      }
                    });
                  },
                  onLongPress: () async {
                    await showDialog(
                      context: context,
                      builder: (context) {
                        return StatefulBuilder(
                          builder: (context, dialogSetState) {
                            return AlertDialog(
                              title: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text('주민관리'),
                                  IconButton(
                                    onPressed: () {
                                      nameController.text = food.name;
                                      emojiController.text = food.emoji;

                                      showDialog(
                                        context: context,
                                        builder: (context) {
                                          return AlertDialog(
                                            title: Text('주민정보 수정'),
                                            content: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                TextField(
                                                  decoration: InputDecoration(
                                                    labelText: '주민 이름',
                                                    hintText: '예: 베이비콘',
                                                  ),
                                                  controller: nameController,
                                                ),
                                                TextField(
                                                  decoration: InputDecoration(
                                                    labelText: '주민 이모지',
                                                    hintText: '예: 🌽 ',
                                                  ),
                                                  controller: emojiController,
                                                ),
                                                SizedBox(height: 50),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.end,
                                                  children: [
                                                    TextButton(
                                                      onPressed: () {
                                                        Navigator.pop(context);
                                                      },
                                                      child: Text('취소'),
                                                    ),
                                                    FilledButton(
                                                      onPressed: () {
                                                        String name =
                                                            nameController.text
                                                                .trim();
                                                        String emoji =
                                                            emojiController.text
                                                                .trim();

                                                        if (name.isEmpty ||
                                                            emoji.isEmpty) {
                                                          debugPrint(
                                                            '이름과 이모지를 확인하세요.',
                                                          );
                                                          return;
                                                        }

                                                        setState(() {
                                                          food.name =
                                                              name;
                                                          food.emoji =
                                                              emoji;
                                                        });
                                                        dialogSetState(() {});
                                                        Navigator.pop(context);

                                                        debugPrint('수정 완료');
                                                      },
                                                      child: Text('저장'),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      );
                                    },
                                    icon: Icon(Icons.edit),
                                  ),
                                ],
                              ),
                              content: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    '등록 주민',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: 'Gungsuh',
                                    ),
                                  ),
                                  Text(
                                    food.emoji,
                                    style: TextStyle(fontSize: 80),
                                  ),
                                  Text(
                                    food.name,
                                    style: TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      IconButton(
                                        onPressed: () {
                                          setState(() {
                                            if (food.quantity > 0) {
                                              food.quantity--;
                                            }
                                          });
                                          dialogSetState(() {});
                                        },
                                        icon: Icon(Icons.remove),
                                      ),
                                      SizedBox(width: 25),
                                      Text(
                                        '${food.quantity}개',
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w300,
                                        ),
                                      ),
                                      SizedBox(width: 25),
                                      IconButton(
                                        onPressed: () {
                                          setState(() {
                                            food.quantity++;
                                          });
                                          dialogSetState(() {});
                                        },
                                        icon: Icon(Icons.add),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              actions: [
                                IconButton(
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },
                                  icon: Icon(Icons.close),
                                ),
                              ],
                            );
                          },
                        );
                      },
                    );

                    setState(() {
                      if (food.quantity == 0) {
                        foods.remove(food);
                      }
                    });
                  },
                  child: Column(
                    children: [
                      (Text(style: TextStyle(fontSize: 35), food.emoji)),
                      (Text(
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Gungsuh',
                        ),
                        '${food.quantity}',
                      )),
                    ],
                  ),
                ),

              IconButton(
                onPressed: () {
                  nameController.clear();
                  emojiController.clear();
                  quantityController.clear();

                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: Text('입국관리사무소'),
                        content: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            TextField(
                              decoration: InputDecoration(
                                labelText: '주민 이름',
                                hintText: '예: 베이비콘',
                              ),
                              controller: nameController,
                            ),
                            TextField(
                              decoration: InputDecoration(
                                labelText: '주민 이모지',
                                hintText: '예: 🌽',
                              ),
                              controller: emojiController,
                            ),
                            TextField(
                              decoration: InputDecoration(
                                labelText: '수량',
                                hintText: '예: 6',
                              ),
                              controller: quantityController,
                            ),
                          ],
                        ),
                        actions: [
                          ElevatedButton(
                            onPressed: () {
                              debugPrint(nameController.text);
                              debugPrint(emojiController.text);
                              debugPrint(quantityController.text);

                              String name = nameController.text.trim();
                              String emoji = emojiController.text.trim();
                              int? quantity = int.tryParse(
                                quantityController.text,
                              );
                              if (name.isEmpty || emoji.isEmpty) {
                                debugPrint('이름과 이모지를 확인하세요.');
                                return;
                              }

                              if (quantity == null || quantity <= 0) {
                                debugPrint('수량이 알맞지 않습니다.');
                                return;
                              }

                              Food newFood = Food(name, emoji, quantity);
                              setState(() {
                                foods.add(newFood);
                              });
                              Navigator.pop(context);

                              debugPrint('입국 허가');
                            },
                            child: Text('입국'),
                          ),
                        ],
                      );
                    },
                  );
                  setState(() {});
                },
                icon: Icon(Icons.add_circle_outline_outlined),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    emojiController.dispose();
    quantityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          '석빙고 왕국',
          style: TextStyle(
            fontSize: 40,
            fontWeight: FontWeight.w900,
            fontFamily: 'Gungsuh',
          ),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              for (int i = 0; i < drawers.length; i++) ...[
                makeDrawer('${i + 1}번 서랍', drawers[i]),
                SizedBox(height: 10),
              ],
              IconButton(
                onPressed: () {
                  setState(() {
                    drawers.add([]);
                  });
                },
                icon: Icon(Icons.add_box_outlined),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
