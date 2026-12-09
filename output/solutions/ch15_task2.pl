#!/usr/bin/env perl
# Глава 15. Решение задачи 15.2
use strict;
use warnings;
use utf8;
use Encode qw(encode decode);
binmode STDOUT, ':encoding(UTF-8)';

my $bytes = encode('UTF-8', "Привет, Perl!");
my $text = decode('UTF-8', $bytes);
$text =~ s/Perl/мир/;
my $result = encode('UTF-8', $text);
print decode('UTF-8', $result), "\n";
