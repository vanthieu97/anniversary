import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

class AnniversaryFace {
  const AnniversaryFace(this.id, this.label);

  final String id;
  final String label;
}

const defaultFaceId = 'star';

const anniversaryFaces = [
  AnniversaryFace('star', 'Kỷ niệm'),
  AnniversaryFace('love', 'Tình yêu'),
  AnniversaryFace('couple', 'Cặp đôi'),
  AnniversaryFace('wedding', 'Đám cưới'),
  AnniversaryFace('birthday', 'Sinh nhật'),
  AnniversaryFace('baby', 'Em bé'),
  AnniversaryFace('home', 'Nhà mới'),
  AnniversaryFace('travel', 'Chuyến đi'),
  AnniversaryFace('graduate', 'Tốt nghiệp'),
  AnniversaryFace('work', 'Công việc'),
  AnniversaryFace('gift', 'Quà'),
  AnniversaryFace('flower', 'Hoa'),
  AnniversaryFace('pet', 'Cún'),
  AnniversaryFace('cat', 'Mèo'),
];

class AnniversaryTone {
  const AnniversaryTone(this.accent, this.tint);

  final Color accent;
  final Color tint;
}

const anniversaryTones = [
  AnniversaryTone(Color(0xFFE8875A), Color(0xFFFFF0E6)),
  AnniversaryTone(Color(0xFFE9A12F), Color(0xFFFFF0CC)),
  AnniversaryTone(Color(0xFF2FA37C), Color(0xFFE2F6EE)),
  AnniversaryTone(Color(0xFF1F93A8), Color(0xFFDEF3F6)),
  AnniversaryTone(Color(0xFF3B7DDD), Color(0xFFE3EEFF)),
  AnniversaryTone(Color(0xFFDC4F93), Color(0xFFFFE5F1)),
];

String faceSvg(String id) {
  return _faces[id] ?? _faces[defaultFaceId]!;
}

class AnniversaryAvatar extends StatelessWidget {
  const AnniversaryAvatar({super.key, required this.icon, this.size = 40});

  final String icon;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.string(faceSvg(icon), width: size, height: size);
  }
}

const _ink = '#3b2a22';
const _stroke = ' stroke="$_ink" stroke-width="1.5" stroke-linejoin="round"';

const _mouth = {
  'smile':
      '<path d="M38 58 Q48 67 58 58" fill="none" stroke="$_ink" stroke-width="1.8" stroke-linecap="round"/>',
  'soft':
      '<path d="M39 59 Q48 64 57 59" fill="none" stroke="$_ink" stroke-width="1.8" stroke-linecap="round"/>',
  'grin': '<path d="M37 57 Q48 68 59 57 Q48 62 37 57 Z" fill="$_ink"/>',
  'dog':
      '<path d="M48 56 V59 M48 59 Q44 63 40.5 60 M48 59 Q52 63 55.5 60" fill="none" stroke="$_ink" stroke-width="1.6" stroke-linecap="round"/>',
  'cat':
      '<path d="M48 55 Q45.5 59.5 42.5 57.5 M48 55 Q50.5 59.5 53.5 57.5" fill="none" stroke="$_ink" stroke-width="1.6" stroke-linecap="round"/>',
};

String _shadow(num rx) =>
    '<ellipse cx="48" cy="90" rx="$rx" ry="3.4" fill="rgba(59,42,34,.1)"/>';

String _person({
  String skin = '#ffd8c2',
  String shirt = '#ffe3a8',
  double eye = 2.6,
  String? mouth,
  String back = '',
  String front = '',
}) {
  return '$back'
      '<ellipse cx="48" cy="80" rx="21" ry="12" fill="$shirt" stroke="$_ink" stroke-width="1.6"/>'
      '<circle cx="48" cy="46" r="24" fill="$skin" stroke="$_ink" stroke-width="1.7"/>'
      '<ellipse cx="31" cy="54" rx="4.2" ry="2.5" fill="#f4a394"/>'
      '<ellipse cx="65" cy="54" rx="4.2" ry="2.5" fill="#f4a394"/>'
      '<circle cx="39" cy="46" r="$eye" fill="$_ink"/>'
      '<circle cx="57" cy="46" r="$eye" fill="$_ink"/>'
      '${mouth ?? _mouth['smile']}'
      '$front';
}

String _svg(String body) {
  return '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 96">$body</svg>';
}

