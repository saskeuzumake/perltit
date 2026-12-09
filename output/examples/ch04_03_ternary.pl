#!/usr/bin/env perl
# Глава 4. Пример 3: тернарный оператор и //
use strict;
use warnings;

my %opt = (debug => 0, name => undef);

my $level = $opt{debug} ? "подробно" : "кратко";
my $name  = $opt{name} // "гость";

print "Режим: $level\n";
print "Имя: $name\n";
