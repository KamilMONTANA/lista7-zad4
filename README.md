# Zadanie 4

- `palindrom.ml` – program w OCaml szukający najdłuższego palindromu w `1984.txt` (ignoruje wielkość liter i znaki inne niż litery). Uruchomienie: `ocaml palindrom.ml 1984.txt`.
- `suma.pl` – 24-znakowy program w Perlu sumujący liczby w pliku. Uruchomienie: `perl -ne 's/\d+/$s+=$&/ge}{print$s' 1984.txt`. Wynik: 80810.
- `1984.txt` – plik wejściowy.

## Wyniki

- Najdłuższy palindrom (bez rozróżniania wielkości liter, bez znaków innych niż litery): `inimioimini`, długość 11.
- Suma liczb: 80810. Wynik `grep -o '[0-9]\+' 1984.txt | paste -sd+ - | bc` jest taki sam
- Program w Perlu ma 24 znaki, poprzedni miał 28.
