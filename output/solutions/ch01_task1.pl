#!/usr/bin/env perl
# Глава 1. Решение задачи 1.1: приветствие по имени
use strict;
use warnings;

print "Как вас зовут? ";
my $name = <STDIN>;
chomp $name;
print "Привет, $name!\n";
