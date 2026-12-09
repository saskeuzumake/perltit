#!/usr/bin/env perl
# Глава 8. Решение задачи 8.5: дубликаты слов
use strict;
use warnings;

my $s = "This is is a test test of the the regex";
$s =~ s/\b(\w+)\s+\g1\b/$1/gi;
print "$s\n";   # This is a test of the regex
