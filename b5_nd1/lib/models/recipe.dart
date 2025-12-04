class Recipe {
  final String title;
  final String imageUrl;
  final String description;
  final List<String> ingredients;
  final List<String> steps;

  Recipe({
    required this.title,
    required this.imageUrl,
    required this.description,
    required this.ingredients,
    required this.steps,
  });
}

// Danh sách công thức hoàn toàn mới
final List<Recipe> recipes = [
  Recipe(
    title: 'Cà ri gà Thái',
    imageUrl: 'images/thai_curry.jpg',
    description: 'Cà ri gà kiểu Thái, cay nhẹ, thơm mùi cốt dừa',
    ingredients: [
      '400g thịt gà',
      '1 hộp nước cốt dừa',
      '2 thìa cà ri đỏ',
      '1 củ hành tây',
      '1 quả ớt đỏ',
      '100g đậu Hà Lan'
    ],
    steps: [
      'Xào hành tây và ớt cho thơm.',
      'Thêm thịt gà, đảo đều đến săn lại.',
      'Cho cà ri đỏ vào xào cùng thịt gà.',
      'Đổ nước cốt dừa, đun nhỏ lửa 15 phút.',
      'Thêm đậu Hà Lan, nêm nếm vừa ăn và tắt bếp.'
    ],
  ),
  Recipe(
    title: 'Bánh mì bơ tỏi',
    imageUrl: 'images/garlic_bread.jpg',
    description: 'Bánh mì nướng giòn với bơ tỏi thơm lừng',
    ingredients: [
      '1 ổ bánh mì baguette',
      '50g bơ lạt',
      '3 tép tỏi băm',
      '1 thìa mùi tây băm'
    ],
    steps: [
      'Cắt bánh mì thành lát vừa ăn.',
      'Trộn bơ và tỏi, phết đều lên bánh mì.',
      'Rắc mùi tây lên trên.',
      'Nướng bánh ở 180°C trong 10 phút.',
      'Thưởng thức khi còn nóng giòn.'
    ],
  ),
  Recipe(
    title: 'Trà sữa trân châu',
    imageUrl: 'images/bubble_tea.jpg',
    description: 'Trà sữa mát lạnh với trân châu dai ngon',
    ingredients: [
      '200ml trà đen',
      '150ml sữa tươi',
      '2 thìa đường',
      '50g trân châu'
    ],
    steps: [
      'Nấu trân châu theo hướng dẫn trên bao bì.',
      'Pha trà đen và để nguội một chút.',
      'Cho trà, sữa, đường vào ly, khuấy đều.',
      'Thêm trân châu vào ly và dùng ống hút lớn.'
    ],
  ),
  Recipe(
    title: 'Mì xào rau củ',
    imageUrl: 'images/vegetable_noodles.jpg',
    description: 'Mì xào nhanh, nhiều màu sắc và giàu vitamin',
    ingredients: [
      '200g mì trứng',
      '1 củ cà rốt',
      '100g bông cải xanh',
      '1 quả ớt chuông đỏ',
      '2 thìa dầu mè',
      '2 thìa xì dầu'
    ],
    steps: [
      'Luộc mì trứng đến khi chín, để ráo.',
      'Xào cà rốt, bông cải xanh và ớt chuông với dầu mè.',
      'Thêm mì trứng vào xào cùng rau củ.',
      'Nêm xì dầu, đảo đều 2-3 phút.',
      'Dọn ra đĩa và thưởng thức nóng.'
    ],
  ),
];
