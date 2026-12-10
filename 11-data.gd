class_name Data
extends RefCounted

# كل شخصية: الاسم، الوظيفة، وصف قصير، لون، وصورة.
# لإضافة شخصية جديدة: ضيف قاموس هنا وحط الـ id في CHARACTER_ORDER.
const CHARACTERS := {
	"saif": {"name": "سيف", "tag": "سواق شوارع", "desc": "أسرع واحد في اللف والدوران", "color": Color("#E4572E"), "portrait": "res://char_1.png"},
	"laila": {"name": "ليلى", "tag": "هاكر", "desc": "بتعرف تخش أي نظام وتقفل أي كاميرا", "color": Color("#2D9CDB"), "portrait": "res://char_2.png"},
	"karim": {"name": "كريم", "tag": "ملاكم", "desc": "قوة في الاشتباك القريب", "color": Color("#F2C14E"), "portrait": "res://char_3.png"},
	"nour": {"name": "نور", "tag": "دليفري", "desc": "تعرف كل زقاق وكل طريق اختصار", "color": Color("#F2A65A"), "portrait": "res://char_4.png"},
	"omar": {"name": "عمر", "tag": "ميكانيكي", "desc": "بيصلح أي عربية بأي حاجة", "color": Color("#7D8CC4"), "portrait": "res://char_5.png"},
	"ziad": {"name": "زياد", "tag": "رجل أعمال", "desc": "فلوس وعلاقات وصفقات", "color": Color("#C9D6DF"), "portrait": "res://char_6.png"},
}

const CHARACTER_ORDER := ["saif", "laila", "karim", "nour", "omar", "ziad"]

static func character(id: String) -> Dictionary:
	return CHARACTERS.get(id, CHARACTERS["saif"])

static func character_name(id: String) -> String:
	return String(character(id).get("name", ""))
