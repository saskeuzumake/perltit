#!/usr/bin/env perl
# Глава 15. Пример 3: свойства Unicode
use strict;
use warnings;
use utf8;
binmode STDOUT, ':encoding(UTF-8)';

for my $word ("Привет", "東京", "abc123", "нет!") {
    print "$word: ", ($word =~ /^\p{L}+$/ ? "буквы" : "другая строка"), "\n";
}
