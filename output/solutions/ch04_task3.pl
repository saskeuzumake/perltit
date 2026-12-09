#!/usr/bin/env perl
# Глава 4. Решение задачи 4.3: подсчёт гласных
use strict;
use warnings;
use utf8;
binmode STDOUT, ":encoding(UTF-8)";

my $s = "Привет, world!";
my $n = () = $s =~ /[аеёиоуыэюяaeiouy]/gi;
print "Гласных: $n\n";
