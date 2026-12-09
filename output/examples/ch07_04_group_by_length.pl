#!/usr/bin/env perl
# Глава 7. Пример 4: группировка слов по длине
use strict;
use warnings;
use utf8;
binmode STDOUT, ":encoding(UTF-8)";

my @words = qw(кот дом окно дерево лес река программирование);
my %by_len;

for my $w (@words) {
    push @{ $by_len{ length($w) } }, $w;
}

for my $len (sort { $a <=> $b } keys %by_len) {
    printf "%2d: %s\n", $len, join(", ", @{ $by_len{$len} });
}
