#!/usr/bin/env perl
# Глава 8. Пример 4: разбор строки с именованными группами и split
use strict;
use warnings;

my $line = '2024-03-15 GET /index.html 200 1532';
if ($line =~ /^(?<date>\S+)\s+(?<method>\w+)\s+(?<path>\S+)\s+(?<code>\d{3})\s+(?<size>\d+)$/) {
    printf "%s %s %s -> %s (%d bytes)\n",
        $+{date}, $+{method}, $+{path}, $+{code}, $+{size};
}

my @fields = split /\s+/, $line;
print "Полей: ", scalar @fields, "\n";
print "Код: $fields[3]\n";
