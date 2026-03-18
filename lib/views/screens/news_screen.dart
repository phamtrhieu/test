import 'package:flutter/material.dart';

class NewsScreen extends StatelessWidget {
  const NewsScreen({super.key});

  static final List<Map<String, String>> _newsArticles = [
    {
      'title': 'Phở Việt Nam - Tinh hoa ẩm thực đường phố',
      'summary':
          'Phở là món ăn truyền thống nổi tiếng, được chế biến từ nước dùng xương hầm kết hợp bánh phở mềm và thịt bò hoặc gà.',
      'content':
          'Phở có nguồn gốc từ miền Bắc Việt Nam vào đầu thế kỷ 20 và đã trở thành món ăn quốc hồn quốc túy, được UNESCO công nhận là di sản văn hóa phi vật thể.\n\n🍖 CÁCH NẤU NƯỚC DÙNG:\nXương bò (xương ống, xương sườn): khoảng 2-3kg, rửa sạch, trần qua nước sôi. Hầm từ 8-12 tiếng với gừng nướng và hành nướng. Thêm hoa hồi (2-3 cánh), quế (1 thanh nhỏ), thảo quả (2 quả đập dập), đinh hương (3-4 nụ). Nêm nước mắm ngon, đường phèn, muối.\n\n🌿 BÍ QUYẾT NƯỚC TRONG:\n- Luôn hầm lửa nhỏ liu riu\n- Vớt bọt liên tục trong 1 giờ đầu\n- Không khuấy nồi nước dùng\n- Thêm 1 củ cải trắng để hút tạp chất\n\n🥢 CÁCH TRÌNH BÀY:\nBánh phở trụng nước sôi 10 giây, xếp vào tô. Thịt bò thái mỏng xếp lên trên. Chan nước dùng sôi. Ăn kèm rau thơm: húng quế, ngò gai, giá đỗ, chanh, ớt.\n\n💡 MẸO CỦA ĐẦU BẾP: Thái thịt bò tái khi thịt còn hơi đông lạnh sẽ được lát mỏng đều. Nước dùng phải sôi thiệt nóng khi chan để thịt tái chín vừa.',
      'category': 'Món chính',
      'readTime': '8 phút đọc',
      'emoji': '🍜',
    },
    {
      'title': 'Xương heo - Từ nguyên liệu thừa thành món ngon',
      'summary':
          'Xương heo có thể chế biến thành rất nhiều món ăn hấp dẫn từ xào, nướng, hầm cho đến nấu cháo bổ dưỡng.',
      'content':
          '🦴 XƯƠNG SƯỜN NON - Phần ngon nhất:\n\n1. Sườn nướng BBQ mật ong:\nƯớp sườn với nước mắm, mật ong, tỏi băm, tiêu, dầu hào qua đêm. Nướng ở 180°C trong 40 phút, phết thêm mật ong + nước cốt chanh mỗi 10 phút.\n\n2. Sườn xào chua ngọt:\nChiên sườn vàng giòn, phi tỏi + hành, thêm cà chua + dứa + ớt chuông. Sốt: 2 muỗng giấm + 3 muỗng đường + 1 muỗng nước mắm + bột bắp hòa nước.\n\n🦴 XƯƠNG ỐNG - Kho báu dinh dưỡng:\n\n1. Nước dùng hầm xương: Hầm 4-6 tiếng với gừng, hành. Dùng làm nền cho phở, bún bò, mì.\n\n2. Nướng tủy xương: Món ăn cao cấp tại nhiều nhà hàng. Nướng 200°C trong 20 phút, rắc muối tiêu, thêm hành lá. Ăn với bánh mì nướng giòn.\n\n🦴 XƯƠNG SỐNG:\nCham sao sướng nấu sắn - vinamón dân dã miền Bắc. Xương sống chặt khúc, hầm mềm với sắn tươi, nêm mắm muối.\n\n💡 BẢO QUẢN: Trần sơ xương qua nước sôi, rửa sạch, chia túi zip, cấp đông dùng dần được 3 tháng.',
      'category': 'Mẹo bếp',
      'readTime': '7 phút đọc',
      'emoji': '🦴',
    },
    {
      'title': 'Món xào - Nghệ thuật của lửa lớn và tốc độ',
      'summary':
          'Xào là kỹ thuật đòi hỏi lửa lớn, tốc độ nhanh. Bài viết chia sẻ bí quyết để xào ngon như đầu bếp chuyên nghiệp.',
      'content':
          '🔥 5 NGUYÊN TẮC VÀNG KHI XÀO:\n\n1. CHUẨN BỊ TRƯỚC MỌI THỨ (Mise en place)\nThái, ướp, pha sốt - tất cả phải sẵn sàng trước khi bật bếp. Khi xào không có thời gian chuẩn bị.\n\n2. CHẢO PHẢI NÓNG GIÀ\nĐặt chảo lên lửa lớn 2-3 phút. Nhỏ vài giọt nước - nếu nước bay hơi ngay tức thì là đạt. Sau đó mới cho dầu.\n\n3. KHÔNG XÀO QUÁ NHIỀU CÙNG LÚC\nMỗi lần xào chỉ nên cho 1 lớp mỏng thực phẩm. Quá nhiều sẽ ra nước → luộc chứ không phải xào.\n\n4. ĐẢO NHANH, DỨT KHOÁT\nDùng spatula lớn, đảo liên tục. Thực phẩm tiếp xúc chảo → bốc lên → tiếp xúc → bốc lên.\n\n5. THỊT RIÊNG, RAU RIÊNG\nXào thịt trước đến vừa chín → bỏ ra. Xào rau → gần chín bỏ thịt lại → đổ sốt → đảo 30 giây → bắc ra.\n\n🥘 TOP MÓN XÀO HAY:\n• Bò xào sa tế: Ướp bò + sa tế + sả + tỏi. Xào lửa cực lớn 2 phút.\n• Rau muống xào tỏi: Phi tỏi vàng → rau muống → lửa lớn 1 phút → nêm mắm đường.\n• Mì xào hải sản: Trụng mì, xào hải sản riêng, trộn lại cuối cùng.\n\n💡 BÍ MẬT ĐẦU BẾP: Ướp thịt với 1 muỗng cà phê bột bắp + 1 muỗng dầu → thịt sẽ mềm, nước xào sánh đẹp. Thêm chút rượu trắng khi xào tạo hương vị đặc biệt.',
      'category': 'Kỹ thuật',
      'readTime': '6 phút đọc',
      'emoji': '🔥',
    },
    {
      'title': 'Bánh kem - Từ cơ bản đến chuyên nghiệp tại nhà',
      'summary':
          'Hướng dẫn chi tiết từ A-Z cách làm bánh kem sinh nhật đẹp và ngon tại nhà.',
      'content':
          '🎂 BƯỚC 1: LÀM BÔNG LAN (SPONGE CAKE)\n\nNguyên liệu cho khuôn 20cm:\n• 4 quả trứng (tách lòng đỏ/trắng)\n• 80g đường (chia đôi)\n• 80g bột mì rây mịn\n• 40ml dầu ăn\n• 40ml sữa tươi\n• 1/4 tsp vani, 1/4 tsp cream of tartar\n\nCách làm:\n1. Trộn lòng đỏ + 40g đường + dầu + sữa + vani → mịn\n2. Rây bột mì vào → trộn nhẹ tay theo 1 chiều\n3. Đánh lòng trắng + cream of tartar + 40g đường → bông cứng\n4. Trộn 1/3 lòng trắng vào hỗn hợp lòng đỏ → trộn đều\n5. Đổ ngược lại phần lòng trắng còn lại → fold nhẹ nhàng\n6. Đổ vào khuôn → nướng 160°C, 45-50 phút\n7. Lật úp bánh khi ra lò, để nguội hoàn toàn\n\n🍰 BƯỚC 2: LÀM KEM PHỦ\n• 400ml whipping cream 35% béo (giữ lạnh)\n• 40g đường bột\n• Đánh ở tốc độ trung bình → kem bông cứng vừa\n• Chia 3 phần: 1 phủ giữa, 1 phủ ngoài, 1 trang trí\n\n🎨 BƯỚC 3: TRANG TRÍ\n• Cắt bánh làm 2-3 lớp\n• Quét syrup (đường + nước 1:1) lên mặt bánh\n• Phết kem + trái cây giữa các lớp\n• Phủ kem toàn bộ bằng dao palette\n• Trang trí: dâu tây, việt quất, kiwi, socola\n\n💡 LƯU Ý QUAN TRỌNG: Không mở lò 25 phút đầu. Dụng cụ đánh kem phải sạch, không dính dầu mỡ.',
      'category': 'Tráng miệng',
      'readTime': '10 phút đọc',
      'emoji': '🎂',
    },
    {
      'title': 'Đồ uống mùa hè - 8 công thức giải nhiệt',
      'summary':
          'Tổng hợp 8 công thức đồ uống mùa hè dễ làm tại nhà, từ trà đến sinh tố.',
      'content':
          '🧊 1. TRÀ ĐÀO CAM SẢ:\n• 2 quả đào ngâm, 1 quả cam, 3 cây sả đập dập\n• Nấu sả + đường → syrup, hãm trà Lipton 5 phút\n• Trộn tất cả + đá viên\n\n🥤 2. SINH TỐ BƠ SỮA DỪA:\n• 1 quả bơ chín, 100ml sữa dừa, sữa đặc, đá\n• Xay nhuyễn 30 giây, rắc dừa nạo lên trên\n\n🍋 3. CHANH MUỐI SODA:\n• 2 quả chanh muối ngâm 1 tháng\n• Đập dập + 2 muỗng đường + đá + soda\n\n🫧 4. MATCHA LATTE ĐÁ:\n• 3g matcha Nhật + 30ml nước 80°C → đánh tan\n• 200ml sữa tươi + đá + matcha\n\n🍑 5. SMOOTHIE XOÀI:\n• 1 quả xoài cắt lắc, sữa chua, mật ong, đá\n\n☕ 6. CAFE MUỐI:\n• Cafe phin đậm, kem cheese + muối đánh bông phủ lên\n\n🫐 7. SODA VIỆT QUẤT:\n• Việt quất dầm nhẹ + syrup đường + soda + đá + lá mint\n\n🧃 8. NƯỚC ÉP CẦN TÂY TÁO:\n• 3 cây cần tây + 1 quả táo + 1/2 chanh + mật ong\n\n💡 MẸO: Làm đá viên từ trà hoặc cafe để đồ uống không bị nhạt. Dùng ly thủy tinh 2 lớp giữ lạnh lâu hơn.',
      'category': 'Đồ uống',
      'readTime': '7 phút đọc',
      'emoji': '🥤',
    },
    {
      'title': 'Lẩu Việt Nam - Từ Bắc vào Nam',
      'summary':
          'Khám phá sự đa dạng của lẩu Việt Nam qua các vùng miền, từ lẩu riêu cua Bắc đến lẩu mắm miền Tây.',
      'content':
          '🫕 MIỀN BẮC:\n\n1. Lẩu riêu cua:\nGạch cua đồng, cà chua, dấm bỗng, rau muống, đậu phụ rán. Nước dùng chua thanh, đậm đà. Ăn với bún.\n\n2. Lẩu bò nhúng dấm:\nBò thái lát mỏng, dấm bỗng + mẻ, hành tây, rau sống phong phú. Nước chấm: mắm tôm + chanh + ớt.\n\n🫕 MIỀN TRUNG:\n\n3. Lẩu Thái:\nSả, lá chanh, riềng, ớt hiểm + nước cốt dừa. Hải sản tươi sống: tôm, mực, cá, nghêu. Cay nồng, thơm lừng.\n\n4. Lẩu cá kèo:\nCá kèo sống bơi trong nồi lẩu lá giang. Rau đắng, bông súng, rau muống. Chấm nước mắm me.\n\n🫕 MIỀN NAM:\n\n5. Lẩu mắm:\nMắm cá linh / cá sặc nấu sôi, lọc lấy nước. Thêm sả, ớt, đường. Nhúng: cá, tôm, mực, thịt ba chỉ, rau. Ăn với bún.\n\n6. Lẩu dê:\nThịt dê hầm mềm, nước dùng sữa dê + thuốc bắc. Ăn với rau mùi tàu, hành lá.\n\n💡 TIPS CHUNG:\n• Chuẩn bị nước chấm riêng cho từng loại lẩu\n• Nhúng rau trước, thịt sau • Không đun sôi quá lâu làm nước đục\n• Thêm nấm và đậu hũ để nước ngọt hơn',
      'category': 'Món chính',
      'readTime': '8 phút đọc',
      'emoji': '🫕',
    },
    {
      'title': 'Nghệ thuật pha nước chấm - Linh hồn ẩm thực Việt',
      'summary':
          'Nước chấm quyết định 50% hương vị món ăn Việt. Học cách pha 10 loại nước chấm kinh điển.',
      'content':
          '🥣 1. NƯỚC MẮM CHUA NGỌT (dùng cho: gỏi cuốn, bánh xèo):\n1 muỗng nước mắm + 1 muỗng đường + 1 muỗng nước cốt chanh + 2 muỗng nước ấm + tỏi ớt băm.\n\n🥣 2. NƯỚC MẮM MẶN (dùng cho: cơm tấm, thịt luộc):\nNước mắm nguyên chất + ớt xắt lát + vắt chanh.\n\n🥣 3. NƯỚC MẮM GỪNG (dùng cho: gà luộc, vịt luộc):\nNước mắm + đường + gừng băm nhuyễn + chanh + ớt.\n\n🥣 4. MẮM TÔM (dùng cho: bún đậu, lẩu riêu):\nMắm tôm + chanh + đường + ớt + vài giọt rượu trắng. Đánh sủi bọt.\n\n🥣 5. TƯƠNG ĐEN (dùng cho: phở, mì quảng):\nTương đen + tương ớt Sriracha + nước cốt chanh.\n\n🥣 6. SA TẾ (dùng cho: lẩu, bò nướng):\nỚt bột + sả băm + tỏi + dầu ăn → phi thơm. Thêm đường, muối.\n\n🥣 7. MUỐI TIÊU CHANH (dùng cho: hải sản, gà):\nMuối + tiêu xay + nước cốt chanh. Đơn giản mà tuyệt vời.\n\n🥣 8. NƯỚC MẮM ME (dùng cho: cá chiên, cá nướng):\nMe chín → ngâm nước → lọc. Thêm đường + nước mắm + tỏi ớt.\n\n💡 QUY TẮC VÀNG: Chua - Ngọt - Mặn - Cay phải cân bằng. Nếm thử và điều chỉnh theo khẩu vị.',
      'category': 'Kỹ thuật',
      'readTime': '6 phút đọc',
      'emoji': '🥣',
    },
    {
      'title': 'Cơm Việt Nam - 12 kiểu cơm bạn nên biết',
      'summary':
          'Từ cơm tấm Sài Gòn đến cơm lam Tây Bắc, khám phá sự đa dạng của cơm Việt.',
      'content':
          '🍚 1. CƠM TẤM SÀI GÒN:\nGạo tấm nấu dẻo, sườn nướng than, bì, chả, trứng ốp la. Mỡ hành, nước mắm chua ngọt.\n\n🍚 2. CƠM CHIÊN DƯƠNG CHÂU:\nCơm nguội rang với trứng, lạp xưởng, tôm, đậu, cà rốt. Lửa lớn, đảo liên tục.\n\n🍚 3. CƠM GÀ HỘI AN:\nGạo rang với nghệ + nước luộc gà. Gà xé sợi, rau sống, hành phi, nước mắm gừng.\n\n🍚 4. CƠM LAM TÂY BẮC:\nGạo nếp nhồi vào ống tre tươi, nướng trên than hồng. Ăn kèm thịt nướng.\n\n🍚 5. CƠM CHÁY NINH BÌNH:\nCơm dẻo ép mỏng, phơi khô, chiên giòn. Rưới thịt dê xào sốt.\n\n🍚 6. CƠM HẾN:\nCơm nguội trộn hến xào, rau sống, đậu phộng rang, ớt, mắm ruốc. Đặc sản Huế.\n\n🍚 7. XÔI:\nXôi xéo (đỗ xanh + hành phi), xôi gấc (đỏ cam đẹp mắt), xôi lá cẩm (tím).\n\n🍚 8-12: Cơm niêu, cơm rang muối, cơm trộn Hàn Quốc fusion, cơm cuộn, cơm bento Nhật-Việt.\n\n💡 MẸO NẤU CƠM NGON: Vo gạo nhẹ 2 lần, nước vừa đủ (đo bằng đốt ngón tay). Sau khi cơm chín, để 5 phút rồi mới xới.',
      'category': 'Món chính',
      'readTime': '7 phút đọc',
      'emoji': '🍚',
    },
    {
      'title': 'Salad Việt fusion - Món gỏi hiện đại',
      'summary':
          'Biến tấu món gỏi truyền thống thành salad hiện đại, đẹp mắt và bổ dưỡng.',
      'content':
          '🥗 1. GỎI GÀ BẮP CẢI:\nBắp cải thái sợi + gà luộc xé + rau răm + đậu phộng + hành phi. Trộn nước mắm chua ngọt. Đơn giản, thanh mát.\n\n🥗 2. GỎI CUỐN TÔM THỊT:\nBánh tráng + rau sống + bún + tôm luộc + thịt ba chỉ. Chấm tương đậu phộng hoặc mắm nêm.\n\n🥗 3. NỘM HOA CHUỐI:\nHoa chuối thái mỏng ngâm chanh. Trộn tai heo, tôm, rau thơm, đậu phộng. Mắm chua ngọt.\n\n🥗 4. SALAD BƠ TÔM (FUSION):\nBơ cắt lát + tôm nướng + rau rocket + cherry tomato + mè rang. Sốt: dầu olive + chanh + mật ong + muối.\n\n🥗 5. GỎI XÀI XANH HẢI SẢN:\nXoài xanh bào sợi + mực luộc + tôm + rau húng + đậu phộng. Nước mắm chua ngọt cay.\n\n💡 BÍ QUYẾT GỎI NGON:\n• Rau và trái cây phải giòn, tươi\n• Ngâm nước đá sau khi thái để giữ giòn\n• Trộn nước chấm ngay trước khi ăn\n• Đậu phộng và hành phi rắc cuối cùng',
      'category': 'Salad',
      'readTime': '5 phút đọc',
      'emoji': '🥗',
    },
    {
      'title': 'Bí quyết chiên giòn - Không ngấm dầu',
      'summary':
          'Học kỹ thuật chiên giòn rụm mà không bị ngấm dầu, áp dụng cho mọi món chiên.',
      'content':
          '🍗 NGUYÊN TẮC CHIÊN GIÒN:\n\n1. NHIỆT ĐỘ DẦU: 170-180°C là lý tưởng.\nCách test: Thả 1 mẩu bột vào dầu - nếu nổi lên ngay và sủi bọt đều = đạt.\n\n2. THẤM KHÔ THỰC PHẨM:\nDùng giấy thấm lau khô hoàn toàn trước khi cho vào bột. Nước = kẻ thù của giòn.\n\n3. BỘT CHIÊN GIÒN HOÀN HẢO:\n• Công thức 1: Bột mì + bột bắp (tỉ lệ 2:1) + nước đá\n• Công thức 2: Bột chiên giòn + bột gạo + bột nghệ\n• Công thức 3: Bột tempura Nhật (nhẹ, mỏng, giòn tan)\n\n4. CHIÊN 2 LẦN (Double-fry):\n• Lần 1: 160°C trong 5-6 phút → chín bên trong\n• Vớt ra để 5 phút\n• Lần 2: 190°C trong 2-3 phút → giòn rụm bên ngoài\n\n5. SAU KHI CHIÊN:\nĐặt lên giấy thấm dầu NGAY. Rắc muối khi còn nóng.\n\n🍤 ÁP DỤNG:\n• Gà chiên giòn: Ướp mắm + tỏi + tiêu → bọc bột → chiên 2 lần\n• Tôm tempura: Bột tempura + nước đá lạnh → nhúng tôm → chiên 180°C\n• Cá chiên xù: Bọc bột mì → trứng → bột xù → chiên vàng\n• Đậu hũ chiên giòn: Ép nước → cắt miếng → bọc bột bắp mỏng → chiên\n\n💡 MẸO PRO: Thêm 1 muỗng vodka vào bột chiên (cồn bay hơi nhanh → giòn hơn, không ngấm dầu).',
      'category': 'Kỹ thuật',
      'readTime': '8 phút đọc',
      'emoji': '🍗',
    },
    {
      'title': 'Gia vị Việt Nam - Hướng dẫn toàn diện',
      'summary':
          'Tìm hiểu về các loại gia vị đặc trưng trong ẩm thực Việt và cách sử dụng chúng đúng cách.',
      'content':
          '🌶️ GIA VỊ TƯƠI:\n\n• Sả: Đập dập, thái lát. Dùng cho: lẩu, xào, nướng, ướp thịt.\n• Gừng: Giã nhỏ hoặc thái sợi. Dùng cho: nước dùng, gà luộc, cá kho.\n• Tỏi: Băm, phi vàng. Nền tảng của hầu hết món xào.\n• Hành tím: Phi giòn hoặc xào. Thơm ngọt tự nhiên.\n• Riềng: Giã nhỏ. Đặc trưng cho bún bò, lẩu Thái.\n• Lá chanh: Thái sợi mỏng. Dùng cho: gỏi, lẩu, nướng.\n\n🫙 GIA VỊ KHÔ:\n\n• Hoa hồi: Dùng cho phở, thịt kho tàu (2-3 cánh/nồi)\n• Quế: Dùng cho phở, nước dùng (1 thanh nhỏ)\n• Thảo quả: Nướng thơm, dùng cho phở, lẩu\n• Tiêu: đen (thơm mạnh), trắng (cay nhẹ), xanh (tươi mát)\n• Nghệ: Tạo màu vàng, dùng cho cơm gà, cá kho\n\n🫗 NƯỚC CHẤM & SỐT:\n\n• Nước mắm: Chọn loại nhĩ (cốt đầu) cho nước chấm. Loại thường cho nấu ăn.\n• Dầu hào: Tạo vị ngọt đậm cho món xào.\n• Tương ớt Sriracha: Đa năng, dùng cho mọi món.\n\n💡 LƯU TRỮ: Gia vị tươi bọc giấy ướt + túi zip → tủ lạnh 1-2 tuần. Gia vị khô đựng hũ kín → nơi khô ráo.',
      'category': 'Mẹo bếp',
      'readTime': '7 phút đọc',
      'emoji': '🌶️',
    },
    {
      'title': 'Bữa sáng Việt Nam - 15 món không thể bỏ qua',
      'summary':
          'Từ phở sáng, bánh mì đến xôi - khám phá văn hóa ăn sáng phong phú của người Việt.',
      'content':
          '🌅 BỮA SÁNG MIỀN BẮC:\n1. Phở bò/gà - Vua bữa sáng\n2. Bún chả - Than hồng, thịt nướng thơm lừng\n3. Xôi xéo - Đỗ xanh + hành phi\n4. Bánh cuốn - Mỏng tang, nhân thịt\n5. Cháo sườn - Nóng hổi, bổ dưỡng\n\n🌅 BỮA SÁNG MIỀN TRUNG:\n6. Bánh mì - Ổ bánh giòn, nhân phong phú\n7. Mì Quảng - Sợi mì vàng, nước sốt đậm đà\n8. Bánh bèo, bánh nậm, bánh lọc - Bộ ba xứ Huế\n9. Bún bò Huế - Cay nồng đặc trưng\n10. Cơm hến - Cơm nguội trộn hến, rau sống\n\n🌅 BỮA SÁNG MIỀN NAM:\n11. Hủ tiếu Nam Vang - Nước dùng thanh\n12. Bánh canh cua - Sợi bánh dày, gạch cua\n13. Cơm tấm sáng - Sườn nướng, mỡ hành\n14. Bánh tráng trộn - Ăn vặt buổi sáng\n15. Cháo lòng - Đậm đà gia vị\n\n💡 VĂN HÓA ĂN SÁNG: Người Việt thường ăn sáng bên ngoài, ở các quán vỉa hè. Đây là nét văn hóa ẩm thực đặc sắc.',
      'category': 'Văn hóa',
      'readTime': '6 phút đọc',
      'emoji': '🌅',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            floating: true,
            automaticallyImplyLeading: false,
            title: const Row(
              children: [
                Icon(Icons.newspaper, size: 24, color: Color(0xFF2E7D32)),
                SizedBox(width: 10),
                Text("Tin tức Ẩm thực"),
              ],
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: isDark
                        ? [const Color(0xFF1B5E20), const Color(0xFF004D40)]
                        : [const Color(0xFF2E7D32), const Color(0xFF00897B)],
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF2E7D32).withOpacity(0.2),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    const Text(
                      "📰 Góc Ẩm Thực",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "Kiến thức nấu ăn, mẹo vặt và công thức hay",
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.8),
                        fontSize: 13,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "${_newsArticles.length} bài viết",
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.6),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) => _buildArticleCard(
                context,
                _newsArticles[index],
                index,
                isDark,
              ),
              childCount: _newsArticles.length,
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 20)),
        ],
      ),
    );
  }

  Widget _buildArticleCard(
    BuildContext context,
    Map<String, String> article,
    int index,
    bool isDark,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: InkWell(
        onTap: () => _showArticleDetail(context, article),
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF2C2C2C) : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isDark
                  ? Colors.white.withOpacity(0.06)
                  : Colors.grey.shade200,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(article['emoji']!, style: const TextStyle(fontSize: 28)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          article['title']!,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                            height: 1.3,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFF2E7D32).withOpacity(0.1),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                article['category']!,
                                style: const TextStyle(
                                  color: Color(0xFF2E7D32),
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Icon(
                              Icons.schedule,
                              size: 13,
                              color: Colors.grey.shade500,
                            ),
                            const SizedBox(width: 3),
                            Text(
                              article['readTime']!,
                              style: TextStyle(
                                color: Colors.grey.shade500,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.arrow_forward_ios,
                    size: 14,
                    color: Colors.grey.shade400,
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                article['summary']!,
                style: TextStyle(
                  color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
                  fontSize: 13,
                  height: 1.4,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showArticleDetail(BuildContext context, Map<String, String> article) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Scaffold(
          appBar: AppBar(
            title: Text(
              article['category']!,
              style: const TextStyle(fontSize: 16),
            ),
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2E7D32).withOpacity(0.08),
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      article['emoji']!,
                      style: const TextStyle(fontSize: 50),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  article['title']!,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    height: 1.2,
                    letterSpacing: -0.3,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2E7D32).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.category_outlined,
                            size: 14,
                            color: Color(0xFF2E7D32),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            article['category']!,
                            style: const TextStyle(
                              color: Color(0xFF2E7D32),
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF00897B).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.schedule,
                            size: 14,
                            color: Color(0xFF00897B),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            article['readTime']!,
                            style: const TextStyle(
                              color: Color(0xFF00897B),
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Container(
                  height: 1,
                  color: isDark
                      ? Colors.white.withOpacity(0.08)
                      : Colors.grey.shade200,
                ),
                const SizedBox(height: 20),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: isDark
                        ? const Color(0xFF2C2C2C)
                        : Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: isDark
                          ? Colors.white.withOpacity(0.06)
                          : Colors.grey.shade200,
                    ),
                  ),
                  child: Text(
                    article['content']!,
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.7,
                      color: isDark
                          ? Colors.grey.shade300
                          : Colors.grey.shade700,
                    ),
                  ),
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
