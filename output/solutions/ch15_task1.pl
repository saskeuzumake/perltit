#!/usr/bin/env perl
# Глава 15. Решение задачи 15.1
use strict;
use warnings;
use utf8;
use Encode qw(encode);

my $text = "Aёж";
my $bytes = encode('UTF-8', $text);
print "Кодовых точек: ", length($text), "\n";
print "Байтов UTF-8: ", length($bytes), "\n";
