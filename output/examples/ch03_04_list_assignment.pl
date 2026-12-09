#!/usr/bin/env perl
# Глава 3. Пример 4: присваивание списков и подсчёт совпадений
use strict;
use warnings;
use utf8;
binmode STDOUT, ":encoding(UTF-8)";

my ($first, $second, @rest) = (1, 2, 3, 4, 5);
print "first=$first second=$second rest=@rest\n";   # rest=3 4 5

my $text = "Год 2024, месяц 12, день 07";
my $groups = () = $text =~ /\d+/g;   # сколько числовых групп
print "Числовых групп: $groups\n";   # 3
