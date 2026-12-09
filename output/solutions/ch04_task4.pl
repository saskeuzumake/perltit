#!/usr/bin/env perl
# Глава 4. Решение задачи 4.4: // против ||
use strict;
use warnings;

my %cfg = (port => 0);
my $a = $cfg{port} // 8080;   # 0
my $b = $cfg{port} || 8080;   # 8080
print "//: $a\n||: $b\n";
