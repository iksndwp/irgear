import '../models/product.dart';

final List<Product> dummyProducts = [
  Product(
    id: 'k1',
    name: 'Furycube F75s',
    category: 'Keyboard',
    price: 1250000,
    imageUrl: 'assets/images/keyboard/furycube_f75s_black.jpg',
    sold: 46,
    galleryImages: [
      'assets/images/keyboard/furycube_f75s_silver.webp',
    ],
    availableColors: ['Black', 'Silver'],
    description:
    'Mechanical keyboard 75% layout dengan switch hot-swappable, aluminum frame, dan wireless connectivity. Cocok untuk gaming dan productivity.',
    specifications: {
      'Layout': '75% (84 keys)',
      'Switch': 'Hot-swappable',
      'Connectivity': 'Wireless / Wired',
      'Battery': '4000mAh',
      'Material': 'Aluminum',
      'RGB': 'Per-key RGB',
    },
    reviews: [
      {
        'name': 'Andi',
        'rating': 5,
        'comment': 'Build quality mantap, berat dan solid.',
      },
      {
        'name': 'Rizky',
        'rating': 4,
        'comment': 'Keyboard enak dipakai, tapi agak berat.',
      },
    ],
  ),
  Product(
    id: 'k2',
    name: 'Keychron K Pro',
    category: 'Keyboard',
    price: 1750000,
    imageUrl: 'assets/images/keyboard/keychron_k_pro_1.webp',
    sold:3,
    galleryImages: [
      'assets/images/keyboard/keychron_k_pro_2.webp',
    ],
    availableColors: ['Black/Grey'],
    description:
    'Keyboard wireless compact dengan support QMK/VIA untuk kustomisasi total. Build quality solid dengan typing feel premium yang cocok untuk Mac maupun Windows.',
    specifications: {
      'Layout': '65% (68 keys)',
      'Switch': 'Keychron K Pro Mechanical',
      'Connectivity': 'Bluetooth 5.1 / Wired Type-C',
      'Battery': '4000mAh',
      'Material': 'ABS + Aluminum Frame',
      'Weight': '0.8kg',
      'RGB': 'South-facing RGB',
      'Software': 'QMK/VIA Support',
    },
    reviews: [
      {
        'name': 'Bagas',
        'rating': 5,
        'comment': 'Gokil sih, setting keymap pake VIA gampang banget!',
      },
      {
        'name': 'Fajar',
        'rating': 4,
        'comment': 'Barang oke, sayang pengirimannya rada lama.',
      },
    ],
  ),
  Product(
    id: 'k3',
    name: 'Royal Kludge RK84',
    category: 'Keyboard',
    price: 980000,
    imageUrl: 'assets/images/keyboard/royal_kludge_rk84_black.jpg',
    sold:2,
    galleryImages: [
      'assets/images/keyboard/royal_kludge_rk84_white.webp',
    ],
    availableColors: ['Black', 'White'],
    description:
    'Keyboard 75% paling worth it dengan 3 mode koneksi. Memiliki frame yang bisa dilepas pasang (shroud) untuk tampilan floating atau classic.',
    specifications: {
      'Layout': '75% (84 keys)',
      'Switch': 'RK Mechanical (Hot-swappable)',
      'Connectivity': '2.4G / Bluetooth 5.0 / Wired',
      'Battery': '3750mAh',
      'Material': 'Plastic ABS',
      'Weight': '0.9kg',
      'RGB': 'RGB Backlit',
      'Software': 'RK Software',
    },
    reviews: [
      {
        'name': 'Dika',
        'rating': 5,
        'comment': 'Buat harga segini fitur udah lengkap banget, parah.',
      },
    ],
  ),
  Product(
    id: 'k4',
    name: 'Akko World Tour Tokyo',
    category: 'Keyboard',
    price: 1850000,
    imageUrl: 'assets/images/keyboard/akko_world_tour_tokyo_1.jpg',
    sold:7,
    galleryImages: [
      'assets/images/keyboard/akko_world_tour_tokyo_2.jpg',
    ],
    availableColors: ['Pink/White'],
    description:
    'Desain ikonik bertema Tokyo dengan keycaps PBT Dye-Sub yang sangat berkualitas. Estetik banget buat setup meja yang cantik.',
    specifications: {
      'Layout': 'Full Size / TKL',
      'Switch': 'Akko CS Sakura',
      'Connectivity': 'Wired Type-C',
      'Battery': 'N/A',
      'Material': 'High-quality ABS',
      'Weight': '1.1kg',
      'RGB': 'N/A (Static Pink/White)',
      'Software': 'Akko Cloud Driver',
    },
    reviews: [
      {
        'name': 'Sisil',
        'rating': 5,
        'comment': 'Cantik parah! Keycaps-nya halus bgt di tangan.',
      },
    ],
  ),
  Product(
    id: 'k5',
    name: 'Akko 3068B Plus',
    category: 'Keyboard',
    price: 1650000,
    imageUrl: 'assets/images/keyboard/akko_3068b_plus_1.jpg',
    sold:1,
    galleryImages: [
      'assets/images/keyboard/akko_3068b_plus_2.jpg',
    ],
    availableColors: ['Black/Gold', 'Blue/White'],
    description:
    'Keyboard 65% yang sangat portable. Dilengkapi dengan Bossa Nova/Jelly switches yang sudah pre-lubed dari pabrik.',
    specifications: {
      'Layout': '65% (68 keys)',
      'Switch': 'Akko CS Jelly (Hot-swap)',
      'Connectivity': '2.4G / Bluetooth / Wired',
      'Battery': '1800mAh',
      'Material': 'BPT Keycaps + ABS Case',
      'Weight': '0.7kg',
      'RGB': 'RGB North-facing',
      'Software': 'Akko Cloud',
    },
    reviews: [
      {
        'name': 'Reno',
        'rating': 4,
        'comment': 'Ringkas, enak dibawa ke cafe buat kerja.',
      },
    ],
  ),
  Product(
    id: 'k6',
    name: 'Ducky One 3 Mini',
    category: 'Keyboard',
    price: 1690000,
    imageUrl: 'assets/images/keyboard/ducky_one_3_mini_1.webp',
    sold:0,
    galleryImages: [
      'assets/images/keyboard/ducky_one_3_mini_2.webp',
    ],
    availableColors: ['Daybreak', 'Yellow', 'Black'],
    description:
    'Menggunakan filosofi QUACK Mechanics untuk memberikan pengalaman mengetik terbaik di kelas keyboard 60%. Stabilizer-nya juara.',
    specifications: {
      'Layout': '60% (61 keys)',
      'Switch': 'Cherry MX (Hot-swappable)',
      'Connectivity': 'Wired Type-C',
      'Battery': 'N/A',
      'Material': 'PBT Double-shot',
      'Weight': '0.6kg',
      'RGB': 'Per-key RGB',
      'Software': 'Ducky RGB Software',
    },
    reviews: [
      {
        'name': 'Gani',
        'rating': 5,
        'comment': 'Stabilizer-nya nggak ada obat, silent parah.',
      },
    ],
  ),
  Product(
    id: 'k7',
    name: 'Glorious GMMK Pro',
    category: 'Keyboard',
    price: 2890000,
    imageUrl: 'assets/images/keyboard/glorious_gmmk_pro_1.jpg',
    sold:1,
    galleryImages: [
      'assets/images/keyboard/glorious_gmmk_pro_2.jpg',
      'assets/images/keyboard/glorious_gmmk_pro_3.jpg',
    ],
    availableColors: ['Black Slate', 'White Ice'],
    description:
    'Keyboard enthusiast-grade dengan Rotary Knob dan Gasket Mount. Build quality sangat berat dan kokoh dari full aluminum.',
    specifications: {
      'Layout': '75% with Knob',
      'Switch': 'Barebone (No Switch included)',
      'Connectivity': 'Wired Type-C',
      'Battery': 'N/A',
      'Material': 'CNC Aluminum Body',
      'Weight': '1.6kg',
      'RGB': 'Side-lit RGB + Per-key',
      'Software': 'Glorious Core / QMK / VIA',
    },
    reviews: [
      {
        'name': 'Kevin',
        'rating': 5,
        'comment': 'Berat bgt bisa buat nimpuk maling, tapi typing feel-nya mewah.',
      },
    ],
  ),
  Product(
    id: 'k8',
    name: 'Keychron K8 Pro',
    category: 'Keyboard',
    price: 2150000,
    imageUrl: 'assets/images/keyboard/keychron_k8_pro_1.webp',
    isDiscount: true,
    sold: 11,
    galleryImages: [
      'assets/images/keyboard/keychron_k8_pro_2.webp',
    ],
    availableColors: ['Black/Blue'],
    description:
    'Keyboard TKL pertama di dunia yang mendukung QMK/VIA secara wireless. Sangat nyaman untuk produktivitas harian.',
    specifications: {
      'Layout': 'TKL (87 keys)',
      'Switch': 'Gateron G Pro Mechanical',
      'Connectivity': 'Bluetooth 5.1 / Wired',
      'Battery': '4000mAh',
      'Material': 'Aluminum Frame',
      'Weight': '1.1kg',
      'RGB': 'South-facing RGB',
      'Software': 'QMK/VIA',
    },
    reviews: [
      {
        'name': 'Adit',
        'rating': 5,
        'comment': 'Cocok bgt buat setup Mac gw, mulus abis konesinya.',
      },
    ],
  ),
  Product(
    id: 'k9',
    name: 'Leopold FC750R',
    category: 'Keyboard',
    price: 2450000,
    imageUrl: 'assets/images/keyboard/leopold_fc750r_1.webp',
    sold:1,
    galleryImages: [
      'assets/images/keyboard/leopold_fc750r_2.webp',
      'assets/images/keyboard/leopold_fc750r_3.webp',
    ],
    availableColors: ['Navy', 'Ash Yellow', 'Black'],
    description:
    'Keyboard legendaris asal Korea Selatan. Tanpa RGB, tanpa software, murni mengejar kualitas typing feel dan PBT keycaps terbaik di dunia.',
    specifications: {
      'Layout': 'TKL (87 keys)',
      'Switch': 'Cherry MX',
      'Connectivity': 'Wired Only',
      'Battery': 'N/A',
      'Material': 'Premium PBT 1.5mm',
      'Weight': '1.0kg',
      'RGB': 'None',
      'Software': 'None',
    },
    reviews: [
      {
        'name': 'Sultan',
        'rating': 5,
        'comment': 'Ini baru keyboard beneran. Ga butuh lampu kelap-kelip buat jadi bagus.',
      },
    ],
  ),
  Product(
    id: 'k10',
    name: 'Varmilo VA87M',
    category: 'Keyboard',
    price: 2150000,
    imageUrl: 'assets/images/keyboard/varmilo_va87m_1.jpg',
    sold:7,
    galleryImages: [
      'assets/images/keyboard/varmilo_va87m_2.jpg',
    ],
    availableColors: ['Summit', 'Sea Melody', 'Sakura'],
    description:
    'Setiap unit adalah karya seni. Varmilo dikenal dengan desain casing dan keycaps tematik yang sangat mendetail.',
    specifications: {
      'Layout': 'TKL (87 keys)',
      'Switch': 'Varmilo EC / Cherry MX',
      'Connectivity': 'Wired USB',
      'Battery': 'N/A',
      'Material': 'High-density Polycarbonate',
      'Weight': '1.1kg',
      'RGB': 'White LED',
      'Software': 'None',
    },
    reviews: [
      {
        'name': 'Irfan',
        'rating': 5,
        'comment': 'Desain Sea Melody-nya cakep bgt asli, sayang kabelnya blm type-c.',
      },
    ],
  ),
// Kategori: Mouse
  Product(
    id: 'm1',
    name: 'VortexSeries Inno X2',
    category: 'Mouse',
    price: 650000,
    imageUrl: 'assets/images/mouse/vortexseries_inno_x2_1.jpg',
    sold: 43, // Populer karena brand lokal dan harga kompetitif
    galleryImages: [
      'assets/images/mouse/vortexseries_inno_x2_2.jpg',
      'assets/images/mouse/vortexseries_inno_x2_3.jpg',
    ],
    availableColors: ['Black', 'White'],
    description:
    'Mouse gaming wireless lokal paling fenomenal dengan sensor PAW3395. Bobotnya super ringan, cuma 54 gram, cocok banget buat main game FPS yang butuh flick cepat.',
    specifications: {
      'Sensor': 'Pixart PAW3395',
      'DPI': 'Up to 26.000 DPI',
      'Polling Rate': '1000Hz',
      'Switch': 'Huano Blue Shell Pink Dot',
      'Connectivity': 'Tri-mode (2.4G / BT / Wired)',
      'Weight': '54g',
      'Battery': '300mAh',
      'Feet': '100% Virgin PTFE',
    },
    reviews: [
      {
        'name': 'Budi',
        'rating': 5,
        'comment': 'Gokil sih brand lokal bisa bikin mouse se-ringan dan se-enak ini!',
      },
      {
        'name': 'Eko',
        'rating': 4,
        'comment': 'Sensornya presisi banget, no delay sama sekali.',
      },
    ],
  ),
  Product(
    id: 'm2',
    name: 'Logitech G Pro X Superlight',
    category: 'Mouse',
    price: 1890000,
    imageUrl: 'assets/images/mouse/logitech_g_pro_x_superlight_1.webp',
    sold: 35, // Standar pro player, banyak dicari meski mahal
    galleryImages: [
      'assets/images/mouse/logitech_g_pro_x_superlight_2.webp',
      'assets/images/mouse/logitech_g_pro_x_superlight_3.webp',
    ],
    availableColors: ['Black', 'White', 'Pink', 'Red'],
    description:
    'Mouse standar pro player di seluruh dunia. Didesain tanpa hambatan untuk performa esports tertinggi dengan sensor HERO 25K yang sangat efisien.',
    specifications: {
      'Sensor': 'HERO 25K',
      'DPI': '100 - 25.600 DPI',
      'Polling Rate': '1000Hz',
      'Switch': 'Mechanical Click',
      'Connectivity': 'LIGHTSPEED Wireless',
      'Weight': '< 63g',
      'Battery': 'Up to 70 hours',
      'Material': 'Add-on Grip Tape included',
    },
    reviews: [
      {
        'name': 'Taufik',
        'rating': 5,
        'comment': 'Mouse end-game gw. Ga bakal ganti lagi kayaknya.',
      },
    ],
  ),
  Product(
    id: 'm3',
    name: 'Razer DeathAdder V3',
    category: 'Mouse',
    price: 1450000,
    imageUrl: 'assets/images/mouse/razer_deathadder_V3_1.webp',
    sold: 22,
    galleryImages: [
      'assets/images/mouse/razer_deathadder_V3_2.jpg',
    ],
    availableColors: ['Black'],
    description:
    'Iterasi terbaru dari mouse paling ikonik sejagat raya. Bentuk ergonomis yang disempurnakan bareng atlet pro, sekarang jauh lebih ringan dan cepat.',
    specifications: {
      'Sensor': 'Focus Pro 30K Optical',
      'DPI': 'Up to 30.000 DPI',
      'Polling Rate': '8000Hz (HyperPolling)',
      'Switch': 'Optical Mouse Switches Gen-3',
      'Connectivity': 'Wired (Speedflex Cable)',
      'Weight': '59g',
      'Shape': 'Ergonomic (Right-handed)',
      'Surface': 'Smooth touch finish',
    },
    reviews: [
      {
        'name': 'Junaedi',
        'rating': 5,
        'comment': 'Ergonomisnya pas banget di tangan gede, nyaman parah buat nge-grind.',
      },
    ],
  ),
  Product(
    id: 'm4',
    name: 'Glorious Model O',
    category: 'Mouse',
    price: 790000,
    imageUrl: 'assets/images/mouse/gloriousm_model_o_1.jpg',
    sold: 38, // Populer karena estetika RGB dan desain honeycomb
    galleryImages: [
      'assets/images/mouse/gloriousm_model_o_2.jpg',
    ],
    availableColors: ['Matte Black', 'Matte White'],
    description:
    'Mouse dengan desain honeycomb (sarang lebah) yang memberikan airflow agar tangan tidak berkeringat saat sesi gaming intens.',
    specifications: {
      'Sensor': 'Pixart PMW-3360',
      'DPI': 'Up to 12.000 DPI',
      'Polling Rate': '1000Hz',
      'Switch': 'Omron Mechanical (20M)',
      'Connectivity': 'Wired (Ascended Cord)',
      'Weight': '67g',
      'RGB': '16.8 Million Color RGB',
      'Cable': 'Ultra Flexible Braided',
    },
    reviews: [
      {
        'name': 'Andre',
        'rating': 4,
        'comment': 'Lampunya cakep, cuma sela-sela lubangnya agak susah dibersihin kalau kena debu.',
      },
    ],
  ),
  Product(
    id: 'm5',
    name: 'SteelSeries Aerox 3 Wireless',
    category: 'Mouse',
    price: 1350000,
    imageUrl: 'assets/images/mouse/steelseries_aerox_3_wireless_1.webp',
    sold: 14,
    galleryImages: [
      'assets/images/mouse/steelseries_aerox_3_wireless_2.webp',
      'assets/images/mouse/steelseries_aerox_3_wireless_3.webp',
    ],
    availableColors: ['Onyx', 'Snow'],
    description:
    'Mouse ultra ringan pertama dengan rating IP54 (tahan air dan debu). Gak perlu takut lagi tumpahan air atau kotoran masuk ke dalam sirkuit mouse.',
    specifications: {
      'Sensor': 'TrueMove Air',
      'DPI': '18.000 DPI',
      'Polling Rate': '1000Hz',
      'Switch': 'Golden Micro IP54',
      'Connectivity': '2.4GHz / Bluetooth 5.0',
      'Weight': '68g',
      'Battery': 'Up to 200 hours',
      'Protection': 'AquaBarrier IP54 Rated',
    },
    reviews: [
      {
        'name': 'Dani',
        'rating': 5,
        'comment': 'Gokil, mouse lubang-lubang gini tapi tahan air. Aman deh!',
      },
    ],
  ),
  Product(
    id: 'm6',
    name: 'Logitech G502 X',
    category: 'Mouse',
    price: 1690000,
    imageUrl: 'assets/images/mouse/logitech_g502_x_1.webp',
    sold: 27,
    galleryImages: [
      'assets/images/mouse/logitech_g502_x_2.webp',
      'assets/images/mouse/logitech_g502_x_3.webp',
    ],
    availableColors: ['Black', 'White'],
    description:
    'Reinkarnasi dari mouse paling populer di dunia. Kini hadir dengan switch hybrid LIGHTFORCE yang menggabungkan kecepatan optik dan feel mekanik.',
    specifications: {
      'Sensor': 'HERO 25K',
      'DPI': 'Up to 25.600 DPI',
      'Switch': 'LIGHTFORCE Hybrid',
      'Connectivity': 'Wired',
      'Weight': '89g',
      'Buttons': '13 Programmable Controls',
      'Wheel': 'Dual-mode (Infinite scroll)',
      'PTFE': 'Low-friction feet',
    },
    reviews: [
      {
        'name': 'Satria',
        'rating': 5,
        'comment': 'Scroll wheel-nya nagih banget, bisa muter terus wkwk.',
      },
    ],
  ),
  Product(
    id: 'm7',
    name: 'Razer Viper Ultimate',
    category: 'Mouse',
    price: 1790000,
    imageUrl: 'assets/images/mouse/razer_viper_ultimate_1.jpg',
    sold: 19,
    galleryImages: [
      'assets/images/mouse/razer_viper_ultimate_2.jpg',
    ],
    availableColors: ['Black', 'Mercury', 'Quartz'],
    description:
    'Mouse ambidextrous sejati dengan teknologi wireless ultra cepat. Dilengkapi dengan Charging Dock yang estetik untuk ditaruh di meja.',
    specifications: {
      'Sensor': 'Focus+ 20K Optical',
      'DPI': '20.000 DPI',
      'Switch': 'Razer Optical Mouse Switch',
      'Connectivity': 'HyperSpeed Wireless',
      'Weight': '74g',
      'Battery': 'Up to 70 hours',
      'Buttons': '8 Programmable Buttons',
      'Dock': 'Razer Mouse Dock included',
    },
    reviews: [
      {
        'name': 'Yanto',
        'rating': 5,
        'comment': 'Dock charging-nya bikin setup rapi, gak perlu colok kabel tiap malam.',
      },
    ],
  ),
  Product(
    id: 'm8',
    name: 'Pulsar X2',
    category: 'Mouse',
    price: 1290000,
    imageUrl: 'assets/images/mouse/pulsar_x2_1.jpg',
    isDiscount: true,
    sold: 31, // Sangat populer di komunitas enthusiast
    galleryImages: [
      'assets/images/mouse/pulsar_x2_2.jpg',
    ],
    availableColors: ['Black', 'White', 'Red'],
    description:
    'Mouse dengan shape yang sangat dipuji oleh komunitas mouse enthusiast. Simpel, tanpa lubang, tapi sangat ringan dan balance.',
    specifications: {
      'Sensor': 'PAW3395',
      'DPI': '26.000 DPI',
      'Switch': 'Kailh GM 8.0',
      'Connectivity': '2.4GHz Wireless / Wired',
      'Weight': '52g',
      'Encoder': 'TTC Gold',
      'Battery': 'Up to 70 hours',
      'MCU': 'CompX CX52850',
    },
    reviews: [
      {
        'name': 'Husein',
        'rating': 5,
        'comment': 'Shape-nya juara buat claw grip, fix mouse ternyaman gw tahun ini.',
      },
    ],
  ),
  Product(
    id: 'm9',
    name: 'Zowie EC2-C',
    category: 'Mouse',
    price: 1190000,
    imageUrl: 'assets/images/mouse/zowie1_ec2.jpeg',
    sold: 12, // Produk niche untuk pemain kompetitif hardcore
    galleryImages: [
      'assets/images/mouse/zowie2_ec2.jpeg',
      'assets/images/mouse/zowie3_ec2.jpeg',
    ],
    availableColors: ['Matte Black'],
    description:
    'Legenda di kancah CS:GO dan Valorant. Zowie fokus pada kenyamanan tangan tanpa butuh software ribet. Plug and play, focus on the game.',
    specifications: {
      'Sensor': 'Pixart 3360',
      'DPI': '400 / 800 / 1600 / 3200',
      'Polling Rate': '125 / 500 / 1000Hz',
      'Connectivity': 'Wired (Paracord cable)',
      'Weight': '73g (Without cable)',
      'Shape': 'Ergonomic Right-handed',
      'Size': 'Medium',
      'Design': 'Driverless (Plug & Play)',
    },
    reviews: [
      {
        'name': 'Dimas',
        'rating': 5,
        'comment': 'Emang bener kata orang, Zowie itu soal kenyamanan. Aim jadi makin pede.',
      },
    ],
  ),
  Product(
    id: 'm10',
    name: 'Cooler Master MM712',
    category: 'Mouse',
    price: 890000,
    imageUrl: 'assets/images/mouse/cooler_master_mm712_1.webp',
    sold: 24,
    galleryImages: [
      'assets/images/mouse/cooler_master_mm712_2.webp',
    ],
    availableColors: ['Black', 'White'],
    description:
    'Evolusi dari MM711 yang legendaris. Kini hadir tanpa lubang tapi tetap menjaga bobot di bawah 60 gram. Build quality jauh lebih solid.',
    specifications: {
      'Sensor': 'PixArt Optical Sensor',
      'DPI': 'Up to 19.000 DPI',
      'Switch': 'Optical Switches (70M)',
      'Connectivity': '2.4GHz / BT 5.1 / Wired',
      'Weight': '58g',
      'Battery': '500mAh',
      'Material': 'Plastic / Rubber',
      'RGB': 'Logo only (Customizable)',
    },
    reviews: [
      {
        'name': 'Rifky',
        'rating': 4,
        'comment': 'Mouse enteng tapi gak berasa kopong, mantap Cooler Master!',
      },
    ],
  ),
// Kategori: Audio
  Product(
    id: 'a1',
    name: '7Hz Salnotes Zero',
    category: 'Audio',
    price: 380000,
    imageUrl: 'assets/images/audio/7hz_salnotes_zero_1.webp',
    sold: 28, // Sangat laku karena raja IEM budget
    galleryImages: [
      'assets/images/audio/7hz_salnotes_zero_2.jpg',
    ],
    availableColors: ['Black', 'Blue', 'White'],
    description:
    'IEM budget legendaris hasil kolaborasi dengan Crinacle. Menawarkan tuning yang netral dan balance, cocok banget buat yang baru mau masuk ke dunia audiophile tanpa bikin kantong jebol.',
    specifications: {
      'Driver': '10mm Dynamic Driver',
      'Impedance': '32 Ohm',
      'Sensitivity': '108dB/V@1kHz',
      'Frequency Response': '10Hz - 20kHz',
      'Cable': 'Detachable 0.78mm 2-pin',
    },
    reviews: [
      {
        'name': 'Budi Kopling',
        'rating': 5,
        'comment': 'Gila sih, harga segini suaranya jernih parah. Bass-nya pas gak lebay.',
      },
      {
        'name': 'Siska',
        'rating': 4,
        'comment': 'Kabelnya agak kaku dikit, tapi suaranya emang juara di kelasnya.',
      },
    ],
  ),

  Product(
    id: 'a2',
    name: 'Audio Technica ATH-M50x',
    category: 'Audio',
    price: 2450000,
    imageUrl: 'assets/images/audio/audio_technica_ath_m50x_1.webp',
    sold: 15, // Produk standar pro, stabil tapi segmented
    galleryImages: [
      'assets/images/audio/audio_technica_ath_m50x_2.webp',
    ],
    availableColors: ['Black', 'White'],
    description:
    'Headphone monitoring standar industri yang digunakan oleh pro engineer dan podcaster di seluruh dunia. Suara jujur dan detail banget.',
    specifications: {
      'Type': 'Closed-back Dynamic',
      'Driver Diameter': '45 mm',
      'Magnet': 'Neodymium',
      'Frequency Response': '15 - 28,000 Hz',
      'Maximum Input Power': '1,600 mW at 1 kHz',
    },
    reviews: [
      {
        'name': 'Gerry',
        'rating': 5,
        'comment': 'Buat monitoring asik parah, detail instrumen kedengeran semua.',
      },
      {
        'name': 'Andika',
        'rating': 4,
        'comment': 'Enak banget, tapi kalau dipake kelamaan agak panas di telinga.',
      },
    ],
  ),

  Product(
    id: 'a3',
    name: 'HyperX Cloud II',
    category: 'Audio',
    price: 1250000,
    imageUrl: 'assets/images/audio/hyperx_cloud_II_1.jpg',
    sold: 39, // Gaming headset paling populer sepanjang masa
    galleryImages: [
      'assets/images/audio/hyperx_cloud_II_2.jpg',
    ],
    availableColors: ['Red', 'Gunmetal'],
    description:
    'Headset gaming paling nyaman dengan frame aluminum yang kokoh. Dilengkapi dengan virtual 7.1 surround sound untuk posisi lawan yang lebih akurat.',
    specifications: {
      'Driver': 'Dynamic 53mm',
      'Type': 'Circumaural, Closed back',
      'Connection': 'Wired 3.5mm / USB soundcard',
      'Microphone': 'Detachable Noise-cancelling',
      'Frame': 'Aluminum',
    },
    reviews: [
      {
        'name': 'Rian Gaming',
        'rating': 5,
        'comment': 'Step kaki musuh kedengeran jelas banget, auto win main CS!',
      },
      {
        'name': 'Fajar',
        'rating': 5,
        'comment': 'Earcup-nya empuk pol, dipake begadang mabar gak bikin sakit.',
      },
    ],
  ),

  Product(
    id: 'a4',
    name: 'Logitech G733 Lightspeed',
    category: 'Audio',
    price: 1650000,
    imageUrl: 'assets/images/audio/logitech_g733_lightspeed_1.jpg',
    sold: 21,
    galleryImages: [
      'assets/images/audio/logitech_g733_lightspeed_2.jpg',
    ],
    availableColors: ['Black', 'White', 'Blue', 'Lilac'],
    description:
    'Headset wireless yang stylish dan super ringan. Menggunakan teknologi LIGHTSPEED wireless untuk latency yang sangat rendah saat gaming.',
    specifications: {
      'Driver': 'PRO-G 40 mm',
      'Weight': '278 g',
      'Battery Life': 'Up to 29 hours',
      'Wireless Range': '20 meters',
      'Lighting': 'Front-facing RGB',
    },
    reviews: [
      {
        'name': 'Indra',
        'rating': 4,
        'comment': 'Enteng banget berasa gak pake headset. Warna lilanc-nya cakep!',
      },
      {
        'name': 'Dimas',
        'rating': 5,
        'comment': 'Wireless-nya stabil banget, gak ada delay sama sekali.',
      },
    ],
  ),

  Product(
    id: 'a5',
    name: 'Moondrop Aria 2 RED',
    category: 'Audio',
    price: 1490000,
    imageUrl: 'assets/images/audio/moondrop_aria_2_red_1.webp',
    sold: 67,
    galleryImages: [
      'assets/images/audio/moondrop_aria_2_red_2.webp',
    ],
    availableColors: ['Red'],
    description:
    'Versi spesial dari Aria dengan tuning yang lebih refined. Body metal yang solid dengan desain estetik khas Moondrop.',
    specifications: {
      'Driver': '10mm Dynamic Driver',
      'Diaphragm': 'Ti-coated Dome',
      'Impedance': '33 Ohm',
      'Cable': 'Silver-plated Copper',
      'Connector': '0.78mm 2-pin',
    },
    reviews: [
      {
        'name': 'Bayu',
        'rating': 5,
        'comment': 'Cakep parah warnanya! Suaranya juga lebih bertekstur dibanding Aria lama.',
      },
      {
        'name': 'Putri',
        'rating': 4,
        'comment': 'Vokalnya bening banget, enak buat dengerin lagu-lagu akustik.',
      },
    ],
  ),

  Product(
    id: 'a6',
    name: 'Moondrop Chu II DSP',
    category: 'Audio',
    price: 450000,
    imageUrl: 'assets/images/audio/moondrop_chu_II_dsp_1.webp',
    sold: 41, // Sangat praktis karena USB-C, laku keras di pengguna HP
    galleryImages: [
      'assets/images/audio/moondrop_chu_II_dsp_2.webp',
    ],
    availableColors: ['Black'],
    description:
    'IEM entry-level dengan konektor USB-C yang sudah build-in DSP chip. Gak perlu DAC tambahan lagi buat dapet suara berkualitas.',
    specifications: {
      'Driver': '10mm High-performance Dynamic',
      'Connector': 'USB Type-C',
      'Material': 'Zinc Alloy Casting',
      'Cable': 'Interchangeable 0.78mm',
      'DSP': 'Integrated Digital Signal Processing',
    },
    reviews: [
      {
        'name': 'Doni',
        'rating': 5,
        'comment': 'Colok langsung ke HP suaranya udah mantap. Gak ribet bawa dongle.',
      },
      {
        'name': 'Eko',
        'rating': 4,
        'comment': 'Housing-nya agak berat karena metal, tapi build quality-nya solid abis.',
      },
    ],
  ),

  Product(
    id: 'a7',
    name: 'Sony WH-1000XM5',
    category: 'Audio',
    price: 5490000,
    imageUrl: 'assets/images/audio/sony_wh-1000xm5_1.png',
    sold: 8, // Harga premium, penjualan lebih sedikit tapi mewah
    galleryImages: [
      'assets/images/audio/sony_wh-1000xm5_2.png',
    ],
    availableColors: ['Black', 'Silver', 'Midnight Blue'],
    description:
    'Raja Noise Cancelling. Headphone premium dengan peredam bising terbaik di kelasnya dan kualitas mic yang sangat jernih untuk meeting.',
    specifications: {
      'Driver': '30mm Carbon Fiber',
      'Noise Cancelling': 'Auto NC Optimizer',
      'Bluetooth': 'v5.2 (LDAC supported)',
      'Battery Life': '30 hours (ANC on)',
      'Charging': 'USB-PD fast charge',
    },
    reviews: [
      {
        'name': 'Kevin',
        'rating': 5,
        'comment': 'ANC-nya ngeri, suara mesin pesawat langsung ilang total.',
      },
      {
        'name': 'Maya',
        'rating': 5,
        'comment': 'Mahal sih, tapi worth it banget buat yang sering kerja di cafe.',
      },
    ],
  ),

  Product(
    id: 'a8',
    name: 'SteelSeries Arctis Nova 7',
    category: 'Audio',
    price: 2850000,
    imageUrl: 'assets/images/audio/steelseries_arctis_nova_7_1.jpg',
    sold: 12,
    galleryImages: [
      'assets/images/audio/steelseries_arctis_nova_7_2.jpg',
    ],
    availableColors: ['Black', 'White'],
    description:
    'Headset gaming multi-platform dengan dual wireless (2.4GHz & Bluetooth). Bisa dengerin musik dari HP sambil main game di PC secara bersamaan.',
    specifications: {
      'Driver': 'High Fidelity Neodymium',
      'Connectivity': '2.4GHz Wireless, Bluetooth, Wired',
      'Battery Life': '38 hours',
      'Mic': 'ClearCast Gen 2 Retractable',
      'Compatibility': 'PC, Mac, PS5, Switch, Mobile',
    },
    reviews: [
      {
        'name': 'Roni',
        'rating': 5,
        'comment': 'Fitur dual wireless-nya ngebantu banget pas lagi main ada telpon masuk.',
      },
      {
        'name': 'Adit',
        'rating': 4,
        'comment': 'Suaranya jernih, cuma software GG-nya agak berat di laptop lama.',
      },
    ],
  ),

  Product(
    id: 'a9',
    name: 'Tangzu Wan\'er S.G',
    category: 'Audio',
    price: 250000,
    imageUrl: 'assets/images/audio/tangzu_waner_1.webp',
    isDiscount: true,
    sold: 31, // Best seller harga mahasiswa
    galleryImages: [
      'assets/images/audio/tangzu_waner_2.webp',
    ],
    availableColors: ['White', 'Black', 'Green'],
    description:
    'IEM dengan desain artistik yang terinspirasi dari sejarah China. Memberikan tuning vokal yang sangat merdu dan smooth di kelas harganya.',
    specifications: {
      'Driver': '10mm PET Diaphragm Dynamic',
      'Impedance': '20 Ohm',
      'Sensitivity': '107dB',
      'Connector': '0.78mm 2-pin QDC',
      'Cable': 'OFC Braided Cable',
    },
    reviews: [
      {
        'name': 'Reza',
        'rating': 5,
        'comment': 'Gak nyangka harga segini dapet box yang niat dan suara yang enak.',
      },
      {
        'name': 'Dinda',
        'rating': 5,
        'comment': 'Vokalnya manis banget, enak buat dengerin lagu pop cewe.',
      },
    ],
  ),
  Product(
    id: 'a10',
    name: 'Truthear Hexa',
    category: 'Audio',
    price: 1150000,
    imageUrl: 'assets/images/audio/truthear_hexa_1.jpg',
    sold: 26, // Populer di kalangan audiophile murni
    galleryImages: [
      'assets/images/audio/truthear_hexa_2.jpg',
    ],
    availableColors: ['Black'],
    description:
    'Hybrid IEM dengan konfigurasi 1DD + 3BA. Menawarkan detail yang luar biasa tajam dan tuning yang sangat teknikal untuk harganya.',
    specifications: {
      'Configuration': '1 Dynamic Driver + 3 Balanced Armature',
      'Impedance': '20.5 Ohm',
      'Sensitivity': '120dB',
      'Frequency Range': '8Hz - 40kHz',
      'Connector': '0.78mm 2-pin',
    },
    reviews: [
      {
        'name': 'Farhan',
        'rating': 5,
        'comment': 'Detailnya gila, separasi instrumennya rapi banget buat harga sejutaan.',
      },
      {
        'name': 'Taufik',
        'rating': 4,
        'comment': 'Bass-nya agak tipis buat basshead, tapi buat yang nyari detail ini juara.',
      },
    ],
  ),
// Kategori: Microphone
  Product(
    id: 'm1',
    name: 'Blue Yeti Nano',
    category: 'Microphone',
    price: 1550000,
    imageUrl: 'assets/images/mic/blue_yeti_nano_1.jpg',
    sold: 18,
    galleryImages: [
      'assets/images/mic/blue_yeti_nano_2.jpg',
    ],
    availableColors: ['Shadow Grey', 'Vivid Blue'],
    description:
    'Versi compact dari sang legenda Blue Yeti. Memberikan kualitas suara broadcast-grade dengan dua pola pickup (cardioid & omni) yang pas buat podcast atau zoom call.',
    specifications: {
      'Sample Rate': '48 kHz',
      'Bit Rate': '24-bit',
      'Capsules': '2 proprietary 14mm condenser',
      'Polar Patterns': 'Cardioid, Omnidirectional',
      'Frequency Response': '20Hz - 20kHz',
    },
    reviews: [
      {
        'name': 'Gilang',
        'rating': 5,
        'comment': 'Ukurannya pas banget di meja, gak makan tempat tapi suaranya tetep pro.',
      },
      {
        'name': 'Rara',
        'rating': 4,
        'comment': 'Build quality-nya mantap, berasa premium banget pas dipegang.',
      },
    ],
  ),
  Product(
    id: 'm2',
    name: 'Elgato Wave:1',
    category: 'Microphone',
    price: 1450000,
    imageUrl: 'assets/images/mic/elgato_wave1_1.jpg',
    sold: 14,
    galleryImages: [
      'assets/images/mic/elgato_wave1_2.jpg',
      'assets/images/mic/elgato_wave1_3.jpg',
    ],
    availableColors: ['Black'],
    description:
    'Mic khusus streamer dengan teknologi Clipguard agar suara tidak pecah saat teriak. Integrasi software Wave Link-nya bener-bener game changer.',
    specifications: {
      'Capsule': '17mm Electret',
      'Polar Pattern': 'Cardioid',
      'Resolution': '24-bit',
      'Sample Rate': '48 kHz',
      'Interface': 'USB-C',
    },
    reviews: [
      {
        'name': 'Streamer Cilik',
        'rating': 5,
        'comment': 'Software-nya ngebantu banget buat atur audio game sama musik pas live.',
      },
      {
        'name': 'Bagas',
        'rating': 4,
        'comment': 'Suaranya clean, fitur anti-clipping-nya beneran kerja pas lagi emosi main game.',
      },
    ],
  ),
  Product(
    id: 'm3',
    name: 'FIFINE K669B',
    category: 'Microphone',
    price: 520000,
    imageUrl: 'assets/images/mic/fifine_k669b_1.jpg',
    sold: 29, // Best seller untuk entry-level
    galleryImages: [
      'assets/images/mic/fifine_k669b_2.jpg',
      'assets/images/mic/fifine_k669b_3.jpg',
    ],
    availableColors: ['Black'],
    description:
    'Mic USB paling fenomenal buat pemula. Body full metal dan langsung plug-and-play tanpa perlu install driver macem-macem.',
    specifications: {
      'Type': 'Condenser',
      'Polar Pattern': 'Cardioid',
      'Frequency Response': '20Hz-20kHz',
      'S/N Ratio': '78dB',
      'Power Supply': '5V USB',
    },
    reviews: [
      {
        'name': 'Andi',
        'rating': 5,
        'comment': 'Gak nyangka mic semurah ini suaranya bisa sebagus ini. Rekomen buat budget pas-pasan!',
      },
      {
        'name': 'Zaky',
        'rating': 4,
        'comment': 'Sensitif banget, suara kipas angin bisa masuk kalau gain-nya kegedean.',
      },
    ],
  ),
  Product(
    id: 'm4',
    name: 'FIFINE K688',
    category: 'Microphone',
    price: 1100000,
    imageUrl: 'assets/images/mic/fifine_k688_1.jpg',
    sold: 32, // Populer karena fitur Hybrid XLR/USB
    galleryImages: [
      'assets/images/mic/fifine_k688_2.jpg',
    ],
    availableColors: ['Black', 'White'],
    description:
    'Mic dinamis hybrid USB/XLR yang cakep abis. Cocok buat yang mau upgrade ke setup XLR nantinya tapi sekarang masih mau pake USB dulu.',
    specifications: {
      'Type': 'Dynamic',
      'Polar Pattern': 'Cardioid',
      'Output': 'USB-C & XLR',
      'Bit Depth': '16-bit/24-bit',
      'Features': 'Built-in shock mount & pop filter',
    },
    reviews: [
      {
        'name': 'Podcaster Gabut',
        'rating': 5,
        'comment': 'Suaranya ngebass khas mic dinamis, noise sekitar jadi gak kedengeran.',
      },
      {
        'name': 'Dika',
        'rating': 5,
        'comment': 'Cakep bentuknya, udah dapet shockmount juga lagi.',
      },
    ],
  ),
  Product(
    id: 'm5',
    name: 'HyperX SoloCast',
    category: 'Microphone',
    price: 750000,
    imageUrl: 'assets/images/mic/hyperx_solocast_1.jpg',
    sold: 11, // Sangat laku untuk meeting dan gaming kasual
    galleryImages: [
      'assets/images/mic/hyperx_solocast_2.jpg',
      'assets/images/mic/hyperx_solocast_3.jpg',
    ],
    availableColors: ['Black', 'White'],
    description:
    'Mic simpel dengan fitur Tap-to-Mute yang sangat praktis. Tinggal ketuk bagian atas buat mute, pas banget buat yang sering meeting.',
    specifications: {
      'Power Supply': '5V/100mA (USB)',
      'Polar Pattern': 'Cardioid',
      'Frequency Response': '20Hz–20kHz',
      'Sensitivity': '-6dBFS',
      'Cable Length': '2m',
    },
    reviews: [
      {
        'name': 'Fahmi',
        'rating': 5,
        'comment': 'Simpel dan gak ribet. Lampu indikator mutenya ngebantu biar gak bocor.',
      },
      {
        'name': 'Rizky',
        'rating': 4,
        'comment': 'Suara oke, tapi stand bawaannya agak rendah buat saya.',
      },
    ],
  ),
  Product(
    id: 'm6',
    name: 'Maono AU-A04',
    category: 'Microphone',
    price: 680000,
    imageUrl: 'assets/images/mic/maono_au-a04_1.jpg',
    isDiscount: true,
    sold: 25, // Laku keras karena paket lengkap
    galleryImages: [
      'assets/images/mic/maono_au-a04_2.jpg',
    ],
    availableColors: ['Black'],
    description:
    'Paket lengkap buat kamu yang mau mulai recording. Sudah termasuk boom arm, shock mount, dan pop filter dalam satu box.',
    specifications: {
      'Mic Core': 'Dia.16mm Condenser',
      'Sample Rate': '192kHz/24bit',
      'Frequency Response': '30Hz-16kHz',
      'Connection': 'USB 2.0',
      'Accessories': 'Boom arm, Shock mount, Pop filter',
    },
    reviews: [
      {
        'name': 'Youtuber Pemula',
        'rating': 5,
        'comment': 'Belanja hemat langsung dapet semua aksesori. Suaranya jernih pol.',
      },
      {
        'name': 'Hadi',
        'rating': 4,
        'comment': 'Boom arm-nya standar sih, tapi fungsinya udah oke banget buat harganya.',
      },
    ],
  ),
  Product(
    id: 'm7',
    name: 'Noir Voix',
    category: 'Microphone',
    price: 550000,
    imageUrl: 'assets/images/mic/noir_voix_1.webp',
    sold: 43,
    galleryImages: [
      'assets/images/mic/noir_voix_2.webp',
    ],
    availableColors: ['Black'],
    description:
    'Mic lokal dengan kualitas internasional. Desain minimalis dan modern dengan output suara yang natural untuk harganya.',
    specifications: {
      'Type': 'Condenser',
      'Polar Pattern': 'Cardioid',
      'Interface': 'USB-C',
      'Bit Rate': '24-bit',
      'Housing': 'Metal',
    },
    reviews: [
      {
        'name': 'Budi',
        'rating': 5,
        'comment': 'Brand lokal tapi kualitas gak main-main. Bangga pake produk ini.',
      },
      {
        'name': 'Agus',
        'rating': 5,
        'comment': 'Desainnya clean banget, pas masuk setup minimalis saya.',
      },
    ],
  ),
  Product(
    id: 'm8',
    name: 'Razer Seiren Mini',
    category: 'Microphone',
    price: 720000,
    imageUrl: 'assets/images/mic/razer_seiren_mini_1.jpg',
    sold: 38, // Populer di kalangan user setup minimalis/warna Quartz
    galleryImages: [
      'assets/images/mic/razer_seiren_mini_2.jpg',
    ],
    availableColors: ['Black', 'Mercury', 'Quartz'],
    description:
    'Mic super compact dengan pola supercardioid yang lebih fokus menangkap suara kamu dan mengurangi suara latar yang mengganggu.',
    specifications: {
      'Sample Rate': '48 kHz',
      'Bit Rate': '16-bit',
      'Capsule': '14mm Condenser',
      'Polar Pattern': 'Supercardioid',
      'Stand': 'Tilting stand included',
    },
    reviews: [
      {
        'name': 'Ani',
        'rating': 4,
        'comment': 'Lucu banget bentuknya kecil gitu. Warnanya gemes buat setup pink.',
      },
      {
        'name': 'Eko',
        'rating': 5,
        'comment': 'Suara vokal jadi fokus banget, suara ketikan keyboard jadi lebih redup.',
      },
    ],
  ),
  Product(
    id: 'm9',
    name: 'Rode NT-USB Mini',
    category: 'Microphone',
    price: 1850000,
    imageUrl: 'assets/images/mic/rode_nt-usb_mini_1.jpg',
    sold: 15,
    galleryImages: [
      'assets/images/mic/rode_nt-usb_mini_2.jpg',
    ],
    availableColors: ['Black'],
    description:
    'Kualitas studio Rode dalam ukuran mini. Punya magnetic stand yang unik dan built-in pop filter yang sangat efektif.',
    specifications: {
      'Acoustic Principle': 'Pressure gradient',
      'Active Electronics': 'Electret condenser',
      'Polar Pattern': 'Cardioid',
      'Sample Rates': '48 kHz',
      'Output': 'USB-C / 3.5mm Headphone',
    },
    reviews: [
      {
        'name': 'Professional Gabut',
        'rating': 5,
        'comment': 'Rode mah gak usah diraguin lagi. Kecil-kecil cabe rawit ini.',
      },
      {
        'name': 'Siska',
        'rating': 5,
        'comment': 'Stand magnetnya jenius banget, gampang dicopot pasang.',
      },
    ],
  ),
  Product(
    id: 'm10',
    name: 'Samson Q2U',
    category: 'Microphone',
    price: 1150000,
    imageUrl: 'assets/images/mic/samson_q2u_1.webp',
    sold: 23,
    galleryImages: [
      'assets/images/mic/samson_q2u_2.webp',
    ],
    availableColors: ['Silver', 'Black'],
    description:
    'Mic hybrid terbaik untuk pemula yang serius. Bisa USB ke laptop, bisa XLR ke audio interface. Sangat efektif meredam noise ruangan.',
    specifications: {
      'Type': 'Dynamic',
      'Polar Pattern': 'Cardioid',
      'Output': 'USB and XLR',
      'Monitoring': '3.5mm Stereo Headphone Jack',
      'Bit Depth': '16-bit, 44.1/48kHz',
    },
    reviews: [
      {
        'name': 'Toni',
        'rating': 5,
        'comment': 'Solusi hemat buat yang mau mic berkualitas studio tapi belum punya mixer.',
      },
      {
        'name': 'Lina',
        'rating': 4,
        'comment': 'Suaranya warm banget, cocok buat podcasting seharian.',
      },
    ],
  ),
  Product(
    id: 'mp1',
    name: 'Custom Mousepad XL',
    category: 'Mousepad',
    price: 250000,
    imageUrl: 'assets/images/mousepad/custom_mousepad1.png',
    isDiscount: true,
    sold: 33,
    galleryImages: [
      'assets/images/mousepad/custom_mousepad2.png',
      'assets/images/mousepad/custom_mousepad3.png',
    ],
    availableColors: ['Custom Print'],
    description:
    'Mousepad ukuran XL yang bisa kamu kustomisasi sendiri desainnya. Permukaan smooth, cocok banget buat gaming atau kerja biar setup meja makin estetik.',
    specifications: {
      'Size': '900 x 400 mm',
      'Thickness': '3mm',
      'Material': 'Speed-type cloth',
      'Edge': 'Stitched edges',
      'Base': 'Anti-slip rubber',
    },
    reviews: [
      {
        'name': 'Gibran',
        'rating': 5,
        'comment': 'Print-annya tajem banget, ukurannya pas nutupin satu meja!',
      },
      {
        'name': 'Dinda',
        'rating': 4,
        'comment': 'Bahannya enak, licin buat flick shot pas main Valorant.',
      },
    ],
  ),
  Product(
    id: 'mp2',
    name: 'Logitech G640',
    category: 'Mousepad',
    price: 590000,
    imageUrl: 'assets/images/mousepad/logitech_g640_1.webp',
    sold: 13,
    galleryImages: [
      'assets/images/mousepad/logitech_g640_2.webp',
      'assets/images/mousepad/logitech_g640_3.webp',
    ],
    availableColors: ['Black'],
    description:
    'Mousepad gaming kain dengan friksi permukaan sedang. Dirancang khusus buat pemain FPS yang butuh kontrol ekstra tanpa ngorbanin speed.',
    specifications: {
      'Size': '460 x 400 mm',
      'Thickness': '3mm',
      'Surface': 'Moderate-friction cloth',
      'Base': 'Stable rubber base',
      'Weight': '352g',
    },
    reviews: [
      {
        'name': 'Kevin',
        'rating': 5,
        'comment': 'Andalan para pro player, tracking mouse jadi stabil banget.',
      },
      {
        'name': 'Rizal',
        'rating': 5,
        'comment': 'Gak terlalu licin, gak terlalu seret. Pas lah pokoknya.',
      },
    ],
  ),
  Product(
    id: 'mp3',
    name: 'SteelSeries QcK Edge',
    category: 'Mousepad',
    price: 420000,
    imageUrl: 'assets/images/mousepad/steelseries_qck_edge_1.webp',
    sold: 1,
    galleryImages: [
      'assets/images/mousepad/steelseries_qck_edge_2.webp',
    ],
    availableColors: ['Black'],
    description:
    'Legenda mousepad kain dengan tambahan jahitan di pinggirannya (stitched edges) biar gak gampang ngelupas. Awet dipake bertahun-tahun!',
    specifications: {
      'Size': '450 x 400 mm',
      'Thickness': '2mm',
      'Material': 'Micro-woven cloth',
      'Edge': 'Never-fray stitched',
      'Optimized': 'Low and high CPI tracking',
    },
    reviews: [
      {
        'name': 'Bambang',
        'rating': 5,
        'comment': 'Akhirnya QcK ada jahitannya, jadi gak takut pinggirannya robek lagi.',
      },
      {
        'name': 'Lutfi',
        'rating': 4,
        'comment': 'Tipis tapi nyaman banget, sensor mouse gak pernah skipping.',
      },
    ],
  ),
  Product(
    id: 'mp4',
    name: 'ULX Minimalist Deskmat',
    category: 'Mousepad',
    price: 320000,
    imageUrl: 'assets/images/mousepad/ulx_minimalist_1.webp',
    sold: 6,
    galleryImages: [
      'assets/images/mousepad/ulx_minimalist_2.webp',
      'assets/images/mousepad/ulx_minimalist_3.webp',
    ],
    availableColors: ['Grey', 'Dark Grey'],
    description:
    'Deskmat dengan look minimalis dan elegan. Cocok buat yang mau punya setup "Clean Desk". Bahannya premium dan gampang dibersihin.',
    specifications: {
      'Size': '800 x 300 mm',
      'Thickness': '4mm',
      'Material': 'Felt / Premium Fabric',
      'Theme': 'Minimalist',
      'Base': 'Non-slip grip',
    },
    reviews: [
      {
        'name': 'Santi',
        'rating': 5,
        'comment': 'Cakep parah, bikin meja keliatan rapi dan profesional.',
      },
      {
        'name': 'Fajar',
        'rating': 4,
        'comment': 'Bahan felt-nya lembut, enak di tangan pas ngetik lama.',
      },
    ],
  ),
];