String _face({
  String skin = '#ffd8c2',
  String shirt = '#ffe3a8',
  double eye = 2.6,
  String? mouth,
  String back = '',
  String front = '',
}) {
  return _svg(
    _shadow(22) +
        _person(
          skin: skin,
          shirt: shirt,
          eye: eye,
          mouth: mouth,
          back: back,
          front: front,
        ),
  );
}

String _pair(String left, String right, String extra) {
  return _svg(
    '${_shadow(40)}'
    '<g transform="translate(-8.4 11.2) scale(0.8)">$left</g>'
    '<g transform="translate(29.6 11.2) scale(0.8)">$right</g>'
    '$extra',
  );
}

const _hairTuft = '<path d="M42 26 Q48 8 54 26 Q48 18 42 26" fill="#c9856a"/>';
const _hairBob =
    '<path d="M26 50 Q22 74 34 70 Q28 58 30 42" fill="#c9856a"/><path d="M70 50 Q74 74 62 70 Q68 58 66 42" fill="#c9856a"/>';
const _hairBun = '<circle cx="48" cy="20" r="6.5" fill="#c9856a"/>';
const _hairCurl =
    '<path d="M28 32 Q18 24 24 40" fill="none" stroke="#c9856a" stroke-width="3.2" stroke-linecap="round"/>';

String _heart(num x, num y, num scale, [String fill = '#ff8fa3']) {
  return '<path transform="translate($x $y) scale($scale)" d="M0 10 C-7 5 -7 -1 -3 -1.5 C-1.5 -1.75 -0.5 -0.75 0 0.5 C0.5 -0.75 1.5 -1.75 3 -1.5 C7 -1 7 5 0 10 Z" fill="$fill" stroke="$_ink" stroke-width="1.4" stroke-linejoin="round" vector-effect="non-scaling-stroke"/>';
}

const _star =
    '<path d="M78 54 L80.3 60.2 L86.8 60.8 L81.8 65.2 L83.4 71.6 L78 68 L72.6 71.6 L74.2 65.2 L69.2 60.8 L75.7 60.2 Z" fill="#f6c453" stroke="$_ink" stroke-width="1"/>';
const _spark =
    '<path d="M16 28 L18.6 35 L26 37.2 L18.6 39.6 L16 47 L13.4 39.6 L6 37.2 L13.4 35 Z" fill="#f6c453" stroke="$_ink" stroke-width="1"/>';
const _veil =
    '<path d="M28 34 Q48 12 68 34 L78 74 Q48 82 18 74 Z" fill="#fffdf8" stroke="$_ink" stroke-width="1.3" stroke-linejoin="round"/>';
const _ring =
    '<circle cx="80" cy="71" r="9" fill="none" stroke="$_ink" stroke-width="5.4"/>'
    '<circle cx="80" cy="71" r="9" fill="none" stroke="#f6c453" stroke-width="3"/>'
    '<path d="M74.5 58 L77 54 H83 L85.5 58 L80 63 Z" fill="#cfefff"$_stroke/>';
const _partyHat =
    '<path d="M38 26 L49 2 L60 25 Z" fill="#ff8fc0"$_stroke/>'
    '<circle cx="49" cy="3" r="3" fill="#f6c453" stroke="$_ink" stroke-width="1.2"/>'
    '<path d="M42.5 18 L55.5 15 M45.5 11 L52.5 9.5" stroke="#fffdf8" stroke-width="2" stroke-linecap="round"/>';
const _cake =
    '<rect x="68" y="66" width="24" height="15" rx="2" fill="#ffd3e6"$_stroke/>'
    '<path d="M68.8 71 Q71.5 74 74.2 71 Q77 74 80 71 Q83 74 85.8 71 Q88.5 74 91.2 71" fill="none" stroke="#fffdf8" stroke-width="2"/>'
    '<path d="M80 66 V59" stroke="$_ink" stroke-width="1.6"/>'
    '<path d="M80 51.5 Q83.5 55.5 80 58.5 Q76.5 55.5 80 51.5 Z" fill="#f6c453" stroke="$_ink" stroke-width="1"/>';
const _bottle =
    '<rect x="74" y="58" width="12" height="23" rx="4" fill="#fffdf8"$_stroke/>'
    '<path d="M74.8 66 H85.2 M74.8 72 H85.2" stroke="#9fd4ff" stroke-width="1.6"/>'
    '<path d="M75.5 52.5 H84.5 V58 H75.5 Z" fill="#9fd4ff" stroke="$_ink" stroke-width="1.3"/>'
    '<path d="M77.5 52.5 Q80 45.5 82.5 52.5" fill="#f4a394" stroke="$_ink" stroke-width="1.2"/>';
