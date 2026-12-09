#!/usr/bin/env perl
# Глава 8. Пример 3: нормализация текста
use strict;
use warnings;
use utf8;
binmode STDOUT, ":encoding(UTF-8)";

my $s = "  Это   текст,с   лишними пробелами  ";
$s =~ s/^\s+|\s+$//g;          # обрезать края
$s =~ s/\s+/ /g;               # схлопнуть пробелы
$s =~ s/\s*,\s*/, /g;          # пробел после запятой
print "[$s]\n";

my $t = "perl regexp example";
$t =~ s/(\w+)/\u$1/g;          # каждое слово с заглавной
print "$t\n";
