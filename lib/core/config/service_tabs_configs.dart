const Map<String, List<String>> serviceTabsConfig = {
  "electricity": [
    "tabs.electricity.main",
    "tabs.electricity.installation",
    "tabs.electricity.other",
  ],
  "plumbing": [
    "tabs.plumbing.installation",
    "tabs.plumbing.ChangeImpactEstablishment",
    "tabs.plumbing.other",
  ],
  "ac": [
    "tabs.ac.split",
    "tabs.ac.window",
    "tabs.ac.central",
    "tabs.ac.other",
  ],
  "satellite": [
    "tabs.satellite.programming",
    "tabs.satellite.installation",
    "tabs.satellite.other",
  ],
  "carsWashing": [
    "tabs.carsWashing.main",
    "tabs.carsWashing.other",
  ],
};
const Map<String, List<Map<String, String>>> serviceItems = {
  "tabs.electricity.main": [
    {"id": "101", "title": "تغيير فيش", "price": "19.0"},
    {"id": "102", "title": "تركيب مفتاح مكيف او سخان", "price": "19.0"},
    {"id": "103", "title": "تغيير فيش", "price": "19.0"},
  ],
  "tabs.plumbing.installation": [
    {"id": "201", "title": "تغيير شطاف", "price": "19.0"},
    {"id": "202", "title": "تركيب سماعة دش", "price": "19.0"},
    {"id": "203", "title": "تسليك انسداد حوض المطبخ", "price": "19.0"},
    {"id": "204", "title": "تغيير سخان مخفي", "price": "19.0"},
  ],
  "tabs.ac.split": [
    {"id": "301", "title": "غسيل مكيف (تنظيف الوحدة الداخلية والخارجية)", "price": "19.0"},
    {"id": "302", "title": "إصلاح تسريبات", "price": "19.0"},
    {"id": "303", "title": "تنظيف جميع الوحدات + تعبئة فريون", "price": "19.0"},
    {"id": "304", "title": "تركيب مكيف جديد", "price": "19.0"},
  ],
  "tabs.satellite.programming": [
    {"id": "401", "title": "برمجة داخلية", "price": "19.0"},
    {"id": "402", "title": "برمجة دش", "price": "19.0"},
    {"id": "403", "title": "برمجة رسيفر + صحن", "price": "19.0"},
  ],
  "tabs.carsWashing.main": [
    {"id": "501", "title": "غسيل سيارات", "price": "19.0"},
    {"id": "502", "title": "غسيل سيارات", "price": "19.0"},
    {"id": "503", "title": "غسيل سيارات", "price": "19.0"},
  ],
};
