#!/usr/bin/env perl
# Глава 10. Решение задачи 10.5: свои «местные» разделители
use strict;
use warnings;

sub print_csv {
    local $, = ",";
    local $\ = "\n";
    print @_;
}

print_csv("a", "b", "c");
print "глобальные значения не изменились\n";