const _house =
    '<path d="M69 66 H91 V82 H69 Z" fill="#fffdf8"$_stroke/>'
    '<path d="M65 68 L80 54 L95 68 Z" fill="#f4a394"$_stroke/>'
    '<path d="M77 82 V74 H83 V82" fill="#f6c453" stroke="$_ink" stroke-width="1.3"/>';
const _plane =
    '<path d="M64 66 L96 52 L86 82 L79 71 Z" fill="#fffdf8"$_stroke/>'
    '<path d="M79 71 L96 52 M79 71 L78 80 L83 75" fill="none"$_stroke/>';
const _cap =
    '<path d="M36 28 V36 Q48 41 60 36 V28" fill="$_ink"/>'
    '<path d="M22 24 L48 13 L74 24 L48 35 Z" fill="$_ink"/>'
    '<path d="M74 24 V37" stroke="#f6c453" stroke-width="1.6"/>'
    '<circle cx="74" cy="38" r="2.2" fill="#f6c453"/>';
const _diploma =
    '<rect x="67" y="62" width="26" height="11" rx="5.5" fill="#fffdf8"$_stroke/>'
    '<path d="M80 62 V73" stroke="#e9a12f" stroke-width="3"/>';
const _glasses =
    '<g fill="none" stroke="$_ink" stroke-width="1.6"><circle cx="39" cy="46" r="7"/><circle cx="57" cy="46" r="7"/><path d="M46 46 H50"/></g>';
const _laptop =
    '<path d="M68 60 H92 V76 H68 Z" fill="#cfe0ff"$_stroke/>'
    '<path d="M63 77 H97 L94 82 H66 Z" fill="#fffdf8"$_stroke/>'
    '<path d="M73 66 L77 69 L73 72 M80 72 H86" fill="none" stroke="#3b7ddd" stroke-width="1.5" stroke-linecap="round"/>';
const _gift =
    '<rect x="68" y="64" width="24" height="18" rx="2" fill="#bfe8d2"$_stroke/>'
    '<rect x="66" y="59" width="28" height="7" rx="1.5" fill="#bfe8d2"$_stroke/>'
    '<path d="M80 59.8 V81.2" stroke="#e8875a" stroke-width="3"/>'
    '<path d="M80 59 Q72 50 70 56 Q72 60 80 59 Q88 50 90 56 Q88 60 80 59 Z" fill="#f4a394" stroke="$_ink" stroke-width="1.2"/>';
const _flower =
    '<path d="M80 70 V84" stroke="#2fa37c" stroke-width="2"/>'
    '<path d="M80 79 Q86 74 90 77.5 Q85.5 82 80 79 Z" fill="#bfe8d2" stroke="$_ink" stroke-width="1"/>'
    '<circle cx="80" cy="57.5" r="4.4" fill="#ffd3e6" stroke="$_ink" stroke-width="1.2"/>'
    '<circle cx="86.2" cy="62" r="4.4" fill="#ffd3e6" stroke="$_ink" stroke-width="1.2"/>'
    '<circle cx="83.8" cy="69.2" r="4.4" fill="#ffd3e6" stroke="$_ink" stroke-width="1.2"/>'
    '<circle cx="76.2" cy="69.2" r="4.4" fill="#ffd3e6" stroke="$_ink" stroke-width="1.2"/>'
    '<circle cx="73.8" cy="62" r="4.4" fill="#ffd3e6" stroke="$_ink" stroke-width="1.2"/>'
    '<circle cx="80" cy="64" r="3.2" fill="#f6c453" stroke="$_ink" stroke-width="1.1"/>';
const _dogEars =
    '<path d="M27 33 Q17 40 21 59 Q30 57 32 44 Z" fill="#c9856a"$_stroke/>'
    '<path d="M69 33 Q79 40 75 59 Q66 57 64 44 Z" fill="#c9856a"$_stroke/>';
const _dogNose = '<ellipse cx="48" cy="53" rx="4.2" ry="3" fill="$_ink"/>';
const _collar =
    '<path d="M33 70.5 Q48 78.5 63 70.5" fill="none" stroke="#e8875a" stroke-width="3.5" stroke-linecap="round"/>'
    '<circle cx="48" cy="77.5" r="3" fill="#f6c453" stroke="$_ink" stroke-width="1"/>';
