#!/usr/bin/env perl
# Глава 8. Решение задачи 8.1: подсчёт слов
use strict;
use warnings;

my $text = "Perl is a powerful and practical language";
my @words = $text =~ /\w+/g;
print "Слов: ", scalar @words, "\n";

my @longest = sort { length($b) <=> length($a) } @words;
print join(", ", @longest[0 .. 2]), "\n";
