#!/usr/bin/env perl
# Глава 15. Решение задачи 15.4
use strict;
use warnings;
use utf8;
binmode STDOUT, ':encoding(UTF-8)';

sub letters_only {
    my ($word) = @_;
    return defined($word) && $word =~ /^\p{L}+$/;
}

for my $word ("Привет", "東京", "abc123", "нет!") {
    print "$word: ", (letters_only($word) ? "да" : "нет"), "\n";
}
