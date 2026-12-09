#!/usr/bin/env perl
# Глава 1. Решение задачи 1.3: подсчёт слов в хеше
use strict;
use warnings;

my $text = "яблоко банан яблоко груша банан яблоко";
my %count;
$count{$_}++ for split /\s+/, $text;
for my $word (sort keys %count) {
    print "$word: $count{$word}\n";
}
