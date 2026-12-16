List<Map<String, dynamic>> ticketList = [
  {
    'from': {'code': 'KUL', 'name': 'Kuala Lumpur'},
    'to': {'code': 'KCH', 'name': 'Kuching'},
    'flying_time': '1H 50M',
    'date': '15 DEC',
    'departure_time': '08:00 AM',
    'number': 23,
    'price': 189.00,
  },
  {
    'from': {'code': 'PEN', 'name': 'Penang'},
    'to': {'code': 'BKI', 'name': 'Kota Kinabalu'},
    'flying_time': '2H 40M',
    'date': '18 DEC',
    'departure_time': '10:30 AM',
    'number': 45,
    'price': 259.00,
  },
];

List<Map<String, dynamic>> previousTicketList = [
  {
    'from': {'code': 'KUL', 'name': 'Kuala Lumpur'},
    'to': {'code': 'PEN', 'name': 'Penang'},
    'flying_time': '1H 00M',
    'date': '2 NOV',
    'departure_time': '07:30 AM',
    'number': 12,
    'price': 99.00,
  },
  {
    'from': {'code': 'JHB', 'name': 'Johor Bahru'},
    'to': {'code': 'LGK', 'name': 'Langkawi'},
    'flying_time': '1H 35M',
    'date': '20 OCT',
    'departure_time': '02:15 PM',
    'number': 31,
    'price': 149.00,
  },
];

List<Map<String, dynamic>> hotelList = [
  {
    'image': 'one.png',
    'place': 'Langkawi Resort',
    'destination': 'Langkawi',
    'price': 280,
  },
  {
    'image': 'two.png',
    'place': 'KLCC Suites',
    'destination': 'Kuala Lumpur',
    'price': 220,
  },
  {
    'image': 'three.png',
    'place': 'Melaka Heritage',
    'destination': 'Melaka',
    'price': 150,
  },
];

const String hotelDescription =
    "Enjoy a comfortable stay in the heart of Malaysia with modern rooms, "
    "free breakfast with local favourites like nasi lemak, fast Wi-Fi and "
    "easy access to the airport and main attractions. Our friendly staff are "
    "available 24 hours a day to help you plan island trips, city tours and "
    "street-food adventures. Relax at the rooftop pool, dine at the in-house "
    "restaurant, or unwind in the spa after a long day of exploring.";