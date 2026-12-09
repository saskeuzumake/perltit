#!/usr/bin/env perl
# Глава 8. Пример 2: извлечение пар «ключ = значение»
use strict;
use warnings;

my $text = <<'CONF';
host = localhost
port = 8080
debug = yes
CONF

my %cfg;
while ($text =~ /^\s*(\w+)\s*=\s*(.+?)\s*$/mg) {
    $cfg{$1} = $2;
}

for my $k (sort keys %cfg) {
    print "$k => $cfg{$k}\n";
}
