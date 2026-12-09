#!/usr/bin/env perl
# Глава 10. Пример 4: позиции совпадений
use strict;
use warnings;
use utf8;
binmode STDOUT, ":encoding(UTF-8)";

my $text = "Имя: Анна, возраст: 30";
if ($text =~ /Имя:\s*(\w+),\s*возраст:\s*(\d+)/) {
    print "Имя: $1\n";
    print "Возраст: $2\n";
    printf "Совпадение с %d по %d\n", $-[0], $+[0];
    printf "Группа 1: %d..%d\n", $-[1], $+[1];
    print "До:  '$`'\n";
    print "После: '$''\n";
}
