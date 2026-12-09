#!/usr/bin/env perl
# Глава 1. Пример 2: массивы и хеши вместе
use strict;
use warnings;

my @animals = ("camel", "llama", "owl");
my %fruit_color = (apple => "red", banana => "yellow");

print "Животных: ", scalar(@animals), "\n";
print "Первое животное: $animals[0]\n";
print "Цвет яблока: $fruit_color{apple}\n";

for my $animal (sort @animals) {
    print "  - $animal\n";
}
