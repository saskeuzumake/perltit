#!/usr/bin/env perl
# Глава 9. Решение задачи 9.4: фильтр каталога
use strict;
use warnings;

my @files = glob("*.pl");
my @sorted = sort { (-s $b) <=> (-s $a) } @files;
print "Найдено .pl: ", scalar @sorted, "\n";
for my $f (@sorted) {
    printf "%8d  %s\n", -s $f, $f;
}
