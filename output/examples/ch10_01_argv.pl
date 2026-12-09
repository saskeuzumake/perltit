#!/usr/bin/env perl
# Глава 10. Пример 1: разбор @ARGV
use strict;
use warnings;

# значения по умолчанию, чтобы пример запускался без аргументов
@ARGV = ("-v", "one.txt", "two.txt") unless @ARGV;

my $verbose = 0;
my @files;

while (my $arg = shift @ARGV) {
    if ($arg eq "-v") {
        $verbose = 1;
    } elsif ($arg eq "--") {
        push @files, @ARGV;
        last;
    } else {
        push @files, $arg;
    }
}

print "Программа: $0\n";
print "Режим: ", ($verbose ? "подробный" : "обычный"), "\n";
print "Файлы: @files\n";
