#!/usr/bin/env perl
# Глава 15. Решение задачи 15.5
use strict;
use warnings;
use utf8;
use Unicode::Normalize qw(NFC NFD);

my $composed = "é";
my $decomposed = NFD($composed);
print "До NFC: ", ($composed eq $decomposed ? "равны" : "различаются"), "\n";
print "После NFC: ", (NFC($composed) eq NFC($decomposed) ? "равны" : "различаются"), "\n";
