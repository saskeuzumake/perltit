#!/usr/bin/env perl
# Глава 4. Пример 4: кавычки и here-doc
use strict;
use warnings;
use utf8;
binmode STDOUT, ":encoding(UTF-8)";

my @words = qw(один два три);
print "Слова: @words\n";

my $name = "Мир";
my $text = <<"END";
Привет, $name!
Строк: 2.
END
print $text;

my $raw = q{Здесь $name не подставляется};
print "$raw\n";