const _catTail =
    '<path d="M64 85 Q86 88 84 68 Q83 59 89 56" fill="none" stroke="$_ink" stroke-width="6.4" stroke-linecap="round"/>'
    '<path d="M64 85 Q86 88 84 68 Q83 59 89 56" fill="none" stroke="#ffcf99" stroke-width="3.6" stroke-linecap="round"/>';
const _catEars =
    '<path d="M26.5 37 L28.5 13 L45 23.5 Z" fill="#ffcf99"$_stroke/>'
    '<path d="M69.5 37 L67.5 13 L51 23.5 Z" fill="#ffcf99"$_stroke/>'
    '<path d="M30.5 28 L31.3 19 L38.5 23.6 Z" fill="#f4a394"/>'
    '<path d="M65.5 28 L64.7 19 L57.5 23.6 Z" fill="#f4a394"/>';
const _catFace =
    '<path d="M48 24 V31 M42 25.5 L43.5 31 M54 25.5 L52.5 31" stroke="#e09a5a" stroke-width="2.2" stroke-linecap="round"/>'
    '<path d="M45.5 51.5 H50.5 L48 54.8 Z" fill="#f4a394" stroke="$_ink" stroke-width="1" stroke-linejoin="round"/>'
    '<path d="M23 51 H33.5 M24 57 L33.5 55 M73 51 H62.5 M72 57 L62.5 55" stroke="$_ink" stroke-width="1.2" stroke-linecap="round"/>';

final Map<String, String> _faces = {
  'star': _face(
    shirt: '#ffe3a8',
    mouth: _mouth['grin'],
    back: _hairTuft,
    front: _spark + _star,
  ),
  'love': _face(
    skin: '#ffe0c8',
    shirt: '#ffd3e6',
    mouth: _mouth['grin'],
    back: _hairBob,
    front: _heart(80, 60, 2.1) + _heart(70, 16, 0.9, '#ffc2cf'),
  ),
  'couple': _pair(
    _person(
      skin: '#ffe0c8',
      shirt: '#ffd3e6',
      mouth: _mouth['grin'],
      back: _hairBob,
    ),
    _person(
      skin: '#ffd8c2',
      shirt: '#cfe0ff',
      mouth: _mouth['grin'],
      back: _hairTuft,
    ),
    _heart(48, 9, 1.5) + _heart(36, 4, 0.7, '#ffc2cf') + _heart(61, 3, 0.6, '#ffc2cf'),
  ),
  'wedding': _face(
    skin: '#ffe7d0',
    shirt: '#fffdf8',
    back: _veil + _hairBun,
    front: _ring,
  ),
  'birthday': _face(
    skin: '#ffe4c4',
    shirt: '#ffe3a8',
    mouth: _mouth['grin'],
    front: _partyHat + _cake,
  ),
  'baby': _face(
    skin: '#ffe7d0',
    shirt: '#cfe0ff',
    eye: 3.2,
    mouth: _mouth['soft'],
    back: _hairTuft,
    front: _bottle,
  ),
  'home': _face(
    skin: '#ffd8c2',
    shirt: '#d7f0e3',
    back: _hairCurl,
    front: _house,
  ),
  'travel': _face(
    skin: '#ffe0c8',
    shirt: '#def3f6',
    mouth: _mouth['grin'],
    back: _hairTuft,
    front: _plane,
  ),
  'graduate': _face(
    skin: '#ffe4c4',
    shirt: '#e3eeff',
    mouth: _mouth['grin'],
    front: _cap + _diploma,
  ),
  'work': _face(
    skin: '#ffe0c8',
    shirt: '#cfe0ff',
    back: _hairTuft,
    front: _glasses + _laptop,
  ),
  'gift': _face(
    skin: '#ffd8c2',
    shirt: '#bfe8d2',
    mouth: _mouth['grin'],
    back: _hairBun,
    front: _gift,
  ),
  'flower': _face(
    skin: '#ffe7d0',
    shirt: '#fff0cc',
    mouth: _mouth['soft'],
    back: _hairBob,
    front: _flower,
  ),
  'pet': _face(
    skin: '#f3d2b0',
    shirt: '#f3d2b0',
    mouth: _mouth['dog'],
    front: _dogEars + _dogNose + _collar,
  ),
  'cat': _face(
    skin: '#ffcf99',
    shirt: '#ffcf99',
    mouth: _mouth['cat'],
    back: _catTail + _catEars,
    front: _catFace,
  ),
};
