#!/usr/bin/env perl
# Решение задачи 2.2
use strict;
use warnings;

my $text = "one two three";
my @words = split /\s+/, $text;
print scalar(@words), "\n";
