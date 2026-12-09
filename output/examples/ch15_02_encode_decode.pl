#!/usr/bin/env perl
# Глава 15. Пример 2: Encode
use strict;
use warnings;
use utf8;
use Encode qw(encode decode);
binmode STDOUT, ':encoding(UTF-8)';

my $bytes = encode('UTF-8', "Привет, мир!");
my $text = decode('UTF-8', $bytes);
print "Текст: $text\n";
print "Кодовых точек: ", length($text), "\n";
print "Байтов: ", length($bytes), "\n";
