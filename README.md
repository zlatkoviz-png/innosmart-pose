# innoSMART POSE: маркер с живи оси / a marker with live axes

Малка настолна демонстрация на машинното зрение. Уеб камера снима отпечатана плочка с маркер, а програмата изчислява
къде е плочката и как е завъртяна спрямо камерата. Това се нарича поза. После рисува върху образа три оси, които лягат
върху физическите стрелки на плочката.

*A small desktop machine vision demo: a webcam films a printed tile with a marker, and the program works out where the
tile is and how it is turned relative to the camera (its pose), then draws three axes that fall on the tile's arrows.
English notes are at the end.*

![Плочката с трите стрелки. 3D изображение.](snimki/plochka.jpg)

Повече за демонстрацията: [innoSMART POSE на www.innosmart.bg](https://www.innosmart.bg/news/pose-marker-live-axes).

## Какво има тук

| Файл | Какво е |
|---|---|
| `innosmart_pose_print.3mf` | плочката 72 × 72 × 5 мм с маркер ArUco номер 7 (набор 4×4) и щифтът за оста Z |
| `calib_board_print.3mf` | калибровъчната плочка ChArUco 106 × 78 мм |
| `innoSMART_POSE_opisanie.pdf` | пълното описание, 3 страници |
| `start_pose.bat`, `calibrate.bat` | пускат двете програми |
| **Releases** → `innoSMART_POSE_v1.0.zip` | всичко горе плюс двете програми за Windows |

## Бърз старт

1. Изтеглете `innoSMART_POSE_v1.0.zip` от Releases и го разархивирайте в една папка.
2. Отпечатайте плочката от `innosmart_pose_print.3mf`. На всяка част се задава филамент според името: white, black,
   red, yellow, blue. Слой 0,2 мм, без подпори, мащаб 100%. Щифтът се забожда в гнездото в задния ляв ъгъл.
   Отпечатайте и калибровъчната плочка от `calib_board_print.3mf`.
3. Свържете уеб камера и първо я калибрирайте с `calibrate.bat` (вижте „Калибриране“ по-долу). Файлът `calib.npz`
   се записва в същата папка.
4. Пуснете `start_pose.bat`. Той сам зарежда `calib.npz`. Изход: `q`, `Esc` или бутонът X на прозореца.

Нужни са компютър с Windows и уеб камера. Програмите работят с 1920 × 1080. Ако камерата не я поддържа:
`start_pose.bat --width 1280 --height 720`. Друга камера: `start_pose.bat --camera 1`.

Windows SmartScreen или антивирусната програма може да предупреди, защото програмите не са подписани. Сверете файла
със `SHA256SUMS` от изданието.

![Вляво плочката, вдясно същата с осите, които рисува програмата. 3D изображение.](snimki/osi.png)

## Числата на екрана

X, Y и Z са в милиметри: къде е ъгълът на плочката спрямо камерата. X е надясно от центъра на кадъра, Y е надолу,
Z е напред от камерата. Те не са по посоките на цветните стрелки. Без калибриране са приблизителни.

## Калибриране

1. Отпечатайте `calib_board_print.3mf` в черно и бяло, с шарката към плочата на принтера.
2. Пуснете `calibrate.bat`. Ако камерата има автофокус, изключете го при възможност.
3. Показвайте плочката и натискайте интервал, за да запазите кадър. Съберете поне 15 кадъра, по-добре 20–25: под
   наклон около 20–45°, в центъра и в ъглите на кадъра, от 15–30 см, без размазване.
4. Натиснете `c`. Грешка (RMS) под 0,8 px е добър резултат.

`calib.npz` се записва в папката и `start_pose.bat` го зарежда сам. Файлът важи само за камерата, с която е направен.

Дава се такова, каквото е, без гаранция. Плочката е за демонстрация и обучение, не е измервателен еталон.

## English

**Kit:** `innosmart_pose_print.3mf` (72 × 72 × 5 mm tile with ArUco marker 7 from the 4×4 set, plus the Z pin),
`calib_board_print.3mf` (106 × 78 mm ChArUco board), a 3-page description in Bulgarian, and in Releases
`innoSMART_POSE_v1.0.zip` with everything plus the two Windows programs.

**Run:** unzip into one folder, print the tile (one filament per part as named: white, black, red, yellow, blue;
0.2 mm layers, no supports, 100% scale) and the calibration board, connect a webcam, first calibrate it with
`calibrate.bat` (see Calibrate below), then start `start_pose.bat`, which loads `calib.npz` by itself. Quit with `q`, `Esc` or the
window's X. Options: `--camera 1`, `--width 1280 --height 720`. The programs are not signed, so SmartScreen or an
antivirus may warn; check the file against `SHA256SUMS` in the release.

**Numbers:** X, Y, Z in millimetres give the tile's corner in camera coordinates (X right, Y down, Z away from the
camera). They are approximate until the camera is calibrated.

**Calibrate:** print `calib_board_print.3mf` in black and white, pattern side down; start `calibrate.bat`, press Space
to keep a frame (at least 15, better 20–25, tilted 20–45°, centre and corners, 15–30 cm), then `c`. An RMS under
0.8 px is good. `calib.npz` is saved next to the program and loaded by `start_pose.bat`; it is valid only for that camera.

Provided as is, without warranty. The tile is for demonstration and teaching, not a measurement standard.
