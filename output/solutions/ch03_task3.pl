#!/usr/bin/env perl
# Глава 3. Решение задачи 3.3: подсчёт слов через хеш
use strict;
use warnings;
use utf8;
binmode STDOUT, ":encoding(UTF-8)";

my $text = "perl удобен perl мощен perl гибок";
my %count;
$count{$_}++ for split /\s+/, $text;

for my $word (sort keys %count) {
    print "$word: $count{$word}\n";
}
